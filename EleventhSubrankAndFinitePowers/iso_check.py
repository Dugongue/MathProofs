"""All products of binary 2 by 2 spaces and ternary extremizers. Needs NumPy."""
from itertools import product
from fractions import Fraction
import numpy as np


def spaces(n):
    result = {()}
    for x in range(1, 1 << n):
        for b in list(result):
            if all(x ^ y > x for y in b):
                result.add(tuple(sorted(b+(x,)+tuple(x ^ y for y in b))))
    return result


def matrix_basis(S):
    span = {0}
    out = []
    for a in S:
        if a not in span:
            out.append(a)
            span.update([y ^ a for y in span])
    return out


def kron(a,b):
    return sum(((a >> (2*i+j)) & (b >> (2*k+l)) & 1) << (8*i+4*k+2*j+l)
               for i,j,k,l in product(range(2),repeat=4))


def table(n):
    rows = [(1 << n)-1]
    def act(a,x):
        return sum(((((a >> (n*i)) & rows[0]) & x).bit_count() % 2) << i for i in range(n))
    mats = range(16) if n==2 else {kron(a,b) for a in range(16) for b in range(16)}
    action = {a:[act(a,x) for x in range(1 << n)] for a in mats}
    sub = [matrix_basis(S) for S in spaces(n)]
    def profile(mats):
        curve = [n+1]*(n+1)
        for X in sub:
            basis = [0]*n
            for a in mats:
                for x in X:
                    u = action[a][x]
                    while u:
                        j = u.bit_length()-1
                        if basis[j]:
                            u ^= basis[j]
                        else:
                            basis[j] = u
                            break
            curve[len(X)] = min(curve[len(X)],sum(bool(t) for t in basis))
        hull = []
        for x,y in enumerate(curve):
            while len(hull)>=2:
                a,b = hull[-2]
                c,d = hull[-1]
                if (d-b)*(x-c) < (y-d)*(c-a):
                    break
                hull.pop()
            hull.append((x,y))
        return [(b-d,a-c) for (c,d),(a,b) in zip(hull,hull[1:]) if b>d]
    return profile


def test_products():
    all2 = spaces(4)
    assert len(all2)==67
    p2,p4 = table(2),table(4)
    cases = [(matrix_basis(S),p2(matrix_basis(S))) for S in all2]
    for (A,p),(B,q) in product(cases,repeat=2):
        pred = {}
        for a,b in p:
            for c,d in q:
                z = Fraction(a*c,b*d)
                pred[z] = pred.get(z,0) + b*d
        actual = p4([kron(i,j) for i in A for j in B])
        assert pred == {Fraction(x,y):y for x,y in actual}
    print("All 4489 ordered products passed.")


def rank(a):
    a = a.copy() % 3
    r = 0
    for j in range(a.shape[1]):
        hits = np.flatnonzero(a[r:,j])
        if not hits.size:
            continue
        i = hits[0]+r
        a[[r,i]] = a[[i,r]]
        a[r] = a[r]*a[r,j] % 3
        c = a[:,j].copy()
        c[r] = 0
        a = (a-c[:,None]*a[r]) % 3
        r += 1
    return r


def ternary(s,extra):
    m = 5+s
    n = m+(extra+1)//2
    e = np.eye(m,dtype=int)
    u = e[:-1].sum(axis=0)
    p = np.array([u,e[-1],u+e[-1],u-e[-1]]) % 3
    left = np.vstack([e[:4],p,e[4:-1]])
    right = np.pad(np.vstack([p,e[:4],e[4:-1]]),((0,0),(0,n-m)))
    for j in range(extra):
        left = np.vstack([left,p[j%2]])
        right = np.vstack([right,np.eye(n,dtype=int)[m+j//2]])
    count = len(left)
    assert rank((left[:,:,None]*right[:,None,:]).reshape(count,-1))==count
    assert rank(left)==m and rank(right)==n
    group = [0]*4+[1]*4+list(range(2,s+2))+[1]*extra
    for a,b in [(left,right),(right,left)]:
        masks = {tuple(np.flatnonzero((b @ x)%3)) for x in product(range(3),repeat=b.shape[1])}
        for mask in masks:
            assert rank(a[list(mask)])==sum(rank(a[[i for i in mask if group[i]==j]])
                                             for j in range(s+2))
    if not extra:
        for z in [Fraction(1,2), Fraction(2,3), Fraction(1),Fraction(3,2),Fraction(2)]:
            answer = min(2,z*3)+min(3,z*2)+min(s,z*s)
            assert answer == min(rank(left[[i for i in range(count) if x>>i&1]])+
                                 z*rank(right[[i for i in range(count) if not x>>i&1]])
                                 for x in range(1<<count))


test_products()
for s in range(2):
    for extra in range(3):
        ternary(s,extra)
print("Ternary generator, support and square profile checks passed.")
