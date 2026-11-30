import Mathlib.RingTheory.Nakayama
import Mathlib.Algebra.Algebra.Subalgebra.Lattice

open scoped Pointwise

theorem finiteSubalgebra_eq_top_of_surjective_mod_jacobson {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] [Module.Finite R A]
    (S : Subalgebra R A) (I : Ideal R) (hI : I ≤ (⊥ : Ideal R).jacobson)
    (h : Function.Surjective
      ((I • (⊤ : Submodule R A)).mkQ ∘ₗ S.toSubmodule.subtype)) :
    S = ⊤ := by
  have hs : Function.Surjective S.toSubmodule.subtype :=
    LinearMap.surjective_of_surjective_comp_mkQ _ I hI h
  apply top_unique
  intro a _
  obtain ⟨b, hb⟩ := hs a
  change (b : A) = a at hb
  rw [← hb]
  exact b.property
