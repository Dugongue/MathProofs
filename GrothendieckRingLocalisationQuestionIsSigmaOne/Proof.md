# Proofs

## 0. Hypotheses and rules

**Notation.** K₀(Var_k) is the Grothendieck ring of varieties, and 𝕃 = [𝔸¹].

**Witness pairs (proved in D. Ganz, Hexagon 2612.01162).** Let k be a field of characteristic 0, A an abelian variety over k with End_k(A) a maximal order 𝒪 of class number ≥ 2 in a definite quaternion algebra over ℚ, and I a non-principal right ideal. Put A_I = I ⊗_𝒪 A and x = [A_I] − [A]. Then:
- A_I × A ≅ A × A ≅ A_I × A_I;
- x² = 0;
- x ∉ 𝕃·K₀(Var_k).

The same paper gives a *persistent* witness: a pair over a number field F whose x stays nonzero after every field extension. We fix such a pair and regard it over ℚ̄ ⊃ F.

**The hypotheses, stated exactly.**
- **LE(k)**: ∃ n ≥ 0 with x𝕃ⁿ = 0 in K₀(Var_k).
- **LOC(k)**: K₀(Var_k)[𝕃⁻¹] is reduced.
- **DEC_SB**: there is an algorithm that decides, for explicit connected smooth projective X, Y over ℚ̄, whether X × ℙ^a is birational to Y × ℙ^b for some a, b.

