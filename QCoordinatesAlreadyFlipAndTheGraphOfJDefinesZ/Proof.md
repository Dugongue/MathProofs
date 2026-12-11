# q-coordinates already flip, and the graph of j defines ℤ: definitions and proofs

Status: written proof, not independently audited.

Conventions are as in the round-1 package UniformizationFlipsDecidabilityOfSpecialPoints. Structures expand (ℂ, +, ·) by constants for algebraic numbers, ∃⁺ means positive-existential, and field inequations are allowed. IQ⁺ is the set of imaginary quadratic numbers in the upper half-plane 𝔥. We write q(τ) = e^{2πiτ} and ρ = e^{2πi/3}.

The tower studied is

  𝔥  →  𝔻* = U(ℤ)∖𝔥 (via q)  →  Y(1) = SL₂(ℤ)∖𝔥 (via j).

The upstairs special set is IQ⁺, the intermediate one is Q_CM = q(IQ⁺), and the downstairs one is the set of singular moduli.

## 1. The graph of j defines ℤ without quantifiers

Let Γ_j = {(τ, j(τ)) : τ ∈ 𝔥} ⊆ ℂ².

**Theorem 1.** ℤ = { x ∈ ℂ : (i + x, 1728) ∈ Γ_j and (ρ + x, 0) ∈ Γ_j }.

*Proof.* Suppose x ∈ ℤ. Then j(i + x) = j(i) = 1728 and j(ρ + x) = j(ρ) = 0, and both points lie in 𝔥.

Conversely, suppose (i + x, 1728) ∈ Γ_j. Then i + x ∈ 𝔥 and j(i + x) = j(i), so i + x = γi for some γ ∈ SL₂(ℤ). Möbius maps with rational coefficients preserve ℚ(i), so x ∈ ℚ(i). In the same way, the second condition gives x ∈ ℚ(ρ) = ℚ(√−3). Hence x ∈ ℚ(i) ∩ ℚ(√−3) = ℚ, and x is real.

Write γ = (a b; c d). Then Im(γi) = 1/(c² + d²). Since x is real, Im(γi) = Im(i + x) = 1, so c² + d² = 1.
- If (c, d) = (0, ±1), then γi = i ± b, so x = ±b ∈ ℤ.
- If (c, d) = (±1, 0), then det γ = −bc = 1. For c = 1, b = −1 we get γi = (ai − 1)/i = a + i. For c = −1, b = 1 we get γi = (ai + 1)/(−i) = −a + i. So x = ±a ∈ ℤ.

In every case x ∈ ℤ. ∎

**Corollary 2.**
(a) ℤ is definable by a quantifier-free positive formula in (ℂ, +, ·, Γ_j) with constants i, ρ, 0, 1728. It is ∃⁺-definable over ∅, since i is the unique root of x² = −1 lying in the domain of Γ_j, and likewise ρ for x² + x + 1 = 0.
(b) ∃⁺Th(ℂ, Γ_j) is undecidable, in fact Σ⁰₁-hard. This uses Matiyasevich only; Bhargava–Burungale is not needed.
(c) The full first-order theory Th(ℂ, Γ_j) interprets (ℤ, +, ·), so it is not arithmetical.
(d) The same holds for the graph of every uniformizing map 𝔥 → Y_Γ, for a congruence subgroup Γ and an algebraic model of Y_Γ over ℚ̄. The reason is that j is a ℚ̄-rational function on Y_Γ, so Γ_j is ∃⁺-definable from the graph of π_Γ.

This answers round-1 open question 3 (∃Th(ℂ, graph of j)): it is undecidable.

*Remark 3 (contrast with the fundamental domain).* By Peterzil–Starchenko, j restricted to a standard fundamental domain is definable in ℝ_{an,exp}, so it is tame and cannot define ℤ. Theorem 1 needs the translates i + x and ρ + x for every integer x. These leave every fundamental domain, which is exactly the information that the quotient by SL₂(ℤ) erases. The restricted j plays the role of the quotient, and the full graph plays the role of the upstairs side.

