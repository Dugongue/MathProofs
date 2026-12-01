"""Exhaustive seed and agreement-space control in dimension three over F_3."""
from itertools import product

Q = 3
N = 3
V = list(product(range(Q), repeat=N))
ZERO = V[0]
BASIS = [tuple(int(i == j) for i in range(N)) for j in range(N)]


def add(x, y, scale=1):
    return tuple((a + scale * b) % Q for a, b in zip(x, y))


def scale(x, c):
    return tuple((a * c) % Q for a in x)


def span(vectors):
    result = {ZERO}
    for v in vectors:
        result = {add(x, v, c) for x in result for c in range(Q)}
    return result


def learn(member, r):
    complement = {ZERO}
    recovered = []
    for e in BASIS:
        match = next((add(e, c, -1) for c in complement if member(add(e, c, -1))), None)
        if match is not None:
            recovered.append(match)
        else:
            complement = {add(c, e, a) for c in complement for a in range(Q)}
            if len(complement) > Q**r:
                return None
    return span(recovered)


def main():
    # Projective rank distance at most one to the identity is equivalent to
    # h = lambda I + column times row for some nonzero lambda.
    rows_seen = set()
    for lam, column, row in product(range(1, Q), V, V):
        columns = tuple(add(scale(e, lam), column, row[i]) for i, e in enumerate(BASIS))
        if columns in rows_seen or len(span(columns)) != len(V):
            continue
        rows_seen.add(columns)
        maps = {x: tuple(sum(x[i] * columns[i][j] for i in range(N)) % Q
                         for j in range(N)) for x in V}
        found = False
        for seed in span(BASIS[:2]) - {ZERO}:
            scales = [t for t in range(1, Q) if scale(maps[seed], t) == seed]
            if not scales:
                continue
            assert len(scales) == 1
            t = scales[0]
            member = lambda x: scale(maps[x], t) == x
            space = learn(member, 1)
            if space is not None:
                assert space == {x for x in V if member(x)}
                found = True
                break
        assert found
    print(f"PASS: recovered agreement spaces for all {len(rows_seen)} promised slice maps.")


if __name__ == "__main__":
    main()
