# Effective classification of full rank marked sphere retractions

## Result

Fix an even integer \(d\ge 2\). Call a nonzero integer 3-full if every prime in
its factorization has exponent at least three; both signs are allowed. Let

\[
 W=S^d_0\vee S^d_1\vee\cdots\vee S^d_n,
 \qquad x_0=1,
\]

and let \(X\) be obtained from \(W\) by attaching \(r\) cells of dimension
\(2d\). The attaching map of cell \(j\) is

\[
 L\sum_{0\le i\le k\le n}c_{j i k}[\iota_i,\iota_k],
 \qquad L=|\pi_{2d}(S^d)|,
\]

where the \(c_{j i k}\) are integers. Put

\[
 Q_j(x_1,\ldots,x_n)=
 \sum_{0\le i\le k\le n}c_{j i k}x_i x_k.
\]

Let an affine marking pencil be given by \(A\in M_{m,n}(\mathbb Z)\),
\(c,h\in\mathbb Z^m\), with every \(h_a\ne0\). A retraction is marked when,
for every row \(a\), both integers

\[
 \ell_a(x)= (Ax+c)_a,
 \qquad \ell_a(x)-h_a
\]

are 3-full, where \(x_i\) is the degree of the retraction on \(S_i^d\).

**Theorem.** Assume the effective \(abc\) theorem below. If \(A\) has rank
\(n\), then the marked retractions of \(X\) onto \(S^d_0\), up to homotopy
fixing \(S^d_0\), are effectively classifiable. More precisely, their degree
vectors are exactly

\[
 \mathcal S=\{x\in\mathbb Z^n:Q_1(x)=\cdots=Q_r(x)=0,
   \ \ell_a(x),\ell_a(x)-h_a\text{ are 3-full for every }a\}.
\]

The set \(\mathcal S\) is contained in an explicitly computable finite box,
independently of the coefficients of the \(Q_j\). Consequently its cardinality
and the number of marked relative retraction classes are computable; the latter
is

\[
 L^r|\mathcal S|.
\]

The statement is uniform for any computable family of quadratic systems
\(Q_{t,1},\ldots,Q_{t,r}\): the same finite box works for every parameter \(t\),
and exact integral classification is obtained by finite enumeration. If the
marking matrix has rank less than \(n\), no finiteness conclusion of this kind
can hold uniformly from the marks alone.

**Status.** This is an informal proof. The only conditional input is OpenAI,
*The abc conjecture*, Theorem A (effective \(abc\)); the topological obstruction
calculation and the finite enumeration are proved here. No formal verification
is claimed.

## Explicit integral bound

Write

\[
 T=\operatorname{tow}_6(10^{15}\cdot12),
 \qquad \operatorname{tow}_0(u)=u,
 \qquad \operatorname{tow}_{q+1}(u)=2^{\operatorname{tow}_q(u)}.
\]

For each marking row set

\[
 B_a=\max\{T|h_a|,|h_a|^4\}.
\]

Choose any set \(I\) of \(n\) rows for which the square submatrix \(A_I\) is
invertible. If \(C_{ak}\) denotes its cofactor in row \(a\in I\), then every
\(x\in\mathcal S\) satisfies

\[
 |x_k|\le D_k:=
 \frac{\displaystyle\sum_{a\in I}|C_{ak}|(B_a+|c_a|)}{|\det A_I|}
 \qquad(1\le k\le n).
\]

Thus the finite enumeration box is

\[
 \prod_{k=1}^n[-\lceil D_k\rceil,\lceil D_k\rceil]\cap\mathbb Z.
\]

To prove the bound, first consider one nonzero shift \(h\) and an integer \(u\)
such that \(u\) and \(u-h\) are 3-full. Put

\[
 g=\gcd(|u|,|h|),
 \qquad H=\max\{|u|,|u-h|,|h|\}.
\]

The three nonzero absolute values have one equal to the sum of the other two,
possibly after reordering, and division by \(g\) makes that positive triple
primitive. Since a 3-full integer \(v\) satisfies

\[
 \operatorname{rad}(|v|)\le |v|^{1/3},
\]

the radical of the primitive triple is at most

