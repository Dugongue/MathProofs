import Init

theorem threePairRigidity {Q : Type} (e : Q) (f : Q → Q → Q → Q)
    (a : ∀ x, f x e e = x) (b : ∀ y, f e y e = y) (c : ∀ z, f e e z = z)
    (xy : ∀ x y u v z, f x y e = f u v e → f x y z = f u v z)
    (xz : ∀ x z u w y, f x e z = f u e w → f x y z = f u y w)
    (yz : ∀ y z v w x, f e y z = f e v w → f x y z = f x v w) :
    (∀ x y, f x y e = f y x e) ∧
    (∀ x y z, f (f x y e) z e = f x (f y z e) e) ∧
    (∀ x y z, f x y z = f (f x y e) z e) := by
  have p : ∀ x y, f x e y = f x y e := fun x y => yz e y y e x ((c y).trans (b y).symm)
  have q : ∀ x y, f e x y = f y x e := fun x y => xz e y y e x ((c y).trans (a y).symm)
  have r : ∀ x y, f e x y = f x e y := fun x y => xy e x x e y ((b x).trans (a x).symm)
  have factor : ∀ x y z, f x y z = f (f x y e) z e := by
    intro x y z
    exact (xy x y (f x y e) e z (a _).symm).trans (p _ _)
  refine ⟨fun x y => ((p x y).symm.trans (r x y).symm).trans (q x y), ?_, factor⟩
  intro x y z
  apply (factor x y z).symm.trans
  exact yz y z (f y z e) e x (((r y z).trans (p y z)).trans (b _).symm)

#print axioms threePairRigidity
