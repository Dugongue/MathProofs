import copy
import unittest

from mod2 import obstruction, verify_certificate
from recognize import recognize


class Mod2ObstructionTests(unittest.TestCase):
    def test_suspension_of_projective_plane(self):
        projective_plane = [
            [1, 2, 3], [1, 2, 4], [1, 3, 5], [1, 4, 6], [1, 5, 6],
            [2, 3, 6], [2, 4, 5], [2, 5, 6], [3, 4, 5], [3, 4, 6],
        ]
        target = [sorted([*face, apex]) for face in projective_plane for apex in (0, 7)]
        cone = [[*face, 8] for face in target]
        mapping = [[vertex, vertex] for vertex in range(8)]
        report = recognize(target)
        self.assertEqual(report["betti_numbers"], [1, 0, 0, 0])
        certificate = obstruction(target, cone, target, mapping)
        self.assertIsNotNone(certificate)
        self.assertEqual(certificate["degree"], 2)
        self.assertTrue(verify_certificate(target, cone, target, mapping, certificate))

        for field in ("chain", "cochain"):
            tampered = copy.deepcopy(certificate)
            tampered[field].append(tampered[field][0])
            self.assertFalse(verify_certificate(target, cone, target, mapping, tampered))
        tampered = copy.deepcopy(certificate)
        tampered["chain"].pop()
        self.assertFalse(verify_certificate(target, cone, target, mapping, tampered))

    def test_extendable_reordered_noninjective_map(self):
        target = [[88, 11], [77, 11]]
        x = [[9, 2, 5]]
        a = [[9, 2], [5, 9], [2, 5]]
        mapping = [[5, 11], [9, 88], [2, 11]]
        self.assertIsNone(obstruction(target, x, a, mapping))

    def test_degenerate_edge_in_nonextendable_map(self):
        target = [[10, 20], [20, 30], [10, 30]]
        x = [[0, 1, 2], [0, 2, 3]]
        a = [[1, 0], [2, 1], [3, 2], [0, 3]]
        mapping = [[1, 20], [0, 20], [2, 30], [3, 10]]
        certificate = obstruction(target, x, a, mapping)
        self.assertEqual(certificate["degree"], 1)
        self.assertEqual(certificate["chain"], x)
        self.assertTrue(verify_certificate(target, x, a, mapping, certificate))
        filled_target = [[10, 20, 30]]
        self.assertIsNone(obstruction(filled_target, x, a, mapping))
        self.assertFalse(verify_certificate(filled_target, x, a, mapping, certificate))

    def test_degree_zero_and_empty_boundary(self):
        target = [[20], [30]]
        x = [[0, 1]]
        a = [[1], [0]]
        mapping = [[0, 30], [1, 20]]
        certificate = obstruction(target, x, a, mapping)
        self.assertEqual(certificate["degree"], 0)
        self.assertTrue(verify_certificate(target, x, a, mapping, certificate))
        self.assertIsNone(obstruction(target, x, [], []))

    def test_invalid_map_and_malformed_certificate(self):
        with self.assertRaises(ValueError):
            obstruction([[20], [30]], [[0, 1]], [[0, 1]], [[0, 20], [1, 30]])
        self.assertFalse(verify_certificate([[20]], [[0]], [[0]], [[0, 20]], {}))


if __name__ == "__main__":
    unittest.main()