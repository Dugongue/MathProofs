# The optimal state-independent Fisher guarantee on each unitary orbit

Fix a spectrum \(\lambda=(\lambda_1,\ldots,\lambda_d)\) of a density matrix, with at least two distinct eigenvalues. Consider every state with this spectrum and every nonzero derivative \(A=\dot\rho\) of a smooth curve within the unitary orbit. A single-copy measurement is fixed before the state and tangent direction are selected. Its guarantee is the infimum of its classical Fisher information divided by the symmetric logarithmic derivative quantum Fisher information over these states and directions. At probability-zero outcomes, use zero Fisher contribution. On this unitary orbit the derivative of each such outcome is zero.

**Theorem.** Write \(a<b\) for the two smallest distinct eigenvalues of the spectrum, allowing \(a=0\). The best possible guarantee over all single-copy POVMs is
\[
 C_\lambda=\frac{a+b}{2}\int_0^\infty
 \frac{\prod_{k=1}^d(1+t\lambda_k)^{-1}}{(1+ta)(1+tb)}\,dt.
 \tag{1}
\]
The Haar-covariant rank-one measurement attains it. Its worst tangents have exactly the allowed matrix entries between the eigenspaces of \(a\) and \(b\), with at least one of these entries nonzero. No finite POVM attains \(C_\lambda\), and finite mixtures of orthonormal-basis measurements approach it uniformly over all states and directions on the orbit.

