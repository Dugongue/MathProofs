# Sharp characteristic-dependent slice rank for affine lines and sunflowers

The coefficient characteristic changes the sharp slice-rank rate of two basic combinatorial relations. For ordered nonconstant affine lines in the vector space over the three-element field, the minimum rate is the full alphabet size per coordinate in characteristic different from three and the Kleinberg–Sawin–Speyer rate in characteristic three over fields of infinite dimension over the prime field. For three sunflowers of half-size subsets with a prescribed full union, the minimum rate is $2$ outside characteristic two and $3/2^{2/3}$ in characteristic two. The lower bounds allow arbitrary nonzero coefficients on the prescribed support.

Write $\operatorname{sr}_K(T)$ for the least number of terms expressing $T$ as a sum of products of a linear form in one slot and a multilinear form in the other slots. A tensor *faithfully realizes* a relation if its support is exactly that relation. Slicing along one slot gives $\operatorname{sr}_K(T)\le\min_i|X_i|$ for input alphabets $X_i$.

## Finite abelian gradings and maximal slice rank

Let $A$ be a finite abelian group whose order is invertible in $K$. For $d\ge2$ nonempty finite alphabets $X_i$, fix injections $a_i:X_i\to A$. Suppose a nonempty relation $R\subseteq\prod_i X_i$ is supported on one grade,
$$
\sum_i a_i(x_i)=b \qquad ((x_1,\ldots,x_d)\in R),
$$
where $b\in A$ is fixed. Call a distribution on $R$ balanced if its marginal in each slot is uniform on that slot's alphabet.

**Theorem 1.** If $R$ admits a balanced distribution, every faithful realization has slice rank $\min_i|X_i|$ and every tensor power has maximal slice rank. If $R$ is invariant under permutations of its slots and the alphabet and grading map are common to all slots, then without a uniformity assumption every faithful realization satisfies
$$
\lim_{m\to\infty}\operatorname{sr}_K(T^{\boxtimes m})^{1/m}
=\exp\!\left(\max_{q\in P_R}H(q)\right).
$$
Here $P_R$ is the convex hull of the empirical vertex distributions $d^{-1}\sum_i\delta_{x_i}$ of the edges, $H$ is Shannon entropy with natural logarithms, and $T^{\boxtimes m}$ groups all copies of each slot.

