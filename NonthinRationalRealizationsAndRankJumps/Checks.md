# Exact algebraic checks for the two elliptic pencils

The first calculation checks the incidence equation, specializations and a rational example in the previously missed oval. The second checks the branch and descent identities, including the rank lower bound at $t=53/56$. Each block is a separate Python program using SymPy. These computations do not address the topological or arithmetic geometry arguments.

```python
"""Recheck the two pencils and a rational point on the missing oval.

Requires Python 3 and SymPy. All arithmetic is exact. This verifies the
algebraic calculations in the density proof, not its topological arguments.
"""
from itertools import combinations
import sympy as s

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled.")

x, t, c, k, u, v, z, a = s.symbols("x t c k u v z a")
R = s.Rational


def identity(expression):
    assert s.cancel(expression) == 0, expression


def coordinates(x, t, c):
    p = {1: s.Matrix([1, 0, 0]), 2: s.Matrix([0, 1, 0]),
         4: s.Matrix([0, 0, 1]), 7: s.Matrix([1, 1, 1]),
         0: s.Matrix([x+1, 1, c]), 5: s.Matrix([t, 0, 1])}
    for i, j, r, l, m in ((6, 1, 7, 2, 4), (3, 4, 0, 1, 2),
                          (9, 6, 5, 7, 0), (8, 5, 7, 3, 9)):
        p[i] = p[j].cross(p[r]).cross(p[l].cross(p[m]))
    return p


P = coordinates(x, t, c)
A = t*(t+2*x+1)
B = -(t+x)*(t*x+2*t+2*x+2)
C = (t+x)*(x+1)*(t+x+1)
F = A*c**2 + B*c + C
identity(P[2].dot(P[8].cross(P[0])) - F)
assert s.gcd(A, C) == 1
Q = (t-2)**2*x**2 + (t**3-4*t**2-4*t+8)*x + 4*(1-t**2)
D = x*(x+t)*Q
identity(B**2 - 4*A*C - D)
g = t**3-8*t**2+24*t-16
identity(s.discriminant(Q, x) - t**3*g)
assert s.discriminant(g, t) != 0
identity(s.discriminant(D, x) - 256*t**5*(t-1)**6*(t+1)**2*g)
identity(Q.subs(x, -t) - 4*(t-1)**2)
identity(Q.subs(x, 0) - 4*(1-t**2))
identity(D.subs(x, -1) - t**2*(t-1)**2)
print("Incidence equation, branch polynomials and first section verified.")


def double(point, b, d, e):
    X, Y = map(s.Rational, point)
    assert Y != 0 and Y**2 == X**3+b*X**2+d*X+e
    slope = (3*X**2+2*b*X+d)/(2*Y)
    X2 = slope**2 - b - 2*X
    Y2 = slope*(X-X2)-Y
    assert Y2**2 == X2**3+b*X2**2+d*X2+e
    return X2, Y2


E = a**3+4*a**2-960*a+9216
assert s.discriminant(E, a) != 0
identity(E.subs(a, 24/x)-24**2*D.subs(t, -2)/x**4)
P2 = double((-24, 144), 4, -960, 9216)
P4 = double(P2, 4, -960, 9216)
P8 = double(P4, 4, -960, 9216)
assert P2 == (48, -288) and P4 == (21, -9) and P8[0] == R(3297, 4)
assert (9*P8[0]+12).q == 4
print("First specialization verified. X(8P) =", P8[0])

H = Q.subs(x, -k*t)
J = -k*(1-k)*H
identity(D.subs(x, -k*t) - t**2*J)
identity(H.subs(t, 1)+k*(1-k))
derivative = k*(1-k)*t**2*(3-t)+2*(k**2+k-1)*t-2*k
identity(s.diff(H, t)/4 - derivative)
identity(2*(2*k-1)*t-2*k-derivative-k*(1-k)*t*(1-t)*(2-t))
G = u**4-2*u**2-16*u+1
identity(16*J.subs({k: R(1, 2), t: 1-u}) - G)
assert s.discriminant(G, u) != 0
X = (v+u**2-1)/2
Y = X*u-2
identity(Y**2-X**3-X**2-4 + X*(v**2-G)/4)
assert s.discriminant(a**3+a**2+4, a) != 0
assert [(X.subs({u: 0, v: h}), Y.subs({u: 0, v: h}))
        for h in [1, -1]] == [(0, -2), (-1, -2)]
R2 = double((0, -2), 1, 0, 4)
R4 = double(R2, 1, 0, 4)
assert R2 == (-1, 2) and R4[0] == R(17, 16)
assert (9*R4[0]+3).q == 16
print("Transverse pencil and monotonicity identity verified. X(4R) =", R4[0])

example = {x: -R(7, 8), t: R(53, 56), c: R(4, 11)}
assert F.subs(example) == 0 and Q.subs(example) < 0
assert R(92, 100) < example[t] < 1 and -example[t] < example[x] < 0
assert (2*A*c + B).subs(example) == R(37, 896)
p = coordinates(example[x], example[t], example[c])
assert all(any(p[i].cross(p[j])) for i, j in combinations(range(10), 2))
triples = {frozenset((i,j,r)) for i,j,r in combinations(range(10), 3)
           if p[i].dot(p[j].cross(p[r])) == 0}
assert triples == {frozenset(map(int, word)) for word in
                   "123 145 167 389 280 790 578 659 430 246".split()}
print("Missing oval example verified. All 45 distinctness and 120 triple tests passed.")
```

