import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Algebra.Group.Subgroup.Basic

namespace UnitSumOrbit

theorem normalClosure_le_stabilizer_of_covered_orbit
    {G A I : Type*} [Group G] [MulAction G A]
    (H : Subgroup G) (x : A) (occurrence : I → A)
    (fixed : ∀ h ∈ H, ∀ i, h • occurrence i = occurrence i)
    (covered : ∀ g : G, ∃ i, occurrence i = g • x) :
    Subgroup.normalClosure (H : Set G) ≤ MulAction.stabilizer G x := by
  let N : Subgroup G :=
    { carrier := {h | ∀ g : G, h • (g • x) = g • x}
      one_mem' := by
        intro g
        exact one_smul G (g • x)
      mul_mem' := by
        intro a b ha hb g
        rw [mul_smul, hb g, ha g]
      inv_mem' := by
        intro a ha g
        show a⁻¹ • (g • x) = g • x
        calc
          a⁻¹ • (g • x) = a⁻¹ • (a • (g • x)) := congrArg (a⁻¹ • ·) (ha g).symm
          _ = g • x := inv_smul_smul a (g • x) }
  have normalN : N.Normal := by
    constructor
    intro a ha b g
    change ∀ t : G, a • (t • x) = t • x at ha
    calc
      (b * a * b⁻¹) • (g • x) = b • (a • ((b⁻¹ * g) • x)) := by
        simp only [mul_smul]
      _ = b • ((b⁻¹ * g) • x) := congrArg (b • ·) (ha (b⁻¹ * g))
      _ = g • x := by rw [← mul_smul, ← mul_assoc, mul_inv_cancel, one_mul]
  have contained : (H : Set G) ⊆ (N : Set G) := by
    intro h hh g
    obtain ⟨i, hi⟩ := covered g
    rw [← hi]
    exact fixed h hh i
  have close : Subgroup.normalClosure (H : Set G) ≤ N :=
    Subgroup.normalClosure_le_normal contained
  intro h hh
  have hfix : ∀ g : G, h • (g • x) = g • x := close hh
  exact MulAction.mem_stabilizer_iff.mpr (by simpa only [one_smul] using hfix 1)

end UnitSumOrbit
