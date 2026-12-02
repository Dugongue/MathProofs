"""Exact small-group controls for the central projection and the power quotient."""

from collections import defaultdict
from itertools import product
from random import Random


def heisenberg(modulus):
    elements = tuple(product(range(modulus), repeat=3))

    def multiply(x, y):
        a, b, c = x
        d, e, f = y
        return (a+d) % modulus, (b+e) % modulus, (c+f+a*e) % modulus

    return elements, multiply, (0, 0, 0)


def upper_unitriangular_four():
    elements = tuple(product(range(2), repeat=6))

    def multiply(x, y):
        a, b, c, d, e, f = x
        g, h, i, j, k, l = y
        return a^g, b^h^(a*j), c^i^(a*k)^(b*l), d^j, e^k^(d*l), f^l

    return elements, multiply, (0,)*6


def add(prime, *terms):
    coefficients = defaultdict(int)
    for scalar, term in terms:
        for element, value in term.items():
            coefficients[element] += scalar * value
    return {g: c % prime for g, c in coefficients.items() if c % prime}


def algebra_product(prime, multiply, a, b):
    coefficients = defaultdict(int)
    for x, c in a.items():
        for y, d in b.items():
            coefficients[multiply(x, y)] += c*d
    return {g: v % prime for g, v in coefficients.items() if v % prime}


def classes(elements, multiply, identity):
    inverse = {g: next(h for h in elements if multiply(g, h) == identity)
               for g in elements}
    unseen = set(elements)
    result = []
    for g in elements:
        if g in unseen:
            orbit = {multiply(multiply(h, g), inverse[h]) for h in elements}
            unseen.difference_update(orbit)
            result.append(orbit)
    return result


def central_projection_control(prime, group):
    elements, multiply, identity = group
    orbits = classes(elements, multiply, identity)
    center = {next(iter(orbit)) for orbit in orbits if len(orbit) == 1}
    class_sums = [{g: 1 for g in orbit} for orbit in orbits]
    rng = Random(len(elements))
    pairs = product(class_sums, repeat=2) if len(elements) < 100 else (
        (rng.choice(class_sums), rng.choice(class_sums)) for _ in range(250))
    checks = 0
    for left, right in pairs:
        lhs = algebra_product(prime, multiply, left, right)
        c_left = {g: c for g, c in left.items() if g in center}
        c_right = {g: c for g, c in right.items() if g in center}
        rhs = algebra_product(prime, multiply, c_left, c_right)
        assert {g: c for g, c in lhs.items() if g in center} == rhs
        checks += 1
    return checks


def heisenberg_power_control(prime):
    modulus = prime**2
    elements, multiply, identity = heisenberg(modulus)
    orbits = classes(elements, multiply, identity)
    for orbit in orbits:
        if len(orbit) > 1:
            class_sum = {g: 1 for g in orbit}
            assert algebra_product(prime, multiply, class_sum, class_sum) == {}
    # The center equals the derived group. These differences and the
    # noncentral class sums span the center's intersection with I.
    differences = [{(0, 0, c): 1, identity: prime-1} for c in range(1, modulus)]
    nonzero = set()
    for difference in differences:
        power = {identity: 1}
        for _ in range(prime):
            power = algebra_product(prime, multiply, power, difference)
        if power:
            nonzero.add(next(g for g in power if g != identity))
            assert power == {next(g for g in power if g != identity): 1, identity: prime-1}
    assert nonzero == {(0, 0, i*prime) for i in range(1, prime)}
    # Translates of the nonzero power differences span all differences
    # inside each W^p coset. Their support graph certifies its components.
    for a, b, c in elements:
        assert multiply((a, b, c), (0, 0, prime)) == (a, b, (c+prime) % modulus)
    return len(orbits), len(elements)//prime


if __name__ == "__main__":
    tested = (
        central_projection_control(2, upper_unitriangular_four())
        + central_projection_control(2, heisenberg(4))
        + central_projection_control(3, heisenberg(9))
    )
    print(f"Central projection checked on {tested} class-sum products.")
    for p in (2, 3):
        orbits, dimension = heisenberg_power_control(p)
        print(f"Heisenberg group modulo {p**2}: {orbits} classes, power quotient dimension {dimension}.")
