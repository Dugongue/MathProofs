from itertools import combinations, product


def shear_coordinates(h):
    a, b, c = (h >> i & 1 for i in range(3))
    return (a ^ b ^ c ^ (b & c)) | ((a & c) << 1) | ((a & b) << 2)


def standard_type(x, d, minus):
    return (sum((x >> i & 3) == 3 for i in range(0, d, 2))
            + ((x >> (d - 2)).bit_count() if minus else 0)) % 2


def edge_row_disagreement(n, distance, shift, left, right):
    return (right - left) % n < shift if distance else False


def check_binary():
    for x, y in product(range(8), repeat=2):
        delta = x ^ y
        dot = (delta & (shear_coordinates(x) ^ shear_coordinates(y))).bit_count() % 2
        assert dot == (delta == 1)
    for d, minus in ((6, False), (8, False), (8, True)):
        n = 1 << d
        label = [sum((x >> (2 * i + 1) & 1) << i for i in range(3)) for x in range(n)]
        points = [x ^ sum((shear_coordinates(label[x]) >> i & 1) << (2 * i)
                          for i in range(3)) for x in range(n)]
        assert [points[point] for point in points] == list(range(n))
        fibers = [[x for x in range(n) if label[x] == h] for h in range(8)]
        indices = {x: i for fiber in fibers for i, x in enumerate(fiber)}
        first = [0] * n
        second = [0] * n
        for x, y in combinations(range(n), 2):
            base_bit = standard_type(x ^ y, d, minus)
            permuted_bit = standard_type(points[x] ^ points[y], d, minus)
            disagrees = base_bit != permuted_bit
            assert disagrees == (label[x] ^ label[y] == 1)
            if disagrees:
                if label[x] & 1:
                    left, right = indices[y], indices[x]
                else:
                    left, right = indices[x], indices[y]
                sum_for = first if edge_row_disagreement(n // 8, True, n // 16, left, right) else second
                sum_for[x] += 1
                sum_for[y] += 1
        assert first == second == [n // 16] * n
    print('binary shear identity: 64 cases, sharp midpoint: 3 form and dimension choices')


def subtract(a, b, q):
    return tuple((x - y) % q for x, y in zip(a, b))


def add(a, b, q):
    return tuple((x + y) % q for x, y in zip(a, b))


def translate_partial(left, right):
    return {x: right[y] for x, y in left.items() if y in right}


def ternary_partial_check():
    ambient = list(product(range(3), repeat=3))
    survivors = set(ambient) - {(0, 0, 1), (2, 1, 0)}
    reflections = {a: {x: y for x, y in product(survivors, repeat=2)
                       if all((b + c + d) % 3 == 0 for b, c, d in zip(a, x, y))}
                   for a in survivors}
    representatives = {}
    for a, b in product(survivors, repeat=2):
        translation = translate_partial(reflections[a], reflections[b])
        assert len(translation) >= len(ambient) - 6
        label = subtract(a, b, 3)
        assert all(subtract(y, x, 3) == label for x, y in translation.items())
        classifications = [v for v, rep in representatives.items()
                           if any(rep.get(x) == y for x, y in translation.items())]
        assert classifications == ([label] if label in representatives else [])
        representatives.setdefault(label, translation)
    assert set(representatives) == set(ambient)
    for u, v in product(ambient, repeat=2):
        combined = translate_partial(representatives[u], representatives[v])
        matches = [w for w, rep in representatives.items()
                   if any(rep.get(x) == y for x, y in combined.items())]
        assert matches == [add(u, v, 3)]
    print('ternary partial maps: 27 translation classes and 729 exact products')


def normalize(v, q):
    first_nonzero = next((x for x in v if x), None)
    if first_nonzero is None:
        raise ValueError('projective point cannot be zero')
    inverse = pow(first_nonzero, -1, q)
    return tuple(inverse * x % q for x in v)


def projective_lines(points, q):
    result = set()
    for a, b in combinations(points, 2):
        result.add(frozenset({a, b} | {normalize(tuple((x + t * y) % q for x, y in zip(a, b)), q)
                                      for t in range(1, q)}))
    return result


def good_plane_check():
    for q in (3, 5):
        ambient = list(product(range(q), repeat=4))
        points = {normalize(v, q) for v in ambient if any(v)}
        affines = {v for v in points if v[0]}
        survivors = affines - {(1, 0, 0, 1), (1, 1, 0, 0)}
        lines = projective_lines(points, q)
        secants = {line for line in lines if len(line & survivors) >= 2}
        planes = {frozenset(x for x in points if sum(a * b for a, b in zip(x, eq)) % q == 0)
                  for eq in points}
        good = {plane for plane in planes if len(plane & survivors) > q + 1}
        assert all(set.union(*(set(line) for line in secants if line <= plane)) == plane
                   for plane in good)
        intersections = {p & r for p, r in combinations(good, 2) if len(p & r) >= 2}
        assert intersections == lines
        at_infinity = {x for x in points if sum(x in ln and not ln & survivors for ln in lines) > q / 2}
        assert at_infinity == points - affines
    print('good-plane and infinity reconstruction: exact checks in PG(3,3) and PG(3,5)')


def flat_check():
    for q in (3, 5):
        points = list(product(range(q), repeat=4))
        all_directions = {normalize(h, q) for h in points if any(h)}
        norm_table = {x: int((x[0] * x[1] + x[2] * x[3]) % q != 0) for x in points}
        noisy = dict(norm_table)
        noisy[0, 0, 0, 0] ^= 1
        for center in ((0, 0, 0, 0), (0, 0, 0, 1), (0, 0, 1, 1), (1, 1, 1, 1)):
            votes = []
            for direction in all_directions:
                flat = [v for v in points if sum((x-y)*a for x,y,a in zip(v,center,direction)) % q == 0]
                assert sum(norm_table[x] for x in flat) % q == 0
                votes.append(-sum(noisy[x] for x in flat if x != center) % q)
            assert sum(vote == norm_table[center] for vote in votes) > len(votes) / 2
    print('3-flat polynomial decoding: 8 exact majority checks over q=3 and q=5')


if __name__ == '__main__':
    check_binary()
    ternary_partial_check()
    good_plane_check()
    flat_check()
