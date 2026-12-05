# One-sample identifiability in a globally complete sextic Hamiltonian

There is a fixed family of rational Hamiltonians \(H_\theta\) on a finite-dimensional standard symplectic space, of degree at most six in phase space and affine in one unknown scalar \(\theta>0\). Every \(H_\theta\) is coercive, and all its trajectories are defined for all real times. There is a fixed compact algebraic invariant set shared by the family, a computable sequence of rational initial points on it indexed by \(n\), and one observed position coordinate \(Y\) at the prescribed time \(1\). For the specified initial points the energy is zero and remains zero independently of \(n,\theta\).

If machine \(n\) does not halt, the sampled map \(\theta\mapsto Y(1)\) is strictly increasing. If it halts, its range is \((-1,1)\) and every value has infinitely many preimages. The full output trace always identifies \(\theta\). Global uniqueness, generic uniqueness, and generic finiteness of the sample are therefore co-c.e.-complete on this family. The generic conclusions hold for the almost-everywhere and proper-algebraic-exception definitions.

This combines prescribed-time undecidability and matrix-geometric arithmetic programming with a compactification and a Hamiltonian completion. The unrestricted polynomial experiment from the previous round need not have bounded states, preserve energy, or be globally complete away from its specified initial states. The key positive step below is a coercive polynomial extension of the cotangent lift that keeps the exact recorded trajectories.

## 1. Input to the geometric construction

We use a fixed rational polynomial flow in an internal time \(s\), with a known integer seed \(n\) in its initial state, global trajectories for these initial states, and a scalar
\[
 Y(s)=\tanh F_n(s),\qquad F_n(0)=0,\qquad F_n'(0)>0.
\]
For nonhalting seeds \(F_n\) is strictly increasing. For halting seeds it has subsequences tending to \(+\infty\) and \(-\infty\) as \(s\to+\infty\). This is the unscaled base flow from the one-unknown sampled-ODE construction. The following derivation records the features of the base flow used here.

Fix an integral universal halting polynomial \(P(n,z_1,\ldots,z_m)\) on nonnegative integer witnesses. For \(\eta\in[3,4]\), \(x_i\ge0\), homogenize in the witnesses to get \(J_n(\eta,x)\) with \(J_n(\pi,\pi z)=\pi^dP(n,z)\). Use
\[
 H_n=J_n^2 + M_n(x)^2\left(\sin^2\eta+\sum_i\sin^2x_i\right),
 \qquad R_n=\eta^2H_n+(\eta-22/7)^2 .
\]
Here \(M_n(x)\) is a polynomial bound on the sum of the absolute first derivatives of \(J_n\) on the segment to the point \((\pi,\pi z)\) where \(z_i\) is nearest to \(x_i/\pi\). For example, with integer coefficients \(c_{\alpha j}\) of the seed powers, take
\[
 M_n(x)=\left(1+d\sum_{\alpha,j}|c_{\alpha j}|(1+n)^j\right)
             (6+\sum_i x_i^2)^d.
\]
Each coordinate on the rounding segment has magnitude at most \(6+\sum_i x_i^2\), giving the displayed bound by differentiating the monomials. If there is no integer witness, the value of \(|J_n|\) at the rounded point is at least one. If \(M_n\) times the maximal coordinate displacement is at most \(1/2\), the square of \(J_n\) at the original point is at least \(1/4\). Otherwise the sine-squared term is at least \(1/16\), using \(|\sin u|\ge 2|u|/\pi\) for \(|u|\le\pi/2\). Thus \(R_n>1/100\) throughout \(3\le\eta\le4\) on a nonhalting seed. For \(\eta<3\) the calibration square alone exceeds that threshold. At an integer witness take \(\eta=\pi,\ x=\pi z\), where \(R_n=(\pi-22/7)^2<1/100\). At all seeds and \(\eta=x=0\) it exceeds \(1/100\).

In the base trajectory put
\[
 \eta(s)=2(1-\cos(\omega_0s)), \quad
 x_i(s)=4/(2+\cos(\alpha_i s)+\cos(\beta_i s))-1
\]
with the \(2m+1\) frequencies the square roots of distinct primes. Each denominator is everywhere positive, since simultaneous cosines \(-1\) would force the two frequencies to have rational ratio. The positive orbit and every tail are dense on the phase torus by Kronecker's theorem. The image of the torus where the denominators are positive covers \([0,4]\times[0,\infty)^m\), so the continuous score \(b_n=(R_n-1/100)/(1+R_n)\) reaches neighborhoods of each strict sign that occurs in this domain, for intervals of a fixed positive length at arbitrarily large times. This last assertion uses a smaller open torus neighborhood inside the strict sign region and the constant speed of the phase flow. The bounded score satisfies \(|b_n|\le1\). Take \(F_n'=e^{s^2}b_n\). In each late interval of length \(\ell\) of one uniform sign, the growth through its final half dominates all contributions before that interval, since
\[
 T e^{(T-\ell)^2}=o\bigl(e^{(T-\ell/2)^2}\bigr).
\]
The other half of the interval has the same sign. This proves both required subsequences on halting seeds. For nonhalting seeds the derivative is everywhere positive.

