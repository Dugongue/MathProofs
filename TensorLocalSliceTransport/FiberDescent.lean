import Mathlib.Logic.Equiv.Defs

theorem lens_fiber_descent {E F V W : Type*}
    (p : E → V) (q : F → W) (u : E ≃ F)
    (hp : Function.Surjective p) (hq : Function.Surjective q)
    (hf : ∀ x y, p x = p y ↔ q (u x) = q (u y)) :
    ∃! f : V → W, Function.Bijective f ∧ ∀ x, f (p x) = q (u x) := by
  classical
  let s : V → E := fun v => Classical.choose (hp v)
  have hs : ∀ v, p (s v) = v := fun v => Classical.choose_spec (hp v)
  let f : V → W := fun v => q (u (s v))
  have hc (x : E) : f (p x) = q (u x) := (hf _ _).mp (hs (p x))
  refine ⟨f, ⟨⟨?_, ?_⟩, hc⟩, ?_⟩
  · intro a b hab
    exact (hs a).symm.trans (((hf _ _).mpr hab).trans (hs b))
  · intro w
    obtain ⟨y, rfl⟩ := hq w
    exact ⟨p (u.symm y), (hc _).trans (by rw [u.apply_symm_apply])⟩
  · intro g hg
    funext v
    obtain ⟨x, rfl⟩ := hp v
    exact (hg.2 x).trans (hc x).symm
