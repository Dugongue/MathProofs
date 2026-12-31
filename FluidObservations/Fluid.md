# Universality of the first singular time on linear spaces of Navier–Stokes data

Consider unforced incompressible Navier–Stokes on $\mathbb R^3$ at viscosity one. Write $T(f)$ for the maximal strong lifespan from a solenoidal velocity $f$, with $T=\infty$ allowed. We study functions of the form

$$
x\longmapsto T(Lx),\qquad Lx=\sum_{i=1}^n x_i f_i,\qquad f_i\in C^\infty_{c,\sigma}(\mathbb R^3).
$$

**Unconditional results.** At the zero flow, finitely many measurements of just the first velocity component at one later regular time can have arbitrary simultaneous finite jets in the linear parameters, subject only to vanishing constant terms. At time one their simultaneous zero equations realize every finite-dimensional commutative local real algebra with real residue field. Theorems 2 and 2A and the regular-flow applications below require no blowup result.

**Blowup inputs.** We use the stable returning profiles and smooth fitting theorems of OpenAI, [*Robust blowup in unforced 3D Navier–Stokes V*, December 28, 2026](https://raw.githubusercontent.com/openai/math/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf), abbreviated V. The blowup assertions below depend on those preprint results. The short-time approximation theorem in Section 2 is independent of the existence of blowup.

Three consequences for singularities illustrate the scope.

* Every finite connected simplicial complex occurs up to homotopy as an isolated component of $\{x:T(Lx)\le 1\}$. This persists for all sufficiently small changes of the basis fields in $H^3$.
* Every finite-dimensional commutative local real algebra with residue field $\mathbb R$ occurs as the smooth local algebra of simultaneous first-time equations $T(\alpha_j Lx)=1$. The positive multipliers may be any distinct numbers of the required count. The equations retain nilpotents.
* Every smooth function germ vanishing at zero with finite-dimensional Jacobian algebra occurs, up to smooth local coordinates, as $T(Lx)-1$ at some nonzero parameter.

One stable profile class suffices throughout. Even on a single ray, arbitrary derivatives through any finite order of time, site and pose can be imposed simultaneously at finitely many distinct positive amplitudes.

## 1. The approximation and interpolation theorem

Use $H^k_\sigma$ for the solenoidal Sobolev space, $E=L^4_\sigma$, and $S_t$ for regular solution evolution. Fix a moving returning class with $q=0$ from V, Theorem 1.5. Its compact smooth pose manifold $P$ records phase and orientation modulo the symmetries of the profile. More precisely, a pose is the state at clock zero of a rescaled ancient velocity path repeating up to rotation. Write $F_s$ for clock advance. On the open basin $\mathcal B\subset H^3_\sigma$, let

$$
\Psi(f)=(T(f),z(f),Y(f))\in M=(0,\infty)\times\mathbb R^3\times P .
$$

Here $z$ is the unique first singular site and the fitted pose satisfies, with $\ell=e^{-s}$ and some $\gamma>0$,

$$
\|\ell(S_{T-\ell^2/2}f)(z+\ell\,\cdot)-F_sY\|_4=O(e^{-\gamma s}).
$$

We use V, Lemmas 7.4 and 7.6 and Theorem 7.7. In particular $\Psi$ is smooth on the basin. The ancient slice with each prescribed triple belongs to $E$, depends continuously on the triple by V (16.3), and has an open $E$-neighborhood on which the fitting map is a smooth submersion. On $H^3_\sigma$ there the fitted data belong to $\mathcal B$. A restart at a regular time $s$ preserves site and pose and subtracts $s$ from the lifetime by V (7.5).

**Theorem 1.** Let $K\subset\mathbb R^n\setminus\{0\}$ be compact and $G$ a smooth map from a neighborhood of $K$ to $M$. Fix $r\ge 0$ integral and a finite subset $A\subset K$. There is an injective linear $L$ as above with $L(K)\subset\mathcal B$ such that $\Psi(Lx)$ is arbitrarily close to $G$ in $C^r(K)$ and has exactly its $r$-jets at $A$. At the chosen $L$ the map from the ordered basis fields to this list of jets is a submersion, already along finitely many smooth compactly supported variations.

Here derivatives on $K$ are ambient derivatives in local charts. Both $x$ and $-x$ may be prescribed independently. The fields can additionally satisfy any finite order of vanishing spatial moments and be arbitrarily small in $\dot B^{-1}_{\infty,\infty}$, defined by $\sup_j 2^{-j}\|\Delta_j f\|_\infty$ for a smooth annular dyadic decomposition.

The restriction to linear families is essential to the conclusion. V, Theorem 1.1 allows an arbitrary continuous dependence of the launch on auxiliary parameters. Its proof generates odd powers of inverse viscosity. Here the viscosity stays fixed, and one factor of each desired monomial can enter directly in the initial velocity while the other is prepared by faster waves. This permits all degrees and controls derivatives in the parameters.

## 2. Approximation at a short regular time

**Theorem 2.** Suppose $K$ is as in Theorem 1, $B\subset\mathbb R^p$ is compact, $k\ge4$ is integral and $w$ is smooth near $K\times B$ with values in $H^k_\sigma$. For any finite $r$, the maps

$$
(x,b)\longmapsto S_s(L_b x)
$$

approximate $w$ arbitrarily well in $C^r(K\times B;H^k)$ at arbitrarily short common times $s>0$. All solutions are regular through $s$. The fields defining $L_b$ are polynomial in $b$ with smooth compactly supported solenoidal coefficients. They may be required to obey the moment and size conditions of Theorem 1 uniformly on $B$ and to be linearly independent for each $b$.

### A wave estimate with complex parameters

We give the parameter argument in detail since uniform approximation on real sets alone does not imply derivative control. Use the complex bilinear extension of the equation and let $\mathcal D=-\mathbb P\operatorname{div}$, with $\mathbb P$ Leray projection. For real perpendicular unit vectors $n_0,e$ put

$$
W_N(d)=\operatorname{curl}\big(d(y)\sin(Nn_0\cdot y)(e\times n_0)\big).
$$

For a solenoidal background $v$ and scalar amplitude $d$ in compact families of complex fields smooth in all Sobolev norms, at $s_N=8(k+2)N^{-2}\log N$ one has

$$
S_{s_N}(v+W_N(d))
=v+\tfrac14\mathcal D(d^2 e\otimes e)+O_{H^k}(N^{-1}).
\tag{1}
$$

Solutions exist through $s_N$. This is the complex version of V, Lemma 3.1. We detail the estimates, in particular the use of the square $d^2$.

Write $\varepsilon=N^{-1}$, $\tau=t/\varepsilon^2$, $D=\varepsilon\nabla_y+n_0\partial_\theta$ on $\mathbb R^3\times\mathbb T$, and $\mathbb P_D$ for orthogonal projection perpendicular to the frequency of $D$ (identity at zero). Evolve

$$
\partial_\tau V=D^2V-\mathbb P_D D\cdot(V\otimes V),\qquad
V(0)=\varepsilon v+D\times\big(d\sin\theta(e\times n_0)\big).
$$

The evaluated field $\varepsilon^{-1}V(\tau,y,n_0\cdot y/\varepsilon)$ solves the original equation by Fourier translation. Evaluation has norm at most $C_k\varepsilon^{-k}$ from product $H^{k+1}$ to spatial $H^k$, by summing the circle modes with Cauchy–Schwarz using weights $(1+j^2)^{-1}$. The mild equation is locally well posed in product $H^m$, $m=2k+3$, by the algebra inequality and $\|De^{\tau D^2}\|\lesssim\tau^{-1/2}$. These bounds also give holomorphic dependence on complex input by contraction and continuation. The same argument applies in spatial $H^k$.

Let $W$ be the initial curl term times $e^{-\tau}$. Its leading part is $W^0=e^{-\tau}de\cos\theta$. The difference and the residual of $W$ in the equation are $O_{H^m}(\varepsilon e^{-\tau})$ since $(W^0\otimes W^0)n_0=0$. Put $a=\|V-W\|_{H^m}$. Taking real parts of Hermitian pairings and absorbing one differentiated factor by diffusion gives

$$
(a^2)' +\|D(V-W)\|_{H^m}^2
\lesssim \varepsilon e^{-\tau}a+(e^{-2\tau}+a^2)a^2 .
$$

Indeed the difference of the quadratic tensors has norm bounded by $C(e^{-\tau}+a)a$. The energy pairings here and below follow first with Fourier cutoffs on the equation, passing to the limit using the squared differentiated norm bound. Up to $R=s_N/\varepsilon^2$, while $a\le\sqrt\varepsilon$, Gronwall gives $a=O(\varepsilon)$ since $\varepsilon R=o(1)$. This closes the estimate and gives continuation.

Write $\bar V$ for the circle mean and $Z=V-\bar V$. The mean equation integrates to

$$
\varepsilon^{-1}\bar V(R)=v+\varepsilon\int_0^R\Delta_y\bar V\,d\tau+
\mathcal D\int_0^R\overline{V\otimes V}\,d\tau .
$$

The second term is $O_{H^k}(\varepsilon^2R)$. Replacing $V$ by $W^0$ in the last integral and extending to infinity costs $O_{H^{k+1}}(\varepsilon+\varepsilon^2R+e^{-2R})$ before applying $\mathcal D$. Bilinearity yields the tensor $d^2e\otimes e/4$.

For $l=k+1$ the nonconstant part of the quadratic tensor has norm at most $C\|V\|_{H^l}\|Z\|_{H^l}$. Consequently

$$
(\|Z\|_{H^l}^2)' +\|DZ\|_{H^l}^2
\lesssim\|V\|_{H^l}^2\|Z\|_{H^l}^2 .
$$

For nonzero circle modes and $\varepsilon|\xi|\le1/2$ the symbol of $D$ has length at least $1/2$. The remaining part of $Z$ has $H^l$ norm $O(\varepsilon^{m-l})$ by the $H^m$ bound. Since $\int_0^R\|V\|_{H^l}^2d\tau$ stays bounded, Gronwall gives $\|Z(R)\|_{H^l}\lesssim e^{-R/8}+\varepsilon^{m-l}$. Evaluation and division by $\varepsilon$ give the remaining error in (1).

### Producing all polynomial degrees from linear inputs

A finite list of waves contributes the sum of the increments in (1), to arbitrary precision in arbitrarily short time, as in V, Corollary 3.2. Indeed, prepare all but the last wave inductively on the background augmented by the last desired increment. Then fix the resulting waves and time. Put the last wave at a much higher frequency on the original background plus these fixed waves. Formula (1) brings the data within the uniform continuation tolerance for the already chosen evolution. Such a tolerance exists by compactness and local well-posedness. Frequencies may thus be dyadic with arbitrarily large successive lower bounds.

Work on a fixed compact complex polydisc of $(x,b)$ centered at zero with $K\times B$ in its interior and all radii larger than one. All input polynomials have real coefficients, with complex arguments allowed. We claim that any polynomial field

$$
P(x,b)=L^0_b x+\sum_{2\le|\alpha|\le m} x^\alpha v_\alpha(b)
$$

with solenoidal coefficients smooth in all spatial Sobolev norms can be approximated uniformly there in $H^k$ at an arbitrarily short common time by evolving $L^0_b x+R_b x$. Each column of $R_b$ is polynomial in $b$, smooth compactly supported in space, and arbitrarily small in $\dot B^{-1}_{\infty,\infty}$ uniformly on the $b$ polydisc. For $m=1$ this follows by short-time continuity with $R_b=0$.

Suppose the claim holds through degree $m-1$. In each term of degree $m$ write $x^\alpha=x_i x^{\alpha-e_i}$ for some $\alpha_i>0$. For every coefficient of $v_\alpha(b)$ approximate it in $H^k$ by a sum of $\mathcal D(d e\otimes e)$ with smooth compactly supported $d$. This is V, Lemma 4.2. Indeed truncate a solenoidal coefficient $v$ to an annulus and take the symmetric tensor with Fourier transform

$$
i|\xi|^{-2}\big(\widehat v(\xi)\otimes\xi+\xi\otimes\widehat v(\xi)\big)
$$

there and zero elsewhere. Its projected negative divergence is the truncation. Cut off the tensor spatially in $H^{k+1}$ and expand in six real rank-one symmetric matrices spanning the symmetric matrices. The finite coefficient approximations give uniform approximation on the polydisc.

For each resulting scalar polynomial $d(b)$, choose $\chi$ smooth compactly supported and one on its spatial support. Set

$$
A=x_i\chi,\qquad B'=x^{\alpha-e_i}d(b).
$$

Use the three amplitudes $A+B',A-B',A-B'$ polarized in an orthonormal frame beginning with $e$, each with a perpendicular carrier. Their increments sum to $\mathcal D(AB'e\otimes e)$ since the residual tensor is a scalar matrix. Each wave is of degree at most $m-1$ in $x$ and has no constant term in $x$. Crucially, when $m>2$, its linear term is allowed to survive in the initial data.

