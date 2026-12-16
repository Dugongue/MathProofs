# Solver and tests

Use Python 3.11 or later with the standard library and [EngineArithmetic](../EngineArithmetic/Source.md). Place the modules together, import `quotas` to register the atom and run `python test_quotas.py`. An example is

~~~json
{"kind":"quotas","groups":[[3,1,1],[2,1,1]],"lies":1,"erasures":0,"budget":6}
~~~

Each row lists a positive size, a required count strictly between zero and the size, and a nonnegative integer query price. Use nonnegative integer allowances and budget. The function `quotas.solve(p)` returns the adaptive price, fixed-list price and a Boolean testing the adaptive price against the budget. The verifier recomputes these values. The outer portfolio can price the Boolean atom separately. For a strategy call `quotas.play(p,read)` with a function receiving a zero-based group and item index and returning a Boolean or None for an erasure. The replies must obey the error model. The output is one sorted list of members per group.

The tests compare 164 games against a separate recursion on explicit tuples of hidden subsets. They check 600 seeded transcripts and a portfolio decision with a single group of size $10^{30}$. The large example uses only the formula. The online decoder stores item scores and the multi-group optimizer can exhaust ordinary recursion and memory limits.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['quotas.py', 'test_quotas.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## quotas.py

~~~python
"""Recover a product of fixed-size subsets under one global noise allowance."""
import engine


def nat(x):
    return type(x) is int and x>=0


def recognizes(p):
    return (type(p) is dict and set(p)=={"kind","groups","lies","erasures","budget"}
            and p["kind"]=="quotas" and all(nat(p[k]) for k in ("lies","erasures","budget"))
            and type(p["groups"]) is list and bool(p["groups"])
            and all(type(g) is list and len(g)==3 and all(map(nat,g)) and 0<g[1]<g[0]
                    for g in p["groups"]))


def bounds(p):
    return dict(law="products of constant weights",groups=len(p["groups"]))


from functools import lru_cache


def trim(row,l):
    c,a,x = row
    if x[a-1]-x[a]>l:
        return None
    lo = sum(v>x[a]+l for v in x)
    hi = sum(v>=x[a-1]-l for v in x)
    return c,a-lo,tuple(v-x[hi-1] for v in x[lo:hi]),lo


def canon(rows,l):
    return tuple(sorted(t[:3] for r in rows if (t:=trim(r,l))))


def change(rows,l,j,i,yes):
    c,a,x = rows[j]
    y = list(x)
    y[i] += 1 if yes else -1
    z = tuple(sorted(y,reverse=True))
    h = l-int(yes)+sum(z[:a])-sum(x[:a])
    return canon(rows[:j]+((c,a,z),)+rows[j+1:],h),h


def table():
    @lru_cache(None)
    def visit(rows,l):
        if not rows:
            return (0,None,None)
        best = None
        for j,row in enumerate(rows):
            if j and row==rows[j-1]:
                continue
            c,a,x = row
            for i,v in enumerate(x):
                if i and v==x[i-1]:
                    continue
                cost = c+max(visit(*change(rows,l,j,i,b))[0] for b in (True,False))
                if best is None or cost<best[0]:
                    best = (cost,j,i)
        return best
    return visit


def initial(p):
    return tuple(sorted((c,a,(0,)*n) for n,a,c in p["groups"]))


def solve(p):
    if not recognizes(p):
        raise ValueError("invalid quota game")
    g,k,e = p["groups"],p["lies"],p["erasures"]
    if len(g)==1:
        n,a,c = g[0]
        price = c*(n-1+(max(a,n-a)+1)*k)
    else:
        price = table()(initial(p),k)[0]
    price += e*max(c for n,a,c in g)
    fixed = sum(c*((n-1)*((2*k+e+2)//2)+((2*k+e+1)//2)) for n,a,c in g)
    return dict(price=price,fixed=fixed,answer=price<=p["budget"])


def verify(p,r):
    try:
        return engine.canonical(r)==engine.canonical(solve(p))
    except (KeyError,TypeError,ValueError,RecursionError):
        return False


def play(p,read):
    if not recognizes(p):
        raise ValueError("invalid quota game")
    g,k,e = p["groups"],p["lies"],p["erasures"]
    score = [[0]*n for n,a,c in g]
    yes = 0
    search = table()
    while True:
        ranks = [sorted(range(n),key=lambda i:-s[i]) for s,(n,a,c) in zip(score,g)]
        rows = [(c,a,tuple(s[i] for i in rank)) for (n,a,c),s,rank in zip(g,score,ranks)]
        l = k-yes+sum(sum(x[:a]) for c,a,x in rows)
        if l<0:
            raise ValueError("inconsistent replies")
        live = sorted((t[:3],j,t[3]) for j,r in enumerate(rows) if (t:=trim(r,l)))
        if not live:
            return [sorted(rank[:a]) for rank,(_,a,_) in zip(ranks,g)]
        if len(g)==1:
            j,i = 0,ranks[0][g[0][1]-1]
        else:
            _,u,v = search(tuple(z[0] for z in live),l)
            _,j,skip = live[u]
            i = ranks[j][skip+v]
        bit = read(j,i)
        if bit is None:
            e -= 1
            if e<0:
                raise ValueError("excess erasures")
        elif type(bit) is bool:
            yes += bit
            score[j][i] += 1 if bit else -1
        else:
            raise ValueError("invalid reply")


engine.MODULES["quotas"] = __import__(__name__,fromlist=["solve"])
~~~

## test_quotas.py

~~~python
from functools import lru_cache
from itertools import product,combinations
from random import Random
import engine
import quotas


def exact(g,k,e):
    worlds = list(product(*(list(combinations(range(n),a)) for n,a,c in g)))
    qs = [(c,tuple(i in w[j] for w in worlds)) for j,(n,a,c) in enumerate(g) for i in range(n)]
    @lru_cache(None)
    def search(rem,t):
        if sum(r>0 for r in rem)<=1:
            return 0
        best = float("inf")
        for c,bits in qs:
            if len({b for r,b in zip(rem,bits) if r})!=2:
                continue
            candidates = [search(tuple(max(0,r-(b!=v)) for r,b in zip(rem,bits)),t)
                          for v in (False,True)]
            if t:
                candidates.append(search(rem,t-1))
            best = min(best,c+max(candidates))
        return best
    v = search((k+1,)*len(worlds),e)
    search.cache_clear()
    return v


def case(g,k,e):
    return dict(kind="quotas",groups=g,lies=k,erasures=e,budget=11)


def test():
    cases = [[[n,a,1]] for n in range(2,7) for a in range(1,n)]
    cases += [[[n,a,c],[2,1,d]] for n in [2,3,4] for a in range(1,n)
              for c,d in [(1,1),(0,4),(2,1),(1,8)]]
    cases += [[[2,1,4],[2,1,3],[2,1,7]],[[3,2,3],[3,1,8]]]
    for g in cases:
        for k,e in [(0,0),(1,0),(1,1),(2,0)]:
            p = case(g,k,e)
            r = quotas.solve(p)
            x = exact(g,k,e)
            assert r["price"]==x and quotas.verify(p,r), (p,r,x)
            assert not quotas.verify(p,dict(r,price=x+1))
    print(len(cases)*4,"direct comparisons")
    rng = Random(997)
    for round_id in range(600):
        g = []
        true = []
        for j in range(rng.randrange(1,4) if round_id<100 else 1):
            n = rng.randrange(2,5 if round_id<100 else 14)
            a = rng.randrange(1,n)
            g.append([n,a,rng.randrange(11)])
            true.append(sorted(rng.sample(range(n),a)))
        p = case(g,rng.randrange(3 if round_id<100 else 8),rng.randrange(4))
        noise = [True]*p["lies"]+[None]*p["erasures"]+[False]*rng.randrange(70)
        rng.shuffle(noise)
        paid = []
        def read(j,i):
            v = noise.pop() if noise else False
            paid.append(g[j][2])
            return None if v is None else (i in true[j])!=v
        assert quotas.play(p,read)==true and sum(paid)<=quotas.solve(p)["price"]
    p = case([[10**30,10**29,2]],10**25,10**20)
    assert engine.verify(p,engine.solve(p))
    print("decoder and portfolio checks passed")


if __name__=="__main__":
    test()
~~~
