"""Finite checks of local conditions, denominator clearing and the tensor chart."""
from itertools import product
from math import isqrt


def E(z):
    return (z*z-13)*(z*z-17)*(z*z-221)


def local():
    for q in range(1, 501):
        z = next(z for z in range(q) if E(z) % q == 0)
        assert E(z) == q*(E(z)//q) and E(z) != 0
    for p in range(3, 501, 2):
        if any(p % a == 0 for a in range(2, isqrt(p)+1)):
            continue
        sq = {a*a % p for a in range(p)}
        assert {(a+b+1) % p for a in sq for b in sq} == set(range(p))
    vals = {}
    for u,v,w in product(range(8), repeat=3):
        if u % 2 or v % 2 or w % 2:
            vals[(u*u+3*v*v+3*w*w) % 8] = [u,v,w]
    assert len(vals) == 8
    for t in range(4096):
        x = vals[t % 8][:]
        i = next(i for i in range(3) if x[i] % 2)
        def form():
            return x[0]**2+3*x[1]**2+3*x[2]**2
        for n in range(3, 12):
            if (form()-t) % (2**(n+1)):
                x[i] += 2**(n-1)
            assert (form()-t) % (2**(n+1)) == 0
    print("Intersective roots through modulus 500, odd-prime residues through 500, all 4096 dyadic lifts passed.")


def chart():
    # z = p and y^2 = z. Coordinates 0, b, z, y and four slacks.
    cases = 0
    for prime in [2, 3, 5, 7, 11, 13, 17, 19]:
        fixed = None
        for p in range(prime):
            rules = [{(2,1):1,(1,2):-1}, {(3,1):1,(1,3):-1},
                     {(2,1):1,(1,1):-p}, {(3,3):1,(2,1):-1}]
            I = range(1, 4)
            S = range(4, 8)
            def slack(M):
                return [M[h+4][h+4]+sum(b*M[i][j] for (i,j),b in rule.items())
                        for h,rule in enumerate(rules)]
            P = []
            for i,j in product(I, repeat=2):
                l = [int(k == i or k in S) for k in range(8)]
                r = [0]+[int(k == j) for k in I]+[-rule.get((i,j),0) for rule in rules]
                M = [[a*b for b in r] for a in l]
                assert slack(M) == [0]*4
                for k in S:
                    M[k] = [a-b for a,b in zip(M[k],M[1])]
                P.extend(a for row in M for a in row)
            if fixed is None:
                fixed = P
            assert sum(x!=y for x,y in zip(P, fixed)) == int(p!=0)
            witnesses = set()
            for z,y in product(range(prime), repeat=2):
                X = [1,1,z,y,0,0,0,0]
                M = [[a*b for b in X] for a in X]
                if all(k % prime == 0 for k in slack(M)):
                    witnesses.add((z,y))
            assert witnesses == {(p,y) for y in range(prime) if (y*y-p) % prime == 0}
            cases += 1
    print(cases, "field specializations of the chart and one-entry variation passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    local()
    chart()
