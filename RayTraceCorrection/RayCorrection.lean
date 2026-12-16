import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring

namespace RayCorrection

/-- Denominator clearing for the averaged Frobenius operator.
The extra factor q accommodates its zero eigenspace. -/
theorem clear_denominator {R : Type*} [CommRing R] (q t : R) (d : ℕ)
    (ht : t ^ (d + 1) = t) :
    (q ^ d - 1 + t * (∑ i ∈ Finset.range d, q ^ i * t ^ (d - 1 - i))) *
      (q - t) = q * (q ^ d - 1) := by
  rw [add_mul, mul_assoc t, geom_sum₂_mul]
  rw [pow_succ] at ht
  calc
    _ = q * (q ^ d - 1) + (t - t ^ d * t) := by ring
    _ = _ := by rw [ht, sub_self, add_zero]

/-- The inverse specializes uniquely under every quotient, independently
of the period used at the lower level. -/
theorem inverse_and_descent {R S : Type*} [CommRing R] [CommRing S]
    (f : R →+* S) (q t a : R) (d : ℕ)
    (ht : t ^ (d + 1) = t) (ha : a * (q * (q ^ d - 1)) = 1) :
    ∃ u : R, u * (q - t) = 1 ∧
      ∀ v : S, v * (f q - f t) = 1 → f u = v := by
  let u := a * (q ^ d - 1 + t * (∑ i ∈ Finset.range d, q ^ i * t ^ (d - 1 - i)))
  have hu : u * (q - t) = 1 := by
    unfold u
    rw [mul_assoc, clear_denominator q t d ht, ha]
  refine ⟨u, hu, ?_⟩
  intro v hv
  have h := congrArg f hu
  rw [map_mul, map_sub, map_one] at h
  calc
    f u = f u * (v * (f q - f t)) := by rw [hv, mul_one]
    _ = v * (f u * (f q - f t)) := by ring
    _ = v := by rw [h, mul_one]

end RayCorrection
