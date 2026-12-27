# A mixed strain and translation test for periodic intensities

Use the mean-one periodic intensity setting of [Periodic intensity](PeriodicIntensity.md). Write $f=u^3$, $F=\langle u^4\rangle$, $\alpha=4C/3$ with $C=C_{\rm LO}$, and let $v$ be the mean-zero periodic Coulomb potential of $f$. Assume $v-\alpha u$ is constant. Thus $u>0$ is smooth by elliptic regularity and

$$
-\alpha\Delta u=4\pi(u^3-1),\qquad
\langle\nabla u\otimes\nabla u\rangle=\tfrac13\langle|\nabla u|^2\rangle I.
$$

The conditional configurations need not be periodic. This informal note tests a change of period shape together with a common random translation of all points. It excludes the small nonconstant branch near the first cubic eigenvalue, including patterns varying equally along all three axes.

## A spectral inequality in every orthonormal basis

Fix orthonormal axes $e_1,e_2,e_3$. For a reciprocal vector $q\ne0$ in cycles per length write $n=q/|q|$, $n_i=e_i\cdot n$, and normalize Fourier coefficients by cell average. Then

$$
\boxed{
64\pi^2\left[\sum_{q\ne0}|f_q|^2
\left(\sum_{i=1}^3 n_i^4-\frac13\right)\right]^2
\le \frac{40}{3}\alpha C F
\left\langle\sum_{i=1}^3(\partial_{e_i}u)^4\right\rangle .} \tag{1}
$$

We first compute a trace over the space of real symmetric trace-free $3\times3$ matrices with the Frobenius inner product. If $A$ runs through an orthonormal basis, then for any unit $n$,

$$
\sum_A(n^\top A n)^2=2/3,\qquad \sum_A |An|^2=5/3.
$$

These follow by projecting $nn^\top$ onto the trace-free subspace and by rotational invariance of $\sum_A A^2$, whose trace is five. Consequently for a radial function $h$ and $D_r=r\partial_r$,

$$
\sum_A\left.\frac{d^2}{ds^2}\right|_{s=0}h(|e^{sA}z|)
=\tfrac23(D_r^2+3D_r)h(r),\quad r=|z|>0.
$$

Take the fixed-count cover approximations of [Periodic intensity](PeriodicIntensity.md), with negative point energy $J_k$ per volume, including the regular self term, and intensity converging to $f$ uniformly in essential supremum and in periodic Hartree norm per volume. Deform both points and periods by $e^{sA}$ and write $J_k(sA)$ for the result. We claim

$$
\sum_A\left.\frac{d^2}{ds^2}\right|_{s=0}J_k(sA)=-\tfrac43 J_k(0). \tag{2}
$$

Indeed use the heat splitting in that note with parameter $a>0$ and put $E=a\partial_a$. On the direct kernel $r^{-1}\operatorname{erfc}(\pi r/\sqrt a)$ the operator $D_r$ acts as $-1-2E$. On the reciprocal kernel $e^{-ar^2}/(\pi r^2)$ it acts as $-2+2E$. The opposite sign of strain on reciprocal vectors does not affect second derivatives. In both cases $D_r^2+3D_r$ acts as $-2-2E+4E^2$. This polynomial kills both the central term proportional to $a^{-1/2}$ and the background term proportional to $a$. The entire splitting is independent of $a$, giving (2).

For completeness, limits of the second variations can be taken here. For symmetric trace-free $B$ near zero, derivatives to order three of $J_k(B)$ are bounded uniformly in $k$. In the direct Gaussian integral each differentiated integrand is bounded by a constant times $(1+z^6r^6)e^{-z^2r^2/2}$, with integration variable $z$, hence by a constant times $e^{-z^2r^2/4}$. The reciprocal bound is a constant times $e^{-a|q|^2/4}/|q|^2$. As in the companion note the corresponding positive sums at $4a$ and $a/4$ are uniformly bounded by the heat splitting at zero strain. The same estimates justify the parameter derivatives above at fixed $a$. Thus after a subsequence $J_k(B)$ converges in $C^2$ on a smaller closed neighborhood to $J(B)$, retaining (2).

For a periodic intensity $p$ define its strained Hartree energy per volume

$$
D_B(p)=\sum_{q\ne0}\frac{|p_q|^2}{2\pi |e^{-B}q|^2}.
$$

For a unit vector $e$ let $P_t$ be convolution with a centered Gaussian of variance $2t$ along $e$, modulo the original period lattice, with $P_0$ the identity. Before straining, translate every point of a sampled row by the same such displacement. Its point energy is unchanged even after strain. The cover bound and passage to the limit give

