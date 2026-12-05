# Lean checks for the face and move calculations

The kernel checks the union-face bound and the identity that preserves the total toggled set when the first move is replaced. [Global exchange argument](LocalToGlobal.md)

```lean
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Card

open scoped symmDiff

namespace CubeExchange

variable {I : Type*} [DecidableEq I]

def agreesOutside (x y : I → Bool) (s : Finset I) : Prop :=
  ∀ i, i ∉ s → x i = y i

theorem join_face {x y z : I → Bool} {s t : Finset I}
    (xy : agreesOutside x y s) (yz : agreesOutside y z t)
    (hs : s.card ≤ 3) (ht : t.card ≤ 3) :
    (s ∪ t).card ≤ 6 ∧
      agreesOutside x y (s ∪ t) ∧ agreesOutside x z (s ∪ t) := by
  refine ⟨le_trans (Finset.card_union_le s t) (Nat.add_le_add hs ht), ?_, ?_⟩
  · intro i hi
    exact xy i (fun h => hi (Finset.mem_union.mpr (.inl h)))
  · intro i hi
    exact (xy i (fun h => hi (Finset.mem_union.mpr (.inl h)))).trans
      (yz i (fun h => hi (Finset.mem_union.mpr (.inr h))))

theorem commute_first {a b c d : Finset I} (h : c ⊆ a ∆ b)
    (hrem : d = (a ∆ b) \ c) :
    c ∆ d = a ∆ b := by
  subst d
  ext i
  simp only [Finset.mem_symmDiff, Finset.mem_sdiff]
  by_cases hc : i ∈ c
  · have hx := h hc
    simp only [Finset.mem_symmDiff] at hx
    simp [hc, hx]
  · simp [hc]

end CubeExchange

theorem cube_join_face {I : Type*} [DecidableEq I] {s t : Finset I} (hs : s.card ≤ 3) (ht : t.card ≤ 3) : (s ∪ t).card ≤ 6 := by
  exact le_trans (Finset.card_union_le s t) (Nat.add_le_add hs ht)
```
