# The Baldi–Kočvara conjecture at arbitrary transversal corners

Let \(Q_D(g)\) consist of the polynomials \(\sigma_0+\sum_j g_j\sigma_j\), where the \(\sigma_j\) are sums of squares of real polynomials and each displayed summand has degree at most \(D\). Write \(D_{\mathrm{Put}}(f;g)\) for the least such degree, with value \(+\infty\) when there is no certificate.

**Theorem 1.** Let \(g_1,g_2\in\mathbb R[z_1,\ldots,z_n]\) vanish at \(p\), and suppose that their gradients there are linearly independent. Additional generators \(g_j\), if present, may be arbitrary polynomials strictly positive at \(p\). Then for some \(c,\varepsilon_0>0\) depending on the fixed generators and \(p\),
\[
D_{\mathrm{Put}}(g_1g_2+\varepsilon;g)\ \ge c\,\varepsilon^{-1/4}
\qquad(0<\varepsilon<\varepsilon_0).
\]
There is no Putinar certificate at \(\varepsilon=0\).

Taking just two generators and assuming the quadratic module is Archimedean gives the Baldi–Kočvara conjecture as stated in Remark 2.13 of Taveira Blomenhofer et al. and Conjecture 5.1 of Goel. The Archimedean assumption ensures existence of a finite certificate for \(\varepsilon>0\) by Putinar's theorem. The lower bound itself is local. Goel proves the exponent for a simplex and a two-ball lens. The proof below handles general level curves using a holomorphic coordinate chart and polynomial approximation with degree linear in the original certificate degree and \(\log(1/\varepsilon)\). [Taveira Blomenhofer et al., Remark 2.13](https://arxiv.org/abs/2610.24638) · [Goel, Conjecture 5.1](https://hexagonmath.org/pdf/2612.00320v2#page=14)

We prove a more general statement that also applies to quadratic modules with additional products of generators. Let \(g_1,\ldots,g_k\) vanish at \(p\) with linearly independent gradients. Let \(h_0=1\), and let \(h_j\), \(1\le j\le s\), be fixed polynomial generators with, in a real neighborhood of \(p\), factorizations
\[
h_j(z)=a_j(z)\prod_{i\in S_j}g_i(z),
\]
where \(a_j\) is real analytic and strictly positive there, and \(S_j\) is a proper subset of \([k]\). Allow \(S_j=\varnothing\). Use \(S_0=\varnothing\), \(a_0=1\).

**Theorem 2.** For \(k\ge 2\), any certificate
\[
\prod_{i=1}^k g_i+\varepsilon=\sum_{j=0}^s h_j\sum_\ell q_{j\ell}^{\,2}
\]
of degree \(D\) satisfies \(D\ge c\,\varepsilon^{-1/(2k)}\) for all sufficiently small \(\varepsilon>0\), with the constants uniform over certificates. No certificate exists at \(\varepsilon=0\). In particular, the lower bound holds even if all proper subproducts of the active constraints are allowed as generators.

## Polynomial approximation after a local change of coordinates

Choose an affine real \(k\)-plane through \(p\) on which \(z\mapsto(g_1(z),\ldots,g_k(z))\) has invertible derivative. Identify its coordinates with \(\mathbb R^k\) and restrict every polynomial to the plane. The inverse function theorem gives a holomorphic inverse \(\phi\) on a complex polydisc centered at \(0\), after shrinking. It is real on real inputs. On that polydisc also choose the holomorphic square roots of \(a_j\circ\phi\) that are positive at \(0\), shrinking again to ensure existence. Write \(u^2=(u_1^2,\ldots,u_k^2)\), \(P(u)=\prod_{i=1}^k u_i\), and \(q_j=(q_{j\ell})_\ell\). For real \(u\) in a fixed small cube, put
\[
F_j(u)=\left(\prod_{i\in S_j}u_i\right)\sqrt{a_j(\phi(u^2))}\,q_j(\phi(u^2)).
\]
Each \(F_j\) is even in the variables outside \(S_j\) and odd in the variables in \(S_j\). The identity becomes
\[
P(u)^2+\varepsilon=\sum_j\|F_j(u)\|_2^2. \tag{1}
\]

There is a fixed closed real box \(B\) with nonempty interior in the chosen \(k\)-plane on which all the \(g_i\) and all the \(h_j\) are strictly positive. Indeed, use \(\phi\) at a sufficiently small vector whose entries are positive and take a box around the resulting point. The certificate gives \(\|q_j\|_B\le C\) for \(0<\varepsilon\le 1\), where the norm is the supremum of the Euclidean tuple norm. Every entry of \(q_j\) has degree at most \(D\). This follows from the degree convention and the fact that the sum of squares of the highest-degree homogeneous parts is nonzero whenever one of those parts is nonzero. Restricting to the plane can only decrease the degree.

For any fixed bounded complex region in that plane, these bounds give \(\|q_j\|\le C_0 e^{C_1D}\) on that region. To see the uniform bound in tuple dimension, affinely rescale \(B\) to \([-1,1]^k\). Expand each tuple in products of univariate Chebyshev polynomials. The orthogonality integrals give the bound \(2^k C\) on each vector coefficient by the triangle inequality for the Euclidean norm. There are at most \((D+1)^k\) coefficients, and on the bounded complex region each basis product has norm at most \(C_2^{kD}\) for a fixed \(C_2\ge1\), by the Chebyshev recurrence. This proves the growth bound.

