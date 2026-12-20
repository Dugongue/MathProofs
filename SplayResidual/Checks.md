# Finite verification

Run the three Python blocks below in order with Python 3.10 or later and assertions enabled. The first two certify the bounded remainder in the [four-key proof](README.md). The third tests the separate [potential estimate](Potential.md).

## Operations

Trees are ordered recursively by root, left shape and right shape. The offline cost for a prescribed endpoint is the size of the union of the search path and all keys with changed rooted subtrees. Every such key is mandatory. This union is ancestor closed in the old tree, since an unchanged subtree contains no changed descendant. Each maximal excluded subtree is present intact in the new shape, so the union is sufficient.

```python
from functools import cache
@cache
def trees(a,b):
    if a==b:return [()]
    return [(i,l,r) for i in range(a,b) for l in trees(a,i) for r in trees(i+1,b)]
def rotate(t,d):
    x,l,r=t
    if d==1:
        y,a,b=l
        return y,a,(x,b,r)
    y,a,b=r
    return y,(x,l,a),b
def change(t,d,z):
    return (t[0],z,t[2]) if d==1 else (t[0],t[1],z)
def splay(t,x):
    steps=[]
    while t[0]!=x:
        d=1 if x<t[0] else 2
        steps.append((t,d))
        t=t[d]
    cost=len(steps)+1
    while len(steps)>=2:
        p,e=steps.pop()
        g,d=steps.pop()
        p=change(p,e,t)
        if d==e:t=rotate(rotate(change(g,d,p),d),d)
        else:t=rotate(change(g,d,rotate(p,e)),d)
    if steps:
        g,d=steps.pop()
        t=rotate(change(g,d,t),d)
    return t,cost
@cache
def subs(t):
    if not t:return {}
    return {t[0]:t,**subs(t[1]),**subs(t[2])}
def hull(b,c,x):
    return sum(u!=subs(c)[i] or x in subs(u) for i,u in subs(b).items())
```

## Four-key certificate

Only transitions preserving the ancestor closure are required. A tree equals this closure precisely when all its leaves are targets. The root is a target after a request. Reflection interchanges the outer gaps, so one ordering of their lengths suffices. The additional checks for one through three keys are consistency tests on the displayed gap ranges.

The relaxation loop is only a way to find labels. The final inequality is checked directly for every enumerated edge. The output gives 28 configurations, 4,629 Splay shapes counted across configurations, 2,106,927 product transitions and maximum label 9.

```python
from itertools import product
def trim(t,R):
    if not t:return True
    x,l,r=t
    return bool(x in R or l or r) and trim(l,R) and trim(r,R)
def check(R):
    T=sorted(t for t in trees(0,R[-1]+1) if t[0] in R and trim(t,R))
    I={t:i for i,t in enumerate(T)}
    M=[(i,I[u],p,a) for i,t in enumerate(T) for p,x in enumerate(R)
       for (u,a) in [splay(t,x)] if u in I]
    O=trees(0,len(R))
    m=len(O)
    B=[[(j,l,hull(b,c,p)) for j,b in enumerate(O) for l,c in enumerate(O)]
        for p in range(len(R))]
    E=[(m*i+j,m*k+l,2*a-5*b) for i,k,p,a in M for j,l,b in B[p]]
    h=[0]*(m*len(T))
    for _ in range(20):
        old=h.copy()
        for i,j,d in E:
            if h[j]<h[i]+d:h[j]=h[i]+d
        if h==old:break
    assert all(h[j]>=h[i]+d for i,j,d in E)
    return len(T),len(E),max(h)
result=[]
for a,b,c in product((1,2),range(1,8),(1,2)):
    if a<=c:result.append(check((0,a,a+b,a+b+c)))
for k in range(1,4):
    for bits in product((1,2),repeat=k-1):
        result.append(check(tuple(sum(bits[:i]) for i in range(k))))
print(len(result),sum(a for a,b,c in result),sum(b for a,b,c in result),max(c for a,b,c in result))
```

## Turn estimate

For each rooted subtree compute its presence, nonleaf count and two maximum turn counts. The first maximum permits the incoming edge and the second reserves it for use above the subtree. A turn at the current root uses its incoming edge and exactly one opposite child edge. The child must then reserve that edge. These are all the possibilities.

For every tree through seven vertices, every requested key and every subset of the vertices, the final block checks the local score inequality before the offline penalty. In order of increasing size the largest observed deficits after subtracting twice the occupied count are 0, 0, 1, 2, 2, 2, 2. The general proof allows 4.

```python
@cache
def score(t,H,d=0):
    # present, nonleaves, free optimum, optimum avoiding incoming edge
    if not t:return 0,0,0,0
    x,l,r=t
    a,i,b,c=score(l,H,1)
    e,j,f,g=score(r,H,2)
    return (int(a or e or H>>x&1),i+j+int(a or e),
            max(b+f,1+c+f if d==2 and a else 0,1+b+g if d==1 and e else 0),b+f)
def F(t,H):
    _,i,j,_=score(t,H)
    return 2*i+j
def mask(t):
    return sum(1<<x for x in subs(t))
def hangs(t,x):
    i,l,r=t
    if x==i:return [mask(l),mask(r)]
    if x<i:return [mask(r)]+hangs(l,x)
    return [mask(l)]+hangs(r,x)
for n in range(1,8):
    mx=-999
    for t in trees(0,n):
        for x in range(n):
            u,s=splay(t,x)
            A=hangs(t,x)
            for H in range(1<<n):
                c=sum(bool(k&H) for k in A)
                gap=(s-1)//2-2*c-F(t,H|1<<x)+F(u,H)
                assert gap<=4
                mx=max(mx,gap)
    print(n,mx)
```
