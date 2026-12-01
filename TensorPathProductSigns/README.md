# Reading a tensor orientation from its quadratic relations

Two algorithms recover orientation from spaces of quadratic relations. The first works directly on raw bilinear maps whenever their one-sided preserving algebra is a full flag algebra. It allows unbounded flag length and computes the complete sign profile. The second, detailed below, uses the two input factors of a local algebra's radical multiplication in the same underlying vector space. [Raw tensor theorem and staircase family](Flags.md)

**Theorem.** Over the field of three elements there is a deterministic polynomial-time algorithm that computes the full set of determinant triples between two three-tensors when the source is isotopic to one of the algebras described below. The tensors may use three independent, unknown bases. The target is arbitrary. The algorithm recognizes its source class. It uses field arithmetic alone.

The class includes algebras of unbounded dimension with unbounded spaces of relations. A reflection of one mode gives explicit ordinary-YES, special-linear-NO pairs. The universal polynomial reduction of special-linear tensor isomorphism to ordinary tensor isomorphism over this field remains open. [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5)

## The measurement

Let the source be the multiplication of a unital associative algebra with residue field \(k=\mathbb F_3\) and radical \(J\) satisfying \(J^3=0\). Set \(X=J/J^2\), \(Z=J^2\). Multiplication induces a surjection \(X\otimes X\to Z\). Let \(L,R\subset X\) be its left and right annihilators. On \(U=X/L\), \(V=X/R\), write \(K\) for the kernel of \(U\otimes V\to Z\). Contracting the right and left legs of all elements of \(K\) gives its support spaces \(P\subseteq U\), \(Q\subseteq V\). In bases these are the combined column and row spans of the relation matrices.

The recognition condition is the single equality

\[
                 \dim K=(\dim P)(\dim Q).
\]

Always \(K\subseteq P\otimes Q\), so equality proves \(K=P\otimes Q\). This includes \(K=0\). Two flags in the *same* space now record every relation. Write these as

\[
0\subseteq F_1=L\subseteq F_2=\pi_L^{-1}P\subseteq F_3=X,
\qquad
0\subseteq G_1=R\subseteq G_2=\pi_R^{-1}Q\subseteq G_3=X .
\]

For each \((i,j)\in\{1,2,3\}^2\) choose a complement \(C_{ij}\) in \(F_i\cap G_j\) to the sum of the two preceding intersections, taking boundary intersections to be zero. Induction on \(i+j\) gives \(F_i\cap G_j=\bigoplus_{a\le i,b\le j}C_{ab}\), since the intersection of the two predecessor spaces is the diagonal predecessor. The nine cell dimensions are complete algebra-isomorphism invariants on this class. Indeed their equality yields a simultaneous flag isomorphism \(g\) by matching cell bases. It identifies both annihilators and the entire kernel \(P\otimes Q\), so induces an isomorphism on \(Z\). Lifting \(X\) to any linear supplement of \(Z\) in \(J\) then gives an algebra isomorphism. Products involving \(Z\) and another radical element vanish. Conversely every algebra isomorphism preserves the intrinsic flags and gives equal cell dimensions.

## Determinant in the input coordinates

Put \(l=\dim U, r=\dim V, p=\dim P, q=\dim Q\). In each cell choose a basis and lift it to the algebra. Use a fixed lexicographic cell order. Form an algebra basis from the unit, the lifted cell bases, and the following products in a common order. On the left take cells with \(i\ge2\), on the right take cells with \(j\ge2\), and delete products where the left index is \(i=2\) and the right index is \(j=2\). These are exactly the surviving standard basis tensors of \((U\otimes V)/(P\otimes Q)\). Let \(B_A\) be the determinant of this basis in the normalized algebra's given coordinates.

An automorphism preserving both flags acts on the intrinsic cell quotients with determinants \(d_{ij}\). Its determinant on the entire algebra is \(\prod d_{ij}^{e_{ij}}\), where

\[
e_{ij}=1+[i\ge2]r+[j\ge2]l-[i=2]q-[j=2]p .
\]

