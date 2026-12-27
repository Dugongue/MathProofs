"""Verify the fixed-order delay by expansion of exact word counts."""
from collections import Counter

def ranks(dimensions, length):
    counts = Counter({(1, 1):1})
    for _ in range(length):
        nxt = Counter()
        for (u,v), n in counts.items():
            for (p,q), k in dimensions.items():
                nxt[u*p,v*q] += n*k
        counts = nxt
        yield sum(min(u,v)*n for (u,v),n in counts.items())

for L in range(2,13):
    for b in range(2,10):
        N = b**L
        m = b**(L-1)
        A = N**(L-1)
        low = {(A,1):1, (1,1):m-1, (1,N-m+1):1}
        high = {(A,1):1, (1,b):m}
        for stars in (low, high):
            assert [sum(x**i*y**j*n for (x,y),n in stars.items())
                    for i,j in [(1,0),(0,1),(1,1)]]==[A+m,1+N,A+N]
        x,y = (list(ranks(stars,L+1)) for stars in (low,high))
        assert x[:-1]==y[:-1]==[(N+1)**k-N**k+m**k for k in range(1,L+1)]
        assert x[-1]<y[-1]
        assert y[-1]==(N+1)**(L+1)-N**(L+1)+m**(L+1)
print("Exact delay checked for L=2..12 at eight scales per length.")
