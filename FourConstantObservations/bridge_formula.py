"""Packed bridge masks for two and three dimensions. Python 3.10+."""
from itertools import product


def geom(x, n):
    return (x**n-1)//(x-1)


def flags(d, m, P, X):
    # Evaluate P records, packed in X with stride C.
    h = m+1
    Q = 2**(m+2)
    B = 8*Q
    A = B**(h*h)
    C = 2*A**(2*d)
    R = geom(C, P)
    U = geom(B, h*h)*R
    diagonal = geom(B**(h+1), h)*R
    top = geom(B, h)*R
    bottom = top*B**(h*m)
    left = geom(B**h, h)*R
    right = left*B**m
    mask = (Q-1)*U
    fail = 0
    rows, cols = [], []
    for i in range(2*d):
        x = (X//A**i) & ((A-1)*R)
        fail |= x & ((B-Q)*U)
        (rows if i<d else cols).append(x & mask)

    def ge(x,y):
        return ((2*Q*U+x-y) & (2*Q*U))//(2*Q)

    def eq(x,y):
        return ge(x,y) & ge(y,x)

    same = U
    one = 0
    for i in range(d):
        x,y = rows[i],cols[i]
        fail |= (U-eq(x,(x*B)&mask)) & (U-left)
        fail |= (U-eq(y,(y*B**h)&mask)) & (U-top)
        fail |= (U-eq(x,m*U)) & top
        a = eq(x,y)
        b = eq(x+U,y) | eq(y+U,x)
        one = (one & a) | (same & b)
        same &= a
    fail |= same ^ diagonal
    fail |= (U-one) & ((diagonal-B**(m*(h+1))*R)*B)
    fail |= (U-ge(rows[0],(m+1)*U)) & (U-top)
    fail |= (U-ge(cols[0],rows[0])) & right
    return R-(((fail+(C//2-1)*R) & ((C//2)*R))//(C//2))


def sample(d,m):
    h = m+1
    B = 8*2**(m+2)
    C = 2*B**(h*h*2*d)
    total = 0
    for word in product(range(2*d), repeat=m):
        p = [[m]*d]
        for i in word:
            q = p[-1].copy()
            q[i//2] += (-1)**(i%2)
            p.append(q)
        digits = [p[t][i] for side in (0,1) for i in range(d)
                  for r in range(h) for c in range(h) for t in [(r,c)[side]]]
        x = sum(v*B**i for i,v in enumerate(digits))
        expected = len(set(map(tuple,p)))==h and all(m<q[0]<=p[-1][0] for q in p[1:])
        # Valid candidate, first-digit mutation, guard mutation, candidate again.
        packed = x + C*(x^1) + C**2*(x+B//8) + C**3*x
        assert flags(d,m,4,packed)==(1+C**3)*expected
        total += expected
    print("Dimension",d,"length",m,"bridges",total)
    return total


if __name__=="__main__":
    for d in (2,3):
        for m in range(1,5):
            sample(d,m)
