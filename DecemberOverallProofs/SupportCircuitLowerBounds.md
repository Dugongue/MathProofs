# Superlinear wire lower bounds for finite-field support circuits

December 5, 2026

## Main theorem

Let \(A\) be a fixed square \(0\)-\(1\) matrix of side \(b\ge 2\) whose support contains a permutation. Let \(R=A^{\otimes n}\), of side \(N=b^n\). A depth-two support circuit over \(\mathbb F_q\) is a factorization \(M=UV\) over that field with \(\operatorname{supp}M=\operatorname{supp}R\). Its wire count is the sum of the numbers of nonzero entries of \(U\) and \(V\). The nonzero entries of \(M\) can take arbitrary values.

If an independent relabeling of rows and columns turns \(A\) into a direct sum of square all-ones blocks, the minimum wire count is \(2N\). For every other such \(A\), every circuit over every finite field has at least
\[
c_A\,\frac{N\sqrt{\ln N}}{\ln(1+\sqrt{2q})}
\]
wires for all sufficiently large \(n\), with \(c_A>0\) and the large-\(n\) threshold depending only on \(A\). In particular every fixed finite field gives a superlinear lower bound, with no spectral-flat hypothesis.

For disjointness take \(A=\left(\begin{smallmatrix}1&1\\1&0\end{smallmatrix}\right)\). For partial match, restricting its columns to the two letters \(*,0\) gives the same bound on the resulting square \(2^n\)-by-\(2^n\) circuit. The full rectangular instance has \(3^n\) columns and is outside the superlinear wire-count claim. This proves a quantitative finite-field case of Ye's Question 10.15. [Ye, *New Perspectives on Depth-2 Linear Circuits*, Corollary 10.7 and Question 10.15](https://arxiv.org/html/2612.05835v1#S10)

### Fourier expansion with local degree control

For a finite field of order \(q\), let \(\chi\) range over its \(q\) additive characters, taking values in \(\mathbb C\). Given \(M=UV\) and a nontrivial \(\chi\), the matrix \(\chi[M]\) of entrywise characters factors through a tensor product:
\[
\chi(M_{xy})=\prod_j\chi(U_{xj}V_{jy}).
\]
The factorization can be chosen so that its left row at \(x\) has Euclidean norm at most \(a^{d_x/2}\) and its right column at \(y\) has norm at most \(a^{e_y/2}\), where \(d_x\) and \(e_y\) are their original endpoint degrees and \(a=1+\sqrt{2q}\).

Indeed, choose \(t>0\) with \(t^2=\sqrt{2q}\). For a single pair \(u,v\in\mathbb F_q\), index vectors by \(\{0\}\cup\mathbb F_q^\times\). Take a left vector with coordinate zero equal to 1 and an additional entry \(t\) at coordinate \(u\) when \(u\ne 0\). Take a right vector with coordinate zero equal to 1 and entry \((\chi(zv)-1)/t\) at each nonzero coordinate \(z\). Their bilinear product is \(\chi(uv)\). The squared left norm is 1 at \(u=0\) and \(1+t^2\) otherwise. The squared right norm is 1 at \(v=0\) and \(1+2q/t^2\) otherwise: multiplication by a nonzero \(v\) permutes the field, and \(\sum_z\chi(z)=0\). The tensor product across \(j\) gives the asserted norms.

For any square submatrix of side \(K\), allow deletion of some rows and columns by setting them to zero. Write \(P,Q\) for the corresponding diagonal orthogonal projections, and suppose every retained input and output degree is at most \(D\). A matrix with factorization \(XY\) satisfies \(\|XY\|_*\le\|X\|_{\mathrm F}\|Y\|_{\mathrm F}\), where \(\|\cdot\|_*\) is the nuclear norm. Consequently \(\|K^{-1}P\chi[M]Q\|_*\le a^D\). The same scaling bounds \(PJQ\) by 1, for the all-ones matrix \(J\). Character orthogonality gives the exact formula
\[
\mathbf 1_{M\ne 0}=\frac1q\sum_{\chi\ne 1}(J-\chi[M]).
\]
Thus the retained support indicator, divided by \(K\), has nuclear norm at most \(1+a^D\). The bound concerns the complex matrix derived from the support, so the original finite-field coefficients need no comparison of magnitudes.

### Nuclear norm under row and column deletion

