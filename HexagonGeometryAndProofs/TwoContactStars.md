# Hilbert functions and Gorensteinness of two contact stars

**Theorem.** Let \(T_1,T_2\) be finite sets of points on a projective line over any field, with \(n\ge1\) and cardinalities \(r\ge s\ge n\). In the coefficient space \(\mathbb P^n\) of univariate polynomials of degree at most \(n\), let \(X(T_i)\) consist of the intersections of \(n\) distinct hyperplanes \(p(t)=0\) indexed by \(t\in T_i\), with the homogeneous interpretation at infinity. In characteristic zero these are contact stars on a single rational normal curve. Put \(u=|T_1\cup T_2|\). For \(d\ge0\), define
\[
E=d+n,\qquad a=\min(r,E),\quad b=\min(s,E),\quad c=\min(u,E).
\]
The Hilbert function of the reduced union is
\[
H_{X(T_1)\cup X(T_2)}(d)
=\binom a n+\binom b n-\binom{a+b-c}{n}.
\]
For disjoint \(T_1,T_2\), the \(h\)-vector is
\[
\left(
\binom{n-1}{n-1},\ldots,\binom{r-1}{n-1},
\binom{s-1}{n-1},\ldots,\binom{n-1}{n-1}
\right).
\]
For \(n\ge2\) and disjoint \(T_1,T_2\), the union is arithmetically Gorenstein exactly when \(r=s\) or \(r=s+1\). When \(n=1\), every such union is arithmetically Gorenstein.