$$
\mathcal E(B,t)=J(B)+D_B(P_t f)-C\langle (P_t f)^{4/3}\rangle\le0,\qquad
\mathcal E(0,0)=0 . \tag{3}
$$

In fact the same translation on each larger torus acts on the intensity by Fourier multipliers of modulus at most one, preserving Hartree convergence, and is a contraction in the supremum norm. The strained Hartree multipliers relative to the original kernel are uniformly bounded. Since $\det e^B=1$, the density power is unchanged by strain.

Put $S(A)=-\partial_s^2\mathcal E(sA,0)|_{s=0}$. It is a nonnegative quadratic form. Equation (2) and the radial trace formula on $r^{-2}$ give

$$
\operatorname{tr} S=\tfrac43(J(0)+D_0(f))=\tfrac43 CF.
$$

The right derivative in $t$ in (3) vanishes at the origin because $v-\alpha u$ is constant and $h=\partial_e^2 f$ has zero integral. The negative second derivative there is

$$
Q_e=\tfrac{\alpha}{3}\langle h^2/u^2\rangle
-\alpha\langle h\,\partial_e^2u\rangle
=10\alpha\langle(\partial_e u)^4\rangle .
$$

Indeed the term involving $\partial_e^4 f$ integrates against a constant, and the potential of $h$ is $\partial_e^2v=\alpha\partial_e^2u$. Substitute $h=3u^2\partial_e^2u+6u(\partial_e u)^2$ and integrate by parts. All right derivatives exist by smoothness and strict positivity. Differentiating the Hartree multiplier in the two parameters gives the mixed derivative

$$
M(A,e)=-8\pi\sum_{q\ne0}|f_q|^2(e\cdot n)^2(n^\top A n).
$$

Since the strain derivative also vanishes, the paths $B=stA$ in (3) for arbitrary real $s$ and $t\downarrow0$ imply $M(A,e)^2\le S(A)Q_e$.

Apply this to $A_i=e_i e_i^\top-I/3$ and $e=e_i$. The three matrices form a tight frame with frame operator the orthogonal projection onto the diagonal trace-free subspace in these axes. Hence $\sum_i S(A_i)\le\operatorname{tr}S$. Summing the mixed derivatives and applying Cauchy–Schwarz proves (1).

## Excluding small modulations at the first cubic eigenvalue

Let $\ell_*=\sqrt{\pi\alpha/3}$. There exists $\epsilon>0$ such that in the above setting, for a cubic period of side $\ell$,

$$
|\ell-\ell_*|+\|u-1\|_\infty<\epsilon
\quad\Longrightarrow\quad u=1,\qquad C=U.
$$

Indeed suppose nonconstant profiles approach this regime. Pull back to the unit cube by $x=\ell y$, put $\delta=\|u(\ell\,\cdot)-1\|_2$, and set $w=(u(\ell\,\cdot)-1)/\delta$. The equation becomes

$$
-\Delta_y w=\frac{4\pi\ell^2}{\alpha}
\big(u(\ell y)^2+u(\ell y)+1\big) w .
$$

The coefficients converge uniformly to $4\pi^2$. Interior periodic elliptic estimates first bound $w$ in $H^2$, hence in $L^\infty$, and then in $W^{2,p}$ for every finite $p>1$. A subsequence converges in $C^1$ to a unit $L^2$ eigenfunction of $-\Delta_y$ at $4\pi^2$. Its frequencies are the six coordinate unit vectors. The isotropic gradient tensor passes to the limit, so up to phase shifts this eigenfunction is $\sqrt{2/3}\sum_i\cos(2\pi y_i)$.

Let $V_f=\langle(f-1)^2\rangle$. Then $V_f/\delta^2\to9$ and the squared Fourier amplitudes of $f-1$, normalized by $V_f$, concentrate on these axes by $L^2$ convergence. The square bracket in (1) divided by $V_f$ therefore tends to $2/3$. The normalized right-hand moment satisfies

$$
\frac{\left\langle\sum_i(\partial_{e_i}u)^4\right\rangle}{V_f^2}
\ \longrightarrow\ \frac{(2\pi/\ell_*)^4}{162}
=\frac{8\pi^2}{9\alpha^2},
$$

using the fourth moment $3/8$ of a sine. Divide (1) by $V_f^2$ and use $F\to1$ and $\alpha=4C/3$. This would require $256\pi^2/9\le80\pi^2/9$, a contradiction. A constant profile forces $C=U$ by [Periodic intensity](PeriodicIntensity.md).

This argument does not exclude larger modulations, general reciprocal shells, or profiles without the stationary potential condition.
