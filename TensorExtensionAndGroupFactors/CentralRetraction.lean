import Mathlib.Algebra.Group.Hom.Defs

namespace GroupAlgebraFactors

variable {G H : Type*} [Group G] [Group H]

theorem retraction_coordinates
    (i : H →* G) (r : G →* H) (hi : ∀ h, r (i h) = h) (g : G) :
    ∃! x : G × H, r x.1 = 1 ∧ x.1 * i x.2 = g := by
  refine ⟨(g * (i (r g))⁻¹, r g), ⟨?_, ?_⟩, ?_⟩
  · rw [map_mul, map_inv, hi, mul_inv_cancel]
  · exact inv_mul_cancel_right g (i (r g))
  · rintro ⟨x, h⟩ ⟨hx, hg⟩
    have hh : h = r g := by
      have eq := congrArg r hg
      rw [map_mul, hx, hi, one_mul] at eq
      exact eq
    subst h
    apply Prod.ext
    · calc
        x = (x * i (r g)) * (i (r g))⁻¹ := (mul_inv_cancel_right x (i (r g))).symm
        _ = g * (i (r g))⁻¹ := by rw [hg]
    · rfl

theorem central_coordinates_mul
    (i : H →* G) (hc : ∀ (g : G) (h : H), i h * g = g * i h)
    (x y : G × H) :
    (x.1 * y.1) * i (x.2 * y.2) = (x.1 * i x.2) * (y.1 * i y.2) := by
  rw [map_mul, ← mul_assoc, mul_assoc x.1 y.1 (i x.2), ← hc y.1 x.2]
  simp only [mul_assoc]

end GroupAlgebraFactors
