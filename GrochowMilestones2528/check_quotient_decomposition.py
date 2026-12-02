"""Exact controls for the disjoint-support and abelian decompositions."""

from itertools import permutations, product
from random import Random


PERMS = tuple(permutations(range(3)))
MUL = tuple(tuple(PERMS.index(tuple(a[b[i]] for i in range(3))) for b in PERMS) for a in PERMS)
INV = tuple(row.index(0) for row in MUL)
SIGN = tuple(sum(a[i] > a[j] for i in range(3) for j in range(i + 1, 3)) % 2 for a in PERMS)


def mul(a, b):
    return tuple(MUL[x][y] for x, y in zip(a, b))


def inverse(a):
    return tuple(INV[x] for x in a)


def restrict(a, mask):
    return tuple(x if mask & (1 << i) else 0 for i, x in enumerate(a))


def partitions(cuts, indices):
    signatures = {}
    for i in indices:
        signature = tuple(bool(cut & (1 << i)) for cut in cuts)
        signatures[signature] = signatures.get(signature, 0) | (1 << i)
    return tuple(sorted(signatures.values()))


def brute(group, indices):
    masks = (sum(f << i for i, f in zip(indices, bits)) for bits in product((0, 1), repeat=len(indices)))
    return partitions([m for m in masks if all(restrict(g, m) in group for g in group)], indices)


def relation_partition(images, combine, one):
    relations = []
    for values in product(*images):
        total = one
        for value in values:
            total = combine(total, value)
        if total == one:
            relations.append(values)
    cuts = []
    for mask in range(1 << len(images)):
        for values in relations:
            total = one
            for i, value in enumerate(values):
                if mask & (1 << i):
                    total = combine(total, value)
            if total != one:
                break
        else:
            cuts.append(mask)
    return partitions(cuts, range(len(images)))


def merge(group, left_blocks, right_blocks, identity):
    left_mask, right_mask = sum(left_blocks), sum(right_blocks)
    lift_left = {restrict(h, left_mask): h for h in group}
    lift_right = {restrict(h, right_mask): h for h in group}
    n_left = [h for h in group if restrict(h, left_mask) == identity]
    n_right = [h for h in group if restrict(h, right_mask) == identity]
    normal = {mul(x, y) for x, y in product(n_left, n_right)}
    quo = {}
    for h in sorted(group):
        if h not in quo:
            for n in normal:
                quo[mul(h, n)] = h

    def combine(x, y):
        return quo[mul(x, y)]

    blocks = left_blocks + right_blocks
    left_images = [{quo[lift_left[restrict(h, b)]] for h in group} for b in left_blocks]
    right_images = [{quo[lift_right[restrict(h, b)]] for h in group} for b in right_blocks]
    parts = [{i} for i in range(len(blocks))]
    for i, a_set in enumerate(left_images):
        for j, b_set in enumerate(right_images, start=len(left_blocks)):
            if any(combine(a, b) != combine(b, a) for a, b in product(a_set, b_set)):
                first = next(part for part in parts if i in part)
                second = next(part for part in parts if j in part)
                if first != second:
                    parts.remove(first)
                    parts.remove(second)
                    parts.append(first | second)
    graph_blocks = [sum(blocks[i] for i in part) for part in parts]
    images = []
    quotient_elements = set(quo.values())
    for block in graph_blocks:
        deltas = {
            combine(lift_left[restrict(h, block & left_mask)], inverse(lift_right[restrict(h, block & right_mask)]))
            for h in group
        }
        assert all(combine(a, b) == combine(b, a) for a, b in product(deltas, quotient_elements))
        images.append(deltas)
    joined = relation_partition(images, combine, quo[identity])
    return tuple(sorted(sum(b for i, b in enumerate(graph_blocks) if j & (1 << i)) for j in joined))


def check_merge(group, indices, identity):
    if len(indices) == 1:
        return (1 << indices[0],)
    mid = len(indices) // 2
    left, right = indices[:mid], indices[mid:]
    left_mask, right_mask = sum(1 << i for i in left), sum(1 << i for i in right)
    left_blocks = check_merge({restrict(h, left_mask) for h in group}, left, identity)
    right_blocks = check_merge({restrict(h, right_mask) for h in group}, right, identity)
    answer = merge(group, left_blocks, right_blocks, identity)
    assert answer == brute(group, indices)
    return answer


