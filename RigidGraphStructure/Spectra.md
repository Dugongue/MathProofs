# Approximate separation by small eigenspaces

Let $A$ be the zero-diagonal adjacency matrix of a simple graph on $n$ vertices. Use the distance
$$
 d_A(u,v)=\|A(e_u-e_v)\|^2=|N(u)\mathbin{\triangle}N(v)|.
$$
This is a pseudometric, since the expression on the right is Hamming distance. We allow any polynomial list of named, polynomial-time equivariantly constructed Euclidean point clouds on the vertices. Equal points may occur. Each cloud has its own coordinate name, and the code of a vertex is the list of its points. A cell consists of the vertices with a common code. Additional fixed vertex colors can be included.

**Theorem 1.** Suppose $d_A(u,v)\le h$ on pairs in a common cell. Assume one of the following.

1. The clouds have bounded dimension and rational Gram matrices, and $h$ is bounded. The Gram matrices have polynomial encoding length.
2. The clouds have dimension at most $d=O(\sqrt{\log(n+2)})$, joint distance ranks are available in polynomial time for corresponding clouds, and $h\le 2^{O(\sqrt{\log(n+2)})}$.

In both cases complete graph comparison takes deterministic polynomial time. Case 1 uses classical permutation group algorithms. Case 2 uses [Geometry](../RigidGraphComparison/Geometry.md) and [Transport](../RigidGraphComparison/Transport.md), including their preprint dependencies. A joint rank represents the order and all ties of distances on the two sides together. Only distances within each of the two clouds are used. Point clouds here are intrinsic, so every graph isomorphism respects their coordinate names and distances.

## 1. Comparing the names

Compare the distinct points of each cloud by all distance-preserving bijections. This involves no labeling of repeated occurrences. The product of the recovered isometry groups acts on the code coordinates. For each coordinate append its point to the occupied prefixes of the preceding coordinates. Match the multiplicities of the new prefixes by string comparison on the product of the old occupied prefix set with the new point set, using zero for absent extensions. Start with fixed colors or the empty prefix. Pull target names back by a representative at every stage. The number of occupied prefixes at a level is at most $n$, so no exponential code domain is materialized. We obtain the full coset transporting the occupied codes with sizes.

## 2. Refinement with movable names

Perform ordinary color refinement down to an equitable partition. A new name consists of the old name and the vector of neighbor counts indexed by all old names. Combine identical descriptions and record their multiplicities. The current group $K$ acts on the old names, possibly with a kernel.

Matching a specified pair of descriptions is a string comparison under $K$, using a marker for the old name in addition to the counts. To compare the two unordered lists of descriptions with multiplicities, encode the orbits of the descriptions by their stabilizers and representatives as in [Cosets](Cosets.md), and apply its multiset algorithm. On success we can compute the resulting action on the new names by actually permuting the descriptions. Every refinement therefore takes place in a **subgroup** of the original product. No independent symmetric groups have been adjoined. The two partitions either fail comparison or stabilize together in at most $n$ proper refinement steps followed by a stability check. This also works in the classical case without assuming a subset-family transport algorithm.

## 3. From approximate separation to a sparse relation

In the stable partition, for any cell $C$ and vertex $x\in C$ write $p_D$ for the fraction of $D$ adjacent to $x$. It depends only on $C,D$ and equals the edge density on $C\times D$. For each fixed $y\in D$, the fraction of $C$ adjacent to $y$ is the same $p_D$ by equitability in the other direction. Include diagonal zeros. Therefore
$$
 \frac1{|C|}\sum_{z\in C} d_A(x,z)
 =2\sum_D |D|p_D(1-p_D).
$$
Indeed the contribution from neighbors in $D$ is $|D|p_D(1-p_D)$ and the nonneighbors give the same amount. Toggle the blocks of density strictly greater than one half. The remaining degree of $x$, counting a loop once, is
$$
 \sum_D |D|\min(p_D,1-p_D)
 \le 2\sum_D |D|p_D(1-p_D)\le h .
