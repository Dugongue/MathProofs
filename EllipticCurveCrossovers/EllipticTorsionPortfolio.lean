import Mathlib.RingTheory.LocalRing.Basic
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! # Scalar rigidity from transverse eigenlines

A family of eigenvectors of a two-by-two matrix over any commutative ring
whose transverse pairs form a nonbipartite graph forces the matrix to be scalar.
Here transversality means that the two columns have unit determinant.
-/

namespace EllipticTorsionPortfolio

variable {R V : Type*} [CommRing R]

/-- The nonbipartite case of the transverse eigenline dichotomy. -/
theorem scalar_of_nonbipartite_transverse_eigenvectors
    (a b c d : R) (x y eig : V → R) (edge : V → V → Prop)
    (first : ∀ v, a * x v + b * y v = eig v * x v)
    (second : ∀ v, c * x v + d * y v = eig v * y v)
    (transverse : ∀ u v, edge u v → IsUnit (x u * y v - x v * y u))
    (nonbipartite : ¬ ∃ color : V → Bool, ∀ u v, edge u v → color u ≠ color v) :
    ∃ s : R, a = s ∧ b = 0 ∧ c = 0 ∧ d = s := by
  classical
  have traceEdge (u v : V) (h : edge u v) : a + d = eig u + eig v := by
    apply (transverse u v h).mul_right_cancel
    linear_combination y v * first u - x v * second u - y u * first v + x u * second v
  have scalarEdge (u v : V) (h : edge u v) (he : eig u = eig v) :
      ∃ s : R, a = s ∧ b = 0 ∧ c = 0 ∧ d = s := by
    have f := first v
    have g := second v
    rw [← he] at f g
    refine ⟨eig u, ?_, ?_, ?_, ?_⟩ <;> apply (transverse u v h).mul_right_cancel
    · linear_combination y v * first u - y u * f
    · linear_combination x u * f - x v * first u
    · linear_combination y v * second u - y u * g
    · linear_combination x u * g - x v * second u
  by_contra nonscalar
  obtain ⟨order, _⟩ := exists_wellFoundedLT R
  let _ : LinearOrder R := order
  apply nonbipartite
  refine ⟨fun w => decide (eig w < a + d - eig w), ?_⟩
  intro u v h
  have huv := traceEdge u v h
  have hne : eig u ≠ eig v := fun he => nonscalar (scalarEdge u v h he)
  have hu : a + d - eig u = eig v := by rw [huv]; ring
  have hv : a + d - eig v = eig u := by rw [huv]; ring
  change decide (eig u < a + d - eig u) ≠ decide (eig v < a + d - eig v)
  rw [hu, hv]
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · simp [hlt, not_lt_of_gt hlt]
  · simp [hgt, not_lt_of_gt hgt]

/-- The two affine charts normalize a coordinate of a primitive vector to one. -/
def chart (side : Bool) (z : R) : R × R := if side then (z, 1) else (1, z)

/-- A normalized eigenline of a diagonal family has slope in the common
annihilator of its diagonal differences, in either chart. -/
theorem stable_chart_iff {I : Type*} (a d : I → R) (side : Bool) (z : R) :
    (∀ i, ∃ t : R, a i * (chart side z).1 = t * (chart side z).1 ∧
      d i * (chart side z).2 = t * (chart side z).2) ↔
    ∀ i, (a i - d i) * z = 0 := by
  cases side <;> simp only [chart, Bool.false_eq_true, if_false, if_true, mul_one]
  · constructor
    · intro h i
      obtain ⟨s, hs, hz⟩ := h i
      rw [hs]
      linear_combination -hz
    · intro h i
      exact ⟨a i, rfl, by linear_combination -(h i)⟩
  · constructor
    · intro h i
      obtain ⟨s, hz, hs⟩ := h i
      rw [hs]
      linear_combination hz
    · intro h i
      exact ⟨d i, by linear_combination h i, rfl⟩

/-- For a nonscalar diagonal family over any commutative local ring,
stable chart parameters give transverse lines exactly across opposite charts. -/
theorem transverse_stable_charts_iff [IsLocalRing R] {I : Type*}
    (a d : I → R) (hdiff : ∃ i, a i ≠ d i)
    (u v : Bool) (z w : R) (hz : ∀ i, (a i - d i) * z = 0)
    (hw : ∀ i, (a i - d i) * w = 0) :
    IsUnit ((chart u z).1 * (chart v w).2 - (chart v w).1 * (chart u z).2) ↔ u ≠ v := by
  obtain ⟨i, hi⟩ := hdiff
  have nonunit (t : R) (ht : (a i - d i) * t = 0) : ¬ IsUnit t := by
    intro hu
    apply hi
    apply sub_eq_zero.mp
    apply hu.mul_right_cancel
    simpa using ht
  have hzw : ¬ IsUnit (z - w) := nonunit _ (by rw [mul_sub, hz, hw, sub_zero])
  have hwz : ¬ IsUnit (w - z) := nonunit _ (by rw [mul_sub, hw, hz, sub_zero])
  have hprod : z * w ∈ nonunits R := nonunit _ (by rw [← mul_assoc, hz, zero_mul])
  have hcross := IsLocalRing.isUnit_one_sub_self_of_mem_nonunits (z * w) hprod
  have hneg : IsUnit (z * w - 1) := by simpa using hcross.neg
  cases u <;> cases v <;> simp [chart, hzw, hwz, hcross, hneg, mul_comm w z]

end EllipticTorsionPortfolio
