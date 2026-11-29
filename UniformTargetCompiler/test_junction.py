from collections import defaultdict
from itertools import combinations
import unittest

from junction import junction


def signed_incidence(facets):
    incidences = defaultdict(list)
    for simplex in facets:
        for position in range(len(simplex)):
            face = simplex[:position] + simplex[position + 1:]
            incidences[face].append((simplex, (-1) ** position))
    return incidences


def orient_facets(incidences, boundary_face, sign):
    first, incidence_sign = incidences[boundary_face][0]
    result = {first: sign * incidence_sign}
    stack = [first]
    while stack:
        simplex = stack.pop()
        for position in range(5):
            face = simplex[:position] + simplex[position + 1:]
            for neighbor, incidence_sign in incidences[face]:
                if neighbor == simplex:
                    continue
                neighbor_sign = result[simplex] * (-1) ** (position + 1) * incidence_sign
                if neighbor in result:
                    if result[neighbor] != neighbor_sign:
                        raise AssertionError("inconsistent induced orientations")
                else:
                    stack.append(neighbor)
                    result[neighbor] = neighbor_sign
    return result


class JunctionTests(unittest.TestCase):
    def exercise(self, count, reverse):
        labels = (2, 5, 7, 11, 19)
        # Scramble supplied vertex and tetrahedron order independently of orientation.
        block = [list(reversed(face)) for face in reversed(list(combinations(labels, 4)))]
        oriented_facet = list(labels[1:])
        if reverse:
            oriented_facet[0], oriented_facet[1] = oriented_facet[1], oriented_facet[0]
        facets, rims = junction(block, oriented_facet, count)
        self.assertEqual(len(rims), count)
        self.assertEqual(len(facets), 5 * count + 38 * (count - 1))
        self.assertEqual(len(facets), len(set(facets)))
        self.assertTrue(all(len(set(facet)) == 5 for facet in facets))

        used = set()
        desired = {}
        for rim in rims:
            self.assertEqual(set(rim), set(labels))
            self.assertTrue(used.isdisjoint(rim.values()))
            used.update(rim.values())
            for omitted in range(5):
                ordered = [rim[label] for i, label in enumerate(labels) if i != omitted]
                sign = (-1) ** (omitted + int(reverse))
                for i, vertex in enumerate(ordered):
                    sign *= (-1) ** sum(vertex > other for other in ordered[i + 1:])
                desired[tuple(sorted(ordered))] = sign

        incidences = signed_incidence(facets)
        self.assertTrue(all(len(adjacent) in (1, 2) for adjacent in incidences.values()))
        self.assertEqual({face for face, adjacent in incidences.items() if len(adjacent) == 1},
                         set(desired))
        first = next(iter(desired))
        orientation = orient_facets(incidences, first, desired[first])
        self.assertEqual(len(orientation), len(facets))
        for face, incident in incidences.items():
            boundary_coefficient = sum(orientation[cell] * sign for cell, sign in incident)
            self.assertEqual(boundary_coefficient, desired.get(face, 0))

    def test_one_rim(self):
        self.exercise(1, False)

    def test_two_rims(self):
        self.exercise(2, False)

    def test_three_rims_with_reversed_orientation(self):
        self.exercise(3, True)

    def test_invalid_input(self):
        with self.assertRaises(ValueError):
            junction([[0, 1, 2, 3]], [0, 1, 2, 3], 0)
        with self.assertRaises(ValueError):
            junction([[0, 1, 2, 3]], [0, 1, 2, 3], 1)


if __name__ == "__main__":
    unittest.main()