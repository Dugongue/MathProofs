# Full symmetry groups across consecutive Gram ranks

For a matrix $M$ assign a unit vector $u_a$ to each column and minimize
$$
\sup_i\left\|\sum_a M_{ia}u_a\right\|_2 .
$$
In dimension $r$ take the space of Gram matrices of minimizers with the product topology. Equivalently divide by the common orthogonal action. We consider its full homeomorphism group in the compact-open topology, with no distinguished coordinates, points or subspaces.

## 1. Two realization theorems

Let $P$ be any countable poset, $k\ge1$, $I=\{0,\ldots,k\}$ and $T=P\times I$ with the product order. Prescribe a closed permutation group $G_t$ on a countable discrete set for each $t\in T$, with pointwise convergence. Prescribe continuous homomorphisms
$$
\phi_{s,t}:G_t\longrightarrow G_s \qquad(s\le t)
$$
satisfying the identity and composition laws.

A realization uses one matrix $M_p$ for each $p\in P$ with the same minimum across dimensions $b,\ldots,b+k$. Write $Z_{p,j}$ for its Gram minimum space in dimension $b+j$. Vertical maps are literal inclusions. Horizontal maps for $p\le q$ are given by reading the columns for $q$ from columns for $p$, using the same index map at every level. These index maps must preserve identities and composition strictly. All space maps must be embeddings with images invariant under every homeomorphism of the target. The groups must be topologically isomorphic to the full homeomorphism groups, with $\phi_{s,t}$ given by restricting a homeomorphism of the target to the embedded source and transporting back.

Take $b=2l+1$ with $l$ the least even integer exceeding $k$. In both constructions below the minimum is $1/4$, each column has Euclidean norm one, each row has at most two nonzeros, each column has at most $67$ nonzeros, and the entries belong to a fixed finite alphabet of nonnegative rationals. No Gram entries are externally pinned.

**Theorem 1 (finite matrices).** A realization by finite matrices exists exactly when the group diagram is isomorphic to a diagram of the following form. Choose nonempty finite sets $E_p$ and functorial bijections $a_{pq}:E_p\to E_q$ for $p\le q$. At every $(p,j)$ use $\operatorname{Sym}(E_p)$, and along $(p,i)\le(q,j)$ use
$$
g\longmapsto a_{pq}^{-1}g a_{pq}.
$$
The necessity holds for arbitrary finite real matrices and any positive starting dimension. In particular, over a single vertical chain the diagram must be isomorphic to a constant finite symmetric group diagram with identity restrictions.

**Theorem 2 (countable matrices).** Every prescription has a realization by countable matrices. The spaces are pairwise nonhomeomorphic path-connected compact metrizable curves of covering dimension one. Every strict comparison gives a proper embedding. Every horizontal embedding preserves the exact rank of each point. Every rank from $b$ to $b+k$ occurs for each matrix.

There is also one additional countable matrix whose top Gram minimum space contains all these spaces simultaneously. In it each downset $A\subseteq T$, including the empty downset, has a closed subcurve $C_A$. These curves are pairwise nonhomeomorphic and
$$
Z_{p,j}=C_{\downarrow(p,j)},\qquad
\bigcap_\alpha C_{A_\alpha}=C_{\bigcap_\alpha A_\alpha},\qquad
\operatorname{Homeo}(C_A)\cong
\left\{(g_t)\in\prod_{t\in A}G_t\ \middle|\,
\phi_{s,t}(g_t)=g_s\text{ for }s\le t\text{ in }A\right\}.
\tag{1}
$$
Here we identify spaces with their embedded copies. The group identification is topological. Inclusions for $A\subseteq B$ have invariant images and restriction forgets the extra coordinates. A nonempty directed union of downsets gives exactly the union of the corresponding curves.

For example take an antichain indexed by the primes, with the cyclic group of order $p$ constant along the vertical chain over prime $p$. For any set of primes take just the bottom indices over that set. Formula (1) gives the product of the selected cyclic groups. It contains an element of order $p$ exactly when $p$ was selected. Thus a single Gram minimum space contains closed invariant curves with continuum many pairwise nonisomorphic full homeomorphism groups.

## 2. The finite criterion

