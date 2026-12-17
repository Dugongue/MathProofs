"""Finite projection of simultaneous quadratic-residue restrictions."""
from math import gcd, isqrt
import arithmetic


def prime(q):
    return type(q) is int and q > 1 and all(q % j for j in range(2, isqrt(q)+1))


def solve(spec):
    """Exact sieve over an interval of the determinant progression."""
    if type(spec) is not dict or set(spec) != {"g","u","s","r","v","lo","hi","primes"}:
        raise ValueError("expected determinant data, interval and prime list")
    g,u,s,r,v,lo,hi = (spec[k] for k in ("g","u","s","r","v","lo","hi"))
    primes = spec["primes"]
    if (any(type(i) is not int for i in (g,u,s,r,v,lo,hi)) or
            g not in (1,3) or min(u,s) < 1 or v*s-u*r != g or lo > hi or
            type(primes) is not list or not all(prime(p) and p>2 for p in primes)
            or len(set(primes)) != len(primes)):
        raise ValueError("invalid progression or prime list")
    h = (g-1)//2
    d = gcd(u,s)
    dr,dv = s//d,u//d
    c = h+u*r
    L = [(c,u*dr),(c+u*v,u*(dr+dv)),(c+s*r,(u+s)*dr)]
    if min(r+lo*dr,v+lo*dv,c+lo*u*dr-1) < 1:
        raise ValueError("interval must have positive factors and c >= 2")
    cuts = []
    for j,(b,m) in enumerate(L):
        for q in primes:
            if q%3 != 1:
                continue
            for p in primes:
                if pow(p,(q-1)//2,q) != q-1:
                    continue
                for i in range(q):
                    y = b+m*i
                    if (y*y+y+1)%q:
                        continue
                    for t in range(i,p*q,q):
                        if (b+m*t)%p == 0:
                            cuts.append([j,p,q,t])
    # Encode only the finite local projection. Square exceptions are restored below.
    formula = ["and",[">=",{"t":1},lo],["<=",{"t":1},hi]]
    formula.extend(["nmod",{"t":1},i,p*q] for j,p,q,i in cuts)
    problem = {"kind":"arithmetic","prefix":[["exists","t"]],"formula":formula}
    result = arithmetic.solve(problem)
    if not arithmetic.verify(problem,result):
        raise ArithmeticError("arithmetic certificate failed")
    survivors = []
    for t in range(lo,hi+1):
        axes = [b+m*t for b,m in L]
        if all(t%(p*q) != i or isqrt(axes[j])**2 == axes[j] for j,p,q,i in cuts):
            survivors.append([t,*axes])
    return {"cuts":cuts,"uncut_exists":result["answer"],"survivors":survivors}
