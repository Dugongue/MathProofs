# Uniform spectral bounds for lattice Yang–Mills Hamiltonians

The relative error in the electric energies can be controlled by the interaction incident on one link, independently of volume, energy level and charge positions.

* [The first SU(2) band](Bands.md) gives the uniform dispersion estimate and the gap in the infinite spatial lattice limit.
* [Static sources](Charges.md) gives a shortest-string band, a many-source comparison for SU(N) and bounds at arbitrary coupling in bounded width.
* [Thermal traces](Thermal.md) gives a separate sufficient condition for a continuum gap, using finitely many uninserted partition functions at each scale under stated local convergence hypotheses.

The first two applications keep the spatial cutoff fixed. We have no proof of the thermal bound along the continuum scaling trajectory. The four-dimensional continuum mass gap remains open here.

## The relative bound

On a finite simple graph of girth at least $h\ge3$ put a compact connected Lie group $G$ with bi-invariant metric on each edge. Choose one orientation, with reversal denoting inversion. Use normalized product Haar measure. Set

$$
A=-\sum_e\Delta_e,\qquad H=A+V,\qquad
\Gamma(u,f)=\sum_e\nabla_e u\cdot\nabla_e f
$$

with bilinear dot product. The smooth real multiplier $V$ is invariant under $U_{xy}\mapsto g_xU_{xy}g_y^{-1}$. Impose equivariance under a fixed finite-dimensional unitary vertex representation, allowing the trivial scalar representation. The reference $E_0$ in all sectors is the scalar ground energy.

For a product irreducible representation $\pi$ let $S_\pi$ be its nontrivial edges, $c_{\pi e}$ its one-link Casimirs, $C_\pi=\sum_e c_{\pi e}$ and $c>0$ the least positive one-link Casimir. Write the Peter–Weyl expansion as

$$
f=\sum_\pi f_\pi,\qquad f_\pi(U)=\operatorname{Tr}(M_\pi\pi(U)),\qquad
a_\pi(f)=\|M_\pi\|_1,\qquad \|f\|_{\mathcal A}=\sum_\pi a_\pi(f)
$$

using the sum of singular values and summing coordinate norms for vector functions. Put

$$
b=\max_i\sum_{\pi\,\mid\, i\in S_\pi}a_\pi(V),\qquad
s=\frac1{2c\sqrt{h-1}},\qquad
\delta=\frac{1-\sqrt{1-8sb}}2 .
$$

**Theorem.** If $8sb<1$, every positive eigenvalue of $H-E_0$ in the specified sector belongs to an interval

$$
[(1-\delta)C_\pi,(1+\delta)C_\pi]
$$

for some positive electric energy allowed in that sector. Each separated finite group of intervals retains its total free multiplicity. The invariant gap is at least $(1-\delta)hc$ whenever an excited invariant state exists.

### Proof

Any matrix coefficient between vectors of norms $a,b'$ has Fourier norm at most $ab'$, by irreducible decomposition and Cauchy–Schwarz over copies. Tensor products and singular-value decomposition give submultiplicativity. The norm dominates the supremum norm. Smooth functions have summable blocks with any fixed Casimir power by Plancherel, $\|M_\pi\|_1\le\sqrt{\dim\pi}\|M_\pi\|_{\rm HS}$ and trace summability of sufficiently high inverse powers of $1+A$ on a compact manifold.

Differentiate two rank-one coefficients in an orthonormal frame on link $e$. Cauchy–Schwarz and the Casimir sum of squared derivative-vector norms give

$$
\|\Gamma_e(u_\pi,f_\sigma)\|_{\mathcal A}
\le\sqrt{c_{\pi e}c_{\sigma e}}\,a_\pi(u)a_\sigma(f).
$$

The output uses only $S_\pi\cup S_\sigma$ and vanishes unless both use $e$. Block projections commute with vertex actions. A nonconstant invariant block has at least $h$ active links, since an active vertex of degree one admits no invariant tensor. Thus for invariant $u_\pi$ and arbitrary $f_\sigma$,

