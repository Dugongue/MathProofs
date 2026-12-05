# Sharp degree rates for restricted products of box facets

Let \(k\ge2\), and let \(\mathcal F\subseteq 2^{[k]}\) be a family closed under taking subsets and containing every singleton. Define the quadratic module \(Q_{\mathcal F}\) using the generators
\[
w_{S,T}(x)=\prod_{i\in S}x_i\prod_{i\in T}(1-x_i),
\qquad S\in\mathcal F,\quad T\subseteq[k].
\]
An index can occur in both \(S\) and \(T\). The domain is \([0,1]^k\). The degree of a certificate is the maximum degree of any generator times its sum-of-squares multiplier. Let \(D_{\mathcal F}(\varepsilon)\) denote its least possible value for \(\prod_i x_i+\varepsilon\).

**Theorem.** If \(\mathcal F\ne2^{[k]}\), let \(r\) be the size of its smallest omitted set. Then
\[
D_{\mathcal F}(\varepsilon)
=\Theta_k\!\left(\varepsilon^{-1/(2r)}\right)
\qquad(\varepsilon\downarrow0),
\]
and no certificate exists at zero margin. When \(\mathcal F=2^{[k]}\), the exact degree is \(k\) for all \(\varepsilon\ge0\).

For example, if \(\mathcal F\) allows products of at most \(\ell\) distinct lower facets, with \(1\le\ell<k\), then the degree grows as \(\varepsilon^{-1/(2(\ell+1))}\). More generally, to obtain the same statement for any subproduct \(\prod_{i\in L}x_i\), apply the theorem to the family induced on \(L\). Restricting \(x_i=1/2\) for \(i\notin L\) cannot increase degree, and extending a certificate on \(L\) by ignoring the other variables cannot increase degree either. For \(|L|\le1\) the product is already a generator or the constant.

The generators explicitly distinguish the lower facets \(x_i=0\) from the upper facets \(x_i=1\). Goel's simplex and lens results compare ordinary Putinar certificates with full Schmüdgen certificates. Here, the size of the smallest missing lower-facet product determines an exact degree exponent, even when the allowed products are asymmetric. [Goel, *Where Schmudgen Needs Degree 2, Putinar Can Need Unbounded Degree*](https://hexagonmath.org/2612.00320v2)

## Upper bound

We first record the univariate degree facts needed to construct certificates. A polynomial nonnegative on \((-\infty,1]\) has a certificate using \(1-x\) alone with degree at most its own degree. A polynomial nonnegative on \([0,1]\) has a certificate using all squarefree products of \(x\) and \(1-x\) with that same degree bound. For either assertion, factor the polynomial over \(\mathbb R\). Real roots in the interior have even multiplicity and contribute squares, and real irreducible quadratics with positive leading coefficients are sums of squares by completing the square. For outside or endpoint roots, choose the sign of every remaining linear factor to make it nonnegative on the interval. These linear factors are nonnegative combinations of \(1\) and \(1-x\) on the half-line, or of \(x\) and \(1-x\) on the bounded interval. The remaining scalar is positive, as can be checked at an interior point where the polynomial is nonzero. Multiplication preserves the degree bound because products of sums of squares are sums of squares and even powers of a generator can be moved into the square multiplier. The zero polynomial has an empty certificate.

Fix an odd positive integer \(n\), put \(\delta=n^{-2}\), and use the Chebyshev polynomial \(U_{n-1}\) of the second kind. Define
\[
p(x)=\frac{U_{n-1}(\sqrt{1-x})}{n},\qquad
b(x)=xp(x)^2,\qquad a(x)=x-b(x).
\]
Here \(p\) is a polynomial of degree at most \((n-1)/2\), since \(U_{n-1}\) is even. For \(0\le x\le1\), write \(\sqrt{1-x}=\cos\theta\) with \(\theta\in[0,\pi/2]\). Then
\[
b(x)=\frac{\sin^2(n\theta)}{n^2}\le\delta
\quad\text{and}\quad
|p(x)|\le1 .
\]
The second inequality follows from \(|\sin(n\theta)|\le n|\sin\theta|\), which follows by induction from the addition formula. The formulas extend to endpoints by continuity. Thus \(0\le a(x)\le x\) there. For \(x<0\), write \(\sqrt{1-x}=\cosh t\) with \(t>0\). The identity \(U_{n-1}(\cosh t)=\sinh(nt)/\sinh t\) and convexity of \(\sinh(t)\) for \(t\ge0\) give \(p(x)\ge1\), so \(a(x)=x(1-p(x)^2)\ge0\). The trigonometric and hyperbolic formulas for \(U_{n-1}\) follow from its defining recurrence \(U_m(z)=2zU_{m-1}(z)-U_{m-2}(z)\) with \(U_0=1,\ U_1=2z\).

