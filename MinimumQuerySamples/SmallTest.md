# The smallest sample forcing an adaptive price

A finite set of priced Boolean questions and a set of possible answers are given. Each world specifies its answers to the questions and which final outputs it accepts. An adaptive tree wins if it returns an acceptable output on every world. The price cap $b$ is a worst-case sum of nonnegative integer question prices.

If no tree fits the cap, how few worlds already prove that fact? We give upper and lower bounds indexed by maximal affordable sets of questions, then an exact minimum-cardinality procedure. The procedure returns either a winning tree or a smallest counterexample sample together with a proof that no smaller sample suffices. For semialgebraic worlds it can return exact real algebraic representatives.

## A budget-sensitive Helly bound

Assume a nonempty output set. Suppose whenever a collection of worlds has no common answer, some subcollection of at most $h$ worlds has no common answer. With finitely many outputs, take just one rejecting world per output. Write $\mathcal M$ for all inclusion-maximal sets of distinct questions of total price at most $b$. If the task fails at price $b$, it fails on at most
$$
h\sum_{S\in\mathcal M}\min\{|S|!,2^{|S|}\}
$$
worlds. In particular the minimum size of a counterexample is finite even for an infinite world space and without continuity assumptions.

**Proof.** Repeated questions can be removed by following their known answer. At any leaf, add unused affordable questions, copying the same output down both branches, until the question set is maximal. This preserves correctness and the cap. These operations also work at zero cost because the question menu is finite.

In a losing position, record the remaining worlds, the unused questions and the remaining budget. No common output is possible. For each affordable unused question at least one successor is losing, since otherwise two winning subtrees could be joined. Fix a choice of a losing successor in each such case. This is a response rule against any order of distinct questions. It yields, for each maximal affordable $S$ and each ordering of $S$, a terminal bit assignment with no common answer. All prefixes of the ordering are affordable by nonnegativity. There are at most $|S|!$ assignments from these orderings and at most $2^{|S|}$ possible assignments in total.

For each distinct terminal assignment retain at most $h$ worlds in that cell certifying no common answer. A tree winning on the union could be extended to maximal paths and played against the fixed response rule. Its terminal output would have to work on all the retained witnesses for that assignment, which is impossible. This proves the bound.

The argument can further replace $2^{|S|}$ by the number of realized bit vectors on $S$. The alternative weighted recurrence in **UEGeo1216Helly.lean** formalizes a related bound for positive prices. The maximal-set argument here is informal.

### A lower construction for every price vector

Take $h\ge2$ outputs. One world gives all zero bits and rejects only the last output. For each $S\in\mathcal M$ create $h-1$ worlds with bits equal to the indicator of the complement of $S$. The $j$th of these rejects only output $j$, for $1\le j<h$.

Any price-$b$ tree has a path followed by the all-zero world. Its queried set lies in some $S\in\mathcal M$. Every world in the group of $S$ follows the same path, so the leaf has no valid answer. Remove the all-zero world and the last output works everywhere. Remove instead one world in the group of $S$. Ask the fixed list $S$. A nonzero response permits the last output. A zero transcript contains the all-zero world and the remaining members of that group only. Indeed another group could give zero on all of $S$ only if its own maximal set contained $S$. Thus the missing world's rejected output now works.

Every world is indispensable. The minimum size is exactly
$$
1+(h-1)|\mathcal M|.
$$
For unit prices and $0\le b\le n$ this becomes $1+(h-1)\binom nb$. The construction allows distinct worlds with identical complete observations. It also works when the entire menu is affordable or empty.

## An exact algorithm and a minimum certificate

For a finite world list $W$, let $E(T)$ be the worlds on which a particular tree of price at most $b$ fails. A sample proves failure exactly when it intersects every $E(T)$. This permits an exact procedure without listing all trees.

1. First test the entire task with the finite planner. Return a winning tree if one exists.
2. Start with no recorded errors. Solve the minimum hitting set problem on the recorded error sets to obtain a candidate sample $D$.
3. If no price-$b$ tree wins on $D$, return $D$. Every losing sample hits all recorded sets, so the candidate is globally smallest.
4. Otherwise greedily enlarge $D$ to an inclusion-maximal soluble subset $U$. A skipped world remains impossible to add as $U$ grows, by monotonicity. Find a tree $T$ winning on $U$. Maximality implies $E(T)=W\setminus U$. Record $T$ and repeat from step 2.

