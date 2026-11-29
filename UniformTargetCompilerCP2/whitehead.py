"""An oriented simplicial block for the Whitehead map S³ → S² ∨ S²."""

from itertools import combinations


INNER = (1, 2, 3)
OUTER = (4, 5, 6)


def _disk():
    """Oriented triangles and boundary edges of an annulus with its inner cap."""
    triangles = [INNER]
    edges = []
    for i in range(3):
        j = (i + 1) % 3
        outer_i, outer_j = OUTER[i], OUTER[j]
        inner_i, inner_j = INNER[i], INNER[j]
        edges.append((outer_i, outer_j))
        triangles.append((outer_i, outer_j, inner_j))
        triangles.append((outer_i, inner_j, inner_i))
    return triangles, edges


def _sign(vertices):
    inversions = sum(a > b for i, a in enumerate(vertices) for b in vertices[i + 1 :])
    return -1 if inversions % 2 else 1


def _staircase(left, right):
    """Oriented product simplexes, listed in the lexicographic vertex order."""
    sign = _sign(left) * _sign(right)
    left = sorted(left)
    right = sorted(right)
    left_dim = len(left) - 1
    steps = left_dim + len(right) - 1
    for horizontal in combinations(range(steps), left_dim):
        parity = sum(position - index for index, position in enumerate(horizontal)) % 2
        horizontal = set(horizontal)
        a = b = 0
        simplex = [(left[a], right[b])]
        for step in range(steps):
            if step in horizontal:
                a += 1
            else:
                b += 1
            simplex.append((left[a], right[b]))
        yield tuple(simplex), -sign if parity else sign


def whitehead_block():
    """Return facets, vertex images, and one signed facet of the 3-sphere.

    Vertex images are (0, i) for the first tetrahedral 2-sphere, (1, i)
    for the second, and (-1, 0) at their common basepoint. Nonbasepoint
    indices are 1, 2, 3. The oriented facet is a vertex order and may
    differ from the increasing order used in the facet list.
    """
    triangles, edges = _disk()
    pairs = [
        (left, right) for left in INNER + OUTER for right in INNER + OUTER
        if left in OUTER or right in OUTER
    ]
    names = {pair: i for i, pair in enumerate(pairs)}

    signs = {}
    # The product-boundary sign on D × ∂D is positive because dim D = 2.
    for left, right in ((edges, triangles), (triangles, edges)):
        for left_simplex in left:
            for right_simplex in right:
                for simplex, sign in _staircase(left_simplex, right_simplex):
                    signs[tuple(names[pair] for pair in simplex)] = sign

    left_right_map = {}
    for vertex, (left, right) in enumerate(pairs):
        if left in INNER:
            left_right_map[vertex] = (0, left)
        elif right in INNER:
            left_right_map[vertex] = (1, right)
        else:
            left_right_map[vertex] = (-1, 0)

    facets = sorted(signs)
    chosen = facets[0]
    oriented_facet = chosen if signs[chosen] > 0 else (chosen[1], chosen[0], *chosen[2:])
    return [list(face) for face in facets], left_right_map, oriented_facet
