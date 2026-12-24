#!/usr/bin/env python3
"""Independent exact verifier for the limsup-exponent certificates.

A certificate for (l, k) consists of an irreducible integer polynomial f with an isolating
interval for a root rho > 0, and a finite list of vectors V over Q(rho) (some given explicitly
as eigenvectors of products A_w, the others defined as A_e v / rho for an earlier vertex v).
The verifier checks with exact rational arithmetic that
  (i)   every vertex is entrywise >= 0;
  (ii)  for every vertex v and digit e, A_e v / rho equals a vertex, or is <= sum_i lam_i V_i
        entrywise for given rationals lam_i >= 0 with sum lam_i < 1;
  (iii) every explicit vertex r of word w satisfies A_w r = rho^{|w|} r and r != 0;
  (iv)  some vertex has a positive first coordinate.
(i),(ii),(iv) give max_{n<l^m} b_{k,l}(n) <= C rho^m; (iii) gives the matching lower bound.
"""
import json, sys, glob
from fractions import Fraction as Fr
import sympy as sp

if not __debug__:
    raise RuntimeError("Assertions are required. Run Python without -O or -OO.")

X = sp.Symbol('x')

def matrices(l, k):
    # x(n) = (b(n), b(n-1), ..., b(n-W+1)),  b(l n + e) = sum_{i=0}^{floor((k-e)/l)} b(n-i)
    W = k + 2
    As = []
    for e in range(l):
        M = [[0] * W for _ in range(W)]
        for t in range(W):
            s = e - t            # index l*n + s ; write s = l*(-q) + f with 0<=f<l
            f = s % l; q = (f - s) // l
            for i in range((k - f) // l + 1):
                assert q + i < W
                M[t][q + i] += 1
        As.append(M)
    return As

class F:
    def __init__(self, coeffs, lo, hi):
        P = sp.Poly([sp.Integer(int(c)) if '/' not in c else sp.Rational(c) for c in coeffs], X)
        assert len(sp.factor_list(P)[1]) == 1 and sp.factor_list(P)[1][0][1] == 1, "f not irreducible"
        self.P = P.monic()
        self.d = self.P.degree()
        self.c = [Fr(str(c)) for c in self.P.all_coeffs()]
        self.lo, self.hi = Fr(lo), Fr(hi)
        assert 0 < self.lo < self.hi
        assert sp.Poly(P).count_roots(sp.Rational(lo), sp.Rational(hi)) == 1, "interval not isolating"
        assert self.P.eval(sp.Rational(lo)) != 0 and self.P.eval(sp.Rational(hi)) != 0
    def red(self, a):
        a = list(a)
        while len(a) > self.d:
            top = a.pop(); n = len(a)
            if top:
                for i in range(1, self.d + 1):
                    a[n - i] -= top * self.c[i]
        return tuple(a + [Fr(0)] * (self.d - len(a)))
    def mul(self, a, b):
        r = [Fr(0)] * (2 * self.d - 1)
        for i, x in enumerate(a):
            if x:
                for j, y in enumerate(b):
                    if y: r[i + j] += x * y
        return self.red(r)
    def add(self, a, b): return tuple(x + y for x, y in zip(a, b))
    def sub(self, a, b): return tuple(x - y for x, y in zip(a, b))
    def scal(self, q, a): return tuple(q * x for x in a)
    def const(self, q): return tuple([Fr(q)] + [Fr(0)] * (self.d - 1))
    def zero(self, a): return all(x == 0 for x in a)
    def inv(self, a):
        g = sp.Poly([sp.Rational(str(x)) for x in reversed(a)], X)
        h = sp.Poly(sp.invert(g, self.P), X)
        return self.red([Fr(str(c)) for c in reversed(h.all_coeffs())])
    def _range(self, a, lo, hi):
        mn = mx = Fr(0)
        for i, c in enumerate(a):
            if c > 0: mn += c * lo ** i; mx += c * hi ** i
            elif c < 0: mn += c * hi ** i; mx += c * lo ** i
        return mn, mx
    def sign(self, a):
        if self.zero(a): return 0      # f irreducible, so a(rho)=0 iff a = 0 in Q[x]/(f)
        lo, hi = self.lo, self.hi
        flo = self.P.eval(sp.Rational(lo.numerator, lo.denominator))
        for _ in range(4000):
            mn, mx = self._range(a, lo, hi)
            if mn > 0: return 1
            if mx < 0: return -1
            mid = (lo + hi) / 2
            fm = self.P.eval(sp.Rational(mid.numerator, mid.denominator))
            if fm == 0: lo = hi = mid
            elif (fm > 0) == (flo > 0): lo, flo = mid, fm
            else: hi = mid
        raise RuntimeError("sign not resolved")

def verify(path):
    with open(path, encoding="utf-8") as stream:
        C = json.load(stream)
    l, k = C['l'], C['k']
    assert 2 <= l <= 5 and k >= l*l and (k+1) % l
    K = F(C['minpoly'], *C['interval'])
    assert K.lo > Fr(k+1, l), "strict comparison with the average failed"
    A = matrices(l, k); W = len(A[0])
    rho = K.red([Fr(0), Fr(1)]); rinv = K.inv(rho)
    def app(e, v):
        out = []
        for i in range(W):
            acc = K.const(0)
            for j in range(W):
                if A[e][i][j] and not K.zero(v[j]): acc = K.add(acc, K.scal(A[e][i][j], v[j]))
            out.append(acc)
        return out
    V = []; roots = []
    for item in C['vertices']:
        if item[0] == 'root':
            assert item[1] and all(ch in "01234"[:l] for ch in item[1])
            v = [tuple(Fr(c) for c in comp) for comp in item[2]]
            assert len(v) == W and all(len(c) == K.d for c in v)
            V.append(v); roots.append((item[1], len(V) - 1))
        else:
            par, e = item
            assert 0 <= par < len(V) and 0 <= e < l
            V.append([K.mul(rinv, x) for x in app(e, V[par])])
    assert roots, "missing eigenvector"
    for v in V:                                                   # (i)
        assert all(K.sign(x) >= 0 for x in v), "negative vertex entry"
    for w, i in roots:                                            # (iii)
        r = V[i]; y = r
        for ch in w: y = app(int(ch), y)
        mu = K.const(1)
        for _ in w: mu = K.mul(mu, rho)
        assert all(K.zero(K.sub(a, K.mul(mu, b))) for a, b in zip(y, r)), "eigen relation fails"
        assert any(not K.zero(x) for x in r)
    seen = set()
    for j, e, kind, data in C['checks']:                          # (ii)
        assert 0 <= j < len(V) and 0 <= e < l and (j, e) not in seen
        assert kind in ("eq", "le")
        seen.add((j, e))
        y = [K.mul(rinv, x) for x in app(e, V[j])]
        if kind == 'eq':
            assert 0 <= data < len(V)
            assert all(K.zero(K.sub(a, b)) for a, b in zip(y, V[data])), "eq check fails"
        else:
            lam = {int(i): Fr(q) for i, q in data.items()}
            assert all(0 <= i < len(V) for i in lam)
            assert all(q >= 0 for q in lam.values()) and sum(lam.values()) < 1
            for t in range(W):
                rhs = K.const(0)
                for i, q in lam.items(): rhs = K.add(rhs, K.scal(q, V[i][t]))
                assert K.sign(K.sub(rhs, y[t])) >= 0, "domination fails"
    assert seen == {(j, e) for j in range(len(V)) for e in range(l)}, "missing checks"
    assert any(K.sign(v[0]) > 0 for v in V)                       # (iv)
    return l, k, len(V), [w for w, _ in roots], sp.Poly(K.P).as_expr()

def selftest():
    # the transfer matrices reproduce b_{k,l}, computed from its definition by brute force
    for l, k in [(2, 4), (2, 9), (3, 10), (3, 14), (4, 21)]:
        N = l ** 4
        def count(n, p=0):
            if n == 0: return 1
            if l ** p > n: return 0
            return sum(count(n - a * l ** p, p + 1) for a in range(k + 1)
                       if a * l ** p <= n and (n - a * l ** p) % l ** (p + 1) == 0)
        b = [count(n) for n in range(N)]
        A = matrices(l, k); W = len(A[0])
        for n in range(N):
            x = [1] + [0] * (W - 1); ds = []
            m = n
            while m: ds.append(m % l); m //= l
            for d in reversed(ds): x = [sum(A[d][i][j] * x[j] for j in range(W)) for i in range(W)]
            assert x == [b[n - t] if n - t >= 0 else 0 for t in range(W)]
    print("selftest: transfer matrices agree with the definition of b_{k,l}")

if __name__ == '__main__':
    selftest()
    files = sys.argv[1:] or sorted(glob.glob('cert_*.json'))
    if not files:
        sys.exit("No certificate files found.")
    for p in files:
        l, k, nv, ws, f = verify(p)
        print(f"PASS l={l} k={k} smp={ws} vertices={nv} minpoly: {f}")