We can make the columns of the linear part of this sum of waves as small as desired in the stated Besov norm. Replace each amplitude by $J$ copies scaled by $J^{-1/2}$ with separate frequencies. This preserves the total increment. For a linear coefficient $d_0$ of an unscaled amplitude, the curl gives

$$
2^{-j}\|\Delta_j W_N(d_0)\|_\infty
\lesssim \int_{|\xi|\asymp 2^j}
\big(|\widehat d_0(\xi-Nn_0)|+|\widehat d_0(\xi+Nn_0)|\big)\,d\xi.
$$

This is uniformly bounded by the $H^2$ norm of $d_0$. On bands missing $[N/2,2N]$ in radius, the sum over $j$ is $O(N^{-1/2}\|d_0\|_{H^2})$ by the Fourier tail estimate and finite overlap. Choose $J$ large first. Separate the near bands of all carriers so at most one contributes at each $j$, and increase frequencies until the sum of the remaining tails is small. These choices hold uniformly over $b$.

With those constraints, choose the waves to approximate the degree $m$ increment on the background of lower degrees of $P$. Fix this evolution. Its full input is a polynomial of degree at most $m-1$ in $x$ with linear part $L^0_b x$ plus the small linear term just estimated. Apply induction to this input to within the continuation tolerance for the fixed evolution, using the remaining size and time budgets. Concatenating the two evolutions proves the claim. The actual initial datum is linear in $x$ throughout.

