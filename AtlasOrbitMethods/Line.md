# Pentagons, prescribed edges and Hamilton cycles in line graphs

[ProofAtlas 478](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether every 4-connected line graph is Hamiltonian. We obtain a structural sufficient condition on a cubic root, uniform over all local cyclic orders, and an exact algorithm for a wider class. The general conjecture remains open here.

**Main theorem.** Let $Q$ be a finite simple 4-regular, 4-vertex-connected graph with no five pairwise edge-disjoint triangles. Add any perfect matching $M$ on its vertices, allowing parallel edges to existing edges. Replace each vertex by a pentagon, assigning the five incident edges to distinct pentagon vertices in any order. Call the resulting cubic graph $G$. Then

* $L(G)$ is 4-connected and Hamiltonian.
* $G$ has a dominating cycle using every edge corresponding to $Q$ and none corresponding to $M$. A dominating cycle is one meeting every edge in at least one endpoint.
* If $h=|V(Q)|$ and $k$ is the number of circuits in the initial routing defined below, the longest such cycle has $5h-k+1$ vertices. In particular it has at least $9h/2+1$ vertices. One can find an optimum cycle in polynomial time.

The triangle condition includes triangle-free graphs. A more precise sufficient condition uses just the number of triangles occurring as initial circuits.

## Why a cycle in the root suffices

Order the edges on a dominating cycle cyclically. Insert every other edge at a cycle endpoint of that edge, between the incoming and outgoing cycle edges there. This is a Hamilton cycle of the line graph. Conversely, in a Hamilton cyclic order of the edges of a simple cubic graph, mark the common endpoint at every gap. Travel along each edge whose two marks differ and stay at the common mark otherwise. Unless all edges meet one vertex, this gives a nonempty closed trail. Its used degrees are positive even numbers at most three, so the trail is a cycle. Its vertices meet all edges. The exceptional star is impossible here.

This explains the relevance of dominating cycles in cubic graphs. See [Contractible Subgraphs, Thomassen’s Conjecture and the Dominating Cycle Conjecture for Snarks](https://www.sciencedirect.com/science/article/pii/S0012365X07009387) for the broader relationship. We give all arguments for our criterion, including the special case of matroid intersection that it uses. No priority claim is made.

## From ports to a colored multigraph

More generally, take disjoint pentagons joined by a perfect matching of their vertices. Require each connector to join different pentagons. Prescribe the subset of connectors to be used, calling them active. A dominating cycle must visit every pentagon and cannot be confined to one. It therefore has two or four active ports in each pentagon.

With **two active ports**, its internal path must follow the longer arc. The shorter arc would leave adjacent vertices uncovered. The longer arc misses either no vertex or a single vertex, called a forced hole. If two forced holes are matched, the prescription is impossible.

With **four active ports**, number the pentagon cyclically $0,1,2,3,4$ starting at its unique inactive port. There are exactly two choices.

| Routing | Paths | Missed vertex |
|---|---|---|
| Initial | $4,0,1$ and $2,3$ | none |
| Switched | $1,2$ and $3,4$ | $0$ |

Indeed the inactive port must use both internal edges or neither. Every active port needs one internal edge. Exclude any switch whose missed vertex is matched to a forced hole.

Start with all initial routings and the forced paths. Together with the active edges they give disjoint circuits on all vertices except the forced holes. Let their number be $k$. Construct a multigraph $H$ on these circuits. For each available switch take one edge between the circuits carrying its two paths, allowing loops. Its color is the identity of the connector at port zero. Thus at most two edges have any given color.

**Exact switch criterion.** If the forced holes are compatible, a dominating cycle for the prescription exists if and only if $H$ has a spanning tree with all colors distinct. With $f$ forced holes, the minimum total number of holes is then $f+k-1$. The number of longest such cycles, counted as edge sets, equals the number of these trees.

**Proof.** Switches made by a dominating cycle must have distinct colors since otherwise both ends of an inactive connector are missed. Their edges in $H$ must connect all the initial circuits. A switch only joins material from its two paths, so a disconnected choice cannot give a single circuit. Each initial circuit retains its active edges. In particular at least $k-1$ switches are needed.

Conversely take a spanning tree with distinct colors and process its edges in any order. The current circuits correspond to components of the processed forest. At the next edge its two paths still lie on distinct circuits, since its pentagon has not been switched yet. Cutting out the two paths and inserting the other pairing joins the two circuits into one, losing just port zero. This proves the induction. The missed vertices are independent by construction, hence the cycle dominates. An optimum choice uses precisely a tree. Distinct choices differ in local edges. ∎

## The partition test and an algorithm

A colored multigraph on $k$ vertices has a spanning tree of distinct colors precisely when for each partition into $r$ nonempty parts at least $r-1$ distinct colors cross. Necessity follows by contracting the parts.

For sufficiency keep a forest $F$ of distinct colors, initially empty. Unselected edges joining different components are sources. Unselected edges of unused colors are sinks. Use the following directed steps.

1. From an unselected edge go to the selected edge of its color if present.
2. From a selected edge $e$ go to each unselected edge joining different components of $F-e$.

If there is a shortest source-to-sink path $x_0,e_1,x_1,\ldots,e_s,x_s$, toggle membership along it. The selected colors stay distinct because the new edges use the removed colors and one unused color. To see acyclicity, work with binary incidence columns, where a dependence is exactly a nonempty even subgraph and hence detects cycles. Each $x_i$ for $i>0$ lies inside a component of $F$, since otherwise it is a later source. Its column is the sum along its unique forest path. That path contains $e_i$ and no $e_j$ with $j<i$, or the directed path has a shortcut. The replacement matrix on the removed coordinates is triangular with diagonal ones. The replacement columns together with the retained forest are independent. Finally $x_0$ joins distinct original components, so its column lies outside their span. This increases the size by one.

If no sink is reachable, delete all reachable selected edges $D$ from $F$. In the partition by components of $F-D$, every crossing unselected edge is reachable. It was a source or its path used a deleted edge. Its color must be represented in $D$ by step 1. Every crossing selected edge also belongs to $D$. There are $k-|F|+|D|$ parts and at most $|D|$ crossing colors. If $|F|<k-1$ this certifies failure. Breadth-first search and at most $k-1$ augmentations suffice.

## Proof of the main theorem

Prescribe exactly the edges of $Q$. Each pentagon has four active ports, and no switch is blocked. Project the initial circuits onto $Q$. This partitions the edges of $Q$ into closed trails, each using at least three edges since $Q$ is simple.

Consider any partition of the circuits into $r\ge2$ parts. Color the edges of $Q$ by these parts. Each vertex is either pure or mixed between two parts according to its two routed paths. A mixed vertex is precisely one crossing edge of $H$. For each part $i$, let $b_i$ count the mixed vertices incident with that part.

If $b_i\le3$, deleting those vertices leaves a connected graph by 4-connectivity. No edge can run from a pure vertex of part $i$ to a vertex with no incident edge of that part. Thus either the edges of part $i$ or all the edges outside part $i$ are supported entirely on the deleted vertices. Each side is a nonempty union of closed trails. In a simple graph on at most three vertices such a union must be one triangle, so $b_i=3$. For $r\ge3$ the outside has at least two trails, forcing the triangle to be part $i$ itself.

For $r=2$ the argument gives at least three mixed vertices and hence a crossing color. For $r\ge3$ at most four parts can have $b_i=3$, by the hypothesis on edge-disjoint triangles. Therefore

$$
2|E_{\rm crossing}(H)|=\sum_i b_i\ge4r-4.
$$

Each color occurs at most twice. The partition test supplies a tree of distinct colors. The length formula follows from the exact switch criterion, and $k-1\le h/2$ since there are only $h/2$ colors. This proof uses the triangle bound only for triangles that occur as individual initial trails.

Finally $Q$ has edge connectivity at least four. Indeed a cut of size at most three would have at least four vertices on each side by simplicity and degree four. Removing its endpoints on one side would disconnect $Q$. The same cut lower bound holds after adding $M$. A cut of at most three edges in $G$ can split at most one pentagon, since splitting costs at least two cycle edges. With none split the quotient cut bound applies. With one split and whole pentagons on both sides, the quotient cuts of the two sets of whole pentagons have total size at least eight. At most five incidences go to the split pentagon, leaving at least two edges directly between the two sets, again impossible. If one side contains only a proper subset of the split pentagon, each vertex there contributes a connector across the cut. A cut of size at most three then isolates at most one vertex. Deleting at most three edges cannot leave two edge-containing components. Equivalently deleting at most three vertices of $L(G)$ leaves it connected. ∎

## An infinite example with exponentially many optimum choices

For $t\ge4$ arrange $t$ pairs $a_i,b_i$ around a circle and put all four edges between each successive pair of pairs. This is a simple triangle-free 4-regular graph. Deleting three vertices empties at most one pair, and the remaining consecutive nonempty pairs are connected. Match each $a_i$ to $b_i$.

The theorem works for every port assignment. Here is one with an exact count. Use port zero for the matching. For each $i$ make a circuit visiting $a_i,a_{i-1},b_i,b_{i-1}$ in that order, indices modulo $t$. At the two vertices of layer $i$ traverse ports $1,0,4$ and at those of layer $i-1$ traverse $2,3$. Join each exit to the next entrance. This uses each quotient edge once. The switch graph is a doubled $t$-cycle with one color per parallel pair. A tree omits one link of the cycle and chooses one edge on each remaining link. Consequently there are $t2^{t-1}$ longest dominating cycles **under this prescription**, each of length $9t+1$.

## Engine implementation

Call `line.solve(spec)`. Vertices $5i,\ldots,5i+4$ form a pentagon in that order. The required `matching` lists every connector exactly once. Optional `active` contains its zero-based indices. The following example uses the Petersen graph.

```json
{"kind":"line","matching":[[0,5],[1,7],[2,9],[3,6],[4,8]],"count":true}
```

The answer includes a dominating cycle of length nine, a Hamilton cycle of the line graph as a cyclic list of 15 root edges, and a count of 20 longest dominating cycles. With `"active":[0,1,2,3]` the count is two. Counts concern root cycles. Insertion of leftover edges can yield different line cycles.

For a fixed prescription the decision algorithm is polynomial. A negative result identifies incompatible forced holes or a deficient partition of the auxiliary multigraph. Omitting `active` searches all connector subsets with two or four active ports at each pentagon, pruning when an incomplete choice can no longer achieve either degree. This search can take exponential time. It is complete for the given root. The first witness suffices unless counting is requested. A false answer for a single prescription excludes only that prescription.

The optional exact count uses the engine's tree cofactor routine. For $c$ available nonloop colors and $d=k-1$, let $T(S)$ count all spanning trees using only colors in $S$. Compute it by a Laplacian cofactor, keeping parallel edges distinct. The number with distinct colors is

$$
\sum_{S\subseteq[c],\ |S|\le d} (-1)^{d-|S|}\binom{c-|S|}{d-|S|}T(S).
$$

For each possible palette of size $d$, apply inclusion-exclusion to require use of every color, then interchange the sums. The case $k=1$ counts the empty tree once. This part can be exponential even with a prescribed subset. Without a prescription the solver sums only over prescriptions attaining the global maximum length. No cycle is counted in two prescriptions.

Run `python test_line.py` with `trees.py` available. The tests compare against direct root-cycle enumeration for all 120 pairings of two pentagons, check the explicit doubled-cycle counts, vary the port orders in 96 further examples, and compare colored forest augmentation and the cofactor formula with direct subset enumeration on 200 small multigraphs. The returned line cycles are checked for edge coverage and cyclic incidence.
