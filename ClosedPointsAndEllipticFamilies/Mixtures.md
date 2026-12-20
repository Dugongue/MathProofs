# A single Gaussian width separates all finite mixtures of elliptic curves

## 1. A scalar invariant

For $\sigma>0$ put
$$
 g_\sigma(u)=\frac{\exp(-u^2/(2\sigma^2))}{\sqrt{2\pi}\sigma},
 \qquad
 X_{E,\sigma}(y)=\sum_{p\nmid N_E}\frac{a_p(E)\log p}{p}\,g_\sigma(\log p-y).
$$
For a finite list of elliptic curves over $\mathbb Q$ and positive real algebraic weights $b_i$, observe just
$$
 \mathcal B_\sigma=\liminf_{y\to\infty}\sum_i b_i X_{E_i,\sigma}(y).
$$
Merge rationally isogenous terms by summing their weights. The following claims concern exact real numbers.

**Theorem.** There is one computable real width $\sigma\in(1,2)$, independent of the list, with both properties below.

1. The observation is finite exactly when every constituent satisfies the Riemann hypothesis for its completed elliptic $L$-function. Otherwise it is $-\infty$.
2. Whenever finite, this one number uniquely determines the entire merged list, including the weights.

In fact the first assertion holds at every positive width. The second holds outside a countable exceptional set of widths, simultaneously for all the lists. It holds even with the sums truncated to $|\log p-y|\le 2\sigma\sqrt y$.

Assuming OpenAI's proposed elliptic RH, this gives an additive injective real-valued invariant of finite products of rational elliptic curves up to rational isogeny, using unit weights. It requires no bound on the number of factors or their conductors. The unconditional result is the criterion and injectivity on the class passing that criterion. See [the window formulas](Analysis.md) for the analytic conventions and the status of the external claims.

## 2. Detecting a failed zero hypothesis without cancellation

The proof of the Laplace formula in [§3 of the window argument](Analysis.md) works with $W(z)=\exp(\sigma^2z^2/2)$ in place of the spline transform. Indeed the Gaussian sum on $y<0$ is bounded by a constant times $\exp(-y^2/(2\sigma^2))$, by separating that factor from the Gaussian at $\log p-y$. Removing this half-line changes the bilateral transform by an entire function. The remaining terms of power at least two and the bad factors are holomorphic corrections on $\Re z>0$ as before.

A finite lower limit or a lower limit of $+\infty$ gives an eventual lower bound. Shift the weighted sum by a constant to make it nonnegative on $y\ge0$. Its transform on $\Re z>0$ can have poles only at $z=\rho-1$, for zeros with $\Re\rho>1$ in arithmetic normalization. At such a point its residue is
$$
 -\exp(\sigma^2z^2/2)\sum_i b_i\,\operatorname{ord}_{s=\rho}L(E_i,s).
$$
All weights are positive, so no such pole cancels, and at a real pole the residue is negative. The nonnegative Laplace integral argument of [§3](Analysis.md) excludes every such pole. The functional equations give RH for each constituent.

Conversely, under these zero hypotheses the absolute convergence and common phase recurrence in [§§2 and 4](Analysis.md) apply to every scaled Gaussian. All members simultaneously approach their minima. Consequently
$$
 \mathcal B_\sigma=\sum_i b_i B_{E_i}(\sigma),\qquad
 B_E(\sigma)=\frac12-\sum_\gamma e^{-\sigma^2\gamma^2/2},
$$
where the zeros are $1+i\gamma$ with multiplicity. The truncation assertion follows even without RH. On unit intervals in $\log p$ the absolute weight before smoothing is $O(e^{(\log p)/2})$ using the interval's upper endpoint. The omitted Gaussian tails are bounded by a geometrically decreasing sum starting at order $\exp(-3y/2+O_\sigma(\sqrt y))$, as in [§5](Analysis.md).

## 3. Linear independence before choosing the width

Use the following expression for **all** elliptic curves, whether or not RH holds,
$$
 B_E^*(\sigma)=\frac12-A_1(g_\sigma)-(\log N_E)g_\sigma(0)
             +2\sum_{p,j\ge1}d_{p,j}(E) g_\sigma(j\log p).
$$
Here $A_1$ and $d_{p,j}$ are as in [equation (4)](Analysis.md), with all bad factors included. By the untranslated explicit formula $B_E^*=B_E$ whenever RH holds. These functions are real analytic for positive $\sigma$. Indeed near each positive width both $\Re\sigma^2$ and $\Re(1/\sigma^2)$ stay positive, giving normal convergence of the integral and series.

