import argparse
import json
from fractions import Fraction
from functools import cmp_to_key
from itertools import combinations, permutations, product
from math import gcd
from pathlib import Path
from random import Random


def determinant(u, v):
    return u[0] * v[1] - u[1] * v[0]


def dot(u, v):
    return u[0] * v[0] + u[1] * v[1]


def unipotent(t):
    return ((1, t), (0, 1))


def multiply(a, b):
    return tuple(tuple(dot(row, column) for column in zip(*b)) for row in a)


def inverse(a):
    return ((a[1][1], -a[0][1]), (-a[1][0], a[0][0]))


def bezout(a, b):
    old_r, r = abs(a), abs(b)
    old_s, s = 1, 0
    old_t, t = 0, 1
    while r:
        q, remainder = divmod(old_r, r)
        old_r, r = r, remainder
        old_s, s = s, old_s - q * s
        old_t, t = t, old_t - q * t
    assert old_r == 1
    return old_s * (-1 if a < 0 else 1), old_t * (-1 if b < 0 else 1)


def double_coset(matrix):
    a, d = matrix[0][0], matrix[1][0]
    if d == 0:
        return 0, ((a, 0), (0, a)), a * matrix[0][1]
    residue = a % abs(d)
    u, v = bezout(residue, d)
    representative = ((residue, -v), (d, u))
    left = (a - residue) // d
    right_factor = multiply(inverse(multiply(unipotent(left), representative)), matrix)
    assert right_factor == unipotent(right_factor[0][1])
    return left, representative, right_factor[0][1]


def edge(a, b):
    return (a, b) if a < b else (b, a)


def crosses(first, second):
    a, b = first
    c, d = second
    return a < c < b < d or c < a < d < b


def realize_directions(count, required_edges):
    if count <= 2:
        return [(1, 0), (0, 1)][:count]
    edges = set(required_edges)
    assert not any(crosses(a, b) for a, b in combinations(edges, 2))
    for u, v in combinations(range(count), 2):
        if not any(crosses((u, v), other) for other in edges):
            edges.add((u, v))

    ears = []
    polygon = list(range(count))
    while len(polygon) > 3:
        for i, point in enumerate(polygon):
            left = polygon[i - 1]
            right = polygon[(i + 1) % len(polygon)]
            if edge(left, right) in edges:
                ears.append((left, point, right))
                polygon.pop(i)
                break
        else:
            raise AssertionError("triangulation has no ear")
    cut = polygon[0]
    vectors = dict(zip(polygon, [(1, 0), (1, 1), (0, 1)]))
    for left, point, right in reversed(ears):
        u, v = vectors[left], vectors[right]
        assert abs(determinant(u, v)) == 1
        right_sign = -1 if right == cut else 1
        vectors[point] = (u[0] + right_sign * v[0], u[1] + right_sign * v[1])

    ordered = [vectors[i] if i >= cut else (-vectors[i][0], -vectors[i][1]) for i in range(count)]
    assert all(determinant(a, b) > 0 for a, b in combinations(ordered, 2))
    assert all(determinant(ordered[a], ordered[b]) == 1 for a, b in edges)
    return ordered


def verify_labels(data, row_factors, column_factors):
    return all(
        value is None or dot(row_factors[i], column_factors[j]) == value
        for i, row in enumerate(data)
        for j, value in enumerate(row)
    )


def signed_constraints(data):
    row_count = len(data)
    labels = [
        (i, row_count + j, value)
        for i, row in enumerate(data)
        for j, value in enumerate(row)
        if value is not None
    ]
    if any(value not in (-1, 0, 1) for _, _, value in labels):
        raise ValueError("unit-label mode accepts only -1, 0, 1 and null")
    active = {vertex for a, b, value in labels if value for vertex in (a, b)}
    return active, [(a, b, value) for a, b, value in labels if a in active and b in active]


