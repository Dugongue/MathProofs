"""Exact independent finite controls for the quantized training and support gadgets."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import product


def dot(left, right):
    return sum(x * y for x, y in zip(left, right))


def likelihood_denominator(target, score):
    odds = Fraction(2) ** score
    return (1 + odds) ** (target + 2) / odds ** (target + 1)


def verify_loss_transfer():
    parities = list(product((0, 1), repeat=2))
    palette = [(1, 0), (0, 1), (1, 1)]
    ternary = list(product((-1, 0, 1), repeat=2))
    labels = ((1, 0), (1, 1))
    penalty = Fraction(9, 8)

    def predictions(rows, column):
        return tuple(dot(row, column) for row in rows)

    for rows in product(parities, repeat=2):
        exactly_fit = all(
            any(tuple(x % 2 for x in predictions(rows, col)) == ys for col in parities)
            for ys in labels
        )
        assert exactly_fit == (rows[0] != rows[1] and (0, 0) not in rows)

    for rows in product(palette, repeat=2):
        square_loss = 0
        likelihood_ratio = Fraction(1)
        for targets in labels:
            square_loss += min(
                sum((score - target) ** 2 for score, target in zip(predictions(rows, col), targets))
                for col in ternary
            )
            likelihood_ratio *= min(
                likelihood_denominator(targets[0], scores[0])
                * likelihood_denominator(targets[1], scores[1])
                / (
                    likelihood_denominator(targets[0], targets[0])
                    * likelihood_denominator(targets[1], targets[1])
                )
                for scores in (predictions(rows, col) for col in ternary)
            )
        assert square_loss == int(rows[0] == rows[1])
        assert likelihood_ratio == penalty ** int(rows[0] == rows[1])
    ratios = [
        likelihood_denominator(target, score) / likelihood_denominator(target, target)
        for target in (0, 1)
        for score in (target - 1, target + 1)
    ]
    assert ratios == [penalty, penalty, Fraction(32, 27), Fraction(125, 108)]


EMPTY, A, B, C = range(4)
NONEMPTY = (A, B, C)
SUPPORTS = (EMPTY, A, B, C)


def intersection(left, right):
    return (left & right).bit_count()


def supports_column(rows, labels, mode="integer"):
    for col in SUPPORTS:
        if mode == "binary" and any(intersection(row, col) > 1 for row in rows):
            continue
        scores = [intersection(row, col) for row in rows]
        if mode == "boolean":
            scores = list(map(bool, scores))
        if all(target is None or score == target for score, target in zip(scores, labels)):
            return True
    return False


def verify_support_relations():
    for rows in product(NONEMPTY, repeat=3):
        assert supports_column(rows, (1, 1, 1)) == (len(set(rows)) != 3)
        if rows[0] in (A, B):
            assert supports_column(rows, (1, 0, 0)) == (
                rows[1] == rows[2] == C ^ rows[0]
            )
    for truth in product((False, True), repeat=3):
        x = B if truth[0] else A
        u = B if truth[1] else A
        v = A if truth[2] else B
        assert any(
            supports_column((u, y, B), (1, 1, 1))
            and supports_column((v, z, C), (1, 1, 1))
            and supports_column((x, y, z), (1, 1, 1))
            for y, z in product((B, C), (A, C))
        ) == any(truth)


def parity_feasible(edges):
    adjacency = defaultdict(list)
    for x, y, parity in edges:
        adjacency[x].append((y, parity))
        adjacency[y].append((x, parity))
    color = {}
    for vertex in adjacency:
        if vertex in color:
            continue
        color[vertex] = 0
        stack = [vertex]
        while stack:
            x = stack.pop()
            for y, parity in adjacency[x]:
                desired = color[x] ^ parity
                if y in color:
                    if color[y] != desired:
                        return False
                else:
                    color[y] = desired
                    stack.append(y)
    return True


def observation_lists(columns):
    active = {i for col in columns for i, value in enumerate(col) if value == 1}
    return [
        ([i for i in active if col[i] == 0], [i for i in active if col[i] == 1])
        for col in columns
    ]


def binary_completion_algorithm(columns):
    for side in (columns, list(zip(*columns))):
        mixed = observation_lists(side)
        if parity_feasible((x, y, 1) for zeros, ones in mixed for x in zeros for y in ones):
            return True
    return False


def boolean_completion_algorithm(columns):
    mixed = [(zeros, ones) for zeros, ones in observation_lists(columns) if zeros and ones]
    forced = {row for zeros, _ in mixed for row in zeros}
    edges = []
    for zeros, ones in mixed:
        edges.extend((zeros[0], row, 0) for row in zeros[1:])
        edges.extend((zeros[0], row, 1) for row in ones if row in forced)
    return parity_feasible(edges)


def brute_completion(columns, mode):
    return any(
        all(supports_column(rows, column, mode) for column in columns)
        for rows in product(SUPPORTS, repeat=3)
    )


def verify_algorithms():
    possible_columns = list(product((None, 0, 1), repeat=3))
    sparse_cases = 0
    for columns in product(possible_columns, repeat=3):
        assert boolean_completion_algorithm(columns) == brute_completion(columns, "boolean")
        assert binary_completion_algorithm(columns) == brute_completion(columns, "binary")
        if all(None in column for column in columns):
            sparse_cases += 1
            assert boolean_completion_algorithm(columns) == brute_completion(columns, "integer")
    return len(possible_columns) ** 3, sparse_cases


def compile_cubic(clauses):
    columns = []
    rational_rows = []
    pending = defaultdict(list)
    axis_a = (1, 0)
    axis_b = (0, 1)
    midpoint = (Fraction(1, 2), Fraction(1, 2))

    def new_row(vector):
        rational_rows.append(vector)
        return len(rational_rows) - 1

    def column(*observations):
        assert len(set(row for row, _ in observations)) == len(observations) <= 3
        columns.append(observations)

    def opposite_pair():
        a, b = new_row(axis_a), new_row(axis_b)
        column((a, 1), (b, 0))
        column((a, 0), (b, 1))
        return a, b

    def leaf(root, for_zero=False):
        row = new_row(rational_rows[root])
        pending[root].append(row)
        if for_zero:
            column((row, 1))
        return row

    def attach(parent, leaves):
        half = len(leaves) // 2
        if half == 1:
            children = leaves
        else:
            children = [new_row(rational_rows[parent][::-1]) for _ in range(2)]
        column((parent, 1), (children[0], 0), (children[1], 0))
        if half > 1:
            attach(children[0], leaves[:half])
            attach(children[1], leaves[half:])

    anchor_a, anchor_b = opposite_pair()
    variables = sorted({abs(literal) for clause in clauses for literal in clause})
    roots = {variable: opposite_pair() for variable in variables}

    def literal_leaf(literal):
        return leaf(roots[abs(literal)][literal < 0])

    for first, second, third in clauses:
        y, z, constant_c = [new_row(midpoint) for _ in range(3)]
        column((y, 1), (leaf(anchor_a, for_zero=True), 0))
        column((z, 1), (leaf(anchor_b, for_zero=True), 0))
        for anchor in (anchor_a, anchor_b):
            column((constant_c, 1), (leaf(anchor, for_zero=True), 0))
        column((literal_leaf(second), 1), (y, 1), (leaf(anchor_b), 1))
        column((literal_leaf(-third), 1), (z, 1), (constant_c, 1))
        column((literal_leaf(first), 1), (y, 1), (z, 1))

    for root, leaves in pending.items():
        capacity = 4
        while capacity < len(leaves):
            capacity *= 4
        for _ in range(capacity - len(leaves)):
            unused = new_row(rational_rows[root])
            leaves.append(unused)
            column((unused, 1))
        attach(root, leaves)
    degrees = Counter(row for observations in columns for row, _ in observations)
    assert max(degrees.values()) <= 3
    rational_columns = list(product((0, Fraction(1, 2), 1, 2), repeat=2))
    for observations in columns:
        assert any(
            all(dot(rational_rows[row], col) == target for row, target in observations)
            for col in rational_columns
        )
    return columns, len(rational_rows)


def check_cubic_feasibility(columns, row_count):
    relations = []
    for observations in columns:
        rows, labels = zip(*observations)
        tuples = [
            states for states in product(SUPPORTS, repeat=len(rows))
            if supports_column(states, labels)
        ]
        relations.append((rows, tuples))

    def search(domains):
        changed = True
        while changed:
            changed = False
            for rows, tuples in relations:
                allowed = [
                    states for states in tuples
                    if all(state in domains[row] for row, state in zip(rows, states))
                ]
                if not allowed:
                    return False
                for row, values in zip(rows, zip(*allowed)):
                    narrowed = set(values)
                    if narrowed != domains[row]:
                        domains[row] = narrowed
                        changed = True
        row = min(
            (i for i, domain in enumerate(domains) if len(domain) > 1),
            key=lambda i: len(domains[i]),
            default=None,
        )
        if row is None:
            return True
        for state in domains[row]:
            branch = domains.copy()
            branch[row] = {state}
            if search(branch):
                return True
        return False

    return search([set(SUPPORTS)] * row_count)


def verify_cubic_compiler():
    controls = [
        ([(1, 2, 3), (-1, -2, -3)], True),
        ([(1, 1, 1), (-1, -1, -1)], False),
        (list(product((1, -1), (2, -2), (3, -3))), False),
    ]
    for clauses, expected in controls:
        assert check_cubic_feasibility(*compile_cubic(clauses)) == expected
    return len(controls)


if __name__ == "__main__":
    verify_loss_transfer()
    verify_support_relations()
    full_cases, sparse_cases = verify_algorithms()
    print("Parity, squared-error, and logistic identities passed exact checks.")
    print("All support and clause truth tables passed exact checks.")
    print(f"Algorithms checked on {full_cases} masks and {sparse_cases} degree-two controls.")
    print(f"Cubic compiler and exact rational fit checked on {verify_cubic_compiler()} formulas.")