This proves the Hilbert-function and Gorenstein assertions of Carlini–Catalisano–Favacchio–Guardo's Conjecture 6.1. The first formula also allows shared hyperplanes. The case \(r=n+d,\ s=n+1\) contains the degree-\(d+1\) relation in Graham's Veronese interpolation construction. [Carlini–Catalisano–Favacchio–Guardo, Conjecture 6.1](https://arxiv.org/pdf/2102.05128#page=16) · [Graham, Lemma 4](https://hexagonmath.org/pdf/2612.00438v1#page=4)

## Evaluating on a star by an exterior power

Work first in an affine coordinate \(z\) on the line containing all the chosen points. One may extend scalars to find such a coordinate and descend the rank conclusions, since field extension preserves matrix ranks. The hyperplane associated to \(t\) in the coefficient model is
\[
p(t)=0.
\]
In characteristic zero, or when every \(\binom{n}{j}\) is nonzero in the field, \(t\mapsto[(z-t)^n]\) is a rational normal curve in the coefficient space. Pulling \(p(t)=0\) back along its parameter \(a\) gives \((t-a)^n=0\), so this is its osculating hyperplane. Over an arbitrary field we use the family \(p(t)=0\) itself, which consists of hyperplanes corresponding to points of the dual rational normal curve of evaluation functionals. This distinction matters when the osculating hyperplanes of a primal rational normal curve degenerate in small characteristic.

Represent a point of \(X(T_i)\) by the monic polynomial \(\prod_{t\in I}(z-t)\) for an \(n\)-element subset \(I\subset T_i\). Put \(V=K[z]_{<E}\) and write \(e_t\in V^*\) for evaluation at \(t\).

We claim that evaluation of degree-\(d\) homogeneous forms at these monic points is dual, up to invertible scalings of the rows, to taking the span of
\[
e_{t_1}\wedge\cdots\wedge e_{t_n}
\]
for the appropriate subsets. To prove this, first dehomogenize a form \(F\) at the leading coefficient. Substitute the signed elementary symmetric functions of \(z_1,\ldots,z_n\) for the remaining coefficients, then multiply by the Vandermonde \(\Delta(z)=\prod_{i<j}(z_j-z_i)\). The result is in the linear span of the determinants
\[
\det(z_i^{j_\ell})_{i,\ell=1}^n,\qquad 0\le j_1<\cdots<j_n<E.
\]
The degree in each variable is at most \(d+n-1\). To see membership in every characteristic, perform the substitution on each coefficient monomial over \(\mathbb Z\). Its product with \(\Delta\) is alternating. Coefficients at repeated exponents are zero over \(\mathbb Z\), and each orbit of distinct exponents contributes an integral multiple of its determinant. This identity survives reduction in characteristic two.

The substitution is injective by algebraic independence of the elementary symmetric functions and because multiplication by \(\Delta\) is injective. The dimension of the source and the number of linearly independent determinants both equal \(\binom{d+n}{n}\), so this is an isomorphism onto the determinant space. At an ordered list of distinct roots the evaluation of the product is \(\Delta(t_1,\ldots,t_n)\,F(p)\), where \(\Delta\ne0\). The determinants are the pairings with wedge evaluations in the displayed basis of \(V\). This proves the claim.

## Two subspaces and the Hilbert function

Let \(U_i=\operatorname{span}\{e_t:t\in T_i\}\subset V^*\). The preceding identification makes the rank of the combined evaluation equal to
\[
\dim\bigl(\wedge^n U_1+\wedge^n U_2\bigr).
\]
For two subspaces \(U,W\) of a vector space, take a basis of \(U\cap W\), extend it separately to bases of \(U,W\), and extend their union to an ambient basis. The coordinate wedge bases give
\[
\wedge^n U\ \cap\ \wedge^n W=\wedge^n(U\cap W).
\]
Every list of at most \(E\) distinct evaluation vectors is independent by the univariate Vandermonde determinant. Hence \(\dim U_1=a,\ \dim U_2=b,\ \dim(U_1+U_2)=c\) and the theorem's first formula follows.

For disjoint root sets the formula simplifies to
\[
H(d)=
\begin{cases}
\binom{d+n}{n},& d+n\le r,\\[2mm]
\binom{r}{n}+\binom{s}{n}-\binom{\max(r+s-d-n,0)}{n},&d+n>r.
\end{cases}
\]
Use \(\binom{v}{n}=0\) for nonnegative \(v<n\). Taking successive differences gives the displayed \(h\)-vector.

## The top relation and the Gorenstein conclusion

Assume the root sets are disjoint. At degree \(d_*=r+s-2n\) the union has exactly one relation among its evaluation functionals. Every coefficient of this relation is nonzero, as follows.

At \(d_*\), \(E=r+s-n\) and \(U_1\cap U_2\) has dimension \(n\). Put \(P(z)=\prod_{t\in T_1\cup T_2}(z-t)\). For \(f\in K[z]_{<n}\), Lagrange interpolation implies that
\[
\sum_{t\in T_1\cup T_2} \frac{f(t)}{P'(t)}\,e_t=0\quad\text{in } V^*.
\]
Indeed, pairing with \(g\in V\) gives the leading-coefficient identity for \(fg\) of degree at most \(r+s-2\). Restrict the sum to \(T_1\). It gives a vector in \(U_1\cap U_2\), with the corresponding negative expression on \(T_2\). This map in \(f\) is injective because the \(e_t\) on \(T_1\) are independent and \(r\ge n\), so it parametrizes the intersection. In the bases of the independent evaluation vectors on each side, all \(n\)-row minors of the coefficient matrix for \(f=1,z,\ldots,z^{n-1}\) are nonzero Vandermonde minors times nonzero scalars. Its top wedge therefore has nonzero coordinates on every \(n\)-subset of each side. The determinant-to-form identification multiplies each coefficient of the relation by the corresponding nonzero \(\Delta(t_1,\ldots,t_n)\); hence it gives a relation supported at every point.

Let \(N=|X(T_1)\cup X(T_2)|\) and \(F_j\subset K^N\) be the values at the monic points of forms of degree \(j\), with \(F_{-1}=0\). Multiplication by the leading coefficient evaluates to multiplication by one and embeds \(F_j\) into \(F_{j+1}\). Modding the homogeneous coordinate ring by this nonzerodivisor gives the graded algebra with pieces \(F_j/F_{j-1}\) and coordinatewise multiplication. Put \(b=d_*+1\). We have \(F_b=K^N\). If \(\ell\) is the relation just constructed, the bilinear form on \(K^N\) given by \((v,w)\mapsto\ell(vw)\) is nondegenerate because all its diagonal weights are nonzero. It annihilates \(F_{i-1}\times F_{b-i}\) since the products have degree at most \(b-1\).

When the \(h\)-vector is symmetric, \(\dim F_{i-1}+\dim F_{b-i}=N\), so those two subspaces are exact annihilators. The same holds with \(i-1\) replaced by \(i\) and \(b-i\) by \(b-i-1\). Therefore multiplication gives a perfect pairing between the pieces of degrees \(i\) and \(b-i\) into the one-dimensional top piece. The Artinian reduction is Gorenstein, so the homogeneous coordinate ring is Gorenstein. Here the coordinate ring of the nonempty finite point set is Cohen–Macaulay, since it has dimension one and has the leading coefficient as a nonzerodivisor.

For \(n\ge2\), the binomial coefficients in each half of the \(h\)-vector increase strictly with their top index. The vector is symmetric for \(r=s\) and \(r=s+1\). For \(r\ge s+2\), its unique maximum is in degree \(r-n\), strictly to the right of the midpoint of degrees \(0,\ldots,b\), so it is not symmetric. An Artinian graded Gorenstein algebra has a symmetric Hilbert function by its socle pairing, which proves the converse. For \(n=1\), a reduced finite set in \(\mathbb P^1\) is a hypersurface. Scalar extension and descent of the Hilbert function and of the Gorenstein property give the stated field scope.

