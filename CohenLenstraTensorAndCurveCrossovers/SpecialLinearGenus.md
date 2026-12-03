# The special-linear genus of quadratic matrix multiplication

Let \(K\) be an imaginary quadratic field, \(R=\mathcal O_K\), and \(C=\operatorname{Cl}(R)\), written additively. Fix an embedding \(K\hookrightarrow\mathbb C\) and an odd integer \(n\ge 1\). Consider multiplication \(M_n(R)\times M_n(R)\to M_n(R)\) as a bilinear map of free \(\mathbb Z\)-modules of rank \(2n^2\). Use positively oriented bases for the complex orientation on \(M_n(K)\otimes_{\mathbb Q}\mathbb R\) in all three modes. A special-linear equivalence has determinant one in each of the three specified modes.

**Theorem.** The integral special-linear classes equivalent to this tensor over \(\mathbb R\) and every \(\mathbb Z_p\) are parametrized by
\[
C/nC \times 2C \times 2C .
\]
Here \(2C\) is the image of multiplication by two. The classes represented by multiplication on \(\operatorname{End}_R(P)\), for rank-\(n\) projectives \(P\) and positively oriented bases, are precisely the diagonal subset \(C/nC\times\{0\}\times\{0\}\). The cardinalities are \(|C[n]|\,|2C|^2\) and \(|C[n]|\), respectively.

## Rational model and local lattices

For a rational or local quadratic étale algebra \(L/F\), put \(B=M_n(L)\). An \(F\)-linear autotopism consists of bijections \(f_1,f_2,f_3\) with \(f_3(XY)=f_1(X)f_2(Y)\). Put \(a=f_1(1)\), \(b=f_2(1)\). The identities \(f_3(X)=f_1(X)b=a f_2(X)\) show that \(a,b\) are units. Direct substitution shows that \(\phi(X)=a^{-1}f_3(X)b^{-1}\) is a unital \(F\)-algebra automorphism. Its action on the center is an automorphism \(\sigma\) of \(L/F\). After removing that action, Skolem–Noether on each field factor of \(L\) gives conjugation by an invertible matrix. Consequently every autotopism has the form
\[
 f_{ij}(X)=g_i\,\sigma(X)\,g_j^{-1}\qquad
 ((i,j)=(0,1),(1,2),(0,2)),
\]
where \(g_0,g_1,g_2\in\operatorname{GL}_n(L)\). Conversely every such triple preserves the ordered multiplication equation.

Every tensor in the stated genus has this multiplication model over \(\mathbb Q\). The existence of invertible left and right slices at a completion implies that their respective determinant polynomials are nonzero over \(\mathbb Q\). For the given map \(T:V\times W\to U\), choose rational \(v_0,w_0\) providing invertible slices. Use \(v\mapsto T(v,w_0)\) and \(w\mapsto T(v_0,w)\) to transport \(T\) to a unital product on \(U\) with unit \(T(v_0,w_0)\). At each completion this product is isotopic to \(M_n(K\otimes\mathbb Q_v)\). The same calculation of \(a^{-1}f_3(-)b^{-1}\), using the unit in the source, turns an isotopy from a unital product to an associative unital algebra into an algebra isomorphism. Thus the product is associative over \(\mathbb Q\) and every local algebra is split over its center.

