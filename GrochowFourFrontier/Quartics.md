# Two criteria for ordinary quartic partition decompositions

Let \(K\) be a field and let \(F\) be a four-block multilinear form with a homogeneous decomposition
\[
 F=\sum_{i=1}^{r} q_i q_{r+i},
\]
where \(r\ge1\) and all \(q_i\) are quadrics on the full variable space \(X\). Write \(s=2r\) and \(D=\dim X\). Let \(E\subset X_{\overline K}\) consist of points where the \(s\) differentials \(dq_i\) are linearly dependent.

**Theorem.** If \(\operatorname{codim}E>s\), then \(F\) has homogeneous strength and partition rank both equal to \(r\), over \(K\) and over \(\overline K\). The degree-two ideal of the union of the codimension-\(s\) components of the critical locus of \(F\) is exactly the span of the \(q_i\), over \(\overline K\). The criterion holds in particular if \(\sum_i c_iq_i\) has polar rank at least \(4r\) for every nonzero coefficient vector \(c\) over \(\overline K\).

**Uniqueness.** If \(\operatorname{codim}E\ge s+2\), then every strength-\(r\) decomposition consists of quadratic products and has the same quadratic factor span. The stronger hypothesis holds if the minimum polar rank is at least \(4r+1\).

This applies in every characteristic. The quadratic factors may mix all four blocks. Their common zero locus recovers the entire span needed for the partition decomposition.

## Proof

Work first over \(k=\overline K\). Define \(q:X\to k^s\) by the list of quadrics, and let \(Z=q^{-1}(0)\) as a scheme. Every irreducible component of \(Z\) has codimension at most \(s\) by the height theorem, so none lies in \(E\). On \(X\setminus E\), the Jacobian criterion for the \(s\) equations makes \(Z\) smooth of codimension \(s\). All components therefore have codimension \(s\) and are generically reduced. The \(s\) equations of height \(s\) are a regular sequence in the polynomial ring. The resulting complete intersection is Cohen–Macaulay and has no embedded associated primes. Generic reducedness and absence of embedded primes imply that \(Z\) is reduced. In particular, the space of quadrics vanishing on \(Z\) is precisely
\[
 U=\operatorname{span}_k(q_1,\ldots,q_s).
\]

Let \(Q(a)=\sum_{i=1}^r a_i a_{r+i}\) on \(k^s\), so that \(F=Q\circ q\). Its polar form is nondegenerate in every characteristic. Outside \(E\), \(dq\) is surjective, so \(dF=0\) is equivalent to \(dQ_{q(x)}=0\), which is equivalent to \(q(x)=0\). All points of \(Z\) satisfy \(dF=0\). Thus \(Z\) is exactly the union of codimension-\(s\) components of the critical locus, and that locus has codimension \(s\). Indeed, its components outside \(E\) are closures of components of \(Z\setminus E\), and its components inside \(E\) have larger codimension.

The block torus acts on \(F\) by one character, so it preserves the critical locus and this distinguished union of components. It therefore preserves \(U\). Since \(dq\) has full rank at some point, \(q\) is dominant by the Jacobian criterion for smoothness. Consequently substitution of the \(q_i\) embeds the polynomial ring on \(s\) abstract coordinates into the polynomial ring on \(X\). In particular, the \(q_i\) are independent, and the quadratic expression giving \(F\) in any basis of \(U\) is unique.

Choose a block-homogeneous basis of \(U\), with \(U_\alpha\) the subspace of weight \(\alpha\). In that basis the abstract quadratic expression for \(F\) has weight \(\gamma=(1,1,1,1)\). This follows by applying the block torus and using the injectivity of substitution. Thus a variable of weight \(\alpha\) can occur in a term only with one of weight \(\gamma-\alpha\). Nondegeneracy of the abstract polar form rules out any \(\alpha\) having a coordinate at least two, since that would leave no allowed mate. For every complementary pair of weights, the bilinear pairing has full rank on both sides, and the paired dimensions coincide. Factoring the bilinear pairing in bases produces one partition product per dimension on either side. The sum of these dimensions is \(s/2=r\).

The degree projections to the block weights are defined over \(K\). They preserve \(U\) after extending to \(k\), so they preserve the original \(K\)-span of the \(q_i\). One can therefore choose the block-homogeneous basis over \(K\) and perform all the rank factorizations over \(K\). This gives the same upper bound on partition rank over the original field.

