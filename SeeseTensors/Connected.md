# Recovering connected color classes without a diameter bound

Use the nonuniversality and transduction conventions of [the bounded-diameter argument](Colors.md). A contact graph of disjoint connected sets has one vertex per set, with two different vertices adjacent exactly when an edge runs between their sets. Extra vertices of the original graph are ignored. The connected sets throughout this proof may be chosen externally, with no simultaneous description.

**Theorem.** In any graph supplied by a nonuniversal host, let an external partition consist of connected parts. Assume no biclique of some fixed side $t$ has its $2t$ vertices in pairwise different parts. Then the contact graphs have bounded treewidth. The exact partition is MSO-recoverable by unary advice. There is no assumption on diameters, on internal widths or on the number of parts.

The main point is a coloring assertion for contact graphs that need not themselves be supplied.

## Coloring small connected sets

For each fixed $a,w$ there is a uniform bound on the chromatic numbers of contact graphs $J$ of disjoint connected sets of size at most $a$ with $\omega(J)\le w$. Here $J$ uses **all** contacts. We first prove the ordered covering lemma of [ball localization](Balls.md) for these abstract $J$.

Specifically there are $h,m$ such that for connected, pairwise disjoint and anticomplete sets $B_1,\ldots,B_h$ in $J$, and sets $D_i$ in $J$ with every point touching $B_i$ and touching no $B_k$ for $k<i$, the set
$$
 X=\bigcap_i N_1^J(D_i)
$$
is covered by at most $m$ closed neighborhoods in $J$ centered in $\bigcup_i D_i$. Touching means having a neighbor, and $N_1$ uses closed neighborhoods. In particular the $D_i$ are pairwise disjoint.

Suppose otherwise. Use arbitrarily many rows $i$ and, after fixing their number, arbitrarily many columns $j$. As in the covering lemma, successively choose $x_j\in X$ outside the closed neighborhoods of all earlier chosen witnesses, then choose $d_{ij}\in D_i$ equal or adjacent to $x_j$. The failure of a uniform cover permits this, since a prescribed finite number of steps uses only a bounded number of witnesses.

Write $P_z$ for the connected vertex set in the supplied graph $G$ representing $z\in J$. Choose
$$
 c_{ij}\in P_{d_{ij}},\qquad u_{ij}\in P_{x_j}
$$
equal or adjacent in $G$. If $d_{ij}=x_j$ take the same point. For each column at least a fraction $1/a$ of the rows use the same $u_{ij}$. Thin columns by pigeonhole to a common retained row subset of this size, and use just these rows. Thus $u_{ij}=u_j$ is independent of the row. The numbers of retained rows and columns can still be made as large as desired. Put $\widehat B_i=\bigcup_{z\in B_i}P_z$. These unions are connected and mutually disjoint and anticomplete in $G$.

Thin the two index sets by finite product Ramsey to make the following bits depend only on the indicated comparisons.

* Adjacency in $J$ of $d_{ij}$ to the set $B_k$, according to the comparison of $i,k$.
* Equality or adjacency in $G$ of $c_{ij}$ to $u_l$, according to the comparison of $j,l$.
* Adjacency in $J$ of $d_{ij}$ to $d_{kl}$ for $i<k$, according to the comparison of $j,l$.

For detail, for two rows and two columns record every one of these bits using those indices in every role. Fix sufficiently many rows for pair Ramsey with this table as color. Thin the columns for the vector of tables over all row pairs, then thin the rows with the common tables. Spare larger indices allow a singleton index to use the same slot in each table. All required initial sizes are finite. In the third item all three bits must be zero on large arrays. A one would give a clique of size $w+1$ by using increasing row indices with respectively increasing, equal or decreasing column indices. Its vertices are distinct since the $D_i$ are disjoint.

Mark the union of all retained $\widehat B_i$, and separately the union of the sets $P_{d_{ij}}$. Components on the first mark name the $\widehat B_i$. Every component on the second mark contains sets belonging to a single index $i$, by the third item and connectedness of each set. We need no way to distinguish different $j$ inside that component. Its trace by adjacency on the first components is either the singleton $\widehat B_i$ or the suffix starting there. Indeed each constituent set has exactly this trace by the first item, including a neighbor in its own target. In the suffix case the first components are ordered by strict inclusion of their sets of incident second components. This recovers $i$ from any marked $c_{ij}$ by taking the first component in the trace. In the singleton case use its unique element.

