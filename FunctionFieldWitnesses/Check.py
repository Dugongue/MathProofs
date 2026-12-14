"""Exact checks for the branch-count formulas. Requires Python 3 and SymPy."""
import sympy as sp


K = sp.QQ.frac_field("t")
t = K.gens[0]
F = t**3 - t + 1


def rational(expr):
    return K.convert(expr)


# Represent a point over the splitting curve as (x(t), y(t)*sqrt(F)).
def add(P, Q):
    x, y = P
    X, Y = Q
    if x == X:
        assert y == Y
        slope = rational((3*x**2 - 1) / (2*y*F))
    else:
        slope = rational((Y-y)/(X-x))
    a = rational(F*slope**2 - x - X)
    b = rational(slope*(x-a)-y)
    assert rational(F*b**2 - a**3 + a - 1) == 0
    return a, b


def pol(f):
    return sp.Poly(str(f), sp.symbols("t"), domain=sp.QQ)


def verify():
    generator = (t, K.one)
    first = add(generator, generator)
    assert pol(first[0].numer).eval(0)/pol(first[0].denom).eval(0) == sp.Rational(1, 4)
    h3 = pol(3*t**4 - 6*t**2 + 12*t - 1)
    assert pol((first[0] - t).numer).monic() == h3.monic()
    torsion, other = [], []
    point = first
    for i in range(1, 5):
        if i != 1:
            point = add(point, first)
        a, b = pol(point[0].numer), pol(point[0].denom)
        d = 4*i*i
        assert a.degree() == d and b.degree() < d
        # Use all four three-torsion coordinates simultaneously.
        m = 3*a**4 - 6*a**2*b**2 + 12*a*b**3 - b**4
        n = a*(4*a-b)
        assert m.degree() == 4*d and n.degree() == 2*d
        assert m.gcd(m.diff()).degree() == n.gcd(n.diff()).degree() == 0
        torsion.append(m)
        other.append(n)
    for m in torsion:
        for n in other:
            assert m.gcd(n).degree() == 0
    print("Indices 1 through 4: degree, squarefreeness and 16 disjointness checks passed.")
    def count(u, v):
        return 8*(u*u + v*v)
    for x in range(-12, 13):
        for y in range(-12, 13):
            for p in (x*y-1, x*y, x*y+1, 0, -1, 1):
                assert count(x+y, p-1) - count(x-y, p+1) == 32*(x*y-p)
    print("3750 signed multiplication comparisons passed.")


if __name__ == "__main__":
    verify()
