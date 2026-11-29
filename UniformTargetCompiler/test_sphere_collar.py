from collections import Counter
from itertools import combinations, product
import unittest

from sphere_collar import _top_sphere, collar
from sphere_facets import TARGET


def _oriented(facet):
    inversions = sum(a > b for a, b in combinations(facet, 2))
    return tuple(sorted(facet)), (-1) ** inversions


def _chain(oriented_faces):
    chain = Counter()
    for face, coeff in oriented_faces:
        face, sign = _oriented(face)
        chain[face] += coeff * sign
    return {face: coeff for face, coeff in chain.items() if coeff}


def _boundary(chain):
    boundary = Counter()
    for face, coeff in chain.items():
        for i in range(len(face)):
            boundary[face[:i] + face[i + 1 :]] += (-1) ** i * coeff
    return {face: coeff for face, coeff in boundary.items() if coeff}


def _push(chain, f):
    image = Counter()
    for face, coeff in chain.items():
        values = [f[vertex] for vertex in face]
        if len(set(values)) == len(values):
            face, sign = _oriented(values)
            image[face] += coeff * sign
    return {face: coeff for face, coeff in image.items() if coeff}


def _nonempty_faces(facets):
    return {frozenset(face) for facet in facets for k in range(1, len(facet) + 1)
            for face in combinations(facet, k)}


class SphereCollarTests(unittest.TestCase):
    def setUp(self):
        pairs = ((10, 90), (31, 111), (25, 99))
        self.P = list(product(*pairs))
        self.old_chain = _chain((face, (-1) ** sum(v != pair[0] for v, pair in zip(face, pairs)))
                                for face in self.P)
        self.selected = tuple(pair[0] for pair in pairs)
        self.first = 1000
        self.A, self.q, self.p = _top_sphere(self.P, self.selected, self.first)

    def test_maps_and_signed_degrees(self):
        old_to_top = {old: new for new, old in sorted(self.q.items(), reverse=True)}
        a, b, c = (old_to_top[v] for v in self.selected)
        ia, ib, ic = sorted(self.p, key=self.p.get)[-3:]
        top_chain = _chain(
            [(tuple(old_to_top[v] for v in face), coeff) for face, coeff in self.old_chain.items()
             if face != tuple(sorted(self.selected))]
            + [(face, 1) for face in ((a, b, ib), (a, ib, ia), (b, c, ic), (b, ic, ib),
                                        (c, a, ia), (c, ia, ic), (ia, ib, ic))]
        )
        self.assertEqual(set(top_chain), {tuple(face) for face in self.A})
        self.assertEqual(_boundary(self.old_chain), {})
        self.assertEqual(_boundary(top_chain), {})
        self.assertEqual(_push(top_chain, self.q), self.old_chain)
        std_chain = {tuple(face): (-1) ** (next(v for v in range(4) if v not in face))
                     for face in TARGET}
        self.assertEqual(_push(top_chain, self.p), std_chain)
        for facet in self.A:
            self.assertIn(frozenset(self.q[v] for v in facet), _nonempty_faces(self.P))
            self.assertIn(frozenset(self.p[v] for v in facet), _nonempty_faces(TARGET))

    def test_cylinder_glues_and_retracts(self):
        inclusion = [(old, f"target-{old}") for old in sorted(set(self.q.values()))]
        extra, new_A, prescribed = collar(self.P, inclusion, self.selected, self.first)
        self.assertEqual(new_A, self.A)
        self.assertEqual(dict(prescribed), {v: dict(inclusion)[old] for v, old in self.q.items()})
        self.assertTrue(all(max(face) >= self.first for face in extra))
        bound = _nonempty_faces(TARGET)
        faces = _nonempty_faces(extra)
        self.assertTrue(_nonempty_faces(new_A) <= faces)
        self.assertEqual({face for face in faces if max(face) < self.first}, bound)
        for vertex in sorted(self.p, reverse=True):
            for face in faces:
                if vertex in face:
                    self.assertIn(face | {self.p[vertex]}, faces)
            faces = {face for face in faces if vertex not in face}
        self.assertEqual(faces, bound)

    def test_wrong_triangle_or_missing_map_rejected(self):
        for oriented_triangle, first, message in [((10, 10, 25), 4, "distinct"),
                                                    ((10, 90, 25), 4, "facet"),
                                                    (self.selected, 3, "first_vertex"),
                                                    (self.selected, 4, "image")]:
            with self.subTest(message=message), self.assertRaisesRegex(ValueError, message):
                collar(self.P, {}, oriented_triangle, first)


if __name__ == "__main__":
    unittest.main()