## 2. q-coordinates: the intermediate quotient by U(ℤ)

Let Q_CM = { e^{2πiτ} : τ ∈ IQ⁺ } ⊆ 𝔻*. Its elements are transcendental by Gelfond–Schneider. Since q(τ + r) = e^{2πir}·q(τ), Q_CM is stable under multiplication by μ_∞.

**Lemma 4 (what survives of the rational trap).** Let c₁ = q(i) = e^{−2π} and c₂ = q(√−2) = e^{−2π√2}, both transcendental. Then

  { u ∈ ℂ^× : u·c₁ ∈ Q_CM and u·c₂ ∈ Q_CM } = μ_∞.

*Proof.* Write u = e^{2πix}. The condition u·c₁ ∈ Q_CM means x + i ∈ IQ⁺ + ℤ = IQ⁺, and similarly x + √−2 ∈ IQ⁺. By round-1 Theorem 1(a), x ∈ ℚ. ∎

So even with transcendental parameters, the trap now yields only ℚ/ℤ ≅ μ_∞, which is the downstairs special set of G_m. This is the conceptual reason for the flip: the quotient by U(ℤ) turns the trapped ℚ into ℚ/ℤ.

For a ℚ-subspace W ⊆ ℚⁿ, let H_W ⊆ G_mⁿ be the subtorus with cocharacter space W. A *torsion coset* is ζH_W with ζ ∈ μ_∞ⁿ. Call W *positive* if W contains a vector with all coordinates > 0.

**Theorem 5.** Let V, W′ ⊆ G_mⁿ be closed subvarieties defined over ℚ̄.
(a) Unconditionally: if some torsion coset ζH_W ⊆ V with W positive satisfies ζH_W ⊄ W′, then (V ∖ W′) ∩ Q_CMⁿ ≠ ∅.
(b) Assuming Schanuel's conjecture: the converse holds.
(c) Assuming Schanuel's conjecture, ∃⁺Th(ℂ, Q_CM) is decidable. Unconditionally, the procedure below never wrongly answers "true".

*Proof.*

(a) Write ζ = q(a) with a ∈ ℚⁿ. For b ∈ W with all b_k > 0, put τ_b = a + ib. Each coordinate a_k + ib_k lies in ℚ(i) and has positive imaginary part, so τ_b ∈ (IQ⁺)ⁿ, and q(τ_b) = ζ·e^{−2πb} ∈ ζH_W. Choose a basis β₁, …, β_d of W. The vectors b = Σ s_jβ_j with all coordinates positive come from s in a nonempty open subset of ℚ^d. In the corresponding coordinates of H_W ≅ G_m^d, the points e^{−2πb} have coordinates t_j = e^{−2πs_j}. These fill a Euclidean-dense subset of an open box in ℝ_{>0}^d, so they are Zariski dense in H_W. Hence some q(τ_b) avoids the proper closed subset W′ ∩ ζH_W.

(b) Let y = q(τ) ∈ (V ∖ W′) ∩ Q_CMⁿ. Let Rel = { c ∈ ℚⁿ : Σ c_kτ_k ∈ ℚ }, let W = Rel^⊥, and choose ζ with y ∈ ζH_W. For c ∈ Rel ∩ ℤⁿ, y^c = e^{2πiΣc_kτ_k} is a root of unity, so such ζ exists.

Pick a maximal subset τ_{k_1}, …, τ_{k_m} such that 1, τ_{k_1}, …, τ_{k_m} are ℚ-linearly independent; here m = n − dim Rel = dim W. Apply Schanuel's conjecture to 2πi, 2πiτ_{k_1}, …, 2πiτ_{k_m}. Their exponentials are 1, y_{k_1}, …, y_{k_m}, and the τ's are algebraic. Schanuel gives trdeg ℚ(π, y_{k_1}, …, y_{k_m}) ≥ m + 1. So the y_{k_l} are algebraically independent over ℚ̄, and y is a generic point of ζH_W over ℚ̄. Since V is defined over ℚ̄ and contains y, ζH_W ⊆ V. Since y ∉ W′, ζH_W ⊄ W′.