\[
 \operatorname{rad}(|u|)\operatorname{rad}(|u-h|)\frac{|h|}{g}
 \le H^{2/3}\frac{|h|}{g}.
\]

The cited effective \(abc\) theorem with \(\varepsilon=1/11\) has
\(N=1+\lceil11\rceil=12\). If \(H/g>T\), it gives

\[
 \frac Hg\le
 \left(H^{2/3}\frac{|h|}{g}\right)^{12/11},
 \qquad\text{hence}\qquad H^3\le\frac{|h|^{12}}g,
\]

so \(H\le |h|^4\). If \(H/g\le T\), then

\[
 H\le Tg\le T|h|.
\]

Therefore \(|u|\le H\le B_a\) whenever \(u=\ell_a(x)\). On the selected rows,

\[
 A_Ix=\bigl(\ell_a(x)-c_a\bigr)_{a\in I}.
\]

Cramer's rule and \(|\ell_a(x)-c_a|\le B_a+|c_a|\) give the displayed bounds
for the coordinates of \(x\). This proves both finiteness and the advertised
effective enumeration procedure: test each candidate exactly for the quadratic
equations and the finite-factorization 3-full conditions.

## Sphere-extension proof and exact fibre count

Maps \(W\to S^d_0\) fixing \(S^d_0\) are classified up to homotopy relative to
that sphere by their degree vector \(x=(1,x_1,\ldots,x_n)\). Naturality and
bilinearity of Whitehead products send the attaching map of cell \(j\) to

\[
 LQ_j(x)[\iota,\iota]\in\pi_{2d-1}(S^d),
\]

where \(\iota\) is the identity of \(S^d\). For even \(d\), the Whitehead square
\([\iota,\iota]\) has infinite order: its Hopf invariant is \(2\), up to the
orientation convention, by folding the two factors of \(S^d\times S^d\) and
evaluating the square of the sum of the two degree classes. Hence the map extends
over every cell exactly when \(Q_j(x)=0\) for all \(j\). This is the standard
Whitehead-product obstruction used in Čadek, Krčál, Matoušek, Vokřínek and
Wagner, *Extendability of continuous maps is undecidable*, arXiv:1302.2370,
especially the sphere-extension construction in its degree two case.

It remains to count extensions rather than only their degree vectors. For a fixed
solution \(x\), the component of the based mapping space of the wedge with that
degree vector is path connected. Filling one cell is a choice of a nullhomotopy
of its attaching composite, and two choices differ by

\[
 \pi_{2d}(S^d).
\]

The common multiplier \(L\) precomposes the attaching sphere by degree \(L\).
On this difference group it acts as multiplication by \(L\), hence trivially
because the group has order \(L\). The choices for distinct cells are
independent, so each degree vector contributes exactly \(L^r\) relative homotopy
classes. For fixed \(d\), the finite group \(\pi_{2d}(S^d)\), and hence \(L\),
is effectively computable by the fixed-dimension homotopy algorithms cited
below. The marking conditions filter degree vectors only, proving the count
\(L^r|\mathcal S|\).

## Sharpness of the rank condition

If \(\operatorname{rank}A<n\), choose a nonzero
\(v\in\ker(A)\cap\mathbb Z^n\), which exists after clearing denominators in a
rational null vector. For every marked degree vector \(x\), all vectors
\(x+qv\), \(q\in\mathbb Z\), have exactly the same marked values. Taking no
attaching cells, or only zero attaching quadratics, therefore gives infinitely
many marked retractions whenever one marked vector exists. Full column rank is
consequently the precise linear condition under which the marking pencil itself
supplies a uniform finite classification.

## Citations

1. OpenAI, *The abc conjecture*, December 11, 2026, Theorem A (effective \(abc\)),
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).
2. M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner,
   *Extendability of continuous maps is undecidable*, Discrete & Computational
   Geometry 51 (2014), 24–66, [arXiv:1302.2370](https://arxiv.org/abs/1302.2370).
3. M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner,
   *Polynomial-time computation of homotopy groups and Postnikov systems in fixed
   dimension*, SIAM Journal on Computing 43 (2014), 1828–1850,
   [arXiv:1211.3093](https://arxiv.org/abs/1211.3093).
