# Constructing an allocation for large populations

For a positive integer excess $k$ and a fixed number of types, the [cover lemma](Cutoff.md) is constructive. At a population size exceeding the proved bound, compute the union of eligible rejection sets. A person outside this union can be removed with one copy of a favorite good. Every EFX allocation of the reduced instance extends by restoring this singleton. The counting argument in the lemma proves that an objection would put the removed person in the union. Recompute eligibility after each removal.

This gives a linear number of arithmetic operations in the number of agents for fixed type and excess bounds. To see this, group rows by their favorite and rejection bits for **every nonempty subset of types** that could remain available. Keep a stack of agents for each signature. The number of signatures depends only on the two fixed parameters. Each removal uses these stack sizes and one pop. This is an existence bound on complexity. The implementation below uses a simpler quadratic scan with no signature table.

At the cutoff, enumerate only multisets of nonempty bundles. Check a perfect matching against the actual valuations, with no cone splitting. For fixed excess and type count this step has bounded size. If one is using the procedure for a different parameter range, a failure at this step need only establish a counterexample on the reduced population. A removed agent may allow an alternative allocation of the full instance.

## Python implementation

The inputs are three nonnegative supplies and one row of three nonnegative integer values per agent. Rational rows can be scaled separately to integers. The implementation handles $1\le k\le7$. For $k\le4$ the same chain calculation gives $n\le 3k$ at $k=2,3,4$, and at $k=1$ no remainder can obstruct a singleton. Replace each input $v$ by $(m+1)v+1$ to make it positive. Every strict original violation has integer gap at least one, and the difference in bundle sizes has magnitude at most $m$, so an allocation returned for these values is EFX for the input as well.

```python
from itertools import product

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def partitions(s,n,prev=(0,0,0)):
    if n==1:
        if s>=prev and any(s):
            yield (s,)
        return
    limit=sum(s)-n+1
    for b in product(*(range(min(limit,c)+1) for c in s)):
        if b<prev or not 1<=sum(b)<=limit:
            continue
        rem=tuple(x-y for x,y in zip(s,b))
        for tail in partitions(rem,n-1,b):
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
    for i,v in enumerate(values):
        for p in set(result):
            for j,c in enumerate(p):
                if c:
                    assert dot(v,result[i])>=dot(v,p)-v[j]

def allocate(values,stock):
    assert values and all(len(v)==3 and all(type(x)==int and x>=0 for x in v)
                          for v in [stock,*values])
    m=sum(stock)
    k=m-len(values)
    assert 1<=k<=7
    live=list(range(len(values)))
    rows=[tuple((m+1)*a+1 for a in v) for v in values]
    s=list(stock)
    result=[None]*len(rows)
    while len(live)>1:
        fav={i:max((j for j in range(3) if s[j]),key=rows[i].__getitem__)
             for i in live}
        blocked=set()
        for d in product(*(range(min(k,c)+1) for c in s)):
            size=sum(d)
            if not 2<=size<=k:
                continue
            reject=[]
            for i in live:
                if dot(rows[i],d)>rows[i][fav[i]]:
                    reject.append(i)
                    if len(reject)>k-size+2:
                        break
            else:
                blocked.update(reject)
        if len(blocked)==len(live):
            break
        i=next(i for i in live if i not in blocked)
        live.remove(i)
        result[i]=tuple(int(j==fav[i]) for j in range(3))
        s[fav[i]]-=1
    assert len(live)<=3*k
    for parts in partitions(tuple(s),len(live)):
        assignment=match([rows[i] for i in live],parts)
        if assignment is not None:
            for i,b in zip(live,assignment):
                result[i]=b
            verify(values,stock,result)
            return result
    raise ArithmeticError("No matching on the reduced instance")

if __name__=="__main__":
    from random import Random
    rng=Random(15)
    for n in [1,2,3,4,5,7,10,25,80]:
        for k in range(1,8):
            for trial in range(5):
                vals=[[rng.randrange(10) for j in range(3)] for i in range(n)]
                draws=[rng.randrange(3) for _ in range(n+k)]
                allocate(vals,[draws.count(j) for j in range(3)])
    print(allocate([[0,0,0],[0,3,2],[9,1,5],[3,1,2]], [4,3,4]))
```

The replay checks all deletion inequalities for every returned assignment. Its sample cases serve as implementation tests. The general proof uses exhaustive coverage at bounded sizes.
