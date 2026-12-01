# Matched rank probes for determinant-constrained tensor transport

**Step 4 theorem.** Over any fixed finite field, there is a deterministic polynomial-time construction on a raw pair of three-tensors that replaces the list of source-coordinate indecomposable rank tests by one composition pairing. It has the following properties.

1. Every failed neutral elementary relabeling causes a strict rank drop from the diagonal value of the source pairing.
2. Both inputs have a fixed diagonal probe, including its kernel, image and cokernel, computable separately from their coefficients. Every ordinary transporter of the given pair induces an isomorphism of these probes. The map is specified by that very transporter, commutes with composition, and needs no choice of a summand correspondence.
3. A polynomial-size system of linear and bilinear maps constructed from the pair stores the *entire* rank test with the source held fixed. If a transporter has label map \(f\), the source fiber at parameter \(p\) is carried to the target fiber at \(fp\), including at the originally rejected shear. At \(p=1\) the target mixed fiber has a canonical identification **for this transporter** with the separately computed target diagonal probe. No value of \(f\) is supplied to construct either side.

This is a covariance theorem, not a computation of \(f\). It closes the matched-probe prerequisite; projecting a determinant equation onto the original three signs is a further problem.

## One rank instead of a selection of summands

Write \(T\) as \(M_T:U_T\to\operatorname{Hom}(X_T,Y_T)\). In a chosen label basis this is the ordered representation of the two-vertex quiver with one arrow per label. For ordered modules \(R,Z\) with common label space let \(E_R=\operatorname{End}(R)\), \(J_R=\operatorname{rad}E_R\), and \(S_R=E_R/J_R\). Define the \(k\)-linear map
\[
 \Phi_{R,Z}:\operatorname{Hom}(R,Z)\longrightarrow
 \operatorname{Hom}_k(\operatorname{Hom}(Z,R),S_R),\qquad
 \Phi_{R,Z}(a)(b)=[ba].
\]
No scalar functional, primitive idempotent or matching is required in this definition. In particular \(\ker\Phi_{R,R}=J_R\): the radical is an ideal and testing \(b=1\) gives the reverse inclusion. The diagonal image identifies with \(S_R\).

Write \(r(R,Z)=\operatorname{rank}\Phi_{R,Z}\). Let \(m_C(R)\) denote the number of copies of indecomposable type \(C\), and \(d_C=\dim_k(\operatorname{End}(C)/\operatorname{rad}\operatorname{End}(C))\). Count types occurring on either side, using zero for an absent type. Then
\[
 r(R,Z)=\sum_C d_C m_C(R)m_C(Z),\qquad
 r(R,R)+r(Z,Z)-2r(R,Z)=\sum_C d_C(m_C(R)-m_C(Z))^2.
\]
To prove the first identity, pass to the additive category on the summands of \(R\oplus Z\) and quotient its Hom spaces by its radical, equivalently use the corners of the semisimple quotient of \(\operatorname{End}(R\oplus Z)\). In a decomposition into indecomposables the quotient kills off-type maps and takes same-type entries modulo the local radical. This is the usual decomposition of a finite module endomorphism algebra; composition between different types cannot produce a unit on an indecomposable since a unit would exhibit it as a direct summand of the intervening indecomposable. On each type the surviving forward maps are arbitrary \(m_C(Z)\)-by-\(m_C(R)\) matrices over its residue division algebra, and the backward maps have the reverse shape. A nonzero forward matrix has a nonzero product with some backward matrix, by selecting a nonzero row. All these choices lift to actual Hom spaces. Thus precisely these forward coordinates survive the pairing. The square identity follows term by term. Krull–Schmidt shows its right hand side vanishes exactly at ordered isomorphism. This is a formula over the original field, including nontrivial residue-field degrees. The squares and ranks are ordinary integers.

