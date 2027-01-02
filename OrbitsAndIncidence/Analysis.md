# Rotations allowing a tiling on a square grid

**Theorem.** Let $S\subset\mathbb R^2$ be measurable with $0<|S|<\infty$. The set of angles $\theta$ for which **some** subset of **some** square grid of orientation $\theta$ tiles the plane by translates of $S$ at level one almost everywhere is a countable union of closed nowhere dense sets. The grid spacing, offset and occupied sites may all depend on $\theta$. There is no periodicity assumption on the occupied sites.

For each fixed spacing the set of angles is itself closed and nowhere dense, even with the occupied sites free to vary. In particular, for any fixed grid subset it is impossible to tile over any nonempty open arc, or over any set dense in such an arc. The same category obstruction holds for an arbitrary Cartesian product of two translation sets on perpendicular axes with commensurable positive densities, even allowing both sets to vary with the angle.

Here orientation refers to the two grid axes, and angles are taken modulo $2\pi$. Tiling means that the sum of the translated indicators is one almost everywhere. The conclusion is about Baire category. A measure-zero conclusion under a further tail hypothesis is given in Section 6.

**Correction and ingredients.** In [the square-lattice argument](../PlanarSteinhaus/README.md), the invocation of first-moment divergence should be replaced by the argument below. The [available preprint of Kolountzakis and Wolff](https://eigen-space.org/ps/kw.pdf), Theorem 2 on p. 2, gives divergence for exponents $\alpha>\beta/(1-\beta)$ under disk discrepancy $O(r^\beta)$. In particular the exponent $46/27$ cited there is larger than one. We do **not** assume first-moment divergence. We prove that a certain avoidance relation gives finite moments of every order below two. This suffices with the actual exponent, and also deals with arc restrictions where the completed tiling has higher multiplicity.

The analytic inputs from the square-lattice argument are solely the estimates in its Sections 1–3, before any use of a tail selection. They are bounds for arbitrary annular functions and kernels. The product conclusion will use [periodicity on the line](../PeriodicConfigurations/Periodicity.md), specifically the level-one tiling assertion. We specify these dependencies to separate the use of analytic estimates from the tiling conclusions.

## 1. An avoidance theorem for measures dominated by the circular comb

Use the full rotational average $B$ of the nonzero points of $\mathbb Z^2$, with angular probability measure. Thus
$$
 B=\sum_{n\ge1}\frac{r(n)}{\pi}\delta(|x|^2-n),
 \qquad r(n)=\#\{j\in\mathbb Z^2:|j|^2=n\}.
$$
Write $B_t$ for its translate by $t$. Let $P$ be a positive measure with
$$
 P\le C B,\qquad
 \int \psi\,dP_t\longrightarrow d\int \psi\,dx
 \quad(|t|\to\infty)
 \tag{1}
$$
for some $d>0$ and every smooth compactly supported $\psi$. Let $f=1_S$.

**Avoidance theorem.** If $f+P*f=1$ almost everywhere, then
$$
 \int_S |x|^\alpha\,dx<\infty
 \qquad(0\le\alpha<2).
 \tag{2}
$$
Only the identity on an open window meeting $S$ in positive measure is required.

The point is that we will use Fourier estimates exclusively on $B$, even if $P$ is quite irregular. Choose a smooth compactly supported $\phi\ge0$ in the window with $\int\phi f>0$. Denote the dyadic pieces of $f$ by $f_A$ on $A\le |x|<2A$, with $A=1$ including the unit disk. Write $s_A=\|f_A\|_1=\|f_A\|_2^2$. On $S$ in the window $P*f_T=0$ almost everywhere by positivity. Hence
$$
 \int\phi(P*f_T)=\int\phi(P*f_T)(P*f).
 \tag{3}
$$
Our normalized test measures will have density $\phi(P*f_T)/s_T$.

### The two bounds on the full comb

For a pair of annuli of radii $R\ge\rho$ let $\omega_L(x)=L^2\omega(Lx)$ for an even nonnegative smooth unit-mass mollifier supported before scaling in the unit disk. Put
$$
 K_L(X,Y)=\int\phi(x)(\omega_L*B_Y)(x)\,dB_X(x)
$$
with $X$ the center in the outer annulus, $Y$ in the inner one. Ties are ordered consistently. On $h_R,h_\rho$ supported in those annuli define
$$
 D_L(h_R,h_\rho)=
 \int\phi(B*h_R)\big(B*h_\rho-\omega_L*B*h_\rho\big).
$$
Here and below the test measure $dx$ in integrals of functions is implicit. By estimates (3), (10) of [the square-lattice argument](../PlanarSteinhaus/README.md), for some $c,\eta>0$ and $p>1$ the choice
$$
 L_0=\begin{cases}
 R^{1+\eta}\rho & \rho<R^{1/5},\\
 R^{1-\eta}\rho & \rho\ge R^{1/5}
 \end{cases}
$$
has the following properties.
$$
 |D_{L_0}|\lesssim R^{-c}\sqrt{\rho/R}\,\|h_R\|_2\|h_\rho\|_2,
 \qquad
 K_{L_0}(X,Y)\le C+E_t(y),\quad
 \sup_t\|E_t\|_{L^p(dy)}<\infty.
 \tag{4}
$$
The second statement fixes one center $t$ in any sufficiently large annulus, writes $y$ for the other, and uses the prescribed ordering of $X,Y$. In the range $\rho<R^{1/5}$ one has $K_{L_0}\lesssim1$.

### First selection

Fix $0<e<\min(c,1/2)$, and set $b=1+e$. If $\sup_A A^b s_A=\infty$, there exist arbitrarily large $T$ with $T^b s_T\ge1$ and
$$
 s_A\le s_T
 \begin{cases}
 (T/A)^b & A\le T,\\
 (A/T)^{1/2} & A>T.
 \end{cases}
 \tag{5}
$$
Take unbounded record values of $A^bs_A$ at $A=T_0$ and then maximize $A^{-1/2}s_A$ over $A\ge T_0$. The maximum exists by summability. For $T_0\le A\le T$ the maximizing condition even gives $s_A\le s_T$. We will also use this selection with larger $b$.

Define
$$
 I_T(g)=s_T^{-1}\int\phi(P*f_T)(P*g),\qquad
 J_T(g)=s_T^{-1}\int\phi(B*f_T)(B*g).
$$
For nonnegative $g$ one has $I_T(g)\le C^2J_T(g)$. For $J_T(f_A)$ replace the inner-annulus factor by its mollification at $L_0$. By (4) and (5), the total normalized error is at most a constant times
$$
 \sum_{A\le T}T^{-c}(T/A)^{e/2}
 +\sum_{A>T}A^{-c}(T/A)^{1/4}=o(1).
$$
The smoothed integrals are averages of $K_{L_0}$ against $f_T(t)f_A(y)/s_T$. For $g_M=\sum_{A>M}f_A$, Hölder's inequality in (4) gives
$$
 \limsup_{T\to\infty} J_T(g_M)
 \lesssim \|g_M\|_1+\|g_M\|_1^{1-1/p}.
 \tag{6}
$$
For any fixed nonnegative $L^2$ function $h$ supported on one fixed annulus, the unsmoothed error in $J_T(h)$ is $O_h(T^{-c+e/2})$ by $s_T\ge T^{-b}$. Thus $\limsup J_T(h)\lesssim\|h\|_1$ by the separated bound.

It follows that
$$
 I_T(f)\longrightarrow d\int\phi(P*f).
 \tag{7}
$$
Indeed (1) gives the limit for smooth compactly supported $h$ in place of $f$, since $P*h$ is smooth. Approximate each of finitely many $f_A$ in $L^1$ by smooth functions supported inside its annulus. The preceding bound on $J_T$ applied to the absolute error gives convergence for the finite sum. The limiting integral is continuous for these approximations by local finiteness of $P$. The discarded tail is controlled by (6), and on the limiting side by monotone convergence. But the left side of (3) divided by $s_T$ tends to $d\int\phi$ by (1), in contradiction with (7). We have proved
$$
 s_A\lesssim A^{-1-e}.
 \tag{8}
$$

## 2. A second selection with finer smoothing

Fix $1+e<b<2$ and $0<\sigma<2-b$. Choose $\delta>0$ so small that $(b-1)\delta/2<c/2$. Keep $L_0$ when $\rho>R^{1-\delta}$, and otherwise put
$$
 L=R^{b+\sigma}\rho^{2-b},\qquad
 w=\rho/L=R^{-b-\sigma}\rho^{b-1}.
 \tag{9}
$$
We give the two estimates for this new range.

**Smoothing error.** For (9),
$$
 |D_L(h_R,h_\rho)|\lesssim_\epsilon
 R^\epsilon\frac{\rho}{\sqrt L}\|h_R\|_2\|h_\rho\|_2 .
 \tag{10}
$$
To see this use the first two band estimates of (4) in [the square-lattice argument](../PlanarSteinhaus/README.md). On a dyadic Fourier band $\lambda$ starting at 1 (including lower frequencies there), the operator norm of $h_A\mapsto\psi(B*h_A)$ followed by band restriction for a fixed smooth cutoff is at most
$$
 C_\epsilon A^\epsilon(1+A/\lambda)^{1/2}
    + C_N A(1+\lambda)^{-N}
 \quad(\lambda\le A^{100}),
 \qquad C A/\sqrt{\lambda}\quad(\lambda\ge1).
$$
The latter bound below $A$ follows from the former with $\epsilon<1/2$. Use $\phi$ for the first cutoff and one equal to one on a fixed neighborhood of its support for the second. The multiplier of the difference costs $O(\min(1,(\lambda/L)^2))$. For $\lambda\le R$ the two operator bounds, first at $R$ and second at $\rho$, give a total
$O_\epsilon((R^{3/2+\epsilon}+R)\rho/L^2)$.
For $R\le\lambda\le R^6$ the same choices give $O_\epsilon(R^\epsilon\rho/\sqrt L)$ by summing either side of $L$. Above $R^6$ the second bounds give $O(R^{-5}\rho)$. These imply (10) since $R\le L\le R^3$.

**Kernel estimate.** In (9), for $\rho\le R^{1-\delta}$,
$$
 K_L(X,Y)\lesssim_\epsilon
 R^\epsilon\left(1+\frac{\rho}{R\sqrt w}\right).
 \tag{11}
$$
For $\rho\le R^{1/10}$ the factor $R^\epsilon$ on the first term can be removed, retaining it on the second.

Here are details of the tangencies. Write $D=|X-Y|\asymp R$, $n(x)=|x-X|^2$, $m(x)=|x-Y|^2$. Up to constants we sum with weights $r(n)r(m)$ the terms
$$
 \frac1w\int_{|x|\le C_0}\delta(n(x)-n)\,
       1_{\{|m(x)-m|\le C_0w\}}\,dx
$$
over positive integers $n,m$. This follows by bounding the length of the $Y$-circle in a disk of radius $1/L$ by $O(1/L)$ and its radial density factor by $O(1/\rho)$. Relevant radii satisfy $\sqrt m\asymp\rho$, $\sqrt n\asymp R$. For bounded $\rho$ the comparison constants depend on the window.

With $m$ fixed, split distance $v$ to the line $XY$ into dyadic bands $v\asymp\gamma$ down to $\gamma_0=\sqrt w$ and a final band $v\le\gamma_0$. On $m(x)=s$ with $|s-m|\le C_0 w$ the derivative of $n(x)$ in arclength has absolute value $2Dv/\sqrt s$. Thus each nonfinal term is $O(1/(R\gamma))$ by change of variables, with at most two preimages at each pair of values. For $\gamma\le1$ the $n$ values lie within $O((R/\rho)\gamma^2)$ of one of $(D\pm\sqrt m)^2$, by the cosine formula and $w\le\gamma^2$. For $\gamma\ge1$ the available arclength is bounded and the $n$ values lie in boundedly many intervals of length $O((R/\rho)\gamma)$. Indeed one may project radially onto the $m$-circle, enlarging the disk by a bounded amount and changing $n(x)$ by $O(Rw/\rho)$. Only boundedly many dyadic bands above 1 meet the disk. In the final band the $n$ values lie in intervals of length $O(Rw/\rho)=O(1)$ at the tangent values. Each such term costs $O(1/(R\sqrt w))$ by the length $O(\sqrt w)$ on the $n$-circle in the final strip.

Use $r(n)\lesssim_\epsilon R^\epsilon$. Summing the interval lengths divided by $R\gamma$ gives $O(1/\rho)$ and summing the endpoint roundings costs $O(1/(R\sqrt w))$. Since $\sum_m r(m)\lesssim\rho$ on an annulus of fixed width, (11) follows. When $\rho\le R^{1/10}$, for $\gamma\ge R^{-1/10}$ each bounding interval can be taken of length at least a fixed multiple of $R^{7/10}$. The one-variable interval estimate of Section 2 of the square-lattice argument then bounds the sum of $r(n)$ by a constant times the length. On smaller bands the length contribution has an extra factor $R^{-1/10}$, absorbing the divisor loss with a sufficiently small exponent. This proves the refinement.

**Conclusion of the second selection.** Suppose $\sup_A A^b s_A=\infty$ and again choose (5). For $\rho>R^{1-\delta}$ the normalized error per pair before inserting the mass ratio contains
$$
 R^{-c}\sqrt{\rho/R}
 \le R^{-c/2}(\rho/R)^{b/2}.
$$
For (9), (10) with $\epsilon<\sigma/4$ gives the same bound with $c/2$ replaced by $\sigma/4$. Thus the total normalized error is $o(1)$ by (5), summing exactly as before. This applies also to a fixed $L^2$ input on a fixed annulus by $s_T\ge T^{-b}$.

For the tail sum $A>M$, pairs with $L_0$ retain (6). In (9) put $a=(2-b-\sigma)/2>0$. When $A\le T$, the kernel times the $y$ mass is bounded by
$$
 C_\epsilon R^\epsilon
 \left(\rho^{-1-e}+R^{-a}\rho^{-e-(b-1)/2}\right)
$$
by (8), (11). On $\rho\le R^{1/10}$ remove $R^\epsilon$ on the first term. On the other scales it can be absorbed into $\rho^{1/2}$ by choosing $\epsilon<1/20$. The second term is summable with total $o(1)$ for $\epsilon<a/2$. For $A>T$, now $A=R$ and $\rho=T$, and the mass bound is instead $O(R^{-1-e})$. The product with (11) is $O(R^{-e+\epsilon})$ using $\rho\le R$, hence summable with total $o(1)$ when $\epsilon<e/2$. For a fixed annulus the refined bound gives $K_L\lesssim1$. Thus the proof of (7) carries over, with at most an additional $O(M^{-1/2})$ in the limiting tail bound. Equation (3) again contradicts (7).

We have proved $\sup_A A^b s_A<\infty$ for every $b<2$ by (8) and the second selection. Summing with a strictly smaller exponent proves (2).

## 3. Tiling with one fixed grid subset

After scaling and translating the grid, suppose a fixed $\Lambda\subset\mathbb Z^2$ works throughout a nonempty open arc $I$. We need both a spatial and a Fourier consequence of this hypothesis.

For $x\in[0,1)^2$ let
$$
 F_{\theta,x}=\{j\in\mathbb Z^2:R_\theta(x+j)\in S\}.
$$
Here $R_\theta$ denotes rotation by $\theta$. For each $\theta\in I$ and almost every $x$, this is finite by integrability, and
$$
 F_{\theta,x}\oplus\Lambda=\mathbb Z^2
 \tag{12}
$$
with unique representations, by testing at all integer shifts. One such finite set $F$ shows that the density of $\Lambda$ on growing centered squares exists and is $1/|F|$, by counting (12) with a boundary error of order the side length. Thus every such fiber has the same cardinality $k$, and integration gives $|S|=k$. In particular the whole grid tiles at multiplicity $k$ for every angle in $I$.

### Averaging over occupied sites

There is a positive definite sequence $u(j)$ on $\mathbb Z^2$ with $u(0)=1$, $0\le u\le1$, such that
$$
 \sum_j u(j)f(x-R_\theta j)=1
 \quad\text{for almost every }x,\quad \theta\in I.
 \tag{13}
$$
Indeed let $\Lambda_N=\Lambda\cap[-N,N]^2$ and take a common subsequential limit of
$u_N(j)=|\Lambda_N\cap(\Lambda_N-j)|/|\Lambda_N|$.
Each sequence is positive definite as an autocorrelation. Replacing the numerator by $|\{a\in\Lambda_N:a+j\in\Lambda\}|$ changes the limit by zero, by the boundary estimate for fixed $j$. With this latter numerator the identity in (13) holds before taking limits by averaging the original tiling over the recenterings $\Lambda-a$. Passing to limits is justified by full-grid multiplicity $k$.

For clarity, $u(j)=\int_{\mathbb T^2}e^{2\pi i j\cdot\xi}\,d\nu(\xi)$ for a probability measure $\nu$. Take a weak limit of the densities
$|\sum_{a\in\Lambda_N}e^{2\pi i a\cdot\xi}|^2/|\Lambda_N|$
relative to normalized Haar measure. Moreover $\nu(\{0\})>0$. To see this, apply the same averaging to (12) for the one fixed $F$ to get $\sum_{a\in F}u(j-a)=1$. Averaging over $j$ in growing squares extracts the mass at zero by dominated convergence, giving $k\nu(\{0\})=1$.

Take a smooth probability density $h$ supported inside $I$ relative to normalized angular measure, and put
$$
 P=\int h(\theta)\sum_{j\ne0}u(j)\delta_{R_\theta j}\,\frac{d\theta}{2\pi}.
$$
Then (13) gives $f+P*f=1$ by Fubini, and $P\le\|h\|_\infty B$. To prove the second part of (1), include the origin temporarily and apply Poisson summation in $j$ to the test $\psi(t+R_\theta j)e^{2\pi i j\cdot\xi}$. With Fourier phase $-2\pi i x\cdot\xi$ the resulting summands are
$$
 e^{2\pi i t\cdot R_\theta(\ell-\xi)}
 \widehat\psi(R_\theta(\ell-\xi)),\quad \ell\in\mathbb Z^2.
$$
Their absolute values have a summable majorant uniform in $\theta$ and $\xi\in[0,1)^2$. For each nonzero $\ell-\xi$, integration in $\theta$ against $h$ tends to zero uniformly in the direction of $t$, by cutting out small neighborhoods of the two stationary points and integrating by parts elsewhere. Dominated convergence leaves just $\nu(\{0\})\int\psi$. Removing the origin changes the test by $\psi(t)$, eventually zero. This proves (1) with $d=1/k$. In particular (2) holds.

### Completing an arc on the Fourier side

By the full-grid multiplicity,
$\widehat f(R_\theta j)=0$ for $\theta\in I$, $0\ne j\in\mathbb Z^2$. This follows from the Fourier coefficients of the periodization. Rotations with rational entries are dense by the rational parametrization of the unit circle. Finitely many translates $I+\omega_i$ by such angles cover the circle. Choose a common denominator $m$ for their entries. For $\theta=\theta_0+\omega_i$, $\theta_0\in I$, the vector $R_{\omega_i} m j$ is integral, so
$$
 \widehat f(m R_\theta j)=0
 \quad\text{for every }\theta,\quad 0\ne j\in\mathbb Z^2 .
$$
The indicator of $mS$ therefore periodizes at level $m^2k$ with every rotated square lattice by Fourier uniqueness in $L^1$ on the torus.

Now apply [Kolountzakis and Wolff, *On the Steinhaus tiling problem*](https://eigen-space.org/ps/kw.pdf), Theorem 2, p. 2, together with the explicit extension to fixed positive integer multiplicity on p. 3. In the notation of that preprint the circle estimate with $\beta=46/73+\varepsilon$ gives divergence of the moment of every order above $46/27$ by taking $\varepsilon$ sufficiently small. Equivalently one can use the later [Huxley exponent $131/208$ with a logarithmic factor](https://arxiv.org/pdf/1705.04771#page=2) in the radius variable. In particular $7/4>46/27$ gives divergence for $mS$, contradicting (2), which is invariant under fixed dilation. This finishes the fixed-subset case, including the original square lattice.

## 4. Varying the occupied sites

For fixed spacing $a>0$ an offset is immaterial, since it just translates the entire tiling. The set of admissible angles is closed. Indeed, from any converging sequence of angles take a subsequence of the occupied subsets converging coordinatewise in $\{0,1\}^{\mathbb Z^2}$. The tiling identities pass to the limit in $L^1$ on any bounded disk. For finitely many grid sites this is translation continuity in $L^1$. The integral on a disk of radius $M$ of the contribution of sites $|j|>N$ is bounded uniformly by
$$
 C_{a,M}\int_{|x|>aN-M} f(x)\,dx
$$
because disks translated by the scaled grid have bounded overlap. This also proves closedness when a particular subset is fixed.

We reduce the admissible angles at this spacing to a **countable** union of fixed-subset angle sets. Use (12) for the scaled tile $S/a$. For a given admissible angle, retain all finite fiber patterns $F$ occurring on a set of positive measure. These account for almost all fibers because finite subsets of the grid are countable. Write $P_F=\sum_{j\in F}X^{j_1}Y^{j_2}$ in the Laurent polynomial ring $\mathbb Q[X^{\pm1},Y^{\pm1}]$, acting on sequences by shifts, so that the equations are
$$
 P_F 1_\Lambda=\mathbf 1
$$
with right hand side the constant sequence. Choose a retained pattern $F_0$. The ideal generated by all $P_F-P_{F_0}$ is generated by a finite subcollection by the Hilbert basis theorem and localization. Thus the equation at $F_0$ and the finitely many corresponding pattern equations imply every retained equation. Conversely these equations suffice for the original tiling, by (12) and the countable partition into cells.

There are only countably many finite lists of finite patterns. For each solvable list choose one subset satisfying it. For every admissible angle one of these chosen subsets works, as just proved. Each fixed-subset angle set is closed with empty interior by Section 3. By Baire's theorem the entire closed set for spacing $a$ has empty interior too. Finally $|S|/a^2$ must be a positive integer by the fiber count, so only countably many spacings occur. This proves the theorem for square grids.

## 5. Product translation sets with no assumed grid

Suppose $A\times C$ tiles by translation of $R_{-\theta} S$ at level one, with $A,C$ nonempty countable sets in $\mathbb R$. They are uniformly discrete, since the overlap of the tile with small translates is positive by $L^1$ continuity. Let $g$ denote the rotated indicator. For almost every fixed $y$, the function
$$
 U_y(x)=\sum_{v\in C}g(x,y-v)
$$
takes values zero and one almost everywhere and tiles the line with $A$. This follows directly from the tiling equation and nonnegativity. The integrals in $x$ are finite for almost every $y$, by integrating over bounded intervals in $y$ and using bounded overlap from separation of $C$. The integrals are positive by the tiling equation. Interchanging the axes gives the analogous conclusion for $C$.

By the [line periodicity theorem](../PeriodicConfigurations/Periodicity.md), both translation sets have periods. We recall why the sites modulo a period necessarily have rational differences in period units, even for these unbounded measurable tiles. Scale the period to one, write $A=H+\mathbb Z$ with $H\subset[0,1)$ finite, and let $V$ be the periodized indicator of a corresponding line tile. Then $\sum_{a\in H}V(x-a)=1$ almost everywhere on the circle and $V$ is zero or one. Partition $H$ into classes $H_i$ modulo $\mathbb Q$. Put $p_J(n)=\sum_{a\in J}e^{-2\pi i n a}$. For $n\ne0$,
$$
 \widehat V(n)p_H(n)=0 .
$$
By the [Skolem–Mahler–Lech theorem](https://arxiv.org/abs/math/0501309), the nonnegative zeros of this exponential sum $p_H$ consist of finitely many arithmetic progressions and a finite set. On each infinite progression split further so the step is divisible by all denominators of within-class differences. Along each resulting progression the sum is a combination of distinct exponential bases, one per class, since distinct classes have irrational differences. The Vandermonde determinant forces each class contribution to vanish identically there. By conjugation this handles negative indices too. Hence $\widehat V(n)p_{H_i}(n)$ vanishes off a finite set for each $i$. The corresponding sum of translates of $V$ is a trigonometric polynomial almost everywhere. Since it is zero or one almost everywhere it is constant by continuity and connectedness. Its mean is $|H_i|/|H|$, so there is only one class.

It follows that each factor lies in a translate of a one-dimensional lattice whose spacing is a rational multiple of its period. A periodic set with $h$ sites per period $p$ has density $h/p$. Thus when the two densities have rational ratio, there is a common grid spacing. Conversely every subset of a square grid that is a product and tiles as above has commensurable factor densities, by periodicity and the grid constraint on periods.

For the precise category assertion for products, repeat Section 4 requiring the coordinatewise limit and the countable witnesses to be products. The product constraint is closed, since the occurrence of $(i,j)$ and $(i',j')$ forces the two opposite corners, and this family of conditions also suffices for every nonempty subset. An empty limit cannot tile. This proves the claimed countable union of closed nowhere dense sets for products as well.

## 6. A measure consequence for slowly decaying tiles

If some moment of order strictly below two diverges, the set of admissible square-grid angles has Lebesgue measure zero. Indeed a positive-measure set would, by the countable reduction in Section 4, give one fixed scaled subset working on a closed positive-measure set of angles. In the averaging argument of Section 3 take its normalized indicator for $h$. This is bounded and nonnegative, and the oscillatory limit for each nonzero frequency still holds by approximation in angular $L^1$ by smooth functions. The error is uniform in the translation parameter since the exponential has modulus one. The same summable majorant permits passage through the frequency sum and spectral integral. Thus (1) holds and (2) contradicts the divergent moment. This additional hypothesis is used only for the measure-zero assertion.
