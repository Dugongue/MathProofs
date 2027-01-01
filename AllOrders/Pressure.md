# Remote pressure at every order

The second variation of a distant initial velocity detects a second moment. To see distributions with the same second moment we need distant disturbances at every order, odd as well as even. We produce them using two shear flows and a passive component. The desired signal is a coefficient of the spatially integrated stress of the distant flow.

The conclusion is a separation theorem for systems of linear tests on a single mean velocity. The tests can involve distributions in physical time, including derivatives of measures. We give the applications to unlabelled measurements in [Three numbers determine a whole law](Laws.md).

## 1. An observation theorem

Let $B$ be the weak unit ball of real $\ell^2$. As in [Three numbers at one unknown instant](../Instant/Three.md), denoted by T, use linear families $L$ of horizontal, solenoidal initial velocities in $\mathbb R^3$, sufficiently small in operator norm into $H^{1/2}$, bounded into Fourier $L^2$ weighted by $e^{j|\xi|}$ for every positive integer $j$. Put

$$
V_L(x,t)=u_{x,3}(t,0),
$$

where $u_x$ solves unforced incompressible Navier–Stokes with viscosity one from $Lx$. Work in the topology of the indicated exponential operator norms. One may impose a compatible small fixed low band of bounded frequency support and require the same radial energy spectrum on the unit sphere, as in [Unlabelled sampling, §2](../UnlabelledSampling/Blind.md), denoted by U.

Use a compact positive time interval $I$ of nonempty interior. A test $\sigma$ is a bounded linear functional on $C^d(I;C(B))$ for some finite $d$. Thus it may pair a finite measure on $(x,t)$ with any one of the first $d$ time derivatives, or take sums of such pairings. Call it visible if it does not vanish on the subspace of functions zero at $x=0$. Independence below means that every nontrivial real linear combination is visible.

**Theorem 1.** Suppose $p$ ranges over a compact subset of $\mathbb R^a$, and $\sigma_1(p),\ldots,\sigma_r(p)$ are independent at every $p$. Assume the tests vary Lipschitz continuously in the dual norm above. If $r>a$, an open dense set of families satisfies

$$
\big(\sigma_1(p)V_L,\ldots,\sigma_r(p)V_L\big)\ne0
\qquad\text{for every }p .
\tag{1}
$$

One may use countably many such patches simultaneously, allowing all dimensions, derivative bounds and intervals to vary. A patch covered by countably many compact Lipschitz parametrizations of dimension at most $a$ is covered by the same conclusion patch by patch. Increasing $d$ is harmless for measure tests, since restrictions to smoother functions detect nonzero tests by density.

This theorem uses the ordinary solution from each $Lx$. There is no auxiliary randomization of the input and no requirement that different input vectors be linearly independent.

We use the positive-time regularity in [Entire initial velocities, §§2 and 8](../UniversalSampling/Entire.md). In particular on compact positive intervals the small-data series converges with room for any fixed number of derivatives in the data and time, uniformly in $x$. The resulting functions are weakly continuous in $x$ by bounded-frequency truncation and finite-product approximation of the Fourier kernels. The same applies to spatial derivatives by the positive-time exponential envelope. These facts imply openness. For density, first truncate a starting family at bounded frequency, as in U, §4. It suffices to use finite-rank variations supported above this truncation before restoring the common radial spectrum.

## 2. The response to a distant disturbance

Fix a horizontal solenoidal Schwartz field $f$ with smooth compact Fourier support in a fresh frequency band. Write $F_j$ for the coefficient of $\lambda^j$ in the velocity from $\lambda f$. Let $N(y)=1/(4\pi|y|)$ and, for $n\ge2$, put

$$
A_n(s)=-\nabla^3 N(-e_3):
\sum_{j=1}^{n-1}\int_{\mathbb R^3} F_j(s,y)\otimes F_{n-j}(s,y)\,dy .
\tag{2}
$$

The contraction is on the last two indices. Put $P_n(t)=\int_0^t A_n(s)\,ds$ and $Q_n(t)=\int_0^t P_n(s)\,ds$. At any background $u$ from the truncated family, write $w_{n,R}$ for the coefficient of $\lambda^n$ when adding $\lambda f(\cdot-Re_3)$ to its initial data. Then

