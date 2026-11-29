from collections import defaultdict, deque
from itertools import combinations
import unittest

from recognize import SparseBasis, coboundary_columns, ordered_faces
from whitehead import INNER, OUTER, _disk, whitehead_block


def orientation(vertices):
    inversions = sum(a > b for i, a in enumerate(vertices) for b in vertices[i + 1 :])
    return 1 if inversions % 2 == 0 else -1


class WhiteheadBlockTests(unittest.TestCase):
    def setUp(self):
        self.facets, self.images, self.oriented = whitehead_block()

    def test_disk_boundary_and_tetrahedral_degree(self):
        triangles, edges = _disk()
        boundary = defaultdict(int)
        nondegenerate = []
        for triangle in triangles:
            for i in range(3):
                edge = triangle[:i] + triangle[i + 1 :]
                boundary[tuple(sorted(edge))] += (-1) ** i * orientation(edge)
            image = tuple(v if v in INNER else 0 for v in triangle)
            if len(set(image)) == 3:
                nondegenerate.append(image)
        self.assertEqual(
            {edge: sign for edge, sign in boundary.items() if sign},
            {tuple(sorted(edge)): orientation(edge) for edge in edges},
        )
        self.assertEqual(
            sorted(tuple(sorted(face)) for face in nondegenerate),
            list(combinations(range(4), 3)),
        )
        self.assertEqual(
            {tuple(sorted(face)): orientation(face) for face in nondegenerate},
            {face: (-1) ** missing for missing in range(4)
             for face in [tuple(v for v in range(4) if v != missing)]},
        )

    def test_sphere_counts_and_wedge_images(self):
        self.assertEqual(self.facets, sorted(self.facets))
        self.assertTrue(all(face == sorted(set(face)) and len(face) == 4 for face in self.facets))
        self.assertEqual(len({tuple(face) for face in self.facets}), len(self.facets))
        face_counts = [
            len({face for facet in self.facets for face in combinations(facet, size)})
            for size in range(1, 5)
        ]
        self.assertEqual(face_counts, [27, 153, 252, 126])
        self.assertEqual(sum((-1) ** i * count for i, count in enumerate(face_counts)), 0)
        self.assertEqual(set(self.images), set(range(face_counts[0])))
        self.assertEqual(sum(value == (-1, 0) for value in self.images.values()), 9)
        for face in self.facets:
            image = {self.images[vertex] for vertex in face}
            self.assertTrue(all(side in (0, 1) and index in INNER
                                for side, index in image - {(-1, 0)}))
            self.assertLessEqual(len({side for side, _ in image} - {-1}), 1)
            self.assertLessEqual(len(image), 3)

    def signed_tetrahedra(self):
        incidence = defaultdict(list)
        facets = [tuple(face) for face in self.facets]
        for tetrahedron in facets:
            for i in range(4):
                triangle = tetrahedron[:i] + tetrahedron[i + 1 :]
                incidence[triangle].append((tetrahedron, (-1) ** i))
        neighbors = defaultdict(list)
        for occurrences in incidence.values():
            self.assertEqual(len(occurrences), 2)
            (left, a), (right, b) = occurrences
            neighbors[left].append((right, -a * b))
            neighbors[right].append((left, -a * b))

        chosen = tuple(sorted(self.oriented))
        self.assertIn(chosen, facets)
        signs = {chosen: orientation(self.oriented)}
        queue = deque([chosen])
        while queue:
            face = queue.popleft()
            for neighbor, transport in neighbors[face]:
                sign = signs[face] * transport
                if neighbor in signs:
                    self.assertEqual(signs[neighbor], sign)
                else:
                    signs[neighbor] = sign
                    queue.append(neighbor)
        self.assertEqual(len(signs), len(facets))
        return signs

    def test_orientations_close_and_match_both_product_sides(self):
        signs = self.signed_tetrahedra()
        pairs = [
            (a, b) for a in INNER + OUTER for b in INNER + OUTER
            if a in OUTER or b in OUTER
        ]
        labels = {pair: i for i, pair in enumerate(pairs)}
        oriented_examples = (
            ((4, 1), (5, 1), (5, 2), (5, 3)),
            ((1, 4), (2, 4), (3, 4), (3, 5)),
        )
        for example in oriented_examples:
            face = tuple(labels[pair] for pair in example)
            self.assertEqual(signs[face], 1)

    def test_folded_map_has_hopf_invariant_two(self):
        # The fold uses only the second coordinate of the vertex image.
        ordered = sorted(self.images, key=lambda vertex: (self.images[vertex][1], vertex))
        positions = {vertex: index for index, vertex in enumerate(ordered)}
        chain = {}
        for face, sign in self.signed_tetrahedra().items():
            renamed = tuple(positions[vertex] for vertex in face)
            chain[tuple(sorted(renamed))] = sign * orientation(renamed)
        faces = ordered_faces(chain)
        indices = [{face: index for index, face in enumerate(layer)} for layer in faces]
        pullback = {
            index: 1 for index, face in enumerate(faces[2])
            if tuple(self.images[ordered[vertex]][1] for vertex in face) == (1, 2, 3)
        }
        image = SparseBasis()
        for index, column in enumerate(coboundary_columns(faces, indices, 1)):
            image.add(column, {index: 1})
        remainder, primitive = image.reduce(pullback)
        self.assertFalse(remainder)
        # Whitehead's formula, using the simplicial Alexander–Whitney cup product.
        hopf = sum(
            sign * primitive.get(indices[1][face[:2]], 0)
            * pullback.get(indices[2][face[1:]], 0)
            for face, sign in chain.items()
        )
        self.assertEqual(hopf, 2)


if __name__ == "__main__":
    unittest.main()
