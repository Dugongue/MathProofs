# One-query ternary sign tests from odd-multiplicity cores

Work over \(F=\mathbb F_3\), with dense ordered three-tensors and independent linear maps on the three modes. Write \(\delta(g)\in\mathbb F_2^3\) for the three determinant bits of a transporter \(g\), with zero denoting determinant \(+1\). Tensor variance conventions can invert one or more determinants, which does not change these bits.

## Fixed-mode kernels and the measured characters

For a source tensor \(T\), let \(K_i(T)\) be the subgroup of its ordinary automorphism group with identity on mode \(i\). Put \(D_i(T)=\delta(K_i(T))\) and
\[
D(T)=D_1(T)+D_2(T)+D_3(T).
\]
For fixed \(i\), view the other two modes as the matrix sides of an ordered pencil, with mode \(i\) as its slice role. Strict equivalence means equivalence of this pencil with the slice map fixed to the identity. This is isomorphism of representations of a labeled two-vertex quiver with parallel arrows. A different tensor variance convention uses the dual of the slice space and replaces maps by inverse transposes where needed; use the resulting actual role map consistently.

The three strict-kernel sign spaces are computable in deterministic polynomial time. In the slice-\(i\) quiver write the strict module as \(\bigoplus_a M_a^{m_a}\) with distinct indecomposable types \(M_a\). Let \(f_a\) be the degree of the residue field of the local endomorphism algebra of \(M_a\), and let \(u_a,v_a\) be its two vertex dimensions. Each \(f_a\) divides both vertex dimensions. In the other two determinant coordinates \(D_i(T)\) is spanned by
\[
(u_a/f_a\bmod 2,\ v_a/f_a\bmod 2).
\]
Indeed, the semisimple quotient of the strict endomorphism algebra is \(\prod_a\mathrm{Mat}_{m_a}(F_{3^{f_a}})\), and the radical units have determinant one. On the semisimple layers of the two vertex modules the norm of the corresponding matrix determinant occurs with exponents \(u_a/f_a,v_a/f_a\). The exponent on a vertex is obtained by applying a lifted primitive idempotent for that type: it cuts out one indecomposable copy at that vertex and has rank \(f_a\) on each simple layer of its type. Norms onto \(F^\times\) are surjective, and quotient units lift. Standard finite-field module and finite-algebra algorithms compute the decomposition, radicals and degrees in polynomial time at fixed field. See [Chistov, Ivanyos and Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf). Thus this step uses neither an ordinary witness nor a TI oracle.

Every element of \(D(T)\) is realized by a product of source automorphisms from the three kernels. Such products may change the slice map. For any ordinary transporter \(g:T\to U\), there is a transporter in \(gK_1(T)K_2(T)K_3(T)\) of prescribed bit vector \(b\) exactly when
\[
  \lambda(\delta(g))=\lambda(b)\qquad\hbox{for every }\lambda\in D(T)^\perp .
\]
This follows by composing a correction of sign \(b-\delta(g)\), or conversely taking signs of the composition. The elementary additive correction identity is checked in [SignCorrection.lean](SignCorrection.lean). The criterion tests existence across the full ordinary transporter set by leaving \(g\) as an unknown in an ordinary query. An ordinary equivalence preserves all \(D_i\) by conjugation. Therefore inputs with different \(D_i\) are ordinary NO.

## Odd-multiplicity cores

For each slice role \(i\), define the strict module \(C_T^{(i)}\) by retaining one copy of each strict indecomposable type of odd multiplicity, and define \(E_T^{(i)}\) by taking \(\lfloor m_a/2\rfloor\) copies of each type. Keep the whole original slice role even if its action on a core is zero. Compute chosen decompositions and a strict isomorphism
\[
\alpha_T^{(i)}: C_T^{(i)}\oplus E_T^{(i)}\oplus E_T^{(i)}\longrightarrow T.
\]
All bases and endpoint signs of \(\alpha_T^{(i)}\) are recorded. Krull–Schmidt and constructive strict isomorphism give this data in polynomial time, without identifying bases between inputs.

