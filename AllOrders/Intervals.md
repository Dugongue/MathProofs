# Clock speeds with interval support

A single mean vertical velocity can determine the joint distribution of an input, an observation site and a clock speed even if the speed distribution fills an interval. The speeds need only be positive and bounded above. **No gap anywhere in the speed distribution is required.**

We use a restricted set of inputs to a linear Navier–Stokes family. The restriction is that quadratic tests determine measures there. Every compact metrizable parameter space admits such an encoding. For the entire Hilbert ball one can use a norm-analytic encoding whose nonlinear part begins at arbitrarily high order. This changes the dependence of the initial field on the original parameter. We do not assert the interval theorem for unrestricted laws on the whole ball with linear preparation.

## 1. The theorem

Let $B$ be the weak unit ball of a real separable infinite-dimensional Hilbert space $E$. Use the small linear families $L$ of [One mean velocity trace determines both the random input and the random sensor](../UnlabelledSampling/Sensor.md). They take values in horizontal solenoidal fields on $\mathbb R^3$ and are bounded into all Fourier $L^2$ norms with weights $e^{j|\xi|}$ for positive integers $j$. Let $u_x$ be the global unforced Navier–Stokes velocity from $Lx$ at viscosity one.

We use the results and notation of [An unknown continuum of clock speeds](../Clockless/Speed.md) (S), [Unknown clocks, viscosities and moving observation points](../Clockless/Motion.md) (M), and [Free motion in three dimensions](../Instant/Motion.md) (F).

Let $Y\subset B$ be weakly compact. Assume

$$
\overline{\operatorname{span}}\{\langle f,x\rangle^2:\|f\|=1\}
=\{G\in C(Y,\mathbb R):G|_{Y\cap\{0\}}=0\}
\tag{1}
$$

in the uniform norm. For a finite signed Borel measure $\mu$ in variables $(a,x,z,w)$ with $x\in Y$, $z,w\in\mathbb R^3$ and $0<a\le C_\mu<\infty$, write

$$
V(t)=\int u_{x,3}(at,z+tw)\,d\mu,\qquad
\Pi_s(a,x,z,w)=(a,x,z+sw),\qquad \mu^*=\mu|_{x\ne0}.
$$

Call the measure visible if $(\Pi_s)_*\mu^*\ne0$ for some real $s$.

**Theorem 1.** Given any positive $\epsilon_d\to0$, a dense countable intersection of open sets of linear families $L$ works simultaneously for every $Y$ satisfying (1) and every visible $\mu$ as above in either of these regimes.

* **Stationary point observations.** Here $w=0$, with no position restriction.
* **Moving observations.** The velocities are arbitrary in three dimensions with $\int e^{\delta |w|\log(2+|w|)}\,d|\mu|<\infty$ for some $\delta>0$. All distributional derivatives of $\mu$ in $z_1$, as measures in all variables together, are finite signed measures.

In both cases

$$
g_d=\left(\frac{|V^{(d)}(0)|}{(d!)^2}\right)^{1/d}\longrightarrow 0,
\qquad
\limsup_{d\to\infty}g_d/\epsilon_d=\infty .
\tag{2}
$$

Invisible measures give zero record. Equal radial energy spectra on the unit sphere and a compatible fixed low band can be imposed as in S.

Consequently for a fixed $Y$ and a fixed observation regime every sequence of positive sample times tending to zero determines all the joint laws of clock, input and current position away from zero input. In the stationary case this is the full joint law there. The moving result applies with **no position assumption on the original law** if the reading is a fixed Gaussian average along the first axis, even with arbitrarily small positive variance. Indeed convolve in $z_1$ to obtain the stated derivative hypothesis. Convolution commutes with $\Pi_s$, and its Fourier multiplier never vanishes, so each projected law can be recovered by Fourier uniqueness. The same holds for a nonnegative smooth compactly supported averaging kernel of integral one on that axis. Its Fourier transform is entire and nonzero on a dense subset of the real line.

For bounded $w$ and speeds bounded away from zero we also have the theorem of [Removing every timestamp](../Clockless/Arcs.md), §1, after increasing $\epsilon_d$ to at least $1/\log(d+2)$. For visible laws the unordered pairs of a signal and its simultaneous derivative on any infinite bounded set of distinct positive times determine those projected laws and an unknown additive disturbance analytic near every nonnegative time. Indeed (2) supplies the required jet growth and M, §2 gives positive-time analyticity uniformly on compact positive clock intervals. This applies also to the averaged probes. The full-law criteria of F, §7 apply to the original laws once their projections have been recovered.

