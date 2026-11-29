"""Integration tests for the target-specific executable zip applications."""

import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from zipfile import ZipFile

from test_acyclic import NONCONE_DISK, PROJECTIVE_PLANE


SOURCE = Path(__file__).resolve().parent
COMPILER = SOURCE / "compiler.py"
MIXED_CONE = {
    "vertices": ["apex", -5, "end"],
    "maximal_simplices": [["end", -5, "apex"], ["end", "apex"]],
}
CONE_INSTANCE = {"X": [[0, 1, 2]], "A": [[0, 1]], "f": [[0, -5], [1, "end"]]}


class CompilerIntegrationTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory(prefix=".compiler-test-", dir=SOURCE)
        self.scratch = Path(temporary.name).resolve()
        self.assertEqual(self.scratch.parent, SOURCE)
        self.addCleanup(temporary.cleanup)

    def call(self, script, *args, stdin=None, timeout=20):
        return subprocess.run(
            [sys.executable, "-B", str(script), *map(str, args)],
            cwd=self.scratch,
            input=None if stdin is None else json.dumps(stdin),
            encoding="utf-8",
            capture_output=True,
            timeout=timeout,
        )

    def successful_json(self, process):
        self.assertEqual(process.returncode, 0, process.stderr)
        self.assertNotIn("Traceback", process.stderr)
        return json.loads(process.stdout)

    def compile(self, target, name="target"):
        original = self.scratch / f"{name}.json"
        archive = self.scratch / f"{name}.pyz"
        original.write_text(json.dumps(target), encoding="utf-8")
        report = self.successful_json(self.call(COMPILER, original, archive))
        self.assertEqual(Path(report["output"]).resolve(), archive)
        self.assertTrue(archive.is_file())
        return original, archive, report

    def test_cone_compiles_describes_materializes_and_solves(self):
        _, archive, report = self.compile(MIXED_CONE)
        self.assertEqual(report["branch"], "solve")
        self.assertIsNone(report["critical_dimension"])
        with ZipFile(archive) as app:
            self.assertIsNone(app.testzip())
            self.assertTrue(
                {"__main__.py", "target.json", "Spec.lean", "FairSearch.lean"}
                <= set(app.namelist())
            )
        description = self.successful_json(self.call(archive, "--describe"))
        self.assertEqual(description["labels"], MIXED_CONE["vertices"])
        self.assertEqual(description["target"], [[0, 1, 2]])
        self.assertEqual(description["mode"], "solve")
        self.assertEqual(self.successful_json(self.call(archive, "--materialize")), 14)
        self.assertEqual(self.successful_json(self.call(archive, stdin=CONE_INSTANCE)),
                         {"extends": True})
        instance_file = self.scratch / "instance.json"
        instance_file.write_text(json.dumps(CONE_INSTANCE), encoding="utf-8")
        self.assertEqual(self.successful_json(self.call(archive, instance_file)),
                         {"extends": True})

    def test_noncone_contractible_target_gets_literal_solver(self):
        _, archive, report = self.compile(NONCONE_DISK)
        self.assertEqual(report["branch"], "solve")
        self.assertEqual(self.successful_json(self.call(archive, "--materialize")), 14)
        result = self.call(archive, stdin={
            "X": [[0, 1]], "A": [[0], [1]], "f": [[0, 0], [1, 5]]
        })
        self.assertEqual(self.successful_json(result), {"extends": True})

    def test_suspended_torsion_solves_both_outcomes_without_lean(self):
        suspension = [face + [apex] for face in PROJECTIVE_PLANE for apex in (6, 7)]
        _, archive, report = self.compile(suspension)
        self.assertEqual(report["branch"], "solve")
        description = self.successful_json(self.call(archive, "--describe"))
        self.assertIsNone(description["code"])
        self.assertEqual(description["backend"], "finite_probes")
        cone = [face + [8] for face in suspension]
        missing_lean = self.scratch / "lean-not-installed.exe"
        for expected in (False, True):
            with self.subTest(expected=expected):
                boundary = [[vertex, 0 if expected else vertex] for vertex in range(8)]
                instance = {"X": cone, "A": suspension, "f": boundary}
                result = self.call(archive, "--lean", missing_lean, stdin=instance, timeout=30)
                self.assertEqual(self.successful_json(result), {"extends": expected})

    def test_bad_instance_and_label_types(self):
        _, archive, _ = self.compile(MIXED_CONE)
        outside = {"X": [[0, 1]], "A": [[2]], "f": [[2, "apex"]]}
        result = self.call(archive, stdin=outside)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("A must be a subcomplex", result.stderr)
        self.assertNotIn("Traceback", result.stderr)

        _, integer_archive, _ = self.compile([[1]], name="integer")
        for label in (True, 1.0, "1", "unknown"):
            with self.subTest(label=label):
                result = self.call(integer_archive, stdin={
                    "X": [[0]], "A": [[0]], "f": [[0, label]]
                })
                self.assertNotEqual(result.returncode, 0, result.stdout)
                self.assertNotIn("Traceback", result.stderr)

    def test_reduction_branch_and_invalid_index(self):
        vertices = ["a", "b", "c", "d"]
        facets = [[v for v in vertices if v != removed] for removed in vertices]
        _, archive, report = self.compile({"vertices": vertices, "maximal_simplices": facets})
        self.assertEqual(report["branch"], "reduce")
        self.assertEqual(report["critical_dimension"], 4)
        description = self.successful_json(self.call(archive, "--describe"))
        self.assertEqual(description["mode"], "reduce")
        self.assertEqual(description["critical_dimension"], 4)
        self.assertEqual(description["labels"], vertices)
        result = self.call(archive, stdin=-1)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("halting index must be a natural number", result.stderr)

    def test_existing_archive_survives_refused_rebuild(self):
        original, archive, _ = self.compile(MIXED_CONE)
        digest = hashlib.sha256(archive.read_bytes()).hexdigest()
        result = self.call(COMPILER, original, archive)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("Choose a new output", result.stderr)
        self.assertEqual(hashlib.sha256(archive.read_bytes()).hexdigest(), digest)

    def test_target_formats_are_validated(self):
        for target in ([[True]], [[1.0]], [[0], [1]], [[0, 1], [0, 2], [1, 2]]):
            with self.subTest(target=target):
                original = self.scratch / "invalid.json"
                archive = self.scratch / "invalid.pyz"
                original.write_text(json.dumps(target), encoding="utf-8")
                result = self.call(COMPILER, original, archive)
                self.assertNotEqual(result.returncode, 0)
                self.assertFalse(archive.exists())
                self.assertNotIn("Traceback", result.stderr)


if __name__ == "__main__":
    unittest.main()
