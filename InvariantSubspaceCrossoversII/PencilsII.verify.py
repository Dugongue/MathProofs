from itertools import product
from math import gcd, prod


def mul(x, y, modulus):
    a, b, c, d = x
    e, f, g, h = y
    return tuple(value % modulus for value in (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h))


def intertwiners(a, b, modulus):
    invertible_determinants = set()
    for x in product(range(modulus), repeat=4):
        det = (x[0]*x[3]-x[1]*x[2]) % modulus
        if gcd(det, modulus) == 1 and mul(x, a, modulus) == mul(b, x, modulus):
            invertible_determinants.add(det)
    return invertible_determinants


def test_mixed_characteristic():
    jordan = (0, 0, 1, 0)
    perturbed = (4, 0, 3, 0)
    assert intertwiners(jordan, perturbed, 2) == {1}
    assert intertwiners(jordan, perturbed, 4) == {3}
    assert not intertwiners(jordan, perturbed, 8)
    assert (3 * 3) % 4 == 1

    for prime, exponent in [(2, 1), (2, 2), (3, 1)]:
        scaled = tuple(prime**exponent * a for a in jordan)
        assert intertwiners(scaled, (0, 0, 0, 0), prime**exponent)
        assert not intertwiners(scaled, (0, 0, 0, 0), prime**(exponent+1))


def test_ramification(digits, n, u, powers=None):
    radix = tuple(prod(digits[:i]) for i in range(len(digits)))
    weights = tuple(sum(a*(k//b) for a, b in zip(u, radix[1:])) for k in range(n))
    selected = radix if powers is None else powers
    B, M, W = sum(selected), sum(weights), sum(weights[b] for b in selected)
    q = n*(n-1)//2
    d1, d2 = B//gcd(B, W), n*B//gcd(n*B, B*M-q*W)
    h = d1*d2//gcd(d1, d2)

    def possible(power):
        if (power*W) % B:
            return False
        t = -(power*W)//B
        return (-power*M-q*t) % n == 0

    assert not any(possible(power) for power in range(1, h))
    assert possible(h)
    t = -(h*W)//B
    b_scalar = (-h*M-q*t)//n
    diag_exponent = [h*w+b_scalar+j*t for j, w in enumerate(weights)]
    assert not sum(diag_exponent)
    slice_exp = [-h*weights[a]-a*t for a in selected]
    assert not sum(slice_exp)

    for a, slice_weight in zip(selected, slice_exp):
        for k in range(n-a):
            actual = slice_weight + diag_exponent[k+a] - diag_exponent[k]
            carry = sum(u_i*((k+a)//r-k//r-a//r) for u_i, r in zip(u, radix[1:]))
            assert actual == h*carry
    return h


if __name__ == '__main__':
    test_mixed_characteristic()
    for n in range(5, 50, 2):
        b = (n+1)//2
        assert test_ramification((b, 2), n, (1,)) == n*(b+1)//gcd(n, 3)
    for n in range(3, 20):
        assert test_ramification((n-1, 2), n, (1,)) == n*(1 if n % 2 else 2)
    for n in range(7, 50, 2):
        a = (n-1)//2
        selected = tuple(j for j in range(1, n) if j != a-1)
        actual = test_ramification((a+1, 2), n, (1,), selected)
        assert actual == n*(2*a*a+1)//gcd(n, 3)
    multifactor = [
        test_ramification((2, 3, 2), 11, (1, 1)),
        test_ramification((3, 2, 2), 9, (2, 3)),
        test_ramification((2, 2, 3), 7, (1, 4)),
    ]
    print('Passed mixed-characteristic intertwiner enumeration and 65 exact ramification controls.')
    print('Multifactor least ramification:', multifactor)
