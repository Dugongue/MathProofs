# Prime-power determinant strength with column projections

Fix \(n=p^a\) for a prime \(p\) and \(a\ge1\). Split the columns of an \(n\times n\) matrix into \(s\) columns \(A\) and \(m=n-s\ge1\) columns \(B\). For a homogeneous degree-\(n\) polynomial let \(\pi_s\) select its component of total degree \(s\) in \(A\). In a homogeneous strength decomposition, permit a summand \(f g\) when \(\pi_s(fg)=0\) or when \(\pi_s(fg)\) has a homogeneous factor \(a(B)\) of positive degree prime to \(p\). The complementary factor in \(\pi_s(fg)\) may mix all the columns. Border strength uses closure over an algebraic closure and the same summand rule.

**Theorem.** The ordinary and geometric border homogeneous strength of \(\det_n\) with this rule are both \(n\), over every field. For \(n=9,s=2\) this allows arbitrary cubic factors depending solely on two fixed columns, paired with arbitrary sextics. It also allows products in which every monomial has \(A\)-degree above two, and products having a factor of degree prime to three depending only on the other seven columns.

## A full-rank common zero

Let \(U\) be the open subset of projective \(n\times m\) matrices of full column rank and \(L\) its tautological line. If \(r<n\) and \(d_i>0\) are prime to \(p\), then

\[
 \prod_{i=1}^r (1-[L]^{d_i})\ne 0\quad\text{in }K_0(U).
\]

Dropping the other \(s\) columns gives a morphism \(\mathrm{PGL}_n\to U\) preserving the tautological line. On \(\mathrm{PGL}_n\), put \(z=1-[L]\). Its Grothendieck ring is

\[
 K_0(\mathrm{PGL}_n)=\mathbb Z[z]/\bigl(z^n,\tbinom nj z^j\ (1\le j<n)\bigr).
\]

For this calculation start at the first column line in \(\mathbb P^{n-1}\), where \(z^n=0\). After \(i\) independent columns, the next is a vector of \(E=L^\vee\otimes K^n\) outside the trivial subbundle formed by the preceding columns. Homotopy invariance and localization impose the exterior Euler class of the dual quotient, using the Koszul resolution of the removed subbundle. With \(j=n-i\) the total exterior-power series is \((1+[L]t)^n/(1+t)^i\), truncated at degree \(j\). Substituting \(1+[L]t=(1+t)-zt\) and then \(t=-1\) gives \(\binom nj z^j\). Iterating accounts for the displayed presentation. Modulo \(p\) this becomes \(\mathbb F_p[z]/(z^n)\) by Frobenius. The pullback of each \(1-[L]^{d_i}\) has \(z\)-order one, with nonzero leading coefficient, because \(p\nmid d_i\). Their product survives. In particular fewer than \(n\) homogeneous forms of such degrees on the rectangular matrix space must have a common geometric zero of full column rank. Otherwise their Koszul complex makes the product vanish on \(U\). The \(n\) linear coordinates of a single column attain the bound. [Weibel, The K-book](https://www.maths.ed.ac.uk/~v1ranick/papers/weibelKbook.pdf) · [Chen and Zhao, determinant strength](https://arxiv.org/html/2607.21015v1#S4)

The conclusion survives specialization in the following form. Work over a discrete valuation ring \(R\), let \(U_R\) be its rectangular full-rank open, and suppose the \(r\) forms are defined over the fraction field. Their common zeros in the generic \(U\) have closure \(Z\) inside \(U_R\). If \(Z\) missed the special fiber, remove \(Z\) to get an open \(W_R\) with the same full special fiber. On the generic fiber of \(W_R\) the exterior Euler product vanishes by the Koszul argument. In the coherent Grothendieck group of \(W_R\), localization expresses this Euler class as a pushforward \(i_*\alpha\) from the special fiber \(i\). Derived pullback \(i^!\) of \(i_*\alpha\) is zero: the two Tor terms agree because the special fiber is cut out by a uniformizer and has trivial conormal line. Derived pullback of the vector-bundle product is ordinary restriction. Therefore the Euler class vanishes on the smooth special fiber, contradicting the nonvanishing just proved. This establishes the specialization assertion even when some form coefficients have poles.

## Applying the projection

Laplace expansion along a column of \(B\) gives \(n\) admissible products. For the lower bound suppose the determinant is a border limit of a layout with \(r<n\) admissible products. There are finitely many choices of the projected factor degrees, including the zero projection. One fixed choice suffices for border membership. A curve through the target and a finite extension of its function field provide a tensor family over a discrete valuation ring whose generic projection is

\[
 \pi_s(T)=\sum_{i=1}^{r'}a_i(B)b_i(A,B),\qquad r'\le r,
\]

with the special tensor equal to \(\det_n\). The coefficients of the projected family are integral. The closure in the full-rank \(U_R\) of the common zero locus of the \(a_i\) is contained in the closed locus where every coefficient in \(A\) of \(\pi_s(T)\) vanishes. This containment follows from the generic identity. At the special fiber the projected tensor is the determinant itself. When \(B\) has full column rank, it extends to an invertible matrix by choosing the remaining \(s\) columns, so the determinant is a nonzero polynomial in \(A\). Hence this closure cannot meet the special fiber of \(U_R\). That contradicts the specialization assertion for \(r'<n\) and proves the theorem.
