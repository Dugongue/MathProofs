# Lean statements supporting two proofs

These two lemmas were checked with Lean 4.33.0 and Mathlib. The complete group, topology and computability arguments appear in the accompanying mathematical texts.

## Eliminating the two horizontal coordinates

Axioms recorded for this lemma are `propext`, `Quot.sound`.

```lean
import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Tactic.Abel

theorem three_axes_central {A Z : Type*} [AddCommGroup A] [AddCommGroup Z]
    (B : A →+ A →+ Z) (c : Z) :
    (∃ x y t : A, (x + t, y + t, B x y + B x y + B t t + B x t + B x t) =
      ((0 : A), (0 : A), c)) ↔ ∃ t : A, B t t = c := by
  constructor
  · rintro ⟨x, y, t, h⟩
    have hx : x + t = 0 := congrArg Prod.fst h
    have hy : y + t = 0 := congrArg (fun v : A × A × Z => v.2.1) h
    have hz := congrArg (fun v : A × A × Z => v.2.2) h
    obtain rfl : x = -t := eq_neg_of_add_eq_zero_left hx
    obtain rfl : y = -t := eq_neg_of_add_eq_zero_left hy
    refine ⟨t, ?_⟩
    change B (-t) (-t) + B (-t) (-t) + B t t + B (-t) t + B (-t) t = c at hz
    simp only [map_neg, AddMonoidHom.neg_apply, neg_neg] at hz
    calc
      B t t = B t t + B t t + B t t + -(B t t) + -(B t t) := by abel
      _ = c := hz
  · rintro ⟨t, rfl⟩
    refine ⟨-t, -t, t, ?_⟩
    simp only [neg_add_cancel, map_neg, AddMonoidHom.neg_apply, neg_neg]
    congr 2 <;> abel
```

## Crossing the middle Engel displacement

Axioms recorded for this lemma are `propext`, `Classical.choice`, `Quot.sound`.

```lean
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.NormNum

theorem engel_crossing_bound {T M : ℝ} (hT : 0 ≤ T) (f : ℝ → ℝ)
    (hf : ContinuousOn f (Set.Icc 0 1)) (h0 : f 0 = -T) (h1 : f 1 = T)
    (h : ∀ t ∈ Set.Icc (0 : ℝ) 1, |(f t)^2 - T^2| ≤ M^3) :
    T^2 ≤ M^3 := by
  have mem : (0 : ℝ) ∈ Set.Icc (f 0) (f 1) := by
    rw [h0, h1]
    exact ⟨neg_nonpos.mpr hT, hT⟩
  obtain ⟨s, hs, hzero⟩ := intermediate_value_Icc (zero_le_one : (0 : ℝ) ≤ 1) hf mem
  have at_s := h s hs
  simpa [hzero, abs_of_nonneg (sq_nonneg T)] using at_s
```
