# One unknown scalar and one sample suffice for ODE identifiability undecidability

There is a fixed autonomous rational quadratic state model, with a single unknown real scalar parameter \(0<\theta<1\) entering its vector field affinely, a fixed observed state coordinate \(Y\), and sampling time \(1\). The only known input is a nonnegative integer \(n\) determining the initial state. For each \(n,\theta\), the trajectory from this prescribed initial state exists for all real times and \(Y(t)\in(-1,1)\). Its full output trace uniquely identifies \(\theta\).

The sampled map \(\theta\mapsto Y(1)\) has one of two behaviors. If machine \(n\) never halts, it is strictly increasing. If machine \(n\) halts, its image is \((-1,1)\) and every fiber over that interval is infinite. Thus global identifiability, generic identifiability, and generic finiteness at this fixed sample are each co-c.e.-complete on the family. The generic conclusions hold for both the almost-everywhere and proper-algebraic-exception conventions.

The proof combines the arithmetic gap from the portfolio's prescribed-time ODE theorem with the single-parameter programming principle from the fixed stationary entanglement construction. The new step replaces independently unknown witness coordinates by one recurrent scalar trajectory. Recurrence alone does not control the sampled value of an integral, so a growing scalar weight separates the signs after fixed-length recurrent visits.

## An arithmetic gap using only rational coefficients

Fix an integer polynomial \(P(n,z_1,\dots,z_m)\) whose nonnegative integer witnesses detect halting, by the Davis–Putnam–Robinson–Matiyasevich theorem. Homogenize in the witness variables to degree \(d\), writing
\[
J_n(\eta,x)=\sum_{\alpha}c_\alpha(n)\eta^{d-|\alpha|}x^\alpha .
\]
For \(x_i\ge0\), take \(z_i\) to be an integer nearest to \(x_i/\pi\), so \(z_i\ge0\). If \(3\le\eta\le4\), the maximum coordinate displacement \(\delta\) between \((\eta,x)\) and \((\pi,\pi z)\) is at most \(\pi/2\). There is a rational polynomial weight
\[
M_n(x)=\Bigl(1+d\sum_{\alpha,j}|c_{\alpha j}|(1+n)^j\Bigr)
       \left(6+\sum_i x_i^2\right)^d,\qquad c_\alpha(n)=\sum_j c_{\alpha j}n^j,
\]
for which \(|J_n(\eta,x)-\pi^d P(n,z)|\le M_n(x)\delta\). Indeed each absolute coordinate on the segment is at most \(6+\sum_i x_i^2\), and the sum of the termwise directional derivatives is bounded by \(M_n(x)\) times the maximum coordinate displacement. Define
\[
\begin{split}
H_n(\eta,x)&=J_n(\eta,x)^2+ M_n(x)^2\left(\sin^2\eta+\sum_i\sin^2 x_i\right),\\
R_n(\eta,x)&=\eta^2 H_n(\eta,x)+(\eta-22/7)^2,\qquad
b_n(\eta,x)=\frac{R_n(\eta,x)-1/100}{1+R_n(\eta,x)} .
\end{split}
\]
When there is no witness, \(|\pi^dP(n,z)|\ge1\). If \(M_n\delta\le1/2\), the first square in \(H_n\) is at least \(1/4\). Otherwise a coordinate attaining \(\delta\) contributes sine squared at least \((2\delta/\pi)^2\), since its reference angle is a multiple of \(\pi\). Thus \(H_n\ge 1/16\) throughout \(3\le\eta\le4\). In the remaining range \(0\le\eta<3\), the calibration term gives \(R_n\ge1/49\) without the gap estimate. Consequently \(b_n>0\) throughout \(0\le\eta\le4,\ x_i\ge0\) for a nonhalting seed. If a witness exists, at \((\eta,x)=(\pi,\pi z)\), \(R_n=(\pi-22/7)^2<1/100\), using \(3.1<\pi<3.2\). The sign there is strictly negative. At \(\eta=x_i=0\) the sign is always strictly positive. In all cases \(|b_n|\le1\).

## One recurrent curve visits the witness neighborhoods

Choose \(2m+1\) distinct primes and denote their square roots by \(\omega_0,\alpha_i,\beta_i\) for \(1\le i\le m\). Set
\[
 \eta(s)=2(1-\cos(\omega_0s)), \qquad
 x_i(s)=\frac{4}{2+\cos(\alpha_i s)+\cos(\beta_i s)}-1.
\]
The denominators are positive for every real \(s\). Simultaneous values \(-1\) of the two cosines would imply that \(\alpha_i/\beta_i\) is a quotient of odd integers, whereas the primes are distinct. The outputs lie in the domain of the arithmetic gap and start at zero.

The \(2m+1\) frequencies are linearly independent over the rationals. In the multiquadratic field of their prime radicands the automorphism flipping the sign of any one square root proves this by subtraction. By the torus form of Kronecker's density theorem the positive orbit \(s\mapsto(\omega_0s,\alpha_1s,\beta_1s,\ldots)\bmod 2\pi\) is dense, and each positive tail is dense. The torus map defining \((\eta,x)\) above is continuous wherever its denominators are positive and has image \([0,4]\times[0,\infty)^m\) there. For each prescribed finite \(x_i\), choose both cosines to have sum \(4/(1+x_i)-2\), which is in \((-2,2]\). Thus a strict positive sign at the origin and a strict negative sign at any witness give open torus neighborhoods of corresponding signs. Choose a smaller open neighborhood inside each, with positive distance from its outer boundary. The constant speed flow then yields intervals of one fixed positive length in that neighborhood at arbitrarily late times. The sign on these intervals is bounded away from zero, since the outer neighborhoods can be chosen with that property. Write \(B_n(s)=b_n(\eta(s),x(s))\).

