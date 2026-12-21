# Higher information moments at the square-root scale

Let $p,q$ be fixed finite probability lists whose positive entries differ as multisets. Suppose their first unequal information moment has order $d\ge3$, with signed difference $\Delta$. Write $h$ for the common entropy and $V$ for the common information variance. Then $V>0$, since constant information would make both laws uniform of the same size.

For a probability measure $\nu$ on $[0,\beta]$ let $g_\nu$ denote its convolution density with the centered Gaussian of variance $V$. Put

$$
 A_d(\beta,V)=\min_{\nu\in\mathcal P([0,\beta])}
 \int_{\mathbb R}\frac{(g_\nu^{(d)})^2}{g_\nu}\,dx .
$$

**Theorem.** If $\log N/\sqrt n\to\beta\in(0,\infty)$ then for [the optimal overlap of the powers](Powers.md),

$$
 \boxed{\lim_{n\to\infty} n^{d-2}(1-B_{n,N})
 =\frac{\Delta^2}{8(d!)^2}A_d(\beta,V).}
$$

The integral minimum is strictly positive and finite. At $\beta=0$ the right side is still a lower bound for the lower limit, and there exists a sequence with $\log N=o(\sqrt n)$ attaining equality. This last assertion does not cover every such sequence. All information logarithms are natural.

The order of the loss is visible even though the two limiting information laws are identical. A tail estimate below uses clipped square roots, enabling the proof to work for discrete information values without a nonlattice assumption.

## The limit in the dual test

Put $R=\sqrt n$ and $\eta=n/R^d$. Take a subsequential weak limit $\nu$ of the auxiliary probability measures assigning mass $z_j$ at $-\log z_j/R$. They are tight with limits supported on $[0,\beta]$, since the mass above $\beta+\delta$ is at most $N e^{-(\beta+\delta)R}$.

Use the centered tests and telescoping substitutions from [the proof for powers](Powers.md), with $R$ in place of $L$. Every independent mixed sum $S_{n,k}$ of $n-1$ centered information variables of the two kinds, divided by $R$, converges in distribution to the centered Gaussian of variance $V$, uniformly in the choice of $k$. Indeed for each fixed Fourier argument $t$ both one-term characteristic functions at $t/R$ equal $1-Vt^2/(2n)+O_t(n^{-3/2})$. Multiplying and applying the continuity theorem gives convergence along every sequence of choices. The same applies with one more summand.

Thus for each compactly supported smooth $\phi$ the divided test difference after division by $\eta$ tends to

$$
 \frac{\Delta}{d!}\int\phi^{(d)}g_\nu\,dx ,
$$

and the quadratic factor in the Cauchy–Schwarz bound tends, as an upper bound, to $4\int\phi^2 g_\nu\,dx$. Indeed the Taylor error divided by $\eta$ is $O(1/R)$ as before, and both scaled product log laws now tend to $g_\nu\,dx$. This gives the required lower bound by integration by parts and approximation of the score $g_\nu^{(d)}/g_\nu$ by compactly supported tests in the weighted square norm.

To justify these operations, each Gaussian derivative is the Gaussian times a polynomial. Cauchy–Schwarz under the mixture bounds the integrand by the mixture of the individual squared scores times their densities. For shifts in a fixed compact set this has an integrable envelope of polynomial times Gaussian tail type. The integral is therefore continuous under weak convergence on $[0,\beta]$ by dominated convergence. Its minimum is attained and cannot be zero, since no polynomial on the line is a probability density. For $\beta>0$ it suffices for the upper bound to consider sufficiently differentiable densities $f$ supported strictly inside $(0,\beta)$ with finite $\int (f^{(d)})^2/f$, positive on the interior of their supporting interval. We may use densities on a closed subinterval $[a,b]\subset(0,\beta)$ smooth there with polynomial vanishing at both ends of integer order $m>2d+2$, extended by zero. They are weakly dense by moving any measure into a smaller interval, mollifying and mixing in a small proportion of a normalized polynomial density on $[a,b]$, as in [the single-pair proof](InformationMoments.md). Only $d+1$ continuous derivatives of the zero extension are needed below.

## Central ranks of continuous lists

Use the continuous auxiliary list with entries $e^{-s}$ in quantity $e^s f(s/R)\,ds/R$. Its length is at most $e^{bR}$ and its maximum entry is at most $e^{-aR}$. Let $F_p$ be the log mass density of its product with $p^{\otimes n}$, and $C_p$ the cumulative rank, and similarly for $q$. Thus with $S_p$ the sum of the $n$ centered information variables,

$$
 RF_p(nh+Rx)=\mathbb E f(x-S_p/R),\qquad
 C_p(s)=\int_{-\infty}^s e^u F_p(u)\,du .
$$

Uniformly on compact $x$ intervals, with $g=f*\mathcal N(0,V)$,

$$
 RF_p(nh+Rx),\ RF_q(nh+Rx)\to g(x),\qquad
 \frac{R}{\eta}(F_p-F_q)(nh+Rx)
 \to \frac{(-1)^d\Delta}{d!}g^{(d)}(x).
