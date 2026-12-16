# Optimal random access to infinite streams

Suppose two sensors expose an infinite sequence of paired bits. The first sensor gives the answer at time zero for price five. The second is uninformative until time two, when a single query for price one suffices. A shortest sufficient prefix is therefore a poor place to stop a search for optimal queries. This issue persists for a single sensor and unit prices.

We give a terminating exact decision procedure for finite adaptive trees with arbitrarily ordered, unbounded query times. It works with closed sets of counterexamples represented by finite labelled graphs. It returns an optimum tree or a single ultimately periodic stream defeating every answer. These are mathematical guarantees. The Python implementation uses exhaustive search with practical time, memory and recursion limits.

## Problem

Fix a nonempty finite answer set $A$ and $k>0$ sensors. At each time $t\in\mathbb N$ the symbol is a vector of $k$ bits. A question $(t,i)$ reads coordinate $i$ at time $t$ and costs $c_i$, a positive integer independent of $t$. The input for answer $a$ is a finite directed graph $G_a$ with start set and edges labelled by symbols. Let $B_a$ consist of the infinite streams read along infinite paths from the start set in $G_a$. The answer is valid precisely outside $B_a$. Nondeterminism is allowed and no fairness condition is imposed.

A decision tree may query any time, including times preceding earlier queries. Its price is the largest sum of costs along a branch. A leaf must be valid for every stream consistent with its path. To model partial observation of hidden finite-state histories, project each edge label onto its visible coordinates in each graph of rejecting histories. A visible stream belongs to the resulting $B_a$ exactly when some hidden history with that view rejects $a$. Thus common answers on observation classes are built into the specification.

## Existence and the first sufficient prefix

The sets $B_a$ are compact. For a fixed word, paths reading its prefixes form a finitely branching tree, so the word belongs to $B_a$ if and only if every prefix labels some path. Hence failure of membership is open in the product topology. Equivalently, deleting vertices with no surviving outgoing edges to a fixed point leaves just the vertices with infinite continuations. We always perform this deletion.

Track after each prefix the tuple of reachable live subsets, one per answer. An empty component supplies a common answer on that entire cylinder. Stop expanding the tuple there. Call all remaining tuples unresolved. A reachable directed cycle among unresolved tuples gives a finite stem and a nonempty loop. Repeating the loop yields a stream belonging to every $B_a$ by the finite branching argument. Conversely any such stream induces an infinite path through unresolved tuples, so it yields a cycle.

If there is no such cycle the unresolved part is acyclic. Define the height of a resolved tuple as zero and that of an unresolved tuple as one plus the maximum successor height over all symbols. The initial height $h$ is the least length at which every prefix admits a common answer. Thus $h\sum_i c_i$ bounds the optimum. There are at most $\prod_a(2^{n_a}-1)$ unresolved tuples for live state counts $n_a$. This is an effective version of the compactness argument for these graphs.

## A finite horizon for optimality

Let $R$ be the Boolean adjacency relation of the disjoint union of the live graphs with labels forgotten. Compute the number $M$ of distinct powers $R^j$ starting at $j=0$ by stopping at the first repeated power. Every power then equals some $R^r$ with $0\le r<M$ since right multiplication by $R$ is deterministic.

**Gap compression.** At a node let $L$ be one plus the largest time already queried, or zero at the root. Suppose a winning continuation costs at most $b$. Set $d=\lfloor b/\min_i c_i\rfloor$. There is a winning continuation with exactly the same tree shape and costs whose new queries all have time strictly below
$$
L+M(2^d-1).
$$

Indeed, at most $2^d-1$ internal nodes remain. Sort the distinct times at least $L$ in the **whole continuation**, including both branches of every split. Write the gaps as the numbers of unused positions from $L$ to the first marked time and between consecutive marked times. Replace each gap length by a representative below $M$ having the same power of $R$. Each gap and its next marked time consume at most $M$ positions. Leave all earlier times unchanged.

To check a particular leaf and answer, start with that answer's live start set. Apply $R$ at each free position and the relation restricted to all bits fixed at that position at each constrained position. A time marked only on another branch is a free position on this path. After the last mark, a nonempty reachable subset is equivalent to existence of an infinite rejecting extension, by liveness. All replaced relation products agree. Every leaf therefore retains precisely its former valid answers. The common relabelling keeps each shared ancestor a single question regardless of branch.

At each recursive call first try every answer. If none works, try each unqueried affordable bit below the bound and require success on both children with the reduced budget. Repeated questions may be skipped because their values are already determined. Necessity follows from gap compression, and sufficiency follows by composing the child trees. Positive prices give termination. Searching budgets in increasing order up to the prefix bound yields the minimum. This bound can be enormous.

