# An unknown continuum of clock speeds

Consider a random initial velocity and a random observation point. In each trial a third unknown, a clock speed $a>0$, converts the displayed time $t$ to physical time $at$. The three variables can have any dependence. We observe just the mean vertical velocity at the displayed time.

One family of entire horizontal initial velocities determines this joint law **even when the speeds have a continuous distribution and their support is unknown**. We allow any compact nowhere dense set of positive speeds. Such sets may have positive Lebesgue measure. The same family works for all these sets simultaneously.

We also give a sharp derivative bound. Every visible signed difference has time derivatives of exact Gevrey order two at zero, even though all spatial data are entire. The growth will let us dispense with timestamps in [Clockless observations](Arcs.md).

## 1. Statement

Use the framework of [One mean velocity trace determines both the random input and the random sensor](../UnlabelledSampling/Sensor.md), abbreviated S. Write $B$ for the weak unit ball of real $\ell^2$. The initial map $L$ is real linear into horizontal solenoidal fields on $\mathbb R^3$, bounded into Fourier $L^2$ with weight $e^{n|\xi|}$ for every positive integer $n$. It is sufficiently small in $H^{1/2}$ for the global solution $u_x$ of unforced incompressible Navier–Stokes with viscosity one from $Lx$. We observe

$$
V_\nu(t)=\int u_{x,3}(at,z)\,d\nu(x,z,a).
\tag{1}
$$

Here $\nu$ is a finite signed Borel measure on $B\times\mathbb R^3\times(0,\infty)$ carried by speeds in some compact nowhere dense $K\subset(0,\infty)$. There is no spatial support restriction. Call $\nu$ visible if its restriction to $x\ne0$ is nonzero.

**Theorem.** Prescribe any positive sequence $\epsilon_d\to0$. One can choose $L$ so that for **every** visible $\nu$ the numbers

$$
g_d(\nu)=\left(\frac{|V_\nu^{(d)}(0)|}{(d!)^2}\right)^{1/d}
$$

satisfy

$$
g_d(\nu)\longrightarrow 0,\qquad
\limsup_{d\to\infty}\frac{g_d(\nu)}{\epsilon_d}=\infty .
\tag{2}
$$

One may in addition impose identical radial energy spectra for all unit inputs, arbitrary smallness in any finite collection of the exponential norms and a compatible prescribed sufficiently small band-limited map on the low band. The smallness bounds must allow the fixed part. The conclusion holds on a dense countable intersection of open sets in the corresponding space in S, §7. We can include $\epsilon_d\ge1/\log(d+2)$ by increasing the given sequence, so no bound $C^{d+1}(d!)^\sigma$ with $\sigma<2$ holds for a visible measure.

Thus any sequence of positive displayed times tending to zero identifies arbitrary probability laws of the indicated kind, up to the distribution of site and speed on zero-input trials. The same holds for any set with an accumulation point at positive time. Indeed two admissible speed supports have compact nowhere dense union. For a visible difference some time derivative is nonzero, so the first such derivative gives an eventual strict sign. Analyticity at positive times follows from S, §2, uniformly for speeds in compact positive intervals. The near-zero argument even permits additive errors smaller than every power of time.

The upper bound in (2) holds for every such entire family and all compact positive speed supports. The lower bound needs a suitable choice of family. The assertion concerns all laws with the specified restriction, without any finite-atom or independence hypothesis.

## 2. The upper bound

Use the ordered tree expansion of S, §2. For fixed leaf frequencies let $S_0$ be the sum of their lengths and $k$ the number of leaves. The successive heat rates $E_i$ of the $k$ pieces of an ordered tree are nonnegative and at most $S_0^2$. The scalar contribution to the $d$th derivative at zero is the coefficient of $w^{-1}$ in

$$
w^d\prod_{i=1}^k(w+E_i)^{-1}.
$$

It vanishes for $k>d+1$ and has absolute value at most $\binom d{k-1}S_0^{2(d-k+1)}$ otherwise, by geometric expansion. Summing the costs of the bilinear multipliers over time orders costs at most $S_0^{k-1}$ since the available splits have disjoint sets of leaves. There are at most $4^{k-1}$ tree shapes.

For $R>0$ put $M_R=\sup_{x\in B}\int e^{R|\xi|}|\widehat{Lx}(\xi)|\,d\xi<\infty$. Use $s^j\le j!e^{Rs}/R^j$ with $j=2d-k+1$. Apart from the factor $\|\nu\|_{\rm TV}(\max K)^d$, the derivative is bounded by