def generated(generators, identity):
    seen, pending = {identity}, [identity]
    while pending:
        x = pending.pop()
        for y in generators:
            z = mul(x, y)
            if z not in seen:
                seen.add(z)
                pending.append(z)
    return seen


def check_abelian_masks(prime, exponent, modulus, generators, block_of):
    base = prime ** exponent
    num_blocks = max(block_of) + 1
    relations = [
        a for a in product(range(base), repeat=len(generators))
        if sum(x * y for x, y in zip(a, generators)) % modulus == 0
    ]

    def allowed(a):
        return all(
            sum(a[i] * coefficient * g for i, coefficient, g in zip(block_of, r, generators))
            % modulus == 0 for r in relations
        )

    masks = [a for a in product(range(base), repeat=num_blocks) if allowed(a)]
    for a in masks:
        for c in range(prime):
            indicator = tuple((1 - pow(x - c, base - base // prime, base)) % base for x in a)
            assert indicator == tuple(int(x % prime == c) for x in a)
            assert allowed(indicator)
    reduced = {
        tuple((x % prime) for x in a) for a in masks
    }
    for left, right in product(range(num_blocks), repeat=2):
        same_mod_prime = all(a[left] == a[right] for a in reduced)
        same_boolean = all(a[left] == a[right] for a in masks if all(x in (0, 1) for x in a))
        assert same_mod_prime == same_boolean


def check_class_two_powers(shared_square):
    def bit(v, i):
        return (v >> i) & 1

    def cocycle(v, u):
        return (
            (bit(v, 0) * bit(u, 1))
            ^ (2 * bit(v, 2) * bit(u, 3))
            ^ (4 * bit(v, 0) * bit(u, 0))
            ^ ((4 if shared_square else 8) * bit(v, 2) * bit(u, 2))
        )

    def bracket(v, u):
        return cocycle(v, u) ^ cocycle(u, v)

    for v, u, w in product(range(16), repeat=3):
        assert cocycle(v, u) ^ cocycle(v ^ u, w) == cocycle(u, w) ^ cocycle(v, u ^ w)
    assert all(any(bracket(v, u) for u in range(16)) for v in range(1, 16))
    planes = (range(4), range(0, 16, 4))
    assert all(bracket(a, b) == 0 for a, b in product(*planes))
    images = []
    for plane in planes:
        values = {cocycle(v, v) for v in plane}
        values.update(bracket(v, u) for v, u in product(plane, repeat=2))
        span = {0}
        for value in values:
            span |= {v ^ value for v in span}
        images.append(span)
    expected = (3,) if shared_square else (1, 2)
    assert relation_partition(images, lambda a, b: a ^ b, 0) == expected


def main():
    group = {
        h for h in product(range(6), repeat=5)
        if h[0] == h[3] and (SIGN[h[1]] + SIGN[h[2]] + SIGN[h[4]]) % 2 == 0
    }
    assert check_merge(group, tuple(range(5)), (0,) * 5) == (9, 22)
    group = {h for h in product(range(6), repeat=4) if h[0] == h[2] and h[1] == h[3]}
    assert check_merge(group, tuple(range(4)), (0,) * 4) == (5, 10)
    random = Random(2528)
    for _ in range(32):
        generators = [tuple(random.randrange(6) for _ in range(4)) for _ in range(3)]
        check_merge(generated(generators, (0,) * 4), tuple(range(4)), (0,) * 4)
    for case in [
        (2, 1, 2, (1, 1, 1), (0, 1, 2)),
        (2, 2, 4, (2, 1, 2), (0, 1, 2)),
        (2, 3, 4, (2, 3, 0), (0, 1, 2)),
        (3, 2, 9, (3, 2, 6), (0, 1, 1)),
    ]:
        check_abelian_masks(*case)
    check_class_two_powers(True)
    check_class_two_powers(False)
    print("PASS: 34 balanced-merge groups, four prime-power masks, and two square-image cases.")


if __name__ == "__main__":
    main()
