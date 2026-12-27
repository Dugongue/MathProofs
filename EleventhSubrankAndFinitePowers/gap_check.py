"""Rational logarithm intervals and marginal checks. Run without -O."""
from fractions import Fraction as R
def log_interval(x):
    # ln x = 2 atanh((x-1)/(x+1)), with geometric tail bound
    x=R(x)
    t=(x-1)/(x+1)
    assert abs(t)<1
    a=2*sum(t**(2*j+1)/(2*j+1) for j in range(64))
    e=2*abs(t)**129/(129*(1-t*t))
    return a-e,a+e

def entropy(v):
    assert sum(v)==1 and min(v)>0
    parts=[(-x*b,-x*a) for x in v for a,b in [log_interval(x)]]
    return tuple(map(sum,zip(*parts)))

for j,z in enumerate([R('0.72138530'),R('0.72138532')]):
    s=1+z+z*z
    p=(1-z*z)/s
    x=z*z/s
    c=z/s
    assert 0<p<R(1,3) and 2*max(x,c)<1-p
    f=entropy([x+p,x,c])
    g=entropy([p,(1-p)/2,(1-p)/2])
    assert (f[1]<g[0] if j==0 else f[0]>g[1])
    assert log_interval(R('2.89789'))[1]<g[0]<g[1]<log_interval(R('2.89790'))[0]
assert 4*(R('2.89')-1)**3>27
for words,m in [('002 011 101 120 210',[6,3,3,5,5]),
                ('000 011 122 220 321',[28,28,22,11,11]),
                ('000 011 022 101 112 220',[10,14,10,19,19,28])]:
    for axis in zip(*words.split()):
        counts=[sum(c for a,c in zip(axis,m) if a==i) for i in sorted(set(axis))]
        n=sum(m)
        prod=1
        for c in counts: prod*=c**c
        assert (10*n)**n>29**n*prod
print('Crossing, gap and nine marginal inequalities verified.')
