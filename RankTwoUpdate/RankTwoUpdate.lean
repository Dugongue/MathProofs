import Mathlib.LinearAlgebra.Span.Basic

namespace RankTwoUpdate

/-- For a rank-two update that acts by one scalar on its image plane,
the fixed vectors are zero unless this scalar is one. -/
theorem fixed_vectors
    {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    (u v : V) (φ ψ : V →ₗ[K] K) (s : K)
    (hφu : φ u = s) (hφv : φ v = 0)
    (hψu : ψ u = 0) (hψv : ψ v = s) (x : V) :
    φ x • u + ψ x • v = x ↔
      x = 0 ∨ (s = 1 ∧ ∃ a b : K, x = a • u + b • v) := by
  constructor
  · intro hx
    by_cases hs : s = 1
    · exact Or.inr ⟨hs, φ x, ψ x, hx.symm⟩
    · have hφ : φ x * s = φ x := by
        simpa [hφu, hφv, smul_eq_mul] using congrArg φ hx
      have hψ : ψ x * s = ψ x := by
        simpa [hψu, hψv, smul_eq_mul] using congrArg ψ hx
      have vanish (c : K) (hc : c * s = c) : c = 0 := by
        have hcs : c * (s - 1) = 0 := by
          rw [mul_sub, mul_one, hc, sub_self]
        exact (mul_eq_zero.mp hcs).resolve_right (sub_ne_zero.mpr hs)
      exact Or.inl (by simpa [vanish _ hφ, vanish _ hψ] using hx.symm)
  · rintro (rfl | ⟨hs, a, b, rfl⟩)
    · simp
    · simp [hφu, hφv, hψu, hψv, hs, smul_eq_mul]

end RankTwoUpdate
