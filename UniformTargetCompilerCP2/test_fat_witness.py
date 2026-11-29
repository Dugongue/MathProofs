from itertools import combinations
import unittest

from fat_witness import _extend_mapping, _multiple, find_fat_witness
from generic_cells import fat_wedge, sphere, subdivision
from spherical_class import _parity
from spherical_lattice import _evaluate, _orientation, extract_lattice


def _chain(facets, oriented_facet):
    sequence = tuple(sorted(facets))
    signs = _orientation(sequence)
    anchor = tuple(sorted(oriented_facet))
    change = signs[anchor] * _parity(oriented_facet)
    return {face: sign * change for face, sign in signs.items()}


class FatWitnessTests(unittest.TestCase):
    def assertWitness(self, target, degrees, lattices, witness):
        target_faces = {frozenset(face) for facet in target for k in range(1, len(facet) + 1)
                        for face in combinations(facet, k)}
        wmap = witness["map"]
        self.assertTrue(all(frozenset(wmap[v] for v in face) in target_faces for face in witness["facets"]))
        for degree, axes in zip(degrees, witness["axes"], strict=True):
            columns, cocycles = (lattices[degree][key] for key in ("basis", "cocycles"))
            for basis, axis in zip(columns, axes, strict=True):
                inc = axis["inclusion"]
                self.assertEqual(inc[axis["basepoint"]], witness["basepoint"])
                self.assertEqual(axis["map"], {v: wmap[point] for v, point in inc.items()})
                self.assertTrue(all(any(set(inc[v] for v in face) <= set(facet)
                                        for facet in witness["facets"]) for face in axis["facets"]))
                chain = _chain(axis["facets"], axis["orientation"])
                values = _evaluate(axis["map"], chain, cocycles)
                self.assertEqual(values, tuple(witness["multiple"] * value for value in basis))

    def test_exact_lattice_integration_and_distinct_degrees(self):
        target = sphere(2) + [tuple(0 if v == 0 else v+3 for v in face) for face in sphere(3)]
        c2, c3 = [{(1, 2, 3): 1}], [{(4, 5, 6, 7): 1}]
        lattices = {j: {**extract_lattice(target, j, cocycles), "cocycles": cocycles}
                    for j, cocycles in ((2, c2), (3, c3))}
        witness = find_fat_witness(target, [2, 3], lattices)
        self.assertEqual(witness["multiple"], 1)
        self.assertEqual(witness["subdivisions"], [])
        self.assertEqual((witness["facets"], witness["product_names"]), fat_wedge(witness["factor_facets"]))
        self.assertWitness(target, [2, 3], lattices, witness)

    def test_stage_one_with_shared_subdivision_names(self):
        target = [tuple(sorted([a, b, c])) for a, b in [(0, 1), (1, 2), (0, 2)] for c in [3, 4]]
        lattices = {2: {"basis": [(1,)], "cocycles": [{(0, 1, 3): 1}]}}
        witness = find_fat_witness(target, [2, 2], lattices)
        self.assertEqual(witness["multiple"], 1)
        self.assertEqual(len(witness["subdivisions"]), 1)
        raw, _ = fat_wedge(witness["factor_facets"])
        self.assertEqual((witness["facets"], witness["subdivisions"][0]), subdivision(raw))
        self.assertWitness(target, [2, 2], lattices, witness)
        _, local_names = subdivision(sphere(2))
        last = {number: face[-1] for face, number in local_names.items()}
        for axes in witness["axes"]:
            axis, = axes
            chain = _chain(axis["facets"], axis["orientation"])
            self.assertEqual(_evaluate(last, chain, [{(1, 2, 3): 1}]), (1,))

    def test_bouquet_axes_of_rank_two(self):
        target = sphere(2) + [tuple(0 if v == 0 else v + 3 for v in face) for face in sphere(2)]
        cocycles = [{(1, 2, 3): 1}, {(4, 5, 6): 1}]
        lattices = {2: {**extract_lattice(target, 2, cocycles), "cocycles": cocycles}}
        witness = find_fat_witness(target, [2, 2], lattices)
        self.assertEqual(witness["multiple"], 1)
        self.assertEqual([len(axes) for axes in witness["axes"]], [2, 2])
        self.assertWitness(target, [2, 2], lattices, witness)

    def test_exact_positive_scale_and_completion(self):
        self.assertEqual(_multiple((0, -6, 12), (0, -2, 4)), 3)
        for values in [(0, 0, 0), (0, 6, -12), (1, -6, 12), (0, -5, 10)]:
            self.assertIsNone(_multiple(values, (0, -2, 4)))
        path = [(0, 1), (1, 2)]
        self.assertEqual(_extend_mapping(path, path, {0: 0, 2: 2}), {0: 0, 1: 1, 2: 2})
        self.assertIsNone(_extend_mapping([(0, 2)], path, {0: 0, 2: 2}))


if __name__ == "__main__":
    unittest.main()