Mark also the $u_j$ and the array of the $c_{ij}$ in separate predicates. The closed-neighborhood trace of $c_{ij}$ on the $u_l$ is either its singleton or the prefix through $j$, by the second item and the original avoidance of earlier witnesses. In the prefix case reverse inclusion of the sets of array points incident to the $u_j$ orders these targets. Thus both indices of each array point are definable. These points are distinct since different rows belong to disjoint sets and different columns have different traces. Overlaps of the marks do not matter. Components are read by MSO connectivity and named by one unary transversal per sort. One more mark realizes arbitrary bipartite incidence, and hence all finite graphs via their vertex-edge incidence graphs. This contradicts nonuniversality and proves the covering lemma for $J$.

Apply the single-level recursion of [ball localization, Theorem 2](Balls.md) entirely as an external coloring argument to $J$. To spell it out, take distance layers from a root in each connected component, split into connected components within each level and recurse, recording the parity of the level at each step. Stop at levels zero and one, or after $h$ steps. Each deeper step at level $\ell$ gives a connected $B_i$ through level $\ell-2$ and $D_i$ at level $\ell-1$. Every descendant is adjacent to $D_i$ and anticomplete to $B_i$. The covering lemma gives a cover of each terminal by $m$ closed neighborhoods, increasing $m$ to at least one for early stops. Terminals with the same parity word are disjoint and anticomplete. Hence boundedly many colors suffice to put each monochromatic component inside the union of $m$ closed neighborhoods.

Induct now on $w$, starting with the empty graph at zero. In each terminal assign every point to one covering center. An open neighborhood induces a contact graph of the same kind with clique number at most $w-1$, so its assigned subset has a bounded coloring by induction. Give a center itself one further color if needed. Use separate palettes for center positions and parity words and reuse them across anticomplete terminals. This proves the uniform chromatic bound. In particular the case $a=1$ gives a chromatic bound in terms of clique number on the original supplied graphs.

## From short sets to arbitrarily long connectors

Suppose the contact graphs of the theorem have unbounded treewidth. Take subdivisions $H$ of subcubic walls of unbounded treewidth in them as in [the bounded-diameter proof](Colors.md). For each edge pick one realizing edge in $G$. In each involved part there are at most three terminals, the endpoints of the chosen edges. Connect one to the other terminals by at most two shortest paths inside the part. These paths may be arbitrarily long. Each is induced in $G$ since it is shortest in the induced part.

All selected edges between parts can be supplied simultaneously. Mark their terminal set. With at most three terminals per part its induced graph excludes the biclique of side $6t$ by the transversal hypothesis. Thus the [sparse graph lemma](../SeeseOverlap/Foundations.md) marks just the desired edges.

Group internal path edges by path number within their part and by edge position modulo three along that path. In each of these six groups the edges form a matching which is induced within each part. Fix a group and form its external contact graph, taking the two endpoints of each matching edge as one connected set. Its clique number is bounded. A clique uses different parts. Order its edges arbitrarily and number their two endpoints. For each earlier-later pair record one of the four endpoint pairs giving a contact. By finite Ramsey a sufficiently large clique has $2t$ edges with a constant pair. Taking that first endpoint position on the first $t$ edges and the second position on the last $t$ edges gives a forbidden transversal biclique.

The coloring result for $a=2$ gives boundedly many induced matchings in each group. Their endpoint sets can be marked by unary predicates and all induced edges on each are exactly the requested ones. This supplies the internal path union even if the two paths in a part overlap. The union with the chosen edges between parts has bounded degree, since its edges are covered by a bounded number of matchings and the selected contacts have maximum degree three. The sparse graph lemma gives bounded treewidth. But contracting the paths within each involved part gives $H$ as a minor. This proves the contradiction.

Properly color the bounded-treewidth contact graph and transfer each color to the points of its part. Monochromatic connected components in $G$ are exactly the original parts. This gives uniform MSO recovery by unary advice and finishes the proof.

## A finite coloring consequence

In the [external ladder criterion](Colors.md) one can therefore use **any** connected parts in the supplied guards, subject to the transversal biclique exclusion and the strip width and ladder assumptions there. For example an external coloring may use arbitrarily many colors on a shore with a comparability guard. Require only that within each color the sets of neighbors are laminar and connected in the guard. The width proof by inclusion forests still applies. More generally the guard can be supplied independently of the incidence matrix.

The connectivity requirement itself has a polynomial-size Boolean circuit on a finite guard. Given the equality bits of colors, start with the guard edges whose ends have equal colors, together with the diagonal. At each of $\lceil\log_2 n\rceil$ rounds on $n\ge1$ vertices take Boolean matrix squares. The resulting relation is reachability within colors by induction on path length. Require equality of this relation with color equality. With one representative per color, the remaining transversal exclusions for fixed thresholds use the clauses in [the coloring test](Colors.md). One can drop the largest-neighborhood requirement when using this connectivity circuit, retaining the representative and idempotence clauses. This does not encode arbitrary strip-width promises. The laminar application has its own direct strip-width proof.
