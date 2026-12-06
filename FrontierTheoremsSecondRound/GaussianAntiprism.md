# When optimal spherical packings move under Gaussian optimization

Written proof, December 5, 2026. The proofs below have received no Lean kernel check or external review.

## Eight directions in three dimensions

Write \(Z\sim N(0,I_d)\) and
\[
F_t(U)=\Pr(\langle u_i,Z\rangle\le t\text{ for all }i),\qquad
U=(u_1,\ldots,u_N)\in(S^{d-1})^N.
\]
For \(0<x<1\), let \(A(x)\) denote the eight-point square antiprism with top coordinates \(z=\sqrt{x}\) at longitudes \(j\pi/2\) and bottom coordinates \(z=-\sqrt{x}\) at longitudes \(j\pi/2+\pi/4\), for \(j=0,1,2,3\). Put
\[
\rho_*=\frac1{1+2\sqrt2},\qquad c=1+\frac1{\sqrt2},\qquad
a_*=\frac{\log c}{1+c},\qquad
K_*=8\bigl(c^{1/(1+c)}+c^{-c/(1+c)}\bigr)<16.
\]

**Theorem.** For \(N=8,d=3\), every minimizing configuration of \(F_t\), after isometry and relabeling, is within \(o(t^{-2})\) of
\[
A\!\left(\rho_*+(1+\rho_*)^2a_*\,t^{-2}\right)
\quad \text{as } t\to\infty.
\]
In fact, for every sufficiently large finite threshold the optimizer is a unique square antiprism up to isometry and relabeling. In the product Euclidean metric on the eight vectors, the \(o(t^{-2})\) distance holds for every choice of minimizers. Moreover, with \(\bar\Phi\) the standard normal upper tail,
\[
\min_U F_t(U)=1-8\bar\Phi(t)+\frac{(1+\rho_*)^2}{2\pi\sqrt{1-\rho_*^2}\,t^2}
e^{-t^2/(1+\rho_*)}\bigl(K_*+o(1)\bigr).
\]
For the fixed Tammes-optimal antiprism \(A(\rho_*)\) the corresponding coefficient is \(16\), so it loses at every sufficiently large finite threshold. It also loses at all sufficiently small positive thresholds to \(A(1/3)\). In particular, there is no configuration of eight directions in \(\mathbb R^3\) minimizing \(F_t\) for every \(t>0\).

This gives the large-threshold asymptotic value and optimizer geometry in one case of Mulgund's rank-constrained Problem 7.2. The proof below also gives exact uniqueness and symmetry for all sufficiently large \(t\). A classification at every positive \(t\) remains open. The Tammes input is classical. Dostert–de Laat–Moustrou §4.2 gives an exact spherical-code proof, including uniqueness up to isometry. [Mulgund, Problem 7.2](https://arxiv.org/html/2609.28452v2#S7) · [Dostert–de Laat–Moustrou, §4.2](https://arxiv.org/pdf/2001.00256#page=17)

## A general contact theorem

Let
\[
m(U)=\max_{i<j}\langle u_i,u_j\rangle,\qquad \rho_*=\min_U m(U).
\]
Assume \(d\ge2\), \(N\ge3\), and that the minimizing spherical code \(U_*\) is unique up to isometry and relabeling and spans \(\mathbb R^d\). Its set \(E\) of contacts comprises unordered pairs of inner product \(\rho_*\). Use any smooth local chart \(U(v)\) through \(U_*\), transverse to the rotations, with \(U(0)=U_*\). Such a chart follows by choosing a tangent complement to the rotation orbit and applying the inverse function theorem to the action in local coordinates. For each contact \(e\), let \(\ell_e\) be the derivative of its inner product on that chart. Assume
\[
\max_{e\in E}\ell_e(v)>0\qquad\text{for each }v\ne0.
\tag{1}
\]
The condition is independent of the transverse chart. It follows whenever the common kernel of the contact derivatives on the complete tangent space consists of the infinitesimal rotations and there are positive weights balancing the derivatives.

