# Polynomial coverings and full braid groups at a fixed integer order

For $\Re s>1$ and arbitrary complex $\kappa$, define
$$
             F_\kappa(s)=\sum_{n\ge2}(\log n)^\kappa n^{-s}
$$
using real logarithms of $\log n$. This is a single-valued holomorphic family in both variables. At positive integer $k$ it is $(-1)^k\zeta^{(k)}$. We show that the **zeros** of this single-valued family have arbitrarily complicated continuation even within arbitrarily small order disks centered at integers. The proof uses the phase control proved in *Arbitrary polynomial limits for consecutive zeta derivatives*.

## 1. Statements

**Microscopic realization.** For each $r\ge2$ there is $K_r$ such that for every fixed integer $k\ge K_r$ one can choose $\sigma>1$ with the following property. For every monic complex polynomial $P$ of degree $r$ the covering
$$
                              P(z)=w                    \tag{1}
$$
is a local limit of the zero sets of $F_\kappa(s)$ at that same order $k$. More precisely, there are $d_j>0$ tending to zero, nonzero complex $e_j$ with $|e_j|\asymp_k d_j^r$, and arbitrarily large positive $t_j$ such that, up to multiplication by nowhere vanishing analytic factors,
$$
       F_{k+e_j w}(\sigma+it_j+d_j z)
                         \longrightarrow P(z)-w          \tag{2}
$$
locally uniformly in $(w,z)$. For each fixed compact set and tolerance at a sufficiently small scale, the set of successful ordinates has positive lower density. The density may depend on the scale.

**Braid theorem.** For every $r\ge2$, every fixed integer $k\ge K_r$, and every $\epsilon>0$, there exist disks
$$
                |\kappa-k|<\epsilon_1,\qquad
                |s-\sigma-it|<\epsilon_2,\qquad
                     0<\epsilon_1,\epsilon_2<\epsilon
$$
such that throughout the order disk the spatial disk contains precisely $r$ zeros counted with multiplicity and has none on its boundary. At the central integer order these zeros are simple. There are loops in the order disk based at $k$, along which all $r$ zeros remain simple, inducing the entire braid group $B_r$ on this block. In particular every permutation occurs. Inside the order disk there are simple branch points where two zeros coalesce. The center height $t$ can be arbitrarily large.

Even without varying the order, $\zeta^{(k)}$ therefore has arbitrarily tight clusters of $r$ distinct simple zeros for every sufficiently large fixed $k$ depending on $r$. The complex loops in the theorem do not assert a crossing along the real order axis.

## 2. Prescribing the spatial jet at fixed order

Use the notation of the polynomial limits chapter,
$$
 l=\log M,\quad h=\log(1+1/M),\quad \varepsilon=h/l,\quad
 a=\frac{k}{M^2l^2},\quad \sigma=k/l .
$$
Choose a small fixed $\alpha>0$ as in the arbitrary-degree part of §3 there and $M$ the nearest integer to $2\sqrt{k/\alpha}/\log k$. Then $a\to\alpha$ and $\sigma>1$ for large $k$.

For a completely multiplicative twist $\chi$ of modulus one use the normalized function
$$
 \Psi(y,\lambda)=\sum_{j\ge2-M}
   w_{j,M}\chi(M+j)(1+\varepsilon d_j)^\lambda
                                              e^{-\varepsilon d_j y},
\quad d_j=\frac{\log(1+j/M)}h,\quad
 w_{j,M}=e^{k(\log(1+\varepsilon d_j)-\varepsilon d_j)}.
                                                        \tag{3}
$$
It is analytic near $(0,0)$, with uniform bounds over all twists for each fixed $k$. Its spatial Taylor coefficients at $\lambda=0$ are $\varepsilon^d m_d/d!$, where
$$
                  m_d=\sum_j w_{j,M}\chi(M+j)(-d_j)^d.
$$

By §§3–4 of the polynomial limits chapter the moment map onto $(m_0,\ldots,m_r)$ covers a fixed neighborhood of zero for all sufficiently large $k$. In detail, there the finite angle box controls a neighborhood by the invertible rescaled Gaussian moment map. Its radius can be chosen fixed after choosing $\alpha$. The prime valuation matrix assigns these phases continuously on the fixed block, with the uniformly small tail absorbed by the fixed-point argument. This gives the exact targets before approximation by translates.

Write $P(z)=\sum p_d z^d$ and fix a small constant $c\ne0$ independent of $k$ and $P$. For every sufficiently small $\delta>0$ depending on $P$ choose a twist $\chi_\delta$ with
$$
             m_d=c\,d!\,p_d\,(\varepsilon\delta)^{r-d},
                                      \qquad 0\le d\le r. \tag{4}
$$
Only the highest component survives as $\delta\to0$, so the choice of $K_r$ is independent of the other coefficients of $P$.

Let $\Psi_\delta$ use this twist and $C_\delta=\partial_\lambda\Psi_\delta(0,0)$. Formula (5) of the polynomial limits chapter, differentiated by Cauchy's estimate in $\lambda$, gives
$$
 C_\delta=-\sum_{d=1}^r\varepsilon^d m_d/d+O(\varepsilon^{r+1})
       =\varepsilon^r\left(-c(r-1)!+O_P(\delta)+O(\varepsilon)\right).
