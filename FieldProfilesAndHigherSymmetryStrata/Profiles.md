# Prescribing equivalence over every intermediate field

Fix a finite Galois extension $E/K$ with group $G$ and a nonempty finite index set $I$. For each $H\le G$ prescribe a partition $\Pi_H$ of $I$. Assume conjugate subgroups have the same partition, $\Pi_H$ refines $\Pi_J$ whenever $J\le H$, and $\Pi_1$ has one block. For an extension $F/K$ use an embedding of $E$ into a separable closure of $F$ and put $H_F=\operatorname{Gal}(E/(E\cap F))$. This is the image of the absolute Galois group of $F$, well defined up to conjugation.

**Theorem 1.** These conditions are necessary and sufficient for the following realization. In each family there are objects indexed by $I$, of a common size, such that two become equivalent over $F$ exactly when they are in the same block of $\Pi_{H_F}$.

* Finite étale algebras split by $E$ and their Frobenius multiplication tensors under ordinary or special-linear independent changes.
* Trace trilinear forms under simultaneous special-linear changes or under independent changes with a special isometry on the first mode and ordinary changes on the others.
* Concise absolutely indecomposable three-tensors in consecutive dimensions with finite special-linear stabilizer, for both ordinary and special-linear equivalence.
* Over number fields, smooth hypersurfaces of any prescribed degree at least three under projective linear equivalence.

In the second family the first spaces have their own trace pairings and the volumes specified below. All the objects in a family become equivalent over $E$. Over global fields the additional condition for local equivalence everywhere is exactly that every decomposition group have a one-block partition. These classes need not exhaust their genus.

## Marks and descent

For a finite $G$-set $X$ put $m_H(X)=|X^H|$. Two restrictions to $H$ agree up to isomorphism exactly when the marks agree for all $J\le H$. Indeed the matrix of marks on transitive $H$-sets $H/L$, indexed by conjugacy classes of subgroups, is triangular by order with diagonal $[N_H(L):L]$ and therefore invertible over the rationals.

At each subgroup conjugacy class assign different integer codes to the different blocks, using zero at the trivial subgroup. Give each index the vector of its block codes. Apply the inverse mark matrix for $G$, clear a common denominator and add the same nonnegative orbit multiplicities to every list until all entries are nonnegative. These are actual $G$-sets $X_i$ of equal cardinality by the trivial mark. Two $H$ marks agree precisely for indices in the same block at $H$. By refinement this implies agreement at all its subgroups, proving the required restriction rule. Necessity follows by conjugation and extension of scalars. For local equivalence take the completions.

Use $Y_i=2X_i+2\cdot1$ with disjoint union understood and add common fixed points to reach size at least six if needed. This preserves and reflects all restriction comparisons by cancellation of orbit multiplicities. All Galois permutations are even, and a matching of restricted sets may always be chosen even by swapping the two fixed points.

For the corresponding étale algebra the ordered exterior product of its geometric coordinate idempotents descends by evenness. Use bases realizing this volume element. Even matchings descend to volume-preserving algebra isomorphisms preserving the perfect trace pairing. They give simultaneous equivalence of the trace forms $(x,y,z)\mapsto\operatorname{Tr}(xyz)$ and the required changes on multiplication tensors. Conversely any ordinary equivalence of multiplication gives $u(x)v(y)=w(xy)$ with three invertible linear maps to the other algebra. Multiplication by $u(1)$ and $v(1)$ is surjective, so both are units. Then $w(x)/w(1)$ gives a unital algebra isomorphism. Dualizing the third map against the trace pairings gives the same conclusion for trilinear equivalence, even in characteristics two and three.

For consecutive dimensions use the single-color construction of *Exact genera and common fields of equivalence for consecutive tensor dimensions*. For $t=|Y_i|$ put $n=2t+10$. Attach two matched copies of $t$ vertices to successive anchors and extend the second anchor by eight pendant edges. The simplex and adjacency tensor of that result has dimensions $(n-1,n,n+1)$, special stabilizer $S_t$ and ordinary stabilizer the direct product with a split scalar torus. Twist by the permutation actions on $Y_i$. The two copies ensure determinant-one lifts, and descended bases can be volume normalized by rescaling a basis vector. An ordinary equivalence must conjugate the permutation cocycles by projection to $S_t$. Conversely such conjugacy descends a special equivalence. Geometric conciseness and indecomposability persist.

