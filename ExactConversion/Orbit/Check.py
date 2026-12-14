"""Exact finite sanity checks, independent of any counter-machine simulation."""
from fractions import Fraction as F
from itertools import product
from math import gcd


def mul(a, b):
    return [[sum(u*v for u, v in zip(x, y)) for y in zip(*b)] for x in a]


def act(a, x):
    return [sum(u*v for u, v in zip(row, x)) for row in a]


def diag(n):
    return [[int(i == j) for i in range(n)] for j in range(n)]


def det(x):
    return x[0][0]*x[1][1]-x[0][1]*x[1][0]


def exits(p):
    w, P = p**2, p**20
    s = w*w
    Q, R = [[w, 2], [0, 1]], [[w, 0], [-1, 1]]
    x = [1, 1-P]
    for sign, k in [(1, 0), (-1, 2)]:
        t = mul(mul([[sign, 0], [P*k, 1]], [[1, -1], [0, P]]), [[1, 0], [P*k, 1]])
        assert det(t) == sign*P and act(t, x) == [P*u for u in x]
    for b in [3, 4]:
        L = [[1, -1], [p**(2*b), 0]]
        assert det(L) == p**(2*b)
        assert all(a % w == 0 for a in L[1]) and act(L, [1, 1])[0] == 0
    count = 0
    for n, k, ell in product(range(4), range(1, 6), range(1, 7)):
        m = n+k+ell
        a, c = P**m, 1-P**(m+1)
        for j in range(ell+k):
            assert a % P == 0
            a //= P
            if j == ell-1:
                c += P*a
        assert a == P**n and c == 1+P**(n+k+1)*(1-P**ell) < -1
        assert a != a*c+(1-c)//w
        z = 1+s*(27+a)
        zp = s*a+(1+s*27)*c
        assert gcd(zp, c) == 1
        N = P**(n+k+1)*(P**ell-1)//s
        assert (zp-z) % (N*s) == (c-1) % (N*s) == 0
        u = pow(c, -1, abs(N*s*zp))
        v = (u*c-1)//zp
        B = mul(mul(Q, [[u, zp], [v, c]]), R)
        T = mul(mul(Q, [[1, z], [0, 1]]), R)
        assert T == [[w*w-w*z-2, w*z+2], [-1, 1]]
        assert det(B) == det(T) == w*w
        assert all((B[i][j]-T[i][j]) % (N*w) == 0 for i in range(2) for j in range(2))
        assert [B[0][0], B[1][0]] != [T[0][0], T[1][0]]
        count += 1
    return count


def scores():
    # Use test start E, hence the functional uses the first coordinate.
    matrices = [[[1, 2], [3, 8]], [[0, -2], [1, 3]]]
    count = 0
    for d in [3, 4, 5]:
        eta, alpha = F(1, 10000), F(1, 100)
        J, inv = diag(d-1), diag(d-1)
        if d == 5:
            J[0][-1], inv[0][-1] = 1, -1
        J.append([-sum(col) for col in zip(*J)])
        centered = [[F(i == j)-F(1, d) for j in range(d)] for i in range(d-1)]
        left = mul(inv, centered)
        assert mul(left, J) == diag(d-1)
        transitions = []
        for (a, b), (c, e) in matrices:
            lin = [[a, c], [b, e]]
            if d > 3:
                lin = [[a*a, 2*a*c, c*c], [a*b, a*e+b*c, c*e], [b*b, 2*b*e, e*e]]
            if d == 5:
                lin = [row+[0] for row in lin]+[[0, 0, 0, 1]]
            perturb = mul(mul(J, lin), left)
            M = [[F(1, d)+eta*x for x in row] for row in perturb]
            assert all(min(row) > 0 and sum(row) == 1 for row in M)
            assert all(sum(col) == 1 for col in zip(*M))
            transitions.append(M)
        for z, m in product(range(1, 5), range(5)):
            v = [1, -z] if d == 3 else [-1, z, -z*z]
            if d == 5:
                v.append(F(1, 2))
            scale = alpha / (z if d == 3 else z*z)
            start = [F(1, d)+scale*x for x in act(J, v)]
            assert min(start) > 0 and sum(start) == 1
            for word in product(range(2), repeat=m):
                pi, mat = start, diag(2)
                for i in word:
                    pi = act(transitions[i], pi)
                    mat = mul(mat, matrices[i])
                q = mat[0][0]-z*mat[1][0]
                expected = {3: q, 4: -q*q, 5: F(1, 2)-q*q}[d]
                assert pi[0]-F(1, d) == eta**m*scale*expected
                count += 1
    return count


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions to run the checks")
    print(sum(exits(p) for p in (2, 3, 5, 7)), "auxiliary columns, completions and congruences verified.")
    print(scores(), "exact stochastic score identities verified.")
