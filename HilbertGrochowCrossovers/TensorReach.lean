import Mathlib.RingTheory.MvPolynomial.Homogeneous

namespace TensorReach

open MvPolynomial

variable {σ R : Type*} [CommSemiring R]

theorem lowest_component_mul {f g : MvPolynomial σ R} {a b : ℕ}
    (hf : ∀ d : σ →₀ ℕ, d.degree < a → coeff d f = 0)
    (hg : ∀ d : σ →₀ ℕ, d.degree < b → coeff d g = 0) :
    homogeneousComponent (a + b) (f * g) =
      homogeneousComponent a f * homogeneousComponent b g := by
  classical
  ext d
  rw [coeff_homogeneousComponent]
  by_cases hd : d.degree = a + b
  · rw [if_pos hd, coeff_mul, coeff_mul]
    apply Finset.sum_congr rfl
    intro p hp
    have hpadd : p.1 + p.2 = d := Finset.mem_antidiagonal.mp hp
    have hdegrees : p.1.degree + p.2.degree = a + b := by
      rw [← map_add, hpadd, hd]
    rw [coeff_homogeneousComponent, coeff_homogeneousComponent]
    by_cases h₁ : p.1.degree = a
    · have h₂ : p.2.degree = b := by omega
      simp [h₁, h₂]
    · by_cases hlt : p.1.degree < a
      · simp [h₁, hf _ hlt]
      · have hlt₂ : p.2.degree < b := by omega
        simp [show p.2.degree ≠ b by omega, hg _ hlt₂]
  · rw [if_neg hd]
    exact ((homogeneousComponent_isHomogeneous a f).mul
      (homogeneousComponent_isHomogeneous b g)).coeff_eq_zero hd |>.symm

theorem exists_low_product_coeff [IsDomain R] (f g : MvPolynomial σ R)
    (α β : σ →₀ ℕ) (hf : coeff α f ≠ 0) (hg : coeff β g ≠ 0) :
    ∃ d : σ →₀ ℕ, d.degree ≤ α.degree + β.degree ∧ coeff d (f * g) ≠ 0 := by
  classical
  let P (p : MvPolynomial σ R) (n : ℕ) :=
    ∃ d : σ →₀ ℕ, d.degree = n ∧ coeff d p ≠ 0
  have ef : ∃ n, P f n := ⟨α.degree, α, rfl, hf⟩
  have eg : ∃ n, P g n := ⟨β.degree, β, rfl, hg⟩
  let a := Nat.find ef
  let b := Nat.find eg
  have ha : a ≤ α.degree := Nat.find_min' ef ⟨α, rfl, hf⟩
  have hb : b ≤ β.degree := Nat.find_min' eg ⟨β, rfl, hg⟩
  have hvanish (p : MvPolynomial σ R) (ep : ∃ n, P p n)
      (d : σ →₀ ℕ) (hd : d.degree < Nat.find ep) : coeff d p = 0 := by
    by_contra hn
    exact Nat.find_min ep hd ⟨d, rfl, hn⟩
  have hcomponent (p : MvPolynomial σ R) (ep : ∃ n, P p n) :
      homogeneousComponent (Nat.find ep) p ≠ 0 := by
    obtain ⟨d, hd, hc⟩ := Nat.find_spec ep
    intro hzero
    apply hc
    simpa [coeff_homogeneousComponent, hd] using congrArg (coeff d) hzero
  have hn : homogeneousComponent (a + b) (f * g) ≠ 0 := by
    rw [lowest_component_mul (hvanish f ef) (hvanish g eg)]
    exact mul_ne_zero (hcomponent f ef) (hcomponent g eg)
  obtain ⟨d, hd⟩ := exists_coeff_ne_zero hn
  rw [coeff_homogeneousComponent] at hd
  split at hd
  · rename_i hdeg
    exact ⟨d, hdeg.trans_le (Nat.add_le_add ha hb), hd⟩
  · simp at hd

theorem exists_product_coeff_in_box [IsDomain R] (f g : MvPolynomial σ R)
    (α β : σ →₀ ℕ) (h : ℕ) (hf : coeff α f ≠ 0) (hg : coeff β g ≠ 0)
    (hlarge : α.degree + β.degree < h) :
    ∃ d : σ →₀ ℕ, (∀ i, d i < h) ∧ coeff d (f * g) ≠ 0 := by
  obtain ⟨d, hdeg, hc⟩ := exists_low_product_coeff f g α β hf hg
  exact ⟨d, fun i => ((Finsupp.le_degree i d).trans hdeg).trans_lt hlarge, hc⟩

/-- The nonzero coefficient gives a legal shift in every truncated variable. -/
theorem exists_tensor_reach_shift [Fintype σ] [IsDomain R] (f g : MvPolynomial σ R)
    (α β : σ →₀ ℕ) (h Q : ℕ) (hf : coeff α f ≠ 0) (hg : coeff β g ≠ 0)
    (hα : ∀ i, α i < h) (hβ : ∀ i, β i < h)
    (hQ : 2 * (Fintype.card σ * (h - 1)) + 2 < Q) :
    ∃ d : σ →₀ ℕ, coeff d (f * g) ≠ 0 ∧
      ∀ i, 2 ≤ Q - 1 - d i ∧ Q - 1 - d i < Q ∧ d i + (Q - 1 - d i) = Q - 1 := by
  have degree_le (a : σ →₀ ℕ) (ha : ∀ i, a i < h) :
      a.degree ≤ Fintype.card σ * (h - 1) := by
    rw [Finsupp.degree_eq_sum]
    calc
      ∑ i, a i ≤ ∑ _i : σ, (h - 1) := Finset.sum_le_sum fun i _ => Nat.le_pred_of_lt (ha i)
      _ = Fintype.card σ * (h - 1) := by simp
  have hα' := degree_le α hα
  have hβ' := degree_le β hβ
  have hlarge : α.degree + β.degree < Q - 2 := by omega
  obtain ⟨d, hd, hc⟩ := exists_product_coeff_in_box f g α β (Q - 2) hf hg hlarge
  exact ⟨d, hc, fun i => by have := hd i; omega⟩

end TensorReach