For the lower bound, the common zero locus of the \(2h\) factors from any strength-\(h\) decomposition is contained in the critical locus. It contains the origin and has a component of codimension at most \(2h\), so \(2h\ge s\). This proves both exact ranks.

## The polar-rank test

The derivative at \(x\) of a quadric \(f\) is the linear functional \(b_f(x,-)\) from its polar bilinear form. Let \(m\) be the minimum rank of the polar form of a nonzero geometric combination \(\sum_i c_iq_i\), where the coefficient vector is nonzero. The incidence in \(\mathbb P^{s-1}\times X\) of
\[
 b_{\sum_i c_i q_i}(x,-)=0
\]
has fibers over \([c]\) of dimension at most \(D-m\). Its image in \(X\) is \(E\). Hence \(\operatorname{codim}E\ge m-(s-1)\), giving the two stated thresholds. One can also bound the incidence separately on the strata of fixed polar rank, using their dimensions in coefficient space.

## Uniqueness under the stronger bound

When \(\operatorname{codim}E\ge s+2\), the singular locus of \(Z\) lies in a subset of codimension at least two in \(Z\). The complete intersection is normal by Serre's criterion. The reduced homogeneous cone \(Z\) is connected, since every component contains the origin. Its normality then implies irreducibility.

In any strength-\(r\) decomposition, the common zero set of all factors has components of codimension at most \(s\). Since it lies in the critical locus, each of those components is all of the irreducible \(Z\). Each factor therefore lies in \(I(Z)\), whose degree-one part is zero. Each factor of a quartic product must then be quadratic and lie in \(U\). Their span is all of \(U\), since otherwise the unique quadratic expression for \(F\) in \(U\) would factor through fewer than \(s\) independent linear combinations of the abstract coordinates. Its nondegenerate polar form forbids that.

## Three quadratic products with one designated block

The following criterion requires no polar-rank hypothesis. Let the blocks be \(x,y,z,w\). Let \(A_1(x,y), A_2(x,z), A_3(x,w)\) be bilinear maps into a three-dimensional vector space \(V\). Let \(B_1(z,w), B_2(y,w), B_3(y,z)\) be bilinear maps into \(V^*\).

**Theorem.** If
\[
 F=\left\langle A_1+A_2+A_3,\ B_1+B_2+B_3\right\rangle
\]
is block-multilinear, then its partition rank is at most three. Given the displayed maps, such a decomposition can be found deterministically using polynomially many field operations. The theorem holds over every field. In particular, if \(F\) has homogeneous strength three, the two ranks agree. The same upper bound holds when \(\dim V\le3\), by adjoining zero coordinates.

The hypothesis describes a three-product decomposition in which each first factor is linear in a designated block and linear in the sum of the remaining blocks. Each second factor can be an arbitrary sum of bilinear terms joining pairs of the remaining blocks. Both types of factors may mix block multidegrees.

### Annihilators and linear matrix spaces

The multidegrees of the terms \(\langle A_j,B_i\rangle\) for \(i\ne j\) differ from each other, and each repeats one block. Thus
\[
 \langle A_j,B_i\rangle=0\quad(i\ne j),\qquad
 F=\sum_{i=1}^3\langle A_i,B_i\rangle .
\tag{1}
\]
For each fixed \(i\), regard \(A_i\) as a linear matrix family from the \(x\)-space to \(V\), parametrized by its other block. Rank here means generic rank over the rational function field in the parameter coordinates. Equation (1) says that \(B_j\), if \(j\ne i\), takes values in the annihilator of that image over the function field. All resulting identities are polynomial and valid over the original field.

We use three elementary facts.

