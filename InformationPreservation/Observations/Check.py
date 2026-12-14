"""Small-ring checks for Observations.md. Enable Python assertions."""
from collections import Counter
from itertools import product
from math import gcd


def square_zero():
    # R_d = F_2 + a d-dimensional square-zero ideal.
    # Maps out of R_a are specified by a images in the target radical.
    def hom(a, b):
        return sum(1 for _ in product(range(1 << b), repeat=a))

    mat = [[hom(a, b) for b in range(3)] for a in range(3)]
    print("Hom matrix", mat)
    assert mat == [[1, 1, 1], [1, 2, 4], [1, 4, 16]]
    # Elementary row elimination gives diagonal 1, 1, 6.
    assert [mat[2][b] - 3*mat[1][b] + 2*mat[0][b]
            for b in range(3)] == [0, 0, 6]
    assert sum(1 for x, y in product(range(4), repeat=2)
               if x and y and x != y) == 6
    # Fibre product of R_1 along the residue map with itself is R_2.
    for exponents in [(2, 0, 0), (1, 1, 1)]:
        sizes = [hom(a, 1) for a in exponents]
        assert sum(sizes) == 6
        assert sum(s*s for s in sizes) == sum(hom(a, 2) for a in exponents)
        print("Sizes over the three residue points", sizes, "pullback", sum(s*s for s in sizes))


def suspension(n, h):
    # x^2 - 1 = sum_j t_j^h z_j over Z/n for c=3.
    actual, formula = 0, 0
    triples = list(product(range(n), repeat=3))
    for t in triples:
        a, b, c = (pow(v, h, n) for v in t)
        values = Counter((a*x+b*y+c*z) % n for x, y, z in triples)
        actual += sum(values[(x*x-1) % n] for x in range(n))
        index = gcd(n, a, b, c)
        size = n // index
        roots = sum((x*x-1) % index == 0 for x in range(index))
        formula += size * (n**3 // size) * roots
    assert actual == formula
    print("Modulus", n, "power", h, "points", actual)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    square_zero()
    for modulus, exponent in [(2, 1), (4, 1), (6, 2), (8, 2), (8, 3)]:
        suspension(modulus, exponent)
