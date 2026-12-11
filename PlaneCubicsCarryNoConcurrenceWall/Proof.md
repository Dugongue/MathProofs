# Proofs

## 0. Conventions

A *scheme* S consists of points 1, …, N and declared lines, which are subsets of the points. S is a *linear space*: two declared lines share at most one point. If it is not, S is trivially unrealisable. A *faithful realisation* in P²(K) assigns distinct points p_i and distinct lines ℓ_j with p_i ∈ ℓ_j iff i is declared on line j. Collinearities among points that are not declared on a common line are allowed. This is the convention of DesarguesForcingAndTheConcurrenceWallAtThree, where faithfulness constrains declared lines only.

Fix a plane cubic Γ over an infinite field K. The problem CUB_Γ is: given S, is there a faithful realisation with every p_i ∈ Γ^{sm}(K)?

For a Weierstrass cubic E: y²z + a₁xyz + a₃yz² = x³ + a₂x²z + a₄xz² + a₆z³ (smooth), the origin O = (0 : 1 : 0) is a flex. E(K) carries the chord–tangent group law.

conj-Th_∃⁰(A) is the set of true sentences ∃x̄ (⋀ equations ∧ ⋀ inequations) in the language (+, −, 0) of an abelian group A. This is the notation of MenelausFramesAndTheAbelianRow.

## 1. Smooth cubics: the Abel reduction

**Lemma 1.1** (chord–tangent law; classical, e.g. Silverman, AEC III.2, cited by name). Let P, Q, R ∈ E(K) be distinct. They are collinear iff P + Q + R = O. A line not contained in E meets E in at most three points.

**Theorem 1.** A scheme S is realisable on E(K) iff both of the following hold:
- (i) every declared line has at most three points;
- (ii) the sentence φ_S holds in E(K). Here φ_S says: there are x₁, …, x_N, pairwise distinct, with x_a + x_b + x_c = 0 for every declared line {a, b, c}, and x_a + x_b + x_c ≠ 0 for every declared line {a, b} with exactly two points and every c ∉ {a, b}.

The map S ↦ φ_S is computable in time O(N³).

*Proof.* (⇒) Lines are not components of E, so by Lemma 1.1 a declared line contains at most three realised points of E. On a declared three-point line the three distinct realised points sum to O. Let {a, b} be a declared two-point line and c another point. If x_a + x_b + x_c = O, then x_c lies on the line through x_a and x_b by Lemma 1.1. That line is ℓ_{ab}, and faithfulness forbids x_c on it.

(⇐) Take x̄ witnessing φ_S, and set p_i = x_i.
- For a declared line with three points, let ℓ be the line through them. It exists by Lemma 1.1. It meets E exactly in those three points, so no other p_d lies on it.
- For a declared line {a, b}, let ℓ be the line through p_a and p_b. A third point p_c lies on ℓ only if x_a + x_b + x_c = O, which is excluded.
- For a declared line with at most one point, choose a line through that point (or any line) that misses the other N − 1 points and differs from the finitely many lines already chosen. The pencil through a point is P¹(K), which is infinite.

Each realised line then contains exactly its declared points. So two declared lines with equal realisations would have equal point sets. For lines with ≥ 2 points that contradicts the linear-space condition, and lines with ≤ 1 point were chosen distinct. ∎

So CUB_E ≤_m conj-Th_∃⁰(E(K)), uniformly in E and in polynomial time. The sentences φ_S use only 3-term sums.

## 2. Reading out the Mordell–Weil group

**Lemma 2.1** (generic projection). Let A = T ⊕ ℤ^r with T finite and r ≥ 1, and let φ be a conjunctive existential sentence of abelian groups. Then A ⊨ φ iff T ⊕ ℤ ⊨ φ.

*Proof.* T ⊕ ℤ embeds in A, and existential sentences go up. Conversely, take a witness x̄ in A. It involves finitely many elements, and the inequations require finitely many integer linear forms f_j(x̄) to be nonzero. Each nonzero element of A has the form (t, v) with t ≠ 0 or v ≠ 0. Choose a linear functional λ: ℤ^r → ℤ that is nonzero on the finitely many nonzero v-components that occur; λ exists because a lattice is not a finite union of hyperplanes. Then id_T ⊕ λ: A → T ⊕ ℤ is a homomorphism. It preserves the equations and keeps every f_j(x̄) nonzero. ∎

