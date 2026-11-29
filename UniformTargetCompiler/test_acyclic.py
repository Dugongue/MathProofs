import unittest

from acyclic import _saturated_image_rank, is_integrally_acyclic
from recognize import recognize


PROJECTIVE_PLANE = [
    [0, 1, 2], [0, 1, 3], [0, 2, 4], [0, 3, 5], [0, 4, 5],
    [1, 2, 5], [1, 3, 4], [1, 4, 5], [2, 3, 4], [2, 3, 5],
]
NONCONE_DISK = [[0, 1, 2], [1, 2, 3], [2, 3, 4], [3, 4, 5]]


class IntegralAcyclicityTests(unittest.TestCase):
    def test_integer_elimination_without_visible_unit(self):
        self.assertEqual(_saturated_image_rank([[2, 3], [3, 5]]), 2)
        self.assertEqual(_saturated_image_rank([[2, 0, 1], [0, 3, 1]]), 2)
        self.assertEqual(_saturated_image_rank([[-2, -3]]), 1)
        self.assertIsNone(_saturated_image_rank([[2, 4], [4, 8]]))
        self.assertIsNone(_saturated_image_rank([[2, 0], [0, 3]]))

    def test_noncone_contractible_inputs(self):
        for facets in (NONCONE_DISK, [[0, 1], [1, 2], [2, 3]]):
            with self.subTest(facets=facets):
                self.assertFalse(set.intersection(*(set(face) for face in facets)))
                self.assertTrue(is_integrally_acyclic(facets))
        self.assertTrue(is_integrally_acyclic([[0]]))

    def test_torsion_in_projective_plane_and_suspension(self):
        suspension = [face + [apex] for face in PROJECTIVE_PLANE for apex in (6, 7)]
        for facets in (PROJECTIVE_PLANE, suspension):
            with self.subTest(vertex_count=max(map(max, facets)) + 1):
                rational = recognize(facets)
                self.assertTrue(rational["connected"])
                self.assertEqual(rational["top_rational_cohomology_degree"], 0)
                self.assertFalse(is_integrally_acyclic(facets))

    def test_nonacyclic_rational_spaces(self):
        self.assertFalse(is_integrally_acyclic([]))
        self.assertFalse(is_integrally_acyclic([[0], [1]]))
        self.assertFalse(is_integrally_acyclic([[0, 1], [0, 2], [1, 2]]))
        self.assertFalse(is_integrally_acyclic([[0, 1, 2], [0, 1, 3],
                                              [0, 2, 3], [1, 2, 3]]))


if __name__ == "__main__":
    unittest.main()
