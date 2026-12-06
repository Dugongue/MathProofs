import WitnessBase

open scoped symmDiff
open Relation

namespace CoverFaces

variable {I : Type*} [DecidableEq I]

/-- A vertex of `R` incident to `x` by an edge in the specified face. -/
def RedParent (R : Vertex I → Prop) (base free x r : Vertex I) : Prop :=
  Slice R base free r ∧ ∃ i ∈ free, r = x ∆ {i}

theorem red_parent_distance {R : Vertex I → Prop} {base free x r : Vertex I}
    (h : RedParent R base free x r) : (x ∆ r).card = 1 := by
  obtain ⟨_, i, _, rfl⟩ := h
  rw [symmDiff_symmDiff_cancel_left, Finset.card_singleton]

theorem neighbor_distance {R : Vertex I → Prop} {x y : Vertex I}
    (h : Neighbor R x y) : (x ∆ y).card = 2 := by
  obtain ⟨_, _, i, j, ne, hd, _⟩ := h
  rw [hd, Finset.card_pair ne]

theorem xor_card_parity (x y : Vertex I) :
    (x ∆ y).card % 2 = (x.card + y.card) % 2 := by
  have hc : (x ∆ y).card = (x.card - (x ∩ y).card) + (y.card - (x ∩ y).card) := by
    rw [Finset.symmDiff_def, Finset.card_union_of_disjoint, Finset.card_sdiff,
      Finset.card_sdiff, Finset.inter_comm y x]
    exact Finset.disjoint_left.mpr fun _ hr hs =>
      (Finset.mem_sdiff.mp hr).2 (Finset.mem_sdiff.mp hs).1
  have hx : (x ∩ y).card ≤ x.card := Finset.card_le_card Finset.inter_subset_left
  have hy : (x ∩ y).card ≤ y.card := Finset.card_le_card Finset.inter_subset_right
  omega

theorem even_of_odd_red_parent {R : Vertex I → Prop} {base free x r : Vertex I}
    (odd : ∀ z, R z → z.card % 2 = 1) (h : RedParent R base free x r) :
    x.card % 2 = 0 := by
  have hmod := xor_card_parity x r
  rw [red_parent_distance h] at hmod
  have hr := odd r h.1.1
  omega

/-- In a relation supported on odd sets, every distance-two pair in a face
has a direct short witness in that face. -/
theorem odd_fiber_short {R : Vertex I → Prop} {base free x y : Vertex I}
    (odd : ∀ z, R z → z.card % 2 = 1)
    (hx : Slice R base free x) (hy : Slice R base free y) (h : (x ∆ y).card = 2) :
    Short (Slice R base free) x y := by
  obtain ⟨i, j, ne, diff⟩ := Finset.card_eq_two.mp h
  apply short_of_neighbor
  refine ⟨hx, hy, i, j, ne, diff, Or.inl ?_⟩
  intro intermediate
  have hmod := xor_card_parity x (x ∆ {i})
  rw [symmDiff_symmDiff_cancel_left, Finset.card_singleton] at hmod
  have hredX := odd x hx.1
  have hredI := odd (x ∆ {i}) intermediate.1
  omega

private theorem parent_pair_left {i j : I} (ne : i ≠ j) :
    ({i, j} : Vertex I) ∆ {i} = {j} := by
  ext a
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

private theorem parent_pair_right {i j : I} (ne : i ≠ j) :
    ({i, j} : Vertex I) ∆ {j} = {i} := by
  ext a
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

private theorem parent_singletons {i j : I} (ne : i ≠ j) :
    ({i} : Vertex I) ∆ {j} = {i, j} := by
  ext a
  simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
  grind

