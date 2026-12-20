# Exactly which frontiers occur for grouped tensor powers?

Take a finite list of nonempty Boolean support relations $R_i$ on finite site alphabets. Each uses its own port at each incident site. For inventory $x$ take $x_i$ independent copies of each relation and group all ports at a site into a joint index. A supported configuration satisfies all copies. The empty product has a single configuration. Equivalently use Boolean Kronecker products with arbitrary joint vector entries at each site. Missing indices are padded by trivial one-element alphabets.

Use [the scalar and set language](Frontier.md) with a separate vector type per site. Its tensor operation takes the union over supported configurations of the sumsets of their selected entries, one per site. It may be evaluated repeatedly. A pin has a common integer interval on a chosen subset of one site's indices and empty elsewhere. No other views of the vector are given. Compare outputs by inclusion, allowing scalar set variables for intermediate results.

## Classification of all copy inventories

Partition the factors into individually activating $H$, nonrectangular individually decidable $D$, and rectangular $L$. Rectangular means a Cartesian product of unary supports. Write $e_i$ for a unit vector and $\mathbf1_E$ for the indicator of a subset.

**Theorem.** The complete list of minimal activating inventories is exactly

$$
\{e_i:i\in H\}\ \cup\ \{2e_i:i\in D\}\ \cup\
\{\mathbf1_E:E\in\mathcal C\},
$$

where $\mathcal C$ is an antichain of subsets of $D$ of size at least two. Conversely **every** such partition and antichain is realizable, even with binary ports. Thus the inventory only needs coordinates zero, one and two for the activation test.

## A decision algorithm for one support

For each site and index $i$ write $N(i)$ for its completing tuples on the other sites. Check two conditions.

1. Every nonempty restriction to a product of subsets is connected under changes of a single site.
2. Whenever $c\in N(i)\cap N(j)$ there is a $k$ with $c\in N(k)\subseteq N(i)\cap N(j)$.

If both hold, a solution can be replaced by bounded unions of intervals. In each variable fill each nonempty entry's hull. For every pair of originally nonempty entries and every common context put the interval hull of their union into a refining entry $k$ as well. Leave pins fixed. Use the original data throughout. Each new output lies within its old hull since every new summand is bounded above and below by old summands on indices that can replace it in any context. Conversely in the box of nonempty indices follow a supported path between two extremal sums. Change exponents one at a time. Every intervening sum for each move is supplied by refinement at that context, or by the common pin interval. Thus every output becomes exactly its old interval hull. Scalar set variables are filled likewise. The number of intervals per entry is bounded in terms of the fixed support, so interval endpoints, sums, inclusions and extrema translate into Presburger arithmetic. This also works uniformly for free scalar parameters.

If connectivity fails, choose a closest pair from different components. The box spanned by their indices contains just those two supported tuples, since a proper hybrid would be closer to an endpoint in a different component. In a differing slot use an unknown vector and probe each complementary index tuple in this box via singleton pins of exponent zero. Set the two endpoint reads to $A,B$ and all others empty. Their complementary contexts differ since the distance is at least two. Pin the whole complementary box to read $A\cup B$. Conversely placing $A,B$ on the endpoint indices and zero elsewhere realizes the probes.

If refinement fails at $i,j,c$, probe a variable vector against every complementary tuple. Force empty reads outside $N(i)\cup N(j)$ and require reads exclusive to $i,j$ contained in $A,B$ respectively. The read at $c$ is contained in $A\cup B$ since each contributing index must appear in an exclusive probe or be a refinement. Conversely its value can equal the union by placing $A,B$ on $i,j$. Thus arbitrary containment in a union is definable, and equality follows by the reverse containments. Either failure activates multiplication via [the progression proof](Frontier.md).

## Why no higher multiplicity is minimal

An obstruction survives adding factors. Freeze their ports at any allowed tuples in the witnessing box. For a refinement failure, neighborhoods are products on independent ports, and any joint refinement at a supported context projects to one in the original factor. Rectangular factors add independent unary filters and duplicate indices. They cannot introduce failure: project each restricted site's surviving indices onto its old coordinates, lift paths choosing arbitrary available copies, and lift a refinement with any productive duplicate.

Any connected nonrectangular relation contains a triangle on two sites with the others fixed. Otherwise all length-two paths changing two distinct sites admit the fourth corner, so consecutive changes on distinct sites can be commuted. In a path between two tuples, move the changes of any chosen site subset first. This realizes every hybrid, forcing rectangularity. On a triangle label the missing pair $11$. In the grouped square restrict both active sites to joint choices $01,10$. Only opposite choices survive, giving disconnection. This proves the necessary form of the frontier. An algorithm tests each singleton, then all squarefree subsets of $D$, retaining minimal failures.

## Realizing every antichain with one factor per resource

For each $E\in\mathcal C$ make a distinct cycle in a multigraph whose **edges** are labeled by the distinct resources in $E$ in cyclic order. A two-element set gives two parallel edges on two sites. Even when labels recur across different cycles their sites are disjoint. A label $i$ is represented by one factor, containing the two binary ports of each edge labeled $i$. For every such edge introduce a separate private binary selector site in that factor. Impose the local rules

* at most one selector is high,
* when an edge's selector is high its two ports cannot both be high.

These relations are downward closed in all their bits. Every box has a least choice if it has a supported tuple, and supported choices can descend one coordinate at a time. Each binary site's neighborhoods are nested. The factors are also nonrectangular since selecting one edge exposes a triangle. A label in $D$ belonging to no cycle gets a private triangle. Give labels in $H$ private two-entry diagonal matrices and labels in $L$ private rectangles.

