# Isolating one subgraph count in connected regular graphs

For finite simple graphs, write $\mathrm{hom}(F,G)$ for the number of graph homomorphisms. Let $H$ be connected with minimum degree at least two, let $n=|V(H)|$ and $m=|E(H)|$, and let $d\ge\Delta(H)$. Assume that $H$ has a vertex of degree less than $d$. Then there are connected simple $d$-regular graphs $G_+,G_-$ on the same number of vertices, at most $2^{m-1}(n+m+5)\cdot 2(d-2)(\Delta(H)+1)$, such that

$$\mathrm{hom}(H,G_+)-\mathrm{hom}(H,G_-)=|\mathrm{Aut}(H)|.$$

Every graph $F$ on at most $n$ vertices with $F\not\cong H$ has equal homomorphism counts into the two witnesses. The counts also agree for every $F$ with fewer than $m$ edges. If $H$ is bipartite, the witnesses can both be bipartite. If $F$ is connected with exactly $m$ edges, the difference is the number of edge-bijective homomorphisms $F\to H$ when $\delta(F)\ge 2$, and zero if $F$ has a leaf.

## Base graph

Use $N=2^{m-1}$ cells arranged cyclically. Start with a cycle whose cell markers $b_i$ are spaced $L=m+1$ edges apart. Attach one entire copy $H_i$ of $H$ to each $b_i$ by an edge, using a vertex of $H$ of degree below $d$. In each cell attach a fresh four-cycle by one edge to the first interior vertex of the path from $b_i$ to $b_{i+1}$. The resulting graph $S$ has $N(n+m+5)$ vertices, all degrees between two and $d$, and a rotation moving each cell to the next. The $H_i$ are induced. The distance between distinct $H_i$ is at least $L+2>m$. If $H$ is bipartite, then $S$ is bipartite since $N$ is even.

To complete $S$ to a regular graph, put $D=d-2$ and take $2D$ layers of $S$ indexed by $(a,j)\in\{0,1\}\times\mathbb Z_D$. In the fiber of each vertex $v$, add edges joining $(0,j)$ to $(1,j+r)$ for $0\le r< d-\deg_S(v)$. This gives a simple $d$-regular graph $B$. Each layer is connected and the fiber of a degree-two vertex of $S$ is $K_{D,D}$, which connects all layers. The cell rotation acts on all layers. Projection to $S$ sends every edge to an edge or a point, so the distance bound between distinct $H_i$ still holds for the designated copies in one fixed layer. These copies remain induced. If $S$ is bipartite, add its bipartition bit to the layer bit $a$ modulo two to color $B$.

## Connected covers

Orient the edges of $B$. Choose a permutation of $q=\Delta(H)+1$ labels on each oriented edge $uv$ and match each label at $u$ to its permutation image at $v$. Reversing the orientation inverts the permutation. All choices give simple $d$-regular covers of $B$ on $q|V(B)|$ vertices.

Give the edges incident to every vertex $v$ of $H$ distinct local labels $i_{v,e}\in\{1,\ldots,q-1\}$. Set $a_{v,e}(s)=\mathbf 1_{s=0}-\mathbf 1_{s=i_{v,e}}$. For each oriented $H$ edge $e=uv$, choose two permutations whose matrices have difference

$$
P_{e,1}(s,t)-P_{e,0}(s,t)=a_{u,e}(s)a_{v,e}(t).
$$

Choose $P_{e,1}$ to match $0$ to $0$ and $i_{u,e}$ to $i_{v,e}$. Choose $P_{e,0}$ to swap these two matches. Match the remaining labels by the same bijection in both permutations. Transport the orientations and these choices identically into the copies $H_i$.

Outside all edges of $H_i$, make fixed matching choices invariant under cell rotation. On one identically oriented edge of each attached four-cycle in the chosen layer, put a $q$-cycle permutation. On all other edges outside $H_i$, put the identity. Walking around one such four-cycle then permutes its $q$ sheets transitively, so the fiber over its starting vertex lies in one component of each cover. Lifting a base path gives a bijection between the fibers over its endpoints. Thus every cover is connected.

