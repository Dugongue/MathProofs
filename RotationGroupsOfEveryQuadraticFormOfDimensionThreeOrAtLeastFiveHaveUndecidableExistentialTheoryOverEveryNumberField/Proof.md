# Rotation groups of every quadratic form of dimension three or at least five have undecidable existential theory over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field. q is a nondegenerate quadratic form on V = K^n with polar form B. O(q)(K) and SO(q)(K) are computable groups. The *existential theory with constants* of a group G is the set of true sentences ∃x̄ Φ(x̄), with Φ a quantifier-free formula (any Boolean combination of equations and inequations) in words with constants from G. DP(G) is the positive fragment without inequations.

Inputs.

- **(★)** ℤ is Diophantine in every number field K, so H10(K) is Σ⁰₁-complete (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **(Ter)** AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, Theorem 2.2(b) and its proof. For an anisotropic ternary form q_W on a 3-dimensional space W, the involutions of SO(q_W)(K) are exactly the half-turns h_v (v ∈ W ∖ 0, determined by the line Kv). Two involutions h_v ≠ h_p commute iff B(v, p) = 0. The projective plane ℙ(W) with incidence "[v] lies on the polar line of [p]" is therefore interpreted with: points = involutions; equality = equality; incidence = commuting and distinct; non-incidence = an inequation. Hilbert's segment arithmetic on the affine part of a line then gives a many-one reduction H10(K) ≤_m ∃Th(SO(q_W)(K)). Every step uses only these three relations and a finite set of constant involutions.
- **(DL)** UnitDilationLawOverEveryNumberField, Corollary 1.2. DP(SO(q)(K)) is Σ⁰₁-complete for every isotropic q = xy ⊥ q_0 with dim q_0 ∈ {1} ∪ [3, ∞).
- **(Sub)** HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField. H10(R) is Σ⁰₁-hard for every subring R of every number field.
- **(BMP)** E. Bunina, A. Miasnikov, E. Plotkin, *The Diophantine problem in Chevalley groups*, arXiv 2304.06259. For every indecomposable root system Φ of rank > 1 and every commutative unital ring R, DP(G_π(Φ, R)) and D(R) are Karp-equivalent. Statement read in the abstract only.
- **(T3)** TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot, Lemma 1.2 and Theorem 1.3. These give the commutator interpretation of R in B_3(R) with constants a = u_{12}(1) and c = u_{23}(1).

## 1. A transfer lemma: abelian direct factors

**Lemma 1.1.** Let S = SO(q_W)(K), with q_W anisotropic ternary. Let A be an abelian group whose 2-torsion is A[2] = {1, z_1, …, z_s}, a finite set. Put H = A × S. Then H10(K) ≤_m ∃Th(H) with constants.

*Proof.* Let Z := A[2] × {1}, a finite central subgroup of H whose elements are constants. The involutions of H are the elements (a, h) with a² = 1, h² = 1 and (a, h) ≠ 1. Those not in Z are exactly (a, h_v) with a ∈ A[2] and h_v a half-turn. Define:

- Pt(x) :⟺ x² = 1 ∧ x ∉ Z (a conjunction of finitely many inequations x ≠ z);
- Eq(x, x′) :⟺ ⋁_{z ∈ Z} x′ = x z;
- On(x, y) :⟺ x y = y x ∧ ¬Eq(x, y);
- Off(x, y) :⟺ x y ≠ y x ∨ Eq(x, y).

For x = (a, h_v) and y = (a′, h_p): Eq holds iff h_v = h_p, i.e. [v] = [p]. The A-components commute, so x y = y x iff h_v h_p = h_p h_v. By (Ter), On(x, y) iff B(v, p) = 0, and Off is its negation. The relations Pt, Eq, On and Off on H, read modulo Eq, are therefore isomorphic to the relations used in (Ter) on S. Replace each constant involution h of (Ter) by (1, h). Every formula of (Ter) then becomes an existential formula over H with the same truth value. The resulting translation H10(K) ≤_m ∃Th(H) is computable. ∎


## 2. Rotation groups

**Theorem 2.1.** Let K be a number field and q a nondegenerate quadratic form over K with dim q = 3 or dim q ≥ 5. Then the existential theory with constants of SO(q)(K) is Σ⁰₁-complete. If q is anisotropic, the same holds for O(q)(K).

*Proof.* Membership in Σ⁰₁ holds because the groups are computable. For hardness:

*q isotropic (SO(q) only).* Write q = xy ⊥ q_0, with dim q_0 = n − 2 ∈ {1} ∪ [3, ∞). (DL) gives DP(SO(q)(K)) Σ⁰₁-complete, hence also the existential theory. We claim O(q) only for anisotropic q.

*q anisotropic, n = 3.* This is (Ter) for SO(q). For O(q) = SO(q) × {±1}, apply Lemma 1.1 with A = {±1}.

*q anisotropic, n ≥ 5.* Choose a 3-dimensional subspace W ⊆ V. Then q|_W is anisotropic, and U := W^⊥ has dimension m = n − 3 ≥ 2, also anisotropic. For f ∈ O(q|_U)(K) write f̂ := f ⊕ id_W ∈ O(q)(K). If f ∈ SO(q|_U), then f̂ ∈ SO(q).

Case m ≥ 3. SO(q|_U) is a connected reductive K-group, so SO(q|_U)(K) is Zariski dense in it (K is infinite). It acts absolutely irreducibly on U ⊗ K̄, because the standard representation of SO_m is irreducible for m ≥ 3. By Burnside, the K̄-span of SO(q|_U)(K̄) is End(U ⊗ K̄). A Zariski-dense subset spans the same (Zariski-closed) linear subspace. So the K-span of SO(q|_U)(K) is End_K(U). Choose a finite F ⊆ SO(q|_U)(K) spanning End_K(U), and put F̂ = {f̂ : f ∈ F}, a finite set of constants.

Let g ∈ O(q)(K) commute with every f̂.
- The common fixed space of F̂ is Fix_U(F) ⊕ W. If f u = u for all f ∈ F, then T u ∈ K u for every T in the span End_K(U), which forces u = 0. So the fixed space is W. g preserves W, hence U = W^⊥.
- g|_U commutes with F, hence with End_K(U), so g|_U = ε·1_U with ε ∈ K ∩ {±1}.

Therefore C_{O(q)}(F̂) = {±1_U} × O(q|_W) and C_{SO(q)}(F̂) = {(ε, b) : ε^m det b = 1}.
- If m is even, the latter is {±1_U} × SO(q|_W).
- If m is odd, it is {(det b, b)} ≅ O(q|_W) ≅ SO(q|_W) × {±1}.

In every case the centraliser has the form A × SO(q|_W) with A abelian and A[2] finite: A = {±1}, or {±1}², for O(q).

Case m = 2. Choose ρ ∈ SO(q|_U)(K) with ρ ≠ ±1. Such ρ exist: SO(q|_U) is the norm-one torus of a quadratic field, which has infinitely many K-points. A nonidentity rotation of an anisotropic plane fixes no nonzero vector. Reflections r ∈ O(q|_U) ∖ SO satisfy r ρ r^{-1} = ρ^{-1} ≠ ρ, since ρ² = 1 only for ρ = ±1. So C_{O(q|_U)}(ρ) = SO(q|_U) =: T. As before, g ∈ C(ρ̂) preserves W = Fix(ρ̂) and U. Hence C_{SO(q)}(ρ̂) = T × SO(q|_W) and C_{O(q)}(ρ̂) = T × O(q|_W) = (T × {±1}) × SO(q|_W). In T the 2-torsion is {±1_U}.

In all cases H := C(F̂) (resp. C(ρ̂)) is a subgroup of SO(q)(K) (resp. O(q)(K)) defined by finitely many equations with constants. It is isomorphic to A × SO(q|_W)(K) with A abelian and A[2] finite and computable. Restricting all variables of Lemma 1.1 to H (adding the equations x f̂ = f̂ x) gives H10(K) ≤_m ∃Th(SO(q)(K)), and likewise for O(q)(K). (★) makes H10(K) Σ⁰₁-complete. ∎

Precisely, the theorem as proved states:
- ∃Th(SO(q)(K)) is Σ⁰₁-complete for every q with dim q = 3 or dim q ≥ 5;
- ∃Th(O(q)(K)) is Σ⁰₁-complete for every anisotropic q of dimension 3 or ≥ 5.

**Examples.** For K = ℚ: the rational rotation groups SO(n)(ℚ) = SO(x_1² + ⋯ + x_n²)(ℚ) and O(n)(ℚ) have undecidable existential theory for n = 3 and every n ≥ 5. For a number field with a real place, the same holds for every form definite at that place. Over a totally imaginary K every form of dimension ≥ 5 is isotropic, and (DL) gives DP itself.

**Remark 2.2 (dimension 4).** For n = 4 anisotropic, a 3-dimensional W has a one-dimensional complement U. No element of SO(q) of the form f ⊕ id_W with f ≠ 1 exists, and the method fails. SO(q) is then isogenous to a group built from norm-one groups SL_1 of quaternion algebras (over K or a quadratic extension). This is the same obstruction as for SL_1(D) (§4).

**Remark 2.3 (equations only).** Lemma 1.1 needs inequations for Pt and Off. DP(SO(q)(K)) for anisotropic q remains reduced to one positive definition of "non-incident", exactly as in (Ter), Corollary 3.1.

## 3. Triangular and Chevalley groups over every subring

**Theorem 3.1.** For every number field K, every subring R ⊆ K and every n ≥ 3, DP(B_n(R)) is Σ⁰₁-hard (Σ⁰₁-complete when R is computable). Here B_n(R) is the group of invertible upper triangular matrices over R.

*Proof.* Let t = diag(1, 1, 1, −1, …, −1) ∈ B_n(R). Since 1 ≠ −1, g t = t g iff g_{ij}(t_j − t_i) = 0 for all i, j, iff g_{ij} = 0 for i ≤ 3 < j. So C(t) = B_3(R) × B_{n−3}(R), block diagonal. Embed a = u_{12}(1) and c = u_{23}(1) in the first block. For x = (x_3, x′) ∈ C(t), the commutators with a and c are ([x_3, a_3], 1) and ([x_3, c_3], 1).

Use the formulas of (T3), Theorem 1.3, adding the equation x t = t x for every auxiliary variable:
- the domain Z_0 = {z : ∃x (xt = tx ∧ [x, a] = 1 ∧ z = [x, c] ∧ [z, a] = 1 ∧ [z, c] = 1)} = u_{13}(R) × {1};
- addition is the group product;
- z_3 = z_1 ⊙ z_2 :⟺ z_3 ∈ Z_0 ∧ ∃x, y (xt = tx ∧ yt = ty ∧ [x, a] = 1 ∧ [y, c] = 1 ∧ [x, c] = z_1 ∧ [a, y] = z_2 ∧ [x, y] = z_3).

In the last formula [x, y] = ([x_3, y_3], [x′, y′]). The condition z_3 ∈ Z_0 forces [x′, y′] = 1, and the first block is (T3), Lemma 1.2(iii). Completeness: take x′ = y′ = 1. So H10(R) ≤_m DP(B_n(R)), and (Sub) applies. ∎

**Corollary 3.2.** For every subring R of every number field and every Chevalley group G_π(Φ, R) with Φ indecomposable of rank ≥ 2 (SL_n, n ≥ 3; Sp_{2n}, n ≥ 2; Spin, G_2, F_4, E_6, E_7, E_8), DP(G_π(Φ, R)) is Σ⁰₁-hard, and Σ⁰₁-complete for computable R. In particular this holds over O_{K,S} for every S, finite or infinite, and over every intermediate ring.

*Proof.* (BMP) and (Sub). ∎

For R = O_K this already followed from (BMP) with Koymans–Pagano. For R = K it follows from (DL). The new cases are the subrings R with infinitely many inverted primes, whose H10 was settled only by (Sub).

## 4. What remains open in this direction

1. **SL_1(D)(K) for a quaternion division algebra D.** The plane interpretation needs, for points [v] and poles [p], a group-word test of B(v, p) = 0 among norm-one elements. Points can be represented by maximal tori: g ∈ SL_1(D) noncentral determines [v] (its pure part), and g, g′ represent the same point iff g g′ = g′ g. But the natural orthogonality test (an element inverting the torus of v and centralising that of p) requires q(p) ∈ K^{×2}. We found no test valid for all square classes. OPEN. This also blocks anisotropic SO(q), dim q = 4.
2. **Full Bianchi groups SL_2(O_K)**, K imaginary quadratic. Torsion-free congruence subgroups are decidable (Dahmani), but the full group has torsion. OPEN.
3. **Sol lattices Aff(O_K)** with O_K^× infinite. These are at least as hard as linear unit equations, which are decidable by Baker. Equations mixing exponents multiplicatively are not covered. OPEN.
4. **U_n(R), n ≥ 4.** The block trick needs a diagonal unit and fails in the unipotent group. Undecidability is expected from (BMP)-type double-centraliser arguments. Not written here.
5. **DP proper** (no inequations) for anisotropic SO(q).

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. E. Bunina, A. Miasnikov, E. Plotkin, arXiv 2304.06259. F. Dahmani, Israel J. Math. 173 (2009). A. Borel, Linear Algebraic Groups, 18.3 (density of rational points). W. Burnside (irreducible matrix algebras). E. Artin, Geometric Algebra (1957). P. Koymans, C. Pagano (2025). Companion packages: AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, UnitDilationLawOverEveryNumberField, TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField.
