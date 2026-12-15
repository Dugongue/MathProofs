# Computing the scalar Witsenhausen value by polynomial envelopes

**A precision bound for [ProofAtlas 359](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json).** Let $U,V$ be independent standard Gaussian variables, $X=\sigma U$ and $k,\sigma$ fixed positive rationals. In the first-state and second-estimate convention minimize, over measurable policies,

$$
J(f,g)=\mathbb E\left[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2\right].
$$

Write $J_*$ for the infimum. The controls in the Atlas formulation are $u_1=f(X)-X$ and $u_2=-g(f(X)+V)$. If the control penalty is written $k_0^2$, take $k=k_0^2$.

**Theorem.** For each integer $p\ge1$ one can compute a rational $v_p$ and descriptions of policies $f_p,g_p$ with

$$
|v_p-J_*|\le2^{-p},\qquad J(f_p,g_p)\le J_*+2^{-p}
$$

in deterministic bit time $2^{O_{k,\sigma}(p\log(p+2))}$. The value approximation and the description of a single policy pair each have polynomial bit length. On rational observations the policies can be evaluated to $b$ binary places in time polynomial in $p+b$ and the observation bit length. One can make the choices converge to a single optimal pair in mean square on the same Gaussian inputs even when there are several optima. A list version covers every optimum at an effective mean square accuracy given in Section 6. The precision bound for a single selected policy concerns cost. We do not obtain a stopping rule for distance to this selected pair.

In the notation $\varepsilon=2^{-p}$ the time bound is $(1/\varepsilon)^{O_{k,\sigma}(\log\log(4/\varepsilon))}$. The improvement over the $2^{O(p^2)}$ coefficient tables of *A series for the Witsenhausen value and a convergent selection of optimal controllers* uses two facts. First, a logarithmic derivative admits a uniform relative polynomial approximation on small panels. Second, after convolution one can integrate a polynomial action minimum using only linearly many real variables. The branch description is used in the proof of the time bound. The output policy needs just one univariate polynomial minimization.