## One output with singleton or infinite fibers

Define
\[
F_n(s)=\int_0^s e^{v^2}B_n(v)\,dv,\qquad y_n(s)=\tanh F_n(s).
\]
If the seed does not halt, then \(B_n>0\) and \(y_n\) is strictly increasing. If the seed halts, let \([T-\ell,T]\) be a late interval where \(B_n\ge a>0\), with fixed positive \(a,\ell\). The contribution up to \(T-\ell\) has absolute value at most \(T e^{(T-\ell)^2}\), while the contribution on \([T-\ell/2,T]\) is at least \(a\ell e^{(T-\ell/2)^2}/2\). The ratio of the latter bound to the former tends to infinity and the latter tends to infinity, so \(F_n(T)\to+\infty\) along a positive subsequence. The same estimates for \(-F_n\) on the negative intervals give a subsequence tending to \(-\infty\). We can choose alternating positive and negative times arbitrarily far out. Continuity gives infinitely many preimages of every real value of \(F_n\), hence of each value in \((-1,1)\) for \(y_n\).

## Rational quadratic realization with one varying known coordinate

First realize the curve as a polynomial autonomous flow in the variable \(s\), with \(ds/ds=1\). For a frequency \(\sqrt p\), use rational oscillator coordinates \(C=\cos(\sqrt p\,s)\), \(W=\sin(\sqrt p\,s)/\sqrt p\), initialized at \(1,0\), with derivatives \(-pW,C\). For each denominator \(D_i\) keep its reciprocal via \(q_i'=-D_i' q_i^2,\ q_i(0)=1/4\), and put \(x_i=4q_i-1\). Use \(\eta=2(1-C_0)\). To evaluate the sine terms, add oscillator pairs with derivatives \(U'=z'V,\ V'=-z'U\) for \(z=\eta\) and each \(x_i\). All have initial values \(0,1\), since their angles start at zero. Substitute the indicated polynomial expressions for the derivatives. Now \(R_n\) is a polynomial in the known constant state \(n\) and the displayed coordinates. Keep \(q=(1+R_n)^{-1}\) with derivative \(-R_n'q^2\) and known rational initial value. The output equation is
\[
 Y'=(1-Y^2)E q(R_n-1/100),\qquad E'=2sE,\quad
 (Y(0),E(0))=(0,1).
\]
To use a bounded open parameter interval, run this flow on the clock
\[
 s(t)=\frac{t}{(1-t)^2+(t-a(t))^2},\qquad a(t)=\theta t.
\]
The denominator is positive at every real \(t\) for \(0<\theta<1\). Retain states \(t,a\) with derivatives \(1,\theta\) and a reciprocal state with derivative minus the derivative of the denominator times the reciprocal squared. This produces a polynomial expression for \(s'(t)\) affine in \(\theta\). Multiply all derivatives of the autonomous \(s\)-flow by that expression. The specified trajectories now solve the rational polynomial model for every real time. At time 1, \(s(1)=(1-\theta)^{-2}\) is a bijection from \((0,1)\) to \((1,\infty)\), which preserves the singleton-versus-infinite conclusion. The full trace still identifies \(\theta\): \(y_n'(0)=B_n(0)>0\), so near zero it determines \(s(t)\) by local inversion. The coefficient of \(t^3\) in \(s(t)\) is \(3-(1-\theta)^2\), a strictly increasing function of \(\theta\) on this domain.

The multiplier \(\eta^2\) in the definition of \(R_n\) ensures that \(R_n(0)=(22/7)^2\) independently of \(n\). Thus only the constant seed state needs an input-dependent initial value before lifting. Quadratic lifting of any fixed-degree polynomial system is obtained by treating all monomials up to the maximum state degree as states and writing each derivative monomial as a product of two of these monomials. With \(n\) constant, all lifted initial values are predetermined rational functions of its one integer value. This keeps \(Y\) as a coordinate, retains affine dependence on \(\theta\), and preserves the global trajectory.

## Comparison

The prescribed-time antecedent uses one unknown frequency per witness coordinate and additional unknowns. The construction here uses only one unknown and one scalar sample, with an exact singleton-versus-infinite-fiber dichotomy. It gives a nonlinear quadratic state model. The independent arithmetic worker's Markov construction concerns linear state dynamics and multiple unknowns, a different restriction. The older one-coin stationary-source theorem programs halting into the entanglement locus of one real bias. Here the scalar is an unknown in a fixed ODE, and the arithmetic witnesses are supplied by the flow rather than additional inferred coordinates. These are written results. Publication priority is provisional. [Marsh–Dufresne–Byrne–Harrington, Open Problem 6](https://link.springer.com/article/10.1007/s11538-022-01088-2) · [Matiyasevich, Diophantine representation](https://doi.org/10.1007/BF01094400) · [Prior prescribed-time construction](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/MemoryInvariantTransfers/SampledODE.md)
