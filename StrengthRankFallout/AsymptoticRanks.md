# Exact geometric, analytic and asymptotic slice ranks of the wired determinants

Let there be $r=p+1$ row blocks, $p\ge2$ low columns, $g\ge1$ synchronized high blocks, and $m$ copies. Allow the wire dimension $N_{ij}\ge1$ to depend on copy $i$ and active row $j$. As before a high-column entry is a degree-$(g+1)$ diagonal form, and the other entries are independent scalar coordinates. These statements concern the tensors themselves over every field, without lower bounds on these wire dimensions.

## Finite tensor ranks and bias

In the contraction excluding a global high block, the vanishing conditions for a copy are
$$
 c_{ji}(M_i)x_{ji\alpha}\prod_{a=1}^{g-1}y_{a,ji\alpha}=0
 \qquad (j,\alpha).
$$
The locus of rank at most $p-1$ for the $r\times p$ matrix $M_i$ has codimension two and all cofactors vanish there. On rank $p$, the support $S$ of the cofactor direction has codimension $r-|S|$ within the rank-full locus, since the map to that projective direction has isomorphic fibres consisting of ordered bases of a hyperplane. Adding the independent disjoint-coordinate product equations for rows in $S$ gives codimension $r-|S|+\sum_{j\in S}N_{ij}\ge r$. Thus the geometric rank is exactly $2m$. The contraction can exclude any block: with two candidate blocks varied and other blocks fixed, the two possible kernel dimensions give the same codimension on each matrix rank stratum.

Ordinary subrank and geometric border subrank are both $2m$. The upper bound is geometric rank. Its monotonicity under restriction follows from the affine intersection dimension bound and from weakening the contraction equations under an output restriction. It cannot increase at specialization: work on the product of projective spaces of the input blocks, where fibre dimension is upper semicontinuous, and also count the affine coordinate-zero components, whose dimensions are fixed by the format. A size-$s$ diagonal tensor has geometric rank $s$.