### Derivatives, moments and independence

Approximate $w$ on $K\times B$ in $C^r$ by a polynomial with no terms of degree below two in $x$. To see this, extend $w/|x|^2$ by a smooth cutoff supported in its domain away from zero, approximate by polynomials and multiply by $|x|^2$. For the Banach-valued polynomial approximation, Gaussian convolution converges with all prescribed derivatives on compacta and its entire extension has Taylor polynomials converging with derivatives on compacta. Smooth the finitely many spatial coefficients by the heat semigroup.

Apply the claim with $L^0_b=0$. For the fixed resulting short time, complex solution dependence is holomorphic on the interior of the polydisc. Cauchy's estimates turn uniform errors into $C^r$ errors on $K\times B$. This use of complex parameters imposes no complex initial fields at real arguments.

To cancel moments up to a fixed order, replace each launch column $f$ by $f-\chi_R*f$ with $\chi_R(y)=R^{-3}\chi_0(y/R)$, where $\chi_0$ has mass one and all required positive-order moments zero. Such a function is a linear combination of dilates of one smooth compactly supported mass-one function by a Vandermonde system. The binomial formula cancels the moments. The change tends uniformly to zero in $H^k$ by the $L^1$ bounds on the compactly supported polynomial families and the $L^2$ bounds on derivatives of $\chi_R$. The embedding $H^k\hookrightarrow\dot B^{-1}_{\infty,\infty}$ follows from the dyadic Bernstein estimate. Finally add to each column a tiny nonzero smooth solenoidal field supported in its own ball disjoint from all other supports, with the same moment conditions, for example a sufficiently high spatial derivative of a compactly supported curl. This gives independence for all $b$. Both changes preserve arbitrarily accurate approximation by continuity on the compact complex input family followed by the same Cauchy estimate. This proves Theorem 2.

