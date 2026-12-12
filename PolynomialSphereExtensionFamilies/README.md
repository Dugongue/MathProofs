# Effective Polynomial Sphere Extension Families

## Result and status

Fix an even integer \(d\ge2\). For \(n,r\ge1\), let

\[
 W=S^d_0\vee S^d_1\vee\cdots\vee S^d_n,
 \qquad x_0=1,
\]

and, for every integer parameter \(t\), let \(X_t\) be obtained from \(W\) by
attaching \(r\) cells of dimension \(2d\). The \(j\)-th attaching map is

\[
 L\sum_{0\le i\le k\le n}c_{jik}(t)[\iota_i,\iota_k],
 \qquad L=|\pi_{2d}(S^d)|,
\]

where every \(c_{jik}(T)\) is an explicitly given polynomial in
\(\mathbb Z[T]\). Put

\[
 Q_j(T,x)=\sum_{0\le i\le k\le n}c_{jik}(T)x_ix_k.
\]

Let \(A\in M_{m,n}(\mathbb Z)\), \(b,h\in\mathbb Z^m\), every \(h_a\ne0\),
and \({\rm rank}(A)=n\). Mark a degree vector \(x\in\mathbb Z^n\) when, for
each \(a\), both

\[
 \ell_a(x)=(Ax+b)_a,
 \qquad \ell_a(x)-h_a
\]

are nonzero 3-full integers: every prime exponent is at least three. Let
\(R_t\) be the set of marked retraction degree vectors for \(X_t\to S^d_0\),
and let \(\mathcal R_t\) be the set of relative homotopy classes of marked
retractions.

**Theorem.** Assume OpenAI, *The abc conjecture*, December 11, 2026,
Theorem A, as stated below. There are effective finite sets
\(B\subset\mathbb Z^n\) and \(E\subset\mathbb Z\), and an effectively
computable subset \(R_\infty\subset B\), such that

\[
 R_t=R_\infty\quad(t\notin E),
 \qquad |\mathcal R_t|=L^r|R_t|\quad(t\in\mathbb Z).
\]

For every \(t\), \(R_t\) is obtained by a finite exact test. In particular,
the exceptional parameter set is computable, not merely enumerable. If

\[
 F(z)=\sum_{t\ge0}|\mathcal R_t|z^t,
\]

then \(F(z)\) is a rational function. More explicitly, with
\(E_+=E\cap\mathbb N\),

\[
 F(z)=\frac{L^r|R_\infty|}{1-z}
       +\sum_{t\in E_+}L^r\bigl(|R_t|-|R_\infty|\bigr)z^t.
\]

The statement is a written informal proof. The \(abc\) input is conditional;
the obstruction calculation, polynomial common-root calculation, and fibre
count are otherwise mathematical arguments. No Lean verification is claimed.

## The effective arithmetic bound

The cited \(abc\) theorem says that, for coprime positive integers
\(a+b=c\),

\[
 c\le \max\{\operatorname{tow}_6(10^{15}N),
                 \operatorname{rad}(abc)^{1+\varepsilon}\},
 \qquad N=1+\lceil1/\varepsilon\rceil.
\]

Use \(\varepsilon=1/11\), so \(N=12\), and write

\[
 T=\operatorname{tow}_6(10^{15}\cdot12).
\]

If \(u\) and \(u-h\) are nonzero 3-full integers, set

\[
 g=\gcd(|u|,|h|),
 \qquad H=\max\{|u|,|u-h|,|h|\}.
\]

After division by \(g\), the three absolute values form a primitive positive
triple, with one equal to the sum of the other two. Since a 3-full integer
\(v\) satisfies \(\operatorname{rad}(|v|)\le |v|^{1/3}\), the radical of the
primitive triple is at most

\[
 H^{2/3}|h|/g.
\]

If \(H/g\le T\), then \(H\le T|h|\). Otherwise the cited theorem gives

\[
 H/g\le (H^{2/3}|h|/g)^{12/11},
 \qquad H^3\le |h|^{12}/g,
\]

