import Mathlib.Algebra.Group.Basic
import Mathlib.Logic.Equiv.Basic

/-! Singleton classes detect coordinate permutations and the value of their coefficient map. -/
namespace ComplexityLensHexagon

theorem singletonClassesDetectPerm {I G : Type*} [DecidableEq I] [Group G]
    (i₀ : I) (σ : Equiv.Perm I) (t u : G) (ht : t ≠ 1)
    (third : ∀ i j : I, ∃ k : I, k ≠ i ∧ k ≠ j)
    (h : ∀ j : I, ∃ z : G, ∀ i : I,
      (if i = σ j then u else 1) = z * (if i = j then t else 1)) :
    σ = Equiv.refl I ∧ u = t := by
  have localFix (j : I) : σ j = j ∧ u = t := by
    obtain ⟨z, hz⟩ := h j
    obtain ⟨k, hkj, hks⟩ := third j (σ j)
    have hzOne : z = 1 := by
      simpa [hkj, hks] using (hz k).symm
    have hs : σ j = j := by
      by_contra hsj
      have hj : j ≠ σ j := Ne.symm hsj
      have htOne : t = 1 := by
        simpa [hj, hzOne] using (hz j).symm
      exact ht htOne
    exact ⟨hs, by simpa [hs, hzOne] using hz j⟩
  refine ⟨?_, (localFix i₀).2⟩
  apply Equiv.ext
  intro j
  exact (localFix j).1

end ComplexityLensHexagon
