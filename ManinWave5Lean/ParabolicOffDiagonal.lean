import UniformQuadraticWeyl
import ParabolicFourierSeparation

namespace Manin.ParabolicFourier

open Manin.FourierInfrastructure
open Manin.UniformQuadraticWeyl
open scoped BigOperators

noncomputable def meanRange (q a : Torus) (n : ℕ) : ℂ :=
  mean n (fun i => charExp (quadratic q a i.val))

theorem meanRange_eq (q a : Torus) (n : ℕ) :
    meanRange q a n = charExp (q-a) * meanIcc q (a-2 • q) n := by
  unfold meanRange mean meanIcc
  rw [mul_left_comm]
  congr 1
  rw [Finset.mul_sum]
  rw [Fin.sum_univ_eq_sum_range (fun i => charExp (quadratic q a i)),
    show Finset.Icc 1 n = Finset.Ico 1 (n+1) from rfl, Finset.sum_Ico_eq_sum_range]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [← charExp_add]
  congr 1
  unfold quadratic
  simp only [Int.natCast_add, Int.natCast_one, ← natCast_zsmul]
  module

theorem uniform_range (θ : ℝ) (hθ : Irrational θ) :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ a : Torus,
      ‖meanRange (θ : Torus) a n‖ < ε := by
  intro ε hε
  obtain ⟨N, hN⟩ := uniform_irrational_weyl θ hθ ε hε
  refine ⟨N, fun n hn a => ?_⟩
  simpa only [meanRange_eq, norm_mul, norm_charExp, one_mul] using
    hN n hn (a - 2 • (θ : Torus))

noncomputable def harmonicScore (θ : Torus) (n : ℕ) (r : ℤ) (x v ξ : Torus) : ℂ :=
  mean n (fun i => charExp (r • phase θ x v i.val) *
    charExp (-(i.val • ξ + i.val^2 • θ)))

theorem harmonicScore_eq (θ : Torus) (n : ℕ) (r : ℤ) (x v ξ : Torus) :
    harmonicScore θ n r x v ξ =
      charExp (r • v) * meanRange ((r-1) • θ) (r • x - ξ) n := by
  unfold harmonicScore meanRange mean
  rw [mul_left_comm]
  congr 1
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  dsimp only
  rw [← charExp_add, ← charExp_add]
  congr 1
  unfold phase quadratic
  simp only [← natCast_zsmul, Int.natCast_pow]
  module

theorem uniform_off_diagonal (θ : ℝ) (hθ : Irrational θ) (r : ℤ) (hr : r ≠ 1) :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x v ξ : Torus,
      ‖harmonicScore (θ : Torus) n r x v ξ‖ < ε := by
  intro ε hε
  have hh : Irrational ((r-1 : ℤ) * θ) :=
    irrational_intCast_mul_iff.mpr ⟨sub_ne_zero.mpr hr, hθ⟩
  obtain ⟨N,hN⟩ := uniform_range _ hh ε hε
  refine ⟨N, fun n hn x v ξ => ?_⟩
  have hc : ((((r-1 : ℤ) : ℝ) * θ : ℝ) : Torus) = (r-1) • (θ : Torus) := by
    rw [← AddCircle.coe_zsmul, zsmul_eq_mul]
  simpa only [harmonicScore_eq, norm_mul, norm_charExp, one_mul, ← hc] using
    hN n hn (r • x - ξ)

end Manin.ParabolicFourier