$$
R^4 w_{n,R}(t,y)\longrightarrow
P_n(t)-(Q_n(t)\cdot\nabla)u(t,y).
\tag{3}
$$

At fixed $y$ this holds with every finite number of time derivatives on $I$. It also holds pointwise for each input $x$ with uniform bounds over $x$. We explain why this suffices even for weakly varying backgrounds.

Use the mild bilinear operator $\mathcal B$ and $\mathcal A h=\mathcal B(u,h)+\mathcal B(h,u)$ of U, §3. Write $W_R(y)=(1+|y-Re_3|)^{-4}$. The projected heat derivative has convolution bound $C|t|^{-1/2}W_R$ against $W_R$, and leading spatial tail $-\nabla^3 N$ at bounded positive real times. For $j=1$ the equation has the translated heat solution as source. At order $n\ge2$ it is

$$
w_{n,R}=\sum_{j=1}^{n-1}\mathcal B(w_{j,R},w_{n-j,R})+\mathcal A w_{n,R}.
$$

Inductively $|w_{j,R}|\le C_j W_R$ on bounded times by the summable Volterra iteration of U, (4). In the translated frame the coefficients tend locally uniformly to $F_j$ on bounded real times. Indeed the fixed background tends uniformly to zero in that frame for each $x$ by Sobolev continuity, and one passes through the convolutions by the integrable kernel bound, splitting off the spatial tail. In the original frame, in the source term restrict first to the ball of radius $R/2$ about $R e_3$. The scaled kernel there is bounded at each bounded observation region and tends in the translated coordinates to $-\nabla^3 N(-e_3)$. The source product is bounded by $C W_R^2$. The complement has product $O(R^{-8})$ and uses just the integrable kernel norm. This gives the limit $P_n$ for the scaled source. Passage through $\mathcal A$ uses the same convolution bound and smallness of the background at spatial infinity for fixed $x$. The limit solves $w=P_n+\mathcal A w$. As in U, (3), spatial derivatives of $u$ solve the linearized equation, and the constant velocity $P_n$ contributes $-(P_n\cdot\nabla)u$. This gives (3).

For derivatives use the complex time sector of T, §2. The kernel bounds hold there on rays, so the estimates by $C_j W_R$ follow by the same induction. The bounds are uniform over $x$ by the common Sobolev bounds near zero and the small-data envelope away from zero. Local holomorphic boundedness and the real limits give the derivative assertion by normal convergence. To pass through $\sigma$, embed the test space by listing all derivatives through $d$ in a product of $C(B\times I)$ spaces. Extend the functional by Hahn–Banach and represent the coordinates by finite signed measures. Bounded convergence applies individually. Uniform decay of the family of backgrounds at spatial infinity is unnecessary.

For any fixed finite collection of distinct centers $R_i=2^i R$, every mixed coefficient using more than one center is bounded by

$$
C R^{-4}\sum_i W_{R_i}.
\tag{4}
$$

At the first interaction of pure terms from different centers use $W_{R_i} W_{R_j}\le C R^{-4}(W_{R_i}+W_{R_j})$. Higher interactions preserve this estimate by the same convolution and Volterra bounds. It holds also on the sector, so at the origin the mixed coefficients and their derivatives on $I$ are $O(R^{-8})$.

## 3. A nonvanishing stress at every degree

We need a special consequence of (2). In the following argument one can polarize in $f$, since a nonzero value of a symmetric multilinear form implies a nonzero diagonal value. Scalar multiples from polarization and Fourier conventions will be immaterial.

**Lemma 2.** For each $n\ge2$ one can test the response (3) using purely vertical $A_n=e_3 A(s)$ in the limit of polarized profiles, where $A$ is a nonzero finite sum of polynomials times decaying real exponentials. One can use all dilations $A(\lambda^2s)$ for $\lambda$ in an open interval, up to nonzero factors, with every input frequency above any prescribed radius.

**Proof.** First work with plane waves using coordinates $(x_1,x_2,z)$. A field $(f(z),g(x_1,z),0)$ of this form evolves by heat flow of $f$ and

$$
\partial_s g=(\partial_1^2+\partial_z^2)g-f(s,z)\partial_1 g.
$$

