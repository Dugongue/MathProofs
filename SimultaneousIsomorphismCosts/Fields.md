# Simultaneous isomorphism over every intermediate field

## 1. Classification with an enumerable parameter

Let $L/\mathbb Q$ be **any fixed finite Galois extension**, $G$ its group and $I$ a nonempty finite label set. For every $n\in\mathbb N$ and every subgroup $H\le G$ prescribe a partition $\pi_H(n)$ of $I$. Impose exactly these conditions.

1. The set of tuples $(n,H,i,j)$ with $i,j$ in a common block is computably enumerable.
2. Conjugate subgroups have equal partitions, and for $J\le H$ the partition $\pi_J(n)$ is coarser than or equal to $\pi_H(n)$.
3. At the trivial subgroup all labels are equivalent.

**Theorem 1.** One fixed smooth projective family over a product of rational projective lines, depending only on $L$ and $I$, realizes every such prescription. There are computable rational parameters $t(n,i)$ such that the fibres $Y_{n,i}$ satisfy
$$
       (Y_{n,i})_{L^H}\simeq(Y_{n,j})_{L^H}
       \quad\Longleftrightarrow\quad i\sim_{\pi_H(n)} j.
       \tag{1}
$$
For **every** characteristic-zero field $k$ use the same formula with $H$ the image in $G$ of the absolute Galois group of $k$, well defined up to conjugation after a choice of embedding of $L$ in $\bar k$. Conversely conditions 1–3 are necessary on the intermediate fields for any such computable sequence split up to isomorphism over $L$ within each row.

The following additional requirements hold simultaneously.

* All rational fibres of the family are piecewise isomorphic over $\mathbb Q$ and share a dense open up to isomorphism. Their complex manifolds are mutually diffeomorphic, simply connected and of Kodaira dimension zero.
* Every rational fibre has finitely many companion classes with a bound independent of the parameter. A companion is a smooth projective variety isomorphic over every completion, including the real place.
* To demand that within each row the labels be companions, the only extra condition is that $\pi_{D_v}(n)$ have one block at every decomposition subgroup $D_v$ of $L$. In this version one may take a fixed family whose labelled comparisons are locally isomorphic even before imposing the enumerable prescription. Outside one finite set of primes the isomorphisms extend over $\mathbb Z_p$, so all the corresponding finite-precision comparisons are compatible.

In particular the objects compared in a row can be piecewise isomorphic, locally isomorphic everywhere and known to lie in a uniformly bounded finite companion set. The entire table of their global comparisons after field extension can nevertheless carry arbitrary enumerable information of the stated kind. The row index is essential. The result does not assert that one finite companion set contains infinitely many distinct classes.