/-- The intermediate point of a blue move is a red parent of both endpoints. -/
theorem blue_edge_red_parent {R : Vertex I → Prop} {base free x y : Vertex I}
    (edge : Neighbor (Slice (fun z => ¬ R z) base free) x y) :
    ∃ r, RedParent R base free x r ∧ RedParent R base free y r := by
  classical
  obtain ⟨⟨_, hx⟩, ⟨_, hy⟩, i, j, ne, hd, cut⟩ := edge
  have subset := face_pair hx hy
  have hi : i ∈ free := subset (by simp [hd])
  have hj : j ∈ free := subset (by simp [hd])
  have yform : y = x ∆ ({i, j} : Vertex I) := by
    rw [← hd, symmDiff_symmDiff_cancel_left]
  rcases cut with cut | cut
  · have hrFace := face_flip hx hi
    have hr : R (x ∆ {i}) := by
      by_contra nr
      exact cut ⟨nr, hrFace⟩
    refine ⟨x ∆ {i}, ⟨⟨hr, hrFace⟩, i, hi, rfl⟩, ⟨⟨hr, hrFace⟩, j, hj, ?_⟩⟩
    rw [yform, symmDiff_assoc, parent_pair_right ne]
  · have hrFace := face_flip hx hj
    have hr : R (x ∆ {j}) := by
      by_contra nr
      exact cut ⟨nr, hrFace⟩
    refine ⟨x ∆ {j}, ⟨⟨hr, hrFace⟩, j, hj, rfl⟩, ⟨⟨hr, hrFace⟩, i, hi, ?_⟩⟩
    rw [yform, symmDiff_assoc, parent_pair_left ne]

/-- Two red parents of a blue point are connected within their face. -/
theorem red_parents_join {R : Vertex I → Prop} {base free x r s : Vertex I}
    (hx : ¬ R x) (hr : RedParent R base free x r) (hs : RedParent R base free x s) :
    ReflTransGen (Neighbor (Slice R base free)) r s := by
  obtain ⟨hr, i, _, rfl⟩ := hr
  obtain ⟨hs, j, _, rfl⟩ := hs
  by_cases hij : i = j
  · subst j
    exact .refl
  · apply ReflTransGen.single
    refine ⟨hr, hs, i, j, hij, ?_, Or.inl ?_⟩
    · rw [symmDiff_comm x {i}, difference_chain, parent_singletons hij]
    · rw [symmDiff_symmDiff_cancel_right]
      exact fun h => hx h.1

/-- A nontrivial blue trace induces a red trace between parents of its endpoints. -/
theorem blue_trace_red_parents {R : Vertex I → Prop} {base free x y : Vertex I}
    (p : ReflTransGen (Neighbor (Slice (fun z => ¬ R z) base free)) x y)
    (hne : x ≠ y) :
    ∃ r s, RedParent R base free x r ∧ RedParent R base free y s ∧
      ReflTransGen (Neighbor (Slice R base free)) r s := by
  have lift {y} (p : ReflTransGen (Neighbor (Slice (fun z => ¬ R z) base free)) x y) :
      x = y ∨ ∃ r s, RedParent R base free x r ∧ RedParent R base free y s ∧
        ReflTransGen (Neighbor (Slice R base free)) r s := by
    induction p with
    | refl => exact Or.inl rfl
    | @tail u v p edge ih =>
      obtain ⟨z, hzU, hzV⟩ := blue_edge_red_parent edge
      rcases ih with he | ⟨r, s, hr, hs, trace⟩
      · subst u
        exact Or.inr ⟨z, z, hzU, hzV, .refl⟩
      · exact Or.inr ⟨r, z, hr, hzV, trace.trans (red_parents_join edge.1.1 hs hzU)⟩
  exact (lift p).resolve_left hne

