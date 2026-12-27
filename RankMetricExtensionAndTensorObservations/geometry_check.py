"""Exact finite checks for the common-center star constructions."""
from itertools import product
from math import comb

for h in range(2, 31):
    q = 8*h
    D = 4*q**h
    m = [(4*a+(-1)**a) * q**(h-a) for a in range(h+1)]
    y = [sum((-1)**(a-b)*comb(h-b,a-b)*m[a] for a in range(b,h+1)) for b in range(h+1)]
    assert min(y)>0
    assert sum(comb(h,b)*y[b] for b in range(h+1))==D//4
    for s in range(1,h+1):
        profile = sum(comb(s,j)*comb(h-s,k)*y[j+k]*(q+1)**j
                      for j in range(s+1) for k in range(h-s+1))
        assert profile == D*s*2**(s-1)
        N = 257*D+11
        for t in (0,1,117,257):
            assert h*2**s+(N-D*t)*s*2**(s-1)+t*profile == h*2**s+N*s*2**(s-1)

for h in range(2,6):
    for k in range(1,8):
        words = product(range(h), repeat=k)
        assert max(min(w.count(j) for j in range(h)) for w in words)==k//h
print("Passed all integer profile checks for 2 through 30 leaves and word checks for 2 through 5 leaves.")
