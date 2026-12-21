# Shared catalysts and simultaneous information moment bounds

Consider the [sorted product overlap](InformationMoments.md)

$$
 B_z(p,q)=\sum_i\sqrt{(p\otimes z)_i^\downarrow(q\otimes z)_i^\downarrow}.
$$

A single probability list $z$ with at most $N$ positive entries must work for multiple pairs. Each pair has its own optimal sorting. For a fixed pair of distinct probability multisets let $d$ be the first unequal moment of the information $-\log p_i$ sampled with weights $p_i$, and $\Delta$ the signed moment difference at order $d$. Omit zero probabilities. Write

$$
 E_N(p,q;z)=\frac{8(d!)^2}{\Delta^2}(\log N)^{2d}(1-B_z(p,q)).
$$

For a probability $\nu$ on $[0,1]$ let $I_d(\nu)$ be the least extended nonnegative constant such that

$$
 \left|\int\phi^{(d)}\,d\nu\right|^2
 \le I_d(\nu)\int\phi^2\,d\nu
 \qquad(\phi\in C_c^\infty(\mathbb R)).
$$

Use infinity when no finite constant works. Write $J_d=\min_\nu I_d(\nu)$. This equals the smooth infimum of the moment law by its smoothing argument, and attainment follows from weak compactness and lower semicontinuity.

**Theorem.** For any family of fixed finite pairs, even uncountable, prescribe finite upper limits $b_{p,q}$. There exists one sequence $z_N$ with $\limsup E_N(p,q;z_N)\le b_{p,q}$ for every pair if and only if there is one probability $\nu$ on the unit interval satisfying $I_d(\nu)\le b_{p,q}$ for every pair of order $d$.

In particular a single sequence attains the optimal leading constant for all pairs of any one order. A different single sequence attains the optimal **exponent** for all orders simultaneously. But any sequence attaining the optimal leading constant for even one unequal-entropy pair has $E_N\to\infty$ for **every** pair of any higher order.

## The simultaneous limit

For necessity take a weakly convergent subsequence of

$$
 \nu_N=\sum_{z_j>0}z_j\delta_{-\log z_j/\log N}.
$$

The mass above $1+\epsilon$ is at most $N^{-\epsilon}$. The divided-difference lower bound of the [moment law](InformationMoments.md) gives $I_d(\nu)\le\liminf E_N$ along this subsequence for each fixed pair. Weak convergence was selected before the pair was chosen.

For sufficiency let $D$ be the set of orders represented. At stage $h$ contract and mollify the given measure, then mix with a small positive multiple of the normalized density $[u(1-u)]^{2h+4}$ as in the moment law. Choose the contraction, mollification radius and mixing weight sufficiently small to give a smooth profile $f_h$ with

$$
 I_d(f_h\,du)\le I_d(\nu)+1/h\qquad(d\in D,\ d\le h).
$$

This works simultaneously since contraction by factor $a$ costs at most $a^{-2d}$, convolution costs nothing, and the finitely many energies of the added density are finite.

Use the same list from $f_h$ for every order up to $h$, with the rounding shift and reserve in the moment law taken for order $h$. Its limit $E_N\to I_d(f_h\,du)$ is uniform for pairs of order $d\le h$ with every positive probability at least $1/h$ and $|\Delta|\ge 1/h$. Indeed there are finitely many possible lengths and all information shifts are bounded by $\log h$. The Taylor remainder and central rank displacement bound there use only this bound, the fixed profile and the order. On any fixed closed subinterval of $(0,1)$ the Taylor limit and the division by the shifted density are uniform by uniform continuity of derivatives and positivity. The bound by a constant times $\min(u,1-u)^{2h+4-2d}$ gives uniform integrability at the ends. The discarded end masses and the rounding error have the same uniform estimates, and the normalizing divisor is bounded away from zero.

Choose strictly increasing cutoffs $N_h$ so that for $N\ge N_h$ the stage $h$ errors are at most $1/h$ on these pairs. Use stage $h$ until the next cutoff. Each fixed pair eventually qualifies at every stage. This proves sufficiency.

For a single order take a minimizing measure. For all orders take the normalized density proportional on $(0,1)$ to $\exp(-1/(u(1-u)))$, extended by zero. Every derivative there is the density times a rational function with poles only at the ends. All dual energies are therefore finite. The individual lower bounds $J_d>0$ give the claimed exponents.

## Rigidity at order one

The unique minimizer of $I_1$ is the measure of density $f_*(u)=2\sin^2(\pi u)$ on the interval. Indeed if $I_1(\nu)=4\pi^2$, smooth it as above with parameters tending to zero to obtain positive interior densities $f_n$ converging weakly as measures to $\nu$, with $I_1(f_n\,du)\to4\pi^2$. The square roots have norm one in $L^2$, vanish at the endpoints and have derivative norms tending to $\pi$. Expand them in the orthonormal sine basis. The squared norm outside the first mode is bounded by the excess derivative energy divided by $3\pi^2$, by Parseval and integration by parts. Nonnegativity fixes the sign of the first coefficient. Thus the square roots converge in $L^2$ to $\sqrt{2}\sin(\pi u)$ and the densities converge in $L^1$ to $f_*$.

For each $d\ge2$ we have $I_d(f_*\,du)=\infty$. Take $\phi(u)=\psi(u/t)$ for a smooth compactly supported $\psi$ with $\int_0^\infty y^2\psi^{(d)}(y)\,dy\ne0$. For $d=2$ take a nonnegative bump in $(0,1)$ and for $d\ge3$ choose $\psi^{(d-3)}(0)\ne0$, by integration by parts. As $t\downarrow0$ the numerator of the dual ratio has order $t^{6-2d}$ and the denominator order $t^3$, since $f_*(u)\sim 2\pi^2u^2$ at zero. The ratio diverges.

Every weak limit of log measures from a first-order optimal sequence must therefore equal $f_*\,du$. A bounded subsequence of any higher-order normalized loss would contradict the dual bound on that same limit. This proves the assertion. $\square$

For a finite family the feasible upper bounds form a closed convex set by compactness of probabilities and convexity of each dual energy. In particular for $d\ge2$ and $\lambda>0$ the minimum of $I_1+\lambda I_d$ is finite and strictly greater than $J_1+\lambda J_d$. This minimum gives the exact optimal limiting weighted cost of using a common list for a first-order and a $d$th-order pair, by the same subsequence lower bound and simultaneous construction.