1. A linear matrix space of rank at most one has either a common image line or a common linear functional on the domain through which all maps factor. Indeed, the sum of two rank-one maps with independent image vectors and independent functionals has rank two. Pick one nonzero rank-one map. If some other map has a different image line, both must share the functional. A third map with a different functional would then have to share both image lines, which is impossible.
2. When the matrix family has rank two, its annihilator is a covector line depending rationally on the parameter. If this annihilator is constant, any bilinear map into it is a constant covector times a scalar bilinear form. If the annihilator varies and there is a nonzero bilinear map \(B(y,t)\) into it, there is a linear covector \(a(y)\) and a scalar linear form \(\ell(t)\) such that \(B(y,t)=a(y)\ell(t)\). To see this, take a nonzero coefficient \(a(y)\) of a \(t\)-coordinate. Its components are linear forms with no common nonconstant divisor, because its projective class varies. Every other coefficient is a rational multiple of \(a(y)\), and primitivity in the polynomial ring makes that multiplier constant. The same \(a(y)\) can be used for every bilinear map into the varying line.
3. Suppose \(a(y)\) is a linear vector of three linearly independent coordinates and \(M(x,y)\) is bilinear with \(a(y)\cdot M(x,y)=0\). Then \(M=v(x)\times a(y)\) for a linear \(v\), using the coordinate cross product with its usual alternating signs. Extend the coordinates of \(a\) to a basis of the linear forms in \(y\). Comparing quadratic coefficients shows that the extra coordinates have zero coefficient in \(M\), and that the coefficient matrix in the three \(a\)-coordinates is alternating, with diagonal zero. Every such matrix is given by a cross product. When \(a(y)=(a_1(y),a_2(y),0)\) with independent \(a_1,a_2\), the same comparison shows \(M=(-a_2u,a_1u,M_3)\) with \(u(x)\) linear and \(M_3\) bilinear.

### Assembly of the partition products

If some \(A_i\) has generic rank three, both other \(B\)'s vanish by (1). The remaining term has at most three products on one complementary pair of blocks. If each \(A_i\) has rank at most one, fact 1 shows that each term \(\langle A_i,B_i\rangle\) is either a partition product on its displayed pair cut or a slice in \(x\). This also gives at most three.

Otherwise, permute the three non-designated blocks so that \(A_1(x,y)\) has rank two. First suppose its annihilator is constant, generated by \(a\). The first term \(\langle A_1,B_1\rangle\) has at most two partition products. Both \(B_2\) and \(B_3\) take values in the line of \(a\). If \(B_2\) and \(B_3\) are both nonzero, (1) gives \(a(A_3)=a(A_2)=0\) by cancellation of the respective nonzero scalar bilinears, so both corresponding terms vanish. If only one of \(B_2,B_3\) is nonzero, its term adds at most one partition product. This settles the constant case.

Suppose now that the annihilator varies. If \(B_2=B_3=0\), only the first term survives. Otherwise interchange \(z,w\) if necessary to have \(B_3=a(y)\ell(z)\ne0\) by fact 2. If \(B_2\ne0\), then \(B_2\) also has the factor \(a(y)\), and the preceding cancellation makes both additional terms zero. Thus we can reduce to
\[
 F=A_1(x,y)\cdot B_1(z,w)+\ell(z)\,a(y)\cdot A_3(x,w).
\tag{2}
\]
The second term is one slice. If the values of \(a\) span a two-dimensional space, choose coordinates \(a=(a_1,a_2,0)\) and apply fact 3. The first term is then a slice with factor \(u(x)\) plus a partition product from the third coordinate of \(A_1\). This gives three terms total. In the remaining case the values of \(a\) span the full dual space, so fact 3 gives \(A_1=v(x)\times a(y)\).

We now finish (2) using the generic rank of \(A_3\). At rank zero, only the first term survives. At rank three, \(B_1=0\) by (1). At rank two with constant annihilator, the first term is a single partition product. At rank two with varying annihilator, any nonzero \(B_1\) has a scalar linear factor in \(z\) by fact 2, so (2) is a sum of two slices in \(z\). At rank one with a common image line, the annihilation in (1) limits \(B_1\) to a two-dimensional subspace. The first term then contributes at most two partition products, and the slice in \(z\) completes the bound.

It remains to consider the rank-one case with a common functional, \(A_3(x,w)=s(x)c(w)\), where the values of \(c\) span two or three dimensions. By (1), \(B_1(z,w)\cdot c(w)=0\). The coordinate calculation of fact 3 gives
\[
 B_1(z,w)=b(z)\times c(w)+\theta(z,w)e_3^*
\]
after a choice of coordinates, with the last term absent if \(c\) spans three dimensions. In the two-dimensional case choose \(c=(c_1,c_2,0)\). The first two coordinates of \(B_1\) are \((-c_2u(z),c_1u(z))\), so one can take \(b=(0,0,u)\) and put the third coordinate into \(\theta\). In the same coordinates, \(A_1=v(x)\times a(y)\) still holds by fact 3. The coordinate identity
\[
 (v\times a)\cdot(b\times c)=(v\cdot b)(a\cdot c)-(v\cdot c)(a\cdot b)
\]
is integral and holds in every characteristic. Consequently (2) becomes
\[
 (v\cdot b+s\ell)(a\cdot c)
 -(v\cdot c)(a\cdot b)
 +\theta(v\times a)_3 .
\]
The three products have the pair cuts \(xz|yw\), \(xw|yz\), and \(zw|xy\). This completes the proof.