$$
The last inequality holds since the final cells refine the initial code cells. There is no lower bound on any cell size. Apply [Components, Section 3](Components.md) with the final name action and the majority bits, which are symmetric and respected by every true comparison.

This identity gives a more flexible sufficient test. It suffices that the average on the left be at most $h$ in every final cell. Even the bound $2|D|p_D(1-p_D)\le h$ separately for every ordered cell pair suffices, by using the per-cell valence version of Components. In that version total exceptional degree can be unbounded.

## 4. Cost of the groups

In case 1 one can enumerate all maps of an affine basis to find all isometries. The remaining distinct points are determined by their distances to the basis. The group of a cloud embeds in $\mathrm{GL}_d(\mathbb Q)$ using differences from the centroid in a basis of centered points. Their coordinates are rational by the Gram equations. Such a finite group has bounded order for bounded dimension. It preserves a full lattice by summing the images of the standard lattice. In a lattice basis reduction modulo $3$ is injective. A nontrivial element of prime order in the kernel could be written $I+3^a B$ with $a\ge1$ and $B$ nonzero modulo $3$. In the binomial expansion on raising to that prime, the linear term has strictly lower $3$-adic valuation than the higher terms, also for prime $3$. This contradicts the identity. Thus [Cosets, Theorem 1](Cosets.md) and the classical case of Components apply.

