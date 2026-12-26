# Many saddles from equal charges on a sphere

Let $d\ge3$. A configuration of distinct points $a_i$ on the unit sphere of $\mathbb R^d$ with charges $q_i$ gives the potential

$$
V_\mu(x)=\sum_i q_i\int |x-a_i|^{-s}\,d\mu(s)
$$

off the sites. Here $\mu$ is any probability measure on a fixed compact interval $I\subset(0,\infty)$. Write $V_s$ for a single power. Index means the number of negative Hessian eigenvalues.

**Theorem 1 (simultaneous localization).** Fix any nonempty open spherical cap and any $\rho>0$. For all sufficiently large even $n$ there are $n/2$ unit positive and $n/2$ unit negative charges in the cap such that **for every** $\mu$ as above, $V_\mu$ has at least $c_d n^d$ nondegenerate critical points **of each index** $1,\ldots,d-1$ inside $0<|x|<\rho$. The same sites work throughout. They can be chosen so that the entire critical set is finite and Morse for almost every $s\in I$ and for every $s$ in any prescribed countable subset of $I$.

**Theorem 2 (positive charges).** For all sufficiently large $n$, $n$ unit positive charges on the sphere can be chosen with pairwise distances at least $b_d n^{-1/(d-1)}$ such that $V_{d-2}$ is Morse with finite critical set and has at least $c'_d n^{d/(d-1)}$ critical points of each index $1,\ldots,d-1$ inside $0<|x|<\rho$. Here again $\rho>0$ is arbitrary.

**Theorem 3 (sharp order for rational kernels).** For any fixed positive mixture of finitely many even positive integer powers $s$, the maximum number of isolated equilibria of $n$ arbitrary nonzero real charges in $\mathbb R^d$ has order $n^d$. The lower order is attained already with the confinement and neutrality in Theorem 1 for even $n$. The upper bound includes isolated degenerate points. In particular this determines the signed Newtonian growth exponent in all even dimensions $d\ge4$.

