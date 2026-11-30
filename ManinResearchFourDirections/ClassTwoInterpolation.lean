import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Tactic.Module

namespace ManinPersistence

variable {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]

/-- Exponential coordinates for a class-two bracket with values in the central summand. -/
noncomputable def bch (B : V →ₗ[ℝ] V →ₗ[ℝ] W) (x y : V × W) : V × W :=
  (x.1 + y.1, x.2 + y.2 + (1 / 2 : ℝ) • B x.1 y.1)

def inv (x : V × W) : V × W := (-x.1, -x.2)

def scale (t : ℝ) (x : V × W) : V × W := (t • x.1, t • x.2)

/-- Interpolation by a left-translated exponential segment is affine in the log coordinates. -/
theorem classTwoInterpolation {V W : Type*}
    [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
    (B : V →ₗ[ℝ] V →ₗ[ℝ] W)
    (hB : ∀ x, B x x = 0) (x y : V × W) (t : ℝ) :
    bch B x (scale t (bch B (inv x) y)) =
      ((1 - t) • x.1 + t • y.1, (1 - t) • x.2 + t • y.2) := by
  apply Prod.ext
  · simp only [bch, scale, inv]
    module
  · simp only [bch, scale, inv, map_smul, map_neg, map_add, LinearMap.neg_apply, hB,
      neg_zero, zero_add]
    module

end ManinPersistence