The new error set is nonempty since the global task fails, and it misses $D$ while every recorded error set meets $D$. Thus it is new, giving finite termination. The greedy enlargement also makes this error set inclusion-minimal among errors of allowed trees. Neither the greedy choice nor the intermediate hitting sets need to be trusted. Only the final recorded trees, the final hitting set certificate and the loss on the returned sample matter.

The implementation uses the graph module's binary covering mode with every vertex selectable. It checks each edge by explicit tree evaluation and verifies that the certified graph optimum is $2^{|D|}$ because that mode encodes a selected vertex count $k$ as $2^k$. A separate recurrence rejects a winning tree on $D$ by checking every affordable nontrivial split. Constant questions can be omitted on a fixed subset. Each recursive branch strictly shrinks that subset, so zero prices cause no loop.

### Real examples

For a **real_hidden** problem, retain one world per legal sign row of the free coordinates from **RealCharts.md**. Every such row is realized, and within the row both the observed bits and final validity bits are fixed. Duplicate worlds with the same row are unnecessary in a minimum sample. Conversely a finite selection of rows lifts to an equal-size real sample. This proves equality of the minimum sizes. The algebraic selection procedure from **RealGraph.md** recovers one exact tuple per selected row. In the example $x^2=2$ with only the observation $x^2\ge2$, identifying the sign requires distinguishing the two roots. Both appear in the smallest failing sample.

## Running the code

Use **small_test.py** alongside the engine, **real_charts.py** and **real_graph.py**. Call **small_test.install()** for portfolio use. A finite input contains **kind** equal to **small_test**, **costs**, a positive number **answers**, a nonnegative **budget** and **worlds**. A world is a list of Boolean question bits followed by one Boolean acceptance bit per output. Alternatively supply just **kind** and **real**, with a complete **real_hidden** instance as the latter value. The Boolean answer means a tree exists at the cap. If it is false, **minimum** is the exact number of worlds needed to demonstrate failure.

The code is exhaustive and the certificate can be large. These mathematical arguments are informal. Run **python test_small_test.py** for 180 comparisons with exhaustive subset search, four indispensable-world examples, algebraic witnesses and replay checks.

## small_test.py

