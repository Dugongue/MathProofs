"""Small independent arithmetic checks of the constructions."""
from itertools import product, permutations
from math import comb
from random import Random

P = 1009


def rank(A, p=P):
    piv = {}
    for row in A:
        x = [v % p for v in row]
        for i in range(len(x)):
            a = x[i]
            if not a:
                continue
            if i in piv:
                x = [(v - a*w) % p for v, w in zip(x, piv[i])]
            else:
                t = pow(a, -1, p)
                piv[i] = [v*t % p for v in x]
                break
    return len(piv)


def primitive(k):
    return next(a for a in range(1, P)
                if pow(a, k, P) == 1 and all(pow(a, i, P) != 1 for i in range(1, k)))


def det(A):
    n = len(A)
    total = 0
    for perm in permutations(range(n)):
        term = 1
        for i, j in enumerate(perm):
            term *= A[i][j]*(-1)**sum(t > j for t in perm[:i])
        total += term
    return total % P


def balanced(h, z, w):
    root = primitive(h)
    A = [[0]*h for _ in range(h)]
    for j in range(h):
        A[j][j] = z*w - (j+1)**2
        A[j][(j+1) % h] += (z - pow(root,j,P)*w)*(-1)**((h-1) if j==0 else 0)
    return A


def grid(h):
    # formal conjugation on each circle in split coordinates
    root = primitive(2*h)
    points = []
    for i in range(1, h+1):
        for t in range(2*h):
            z,w = i*pow(root,t,P)%P, i*pow(root,-t,P)%P
            assert rank(balanced(h,z,w)) == h-1
            points.append([pow(z,j,P)*pow(w,k,P)
                           for j,k in product(range(2*h+1),repeat=2)])
    assert rank(points) == 2*h*h


rng = Random(1121)
for h in [1,2,3,4,6,7]:
    grid(h)
    for _ in range(5):
        z,w = rng.randrange(P),rng.randrange(P)
        f = 1
        for i in range(1,h+1):
            f *= z*w-i*i
        assert det(balanced(h,z,w)) == (f + z**h-w**h)%P
print("Balanced determinants, kernel dimensions and grid interpolation passed up to h=7")


def section(r):
    # First-order dual-number calculation modulo P.
    # Use coordinates z=(1,+/-i,...), with independent first-order changes
    # in the two planes.  Extra coordinate pairs begin at (1+z_j,1+1/z_j)
    # and have target product 2 before normalization.
    I = primitive(4)
    B = [[rng.randrange(P) for _ in range(r)] for j in range(r)]
    C = [[rng.randrange(P) for _ in range(r)] for j in range(r)]
    rows0,rows1 = [],[]
    for t in product((I,-I),repeat=r-1):
        z = [1]+list(t)
        y = [1]+[-u for u in t]
        a = [0]*r
        for j in range(1,r):
            b = sum(x*u for x,u in zip(B[j],z))
            c = sum(x*u for x,u in zip(C[j],y))
            rest = b*(1+y[j])+c*(1+z[j])
            a[j] = -rest*pow(z[j]-y[j],-1,P)%P
            assert ((z[j]*a[j]+b)*(1+y[j]) +
                    (1+z[j])*(c-y[j]*a[j]))%P == 0
        rows0.append([u*v for u in z for v in y])
        rows1.append([z[j]*y[k]*(a[j]-a[k]) for j,k in product(range(r),repeat=2)])
    zero = [0]*(r*r)
    block = [x+y for x,y in zip(rows0,rows1)] + [zero+x for x in rows0]
    d0 = rank(rows0)
    assert d0 == 1+comb(r,2)
    target = r*r-2*r+2
    assert 2**(r-1) >= target
    d1 = rank(block)-d0
    assert d0 <= d1 == target
    print("Phase section r, base rank, rank seen to first order, target:",r,d0,d1,target)


for r in range(6,9):
    section(r)