A switch pattern $x:E(H)\to\{0,1\}$ places $P_{e,x_e}$ on each edge $e$ of the designated copy in one cell. For $G_+$ use every pattern with $\sum_e x_e\equiv m\bmod 2$ once, and for $G_-$ use every pattern of opposite parity once. These assignments use all $N$ cells on each side. The covers have the required size, regularity and connectivity. They inherit bipartiteness from $B$ when $H$ is bipartite.

## Exact difference

Let $F$ be connected with at most $n$ vertices or at most $m$ edges. Its diameter is at most $m$ since $n\le m$. A homomorphism $f:F\to B$ is distance nonincreasing, so its image uses edge matchings from at most one designated $H_i$. Maps using none contribute equally to both covers. Rotation identifies maps using an edge of $H_i$ with maps using an edge of $H_0$, preserving the ordered edge labels and all fixed matchings. Therefore, if $\ell_f(x)$ counts the lifts of $f$ with pattern $x$ at $H_0$, the difference is

$$
\mathrm{hom}(F,G_+)-\mathrm{hom}(F,G_-)
 =\sum_f\sum_{x\in\{0,1\}^{E(H)}}(-1)^{m-\sum_e x_e}\ell_f(x),
$$

where $f$ ranges over maps using some edge of $H_0$. Because these maps use no other designated copy's edges, $\ell_f(x)$ is independent of the other cells' patterns. Every pattern appears exactly once in the cover corresponding to its sign.

If $f$ misses any edge of $H_0$, its inner sum vanishes by pairing patterns differing at that edge. This is the full-support interaction from §3 of our *Foundations of the geometry of partially observed laws* on the switch coordinates. In particular, counts agree for sources with fewer than $n$ vertices or fewer than $m$ edges.

For an $n$-vertex source, any surviving $f$ is vertex-bijective onto $H_0$. Since $H_0$ is induced, using all its edges forces $f$ to be an isomorphism. Sum its lift indicators over all assignments of fiber labels to vertices. Since each switched edge occurs exactly once, summing with the parity signs replaces its matching factor by $P_{e,1}-P_{e,0}$. Regrouping the incidence factors at each vertex gives the inner sum

$$
\prod_{v\in V(H)}\left(\sum_{s=0}^{q-1}\prod_{e\ni v}a_{v,e}(s)\right)=1.
$$

Only $s=0$ contributes at each vertex because the negative labels are distinct and there are at least two incidences. There are exactly $|\mathrm{Aut}(H)|$ contributing maps when $F\cong H$.

For a connected source with exactly $m$ edges, each surviving map is edge-bijective onto $H_0$ and all its vertices map into $H_0$. The same regrouping now takes place at vertices of $F$. Distinct edges at a vertex of $F$ use distinct local labels at its image. The local sum is one for degree at least two and zero for degree one. This gives the stated edge-bijective count. Finally, homomorphism counts multiply over source components. Every component of a disconnected source on at most $n$ vertices has fewer than $n$ vertices, and every component of a source with fewer than $m$ edges has fewer than $m$ edges. This extends the equality to disconnected sources.

## Consequences

Among connected $H$ of order at least two with $\Delta(H)\le d$ and some vertex of degree below $d$, the count of $H$ on connected $d$-regular graphs is determined by smaller-order counts exactly when $H$ has a leaf. If $H$ has a leaf, delete it and multiply the remaining count by $d$. If it has minimum degree at least two, use the pair above.

Injective counts are also isolated at $H$. Each homomorphism factors through its fiber partition as a quotient map followed by an injective homomorphism. The discrete partition contributes the injective count from $F$, and all other contributing partitions have fewer vertices. Induction on vertex count gives the same difference for injective counts. Dividing by $|\mathrm{Aut}(H)|$ gives precisely one extra unlabeled copy of $H$, with every other subgraph count through order $n$ equal.

