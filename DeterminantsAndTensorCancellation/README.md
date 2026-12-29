# Determinants and tensor cancellation

These are informal mathematical proofs on [Open Question 1.9 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/pdf/2306.03135#page=10). TI uses arbitrary independent invertible maps on three labelled legs. Special-linear TI requires determinant one on **each** leg. The question is equality of decision classes under polynomial-time reductions. The orbit relations themselves differ even in dimension one over any field with more than two elements.

## Results

* [One flag](OneFlag.md) reduces special-linear to ordinary three-tensor decision over a varying finite field assuming an intrinsic flag in one mode, full noncommutative rank of a specified matrix space and a test on ordered automorphisms. One comparison suffices for a full flag. Unordered objects giving flags after matching allow a Turing reduction. The proof includes a family with every slice singular.
* [A common catalyst](Catalysts.md) classifies when some positive power of two duplicated matrices becomes special-linearly equivalent with a fixed nonzero catalyst over any perfect field. The proof also gives a product law for the connected determinant obstruction of arbitrary tensors in characteristic zero.
* [Algebraic encodings](AlgebraicEncodings.md) proves an exponential size requirement for a class of algebraically equivariant encodings of special-linear orbits, with no degree restriction. Even concise tensors of minimum geometric border rank witness the bound.
* Below we determine the exact **single-copy** SL condition on duplicated matrices and on a related three-leg family. For the displayed families over varying finite fields this gives a deterministic Turing reduction to ordinary three-tensor decision.

The unrestricted reverse reduction remains open. Evaluating a determinant by a short arithmetic circuit would still leave the problem of proving that its auxiliary changes of basis preserve precisely the intended comparisons.

## The direction that needs no catalyst

For every field enlarge each $V_i$ to $V_i\oplus k$ and embed the input tensor with all new entries zero. Extend an ordinary transporter by $\operatorname{diag}(g_i,\det(g_i)^{-1})$. Conversely every comparison of padded tensors carries their respective minimal support spaces onto each other. These spaces are the images of contraction on all other legs and lie inside the old spaces. Extend the resulting isomorphisms of supports arbitrarily to the old spaces. This gives an ordinary comparison of the original tensors. The unused lines may move.

Thus $\mathrm{TI}\le_m^p\mathrm{TI}_{\mathrm{SL}}$. This familiar argument also works in every fixed order. The remaining direction concerns enforcing determinants.

## The paired factors of a diagonal tensor

Work first over an arbitrary field. In a tensor
$$
 U=\sum_{i=1}^m e_i\otimes e_i\otimes v_i
$$
the final vectors may themselves belong to a product of further spaces. Remove zero vectors temporarily, restricting the first two modes to their minimal supports. Group the remaining indices by the lines $k v_i$. Write $v_i=\lambda_i x_a$ for $i$ in group $a$, with $x_a$ a representative of its line. Then
$$
 U=\sum_a D_a\otimes x_a,\qquad D_a=\sum_{i\in a}\lambda_i e_i\otimes e_i .
$$
Let $r_a$ be the group size.

The first projections of pairs $(P,Q)$ with $P$ acting on the first leg in the same way on $U$ as $Q$ on the second form exactly the block algebra $\prod_a\operatorname{End}(k^{r_a})$. Indeed the equation on positions $i,j$ is $P_{ij}v_j=Q_{ji}v_i$. It kills cross terms and determines the partner within each block. Primitive central idempotents force every comparison to permute the blocks in both legs in the same way, preserving their sizes. This uses the paired algebra of [catalytic cancellation](../AnchoredTensorCancellation/AllMatrices.md).

For a comparison to primed data, if the remaining map sends $x_a$ to $c_a x'_{\sigma a}$, the block maps satisfy
$$
 P_a D_a Q_a^{\mathsf T}=c_a^{-1}D'_{\sigma a}.
$$
Here $D_a$ also denotes its coefficient matrix. The first map in each block is freely invertible and the second is then determined. The product of the two global determinants equals
$$
 \prod_a c_a^{-r_a}\ \frac{\prod_i\lambda'_i}{\prod_i\lambda_i}.
 \tag{1}
$$
The two block permutations have the same sign, so no sign survives. The first determinant can be chosen arbitrarily as soon as a block is present. Thus one needs exactly (1) equal to one for both determinants to be one. When zero vectors were removed, their counts must match, and a positive count allows both determinants to be corrected independently on unused coordinates. The all-zero case is immediate.

For three legs take $v_i\in k^n$. The remaining map is a single $H$ and the additional condition is $\det H=1$. It must realize the indicated bijection of weighted projective points. This includes arbitrary linear dependencies, repeated points and failure to span.

## Duplicated matrices at power one

Let
$$
 T(A)=\sum_{ij} A_{ij}\,e_i\otimes e_i\otimes f_j\otimes f_j .
$$
For matrices of equal format remove zero rows and columns, requiring their respective counts to match. The exact criterion is existence of permutations and nonzero scalars with
$$
 B_{\sigma i,\tau j}=s_i t_j A_{ij},\qquad
 \prod_i s_i=1,\qquad \prod_j t_j=1 .
 \tag{2}
$$
Drop the row product condition if any zero row was removed, and likewise for columns. Neither permutation sign is constrained.

Group proportional nonzero rows and columns independently. Choose representatives to write $A_{ij}=\lambda_i M_{ab}\mu_j$ on the corresponding groups $a,b$. The tensor is $\sum M_{ab}D_a\otimes E_b$ with two diagonal block families defined as above. Both pairs of modes permute their respective blocks. In each nonzero block equality of simple tensors forces the images of $D_a,E_b$ to be $\alpha_aD'_{\sigma a},\beta_b E'_{\tau b}$, with each scalar independent of the incident edge since the map at that block is fixed. Consequently $M'_{\sigma a,\tau b}=\alpha_a\beta_b M_{ab}$. Choose any within-block bijections, using the same notation $\sigma,\tau$ on individual indices. Then
$$
 s_i=\alpha_a\lambda'_{\sigma i}/\lambda_i,\qquad
 t_j=\beta_b\mu'_{\tau j}/\mu_j .
$$
Their products are exactly the paired determinant products by the block calculation. Conversely the monomial maps in (2) act on one copy by a scaled permutation and on the other by the same permutation. Within a matched pair one may multiply a chosen coordinate by any scalar and its twin by the inverse. This makes both determinants one when their product is one. Unused directions handle the omitted conditions.

## Decision over a varying finite field

The inputs here are the displayed vector lists or matrices. The target oracle is ordinary three-tensor **decision** over the same field.

For projective points mark a partial bijection by separate colors on the pinned points, retaining multiplicity colors. For each distinct color choose a different positive integer at most the number of points and repeat every representative of that color that many times in a diagonal three-tensor. The paired algebra calculation gives exactly the existence of a color-preserving projective comparison. Zero vectors have been removed. For a full permutation one can also impose (1) and the determinant condition on $H$. Require $Hx_a=c_a x'_{\sigma a}$ using a scalar line for each $c_a$. If the points span, take a basis among them. The determinant is the product of its multipliers times the target-to-source basis determinant ratio. Otherwise the determinant can be set arbitrarily on a complement and no test is needed on it. With zero vectors omit (1).

For matrices mark a partial matching by adjoining pendant vertices to the bipartite support with entry one on each new edge. Give an original vertex of color $i\ge1$ exactly $(r+c+2)i$ leaves, where $r,c$ are the original sizes and the colors are consecutive integers. Degree ranges separate colors and distinguish originals from leaves. Arbitrary old scalings extend to the leaves. Denote the augmented matrix by $M$ and the number of vertices by $N$. In $N$ by $N$ matrices take the $N$ diagonal matrix units and one extra matrix supported on the row-to-column rectangle with entries $M$. Use these as slices of an ordinary three-tensor.

The rectangle has rank at least two, by taking an old row and an old column and one leaf at each. A combination with nonzero coefficient on the extra matrix therefore has rank at least two, since its restriction to that rectangle is unchanged up to scale. The only rank-one lines in the slice space are the individual diagonal units. The slices are independent, so comparison is equivalence of slice spaces by left and right maps. Those maps must be monomial with the same permutation. The off-diagonal support identifies the row and column sides by nonempty outgoing and incoming sets. The extra scalar on the rectangle is absorbed into row scaling. This proves the marked ordinary test in both directions. For a full matching use one scalar line per vertex to impose the nonzero edge equations and read the required products in (2). Mismatched supports reject immediately.

For either family the unconstrained comparisons compose, and each of the at most two quantities is multiplicative under composition, including the basis ratios in (1). For matrices the comparisons consist of permutations **and** scalings before any product requirements. For projective points they consist of the linear maps with their induced permutations. In both cases the full-matching tests allow products of these quantities across two independent comparisons with signed binary powers. The scalar-line construction and bounded tensor packing are detailed in [Section 4 of One flag](OneFlag.md#4-ordinary-queries-and-unordered-objects).

Apply the permutation argument of that section with these quantities in place of its pair of characters. Positive partial comparisons produce one feasible permutation and generators for the source permutation group. Work modulo the image of its pointwise kernel. The second independent comparison absorbs that whole image, so equality of powered classes requires just a decision query. The residual permutation exponent divides the lcm of the integers through the number of objects. For each prime the relevant primary subgroup has order at most the square of the number of objects, since the group of values has at most two cyclic factors. This gives a polynomial bound in the input size including $\log q$.

The single-copy calculation and the [positive-power classification](Catalysts.md) answer distinct questions. Ordinary cancellation with a common catalyst compares varying duplicated matrices. It gives no general cancellation theorem for varying arbitrary tensors with a fixed duplicated factor.
