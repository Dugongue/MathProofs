"""Executable archive controls for the CP² reduction and rational H-space solver."""

from contextlib import contextmanager
import hashlib
from itertools import combinations
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

from code_register import compile_code
from compiler import compile_target, write_application
from machine import check_instance, evaluate, pair, unpair
from mod2 import obstruction
from register_history import compile_registers
from test_recognize import projective_plane
from test_sphere_cw import twice_equals


SOURCE = Path(__file__).resolve().parent


class CompletionAndCP2ArchiveTests(unittest.TestCase):
    def setUp(self):
        scratch_root = Path(os.environ.get("MATHPROOF_TEST_SCRATCH", SOURCE)).resolve()
        temporary = tempfile.TemporaryDirectory(prefix=".cp2-test-", dir=scratch_root)
        self.scratch = Path(temporary.name).resolve()
        self.assertEqual(self.scratch.parent, scratch_root)
        self.addCleanup(temporary.cleanup)
        self.environment = {key: value for key, value in os.environ.items()
                            if not key.upper().startswith(("LEAN", "ELAN"))
                            and key.upper() != "PATH"}
        self.environment["PATH"] = str(self.scratch)
        self.missing_lean = self.scratch / "missing-lean"

    def compile(self, target):
        archive = self.scratch / "test.pyz"
        write_application(compile_target(target), archive)
        return archive, self.call(archive, "--describe")

    @contextmanager
    def output(self, archive, *args, data=None, timeout=20):
        # Capture only stderr in memory. One geometric control has many facets.
        with tempfile.TemporaryFile(mode="w+b", dir=self.scratch) as output:
            process = subprocess.run(
                [sys.executable, "-I", "-B", str(archive), "--lean", str(self.missing_lean),
                 *args],
                cwd=self.scratch, env=self.environment, input=json.dumps(data),
                encoding="utf-8", stderr=subprocess.PIPE, stdout=output, timeout=timeout,
            )
            self.assertEqual(process.returncode, 0, process.stderr)
            self.assertEqual(process.stderr, "")
            output.seek(0)
            yield output

    def call(self, archive, *args, data=None, timeout=20):
        with self.output(archive, *args, data=data, timeout=timeout) as output:
            return json.load(output)

    def cp9_archive(self):
        labels = [f"point-{8-v}" for v in range(9)]
        target = {"vertices": labels, "maximal_simplices": [
            [labels[v] for v in face] for face in projective_plane()
        ]}
        archive, description = self.compile(target)
        self.assertEqual(description["mode"], "reduce")
        self.assertEqual(description["backend"], "cp2")
        self.assertEqual(description["cp2"]["kind"], "cp9")
        self.assertEqual(description["critical_dimension"], 6)
        self.assertEqual(description["labels"], labels)
        return archive, description

    @staticmethod
    def packed(description, circuit):
        return {
            "encoding": "cp2-circuit-v1",
            "target": description["target"],
            "labels": description["labels"],
            "circuit": circuit,
        }

    def compare_output(self, direct, expanded):
        digest = hashlib.sha256()
        length = 0
        for chunk in iter(lambda: direct.read(1 << 20), b""):
            self.assertTrue(expanded.read(len(chunk)) == chunk,
                            f"expanded output differs in the block at offset {length}")
            length += len(chunk)
            digest.update(chunk)
        self.assertEqual(expanded.read(1), b"")
        return length, digest.hexdigest()

    @staticmethod
    def normalize(instance, labels):
        indices = {label: index for index, label in enumerate(labels)}
        return {**instance, "f": [[v, indices[w]] for v, w in instance["f"]]}

    def test_rational_h_space_sphere_solver(self):
        equator = list(combinations(range(4), 3))
        sphere = [list(face) + [pole] for pole in (4, 5) for face in equator]
        archive, description = self.compile(sphere)
        self.assertEqual(description["mode"], "solve")
        self.assertEqual(description["backend"], "finite_probes")
        self.assertIsNone(description["code"])
        self.assertIsNone(description["critical_dimension"])

        # The two poles do not share an edge, so the prescribed map
        # admits a path but has no strict simplicial extension at level zero.
        self.assertFalse(any({4, 5} <= set(face) for face in sphere))
        path = {"X": [[0, 1]], "A": [[0], [1]], "f": [[0, 4], [1, 5]]}
        self.assertEqual(self.call(archive, data=path), {"extends": True})
        cone = {"X": [face + [6] for face in sphere], "A": sphere,
                "f": [[v, v] for v in range(6)]}
        self.assertEqual(self.call(archive, data=cone), {"extends": False})

    def test_cp9_packed_machine_controls(self):
        archive, description = self.cp9_archive()
        self.assertEqual(evaluate(7, 7, 128), (unpair(7)[1], 2))
        self.assertEqual(evaluate(11, 11, 128), (None, 128))
        # These indices differ only in the search body. The constant-zero
        # body returns the initial candidate. The successor never returns 0.
        self.assertEqual((7 - 4) % 4, 3)
        self.assertEqual((11 - 4) % 4, 3)
        self.assertEqual(((7 - 4) // 4, (11 - 4) // 4), (0, 1))
        fixed, start = unpair(11)
        for index in range(start, start + 4):
            self.assertEqual(evaluate(1, pair(fixed, index), 1)[0], pair(fixed, index) + 1)

        for index in (11, 7):
            with self.subTest(index=index):
                reference = self.packed(description, compile_registers(compile_code(index)))
                canonical = json.dumps(reference, separators=(",", ":")).encode("utf-8")
                with self.output(archive, "--packed", data=index) as output:
                    raw = output.read()
                self.assertEqual(json.loads(raw), reference)
                self.assertIn(raw[len(canonical):], (b"\n", b"\r\n"))
                self.assertEqual(raw[:len(canonical)], canonical)
                digest = hashlib.sha256(raw).hexdigest()
                print(f"CP9 packed {index} {len(raw)} bytes SHA-256 {digest}")

    def test_cp9_archive_and_nontrivial_circuit_transport(self):
        archive, description = self.cp9_archive()
        labels, canonical = description["labels"], description["target"]

        yes = self.call(archive, data=0)
        self.assertEqual(yes, {"X": [[0]], "A": [], "f": []})
        check_instance(canonical, yes)
        cone = self.normalize(self.call(archive, data=63), labels)
        check_instance(canonical, cone)
        self.assertIsNotNone(obstruction(canonical, cone["X"], cone["A"], cone["f"]))
        circuit = self.call(archive, "--circuit", data=0)
        self.assertEqual(circuit, compile_registers(compile_code(0)))

        small_circuit = twice_equals(1)
        with (
            self.output(archive, "--from-circuit", data=small_circuit, timeout=130) as direct,
            self.output(archive, "--expand-packed", data=self.packed(description, small_circuit),
                        timeout=130) as expanded,
        ):
            length, digest = self.compare_output(direct, expanded)
            expanded.seek(0)
            instance = json.load(expanded)
        print(f"CP9 expanded small circuit {length} bytes SHA-256 {digest}")
        self.assertEqual({label for _, label in instance["f"]}, set(labels))
        normalized = self.normalize(instance, labels)
        check_instance(canonical, normalized)
        self.assertEqual(max(map(len, normalized["X"])), 7)
        self.assertEqual(len(normalized["A"]), 36)
        self.assertEqual(len(normalized["f"]), 9)
        boundary_map = dict(normalized["f"])
        self.assertEqual({tuple(sorted(boundary_map[v] for v in face))
                          for face in normalized["A"]}, {tuple(face) for face in canonical})


if __name__ == "__main__":
    unittest.main()
