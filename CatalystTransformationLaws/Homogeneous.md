# A sharp law for homogeneous costs of approximate tensor matching

Let $p,q$ be finite probability lists with different positive multisets. Ignore zeros when taking logarithms. Put
$$
 m_j(p)=\sum_i p_i(-\log p_i)^j,\quad
 d=\min\{j:m_j(p)\ne m_j(q)\},\quad A=(m_d(p)-m_d(q))/d!.
$$
Such $d$ exists by interpolation of the two finite laws of information. For a probability list $z$ of length at most $N$, pair the entries of $p\otimes z$ with those of $q\otimes z$, padding with zeros. Minimize the sum of costs $c(a,b)$ over $z$ and pairings. Write $E_N$ for the minimum. One may instead require decreasing pairing. The theorem holds for both conventions.

Assume $c$ is continuous on the closed nonnegative quadrant, positively homogeneous of degree one, nonnegative, and zero exactly on the diagonal. Suppose for some $1\le r<\infty$,
$$
 c(1,1+h)=(\kappa+o(1))|h|^r,\qquad \kappa>0 .
$$
For $r=1$ require also $c(a,b)\ge\kappa|a-b|$. This holds for convex costs with that contact. Linear terms proportional to $a-b$ may be removed since they sum to zero.

For a probability $\nu$ on $[0,1]$ set
$$
 I_{d,r}(\nu)^{1/r}
  =\sup_{\phi:\ \|\phi\|_{r'}\le1}\left|\int\phi^{(d)}\,d\nu\right|,
 \qquad J_{d,r}=\min_\nu I_{d,r}(\nu).
$$
Use smooth compactly supported real tests on the line, with $L^{r'}(\nu)$ norm for $1/r+1/r'=1$ when $r>1$. **For $r=1$ use the global supremum norm on the line**, so the energy is the total variation norm of the distributional derivative.

**Theorem.**
$$
 \boxed{\lim_{N\to\infty}(\log N)^{dr} E_N
      =\kappa |A|^r J_{d,r},\qquad 0<J_{d,r}<\infty.}
$$
For any sequence whose auxiliary information laws scaled by $\log N$ tend to $\nu$, the liminf of the scaled cost is at least $\kappa |A|^r I_{d,r}(\nu)$. For each target probability on the unit interval with finite energy one can attain equality with decreasing pairings.

For $|a^{1/r}-b^{1/r}|^r$ we have $\kappa=r^{-r}$. For overlap loss use $c=(\sqrt a-\sqrt b)^2/2$, so $r=2,\ \kappa=1/8$. The argument extends [the sorted overlap proof](../UniversalEngineTransfers/InformationMoments.md). For the physical interpretation compare [van Dam and Hayden](https://arxiv.org/abs/quant-ph/0201041) and [George and Chitambar](https://arxiv.org/abs/2301.04735). [Bianchi](https://hexagonmath.org/pdf/2612.03051v1) treats majorization allowing a change of catalyst with an exact target marginal. Here both products use the same list.

## Lower bound for any pairing

Write $L=\log N$. The laws $\nu_N=\sum z_i\delta_{-\log z_i/L}$ have mass at most $N^{-\eta}$ above $1+\eta$, so subsequential limits exist and lie on $[0,1]$. Work on a convergent subsequence with bounded scaled total cost. For $g(w)=w\phi(-\log w/L)$ with $g(0)=0$, Taylor expansion before matching gives
$$
 \sum_i(g(a_i)-g(b_i))=L^{-d} A\int\phi^{(d)}d\nu_N+O(L^{-d-1}).
$$
Tensoring adds a bounded independent information variable and the lower powers cancel. The divided differences $u_i$ of $g$ are bounded by $\|\phi\|_\infty+\|\phi'\|_\infty/L$. This proves the lower bound for $r=1$ by the global minorant.

Suppose $r>1$. Fix $\eta>0$ small. On pairs with $a_i=0$ or $|b_i-a_i|>\eta a_i$, excluding double zeros, compactness on $a+b=1$ bounds their total mass by $O_\eta(L^{-dr})$. They contribute $o(L^{-d})$ to the test. On the rest $c(a_i,b_i)\ge(\kappa-o_\eta(1))a_i|b_i/a_i-1|^r$, where the small term tends to zero with $\eta$. Also $u_i=\phi(-\log a_i/L)+O_\eta(1/L)$. Weighted Hölder bounds the absolute remaining test by
$$
 \left(\frac{\sum c(a_i,b_i)}{\kappa-o_\eta(1)}\right)^{1/r}
 \left(\sum_{\rm remaining}a_i|u_i|^{r'}\right)^{1/r'} .
$$
The second factor has limsup at most $\|\phi\|_{L^{r'}(\nu)}$ by the bounded information shift. Multiply by $L^d$, pass to a subsequence realizing the liminf and send $\eta$ to zero. This proves the dual inequality.

## Recovery

The energy is lower semicontinuous by its test inequalities and bounded below using a test equal to $x^d$ on the interval. Smooth probability densities $f$ positive inside and proportional near the endpoints to $[x(1-x)]^m$ with integer $m>dr+d+2$ have finite energy
$$
 I_{d,r}(f\,dx)=\int_0^1 |f^{(d)}|^r f^{1-r}.
$$
This follows from integration by parts and duality on compact interior intervals followed by exhaustion. Such densities approximate any finite-energy law weakly and in energy. Contract into $[2\delta,1-2\delta]$ at cost factor $(1-4\delta)^{-dr}$, convolve with a smooth probability supported on $[-\delta,\delta]$, then mix in a vanishing amount of the normalized polynomial above. Convolution does not increase energy by testing against translates. Mixtures cost at most the average energy by Hölder, or the triangle inequality at $r=1$. Compactness gives existence of a minimum.

Use the continuous lists and equal-rank shift estimate (3) of [the overlap argument](../UniversalEngineTransfers/InformationMoments.md), with length parameter $T$, density $f_T(s)=T^{-1}f(s/T)$ extended by zero, price $e^{-s}$ in quantity $e^s f_T(s)\,ds$, and product mass density $F_p(s)=\sum p_i f_T(s+\log p_i)$. With $h=\min(s,T-s)$ sufficiently large the corresponding price on the second list is $e^{-s-\delta(s)}$ where
$$
 |\delta|\le C h^{-d},\qquad T^d\delta(Tu)\to(-1)^d A f^{(d)}(u)/f(u).
$$
The omitted ranks carry mass $O(T^{-m-1})$ in both products. These estimates use only Taylor cancellation of the first $d-1$ powers, independent of the loss. The central integral is $\int F_p(s)c(1,e^{-\delta})\,ds$. After multiplication by $T^{dr}$ and substitution $s=Tu$, its integrand is bounded by $C\min(u,1-u)^{m-dr}$. Dominated convergence gives the claimed energy. The remaining cost is negligible since $c(a,b)\le C(a+b)$.

For discretization take $S=(dr+d+4)\log T$ and $T=L-(dr+d+6)\log L$. Replace $e^{-s}$ by $e^{-s-S}$ and multiply quantities by $e^S$. The cost is unchanged. Upper unit steps of the decreasing list, normalized to total mass one, use at most $\lceil e^{T+S}\rceil\le N$ entries with $L^1$ error at most $2e^{-S}$ by telescoping drops. The sorted products have the same error bound separately because sorting contracts $L^1$ by the layer-cake formula. The scaled auxiliary laws converge to $f\,du$ since the shift is $o(L)$ and smooth log-coordinate tests weighted by price have uniformly bounded derivatives as above.

To handle arbitrary continuity, discard all ranks where the sum of the two absolute price errors exceeds $T^{-d-1}$ times the sum of the old prices. Their total old and new mass is $O(T^{d+1}e^{-S})=o(T^{-dr})$. On remaining central ranks each price changes by relative $O(T^{-d-1})$, since the old ratio is bounded above and below. Hence the same majorant and pointwise scaled ratio limit apply there. Bounding by the full integral of the supremum over these allowed perturbations gives the desired limsup even if the discarded sets move. Outside the central region use the mass bound. A diagonal sequence through the smooth approximations proves recovery for every finite-energy profile.

## Total variation has a unique optimal limiting profile

For $c=|a-b|/2$ one has
$$
 J_{d,1}=2^{2d-1}d!,\qquad E_N\sim 2^{2d-2}|m_d(p)-m_d(q)|(\log N)^{-d}.
$$
Indeed test against the shifted Chebyshev polynomial $T_d(2x-1)$, of leading coefficient $2^{2d-1}$ and norm one on the interval. For finite energy the distributional derivative is a signed measure supported there, so this test is valid by restriction. Equality forces that measure to live at the $d+1$ extrema $x_j=(1-\cos(j\pi/d))/2$, with alternating signs.

Take $\nu$ to be the law of $\sum_j U_j x_j$ for $U$ uniform on the simplex $\sum U_j=1$, $U_j\ge0$. Then
$$
 \int\phi^{(d)}d\nu=d!\sum_{j=0}^d\frac{\phi(x_j)}{\prod_{k\ne j}(x_j-x_k)}.
$$
This is the classical [divided-difference identity](https://pages.cs.wisc.edu/~deboor/toast/pagep101.pdf). Indeed on the simplex with unnormalized coordinate volume, integrate in the last free weight $U_d$, decreasing $U_0$ by the same amount. The two faces give the difference of the order $d-1$ formulas divided by $x_d-x_0$, starting with evaluation in dimension zero. Normalization multiplies by $d!$. The weights alternate in sign, so the polynomial test attains the norm. Uniqueness follows because testing on powers of degree zero through $d$ determines all the atom weights by Vandermonde inversion. Two compactly supported measures with identical $d$th derivative coincide, for instance by Fourier transformation. Thus every asymptotically optimal sequence converges to this profile in the scaled information coordinate.

In particular a total-variation optimal sequence cannot attain even bounded normalized overlap loss at the same moment order. Its limiting $d$th derivative is nonzero and atomic, while the simplex projection is atomless. Finite $I_{d,2}$ would require that derivative to have a square-integrable density relative to the projection, by Hilbert space duality. The lower bound therefore forces $(\log N)^{2d}$ times the overlap loss to tend to infinity.
