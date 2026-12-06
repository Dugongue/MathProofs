import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega

/-!
# Fourier characters of the real Manin shear

The private circle-character lemma is adapted from Google DeepMind's
PaperLib/Dynamics/Ergodic/KoopmanSpectrum.lean at revision
642cfe616ff9cac7357068d0bb3f4043ef4a7be6 (Apache-2.0).
-/

namespace ManinSkewFourier

abbrev Torus := AddCircle (1 : ℝ) × AddCircle (1 : ℝ)

def shear (a : AddCircle (1 : ℝ)) (p : Torus) : Torus :=
  (p.1 + a, p.2 + (2 : ℤ) • p.1 + a)

noncomputable def character (m n : ℤ) (p : Torus) : ℂ :=
  fourier m p.1 * fourier n p.2

private lemma fourier_add_pt (n : ℤ) (a x : AddCircle (1 : ℝ)) :
    fourier n (a + x) =
      fourier n a * fourier n x := by
  simp only [fourier_apply, smul_add, AddCircle.toCircle_add, Circle.coe_mul]

/-- Pullback of a character by the Manin shear. -/
theorem character_shear (a : AddCircle (1 : ℝ)) (m n : ℤ) (p : Torus) :
    character m n (shear a p) =
      fourier (m + n) a * character (m + 2 * n) n p := by
  simp only [character, shear, fourier_add_pt, fourier_add]
  rw [show 2 * n = n * 2 by omega]
  simp only [fourier_apply, mul_smul]
  ring

/-- Two labels at the same vertical frequency have the same orbit exactly
when their difference is divisible by the horizontal step. -/
theorem label_orbit_iff (m m' n : ℤ) :
    (∃ k : ℤ, m' = m + 2 * n * k) ↔ (2 * n) ∣ (m' - m) := by
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨k, by ring⟩
  · rintro ⟨k, hk⟩
    exact ⟨k, by omega⟩

/-- Every nonhorizontal label orbit is indexed injectively by the integers. -/
theorem nonhorizontal_label_injective {n : ℤ} (hn : n ≠ 0) (m : ℤ) :
    Function.Injective (fun k : ℤ => m + 2 * n * k) := by
  intro k j h
  have hmul : (2 * n) * k = (2 * n) * j := add_left_cancel h
  exact (mul_right_inj' (mul_ne_zero (by decide : (2 : ℤ) ≠ 0) hn)).mp hmul

end ManinSkewFourier