```python
"""Check the geometric and arithmetic identities in the nonthinness argument.

Requires Python 3 and SymPy. The assertions cover polynomial identities and
one exact rank lower bound, not the arithmetic geometry theorems in the proof.
"""
import sympy as s

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled.")

x, t, k, X = s.symbols("x t k X")
a = (t-2)**2
b = t**3-4*t**2-4*t+8
c = 4*(1-t**2)
g = t**3-8*t**2+24*t-16
h = t**3-4*t**2+12*t-8
lam = (k-1)/k
Q = a*x**2+b*x+c
D = x*(x+t)*Q
H = k*(k-1)*t**4 + 4*k*(1-k)*t**3 + 4*(k**2+k-1)*t**2 - 8*k*t + 4


def identity(expr):
    assert s.cancel(expr) == 0, expr


identity(Q.subs(x, -k*t) - H)
identity(H - 4*(t-1)**2 - (k-1)*t*h - (k-1)**2*t**2*(t-2)**2)
identity(H.subs(k, 0) - 4*(1-t**2))
identity(H.subs(t, 0)-4)
identity(s.Poly(H, t).LC()-k*(k-1))
assert s.gcd(s.Poly(H, k).LC(), H.subs(k, 0)) == 1
assert s.discriminant(s.diff(g, t), t) < 0
assert s.discriminant(s.diff(h, t), t) < 0
assert g.subs(t, s.Rational(9, 10)) < 0 < h.subs(t, s.Rational(9, 10))
identity(s.discriminant(H, t) - 4096*k*(k-1)**2*(k**3-4*k**2+8*k-4))
identity(s.discriminant(Q, x)-t**3*g)
print("Branch, twist and positivity identities verified.")

cubic = (X+c)*(X**2+t*b*X+t**2*a*c)
identity(cubic.subs(X, t*c/x)-t**2*c**2*D/x**4)
identity(c*s.expand(Q.subs(x, -t))-s.diff(cubic, X).subs(X, -c))
identity(c*s.expand(Q.subs(x, -t))-16*(1-t**2)*(t-1)**2)
identity((t*c/x+c).subs(x, -1)-4*(1+t)*(1-t)**2)
identity((t*c/x+c).subs(x, -k*t)-4*lam*(1-t**2))
identity(s.discriminant(X**2+t*b*X+t**2*a*c, X)-t**5*g)
print("Descent homomorphism inputs and two-torsion discriminant verified.")


def parity(q):
    num, den = s.fraction(s.cancel(q))
    assert num != 0
    primes = {p for p, e in s.factorint(abs(int(num)*int(den))).items() if e%2}
    if q < 0:
        primes.add(-1)
    return primes


tt = s.Rational(53, 56)
xx = -s.Rational(7, 8)
kk = -xx/tt
zz = s.Rational(37, 896)
identity(D.subs({t: tt, x: xx})-zz**2)
assert parity((t**3*g).subs(t, tt))
assert s.discriminant(cubic, X).subs(t, tt) != 0
classes = [1+t, 1-t**2, lam*(1-t**2)]
subsets = [s.prod(cls.subs({t: tt, k: kk}) for i, cls in enumerate(classes)
                   if mask & (1 << i)) for mask in range(1, 8)]
assert all(parity(value) for value in subsets)
print("At t = 53/56 the seven nonempty products of descent classes are nonsquares.")
print("The rational two-torsion dimension is one, so this fibre has rank at least two.")
```