$$

The first limits use weak convergence and the last uses the same one-summand Taylor expansion as above, now applied to $f(x-\cdot)$. Uniformity follows from bounded derivatives and finite nets of arguments on compacts. The scaled difference is bounded on the whole line by the Taylor estimate.

Write $s=nh+Rx$. Since

$$
 e^{-s}(C_p-C_q)(s)=\int_0^\infty e^{-v}(F_p-F_q)(s-v)\,dv,
$$

the same scaled difference limit holds for this expression by exponential tail domination. At a matched rank $C_q(s+\delta)=C_p(s)$ one therefore has

$$
 \frac{\delta}{\eta}\to
 \frac{(-1)^d\Delta}{d!}\frac{g^{(d)}(x)}{g(x)}
$$

uniformly on $[-M,M]$ for any fixed $M$. Indeed the equation is $\int_0^\delta e^v F_q(s+v)\,dv=e^{-s}(C_p-C_q)(s)$, and $RF_q(s+v)\to g(x)$ uniformly for $|v|\le1$, with a positive minimum in the limit. This first yields existence and $|\delta|=O_M(\eta)$, then the formula since $\eta\to0$.

The central contribution to half the squared distance between the sorted square roots is $\tfrac12\int F_p(s)(1-e^{-\delta/2})^2\,ds$ over these $s$. Divided by $\eta^2$, it tends to

$$
 \frac{\Delta^2}{8(d!)^2}\int_{-M}^M\frac{(g^{(d)})^2}{g}\,dx .
$$

## Controlling both rank tails at the smaller loss scale

A bound by the discarded probability alone would lose the factor $\eta^2$. Instead consider either of two increasing contractions of a square-root entry $u$,

$$
 P_-(u)=(u-e^{-(nh-MR+1)/2})_+,\qquad
 P_+(u)=\min(u,e^{-(nh+MR-1)/2}).
$$

On the initial ranks before the central interval both square roots exceed the threshold of $P_-$ by the endpoint matching just proved. Thus their difference is unchanged by $P_-$. On the final ranks after the central interval both are below the threshold of $P_+$, including padded zeros, so their difference is unchanged by $P_+$. It suffices to bound the two full distances after these respective contractions.

Substitute the factors one at a time, using the triangle inequality on the sorted, contracted square roots. For each step we upper bound the squared distance by matching identically the other $n-1$ factors and within each copy matching the sorted products of the auxiliary and the one changing factor. This is an upper bound since applying an increasing function preserves order and sorted matching minimizes squared distance, by the superlevel-set argument in the moment law.

Condition on a particular copy of weight $w$ from the common $n-1$ factors. Its contribution for either contraction is at most $C w R^{-2d}$ by the continuous single-pair estimate of [the moment law](InformationMoments.md), after rescaling the interval to length $(b-a)R$ and translating by $aR$. Indeed translation dilates ranks and inversely rescales entries without changing squared distance. The contraction itself cannot increase the cost of this fixed matching.

Moreover the contribution is exponentially small relative to $w$ when

$$
 |-\log w-(n-1)h|\le MR/2
$$

for $M>2b+4$ and sufficiently large $n$. Every positive entry of either product in that copy has log price between $-\log w+aR$ and $-\log w+bR+C_0$, where $C_0$ bounds the one-factor information. For $P_-$ everything is then sent to zero. For $P_+$ all positive entries are sent to the same value. In the latter case we must also control any unmatched ranks if the support sizes differ.


The total length of the two lists in this copy is at most $C e^{bR}$, so even including all unmatched ranks the squared cost there is bounded by

$$
 C e^{bR}e^{-nh-MR+1}\le C' w e^{-(M/2-b)R}.
$$

For the remaining copies, their weights sum to at most $4V/M^2$ by Chebyshev's inequality on the common centered sum. Thus the squared cost of each step is at most $C R^{-2d}/M^2+C'e^{-R}$ with constants independent of large $M$. The squared distance after $n$ steps is at most $n^2$ times this bound. Dividing by $\eta^2$ and taking the upper limit gives $O(M^{-2})$. This controls both tails, so sending $M$ to infinity proves the continuous upper estimate.

Finally the list fits the length budget even after rounding to whole entries. The upper step approximation and normalization in [the moment law](InformationMoments.md) cost $O(e^{-aR/2})$ in square-root norm, unchanged before sorting by tensoring with either probability list. This is $o(\eta)$, yielding the discrete result by the triangle inequality. Approximation of the minimizing measure as above proves the theorem for positive $\beta$.

For $\beta\downarrow0$, all admissible measures tend weakly to the point mass at zero, so continuity gives $A_d(\beta,V)\to A_d(0,V)$. Apply the positive-scale result successively at $\beta=1/j$, taking $N=\lfloor e^{\sqrt n/j}\rfloor$ for all $n$ between successive increasing cutoffs chosen to give scaled errors below $1/j$ at that stage. This proves attainment along a sequence of sub-square-root log lengths. $\square$
