# Six matching covers by synchronizing odd cycle gaps

For a fixed perfect matching $M$ of a finite loopless cubic multigraph, we give a sufficient condition for a Berge–Fulkerson cover containing $M$. Odd cycles of $G-M$ may have arbitrary lengths at least five. The test uses a quintic graph and a second graph recording which local choices must agree. It extends the pentagon routing construction of *Routing a prescribed matching through even cycles* by allowing arbitrarily many extra vertices on odd cycles. The conclusion includes a lower bound on the number of ordered covers. The general conjecture remains open.

## Construction and theorem

The cycles of $G-M$ are called rims. Make the following choices.

* On each odd rim mark five anchors leaving an even number of vertices in each of the five gaps between consecutive anchors. Pair the gap vertices consecutively within each gap.
* Pair the vertices of each even rim consecutively. Alternating between matching edges and the chosen pair edges gives paths between anchors and closed routes. Record each path as an edge of $H$ between the odd rims of its endpoints. Thus $H$ is quintic.
* Require that all paths avoid gap vertices and even rims of length at least eight. Require a loopless $H$ and a proper five-edge-coloring of $H$, for instance by taking $H$ bipartite. In the latter case Hall's theorem gives a perfect matching at each successive positive regular degree by counting edges into neighborhoods.

Form a bipartite multigraph $B$. Its left vertices are the connected components of $H$ and one additional vertex for each even rim of length at least eight. Its right vertices are closed routes. For each distinct gap visited by a route, put one edge to its component of $H$. For each distinct long even rim visited by a route, put one edge to its corresponding left vertex. Repeated visits by one route to the same gap count once. Two gaps in the same component count separately.

**Theorem.** Suppose $B$ admits an ordering in which every vertex has at most two earlier incident edges, counted with multiplicity. Then $G$ has an ordered six-cover with matching number 5 equal to $M$. For a fixed coloring of $H$, the number of such covers is at least

$$
12^{-h}\prod_{u\text{ left}} L_{d(u)}
\prod_{v\text{ right}} R_{d(v)},\qquad
(L_0,L_1,L_2)=(120,72,24),\quad (R_0,R_1,R_2)=(5,3,1),
$$

where $h$ counts long even rims and $d$ counts earlier incident edges. For each even rim of length $2k\le6$ one may further multiply by $\binom{5-k}{2}$. The ordering criterion is exactly that every nonempty subgraph contains a vertex of degree at most two, by repeated deletion in reverse order. Given the choices and coloring, constructing one cover takes polynomial time.

## Proof

Use the palette $D=\{0,1,2,3,4\}$. Label a matching edge by 5 and one partner in $D$, and label every rim edge by two elements of $D$. If the three labels at each vertex partition all six indices then the edges carrying each index form a perfect matching and every edge occurs twice.

Temporarily suppress the gaps. Each anchor receives the partner of its path in the given coloring. On the resulting pentagon the five partners are distinct. For each partner remove its anchor and use the unique perfect matching of the remaining four-vertex path. This labels each pentagon edge twice, since the edge from $i$ to $i+1$ is used precisely for the deletions $i-1,i-3$ modulo five.

Consider restoring a gap in a pentagon edge labeled $P$. At a consecutive pair with common partner $a$, enter with label $P$, use $D\setminus(P\cup\{a\})$ between the paired vertices and exit with $P$. This works exactly for $a\in D\setminus P$. Thus each gap imposes a three-element allowed set on every closed route visiting it. A long even rim can use the same rule throughout with an arbitrary fixed starting pair, say $\{3,4\}$, giving its own allowed triple. Short even rims can wait until partners are chosen. Their $k$ pairs use at most $k\le3$ partners, so at least $\binom{5-k}{2}$ starting pairs work independently.

The remaining choices are a permutation $\pi_u$ of $D$ at each left vertex and a common partner $b_v$ at each right vertex. A component permutation acts on all its path colors and pentagon labels together. A long rim permutation acts on its starting pair. Each edge $e=uv$ of $B$ now requests

$$b_v\in\pi_u(A_e),$$

where $A_e$ is its original allowed triple. This separation into local certificates and shared variables is what permits a greedy extension even when a route passes through many gaps.

Process the stipulated order. A right vertex with zero, one or two earlier edges has at least five, three or one choices, since two triples in a five-set intersect. A left vertex has 120 choices without requests and $3\cdot4!=72$ with one. For two requests with the same target, the inverse image of that target may be any element of the intersection, giving at least $4!=24$ choices. With distinct targets the two inverse images can be chosen in at least $3\cdot3-3=6$ ordered distinct ways, giving at least $6\cdot3!=36$ permutations. This proves the product bound for assignments. The restored labels are consistent along all paths and routes by construction.

Every cover produced recovers every route partner and each component permutation, because all five path colors occur at any vertex of the component. It also recovers each short rim starting pair at its specified starting edge. Each long rim starting pair is also recoverable. Only the long rim permutations can be ambiguous, with at most $2!3!=12$ choices per rim by the stabilizer of its starting pair. This proves the bound. $\square$

## A family with simultaneous large gaps and long routes

Take $m\ge3$ disjoint pairs of pentagons. Join corresponding anchors in each pair by five matching edges. In one pentagon of each pair insert $2r$ vertices in one gap, with $r\ge1$. Write their consecutive pairs as $(x_{ij},y_{ij})$ for $i$ modulo $m$ and $1\le j\le r$. Add matching edges from $y_{ij}$ to $x_{i+1,j}$ for every $i,j$. These are bridgeless simple cubic graphs. Rim edges lie on rims, the five joining edges have alternate connections via the other joining edges, and the new matching edges lie on closed routes.

Here $H$ consists of $m$ pairs joined by five parallel edges and $B=K_{m,r}$. For $r=2$, putting the two routes first gives at least $25\cdot24^m$ ordered covers although every route meets $m$ gaps. For arbitrary $r$ the same example admits a stronger direct count. Prescribe a single common partner for all $r$ routes. Each component independently has 72 permutations admitting it in its gap, giving at least $5\cdot72^m$ covers. This also shows why failure of the ordering test for $m,r\ge3$ is inconclusive.

## Scope

The method requires a prescribed matching, an anchor and pairing choice, and a quintic edge-coloring. It does not establish their existence in general. Even for a fixed decomposition the allowed triples are sufficient constraints from a particular way of restoring gaps. Failure of the constraints does not rule out other rim labelings or other matchings.
