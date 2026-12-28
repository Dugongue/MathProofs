# Entire permutation fibres and their images over intermediate fields

Let $k$ be a number field. A fibre consists of the isomorphism classes of finite étale algebras locally isomorphic at every place to a given algebra. Equivalently it is a localization fibre in $H^1(k,S_n)$, or, after choosing the algebra as origin, the locally trivial pointed set for its twisted permutation group. We allow products of fields.

## A family with nonabelian splitting group

**Theorem.** Given positive integers $t_1,\ldots,t_r$, there is a Galois extension $L/k$ with group $G=S_3^r$ and an entire fibre of rank $n=8\sum_i t_i$ algebras indexed without repetition by

$$
\prod_i\{0,\ldots,t_i\}.
$$

Every member has splitting field $L$. For every finite extension $E/k$ put $H=\operatorname{Gal}(LE/E)\le G$. Delete indices on which $H$ fails to project onto $S_3$. Group the remaining indices by equality of kernels of the projections on $H$. Two labels become equal over $E$ exactly when their sums agree on each resulting block. The image therefore has size

$$
\prod_{\text{blocks }B}\left(1+\sum_{i\in B}t_i\right).
$$

In particular a single factor gives every size $m\ge2$ in rank $8(m-1)$. In that case the entire fibre after extension has size $m$ if $H=S_3$ and one otherwise.

**Construction of the fields.** Over $\mathbb Q$ take successive cubics $x^3-x-c$ with $c\equiv1\bmod 6$. They are irreducible modulo three. Choose a fresh prime $p\equiv1\bmod 12$ unramified in the compositum of the normal closure of $k$ and the previous splitting fields. The discriminant $4-27c^2$ has a simple root as a polynomial in $c$ modulo $p$ by quadratic reciprocity. Choose a lift avoiding divisibility by $p^2$ and use the Chinese remainder theorem. The discriminant is nonsquare and the new $S_3$ splitting field intersects the preceding compositum trivially, since every nontrivial normal subextension contains its quadratic resolvent, ramified at $p$. This gives the required product after extension to $k$.

Each coordinate decomposition group is cyclic. Indeed at a ramified prime the residue characteristic exceeds three, and the cubic has a double and a simple root modulo the prime since a triple root is impossible. The simple root lifts, forcing the decomposition group into a point stabilizer. Unramified and infinite places give cyclic groups as well. Coordinate inertia has order at most two. Both properties persist under base change.

**Exhaustion of the fibre.** We use finite Galois sets via the embeddings of an algebra into a separable closure. Write $S=S_3$ and take

$$
A=S/1\sqcup 2(S/S),\qquad B=2(S/C_2)\sqcup S/C_3.
$$

Multiples denote disjoint copies. Their fixed point counts at the identity, a transposition and a three-cycle are respectively $8,2,2$ for both. These counts determine restriction to each cyclic subgroup by orbit lengths. Inflate to the indicated factors and take

$$
X_j=\coprod_i \big(j_i A_i\sqcup(t_i-j_i)B_i\big).
$$

All are faithful and locally equivalent, even though the full decomposition groups need not be cyclic.

Every locally equivalent Galois set $Y$ factors through $G$ and has the same permutation character. Indeed in a common finite Galois quotient Chebotarev gives equal fixed point counts on each element. Every element acting trivially on $X_0$ then fixes every point of $Y$.

For $g,h$ in different factors, the number of points moved by $gh$ on $X_0$ is the sum of the numbers moved by $g,h$. This equality transfers to $Y$. Since the moved set of $gh$ lies in the union of the other two, their moved sets are disjoint. By normality of each factor, the points moved by some element of that factor form a $G$-stable subset. Thus each nontrivial orbit uses exactly one factor.

In coordinate $i$ let $a,b,c$ count regular, cubic and quadratic orbits respectively. The moved point counts for a transposition and a three-cycle give

$$
6a+2b+2c=6t_i,\qquad 6a+3b=6t_i.
$$