$$
\sum_{k=1}^{d+1}4^{k-1}\binom d{k-1}
M_R^k\frac{(2d-k+1)!}{R^{2d-k+1}}
\le M_R\frac{(2d)!}{R^{2d}}\left(1+\frac{4RM_R}{d}\right)^d .
$$

Divide by $(d!)^2$, use $\binom{2d}d\le4^d$, take $d$th roots and then let $R\to\infty$. This gives the first conclusion. The finite tree formulas and passage through the integral are justified by the uniform smoothness at zero in S, §2.

## 3. Separating a speed neighborhood

We use powers of order $m\ge3$. Put $r=m-1$ and let $b_1,\ldots,b_r>0$ be algebraically independent over the rationals. In one longitudinal direction take the nominal carriers

$$
b_1,\ldots,b_r,-S_1,\qquad S_1=\sum_i b_i,
$$

and allow sign reversals. Form all nominal heat rates $E$ by partitioning a list of at most $m$ signed carriers, repetitions permitted, and summing the squares of the group sums. Include zero. The distinguished rate is

$$
E_*=S_1^2+\sum_i b_i^2 .
$$

We need a stronger version of the rate lemma of S, §3. As quadratic polynomials in the $b_i$, **no other nonzero rate is proportional to $E_*$**. To see this, write the integer coefficient vectors of group sums as rows of $D$. Proportionality gives

$$
D^{\mathsf T}D=c(I+\mathbf{1}\mathbf{1}^{\mathsf T}).
$$

Since $r\ge2$, the off-diagonal entries force $c$ to be a positive integer. At least $r$ nonempty groups are needed. If there are exactly $r$, at least one is a singleton. But the corresponding diagonal entry of $D(D^{\mathsf T}D)^{-1}D^{\mathsf T}=I$ is $r/(c(r+1))$ for every possible singleton, a contradiction. Hence there are $r+1$ singletons. The diagonal sum of the displayed matrix gives $2cr$ and is at most $r(r+1)$, but we can count more precisely. The off-diagonal entries count the copies of the last type, giving $c$ of these. Each ordinary type then occurs $c$ times by the diagonal entries. Thus $c=1$ and every type occurs once. Inserting zero leaves and ignoring empty carrier groups does not affect the conclusion.

Fix $a_0\in K$. We can choose the $b_i$ so that

$$
a_0 E_*\notin\bigcup_{E\ne E_*} E K .
\tag{3}
$$

For each nonzero other rate, $a_0 E_*/E$ is nonconstant on every open box where defined by nonproportionality. The inverse image of the closed nowhere dense set $K$ there is nowhere dense, since a continuous nonconstant function on a box has an interval in its range. Avoid these finitely many closed obstructions and all rational polynomial relations by Baire. The zero rate is harmless.

Consequently there is a **countable supply of tests** sufficient for every such $K$. Take $J$ a finite union of disjoint closed intervals with rational positive endpoints, and $I$ one component. Use the test when some choice of carriers gives

$$
E_* I\ \cap\
\left(E_*(J\setminus I)\ \cup\ \bigcup_{E\ne E_*} EJ\right)
=\varnothing .
\tag{4}
$$

Fix a witnessing choice once for each eligible $(m,J,I)$. For any $K$, any $a_0\in K$ and any desired small diameter, there is such a test with $K\subset J$ and $a_0$ interior to $I$ of less than that diameter. Indeed use (3), take the endpoints near $a_0$ in the open complement of $K$, then cover the remaining compact part by finitely many rational intervals staying away from $I$ and sufficiently close to $K$ to preserve (3) throughout $I$. For a prescribed diameter one can arrange a finite partition of $K$ by these tests. Take a finite subcover by good neighborhoods for (3), refine by sufficiently short intervals with endpoints outside $K$ using the Lebesgue number, and for each piece cover the remainder as above. The witnessing carriers may differ between pieces.

## 4. A polynomial filter on a growing range of heat rates

The difficulty with a continuum of speeds is that unwanted rates now fill whole intervals. We need exponential rejection there and control far beyond them. The following density observation provides both.

For every continuous compactly supported $f$ on $[0,\infty)$, polynomials $q$ are dense for the error norm

