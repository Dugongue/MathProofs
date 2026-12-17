# Randomized approximation at the critical scale

Fix $c>0$, $K>1$ and $h=c/\sqrt n$. All draws are independent of the input. Success means a factor-$K$ estimate at the given input in $[e^{-h},e^h]^{n\times n}$. We use the normalized permanent $Y$ and permutation products $Z_\pi$ from [Permutation lists](Lists.md). Multiplication by $n!$ recovers the usual permanent.

## A limiting game for every fixed list length

For an integer $L\ge1$ let $p_n$ be the supremum over randomized nonnegative weighted lists of length at most $L$ of their worst-input success probability. Pad by zero weights. For each partition of $[L]$ form the matrix with entry $ij$ equal to one if $i,j$ lie in the same part and zero otherwise. Write $\mathcal Q_L$ for the convex hull of these matrices. Let $\Delta_L$ denote the simplex of $L$ probabilities.

**Theorem.** With $G$ conditionally centered Gaussian of covariance $Q$,
$$
\lim_{n\to\infty}p_n=
\sup_{\nu}\ \inf_{0<\sigma\le c}
\Pr_{\nu,G}\left\{
K^{-1}\le m\sum_{j=1}^L a_j\exp(\sigma G_j-\sigma^2/2)\le K
\right\}.
$$
Here $\nu$ ranges over probability laws on $(Q,a,m)\in\mathcal Q_L\times\Delta_L\times[0,\infty)$. The parameters allow correlated samples and randomized weights. The formula is a variational characterization. It does not assert that independent samples or equal weights are optimal.

### A permutation estimate

We give the details to cover singular covariance matrices. For an array $b$ with zero row and column sums and $\max |b_{ij}|\le B/\sqrt n$, set $W=\sum_i b_{i,\pi(i)}$ for a uniform permutation $\pi$. Its mean is zero and its variance is $v=\sum_{ij}b_{ij}^2/(n-1)$ by expanding the square and sampling two distinct columns. Uniformly for bounded real $t$,
$$
\mathbb E e^{itW}=e^{-t^2v/2}+O_B(n^{-1/2}),
$$
where constants may also depend on the bound on $|t|$.

