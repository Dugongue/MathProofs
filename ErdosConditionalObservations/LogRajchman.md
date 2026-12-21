# A Fourier test in logarithmic dilation and moving base coordinates

Let $A$ be a bounded infinite subset of the real line, translated so that $0\in\overline A$. Let $K$ be a compact real set of positive length. Write
$$
 P(K)=\{(x,t): t\ne0,\ x+tA\subset K\}.
$$
A probability measure is Rajchman if its Fourier transform tends to zero at infinity. We use $e(y)=\exp(2\pi i y)$.

**Removal theorem.** Given $\epsilon>0$, there is a compact $E\subset K$ with $|K\setminus E|<\epsilon$ having the following property. For each surviving $(x,t)\in P(E)$, each neighborhood of it contains a compact subset of $P(K)$ supporting a probability $\mu$ such that
$$
 \lim_{|u|+|v|\to\infty}\ 
 \sup_{|a|\le M}
 \left|\int e\big(u(y+a s)+v\log|s|\big)\,d\mu(y,s)\right|=0
 \tag{1}
$$
for every finite $M$. The probability is common to the entire family of anchors. More generally, replace $a s$ by $\phi(\log|s|)$ for any given countable collection of compact families of continuous functions on bounded closed log intervals covering the support, with uniformity within each family.

In particular if the log absolute scales of copies in a positive compact host support no Rajchman probability, then an arbitrarily small additional deletion removes **all** copies. The same holds if on each band one can exclude the joint measures in (1). The criterion does not require a quantitative rate of Fourier decay. It concerns logarithmic dilation. No change-of-variables assertion for Rajchman measures under exponentiation is used.

The relative configuration method appears in theopavlove's [Left to Solve notes 2496164 and 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0). For Rajchman measures on the pattern itself see [Iosevich, Kulkarni, Mora Cuéllar, Rojas Aravena and Yavicoli](https://arxiv.org/abs/2609.04456). Here the measures are on parameters of surviving copies. The harmonic part of the proof builds a common measure from finite configurations, without any dimension assumption.

## 1. Discarding pieces of zero cost

Use the whole locally compact set $P=P(K)$ in the open affine group, including both signs. It is relatively closed since each point condition is closed. The cost of $B\subset P$ is the infimum of the lengths of open sets whose intersection with every copy parametrized by $B$ is nonempty. The cost is countably subadditive. Remove from $P$ the union of all relatively open subsets of zero cost. This union still costs zero by second countability. Call the remaining relatively closed, locally compact set $Q$. Every nonempty relatively open part of $Q$ has positive cost since its extension to $P$ adds only a set of zero cost.

For every nonempty relatively open $O\subset Q$ and positive integer $n$, there is a neighborhood $V$ of the identity in the real affine group such that for **any** $h_1,\ldots,h_n\in V$ there is $g\in O$ with $h_i g\in O$ for all $i$. Here $g(z)=x+t z$ and composition acts on the left. To see this, take a nonempty relatively open patch $O'$ with compact closure in $O$. Choose the maps close enough to the identity that $h_i\overline{O'}$ stays inside the ambient open set defining $O$. The length of $K\setminus h_i^{-1}K$ tends uniformly to zero with the neighborhood size by $L^1$ continuity of affine changes of variables. By outer regularity cover all these differences by open sets with total length less than half the cost of $O'$. Also pull back through the $h_i$ an open deletion hitting $P\setminus Q$ of arbitrarily small length. Some $g\in O'$ avoids all deletions since their cost is below that of $O'$. Its transforms are in $P$ and outside $P\setminus Q$, as required.

Delete an open set of length below $\epsilon$ hitting $P\setminus Q$, and take its complement inside $K$. All copies left are in $Q$. Around any one take a relatively open patch with compact closure $L\subset Q$ in the requested neighborhood, of constant sign of the slope. The finite configuration assertion holds in every relatively open piece of $L$, by first intersecting with the dense patch.

## 2. Approximating cancellation in an arbitrary patch

Let $\Phi$ be a compact family of continuous real functions on a closed interval containing the log coordinates of $L$, with the uniform norm. For $z=(y,s)$ put
$$
 f_{u,v,\phi}(z)=e(u(y+\phi(\log|s|))+v\log|s|).
$$
For any nonempty relatively open part $O$ of $L$ and any $\delta>0$ there exists a probability $\rho$ compactly supported in $O$ satisfying
$$
 \sup_{\phi\in\Phi,\ |u|+|v|\ge R}|\rho(f_{u,v,\phi})|\le\delta
 \tag{2}
$$
for some $R$. The scale $R$ need not be uniform over patches.

Choose a smaller relatively open patch with closure in $O$, and choose $m$ with $m^{-1/2}<\delta/5$. Apply the configuration assertion with $m^2$ maps
$$
 h_{ij}(z)=b_i+\exp(d_j)z ,