```python
"""Smallest finite tests certifying the price of a decision task."""
from functools import lru_cache
from itertools import combinations
import engine
import graphs
import real_charts as r
from real_graph import Sample

need = r.need


def parse(p):
    need(type(p) is dict and p.get("kind")=="small_test")
    if "real" in p:
        q = p["real"]
        need(set(p)=={"kind","real"} and r.recognizes(q) and q["kind"]=="real_hidden")
        return
    need(set(p)=={"kind","costs","answers","worlds","budget"})
    need(type(p["budget"]) is int and p["budget"]>=0)
    costs = p["costs"]
    need(type(costs) is list and all(type(x) is int and x>=0 for x in costs))
    n = p["answers"]
    need(type(n) is int and n>0 and type(p["worlds"]) is list)
    for row in p["worlds"]:
        need(type(row) is list and len(row)==len(costs)+n and all(type(x) is bool for x in row))


def recognizes(p):
    try:
        parse(p)
        return True
    except (ValueError,TypeError,KeyError,IndexError,RecursionError):
        return False


def bounds(p):
    parse(p)
    if "real" in p:
        return dict(law="minimum real counterexample set",source=r.bounds(p["real"]))
    return dict(law="minimum counterexample set",worlds=len(p["worlds"]),
                questions=len(p["costs"]))


def layout(p,proof=None):
    parse(p)
    if "real" in p:
        free,prefix,forms,names,costs,answers = r.layout(p["real"])
        t = r.eliminate(free,prefix,forms,proof)
        rows = [v[1:] for v in t["values"] if v[0]]
        budget = p["real"]["budget"]
    else:
        costs,rows,budget = p["costs"],p["worlds"],p["budget"]
        names = list(map(str,range(len(costs))))
        answers = list(map(str,range(p["answers"])))
        t = None
    g = engine.Profile.from_tests(names,costs,answers)
    for i,row in enumerate(rows):
        g.worlds |= 1<<i
        for j,b in enumerate(row[:len(names)]):
            if b:
                g.bits[j] |= 1<<i
        for a,b in zip(answers,row[len(names):]):
            if b:
                g.ok[a] |= 1<<i
    return g,budget,t


def members(s):
    return [i for i in range(s.bit_length()) if s>>i&1]


def real_samples(p,t,ids):
    if t is None:
        return ids
    free,prefix,forms,*_ = r.layout(p["real"])
    family,_ = r.parse(free,prefix,forms)
    levels = r.tower(len(free)+len(prefix),family,t["projection"])
    paths = [[]]
    for j in range(1,len(free)+1):
        out = [None]*len(levels[j][1])
        for i,kids in enumerate(levels[j][2]):
            for k,h in enumerate(kids):
                if out[h] is None:
                    out[h] = paths[i]+[k]
        paths = out
    live = [i for i,v in enumerate(t["values"]) if v[0]]
    result = []
    for index in ids:
        sample = Sample()
        i = live[index]
        for j,k in enumerate(paths[i]):
            sample.choose(free[j],free[:j],levels[j+1][0],k)
        need(sample.signs(free,levels[len(free)][0])==tuple(t["signs"][i]))
        result.append(dict(index=index,coordinates=sample.log))
    return result


def planner(g):
    @lru_cache(None)
    def tree(s,b):
        a = g.common(s)
        if a is not None:
            return {"return":a}
        for i,c in enumerate(g.costs):
            y = s & g.bits[i]
            if c<=b and y and y!=s:
                l = tree(s^y,b-c)
                if l is not None:
                    h = tree(y,b-c)
                    if h is not None:
                        return {"ask":g.names[i],"false":l,"true":h}
        return None
    return tree


def errors(g,t,s,b):
    need(type(t) is dict)
    if "return" in t:
        need(set(t)=={"return"})
        return s & ~g.ok[t["return"]]
    need(set(t)=={"ask","false","true"})
    i = g.alias[t["ask"]]
    need(g.costs[i]<=b)
    y = s & g.bits[i]
    return (errors(g,t["false"],s^y,b-g.costs[i]) |
            errors(g,t["true"],y,b-g.costs[i]))


def hitting(n,edges):
    return dict(kind="graphs",task="catalyst",vertices=n,
                edges=[members(e) for e in edges],budget=1<<n)


def solve(p):
    if not recognizes(p):
        return None
    g,b,t = layout(p)
    tree = planner(g)
    yes = tree(g.worlds,b)
    if yes is not None:
        return dict(answer=True,tree=yes,table=t)
    edges,plans = [],[]
    while True:
        problem = hitting(g.worlds.bit_count(),edges)
        hit = graphs.solve(problem)
        need(graphs.verify(problem,hit))
        s = sum(k<<i for i,k in enumerate(hit["certificate"]["witness"]))
        if tree(s,b) is None:
            ids = members(s)
            return dict(answer=False,table=t,minimum=len(ids),support=ids,
                        witnesses=real_samples(p,t,ids),hitting=hit,plans=plans)
        for i in members(g.worlds^s):
            if tree(s|(1<<i),b) is not None:
                s |= 1<<i
        plan = tree(s,b)
        edge = errors(g,plan,g.worlds,b)
        need(edge==g.worlds^s and edge and edge not in edges)
        plans.append(plan)
        edges.append(edge)


def verify(p,z):
    try:
        need(type(z) is dict and type(z["answer"]) is bool)
        proof = z["table"]["projection"] if "real" in p else None
        g,b,t = layout(p,proof)
        need(engine.canonical(t)==engine.canonical(z["table"]))
        if z["answer"]:
            return set(z)=={"answer","tree","table"} and not errors(g,z["tree"],g.worlds,b)
        need(set(z)=={"answer","table","minimum","support","witnesses","hitting","plans"})
        need(type(z["plans"]) is list and type(z["support"]) is list)
        ids = z["support"]
        need(type(z["minimum"]) is int and z["minimum"]==len(ids))
        need(all(type(i) is int and 0<=i<g.worlds.bit_count() for i in ids))
        need(ids==sorted(set(ids)))
        need(engine.canonical(z["witnesses"])==engine.canonical(real_samples(p,t,ids)))
        edges = [errors(g,plan,g.worlds,b) for plan in z["plans"]]
        need(all(edges))
        hit = z["hitting"]
        need(graphs.verify(hitting(g.worlds.bit_count(),edges),hit))
        need(hit["certificate"]["optimum"]==1<<len(ids))
        @lru_cache(None)
        def loses(s,cash):
            if g.common(s) is not None:
                return False
            for i,c in enumerate(g.costs):
                y = s & g.bits[i]
                if c<=cash and y and y!=s and not loses(y,cash-c) and not loses(s^y,cash-c):
                    return False
            return True
        return loses(sum(1<<i for i in ids),b)
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def extremal(costs,b,h):
    """One indispensable group per maximal affordable set."""
    need(h>=2)
    n = len(costs)
    rows = [[False]*n+[True]*(h-1)+[False]]
    for k in range(n+1):
        for s in combinations(range(n),k):
            spent = sum(costs[i] for i in s)
            if spent>b or any(i not in s and spent+costs[i]<=b for i in range(n)):
                continue
            for j in range(h-1):
                rows.append([i not in s for i in range(n)]+[a!=j for a in range(h)])
    return dict(kind="small_test",costs=costs,budget=b,answers=h,worlds=rows)


def install():
    import sys
    engine.MODULES["small_test"] = sys.modules[__name__]
```

