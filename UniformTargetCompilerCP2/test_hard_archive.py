"""Integration checks for the two executable sphere-reduction backends."""

from collections import defaultdict
from itertools import combinations, product
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from zipfile import ZipFile

from code_register import compile_code
from machine import check_instance
from mod2 import obstruction
from register_history import compile_registers
from sphere_cw import evaluate_circuit
from sphere_facets import triangulate, write_instance


SOURCE = Path(__file__).resolve().parent
TETRAHEDRON = list(combinations(range(4), 3))
OCTAHEDRON = list(product((0, 1), (2, 3), (4, 5)))
CIRCUIT = {
    "variables": ["x"],
    "gates": [{"out": "square", "op": "mul", "left": "x", "right": "x"}],
    "zero": ["square"],
}


def permutation_sign(order):
    return (-1) ** sum(left > right for left, right in combinations(order, 2))


def sphere_pairing(facets, mapping, cochain):
    """Evaluate an integral cochain on the image of an oriented surface."""
    facet_edges = {}
    edge_facets = defaultdict(list)
    for triangle in map(lambda face: tuple(sorted(face)), facets):
        edges = [(triangle[:i] + triangle[i + 1:], (-1) ** i) for i in range(3)]
        facet_edges[triangle] = edges
        for edge, sign in edges:
            edge_facets[edge].append((triangle, sign))

    seed = min(facet_edges)
    signs = {seed: 1}
    queue = [seed]
    for triangle in queue:
        for edge, local_sign in facet_edges[triangle]:
            incident = edge_facets[edge]
            if len(incident) != 2:
                raise AssertionError(f"expected a closed surface near edge {edge}")
            neighbor, neighbor_sign = next(pair for pair in incident if pair[0] != triangle)
            wanted = -signs[triangle] * local_sign * neighbor_sign
            if neighbor in signs:
                if signs[neighbor] != wanted:
                    raise AssertionError("boundary surface is not orientable")
            else:
                signs[neighbor] = wanted
                queue.append(neighbor)
    if len(signs) != len(facet_edges):
        raise AssertionError("boundary surface is disconnected")

    result = 0
    for face, sign in signs.items():
        images = [mapping[v] for v in face]
        if len(set(images)) == 3:
            result += sign * permutation_sign(images) * cochain.get(tuple(sorted(images)), 0)
    return result


class HardArchiveTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory(prefix=".hard-test-", dir=SOURCE)
        self.scratch = Path(temporary.name).resolve()
        self.assertEqual(self.scratch.parent, SOURCE)
        self.addCleanup(temporary.cleanup)
        self.environment = {key: value for key, value in os.environ.items()
                            if not key.upper().startswith(("LEAN", "ELAN"))
                            and key.upper() != "PATH"}
        self.environment["PATH"] = str(self.scratch)
        self.missing_lean = self.scratch / "missing-lean"

    def call(self, executable, *args, data=None, isolated=True):
        python_flags = ["-I", "-B"] if isolated else ["-B"]
        result = subprocess.run(
            [sys.executable, *python_flags, str(executable), *map(str, args)],
            cwd=self.scratch,
            env=self.environment,
            input=None if data is None else json.dumps(data),
            encoding="utf-8",
            capture_output=True,
            timeout=40,
        )
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stderr, "")
        return json.loads(result.stdout)

    def archive(self, labels, facets, backend):
        original = self.scratch / "target.json"
        target = {"vertices": labels, "maximal_simplices": [
            [labels[v] for v in face] for face in facets
        ]}
        original.write_text(json.dumps(target), encoding="utf-8")
        archive = self.scratch / "target.pyz"
        report = self.call(SOURCE / "compiler.py", original, archive, isolated=False)
        self.assertEqual(report["branch"], "reduce")
        self.assertEqual(report["critical_dimension"], 4)
        with ZipFile(archive) as package:
            self.assertIsNone(package.testzip())
        description = self.call(archive, "--describe")
        self.assertEqual(description["backend"], backend)
        self.assertEqual(description["labels"], labels)
        self.assertEqual({tuple(face) for face in description["target"]}, set(facets))
        return archive, description

    @staticmethod
    def normalize(instance, labels):
        index = {label: v for v, label in enumerate(labels)}
        return {**instance, "f": [[v, index[image]] for v, image in instance["f"]]}

    def check_archive_outputs(self, archive, description):
        labels, target = description["labels"], description["target"]
        yes = self.call(archive, "--lean", self.missing_lean, data=0)
        self.assertEqual(yes, {"X": [[0]], "A": [], "f": []})
        check_instance(target, yes)

        no = self.call(archive, "--lean", self.missing_lean, data=63)
        normalized = self.normalize(no, labels)
        check_instance(target, normalized)
        apex = 1 + max(max(face) for face in no["A"])
        self.assertEqual({tuple(face) for face in no["X"]},
                         {tuple(sorted([*face, apex])) for face in no["A"]})

        circuit = self.call(archive, "--lean", self.missing_lean, "--circuit", data=0)
        self.assertEqual(circuit, compile_registers(compile_code(0)))
        self.assertGreater(len(circuit["zero"]), 10)
        self.assertTrue(circuit["variables"])
        self.assertTrue(circuit["gates"])
        return no, normalized

    def assert_maximal(self, facets):
        all_facets = set()
        for face in facets:
            key = tuple(face)
            self.assertEqual(face, sorted(set(face)))
            self.assertNotIn(key, all_facets)
            all_facets.add(key)
        for face in all_facets:
            for size in range(1, len(face)):
                for subface in combinations(face, size):
                    self.assertNotIn(subface, all_facets)

    def test_tetrahedral_sphere_archive_without_lean(self):
        labels = ["delta", "alpha", "gamma", "beta"]
        archive, description = self.archive(labels, TETRAHEDRON, "sphere_retract")
        no, normalized = self.check_archive_outputs(archive, description)
        self.assertEqual({tuple(face) for face in no["A"]}, set(TETRAHEDRON))
        self.assertEqual(no["f"], [[v, label] for v, label in enumerate(labels)])
        self.assertIsNotNone(obstruction(description["target"], normalized["X"],
                                         normalized["A"], normalized["f"]))

    def test_octahedral_sphere_archive_and_arithmetic_transport_without_lean(self):
        labels = ["east", "west", "north", "south", "high", "low"]
        archive, description = self.archive(labels, OCTAHEDRON, "spherical_class")
        original, normalized = self.check_archive_outputs(archive, description)
        certificate = description["sphere"]
        self.assertEqual(original["A"], [sorted(face) for face in certificate["P"]])
        self.assertEqual(normalized["f"], certificate["i"])
        cochain = {tuple(face): value for face, value in certificate["c"]}
        pairing = sphere_pairing(normalized["A"], dict(normalized["f"]), cochain)
        self.assertNotEqual(pairing, 0)

        self.assertTrue(evaluate_circuit(CIRCUIT, {"x": 0})[1])
        self.assertFalse(evaluate_circuit(CIRCUIT, {"x": 1})[1])
        output = io.StringIO()
        write_instance(CIRCUIT, output, [], transport=(certificate, labels))
        transported = json.loads(output.getvalue())
        normalized = self.normalize(transported, labels)
        check_instance(description["target"], normalized)
        self.assert_maximal(transported["X"])
        self.assert_maximal(transported["A"])
        self.assertEqual(len(transported["A"]), len(certificate["P"]) + 6)
        self.assertEqual(sphere_pairing(normalized["A"], dict(normalized["f"]), cochain) ** 2,
                         pairing ** 2)

        boundary_vertices = {v for face in transported["A"] for v in face}
        self.assertEqual(boundary_vertices, {v for v, _ in transported["f"]})
        self.assertGreaterEqual(min(boundary_vertices), 4)
        cutoff = max(boundary_vertices)
        shift = cutoff + 1 - 4
        plain = triangulate(CIRCUIT)
        expected = {tuple(v if v < 4 else v + shift for v in face)
                    for face in plain["X"] if max(face) >= 4}
        actual = {tuple(face) for face in transported["X"] if max(face) > cutoff}
        self.assertTrue(actual)
        self.assertEqual(actual, expected)
        self.assertFalse(set(TETRAHEDRON).intersection(map(tuple, transported["X"])))


if __name__ == "__main__":
    unittest.main()