$$
\sup_{u\ge0}e^{-\sqrt u}|q(u)-f(u)|.
$$

Indeed on the real line the functions $e^{-|v|}P(v)$ for polynomials $P$ span a dense subspace of $C_0(\mathbb R)$. Otherwise a nonzero finite signed measure annihilates them. Multiplied by $e^{-|v|}$ it has analytic Fourier transform in a strip about the real axis with all derivatives at zero vanishing. Fourier uniqueness is a contradiction. Approximate $e^{-|v|}f(v^2)$ and symmetrize. If $f(0)=0$ one can subtract $q(0)$ at arbitrarily small additional cost.

Fix (4) and a constant $A>0$. We construct real polynomials $p_\lambda$ for large $\lambda$ with the following properties. Let $\mathcal G=-E_* I$ and let $\mathcal B$ be the negative of the other compact set in (4), including zero.

* The degree $D\le C\lambda$ and all powers have degree at least $c\lambda$, with constants $C,c>0$. The sum of absolute coefficients is at most $\exp(C\lambda)$.
* On fixed complex neighborhoods of $\mathcal G,\mathcal B$, respectively, the errors from one and zero are at most $\exp(-A\lambda)$.
* For any preassigned $\eta>0$, on a fixed tube of positive width about the whole negative real axis,

$$
|p_\lambda(w)|\le \exp(\eta\lambda(1+\sqrt{|w|})).
\tag{5}
$$

To prove this choose a continuous compactly supported function between zero and one equal to the required values on the reflected sets. Choose $\gamma>0$ small depending on $\eta$. Approximate the function by $q$ as above with $q(0)=0$, to be within $\delta$ on both compact sets, and with $|q(u)|\le 2e^{\sqrt u}$ on the half-line. On sufficiently small fixed complex neighborhoods the former errors are at most $2\delta$. On a tube of sufficiently small fixed width $|q(-w)|\le3e^{\sqrt{|w|}}$ by compactness and polynomial growth at infinity.

Take an odd integer $l\sim\gamma\lambda$ and use

$$
p_\lambda(w)=\sum_{i>l/2}\binom li q(-w)^i(1-q(-w))^{l-i}.
$$

The absolute value is at most $(1+2|q(-w)|)^l$, giving (5) by choosing $\gamma$ small. Near the zero set the error is at most $[2(1+2\delta)\sqrt{2\delta}]^l$, with the same bound near the one set by symmetry. Choose $\delta$ sufficiently small after $\gamma$. The coefficient and degree bounds follow from the fixed polynomial $q$ and its zero at the origin. In particular the constant $C$ may be very large. We will not require $D=o(\lambda)$.

## 5. Observation in motion

We prove the moving version at once. Fix a plane $W$ through zero. Use a signed law $\mu$ of $(a,x,z,w)$ with $a\in K$, $w\in W$ and $\int e^{\sigma|w|}\,d|\mu|<\infty$ for some $\sigma>0$. Observe

$$
V_\mu(t)=\int u_{x,3}(at,z+tw)\,d\mu .
$$

The exact visibility condition for (2) is now

$$
\text{for some real }s,\qquad
(a,x,z+sw)_*\big(\mu|_{x\ne0}\big)\ne0 .
\tag{6}
$$

The notation denotes pushforward under the displayed coordinates. Failure of (6) gives the zero record. Use [Unknown clocks, viscosities and moving observation points](Motion.md), abbreviated M, for the moving derivative identity, pressure interaction and interpretation of (6). We extend its finite clock conclusion to the whole class in §1. Taking $w=0$ gives (1). Positive-time analyticity here is asserted for bounded velocities.

For the upper bound, a term with $\ell$ spatial differentiations along $w$ costs an additional $S_0^\ell|w|^\ell$ in §2 with $d$ replaced by $d-\ell$. Put $R\ge1$. The power of $S_0$ is $2d-\ell-k+1$, and integration of $|w|^\ell$ costs at most a constant times $\ell!\sigma^{-\ell}$. The product of the two factorials is at most $(2d-k+1)!$. The binomial choice of differentiations, clock powers and $\sigma^{-\ell}$ cost at most $C^d$ together, for $C$ independent of $R$. The loss $R^\ell$ is at most $R^d$. Summing as in §2 gives a limsup of the roots bounded by $4C/R$ for each $R$.

