from collections import defaultdict, deque
from itertools import combinations
import unittest

from cp2_geometry import (
    AXIS, _orientation, _pair_cell, _product_facets, _pullback_cell, cp2_model,
    fat_wedge, triple_whitehead_block,
)
from whitehead import INNER, _sign


def _faces(facets, size):
    return {face for facet in facets for face in combinations(facet, size)}


class CP2GeometryTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.T, cls.A, cls.axis = cp2_model()
        cls.F, cls.multiply, cls.axes = fat_wedge()
        cls.S, cls.attaching, cls.orientation = triple_whitehead_block()

    def assertSimplicial(self, source, target, mapping):
        images = {tuple(sorted({mapping[v] for v in face})) for face in source}
        for size in {len(face) for face in images}:
            self.assertLessEqual({face for face in images if len(face) == size}, _faces(target, size))

    def test_product_and_quotient_face_vectors(self):
        self.assertEqual([len(_faces(_product_facets(), k)) for k in range(1, 6)],
                         [16, 84, 216, 240, 96])
        self.assertEqual([len(_faces(self.T, k)) for k in range(1, 6)],
                         [10, 45, 110, 120, 48])
        self.assertSimplicial(self.A, self.T, self.axis)

    def test_fat_wedge_axial_compatibility(self):
        self.assertEqual(len(self.F), 288)
        self.assertSimplicial(self.F, self.T, self.multiply)
        for axis in self.axes:
            self.assertSimplicial(self.A, self.F, axis)
            self.assertEqual({v: self.multiply[w] for v, w in axis.items()}, self.axis)
        for first, second in combinations(self.axes, 2):
            self.assertEqual(set(first.values()) & set(second.values()), {0})

    def test_pullback_cell_normalized_volume(self):
        # Two nondegenerate images, one collapsed edge, and two collapsed edges.
        cells = (((4, 5), INNER, INNER), ((4, 5), (4, 5, 2), INNER),
                 ((4, 5), (4, 5, 2), (5, 6, 3)))
        for cell in cells:
            with self.subTest(cell=cell):
                subdivided = list(_pullback_cell(cell, 0))
                volumes = [abs(_orientation(simplex, cell)) for simplex in subdivided]
                self.assertTrue(all(volume > 0 for volume in volumes))
                self.assertEqual(sum(volumes), 30)
        self.assertEqual(len(_pair_cell(INNER, INNER)), 6)

    def test_block_map_and_oriented_boundary(self):
        self.assertEqual(len(self.S), 13230)
        self.assertEqual(len(self.attaching), 189)
        self.assertSimplicial(self.S, self.F, self.attaching)
        self.assertEqual({tuple(face) for face in self.F},
                         {tuple(sorted({self.attaching[v] for v in face})) for face in self.S
                          if len({self.attaching[v] for v in face}) == 5})
        incidence = defaultdict(list)
        for i, face in enumerate(self.S):
            face = tuple(face)
            for j in range(len(face)):
                incidence[face[:j] + face[j+1:]].append((i, (-1) ** j))
        dual = defaultdict(list)
        for adjacencies in incidence.values():
            self.assertEqual(len(adjacencies), 2)
            (a, x), (b, y) = adjacencies
            dual[a].append((b, -x * y))
            dual[b].append((a, -x * y))
        initial = self.S.index(sorted(self.orientation))
        seen = {initial: _sign(self.orientation)}
        todo = deque([initial])
        while todo:
            at = todo.popleft()
            for neighbor, change in dual[at]:
                new_sign = seen[at] * change
                if neighbor in seen:
                    self.assertEqual(new_sign, seen[neighbor])
                else:
                    seen[neighbor] = new_sign
                    todo.append(neighbor)
        self.assertEqual(len(seen), len(self.S))
        self.assertEqual(sum((-1) ** (k - 1) * len(_faces(self.S, k)) for k in range(1, 7)), 0)


if __name__ == "__main__":
    unittest.main()
