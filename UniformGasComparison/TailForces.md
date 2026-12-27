# The full energy and the cost of deletion in a finite-energy microscopic limit

Use a profile $u$ and its conditional point law $Q$ from [Expanding windows](ExpandingWindows.md). Put $\rho=u^3$, $C=C_{\rm LO}$ and $\alpha=4C/3$. We consider the case

$$
0<F=\int_{\mathbb R^3}u^4<\infty .
$$

The expected count is still infinite by [Microscopic limits](MicroscopicLimits.md). The Hartree and pair energies may separately diverge. We prove that the gain defined by integrating ball-count fluctuations is absolutely convergent and equals $CF$. We also obtain a constant objective on almost every configuration, a sum rule for deleting particles, and a finite rearrangement inequality allowing changes in particle number. These results are conditional on finite $F$. They do not prove or exclude the existence of such profiles.

## Ball counts and the gain at infinity

Write $B=B_r(z)$, $n=\xi(B)$, $m=\int_B\rho$, and $d\lambda=dz\,dr/(2\pi r^5)$. This normalization gives

$$
\int 1_B(x)1_B(y)\,d\lambda=\frac1{2|x-y|}.
$$

Indeed the overlap volume for separation $s<2r$ is $(4\pi/3)r^3-\pi r^2s+\pi s^3/12$, and it vanishes for $s\ge2r$. Define the gain

$$
H_\infty=\int (m-\operatorname{Var} n)\,d\lambda.
$$

For bounded windows with bounded counts the identity follows by expanding the variance. For the unrestricted formula first note that

$$
\int\min(m,m^2)\,d\lambda\le cF.
\tag{1}
$$

Indeed, write $\min(m,m^2)=\int_B\rho(x)\min(1,m)\,dx$. For $x\in B$, $m\le cr^3\mathcal M\rho(x)$ with the centered maximal function. Integrating in $z,r$ gives at most $c\int\rho(\mathcal M\rho)^{1/3}$, bounded as claimed by Hölder and the maximal theorem.

Fix increasing windows $A_j=2^j P$ from [Expanding windows](ExpandingWindows.md) for which the ordinary gain tends to $CF$. Write $n_j=\xi(B\cap A_j)$ and $m_j=\int_{B\cap A_j}\rho$. The windows exhaust space and local counts are bounded for each fixed bounded region by [Gradient moments](GradientMoments.md). Since

$$
m_j-\operatorname{Var}n_j=m_j^2-\mathbb E[n_j(n_j-1)]\le\min(m,m^2),
$$

Fatou applied to the nonnegative difference from this majorant gives $H_\infty\ge CF$ and absolute integrability. On the two regions $D=\{m\ge1\}$ and $D^c$ this implies respectively

$$
\int_D(m+\operatorname{Var}n)\,d\lambda<\infty,\qquad
\int_{D^c}(m^2+\mathbb E[n(n-1)])\,d\lambda<\infty.
\tag{2}
$$

## Recovering the reverse inequality by thinning

The centered counts $n_j-m_j$ are bounded in $L^2(D\times Q,d\lambda\,dQ)$. In fact their squared norms are bounded by $\int_D m$ plus the integrated negative part of the window gain integrand, uniformly bounded by (1) and convergence of the gains. They converge weakly to $n-m$ by pointwise convergence and the uniform norm bound, testing first on sets of finite measure. Choose finite convex combinations of tails, using only indices $j\ge k$, converging strongly to $n-m$ by the Hilbert space convex closure theorem.

Use the same coefficients on $1_{A_j}$ to get a retention probability $p_k(x)$. These functions have bounded support, lie in $[0,1]$ and converge pointwise to one. Keep each point independently with that probability. On $D$ the variance of the thinned count equals the squared $L^2(Q)$ norm of the convex combination of centered counts, plus $\int_B p_k(1-p_k)\rho$. The latter term tends to zero in $L^1(D)$ by (2). Thus the gain integrated on $D$ converges to its full value. On $D^c$ use the factorial moment formula and domination by the second integrand of (2). The thinned laws have bounded counts and their denominators converge to $F$. Applying the ordinary random-count comparison from [Periodic optimizers](PeriodicOptimizers.md) proves

$$
\boxed{H_\infty=CF.}
$$

The original centered counts $n_j-m_j$ in fact converge strongly on $D$. The contribution on $D^c$ converges by domination, so convergence of the total gains now gives convergence of their squared norms on $D$.

## An exact objective for each configuration

Define

$$
\mathcal L(\xi)=\int\big((n-m)^2-n\big)\,d\lambda
                    +\alpha\sum_{a\in\xi}u(a).
$$

This integral is absolutely convergent even in expected absolute value. On $D$ use (2), and on $D^c$ expand the integrand as $n(n-1)-2mn+m^2$. The expected sum is $F$. We claim

$$
\boxed{\mathcal L(\xi)=(\alpha-C)F\quad Q\text{-almost surely}.}
\tag{3}
$$