The argument will use only two high-frequency waves. A wave on its own has nominal heat rate one. Opposite waves have leaf rate two, allowing extraction of the upper half of the speed range. The two waves pointing the same way have root rate four, which can interfere from much slower clocks. We handle this last interaction even at speeds where it coincides exactly with the target.

## 2. Parameter spaces and degree of the preparation

For a nonempty compact metrizable space $X$, choose a sequence of real continuous functions of norm at most one with dense linear span in $C(X,\mathbb R)$. Map $X$ to a sequence consisting of a fixed positive coordinate and these functions multiplied by positive square summable weights. Choose all weights and the constant small enough to give norm less than one, then add one coordinate to complete the norm to one. This continuous injection into the unit sphere is a homeomorphism onto its image. The products with the constant coordinate prove (1) by polarization. Thus the linear family in Theorem 1 admits every compact parameter space with unit-norm inputs. With equal radial spectra these initial fields have identical kinetic energy spectra.

Here is a second version preserving the origin and retaining a linear part. Identify the target Hilbert space with the orthogonal sum of one copy of a real Hilbert space and its Hilbert tensor powers of degrees $j\ge M$, for an arbitrary $M\ge2$. On the original weak ball use the encoding

$$
\Phi(x)=\left(\sqrt{1-\eta^2}\,x,\ (\eta b_j x^{\otimes j})_{j\ge M}\right),
\qquad 0<\eta<1,\quad b_j>0,\quad \sum b_j^2=1 ,
$$

with $b_j$ proportional to $1/j!$. It is weakly continuous on the ball by finite tensor approximation and uniform control of the tail. It is entire in the norm variable, takes the unit sphere into the unit sphere and vanishes exactly at zero. Products of linear coordinates on its image include, up to scalar factors, every power $\langle f,x\rangle^j$ for $j\ge M+1$. These powers span a dense subspace of the functions vanishing at zero. Indeed multiply any positive power of a unit linear coordinate $s$ by $(1-(1-s^2)^l)^M$ and let $l\to\infty$ to approximate it uniformly by high powers. Then polarize and use Stone–Weierstrass. This proves (1). For fixed $L$ the nonlinear part of $L\Phi$ is $O(\eta)$ in every fixed exponential norm on the unit ball and starts at degree $M$. The same $L$ works for all these choices.

## 3. A filter for the upper half of the clock range

It suffices to take upper bounds $C=2^l$, $l\in\mathbb Z$. Fix a real continuous function $H$ on $[0,C]$ supported inside $(C/2,C]$, a tolerance $\theta>0$ and a required rejection exponent $A>0$. We construct real polynomials $p_\lambda$ for large $\lambda$ with the following properties, writing $U=4C+1$.

1. Degrees lie between $c_0\lambda$ and $C_0\lambda$, meaning every nonzero monomial has degree in this range. The coefficient sum in absolute value is at most $e^{C_0\lambda}$.
2. On a fixed complex neighborhood of $[-C,0]$ the absolute value is at most $e^{-A\lambda}$.
3. On $[-U,0]$ the polynomials converge uniformly to a continuous function $p_\infty$ satisfying $|p_\infty(-2a)-H(a)|<\theta$ on $[0,C]$.
4. For real $v$ in a fixed slightly enlarged interval about $[-U,0]$ and sufficiently small $|y|$,

$$
|p_\lambda(v+iy)|\le C_2 \exp(C_2\lambda y^2).
\tag{3}
$$

5. On a fixed tube around the entire negative real axis the bound of S, (5) holds with any preassigned positive growth constant $\kappa$, for sufficiently large $\lambda$.