Indeed, swap the images of two uniformly chosen distinct rows to obtain $W'$, and let $\delta=W'-W$. Summing over pairs using zero row sums gives $\mathbb E[\delta\mid\pi]=-\lambda W$ with $\lambda=2/(n-1)$. We have $|\delta|\le4B/\sqrt n$. Put $V=\mathbb E[\delta^2\mid\pi]/(2\lambda)$. Exchangeability gives $\mathbb E V=v$. Changing $\pi$ by one transposition changes $V$ by $O_B(1/n)$ since only $O(n)$ pairs are affected. For any permutation statistic with transposition sensitivity $d$, successive exposure of the images gives martingale increments with conditional range at most $d$ by coupling two possible next choices by a transposition. Thus $\operatorname{Var}V=O_B(1/n)$. For $\phi(t)=\mathbb E e^{itW}$, exchangeability and Taylor expansion give
$$
\mathbb E[W e^{itW}]
=\frac{\mathbb E[\delta(e^{itW'}-e^{itW})]}{2\lambda}
=itv\phi(t)+O_B(n^{-1/2}).
$$
Integrating $\phi'=-tv\phi+O_B(n^{-1/2})$ proves the estimate. The same exposure argument applied to $W$ and Hoeffding's lemma give $\mathbb E e^{tW}\le e^{2B^2t^2}$ for real $t$. Hence along every sequence with $v\to v_*$ we have $\mathbb E e^W\to e^{v_*/2}$ by uniform integrability and Gaussian convergence.

### Reduction to one input parameter

Subtract row and column means from $\log A$ and add the grand mean, obtaining $b$ with $B=4c$. This removes a common log offset from all permutation products, preserving every ratio $Z_\pi/Y$. Here $v\le nc^2/(n-1)$ by orthogonal projection. Every limit $\sigma^2\in[0,c^2]$ occurs by taking $\log A_{ij}=\sigma(-1)^{i+j}/\sqrt n$.

Apply independent uniform row and column relabelings $R,C$ to the input. For a fixed list $\pi_1,\ldots,\pi_L$ let
$$
Q^{(n)}_{jk}=n^{-1}\#\{i\mid \pi_j(i)=\pi_k(i)\},\qquad
W_j=\sum_i b_{R(i),C(\pi_j(i))}.
$$
The overlap matrix is in $\mathcal Q_L$ by averaging the row partitions. Conversely decompose any $Q$ into partition weights and allocate disjoint blocks of rows and corresponding columns in these proportions, rounding to integers. On each block assign distinct cyclic shifts to its different classes, using the same shift within a class. Blocks smaller than $L$ may use identity throughout. This gives $Q^{(n)}\to Q$ uniformly since the number of partitions is fixed. We may treat the decomposition coefficients as extra random parameters, or select them measurably by taking the first affinely independent subset in a fixed enumeration whose convex hull contains $Q$ and using its barycentric coordinates.

If $Q^{(n)}\to Q$ and $v\to\sigma^2$, then $(W_j)_j$ converges in law to $\sigma G$. Indeed, conditionally on $C$, each linear combination $\sum_j t_jW_j$ is a permutation sum over $R$ with centered array
$$
d_{i,r}=\sum_j t_j b_{r,C(\pi_j(i))}.
$$
Its conditional variance $\sum_{i,r}d_{i,r}^2/(n-1)$ changes by $O_{c,L,t}(1/n)$ under a transposition of $C$, which affects at most $2L$ rows of $d$. It therefore concentrates around its mean. For equal column labels the expected inner product of two random columns of $b$ is $\sum b_{ij}^2/n$, and for distinct labels it is $-1/(n-1)$ times that value. Consequently the mean variance is
$$
v\sum_{j,k} t_jt_k
\left(Q^{(n)}_{jk}-\frac{1-Q^{(n)}_{jk}}{n-1}\right).
$$
The conditional characteristic function estimate proves the claim. The preceding exponential moment limit supplies the common normalizer, so the ratios converge jointly to $(e^{\sigma G_j-\sigma^2/2})_j$.

### Two-value rank-two tests attain the same game

The entire limiting game remains unchanged if the only inputs are $A_{ij}=\exp(cs_i t_j/\sqrt n)$ with signs $s_i,t_j$. Indeed this family is closed under independent row and column relabelings. Double centering gives $b_{ij}=c(s_i-\bar s)(t_j-\bar t)/\sqrt n$, hence $v=c^2 n(1-\bar s^2)(1-\bar t^2)/(n-1)$. Take $\bar t\to0$ and $\bar s\to\sqrt{1-\sigma^2/c^2}$ to realize every limiting variance. These tests can therefore replace the alternating arrays below. The all-ones input is unnecessary for this result.

### Passing to worst inputs

Random relabeling preserves the target and cannot decrease worst-input success, so we can include it in every strategy. Write the weights as $ma_j$, using arbitrary proportions at zero. Compactify the total mass by adding $\infty$, interpreted as zero success. For $\sigma>0$ the limiting success probability is continuous in the parameters, including at zero and infinity. Indeed, at finite positive mass the weighted sum has no atoms. Regress the Gaussian vector on $\sum_j G_j$. Every regression slope is positive since all entries of $Q$ are nonnegative with diagonal one. Conditional on the independent residual the sum is strictly increasing in this scalar Gaussian. Continuity now follows from Gaussian weak convergence. At zero or infinity use tightness of the maximum and of the inverse minimum of the lognormal terms.

Take a subsequence realizing the upper limit of $p_n$ with nearly optimal strategies and pass to a weak limit of their compactified parameter laws. For each fixed $\sigma>0$ test on the alternating arrays above. The joint convergence just proved applies to every convergent sequence of parameters and corresponding lists. Thus the difference from the limiting success function evaluated at the current parameters tends to zero uniformly over lists, by compactness and contradiction. Integrating gives the upper bound after taking the infimum. Infinite mass can be replaced by zero.

For the reverse bound fix a law $\nu$. Move any mass at $m=K^{-1}$ or $K$ slightly toward $1$. This loses arbitrarily little success uniformly in $0<\sigma\le c$. On $[\eta,c]$ use uniform continuity on the compact parameter range. For $0<\sigma<\eta$ a loss requires crossing the opposite endpoint, which for small moves requires at least one lognormal term bounded away from one by a constant depending only on $K$. The union bound and Gaussian tails make this uniformly negligible as $\eta\downarrow0$.

Realize the modified law by the block construction and uniform relabeling. Along any sequence of nearly worst inputs pass to a subsequence with $v\to\sigma^2$. If $\sigma>0$, conditional convergence and bounded convergence give the stated payoff for the modified law. If $\sigma=0$, all ratios converge to one in probability. With no boundary mass the success limit is $\Pr(K^{-1}<m<K)$, also the limit of the modified payoff as $\sigma\downarrow0$. This proves the reverse bound by letting the perturbation vanish.

## One permutation

Write $u=\log K$ and let $\Phi$ be the standard normal distribution function. If $c^2\le u$, the limiting optimum for $L=1$ is
$$
2\Phi(u/c)-1.
$$
At $\sigma=c$ every choice of mass admits at most this probability, by centering the normal interval. Take $m=e^{c^2/2}$. The two standardized distances to the endpoints are $(u\pm(c^2-\sigma^2)/2)/\sigma$. Both are nonincreasing on $(0,c]$ under the given condition. Thus the worst case occurs at $c$. For $K=2$ the limiting success crosses $2/3$ at $c_*=\log 2/\Phi^{-1}(5/6)$, about $0.7165$. The upper bound from $\sigma=c$ holds for every $c$, including $c^2>u$. At equality the claim concerns the limit only.

## Arbitrary randomized circuits

For fixed $c>0$ and $K>1$, worst-case size for pointwise success at least $2/3$ is $\Theta_{c,K}(n)$ in the fan-in-two arithmetic circuit model. The upper bound uses only nonnegative operations. For uniform $\pi$ the log product has transposition sensitivity at most $4h$, so the exposure bound above gives
$$
\mathbb E Z_\pi^2/(\mathbb E Z_\pi)^2\le e^{8nh^2}
$$
by Jensen's inequality in the denominator. Average $\lceil3e^{8c^2}/(1-K^{-1})^2\rceil$ independent products and apply Chebyshev's inequality.

The lower bound even allows arbitrary deterministic processing of the input entries read by each circuit draw. A connected fan-in-two computation with $s$ operation gates reads at most $s+1$ distinct inputs by edge counting. Choose a fair hidden sign $H$ and independent row signs $\xi_i$ conditional on $H$ with mean $HB/\sqrt n$, for a fixed large $B$ and sufficiently large $n$. Set $A_{ij}=e^{h\xi_i}$. Then $\log Y=h\sum_i\xi_i$ has conditional mean $HcB$ and variance at most $c^2$. Choose $B>1$ with $cB>\log K+6c$. By Chebyshev, except with probability at most $1/36$, $H\log Y>\log K$. Comparing an estimate with one therefore predicts $H$ with probability at least $2/3-1/36$.

For a fixed draw the observed entries reveal at most $s+1$ row signs. The relative entropy between their two laws is at most
$$
(s+1)\frac{B}{\sqrt n}\log\frac{1+B/\sqrt n}{1-B/\sqrt n}
\le 4(s+1)B^2/n
$$
for large $n$. By Pinsker's inequality prediction success is at most $(1+\sqrt{2(s+1)B^2/n})/2$, even after averaging over draws. This forces $s=\Omega_{c,K}(n)$. In particular the linear lower bound holds already on the rank-one row-sign family, and the upper bound works on the full box.

For general $0<h\le1$, independent fair row signs give another bound. Conditional on the observed rows, the remaining $R$ signs have sum on a lattice of spacing two with largest atom $O(R^{-1/2})$ for $R\ge1$, by the central binomial estimate. Success permits at most $1+\lfloor\log K/h\rfloor$ lattice values. Since $R\ge n-s-1$, averaging yields $s\ge n-1-O_K(h^{-2})$. For polynomially shrinking radii the [multiway construction and query lower bound](Shrinking.md) determine the larger size scales as well.
