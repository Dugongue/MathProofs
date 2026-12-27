"""Small finite checks for the analytic integral construction. Python 3.10+."""
from math import atan, cos, gcd, pi, sin, sqrt


def geometric(b, m):
    return (b**m-1)//(b-1)


def histories():
    # Two letters, two cells, three rows. Outside letter zero.
    W, T = 2, 2
    H = W*(T+1)
    D = 2*H
    P, Z = 2**D, 2**(D+1)
    b = 2*Z
    R = geometric(b, P)
    X = ((P-1)*b**(P+1)-P*b**P+b)//(b-1)**2
    assert X == sum(i << ((D+2)*i) for i in range(P))
    mask = ((1<<H)-1)*R
    planes = [(X >> (j*H)) & mask for j in range(2)]
    col = geometric(1<<W, T+1)*R
    keep = mask ^ (3*R)
    triples = []
    for code in range(8):
        a, m, c = (planes[(code>>k)&1] for k in (2,1,0))
        left = ((a & col) << (W+1)) & keep
        right = ((c & (col<<1)) << (W-1)) & keep
        if not code & 4:
            left |= col & keep
        if not code & 1:
            right |= (col<<1) & keep
        triples.append(left & (m<<W) & right)
    for rule in range(256):
        nxt = [0,0]
        for i, triple in enumerate(triples):
            nxt[(rule>>i)&1] |= triple
        for seed in range(4):
            e = (planes[0] ^ (nxt[0] | (3-seed)*R)) | (planes[1] ^ (nxt[1] | seed*R))
            V = R-(((e+(Z-1)*R) & (Z*R))//Z)
            assert V.bit_count()==1
            result = ((planes[1] >> (T*W)) & (3*V)) % (b-1)
            x = seed
            for _ in range(T):
                a,c = x&1, x>>1
                x = ((rule>>(2*a+c))&1) + 2*((rule>>(4*a+2*c))&1)
            assert result == x
    print("1,024 deterministic packed-history cases")


def bits():
    for a in range(1,15):
        for b in range(1,15):
            u = 2**(a*b+1)
            assert ((geometric(u**b,a)*geometric(u**a,b))//u**((a-1)*b))%u == gcd(a,b)
    for m in range(100):
        b = 1<<(2*m+1)
        c = ((1+b)**(2*m)//b**m)%b
        assert gcd(1<<(2*m), c) == 1<<m.bit_count()
    print("196 gcd and 100 bit-count cases")


def rounding():
    eps = 1e-9
    def R(x):
        return (x+sqrt(x*x+eps*eps))/2+eps
    def L(x):
        return x-.5+atan(sin(2*pi*x)/(1+eps-cos(2*pi*x)))/pi
    for u in range(256):
        for v in range(1,65):
            assert abs(L((u+.5)/R(v))-u//v)<4*v*eps+1e-12
    print("16,384 smoothed quotient cases")


if __name__ == "__main__":
    histories()
    bits()
    rounding()