## 3. Fitting a whole family and all its prescribed jets

First, every compact subset $C$ of $M$ has a neighborhood on which $\Psi$ admits a smooth section $a$ taking values in a finite-dimensional subspace of $C^\infty_{c,\sigma}$. To prove this, let $A(y)$ be the continuous ancient slice for $y\in C$. The fitting map on $E$ near these states has surjective derivative. Smooth compactly supported solenoidal fields are dense in $E$, as in V, Theorem 7.7. Thus finitely many such directions span a space $V_0$ on which the derivatives are onto at all $A(y)$, by openness and compactness.

For $f$ near $A(y)$ and target $y$ write $H(f,y)=\exp_y^{-1}\Psi(f)$ in a Riemannian metric on $M$. With $D$ the derivative in $f$ restricted to $V_0$, set $R(f,y)=D^*(DD^*)^{-1}$ using a fixed Euclidean metric on $V_0$. Solve

$$
H(f+R(f,y)u,y)=0,\qquad u\in T_yM .
$$

At $(A(y),y,0)$ the derivative in $u$ is the identity. Compactness gives a uniform small ball of uniqueness and a smooth small solution near the compact graph. Explicitly the map $u\mapsto u-H(f+R(f,y)u,y)$ has derivative norm below $1/2$ on a sufficiently small such ball and sends its center within half the radius of zero. Approximate $A(y)$ in $E$ by a smooth finite sum of fixed compactly supported solenoidal fields with smooth partition-of-unity coefficients near $C$. Applying the correction to that approximation gives $a(y)$, proving the assertion without requiring differentiability of the original ancient slice.