/-- A common external cut direction gives a three-face witness if the chosen
intermediate vertex in the translated square remains in the relation. -/
theorem short_of_external_helper {S : Vertex I → Prop} {x y : Vertex I} {a b d : I}
    (ab : a ≠ b) (da : d ≠ a) (db : d ≠ b) (diff : x ∆ y = {a, b})
    (sx : S x) (sy : S y) (sz : S ((x ∆ {a}) ∆ {d}))
    (cutx : ¬ S (x ∆ {d})) (cuty : ¬ S (y ∆ {d})) : Short S x y := by
  let free : Vertex I := {a, b, d}
  let z : Vertex I := (x ∆ {a}) ∆ {d}
  have yform : y = (x ∆ {a}) ∆ {b} := by
    rw [symmDiff_assoc, parent_singletons ab, ← diff, symmDiff_symmDiff_cancel_left]
  have faceX := face_refl x free
  have faceA : OnFace x free (x ∆ {a}) := face_flip faceX (by simp [free])
  have faceZ : OnFace x free z := face_flip faceA (by simp [free])
  have faceY : OnFace x free y := by
    rw [yform]
    exact face_flip faceA (by simp [free])
  have xz : x ∆ z = {a, d} := by
    change x ∆ ((x ∆ {a}) ∆ {d}) = {a, d}
    rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left,
      parent_singletons da.symm]
  have zy : z ∆ y = {b, d} := by
    change ((x ∆ {a}) ∆ {d}) ∆ y = {b, d}
    rw [yform, symmDiff_comm (x ∆ {a}) {d}, difference_chain,
      parent_singletons db, Finset.pair_comm]
  have cutZ : ¬ S (z ∆ {b}) := by
    change ¬ S (((x ∆ {a}) ∆ {d}) ∆ {b})
    rw [symmDiff_right_comm, ← yform]
    exact cuty
  have e₁ : Neighbor (Slice S x free) x z :=
    ⟨⟨sx, faceX⟩, ⟨sz, faceZ⟩, a, d, da.symm, xz, .inr (fun h => cutx h.1)⟩
  have e₂ : Neighbor (Slice S x free) z y :=
    ⟨⟨sz, faceZ⟩, ⟨sy, faceY⟩, b, d, db.symm, zy, .inl (fun h => cutZ h.1)⟩
  refine ⟨?_, free, Finset.card_le_three, faceX, faceY, (ReflTransGen.single e₁).tail e₂⟩
  rw [diff, Finset.card_pair ab]

theorem blue_short_of_red_middle {R : Vertex I → Prop} {base free x y : Vertex I}
    (hx : Slice (fun z => ¬ R z) base free x)
    (hy : Slice (fun z => ¬ R z) base free y)
    (dist : (x ∆ y).card = 2) {d : I} (dd : d ∈ x ∆ y) (rd : R (x ∆ {d})) :
    Short (Slice (fun z => ¬ R z) base free) x y := by
  obtain ⟨a, b, ab, diff⟩ := Finset.card_eq_two.mp dist
  apply short_of_neighbor
  refine ⟨hx, hy, a, b, ab, diff, ?_⟩
  rw [diff] at dd
  simp only [Finset.mem_insert, Finset.mem_singleton] at dd
  rcases dd with da | db
  · subst d
    exact Or.inl (fun z => z.1 rd)
  · subst d
    exact Or.inr (fun z => z.1 rd)

/-- A common red direction supplies a short bridge in an odd-red coloring. -/
theorem blue_short_of_red_helper {R : Vertex I → Prop} {base free x y : Vertex I}
    (odd : ∀ z, R z → z.card % 2 = 1)
    (hx : Slice (fun z => ¬ R z) base free x)
    (hy : Slice (fun z => ¬ R z) base free y)
    (dist : (x ∆ y).card = 2) {d : I} (dfree : d ∈ free)
    (rdx : R (x ∆ {d})) (rdy : R (y ∆ {d})) :
    Short (Slice (fun z => ¬ R z) base free) x y := by
  by_cases dd : d ∈ x ∆ y
  · exact blue_short_of_red_middle hx hy dist dd rdx
  obtain ⟨a, b, ab, diff⟩ := Finset.card_eq_two.mp dist
  have da : d ≠ a := fun eq => dd (by simp [diff, eq])
  have db : d ≠ b := fun eq => dd (by simp [diff, eq])
  let z := (x ∆ {a}) ∆ {d}
  have afree : a ∈ free := face_pair hx.2 hy.2 (by simp [diff])
  have hzFace : OnFace base free z := face_flip (face_flip hx.2 afree) dfree
  have hxEven : x.card % 2 = 0 :=
    even_of_odd_red_parent odd ⟨⟨rdx, face_flip hx.2 dfree⟩, d, dfree, rfl⟩
  have xz : (x ∆ z).card = 2 := by
    change (x ∆ ((x ∆ {a}) ∆ {d})).card = 2
    rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left, parent_singletons da.symm,
      Finset.card_pair da.symm]
  have hzBlue : ¬ R z := by
    intro rz
    have hm := xor_card_parity x z
    rw [xz] at hm
    have hodd := odd z rz
    omega
  exact short_of_external_helper ab da db diff hx hy ⟨hzBlue, hzFace⟩
    (fun h => h.1 rdx) (fun h => h.1 rdy)

end CoverFaces
