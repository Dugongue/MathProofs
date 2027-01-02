# Nonexistence of a measurable Steinhaus set for the planar square lattice

**Theorem (informal proof).** There is no measurable set in the plane tiling almost everywhere with every rotation of the square lattice. In particular a pointwise measurable Steinhaus set cannot exist.

This gives a negative answer to [ProofAtlas problem 498, January 1, 2027](https://www.proofatlas.ai/open-problems/#problem-pointwise-measurable-steinhaus-planar-square-lattice). Indeed, having exactly one point in every translated, rotated lattice implies the almost-everywhere tiling identity for each rotation. Replacing a measurable set by a Borel representative only changes that identity on a null set of translations for each fixed rotation, because each lattice is countable.

The lattice here has full rank. For comparison, [Kolountzakis and Pfander](https://arxiv.org/abs/2608.24128) treat $\mathbb Z^k\times\{0\}^{d-k}$ with $k<d$, and [Kolountzakis and Papadimitrakis](https://arxiv.org/abs/math/0009207) treat the full lattice in dimensions above two.

**Correction to the moment step.** The earlier version invoked first-moment divergence. The linked preprint gives a different exponent. The [two-stage argument for grid tilings](../OrbitsAndIncidence/Analysis.md) uses the estimates in Sections 1–3 here and proves the needed stronger tail bound directly. Section 4 below records the first-moment case separately. The appendix supplies proofs of the classical bounds used in (2), (4), (7) and (8).

Write $r(n)=\#\{z\in\mathbb Z^2:|z|^2=n\}$. Put

$$
 B=\sum_{n\ge1}\frac{r(n)}{\pi}\delta(|x|^2-n),\qquad B_t(x)=B(x-t).
$$

Here $\delta(|x|^2-n)$ integrates a test function against half the angular measure on the circle of radius $\sqrt n$. Thus $B$ is the rotational average of the lattice comb with the origin removed. We use $\lesssim$ for bounds up to fixed constants, and $R^{o(1)}$ for bounds $O_\epsilon(R^\epsilon)$ for every fixed $\epsilon>0$. Constants may depend on fixed compact windows. A dyadic annulus of radius $R$ means $R\le |x|<2R$, with the innermost piece $|x|<2$ assigned radius 1.

Suppose $f=1_S$ tiles as in the theorem. Integration over a fundamental square gives $|S|=1$. We take a Borel representative and use Tonelli to obtain

$$
 f+B*f=1\quad\text{a.e.}
$$

By [Kolountzakis and Wolff, Theorem 2 on page 2 and the remark on page 3](https://eigen-space.org/ps/kw.pdf), the moment of order $7/4>46/27$ diverges. On the other hand (2) below and the avoidance theorem in [Sections 1–2 of the grid argument](../OrbitsAndIncidence/Analysis.md), with $P=B$ and $d=1$, give finite moments of all orders below two. This is the contradiction. The proof of that avoidance theorem uses estimates (3), (4), (10) and the interval bound below, independently of any divergent moment assumption.

Fix a nonnegative smooth compactly supported function $\phi$ with $\int\phi f>0$. If $f_T$ is the restriction of $f$ to the annulus of radius $T$, then $B*f_T\le B*f$ vanishes almost everywhere on $S$. Thus

$$
 \int\phi(B*f_T)=\int\phi(B*f_T)(B*f).                    \tag{1}
$$

For every smooth compactly supported $\psi$,

$$
 \int\psi B_t\longrightarrow\int\psi \qquad (|t|\to\infty).            \tag{2}
$$

Indeed the circular average of $\psi$ about $t$ at radius $s$ has size and first derivative $O(1/|t|)$ for $|s-|t||=O(1)$, and vanishes elsewhere. Partial summation and the classical Gauss circle estimate with error $O(s^{2/3})$ suffice.

## 1. Regularizing a pair

Let $\chi$ be smooth, compactly supported and equal to 1 on a fixed neighborhood of $\operatorname{supp}\phi$. Fix a nonnegative even smooth mollifier $\omega$ supported in the unit disk with integral 1, and write $\omega_L(x)=L^2\omega(Lx)$. For annuli of radii $R\ge \rho$, choose a fixed small $\eta>0$ and put

$$
 L=\begin{cases}R^{1-\eta}\rho,&\rho\ge R^{1/5},\\
 R^{1+\eta}\rho,&\rho<R^{1/5}.
 \end{cases}
$$

There exist such an $\eta<1/100$ and $c>0$ for which, for $h_j\in L^2$ supported on the corresponding annuli,

$$
 \left|\int\phi(B*h_R)\big(B*h_\rho-\omega_L*B*h_\rho\big)\right|
 \lesssim R^{-c}\sqrt{\rho/R}\,\|h_R\|_2\|h_\rho\|_2.        \tag{3}
$$

Use the Fourier transform with phase $-2\pi i x\cdot\xi$. Write $Q_\lambda$ for Fourier restriction to a dyadic band $\lambda\le|\xi|<2\lambda$, including frequencies below 1 in the first band. For a fixed smooth compact cutoff $\psi$, the norm of $h_A\mapsto Q_\lambda(\psi (B*h_A))$ is bounded by

$$
 \begin{array}{ll}
 C_\epsilon A^\epsilon(1+A/\lambda)^{1/2}+C_N A(1+\lambda)^{-N}& (1\le\lambda\le A^{100}),\\
 C A/\sqrt\lambda &(\lambda\ge A),\\
 C A^{1-\kappa}/\sqrt\lambda &(A^{1.05}\le\lambda\le A^{60})
 \end{array}                                                       \tag{4}
$$

for some $\kappa>0$. Constants for bounded $A$ can be enlarged, using the Fourier decay $O((1+|\xi|)^{-1/2})$ of each of the finitely many contributing circles.

For the first line, Poisson summation gives $\widehat B=\nu-1$, with $\nu=B+\delta_0$. At distance comparable to $\lambda\ge 4$, the mass of a disk of radius $1/A$ under $\nu$ is

$$
 \lesssim_\epsilon A^\epsilon (1+\lambda/A)/(A\lambda),
$$

by counting possible squared radii and using $r(n)\le4\tau(n)$ and the divisor bound. Unit disks have bounded mass by covering lattice points in an annulus of constant width by disjoint unit squares. Fourier reproduction with a smooth spatial cutoff followed by Cauchy–Schwarz gives

$$
 |\widehat h_A(\xi)|^2\lesssim_N
 \int A^2(1+A|\xi-u|)^{-N}|\widehat h_A(u)|^2\,du .
$$

Integration against $\nu$ on the enlarged band costs at most a constant times $A^2$ times the supremal mass of a disk of radius $1/A$ there, by a disk covering. On the testing side $\widehat{\psi Q_\lambda g}$ has $L^2(\nu)$ norm $O(\|g\|_2)$, by convolution with a Schwartz function and the unit disk bound. Off the enlarged band it has norm $O_N((1+\lambda)^{-N}\|g\|_2)$ by the same argument. There one uses $O(A\|h_A\|_2)$ for the global $L^2(\nu)$ norm, also covering bounded frequencies including the atom. The Lebesgue term follows by Plancherel.

For the last two lines of (4), divide the input annulus into unit boxes centered at $z$. On each box one may replace $B$ by $\psi_0(x+z) B(x)$, with $\psi_0$ a fixed smooth bump equal to 1 on the required disk. For $|\xi|\asymp\lambda\ge A$, its multiplier is bounded by $O(\sqrt{A/\lambda})$ for boxes within a fixed distance of the line $\mathbb R\xi$. For boxes at distance $d$ larger than this constant it is $O_N((\lambda d/A)^{-N})$. Indeed the sum of the $r(n)$ in the contributing annulus of width $O(1)$ is $O(A)$. On each circle rescale angle by $A$, giving an arc of bounded length with measure factor $O(1/A)$. Near a stationary direction the phase has second derivative comparable to $\lambda/A$, and away from it the first derivative is at least a constant times $\lambda d/A$, with higher derivatives $O(\lambda/A)$. There are $O(A)$ boxes per unit strip. Squaring and summing the multipliers over boxes gives the second bound by Cauchy–Schwarz and Plancherel on the enlarged band. Inserting the final cutoff costs a rapidly decaying leakage term, using
$\sum_z\|\psi_0(\cdot+z) B\|_{\mathrm{TV}}\|h_A1_{\mathrm{box}(z)}\|_2\lesssim A\|h_A\|_2$.

For the improvement, take $A^{1.04}\le s=|\xi|\le A^{61}$. For a relevant box, one-dimensional stationary phase in the rescaled angle gives, apart from an error $O((A/s)^{3/2})$ after summing, a linear combination with bounded coefficients of

$$
 (As)^{-1/2}\sum_{\ell\in\mathbb Z^2} e^{\pm 2\pi i s|\ell|} W(|\ell|),
$$

where $W$ is supported on $||\ell|-|z||\lesssim1$ with uniformly bounded variation and supremum. The leading amplitude includes the smooth factor $(A/|\ell|)^{1/2}$ and the bump evaluated at the stationary point. The error is uniform since the stationary phase parameter is $s/A$ and the rescaled amplitudes and phase derivatives are uniformly bounded near the stationary point. The other boxes give arbitrary power savings by integration by parts.

We record why the lattice sum is $O(A^{1-\kappa})$. For $\tau=\log_A s$, choose $0<\alpha<1/4$ and an even $l\ge4$ with

$$
 l(1-2\alpha)<1+\tau<l(1-\alpha). \tag{5}
$$

Such intervals sweep $(l/2,l)$ for each $l$, so a finite choice with fixed positive margins suffices. In each sector of angular width $A^{-2\alpha}$, Dirichlet approximation gives a primitive integer vector $q$, $0<|q|\lesssim A^\alpha$, with radial component $O(A^{-\alpha})$ throughout the sector. For small fixed $\delta>0$, the sectors using $|q|<A^{\alpha-\delta}$ contain $O(A^{1-\delta}+A^{2\alpha})$ lattice points. For each such vector the angles lie in two intervals of length $O(A^{-\alpha}/|q|)$, and thickening by unit disks costs $O(1)$ additional area per interval.

In each other sector, lines of lattice points parallel to $q$ are spaced $1/|q|$ apart. The projection perpendicular to $q$ has length
$O(1+A^{1-2\alpha} A^{-\alpha}/|q|+A^{1-4\alpha})$
by the angular error and the sagitta of the sector. Thus there are $O(A^{1-3\alpha})$ lines per sector. Intersections are unions of boundedly many intervals. Split into segments of at most $A^\alpha$ terms. Over all sectors there are $O(A^{1-\alpha})$ segments by the $O(A)$ lattice count. Segments shorter than $A^{\alpha-\delta}$ are negligible. On the others the $l$-th derivative of $s|\ell+u q|$ in $u$ has absolute value comparable to $s|q|^l A^{1-l}$, since the direction is nearly tangent and the even Taylor coefficient of $\sqrt{1+x^2}$ is nonzero. By the displayed margins, taking $\delta$ sufficiently small puts this derivative between $N^{-l+\epsilon}$ and $N^{-\epsilon}$ for segment length $N$ and a fixed $\epsilon>0$. The classical van der Corput higher derivative test gives power savings, also for all partial segments by the same length split. The radial weight has bounded variation along a line, so partial summation proves the assertion. This proves (4).

To deduce (3), localize the two factors with $\phi,\chi$ and use Plancherel. On the support of $\phi$, the second factor equals $(I-\omega_L*)(\chi(B*h_\rho))$ for all large $R$. Evenness of the mollifier makes its first moment zero. Each band costs the product of its two bounds in (4) times $O(\min(1,(\lambda/L)^2))$. The second bound $C A/\sqrt\lambda$ also holds below $A$ by the first line with $\epsilon<1/2$. For $\lambda\le R$ take the first bound at $R$, the second at $\rho$. The sum is

$$
 \lesssim R^\epsilon R^{3/2}\rho/L^2+R\rho/L^2,
$$

which saves a power relative to $\sqrt{\rho/R}$ in either case. For $R\le\lambda\le R^6$, the first bound at $R$ and second at $\rho$ sum to $O(R^\epsilon\rho/\sqrt L)$. In the case $\rho\ge R^{1/5}$, use the third bound at $\rho$ when $\lambda\ge R^{1.1}$, saving $\rho^\kappa$, and gain $(R^{1.1}/L)^{3/2}$ from the smaller bands. For $\lambda>R^6$ the second bounds suffice. Choosing $\eta\ll\kappa$ and then $\epsilon\ll\eta$ proves (3).

## 2. Arithmetic estimates

Let $\chi_4$ be the nonprincipal character modulo 4. We call odd primes split or inert according as $\chi_4(p)=1$ or $-1$. For coprime nonzero integers $a,b$, $b>0$, put $P=|ab|$. For $k\ne0$ define

$$
 F_P(k)=
 \prod_{p\mid P}(1-\chi_4(p)/p)
 \prod_{\substack{p\mid P\\p\ \mathrm{split}}}(1+\min(v_p(P),v_p(k)))
 \prod_{\substack{p\mid P,\ p\parallel k\\p\ \mathrm{inert}}}p^{-1}
 \ \sigma(k),\qquad
 \sigma(k)=\prod_{p\mid k}(1+C/p),
 \tag{6}
$$

where $C$ is a sufficiently large absolute constant.

On $bm-an=k$, as $(n,m)$ runs in steps $(b,a)$ over an interval of length $N\ge R^\xi$, with $1\le n,m\le R^{10}$, $|a|,b\le R^{10}$, we have, uniformly for each fixed $\xi>0$,

$$
 \sum r(n)r(m)\lesssim_\xi N F_P(k)+N R^{-\xi/8}.             \tag{7}
$$

The one-variable bound $\sum r(n)\lesssim_\xi N$ holds on ordinary intervals of this length with $1\le n\le R^{10}$.

Here are details of the sieve used for (7). For background on estimates for multiplicative functions at polynomial values see [Henriot](https://arxiv.org/abs/1102.1643) and the [erratum](https://doi.org/10.1017/S0305004114000280). We give the argument needed here, keeping the dependence on the slope and determinant explicit. We use the classical Selberg upper-bound sieve in its dimension at most two form. For an interval of length $X$, forbidding $\omega_p\le2$ residue classes modulo each of any primes $p\le z$, the number remaining is

$$
 \lesssim X\prod_{p\le z}(1-\omega_p/p)
$$

provided $z\le X^{c_0}$ for a sufficiently small absolute $c_0>0$. If all classes are forbidden the assertion is immediate. Otherwise this follows from the Selberg sieve with level $D=X^{1/10}$, remainder $O(D^2\log^{O(1)}D)$ for the interval, and denominator
$\sum_{d\le D,\ p\mid d\Rightarrow p\le z}\mu^2(d)\prod_{p\mid d}\omega_p/(p-\omega_p)$.
This sum retains at least half the full product by bounding the logarithmic first moment of $d$ under the product weights by $\sum_{p\le z}2\log p/p=O(\log z)$.

We will apply this to one or two primitive, nonconstant integer linear forms $L_i(u)$, positive and $\le R^{10}$ on an interval of length $X\ge R^{\xi/2}$. Primitivity means coprimality of slope and constant term. Majorize $r(n)/4$ by the multiplicative function $g$ given on prime powers by

$$
 g(p^e)=\begin{cases}e+1&p\text{ split},\\0&p\text{ inert and }e=1,\\1&\text{otherwise}.\end{cases}
$$

This follows from the sum of two squares formula. At selected inert primes we may use $g(p^e)=1$ for all $e$, independently for either form. With $g_i$ so chosen, put

$$
 E_p=\mathbb E_{u\in\mathbb Z_p}\prod_i g_i(p^{v_p(L_i(u))}),
$$

using uniform $p$-adic measure. Then

$$
 \sum_u\prod_i g_i(L_i(u))\lesssim_\xi X\prod_{p\le R}E_p.       \tag{8}
$$

For completeness, write $V=\prod_i L_i(u)$, $Z=R^\theta$, $z=Z^{1/10}$, with $\theta>0$ sufficiently small in terms of $\xi,c_0$. Except for $O(XZ^{-1/4})$ inputs no $p\le z$ contributes a power $p^{v_p(V)}> Z$. Indeed then some form is divisible by a power exceeding $Z^{1/2}$, and its least such power is at most $zZ^{1/2}$, so the claim follows by summing residue class counts. The divisor bound absorbs these exceptions. Process the prime factors of $V$ up to $z$ in increasing order, in whole powers, stopping at the first prime $p_*$ for which the accumulated product exceeds $Z$, or at $z$ if this never happens. The accumulated product $A$ is at most $Z^2$.

For each choice of the accumulated parts $d_i$ of the forms, $\prod_i d_i=A$, their exact valuations at the primes dividing $A$ specify residue classes modulo a modulus at most $A^2$. Their joint density is the product of the exact local probabilities. On each class one must exclude all remaining prime divisors of $V$ up to the stopping point, so the sieve bound applies on that progression. It gives $O(X)$ times the product of these local densities and the probabilities of zero valuation at the other sieved primes. With no crossing, the unsieved weight is bounded by a constant since $V\le R^{20}$ and all remaining primes exceed $z$. Summing the nonnegative local weights thus gives $O(X\prod_{p\le z} E_p)$.

For a crossing with $y^{1/2}<p_*\le y$, $y=z^{2^{-j}}$, the unsieved weight costs at most $\exp(C_1\log R/\log y)$. Keep the exact local constraints for $p\mid A$, and sieve the remaining primes only up to $y^{1/2}$. Multiply the weights by $(A/Z)^{s}$ where $s=K/\log y$, $K$ fixed with $K\theta>C_1+1$. For $y\ge e^{8K}$ this costs only a bounded factor in the product of local expectations, besides the saving $Z^{-s}$. Indeed $\Pr(v_p(V)\ge j)\le 2p^{-\lceil j/2\rceil}$ by primitivity, so for $0\le s\le1/8$ the terms with $v_p(V)\ge3$ have summable bounds $O(p^{-3/2})$ after tilting. The change for valuations 1 and 2 is $O_K(s\log p/p)$, summing to $O_K(1)$ up to $y$. Omitting the zero-valuation exclusions on $(\sqrt y,y]$ costs a bounded product since $\sum_{\sqrt y<p\le y}p^{-1}=O(1)$. Also $E_p\ge 1-2/p$ for odd $p$, $E_2=1$, and $E_p=1+O(1/p)$, so replacing the product to $y$ by that to $R$ costs at most $(1+\log R/\log y)^{O(1)}$. The exponential saving absorbs this and sums over $j$. If $y<e^{8K}$, a crossing forces a power of a bounded prime exceeding $Z^{c_K}$ in a form, negligible by a residue class count and the divisor bound. This proves (8).

To prove (7), first consider an inert prime $p\mid P,\ p\parallel k$. If $p\mid a$, then $p\mid m$, and $p^2\mid m$ is necessary. This is impossible if $p^2\mid a$, and otherwise forces a single residue of the progression parameter modulo $p$. The same holds with $n,b$ exchanged for $m,a$. Let $d$ be the product of these primes. If $d>R^{\xi/4}$ the trivial bound $(N/d+1)R^{o(1)}$ suffices. Otherwise restrict to the forced progression and remove the contents of the resulting linear forms. Their split contents contribute at most the second product of (6), since before restriction the contents are $\gcd(k,b),\gcd(k,a)$ and $d$ is inert. At inert content primes use the permitted modification of $g_i$ in (8).

For $p\nmid kP$, the primitive forms have nonzero slopes modulo $p$ and distinct roots, so $E_p=1+2\chi_4(p)/p+O(p^{-2})$. For $p\mid P,\ p\nmid k$ just one has a root and $E_p=1+\chi_4(p)/p+O(p^{-2})$. All other odd primes cost $1+O(1/p)$. The product of the baseline factors stays bounded by the classical Mertens theorem in arithmetic progressions, and the ratios give (6), with the $1/d$ from the progression length. This proves (7). The same argument for the single form $u$ proves the one-variable assertion.

We need some care with short averages of (6). Write $F_P=V_P\sigma$ and

$$
 \sigma(k)=\sum_{j\mid |k|}\frac{\mu^2(j) C^{\omega(j)}}{j},\qquad
 D(k)=\sum_{j\mid |k|}\frac{\mu^2(j) C^{\omega(j)}}{\sqrt j},
$$

where $\omega(j)$ counts distinct prime factors. For any fixed $A_0$, $H\ge1,\ P\le (2H)^{A_0}$, and any interval $I$ of length $O(H)$,

$$
 \frac1H\sum_{0\ne k\in I} F_P(k)
 \lesssim_{A_0} 1+H^{-1/3}\frac1H\sum_{0\ne k\in I} D(k).            \tag{9}
$$

Indeed $V_P$ is a constant prefactor times a divisor sum over divisors of $P^2$, with coefficients of absolute value at most 1 by differencing the prime-power factors. The prefactor and number of terms are $\lesssim_\epsilon P^\epsilon$. For $j\le H$ use this expansion and replace counts of multiples of each least common multiple by interval length divided by that modulus. The normalized total error is $O(H^{-1}(2H)^{o(1)})$, using $\sum_{j\le H}\mu^2(j)C^{\omega(j)}/j\lesssim (1+\log H)^C$. The main term is bounded by the product of local expectations of $V_P(k)\sigma(k)$, since the coefficients in the expansion of $\sigma$ are nonnegative and the averages of $V_P(k)1_{j\mid k}$ are nonnegative. Each local factor is $1+O_C(p^{-2})$. At a split prime dividing $P$ the mean of the second factor of (6) is $1+1/p+O(p^{-2})$, and at an inert prime dividing $P$ the mean of the third factor is $1-1/p+O(p^{-2})$. Both cancel the corresponding linear term of the prefactor. For $j>H$, use $V_P\lesssim H^{1/6}$ and the bound $H^{-1/2}D(k)$. This proves (9). In particular if $H\ge R^\delta$, $P,|k|\le R^{10}$, for any fixed $\delta>0$, the average is bounded, since $D(k)\le R^{o(1)}$.

Finally, on any interval of length $M\ge1$ with $0<|k|\le (2M)^{A_0}$ for its nonzero integers, every fixed positive integral moment of $D(k)$ has bounded average. Indeed $D(k)^p=\prod_{q\mid k}(1+C/\sqrt q)^p$ has a divisor expansion with coefficients $\le C_p^{\omega(j)}\mu^2(j)/\sqrt j$. For $j\le M$ count multiples by $O(M/j)$. For $j>M$ the divisor bound gives $M^{-1/2}(2M)^{o(1)}$ pointwise. The same holds for $\sigma$.

## 3. Geometry of the regularized kernel

For centers $X,Y$ in the annuli of radii $R\ge\rho$ define

$$
 K(X,Y)=\int \phi(x) B_X(x)(\omega_L*B_Y)(x)\,dx.
$$

We prove the following uniform integrability estimate. Fix one center $t$ in any sufficiently large dyadic annulus, and let $y$ run over the plane. In each pair take $X$ to be the center of larger dyadic radius and $Y$ the other, breaking ties consistently. Then for some fixed $p>1$

$$
 0\le K(X,Y)\lesssim 1+E_t(y),\qquad \sup_t\|E_t\|_{L^p(dy)}<\infty.       \tag{10}
$$

One can take $E_t(y)=(K(X,Y)-C)_+$ for a sufficiently large fixed $C$. Moreover $K\lesssim1$ if $\rho<R^{1/5}$.

All integrals are over a fixed disk $|x|\le B_0$, and we may enlarge this disk by fixed factors in upper bounds. Write

$$
 n(x)=|X-x|^2,\quad m(x)=|Y-x|^2,\quad w=\rho/L .
$$

The smoothed second factor is at most a constant times
$\sum_{m\ge1} r(m)w^{-1}1_{\{|m(x)-m|\le C_0w\}}$,
since the lengths of the contributing radii are comparable to $\rho$ (also for bounded radii as $m\ge1$). Hence we sum over positive integer pairs $n,m$ with weights $r(n)r(m)$, each contributing at most a constant times

$$
 J_{nm}=\frac1w\int_{|x|\le B_0}\delta(n(x)-n)\,1_{\{|m(x)-m|\le C_0w\}}\,dx.   \tag{11}
$$

We always have $n\asymp R^2$ in a range of length $O(R)$, and $m\asymp\rho^2$ in a range of length $O(\rho)$.

### Widely separated scales

Suppose $\rho<R^{1/5}$, so $w=R^{-1-\eta}$. For a fixed $m$ use polar coordinates about $Y$ on the band $m(x)=s$ with $|s-m|\le C_0w$, writing $D_0=|X-Y|\asymp R$. Let $v$ be distance to the line $XY$. Split into dyadic ranges $v\asymp\gamma$ up to $O(\rho)$, with a final range $v\le\gamma_0=\sqrt w$. On a circle about $Y$, the absolute derivative of $n(x)$ in arclength is $2D_0 v/\sqrt s$. The available arclength is $O(\min(1,\gamma))$ on boundedly many arcs. For $\gamma\ge\gamma_0$ this gives

$$
 J_{nm,\gamma}\lesssim 1/(R\gamma),\qquad
 \#\{\text{possible }n\}\ \lesssim 1+(R/\rho)\gamma\min(1,\gamma)
$$

with the possible integers in a bounded number of intervals of that total length up to constants. For $\gamma\le1$, use the tangent values $(D_0\pm\sqrt s)^2$, which vary by $O(Rw/\rho)$ over the band, to see the range assertion. For $\gamma\ge1$ radially projecting onto $s=m$ changes $n(x)$ by $O(Rw/\rho)$ and enlarges the disk by a bounded amount. Only boundedly many dyadic ranges above 1 meet the disk, since $v$ varies by $O(1)$ there. On the final range the tangent values give $O(1+Rw/\rho)=O(1)$ integers, and $J_{nm,\mathrm{final}}\lesssim 1/(R\sqrt w)$ directly from the $n$-circle, on which the portion with $v\le\gamma_0$ has length $O(\gamma_0)$.

For $\gamma\ge R^{-1/10}$ the one-variable interval bound applies to $n$, giving $O(\min(1,\gamma)/\rho)$ per range. Smaller ranges give

$$
 \lesssim R^{o(1)}\left(R^{-1/10}/\rho+1/(R\sqrt w)\right)=o(1/\rho)
$$

in total using the divisor bound. Summing with $\sum_m r(m)\lesssim\rho$ gives the required bound. This last sum counts lattice points in an annulus of bounded radial width, so the bound also holds for $\rho$ smaller than any fixed power of $R$.

### Choice of a progression for the remaining scales

Assume $\rho\ge R^{1/5}$, hence $w=R^{-1+\eta}$. Write $Y=\alpha X+\beta e$, $e$ a unit vector perpendicular to $X$, and put

$$
 G=|1-\alpha|+|\beta|,\qquad U=RG .
$$

If $G\ge R^{1/50}$, then $|\beta|\asymp G$. On each $n$-circle in the disk the range of $m(x)$ is contained in intervals of total length $O(G)$, and its derivative in arclength has size $\asymp G$. Indeed
$m(x)=|Y|^2+\alpha(n(x)-|X|^2)-2\beta e\cdot x+(1-\alpha)|x|^2$.
Thus $J_{nm}\lesssim1/U$ and two applications of the one-variable bound suffice.

Now $G<R^{1/50}$. Fix $\delta=\eta/1000$. If $U\le R^\delta$, choose $a=b=1$. Otherwise Dirichlet approximation gives coprime $a,b$ with

$$
 1\le b\le \sqrt{R/G},\qquad
 H=bG+R|b\alpha-a|\lesssim\sqrt U .
$$

This choice can still give $a=b=1$, for instance if $\alpha=1$. Always set $H=bG+R|b\alpha-a|$, using $H\asymp |X-Y|$ when $a=b=1$. Put

$$
 Q(x)=bm(x)-an(x),\qquad c_*=Q(0).
$$

The size $|bY-aX|+|b-a|$ is comparable to $H$. Indeed the two components of $bY-aX$ have sizes $|b\alpha-a||X|$ and $b|\beta|$, while the difference between $b|1-\alpha|$ and $|b-a|$ is at most $|b\alpha-a|$. Hence the integer $k=bm-an$ must satisfy

$$
 |k-c_*|\lesssim H+bw,\qquad |Q(x)-k|\le C_0bw.                \tag{12}
$$

When $a\ne b$, $H\gtrsim1$. For $U>R^\delta$ with large $H$ or $b$ it is convenient to reduce the thickness without disturbing the integer progression. In (11) the smoothed radial condition can be covered by intervals of any smaller width $w'$, with their normalized average as majorant, centered at $m+s$ for a common real parameter $|s|\le 2C_0w$. In other words

$$
 \frac1w 1_{|u-m|\le C_0w}
 \lesssim \frac1w\int_{|s|\le 2C_0w}\frac{1_{|u-m-s|\le C_0w'}}{w'}\,ds.
$$

When $U>R^\delta$ and either $H\ge R^{\delta/10}$ or $b>R^{10\delta}$, take $w'=R^{-1+\delta/2}$ and work uniformly in $s$. Then (12) reads $|k-(c_*-bs)|\lesssim H+bw'$, $|Q(x)-(k+bs)|\le C_0bw'$, with $bw'\ll H$ since $w'/G=R^{\delta/2}/U$. Elsewhere retain the original width.

### Bounds when $H\ge R^{\delta/10}$ or $b>R^{10\delta}$, $U>R^\delta$

Fix $s$ as above. If $|\beta|\ge C_2|1-\alpha|$ with $C_2$ sufficiently large depending on the disk, then $J_{nm}\lesssim1/U$ as before, also with the shifted band. For each $k$ the $n$'s are in an interval of length $O(R bG/H)$. Indeed if $H\lesssim bG$ this is automatic. Otherwise the identity

$$
 Q(x)=c_*+(b\alpha-a)(n(x)-|X|^2)-2b\beta e\cdot x+b(1-\alpha)|x|^2
$$

gives the bound since $w'\ll G$. The progression has $O(N)$ terms, $N=U/H\gtrsim\sqrt U$. For $H\ge R^{\delta/10}$, use (7) with length comparable to $N$, followed by (9) on the $O(H)$ values of $k$. A possible $k=0$ costs $R^{o(1)}/H$. If $a=0$, then $b=1,\ k=m$ and one uses the one-variable bound for $n$, then for $m$ (in this case $H\asymp\rho$). The valid $n,m$ are comparable to $R^2,\rho^2$, and if necessary a shorter interval of length below a small fixed power of $R$ is bounded trivially, absorbed by the additive error on the full length. For an upper length $N_1\ge R^\xi$, intervals of actual length $\ge R^{\xi/2}$ admit (7) with $\xi/2$, and shorter ones cost $N_1R^{-\xi/2+o(1)}$. For smaller $H$ in this case we have $b>R^{10\delta}$, so $a\ne b$ and $H\gtrsim1$. The crude divisor bound gives $K\lesssim R^{o(1)}$.

It remains to justify the same two conclusions where $|\beta|< C_2|1-\alpha|$. Then $D_0=|X-Y|\asymp U$, and distance $v$ from $x$ to the line $XY$ is bounded on the disk. For $v\asymp\gamma$ down to $\gamma_0=\sqrt{w'/G}$, with all $v\le\gamma_0$ grouped at the last scale, we have

$$
 J_{nm,\gamma}\lesssim 1/(U\gamma),\qquad
 |b h(n)-an-(k+bs)|\lesssim bG\gamma^2,                       \tag{13}
$$

where $h(n)=(\sqrt n\pm D_0)^2$ is the tangent value of $m$ on the $n$-circle, with the sign corresponding to the arc in the disk. Indeed the absolute derivative in arclength is $2D_0v/\sqrt n$, and the distance in $m$ from its extremum is $O(Gv^2)$ by the cosine formula. At the last scale use the arc length $O(\gamma_0)$ divided by $Rw'$.

Write $q(u)=bh(u)-au$ on the interval of $n$'s. The derivative of $h$ is $\alpha+O(G/R)$. At the tangent point $x_0$, within bounded distance of the disk, $Y-x_0=h'(n)(X-x_0)$, and $|h'(n)-1|=D_0/\sqrt n$. Also $|q''|\asymp bG/R^2$. If $H\gg bG$ with a sufficiently large constant, $|q'|\asymp H/R$, and (13) restricts the progression index to length $O(N\gamma^2)$ for each $k$. Otherwise $H\asymp bG$, and the lengths are bounded by

$$
 C N\min\left(\gamma,\gamma^2\sqrt{H/|k-k_*|}\right)        \tag{14}
$$

in at most two intervals for each $k$, with real $k_*$ the value of $q-bs$ where $|q'|$ is least on the interval. Indeed on either monotone branch $|q'|^2\gtrsim (H/R^2)|q-bs-k_*|$ by integration, and the square-root bound across the endpoint follows from the same inequality. In either case summing the lengths and adding endpoint roundings gives

$$
 \lesssim U\gamma^2+N\gamma+H.
$$

When divided by $U\gamma$, the last term is $O(R^{-\delta/4})$, since $H\lesssim\sqrt U$ and $U\gamma^2\ge R^{\delta/2}$. The divisor bound therefore gives $K\lesssim R^{o(1)}$ for all $H\gtrsim1$, and a bounded sum over $\gamma<R^{-\delta/100}$ when $H\ge R^{\delta/10}$.

For the remaining ranges with $H\ge R^{\delta/10}$, the upper lengths used in (13)–(14) are $\gtrsim N\gamma^2\gtrsim R^{\delta/3}$ for relevant $k$, since the variation of $q$ is $O(H)$. Apply (7) as above with a fixed power threshold, using $r(k)$ in place of $F_P(k)$ if $a=0$ and the divisor bound if $k=0$. When weights in (14) are present, group $|k-k_*|$ dyadically between $R^{\delta/30}$ and $O(H)$. On each such interval (9) gives bounded average, so the sum of the weighted lengths is $O(N\gamma^2 H)$, by the geometric sum of square roots. The $O(R^{\delta/30})$ closest terms and a possible $k=0$ contribute at most $R^{\delta/30+o(1)}N\gamma$ by the divisor bound. Division by $U\gamma$ and summation over $\gamma$ give $O(1)$. This proves the asserted bounds uniformly in $s$.

When $H<R^{\delta/10}$ but $b>R^{10\delta}$, the crude $R^{o(1)}$ bound suffices in (10). Indeed $|a-b|\lesssim R^{\delta/10}$, and $|bY-aX|\lesssim R^{\delta/10}$. For fixed $t$ the possible $y$ lie in disks of radii $O(R^{\delta/10}/b)$, and $|X|\asymp|Y|$. Their total area is
$\lesssim R^{3\delta/10}\sum_{b>R^{10\delta}}b^{-2}\lesssim R^{-9\delta}$.
Only boundedly many dyadic radii are involved for fixed $t$. Thus this error is bounded in every fixed finite $L^p(dy)$.

### Small $H$ and small denominator

We now have either $U\le R^\delta,\ a=b=1,\ H\lesssim R^\delta$, or $H<R^{\delta/10},\ b\le R^{10\delta}$. Use the original width $w$. In the latter case $a\ne0$, since $a=0$ would give $H\gtrsim |Y|\ge R^{1/5}$. For each $k$ break $n$ in its progression into blocks of $\lceil R^{\eta/4}\rceil$ consecutive terms. In each contributing block all the corresponding $n,m$ are positive and at most $R^{10}$, since the shifts are $O((b+|a|)R^{\eta/4})$ and $|a|\le b+O(H)$.

On the disk use coordinates $(u,z)=(n(x), e\cdot x)$ with Jacobian comparable to $R$. Moving $u$ at fixed $z$ over the block length in $u$, $O(bR^{\eta/4})$, changes $x$ by $O(bR^{\eta/4}/R)=o(1)$, and $Q(x)$ by $O(HbR^{\eta/4}/R)=o(bw)$. For fixed $z$, a contributing block thus has its whole continuous interval inside an enlarged disk and $|Q(x)-k|\le C_3 bw$. Using (7) on each block and integrating $z$, the contribution at $k\ne0$ is at most

$$
 C (F_P(k)+1)\,
 \frac{|\{x\text{ in enlarged disk}:|Q(x)-k|\le C_3bw\}|}{bw}
 \lesssim \frac{F_P(k)+1}{H+bw}.                         \tag{15}
$$

The last inequality follows if the linear part of $Q$ dominates on the disk by slicing perpendicular to its level lines at zero. Otherwise $|b-a|\gtrsim H$ and completing the square gives the area bound for an annulus. The trivial area bound covers $H<bw$. For $k=0$ replace the numerator on the right by $R^{o(1)}$.

When $a\ne b$, $k=0$ cannot occur here. Indeed

$$
 c_*=(a(a-b)/b)|X|^2+O((|a|R H+H^2)/b),
$$

so $|c_*|\gg H+bw$ from $a\ne0,\ |a-b|\ge1$ and the size restrictions. When $a=b=1$, let $D_0=|X-Y|\asymp H$. For fixed $t$, the condition $|c_*|\lesssim H+w$ implies, with $u=y-t$,

$$
 |2t\cdot u+|u|^2|\lesssim |u|+w,\qquad |u|\lesssim R^\delta.
$$

For $|u|\le w$, the bound $R^{o(1)}/w$ has bounded $L^p$ norm for $1<p<2$. On shells $|u|\asymp d\ge w$ the angular fraction available at each fixed radius is $O(1/R)$, because the cosine lies in an interval of that length about a point near 0. Thus $R^{o(1)}/d$ has bounded $L^p$ norm on their union for the same range of $p$.

It remains to sum (15) over $k\ne0$. We give details to obtain a uniform bound with an $L^p$ error even when the centers have unrelated sizes. First consider $H\gtrsim1$, subdivided dyadically as $H\asymp h$, $h\ge1$, with the lowest range enlarged by a fixed factor. The centers satisfy

$$
 |bY-aX|\lesssim h,\quad |a-b|\lesssim h,\quad
 |k-c_*|\lesssim h.                                         \tag{16}
$$

Here $bw=o(1)$. Fix $t,a,b,h$ and one choice of which center is variable. Put $l=b$ if $y=Y$, $l=|a|$ if $y=X$. Then $y$ is confined to a disk of radius $O(h/l)$ centered at a nonzero scalar multiple $y_0$ of $t$. Whenever this case occurs, $|y_0|\asymp |y|\ge c R^{1/5}$, and the full disk has comparable radii since $h\lesssim R^\delta$. The function $c_*(y)$ varies over an interval of length $O(h|y_0|)$, and has derivative of size $\asymp l|y_0|$ along the direction of $y_0$. All relevant $|k|$ are bounded by a fixed power of $2h|y_0|$. Consequently

$$
 \int_{\mathrm{disk}}\left(\frac1h
       \sum_{0\ne k,\ |k-c_*(y)|\le C_4h}D(k)\right)^qdy
 \lesssim_q (h/l)^2                                         \tag{17}
$$

for every fixed positive integral $q$. Indeed each $k$ is included on area $O((h/l)^2/|y_0|)$, and the moment estimate after (9) applies to the whole interval, after using the power mean inequality on the shorter sum. This estimate already accounts for all possible annuli with these fixed $t,a,b,h$.

For $b\le (2h)^4$, (9) and (15) give a constant plus $O(h^{-1/3})$ times the average in (17). The constant is used just once, since each pair has a single choice of progression. The positive part above a sufficiently large constant has bounded $L^p$ norm on the union over these choices. Indeed there are $O((2h)^5)$ choices of $a,b$ by (16), each disk has area $O(h^2)$, and the integral of the $p$-th power of that positive part is bounded by the sum of the $q$-th powers of the errors for any $q>p$, enlarging the constant by 1. Take $q>30$ to sum over dyadic $h$. For $b>(2h)^4$ and $b$ much larger than the implicit constant times $h$, $l\asymp b$, and $F_P(k)\lesssim_\epsilon b^\epsilon D(k)$. The sum of the $p$-th powers is bounded by

$$
 C_\epsilon\sum_{h\ \mathrm{dyadic}} h^3\sum_{b>(2h)^4}b^{-2+\epsilon p}<\infty
$$

for small enough $\epsilon$, by (17) and Hölder. Bounded exceptional choices of $h,b$ are covered by the same moment estimate.

Finally, arbitrarily small $H$ requires $a=b=1$. In dyadic shells $D_0\asymp d<1$ only $O(1)$ nonzero $k$'s satisfy $|k-c_*|\lesssim d+w$. A contributing shell has $d\gtrsim1/R$ since $|c_*|\lesssim Rd$. As $y$ runs through that shell $|k|\lesssim Rd+1$, and the derivative of $c_*(y)$ along $t$ has magnitude $\asymp R$. Each $k$ is included on area $O(d(d+w)/R)$. The moment bound for $\sigma$ thus bounds the integral of the $p$-th power in (15) on this shell by

$$
 C d^2(d+w)^{1-p}\lesssim d^{3-p}.
$$

This is summable. Taking for example $p=3/2$ proves (10).

## 4. The special case of infinite first moment

In this section alone assume in addition that $\int |x| f(x)\,dx=\infty$. For the unrestricted conclusion use the two-stage argument linked above.

Set $s_T=\int f_T$. For any fixed $0<\varepsilon<c$ there are arbitrarily large dyadic $T$ with $s_T>0$ and

$$
 s_A\le s_T
 \begin{cases}(T/A)^{1+\varepsilon},& A\le T,\\
 (A/T)^{1/2},& A>T .
 \end{cases}                                                \tag{18}
$$

Indeed $\sup_A A^{1+\varepsilon}s_A=\infty$ by the infinite first moment. Take successive record radii $T_0$, then maximize $A^{-1/2}s_A$ over $A\ge T_0$. A maximizing $T$ exists by summability and satisfies both inequalities, using the old record for $A<T_0$.

Apply (3) to $f_T,f_A$ for all $A$, smoothing the smaller radius with ties chosen consistently. Since $\|f_A\|_2=\sqrt{s_A}$, by (18) the sum of the absolute errors divided by $s_T$ is

$$
 \lesssim \sum_{A\le T} T^{-c}(T/A)^{\varepsilon/2}
       +\sum_{A>T} A^{-c}(T/A)^{1/4}=o(1).
$$

By Tonelli applied to the regularized terms, the normalized right side of (1) is thus, up to $o(1)$, the average over $t\in S$ in the annulus of radius $T$ of $\int_S K(X,Y)\,dy$, with the ordering of (10). For any fixed large $M$, the part with $|y|>M$ is bounded by

$$
 C\big(|S\setminus B(0,M)|+|S\setminus B(0,M)|^{1-1/p}\big)
$$

uniformly by (10). For bounded $y$, (10) gives even a constant bound by the widely separated case, so one may approximate $f1_{\{|y|\le M\}}$ in $L^1$ by smooth compactly supported functions. For a smooth compactly supported $g$, the integral $\int K(t,y)g(y)\,dy$ converges uniformly as $|t|\to\infty$ to $\int\phi (B*g)$ when $g$ is confined to a single annulus. Indeed, on the compact window $\omega_L*B*g$ converges uniformly to $B*g$, and (2) applies. Smooth approximations on each of the finitely many open annuli suffice, as their boundaries have zero area. Also $\int\phi B_y$ is bounded for $y$ in a compact set. Thus the limit for bounded $y$ is $\int\phi B*(f1_{\{|y|\le M\}})$. Letting $M\to\infty$ and using monotone convergence, the normalized right side tends to $\int\phi (1-f)$. The normalized left side tends to $\int\phi$ by (2). This contradicts $\int\phi f>0$.

## Appendix. Classical estimates used above

### The disk estimate in (2)

For clarity, smoothing the disks of radii $s\pm h$ with a nonnegative smooth unit-mass function supported in a disk of radius $h=s^{-1/3}$ gives upper and lower bounds for the disk indicator. Poisson summation gives the area term with error $O(sh)$ from the change of radius. The nonzero frequencies contribute at most

$$
 C s^{1/2}\sum_{\ell\in\mathbb Z^2\setminus\{0\}}
    |\ell|^{-3/2}(1+h|\ell|)^{-3}
 \lesssim s^{1/2} h^{-1/2}.
$$

Here the disk transform bound follows from the divergence theorem and one-dimensional stationary phase on the boundary, and the smooth function is obtained by dilation from a fixed bump. This gives the claimed $O(s^{2/3})$ error.

### The derivative test in (4)

We recall a short proof of the form of van der Corput's test used here. If a real $C^l$ phase $F$ on an interval of length $N$ satisfies

$$
 \Lambda\le |F^{(l)}|\le C\Lambda,\qquad
 N^{-l+\epsilon}\le\Lambda\le N^{-\epsilon},
 \qquad l\ge2,\quad 0<\epsilon<1/4,
$$

then the sum of $e^{2\pi iF(n)}$ on that interval is $O(N^{1-c})$ with $c>0$ depending on $l,\epsilon$. For $l=2$, $F'$ is monotone with range of length $O(N\Lambda)$. Split where $F'$ is within $\sqrt\Lambda$ of an integer and on the complementary intervals. Each of the first intervals has length $O(\Lambda^{-1/2})$. Each complementary interval contributes $O(\Lambda^{-1/2})$ as well, by summing the successive differences of the exponentials against $(e^{2\pi i(F(n+1)-F(n))}-1)^{-1}$. The increments are monotone in a single interval between integers at distance at least $\sqrt\Lambda$ from both ends, so these reciprocals have supremum and total variation $O(\Lambda^{-1/2})$, by the cotangent formula. The result follows from the bound $O(N\sqrt\Lambda+\Lambda^{-1/2})$.

For $l\ge3$, write $\Lambda=N^{-v}$ and choose

$$
 \alpha=\max(\epsilon/4,v-(l-1)+\epsilon/2),\qquad H=\lfloor N^\alpha\rfloor .
$$

Then $\alpha\le1-\epsilon/2$ and $\alpha\le v-\epsilon/2$. For $HN^{-\epsilon/8}\le h\le H$, the $(l-1)$-st derivative of $F(x+h)-F(x)$ is between $h\Lambda$ and $Ch\Lambda$ in absolute value by constant sign. Thus the induction hypothesis applies with $\epsilon/4$ on the common interval of length $N-h\sim N$. If $S$ denotes the original sum and $S_h$ the corresponding difference sum, averaging $H$ translates of the sequence extended by zero, followed by Cauchy–Schwarz and expansion, gives

$$
 |S|^2\lesssim N^2/H+(N/H)\sum_{1\le h\le H}|S_h|.
$$

Using the trivial bound for smaller $h$ now yields the power saving.

### Selberg's upper bound in (8)

Here is the elementary quadratic-form argument. Work with squarefree integers supported on primes $p\le z$ with $0<\omega_p<p$, writing $g_p=\omega_p/p$, $h_p=g_p/(1-g_p)$ and extending multiplicatively to $g_d,h_d$. Write

$$
 G_r(U)=\sum_{d\le U,\ (d,r)=1}h_d,\qquad G=G_1(D),\qquad D=X^{1/10}.
$$

For $d\le D$ take

$$
 \lambda_d=\frac{\mu(d)h_d}{g_d}\frac{G_d(D/d)}{G}.
$$

Then $\lambda_1=1$, and $|\lambda_d|\le1$ since $\prod_{p\mid d}(1+h_p)G_d(D/d)\le G$ by expanding. Let $1_d(u)$ indicate membership in the forbidden classes at every prime dividing $d$. The sifted indicator is at most $(\sum_{d\le D}\lambda_d1_d(u))^2$. Counting residue classes gives an upper bound of

$$
 X\sum_{d,e\le D}\lambda_d\lambda_e g_{[d,e]}
       + O\left(\left(\sum_{d\le D}\tau(d)\right)^2\right).
$$

The quadratic form equals

$$
 \sum_{r\le D}h_r^{-1}
       \left(\sum_{r\mid d,\ d\le D}\lambda_d g_d\right)^2=1/G .
$$

Indeed $g_{[d,e]}=g_d g_e\sum_{r\mid(d,e)}h_r^{-1}$, and the inner sum equals $\mu(r)h_r/G$ upon expansion, since $\sum_{r\mid d,\ d\mid n}\mu(d)$ vanishes for squarefree $n\ne r$. Under the product weights proportional to $h_d$ without truncation, the mean of $\log d$ is $\sum_{p\le z}g_p\log p\lesssim\log z$ by Chebyshev's bound. Thus $G\ge \frac12\prod_{p\le z}(1-g_p)^{-1}$ when $z\le X^{c_0}$ with small absolute $c_0$. The error $O(D^2(1+\log D)^2)$ is absorbed since $\prod_{p\le z}(1-g_p)\gtrsim(2+\log z)^{-C}$ by the same prime bound and partial summation.

### Prime products in (7)

The only arithmetic-progression prime estimate needed here is $\sum_{p\le x}\chi_4(p)/p=O(1)$. To see it, take $s=1+1/\log x$ for $x\ge3$. The alternating odd-denominator series for $L(s,\chi_4)$ lies between $1-3^{-s}$ and 1, so the absolutely convergent Euler product gives $\sum_p\chi_4(p)p^{-s}=O(1)$ by taking logarithms. Replacing $p^{-s}$ by $p^{-1}$ below $x$ costs at most

$$
 (\log x)^{-1}\sum_{p\le x}(\log p)/p=O(1).
$$

By Chebyshev's estimate and partial summation the discarded tail is bounded by
$O(1+\int_x^\infty t^{-s}(\log t)^{-1}dt)=O(1)$,
using $u=\log t/\log x$. This proves the required bound and hence the boundedness of the baseline product, since terms of order $p^{-2}$ are summable.
