# How many real maps can carry a common domain into a large compact set?

Let $G:(0,1]\to(0,\infty)$ tend to infinity at zero, as slowly as desired. Write $N_r$ for the covering number by closed balls of radius $r$. All lengths are Lebesgue measures.

**Affine theorem.** Given $\eta>0$, there is a compact $E\subset[0,1]$ of length greater than $1-\eta$ with the following properties. For any measurable $F\subset[0,1]$ write
$$
 T(F)=\{(s,b)\in\mathbb R^2\mid sx+b\in E\text{ for almost every }x\in F\}.
$$
For each $\delta>0$, uniformly over $|F|\ge\delta$, for all sufficiently small $r$,
$$
 N_r(\{s\mid (s,b)\in T(F)\text{ for some }b\})\le G(r),
 \qquad N_r(T(F)\cap\{|s|\ge\delta\})\le G(r).
 \tag{1}
$$
Use the maximum metric on coefficients. Each slope may use its own translation. In particular if $F+B\subset E$ and $|F|>0$, then $N_r(B)\le G(r)$ eventually. The same holds for a positive-measure $F$ anywhere on the line in this sumset assertion, by restriction to a translated unit interval.

Taking $G(r)$ initially replaced by $\min(G(r),\log(2/r))$, we can ensure the parameter sets in (1) have upper box dimension zero. This replacement strengthens both the covering bounds and the error allowances below. One may even prescribe a Hausdorff gauge $h$ tending to zero and arrange zero $h$-measure by taking $G(r)h(2r)\to0$. For the full coefficient set including arbitrarily small **nonzero** slopes, the Hausdorff conclusion follows by countable union.

In contrast, for every positive-measure compact target there are uncountably many simultaneous translations or dilations of some common domain of positive measure. We give a quantitative version in Section 5.

