"""Exact arithmetic for the piecewise linear bounds in PlaneCurves.md."""
from fractions import Fraction as F


def N(d):
    return (d+1)*(d+2)//2


def length(d, r):
    k = next(i for i in range(2, d+2) if i == d+1 or 1+i*(i-1)//2 >= r)
    return 2*d+2-k


def maximum(d, K):
    worst = -100
    for r in range(2, N(d)-d+2):
        for j in range(1, d+1):
            # Take the largest allowed prefix, weakening the upper bound.
            t = min(r-1, N(d-j))
            slope = F(3*j-2, j*N(j))
            slopes = {F(0), slope}
            lengths = [length(d,i) for i in range(t+1, r+1)]
            slopes.update(F(1,e) for e in lengths)
            cap = min(K, length(d,r), d+j)
            corners = {F(0), F(cap)}
            for c in slopes:
                if c:
                    corners.add(1/c)
                if d*c < 1:
                    corners.add(j/(1-d*c))
            for b in corners:
                if b>cap:
                    continue
                for x in {F(1),(b-j)/d}|{b*c for c in slopes}:
                    if not 0<=x<=1 or b>d*x+j:
                        continue
                    value = min(3*b, N(j)*x+2*b/j) - N(d)+r-t*x-sum(max(x,b/e) for e in lengths)
                    worst = max(worst,value)
    return worst


def basic(d,b):
    return 3*b-d+1-max(0,F(b,d)-1)-2*F(b,2*d)-sum((d-j+1)*max(0,min(F(b,2*d),F(b-j,d))) for j in range(1,d))


if __name__=="__main__":
    for d,K in [(4,F(7,2)),(5,F(6)),(6,F(901,100)),(7,F(10)),(8,F(13))]:
        worst = maximum(d,K)
        print(d,K,worst)
        assert worst < 0 and 3*K < N(d)
    assert max(basic(9,b) for b in range(19)) == -F(1,2)
