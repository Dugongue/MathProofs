# Recovering parity data with unknown vertex offsets

A graph with $k$ vertices carries arbitrary unknown offsets $z_i\in\mathbb F_2$. Each edge $e=ij$ costs $c_e\ge0$ and returns
$$u_e\cdot x+z_i+z_j,$$
where the secret $x$ has $n$ bits. Loops and parallel edges are permitted. Output any $a$ with $x+a\in E$ for a finite list $E$.

**Result.** The minimum adaptive worst-case cost is computable in
$$\max(2,k)^k s^{O(k+1+\log s)}\operatorname{poly}(k,n,\text{menu size}),\qquad s=\max(2,|E|).$$
For one bit and a singleton error set, a polynomial algorithm suffices for arbitrary $k$. These are informal proofs. The adapter reuses the affine-flat iterator and decoder of the parity solver. Offsets are never enumerated by the solver.

### From one transcript to a subspace

Consider the all-zero branch. Let $S$ be the span of its edge rows $(u_e,b_e)$ where $b_e$ is the binary incidence vector. The possible inputs on this branch form $S^\perp$. Its projection $H$ on secret coordinates satisfies $a+H\subseteq E$ for the answer on the branch. Conversely, if this holds, solve the readings for any consistent pair, then return its secret component shifted by $a$. Every two solutions differ by an element of $S^\perp$, so this fixed plan works everywhere.

Write $W$ for the offset projection of $S$. The connected components of the selected graph define a partition into $t$ blocks. Path sums give every pair vector in a block, and every edge has even parity there. Thus $W$ consists of the blockwise even vectors, of dimension $k-t$. The pure secret part of $S$ is $H^\perp\times\{0\}$, by double orthogonality. For $b\in W$, choose any $(u,b)\in S$ and restrict $u$ to $H$. This is a well-defined linear map $W\to H^*$ since differences at fixed $b$ annihilate $H$.

Choose one root per block. The root-to-vertex pair vectors for nonroots form a basis of $W$. Assign to each nonroot the image of this vector, and to each root zero. Denote those labels by $\phi_i$. Then $S$ is precisely the space of pairs with $b\in W$ and $u|_H=\sum_i b_i\phi_i$. Indeed each permitted fiber is a coset of $H^\perp$ and is attained in full. Its dimension as a space of pairs is $n-\dim H+k-t$.

### The algorithm

Enumerate fitting directions $H$ by the sparse parity algorithm. For each partition and each assignment of labels, keep edges within blocks satisfying $u_e|_H=\phi_i+\phi_j$. Greedily take independent full rows in increasing cost order. Require exactly $n-\dim H+k-t$ independent rows. This rank test forces the span to equal the prescribed space and suffices for recovery. Each price threshold has the maximum possible rank in the greedy prefix, hence that basis costs no more than any spanning menu. The preceding transcript argument proves optimality after minimizing over all candidates.

At most $\max(2,k)^k$ partitions arise and there are at most $|E|^{k-t}$ labelings for a fitting direction, since $2^{\dim H}\le |E|$. Empty $E$ immediately fails. The sparse parity bound gives the remaining factor.

### One bit

A singleton error requires $(1,0)$ in the span. A representing edge subset has even degrees and odd total secret coefficient. Decompose it into closed trails. One is odd and costs no more than the whole subset. In the graph on pairs $(i,d)$ with $d$ a bit, an edge changes $d$ by its coefficient. Minimize the path cost from $(i,0)$ to $(i,1)$ over starting vertices by Dijkstra's algorithm. Each such path gives a representing subset by keeping edges used an odd number of times. Its price cannot increase. Thus the cheapest path gives the exact optimum. XOR the chosen readings and the unique admissible error to decode.

### Examples and usage

For a 500-cycle of unit edges with a single nonzero secret coefficient, every edge is needed. For a 256-bit secret, place each unit coordinate reading on the same vertex pair at unit cost. Give that pair a direct offset reading of cost 4 or a two-edge zero-label path of total cost 2 through a third vertex. With $E=\{4,5,6,7\}$ one can omit the lowest two coordinates. Each of the remaining 254 coordinates must be read. Without a direct or indirect offset reading one can flip every secret bit and one endpoint offset while preserving those readings, adjusting the third offset to preserve any one path edge. Thus price 256 is optimal.