At the finitely many marked points take disjoint small neighborhoods with target charts containing their images. Introduce a real vector $b$ indexing all components of all derivatives through order $r$ at the marked points. In the charts add the corresponding Taylor polynomials centered at those points, times smooth cutoffs equal to one nearby. For $b$ in a sufficiently small closed ball this gives a smooth family $G_b$ with $G_0=G$ and jet vector $j(G_b)=j(G)+b$. Use the section on a compact neighborhood of the images.

Apply Theorem 2, at order $r+1$, to $w(x,b)=a(G_b(x))$. The positive-time fields stay in the open basin and their event maps approximate $G_b$ in $C^{r+1}$ by smoothness and compactness. Returning to the launch adds only $s$ to the lifetime. Thus

$$
J(b)=j\big(x\mapsto\Psi(L_b x)\big)-j(G)
$$

is arbitrarily $C^1$ close to the identity on this ball. The map $b\mapsto b-J(b)$ is a contraction into the ball for sufficiently good approximation. Its fixed point tends to zero as the errors vanish, and the derivative of $J$ there is invertible. This proves both exact interpolation and the submersion assertion. For an empty set of marked points omit $b$. Theorem 1 follows.

### Exact jets at regular times, including the zero flow

**Theorem 2A (unconditional).** Let $\Lambda:H^4_\sigma\to\mathbb R^m$ be any bounded linear surjection. Let $K\subset\mathbb R^n$ be compact, now possibly containing zero, and let $G$ be smooth into $\mathbb R^m$ near $K$, with $G(0)=0$ if $0\in K$. For any finite $r$ and finite $A\subset K$, at an arbitrarily short common regular time $s>0$ the map

$$
x\longmapsto\Lambda(S_s(Lx))
$$

can be made arbitrarily close to $G$ in $C^r(K)$ with exact $r$-jets at $A$. The map from the ordered fields to those jets is a submersion onto the space of jets with the forced constant value at zero removed. The fields can be chosen independent, smooth and compactly supported. When $0\notin K$ the size and moment conditions of Theorem 1 are available.

Choose a linear right inverse $V$ of $\Lambda$ with smooth compactly supported solenoidal columns, possible by density and finite dimensionality. For density in $H^4_\sigma$, truncate to Fourier annuli, write each truncation as the curl of an $H^5$ potential by inverting curl on the annulus, and approximate that potential by smooth compactly supported fields in $H^5$. Introduce the jet parameters $b$ and perturbed target $G_b$ as in Section 3, omitting the constant variations at the origin and keeping cutoffs for other points away from the origin. If $0\notin K$, apply Theorem 2 to $VG_b$ at order $r+1$.

When $0\in K$, approximate $VG_b$ directly by polynomials in $(x,b)$ with smooth compactly supported solenoidal coefficients by approximating the finite-dimensional $G_b$ first. Subtract their values at $(0,b)$, preserving arbitrary accuracy through order $r+1$ since $G_b(0)=0$ identically. The polynomial claim of Section 2 applies with the entire linear term retained as background. The proof by Cauchy estimates and the final disjoint perturbations still apply. No smallness is needed for that background. In both cases applying $\Lambda$ gives the same $C^1$ approximation of the jet map in $b$ used in Section 3. The contraction there proves the result, since $S_s(0)=0$ automatically. Only the short-time estimates of Section 2 and the finite-dimensional contraction are used.

