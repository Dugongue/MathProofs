# Finding the maps on derived subgroups

Let $N$ be the total written input length in [Theorem 2](Derived.md). For each sort choose a reference isomorphism between the two derived subgroups and write the remaining choices as a group $A_i$ acting on the source. Usually $A_i=\operatorname{Aut}(W_i)$. One can also impose a prescribed local coset of allowed maps. Incompatible local types give immediate rejection. For abelian groups written as cyclic factors, reference identifications are immediate.

The feasible tuples form the empty set or a coset in $A=\prod_i A_i$. Indeed, composing one simultaneous solution backwards with another gives an automorphism of the source respecting all marks and local restrictions. Conversely every such automorphism composes with any one solution. Theorem 2 tests membership and supplies lifts even when the same unknown element maps participate in many different relations.

## 1. Single sorts and small lists

For one sort of order $n$, let $w=|W|$ and let $k$ generators of $W$ be given. There are at most $w^k$ candidate tuples of generator images. Verify well-definition and bijectivity on the derived table. Thus $k\log w=O(\log n)$ suffices for polynomial time. This includes every fixed derived order, cyclic derived groups of unbounded order, and $w\le\exp(O(\sqrt{\log n}))$ since $k\le\log_2 w$. With several sorts, use the sum of these logarithmic costs. No bound on the rank of the full centre is needed.

A sharper list uses invariant colours on $W$ or its character group. For example a character $\chi$ has the invariant

$$
\left|\{x\mid\chi([x,y])=1\ \text{for every }y\}\right|.
$$

This is determined by the tables using cyclic coordinates for characters. Each source generator need only map into its matching colour class. If a generating list has product of candidate counts at most $N^c$, ordinary enumeration is polynomial. For dual coordinates take the inverse dual to return to $W$. In elementary abelian groups the minimum product for a basis is obtained by greedily accepting independent vectors in order of increasing candidate count, by the basis exchange argument. Equivalently one may use projective directions and include the nonzero scalar choices.

**Example with linear derived dimension.** Over $\mathbb F_3$ take $W$ of dimension $k\ge3$. Use three symplectic planes with values in direction $e_i$ for each $i$ and one with values in direction $e_i+e_{i+1}$ for each consecutive pair. Distinct planes pair to zero. This alternating map has radical zero and spans $W$, so the [class-two model](../ListonGraphIsomorphism/Frames.md) gives a group of order $3^{9k-2}$. The half-rank of the form selected by a projective functional $\lambda$ is

$$
3|\operatorname{supp}\lambda|+
|\{i\mid\lambda_i+\lambda_{i+1}\ne0\}|.
$$

It is recovered from the radical size above. The points of half-rank at most five are exactly the coordinate directions in the dual. Two of these are consecutive precisely when some other point on their projective line has half-rank strictly smaller than the sum of their half-ranks. Only a shared edge allows cancellation. Thus the path is intrinsic. Colour its vertices by distance to the nearer endpoint. Each class contains at most two directions, giving product at most $4^k$ including scalars. No decomposition into planes need be supplied.

## 2. Many small choices with shared lifts

**Theorem 3.** Suppose the local groups $A_i$ have order at most a fixed $q$ and are listed. For any fixed $c$, there is a deterministic polynomial-time transporter procedure under the promise that on isomorphic inputs the projected source automorphism group $H\le A$ has index at most $B=\lceil N^c\rceil$. The same procedure works with any polynomial-time membership and lifting test for the feasible coset. No private-variable assumption, sparsity of the constraints or bound on their overlap is required.

For example, the hypothesis holds if the projected group contains the full product on all but $O(\log N)$ coordinates, acting trivially on the exceptions. It also permits a small number of global equations coupling every coordinate. The index promise is significant. An empty set and an unknown singleton are both consistent with the coset property, and a membership test alone may have to inspect the entire product to distinguish them.

### A deterministic list meeting every coset of small index

We construct a polynomial-size multiset in $A$ meeting every coset of every subgroup of index at most $B$, without knowing the subgroup. All estimates concern exact finite averages. Set $h=\lfloor\log_2 B\rfloor$ and choose $\epsilon=1/(4Bq^h)$, with $q\ge2$.

First, for any product of abelian groups of orders bounded by $q$ there is a polynomial-size multiset on which every nontrivial character has average of absolute value at most $\epsilon$. Decompose into cyclic prime powers and group equal moduli. For each base-$p$ digit of a block of $r$ coordinates of modulus $p^a$, use independently the vectors

