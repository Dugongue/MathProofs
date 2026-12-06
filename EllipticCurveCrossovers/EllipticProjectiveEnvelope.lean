import Mathlib.NumberTheory.FLT.Three
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset

open scoped BigOperators

namespace EllipticProjectiveEnvelope

theorem ellipticCubicFiber (s g w : ℚ) (hs : 0 < s) (hg : 0 ≤ g) :
    (w ^ 3 = s ^ 3 + g ^ 3) ↔ g = 0 ∧ w = s := by
  constructor
  · intro h
    have hw : w ≠ 0 := by
      intro hz
      rw [hz, zero_pow (by decide), eq_comm] at h
      exact (show 0 < s ^ 3 + g ^ 3 by positivity).ne' h
    have hg0 : g = 0 := by
      by_contra hn
      exact (fermatLastTheoremFor_iff_rat.mp fermatLastTheoremThree)
        s g w hs.ne' hn hw h.symm
    refine ⟨hg0, (show Odd 3 from ⟨1, rfl⟩).pow_injective ?_⟩
    simpa [hg0] using h
  · rintro ⟨rfl, rfl⟩
    simp


/-- The rational fibers of the affine chart of the trigonal construction.
The scale and root polynomial may take negative values down to -1. -/
theorem trigonalFiber (r y : ℚ) (hr : -1 < r) :
    (y ^ 3 = 1 + r ^ 3) ↔ r = 0 ∧ y = 1 := by
  constructor
  · intro h
    have hr3 := (show Odd 3 from ⟨1, rfl⟩).strictMono_pow hr
    have hy : y ≠ 0 := by
      rintro rfl
      norm_num at h hr3
      linarith
    have h0 : r = 0 := by
      by_contra hn
      apply (fermatLastTheoremFor_iff_rat.mp fermatLastTheoremThree)
        1 r y one_ne_zero hn hy
      simpa using h.symm
    refine ⟨h0, (show Odd 3 from ⟨1, rfl⟩).pow_injective ?_⟩
    simpa [h0] using h
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- On rational affine inputs the cover cuts out exactly the prescribed
finite set. A nowhere-vanishing factor on the complement permits a repeated
specified root to adjust the parity of the polynomial degree. -/
theorem prescribedFiniteFiber (A : Finset ℚ) (f : ℚ → ℚ)
    (extra : ∀ t, t ∉ A → f t ≠ 0)
    (bound : ∀ t, -1 < f t * ∏ a ∈ A, (t - a)) (t y : ℚ) :
    (y ^ 3 = 1 + (f t * ∏ a ∈ A, (t - a)) ^ 3) ↔ t ∈ A ∧ y = 1 := by
  rw [trigonalFiber _ _ (bound t)]
  suffices h : (f t * ∏ a ∈ A, (t - a)) = 0 ↔ t ∈ A by rw [h]
  rw [mul_eq_zero, Finset.prod_eq_zero_iff]
  constructor
  · rintro (h | ⟨a, ha, ht⟩)
    · by_contra hn
      exact extra t hn h
    · exact (sub_eq_zero.mp ht).symm ▸ ha
  · intro ht
    exact Or.inr ⟨t, ht, sub_self t⟩

end EllipticProjectiveEnvelope
