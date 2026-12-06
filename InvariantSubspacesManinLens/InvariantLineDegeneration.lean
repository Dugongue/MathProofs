import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic

namespace InvariantLineDegeneration

/-- The normalized eigenline equations in a blocked cyclic shift, written from the
tail. On an algebra where the shift parameter is regular, they recover both
truncated eigenvalue coordinates without assuming the base is reduced. -/
theorem normalizedLine_iff {R : Type*} [CommRing R]
    (s u : R) (c : ℕ → ℕ → R) (d D : ℕ) (hd : 0 < d) (hD : 1 < D)
    (cancel : ∀ a b : R, s * a = s * b → a = b) :
    (c 0 0 = 1 ∧
      (∀ a b, a + 1 < d → b < D → c (a + 1) b = u * c a b) ∧
      (∀ b, b + 1 < D → s * c 0 (b + 1) = u * c (d - 1) b) ∧
      u * c (d - 1) (D - 1) = 0) ↔
    ∃ v : R, u ^ d = s * v ∧ v ^ D = 0 ∧
      ∀ a b, a < d → b < D → c a b = u ^ a * v ^ b := by
  have hlast : d - 1 < d := by omega
  have hfinal : D - 1 < D := by omega
  have hds : d - 1 + 1 = d := by omega
  have hDs : D - 1 + 1 = D := by omega
  constructor
  · rintro ⟨hzero, hinside, hcross, hend⟩
    have inBlock : ∀ a b, a < d → b < D → c a b = u ^ a * c 0 b := by
      intro a
      induction a with
      | zero => simp
      | succ a ih =>
        intro b ha hb
        rw [hinside a b ha hb, ih b (by omega) hb, pow_succ']
        exact (mul_assoc _ _ _).symm
    have hpow : ∀ b, b < D → u * c (d - 1) b = u ^ d * c 0 b := by
      intro b hb
      rw [inBlock _ _ hlast hb, ← mul_assoc, ← pow_succ', hds]
    let v := c 0 1
    have hv : u ^ d = s * v := by
      have h := hcross 0 (by omega)
      rw [hpow 0 (by omega), hzero, mul_one] at h
      exact h.symm
    have blocks : ∀ b, b < D → c 0 b = v ^ b := by
      intro b
      induction b with
      | zero => intro _; simpa using hzero
      | succ b ih =>
        intro hb
        apply cancel
        rw [hcross b hb, hpow b (by omega), hv, ih (by omega), pow_succ',
          mul_assoc]
    refine ⟨v, hv, ?_, ?_⟩
    · apply cancel
      rw [mul_zero, ← hDs, pow_succ', ← mul_assoc, ← hv,
        ← blocks (D - 1) hfinal, ← hpow _ hfinal]
      exact hend
    · intro a b ha hb
      rw [inBlock a b ha hb, blocks b hb]
  · rintro ⟨v, hv, hn, h⟩
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [h 0 0 hd (by omega)]
      simp
    · intro a b ha hb
      rw [h (a + 1) b ha hb, h a b (by omega) hb, pow_succ', mul_assoc]
    · intro b hb
      rw [h 0 (b + 1) hd hb, h (d - 1) b hlast (by omega), pow_zero, one_mul,
        pow_succ', ← mul_assoc, ← hv]
      calc
        u ^ d * v ^ b = u ^ (d - 1 + 1) * v ^ b := by rw [hds]
        _ = u * (u ^ (d - 1) * v ^ b) := by rw [pow_succ', mul_assoc]
    · rw [h (d - 1) (D - 1) hlast hfinal, ← mul_assoc, ← pow_succ', hds, hv,
        mul_assoc, ← pow_succ', hDs, hn, mul_zero]

end InvariantLineDegeneration
