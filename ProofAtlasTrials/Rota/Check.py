"""Exact rational audit of the obstruction in Sections 4 and 5."""
from fractions import Fraction as Q


def certificate():
    b, h, L, C = Q(5, 16), Q(21, 50), Q(29, 50), Q(4, 9)
    a = 1 - b / C
    assert a == Q(19, 64) and h + L == 1 and h > b
    assert a < 1 - 3 * b / 2 < L
    assert b > h * L
    u = w = bound = Q(0)
    for i in range(100):
        left = a + (L - a) * i / 100
        right = a + (L - a) * (i + 1) / 100
        z = min(b, 2 * (1 - right - b))
        v = 1 / (1 - right - b + z) - C / z
        assert v == (1 / (1 - right) - C / b if z == b
                     else 1 / (9 * (1 - right - b)))
        W = v / (b / left - h)
        assert v > u and W > w
        assert b * W == (h * W + v) * left
        bound += (1 - L / 2) * (v - u)**2 / (W - w)
        u, w = v, W
    eta = Q(1, 50000)
    assert w < 10
    assert C + Q(1343, 10000) + eta*b*w + b*eta/((h-b)*(h-b-eta)) < L
    assert bound < Q(1343, 10000) < L - C
    print("100 positive increments, both formulas and all dual identities verified.")
    print("Exact bound below 0.1343, total including list costs below 0.58.")


if __name__ == "__main__":
    certificate()