In case 2 the cost of comparing each cloud is polynomial by Geometry, Theorem 1. The isometry group embeds faithfully in the real orthogonal group of the centered span. By [Collins's Jordan bound](https://www.degruyterbrill.com/journal/key/jgth/10/4/html), its Fitting subgroup has index at most $\exp(O(d\log(d+2)))$, hence polynomial. By [Linear, Theorem 1](../RigidGraphComparison/Linear.md) it has a nilpotent normal subgroup with quotient having all composition factors embeddable in $S_{t}$ for $t\ge 10^{10}\max(1,d)^2$. Take the Fitting subgroup. The same two layers suffice on the product by taking products and on all its subgroups by intersection. Increase $t$ to cover the exceptional valence, preserving $\log^2(t+2)=O(\log(n+2))$. [Cosets, Corollary 3](Cosets.md) and Components now apply. Project the final joint maps to the vertex sets. Each is a graph comparison and every graph isomorphism is present.


## 5. A spectral band of arbitrary multiplicities

**Corollary 2.** Select any polynomial-time canonically specified adjacency eigenspaces as clouds, by taking the points $P_\lambda e_x$ for their orthogonal projectors. Let the omitted eigenvalues lie in $[-a,b]$ with $a,b\ge0$. Put
$$
 B=ab+\max(0,a-b).
$$
Complete comparison is polynomial time under either of the following hypotheses.

* The selected eigenspaces have bounded dimension and rational projectors, and $B$ is bounded.
* Their maximum dimension is $O(\sqrt{\log(n+2)})$ and $B\le 2^{O(\sqrt{\log(n+2)})}$. This uses the second case of Theorem 1.

In particular in the second case one may allow **arbitrary multiplicity throughout** $[-R,R]$ for $R\le 2^{O(\sqrt{\log(n+2)})}$, bounding multiplicities only outside that band. The number of selected spaces is unrestricted.

**Proof.** For equal codes put $w=e_x-e_y$, $x\ne y$. Then $w$ is supported spectrally on the omitted spaces, $\|w\|^2=2$ and $w^TAw=-2A_{xy}$. On the omitted interval
$$
 \lambda^2\le (b-a)\lambda+ab .
$$
Consequently
$$
 d_A(x,y)\le 2ab+2(a-b)A_{xy}\le 2B.
$$
Apply Theorem 1. Compare the characteristic polynomials first. Name the spaces by the order of their eigenvalues. For the square-free part $f$ of the characteristic polynomial, use $P_\lambda=g_\lambda(A)/g_\lambda(\lambda)$ with $g_\lambda(z)=f(z)/(z-\lambda)$. The point Gram matrix is $P_\lambda$. Polynomial bit complexity for joint distance comparisons by real-root isolation and polynomial sign tests is detailed in [Geometry, Section 4](../RigidGraphComparison/Geometry.md). The same proof permits additional clouds. No comparison of sums involving arbitrarily many distinct algebraic extensions is necessary. $\square$

For a one-sided refinement, if all omitted eigenvalues are nonnegative, the identity $w^TAw=-2A_{xy}$ forces $Aw=0$. If all are at most $-1$, use the same argument on the complement, since $w$ is perpendicular to the all-ones vector. These endpoint observations were already used in [Geometry](../RigidGraphComparison/Geometry.md). The band above allows large multiplicities on both sides simultaneously.

## 6. Weighting outliers

The interval can be replaced by a local excess estimate. For real $s,c$ define
$$
 E=\sum_{\lambda\ {\rm omitted}}(\lambda^2-s\lambda-c)_+P_\lambda,
 \qquad z_+=\max(0,z).
$$
For any cell $C$ of the final equitable refinement, let $m=|C|$ and $\rho_C$ be its internal edge density, counting the diagonal. For $m>0$ the average distance in Section 3 is at most
$$
 2c(1-1/m)-2s\rho_C+\frac{2}{m}\sum_{x\in C} E_{xx}.
$$
Indeed average $w^TA^2w\le s w^TAw+c\|w\|^2+w^TEw$ over two independent uniform members of $C$, including equality. The excess contributes $2\sum_{x\in C} E_{xx}/m-2\mathbf1_C^TE\mathbf1_C/m^2$, and the last term is nonpositive. The single-vertex average is independent of the vertex by Section 3. This proves the bound. One can even choose $s,c$ separately for each final cell.

Thus a bound on these quantities at the scale of $h$ in either case suffices. It is an analytic sufficient condition. The algorithm tests the resulting integer valences directly. A global spectral sum divided by $n$ would not control this estimate on a small cell.

For background on multiplicity parameters see [Babai, Grigoryev and Mount](https://logic.pdmi.ras.ru/~grigorev/pub/eigen.pdf), [Arvind and Rattan](https://arxiv.org/abs/1408.3510) and [the moderate multiplicity criterion](https://www.sciencedirect.com/science/article/pii/S0024379515005388).


## 7. Rectangular blocks with unrelated singular spaces

**Corollary 3.** Start with a polynomial-time invariant partition into sets with fixed names. For every ordered pair $C,D$ form $M=A[C,D]$. Choose a threshold $R\ge0$. For all the matrices $MM^{\mathsf T}$ require the eigenspaces with eigenvalue greater than $R^2$ to have dimension at most $d$. There is no assumption on the remaining spaces, on how many blocks meet a vertex, or on simultaneous diagonalizability. Complete comparison takes polynomial time in either of these cases.

* $d,R$ are bounded and the selected projectors are rational.
* $d=O(\sqrt{\log(n+2)})$ and $R\le2^{O(\sqrt{\log(n+2)})}$, with the dependencies of case 2.

Use thresholds and selections admitting polynomial-time comparison, for instance rational thresholds of polynomial bit length.

**Proof.** Use the selected left spectral projectors as separately named clouds, extending each with zero points off $C$. Include the original fixed colors. For vertices $x,z$ of $C$ with identical codes, the vector $e_x-e_z$ lies in the sum of the omitted spaces for each $D$. Thus
$$
 \|(e_x-e_z)^{\mathsf T}M\|^2\le 2R^2
$$
on each column set separately. After equitable refinement this bounds the average disagreement on every final column cell, since that cell is contained in some $D$. Apply Sections 2–4 with per-cell valence $\lceil 2R^2\rceil$. The spectral calculations use the same exact projector rule as in Corollary 2. $\square$

For instance the assertion permits an arbitrary number of fixed named cells with a regular bipartite graph between each pair, of degree bounded by a common constant on both sides, or the complement of such a graph. More generally the degree on a block may itself be large if large singular values have small multiplicities. Neither the number of blocks nor the sum of the bounds over the blocks enters the exceptional valence.
