"""Exact endpoint certificate. Run under Python 3.10+ without -O."""
from collections import Counter
from fractions import Fraction
from itertools import product
from pathlib import Path
from subprocess import check_output
import sys


def controls(k):
    """Degree-two Bernstein controls for a rounded total in [k,k+1], scaled by 4."""
    left = {k: 4}
    middle = {k: 2, k+1: 2}
    right = {k+1: 4}
    yield left, middle, right
    yield left, middle, {k: 1, k+1: 2, k+2: 1}
    if k > 0:
        yield {k-1: 1, k: 2, k+1: 1}, middle, right


def triangles(n):
    # Vertices in the order (a,b,c), a=b+c-n, b,c both in [0,n].
    for b in range(n):
        for c in range(n):
            a = b+c-n
            u, v = (a+1,b+1,c), (a+1,b,c+1)
            if a >= 0:
                yield (a,b,c), u, v
            if a >= -1:
                yield (a+2,b+1,c+1), u, v


def polar(shape):
    groups = {}
    for seq in product(range(3),repeat=6):
        mult = tuple(seq.count(i) for i in range(3))
        label = tuple(shape[seq[2*i]][i]+shape[seq[2*i+1]][i] for i in range(3))
        groups.setdefault(mult, Counter())[label] += 1
    assert len(groups)==28
    return groups


def certify(values, n):
    groups = {}
    high = Fraction(-1)
    balanced = Fraction(-1)
    count = 0

    for tri in triangles(n):
        k = tuple(map(min,zip(*tri)))
        shape = tuple(tuple(x-y for x,y in zip(vertex,k)) for vertex in tri)
        if shape not in groups:
            groups[shape] = polar(shape)
        for methods in product(*(controls(i) for i in k)):
            cost = {}
            for abc in product(range(3),repeat=3):
                rows = [e[i].items() for e,i in zip(methods,abc)]
                cost[abc] = sum(x*y*z*values[i,j,l] for (i,x),(j,y),(l,z) in product(*rows))
            for mult, group in groups[shape].items():
                num = sum(m*cost[idx] for idx,m in group.items())
                den = sum(group.values())*64*32*n**3
                if num*high.denominator > den*high.numerator:
                    high = Fraction(num,den)
                    at = tri,mult
                if min(k)*6>=5*n and num*balanced.denominator > den*balanced.numerator:
                    balanced=Fraction(num,den)
                count += 1
    print("N",n,"comparisons",count,"peak",high,"triangle and multiplicities",at)
    if n == 48:
        print("Near-balanced maximum",balanced)
        assert count == 1717548
        assert high == Fraction(445451,10616832)
        assert balanced == -Fraction(60779,56623104) < -Fraction(1,1000)
    return high


def check(path,n):
    raw = check_output([str(Path(path).resolve()),str(n+1)]).split()
    values = {key:int(x)+16*sum(key) for key,x in
              zip(product(range(n+2),repeat=3),raw,strict=True)}
    assert all(values[tuple(sorted(k))]==v for k,v in values.items())
    certify(values,n)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    check(sys.argv[1],48)
    x = Fraction(855777,10**6)
    k = Fraction(445451,10616832)
    L = (x**3-(3*x-1)**3/12-k*(1-x)**3)/(3*x)
    assert L*Fraction(2897696,10**6)**2 > 1
    assert -5*x/6+Fraction(3,4)-1/(36*x*x)+k*(1/x**2-3+2*x)/3 >= 0
    # One rational point in the separated construction does not bound
    # the maximum from above. Enclose it by the concave tangent instead.
    y = Fraction(854330421570358,10**15)
    value = (y**3-(3*y-1)**3/12)/(3*y)
    slope = -5*y/6+Fraction(3,4)-1/(36*y*y)
    assert (value+abs(slope))*Fraction(2897090124173,10**12)**2 < 1
    assert Fraction(2897696,10**6)/Fraction(2897090124173,10**12)-1 < Fraction(21,100000)
    print("Rational bounds passed")