## test_small_test.py

```python
from itertools import combinations
from random import Random
from copy import deepcopy
import json
import engine
import small_test as m


def exhaustive(p):
    g,b,_ = m.layout(p)
    n = g.worlds.bit_count()
    for k in range(n+1):
        for ids in combinations(range(n),k):
            g.worlds = sum(1<<i for i in ids)
            if g.cell_failure(g.available) is not None or g.optimize()[0]>b:
                return k
    return None


def cases():
    rng = Random(107)
    for j in range(180):
        q,a,n = rng.randrange(5),rng.randrange(1,5),rng.randrange(9)
        p = dict(kind="small_test",costs=[rng.randrange(4) for _ in range(q)],
                 answers=a,worlds=[[bool(rng.randrange(2)) for _ in range(q+a)]
                                   for _ in range(n)],budget=rng.randrange(6))
        z = m.solve(p)
        assert z.get("minimum")==exhaustive(p)
        assert m.verify(p,json.loads(json.dumps(z)))
        bad = deepcopy(z)
        bad["answer"] = not bad["answer"]
        assert not m.verify(p,bad)
    for c,b,h in [([1]*5,2,3),([1,2,1,0,4],3,4),([1,2],4,3),([],0,2)]:
        p = m.extremal(c,b,h)
        z = m.solve(p)
        assert z["minimum"]==len(p["worlds"]) and m.verify(p,z)
        z["plans"] = []
        assert not m.verify(p,z)


def real():
    x = "x"
    q = dict(kind="real_hidden",free=[x],prefix=[],legal=["=",["pow",x,2],2],
             questions={"absolute":[[">=",["pow",x,2],2],1]},budget=1,
             accept={"high":[">",x,0],"low":["<",x,0]})
    p = dict(kind="small_test",real=q)
    z = m.solve(p)
    assert z["minimum"]==2 and m.verify(p,z)
    assert {a["coordinates"][0]["root"] for a in z["witnesses"]}=={1,2}
    m.install()
    result = engine.solve(p)
    assert not result["answer"] and engine.verify(p,result)
    q["questions"]["sign"] = [[">",x,0],1]
    z = m.solve(p)
    assert z["answer"] and m.verify(p,z)


if __name__=="__main__":
    cases()
    real()
    print("180 exhaustive comparisons, four extremal tasks and algebraic witnesses passed")
```
