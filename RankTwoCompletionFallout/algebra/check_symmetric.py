from itertools import combinations_with_replacement, product
from random import Random


I = ((1, 0), (0, 1))
J = ((0, -1), (1, 0))
H = ((0, 1), (1, 0))
E = ((1, 0), (0, -1))


def neg(a):
    return tuple(tuple(-x for x in row) for row in a)


def det(a):
    return a[0][0] * a[1][1] - a[0][1] * a[1][0]


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1]


def mul(a, b):
    return tuple(tuple(dot(row, column) for column in zip(*b)) for row in a)


def inverse(a):
    sign = det(a)
    assert abs(sign) == 1
    return ((sign * a[1][1], -sign * a[0][1]), (-sign * a[1][0], sign * a[0][0]))


def transpose(a):
    return tuple(zip(*a))


def shear(a):
    return ((1, a), (0, 1))


def period_four_power(a, exponent):
    result = I
    for _ in range(exponent % 4):
        result = mul(result, a)
    return result


def residue(a, modulus):
    return tuple(tuple(x % modulus for x in row) for row in a)


SL2_MOD4 = [
    ((a, b), (c, d))
    for a, b, c, d in product(range(4), repeat=4)
    if (a * d - b * c) % 4 == 1
]


def conjugacy_test(candidate, anchor_twist):
    sign = det(anchor_twist)
    if det(candidate) != sign or mul(candidate, candidate) != (I if sign == -1 else neg(I)):
        return False
    if sign == -1:
        return (residue(candidate, 2) == I) == (residue(anchor_twist, 2) == I)
    return any(
        residue(mul(candidate, g), 4) == residue(mul(g, anchor_twist), 4)
        for g in SL2_MOD4
    )


def check_tree(anchors, lifts, orientations):
    twist = mul(J, anchors)
    sign = det(twist)
    extension = I if sign == 1 else E
    assert mul(twist, twist) == (I if sign == -1 else neg(I))
    prim = [(g[0][0], g[1][0]) for g in lifts]
    n = len(prim)
    edges = []
    graph = [[] for _ in range(n)]
    for idx, (i, j) in enumerate(orientations):
        yi = mul(inverse(lifts[i]), mul(twist, lifts[j]))
        xi = mul(yi, extension)
        assert det(xi) == 1
        assert xi[1][0] == dot(prim[i], tuple(dot(row, prim[j]) for row in anchors))
        edges.append((i, j, yi))
        if i != j:
            graph[i].append((j, idx, -1, yi))
            graph[j].append((i, idx, 1, inverse(yi)))

    seen = {}
    tree = set()
    for root in range(n):
        if root in seen:
            continue
        seen[root] = (root, 0, I)
        stack = [root]
        while stack:
            node = stack.pop()
            _, k, transfer = seen[node]
            for neighbor, idx, step, multiplier in graph[node]:
                if neighbor in seen:
                    continue
                seen[neighbor] = root, k + step, mul(transfer, multiplier)
                tree.add(idx)
                stack.append(neighbor)

    diagonal_checks = 0
    for idx, (i, j, y) in enumerate(edges):
        if idx in tree:
            continue
        root, ki, pi = seen[i]
        root_j, kj, pj = seen[j]
        assert root == root_j
        assert mul(mul(period_four_power(twist, ki), lifts[root]), pi) == lifts[i]
        word = mul(mul(pj, inverse(y)), inverse(pi))
        k = (ki - kj - 1) % 4
        g = lifts[root]
        assert word == mul(inverse(g), mul(period_four_power(twist, k), g))
        if k % 2:
            w = word if k == 1 else inverse(word)
            assert conjugacy_test(w, twist)
        diagonal_checks += i == j
    return diagonal_checks


def main():
    rng = Random(808193)

    def sample_sl2():
        out = I
        for _ in range(3):
            out = mul(out, mul(shear(rng.randrange(-30, 31)), J))
        return out

    diagonal_checks = 0
    for _ in range(160):
        basis = sample_sl2()
        core = rng.choice([I, neg(I), H, E])
        anchor = mul(transpose(basis), mul(core, basis))
        vertices = [sample_sl2() for _ in range(8)]
        orientations = []
        for i, j in combinations_with_replacement(range(8), 2):
            if rng.randrange(3):
                orientations.append((i, j) if rng.randrange(2) else (j, i))
        diagonal_checks += check_tree(anchor, vertices, orientations)

    for _ in range(120):
        change = sample_sl2()
        positive = mul(change, mul(J, inverse(change)))
        negative = neg(positive)
        assert conjugacy_test(positive, J)
        assert not conjugacy_test(negative, J)
        assert not conjugacy_test(positive, neg(J))
        assert conjugacy_test(negative, neg(J))
        split = mul(change, mul(E, inverse(change)))
        swap = mul(change, mul(H, inverse(change)))
        assert conjugacy_test(split, E) and not conjugacy_test(split, H)
        assert conjugacy_test(swap, H) and not conjugacy_test(swap, E)

    print(f"Checked 160 twisted tree systems, including {diagonal_checks} prescribed diagonal loops.")
    print("Verified 120 conjugates for each of the four modular conjugacy classes.")


if __name__ == "__main__":
    main()
