# A single averaged velocity record determines the whole input law

Start three-dimensional incompressible Navier–Stokes at viscosity one, without forcing, with a small horizontal solenoidal velocity. Randomize the initial field once, and observe the **mean** vertical velocity at the origin. The free heat evolution contributes zero. Can this one mean distinguish two arbitrary distributions of initial states, including states of opposite sign?

We construct a linear family for which it can. The inputs have a common radial energy spectrum on the parameter sphere. There is no variation of the input amplitude in the measurement, and no need to measure correlations between times. Ordinary averages on dyadic time intervals suffice. We also give a sharp summability exponent for the first moment of order at least two on which two laws disagree.

The [trace norm theorem](../WeakAgreement/TraceNorm.md) recovers a second moment while preserving two observation tests. Here the regularity is the scaling-critical $H^{1/2}$. We use the entire nonlinear expansion and allow odd as well as even terms. In particular the observation distinguishes $x$ from $-x$.

## 1. The inverse theorem

Let $E$ be the real Hilbert space of square summable sequences, $B$ its closed unit ball. For a bounded linear map $L:E\to H^{1/2}(\mathbb R^3;\mathbb R^3)$ of small norm, write $u_x$ for the global regular positive-time solution with initial value $Lx$. Throughout, all initial fields are horizontal and divergence free. Write $t_j=2^{-j}$ and define the dimensionless reading

$$
R_j(x)=\frac{1}{\sqrt{t_j}}\int_{t_j}^{2t_j}u_{x,3}(t,0)\,dt .
\tag{1}
$$

Thus $R_j$ is $\sqrt{t_j}$ times the ordinary average. For a finite signed Borel measure $\nu$ on $B$ let $R_j(\nu)=\int R_j(x)\,d\nu(x)$. We also allow replacing the point value by a spatial average

$$
\int u_{x,3}(t,\sqrt{t_j}\,y)\,d\chi(y)
$$

for a fixed compactly supported probability measure $\chi$ on $\mathbb R^3$. The point sensor is $\chi=\delta_0$.

**Theorem 1.** Fix any positive sequence $\eta_j\to0$. There exists one such $L$, arbitrarily small in operator norm, with the following properties. They can hold simultaneously for the point sensor and any prescribed countable collection of the spatial averages above.

* The fields are smooth off the origin. At almost every Fourier radius $r$ the angular $L^2$ norm of $\widehat{Lx}$ is a fixed function of $r$ times $\|x\|$. In particular $L$ is a positive scalar times an isometry in kinetic $L^2$.
* For every probability measure on $B$, the values $R_j$ of the mean record determine the measure uniquely, even with arbitrary additive errors $O(\eta_j)$ and with any finite initial segment missing. For general signed measures the only ambiguity is a multiple of the atom at zero.
* For a signed measure $\nu$ other than such a multiple let $m$ be the smallest integer at least two for which the polynomial

$$
M_m^\nu(e)=\int_B\langle x,e\rangle^m\,d\nu(x)
$$

is not identically zero. Then $m$ exists and

$$
(R_j(\nu))_{j\ge1}\in\ell^{2/m},\qquad
(R_j(\nu))_{j\ge1}\notin\ell^q\quad (0<q<2/m).
\tag{2}
$$

There is a sequence $j_n\to\infty$ independent of $\nu$, with specified positive amplitudes $a_n\downarrow0$ and nonzero real constants $c_m$ depending on the sensor, such that

$$
\limsup_n\frac{|R_{j_n}(\nu)|}{a_n^m}
=|c_m|\,\sup_{\|e\|=1}|M_m^\nu(e)|.
\tag{3}
$$

The right side uses the norm of the symmetric moment as a homogeneous polynomial. The full polynomial of **every** order at least two can be recovered from the same record. Formulas (2) and (3) concern the error-free readings. The procedure for recovering moments on the selected intervals also allows the stated errors.

In physical units the error tolerance for the ordinary mean on interval $j$ is $O(\eta_j/\sqrt{t_j})$. Thus one can choose the family to tolerate any preassigned rate $o(t_j^{-1/2})$, including bounded errors. For every sufficiently small map into $H^{1/2}$, the readings (1) tend to zero for every fixed law. Hence errors of order $O(t_j^{-1/2})$ in the ordinary averages permit no such identification in general. The choice of the family depends on the prescribed rate.