Positivity: for c ∈ Rel, Σ c_kτ_k ∈ ℚ gives Σ c_k Im τ_k = 0. So Im τ ∈ W ⊗ ℝ with all coordinates positive. The positive orthant is open and W is rational, so W contains a rational positive vector.

(c) Put a sentence in disjunctive normal form and replace each predicate atom by a fresh variable in Q_CM. Effective quantifier elimination over ℚ̄ reduces each disjunct to the question whether (V_l ∖ W′_l) ∩ Q_CMⁿ ≠ ∅ for computable ℚ̄-varieties.

Compute the maximal torsion cosets ζ_jH_j of V_l. They are finitely many and computable: Laurent's theorem with the algorithm of Aliev–Smyth. Answer "true" iff some j has H_j positive and ζ_jH_j ⊄ W′_l.

This criterion is correct. A witness coset ζH_W as in (a) or (b) lies in a maximal one, and positivity and non-containment pass to larger cosets. Positivity of a rational subspace is a linear-programming question over ℚ, and non-containment is radical membership. "True" answers are correct by (a). "False" answers are correct under Schanuel by (b). ∎

**Corollary 6 (the flip happens at U(ℤ)).** Along the tower 𝔥 → 𝔻* → Y(1):
- ∃⁺Th(ℂ, IQ⁺) is Σ⁰₁-complete (round 1, Bhargava–Burungale);
- ∃⁺Th(ℂ, Q_CM) is decidable, CONDITIONAL on Schanuel;
- ∃⁺Th(ℂ, singular moduli) is decidable, unconditionally (Scanlon, arXiv 2508.17485; Binyamini). It is also effective in every dimension in Hexagon 2612.01194, as an announced input.

In particular, under Schanuel neither ℚ nor ℤ is ∃⁺-definable in (ℂ, Q_CM) with algebraic constants. Either definition would make the theory undecidable. The same three-step pattern holds for G_m: Lie G_m (H10(ℚ), Σ⁰₁-complete), with no intermediate quotient, then G_m (decidable).

This answers round-1 open question 1 (q-coordinates of CM points), conditionally on Schanuel. For points whose coordinates all lie in one field ℚ(√−d), step (b) needs only the transcendence of e^{−2π√d}, by Gelfond–Schneider. The general case needs algebraic independence across different fields.

## 3. Comparison with the Schanuel results of our programme

Our Schanuel campaign showed that Th(ℝ, exp) is Turing-below 0′ under Schanuel. There, as here, Schanuel's conjecture is used in exactly one direction: to certify the *absence* of solutions, by forcing every solution to be generic in a torsion coset. Proven witnesses (part (a)) are always available. Theorem 5 adds a second instance of this pattern, now inside a modular tower: CM points in q-coordinates behave like the real exponential with algebraic exponents.

## 4. Open problems

1. Siegel q-coordinates: ∃⁺Th(ℂ, q(CM points of 𝔥_g)) with q_{kl} = e^{2πiτ_{kl}}. Under Schanuel this reduces to deciding which ℚ-linear relation patterns among the entries of CM period matrices are realizable, and whether that pattern set is decidable.
2. An unconditional proof of Theorem 5(c), which would need algebraic independence of e^{π√d₁} and e^{π√d₂} for distinct d₁ and d₂.
3. The ∃⁺ upper bound for Γ_j: is ∃⁺Th(ℂ, Γ_j) in Σ⁰₁, for example under a modular Schanuel conjecture?
4. The full first-order theory of (ℂ, CM points of A_g). Scanlon's method for Y(1), combined with the uniform bounds announced in 2612.01192/01220, suggests decidability, but no proof is written here.
