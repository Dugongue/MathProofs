import ParabolicOffDiagonal

namespace Manin.ParabolicFourier

open Manin.FourierInfrastructure
open Filter
open scoped BigOperators

theorem harmonicScore_one (θ : Torus) (n : ℕ) (x v ξ : Torus) :
    harmonicScore θ n 1 x v ξ = charExp v * kernel n (x - ξ) := by
  simp [harmonicScore_eq, meanRange, UniformQuadraticWeyl.quadratic, kernel]

noncomputable def trigPoly (S : Finset ℤ) (c : ℤ → ℂ) (z : Torus) : ℂ :=
  ∑ r ∈ S, c r * charExp (r • z)

noncomputable def meanSampleError (θ : Torus) (n : ℕ) (S : Finset ℤ)
    (c : ℤ → ℂ) (x v : Torus) : ℝ :=
  (n : ℝ)⁻¹ * ∑ i : Fin n,
    ‖sign (word θ n x v i) - trigPoly S c (phase θ x v i.val)‖

theorem score_approximation (θ : Torus) (n : ℕ) (S : Finset ℤ) (c : ℤ → ℂ)
    (x v ξ : Torus) :
    ‖testScore θ n (word θ n x v) ξ - ∑ r ∈ S, c r * harmonicScore θ n r x v ξ‖
      ≤ meanSampleError θ n S c x v := by
  have hsplit :
      (∑ r ∈ S, c r * harmonicScore θ n r x v ξ) =
        (n : ℂ)⁻¹ * ∑ i : Fin n, trigPoly S c (phase θ x v i.val) *
          charExp (-(i.val • ξ + i.val^2 • θ)) := by
    simp only [harmonicScore, mean, trigPoly]
    simp_rw [mul_left_comm (c _) ((n : ℂ)⁻¹), ← Finset.mul_sum]
    congr 1
    simp_rw [Finset.mul_sum, ← mul_assoc]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_mul]
  rw [hsplit]
  simp only [testScore, mean, ← mul_sub, ← Finset.sum_sub_distrib, norm_mul, norm_inv,
    Complex.norm_natCast, meanSampleError]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum ?_)
  intro i _
  rw [← sub_mul, norm_mul, norm_charExp, mul_one]

theorem finite_off_diagonal_small (θ : ℝ) (hθ : Irrational θ) (S : Finset ℤ)
    (c : ℤ → ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x v ξ : Torus,
      ‖∑ r ∈ S.erase 1, c r * harmonicScore (θ : Torus) n r x v ξ‖ ≤ ε := by
  classical
  let D := (∑ r ∈ S.erase 1, ‖c r‖) + 1
  have hD : 0 < D := by
    unfold D
    positivity
  have hfinite : ∀ᶠ n : ℕ in atTop,
      ∀ r ∈ S.erase 1, ∀ x v ξ : Torus,
        ‖harmonicScore (θ : Torus) n r x v ξ‖ < ε / D := by
    rw [eventually_all_finset]
    intro r hr
    rw [eventually_atTop]
    exact uniform_off_diagonal θ hθ r (Finset.mem_erase.mp hr).1 _ (div_pos hε hD)
  obtain ⟨N, hN⟩ := eventually_atTop.mp hfinite
  refine ⟨N, fun n hn x v ξ => ?_⟩
  calc
    _ ≤ ∑ r ∈ S.erase 1, ‖c r‖ * (ε / D) := by
      apply (norm_sum_le _ _).trans
      apply Finset.sum_le_sum
      intro r hr
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_left (hN n hn r hr x v ξ).le (norm_nonneg _)
    _ ≤ ε := by
      rw [← Finset.sum_mul]
      calc
        _ ≤ D * (ε / D) :=
          mul_le_mul_of_nonneg_right (by unfold D; linarith) (by positivity)
        _ = ε := by field_simp

/-- After uniform irrational cancellation the only approximation input is
the averaged absolute error of a fixed finite trigonometric polynomial. -/
theorem eventual_separation_of_sample_approximation (θ : ℝ) (hθ : Irrational θ)
    (S : Finset ℤ) (c : ℤ → ℂ) (h1 : 1 ∈ S)
    (hc0 : (55 : ℝ) / 100 ≤ ‖c 1‖) (hc1 : ‖c 1‖ ≤ 1)
    (hApp : ∃ N : ℕ, ∀ n ≥ N, ∀ x v : Torus,
      meanSampleError (θ : Torus) n S c x v ≤ 15 / 100) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x v x' v' : Torus,
      word (θ : Torus) n x v = word (θ : Torus) n x' v' → dist x x' < (10 : ℝ) / n := by
  classical
  obtain ⟨N, hN⟩ := hApp
  obtain ⟨M, hM⟩ := finite_off_diagonal_small θ hθ S c (ε := 1 / 100) (by norm_num)
  refine ⟨max 1 (max N M), ?_⟩
  intro n hn x v x' v' heq
  have hn0 : n ≠ 0 := by omega
  refine separation_of_spectral_error (θ : Torus) n hn0 (c 1) hc0 hc1 ?_ x v x' v' heq
  intro u w ξ
  have hsplit := Finset.sum_erase_add S (fun r => c r * harmonicScore (θ : Torus) n r u w ξ) h1
  rw [harmonicScore_one] at hsplit
  have hsplit' :
      (∑ r ∈ S, c r * harmonicScore (θ : Torus) n r u w ξ) =
      (∑ r ∈ S.erase 1, c r * harmonicScore (θ : Torus) n r u w ξ) +
        c 1 * charExp w * kernel n (u-ξ) := by
    rw [← hsplit, mul_assoc]
  have ha := score_approximation (θ : Torus) n S c u w ξ
  have hb := hN n (by omega) u w
  have hc := hM n (by omega) u w ξ
  rw [hsplit'] at ha
  calc
    _ ≤ ‖testScore (θ : Torus) n (word (θ : Torus) n u w) ξ -
        ((∑ r ∈ S.erase 1, c r * harmonicScore (θ : Torus) n r u w ξ) +
          c 1 * charExp w * kernel n (u-ξ))‖ +
        ‖∑ r ∈ S.erase 1, c r * harmonicScore (θ : Torus) n r u w ξ‖ := by
          let A := testScore (θ : Torus) n (word (θ : Torus) n u w) ξ
          let B := ∑ r ∈ S.erase 1, c r * harmonicScore (θ : Torus) n r u w ξ
          let C := c 1 * charExp w * kernel n (u-ξ)
          change ‖A-C‖ ≤ ‖A-(B+C)‖ + ‖B‖
          have heq : A-C = (A-(B+C))+B := by abel
          exact heq.symm ▸ norm_add_le (A-(B+C)) B
    _ ≤ _ := by linarith

end Manin.ParabolicFourier
