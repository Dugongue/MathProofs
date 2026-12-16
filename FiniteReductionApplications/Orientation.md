# Two reductions for Steiner Orientation

Tesshu Hanaka, Michael Lampis, Nikolaos Melissinos, Edouard Nemery, Hirotaka Ono and Manolis Vasilakis ask in [Structural Parameters for Steiner Orientation, §9](https://arxiv.org/pdf/2507.21445#page=13) whether deleting one vertex to get a forest suffices for tractability and whether the base 64 in their arc bound can be improved.

**Theorem 1.** After preprocessing, suppose deleting $r$ leaves a forest. Let $b$ be the maximum, over trees of this forest, of the number of undirected edges between the tree and $r$ (zero for an empty forest). There is a $2^b N^{O(1)}$ algorithm. In particular this gives polynomial time if $b$ is bounded or logarithmic, even with arbitrarily many prescribed arcs at the root. This is a partial result for the first question.

**Theorem 2.** With $a$ prescribed arcs the problem reduces to at most $18^a$ polynomial-size 2-SAT instances in $18^a N^{O(1)}$ time, for input length $N$.

A mixed graph has prescribed arcs and undirected edges. Orient the latter to realize every ordered demand by a directed path, allowing length zero. The structural parameters ignore directions and exclude demands.

## Preprocessing

As in §2.1 of the paper, contract cycles orientable cyclically respecting the arcs. Project demands, discard loops and trivial demands, and retain parallel links, allowing cycles of two distinct links. Solutions project to walks. In reverse, orient the contracted cycle cyclically so every entrance can reach every exit. This preserves feasibility and the one-vertex deletion property by taking the image of the deletion vertex or contracting within a forest. It never increases the arc count.

Check undirected edges for a cycle, then for each arc search from its head back to its tail without it, allowing both directions of undirected edges. Repeat contraction to exhaustion. Merge parallel arcs pointing the same way. Call the resulting graph mixed acyclic. Prescribing additional directions preserves mixed acyclicity.

## One deletion vertex

Find a vertex $r$ whose deletion leaves a forest by trying all vertices, handling the empty instance separately. For each component $C$ of the forest solve a separate instance on $C\cup\{r\}$ with all its links. Keep demands internal to this piece. Split each demand between distinct components at $r$, assigning one part to each piece. These tests are independent. A simple path between components must use $r$, and a simple path internal to a piece cannot leave and reenter it.

In each piece, enumerate the orientations of its undirected edges at $r$. Now all links at $r$ are arcs. The number of trials **adds** across pieces. Each component of the tree after deleting its prescribed arcs contributes at most one undirected edge at $r$, by mixed acyclicity. The number can be unbounded for the whole tree. For instance take a star with all arcs going from its center to its leaves and add an undirected edge from every leaf to $r$.

In a trial, temporarily allow remaining undirected edges in both directions. Let $I$ be the vertices other than $r$ that can reach $r$ and $O$ those reachable from $r$. They are disjoint. An intersection would give a closed walk through an arc incident with $r$. Following that arc and a shortest return gives a mixed cycle. Furthermore there is one orientation realizing all these potential connections at once. For every vertex of $I$ select a step decreasing distance to $r$, and for every vertex of $O$ a predecessor decreasing distance from $r$. All internal steps stay within their respective sets. Two selections in one set cannot require opposite directions because of strict distance decrease.

Use the following propagation rule until it stops.

1. Compute $I,O$ for the current partially oriented graph. A demand $(s,t)$ can use the root if $s\in I\cup\{r\}$ and $t\in O\cup\{r\}$. Leave such demands pending.
2. For every other pending demand, any solution must use the unique tree path from $s$ to $t$ avoiding $r$. Reject the trial if either endpoint is the root or a direction conflicts. Otherwise prescribe the whole path and discharge this demand.
3. If nothing was discharged in this pass, realize both distance systems simultaneously, and orient unused edges arbitrarily. Accept.

Every discharged demand remains satisfied. Every prescription was forced in the trial, because prescribing directions cannot create new potential paths. At termination all pending demands are realized through the root. This proves both directions. With $k$ demands there are at most $k+1$ passes in a piece, each using two searches and at most $k$ tree paths.

## Fewer guesses per arc

Work componentwise, rejecting demands between components. After cycle contraction remove a leaf by forcing the direction of its only link for each incident nontrivial demand, rejecting conflicts, and transferring the leaf endpoint of each demand to its neighbor. A leaf cannot be internal to a simple path, which proves the rule in both directions. Remove isolated vertices after checking demands.

In a remaining connected component with $a'$ arcs, take as hubs the vertices of degree at least three. If every degree is two, declare one vertex a hub. Partition the graph into chains between hubs, with all internal vertices of degree two. A chain can start and end at the same hub. Write $h$ for the number of hubs. When some degree exceeds two, the undirected forest bound gives
$$
h\le \sum_v(\deg(v)-2)=2(|E|+a'-|V|)\le 2a'-2.
$$
Here $E$ consists only of undirected edges. In a cycle component $a'\ge1$ and $h=1$. Chains with no arc form a forest on the hubs after suppression, so their number $p$ is at most $h-1\le 2a'$. The number $q$ of other chains is at most $a'$ by disjointness.

For each chain guess either **unused for through travel** or one full traversal direction compatible with every arc. The unused option promises nothing and imposes no constraint. The number of tuples is at most $3^p2^q\le18^{a'}$. A loop chain needs only the unused option. For each promised traversal prescribe every edge on it. Compute reflexive transitive reachability $R$ on the hubs using the promised directed links.

Give each undirected edge one Boolean variable representing its direction. Prescriptions are unit clauses. For each demand between distinct vertices proceed as follows.

* If both endpoints are interior to the same chain, order the chain so the source comes first. A simple path either takes the direct segment or goes from the source to the left hub and from the right hub to the target with a hub path in between. Use one Boolean to select the alternative. Permit the second option only if the left hub reaches the right hub in $R$. For a loop the two hub names agree.
* Otherwise a source interior to a chain chooses one of its ends to exit by, and a target interior to a chain chooses one end to enter by. Each choice uses one Boolean. A hub terminal simply uses itself, with no choice. Forbid each pair of choices for which the exit does not reach the entrance in $R$.

A forbidden pair is a binary clause, with constants for fixed choices. For each selected segment, require each of its edges to point along it by an implication from the choice literal. Opposing arcs simply forbid the choice. This uses only 2-SAT, with linear clause count in the sum of the lengths of the segments considered plus the numbers of demands and links. For example, one may use one signed variable index per edge and per choice, writing $(-i,j)$ for implication from $i$ to $j$.

In a satisfying assignment the required segments concatenate with promised traversals to form a directed walk. Even if segments overlap, a directed walk suffices. Conversely, from a feasible orientation promise **all** fully directed nonloop chains in their actual directions. A simple path between hubs traverses whole chains, because interior degrees are two. Thus the middle part of every chosen simple witness path is recognized by $R$. Within one chain a simple detour must leave and return through opposite ends, since the other exits would pass a terminal twice. Hence all choices and edge directions satisfy the clauses. This also explains why no constraint forbidding accidental through travel is needed.

A conjunction of all component formulas for each tuple of guesses gives the claimed bound since the remaining arc counts sum to at most $a$. Each formula is decidable by the usual implication graph test, rejecting exactly when a literal and its complement lie in one strongly connected component. The argument leaves the separate pathwidth-two question and optimal exponential base undetermined.


## Small tests of the two reductions

This optional test uses Python 3.11, NetworkX 3.2.1 and the Python modules
from UniversalEngineReductions, with the latter on the module path.
It compares the two reduction steps against enumeration of all orientations.
Inputs have already passed the mixed-cycle filter. The first family has one
tree plus the root. The second has three chains between two hubs and one
returning chain. The counts in the tested environment were 844 and 360.
These tests illustrate the proofs and do not exhaust all input graphs.

```python
from itertools import product
from random import Random
import networkx as nx
import routes


def potential(vertices, edges, arcs):
    g = nx.DiGraph()
    g.add_nodes_from(vertices)
    g.add_edges_from(arcs)
    g.add_edges_from(edges)
    g.add_edges_from((v,u) for u,v in edges)
    return g


def brute(vertices, edges, arcs, demands):
    for signs in product((1,-1), repeat=len(edges)):
        g = potential(vertices, [], arcs + [e[::sign] for e,sign in zip(edges,signs)])
        if all(nx.has_path(g,s,t) for s,t in demands):
            return True
    return False


def trial(tree, edges, arcs, demands):
    fixed = set(arcs)
    while True:
        free = [(u,v) for u,v in edges if (u,v) not in fixed and (v,u) not in fixed]
        g = potential([0,*tree], free, fixed)
        incoming, outgoing = nx.ancestors(g,0), nx.descendants(g,0)
        assert not (incoming & outgoing)
        force = [(s,t) for s,t in demands if s not in incoming|{0} or t not in outgoing|{0}]
        if not force:
            return True
        for s,t in force:
            if not s or not t:
                return False
            path = nx.shortest_path(tree,s,t)
            for u,v in zip(path,path[1:]):
                if (v,u) in fixed:
                    return False
                fixed.add((u,v))
        demands = [d for d in demands if d not in force]


def chains_sat(chains, edges, arcs, demands):
    hubs = {c[i] for c in chains for i in (0,-1)}
    interior = {x:c for c in chains for x in c[1:-1]}
    numbers = {e:i for i,e in enumerate(edges+arcs,1)}
    numbers.update({(v,u):-i for (u,v),i in list(numbers.items())})

    def segment(c,i,j):
        step = 1 if j >= i else -1
        return [numbers[c[k],c[k+step]] for k in range(i,j,step)]

    modes = []
    for c in chains:
        possible = [None]
        if c[0]!=c[-1]:
            for p in (c,c[::-1]):
                if all((v,u) not in arcs for u,v in zip(p,p[1:])):
                    possible.append(p)
        modes.append(possible)

    for choice in product(*modes):
        n = len(edges)+len(arcs)
        clauses = [[numbers[a]] for a in arcs]
        g = nx.DiGraph()
        g.add_nodes_from(hubs)
        for c in choice:
            if c:
                g.add_edge(c[0],c[-1])
                clauses.extend([x] for x in segment(c,0,len(c)-1))

        def select(v, exit_side):
            nonlocal n
            if v in hubs:
                return [(v,[])]
            n += 1
            c = interior[v]
            i = c.index(v)
            for j,literal in [(0,n),(len(c)-1,-n)]:
                path = segment(c,i,j) if exit_side else segment(c,j,i)
                clauses.extend([-literal,x] for x in path)
            return [(c[0],[-n]),(c[-1],[n])]

        for s,t in demands:
            if s in interior and interior[s] is interior.get(t):
                c = interior[s]
                if c.index(s)>c.index(t):
                    c = c[::-1]
                i,j = c.index(s),c.index(t)
                n += 1
                clauses.extend([-n,x] for x in segment(c,i,j))
                clauses.extend([n,x] for x in segment(c,i,0)+segment(c,len(c)-1,j))
                if not nx.has_path(g,c[0],c[-1]):
                    clauses.append([n])
            else:
                for (u,left),(v,right) in product(select(s,True),select(t,False)):
                    if not nx.has_path(g,u,v):
                        clauses.append(left+right)
        p = dict(kind="cnf", n=n, clauses=clauses)
        assert routes.plan(p)["sat"]["algorithm"]=="2sat"
        if routes.solve(p)["answer"]:
            return True
    return False

rng = Random(1907)
apex = chain = 0
for _ in range(1500):
    n = rng.randrange(3,9)
    tree = nx.Graph()
    tree.add_nodes_from(range(1,n))
    tree.add_edges_from((i,rng.randrange(1,i)) for i in range(2,n))
    links = list(tree.edges()) + [(0,i) for i in range(1,n) if rng.randrange(2)]
    for mode in (0,1):
        if mode:
            chains = [[0,2,1],[0,3,4,1],[0,5,6,1],[0,7,8,0]]
            links = [(u,v) for c in chains for u,v in zip(c,c[1:])]
            n = 9
        edges, arcs = [], []
        for e in links:
            if rng.randrange(3):
                arcs.append(e[::rng.choice([1,-1])])
            else:
                edges.append(e)
        g = potential(range(n),edges,arcs)
        if not nx.is_forest(potential(range(n),edges,[]).to_undirected()):
            continue
        if any(nx.has_path(g,v,u) for u,v in arcs):
            continue
        pairs = [(u,v) for u in g for v in g if u!=v and nx.has_path(g,u,v)]
        demands = rng.sample(pairs,min(len(pairs),rng.randint(1,6)))
        expected = brute(range(n),edges,arcs,demands)
        if mode:
            result = chains_sat(chains,edges,arcs,demands)
            chain += 1
        else:
            root = [e for e in edges if 0 in e]
            free = [e for e in edges if 0 not in e]
            result = any(trial(tree,free,arcs+[e[::s] for e,s in zip(root,signs)],demands)
                         for signs in product((1,-1),repeat=len(root)))
            apex += 1
        assert expected == result, (links,arcs,demands)
print("apex trials",apex,"chain trials",chain)
```