The earlier alternating slice-rank proof uses a diagonal one-parameter group with distinct weights and takes Grassmannian limits to pass to a coordinate cover. It also compresses the slot kernels to a common flag for tensors that change by a sign under each slot transposition. With a finite grading, the diagonal character group fixes the tensor line and forces the instability flags to be coordinate flags. The marginal type-class argument from that earlier proof then applies. [Earlier alternating slice-rank proof](https://github.com/Dugongue/MathProofs/blob/main/PortfolioThresholdCrossovers/AlternatingSlices.md)

**Maximality.** Extend scalars to an algebraic closure. Let $N_i=|X_i|$ and write the coefficient tensor in $\bigotimes_i V_i$ with $V_i=K^{X_i}$. If its slice rank is $r<\min_i N_i$, the isolated factors in slot $i$ span a subspace $U_i$ of dimension $c_i$, with $\sum_i c_i\le r$. In bases adapted to these subspaces, each nonzero tensor coordinate uses at least one basis vector in its slot's $U_i$. Choose a positive common multiple $M$ of the $N_i$. Give vectors in slot $i$ weights $M-Mc_i/N_i$ inside $U_i$ and $-Mc_i/N_i$ outside. The weights sum to zero in every slot. Each supporting tuple has total weight at least $M(1-\sum_i c_i/N_i)>0$. These weights give a one-parameter subgroup of $\prod_i\operatorname{SL}(V_i)$ taking the tensor to zero.

In the scalar-sign case, the earlier flag compression also proves instability for the single diagonal special linear group. Take the compressed vanishing flag with total codimension $c$ below the common dimension $N$. In a basis adapted to the flag, any nonzero tensor coordinate must hit at least one complementary basis set for every permutation of its slots. Weight each basis vector by the number of complements containing it. Averaging the hits over permutations gives total weight at least $d$ on each supporting tuple. Centering the weights subtracts $dc/N<d$ from that total, so the common one-parameter subgroup destabilizes the tensor. The product-group argument accommodates arbitrary coefficients.

For every character $\chi:A\to K^\times$, let the action in slot $i$ on $e_x$ be multiplication by $\chi(a_i(x))$. The joint action scales the tensor by $\chi(b)$. Multiply each slot action by a scalar to make its determinant one, which leaves its invariant subspaces unchanged. On an unstable tensor, Kempf's unique optimal parabolic is equivariant under the group and unchanged by nonzero scalar multiplication of the tensor. Consequently it contains every one of the adjusted character actions. The parabolic is a product of flag stabilizers in the slots, so all subspaces of its flags are invariant under the original character actions. Character orthogonality, using the order condition and the injections, projects onto the individual coordinate lines. Thus these flags are coordinate flags, and the parabolic contains the maximal torus diagonal in the original bases. Kempf's theorem gives an optimal destabilizing one-parameter subgroup in that torus. [Kempf's instability theorem](https://annals.math.princeton.edu/1978/108-2/p04) · [Tensor formulation of the optimal-parabolic criterion](https://arxiv.org/abs/2012.14412)

The coordinate weights of this subgroup sum to zero in each slot and have strictly positive total on every edge. A balanced distribution makes the expectation of the total weight zero, a contradiction. This proves the lower bound over the algebraic closure and hence over $K$. For a tensor power use the product grading in $A^m$ and the product distribution.

**Entropy formula.** Fix a symmetric rational distribution on $R$ with marginal $q$. Choose $m$ edges with joint empirical type approaching that distribution by rounding down its multiplicities and assigning the bounded remainder to one edge. All slot marginal types tend to $q$. Restrict each alphabet to the associated class of words of that marginal type. A uniform simultaneous permutation of the $m$ positions gives an edge distribution with uniform marginals on those classes. The word grading stays injective on the classes. The maximal-rank result bounds the original slice rank below by the smallest class size, $\exp(mH(q)+o(m))$. Each point of $P_R$ is the marginal of a distribution obtained by averaging over slot permutations. Rational approximation and continuity give the claimed lower exponent.

For the upper exponent, each supported tuple of words has the average of its marginal types in $P_R$. Concavity of entropy makes at least one of its word types have entropy at most $\max_{q\in P_R}H(q)$. Include the words of those types in every slot and assign each support coefficient to one of its included coordinates. This gives a slice decomposition. The number of types is polynomial in $m$ for a fixed alphabet, and a type of entropy $h$ contains at most $\exp(mh)$ words. The upper exponent follows. The finite grading allows the conclusion to depend on the coefficient characteristic, whereas tight support results use integer weights. [Weighted slice rank and tight support](https://arxiv.org/abs/2012.14412)

## Nonconstant affine lines

Let $G=\mathbb F_3^n$ with $n\ge1$ and set
$$
R_n=\{(x,y,z)\in G^3 : x+y+z=0,\ x\ne y\}.
$$
Its triples are ordered nonconstant affine lines and have pairwise distinct entries.

**Theorem 2.** Over any field of characteristic different from three, every faithful realization of $R_n$ has slice rank $3^n$ and every $m$-th tensor power has slice rank $3^{nm}$. If only entries on distinct inputs are prescribed, every realization still has rank at least $3^{n-1}$. In characteristic three, if $\dim_{\mathbb F_3}K\ge n$, there is an alternating faithful realization of slice rank at most
$$
3\#\{a\in\{0,1,2\}^n : \textstyle\sum_j a_j\le\lfloor(2n+1)/3\rfloor\}.
$$
For a fixed characteristic-three field of infinite dimension over $\mathbb F_3$, the $n$-th root of the minimum slice rank, even among alternating faithful realizations, tends to
$$
\Gamma_3=\min_{t>0}(1+t+t^2)t^{-2/3}.
$$

For maximality, grade by $G$ and draw a uniform base point $x$ and an independent uniform $h\ne0$. The tuple $(x,x+h,x+2h)$ has uniform marginals. When repeated entries are free, restrict the first coordinates of the three slots to $0,1,2$. The support on the remaining coordinates is the full zero-sum relation in dimension $n-1$, which is balanced.

In characteristic three fix an injective $\mathbb F_3$-linear map $L:G\to K$. Define
$$
T(x,y,z)=L(y-x)\prod_{j=1}^n\bigl(1-(x_j+y_j+z_j)^2\bigr).
$$
The product is the indicator of the zero-sum equation. On that equation $z-y=y-x$, and exchanging the first two slots negates the coefficient. Hence $T$ is alternating, and its support is exactly $R_n$. Its total degree is at most $2n+1$. Reduce individual exponents using $u^3=u$ on the evaluation coordinates. Some slot in each monomial has degree at most $\lfloor(2n+1)/3\rfloor$. Grouping the monomials by a choice of such slot and by their monomial in that slot gives the stated upper bound. For $0<t<1$ the count is at most $t^{-\lfloor(2n+1)/3\rfloor}(1+t+t^2)^n$. The minimizer defining $\Gamma_3$ is in $(0,1)$ since at $t=1$ the mean exponent is $1>2/3$. This proves the upper exponential rate.

For the lower rate over any field, use the coset restriction with first coordinates $0,1,2$. A tri-colored sum-free family in $\mathbb F_3^{n-1}$ then gives a diagonal subtensor with nonzero diagonal entries, whose size lower bounds slice rank. Kleinberg–Sawin–Speyer and Pebody give such families of size $\Gamma_3^{n-1-o(n)}$. This yields the matching lower rate. [Tao's diagonal lemma](https://terrytao.wordpress.com/2016/08/24/notes-on-the-slice-rank-of-tensors/) · [Kleinberg–Sawin–Speyer](https://arxiv.org/abs/1607.00047) · [Pebody](https://arxiv.org/abs/1608.05740)

More generally, the maximal-rank conclusion holds for three-term progressions in any finite abelian group of odd order greater than one outside characteristics dividing its order. The grading maps are $x\mapsto x$, $y\mapsto-2y$, and $z\mapsto z$. Doubling is invertible and the uniform-base-point construction gives uniform marginals. [Karingula–Lovett, longer progressions](https://arxiv.org/abs/2609.27044)

## Three sunflowers with prescribed union

Let $\mathcal X$ be the $r$-subsets of $[N]$. The relation consists of ordered triples of distinct sets in $\mathcal X$ with equal pairwise intersections and union $[N]$. Suppose $r<N$, $3r\ge N$, and $3r-N$ is even.

**Theorem 3.** Every faithful realization over characteristic different from two has slice rank $\binom Nr$, and every tensor power has maximal slice rank. For $N$ divisible by four and $r=N/2$, the $N$-th root of the minimum faithful slice rank in characteristic two tends to $3/2^{2/3}$ over every characteristic-two field.

A sunflower in this layer has a core of size $(3r-N)/2$ and three disjoint petals of size $(N-r)/2$. These counts give a witness under the hypotheses. The relation is exactly that the three incidence vectors sum to the all-ones vector in $\mathbb F_2^N$, since each ground element belongs to one or three sets. If two sets coincide, equality of the pairwise intersections and equality of sizes force all three to coincide, contradicting $r<N$ and full union. The incidence-vector grading is injective, and permuting the ground set uniformly in one sunflower gives uniform marginals. Theorem 1 applies.

In characteristic two the coefficients
$$
P(x,y,z)=\prod_{j=1}^N(x_j+y_j+z_j)
$$
have exactly this support on the layer. Each monomial has degree at most $\lfloor N/3\rfloor$ in some slot and is squarefree. Grouping by the monomial in such a slot gives slice rank at most $3\sum_{j\le\lfloor N/3\rfloor}\binom Nj$, of exponential rate at most $3/2^{2/3}$ by the binomial estimate with parameter $1/2$.

For the lower rate, take a tri-colored sum-free family in $\mathbb F_2^N$ of size $(3/2^{2/3})^{N-o(N)}$. Shift the third color by the all-ones vector to make it the target. Choose independent uniform $u,v\in\mathbb F_2^N$ and translate the three color classes by $u,v,u+v$, respectively. This preserves the target equation and its matching. For each matched triple the columns become independent and uniform on $100,010,001,111$. The probability of exactly $N/4$ occurrences of each pattern is
$$
\frac{N!}{((N/4)!)^4}\,4^{-N}=\exp(-O(\log N)).
$$
On this event all three words have weight $N/2$. Averaging shows there is one choice of shifts that retains a polynomial fraction of triples in the half-size layer. Restricting to their three color classes gives a diagonal subtensor of any faithful realization. This proves the lower exponential rate over every field. [Kleinberg–Sawin–Speyer](https://arxiv.org/abs/1607.00047) · [Pebody](https://arxiv.org/abs/1608.05740)

The three theorems above have written proofs. The finite support, parity and centered-weight identities have independent Lean checks.
