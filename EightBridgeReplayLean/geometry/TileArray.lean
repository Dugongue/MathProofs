import CenterLift

namespace EightGeometry

open CoreTileLean (adj)
open EightBridge (CenterObstruction ShortPair)

theorem ArrayRoute.appendVertex {G : Vertex → Prop} {root x y z : Vertex}
    {n : Nat} {r : Array Vertex} (p : ArrayRoute G root x y n r) (yz : Edge G y z) :
    ArrayRoute G root x z (n + 1) (r.push z) := by
  have cz := chosen_extend (p.selected _ _ p.last) yz.1 yz.2.2
  have pos : 0 ≠ r.size := by have h := p.size; omega
  refine ⟨by rw [Array.size_push, p.size], by rw [Array.getElem?_push, if_neg pos, p.first],
    ?_, ?_, ?_⟩
  · rw [Array.getElem?_push, if_pos p.size.symm]
  · intro i u hu
    rw [Array.getElem?_push] at hu
    by_cases eq : i = r.size
    · rw [if_pos eq] at hu
      exact (Option.some.inj hu) ▸ cz
    · exact p.selected _ _ (by simpa [eq] using hu)
  · intro i a b ha hb
    have lt := (Array.getElem?_eq_some_iff.mp hb).1
    rw [Array.size_push] at lt
    have ne : i ≠ r.size := by omega
    rw [Array.getElem?_push, if_neg ne] at ha
    rw [Array.getElem?_push] at hb
    by_cases endAt : i + 1 = r.size
    · rw [if_pos endAt] at hb
      have iEq : i = n := by have hs := p.size; omega
      have aEq : a = y := Option.some.inj (ha.symm.trans (iEq.symm ▸ p.last))
      rw [aEq, ← Option.some.inj hb]
      exact adj_of_unit yz.1
    · rw [if_neg endAt] at hb
      exact p.edges _ _ _ ha hb

