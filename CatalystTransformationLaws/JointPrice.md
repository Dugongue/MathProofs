# The sharp joint resource price depends on the product of two orders

A task specifies a finite pair of probability spectra and a homogeneous cost as in [Homogeneous costs](Homogeneous.md). Write $d$ for the first unequal information moment, $r$ for the power of contact of the cost, $A=\Delta/d!$, and $\kappa$ for the local coefficient. Different tasks may have different costs, powers, spectra and allowed penalties. Give task $i$ a positive weight $w_i$ and define its scale $s_i=d_i r_i$. For any nonempty family of tasks, even uncountable, put
$$
       b_k=\sup_{i: \ 2^k\le s_i<2^{k+1}}1/w_i,\qquad
       S=\sum_{k\ge0} b_k ,
$$
taking the empty supremum to be zero.

Use one common auxiliary sequence $z_N$ with support at most $N$. Pairings can depend on the task. Write $e_{i,N}$ for its loss. Define
$$
 P=\inf_{(z_N)}\sup_i\frac1{w_i}
 \left(\frac{\limsup_N (\log N)^{s_i}e_{i,N}}
 {\kappa_i |A_i|^{r_i}J_{d_i,r_i}}\right)^{1/s_i}.
$$

**Theorem.** There are absolute positive constants $c,C$ such that
$$
                      cS\le P\le CS .
$$
This holds both for sorted pairing and for best pairing. In particular, for all orders through $m$ and all powers from one through $R$ with unit weights, the price is
$$
                    \Theta(1+\log m+\log R).
$$
For arbitrarily many unit-weight tasks whose products $dr$ lie in a single dyadic range the price stays bounded. Thus orders and loss powers consume the same scale budget. This sharpens the separate range estimates in [Tradeoffs](Tradeoffs.md). All assertions are pointwise in each fixed task before taking the supremum. The rectangular example uses enough distinct finite probability pairs to represent each order, as supplied by [the explicit construction](Bundles.md).

## Interval estimates

We use the energies $I_{d,r},J_{d,r}$ of the homogeneous theorem. First
$$
                  dr/e\le J_{d,r}^{1/(dr)}\le C dr.                 \tag{1}
$$
For the lower bound use $e^{tx}$ on $[0,1]$ with $t=dr$. Its integral divided by its conjugate norm is at least $e^{-t/r}$ since $Y=e^{tx}\ge1$ and $Y^{r'}\le e^{t(r'-1)}Y$. At $r=1$ take a smooth cutoff on an arbitrarily small enlargement.

For the upper bound and simultaneous construction we need one elementary fact. Let $U_1,\ldots,U_n$ be independent uniform variables on $[0,1]$ with $n\ge 2r$. Their sum has first derivative score of $L^r$ norm at most an absolute constant. In detail, put $a(x)=x(1-x)$ and $D=\sum_j a(U_j)$. On the cube integrate the derivative of a smooth function of the sum against each vector field component $a(U_j)/(D+\epsilon)$ in coordinate $j$. The boundary terms vanish. The sum of the left sides is the integral of the derivative times $D/(D+\epsilon)$. The divergence is bounded in absolute value by $(n+1)/D$. By arithmetic-geometric means,
$$
 \mathbb E(n/D)^r\le
 \left(\int_0^1 [x(1-x)]^{-r/n}dx\right)^n\le \pi^{2r}.
$$
The last inequality follows by log convexity from exponents zero and $1/2$. Pass to the limit by dominated convergence. The negative divergence at zero regularization, conditioned on the sum, represents the derivative functional with the asserted norm.

Take $n_k=2^{k+3}$ independent uniforms, each on an interval starting at zero of length $\ell_k/n_k$. For any $2^k\le dr<2^{k+1}$ these can be split into $d$ groups of size at least $2r$. Transfer one derivative to each independent group sum. Their rescaled scores have product norm at most $(C n_k/\ell_k)^d$ in $L^r$. The same estimate holds if an independent remainder is added, by conditioning. This proves the upper part of (1) with $\ell_k=1$.

If $S<\infty$, choose lengths proportional to $b_k+S2^{-k-1}$ summing to one. Let $\nu$ be the law of the sum of all the above variables. The extra lengths guarantee finite energy even in unused bins. Thus
$$
 \left(I_{d,r}(\nu)/J_{d,r}\right)^{1/(dr)}
                    \le C/\ell_k\le C S w_i                     \tag{2}