For a finite matrix and fixed minimum $c$ the Gram space is cut out by positive semidefiniteness, diagonal ones, the rank bound and
$$
M_i Q M_i^{\mathsf T}\le c^2
$$
for each row $M_i$, where $Q$ denotes the Gram matrix. It is compact semialgebraic by principal minors and the rank minors. If infinite, it contains a relatively open Euclidean ball of positive dimension by taking the interior of a positive-dimensional maximal simplex in a [semialgebraic triangulation](https://www.numdam.org/item/10.5802/jtnb.1204.pdf). Inside a smaller closed unit ball use the radial homeomorphisms with radius function $r\mapsto r+t r(1-r)/2$ for $0\le t\le1$, fixing the center and the exterior. This gives a nonconstant continuous path in the full homeomorphism group. A closed permutation group has no such path, as evaluation on each letter is constant along paths.

Every space is therefore finite discrete. Its full symmetric group is transitive, so every nonempty invariant image is the whole space. Vertical inclusions are equalities, and horizontal bijections are independent of level. This proves necessity including the stated conjugation law.

For both directions of construction we use Theorem 2 and Sections 4–5 of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix*. For a countable diagram of nonempty compact metrizable spaces $B_p$ with increasing closed filtrations $B_{p,0}\subseteq\cdots\subseteq B_{p,k}=B_p$ and filtration-preserving maps, that result gives the matrices with the stated uniform bounds. When the bottom levels are nonempty the levels become precisely the Gram minimum spaces, with vertical inclusions and strict horizontal column reindexings. The rank of a point is $b$ plus its first level. Indeed the construction uses a forced orthonormal frame of length $b$ and mutually orthogonal extra vectors whose $i$th length vanishes exactly on $B_{p,i-1}$ for $1\le i\le k$. All other columns lie in this span. For a finite diagram of finite simplicial complexes, subcomplexes and simplicial maps the matrices can be finite.

For each size $n$ occurring among the $E_p$ apply the finite version once to the discrete complex on $n$ points, constant in rank, with the finite one-object category of all its permutations. Choose numberings of the $E_p$ and use the resulting matrix and column maps for their sizes and transported bijections. This works even when $P$ is infinite and proves Theorem 1.

## 3. Keeping all intersections and inverse limits

We give the details that allow simultaneous passage to all downsets. Use the orbit relations of *Which diagrams of groups are restriction diagrams?* in the following form. For each $s\in T$ take a nonempty countable set $L_s$ on which $G_s$ is a closed permutation group, adjoining a fixed letter if needed. Use disjoint blocks
$$
D_s=\{d_s\}\sqcup L_s,\qquad Y_A=\coprod_{s\in A}D_s .
$$
On $Y_{\downarrow t}$ let $G_t$ fix the anchors $d_s$ and act on $L_s$ by $\phi_{s,t}$. Its image is closed and the action is a topological embedding. Indeed a limit in the permutation group preserves every block and anchor. Restriction to $L_t$ gives convergence in $G_t$, which determines the limit on every other block by continuity.

Use one countable signature on all $Y_A$. Mark each anchor separately and each $L_s$ separately by unary predicates. For every $t$ and every orbit $O$ of $G_t$ on nonempty finite ordered tuples of $Y_{\downarrow t}$ introduce a relation consisting of the tuples
$$
(d_t,\mathbf y),\qquad \mathbf y\in O.
$$
On $Y_A$ take the induced relations. The anchor makes the entire relation absent when $t\notin A$. When $t\in A$ all its entries are available.

Every automorphism must therefore act on $Y_{\downarrow t}$ for $t\in A$ by an element $g_t$ of $G_t$. Indeed it preserves every tuple orbit, so on each finite set it agrees with a member of the closed group. The actions agree on overlaps precisely for the compatible families in (1), by restriction to each $L_s$. Conversely each compatible family preserves the relations in both directions. This identification is topological by the pointwise convergence tests on the $L_s$. Different downsets give nonisomorphic structures by the presence of the anchors.

Compactify each discrete $Y_A$ by a common extra point $*$, isolated for finite sets, and mark it separately. In each old relation include every tuple with at least one entry $*$. This gives compact zero-dimensional metrizable structures $X_A$ with closed relations, induced on closed subsets of $X_T$. All isomorphisms are precisely the extensions of discrete isomorphisms. The group topology is unchanged. Uniform convergence forces eventual agreement at each isolated point. Conversely under pointwise convergence, the preimages under the limiting permutation of any finite exceptional set eventually have their prescribed images, and all other images lie near $*$.

Apply Theorem 1 of *Full homeomorphism groups of curves and planar minimum spaces* to these structures. It sends embeddings to embeddings of path-connected curves and identifies all isomorphisms with all homeomorphisms, homeomorphically, respecting composition. In particular the images $C_A$ in the curve for $X_T$ have the claimed full groups and restriction maps. Invariance follows since each block is preserved in each larger structure.

We verify intersections directly from Sections 3–4 of that construction. Its base consists of the original structure, copies of each true tuple and its marked positions, and one extra point. The remaining points are interiors of attached trees indexed by marked base points or by related ordered pairs of base points. Here interior means the tree with its two attaching ends removed. An inclusion keeps the indexing data and tree coordinates unchanged. The selected base is induced, since the tuple and coordinate links are restricted and the extra point is always present. Thus each point of the ambient curve belongs to $C_A$ precisely when finitely many specified letters of $Y_T$ belong to $Y_A$. For base points use their entries other than $*$. For tree points use the entries of the indexing base points. Extra points require no letters. This proves the intersection formula and equality with the union for a nonempty directed union. It also shows properness for every strict inclusion, using a missing anchor.

## 4. Passing to ranks

Adjoin a fresh greatest element to $P$ and take the spaces and filtrations
$$
B_{p,j}=C_{\downarrow(p,j)},\qquad
B_{\mathrm{top},j}=C_{P\times\{0,\ldots,j\}}.
$$
Use inclusions horizontally. At each principal downset the compatible families identify topologically with $G_{p,j}$ by evaluation at the greatest index, and restriction gives exactly the prescribed homomorphisms. The preceding matrix theorem applies to this countable diagram, with the extra object providing the ambient matrix. The subcurves indexed by arbitrary downsets are carried along by its top-level homeomorphism.

For $p\le q$ and $i\le j$,
$$
B_{p,j}\cap B_{q,i}=B_{p,i},
$$
also for $q$ the extra object. Thus no horizontal map can lower the first level of a point. This proves exact rank preservation. Each successive inclusion at an original object is proper, and the first level is nonempty, proving occurrence of every rank. The homeomorphism identifications concern the bare Gram spaces throughout. This proves Theorem 2. $\square$