Define
\[
\Psi(v)=\sum_{e\in E}e^{\ell_e(v)},\qquad
\beta_t=\frac{t^2}{(1+\rho_*)^2},\qquad
C_\rho=\frac{(1+\rho)^2}{2\pi\sqrt{1-\rho^2}}.
\]
Then \(\Psi\) has a unique minimizer \(v_*\). After isometry and relabeling every minimizer of \(F_t\) is at chart coordinate \(v_*/\beta_t+o(\beta_t^{-1})\), and
\[
\min_U F_t(U)=1-N\bar\Phi(t)+C_{\rho_*}t^{-2}e^{-t^2/(1+\rho_*)}\bigl(\Psi(v_*)+o(1)\bigr).
\tag{2}
\]
The coefficient is
\[
\Psi(v_*)=\exp\!\left(\max\left\{-\sum_{e\in E}p_e\log p_e:
p\text{ a probability on }E,\ \sum_{e\in E}p_e\ell_e=0\right\}\right),
\tag{3}
\]
with \(0\log0=0\). Uniform contact weights balance exactly when \(v_*=0\). If they do not balance, the minimizing spherical packing has strictly larger \(F_t\) than the best configuration at every sufficiently large finite \(t\).

### Proof of the contact theorem

For two unit normal variables with correlation \(\rho\), let \(p_t(\rho)\) be their simultaneous upper tail at threshold \(t\). Uniformly for \(\rho\) in any compact subinterval of \((-1,1)\),
\[
p_t(\rho)=C_\rho\,t^{-2}e^{-t^2/(1+\rho)}(1+O(t^{-2})).
\tag{4}
\]
In the bivariate-normal integral put the two coordinates equal to \(t+u/t,t+w/t\). The exponent separates into \(-t^2/(1+\rho)\), \(-(u+w)/(1+\rho)\), and a nonpositive quadratic form divided by \(t^2\). Integrating the middle factor over \(u,w\ge0\) gives \((1+\rho)^2\). The remainder bound follows from \(1-e^{-z}\le z\) for \(z\ge0\) and the finite moments of the two exponential integrals, uniformly on the specified compact interval. The tail is nondecreasing in \(\rho\), since on \((-1,1)\) the derivative of the density with respect to \(\rho\) equals its mixed spatial derivative, whose integral over \((t,\infty)^2\) is the positive density at \((t,t)\). The endpoint inequalities follow by continuity.

Let \(A_i=\{\langle u_i,Z\rangle>t\}\) and let \(D_t(U)=F_t(U)-1+N\bar\Phi(t)\). Pointwise, \(\sum 1_{A_i}-1_{\cup A_i}\) is at least any one pair indicator and at most the sum of all pair indicators. The gap between the sum of the pair indicators and this expression is at most the sum of all triple indicators, as follows by considering the number of events that occur. Therefore
\[
p_t(m(U))\le D_t(U)\le \sum_{i<j}p_t(\langle u_i,u_j\rangle),\qquad
0\le\sum_{i<j}p_t(\langle u_i,u_j\rangle)-D_t(U)
\le \sum_{i<j<k}\Pr(A_i\cap A_j\cap A_k).
\tag{5}
\]
The minimum of \(F_t\) exists by compactness and continuity since each marginal has a continuous law. Every sequence of minimizers \(U_t\) approaches the packing orbit. Indeed, \(D_t(U_t)\le D_t(U_*)\le \binom N2 p_t(\rho_*)\). If \(m(U_t)\ge\rho_*+\varepsilon\) along a subsequence, monotonicity and (4) contradict this inequality, taking \(0<\varepsilon<1-\rho_*\). Here \(-1<\rho_*<1\) follows from \(N\ge3,d\ge2\) and the existence of distinct vectors. Compactness and packing uniqueness now place the minimizers in the transverse chart after isometry and relabeling.

By (1) and compactness of the unit sphere of chart directions, \(m(U(v))-\rho_*\ge b\|v\|\) near zero for a constant \(b>0\). The linear estimate follows by expanding each contact with remainder \(O(\|v\|^2)\). Comparing the upper and lower bounds for \(D_t(U_t)\) using (4) with correlations near \(\rho_*\) now shows \(t^2(m(U_t)-\rho_*)=O(1)\). Thus the chart coordinates of all minimizers are \(O(t^{-2})\).