Choose \(b>0\) so that the functions \(F_j\) are holomorphic on a neighborhood of the closed complex polydisc of radius \(b\). The prefactors are bounded there and \(\phi(u^2)\) ranges over a fixed bounded set, so \(\|F_j\|\le C_3 e^{C_1D}\). Set \(a=b/4\). Truncate their Taylor series to degrees at most \(N\) in each variable and call the resulting vectors of polynomials \(A_j\). By Cauchy's coefficient formula and the vector norm triangle inequality,
\[
\sup_{u\in[-a,a]^k}\|A_j(u)-F_j(u)\|
 \le C_4 e^{C_1D}\,4^{-N}.
\]
In fact each coefficient at multi-index \(\alpha\) has norm at most \(C_3e^{C_1D}b^{-|\alpha|}\). Summing terms with at least one exponent exceeding \(N\) bounds the tail by a constant times \(4^{-N}\). Choose a common integer \(N\ge2\) with
\[
N\le C_5\bigl(D+1+\log(1/\varepsilon)\bigr)
\]
large enough to make this error at most \(\sqrt\varepsilon\). Each \(A_j\) inherits the coordinate parities of \(F_j\). All Taylor coefficients of coordinatewise exponents at most \(2\) are exact. Consequently (1) gives
\[
[u_1^2\cdots u_k^2]\sum_j\|A_j\|_2^2=1. \tag{2}
\]
All the Taylor coefficients used in the squares on the left are real. Equation (1) also implies the pointwise bound
\[
\|A_j(u)\|\le |P(u)|+2\sqrt\varepsilon \qquad(u\in[-a,a]^k). \tag{3}
\]

## Bounding the coefficient

We use the classical Bernstein inequality for real polynomials on an interval. On \([-a,a]\) a polynomial of degree at most \(N\) has derivative bounded at \(t\in(-a,a)\) by \(N/\sqrt{a^2-t^2}\) times its sup norm on that interval. Applying the inequality to inner products with unit vectors proves the same bound for vector polynomials. For a polynomial of degree at most \(N\) in each of \(k\) coordinates, any fixed Taylor coefficient at \(0\) of multi-index \(\alpha\) is bounded by \(C_\alpha N^{|\alpha|}\) times the sup norm on the cube. For this, take successive derivatives in nested concentric cubes, losing only constants at every step because the number of derivatives is fixed, and divide by \(\alpha!\).

Fix \(A=A_j\) and set \(e=\sqrt\varepsilon\). If \(\alpha\) has a zero coordinate, the coefficient \([u^\alpha]A\) is unchanged when that coordinate is set to zero. The sup norm of this restriction is at most \(2e\) by (3). Thus
\[
\|[u^\alpha]A\|\le C_\alpha N^{|\alpha|}e \quad\text{if any }\alpha_i=0. \tag{4}
\]
For the other coefficients, write \(\Delta A\) for the result of applying \(A\mapsto A-A|_{u_i=0}\) in each coordinate. The operations commute and delete exactly the monomials that miss at least one coordinate. The vector \(H=\Delta A/P\) is a polynomial of coordinate degrees at most \(N-1\). For \(|u_i|\ge\delta=a/(16N)\) in every coordinate, (3) and the inclusion–exclusion expansion of \(\Delta A\) give
\[
\|H(u)\|\le 1+\frac{2^{k+1}e}{\delta^k}.
\]
The full term contributes \(|P(u)|+2e\), and every other term, evaluated on a coordinate face, contributes at most \(2e\).

The bound extends to the whole cube with a factor at most \(2^k\). For one coordinate, with the other coordinates fixed, let \(M\) be the maximum norm on the full interval and \(L\) the maximum on the part where \(|u_i|\ge\delta\). If a maximizer \(t\) is in \([-\delta,\delta]\), compare its value to the value at the closer endpoint of that interval. There the derivative norm is at most \(2NM/a\) by Bernstein's inequality. Hence \(M\le L+(2N\delta/a)M\le L+M/8\). If a maximizer is outside, \(M=L\). Applying this in succession to each coordinate gives
\[
\|H\|_{[-a,a]^k}\le C(1+N^k e).
\]
For \(\alpha_i\ge1\) for all \(i\), the coefficient of \(A\) equals the coefficient of \(H\) at \(\alpha-\mathbf 1\). The coefficient estimate gives
\[
\|[u^\alpha]A\|\le C_\alpha N^{|\alpha|-k}(1+N^k e). \tag{5}
\]

In (2), each inner product has indices \(\alpha+\beta=2\mathbf 1\). If both indices are positive in every coordinate, then \(\alpha=\beta=\mathbf 1\). This pair contributes zero because \(S_j\) is proper, so \(A_j\) is even in at least one coordinate. Two indices each having a zero coordinate give an inner product bounded by \(C N^{2k}e^2\) by (4). If exactly one has a zero coordinate, (4) and (5) bound the inner product by \(C N^k e(1+N^k e)\). There are finitely many terms depending only on \(k,s\). Therefore (2) forces
\[
1\le C_6\bigl(N^k\sqrt\varepsilon+N^{2k}\varepsilon\bigr).
\]
This implies \(N\ge c_1\varepsilon^{-1/(2k)}\). Since \(\log(1/\varepsilon)+1=o(\varepsilon^{-1/(2k)})\), the degree bound for \(N\) gives \(D\ge c\,\varepsilon^{-1/(2k)}\) for sufficiently small \(\varepsilon\). A certificate at zero would extend to all positive margins with the same degree by adding a constant square, contradicting this bound. This proves Theorem 2. Taking \(k=2\), \(h_1=g_1,\ h_2=g_2\), and \(S_j=\varnothing\) for the additional positive generators proves Theorem 1.
