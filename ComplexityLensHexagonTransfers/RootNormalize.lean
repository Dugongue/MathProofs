import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel

namespace ComplexityLensHexagonTransfers

def rootNormalize {V K : Type*} [AddCommGroup K] (a : V → V → K) (r u v : V) : K :=
  a u v + a r u - a r v

theorem rootNormalizeIff {V K : Type*} [AddCommGroup K] (a b : V → V → K) (r : V) :
    (∀ u v, rootNormalize a r u v = rootNormalize b r u v) ↔
      ∃ t : V → K, ∀ u v, b u v = a u v + t v - t u := by
  constructor
  · intro h
    refine ⟨fun v => b r v - a r v, ?_⟩
    intro u v
    have hn := h u v
    unfold rootNormalize at hn
    calc
      b u v = (b u v + b r u - b r v) - b r u + b r v := by abel
      _ = (a u v + a r u - a r v) - b r u + b r v := by rw [hn]
      _ = _ := by
        simp only [sub_eq_add_neg, neg_add_rev, neg_neg]
        abel
  · rintro ⟨t, ht⟩ u v
    unfold rootNormalize
    rw [ht u v, ht r u, ht r v]
    abel

end ComplexityLensHexagonTransfers