Background includes [Wu and Verdú on transport](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf) and [Saldi, Yüksel and Linder on finite models](https://arxiv.org/abs/1511.04657). We give the analytic reductions below. We use the classical singly exponential bit bound for the existential theory of the reals from [Renegar, Part I](https://www.sciencedirect.com/science/article/pii/S0747717110800033) and [Basu, Pollack and Roy, *Algorithms in Real Algebraic Geometry*, Chapters 11 and 14](https://link.springer.com/book/10.1007/978-3-662-05355-3).

## 1. The decoder class

Choose an integer $B\ge4+2\sigma$ and let $L(y)=2|y|+B$, $D=8+2B^2$. For any decoder with $|g|\le L$ define

$$
Q_g(x,t)=k(t-x)^2+\int_{\mathbb R}(t-g(y))^2\phi(y-t)\,dy,
\qquad M(g)=\mathbb E\min_t Q_g(X,t),
$$

where $\phi$ is the standard Gaussian density. The convolution makes the risk continuous even for a measurable decoder. The choice $t=0$ costs at most $kx^2+D$, so any minimizer has $|t|\le2|x|+\sqrt{D/k}$. The minimizers at two increasing inputs are ordered. This follows by adding the two optimality inequalities, leaving only the mixed terms $-2kxt$. Consequently the smallest minimizing choice is measurable, and the open intervals between extreme minimizers at ties are disjoint. Only countably many inputs have ties.

For any pair costing at most the zero policy's $k\sigma^2$, $F=f(X)$ has $\|F\|_2\le2\sigma$. Its best estimate given $F+V=y$ is the conditional mean

$$
g(y)=A'(y)/A(y),\qquad A(z)=\mathbb E e^{-F^2/2+zF}.
$$

This is unique almost everywhere because the observation has positive density. Weighting the prior by $e^{-(F-y)^2/2}$ cannot increase the mean of $(F-y)^2$. Indeed the covariance of a variable and a decreasing function of it is nonpositive by taking two independent copies. Thus $|g(y)|\le 2|y|+2\sigma$. Jensen gives $A(0)\ge e^{-2\sigma^2}$.

Use $d_0=1$ and $d_j=(4/\lceil\sqrt j\rceil)^j$ for $j>0$. Then $A(z)=\sum_{j\ge0}d_j c_j z^j$ with $|c_j|\le1$, since maximizing $e^{-t^2/2}|t|^j/j!$ gives at most $(\sqrt e/\sqrt j)^j$ for $j>0$. These bounds justify termwise integration by absolute convergence on compact disks. Put $\beta=2^{-\lceil4\sigma^2+2\rceil}$, so $A(0)\ge2\beta$.

There is an optimum with these properties. Indeed take a minimizing sequence no worse than the zero policy, replace the decoders by posterior means, and pass to a coordinatewise convergent subsequence of their coefficients. Functions and derivatives converge locally uniformly by the displayed weights. The positive lower bound at zero and $|A'/A|\le L$ give a uniform positive lower bound on each bounded interval by integration. The decoders therefore converge locally uniformly. The common linear envelope gives uniform convergence of risks on bounded action intervals by Gaussian tail control. The minimizing action bound and dominated convergence give convergence of $M$ to the optimum. The minimizing first response and limiting decoder attain it. Conversely every optimum may be represented by its posterior decoder and a minimizing first response.

## 2. A polynomial family with room for rational rounding

Set $\eta=2^{-p}/128$. Try even integers $R\ge2$ in increasing order. For each take the least integer $T>2\sigma R+\sqrt{D/k}+1$ and stop when

$$
(3k\sigma^2+2D+54T^2+6B^2+36)2^{-R^2/4}<\eta.
$$

Write $A_X=\sigma R$, $S=T+R$, $L_*=2S+B$, $W=T+L_*+1$. Here and below use the least adequate integers for the degree and precision lower bounds. The cutoffs are $O(\sqrt{p+1})$. Only $|x|\le A_X$ and $|t|\le T$ are used. Outside the input interval choose $t=0$. The cost outside is at most $\eta$. For any such action on the central interval the contribution of $|y|>S$ to the conditional second loss is at most $\eta$. In fact $|V|>R$ is then necessary and $(t-g(t+V))^2\le27T^2+12V^2+3B^2$. We used $\Pr(|U|>R)\le 2e^{-R^2/4}$ and $\mathbb E[U^2\mathbf1_{|U|>R}]\le3e^{-R^2/4}$, from the Gaussian bound and Cauchy–Schwarz.

Let
$$
\gamma=\frac{\eta}{4W},\quad
\delta=\beta\,2^{-2SL_*},\quad
\zeta=\frac{\delta\gamma}{4(1+L_*)}.
$$
Search over polynomials $A(y)=\sum_{j=0}^m d_j c_j y^j$ with $|c_j|\le1$, $A(0)\ge\beta$, and
$$
|A'(y)|\le (L(y)-1)A(y)\qquad (|y|\le S). \tag{1}
$$
These are the admissible polynomials. Integrate the logarithmic derivative up to a putative first zero. This proves $A\ge\beta e^{-SL_*}\ge\delta$ throughout. Use the decoder $g_A=A'/A$ on this interval and zero outside.

For a reference function with $A\ge\delta$ and $|A'/A|\le L_*$, perturbations of size at most $\zeta$ in both function and derivative change the ratio by at most $2(1+L_*)\zeta/\delta\le\gamma$. Take $m\ge\max(2p+4,64(S+1)^2)$ large enough that $(m+2)2^{-m}\le\zeta/4$. This needs $m=O(p+1)$ since $\log(1/\zeta)=O(p+1)$. Beyond this cutoff $d_jS^j\le2^{-j}$, so both Taylor tails meet the tolerance. Every optimum's posterior series truncated here is admissible by the slack in (1). Conversely any admissible coefficient tuple may be rounded within its box to dyadics at a common mesh $2^{-l}$ with
$$ 2^{-l}\sum_{j=0}^m(j+1)d_j S^j\le\zeta/4. $$
One can take $l=O(p+1)$ by maximizing $j\log(4S/\sqrt j)$. A rounded polynomial has $A\ge\delta/2$ and $|A'/A|\le L$ on the interval. All estimates below apply to such rounded polynomials as well.

When two decoders satisfying the envelope differ by at most $\gamma$ on the central observation interval, their conditional losses at any allowed central action differ by at most $2\eta$. Indeed the central difference is at most $2W\gamma$ and each omitted nonnegative tail lies between zero and $\eta$. Thus their $M$ values differ by at most $3\eta$ after including the input tail.

## 3. Polynomial risk without an action grid

Partition $[-S,S]$ into rational panels of widths at most $1/(4L_*)$, using $O(p+1)$ panels. On a panel with left endpoint $z$ define
$$
G(y)=\frac{A'(y)}{A(z)}\sum_{i=0}^{q-1}\left(1-\frac{A(y)}{A(z)}\right)^i.
$$
The integrated log derivative bound implies $|1-A(y)/A(z)|\le e^{1/4}-1<1/2$. Hence $|G-g_A|\le L_*2^{-q}$. Choose $q=O(p+1)$ making this at most $\gamma$. This relative estimate avoids an exponentially fine partition near small denominators.

Choose nonnegative rational-coefficient polynomials $K$ and $H$ approximating $\phi$ on $[-S-T,S+T]$ and $\phi(x/\sigma)/\sigma$ on $[-A_X,A_X]$ respectively, to uniform error $\epsilon$ such that
$$
2S W^2\epsilon\le\eta/2,\qquad
2A_X(k(T+A_X)^2+W^2+2)\epsilon\le\eta.
$$
Dyadic $\epsilon$ with $O(p+1)$ bits suffices. Approximate the positive square root of each density by Taylor truncation in the negative quadratic exponent and square the result. On the stated intervals the absolute exponent is $O(p+1)$ and the remainder after degree $h-1$ in that exponent is at most its $h$th power divided by $h!$ before the constant multiplier. A sufficiently large linear $h$ works by $h!\ge(h/e)^h$. The two constant multipliers admit certified dyadic approximations in polynomial time by arctangent series for $\pi$ and bisection. Thus degrees are $O(p+1)$ and coefficient bit lengths polynomial.

Define
$$
P(t)=kt^2+\int_{-S}^S(t-G(y))^2 K(y-t)\,dy,\qquad
C_A(x,t)=kx^2-2kxt+P(t).
$$
All panel integrals are exact polynomial integrations. Although $G$ can have degree quadratic in $p$, the **action degree** of $P$ is at most $2+\deg K=O(p+1)$. Its coefficients are rational functions of the $m+1$ decoder variables. A common positive denominator is $\prod_z A(z)^{2q}$ up to a positive integer. The degree in these variables is polynomial in $p$.

On the central box $|Q_{g_A}-C_A|\le2\eta$, adding the noise tail, the ratio error $2W\gamma$ and the kernel error. In particular $0\le C_A\le k(T+A_X)^2+W^2+2$. Define
$$
I(A)=\int_{-A_X}^{A_X} H(x)\min_{|t|\le T} C_A(x,t)\,dx.
$$
Here $|I(A)-M(g_A)|\le4\eta$ by the conditional error, the input density approximation and the input tail. Moreover taking the smallest pointwise minimizer of $C_A$, extended by zero outside the input interval, gives actual total cost at most $I(A)+4\eta$ and conditional suboptimality at most $4\eta$ on the central interval.

## 4. Integrating an action minimum with linearly many variables

We show that the predicate “there is an admissible $A$ with $I(A)\le v$” is existential over the reals, using $O(p+1)$ variables and polynomially many polynomial tests of polynomial degree and coefficient bit length for rational $v$ of polynomial bit length. Arbitrary rational interval constraints of polynomial bit length on the coefficients are allowed.

**Admissibility.** For each of the two signs in (1) and each half-interval we require one polynomial $F$ of degree at most $m+1$ to be nonnegative on $[a,b]$. With $n=m+1$ require
$$
(1+s^2)^n F\left(\frac{a+bs^2}{1+s^2}\right)=U(s)^2+V(s)^2
$$
as a coefficient identity for unknown polynomials of degrees at most $n$. This is equivalent by continuity at $b$ and factorization of a nonnegative univariate polynomial into conjugate factors with real roots of even multiplicity. The zero polynomial is allowed. Four such tests use linearly many variables.

**Branches.** Set $x(t)=P'(t)/(2k)$. Factor $P''$ once over the reals into linear factors and quadratics of negative discriminant times a nonzero constant. Use coefficient identities with unknown real factors, choosing monic factors and enumerating their possible counts. Treat $P''\equiv0$ separately. Let $n_0$ be the known degree bound for $P$. Use at most $n_0+3$ consecutive subintervals partitioning $[-A_X,A_X]$, with variable endpoints. Each positive-length interval $[a,b]$ can use one of the following rules.

* Use $t=-T$ or $t=T$ constantly.
* Take parameters $-T\le s<r\le T$ with $x(s)=a$, $x(r)=b$. Require that no listed real root of $P''$ lies in $(s,r)$ and that $P''((s+r)/2)>0$. Use the inverse of $x(t)$ on $[s,r]$.

The second option is absent for affine $P$. Its tests use the single factor list shared by all intervals. Assign endpoints either incident rule. This makes a measurable policy. The integral contribution for the first option is a polynomial antiderivative evaluated at $a,b$. For the second it is exactly
$$
\int_s^r H(x(t))\left[kx(t)^2-2kx(t)t+P(t)\right]x'(t)\,dt .
$$
Again this is polynomial integration with a positive parameter denominator.

It suffices to require that these contributions sum to at most $v$. The integral for any such rules bounds $I(A)$ from above since $H\ge0$. In the other direction the smallest minimizing action is nondecreasing by the mixed-term argument. In the interior it satisfies $x=x(t)$, and $P''(t)\ge0$. Each root of a nonzero $P''$ can give only one such input. Each open interval on which $P''>0$ between consecutive roots or endpoints is visited on an interval of inputs by monotonicity. On that input interval the action must be the indicated inverse. Taking one-sided limits gives the endpoint equations. The two boundary actions each occupy at most one interval. This gives the asserted bound on the number of pieces, ignoring finitely many points of zero measure. In the affine case the two endpoints suffice except possibly at a single tie. Thus the existential test is exact, with no universally quantified optimality check.

**Sizes.** Clearing the common panel denominator after substitution raises it only to a polynomial power, since $\deg H$ and $\deg P$ are linear in $p+1$. Integrating in one variable divides by integers of polynomial magnitude. The formulas can be formed by products and sums of polynomially many factors of polynomial degree, using common denominators for each stage. Rational coefficients have polynomial bit lengths by the product bound on coefficient one-norms after clearing the numerical denominators. More explicitly the panel denominators use polynomially many powers of polynomial-bit constants. Subsequent composition and integration use polynomial powers of these common denominators and factorials of polynomial arguments. Dense expansion in $O(p+1)$ variables therefore takes $2^{O(p\log(p+2))}$ bit operations. A single formula can use one extra variable per interval for its integral, with the corresponding equality inside each branch alternative. One may instead enumerate the branch types separately in $3^{O(p+1)}$ cases. For each case only polynomially many tests are needed, including all interval-versus-root comparisons. The existential real decision bound for $s$ polynomial tests of degree at most $D_0$ with coefficient bitsize $\tau$ in $N$ variables is $(sD_0)^{O(N)}\tau^{O(1)}$ up to polynomial input costs. This proves the claimed time for the predicate.

## 5. Value, polynomial-size policies and a convergent selection

Let $w_p$ be the infimum of $I(A)$ over admissible coefficients. The uniform bounds and the Taylor truncation of an optimal posterior give
$$
J_*-4\eta\le w_p\le J_*+7\eta .
$$
The admissible set is compact with the uniform positive denominator bound, and $I$ is continuous there. Bisect with the preceding predicate between zero and $k\sigma^2+1$ to obtain a feasible upper endpoint $v_p$ within $\eta$ of $w_p$. Thus $|v_p-J_*|\le8\eta$.

To make the choices converge, encode each coefficient $c_j\in[-1,1]$ by the binary expansion of $(c_j+1)/2$. Order pairs $(j,r)$ of coefficient index $j\ge0$ and digit number $r\ge1$ by increasing $j+r$, then by $j$. At stage $p$ a prefix of length $p$ passes if the existential predicate with its closed coefficient intervals succeeds at $v_p+12\eta$. Every optimal posterior prefix passes in either expansion, since $m\ge p$ and truncating retains its first coefficients. Choose the lexicographically first length-$p$ string passing this test and all earlier tests on the corresponding shorter prefixes. This costs at most $p2^p$ predicate calls in addition to bisection. The zero-extended chosen strings are lexicographically nondecreasing, since restrictions accumulate. Every fixed prefix stabilizes.

For the current test with this prefix, bisect the individual coefficient intervals further, always preserving joint feasibility. When every width is at most $2^{-l}$, use the dyadic midpoints to give a polynomial $\widetilde A$. There is a single feasible witness within that mesh in all coordinates. Compute $P$ anew for $\widetilde A$. Output $g_p=g_{\widetilde A}$ and the smallest minimizer $f_p$ of its $C_{\widetilde A}$ on the action interval, extended by zero outside the input interval. The comparison with the unrounded witness $A$ gives
$$
J(f_p,g_p)\le I(\widetilde A)+4\eta
\le M(g_{\widetilde A})+8\eta
\le M(g_A)+11\eta
\le I(A)+15\eta
\le v_p+27\eta.
$$
This is within $2^{-p}$ of $J_*$. The rounded coefficients and the rational univariate polynomial $P$ have polynomial bit lengths. At a rational input the candidate actions are endpoints and real roots of a polynomial of linear degree, unless the objective is constant. Univariate root isolation, comparison of algebraic values and refinement take polynomial bit time by standard real algebraic algorithms. One can compare the costs by isolating roots of the resultant in the value variable and identifying the value at each critical point by refinement, including ties. The decoder uses rational operations only.

For convergence, extend the rounded coefficient tuples by zeros. Each coordinate converges to the real number determined by the stabilized digit string. Indeed the intervals of any fixed number of its initial digits eventually contain the coordinate, and their diameters tend to zero. The series and its derivative converge locally uniformly by the common weights. On every fixed observation interval, the logarithmic derivative bound and the positive lower bound at zero give a uniform positive denominator for sufficiently large $p$. Hence $g_p$ converges locally uniformly to a decoder $g_*$. Conditional losses converge uniformly on bounded action intervals. The pointwise $4\eta$ bound on growing input intervals yields
$$ |f_p(x)|\le2|x|+\sqrt{(D+4)/k}. $$
Every cluster point at fixed $x$ minimizes the limiting conditional loss by comparison with every fixed action, which is eventually inside the action interval. Outside the countable tie set this forces convergence. At a tie use the lower limit. The linear envelopes give mean square convergence on coupled runs of both $f_p(X)$ and $g_p(f_p(X)+V)$ by dominated convergence. The limiting pair is optimal by the cost bounds.

In particular $v_1+\sum_{p\ge1}(v_{p+1}-v_p)$ is an absolutely convergent value series with the stated term complexity. The nested prefix test selects an optimizer without requiring uniqueness.

## 6. A finite list covering all optima

A longer prefix yields a quantitative covering theorem within the same time bound. At level $p$ use $N_p=p\lceil\log_2(p+2)\rceil$ digits instead of $p$, enforcing earlier levels on their corresponding prefixes. The largest coefficient index inspected is at most $\sqrt{2N_p}+1\le2p+4$, so it is present. List one rounded policy for every passing prefix satisfying the earlier tests. There are at most $2^{N_p}$ entries, each satisfying the cost guarantee. For every optimal pair $f,g$ one entry $F,G$ satisfies

$$
\mathbb E\left[|F(X)-f(X)|^2+|G(F(X)+V)-g(f(X)+V)|^2\right]
\le C_{k,\sigma}\,2^{-c_{k,\sigma}\sqrt{p\log(p+2)}}
$$

for effective positive constants. This is a one-sided covering guarantee. It does not assign a particular exact optimum to each finite entry.

**Matching a prefix.** Write a subscript on the cutoffs to indicate precision. Choose the entry from a prefix of the actual posterior series. Take the largest $j\le p$ such that $(m_j+l_j+2)^2\le N_p$, for sufficiently large $p$. Such $j$ is at least a positive constant times $\sqrt{p\log(p+2)}$ by the linear degree and precision bounds. This prefix fixes the first $l_j$ digits of every coefficient through $m_j$. The rounded polynomial coefficients remain in the indicated closed intervals. On $[-S_j,S_j]$ the function and derivative errors are at most $\zeta_j$ by adding the two tails and the coefficient differences bounded by $2^{1-l_j}$. The cutoffs are nondecreasing in the precision. Thus $|G-g|\le\gamma_j$ there.

At $|x|\le\sigma R_j$ both first actions lie in $[-T_j,T_j]$ for large $p$, since the bound for $F$ sharpens to $2|x|+\sqrt{(D+4\eta_p)/k}$. By Section 2 applied to both actions, and the conditional approximation in Section 3,
$$
Q_g(x,F(x))\le \min_t Q_g(x,t)+8\eta_j.
$$
Take the monotone version of $f$. Put $h=\sqrt{\eta_j/k}\le1$. Comparing the preceding bound at $x$ with optimality at $x+h$ cancels the risk terms and gives $2kh(F(x)-f(x+h))\le8\eta_j$. Repeating at $x-h$ yields
$$
f(x-h)-4h\le F(x)\le f(x+h)+4h.
$$

**A weighted estimate.** One can avoid powers of the truncation radius in the stability bound. On the central interval the squared difference of the first actions is at most
$$
C(1+|x|)\left[f(x+h)-f(x-h)+4h\right]
$$
by the linear bounds and the sandwich. Here and below $C$ denotes an effectively bounded constant depending only on the fixed parameters. Multiply by $(1+x^2)^2$ times the density of $X$. Bound the resulting weight by $C W_0(x)$ with $W_0(x)=(1+x^2)^3\phi(x/\sigma)/\sigma$. Since the bracket is nonnegative, one may integrate this upper bound over the full line. Changing variables gives
$$
\begin{aligned}
\int W_0(x)[f(x+h)-f(x-h)]\,dx
&=\int f(z)[W_0(z-h)-W_0(z+h)]\,dz\\
&\le 2h\int (2|u|+2+\sqrt{D/k})|W_0'(u)|\,du.
\end{aligned}
$$
The last integral is finite and bounded by elementary Gaussian moments. This proves a central weighted squared error of at most $Ch$.

For the true decoder, differentiation gives $g'(y)=\operatorname{Var}(f(X)\mid f(X)+V=y)\le (|y|+2\sigma)^2$ by the posterior residual estimate. On $|U|,|V|\le R_j$, therefore,
$$
|G(F(X)+V)-g(f(X)+V)|\le
\gamma_j+C(1+X^2+V^2)|F(X)-f(X)|.
$$
Squaring and integrating uses the weighted estimate and independence of $V$. On the complement, Cauchy–Schwarz and the common linear envelopes bound both squared-error contributions by $C2^{-R_j^2/8}\le C\sqrt{\eta_j}$. The total squared error is at most $C\sqrt{\eta_j}$, which gives the stated rate. All bounds concern the actual coupled observations, including the change of input to the second controller.

If the first $l_p$ digits through coefficient $m_p$ of one optimal posterior are supplied, impose those intervals directly in the level-$p$ test at $v_p+12\eta_p$. The truncation of that posterior witnesses feasibility. Applying the same comparison to the rounded output at $j=p$ gives squared error $O_{k,\sigma}(2^{-p/2})$. The preceding finite covering list requires no such information.