For the lower bound, in each copy the high blocks retain one wire at row 1 and one at row 2. Row 1 retains its active high coordinate and its low label $p$. Row 2 retains its active high coordinate and its low label 1. Each other row $j$ retains low labels $j-1$ and $j-2$. At high row 1, the low columns force all labels $j-1$ by downward induction from column $p$. At high row 2, they force all labels $j-2$ by upward induction from column 1. There are exactly two disjoint support tuples, and their coefficients are units. The tensor therefore restricts to a diagonal of size $2m$. [Geometric rank and subrank for triples](https://arxiv.org/abs/2002.09472)

For a finite field of cardinality $Q$, let $\theta=1-(1-1/Q)^g$. Put
$$
 b_i=1-
 \frac{|\operatorname{GL}_p(\mathbb F_Q)|}{Q^{rp}(Q-1)}
 \left[Q^r-\prod_{j=1}^{r}\left(1+(Q-1)\theta^{N_{ij}}\right)\right].
$$
Then the analytic rank is $-\sum_i\log_Q b_i$. Indeed the bias is the probability that the contraction is zero, by character orthogonality. The full-rank matrices of each projective cofactor direction number $|\operatorname{GL}_p|$. A direction with support $S$ requires independent coordinate products on exactly $\sum_{j\in S}N_{ij}$ wires to vanish. Each product has $g$ factors and vanishing probability $\theta$. The number of directions of exact support $S$ is $(Q-1)^{|S|-1}$. Add these conditional contributions and the rank-deficient probability. Independent copies multiply their biases. In particular the geometric rank $2m$ is recovered as $Q$ tends to infinity with the format fixed.

## Exact asymptotic slice rank, including unequal wires

Use the grouped tensor power, so the number of blocks is fixed. Write $a_{ij}$ for a nonnegative distribution of total mass one on copy and active-row pairs, and $a_i=\sum_j a_{ij}$. With all logarithms to base two put
$$
 G(a)=2^{H((a_{ij})_{ij})}\prod_{ij}N_{ij}^{a_{ij}},\qquad
 R_j(a)=2^{H((a_{ij},a_i-a_{ij})_i)}
         \,p^{1-\sum_i a_{ij}}\prod_iN_{ij}^{a_{ij}}.
$$
Then the asymptotic slice rank is exactly
$$
 \max_a \min\{G(a),R_1(a),\ldots,R_r(a)\}.
$$
In particular for equal wires $N$ it is $rmN^{1/r}$. For $N>1$ the ordinary and geometric border slice ranks of the $k$-th grouped tensor power are of order $k^{-1/2}(rmN^{1/r})^k$, with constants depending on the fixed parameters. For $N=1$ they are exactly $(rm)^k$.

Here is a characteristic-free proof. Choose injective integer weights in each basis whose sum on every support tuple is zero. Within copy $i$, give row basis labels $iM+c$ for low column $c$ and $iM+\lambda(j,\alpha)$ for a high label, where the $\lambda$'s are distinct over $j,\alpha$ and exceed $p$. Give each of the first $g-1$ high blocks the weight $iM+\lambda(j,\alpha)$, and the last high block the weight
$$
 -(r+g-1)iM-g\lambda(j,\alpha)-\sum_{c=1}^p c .
$$
Take $M$ larger than the finite weight differences within each mode. The assignments are injective, also when ordered by lexicographic weights in the grouped powers. The support is consequently an antichain.

For a tensor with antichain support, its slice rank equals the minimum number of coordinate vertices covering its support. One direction groups monomials by a covering coordinate. Conversely a decomposition of given slice length supplies in each leg a subspace spanned by its slice factors whose quotient kills the tensor. Choose echelon pivot coordinates for the quotient so that eliminated coordinates map to linear combinations of strictly smaller retained coordinates. If a support tuple uses only retained coordinates, its projected coefficient cannot cancel: any other contributing tuple would be componentwise larger and strictly larger somewhere, forbidden by the antichain property. Thus the removed coordinates cover the support. A support with constant degree within each mode has cover number exactly the smallest mode dimension. A uniformly random support tuple lands on any coordinate of that mode with probability the inverse of its dimension. This gives the lower bound by union, and one whole mode gives the matching upper bound. These are the usual pivot and cover arguments for slice rank. [Sawin and Tao](https://terrytao.wordpress.com/2016/08/24/notes-on-the-slice-rank-of-tensors/)

In the $k$-th power choose a type $n_{ij}$ giving the occurrences of copy $i$ with high row $j$, and put $n_i=\sum_j n_{ij}$. The type restriction keeps, in row $j$, the prescribed counts of $(i,\text{high})$ and $(i,\text{low})$, and in the global blocks the $(i,j)$ counts. The support degrees in each mode are constant: with a row word fixed, the remaining high roles can be chosen multinomially within that copy's low positions, and the remaining low-column permutations and synchronized wires then have fixed counts. A global word leaves $p!$ choices per slot for the low permutations. Therefore the type slice rank is the minimum of
$$
 d_G=\frac{k!}{\prod_{ij}n_{ij}!}\prod_{ij}N_{ij}^{n_{ij}},\qquad
 d_j=\frac{k!}{\prod_i n_{ij}!(n_i-n_{ij})!}
           \prod_iN_{ij}^{n_{ij}}p^{\sum_i(n_i-n_{ij})}.
$$
There are polynomially many types for fixed format. Their sum is the tensor power, and each type is a restriction. This sandwiches its slice rank between the largest type rank and that quantity times the number of types. Stirling's approximation gives the continuous entropy formula.

For equal $N$, the balanced row type has each row high $k/r$ times. Copy labels remain arbitrary and the mode degrees remain constant. Its row dimension is $m^k\binom{k}{k/r}N^{k/r}p^{k-k/r}$, and its global dimension is $(mN)^k\binom{k}{k/r,\ldots,k/r}$. This gives the lower bound for multiples of $r$, and fixing a nonzero coefficient in the extra slots extends it within constant factors to all $k$. An upper bound is $rm^k\sum_{h\le k/r}\binom{k}{h}N^h p^{k-h}$, because every support tuple has some row high at most $k/r$ times. If $N>1$, consecutive terms backward from the last have ratio at most $1/N$, so that sum is within a fixed factor of its last term. The global dimension of the balanced type grows strictly faster than the row dimensions, and Stirling gives the stated $k^{-1/2}$ factor. If $N=1$, the full support has degree $p!$ at every vertex and all mode dimensions equal $rm$. Then all powers have slice rank $(rm)^k$. Finally, slice rank at most a specified integer is closed by the proper incidence of vanishing on products of Grassmannians, giving the same values for geometric border slice rank.

In particular, one quintic copy has fixed strength three, geometric border partition rank four for large $N$, and ordinary and geometric border subrank two, while its asymptotic slice rank grows exactly as $4N^{1/4}$.

## A lower bound for asymptotic subrank

For equal wires, its asymptotic subrank is at least $mN^{1/r}$. In $r$ tensor copies keep a different high row in each, and fix one nonzero low determinant monomial in the remaining rows of that copy. Retain only global high wire tuples with the same wire index in every copy. The copy label is allowed to vary independently in each copy and is readable from every leg. This is a diagonal restriction of size $m^r N$. Hence the asymptotic subrank also grows unboundedly even though single-copy subrank and strength stay fixed. For equal widths within each copy, the [induced matching theorem](AsymptoticSubrank.md) gives the exact value.

## Fractional covers compute the stable rank of tight supports

Suppose a tensor's chosen bases admit injective integer weights in every mode that sum to zero on its support. Its weighted $G$-stable rank is then the weighted fractional vertex-cover number of its support in these very bases. The usual torus stable rank is already this linear program. For equality, any algebraic group witness can be represented by local weighted flags after Smith normal form over the power series ring, or by the infimum of torus witnesses over changes of basis. For fixed weight lists and a proposed lower bound $s$ on tensor weight, the incidence that the tensor belongs to the total-weight-at-least-$s$ space is closed in the product of flag varieties. Indeed the sum of tensor products of the indicated flag subspaces is a vector subbundle of constant rank, as is seen in local adapted bases. The torus defined by the injective weights fixes the tensor. The incidence is invariant under that torus, so the limit of any one-parameter orbit in it is again in it. Since the weights in each mode are distinct, the limit flags are coordinate flags. Their lists of weights have the same multiplicities as the initial ones. They thus give the same valuation lower bound and determinant valuation costs in the displayed bases. This proves equality with the torus optimization, for Derksen's $G$-stable rank over perfect fields. The flag argument itself is valid in the valuation formulation over any field. [Derksen, Corollary 4.2 and Theorem 4.4](https://arxiv.org/abs/2002.08435)

The unweighted stable rank, and the ordinary slice rank, of every wired determinant in this note are $rm$, even for unequal widths. Choose uniformly a copy and a high row, and then a low permutation and a wire within them uniformly. Every particular coordinate in every leg has probability at most $1/(rm)$. This gives the lower bound for the fractional cover. All $rm$ occurrences of one fixed low column cover the support and give the upper bound for slice rank as well.