def decode_certificate(data, directions, signs):
    active, constraints = signed_constraints(data)
    assert set(directions) == set(signs) == active
    count = len(set(directions.values()))
    assert set(directions.values()) == set(range(count))
    assert all(sign in (-1, 1) for sign in signs.values())
    required_edges = set()
    for a, b, value in constraints:
        left, right = directions[a], directions[b]
        if value == 0:
            assert left == right
        else:
            assert left != right
            assert value == signs[a] * signs[b] * (1 if left < right else -1)
            required_edges.add(edge(left, right))
    vectors = realize_directions(count, required_edges)

    def vector(vertex):
        if vertex not in active:
            return 0, 0
        x, y = vectors[directions[vertex]]
        return signs[vertex] * x, signs[vertex] * y

    row_factors = [vector(i) for i in range(len(data))]
    rotated_columns = [vector(len(data) + j) for j in range(len(data[0]))]
    column_factors = [(y, -x) for x, y in rotated_columns]
    assert verify_labels(data, row_factors, column_factors)
    return row_factors, column_factors


def signs_for_order(active, constraints, directions):
    graph = {v: [] for v in active}
    for a, b, value in constraints:
        if value:
            expected = value * (1 if directions[a] < directions[b] else -1)
            graph[a].append((b, expected))
            graph[b].append((a, expected))
    signs = {}
    for vertex in active:
        if vertex in signs:
            continue
        signs[vertex] = 1
        stack = [vertex]
        while stack:
            current = stack.pop()
            for other, pair_sign in graph[current]:
                target = signs[current] * pair_sign
                if other in signs:
                    if signs[other] != target:
                        return None
                else:
                    signs[other] = target
                    stack.append(other)
    return signs


def unit_completion(data):
    """Exact exponential search over ordered direction partitions for small inputs."""
    active, constraints = signed_constraints(data)
    parents = {v: v for v in active}

    def root(v):
        while parents[v] != v:
            v = parents[v]
        return v

    for a, b, value in constraints:
        if not value:
            parents[root(a)] = root(b)
    roots = sorted({root(v) for v in active})
    nonzero_pairs = {(root(a), root(b)) for a, b, value in constraints if value}
    if any(a == b for a, b in nonzero_pairs):
        return None
    assigned = {}
    forbidden = {v: set() for v in roots}
    for a, b in nonzero_pairs:
        forbidden[a].add(b)
        forbidden[b].add(a)

    def search(index, count):
        if index == len(roots):
            for order in permutations(range(count)):
                edges = {edge(order[assigned[a]], order[assigned[b]]) for a, b in nonzero_pairs}
                if any(crosses(a, b) for a, b in combinations(edges, 2)):
                    continue
                directions = {v: order[assigned[root(v)]] for v in active}
                signs = signs_for_order(active, constraints, directions)
                if signs is not None:
                    return decode_certificate(data, directions, signs)
            return None

        vertex = roots[index]
        blocked = {assigned[other] for other in forbidden[vertex] if other in assigned}
        for direction in range(count + 1):
            if direction not in blocked:
                assigned[vertex] = direction
                answer = search(index + 1, max(count, direction + 1))
                if answer is not None:
                    return answer
        assigned.pop(vertex, None)
        return None

    return search(0, 0)


def certificate_from_factors(data, rows, columns):
    active, _ = signed_constraints(data)
    vectors = rows + [(-y, x) for x, y in columns]
    canonical = {}
    signs = {}
    for i in active:
        x, y = vectors[i]
        assert gcd(x, y) == 1
        signs[i] = 1 if y > 0 or (y == 0 and x > 0) else -1
        canonical[i] = signs[i] * x, signs[i] * y
    order = sorted(set(canonical.values()), key=cmp_to_key(lambda a, b: -determinant(a, b)))
    directions = {i: order.index(canonical[i]) for i in active}
    return directions, signs


def graph_instance(vertex_count, oriented_edges):
    cols = len(oriented_edges)
    data = [[None] * (cols + 2) for _ in range(vertex_count + 2)]
    for j, (tail, head) in enumerate(oriented_edges):
        data[tail][j] = 1
        data[head][j] = 0
    for i, j in product(range(2), repeat=2):
        data[vertex_count + i][cols + j] = int(i == j)
    return data


