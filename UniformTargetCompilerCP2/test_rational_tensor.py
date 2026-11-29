from itertools import combinations
import json
import unittest

from cp2_geometry import cp2_model
from rational_tensor import critical_tensors, evaluate_tensor, polarize, tensor_for_degrees
from recognize import recognize


def _sphere(dimension, fresh=1):
    return [list(face) for face in combinations([0, *range(fresh, fresh + dimension + 1)], dimension + 1)]


def _connected_sum(facets):
    removed = facets[0]
    swap = dict(zip(removed, [removed[1], removed[0], *removed[2:]]))
    first = facets[1:]
    second = [[swap.get(v, v + 10) for v in face] for face in first]
    return first + second


class RationalTensorTests(unittest.TestCase):
    def test_cp2_integral_cocycle_and_cubic_factorial(self):
        facets, _, _ = cp2_model()
        labels = [f"v{9-v}" for v in range(10)]
        data = {"vertices": labels, "maximal_simplices": [[labels[v] for v in face] for face in facets]}
        result = critical_tensors(data)
        self.assertEqual(result["relation_degree"], 6)
        self.assertEqual(result["arity"], 3)
        self.assertEqual(result["relations"], [{"id": 0, "terms": [[[0, 0, 0], 1]]}])
        generator, = result["generators"]
        cochain = {tuple(simplex): value for simplex, value in generator["cocycle"]}
        self.assertTrue(cochain)
        self.assertTrue(set(v for face in cochain for v in face) <= set(labels))
        for face in {simplex for facet in data["maximal_simplices"] for simplex in combinations(facet, 4)}:
            self.assertEqual(sum((-1) ** i * cochain.get(face[:i] + face[i+1:], 0) for i in range(4)), 0)
        self.assertEqual(json.loads(json.dumps(result)), result)
        tensor = tensor_for_degrees(result, [2, 2, 2])
        self.assertEqual(evaluate_tensor(tensor, [{0: 2}, {0: 3}, {0: 5}]), [180])
        self.assertIsNone(tensor_for_degrees(result, [2, 4]))

    def test_nonmonomial_kernel_in_critical_degree(self):
        facets, _, _ = cp2_model()
        data = _connected_sum(facets)
        result = critical_tensors(data)
        self.assertEqual(result["relation_degree"], recognize(data)["first_relation_degree"])
        self.assertEqual(result["arity"], 2)
        self.assertEqual(len(result["relations"]), 2)
        self.assertTrue(any(len(relation["terms"]) > 1 for relation in result["relations"]))
        tensor, = result["tensors"]
        self.assertEqual(evaluate_tensor(tensor, [{0: 1}, {1: 1}]),
                         evaluate_tensor(tensor, [{1: 1}, {0: 1}]))

    def test_odd_repeated_degree_and_degree_reorder(self):
        result = critical_tensors(_sphere(3) + _sphere(3, 5))
        block, = result["tensors"]
        self.assertEqual(result["relations"], [{"id": 0, "terms": [[[0, 1], 1]]}])
        self.assertEqual(evaluate_tensor(block, [{0: 1}, {1: 1}]), [1])
        self.assertEqual(evaluate_tensor(block, [{1: 1}, {0: 1}]), [-1])
        self.assertEqual(evaluate_tensor(block, [{0: 2}, {0: 3}]), [0])
        result = critical_tensors(_sphere(3) + _sphere(5, 5))
        block = tensor_for_degrees(result, [5, 3])
        self.assertEqual(evaluate_tensor(block, [{1: 1}, {0: 1}]), [-1])

    def test_filter_word_length_and_even_permutations(self):
        relations = [{"id": 0, "terms": [[[0, 0, 1], 3], [[2, 3], 7]]}]
        block, = polarize(relations, [2, 2, 3, 3], 3)
        self.assertEqual(block["entries"], [{"indices": [0, 0, 1], "values": [6]},
                                             {"indices": [0, 1, 0], "values": [6]},
                                             {"indices": [1, 0, 0], "values": [6]}])
        block, = polarize(relations, [2, 2, 3, 3], 2)
        self.assertEqual(block["entries"], [{"indices": [2, 3], "values": [7]},
                                             {"indices": [3, 2], "values": [-7]}])

    def test_relation_free_and_disconnected(self):
        self.assertIsNone(critical_tensors(_sphere(3)))
        self.assertIsNone(critical_tensors([[0, 1, 2]]))
        with self.assertRaisesRegex(ValueError, "connected"):
            critical_tensors([[0], [1]])
        with self.assertRaisesRegex(ValueError, "simple-connectivity"):
            critical_tensors(_sphere(1))


if __name__ == "__main__":
    unittest.main()
