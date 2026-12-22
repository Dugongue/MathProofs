import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Balanced edge certificates for enclosing balls.
Inspired by the rectangular dual triangle argument of Alman, Conner,
Michałek and Vassilevska Williams, Hexagon 2612.05793v1. -/
open scoped RealInnerProductSpace
namespace HexDisk
variable {E ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [Fintype ι]

theorem balanced_bound (p v : ι → E) (z : E) (R : ℝ)
    (hp : ∀ i, ‖p i - z‖ ≤ R) (hv : ∑ i, v i = 0) :
    ∑ i, ⟪p i, v i⟫ ≤ R * ∑ i, ‖v i‖ := by
  calc
    _ = ∑ i, ⟪p i - z, v i⟫ := by
      simp only [inner_sub_left, Finset.sum_sub_distrib, ← inner_sum, hv, inner_zero_right, sub_zero]
    _ ≤ _ := by
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ =>
        (real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_right (hp i) (norm_nonneg _))

/-- The rectangular dual triangle estimate extends to any disjoint union
of oriented cycles, in an arbitrary real inner product space. -/
theorem cycle_bound (σ : Equiv.Perm ι) (p x : ι → E) (z : E) (R : ℝ)
    (hp : ∀ i, ‖p i - z‖ ≤ R) :
    ∑ i, ⟪p i - p (σ.symm i), x i⟫ ≤ R * ∑ i, ‖x i - x (σ i)‖ := by
  have h : ∑ i, (x i - x (σ i)) = 0 := by
    rw [Finset.sum_sub_distrib, Equiv.sum_comp σ x, sub_self]
  have e : ∑ i, ⟪p (σ.symm i), x i⟫ = ∑ i, ⟪p i, x (σ i)⟫ := by
    simpa only [Equiv.symm_apply_apply] using
      (Equiv.sum_comp σ (fun i => ⟪p (σ.symm i), x i⟫)).symm
  have b := balanced_bound p (fun i => x i - x (σ i)) z R hp h
  simp only [inner_sub_left, inner_sub_right, Finset.sum_sub_distrib, e] at b ⊢
  exact b

/-- Quantitative rigidity allowing both radial errors and imperfect balance.
The mean square radius controls how far any competing center can move. -/
theorem center_stability (p : ι → E) (z y : E) (C : ℝ) (t : ι → ℝ)
    (hy : ∀ i, ‖p i - y‖ ≤ C) (ht : ∀ i, 0 ≤ t i) (hs : ∑ i, t i = 1) :
    (∑ i, t i * ‖p i - z‖ ^ 2) + ‖y - z‖ ^ 2 ≤
      C ^ 2 + 2 * ‖∑ i, t i • (p i - z)‖ * ‖y - z‖ := by
  have h : (∑ i, t i * ‖p i - z‖ ^ 2) + ‖y - z‖ ^ 2 -
      2 * ⟪∑ i, t i • (p i - z), y - z⟫ ≤ C ^ 2 := by
    calc
      _ = (∑ i, t i * ‖p i - z‖ ^ 2) + (∑ i, t i * ‖y - z‖ ^ 2) -
          2 * ⟪∑ i, t i • (p i - z), y - z⟫ := by
            rw [← Finset.sum_mul, hs, one_mul]
      _ = ∑ i, t i * ‖p i - y‖ ^ 2 := by
        rw [sum_inner, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        apply Finset.sum_congr rfl
        intro i _
        rw [real_inner_smul_left, ← sub_sub_sub_cancel_right (p i) y z, norm_sub_sq_real (p i - z) (y - z)]
        ring
      _ ≤ ∑ i, t i * C ^ 2 := Finset.sum_le_sum fun i _ =>
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) (hy i) 2) (ht i)
      _ = C ^ 2 := by rw [← Finset.sum_mul, hs, one_mul]
  linarith only [h, real_inner_le_norm (∑ i, t i • (p i - z)) (y - z)]

/-- Nonnegative weights concentrated on contacts give a sharp balanced
edge inequality and a smallest enclosing ball at the same time. -/
theorem contact_duality (p : ι → E) (z : E) (R : ℝ) (t : ι → ℝ)
    (hR : 0 < R) (hp : ∀ i, ‖p i - z‖ ≤ R)
    (ht : ∀ i, 0 ≤ t i) (hs : ∑ i, t i = 1)
    (hc : ∀ i, t i = 0 ∨ ‖p i - z‖ = R)
    (hb : ∑ i, t i • (p i - z) = 0) :
    IsLeast {C : ℝ | ∀ v : ι → E, ∑ i, v i = 0 →
      ∑ i, ⟪p i, v i⟫ ≤ C * ∑ i, ‖v i‖} R ∧
    IsLeast {C : ℝ | ∃ y : E, ∀ i, ‖p i - y‖ ≤ C} R := by
  let v := fun i => t i • (p i - z)
  have hv : ∑ i, v i = 0 := hb
  have hn : ∑ i, ‖v i‖ = R := by
    calc
      _ = ∑ i, t i * R := by
        apply Finset.sum_congr rfl
        intro i _
        rw [show v i = t i • (p i - z) from rfl, norm_smul, Real.norm_eq_abs,
          abs_of_nonneg (ht i)]
        rcases hc i with h | h <;> simp [h]
      _ = R := by rw [← Finset.sum_mul, hs, one_mul]
  have he : ∑ i, ⟪p i, v i⟫ = R * R := by
    calc
      _ = ∑ i, ⟪p i - z, v i⟫ := by
        simp only [inner_sub_left, Finset.sum_sub_distrib, ← inner_sum, hv, inner_zero_right, sub_zero]
      _ = ∑ i, t i * (R * R) := by
        apply Finset.sum_congr rfl
        intro i _
        rw [show v i = t i • (p i - z) from rfl, real_inner_smul_right,
          real_inner_self_eq_norm_sq, sq]
        rcases hc i with h | h <;> simp [h]
      _ = R * R := by rw [← Finset.sum_mul, hs, one_mul]
  have lower (C : ℝ) (h : ∑ i, ⟪p i, v i⟫ ≤ C * ∑ i, ‖v i‖) : R ≤ C := by
    rw [hn, he] at h
    exact le_of_mul_le_mul_right h hR
  refine ⟨⟨fun w hw => balanced_bound p w z R hp hw, ?_⟩, ⟨⟨z, hp⟩, ?_⟩⟩
  · intro C h
    exact lower C (h v hv)
  · rintro C ⟨y, hy⟩
    exact lower C (balanced_bound p v y C hy hv)

end HexDisk
