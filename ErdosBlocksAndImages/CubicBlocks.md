# A cubic logarithm for simultaneous retention in arbitrary blocks

In [Almost all rows in every prescribed block](EveryBlock.md), all conclusions hold under the weaker hypothesis
$$
       \sigma_j\log^{3/2}(j+2)\longrightarrow0,\qquad
       \sigma_j^2=\sum_i w_{j,i}^2.
$$
In particular it suffices that $|B_j|/\log^3(j+2)\to\infty$. The proof uses dyadic square functions in both parameters. Each fixed eccentricity has a local square integral decaying geometrically away from the slope of the corresponding row.

Let $b_i=r a_i$ with $a_{i+1}\le q a_i$, $0<q<1$, $r>0$, and put $f=1_E$ for a measurable set of finite length. Write $F_i(x,u)=f(x+b_i u)$ on $\mathbb R\times[0,1]$. For finite real weights we prove
$$
 \left\|\sum_i w_i(F_i-\textstyle\int_0^1 F_i(\cdot,v)\,dv)\right\|_p
      \le C_q p^{3/2}\left(\sum_i w_i^2\right)^{1/2}|E|^{1/p},
            \qquad p\ge2.                                       \tag{1}
$$
Each subtracted term is an interval average converging to $f(x)$ at Lebesgue points as $b_i\to0$. Thus the last two sections of [the block theorem](EveryBlock.md) apply on $[0,1]$ with $p=4\log(j+2)$, using (1) in place of (5) there. Reflection treats negative scales.

## Single row, fixed eccentricity

Let $\Delta_l^x,\Delta_m^u$ be dyadic martingale differences (average at the next depth minus the present one), $l\in\mathbb Z$, $m\ge0$. For $F=f(x+b u)$, a fixed integer $e$, and $D=|e+\log_2 b|$, put
$$
 S_e^2=\sum_{m\ge0}|\Delta_{m+e}^x\Delta_m^u F|^2 .
$$
We first prove for general $f\in L^2(\mathbb R)$
$$
             \int S_e^2\le C 2^{-D/2}\|f\|_2^2.                  \tag{2}
$$
Write $f_h$ for the bands $2^h\le|\xi|<2^{h+1}$. For $F_h=f_h(x+b u)$,
$$
 \|\Delta_l^x F_h\|_2\le C2^{-|l-h|/2}\|f_h\|_2,\qquad
 \|\Delta_m^u F_h\|_2\le C2^{-|m-h-\log_2 b|/2}\|f_h\|_2 .
$$
For the second use Plancherel in $x$ and average $e^{2\pi i \xi b u}$ in $u$, using either the derivative or the reciprocal number of cycles. For the first work at fixed $u$. When $h\le l$ use the derivative norm times $2^{-l}$. When $h>l$ take the $L^2$ primitive $G$ of the translated band. Then
$$
 \sum_j |G(j2^{-l})|^2
       \le C(2^h\|G\|_2^2+2^{-h}\|G'\|_2^2)
       \le C 2^{-h}\|f_h\|_2^2,
$$
by Cauchy–Schwarz on disjoint intervals of length $2^{-h}$ beginning at the endpoints and Plancherel. Cell averages are endpoint differences times $2^l$, giving the claimed bound, also at the next depth.

By commutation and contraction take the smaller bound with $l=m+e$. The larger absolute exponent before division by two equals $D/2+|m-h+(e-\log_2 b)/2|$. Summing first in $h$, then taking the $\ell^2$ norm in $m$ by Young's inequality, proves (2).

Return to $f=1_E$. For a rectangle $I\times J$ at depths $(m_0+e,m_0)$, the integral there of the terms in $S_e^2$ at $m\ge m_0$ is at most $C 2^{-D/2}|I||J|$. Indeed normalize both intervals to $[0,1]$. The two coefficients in the argument of $f$ are now $|I|,b|J|$. Take the larger as the unit of length and its variable as the first coordinate, swapping if needed. The resulting slope is $2^{-D}$ and the rescaled input may be restricted to $[0,2]$ since only averages inside the square are involved. Apply (2) at eccentricity zero.

The individual squared differences are constant on their respective rectangles. In the integral of $S_e^{2n}$ order the $n$ indices, at cost $n!$. Sum out the last one inside each rectangle of the penultimate index by the local estimate, then repeat, ending with (2). This gives at most $n!(C2^{-D/2})^n|E|$. Interpolation yields
$$
              \|S_e\|_p\le C\sqrt p\,2^{-D/4}|E|^{1/p}.          \tag{3}
$$

## Combining slopes

We use the reverse dyadic square function bound in the spirit of [Pipher, Bounded double square functions](https://archive.numdam.org/articles/10.5802/aif.1048/). For clarity a finite scalar dyadic difference sum $M$ with square function $S$ and maximal absolute partial sum $M^*$ satisfies
$$
 |\{M^*>2t,\ S\le\delta t\}|\le
       2\exp(-(1-\delta)^2/(2\delta^2))|\{M^*>t\}| .
$$
Indeed stop on first crossing $t$. On the indicated event the overshoot is at most $\delta t$. Each subsequent difference is conditionally a symmetric sign times a known magnitude. Hence the exponential of $\lambda$ times the subsequent sum minus $\lambda^2/2$ times its accumulated squares is a nonnegative supermartingale by $\cosh z\le e^{z^2/2}$. Stop at the desired signed crossing of $(1-\delta)t$, use $\lambda=(1-\delta)/(\delta^2t)$ and sum the two signs. Integration against $pt^{p-1}$ with $\delta=1/(5\sqrt p)$ gives $\|M\|_p\le C\sqrt p\|S\|_p$ by absorption. For Euclidean vectors apply the scalar estimate to a standard Gaussian projection, integrate in the Gaussian and use Minkowski in $L^{p/2}$ on the squared differences. The scalar Gaussian moment cancels.

Apply this twice, first scalar in $x$ and then vector valued in $u$, to $G=\sum_i w_iF_i$ with the $u$ average removed. This bounds its norm by $Cp$ times the $L^p$ norm of the square function of the mixed differences. One can first sum over finite rectangles of depths and pass to the limit by convergence of the averages, using vanishing of coarse averages on the line in $L^p$ for $p>1$.

Group mixed differences by $e=l-m$. By Minkowski within each group, then in $L^{p/2}$ across groups, (3) bounds the norm of the mixed square function by
$$
 C\sqrt p\, |E|^{1/p}
 \left(\sum_e\left(\sum_i |w_i|2^{-|e+\log_2 b_i|/4}\right)^2\right)^{1/2}.
$$
The matrix has bounded row and column sums depending only on $q$ by separation of the logarithms. Cauchy–Schwarz with these entries as weights proves (1). $\square$