Let \(B=A/b\) as a real matrix, with \(\mu=\|B\|_*\), and put
\[
p_i=\frac{[(BB^*)^{1/2}]_{ii}}{\mu},\qquad
r_i=\frac{[(B^*B)^{1/2}]_{ii}}{\mu}.
\]
These are probability vectors. In \(T=B^{\otimes m}\) the corresponding distributions are \(p^{\otimes m}\) on rows and \(r^{\otimes m}\) on columns. Its nuclear norm is \(\mu^m\). If orthogonal coordinate projections \(P,Q\) discard respective masses \(\beta_L,\beta_R\) under those distributions, then
\[
\|PTQ\|_*\ \ge\ (1-\sqrt{\beta_L}-\sqrt{\beta_R})\mu^m.
\]
For the left deletion, write \(T=X\Sigma Y^*\) in singular-value form and split \(\Sigma\) as \(\Sigma^{1/2}\Sigma^{1/2}\). The squared Frobenius norm of \((I-P)X\Sigma^{1/2}\) is precisely \(\beta_L\mu^m\), and the squared norm of \(\Sigma^{1/2}Y^*\) is \(\mu^m\). Therefore \(\|(I-P)T\|_*\le\sqrt{\beta_L}\mu^m\). Apply the transposed argument for the right deletion and use \(T-PTQ=(I-P)T+PT(I-Q)\), with \(\|PZ\|_*\le\|Z\|_*\).

For disjointness specifically, \((AA^*)^{1/2}=(A^2+I)/\sqrt5\), so \(p=r=(3/5,2/5)\) and \(\mu=\sqrt5/2\).

### An embedded power with controlled degrees

Take \(m=\lfloor\sqrt n\rfloor\). Choose a uniformly random \(m\)-coordinate subset \(S\) of \([n]\). On coordinates outside \(S\), fix row letters independently uniformly in \([b]\) and fix the column letters to their partners under a permutation supported by \(A\). On \(S\) leave both sides free. The resulting restriction of the support indicator is exactly \(A^{\otimes m}\).

