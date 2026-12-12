# Proofs

Status: informal, not independently audited.

## 0. Conventions and inputs

(W_e) is a standard numbering of the c.e. subsets of ℕ, K = {n : n ∈ W_n}, U = {(e, n) : n ∈ W_e}. K is m-complete, so there is a computable f with (e, n) ∈ U ⟺ f(e, n) ∈ K.

F_n is free on x_1, …, x_n. Aut⁺(F_2) is the kernel of Aut(F_2) → GL_2(ℤ) → {±1} (determinant of the action on F_2^ab); it has index 2. "Free generation" of a tuple (g_1, …, g_m) in a group Ω means that the evaluation map F_m → Ω, y_i ↦ g_i, is injective.

Inputs, used as stated:

- **[DFG]** Dyer–Formanek–Grossman, *On the linearity of automorphism groups of free groups*, Arch. Math. 38 (1982): B_4/Z(B_4) ≅ Aut⁺(F_2), where Z(B_4) = ⟨Δ²⟩. Cited, not re-derived; the isomorphism is also recorded by Bardakov, arXiv math/0301247.
- **[Kaz 1.5]** Kazachkov, arXiv 2611.37215, Theorem 1.5, in the form reproved by Yang–Zhang, arXiv 2612.10525, Proposition 3.2: a fixed finitely generated free subgroup H_0 = ⟨h_1, …, h_s⟩ ≤ A(C_5) and computable words x_n ∈ A(C_5) with x_n ∈ H_0 ⟺ n ∈ K.
- **[YZ 3.3]** Yang–Zhang, Lemma 3.3: if H_0 ≤ G is free on h_1, …, h_s and B = ⟨t, u | [t, u]⟩, then in G * B the tuple (h_1, …, h_s, t, x u x^{−1}) is a free basis of the group it generates if x ∉ H_0, and generates H_0 * B if x ∈ H_0.
- **[Braid]** FreeGenerationOfBraidsAndTheFourStrandWall, Lemmas 1.1–1.3: an injective homomorphism φ: A(C_5) → PB_4 given by fixed braid words, with φ(A(C_5)) ∩ ⟨Δ²⟩ = 1; and G * ℤ² ≤ A(C_5) for G = A(C_5), by fixed words.

## 1. The pentagon group in Aut(F_2)

**Lemma 2.** There is an injective homomorphism ψ: A(C_5) * ℤ² → Aut⁺(F_2) ≤ Aut(F_2), given on generators by fixed automorphisms. In particular every element ψ(w) can be computed from the word w.

*Proof.* By [Braid] Lemma 1.3 there is an injective homomorphism ι: A(C_5) * ℤ² → A(C_5) given by fixed words, and by [Braid] Lemma 1.1 the composite φ ∘ ι is injective into B_4 with image Γ′ ⊆ Γ = φ(A(C_5)). Let q: B_4 → B_4/⟨Δ²⟩ be the quotient. Its kernel meets Γ trivially, so q is injective on Γ ⊇ Γ′. Compose with the isomorphism of [DFG]. The composite ψ = DFG ∘ q ∘ φ ∘ ι is an injective homomorphism. A homomorphism from a finitely generated group is determined by the images of finitely many generators, which are finitely many fixed automorphisms of F_2 (each given by the images of x_1, x_2); so ψ(w) is computable from w by composing these. ∎

**Lemma 3.** (a) For n ≥ 2, extending α ∈ Aut(F_2) by x_j ↦ x_j (j ≥ 3) gives an injective homomorphism Aut(F_2) → Aut(F_n).
(b) For n ≥ 3, the composite Aut(F_2) → Aut(F_n) → Out(F_n) is injective.