A safe shortcut detects vertices with self-loops for every symbol. Once a path enters any such vertex it can read every suffix. If no path avoids these vertices for $r$ steps, every rejection language is determined by the first $r$ symbols. Queries after that prefix can be fixed to a common arbitrary tail and pruned. The code uses this optional shortcut, which never treats the first sufficient prefix as a cutoff.

## Examples and implementation

For one sensor let the rejecting prefixes for **even** be 011 and 101, and for **odd** be 000 and 110. Any other prefix allows either answer. The first two bits determine a valid answer but neither alone suffices. Reading only the third bit attains the minimum price one. The tests also impose the parity bit at every time $2$ modulo $3$ with all other later positions arbitrary. This gives the same strict improvement with rejection languages depending on infinitely many coordinates.

Save the two listings as the indicated files beside the Universal Engine modules. The adapter uses the existing $ \texttt{Profile.from_tests} $ optimizer to tighten the initial upper bound when there are at most ten prefix bits. Call **streams.install()** before using the engine portfolio interface. The Boolean question is whether a valid tree fits the specified budget. The returned tree refers to bit $(t,i)$ by the decimal string for $kt+i$. Edge labels use the integer $\sum_i 2^i x_i$. The function **streams.verify** replays a tree against the graphs and reuses bounded search for the lower bound. On a conflict it directly checks the repeated loop. It does not constitute a formal verification of the implementation.

Run **python test_streams.py** for the examples and 180 deterministic finite comparisons. The latter generate finite unions of cylinders, where the ordinary finite optimizer is exact because later coordinates are completely unrestricted. They compare prices and impossibility, flip the reported Boolean answer to test rejection, and exercise JSON round trips.

## streams.py

