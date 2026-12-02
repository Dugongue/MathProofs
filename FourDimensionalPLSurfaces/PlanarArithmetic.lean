import Mathlib.Data.Int.GCD
import Mathlib.Tactic.Ring.Basic

namespace HeisenbergConnectorArithmetic

def multiply (a b : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (a.1 + b.1, a.2.1 + b.2.1, a.2.2 + b.2.2 + a.1 * b.2.1)

def inverse (a : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (-a.1, -a.2.1, -a.2.2 + a.1 * a.2.1)

theorem conjugation (x y z u v w : ℤ) :
    multiply (multiply (u, v, w) (x, y, z)) (inverse (u, v, w)) =
      (x, y, z + u * y - v * x) := by
  apply Prod.ext
  · change u + x + (-u) = x
    ring1
  · apply Prod.ext
    · change v + y + (-v) = y
      ring1
    · change w + z + u * y + (-w + u * v) + (u + x) * (-v) = z + u * y - v * x
      ring1

theorem twoCoefficient {x y z : ℤ} :
    (Int.gcd x y : ℤ) ∣ z ↔ ∃ a b : ℤ, z = a * x + b * y := by
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨Int.gcdA x y * k, Int.gcdB x y * k, ?_⟩
    rw [hk, Int.gcd_eq_gcd_ab]
    ring1
  · rintro ⟨a, b, rfl⟩
    obtain ⟨m, hm⟩ := Int.gcd_dvd_left x y
    obtain ⟨n, hn⟩ := Int.gcd_dvd_right x y
    refine ⟨a * m + b * n, ?_⟩
    calc
      a * x + b * y = a * ((Int.gcd x y : ℤ) * m) + b * ((Int.gcd x y : ℤ) * n) := by
        exact congrArg (fun u : ℤ × ℤ => a * u.1 + b * u.2) (show (x, y) = ((Int.gcd x y : ℤ) * m, (Int.gcd x y : ℤ) * n) from Prod.ext hm hn)
      _ = (Int.gcd x y : ℤ) * (a * m + b * n) := by ring1

def gcdList : List ℤ → ℤ
  | [] => 0
  | x :: xs => Int.gcd x (gcdList xs)

def integralSpan : List ℤ → ℤ → Prop
  | [], z => z = 0
  | x :: xs, z => ∃ a t : ℤ, integralSpan xs t ∧ z = a * x + t

theorem gcdList_iff_span (xs : List ℤ) (z : ℤ) :
    gcdList xs ∣ z ↔ integralSpan xs z := by
  induction xs generalizing z with
  | nil => simp [gcdList, integralSpan]
  | cons x xs ih =>
    change (Int.gcd x (gcdList xs) : ℤ) ∣ z ↔
      ∃ a t : ℤ, integralSpan xs t ∧ z = a * x + t
    rw [twoCoefficient]
    constructor
    · rintro ⟨a, b, hb⟩
      refine ⟨a, b * gcdList xs, (ih _).mp ⟨b, mul_comm _ _⟩, hb⟩
    · rintro ⟨a, t, ht, rfl⟩
      obtain ⟨b, rfl⟩ := (ih _).mpr ht
      exact ⟨a, b, by rw [mul_comm b]⟩

end HeisenbergConnectorArithmetic
