"""Exact polynomial and word-count diagnostics."""
from fractions import Fraction as F
from math import comb
def add(*xs):
    out = [0]*max(map(len,xs))
    for x in xs:
        for k,c in enumerate(x):
            out[k] += c
    while len(out)>1 and out[-1]==0:
        out.pop()
    return out
def mul(*xs):
    out = [1]
    for x in xs:
        new = [0]*(len(x)+len(out)-1)
        for i,a in enumerate(x):
            for j,b in enumerate(out):
                new[i+j] += a*b
        out = new
    return add(out)
def scale(a,x):
    return mul([a],x)
def sub(x,y):
    return add(x,scale(-1,y))
def f(x):
    return sub(mul(x,x,x),x)
def der(x):
    return [(k+1)*c for k,c in enumerate(x[1:])]

# For T+[2](P-T), the x coordinate is -4 f(t)/(1+t^2)^2.
# Compute W = X'/2 by the quotient rule and verify the twist identity.
one = [1]
t = [0,1]
a = scale(-4,f(t))
d = [1,0,2,0,1]
b = scale(F(1,2),sub(mul(der(a),d),mul(a,der(d))))
assert b[0] == 2 and d[0] == 1 and a[0] == 0
assert mul(f(t),b,b)==mul(d,a,sub(mul(a,a),mul(d,d)))
for order in range(1,34):
    x = [0]
    for _ in range(order+1):
        x = sub(mul(x,x,x),scale(F(1,4),f(t)))[:order+2]
    assert x[1] == F(1,4)
    assert not any(sub(f(x),scale(F(1,4),f(t)))[:order+2])
print("Doubling identity and 33 half-integer jets passed.")


def counts(poly,n):
    assert n>=len(poly)-1
    return [sum(poly[j]*comb(n-j,k-j) for j in range(min(k+1,len(poly))))
            for k in range(n+1)]

def test(q,integer):
    assert add(*q)==one
    for n in [24,64,128,256,512]:
        rows=[counts(z,n) for z in q]
        if min(map(min,rows))<0:
            continue
        assert [sum(col) for col in zip(*rows)]==[comb(n,k) for k in range(n+1)]
        if integer:
            assert all(x==int(x) for row in rows for x in row)
        for p in (F(1,5),F(1,2),F(4,7)):
            for z,row in zip(q,rows):
                assert sum(x*p**k*(1-p)**(n-k) for k,x in enumerate(row)) == sum(
                    x*p**k for k,x in enumerate(z))
        return n
    raise AssertionError("No certificate within test depth")

p = [0,1]
u = [F(-1,2),1]
q = [[F(1,64)],add([F(1,64)],mul(u,u)),add([F(1,8)],scale(F(-1,8),u)),[F(1,8)]]
q.append(sub(one,add(*q)))
print("Rational sampler depth before label choice",test(q,False))

# Tree version for a common denominator d=1, testing the complete guard.
w = mul(p,sub(one,p))
wp = mul(w,p)
wpp = mul(wp,p)
for h in (3,):
    baseline = mul(*([w]*h))
    r = mul(baseline,w,w)
    guard = add(w,scale(-4,wp),scale(4,wpp))
    assert guard == mul(w,[1,-4,4])
    q = [w,wp,wpp,r,add(r,guard)]
    for v in [r,[0],scale(2,r),mul(r,[1,-2])]:
        q.extend([add(baseline,v),baseline])
    q.append(sub(one,add(*q)))
    print("Integer tree depth for h =",h,test(q,True))