The nonlinear term has only a second component independent of $x_2$, so the pressure gradient vanishes. On horizontal tensors the contraction in (2) is $3e_3/(4\pi)$ times the horizontal trace. We seek a nonzero coefficient of the zero spatial frequency of $g^2$.

Put $l=n-2$ and use formal complex initial data

$$
f=\alpha e^{iz},\qquad
g=\beta e^{i x_1}+\gamma e^{-i x_1-ilz}.
$$

The frequency tuple for $\alpha^l\beta\gamma$ sums to zero. Write the two evolving branches of $g$ as

$$
\beta e^{ix_1}\sum_{j\ge0}\alpha^j b_j(s)e^{ijz},
\qquad
\gamma e^{-ix_1}\sum_{j\ge0}\alpha^j c_j(s)e^{i(j-l)z}.
$$

Only $j\le l$ is needed. We have $b_0=e^{-s}$, $c_0=e^{-(1+l^2)s}$ and for $j>0$

$$
\begin{aligned}
b_j'+(1+j^2)b_j&=-i e^{-s}b_{j-1},\\
c_j'+(1+(j-l)^2)c_j&=i e^{-s}c_{j-1},
\end{aligned}
$$

with zero initial values. All coefficients are exponential polynomials with strictly positive decay rates. For $j>0$, $e^s b_j\to0$ by the first equation, since $e^s b_{j-1}$ is bounded inductively. All $e^s c_j$ are bounded by the second. For $l>0$,

$$
i^{-l} e^s c_l(s)=\int_0^s i^{-(l-1)}c_{l-1}(v)\,dv
$$

has a strictly positive finite limit by induction using the positive heat factors. For $l=0$ use $e^s c_0=1$. Thus $2\sum_{j=0}^l b_j c_{l-j}$ has nonzero leading coefficient at rate two. After removing $i^l$ it is a real nonzero function $A(s)$ of the stated kind. Dilation of the waves scales time quadratically and contributes the common factor $\lambda^{-l}$ from $l$ first-order interactions and time integrations.

Here is the precise meaning of the plane-wave test. In the polarized integral (2) Fourier inversion restricts the $n$ leaf frequencies to sum zero. Each fixed time-integral kernel is continuous on this hyperplane, including at vanishing partial sums, because the bilinear symbol $-i(\xi\cdot v)P_\xi v'$ extends continuously by zero. All fixed time derivatives are continuous as well by scaling the bounded integration simplices. At first tilt the vertical wave vector to $e_3+\eta e_2$ with $\eta\ne0$, retaining polarization $e_1$, and compensate by subtracting $l\eta e_2$ from the last frequency. Project its polarization back onto its horizontal perpendicular. Every center now has nonzero horizontal projection. Replace the waves by smooth Fourier bumps of common small radius about their centers with continuously projected polarizations. Divide the multilinear integral by the positive integral of their scalar bump product on the sum-zero hyperplane, using bumps positive near their centers. As the radii tend to zero we get the kernel at the centers. Now let $\eta\to0$. All these limits hold through any fixed time derivative on bounded intervals. The complex directions are legitimate by complex multilinearity applied to real and imaginary parts, whose reflected supports can be included. For $l=0$ only the two horizontal waves are used.

The finite directions can avoid a pair of small opposite latitude bands needed to complete the radial spectrum. Even for all $l$ one can reserve, for instance, a short band about vertical cosine $1/3$ and its negative, since the limiting absolute vertical cosines are $0,1$ and $l/\sqrt{1+l^2}$. This finishes the proof.

## 4. Detecting a distribution

Fix a visible scalar test $\sigma$ and the truncated family $L_0$. In (3) use the variation $x\mapsto\langle h,x\rangle f(\cdot-Re_3)$, so that the order $n$ limit gains a factor $\langle h,x\rangle^n$. We claim that for some $n,h,f$ its vertical evaluation by $\sigma$ is nonzero.

Otherwise, for every $n\ge2$ and $h$ apply Lemma 2. Define $g(x,t)=\partial_3 u_{x,3}(t,0)$ for the background. On scalar functions $A$ on $[0,T_0]$ with $T_0>\max I$ the functional