$$
(\operatorname{Tr}(y x^j))_{0\le j<r},
\qquad x,y\in\mathbb F_{p^f},
$$

where $f\ge1$ is least with $p^f\ge r/\epsilon$ and trace goes to $\mathbb F_p$. A nonzero linear test on the digit has bias at most $(r-1)/p^f$ by the polynomial root bound in $x$ and orthogonality in $y$. For a nontrivial character of the block take the smallest valuation $s$ among its nonzero coefficients. The digit $a-1-s$ contributes a nontrivial linear test over $\mathbb F_p$. Independence of other digits cannot increase its bias. There are constantly many modulus and digit blocks for fixed $q$. Field construction by trying monic polynomials and checking divisibility through half degree is polynomial in $p^f$, which itself is polynomial here.

Lift such a multiset on $\prod_i A_i^{\rm ab}$ by arbitrary sections, giving a distribution $D$. Independently, identify each commutator subgroup $A_i'$ as a **set** with the cyclic alphabet of its size, and use the same abelian construction on these alphabets to obtain a distribution $E$ on $\prod_i A_i'$. Take all products of samples from $D$ and $E$ with multiplicity.

Consider the unitary permutation representation on the cosets of any subgroup of index $b\le B$. Every irreducible constituent is a tensor product of irreducibles of the factors. This follows by decomposing into isotypic spaces for the first factor, observing that the others act on the multiplicity space, and iterating. At most $h$ factors of a constituent can have dimension greater than one since dimensions multiply. A nontrivial one-dimensional constituent has average of norm at most $\epsilon$ under $D$.

For a constituent with nonlinear factors, all other factors act trivially on $E$. On the at most $h$ relevant coordinates, Fourier inversion on the cyclic alphabets bounds the sum of absolute differences from the uniform law by $q^h\epsilon$. Indeed each atom differs by at most $\epsilon$. The uniform average is zero since an irreducible nonlinear representation has no vector fixed by the commutator subgroup. That fixed space is invariant by normality, and the whole space being fixed would force a representation of an abelian group. Thus the operator norm of the average under $E$ is at most $q^h\epsilon$. Multiplying by the average under $D$ cannot increase it.

By orthogonal decomposition the product average differs from projection onto the constants by norm at most $1/(4B)$. Every entry of the projection is $1/b$, so every entry of the average is positive. This proves the hitting assertion for left cosets, and inversion gives the other convention.

### Recovering the whole transporter

Test the list for one solution. On failure reject under the promise. Translate by a witness to get membership in $H$. For each $i$ fix all earlier coordinates to the identity and try each value of coordinate $i$. A nonempty slice in the remaining suffix is a coset of the intersection of $H$ with the suffix product. Its index there is at most $[A:H]$ by injection of coset spaces. Apply the same list construction on that suffix to obtain one representative whenever possible. These representatives generate $H$ by stripping successive coordinates. Lift each representative by Theorem 2 on the source, and include the point-stabilizer generators of the kernel from that theorem. This gives a witness and generators of the entire simultaneous transporter. $\square$

## 3. When local tests have private lifts

There is a separate regime without an index bound. Suppose the shared unknowns are just the derived maps. Each test has private additional maps, and its projected solutions are empty or a coset on a set of coordinates whose product group has polynomial size. Enumerate the local tuples by Theorem 2. The resulting coset constraints are exact, because the private maps can be chosen independently after the shared maps are fixed.

Starting with the product group, maintain the coset of all surviving maps. For a new constraint project the current subgroup onto its coordinates. Enumerate this image by generator traversal, keeping one lift per element. For each generator transition multiply the chosen lift and generator by the inverse lift of their product image. These elements generate the projection kernel by telescoping along words. Intersect the projected current coset with the allowed list. Lift one surviving element and generate all differences of surviving lifts together with the kernel. This gives precisely the next coset. Use standard permutation group generator reduction on the disjoint union of regular coordinate actions to keep the lists polynomial. The argument allows arbitrary cycles of constraints.

For fixed bounds on local group orders and test arities, these are precisely ordered-index bounded coset systems of the kind treated by [Liston, Corollary 1.3](https://doi.org/10.5281/zenodo.23996260). After the local tables have been formed his result supplies an alternative rank-logic feasibility statement for that stage. It does not by itself define the construction of the tables. With genuinely shared lifts, projecting each test separately can lose compatibility, which is why Theorem 3 queries the entire system.
