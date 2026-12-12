import Mathproof.H10NumberFields.R3AFinal
import Mathproof.H10NumberFields.R3DFormalGroup
import Mathproof.H10NumberFields.R2AOmegaAut
import Mathproof.Manin72Full.ApproxLocal

/-!
# Lemma 3.6 of arXiv 2612.08971

* `gap_lemma36_one_proved : R3A.Gap_Lemma36_one` (standard axioms). The formal-group step of the
  paper ("factor the formal series as `Z([c₀]U_j) = Z(U_j)(c₀ + O(Z(U_j)))`") is the CM
  congruence `eis_congr`: for `U` in the first filtration step at `w` and `c = c₁ + c₂ω ∈ O`,
  `w(t([c]U) − c·t(U)) ≥ 5 w(t(U))`, from the valuation-theoretic formal group of
  `ManinKP.Approx` (`nsmul_congr`, `val_add`) and the explicit automorphism
  `[ω](x, y) = (ωx, y)` (`R2A.sigma`). The conjugate congruences are the same statement for the
  valuation `v ∘ σ`; the paper's division argument is `key_val`.
* `Gap_Lemma36_one`'s K1: `LocalCong` counts a point `(0, ±a)` as "reducing to the identity"
  (junk `0⁻¹ = 0` in `xiF`). This is harmless: such points are fixed by `[ω]`, hence torsion,
  hence not in `Λ` (`pt_x_ne_zero`).
* `Gap_Lemma36_two` is reduced to `Gap_Lemma36_two_Frob`: the Frobenius input of the proof
  (CM Frobenius `π ∈ O` of the reduction, twisted by `ζ = λ^{(q-1)/3}`, formula (3.4)) in the
  form "there are `c, d ∈ O \ {0}` with `c + d = 3` such that `[c]` sends `Λ` into the reduction
  kernel of `E_a` at `w` and `[d]` sends `Λ^σ` into that of `E_{σ(a)}`". The rest of the proof of
  Lemma 3.6(2) (the ratios reduce to `n_j` by (3.2)) is proved: `gap_lemma36_two_of_frob`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4D

open WeierstrassCurve WeierstrassCurve.Affine NumberField IsDedekindDomain ManinKP.Approx R3A
open scoped WithZero

/-! ## `InMax` and `ord` in terms of the `ℤᵐ⁰` valuation -/

section Val

variable {M : Type} [Field M] [NumberField M]

theorem inMax_iff (w : HeightOneSpectrum (𝓞 M)) (x : M) :
    R2D.InMax M w x ↔ w.valuation M x < 1 := by
  by_cases hx : x = 0
  · simp [R2D.InMax, hx]
  · have hne : w.valuation M x ≠ 0 := (Valuation.ne_zero_iff _).mpr hx
    simp only [R2D.InMax, hx, false_or, ord]
    rw [neg_pos, WithZero.log_lt_iff_lt_exp hne]
    simp

theorem val_eq_one_of_ord (w : HeightOneSpectrum (𝓞 M)) {x : M} (hx : x ≠ 0)
    (h : ord M w x = 0) : w.valuation M x = 1 := by
  have hne : w.valuation M x ≠ 0 := (Valuation.ne_zero_iff _).mpr hx
  have hl : WithZero.log (w.valuation M x) = 0 := by unfold ord at h; omega
  rw [← WithZero.exp_log hne, hl, WithZero.exp_zero]

end Val

/-! ## Generic valuation facts -/

section Generic

variable {F : Type*} [Field F] (v : Valuation F ℤᵐ⁰)

theorem val_omega {ω : F} (hω : ω ^ 2 + ω + 1 = 0) : v ω = 1 := by
  have h3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have h : v ω ^ 3 = 1 := by rw [← map_pow, h3, map_one]
  rcases lt_trichotomy (v ω) 1 with hl | he | hg
  · exact absurd h (ne_of_lt (pow_lt_one₀ zero_le hl (by norm_num)))
  · exact he
  · exact absurd h (ne_of_gt (one_lt_pow₀ hg (by norm_num)))

theorem val_three_of_six (h6 : v (6 : F) = 1) : v (3 : F) = 1 := by
  have h2 : v (2 : F) ≤ 1 := v_two_le_one v
  have h3 : v (3 : F) ≤ 1 := v_three_le_one v
  have : v (6 : F) = v (2 : F) * v (3 : F) := by rw [← map_mul]; norm_num
  have hle : (1 : ℤᵐ⁰) ≤ v (3 : F) := by
    rw [← h6, this]
    calc v (2 : F) * v (3 : F) ≤ 1 * v (3 : F) := mul_le_mul' h2 le_rfl
      _ = v (3 : F) := one_mul _
  exact le_antisymm h3 hle

/-- `a ≤ b * c` with `c ≠ 0` from `a * c⁻¹ ≤ b`, and conversely (cancellation in `ℤᵐ⁰`). -/
theorem le_of_mul_le_mul_right₀' {a b c : ℤᵐ⁰} (hc : c ≠ 0) (h : a * c ≤ b * c) : a ≤ b := by
  have := mul_le_mul' h (le_refl c⁻¹)
  rwa [mul_inv_cancel_right₀ hc, mul_inv_cancel_right₀ hc] at this