$$
\mathcal D_{n,h}(A)=\sigma\left(
\langle h,x\rangle^n
\left[\int_0^t A(s)\,ds-g(x,t)\int_0^t(t-s)A(s)\,ds\right]\right)
\tag{5}
$$

annihilates the dilations of the nonzero exponential polynomial of Lemma 2 on an interval. It is continuous in the $C^d$ norm. Analytic continuation in the dilation parameter and expansion at zero imply that (5) annihilates $s^k$ for all sufficiently large $k$. Indeed the $k$th derivative at zero of a nonzero sum $\sum_\nu P_\nu(s)e^{-\nu s}$ with distinct $\nu>0$ equals $\sum_\nu (-\nu)^k Q_\nu(k)$ for large $k$, with nonzero polynomials $Q_\nu$ for the nonzero summands, by the falling factorial formula. The largest such $\nu$ dominates. Every smooth $A$ vanishing near zero is therefore annihilated. Divide it by a sufficiently high power of $s$, approximate the quotient in $C^d$ by polynomials by integrating approximations to its highest derivative, and multiply back.

For every such $A$ the bracket in (5) is independent of $n,h$. The span of the powers of degree at least two is dense in the continuous functions on $B$ vanishing at zero. Use polarization, Stone–Weierstrass, and the uniform approximation $v(1-(1-v^2)^j)\to v$ on $[-1,1]$ for degree one. Thus the prefactor may be any such function $H(x)$.

Write $I=[a,b]$. For every smooth scalar $P$ on $I$ we may prescribe $\int_0^t A=P(t)$ and $\int_0^a P_{\rm ext}(s)\,ds=0$, where $P_{\rm ext}$ extends $P$ and vanishes near zero. For instance use polynomial $P$, extend it by a smooth cutoff equal to one near $I$, adjust its integral by a bump inside $(0,a)$ and take $A=P_{\rm ext}'$. Polynomial choices suffice by density. Consequently $\sigma$ annihilates the image of all $H(x)P(t)$ under

$$
U\longmapsto U(x,t)-g(x,t)\int_a^t U(x,s)\,ds .
\tag{6}
$$

These products span a dense subspace of the test functions vanishing at zero input in $C^d(I;C(B))$. Approximate the highest derivative by finite sums of products and integrate, including the initial derivatives at $a$. Map (6) is a continuous bijection of that space with continuous inverse. For right side $Y$ solve $Z'=Y+gZ$, $Z(a)=0$ by the integrating factor and put $U=Z'$. This contradicts visibility and proves the claim.

## 5. A dimension lemma for high derivatives

The rank of a Hessian is no longer enough. We give the replacement, including the parameter argument.

**Lemma 3.** Suppose $f$ is real analytic near a point $b$ of $\mathbb R^M$, and its gradient vanishes along a smooth submanifold through $b$ of codimension $c$. If the degree $n\ge2$ Taylor term at $b$, restricted to some $k$-dimensional linear space, has gradient vanishing only at zero after complexification, then

$$
k\le 2c(n-1).
\tag{7}
$$

**Proof.** Take linear tangent and normal coordinates $(x,y)$ centered at the point and write the submanifold locally as $y=h(x)$ with no constant or linear terms. The function $f(x,h(x))$ is locally constant by the gradient hypothesis. In degree $n$ the difference between $f(x,h(x))$ and $f(x,0)$ belongs to the ideal generated by the homogeneous terms $h_{j,l}(x)$ of the $c$ normal coordinates in degrees $2\le l\le n-1$. Indeed a term using $h_{j,n}$ would need a nonzero linear coefficient of $f$. Group each product by one of its factors $h_{j,l}$. Thus the degree $n$ Taylor form of $f$ is a sum of at most $c(n-2)+c$ products of two positive-degree homogeneous forms, including the $c$ terms grouped by one normal variable.

On the specified $k$-space, every common complex zero of the at most $2c(n-1)$ factors kills the gradient. Fewer than $k$ positive-degree homogeneous polynomials in $k$ variables have a common nonzero complex zero. To recall the argument, if only the origin were a zero, the Nullstellensatz would put a power of each variable in their ideal. The quotient would be finite dimensional. For the graded quotients obtained by successively imposing forms of degrees $d_i$, the Hilbert series at $0<t<1$ is at least $(1-t)^{-k}\prod_i(1-t^{d_i})$. Indeed at each step subtract at most the dimension of the previous component shifted down by $d_i$. With fewer than $k$ factors the bound diverges as $t\uparrow1$, a contradiction. This proves (7).