For the polynomial realization store \(s\), the constant seed, and oscillator coordinates \((\cos(\sqrt p\,s),\sin(\sqrt p\,s)/\sqrt p)\) with rational initial values. For any positive denominator \(D\), keep its reciprocal \(q\) by \(q'=-D' q^2\). Angles \(\eta,x_i\) start at zero, so \(\sin\) and \(\cos\) of these angles use oscillator pairs initialized at \(0,1\) and driven by their polynomial derivatives. Add \(E'=2sE\) with \(E(0)=1\), and a reciprocal state for \(1+R_n\), whose initialization is rational. Then \(F_n'\) is a polynomial \(g(X)\) of finitely many stored states \(X\), and the autonomous system \(X'=G(X)\) is rational polynomial. Neither depends on \(Y\). All the prescribed trajectories exist for every real time by these explicit formulas. This derivation uses DPRM and the rationally calibrated prescribed-time arithmetic gap. [Matiyasevich](https://doi.org/10.1007/BF01094400) · [Prescribed-time portfolio theorem](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/MemoryInvariantTransfers/SampledODE.md)

## 2. Compactification preserving the observed coordinate

Put
\[
 (u,v)=\frac{(2X,\|X\|^2-1)}{1+\|X\|^2},
 \qquad r=1-v,\qquad X=u/r .
\]
This rational chart maps \(X\) to the unit sphere minus the north pole. Choose \(d\ge1\) at least the degrees of \(G,g\), and define the polynomials
\[
 A(u,v)=r^dG(u/r),\qquad a(u,v)=r^d g(u/r)
\]
by expansion, including at \(r=0\). The polynomial vector field
\[
 \dot u=rA-(u\cdot A)u,\quad
 \dot v=r(u\cdot A),\quad
 \dot Y=Z^2 a,\quad
 \dot Z=-YZ a
\]
preserves the sphere for \((u,v)\) and the circle \(Y^2+Z^2=1\). For the sphere, the derivative of half the squared norm is \((u\cdot A)(1-v^2-\|u\|^2)\); for the circle it is zero. The vector field is globally complete on their compact product. On the chosen trajectories it is the original flow with the time change \(ds/d\tau=r^d\), together with \(Y=\tanh F_n(s),\ Z=1/\cosh F_n(s)\). The differentiation defining the time change uses \(dr/ds=-r^2X\cdot G(X)\). The initial point has \((Y,Z)=(0,1)\), and the projection of every original rational initial condition is rational.

For positive original time the reparametrization is onto and strictly increasing. Its inverse is \(\tau(s)=\int_0^s r(X(w))^{-d}dw\), finite for finite \(s\) and diverging as \(s\to\infty\) since \(r\le2\). This also works on the negative half-line. Thus the compact flow inherits both output-fiber alternatives while keeping \(Y\) itself as a polynomial coordinate. [Stated background on compactifying vector fields](https://arxiv.org/abs/2002.02441)

## 3. A coercive Hamiltonian extension

Lift the compact vector field to a quadratic field \(V(q)\) by adjoining monomials up to its fixed degree, as in the product-rule construction. For each new monomial, write its graph equation as \(w_\alpha-w_{\alpha-e_i}x_i=0\), using one smaller stored monomial and a base coordinate. Together with the sphere and circle equations this gives a compact invariant graph \(K=\{q:f_i(q)=0\ \forall i\}\), all \(f_i\) quadratic or linear. The lifted field agrees with the compact flow on \(K\): the lifted derivatives are obtained by factoring into two monomials in range, and uniqueness of the quadratic polynomial ODE retains the graph. Rational initial points on \(K\) are obtained by evaluation of the monomials.

The polynomial \(U(q)=\sum_i f_i(q)^2\) is coercive. If \(U\) stays bounded, the sphere and circle equations bound the base coordinates. The recursive quadratic equations then bound every higher monomial coordinate by induction on its degree. Thus every sublevel is bounded. Introduce conjugate momenta \(p\) and set
\[
 L(q,p)=p\cdot V(q),\qquad
 H_\theta(q,p)=L(q,p)^2+\theta L(q,p)+\|p\|^2+U(q).
\]
This Hamiltonian has degree at most six, rational coefficients affine in \(\theta\), and satisfies \(H_\theta\ge\|p\|^2+U(q)-\theta^2/4\). Its energy levels are compact. Conservation of energy and the local existence theorem for polynomial vector fields give complete trajectories from every phase point. On \(K\times\{0\}\) its Hamilton equations are exactly \(\dot q=\theta V(q),\ \dot p=0\): \(L=0\), and \(\nabla U=0\) at every point of \(K\). This proves invariance and the energy-zero assertion. The term \(p\cdot V(q)\) is the usual cotangent lift, and the two squares and \(U\) enforce ambient coercivity without changing the distinguished motion. [Ayoul–Zung, cotangent lifting](https://arxiv.org/abs/0901.4586)

At the fixed sample time \(1\), the internal compact-flow time equals \(\theta\), so the strictly monotone time change preserves the full singleton-versus-infinite alternative of Section 1. Infinite fibers follow by continuity between arbitrarily late positive and negative subsequences of \(F_n\). The initial derivative of the observed coordinate is \(\theta r(X(0))^dF_n'(0)\), with a positive known multiplier, so the full trace is globally identifying. The two behaviors decide nonhalting versus halting. All statements concern the exact rationally initialized Hamiltonian model and its single observed coordinate. These are written arguments, and priority for their combination remains provisional.

Prior conservative-dynamics undecidability includes trajectory reachability for stationary Euler flows. The present decision predicate concerns the inverse image of one fixed-time scalar sample and uses globally complete affine-parameter polynomial Hamiltonians on a standard symplectic space. [Cardona–Miranda–Peralta-Salas, *Constructing Turing complete Euler flows in dimension 3*](https://doi.org/10.1073/pnas.2026818118)
