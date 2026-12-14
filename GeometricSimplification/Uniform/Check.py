"""Small exact tests for the predecessor, counter and arithmetic lemmas."""
from itertools import permutations, product
from math import gcd

if not __debug__:
    raise RuntimeError("Enable Python assertions.")


def cost(rows,n):
    best=0
    for p in permutations(range(n)):
        available=(1<<n)-1
        used=0
        for i in p:
            if rows[i]&available:
                used+=1
                available &= ~rows[i]
        best=max(best,used)
    return best


def drops(rows,n):
    best=[0,0]
    for p in permutations(range(n)):
        a=(1<<n)-1
        for mode in range(2):
            seen=set()
            u=a
            for step in range(n+1):
                seen.add(tuple(bool(row&u) if not mode else (row&u)==row for row in rows))
                if step<n:
                    u^=1<<p[step]
            best[mode]=max(best[mode],len(seen)-1)
    return best


for rows in product(range(8),repeat=3):
    assert drops(rows,3)==[cost(rows,3)]*2
print("Chain costs exact for both tests on all 512 binary relations of size three.")

for m,b in product(range(1,11),range(13)):
    a=(1<<(b+1))-1
    w=[a]*m
    i=0
    while True:
        nxt=w[1:]+[(2*w[0])&a]
        if nxt==w:
            break
        i+=1
        w=nxt
    assert i==m*(b+1)
print("130 feedback cutoffs attained exactly.")

for p,l in [(257,2),(109,3)]:
    prev={1}
    d=l
    while (p-1)%d==0:
        nxt={a for a in range(1,p) if a!=1 and pow(a,l,p) in prev}
        assert {pow(a,l,p) for a in nxt}==prev
        assert nxt=={a for a in range(1,p) if pow(a,d,p)==1 and pow(a,d//l,p)!=1}
        prev=nxt
        d*=l
print("Every torsion-counter increment and decrement checked through levels 8 and 3.")

def dot(a,b,p):
    return sum(x*y for x,y in zip(a,b))%p

for p in (2,3,5,7,11):
    for x,y,z in product(range(p),repeat=3):
        assert (dot((x,z,1),(y,-1,0),p)==0)==(x*y%p==z)
        assert (dot((x,y,1),(1,1,-z),p)==0)==((x+y)%p==z)
    states={(0,1,1,0)}
    while True:
        bigger=states.copy()
        for i,j,s,t in states:
            bigger.add((j,i,-s,1-t))
            bigger.update((i,3-i-j,a,t) for a in (s,-s))
        if bigger==states:
            break
        states=bigger
    assert len(states)==24
print("All 24 signed scalar transports reachable. Arithmetic gates checked in five fields.")
