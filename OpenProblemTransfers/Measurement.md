# Exact stellar inclination and surface recovery from unresolved astrometry

We use a rigidly rotating unit sphere with a fixed surface brightness $I$, known rotation period and finite harmonic cutoff $L$. Data are exact. With the observer in direction $o$, the brightness is weighted by a continuous nonnegative axisymmetric function $K(n\cdot o)$, zero on the invisible hemisphere and nonzero somewhere. The photometric flux $F$, raw first moment $M$ and normalized photocentre $C$ are

$$
F(o)=\int_{S^2} I(n)K(n\cdot o)\,d\Omega,\quad
M(o)=\int_{S^2} I(n)K(n\cdot o)\bigl(n-(n\cdot o)o\bigr)\,d\Omega,
\qquad C(o)=M(o)/F(o).
$$

Multiplying a measured photocentre by simultaneous flux gives $M$. The standard no-limb-darkening kernel is $K(u)=u_+$, up to an overall constant. A known radial limb law $l(u)$ gives $K(u)=u_+l(u)$ on the visible side.

Taaki, Corrales and Hero assert in §2.4.2 of their published paper that the column space of the two-component raw first-moment operator at finite cutoff is invariant over interior inclinations, so every signal can be reproduced at every such inclination. Their Appendix B uses the standard kernel above, normalized by $1/\pi$. Theorem 1 gives an explicit counterexample to that column-space assertion in its stated model and a generic inclination inverse. The full surface at one orientation can still have a nontrivial null space. Deagan and Montet explicitly defer analytic photocentre integrals in their starry-based setting. Section 5 gives such a transfer, including occultation geometries for which the photometric integral is available. [Taaki–Corrales–Hero, §2.4.2 and Appendix B](https://arxiv.org/html/2601.11737v2), [Deagan–Montet, §4.1](https://academic.oup.com/mnras/article/548/2/stag675/8650716)

## 1. A scalar primitive for the astrometric vector field

Put $J(u)=\int_0^u K(v)\,dv$. For continuous $K$, differentiation in any tangent direction at $o$ gives

$$
M(o)=\nabla_{S^2} G(o),\qquad
G(o)=\int_{S^2}I(n)J(n\cdot o)\,d\Omega .
$$

Indeed the tangent derivative of $n\cdot o$ in direction $w$ is $n\cdot w$, and the resulting linear functional on the tangent plane is represented by the tangential component of $n$. Differentiation under the integral holds on the compact sphere for bounded continuous $K$ and the finite harmonic map considered here. Both measurements are diagonal in harmonic degree before taking the known vector derivative. If $I=\sum_{\ell=0}^L I_\ell$ is the harmonic decomposition, the Funk–Hecke formula yields

$$
F(o)=\sum_{\ell=0}^{L} f_\ell I_\ell(o),\qquad
M(o)=\sum_{\ell=1}^{L} b_\ell\nabla_{S^2} I_\ell(o),\qquad
f_\ell=2\pi\int_{-1}^1 K(u)P_\ell(u)\,du,\quad
b_\ell=2\pi\int_{-1}^1 J(u)P_\ell(u)\,du ,
$$

where $P_\ell(1)=1$ is the Legendre polynomial. This gives exact all-inclination evaluation, including known polynomial limb laws by finite integration of monomials. [Han–Atkinson–Zheng, Funk–Hecke formula](https://homepage.math.uiowa.edu/~atkinson/papers/Identities%20paper.pdf)

For $K=u_+$, one has $J=u_+^2/2$. The nonzero flux multipliers are at the even degrees and degree $1$. The nonzero first-moment multipliers are at the odd degrees and degree $2$, with degree $0$ killed by the derivative. For integers $\ell>p\ge0$, Rodrigues' formula and $p+1$ integrations by parts give

$$
\int_0^1 u^p P_\ell(u)\,du
=\frac{(-1)^{p+1}p!}{2^\ell\ell!}
  \left.\frac{d^{\ell-p-1}}{du^{\ell-p-1}}(u^2-1)^\ell\right|_{u=0}.
$$

Endpoint terms at $1$ vanish by the root of order $\ell$. Earlier terms at $0$ vanish by the factor of $u$. The derivative on the right is zero exactly when its order is odd. Taking $p=1,2$ gives the high-degree rules. The low degrees follow by direct integration.

## 2. Inclination from two components at one rotation harmonic

**Theorem 1.** Consider one unobscured view of a degree-$L$ brightness map. Let

$$
s=\max\{\ell:1\le\ell\le L,\ b_\ell\ne0\}.
$$

Assume $s$ exists and the coefficient of the sectoral harmonic $Y_s^s$ is nonzero. Then the two first moments determine the inclination $i\in(0,\pi)$ between the rotation axis and the line of sight. This holds among all competitors at the given cutoff. If the sky-plane orientation is uncalibrated up to a rotation, the same measurements recover the projected rotation-axis line and the inclination with rotation handedness in an oriented sky frame with a fixed time convention. In the raw first-moment model $2s+1$ distinct phase samples suffice.

In the body frame use polar angle $i$ and observer longitude $\phi$, increasing according to the chosen rotation convention. The two tangent components of the gradient are $\partial_i G$ and $(\sin i)^{-1}\partial_\phi G$. Using the convention $e^{\mathrm{i}m\phi}$, order $m=s$ in either component comes from degree $s$ alone, since every degree above $s$ has zero astrometric multiplier and degrees below $s$ have no such order. The sectoral harmonic is proportional to $\sin^s i\,e^{\mathrm{i}s\phi}$. Thus its complex Fourier vector in the meridional–azimuthal frame is

$$
W=A(\cos i,\mathrm{i})^{\mathsf T},\qquad A\ne0.
$$

It gives $\cos i=\mathrm{i}W_{\rm mer}/W_{\rm az}$ in this frame. In a rotated oriented detector frame, write $W=A R(\cos i,\mathrm{i})^{\mathsf T}$, $R\in\mathrm{SO}(2)$. The real symmetric matrix $\operatorname{Re}(WW^*)$ has eigenvalues $|A|^2\cos^2 i,|A|^2$. Its smaller-eigenvalue line is the projected spin-axis line. The ratio of eigenvalues gives $|\cos i|$, and $-\operatorname{Im}(W_1\overline{W_2})/|A|^2$ gives its sign and value with the chosen conventions. A reversed time convention conjugates the Fourier coefficient and changes the corresponding handedness convention. The axis line has its usual $180^\circ$ ambiguity. Trigonometric interpolation extracts the coefficient because $M$ has phase frequencies through order $s$.

The ratio also identifies $i$ under an unknown continuous axisymmetric limb law if the cutoff $L$ is known and a nonzero order-$L$ first moment is observed. Only degree $L$ contributes at that order under any such limb law. Its unknown multiplier $b_L$ enters only the common factor $A$, and the observed nonzero coefficient already verifies that this factor is nonzero.

For a positive-brightness example take $L=3$, standard kernel, and

$$
I(n)=1+\varepsilon\operatorname{Re}(n_x+\mathrm{i}n_y)^3,\qquad 0<|\varepsilon|<1 .
$$

The cubic is a sectoral harmonic and $b_3=\pi/24\ne0$. At each interior inclination the order-three line in the two-component data is exactly the line spanned by $(\cos i,\mathrm{i})$, and these lines differ for different inclinations. In the paper's coordinates their tilt $\beta$ satisfies $\cos i=\sin\beta$ on the stated range. Their reduction removes high-order rows where the two channels are proportional. Reconstructing the removed rows requires the inclination-dependent proportionality, so invariance after deleting them does not imply invariance of the original column spaces. The example lies in their finite-cutoff, strictly positive brightness, rigid-rotation model. [Taaki–Corrales–Hero, equations (20)–(22)](https://arxiv.org/html/2601.11737v2)

For the no-limb kernel and $s\ge5$, there is also an exact description at generic interior inclinations $0<i<\pi/2$. At order $s-1$ the only active degree is $s$. Its associated Legendre factor is proportional to $\cos i\sin^{s-1}i$, so its meridional–azimuthal ratio multiplied by $\mathrm{i}$ is

$$
\frac{s\cos^2 i-1}{(s-1)\cos i}.
$$

This is strictly increasing as a function of $\cos i>0$. A nonzero order-$s-1$ signal therefore suffices with calibrated sky directions even if order $s$ vanishes. For $1\le m\le s-2$, degrees $s,s-2$ are both active. Their coefficient vectors are independent except at zeros of the Wronskian of their associated Legendre functions. Those functions are independent because $P_\ell^m(x)=(1-x^2)^{m/2}$ times a polynomial of degree $\ell-m$ and nonzero leading coefficient. The Wronskian is a nonzero polynomial times a common nonzero factor on the interval. Excluding the resulting finite set, each lower nonzero order has arbitrary two-component data. At order zero the azimuthal component is zero and degree $1$ spans the meridional one. This gives real rank $4s-3$ and identifies the two top-order line constraints. Adding a constant to any real map producing these raw first moments can make the brightness positive while preserving the first moments.

## 3. Recovering missing flux from the normalized photocentre

**Theorem 2.** Suppose the assumptions of Theorem 1 hold and $F>0$ along the observed rotation. For generic brightness coefficients at every fixed interior inclination, the two normalized photocentre components alone determine $F$ and $M$ up to a common scalar, and hence determine the inclination. At most $2(L+s)+1$ distinct phase samples suffice.

Write $z=e^{\mathrm{i}\phi}$ and regard $F,M_1,M_2$ as Laurent polynomials with supports in $[-L,L]$ and $[-s,s]$, respectively. Suppose $\gcd(F,M_1,M_2)=1$ in $\mathbb C[z,z^{-1}]$. If another triple produces the same centroid, then $F M'_h=F'M_h$ for each component. Unique factorization gives $F\mid F'$, so $F'=TF$ and $M'_h=TM_h$. At least one real channel has nonzero coefficients at both $-s,s$. The smallest and largest exponents separately add under multiplication of nonzero Laurent polynomials. The cutoff bound on that channel of $M'$ forces $T$ to be a constant. The ratio for inclination is invariant under that scalar.

The coprimality condition is generic. In the calibrated frame choose an $I$ with nonzero sectoral coefficient. Its azimuthal moment has both extreme coefficients nonzero. Varying the constant brightness changes $F$ by a nonzero scalar multiple of that constant, since $f_0\ne0$ for a physical nonnegative nonzero kernel, and leaves both first moments fixed. At most finitely many choices can make $F$ share a nonzero complex root with the azimuthal moment. The condition can also be expressed as the nonvanishing of a resultant of the polynomials obtained by multiplying by $z^L,z^s$, respectively. The multiplied azimuthal moment has nonzero constant and leading coefficients, so the fixed-degree resultant works even when the degree of the multiplied flux drops. This gives a nonempty polynomial-open set and permits positive surfaces by choosing a sufficiently large constant at the witness. A rigid real rotation of sky coordinates preserves simultaneous coprimality of $F$ with the two components.

For a finite reconstruction solve the linear equations $M_h(\phi_j)=F(\phi_j)C_h(\phi_j)$ in the Laurent coefficients up to common scalar. For any candidate, cross-multiplication against the genuine pair is a Laurent polynomial supported in $[-(L+s),L+s]$. At $2(L+s)+1$ distinct phases it vanishes identically. The preceding argument then makes the solution space one-dimensional, including the zero solution. If the candidate flux is zero the same cross-multiplication makes its two moments zero.

In the degree-three example of §2 the flux is constant because $f_3=0$, and coprimality is automatic. It also gives a normalized-photocentre counterexample to inclination ambiguity at every interior inclination under the same finite cutoff, even without saved flux measurements.

## 4. An optimal number of inclinations for full map recovery

**Theorem 3.** Without limb darkening, known and generically chosen $r=\lfloor L/2\rfloor+1$ interior inclinations suffice to recover any degree-$L$ map from paired flux and astrometric curves of the same fixed surface. Fewer inclinations fail for some strictly positive surfaces. The observation phases and sky axes for the curves are aligned. At each inclination $2L+1$ distinct phases suffice. The theorem concerns several views of the same ideal map. [Deagan–Montet, numerical multi-inclination recovery in §5.3](https://arxiv.org/html/2601.11707v2)

For the lower bound take only axisymmetric maps, a real vector space of dimension $L+1$. Each inclination gives one constant flux and one constant meridional first moment, and its azimuthal first moment is zero. Thus $2r\ge L+1$ is necessary. When it fails a nonzero null map can be added with small amplitude to a positive constant surface to give two positive maps with the same data, including their normalized photocentres.

For sufficiency separate phase orders by Fourier interpolation. Write $x=\cos i$, and rescale the meridional channel by $-1/\sin i$ to obtain derivatives with respect to $x$. The basis functions for order $m\ge0$ are $P_\ell^m(x)$, absorbing harmonic normalizations in their coefficients. They are independent at distinct $\ell$. Their derivatives are independent when $m\ge1$, because all original functions vanish at $x=1$, ruling out a nonzero constant combination. For $m=0$, the derivatives of the nonconstant Legendre polynomials are independent by their distinct degrees. An independent family of real-analytic functions can be evaluated at generic distinct nodes with full column rank when the number of nodes is at least the number of functions. Indeed, evaluation rows span the full dual since a combination vanishing at all candidate nodes is identically zero. A resulting nonzero minor defines a dense open set. Finitely many orders can use the same nodes.

If $L=2e\ge2$, the meridional channel has at most $r=e+1$ active degrees at any order, namely the odd degrees and degree $2$, so it determines those coefficients. Use the flux channel to solve for the remaining even modes, which are at most $r$ per order. If $L=1$, the meridional channel identifies degree $1$ and flux then gives degree $0$. The constant case is immediate.

For $L=2e+1\ge3$, at $m\ge2$ the meridional channel has at most $r=e+1$ degrees and the flux has at most $r$, so both are recovered independently. At $m=1$, flux recovers its $r$ active degrees, including degrees $1,2$, leaving at most $e$ unknown odd degrees for the meridional channel. At $m=0$, both channels have $r+1$ degrees and share degrees $1,2$.

At order zero let the surface be $\sum_\ell a_\ell P_\ell$. The two null equations are

$$
\sum_{\ell\ {\rm even}} f_\ell a_\ell P_\ell(x_j)+f_1a_1x_j=0,\qquad
\sum_{\ell\ {\rm odd}} b_\ell a_\ell P_\ell'(x_j)+3b_2a_2x_j=0.
$$

Choose $x_j=\varepsilon u_j$ for distinct fixed positive nodes $u_j$ and small $\varepsilon>0$. Let $R_\varepsilon(x^2)$ be the unique even polynomial of degree at most $2e$ taking the values $x_j$ at these nodes. The two sums are even polynomials and must equal $-f_1a_1 R_\varepsilon(x^2)$ and $-3b_2a_2 R_\varepsilon(x^2)$, respectively, by interpolation. Write $u_\varepsilon$ for the coefficient of $P_2$ in $R_\varepsilon(x^2)$ in the even Legendre basis. Write $v_\varepsilon$ for the coefficient of $P'_1$ in its expansion in the odd-degree derivative basis.

A nonzero null vector would have both $a_1,a_2\ne0$ and would require

$$
\frac{3b_2f_1}{b_1f_2}\,u_\varepsilon v_\varepsilon=1
$$

by comparing those two coefficients. But $R_\varepsilon(y)=\varepsilon R_1(y/\varepsilon^2)$, and $R_1$ has degree $e$ with nonzero leading coefficient. It interpolates $\sqrt{y}$ at $e+1$ positive nodes, and degree at most $e-1$ would contradict Rolle's theorem applied $e$ times. The coefficients of $P_2$ and $P'_1$ in the respective expansions of $x^{2e}$ are both nonzero. For the former use orthogonality and $\int_{-1}^1 x^{2e}P_2(x)\,dx>0$. For the latter use the nonzero $P_1$ coefficient of the odd primitive $x^{2e+1}/(2e+1)$. Thus both coefficients $u_\varepsilon,v_\varepsilon$ grow in magnitude as nonzero multiples of $\varepsilon^{1-2e}$. For small $\varepsilon$ the displayed equality is impossible. This gives full rank at some inclinations and therefore generically. Intersecting with the other rank conditions completes the proof.

## 5. Exact astrometry from an analytic photometric integral

**Theorem 4.** For any known occultation mask and known limb weighting for which the analytic photometric operator can be evaluated on harmonics through degree $L+1$, the astrometric photocentre of every degree-$L$ map is obtained exactly using three evaluations of that same operator. This directly extends the starry analytic photometric method wherever it supports the given geometry and weight. [Deagan–Montet, §4.1](https://academic.oup.com/mnras/article/548/2/stag675/8650716), [Luger et al., starry](https://arxiv.org/abs/1810.06559)

At a given phase let $T$ be the flux functional with the appropriate visibility, limb law and occultation mask. With detector-plane unit axes $u,v$, the measured $F,M_u,M_v$ are $T(I),T((u\cdot n)I),T((v\cdot n)I)$, by definition of the projected coordinates. Multiplication by one linear coordinate takes degree $\ell$ to degrees $\ell+1,\ell-1$. For a homogeneous harmonic polynomial $H_\ell$ in $\mathbb R^3$,

$$
(u\cdot x)H_\ell(x)
 =\left[(u\cdot x)H_\ell(x)
       -\frac{|x|^2}{2\ell+1}\partial_u H_\ell(x)\right]
  +\frac{|x|^2}{2\ell+1}\partial_u H_\ell(x).
$$

The bracket is harmonic of degree $\ell+1$: the first term's Laplacian is $2\partial_u H_\ell$, and $\Delta(|x|^2\partial_u H_\ell)=(4\ell+2)\partial_u H_\ell$. The derivative is harmonic of degree $\ell-1$ and zero for the constant case. On the sphere $|x|^2=1$, giving the claimed degree transfer. This constructs the two input coefficient lists for $T$ by polynomial operations, with the same phase geometry and mask as the original flux evaluation. Divide by $T(I)>0$ for the normalized centroid. A known angular radius converts the normalized vector to sky-angle units. An unknown common scale cancels in the inclination ratio in Theorem 1.

The inverse statements use a finite harmonic model, known rotation phases and two calibrated components or a rigid unknown rotation of the sky frame as specified. These are mathematical proofs for exact observations. They make no quantitative claim about sensitivity near a vanishing top harmonic or under surface evolution.
