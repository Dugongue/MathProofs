import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.Logic.Function.Iterate

namespace NilpotentPowerGeometry

open scoped BigOperators

def weightedStep {R : Type*} [MulZeroOneClass R] (w v : ℕ → R) : ℕ → R
  | 0 => 0
  | n + 1 => w n * v n

/-- The entries of an iterated weighted shift are the associated path products. -/
theorem weighted_path {R : Type*} [CommMonoidWithZero R] (w v : ℕ → R) (i k : ℕ) :
    ((weightedStep w)^[k]) v (i + k) = (∏ j ∈ Finset.range k, w (i + j)) * v i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', Nat.add_succ, weightedStep, ih, Finset.prod_range_succ]
    ac_rfl

theorem weighted_path_below {R : Type*} [CommMonoidWithZero R]
    (w v : ℕ → R) (k i : ℕ) (hi : i < k) : ((weightedStep w)^[k]) v i = 0 := by
  induction k generalizing i with
  | zero => exact (Nat.not_lt_zero i hi).elim
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    cases i with
    | zero => rfl
    | succ i =>
      rw [weightedStep, ih i (Nat.lt_of_succ_lt_succ hi), mul_zero]

/-- Balancing a run of strong weights with inverse weak weights gives unit scale. -/
theorem calibrated_product {G : Type*} [CommGroup G] (g : G) (l n : ℕ) :
    g ^ (l * n) * ((g⁻¹) ^ l) ^ n = 1 := by
  rw [← pow_mul, inv_pow, mul_inv_cancel]

variable {R V W : Type*} [Semiring R]
  [AddCommMonoid V] [Module R V] [AddCommMonoid W] [Module R W]

/-- With an invertible anchor, the square-zero equation for the full power
is equivalent to the smaller equation on the two factors. -/
theorem anchored_square_zero (A : W →ₗ[R] V) (B : V →ₗ[R] W)
    (L : V →ₗ[R] W) (C : W →ₗ[R] V)
    (hL : L.comp A = LinearMap.id) (hC : B.comp C = LinearMap.id) :
    (A.comp B).comp (A.comp B) = 0 ↔ B.comp A = 0 := by
  have left (x : W) : L (A x) = x := LinearMap.congr_fun hL x
  have right (x : W) : B (C x) = x := LinearMap.congr_fun hC x
  constructor
  · intro h
    apply LinearMap.ext
    intro x
    have hz := LinearMap.congr_fun h (C x)
    change A (B (A (B (C x)))) = 0 at hz
    rw [right x] at hz
    have hLz := congrArg L hz
    rw [left (B (A x)), map_zero] at hLz
    exact hLz
  · intro h
    apply LinearMap.ext
    intro x
    have hz := LinearMap.congr_fun h (B x)
    change B (A (B x)) = 0 at hz
    change A (B (A (B x))) = 0
    simp [hz]

end NilpotentPowerGeometry

#print axioms NilpotentPowerGeometry.weighted_path
#print axioms NilpotentPowerGeometry.weighted_path_below
#print axioms NilpotentPowerGeometry.calibrated_product
#print axioms NilpotentPowerGeometry.anchored_square_zero
