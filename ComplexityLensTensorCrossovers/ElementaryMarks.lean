import Mathlib.Tactic.Ring

theorem lens_elementary_mark_relation (p a b c : Int)
    (hp : p ≠ 0) (hline : a + p * b = 0)
    (hsize : a + p * (p + 1) * b + p ^ 2 * c = 0) :
    a = p * c ∧ b = -c := by
  have h : p ^ 2 * (b + c) = 0 := by
    calc
      p ^ 2 * (b + c) =
          (a + p * (p + 1) * b + p ^ 2 * c) - (a + p * b) := by ring
      _ = 0 := by rw [hsize, hline, sub_self]
  have hsum : b + c = 0 := (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ hp)
  have hb : b = -c := by
    calc
      b = (b + c) - c := by ring
      _ = -c := by rw [hsum, zero_sub]
  refine ⟨?_, hb⟩
  calc
    a = (a + p * b) - p * b := by ring
    _ = p * c := by rw [hline, hb]; ring