This is also Theorem 2.1(b) of MenelausFramesAndTheAbelianRow, whose residual torsion system depends only on T.

**Theorem 2.** Let E(K) ≅ T ⊕ ℤ^r be finitely generated. Whether S is realisable on E(K) depends only on the isomorphism type of T and on whether r > 0. Given T and [r > 0], it is decidable:
- if r = 0, by finite search in T^N;
- if r > 0, by Theorem 2.1(b) of MenelausFramesAndTheAbelianRow. That procedure computes J, the set of inequations forced by the ℚ-row space of the equation matrix, by linear algebra, and then searches T^N for a residual solution.

For fixed E the problem is in NP: guess the torsion components. It is in P when T = 0, and when T = ℤ/2, where the residual system is 𝔽₂-affine because "≠ 0" in ℤ/2 means "= 1".

*Proof.* Theorem 1 and Lemma 2.1. ∎

**Corollary 2.2 (no wall on a cubic).** Let K be a number field, a global function field, or ℂ(t) with E non-constant. For each fixed elliptic curve E over K, CUB_E is decidable, with no bound on point-degree or on the number of points. By contrast, in P²(ℚ) schemes of point-degree 3 are equivalent to Th_∃⁰(ℚ). That is undecidable, because ℤ is Diophantine in ℚ (Bhargava–Burungale), as in DesarguesForcingAndTheConcurrenceWallAtThree, Theorem B. So the concurrence wall is a property of the free plane, not of incidence degree.

*Proof.* E(K) is finitely generated (Mordell–Weil, Lang–Néron). For a fixed E, the pair (T, [r > 0]) is a fixed finite datum, so the decision procedure of Theorem 2 exists. (It may not be uniformly computable from E; see §3.) ∎

**Non-finitely-generated groups.** E(ℂ) ≅ (ℝ/ℤ)² as an abstract group for every E. So CUB_E over ℂ does not depend on E, and it is decidable: the first-order theory of an abelian group with computable Szmielew invariants is decidable (Szmielew, cited by name), and (ℝ/ℤ)² has computable invariants (divisible, torsion (ℚ/ℤ)², infinite torsion-free rank). The same holds over ℝ (E(ℝ) ≅ ℝ/ℤ or ℝ/ℤ × ℤ/2, by the number of real components), over ℚ̄ (E(ℚ̄) ≡ E(ℂ) elementarily, with the same Szmielew invariants), and over finite extensions of ℚ_p (E(k) ≅ ℤ_p^{[k:ℚ_p]} ⊕ T with T finite).

## 3. Uniformity over ℚ: the rank bit

Let POS = {E/ℚ : rank E(ℚ) > 0}, a Σ⁰₁ set, and CUB_ℚ = {(E, S) : S realisable on E(ℚ)}.

**The scheme S\*.** Points are labelled by I = {±1, …, ±9}. The declared lines are all 3-subsets {a, b, c} ⊂ I with a + b + c = 0. Two such triples share at most one label, since two labels determine the third, so S\* is a linear space. It has 18 points and no declared lines with fewer than three points.

**Theorem 3.** CUB_ℚ ≤_tt POS with one query, and POS ≤_m CUB_ℚ via E ↦ (E, S\*). Hence CUB_ℚ ≡_T POS.

*Proof.* (POS ≤_m CUB_ℚ.) Here φ_{S\*} asks for 18 distinct points of E(ℚ) with x_a + x_b + x_c = O on the triples. If P has infinite order, x_a = aP works. If rank E(ℚ) = 0, then E(ℚ) = T has at most 16 elements (Mazur, cited by name), so 18 distinct points do not exist.

(CUB_ℚ ≤_tt POS.) T = E(ℚ)_tors is computable, by reduction modulo two primes of good reduction and Nagell–Lutz. Decide T ⊨ φ_S and T ⊕ ℤ ⊨ φ_S by Theorem 2. Answer [T ⊨ φ_S] ∨ ([E ∈ POS] ∧ [T ⊕ ℤ ⊨ φ_S]). This is correct by Lemma 2.1. ∎

**Corollary 3.1 (where CUB_ℚ is decided).** One algorithm is always correct when it halts. It halts on every E such that rank E(ℚ) = 0 implies L(E, 1) ≠ 0. That implication is the rank-0 case of the Birch–Swinnerton-Dyer conjecture, a named hypothesis and not assumed here. In particular the algorithm halts on every E with rank > 0 and on every E with L(E, 1) ≠ 0.

