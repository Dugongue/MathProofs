# The cost of finite action sets in Witsenhausen's problem

Fix $k,\sigma>0$. Let $X\sim N(0,\sigma^2)$ have density $p$, let $V\sim N(0,1)$ be independent, and put
$$
 T=f(X),\quad Y=T+V,\qquad
 J(f,d)=\mathbb E[k(T-X)^2+(T-d(Y))^2].
$$
Use measurable policies, with finite cost. Let $J_*$ be the unrestricted infimum. For $\gamma=1$ restrict the first **action** $f(x)-x$ to at most $M$ values. For $\gamma=0$ instead restrict the intermediate **state** $f(x)$ to at most $M$ values. In both versions restrict $d(y)$ to at most $N$ values, and write $J_{M,N}^{\gamma}$ for the resulting infimum. Either budget can be infinite.

Quantized policies and finite approximations for this problem are studied by [Saldi, Yüksel and Linder](https://arxiv.org/abs/1511.04657). We ask for the leading loss, allowing **joint reoptimization**. The familiar scalar high-resolution constant will be applied to two different measures. We give the estimates needed for this application, since the first controller changes the measure seen by the second. For related posterior compactness and a slope constraint see [Ganz, *Optimal strategies and exact costs in Witsenhausen's counterexample*, Chapters 2 and 7](https://hexagonmath.org/pdf/2612.02440v1).

## The law

Write $\mathcal O$ for all unrestricted optimal pairs $(f,g)$ modulo null sets, using the continuous posterior mean $g(y)=\mathbb E[T\mid Y=y]$. Write $p_Y$ for the density of $Y$. Define
$$
 R_g(t)=\mathbb E(t-g(t+V))^2,\quad
 Q_g(x,t)=k(t-x)^2+R_g(t),\qquad h_g(t)=k+\tfrac12R_g''(t).
$$
For a finite positive measure with density $w$ set
$$
 Z(w)=\frac1{12}\left(\int_{\mathbb R} w(t)^{1/3}\,dt\right)^3.
$$

Define $A_\gamma(f,g)$ by applying $Z$ to the density of the image of $p(x)h_g(f(x))\,dx$ under $x\mapsto f(x)-\gamma x$. Define $B(f,g)$ by applying $Z$ to the density of the image of $p_Y(y)\,dy$ under $y\mapsto g(y)$. In particular
$$
 A_0=\frac{k}{12}\left(\int(p(x)f'(x))^{1/3}\,dx\right)^3,\qquad
 B=\frac1{12}\left(\int (p_Y(y)g'(y)^2)^{1/3}\,dy\right)^3.
$$
When $\gamma=1$ different inputs can give the same first action. Their densities must be **added before taking the cube root**.

**Theorem 1.** The two constants are finite and strictly positive. Uniformly as $\min(M,N)\to\infty$, excluding the case of two infinite budgets,
$$
 J_{M,N}^{\gamma}-J_*=
 \min_{(f,g)\in\mathcal O}\left\{\frac{A_\gamma(f,g)}{M^2}
                 +\frac{B(f,g)}{N^2}\right\}
     +o(M^{-2}+N^{-2}). \tag{1}
$$
Both leading constants must come from the same optimizer. No uniqueness hypothesis is required.

**Corollary 2.** For a budget $MN\le L$ on the product of the two action-set sizes, the least excess is
$$
 \frac2L\min_{\mathcal O}\sqrt{A_\gamma B}+o(L^{-1}).
$$
At a minimizing pair use $M/N\to\sqrt{A_\gamma/B}$ with $MN/L\to1$. This budget counts choices of two actions. It does not model a noiseless message between the controllers.

## 1. Compactness and regular branches

Here are the details of optimality and convergence used in the proof. For any first policy replace the decoder by its posterior $g$. With $\phi$ the standard normal density and $\mu$ the law of $T$, this is
$$
 g(y)=\frac{\int t\phi(y-t)\,d\mu(t)}{\int\phi(y-t)\,d\mu(t)} .
$$
With bounded cost the second moment of $T$ is bounded. The posteriors have a common linear bound. Indeed at least half the mass is on some fixed $[-C,C]$, giving denominator at least $\phi(|y|+C)/2$. Outside $|t|\le 4(|y|+C+1)$ the kernel divided by this lower bound is at most $2e^{-c t^2}$ for an absolute $c>0$. This also gives polynomial bounds for every posterior moment. Weak convergence of the input laws of the channel gives local uniform convergence of the posterior and all derivatives, by boundedness and equicontinuity of the differentiated kernels on compact $y$ intervals. Differentiation gives $g'(y)=\operatorname{Var}(T\mid Y=y)$, strictly positive for a nonconstant $T$.

The functions $R_g$ are real analytic by Gaussian convolution, differentiating the shifted density in the integral in $y$. They and their first three derivatives are polynomially bounded uniformly under the common envelope, and converge with these derivatives locally uniformly. The minimizers of $Q_g(x,\cdot)$ lie in $|t|\le C'(1+|x|)$ by comparison with zero. For increasing $x$ they are ordered by the term $-2kxt$. The tie set is at most countable by disjointness of the open spans of the minimizers. Choose a monotone measurable minimizer, for example the largest.

Take any sequence approaching $J_*$. Write $f_i,d_i$ for its members and $g_i$ for the corresponding posterior. Along a subsequence the laws of $f_i(X)$ converge weakly. Write $g$ for the limiting posterior. Set
$$
 m_g(x)=\min_t Q_g(x,t),\qquad D_g=Q_g-m_g .
$$
We have the identity
$$
 J(f_i,d_i)-J_*=
 (\mathbb E m_{g_i}(X)-J_*)+
 \mathbb E D_{g_i}(X,f_i(X))+
 \mathbb E|d_i(Y_i)-g_i(Y_i)|^2 . \tag{2}
$$
All three terms are nonnegative by the unrestricted comparison and orthogonality of conditional expectation. On a further subsequence the middle integrand tends to zero almost everywhere. Coercivity and local convergence imply that $f_i(x)$ converges there at every point of uniqueness to the minimizing $f(x)$ for $g$. The limiting law is thus the law of $f(X)$, and dominated convergence for the minima gives $\mathbb E m_g(X)=J_*$. This proves existence and compactness in the stated sense. It also shows that every optimum has this best-response description. A constant $f$ is impossible, since a constant posterior would give the strictly increasing response $(kx+g)/(k+1)$.

At a minimizer,
$$
 x=t+R'_g(t)/(2k)=: \psi(t),\qquad \psi'(t)=h_g(t)/k\ge0.
$$
The function $\psi$ cannot be constant since every $x$ occurs. Its critical values form a null set by analyticity. Outside them and the tie set, the minimizing branch is analytic with positive derivative $f'=k/h_g(f)$ locally, by isolation of the global minimum, coercivity and the inverse function theorem. This persists on sufficiently small closed intervals for $g_i$, with convergence in $C^1$ of the minimizing branches, by uniform separation away from the minimum and strict positive curvature near it. The derivative of $f(x)-x$ cannot vanish identically on a regular interval. Otherwise $R'_g$ is constant there, hence everywhere, and $R_g\ge0$ forces it to vanish. This would give $f=x$ almost everywhere. Its Gaussian posterior has slope $\sigma^2/(1+\sigma^2)<1$, giving nonconstant quadratic risk, a contradiction.

Thus each of the two transformations defining the constants is a local diffeomorphism off a null set. This proves absolute continuity and the displayed expressions for $A_0,B$ by change of variables. The first map at $\gamma=0$ is injective on the regular points by the equation for $\psi$. Both image measures have positive mass and finite moments of every order by the polynomial and Gaussian bounds. This implies $0<Z<\infty$ by Hölder's inequality with polynomial weights.

## 2. A local quantization bound

Take a fixed finite collection of compact intervals in the input where the indicated response branches have nonzero derivative, disjoint except possibly at endpoints. For the encoder use $s_i(x)=t_i(x)-\gamma x$ where $t_i$ is the minimizing branch of $Q_{g_i}$ there. For the decoder use $s_i(y)=g_i(y)$. In each case the transformations converge in $C^1$ with derivatives bounded away from zero in absolute value. The weights $p(x)h_{g_i}(t_i(x))$ or $p_{Y_i}(y)$ converge uniformly and are positive. These assertions use the previous section and the Gaussian density formula for $Y_i$.

Write $w_i$ for the corresponding sum of image densities from these intervals. They converge uniformly to the limiting sum $w$ on closed subintervals avoiding the finitely many image endpoints, by the inverse function formula. Take a small $\zeta>0$. For the encoder a trial action $a$ gives
$$
 D_{g_i}(x,a+\gamma x)\ge
 (1-\zeta)h_{g_i}(t_i(x))\min\{|a-s_i(x)|^2,\tau^2\}
$$
with a fixed $\tau>0$ for all large $i$. Near the minimum this follows from Taylor's formula, and away from it from uniform isolation and coercivity, decreasing $\tau$ as needed. For the decoder squared error this bound holds directly with weight one. Thus in either case a set $C_i$ of $m_i$ actions incurs at least $1-\zeta$ times
$$
 \int w_i(t)\min\{\operatorname{dist}(t,C_i)^2,\tau^2\}\,dt.
$$

For $m_i\to\infty$ the lower limit of $m_i^2$ times this integral is at least $Z(w)$. Indeed take finitely many disjoint subintervals of lengths $l_j$ in the regions of uniform convergence, with nonnegative lower bounds $b_j$ for all late densities. Add their endpoints and a fixed mesh of spacing less than $\tau$ for free. Nearest-point distances inside each subinterval now use only its own enlarged set of $m_{ij}$ points, including endpoints.
This can only lower the truncated cost and removes the truncation. For uniform measure the integral on a cell of length $l$ is at least $l^3/12$. Thus the integral is at least
$$
 \sum_j\frac{b_j l_j^3}{12m_{ij}^2}
 \ge\frac{(\sum_j l_j b_j^{1/3})^3}{12(m_i+O(1))^2}
$$
by convexity within each interval and Hölder across intervals. Refine and exhaust to obtain the claim. This argument also bounds the loss away from zero if the budget remains bounded.

Let $\zeta$ tend to zero and exhaust the full-measure open regular sets by increasing finite unions of such compact intervals. Monotone convergence for the sums of densities gives
$$
 \liminf M_i^2\,\mathbb E D_{g_i}(X,f_i(X))\ge A_\gamma(f,g),\qquad
 \liminf N_i^2\,\mathbb E|d_i(Y_i)-g_i(Y_i)|^2\ge B(f,g)
$$
on the corresponding finite-budget subsequences. This argument uses neither monotonicity of the trial policies nor a priori convergence of their codebooks.

The same exhaustion proves lower semicontinuity of $A_\gamma,B$ on optimal pairs in the compactness argument of Section 1. Indeed on each fixed set of intervals the density integrals converge off endpoint neighborhoods, and all omitted contributions are nonnegative. Consequently every nonnegative weighted sum attains its minimum, as does the product. Both individual minima are positive.

## 3. Matching upper estimates

We detail the tail construction to avoid any required convergence rate for the posterior. For $m$ levels reserve at most $\zeta m+O(1)$ levels as a safety grid, including zero. With a fixed absolute $C$ they give every real $t$ distance at most
$$
 C(1+|t|)^2/(\zeta m).
$$
Indeed for $l=\lfloor\zeta m/2\rfloor$ use both signs of $j/(l-j)$, $0\le j<l$. Round $|t|/(1+|t|)$ downward and use the derivative bound for the inverse.

On a compact target interval use the remaining levels by partitioning it into finitely many intervals and placing equal-spaced midpoints in each. Allocate the numbers in proportion to interval length times the cube root of the average density there, with an arbitrarily small positive floor on those averages. For a fixed integrable density on the compact interval this gives limiting upper cost, scaled by $m^2$, arbitrarily close to $Z$ of the restricted density divided by $(1-\zeta)^2$. Indeed on any piece of length $l'$ with $q$ midpoint levels the squared error multiplied by $(q/l')^2$ is bounded and has average $1/12$ per cell. Integration tends to $1/12$ times the piece mass, first for continuous densities by uniform continuity, then by $L^1$ approximation. Sum over pieces, decrease the floor and refine. The piece averages converge in $L^1$ by continuous approximation, hence their cube roots converge in $L^1$ on the compact interval. Taking the nearest level in the entire codebook only helps. On compacts the same upper bound applies for varying densities converging in $L^1$ since the scaled squared distance is uniformly bounded there by the safety grid.

Fix an optimal $(f,g)$. Quantize $f(x)-\gamma x$ to its nearest level and add $\gamma x$ back to obtain $\tilde f$. Use the first image density in the compact allocation. With $d(x)=\tilde f(x)-f(x)$ Taylor's formula gives
$$
 Q_g(x,\tilde f(x))-Q_g(x,f(x))=h_g(f(x))d(x)^2+
 O((1+|x|)^C|d(x)|^3)
$$
for some finite $C$. Indeed $|d(x)|\le |f(x)-\gamma x|$ and $f$ has linear growth. The integrated remainder is $O_\zeta(M^{-3})$ by the safety grid. Outside the compact interval the scaled quadratic term is bounded by $C'\zeta^{-2}$ times the integral of $(1+|t|)^4$ against the tail of the weighted image measure. First enlarge the interval, then decrease $\zeta$, to obtain the upper coefficient $A_\gamma$. With infinite first budget use $f$ itself.

Now use the posterior $\tilde g$ of $\tilde f$ before quantizing the second action. Its use can only reduce the cost just estimated. Along these approximations $\tilde f$ has a common linear bound and tends pointwise almost everywhere to $f$ (use a diagonal sequence of choices of the fixed grid parameters). Thus $\tilde g$ and its derivative converge on compact intervals to $g,g'$, the observations have uniformly bounded moments of every order, and the posteriors have a common linear bound. The densities of the posterior outputs converge in $L^1$. In fact for all sufficiently late approximants the first states are nonconstant. On any fixed compact observation interval, positivity of $g'$ and the inverse formula give $L^1$ convergence of the restricted image densities, since endpoints converge and densities are uniformly bounded there. Omitted mass is uniformly small by tightness.

Quantize $\tilde g$ with the second image density of the **limiting** optimum to allocate the compact levels. The varying-density argument and uniform moments for the tail give upper coefficient $B$. The cost added is exactly the squared quantization error by conditional orthogonality. With infinite second budget no cost is added.

## 4. Optimizing the split

For any sequence of budgets tending to infinity pass to a subsequence on which the relative weights of $M^{-2},N^{-2}$ in their sum converge. The minimum of the normalized weighted sum converges to the minimum at the limiting weights, by testing a fixed minimizer for the upper bound and compactness with lower semicontinuity for the lower bound. Use this same fixed minimizer in Section 3. For the converse take policies approaching the restricted infimum within little-oh of the sum. They approach $J_*$ by the upper bound. Apply (2) and Section 2 along a further subsequence, dropping any term of vanishing relative weight. The lower limit of the normalized excess is at least the limiting minimum. This proves (1).

For the product budget, rounding the proposed allocations down gives the upper bound. Any near-minimizing sequence must have both budgets diverging by the bounded-budget observation in Section 2. Since the two individual minima are positive, (1) forces $M^{-2}+N^{-2}=O(L^{-1})$ on a sequence attaining the upper order.
 The arithmetic-geometric mean inequality at each optimum now gives the matching lower bound.

The theorem does not give a numerical evaluation of the constants at the classical benchmark. Its inputs are the set of unrestricted optima. In particular a finite-level restriction can select among tied optima according to the relative budgets.
