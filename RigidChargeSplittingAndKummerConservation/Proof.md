# Splitting the rigid special-linear charge, and conservation of its Kummer part

Status: informal written proofs, for review. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.

## 0. Setting and inputs

F = F_q, G = GL_n(F)^3 acting on n×n×n tensors, δ(g) = (det g_1, det g_2, det g_3), π(d) = d_1d_2d_3, γ = gcd(n, q − 1). T is *strongly rigid* if Aut(T) = Z = {(aI, bI, cI) : abc = 1}; for n ≥ 8 a random tensor is strongly rigid with probability 1 − O(q^{−n²+6n+3}) (package TensorStructureQueriesSeeOnlyDeterminants, Lemma R).

For a strongly rigid T and T′ = g_0T the charge is χ_T(T′) = δ(g_0)D_T ∈ Q = (F^*)^3/D_T with D_T = {(a^n, b^n, c^n) : abc = 1}, |Q| = (q − 1)γ², and T′ ∈ SL^3·T iff χ = 1 (package RigidTensorSpecialLinearCharge, Proposition 1). Given a TI oracle, TI_SL on strongly rigid T is equivalent to computing χ (same package, Theorem 2(a)).

General structures. A *structure* X is a tuple of tensors on sorts U_1, …, U_k; G_X = ∏ GL(U_j); a set J_0 of *special* sorts is designated. Two structures X, X′ are *SL-isomorphic* if some γ ∈ G_X(F) with γX = X′ has det γ_j = 1 for all j ∈ J_0. Write det_0 : G_X → G_m^{J_0}, Aut X for the stabiliser (an algebraic group over F; we use its reduced subgroup, which has the same F-points), and

S_X := det_0(Aut X) ⊆ G_m^{J_0} (a closed subgroup), D_X := det_0(Aut X(F)) ⊆ S_X(F),
C_X := (F^*)^{J_0}/D_X (charge group), Kum_X := S_X(F)/D_X, Geo_X := (F^*)^{J_0}/S_X(F).

So 1 → Kum_X → C_X → Geo_X → 1. By Lang's theorem Kum_X ≅ ker(H^1(F, π_0 ker det_0) → H^1(F, π_0 Aut X)) (package DeterminantChargeLangDescent, Theorem 1); we only use the elementary description S_X(F)/D_X. For strongly rigid T with J_0 all three sorts: S_T = {xyz = 1} (connected, since x ↦ x^n is onto over F̄), Geo_T ≅ F^* via π, and Kum_T = {π = 1}/D_T ≅ (Z/γ)².

If X′ = g_0X then the SL-isomorphism question is [det_0(g_0) ∈ D_X], i.e. [charge of X′ relative to X is trivial], with charge det_0(g_0)D_X ∈ C_X.

## 1. Splitting the rigid charge into one geometric and two Kummer questions

Define three relaxed problems on pairs (T, T′):

- PSL: is there a transporter g with π(δ(g)) = 1 (product-special-linear isomorphism)?
- SL_i (i = 1, 2, 3): is there a transporter g with det g_i = 1 (single-mode special-linear isomorphism)?

**Proposition 1.** Let T be strongly rigid and T′ = g_0T, d = δ(g_0).
1. PSL(T, T′) ⟺ d_1d_2d_3 = 1. It is exactly the triviality of the geometric part.
2. SL_i(T, T′) ⟺ d_i ∈ (F^*)^n. It is a function of the class of d_i in F^*/(F^*)^n ≅ Z/γ only. In particular SL_i is always true when γ = 1.
3. The map Q → F^* × (F^*/(F^*)^n)², d ↦ (d_1d_2d_3, [d_1], [d_2]) is injective. Hence TI_SL(T, T′) = PSL(T, T′) ∧ SL_1(T, T′) ∧ SL_2(T, T′), and computing χ is equivalent to computing the geometric part π(d) and the two Kummer classes [d_1], [d_2].

*Proof.* Transporters are g_0z, z = (a, b, c) ∈ Z, with δ(g_0z) = (d_1a^n, d_2b^n, d_3c^n). 1: the product is d_1d_2d_3(abc)^n = d_1d_2d_3. 2: det = 1 in mode 1 needs a^n = d_1^{−1}; given such a, choose b = 1, c = a^{−1}. Conversely d_1a^n = 1 forces d_1 ∈ (F^*)^n. 3: well defined because elements of D_T have product 1 and n-th power coordinates. If d_1 = a^n, d_2 = b^n and d_1d_2d_3 = 1 then d_3 = (ab)^{−n} = c^n with c = (ab)^{−1}, so d ∈ D_T. ∎

