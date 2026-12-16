# Constructing EFX allocations with three types

The [three-type proof](Nine.md) gives an algorithm for $m\le n+9$. The code takes one row of three nonnegative integer values per agent and a triple of supplies. Rational rows can be scaled individually. It returns one triple of counts per agent.

If $m\le n$, use empty bundles and singletons. Otherwise set $k=m-n$ and replace every value $a$ by $(m+1)a+1$. Values become positive. Every strict original violation has integer gap at least one, so a change of at most $m$ from the cardinality term cannot reverse it. Ties between favorite types may be broken arbitrarily.

## Removing agents in linear time

At each stage use all vectors $d$ of sizes two through $k$ on the currently available types. Allow counts larger than the remaining stocks. For each $d$ track the agents who value it strictly above a favorite singleton. These are the members of $R(d)$ in the proof. Block all members of such a set once its size is at most $k+2-|d|$.

Above $3k$ someone is always unblocked. For $k=1$ the list is empty. Otherwise, if all agents were covered, some type would have more than $k$ agents picking it as favorite. Positivity rules that type out of all covering vectors, and the two-coordinate chain argument bounds the population by $3k$. This part of the proof works with ties and uses no supply restrictions.

Give an unblocked agent one favorite and remove her. Any complete EFX allocation on the reduced problem extends to her by the removal argument. In particular, a failure would yield a blocking vector that was already included even with our relaxation of stock limits.

As long as the available types stay the same, favorite values stay fixed. Each set can only lose members. Scan the population to mark its members just once when it first meets its size bound, including at initialization. For larger sets maintain counts by testing only the departing agent. A stack of agents lets us skip blocked candidates permanently until a type runs out. Then rebuild everything. There are at most three such stages. The implementation continues the same removals even below the bound until everyone is blocked or one agent remains. For fixed $k$ the number of arithmetic operations before the bounded search is linear in $n$.

## Finishing by matching

With at most $3k$ agents left, enumerate multisets of nonempty bundles sorted by size then lexicographically. The next size cannot exceed the remaining average. For each agent compute the maximum value of a bundle after one deletion, using the cheapest good in each bundle. Connect that agent to every bundle whose value reaches the maximum, and try to find a perfect matching. Existence follows from the theorem and positivity. The number of residual goods is at most $4k$. The final verification against the input uses each distinct bundle only once per row.

```python
from itertools import product

def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]+x[2]*y[2]

def partitions(s,n,prev=(0,(0,0,0))):
    if n==1:
        if (sum(s),s)>=prev and any(s):
            yield (s,)
        return
    limit=sum(s)//n
    for b in product(*(range(min(limit,c)+1) for c in s)):
        key=(sum(b),b)
        if key<prev or not 1<=key[0]<=limit:
            continue
        rem=tuple(x-y for x,y in zip(s,b))
        for tail in partitions(rem,n-1,key):
            yield (b,)+tail

def match(rows,parts):
    adj=[]
    for v in rows:
        totals=[dot(v,p) for p in parts]
        target=max(u-min(a for a,c in zip(v,p) if c)
                   for u,p in zip(totals,parts))
        adj.append([j for j,x in enumerate(totals) if x>=target])
        if not adj[-1]:
            return None
    holder={}
    def augment(i,seen):
        for j in adj[i]:
            if j not in seen:
                seen.add(j)
                if j not in holder or augment(holder[j],seen):
                    holder[j]=i
                    return True
        return False
    for i in range(len(rows)):
        if not augment(i,set()):
            return None
    result=[None]*len(rows)
    for j,i in holder.items():
        result[i]=parts[j]
    return result

def verify(values,stock,result):
    assert len(result)==len(values)
    assert all(len(b)==3 and all(type(x)==int and x>=0 for x in b) for b in result)
    assert tuple(map(sum,zip(*result)))==tuple(stock)
    bundles=set(result)
    for i,v in enumerate(values):
        for p in bundles:
            for j,c in enumerate(p):
                if c:
                    assert dot(v,result[i])>=dot(v,p)-v[j]

def allocate(values,stock):
    assert values and all(len(v)==3 and all(type(x)==int and x>=0 for x in v)
                          for v in [stock,*values])
    m=sum(stock)
    n=len(values)
    k=m-n
    assert k<=9
    unit=[(1,0,0),(0,1,0),(0,0,1)]
    if k<=0:
        result=[unit[j] for j in range(3) for _ in range(stock[j])]
        result.extend([(0,0,0)]*(-k))
        verify(values,stock,result)
        return result
    live=list(range(n))
    rows=[tuple((m+1)*a+1 for a in v) for v in values]
    s=list(stock)
    result=[None]*n
    while len(live)>1:
        available=[j for j,x in enumerate(s) if x]
        fav={i:max(available,key=rows[i].__getitem__) for i in live}
        top={i:rows[i][fav[i]] for i in live}
        blocked=[False]*n
        counts=[]
        def mark(d):
            for i in live:
                if result[i] is None and dot(rows[i],d)>top[i]:
                    blocked[i]=True
        for d in product(*(range(k+1 if x else 1) for x in s)):
            if not 2<=sum(d)<=k:
                continue
            cap=k+2-sum(d)
            count=sum(dot(rows[i],d)>top[i] for i in live)
            if count<=cap:
                mark(d)
            else:
                counts.append([d,count,cap])
        stack=live.copy()
        remaining=len(live)
        while remaining>1:
            while stack and blocked[stack[-1]]:
                stack.pop()
            if not stack:
                assert remaining<=3*k
                break
            i=stack.pop()
            result[i]=unit[fav[i]]
            s[fav[i]]-=1
            remaining-=1
            if not s[fav[i]]:
                break
            for t in counts:
                if t[1]>t[2] and dot(rows[i],t[0])>top[i]:
                    t[1]-=1
                    if t[1]==t[2]:
                        mark(t[0])
        live=[i for i in live if result[i] is None]
        if all(s[j] for j in available):
            break
    assert len(live)<=3*k
    small=[rows[i] for i in live]
    for parts in partitions(tuple(s),len(live)):
        assignment=match(small,parts)
        if assignment is not None:
            for i,b in zip(live,assignment):
                result[i]=b
            verify(values,stock,result)
            return result
    raise ArithmeticError("No matching on the reduced instance")

if __name__=="__main__":
    from random import Random
    rng=Random(16)
    for n in [1,2,3,4,5,7,10,25,28,80,1000]:
        for k in range(-1,10):
            for trial in range(5):
                vals=[[rng.randrange(10) for j in range(3)] for i in range(n)]
                draws=[rng.randrange(3) for _ in range(n+k)]
                allocate(vals,[draws.count(j) for j in range(3)])
    print(allocate([[0,0,0],[0,3,2],[9,1,5],[3,1,2]], [4,3,6]))
```
