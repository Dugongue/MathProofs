import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.GroupTheory.Subgroup.Center

namespace LocalKernel

variable {I G H : Type*} [DecidableEq I] [Group G] [Group H]

/-- A configuration whose only possible nonidentity value is at site i. -/
def spike (i : I) (g : G) : I → G :=
  fun j => if j = i then g else 1

/-- A group homomorphism on a full configuration group has central kernel values
provided each nonidentity one-site configuration has nonidentity image. -/
theorem kernel_value_mem_center (F : (I → G) →* H)
    (single : ∀ i g, F (spike i g) = 1 → g = 1)
    {c : I → G} (hc : F c = 1) (i : I) :
    c i ∈ Subgroup.center G := by
  rw [Subgroup.mem_center_iff]
  intro g
  let s := spike i g
  let z := (s * c) * (c * s)⁻¹
  have hz : F z = 1 := by simp [z, hc]
  have hzspike : z = spike i (z i) := by
    funext j
    by_cases hji : j = i
    · subst j
      simp [spike]
    · simp [z, s, spike, hji, Pi.mul_apply, Pi.inv_apply]
  have hzi : z i = 1 := single i (z i) (hzspike ▸ hz)
  apply mul_inv_eq_one.mp
  simpa [z, s, spike, Pi.mul_apply, Pi.inv_apply] using hzi

end LocalKernel

#print axioms LocalKernel.kernel_value_mem_center
