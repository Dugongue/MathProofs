# Routing a prescribed matching through even cycles

[ProofAtlas 429](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether every finite bridgeless cubic graph has a list of six perfect matchings covering every edge twice. We give a sufficient condition, a sharp local limitation of the method and an exact extension algorithm. The full conjecture remains open.

Fix a perfect matching $M$ of a loopless cubic multigraph. Its complement consists of cycles called rims. Index the six matchings by $0,1,2,3,4,5$ and prescribe matching 5 to be $M$. Each edge carries the two indices using it. At each vertex these three pairs must partition the six indices, a condition also sufficient for a cover. The edge of $M$ carries 5 and one partner from $D=\{0,1,2,3,4\}$. List the partners at successive vertices of a rim as a cyclic word.

## The exact limit of independent labels

**Theorem 1.** Write a variable at each vertex of an even rim. Several vertices may use the same variable. Every assignment of partners to the variables extends around the rim if and only if

* every maximal cyclic run of identical variables has even length, and
* at most three different variables occur.

In particular, if each variable occurs twice, the only universal wirings are adjacent pairs on rims of lengths 2, 4 and 6. For a constant word the single run has the full rim length.

**Proof.** For any partner $a$ used on the rim, the vertices outside its occurrence set must be matched in pairs along the rim by matching $a$. Thus the gaps in vertex indices between consecutive occurrences are odd. Give a selected variable value 0 and all others value 1. A maximal run of the selected variable between successive ones must have even length. This tests every run, unless the word is constant.

Split the runs into adjacent pairs. Suppose the preceding rim edge carries $P$, a two-element subset of $D$. At a vertex with partner $a$ one needs $a\notin P$, and the outgoing pair is forced to be $D\setminus(P\cup\{a\})$. Repeating $a$ restores $P$. Consequently the same pair $P$ occurs on every edge between successive blocks of two vertices. If the actual word uses $d$ partners, the number of completions is exactly

$$\binom{5-d}{2}.$$

Every two-element subset of the unused colors works. Four variables can be given four distinct values, precluding extension. Three or fewer variables always leave a pair available. This proves both directions.

The necessity proof gives small counterassignments. Even allowing different variables to coincide is crucial. For instance, the hexagon word $abcabc$ with distinct letters extends by starting with $\{b,d\}$ for an unused $d$. Identifying $a$ and $b$ makes the first two occurrences of the merged letter at positions 0 and 1 and the next at position 3, violating the gap condition.

## A polynomial construction for arbitrarily long rims

Suppose every odd rim is a pentagon. Pair consecutive vertices on each even rim by either alternating choice. Follow matching edges, crossing between paired vertices at every even rim. This partitions the matching edges into closed routes and paths ending at pentagons. Contract each pentagon to a vertex and replace each path by an edge to get a quintic multigraph $H$. Call a path short if it avoids all rims of length at least eight, irrespective of its own length.

**Theorem 2.** Suppose $H$ is bipartite with parts $L,R$, and its short edges $S$ satisfy

$$
|S\cap E(X,R\setminus Y)|\ \ge\ 2(|X|-|Y|)
\qquad(X\subseteq L,\ Y\subseteq R).
$$

Then $M$ extends to a six-cover. The condition is necessary and sufficient for a proper five-edge-coloring of $H$ reserving two fixed colors exclusively for short paths. A single maximum flow tests it.

**Proof.** The two parts have the same size by regularity. Send capacity 2 from a source to each left vertex, 1 on each short edge oriented left to right and 2 from each right vertex to a sink. For source-side vertex sets $X,Y$ in the parts, cut capacity is

$$2(|L|-|X|)+|S\cap E(X,R\setminus Y)|+2|Y|.$$

By integral max-flow min-cut the inequalities give a spanning 2-factor of short edges. Conversely such a factor saturates the flow. A regular bipartite multigraph of positive degree has a perfect matching by counting the edges into each neighborhood and applying Hall's theorem. Repeating this splits the factor into matchings of colors 3 and 4 and its cubic complement into matchings of colors 0, 1 and 2. Conversely the two reserved colors of any such coloring form the required factor.

Give every matching edge along a path the path color as partner, and use partner 0 on each closed route. Every even rim has adjacent equal pairs. Up to length six there are at most three pairs. On longer rims only 0, 1 and 2 occur. Theorem 1 gives the extensions. On a pentagon all five partners occur once. For each color, removing its vertex leaves a four-vertex path with a unique perfect matching. Each rim edge receives exactly two colors, since the edge joining vertices $i,i+1$ is used after removal of $i-1$ or $i-3$ modulo five. This finishes the construction. In fact all partners must occur on any extendible pentagon by odd parity.

For example, take any bipartite quintic multigraph, split off a 2-factor and expand its vertices to pentagons in any port order. Subdivide every remaining edge twice, leaving the outer segments in $M$. Use the two subdivision vertices as one consecutive pair on a common even rim, in any order of the pairs. Keep every 2-factor edge in $M$. The construction applies at unbounded rim length. With no even rims it recovers the bipartite case of the pentagon construction of [Fouquet and Vanherpe, On Fulkerson conjecture](https://arxiv.org/abs/0906.1086). The reserved colors are only a sufficient device for lifting. Different long rims might admit different palettes.

## A weighted reduction for all rim lengths

For each rim of length $n$ form a table of partitions of its positions into at most five blocks. Encode each partition by labels in order of first occurrence starting at zero. Try every initial pair from $D$, apply the forced transitions in Theorem 1 and retain exactly those that return to their initial pair. The weight of a partition is the number of successful starts. A permutation of $D$ bijects completions of any two injective labelings of the blocks. The transition rule enumerates at most $10\cdot3^n$ full paths before the return test, since only three partners avoid any given pair.

Choose one positive-weight partition per rim. Identify matching edges whose positions belong to a common block, taking transitive closure. Put a conflict edge between the resulting classes of any two distinct blocks on the same rim. Discard any choice making a loop. If $K$ is the resulting conflict graph and $w_C$ the chosen weights, the exact number of ordered covers with matching 5 fixed is

$$\sum_{\text{retained choices}} P_K(5)\prod_C w_C,$$

where $P_K(5)$ counts proper colorings with five named colors. Indeed each cover induces unique partitions and a coloring. Conversely the coloring fixes every partner and realizes exactly those partitions by the conflicts. The remaining rim choices are independent and give the product. Coincident perfect matchings are allowed. This sum also counts the empty graph correctly.

The reduction can be exponential in the number of rim choices and the elimination width of the conflict graphs. It offers a different regime from enumerating perfect matchings. For a graph with only pentagonal rims it reduces to a single coloring count. A triangle gives a zero table immediately, so a failed extension can occur even in the triangular prism with its three joining edges prescribed. This prism nevertheless has a cover. Give its two triangles the same proper three-edge-coloring under the joining correspondence, give each joining edge the unique missing color at its endpoints, and repeat each color class twice.

## Replay

In [covers.py](covers.py), each inner list gives the matching-edge IDs in cyclic order on one rim. Each ID from zero through the largest must occur twice. A rim pair at position $i$ is on the edge from $i$ to $i+1$ cyclically. With the engine's graphs module on the Python path, run

```python
import covers
p = {"cycles": [[0,1,2,3,4], [0,2,4,1,3]]}
assert covers.solve(p)["count"] == 120
assert covers.route(p) is not None
```

The exact solver calls the Universal Engine graph eliminator and checks its certificate for each uncached coloring calculation. The polynomial routine returns a witness or `None` if its sufficient test fails. It pairs positions 0 and 1, 2 and 3 and so on. Rotate a rim by one place to use the other choice. [Tests](test_covers.py) compare exact counts with independent perfect matching enumeration, exercise long rims including 195 seeded permutations of bipartite matchings and check the universal pairing criterion through length ten. The mathematical proofs above have not been formalized.

## Removing the prescription

For any nonempty loopless cubic multigraph, call covers.cubic with an edges list of pairs of nonnegative vertex IDs. Repeated pairs represent separate edges. The routine returns the full ordered count and, when positive, a pair of indices for each edge in input order.

Pin the first edge to matching 5. Every ordered cover contributes exactly twice to the sum of the six counts obtained by varying the pinned index. All six counts are equal by relabeling, even with repetitions, so the full count is three times the pinned count. Enumerate all perfect matchings containing the first edge by successively pairing the least remaining vertex with one available neighbor edge. Each choice occurs once. Reading the remaining cycles now supplies exactly the fixed-matching inputs above, so the pinned count is their sum. The search can be exponential.

[Direct enumeration](test_cubic.py) instead enumerates multisets of six perfect matchings, tests double coverage and weights each by its multinomial coefficient. Both methods give 90 on three parallel edges, 90 on the complete graph on four vertices, zero on the six-vertex bridge example and 720 on the Petersen graph.