For bounded mean-zero $b(\xi)$ reweight $Q$ by $1+t b$ for small signed $t$. Write $s\,dx=\mathbb E[b\,d\xi]$, so $|s|\le\|b\|_\infty\rho$. The gain of this law obeys the universal bound with density $\rho+ts$. Indeed on $D$ strong convergence of $n_j-m_j$ persists under bounded reweighting. Subtracting the new expectations is a bounded centering operation in that space, and the new mean counts are bounded by a constant times $m$. On $D^c$ the factorial moment domination persists. Hence the bound follows directly by restricting the reweighted law to $A_j$.

Put $s_B=\int_B s$. The reweighted gain is exactly

$$
H_\infty-t\,\mathbb E\left[b\int((n-m)^2-n)\,d\lambda\right]
+t^2\int s_B^2\,d\lambda.
$$

The final integral is finite by Cauchy–Schwarz against $n-m$ on $D$ and $|s_B|\le\|b\|_\infty m$ elsewhere. Differentiate the bound at zero using relative boundedness of $s$. This yields $\mathbb E[b\mathcal L]=0$, proving (3) by taking expectations. The second derivative gives the further restriction

$$
\int s_B^2\,d\lambda\le\frac{2C}{9}\int\frac{s^2}{u^2}.
$$

## Absolute potentials and arbitrary finite changes

Finite $F$ implies $u(y)\to0$ uniformly as $|y|\to\infty$. Indeed the uniform interior estimates of [Gradient moments](GradientMoments.md) give global boundedness and a global Lipschitz constant by Hölder on balls of fixed radius. A nonvanishing sequence would give disjoint balls carrying a fixed amount of fourth-power mass.

Write $W(z)=1/|z|$, $v=W*\rho$ and $V_\xi(y)=\sum_{a\in\xi}W(y-a)$. The potential $v$ is bounded and tends to zero at infinity. The local kernel on the unit ball is integrable and the distant kernel belongs to $L^4$, so the assertion follows from uniform decay locally and approximation of $\rho$ in $L^{4/3}$ for the distant term. Since $\mathbb EV_\xi(0)=v(0)<\infty$, the positive point sums converge locally uniformly after removing the finitely many nearby poles. Consequently the anchored potential of [Limiting fields](LimitingFields.md) is $V_\xi-v$ minus its value at zero.

Choose a deterministic sequence $y_j$ tending to infinity with $\sum_j v(y_j)<\infty$. Then $V_\xi(y_j)\to0$ almost surely. Thus $S=V_\xi-v+\alpha u$ has infimum zero off the points, by nonnegativity of the point potential and decay at infinity for the upper bound, and the following argument for the lower bound. Along points $a\in\xi$ going to infinity the regular values of $S$ are bounded below by $-v(a)$, tending to zero. There are infinitely many such points by [Exterior determination](ExteriorRigidity.md). The one-point comparison there and in [Limiting fields](LimitingFields.md) bounds every regular value above by the infimum. This proves both $S\ge0$ and

$$
d(a):=v(a)-\alpha u(a)-\sum_{b\in\xi\setminus\{a\}}W(a-b)\ge0 .
$$

For a finite set $A\subset\xi$ let $V_A^*(y)=\sum_{b\in\xi\setminus A}W(y-b)-v(y)+\alpha u(y)$. Then every finite set $Y$ disjoint from $\xi\setminus A$ satisfies

$$
\sum_{\{a,b\}\subset A}W(a-b)+\sum_{a\in A} V_A^*(a)
\le
\sum_{\{y,z\}\subset Y}W(y-z)+\sum_{y\in Y} V_A^*(y).
$$

For $|Y|<|A|$, add points from the sequence $y_j$ with mutual distances tending to infinity, then pass to the limit in the equal-count comparison. For $|Y|>|A|$, enlarge $A$ by old points escaping to infinity with mutual distances tending to infinity. Their regular point potentials are bounded by $v(a)$, hence tend to zero, and their interactions with the fixed points vanish. This proves the inequality for either count change.

## Sum of the deletion costs

Finally,

$$
\boxed{\mathbb E\sum_{a\in\xi}d(a)=(2C-\alpha)F=\frac{2C}{3}F.}
$$

Indeed for the particles in $A_j$ the expected sum of $v(a)-\sum_{b\ne a}W(a-b)$ equals

$$
2\int \big[m_j-\operatorname{Cov}(n_j,n)\big]\,d\lambda .
$$

This follows by expanding $m_jm-\mathbb E[n_j(n-1)]$ and using the overlap identity. Both Coulomb terms are finite for fixed $j$ by boundedness of $v$ and nonnegativity of $d$. On $D$ the strong convergence already proved gives the limit by Cauchy–Schwarz, and on $D^c$ use (2). The result is $2H_\infty$. Subtract $\alpha\int_{A_j}u^4$ and use monotone convergence for the deletion costs. In particular the costs are summable on almost every infinite configuration.