So on the rigid core OQ 1.9 is exactly: decide PSL and SL_1, SL_2 with a TI oracle. PSL is the whole problem when γ = 1; SL_1, SL_2 are the whole Kummer part and are vacuous when γ = 1.

## 2. Conservation of the Kummer part under algebraic constructions

**Definition (algebraic construction).** A pair (Φ, T ↦ Φ(T)) where Φ : GL_n^3 → G_Φ = ∏_j GL(U_j) is a homomorphism of algebraic groups over F, special sorts J_0 of the target are designated, and T ↦ Φ(T) is a map from n×n×n tensors over F̄ to structures, defined over F, with Φ(gT) = Φ(g)Φ(T) for all g ∈ GL_n(F̄)^3. Explicit pieces of Φ(T) are allowed only where this equivariance holds (for example on sorts on which Φ acts trivially, or pieces built from T).

Examples: T ⊕ R with an explicit tensor R on new coordinates (Φ(g) = g ⊕ 1); coupled sums in which a glue tensor built functorially from T forces the scalars on R to follow those on T; Kronecker products T ⊠ R (Φ(g) = g ⊗ 1); tensor powers, Schur functors and contractions; adjoining an explicit one-dimensional piece; the identification structures that place T as a vector in a sort V_1⊗V_2⊗V_3; Frobenius twists T ↦ T^{(p)} (Φ(g) = g^{(p)}). Not included: anything computed from the coordinates of T′ that is not of this form (canonical forms, chosen covariant points, search results).

Since every character of GL_n^3 is a monomial in the three determinants, there is an integer matrix M with det_0(Φ(g)) = φ(δ(g)), φ(d) = (∏_i d_i^{M_{ji}})_{j ∈ J_0}. φ is a homomorphism of tori G_m^3 → G_m^{J_0}.

**Theorem 2 (Kummer conservation).** Let (Φ, Φ(·)) be an algebraic construction and T any tensor (with J_0 = all three sorts on the source side). Then φ induces a homomorphism φ̄ : C_T → C_{Φ(T)} with
1. charge of Φ(gT) relative to Φ(T) = φ̄(charge of gT relative to T), for all g ∈ G(F);
2. φ̄(Kum_T) ⊆ Kum_{Φ(T)}, and φ̄ induces Geo_T → Geo_{Φ(T)}.

*Proof.* Equivariance over F̄ gives Φ(Aut T) ⊆ Aut Φ(T) as algebraic groups (both are stabilisers; Φ maps the stabiliser of T into that of Φ(T) pointwise over F̄). Hence φ(S_T) = det_0(Φ(Aut T)) ⊆ det_0(Aut Φ(T)) = S_{Φ(T)}, and on F-points φ(D_T) ⊆ D_{Φ(T)} and φ(S_T(F)) ⊆ S_{Φ(T)}(F). The first inclusion makes φ̄ well defined on C_T; the second gives 2. For 1: Φ(gT) = Φ(g)Φ(T) and det_0 Φ(g) = φ(δ(g)). ∎

**Corollary 3 (Kummer cannot be padded away).** Let T be strongly rigid with γ > 1 and (Φ, Φ(·)) an algebraic construction.
1. If Kum_{Φ(T)} = 1, then for every T′ ∈ G·T the answer to "Φ(T) ≅_SL Φ(T′)" depends only on the geometric part π(χ_T(T′)). It therefore differs from TI_SL(T, T′) for some T′ (any T′ with π(χ) = 1 and nontrivial Kummer class).
2. If the construction is faithful on the orbit, i.e. Φ(T) ≅_SL Φ(T′) ⟺ T ≅_SL T′ for all T′ ∈ G·T, then φ̄ is injective on C_T, so Kum_{Φ(T)} contains a subgroup isomorphic to (Z/γ)². The Kummer part can be moved into a larger structure but never shrunk or converted into geometric charge.
3. The same holds for mixed queries (Φ(T), Ψ(T′)) with two algebraic constructions: if Φ(T) ≅ Ψ(T) the charge of Ψ(T′) relative to Φ(T) is ψ̄(χ_T(T′))·c_T with c_T independent of T′, so it again factors through ψ̄ and Kum maps into Kum.
4. Consequently, a Turing reduction that only asks SL-questions (or geometric-charge questions) about algebraic constructions of T and T′ whose Kummer parts are trivial computes a function of π(χ_T(T′)) and cannot decide TI_SL on any strongly rigid orbit when γ > 1.

