# Finite-dimensional quartic tensor bootstrap

The pinned Unsolved Science audit FORM-20706 identifies uniqueness of the moment sequence as the target behind the tensor bootstrap. At each fixed tensor size, the results below establish uniqueness for the nonnegative-coupling quartic pillow action and convergence of a finite semidefinite hierarchy. We use positivity on all coordinate squares averaged to invariants, and the full summed Dyson–Schwinger operator on invariant polynomials. The scope is the convergent finite-dimensional Gibbs law. The portfolio's moment-recovery work supplies the separation principle that a specified family of positive moments be tied to an actual measure, which here comes from a radial sum-of-squares estimate. [Pinned FORM-20706 audit by unbowedgod](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/FORM-20706/unbowedgod-spec-audit-tensor-moment-uniqueness.json) · [Pagliaroli–Pérez Sánchez–Smith, §§3.3 and 4.1](https://arxiv.org/html/2604.19714v2) · [Portfolio moment recovery](https://github.com/Dugongue/MathProofs/blob/main/MemoryInvariantTransfers/Science.md)

## 1. The moment law is unique at each finite size

Let $T$ belong to $\bigotimes_{j=1}^D\mathbb C^{n_j}$, viewed as $\mathbb R^d$ with $d=2\prod_jn_j$. Let $M_j(T)$ be the matrix flattening separating tensor factor $j$ from the others and let $H_j=M_jM_j^*$. Set
\[
 R=\sum_{i=1}^d x_i^2,\qquad
 Q=\sum_{j=1}^D b_j\operatorname{tr}(H_j^2),\qquad
 S=aR+Q,\qquad a>0,\ b_j\ge 0 .
\]
The case $D=3$, all $n_j=N$, $a=N^2$ and $b_j=N^2g/2$ is the quartic action of Eq. (4.1) with the scaling in Eq. (4.3) and $g\ge 0$. Let $K=\prod_j U(n_j)$ act by the tensor product and let $\mathcal R$ denote group averaging on the real coordinate polynomials. Define
\[
 \mathcal A f=\Delta f-\nabla S\cdot\nabla f.
\]
For an invariant real polynomial $\mathcal A f$ is again invariant. This is the real generator form of the summed integration-by-parts equations. An invariant graph basis can be used, since Schur–Weyl duality in each factor spans the invariant polynomials by contractions pairing covariant and contravariant indices of the same colour. More explicitly, in a balanced homogeneous degree the commuting endomorphisms in each tensor factor are spanned by permutations. Pairing the original coordinates according to those permutations gives the coloured bipartite graphs, with disjoint unions included. Their real and imaginary parts span the real invariant subspace. The real part of the Wirtinger form of integration by parts agrees with $\mathcal A$ up to a common factor of four. [Summed equations (3.16)–(3.17)](https://arxiv.org/html/2604.19714v2#S3.SS3)

**Theorem.** Let $L$ be a real linear functional on the invariant polynomial ring. Assume
\[
 L(1)=1,\qquad L(\mathcal R(p^2))\ge 0\text{ for every real polynomial }p,\qquad
 L(\mathcal A f)=0\text{ for every invariant real polynomial }f.
\]
Then for every invariant polynomial $f$,
\[
 L(f)=\frac{\int_{\mathbb R^d} f(x)e^{-S(x)}\,dx}{\int_{\mathbb R^d}e^{-S(x)}\,dx}.
\]

Write $\widetilde L=L\circ\mathcal R$, so $\widetilde L(p^2)\ge0$ on every square. The action on $\mathbb R^d$ is orthogonal and $S$ is invariant, so $\mathcal R\mathcal A=\mathcal A\mathcal R$ on all polynomials. Therefore $\widetilde L(\mathcal A p)=0$ for every real polynomial $p$. Every $\operatorname{tr}(H_j^2)$ is a sum of real polynomial squares, being the squared Frobenius norm of the Hermitian matrix $H_j$. Thus $Q$ and each $R^kQ$ are sums of squares.

Apply the generator identity to $R^{k+1}$ and use Euler's identity for the homogeneous parts of $S$. With $m_k=\widetilde L(R^k)$,
\[
 (d+2k)m_k=2a m_{k+1}+4\widetilde L(R^kQ).
\]
In particular, for every $k\ge0$,
\[
 0\le m_k\le a^{-k}(d/2)_k,\qquad (z)_k=z(z+1)\cdots(z+k-1).
\]
For every coordinate, $0\le\widetilde L(x_i^{2k})\le m_k$, since $R^k-x_i^{2k}$ expands into monomial squares with nonnegative coefficients. The bound $m_k\le ((d/2+k)/a)^k$ implies the divergent Carleman sum in every coordinate. Nussbaum's multivariate Carleman theorem therefore gives a probability measure $\mu$ representing $\widetilde L$. Also, for $0<t<a$, monotone convergence and the binomial series give
\[
 \int e^{t R}\,d\mu\le \sum_{k=0}^\infty \frac{(d/2)_k}{k!}(t/a)^k
     =(1-t/a)^{-d/2}.
\]
[Nussbaum's theorem](https://doi.org/10.1007/s00013-021-01599-9)

Apply the polynomial generator identities to Taylor partial sums of $e^{i\xi\cdot x}$ for each real $\xi$. These sums and their derivatives through order two are bounded in absolute value by a constant depending on $\xi$ times $e^{|\xi||x|}$. Multiplying the first derivatives by the cubic $\nabla S$ still gives a $\mu$-integrable bound by the displayed exponential moment. Dominated convergence gives $\int\mathcal A(e^{i\xi\cdot x})\,d\mu=0$. The Fourier transform of $\Delta\mu+\nabla\cdot(\mu\nabla S)$ is consequently zero. Since $\mu$ and $\mu\nabla S$ are finite measures, this is an identity of tempered distributions. Injectivity of the Fourier transform proves the stationary elliptic equation
\[
 \Delta\mu+\nabla\cdot(\mu\nabla S)=0 .
\]

Elliptic regularity for the Laplacian with smooth lower-order coefficients gives a smooth nonnegative density $\rho$ for $\mu$. Put $u=e^S\rho$ and $w=e^{-S}$, so $\nabla\cdot(w\nabla u)=0$. Choose smooth cutoffs $\chi_\ell$ supported on the ball of radius $2\ell$, equal to one on the ball of radius $\ell$, with $|\nabla\chi_\ell|\le C/\ell$. Testing the last equation against $\chi_\ell^2/(u+1)$ and using Cauchy–Schwarz gives
\[
 \int \chi_\ell^2 w|\nabla\log(u+1)|^2
     \le 4\int w|\nabla\chi_\ell|^2 .
\]
Indeed differentiating the test function makes the left integral equal to twice the integral of $\chi_\ell w\nabla\log(u+1)\cdot\nabla\chi_\ell$. The right side tends to zero because $\int w<\infty$, which follows from $S\ge aR$. On every ball, the nonnegative left integrand therefore vanishes. Thus $u$ is constant, and normalization shows that $\rho$ is the Gibbs density. Conversely that density satisfies the polynomial generator identities by integration by parts and satisfies positivity by integration. $\,\square$

## 2. Every fixed moment has convergent finite SDP bounds

**Theorem.** For each integer $s\ge 2$, let $\mathcal F_s$ consist of linear functionals on invariant polynomials of degree at most $2s$ satisfying normalization, $L_s(\mathcal R(p^2))\ge0$ for $\deg p\le s$, and all generator identities with invariant test polynomials of degree at most $2s-2$. In the quadratic case $Q=0$, use test degree at most $2s$. Then $\mathcal F_s$ is nonempty and compact. For each fixed invariant $f$, the minimum and maximum of $L_s(f)$ converge monotonically to the Gibbs expectation as $s$ tends to infinity.

In coordinates, positivity is a positive semidefinite condition on the finite matrix with entries $L_s(\mathcal R(x^{\alpha+\beta}))$ for the monomials $x^\alpha,x^\beta$ of degree at most $s$. The other conditions are linear and can be evaluated on finite polynomial bases. The same SDP can be built in full coordinate moments using the ordinary moment matrix. Impose invariance by requiring $\widetilde L_s(D_A p)=0$ for each coordinate monomial through degree $2s$ and a real basis $A$ of the product unitary Lie algebra, with $D_A$ the infinitesimal action. The degree is unchanged. For such an $A$, differentiation of $\widetilde L_s(p\circ\exp(tA))$ shows that it is constant in $t$, and the connected unitary groups are generated by these one-parameter subgroups. This gives exactly the invariant functionals. The Lie-algebra basis can use skew-Hermitian matrices with entries in $\{0,\pm1,\pm i\}$, so these linear equations have integer coefficients in real coordinates. One can then impose the generator equations on all coordinate monomials in the test degree, since averaging commutes with the generator. The Gibbs law gives an element at every order, and the constraints are closed. Restriction of a higher-order feasible functional to a lower order preserves all conditions.

For compactness, the radial identities above already bound $m_k$ through $k=s-1$. When $Q=0$ the higher test cutoff bounds $m_s$ by the same recursion. Otherwise, let $c=\sum_j b_j/n_j>0$. For each $j$, write $H=H_j$. Its trace is $R$, and
\[
 n_j\operatorname{tr}(H^2)-R^2
 =\sum_{i<l}(H_{ii}-H_{ll})^2+2n_j\sum_{i<l}|H_{il}|^2 .
\]
Consequently $Q-c R^2$ is a sum of squares, and multiplying by $R^{s-2}$ gives a sum of squares through total degree $2s$. Applying the radial identity at $k=s-2$ to the averaged extension of $L_s$ yields
\[
 4c\,m_s\le (d+2s-4)m_{s-2}.
\]
Finally each monomial of degree at most $2s$ factors into two of degree at most $s$. The moment-matrix Cauchy–Schwarz inequality bounds its absolute value by the square root of the product of the corresponding even moments. For a monomial of degree $k\le s$, its square has moment at most $m_k$ by the same multinomial argument as for a coordinate. All coordinates of the functional are therefore bounded, so $\mathcal F_s$ is compact.

The lower and upper optima exist, are monotone by restriction, and bracket the Gibbs value. From a sequence attaining either extreme take a diagonal subsequence whose restrictions converge at every fixed order, using compactness and the restriction property. The resulting full functional satisfies all positivity and generator identities. Section 1 identifies it with the Gibbs functional, so the corresponding endpoint limit is the Gibbs value. $\,\square$

Both statements have written proofs. The finite relaxations here impose positivity on every averaged coordinate square within the degree cutoff. This specifies the positivity used in the compactness and representation arguments. The finite-dimensional scope includes every finite $N$ and every stable nonnegative coupling in the stated quartic action. Related SDP convergence frameworks for polynomial invariant measures use moment compactness, while the radial estimates here supply compactness and a representing measure directly on the noncompact tensor space. [Korda–Henrion–Mezić](https://arxiv.org/abs/1807.08956)
