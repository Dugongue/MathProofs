"""Rational and local counting checks for Reciprocal.md and Separated.md."""
from itertools import permutations, combinations_with_replacement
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


def mixed(triple,n,small):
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
            new_u = u and d[k] <= max(e)
            new_v = v and d[k] <= max(q)
            if b<c:
                upper -= new_u*new_v+s*t
            upper += new_u*t
            if m == 1 and u and b > c:
                if not new_u:
                    upper += 1 if small[c] == k else -1
                else:
                    j = small[b]
                    upper += int(d[k] > e[j] and q[j] < 0 and small[c] == k)
            if m==2 and u and q[k] >= 0 and full(q) and inside(q,e,k):
                upper -= sum(min(q[k],d[k]) > e[i] for i in ROWS if i != k) if a<c else 0
    assert success <= upper, (triple,success,upper)



def tests(n):
    # List pairs in order of smaller entry, using both choices for ties.
    # A negative sentinel marks an omitted entry.
    triples = [(i, j, n-i-j) for i in range(n+1) for j in range(n+1-i)]
    pairs = []
    for i, j, k in ORDER:
        for m in range(n//2+1):
            pair = [-1]*3
            pair[i], pair[j] = m, n-m
            pairs.append((tuple(pair), i))
    count = 0
    for d in triples:
        for e, i in pairs:
            for f, j in pairs:
                if e[i] <= f[j]:
                    mixed((d, e, f), n, (None, i, j))
                    count += 1
    for d, q in combinations_with_replacement(triples, 2):
        for e, i in pairs:
            mixed((d, q, e), n, (None, None, i))
            count += 1
    print("Mixed triples tested, counting choices at ties", count)


def reciprocal():
    t = F(2, 15)
    x = 1-t
    coefficient = (x**3-(3*x-1)**3/12-t**3/2)/(3*x)
    assert coefficient == F(347, 2925)
    assert coefficient * F(290335, 10**5)**2 > 1
    print("Nonpositive density bound", coefficient)
    tests(8)


def separated():
    def equation(z):
        return 2*z**3 - 9*z**2 + 6

    lo, hi = F(0), F(1)
    for _ in range(100):
        mid = (lo+hi)/2
        if equation(mid) > 0:
            lo = mid
        else:
            hi = mid
    assert equation(lo) > 0 >= equation(hi)
    # Bound the numerator and denominator in C^2 separately.
    below = 3*(3-2*hi)**2/(1-2*lo**3/3)
    above = 3*(3-2*lo)**2/(1-2*hi**3/3)
    assert F(2897090124173, 10**12)**2 < below <= above < F(2897090124174, 10**12)**2
    print("Separated coefficient lies between 2.897090124173 and 2.897090124174")


if __name__ == "__main__":
    reciprocal()
    separated()