**Rules used.**
- (R1) Effective commutative algebra over explicit fields, as in the companion package VeryGeneralStableRationalityAndKimuraAreSigmaOne, Section 0.
- (R6) Σ⁰₁-completeness of Robinson arithmetic.
- (LL) Larsen–Lunts, in the form of Nicaise–Shinder Thm 2.4.2 (from Bittner's presentation), valid over every field of characteristic 0. There is a surjective group homomorphism sb : K₀(Var_k) → ℤ^{(SB_k)} with kernel (𝕃), and sb[Y] = SB(Y) for connected smooth projective Y.
- (CR) Constructive resolution of singularities and embedded resolution in characteristic 0: Villamayor; Bierstone–Milman; Encinas–Villamayor. Given explicit equations, these algorithms output the blow-up centres and the resulting smooth varieties and SNC divisors.

## 1. Injectivity under extension of algebraically closed fields

**Proposition 1.** Let Ω ⊂ Ω′ be algebraically closed of characteristic 0. Then K₀(Var_Ω) → K₀(Var_Ω′) is injective.

*Proof.* Let ξ ∈ K₀(Var_Ω) map to 0. Write ξ = Σ a_i[X_i] − Σ b_j[Y_j] with varieties over Ω.

Vanishing over Ω′ means the following identity holds in the free abelian group on isomorphism classes of Ω′-varieties:

Σ a_i⟨X_{i,Ω′}⟩ − Σ b_j⟨Y_{j,Ω′}⟩ = Σ_l n_l(⟨V_l⟩ − ⟨Z_l⟩ − ⟨V_l ∖ Z_l⟩).

Here Z_l ⊂ V_l are closed. Such an identity in the free group is witnessed by a finite matching of symbols, that is, by finitely many isomorphisms between the varieties named on the two sides.

All the V_l, Z_l and matching isomorphisms are defined over a finitely generated Ω-algebra R ⊂ Ω′. Spread them out over Spec R. Shrink Spec R to a dense open U on which:
- closed immersions stay closed immersions, with the complements as given;
- the matching isomorphisms remain isomorphisms fibrewise.

This is possible by generic flatness and openness of the isomorphism locus for a morphism with a given inverse.

Pick s ∈ U(Ω), which exists by the Nullstellensatz. The X_i and Y_j are constant over U. So specializing at s gives the same identity in the free group on Ω-varieties, with X_i and Y_j unchanged. Hence ξ = 0. ∎

## 2. Σ⁰₁ forms

**Proposition 2.**
- (a) For explicit X, Y over ℚ̄, "[X] = [Y] in K₀(Var_ℚ̄)" is Σ⁰₁.
- (b) For explicit elements ξ, η, presented as ℤ-combinations of explicit varieties, "∃n ξ𝕃ⁿ = η𝕃ⁿ" is Σ⁰₁.
- (c) By Proposition 1, (a) and (b) have the same truth value over ℂ.

*Proof.* A certificate for (a) consists of:
- a finite list of explicit varieties V_l and closed subvarieties Z_l;
- explicit open complements;
- integers n_l;
- explicit mutually inverse morphisms realising the matching of symbols.

Each item is checkable by (R1): closedness, that the complement is the given open set, and that two morphisms are mutually inverse are ideal-membership checks over a finite extension of ℚ.

For (b), also search over n. Products with 𝔸ⁿ are explicit. ∎

## 3. Case-split harvest for the localisation question

**Theorem 3.** Fix a persistent witness pair (A_I, A) defined over ℚ̄. Then:
- (i) LE(ℚ̄) ⇔ LE(ℂ), and this is a Σ⁰₁ sentence S.
- (ii) If S is true, then S is provable in Q, and hence in PA.
- (iii) If S is independent of ZFC, then ¬LOC(ℚ̄) and ¬LOC(ℂ).
- (iv) In either world, at least one of the following holds:
  - K₀(Var_ℂ)[𝕃⁻¹] and K₀(Var_ℚ̄)[𝕃⁻¹] are non-reduced;
  - A_I and A are 𝕃-equivalent, and the equation x𝕃ⁿ = 0 has a proof in PA.

*Proof.*
- (i) follows from Propositions 1 and 2.
- (ii) follows from (R6).
- (iii) If S is independent of ZFC, then S is not provable, so by (ii) S is false. So x𝕃ⁿ ≠ 0 for all n, over ℚ̄ and over ℂ. Then x/1 ≠ 0 in K₀[𝕃⁻¹], since x/1 = 0 there exactly when x𝕃ⁿ = 0 for some n, and (x/1)² = 0.
- (iv) Split on S and use (ii) and (iii). ∎

*What is new.* 2612.01162 already proves the dichotomy "¬LOC, or (A_I, A) are 𝕃-equivalent but not derived equivalent". The new points are:
- the arithmetical form (i);
- the independence clause (iii);
- the transfer between ℚ̄ and ℂ (Proposition 1).

## 4. Word problem modulo 𝕃

**Theorem 4.** The word problem for K₀(Var_ℚ̄)/(𝕃) is decidable if and only if DEC_SB holds. Here the word problem means: given explicit ℤ-combinations ξ, η of explicit varieties, decide whether ξ ≡ η mod 𝕃. Both problems are c.e.

*Proof.*

*Both are c.e.*
- Stable birationality is c.e.: search for a, b and birational maps, then check them by (R1).
- Congruence mod 𝕃 is c.e.: ξ − η = 𝕃ζ in K₀ is witnessed by an explicit ζ and a certificate as in Proposition 2.

(⇐) Given an explicit variety X, compute sb[X] ∈ ℤ^{(SB)} as a ℤ-combination of explicit connected smooth projective varieties:
1. Stratify X into smooth locally closed pieces U. This is effective: take the singular locus by Jacobian ideals and iterate.
2. For each U, compute by (CR) a smooth projective compactification Ū ⊃ U whose boundary D = D_1 + … + D_r is SNC. Starting from the projective closure, apply embedded resolution of the closure and the boundary, then blow up only inside the boundary.
3. By (LL) and the scissor relations, sb[U] = Σ_{J ⊂ {1..r}} (−1)^{|J|} sb[D_J], where D_∅ = Ū and D_J = ∩_{j∈J} D_j is smooth projective.
4. Decompose each D_J into connected components by primary decomposition, which is effective by (R1).

This gives sb(ξ) − sb(η) = Σ c_α ⟨W_α⟩ with explicit connected smooth projective W_α. With a DEC_SB oracle, partition the W_α into stable-birational classes and add the coefficients within each class. Then ξ ≡ η mod 𝕃 if and only if every class sum is 0, by (LL): the map sb has kernel (𝕃) and ℤ^{(SB)} is free on the classes.

(⇒) For connected smooth projective X, Y, (LL) gives: X and Y are stably birational ⇔ [X] ≡ [Y] mod 𝕃. ∎

**Type.** Theorem 4 is an equivalence between two open decidability questions. It is close to a reformulation of Larsen–Lunts; the content is effectivity. Score 3.5.

## 5. Killed (K0)
- **LOC ∧ LD_ab inconsistent.** 2612.01162, open-problems section: if x𝕃ⁿ = 0, then A_I and A are 𝕃-equivalent but not derived equivalent. So LD_ab ⇒ ¬LE ⇒ ¬LOC.
- **KF ⇒ K₀(CHM_ℚ) reduced.** 2612.01162 (numerical motives). The image of the nilradical is then 0.
- **The Bondal–Larsen–Lunts measure factors through K₀/(𝕃 − 1).** 2612.01162, remark on (𝕃−1), citing Bondal–Larsen–Lunts.
- **Larsen–Lunts piecewise-isomorphism question.** Negative: Borisov 2018.
- **The Kapranov-zeta consequence of ¬LE.** In 2612.01162, remark on σ and 𝕃.
- **"Motivic/Hodge trap-field law" as a hypothesis.** Failed K1 (typecheck). No precise statement could be formulated that is not either the original trap-field law or a restatement of the André–Oort effectivity question. Not run.
