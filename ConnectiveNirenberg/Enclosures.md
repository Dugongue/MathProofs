# Decreasing upper bounds for the projective criterion

The exact finite systems in [Bands](Bands.md) need not offer a certified upper bound on their limiting value at a particular cutoff. Here is a second construction with that guarantee. It uses only the given moments. It needs no quantitative norm bound on the input.

Write $T(K)$ for the limiting squared sine in Section 5 of that note. Equivalently use the largest $t^2$ among
$$
 F(w)=t^2 K,\qquad wf=t^2,\qquad
 \|w\|_{H^3}^2+\|f\|_2^2+t^2\le1,
$$
where $F(w)=w^2+w\Delta w-|\nabla w|^2$. At $t\ne0$ divide $w,f$ by $t$ and choose a common sign. The compactness and regularity argument of Bands gives a smooth positive realizing factor. Conversely scaling any realization and its reciprocal gives a point on the unit sphere.

## Finite enclosures

For each $N\ge1$ let $U_N(K)$ be the maximum of $t^2$ over $a,b\in V_{2N}$ and $t\in\mathbb R$ with
$$
 \begin{aligned}
 \|a\|_{H^3}^2+\|b\|_2^2+t^2&\le1,\\
 \|\Pi_N(F(a)-t^2 K)\|_2&\le 16/N,\\
 \|\Pi_N(ab-t^2)\|_2&\le 4/N^2.
 \end{aligned}
$$
These compact sets always include zero. Each maximum is semialgebraic in the moment vector through degree $N$, by real quantifier elimination. One can introduce the two residual vectors as variables to use only quadratic constraints for fixed moments.

**Claim.** For every smooth $K$,
$$
 U_N(K)\ge T(K),\qquad
 U_N(K)\longrightarrow T(K),\qquad
 \min_{1\le j\le N}U_j(K)\ \downarrow\ T(K).
$$

For $\|w\|_{H^3}\le1$ the addition formula and Cauchy–Schwarz give
$$
 \|w\|_\infty\le2,\qquad
 \|\nabla w\|_\infty\le1,\qquad
 \|(I-\Pi_j)w\|_\infty\le 1/(j+1)^2 .
$$
Indeed the sum of squared gradient values over an orthonormal harmonic basis of degree $l$ is $(2l+1)l(l+1)$. Its weighted sum with weights $(1+l(l+1))^{-3}$ is at most the telescoping sum of $(2l+1)/(l(l+1))^2$ over $l\ge1$, equal to one. For the last estimate on values, bound one inverse factor by $(j+1)^{-2}$ and sum the remaining two as before from degree $j+1$.

Project an exact triple to $a=\Pi_{2N}w$, $b=\Pi_{2N}f$, leaving $t$ unchanged. Then $\|w-a\|_{H^2}\le1/(2N+1)$. Subtract the curvature expressions termwise. The square term in $L^2$ costs at most $4\|w-a\|_2$, the Laplace product at most $\|w-a\|_\infty+2\|\Delta(w-a)\|_2$, and the gradient term at most $2\|\nabla(w-a)\|_2$. These imply the first residual bound. For the second write
$$
 \Pi_N(wf-ab)=\Pi_N((w-a)f)+\Pi_N((a-\Pi_N a)(f-b)).
$$
Indeed multiplication by $\Pi_N a$ takes any test of degree at most $N$ to degree at most $2N$. Both surviving terms are bounded by the supremum tail estimates times $\|f\|_2\le1$. This proves the finite upper bound.

For the reverse limiting bound take maximizers along any subsequence approaching the upper limit. Pass to weak limits of $a,b$ in $H^3,L^2$, a strong limit of $a$ in $C^1$ and $H^2$, and a limit of $t$. Lower semicontinuity preserves the ball. Pairing against each fixed harmonic gives both exact equations in the limit. This proves the claim. The very same proof gives
$$
 \limsup_j U_{N_j}(K_j)\le T(K)
$$
whenever $N_j\to\infty$ and each fixed harmonic moment of $K_j$ converges to that of a smooth $K$. Thus $T$ is upper semicontinuous for moment convergence. Every condition $T\ge\tau>0$ defines a closed set in that topology relative to smooth inputs.

## A strict exclusion certificate

Fix any rational $0<\tau\le1$. Then $T(K)<\tau$ if and only if at some finite $N$ the three displayed constraints with $t^2\ge\tau$ have no real point. Here is an elementary way to witness the strict failure by finitely many signs.

Use a rational basis and write the four inequalities after squaring the norm bounds as $g_i(x)\ge0$. Take a closed rational cube containing the unit ellipsoid in coefficient space. For example each coordinate there has magnitude at most the square root of the corresponding diagonal entry of the inverse norm matrix. A certificate consists of a finite subdivision into equal dyadic subcubes and one constraint per subcube. Translate and rescale each subcube to $[0,1]^d$. For the selected polynomial require that its constant coefficient plus the sum of absolute values of its other coefficients be strictly negative. Each such check excludes the whole subcube, and absolute values can be removed by finitely many sign choices.

Conversely, if the constraints are infeasible then $\max_x\min_i g_i(x)<0$ on the compact cube. At the lower corner of every subcube choose a minimizing index. The nonconstant coefficients after rescaling are uniformly $O(h)$ as the side length $h$ tends to zero by the exact Taylor expansion of these fixed polynomials on a compact set. Hence sufficiently fine subdivisions give certificates.

Consequently a smooth target is unrealizable exactly when for every integer $q\ge1$ such a finite exclusion exists at threshold $1/q$. A single certificate excludes only realizations above its threshold. This quantifier is essential for interpreting the statement.