Formation of the center commutes with extension of scalars because the center is the kernel of linear commutator equations. The rational center is a quadratic field, since its real extension is \(\mathbb C\). Its square class agrees with that of \(K\) at every completion. A positive rational number with even valuation at all primes is a square, so these fields are isomorphic over \(\mathbb Q\). The product algebra is central simple over \(K\), as is seen after extending one embedding of \(K\) to \(\mathbb C\), where the algebra becomes \(M_n(\mathbb C)\). Every completion of \(K\) splits it. Brauer–Hasse–Noether gives the rational model \(M_n(K)\). [Brauer–Hasse–Noether and Skolem–Noether](https://www.jmilne.org/math/CourseNotes/CFTc.pdf)

Transport the three integral mode lattices into this rational model. At \(p\) let \(R_p=R\otimes\mathbb Z_p\), \(K_p=K\otimes\mathbb Q_p\). The local autotopism formula shows that the three local lattices are
\[
\operatorname{Hom}_{R_p}(P_{j,p},P_{i,p})\subset M_n(K_p)
\]
for some \(R_p\)-lattices \(P_{i,p}\subset K_p^n\). Any local center automorphism preserves \(R_p\), so it can be absorbed in the choices of the \(P_{i,p}\). Since the transported integral lattices are commensurable with the standard ones, we may take \(P_{i,p}=R_p^n\) for all but finitely many primes. Intersecting the local lattices with \(K^n\) gives projectives \(P_i\subset K^n\) with the prescribed localizations. To see the patching, bound the local lattices above and below by fixed rational multiples of the free lattice. The Chinese remainder theorem patches the prescribed submodules of the finite quotient between those multiples. Equality of lattices is detected at all primes. Thus the original tensor is represented by
\[
T(P_0,P_1,P_2):
\operatorname{Hom}_R(P_1,P_0)\times\operatorname{Hom}_R(P_2,P_1)
 \longrightarrow\operatorname{Hom}_R(P_2,P_0).
\]

There is a local uniqueness statement for this description. If two local triples have the same three Hom lattices, carry the second triple to standard free lattices by independent ambient changes at the three objects. At a DVR factor of \(R_p\), put the first triple into Smith form with exponents \(a_{i,1},\dots,a_{i,n}\) for object \(i\). The entry ideals for the Hom lattice from \(j\) to \(i\) then have exponents \(a_{i,k}-a_{j,\ell}\). The omitted unimodular changes at the ends preserve the full matrix lattices. Equality to those full lattices forces every exponent over all three objects to be a common integer. Independently at each DVR factor, the two triples are therefore simultaneously homothetic.

## Determinants and orientations

Put \(c_i=N(\det P_i)>0\), where \(\det P_i\) is the fractional ideal in the standard determinant line of \(K^n\). In positively oriented bases the \((i,j)\) mode lattice has determinant relative to the standard matrix lattice
\[
d_{ij}=(c_i/c_j)^n .
\]
Indeed, the determinant ideal of the Hom module is \((\det P_i)^n(\det P_j)^{-n}\) by the tensor-product formula for determinant lines. Its positive underlying lattice determinant relative to the free reference is the ideal norm. This can be checked prime by prime from Smith form by multiplying exponents by the residue degree.

The ambient \(F\)-determinant of \(X\mapsto g_iXg_j^{-1}\) is
\[
N_{L/F}(\det(g_i)/\det(g_j))^n .
\]
Left and right multiplication contribute their respective \(n\)-th powers over \(L\), and restriction of scalars takes their norm. For \(T(P)\to T(Q)\), pass to lattice bases by multiplying by \(d_{ij}(P)/d_{ij}(Q)\). Thus the center-linear maps in these bases have mode determinants satisfying \(D_{02}=D_{01}D_{12}\). The nonidentity \(\sigma\) acts with determinant \(-1\) on \(L/F\), and therefore multiplies each mode determinant by \((-1)^{n^2}=-1\). Its determinants satisfy \(D_{02}=-D_{01}D_{12}\). Over \(\mathbb Q\) and at all completions, an equivalence of determinant one in every mode between positive bases must use the identity \(\sigma\).

For a tensor initially presented in arbitrary integral bases, a real special-linear equivalence to the standard tensor forces all three bases in the transported rational model to be positive or all three to be negative. In fact the complex-linear real maps preserve orientation in all three modes, and the nonidentity center automorphism reverses all three. If all three transported bases are negative, apply rational field conjugation to the model and all lattices. The resulting bases are positive and the integral coordinate tensor is unchanged. We can therefore use positive bases throughout the classification.

## Integral classes and local conditions

An integral special-linear equivalence between positive-basis composition tensors \(T(P)\) and \(T(Q)\) is center-linear. Local uniqueness applied to the triples \(g_iP_i\) and \(Q_i\) gives a simultaneous homothety at each DVR factor. The local valuations of the homothety are finitely supported and patch to a fractional ideal \(J\) with \(g_iP_i=JQ_i\) for each \(i\). Thus the three Steinitz classes of \(P\) and \(Q\) differ by a common element of \(nC\). Conversely, given such a difference, choose \(J\) and isomorphisms \(P_i\simeq JQ_i\) by Steinitz classification. Extend these maps over \(K\). They transport the Hom lattices of \(P\) to those of \(JQ\), which are the same as those of \(Q\) since \(J\) is invertible and common to all objects. The mode determinants are positive by complex linearity. Each mode map is an integral lattice isomorphism, so each determinant is \(+1\).

To determine when \(T(P)\) is in the special-linear genus of the standard tensor, write \(A_i=\det P_i\). Local uniqueness allows common rescaling of all \(g_i\) so that \(g_iP_{i,p}=R_p^n\). This leaves all mode maps unchanged. For \(x_i=\det(g_i)\) we have \(x_i A_iR_p=R_p\) and \(v_p(N(x_i))=-v_p(c_i)\). The mode conditions for a center-linear special-linear equivalence are
\[
\left(N(x_i/x_j)c_i/c_j\right)^n=1.
\]
Every \(n\)-th root of unity \(\eta\in\mathbb Q_p^\times\) is a square since \(n\) is odd and \((\eta^{(n+1)/2})^2=\eta\). A square in the base field is a norm from the quadratic étale algebra. The displayed equation therefore implies that \(c_i/c_j\) is a local norm at every \(p\). It is positive, hence a norm at the real place. The Hasse norm theorem gives \(c_i/c_j=N(\alpha_{ij})\) for some \(\alpha_{ij}\in K^\times\). [Hasse norm theorem](https://www.jmilne.org/math/CourseNotes/CFTc.pdf#page=243)

A fractional ideal \(I\) of this imaginary quadratic field has positive ideal norm equal to a field norm if and only if \([I]\in 2C\). If \(N(I)=N(\alpha)\), then \(I/(\alpha)\) has ideal norm one. Its exponents vanish over nonsplit primes, and over a split prime the two exponents are opposite. Thus \(I/(\alpha)=J/\overline J\) for a fractional ideal \(J\), whose class is \(2[J]\). Conversely, if \(I=(\alpha)J^2\) then \(N(I)=N(\alpha)N(J)^2=N(\alpha N(J))\). Applying this to \(A_i A_j^{-1}\) gives the necessary condition \([A_i]-[A_j]\in 2C\).

Suppose these differences lie in \(2C\). Choose local \(g_i\) carrying \(P_{i,p}\) to \(R_p^n\). Each \(N(x_i/x_0)c_i/c_0\) is both a local norm and a \(\mathbb Z_p\)-unit. For a local field, norm valuations are the residue degree times the valuation, so a local norm that is a unit is the norm of an \(R_p\)-unit. The assertion also holds at split primes since the product of two local units takes every value in \(\mathbb Z_p^\times\). For \(i=1,2\), multiply \(g_i\) by an integral diagonal matrix whose first entry has inverse norm to \(N(x_i/x_0)c_i/c_0\) and whose other entries are one. Now the two ratios relative to \(i=0\) are one and all three mode determinants are one. At the real place take complex-linear \(g_i\) with determinant norms \(c_0/c_i\). In fact one can choose a rational special-linear equivalence by taking diagonal \(g_i\) with determinants \(b_i\in K^\times\) satisfying \(N(b_i)=c_0/c_i\), which exist by the same ideal norm criterion.

The resulting bijection sends a representative to
\[
\bigl([A_0]\bmod nC,\ [A_1]-[A_0],\ [A_2]-[A_0]\bigr).
\]
Every parameter triple is realized by projectives \(R^{n-1}\oplus A_i\). Setting \(P_0=P_1=P_2\) realizes the entire diagonal subset.

## One endomorphism ring and torsion statistics

For a single projective \(P\) of rank \(n\), conjugation by a matrix carrying \(P_p\) to \(R_p^n\) gives the diagonal tensor's local transporter. It has determinant one in each mode because conjugation has ambient determinant one and each endomorphism lattice has standard covolume. The same calculation works over \(\mathbb R\) and \(\mathbb Q\).

For \(\operatorname{End}_R(P)\) and \(\operatorname{End}_R(Q)\), an integral special-linear equivalence exists exactly when \([\det P]-[\det Q]\in nC\). Under ordinary integral equivalence one may also first apply field conjugation. The same proof gives the exact ordinary criterion
\[
[\det P]\equiv [\det Q]\quad\text{or}\quad
[\det P]\equiv -[\det Q]\pmod{nC}.
\]
The plus sign has a transporter by conjugation by a single rational matrix carrying \(P\) to \(JQ\), which induces an integral map on the endomorphism rings. For the minus sign first apply entrywise field conjugation to \(P\), then use such a matrix transporter. The only inversion-fixed element of \(C/nC\) is zero since \(n\) is odd. Thus the ordinary diagonal genus has \((|C[n]|+1)/2\) classes.

For \(n=5\), Pagano’s reported mean theorem gives asymptotic means \(2\) for the diagonal integral special-linear genus and \(3/2\) for its ordinary analogue, over imaginary quadratic fields ordered by absolute discriminant. For \(n=3\), the reported second-moment bound gives a bounded mean number of ordered pairs in the diagonal special-linear genus. Davenport–Heilbronn’s first moment and that second-moment bound give positive lower density of imaginary quadratic fields with at least three special-linear classes in the diagonal genus. Write \(Y=|C[3]|-1\). Then \(\mathbb E_XY\to1\), \(\sup_X\mathbb E_XY^2<\infty\), and Cauchy–Schwarz gives \(\Pr_X(Y>0)\ge(\mathbb E_XY)^2/\mathbb E_XY^2\). [Pagano manuscripts](https://github.com/google-deepmind/superhuman/tree/main/cohen_lenstra) · [Davenport–Heilbronn mean via Bhargava–Varma](https://arxiv.org/abs/1401.5875)

This is a written tensor classification using classical class-group results. The arithmetic averages use the cited manuscripts. The earlier portfolio result concerns completion genera of semisimple matrix pairs. [Earlier matrix-genus result](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/MatrixCongruenceAndPrimeGenera/GENUS.md)

## Three free modes over the ring of integers

Let \(K\) be imaginary quadratic, \(R=\mathcal O_K\), \(C=\operatorname{Cl}(R)\), and \(n\ge1\) odd. In the integral special-linear genus of the \(n\times n\) matrix multiplication tensor over \(R\), retain tensors whose three mode modules are free over their integral centroid \(R\). The exact parameter group for these classes is
\[
(C/nC)\times C[n]\times C[n].
\]
The genus has \(|C[n]|^3\) such classes, each representable on three free \(R\)-modules. The ordinary integral tensor genus on the same three free modules has \((|C[n]|^3+1)/2\) classes.

Indeed, write \(a_i=[\det P_i]\) for the three projectives in the composition model. The Steinitz class of \(\operatorname{Hom}_R(P_j,P_i)\) is \(n(a_i-a_j)\), so all three Hom modules are free exactly when both differences \(a_1-a_0,a_2-a_0\) belong to \(C[n]\). They are then in \(2C\), since for any \(x\in C[n]\) one has \(2(\tfrac{n+1}{2}x)=x\). Therefore the local special-linear criterion is automatic. Restricting the special-linear parameters \(C/nC\times 2C\times 2C\) gives the stated formula. Ordinary integral equivalence further identifies each parameter with its simultaneous negative. This involution fixes exactly zero because the group is killed by the odd integer \(n\).

For \(K=\mathbb Q(\sqrt{-23})\) and \(n=3\), the three reduced forms \((1,1,6),(2,-1,3),(2,1,3)\) give \(27\) classes in the special-linear genus and \(14\) under ordinary equivalence. For \(K=\mathbb Q(\sqrt{-47})\) and \(n=5\), the five reduced forms \((1,1,12),(2,-1,6),(2,1,6),(3,-1,4),(3,1,4)\) give \(125\) and \(63\). Within each of these two genera all the special-linear classes become equivalent over \(\mathbb Q\), over \(\mathbb R\) and over every \(\mathbb Z_p\).

For \(n=5\), letting \(B_5(K)\) denote the number of these special-linear classes, the reported mean five-torsion theorem gives mean \(B_5^{1/3}\to2\). For \(n=3\), the reported second-moment theorem bounds the mean of \(B_3^{2/3}\). Davenport–Heilbronn's first moment implies that a positive lower proportion of imaginary quadratic fields have \(B_3\ge27\). This also holds after prescribing any finitely many local quadratic algebras, by Bhargava–Varma’s first moment in the prescribed family and the global second-moment bound. To see that such a family contains \(\gg X\) discriminants up to \(X\), prescribe a residue class of negative squarefree radicands realizing the chosen local square classes. At odd primes prescribe the valuation in \(\{0,1\}\) and the unit square class, and at \(2\) prescribe the valuation in \(\{0,1\}\) and the odd part modulo \(8\). The Chinese remainder theorem gives a progression with no forced square divisor. The squarefree count has a positive linear main term by Möbius inversion, and the discriminant has absolute value at most four times the absolute value of the radicand. Hence the conditional second moment stays bounded. With \(Y=|C[3]|-1\), Cauchy–Schwarz gives \(\Pr(Y>0)\ge(\mathbb E Y)^2/\mathbb E(Y^2)\), and the numerator tends to one in each such imaginary family. [Pagano manuscripts](https://github.com/google-deepmind/superhuman/tree/main/cohen_lenstra) · [Bhargava–Varma, Corollary 4](https://arxiv.org/abs/1401.5875)