*Proof.* Dovetail two searches:
- (a) search for P ∈ E(ℚ) with nP ≠ O for 1 ≤ n ≤ 12; such a P has infinite order, by Mazur's bound on torsion orders;
- (b) compute L(E, 1) to increasing certified precision, and stop once 0 is excluded.

If (b) stops, then L(E, 1) ≠ 0 implies rank 0. This uses Gross–Zagier and Kolyvagin together with modularity (Wiles, Breuil–Conrad–Diamond–Taylor), all cited by name. ∎

**Corollary 3.2 (function fields).** Over K = F_q(t), and over every global function field, CUB_K ≡_T {E : rank E(K) > 0}. With 18 replaced by any number exceeding the computable torsion bound for K, POS_K is decidable on the locus where Ш(E) is finite, equivalently where the Tate conjecture T¹ holds for the elliptic surface (CurveLayerOverGlobalFunctionFields, Theorem 2). This locus includes rational and K3 elliptic surfaces and Ulmer's curves. Over ℂ(t), for non-constant E, rank E(ℂ(t)) = ρ − 2 − Σ(m_v − 1), so POS reduces to Picard numbers. It is decided unconditionally for χ ≤ 2 (HilbertTenthForCurvesOverCtAndPicardNumbers).

*Proof.* The same two reductions. Torsion of E(K) is computable and bounded, so the analogue of S\* with more points than the bound separates rank 0 from rank > 0. ∎

## 4. Singular and reducible cubics: the abelian row is the cubic row

**Proposition 4.1.** Let Γ be a reduced plane cubic over an infinite field K, and let G be the group of Γ^{sm}(K) given by the chord–tangent construction with a flex base point when Γ is irreducible.
- Γ nodal with split tangents: G ≅ K^×.
- Γ nodal with non-split tangents: G ≅ the norm-one torus of the quadratic extension.
- Γ cuspidal: G ≅ K⁺.

In each case, three distinct smooth points are collinear iff they sum to 0 (Silverman, AEC III.2.5, cited by name). Theorem 1 holds verbatim with E(K) replaced by G. So:
- CUB_Γ for cuspidal Γ ≤_m conj-Th_∃⁰(K⁺), which is in P (MenelausFramesAndTheAbelianRow, Cor 2.2);
- CUB_Γ for split nodal Γ ≤_m conj-Th_∃⁰(K^×), which is in P when μ(K) = {±1} or 1, and in NP when μ(K) is finite (ibid., Cor 2.3; upper bounds only, since cubic schemes use only 3-term relations).

For reducible Γ, the Menelaus schemes of MenelausFramesAndTheAbelianRow are schemes supported on a triangle, and its additive frames are schemes supported on three concurrent lines.

*Proof.* The group laws are the cited ones. The proof of Theorem 1 uses only "a line not in Γ meets Γ^{sm} in ≤ 3 points, and three distinct smooth points are collinear iff they sum to 0", together with infinitude of the pencils. Both hold for irreducible singular cubics. ∎

**Reading.** Every reduced plane cubic Γ carries an abelian group on Γ^{sm} in which collinearity is linear. Schemes confined to Γ are linear algebra over that group, for every point-degree. The four rows are:
- smooth: E(K), where the one new input is the rank bit;
- nodal: K^× or a torus;
- cuspidal: K⁺;
- reducible: Menelaus and additive frames.

The Desargues wall at point-degree 3 requires points off every cubic, so that the field multiplication can interact with addition (AGL₁, von Staudt).

## 5. Self-check

- *Faithfulness and tangency.* A declared two-point line {a, b} realised as the tangent at p_a satisfies 2x_a + x_b = 0. This is allowed: the line contains no other declared point, and the inequations x_a + x_b + x_c ≠ 0 range over c ∉ {a, b}. Faithfulness says nothing about tangency.
- *Mazur's 16.* The largest torsion subgroup over ℚ is ℤ/2 × ℤ/8, of order 16 < 18. ✓
- *S\* and undeclared collinearities.* With x_a = aP and P of infinite order, are there extra collinear triples? Only if a + b + c = 0, and all such triples are declared. Undeclared collinearities would be allowed anyway.
- *Uniformity caveat.* Corollary 2.2 is non-uniform: for fixed E the bit [r > 0] is a constant. Theorem 3 shows that uniformity is exactly as hard as rank positivity.
