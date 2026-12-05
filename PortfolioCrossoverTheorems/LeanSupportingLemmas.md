# Lean supporting lemmas

## Rank-one completion criterion and anchored minor

~~~lean
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring

namespace RankThreshold

theorem rankOneBinaryCriterion {K ι κ : Type*} [Field K]
    (one zero : ι → κ → Prop) :
    (∃ u : ι → K, ∃ v : κ → K,
      (∀ i j, one i j → u i * v j = 1) ∧
      (∀ i j, zero i j → u i * v j = 0)) ↔
    ¬ ∃ i j, zero i j ∧ (∃ k, one i k) ∧ (∃ l, one l j) := by
  classical
  constructor
  · rintro ⟨u, v, hone, hzero⟩ ⟨i, j, hz, ⟨k, hik⟩, ⟨l, hlj⟩⟩
    have hu : u i ≠ 0 := by
      intro h
      have huone := hone i k hik
      simp [h] at huone
    have hv : v j ≠ 0 := by
      intro h
      have hvone := hone l j hlj
      simp [h] at hvone
    exact mul_ne_zero hu hv (hzero i j hz)
  · intro h
    let u : ι → K := fun i => if ∃ k, one i k then 1 else 0
    let v : κ → K := fun j => if ∃ l, one l j then 1 else 0
    refine ⟨u, v, ?_, ?_⟩
    · intro i j hij
      have hi : ∃ k, one i k := ⟨j, hij⟩
      have hj : ∃ l, one l j := ⟨i, hij⟩
      simp [u, v, hi, hj]
    · intro i j hij
      by_cases hi : ∃ k, one i k
      · have hj : ¬ ∃ l, one l j := fun hj => h ⟨i, j, hij, hi, hj⟩
        simp [u, v, hi, hj]
      · simp [u, v, hi]

theorem anchoredMinor {R : Type*} [CommRing R] (a b c d x : R) :
    1 * (1 * x - d * b) - 0 * (0 * x - d * a) + c * (0 * b - 1 * a) =
      x - (a * c + b * d) := by
  ring

end RankThreshold
~~~

## The principal-minor identity for the permanent obstruction

~~~lean
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

namespace PermanentPartition

theorem zeroDiagonalPrincipalMinor {K : Type*} [CommRing K] (a b c : K) :
    Matrix.det !![0, a, b; a, 0, c; b, c, 0] = 2 * a * b * c := by
  rw [Matrix.det_fin_three]
  simp
  ring

theorem edgeVanishes {K : Type*} [CommRing K] [IsDomain K]
    (h2 : (2 : K) ≠ 0) (a b c : K)
    (h : Matrix.det !![0, a, b; a, 0, c; b, c, 0] = 0) :
    a = 0 ∨ b = 0 ∨ c = 0 := by
  rw [zeroDiagonalPrincipalMinor] at h
  rcases mul_eq_zero.mp h with h | h
  · rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact False.elim (h2 h)
      · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

end PermanentPartition
~~~

## Bell loss, square threshold and entanglement identities

~~~lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace QuantumCrossoverIdentities

theorem thresholdSquareCoefficient (lower upper bound prior : ℝ)
    (h : prior = lower + bound) :
    -2 * bound * (upper - lower) + (upper - lower)^2 +
      2 * (upper - lower) * prior = upper^2 - lower^2 := by
  rw [h]
  ring

theorem bellLossControlsResidual (leftSquared rightSquared cross
    syncSquared syncBudget : ℝ)
    (hexpansion : leftSquared + rightSquared = 2 * cross + syncSquared)
    (hbudget : syncSquared ≤ syncBudget) (hright : 0 ≤ rightSquared) :
    leftSquared ≤ 2 * cross + syncBudget := by
  linarith

theorem haltingScoreSign (p : ℤ) (scale : ℝ) (hscale : 0 < scale) :
    0 < scale * (1 - 2 * (p : ℝ)^2) ↔ p = 0 := by
  constructor
  · intro h
    have hpos : 0 < 1 - 2 * (p : ℝ)^2 :=
      pos_of_mul_pos_right h hscale.le
    by_contra hn
    have hp : p ≤ -1 ∨ 1 ≤ p := by omega
    rcases hp with hp | hp
    · have hcast : (p : ℝ) ≤ -1 := by exact_mod_cast hp
      nlinarith [sq_nonneg ((p : ℝ) + 1)]
    · have hcast : (1 : ℝ) ≤ p := by exact_mod_cast hp
      nlinarith [sq_nonneg ((p : ℝ) - 1)]
  · rintro rfl
    simpa using hscale

theorem depolarizingThreshold (meanPerturbation : ℝ) :
    (1 - 3 * (1 / 3 + meanPerturbation / 6)) / 4 < 0 ↔
      0 < meanPerturbation := by
  constructor <;> intro h <;> linarith

end QuantumCrossoverIdentities
~~~

## Unit encoding and arithmetic form identities

~~~lean
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace ArithmeticCrossovers

theorem wire_code_equiv {R : Type*} [CommRing R] (a b : R) :
    a + 2*a*b = b^2 + a^2 + 1 ↔ a = (b-a)^2 + 1 := by
  constructor
  · intro h
    linear_combination h
  · intro h
    linear_combination h

theorem positive_wire_code {K : Type*} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] (x : K) : 0 < x^2+1 ∧ 0 < x^2+x+1 := by
  constructor
  · positivity
  · nlinarith [sq_nonneg (2*x+1)]

def q0 {R : Type*} [CommRing R] (x y : R) : R := x^2 + x*y + 6*y^2

def q1 {R : Type*} [CommRing R] (x y : R) : R := 2*x^2 + x*y + 3*y^2

theorem change_with_denominator_four {R : Type*} [CommRing R] (x y : R) :
    q0 (4*x+6*y) (-2*x+y) = 16 * q1 x y := by
  unfold q0 q1
  ring

theorem change_at_two {R : Type*} [CommRing R] (s x y : R)
    (hs : 2*s^2+s+2=0) :
    (2*s+1)*s + 3 = 1 ∧ q0 ((2*s+1)*x+3*y) (-x+s*y) = q1 x y := by
  constructor
  · linear_combination hs
  · unfold q0 q1
    linear_combination (2*x^2 + x*y + 3*y^2) * hs

theorem dispersion_q0 {R : Type*} [CommRing R] (x y : R) :
    4 * q0 x y = (2*x+y)^2+23*y^2 := by
  unfold q0
  ring

theorem dispersion_q1 {R : Type*} [CommRing R] (x y : R) :
    8 * q1 x y = (4*x+y)^2+23*y^2 := by
  unfold q1
  ring

end ArithmeticCrossovers
~~~
