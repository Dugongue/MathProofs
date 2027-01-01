# Uniqueness of spiderweb central configurations and aligned polyhedral shells

For any number of circles, any number of rays at least two, any ordered list of positive masses per vertex on the circles and an optional mass at the center, there is **exactly one spiderweb central configuration up to similarity**. The proof works in space for aligned copies of any one Platonic solid. Even arbitrary assignments of vertex masses give at most one ordered shape. For regular polygons with at least four rays, we prove that the mass must be constant on each shell, even if the center of mass is unspecified.

This is an informal proof for a family of [ProofAtlas problem 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). General central configurations can have unrelated angular patterns and remain outside the result. [Hénot and Rousseau](https://arxiv.org/abs/1810.09915) establish uniqueness in particular ranges of rays and masses. For the spatial question see the [work on three nested regular polyhedra](https://www.sciencedirect.com/science/article/pii/S0393044008001861). The use of angular moments was suggested by §§1.2 and 2 of [OpenAI, Tidal observation and steering in the Newtonian N-body problem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Tidal-observation-and-steering-in-the-Newtonian-N-body-problem-December-29-2026/paper.pdf), released December 31. The argument here requires no dynamical conclusions from that preprint.

## 1. The ordered radii

Write $V$ for a finite subset of the unit sphere in $\mathbb R^3$ with at least two points. Assume a finite orthogonal group acts transitively on $V$, that $\sum_{v\in V}v=0$, and that the stabilizer of each $v$ fixes only the line $\mathbb Rv$ pointwise, in the sense that its common fixed space is this line. Examples include a regular planar polygon, an antipodal pair and the vertices of a Platonic solid. For a planar set include reflection in its plane. For the antipodal pair one may use the sign changes in an adapted orthonormal basis.

There are $s\ge1$ shells with positions $r_i v$ for $v\in V$, where $0<r_1<\cdots<r_s$. All copies have the same orientation. Let $m_0\ge0$ be the central mass, with zero denoting absence. For masses $m_a>0$ at the occupied positions $q_a$, write $C$ for the center of mass. Our convention for a Newtonian central configuration is

$$
\sum_{b\ne a}m_b\frac{q_b-q_a}{|q_b-q_a|^3}
=-\lambda(q_a-C),\qquad \lambda>0 .
$$

We fix $\lambda$, which removes scaling since a dilation by $d$ changes $\lambda$ by $d^{-3}$.

**Theorem 1.** If each vertex on shell $i$ has mass $m_i>0$, exactly one ordered tuple of radii is central. Its radii depend real analytically on the masses. For arbitrary positive vertex masses there is at most one tuple, namely the tuple for the average masses per vertex on each shell.

**Proof.** First assume constant masses on each shell, so $C=0$. The acceleration at $r_i v$ is fixed by the stabilizer and hence radial. Its radial coefficient is the same at all vertices of that shell. The acceleration at the origin, if occupied, is zero by the centroid condition. Consequently it suffices to vary the radii in

$$
\Phi=U+\frac{\lambda}{2}\sum_a m_a|q_a|^2,\qquad
U=\sum_{a<b}\frac{m_a m_b}{|q_a-q_b|}.
$$

Indeed each gradient in the positions equals the mass times the residual in the central equation, and the radial variation sums identical radial residuals with positive weights on that shell.

Set $x_i=\log r_i$. In the open convex chamber $x_1<\cdots<x_s$, the contribution of shells $i<j$ to $U$ is

$$
m_i m_j\sum_{\ell=0}^\infty
c_\ell \exp(\ell x_i-(\ell+1)x_j),\qquad
c_\ell=\sum_{v,w\in V}P_\ell(v\cdot w).
$$

Here $P_\ell$ is the Legendre polynomial. This is the [Legendre generating function](https://dlmf.nist.gov/18.12.E11) at $r_i/r_j<1$. By the [spherical harmonic addition theorem](https://dlmf.nist.gov/14.30.E9), for an orthonormal real basis of degree $\ell$ on the unit sphere,

$$
c_\ell=\frac{4\pi}{2\ell+1}
\sum_{k=1}^{2\ell+1}\left(\sum_{v\in V}Y_{\ell k}(v)\right)^2\ge0 .
$$

In particular these interactions are convex in the logarithmic radii. Derivatives of any fixed order converge locally uniformly, since $|P_\ell(t)|\le1$ on $[-1,1]$ by the same addition formula and the ratios are locally bounded away from one. The self-interaction of each shell and its central interaction together are a positive constant times $e^{-x_i}$. The inertia term is $\frac{\lambda}{2}|V|\sum_i m_i e^{2x_i}$. Thus the Hessian of $\Phi$ is positive definite everywhere in the chamber.

Sublevel sets stay away from zero radii by the self-interaction, from infinity by inertia and from equality of neighboring radii by the terms with $v=w$. Hence $\Phi$ has a minimum in the chamber. Strict convexity gives uniqueness and the invertible Hessian gives real analytic dependence by the implicit function theorem, including a local continuation at $m_0=0$.

For arbitrary given masses, rotate or reflect a central configuration by each group element, regarding this as a permutation of the masses at fixed positions. All such assignments solve the equations with the same $\lambda$. The equations are linear in the masses at fixed total mass, including the term $\lambda C$. Averaging therefore yields a central configuration with the same radii and the average shell masses. The first assertion now gives the bound. $\square$

This proves finiteness even if the mass assignment and shell order are unspecified, since there are only finitely many assignments of a fixed list. The averaging argument allowed the original center of mass to differ from the geometric center.

## 2. Tilting the shells

**Theorem 2.** Suppose $V$ spans at least a plane and the mass is constant on each shell. In the variables consisting of the $s$ logarithmic radii and independent spatial rotations of the shells modulo common rotation, the Hessian of $\Phi$ at the aligned solution has $s$ positive and $3(s-1)$ negative directions and zero kernel. If the polygons stay in the same plane and are allowed only planar rotations, the negative count is $s-1$.

**Proof.** For a rotation $Q$ write $M_\ell(Q)$ for the vector with entries $\sum_{v\in V}Y_{\ell k}(Qv)$. Its norm is independent of $Q$ by the addition formula. For two rotations $Q_i,Q_j$, the coefficient $c_\ell$ in the corresponding pair interaction becomes

$$
\frac{4\pi}{2\ell+1}\langle M_\ell(Q_i),M_\ell(Q_j)\rangle
=c_\ell-\frac{2\pi}{2\ell+1}
\|M_\ell(Q_i)-M_\ell(Q_j)\|^2 .
$$

The first angular derivatives at alignment vanish identically in the radii, so all mixed blocks vanish. For rotations $\exp(tA_i)$ with skew generators $A_i$, the angular second variation is nonpositive. Its vanishing forces

$$
DM_\ell(I)[A_i-A_j]=0
$$

for every pair and degree, by the squared differences and strictly positive radial factors. This argument already follows by keeping any one term of the nonnegative loss from alignment and taking the second derivative at zero.

For a skew matrix $A$ satisfying these equations for every degree, the derivative at zero of $\sum_{v\in V}f(\exp(tA)v)$ vanishes for every polynomial $f$ since its restriction to the sphere is a finite sum of spherical harmonics. Fix $v_0\in V$ and use

$$
f(x)=\big((x-v_0)\cdot A v_0\big)
\prod_{w\in V\setminus\{v_0\}}\frac{|x-w|^2}{|v_0-w|^2}.
$$

All first derivatives at the other vertices vanish. The resulting derivative sum is $|Av_0|^2$, so $A$ annihilates every vertex. A skew matrix in dimension three that kills two independent vectors is zero. All $A_i$ are therefore equal, giving precisely the common rotations. The positive radial block was proved in Theorem 1. $\square$

In particular the solution is locally isolated even among configurations obtained by independently rotating and resizing those shells. The signature concerns this restricted space of deformations.

## 3. Which masses can occur on centered polygons?

**Theorem 3.** Suppose $V$ is the regular $p$-gon, $p\ge3$, and the actual center of mass is the geometric center. In any central configuration of these aligned shells, the masses on each odd polygon are constant. For even $p$ the only possible variation on a shell is alternation between two masses.

**Proof.** Write $\theta_l=2\pi l/p$ and
$\widehat m_j(k)=p^{-1}\sum_l m_{j,l}e^{-ik\theta_l}$.
The tangential acceleration at every vertex vanishes because the right side of the central equation is radial. In the tangential sum the term of angular offset zero contributes zero, with the self term omitted. Taking Fourier coefficients on the cyclic group gives, for $1\le k<p/2$,

$$
\sum_{j=1}^s K_k(r_i,r_j)r_j\widehat m_j(k)=0,\qquad
K_k(r,R)=\sum_{l=1}^{p-1}
\frac{\sin\theta_l\sin(k\theta_l)}
{(r^2+R^2-2rR\cos\theta_l)^{3/2}} .
$$

Indeed the angular numerator before transforming is $r_j\sin\theta_l$, and pairing opposite offsets cancels the real part of the Fourier factor.

We show that each kernel gives a strictly positive definite matrix at distinct radii. Put $d=\log r-\log R$. Removing the positive factors $(2rR)^{-3/2}$, expand the remaining kernel as

$$
\sum_{b\ge0}\frac{(3/2)_b}{b!}
\frac{S_b}{(1+\cosh d)^{b+3/2}},\qquad
S_b=\sum_{l=0}^{p-1}\sin\theta_l\sin(k\theta_l)(1+\cos\theta_l)^b .
$$

The expansion converges even at $d=0$ because $l=0$ is absent before expansion and all other ratios $(1+\cos\theta_l)/(1+\cosh d)$ are strictly below one. The zero summand is harmless in each $S_b$.

Define $a_b(j)=p^{-1}\sum_l(1+\cos\theta_l)^b\cos(j\theta_l)$. Then $S_b=p(a_b(k-1)-a_b(k+1))/2$. The sequence $a_0$ is the unit point mass at zero on the cycle. The recurrence

$$
a_{b+1}(j)=a_b(j)+\tfrac12 a_b(j-1)+\tfrac12 a_b(j+1)
$$

preserves symmetry and decrease with cyclic distance from zero. Indeed the adjacent differences $\delta_j=a_b(j)-a_b(j+1)$ satisfy the same recurrence, with $\delta_{-1}=-\delta_0$ and $\delta_h=-\delta_{h-1}$ for even $p=2h$, or $\delta_h=0$ for odd $p=2h+1$. Thus all $\delta_0,\ldots,\delta_{h-1}$ stay nonnegative. The distance of $k+1$ from zero exceeds $k-1$, so $S_b\ge0$, with strict inequality at $b=k-1$ by the walk of $k-1$ steps to $k-1$ and impossibility of reaching $k+1$ that soon.

Finally for $\alpha>0$,

$$
(1+\cosh d)^{-\alpha}
=\frac{(2rR)^\alpha}{\Gamma(2\alpha)}
\int_0^\infty t^{2\alpha-1}e^{-tr}e^{-tR}\,dt .
$$

This is strictly positive definite on distinct radii, since the exponentials $e^{-tr_i}$ are linearly independent, as is seen successively by the slowest decay at infinity. The positive diagonal factors and the sum with at least one positive coefficient preserve strict positivity. Hence all displayed Fourier modes vanish on every shell. Reality removes their conjugates as well, leaving only the constant and, for even $p$, the alternating mode. $\square$

## 4. Mass rigidity without a centering assumption

**Theorem 4.** For aligned regular polygons with $p\ge4$, a positive mass assignment admits a central configuration if and only if the masses on each shell are constant. In that case the unique shape is given by Theorem 1. The center of mass need not be prescribed.

**Proof.** Identify the plane with $\mathbb C$. At the vertex $r_i e^{i\theta_n}$ multiply the acceleration equation by $e^{-i\theta_n}$. Its right side becomes $-\lambda r_i+\lambda C e^{-i\theta_n}$, with modes only $0,-1$. A mass on shell $j$ at angular offset $\theta_l$ now contributes with numerator $r_j e^{i\theta_l}-r_i$. A possible central mass contributes only to mode zero. For $k\ne0,-1$ modulo $p$, taking the Fourier coefficient in $n$ therefore gives

$$
\sum_j T_k(r_i,r_j)\widehat m_j(k)=0,\qquad
T_k(r,R)=\sum_l'
\frac{R\cos((k+1)\theta_l)-r\cos(k\theta_l)}
{(r^2+R^2-2rR\cos\theta_l)^{3/2}} .
$$

The prime omits $l=0$ only when $r=R$. Opposite offsets cancel the imaginary parts of the kernel after multiplication by $e^{ik\theta_l}$.

Let $H_k$ be the symmetric part of this real matrix. The offset zero cancels between its two entries even when $r\ne R$. In the expansion of Section 3 we thus obtain

$$
H_k(r,R)=\frac p2\sum_{b\ge0}\frac{(3/2)_b}{b!}
\big(a_b(k+1)-a_b(k)\big)
\frac{(2rR)^b}{(r+R)^{2b+2}} .
$$

Indeed the symmetric numerator is $(r+R)(\cos((k+1)\theta_l)-\cos(k\theta_l))/2$, and $1+\cosh d=(r+R)^2/(2rR)$. Every radial matrix in this series is strictly positive definite by the same exponential integral, now with weight $t^{2b+1}/\Gamma(2b+2)$ and diagonal factors $r^b,R^b$.

For $k=1$ the coefficients are nonpositive by cyclic monotonicity and strictly negative at $b=1$, since $2$ has cyclic distance two. Hence $H_1$ is negative definite. A real matrix with definite symmetric part has trivial complex kernel by taking the real part of its Hermitian quadratic form. Thus every $\widehat m_j(1)$ vanishes. Reality gives the same for mode $-1$, so $C=0$ by summing the mass-weighted positions. Theorem 3 now applies.

For even $p=2h$, the remaining mode $h$ is also different from $0,-1$. Here $a_b(h+1)=a_b(h-1)\ge a_b(h)$ with strict inequality at $b=h-1$. Thus $H_h$ is positive definite and every alternating coefficient vanishes. This proves necessity, and Theorem 1 gives sufficiency. $\square$

The exclusion of $p=3$ in this statement is essential. On a single equilateral triangle without a central mass, all three distances are equal, so arbitrary positive vertex masses satisfy the central equation.
