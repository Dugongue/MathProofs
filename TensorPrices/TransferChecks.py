"""Finite checks for the period chart, local square classes and the lift argument."""
from itertools import product
from BinaryCatalysts import Field


def period_chart():
    # Parametrize block i by a,b,c and (D+bc)/a.
    # At D=a=b=c=1, the last row has derivatives (1,-2,1,1).
    rows = []
    basis = [[int(i==j) for i in range(10)] for j in range(10)]
    for j in (1,4,7):
        rows.extend(basis[j:j+3])
        rows.append([int(i==0)-2*int(i==j)+int(j<i<=j+2) for i in range(10)])

    def rank(vectors):
        pivots = {}
        for row in vectors:
            v = list(row)
            for j,x in enumerate(v):
                if x==0:
                    continue
                if j not in pivots:
                    pivots[j]=v
                    break
                w = pivots[j]
                v[:] = [w[j]*a-x*b for a,b in zip(v,w)]
        return len(pivots)

    for mask in range(1<<12):
        full = sum((mask >> j)&15==15 for j in (0,4,8))
        selected = [v for i,v in enumerate(rows) if mask & (1<<i)]
        assert rank(selected)==len(selected)-max(0,full-1)
    print("4096 equal-determinant chart selections passed")


def local_example():
    for p in range(2,1000):
        if any(p%i==0 for i in range(2,int(p**0.5)+1)):
            continue
        modulus = 8 if p==2 else p
        squares = {x*x % modulus for x in range(modulus) if x%p}
        assert any(x%modulus in squares for x in (13,17,221))
    print("Local square tests below 1000 passed")


def frobenius_blocks():
    # Verify the algebra isomorphism E tensor E -> product of d copies of E.
    # In component i send a tensor b to a times the 2^i-th power of b.
    for d in range(1,7):
        f=Field(d)
        def encode(a,b):
            v = 0
            for j in range(d):
                v |= f.mul(a,b) << (j*d)
                b = f.mul(b,b)
            return v
        pivots = {}
        basis = list(product((1<<i for i in range(d)), repeat=2))
        for a,b in basis:
            x = encode(a,b)
            while x and x.bit_length() in pivots:
                x ^= pivots[x.bit_length()]
            assert x
            pivots[x.bit_length()] = x
        assert len(pivots)==d*d
        for (a,b),(c,e) in product(basis,repeat=2):
            x,y = encode(a,b),encode(c,e)
            z = sum(f.mul((x>>(d*j))%(1<<d),(y>>(d*j))%(1<<d))<<(d*j)
                    for j in range(d))
            assert z==encode(f.mul(a,c),f.mul(b,e))
    print("Finite field splitting maps in degrees 1 through 6 passed")


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    period_chart()
    local_example()
    frobenius_blocks()