If \(Z=M_A\circ u\) for an invertible relabeling, its diagonal rank equals that of \(A\) because simultaneous change of arrow coordinates is an equivalence. Hence \(r(A,Z)<r(A,A)\) whenever the ordered modules differ. For an elementary transvection \(u\) in characteristic \(p\), an ordinary stabilizer lift raised to \((q-1)^2\) still acts by \(u\) on the label space and has matrix determinants one. Thus failing the earlier neutral test implies precisely the ordinary inequivalence needed for this strict rank drop. The universal pairing preserves the failed test even if distinct summands have equal numerical invariants or can be permuted. Prior work on ordinary rank separation of matrix tuples provides context. [Derksen, Klep, Makam and Volčič](https://arxiv.org/abs/2109.09418)

## Construct the target before a transporter is known

Construct copies of the **same** reference \(R=A\) on the two sides. Its spaces and matrices have the same fixed coordinates. On side \(T=A\) or \(B\) the parameter space is \(P_T=\operatorname{Hom}(U_R,U_T)\). For \(p\in P_T\) evaluate the pairing for \(Z=M_T\circ p\). A transporter \(\theta=(f,g,h)\) satisfies \(M_B(fv)g=hM_A(v)\). It acts on parameters by left composition \(p\mapsto fp\), without conjugating the fixed reference. On the two Hom fibers its maps are
\[
 (a_X,a_Y)\mapsto(ga_X,ha_Y),\qquad
 (b_X,b_Y)\mapsto(b_Xg^{-1},b_Yh^{-1}).
\]
Substitution into the intertwining equations and substitution of the inverse give bijections. Their paired product is exactly \(ba\) on the fixed reference, so the entire linear maps \(\Phi\) are intertwined, including their kernels, images and cokernels. In particular the rejected source parameter \(u\) corresponds to \(fu\) relative to the same frozen source. The target family contains this fiber without knowing the entries of \(fu\).

There is also a *fixed* target space for the diagonal comparison. Compute \(E_B,J_B,S_B,\Phi_{B,B}\) on the raw target. The source diagonal first maps by the preceding formulas into the mixed fiber at \(p=f\). Identify this mixed fiber with the target diagonal by sending \(a\) to \(a\theta^{-1}\), \(b\) to \(\theta b\), and \([y]\in S_A\) to \([\theta y\theta^{-1}]\in S_B\). The products agree because \((\theta b)(a\theta^{-1})=\theta ba\theta^{-1}\). The two legs together give conjugation on the self-endomorphisms and on their residue algebras. On spaces of linear maps use the induced output action and the inverse input action. The resulting isomorphisms on kernel, image and cokernel compose for consecutive transporters. In particular the fixed target mate of the source multiplicity algebra \(S_A\) is precisely \(S_B\). Gaussian elimination supplies bases for the subspaces and quotients, but none of these maps depends on those bases.

For an individual source type the central matrix factors of \(S_A\) are permuted onto factors of \(S_B\) by this same conjugation. There need not be an individually distinguished target factor in advance: take the diagonal pencil with arrows \(\operatorname{diag}(1,0),\operatorname{diag}(0,1)\). Both identity transport and simultaneous exchange of labels and coordinate axes are possible, and they send the first factor to different targets. Packaging all factors in one algebra resolves this ambiguity while the rank identity retains the full separating power. Likewise there is no assertion that a chosen nonidentity parameter has a fixed numerical target coordinate independent of the transporter.

## Finite presentation of the family

The construction above need not enumerate any field-valued parameters. For the forward and backward vertex-map spaces \(V,W\), respectively, let \(H(p):V\to V'\) and \(K(p):W\to W'\) be their defining linear equation matrices. Forward residuals at \(u\in U_R\) are \(M_T(pu)a_X-a_Y M_R(u)\); reverse residuals are \(M_R(u)b_X-b_Y M_T(pu)\). Each family is affine linear in the entries of \(p\). Under \(\theta\) the forward residual is postcomposed by \(h\), the reverse residual precomposed by \(g^{-1}\). All label arguments \(u\) in these residuals belong to the fixed reference.

Choose once a linear extension of \(E_R\to S_R\) to all pairs of reference vertex endomorphisms. For example complete a basis of \(E_R\) and set the extension to zero on the added vectors. Freeze this same choice on both sides. It gives a constant map \(P_0:V\to W^*\otimes S_R\) by unrestricted composition. Even before imposing the Hom equations, the two vertex changes cancel inside both products; hence \(P_0\) is transported as a tensor. Define
\[
 L(p)=\begin{pmatrix}
       P_0 & K(p)^*\otimes 1_{S_R}\\
       H(p) & 0
      \end{pmatrix}.
\]
Then
\[
 r(R,M_T\circ p)=\operatorname{rank}L(p)-\operatorname{rank}H(p)
                      -(\dim S_R)\operatorname{rank}K(p).
\]
Indeed restrict the left columns to \(\ker H(p)\) after accounting for the bottom block rank, then quotient the top output by \(\operatorname{im}K(p)^*\otimes S_R\). What remains is exactly \(\Phi_{R,M_T\circ p}\). Equivalently this is precomposition by the inclusion \(\ker K(p)\to W\). The arbitrary extension drops out. Each of the three rank pencils has explicit intertwining maps forced by \(\theta\), including on duals and quotient spaces.

For any of these affine pencils \(D(p)=D_0+D_1(p)\) from \(V_0\) to \(V_1\), include the single fixed linear map
\[
 (k\oplus P_T)\otimes V_0\longrightarrow V_1,\qquad
 (t,p)\otimes z\longmapsto tD_0z+D_1(p)z .
\]
It has a fixed kernel and cokernel on each raw input, transported by \(\theta\) with the fixed scalar line left unchanged. Restriction to \(z\mapsto(1,p)\otimes z\) recovers the original pencil. The fiber kernel is the inverse image of the large kernel under this inclusion. The fiber cokernel is the quotient of \(V_1\) by the image of this slice. The slice matters; the rank of the whole fixed map alone need not distinguish a rejected shear. Package the slice inclusions as the tensor-product operation with the marked constant \(1\). This explicitly stores the action on every fiber without asking the target to guess a particular parameter.

For the diagonal probe, fix the defining vertex Hom equations for \(E_T\), include \(J_T\to E_T\to S_T\), and include composition followed by the quotient. Conjugation on the vertex endomorphism spaces is forced by their evaluation on the original vertices. Inclusion of kernels and surjective quotient maps force the induced actions on all these spaces. For the anchored probes the parameter is tied to the label map by evaluation on the fixed \(U_R\); the two Hom coordinate spaces are tied to the same original \(g,h\) by evaluation and duality. Tensor products are tied by their universal bilinear map. Pointwise reference markings can be packed by a shift with a pinned cyclic vector on each fixed coordinate space. Consequently every original transporter extends to the constructions, and all actions on the displayed kernels, images and quotients are the ones just proved. The pair-level anchored package retains the original tensor comparison. Its existence does not, by itself, distinguish a reflection in a matrix mode.

All spaces and maps result from fixed-depth tensor products, direct sums, duals, linear equations and a radical calculation in a finite-dimensional algebra. Deterministic base-field algorithms for the radical over a fixed finite field and Gaussian elimination give polynomial time and polynomial dense output size. The number of operations in the typed diagram is bounded independently of dimensions. If traditional ordinary TI encoding is desired, the fixed-signature tensor-system construction applies. The proof of Step 4 only requires the explicit diagram. [Finite-algebra algorithms](https://arxiv.org/abs/1708.03495) and [tensor systems, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

## Verification and scope

The construction and rank identities have written proofs. The Lean file verifies bijective transport of the forward intertwiner fiber with the same three maps, for arbitrary underlying types and maps. The finite check uses four two-arrow pencils over the field of three elements: permutable summands, a repeated summand, a nonsplit residue field, and an endomorphism algebra with nonzero radical. It checks all 48 invertible parameter matrices in each family before and after a nontrivial change in all three modes. It compares direct pairing ranks with the augmented-matrix formula, tests strict rank loss against brute-force ordered isomorphism, and checks both transported Hom spaces and all pairing values on their computed bases. The tests concern the stated examples. They are not a full formalization.

The object obtained here is available for a subsequent determinant calculation because its comparison maps are tied to the same transporter. No theorem here claims that a determinant of these maps is a new independent character of the three root signs. Establishing such an equation, or finding a new stabilizer sign, is Step 5.
