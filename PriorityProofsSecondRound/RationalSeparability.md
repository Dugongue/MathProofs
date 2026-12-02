# Polynomial-time equivalence for rational separability

Let rational separability ask whether a rational real symmetric matrix \(\rho\) is a sum of projectors \(ww^{\mathsf T}\) on rational product vectors \(w=a\otimes b\), with nonnegative rational weights. Then rational separability and \(\mathrm{HTP}(\mathbb Q)\) are polynomial-time many-one equivalent. Hardness holds for trace-one real-separable inputs with a supplied decomposition into product projectors over the one fixed field \(\mathbb Q(\sqrt2)\), with rational weights. With the Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\) stated by Bhargava–Burungale, the problem is computably enumerable complete under polynomial-time many-one reductions even at one fixed local dimension with that promise.

The proof below verifies the polynomial bit bound left open in the [earlier MathProofs argument](https://github.com/Dugongue/MathProofs/blob/9e73e76/Top30InformalProofs/18/rational-separability.md). The field of the decomposition is part of the decision predicate. Exact ordinary real or complex separability of a rational input is a different question. [Exact ordinary separability](https://arxiv.org/abs/quant-ph/0603199)

## Bounded quadratic input

Compile the input polynomial into quadratic arithmetic-gate equations using repeated squaring for binary exponents. For each original or gate variable use its homogeneous coordinate \(u_i\) and a common homogenizing variable \(v\). Homogenize each gate equation to degree two. Add
\[
 v^2+\sum_i u_i^2+\sum_{j=1}^4 s_j^2=1,\quad
 z^2-2=vt,\quad
 4-z^2=\sum_{j=1}^4 \sigma_j^2,\quad
 1-t^2=\sum_{j=1}^4\tau_j^2 .
\]
The real solution set lies in \([-2,2]^k\), where \(k\) counts the resulting variables. For rational solutions \(v\ne0\) because 2 is not a rational square. Dividing the homogeneous coordinates by \(v\) recovers the gate values. In the other direction take a rational nonzero \(v\) sufficiently small for the first inequality, and choose a rational \(z\) with \(|z|\le2\) and \(|z^2-2|\le|v|\) by density. Then \(t=(z^2-2)/v\) is in \([-1,1]\), and the nonnegative rational slacks in the other equations have four-square representations. Thus the compact quadratic system is equivalent to the input, with polynomial size. If the original number of variables and degree are fixed and there is just one input polynomial, use the same circuit for all specializations, including zero coefficients, with each coefficient encoded directly in its gate. Then \(k\) is fixed independently of coefficient sizes.

## The product-vector construction

Write the quadratic equations as \(h_j(y)=0\), put \(m(y)=(y^\alpha)_{|\alpha|\le2}\), and let \(H\) be the linear subspace defined by the coefficient rows of the equations in those monomial coordinates. Use two equal local spaces with coordinates \(0,s\) and one block \(m\). For a tensor \(X\) in their product impose
\[
 X_{s0}=X_{0s},\quad X_{ss}-2X_{00}=X_{m_0m_0},\quad
 X_{\alpha\beta}=X_{\beta\alpha},\quad
 X_{\alpha\beta}=X_{\alpha'\beta'}\ \text{if }\alpha+\beta=\alpha'+\beta',
 \quad X_{m,0}\in H ,
\]
where the middle symmetry and sum conditions are on the monomial block. Call this subspace \(V\). For a rational product vector in \(V\) of nonzero marker \(X_{00}\), normalize its two zeroth coordinates to one. Its two \(s\)-coordinates then agree. The second equation makes the product of its two constant monomial coordinates \(s^2-2\ne0\). Symmetry forces the monomial blocks proportional. The sum conditions imply that dividing by their constant coordinate normalizes each to \(m(y)\), since its degree-two coordinates are products of degree-one coordinates. The last condition is then precisely \(h_j(y)=0\).

Write \(P(w)=ww^{\mathsf T}\). The product vectors \(\omega_\pm=(1,\pm\sqrt2,0)\otimes(1,\pm\sqrt2,0)\) lie in \(V\) and \(R_0=P(\omega_+)+P(\omega_-)\) is rational. Use the following four rational families of marker-zero product vectors:
\[
 (0,0,u)\otimes(1,s,0)\ (u\in H),\qquad
 (1,s,0)\otimes(0,0,u),\qquad
 (0,0,u)\otimes(0,1,0),\qquad
 (0,s,m(y))\otimes(0,t,st\,m(y)).
\]
Every vector in these families lies in \(V\). Let \(\Phi\) be the span of their projectors.

For a solution \(y\), let \(G(y)\) be the weighted sum of six product projectors with vectors
\[
 (1,s,\beta m(y))\otimes(1,s,(s^2-2)m(y)/\beta),
 \qquad s\in\{0,2,-2\},\quad \beta\in\{1,-1\}.
\]
The two terms with \(s=0\) have weight two, and the other four have weight one. Each vector lies in \(V\) if \(y\) solves the equations. Put \(D(y)=4R_0-G(y)\). With \(E_0=e_0e_0^{\mathsf T}\), \(E_s=e_se_s^{\mathsf T}\), \(N=mm^{\mathsf T}\), and \(M=e_s m^{\mathsf T}+m e_s^{\mathsf T}\), summing first over \(\beta\), then over \(s\), gives
\[
 D(y)=-32(E_s\otimes E_s+M\otimes M+N\otimes N)
 -(32E_0+64E_s)\otimes N-N\otimes(8E_0+16E_s).
\]
For example, if \(Q=e_0m^{\mathsf T}+me_0^{\mathsf T}\), the \(Q\otimes Q\) terms from \(s=0\) and \(s=\pm2\) are \(-8Q\otimes Q\) and \(8Q\otimes Q\). The other terms involving only marker and \(s\) coordinates cancel with \(4R_0\). In the fourth free family take \(t=1\) and \(s=\pm1\). Adding their two projectors gives twice the sum \(E_s\otimes E_s+M\otimes M+N\otimes N+E_s\otimes N+N\otimes E_s\). The last two terms and \(E_0\otimes N\) belong to the spans of the second and third families, by polarization of real symmetric projectors. Also \(N\otimes E_0\) belongs to the first family when \(m(y)\in H\). Hence \(D(y)\in\Phi\) on the entire real solution set.

## Polynomial computation of the output

Choose a rational basis of \(H\) and parametrize its vectors linearly. The four projector families are now polynomial maps of a polynomial number of parameters, of total degree at most twelve. For a family with \(q\) parameters, evaluate it at all integer points \(\alpha\in\mathbb N^q\) with \(|\alpha|\le12\). These evaluations span the whole image: the binomial polynomials \(\prod_i\binom{X_i}{\beta_i}\), \(|\beta|\le12\), have a triangular evaluation matrix on this grid, with diagonal one when ordered by total degree. The grid has \(\binom{q+12}{12}\) points. This avoids a Cartesian grid whose size would grow exponentially.

Let \(W\) be the combined finite list of product vectors from the grids. Select a basis of \(\Phi\) from their projectors. A rational left inverse of that basis matrix gives coefficients \(\mu_w(y)\) in this basis for \(D(y)\) whenever \(D(y)\in\Phi\). They are bounded-degree polynomials computed by rational linear algebra. Compute a rational \(B\ge1\) that bounds every \(|\mu_w(y)|\) on \([-2,2]^k\), for example the sum of the absolute coefficients of all these coordinate polynomials multiplied by \(2^{\deg}\), plus one. Set \(t=1/(2B)\) and output
\[
 \rho=4tR_0+\sum_{w\in W}P(w),
\]
divided by its positive trace. All computations use polynomial-size exact linear algebra, with polynomial bit lengths by rational elimination and the determinant bounds for integer matrices after clearing denominators. Monomial expansions, basis choice, left inversion and the coefficient sum have polynomially many entries because the polynomial degrees are uniformly bounded. The displayed real decomposition using \(\omega_\pm\) and \(W\) is available over the fixed quadratic field, and the trace normalization only rescales its rational weights.

If a rational solution exists then \(\rho\) before trace normalization is \(tG(y)+\sum_{w\in W}P(w)+tD(y)\). This is a rational decomposition since the perturbed basis weights \(1+t\mu_w(y)\) are positive. Conversely a rational decomposition must use vectors in \(\operatorname{range}\rho\subset V\): a vector orthogonal to the range has zero quadratic form, and nonnegative summands force it to be orthogonal to every positively weighted vector. The marker entry of \(\rho\) is positive, so some summand has nonzero marker. The product-vector argument proves rational solvability.

## Reverse direction and fixed local dimension

For the reverse reduction, any rational decomposition can be shortened to at most \(\dim \operatorname{Sym}(A\otimes B)\) projectors by eliminating rational linear dependencies among its positively weighted terms. Nonnegative rational weights are sums of four rational squares and can be absorbed into four rescaled product vectors. The existence of a decomposition with at most four times the stated number of vectors is a polynomial system of polynomial size over \(\mathbb Q\).

Under the Bhargava–Burungale input, DPRM and fixed arithmetic-gate conversion give one fixed quartic \(F(T,Y)\) over \(\mathbb Q\) whose specializations \(T=n\) recognize a universal halting language by rational solvability. The witness variable count is fixed. Apply the reduction above to this fixed-degree, fixed-variable polynomial with the encoded integer \(n\) as a coefficient parameter. The local dimension on each side is \(2+\binom{k+2}{2}\) for a single fixed \(k\), and every output has the promised quadratic-field certificate. Enumerating rational decompositions gives the upper bound. Thus the fixed-dimension conclusion follows under the stated arithmetic hypothesis. Verification is by written proof. [Bhargava–Burungale](https://arxiv.org/abs/2611.16130v2) · [DPRM](https://www.mathnet.ru/eng/im1910)
