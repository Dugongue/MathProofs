"""Finite tests of the local counting inequalities in Clipping.md."""
from itertools import product, permutations, combinations_with_replacement
from fractions import Fraction as F

ROWS = range(3)
ORDER = list(permutations(ROWS))


def full(x):
    return min(x) >= 0


def inside(d, e, k):
    return e[k] < 0 and all(e[i] > d[i] for i in ROWS if i != k)


def outside(d, q, k, n):
    i, j = (u for u in ROWS if u != k)
    return (0 <= 2*q[k] < d[k] and
            (q[i]+d[j] > n or q[j]+d[i] > n))


def extra(d,e,f,k,n):
    if not inside(d,e,k) or f[k] < 0 or f[k] * 2 >= d[k]:
        return False
    i,j = (u for u in ROWS if u != k)
    if f[i] < 0:
        i,j = j,i
    return f[j] < 0 and f[k] >= d[j] and d[k] > e[j] and f[k] < min(e[i],e[j])


def triangle(triple,n):
    m = sum(map(full,triple))
    assert m >= 1
    success = 0
    for i,j,k in ORDER:
        a,b,c = triple[0][i],triple[1][j],triple[2][k]
        success += min(a,b,c) >= 0 and a+b+c < n
    upper = 2**(m-1)
    for a,b,c in ORDER:
        d,e,q = triple[a],triple[b],triple[c]
        if not full(d):
            continue
        for k in ROWS:
            u = inside(d,e,k)
            v = inside(d,q,k)
            s = outside(d,e,k,n)
            t = outside(d,q,k,n)
            if b<c:
                upper -= u*v+s*t
            upper += u*t
            if m==1:
                upper += extra(d,e,q,k,n)
            if m==2 and u and q[k] >= 0 and full(q) and inside(q,e,k):
                upper -= sum(min(q[k],d[k]) > e[i] for i in ROWS if i != k) if a<c else 0
    assert success <= upper, (triple,success,upper)


def test(n):
    # A negative sentinel denotes an omitted coordinate, including at an endpoint.
    packets = [(i,j,n-i-j) for i in range(n+1) for j in range(n+1-i)]
    for i in ROWS:
        for x in range(n+1):
            packets.append(tuple((-1,x,n-x)[(j-i)%3] for j in ROWS))
    count=0
    for triple in combinations_with_replacement(packets,3):
        if full(triple[0]):
            triangle(triple,n)
            count+=1
    print("Packets, denominator and triples tested",len(packets),n,count)


if __name__ == "__main__":
    t = F(61,500)
    x = 1-t
    L = (x**3-(3*x-1)**3/12-t**3)/(3*x)
    assert L * F(29081,10000)**2 > 1
    print("Lower bound on the density",L)
    test(9)
