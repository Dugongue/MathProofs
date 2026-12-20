# Exact transfer of partition rank and border partition rank to a finite polynomial problem

Fix $d\ge2$ and a collection $\mathcal A$ of nonempty subsets of $[d]$. Give an independent variable $X_A$ to each $A\in\mathcal A$, with degree one in each row in $A$ and zero elsewhere. For a row set $I$, let $V_I$ be the space of polynomials of multidegree one on $I$ and zero off it. Its monomial basis consists of products $X_\pi=\prod_{A\in\pi} X_A$ indexed by partitions of $I$ into allowed blocks.

For a polynomial $P\in V_{[d]}$ make the substitution

$$
X_A\longmapsto M_A=\sum_{i=1}^m\prod_{a\in A} x_{ai}.
$$

This gives a $d$-linear form $P(M)$ in $d$ rows of length $m$ over any field.

**Theorem.** Fix a layout of $r$ nontrivial bipartitions $I_j\mid I_j^c$ of the rows. At all sufficiently large widths, with an explicit bound depending only on $d,r$, the following are equivalent.

1. $P(M)$ is a sum of $r$ products of arbitrary multilinear forms in this layout.
2. $P=\sum_{j=1}^r G_j H_j$ with $G_j\in V_{I_j}$ and $H_j\in V_{I_j^c}$.

The equivalence holds over the original field. It also holds when both images are replaced by their Zariski closures over an algebraic closure. In particular it respects the exact layout of a degeneration, including repeated splits.

This reduces all sufficiently wide instances to the **same finite problem**, with no width parameter in the polynomial spaces. One consequence is an exact eventual description of the two partition ranks of every rectangular permanent in every characteristic smaller than its order. The argument uses a separate set of columns for each allowed block and removes the effects of splits of a block by linear functionals chosen in sequence.

## Width and the diagonal obstruction

Order the allowed blocks $A_1,\ldots,A_s$ arbitrarily. Write $b_d$ for the number of set partitions of $[d]$. Define widths backwards, using one for singleton blocks and otherwise

$$
N_i=1+b_d+r b_d\prod_{j>i}N_j^{|A_j|}.
$$

It suffices to take $m\ge\sum_i N_i$. No optimality of this bound is claimed.

We use the fact that the order-$a$ diagonal $D_N=\sum_{i=1}^N e_i^{\otimes a}$ has geometric border partition rank $N$ for $a\ge2$. Indeed the zero set of the contraction in the first $a-1$ modes has codimension $N$, by the $N$ equations on disjoint groups of variables that their coordinate products vanish. For a sum of $u$ partition products this codimension is at most $u$, by choosing one factor missing the last mode per product and applying the height theorem at the origin. This inequality persists for Zariski limits by projectivizing the homogeneous contraction equations and using upper semicontinuity of projective fibre dimension. For $u<N$ the required lower bound on affine dimension is positive. The opposite inequality follows from the diagonal expansion.

In particular, a subspace spanned by fewer than $N$ partition products cannot contain $D_N$. A Grassmannian limit of such subspaces also cannot contain it if that number of products is uniformly bounded below $N$. Indeed all vectors in the limiting space are in the corresponding border rank locus, as is seen by extending any vector to a regular section on a Grassmannian chart.

## Reading off formal coefficients

Choose disjoint column sets $C_i$ of sizes $N_i$. On the space of multilinear forms on rows $A_i$ using columns $C_i$ we will choose a linear functional $\ell_i$. Normalize it to equal one on the corresponding diagonal form. Require also that it kill all products of diagonals on any nontrivial partition of $A_i$, all using the same set $C_i$. There are at most $b_d$ such products, each of partition rank one. A singleton only needs normalization.

For a full multilinear form $T$ define a polynomial $\mathcal R(T)$ by giving its coefficient at $X_\pi$ as follows. For each block $A_i$ in $\pi$ restrict the rows in that block to the columns $C_i$. Apply the tensor product of the functionals $\ell_i$ for its blocks to the restricted form. Use the identical rule for forms on any subset of rows and partitions of that subset.

These requirements alone give $\mathcal R(P(M))=P$. Indeed a term $M_B$ vanishes on the indicated restriction if $B$ meets two blocks of $\pi$, by disjointness of the column sets. Consequently only refinements of $\pi$ survive. A strict refinement gives a product killed by at least one functional, while the term indexed by $\pi$ itself gives one.

