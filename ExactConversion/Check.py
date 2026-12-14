"""Exact finite checks for phase conversion, frequency counts, and the rank law."""
from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, prod


def rank(rows):
    pivots = {}
    for x in rows:
        while x:
            i = x.bit_length()
            if i not in pivots:
                pivots[i] = x
                break
            x ^= pivots[i]
    return len(pivots)


def grams(s):
    k = s//2
    w = [0]*(2*k)
    c = 1
    vs = []
    def pair(a, b):
        return sum(a[j]*b[j ^ 1] for j in range(2*k))
    for j in range(k):
        x, y = w.copy(), w.copy()
        x[2*j] = 1
        y[2*j+1] = c
        vs.extend((x, y))
        w[2*j], w[2*j+1] = 1, c
        c *= -1
    if s % 2:
        vs.append(w)
    assert all(pair(x,y) == 1 for x,y in combinations(vs,2))
    assert all(abs(vs[j][j]) == 1 and not any(vs[j][j+1:]) for j in range(2*k))


def binary(s):
    n = 1 << s
    clique = [tuple((x ^ (1 << i)) if (x >> i) & 1 else 0
                    for i in range(s)) for x in range(n)]
    edges = list(combinations(range(s), 2))
    possible = set()
    for bits in product((0,1),repeat=len(edges)):
        a = [0]*s
        for bit, (i,j) in zip(bits,edges):
            a[i] |= bit << j
            a[j] |= bit << i
        possible.add(tuple(a))
    zero = (0,)*s
    def add(a,b):
        return tuple(x^y for x,y in zip(a,b))
    counts = Counter({zero:1})
    tested = 0
    for p in range(1,6):
        nxt = Counter()
        for a,m in counts.items():
            for x in clique:
                nxt[add(a,x)] += m
        counts = nxt
        for k in range(s//2+1):
            R = 2*k
            ball = [a for a in possible if rank(a) <= R]
            hit = sum(counts[b] for b in ball)
            if p == 1:
                assert hit == sum(comb(s,j) for j in range(min(s,R+1)+1))
            if p == 2:
                lo = sum(comb(s,j) for j in range(min(s,R)+1))
                mid = sum(comb(s,j) for j in range(R+1,min(s,R+2)+1))
                assert hit == n*lo+(1 << (R+1))*mid
            if len(ball)<len(possible):
                for a in possible:
                    assert sum(counts[add(a,b)] for b in ball) <= hit
                    tested += 1
        if p == 2:
            dist = {r:sum(c for a,c in counts.items() if rank(a)==r)
                    for r in range(0,s+1,2)}
        if p == 4:
            law = Counter()
            for r,c in dist.items():
                h = s-r
                down = (2**h-1)*(2**h-2)*2**(2*r)
                up = ((2**r-1)*2**r)//2
                law[r+2] += down*c
                law[r-2] += up*c
                law[r] += (n*n-down-up)*c
            assert all(law[r]==sum(c for a,c in counts.items() if rank(a)==r)
                       for r in dist)
    freq = Counter({zero:1})
    wedge = Counter(tuple((x if (y>>i)&1 else 0)^(y if (x>>i)&1 else 0)
                          for i in range(s)) for x,y in product(range(n), repeat=2))
    for _ in range(s//2):
        nxt = Counter()
        for a,c in freq.items():
            for b,d in wedge.items():
                nxt[add(a,b)] += c*d
        freq = nxt
    assert freq.keys() == possible
    assert F(len(freq)*min(freq.values()),sum(freq.values())) == prod(
        1-F(1,4**i) for i in range(1,s//2+1))
    return tested


def transversal():
    # No homomorphic section of the first projection of this Z/4 support.
    D = {((x % 2), x, (x+2*y)%4) for x in range(4) for y in range(2)}
    add = lambda u,v: tuple((a+b)%m for a,b,m in zip(u,v,(2,4,4)))
    sets = []
    for i in range(3):
        a = [x for x in D if not any(x[:i])]
        for j in range(i+1,3):
            h = [x[j] for x in D if not any(x[:j])]
            a = [x for x in a if x[j]==min((x[j]+z)%4 for z in h)]
        sets.append(a)
    out = Counter()
    for a,b,c in product(*sets):
        x = add(add(a,b),c)
        # v1=e, v2=f, v3=e+f. Phase q(x)=i^(x2^2+x3^2).
        phase = lambda u: u[1]**2+u[2]**2
        polar = lambda u,v: 2*(u[1]*v[1]+u[2]*v[2])
        val = polar(add(a,c),add(b,c))+phase(a)+phase(b)+phase(c)-polar(c,c)
        assert (val-phase(x))%4 == 0
        out[x] += 1
    assert out == Counter(D)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for s in range(1,65):
        grams(s)
    transversal()
    print("64 integral Gram constructions and a nonsplit support of order 8 passed.")
    tested = sum(binary(s) for s in range(1,6))
    print(tested, "shift comparisons through 5 binary sites and 5 outputs passed.")
    print("Single-output fidelity, two-output law, wedge transitions and optimal identification counts passed.")