**Theorem 2.** The inclusion in (2) holds for every small family satisfying the equal-spectrum condition above. It also holds for any single finite signed combination of inputs from an arbitrary small bounded map into $H^{1/2}$. In both assertions it suffices that $M_k^\nu=0$ for $2\le k<m$. The same upper bound holds with $|R_j(\nu)|$ replaced by

$$
\sup_{t_j\le t\le2t_j,\ z\in\mathbb R^3}
\sqrt{t}\left|\int_B u_{x,3}(t,z)\,d\nu(x)\right| .
\tag{4}
$$

The equality of spectra in Theorem 1 therefore coexists with simultaneous sharpness at every order for the entire vertical field. For instance on one parameter line the signed finite difference of order $m$ at $m+1$ equally spaced distinct points in the ball annihilates every polynomial of degree below $m$ and has nonzero $m$th moment. Normalizing its positive and negative parts gives two probability laws exhibiting the threshold at that order.

Finally the short-time inverse theorem is compatible with imposing any countable family of finite-coordinate homogeneous quadratic equations by the long-time condition $u_{x,3}(t,0)=O(t^{-2})$. Section 8 proves this additional statement. Section 10 shows that an exact mean record on any fixed positive time interval also determines the law, with continuous inverse for distributions on the weak parameter ball.

## 2. Estimates on dyadic time intervals

Write $H_t=e^{t\Delta}$ and

$$
\mathcal B(v,w)(t)=\int_0^t K_{t-s}*(v\otimes w)(s)\,ds,\qquad
K_b*=-H_b\mathbb P\operatorname{div},
$$

where $\mathbb P$ is the Leray projection. The bound $|K_b(z)|\le C(\sqrt b+|z|)^{-4}$ follows from the first derivative of the Gaussian and the integral of its third derivatives from $b$ to infinity.

For clarity about solutions, one small-data proof uses the frequency envelope $\sup_{t>0}e^{\sqrt t|\xi|}|\widehat u(t,\xi)|$. The bilinear envelope is bounded by $C|\xi|^{-1}$ times convolution of the input envelopes. Indeed the exponential in excess of the two input weights is bounded by $e^{\sqrt{t-s}|\xi|}$ and absorbed in half of the heat decay. In the $L^2$ norm with weight $|\xi|^{1/2}$ use $\dot H^{1/2}\hookrightarrow L^3$ and its dual on the product of the inverse transforms of the envelopes. In ordinary $L^2$ use $L^2\cdot L^3\subset L^{6/5}\hookrightarrow\dot H^{-1}$. This gives a contraction of the forward Picard iteration $u=H_t f+\mathcal B(u,u)$ for small $H^{1/2}$ data, with positive-time smoothing and bounded continuous $H^{1/2}$ evolution. Continuity at zero follows by dominated convergence in the iterates. We will also use bounds that depend only on the homogeneous norm.

Take $p=8$, $\gamma=(1-3/p)/2$, and let $j$ range over all integers in the estimates below. Set

$$
X_j(v)=\sup_{t_j\le t\le2t_j}t^\gamma\|v(t)\|_p,
\qquad
Y_j(v)=\sup_{t_j\le t\le2t_j}\sqrt t\|v(t)\|_\infty .
$$

For the sharp Fourier shell $\Delta_l$ at $2^l\le|\xi|<2^{l+1}$ put $d_l(f)=2^{l/2}\|\Delta_l f\|_2$. There are constants $C,c>0$ such that

$$
X_j(H_\cdot f)+Y_j(H_\cdot f)
\le C\sum_l 2^{-c|2l-j|}d_l(f).
\tag{5}
$$

Indeed for the $p$ estimate the factor on each shell is bounded by $C(2^l\sqrt{t_j})^{1-3/p}e^{-t_j2^{2l}}$ by Fourier support and heat decay. The uniform estimate uses exponent one. The right side has $\ell^2$ norm at most $C\|f\|_{\dot H^{1/2}}$.

The bilinear estimate we need is

$$
X_j(\mathcal B(v,w))+Y_j(\mathcal B(v,w))
\le C\sum_{k\ge j}2^{-(k-j)3/p} X_k(v)X_k(w).
\tag{6}
$$

For the outputs $L^p,L^\infty$ the costs on a product in $L^{p/2}$ are respectively $C(t-s)^{-1/2-3/(2p)}$ and $C(t-s)^{-1/2-3/p}$ by the kernel bound. Both singularities are integrable. For $s\asymp t$ use $s^{-2\gamma}$ with the two input bounds. At $k\ge j+2$ one has $s\le t/2$, giving the displayed decay since $1-2\gamma=3/p$.