*Proof.* (a) Clear: the extension α̂ is an automorphism with inverse the extension of α^{−1}, and α̂ restricts to α on ⟨x_1, x_2⟩.
(b) Suppose α̂ is inner, α̂(y) = w y w^{−1} for all y ∈ F_n. Then x_3 = α̂(x_3) = w x_3 w^{−1}, so w commutes with x_3 and w = x_3^k (centralisers in free groups are cyclic and x_3 is primitive). Then α(x_1) = α̂(x_1) = x_3^k x_1 x_3^{−k}. The right side is a reduced word, and it lies in ⟨x_1, x_2⟩ only if k = 0. So w = 1, α̂ = id and α = id. ∎

## 2. Theorem A

**Theorem A.** Put H = ψ(H_0) ≤ Aut(F_2) (with H_0 ≤ A(C_5) ≤ A(C_5) * ℤ² as in [Kaz 1.5]) and φ_{e,n} = ψ(x_{f(e,n)}). Then H is a fixed free subgroup of rank s and φ_{e,n} ∈ H ⟺ n ∈ W_e. The images of H and φ_{e,n} under Lemma 3 give the same statement in Aut(F_n), n ≥ 2, and in Out(F_n), n ≥ 3.

*Proof.* ψ is injective, so φ_{e,n} ∈ H ⟺ x_{f(e,n)} ∈ H_0 ⟺ f(e, n) ∈ K ⟺ n ∈ W_e. Under an injective homomorphism χ (Lemma 3), χ(g) ∈ χ(H) ⟺ g ∈ H. Membership is c.e. in each of these groups (enumerate products of generators of the subgroup and use the solvable word problem: Aut(F_n) and Out(F_n) have solvable word problem, the latter by Whitehead's algorithm or by the residual finiteness of Out(F_n), Grossman). So the problem is Σ⁰₁-complete. ∎

**Theorem A′ (decidable side).** Aut(F_0) and Out(F_0) are trivial, Aut(F_1) = Out(F_1) ≅ ℤ/2 is finite, and Out(F_2) ≅ GL_2(ℤ) (Nielsen) is virtually free. Every virtually free group G with an explicit free normal subgroup F′ of finite index has decidable subgroup membership.

*Proof of the last sentence.* Let H = ⟨g_1, …, g_k⟩ and g ∈ G. The image of H in the finite group G/F′ is computable, and so is a Schreier generating set for H ∩ F′ (Reidemeister–Schreier relative to the finite action of H on the cosets of H ∩ F′, which is the action on the image of H in G/F′) together with coset representatives t_1, …, t_m of H ∩ F′ in H. Then g ∈ H iff g t_i^{−1} ∈ H ∩ F′ for some i with g t_i^{−1} ∈ F′, and membership in the finitely generated subgroup H ∩ F′ of the free group F′ is decided by Stallings folding. For GL_2(ℤ) take F′ = Γ(3) ∩ SL_2(ℤ), the kernel of reduction modulo 3, which is free of rank 3 and normal of finite index in GL_2(ℤ). ∎

## 3. Theorem B

**Theorem B.** Let m = s + 2. There are fixed g_1, …, g_{m−1} ∈ Aut⁺(F_2), a fixed u′ ∈ Aut⁺(F_2) and computable y_n ∈ Aut⁺(F_2) such that with g_m(n) = y_n u′ y_n^{−1}:
- n ∉ K ⇒ (g_1, …, g_{m−1}, g_m(n)) is a free basis of a free group of rank m;
- n ∈ K ⇒ ⟨g_1, …, g_m(n)⟩ ≅ F_s * ℤ², which is not free.

Hence free generation of tuples is co-c.e.-complete in Aut(F_n), n ≥ 2, and in Out(F_n), n ≥ 3 (and abstract freeness of the generated group is co-c.e.-hard). It is decidable in Out(F_2) and trivially in Aut(F_1), Out(F_1).

*Proof.* Inside A(C_5) * ℤ² = G * ⟨t, u⟩, [YZ 3.3] with x = x_n gives the two behaviours of (h_1, …, h_s, t, x_n u x_n^{−1}). Apply ψ (Lemma 2): g_i = ψ(h_i) for i ≤ s, g_{s+1} = ψ(t), u′ = ψ(u), y_n = ψ(x_n). An injective homomorphism preserves both "the evaluation map is injective" and the isomorphism type of the generated subgroup. In the case n ∈ K the group contains ℤ², and abelian subgroups of free groups are cyclic. Transport to Aut(F_n), Out(F_n) by Lemma 3. The complement of free generation is c.e. (enumerate nontrivial reduced words, test with the word problem). Hardness: n ↦ tuple is a computable reduction from the complement of K.

Decidable side for Out(F_2) ≅ GL_2(ℤ): the argument of Theorem B(1), Step 3, of the braid package applies to any group with a computable free normal subgroup F′ of finite index d: with F″ = ker(F_m → G → G/F′), ev is injective iff ev|F″ is (if k ≠ 1 is in ker ev then k^d ∈ F″ ∖ {1} and k^d ∈ ker ev); and ev|F″ is injective iff the images of a Schreier basis of F″ freely generate in F′, which Stallings folding decides. ∎

## 4. Corollary C

R_e = {n : φ_{e,n} ∈ H} = W_e by Theorem A. The index-set statements are the classical ones for the c.e. sets (Rice; Soare, *Recursively enumerable sets and degrees*, chapter IV), transported along the identity, exactly as in FixedObjectUniversalityForDecisionProblems, Corollary 2.2. ∎

## 5. Proposition D (equations versus membership)

Call a group Ω with constants *programmable by equations* if there are a positive-existential formula φ(y, z) in the language of groups with constants from Ω and a computable injective port ν: ℕ → Ω with Ω ⊨ φ(ν(e), ν(n)) ⟺ n ∈ W_e (the level L3 of LocalityAndTheFixedObjectHierarchy).

**Proposition D.** (1) If the positive-existential theory of Ω with constants is decidable, then Ω is not programmable by equations, for any port.
(2) This applies to every right-angled Artin group (Diekert–Muscholl, *Solvability of equations in graph groups is decidable*, Internat. J. Algebra Comput. 16 (2006); cited by name, not opened) and every hyperbolic group (Dahmani–Guirardel, *Foliations for solving equations in groups: free, virtually free, and hyperbolic groups*, J. Topology 3 (2010); cited by name, not opened). Disjunctions of systems are allowed in a positive-existential formula and are handled one disjunct at a time.
(3) Nevertheless A(Γ) for Γ containing an induced cycle of length ≥ 4 has a programmable fixed subgroup (Mikhailova for C_4; Kazachkov, arXiv 2611.37215, for an induced C_n with n ≥ 5, as stated in its abstract), and so do suitable hyperbolic groups (Rips, *Subgroups of small cancellation groups*, Bull. LMS 14 (1982): a hyperbolic group with a finitely generated subgroup of undecidable membership, obtained from a finitely presented group with undecidable word problem; taking that group with word problem m-equivalent to K gives the programmable form).

*Proof.* (1) If φ(ν(e), ν(n)) were equivalent to n ∈ W_e, then deciding the sentence φ(ν(e), ν(n)) (a positive-existential sentence with constants ν(e), ν(n) and those of φ) would decide U. (2) is the cited decidability. (3) For C_4, Mikhailova's subgroup L ≤ F_2 × F_2 attached to a finitely presented group Q with generators a, b and word problem m-equivalent to K satisfies (w, 1) ∈ L ⟺ w =_Q 1. For an induced C_n with n ≥ 5 the fixed subgroup is the one Kazachkov constructs (stated in the abstract of arXiv 2611.37215; for n = 5 it is [Kaz 1.5]); A(C_n) ≤ A(Γ) because induced subgraphs give subgroups. In each case compose with the m-reduction f of §0. ∎

So in these groups the existential layer is tame and the membership layer is universal: the two notions of fixed-object universality separate.