In particular take $\Lambda$ to evaluate the first velocity component at any distinct spatial sites $z_1,\ldots,z_m$. These functionals are bounded by Sobolev embedding. A lift of the $j$th coordinate vector is the curl of

$$
(0,0,(y_2-z_{j,2})\chi_j(y)),
$$

with disjoint cutoffs equal to one near their respective sites. Thus at the trivial solution the entire list of positive-order derivatives through any fixed order can be assigned simultaneously to these fixed measurements.

### Prescribed places and times at the zero flow

**Theorem 2B (unconditional).** Fix any finite list of distinct triples $(z_j,\tau_j,h_j)$ consisting of a point in $\mathbb R^3$, a time $\tau_j>0$ and a nonnegative integer. For any $r\ge1$ prescribe arbitrary real polynomials $p_j(x)$ of degree at most $r$ with zero constant terms. There are linearly independent smooth compactly supported solenoidal fields defining $L$ such that

$$
j_0^r\left[x\mapsto
\left.\partial_t^{h_j}(S_t(Lx))_1(z_j)\right|_{t=\tau_j}\right]=p_j
\quad\text{for every }j.
$$

Here $j_0^r$ is the Taylor polynomial at zero. The solutions are regular through all the observations in a neighborhood of $x=0$. The map from the ordered fields to these jets is a submersion onto the indicated space. In particular one can use a **single spatial point** at any prescribed distinct positive times, with no time derivatives.

**Proof.** Let $\Phi_s(v)$ be the list of observations starting from $v$ at time $s$, made at elapsed times $\tau_j-s$, for $0\le s<\frac12\min_j\tau_j$. Near zero in $H^k_\sigma$ with $k>2\max_j h_j+5$, these maps are smooth in the data with derivatives continuous jointly in the data and $s$. Indeed on the bounded observation interval the mild equation is a contraction on a small ball in continuous $H^k$ paths by the integrable heat gradient bound, with smooth dependence on the initial datum. Repeated use of the evolution equation gives time derivatives through order $h$ in $H^{k-2h}$ by Sobolev multiplication, and point evaluation is continuous there for the orders used. The solution at zero is identically zero.

The derivative $D\Phi_0(0)$ consists of the first components of $\Delta^{h_j}e^{\tau_j\Delta}v$ evaluated at $z_j$. These functionals are linearly independent even on smooth compactly supported solenoidal fields. By density in $H^k_\sigma$ (use the annulus argument above with $k$ in place of 4), a relation with coefficients $a_j$ would give

$$
\mathbb P(\xi)e_1
\sum_j a_j(-|\xi|^2)^{h_j}e^{-\tau_j|\xi|^2}e^{i z_j\cdot\xi}=0
\qquad(\xi\ne0)
$$

by Fourier superposition, allowing complex test fields. Choose a unit direction perpendicular to no difference of distinct sites and not parallel to $e_1$. On this ray divide by the Gaussian of the smallest time with nonzero coefficient and the highest power of the radial variable at that time. The corresponding trigonometric polynomial with distinct frequencies tends to zero at infinity. Its mean squared modulus over $[0,R]$ tends to the sum of the squared coefficients by integration, a contradiction.

Choose a linear right inverse of $D\Phi_0(0)$ taking values in smooth compactly supported solenoidal fields. By the finite-dimensional inverse function theorem on its range, there is a smooth local section $a$ of $\Phi_0$ through zero in this range. Let $b$ range over a small closed ball in the vector space of polynomial lists of degrees one through $r$, writing $p+b$ for the perturbed targets. On a sufficiently small ball about $x=0$, the map $a((p+b)(x))$ is defined and vanishes at zero. Its $r$-jet in $x$ is a polynomial $P(x,b)$ in both variables, with smooth compactly supported coefficients, by Taylor expansion of $a$ at zero. Thus

$$
j_0^r\Phi_0(P(\cdot,b))=p+b .
$$

Apply the polynomial claim of Section 2 with its linear term retained, followed by the disjoint support perturbation and the complex Cauchy estimates there. We obtain $S_s(L_bx)$ arbitrarily close to $P$ in $C^{r+1}$ on the real parameter balls in $H^k$, with $s$ arbitrarily small. Shrink the $x$ ball first so the fields after preparation lie in the common regular neighborhood for $\Phi_s$. By compactness and continuity of the derivatives, the jets of $\Phi_s(S_s(L_bx))$ are arbitrarily $C^1$ close as functions of $b$ to $p+b$. The observations now take place at exactly the specified times. The contraction from Section 3 gives the required point and surjectivity on variations. This proves Theorem 2B.

