# Full determinant-constrained counting over finite local algebras

**Theorem.** Let \(k\) be an explicitly presented finite field and \(R\) an explicitly presented finite-dimensional commutative local \(k\)-algebra with residue field \(k\), with its residue map given. Input spaces have explicit free \(R\)-bases.

1. For any two finite labelled linear diagrams over \(R\), exact strict isomorphism counting with arbitrary prescribed determinants in \(R^\times\) at all vertices is deterministic polynomial bit time.
2. When \(k\) has odd characteristic, exact simultaneous congruence counting for arbitrary tuples of square matrices over \(R\), with a prescribed determinant in \(R^\times\), is deterministic polynomial bit time. The tuples may be degenerate and nonsymmetric.

The dimensions of \(R\), the matrices, and the number of arrows or matrices may all grow. The algorithms also give ordinary counts by dropping the determinant conditions. They use no polynomial factoring or discrete logarithms. The ring hypothesis includes \(k[\pi]/(\pi^e)\) for variable \(e\), and also local algebras with a nonprincipal maximal ideal. These are counts and decision results.

The new ingredient beyond the field case is the principal-unit part of the determinant. For congruence the self-adjoint comparison element has a computable \(p\)-part. Its cancellation by powering gives the exact principal determinant offset, even though no individual isometry over a field is constructed. [Finite-field strict counts](StrictDiagramCounting.md) · [Finite-field congruence counts](CongruenceCounting.md) · [Grochow–Qiao and collaborators, linear and isometry problems over finite local principal ideal rings](https://arxiv.org/abs/2611.00735)

## 1. The field algorithms for the residue determinant

Write \(\mathfrak m\) for the maximal ideal of \(R\), \(q=|k|\), and \(p=\operatorname{char}k\). View all free vertex spaces as \(k\)-spaces. Add to the strict module-isomorphism instance the actions of multiplication by every element of an explicit \(k\)-basis of \(R\) on both representations. A \(k\)-linear strict isomorphism for the augmented instance is exactly an \(R\)-linear strict isomorphism for the original diagram. Compute it by the constructive ordinary module-isomorphism algorithm. This applies to the doubled diagram for congruence as well.

The endomorphism algebra \(E\) is now the algebra of \(R\)-linear strict maps over \(R\), computed as a finite \(k\)-algebra by linear equations. For congruence it has the same transpose-and-exchange anti-involution as in the field proof. It acts faithfully on the direct sum of the free vertex spaces, considered over \(k\), so its Jacobson radical \(J\), semisimple quotient \(S\) and center data are computed as before. On the quotient \(V_v/\mathfrak m V_v\), compute the multiplicities of \(S\) by taking the associated graded of the \(J\)-adic filtration there. Formula (1) of the strict field proof then describes the residue determinant. In the congruence proof equation \(u^*h u=1\), its reduction modulo \(J\), its unitary kernel, and all semisimple-group order and determinant-coset calculations remain valid. For determinants use the new multiplicities on the residue space. Thus the earlier proofs give the residue determinant conditions and the sizes of the ordinary transporter torsors over \(R\). This is a computation in \(E\) over \(k\), including its entire radical, and does not assume that isometries of the naively reduced input tuples lift to \(R\).

## 2. The principal determinant of semisimple units

The decomposition \(R^\times=k^\times\times(1+\mathfrak m)\) is given by the coefficient field and the residue map. Write \(\operatorname{pr}(u)=u/\bar u\) for the principal-unit component. For a tuple of vertex determinants let \(\chi\) denote the homomorphism taking their principal-unit components. For congruence use just the domain determinant.

A semisimple \(k\)-algebra \(C\) acting \(R\)-linearly on a free \(R\)-module has \(\chi(C^\times)=1\). To prove this, use its abstract decomposition into full matrix algebras \(M_r(K)\) with finite centers. An elementary transvection in such a factor acts with determinant 1 over \(R\): take its two orthogonal diagonal idempotents, extend to the direct sum with the complementary idempotent, and observe that the map is the identity except for one off-diagonal block. Each idempotent image is free because a finite projective module over a local ring is free. Thus this is a block triangular determinant calculation over \(R\). Since elementary transvections generate \(\mathrm{SL}_r(K)\), the principal determinant map factors through a product of \(K^\times\), of order prime to \(p\). Its target is a finite \(p\)-group, so the map is trivial. The statement also holds for \(r=1\), and uses no exception for small fields.

For general \(E\), the Wedderburn–Malcev theorem provides a semisimple subalgebra lifting \(S\). Every unit is a product of a lift in that subalgebra and a unit in \(1+J\), since reduction on units is surjective with kernel \(1+J\). Therefore the principal determinant image of the strict stabilizer is precisely \(\chi(1+J)\). The proof uses the existence of the complement only. The algorithm never finds it. The same argument applies to the principal determinant on any \(*\)-stable semisimple subalgebra.

## 3. Generate and compute the radical determinant images

For strict isomorphism, the group \(1+J\) is generated by the units \(1+x\) for lifts \(x\) of a prime-field basis of each \(J^a/J^{a+1}\), for \(a\ge1\). This follows by peeling off the additive leading coordinate in \((1+J^a)/(1+J^{a+1})\) and iterating. Compute the \(R\)-determinants of these generators, which already have residue determinant 1 because every element in \(J\) acts nilpotently after reduction on the free vertex space. They generate the strict principal determinant image.

For congruence let \(U_J=\{u\in 1+J:u^*u=1\}\). Use the filtration by \(U_J\cap(1+J^a)\). Its quotients are additive and correspond to
\[
 (J^a)^-/(J^{a+1})^-,
 \qquad (J^a)^-=\{x\in J^a:x^*=-x\},
\]
by Cayley. Specifically the Cayley unit of \(x\) has leading term \(1-2x\) modulo \(J^{a+1}\), and the inverse Cayley map takes \(U_J\cap(1+J^a)\) to \((J^a)^-\). Choose prime-field basis lifts of these skew quotients and take their Cayley units. Their determinants generate \(\chi(U_J)\). All these spaces are computed by matrix multiplication and linear algebra.

Given any list of principal-unit generators, one can compute the order of their subgroup and decide membership in polynomial time. Work in the ambient product of the groups \(1+\mathfrak m\) and filter it by the products of \(1+\mathfrak m^a\). Successive quotients are explicitly additive prime-field vector spaces. At a step, find independent images of some current generators using row reduction. A target failing that linear image test is rejected. Otherwise cancel its leading image by the corresponding product of the selected generators. To compute generators of the kernel at that step, replace each unselected generator by itself times the product cancelling its leading image, and include the \(p\)-th powers of the selected generators. These generate the kernel because the ambient group is abelian, and any expression with zero leading image has independent selected exponents divisible by \(p\) after the unselected terms have been reduced. The list never increases in length. Multiply the leading image sizes \(p^{\rm rank}\) and continue until \(\mathfrak m^a=0\). All operations use the supplied ring arithmetic and polynomial-bit exponents.

This proves membership and gives the order of the strict principal determinant image. For strict transporters, divide the requested determinant vector by the known determinant vector of an ordinary reference isomorphism. Check its residue part by the field algorithm and its principal part by this subgroup algorithm.

## 4. Compute the principal offset for congruence

Use \(g_0\) from the ordinary strict doubled-diagram comparison and set \(h=g_0^*g_0\), as in the field congruence proof. Let \(N\) be the total dimension over \(k\) of the two vertex spaces. The finite group \(\mathrm{GL}_N(k)\) contains the action of \(h\) faithfully. Let \(p^L\ge N\) be a power of \(p\), so the \(p\)-part of the order of any one element divides \(p^L\), by its unipotent Jordan-block sizes. The integer \(M=\prod_{i=1}^N(q^i-1)\) contains the prime-to-\(p\) part of the order of every such element. Choose \(b\) with \(b\equiv1\pmod{p^L}\) and \(b\equiv0\pmod M\). Then the self-adjoint commuting factors \(h_p=h^b\) and \(h_0=h\,h_p^{-1}\) have \(p\)-power order and prime-to-\(p\) order respectively. Using the oddness of \(p\) choose \(a\) with \(2a\equiv-1\pmod{p^L}\) and put \(c=h_p^a\). This gives
\[
  c^*hc=h_0 .
\tag{1}
\]
All these elements are computed by powering in \(E\), with polynomial bit lengths.

For the next step we need a semisimple \(*\)-stable complement containing \(k[h_0]\). Here \(k[h_0]\) is separable because \(h_0\) has prime-to-\(p\) order, so its minimal polynomial divides a separable binomial. It meets \(J\) trivially and is fixed pointwise by \(*\). The required relative complement exists, as follows. Lift a \(*\)-equivariant section of \(S\) successively from \(E/J^i\) to \(E/J^{i+1}\), starting with the identity on \(S\). Work in the preimage of the previous section so its kernel is square-zero. The ordinary Wedderburn–Malcev theorem supplies an algebra section. It can be chosen to fix the prescribed copy of \(k[h_0]\): the difference of two lifts of this separable subalgebra across a square-zero ideal is a derivation, which is inner by separability, so conjugation by \(1+x\) in the square-zero ideal aligns them. This is the standard relative conjugacy argument for separable lifts. For example innerness follows by applying the derivation to one tensor factor of a separability element whose multiplication is 1 and which commutes with the subalgebra. The involution-conjugate of the chosen section is another algebra section with the same reduction and the same prescribed copy. Their average is an algebra homomorphism because the difference takes values in a square-zero ideal. It is \(*\)-equivariant and fixes \(k[h_0]\). Iterating yields the desired complement \(S_0\). Only existence is needed. [Brooksbank–Wilson, \(*\)-stable semisimple complements](https://doi.org/10.1090/S0002-9947-2011-05388-2)

If the congruence test modulo \(J\) succeeds, (1) shows that the twist \(h_0\) also admits a residue solution. Because \(h_0\in S_0\) and \(S_0\) is \(*\)-isomorphic to the quotient, choose a solution \(y_0\in S_0^\times\) of \(y_0^*h_0y_0=1\). Every solution of \(u^*hu=1\) now has the form \(c y_0 s\), with \(s\in U(E,*)\). The principal determinant of \(y_0\) is 1 by Section 2. Also \(U(S_0,*)\) maps isomorphically onto \(U(S,*)\), so the principal determinant image of \(U(E,*)\) equals \(\chi(U_J)\), generated in Section 3. The requested congruence principal determinant is therefore feasible precisely when it belongs to
\[
 \operatorname{pr}(\det Q_0)\,\chi(c)\,\chi(U_J).
\tag{2}
\]
The offset and the subgroup are computed explicitly. Neither \(y_0\) nor \(S_0\) is computed.

## 5. Exact counts

For either action, the ordinary transporter set, when nonempty, is a torsor under its stabilizer. The image of the stabilizer determinant in a product of copies of \(R^\times\) is a direct product of its residue image and its principal image. Indeed this is a subgroup of a direct product of groups of coprime orders, so each projected component of an image element is itself in the image, by taking suitable powers. Consequently the separate residue and principal coset tests together are sufficient for the full determinant target. If either fails the count is zero. Otherwise divide the ordinary stabilizer order by the product of the orders of the two images. The numerator and residue-image order were computed in Section 1; Sections 3–4 give the principal image order and the coset test. This counts all prescribed-determinant transporters exactly. All field, ring, matrix and filtration dimensions, and the bit lengths of exponents and counts, are polynomial in the explicit input size.

The argument applies to full determinant units, even in the presence of degenerate forms. The principal offset in (2) can be nonidentity, so the full determinant test needs its principal-unit part. The proofs are written.

