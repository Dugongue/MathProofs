# Hasse obstruction for regular special-linear tensor isomorphism

**Theorem 1.** There are explicit rational \(4\times4\times2\) tensors isomorphic under \(\mathrm{SL}_4\times\mathrm{SL}_4\times\mathrm{SL}_2\) over every completion of \(\mathbb Q\), but with no such isomorphism over \(\mathbb Q\). Both are regular matrix pencils, and an ordinary rational transporter exists.

**Theorem 2.** Let \(k\) be a characteristic-zero field, let \(K_1,\ldots,K_t\) be finite separable field extensions of \(k\), and put \(d=\sum_i[K_i:k]\ge3\). Let \(e_1,\ldots,e_t\) be positive integers and \(b\in k^\times\). One can give regular square binary pencils of side \(3\sum_i e_i[K_i:k]\) over \(k\) with an ordinary \(k\)-transporter, for which special-linear transport over every field extension \(F/k\) is equivalent to
\[
 b\in\prod_{i=1}^t N_{(K_i\otimes_k F)/F}\big((K_i\otimes_k F)^\times\big)^{e_i}.
\]
The determinant constraints are ordinary determinant one in all three modes. The field norms here are the multiplication determinants for finite étale algebras. In particular all unweighted multinorm fibers occur, uniformly for the point functor over extension fields.

Throughout, a transporter is written
\[
 P A(Rv)=B(v)Q .
\]
Changing between this and the usual tensor convention transposes or inverts some of the acting matrices, which preserves all three determinant-one conditions.

## 1. The \(4\times4\times2\) pair

Let \(K=\mathbb Q(u,v)\), where \(u^2=13\) and \(v^2=17\). Put \(\alpha=u+v\). This element generates \(K\) since \(u-v=(13-17)/\alpha\), and the four distinct conjugates are \(\pm u\pm v\). In the basis \(1,u,v,uv\) its multiplication matrix is
\[
 M_\alpha=\begin{pmatrix}
 0&13&17&0\\1&0&0&17\\1&0&0&13\\0&1&1&0
 \end{pmatrix}.
\]
Take \(D=\operatorname{diag}(1/25,1,1,1)\), \(A(x,y)=xI+yM_\alpha\) and \(B(x,y)=D A(x,y)D^{-1}\). The ordinary transporter with \(P=Q=D\), \(R=I\), is rational.

A rational change of slice variables substitutes \(A(R(x,y))=xM_h+yM_g\) with \(h,g\in K\). The first transporter equation gives \(P M_h=Q\), so \(h\ne0\). Eliminating \(P\) now gives
\[
 (D^{-1}Q)M_{g/h}=M_\alpha(D^{-1}Q).
\]
The characteristic and minimal polynomials of \(M_\alpha\) are both the irreducible degree-four polynomial of \(\alpha\). Thus \(g/h\) has the same polynomial and is a conjugate of \(\alpha\) in \(K\). Choose \(\sigma\in\mathrm{Gal}(K/\mathbb Q)\) with \(\sigma(g/h)=\alpha\). The linear map \(\sigma^{-1}(D^{-1}Q)\) commutes with multiplication by \(g/h\), hence by all elements of \(K\). A linear map commuting with every multiplication map on a field is itself multiplication by its value at 1. Therefore \(D^{-1}Q=\sigma M_z\) for some \(z\in K^\times\).