For \(v=w/\beta_t\) with \(w\) in a fixed compact set, (4) gives
\[
\frac{p_t(\langle u_i(v),u_j(v)\rangle)}
{C_{\rho_*}t^{-2}e^{-t^2/(1+\rho_*)}}
\longrightarrow e^{\ell_e(w)}\quad(e=\{i,j\}\in E),
\]
uniformly in \(w\). The noncontacts vanish under this normalization, by a fixed gap and the monotonicity in (4). Uniformly near \(U_*\), every triple event implies that the sum of its three normal variables exceeds \(3t\), with variance at most \(3+6m(U)\). Since \(\rho_*\ge-1/(N-1)\ge-1/2\), choose a constant \(\rho'>\rho_*\), as close as necessary, with \(1+2\rho'>0\) and
\[
\frac{3}{2(1+2\rho')}>\frac1{1+\rho_*}.
\]
Such a choice is possible because \(\rho_*<1\). The Gaussian exponential tail bound then makes the normalized triple contribution uniformly vanish for \(m(U)\le\rho'\). This includes triples of variance zero.

By (5), the scaled objective converges uniformly on compact \(w\)-sets to \(\Psi(w)\). Condition (1) makes \(\Psi\) coercive and gives a positive definite Hessian, since no nonzero vector is in the common kernel of the \(\ell_e\). Thus there is a unique minimizer. The scaled coordinates of Gaussian minimizers stay bounded, and testing \(w=v_*\) shows that every subsequential limit must minimize \(\Psi\). This proves (2) and the coordinate limit.

For \(p\) satisfying the constraint in (3), the logarithmic sum inequality gives \(\log\Psi(v)\ge -\sum p_e\log p_e\). At \(v_*\) the weights \(p_e=e^{\ell_e(v_*)}/\Psi(v_*)\) balance by stationarity and attain equality. At zero, the gradient is \(\sum_e\ell_e\), so strict convexity gives the last assertions.

### Contact calculation for the square antiprism

At \(A(x)\) the eight contacts within the two squares have correlation \(x\), and the eight closest pairs across them have correlation \((1-x)/\sqrt2-x\). All other correlations are strictly smaller at \(x=\rho_*\). Use \(h=\sqrt{\rho_*}\) and \(k=1-\rho_*\). For each \(j\) modulo \(4\), denote a tangent vector's top and bottom changes in height by \(u_j,v_j\) and its longitude changes by \(\alpha_j,\delta_j\). The four types of contact derivative are
\[
\begin{aligned}
T_jT_{j+1}:&\quad h(u_j+u_{j+1})+k(\alpha_j-\alpha_{j+1}),\\
B_jB_{j+1}:&\quad -h(v_j+v_{j+1})+k(\delta_j-\delta_{j+1}),\\
T_jB_j:&\quad ch(-u_j+v_j)+(k/\sqrt2)(\alpha_j-\delta_j),\\
T_jB_{j-1}:&\quad ch(-u_j+v_{j-1})-(k/\sqrt2)(\alpha_j-\delta_{j-1}).
\end{aligned}
\]
Let \(E_A\) and \(E_B\) be the eight within-square and eight cross-square contacts. Summing the first two rows over \(j\) gives \(2h\sum_j(u_j-v_j)\). Summing the last two gives \(-2ch\sum_j(u_j-v_j)\). Hence
\[
c\sum_{e\in E_A}\ell_e+\sum_{e\in E_B}\ell_e=0.
\tag{6}
\]

To compute the kernel, complexify and decompose each four-cycle of variables into modes \(\lambda\in\{1,-1,i,-i\}\) under shift \(j\mapsto j+1\). In mode \(1\) the within-square equations give zero heights, and the cross equations make the longitudes equal, yielding one dimension. In mode \(-1\) the within-square equations give zero longitude changes, and the cross equations give both \(v=u\) and \(v=-u\), leaving zero. In modes \(i,-i\), the within-square equations express
\[
u=(k/h)\frac{\lambda-1}{1+\lambda}\alpha,\qquad
v=-(k/h)\frac{\lambda-1}{1+\lambda}\delta.
\]
The first cross equation after substitution is nontrivial since its coefficient on \(\alpha\), divided by \(k\), is \(1/\sqrt2-c(\lambda-1)/(1+\lambda)\), with nonzero real part. The kernel in each such mode has complex dimension at most one. The total kernel dimension is at most three, and it contains the three infinitesimal rotations. This proves that the kernel consists exactly of rotations. Together with (6) it proves (1) on a transverse chart.

Moving in the \(x\) coordinate of \(A(x)\) by tangent amount \(a\) changes the contact correlations to first order by \(a\) on \(E_A\) and \(-ca\) on \(E_B\). The corresponding vector in the transverse chart has these same derivatives after removing its rotation component. At that vector the gradient of \(\Psi\) is
\[
e^a\sum_{e\in E_A}\ell_e+e^{-ca}\sum_{e\in E_B}\ell_e
=(e^a-ce^{-ca})\sum_{e\in E_A}\ell_e.
\]
It vanishes at \(a=a_*=\log c/(1+c)\). Strict convexity identifies this vector with \(v_*\). Evaluation gives the stated \(K_*\), which is less than \(16\) because \(a_*\ne 0\) and \(\Psi(0)=16\). The chart remainders along the latitude curve are \(O(\beta_t^{-2})\), giving the asserted metric error.

### The small-threshold contrast

Let \(P(x)=\{z: \langle z,u\rangle\le1\ \text{for all }u\in A(x)\}\). The origin is in the interior of \(\operatorname{conv}(A(x))\) because the eight points span and sum to zero. Thus \(P(x)\) is bounded. The polar polytopes \(P(x)\) are all obtained from a fixed bounded polytope by a diagonal linear map with factors \((1-x)^{-1/2},(1-x)^{-1/2},x^{-1/2}\). This follows by writing each normal as the image under \(\operatorname{diag}(\sqrt{1-x},\sqrt{1-x},\sqrt{x})\) of a fixed vector. Hence \(\operatorname{vol}(P(x))=C/((1-x)\sqrt{x})\) with \(C>0\) independent of \(x\). This is uniquely minimized at \(x=1/3\). Substituting \(z=tw\) into the Gaussian integral over \(tP(x)\) gives
\[
F_t(A(x))=(2\pi)^{-3/2}t^3\bigl(\operatorname{vol}(P(x))+o(1)\bigr)
\quad(t\downarrow0)
\]
for each fixed \(x\). Since \(\rho_*\ne 1/3\), \(A(1/3)\) wins this comparison. This comparison leaves the global small-threshold minimizer undetermined.

## Exact high-SNR consequence for eight codewords

For equiprobable transmission of one of \(N\) unit vectors scaled by \(\sqrt{d\gamma}\) in real Gaussian noise \(N(0,I_d)\), let \(P_e^*(\gamma)\) be the least exact maximum-likelihood decoding error over codebooks, with per-coordinate SNR \(\gamma\). In the unique packing situation above,
\[
P_e^*(\gamma)=
\frac{e^{-d\gamma(1-\rho_*)/4}}
{N\sqrt{\pi d\gamma(1-\rho_*)}}\bigl(2\Psi(v_*)+o(1)\bigr).
\tag{7}
\]
Every family attaining this leading coefficient has chart coordinates \(4v_*/(d\gamma)+o(\gamma^{-1})\), after isometry and relabeling.

Indeed, Zlatanov's uniform transfer and localization identify the normalized exact ML error with the ordered-pair sum \(\sum_{i\ne j}\exp[(d\gamma/4)(\langle u_i,u_j\rangle-\rho_*)]+o(1)\) on the bounded-energy families relevant to optimizing the error. By the maximum term of this sum, its boundedness implies \(m(U)-\rho_*=O(\gamma^{-1})\). The packing hypothesis and (1) therefore place every competitive family \(O(\gamma^{-1})\) from \(U_*\) in the same chart. Scaling chart displacements by \(d\gamma/4\) gives the compact-uniform limit \(2\Psi\), with the factor \(2\) counting both orders of a pair. Its unique minimizer gives (7) and the geometric conclusion. [Zlatanov, §§III–IV](https://arxiv.org/html/2608.25805v1#S3)

For \(d=3,N=8\), the exact coefficient in (7) is \(2K_*<32\), while every fixed packing-optimal codebook has coefficient \(32\). The optimizers move to first order along \(A(\rho_*+4a_*/(3\gamma))\). Zlatanov already gives a general scaled-offset variational characterization for AWGN and applications to the simplex and orthoplex-bound ranges. The specific advance here is the reduction to contact derivatives under (1), their entropy formula, the explicit eight-codeword value and displacement outside those ranges, and the corresponding theorem for the Gaussian maximum objective from Mulgund.

## Scope

The Gaussian result proves a sharp asymptotic in one case of a named current problem, with a reusable sufficient condition for other unique first-order jammed packings. The related AWGN result computes a leading constant in a distinct exact error objective using Zlatanov's theorem. A classification for all positive thresholds, an explicit cutoff for the large-threshold symmetry theorem, and priority beyond the sources examined remain open.

## Exact antiprism symmetry at every sufficiently large threshold

For \(d=3,N=8\), the global minimizer is a unique square antiprism up to isometry and relabeling for every sufficiently large finite \(t\). Thus its squared half-height \(x_t\) satisfies
\[
x_t=\rho_*+(1+\rho_*)^2a_*\,t^{-2}+o(t^{-2}).
\]
The exact symmetry needs control of the three-or-more-fold intersections, because the Gaussian maximum objective is a union probability.

Use the product of the sphere exponential coordinates at \(A(\rho_*)\) restricted to the orthogonal complement of the infinitesimal rotations. This is a transverse chart, equivariant under the orthogonal symmetries combined with their point permutations that fix the labeled configuration. All pairs of directions at this antiprism are nonparallel, including pairs with opposite heights. Fix a small closed neighborhood in the chart where this remains uniformly true and where \(\langle u_i,u_j\rangle\le\rho'\) with \(\rho'\) chosen as in the triple-tail estimate in the proof of (2). Define
\[
R_0=\frac{3}{\sqrt{3+6\rho'}},\qquad
\frac1{1+\rho_*}<a<\frac{R_0^2}{2}.
\]
Any point \(z\) satisfying three of the inequalities \(\langle u_i,z\rangle\ge t\) in any one configuration from this neighborhood has \(\|z\|\ge R_0 t\), by Cauchy–Schwarz applied to the sum of the three directions. Equality in one of the three inequalities is allowed.

Let \(J\) be a subset of at least three indices and set \(M_J(U)=\Pr(\langle u_j,Z\rangle>t\text{ for }j\in J)\). On the fixed chart neighborhood the gradient of \(M_J\) is Lipschitz with constant at most \(C(1+t)^q e^{-a t^2}\), for fixed \(C,q\) independent of \(t\ge1\). We prove this estimate next.

For one chart coordinate \(\xi\), the moving-boundary derivative is the sum, over \(i\in J\), of the facet integrals
\[
\int_{\langle u_i,z\rangle=t}
 \phi_d(z)\,\langle\partial_\xi u_i,z\rangle
 \prod_{j\in J\setminus\{i\}}1_{\{\langle u_j,z\rangle>t\}}\,dS(z),
\tag{8}
\]
where \(\phi_d\) is the standard Gaussian density. To obtain (8), telescope the change in the product of halfspace indicators by changing one normal at a time. For the term with changing normal \(u_i\), decompose \(z\) into its \(u_i\) component and its orthogonal part and integrate over the signed interval between the old and new thresholds in that component. The interval has derivative \(\langle\partial_\xi u_i,z\rangle\) with the sign in (8). For almost every point on the facet, the other indicators are continuous under this limiting operation, because intersections of distinct nonparallel facet hyperplanes have zero facet measure. The Gaussian times a polynomial in \(\|z\|\) is an integrable dominator on the facet. These facts justify taking the derivative in each term.

For a given \(i\), choose a smooth orthonormal frame \(Q_i\) on its perpendicular hyperplanes and parametrize the facet by \(z=t u_i+Q_i y\). Then both \(\|z\|^2=t^2+\|y\|^2\) and the density are independent of the choice of chart point in these coordinates. The factor \(\langle\partial_\xi u_i,z\rangle\) is linear in \(y\), with uniformly bounded Lipschitz coefficients, since \(\langle\partial_\xi u_i,u_i\rangle=0\). The other conditions on the facet have the form \(n_j\cdot y>t b_j\), with \(n_j=Q_i^{\mathsf T}u_j\) and \(b_j=1-\langle u_j,u_i\rangle\). The \(n_j\) have norms bounded below, so the normalized coefficients \(\widehat n_j,\widehat b_j\) are uniformly Lipschitz. The integrand is supported on the region \(\sqrt{t^2+\|y\|^2}\ge R_0t\).

Compare two chart positions of distance \(\eta\). For the term where the linear coefficient changes, its difference is bounded by \(C\eta\|y\|\) on the union of the supports. This integral is bounded by \(C'\eta e^{-a t^2}\), since on those supports the Gaussian density is bounded by \(C''e^{-a t^2}e^{-b(t^2+\|y\|^2)}\) for some \(b>0\) depending only on \(a,R_0\). For the domain-change term, membership of at least one halfspace must change. Its support is contained in a finite union of strips
\[
|\widehat n_j\cdot y-t\widehat b_j|\le C\eta(t+\|y\|)
\]
and still lies in the union of the two original supports. Put \(y=\sigma\widehat n_j+w\) in each strip, with \(w\perp\widehat n_j\). For small \(\eta\), moving the term \(C\eta|\sigma-t\widehat b_j|\) to the left bounds the thickness in \(\sigma\) by \(C'\eta(t+\|w\|)\). It also bounds \(|\sigma|\) within the strip by a constant times \(t+\|w\|\). Integrating the residual Gaussian against this thickness and the linear factor gives at most \(C''\eta(1+t)^q e^{-a t^2}\). Larger \(\eta\) follow from the uniform bound on the derivatives themselves. This proves the gradient estimate.

By inclusion-exclusion, \(D_t(U)\) is the sum of the pair tails and a signed finite sum of the \(M_J(U)\). In scaled coordinates \(w=\beta_t v\) and after dividing by \(C_{\rho_*}t^{-2}e^{-t^2/(1+\rho_*)}\), the latter sum has gradient Lipschitz constant tending to zero on bounded \(w\)-sets. For the pair sum, its compact-uniform limit \(\Psi(w)\) from the proof of (2) holds in \(C^2\) as well. Indeed, the expansion leading to (4) involves an integral with uniformly exponentially decaying integrand, and its derivatives through order two in \(\rho\) have uniform integrable majorants after the explicit prefactor \(t^{-2}e^{-t^2/(1+\rho)}\) is extracted. The chain rule for \(\rho(w/\beta_t)\) now gives convergence through order two on contacts. On noncontacts the same derivative bounds with the fixed correlation gap give exponentially vanishing terms.

On a fixed closed ball about \(v_*\) in \(w\)-coordinates, the Hessian of \(\Psi\) has a strictly positive minimum eigenvalue. The scaled pair sum therefore has strongly monotone gradient there for sufficiently large \(t\), and the Lipschitz estimate shows that adding the higher intersections preserves strong monotonicity. The resulting exact Gaussian objective is strictly convex on the ball. By the coordinate convergence in (2), all global minimizers lie in the ball after isometry and relabeling. There is exactly one representative in this ball.

The tangent to the height curve at the regular antiprism is invariant under its symmetries, as is its projection transverse to rotations. Hence \(v_*\) and the ball about it are invariant in the equivariant chart. The unique minimizer in the ball must be fixed by each of these orthogonal symmetries combined with its vertex permutation. The quarter-turn about the vertical axis forces each ring to be a square of constant height. Reflections in the vertical planes of longitudes \(0\) and \(\pi/4\) fix the indicated top and bottom vertex longitudes, respectively. The eighth-turn followed by reversal of the vertical coordinate exchanges the rings and gives opposite heights. Consequently every minimizer in the ball is exactly a member of \(A(x)\), proving the assertion.

The nearest geometric precedent is Kryvonos–Liehr–Taylor, which proves rigidity of these antiprism contacts and exact antiprism optimality for large Riesz exponents. The Gaussian argument above uses Gaussian hypersurface integrals to control the nonpair terms in the union probability. [Kryvonos–Liehr–Taylor, §7](https://arxiv.org/html/2609.22077v1#S7)