Install parity_errors.py from the parity listing first. Run `python test_offset_graph.py` after extraction. The tests passed 701 comparisons with the full adaptive Engine, checking all possible inputs in each feasible small case. They include a separate comparison with the general algorithm for the one-bit specialization and both large examples above. The verifier replays optimization.

Call `offset_graph.register()` to add the offset_graph atom. Inputs specify dimension, vertices, errors, budget and edges as lists of two zero-based vertices, one integer coefficient mask and a nonnegative integer price. The budget tests the internal minimum. Outer Engine queries pay their separate portfolio costs. The plan uses zero-based edge indices, and decode takes readings in that order.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Offsets.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Offsets.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## offset_graph.py

~~~python
"""Adaptive parity planning in the presence of unknown vertex offsets."""
from itertools import product
from heapq import heappush, heappop
import engine
import parity_errors as pe


def recognizes(p):
    if type(p) is not dict or set(p) != {"kind", "vertices", "dimension", "edges",
                                         "errors", "budget"}:
        return False
    k, n = p["vertices"], p["dimension"]
    return (p["kind"] == "offset_graph" and pe.natural(k) and pe.natural(n)
            and pe.natural(p["budget"]) and type(p["edges"]) is list
            and type(p["errors"]) is list
            and all(pe.natural(x) and x.bit_length() <= n for x in p["errors"])
            and all(type(e) is list and len(e) == 4 and all(map(pe.natural, e))
                    and max(e[:2]) < k and e[2].bit_length() <= n for e in p["edges"]))


def bounds(p):
    return dict(law="graphic span and syndrome potentials", vertices=p["vertices"],
                dimension=p["dimension"], edges=len(p["edges"]))


def partitions(k):
    """Represent each block by the smallest vertex it contains."""
    stack = [()]
    while stack:
        a = stack.pop()
        if len(a) == k:
            yield a
        else:
            stack.extend(a+(j,) for j in sorted(set(a) | {len(a)}))


def row(e, n):
    i, j, u, _ = e
    return u ^ (((1 << i) ^ (1 << j)) << n)


def odd_cycle(p):
    """Shortest path between two lifts of one vertex, over all vertices."""
    n, es, best = p["vertices"], p["edges"], None
    adj = [[] for _ in range(n)]
    for i, (x, y, u, c) in enumerate(es):
        adj[x].append((y, u, c, i))
        adj[y].append((x, u, c, i))
    for x in range(n):
        queue = [(0, x, 0, -1, -1, -1)]
        parent = {}
        while queue:
            cost, y, bit, prev, old, edge = heappop(queue)
            if (y, bit) in parent:
                continue
            parent[y, bit] = prev, old, edge
            if y == x and bit:
                if best is None or cost < best["cost"]:
                    chosen = set()
                    while (y, bit) != (x, 0):
                        y, bit, edge = parent[y, bit]
                        chosen.symmetric_difference_update({edge})
                    best = dict(cost=sum(es[i][3] for i in chosen),
                                queries=sorted(chosen), shift=p["errors"][0], cycle=True)
                break
            for z, u, c, i in adj[y]:
                heappush(queue, (cost+c, z, bit^u, y, bit, i))
    return best


def general(p):
    n, k, es = p["dimension"], p["vertices"], p["edges"]
    order = sorted(range(len(es)), key=lambda i: es[i][3])
    best = None
    for H, a in pe.flats(set(p["errors"])):
        labels = [sum(pe.bit(u, h) << j for j, h in enumerate(H)) for _, _, u, _ in es]
        for blocks in partitions(k):
            free = [x for x in range(k) if blocks[x] != x]
            target = n - len(H) + len(free)
            if target > len(es):
                continue
            for values in product(range(1 << len(H)), repeat=len(free)):
                phi = [0]*k
                for x, v in zip(free, values):
                    phi[x] = v
                basis, chosen, cost = {}, [], 0
                for i in order:
                    x, y, u, c = es[i]
                    if blocks[x] != blocks[y] or labels[i] != phi[x] ^ phi[y]:
                        continue
                    z = row(es[i], n)
                    while z:
                        j = z.bit_length()
                        if j not in basis:
                            basis[j] = z
                            chosen.append(i)
                            cost += c
                            break
                        z ^= basis[j]
                if len(basis) == target and (best is None or cost < best["cost"]):
                    best = dict(cost=cost, queries=chosen, shift=a)
    return best