Every automorphism of \(K/\mathbb Q\) has determinant +1. The nonidentity maps change the sign of \(u\), \(v\), or both. In the displayed basis they change exactly two signs. Consequently \(\det Q=1\) forces \(N_{K/\mathbb Q}(z)=25\). The classical Tate example says that \(25\) is a norm from \(K\otimes\mathbb Q_w\) for every place \(w\) but is not a norm from \(K\). Over each \(\mathbb Q_w\), choose \(z_w\) of norm \(25\) and take \(P=Q=D M_{z_w}\), \(R=I\). This is a local transporter with all three determinants one. The rational determinant obstruction proves the first theorem. [Frei, Loughran and Newton, Example 1.11 and the citation to Cassels–Fröhlich, p. 360, Exercise 5.3](https://www.math.univ-paris13.fr/~wittenberg/prescribednorms.pdf#page=5)

## 2. Make the slice transformation projectively rigid

Write \(E=\prod_i K_i\). Choose a generator \(\alpha\) of the finite étale \(k\)-algebra \(E\). Such a generator exists over an infinite field. Each field factor has a primitive element, and translating the generators of successive factors by scalars in \(k\) makes their finite sets of geometric values pairwise disjoint. Let \(X\subset\bar k\) be the \(d\)-point set of geometric values of \(\alpha\).

There exists \(c\in k\) with \(X\cap(X+c)=\varnothing\) such that the only projectivity stabilizing both sets is the identity. The projectivities stabilizing \(X\) form a finite group since \(d\ge3\) and a projectivity is determined by three distinct points. Fix \(a\in X\). For any nonidentity member \(f\) of this group and any \(a'\in X\), the rational equation \(f(a+c)=a'+c\) has finitely many solutions in \(c\). If it held identically, \(f\) would be a translation, and a nonzero translation in characteristic zero cannot stabilize a nonempty finite set. Exclude these finitely many solutions for all \(f,a'\), as well as the differences of two members of \(X\). Any remaining \(c\) works. One can choose such a \(c\) by trying more than \(2d^{4}+d^{2}\) distinct field elements and comparing the projectivities obtained from ordered triples. The bound follows because the equation is at most quadratic and there are at most \(d(d-1)(d-2)\) possible images of a fixed triple under the group. This selection is only an existence argument over arbitrary \(k\). Over a number field all the algebraic comparisons are effective.

## 3. Realize the norm images

For \(a\in K_i\), define a regular elementary pencil over \(k\) by
\[
 L_{i,a}(x,y)=xI+y(M_a\otimes I_{e_i}+I\otimes N_{e_i}),
\]
where \(N_{e_i}\) is the Jordan nilpotent of length \(e_i\). Take one copy of \(L_{i,\alpha_i}\) and two copies of \(L_{i,\alpha_i+c}\) for every factor \(K_i\). Let \(A\) be their direct sum and \(B=D A D^{-1}\), where \(D\) has determinant \(b^{-1}\). Each pencil has an identity first slice. Over \(\bar k\), the marked degeneracy points in the coordinate \(-x/y\) comprise a copy of \(X\) with one positive elementary-divisor block per point and a copy of \(X+c\) with two per point. These counts are invariant under strict equivalence and transport along a projective slice map. Indeed at each point the Kronecker regular data are the local Smith orders, unchanged by invertible constant matrices or by a local coordinate change of order one. Consequently any transporter over any extension \(F/k\) has scalar \(R=\lambda I\), by the preceding geometric rigidity. A projectivity taking one ordered triple of these points to another is uniquely determined, with homogeneous matrix coordinates in their finite splitting field. Thus the rigidity argument continues to hold after every base change.

The first slice now implies \(Q=\lambda P\), and the second implies \(P=D C\) with \(C\) a unit in the centralizer of the second source slice. Over \(F\) the distinct field factors of \(E\otimes F\) and of the disjoint translate remain distinguished by their eigenvalues. At an irreducible point of degree \(f\) and length \(e_i\), the local module of multiplicity \(a=1\) or \(a=2\) is a free module of rank \(a\) over \(F[T]/(g^{e_i})\), with \(g\) the irreducible residue polynomial. Its centralizer is the corresponding matrix algebra. A unit with residue \(U\in\mathrm{GL}_a(F[T]/g)\) has ordinary determinant
\[
 N_{(F[T]/g)/F}(\det U)^{e_i}
\]
on that vertex block, since its filtration by powers of \(g\) has \(e_i\) layers with the same residue action. Conversely all residue units lift. This follows by lifting any invertible residue matrix entrywise; its determinant stays a unit in the local ring. The description of the cyclic local blocks follows either from Jordan form after separable splitting or from local invariant factors over \(F\). The two translates have the same underlying étale algebra factors. Their norm images agree for each \(i\), and multiplying an image subgroup by itself gives the same subgroup. Thus the image of \(\det C\) is exactly the right side of the claimed criterion.

Every determinant-one transporter forces \(\det C=b\) from the \(P\) constraint. Conversely if a centralizer unit \(C\) has determinant \(b\), take \(\lambda=1\) and \(P=Q=DC\). This works over \(F\) itself. It proves the second theorem and establishes the pointwise criterion over every extension, including completions. Projective rigidity is used to remove alternative slice branches. The degree-four example instead uses the actual determinant character of the Galois automorphisms to handle every rational branch directly.

The prior rational pencil algorithm expresses fixed and moving slice sectors in terms of weighted norm images and gives exact quadratic norm hardness. The result here gives a field-uniform norm realization by geometrically rigid pencils, and the explicit biquadratic local-to-global failure already in format \(4\times4\times2\). The number-theoretic counterexample is classical. [Earlier rational pencil analysis](https://github.com/Dugongue/MathProofs/blob/main/FourIsomorphismResearchBets/PENCILS.md) · [Mackey–Mackey–Mehl–Mehrmann on local pencil data under projectivities](https://doi.org/10.1016/j.laa.2015.09.013)

