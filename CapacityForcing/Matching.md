# Forcing joint laws and bridges in unrestricted maximum codes

Fix a finite alphabet $`E`$, integer vectors $`z_a\in\mathbb Z^d`$ spanning $`\mathbb R^d`$ with $`d\ge1`$, and a strictly positive rational probability vector $`\pi`$ with $`\sum_a\pi_a z_a=0`$. The letters $`a`$ may themselves describe joint outcomes of several observations. No independence between those observations is assumed. Use binary logarithms.

**Theorem.** There is a finite simple graph $`G`$ with integer Shannon capacity $`K`$ and a map from its vertices to $`E`$ with the following properties. In a uniform word from **any** maximum code of length $`n`$, let $`A_j`$ be the observed letters and $`S_k=\sum_{j\le k}z_{A_j}`$.

1. The largest code size $`\alpha(G^n)`$ is asymptotic to $`K^n n^{-d/2}`$ times a strictly positive periodic sequence. No positive power attains capacity. The endpoints $`S_n`$ have uniformly exponential tails. Their full limiting distributions along the periods are given below.
2. The paths obtained by linearly interpolating $`S_k/\sqrt n`$ at times $`k/n`$ converge in distribution to the centered Brownian bridge with covariance matrix $`\Sigma=\sum_a\pi_a z_a z_a^\top`$ per unit time before conditioning. On any prescribed $`o(n)`$ distinct sites, the joint law of observations approaches the corresponding independent $`\pi`$ law in total variation.
3. At every stationary optimum and every weak limit of asymptotically optimal stationary inputs, the observations are independent with distribution $`\pi`$. There exists a mixing stationary optimum. More generally we give the exact optimum over lifts of every stationary process with zero conditional drift on its ergodic components.

