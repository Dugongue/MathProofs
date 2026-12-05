# Strict improvements to both even-order projective-design Fisher bounds

Let \(\eta_{d,t}\) be the infimum of the classical Fisher information divided by the quantum Fisher information over finite exact weighted complex projective \(t\)-design measurements on \(\mathbb C^d\), pure states, and nonzero tangent directions. The convention at probability zero is zero Fisher contribution. Define
\[
 L_{d,k}=\frac12\left(1-\frac{d}{k(d+k)}\right)+
         \frac{d+1}{8k^2(d+k)^2},\qquad
 U_{d,k}=\frac12\left(1-\frac{d}{(k+1)(d+k-1)}\right).
\]

**Theorem.** For every \(d\ge2,\ k\ge2\),
\[
 L_{d,k}<\eta_{d,2k}<U_{d,k}.
\]
The proof gives a computable strictly larger universal lower bound and finite exact \(2k\)-designs achieving a strictly smaller upper bound. The explicit remaining bounds are in (3) and (7).

These are strict improvements on both sides of Theorem 1, Eq. (24), of Yang, Xiao, and Zhu's *Sharp Uniform Fisher Information Bounds from Projective Designs*. That work gives equality at order two and every odd order. The exact value at even order remains undetermined here. [Source theorem](https://arxiv.org/html/2611.17288v1#S3.SS2)

## 1. An improved lower bound

Fix orthogonal unit vectors \(\psi,h\) for the current state and tangent. For a measurement vector \(s\) set \(u=|\langle\psi,s\rangle|^2\) and \(X=2\operatorname{Re}(\langle\psi,s\rangle\langle s,h\rangle)\). Then \(0\le X^2\le4u(1-u)\), and \(I/J=(d/4)\mathbb E[X^2/u]\) with the zero convention. Haar \(u\) has probability law \(\nu(du)=(d-1)(1-u)^{d-2}du\). Haar conditional phase and direction averaging gives
\[
 \mathbb E_{\mathrm H}[X^2\mid u]=\frac{2u(1-u)}{d-1}.
\]
Indeed the component of \(s\) orthogonal to \(\psi\) has squared norm \(1-u\) and its direction is uniform there, including its complex phase.