def solve(p):
    if not recognizes(p):
        raise ValueError("invalid offset graph")
    one = p["dimension"] == 1 and len(set(p["errors"])) == 1
    w = odd_cycle(p) if one else general(p)
    return dict(answer=w is not None and w["cost"] <= p["budget"], optimum=w)


def decode(p, plan, observations):
    n = p["dimension"]
    if plan.get("cycle"):
        if len(observations) != len(plan["queries"]) or any(
                type(y) is not int or y not in (0, 1) for y in observations):
            raise ValueError("bad readings")
        return plan["shift"] ^ (sum(observations) & 1)
    tests = [[row(e, n), e[3]] for e in p["edges"]]
    return pe.decode({"tests": tests}, plan, observations) & ((1 << n) - 1)


def verify(p, r):
    try:
        return recognizes(p) and engine.canonical(solve(p)) == engine.canonical(r)
    except (KeyError, ValueError, TypeError, IndexError):
        return False


def register():
    import sys
    engine.MODULES["offset_graph"] = sys.modules[__name__]


if __name__ == "__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_offset_graph.py

~~~python
from random import Random
import engine
import offset_graph as og
import parity_errors as pe


def problem(n, k, edges, errors, budget=2):
    return dict(kind="offset_graph", dimension=n, vertices=k, edges=edges,
                errors=errors, budget=budget)


def check(p):
    n, k, es = p["dimension"], p["vertices"], p["edges"]
    worlds = range(1 << (n+k))
    game = engine.Profile.from_tests(list(map(str,range(len(es)))), [e[3] for e in es],
                                     list(map(str,range(1 << n))))
    game.worlds = (1 << len(worlds))-1
    game.bits = [sum(1 << x for x in worlds if pe.bit(og.row(e, n), x)) for e in es]
    game.ok = {str(a):sum(1 << x for x in worlds if (x % (1<<n)) ^ a in p["errors"])
               for a in range(1 << n)}
    optimum = None
    if game.cell_failure(game.available) is None:
        optimum, tree = game.optimize()
        assert game.check_plan(tree, game.worlds) == optimum
    result = og.solve(p)
    assert og.verify(p, result)
    assert not og.verify(p, dict(result, answer=not result["answer"]))
    assert result["answer"] == (optimum is not None and optimum <= p["budget"])
    for w in [result["optimum"], og.general(p)]:
        assert (w and w["cost"]) == optimum
        if w:
            for x in worlds:
                y = [pe.bit(og.row(es[i],n),x) for i in w["queries"]]
                assert (x % (1<<n)) ^ og.decode(p, w, y) in p["errors"]


if __name__ == "__main__":
    og.register()
    rng = Random(354)
    check(problem(0,0,[],[0]))
    for i in range(700):
        k = rng.randrange(1,5)
        n = 1 if i < 300 else rng.randrange(4)
        es = [[rng.randrange(k),rng.randrange(k),rng.randrange(1<<n),rng.randrange(6)]
              for _ in range(rng.randrange(10))]
        errs = [rng.randrange(2)] if i < 300 else [
            x for x in range(1<<n) if rng.randrange(2)]
        check(problem(n,k,es,errs))
    cycle = problem(1,500,[[i,(i+1)%500,int(i==0),1] for i in range(500)], [0], 500)
    assert og.solve(cycle)["optimum"]["cost"] == 500
    p = problem(256,3,[[0,1,1<<i,1] for i in range(256)]+[[0,1,0,4],[1,2,0,1],[2,0,0,1]],
                [4,5,6,7],256)
    assert og.solve(p)["optimum"]["cost"] == 256
    assert engine.verify(p,engine.solve(p))
    print("701 adaptive comparisons passed. Cycle 500 and offset example 256 passed.")
~~~
