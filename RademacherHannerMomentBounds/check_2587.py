"""Exact rational Bernstein verifier for the unrestricted p >= 2587/1000 bound."""

from fractions import Fraction as F
from itertools import product
from math import comb


def add(*polys):
    out = {}
    for poly in polys:
        for monomial, coefficient in poly.items():
            out[monomial] = out.get(monomial, F(0)) + coefficient
    return {m: k for m, k in out.items() if k}


def multiply(a, b):
    out = {}
    for u, c in a.items():
        for v, d in b.items():
            m = tuple(x + y for x, y in zip(u, v))
            out[m] = out.get(m, F(0)) + c * d
    return {m: k for m, k in out.items() if k}


def scale(a, c):
    return {m: k * c for m, k in a.items() if k * c}


def const(c):
    return {(0, 0, 0): F(c)}


def squared(a):
    return multiply(a, a)


def bisect(controls, degrees, axis):
    left, right = {}, {}
    remaining = [range(d + 1) if i != axis else range(1)
                 for i, d in enumerate(degrees)]
    for exponents in product(*remaining):
        keys = [exponents[:axis] + (k,) + exponents[axis+1:]
                for k in range(degrees[axis] + 1)]
        points = [controls[key] for key in keys]
        for k in range(len(points)):
            left[keys[k]] = points[0]
            right[keys[-k-1]] = points[-1]
            points = [(a+b)/2 for a, b in zip(points, points[1:])]
    return left, right


def certify():
    q = F(587, 1000)
    K = F(122561, 200000)
    A = F(759, 1000)
    max_Y = F(121, 1000)
    max_T = A**4 + (1-A*A)**2
    G = F(5069, 5000)
    r = q/2
    c = F(8, 9) * r * (1-r)

    # Rational slack in sharp Khintchine, the dominant coefficient
    # for A >= 759/1000, the fourth-moment cap, and the exclusions.
    assert K**2000 * 2**1413 <= 1
    assert (G/(1+q))**1000 * 2**413 <= A**587
    assert A*A >= F(1, 2)
    assert 1 - K*(1+q) - q*(1-K)*max_Y < 0
    assert G > 1 and G-1 + max_Y*(q-(G-K)/(A*A)) > 0
    assert 2 - 2*max_T - 8*max_Y + 16*max_Y**2 > 0

    degrees = (2, 2, 4)
    T = {(1, 0, 0): max_T}
    u = {(0, 1, 0): F(1)}
    Y = {(0, 0, 1): max_Y}

    # z=Z/Y lies in [Y,A²]. This substitution parametrizes that
    # interval by u in [0,1], also allowing the degenerate case Y=0.
    z = add(Y, multiply(u, add(const(A*A), scale(Y, -1))))

    rank_mu2 = add(const(2), scale(T, -2), multiply(add(scale(z, 16), const(-8)), Y))
    upper_mu3 = add(
        const(12), scale(T, -28+16*A*A),
        multiply(add(const(-76), scale(T, 140), scale(z, 224),
                     scale(squared(z), -272)), Y),
    )
    loss = add(const(1-K*(1+q)), scale(Y, -q*(1-K)))
    p = add(scale(squared(rank_mu2), c), scale(multiply(loss, upper_mu3), -1))
    assert all(all(k <= d for k, d in zip(monomial, degrees)) for monomial in p)

    controls = {}
    for j in product(*(range(d + 1) for d in degrees)):
        total = F(0)
        for k, coefficient in p.items():
            if all(m <= n for m, n in zip(k, j)):
                for power, index, d in zip(k, j, degrees):
                    coefficient *= F(comb(index, power), comb(d, power))
                total += coefficient
        controls[j] = total

    boxes = [controls]
    for axis in [2, 2, 2, 0, 0]:
        boxes = [box for parent in boxes for box in bisect(parent, degrees, axis)]
    minimum = min(value for box in boxes for value in box.values())
    print(f"{len(boxes)} Bernstein boxes, degree {degrees}, minimum coefficient {minimum}")
    assert minimum > 0


if __name__ == "__main__":
    certify()
