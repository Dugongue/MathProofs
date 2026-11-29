from itertools import islice, product
import unittest

from positive import _subdivide_pair, positive_stages


class PositiveStagesTests(unittest.TestCase):
    def test_direct_simplicial_extension(self):
        self.assertTrue(next(positive_stages(
            [[20, 30]], [[2, 3, 4]], [[2, 4]], [[2, 20], [4, 30]]
        )))

    def test_contiguity_can_change_boundary_map(self):
        # The endpoints are not adjacent in Y, so extending f exactly fails.
        # Moving one endpoint along a target edge makes the extension possible.
        self.assertTrue(next(positive_stages(
            [[0, 1], [1, 2]], [[0, 1]], [[0], [1]], [[0, 0], [1, 2]]
        )))

    def test_circle_degree_obstruction_over_two_stages(self):
        circle = [[0, 1], [0, 2], [1, 2]]
        stages = positive_stages(circle, [[0, 1, 2]], circle, [[0, 0], [1, 1], [2, 2]])
        self.assertEqual(list(islice(stages, 2)), [False, False])

    def test_contractible_noncone_can_fail_at_stage_zero(self):
        # The octahedron with one open facet removed is a disk. Its identity
        # map has no contiguous single-vertex change, and it is not a cone.
        disk = [list(face) for face in product((0, 1), (2, 3), (4, 5))
                if face != (0, 2, 4)]
        cone = [face + [6] for face in disk]
        stages = positive_stages(disk, cone, disk, [[v, v] for v in range(6)])
        self.assertFalse(next(stages))

    def test_shared_subdivision_names_and_last_vertex(self):
        X, A, f = _subdivide_pair(((3, 7, 11),), ((3, 11),), {3: 20, 11: 40})
        self.assertEqual(len(X), 6)
        self.assertEqual(len(A), 2)
        self.assertEqual(len(set(X)), len(X))
        self.assertEqual(len(set(A)), len(A))
        self.assertTrue(all(any(set(face) <= set(parent) for parent in X) for face in A))
        self.assertEqual(set(f), {vertex for face in A for vertex in face})
        self.assertEqual(sorted(f.values()), [20, 40, 40])

    def test_empty_boundary_and_target(self):
        self.assertTrue(next(positive_stages([], [], [], [])))
        self.assertFalse(next(positive_stages([], [[0]], [], [])))
        self.assertTrue(next(positive_stages([[4]], [[0]], [], [])))


if __name__ == "__main__":
    unittest.main()
