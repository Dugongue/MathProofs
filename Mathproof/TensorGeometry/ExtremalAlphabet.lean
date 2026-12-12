import Mathproof.TensorGeometry.ExtremalLowerSet
import Mathlib.Data.Fintype.Fin

/-!
# Exact exclusion profiles over finite alphabets

The two-site polynomial tensor filter charges one dimension per possible
monomial. With exact exclusion profiles, the right index set is the lower
closure of the realizable profiles. An impossible profile must be discarded
before taking the lower closure. A matching construction pads the tests
to the prescribed sizes without banning the word itself.
-/

namespace AlphabetExclusion

open Finset

variable {I : Type} [Fintype I] (A : I → Type) [∀ i, Fintype (A i)]

/-- The monomial indices dominated by a realizable profile from D. -/
noncomputable def indices (D : Set (I → ℕ)) : Finset (I → ℕ) := by
  classical
  exact (Fintype.piFinset fun i => range (Fintype.card (A i))).filter
    (fun t => ∃ d ∈ D, (∀ i, d i < Fintype.card (A i)) ∧ t ≤ d)

lemma mem_indices (D : Set (I → ℕ)) (t : I → ℕ) :
    t ∈ indices A D ↔ ∃ d ∈ D, (∀ i, d i < Fintype.card (A i)) ∧ t ≤ d := by
  classical
  unfold indices
  rw [Finset.mem_filter]
  refine ⟨And.right, fun h => ⟨?_, h⟩⟩
  obtain ⟨d, _, hd, ht⟩ := h
  exact Fintype.mem_piFinset.mpr fun i => mem_range.mpr ((ht i).trans_lt (hd i))

/-- An arbitrary set D prescribes the exact vectors of exclusion counts.
Each row survives its own test and rejects every earlier row. -/
theorem alphabet_bound {U : Type} [Fintype U] [LinearOrder U]
    (D : Set (I → ℕ)) (x : U → ∀ i, A i) (ban : U → ∀ i, Finset (A i))
    (budget : ∀ u, (fun i => (ban u i).card) ∈ D)
    (survive : ∀ u i, x u i ∉ ban u i)
    (separate : ∀ u v, v < u → ∃ i, x v i ∈ ban u i) :
    Fintype.card U ≤ (indices A D).card := by
  classical
  let e (i : I) (a : A i) : ℚ := (Fintype.equivFin (A i) a).val
  have inj (i : I) : Function.Injective (e i) := by
    intro a b hab
    exact (Fintype.equivFin (A i)).injective (Fin.ext (Nat.cast_injective hab))
  refine LowerSetExclusion.lower_set_bound (indices A D) ?_
    (fun u i => e i (x u i)) (fun u i => (ban u i).image (e i)) ?_ ?_ ?_
  · intro a ha b hb
    obtain ⟨d, hd, hr, had⟩ := (mem_indices A D a).mp ha
    exact (mem_indices A D b).mpr ⟨d, hd, hr, hb.trans had⟩
  · intro u
    have size (i : I) : ((ban u i).image (e i)).card = (ban u i).card :=
      card_image_of_injective _ (inj i)
    simp only [size, mem_indices]
    exact ⟨_, budget u, fun i => Finset.card_lt_univ_of_notMem (survive u i), le_rfl⟩
  · intro u i h
    obtain ⟨a, ha, he⟩ := mem_image.mp h
    exact survive u i (inj i he ▸ ha)
  · intro u v h
    obtain ⟨i, hi⟩ := separate u v h
    exact ⟨i, Finset.mem_image_of_mem _ hi⟩

/-- Every set of exact profiles attains the bound on the given alphabets.
Index the words by a linear extension of the monomial indices. For row t,
choose a dominating profile d and ban symbols 0 through d(i) except t(i). -/
theorem alphabet_attains (D : Set (I → ℕ)) :
    ∃ (U : Type) (_ : Fintype U) (_ : LinearOrder U)
      (x : U → ∀ i, A i) (ban : U → ∀ i, Finset (A i)),
      Fintype.card U = (indices A D).card ∧
      (∀ u, (fun i => (ban u i).card) ∈ D) ∧
      (∀ u i, x u i ∉ ban u i) ∧
      (∀ u v, v < u → ∃ i, x v i ∈ ban u i) := by
  classical
  let E := indices A D
  let a : LinearExtension E → E := fun t => t
  let _ : Fintype (LinearExtension E) := inferInstanceAs (Fintype E)
  have feasible (u : LinearExtension E) :
      ∃ d ∈ D, (∀ i, d i < Fintype.card (A i)) ∧ (a u).val ≤ d :=
    (mem_indices A D _).mp (a u).property
  choose d hd hr hle using feasible
  let f (i : I) := (Fintype.equivFin (A i)).symm
  let t (u : LinearExtension E) (i : I) : Fin (Fintype.card (A i)) :=
    ⟨(a u).val i, (hle u i).trans_lt (hr u i)⟩
  let p (u : LinearExtension E) (i : I) : Fin (Fintype.card (A i)) := ⟨d u i, hr u i⟩
  refine ⟨LinearExtension E, inferInstance, inferInstance, fun u i => f i (t u i),
    fun u i => ((Iic (p u i)).erase (t u i)).image (f i), ?_, ?_, ?_, ?_⟩
  · exact Fintype.card_coe E
  · intro u
    have size (i : I) : (((Iic (p u i)).erase (t u i)).image (f i)).card = d u i := by
      have hi : t u i ∈ Iic (p u i) := mem_Iic.mpr (hle u i)
      rw [card_image_of_injective _ (f i).injective, card_erase_of_mem hi, Fin.card_Iic]
      rfl
    simp only [size]
    exact hd u
  · intro u i h
    obtain ⟨j, hj, he⟩ := mem_image.mp h
    exact (mem_erase.mp hj).1 ((f i).injective he)
  · intro u v h
    have bad : ¬ ∀ i, (a u).val i ≤ (a v).val i := by
      intro hle'
      exact (not_le_of_gt h) ((toLinearExtension (α := ↥E)).monotone (show a u ≤ a v from hle'))
    obtain ⟨i, hi⟩ := not_forall.mp bad
    have lt : t v i < t u i := lt_of_not_ge hi
    have le : t u i ≤ p u i := hle u i
    exact ⟨i, mem_image_of_mem _ (mem_erase.mpr ⟨lt.ne, mem_Iic.mpr (lt.le.trans le)⟩)⟩

end AlphabetExclusion

#print axioms AlphabetExclusion.alphabet_bound
#print axioms AlphabetExclusion.alphabet_attains