Choose $C<C'<2C$ so $H(a)=0$ for $2a\le C'$. Take a continuous compactly supported function on the positive half-line valued in $[0,1/2]$, zero through $C$ and equal to $1/2$ on $[C',U]$. By S, §4 choose a real polynomial $q$ approximating it to arbitrary uniform accuracy on $[0,U]$, with $q(0)=0$ and $|q(t)|\le2 e^{\sqrt t}$ on the half-line. Extend $H(t/2)$ continuously from $[0,2C]$ to $[0,U]$ and approximate it there within $\theta$ by a fixed polynomial $r(t)$. For a continuous $F_0:[0,1]\to[0,1]$ zero on $[0,1/4]$ and one on $[3/8,1]$ put

$$
p_\lambda(v)=r(-v)\sum_{j=0}^l F_0(j/l)\binom lj
q(-v)^j(1-q(-v))^{l-j},\qquad l\sim\gamma\lambda .
\tag{4}
$$

The tube estimate follows by choosing $\gamma$ small first, since on a sufficiently thin tube $|q(-v)|\le3e^{\sqrt{|v|}}$ and the sum costs at most $(1+2|q(-v)|)^l$. The fixed polynomial $r$ is absorbed by reserving half the exponent. With $\gamma$ fixed, choose the accuracy for $q$ sufficiently high. Where $|q(-v)|\le b<1$ the sum costs at most $[2(1+b)b^{1/4}]^l$, giving property 2 for sufficiently small $b$ on a complex neighborhood of the desired interval. Property 1 follows from $q(0)=0$ and fixed polynomial coefficients.

For real arguments with $q(-v)\in[0,1]$ the sum converges uniformly to $F_0(q(-v))$ by Bernstein approximation. For tiny negative values the last exponential bound gives convergence to zero. This proves property 3 by the location of the plateau. For (3), on the slightly enlarged real interval the values of $q$ stay between a tiny negative number and $2/3$. When $|q|$ is small enough the same exponential estimate applies on a thin tube. Otherwise for $z=q(-v-iy)$ the real part stays inside a compact subinterval of $(0,1)$ and $|\operatorname{Im} z|\le C_3 |y|$. Hence $|z|+|1-z|\le1+C_4 y^2$, proving (3). We also have

$$
p_\lambda(v+\Delta)-p_\lambda(v)=o(1)
\quad\text{uniformly for }-U\le v\le0,\quad |\Delta|=O(1/\lambda),
\tag{5}
$$

by the Cauchy derivative bound $O(\sqrt\lambda)$ on disks of radius comparable to $1/\sqrt\lambda$.

## 4. Jets that change at the midpoint

Let $n\ge0$ be the velocity moment to recover. In the notation of M, (3) write

$$
J_{d,\ge n}^a=\sum_{\ell=n}^d\binom d\ell
a^{d-\ell}(w\cdot\nabla_z)^\ell \partial_t^{d-\ell}u_{x,3}(0,z).
$$

Define

$$
D_d^a=
\begin{cases}
J_{d,\ge n}^a,& C/2<a\le C,\\
J_{d,\ge0}^a,& 0<a\le C/2 .
\end{cases}
\qquad
T_n=(1-\partial_{z_1}^2)^{-n}.
\tag{6}
$$

Here $T_0$ is the identity and $T_n$ is convolution along the first axis with the $n$-fold convolution of $e^{-|s|}/2$ for $n>0$. The lower velocity powers can eventually be removed on the upper half alone. This is why the two lines in (6) differ.

For a unit $f\in E$, $\zeta=(d_0,b,c)$ with $bc\ne0$ and phase $\phi$, our target is

$$
T_n\left[H(a)\langle x,f\rangle^2(\zeta\cdot w)^n
\cos(\zeta\cdot z+\phi)\right].
\tag{7}
$$

Given $N\ge1$, we approximate it by $\sum_{d>N} c_d T_n D_d^a$ to error below $1/N$ in the supremum weighted by $W(w)=e^{-\sigma |w|\log(2+|w|)}$, $\sigma>0$, on $0<a\le C$, $x\in B$, $|z|\le N$, $w\in\mathbb R^3$. Require the global weighted supremum below $2+\|H\|_\infty\sup_w W(w)|\zeta\cdot w|^n$ and

$$
\sum_{d>N}|c_d|(d!)^2(N\epsilon_d)^d<1/N .
\tag{8}
$$

All tests will be imposed on the full ball, independently of $Y$.

### The pair of packets

Start with any bounded band-limited background with frequencies of length at most $M_0$. Put $e=(1,0,0)$, $\rho=1/\lambda$ and $h=e^{-\beta\lambda}$. In the scaled variables of M, §2 use two packets centered at

$$
e,\qquad -e+\rho\zeta
$$

and their reflected conjugates, with polarizations $(0,1,0)$ and $(\rho b,1-\rho d_0,0)$ projected onto the horizontal perpendiculars at the actual frequencies. Use one adjustable phase on the second packet. The scaled bumps have radius $\rho^2$ and identical even smooth probability profiles. Each has physical Fourier mass factor $\lambda h\langle x,f\rangle$. Choose $\beta$ larger than $1+H_0 R_1$ with $H_0>1$ bounding the scaled lengths and $R_1$ the largest requested exponential norm index. The addition tends to zero in those norms.

Take the filter of §3 with $A>2\beta+2$ and $\kappa$ so small that

$$
\kappa(3+\sqrt C H_0 j)<\beta(j-2)/2\quad(j>2).
$$

For the moment retain the freedom to make $\theta$ arbitrarily small. Let $P$ be the $n$-fold primitive of $p_\lambda$ with zero integration constants, using $P=p_\lambda$ if $n=0$. Start with coefficients

$$
\rho^{-2n}\lambda^{-1-2d}[v^d]P(v)
$$

before a common normalization of order $(h^2\rho)^{-1}$.

Recall the ordered tree contour formula of M, §2. Write $k$ for the number of leaves, $\xi$ for the total scaled frequency and $E_i$ for the sum of squared group frequencies after $i-1$ splittings. The contour surrounds the negative rates, with denominator $\prod_{i=1}^k(v+E_i)$, measure $dv/(2\pi i)$ and phase $e^{i\lambda\xi\cdot z}$. Put $\chi=\lambda\xi\cdot w$. After the change of variable by the clock, the numerator for $n>0$, including $T_n$, is

$$
(1+\lambda^2\xi_1^2)^{-n}
\begin{cases}
\displaystyle\frac{(i\chi)^n}{(n-1)!}
\int_0^1 (1-\tau)^{n-1} p_\lambda(av+i\tau\rho^2\chi)\,d\tau ,
& a>C/2,\\[4pt]
\displaystyle\rho^{-2n} P(av+i\rho^2\chi), & a\le C/2 .
\end{cases}
\tag{9}
$$

For $n=0$ use $p_\lambda(av)$ throughout. The second line retains the full derivatives. For estimates on $P(y)$ use the segment from zero to $y$, at cost at most $|y|^n/n!$ times the maximum of $|p_\lambda|$ on the segment.

### Terms away from the two-packet contribution

We give details of the uniform estimates since the speed interval crosses the unwanted root rates. Let $j$ count packet leaves. For $k\le\deg P+1\le C_5\lambda$, the sum $S_0$ of leaf lengths satisfies

$$
S_0\le H_0 j+M_0 k/\lambda,\qquad |\chi|\le\lambda S_0|w|.
$$

The leaf, shape and choice cost is bounded by $C_6^k h^j\lambda^{-(k-j)}$. For each shape, symbol costs summed over time orders are at most $S_0^{k-1}$ as in M, §2.

Use initially a thin fixed contour around $[-S_0^2,0]$, with each denominator bounded below by its width. The coefficient and degree estimates of §3, including the fixed-order primitive, give a weighted bound per $j,k$ of

$$
h^j\lambda^{-(k-j)}
\exp\{C_7\lambda(1+\log(1+j))\}\, W(w)^{1/2}.
\tag{10}
$$

Indeed the shifted argument is bounded by $C_8(1+j)^2(1+|w|/\lambda)$. A quarter of the weight absorbs $(1+|w|/\lambda)^{C_8\lambda}$ at cost $e^{O(\lambda)}$ by maximizing in $|w|/\lambda$. The other polynomial prefactors and $S_0^{k-1}$ fit in (10) using another quarter of the weight. As in F, §5, compared to $h^2\rho$ this discards $j>j_0$ for sufficiently large fixed $j_0$, then $k\ge\alpha\lambda$ for any fixed $\alpha>0$ and $|w|>b_0\lambda$ for any fixed $b_0>0$, even after summing the $O(\lambda^2)$ pairs. We are free to take $\alpha,b_0$ small below.

For $3\le j\le j_0$ the tube bound of §3 on the thin contour costs at most $C_9\exp(\beta(j-2)\lambda/2+O(k))$ after making the width and $b_0$ sufficiently small. Indeed $\sqrt{|av+i\tau\rho^2\chi|}\le1+\sqrt C S_0$, also on the segments used for $P$. The remaining factors apart from the leaf cost are bounded by a fixed power of $\lambda$ times $C_{10}^k$ with the weight. Sum geometrically in $k-j$. For $j\le1$ the nominal rates are zero or one and their errors are $O(k/\lambda)$ by summing the leaf deviations before squaring. With $\alpha,b_0$ and the width small, all shifted arguments and primitive segments lie in the rejection neighborhood of $[-C,0]$. The same geometric sum with $e^{-A\lambda}$ proves negligibility.

### The two clusters of rates

For $j=2$ the nominal rates are two while the packets are separate and either zero or four while they are together. Each of these two clusters occurs at least once, at the leaf and root stages respectively. True rates are within $C_{11} k/\lambda$ of the corresponding centers. Use disjoint rectangles about the negative centers with real half-width $2C_{11} k/\lambda+\lambda^{-1/2}$ and imaginary half-width $\lambda^{-1/2}$. Choose $\alpha$ small. Each denominator in the other cluster is bounded below by a fixed constant on a rectangle and every remaining denominator is at least $\lambda^{-1/2}$ in modulus. The contour length is $O((1+k)\lambda^{-1/2})$ per rectangle.

For $a>C/2$, (3) bounds the filter on these contours by

$$
C_{12}\exp(C_{12}(1+|w|^2/\lambda)).
$$

This costs a fixed constant after applying half the weight, since $|w|\le b_0\lambda$. The same bound holds for the primitive on $a\le C/2$ before the factor $\rho^{-2n}$. For opposite packet directions and $a\le C/2$, both rectangles and the primitive segments map inside the rejection neighborhood of $[-C,0]$ by taking $\alpha,b_0$ small enough. Thus even the factor $\rho^{-2n}$ costs only $O(1)$ after exponential rejection. For equal packet directions $|\xi_1|\ge1$ and the smoothing multiplier absorbs $\rho^{-2n}$ directly. On the upper half, for opposite directions $|\chi|\le C_{13}(1+k)|w|$ and for equal directions the multiplier absorbs the additional $\lambda^n$. These bounds apply also at $n=0$.

At the unique vertex joining the two packet branches the symbol gains $O(k\rho)$ by solenoidality, since the two child frequencies lie within $O(k\rho)$ of $\pm e$. After extracting this gain the sum over orders costs at most $C_{14}^k$ by the disjoint leaf bound at every split. The contour and denominator cost together is at most $C_{15}^k(1+k)\lambda^{(k-2)/2}$, since at least one denominator belongs to the other cluster. Hence the total with $k>2$, divided by $h^2\rho$, is at most

$$
\sum_{k>2} C_{16}^k(1+k)^{n+2}\lambda^{-(k-2)/2}=o(1).
$$

### The leading pair

For $k=2$ the two poles are simple and uniformly separated. The contour may be evaluated at the poles. Equal directions have vertical output $O(\rho^2)$ before scalar factors. Indeed the dot product in the symbol is $O(\rho)$ by transversality, and the projection of a horizontal vector off the output frequency has vertical component $O(\rho)$ since the output is near $\pm2e$. This suffices by the bounds just proved. Opposite directions of the same packet type have output $O(\rho^2)$ in scaled frequency, making the entire symbol $O(\rho^2)$. These bounds use only pointwise values at the poles.

For the displayed pair the scaled output is $\rho\zeta+O(\rho^2)$ and the leaf rate is $2+O(\rho)$. The root rate is $O(\rho^2)$, so the root pole is rejected. On the lower half even the leaf pole is rejected. On the upper half the leaf numerator tends, uniformly with the weight, to

$$
(1+d_0^2)^{-n}\frac{(i\zeta\cdot w)^n}{n!}\,p_\infty(-2a).
$$

This follows first for bounded $w$ by (5) and then uniformly by the available half-weight bound. For the two orders of the displayed pair the sum of the vector factors, after removal of $-i$ and division by $\rho$, tends to $P_\zeta(2b(0,1,0))$, where $P_\zeta$ is the orthogonal projection off $\zeta$. Its vertical component is $-2cb^2/|\zeta|^2\ne0$. The other denominator at the leaf pole tends to $-2$. The reflected pair gives the conjugate.

Choose the special phase and a real normalization by a fixed positive constant times $(h^2\rho)^{-1}$ to obtain (7) with $p_\infty(-2a)$ in place of $H(a)$ on the upper half. The phase converges uniformly on bounded spatial balls and has modulus one globally, giving the required global bound by taking $\theta$ small. This proves the desired approximation on both halves. Finally (8) follows as in S, §5 since the normalization costs $e^{O(\lambda)}$ and the left side is at most

$$
e^{O(\lambda)}\max_{c_0\lambda\le d\le C_5\lambda}
(C_5^2N\epsilon_d)^d=o(1).
$$

To retain equal radial spectra, complete the added band by the angular isometry of M, §5 after fixing the finite coefficients. The same proof works on both halves of (6), since clock powers are bounded, velocity polynomials are bounded with the weight, and $T_n$ is bounded on the spatial supremum.

## 5. Recovering one half at a time

Use the tests of §4 for all dyadic $C$, all $n\ge0$, $N\ge1$, positive reciprocal integer $\sigma$, dense countable $f,\zeta$, both phases $0,\pi/2$ and a countable uniformly dense set of continuous clock tests supported in $(C/2,C]$ in the space of continuous functions zero on $[0,C/2]$. For fixed finite coefficients the inequalities are open by the fixed-jet bounds of S, §6, uniformly on each half of the clock interval. Band truncation followed by §4 proves density, also with the optional conditions, so Baire's theorem gives one family for all these requirements.

We first record a measure estimate needed for moving probes. Write $D=\partial_{z_1}$. For each $j\ge1$ the finite measure $D^j\mu$ has a moment of the form in Theorem 1, possibly with a smaller exponent. To see this restrict to $|w|\ge R$, which commutes with $D$ by approximation in the other variables. Write $\tau$ for the restriction. Smoothing in $z_1$ by a smooth probability bump of radius $s$ gives

$$
\|D^j\tau\|_{\rm TV}\le C_j s^{-j}\|\tau\|_{\rm TV}+s\|D^{j+1}\tau\|_{\rm TV}.
$$

Indeed for the smoothed part differentiate the bump, and for the difference integrate the translation estimate obtained by testing against smooth functions and using the fundamental theorem of calculus. Take $s=\exp(-\delta R\log(2+R)/(j+1))$. The resulting tail bound gives the assertion by summing over integer shells. In particular $\mu_n=(1-D^2)^n\mu$ has such a moment, and $T_n\mu_n=\mu$ by Fourier transformation along the first axis. Thus for a test $Q$ of at most polynomial growth in $w$, bounded in the other variables,

$$
\int T_n Q\,d\mu_n=\int Q\,d\mu .
\tag{11}
$$

The upper bound in (2) follows from S, §5, whose estimates need only an upper speed bound and an exponential velocity moment. Suppose now the limsup in (2) is finite. Choose a dyadic $C$ bounding the speeds. On the upper half $C/2<a\le C$ we prove by induction that

$$
\int_{C/2<a\le C}
H(a)G(x)e^{i\zeta\cdot z}(\zeta\cdot w)^n\,d\mu=0
\tag{12}
$$

for every bounded Borel $H$, every $G$ on the right of (1) and every $\zeta$. In the stationary case we need only $n=0$.

Assume the assertion for the lower orders. On the upper half the terms omitted in (6) integrate to zero by these assertions. As in M, §6, first truncate $x$ to finitely many coordinates in the jet formula. At each output frequency one has a clock power, a polynomial in the input with no constant term and the corresponding lower power of the velocity pairing. Restrict that polynomial to $Y$ and apply (12), using Fubini justified by the Fourier moment bounds. Pointwise convergence in the data norms and the uniform polynomial bounds in velocity allow removal of the truncation. On the lower half no terms were omitted. Therefore $\int D_d^a\,d\mu=V^{(d)}(0)$.

Choose $\sigma$ small enough for $W^{-1}$ to be integrable against $|\mu_n|$ and integrate the approximations in §4 against $\mu_n$. For $n=0$ simply use $\mu$ itself. By (11), (8) and the finite limsup their integrals tend to zero. The uniform global bound permits dominated convergence as $N\to\infty$. Use (11) on (7) as well. The two phases, density of the directions and (1) give (12) first for the continuous clock tests, then for all bounded Borel tests by uniqueness of measures on the half interval. This proves the induction.

By the velocity moment, the integral with the exponential $e^{i\zeta\cdot(z+sw)}$ in place of $e^{i\zeta\cdot z}(\zeta\cdot w)^n$ is entire in $s$. All its derivatives at zero vanish. Fourier uniqueness in position and product tests in $a,x$ give $(\Pi_s)_*(\mu^*|_{a>C/2})=0$ for every real $s$. In the stationary case this follows immediately from order zero.

The upper half therefore contributes identically zero to the record. Restrict to the remaining speeds $a\le C/2$. This preserves all hypotheses including the derivative conditions and gives exactly the same record. Repeating with upper bounds $C/2,C/4,\ldots$ exhausts every positive speed, so the original measure is invisible. This proves (2) by contraposition. Conversely invisibility forces the zero record by evaluating the projected law at the displayed time. For a visible difference the first nonzero right derivative gives a strict sign at all sufficiently small positive times, proving the sample assertion.
