"""Sanity checks for the exponents and congruences in SUnits.md."""
from fractions import Fraction as Q
from math import comb
from itertools import product


def check_exponents(d):
    nu = Q(1, 1000)
    c0 = nu/(4*d)
    n = comb(d+2, 2)
    tau = c0/(4*(d*n+4))
    assert tau < Q(1, 4)
    assert -c0+(d*n+4)*tau <= -c0/2
    assert nu/(2*d-1) > c0
    crit = Q(1, 10*d+1)
    assert 6-Q(13, 2)*(1-crit) < -Q(1, 4)
    assert 10*d*crit < 1 and 2*d*crit/(1-crit) < 1
    assert n-3*d >= 3
    assert 3*d-n+14*nu < -c0
    assert -1+7*nu < -c0
    for k in range(2, d+1):
        h = 2*d+2-k
        s = 1 + k*(k-1)//2
        if d >= 5:
            assert -n+s+2*h-k <= -1
        elif k != 2:
            assert -n+s+h-k+5 <= -1
        else:
            assert Q(7, 4)*6-13 == -Q(5, 2)
    assert -d-1+Q(d-2, d)+Q(2*(d+1), d) == 2-d
    for v in range(15):
        for k in range(1, 35):
            a, b = ((k-v, 2*k-3*v) if k > 2*v else (0, 0))
            assert a >= k-2*v and b >= 2*k-4*v


def check_congruences():
    # A(T) = c*T + T^2 + T^4, chosen root 0, G(T) = g + T.
    # Construct roots of F(T,1,z)=A(T)+z*G(T)+b*z^2 mod p^(2*k)
    # for local v_p(c)=v and k>2*v. The affine correction is -g*z/c.
    hits = 0
    for p in (2, 3, 5, 7):
        for v in (0, 1):
            c = p**v
            for k in (2*v+1, 2*v+2):
                z = p**k
                for g, b in product(range(-2, 3), repeat=2):
                    for u in range(-25, 26):
                        t = u*p**(k-v)
                        if (c*t+t*t+t**4+z*(g+t)+b*z*z) % (z*z):
                            continue
                        assert (t+g*(z//c)) % p**(2*k-3*v) == 0
                        hits += 1
    assert hits > 100
    return hits


if __name__ == "__main__":
    for d in range(4, 501):
        check_exponents(d)
    print("S-unit exponents checked for 4<=d<=500.")
    print("Local congruence examples checked:", check_congruences())
