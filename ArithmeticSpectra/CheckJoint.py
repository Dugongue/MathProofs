"""Check the linking-sign calculation and the elementary open cover."""
from pathlib import Path
from math import gcd, isqrt
import runpy

powers = runpy.run_path(str(Path(__file__).parent / "Spectral" / "Check.py"))["primitive_powers"]


def sign(x, p):
    return 1 if pow(x, (p-1)//2, p) == 1 else -1


def extension_counts(p, n, labels):
    order = p**n
    table = powers(p, n)
    roots = [0]*order
    roots[0] = 1
    for j in range(order-1):
        roots[table[(2*j) % (order-1)]] += 1
    seventh = [0] + [table[(7*j) % (order-1)] for j in range(order-1)]
    for a in labels:
        u = pow(a, 7, p)
        count = sum(roots[x-x % p+(x+u) % p] for x in seventh)
        if n < 3:
            assert count == order
        else:
            assert (count-1-sign(a, p)) % 7 == 0
        yield count


def graph_test(parity):
    vertices = [p for p in range(5, 60000) if p % 4 == parity and p % 7 in (2, 4)
                and all(p % i for i in range(2, isqrt(p)+1))]
    initial = vertices[:5]
    words = set()
    for a in vertices[5:]:
        for p in initial:
            assert sign(a, p)*sign(p, a) == (1 if parity == 1 else -1)
        words.add(tuple(sign(a, p) for p in initial))
        if len(words) == 32:
            break
    assert len(words) == 32
    print("Prime class", parity, "initial vertices", initial, "sign patterns", len(words), "last prime needed", a)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for t in range(-1000, 1001):
        c = 6*t
        assert gcd(1-c, 1+c) == 1
        for x in (1, -1):
            y = -x
            assert x+2*y+c == -(x-c)
    # Order three modulo seven in both reciprocity classes.
    for p in (11, 23, 37):
        for n in (1, 2, 3):
            cnt = list(extension_counts(p, n, range(1, p)))
            assert len(set(cnt)) == (2 if n == 3 else 1)
            assert all(p**n-v == sign(a, p)**n * (p**n-cnt[0])
                       for a, v in enumerate(cnt, start=1))
        print("p =", p, "degree-three affine counts", sorted(set(cnt)))
    graph_test(1)
    graph_test(3)
    print("Cover and linking checks passed.")