Write \(a_i=a(x_i)\), \(b_i=b(x_i)\), \(s_i=b_i/\delta\). The degree of \(a_i,b_i\) is at most \(n\). The half-line degree fact gives \(a_i\) a degree-\(n\) certificate using only \(1-x_i\). The interval degree fact gives \(1-a_i\) a degree-\(n\) certificate and \(1-s_i^2\) a degree-\(2n\) certificate, each using squarefree products of the two facets in coordinate \(i\). Also \(b_i=x_ip(x_i)^2\) has a degree-\(n\) certificate using its single lower facet.

For \(S\subseteq[k]\), let \(b_S=\prod_{i\in S}b_i\) and \(a_S=\prod_{i\in S}a_i\), with empty products equal to \(1\). If \(S\in\mathcal F\), the term \(b_Sa_{[k]\setminus S}\) directly belongs to \(Q_{\mathcal F}\) with degree at most \(kn\). Its factors have disjoint coordinates, and only the \(b_i\) require lower facets.

If \(S\notin\mathcal F\), then \(|S|\ge r\ge2\). Split \(S\) into nonempty sets \(I,J\), let \(s_I=\prod_{i\in I}s_i\), and use
\[
1+s_Is_J=\tfrac12(s_I+s_J)^2+\tfrac12(1-s_I^2)+\tfrac12(1-s_J^2).
\]
For either group \(L=I,J\), in any ordering of its indices,
\[
1-s_L^2=\sum_{i\in L}(1-s_i^2)\prod_{j\text{ before }i}s_j^2.
\]
Every term uses at most one lower facet, since each preceding factor is a square and the sole remaining certificate is in one variable. The degree of this certificate for \(1+s_Is_J\) is at most \(2n|S|\). Scaling by \(\delta^{|S|}\) and multiplying by the upper-facet-only certificate for \(a_{[k]\setminus S}\) certifies
\[
(b_S+\delta^{|S|})a_{[k]\setminus S}
\]
in \(Q_{\mathcal F}\) at degree at most \(2kn\).

The added terms can be paid for by a constant. For any \(L\subseteq[k]\), telescoping \(1-a_L\) gives terms \((1-a_i)\prod_{j\text{ before }i}a_j\). Each uses at most one lower facet and has certificate degree at most \(kn\). Thus, provided \(\varepsilon\ge\sum_{S\notin\mathcal F}\delta^{|S|}\), the expression
\[
\varepsilon-\sum_{S\notin\mathcal F}\delta^{|S|}a_{[k]\setminus S}
=
\left(\varepsilon-\sum_{S\notin\mathcal F}\delta^{|S|}\right)
+\sum_{S\notin\mathcal F}\delta^{|S|}(1-a_{[k]\setminus S})
\]
belongs to the same module with degree at most \(kn\). Add this to the preceding expansion certificates to obtain \(\prod_i x_i+\varepsilon\) at degree at most \(2kn\). Since \(\sum_{S\notin\mathcal F}\delta^{|S|}\le2^k n^{-2r}\), the smallest odd integer \(n\) at least \((2^k/\varepsilon)^{1/(2r)}\) gives the stated upper bound.

## Lower bound

Choose a set of size \(r\) omitted from \(\mathcal F\), relabel it as \([r]\), and set \(x_{r+1},\ldots,x_k=1/2\). A certificate restricts to one for \(2^{-(k-r)}x_1\cdots x_r+\varepsilon\), without degree increase. After rescaling it is a certificate for \(x_1\cdots x_r+2^{k-r}\varepsilon\). In each restricted generator the lower-facet factor is a proper subproduct of \(x_1,\ldots,x_r\). Indeed, any allowed set containing \([r]\) would force \([r]\in\mathcal F\) by closure under subsets. Its other factor is strictly positive at \(0\), since each upper facet has value \(1\) there and the specialized factors are positive constants. Apply the higher-codimension transversal-corner theorem to the \(r\) coordinate functions. It gives the claimed lower bound and the statement at zero margin. [Theorem 2 of *The Baldi–Kočvara conjecture at arbitrary transversal corners*](TransversalPutinar.md)

When \(\mathcal F=2^{[k]}\), the product of all lower facets is a generator and the constant is a square. The target has degree \(k\), which proves the matching lower bound.
