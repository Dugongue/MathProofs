# Reproducing the integer bounds

The code below uses Python 3.10 or later and the standard library. Run the code blocks in order, with assertions enabled. The first two blocks suffice for the three-key theorem and both lower witnesses.

## Bottom-up operations and periodic examples

```python
from functools import cache
import json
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
for n,i,j,word,expected in [
    (5,7,20,[4,2,4,0],[(3,2),(5,1),(3,2),(5,2)]),
    (7,253,185,[0,6,2,4],[(5,2),(5,2),(5,1),(5,3)])]:
    T=trees(0,n)
    s,b=T[i],T[j]
    result=[]
    for x in word:
        s,a=splay(s,x)
        result.append((a,hull(b,b,x)))
    assert s==T[i] and result==expected
```

## Three active keys

The [observation rules](README.md) undercharge the offline execution. Start every label at zero. For each transition raise the destination label to at least the source label plus the weighted excess. Only the final inequalities and the label range matter for the proof. In order of increasing gap lengths the maxima are 5, 12, 12 and 23.

```python
from itertools import product
D=[(0,1),(0,2),(1,None),(2,0),(2,1),(3,None)]
def charge(j,k,p):
    r,y=D[j]
    u,v=D[k]
    if j==k:
        if p==r:return 1
        if r in (1,3) or y==p:return 2
    if r!=u and p in (r,u):
        if 3 in (r,u) or ((r==1 or y==u) and (u==1 or v==r)):return 2
    return 3
for a,b in product((1,2),repeat=2):
    T=trees(0,a+b+1)
    E=[]
    for i,t in enumerate(T):
        for p,x in enumerate((0,a,a+b)):
            w,c=splay(t,x)
            for j,k in product(range(6),repeat=2):
                E.append((6*i+j,6*T.index(w)+k,7*c-16*charge(j,k,p)))
    h=[0]*(6*len(T))
    for step in range(len(h)):
        old=h.copy()
        for i,j,d in E:h[j]=max(h[j],h[i]+d)
        if h==old:break
    assert all(h[i]+d<=h[j] for i,j,d in E)
    assert max(h)<=23
    print(a,b,len(h),max(h),step)
```

## Unrestricted finite sizes

For each offline transition the minimum touched set consists exactly of the nodes with different rooted subtrees in the two shapes together with the original search path. They are mandatory. The union is ancestor closed in the old tree since an unchanged rooted subtree has no changed descendants. Each maximal excluded subtree is preserved intact in the new tree, so the union is a valid hull and suffices.

For efficiency first maximize over Splay predecessors while leaving the old offline index fixed. The new Splay root identifies the request. Next maximize over offline predecessors. A score at most the numerator cannot raise a nonnegative label since every charge is positive. A fixed point checks all edges. Summing bounds the excess of every word by the label range divided by the denominator.

| Keys | Sharp coefficient | Maximum integer label |
|---:|---:|---:|
| 1 | 1 | 0 |
| 2 | 4/3 | 2 |
| 3 | 2 | 1 |
| 4 | 2 | 2 |
| 5 | 16/7 | 23 |
| 6 | 16/7 | 30 |
| 7 | 5/2 | 9 |

For two keys alternate the endpoints against a fixed tree. For three use a rising chain rooted at the minimum, alternate the two extremes starting at the maximum, and keep one extreme at the offline root and the other as its child, with the middle key between them as a grandchild. The two offline costs are then one and two. The same construction embeds in four keys. The five- and seven-key witnesses above cover the other sizes by padding.

```python
def check(n,num,den):
    T=trees(0,n)
    m=len(T)
    ids={s:i for i,s in enumerate(T)}
    costs=[[[hull(b,c,x) for c in T] for b in T] for x in range(n)]
    moves=[(i,ids[w],den*a) for i,s in enumerate(T) for x in range(n)
           for w,a in [splay(s,x)]]
    h=[[0]*m for s in T]
    for step in range(40):
        rows=[[-10**6]*m for s in T]
        for i,j,d in moves:
            rows[j]=[max(u,v+d) for u,v in zip(rows[j],h[i])]
        new=[r[:] for r in h]
        for i,t in enumerate(T):
            for score,charges in zip(rows[i],costs[t[0]]):
                if score<=num:continue
                for k,b in enumerate(charges):
                    if score-num*b>new[i][k]:new[i][k]=score-num*b
        if h==new:break
        h=new
    else:raise ValueError('no certificate')
    print(n,num,den,step,max(map(max,h)),flush=True)
for n,p,q in [(1,1,1),(2,4,3),(3,2,1),(4,2,1),(5,16,7),(6,16,7),(7,5,2)]:check(n,p,q)
```
