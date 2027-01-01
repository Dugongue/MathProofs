# Exactly which relaxation spectra reveal a whole random trajectory?

A moving sensor normally reveals only the distribution of its current position at each time. These separate distributions need not determine even the joint law of starting point and constant velocity. For a superposition of decaying modes there is a sharp criterion for recovering the **entire random trajectory law**. The allowed decay rates must be linearly independent over the rationals.

This works for a continuum of rates, including random measures of amplitudes with a diffuse part. The rates can be unbounded. The paths need not be analytic at the initial instant. The same linear preparation works for all the admissible rate sets. For a fixed independent set we also obtain linear estimators of the law of the random measure itself from arbitrary clusters of exact samples.

## 1. Observation and classification

Use the weak closed unit ball $B$ of real $\ell^2$. A real linear map $L$ prepares horizontal solenoidal initial velocities on $\mathbb R^3$, sufficiently small in operator norm into $H^{1/2}$ and bounded into Fourier $L^2$ weighted by $e^{j|\xi|}$ for every positive integer $j$. Write $v_x(t,y)$ for the vertical velocity of the global unforced incompressible Navier–Stokes solution at viscosity one from $Lx$.

Fix a nonempty closed subset $K$ of $\mathbb R$ contained in $(0,\infty)$ and a continuous function $b:K\to S^2$. Let $M$ be a finite real signed measure on $K$. In a single trial the observation site at displayed time $t$ is

$$
Y(t)=z+\int_K b(r)e^{-rt}\,dM(r).
\tag{1}
$$

Thus $z$ is the limiting position. The unknowns are $(a,x,z,M)$, where $a>0$ is the clock speed, $x\in B$, and $z\in\mathbb R^3$. A law $\mu$ may be any finite signed Borel measure on these variables, with the weak star Borel structure from $C_0(K)^*$ on $M$, subject to the following bounds.

* Speeds lie in a compact positive interval.
* For some $\delta>0$, $\int (1+|z|)^{4+\delta}\,d|\mu|<\infty$.
* For some $p>1/2$ and positive $\kappa,H$, almost surely for $|\mu|$,

$$
\int_K e^{\kappa r^p}\,d|M|(r)\le H .
\tag{2}
$$

All bounds can be unknown. For compact $K$ the last requirement just bounds the variation of the random amplitude measure. In particular no bound on the number of active modes is needed. The recorded scalar and the target measure are

$$
V_\mu(t)=\int v_x(at,Y(t))\,d\mu,\qquad \mu^*=\mu|_{x\ne0}.
$$

**Theorem 1.** There is one $L$ such that for every $K,b$ above the following statements are equivalent.

1. Every finite set of distinct rates in $K$ is linearly independent over $\mathbb Q$.
2. For every sequence of positive times tending to zero the exact samples of $V_\mu$ determine $\mu^*$ for every admissible law.
3. Among probability laws at one fixed nonzero input and one fixed clock, even with only nonnegative amplitude measures, the whole record at positive times determines the law.

When condition 1 fails, two distinct laws as in condition 3 have identical distributions of $Y(t)$ at every time. They defeat every instantaneous mean observation of position. When it holds, one can require simultaneously for every $\mu^*\ne0$ that

$$
g_d=\left(\frac{|V_\mu^{(d)}(0)|}{(d!)^2}\right)^{1/d}
\longrightarrow 0,\qquad
\limsup_{d\to\infty}g_d/\epsilon_d=\infty
\tag{3}
$$

for any one prescribed positive sequence $\epsilon_d\to0$ chosen before $L$. Equal radial energy spectra on the unit input sphere and smallness in any finite list of the exponential norms are possible.