In particular the orbit of \(\rho=P/r\), where \(P\) ranges over rank-\(r\) orthogonal projections and \(1\le r<d\), has sharp dimension-independent value \(1/(2r)\). At \(r=1\) this recovers the pure-state value of Li and Liu, who study universal pure-state Fisher guarantees and use the Haar readout as the \(1/2\) benchmark. Formula (1) specifies the guarantee and the worst eigenspaces for every fixed mixed spectrum. For full-rank qubits the Haar readout and its finite nonattainment are also contained in the qubit minimax theorem of Abbas Taherpour, Amirhossein Taherpour, and Tamer Khattab. [Pure-state source](https://arxiv.org/html/2611.00599v1#S1) · [Qubit minimax readout](https://arxiv.org/abs/2608.16840)

## 1. Reduction to Haar and its exact Fisher spectrum

In an eigenbasis of \(\rho\), an allowed tangent \(A\) is Hermitian with \(A_{ij}=0\) whenever \(\lambda_i=\lambda_j\). Conversely all such \(A\) are allowed since \(A\) is a commutator with \(\rho\), obtained by dividing each allowed matrix entry by the corresponding nonzero eigenvalue difference. The symmetric logarithmic derivative has entries \(2A_{ij}/(\lambda_i+\lambda_j)\) on allowed pairs. Its quantum Fisher information is
\[
 J(A)=4\sum_{i<j,\ \lambda_i\ne\lambda_j}\frac{|A_{ij}|^2}{\lambda_i+\lambda_j}.
 \tag{2}
\]

For a POVM with outcome trace measure \(\tau\), write its operator density as \(D(x)\succeq0\) with \(\operatorname{tr}D(x)=1\), for \(\tau\)-almost all \(x\) and \(\tau(\text{all outcomes})=d\). In finite dimensions this representation follows by taking the scalar Radon–Nikodym derivative of each matrix entry against the trace measure. If an effect has zero probability then its support lies in \(\ker\rho\), and its response to \(A\) is zero because \(A\) vanishes within that eigenspace. The scalar ratio \((\operatorname{tr}(DA))^2/\operatorname{tr}(D\rho)\) is bounded by the average of the corresponding ratios for any rank-one decomposition of \(D\) with weights summing to one, by Cauchy–Schwarz with the zero conventions. Fix a reference pair \((\rho,A)\) and average the measurement's Fisher information over simultaneous Haar conjugations of that pair. For each outcome density \(D\), fix a rank-one spectral decomposition at that outcome. Each unit eigenvector has Haar distribution relative to the randomly conjugated pair. The average of its scalar ratio is therefore the same Haar integral, independent of the eigenvector. Integrating the pointwise bound in \(D\) and using trace measure of total mass \(d\) gives
\[
 \mathbb E_{U} I_M(U\rho U^*,UAU^*)\ \le\
 d\,\mathbb E_{v\ \mathrm{Haar}}\frac{(v^*Av)^2}{v^*\rho v}
 = I_{\mathrm H}(\rho,A).
 \tag{3}
\]
The right side is the Fisher information of the covariant POVM with effect density \(d\,vv^*\) against Haar probability on unit vectors. For rank-one measurements (3) is equality. All interchanges involve nonnegative integrands. The Haar POVM is covariant, so its guarantee is the minimum over tangents at the fixed reference state. Equation (3) bounds any competing POVM by this value by averaging at a minimizing tangent, since \(J\) is invariant under simultaneous conjugation.

Write \(x_i=|v_i|^2\). Haar phase averaging kills the cross terms in \((v^*Av)^2\) between different unordered pairs of indices and yields
\[
 I_{\mathrm H}(\rho,A)
   =2d\sum_{i<j,\ \lambda_i\ne\lambda_j}|A_{ij}|^2\,
        \mathbb E\frac{x_i x_j}{\sum_k\lambda_k x_k}.
\]
The coefficient in \(I_{\mathrm H}/J\) for a single allowed pair \((i,j)\) is thus
\[
 c(\lambda_i,\lambda_j)
   =\frac{\lambda_i+\lambda_j}{2}\int_0^\infty
      \frac{M(t)}{(1+t\lambda_i)(1+t\lambda_j)}\,dt,
 \qquad M(t)=\prod_k(1+t\lambda_k)^{-1}.
 \tag{4}
\]
To obtain this integral, represent the \(x_i\) as \(g_i/R\), with independent mean-one exponentials \(g_i\) and \(R=\sum_i g_i\) independent of the normalized vector \((x_i)_i\). Since \(\mathbb E R=d\), the expectation of \(g_i g_j/\sum_k\lambda_k g_k\) is \(d\) times the displayed expectation using \(x_i,x_j\). Apply \(1/z=\int_0^\infty e^{-tz}\,dt\) inside the expectation, and use \(\mathbb E e^{-u g}=(1+u)^{-1}\) and \(\mathbb E[g e^{-u g}]=(1+u)^{-2}\).

## 2. The minimizing eigenvalue pair

Regard the symmetric function \(c(x,y)\) in (4) as defined for every nonnegative \(x,y\) of positive sum, with \(M\) kept fixed. It is finite since \(M(t)=O(1/t)\) at infinity and at least one denominator grows linearly. We prove three comparisons.

First, if \(0\le x\le u<v\), then \(c(x,u)<c(x,v)\) whenever \((x,u)\ne(0,0)\). Subtract the integrands and divide by \((v-u)/2\) to get
\[
 \frac{1-xt}{(1+xt)^3}\, M(t)\frac{(1+xt)^2}{(1+ut)(1+vt)}.
 \tag{5}
\]
For \(x>0\), the first factor is the derivative of \(t/(1+xt)^2\). The remaining positive weight is strictly decreasing because \(M\) is strictly decreasing and both ratios with numerator \(1+xt\) are nonincreasing. Integration by parts gives a strictly positive integral, with zero boundary terms. If \(x=0\), (5) is strictly positive pointwise.

Second, \(c(x,x)\) is strictly increasing for \(x>0\). Differentiate \(c(x,x)=\int M(t)x/(1+xt)^2\,dt\) with respect to \(x\). The derivative integrand is \(M(t)(1-xt)/(1+xt)^3\). The same integration-by-parts proof applies, and differentiation under the integral is justified by an integrable bound on each compact interval \(0<x_0\le x\le x_1\).

Third, for \(0\le u<v\) with \(v\) an actual eigenvalue, \(c(u,v)\le c(v,v)\). The difference calculation (5) with fixed \(x=v\) gives the derivative of \(t/(1+vt)^2\) times the weight \(M(t)(1+vt)/(1+ut)\). The factor \(1+vt\) cancels one factor of \(M\), leaving a positive nonincreasing weight. If it is strictly decreasing, the previous argument applies. If it is constant, the integral is zero and the comparison is an equality. The weight is constant only when \(u=0\) and \(v\) is the sole positive eigenvalue, counted with multiplicity.

Now a pair with smaller eigenvalue exactly \(a\) minimizes its value uniquely at \(b\), by the first comparison. For a pair of distinct eigenvalues \(x<y\) with \(x\ge b\), the first and second comparisons give \(c(x,y)>c(x,x)\ge c(b,b)\), and the third gives \(c(b,b)\ge c(a,b)\). This proves that only the eigenvalue pair \(a,b\) minimizes (4). The possible equality in the third comparison causes no ambiguity, and in that rank-one case no other distinct pair exists anyway. Since the entire Fisher ratio is a weighted average of the coefficients for its nonzero entries, this identifies the worst tangent subspace and proves (1).

For the rank-\(r\) flat spectrum \(a=0,\ b=1/r\), one has \(M(t)=(1+t/r)^{-r}\). The integral in (1) equals \(\int_0^\infty (1+t/r)^{-(r+1)}dt=1\), so \(C_\lambda=1/(2r)\).

## 3. Strict nonattainment by any finite POVM

Suppose a finite POVM attained \(C_\lambda\). Refining each effect spectrally into rank-one effects can only increase Fisher information, so its finite rank-one refinement must also attain it. Write the refined effects as \(w_j v_jv_j^*\), \(w_j>0\). For a fixed worst tangent pair and its simultaneous unitary rotations, (3) is equality for this refinement. Its Fisher information divided by \(J\) is everywhere at least \(C_\lambda\), with Haar average equal to \(C_\lambda\). On the open set of rotations where all probabilities are positive it is continuous, and Haar measure on the unitary group assigns positive mass to every nonempty open set. Therefore it has the constant value \(C_\lambda\) on that open set.

Select one outcome ray \(e\). Give it eigenvalue \(a\) at the reference state, and choose an orthogonal unit eigenvector \(f\) of eigenvalue \(b\). Consider the one-parameter group \(U_\theta(t)\) with
\[
 U_\theta(t)e=\cos t\,e+e^{i\theta}\sin t\, f,\qquad
 U_\theta(t)f=-e^{-i\theta}\sin t\,e+\cos t\, f,
\]
acting as the identity on the orthogonal complement. The path \(\rho_t=U_\theta(t)\rho_0U_\theta(t)^*\) has a derivative obtained by simultaneous conjugation of its derivative at \(t=0\), since the rotations form a group. Every derivative is a worst-pair direction, with \(J\) strictly positive and independent of \(t\). The probability factor on every outcome collinear with \(e\) is \(q_e(t)=a\cos^2t+b\sin^2t\). Write \(q_v(t)=v^*\rho_t v\) for any unit outcome vector \(v\). Its Fisher contribution is \(w(q'_v(t))^2/q_v(t)\).

If \(a=0\), choose the support of the reference state to be a generic subspace of \(e^\perp\) of dimension \(\operatorname{rank}\rho_0\). Such a subspace is not orthogonal to any of the finitely many other outcome rays, since each projects nontrivially to \(e^\perp\). Choose \(f\) in that support. For all sufficiently small nonzero real \(t\), every probability is positive. In the limit as \(t\to0\), each outcome collinear with \(e\) loses its contribution \(4wb\) at \(t=0\), since its probability is zero there by construction. All other contributions are continuous at \(t=0\). Therefore the Fisher ratio at \(0\) is strictly below the constant value on the punctured interval, a contradiction.

Suppose \(a>0\), so the spectrum has full rank. Choose \(f\) so its inner product is nonzero with every outcome vector \(v\) that is neither parallel nor perpendicular to \(e\), by avoiding finitely many hyperplanes in \(e^\perp\). Choose \(\theta\) so each such \(v\) has nonzero coefficient of \(\sin t\cos t\) in \(q_v(t)\). This coefficient is a nonzero complex product of the two overlaps, multiplied by \(e^{i\theta}\) and replaced by its real part times \(2(a-b)\). Thus there are only finitely many forbidden phases. For real \(t\) all probabilities are positive, and Fisher information would have to be constant along the path.

Each \(q_v(t)\) extends as an entire trigonometric polynomial. Set \(t_0=i y\) with \(y>0\) and \(\tanh^2 y=a/b\). Then \(q_e(t_0)=0\) and \(q'_e(t_0)\ne0\). If \(v\) is neither parallel nor perpendicular to \(e\), the \(\sin t_0\cos t_0\) term is purely imaginary and nonzero, with every other term real, so \(q_v(t_0)\ne0\). If \(v\perp e\), its overlap with \(f\) has coefficient \(b\cosh^2 y-a\sinh^2 y=a+b>0\), and all complement eigenvalues contribute positively on their respective components. Thus \(q_v(t_0)>0\). Consequently the meromorphic sum of the Fisher contributions has a simple pole at \(t_0\) with nonzero coefficient \(\sum_{j\,\mathrm{with}\,v_j\parallel e}w_j q'_e(t_0)\). The other summands are analytic there. A meromorphic function constant on the real line cannot have that pole, by the identity theorem. This completes the contradiction also for full-rank spectra.

## 4. Uniform approximation with finite measurements

Normalize the tangents by \(J=1\). Reference tangents with that normalization form a compact ellipsoid, and the space \(\mathcal K\) of allowed normalized state–tangent pairs is its compact image together with the unitary group under simultaneous conjugation. For \(\delta>0\) define
\[
 F_\delta(v;\rho,A)=\frac{(v^*Av)^2}{v^*\rho v+\delta}.
\]
These functions are continuous on the unit sphere times \(\mathcal K\). As \(\delta\downarrow0\), their Haar integrals times \(d\) increase pointwise to \(I_{\mathrm H}(\rho,A)\), by monotone convergence and the zero convention. The limiting function is continuous on \(\mathcal K\) by (4), since on the reference ellipsoid it is a fixed quadratic form invariant under simultaneous conjugation. Thus convergence is uniform along a decreasing sequence of \(\delta\) by Dini's theorem.

A Haar-random orthonormal basis has each column Haar on the sphere, so the average of \(\sum_j F_\delta(Ue_j;\rho,A)\) over Haar \(U\) equals \(d\) times the Haar vector integral. The summand as a function of \(U,\rho,A\) is uniformly continuous on a compact domain. A sufficiently fine finite measurable partition of the unitary group, represented by one basis per cell and weighted by the Haar probabilities of the cells, approximates this integral uniformly over \(\mathcal K\). The Fisher information of the corresponding finite randomized basis measurement is at least its regularized value because the true denominators are no larger. For each \(\varepsilon>0\) this constructs a finite measurement with guarantee at least \(C_\lambda-\varepsilon\).
