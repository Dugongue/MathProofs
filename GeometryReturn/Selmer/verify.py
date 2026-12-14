"""Small exact certificates. Uses only Python's standard library."""
from math import isqrt,gcd
# a,b,c,s, ramification prime, cyclic coordinate shift
rows=[
 (711,172,785,7252200,79,0),
 (657,124,815,3626640,73,0),
 (24309,79408,83315,81110926281600,37,0),
 (4329,3988,2495,19880219880,997,1),
 (50121,72412,88115,218647919951100,421,1),
 (296739,112468,397565,610627112449200,307,2),
 (334557,315664,541355,28089043128001440,109,1)]
old=1
for a,b,c,s,p,i in rows:
    assert gcd(a,b,c)==1 and min(a,b,c,s)>0
    assert a%3==b%4==c%5==0
    X,Y,Z=a**3//3,b**3//4,c**3//5
    assert s*s==3*(4*X*Y-(X+Y-Z)**2)
    assert p>5 and all(p%d for d in range(2,isqrt(p)+1))
    assert old%p
    old*=180*c*s
    A,B,C=(a,b,c,a,b)[i:i+3]
    u,v,w=(3,4,5,3,4)[i:i+3]
    j,k,l,m=(u*C**3-w*A**3,-3*w*A*A*B,-3*w*A*B*B,v*C**3-w*B**3)
    assert j%p and k%p==l%p==m%p==0 and m%(p*p)
    assert k*k*l*l-4*j*l**3-4*k**3*m-27*j*j*m*m+18*j*k*l*m==(180*C**3*s)**2
print('Verified seven cyclic cuts and triangular ramification.')
