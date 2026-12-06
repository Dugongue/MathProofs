import ExcursionRoute
import CenterInput
import Prefix

namespace EightGeometry

open EightBridge (ShortPair CenterObstruction)

private theorem entry_axis {G : Vertex → Prop} (tower : TowerFacts G) {p w : Vertex}
    (pole : p = 4 ∨ p = 11) (cw : Chosen G 0 w)
    {a b : Axis} (ha : 4 ≤ a.val) (hb : 4 ≤ b.val) (ne : a ≠ b)
    (hw : w = flip (flip p a) b) :
    ∃ e : Axis, 4 ≤ e.val ∧ e ≠ 7 ∧ w = atDE p e := by
  obtain ⟨word, belongs, eq⟩ := second_word_in_D tower pole cw ha hb ne hw
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at belongs
  rcases belongs with rfl | rfl | rfl
  · exact ⟨4, by decide, by decide, eq⟩
  · exact ⟨5, by decide, by decide, eq⟩
  · exact ⟨6, by decide, by decide, eq⟩

structure LiftedCenter (G : Vertex → Prop) (M : Nat) (e f : Axis) : Prop where
  hiE : 4 ≤ e.val
  hiF : 4 ≤ f.val
  notDE : e ≠ 7
  notDF : f ≠ 7
  entry : Chosen G 0 (atDE 4 e)
  exit : Chosen G 0 (atDE 11 f)
  pins : ShiftPins G e f
  inner : Trail (Edge (DSide G)) (atDE 4 e) (atDE 11 f) (M - 4)
  upstairs : Trail (Edge (DSide G)) (atD 4) (atD 11) (M - 2)
  adjusted : Trail (Edge G) 4 11 M

/-- A hard-orbit normalized center route can be chosen to start and finish
with the distinguished axis and remain in its upper facet in between. -/
theorem center_lifted {G : Vertex → Prop} {M : Nat} (h : CenterObstruction G M)
    (tower : TowerFacts G) (good : CubeModel.Good (DSide G)) :
    ∃ e f : Axis, LiftedCenter G M e f := by
  have long := h.length
  obtain ⟨r, hr⟩ := array_of_trail h.core.p h.center
  let row (i : Nat) : Vertex := r[i]?.getD 0
  have hit (i : Nat) (hi : i ≤ M) : r[i]? = some (row i) := by
    cases h : r[i]? with
    | none =>
      have out := Array.getElem?_eq_none_iff.mp h
      rw [hr.size] at out
      omega
    | some x => simp [row, h]
  have selected (i : Nat) (hi : i ≤ M) : Chosen G 0 (row i) := hr.selected _ _ (hit i hi)
  have member : ∀ i v, r[i]? = some v → G v := fun i v p => (hr.selected i v p).1
  have fore (i : Nat) (hi : i ≤ M) : Trail (Edge G) 4 (row i) i := by
    simpa using trail_of_array_segment member hr.edges hr.first (hit i hi) (Nat.zero_le _)
  have aft (i : Nat) (hi : i ≤ M) : Trail (Edge G) (row i) 11 (M - i) :=
    trail_of_array_segment member hr.edges (hit i hi) hr.last hi
  have lower (i : Nat) (hi : i ≤ M) := h.radial (show M = i + (M - i) by omega) (fore i hi) (aft i hi)
  have step {i j : Nat} {x y : Vertex} (xy : i + 1 = j) (hx : r[i]? = some x)
      (hy : r[j]? = some y) : Edge G x y :=
    ⟨unit_of_adj (hr.edges i x y hx (xy.symm ▸ hy)), member _ _ hx, member _ _ hy⟩
  have lu := lower 1 (by omega)
  have lw := lower 2 (by omega)
  obtain ⟨a, b, ha, hb, ne, _, w⟩ := first_two_external
    (step (by decide) hr.first (hit 1 (by omega)))
    (step (by decide) (hit 1 (by omega)) (hit 2 (by omega)))
    (fun i => (h.core.left i).1) (fun i => (lu.1 i).lower) (fun i => (lw.1 i).lower)
  obtain ⟨e, eH, eN, eEq⟩ := entry_axis tower (.inl rfl) (selected 2 (by omega)) ha hb ne w
  have ru := lower (M - 1) (by omega)
  have rw := lower (M - 2) (by omega)
  obtain ⟨a, b, ha, hb, ne, _, w⟩ := first_two_external
    (reverse_edge (step (show M - 1 + 1 = M by omega) (hit (M - 1) (by omega)) hr.last))
    (reverse_edge (step (show M - 2 + 1 = M - 1 by omega)
      (hit (M - 2) (by omega)) (hit (M - 1) (by omega))))
    (fun i => (h.core.right i).1)
    (fun i k p => by have lb := (ru.2 i).lower k p; omega)
    (fun i k p => by have lb := (rw.2 i).lower k p; omega)
  obtain ⟨f, fH, fN, fEq⟩ := entry_axis tower (.inr rfl) (selected (M - 2) (by omega)) ha hb ne w
  have inner := lift_center_route h.original.square h.original.active h.core tower long h.minimum h.allPorts
    hr eH fH eN fN (eEq ▸ hit 2 (by omega)) (fEq ▸ hit (M - 2) (by omega))
  have pDe := eEq ▸ selected 2 (by omega)
  have qDf := fEq ▸ selected (M - 2) (by omega)
  have off (i j : Fin 4) (ne : i ≠ j) : Bad G (CubeModel.Short G) (leftPort i) (rightPort j) :=
    ⟨(h.allPorts i j ne).1, (h.allPorts i j ne).2.1,
      fun sh => (h.allPorts i j ne).2.2 ⟨EightBridge.twoApart_iff_dist_two.mp (h.allPorts i j ne).1, sh⟩⟩
  have pins := shifted_pins_of_lift h.original.square h.original.active h.core tower good off
    (fun k t => by have low := center_lower h.core h.minimum h.allPorts k t; omega)
    eH fH eN fN pDe qDf inner.reach
  have pDb : DOne (atD 4) := d_of_base (by decide)
  have qDb : DOne (atD 11) := d_of_base (by decide)
  have leftEdge : Edge (DSide G) (atD 4) (atDE 4 e) :=
    side_extend pins.pD.1 pDe.1 pDb (d_keep eN pDb) ⟨e, rfl⟩
  have rightEdge : Edge (DSide G) (atDE 11 f) (atD 11) :=
    side_reverse (side_extend pins.qD.1 qDf.1 qDb (d_keep fN qDb) ⟨f, rfl⟩)
  have upstairs : Trail (Edge (DSide G)) (atD 4) (atD 11) (M - 2) :=
    (show 1 + (M - 4) + 1 = M - 2 by omega) ▸ (((Trail.single leftEdge).append inner).step rightEdge)
  have enter : Edge G 4 (atD 4) := ⟨⟨7, rfl⟩, h.core.p.1, pins.pD.1⟩
  have leave : Edge G (atD 11) 11 := ⟨unit_reverse ⟨7, rfl⟩, pins.qD.1, h.core.q.1⟩
  have adjusted : Trail (Edge G) 4 11 M := (show 1 + (M - 2) + 1 = M by omega) ▸
    (((Trail.single enter).append (trail_from_side upstairs)).step leave)
  exact ⟨e, f, eH, fH, eN, fN, pDe, qDf, pins, inner, upstairs, adjusted⟩

end EightGeometry
