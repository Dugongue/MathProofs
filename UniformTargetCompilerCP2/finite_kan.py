"""Finite Kan witnesses for nonextension of a map between finite complexes.

A positive witness is a map from sd Y into the coskeleton of a checked
finite truncated simplicial set whose composite with sd f has no extension.
The search emits a Boolean after each finite candidate or map test.
"""

from dataclasses import dataclass
from itertools import combinations, product
from math import prod


@dataclass(frozen=True)
class TruncatedSet:
    """Tables indexed by degree, operator index, and simplex index."""

    sizes: tuple
    faces: tuple
    degeneracies: tuple

    @property
    def degree(self):
        return len(self.sizes) - 1


def _compositions(total, length):
    for separators in combinations(range(total + length - 1), length - 1):
        positions = (-1, *separators, total + length - 1)
        yield tuple(right - left - 1 for left, right in zip(positions, positions[1:]))


def _tables(sizes):
    degree = len(sizes) - 1
    # Each group records its operator count, domain size, and codomain size.
    groups = [(n + 1, sizes[n], sizes[n - 1]) for n in range(1, degree + 1)]
    groups += [(n + 1, sizes[n], sizes[n + 1]) for n in range(degree)]
    count = prod(base ** (rows * columns) for rows, columns, base in groups)
    for number in range(count):
        tables = []
        for rows, columns, base in groups:
            table = []
            for _ in range(rows):
                row = []
                for _ in range(columns):
                    number, value = divmod(number, base)
                    row.append(value)
                table.append(tuple(row))
            tables.append(tuple(table))
        yield TruncatedSet(sizes, ((), *tables[:degree]), tuple(tables[degree:]))


def truncated_candidates(degree):
    """Enumerate all labeled candidates by total number of simplices."""
    if degree < 1:
        raise ValueError("truncation degree must be positive")
    total = 0
    while True:
        for sizes in _compositions(total, degree + 1):
            # The simplicial identities make each degeneracy map injective.
            if all(lower <= upper for lower, upper in zip(sizes, sizes[1:])):
                yield from _tables(sizes)
        total += 1


def is_simplicial(candidate):
    """Check table shapes and every simplicial identity within the truncation."""
    sizes, faces, degeneracies = candidate.sizes, candidate.faces, candidate.degeneracies
    k = candidate.degree
    if k < 1 or len(faces) != k + 1 or faces[0] or len(degeneracies) != k:
        return False
    if any(type(size) is not int or size < 0 for size in sizes):
        return False
    for n in range(1, k + 1):
        if len(faces[n]) != n + 1:
            return False
        if len(degeneracies[n - 1]) != n:
            return False
        if any(len(row) != sizes[n] or any(type(value) is not int or value not in range(sizes[n - 1])
                                         for value in row) for row in faces[n]):
            return False
        if any(len(row) != sizes[n - 1] or any(type(value) is not int or value not in range(sizes[n])
                                             for value in row)
               for row in degeneracies[n - 1]):
            return False

    for n in range(2, k + 1):
        for i, j in combinations(range(n + 1), 2):
            for x in range(sizes[n]):
                if faces[n - 1][i][faces[n][j][x]] != faces[n - 1][j - 1][faces[n][i][x]]:
                    return False
    for n in range(k - 1):
        for j in range(n + 1):
            for i in range(j + 1):
                for x in range(sizes[n]):
                    if degeneracies[n + 1][i][degeneracies[n][j][x]] != (
                        degeneracies[n + 1][j + 1][degeneracies[n][i][x]]
                    ):
                        return False
    for n in range(k):
        for j in range(n + 1):
            for i in range(n + 2):
                for x in range(sizes[n]):
                    actual = faces[n + 1][i][degeneracies[n][j][x]]
                    if i < j:
                        expected = degeneracies[n - 1][j - 1][faces[n][i][x]]
                    elif i <= j + 1:
                        expected = x
                    else:
                        expected = degeneracies[n - 1][j][faces[n][i - 1][x]]
                    if actual != expected:
                        return False
    return True


def _compatible(candidate, n, prescribed):
    if n == 1:
        return True
    faces = candidate.faces[n - 1]
    return all(faces[i][right] == faces[j - 1][left]
               for (i, left), (j, right) in combinations(prescribed, 2))


def _horns_fill(candidate):
    k = candidate.degree
    for n in range(1, k + 2):
        for missing in range(n + 1):
            indices = tuple(i for i in range(n + 1) if i != missing)
            if n <= k:
                fillers = {tuple(candidate.faces[n][i][x] for i in indices)
                           for x in range(candidate.sizes[n])}
            for images in product(range(candidate.sizes[n - 1]), repeat=n):
                prescribed = tuple(zip(indices, images))
                if not _compatible(candidate, n, prescribed):
                    continue
                if n <= k:
                    if images not in fillers:
                        return False
                elif not any(
                    _compatible(candidate, n, tuple(enumerate(
                        images[:missing] + (x,) + images[missing:]
                    ))) for x in range(candidate.sizes[k])
                ):
                    # A (k+1)-simplex in cosk_k is a compatible full boundary.
                    return False
    return True