```python
"""Exact random-access strategy synthesis on infinite bit streams."""
from functools import lru_cache
import engine


def require(ok):
    if not ok:
        raise ValueError("malformed stream game")


def layout(p):
    require(type(p) is dict and set(p) == {"kind", "costs", "reject", "budget"}
            and p["kind"] == "streams" and type(p["budget"]) is int and p["budget"] >= 0)
    c = p["costs"]
    require(type(c) is list and c and all(type(i) is int and i > 0 for i in c))
    bad = p["reject"]
    require(type(bad) is dict and bad and all(type(a) is str and a for a in bad))
    starts, edges, names, n = [], [], sorted(bad), 0
    for a in names:
        g = bad[a]
        require(type(g) is dict and set(g) == {"size", "start", "edges"})
        k = g["size"]
        require(type(k) is int and k >= 0 and type(g["start"]) is list and
                type(g["edges"]) is list and all(type(i) is int and 0 <= i < k for i in g["start"]))
        starts.append(frozenset(n+i for i in g["start"]))
        for e in g["edges"]:
            require(type(e) is list and len(e) == 3 and all(type(i) is int for i in e))
            i, bit, j = e
            require(0 <= i < k and 0 <= j < k and 0 <= bit < 1 << len(c))
            edges.append((n+i, bit, n+j))
        n += k
    live = set(range(n))
    while True:
        pre = {i for i, b, j in edges if j in live}
        if pre == live:
            break
        live = pre
    return c, names, tuple(s & live for s in starts), [(i,b,j) for i,b,j in edges if j in live], live


def recognizes(p):
    try:
        layout(p)
        return True
    except (ValueError, TypeError, KeyError):
        return False


def bounds(p):
    c, names, starts, edges, live = layout(p)
    return dict(law="closed rejection languages", sensors=len(c), answers=len(names),
                live_states=len(live), edges=len(edges))


class Game:
    def __init__(self, p):
        self.c, self.names, self.init, self.edges, self.live = layout(p)
        self.width = len(self.c)
        self.symbols = range(1 << self.width)

    def advance(self, state, mask=0, value=0):
        return tuple(frozenset(j for i,b,j in self.edges if i in s and b & mask == value)
                     for s in state)

    def coverage(self):
        """Prefix length or an ultimately periodic word rejecting every output."""
        seen = {}
        done = {}
        path = []
        def visit(s):
            if not all(s):
                return 0
            if s in done:
                return done[s]
            if s in seen:
                k = seen[s]
                return dict(stem=path[:k], loop=path[k:])
            seen[s] = len(path)
            best = 0
            for b in self.symbols:
                path.append(b)
                z = visit(self.advance(s, len(self.symbols)-1, b))
                path.pop()
                if type(z) is dict:
                    return z
                best = max(z+1, best)
            del seen[s]
            done[s] = best
            return best
        return visit(self.init)

    def powers(self):
        s = tuple(frozenset([i]) for i in sorted(self.live))
        seen = {}
        while s not in seen:
            seen[s] = len(seen)
            s = self.advance(s)
        return len(seen)

    def tail(self):
        """A sufficient test that no observation after a cutoff matters."""
        full = {i for i in self.live if
                {b for x,b,y in self.edges if x == y == i} == set(self.symbols)}
        active = self.live - full
        for h in range(len(self.live)+1):
            if not active:
                return h
            active = {j for i,b,j in self.edges if i in active and j not in full}
        return None

    def profile(self, h):
        """Restrict to times t < h. One world for each binary prefix."""
        n = h*self.width
        g = engine.Profile.from_tests([str(i) for i in range(n)], self.c*h, self.names)
        g.worlds = (1 << (1 << n))-1
        for w in range(1 << n):
            s = self.init
            for t in range(h):
                mask = len(self.symbols)-1
                s = self.advance(s, mask, (w >> (t*self.width)) & mask)
            for i in range(n):
                if (w >> i) & 1:
                    g.bits[i] |= 1 << w
            for a,x in zip(self.names, s):
                if not x:
                    g.ok[a] |= 1 << w
        return g

    def stop(self, marks):
        s = self.init
        t = 0
        for day, mask, v in marks:
            for _ in range(day-t):
                s = self.advance(s)
            s = self.advance(s,mask,v)
            t = day+1
        return next((a for a,x in zip(self.names,s) if not x), None)

    def marked(self, marks, i, b):
        day, k = divmod(i, self.width)
        table = {t:(m,v) for t,m,v in marks}
        mask, value = table.get(day, (0,0))
        require(not mask & (1<<k))
        table[day] = (mask | (1<<k), value | (b<<k))
        return tuple((t,*table[t]) for t in sorted(table))

    def search(self, bound, M):
        tail = self.tail()
        @lru_cache(None)
        def go(marks, cash):
            a = self.stop(marks)
            if a is not None:
                return {"return":a}
            d = cash//min(self.c)
            if d == 0:
                return None
            known = {t:m for t,m,v in marks}
            limit = max(known, default=-1)+1 + M*((1<<d)-1)
            if tail is not None:
                limit = min(limit, tail)
            for t in range(limit):
                for k,price in enumerate(self.c):
                    if price > cash or known.get(t,0) & (1<<k):
                        continue
                    i = t*self.width + k
                    lo = go(self.marked(marks,i,0),cash-price)
                    if lo is not None:
                        hi = go(self.marked(marks,i,1),cash-price)
                        if hi is not None:
                            return {"ask":str(i),"false":lo,"true":hi}
            return None
        return go((),bound)

    def replay(self, tree, marks=()):
        if "return" in tree:
            require(set(tree) == {"return"})
            a = tree["return"]
            require(a in self.names)
            s = self.init
            t = 0
            for day,mask,v in marks:
                for _ in range(day-t):
                    s = self.advance(s)
                s = self.advance(s, mask, v)
                t = day+1
            require(not s[self.names.index(a)])
            return 0
        require(set(tree) == {"ask","true","false"})
        i = int(tree["ask"])
        require(i >= 0 and str(i)==tree["ask"])
        return self.c[i%self.width]+max(self.replay(tree[key],self.marked(marks,i,b))
                                        for b,key in enumerate(["false","true"]))


def solve(p):
    if not recognizes(p):
        return None
    g = Game(p)
    h = g.coverage()
    if type(h) is dict:
        return dict(answer=False, conflict=h)
    M = g.powers()
    upper = h*sum(g.c)
    if h*g.width <= 10:
        r = g.profile(h).report()
        upper = r["minimum_worst_cost"]
    for price in range(upper+1):
        t = g.search(price,M)
        if t is not None:
            require(g.replay(t)==price)
            return dict(answer=price<=p["budget"], prefix=h, powers=M, price=price, tree=t)
    raise AssertionError("prefix bound failed")


def verify(p, result):
    try:
        require(type(result) is dict and type(result["answer"]) is bool)
        g = Game(p)
        if "conflict" in result:
            require(set(result)=={"conflict","answer"} and not result["answer"])
            witness = result["conflict"]
            require(type(witness) is dict and set(witness)=={"stem","loop"})
            require(type(witness["stem"]) is list and type(witness["loop"]) is list
                    and witness["loop"])
            s = g.init
            seen = set()
            for b in witness["stem"]:
                require(type(b) is int and b in g.symbols)
                s = g.advance(s,len(g.symbols)-1,b)
            while s not in seen:
                require(all(s))
                seen.add(s)
                for b in witness["loop"]:
                    require(type(b) is int and b in g.symbols)
                    s = g.advance(s,len(g.symbols)-1,b)
            return True
        require(set(result)=={"answer","prefix","powers","price","tree"})
        require(all(type(result[k]) is int for k in ("price","powers","prefix")))
        price = g.replay(result["tree"])
        M = g.powers()
        return (result["price"]==price and result["prefix"]==g.coverage() and
                result["powers"]==M and result["answer"]==(price<=p["budget"])
                and (price==0 or g.search(price-1,M) is None))
    except (ValueError, KeyError, IndexError, TypeError, ArithmeticError, RecursionError):
        return False


def install():
    import sys
    engine.MODULES["streams"] = sys.modules[__name__]
```

