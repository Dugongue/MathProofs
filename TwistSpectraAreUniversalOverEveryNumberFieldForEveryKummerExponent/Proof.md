# Twist spectra over every number field: proofs

Status: informal, not independently audited.

## 0. Inputs

- [★] ℤ is Diophantine in every number field k: Bhargava–Burungale (arXiv 2612.08971, Corollary 1.4) with abc over k (Alpöge et al., Dec 2026, confirmed, statements 5/6). Hence every c.e. subset of ℤ is Diophantine over k: there is an affine k-variety V ⊆ 𝔸¹ × 𝔸^N whose k-points project onto it.
- [P] Poonen, arXiv 0712.1782, Theorem 1.3, for number fields: for X̄ projective over k and U ⊆ X̄ open, there are a regular projective Y and ψ : Y → X̄ with ψ(Y(k)) = U(k), computable.
- [R] Functorial resolution in characteristic 0. It commutes with smooth morphisms, with automorphisms and with field extension.
- [LW], [AKE], Chebotarev over k, as in TwistUniversalityAndTheLocalGlobalGap §0.
- For Theorem 3: statements 16, 25, 31 and Theorem 1 and Lemma 2.1 of FieldSpectraOfFixedVarietiesReduceToFixedSpecialSubvarietiesAndMordellWeilRanks (below "the field-spectrum package").

## 1. Theorem 1

Fix k, ℓ ≥ 2 and W. Let q_1 < q_2 < ⋯ be the rational primes unramified in k(ζ_ℓ), and S = {q_n : n ∈ W}.

**Lemma 1.1.** For m ≠ n, q_n ∉ q_m k^{×ℓ}, and q_n ∉ k^{×ℓ}.

*Proof.* Let 𝔭 be a prime of k above q_n. Since q_n is unramified, v_𝔭(q_n) = 1 and v_𝔭(q_m) = 0. So v_𝔭(q_n/q_m) = 1 and v_𝔭(q_n) = 1, neither divisible by ℓ. ∎

**Step 1.** By [★] take V with π(V(k)) = S. Let X̄ be its closure in ℙ¹ × ℙ^N and apply [P] to (X̄, V). This gives a regular projective Y and g = π̄ ∘ ψ : Y → ℙ¹ with g(Y(k)) = S. Discard the components of Y on which g is constantly 0 or ∞.

**Step 2.** For d ∈ k^× let κ_d : ℙ¹ → ℙ¹, [s : u] ↦ [d s^ℓ : u^ℓ], and X′_d = Y ×_{g, ℙ¹, κ_d} ℙ¹. A k-point is (y, s) with g(y) = d s^ℓ. Since g(y) ∈ S ⊆ k^×, s ∈ k^× and g(y) ∈ d k^{×ℓ}. For d = q_m, Lemma 1.1 gives g(y) = q_m. Hence X′_{q_m}(k) ≠ ∅ ⟺ q_m ∈ S ⟺ m ∈ W.

**Step 3 (twisting).** μ_ℓ acts on X′_1 by ζ·(y, s) = (y, ζs), an action of the group scheme μ_ℓ over k. Over k(δ), δ^ℓ = d, the map (y, s) ↦ (y, δs) is an isomorphism X′_d → X′_1. For σ ∈ Gal(k̄/k), σ(δ) = χ_d(σ)δ with χ_d(σ) ∈ μ_ℓ, and the conjugate isomorphism differs by the action of χ_d(σ). So X′_d is the twist of X′_1 by the Kummer cocycle χ_d, whose class is d ∈ k^×/k^{×ℓ} = H¹(k, μ_ℓ).

**Step 4 (regularity at rational points).** κ_d is étale over 𝔾_m (characteristic 0), so X′_d is regular over g^{-1}(𝔾_m), which contains every k-point.

**Step 5 (resolution).** Let Z_d be the closure of X′_d ×_Y g^{-1}(𝔾_m) with reduced structure, and X^{(d)} = R(Z_d). Over k(ζ_ℓ), μ_ℓ is constant and acts by automorphisms; [R] commutes with automorphisms and with the extension k(ζ_ℓ, δ)/k. So R(Z_1) carries the μ_ℓ-action and R(Z_d) is its twist by χ_d. As in the base package, R(Z_d) → Z_d is an isomorphism over the regular locus, which contains all k-points. So X^{(d)}(k) ≠ ∅ ⟺ Z_d(k) ≠ ∅ ⟺ X′_d(k) ≠ ∅. X^{(d)} is regular and projective over a perfect field, hence smooth. With X = X^{(1)} this proves Theorem 1. ∎

