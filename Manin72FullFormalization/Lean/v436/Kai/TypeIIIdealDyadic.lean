import Mathproof.Manin72Full.Kai.TypeIIIdealBox
import Mathproof.Manin72Full.Kai.TypeIIIdealMoment

/-! # F2 (KaiCor92U2 campaign): the Type II estimate over ideals, one class and one dyadic range

`typeII_ideal_dyadic_sq_le` combines

* `typeII_ideal_sq_le` (Cauchy–Schwarz, ideals → generators),
* `exists_typeII_generator` (balanced generators: the two box radii),
* `exists_typeII_fibre` (`card_fibre_span_le`: generators per ideal in a box),
* `exists_sum_tauK_sq_le` (second moment of divisor-bounded coefficients).

Data: `b c = (g) a`, bases `γ, δ, β` of `b, c, a`, `m(y, z) = y z / g` in coordinates. There are
constants `C₁, C₂, C₃, C₄` depending only on this data such that for every dyadic level `P ≥ 1`,
every box radius `R ≥ 1`, every set `M` of ideals `𝔪` with `P ≤ N𝔪 ≤ 2P` and `𝔪 b` principal,
every finite set `E` of nonzero ideals, coefficients `|A(𝔪)| ≤ τ_K(𝔪)` and arbitrary `B`, convex
`S` and every `θ`, with `R₁ = ⌈2 C₁ P^{1/n}⌉`, `R₂ = ⌈C₁ R / P^{1/n}⌉`:

`|Σ_{𝔪∈M} Σ_{𝔢∈E} A(𝔪) B(𝔢) Σ_{x ∈ a ∩ S ∩ [−R,R]^ι, (x) = a𝔪𝔢} e(⟨θ, x⟩)|²
   ≤ C₄ · 2P (1 + log 2P)³ · |μ_K| (2 C₂ log(C₃ R₂) + 1)^r Σ_E |B|²
       · (2R₁+1)^{#κ−1} Σ_{w ∈ [−2R₂, 2R₂]^μ} gg(w)`

for any `gg(w) ≥ min_k cap(2R₁+1, ⟨θ, γ_k w / g⟩)`. The last sum is the Type I count (Mitsui's
lemma, K3); its trivial bound is `(4R₂+1)^n (2R₁+1)`, which makes the right side
`≍ R^{2n} (log)^{O(1)} · (Σ_E |B|²) P / R^n`.
-/

set_option linter.unusedSectionVars false

namespace ManinKP.Kai.TypeII

open ManinKP.PrimeAP3 NumberField Module Finset

open scoped Classical

variable {K : Type*} [Field K] [NumberField K]
variable {κ μ ι : Type*} [Fintype κ] [DecidableEq κ] [Fintype μ] [DecidableEq μ]
  [Fintype ι] [DecidableEq ι]