With $\epsilon_d\ge1/\log(d+2)$, among laws with $\mu^*\ne0$ the unordered simultaneous pairs $(F(t),F'(t))$ on **any infinite bounded set of distinct positive times** determine $\mu^*$ and the additive disturbance $h$ when $F=V_\mu+h$ and $h$ is real analytic near every nonnegative time. This follows by [Removing every timestamp, §2](../Clockless/Arcs.md) from (3) and positive-time analyticity. Indeed (1) is holomorphic on the right half-plane with the displacement from $z$ uniformly bounded on closed positive-time disks. Its imaginary part tends uniformly to zero at the real axis on compact positive intervals, by the uniform derivative bound there. The Fourier sector argument of [Unknown clocks and moving points, §2](../Clockless/Motion.md) therefore applies.

For example, consider anisotropic linear drag in three dimensions. With distinct prescribed rates $r_j>0$ take

$$
Y_j(t)=Y_j(0)+(1-e^{-r_jt})w_j/r_j,\qquad 1\le j\le3 .
$$

Use $K=\{r_1,r_2,r_3\}$, $b(r_j)=e_j$, $M(\{r_j\})=-w_j/r_j$ and $z_j=Y_j(0)+w_j/r_j$. The parameter change is invertible. Thus for arbitrary bounded three-dimensional starting velocities the entire joint law of clock, input, starting point and starting velocity off zero input is determined exactly when the three rates are rationally independent, with the stated position moment. A resonance defeats recovery even for smooth densities of the six position and velocity variables at fixed clock and input.

Independent compact perfect sets exist even in any prescribed open positive interval. Start with a closed interval inside it. Repeatedly choose two interior descendants per interval, disjoint with diameters tending to zero. At level $n$ require all nonzero integer linear forms on distinct level intervals with coefficients of modulus at most $n$ to stay nonzero throughout the corresponding boxes. This is possible by first choosing centers off finitely many hyperplanes and then taking small intervals. Any finite tuple of distinct limit points eventually lies in distinct intervals, which proves independence. Taking $b$ constant already gives full recovery for motions on a line. The unknown measure in (1) can then describe a continuous distribution of relaxation times in each trial.

## 2. Fluid separation for paths specified by their derivatives

We prove the analytic input to Theorem 1. Abbreviate [A linear preparation for clocks with interval support](../IndependentTraces/Clocks.md) by C, [Free motion in three dimensions](../Instant/Motion.md) by F and [An unknown continuum of clock speeds](../Clockless/Speed.md) by S. We use the spatial estimates and pressure interaction of C, §§3–6 and the finite differences in the packet lengths of F, §§2–5. We give the changes for nonlinear motion, in particular the estimates for derivative orders growing with the packet frequency.

Write a path as $y+B_0(t)$ with $B_0(0)=0$ and Taylor coefficients $u_j=B_0^{(j)}(0)/j!$. We only use the series formally. Assume

$$
|u_j|\le A^j(j!)^\theta\qquad (j\ge1),\qquad
A\ge1,\quad 0\le\theta<1 .
\tag{4}
$$

In this section $B_0$ denotes the displacement, distinct from the input ball $B$. Use the coefficients

$$
D_l(\zeta)=[t^l]\exp(i\zeta\cdot B_0(t)),\qquad D_0=1 .
$$

They depend on the individual path, with $D_l$ a polynomial in $\zeta$ of degree at most $l$.

Consider a finite signed measure of $(a,x,y,(u_j)_{j\ge1})$ with a compact positive clock range, a position moment of order $4+\delta$ in $y$, and common bounds (4). Denote by $J_d$ the formal derivative of order $d$ of $v_x(at,y+B_0(t))$ at zero. No convergence of the series for $B_0$ is needed here.

**Lemma 2.** One $L$ with the optional conditions of Theorem 1 works for all these measures and bounds. The normalized roots of $\left|\int J_d\,d\mu\right|$ as in (3) tend to zero. If their ratios to $\epsilon_d$ have finite limsup then, for every $l\ge0$, every $\zeta\in\mathbb R^3$ and every bounded Borel $H_0$,

$$
\int_{x\ne0} H_0(a,x)e^{i\zeta\cdot y}D_l(\zeta)\,d\mu=0 .
\tag{5}
$$

### Coefficient estimates

For $l\ge1$ the contribution of $q$ factors of $B_0$ to $D_l$ has absolute value at most

$$
C^l ((l-q)!)^\theta |\zeta|^q/q!,
\qquad 1\le q\le l.
\tag{6}
$$

Indeed in every composition $l=j_1+\cdots+j_q$ into positive parts, $\prod j_i!\le 2^l(l-q)!$ by $j_i\le 2^{j_i-1}$ and the multinomial inequality. There are at most $2^l$ compositions. The same estimate holds for the sum of absolute coefficients of the corresponding differential operator, dropping $|\zeta|^q$ and increasing $C$.

For any fixed entire preparation as above the formal derivatives, uniformly in the stated bounds, satisfy

$$
\sup |J_d|\le (d!)^2 c_d^d,\qquad c_d\to0 ,
\tag{7}
$$

and likewise with one more spatial derivative of $v_x$. To see this, the ordered tree bound of S, §2 gives for $s$ time and $q$ spatial derivatives at zero a bound

$$
C_R C^{s+q}(2s+q)! R^{-2s-q}
$$

for every $R\ge1$, with $C$ independent of $R$. In fact use $M_R$ of S and bound the terms with $k$ leaves by

$$
4^{k-1}\binom s{k-1}M_R^k
(2s+q-k+1)! R^{-2s-q+k-1}.
$$

The sum costs at most $M_R e^{4 R M_R}$ times the claimed factorial and power of $R$ since the factorial ratio absorbs $s^{k-1}$ for $k\le s+1$. The extra fixed derivative can be absorbed by increasing the Fourier weight by one before this estimate.

Put $s=d-l$. By (6) the contribution to the moving derivative costs the preceding bound times

$$
\frac{d!}{s!}\,a^s C^l((l-q)!)^\theta/q!
$$

including $l=q=0$. Using $(2s+q)!\le3^{2s+q}(s!)^2 q!$, division by $(d!)^2$ gives at most

$$
C_R C_1^d\, R^{-2s-q}
\frac{1}{q!\,((l-q)!)^{1-\theta}} .
$$

For $s\ge d/2$ take $R$ arbitrarily large. Otherwise at least one of $q,l-q$ is at least $d/4$ and factorial decay suffices. This proves (7), including the assertion on normalized roots.

## 3. The distant tests with nonlinear motion

Define $G_l$ like $J_l$ with $\partial_3 v_x$ in place of $v_x$. The tests C, (2)–(3), with these $J_d,G_l$, hold uniformly for (4). We justify each modification.

Keep the same profile choices, signs and centers of C, §§3–4. In the scaled spatial variable use

$$
\lambda y+\lambda B_0(\rho^2 s),\qquad \rho=1/\lambda .
$$

At derivative order $d\le C_0\lambda$ a final spatial differentiation of order $q$ coming from displacement order $l$ has coefficient cost bounded by

$$
\frac{d!}{(d-l)!} C^l ((l-q)!)^\theta
\lambda^{q-2l}/q!
\le C_2^l .
\tag{8}
$$

Here $d!/(d-l)!\le(C_0\lambda)^l$ and $((l-q)!)^\theta\le(C_0\lambda)^{\theta(l-q)}$. The spatial operators themselves have the same bounds as the final directional derivatives of C, §4. Thus summing the product-rule histories there still costs at most $\exp(C_3\lambda(1+\log(1+j)))$ for $j$ packet leaves. All tail replacements are performed at the base point $\lambda y$. The uniform error C, (7) retains its extra inverse power of the distance with the same position weight.

The constant forcing in C, (6) has no spatial dependence. Its local translation term is evaluated along the new path. Consequently C, (14) becomes

$$
P_m(as)-\rho^2 Q_m(as)\,\partial_3 v_x^0(a\rho^2 s,y+B_0(\rho^2s)).
$$

The discarded Taylor tail of that product satisfies exactly the estimate in C, §6 by (7) above. The background is likewise negligible. The remaining coefficients, normalization and price C, (3) are unchanged. Thus the induction in C, §9 gives a zero $(a,x)$ marginal off $x=0$ and, for every $l$,

$$
\int_{x\ne0} H_0(a,x) G_l\,d\mu=0 .
\tag{9}
$$

This deduction needs the simultaneous tests constructed below. It uses every sufficiently large clock power separately for each input degree, followed by division by a fixed power on a compact positive interval and polynomial approximation. No relation among the path coefficients is used.

## 4. The auxiliary position test

We now extend C, §7 at unit clock. At fixed $x\ne0$ let a finite signed measure on positions and coefficient sequences satisfying (4) annihilate all the derivatives with observation $\partial_3 v_x$. We show it annihilates $e^{i\zeta\cdot y}D_n(\zeta)$ for every $n,\zeta$. This requires uniform control of the higher path terms because Taylor series under (4) may have zero radius of convergence.

Retain in each derivative only displacement orders $l\ge n$, meaning the terms with the multiplier $D_l$ at the physical output frequency. Apply the packet and filter construction of F, §§2–5 at clock one. We recall the relevant notation. The scaled output frequency is $\xi$, the position phase is $e^{i\lambda\xi\cdot y}$ and the additional vertical derivative costs the multiplier $i\lambda\xi_3$. The real polynomial filter $p_\lambda$ has degree $O(\lambda)$ and coefficient sum at most $e^{C\lambda}$. Its input in the contour formula is $v$, with denominator $\prod_{i=1}^k(v+E_i)$ for the $k$ heat rates of an ordered tree. Take its $n$-fold primitive $P$ with zero integration constants and divide by $\rho^{2n}$, using $P=p_\lambda$ for $n=0$.

The exact contour numerator before the vertical derivative is now

$$
\sum_{l=n}^{\deg P}\rho^{2(l-n)}D_l(\lambda\xi)
\,p_\lambda^{(l-n)}(v).
\tag{10}
$$

Indeed the displacement factor in scaled time is $\sum_l \rho^{2l}D_l(\lambda\xi)s^l$. A factor $s^l$ in a derivative functional replaces $P$ by its $l$th derivative. This proves (10) directly, including coincident poles.

On any contour suppose $p_\lambda$ has modulus bounded by $M_\lambda$ on disks of fixed positive radius around the contour. The same argument applies to the difference from a constant. For $l\le C_0\lambda$ each term in (10) is bounded by

$$
M_\lambda\lambda^{2n} C^l
\sum_{q=0}^l
\left(\frac{|\xi|}{\lambda}\right)^q
\frac{((l-q)!)^{1+\theta}}{\lambda^{2(l-q)}} .
\tag{11}
$$

Use (6) and Cauchy's derivative estimate with $(l-n)!/q!\le 2^l(l-q)!$. The added $q=0$ covers $l=0$. For bounded $|\xi|$ the sum over $l$ costs at most $C_1 M_\lambda\lambda^{2n}$ because the ratio in the last factor is at most $(C_2\lambda^{-(1-\theta)})^{l-q}$. For $|\xi|\le C_3\lambda$ the sum costs at most $M_\lambda e^{C_4\lambda}$. All constants are uniform over (4).

Here are the consequences for the contour estimates in F, §5.

* With $j$ packet leaves and $k$ total leaves the output is bounded by $H_1 j+M_0 k/\lambda$, where $H_1,M_0$ bound the packet and background bands in their respective variables. The extra vertical multiplier is $O(k)$ since all nominal carriers are horizontal. On the thin contour about the negative rate interval one can use the coefficient bound on fixed disks, giving $M_\lambda\le\exp(C_5\lambda(1+\log(1+j)))$. Thus F, (10) holds without a velocity weight, by (11). With packet mass $h=e^{-\beta\lambda}$ the factors $h^j\lambda^{-(k-j)}$ discard large $j$ and then $k\ge\alpha\lambda$ for any fixed $\alpha>0$, as in F.
* For bounded $j>m$, where $m$ is the target input degree, take the thin contour and disks inside the tube of S, (5). The bound $M_\lambda\le C\exp(\beta(j-m)\lambda/2+O(k))$ of F still holds by reserving room for the disks. The polynomial cost in (11) leaves this range negligible. For $j\le m$ and sufficiently small $\alpha$ use the fixed small circles around the negative nominal rates, with the disks inside the replacement neighborhoods. The error in replacing the filter by its prescribed constant is $O(e^{-A_0\lambda})$ there, $A_0>m\beta+2$. Formula (11) for the difference makes the sum of these errors negligible compared with $h^m\rho^{m-1}$.
* For a constant replacement, (10) is **exactly** that constant times $D_n(\lambda\xi)$. This is a polynomial in the physical output of degree at most $n$, with bounded coefficients. Thus the large-tree estimate with the $m-1$ marked mergers in F applies with cost $O(\lambda^n)$ for this factor and $O(k)$ for the vertical derivative. After normalization the tail with $k>m+n$ is bounded by

$$
\lambda^n\sum_{k>m+n} C_6^k k^m \lambda^{-(k-m)}=o(1).
$$

* In the remaining finite set of tree sizes the cancellation in F, §§3–4 works term by term. Indeed $\rho^n D_n(\lambda\xi)$ is polynomial in $\rho$ and the signed carrier lengths when the leaf variables are fixed. The multiplier $i\lambda\xi_3$ is independent of those lengths. No new denominator in the lengths occurs. Use a common polynomial degree bound after clearing denominators for all monomials of degree at most $n$, and choose the difference order in F, §4 larger than this bound. The isolated pole of the balanced coefficient in F, §2 survives unchanged. The Taylor remainders are uniform by (4) and the finiteness of the monomial list.

At the two balanced outputs the multipliers converge to $i\zeta_3 D_n(\zeta)$ and its conjugate, respectively. For $\zeta_2\zeta_3\ne0$, both choices of phase therefore approximate the real and imaginary parts of

$$
\langle f,x\rangle^m i\zeta_3 e^{i\zeta\cdot y} D_n(\zeta)
$$

by the truncated derivatives, uniformly on bounded position balls with a common bound on all positions. This last bound follows as in F because the bump phase has modulus one and the multipliers are uniformly bounded at the balanced outputs.

Induct on $n$. The omitted terms integrate to zero by the lower orders since their output factors are $e^{i\zeta\cdot y}D_l(\zeta)$ times a fixed Fourier coefficient for the chosen input. Fourier moments justify the interchange. Use the approximations, take $f$ nonorthogonal to $x$, and apply dominated convergence followed by continuity in frequency. This proves the auxiliary assertion.

Use all the tests above and in §3 for countably many integer bounds $A$, exponents $\theta=1-1/j$, $j\ge1$, and the countable choices of C, §8. Each requirement uses only finitely many path coefficients in compact balls. The fixed-jet continuity and the angular completion estimates there apply uniformly, since for a fixed jet all coefficient polynomials are bounded under (4). The construction in that section yields a common $L$, with equal spectra if desired.

Finally disintegrate the restriction off $x=0$ over $(a,x)$ using total variation, as in C, §9. For almost every pair the signed conditional measure annihilates all the jets in (9). Dividing by $a^l$ reduces to unit clock with coefficients $a^{-j}u_j$, which obey another bound (4). The auxiliary assertion gives the vanishing integrals of $a^{-n}D_n(\zeta)$ with the position phase. Use a countable dense frequency set and continuity, then integrate back. This proves (5) and Lemma 2.

## 5. Separating the entire measure of modes

Take now (1) and (2). The starting point is $y=Y(0)$, differing from $z$ by at most $H$. For $j\ge1$,

$$
u_j=\frac{(-1)^j}{j!}\int r^j b(r)\,dM(r).
$$

These satisfy (4) with $\theta=\max(0,1/p-1)<1$, by maximizing $r^j e^{-\kappa r^p}$ and using $j!\ge(j/e)^j$. Each fixed derivative of the paths is uniformly bounded up to zero on the positive side, so differentiation of the actual record agrees with the formal jets by the uniform smoothness of the fluid and dominated convergence. If the limsup in (3) is finite, Lemma 2 implies that all derivatives at zero of

$$
\int H_0(a,x)e^{i\zeta\cdot Y(t)}\,d\mu^*
\tag{12}
$$

vanish, for every bounded Borel $H_0$ and every real $\zeta$.

Fix these tests. Define a complex measure $\Gamma$ on $[0,\infty)$ by summing over $n\ge0$ the pushforwards under $(r_1,\ldots,r_n)\mapsto\sum_j r_j$ of

$$
\frac{i^n}{n!}
\left(\prod_{j=1}^n \zeta\cdot b(r_j)\right)
\int H_0(a,x)e^{i\zeta\cdot z}\,dM^{\otimes n}(r_1,\ldots,r_n)\,d\mu^* .
\tag{13}
$$

Here the integral means the mixture of the indicated product measures against $\mu^*$, and the empty tuple gives a mass at zero. The series is absolutely convergent even in variation weighted by $e^{c\sqrt s}$ for any fixed $c>0$. Indeed $\sqrt{\sum r_j}\le\sum\sqrt{r_j}$ and $\int e^{c\sqrt r}\,d|M|$ is uniformly bounded by (2). The Laplace transform of $\Gamma$ is exactly (12) by the exponential series. Hence all power moments of $\Gamma$ vanish.

This implies $\Gamma=0$ even though the record of (12) need not be analytic at zero. Lift $\Gamma$ symmetrically by assigning equal mass to $\sqrt s$ and $-\sqrt s$. All moments of the lifted measure vanish and its Fourier transform is analytic in a strip by the weighted bound. Fourier uniqueness gives the claim.

Assume rational independence. On the disjoint union of the nondecreasing tuple spaces in $K^n$, including the empty tuple, the sum map is injective. It has a Borel inverse on its image. Indeed below each fixed sum bound the domain is compact because $K$ is closed and bounded away from zero, and there are only finitely many possible lengths there. Consequently each sorted measure in (13) is zero. The measures on ordered tuples are symmetric, so they too are zero by averaging any test over permutations.

For clarity the factor involving $\zeta$ in (13) cannot in general be divided out globally. On each bounded rate box let $\lambda_n$ be the finite positive mixture of $|M|^{\otimes n}$ against $|\mu^*|$. For Lebesgue almost every $\zeta$ the product in (13) is nonzero almost everywhere for $\lambda_n$, by Fubini since each $b(r)$ is a unit vector. Take countably many boxes. The unmultiplied mixture in (13) is dominated by $\|H_0\|_\infty\lambda_n$, so it vanishes for almost every $\zeta$. Pairing with bounded tests of the rates gives continuity in $\zeta$ by dominated convergence, hence vanishing for every $\zeta$.

Taking products of functions in $C_0(K)$ as rate tests now gives

$$
\int H_0(a,x)e^{i\zeta\cdot z}
\prod_{j=1}^n\left(\int_K f_j\,dM\right)d\mu^*=0
$$

for all $n$ including zero. These products span a dense algebra of continuous functions on the weak star compact variation ball of radius $H$, by Stone–Weierstrass. Fourier uniqueness in $z$ and product tests prove $\mu^*=0$. This proves (3) by contraposition. A nonzero difference off zero input has a first nonzero derivative and therefore strict sign for sufficiently small positive times. The union of the bounds on any two candidate laws can be accommodated by common bounds, reducing the exponent $p$ slightly if needed. This proves condition 2 from condition 1. Condition 2 implies condition 3 directly.

## 6. A resonance gives a physical ambiguity

Suppose distinct rates $r_1,\ldots,r_m$ admit a relation $k\cdot r=l\cdot r$ for distinct nonnegative integer vectors $k,l$. Restrict the amplitudes to $M=\sum_j u_j\delta_{r_j}$ with all $u_j>0$. For Fourier variables $(\xi,\eta)$ dual to $(z,u)$ put

$$
P(\xi,\eta)=
\eta^k\prod_j(\xi\cdot b(r_j))^{l_j}
-\eta^l\prod_j(\xi\cdot b(r_j))^{k_j}.
$$

This is a nonzero real homogeneous polynomial of positive degree. It vanishes whenever $\eta_j=e^{-r_j t}\xi\cdot b(r_j)$, at every time. Choose a real smooth function $g$ supported in a compact box strictly inside $\mathbb R^3\times(0,\infty)^m$ with $P(\partial_z,\partial_u)g$ nonzero. For example use a bump equal to one on an interior ball times a real exponential whose exponent vector is not a zero of $P$. The resulting derivative has integral zero, and its projection to $Y(t)$ vanishes by the Fourier identity just proved. Add and subtract sufficiently small multiples of this derivative from a smooth compactly supported probability density strictly positive on the box. This gives the desired two different laws with nonnegative amplitudes at one input and clock, disproving condition 3.

The distinction here is genuinely a distinction between laws of whole paths. For any fixed $K,b$ the full path of one trial determines $z$ by taking $t\to\infty$, and then $bM$ by uniqueness of the Laplace transform componentwise. For instance push forward by $r\mapsto e^{-r}$ and use polynomial approximation on $[0,1]$ with the values at nonnegative integers. Dotting with $b$ recovers $M$. On each weak star compact set given by (2), the map into the sequence of observations at nonnegative integer times is continuous in $M$ because the tails are uniformly small. Restrict also to a compact ball for $z$ to obtain a continuous injection of a compact space and thus a Borel inverse. Countable exhaustion suffices. The two laws above have different trajectory laws even though all their single-time distributions agree.

## 7. Linear reconstruction on the space of signed measures

Fix independent $K$ and the known direction function $b$. The unknown object to reconstruct is now a measure on

$$
\mathcal Z=(0,\infty)\times B\times\mathbb R^3\times C_0(K)^*.
$$

Use the sum of the ordinary distances on speed and position, a compatible metric on the weak ball, and on the last factor

$$
d(M,M')=\sum_{j\ge1}2^{-j}\min\left(1,\left|\int f_j\,d(M-M')\right|\right)
$$

