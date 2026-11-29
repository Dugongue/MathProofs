from itertools import combinations
import unittest
from unittest.mock import patch

from spherical_class import (_bezout, _boundary, _cocycle_basis, _dot, _sphere_orientation,
                             _subdivide, find_class, verify_class)


TETRAHEDRAL_SPHERE = [list(face) for face in combinations(range(4), 3)]


class SphericalClassTests(unittest.TestCase):
    def test_embedded_sphere_with_extra_edge(self):
        target = [*TETRAHEDRAL_SPHERE, [3, 7]]
        result = find_class(target)
        self.assertEqual(result["i"], dict(enumerate(range(4))))
        self.assertTrue(verify_class(target, result))
        self.assertFalse(verify_class(target, {**result, "c": {}}))
        a, b, c = result["orientation"]
        self.assertFalse(verify_class(target, {**result, "orientation": [b, a, c]}))

    def test_three_dimensional_sphere_with_attached_ball(self):
        target = [[0, 1, 2, 4], *TETRAHEDRAL_SPHERE[1:]]
        result = find_class(target)
        self.assertTrue(verify_class(target, result))
        self.assertEqual(_dot(result["c"], _boundary((0, 1, 2, 4))), 0)

    def test_map_enumeration_fallback(self):
        with patch("spherical_class._embedded_candidates", return_value=iter(())):
            result = find_class(TETRAHEDRAL_SPHERE)
        self.assertTrue(verify_class(TETRAHEDRAL_SPHERE, result))

    def test_subdivision_is_a_sphere(self):
        subdivision = _subdivide(list(map(tuple, TETRAHEDRAL_SPHERE)))
        self.assertEqual(len(subdivision), 24)
        self.assertEqual(len({v for face in subdivision for v in face}), 14)
        self.assertTrue(_sphere_orientation(subdivision, subdivision[0]))

    def test_basis_respects_adjacent_tetrahedral_boundaries(self):
        tetrahedra = [(0, 1, 2, 3), (0, 1, 2, 4), (0, 1, 3, 4)]
        triangles = sorted({face for simplex in tetrahedra for face in combinations(simplex, 3)})
        basis = _cocycle_basis(triangles, tetrahedra)
        self.assertEqual(len(basis), len(triangles) - 3)
        for cochain in basis:
            for tetrahedron in tetrahedra:
                self.assertEqual(_dot(cochain, _boundary(tetrahedron)), 0)
        for a, b in [(15, -9), (0, -4), (-4, -6), (-1, 1)]:
            gcd, x, y = _bezout(a, b)
            self.assertEqual(a * x + b * y, gcd)
            self.assertGreater(gcd, 0)


if __name__ == "__main__":
    unittest.main()