For smooth equations take the simplex form of *Exact local genera of simplex tensors and smooth hypersurfaces*. With $r=t+1$, on $\sum x_i=0$ use
$$
\sum_{i=1}^t x_i^d+(2r)^{-(d-1)}x_r^d=0.
$$
A singular point would have all weighted $(d-1)$-st powers equal and nonzero, impossible under a complex embedding by the triangle inequality. The projective linear stabilizer is $S_t$ by the simplex recovery argument of that paper. Briefly the coordinate classes have one dependence. A sum of their squares with proper support has rank the support size, and full support gives rank at least $r-2$. Thus for cubics the rank-two polar slices recover the pair planes and hence the coordinate lines by intersection. For higher degree the rank-one lines in the paired flattening image recover the individual squares. The dependence forces a common scaling and the exceptional weight fixes the last label. The permutation lifts therefore give twists in split projective spaces with exactly the claimed comparison rule.

## Minimal fields and a sharp bound

For a subcollection take the inclusion-maximal subgroups $H$ on which it lies in one block. The inclusion-minimal equivalence fields are precisely the $E^H$ for those actual subgroups, including conjugates. Every successful extension already contains its successful intersection with $E$. The minimum degree is consequently the least index on this list.

For two indices when $G=\mathbf F_p^b$, $b\ge1$, and only the full group separates them, the least cardinality of each underlying $G$-set before padding is
$$
p\prod_{i=1}^{b-1}(1+p^i).
$$
Indeed the difference of marks is supported at $G$ with some nonzero value $m$. At a subgroup of codimension $j$ the difference of orbit multiplicities is
$$
m(-1)^j p^{\binom j2-j}.
$$
This follows by Möbius inversion of $m_J(X)=\sum_{H\supseteq J}[G:H]a_H(X)$ for orbit multiplicities $a_H$. The subspace Möbius formula follows by substituting $-1$ in
$$
\sum_{j=0}^b {b\brack j}_p p^{\binom j2}z^j=\prod_{i=0}^{b-1}(1+p^i z)
$$
in each positive dimension. The identity follows by the Gaussian binomial recurrence obtained by intersecting with a fixed hyperplane. At $j=1$ integrality forces $p\mid m$, and $m=p$ suffices at every $j$. Removing common orbits minimizes the size. The sum of absolute multiplicities weighted by orbit sizes is $|m|\prod_{i=0}^{b-1}(1+p^i)$ by the same identity at one. Equal cardinalities divide this by two. This sharp lower bound concerns the permutation model only.

## One genus for all alternating spaces

Suppose $G=\mathbf F_p^b$ with $b\ge2$ and all decomposition groups cyclic. Use the reference $X=\coprod_{\dim L=1}G/L$. For each plane $W$ replace the $p+1$ summands belonging to lines in $W$ by one regular set and $p$ copies of $G/W$, obtaining $X_W$. The difference of marks vanishes except at $W$, where it is $p[G:W]$. Indeed outside $W$ the affected summands contribute nothing, and at the trivial subgroup and lines inside $W$ the sizes and marks cancel. Thus $X_W$ agrees with the reference on $J$ precisely when $W\not\subseteq J$. All of these objects are locally equivalent.

Given **any** space of alternating forms on $G$, take the reference and the objects indexed by planes on which some form is nonzero. Their successful subgroups are precisely the common totally isotropic subspaces. Consequently the minimum common degree is $p^{b-h}$ for maximum common isotropic dimension $h$. No decomposability of the forms is required. In fact arbitrary forbidden collections of planes work. The same reference and list of classes serve every such problem. For a concrete supply at $p=2$, adjoin square roots of distinct primes chosen successively congruent to one modulo eight times all earlier primes. Dirichlet's theorem and quadratic reciprocity give independent square classes with cyclic decomposition groups.

For background see the Burnside table of marks, A. Bartel and T. Dokchitser, *Brauer relations in finite groups*, and J.-P. Serre, *Galois Cohomology*. The multiplication formulation is motivated by *Frobenius multiplication and special orthogonal comparison*. This theorem realizes partitions of selected classes under restriction. It does not prescribe transfer maps or equate comparison problems for arbitrary Frobenius algebras.
