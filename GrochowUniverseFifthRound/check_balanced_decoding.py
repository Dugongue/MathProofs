from itertools import combinations
from random import Random


def quadratic(x, d, minus):
    hyperbolic_part = sum((x >> i & 3) == 3 for i in range(0, d, 2))
    anisotropic_adjustment = (x & 3).bit_count() if minus else 0
    return (hyperbolic_part + anisotropic_adjustment) % 2


def hyperplane_balance(survivors, ambient_order):
    n = len(survivors)
    balance = n
    for normal in range(1, ambient_order):
        count = sum((normal & x).bit_count() % 2 for x in survivors)
        balance = min(balance, count, n - count)
    return balance


def recover_rows(observed, balance, ambient_order, keep_cutoff):
    n = len(observed)
    mask = (1 << n) - 1
    classes = {}
    for a, b in combinations(range(n), 2):
        word = observed[a] ^ observed[b]
        for representative, values in classes.items():
            hamming = (word ^ representative).bit_count()
            if 2 * min(hamming, n - hamming) <= balance:
                values.append((word if 2 * hamming < n else word ^ mask, a, b))
                break
        else:
            classes[word] = [(word, a, b)]

    basis = {}
    selected = []
    for values in classes.values():
        if len(values) <= keep_cutoff:
            continue
        result = 0
        for column in range(n):
            twice_ones = 2 * sum(word >> column & 1 for word, _, _ in values)
            assert twice_ones != len(values)
            result |= (twice_ones > len(values)) << column
        normalized = result ^ (mask if result & 1 else 0)
        _, a, b = values[0]
        reduced = normalized
        for pivot in sorted(basis, reverse=True):
            if reduced >> pivot & 1:
                reduced ^= basis[pivot]
        if reduced:
            basis[reduced.bit_length() - 1] = reduced
            selected.append((normalized, a, b))
    assert 1 << len(basis) == ambient_order
    coords = [sum((word >> x & 1) << i for i, (word, _, _) in enumerate(selected))
              for x in range(n)]
    vector_table = {0: 0}
    for i, (_, a, b) in enumerate(selected):
        delta = coords[a] ^ coords[b]
        vector_table.update({coord ^ delta: coeff | 1 << i
                             for coord, coeff in list(vector_table.items())})
    assert len(vector_table) == ambient_order
    assert len(set(coords)) == n

    def polar(x, y):
        return (vector_table[coords[x]] & coords[y]).bit_count() % 2

    norms = []
    for x in range(n):
        twice_ones = 2 * sum(((observed[x] ^ observed[0]) >> y & 1) ^ polar(x, y)
                            for y in range(n))
        assert twice_ones != n
        norms.append(int(twice_ones > n))
    result = [sum((norms[x] ^ norms[y] ^ polar(x, y)) << y for y in range(n))
              for x in range(n)]
    return result, len(classes)


def decoder_cases():
    rng = Random(42290)
    checked = 0
    missing = 0
    for d in (6, 8):
        ambient = 1 << d
        half_selector = [x | (quadratic(x & ((1 << (d - 2)) - 1), d - 2, False) << (d - 1))
                         for x in range(ambient // 2)]
        samples = (rng.sample(range(ambient), 3 * ambient // 8), half_selector,
                   rng.sample(half_selector, 3 * ambient // 8),
                   rng.sample(range(ambient), 3 * ambient // 4))
        for sample in samples:
            n = len(sample)
            balance = hyperplane_balance(sample, ambient)
            assert n > ambient // 4 and balance > 0
            error_budget = (balance - 1) // 8
            assert 8 * error_budget < balance
            for minus in (False, True):
                clean = [sum(quadratic(x ^ y, d, minus) << j for j, y in enumerate(sample))
                         for x in sample]
                observed = clean.copy()
                used = set()
                for _ in range(error_budget):
                    order = rng.sample(range(n), n)
                    for i, j in zip(order[::2], order[1::2]):
                        edge = tuple(sorted((i, j)))
                        if edge not in used:
                            used.add(edge)
                            observed[i] ^= 1 << j
                            observed[j] ^= 1 << i
                restored, classes = recover_rows(observed, balance, ambient, balance / 4)
                assert restored == clean
                if classes < ambient - 1:
                    missing += 1
                if 16 * balance * (n - balance) > ambient * n:
                    restored, _ = recover_rows(observed, balance, ambient, n / 8)
                    assert restored == clean
                checked += 1
    print(f'balanced decoding: {checked} complete checks, {missing} with absent slopes')


def low_density_cases():
    rng = Random(923040)
    for d, n in ((8, 48), (10, 88)):
        ambient = 1 << d
        survivors = rng.sample(range(ambient), n)
        balance = hyperplane_balance(survivors, ambient)
        assert 4*n < ambient and 8 < balance and balance * (n - balance) > ambient
        clean = [sum(quadratic(x ^ y, d, False) << j for j, y in enumerate(survivors))
                 for x in survivors]
        observed = clean.copy()
        order = rng.sample(range(n), n)
        for x, y in zip(order[::2], order[1::2]):
            observed[x] ^= 1 << y
            observed[y] ^= 1 << x
        recovered, _ = recover_rows(observed, balance, ambient, 2)
        assert recovered == clean
    print('larger-erasure extension: 2 exact reconstructions below quarter density')

def binary_field_mul(a, b, k, modulus):
    result = 0
    while b:
        if b & 1:
            result ^= a
        a <<= 1
        if a & (1 << k):
            a ^= modulus
        b >>= 1
    return result


def sharp_family_cases():
    checked = 0
    for k, modulus in ((3, 0b1011), (4, 0b10011)):
        field_order = 1 << k
        for size in (3 * field_order // 8, field_order // 2, 7 * field_order // 8):
            for start in (0, 1):
                selected = set(range(start, start + size))
                points = {u | (v << k) for u in range(field_order) for v in range(field_order)
                          if binary_field_mul(u, v, k, modulus) in selected}
                assert len(points) == (field_order - 1) * size + field_order * (0 in selected)
                bias = len(points) - 2 * hyperplane_balance(points, field_order**2)
                assert bias**2 <= field_order**2 * size
                n = 64 * len(points)
                assert n % 64 == 0 and n // 8 % 2 == 0
                checked += 1
        selected = set(range(0, field_order, 4))
        points = {u | (v << k) for u in range(field_order) for v in range(field_order)
                  if binary_field_mul(u, v, k, modulus) in selected}
        assert 64 * len(points) == 16 * field_order**2 + 48 * field_order
        assert 64 * hyperplane_balance(points, field_order**2) == 8 * field_order**2
    print(f'product-set balance and midpoint sizes: {checked} exact cases plus 2 endpoint cases')


if __name__ == '__main__':
    decoder_cases()
    low_density_cases()
    sharp_family_cases()