theorem mul_lt_self_of_lt_one {a b : ℤᵐ⁰} (hb : b ≠ 0) (ha : a < 1) : a * b < b := by
  by_contra hcon
  push Not at hcon
  have : 1 * b ≤ a * b := by rwa [one_mul]
  exact absurd (le_of_mul_le_mul_right₀' hb this) (not_le.mpr ha)

theorem mul_lt_one_of_lt_of_le {a b : ℤᵐ⁰} (ha : a < 1) (hb : b ≤ 1) : a * b < 1 :=
  lt_of_le_of_lt (by simpa using mul_le_mul' (le_refl a) hb) ha

/-- Combining two expansions of the same `X`. -/
theorem comb {X c₀ c τ τ₀ : F} (h1 : v (X - c₀ * τ) ≤ v τ ^ 2) (h2 : v (X - c * τ₀) ≤ v τ₀ ^ 2) :
    v (c₀ * τ - c * τ₀) ≤ max (v τ) (v τ₀) ^ 2 := by
  have e : c₀ * τ - c * τ₀ = (X - c * τ₀) - (X - c₀ * τ) := by ring
  rw [e]
  exact Valuation.map_sub_le v (h2.trans (pow_le_pow_left₀ zero_le (le_max_right _ _) 2))
    (h1.trans (pow_le_pow_left₀ zero_le (le_max_left _ _) 2))

/-- `v(c₀ B − c) < max(1, v B)` for `B = τ/τ₀`, from `v(c₀τ − cτ₀) ≤ max(vτ, vτ₀)²`. -/
theorem ratio_bound {c₀ c τ τ₀ : F} (hτ₀ : τ₀ ≠ 0) (hτ₀1 : v τ₀ < 1) (hτ1 : v τ < 1)
    (h1 : v (c₀ * τ - c * τ₀) ≤ max (v τ) (v τ₀) ^ 2) :
    v (c₀ * (τ / τ₀) - c) < max 1 (v (τ / τ₀)) := by
  have hpos : v τ₀ ≠ 0 := (Valuation.ne_zero_iff _).mpr hτ₀
  have hXτ : (c₀ * (τ / τ₀) - c) * τ₀ = c₀ * τ - c * τ₀ := by field_simp
  have hv : v (c₀ * (τ / τ₀) - c) * v τ₀ ≤ max (v τ) (v τ₀) ^ 2 := by
    rw [← map_mul, hXτ]; exact h1
  have hB : v (τ / τ₀) = v τ * (v τ₀)⁻¹ := by rw [map_div₀, div_eq_mul_inv]
  rcases le_total (v τ) (v τ₀) with hle | hle
  · rw [max_eq_right hle, sq] at hv
    have : v (c₀ * (τ / τ₀) - c) ≤ v τ₀ := le_of_mul_le_mul_right₀' hpos hv
    exact lt_of_le_of_lt this (lt_of_lt_of_le hτ₀1 (le_max_left _ _))
  · rw [max_eq_left hle] at hv
    have hτne : v τ ≠ 0 := by
      intro h0; rw [h0] at hle; exact hpos (le_antisymm hle zero_le)
    have hBne : v (τ / τ₀) ≠ 0 := by rw [hB]; exact mul_ne_zero hτne (inv_ne_zero hpos)
    have h' : v (c₀ * (τ / τ₀) - c) ≤ v τ * v (τ / τ₀) := by
      apply le_of_mul_le_mul_right₀' hpos
      calc v (c₀ * (τ / τ₀) - c) * v τ₀ ≤ v τ ^ 2 := hv
        _ = v τ * v (τ / τ₀) * v τ₀ := by
          rw [hB, sq, mul_assoc, mul_assoc, inv_mul_cancel₀ hpos, mul_one]
    exact lt_of_lt_of_le (lt_of_le_of_lt h' (mul_lt_self_of_lt_one hBne hτ1)) (le_max_right _ _)

/-- **The division argument of Lemma 3.6(1).** -/
theorem key_val {τ₀ τ η₀ η c₀ c d₀ d n : F}
    (hτ₀ : τ₀ ≠ 0) (hτ₀1 : v τ₀ < 1) (hτ1 : v τ < 1)
    (hη₀ : η₀ ≠ 0) (hη₀1 : v η₀ < 1) (hη1 : v η < 1)
    (hd₀ : v d₀ ≤ 1) (hn : v n ≤ 1) (h3 : v (3 : F) = 1)
    (hsum0 : c₀ + d₀ = 3) (hsum : c + d = 3 * n)
    (h1 : v (c₀ * τ - c * τ₀) ≤ max (v τ) (v τ₀) ^ 2)
    (h2 : v (d₀ * η - d * η₀) ≤ max (v η) (v η₀) ^ 2)
    (h12 : v (τ / τ₀ - η / η₀) < 1) :
    v (τ / τ₀ - n) < 1 := by
  set B := τ / τ₀ with hBdef
  set C := η / η₀ with hCdef
  have hXB : v (c₀ * B - c) < max 1 (v B) := ratio_bound v hτ₀ hτ₀1 hτ1 h1
  have hXC : v (d₀ * C - d) < max 1 (v C) := ratio_bound v hη₀ hη₀1 hη1 h2
  have hCle : v C ≤ max 1 (v B) := by
    have e : C = B - (B - C) := by ring
    rw [e]
    exact Valuation.map_sub_le v (le_max_right _ _) (h12.le.trans (le_max_left _ _))
  have hXC' : v (d₀ * C - d) < max 1 (v B) :=
    lt_of_lt_of_le hXC (max_le (le_max_left _ _) hCle)
  have hdBC : v (d₀ * (B - C)) < max 1 (v B) := by
    rw [map_mul]
    exact lt_of_lt_of_le (mul_lt_one_of_lt_of_le h12 hd₀ |>.trans_eq' (mul_comm _ _))
      (le_max_left _ _)
  have e : (3 : F) * (B - n) = (c₀ * B - c) + (d₀ * C - d) + d₀ * (B - C) := by
    linear_combination (-B) * hsum0 + hsum
  have hlt : v (B - n) < max 1 (v B) := by
    have : v ((3 : F) * (B - n)) < max 1 (v B) := by
      rw [e]; exact Valuation.map_add_lt v (Valuation.map_add_lt v hXB hXC') hdBC
    rwa [map_mul, h3, one_mul] at this
  rcases le_or_gt (v B) 1 with hB1 | hB1
  · rwa [max_eq_left hB1] at hlt
  · exfalso
    rw [max_eq_right hB1.le, Valuation.map_sub_eq_of_lt_left v (lt_of_le_of_lt hn hB1)] at hlt
    exact lt_irrefl _ hlt

/-- `v(τ/τ₀ − n) < 1` from `v(τ − nτ₀) ≤ v(τ₀)²`. -/
theorem ratio_close {τ₀ τ n : F} (hτ₀ : τ₀ ≠ 0) (hτ₀1 : v τ₀ < 1)
    (h : v (τ - n * τ₀) ≤ v τ₀ ^ 2) : v (τ / τ₀ - n) < 1 := by
  have hpos : v τ₀ ≠ 0 := (Valuation.ne_zero_iff _).mpr hτ₀
  have e : τ / τ₀ - n = (τ - n * τ₀) / τ₀ := by field_simp
  rw [e, map_div₀]
  refine lt_of_le_of_lt ?_ hτ₀1
  calc v (τ - n * τ₀) / v τ₀ ≤ v τ₀ ^ 2 / v τ₀ := by
        rw [div_eq_mul_inv, div_eq_mul_inv]; exact mul_le_mul' h le_rfl
    _ = v τ₀ := by rw [sq, mul_div_assoc, div_self hpos, mul_one]

end Generic

/-! ## The CM formal-group congruence on `y² = x³ + b²` -/

section FG

variable {F : Type} [Field F] [DecidableEq F] (v : Valuation F ℤᵐ⁰) {b : F}

theorem inE1_neg (P : (curveE b).Point) (hP : InE1 v P) : InE1 v (-P) := by
  cases P with
  | zero => show InE1 v (-(0 : (curveE b).Point)); rw [neg_zero]; exact inE1_zero v
  | some x y h =>
    rw [Point.neg_some]
    show 1 < v ((curveE b).negY x y)
    rw [negY_short (R3D.isShort_curveE b), Valuation.map_neg]
    exact hP

theorem a4_le (b : F) : v (curveE b).a₄ ≤ 1 := by
  show v 0 ≤ 1; rw [map_zero]; exact zero_le

/-- Integer multiples: `z • R ∈ E1`, `v(t(z • R) − z t(R)) ≤ v(t R)⁵`, `v(t(z • R)) ≤ v(t R)`. -/
theorem zsmul_congr (hb : v (curveE b).a₆ ≤ 1) {R : (curveE b).Point} (hR : InE1 v R)
    (hnt : ∀ k : ℕ, 0 < k → k • R ≠ 0) (z : ℤ) :
    InE1 v (z • R) ∧ v (tCoord (z • R) - z * tCoord R) ≤ v (tCoord R) ^ 5 ∧
      v (tCoord (z • R)) ≤ v (tCoord R) := by
  have hW := R3D.isShort_curveE b
  have ha := a4_le v b
  rcases Int.eq_nat_or_neg z with ⟨k, rfl | rfl⟩
  · rw [natCast_zsmul, Int.cast_natCast]
    exact ⟨(nsmul_congr v hW ha hb hR hnt k).1, (nsmul_congr v hW ha hb hR hnt k).2,
      nsmul_val_le v hW ha hb hR hnt k⟩
  · rw [neg_smul, natCast_zsmul, tCoord_neg hW, Int.cast_neg, Int.cast_natCast]
    refine ⟨inE1_neg v _ (nsmul_congr v hW ha hb hR hnt k).1, ?_, ?_⟩
    · rw [show -tCoord (k • R) - -(k : F) * tCoord R = -(tCoord (k • R) - k * tCoord R) by ring,
        Valuation.map_neg]
      exact (nsmul_congr v hW ha hb hR hnt k).2
    · rw [Valuation.map_neg]; exact nsmul_val_le v hW ha hb hR hnt k

/-- The formal additivity estimate in the form `v(t(A + B) − tA − tB) ≤ g⁵`. -/
theorem add_congr (hb : v (curveE b).a₆ ≤ 1) {A B : (curveE b).Point} (hA : InE1 v A)
    (hB : InE1 v B) {g : ℤᵐ⁰} (hAg : v (tCoord A) ≤ g) (hBg : v (tCoord B) ≤ g) :
    v (tCoord (A + B) - tCoord A - tCoord B) ≤ g ^ 5 := by
  have hW := R3D.isShort_curveE b
  have ha := a4_le v b
  cases A with
  | zero =>
    show v (tCoord ((0 : (curveE b).Point) + B) - tCoord (0 : (curveE b).Point) - tCoord B) ≤ g ^ 5
    simp
  | some x₁ y₁ h₁ =>
    cases B with
    | zero =>
      show v (tCoord (Point.some x₁ y₁ h₁ + (0 : (curveE b).Point)) - tCoord (Point.some x₁ y₁ h₁)
        - tCoord (0 : (curveE b).Point)) ≤ g ^ 5
      simp
    | some x₂ y₂ h₂ =>
      have h := (val_add v hW ha hb h₁ h₂ hA hB).2
      refine h.trans ?_
      simp only [tCoord_some] at hAg hBg
      calc max (v (x₁ / y₁)) (v (x₂ / y₂)) ^ 4 * v (x₂ / y₂) ≤ g ^ 4 * g :=
            mul_le_mul' (pow_le_pow_left₀ zero_le (max_le hAg hBg) 4) hBg
        _ = g ^ 5 := (pow_succ g 4).symm

variable [CharZero F] {ω : F} (hω : ω ^ 2 + ω + 1 = 0) (hb0 : b ≠ 0)

theorem sigma_zero' : R2A.sigma hω hb0 (Point.zero : (curveE b).Point) = 0 :=
  map_zero (R2A.sigma hω hb0)

theorem inE1_sigma {R : (curveE b).Point} (hR : InE1 v R) : InE1 v (R2A.sigma hω hb0 R) := by
  cases R with
  | zero => rw [sigma_zero']; exact inE1_zero v
  | some x y h => rw [R2A.sigma_some]; exact hR

theorem tCoord_sigma (R : (curveE b).Point) : tCoord (R2A.sigma hω hb0 R) = ω * tCoord R := by
  cases R with
  | zero =>
    rw [sigma_zero']
    show tCoord (0 : (curveE b).Point) = ω * tCoord (0 : (curveE b).Point)
    simp
  | some x y h => rw [R2A.sigma_some, tCoord_some, tCoord_some]; ring

/-- **The CM formal-group congruence** (arXiv 2612.08971 (3.2) and §3.2: `[c]` acts on the
tangent space by `c`): for `R ∈ E1` of infinite order and `c = c₁ + c₂ω ∈ ℤ[ω]`,
`v(t(c₁ • R + c₂ • [ω]R) − (c₁ + c₂ω) t(R)) ≤ v(t R)⁵`. -/
theorem eis_congr (hb : v (curveE b).a₆ ≤ 1) {R : (curveE b).Point} (hR : InE1 v R)
    (hnt : ∀ k : ℕ, 0 < k → k • R ≠ 0)
    (hnt' : ∀ k : ℕ, 0 < k → k • R2A.sigma hω hb0 R ≠ 0) (c : ℤ × ℤ) :
    v (tCoord (c.1 • R + c.2 • R2A.sigma hω hb0 R) - ((c.1 : F) + c.2 * ω) * tCoord R) ≤
      v (tCoord R) ^ 5 := by
  have hvω : v ω = 1 := val_omega v hω
  set S := R2A.sigma hω hb0 R with hSdef
  have hS : InE1 v S := inE1_sigma v hω hb0 hR
  have htS : tCoord S = ω * tCoord R := tCoord_sigma hω hb0 R
  have hvS : v (tCoord S) = v (tCoord R) := by rw [htS, map_mul, hvω, one_mul]
  obtain ⟨hA, hA1, hA2⟩ := zsmul_congr v hb hR hnt c.1
  obtain ⟨hB, hB1, hB2⟩ := zsmul_congr v hb hS hnt' c.2
  rw [hvS] at hB1 hB2
  have hadd := add_congr v hb hA hB hA2 hB2
  have e : tCoord (c.1 • R + c.2 • S) - ((c.1 : F) + c.2 * ω) * tCoord R =
      (tCoord (c.1 • R + c.2 • S) - tCoord (c.1 • R) - tCoord (c.2 • S)) +
        (tCoord (c.1 • R) - c.1 * tCoord R) + (tCoord (c.2 • S) - c.2 * tCoord S) := by
    rw [htS]; ring
  rw [e]
  exact v.map_add_le (v.map_add_le hadd hA1) hB1

end FG

/-! ## The rank-one data: `Λ = O·P₀` -/

section Data

variable {K : Type} [Field K] [NumberField K] (D : RankOneData K)

theorem pt_add (n m : ℤ × ℤ) : D.pt (n + m) = D.pt n + D.pt m := by
  simp only [RankOneData.pt, eisPoint, Prod.fst_add, Prod.snd_add, add_zsmul]; abel

theorem pt_zero : D.pt 0 = 0 := by simp [RankOneData.pt, eisPoint]

theorem pt_nsmul (k : ℕ) (n : ℤ × ℤ) : D.pt (k • n) = k • D.pt n := by
  induction k with
  | zero => simp [pt_zero]
  | succ k ih => rw [succ_nsmul, pt_add, ih, succ_nsmul]

theorem pt_eq_zero_iff (n : ℤ × ℤ) : D.pt n = 0 ↔ n = 0 := by
  constructor
  · intro h
    exact D.pt_injective (show eisPoint D.P₀ D.Q₀ n = eisPoint D.P₀ D.Q₀ 0 from
      h.trans (pt_zero D).symm)
  · rintro rfl; exact pt_zero D

theorem Q₀_eq : D.Q₀ = R2A.sigma D.hω D.ha D.P₀ := by
  obtain ⟨x, y, h, h', hP, hQ⟩ := D.hQ₀
  rw [hQ, hP, R2A.sigma_some]

theorem sigma_pt (n : ℤ × ℤ) : R2A.sigma D.hω D.ha (D.pt n) = D.pt (eisMul (0, 1) n) := by
  have hQ := Q₀_eq D
  have hσQ : R2A.sigma D.hω D.ha D.Q₀ = -(D.P₀ + D.Q₀) := by
    rw [hQ, R2A.add_sigma, neg_neg]
  simp only [RankOneData.pt, eisPoint, map_add, map_zsmul, eisMul]
  rw [hσQ, ← hQ]
  module

theorem pt_eisMul (c n : ℤ × ℤ) :
    D.pt (eisMul c n) = c.1 • D.pt n + c.2 • R2A.sigma D.hω D.ha (D.pt n) := by
  rw [sigma_pt]
  simp only [RankOneData.pt, eisPoint, eisMul]
  module

theorem eisMul_comm (p q : ℤ × ℤ) : eisMul p q = eisMul q p := by
  ext <;> simp [eisMul] <;> ring

theorem eisMul_one_right (p : ℤ × ℤ) : eisMul p (1, 0) = p := by
  ext <;> simp [eisMul]

theorem eisMul_omega_ne {n : ℤ × ℤ} (hn : n ≠ 0) : eisMul (0, 1) n ≠ 0 := by
  intro h
  apply hn
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp [eisMul] at h1 h2
  ext <;> simp <;> omega

theorem nsmul_ne_zero_of_ne {n : ℤ × ℤ} (hn : n ≠ 0) {k : ℕ} (hk : 0 < k) : k • n ≠ 0 := by
  intro h
  apply hn
  have h1 : (k : ℤ) * n.1 = 0 := by
    have := congrArg Prod.fst h; simpa [nsmul_eq_mul] using this
  have h2 : (k : ℤ) * n.2 = 0 := by
    have := congrArg Prod.snd h; simpa [nsmul_eq_mul] using this
  have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast hk.ne'
  exact Prod.ext ((mul_eq_zero.1 h1).resolve_left hk') ((mul_eq_zero.1 h2).resolve_left hk')

theorem nsmul_pt_ne {n : ℤ × ℤ} (hn : n ≠ 0) : ∀ k : ℕ, 0 < k → k • D.pt n ≠ 0 := by
  intro k hk h
  rw [← pt_nsmul, pt_eq_zero_iff] at h
  exact nsmul_ne_zero_of_ne hn hk h

theorem nsmul_sigma_pt_ne {n : ℤ × ℤ} (hn : n ≠ 0) :
    ∀ k : ℕ, 0 < k → k • R2A.sigma D.hω D.ha (D.pt n) ≠ 0 := by
  rw [sigma_pt]; exact nsmul_pt_ne D (eisMul_omega_ne hn)

/-- Points of `Λ` have `x ≠ 0`: `(0, ±a)` is fixed by `[ω]`, and `Λ` is torsion-free. -/
theorem pt_x_ne_zero {n : ℤ × ℤ} {x y : D.M} {h : (curveE D.a).Nonsingular x y}
    (hp : D.pt n = Point.some x y h) : x ≠ 0 := by
  rintro rfl
  have hfix : R2A.sigma D.hω D.ha (D.pt n) = D.pt n := by
    rw [hp, R2A.sigma_some]; congr 1; ring
  rw [sigma_pt] at hfix
  have he : eisMul (0, 1) n = n := D.pt_injective hfix
  have hn : n = 0 := by
    have h1 := congrArg Prod.fst he
    have h2 := congrArg Prod.snd he
    simp [eisMul] at h1 h2
    ext <;> simp <;> omega
  rw [hn, pt_zero] at hp
  cases hp

theorem tCoord_pt_ne_zero (v : Valuation D.M ℤᵐ⁰) (hb : v (D.a ^ 2) ≤ 1) {n : ℤ × ℤ}
    (hn : n ≠ 0) (hE : InE1 v (D.pt n)) : tCoord (D.pt n) ≠ 0 :=
  tCoord_ne_zero_of_inE1 v (R3D.isShort_curveE D.a) (a4_le v D.a) hb hE
    (fun h => hn ((pt_eq_zero_iff D n).1 h))

/-- Reduction to the identity (`v(1/x) < 1`) puts a point of `Λ` in `E1`. -/
theorem inE1_of_xi (v : Valuation D.M ℤᵐ⁰) (hb : v (D.a ^ 2) ≤ 1) (n : ℤ × ℤ)
    (hxi : v (xiF (D.pt n)) < 1) : InE1 v (D.pt n) := by
  generalize hp : D.pt n = P at hxi ⊢
  cases P with
  | zero => exact inE1_zero v
  | some x y h =>
    have hx0 := pt_x_ne_zero D hp
    show 1 < v y
    have hxi' : v x⁻¹ < 1 := hxi
    have hx : 1 < v x := (Valuation.one_lt_val_iff v hx0).mpr hxi'
    have hc : y ^ 2 = x ^ 3 + 0 * x + D.a ^ 2 := by
      have := (R2A.nonsingular_iff D.ha x y).1 h; linear_combination this
    exact one_lt_vy_of_one_lt_vx v (by simp) hb hc hx

/-! ### `O ⊆ M` -/

theorem eisM_add (p q : ℤ × ℤ) : D.eisM (p + q) = D.eisM p + D.eisM q := by
  simp only [RankOneData.eisM, Prod.fst_add, Prod.snd_add]; push_cast; ring

theorem eisM_sub (p q : ℤ × ℤ) : D.eisM (p - q) = D.eisM p - D.eisM q := by
  simp only [RankOneData.eisM, Prod.fst_sub, Prod.snd_sub]; push_cast; ring

theorem eisM_zsmul (k : ℤ) (p : ℤ × ℤ) : D.eisM (k • p) = k * D.eisM p := by
  simp only [RankOneData.eisM, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; push_cast; ring

theorem eisM_mul (p q : ℤ × ℤ) : D.eisM (eisMul p q) = D.eisM p * D.eisM q := by
  simp only [RankOneData.eisM, eisMul]
  push_cast
  linear_combination (-((p.2 : D.M) * (q.2 : D.M))) * D.hω

theorem eisM_one : D.eisM (1, 0) = 1 := by simp [RankOneData.eisM]

theorem sigma_eisM (p : ℤ × ℤ) : D.σ (D.eisM p) = D.eisM p := by
  simp [RankOneData.eisM, D.hσω]

theorem val_eisM_le (v : Valuation D.M ℤᵐ⁰) (p : ℤ × ℤ) : v (D.eisM p) ≤ 1 := by
  unfold RankOneData.eisM
  refine v.map_add_le (v_intCast_le_one v _) ?_
  rw [map_mul, val_omega v D.hω, mul_one]
  exact v_intCast_le_one v _

/-- The CM congruence for `Λ`: `v(t([c]U) − c·t(U)) ≤ v(t U)²` for `U = [n]P₀ ∈ E1`. -/
theorem fg_pt (v : Valuation D.M ℤᵐ⁰) (hb : v (D.a ^ 2) ≤ 1) (n c : ℤ × ℤ)
    (hn : InE1 v (D.pt n)) :
    v (tCoord (D.pt (eisMul c n)) - D.eisM c * tCoord (D.pt n)) ≤ v (tCoord (D.pt n)) ^ 2 := by
  by_cases h0 : n = 0
  · subst h0
    have : eisMul c 0 = 0 := by ext <;> simp [eisMul]
    rw [this, pt_zero]
    simp
  · rw [pt_eisMul]
    have h5 := eis_congr v D.hω D.ha hb hn (nsmul_pt_ne D h0) (nsmul_sigma_pt_ne D h0) c
    have hτ1 : v (tCoord (D.pt n)) ≤ 1 :=
      (tCoord_val_lt_one v (R3D.isShort_curveE D.a) (a4_le v D.a) hb hn).le
    refine h5.trans ?_
    rw [show (5 : ℕ) = 2 + 3 from rfl, pow_add]
    exact mul_le_of_le_one_right' (pow_le_one₀ zero_le hτ1)

/-- The valuation `v ∘ σ` (the place `σ⁻¹ w`). -/
noncomputable def vσ (v : Valuation D.M ℤᵐ⁰) : Valuation D.M ℤᵐ⁰ :=
  v.comap D.σ.toRingEquiv.toRingHom

theorem vσ_apply (v : Valuation D.M ℤᵐ⁰) (x : D.M) : vσ D v x = v (D.σ x) := rfl

theorem zF_eq (P : (curveE D.a).Point) : zF P = -tCoord P := by
  cases P with
  | zero => show (0 : D.M) = -(0 : D.M); rw [neg_zero]
  | some x y h => show -x / y = -(x / y); rw [neg_div]

/-- The local facts at a good place `w`. -/
structure GoodVals (w : HeightOneSpectrum (𝓞 D.M)) : Prop where
  hb : w.valuation D.M (D.a ^ 2) ≤ 1
  hb' : vσ D (w.valuation D.M) (D.a ^ 2) ≤ 1
  h3 : w.valuation D.M (3 : D.M) = 1

theorem goodVals {w : HeightOneSpectrum (𝓞 D.M)} (hw : D.GoodAt w) : GoodVals D w := by
  obtain ⟨h6, ha, hσa⟩ := hw
  have hva : w.valuation D.M D.a = 1 := val_eq_one_of_ord w D.ha ha
  have hσa0 : D.σ D.a ≠ 0 := (map_ne_zero D.σ).mpr D.ha
  have hvσa : w.valuation D.M (D.σ D.a) = 1 := val_eq_one_of_ord w hσa0 hσa
  have h60 : (6 : D.M) ≠ 0 := by norm_num
  refine ⟨?_, ?_, ?_⟩
  · rw [map_pow, hva, one_pow]
  · rw [vσ_apply, map_pow, map_pow, hvσa, one_pow]
  · exact val_three_of_six _ (val_eq_one_of_ord w h60 h6)

end Data

/-! ## Lemma 3.6(1) -/

/-- **`Gap_Lemma36_one` is proved** (arXiv 2612.08971 Lemma 3.6(1)). -/
theorem gap_lemma36_one_proved : Gap_Lemma36_one := by
  intro K _ _ D w n₁ n₂ hw hL
  obtain ⟨c, d, hcd, hc0, hd0, hred, hB1, hB2, hsq⟩ := hL
  have G := goodVals D hw
  set v := w.valuation D.M with hvdef
  set v' := vσ D v with hv'def
  -- every `U_j`, `V_j` is in `E1` (at `v`, resp. `v ∘ σ`)
  have hU : ∀ j, InE1 v (D.pt (c j)) := fun j =>
    inE1_of_xi D v G.hb (c j) ((inMax_iff w _).1 (hred j).1)
  have hV : ∀ j, InE1 v' (D.pt (d j)) := fun j =>
    inE1_of_xi D v' G.hb' (d j) (by rw [vσ_apply]; exact (inMax_iff w _).1 (hred j).2)
  have hW := R3D.isShort_curveE D.a
  have hτ₀ : tCoord (D.pt (c 0)) ≠ 0 := tCoord_pt_ne_zero D v G.hb hc0 (hU 0)
  have hη₀ : tCoord (D.pt (d 0)) ≠ 0 := tCoord_pt_ne_zero D v' G.hb' hd0 (hV 0)
  have hτlt : ∀ j, v (tCoord (D.pt (c j))) < 1 := fun j =>
    tCoord_val_lt_one v hW (a4_le v D.a) G.hb (hU j)
  have hηlt : ∀ j, v' (tCoord (D.pt (d j))) < 1 := fun j =>
    tCoord_val_lt_one v' hW (a4_le v' D.a) G.hb' (hV j)
  have hsum0 : D.eisM (c 0) + D.eisM (d 0) = 3 := by
    rw [← eisM_add, hcd 0]; simp [idx3, RankOneData.eisM]
  -- the congruence `B_j ≡ n_j` for `j = 1, 2`
  have key : ∀ j : Fin 3, v (D.Bq c j - D.eisM (idx3 n₁ n₂ j)) < 1 := by
    intro j
    have hsum : D.eisM (c j) + D.eisM (d j) = 3 * D.eisM (idx3 n₁ n₂ j) := by
      rw [← eisM_add, hcd j, eisM_zsmul]; push_cast; ring
    -- the `U` side
    have h1 : v (D.eisM (c 0) * tCoord (D.pt (c j)) - D.eisM (c j) * tCoord (D.pt (c 0))) ≤
        max (v (tCoord (D.pt (c j)))) (v (tCoord (D.pt (c 0)))) ^ 2 := by
      have a1 := fg_pt D v G.hb (c j) (c 0) (hU j)
      have a2 := fg_pt D v G.hb (c 0) (c j) (hU 0)
      rw [eisMul_comm] at a2
      exact comb v a1 a2
    -- the `V` side, transported by `σ`
    have h2' : v' (D.eisM (d 0) * tCoord (D.pt (d j)) - D.eisM (d j) * tCoord (D.pt (d 0))) ≤
        max (v' (tCoord (D.pt (d j)))) (v' (tCoord (D.pt (d 0)))) ^ 2 := by
      have a1 := fg_pt D v' G.hb' (d j) (d 0) (hV j)
      have a2 := fg_pt D v' G.hb' (d 0) (d j) (hV 0)
      rw [eisMul_comm] at a2
      exact comb v' a1 a2
    have h2 : v (D.eisM (d 0) * D.σ (tCoord (D.pt (d j))) -
        D.eisM (d j) * D.σ (tCoord (D.pt (d 0)))) ≤
        max (v (D.σ (tCoord (D.pt (d j))))) (v (D.σ (tCoord (D.pt (d 0))))) ^ 2 := by
      have := h2'
      simp only [hv'def, vσ_apply, map_sub, map_mul, sigma_eisM] at this
      exact this
    have hB : D.Bq c j = tCoord (D.pt (c j)) / tCoord (D.pt (c 0)) := by
      simp only [RankOneData.Bq, zF_eq, neg_div_neg_eq]
    have hC : D.Cq d j = D.σ (tCoord (D.pt (d j))) / D.σ (tCoord (D.pt (d 0))) := by
      simp only [RankOneData.Cq, zF_eq, neg_div_neg_eq, map_div₀]
    rw [hB]
    by_cases hj : j = 0
    · subst hj
      rw [div_self hτ₀]
      simp [idx3, eisM_one]
    · have h12 : v (tCoord (D.pt (c j)) / tCoord (D.pt (c 0)) -
          D.σ (tCoord (D.pt (d j))) / D.σ (tCoord (D.pt (d 0)))) < 1 := by
        rw [← hB, ← hC]
        rcases (show j = 1 ∨ j = 2 by fin_cases j <;> simp_all) with rfl | rfl
        · exact (inMax_iff w _).1 hB1
        · exact (inMax_iff w _).1 hB2
      exact key_val v hτ₀ (hτlt 0) (hτlt j) ((map_ne_zero D.σ).mpr hη₀)
        (by rw [← vσ_apply]; exact hηlt 0) (by rw [← vσ_apply]; exact hηlt j)
        (val_eisM_le D v _) (val_eisM_le D v _) G.h3 hsum0 hsum h1 h2 h12
  -- the square congruence
  have k1 := key 1
  have k2 := key 2
  simp only [idx3, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons] at k1 k2
  have hsq' : v (D.Bq c 1 ^ 2 - D.Bq c 2) < 1 := (inMax_iff w _).1 hsq
  rw [inMax_iff, eisDelta, eisM_sub, eisM_mul]
  set B₁ := D.Bq c 1
  set B₂ := D.Bq c 2
  have hB1le : v (B₁ + D.eisM n₁) ≤ 1 := by
    have e : B₁ + D.eisM n₁ = (B₁ - D.eisM n₁) + 2 * D.eisM n₁ := by ring
    rw [e]
    refine v.map_add_le k1.le ?_
    rw [map_mul]
    exact (mul_le_mul' (v_two_le_one v) (val_eisM_le D v _)).trans_eq (one_mul 1)
  have e : D.eisM n₂ - D.eisM n₁ * D.eisM n₁ =
      -(B₁ ^ 2 - B₂) - (B₂ - D.eisM n₂) + (B₁ - D.eisM n₁) * (B₁ + D.eisM n₁) := by ring
  rw [e]
  refine Valuation.map_add_lt v (Valuation.map_sub_lt v ?_ k2) ?_
  · rw [Valuation.map_neg]; exact hsq'
  · rw [map_mul]; exact mul_lt_one_of_lt_of_le k1 hB1le

/-! ## Lemma 3.6(2): reduction to the Frobenius input -/

/-- **Gap: the Frobenius input of Lemma 3.6(2)** (arXiv 2612.08971 pp. 18–19, proof of
Lemma 3.6(2): the `q`-power Frobenius of the reduction of `E_a` at `w` lies in `O` (CM by
`ℤ[ζ₃]`, `ℚ(ζ₃)` is its own centralizer in `End⁰`), call it `π`; the twist to `E_{σ(a)}`
conjugates it to `ζπ` with `ζ = λ^{(q−1)/3} ≠ 1` (`λ` a non-cube); formula (3.4)
`c = (1 − ζ)(1 − π)`, `d = (1 − ζ⁻¹)(1 − ζπ)`, `c + d = 3`, and `1 − π`, `1 − ζπ` kill the
points of the two reductions over `k_w`). Stated on `Λ`: `[c]` maps `Λ` into the reduction kernel
of `E_a` at `w` and `[d]` maps `Λ` into the reduction kernel at `σ⁻¹w` (i.e. `Λ^σ` into that of
`E_{σ(a)}` at `w`). Silverman AEC II.10 (CM over finite fields), Deuring. -/
def Gap_Lemma36_two_Frob : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : RankOneData K) (w : HeightOneSpectrum (𝓞 D.M)),
    D.GoodAt w → NonCubeAt w (D.σ D.a / D.a) →
      ∃ c d : ℤ × ℤ, c + d = (3, 0) ∧ c ≠ 0 ∧ d ≠ 0 ∧ ∀ n : ℤ × ℤ,
        R2D.InMax D.M w (xiF (D.pt (eisMul c n))) ∧
          R2D.InMax D.M w (D.σ (xiF (D.pt (eisMul d n))))

theorem eisMul_add_left (p q n : ℤ × ℤ) : eisMul (p + q) n = eisMul p n + eisMul q n := by
  ext <;> simp [eisMul] <;> ring

theorem eisMul_three (n : ℤ × ℤ) : eisMul (3, 0) n = (3 : ℤ) • n := by
  ext <;> simp [eisMul]

/-- **`Gap_Lemma36_two` from the Frobenius input** (the ratios reduce to `n_j` by (3.2)). -/
theorem gap_lemma36_two_of_frob (gF : Gap_Lemma36_two_Frob) : Gap_Lemma36_two := by
  intro K _ _ D w n₁ n₂ hw hl hδ
  obtain ⟨c, d, hcd, hc0, hd0, hred⟩ := gF K D w hw hl
  have G := goodVals D hw
  set v := w.valuation D.M with hvdef
  set v' := vσ D v with hv'def
  have hW := R3D.isShort_curveE D.a
  refine ⟨fun j => eisMul c (idx3 n₁ n₂ j), fun j => eisMul d (idx3 n₁ n₂ j), ?_, ?_, ?_,
    fun j => hred _, ?_⟩
  · intro j; rw [← eisMul_add_left, hcd, eisMul_three]
  · simp only [idx3, Matrix.cons_val_zero]; rw [eisMul_one_right]; exact hc0
  · simp only [idx3, Matrix.cons_val_zero]; rw [eisMul_one_right]; exact hd0
  -- `U₀ = [c]P₀`, `V₀ = [d]P₀` in `E1`
  have hU0 : InE1 v (D.pt c) := by
    have := inE1_of_xi D v G.hb (eisMul c (1, 0)) ((inMax_iff w _).1 (hred (1, 0)).1)
    rwa [eisMul_one_right] at this
  have hV0 : InE1 v' (D.pt d) := by
    have := inE1_of_xi D v' G.hb' (eisMul d (1, 0))
      (by rw [vσ_apply]; exact (inMax_iff w _).1 (hred (1, 0)).2)
    rwa [eisMul_one_right] at this
  have hτ₀ : tCoord (D.pt c) ≠ 0 := tCoord_pt_ne_zero D v G.hb hc0 hU0
  have hη₀ : tCoord (D.pt d) ≠ 0 := tCoord_pt_ne_zero D v' G.hb' hd0 hV0
  have hτ1 : v (tCoord (D.pt c)) < 1 := tCoord_val_lt_one v hW (a4_le v D.a) G.hb hU0
  have hη1 : v' (tCoord (D.pt d)) < 1 := tCoord_val_lt_one v' hW (a4_le v' D.a) G.hb' hV0
  -- `B_j ≡ n_j` and `C_j ≡ n_j`
  have hBj : ∀ m : ℤ × ℤ,
      v (zF (D.pt (eisMul c m)) / zF (D.pt (eisMul c (1, 0))) - D.eisM m) < 1 := by
    intro m
    rw [zF_eq, zF_eq, neg_div_neg_eq, eisMul_one_right, eisMul_comm]
    exact ratio_close v hτ₀ hτ1 (fg_pt D v G.hb c m hU0)
  have hCj : ∀ m : ℤ × ℤ,
      v (D.σ (zF (D.pt (eisMul d m)) / zF (D.pt (eisMul d (1, 0)))) - D.eisM m) < 1 := by
    intro m
    rw [← sigma_eisM D m, ← map_sub, ← vσ_apply, ← hv'def]
    rw [zF_eq, zF_eq, neg_div_neg_eq, eisMul_one_right, eisMul_comm]
    exact ratio_close v' hη₀ hη1 (fg_pt D v' G.hb' d m hV0)
  have hBC : ∀ m : ℤ × ℤ, R2D.InMax D.M w
      (zF (D.pt (eisMul c m)) / zF (D.pt (eisMul c (1, 0))) -
        D.σ (zF (D.pt (eisMul d m)) / zF (D.pt (eisMul d (1, 0))))) := by
    intro m
    rw [inMax_iff]
    have e : zF (D.pt (eisMul c m)) / zF (D.pt (eisMul c (1, 0))) -
        D.σ (zF (D.pt (eisMul d m)) / zF (D.pt (eisMul d (1, 0)))) =
        (zF (D.pt (eisMul c m)) / zF (D.pt (eisMul c (1, 0))) - D.eisM m) -
          (D.σ (zF (D.pt (eisMul d m)) / zF (D.pt (eisMul d (1, 0)))) - D.eisM m) := by ring
    rw [e]
    exact Valuation.map_sub_lt v (hBj m) (hCj m)
  refine ⟨hBC n₁, hBC n₂, ?_⟩
  -- the square congruence
  simp only [RankOneData.Bq, idx3, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  rw [inMax_iff]
  have k1 := hBj n₁
  have k2 := hBj n₂
  set B₁ := zF (D.pt (eisMul c n₁)) / zF (D.pt (eisMul c (1, 0)))
  set B₂ := zF (D.pt (eisMul c n₂)) / zF (D.pt (eisMul c (1, 0)))
  have hδ' : v (D.eisM n₂ - D.eisM n₁ * D.eisM n₁) < 1 := by
    have := (inMax_iff w _).1 hδ
    rwa [eisDelta, eisM_sub, eisM_mul] at this
  have hB1le : v (B₁ + D.eisM n₁) ≤ 1 := by
    have e : B₁ + D.eisM n₁ = (B₁ - D.eisM n₁) + 2 * D.eisM n₁ := by ring
    rw [e]
    refine v.map_add_le k1.le ?_
    rw [map_mul]
    exact (mul_le_mul' (v_two_le_one v) (val_eisM_le D v _)).trans_eq (one_mul 1)
  have e : B₁ ^ 2 - B₂ = (B₁ - D.eisM n₁) * (B₁ + D.eisM n₁) -
      (D.eisM n₂ - D.eisM n₁ * D.eisM n₁) - (B₂ - D.eisM n₂) := by ring
  rw [e]
  refine Valuation.map_sub_lt v (Valuation.map_sub_lt v ?_ hδ') k2
  rw [map_mul]; exact mul_lt_one_of_lt_of_le k1 hB1le

/-! ## Non-vacuity of the Frobenius gap's conclusion -/

/-- The conclusion of `Gap_Lemma36_two_Frob` is not trivially satisfiable by `c = 3, d = 0`
(excluded) and forces both `c` and `d` nonzero: `c + d = 3` with `c, d ≠ 0`, e.g. `c = 1 - ω`,
`d = 2 + ω` (`(1, -1) + (2, 1) = (3, 0)`) is the shape of (3.4) for `π = 0`. -/
example : ((1, -1) : ℤ × ℤ) + (2, 1) = (3, 0) := by decide

end R4D
end H10NumberFields

#print axioms H10NumberFields.R4D.gap_lemma36_one_proved
#print axioms H10NumberFields.R4D.gap_lemma36_two_of_frob
