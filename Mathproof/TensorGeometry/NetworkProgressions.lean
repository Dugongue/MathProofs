import Mathlib.Combinatorics.Additive.AP.Three.Behrend
import Mathlib.Tactic.Abel

/-!
# Exact coordinate restriction on a triangle of wires

In the graph tensor of a triangle, a basis entry is one precisely when
the three pairs of labels agree on the edges they share. A coordinate
restriction picks one pair at each site for each output label. The
criterion below gives both directions for the progression construction
used in the study of triangle tensors, including the no-wrap Behrend
lower bound. See OpenAI, *Euclidean geometry in the asymptotic spectrum
of tensors*, §5, for the role of progression-free sets in diagonal
extraction.
-/

namespace TensorGeometry.Progressions

/-- Each output label consists of an origin and a step. Read the pairs
`(x,x+d)`, `(y+e,y+e+e)`, `(z+f+f,z)` at the three sites. -/
def Diagonal {G : Type} [AddCommMonoid G] (S : Finset G) : Prop :=
  ∀ i j k : G × S,
    (i.1 + i.2.val = j.1 + j.2.val ∧
      j.1 + j.2.val + j.2.val = k.1 + k.2.val + k.2.val ∧ k.1 = i.1) ↔
    (i = j ∧ j = k)

theorem criterion {G : Type} [AddCancelCommMonoid G] (S : Finset G) :
    Diagonal S ↔ ThreeAPFree (S : Set G) := by
  constructor
  · intro h d hd f hf e he hsum
    have hwire : d + e + e = e + f + f := by
      rw [add_assoc e f f, ← hsum]
      abel
    have H := (h (e, ⟨d,hd⟩) (d, ⟨e,he⟩) (e, ⟨f,hf⟩)).mp ⟨add_comm _ _, hwire, rfl⟩
    exact congrArg (fun i : G × S => i.2.val) (H.1.trans H.2)
  · intro h i j k
    constructor
    · rintro ⟨hij,hjk,hki⟩
      have he : i.2.val + j.2.val = k.2.val + k.2.val := by
        rw [← hij, hki, add_assoc, add_assoc] at hjk
        exact add_left_cancel hjk
      have hi : i.2 = k.2 := Subtype.ext (h i.2.property k.2.property j.2.property he)
      have hj : j.2 = k.2 := by
        rw [hi] at he
        exact Subtype.ext (add_left_cancel he)
      rw [hi, hj] at hij
      have hxy := add_right_cancel hij
      exact ⟨Prod.ext hxy (hi.trans hj.symm), Prod.ext (hxy.symm.trans hki.symm) hj⟩
    · rintro ⟨rfl,rfl⟩
      exact ⟨rfl,rfl,rfl⟩

theorem optimal :
    (∀ {G : Type} [AddCancelCommMonoid G] (S : Finset G),
      Diagonal S ↔ ThreeAPFree (S : Set G)) ∧
    ∀ n : ℕ, ∃ S : Finset (Fin (2*n+1)), Diagonal S ∧
      S.card = rothNumberNat n ∧
      ((2*n+1 : ℕ) : ℝ) * (n * Real.exp (-4 * Real.sqrt (Real.log n))) ≤
        (Fintype.card (Fin (2*n+1) × S) : ℝ) := by
  refine ⟨fun S => criterion S, ?_⟩
  intro n
  let k : Fin (2*n+1) := ⟨n,by omega⟩
  obtain ⟨S,_,hc,hs⟩ := addRothNumber_spec (Finset.Iio k)
  have he : S.card = rothNumberNat n := hc.trans (Fin.addRothNumber_eq_rothNumberNat
    (k := k) (by change 2*n ≤ 2*n; exact le_rfl))
  refine ⟨S, (criterion S).mpr hs, he, ?_⟩
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_coe, he, Nat.cast_mul]
  exact mul_le_mul_of_nonneg_left Behrend.roth_lower_bound (Nat.cast_nonneg _)

end TensorGeometry.Progressions
