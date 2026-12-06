import Mathlib.Tactic

namespace DualCubeNine

/-- One positive scale clears a whole finite rational list, with even integer outputs. -/
theorem common_even_scale (xs : List ℚ) :
    ∃ D : ℤ, 0 < D ∧ ∀ x ∈ xs, ∃ z : ℤ, (D : ℚ)*x = 2*(z : ℚ) := by
  induction xs with
  | nil => exact ⟨1, by decide, by simp⟩
  | cons q qs ih =>
    obtain ⟨d, hd, hqs⟩ := ih
    refine ⟨d*(2*(q.den : ℤ)), by positivity, ?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with h | h
    · subst x
      refine ⟨d*q.num, ?_⟩
      have hnum : (q.num : ℚ) = q * q.den := by
        apply (div_eq_iff (by exact_mod_cast q.den_ne_zero)).mp
        exact q.num_div_den
      push_cast
      rw [hnum]
      ring
    · obtain ⟨v,hv⟩ := hqs x h
      refine ⟨(2*(q.den : ℤ))*v, ?_⟩
      push_cast
      linear_combination (2*(q.den : ℚ))*hv

/-- First-degree registers get even denominators; the second-degree registers
use the same D and contain twice each square or partial sum divided by D². -/
theorem two_degree_scale (first second : List ℚ) :
    ∃ D : ℤ, 0 < D ∧
      (∀ q ∈ first, ∃ n : ℤ, (D : ℚ) / q = 2*(n : ℚ)) ∧
      (∀ r ∈ second, ∃ m : ℤ, (D : ℚ)^2 / (2*r) = (m : ℚ)) := by
  obtain ⟨D, hd, h⟩ := common_even_scale ((first ++ second).map fun t => t⁻¹)
  refine ⟨D, hd, ?_, ?_⟩
  · intro q hq
    have hmem : q⁻¹ ∈ (first ++ second).map (fun t => t⁻¹) :=
      List.mem_map.mpr ⟨q, List.mem_append_left _ hq, rfl⟩
    simpa [div_eq_mul_inv] using h _ hmem
  · intro r hr
    have hmem : r⁻¹ ∈ (first ++ second).map (fun t => t⁻¹) :=
      List.mem_map.mpr ⟨r, List.mem_append_right _ hr, rfl⟩
    obtain ⟨z,hz⟩ := h _ hmem
    refine ⟨D*z, ?_⟩
    push_cast
    rw [div_eq_mul_inv, mul_inv_rev]
    linear_combination (D : ℚ) / 2 * hz

end DualCubeNine