## 4. Exact singularities and local algebras

Let $\mathcal E_n$ denote the real smooth function germs at $0\in\mathbb R^n$, and $\mathfrak m$ its maximal ideal. Vanishing through order $r$ is membership in $\mathfrak m^{r+1}$ by Taylor's formula with integral remainder.

**Corollary 3.** Let $g\in\mathfrak m$ with $\mathcal E_n/(\partial_1g,\ldots,\partial_ng)$ finite-dimensional. For every nonzero $x_0$ there are $L$ as in Theorem 1 and a local diffeomorphism $\phi$ fixing zero such that

$$
T(L(x_0+\phi(y)))-1=g(y)
$$

as germs.

Indeed, some $\mathfrak m^N$ is contained in the Jacobian ideal since the maximal ideal of a finite-dimensional local algebra is nilpotent. This also holds if the Jacobian ideal is the unit ideal. Apply Theorem 1 with time target $1+g$ in translated coordinates and constant site and pose, matching through order $N+1$. Write the resulting difference from $1+g$ as $h$. Since $h\in\mathfrak m^{N+2}$, we have $h=a^t\nabla g$ and $\nabla h=B\nabla g$ for $a$ vanishing through first order and $B$ vanishing at zero. For $0\le t\le1$ the vector field

$$
X_t=-[(I+tB)^{-1}]^{\mathsf T}a
$$

uses the inverse transpose and is smooth on a common neighborhood of zero. It vanishes to second order there. The local flow $\phi_t$ exists through time one after shrinking the neighborhood and satisfies $\frac{d}{dt}(g+th)(\phi_t)=0$. Take $\phi=\phi_1$.

**Corollary 4.** Let $A$ be a finite-dimensional commutative unital local $\mathbb R$-algebra with residue field $\mathbb R$. There are $n,m\ge1$ so that for every choice of distinct $\alpha_1,\ldots,\alpha_m>0$ and every $x_0\ne0$ in $\mathbb R^n$, some $L$ as above gives

$$
A\simeq\mathcal E_n\Big/\Big(T(\alpha_j L(x_0+y))-1\ \Big|\ 1\le j\le m\Big).
$$

All the indicated data at $y=0$ blow up at time one. Their sites and poses can also be chosen arbitrarily within the same class.

Choose generators of the maximal ideal of $A$ as a real vector space, allowing a zero generator for $A=\mathbb R$. Send the coordinate germs to them. This is a surjective algebra map by Taylor expansion truncated below a nilpotence index $N$ of the maximal ideal. Its kernel $I$ contains $\mathfrak m^N$ and has polynomial generators $p_1,\ldots,p_m$ obtained by lifting a basis of $I/\mathfrak m^N$ and adjoining all degree $N$ monomials. Nilpotence here and in Corollary 3 follows by stabilization of the powers and Nakayama's lemma.

At the distinct points $\alpha_j x_0$ prescribe the lifetime target

$$
x\mapsto 1+p_j(x/\alpha_j-x_0)
$$

on disjoint small neighborhoods. These targets are positive there. Theorem 1 through order $N$ gives a vector of time differences in the $y$ variables equal to $p+h$ where $h_j\in\mathfrak m^{N+1}\subset\mathfrak m I$. Hence $p+h=(I_m+B)p$ with $B(0)=0$. The matrix is invertible over the germ ring, giving equality of ideals. This retains the entire local algebra even when the joint zero set consists only of the marked point. For example $\mathbb R[u,v]/(u^2,uv,v^3)$ occurs with three prescribed multipliers.

**Corollary 4A (unconditional).** Every algebra in Corollary 4 is already the local algebra at the zero flow of simultaneous point measurements at time one. More precisely, for some distinct spatial sites $y_j$ and an injective linear $L$ with smooth compactly supported solenoidal columns,

$$
A\simeq\mathcal E_n\Big/\Big((S_1(Lx))_1(y_j)\ \Big|\ 1\le j\le m\Big).
$$

All the solutions are regular through time one for $x$ near zero. In fact the sites at time one can be fixed in advance, or the measurements may all take place at one fixed site at any prescribed distinct positive times.

