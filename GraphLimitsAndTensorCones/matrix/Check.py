"""Exact checks for the moment reductions and the even tensor restrictions."""
from fractions import Fraction as F
from itertools import product, combinations_with_replacement
from math import prod, factorial

def choose(t,k):
    return F(prod(t-i for i in range(k)),factorial(k))

def mul(x,y):
    return [sum(x[j]*y[i-j] for j in range(i+1)) for i in range(6)]

def power(x,t):
    assert x[0]==1
    s=[1]+[0]*5
    out=[F(0)]*6
    for k in range(6):
        out=[v+choose(t,k)*w for v,w in zip(out,s)]
        s=mul(s,[0]+x[1:])
    return out

trials=0
for p in map(F,['401/100','9/2','5','11/2','6','19/3','7','10','127/2']):
    a=1/(p-1)
    q=1+a
    h=(2*p-3)/(p-3)
    e=p/(p-3)
    u=(p-1)*choose(q,5)/(choose(p,5)*a**5)
    v=(p-1)*(p-2)*choose(q,2)*choose(q,3)/(choose(p,5)*a**5)
    for x,y in product(range(-3,4),repeat=2):
        z=(x,y,-x-y)
        m=[F(sum(t**j for t in z),3) for j in range(6)]
        series=power([choose(q,i)*m[i] for i in range(6)],p-1)
        moments=[1,0,m[2],-m[3],h*m[4]+3*e*m[2]**2,u*m[5]+v*m[2]*m[3]]
        assert series==[choose(p,i)*a**i*moments[i] for i in range(6)]
        for j in range(2,6):
            raw=F(sum((r+s)**j for r,s in product(z,repeat=2)),9)
            assert raw==2*m[j]+{2:0,3:0,4:6*m[2]**2,5:20*m[2]*m[3]}[j]
        trials+=1
print('Taylor expansion and mixed moments:',trials)

law={-2:1,-1:2,0:6,1:2,2:1}
for x,y in product(range(-3,4),repeat=2):
    for j in range(1,6):
        val=F(sum(law[r]*law[s]*(r*x+s*y)**j for r,s in product(law,repeat=2)),144)
        assert val=={2:x*x+y*y,4:3*(x*x+y*y)**2}.get(j,0)
print('Isotropic moments: 245')

for p in map(F,['9/2','5','6','21/4']):
    c,b=p.numerator,p.denominator
    for u,v in product(range(1,11),repeat=2):
        t=u*v**(c-1)
        value=0
        j=0
        while t:
            t,digit=divmod(t,2**c)
            value+=digit*F(2**j,v)**c
            j+=1
        assert value==F(u,v)
print('Rational multiplier expansions: 400')

tested=0
for d in (2,3,4):
    signs=list(product((-1,1),repeat=2*d))
    allowed=[s for s in signs if prod(s)==-1]
    for mask in product((0,1),repeat=2*d):
        if sum(mask)%2:
            continue
        val=F(sum(prod(x for x,y in zip(s,mask) if y) for s in allowed),len(allowed))
        assert val=={0:1,2*d:-1}.get(sum(mask),0)
        tested+=1
print('Normalized parity tests:',tested)

for m in [4,6]:
    for indices in combinations_with_replacement(range(3),m):
        x=[1,-2,3]
        total=sum(prod(s)*sum(t*x[i] for i,t in zip(indices,s))**m
                  for s in product((-1,1),repeat=m))
        assert total==2**m*factorial(m)*prod(x[i] for i in indices)
print('Even power polarization: 43')
