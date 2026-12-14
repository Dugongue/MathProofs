"""Exact checks of parametric slopes and the seven-vertex obstruction."""
from fractions import Fraction as F
from itertools import combinations, product
from random import Random


def solve(a, b):
    w = [[F(t) for t in r]+[F(y)] for r,y in zip(a,b)]
    for i in range(len(a)):
        x = w[i][i]
        assert x
        w[i] = [t/x for t in w[i]]
        for j in range(len(w)):
            if j != i:
                w[j] = [u-w[j][i]*v for u,v in zip(w[j],w[i])]
    return [r[-1] for r in w]


def slope(a, p, S):
    return solve([[v if j in S else int(i == j) for j,v in enumerate(row)]
                  for i,row in enumerate(a)], p)


def masks(n):
    for k in range(n+1):
        yield from combinations(range(n), k)


def tournament(i, j):
    return i//7 == j//7 and (i-j)%7 in {1,2,4}


def base(n):
    return [[int(i == j)+F(3,2)*tournament(i,j) for j in range(n)] for i in range(n)]


def schur_tests():
    a = base(7)
    for four in combinations(range(7),4):
        assert any(tournament(y,x) and tournament(z,y) and tournament(x,z)
                   for x,y,z in product(four,repeat=3))
    n = 0
    for A in masks(7):
        aa = [[a[i][j] for j in A] for i in A]
        u = solve(aa,[1]*len(A))
        assert sum(u) >= 0
        for k in set(range(7))-set(A):
            val = 1-sum(solve(aa,[a[i][k] for i in A]))
            assert val and (val.numerator-val.denominator)%3 == 0
            n += 1
    G = [[1+x for x in row] for row in a]
    for k in range(7):
        p = [int(i==k) for i in range(7)]
        for sign in product([1,-1],repeat=7):
            assert any(any(x*s<0 for x,s in zip(h,sign)) for h in unit[k])
    print('Tournaments,',n,'partial couplings and 896 signed unit tests passed.')


def path_tests():
    rng = Random(45)
    total = 0
    for n in range(1,6):
        for trial in range(12):
            a = [[5*n if i==j else rng.randrange(-2,3) for j in range(n)]
                 for i in range(n)]
            p = [rng.choice([-1,1]) for i in range(n)]
            q = [rng.randrange(-7,8) for _ in range(n)]
            seen = 0
            for S in masks(n):
                h = slope(a,p,S)
                y = slope(a,q,S)
                assert all(v*w>0 for v,w in zip(h,p))
                lo, hi = [], []
                for i,(v,w) in enumerate(zip(h,y)):
                    (lo if (v>0)!=(i in S) else hi).append(-w/v)
                if not lo or not hi or max(lo)<min(hi):
                    seen += 1
                total += 1
            assert seen <= n+1
    print(total,'basis intervals and slope signs checked.')


if __name__ == '__main__':
    G = [[1+x for x in row] for row in base(7)]
    unit = [[slope(G,[int(i==k) for i in range(7)],S) for S in masks(7)] for k in range(7)]
    schur_tests()
    path_tests()


def counting():
    # One exceptional block and two ordinary blocks, over all local masks.
    a = [[1+x for x in row] for row in base(21)]
    p = [F(1)]*21
    p[0] = -1
    good = 0
    for local in masks(7):
        S = local + (9, 11, 16, 18, 19)
        h = slope(a,p,S)
        lam = sum(h[i] for i in S)
        for block in range(3):
            J = range(7*block,7*block+7)
            assert all(h[i]==0 for i in J) == all(p[i]==lam for i in J)
        good += int(lam != 1)
    assert good >= 1
    print('All 128 masks of an exceptional block checked.')


if __name__ == '__main__':
    counting()