Write $J_{d,\ge n}^a$ for the observed derivative retaining only terms with at least $n$ spatial differentiations along $w$, as in M, (3). Fix a test (4), a unit input direction $f$, a frequency $\zeta$ from the dense set in M, §4, phase $\phi$, an integer $n\ge0$ and a weight $\delta>0$. We approximate

$$
\mathbf{1}_I(a)\langle x,f\rangle^m
(\zeta\cdot w)^n\cos(\zeta\cdot z+\phi)
\tag{7}
$$

by $\sum_d c_d J_{d,\ge n}^a$ in the supremum norm weighted by $e^{-\delta |w|}$ on $J\times B\times\{|z|\le R_0\}\times W$. The same weighted supremum of the approximants on all space must stay below $2+\sup_w e^{-\delta |w|}|\zeta\cdot w|^n$. For any given integer $N\ge1$ we use only $d>N$ and require

$$
\sum_d |c_d|(d!)^2(N\epsilon_d)^d<1/N .
\tag{8}
$$

We do this to arbitrary accuracy by an arbitrarily small perturbation of a bounded band-limited background of radius $M_0\ge1$, in any finite set of the exponential norms.

### One block

Take the single block of §3 along a unit normal to $W$, with the shifts, polarizations and phases of M, §4. The ordinary frequencies are $b_i K_\rho$, the last is $-S_1 K_\rho+\rho\zeta$, and $\rho=1/\lambda$. The vector $K_\rho$ equals the normal except for an order $\rho$ horizontal tilt when the normal is vertical. Use the smooth physical Fourier bumps of M, §5 with radii $1/\lambda$ at $\lambda$ times these centers and their reflected conjugates, of scalar mass $\lambda h$ with $h=e^{-\beta\lambda}$, multiplying by $\langle x,f\rangle$. If $H$ bounds the scaled packet lengths with a fixed margin, choose $\beta>1+H R_1$ where $R_1$ is the largest requested positive integer weight. The cost in these norms tends to zero.

In rescaled variables $U(s,y)=\lambda^{-1}u_x(s/\lambda^2,y/\lambda)$ apply the $n$-fold primitive $P$ of $p_\lambda$ with zero integration constants to the truncated derivatives of $U_3(as,\lambda z+\rho s w)$ at zero and multiply by $\rho^{-2n}$. Use $P=p_\lambda$ for $n=0$. By M, §2, after substituting $y'=a v$ in its contour formula, the denominators are $\prod_i(v+E_i)$ and the powers of $a$ outside the integral cancel. The numerator for $n>0$ is

$$
\frac{(i\chi)^n}{(n-1)!}\int_0^1(1-\tau)^{n-1}
p_\lambda(a v+i\tau\rho^2\chi)\,d\tau,
\qquad \chi=\lambda\xi\cdot w ,
\tag{9}
$$

where $\xi$ is the scaled root frequency. For $n=0$ use $p_\lambda(av)$. The output has the additional phase $e^{i\lambda\xi\cdot z}$. The choice of normal gives $|\chi|\le C_0 k|w|$ on a tree with $k$ leaves, including background leaves.

### Contours for linearly growing degree

Choose $A>m\beta+2$ and $\eta$ sufficiently small that

$$
\eta(1+\sqrt{\max J}\, Hj+2)\le \beta(j-m)/2
\quad(j>m).
$$

Fix the filter of §4. Write $k\le\deg P+1\le C_1\lambda$ and let $j$ count the packet leaves. The cost of leaf masses, shapes and choices is at most

$$
C_2^k h^j\lambda^{-(k-j)},\qquad
S_0\le Hj+M_0 k/\lambda .
\tag{10}
$$

Use initially the boundary of a fixed thin neighborhood of $[-S_0^2,0]$. Each denominator factor has modulus at least the width, the length is $O((1+j)^2)$ and the sum over time orders of symbol costs is at most $S_0^{k-1}$. For $j\le m$ and $k<\alpha\lambda$ with $\alpha$ sufficiently small, use instead fixed disjoint small circles around the negative nominal rates. Indeed replacing background by zero and packets by nominal carriers changes every rate by at most $C_3 k/\lambda$ by summing the frequency errors before squaring. All denominator factors on these circles are uniformly bounded away from zero for small $\alpha$. Choose widths and radii so that for some $b>0$, whenever $k|w|\le b\lambda^2$, the shifted arguments in (9) lie in the tube of (5) on the first contour, and in the required good or bad neighborhoods on the small circles. The latter choice is uniform over $a\in J$ by (4). Take widths and $b$ small enough that the square root of the modulus of the shifted argument on the first contour is at most $1+\sqrt{\max J}\,S_0$ in this range.