The switch-pattern allocation is sharp among signed allocations required to have every proper edge marginal zero. Our zero-marginal cube lemma implies that any nonzero such function on $m$ coordinates has support at least $2^m$. The difference of the two parity allocations attains this support.

## Algebraic independence at a common target order

Fix $d$ and let $H_1,\ldots,H_t$ be pairwise nonisomorphic patterns satisfying the theorem. For every $k\ge 0$ the vectors of their homomorphism counts on connected $d$-regular graphs of a single order contain an invertible affine image of $\{0,1,\ldots,k\}^t$. The same holds for injective counts and unlabeled subgraph counts. If every $H_i$ is bipartite, the graphs can all be bipartite.

In the base construction, repeat an arrangement of $t$ cells cyclically, placing motif $H_i$ in position $i$ in each repetition. Make the spacing between all adjacent markers even and greater than $\max_i |V(H_i)|$. The regular completion and fixed matchings are as above, and the common fiber size is $1+\max_i\Delta(H_i)$. For each type $i$, reserve $k$ groups of $2^{|E(H_i)|-1}$ locations, taking sufficiently many repetitions. A group of type $i$ uses every pattern of sign $+1$ once in its positive setting, or every pattern of sign $-1$ once in its negative setting. Unreserved locations use a fixed pattern. For $x\in\{0,\ldots,k\}^t$, set the first $x_i$ groups of type $i$ positive and the rest negative.

A base map from $H_j$ touches switched edges in at most one location by the diameter bound. The count changes from different groups therefore add. Rotation from one repetition to the next shows that the change from a single group of a given type is independent of its locations. Thus the count vector is $c+Mx$, with $M_{ji}$ the change in the $H_j$ count from setting one group of type $i$ positive instead of negative. If $|V(H_j)|\le |V(H_i)|$, the same switched-edge cancellation and inducedness argument gives $M_{ji}=0$ for $j\ne i$ and $M_{ii}=|\mathrm{Aut}(H_i)|$. In order of increasing motif size, $M$ is lower triangular and invertible. For injective counts, the restriction that a lift be injective still depends only on its used matchings, and the maps contributing to the diagonal have all projected vertices distinct. Thus the same argument gives an invertible grid for injective counts. Divide coordinates by their automorphism orders for unlabeled counts.

A nonzero polynomial of total degree at most $k$ in the count coordinates remains nonzero after composing with the invertible affine map. It cannot vanish on the full grid by the univariate root bound applied successively in each coordinate. This proves algebraic independence over any field of characteristic zero. The conclusion also holds after rescaling the coordinates by fixed powers of the target order, since each grid uses only one order.


## Related work and verification

Lovász proves independence of homomorphism functions on unrestricted target graphs. Roberson's CFI construction detects weak oddomorphisms by a homomorphism count difference, Neuen and Seppelt apply this to sparse source classes, and Curticapean uses CFI with inclusion–exclusion for hardness of graph motif counting. Here the witnesses have equal order, prescribed common regular degree, and one exactly quantified subgraph count difference through the target's vertex order. Priority for this result is unverified. The full graph construction and counting argument above are a written proof.

- [Foundations of the geometry of partially observed laws, §3](https://github.com/Dugongue/MathProofs/blob/main/GeometryOfPartiallyObservedLaws/README.md)
- [Lovász, Large Networks and Graph Limits, §5.3](https://lovasz.web.elte.hu/bookxx/hombook-almost.final.pdf#page=86)
- [Roberson, Oddomorphisms and homomorphism indistinguishability](https://arxiv.org/abs/2111.11313)
- [Neuen and Seppelt, Distinguishing Graphs by Counting Homomorphisms from Sparse Graphs](https://drops.dagstuhl.de/storage/00lipics/lipics-vol380-lics2026/html/LIPIcs.LICS.2026.75/LIPIcs.LICS.2026.75.html)
- [Curticapean, Count on CFI graphs for #P-hardness](https://arxiv.org/abs/2305.04767)