Suppose \(g:T\to U\) is an ordinary transporter with slice map \(h\) in mode \(i\). Pull the target pencil back along \(h\). Matching full strict types preserves their multiplicities, so \(h\) extends to the two corresponding cores and to the even halves separately. Conversely, once \(h\) extends to the full tensor, any core map over that same \(h\) extends to a full transporter by repeating one map of the halves twice and using \(\alpha_T^{(i)},\alpha_U^{(i)}\). For a chosen core map, the latter transporter's signs on the two matrix sides are precisely the core signs plus the fixed basis calibration from the \(\alpha\)'s. The repeated determinants square to \(+1\). Its difference in determinant bits from \(g\) lies in \(D_i(T)\), since the two transporters agree on mode \(i\).

Thus for every \(\lambda\in D(T)^\perp\) and every mode \(i\), its value on \(g\) is the sum of the selected core-side signs over the actual slice map \(g_i\), the term \(\lambda_i\delta_i(g)\), and a known raw-basis offset. The choice of the core map cannot change this value. One may use a different mode for each character while tying all these computations to the same \(g\).

## One ordinary query on a polynomially recognizable family

**Theorem.** Fix a constant \(c\). Suppose that for each character \(\lambda\) in a fixed ordered basis of \(D(T)^\perp\), there is a slice index \(i\) meeting the following tests on both inputs.

1. For each matrix side \(j\ne i\) with \(\lambda_j=1\), the dimension of that side of the odd core in slicing \(i\) is at most \(c\log_2 M\), for explicit input length \(M\).
2. If \(\lambda_i=1\), mode \(i\) has a canonically aligned flag supplied by a specified polynomial-time isomorphism-equivariant rule, with every adjacent quotient of dimension at most \(c\log_2 M\). It is also enough that the slice role itself have that size.

Then the determinant-one decision on this class many-one reduces to one ordinary same-field TI instance. On the raw class, at most \(2^{3-\dim D(T)}\) such queries return the full determinant profile. The eligible modes for each character are selected by the stated tests. The theorem uses the unmarked \(D_i\) formula above.

To prove the raw theorem, start the tensor system with unrestricted ordinary maps \(g\) of the original tensor pair. For each character in the basis, attach the source and target odd cores as a pair of labeled tensor constraints sharing \(g_i\) in their slice role. The two matrix-side maps of each core are new variables. On every core side requested by \(\lambda\), attach its top exterior line through all adjacent exterior multiplication maps \(X\otimes\wedge^jX\to\wedge^{j+1}X\), starting at \(\wedge^1 X=X\). Surjectivity of these maps forces the lifts of any original side map to be its actual exterior powers. The total dimension is at most \(2^{\dim X}\). If the slice determinant is needed, use the same construction on the adjacent quotients of its flag. The inclusion and quotient maps force the actions on those quotients. In adapted bases the determinant of \(g_i\) is the product of the quotient determinants, multiplied by the known change-of-basis ratio to the raw bases. Multiply the selected one-dimensional character lines using labeled bilinear maps between lines, and mark the final output scalars to test the desired sign after all stated calibrations. This imposes the product of the signs for a character. It allows all intermediate factorizations of that sign.

The system has polynomially many roles and entries. For clarity, bounded-arity labeled systems of polynomial many components can be compiled by a fixed-size packing. Create one tag space with componentwise multiplication and the shift which sends each successive basis tag to the next and the last to zero. Together they fix every tag. Take master summands for the original named spaces, plus a master line with a specified nonzero vector. Each tensor gets three private slot summands, using copies of the master line to pad lower arity. A single tag-indexed projector tensor fixes all named summands. A tag-indexed linear tensor links the positive occurrences to their master and a tag-indexed bilinear pairing links dual occurrences to their master by inverse transpose. These links are copies of identities or evaluation, so all occurrence maps are forced. Put the padded tensors into one tensor on the direct sum, with their private triples as disjoint labeled blocks. These are a fixed number of tensors and all dimensions and coefficient lengths grow polynomially. The fixed-component tensor-system compiler of [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) converts the result to ordinary three-tensor isomorphism over \(\mathbb F_3\).