All errors below must be negligible compared with $h^m\rho^{m-1}$. The prefactor in (9) costs at most $C k^n$ using a quarter of the weight. On either contour, without a restriction on $w$, the coefficient and degree bounds give

$$
|p_\lambda(a v+i\tau\rho^2\chi)|
\le \exp(C_4\lambda(1+\log(1+j)))
(1+C_4 |w|/\lambda)^{C_4\lambda}.
$$

Another quarter of the weight absorbs the last factor at cost $\exp(O(\lambda))$, by maximizing in $|w|/\lambda$. Including (10), contour and symbol bounds, we get a bound for each $j,k$ of

$$
h^j\lambda^{-(k-j)}
\exp(C_5\lambda(1+\log(1+j))) e^{-\delta |w|/2}.
\tag{11}
$$

Here the radii, filter and $C_5$ can all be fixed before decreasing $\alpha$. For all $j$ above a fixed sufficiently large $j_0>m$ the exponential cost is at most $\exp(\beta(j-m)\lambda/2)$. For $j\le j_0$ and $k\ge\alpha\lambda$, the factor $\lambda^{-(k-j)}$ beats every fixed exponential. Finally if $k<\alpha\lambda$ but $k|w|> b\lambda^2$, the last factor is at most $\exp(-\delta b\lambda/(2\alpha))$. Decrease $\alpha$ so this too suffices for $j\le j_0$. There are only $O(\lambda^2)$ pairs.

It remains to consider bounded $j$, small $k<\alpha\lambda$ and $k|w|\le b\lambda^2$. For $m<j\le j_0$, (5) bounds the numerator apart from the weighted prefactor by $\exp(\beta(j-m)\lambda/2+O(k))$. The other costs besides (10) are at most $C^k$. Summing the geometric tail in $k-j$ proves negligibility. For $j\le m$ replace $p_\lambda$ on each small circle by the indicated constant zero or one. The error costs at most $e^{-A\lambda}$ times $C^k$ and (10), again negligible after summation. A circle enclosing no true pole contributes zero for a constant numerator.

### The surviving term and its price in derivatives

The remaining circle has $a\in I$, nominal rate $E_*$ and exactly $m$ packet leaves of distinct types. For $k>m$, mark the $m-1$ vertices with packets on both sides. Both children have nominal frequencies bounded away from zero since no proper nonempty sublist can sum to zero. Their deviations from the normal line are $O(k/\lambda)$. Solenoidality allows subtraction of a bounded multiple of one frequency from the other before taking the dot product, so each marked symbol gains $k/\lambda$. After extracting these factors the sum of available costs at a split is at most $C(m-1)+Hm+M_0 k/\lambda$, using a constant bound at marked vertices and frequency length at all others. Thus the contribution with background is at most

$$
h^m\rho^{m-1}\sum_{m<k<\alpha\lambda}
C^k k^{m-1+n}\lambda^{-(k-m)}=o(h^m\rho^{m-1}).
$$

For $k=m$ the pole is simple at the leaf stage and the constant replacement gives numerator $(i\chi)^n/n!$. The other denominator factors are the differences of true rates and converge to the nonzero nominal differences. By the recurrence and perturbation proof in M, §4, the balanced positive list has a nonzero limiting vertical coefficient $C_*$ after division by $h^m\rho^{m-1}$, before the phases, parameter power and numerator. Its output frequency in physical space is $\zeta+O(\rho)$, so the spatial phase converges on bounded balls and $\chi$ tends to $\zeta\cdot w$ with error $O(\rho|w|)$. The negative list gives the conjugate. All other signs contribute $o(1)$ after normalization in the weighted norm by the same recurrence and $|\chi|\le C m |w|$. The region $m|w|>b\lambda^2$ omitted here has vanishing weighted target as well.

Choose the special phase so that $i^n C_*$ times that phase equals $|C_*|e^{i\phi}$. Divide by $2|C_*|h^m\rho^{m-1}/n!$. This proves the desired approximation, including the global bound, since the surviving chains have a common coefficient argument for each sign and the spatial phase has modulus one. The coefficients in the original jets are