Consider a row drawn from \(p^{\otimes m}\) within this restriction. Its distribution \(Q_p\) as a full \([b]^n\) row mixes the specified coordinates \(S\) with independent uniform letters elsewhere. Let \(U_n\) denote the uniform distribution on full rows. Its likelihood ratio is
\[
f_p(x)=\mathbb E_S\prod_{i\in S} b\,p_{x_i}.
\]
With \(S,T'\) independent uniform \(m\)-subsets, coordinate independence gives
\[
\mathbb E_{U_n}f_p^2
=\mathbb E_{S,T'}(1+\kappa_p)^{|S\cap T'|},
\qquad \kappa_p=b\sum_i p_i^2-1\le b-1.
\]
The \(j\)-th binomial moment of the intersection is
\[
\mathbb E\binom{|S\cap T'|}{j}
=\binom mj\frac{(m)_j}{(n)_j}
\le \binom mj(m/n)^j,
\]
where \((t)_j=t(t-1)\cdots(t-j+1)\). Expand the power and use \(1+x\le e^x\) to bound the second moment by \(e^{\kappa_p m^2/n}\le e^{b-1}\). The same holds for the column distribution \(Q_r\), since the supported permutation sends a uniform letter to a uniform letter. Thus Cauchy–Schwarz bounds \(Q_p(H)\) and \(Q_r(H)\) by \(e^{(b-1)/2}\sqrt{U_n(H)}\) for any corresponding set \(H\).

Assume \(\mu>1\), and let
\[
D=\left\lfloor\frac{m\ln\mu}{2\ln a}\right\rfloor,\qquad 
c_b=\frac{e^{-(b-1)}}{1024}.
\]
For sufficiently large \(n\), if the circuit has at most \(c_b ND\) wires, the fractions of rows and columns of degree greater than \(D\) are each at most \(c_b\). In a random embedded power the expected total discarded mass, measured with \(p^{\otimes m}\) and \(r^{\otimes m}\), is at most \(2e^{(b-1)/2}\sqrt{c_b}=1/16\). Choose one restriction with discarded mass at most \(1/16\) and discard its high-degree rows and columns. Each discarded mass is at most \(1/16\). The nuclear lower bound is at least \(\mu^m/2\); the Fourier upper bound is \(1+a^D\le 1+\mu^{m/2}\). These contradict each other for sufficiently large \(m\).

For a bound uniform in \(q\), put \(x=m\ln\mu/(2\ln a)\). When \(x\ge 2\), \(D\ge x/2\). Otherwise \(N x<2N\), and the trivial \(2N\) lower bound follows since every row and column is nonzero. Hence for all sufficiently large \(n\), independent of \(q\), the wire bound is \(c_b N m\ln\mu/(4\ln a)\). Changing \(m=\lfloor\sqrt n\rfloor\) to a constant times \(\sqrt{\ln N}\) gives the claimed form.

### Classification of the seed

Permute columns to move a supported permutation to the diagonal. This preserves the nuclear norm, and the resulting \(A'\) has trace \(b\), so \(\|A'\|_*\ge b\). Equality holds precisely when \(A'\) is positive semidefinite. To see the implication, take a real singular-value decomposition \(X\Sigma Y^*\). If the trace equals the sum of the singular values, every diagonal entry of \(Y^*X\) at a positive singular value is 1. The corresponding unit columns of \(X,Y\) coincide. Thus \(A'\) is a nonnegative sum of symmetric rank-one matrices. The converse is immediate from the eigenvalues of a positive semidefinite matrix.

A positive semidefinite \(0\)-\(1\) matrix with diagonal 1 is the Gram matrix of unit vectors with inner products 0 or 1. Inner product 1 is equality of those vectors. The equality classes yield a direct sum of square all-ones blocks. Its tensor powers remain direct sums of all-ones blocks. One middle gate per block uses one wire at each row and column in the block, so \(2N\) wires suffice, and \(2N\) is necessary since no row or column is zero. All other supported-permutation seeds have \(\mu>1\), and the lower bound above applies.


## Stronger lower bound when every edge belongs to a perfect matching

Suppose additionally that every nonzero position of \(A\) belongs to a supported permutation, and that \(A\) is outside the direct-sum case. Then every depth-two support circuit over \(\mathbb F_q\) has at least \(c'_A N\ln N/\ln(1+\sqrt{2q})\) wires, with the threshold depending only on \(A\).

Write \(u\) for the uniform probability vector on the \(b\) letters. Average all supported permutations with total mass 1, giving a coupling that is strictly positive on the support and has both marginals \(u\). We can perturb this coupling to have marginals
\[
u_L'=\frac{u-\lambda p}{1-\lambda},\qquad
u_R'=\frac{u-\lambda r}{1-\lambda}
\]
for all sufficiently small \(\lambda>0\). For each connected component of the bipartite support graph, the numbers of row and column letters agree because a supported permutation restricts to a bijection there. The masses of \(p\) and \(r\) on its respective sides also agree, since \(B\) splits into blocks across the components and the two square-root matrices of each block have the same trace. Hence the marginal changes have equal sums on the two sides of every component. Such changes lift to real edge weights by solving on a spanning tree of each component: assign the change at a leaf to its one edge, subtract it from the incident vertex on the other side, and remove the leaf. The equal sums ensure consistency at the last vertex. This linear lift tends to zero as \(\lambda\to0\), so for small fixed \(\lambda\) it preserves nonnegativity of the original strictly positive coupling.

Now choose coordinates independently active with probability \(\lambda\), and at each inactive coordinate fix a pair drawn from the perturbed coupling. On the active coordinates leave both sides free, giving an \(m\)-coordinate embedded power where \(m\) is the number of active coordinates. Unconditionally, a row drawn from its leverage distribution within this restriction is uniform on all \([b]^n\), since its marginal at each coordinate is \(\lambda p+(1-\lambda)u_L'=u\) and the coordinates are independent. Likewise a column is uniform.

Put \(m_0=\lfloor\lambda n/2\rfloor\) and \(D=\lfloor m_0\ln\mu/(2\ln a)\rfloor\). For large \(n\), \(\Pr(m\ge m_0)\ge 1/2\) by the binomial variance bound. If the circuit has at most \(ND/128\) wires, the sum of the uniform probabilities of row and column degree greater than \(D\) is at most \(1/128\), by summing their degree contributions to the wire count. Thus the expected discarded leverage mass conditional on \(m\ge m_0\) is at most \(1/64\). Choose such a restriction with that bound and retain the endpoints of degree at most \(D\). Its nuclear lower bound is at least \(\mu^m/2\), while its Fourier upper bound is at most \(1+a^D\le1+\mu^{m/2}\), a contradiction for large \(m\). The floor and large-\(q\) cases follow from the same argument as in the main theorem, using \(m_0=\Theta_A(n)\) and the universal \(2N\) lower bound.

## Exact support normalization and sharp rank overhead

A second transfer is purely algebraic and applies to any finite matrix. Let \(q=p^e\), with \(p\) prime. Given \(M=UV\) over \(\mathbb F_q\), its \(0\)-\(1\) support indicator has a depth-two factorization over \(\mathbb F_q\) with endpoint degree at most
\[
\binom{d+p-2}{p-1}^{e}
\]
at each endpoint of original degree \(d\), with the binomial coefficient taken to be zero when \(d=0\). Indeed, \(z^{q-1}\) is the nonzero indicator in the field, and
\[
(M_{xy})^{q-1}
=\prod_{i=0}^{e-1}
\left(\sum_j U_{xj}^{p^i} V_{jy}^{p^i}\right)^{p-1}.
\]
Expand each factor by weak compositions of \(p-1\) across the original middle gates. Each term is one product of a left function of \(x\) and a right function of \(y\). Only terms supported on the \(d\) active middle gates can appear at an endpoint. The \(e\) independent composition choices give the stated count, which is at most \(d^{e(p-1)}\).

In particular, among matrices of rank \(r_0\ge1\), the greatest possible rank of the support indicator is exactly
\[
\binom{r_0+p-2}{p-1}^{e}.
\]
The bound follows by using a rank factorization with \(r_0\) middle gates. For equality use the dot-product matrix on \(\mathbb F_q^{r_0}\times\mathbb F_q^{r_0}\), of rank \(r_0\). Its support indicator factors as \(E C E^{\mathsf T}\). Here \(E\) has one column per monomial obtained from the expansion, evaluated at every vector in \(\mathbb F_q^{r_0}\). The diagonal matrix \(C\) has the corresponding products of multinomial coefficients. All those coefficients are nonzero since they are multinomial coefficients of \(p-1\). Each coordinate exponent of a monomial is \(\sum_{i=0}^{e-1} a_i p^i\), where \(a_i\in\{0,\ldots,p-1\}\), and its digits recover the composition entries at that coordinate. The exponents in each coordinate are less than \(q\), and the monomials are distinct. Evaluation of these reduced monomials is linearly independent on the full grid, by the univariate root bound applied one variable at a time. Thus \(E\) has full column rank and \(E^{\mathsf T}\) has full row rank. Invertibility of \(C\) gives equality.

Assume separately the planar spectral-flat hypothesis used in Ye's Corollary 10.7. For a family of finite-field support circuits for disjointness with left and right degree bounds \(2^{(\ell+o(1))n}\), \(2^{(r+o(1))n}\), normalization gives exact disjointness circuits with exponents at most \(e(p-1)\ell\) and \(e(p-1)r\). Applying that corollary yields
\[
\ell+r\ge \frac{\sqrt{10}-3}{2e(p-1)}.
\]
The same degree tradeoff follows for partial match by column restriction. This exponent is conditional on the external spectral premise. Neither the unconditional wire lower bound nor the sharp rank formula uses that premise. [Ye, Corollary 10.7](https://arxiv.org/html/2612.05835v1#S10.SS4)

## Source comparison and verification

Ye's nuclear-norm Proposition 10.9 applies to exact complex matrices with bounded coefficients. His Question 10.15 asks for lower bounds for the support model over a field with more than two elements. The finite-field Fourier expansion here controls complex factor norms by endpoint degrees, and the random restriction transfers this control to a wire bound while retaining a positive fraction of the exact nuclear norm. Tomar's independent results for field-valued exact disjointness circuits use the spectral-flat hypothesis for the unbounded-coefficient conclusions. Tomar also proves results for exact transforms over \(\mathbb R\) or \(\mathbb C\) with bounded-modulus coefficients. [Ye, §§10.5–10.6](https://arxiv.org/html/2612.05835v1#S10.SS5) · [Tomar, Theorem 5.5 and Remark 5.6](https://hexagonmath.org/pdf/2612.00225v2#page=43)

Each middle gate contributes a character pairing. Their tensor product turns endpoint sparsity into a norm bound, and the restriction controls which high-degree endpoints can be discarded.

The dichotomy, wire estimate and exact normalization have written proofs. The spectral-flat premise occurs only in the stated degree-exponent consequence.

