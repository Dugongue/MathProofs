# Compressing a family of code observations to one connected regular test

For a finite graph $A$ let $c_A(X)$ count all independent sets of the strong product $A\boxtimes X$. The observation model counts the empty set once.

**Theorem.** Fix $d\ge4$ and any finite family $\mathcal A$ of channels. There exists a single connected simple $d$-regular graph $X$ such that, simultaneously for all $A,B\in\mathcal A$,
$$
c_A(X)=c_B(X)\quad\Longleftrightarrow\quad
c_A(F)=c_B(F)\ \text{for every simple graph }F\text{ of maximum degree at most }d.
$$
The graph $X$ can have arbitrarily high girth, with girth at least $\eta_d\log_2|V(X)|$ for a positive constant depending only on $d$.

More generally replace $c_A$ by homomorphism counts into any finite family of undirected graphs each having a unique looped vertex which is universal. The reduction to this formulation is immediate. The independent subsets of $A$ form a graph $Q_A$, joining disjoint anticomplete pairs, with the empty set the unique looped vertex and universal. Assigning the fibers of an independent set gives exactly a homomorphism from $X$ to $Q_A$.

For context on observations by bounded-degree source graphs see [Roberson](https://arxiv.org/abs/2206.10321). The conclusion here concerns a single simultaneous witness. It gives no small bound uniform in the number and orders of targets.

## Choosing a product of witnesses

For each distinguishable pair of targets choose a finite simple witness of maximum degree at most $d$. A connected component is a witness because counts multiply. We can require at least two spare incidences, meaning the sum of degree deficits from $d$ is at least two. This already holds for a single vertex. Otherwise subdivide every edge to a path of common length $l\ge3$. With target adjacency matrix $M$ the count uses the edge matrix $M^l$ on the original vertices, by summing over internal sites. For positive lengths the difference of the two counts is a finite linear combination of powers $\rho^l$ with nonzero real bases, by symmetry of the matrices. If zero for all $l\ge3$ it would vanish at one by Vandermonde inversion, a contradiction. Choose a distinguishing length. The internal sites give the required deficits.

List the witnesses $F_1,\ldots,F_t$, including an extra one-vertex graph if the list is empty. For each distinguishable target pair $A',B'$ the polynomial
$$
\sum_{i=1}^t z^{i-1}\log\left(\frac{\operatorname{hom}(F_i,A')}{\operatorname{hom}(F_i,B')}\right)
$$
is nonzero. All counts are positive by the universal looped vertex. Choose a positive integer $z$ avoiding the finitely many roots across these polynomials. A disjoint union of $z^{i-1}$ copies of each $F_i$ distinguishes every distinguishable pair, by multiplication.

## Joining and completing the witnesses

Order the copies in a path. For each consecutive pair send one spare incidence from each copy to a common new vertex. When $d$ is even, add $(d-2)/2$ loops at this new vertex. When $d$ is odd and at least five, add $(d-3)/2$ loops and one edge to a private vertex carrying $(d-1)/2$ loops. All these vertices are forced to the universal looped image.

Fill remaining deficits for odd $d$ by attaching one new vertex per spare incidence with $(d-1)/2$ loops. For even $d$ the number left is even. Pair the spare incidences and send the two in each pair to a fresh vertex with $(d-2)/2$ loops. The resulting connected $d$-regular multigraph $H$ has exactly the same counts as the disjoint union, since all added vertices have forced image.


## Restoring simplicity and girth without losing separation

For large $g$ take a simple $d$-regular graph of girth at least $g+2$ on at most $\exp(C_d g)$ vertices. Here is a short existence argument. Set $h=g+2$ and take an even number $N$ just above $4d^{h+2}$. Maximize the edge count among simple graphs of order $N$, maximum degree at most $d$ and girth at least $h$. If there are two spare incidences, say at $x,y$ possibly equal, choose a vertex $z$ farther than $h$ from both, by the elementary bound on the sizes of balls. This vertex has full degree by maximality, since otherwise the edge $xz$ could be added. Pick a neighbor $w$ of $z$. Delete $zw$ and insert $xz,yw$. A cycle using one inserted edge is long by the old distances. One using both either contains an old path from $z$ to $w$ avoiding the deleted edge, of length at least $h-1$, or connects the two distant groups through old paths. This increases edge count without creating a short cycle. Since the total deficit is even, maximality proves regularity.

In one component remove a vertex and add an edge between two of its former neighbors. The remaining $d-2$ former neighbors are terminals of degree $d-1$. Distances between former neighbors before the insertion were at least $g$, so the resulting graph has girth and pairwise terminal distances at least $g$. Discard any components without terminals. Denote the result by $D_g$.

Subdivide each edge of $H$ to a path of length $l\ge g$, making each loop a cycle. Attach a private copy of $D_g$ to every internal site by joining that site to all terminals. The result is simple, connected and $d$-regular. It has girth at least $g$ by the subdivision lengths and terminal distances.

For each target with adjacency matrix $M$ use a diagonal matrix $W$ whose entry at $x$ is the number of fillings of one attached copy when its site maps to $x$. All these entries are positive by the looped universal vertex. The new count is the sum over assignments on $H$ using the edge matrix
$$
W^{-1/2}(W^{1/2}MW^{1/2})^l W^{-1/2}.
$$
Indeed each internal site receives precisely its extension weight. At $l=1$ this matrix is $M$.

For fixed $g$ multiply the differences of the new counts over all distinguishable pairs. An empty product is one. For positive $l$ the product is a finite linear combination of powers $\rho^l$ with nonzero bases by the spectral theorem, because sums and products preserve this form. The number of bases is bounded by a constant $b\ge1$ depending only on $H$ and the target family, independently of $g$. At $l=1$ this product is nonzero. Thus by the Vandermonde determinant at least one $l$ in $g,\ldots,g+b-1$ gives a nonzero product. That single graph distinguishes all distinguishable pairs. Indistinguishable pairs remain equal since the graph itself meets the degree bound.

Its order is at most a fixed multiple of $(g+b)\exp(C_d g)$. For sufficiently large $g$, the fixed factor and polynomial factor are absorbed by $\exp(g)$, proving the logarithmic girth assertion. $\square$

## Two adaptive observations for an unknown order

There is no fixed finite list of simple tests whose total code counts distinguish all finite channels. For a channel of order $n$, a test on $m$ vertices gives an integer between one and $2^{mn}$. A fixed list thus has only $2^{O(n)}$ possible answer vectors, whereas there are at least $2^{\binom n2}/n!$ nonisomorphic channel graphs.

In contrast **two adaptive observations suffice**, both connected and regular with arbitrarily high girth. The first may have degree four. Fix one such graph $X$, for example by the high-girth existence argument above. It contains an independent set of size at least $|V(X)|/5$ by greedy deletion. Above each of these sites take an arbitrary empty or singleton fiber and use empty fibers elsewhere. Thus the answer $R$ gives

$$
 n\le R^{5/|V(X)|}-1 .
$$

Take the finite catalogue of all channels up to this bound. Choose a degree $d\ge4$ with $2^d+d+1$ larger than the bound. By [the exact order theorem](exact-order.md) the bounded-degree observations distinguish the entire catalogue, so the compression theorem gives a single second observation distinguishing all its members. This proves the claim for the number of observations, allowing unbounded test size.

## A difference of two star observations

For $k\ge2$ take a $k$-partite graph with a specified partition. Add $d-1$ isolated vertices each in a fresh class, obtaining a core of $h=k+d-1$ classes. Adjoin one independent set of vertices indexed by all binary words of a specified parity on $h$ bits. Join a word to a core vertex exactly when its class bit is one. Write $G_+$ for the parity containing the all-ones word and $G_-$ for the other parity.

Ordinary homomorphism counts from graphs of maximum degree at most $d$ agree for these targets. Indeed fix all sites mapped to core vertices and their images. Adjacent word sites are impossible, and each remaining word has an unused bit since $h>d$. Flipping such a bit bijects the extensions.

But the total code counts for the complementary channels on the star with $d$ leaves satisfy

$$
 c_{\overline{G_+}}(K_{1,d})-c_{\overline{G_-}}(K_{1,d})
 =d!\,\,\#\{\text{cliques using all }k\text{ original classes}\}.
$$

To verify this, a fiber is a clique in the corresponding $G$, possibly empty. Adjacent fibers must be disjoint with clique union. Fix the core parts of all fibers and the sites containing words. Each fiber contains at most one word and adjacent word sites are impossible. A word at a leaf is constrained only by the core vertices there and at the center. Their union must be a clique, so has size at most $k<h$ and leaves a free bit. If the center contains a word, its required bits come from all core parts. To cover every bit the $d-1$ isolated core vertices must each have their own site, and one remaining site must hold a colorful clique. The center cannot contain a core vertex in such a covering, since it would have to be compatible with every other core vertex present. Thus the leaves must carry precisely those $d$ groups in any order. Each such choice has exactly one extension on the plus side and none on the minus side. All other compatible prescriptions cancel by a free bit or by identical core data. This proves the formula.