**1′ (affine version).** Skip [P] and [R]: V_d = {(x, s) : x ∈ V, π(x) = d s^ℓ, s ≠ 0} is the μ_ℓ-twist family of V_1, and V_{q_m}(k) ≠ ∅ iff m ∈ W.

## 2. Theorem 2

Let 𝒳 be a smooth projective model of X over O_k[1/M] to which the μ_ℓ-action extends. Let L be a finite Galois extension of k(ζ_ℓ) over which all geometric components of X and of its twisted forms are defined.

For a prime 𝔭 ∤ ℓMd of k, X^{(d)} has good reduction at 𝔭. Its reduction is the twist of 𝒳_{𝔽_𝔭} by the unramified class of d in H¹(𝔽_𝔭, μ_ℓ), which is determined by the Frobenius of 𝔭 in k(ζ_ℓ, d^{1/ℓ}). By Hensel and properness, X^{(d)}(k_𝔭) ≠ ∅ iff the reduction has an 𝔽_𝔭-point. For N𝔭 above a Lang–Weil bound P_0, which is the same for all twists, this happens iff some component of the reduction is geometrically irreducible, a condition on the Frobenius class in Gal(L(d^{1/ℓ})/k). By Chebotarev every class occurs for infinitely many 𝔭. So "locally soluble at all 𝔭 ∤ ℓMd with N𝔭 > P_0" is a finite check on the set of admissible classes. The remaining finitely many places are decided by [AKE] and Tarski. So Loc is decidable.

Glob is c.e. If Ш = Loc ∖ Glob were c.e., Glob = Loc ∖ Ш would be co-c.e. and hence decidable, so W would be decidable. A finite set is c.e., so Ш is infinite whenever W is undecidable. ∎

## 3. Theorem 3

Twists. Let G be a finite group of k̄-automorphisms of X, stable under Galois, and ξ ∈ H¹(k, G) a cocycle split by a finite Galois F_ξ/k. The twist X^ξ comes with an isomorphism φ : X^ξ_{F_ξ} → X_{F_ξ}, and φ maps X^ξ(k) injectively into X(F_ξ). Equations of X^ξ are computable from ξ.

**(a)** A twist of a curve of genus ≥ 2 is a curve of genus ≥ 2. Statement 16 computes its k-points. ∎

**(b)** A twist of a hereditarily general-type variety is hereditarily of general type (a geometric property). Its points are finite and computable from its equations by statement 25, as in RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField, Theorem 2.2. ∎

**(c)** Let X be a surface of general type. Apply the construction of the field-spectrum package, Theorem 1, with one more closure rule: 𝓛 is stable under G. This keeps 𝓛 finite. Then 𝒮(X) is a finite G- and Galois-stable set of curves of geometric genus ≤ 1, and for every F, X(F) = Φ(F) ∪ ⋃_{W ∈ 𝒮} W(F) with Φ(F) finite and computable.

Let x ∈ X^ξ(k). Then φ(x) ∈ X(F_ξ).
- If φ(x) ∈ Φ(F_ξ), x is found by a finite computation: test the finitely many candidates φ^{-1}(Φ(F_ξ)) for k-rationality.
- Otherwise φ(x) ∈ W for some W ∈ 𝒮, so x lies on the curve W′ = φ^{-1}(W) ⊆ X^ξ_k̄. As in the field-spectrum package, a minimal such W′ containing x is Galois-stable, so it is defined over k. Being the image of W under a k̄-isomorphism, W′ is a k-form of W.

If W′ has geometric genus 0, the question W′(k) ≠ ∅ is decided by Hasse–Minkowski on its normalization, plus a check of its singular points. If W′ has geometric genus 1, its normalization W̃′ is a genus-one curve over k with Jacobian E′ = Jac(W̃′). E′ ⊗ k̄ ≅ Jac(W̃) ⊗ k̄, so the j-invariant of E′ lies in the finite set J of j-invariants of the genus-one curves in 𝒮. For each j ∈ J ∩ k fix E_j/k with that j-invariant. Every E′ is a twist of some E_j by H¹(k, Aut E_j) (quadratic, quartic or sextic), and that twist is computable from ξ. By the field-spectrum package, Theorem 2 (with F = k), W̃′(k) ≠ ∅ is decidable from rank E′(k).

Therefore X^ξ(k) ≠ ∅ is decidable from ξ together with the ranks of finitely many computable twists of the fixed curves E_j. If X contains no curve of geometric genus one, J = ∅ and no oracle is needed. ∎

*Remark.* The same argument in any dimension gives: the twist spectrum of X is decidable relative to the twist spectra of the members of 𝒮(X). The surface case is the one where those members are all curves.