$$
c_d=\frac{n!\rho^{-2n}\lambda^{-1-2d}[v^d]P(v)}
{2|C_*|h^m\rho^{m-1}} .
$$

Their cost in (8) is bounded by

$$
e^{O(\lambda)}
\max_{c\lambda\le d\le C_1\lambda}
(C_1^2 N\epsilon_d)^d\longrightarrow 0 ,
$$

by the degree and coefficient bounds and $d!\le d^d$. This is why a positive lower bound on degree divided by scale matters.

If required, complete the added band to a radial isometry by the angular modes of S, §6. This is done **after** fixing the scale and coefficients. Each of the finitely many spatial derivatives adds a bounded polynomial on the fixed Fourier support and each clock factor is bounded on $J$. The velocity polynomials are bounded in the weighted norm. Thus the uniform vanishing of the additional terms proved there still applies and the strict inequalities persist.

## 6. One family and all measures

Take the countably many tests in §3, $n\ge0$, dense countable directions $f,\zeta$, both phases $0,\pi/2$, reciprocal positive integer weights $\delta$ and $N\ge1$. Use ball radius $N$ and error less than $1/N$. Each requirement is open by the fixed-jet continuity of S, §2 and boundedness of velocity polynomials in the weighted norm. It is dense by truncating the initial map above a sufficiently large radius and applying §5, as in S, §7. Intersect all these open dense sets in any of the Baire spaces stated in §1.

Suppose the limsup in (2) is finite. We prove successively for $n\ge0$ that

$$
\int H(a)F(x)e^{i\zeta\cdot z}(\zeta\cdot w)^n\,d\mu=0
\tag{12}
$$

for every $H\in C(K)$, $F\in C(B)$ with $F(0)=0$, and every $\zeta$. Assuming the lower orders, the omitted terms in $J_{d,\ge n}^a$ integrate to zero. Indeed their clock factors are powers of $a$ and their spatial Fourier multipliers contain exactly the lower powers of $i\zeta\cdot w$ at output frequency $\zeta$. First truncate the input to finitely many coordinates so the coefficients are finite polynomials in these coordinates with no constant term. The Fourier moments are integrable by the exponential bounds. Apply Fubini and (12), then remove the truncation by pointwise norm convergence of the inputs and the uniform bounds polynomial in velocity.

Consequently the approximant integrates to $\sum c_d V_\mu^{(d)}(0)$, of modulus less than $1/N$ for all sufficiently large $N$ by (8) and the assumed finite limsup. Choose $\delta<\sigma$. The global bound gives dominated convergence for any test with $K\subset J$, so (7) integrates to zero. Using both phases and the arbitrarily fine partitions of §3 gives every continuous clock factor by uniform approximation, separately for each $m$. Continuity extends the directions. Powers of degree at least three suffice since $s^j(1-(1-s^2)^l)$ converges uniformly to $s^j$ on $[-1,1]$ for $j=1,2$. Polarization and Stone–Weierstrass give every stated $F$. This proves (12).

The exponential moment gives strip analyticity in $s$ of the integral of $H(a)F(x)e^{i\zeta\cdot(z+sw)}$. Its derivatives all vanish at zero. Fourier uniqueness and density of product tests on $K\times B$ imply failure of (6). This completes the proof of (2).

All conclusions of M, §7 therefore hold for compact nowhere dense effective speed sets. In particular scalar drift permits full recovery away from zero input, even with unknown viscosity under its unit-sphere convention. In the Fourier uniqueness argument simply retain arbitrary continuous clock factors throughout.

The bounded three-dimensional velocity version of M, §8 also extends to these speed sets under the same directional derivative assumption there. Impose its smoothed approximations as additional countably many requirements. For $|w|\le J_0$ the smoothing bounds the prefactor of (9) by $C_{n,J_0}(1+k)^n$. The shift is at most $C_{J_0}(1+j)/\lambda$ since $k\le C_1\lambda$. Thus (11) still holds with a changed constant, without the exponential velocity factor, using the coefficient bound and bounded shift. It disposes of large $j$ and large $k$ exactly as before. For bounded $j$ the shift tends uniformly to zero so the same small-circle and tube estimates apply. The coefficient cost (8) is unchanged. Integrate the smoothed tests against $(1-\partial_e^2)^n\mu$ as in M, §8 to obtain (12). This uses only differentiation in the position variable and commutes with every clock test.
