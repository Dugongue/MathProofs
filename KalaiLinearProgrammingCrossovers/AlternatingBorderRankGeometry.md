# Exact local charts for the minimum border partition-rank variety of alternating forms

Let \(K\) be any field, let \(U\) have dimension \(n\) over \(K\), and let \(d=2k\ge4\). Write \(\omega^{[j]}\in\bigwedge^{2j}U\) for the divided exterior power of \(\omega\in\bigwedge^2U\), given by the signed Pfaffian formula in every characteristic. Let \(X\subseteq\mathbb P(\bigwedge^d U)\) be the image closure of the projective map \([\omega]\mapsto[\omega^{[k]}]\). The [alternating partition-rank classification](AlternatingBorderRank.md) identifies \(X\) with the projective reduced locus of minimum geometric border partition rank among nonzero alternating \(d\)-tensors.

**Theorem.** For any direct sum \(U=A\oplus B\) with \(\dim A=d\), let \(X_A\) be the open set where the component in \(\bigwedge^d A\) is nonzero. There is an explicit isomorphism of \(K\)-varieties
\[
 X_A\simeq\operatorname{Hom}(A,B)\times
 \{z\in(\bigwedge^2 A^*)\otimes(\bigwedge^2B):\operatorname{rank}z\le1\}.
\tag{1}
\]
Here rank is ordinary matrix rank in the two indicated tensor factors. The Plücker points in this chart are exactly the points with \(z=0\).

In particular, \(X\) is geometrically normal. For \(n\ge d+3\) its geometric singular locus, with the reduced structure, is exactly the Plücker Grassmannian \(\operatorname{Gr}(d,U)\). At any of its points the chart gives the full product with the rank-one matrix cone, of matrix size \(\binom d2\times\binom{n-d}{2}\). Every nondecomposable point has a Zariski-open chart isomorphic to an open subvariety of affine space of dimension \(\binom n2-1\). For \(d\le n\le d+2\), \(X\) is the whole projective space and is smooth. For \(n<d\), it is empty.

The scheme here is the reduced image closure. In homogeneous coordinates it is the Proj of the quotient of \(K[y_I]\), with \(I\) ranging over \(d\)-subsets of a basis, by the kernel of the map sending \(y_I\) to the corresponding principal Pfaffian of the generic alternating matrix. All Pfaffians have the same degree, so the kernel is homogeneous. Flat scalar extension commutes with this kernel, and the quotient still embeds in a polynomial ring after every field extension. This gives the reduced geometric image closure over imperfect fields as well.

## Complementary Pfaffians

Fix a volume vector \(\nu\in\bigwedge^d A\). For \(\tau\in\bigwedge^2 A^*\) use contraction on \(\bigwedge A\) with the convention \(\iota_{\ell\wedge m}=\iota_m\iota_\ell\) for linear forms \(\ell,m\).

