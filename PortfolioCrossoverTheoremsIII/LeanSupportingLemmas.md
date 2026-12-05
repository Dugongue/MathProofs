# Supporting Lean lemmas

## Arithmetic feasibility, coercivity and the sphere identity

~~~lean
import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace ThirdPortfolioRound

theorem arithmeticGateSoluble {K : Type*} [Field K] (m : K) :
    (∃ x : K, m * x = 1) ↔ m ≠ 0 := by
  constructor
  · rintro ⟨x, hx⟩ h
    simp [h] at hx
  · intro h
    exact ⟨m⁻¹, mul_inv_cancel₀ h⟩

theorem coerciveSquare (u θ p q : ℝ) :
    p + q - θ ^ 2 / 4 ≤ u ^ 2 + θ * u + p + q := by
  nlinarith [sq_nonneg (u + θ / 2)]

theorem compactSphereDerivative {R : Type*} [CommRing R] (v b q : R) :
    (1 - v) * b - b * q + v * ((1 - v) * b) = b * (1 - v ^ 2 - q) := by
  ring

end ThirdPortfolioRound
~~~

## Rank-three coordinates and the central twist

~~~lean
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace SparseRankAndDehnFilling

theorem principal_anchor_from_cross_blocks {R I V : Type*} [CommRing R]
    [Fintype I] [DecidableEq I] (M : V → V → R) (a b c : I → V)
    (chart : ∀ x y, M x y =
      Finset.univ.sum (fun k : I => M x (b k) * M (a k) y))
    (hCB : ∀ i j, M (c i) (b j) = if i = j then 1 else 0)
    (hAC : ∀ i j, M (a i) (c j) = if i = j then 1 else 0)
    (i j : I) : M (c i) (c j) = if i = j then 1 else 0 := by
  rw [chart]
  simp_rw [hCB, hAC]
  rw [Finset.sum_eq_single i]
  · simp
  · intro k _ h
    simp [Ne.symm h]
  · simp

theorem multiplication_coordinates {R : Type*} [CommRing R] (a b y : R)
    (hF : -b = 1) (hW : a + b * y = 0) : a = y ∧ b = -1 := by
  have hb : b = -1 := by linear_combination -hF
  rw [hb] at hW
  constructor
  · linear_combination hW
  · exact hb

structure Heis (R : Type*) where
  p : R
  q : R
  z : R

def heisMul {R : Type*} [Ring R] (x y : Heis R) : Heis R :=
  ⟨x.p + y.p, x.q + y.q, x.z + y.z + x.p * y.q⟩

def centralTwist {R : Type*} [Ring R] (d : R) (x : Heis R) : Heis R :=
  ⟨x.p, x.q, d + x.z⟩

theorem central_twist_preserves_multiplication {R : Type*} [CommRing R]
    (d e : R) (x y : Heis R) :
    centralTwist (d + e) (heisMul x y) =
      heisMul (centralTwist d x) (centralTwist e y) := by
  cases x
  cases y
  simp [centralTwist, heisMul]
  ring

theorem central_twist_inverse {R : Type*} [Ring R] (d : R) (x : Heis R) :
    centralTwist (-d) (centralTwist d x) = x := by
  cases x
  simp [centralTwist, ← add_assoc]

end SparseRankAndDehnFilling
~~~

## Interval filters, binary token lengths and the Clifford coefficient

~~~lean
import Mathlib.Data.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.Tactic.Ring

namespace QuantumRoundThreeIdentities

theorem rectangularFilterInverse {i j : Type*} [Fintype i] [Fintype j]
    [DecidableEq i] (g : Matrix j i ℂ) (r : Matrix i j ℂ)
    (x : Matrix i i ℂ) (h : r * g = 1) :
    r * (g * x * g.conjTranspose) * r.conjTranspose = x := by
  have hc : g.conjTranspose * r.conjTranspose = 1 := by
    rw [← Matrix.conjTranspose_mul, h, Matrix.conjTranspose_one]
  calc
    r * (g * x * g.conjTranspose) * r.conjTranspose =
        (r * g) * x * (g.conjTranspose * r.conjTranspose) := by
      simp only [Matrix.mul_assoc]
    _ = x := by rw [h, hc, Matrix.one_mul, Matrix.mul_one]

theorem everyLargeLengthAllowsSpacers (r n : ℕ) (hr : 0 < r)
    (hn : r * (r - 1) ≤ n) :
    ∃ tokens spacers : ℕ, n = tokens * r + spacers ∧ spacers ≤ tokens := by
  have ht : r - 1 ≤ n / r :=
    (Nat.le_div_iff_mul_le hr).2 (by simpa [Nat.mul_comm] using hn)
  have hm : n % r < r := Nat.mod_lt _ hr
  exact ⟨n / r, n % r, (Nat.div_add_mod' _ _).symm, by omega⟩

theorem sixthMomentTripleDeficit
    {R : Type*} [CommRing R] (a b c x y z : R) :
    36 * a * b * c -
      (4 * (6 * a * b * c + 6 * (a * z^2 + b * y^2 + c * x^2) +
        12 * x * y * z) - 3 * (4 * (a * z^2 + b * y^2 + c * x^2) +
          24 * x * y * z)) =
      12 * (a * b * c - (a * z^2 + b * y^2 + c * x^2) + 2 * x * y * z) := by
  ring

end QuantumRoundThreeIdentities
~~~

## Square-zero correction and averaging

~~~lean
import Mathlib.Tactic.NoncommRing

namespace RadicalCounting

theorem cancelSquareZeroError {R : Type*} [Ring R] (a : R) (ha : a * a = 0) :
    (1 - a) * (1 + (a + a)) * (1 - a) = 1 := by
  calc
    _ = 1 - 3 * (a * a) + 2 * ((a * a) * a) := by noncomm_ring
    _ = 1 := by simp [ha]

theorem averageProduct {R : Type*} [Ring R] (f g a b : R) (h : a * b = 0) :
    ((f + a) * (g + b)) + ((f + a) * (g + b)) =
      f * g + (f + (a + a)) * (g + (b + b)) := by
  calc
    _ = (f * g + (f + (a + a)) * (g + (b + b))) - (a * b + a * b) := by
      noncomm_ring
    _ = _ := by simp [h]

end RadicalCounting
~~~