*Proof.* 1. By Theorem 2 the answer is [φ̄(χ) = 1] and φ̄(Kum_T) ⊆ Kum_{Φ(T)} = 1, so φ̄ is constant on Kum_T-cosets, i.e. on geometric classes. Since Kum_T ≅ (Z/γ)² ≠ 1, TI_SL(T, ·) is not constant on the geometric class π = 1. 2. Faithfulness means ker φ̄ = 1. 3. Iso(Φ(T), Ψ(T′)) = Ψ(g_0)·Iso(Φ(T), Ψ(T)). 4. Every answer is a function of the image of χ in Geo_T ≅ F^*. ∎

**Examples (explicit collapse).** T strongly rigid, R any explicit m×m×m tensor.
- Uncoupled sum T ⊕ R, all three sorts special. Aut(T ⊕ R) contains the block scalars (aI_n ⊕ a′I_m, …) with abc = a′b′c′ = 1, so D ⊇ {(a^n a′^m, b^n b′^m, c^n c′^m)}. If gcd(n, m, q − 1) = 1 this contains every triple of product 1: (F^*)^n(F^*)^m = F^* in the cyclic group F^*. Then T ⊕ R ≅_SL T′ ⊕ R ⟺ d_1d_2d_3 = 1. The Kummer information is erased, as Corollary 3.1 predicts.
- Coupled sum with glue forcing a′ = a, b′ = b, c′ = c: D ⊇ {(a^{n+m}, b^{n+m}, c^{n+m}) : abc = 1}. Choosing gcd(n + m, q − 1) = 1 again leaves only the product.
- Adjoining a one-dimensional piece e⊗e⊗e: its own scalars (a′, b′, c′) with a′b′c′ = 1 give D ⊇ all product-one triples. Collapse to the product.
- Kronecker T ⊠ R: φ(d) = (d_1^m, d_2^m, d_3^m) already kills the Kummer classes of order dividing gcd(m, γ).

**Remark (marks are not constructions).** Marking a vector v ∈ V_1 changes the split: for (T, v) the stabiliser is {(1, b, b^{−1})}, S = {(1, y, y^{−1})}, so d_1 becomes geometric and Kum shrinks to Z/γ. But a marked pair (T′, v′) is SL-comparable to (T, v) only if v′ ∈ F^*·g_{0,1}v, and finding such v′ is individualisation, with q^{n−1}-type cost inside the structure-query model (TensorStructureQueriesSeeOnlyDeterminants, Corollary B). Marks therefore convert Kummer into geometric charge only at the price of a pin search.

## 3. Algebraic versus finite-group semi-invariants

**Proposition 4.** Let q = p^k.
1. (Algebraic, Frobenius twists allowed.) Let f be a polynomial on W ⊕ W^{(p)} ⊕ … ⊕ W^{(p^{k−1})}, W = F̄^n⊗F̄^n⊗F̄^n, that is a semi-invariant of the algebraic group GL_n^3 (acting on W^{(p^j)} through g^{(p^j)}) and nonzero somewhere. Put f̃(T) = f(T, T^{(p)}, …). Then there is an integer E with f̃(gT) = π(δ(g))^E f̃(T) for all F-tensors T and g ∈ G(F). So f̃ sees only the geometric part, never Kum_T.
2. (Finite group.) For every character ψ of Q there is a function f_ψ on F-tensors with f_ψ(gT) = ψ(δ(g)) f_ψ(T) for all g ∈ G(F), nonzero on every strongly rigid T. Every such function is a polynomial in the entries of T of degree < q in each variable. When γ > 1 some ψ is nontrivial on Kum_T. The characters of Q are exactly d ↦ ω(d_1^{e_1}d_2^{e_2}d_3^{e_3}) (ω a generator of the character group of F^*) with e_1 ≡ e_2 ≡ e_3 mod (q − 1)/γ.

*Proof.* 1. The character of f is ∏_i det_i^{E_i}, E_i = Σ_j e_{ij}p^j ∈ Z. Elements of Z(F̄) act trivially on each W^{(p^j)} because (abc)^{p^j} = 1. Evaluating at a point where f ≠ 0 gives a^{n(E_1−E_3)} b^{n(E_2−E_3)} = 1 for all a, b ∈ F̄^*, so E_1 = E_2 = E_3 = E. For T over F, (gT)^{(p^j)} = g^{(p^j)}T^{(p^j)}, so f̃(gT) = ∏ det(g_i)^E f̃(T). 2. On each strongly rigid orbit fix a base point T_O and set f_ψ(hT_O) = ψ(δ(h)); this is well defined since hT_O = h′T_O forces h^{−1}h′ ∈ Z and ψ(D_T) = 1. Set f_ψ = 0 elsewhere. Every function F^N → F is a reduced polynomial. The character description: ω(∏ d_i^{e_i}) is trivial on D_T iff ω((a^{e_1}b^{e_2}c^{e_3})^n) = 1 whenever abc = 1, i.e. n(e_1 − e_3) ≡ n(e_2 − e_3) ≡ 0 mod q − 1. ∎

