# Extracting diagonals when one tensor factor carries vectors

We compute asymptotic slice rank over every field and prove that it equals asymptotic subrank in characteristic zero for a class of three-tensors. The first factor may have linear dependencies among the coefficients assigned to a matching. The formula uses only the labelled matroid of those vectors and the positions they occupy. We combine the type method for [Strassen's tight tensors](https://arxiv.org/abs/1709.07851) with a dimension estimate for product vectors. A [three-dimensional instance](gap.md) gives the next gap after the first ten values.

## Statement

Let $E\subseteq B\times C$ be a finite nonempty bipartite graph with edge labels $a(e)\in A$. Let $v_e\ne0$ lie in $U_{a(e)}$, where $U=\bigoplus_a U_a$. Consider

$$
T=\sum_{e=(b,c)} v_e\otimes e_b\otimes e_c .
$$

Assume integer functions $f,g,h$ injective on the respective label, row and column sets satisfy $f(a)+g(b)=h(c)$ on each edge. In particular a fixed label is a matching. Assume also that edge frequencies are determined by their three marginals, i.e. the linear map from real edge weights to the sums at each label, row and column is injective. This latter condition holds whenever the bipartite graph is a forest, by removing leaves.

Fix a rational probability vector $p$ on edges and ignore its zero entries. Write $r(S)=\dim\langle v_e:e\in S\rangle$. Start with $S_0=\varnothing$. At step $j$ take the largest nonempty subset $L_j$ of the remaining edges maximizing

$$
\frac{p(L_j)}{r(S_{j-1}\cup L_j)-r(S_{j-1})}
$$

and put $S_j=S_{j-1}\cup L_j$. Each chosen set $S_j$ is closed under span in the support of $p$, since adding an edge in the span increases the numerator at no cost. Initially there are no zero vectors. Submodularity of the contracted rank implies closure of maximizing sets under union by subtracting the maximum density times rank from mass. Thus each choice exists uniquely.

With $r_j=r(S_j)-r(S_{j-1})$ and $p_j=p(L_j)$ the densities $p_j/r_j$ decrease strictly by maximality and weighted averaging. Define in bits

$$
D(p)=H((p_j)_j)+\sum_j p_j\log_2 r_j .
$$

**Theorem.** The slice-rank formula below holds over every field, even without uniqueness of the joint law from the three marginals. Equality with asymptotic subrank is asserted in characteristic zero under both hypotheses. Write $p_B,p_C$ for the row and column laws. With the supremum over rational laws,

$$
\log_2\widetilde Q(T)=\log_2\widetilde{\rm SR}(T)
=\sup_p\min\{D(p),H(p_B),H(p_C)\}.
$$

Powers group like factors, $Q$ denotes subrank under local linear restriction and $\widetilde{\rm SR}$ is the limsup of roots of slice ranks. If each label uses a single line, $D(p)=H(p_A)$ because distinct labels use independent directions and equal densities may be grouped.

## Rank of a type

Consider first-factor product vectors of edge words of type $p$ at length $n$ with integral counts. Their span has dimension $R$ satisfying

$$
2^{nD(p)}/\operatorname{poly}(n)\le R\le 2^{nD(p)}.
$$

Choose a basis adapted to the flag of spans of $S_j$. Give every basis element in layer $j$ probability $p_j/r_j$. In the expansion of an edge vector from $L_j$ only basis elements of probability at least $p_j/r_j$ occur. Each basis word used therefore has probability at least $2^{-nD(p)}$, giving the upper bound.

In the graded quotient for layer $j$, choose a random basis from the projected list with inclusion probabilities $r_j p(e)/p_j$ on $e\in L_j$. These numbers sum to $r_j$ and their sum on every subset is bounded by its projected rank by maximal density. They belong to the convex hull of basis indicators. Indeed, against any linear functional, order entries by decreasing weight. A greedy basis saturates the upper bound on each prefix, so by summation by parts its weight dominates that of the proposed vector. Apply separation.


For a fixed sequence of layer indices with the prescribed counts, choose these bases independently at each position and sample uniformly from each chosen basis. Within each layer the resulting edge law is precisely the conditional law of $p$. By the multinomial estimate the probability of the prescribed exact edge counts is at least inverse polynomial. For some basis choices, at least that fraction of the $\prod_j r_j^{np_j}$ independent product vectors in the graded piece have the required type. Lift them using the original edge vectors. They remain independent jointly over all such layer sequences, since each has its indicated leading component and all other components are coordinatewise earlier, so lexicographic order makes the system triangular. There are $2^{nH((p_j))}/\operatorname{poly}(n)$ or more such sequences. This proves the lower bound.

For the tensor restricted to terms of this type, the row and column dimensions are bounded by the corresponding type counts. Taking the minimum with the first-factor rank upper bound gives a slice decomposition. Summing over polynomially many types proves the theorem's upper bound.

## Slice rank over every field

In this section the characteristic is arbitrary. In fact, for each integral type the slice rank of the whole power is at least the smallest of $R$, the number of row words of the prescribed type and the number of column words of the prescribed type. This argument does not require the frequencies to be determined by the three marginals.

Write a slice cover in the form

$$
T^{\otimes n}\in X\otimes B'\otimes C'+U'\otimes Y\otimes C'+U'\otimes B'\otimes Z,
$$

where primes denote the three full grouped spaces and the cost is $\dim X+\dim Y+\dim Z$. The minimum cost is slice rank, by expanding in bases of the three subspaces. Give the first-factor label spaces, row coordinates and column coordinates weights $f,g,-h$ respectively. On words take the weighted sum over positions with coefficients $1,b_0,\ldots,b_0^{n-1}$ for an integer radix $b_0$ greater than every individual weight range plus one. Thus different words in each mode have different weights. Each supported triple has total weight zero.

Act on the cover by the corresponding powers of a formal variable. The tensor is fixed. Replace each moving subspace by its limit at zero, of the same dimension. Explicitly, order a coordinate basis by increasing weight, take a row echelon basis of the subspace, apply the powers and divide each vector by the power at its pivot. The resulting vectors specialize to independent vectors supported inside single weight spaces. The cover persists since all tensor products of defining vectors together with arbitrary basis vectors on the other legs span a space of constant dimension, namely the full tensor space dimension less the product of the three codimensions. The minors expressing membership before specialization still vanish afterwards. This works over finite fields as well, using the formal variable throughout. In particular $Y$ and $Z$ may now be taken to be coordinate spaces.

For a fixed type let $N_B,N_C$ be the two word counts. Every row word occurs equally often in the type, and likewise for columns. Hence the fraction of the edge words left after deleting covered rows and columns is at least

$$
1-\dim Y/N_B-\dim Z/N_C .
$$

For each remaining word the first-factor product vector must belong to $X$ by contraction, since the row and column words together determine a single edge word. A fraction $\theta$ of this type spans at least $\theta R$ dimensions. Indeed translate a basis sublist by a uniform permutation of the positions. Its expected intersection size with that fraction is $\theta R$ by transitivity and that intersection is independent. We conclude

$$
\dim X/R+\dim Y/N_B+\dim Z/N_C\ge1.
$$

This gives the claimed finite lower bound. Taking roots on multiples of the denominator suffices for the limsup. For the actual limit one can fix covectors whose joint contraction on each extra copy is nonzero to see monotonicity with the power, so bounded gaps between multiples do not affect the rate. Together with the type upper bound this proves the slice-rank assertion in every characteristic.

## Sampling and extraction in characteristic zero

Fix a rational law and let $d=\min\{D(p),H(p_B),H(p_C)\}$, $J=H(p)$. When $d=0$ the lower bound follows from nonvanishing. Otherwise take $0<\epsilon<d$. For integral lengths as above, keep row words, column words and first-factor label spaces of their respective marginal types. By injectivity on weights the remaining triples have exactly type $p$, even if some edge counts were zero. Their number is $N=2^{nJ+O(\log n)}$. Each row or column word occurs at most $2^{n(J-d)+O(\log n)}$ times by permutation symmetry. There are $P$ first-factor label words, with $S=N/P$ triples per word. At each such word the first-factor product vectors have rank $R/P$ since the pattern spaces are independent and permuting positions acts transitively on patterns.

The finitely many coefficients generate a finitely generated subfield of characteristic zero, which embeds into $\mathbb C$ by choosing algebraically independent images of a transcendence basis and extending algebraically. All sublist ranks are preserved by minors. At one pattern let $Y$ be the matrix whose columns are the first-factor product vectors. The orthogonal projector onto $\operatorname{im}(Y^*)=(\ker Y)^\perp$ has constant diagonal, since permutations within each label act transitively on the edge words while preserving this subspace.

The projector has the same kernel as $Y$. Use its columns scaled to unit norm for rank estimates. The squared inner products summed over all ordered pairs at this pattern total $S^2/(R/P)$ since a projector has squared Frobenius norm equal to its rank.

Take a prime $M$ between $2^{n(J-d+\epsilon)}$ and twice that quantity for fixed $\epsilon>0$, and a progression-free set $Z$ of size $M^{1-o(1)}$ in the prime field by Behrend's theorem applied in its first half. With independent uniform shifts $\alpha,\beta$ and vector $r$ over this prime field, hash words by

$$
\alpha+r\cdot f(a),\qquad\beta+r\cdot g(b),\qquad
(\alpha+\beta+r\cdot h(c))/2
$$

where functions act coordinatewise. Keep labels with hashes in $Z$. Each surviving triple has equal hashes, with survival probability $\rho=|Z|/M^2$. Given survival of a triple, $r$ is uniform, since the common value and $r$ fix both shifts. A distinct triple sharing a label survives conditionally with probability at most $1/M$, because one different label imposes a nontrivial linear equation by injectivity for sufficiently large primes.

Delete row and column coordinates involved in collisions. The expected number of lost triples is $o(N\rho)$ by the degree bounds. Within first-factor patterns, the expected total squared **off-diagonal** inner product sum before deletion is at most

$$
\frac{\rho}{M}\frac{N^2}{R}=o(N\rho)
$$

since $R\ge 2^{nd}/\operatorname{poly}(n)$. Deleting rows and columns cannot increase this sum. A Gram matrix of $l>0$ unit vectors with squared off-diagonal sum $b$ has rank at least $l^2/(l+b)\ge l-b$ by Cauchy–Schwarz on its eigenvalues. Thus some sample has total surviving first-factor rank at least $(1-o(1))N\rho$.

Choose independent columns in each pattern using the original field. Deleting unused row coordinates realizes these choices since no row or column occurs twice. Independence across patterns now gives a diagonal restriction by local linear maps. The base-two log rate is at least $d-\epsilon$. Let $\epsilon$ tend to zero and take the supremum over $p$. This proves the theorem. $\square$

For the three-dimensional example in the companion paper, the three diagonal edges form one label carrying three distinct lines of a plane, and the exceptional edge is a singleton label. At the crossing distribution the conditional diagonal masses are all less than one half. The plane therefore forms a single density layer within that label. The formula gives exactly the first-factor contribution $h(p)+1-p$ used there.