For any pairwise rationally nonisogenous curves these functions are linearly independent over $\mathbb C$. Suppose a finite linear combination with coefficients $c_i$ vanishes identically. Divide by $g_\sigma(0)$ and let $\sigma\downarrow0$. The archimedean term satisfies
$$
 A_1(g_\sigma)/g_\sigma(0)=2\log(1/\sigma)+O(1).
$$
To see this, substitute $v=\sigma t$ in its integral. The logarithmic derivative has real part $\log(1+|t|)+O(1)$ by Stirling's formula. The integral of $\log(\sigma+|v|)$ against the fixed Gaussian is bounded as $\sigma\downarrow0$, giving the claim. All prime terms after division tend to zero by domination at a fixed positive width. Hence $\sum_i c_i=0$ and then $\sum_i c_i\log N_{E_i}=0$.

The remaining series is a sum of exponentials with strictly ordered exponents $(\log p^j)^2$. Divide by the first exponential with a nonzero coefficient, if there is one, and again take $\sigma\downarrow0$. The tail tends to zero by the same domination. This is impossible. In particular
$$
 \sum_i c_i a_p(E_i)=0
$$
at every common good prime.

For completeness the good trace functions are linearly independent. Their rows are rational, so a complex dependence would give a rational one by finite-dimensional linear algebra. Clear denominators and move negative terms to the other side. The resulting two products have equal Frobenius traces at all common good primes. Chebotarev density and the character criterion for semisimple representations identify their semisimplified rational $\ell$-adic Tate modules. [Faltings' semisimplicity and isogeny theorems](https://doi.org/10.1007/BF01388432) give isogenous products. Applying $\operatorname{Hom}_{\mathbb Q}(E_i,-)\otimes\mathbb Q$ shows that each multiplicity agrees, since homomorphisms between nonisogenous elliptic curves vanish. This also covers a zero product on one side, using the zero representation. Thus all coefficients vanish.

For every nonzero algebraic linear combination its positive real zero set is discrete and hence countable. Take the union over the countably many finite lists of pairwise nonisogenous curves and algebraic coefficients. Outside this set the individual values are linearly independent over the real algebraic numbers. Subtracting two finite observations proves uniqueness.

## 4. Choosing a computable width

A countable exceptional set by itself would give no computability conclusion. We give an effective nested-interval argument independent of RH.

Enumerate finite lists of nonsingular integral Weierstrass equations together with nonzero vectors of real algebraic coefficients. Output a list only after distinguishing every pair by a good prime trace. Run all searches in parallel. This enumerates precisely the required lists by the trace argument above.

At positive rational widths the starred expressions are computable reals, uniformly in the equation and width. The conductor and local factors are computable by Tate's algorithm and finite point counts. For $e^n\le p^j<e^{n+1}$ bound the number of terms by $e^{n+1}$ and $|d_{p,j}|$ by $2(n+1)e^{-n/2}$. After Gaussian decay this gives an effective summable tail. In the gamma integral one can use
$$
 \Re\psi(1+it)=-\gamma_{\rm Euler}+
 \sum_{n\ge1}\frac{t^2}{n(n^2+t^2)}
$$
for the digamma function. This gives a polynomial majorant on the full line and an effective tail on compact intervals. All the estimates remain effective for the first width derivative on $1\le\sigma\le2$, by including a fixed polynomial in $t$ or $j\log p$. Thus rational upper bounds for the absolute derivative of each combination can be computed there.

Start with a closed rational interval of positive length inside $(1,2)$. For the next listed combination find a closed rational subinterval of positive length in the interior, of length at most $2^{-n}$ at stage $n$, where the combination is bounded away from zero. Search in parallel over rational centres, radii and approximation precisions. A certified lower bound at the centre exceeding the derivative bound times the radius suffices. Analytic independence ensures termination. Fix an enumeration and break ties by first success in that enumeration. The unique nested point is a computable width with the claimed property. This proves the theorem. $\square$

## 5. A consequence for whole rank-jump orbits

Take the nonthin union $\mathcal U$ constructed in [the K3 theorem](Geometry.md). Under the elliptic RH assertion, a single observation at the common width determines **any finitely supported nonnegative algebraic weight function on $\mathcal U$**, since distinct points there have geometrically nonisogenous fibres. For integer weights this distinguishes all finite multisets drawn from all the orbits simultaneously. Under the proposed rank equality, the corresponding product has central order at least 18 times the cardinality with multiplicity. Its precise order is given by half that cardinality minus the mean of the blended sum, by [equation (1)](Analysis.md) and the same Gaussian averaging argument.

The invariant uses an exact limiting real. No finite-precision decoding guarantee for an unbounded class is implied. For a given finite catalogue of different merged lists passing the zero criterion, a positive separation of their limiting values can be certified by refining approximations to the starred expressions until the resulting intervals are disjoint.
