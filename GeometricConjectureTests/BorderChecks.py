"""Small exact checks. No external packages. Use assertions."""
from fractions import Fraction as F
from itertools import product
from random import Random


def table(d, levels):
    return [[(1-d if i == j else 1)*((d*d+1)**h)
             for h in range(levels) for j in range(d)] for i in range(d)]


def sign_set(W):
    d, r = len(W), len(W[0])
    assert all(sum(col)==0 for col in zip(*W))
    P = [e for e in product(range(r), repeat=d)
         if sum(W[i][e[i]] for i in range(d)) <= 0]
    assert len(P)*d >= r**d
    return P


def pivot_checks(W, symmetric=False):
    P = sign_set(W)
    d, r = len(W), len(W[0])
    order = [sorted(range(r), key=row.__getitem__) for row in W]
    best = same = F(0)
    needed = 0
    for s in product(range(1,r+1),repeat=d):
        box = [set(O[:v]) for O,v in zip(order,s)]
        m = sum(all(k in b for k,b in zip(e,box)) for e in P)
        ratio = F(m,r**(d-1)*sum(s))
        best = max(best,ratio)
        if len(set(s))==1:
            same = max(same,ratio)
        required = m+sum(v*(r-v) for v in s)
        needed = max(needed, r+(required+sum(s)-1)//sum(s))
    if symmetric:
        assert best == same
    assert best*d*d >= 1
    assert needed <= 2*r+best*r**(d-1)+1
    return needed


def rank_mod(M,p):
    i = 0
    for j in range(len(M[0])):
        pos = next((k for k in range(i,len(M)) if M[k][j]%p),None)
        if pos is None:
            continue
        M[i], M[pos] = M[pos], M[i]
        inv = pow(M[i][j],-1,p)
        for k in range(i+1,len(M)):
            a = M[k][j]*inv%p
            if a:
                M[k] = [(u-a*v)%p for u,v in zip(M[k],M[i])]
        i+=1
        if i==len(M):
            break
    return i


def differential(W,symmetric=False):
    P = sign_set(W)
    d,r = len(W),len(W[0])
    n = pivot_checks(W,symmetric)
    rng = Random(17)
    for p in [2,3,101]:
        for trial in range(20):
            arrays = {(i,a,e):rng.randrange(p) for i in range(d)
                      for a in range(n-r) for e in product(range(r),repeat=d-1)}
            M = [[arrays[i,a,e[:i]+e[i+1:]] if e[i]==j else 0
                  for i in range(d) for a in range(n-r) for j in range(r)] for e in P]
            if rank_mod(M,p)==len(P):
                break
        else:
            raise AssertionError((d,r,n,p))
    print("Full differential in characteristics 2, 3, 101 for (order, width, n, positions)",
          (d,r,n,len(P)))


def estimate():
    A = F(1000000,2897**2)
    def R(x):
        return 3*A*x-x**3+(3*x-1)**3/12
    x = F(85433,100000)
    slope = 3*A-3*x**2+3*(3*x-1)**2/4
    assert R(F(1,3))>0 and R(F(3,5))>0
    assert all(R(x)+(t-x)*slope>F(1,100000) for t in (F(3,5),1))
    print("Strict rational estimate passed")


if __name__=="__main__":
    estimate()
    differential(table(3,1),True)
    differential(table(3,2),True)
    differential(table(4,1),True)
    differential([[0,1,2,5],[8,1,1,-3],[-8,-2,-3,-2]])