$$
at every requested index.

To implement (2) by a common sequence, first use the canonical costs
$$
             c_r(a,b)=\frac{|a-b|^r}{((a+b)/2)^{r-1}}
$$
with zero for double zeros. For every integer $d$ and rational $r\ge1$ use the smooth profile approximation and discretization of [Homogeneous costs](Homogeneous.md) simultaneously, with the decreasing pairing. For clarity, exhaust the countably many indices by finite initial lists. At step $h$ choose a common contraction, smoothing and polynomial mixture within $1/h$ in upper energy error at every listed index, taking endpoint power above every required $dr+d+2$. The shift and rounding estimates are uniform at this fixed step over pairs of the indicated orders with all positive entries at least $1/h$ and $|A|\ge1/h$. Indeed the list lengths and log shifts are bounded and along a convergent subsequence the Taylor cancellation, endpoint bounds and dominated convergence apply with the limiting coefficient. Take a common rounding reserve for the finite list and increase the starting thresholds so the normalized error is at most $1/h$ above the corresponding smooth energy. This gives the required diagonal construction.

The canonical costs integrate the $r$th power of the relative difference under probability weights $(a+b)/2$. For real $r$, use the probability norm bound with a larger rational exponent in the same bin for $dr$. The score estimate $(Cn_k/\ell_k)^d$ holds unchanged there, so (1) gives (2) up to absolute constants also for real powers. For a general admissible cost the ratio to the canonical cost tends to $\kappa$ at equality. The part with relative difference bounded away from zero is $o((\log N)^{-dr})$ by the canonical estimate at any fixed larger rational exponent and boundedness of $c(a,b)/(a+b)$. This proves the upper bound for all the tasks.

## Lower bound by two transforms

Assume a sequence has finite weighted performance at most $B$. Take any limiting scaled information law $\nu$. The homogeneous lower bound and (1) imply
$$
      I_{d_i,r_i}(\nu)^{1/r_i}\le (C B w_i s_i)^{d_i}.
$$
Put $T_i=e C B w_i s_i$ with $C$ as here. Each task forces a charge at frequencies comparable to $T_i$. We show that the total available charge is absolutely bounded.

For $1\le r_i\le2$ write $\Phi(t)=\int e^{itx}d\nu(x)$. A phase-shifted cosine test gives $t^{d_i}|\Phi(t)|\le I_{d_i,r_i}^{1/r_i}$, so
$$
             \int_{T_i}^{2T_i}\frac{-\log|\Phi(t)|}{t^2}\,dt
                        \ge \frac{d_i}{2T_i}\ge \frac{c}{B w_i}.
$$
The integral over the full positive axis is at most $\pi/4$ by (3) of [Tradeoffs](Tradeoffs.md).

For $r_i>2$, write $M(t)=\int e^{tx}d\nu(x)$ and $H(t)=\log M(t)/t$. This is nondecreasing between zero and one by convexity of $\log M$. Put $u=r_i/(r_i-1)$. Testing with $e^{tx}$ for $t\ge T_i$ gives
$$
 t^{d_i}M(t)\le (T_i/e)^{d_i}M(ut)^{1/u},
 \qquad H(ut)-H(t)\ge d_i/t .
$$
Starting at $T_i$, iterate $\lfloor r_i\rfloor$ times. All arguments lie below $e^2 T_i$ since $\log u\le1/(r_i-1)$. Consequently
$$
                   H(e^2T_i)-H(T_i)\ge c/(B w_i).
$$
This second charge has total mass at most one.

Choose any finite set of occupied $s$-bins and one task per bin, treating the two transforms separately. Group the chosen tasks again by the dyadic bin of $T_i$. Within each new bin their charges $1/w_i=e C B s_i/T_i$ sum to at most a fixed multiple of the largest, since the original $s$-bins are distinct and their upper endpoints form a geometric progression. Keep a maximizing representative per new bin. Splitting these bins by their index modulo five makes all the charge intervals disjoint in each class. The preceding integral and variation bounds give $\sum_i 1/w_i\le C' B$ on the original selection. Take suprema over selections and then over finite sets of bins. This proves necessity, including for unbounded weights or an infinite task family. $\square$
