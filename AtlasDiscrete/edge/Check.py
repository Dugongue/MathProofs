"""Rational arithmetic checks and exhaustive small edge-deck checks. Python 3."""
from fractions import Fraction as F
from itertools import permutations, combinations

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def bounds():
    # ln 2 via atanh(1/3), with geometric tail
    lower = sum(F(2, (2*i+1)*3**(2*i+1)) for i in range(10))
    upper = lower + F(2, 21*3**21)*F(9, 8)
    assert F(144, 100) < 1/upper <= 1/lower < F(1443, 1000)
    assert 80**1000 < 2**6322
    # Geometric series and the large j estimate
    assert 1310*F(9, 4)+301*F(80, 3) < 11000
    assert F(43, 12)*11000 < 42000
    for j in range(1, 101):
        z = sum(F(2**i*(j+2-i), i-1) for i in range(4, j+2))
        t = max(0, j-F(144, 100))
        assert (31+j)*(1310*t+301*z) < 42000*2**(j-1)
        assert (30+j)*t*t < 29*2**(j-1)
        assert 20000*180*j < 2**(28+j)
    assert 33300*F(2, 2**30) < F(1, 10000)
    r = F(29, 14)
    a = F(6, 100)
    assert r/40 < a
    P = (a+4*(1+F(2, 30))+8*r+16)/(1-F(1, 10000))
    assert P < 38
    I = F(1601, 100)
    assert 16+P/10000 < I
    assert a+16+8*r+I < 50
    assert 4*(a+20*r+3*I) < 362
    loss = F(25+42000*400+2*15*180*29*50, 2**30)+F(1, 180)
    assert loss < F(29, 1000)
    assert 971*40 > 31000+1443+6322+1
    print("Exact density arithmetic and 100 excess estimates passed.")


def decks(n):
    edges = list(combinations(range(n), 2))
    maps = [[1 << edges.index(tuple(sorted((p[i], p[j])))) for i, j in edges]
            for p in permutations(range(n))]
    canonical = {}
    reps = []
    for mask in range(1 << len(edges)):
        if mask in canonical:
            continue
        reps.append(mask)
        for row in maps:
            canonical[sum(b for i, b in enumerate(row) if mask >> i & 1)] = mask
    seen = {}
    for m in reps:
        deck = tuple(sorted(canonical[m ^ (1 << i)] for i in range(len(edges)) if m >> i & 1))
        if len(deck) >= 4:
            assert deck not in seen
        seen.setdefault(deck, []).append(m)
    # Verify exact intersection differences on every collision including small exceptions.
    pairs = 0
    for group in seen.values():
        for a, b in combinations(group, 2):
            pairs += 1
            counts = {}
            for m, sign in [(a, 1), (b, -1)]:
                for row in maps:
                    src = sum(x for i, x in enumerate(row) if m >> i & 1)
                    key = src & a
                    counts[key] = counts.get(key, 0)+sign
            for s in range(a+1):
                if s & a == s:
                    assert counts.get(s, 0) == counts[a]*(-1)**((a ^ s).bit_count())
    print(n, "vertices,", len(reps), "unlabeled graphs,", pairs, "small collision pairs checked.")


if __name__ == "__main__":
    bounds()
    for n in range(4, 7):
        decks(n)
