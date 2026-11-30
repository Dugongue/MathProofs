# One ordinary TI query from a Hermitian ambient quotient

Work over \(F=\mathbb F_3\). Let \(A\) be an explicitly presented commutative unital local algebra with scalar residue, radical \(J\), and \(J^3=0\). Put \(V=J/J^2\), \(W=J^2\), and let \(b:V\times V\to W\) be multiplication. It is symmetric and its values span \(W\). Every algebra isomorphism fixes the unit and induces a bimap isomorphism on \(V,W\). Conversely every such bimap isomorphism lifts using linear sections of \(J/J^2\). The possible extra maps are the shears from \(V\) to \(W\) and each has determinant one. Selecting bases of \(V,W\) and adjoining the unit gives an explicit raw-basis sign correction.

If the common radical of the scalar forms \(b_\ell=\ell b\), \(\ell\in W^*\), is nonzero, reflecting one line inside it and fixing a complementary space and \(W\) gives an odd automorphism. The relative-even promise with only even automorphisms therefore has zero common radical. Assume this from now on.

The adjoint algebra consists of pairs \((p,q)\) with
\[
b(p x,y)=b(x,qy)\quad\text{for all }x,y,
\]
with opposite multiplication on the second coordinate and involution interchanging the two coordinates. It is computed by linear equations. Zero common radical makes each projection injective, since a difference in one coordinate must have image in that radical. Thus the algebra and its adjoint involution can be viewed in \(\operatorname{End}_F(V)\). An ordinary bimap isomorphism acts on it by conjugation in \(V\) and commutes with the involution. See [Ivanyos and Qiao, adjoint algebra methods](https://arxiv.org/abs/1708.03495) for the finite-field framework.

**Theorem.** Suppose the center of the adjoint algebra is a field \(K\) on which the adjoint induces a nonidentity involution. Write \(K=\mathbb F_{3^{2e}}\), with fixed field \(K_0=\mathbb F_{3^e}\), and \(m=\dim_K V\). Let \(\mathcal H\) be the full ambient space of \(K/K_0\)-Hermitian forms on \(V\), viewed as \(F\)-bilinear forms by trace. Regard \(U=b^*(W^*)\) as a subspace of \(\mathcal H\), and set \(Q=\mathcal H/U\). Suppose \(\dim_F Q=O(\log M)\), where \(M\) is the explicit input size. If \(m\) is even, also require that the annihilator \(U^\perp\subseteq\mathcal H^*\) contain a nonsingular Hermitian matrix under the trace identification below.

For any two inputs in this raw, polynomially recognizable class, ordinary TI over \(F\) tests in a single instance whether an algebra isomorphism of prescribed raw determinant \(+1\) or \(-1\) exists. This gives a single-instance algorithm for the odd-self test and for the relative-even test, including the promised sign-rigid crossing. Both radical layers can have unbounded dimension.

## The ambient Hermitian space and its determinant

Identify \(K\) with its adjoint center action on \(V\). For every scalar form \(b_\ell\),
\[
 b_\ell(a x,y)=b_\ell(x,\bar a y),
\]
where bar is the nontrivial involution of \(K/K_0\). Conversely every symmetric \(F\)-bilinear form with this property has a unique trace lift to a Hermitian form. To see this, define \(H(x,y)\in K\) from \(b_\ell(x,\xi y)=\operatorname{Tr}_{K/F}(\xi H(x,y))\) for all \(\xi\in K\). The trace pairing is nondegenerate. The covariance in the first argument and linearity in the second imply sesquilinearity of \(H\). Symmetry and trace invariance under bar give \(H(y,x)=\overline{H(x,y)}\). Conversely \(\operatorname{Tr}_{K/F} H\) is symmetric and has the required covariance. It follows that \(\mathcal H\) is intrinsic and can be computed either in chosen \(K\)-bases or by linear equations on \(F\)-forms. The map \(b^*\) from \(W^*\) to \(\mathcal H\) is injective, since the values of \(b\) span \(W\).

Consider an isomorphism \(g\) of two such algebras. It acts on \(V\) by a \(K\)-semilinear map \(h=P\sigma\) in independent adapted \(K\)-bases, using a common model for \(K\). The field map \(\sigma\) is Frobenius to a power \(j\). With \(\dagger\) denoting conjugate transpose, the forward action \(\Phi\) on \(\mathcal H\) is
\[
 H\longmapsto (P^{-1})^\dagger\,\sigma(H)\,P^{-1}.
\]
Its restriction to \(U\) is the transport dual to \(g_W^{-1}\). Thus over \(F=\mathbb F_3\) the determinant of that restriction equals the determinant of \(g_W\), measured in corresponding dual bases.

Put \(\nu=N_{K/F}(\det_K P)\in\{1,-1\}\). The determinant of \(h\) in the adapted \(F\)-basis is \(\nu(-1)^{m j}\). A normal basis of \(K/F\) identifies Frobenius with a cycle of length \(2e\), proving the exponent. On \(\mathcal H\), the linear congruence part of \(\Phi\) has determinant \(\nu^{-m}\) over \(F\). Indeed over \(K_0\) the Hermitian matrices become all \(m\times m\) matrices after scalar extension to \(K\): off-diagonal Hermitian pairs with two independent coefficients span each corresponding entry pair, and diagonal matrices span their own entries. The determinant of left-right multiplication there is \((\det P^{-*}\det P^{-1})^m=N_{K/K_0}(\det P)^{-m}\), where \(P^{-*}=(P^{-1})^\dagger\). Taking its norm from \(K_0\) to \(F\) gives the stated answer. Frobenius on the \(m\) diagonal coordinates contributes \((-1)^{j m(e-1)}\); each of the \(\binom m2\) off-diagonal \(K\)-coordinates contributes \((-1)^j\). Consequently
\[
 \det_F(h)\det_F(\Phi)=\nu^{1-m}(-1)^{j(e m+\binom m2)}.
\]

For a source algebra \(A\), choose the above \(K\)-adapted \(F\)-basis of \(V\), lift it to \(J\), adjoin the unit and an ordered basis of \(W\), and let \(r_A\) be the determinant of this adapted basis in the raw basis. Use the dual ordered basis of \(W^*\) for the basis of \(U\) and choose representatives of a displayed quotient basis of \(Q\). Let \(c_A\) be the determinant of the concatenated basis in the chosen coordinate basis of \(\mathcal H\), with analogous choices at the target \(B\). Write \(q_g\) for the determinant of the induced map \(Q_A\to Q_B\) in these quotient bases. Block triangularity gives the exact raw identity
\[
 \det_{\rm raw}(g)=
    \frac{r_B}{r_A}\frac{c_A}{c_B}\,
    q_g^{-1}\,\nu^{1-m}(-1)^{j(e m+\binom m2)} .
\]
The elementary quotient-calibration step is checked in [QuotientSign.lean](QuotientSign.lean). The formula does not select any invertible slice of the original bimap.

## Compiling just the remaining signs

Retain the algebra multiplication tensor in a typed system, with \(J,J^2\) named by their inclusions and the quotients imposed by projections. An inclusion of the adjoint center into \(\operatorname{End}_F(V)\) can be named by its action \(K\otimes V\to V\), which forces the induced field map by faithfulness. The action on \(\mathcal H\) is named by its scalar-form evaluation against \(V,V\), so it too is forced. Name \(U\) by the inclusion from \(W^*\) and attach the quotient \(Q\). These intrinsic additions extend for every original algebra isomorphism.

The sign \(q_g\) is carried by the top exterior line of \(Q\), using the successive exterior multiplication maps starting in degree one. The total exterior dimension is \(2^{\dim Q}\), polynomial on the promise. If the Frobenius exponent in the displayed formula is odd, use a two-character marker as follows. Choose a common field model for the two centers. For an element of full field degree \(\theta\) in that model, use the split algebra with one primitive idempotent \(e_s\) per conjugate \(\theta^{3^s}\). Link \(e_s\) to \(\theta^{3^s}\) in the represented center. Any center map induces translation by \(j\) on those labels. A linear map from the split algebra to a one-dimensional role with coefficients \((-1)^s\) forces that role's scalar map to be \((-1)^j\). Field models, embeddings, and the finitely many conjugates are polynomial-time computable over the fixed base field. One can find a full-degree element by searching a vector outside the union of maximal subfields, using inclusion-exclusion of at most \(\log_2(2e)\) linear subspaces to answer each coordinate-prefix test. A common defining polynomial then gives the embeddings by ordinary finite-field root computation. See [Lenstra, finite-field isomorphisms](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf).

If \(m\) is odd, the \(\nu\) term is one. For even \(m\), identify \(\mathcal H^*\) via the nondegenerate pairing
\[
 \langle B,H\rangle =\operatorname{Tr}_{K_0/F}\operatorname{tr}(BH)
\]
on Hermitian matrices. Its nondegeneracy follows by extending the matrix trace pairing to \(K\) and then using nondegeneracy of the field trace. The trace of \(BH\) belongs to \(K_0\) because conjugating it replaces it by the trace of \(HB\). The dual forward action in these coordinates is \(\Psi(B)=P\sigma(B)P^\dagger\). It takes \(U^\perp\) to the target annihilator, and
\[
 N_{K_0/F}(\det \Psi(B))=\nu\,N_{K_0/F}(\det B).
\]
Include all elements of \(U^\perp\) as tags of a split algebra, mapped to their actual dual vectors. This is a polynomial list since \(\dim U^\perp=\dim Q=O(\log M)\). A second linear map from the tag algebra to a one-dimensional role sends the tag of \(B\) to \(N_{K_0/F}(\det B)\), using zero for singular \(B\). The existence of a nonsingular \(B\) forces the scalar on that line to be exactly \(\nu\). Thus the extra promise is directly tested by the same enumeration. The tag permutation does not prescribe where any individual probe must go.

Multiply the necessary one-dimensional roles into one line by known bilinear maps and require that line to send its marked vector to the specified target scalar, including the raw calibration. This imposes exactly the required determinant on every ordinary extending witness. Conversely every algebra isomorphism of that determinant extends to these roles by its induced maps. The system has polynomially many named pieces of order at most three. They can be packed into a fixed number of tensors using a rigid tag space with diagonal product and ordered shift, one indexed projector on the sum of the named spaces, inclusion and dual-pairing wires, and a tensor sum with private ordered slots. Each slot is tied to its named space, so restriction and extension recover every typed map. The [fixed-size tensor-system compiler](https://arxiv.org/html/2306.03135v2#S4) then gives one ordinary TI instance over \(F\). Dimension or field mismatches imply ordinary impossibility and can be mapped directly to fixed ordinary NO. This proves the theorem.

## Explicit sign-rigid and odd families

Take \(V=K^m\), where \(K=\mathbb F_{3^{2e}}\), and let \(W=\mathcal H^*\), with multiplication defined by the full family of trace Hermitian forms. This defines a local algebra \(F\oplus V\oplus W\) by putting \(J^2=W\) and making all radical products with \(W\) zero. The common radical is zero since the identity Hermitian matrix has nonsingular trace form.

For \(m\ge2\) the adjoint algebra is exactly \(K\) acting by field multiplication, with its nontrivial involution. Relative to the identity slice the adjoints are determined by commuting with all Hermitian matrices. Those matrices generate \(M_m(K)\) as an \(F\)-algebra: multiplying the symmetric pair \(aE_{ij}+\bar aE_{ji}\) by the two diagonal idempotents yields \(aE_{ij}\), and products yield all diagonal scalar entries as well. The commutant of this full matrix algebra in \(F\)-endomorphisms is precisely the scalar field \(K\).

Take \(e,m\) odd, so the algebra dimension \(1+2em+em^2\) is even. Here \(Q=0\). The determinant formula gives the sign of every semilinear automorphism as \((-1)^{j(e m+\binom m2)}\), since \(m\) is odd. All Frobenius powers occur, by applying them to \(V\) and to the full Hermitian data. Thus an odd automorphism exists exactly when \(m\equiv1\bmod4\). When \(m\equiv3\bmod4\), all automorphisms are even and the relative sign between two raw copies is exactly the ratio of their computed basis calibrations. Reflecting one raw basis coordinate in the target then gives an ordinary-positive pair with relative determinant \(-1\). Both layers grow with \(m\); for \(e=1\) the kernel of the multiplication map from \(\operatorname{Sym}^2_F V\) has dimension \(m^2+m\), so total logarithmic relation dimension is unnecessary here.

The same compiler allows a polynomially exposed invariant flag on \(Q\) with logarithmic successive dimensions. Use the tensor product of those graded determinant lines instead of the full top line construction. In the case of even \(m\), the tag set in \(U^\perp\) may be any equivariant polynomial-size subset containing a nonsingular element. These are sufficient extensions of the raw tests. None of the arguments assumes that arbitrary cube-zero algebras have a unitary adjoint center. The unrestricted tests remain open. The algorithmic results have written proofs.