def is_kan_coskeleton(candidate):
    """Check the finitely many horn dimensions relevant to the coskeleton."""
    return is_simplicial(candidate) and _horns_fill(candidate)


def subdivision(facets, degree):
    """List nondegenerate simplices of sd through degree, in face-chain order."""
    faces = dict.fromkeys(
        frozenset(face)
        for facet in facets
        for size in range(1, len(facet) + 1)
        for face in combinations(facet, size)
    )
    layers = [tuple((face,) for face in faces)]
    for _ in range(degree):
        if not layers[-1]:
            break
        next_layer = tuple(chain + (face,) for chain in layers[-1]
                           for face in faces if chain[-1] < face)
        if not next_layer:
            break
        layers.append(next_layer)
    return tuple(layers)


def _simplex_maps(layers, candidate, fixed=None):
    """Enumerate map assignments to nondegenerate ordered chains."""
    chains = tuple(chain for layer in layers for chain in layer)
    restrictions = {} if fixed is None else fixed
    images = {}
    stack = []
    index = 0
    while index >= 0:
        if index == len(chains):
            yield images.copy()
            index -= 1
            continue
        chain = chains[index]
        degree = len(chain) - 1
        if len(stack) == index:
            choices = (restrictions[chain],) if chain in restrictions else range(
                candidate.sizes[degree]
            )
            stack.append(iter(choices))
        for value in stack[index]:
            if degree == 0 or all(
                candidate.faces[degree][i][value] == images[chain[:i] + chain[i + 1:]]
                for i in range(degree + 1)
            ):
                images[chain] = value
                index += 1
                break
        else:
            stack.pop()
            images.pop(chain, None)
            index -= 1


def _compressed_image(chain, faces):
    weak_chain = tuple(faces[face] for face in chain)
    repeats = tuple(i for i, face in enumerate(weak_chain[:-1]) if face == weak_chain[i + 1])
    repeat_set = set(repeats)
    return tuple(face for i, face in enumerate(weak_chain) if i not in repeat_set), repeats


def _restriction(candidate, maps, images):
    fixed = {}
    for chain, reduced, repeats in maps:
        value = images[reduced]
        degree = len(reduced) - 1
        for index in repeats:
            value = candidate.degeneracies[degree][index][value]
            degree += 1
        fixed[chain] = value
    return fixed


def _prepare(Y, X, A, f):
    k = max(max(map(len, X), default=0), 1)
    sub_y, sub_x, sub_a = (subdivision(facets, k) for facets in (Y, X, A))
    x_faces = {chain[0] for chain in sub_x[0]}
    y_faces = {chain[0] for chain in sub_y[0]}
    mapping = dict(f)
    face_map = {face: frozenset(mapping[vertex] for vertex in face) for (face,) in sub_a[0]}
    if not face_map.keys() <= x_faces or not set(face_map.values()) <= y_faces:
        raise ValueError("expected A contained in X and a simplicial vertex map A -> Y")
    maps = tuple((chain, *_compressed_image(chain, face_map))
                 for layer in sub_a for chain in layer)
    return k, sub_y, sub_x, maps


def _test_candidate(candidate, sub_y, sub_x, maps):
    if not is_kan_coskeleton(candidate):
        yield False
        return
    tested = False
    for probe in _simplex_maps(sub_y, candidate):
        tested = True
        fixed = _restriction(candidate, maps, probe)
        sentinel = object()
        yield next(_simplex_maps(sub_x, candidate, fixed), sentinel) is sentinel
    if not tested:
        yield False


def candidate_witnesses(Y, X, A, f, candidate):
    """Run all map tests for one finite candidate of the required degree."""
    k, sub_y, sub_x, maps = _prepare(Y, X, A, f)
    if candidate.degree != k:
        raise ValueError(f"expected truncation degree {k}")
    yield from _test_candidate(candidate, sub_y, sub_x, maps)


def negative_witnesses(Y, X, A, f):
    """Enumerate machine-checkable probes of nonextension.

    Inputs are finite facet lists and a dictionary or list of vertex-image pairs.
    True certifies nonextension. Any prescribed finite witness is reached after
    finitely many stages, with no useful bound on that time promised.
    """
    k, sub_y, sub_x, maps = _prepare(Y, X, A, f)
    for candidate in truncated_candidates(k):
        yield from _test_candidate(candidate, sub_y, sub_x, maps)