**Covering critical points with parameters.** Suppose now that $f(b,p)$ is analytic in $b$ with all its $b$ derivatives locally Lipschitz jointly in $b,p$, for $p$ in a subset of $\mathbb R^q$. Suppose every smooth analytic manifold in a fixed-$p$ critical locus has codimension greater than $q$. Then the projection of the full critical locus to $b$ has Lebesgue measure zero.

Here are details to avoid any analyticity requirement on the parameter set. Start with the equations $\partial_{b_i}f=0$. At a solution, if one equation as a function of $b$ is not identically zero near that point, a derivative of it vanishes there with a nonzero first partial derivative. Take one derivative less than a lowest nonvanishing Taylor term. Solve the differentiated equation for one coordinate. The graph depends locally Lipschitzly on the other coordinates and $p$ by the implicit function argument with a uniform contraction, as in U, §4. At fixed $p$ it is analytic, and its derivatives in the remaining coordinates are locally Lipschitz jointly by implicit differentiation.

Keep all the original equations restricted to this graph and iterate. At each step we cover the points satisfying the chosen differentiated equation and the nonvanishing partial condition. There are countably many choices and countably many charts suffice for each by second countability. If all restricted equations vanish as germs for a fixed parameter, the resulting graph for that parameter is locally a manifold of critical points. This cannot happen before eliminating more than $q$ coordinates. Hence all critical points are covered by charts with at most $M-q-1$ free coordinates in addition to $p$, or there are none. Their projections to $b$ are null by the elementary dimension bound for Lipschitz images. The argument uses no uniform bound on zero multiplicities.

## 6. One family for all rows

At a fixed $p$ and unit vector of coefficients $c$ let $\sigma=\sum_i c_i\sigma_i(p)$. Choose $n,h,f$ from §4. Take any number $k$ of translations as in §2, using the variation directions

$$
x\longmapsto R_i^{4/n}\langle h,x\rangle f(\cdot-R_i e_3).
$$

In their scalar coordinates the degree $n$ Taylor form of $\sigma V_L$ at the starting map tends to a nonzero multiple of $\sum_{i=1}^k b_i^n$ as $R\to\infty$. This follows from (3) and (4), since the mixed scaling costs $O(R^4)$ against $O(R^{-8})$. These directions are used to test derivatives only. The actual variation coefficients can be arbitrarily small. The displayed form has no nonzero complex critical point, an open condition by compactness of the complex unit sphere.

Put $q=a+r-1$, counting the patch and the unit coefficient sphere. Use $k>2q(n-1)$ for each such test. Compactness in $(p,c)$ gives finitely many tests on neighborhoods, possibly with different $n,k$. Take the combined finite-dimensional span of their directions, with coordinates $b$. In a sufficiently small box every $(b,p,c)$ retains at least one such restriction with no nonzero complex critical point. Analyticity in $b$ and all required Lipschitz properties follow from the convergent solution series, the test topology and the Lipschitz hypotheses.

For a fixed $(p,c)$ every critical manifold of the scalar combination in the box now has codimension greater than $q$ by Lemma 3. By the covering argument, outside a null set of $b$ the derivative matrix of the vector of measurements has full row rank for all $p$. At regular zeros of the vector solve for $r$ coordinates of $b$, using the same parameter argument. Since $r>a$, the projection of these zeros is also null. Thus arbitrarily small perturbations give (1).

Finally, to keep equal radial spectra use U, (7) on the fresh band. The angular completion uses the reserved latitude bands and tends weakly to zero in the bounded Fourier region uniformly in $x$. By the finite-product kernel approximation of U, §4, convergence at the sensor is uniform in $x$ and on compact positive time intervals. This also holds for the derivatives through $d$ by local sector bounds and Cauchy's formula, so all tests converge uniformly by the common norm bound. The strictly positive minimum on the patch survives. Truncation and completion preserve the optional low band. This proves density. The Baire property of the family space is proved in [the stationary sensor theorem, §7](../UnlabelledSampling/Sensor.md). Theorem 1 follows.
