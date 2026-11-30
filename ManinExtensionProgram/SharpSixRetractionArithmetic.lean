import Mathlib.Tactic

namespace SharpSixRetraction

def degreeOf (j a t u : ℤ) : ℤ := (1 + j^2) * a - 2 * j * t + u

theorem augmented_unit_marking (j a t u w s : ℤ)
    (first : a * u = t^2 + s^2) (second : a * w = u^2)
    (marked : degreeOf j a t u = 1) :
    a = 1 ∧ t = j ∧ s = 0 ∧ u = j^2 ∧ w = j^4 := by
  have squareIdentity : a = a^2 + (t - j * a)^2 + s^2 := by
    calc
      a = a * degreeOf j a t u := by rw [marked, mul_one]
      _ = a^2 + (t - j * a)^2 + (a * u - t^2) := by unfold degreeOf; ring
      _ = _ := by rw [first]; ring
  have productNonnegative : 0 ≤ a * (a - 1) := by
    by_cases nonpositive : a ≤ 0
    · exact mul_nonneg_of_nonpos_of_nonpos nonpositive (by omega)
    · exact mul_nonneg (by omega) (by omega)
  have productZero : a * (a - 1) = 0 := by
    nlinarith [sq_nonneg (t - j * a), sq_nonneg s]
  have differenceSquareZero : (t - j * a)^2 = 0 := by
    nlinarith [sq_nonneg s, sq_nonneg (t - j * a)]
  have auxiliarySquareZero : s^2 = 0 := by
    nlinarith [sq_nonneg s, sq_nonneg (t - j * a)]
  have differenceZero : t - j * a = 0 := by
    rw [pow_two, mul_eq_zero] at differenceSquareZero
    exact differenceSquareZero.elim id id
  have auxiliaryZero : s = 0 := by
    rw [pow_two, mul_eq_zero] at auxiliarySquareZero
    exact auxiliarySquareZero.elim id id
  rcases mul_eq_zero.mp productZero with aZero | aSubZero
  · have uSquareZero : u^2 = 0 := by simpa [aZero] using second.symm
    have uZero : u = 0 := by
      rw [pow_two, mul_eq_zero] at uSquareZero
      exact uSquareZero.elim id id
    have tZero : t = 0 := by simpa [aZero] using differenceZero
    simp [degreeOf, aZero, tZero, uZero] at marked
  · have aOne : a = 1 := by omega
    have tEq : t = j := by simpa [aOne, sub_eq_zero] using differenceZero
    have uEq : u = j^2 := by simpa [aOne, tEq, auxiliaryZero] using first
    have wEq : w = j^4 := by
      rw [aOne, one_mul, uEq] at second
      calc
        w = (j^2)^2 := second
        _ = j^4 := by ring
    exact ⟨aOne, tEq, auxiliaryZero, uEq, wEq⟩

theorem scaled_marked_degree (j m : ℤ) :
    degreeOf j m (m * j) (m * j^2) = m := by
  unfold degreeOf
  ring

theorem four_witness_common_degree (j : ℤ) :
    (degreeOf j 3 0 3 - degreeOf j 2 0 2) -
      (degreeOf j 3 0 0 - degreeOf j 2 0 0) = 1 := by
  unfold degreeOf
  ring

end SharpSixRetraction