for a norm dense sequence in the unit ball of $C_0(K)$. This induces the weak star topology on every bounded variation ball and the weak star Borel structure on the whole space, by exhaustion and the countable norm tests. Write $\|\cdot\|_{\rm BL}$ for the dual norm using real tests bounded by one with Lipschitz constant at most one.

**Theorem 3.** Choose $\epsilon_d=1/\log(d+2)$. There are integers $k_n$, windows $(0,\delta_n)$ with $\delta_n\to0$, and linear formulas

$$
\widehat\mu_n=\sum_{j=1}^{k_n}\big(V_\mu(t_j)+h(t_j)\big)
\Lambda_{n,j}(t_1,\ldots,t_{k_n})
$$

with finite signed atomic measure coefficients on $\mathcal Z$ supported off $x=0$. For every admissible $\mu$, uniformly over any distinct sample times in the window,

$$
\|\widehat\mu_n-\mu^*\|_{\rm BL}\to0,\qquad
\limsup_n\|\widehat\mu_n\|_{\rm TV}\le\|\mu^*\|_{\rm TV}.
$$

Here $h$ can be any unknown smooth disturbance on some $[0,\eta]$ with

$$
\sup_{[0,\eta]}|h^{(d)}|\le A^{d+1}(d!)^2/\log(d+2)^d,\qquad d\ge1 .
$$