Use the degree-\((k-1)\) polynomial \(q(u)=P_{k-1}^{(1,d)}(1-2u)/k\), where \(P_n^{(\alpha,\beta)}\) denotes the Jacobi polynomial and \(q(0)=1\). Use also the two quantities
\[
 e=\tfrac12\left(1-\tfrac{d}{k(d+k)}\right),\qquad
 B=\frac{2}{d k(d+k)}.
\]
The three exact integrals used below are the source's Lemma 8, Eqs. (155)–(157).
\[
 \begin{split}
 \int_0^1 d(1-u)^d q(u)^2\,du &=\frac{d}{k(d+k)},\\
 2\int_0^1 u(1-u)^{d-1}q(u)^2\,du &= B,\\
 \int_0^1 u^2q(u)^2\,\nu(du)&=\frac{2}{d(d+1)}.
 \end{split}
 \tag{1}
\]
[Source integrals and proof](https://arxiv.org/html/2611.17288v1#A3.SS2.SSS2)

Put \(f=Xq(u)\sqrt{(1-u)/u}\) and \(g=Xq(u)\sqrt{u/(1-u)}\) on \(0<u<1\), and set both to zero at the endpoints. The polynomial \([1-(1-u)q(u)^2]/u\) has degree at most \(2k-2\). Its product with \(X^2\) therefore has the same expectation in the design and Haar ensembles. Separating this polynomial part yields
\[
 I/J=e+\frac d4\mathbb E f^2,\qquad
 \mathbb E(fg)=B .
 \tag{2}
\]
Here and below the design expectations of the displayed polynomials have exact degree at most \(2k\) in the projector \(ss^*\).

To improve the direct estimate on \(\mathbb E g^2\), let \(D=q(u)^2[4u(1-u)-X^2]\) and \(\Delta=4u^2q(u)^2-g^2\). Both are nonnegative. For \(0<u<1\), \(\Delta=uD/(1-u)\). Haar moments and (1) give \(\mathbb E D=(2d-3)B=:A>0\). Set \(H=\int(1-u)^2q(u)^2\,\nu(du)>0\). Cauchy–Schwarz on the identity \(D=\sqrt\Delta\sqrt{(1-u)D/u}\) in the open interval gives \((\mathbb E D)^2\le4H\,\mathbb E\Delta\). The second factor inside the expectation can be taken as zero at the endpoints since \(D=0\) there, and for interior \(u\) one has \((1-u)D/u\le4(1-u)^2q(u)^2\). This majorant is a polynomial of degree at most \(2k\), so its Haar integral is its design average.

By (1) this proves \(\mathbb E g^2\le 8/[d(d+1)]-A^2/(4H)\). The right side is strictly positive, since \(\mathbb E(fg)=B>0\), which also gives \(\mathbb E f^2\ge B^2/\mathbb E g^2\). Consequently every design, state and tangent satisfies
\[
 \frac{I}{J}\ \ge\
 e+\frac{dB^2}{4\bigl(8/[d(d+1)]-A^2/(4H)\bigr)}
 \ >\ e+\frac{dB^2}{4\bigl(8/[d(d+1)]\bigr)}=L_{d,k}.
 \tag{3}
\]

## 2. A cubature with split radial nodes

Start with the positive Gauss–Radau rule for \(\nu\) on nodes \(0,r_1,\ldots,r_k\), exact through degree \(2k\). Here \(0<r_1<\cdots<r_k<1\). For completeness, let \(Q(0)=1\) minimize \(\int Q^2\,d\nu\) over polynomials of degree at most \(k\). It is orthogonal to \(u\) times all polynomials of degree at most \(k-1\), so it has degree \(k\) and its \(k\) roots are simple in \((0,1)\). This follows by testing its sign changes against a polynomial whose roots are precisely those changes if there are fewer than \(k\). Interpolation at the listed nodes integrates every polynomial of degree at most \(2k\) exactly, since the interpolation remainder is \(uQ(u)\) times a polynomial of degree at most \(k-1\). For each node the integral of its degree-\(k\) cardinal polynomial equals the integral of its square, so all rule weights \(\omega_0,\omega_1,\ldots,\omega_k\) are positive. The cardinal polynomial of zero is \(Q\). The weight is
\[
 \omega_0=\int Q^2\,d\nu=\frac{d-1}{(k+1)(d+k-1)} .
 \tag{4}
\]
To verify the value, set \(m=d-1\). The shifted Jacobi polynomials \(P_j^{(0,m-1)}(1-2u)\) have value \(1\) at zero and squared norm \(m/(m+2j)\) under \(\nu\). Their normalization and norm follow from Rodrigues' formula, integrating \(j\) times by parts against \(u^j(1-u)^{m+j-1}\). The squared norm of the endpoint evaluation functional on their span is \(\sum_{j=0}^k(m+2j)/m=(k+1)(m+k)/m\). Its reciprocal is the minimum norm squared at unit evaluation by Cauchy–Schwarz, giving (4).

Fix \(\delta>0\) small enough that the \(2k\) distinct split nodes \(z_{j,\pm}=r_j\pm\delta\) lie in \((0,1)\). Use the node set consisting of these nodes and zero, and assign each node the integral of its degree-\(2k\) cardinal polynomial. Call these weights \(\alpha_0(\delta)\) and \(\alpha_i(\delta)\), with \(i\) now ranging over all positive split nodes \(z_i\). This gives the required degree-\(2k\) moments by interpolation.

The weights are positive for sufficiently small \(\delta\). In fact the original rule evaluates each integral exactly as a weighted sum of its values at the old nodes. The cardinal polynomial of a split node at \(r_j\pm\delta\) has value tending to \(1/2\) at \(r_j\) because the factor from its sibling is exactly \(1/2\) and all the other factors tend to one. At \(r_l\) for \(l\ne j\), the numerator has both factors from the two split nodes of \(r_l\), with product \(-\delta^2\). The denominator has a single order-\(\delta\) factor from its sibling, while the other factors tend to nonzero constants. Its value there is \(O(\delta)\). At zero the polynomial vanishes. Therefore \(\alpha_{j,\pm}(\delta)\to\omega_j/2>0\). The zero-node cardinal polynomial is
\[
 L_0(u)=\prod_{j=1}^k\frac{(u-r_j)^2-\delta^2}{r_j^2-\delta^2}.
\]
It takes value one at zero and has value \(O(\delta^2)\) at every \(r_j\), so \(\alpha_0(\delta)=\omega_0+O(\delta^2)\).

## 3. Matching all design moments with an anisotropic angular law

Fix \(\psi\) and a unit direction \(h\perp\psi\). At radial value \(u\), a unit measurement vector has the form
\[
 s=\sqrt u\,\psi+\sqrt{1-u}\,\xi ,
\]
where \(\xi\) belongs to the unit sphere of \(\psi^\perp\). At zero give \(\xi\) Haar law. At split node \(z_i\), give it Haar density \(1+\epsilon_i\operatorname{Re}(\langle h,\xi\rangle^2)\), of total mass one. This is nonnegative when \(|\epsilon_i|\le1\). Let \(p(z)=\prod_i(z-z_i)\) and \(b_i=1/p'(z_i)\). Choose
\[
 \epsilon_i=\frac{\kappa\delta b_i}{\alpha_i(\delta)z_i(1-z_i)}
 \tag{5}
\]
with a fixed sufficiently small \(\kappa>0\). This works because \(\delta b_i\) stays bounded as \(\delta\to0\) while the denominators \(\alpha_i(\delta)z_i(1-z_i)\) tend to positive numbers.

With every \(\epsilon_i=0\), the ensemble is a projective \(2k\)-design by the radial cubature and Haar angle law. For each projector monomial of bidegree \((j,j)\) with \(j\le2k\), the perturbation of its angular integral vanishes unless there is an imbalance of two in the number of complement amplitudes and conjugates. Indeed the density perturbation has precisely the angular phase modes \(+2,-2\) under \(\xi\mapsto e^{i\theta}\xi\). The degree balance of the full monomial then gives the opposite imbalance of two among the \(\psi\)-coordinate factors. In this case its radial dependence is \(u^a(1-u)^b\) for integers \(a,b\ge1\), \(a+b=j\). This is \(u(1-u)\) times a polynomial of degree at most \(2k-2\). By interpolation at the \(2k\) distinct split nodes,
\[
 \sum_i b_i\,s(z_i)=0\quad(\deg s\le2k-2),
\]
since the sum gives the coefficient of \(z^{2k-1}\) in the interpolation polynomial for \(s\). The choice (5) thus annihilates the perturbation of every design moment. The perturbed ensemble is a projective \(2k\)-design. Each nonnegative angular law can be replaced by a finite ensemble matching the finite list of continuous angular moments and the Fisher integrand at its fixed radial node, by Carathéodory's theorem applied to the real and imaginary parts. At zero the Fisher term is identically zero. This makes the construction finite with identical values of all the quantities in question.

## 4. The strict Fisher improvement

At each \(u>0\) the normalized Fisher contribution in the direction \(h\), before multiplying by the ensemble weight or \(d\), is
\[
 (1-u)\bigl(\operatorname{Re}\langle h,\xi\rangle\bigr)^2.
\]
Its Haar angular mean is \((1-u)/(2(d-1))\). Its angular perturbation, divided by \(\epsilon_i(1-u)\), equals
\[
 \mathbb E_{\mathrm H}\left[(\operatorname{Re}\langle h,\xi\rangle)^2\operatorname{Re}(\langle h,\xi\rangle^2)\right]
 =\frac{1}{2d(d-1)}.
\]
For \(Z=\langle h,\xi\rangle=R e^{i\theta}\), the phase average of \(\cos^2\theta\cos(2\theta)\) is \(1/4\) and \(\mathbb E R^4=2/[d(d-1)]\). The total unperturbed Fisher ratio at the split nodes is \(\frac12-\frac{d}{2(d-1)}\alpha_0(\delta)\), since \(\mathbb E u=1/d\) and the zero node is dark. The change due to (5) is
\[
 \frac{1}{2(d-1)}\sum_i\alpha_i(\delta)(1-z_i)\epsilon_i
  =\frac{\kappa\delta}{2(d-1)}\sum_i\frac{b_i}{z_i}
  =-\frac{\kappa\delta}{2(d-1)\prod_i z_i}.
 \tag{6}
\]
The last equality follows by evaluating the partial fractions \(1/p(z)=\sum_i b_i/(z-z_i)\) at zero, using the even number of factors. Thus our finite design gives
\[
 \eta_{d,2k}\le\frac12-\frac{d}{2(d-1)}\alpha_0(\delta)
                    -\frac{\kappa\delta}{2(d-1)\prod_i z_i}
       < U_{d,k}
 \tag{7}
\]
for every sufficiently small positive \(\delta\). In the final comparison the first two terms differ from \(U_{d,k}\) by \(O(\delta^2)\) using (4), while the last term has a strictly negative linear leading coefficient. All constants and weights are computable from univariate integrations of polynomials with rational weight and the real roots of a degree-\(k\) polynomial. Choosing a small positive rational \(\kappa\) and then a small positive rational \(\delta\) by the listed strict positivity and inequality tests gives the explicit numerical upper bound in (7).
