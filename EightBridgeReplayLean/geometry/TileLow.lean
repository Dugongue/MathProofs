import TileShape

namespace EightGeometry

set_option maxRecDepth 30000
set_option maxHeartbeats 1500000
open CoreTileLean (adj distance)
open EightBridge (CenterObstruction ShortPair)

private theorem project_bottom {x : Vertex} (dx : DOne x) :
    ∃ n : Nat, DZero (atD x) ∧ Rank (atD x) = n ∧ HighCount x = n + 1 ∧ FromT (atD x) = FromT x := by
  have tab : ∀ j : Fin 256, let x := (BitVec.ofFin j : Vertex)
      x.getLsbD 7 = true → DZero (atD x) ∧ HighCount x = Rank (atD x) + 1 ∧
        FromT (atD x) = FromT x := by decide
  have r := tab x.toFin dx
  exact ⟨_,r.1,rfl,r.2⟩

/-- Two adjacent selected upper rows cannot both have lower copies forbidden
by the tower: those two lower copies would be adjacent boundary holes. -/
theorem tower_edge_cut {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (tower : TowerFacts G) {x y : Vertex}
    (cx : Chosen G 0 x) (cy : Chosen G 0 y) (dx : DOne x) (dy : DOne y)
    (edge : Unit x y) (loX : FromT x < HighCount x) (loY : FromT y < HighCount y) : False := by
  obtain ⟨n,zx,rnx,hn,fx⟩ := project_bottom dx
  obtain ⟨m,zy,rmy,hm,fy⟩ := project_bottom dy
  have hx : Hole G 0 (atD x) := ⟨fun c => by
    have s := tower.distance _ zx c
    omega, x, cx, ⟨7,rfl⟩⟩
  have hy : Hole G 0 (atD y) := ⟨fun c => by
    have s := tower.distance _ zy c
    omega, y, cy, ⟨7,rfl⟩⟩
  exact hole_independent sq act hx hy (both_shift 7 edge)

theorem top_edge {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (tower : TowerFacts G) {x y : Vertex} (cx : Chosen G 0 x) (cy : Chosen G 0 y)
    (dx : DOne x) (dy : DOne y) (edge : Unit x y)
    (tx : HighWord x = 240) (ty : HighWord y = 240) :
    LowWord x = 14 ∨ LowWord y = 14 := by
  have tab : ∀ v : Fin 256, let x := (BitVec.ofFin v : Vertex)
      HighWord x = 240 → LowWord x ≠ 14 → FromT x < HighCount x := by decide
  by_contra! off
  exact tower_edge_cut sq act tower cx cy dx dy edge (tab x.toFin tx off.1) (tab y.toFin ty off.2)

private theorem no_top_small {G : Vertex → Prop}
    (radius : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    {x : Vertex} (chosen : Chosen G 0 x) (top : HighWord x = 240) (small : FromT x ≤ 1) : False := by
  have tab : ∀ r : Fin 256, let x := (BitVec.ofFin r : Vertex)
      HighWord x = 240 → FromT x ≤ 1 → distance x 113 ≤ 2 := by decide
  exact radius _ (tab x.toFin top small) chosen

private theorem high_neighbor_table {x y : Vertex}
    (dx : DOne x) (dy : DOne y) (edge : Unit x y)
    (highX : 3 ≤ HighCount x) (highY : 3 ≤ HighCount y) (small : FromT x ≤ 1) :
    (HighWord x = 240) ∨ (HighWord y = 240 ∧ FromT y ≤ 1) ∨
      (FromT x < HighCount x ∧ FromT y < HighCount y) := by
  obtain ⟨axis, rfl⟩ := edge
  have tab : ∀ v : Fin 256, ∀ axis : Axis, let x := (BitVec.ofFin v : Vertex)
      let y := flip x axis
      x.getLsbD 7 = true → y.getLsbD 7 = true →
      3 ≤ HighCount x → 3 ≤ HighCount y → FromT x ≤ 1 →
      (HighWord x = 240) ∨ (HighWord y = 240 ∧ FromT y ≤ 1) ∨
        (FromT x < HighCount x ∧ FromT y < HighCount y) := by decide
  exact tab x.toFin axis dx dy highX highY small

private theorem low_neighbor_table {x y : Vertex}
    (dx : DOne x) (dy : DOne y) (edge : Unit x y)
    (highX : HighCount x < 3) (highY : 3 ≤ HighCount y) :
    FromT x = FromT y := by
  obtain ⟨axis, rfl⟩ := edge
  have tab : ∀ v : Fin 256, ∀ axis : Axis, let x := (BitVec.ofFin v : Vertex)
      let y := flip x axis
      x.getLsbD 7 = true → y.getLsbD 7 = true →
      HighCount x < 3 → 3 ≤ HighCount y → FromT x = FromT y := by decide
  exact tab x.toFin axis dx dy highX highY

theorem no_small_high_neighbor {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (tower : TowerFacts G) (radius : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    {x y : Vertex} (cx : Chosen G 0 x) (cy : Chosen G 0 y)
    (dx : DOne x) (dy : DOne y) (edge : Unit x y)
    (highX : 3 ≤ HighCount x) (highY : 3 ≤ HighCount y) : 2 ≤ FromT x := by
  by_contra! low
  have small : FromT x ≤ 1 := by omega
  rcases high_neighbor_table dx dy edge highX highY small with t | ⟨t,s⟩ | ⟨fx,fy⟩
  · exact no_top_small radius cx t small
  · exact no_top_small radius cy t s
  · exact tower_edge_cut sq act tower cx cy dx dy edge fx fy

theorem TileCenterPath.bulk_low {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (radius : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    {i : Nat} {x : Vertex} (lo : 3 ≤ i) (hi : i ≤ M - 3) (atX : r[i]? = some x) : 2 ≤ FromT x := by
  have V := P.view h
  have long := h.length
  have read (j : Nat) (hj : j ≤ M) : ∃ y, r[j]? = some y := by
    cases t : r[j]? with
    | none =>
      have lt := Array.getElem?_eq_none_iff.mp t
      rw [P.route.size] at lt
      omega
    | some y => exact ⟨y,rfl⟩
  have neighbor (j : Nat) (hj : 3 ≤ j) (hj' : j ≤ M - 3) (w : Vertex)
      (atW : r[j]? = some w) :
      ∃ k y, 4 ≤ k ∧ k ≤ M - 4 ∧ r[k]? = some y ∧ Unit w y := by
    by_cases left : j + 1 ≤ M - 4
    · obtain ⟨y,hy⟩ := read (j + 1) (by omega)
      exact ⟨_,_,by omega,left,hy,unit_of_adj (P.route.edges _ _ _ atW hy)⟩
    · obtain ⟨y,hy⟩ := read (j - 1) (by omega)
      have wpos : r[j - 1 + 1]? = some w := (show j = j - 1 + 1 by omega) ▸ atW
      exact ⟨_,_,by omega,by omega,hy,unit_reverse (unit_of_adj (P.route.edges _ _ _ hy wpos))⟩
  have high (j : Nat) (y : Vertex) (l : 4 ≤ j) (b : j ≤ M - 4) (hy : r[j]? = some y) :
      3 ≤ HighCount y :=
    bulk_high h tower good lift l b (P.upstairs _ _ (by omega) (by omega) hy)
      (V.base _ _ hy) (V.side _ _ (by omega) (by omega) hy) (V.front _ _ hy) (V.back _ _ hy)
  have usable (j : Nat) (hj : 3 ≤ j) (hj' : j ≤ M - 3) (w : Vertex)
      (atW : r[j]? = some w) (hw : 3 ≤ HighCount w) : 2 ≤ FromT w := by
    obtain ⟨k,y,l,b,hy,edge⟩ := neighbor j hj hj' w atW
    exact no_small_high_neighbor h.original.square h.original.active tower radius
      (V.base _ _ atW) (V.base _ _ hy) (P.upstairs _ _ (by omega) (by omega) atW)
      (P.upstairs _ _ (by omega) (by omega) hy) edge hw (high _ _ l b hy)
  by_cases hx : 3 ≤ HighCount x
  · exact usable i lo hi x atX hx
  · obtain ⟨k,y,l,b,hy,edge⟩ := neighbor i lo hi x atX
    have eq := low_neighbor_table (P.upstairs _ _ (by omega) (by omega) atX)
      (P.upstairs _ _ (by omega) (by omega) hy) edge (by omega) (high _ _ l b hy)
    rw [eq]
    exact usable _ (by omega) (by omega) _ hy (high _ _ l b hy)

end EightGeometry
