import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

from compiler import compile_target, write_application
from generic_cells import sphere
from machine import check_instance


class GenericArchiveTests(unittest.TestCase):
    def test_four_sphere_generic_reduction(self):
        target = [list(face) for face in sphere(4)]
        program = compile_target(target)
        self.assertEqual(program["mode"], "reduce")
        self.assertEqual(program["backend"], "higher_whitehead")
        self.assertEqual(program["critical_dimension"], 8)
        with tempfile.TemporaryDirectory(dir=Path(__file__).resolve().parent) as directory:
            archive = Path(directory) / "four-sphere.pyz"
            write_application(program, archive)
            prepared = subprocess.run([sys.executable, str(archive), "--prepare"], check=True,
                                      capture_output=True, text=True, timeout=30)
            certificate = json.loads(prepared.stdout)
            self.assertEqual(certificate["tensor"], [[[2]]])
            self.assertEqual(certificate["input_annihilator"], 1)
            problem = {"variables": [], "gates": [{"out": "one", "op": "const", "value": 1}],
                       "zero": ["one"]}
            result = subprocess.run([sys.executable, str(archive), "--from-circuit", "--lean", "absent"],
                                    input=json.dumps(problem), check=True, capture_output=True,
                                    text=True, timeout=90)
            instance = json.loads(result.stdout)
            self.assertEqual(max(map(len, instance["X"])), 9)
            check_instance(target, instance)


if __name__ == "__main__":
    unittest.main()
