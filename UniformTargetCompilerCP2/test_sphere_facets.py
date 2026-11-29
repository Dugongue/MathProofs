import io
import json
from itertools import combinations
import unittest

from code_register import compile_code
from compiler import compile_target
from machine import check_instance
from register_history import compile_registers
from sphere_facets import TARGET, triangulate, write_instance
from sphere_retract import sphere_retract
from test_sphere_cw import twice_equals


class SphereFacetTests(unittest.TestCase):
    def test_retract(self):
        facets = TARGET + [[3, 4, 5]]
        found = sphere_retract(facets)
        self.assertEqual(found["inclusion"], list(range(4)))
        colors = found["retraction"]
        self.assertTrue(all(len({colors[v] for v in face}) < 4 for face in facets))
        self.assertIsNone(sphere_retract([[0, 1, 2, 3]]))
        self.assertEqual(compile_target(facets)["backend"], "sphere_retract")

    def test_materialized_four_complexes(self):
        for rhs in (1, 2):
            instance = triangulate(twice_equals(rhs))
            check_instance(TARGET, instance)
            self.assertEqual(max(map(len, instance["X"])), 5)
            self.assertEqual(instance["f"], [[v, v] for v in range(4)])
            self.assertGreater(len(instance["X"]), 1000)

    def test_stream_map_and_circuit(self):
        c = {"variables": [], "gates": [], "zero": []}
        out = io.StringIO()
        write_instance(c, out, ["a", "b", "c", "d"])
        instance = json.loads(out.getvalue())
        self.assertEqual(instance["X"], triangulate(c)["X"])
        self.assertEqual(instance["f"][2], [2,"c"])
        full = compile_registers(compile_code(0))
        self.assertGreater(len(full["zero"]), 10)
        self.assertTrue(full["gates"])


if __name__ == "__main__":
    unittest.main()