def binary_degree_two_completion(data):
    active = [i for i, row in enumerate(data) if 1 in row]
    columns = [[(i, value) for i, value in enumerate(column) if value is not None] for column in zip(*data)]
    assert all(len(column) <= 2 for column in columns)
    inequality_edges = []
    for column in columns:
        if len(column) == 2 and column[0][1] != column[1][1] and all(i in active for i, _ in column):
            inequality_edges.append((column[0][0], column[1][0]))

    for coloring in product(range(3), repeat=len(active)):
        colors = dict(zip(active, coloring))
        if all(colors[i] != colors[j] for i, j in inequality_edges):
            break
    else:
        return None

    representatives = [(1, 0), (0, 1), (1, 1)]
    rows = [representatives[colors[i]] if i in colors else (0, 0) for i in range(len(data))]
    factors = []
    for column in columns:
        constraints = {rows[i]: value for i, value in column if i in colors}
        if not any(constraints.values()):
            factors.append((0, 0))
        elif len(constraints) == 1:
            v = next(iter(constraints))
            factors.append((1, 0) if v[0] else (0, 1))
        else:
            (u, x), (v, y) = constraints.items()
            det = determinant(u, v)
            assert abs(det) == 1
            factors.append(((x * v[1] - y * u[1]) // det, (u[0] * y - v[0] * x) // det))
    assert all(value in (-1, 0, 1) for vec in rows + factors for value in vec)
    assert verify_labels(data, rows, factors)
    return rows, factors


def fibonacci(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("matrix", nargs="?", type=Path, help="JSON matrix with null for each unobserved entry")
    args = parser.parse_args()
    if args.matrix:
        data = json.loads(args.matrix.read_text(encoding="utf-8"))
        if not data or not data[0] or any(len(row) != len(data[0]) for row in data):
            parser.error("matrix must be nonempty and rectangular")
        completion = unit_completion(data)
        print(json.dumps({"feasible": completion is not None, "factors": completion}))
        return

    cosets = 0
    for d in range(-40, 41):
        residues = range(abs(d)) if d else (-1, 1)
        for a in residues:
            if gcd(a, d) != 1:
                continue
            u, v = bezout(a, d)
            representative = ((a, -v), (d, u))
            for left, right in product((-5, 0, 7), repeat=2):
                original = multiply(multiply(unipotent(left), representative), unipotent(right))
                extracted_left, extracted_rep, extracted_right = double_coset(original)
                assert extracted_rep == representative
                assert multiply(multiply(unipotent(extracted_left), extracted_rep), unipotent(extracted_right)) == original
                cosets += 1

    triangle = graph_instance(3, [(0, 1), (1, 2), (2, 0)])
    assert unit_completion(triangle) is not None
    assert binary_degree_two_completion(triangle) is not None
    k4 = graph_instance(4, [(0, 1), (1, 2), (2, 3), (3, 0), (0, 2), (1, 3)])
    assert unit_completion(k4) is None
    assert binary_degree_two_completion(k4) is None
    rational_only = [
        [1, 0, None],
        [0, 1, None],
        [1, 1, 1],
        [1, None, 0],
        [None, 1, 0],
    ]
    half = Fraction(1, 2)
    assert verify_labels(rational_only, [(1, 0), (0, 1), (1, 1), (1, -1), (-1, 1)], [(1, 0), (0, 1), (half, half)])
    assert unit_completion(rational_only) is None

    column_types = [col for col in product((None, 0, 1), repeat=3) if None in col]
    for columns in product(column_types, repeat=2):
        matrix = list(zip(*columns))
        assert (unit_completion(matrix) is None) == (binary_degree_two_completion(matrix) is None)

    rng = Random(84217)
    primitive = [(x, y) for x, y in product(range(-9, 10), repeat=2) if gcd(x, y) == 1]
    for _ in range(400):
        rows = rng.choices(primitive, k=rng.randint(3, 15))
        cols = rng.choices(primitive, k=rng.randint(3, 15))
        data = []
        for row in rows:
            values = [dot(row, col) for col in cols]
            data.append([value if value in (-1, 0, 1) and rng.randrange(4) else None for value in values])
        directions, signs = certificate_from_factors(data, rows, cols)
        chosen_rows, chosen_cols = decode_certificate(data, directions, signs)
        bound = fibonacci(max(1, len(set(directions.values())) - 1))
        assert all(abs(x) <= bound for v in chosen_rows + chosen_cols for x in v)

    print(f"Verified {cosets} signed double-coset decompositions.")
    print("Solved the triangle, rejected K4 and the binary 5 by 3 rational-only example over the integers.")
    print(f"Cross-checked graph coloring against general unit search on {len(column_types) ** 2} sparse binary instances.")
    print("Reconstructed and verified 400 seeded unit-label completions within the Fibonacci bound.")


if __name__ == "__main__":
    main()
