"""Exact small cases for the large-prime restriction. Run with Python 3.9+."""
from math import isqrt

def primes(bound):
    flags = bytearray([1])*(bound+1)
    for j in range(2, bound+1):
        if flags[j]:
            yield j
            for i in range(j*j, bound+1, j):
                flags[i] = 0

def candidates(q):
    n = q*q-2
    for p in primes(n+1):
        if p <= q:
            continue
        for c in range(1, n//(p-1)+1):
            t = n-c*p
            u = t+c
            f = t*(t+1)//2
            if f*(q*q-u) > u*(q*q-1):
                continue
            if f <= 1:
                yield p,t,f,None
                continue
            possible = [s for s in range(2-f,f-1,2)
                        if (2*s-q*(t-3)) % p == 0]
            if len(possible)>1:
                raise ArithmeticError(("nonconstant case needs analysis",q,p,c,t,f))
            if not possible:
                continue
            s, = possible
            disc = s*s+4*(f-1)
            d = isqrt(disc)
            if d*d == disc:
                # Positive eigenvalue multiplicity of S.
                if (f*(d-s)) % (2*d):
                    continue
            elif s != 0 or f % 2:
                continue
            yield p,t,f,s

if __name__ == "__main__":
    count = 0
    for q in range(3,101,2):
        rows = list(candidates(q))
        for p,t,f,s in rows:
            if ((t,f,s) not in {(0,0,None),(1,1,None),(2,3,1),(3,6,0)}
                or (t==2 and p!=q+2)):
                raise ArithmeticError((q,p,t,f,s))
        count += len(rows)
        if q in (3,5,11):
            print("q =",q,"surviving (p, t, f, s) =", rows)
    print("Verified all 49 odd parameters 3 through 99.")
    print("Total surviving parameter triples (q, p, t):",count)