If a squarefree selected subset contains $E$, switch on that edge at each label in $E$. At every cycle site keep the complementary choices of its two ports. Each site puts one high bit on one of its incident edges. No edge can receive two, so all receive exactly one. There are two orientations and they cannot be joined by a one-site move. Freeze other indices consistently.

Conversely suppose no full cycle is selected and no individually activating factor is used. Refinement holds: at a common context choose at each component port the narrower incident neighborhood and assemble these choices into a joint index. For connectivity, suppose a closest pair from different components gives a box with just two supported endpoints. Private selectors cannot differ, because lowering one at its high endpoint preserves support and produces a proper hybrid. With selectors fixed each factor imposes at most one triangular edge. Thus these edges form a forest inside the disjoint cycles, plus possible isolated triangles. All other ports impose at most unary filters.

A forest of triangles has connected solutions under arbitrary lists at the sites. Remove a leaf and filter its neighbor's list to choices admitting a leaf extension. Lift a path in the smaller forest. Before each neighbor change put the leaf at a common compatible choice, which exists because the old and new nonempty leaf lists are nested by the triangle relation. Adjust the leaf at the end. Isolated sites are free within their lists. This contradicts the two-endpoint box and proves sufficiency.

## Repair costs and computational complexity

For nonnegative per-copy deletion costs, first remove every copy of $H$ and all but one available copy of each member of $D$. On the remaining set delete a minimum-weight transversal of the contained members of $\mathcal C$. This is exact, including zero costs. Members of $L$ do not matter. The minimum purchase cost follows by the positive-part formula in [the frontier calculus](Frontier.md).

Deciding whether a given number of deletions suffices is already NP-hard on the explicit selector family. Take the edge sets of a graph as the antichain and one copy per vertex. Repair is exactly vertex cover. For graphs of maximum degree three this uses at most nine binary sites per factor, hence tables of at most 512 entries. Each shared site meets only two factors. This is a reduction for optimizing the resource inventory. The activated arithmetic problems themselves are undecidable.
## A finite algorithm for the universal engine

Use an ordered pair of supported local tuples per factor copy. Record the sites that change and the subset blocked when changing that site alone from the first tuple toward the second. A nonempty union of changed sites equal to the union of blocked sites is exactly a disconnected-box witness. Indeed the first grouped endpoint is isolated in the box of the two joint choices at each site. Conversely two closest endpoints from different components give such records. Neighborhood refinement holds for the grouped product exactly when it holds for every factor by the product description above.

The Python reference implementation below uses only standard library operations. Each support is a nonempty list of equal-length tuples, with a common site order throughout. Pad missing sites by a constant. It computes the minimal activating inventories and returns all Pareto-minimal additions and deletions. A zero move means the requested status already holds. An empty list means it is impossible. This exhaustive implementation is intended for small systems.

```python
from itertools import combinations, product

def minimal(points):
    points = set(points)
    return sorted(p for p in points if not any(
        q != p and all(a <= b for a,b in zip(q,p)) for q in points))

def transitions(frontier, stock):
    buys = minimal(tuple(max(0,a-b) for a,b in zip(f,stock))
                   for f in frontier)
    repairs = [tuple(0 for b in stock)]
    for f in frontier:
        if any(a>b for a,b in zip(f,stock)):
            continue
        repairs = minimal(
            tuple(max(r,b-a+1) if i==j else r
                  for j,(r,b) in enumerate(zip(old,stock)))
            for old in repairs for i,a in enumerate(f) if a)
    return buys, repairs

def records(rows):
    # Coordinates are sites. A tuple is one supported configuration.
    if not rows:
        raise ValueError("Factors must have nonempty support")
    for i in range(len(rows[0])):
        contexts = {}
        for p in rows:
            contexts.setdefault(p[i],set()).add(p[:i]+p[i+1:])
        for a,b in combinations(contexts.values(),2):
            meet = a & b
            if any(not any(c in v and v <= meet for v in contexts.values())
                   for c in meet):
                return None
    allowed = set(rows)
    result = set()
    for p,q in product(rows,repeat=2):
        change = frozenset(i for i in range(len(p)) if p[i]!=q[i])
        block = frozenset(i for i in change
                          if p[:i]+(q[i],)+p[i+1:] not in allowed)
        result.add((change,block))
    return result

def activates(factors):
    if any(f is None for f in factors):
        return True
    for assignment in product(*factors):
        change = set().union(*(p[0] for p in assignment))
        block = set().union(*(p[1] for p in assignment))
        if change and change==block:
            return True
    return False

def tensor_frontier(supports):
    # Use common site order, padding missing sites by a constant.
    n = len(supports)
    tests = [records(rows) for rows in supports]
    answers = []
    for size in range(1,n+1):
        for subset in combinations(range(n),size):
            if activates([tests[i] for i in subset]):
                answers.append(tuple(int(i in subset) for i in range(n)))
    for i,f in enumerate(tests):
        if activates([f,f]):
            answers.append(tuple(2*int(i==j) for j in range(n)))
    return minimal(answers)

def edge(i,j):
    return [tuple(int(k==v) for k in range(3)) for v in (-1,i,j)]

F = tensor_frontier([edge(0,1),edge(1,2),edge(2,0)])
assert F == [(0,0,2),(0,2,0),(1,1,1),(2,0,0)]
assert transitions(F,(1,1,0))[0] == [(0,0,1),(0,1,0),(1,0,0)]
assert transitions(F,(2,1,1))[1] == [(1,0,1),(1,1,0),(2,0,0)]
```