The windows and sample counts are fixed before seeing the data or any of the unknown bounds. The result is existential and uses exact samples. There is no uniform stability assertion for arbitrary errors in their values.

We adapt [Linear recovery from arbitrary clusters of samples](../IndependentTraces/Recovery.md), §§2–3, to the larger state space. For $n\ge2$ take

$$
\mathcal M_n=\left\{M\,\colon\,\int_K \exp(r^{1/2+1/n}/n)\,d|M|(r)\le n\right\},
\qquad
E_n=[1/n,n]\times B\times\mathbb R^3\times\mathcal M_n.
$$

The variation constraint is weak star closed, by taking suprema against continuous compactly supported functions bounded by the weight, and it implies a variation bound. Thus $\mathcal M_n$ is compact. Every fixed law eventually lies in $E_n$ up to a null set, by (2) and direct comparison of the weights on $r\ge1$ and $r<1$. Moreover $\int W_n\,d|\mu|$ stays bounded for $W_n=(1+|z|)^{4+1/n}$.

The individual jets are continuous on $E_n$. The modal integrals in each fixed jet are weak star continuous there by cutoff at a large rate and uniform tail control from the weight. Weak continuity in $x$ is the Fourier kernel approximation in the cited recovery proof. The jets are bounded on $E_n$, and one further derivative is uniformly bounded on a common short interval by the smooth fluid bounds and (2). In the Banach space of continuous tests with $F/W_n\in C_0(E_n)$ and norm $\|F/W_n\|_\infty$, consider a bounded continuous test vanishing on $x=0$. Approximate it by $\sum_{d>n} c_d J_d$ with arbitrarily small error and arbitrarily small cost