/-- **Type II estimate over ideals: one ideal class, one dyadic range.** -/
theorem typeII_ideal_dyadic_sq_le {a b c : Ideal (𝓞 K)} {g : 𝓞 K} (hg0 : g ≠ 0)
    (hbc : b * c = Ideal.span {g} * a) (hb : b ≠ ⊥) (hc : c ≠ ⊥)
    (γ : Basis κ ℤ b) (δ : Basis μ ℤ c) (β : Basis ι ℤ a)
    (m : (κ → ℤ) →ₗ[ℤ] (μ → ℤ) →ₗ[ℤ] (ι → ℤ))
    (hm : ∀ y z, g * pt β (m y z) = pt γ y * pt δ z) :
    ∃ C₁ C₂ C₃ C₄ : ℝ, 1 ≤ C₁ ∧ 0 ≤ C₂ ∧ 1 ≤ C₃ ∧ 0 < C₄ ∧
      ∀ P : ℝ, 1 ≤ P → ∀ R : ℤ, 1 ≤ R →
      ∀ M : Finset (Ideal (𝓞 K)),
        (∀ 𝔪 ∈ M, 𝔪 ≠ ⊥ ∧ P ≤ (Ideal.absNorm 𝔪 : ℝ) ∧ (Ideal.absNorm 𝔪 : ℝ) ≤ 2 * P ∧
          Submodule.IsPrincipal (𝔪 * b)) →
      ∀ E : Finset (Ideal (𝓞 K)), (∀ 𝔢 ∈ E, 𝔢 ≠ ⊥) →
      ∀ A B : Ideal (𝓞 K) → ℂ, (∀ 𝔪 ∈ M, ‖A 𝔪‖ ≤ tauK 𝔪) →
      ∀ S : Set (ι → ℝ), Convex ℝ S → ∀ (θ : ι → ℝ) (gg : (μ → ℤ) → ℝ),
        (∀ w, ∃ k, cap (2 * (⌈2 * C₁ * P ^ ((1 : ℝ) / finrank ℚ K)⌉ : ℤ) + 1)
          (dualPhase m θ w k) ≤ gg w) →
        ‖∑ 𝔪 ∈ M, ∑ 𝔢 ∈ E, A 𝔪 * B 𝔢 *
            ∑ v ∈ (latticeIn S R).filter (fun v => Ideal.span {pt β v} = a * 𝔪 * 𝔢),
              eK (ph θ v)‖ ^ 2 ≤
          (C₄ * (2 * P) * (1 + Real.log (2 * P)) ^ 3) *
            ((Nat.card (NumberField.Units.torsion K) *
                (2 * C₂ * Real.log (C₃ * (⌈C₁ * R / P ^ ((1 : ℝ) / finrank ℚ K)⌉ : ℤ)) + 1) ^
                  NumberField.Units.rank K) * ∑ 𝔢 ∈ E, ‖B 𝔢‖ ^ 2) *
            ((2 * (⌈2 * C₁ * P ^ ((1 : ℝ) / finrank ℚ K)⌉ : ℤ) + 1) ^ (Fintype.card κ - 1) *
              ∑ w ∈ boxZ (2 * ⌈C₁ * R / P ^ ((1 : ℝ) / finrank ℚ K)⌉), gg w) := by
  obtain ⟨C₁, hC₁, hgen⟩ := exists_typeII_generator (a := a) hb hc γ δ β m hm
  obtain ⟨C₂, C₃, hC₂, hC₃, hfib⟩ := exists_typeII_fibre (K := K) δ
  obtain ⟨C₄, hC₄, hmom⟩ := exists_sum_tauK_sq_le K
  refine ⟨C₁, C₂, C₃, C₄, hC₁, hC₂, hC₃, hC₄, ?_⟩
  intro P hP R hR M hM E hE A B hA S hS θ gg hgg
  set e : ℝ := (1 : ℝ) / finrank ℚ K with he
  have hn : (1 : ℝ) ≤ finrank ℚ K := by
    exact_mod_cast (Module.finrank_pos (R := ℚ) (M := K))
  have he0 : 0 < e := by rw [he]; positivity
  have he1 : e ≤ 1 := by rw [he, div_le_one (by linarith)]; exact hn
  have hP0 : 0 < P := by linarith
  set pe : ℝ := P ^ e with hpe
  have hpe1 : 1 ≤ pe := Real.one_le_rpow hP he0.le
  have hpe0 : 0 < pe := by linarith
  have hC₁0 : 0 < C₁ := by linarith
  have hRr : (1 : ℝ) ≤ R := by exact_mod_cast hR
  set R₁ : ℤ := ⌈2 * C₁ * pe⌉ with hR₁
  set R₂ : ℤ := ⌈C₁ * R / pe⌉ with hR₂
  have hR₁le : 2 * C₁ * pe ≤ (R₁ : ℝ) := Int.le_ceil _
  have hR₂le : C₁ * R / pe ≤ (R₂ : ℝ) := Int.le_ceil _
  have hR₁0 : 0 ≤ R₁ := by
    have : (0 : ℝ) ≤ R₁ := le_trans (mul_nonneg (mul_nonneg zero_le_two hC₁0.le) hpe0.le) hR₁le
    exact_mod_cast this
  have hR₂1 : 1 ≤ R₂ := by
    have hpos : (0 : ℝ) < R₂ := lt_of_lt_of_le (div_pos (mul_pos hC₁0 (by linarith)) hpe0) hR₂le
    have : (0 : ℤ) < R₂ := by exact_mod_cast hpos
    omega
  -- the generators
  have hex : ∀ 𝔪 : Ideal (𝓞 K), ∃ y : κ → ℤ, 𝔪 ∈ M →
      (Ideal.span {pt γ y} = 𝔪 * b ∧
        (∀ k, |(y k : ℝ)| ≤ C₁ * (Ideal.absNorm 𝔪 : ℝ) ^ e) ∧
        ∀ R : ℤ, 0 ≤ R → ∀ z : μ → ℤ, m y z ∈ (boxZ R : Finset (ι → ℤ)) →
          ∀ j, |(z j : ℝ)| ≤ C₁ * R / (Ideal.absNorm 𝔪 : ℝ) ^ e) := by
    intro 𝔪
    by_cases h𝔪 : 𝔪 ∈ M
    · obtain ⟨y, hy⟩ := hgen 𝔪 (hM 𝔪 h𝔪).1 (hM 𝔪 h𝔪).2.2.2
      exact ⟨y, fun _ => hy⟩
    · exact ⟨0, fun h => absurd h h𝔪⟩
  choose G hG using hex
  have hNe : ∀ 𝔪 ∈ M, pe ≤ (Ideal.absNorm 𝔪 : ℝ) ^ e ∧ (Ideal.absNorm 𝔪 : ℝ) ^ e ≤ 2 * pe := by
    intro 𝔪 h𝔪
    obtain ⟨_, h1, h2, _⟩ := hM 𝔪 h𝔪
    refine ⟨Real.rpow_le_rpow hP0.le h1 he0.le, ?_⟩
    calc (Ideal.absNorm 𝔪 : ℝ) ^ e ≤ (2 * P) ^ e :=
          Real.rpow_le_rpow (by positivity) h2 he0.le
      _ = (2 : ℝ) ^ e * pe := Real.mul_rpow (by norm_num) hP0.le
      _ ≤ (2 : ℝ) ^ (1 : ℝ) * pe :=
          mul_le_mul_of_nonneg_right
            (Real.rpow_le_rpow_of_exponent_le one_le_two he1) hpe0.le
      _ = 2 * pe := by rw [Real.rpow_one]
  have hGbox : ∀ 𝔪 ∈ M, G 𝔪 ∈ (boxZ R₁ : Finset (κ → ℤ)) := by
    intro 𝔪 h𝔪
    rw [mem_boxZ]
    intro k
    have h1 := (hG 𝔪 h𝔪).2.1 k
    have h2 := (hNe 𝔪 h𝔪).2
    have h3 : |((G 𝔪 k : ℤ) : ℝ)| ≤ (R₁ : ℝ) := by
      calc |((G 𝔪 k : ℤ) : ℝ)| ≤ C₁ * (Ideal.absNorm 𝔪 : ℝ) ^ e := h1
        _ ≤ C₁ * (2 * pe) := mul_le_mul_of_nonneg_left h2 hC₁0.le
        _ = 2 * C₁ * pe := by ring
        _ ≤ R₁ := hR₁le
    exact_mod_cast h3
  have hzbox : ∀ 𝔪 ∈ M, ∀ z : μ → ℤ, m (G 𝔪) z ∈ (boxZ R : Finset (ι → ℤ)) →
      z ∈ (boxZ R₂ : Finset (μ → ℤ)) := by
    intro 𝔪 h𝔪 z hz
    rw [mem_boxZ]
    intro j
    have h1 := (hG 𝔪 h𝔪).2.2 R (by omega) z hz j
    have h2 := (hNe 𝔪 h𝔪).1
    have h3 : |((z j : ℤ) : ℝ)| ≤ (R₂ : ℝ) := by
      calc |((z j : ℤ) : ℝ)| ≤ C₁ * R / (Ideal.absNorm 𝔪 : ℝ) ^ e := h1
        _ ≤ C₁ * R / pe := div_le_div_of_nonneg_left (mul_nonneg hC₁0.le (by linarith)) hpe0 h2
        _ ≤ R₂ := hR₂le
    exact_mod_cast h3
  have hW : ∀ 𝔢 ∈ E,
      (((boxZ R₂).filter fun z : μ → ℤ => Ideal.span {pt δ z} = c * 𝔢).card : ℝ) ≤
        Nat.card (NumberField.Units.torsion K) *
          (2 * C₂ * Real.log (C₃ * R₂) + 1) ^ NumberField.Units.rank K :=
    fun 𝔢 h𝔢 => hfib R₂ hR₂1 (c * 𝔢) (mul_ne_zero hc (hE 𝔢 h𝔢))
  have hmain := typeII_ideal_sq_le hg0 hbc hb hc γ δ β m hm M E (fun 𝔪 h𝔪 => (hM 𝔪 h𝔪).1) G
    (fun 𝔪 h𝔪 => (hG 𝔪 h𝔪).1) A B hS R R₁ R₂ hR₁0 hGbox hzbox _ hW θ gg hgg
  refine hmain.trans ?_
  -- the second moment of A
  have h2P : (1 : ℝ) ≤ 2 * P := by linarith
  have hMsub : M ⊆ idealsNormLe K (2 * P) := by
    intro 𝔪 h𝔪
    rw [mem_idealsNormLe (by linarith)]
    exact ⟨(hM 𝔪 h𝔪).1, (hM 𝔪 h𝔪).2.2.1⟩
  have hAm : ∑ 𝔪 ∈ M, ‖A 𝔪‖ ^ 2 ≤ C₄ * (2 * P) * (1 + Real.log (2 * P)) ^ 3 := by
    calc ∑ 𝔪 ∈ M, ‖A 𝔪‖ ^ 2 ≤ ∑ 𝔪 ∈ M, tauK 𝔪 ^ 2 :=
          sum_le_sum fun 𝔪 h𝔪 => pow_le_pow_left₀ (norm_nonneg _) (hA 𝔪 h𝔪) 2
      _ ≤ ∑ 𝔪 ∈ idealsNormLe K (2 * P), tauK 𝔪 ^ 2 :=
          sum_le_sum_of_subset_of_nonneg hMsub (fun _ _ _ => by positivity)
      _ ≤ C₄ * (2 * P) * (1 + Real.log (2 * P)) ^ 3 := hmom (2 * P) h2P
  have hRr₁ : (0 : ℝ) ≤ R₁ := by exact_mod_cast hR₁0
  have hL : (0 : ℝ) ≤ 2 * R₁ + 1 := by linarith
  have hggnn : ∀ w, 0 ≤ gg w := fun w => by
    obtain ⟨k, hk⟩ := hgg w
    exact (cap_nonneg hL _).trans hk
  have hFnn : 0 ≤ (2 * (R₁ : ℝ) + 1) ^ (Fintype.card κ - 1) * ∑ w ∈ boxZ (2 * R₂), gg w :=
    mul_nonneg (pow_nonneg hL _) (sum_nonneg fun w _ => hggnn w)
  have hlogR₂ : 0 ≤ Real.log (C₃ * R₂) := by
    apply Real.log_nonneg
    have : (1 : ℝ) ≤ R₂ := by exact_mod_cast hR₂1
    nlinarith
  have hWnn : 0 ≤ (Nat.card (NumberField.Units.torsion K) : ℝ) *
      (2 * C₂ * Real.log (C₃ * R₂) + 1) ^ NumberField.Units.rank K :=
    mul_nonneg (Nat.cast_nonneg _) (pow_nonneg (by have := mul_nonneg hC₂ hlogR₂; linarith) _)
  have hBnn : 0 ≤ ∑ 𝔢 ∈ E, ‖B 𝔢‖ ^ 2 := sum_nonneg fun _ _ => by positivity
  exact mul_le_mul (mul_le_mul hAm le_rfl (mul_nonneg hWnn hBnn) (le_trans
    (sum_nonneg fun _ _ => by positivity) hAm)) le_rfl hFnn
    (mul_nonneg (le_trans (sum_nonneg fun _ _ => by positivity) hAm) (mul_nonneg hWnn hBnn))

end ManinKP.Kai.TypeII
