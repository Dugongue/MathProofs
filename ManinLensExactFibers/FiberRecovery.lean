import Mathlib.RingTheory.Norm.Basic

open scoped BigOperators

namespace ExactSmoothRealization

theorem norm_compress_iff {K L ι : Type*} [Field K] [Field L] [Algebra K L]
    [Fintype ι] (b : Module.Basis ι K L) (f : ι → K) :
    Algebra.norm K (∑ i, f i • b i) = 0 ↔ ∀ i, f i = 0 := by
  classical
  rw [Algebra.norm_eq_zero_iff_of_basis b, ← b.equivFun_symm_apply]
  constructor
  · intro h i
    have he : f = 0 := by
      apply b.equivFun.symm.injective
      simpa only [map_zero] using h
    exact congrFun he i
  · intro h
    have he : f = 0 := funext h
    simp [he]

/-- The projection of a pullback along a map with one marked point is an exact recovery map. -/
def recoverPoints {X C K : Type*} (f : X → K) (t : C → K) (good : X → Prop)
    (p : C) (hp : ∀ c, c = p) :
    {v : X × C // f v.1 = t v.2 ∧ good v.1} ≃ {x : X // f x = t p ∧ good x} where
  toFun v := ⟨v.1.1, by simpa only [hp v.1.2] using v.2⟩
  invFun x := ⟨(x.1, p), x.2⟩
  left_inv v := Subtype.ext (Prod.ext rfl (hp v.1.2).symm)
  right_inv _ := rfl

theorem recoverPoints_round_trip {X C K : Type*} (f : X → K) (t : C → K)
    (good : X → Prop) (p : C) (hp : ∀ c, c = p)
    (v : {v : X × C // f v.1 = t v.2 ∧ good v.1}) :
    (recoverPoints f t good p hp).symm (recoverPoints f t good p hp v) = v :=
  (recoverPoints f t good p hp).symm_apply_apply v

end ExactSmoothRealization