$$
\sum |c_d| B_{nd},\qquad B_{nd}=(d!)^2(n/\log(d+2))^d .
$$

Indeed otherwise the pairs $(J_d,B_{nd}e_d)$ in the direct sum with $\ell^1$ have closed linear span missing the target paired with zero. Hahn–Banach and the representation of the dual of $C_0(E_n)$ give a signed measure $\sigma$ with $\int W_n\,d|\sigma|<\infty$ separating the target and satisfying $|\int J_d\,d\sigma|\le C' B_{nd}$ for all $d>n$. This contradicts (3), since the nonzero target pairing implies $\sigma^*\ne0$.

On $E_n$ take a continuous cutoff between zero and one supported on $|z|\le2n$ and input distance at least $1/n$ from zero, equal to one on $|z|\le n$ and input distance at least $2/n$. Partition it into finitely many nonnegative continuous tests supported within $1/n$ of chosen nonzero-input points in $E_n$, by compactness of the support. Use the preceding approximation on the tests with total error and cost each below $1/n$. Place each estimated integral as mass at its chosen point. Replace every derivative by $d!$ times a divided difference on the first $d+1$ nodes, using one more sample than the largest derivative order. Choose $\delta_n\le1/n$ so the total additional norm error is below $1/n$ by the mean value theorem for divided differences and the fixed next-derivative bounds. The disturbance in each substituted derivative costs at most $B_{nd}$ eventually because $d>n$.

Thus the total variation of the difference from the ideal atomic formula using the exact test integrals tends to zero uniformly. The ideal formula has variation at most $\|\mu^*\|_{\rm TV}$ by nonnegativity, and moving its retained mass costs at most $1/n$ per unit of variation on bounded Lipschitz tests. The omitted mass off zero input tends to zero by dominated convergence. This proves both assertions.
