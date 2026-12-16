import Mathlib.Algebra.Group.Basic

theorem triangleForcesAdditivity {G : Type} [AddCommGroup G]
    (A B C : G → G) (h₀ : A 0 = 0) (h₁ : B 0 = 0) (h₂ : C 0 = 0)
    (test : ∀ x y z u v w : G, x + z = u + w → -A x + y = -A u + v →
       -B y + -C z = -B v + -C w) :
    (∀ x, C x = B (A x)) ∧ (∀ x z, C (x + z) = C x + C z) := by
  have step (x z : G) : C (x + z) = B (A x) + C z := by
    have h := test x (A x) z 0 0 (x + z) (by simp) (by simp [h₀])
    simpa [h₁, add_comm] using (congrArg (fun t => -t) h.symm)
  have prod (x : G) : C x = B (A x) := by simpa [h₂] using step x 0
  exact ⟨prod, fun x z => (step x z).trans (congrArg (fun t => t + C z) (prod x).symm)⟩

#print axioms triangleForcesAdditivity