## test_streams.py

```python
"""Finite differential checks. Run beside streams.py and engine.py."""
from copy import deepcopy
from itertools import product
from random import Random
import json
import engine
import streams


def cylinders(words, sensors=1):
    # A branch for each forbidden prefix, followed by an unrestricted tail.
    edges, n = [], 1
    for w in words:
        i = 0
        for b in w:
            edges.append([i,b,n])
            i,n = n,n+1
        for b in range(1<<sensors):
            edges.append([i,b,i])
    return dict(size=n, start=[0], edges=edges)


def game(words, costs=(1,), budget=2):
    return dict(kind="streams", costs=list(costs), budget=budget,
                reject={a:cylinders(x,len(costs)) for a,x in words.items()})


def check(p):
    result = streams.solve(p)
    assert streams.verify(p, json.loads(json.dumps(result)))
    tampered = deepcopy(result)
    tampered["answer"] = not tampered["answer"]
    assert not streams.verify(p,tampered)
    return result


def examples():
    # Prefix parity is available as a single later bit.
    p = game({"even":[[0,1,1],[1,0,1]],"odd":[[0,0,0],[1,1,0]]},budget=1)
    r = check(p)
    assert (r["prefix"],r["price"],r["tree"]["ask"]) == (2,1,"2")
    assert streams.Game(p).profile(2).optimize()[0]==2
    assert not check(dict(p,budget=0))["answer"]
    streams.install()
    z = engine.solve(p)
    assert z["answer"] is True and engine.verify(p,z)
    yield r
    q = game({"a":[[0]],"b":[[0,1]]})
    q["reject"]["b"] = dict(size=2,start=[0],edges=[[0,0,1],[1,1,0]])
    r = check(q)
    assert "conflict" in r
    yield r
    # First channel tells the answer immediately at price 5. The cheap channel
    # tells it at time 2 and has either value at times 0 and 1.
    q = game({str(a):[[2*b+a,2*c,2*a] for b,c in product(range(2), repeat=2)]
              for a in range(2)}, costs=[5,1],budget=1)
    r = check(q)
    assert (r["price"], r["prefix"], r["tree"]["ask"]) == (1,1,"5")
    yield r
    # No tail cutoff. Positions congruent to 2 mod 3 repeat the initial parity,
    # while the other future positions remain arbitrary.
    p = game(dict(even=[[0,1],[1,0]],odd=[[0,0],[1,1]]),budget=1)
    for a,g in p["reject"].items():
        for j in (2,4):
            g["edges"] = [e for e in g["edges"] if e[0]!=j]
            g["edges"].append([j,int(a=="even"),5])
        g["edges"].extend([[5,0,6],[5,1,6],[6,0,2],[6,1,2]])
        g["size"] = 7
    g = streams.Game(p)
    assert g.tail() is None
    r = check(p)
    assert (r["price"],r["prefix"]) == (1,2)
    yield r
    # Two parity classes with common periodic tails require two probes, in spite
    # of arbitrarily late choices.
    for a,g in p["reject"].items():
        for e in g["edges"]:
            if e[0] in (2,4):
                e[1] = 0
    r = check(p)
    assert r["price"] == 2
    yield r
    # Three incompatible outputs. Every pair of worlds has a common answer.
    q = game(dict(a=[[0,0]], b=[[0,1]], c=[[1,0]]))
    assert check(q)["price"]==1
    assert check(game(dict(a=[], b=[[]])))["price"]==0


def differential():
    rng = Random(431)
    cases = 0
    for width,h,count in [(1,3,120),(2,2,60)]:
        words = list(product(range(1<<width),repeat=h))
        for i in range(count):
            bad = {str(k):[] for k in range(3)}
            for w in words:
                mask = rng.randrange(8 if i%3==0 else 7)
                for k in range(3):
                    if mask & (1<<k):
                        bad[str(k)].append(w)
            p = game(bad,costs=[1]*width,budget=rng.randrange(4))
            r = check(p)
            finite = streams.Game(p).profile(h).report()
            if "price" in r:
                assert r["price"] == finite["minimum_worst_cost"]
            else:
                assert finite["rating"]=="incomplete_contract"
            cases += 1
    return cases


if __name__ == "__main__":
    for r in examples():
        print(json.dumps(r,sort_keys=True))
    print(differential(),"finite comparisons passed")
```