The construction uses only linear algebra and the expansion of minors of size at most three. For instance, these minors give the generic ranks, the span of all coefficient images tests whether a rank-two annihilator is constant, and comparing coefficient vectors gives the scalars in fact 2. These operations take polynomially many field operations on explicit coefficient arrays.

### A partial-Jacobian criterion for squarefree quadratic factors

Let \(F=Q(q)\), where \(q\) is a vector of six quadrics and \(Q(a,b)=a\cdot b\) is the split quadratic form on \(K^3\oplus(K^3)^*\). Suppose every entry of \(q\) is a sum of bilinears joining distinct blocks. Fix one block \(x\), and write \(q=M(y,z,w)x+C(y,z,w)\). If the generic rank of \(M\) is at most two, then \(\operatorname{prk}(F)\le3\) over the input field.

Indeed, comparison of the \(x\)-degrees in \(Q(q)=F\) gives \(Q(Mx)=Q(C)=0\) and \(F=b_Q(Mx,C)\). If all coefficient images of \(M\) lie in a fixed totally singular subspace, extend that space to a maximal totally singular subspace of the split quadratic space and use it as the first half. The other half of \(C\) is the sum of bilinears joining two of \(y,z,w\). This is exactly the displayed three-product theorem. At rank at most one, fact 1 gives either such a fixed image space or a common functional on the \(x\)-space. The latter gives one slice.

At generic rank two, choose a specialization \(M_0\) of rank two. A nonzero homogeneous quadratic minor has a nonzero value at a coordinate vector or a sum of two coordinate vectors, so this is possible also over a finite field. Write \(U=\operatorname{im}M_0\) and \(L=\ker M_0\). Choose pivot coordinates on the \(x\)-space in which \(M_0\) maps the first two basis vectors to a basis of \(U\). Since \(U\) is totally singular, choose two hyperbolic pairs with \(U\) as their first half. The remaining two-dimensional space is a hyperbolic plane \(W\).

For any parameter values, the pencil \(M_0+tM\) has rank at most two. The coefficient of \(t\) in a three-by-three minor with the two pivot columns and one column from \(L\) shows \(M(L)\subset U\). This applies over the parameter function field as well. The coefficient of \(t\) in \(Q((M_0+tM)x)=0\) shows that the projection of \(M\) from the pivot coordinates to the two hyperbolic directions dual to \(U\) is an alternating two-by-two matrix. If it is generically nonzero, that matrix is invertible. Then \(M(L)\), already in \(U\), is orthogonal to the pivot columns of \(M\) and must vanish. The entire contribution \(b_Q(Mx,C)\) uses only the two pivot coordinates on the \(x\)-space, so two slices suffice.

If the alternating matrix is zero, all of \(M\) takes values in \(U\oplus W\). In the hyperbolic plane \(W\) the equation \(Q(Mx)=0\) says the product of two coordinate polynomials is zero. One is identically zero. Thus all coefficient images are in \(U\) plus one fixed isotropic line of \(W\), and the three-product theorem applies.

## Scope and sources

The two theorems give sufficient cases of the remaining strength-three problem. The cases with a linear factor have a separate earlier proof. Generic regularity of high-rank systems of quadrics is related to the quadratic results of Ananyan and Hochster. The first theorem uses recovery from the critical locus to produce an ordinary partition decomposition over the original field. The second uses the vanishing of repeated block multidegrees and treats mixed quadratic factors without a high-rank hypothesis. [Ananyan–Hochster](https://arxiv.org/abs/1810.00413) · [Chen–Zhao, Question 6.1](https://arxiv.org/html/2607.21015v1#S6) · [Earlier strength-two and linear-factor cases](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/StrengthPartitionRank/StrengthTwoMultilinearForms.md) · [Independent-pairing criterion](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseThirdRound/QuarticPairedEquality.md)

The argument is a written algebraic proof.
