import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

namespace FixedMaskIntegerCompletion

theorem wireCoordinates {A : Type*} [CommRing A] (a b c d z : A)
    (hK : a - z = 0) (hC : a + c = 0) (hD : d + z = 0) (hA : d + b = 0) :
    z = a ∧ c = -a ∧ d = -a ∧ b = a := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination -hK
  · linear_combination hC
  · linear_combination hD + hK
  · linear_combination hA - hD - hK

theorem additionGate {A : Type*} [CommRing A] (x y z t : A)
    (hCopy : 1 + t - y = 1) (hReadout : x + t - z = 0) : x + y = z := by
  linear_combination hReadout - hCopy

theorem multiplicationGate {A : Type*} [CommRing A] (x y z t : A)
    (hCopy : t - y = 0) (hReadout : x * t - z = 0) : x * y = z := by
  linear_combination hReadout - x * hCopy

theorem selectorReadout {A : Type*} [CommRing A] (p u u' q v b q' w F : A)
    (hU : -p + u + u' = 1) (hJ : u - u' = 0)
    (hS : -q + 3 * v + 1 = 0) (hV : q - b = 0) (hM : q' - b = 0)
    (hG : F * q' - w = 0) :
    p * w = (2 * u - 1) * (3 * v + 1) * F := by
  have hp : p = 2 * u - 1 := by linear_combination -hU - hJ
  have hq : q' = 3 * v + 1 := by linear_combination hM - hV - hS
  have hw : w = F * q' := by linear_combination -hG
  rw [hp, hw, hq]
  ac_rfl

theorem integerMaskedZero (f s u v : ℤ) :
    (2 * u - 1) * (3 * v + 1) * (((1 - s) * f) ^ 2 + s ^ 2) = 0 ↔
      f = 0 ∧ s = 0 := by
  constructor
  · intro h
    have hu : 2 * u - 1 ≠ 0 := by omega
    have hv : 3 * v + 1 ≠ 0 := by omega
    rcases mul_eq_zero.mp h with huv | hSquares
    · exact False.elim ((mul_ne_zero hu hv) huv)
    have hs : s = 0 := by
      have squareZero : s ^ 2 = 0 := by
        nlinarith only [hSquares, sq_nonneg s, sq_nonneg ((1 - s) * f)]
      have squareProduct : s * s = 0 := by simpa [pow_two] using squareZero
      exact (mul_eq_zero.mp squareProduct).elim id id
    subst s
    have hf : f * f = 0 := by simpa [pow_two] using hSquares
    exact ⟨(mul_eq_zero.mp hf).elim id id, rfl⟩
  · rintro ⟨rfl, rfl⟩
    simp

#print axioms wireCoordinates
#print axioms additionGate
#print axioms multiplicationGate
#print axioms selectorReadout
#print axioms integerMaskedZero

end FixedMaskIntegerCompletion