The starting points are Shiva Kintali's [separation of consecutive degrees](https://shivakintali.github.io/papers/Maxwell-Cubic.pdf) and [positive cubature](https://shivakintali.github.io/papers/Maxwell-Superlinear.pdf), and Ivan Besevic's three-dimensional [spherical design approach](https://hexagonmath.org/2611.01137v2) and [great-circle construction](https://hexagonmath.org/2611.01370v1). We use angular position variables to keep every charge of unit magnitude. A common family of leading polynomials works across kernels. We seek no improvement of the three-dimensional constants for unrestricted weights.

## 1. A family of adjacent degrees

Use coordinates $(y,x_1,\ldots,x_{d-1})$. Put $H_{j,i}=\operatorname{Re}(y+\mathrm i x_i)^j$. For odd $j$ set $P_j=H_{j,1}$, and for even $j$ set

$$
P_j=H_{j,2}+\delta\sum_{i=3}^{d-1}H_{j,i}.
$$

Fix an integer $L\ge6$. A single sufficiently small $\delta>0$ works for all degrees through $L$. For $4\le k<L$ and any $A,B>0$, the polynomial

$$
A P_k+B P_{k+1}
$$

has at least

$$
2\binom{d-2}{r-1}\left\lfloor\frac{k-2}{2}\right\rfloor^{d-1}
$$

nonzero nondegenerate critical points of index $r$ for each $1\le r\le d-1$.

Indeed, work in coordinates $y\ne0$, $t_i=x_i/y$. Write $f_j(t)=\operatorname{Re}(1+\mathrm i t)^j$. The stationary arguments are

$$
t=\tan\theta,\qquad \theta=\frac{h\pi}{j-1},\quad h\in\mathbb Z,\quad |\theta|<\pi/2 .
$$

At these points $f_j=(-1)^h\sec^{j-1}\theta$ and $f_j''=-j(j-1)(-1)^h\sec^{j-3}\theta$. Thus each sign occurs at least $\lfloor(j-2)/2\rfloor$ times. Choose one stationary argument independently for each variable at its assigned degree. The even sum has the sign $S$ of its first term, since the possible lists are finite and we take $\delta$ small. Write the resulting expression as $a y^k+b y^{k+1}$ with $ab\ne0$. Its nonzero stationary argument is uniquely

$$
y=-\frac{k a}{(k+1)b}.
$$

The mixed second derivatives vanish in these coordinates. The radial second derivative is $-k a y^{k-2}$ and each angular second derivative has sign opposite to its own summand including the power of $y$. The two main summands have opposite signs, by radial stationarity and the choice of $\delta$. Thus one main angular direction is negative. The radial direction is negative precisely when $S$ is positive for even $k$ or negative for odd $k$. Each remaining even-degree direction is negative precisely when its chosen value of $f_j$ is positive. These give $d-2$ independent binary choices in addition to the one forced negative direction. The odd-degree value may have either sign, giving the factor two. Inertia is preserved by the coordinate change at a critical point.

## 2. Realizing all the scales

For $0<\epsilon<1$ put $w_j=\epsilon^{(L-j)^2}$. Suppose, after subtracting a constant, a potential near zero has the form

$$
\eta\sum_{j=1}^L w_j\bigl(B_j P_j(x)+E_j(x)\bigr)+R(x),
$$

where $\eta>0$ is fixed, the $B_j$ range over a compact subset of $(0,\infty)$, $E_j$ has order at least $j+1$, and $R$ has order at least $L+1$. Orders here include uniform derivative estimates through order two, lowering the order by the number of differentiations. All bounds may depend on $L$.

Set $u_k=\epsilon^{2(L-k)-1}$, evaluate at $u_k X$ and divide by $\eta w_k u_k^k$. The factor of degree $j$ is exactly $\epsilon^{(j-k)(j-k-1)}$. The remainder contributes $O(\epsilon^{(L-k)^2+(L-k)-1})$ on bounded sets in $C^2$. Thus the normalized functions approach the corresponding adjacent pair in Section 1 uniformly in $C^2$ on compact sets.

The displayed stationary points of the pairs stay in one compact annulus away from zero. For each fixed pair of coefficients they are distinct and nonsingular. These properties are uniform by continuity of the explicit formulas on compact parameter sets. Invertible critical points persist with the same index under sufficiently small $C^2$ changes, uniformly here by a finite cover of the coefficient set. The annuli after multiplication by $u_k$ are disjoint for small $\epsilon$ and lie within the required punctured ball. Summing over $4\le k<L$ yields at least $C_d L^d$ points per index for large $L$.

## 3. Unit signed charges on short arcs

Orient the $y$-axis through the center of the cap. In plane $(y,x_i)$ use the unit circle $a_i(\theta)$ with coordinates $(\cos\theta,\sin\theta)$ and a short open arc in the cap avoiding the common poles. Let $p_{j,i}$ be the coefficient of $H_{j,i}$ used in $P_j$. On each arc prescribe the signed moments

$$
\sum q_\ell \cos(j\theta_\ell)=\eta w_j p_{j,i},\qquad
\sum q_\ell \sin(j\theta_\ell)=0,\qquad 1\le j\le L .
$$

Use $2L$ positive and $2L$ negative unit charges per arc. Initially pair opposite charges at identical positions. Moving the positive angles gives an invertible moment differential for a suitable choice of the $2L$ positions. Indeed the derivatives of these $2L$ trigonometric functions are independent on every open interval by analyticity and Fourier orthogonality. Their evaluation vectors span, so a basis can be selected. The inverse function theorem realizes the targets with a fixed small $\eta$ for every $\epsilon$. Take $L=\lfloor n/(4(d-1))\rfloor$ and place extra neutral pairs together. Coincidences will be split after the estimates.

In the Taylor expansion of

$$
(1-2a_i(\theta)\cdot x+|x|^2)^{-s/2}
$$

the homogeneous term of degree $m$ has frequencies at most $m$. For $m=j$ its coefficient of $\cos(j\theta)$ is $2(s/2)_j H_{j,i}/j!$, where $(z)_j=z(z+1)\cdots(z+j-1)$. This follows by retaining the $j$th power of $2a_i\cdot x$ in the binomial expansion. Degree-zero frequencies cancel by neutrality on each circle. Applying the moments through degree $L$ therefore gives exactly the form in Section 2 with

$$
B_j=\int 2(s/2)_j/j!\,d\mu(s).
$$

Higher degrees of a given frequency enter $E_j$. The source distance from zero is one, so Taylor bounds on a smaller ball are uniform for $s\in I$, hence for all mixtures. The coefficients have positive minima and finite maxima. After fixing a sufficiently small $\epsilon$, small displacements on the sphere preserve the counts uniformly by the same estimates and continuity in the sites, including at coincident sites away from the observation ball.

## 4. Unit positive charges

For $s=d-2$, each Taylor term of positive degree $j$ of the unit-source kernel is a spherical harmonic of degree $j$ in the source direction. Indeed it is the restriction of the coefficient of $t^j$ in

$$
(1-2t a\cdot x+t^2|a|^2|x|^2)^{-(d-2)/2}.
$$

As a function of $a$ this is harmonic near zero for $x\ne0$, by translation and scaling of the Newtonian kernel. Its coefficients are homogeneous in $a$.

Take a well-separated spherical $2L$-design of $n$ points, available for every $n\ge C(d)(2L)^{d-1}$ by [Bondarenko, Radchenko and Viazovska](https://arxiv.org/abs/1303.5991). The map sending a configuration to the sums of evaluations on the space of spherical harmonics of degrees $1$ through $L$ vanishes at this design and is a submersion there. Indeed, an element $F$ annihilating the differential has zero tangential gradient at every site. The squared gradient on the sphere equals $|\nabla F|^2-(a\cdot\nabla F)^2$ for a polynomial extension, of degree at most $2L$. Its integral therefore vanishes. Hence $F$ is constant, and its mean is zero.

Prescribe on that harmonic space the small functional

$$
F\longmapsto
\eta\sum_{i,j}w_j p_{j,i}
\int_0^{2\pi}2\cos(j\theta) F(a_i(\theta))\,\frac{d\theta}{2\pi}.
$$

Its norm is uniformly small for fixed $L$ and sufficiently small $\eta$. By submersion, moving the sites realizes it while retaining at least half the design separation. The Fourier calculation in Section 3 now applies through degree $L$, up to a constant, with the same tail estimate. Choose $L$ of order $n^{1/(d-1)}$ and retain a further separation margin for generic perturbation.

## 5. Finiteness and nondegeneracy

We justify the generic perturbations on the sphere. Take more than $2d$ sites in general position, with at most $d$ on any affine hyperplane. This condition is open and dense by the affine determinant test. For a fixed $s>0$, the map from sites and $x$ to $\nabla V_s(x)$ is a submersion away from the sources. In fact the derivative in a site $a$ has image the tangent space $a^\perp$ transformed, up to a nonzero scalar, by

$$
I-(s+2)uu^\top,\qquad u=(x-a)/|x-a|.
$$

Its image normal is $a-\frac{s+2}{s+1}(a\cdot u)u$. If a common nonzero normal $v$ existed, each $a$ would lie in $\operatorname{span}(x,v)$ unless the coefficient of $a$ vanished upon expansion. That exception requires

$$
1+|x|^2-2a\cdot x=\frac{s+2}{s+1}(1-a\cdot x).
$$

For $x=0$ this is impossible. Otherwise it defines an affine hyperplane. The span is also contained in a hyperplane, contradicting general position.

Sard's theorem on the projection of the zero manifold to site space gives almost surely only nondegenerate zeros for each fixed $s$ (surjectivity of the projection differential at a zero is equivalent to invertibility of the Hessian). Intersect over prescribed countably many exponents and use Fubini for almost every exponent in $I$. The exceptional relation is measurable by compact exhaustion of the set of degenerate zeros away from sites, followed by projection.

Near each distinct site the single singular term dominates. At infinity a nonzero total charge gives a leading radial gradient. Under neutrality we may also require the dipole $p=\sum q_i a_i$ to be nonzero, an open dense condition. The leading potential is then $s(p\cdot x)|x|^{-s-2}$, with gradient $s|x|^{-s-2}(I-(s+2)vv^\top)p$ for $v=x/|x|$, and the error in the gradient is $O(|x|^{-s-3})$. The matrix is invertible uniformly in $v$. Thus for each such Morse potential the zero set is compact and discrete, hence finite. This proves Theorems 1 and 2.

## 6. An upper bound for even powers

Let $2h$ be the largest exponent. Multiplying the gradient by $\prod_i |x-a_i|^{2h+2}$ gives polynomials $G_1,\ldots,G_d$ of degree at most $D=(2h+2)n-1$. For any finite selection of isolated zeros away from the sites, take disjoint closed balls free of sites with $F=\sum G_i^2$ positive on every boundary and zero at the selected centers. For every sufficiently small vector $v$, $F-v\cdot x$ attains a minimum in each interior. Choose $v$ a regular value of $\nabla F$ by Sard. These minima are nonsingular solutions of the polynomial system $\nabla F=v$, hence isolated also over the complex numbers. The affine Bézout inequality bounds their number by $(2D-1)^d$, even in the presence of other components. This bounds every finite selection. Theorem 1 supplies the lower bound, and for odd $n$ one additional sufficiently small nonzero charge away from the counted points preserves them. This proves Theorem 3.

## 7. Exact control of harmonic jets

Let $L\ge1$. Write $\mathcal H$ for harmonic polynomials of degree at most $L$ vanishing at the origin, also identified with their restrictions to the sphere. Set

$$
D=\dim\mathcal H=\binom{L+d}{d}-\binom{L+d-2}{d}-1.
$$

This follows by decomposing homogeneous polynomials into harmonic polynomials plus multiples of $|x|^2$. A jet here is the Taylor polynomial at the origin through degree $L$ with its constant removed.

**Theorem 4 (optimal number of controls).** Prescribe any $D$ nonempty open patches on the sphere, allowing repeats. In each patch one can fix a negative unit charge and a short great-circle arc for a positive unit charge. All sites stay distinct. The $D$ angles map real analytically and locally diffeomorphically onto a neighborhood of zero in the space $\mathcal H$ of Newtonian jets. No smooth family with fewer scalar parameters can fill an open set of jets.

With only positive unit charges, $O_d(L^{d-1})$ well-separated sites on the whole sphere suffice for the same local diffeomorphism using $D$ scalar coordinates of the sites. Here separation is at least a constant depending only on $d$ times $n^{-1/(d-1)}$. The order in the number of sites is optimal. In either model, once total charge is fixed, the jet for **any one** power $s>0$ determines all jets for every other power.

For background on equal-weight moment matching, [Dai and Feng](https://arxiv.org/abs/1705.04864) give well-separated cubature for bounded doubling weights. Here we require fixed local coordinates with an analytic inverse, and in the signed case arbitrary preassigned patches.

**Proof.** Put $M(F)=\sum_i q_i F(a_i)$ on $\mathcal H$. Together with total charge this determines the integral of every spherical polynomial of degree at most $L$, hence every jet by the Taylor expansion in Section 3. Conversely, for every homogeneous harmonic polynomial $H$ of degree $j$ from $1$ through $L$,

$$
H(\partial)V_s(0)=2^j(s/2)_j M(H).
$$

Indeed $H(\partial)$ evaluated at zero kills every homogeneous term of degree $j$ divisible by $|x|^2$, by adjointness to the Laplacian in the polynomial pairing $P(\partial)Q(0)$. The remaining term is $2^j(s/2)_j(a_i\cdot x)^j/j!$ at each site before weighting. This proves the recovery assertion. For the Newtonian kernel the nonconstant terms are harmonic in both variables as in Section 4, so the map from $\mathcal H^*$ to $\mathcal H$ is a linear isomorphism.

Write $e(a)$ for evaluation at a point of the sphere. Tangential derivatives of $e$ over any open patch span $\mathcal H^*$. Otherwise a nonzero element of $\mathcal H$ would be constant on an open subpatch, hence constant everywhere on the sphere by analyticity, contrary to its zero mean and injectivity of restriction. At any one point the tangent image has dimension $d-1$ already by testing on linear functions.

Choose $D$ distinct base sites $b_i$, one in each prescribed patch, with two properties.

1. One tangent direction at each site can be chosen so the $D$ resulting evaluation derivatives form a basis.
2. After discarding any one site, the full tangent images at the remaining sites still span $\mathcal H^*$.

For the first property choose successively one derivative outside the previous span. For each omission in the second, start with a full tangent image of dimension at least two and add one new derivative per remaining site until the span is full. Each property holds on an open dense set of tuples. Indeed in connected coordinate subpatches they are nonvanishing conditions on analytic minors, using all choices of one coordinate direction per site for the first property by multilinearity. The constructions work inside any such subpatches. Thus the finitely many conditions and distinctness hold simultaneously.

The map $(z_i)\mapsto\sum_i e(z_i)$ is a submersion at $(b_i)$. On its local fiber through this tuple, projection to any one site is a submersion at the tuple, since the other tangent images span. Consequently there is a nearby tuple $(c_i)$ in the same fiber with $c_i\ne b_i$ for every $i$. Indeed each equality cuts out a positive-codimension submanifold locally. Take the $c_i$ as the negative sites. Through the $b_i$ take short disjoint arcs in the directions of property 1 avoiding all negative sites. The signed moment map vanishes at the base angles and has invertible derivative there. The analytic inverse function theorem proves the assertion.

For positive sites take the design of Section 4 with $n$ of order $L^{d-1}$. Choose $D$ independent columns of its moment differential in analytic local coordinates and freeze the remaining coordinates. The same inverse function theorem applies. Sard's theorem gives the lower bound of $D$ scalar parameters and hence at least $D/(d-1)$ sites for fixed strengths.

In particular any harmonic polynomial $P\in\mathcal H$ occurs as a local scaling limit with the specified site budgets. For $0<\tau<1$ prescribe the jet $\eta\tau^L P(x/\tau)$ with a sufficiently small fixed $\eta>0$. Then

$$
\frac{V_{d-2}(\tau X)-V_{d-2}(0)}{\eta\tau^L}\longrightarrow P(X)
$$

in every fixed derivative order on compact sets, by uniform Taylor bounds on a smaller ball. The sites may depend on $\tau$. This transfers any finite collection of nondegenerate critical points of $P$, preserving their indices.