To prove the converse direction we will tailor the functionals to a given decomposition. They will satisfy

$$
\mathcal R(g_j h_j)=\mathcal R(g_j)\mathcal R(h_j)
$$

for its individual products. At a partition $\pi$ refining the bipartition of that product the identity is automatic by the tensor product rule. If $\pi$ has a split block, the formal product has zero coefficient there. It is enough to force that same zero on the left.

## Killing the first split block

Choose $\ell_i$ in increasing order of $i$. For each product and each allowed partition $\pi$ whose **first split block** is $A_i$, restrict the rows according to $\pi$ and apply the already chosen functionals on earlier blocks of $\pi$. Each earlier block lies wholly on one side of this product. Thus the partial result is still a product across the remaining split. Fix every later row to a basis vector in its assigned column set, in all possible ways. The resulting tensors on $A_i$ are partition products because the split meets $A_i$ on both sides. Require $\ell_i$ to kill all of them.

Including the original diagonal-product conditions, there are at most

$$
b_d+r b_d\prod_{j>i}N_j^{|A_j|}=N_i-1
$$

such products for a nonsingleton. Thus one can meet all conditions and still normalize on the diagonal, by the diagonal obstruction. This works over any field. For a singleton no split is possible. The vanishing after every later basis choice entails vanishing after any later functional. Hence the required product identities hold and applying $\mathcal R$ to the decomposition gives a formal decomposition. Substitution gives the reverse implication directly.

## Passing through a degeneration

We give details because normalization of a varying linear functional need not in general be bounded in a degeneration. Work over the algebraic closure. Suppose $P(M)$ belongs to the Zariski closure of the layout image. Start with the set of points of this image, keeping the individual representations as witnesses. We successively adjoin the functionals as extra coordinates, maintaining a point of the closure whose first coordinate is $P(M)$.

At step $i$ consider the spans of the required products from the preceding construction, using the witnesses and the functionals already adjoined. There are finitely many possible span dimensions. Choose one dimension for which the current target point remains in the closure after restriction to that dimension. Adjoin the spans in the corresponding Grassmannian. Since it is projective, a point over the current target exists in the closure of these augmented data. Its limiting span misses the diagonal by the uniform obstruction above.

Near that span there is a regular choice of a linear functional vanishing on the varying space and equal to one on the diagonal. For instance extend a basis of the limiting span together with the diagonal to an ambient basis. Vary the span basis on a chart, keep the other vectors fixed and take the dual coordinate for the diagonal where the determinant stays nonzero. Adjoin this functional, restrict to the chart and forget the Grassmannian. Regularity preserves the asserted closure membership. All representatives in this new family satisfy the required annihilations. For singletons simply adjoin the fixed functional.

At the end the coefficient extraction depends polynomially on the tensor and on all the functionals. It sends every represented point to the formal layout image and the limiting point to $P$, because the normalization and the original diagonal-product conditions persist by closedness. This proves the border implication. Polynomial substitution gives its converse, finishing the theorem.

## Consequences for distinctness tensors

In characteristic $p<d$ take all nonempty blocks of size at most $p$, and put

$$
P=\sum_{\pi}\prod_{A\in\pi}(-1)^{|A|-1}(|A|-1)!\,X_A.
$$

Then $P(M)$ has coefficient one on tuples of distinct indices and zero on the others. To see this, for a given equality partition of the indices, sum over its refinements. On each equality block the resulting coefficient is the sum of the signs of all permutations, by grouping permutations into cycles. This is one for a singleton and zero otherwise. Blocks larger than $p$ have coefficient zero already. This is the partition-indicator expansion, related to [Omar, Partition Rank and Partition Lattices](https://arxiv.org/abs/2208.06932).

Every monomial has at least two blocks. Thus the polynomial has an ordinary partition decomposition of length at most $b_d$, by separating one block in each monomial. Taking $r=b_d$ in the width bound covers all shorter layouts as well. For all such widths both partition ranks are exactly the corresponding minima in the finite polynomial spaces above. In particular every optimal border layout must have some split refined by each allowed partition, since otherwise that monomial coordinate vanishes identically even on the closure.

For a fixed finite field this gives a terminating algorithm to compute the eventual ordinary rank by enumeration of the finite coefficient spaces. The eventual geometric border rank in each characteristic can be obtained by polynomial elimination of the formal factor coefficients and testing the resulting equations at $P$. These conclusions are about finite determination and exact equality, without any claim of a practical complexity bound. $\square$
