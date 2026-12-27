"""Exact verification of the last size for uniform reliability at excess four.

Run with Python 3.10+ using standard library only. All tests stay active
with interpreter optimizations. The coordinate search merely generates
integer vectors. Every bound is separately checked by integer arithmetic.
"""
from itertools import combinations, product
from math import comb, prod


def check(test):
    if not test:
        raise ArithmeticError("certificate failed")


def decode(pairs):
    return [tuple(map(int, pair)) for pair in pairs.split()]


# The four members of D_4, in order of increasing spanning tree count.
wagner = [(i, (i+1) % 8) for i in range(8)] + [(i, i+4) for i in range(4)]
kernels = [
    decode("01 02 03 12 14 25 34 36 47 56 57 67"),
    decode("01 02 03 12 14 25 36 37 46 47 56 57"),
    decode("01 02 03 14 15 24 26 35 36 47 57 67"),
    wagner,
]
target = {3:397588, 4:9462673, 5:112181856}
sizes = [(210,389,336), (211,399,363), (212,408,384), (212,409,392)]
vertices = range(8)
edges = range(12)


def connected(E, deleted):
    reached = {0}
    while True:
        old = len(reached)
        for i, (a,b) in enumerate(E):
            if i not in deleted and (a in reached or b in reached):
                reached.update((a,b))
        if len(reached) == old:
            return old == 8


def forms(E):
    check(all(sum(i in e for e in E) == 3 for i in vertices))
    check(all(connected(E,z) for z in combinations(edges,2)))
    return {k:[z for z in combinations(edges,k) if connected(E,z)]
            for k in target}


def value(F,x):
    return sum(prod(x[i] for i in z) for z in F)


def tangent(F,k,i=-1,s=0,side=0):
    # side=1 tests x_i <= s, side=-1 tests x_i >= s.
    # side=0 tests the entire simplex.
    free = [j for j in edges if j != i]
    scale = 10**7
    v = [(148-s)*scale//len(free)]*12
    if side:
        v[i] = s*scale
    for _ in range(80):
        check(min(v)>0)
        g = [0]*12
        for z in F:
            a = prod(v[j] for j in z)
            for j in z:
                g[j] += a//v[j]
        P = sum(a*b for a,b in zip(g,v))//k
        b = max(g[j] for j in free)
        B = (148-s)*b+s*g[i]
        if (side*(g[i]-b)>=0 and B**k < k**k*P**(k-1)*target[k]):
            return
        mean = sum(g[j] for j in free)//len(free)
        for j in free:
            v[j] += (g[j]-mean)*scale//({3:120,4:5100,5:240000}[k]*scale**(k-1))
    raise ArithmeticError((len(F),i,s,side))


def endpoint(h,k,F):
    if h < 2 or (h==2 and k>3):
        tangent(F,k)
        return
    rail,rung = {3:((11,13),(11,13)), 4:((12,12),(12,13)),
                 5:((11,13),(13,14))}[k]
    for i,(lo,hi) in enumerate([rail]*8+[rung]*4):
        tangent(F,k,i,lo-1,1)
        tangent(F,k,i,hi+1,-1)
    domains = [range(lo,hi+1) for lo,hi in [rail]*8+[rung]*4]
    tested = 0
    for x in product(*domains):
        if sum(x)==148:
            check(value(F,x)<=target[k])
            tested += 1
    print("kernel",h,"degree",k,"in-box tests",tested)


# Hex digits encode twelve lengths. The order is that of wagner above.
witness = ["dcccdccceeff","dcdccdccfeef","dcdccdccffef","ddccddccfeff",
           "ddcdccdcffff","ccccbccbeede","cccccccceded","cccccccceeed",
           "cccccccceeee","dccccccceeee","dccdcccceeee","dccdcccceefe"]


def shifted(p,q):
    # coefficients of p(t+q), low degree first
    return [sum(p[j]*comb(j,i)*q**(j-i) for j in range(i,6)) for i in range(6)]


def witness_coeffs(F,s):
    x = [int(a,16) for a in witness[s]]
    check(len(x)==12 and sum(x)==(156 if s<5 else 144)+s)
    out = [0]*6
    for z in F:
        for j in range(6):
            out[5-j] += sum(prod(x[i] for i in A) for A in combinations(z,j))
    return out


def exclusion(F,T):
    # a[A] counts deletable five-sets containing A.
    a = [0]*4096
    for z in F:
        a[sum(1<<i for i in z)] = 1
    for i in edges:
        bit = 1<<i
        for m in range(4096):
            if not m & bit:
                a[m] += a[m|bit]
    # p[m] represents F(q + indicator(m)) as a polynomial in q.
    p = [[0]*6 for m in range(4096)]
    for m in range(4096):
        if a[m]:
            p[m][5-m.bit_count()] = a[m]
    for i in edges:
        bit = 1<<i
        for m in range(4096):
            if m & bit:
                p[m] = [u+v for u,v in zip(p[m],p[m^bit])]
    for m in range(4096):
        s = m.bit_count()
        if s==12:
            continue
        y = shifted(p[m],13 if s<5 else 12)
        check(T[s][0]>y[0] and all(u>=v for u,v in zip(T[s],y)))


def main():
    W = forms(wagner)
    for k in target:
        check(value(W[k],[12]*8+[13]*4)==target[k])
    T = [witness_coeffs(W[5],s) for s in range(12)]
    for h,E in enumerate(kernels):
        A = forms(E)
        check(tuple(map(len,A.values()))==sizes[h])
        exclusion(A[5],T)
        for k in target:
            endpoint(h,k,A[k])
    print("Verified 148 edges and all 4 x 4095 larger-size comparisons.")


if __name__ == "__main__":
    main()
