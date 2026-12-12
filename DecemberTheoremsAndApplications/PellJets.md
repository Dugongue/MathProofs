# A multiplicity threshold for Pell congruences away from the branch points

**Status.** An informal continuation of the Manin project’s [products of Pell tori](https://github.com/Dugongue/MathProofs/tree/c0c9faa2fcc5bfe234321cee1196433a312f8cba/ProductsOfPellToriOverPolynomialRings) and [Pell-exponential links](https://github.com/Dugongue/MathProofs/tree/2893642037cc91a6187bb301fedc5abcd4c64b14/PellExponentialLinksOverPolynomialRings). The several-base algorithm uses [OpenAI, effective Zilber–Pink, Theorem 1.2 and §6.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf) via the [torus calculation](Exponents.md). The common-base threshold has a separate elementary proof. No independent certification or priority claim is intended.

## One common Pell equation

Over $\mathbb C[z]$ or $\overline{\mathbb Q}[z]$, take any number of pairs satisfying
$$
 A_i^2-(z^2-1)B_i^2=1.
$$
Allow finitely many tests
$$
 (z-c)^h\mid F(z,A_1,B_1,\ldots,A_r,B_r)
$$
with algebraic $c\ne\pm1$, $h\ge1$ and algebraic polynomial coefficients. The quotient in any test is a fresh variable and cannot appear in another test. Call $c$ torsion if $\lambda=c+\sqrt{c^2-1}$ is a root of unity. Changing the square root inverts $\lambda$.

**Theorem.** If $h\le2$ at torsion points, all solution indices and signs can be computed in Presburger arithmetic. There is **no multiplicity bound at nontorsion points**. In contrast, allowing $h=3$ already gives undecidability at the single torsion point $c=0$, with integer coefficients and a fixed number of pairs. With algebraic coefficients one congruence suffices for undecidability.

Thus the distinction persists after excluding the branch points that expose integers directly in Denef's construction. For background see [Denef, *The Diophantine Problem for Polynomial Rings and Fields of Rational Functions*](https://doi.org/10.2307/1997746).

Write $w^2=z^2-1$ and $U=z+w$. Since $U^{-1}=z-w$, this curve has Laurent coordinate ring in $U$. Its units are constant multiples of powers of $U$, by comparing extreme exponents in a product equal to one. The norm condition forces the constant to square to one. Hence
$$
 A_i+wB_i=\epsilon_i U^{n_i},\qquad \epsilon_i\in\{1,-1\},\quad n_i\in\mathbb Z.
$$
Conversely every such expression gives polynomial solutions, including negative powers by the inverse formula. All these polynomials have integer coefficients.

At $c$ put $s=z-c$ and choose either power series branch $w(s)$ with nonzero constant term. Compute it recursively by squaring. Both $A_i$ and $B_i$ are Laurent expressions in $U^{n_i}$ with coefficients regular at $s=0$, by adding and subtracting the conjugate expressions and dividing by $2$ or $2w$. At a torsion point, fix each index modulo the order of $\lambda$. Then
$$
 U^{n_i}\equiv\lambda^{n_i}(1+n_i U'(0)s/\lambda)\pmod{s^2},
$$
where the derivative is in $s$. Thus each constant coefficient is fixed and each linear coefficient is affine in the indices, even after polynomial substitution. Vanishing is an integer linear problem by expanding the algebraic coefficients in a rational basis of a common number field. All sign and residue branches are effective.

## Higher orders with several bases

Replace $z$ in the $i$th Pell equation by its own nonconstant algebraic affine function $t_i(z)$, using $w_i^2=t_i^2-1$ and $U_i=t_i+w_i$. This is an invertible change of polynomial variable for each pair. At a test point require all $w_i(c)\ne0$. Put $\lambda_i=U_i(c)$. A sufficient condition for deciding a test of order $h$ is
$$
 \prod_i\lambda_i^{v_i}=1\quad\Longrightarrow\quad
 \prod_i U_i^{v_i}\equiv1\pmod{s^h}\qquad(v\in\mathbb Z^r).
$$
This is automatic for $h=1$, and for every $h$ when the $\lambda_i$ are multiplicatively independent. It can be checked on a basis of the multiplicative relation lattice, computable by the number field method in the torus calculation. Use fixed $r$ and torus dimension at most $2r$ for this generalization. Tests with all values torsion and $h\le2$ can still be treated separately by the preceding argument.

**Claim.** Under this sufficient condition the divisibility test is effectively Presburger in the indices. Tests at different points can therefore be combined without bounding their number.

**Proof.** Fix signs and expand the test as
$$
 G(n,s)=\sum_{\nu} C_\nu(s) U(s)^{M_\nu(n)},
$$
where $U^v=\prod_i U_i^{v_i}$ and the series $C_\nu$ have algebraic coefficients known to the required precision. The $i$th component of each exponent is $a_{\nu i}n_i$ with $a_{\nu i}$ integral. Below we retain these original exponents, only deleting terms. This keeps the torus dimension fixed.

Suppose the remaining order is $l\ge1$. Impose the constant equation $\sum_\nu C_\nu(0)\lambda^{M_\nu(n)}=0$. The torus calculation gives an effective finite union of linear sets
$$
 n=a+\sum_{j=1}^b k_j d_j,\qquad k_j\in\mathbb N
$$
in the integer lattice, allowing signed periods. Keep previous restrictions by intersection and return to linear sets. On each new set the constant equation holds identically in $k$.

Group terms when $\lambda^{M_\nu(d_j)}=\lambda^{M_\mu(d_j)}$ for every $j$. Each group has zero constant sum separately. Indeed distinct characters on $\mathbb N^b$ are linearly independent, by grouping according to the first coordinate, applying the Vandermonde determinant to consecutive powers and continuing in the remaining coordinates. For $b=0$ there is one group.

Choose a representative $\mu$ in each group. By the sufficient condition, throughout the linear set the ratio of two powers in the group is congruent modulo $s^l$ to the fixed series $U^{M_\nu(a)-M_\mu(a)}$. The period-dependent factors have disappeared. Thus each group can be replaced to the required order by
$$
 U^{M_\mu(n)}
 \sum_{\nu\text{ in the group}} C_\nu(s) U^{M_\nu(a)-M_\mu(a)}.
$$
The inner series has zero constant term. Divide each inner series by $s$ and repeat on the resulting **sum** with order $l-1$. This permits cancellation between groups at later stages. Division loses exactly one coefficient of precision and the sufficient condition persists at the smaller order. Reaching order zero accepts the current set. This finite recursion proves the claim. $\square$

## Removing the conjectural input for one base

For copies of the common equation at a nontorsion point, choose the same square root for all pairs. Every relation on the values has exponent sum zero and therefore lifts identically to the series. We give an elementary replacement for the constant-equation step.

For algebraic $\lambda$ of infinite multiplicative order, consider $\sum_{j=1}^N c_j\lambda^{L_j(n)}=0$ with algebraic coefficients and integral affine exponents. Remove zero coefficients. In a number field containing the data choose a place at which $|\lambda|\ne1$. Otherwise $\lambda$ would be an algebraic integer with all conjugates of modulus one. Its powers would have bounded degree and monic minimal polynomials with bounded integer coefficients, forcing repetition. Find a place by factoring the fractional ideal and approximating conjugates. Invert $\lambda$ and negate exponents if needed to obtain $|\lambda|>1$.

For at least two terms, split by order of exponents, writing $L_1\ge L_2\ge\cdots$. In a zero sum,
$$
 |\lambda|^{L_1-L_2}\le \sum_{j=2}^N |c_j|/|c_1|.
$$
This follows by the triangle inequality also at a finite place. Compute a strict integer upper bound on the gap by approximation from above on the right and from below on the base. Branch over the allowed gaps $g$ and combine the first two terms as $(c_1\lambda^g+c_2)\lambda^{L_2}$. The number of terms decreases. Zero or one remaining term is immediate. This algorithm needs no fixed dimension assumption. Together with the series recursion it proves the common-base decision assertion.

## Third order at a single ordinary point

At $c=0$ choose $w(0)=i$. Then $U(0)=i$ and $U'(0)=1$. Require $A_j(0)=1$ and $B_j(0)=0$, equivalently $\epsilon_j i^{n_j}=1$. Thus $n_j$ ranges over precisely the even integers with the appropriate sign. Differentiating $A_j+wB_j=\epsilon_j U^{n_j}$ and its conjugate at zero gives $B_j'(0)=-n_j$. Hence
$$
 B_j(z)\equiv 2 x_j z\pmod{z^2},\qquad x_j=-n_j/2,
$$
with the $x_j$ independent arbitrary integers.

Take a system of integral quadratic equations $Q(x)=0$. Homogenize each to degree two by forming $Q^*(X,H)=H^2 Q(X/H)$ as a polynomial. Impose
$$
 z^3\mid Q^*(B_1,\ldots,B_r,2z).
$$
The expression is $4z^2Q(x)$ modulo $z^3$. These congruences therefore realize the entire system, including the scalar bilinear problem of [Manin, §7](https://arxiv.org/pdf/2007.10632). The normalizations are themselves order-three tests on $z^2(A_j-1)$ and $z^2 B_j$. For the fixed-number assertion take a fixed Diophantine polynomial for a computably enumerable complete set as in [the diagonal construction](Sections.md), specialize its input, represent nonnegative witnesses by sums of four squares, and introduce variables for the finitely many gates of the arithmetic circuit. This gives a fixed number of quadratic equations and variables.

Finally, if the resulting expressions tested for divisibility are $G_0,\ldots,G_{m-1}$, take $\theta$ of degree $m$ over the rationals, for instance the positive $m$th root of two. All Taylor coefficients of the $G_j$ after Pell substitution are rational. Thus the single congruence $z^3\mid\sum_j \theta^j G_j$ is equivalent to them all by rational linear independence. In each version the fresh quotient variables are uniquely determined over the rational function field. The construction adds no generic fibre dimension beyond the Pell factors.
