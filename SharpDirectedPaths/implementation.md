# Reference implementation for 16–17

Save the two blocks as paths.py and test.py in the same directory and run python test.py with assertions enabled. The list scans favor readability. The indexed representation in result 17 gives the stated complexity. These tests check the output path. They do not exhaust all branches of the search.

## paths.py

```python
"""Construct a directed path of length 2d. Adapted from J. Brukhman, arXiv:2612.09406v2.
Input is a nonempty list of outneighbor sets on 0,...,n-1, oriented and loopless.
"""
from collections import deque

def long_path(adj):
    G = [set(row) for row in adj]
    n = len(G)
    if not n or any(y < 0 or y >= n or x in G[y] for x in range(n) for y in G[x]):
        raise ValueError("expected a nonempty oriented graph")
    d = min(map(len,G))
    def reach(x):
        seen = {x}
        q = deque([x])
        while q:
            for y in G[q.popleft()] - seen:
                seen.add(y)
                q.append(y)
        return seen
    V = min((reach(x) for x in range(n)), key=len)
    def rotate(C,x):
        i = C.index(x)
        return C[i:]+C[:i]
    def opening(Cs,x):
        C = next(C for C in Cs if x in C)
        return rotate(C,x), [B for B in Cs if B != C]
    def endpoint(P,Cs,a,v=None,omit=False):
        starts = {P[0]}
        if v is not None:
            starts.add(P[P.index(v)+1])
        reps = {P[-1]:(P,Cs)}
        Q = set()
        q = deque([P[-1]])
        while q:
            h = q.popleft()
            L,Bs = reps[h]
            for y in G[h]-starts-Q:
                if y in L:
                    i = L.index(y)
                    if len(L)-i <= a:
                        continue
                    if v in L[i:]:
                        j = L.index(v)+1
                        T,Ds = L[j:]+L[i:j]+L[:i],Bs
                    else:
                        T,Ds = L[:i],Bs+[L[i:]]
                elif any(y in B for B in Bs):
                    C,Ds = opening(Bs,y)
                    T = L+C
                else:
                    continue
                assert T[-1] not in reps
                Q.add(y)
                reps[T[-1]] = T,Ds
                q.append(T[-1])
        if omit:
            for h in reps:
                if P[0] in G[h]:
                    return reps[h]
        B = Q if omit else Q|starts
        h = min(reps,key=lambda x:len(G[x]&B))
        size = len(P)+sum(map(len,Cs))
        assert 2*len(G[h]&set(sum(Cs,P))) <= size+a-2+len(B)-len(reps)
        return reps[h]
    P,Cs = [min(V)],[]
    while len(sum(Cs,P)) <= 2*d:
        X = set(sum(Cs,P))
        P,Cs = endpoint(P,Cs,2,omit=True)
        if P[0] in G[P[-1]]:
            x = next(x for x in X if G[x]-X)
            C,Cs = opening(Cs+[P],x)
            P = C[1:]+[x]
        P = P+[min(G[P[-1]]-X)]
    class Progress(Exception):
        pass
    def improve(L,Bs):
        raise Progress(L,Bs)
    def step(P,Cs):
        a = min(map(len,Cs))
        small = [C for C in Cs if len(C)==a]
        F = small[0]
        big = [C for C in Cs if len(C)>a]
        W = set(sum(big,P))
        b = 2*d-a
        def check(L,Bs):
            if len(sum(Bs,L)) > 2*d:
                improve(L,Bs)
            if sum(map(len,Bs)) > b:
                improve(F,Bs)
            outside = G[L[-1]]-W
            if outside:
                x = min(outside)
                if any(x in C for C in small):
                    C,rest = opening(small,x)
                    improve(L+C,Bs+rest)
                improve(L+[x],Bs+small)
        check(P,big)
        r = max(0,len(W)-b-1)
        T,Bs = endpoint(P[r:],big,a)
        P = P[:r]+T
        check(P,Bs)
        h = P[-1]
        J = P[next(i for i,x in enumerate(P) if x in G[h]):]
        if len(J)>a:
            improve(F,Bs+[J])
        U = set(sum(Bs,[]))
        if not U:
            q = deque([[x] for x in F])
            seen = set(F)
            while q:
                L = q.popleft()
                if L[-1] in J:
                    C = rotate(F,L[0])
                    improve(C[1:]+L[:-1]+rotate(J,L[-1]),[])
                for y in G[L[-1]]-seen:
                    q.append(L+[y])
                    seen.add(y)
            raise AssertionError
        D = F[:]
        while G[D[-1]]-W-set(D):
            D.append(min(G[D[-1]]-W-set(D)))
        t = D[-1]
        def join(L,Cs):
            for x in G[L[-1]]&set(P):
                improve(L+(rotate(J,x) if x in J else P[P.index(x):]),Cs)
        join(D,Bs)
        for i,x in enumerate(D):
            if x in G[t] and len(D)-i>a:
                improve(J,Bs+[D[i:]])
        A,Y = G[t]&U,G[h]&U
        pred = {x:C[i-1] for C in Bs for i,x in enumerate(C)}
        for y in Y:
            C,rest = opening(Bs,y)
            check(P+C,rest)
            for i,z in enumerate(P):
                if z in G[C[-1]] and len(P)-i+len(U)>b:
                    improve(F,rest+[P[i:]+C])
        def common(L,M,rest):
            check(P+M,rest)
            join(D+L,rest)
            raise AssertionError("low-degree common end")
        if A&Y:
            C,rest = opening(Bs,min(A&Y))
            L,rest = endpoint(C,rest,a)
            common(L,L,rest)
        for x in sorted(A)[:d-a+1]:
            C,rest = opening(Bs,x)
            eligible = {y for y in Y if x in G[pred[y]]}
            if not eligible:
                Y.remove(min(Y))
                continue
            for y in eligible:
                v = pred[y]
                if y in C:
                    L,R = C,rest
                else:
                    B,R = opening(rest,y)
                    L = B+C
                L,R = endpoint(L,R,a,v)
                j = L.index(v)+1
                K,H = L[:j],L[j:]
                if len(K)>a:
                    # The two common witnesses have different cycle collections.
                    if L[0]==x:
                        check(P+H,R+[K])
                        join(D+L,R)
                    else:
                        check(P+L,R)
                        join(D+H,R+[K])
                    raise AssertionError("low-degree common end")
                for i,z in enumerate(K):
                    if z in Y and y in G[pred[z]]:
                        common(L,K[i:]+K[:i]+H,R)
            Y.remove(max(eligible,key=C.index))
        raise AssertionError("entrance bound")
    while Cs:
        old = min(map(len,Cs))
        score = (old,len(P)+sum(len(C) for C in Cs if len(C)>old))
        try:
            step(P,Cs)
        except Progress as e:
            P,Cs = e.args
            assert len(set(sum(Cs,P))) == len(sum(Cs,P)) > 2*d
            if Cs:
                a = min(map(len,Cs))
                assert (a,len(P)+sum(len(C) for C in Cs if len(C)>a)) > score
    return P[:2*d+1]
```

## test.py

```python
from paths import long_path
from itertools import combinations,product
from random import Random
r=Random(1906)
def check(G):
    P=long_path(G)
    assert len(P)==len(set(P))==2*min(map(len,G))+1 and all(y in G[x] for x,y in zip(P,P[1:]))
for n in range(1,6):
    edges=list(combinations(range(n),2))
    for signs in product(range(3),repeat=len(edges)):
        G=[set() for _ in range(n)]
        for (x,y),s in zip(edges,signs):
            if s: G[x if s==1 else y].add(y if s==1 else x)
        check(G)
print('exhaustive passed',flush=True)
for i in range(5000):
    n=r.randrange(3,46,2)
    a=list(range(n))
    r.shuffle(a)
    G=[set() for _ in a]
    for j,x in enumerate(a):
        for k in range(1,n//2+1):G[x].add(a[(j+k)%n])
    for _ in range(n*3):
        x,y,z=r.sample(a,3)
        if y in G[x] and z in G[y] and x in G[z]:
            for u,v in [(x,y),(y,z),(z,x)]:G[u].remove(v);G[v].add(u)
    if i%2:
        d=r.randint(1,n//2)
        G=[set(r.sample(sorted(row),d)) for row in G]
    check(G)
print('random passed')
```