$$
\frac{\sqrt{c_{\pi e}}}{C_\pi}\le
\frac1{2\sqrt{(h-1)c}}=s\sqrt c,\qquad
\sum_e\sqrt{c_{\sigma e}}\le C_\sigma/\sqrt c .
$$

Use the complete norm $B(u)=\max_i\sum_{\pi\,\mid\, i\in S_\pi} C_\pi a_\pi(u)$ on mean-zero invariant functions. It is equivalent to $\|Au\|_{\mathcal A}$ on each finite graph. Write $P$ for deletion of the Haar constant. Summing first over $\pi$ incident on $e$ gives

$$
\|\Gamma(u,f)\|_{\mathcal A}\le sB(u)\|Af\|_{\mathcal A},\qquad
B(A^{-1}P\Gamma(u,v))\le 2sB(u)B(v).
$$

Indeed an output using $i$ requires $i$ in at least one input. For $i\in S_\sigma$ use the first estimate restricted to those $\sigma$, then reverse the inputs for the other contribution.

The map $u\mapsto A^{-1}P(\Gamma(u,u)-V)$ preserves the ball of radius $R=\delta/(2s)$ since $b+2sR^2=R$. Its Lipschitz constant is at most $4sR=2\delta<1$. At the fixed point $Au$ and first derivatives converge uniformly as Fourier sums. The weak chain rule gives

$$
H e^u=E_0 e^u,\qquad E_0=\int(V-\Gamma(u,u))\,dU .
$$

For real $V$ the solution is real. Elliptic regularity makes $\psi=e^u$ smooth, and positivity on the connected product implies the simple scalar ground state. The transformed quadratic form on states $\psi f$, after ground subtraction, is $\int|\nabla f|^2\psi^2\,dU$. The operator is

$$
L=\psi^{-1}(H-E_0)\psi=A+D,\qquad
D=-2\Gamma(u,\cdot),\qquad
\|Df\|_{\mathcal A}\le\delta\|Af\|_{\mathcal A}.
$$

For a smooth eigenfunction $f$ of $L$ at $t>0$, the left side of $\|(A-t)f\|_{\mathcal A}\le\delta\|Af\|_{\mathcal A}$ is the sum weighted by $|C_\pi-t|$. This proves inclusion. Compact resolvent and continuity of ordered eigenvalues along $A+rV$, $0\le r\le1$, preserve counts across separating gaps. The argument also applies after further symmetry restriction when the free spectral projections and the ground transform preserve that restriction.

## Analytic resolvents

For $V=-zW$ the contraction works with complex $z$ and $b=|z|b(W)$. Iteration gives holomorphic $u$. If a contour avoids the free spectrum and

$$
\delta\sup_{\zeta\ {\rm on\ contour},\,C\in\operatorname{spec} A}
\frac{C}{|C-\zeta|}<1,
$$

then $(\zeta-L)^{-1}$ equals $(\zeta-A)^{-1}$ times the Neumann series in $D(\zeta-A)^{-1}$. Its norm is bounded by inverse contour distance times the geometric-series bound. The domain in the Fourier algebra is $\|Af\|_{\mathcal A}<\infty$. One can restrict to invariant functions and use just their free energies. For real $z$ this inverse agrees with the weighted Hilbert-space resolvent on Fourier inputs. The Fourier solution belongs to the Laplacian domain in $L^2$, the weights in each finite volume are bounded above and below, and the contour misses the Hilbert spectrum by the theorem. Riesz projections and their energy moments thus have volume-independent analytic bounds on fixed isolating contours.

See [Kogut and Susskind](https://doi.org/10.1103/PhysRevD.11.395) for the Hamiltonian and [Yarotsky](https://arxiv.org/abs/math-ph/0412040) for general perturbative stability. The bounds here follow directly from the link Fourier algebra.