The quantifiers differ from those in [Shmerkin and Yavicoli on full measure universality](https://arxiv.org/abs/2503.21079), where one fixes a Cantor pattern, and [Kulkarni and Mora Cuéllar on exceptional parameters](https://arxiv.org/abs/2611.15734), where copies of a fixed infinite pattern may have unrelated centers. Here the domain may be chosen **after** the target but must have positive measure and be shared. This leaves the Erdős similarity conjecture for general infinite sets open. The independent random deletions below are related to the common-center estimates in *Independent centers and repeated intersections in the Erdős similarity problem*. We include the complete argument.

## 1. A theorem for compact families

Let $(X,\mu)$ be a probability space and $K$ a compact metric space of parameters. Suppose $t\mapsto f_t$ is continuous from $K$ to $L^1(X,\mu)$, with real values for the functions. Require that $\mu(f_s=f_t)=0$ for distinct parameters. For some $\alpha>0$ suppose

* for each $\tau>0$ and each $t$, one can discard a set of measure at most $\tau$ so that on the remainder the inverse image under $f_t$ of each interval of length $u\le1$ has measure at most $C_\tau u^\alpha$, with $C_\tau$ independent of $t$,
* the $L^1$ covering numbers of $\mathcal F=\{f_t\mid t\in K\}$ satisfy
$$
 \log N_u(\mathcal F)=o(u^{-\alpha}).
 \tag{2}
$$

**Theorem.** For any prescribed countable list of such families, possibly on different probability spaces, one compact $E\subset[0,1]$ of length greater than $1-\eta$ works for all of them. For each family and each $\delta>0$, eventually as $r\downarrow0$,
$$
 N_r\big(\{t\in K\mid f_t(x)\in E\text{ for almost every }x\in F\}\big)
 \le G(r)
 \quad\text{for every measurable }F\subset X\text{ with }\mu(F)\ge\delta .
 \tag{3}
$$
The covering metric in (3) is the original parameter metric, with no quantitative comparison to the $L^1$ metric required. Sections 3 and 4 verify the hypotheses for compact Sobolev families and prove (1), including a refinement for coefficients tending to zero.

## 2. Finite tests and proof

Fix $0<p<1$, $0<a<1$, $r>0$ and finitely many families. Choose an integer $m$ with $4/(pm)<a/8$. We construct a single open $U$ of length at most $30p$ such that for every $m$ parameters at pairwise distances greater than $r$ in any one family, outside a set of measure less than $a$, at least $pm/2$ of the maps take values outside $[0,1]\setminus U$.

First, within each family
$$
 \sup_{d(s,t)\ge r}\mu(|f_s-f_t|\le u)\longrightarrow0\quad (u\downarrow0).
$$
Otherwise take convergent subsequences of pairs. Convergence in measure forces a positive-measure equality set at the limit, a contradiction. The same conclusion with threshold $3u$ follows.

Put $u=1/N$ for large integers $N$, and fix $\tau=a/(16m)$. Choose an internal $\tau u$ net for each family in $L^1$, using (2) with half that radius if necessary. For each net function choose the discarded set in the first hypothesis. Let $h_1,\ldots,h_m$ be the net representatives of a separated tuple. Outside measure at most $m\tau$, all the approximations have pointwise error at most $u$. Outside another set of measure less than $a/16$, all true values have mutual distances greater than $3u$ for sufficiently large $N$. The discarded sets cost at most another $m\tau$.

Partition $[-1,2)$ into cells of length $u$. Mark each independently with probability $p$. Take $U$ to be the union of open $2u$ neighborhoods of marked cells. Its expected length is at most $15p$. Count a net value as a hit if it lies outside $[-1,2)$ or in a marked cell. A hit forces the corresponding true value outside $[0,1]\setminus U$ when the approximation error is at most $u<1$.

For **each net tuple**, let $Z$ be the measure of points outside its discarded sets at which the in-range net values occupy distinct cells but there are fewer than $pm/2$ hits. At each eligible point the hit count dominates a binomial variable with parameters $m,p$, so $\mathbb E Z\le 4/(pm)<a/8$ by Chebyshev's inequality.

Changing cell $i$ alone affects $Z$ by at most $c_i$, the sum over the net tuple of the measures of the preimages of that cell off the corresponding discarded sets. Hence
$$
 \max_i c_i\le m C_\tau u^\alpha,\qquad
 \sum_i c_i\le m,\qquad
 \mathbb P(Z\ge a/4)\le
 \exp\left(-\frac{a^2}{128m^2 C_\tau u^\alpha}\right).
$$
For the last inequality expose the marks one at a time. The conditional expectation increments have mean zero given the past and absolute value at most $c_i$. By convexity their conditional exponential moments at $\lambda$ are bounded by $\cosh(\lambda c_i)\le\exp(\lambda^2 c_i^2/2)$. Multiply the bounds and optimize the exponential tail estimate.

By (2), the union bound over all net tuples tends to zero in each family. There are only finitely many families and the length bound holds with probability at least one half. Choose an outcome meeting all bounds. For every true separated tuple the exceptional measures above and $Z$ total less than $a$, which proves the finite test.

Take $a_j=1/(j+1)$, $0<p_j<1$ with $30\sum p_j<\eta$, and choose $m_j$ as in the test. Choose strictly decreasing $r_0,r_1,\ldots$ tending to zero so that
$$
 G(r)\ge\max(m_j+1,p_j^{-2})\qquad (0<r\le r_{j-1},\ j\ge1).
$$
The radii are chosen **before** the tests. At $r_j$ use the test on the first $j$ families, obtaining $U_j$. Put $E=[0,1]\setminus\bigcup_j U_j$.

For $r_j\le r\le r_{j-1}$ and $a_j<\delta/2$, integrating the hit count over $F$ shows that among any $m_j$ parameters separated by more than $r$, one must satisfy
$$
 \mu(\{x\in F\mid f_t(x)\notin E\})\ge p_j\delta/4.
$$
Consequently (3) holds even allowing each map to fail on a subset of $F$ of measure at most $\delta/(8\sqrt{G(r)})$. Indeed a maximal separated sublist of the eligible parameters has fewer than $m_j$ members and its closed $r$-balls cover. This argument uses only finite lists, so there is no need for a simultaneous choice of null sets for uncountably many maps.

## 3. Compact differentiable and Sobolev families

On $X=[0,1]^d$ with Lebesgue measure, the theorem applies to any compact family in $W^{d,1}(X)$, continuously parametrized in this norm, with distinct members unequal almost everywhere and each gradient nonzero almost everywhere. Here we take the Sobolev space as the completion of smooth functions on the cube in the sum of the $L^1$ norms of derivatives through order $d$. In particular compact families in $C^1$ work on the interval under these nondegeneracy assumptions.

First the image probabilities are uniformly absolutely continuous. Otherwise along a convergent subsequence $f_n\to f$ in the Sobolev norm there are open sets $O_n$ of lengths tending to zero with $\mu(f_n\in O_n)$ bounded away from zero. On any fixed subcube $Q$ and any coordinate $i$,
$$
 \left|\int_Q {\bf 1}_{O_n}(f_n)\partial_i f_n\right|
 \le 2 |O_n|.
$$
Indeed approximate the open-set indicator from below by continuous functions in $[0,1]$ vanishing off the open set. Their primitives starting at $-\infty$ are bounded by $|O_n|$. Integrate along lines for smooth functions, then pass to $f_n$ by smooth approximation in the Sobolev norm and almost everywhere convergence along a subsequence. For each continuous test this passage uses convergence of derivatives in $L^1$ and dominated convergence against the limiting derivative. Finally take the indicator limit.

Choose $\gamma>0$ so the set where $\|\nabla f\|_\infty\le2\gamma$ has arbitrarily small measure. Approximate $\nabla f$ in $L^1$ to arbitrarily small error by a vector constant $v_Q$ on each cell of a fixed finite cubical grid, using continuous approximation. Cells with $\|v_Q\|_\infty\le\gamma$ have arbitrarily small total measure by the preceding choice and Markov's inequality. On every other cell choose $i$ attaining the maximum. Then
$$
 \gamma\mu(Q\cap\{f_n\in O_n\})
 \le 2|O_n|+\int_Q|\partial_i f_n-(v_Q)_i|.
$$
Sum and take the limit superior, using arbitrarily small approximation error relative to $\gamma$. This contradicts the proposed lower bound. By regularity the conclusion holds for Borel sets too. Each image density integrates to one, so its region above $C$ has length at most $1/C$. Discarding the inverse image costs uniformly little for large $C$. This proves the first hypothesis with $\alpha=1$.

For completeness we give the entropy argument using classical piecewise polynomial approximation (compare [Birman and Solomyak](https://www.mathnet.ru/eng/sm4132)). On each dyadic cube of side $2^{-l}$ subtract a polynomial of degree below $d$ making all derivatives through order $d-1$ of the remainder have mean zero there. Determine the coefficients from highest order down, using monomials divided by the corresponding multi-index factorials. For any mean-zero function on such a cube,
$$
 \|v\|_1\le 2^{-l}\sum_i\|\partial_i v\|_1,
$$
by subtracting coordinate averages successively, using the fundamental theorem of calculus in one dimension and then smooth approximation. Iteration gives a piecewise polynomial $P_l f$ with
$$
 \|f-P_l f\|_1\le C_d 2^{-ld}\|f\|_{W^{d,1}}.
$$

On the Sobolev ball of radius $b$ about zero let $L$ be the least nonnegative integer with $C_d b2^{-Ld}\le u/2$. With $P_{-1}=0$, the differences $P_l f-P_{l-1} f$ have $L^1$ norm at most $C'_d b2^{-ld}$ in spaces of dimension at most $C'_d 2^{ld}$. Cover each such ball for $0\le l\le L$ at radius $u 2^{l-L}/4$. In dimension $D$ a ball of radius $R$ needs at most $(1+2R/\rho)^D$ balls of radius $\rho$, by packing disjoint half-radius balls and comparing volumes. Thus the sums of net points cover at radius $u$ with log cardinality bounded by
$$
 C''_d\sum_{l=0}^L 2^{ld}(1+L-l)
 \le C'''_d(1+b/u).
$$
A compact family lies in finitely many translates of the ball for every fixed $b>0$. Multiplying the log bound for this union by $u$, taking the limit superior and then letting $b$ decrease to zero proves (2).

## 4. Polynomial coefficients including the affine theorem

The same target can be required to satisfy the following for every number of variables $d$ and degree bound $D$. Let $F\subset[0,1]^d$ have measure at least $\delta>0$. Among real polynomials of degree at most $D$ mapping $F$ almost everywhere into $E$, consider

1. all vectors of nonconstant coefficients, ignoring the constant term,
2. all **full** coefficient vectors with at least one nonconstant coefficient of magnitude at least $\delta$.

Both sets have covering number at most $G(r)$ at every sufficiently small radius $r$ in the maximum metric, uniformly in $F$. This implies (1). Even the error allowance at the end of Section 2 is valid.

First, all coefficients are bounded in terms of $d,D,\delta$ alone, since such a polynomial has absolute value at most one on a set of measure at least $\delta/2$ for small $r$. Otherwise normalize by the maximum coefficient and pass to a coefficient limit. The resulting nonzero polynomial vanishes on a set of measure at least $\delta/2$ by uniform convergence and continuity of measure from above. This is impossible by induction on variables and Fubini, applying the univariate root bound away from the common zeros of the coefficient polynomials.

At stage $j$ of Section 2 include in the finite test all polynomial families with $1\le d,D\le j$, coefficients in $[-j,j]$ and nonconstant coefficient vector of maximum norm at least $r_j$. They are compact in the required Sobolev norm. Any two distinct polynomials are unequal almost everywhere and each nonconstant polynomial has a nonzero partial derivative almost everywhere by the same zero-set argument. The test allows these additional families to depend on $r_j$ since the mesh $u$ is chosen last.

For $r_j\le r\le r_{j-1}$ and large $j$ the second set therefore needs fewer than $m_j$ balls. For the first, project the covers for the tested family, adding a single ball about zero for all omitted small nonconstant coefficients. The choice of $r_{j-1}$ absorbs this extra ball.

## 5. Simultaneous Cantor families always exist

For **every** compact $H\subset[0,1]$ of positive length, every $0<\rho<1$ and every divergent $G$ as above, there are compact $F\subset H$ of length greater than $(1-\rho)|H|$ and Cantor sets $S\subset[1,1+\rho]$, $B\subset[0,\rho]$, containing $1$ and $0$ respectively, such that
$$
 SF+B\subset H,\qquad N_r(S\times B)\le G(r)
$$
for all sufficiently small $r$. Thus uncountability alone survives even for product families with nearly the whole target as a common domain.

Choose radii $q_0>q_1>\cdots\downarrow0$ with $G(r)\ge4^j$ for $r\le q_{j-1}$, $j\ge1$. For either flow $L_t(x)=x+t$ or $L_t(x)=e^t x$ start from a positive compact $K_0\subset[0,1]$. Choose $t_j>0$ recursively with $t_j<t_{j-1}/4$ for $j>1$, $t_j<q_{j-1}/4$ and $t_1<\log(1+\rho)/2$, such that
$$
 K_j=K_{j-1}\cap L_{t_j}^{-1} K_{j-1}
 \quad\text{loses length less than }\rho |K_0|\,2^{-j-1}
$$
relative to $K_{j-1}$. This uses continuity in $L^1$ under translations and dilations at the identity, immediate by approximating the indicator by continuous compactly supported functions and using change of variables.

For every $t$ in the set of binary subsums $\sum_j\varepsilon_j t_j$, the flow $L_t$ takes $\bigcap_j K_j$ into $K_0$, by induction for partial sums and closedness for limits. These subsums form a Cantor set since each term exceeds the entire following tail, and the coding is continuous. After $j$ digits the tail is below $q_j/3$, so even after exponentiation the resulting set is covered by $2^j$ balls of radius $q_j$.

First use translations starting at $H$, producing $B$ and the intermediate intersection. Then use dilations starting at that intersection, producing $S$ by exponentiation and the final $F$. The two losses total less than $\rho |H|$. For $q_j\le r\le q_{j-1}$ the product needs at most $4^j$ balls, as claimed. The digits here can be arbitrarily sparse. The construction does not give an invariant lower bound on their consecutive ratios.
