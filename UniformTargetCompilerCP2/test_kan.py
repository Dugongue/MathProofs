import unittest
from itertools import product

from finite_kan import (
    TruncatedSet,
    _prepare,
    _restriction,
    candidate_witnesses,
    is_kan_coskeleton,
    is_simplicial,
    subdivision,
)


def discrete(size, degree):
    identity = tuple(range(size))
    faces = ((), *((identity,) * (n + 1) for n in range(1, degree + 1)))
    degeneracies = tuple((identity,) * (n + 1) for n in range(degree))
    return TruncatedSet((size,) * (degree + 1), faces, degeneracies)


def cyclic_group_nerve(order, degree):
    simplices = [list(product(range(order), repeat=n)) for n in range(degree + 1)]
    indices = [{word: index for index, word in enumerate(layer)} for layer in simplices]

    def face(word, index):
        if index == 0:
            return word[1:]
        if index == len(word):
            return word[:-1]
        component = (word[index - 1] + word[index]) % order
        return word[:index - 1] + (component,) + word[index + 1:]

    faces = ((), *(
        tuple(tuple(indices[n - 1][face(word, i)] for word in simplices[n])
              for i in range(n + 1))
        for n in range(1, degree + 1)
    ))
    degeneracies = tuple(
        tuple(tuple(indices[n + 1][word[:i] + (0,) + word[i:]] for word in simplices[n])
              for i in range(n + 1))
        for n in range(degree)
    )
    return TruncatedSet(tuple(map(len, simplices)), faces, degeneracies)


class FiniteKanTests(unittest.TestCase):
    def test_horns_one_degree_above_the_truncation(self):
        # Two loops and an edge 0 -> 1 fill every 1-horn. The missing
        # reverse edge obstructs a 2-horn in the 1-coskeleton.
        directed_edge = TruncatedSet(
            (2, 3), ((), ((0, 1, 1), (0, 1, 0))), (((0, 1),),)
        )
        self.assertTrue(is_simplicial(directed_edge))
        self.assertFalse(is_kan_coskeleton(directed_edge))
        self.assertTrue(is_kan_coskeleton(discrete(2, 1)))
        self.assertTrue(is_kan_coskeleton(cyclic_group_nerve(2, 3)))

    def test_discrete_nonextension_and_constant_boundary(self):
        target = [[0], [1]]
        interval = [[0, 1]]
        boundary = [[0], [1]]
        probe = discrete(2, 2)
        self.assertEqual(list(candidate_witnesses(
            target, interval, boundary, [(0, 0), (1, 1)], probe
        )), [False, True, True, False])
        self.assertEqual(list(candidate_witnesses(
            target, interval, boundary, [(0, 0), (1, 0)], probe
        )), [False] * 4)

    def test_repeated_image_faces_insert_degeneracies_in_order(self):
        target = [[0, 1]]
        triangle = [[0, 1, 2]]
        vertex_map = [(0, 1), (1, 0), (2, 0)]
        degree, sub_y, _, maps = _prepare(target, triangle, triangle, vertex_map)
        probe = cyclic_group_nerve(2, degree)
        images = {chain: n for n, layer in enumerate(sub_y) for chain in layer}
        fixed = _restriction(probe, maps, images)

        def chain(*faces):
            return tuple(map(frozenset, faces))

        self.assertEqual(fixed[chain([1], [1, 2], [0, 1, 2])], 1)  # (0, 1) = s_0(1)
        self.assertEqual(fixed[chain([0], [0, 1], [0, 1, 2])], 2)  # (1, 0) = s_1(1)
        self.assertEqual(len(subdivision(triangle, 2)[2]), 6)
        self.assertEqual(list(candidate_witnesses(
            target, triangle, triangle, vertex_map, probe
        )), [False] * 4)


if __name__ == "__main__":
    unittest.main()
