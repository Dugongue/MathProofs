# Average derivative budgets and the price of a jump

Use the scalar Gaussian problem, $p,Q_g,D_g,\mathcal O$, and the decoder constant $B(f,g)$ of [Finite action sets](FiniteActions.md). Fix $1<s<\infty$ and let $q=s/(s-1)$. Let $J_s(L,N)$ be the infimum for locally absolutely continuous intermediate states satisfying
$$
               \int_{\mathbb R}|f'(x)|^s p(x)\,dx\le L^s
$$
and decoders with at most $N$ values, where $N=\infty$ is allowed. The same leading formula holds with the derivative budget on the actual first action $f(x)-x$.

For an unrestricted optimum take the monotone right-continuous version and write
$$
 I_s(f,g)=\sum_{x: \ f(x-)<f(x+)}
 p(x)\int_{f(x-)}^{f(x+)} D_g(x,t)^{1/q}\,dt .
$$

**Theorem.** As $L,N\to\infty$,
$$
 J_s(L,N)-J_*=
 \min_{(f,g)\in\mathcal O}
   \left\{L^{-q} I_s(f,g)^q+N^{-2}B(f,g)\right\}
   +o(L^{-q}+N^{-2}). \tag{1}
$$

For instance a root mean square slope budget gives the power two, with a constant obtained by integrating the **square root** of the conditional excess through each jump before summing and squaring. For an unrestricted decoder the leading constant is strictly positive exactly when every unrestricted optimum has a jump. This includes $(\sigma,k)=(5,1/25)$ by the recurrent jump theorem in [Ganz, Chapter 6](https://hexagonmath.org/pdf/2612.02440v1). His Chapter 7 gives the corresponding jump integral for a uniform slope cap. Here a controller may distribute an average budget nonuniformly across different jumps and across the states inside one jump. We prove (1) without an assumption on the number, spacing or size of the jumps.

## A lower bound by crossing

Take any near-optimal sequence converging along a subsequence as in Section 1 of [the finite-action proof](FiniteActions.md), with first policies $f_i$, budgets $L_i$ and continuous unrestricted posteriors $g_i$. By Hölder,
$$
 L_i\big(\mathbb E D_{g_i}(X,f_i(X))\big)^{1/q}
 \ge\int p(x)D_{g_i}(x,f_i(x))^{1/q}|f_i'(x)|\,dx .
$$
Choose disjoint compact neighborhoods about finitely many jumps of the limiting optimum $f$, with endpoints where $f_i\to f$. On each such interval $J$ the integral is at least the integral between the two endpoint values of $f_i$, in increasing order, of
$$
            \min_{x\in J}p(x)D_{g_i}(x,t)^{1/q}\,dt .
$$
Indeed compose with a primitive in $t$ and use absolute continuity. Local uniform convergence permits passage to the limit there. Shrink the intervals to the jumps and take the supremum over finite sets. This proves the lower coefficient $I_s^q$ for the middle term of (2) in the finite-action proof. Its last term has the same lower coefficient $B$ as before.

## An inverse parametrization

For an optimum let $X_0(t)$ be the inverse graph of the strictly increasing best response, filling each vertical jump at $x$ by the full segment between its two limiting values. The response is strictly increasing because every attained optimum satisfies $x=\psi(t)=t+R_g'(t)/(2k)$. It tends to the two infinities at the corresponding ends by continuity of $\psi$. Thus $X_0$ is a well-defined continuous nondecreasing surjection. On the open jump intervals $E$ it is constant on each component. Off $E$ it equals $\psi$, including the endpoints by continuity. Consequently it is locally Lipschitz. Move each of two points in a gap towards the other until an endpoint is reached, unless in the same gap. Use the Lipschitz bound for $\psi$ between the remaining points.

Almost everywhere off $E$ its derivative is $\psi'>0$, by equality there, the density theorem and isolated zeros of the analytic derivative. On $E$ its derivative is zero. Put $D_0(t)=D_g(X_0(t),t)$, which vanishes off $E$. We have
$$
 I_s=\int_{\mathbb R}p(X_0(t))D_0(t)^{1/q}\,dt .
$$
This is finite because $|t|\le C(1+|X_0(t)|)$ by the first-policy bound, including on segments. The Gaussian density dominates all the polynomial factors. A nonempty gap gives a strictly positive contribution by analyticity and coercivity at its fixed $x$.

Under the subsequential convergence of optimal pairs in the finite-action proof, the inverse graphs converge pointwise. Indeed bracket $X_0(t)$ by two continuity points of $f$ where the first policies converge. Their limiting first values strictly bracket $t$, so the same holds eventually. Local convergence of conditional risks and Fatou's lemma give lower semicontinuity of $I_s$. Thus the minima in (1) exist, including the case of a single active constraint.

## Realizing the optimal allocation

For fixed $\eta>0$ set
$$
 w(t)=(D_0(t)+\eta)^{-1/s},\qquad
 X_\varepsilon(t)=X_0(t)+\varepsilon\int_0^t w(v)\,dv .
$$
The new inverse is locally bi-Lipschitz onto the line. Its inverse $f_\varepsilon$ obeys a common linear envelope for small $\varepsilon$, since the perturbation is at most $\varepsilon\eta^{-1/s}|t|$. It tends to $f$ off the jumps. Change variables in the derivative budget to obtain
$$
 \varepsilon^{s-1}\mathbb E|f_\varepsilon'(X)|^s
 =\int p(X_\varepsilon(t))
   (X'_0(t)/\varepsilon+w(t))^{1-s}\,dt
 \longrightarrow P_\eta=\int_E p(X_0(t))w(t)^{1-s}\,dt .
$$
Dominated convergence follows from the polynomial bound on $w^{1-s}$ in $|X_0|,|t|$ and the common Gaussian tail in $|X_0|$.

Keeping $g$ fixed, the excess over optimum divided by $\varepsilon$ is
$$
 \int p(X_\varepsilon(t))D_g(X_\varepsilon(t),t)
          (X'_0(t)/\varepsilon+w(t))\,dt .
$$
The term with $w$ tends to $C_\eta=\int_E p(X_0)D_0 w\,dt$. The other term tends to zero. Indeed it only uses points off $E$. There $D_0=0$, and except at endpoints the minimizing state is unique, so $\partial_x D_g(X_0(t),t)=0$. This derivative follows directly by sandwiching the change of the minimum between the changes at the old and new minimizers, which converge to the unique one. Thus $D_g(X_\varepsilon,t)/\varepsilon\to0$ there. For domination, $m_g$ has Lipschitz constant $O(1+R)$ on $[-R,R]$ by the same comparison and the minimizer envelope. The difference quotient is bounded by a polynomial in $1+|X_0|+|t|$ for fixed $\eta$, and so is $X'_0$ by the bounds on $R_g''$. Again the Gaussian factor suffices.

Given $\zeta>0$, put $\varepsilon=(P_\eta+\zeta)^{1/(s-1)} L^{-q}$. The derivative constraint holds for all sufficiently large $L$. The scaled cost has upper limit at most $C_\eta(P_\eta+\zeta)^{1/(s-1)}$. As $\eta,\zeta$ decrease to zero, both $C_\eta$ and $P_\eta$ tend to $I_s$ by dominated convergence. Thus the coefficient is $I_s^q$, including the case of zero jump cost.

Finally reoptimize the decoder and quantize its posterior as in the finite-action proof. The common linear envelope and almost everywhere convergence there are exactly what is needed. This adds at most the stated second coefficient.
 Taking subsequences of the relative weights as in Section 4 of that proof yields (1). The two derivative norms for $f$ and $f-\mathrm{id}$ differ by at most one by Minkowski's inequality, so budgets $L-1$ and $L+1$ give the same leading result for the actual control.