The term 1 comes from \(X\). On \(Z\), divide the determinant on \(U\otimes V\) by that on \(P\otimes Q\), using \(\det(g\otimes h)=(\det g)^{\dim h}(\det h)^{\dim g}\), with the exponents denoting the dimensions of the spaces acted on. Taking determinants along the flags gives the displayed exponents. Shears of lifts into \(Z\) have determinant one. Every choice of invertible diagonal blocks on the nonempty cells lifts, since it preserves both flags. Thus the algebra-isomorphism signs for matching cell dimensions are both signs if any nonempty cell has odd exponent. Otherwise the unique sign is \(B_{A'}/B_A\). In the latter case even a change of the adapted bases on one side preserves its orientation.

## Starting from raw tensors

Write the raw action as \(T'(Fx,Gy)=HT(x,y)\). For a split local multiplication table, the units are the complement of a hyperplane. This property holds in independent input coordinates. Some standard basis vector \(\alpha\) has invertible left slice \(K_2=T(\alpha,-)\), and some \(\beta\) has invertible right slice \(K_1=T(-,\beta)\). Test the basis slices. Give the output space the product \(z*w=T(K_1^{-1}z,K_2^{-1}w)\) with unit \(e=T(\alpha,\beta)\). In underlying algebra coordinates the product inserts a fixed unit between the two arguments, so it yields an isomorphic algebra. In detail, when the hidden vectors are \(a,b\), the product is \(x(ab)^{-1}y\). Multiplying the first argument space of this new algebra on the left by \((ab)^{-1}\) gives an algebra isomorphism to the old one.

To recognize the promise on arbitrary inputs, verify the unit on a basis. For \(x=c e+j\) in a genuine table, \(x^3=c e\). Extract the coefficients from the cubes of the standard basis vectors and extend linearly to a candidate residue functional. Check that its value at \(e\) is 1, that products of kernel elements lie in the kernel, and that their span annihilates the kernel on both sides. Multilinearity and the unit identities now give associativity on all triples. The kernel is a nilpotent ideal with quotient \(k\), hence equals the radical. Perform the support and dimension tests above. Failure on the target rules out ordinary isomorphism whenever the source passes. All tests and basis choices use polynomially many arithmetic operations on polynomial-size matrices.

For completeness, every isotopy between two unital associative multiplication tables has the form
\((L_a\phi,R_b\phi,L_aR_b\phi)\), where \(a,b\) are target units and \(\phi\) is an algebra isomorphism. Evaluate the isotopy at the two units to get \(a,b\) and invertible left and right regular maps, then substitute \(\phi(x)=a^{-1}H(x)b^{-1}\) into the product identity. For a local algebra of dimension \(N\), regular multiplication by a unit \(c e+j\) has determinant \(c^N\), since multiplication by \(j\) is nilpotent. Write \(S=\{1,-1\}\) for odd \(N\) and \(S=\{1\}\) for even \(N\). With \(\lambda_i=\det K_{i,A}/\det K_{i,A'}\), the raw triples are exactly

\[
  (\lambda_1 s h,\ \lambda_2 t h,\ st h)
  \qquad(s,t\in S,\ h\text{ an attainable algebra-isomorphism sign}).
\]

This computes a decision and all realized signs, without an ordinary-TI oracle.

## An unbounded strict test with nonzero relations

Take any even \(m\ge4\), \(\dim X=m\), \(\dim L=1\), and \(R=0\). In \(U=X/L\) and \(V=X\) take arbitrary subspaces \(P,Q\) of dimension \(m-2\) each. Set \(Z=(U\otimes V)/(P\otimes Q)\), and define the radical product by the quotient map. Both chosen supports are proper, so the left and right annihilators are exactly \(L,0\). Adjoin the unit and make all remaining radical products zero. The multiplication tensor has side \(4m-3\). Its reduced relation space has dimension \((m-2)^2\).

Every nonempty cell has \(j\ge2\). Here \(r=m\) is even, \(l=m-1\) is odd, and \(p,q\) are even. Thus every occurring exponent is even. Every algebra automorphism has determinant one. The self-comparison has the four triples of positive product by the odd-dimensional unit corrections. Reflecting one raw mode gives the other four triples, all of negative product. Thus the reflection preserves ordinary equivalence and reverses a bit that none of the three individual signs determines.

The earlier full-field-norm test cannot read these examples. Left and right regular determinants are powers of a single linear form, and every scalar output contraction is singular. Indeed its restriction to the first argument in \(Z\) has image of dimension at most one, since \(zb\) depends only on the residue of \(b\). Here \(\dim Z>1\). This comparison establishes failure of the full-norm hypothesis in all modes. Overlap with other project algorithms has not been excluded.

## The universal test

For a general \(K\subsetneq P\otimes Q\), preserving the two flags only preserves the ambient product space. The source and target kernels inside that space can differ. For example a nonsingular bilinear form on a two-dimensional space has a three-dimensional product kernel with two-dimensional support in both factors. The recognition test rejects it. This example detects an unsound extension of the argument without asserting difficulty of that example for other algorithms.

The accompanying quiver construction gives a sharper location for the unresolved question. Every remaining ternary determinant character can be encoded as the orientation of a short algebra table. Its unconstrained product still contains the original tensor, so running ordinary TI on the table does not supply its orientation. [Construction and scope](Quiver.md)

The general results here have written proofs. Lean independently checks the unique descent of a map through matching product fibers. The remaining classification, complexity and determinant arguments have not been formalized. Enumerating all 212 subspaces of a two-by-two matrix space gave 42 relations in the local solver's class. Direct enumeration of the full order-48 input group agreed on every one of their algebra sign images. The raw staircase checks independently enumerated 6,912 pairs of input maps over three small examples. These counts describe finite checks. [Lean lemma](Core.lean) · [Local solver](path_signs.py) · [Local controls](check.py) · [Staircase controls](flag_check.py)