Every witness of the typed system restricts to an ordinary \(g\). For each character its attached core map shares \(g_i\), so the odd-core identity proves the actual value of that character on \(g\). The ordinary automorphisms realizing \(D(T)\) therefore supply any needed correction to the requested determinant vector \(b\). Conversely a transporter with vector \(b\) extends to the system by choosing core maps over each \(g_i\) and their induced exterior maps. This proves both directions. A query thus tests one coset of \(D(T)\), and if that coset is attained then every one of its vectors is attained. Repeating for the at most eight targets gives the full profile. This is a decision compilation. For actual ordinary-oracle witness recovery use the accompanying slice-oracle theorem on its stated inputs.

## Consequences and explicit separations

**A simple rule without a thin slice flag.** If mode 3 has an unused direction, its pure determinant flip lies in \(D_1(T)\) and \(D_2(T)\). Every residual character therefore has \(\lambda_3=0\). If the two odd-core matrix dimensions in slicing 3 are logarithmic, the whole determinant-one test compiles to one ordinary TI instance with no flag requirement on mode 3. A single side can suffice if the residual characters omit the other side.

This family includes arbitrary growth and cases with no intrinsic logarithmic-width slice flag. For \(s\ge2\), use a slice space with active coordinates \(x\in F^s\) and \(y\in F\), plus an unused \(z\). Take two copies of the row evaluation \(x\mapsto(x_1,\ldots,x_s)\), two copies of its column version, and one scalar block \(y\), all in direct sum. The row and column evaluation modules are strict indecomposables because their strict endomorphism algebras consist of the same scalar on both sides. The odd core in slicing 3 is the single \(1\)-by-\(1\) block. The full \(\mathrm{GL}_s(F)\) on the \(x\)-coordinates lifts by the corresponding invertible row or column change in each repeated block. On that active slice summand it is irreducible. An invariant flag has a quotient of dimension at least \(s\): intersect its levels with this irreducible summand, and the first nonzero intersection is the whole summand. Any invariant vector set spanning the active slice dual also contains an orbit of size at least \(3^s-1\). The two matrix dimensions and the slice dimension all grow with \(s\). The direct compiler applies.

**TI-completeness with a nonempty odd core.** Start from an arbitrary ordinary TI pair of the same format. Trim unused directions on every mode after checking the support dimensions agree. Equality of the trimmed tensors is equivalent to equality of the originals in this common format, by completion of bases. For a nonzero trimmed tensor \(T\), form
\[
    P_T(x,y,z)=\operatorname{diag}(T(x),T(x),y),
\]
where \(y\) is a new active scalar and \(z\) is unused. The odd core in mode 3 is the unique scalar summand. Under any ordinary equivalence its support line is preserved, as is the unused kernel. Restrict to the annihilator of the core support line in the active slice space, and trim matrix zero directions there. This gives the doubled original pencil on each side. The slice map there gives a strict equivalence of the doubled modules. Krull–Schmidt cancels doubling and gives an ordinary equivalence of the original tensors. Conversely an ordinary equivalence extends to \(P_T,P_U\) by applying each left and right mode map twice, fixing the core and adjusting the unused \(z\) direction so the slice determinant is one. The two repeated matrix determinants are already one. Thus the reduction lands in the signed problem on the nonempty odd-core family and preserves both answers. It has polynomial size, so this restricted signed problem is many-one equivalent to unrestricted ordinary TI.

This construction has a rank-one direct summand supported on a separate line in every role. It contributes an odd strict indecomposable in every slicing, because the other summands' supports lie in the original coordinates. The earlier two-stage repetition test requires even multiplicities on the first slicing.

**The signs can genuinely obstruct ordinary equivalence in this family.** For growing \(s\), take \(T(x)=\operatorname{diag}(x_1,\ldots,x_s)\) and use one odd core \(C(a,b)=aI_2+bE_{12}\) in disjoint slice coordinates:
\[
A(x,a,b,z)=\operatorname{diag}(T(x),T(x),C(a,b)).
\]
Again \(z\) is unused. The core is strict indecomposable since commuting with \(I_2,E_{12}\) gives the local algebra \(F[I_2,E_{12}]\) of matrices \(uI_2+vE_{12}\). The two core dimensions are two. Every strict summand of the full tensor has equal matrix dimensions, because the pencil has an invertible slice. Hence every strict kernel sign at slice 3 has equal matrix bits by the formula above. Every core self-comparison over an extendible slice map likewise has equal matrix signs: its invertible slices all have determinant \(a^2=1\). The odd-core identity now shows every automorphism of \(A\) has equal first and second determinant bits. Apply a coordinate reflection to just the first mode of the target copy. The new pair is ordinary YES and every transporter has unequal first and second bits, so it is signed NO. All dimensions grow, and the one-query odd-core criterion still applies.

