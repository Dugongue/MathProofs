"""Independent top intersection check for the threshold r=4 in (4,5,5).
Exact signed summation by polynomial interpolation. No external modules.
"""
from itertools import permutations, combinations, product
from math import comb, prod
from Exact import chambers, pattern, tangent_witness


def weighted_grid(n, offset):
    # Scale each univariate top-coefficient functional by (n-1)!.
    for p in permutations(range(n), 4):
        grid = tuple(x+offset for x in p)
        mult = prod((-1)**(n-1-j)*comb(n-1, j) for j in p)
        vand = prod(b-a for a, b in combinations(grid, 2))
        yield grid, mult*vand


def test():
    positive = [((4,4,6), ((0,1,3,7), (8,9,11,0), (-8,-10,-14,-7)), 5),
                ((5,5,5), ((0,1,3,7), (0,1,3,7), (0,-2,-6,-14)), 2)]
    for ns, w, trial in positive:
        assert tangent_witness(ns, 4, pattern(w)) == trial
        print("Full rank verified", ns)
    candidates = set()
    total = small = 0
    for w in chambers(3, 4):
        total += 1
        neg = pattern(w)
        assert len(neg) >= 26
        if len(neg) != 26:
            continue
        small += 1
        orders = [dict(zip(sorted(range(4), key=row.__getitem__), range(4))) for row in w]
        ps = [(orders[0][i], orders[1][j], orders[2][k]) for i, j, k in neg]
        candidates.add(min(tuple(sorted(ps)), tuple(sorted((x,z,y) for x,y,z in ps))))
    print("All chambers, at the minimum, distinct up to sorting and symmetry",
          total, small, len(candidates))
    assert (total, small, len(candidates)) == (6372, 51, 26)
    grids = [list(weighted_grid(4, -2)), list(weighted_grid(5, -2)),
             list(weighted_grid(5, -2))]
    # Represent all patterns still giving nonzero evaluation by one bit set.
    masks = {}
    for j, pat in enumerate(sorted(candidates)):
        for p in pat:
            masks[p] = masks.get(p, 0) | (1 << j)
    values = [0]*len(candidates)
    for (x, a), (y, b), (z, c) in product(*grids):
        s = (1 << len(candidates))-1
        factors = {}
        for (i,j,k), bits in masks.items():
            v = x[i]+y[j]+z[k]
            if v == 0:
                s &= ~bits
                if not s:
                    break
            else:
                factors[bits] = factors.get(bits, 1)*v
        while s:
            one = s & -s
            values[one.bit_length()-1] += a*b*c*prod(
                v for mask, v in factors.items() if mask & one)
            s -= one
    assert not any(values), values
    print("Every scaled top coefficient vanishes")


if __name__ == "__main__":
    test()