$$
where $b_i$ are independent uniform on $[-r,r]$, $d_j$ independent uniform on $[-w,w]$, all independent. Fix $r>0$ small enough, then take $w>0$ sufficiently small for the assertion to apply. For each realization choose a common $g=(x,t)$ and take the empirical probability on the $m^2$ points $h_{ij}g$ in the smaller patch. Its absolute integral factors as
$$
 \left|\frac1m\sum_i e(u b_i)\right|
 \left|\frac1m\sum_j
 e\big(u(e^{d_j}x+\phi(\log|t|+d_j))+v d_j\big)\right|.
$$
A uniform interval average of $e(u b)$ has absolute value at most $1/(2\pi r|u|)$ for $u\ne0$. The expected absolute empirical average is at most this plus $m^{-1/2}$ by variance. Thus for $|u|\ge U$ with $U$ sufficiently large the first factor has expectation below $2\delta/5$.

Now shrink $w$ so that when $|u|\le U$, the second factor differs from $|m^{-1}\sum_j e(v d_j)|$ by at most $\delta/5$ uniformly over $g$ and $\phi$. This uses bounded $x$ and equicontinuity on the compact interval, comparing to the constant phase at $d_j=0$. For $|v|\ge V$ the latter empirical average has expected magnitude below $2\delta/5$ by the same estimate. Take $R=U+V$.

More precisely these are measurable upper bounds independent of the choice of $g$. For any finite list of tests in (2) and nonnegative weights of sum one, some realization has weighted sum of these bounds below $\delta$. Therefore a probability on the compact closure of the smaller patch meets all those finite constraints. Indeed apply finite minimax to the real parts of the tests multiplied by arbitrary unit phases, or separate the convex compact set of their vectors of integrals from the closed orthant with every coordinate at most $\delta$. Separation would give nonnegative weights contradicting the preceding estimate. Finite intersection compactness over all tests and phases proves (2).

## 3. One measure for all frequencies

Write the requested collection as increasing finite unions $\Phi_n$ and include the zero function. Let $\delta_n=2^{-n}$. For each $n$ probabilities satisfying (2) with $\delta=\delta_n$, $\Phi=\Phi_n$ and some $R$ are weakly dense among probabilities on $L$. Indeed approximate by finite atomic measures and replace each atom by a probability on a sufficiently small patch around it. Take the largest of the finitely many cutoffs. The class is also convex.

Start with one such $\mu_1$ and cutoff $R_1$. Given $\mu_n,R_n$, let $B_0=R_n$ and $m\ge1/\delta_n$. Successively choose $m$ probabilities $\rho_j$ from the dense class for $n+1$. Require each to approximate $\mu_n$ on the tests with $\phi\in\Phi_n$ and $|u|+|v|\le B_{j-1}$ to within $\delta_n$. These tests are norm compact by continuity on compact parameter sets, so weak approximation suffices by a finite net. Take $B_j>B_{j-1}+1$ above its new cutoff. Let $\mu_{n+1}$ be the average of these probabilities, $R_{n+1}=B_m$.

On the original tests below $R_n$ this average differs from $\mu_n$ by at most $\delta_n$. For $\phi\in\Phi_n$ and a frequency size between $R_n$ and $R_{n+1}$, at most one term is in its transition interval. Earlier terms are bounded by $\delta_{n+1}$, later terms by $2\delta_n$ using approximation to $\mu_n$. Thus the average has absolute value at most $3\delta_n$ there. Above $R_{n+1}$ it satisfies the new bound for all of $\Phi_{n+1}$.

Take any weak limit point. On the $n$th transition interval its original tests are bounded by $3\delta_n+\sum_{k>n}\delta_k$. These bounds tend to zero. Each fixed family is included eventually, which proves the assertion. For (1) take $\phi(l)=a\,\operatorname{sign}(t)\exp(l)$ for $|a|\le n$ on the chosen patch.

## An application to sets of dimension zero

The [affine configuration construction](../ErdosSimilarityFibres/InfiniteConfigurations.md) gives a nonempty compact set of Hausdorff dimension zero with exactly the relative configuration property used in Sections 2 and 3. It can be taken inside any prescribed small open set of positive-slope affine maps. Those sections therefore also produce joint Rajchman probabilities with property (1) on sets of Hausdorff dimension zero. In particular the conclusion concerns qualitative Fourier decay, with no positive power inferred.

Conversely, if the log scale set in a host is covered by countably many Borel sets each null for every Rajchman probability, the deletion theorem applies by countable subadditivity to the marginal of any putative measure in (1). This is a sufficient criterion to exclude all copies. We have not constructed such a host for arbitrary $A$.