## An active sign correction and a concise TI-complete family

An unused direction is only one way to make the slice sign adjustable. Adjoin a separate active slice coordinate \(t\) supporting the independent block \(tI_2\) on two new row and column directions. Reflect \(t\), multiply the corresponding two-dimensional row block by \(-I_2\), and leave the column mode fixed. These maps form an ordinary automorphism. Its determinant vector is the pure slice flip \(e_3\), and it lies in \(D_2\) since the column mode is fixed. The block contributes two identical scalar-arrow indecomposables in slicing 3, so it does not change that odd core. Therefore the logarithmic odd-core rule applies to this fully active example as well. Replacing the unused coordinate in the all-growing separation and signed-negative examples by this active block gives the same respective conclusions. For the signed-negative example the new block preserves existence of an invertible slice and equality of the two matrix dimensions on every strict indecomposable.

In fact the one-query class is TI-complete even on concise tensors. For a concise nonzero input \(T\), form
\[
     R_T(x,y,t)=\operatorname{diag}(T(x),T(x),y,tI_2).
\]
This is concise in all modes. Its odd core in slicing 3 has just the scalar block \(y\). The reflection above puts \(e_3\) in \(D_2(R_T)\), so the compiler requires only the one-dimensional core signs. A tensor transporter of \(T,U\) lifts to a signed transporter of \(R_T,R_U\): put its two matrix maps on the corresponding paired blocks, fix \(y\), and either fix or reflect \(t\) according to the determinant needed in the slice mode. When reflecting \(t\), use the row correction above. Conversely any ordinary transporter of \(R_T,R_U\) preserves the support line of the odd core, so restricting to its annihilator and removing the resulting zero row and column leaves a strict comparison of the doubled pencils \(\operatorname{diag}(T(x),t)\) and \(\operatorname{diag}(U(x),t)\). Krull–Schmidt cancels the two copies for the restricted slice map. The remaining tensor is a direct sum, in all three modes, of \(T\) and a scalar tensor. This common direct summand cancels for concise tensors, as follows.

For a concise \(S\in V_1\otimes V_2\otimes V_3\) write \(X_i^{(i)}\) for action on the \(i\)-th factor. Its centroid consists of tuples of endomorphisms \(X=(X_1,X_2,X_3)\) for which all three \(X_i^{(i)}S\) agree. For two such tuples \(X,Y\) and pairwise distinct roles \(i,j,k\), moving actions to distinct roles gives
\[
 X_i^{(i)}Y_i^{(i)}S
 =X_i^{(i)}Y_j^{(j)}S
 =Y_j^{(j)}X_k^{(k)}S
 =X_k^{(k)}Y_i^{(i)}S
 =Y_i^{(i)}X_i^{(i)}S .
\]
Conciseness makes the action in each mode faithful on \(S\), so \(X_iY_i=Y_iX_i\). Moving from role \(i\) to role \(j\) in the first two steps also shows that the product tuple lies in the centroid. Hence the centroid is a finite-dimensional commutative algebra. A centroid idempotent splits each mode into its image and kernel. The centroid identities force the tensor to split as its restrictions to the three image factors and to the three kernel factors. Conversely such a direct sum gives the centroid projector. Thus the unique primitive-idempotent decomposition of the centroid gives a direct sum of indecomposable tensors, unique up to ordering and carried to itself by every isomorphism. Conciseness implies that each nonzero summand has nonzero support in all three roles. The scalar tensor is indecomposable, so deleting one copy of its isomorphism type from the multiset proves the cancellation.

This proves the hardness claim without any inactive direction in the output. The rank-one block on \(y\) is an odd strict summand in every slicing and is isolated in support from the other strict summands. Thus the original all-even requirement fails from every starting slice role. Trimming input supports and treating zero tensors first gives the reduction from arbitrary ordinary TI.

The general same-field reduction in [Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) remains open. The sufficient criterion concerns small odd parts in some slicings, or suitable determinant lines on specified slice quotients. Publication priority of the combined results is unverified.
