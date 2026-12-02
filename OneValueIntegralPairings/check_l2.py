"""Finite exact checks of local lemmas for the symmetric L2 observation block."""

from itertools import product
from math import gcd


def mv(M, v):
    a,b,c,d = M
    x,y = v
    return (a*x+b*y, c*x+d*y)


def mm(A, B):
    a,b,c,d = A
    e,f,g,h = B
    return (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)


def trans(M):
    a,b,c,d = M
    return (a,c,b,d)


def det(M):
    a,b,c,d = M
    return a*d-b*c


def inv(M):
    a,b,c,d = M
    q = det(M)
    assert abs(q) == 1
    return (q*d,-q*b,-q*c,q*a)


def direction(v):
    c = gcd(*v)
    assert c
    w = tuple(x // c for x in v)
    if next(x for x in w if x) < 0:
        w = tuple(-x for x in w)
    return w


def digraph_checks():
    colors = [(1,0), (0,1), (1,1)]
    R = set()
    for i,p in enumerate(colors):
        for j,q in enumerate(colors):
            M = (p[0],q[0],p[1],q[1])
            if M[1] % 2 == M[2] % 2 and det(M) % 2:
                assert M == trans(M) and abs(det(M)) == 1
                R.add((i,j))
    assert R == {(0,1),(1,0),(1,2),(2,0)}
    def compose(A,B):
        return {(a,c) for a,b in A for d,c in B if b == d}
    R2 = compose(R,R)
    R3 = compose(R2,R)
    C = {(i,j) for i,j in R if (j,i) in R2}
    assert C == {(0,1),(1,2),(2,0)}
    P = {(i,j) for i,j in product(range(3),repeat=2)
         if all(((i+k)%3,(j+k)%3) in R3 for k in range(3))}
    assert compose(C,P) == {(i,j) for i,j in product(range(3),repeat=2) if i != j}
    return len(R)


def fibonacci_checks():
    f = {0:0, 1:1}
    for i in range(1,102):
        f[i+1] = f[i] + f[i-1]
        f[-i] = (-1)**(i+1) * f[i]
    for n in range(2,101):
        start = -(n // 2)
        rows = [(f[j-1],f[j]) for j in range(start,start+n+1)]
        M = max(abs(x) for r in rows for x in r)
        assert f[n] <= 2*M*M and M <= f[(n+1)//2+1]
        for p,q,r in zip(rows,rows[1:],rows[2:]):
            H = inv((p[0],q[0],p[1],q[1]))
            assert H == trans(H) and mv(H,p) == (1,0)
            assert mv(H,q) == (0,1) and mv(H,r) == (1,1)
    return 99


def main():
    print(f"{digraph_checks()} lifted directed arcs and the exact three-color inequality gadget passed.")
    print(f"{fibonacci_checks()} exponential-height Fibonacci chains passed.")
    J = (0,-1,1,0)
    small = range(-3, 4)
    group = [M for M in product(small,repeat=4) if abs(det(M)) == 1]
    constructions = transpose_tests = rank_one = 0
    for C in group:
        rhs = tuple(det(C)*x for x in mm(J,mm(inv(C),inv(J))))
        assert trans(C) == rhs
        transpose_tests += 1
        p = mv(C,(1,0))
        for d in product(small,repeat=2):
            x,y = mv(trans(C),d)
            S = (x,y,y,1)
            H = mm(trans(inv(C)),mm(S,inv(C)))
            assert H == trans(H) and mv(H,p) == d
            constructions += 1
    for a,b,c in product(range(-6,7),repeat=3):
        H = (a,b,b,c)
        if det(H) or H == (0,0,0,0):
            continue
        col = (a,b) if (a,b) != (0,0) else (b,c)
        x,y = direction(col)
        D = (x*x,x*y,x*y,y*y)
        j = next(j for j in range(4) if D[j])
        assert H[j] % D[j] == 0
        k = H[j] // D[j]
        assert H == tuple(k*z for z in D)
        rank_one += 1
    print(f"{transpose_tests} inverse-transpose identities, {constructions} symmetric lifts, and {rank_one} rank-one decompositions passed.")


if __name__ == "__main__":
    main()
