import Mathproof.H10NumberFields.L4IndexCalculus
import Mathproof.H10NumberFields.L3EllipticData

/-!
# L4: Proposition 4.1 of arXiv 2612.08971 (the squaring relation on indices)

The core of Proposition 4.1 (l.1496–1521), stated over abstract data so that its logic is
checked independently of the elliptic-curve inputs:

* `T` is the relation `T_t` of Proposition 3.1 with its two properties (1), (2) (L3 handoff;
  (2) with the exponent `|δ|^{1/2} = N(δ)^{1/4}` of the paper);
* `xk k n ∈ K^t` are the `K`-coordinates of `x([k][n]P₀)`, and `Hk k n` its height `h(x([k][n]P₀))`;
* `hup` : `h(∑ bᵢ βᵢ) ≤ ∑ h(bᵢ) + O(1)` (fixed basis of `M/K`);
* `hlow` : `h(x([c]P₀)) ≥ 2ĥ(P₀)·N(c) − O(1)` for `c ≠ 0`, applied with `c = k n` (Néron–Tate on
  the CM curve; this is where `h(P₀) > 0` enters).

Conclusion (4.1): for one fixed `k`, `n₂ = n₁² ↔ (n₁, n₂, B_k(n₁, n₂)) ∈ T`.
Then the squaring graph, and from it (polarisation, `2` injective) the multiplication graph, are
Diophantine whenever `T`, `B_k` and addition are (`prop41_square_dioph`, `mul_dioph`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace L4

open Manin72Full.Dioph

/-! ## Norm bound for `δ = n₂ − n₁²` -/

theorem eisNorm_ge_half (p : ℤ × ℤ) : p.1 ^ 2 + p.2 ^ 2 ≤ 2 * eisNorm p := by
  unfold eisNorm; nlinarith [sq_nonneg (p.1 - p.2)]

theorem eisNorm_le (p : ℤ × ℤ) : 2 * eisNorm p ≤ 3 * (p.1 ^ 2 + p.2 ^ 2) := by
  unfold eisNorm; nlinarith [sq_nonneg (p.1 + p.2)]

theorem eisNorm_delta_le (n₁ n₂ : ℤ × ℤ) (X : ℤ) (hX : 1 ≤ X)
    (h₁ : eisNorm n₁ ≤ X) (h₂ : eisNorm n₂ ≤ X) :
    eisNorm (eisDelta n₁ n₂) ≤ 400 * X ^ 2 := by
  obtain ⟨u, v⟩ := n₁
  obtain ⟨u', v'⟩ := n₂
  have a₁ := eisNorm_ge_half (u, v)
  have a₂ := eisNorm_ge_half (u', v')
  simp only at a₁ a₂
  set A := u ^ 2 + v ^ 2 with hA
  have hA4 : A ≤ 2 * X := by linarith
  have hu' : u' ^ 2 ≤ 2 * X := by nlinarith [sq_nonneg v']
  have hv' : v' ^ 2 ≤ 2 * X := by nlinarith [sq_nonneg u']
  have e : eisDelta (u, v) (u', v') = (u' - (u * u - v * v), v' - (u * v + v * u - v * v)) := by
    simp [eisDelta, eisMul]
  have hb := eisNorm_le (eisDelta (u, v) (u', v'))
  rw [e] at hb ⊢
  simp only at hb ⊢
  have k1 : (u * u - v * v) ^ 2 ≤ A ^ 2 := by nlinarith [sq_nonneg u, sq_nonneg v]
  have k2 : (u * v + v * u - v * v) ^ 2 ≤ 4 * A ^ 2 := by
    nlinarith [sq_nonneg (u - v), sq_nonneg (u + v), sq_nonneg u, sq_nonneg v, sq_nonneg (u*v),
      sq_nonneg (v*v), sq_nonneg (2*u*v - v*v)]
  have d1 : (u' - (u * u - v * v)) ^ 2 ≤ 2 * u' ^ 2 + 2 * (u * u - v * v) ^ 2 := by
    nlinarith [sq_nonneg (u' + (u * u - v * v))]
  have d2 : (v' - (u * v + v * u - v * v)) ^ 2 ≤ 2 * v' ^ 2 + 2 * (u * v + v * u - v * v) ^ 2 := by
    nlinarith [sq_nonneg (v' + (u * v + v * u - v * v))]
  have hA2 : A ^ 2 ≤ 4 * X ^ 2 := by
    have : 0 ≤ A := by positivity
    nlinarith
  nlinarith

/-! ## Choice of `k` -/

theorem exists_nat_sq_mul_gt (c B : ℝ) (hc : 0 < c) : ∃ k : ℕ, B < c * (k : ℝ) ^ 2 := by
  obtain ⟨k, hk⟩ := exists_nat_gt (max (B / c) 1)
  refine ⟨k, ?_⟩
  have hk1 : (1 : ℝ) ≤ k := le_trans (le_max_right _ _) hk.le
  have : B / c < (k : ℝ) ^ 2 := by
    calc B / c < k := lt_of_le_of_lt (le_max_left _ _) hk
      _ ≤ (k : ℝ) ^ 2 := by nlinarith
  rwa [div_lt_iff₀ hc, mul_comm] at this

/-! ## Proposition 4.1, core -/

variable {K : Type} [Field K]

/-- **Proposition 4.1** (core of (4.1)), arXiv 2612.08971 l.1496. -/
theorem prop41_core {t : ℕ} (T : Set ((ℤ × ℤ) × (ℤ × ℤ) × (Fin (t + t) → K))) (hgt : K → ℝ)
    (xk : ℕ → ℤ × ℤ → Fin t → K) (Hk : ℕ → ℤ × ℤ → ℝ)
    (hone : ∀ b : Fin (t + t) → K, ∃ Nb : ℕ, 0 < Nb ∧
      ∀ n₁ n₂, eisDvd Nb (eisDelta n₁ n₂) → (n₁, n₂, b) ∈ T)
    (htwo : ∃ C : ℝ, ∀ n₁ n₂ b, (n₁, n₂, b) ∈ T → eisDelta n₁ n₂ ≠ 0 → ∀ i,
      hgt (b i) ≤ C * Real.sqrt (eisNorm (eisDelta n₁ n₂)))
    (hup : ∃ C₁ : ℝ, ∀ k n, Hk k n ≤ ∑ i, hgt (xk k n i) + C₁)
    (hlow : ∃ c₀ : ℝ, 0 < c₀ ∧ ∃ C₂ : ℝ, ∀ (k : ℕ) n, 0 < k → n ≠ 0 →
      c₀ * (k : ℝ) ^ 2 * (eisNorm n : ℝ) - C₂ ≤ Hk k n) :
    ∃ k : ℕ, ∀ n₁ n₂, n₂ = eisMul n₁ n₁ ↔ (n₁, n₂, Fin.append (xk k n₁) (xk k n₂)) ∈ T := by
  obtain ⟨C, hC⟩ := htwo
  obtain ⟨C₁, hC₁⟩ := hup
  obtain ⟨c₀, hc₀, C₂, hC₂⟩ := hlow
  set C' := max C 0
  obtain ⟨k, hk⟩ := exists_nat_sq_mul_gt c₀ (t * C' * 20 + |C₁| + |C₂|) hc₀
  refine ⟨k, fun n₁ n₂ => ⟨fun h => ?_, fun hT => ?_⟩⟩
  · obtain ⟨Nb, _, hNb⟩ := hone (Fin.append (xk k n₁) (xk k n₂))
    apply hNb
    have : eisDelta n₁ n₂ = 0 := by simp [eisDelta, h]
    rw [this]; exact ⟨dvd_zero _, dvd_zero _⟩
  · by_contra hne
    have hδ : eisDelta n₁ n₂ ≠ 0 := by
      intro h0; apply hne
      have := congrArg (· + eisMul n₁ n₁) h0
      simpa [eisDelta] using this
    -- pick `j` with maximal norm
    set X : ℤ := max (eisNorm n₁) (eisNorm n₂)
    have hX1 : 1 ≤ X := by
      by_cases h1 : n₁ = 0
      · have h2 : n₂ ≠ 0 := by
          intro h2; apply hδ; simp [eisDelta, h1, h2, eisMul]
        exact le_trans (one_le_eisNorm h2) (le_max_right _ _)
      · exact le_trans (one_le_eisNorm h1) (le_max_left _ _)
    have hNδ := eisNorm_delta_le n₁ n₂ X hX1 (le_max_left _ _) (le_max_right _ _)
    have hXr : (1 : ℝ) ≤ X := by exact_mod_cast hX1
    -- every coordinate of `B_k` has height `≤ 20 C' X`
    have hsq : Real.sqrt (eisNorm (eisDelta n₁ n₂)) ≤ 20 * X := by
      have h0 : (0 : ℝ) ≤ eisNorm (eisDelta n₁ n₂) := by exact_mod_cast eisNorm_nonneg _
      have h1 : (eisNorm (eisDelta n₁ n₂) : ℝ) ≤ 400 * (X : ℝ) ^ 2 := by exact_mod_cast hNδ
      have hs : Real.sqrt (eisNorm (eisDelta n₁ n₂)) ≤ 20 * X := by
        rw [Real.sqrt_le_left (by positivity)]
        nlinarith
      exact hs
    have hb : ∀ i, hgt (Fin.append (xk k n₁) (xk k n₂) i) ≤ C' * (20 * X) := fun i =>
      le_trans (hC n₁ n₂ _ hT hδ i) (by
        have := Real.sqrt_nonneg (eisNorm (eisDelta n₁ n₂) : ℝ)
        calc C * _ ≤ C' * Real.sqrt (eisNorm (eisDelta n₁ n₂)) :=
              mul_le_mul_of_nonneg_right (le_max_left _ _) this
          _ ≤ C' * (20 * X) := mul_le_mul_of_nonneg_left hsq (le_max_right _ _))
    have key : ∀ n, n ≠ 0 → (eisNorm n : ℝ) = X → (∀ i, hgt (xk k n i) ≤ C' * (20 * X)) →
        False := by
      intro n hn hnX hxi
      have hk0 : 0 < k := by
        rcases Nat.eq_zero_or_pos k with h0 | h0
        · subst h0
          have : (0:ℝ) ≤ t * C' * 20 := by positivity
          simp at hk; linarith [abs_nonneg C₁, abs_nonneg C₂]
        · exact h0
      have h1 := hC₂ k n hk0 hn
      have h2 := hC₁ k n
      have h3 : ∑ i, hgt (xk k n i) ≤ t * (C' * (20 * X)) := by
        calc ∑ i, hgt (xk k n i) ≤ ∑ _i : Fin t, C' * (20 * X) := Finset.sum_le_sum fun i _ => hxi i
          _ = t * (C' * (20 * X)) := by simp
      rw [hnX] at h1
      have hC' : 0 ≤ C' := le_max_right _ _
      have : c₀ * (k : ℝ) ^ 2 * X ≤ (t * C' * 20 + |C₁| + |C₂|) * X := by
        have e1 : |C₁| ≤ |C₁| * X := le_mul_of_one_le_right (abs_nonneg _) hXr
        have e2 : |C₂| ≤ |C₂| * X := le_mul_of_one_le_right (abs_nonneg _) hXr
        have s1 : c₀ * (k : ℝ) ^ 2 * X ≤ C₂ + C₁ + t * (C' * (20 * X)) := by linarith
        have s2 : (t * C' * 20 + |C₁| + |C₂|) * (X : ℝ) =
            t * (C' * (20 * X)) + |C₁| * X + |C₂| * X := by ring
        rw [s2]; linarith [le_abs_self C₁, le_abs_self C₂]
      have : (t * C' * 20 + |C₁| + |C₂|) * X < c₀ * (k : ℝ) ^ 2 * X :=
        mul_lt_mul_of_pos_right hk (by linarith)
      linarith
    rcases le_total (eisNorm n₂) (eisNorm n₁) with hle | hle
    · have hX : X = eisNorm n₁ := max_eq_left hle
      have hn : n₁ ≠ 0 := by
        intro h; rw [h] at hX; simp [eisNorm] at hX; omega
      exact key n₁ hn (by rw [hX]) fun i => by have := hb (Fin.castAdd t i); rwa [Fin.append_left] at this
    · have hX : X = eisNorm n₂ := max_eq_right hle
      have hn : n₂ ≠ 0 := by
        intro h; rw [h] at hX; simp [eisNorm] at hX; omega
      exact key n₂ hn (by rw [hX]) fun i => by have := hb (Fin.natAdd t i); rwa [Fin.append_right] at this

end L4
end H10NumberFields

#print axioms H10NumberFields.L4.prop41_core