$$
The last error is uniform in the twist and $P$. Thus, increasing $K_r$ once and then decreasing $\delta$ for the chosen $P$, we have $|C_\delta|\asymp_r\varepsilon^r$. Put
$$
        e_\delta=-\frac{c\varepsilon^r\delta^r}{C_\delta}.
$$
For the rest of the limit argument $k$ and $M$ are fixed. Taylor expansion at $(0,0)$ gives
$$
       \frac{\Psi_\delta(\delta z,e_\delta w)}
                          {c\varepsilon^r\delta^r}
                    =P(z)-w+O_{k,P,\mathcal K}(\delta)    \tag{5}
$$
on each compact set $\mathcal K$ in the scaled variables. Indeed the spatial terms of degree at most $r$ are exact by (4), the spatial tail costs $O_k(\delta^{r+1})$ before normalization, and the remaining terms cost $O_k(|e_\delta|\delta+|e_\delta|^2)$ by local analytic bounds uniform in $\chi_\delta$. The use of exact jets permits $\delta$ arbitrarily small **after** fixing $k$.

## 3. Returning to the ordinary Dirichlet series

For each fixed small $\delta$ and bounded scaled box, truncate (3) with absolute tail as small as desired uniformly in that box, using $\sigma>1$. On the finite set of primes involved, the phases $p^{-it}$ approximate the prescribed phases of $\chi_\delta$ on a set of positive lower density in $t$. Indeed every nonconstant character has nonzero frequency by unique factorization, so integration and trigonometric polynomial approximation give Haar distribution. Use an open neighborhood small enough that the finite sum error is also as small as desired.

Replacing $\chi_\delta(n)$ by $n^{-it}$ in (3) gives exactly
$$
         \frac{M^{s-it}}{l^{k+\lambda}}F_{k+\lambda}(s),
                       \qquad s=\sigma+it+y/l .
$$
An error $o(\varepsilon^r\delta^r)$ suffices in this replacement. Taking $\delta\to0$ through a sequence, with the compact boxes increasing sufficiently slowly and the errors decreasing, proves (2) with $d_j=\delta_j/l$. For each fixed box and scale the required accuracy costs only a fixed positive density, with no uniform bound as the scales shrink.

## 4. From polynomial levels to braids

Choose $P$ monic with $r$ distinct real roots $x_1<\cdots<x_r$ and distinct critical values. Such polynomials exist. Start with any monic polynomial with simple real roots. Its $r-1$ critical points $b_i\in(x_i,x_{i+1})$ are simple by Rolle's theorem and the degree count. On adding a small real multiple of $z$, their critical values have distinct first derivatives $b_i$ with respect to the perturbation. A sufficiently small nonzero perturbation separates repetitions while preserving the simple real roots. Write $w_i=P(b_i)$, all real and nonzero.

For the polynomial family (1) the following loops give half twists along the adjacent real intervals. Travel from $w=0$ towards $w_i$ on the real segment with small detours about any earlier critical values, circle $w_i$ once in a small disk, and return by the reverse approach. Along the real approach the pair originating at $x_i,x_{i+1}$ moves inside their interval towards $b_i$. Until its own collision these two roots remain simple, and their joining segment contains no other root. At an earlier critical value all collisions are away from this segment, so sufficiently small detours preserve a continuously varying joining arc disjoint from the other roots. Near $w_i$ the local coordinate of the two sheets is a square root of $w-w_i$ since $P''(b_i)\ne0$. The other sheets are regular there. The circle gives a half twist of this pair, transported back along the joining arcs to the adjacent interval at the base. Equivalently, transport the small collision disk back by an isotopy following the distinct roots and their arc, so its half twist is conjugated to the twist about that initial arc. The adjacent half twists generate $B_r$ (C. T. McMullen, *Braid groups and Hodge theory*, p. 10).

Take a closed $w$ disk about zero containing all these loops and critical values in its interior, and a closed $z$ disk about zero large enough that $|P(z)|$ on its boundary exceeds the $w$ radius. By (2) and Rouché, all sufficiently good approximations have exactly $r$ spatial zeros inside, throughout the parameter disk. Along the finitely many loops their configurations are uniformly close to the simple polynomial configurations and stay simple. Straight interpolation of the analytic functions gives the same count and simplicity on those loops, by the positive minimum separation on the compact paths and Rouché on small disjoint circles. It provides a common change of base configuration for all braids. Thus they still generate $B_r$.

For the branch points, near $(b_i,w_i)$ the limiting function has nonzero $w$ derivative, so the perturbed zero equation is locally a graph $w=g(z)$ close to $P(z)$ with derivatives, by Rouché in $w$ and Cauchy's formula. Its derivative has one simple zero near $b_i$ by Rouché again. These are actual branch points of the approximating equation. Returning to $s,\kappa$ by (2) makes both disk radii arbitrarily small, as claimed. $\square$