For a nondegenerate \(\theta\in\bigwedge^2 A\), write \(\theta^{[k]}=c\nu\), \(c\ne0\). Its reciprocal form \(\theta^\#\in\bigwedge^2A^*\) has the reciprocal coefficients on the dual symplectic pairs. Equivalently it is the signed matrix inverse with the sign chosen by the contraction convention. For every \(0\le i\le k\),
\[
 \iota_{(\theta^\#)^{[i]}}\nu=\theta^{[k-i]}/c .
\tag{2}
\]
To see this, choose a pair basis with \(\theta=\sum_{j=1}^k c_j e_j\wedge f_j\), and use the reciprocal \(c_j^{-1}\) on each dual pair. The coefficient left after contracting a subset of pairs is the product of the remaining \(c_j\)'s divided by the product of all \(c_j\)'s, times the volume normalization. Permuting entire pairs gives positive sign. This proves (2) in all characteristics.

Let \(E=\bigwedge^2A^*\), \(F=\bigwedge^2B\), and \(C=\{z\in E\otimes F\colon\operatorname{rank}z\le1\}\). For \(0\le i\le k\) the expression
\[
 L_i(\tau,\eta)=(\iota_{\tau^{[i]}}\nu)\wedge\eta^{[i]},
 \qquad \tau\in E,\ \eta\in F,
\]
is polynomial of bidegree \((i,i)\). It is therefore a polynomial \(H_i(z)\) on the rank-one cone, where \(z=\tau\otimes\eta\). In coordinates, every monomial of bidegree \((i,i)\) is a product of \(i\) coordinate entries \(\tau_e\eta_f\). These products generate the coordinate ring of \(C\). The relations are the \(2\times2\) minors: they swap two \(F\)-indices, so monomials with the same two index multisets reduce to one representative, while distinct pairs of multisets have independent images in \(K[\tau,\eta]\). This also gives geometric reducedness of \(C\). In particular \(H_0=\nu\) and \(H_1\) is the restriction of the linear isomorphism
\[
 E\otimes F \longrightarrow (\bigwedge^{d-2}A)\otimes(\bigwedge^2B)
\]
given by contraction with \(\nu\) in the first factor.

## The chart and its inverse

For \(P\in\operatorname{Hom}(A,B)\), let \(T_P:U\to U\) be the shear sending \(a+b\) to \(a+b+P(a)\). Use the same letter for its action on exterior powers. Define
\[
 (P,z)\longmapsto\left[T_P\left(\sum_{i=0}^{k}H_i(z)\right)\right].
\tag{3}
\]
The component in \(\bigwedge^d A\) is \(\nu\), so this is a polynomial map to the affine projective chart. If \(z=\theta^\#\otimes\eta\) with \(\theta\) nondegenerate, the divided-power addition formula and (2) give
\[
 \sum_{i=0}^k H_i(z)=
 \frac{(\theta+\eta)^{[k]}}{c}.
\tag{4}
\]
Such points are dense in the rank-one cone, since they are the images of the dense set of nondegenerate reciprocal forms paired with arbitrary \(\eta\). Thus (3) maps to \(X_A\).

Conversely, suppose that \([\alpha]=[\omega^{[k]}]\) is in the chart. Its \(A\)-block \(\theta=\operatorname{pr}_{\wedge^2 A}\omega\) is nondegenerate, since \(\theta^{[k]}\) equals the nonzero \(\bigwedge^d A\) component of \(\omega^{[k]}\). There is a unique decomposition
\[
 \omega=T_P(\theta)+\eta,\qquad \eta\in\bigwedge^2 B.
\]
Indeed, the mixed block of \(T_P(\theta)\) determines \(P\) uniquely by contraction with the nondegenerate \(\theta\). The \(B\)-block then determines \(\eta\). Formula (4) now shows that (3) gives \([\alpha]\), with \(z=\theta^\#\otimes\eta\). Scaling \(\omega\) scales \(\theta\) and \(\eta\) equally, so this \(z\) is independent of that choice.

There is a regular inverse on the entire reduced chart, including its boundary. Normalize \(\alpha\) so its \(\bigwedge^d A\) component is \(\nu\). The component of bidegree \((d-1,1)\) determines \(P\) from the linear isomorphism
\[
 P\longmapsto (T_P\nu)_{d-1,1}
 \quad\text{from}\quad
 \operatorname{Hom}(A,B)\ \text{to}\ (\bigwedge^{d-1} A)\otimes B.
\]
Indeed, the coefficient with one basis vector of \(A\) omitted records its image under \(P\), with the exterior sign. The terms \(H_i\) for \(i\ge1\) contain at least two factors in \(B\) even after applying the shear, so they do not affect this recovery. Apply \(T_{-P}\) to the normalized \(\alpha\). Its bidegree \((d-2,2)\) is now \(H_1(z)\), which recovers \(z\) by the linear isomorphism above. These recovery maps are polynomial in the normalized affine coordinates. The \(2\times2\) minors of the recovered \(z\) vanish for the dense set of divided powers in the chart, so they vanish everywhere. The recovered pair maps back to \(\alpha\) by the same density argument in the reduced chart. Conversely (3) visibly recovers its own \(P,z\) under this procedure. This proves (1).

If \(z=0\), formula (3) is the volume of the graph of \(P\), hence decomposable. Conversely, a decomposable form with a nonzero \(\bigwedge^d A\) component is the volume of a unique graph over \(A\). It therefore has \(z=0\).

## Geometry of the charts

Choosing the \(d\)-planes spanned by each \(d\)-subset of a basis covers \(X\) by the charts just constructed. To see that the cone \(C\) is geometrically normal, write its coordinate ring as the bidegree-balanced ring
\[
 R=\bigoplus_{i\ge0}K[\tau,\eta]_{i,i}
 \quad\subseteq\quad S=K[\tau,\eta].
\]
If an element of \(\operatorname{Frac}(R)\) is integral over \(R\), it is integral over \(S\) and therefore belongs to \(S\). Being a quotient of elements of \(R\), it is fixed by the scaling action of the multiplicative group that assigns degree \(1\) to \(\tau\) and degree \(-1\) to \(\eta\). Its polynomial in \(S\) has only degree-zero terms, so it belongs to \(R\). The same proof works over all extensions of \(K\). Normality is preserved by adjoining the affine chart variables \(P\).

Put \(s=\binom d2\) and \(t=\binom{n-d}{2}\). If \(t>0\), \(C\) has dimension \(s+t-1\). On any open set with one nonzero entry, the corresponding row and column recover all entries by the \(2\times2\) minor equations. This identifies that open set with \(\mathbb G_m\times\mathbb A^{s+t-2}\), so all nonzero points are smooth. At the origin all defining minors are quadratic, so the tangent dimension is \(st\). If \(n\ge d+3\), then \(s,t>1\), and the tangent excess is \((s-1)(t-1)>0\). Thus the singular points in these charts are exactly the decomposable points. Their local dimension, and that of \(X\), is \(d(n-d)+s+t-1=\binom n2-1\).

For \(n=d\) or \(n=d+1\), every \(d\)-vector is decomposable and is a divided power. For \(n=d+2\), \(t=1\) and the chart gives dimension \(\binom n2-1\), equal to the ambient projective dimension. Hence \(X\) is the whole projective space.

## Related work and verification

This is an informal proof. Bruns and Conca prove an analogous singular-locus theorem for the image of exterior powers of general linear maps, where the image coordinates are ordinary minors. Complete skew forms resolve systems of Pfaffian maps. The variety here is the image closure for a single size of principal Pfaffians, with its identification as a minimum border partition-rank locus. Priority for the exact chart statement remains provisional. [Bruns and Conca, exterior powers of linear maps](https://arxiv.org/abs/0705.3399) · [Massarenti, complete skew forms](https://arxiv.org/abs/1803.09011).
