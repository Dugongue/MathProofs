# Leading terms for border subrank of ordinary tensors

Work over any algebraically closed field $K$ with $d\ge3$ fixed. Write $\Delta_r$ for the diagonal tensor with $r$ ones. A tensor on $d$ spaces of dimension $n$ is viewed as a multilinear form $T$. Its border subrank is at least $r$ if $\Delta_r$ belongs to the Zariski closure of the restrictions $T(A_1,\ldots,A_d)$ by independent choices of $n$ by $r$ matrices. The ordinary subrank uses the image itself. Write $X_{n,r}$ for the border condition and $b_d(n)$ for the generic border subrank. Dimension means dimension of the closure.

[Biaggi, Chang, Draisma and Rupniewski, §7(1)–(2)](https://arxiv.org/pdf/2402.10674#page=12) ask for the cubic leading coefficient of the dimension at maximal border subrank and for sharper asymptotics of generic border subrank. See also [Chang's lower bound](https://arxiv.org/abs/2208.04281) and the weight comparison in the first paper.

Generic means on a nonempty Zariski open set. For constructibility of the border condition see Proposition 1 of the first paper. Constructibility for the one-parameter condition below follows by diagonalizing the subgroup, taking the finitely many possible sign patterns of tuple weights and applying Chevalley's theorem to the coefficient conditions with changes of bases.

**Theorem 1.** In every fixed order,

$$
\dim X_{n,n}=(1-1/d)n^d+O_d(n^{d-1}).
$$

In particular the coefficient asked for in §7(1) is $2/3$.

**Theorem 2.** There is a variational constant $c_d$ specified below with

$$
d^{-2}\le c_d\le d^{-2+1/d},\qquad
b_d(n)=(n/c_d)^{1/(d-1)}+O_d(\log n).
$$

The same estimate, with the very same constant, holds for generic Hilbert–Mumford subrank, where one must obtain the diagonal by a single one-parameter subgroup after fixed changes of bases. In particular the two generic quantities differ by at most $O_d(\log n)$. This does not decide the pointwise equality question in §7(3).

In order three this gives at least $3^{5/6}\sqrt n-O(\log n)$. This is an asymptotic answer to §7(2). The optimization defining $c_d$ is left unevaluated. In all fixed orders the leading constant strictly exceeds that of generic ordinary subrank, for which even the elementary bound $r^d\le dnr$ suffices. Indeed every exact restriction to $\Delta_r$ uses full column rank matrices in all slots by flattening rank, so prescribing the restriction costs $r^d$ linear conditions for fixed matrices.

## 1. A problem about weights

Let $w$ be an integer array of $d$ rows and $k$ columns with every column sum nonpositive. Define

$$
D(w)=\{(i_1,\ldots,i_d)\in[k]^d\mid \sum_j w_{j,i_j}\le0\},
\qquad
\tau(w)=\max_{A_1,\ldots,A_d}
\frac{|D(w)\cap\prod_j A_j|/k^d}{\sum_j |A_j|/k}.
$$

Use nonempty subsets $A_j$ of $[k]$. Define $c_d$ as the infimum of $\tau(w)$ over all such arrays and all positive $k$. For fixed sizes the maximum occurs on prefixes in the separate increasing orders of the rows. The defining inequality for $\tau$ still holds for fractional subsets, with membership indicators replaced by numbers in $[0,1]$ and the intersection count weighted by the product of the memberships. This follows by independent random selection and linearity of expectation, allowing empty subsets in the cross-multiplied inequality. Consequently making equally many copies of every label in each row preserves $\tau$, even if the copies are reordered separately. Indeed any choice on the copies gives a fractional choice on the originals, and whole subsets can be copied in full.

Draw $d$ independent uniform column indices and cyclically shift them into the $d$ rows in all $d$ possible ways. The sum of the resulting $d$ tuple weights is nonpositive, so at least one tuple belongs to $D$. Each tuple individually is uniform. Thus $|D|/k^d\ge1/d$, proving the lower bound for $c_d$ by the full box.

For an upper bound take $w_{1,i}=-(d-1)B^i$, $w_{j,i}=B^i$ for $j>1$ and integer $B>d$. A tuple belongs to $D$ precisely when its first index is weakly largest. Equality of weight to zero occurs exactly on the diagonal. Thus $|D|/k^d=1/d+O_d(1/k)$ by counting ties. For any box put $v=|D\cap\prod_j A_j|/k^d$ and $u_j=|A_j|/k$. Then $v\le\prod_j u_j$ gives $v/\sum_j u_j\le v^{1-1/d}/d$. Letting $k$ grow gives the upper bound on $c_d$.

These same weights with $k=n$ give the lower bound of Theorem 1. Set the entries on $D$ equal to those of $\Delta_n$, leaving all others arbitrary. Acting diagonally by the powers $t^{w_{j,i}}$ gives limit $\Delta_n$.

## 2. Why uniform marginals suffice for the upper bounds

For a tensor in $X_{n,r}$ take Laurent series restrictions and factor each by Smith form, as in [the curve argument for forms, §1](SymmetricBorder.md). Each matrix has full column rank over the Laurent series field by the ranks of the limiting flattenings. Removing the invertible right factors changes the limit to some $H$ in the $\mathrm{GL}_r^d$ orbit of $\Delta_r$. We obtain integer weights $w_{j,i}$ on $r$ labels per row with the following properties.

* The support of $H$ lies in $D(w)$.
* On independent constant frames in the $d$ slots, the restriction of $T$ vanishes at negative weights and coincides with $H$ at weight zero.

Here we have not assumed a condition on column sums. We show that $\tau(w)\ge c_d$ nonetheless.

The support of $H$ carries a probability distribution with all marginals uniform. Otherwise the vector of uniform marginals lies outside the convex hull of the vectors of marginals of point masses on the support. Strict separation, followed by subtracting each row mean, gives real row weights with row sums zero and strictly positive tuple weight throughout the support. Let $\eta>0$ be the least tuple weight on the support.

Recall that a slice is a product of one linear form in one slot and a multilinear form on the remaining slots. The minimum number of slices summing to a tensor is invariant under invertible base changes. For the diagonal of length $R$ this number is $R$ over any field. For two slots this is matrix rank. Inductively, if fewer than $R$ slices suffice and $h$ of them single out the last slot, choose a vector annihilating those $h$ linear forms with at least $R-h$ nonzero coordinates. Such a vector exists by prescribing ones on a set of independent coordinates of the common kernel. Contracting in this slot gives a weighted diagonal on at least $R-h$ indices, contradicting induction after restriction to those indices and rescaling. The upper bound follows from the diagonal expression.

Take the $N$-fold tensor power of $H$, grouping corresponding slots together. It is equivalent to the diagonal of length $r^N$. Yet each support tuple has at least one row word of total weight at least $N\eta/d$. In any row only $O(r^N/N)$ words meet this threshold. Indeed a uniform word sums $N$ independent centered weights, with variance $O(N)$, so the claim follows from Chebyshev's inequality. The constants here may depend on the separating weights. Assign each support entry to one such row and word, grouping entries assigned to the same pair into a single slice. This contradicts the diagonal bound for large $N$. The argument uses real numbers only for weights and convex separation, independently of the characteristic.

Take a rational such distribution, possible by rational linear constraints. Clearing denominators gives a list of support tuples in which each label in each row occurs equally often. Use these tuples as columns by copying the corresponding weights in each row. All column sums are nonpositive. The copying observation proves $\tau(w)\ge c_d$, and also $|D(w)|\ge r^d/d$.

For each fixed sign pattern and box of side sizes $a_j$ the second property prescribes $|D\cap\prod_j A_j|$ independent entries for fixed frames and $H$. Only those frame columns in the box are needed, so the dimension of the corresponding family is at most

$$
n^d-|D\cap\prod_j A_j|+n\sum_j a_j+dr^2.
$$

There are finitely many patterns. Taking $r=n$ and the full box proves the upper bound of Theorem 1. For generic attainability at least one pattern must satisfy $|D\cap\prod_j A_j|\le n\sum_j a_j+dr^2$ for every box. In a maximizing box $\sum_j a_j\gg_d r$, since $\tau\le(\sum_j a_j/r)^{d-1}/d^d$ by the product bound. Hence

$$
n\ge c_d r^{d-1}-O_d(r).
$$

## 3. Sufficiency by a differential argument

For any admissible array with $r$ columns we claim that $X_{n,r}$ contains a nonempty open set as soon as

$$
n\ge 2r+\tau(w)r^{d-1}.
$$

Increase the first weight of each column by the negative of its column sum. The resulting diagonal tuples have weight zero and every tuple outside the old $D$ is still strictly positive. We prescribe the restriction on the old $D$ to equal the diagonal there.

Choose $T_0$ equal to the diagonal on the coordinate frames, with other nonzero entries allowed only when exactly one index lies outside $[r]$. For each slot $j$ we thus have $m=n-r$ freely chosen slices on the remaining slots. Varying the outside rows of the frames in the differential gives all products of a linear form in slot $j$ with one of those slices. We need these products together to span after projection onto $D$.

An obstructing nonzero functional $\lambda$ supported on $D$ has flattening ranks $a_j$. In slot $j$ let $L_j$ be the kernel of contraction against $\lambda$ on the space of linear forms. Then $\lambda$ factors through the tensor product of the quotients by the $L_j$. For fixed kernels choose coordinate bases of the quotients from subsets $A_j$ of sizes $a_j$. Values on this box determine the whole functional. The dimension of the projective family of such functionals is thus at most

$$
\sum_j a_j(r-a_j)+\tau(w)r^{d-1}\sum_j a_j-1,
$$

where the first term allows the kernels to vary and the coordinate choices are finite. For each $\lambda$, annihilating all the products costs $m\sum_j a_j$ independent conditions on the slices by the definition of the ranks. This exceeds the dimension bound. The incidence argument over finitely many rank choices gives slices for which there is no obstruction.

At these frames the restriction of $T_0$ agrees with $\Delta_r$, with surjective frame differential on $D$. The relative Jacobian criterion therefore gives a smooth projection from the incidence of frames with prescribed entries on $D$ to ambient tensors near this point. Its image contains an open set, still requiring full column ranks. Extend any such frames to bases and give all additional labels a common weight large enough to make every tuple using them strictly positive. On scaling by these powers of $t$ and the adjusted powers on the frames, the limit is precisely the diagonal. This is a single one-parameter subgroup in the chosen bases. Conversely such a limit implies the border condition by restricting the output to its diagonal coordinates.

## 4. A uniform rounding bound

We show that for every $r\ge2$ there is an admissible array with $r$ columns and

$$
\tau\le c_d+O_d(\log(r)/r).
$$

Start with an array within $1/r$ of the infimum. Regard its columns as atoms of the uniform probability measure. In each row order the atoms by increasing weight with ties broken arbitrarily. We select $r$ atoms with repetitions so that all prefixes in all $d$ orders have empirical mass differing from their original mass by $O_d(\log(r)/r)$.

First retain the exact masses of the prefixes ending at positions $\lfloor ik/r\rfloor$ and $\lceil ik/r\rceil$ for $0\le i\le r$ in each order, using a probability measure on $O_d(r)$ atoms. This follows by applying the convex hull theorem of Carathéodory to the corresponding indicator vectors. Every other prefix lies between two retained ones of mass difference at most $2/r$ (when $k<r$ all positions are retained). Multiply the new masses by $r$ to obtain fractional counts summing to $r$.

Keep integer counts fixed. In a round with $s\ge4$ nonintegral counts, group these in each order into consecutive blocks of $4d$, leaving an incomplete tail. Preserve the sum on each complete block and the total sum while allowing each nonintegral count to vary between its current floor and ceiling. At a vertex of this nonempty bounded polytope at most $s/4+1\le s/2$ counts are still nonintegral, by the number of equations. Each prefix sum changes by at most $4d$ because only a partial block or a tail contributes. Repeat until fewer than four fractional counts remain and round them keeping the total, possible by integrality. There are $O_d(\log r)$ rounds. This proves the mass assertion.

Use the selected columns as the new array, preserving the column condition. For a maximizing prefix box in the new array take the same masses $u_j$ of initial segments in the old row orders, allowing fractional endpoints. In each row the two restricted measures on weights differ on every lower ray by at most the prefix error, since their distribution functions are the original ones capped at $u_j$. The product masses of the nonpositive tuples in these boxes thus differ by at most $d$ times the error. Indeed replace one factor at a time, fixing the other coordinates, so the condition in that factor is a lower ray. The old mass is at most $\tau(w)\sum_j u_j$ by the fractional subset inequality. The denominator $\sum_j u_j$ of the new maximizer is bounded below in terms of $d$ by the product bound and $\tau\ge d^{-2}$. This proves the rounding bound.

Combining §§2–4 gives $c_d r^{d-1}+O_d(r^{d-2}\log r)$ for the least ambient side with generic border subrank at least $r$. Increasing that side preserves generic attainability by restriction. Inversion gives Theorem 2.
