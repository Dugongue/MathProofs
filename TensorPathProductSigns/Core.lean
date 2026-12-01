namespace PathProducts

/-- A map on products descends to a unique bijection on outputs exactly
when the two product maps identify the same pairs. The fibers here are
fibers of the linear maps on the full tensor products. -/
theorem descend_product {P Q Z W : Type}
    (p : P → Z) (q : Q → W) (f : P → Q)
    (hp : ∀ z, ∃ x, p x = z) (hq : ∀ w, ∃ y, q y = w)
    (hf : ∀ y, ∃ x, f x = y)
    (fibers : ∀ x y, p x = p y ↔ q (f x) = q (f y)) :
    ∃ h : Z → W, (∀ x, h (p x) = q (f x)) ∧
      (∀ a b, h a = h b → a = b) ∧ (∀ w, ∃ z, h z = w) ∧
      (∀ h' : Z → W, (∀ x, h' (p x) = q (f x)) → h' = h) := by
  classical
  let s := fun z => Classical.choose (hp z)
  have hs (z : Z) : p (s z) = z := Classical.choose_spec (hp z)
  let h := fun z => q (f (s z))
  have comm (x : P) : h (p x) = q (f x) := (fibers _ _).mp (hs (p x))
  refine ⟨h, comm, ?_, ?_, ?_⟩
  · intro a b hab
    exact (hs a).symm.trans (((fibers _ _).mpr hab).trans (hs b))
  · intro w
    obtain ⟨y, rfl⟩ := hq w
    obtain ⟨x, rfl⟩ := hf y
    exact ⟨p x, comm x⟩
  · intro h' hk
    funext z
    obtain ⟨x, rfl⟩ := hp z
    exact (hk x).trans (comm x).symm

end PathProducts