Use the polynomial generators $p_j$ from the algebraic part of Corollary 4. Apply Theorem 2B to prescribe their $N$-jets at zero at the specified distinct space-time pairs. The matrix argument of Corollary 4 gives equality of ideals because the errors are in $\mathfrak m^{N+1}$. For example, taking $p=(u^2,uv,v^3)$ at one sensor at times one, two and three realizes $\mathbb R[u,v]/(u^2,uv,v^3)$ with basis $1,u,v,v^2$.

For an alternative proof allowing the sites to vary, apply Theorem 2A on a compact ball about zero with $G=p$, the first-component measurements at distinct $z_j$, and the $N$-jet prescribed at zero. The same inclusion $\mathfrak m^{N+1}\subset\mathfrak m I$ proves equality of ideals for the measured germs at time $s$. Rescale each solution to $\sqrt{s}\,u(st,\sqrt{s}\,y)$, replacing each initial column by its corresponding dilation. This gives time one and sites $y_j=z_j/\sqrt{s}$ while multiplying each generator by the unit $\sqrt{s}$. No stable profile or singular solution enters this argument.

Likewise every $g$ in Corollary 3 occurs up to smooth local coordinates as the first velocity component at one point at some positive regular time, at the zero parameter. Apply Theorem 2A to its $(N+1)$-jet and use exactly the vector field argument of Corollary 3.

## 5. Robust topology from one deadline

**Corollary 5.** Any connected compact smooth domain $D$ of full dimension in $\mathbb R^n$ occurs up to ambient isotopy as an isolated connected component of

$$
\{x\in\mathbb R^n:T(Lx)\le1\}.
$$

The same conclusion holds for every sufficiently small perturbation of the ordered fields in $H^3_\sigma$.

Translate the domain away from zero. On a compact neighborhood $K$ avoiding zero, choose a smooth defining function $\rho$ negative inside $D$, positive outside and equal to signed normal distance in a boundary collar. This is obtained by saturating signed distance to constants off a smaller collar. Require $D$ in the interior of $K$. Apply Theorem 1 with constant site and pose and with time target $1+c\rho$ for a sufficiently small $c>0$. For close enough $C^1$ approximation, the sign of $T(Lx)-1$ agrees with the sign of $\rho$ off the collar, and in the collar its derivative along the outward normal coordinate exceeds $c/2$. Each normal segment therefore has a unique zero, a smooth small graph over the boundary. Translation by this graph in the normal coordinate with a cutoff inside the collar yields the ambient isotopy, by making the graph height smaller than the reciprocal of the cutoff derivative bound. A positive gap near $\partial K$ isolates the component from every other point of the sublevel set outside $K$. Smoothness on the open basin and compactness of $L(K)$ preserve the inequalities and membership in the basin under small changes of the fields.

Every finite connected simplicial complex embeds as a subcomplex of a simplex and hence of a triangulated Euclidean space, by placing the simplex in a larger triangulation. A smooth compact regular neighborhood exists by M. W. Hirsch, [*Smooth Regular Neighborhoods*, Theorem 1](https://doi.org/10.2307/1970372), and collapses to the complex. Corollary 5 applies to that domain.

There is an unconditional regular counterpart. Replace $T(Lx)-1$ by the first velocity component at the spatial origin at a common regular time, and take the nonpositive sublevel set among parameters regular through that time. Theorem 2A with target $c\rho$ and the identical collar argument realize the same isolated components. Regular evolution is smooth in initial data on a neighborhood of the compact family, giving persistence for small $H^4$ perturbations. The dilation of Corollary 4A again gives observation time one, preserving all signs.

The singular sites themselves also exhibit arbitrary knots. For a smooth knot $\kappa:S^1\to\mathbb R^3$ use $n=2$, $K=S^1$, constant time and pose targets and site target $\kappa$ extended radially. The map

$$
\theta\mapsto z(f_1\cos\theta+f_2\sin\theta)
$$

is arbitrarily $C^1$ close to the knot. Projection from a tubular neighborhood then gives a degree-one local diffeomorphism onto the knot, so the image is a normal graph and ambient isotopic to it. This conclusion is stable under small $H^3$ changes as well. These topology assertions concern linear sections of the initial-data space and the first events along them. They make no assertion about the topology of a component in the unrestricted infinite-dimensional space.
