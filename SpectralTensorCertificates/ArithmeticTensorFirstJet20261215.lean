import Mathlib.Algebra.DualNumber
import Mathlib.Tactic.Abel

/-!
# Comparing two first-order lifts

Two ring homomorphisms to the dual numbers with the same constant part differ
by a first-order term. The product of two inputs has the weighted sum of
the two first-order differences. In a domain, a shared factor with nonzero
constant part preserves and reflects agreement of the other factor.
-/

namespace Mathproof.ArithmeticTensor

variable {A R : Type*} [Ring A] [Ring R]

/-- The product difference of two pairs of lifts with the same constant terms. -/
theorem snd_mul_sub_snd_mul_of_fst_eq {x x' y y' : DualNumber R}
    (hx : x.fst = x'.fst) (hy : y.fst = y'.fst) :
    (x * y).snd - (x' * y').snd =
      x.fst * (y.snd - y'.snd) + (x.snd - x'.snd) * y.fst := by
  rw [DualNumber.snd_mul, DualNumber.snd_mul, ← hx, ← hy, mul_sub, sub_mul]
  abel

/-- The difference of the first-order coefficients of two lifts. -/
def liftDefect (f g : A →+* DualNumber R) (a : A) : R :=
  (f a).snd - (g a).snd

theorem liftDefect_add (f g : A →+* DualNumber R) (a b : A) :
    liftDefect f g (a + b) = liftDefect f g a + liftDefect f g b := by
  simp only [liftDefect, map_add, TrivSqZeroExt.snd_add]
  abel

/-- First-order differences obey the Leibniz rule relative to the common base. -/
theorem liftDefect_mul (f g : A →+* DualNumber R)
    (sameBase : ∀ a, (f a).fst = (g a).fst) (a b : A) :
    liftDefect f g (a * b) =
      (f a).fst * liftDefect f g b + liftDefect f g a * (f b).fst := by
  simpa only [liftDefect, map_mul] using
    snd_mul_sub_snd_mul_of_fst_eq (sameBase a) (sameBase b)

theorem liftDefect_eq_zero_iff (f g : A →+* DualNumber R) {a : A}
    (sameBase : (f a).fst = (g a).fst) : liftDefect f g a = 0 ↔ f a = g a := by
  constructor
  · intro h
    exact TrivSqZeroExt.ext sameBase (sub_eq_zero.mp h)
  · intro h
    simp [liftDefect, h]

/-- Multiplying by an agreeing lift with nonzero constant part preserves
and reflects agreement of the other lift. -/
theorem lift_mul_eq_iff_of_agreeing_left [NoZeroDivisors R]
    (f g : A →+* DualNumber R) (sameBase : ∀ a, (f a).fst = (g a).fst) {a b : A}
    (agrees : f a = g a) (nonzero : (f a).fst ≠ 0) :
    f (a * b) = g (a * b) ↔ f b = g b := by
  rw [← liftDefect_eq_zero_iff f g (sameBase (a * b)),
    ← liftDefect_eq_zero_iff f g (sameBase b), liftDefect_mul f g sameBase]
  have h : liftDefect f g a = 0 := (liftDefect_eq_zero_iff f g (sameBase a)).2 agrees
  simp [h, nonzero]

end Mathproof.ArithmeticTensor

#print axioms Mathproof.ArithmeticTensor.snd_mul_sub_snd_mul_of_fst_eq
#print axioms Mathproof.ArithmeticTensor.liftDefect_add
#print axioms Mathproof.ArithmeticTensor.liftDefect_mul
#print axioms Mathproof.ArithmeticTensor.liftDefect_eq_zero_iff
#print axioms Mathproof.ArithmeticTensor.lift_mul_eq_iff_of_agreeing_left