Thus the small solution is also obtained by contraction in $\sup_j X_j$, for small homogeneous norm, with $Y_j$ controlled by substitution. The common iterates agree with the preceding solution where both constructions apply. Write $U_k(f)$ for the homogeneous term of degree $k$,

$$
U_1=H_\cdot f,\qquad U_k=\sum_{a=1}^{k-1}\mathcal B(U_a,U_{k-a}).
\tag{7}
$$

The series converges for small homogeneous norm in both uniform sequence norms by the scalar quadratic majorant of (6), or by the bound $4^{k-1}$ on the number of ordered binary trees. These terms are continuous homogeneous polynomials, including after evaluation at any positive time and spatial point. This expansion is used to prove facts about the solution at the given input. The measurement does not take derivatives in the input.

We record a consequence for two small data $f,g$. From (6) and the identity for a difference of bilinear terms,

$$
Y_j(u_f-u_g)\le C\sum_l 2^{-c'|2l-j|}d_l(f-g)
\tag{8}
$$

for some $c'>0$. Indeed the difference in $X$ is bounded by (5) plus convolution of that difference against $C\epsilon\,2^{-3h/p}$ on $h\ge0$, where $\epsilon$ bounds both solutions in $X$. For $0<c'<\min(c,3/p)$ the kernel has norm below $1/2$ in $\ell^1$ with weight $2^{c'h}$ by choosing $\epsilon$ small. Iterating the inequality and using the triangle inequality in the exponent proves (8) after one more substitution for $Y$.

## 3. Why the exponent is $2/m$

Suppose there is a common square summable majorant for $d_l(Lx)$ on the input set in question. For equal spectra this is the sequence for any one unit vector. For a finite set of inputs take the maximum of their sequences. The majorant need not have small norm in the latter case.

For fields indexed by the inputs take the supremum over inputs in each $X_j,Y_j$. The sequences for $U_1$ lie in $\ell^2$ by (5), as do those for $u$ by (8) with $g=0$ and the identical estimate for $X$. For any $a,b>0$, (6) takes sequences in $\ell^{2/a},\ell^{2/b}$ to $\ell^{2/(a+b)}$. Hölder gives the product estimate. For convolution with the geometric kernel at exponents $q<1$, use $(\sum h_i)^q\le\sum h_i^q$ for nonnegative summands.

Consequently $U_a$ has sequences in $\ell^{2/a}$ by induction. The same is true for the remainder $D_a=u-\sum_{k<a}U_k$. Start with $D_1=u$. For $a\ge2$ the exact identity is

$$
D_a=\mathcal B(D_{a-1},u)+\sum_{k=1}^{a-2}\mathcal B(U_k,D_{a-k}).
$$

This gives the assertion directly, without summing series of quasi-norms.

If $M_k^\nu$ vanishes, all products of $k$ linear functionals integrate to zero by polarization. Thus every continuous homogeneous polynomial of degree $k$ integrates to zero on $B$. Indeed first compose with the first $N$ coordinate projection, then use dominated convergence. Since $U_1$ is horizontal, the mean vertical field under the assumptions of Theorem 2 therefore comes entirely from $D_m$. The common majorant for its $Y$ sequence proves (4) after multiplication by the total variation of $\nu$. This proves Theorem 2.

For arbitrary small $L$ and any finite signed law the vertical bound is at least summable with exponent one, even without a common shell majorant. Apply the $D_2$ argument separately to each $x$, using (5)–(8) to bound the $\ell^1$ cost by $C\|Lx\|_{\dot H^{1/2}}^2$, then integrate the nonnegative bounds. In particular $R_j(\nu)\to0$ as claimed.

## 4. A single horizontal field producing every nonlinear order

We prove that a real horizontal solenoidal Schwartz field $h$ with Fourier support strictly in $1<|\xi|<2$ can have

$$
c_m(\chi)=\int_1^2\int U_m(h)_3(s,y)\,d\chi(y)\,ds\ne0
\qquad(m\ge2)
\tag{9}
$$

simultaneously for all the prescribed sensors. Moreover we may restrict the Fourier support to a fixed pair of opposite closed balls inside the annulus, away from the vertical axis and contained in $|\xi_3|<|\xi|/2$. Take the balls with nonempty interiors.

The point is that Galilean transport of a quadratic pressure signal detects every higher coefficient. First allow finite sums of complex plane waves. Only the finite recurrence (7) is needed here. For $k\in\mathbb R^3$ put $b(k)=(-k_2,k_1,0)$. Take two inputs $b(k)e^{ik\cdot y}$ and $b(l)e^{il\cdot y}$ with independent scalar parameters. Choose horizontal projections of $k,l$ nonparallel, with $K=k+l$ having $K_3\ne0$. Choose them sufficiently small that $\int e^{iK\cdot y}\,d\chi(y)\ne0$, possible by continuity at zero. The vertical coefficient of the product of their parameters at degree two is a nonzero constant times

$$
e^{iK\cdot y}\int_0^s e^{-(s-a)|K|^2-a(|k|^2+|l|^2)}\,da .
\tag{10}
$$

Indeed the free inputs have zero vertical component and the pressure correction has multiplier proportional to $iK_3(b(k)\cdot K)(b(l)\cdot K)/|K|^2\ne0$. The two orders add.

Include a constant horizontal velocity $r c$ with $c\cdot K\ne0$. At the level of formal coefficients the solution is transported by $y\mapsto y-rsc$ and has $rc$ added back. This follows by substitution in the equation and uniqueness of each inhomogeneous heat coefficient with prescribed initial value. Equivalently the constant input contributes just the transport operator $-rc\cdot\nabla$ on nonconstant solenoidal modes. Therefore the coefficient with one occurrence of each wave and $m-2$ occurrences of the constant is (10) times the same nonzero constant and

$$
\frac{(-is\,c\cdot K)^{m-2}}{(m-2)!}.
$$

Spatial averaging and then integration over $1\le s\le2$ preserve nonvanishing. The spatial factor is nonzero by choice and all the time dependence after removing constant phases is strictly positive.

We justify transferring this calculation to the specified annulus. For $m$ independently labeled plane waves with frequencies $k_i$ and polarizations $b(k_i)$ consider the averaged coefficient in which each label occurs once. As a function of the frequencies, it is continuous, including at vanishing partial sums. At a vertex of (7) the projected derivative multiplier extends continuously by zero at output frequency zero, since it is bounded by a constant times the frequency magnitude. The coefficient is real analytic away from the finite union of subspaces

$$
\sum_{i\in A}k_i=0,\qquad \varnothing\ne A\subset\{1,\ldots,m\}.
$$

This follows from the finite tree integrals over bounded time ranges with analytic multipliers there and the entire Fourier transform of the compactly supported sensor. The complement is connected since each subspace has codimension three. For example two points can be joined by two segments through a generic third point, avoiding every subspace.

Choose a horizontal vector $q$ with $b(q)=c$. Replace each constant by the wave at $\epsilon q$ polarized by $b(\epsilon q)/\epsilon$. As $\epsilon\to0$ the labeled coefficient converges to the preceding nonzero coefficient times $(m-2)!$, by continuity in both frequencies and polarizations. Scaling these polarizations back preserves nonvanishing for small positive $\epsilon$. Hence the analytic function is not identically zero on the connected complement. It cannot vanish throughout the product of the interiors of the chosen balls. Localize each Fourier input to a narrow smooth bump there, with integral one and polarization $b(\xi)$. The labeled coefficient converges to its nonzero plane-wave value, up to Fourier convention constants, by continuity and the finite integrals. In particular the polynomial (9) is nonzero on the complex profile space.

The pair of balls is invariant under sign, so every complex profile splits into real-field profiles by the involution $F(\xi)\mapsto\overline{F(-\xi)}$. If the polynomial vanished on all real fields it would vanish on the complexification by polarization. Thus each of (9) is a nonzero continuous polynomial on the real Fréchet space of smooth horizontal solenoidal Fourier profiles supported on this pair of closed balls and satisfying reality. Its nonvanishing set is open dense, by restriction to lines. Baire's theorem for the countable family of orders and sensors gives one $h$ as asserted.

## 5. A frequency shell carrying one projection of the input

Choose a countable dense sequence $(e_i)$ on the unit sphere. These are directions to be tested, with no orthogonality required. For each $n\ge1$ put $i(n)=1+v_2(n)$, where $v_2$ is the exponent of two dividing a positive integer. Thus each index occurs on an arithmetic progression of positive density. Set

$$
a_n=\frac{\epsilon}{\sqrt{n+1}\log(n+2)},\qquad
\delta_n=2^{-n}a_n^n,
\tag{11}
$$

with $\epsilon>0$ sufficiently small and $a_n<1$. These amplitudes lie in $\ell^2$, but on each indicated progression their powers of any positive order below two have divergent sum.

At unit frequency we want the profile $\langle x,e_{i(n)}\rangle h$. We restore the missing angular energy in directions that have negligible effect near the sensor. Let $\tau(r)$ be the angular $L^2$ norm of $\widehat h$ on the sphere of radius $r$. Choose a real-linear isometry $J_M$ from $E$ into horizontal solenoidal angular profiles supported in $1/2<|\xi_3|/|\xi|<3/4$, all with absolute azimuthal orders at least $M$ in the tangential frame. Concretely, in coordinates $p=\xi_3/|\xi|$ and horizontal azimuth $\theta$, use a fixed smooth even bump of $p$ supported in this region times

$$
\cos(k\theta)(-\sin\theta,\cos\theta,0)
$$

with distinct odd positive integers $k\ge M$, normalizing in angular $L^2$. These are real and even under frequency reversal, so the Fourier reality condition holds. Put $e=e_{i(n)}$ and define

$$
\widehat{F_{n,M}(x)}(r\vartheta)
=\langle x,e\rangle\widehat h(r\vartheta)+
\tau(r)\big[J_M(x-\langle x,e\rangle e)\big](\vartheta).
\tag{12}
$$

The two angular supports are disjoint. Thus the angular norm is exactly $\tau(r)\|x\|$ and the homogeneous $H^{1/2}$ norm is bounded independently of $n,M$ on the unit ball.

As $M\to\infty$, for the data $a_nF_{n,M}(x)$ at fixed $n$, the corresponding solution converges on bounded spatial sets through times $1\le s\le2$ to the solution from $a_n\langle x,e\rangle h$, uniformly in unit-ball inputs. Here are details to account for nonlinear interactions of the added modes. Their free heat evolutions, also at time zero and with any fixed number of spatial derivatives, tend uniformly to zero on bounded sets for $0\le s\le2$. Integrating by parts $N$ times against the $k$th azimuthal oscillation on the bounded annulus costs at most $C k^{-N}$ on such sets. Sum by Cauchy–Schwarz, using $\sum_{k\ge M}k^{-2N}\to0$. The global uniform norm of all free fields is $O(a_n)$ by Fourier support. The forward iterates contract on $[0,2]$ in uniform norm for small $\epsilon$ since the kernel costs $C(s-a)^{-1/2}$. Local uniform convergence of bounded factors passes through each bilinear integral by first truncating its spatial tail, which costs $O(1/R)$ outside radius $R$ by the kernel bound. Approximating both solutions by the same finite number of iterates proves the convergence, uniformly for the indicated inputs. Thus even interactions which return high azimuthal orders to low ones do not spoil the approximation.

## 6. Selecting one sequence of times for all orders

Write $S_\lambda f(z)=\lambda f(\lambda z)$ for the Navier–Stokes scaling. This preserves the homogeneous $H^{1/2}$ norm. Take

$$
Lx=L_{\rm low}x+\sum_{n\ge1}a_n S_{\lambda_n}F_{n,M_n}(x),
\qquad \lambda_n=2^{l_n},\qquad j_n=2l_n ,
\tag{13}
$$

with $l_n$ strictly increasing positive integers. We may take $L_{\rm low}=0$ or use the small low-frequency family of §8 with support $|\xi|\le1$ and the same angular norm property. The higher shells are disjoint. Since $S_\lambda$ acts on Fourier profiles by $\lambda^{-2}\widehat f(\xi/\lambda)$, (12) gives the radial spectrum assertion exactly, and the norm of the series into $H^{1/2}$ is at most $C(\sum_n a_n^2)^{1/2}$. Choose $\epsilon$ and the low-frequency bound small enough for §§2 and 5. The scalar in the $L^2$ isometry is positive since $h\ne0$.

Choose $l_n$ successively so that $\eta_{2l_n}\le\delta_n$, $\lambda_n a_n^n\ge n$, and all other shells together cost at most $\delta_n$ in (8) at $j_n$. Explicitly require the low-frequency part to cost at most $\delta_n/2$, possible by (8) and Cauchy–Schwarz on $l\le0$. For each distinct $n,k$ require

$$
C_h\max(a_n,a_k)\,2^{-2c'|l_n-l_k|}
\le 2^{-n-k-1}\min(\delta_n,\delta_k),
$$

where $C_h$ absorbs the constants in (8) and (12). At a new step only finitely many inequalities refer to earlier indices. Future indices enforce the rest. This compares the **full solution** at each interval with the one using only its designated shell, uniformly in space and the input.

After selecting $\lambda_n$, take $M_n$ so large that §5 gives solution error at most $\delta_n$ at unit scale on $[1,2]$ throughout the supports of the first $n$ sensors, including the point sensor. Use the whole list if shorter. Also require that the added profile of (12), with the scaling and coefficient in (13), be bounded by $2^{-n}$ in all spatial derivatives through order $n$ on $|z|\le n$, uniformly in the input. This uses the same integration by parts at time zero on a finite, possibly very large, rescaled ball. The remaining high-frequency terms are dilates of the Schwartz field $h$, so their series converges with all derivatives locally off zero by rapid decay and geometric growth of the scales. The low-frequency part is smooth by bounded Fourier support.

By scaling the solution from the designated shell back to unit frequencies, the reading at $j_n$ becomes the integral from one to two against $\chi$ in the rescaled variables. Indeed time contributes $\lambda_n^{-2}$, velocity $\lambda_n$ and the prefactor in (1) another $\lambda_n$. Thus for each fixed sensor, uniformly on the input ball for all sufficiently large $n$,

$$
R_{j_n}(x)
=\sum_{k\ge2}c_k(\chi)\,a_n^k\langle x,e_{i(n)}\rangle^k
+O(\delta_n).
\tag{14}
$$

Here (7) gives the convergent series for the pure profile at unit frequency, with first term zero by horizontality. The coefficients are bounded by a fixed exponential in $k$ by §2, independently of the sensor. The truncation after any fixed $m$ costs $O_m(a_n^{m+1})$, and $\delta_n=o(a_n^m)$ for every fixed $m$. Formula (14) uses one actual fluid family at its assigned amplitude.

## 7. Recovery and exact summability

Integrate (14) against a finite signed measure $\nu$. The series can be integrated absolutely and the error is bounded by $C\|\nu\|_{\rm TV}\delta_n$. Fix $i$ and take the progression $i(n)=i$. Dividing the reading by $a_n^2$ and taking the limit gives $c_2(\chi)M_2^\nu(e_i)$. Once the orders below $m$ have been obtained at this direction, use

$$
M_m^\nu(e_i)
=\lim_{\substack{n\to\infty\\i(n)=i}}
\frac{R_{j_n}(\nu)-\displaystyle\sum_{k=2}^{m-1}c_k(\chi)a_n^k M_k^\nu(e_i)}
{c_m(\chi)a_n^m}.
\tag{15}
$$

Nonvanishing in (9) and the error bounds prove the formula, also when each reading on the right has an arbitrary error bounded by a fixed multiple of $\eta_{j_n}$. Continuity and homogeneity determine the polynomials from these values on a dense set.

If all these polynomials vanish for a signed measure then every monomial of degree at least two has integral zero by polarization. Degree one also has integral zero. On $[-1,1]$ the polynomials $t(1-(1-t^2)^N)$ converge uniformly to $t$ and their lowest degree is three. Apply this to unit linear functionals. Subtract $\nu(B)\delta_0$ to remove the constant. Every finite-coordinate marginal now annihilates all polynomials and hence is zero by polynomial density on its compact ball. Coordinate projections generate the norm Borel sets of the separable Hilbert ball, so the measure itself after subtraction is zero. Conversely $x=0$ always has zero record. For probabilities the mass is known, proving identifiability.

If $m$ is the first nonzero order among $k\ge2$, (14) gives

$$
a_n^{-m}R_{j_n}(\nu)=c_m(\chi)M_m^\nu(e_{i(n)})+o(1).
$$

Recurrence and density give (3). Choose a progression on which this limiting value is nonzero. There $|R_{j_n}(\nu)|\ge c\,a_n^m$ eventually for some $c>0$. By (11) the sum of its $q$th powers diverges for every $mq<2$. Together with §3 this proves (2). On the same progression the absolute difference of ordinary averages is at least $c\lambda_n a_n^m$, tending to infinity by the scale choice. This distinction survives every uniformly bounded error in the ordinary signal. The recovery uses infinitely many intervals and gives no finite bound on the time resolution required for a specified inference.

## 8. An independent long-time constraint

Given any countable family $P_i$ of homogeneous real quadratics each involving finitely many coordinates, one can require in addition to Theorem 1 that

$$
u_{x,3}(t,0)=O(t^{-2})\quad(t\to\infty)
\quad\Longleftrightarrow\quad
P_i(x)=0\ \text{for every }i .
\tag{16}
$$

Use the [periodic quadratic theorem, §§1–4](../OneCubicAndOneSensor/Sensor.md) for $L_{\rm low}$ in (13). Its data are horizontal solenoidal fields supported in Fourier space on the unit ball, with angular norm $\kappa r^{-6/5}\|x\|$ for arbitrarily small $\kappa$. Their vertical reading is $t^{-13/10}$ times a continuous periodic function of $\log t$, plus $O(t^{-2})$. Its Fourier coefficients at the assigned positive frequencies are nonzero multipliers of the prescribed $P_i(x)$, with no other contributions except the conjugates. Thus (16) holds for the low-frequency solution. We must check that adjoining the high frequencies preserves the error, since the higher-order identifiability explicitly breaks the sign symmetry of that construction.

Let $u,\widetilde u$ be the full and low-frequency solutions, and $v,\widetilde v$ their free heat evolutions. Both solutions have small bounded $L^2$ norms by §2. Define the late norm

$$
\|w\|_{Z_\alpha}=\sup_{t\ge1}t^\alpha
\left(\|w(t)\|_2+t^{3/4}\|w(t)\|_\infty\right).
$$

Put $a=3/20$ and $b=5/4$. Both free fields are small in $Z_a$ by radial integration at low frequencies and exponential decay on the high shells. The difference $v-\widetilde v$ is small in $Z_b$ by the spectral gap.

For either solution the part of the mild integral from $0<s<1$, evaluated at $t\ge1$, is small in $Z_b$. At $t\ge2$ use the $L^1$ product bound from the two $L^2$ norms and kernel bounds $Ct^{-5/4}$ and $Ct^{-2}$. At $1\le t\le2$ split at $s=1/2$ and use the bounded positive-time uniform norms from §2 on the later portion with the integrable $L^1$ kernel. Denote the remaining bilinear operator with $s\ge1$ by $\mathcal B_+$.

We have bounded maps

$$
\mathcal B_+: Z_a\times Z_a\to Z_a,\qquad
\mathcal B_+: Z_a\times Z_b\to Z_b,
$$

also in the reversed order. At $t\ge2$ the early half of the integral uses the same kernel bounds with cost $\int_1^{t/2}s^{-2a}\,ds\le Ct^{1-2a}$ in the first case and a bounded integral in the second since $a+b>1$. On the later half place one factor in uniform norm and one in the output norm and integrate $C(t-s)^{-1/2}$. The resulting decay exponent for the $L^2$ norm is the sum of the two indices plus $1/4$, and for the uniform norm another $3/4$ higher. On $[1,2]$ only the later estimate is needed.

Contraction with the known early sources puts both solutions in a small ball of $Z_a$. They agree with the original solutions by uniqueness on compact positive-time intervals, using the integrable kernel on successive short intervals. The difference $w=u-\widetilde u$ solves

$$
w=(v-\widetilde v)+\text{difference of early sources}
+\mathcal B_+(w,u)+\mathcal B_+(\widetilde u,w).
$$

The source belongs to $Z_b$ and the linear part has norm less than one both there and in $Z_a$. Uniqueness in $Z_a$ therefore puts $w$ in $Z_b$. This proves a uniform $O(t^{-2})$ change in the velocity, hence (16), without any symmetry assumption on the added fields.

## 9. Why the common spectrum matters for unrestricted mixtures

The distinction in Theorem 2 between general laws and finite signed combinations is sharp. For every $m\ge3$ one can find a small bounded map into $H^{1/2}$ and two probability laws matching all moments below $m$ for which the difference sequence in (1) belongs to no $\ell^q$ with $0<q<1$. Here the map need not have equal radial spectra. The exponent one proved at the end of §3 is thus optimal without an additional hypothesis on the family.

Take the point sensor, the field $h$ of §4, and a signed measure $\sigma$ on $[0,1]$ equal to a nonzero difference of order $m$ as in §1, normalized so its positive and negative masses are both one. Define

$$
F(s)=\int_0^1\int_s^{2s}
u_{\epsilon t h,3}(a,0)\,\frac{da}{\sqrt s}\,d\sigma(t),
$$

where the subscript $\epsilon t h$ here specifies the initial **field**. For a sufficiently small fixed $\epsilon>0$ we have $F(1)\ne0$, since the first nonzero coefficient is $c_m(\delta_0)\epsilon^m\int t^m\,d\sigma(t)$. Also $F(2^{2k})\to0$ as $|k|\to\infty$ by the two-sided dyadic summability of §3 for this finite signed combination.

With $(b_i)$ the standard orthonormal basis put $Lb_i=\epsilon S_{2^{l_i}}h$ for increasing integers $l_i$. This is bounded and small by disjoint shells. Let $p_i$ be positive weights proportional to $1/((i+1)\log^2(i+2))$ normalized to sum to one. Take the signed difference of laws obtained by mixing the images of the two parts of $\sigma$ under $t\mapsto t b_i$ with these weights. Its lower moments agree. By scaling, its reading at $j=2l_i$ is

$$
\sum_k p_k F(2^{2(l_k-l_i)}).
$$

Select $l_i$ successively so that for all $i\ne k$ both values $|F(2^{\pm2(l_k-l_i)})|$ are below $2^{-i-k-1}|F(1)|\min(p_i,p_k)$. This is possible by the decay in both directions. The off-diagonal sum costs at most $p_i|F(1)|/2$. Thus the absolute readings dominate a fixed positive multiple of $p_i$ on this subsequence, as claimed.

## 10. Identification from a fixed positive time window

For the point sensor there is a further distinction between uniqueness and resolution. In Theorem 1 it suffices to know the **exact mean velocity on any fixed interval $[a,b]$ with $0<a<b$**. More precisely let $B_{\rm w}$ denote the parameter ball with its weak topology, and give probability measures on it the topology of weak convergence of measures. Then

$$
\mu\longmapsto
\left(t\mapsto\int u_{x,3}(t,0)\,d\mu(x)\right)\Big|_{[a,b]}
$$

is a homeomorphism onto its image in $C([a,b])$ with the uniform norm. The assertion holds for every such interval for the same map $L$.

Here are the analytic details. Decrease the smallness constant once to work in the fixed complex time sector $|\arg z|<\pi/4$. The Gaussian estimates give
$|K_z(y)|\le C(\sqrt{|z|}+|y|)^{-4}$ there. Indeed use the first derivative of the complex Gaussian and the integral of third derivatives at $z+r$ for real $r\ge0$, using $\operatorname{Re}(1/(z+r))\ge c/(|z|+r)$. Use the straight segment $s=\tau z$, $0<\tau<1$, in (7). Estimate (5) on each ray uses $\operatorname{Re} z\ge |z|/\sqrt2$, and (6) holds unchanged up to constants by the sector kernel estimate. Thus the series converges in the same norms uniformly over rays and unit-ball inputs.

Each coefficient is holomorphic at positive sector times in $L^p$ and after point evaluation in the heat formula. For the free term this follows by the heat multiplier. For higher terms integrate first over a compact subinterval of $0<\tau<1$, where the heat kernels are holomorphic in the Young norms and the products in $L^{p/2}$ by induction. The omitted ends tend to zero uniformly on compact subsets of the sector by the integrable bounds of (6), with factors $\tau^{-2\gamma}(1-\tau)^{-1/2-3/p}$ for point evaluation. Locally uniform convergence and integration against any fixed probability law preserve holomorphy. Hence exact agreement of the means on $[a,b]$, or even on a set with an accumulation point in $(0,\infty)$, yields agreement for all positive times by the identity theorem. Theorem 1 proves injectivity.

To check continuity, suppose $x_i\to x$ weakly in $B$. The free heat fields converge uniformly on compact subsets of positive space-time, since their point evaluations are linear functionals on the input space depending continuously in operator norm on positive time and position by the Gaussian kernel. This convergence passes through the finite recurrences (7). On a compact positive time interval discard the portions $s/t$ close to zero or one using the same uniform integrable bounds. On the remaining portion the spatial kernel can be truncated uniformly by its integrable tail and the positive-time uniform bounds on the factors. The resulting compact integrals preserve convergence. Uniform convergence of the series now gives continuity of $x\mapsto u_{x,3}(\cdot,0)$ into $C([a,b])$ on $B_{\rm w}$.

The ball $B_{\rm w}$ is compact metrizable by separability and reflexivity, and has the same Borel sets as the norm ball by coordinate generation. Its probability measures form a compact space for weak convergence. Their mean records depend continuously in uniform norm, since the continuous image of $B_{\rm w}$ is uniformly equicontinuous and convergence at a finite net of times suffices up to any prescribed tolerance. A continuous injection of this compact space into $C([a,b])$ is a homeomorphism onto its image.

This topology is essential. Point masses at successive orthonormal vectors have mean records tending uniformly to the zero record on $[a,b]$, since those vectors converge weakly to zero. Their supports stay at norm distance one from zero. Thus the positive-window inverse does not give uniform recovery in the strong parameter metric. The error allowance of Theorem 1 uses the short intervals approaching zero.