The simultaneous constraints have no external enforcement. Each code may use the entire strong power. The proof develops the complementary pairs and polynomial loss construction of [S. Chen, S. Chen, Liang, Mao and Zuoning, Section 22 and Appendix B](https://arxiv.org/pdf/2612.24294#page=33). The polynomial order alone is already known. We prescribe correlated steps, identify the limiting weights after optimization within every observation class, and derive the resulting process laws.

## A family of complementary pairs

Take $`d`$ distinct sufficiently large odd primes $`p_i`$. We give details of the pairs using $`q=p_i^4`$ for one index at a time. Put

```math
m=4q-1,\quad N=2^{m-1},\quad b=4q,\quad
a=\sum_{j=0}^{q-1}\binom mj .
```

On the even binary words of length $`m`$, put an edge of $`P`$ at distance $`2q`$ and let $`Q`$ be the complementary graph. Both are transitive by translations. We use the following four facts.

* $`P`$ has a clique of size $`b`$. Indeed [Yu Qing Chen's Hadamard difference set theorem](https://www.sciencedirect.com/science/article/pii/S1071579797901842) with $`h=p_i^2`$ gives a Hadamard matrix of order $`4q`$. For clarity, translates of the difference set have size $`2h^2-h`$ and distinct translates meet in $`h^2-h`$ points, so their sign vectors are orthogonal. Normalize the first row and column to positive signs. Delete that column and convert signs to bits.
* $`Q`$ has a clique of size $`a`$. Take all even words of weight at most $`q-1`$ and complements of all odd words of weight at most $`q-1`$. Within either part distances are less than $`2q`$, and between parts they exceed $`2q`$.
* Over characteristic $`p_i`$, the matrix of entries $`\binom{D+q-1}{q-1}`$ at Hamming distance $`D`$ fits $`P`$, meaning diagonal one and zero at distinct nonadjacent pairs. In the coefficient of $`X^{q-1}`$ in $`(1+X)^{D+q-1}`$ only the exponent modulo $`q`$ matters, since $`(1+X)^q=1+X^q`$. Thus the entry is one just at multiples of $`q`$, here $`0,2q`$. For fixed row the generating function is $`(1+X)^{q-1}`$ times the product of the factors $`1+X\mathbf 1_{x_j\ne y_j}`$. Each indicator is affine in the column bit. The coefficient therefore has multilinear degree at most $`q-1`$ and the rank is at most $`a`$.
* Over characteristic zero or any other odd prime, $`Q`$ has a fitting matrix of rank at most $`b`$. Take the Gram matrix of sign words with an initial positive sign appended, divided by $`4q`$.

The ratio $`N/(ab)`$ tends to infinity. For example $`a\le3^{q-1}(1+1/3)^m`$. Restore the subscripts and choose all primes so that $`\delta_i=\log(N_i/(a_i b_i))>d`$.

## Charging the vector of imbalances

For nonnegative integer vectors $`x,y`$ let $`L(x,y)`$ be the independence number of the strong product with $`x_i`$ copies of $`P_i`$ and $`y_i`$ of $`Q_i`$. Set

```math
B(x,y)=\prod_i (N_i/b_i)^{x_i} b_i^{y_i},
\quad s=x-y,\quad
M(s)=\max(0,\max_i\delta_i s_i).
```

We have

```math
\prod_i N_i^{\min(x_i,y_i)}
\ \le\ L(x,y)\ \le\ B(x,y)2^{-M(s)}. \tag{1}
```

Match opposite factors by equal labels, fixing unused slots, for the lower bound. For the upper bound a transitive factor on $`N`$ vertices with a clique of size $`c`$ costs at most $`N/c`$ upon deletion. Restrict that coordinate to a random translate of the clique and project, retaining an expected fraction $`c/N`$ of the code without losing distinctions. In characteristic zero delete every $`P`$ factor this way and use the rank bounds on the $`Q`$ factors, giving $`B`$. Indeed fitting matrices tensor over one field and restrict to identity matrices on codes. In characteristic $`p_i`$ delete instead every $`Q_i`$ and all $`P_j`$ with $`j\ne i`$, applying rank bounds on what remains. This gives $`B\,2^{-\delta_i s_i}`$. Taking the minimum proves (1).

For each $`a\in E`$ write $`z_a=x(a)-y(a)`$ in positive and negative parts. Use a disjoint union of

```math
m_a=K\pi_a\,2^{\sum_i z_{a,i}}/B(x(a),y(a))
```

copies of the corresponding product for letter $`a`$. A common positive integer $`K`$ makes all multiplicities integers. For an observed word $`w`$ let $`x,y`$ be the accumulated counts and $`s=x-y`$. Different observation words, and different choices of copies within a word, are already separated. Thus every maximum code must use exactly

```math
K^n\pi^{\otimes n}(w)\,f(x,y),\qquad
f(x,y)=2^{\sum_i s_i}L(x,y)/B(x,y) \tag{2}
```

words over $`w`$. With some constants $`0<c<C`$ we have

```math
2^{-C\|s\|_1}\le f(x,y)\le2^{-c\|s\|_1}. \tag{3}
```

Indeed $`M(s)-\sum s_i`$ dominates a positive multiple of the norm since $`\min_i\delta_i>d`$. The lower bound follows by cancelling all matched pairs in (1).

Crucially, at fixed $`s`$ the quantity $`f(x,y)`$ is nondecreasing with each paired count $`\min(x_i,y_i)`$. Adding a pair multiplies $`B`$ by $`N_i`$ and permits at least that factor in $`L`$ by the diagonal. Write $`f_\infty(s)`$ for the supremum over these paired counts. It is the joint limit as they all tend to infinity and satisfies (3). This step allows arbitrary improvements of the codes inside each class.


## The endpoint distribution and the entire path

In this section expectations without a subscript refer to independent $`\pi`$ letters. Put $`\Lambda=\langle z_a-z_b\rangle_{\mathbb Z}`$, a full-rank lattice since the span is full and the mean zero. Fix $`v`$ among the steps. Possible endpoints lie in $`nv+\Lambda`$, periodic in $`n`$. Set

```math
\gamma=\frac{[\mathbb Z^d : \Lambda]}{(2\pi_{\rm circ})^{d/2}\sqrt{\det\Sigma}},
```

where $`\pi_{\rm circ}`$ is the circle constant. The lattice local limit estimate gives, uniformly on that coset,

```math
n^{d/2}\Pr(S_n=s)=
\gamma\exp(-s^\top\Sigma^{-1}s/(2n))+o(1). \tag{4}
```

Indeed the characteristic function has modulus one on the Fourier torus exactly at the characters trivial on $`\Lambda`$. These contribute identical integrals on the permitted coset. Near zero the expansion is $`1-u^\top\Sigma u/2+O(\|u\|^3)`$, since the mean is zero. Scaling by $`\sqrt n`$ gives integrable Gaussian domination near zero and convergence of the Fourier integrands in $`L^1`$ after removing the oscillatory phase, which has modulus one. The remaining compact region contributes exponentially little. Fourier inversion gives (4).

At fixed $`s`$ on a permitted subsequence, conditional on $`S_n=s`$ all paired counts diverge in probability. Each sign of each coordinate occurs with positive probability by the hypotheses. The probability of a linear shortfall from its mean is exponentially small by the exponential moment bound, whereas conditioning costs only a polynomial factor by (4). Thus $`f(x,y)\to f_\infty(s)`$ in conditional $`L^1`$. By (2), (3), (4) and dominated convergence,

```math
\frac{n^{d/2}\alpha(G^n)}{K^n}
=\gamma\sum_{s\in nv+\Lambda}f_\infty(s)+o(1). \tag{5}
```

This proves the capacity claim. Strict loss holds at all positive lengths since some words have nonzero endpoint. Under the uniform maximum code, the endpoint distribution approaches the weights $`f_\infty(s)`$ normalized on this coset in total variation, with uniformly exponential tails by (3)–(5). Conditional on any fixed allowed endpoint the entire observed word law approaches the independent law conditioned on that endpoint in total variation, since its relative density is $`f`$ divided by its conditional expectation.

For a fixed endpoint the latter bridge is exchangeable. On $`l=o(n)`$ sites its density with respect to independent letters is

```math
\Pr(S_{n-l}=s-u)/\Pr(S_n=s)
```

at subtotal $`u`$, where the probabilities are unconditioned. This is bounded by (4) and tends to one in probability since $`u/\sqrt n\to0`$. This proves the claim on short sets of sites.

For completeness, on a prefix of length $`\lfloor tn\rfloor`$ with $`0<t<1`$, the same density is bounded and approaches the Gaussian weight

```math
(1-t)^{-d/2}\exp\!\left(-\frac{w^\top\Sigma^{-1}w}{2(1-t)}\right)
```

at scaled subtotal $`w`$, uniformly for bounded $`w`$. The independent walk converges to Brownian motion with covariance $`\Sigma`$ by the invariance principle. Equivalently the finite-dimensional limits follow from the ordinary central limit theorem on disjoint increments and tightness from the fourth moment bound $`O(|t-u|^2)`$ for scaled interpolated increments, by independence and bounded steps. Weighting by the displayed density gives exactly the Brownian bridge law up to $`t`$. Tightness on the full interval follows from the bounded densities on the first two thirds and reversal on the final two thirds, since the endpoint is fixed. Finally truncate the uniformly exponential endpoint tails and use the conditional total variation conclusion above. This proves the bridge assertion for every sequence of maximum codes.

## Two distinct information scales in every large code

Fix $`\eta>0`$ and $`0<\epsilon<1/2`$. In any code of size at least $`\eta\alpha(G^n)`$ take a uniform word. Split it into $`U,V`$ at any $`k`$ with $`\epsilon n\le k\le(1-\epsilon)n`$ and denote their observed blocks by $`U',V'`$. Uniformly over these codes and cuts,

```math
I(U';V')=\frac d2\log n+O(1),\qquad
I(U;V)\ge c_{\eta,\epsilon}\sqrt n
```

for all sufficiently large $`n`$, with $`c_{\eta,\epsilon}>0`$. Thus even a fixed fractional loss of code size leaves a growing information requirement invisible in the observed blocks.

Indeed the law of the full observation word is dominated by $`O(n^{d/2})2^{-c\|S_n\|_1}`$ times the independent law by (2), (3) and (5). Its relative entropy from that product law bounds $`I(U';V')`$ from above by the chain rule. The endpoint has uniformly bounded entropy by the exponential tail from (4). Furthermore every possible value of $`S_k`$ has probability $`O(n^{-d/2})`$. To see this, use (4) separately on each side of the cut and sum the exponential weight over the endpoints. Thus $`H(S_k)\ge(d/2)\log n-O(1)`$ and $`\mathbb E\|S_k\|_1\ge c'\sqrt n`$ for some $`c'>0`$, since a sufficiently small ball of radius proportional to $`\sqrt n`$ has probability at most one half. Given $`V'`$ the subtotal $`S_k`$ is determined by the endpoint. This gives the lower bound on observed mutual information.

For the full words, fix $`V`$. The possible prefixes form a code. Splitting by their observations and applying (2)–(3) gives

```math
H(U\mid V)\le k\log K-c\,\mathbb E\|S_k\|_1 .
```

Here the conditional entropy of the observations plus their expected log probability under the independent law is nonpositive by relative entropy. Likewise $`H(V\mid U)\le(n-k)\log K`$. Subtract both bounds from $`H(U,V)\ge n\log K-(d/2)\log n-O(1)`$ to conclude.

The square-root order is attained simultaneously at all macroscopic cuts by codes of a fixed positive fraction of maximum size. Choose one bounded endpoint per lattice coset, and at each sufficiently large length use all observation words with that endpoint, all copies, and the diagonal matching code of (1). In each direction pair the first positive token with the first negative token, the second with the second, and so on, fixing leftover labels. The fraction assertion follows from (3)–(5), since the diagonal lower bound itself gives the lower estimate in (3). Conditional on the endpoint the resulting observation law is precisely the independent bridge. Indeed for the diagonal code the ratio in (2) depends only on $`s`$.

Given the counts of positive and negative tokens in each direction separately on each side, the two observation blocks are independent. The ordinal matching on each side, including the indices of tokens paired across the cut, can be read from its own observations and these counts. At most $`\|S_k\|_1`$ pairs cross the cut. Sharing the counts and the ordered crossing labels therefore makes both full blocks conditionally independent. The entropy of this shared information is at most

```math
O(\log n)+\max_i\log N_i\cdot\mathbb E\|S_k\|_1=O(\sqrt n),
```

since the bridge density on such prefixes is uniformly bounded by (4). This proves the matching upper estimate.

## Exact stationary cost on the balanced processes

For a stationary law $`\mu`$ on graph letters write $`D_G(\mu)`$ for the least mutual information rate of a jointly stationary pair with both marginals $`\mu`$ and confusable letters at each time. Confusability means equality or adjacency. Let $`\nu`$ be its observation process, $`h`$ entropy rate, and $`\mathcal I`$ the invariant sigma field of $`\nu`$. Then

```math
D_G(\mu)\le
\log K-\left(\mathbb E_\nu[-\log\pi_{A_0}]-h(\nu)\right)
-c\,\mathbb E_\nu\|\mathbb E_\nu[z_{A_0}\mid\mathcal I]\|_1. \tag{6}
```

Here are details justifying the coupling bound. For a finite graph and a probability vector $`p`$ one can couple two copies on confusable pairs at mutual information at most $`\log\alpha`$. Delete null letters. For the closed adjacency matrix $`T`$ the maximum entropy coupling is $`u_iT_{ij}u_j`$ with $`u_i>0`$. A feasible coupling positive on every allowed entry exists by assigning tiny symmetric edge masses and completing the diagonal. The infinite entropy derivative at zero gives positivity of the optimum. Row and column multipliers then give two factors, replaced by their geometric means by symmetry and uniqueness. Mutual information is at most $`2\log\sum_i u_i`$ by Jensen. Since $`u^\top Tu=1`$, moving combined masses of adjacent pairs to one endpoint without increasing the quadratic form gives $`\sum_i u_i\le\sqrt\alpha`$ by Cauchy–Schwarz. Such a move exists since the form is affine in the split.

Share the observed word in a coupling of length $`n`$, then use this bound within each class of (2). The mutual information is at most

```math
H_\nu(A_1,\ldots,A_n)+n\log K+n\mathbb E_\nu\log\pi_{A_0}
-c\,\mathbb E_\nu\|S_n\|_1 .
```

Concatenate independent paired blocks with random origin and pass to a stationary weak limit. Both marginals converge to $`\mu`$ on fixed windows. Joint entropy rates are paired block entropies divided by length and can only increase in the limit by upper semicontinuity. Dividing by length gives (6) by the ergodic theorem. The parenthesized term there equals marginal relative entropy from $`\pi`$ plus marginal entropy minus entropy rate. It is lower semicontinuous and vanishes exactly for independent $`\pi`$ observations.

Suppose now $`\mathbb E_\nu[z_{A_0}\mid\mathcal I]=0`$ almost surely. Independently in each coordinate direction, read $`x_i(A_j)`$ positive tokens or $`y_i(A_j)`$ negative tokens in a fixed local order. Match opposite tokens by increasing positive time separation, matching all available earlier positive tokens to available later negative tokens at that separation in local order. At a given separation each positive site has a unique possible target and each negative site a unique possible source.

This gives a perfect matching almost surely. On each ergodic component the densities of unmatched positives and negatives agree by stationarity, summing the matched intensities over all separations. If positive, both kinds recur arbitrarily far in both directions, contradicting the processing of a positive followed by an unmatched negative at their separation.

Choose copy indices uniformly and independently given the observations. For every matched pair give both ends the same uniform label from the corresponding $`N_i`$ choices, independently across pairs. In a confusable stationary joining the observations and copy indices must agree. Hence so must the matching, and any differing pair label would be distinguished at one of the complementary factors. Only the diagonal joining remains. Its mutual information rate is the source entropy rate, which by reading the positive labels is at least

```math
h(\nu)+\mathbb E_\nu\left[\log m_{A_0}+\sum_i x_i(A_0)\log N_i\right]
=\log K+\mathbb E_\nu\log\pi_{A_0}+h(\nu).
```

The equality uses the zero means. Thus (6) is sharp for every such observation process. For independent $`\pi`$ observations this lift is a mixing factor of independent random variables, giving an actual optimum. Lower semicontinuity of the parenthesized loss proves the assertion about weak limits.

The endpoint weights in (5) are limits of fully optimized finite codes. They affect the subexponential factor. The exponential rate in this construction is the explicitly chosen integer $`K`$, so these results do not establish noncomputable ordinary capacity.