For algorithmic context see [Yasuda on isomorphism of projective schemes](https://arxiv.org/abs/2107.09277). The finite-set argument is related to the permutation-character distinctions of [Lin, Shinder and Zimmermann, §2](https://arxiv.org/abs/2012.04806). The geometric input used below is an earlier informal construction, included with proofs in this collection. The conclusions have the same verification status as that input.

## 2. Isolating a subgroup

For a finite $G$-set $A$ its mark at $J$ is $|A^J|$. For every conjugacy class of nontrivial subgroups with representative $H$, there exist equally large finite $G$-sets $P_H,Q_H$ such that
$$
 P_H|_K\simeq Q_H|_K
 \quad\Longleftrightarrow\quad
 K\text{ contains no conjugate of }H .             \tag{2}
$$

Indeed form the matrix with rows and columns indexed by subgroup classes and entries $|(G/U)^J|$. With sizes ordered it is triangular since a fixed coset requires $J$ to lie in a conjugate of $U$. Its diagonal entries are $|N_G(U)/U|>0$. Solve over the rationals for a vector with marks zero except for one at $H$. Clear denominators and separate positive and negative coefficients into two actual disjoint unions of orbits. The trivial mark agrees, giving equal sizes. On restriction to $K$, the marks are exactly the original ones evaluated on subgroups of $K$. The same triangular argument over $K$ shows that the marks determine the set, proving (2).

For the local version omit every $H$ lying in a conjugate of some $D_v$, since its prescribed relation must always have one block. The remaining index list is fixed independently of the prescription. It is effective, since unramified decomposition groups are cyclic, every cyclic subgroup occurs up to conjugacy by Chebotarev, and there are only finitely many ramified places.

## 3. Converting an enumerable partition to a geometric label

Use the fixed smooth projective family $X_t$ of [the geometric construction](Symmetries.md), with the [product lemma](Companions.md). On rational parameters geometric isomorphism is universal for computably enumerable equivalence relations under computable reductions, and isomorphisms exist over $\mathbb Q$ whenever they exist geometrically. In products all isomorphisms permute entire factors, and every geometric automorphism of an individual factor is rational with torsion-free automorphism group. Write $X^A$ for the restriction of scalars from the étale algebra of $A$ after base change of $X$.

In particular, to classify a product of these twisted powers, group the parameters by geometric isomorphism type. For each type add the corresponding finite sets by disjoint union. Two such products are isomorphic over $k$ exactly when all these sets match as Galois sets over $k$. The proof in [Companions, §2](Companions.md) gives the classification of all forms, including forms outside the displayed construction.

For all retained $H$ put a computably enumerable equivalence on symbols $(n,H,i)$, identifying symbols only inside a fixed $(n,H)$ and there precisely according to $\pi_H(n)$. By universality choose rational parameters $x_{n,H,i}$ giving exactly this equivalence. There are no cross-identifications between different retained subgroups.

For each $H$ use one coordinate $x_{H,j}$ per label in the base. In one fixed family use exponent $P_H$ at the first coordinate and $Q_H$ at every other coordinate. For the comparison with label $i$, permute the input tuple to put $x_{n,H,i}$ first and put the other parameters in the remaining slots. The resulting fibre is
$$
 Y_{n,i}=\prod_H
    \left(X_{x_{n,H,i}}^{P_H}\times
    \prod_{j\ne i} X_{x_{n,H,j}}^{Q_H}\right).
 \tag{3}
$$
In case the list of $H$ is empty use one common constant factor $X_1$. Smoothness and projectivity hold for the whole family by finite étale descent, using the exterior tensor product of ample bundles. As in [Companions, §§2 and 4](Companions.md) all factors have a common open and the piecewise identifications persist under a fixed restriction of scalars. Thus these conclusions apply even across different rows. The complex assertions follow after splitting.

For fixed $H$, a block of $\pi_H(n)$ of size $b$ contributes $b$ copies of $Q_H$ unless it contains the selected label, when it contributes $P_H+(b-1)Q_H$. Thus the two labelled choices give isomorphic products at this $H$ precisely if their labels are in the same block or $P_H,Q_H$ become isomorphic. This uses cancellation of finite orbit multiplicities. There is no interference from the other $H$ by the choice of the parameters.

Over a field whose image is $K$, (2) therefore asks for agreement at all retained $H$ subconjugate to $K$. By monotonicity and conjugacy invariance this is exactly agreement at $K$. If $K$ was omitted, all constraints below it are automatically true. This proves (1) and the general field assertion.

For necessity, isomorphism is an equivalence relation, survives further base change and is invariant under conjugation. A positive comparison over a fixed number field is enumerable. For instance enumerate homogeneous ideals for possible graphs in the product and test whether both projections are isomorphisms, or enumerate finite affine descriptions of a morphism and inverse with certificates for the cover, gluing and inverse identities by polynomial ideal membership. Every isomorphism between the given projective schemes has such finite data. This yields condition 1.

## 4. Uniform finiteness and compatible local comparisons

Let $N$ be the total number of geometric $X$ factors, a fixed number. Any companion becomes geometrically isomorphic to the given product by specialization of an isomorphism over one completion. For each geometric type the product lemma describes the companion by a finite absolute Galois set. Compare that set with the given one on a common finite Galois quotient mapping onto $G$. Local isomorphism gives equal fixed-point counts for all elements by Chebotarev. The kernel of the quotient map to $G$ acts trivially on the given set, so fixes every point of the other set. Thus all sets factor through $G$. For multiplicities $d_j$ the number of tuples is bounded above by $\prod_j(d_j!)^{|G|}\le (N!)^{|G|}$.

In the local version, restriction to each $D_v$ makes every retained $P_H,Q_H$ pair isomorphic. For (3) the isomorphism can use just the permutation of copies and the identity on each underlying $X_{x_{n,H,j}}$. This works for any common input tuple permuted as in (3). Spread the fixed projective family out after removing finitely many primes and remove also the ramified primes of $L$. Rational tuples extend over each remaining $\mathbb Z_p$ by properness of the base. Equivariant bijections of the indexing sets give isomorphisms of the corresponding unramified finite étale algebras over $\mathbb Z_p$. Restriction of scalars now gives the asserted integral comparisons. No new exceptional prime depends on the tuple.

## 5. Independent quadratic purchases

**Corollary 2.** Fix $m$ and a finite number of labels. One can fix $m$ linearly disjoint quadratic purchases and a single smooth projective family over $\mathbb Q$ so that **every uniformly computably enumerable monotone system of partitions** $\pi_S(n)$ on the subsets of these purchases is the exact isomorphism table for appropriate computable tuples of fibres. No conditions on the empty or full partition are needed beyond monotonicity. All labels in each row are companions with the uniform finiteness and integral properties above.

Take $m+2$ distinct primes, each congruent to one modulo eight and to one modulo all preceding primes, using Dirichlet's theorem. In the multiquadratic compositum $L$ all decomposition groups are cyclic. At each ramified odd prime every other radicand is a square there by quadratic reciprocity, at two all are squares, and all are positive. Use the first $m$ fields as purchases, leaving two extra signs free. The subgroup $K_S$ fixing the purchased roots has dimension at least two, and $K_S\le K_T$ exactly when $T\subseteq S$.

On each noncyclic $H$ take the intersection of the prescribed relations for all $S$ with $H\le K_S$. An empty intersection means the universal relation. On cyclic $H$ take the universal relation. These are enumerable by finite simultaneous positive tests and satisfy the required monotonicity. At $K_S$ the relation is exactly the original one. Apply Theorem 1.

For a concrete consequence take two labels and any $m+1$ nested computably enumerable sets $U_0\subseteq\cdots\subseteq U_m=\mathbb N$. Declare the labels equivalent at $S$ precisely for $n\in U_{|S|}$. Then the minimum number of purchases making the pair isomorphic is **any prescribed upper semicomputable integer function with range in $\{0,\ldots,m\}$**. The same family and same purchases work for every such function. All joint degrees equal $2^{|S|}$. The variability comes from the geometric parameters themselves.

## 6. Minimum degree among all extensions

**Corollary 3.** For any fixed $m\ge1$, one family realizes every function $2^{b(n)}$ with $b: \mathbb N\to\{0,\ldots,m\}$ upper semicomputable as the least degree of **any finite extension of $\mathbb Q$** over which two specified companions in row $n$ become isomorphic. More precisely the possible degrees are exactly the positive multiples of $2^{b(n)}$.

Use the same type of extension $L$ with $m+1$ signs. At $H$ identify the labels if and only if $[G:H]\ge 2^{b(n)}$. This is enumerable, and every cyclic subgroup identifies them. For any finite extension $E/\mathbb Q$ the image is $\operatorname{Gal}(L/(L\cap E))$. Its index divides $[E: \mathbb Q]$ and is a power of two. The test therefore implies divisibility by $2^{b(n)}$. A subfield of $L$ of that degree suffices and admits extensions of every positive degree, for example by Eisenstein. This proves the claim.

Thus one can make even the question of whether an extension of degree at most a fixed bound suffices computably enumerable complete, on pairs promised to be isomorphic over every completion and over a common fixed finite extension. Choose $b(n)=0$ on a complete set and $m$ elsewhere, with $2^m$ larger than the positive bound.