Reading. The invisibility of the Kummer part is a property of *algebraic* semi-invariants, including Frobenius-twisted ones. Over F_q, finite-group semi-invariants with Kummer characters exist in abundance. A same-field coordinate routine that reads the Kummer part must therefore compute such a function that is not the restriction of any algebraic semi-invariant. The Frobenius–Zolotarev sign of the permutation induced by a matrix on F_q^n (the quadratic character of its determinant) is the model example of such a function, and it is exponential-size as a permutation sign.

## 4. The geometric part: what low-degree invariants can and cannot do

**Proposition 5 (degrees; characteristic 0 count).** Let D = dn. The space of SL_n^3-invariants of degree D on n×n×n tensors over Q has dimension equal to the Kronecker coefficient g((d^n), (d^n), (d^n)), and is zero unless n divides D. Such an invariant has character π^d.
1. d = 1: dimension g((1^n),(1^n),(1^n)) = (1/n!)Σ_w sgn(w)³ = 0 for n ≥ 2. There is no invariant of degree n. (Cayley's first hyperdeterminant vanishes identically in odd order; the version with one unsigned index is not invariant.)
2. d = 2: g((2^n)^3) = g((n,n),(n,n),(2^n)), using g(λ, μ, ν) = g(λ′, μ′, ν). By the Garsia–Wallach–Xin–Zabrocki formula, the Kronecker square s_{(n,n)} ∗ s_{(n,n)} is the multiplicity-free sum over partitions with at most four parts, all even or all odd. So the dimension is 1 for n ≤ 4 and 0 for n ≥ 5. Consistency check: Cayley's 2×2×2 hyperdeterminant (degree 4) and the degree-6 invariant of 3×3×3 tensors.
3. Over F̄_p the dimension in each degree is at least the characteristic-0 dimension (reduction of the Z-form of the invariants), and may be larger; we do not determine it.

*Proof.* Schur–Weyl–Cauchy: S^D(V_1⊗V_2⊗V_3) = ⊕ g_{λμν} S_λV_1⊗S_μV_2⊗S_νV_3, and S_λV has a nonzero SL(V)-invariant (then one-dimensional, character det^{|λ|/n}) iff λ = (d^n). 1 and 2 are the stated character computations. 3 is semicontinuity for the invariants of a reductive group scheme over Z on a free module: (M⊗F_p)^G ⊇ M^G⊗F_p. ∎

Consequence. A semi-invariant of degree dn reads π^d, so from it the geometric part is known only modulo the d-th roots of unity in F^*: up to gcd(d, q − 1) values. For n ≥ 5 every nonzero invariant has d ≥ 3. This corrects the remark in the package RigidTensorSpecialLinearCharge (caveat (ii) of its Proposition 3) that Cayley's hyperdeterminant gives a degree-n invariant for even n: for three-tensors no degree-n invariant exists.

**Proposition 6 (the mode-3 obstruction for computable semi-invariants).** Write T by its mode-3 slices A_1, …, A_n and g = (X, Y, C) acting by A_i ↦ Σ_j C_{ij} X A_j Y^T.
1. For any d×d matrices B_1, …, B_n, F_B(T) := det(Σ_i A_i ⊗ B_i) is computable in polynomial time, and F_B(gT) = (det X det Y)^d · F_{C^T B}(T), where (C^T B)_j = Σ_i C_{ij}B_i. The Ivanyos–Qiao–Subrahmanyam algorithm finds, deterministically, d ≤ n − 1 and B with F_B(T) ≠ 0 whenever T is not in the left-right null cone, over sufficiently large fields.
2. Hence, if the mode-3 component C_0 of the hidden transporter were known, PSL would be one determinant ratio: d_1d_2d_3 = det C_0 · (F_B(T′)/F_{C_0^T B}(T))^{1/d} up to d-th roots. Without C_0 the blow-up semi-invariants are not semi-invariants of GL_n^3.
3. There is no nonzero polynomial map x with x(gT) = χ(g)·g_i x(T) into V_i (or into P(V_i)) for any character χ, n ≥ 2, any characteristic. So mode 3 cannot be fixed by single-valued algebraic covariants. Multi-valued ones (rank loci) are empty, positive-dimensional or of superpolynomial size for generic tensors (TorusKernelTensorDeterminants, Proposition 11).

*Proof.* 1. Σ_i (Σ_j C_{ij} X A_j Y^T) ⊗ B_i = (X⊗I)(Σ_j A_j ⊗ (C^TB)_j)(Y^T⊗I), and det(X⊗I_d) = det(X)^d. The algorithmic statement is the cited theorem. 2. Combine 1 with d_3 = det C_0. 3. Evaluate equivariance at z = (a, b, (ab)^{−1}) ∈ Z(F̄), which fixes T: x(T) = χ(z)·a·x(T) (case i = 1). With χ = ∏ det_i^{e_i} this needs a^{n(e_1−e_3)+1} b^{n(e_2−e_3)} = 1 for all a, b, impossible since n ∤ 1. Same for i = 2, 3. ∎

## 5. Combining (1) and (2): the exact conditional statement

**Theorem 7.** Fix q and n with n ≥ 8.
1. If gcd(n, q − 1) = 1 and there is a polynomial-time algorithm GEO that, given strongly rigid T and T′ ∈ G·T, outputs π(χ_T(T′)), then TI_SL ≤ TI on strongly rigid tensors (hence on a 1 − O(q^{−n²+6n+3}) fraction of inputs) by a deterministic reduction with one TI query: answer yes iff T ≅ T′ and GEO(T, T′) = 1. The same holds if GEO is replaced by a polynomial-time evaluable semi-invariant of weight e, gcd(e, q − 1) = 1, nonvanishing on strongly rigid tensors.
2. If gcd(n, q − 1) > 1, then GEO together with a TI oracle and any number of algebraic constructions (Section 2), each question being an SL-question or a GEO-question about constructions whose Kummer part is trivial, does not decide TI_SL on any strongly rigid orbit. The remaining part is exactly SL_1 and SL_2 of Proposition 1 (classes of d_1, d_2 in F^*/(F^*)^n), and any routine for it must be non-algebraic in the sense of Proposition 4 (or pay for pin searches as in the Remark).

*Proof.* 1. Proposition 1.3 with γ = 1 (the Kummer classes are trivial), plus RigidTensorSpecialLinearCharge Proposition 3.3 for the invariant variant. 2. Corollary 3.4 and Proposition 1. ∎

No polynomial-time GEO is known. By Proposition 6 it would have to produce an SL^3-semi-invariant ratio without access to the mode-3 transporter, and by Proposition 5 the available invariants have degree at least 3n once n ≥ 5. So item 1 of Theorem 7 is a conditional reduction, and OQ 1.9 on the rigid core with γ = 1 is equivalent to the existence of GEO with a TI oracle.

## Weakest step

Theorem 2 needs Φ(Aut T) ⊆ Aut Φ(T) as algebraic groups; this uses equivariance over F̄, not only over F. Constructions that are equivariant only for G(F) (e.g. defined through non-polynomial functions of T) are outside the theorem. Proposition 4.2 shows such functions can see the Kummer part, so the hypothesis is necessary. Proposition 5.2 relies on the Garsia–Wallach–Xin–Zabrocki formula as stated in the literature (not re-derived).

## References

- X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, arXiv 2306.03135 (Open Question 1.9).
- A. M. Garsia, N. Wallach, G. Xin, M. Zabrocki, Kronecker coefficients via symmetric functions and constant term identities, Internat. J. Algebra Comput. 22 (2012); A. A. H. Brown, S. van Willigenburg, M. Zabrocki, Expressions for Catalan Kronecker products, Pacific J. Math. 248 (2010).
- G. Ivanyos, Y. Qiao, K. V. Subrahmanyam, Constructive non-commutative rank computation is in deterministic polynomial time, Comput. Complexity 27 (2018); H. Derksen, V. Makam, Polynomial degree bounds for matrix semi-invariants, Adv. Math. 310 (2017).
- P. Bürgisser, A. Garg, R. Oliveira, M. Walter, A. Wigderson, Alternating minimization, scaling algorithms, and the null-cone problem from invariant theory, ITCS 2018 (context: polynomial-time null-cone membership for the tensor action is open).
- S. Lang; J.-P. Serre, Galois cohomology. G. Frobenius, E. Zolotarev (sign of a linear permutation).
- Packages of this repository: RigidTensorSpecialLinearCharge, DeterminantChargeLangDescent, TensorStructureQueriesSeeOnlyDeterminants, TorusKernelTensorDeterminants.