theorem ArrayRoute.prependVertex {G : Vertex → Prop} {root x y z : Vertex}
    {n : Nat} {r : Array Vertex} (p : ArrayRoute G root x y n r) (zx : Edge G z x) :
    ArrayRoute G root z y (n + 1) (#[z] ++ r) := by
  have cz := chosen_extend (p.selected _ _ p.first) (unit_reverse zx.1) zx.2.1
  have idx (i : Nat) : (#[z] ++ r)[i+1]? = r[i]? := by
    rw [Array.getElem?_append_right (by simp)]; simp
  have first : (#[z] ++ r)[0]? = some z := by
    rw [Array.getElem?_append_left (by simp)]
    rfl
  refine ⟨by simp [p.size]; omega, first, by rw [idx]; exact p.last, ?_, ?_⟩
  · intro i a ha
    cases i with
    | zero =>
      have eq : z = a := Option.some.inj (first.symm.trans ha)
      exact eq ▸ cz
    | succ i =>
      rw [idx] at ha
      exact p.selected _ _ ha
  · intro i a b ha hb
    cases i with
    | zero =>
      have eqA : z = a := Option.some.inj (first.symm.trans ha)
      have eqB : x = b := Option.some.inj (p.first.symm.trans ((idx 0).symm.trans hb))
      rw [← eqA, ← eqB]
      exact adj_of_unit zx.1
    | succ i =>
      rw [idx] at ha hb
      exact p.edges _ _ _ ha hb

private theorem phase_to_base_selection {G : Vertex → Prop} {u v : Vertex}
    (start : Chosen G 0 u) (t : Chosen (DSide G) u v) :
    Chosen G 0 v :=
  ⟨t.1.1, start.2.trans (Relation.ReflTransGen.mono (fun _ _ h =>
    ⟨h.1, h.2.1.1, h.2.2.1⟩) _ _ t.2)⟩

structure TileCenterPath (G : Vertex → Prop) (M : Nat) (e f : Axis) (r : Array Vertex) : Prop where
  route : ArrayRoute G 0 4 11 M r
  leftD : r[1]? = some (atD 4)
  rightD : r[M - 1]? = some (atD 11)
  leftEntry : r[2]? = some (atDE 4 e)
  rightEntry : r[M - 2]? = some (atDE 11 f)
  upstairs : ∀ i x, 1 ≤ i → i < M → r[i]? = some x → DOne x

theorem tile_center_array {G : Vertex → Prop} {M : Nat} {e f : Axis}
    (h : CenterObstruction G M) (lift : LiftedCenter G M e f) :
    ∃ r, TileCenterPath G M e f r := by
  have long := h.length
  have dL : DOne (atD 4) := d_of_base (by decide)
  have dR : DOne (atD 11) := d_of_base (by decide)
  have sL : Edge (DSide G) (atD 4) (atDE 4 e) :=
    side_extend lift.pins.pD.1 lift.entry.1 dL (d_keep lift.notDE dL) ⟨e,rfl⟩
  have sR : Edge (DSide G) (atDE 11 f) (atD 11) :=
    side_reverse (side_extend lift.pins.qD.1 lift.exit.1 dR (d_keep lift.notDF dR) ⟨f,rfl⟩)
  obtain ⟨middle, inner⟩ := array_of_trail (root := atDE 4 e)
    ⟨⟨lift.entry.1, d_keep lift.notDE dL⟩,.refl⟩ lift.inner
  let upper := (#[atD 4] ++ middle).push (atD 11)
  have upperLen : M - 4 + 1 + 1 = M - 2 := by omega
  have hr : ArrayRoute (DSide G) (atDE 4 e) (atD 4) (atD 11) (M - 2) upper :=
    upperLen ▸ (inner.prependVertex sL).appendVertex sR
  have phase : ArrayRoute G 0 (atD 4) (atD 11) (M - 2) upper :=
    ⟨hr.size, hr.first, hr.last,
      fun i v p => phase_to_base_selection lift.entry (hr.selected _ _ p), hr.edges⟩
  have enter : Edge G 4 (atD 4) := ⟨⟨7, rfl⟩, h.core.p.1, lift.pins.pD.1⟩
  have leave : Edge G (atD 11) 11 := ⟨unit_reverse ⟨7, rfl⟩, lift.pins.qD.1, h.core.q.1⟩
  let r := (#[4] ++ upper).push 11
  have nEq : M - 2 + 1 + 1 = M := by omega
  have result : ArrayRoute G 0 4 11 M r := nEq ▸ (phase.prependVertex enter).appendVertex leave
  have index (i : Nat) (hi : i < M - 1) : r[i+1]? = upper[i]? := by
    change ((#[4] ++ upper).push 11)[i+1]? = _
    rw [Array.getElem?_push, if_neg (by rw [Array.size_append, hr.size]; simp; omega)]
    rw [Array.getElem?_append_right (by simp)]; simp
  have ix (i : Nat) (hi : i ≤ M - 4) : upper[i+1]? = middle[i]? := by
    change ((#[atD 4] ++ middle).push (atD 11))[i+1]? = _
    rw [Array.getElem?_push, if_neg (by rw [Array.size_append, inner.size]; simp; omega)]
    rw [Array.getElem?_append_right (by simp)]; simp
  refine ⟨r, result, ?_, ?_, ?_, ?_, ?_⟩
  · rw [show (1 : Nat) = 0 + 1 by rfl, index _ (by omega)]
    exact hr.first
  · rw [show M - 1 = (M - 2) + 1 by omega, index _ (by omega)]
    exact hr.last
  · rw [show (2 : Nat) = 1 + 1 by rfl, index _ (by omega), show (1 : Nat) = 0 + 1 by rfl,
      ix _ (by omega)]
    exact inner.first
  · rw [show M - 2 = (M - 3) + 1 by omega, index _ (by omega),
      show M - 3 = (M - 4) + 1 by omega, ix _ (by omega)]
    exact inner.last
  · intro i x hi hj eq
    rw [show i = (i - 1) + 1 by omega, index _ (by omega)] at eq
    exact (hr.selected _ _ eq).1.2

end EightGeometry