and hence \(H\le |h|^4\). Therefore

\[
 |u|\le B(h):=\max\{T|h|,|h|^4\}.
\]

Choose \(n\) rows \(I\) of \(A\) for which \(A_I\) is invertible. If \(C_{ak}\)
is the cofactor of \(A_I\), every marked vector satisfies

\[
 |x_k|\le D_k:={\sum_{a\in I}|C_{ak}|(B(h_a)+|b_a|)\over|\det A_I|}.
\]

Thus use the explicit finite box

\[
 B=\prod_{k=1}^n[-\lceil D_k\rceil,\lceil D_k\rceil]\cap\mathbb Z^n.
\]

This bound depends only on the marking pencil and shifts, not on \(t\) or on
the attaching polynomials. Trial division gives an effective exact test for
the 3-full conditions on every point of this box.

## Exact classification of the parameter set

For a candidate \(x\in B\), compute the finitely many polynomials

\[
 q_{j,x}(T)=Q_j(T,x)\in\mathbb Z[T].
\]

If every \(q_{j,x}\) is zero, put \(x\in R_\infty\). Otherwise take the gcd
of the nonzero \(q_{j,x}\) in \(\mathbb Q[T]\), normalize it to a primitive
integer polynomial, and list its integer roots. Call the union of these roots
over all marked candidates \(E\). Polynomial gcd, integer-root isolation, and
the finite box search are effective. The elementary identity

\[
 q_{1,x}(t)=\cdots=q_{r,x}(t)=0
 \quad\Longleftrightarrow\quad
 t\text{ is a root of their gcd}
\]

shows that every marked candidate outside \(R_\infty\) occurs only at a
parameter in \(E\), while every candidate in \(R_\infty\) occurs at every
parameter. Consequently

\[
 R_t=R_\infty\quad\text{for every }t\notin E,
\]

and the same finite computation gives \(R_t\) when \(t\in E\). This is the
integral classification of the whole polynomial family. Summing the constant
tail and the finitely many corrections gives the displayed rational formula
for \(F(z)\).

## Sphere-extension obstruction and the exact fibre

Maps \(W\to S^d_0\) fixing \(S^d_0\) are classified up to homotopy relative to
that sphere by their degree vector \((1,x_1,\ldots,x_n)\). Naturality and
bilinearity send the attaching map of cell \(j\) to

\[
 LQ_j(t,x)[\iota,\iota]\in\pi_{2d-1}(S^d),
\]

where \(\iota\) is the identity of \(S^d\). For even \(d\), the Whitehead
square has infinite order: folding the two factors of
\(S^d\times S^d\) to \(S^d\) gives Hopf invariant \(2\), up to orientation.
Thus the map extends over all top cells exactly when

\[
 Q_1(t,x)=\cdots=Q_r(t,x)=0.
\]

This is the degree-two sphere-extension construction of Čadek, Krčál,
Matoušek, Vokřínek and Wagner cited below.

For a fixed solution \(x\), filling one cell is a choice of nullhomotopy, and
two choices differ by \(\pi_{2d}(S^d)\). Precomposition by the common degree
\(L=|\pi_{2d}(S^d)|\) acts as multiplication by \(L\) on this finite group,
so its image is zero. The choices for distinct cells are independent. Hence
each degree vector contributes exactly \(L^r\) relative homotopy classes.
The marking conditions filter degree vectors only, proving

\[
 |\mathcal R_t|=L^r|R_t|.
\]

## Citations

1. OpenAI, *The abc conjecture*, December 11, 2026, Theorem A (effective
   \(abc\)),
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).
2. M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner,
   *Extendability of continuous maps is undecidable*, Discrete & Computational
   Geometry 51 (2014), 24–66,
   [arXiv:1302.2370](https://arxiv.org/abs/1302.2370).
3. M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner,
   *Polynomial-time computation of homotopy groups and Postnikov systems in
   fixed dimension*, SIAM Journal on Computing 43 (2014), 1828–1850,
   [arXiv:1211.3093](https://arxiv.org/abs/1211.3093).