Hence $a=j_i$, $b=2(t_i-j_i)$ and $c=t_i-j_i$ for a unique allowed label. The rank leaves $2\sum_i j_i$ fixed points. This proves exhaustion and uniqueness. The same argument works after extension if the image is still the full product. A cyclic image gives a singleton by Chebotarev and cyclic orbit inversion.

**Restriction.** For every $K\le H$ the difference in $K$-fixed counts between labels $j,j'$ is

$$
2\sum_{i\mid \mathrm{pr}_i(K)=S}(j_i-j'_i).
$$

Indeed every proper subgroup of $S$ is cyclic. All subgroup counts determine a finite $H$-set, since the matrix of counts on transitive sets, ordered by subgroup size up to conjugacy, is triangular with diagonal $|N_H(K)/K|$. Equal block sums thus suffice.

For necessity put $V=H\cap C_3^r$ and take a Sylow two-subgroup $T$ of $H$. Then $H=V\rtimes T$. Each surviving projection on $V$ is a nonzero linear form $\ell_i$ over $\mathbb F_3$. Conjugation by $T$ acts on this form by the sign character of the projection, which is determined by the line spanned by $\ell_i$. The projection kernel is the semidirect product of $\ker\ell_i$ with the kernel of this sign on $T$. Thus the blocks correspond exactly to distinct projective forms.

For $K=\langle v,T\rangle$ a surviving projection is surjective precisely when $\ell_i(v)\ne0$. The indicators of these conditions for distinct projective forms are linearly independent as functions of $v$. Indeed each indicator equals $(2-\chi-\chi^{-1})/3$ for $\chi(v)=\exp(2\pi i\ell_i(v)/3)$, and the nonconstant characters occur in disjoint pairs. This proves necessity. Each block sum fills its whole interval independently.

## New classes over an intermediate field

Take four factors with $t_i=1$. Embed $H=\mathbb F_3^2\rtimes\{\pm1\}$ by using the four projective forms on $V=\mathbb F_3^2$ and common inversion in the four affine groups of the line. Over $L^H$ all decomposition groups are cyclic. They are abelian by the cyclic coordinate condition. Any abelian subgroup containing a reflection lies in its order-two centralizer. A decomposition subgroup inside $V$ has trivial inertia by the coordinate inertia bound, hence is cyclic.

From $X_0$ replace one cubic orbit per coordinate by the affine action on $V$ and three fixed points. Both parts have degree twelve. Each nonzero translation fixes three points in either part, and each reflection fixes four. This gives local equivalence by cyclicity. The new orbit of size nine cannot come from any $X_j$. Thus restriction need not exhaust the new fibre.

## General prescription and its limits

For any finite Galois extension $L/k$ and subgroup $H$, the entire fibre over $L^H$ of a restricted set consists of the nonnegative integral multiplicities of $H/U$ up to conjugacy matching its fixed counts at every subgroup of every decomposition group for $L/L^H$. This follows from Chebotarev as above and triangularity applied locally. For a general finite $E$ use $LE/E$.

One can prescribe all equalities among a **labelled subfamily** simultaneously. Give each $H\le G$ an equivalence relation on a finite label set, invariant under conjugating $H$, becoming coarser on passing to smaller subgroups and universal on decomposition groups. These necessary conditions suffice. For each subgroup conjugacy class assign distinct integers to its equivalence classes. Regard each label's integers as proposed fixed counts. Invert the triangular matrix over the rationals and clear one common denominator. Add the same sufficiently large positive multiple of the sum of all transitive sets to each result. This gives faithful sets of equal rank by the trivial subgroup condition. Equality on restriction to $H$ means agreement of all counts for subgroups of $H$, equivalent by monotonicity to the prescribed relation at $H$. Additional classes may occur.

The single-factor relation belongs to classical Brauer relation theory, treated by [Bartel and Dokchitser](https://ems.press/journals/jems/articles/12387). For arithmetic equivalence and comparisons of local conditions for fields see [Sutherland](https://arxiv.org/abs/2104.01956). The arguments above concern exhaustion for disconnected algebras and the simultaneous restriction of a product family. They make no priority claim for the underlying relation, the table of marks or the local comparison method.
