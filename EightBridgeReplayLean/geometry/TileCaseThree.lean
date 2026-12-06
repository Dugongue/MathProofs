import TileShape

namespace EightGeometry

open CoreTileLean (distance adj)
open EightBridge (CenterObstruction)

set_option maxRecDepth 30000
set_option maxHeartbeats 1500000

/-- In the orbit with opposite edge (113,241), the two upper tiles incident to
each entrance contain the matching pole. -/
theorem case_three_tile_poles {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    {M : Nat} {e f : Axis} (lift : LiftedCenter G M e f)
    (radius : ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x) :
    (∀ g : Axis, 4 ≤ g.val → g ≠ 7 → g ≠ e → Chosen G 0 (atDEF 4 e g)) ∧
      (∀ g : Axis, 4 ≤ g.val → g ≠ 7 → g ≠ f → Chosen G 0 (atDEF 11 f g)) := by
  have near (g a : Axis) (gH : 4 ≤ g.val) (gN : g ≠ 7)
      (aH : 4 ≤ a.val) (aN : a ≠ 7) (ne : g ≠ a) :
      distance (atDEF (leftPort 0) a g) 241 ≤ 2 ∧
        distance (atDEF (rightPort 1) a g) 241 ≤ 2 := by
    have tab : ∀ g a : Axis, 4 ≤ g.val → g ≠ 7 → 4 ≤ a.val → a ≠ 7 → g ≠ a →
      distance (atDEF (leftPort 0) a g) 241 ≤ 2 ∧
        distance (atDEF (rightPort 1) a g) 241 ≤ 2 := by decide
    exact tab g a gH gN aH aN ne
  have shift (p : Vertex) (j : Fin 4) (a g : Axis) :
      atDEF p a g = flip (atDEF (flip p (lowAxis j)) a g) (lowAxis j) := by
    change flip (flip (flip p 7) a) g = flip (flip (flip (flip (flip p (lowAxis j)) 7) a) g) (lowAxis j)
    rw [flip_comm p (lowAxis j) 7, flip_comm (flip p 7) (lowAxis j) a,
      flip_comm (flip (flip p 7) a) (lowAxis j) g, flip_cancel]
  constructor
  · intro g gh gn ge
    have boundary : Hole G 0 (atDEF (leftPort 0) e g) :=
      ⟨radius _ (near g e gh gn lift.hiE lift.notDE ge).1,
        _, lift.pins.left 0, ⟨g,rfl⟩⟩
    have pos : G (atDEF 4 e g) := by
      rw [shift 4 0 e g]
      exact hole_is_isolated sq act boundary (lowAxis 0)
    exact chosen_extend lift.entry ⟨g,rfl⟩ pos
  · intro g gh gn gf
    have boundary : Hole G 0 (atDEF (rightPort 1) f g) :=
      ⟨radius _ (near g f gh gn lift.hiF lift.notDF gf).2,
        _, lift.pins.right 1, ⟨g,rfl⟩⟩
    have pos : G (atDEF 11 f g) := by
      rw [shift 11 1 f g]
      exact hole_is_isolated sq act boundary (lowAxis 1)
    exact chosen_extend lift.exit ⟨g,rfl⟩ pos

abbrev PoleTime (dist time : Nat) : Prop :=
  (dist = 0 → time ≤ 3) ∧ (dist = 1 → time ≤ 4) ∧ (dist = 2 → time ≤ 7)

theorem relative_distance {x y : Vertex} (same : HighWord x = HighWord y) :
    (distance (LowWord x) (LowWord y) = 0 → x = y) ∧
    (distance (LowWord x) (LowWord y) = 1 → Unit y x) ∧
    (distance (LowWord x) (LowWord y) = 2 → CubeModel.dist y x = 2) := by
  have splice : ∀ b : Fin 256, let y := (BitVec.ofFin b : Vertex)
      y = HighWord y ^^^ LowWord y := by decide
  have tab : ∀ v w : Fin 16,
      let x := (BitVec.ofNat 8 v.val : Vertex)
      let y := (BitVec.ofNat 8 w.val : Vertex)
      (distance x y = 0 → x = y) ∧
      (distance x y = 1 → ∃ i : Axis, x = flip y i) ∧
      (distance x y = 2 → ∃ i j : Axis, i ≠ j ∧ x = flip (flip y i) j) := by decide
  have small : ∀ v : Fin 256, (LowWord (BitVec.ofFin v)).toNat < 16 := by decide
  have eqX : x = HighWord x ^^^ LowWord x := splice x.toFin
  have eqY : y = HighWord x ^^^ LowWord y := by rw [same]; exact splice y.toFin
  have test := tab ⟨(LowWord x).toNat,small x.toFin⟩ ⟨(LowWord y).toNat,small y.toFin⟩
  simp only [Fin.val_mk, BitVec.ofNat_toNat] at test
  change (distance (LowWord x) (LowWord y) = 0 → LowWord x = LowWord y) ∧
    (distance (LowWord x) (LowWord y) = 1 → ∃ i : Axis, LowWord x = flip (LowWord y) i) ∧
    (distance (LowWord x) (LowWord y) = 2 →
      ∃ i j : Axis, i ≠ j ∧ LowWord x = flip (flip (LowWord y) i) j) at test
  have xorFlip (base w : Vertex) (i : Axis) : base ^^^ flip w i = flip (base ^^^ w) i := by
    change base ^^^ (w ^^^ BitVec.ofNat 8 (2^i.val)) =
      (base ^^^ w) ^^^ BitVec.ofNat 8 (2^i.val)
    rw [BitVec.xor_assoc]
  refine ⟨?_,?_,?_⟩
  · intro d
    exact eqX.trans ((congrArg (fun w => HighWord x ^^^ w) (test.1 d)).trans eqY.symm)
  · intro d
    obtain ⟨i, e⟩ := test.2.1 d
    exact ⟨i, eqX.trans ((congrArg (fun w => HighWord x ^^^ w) e).trans
      ((xorFlip _ _ i).trans (congrArg (fun w => flip w i) eqY.symm)))⟩
  · intro d
    obtain ⟨i,j,n,e⟩ := test.2.2 d
    refine EightBridge.twoApart_iff_dist_two.mp ⟨i,j,n,?_⟩
    have eq := eqX.trans (congrArg (fun w => HighWord x ^^^ w) e)
    rw [xorFlip, xorFlip, ← eqY] at eq
    exact eq


theorem pole_time {G : Vertex → Prop} (good : CubeModel.Good (DSide G))
    {p py x : Vertex}
    (known : Trail (Edge G) p py 3) (same : HighWord x = HighWord py)
    (reach : Reach (DSide G) py x) (pg : G py) (xg : G x) {t : Nat}
    (lower : ∀ n, Trail (Edge G) p x n → t ≤ n) :
    PoleTime (distance (LowWord x) (LowWord py)) t := by
  have eq := relative_distance same
  refine ⟨fun z => ?_, fun o => ?_, fun tw => ?_⟩
  · have e := eq.1 z
    exact lower _ (e.symm ▸ known)
  · have e := eq.2.1 o
    exact lower _ (known.step ⟨e,pg,xg⟩)
  · obtain ⟨n, le, trail⟩ := short_in_D good (eq.2.2 tw) reach
    have lb := lower _ (known.append trail)
    omega

private theorem tile_word {x : Vertex} (up : DOne x) (rank : HighCount x = 3)
    {a : Axis} (ah : 4 ≤ a.val) (an : a ≠ 7) (used : x &&& BitVec.ofNat 8 (2 ^ a.val) ≠ 0) :
    ∃ b : Axis, 4 ≤ b.val ∧ b ≠ 7 ∧ b ≠ a ∧
      HighWord x = HighWord (atDEF 4 a b) ∧
      HighWord x = HighWord (atDEF 11 a b) ∧
      LowWord (atDEF 4 a b) = 4 ∧ LowWord (atDEF 11 a b) = 11 := by
  have tab : ∀ v : Fin 256, ∀ a : Axis, let x := (BitVec.ofFin v : Vertex)
      x.getLsbD 7 = true → HighCount x = 3 →
      4 ≤ a.val → a ≠ 7 → x &&& BitVec.ofNat 8 (2 ^ a.val) ≠ 0 →
      ∃ b : Axis, 4 ≤ b.val ∧ b ≠ 7 ∧ b ≠ a ∧
        HighWord x = HighWord (atDEF 4 a b) ∧
        HighWord x = HighWord (atDEF 11 a b) ∧
        LowWord (atDEF 4 a b) = 4 ∧ LowWord (atDEF 11 a b) = 11 := by decide
  exact tab x.toFin a up rank ah an used

theorem center_to_tile {G : Vertex → Prop} {p : Vertex} (pG : G p)
    (base : p.toNat < 16) {a b : Axis} (an : a ≠ 7) (bn : b ≠ 7)
    (pD : Chosen G 0 (atD p)) (pDa : Chosen G 0 (atDE p a))
    (pDab : Chosen G 0 (atDEF p a b)) :
    Reach (DSide G) (atD p) (atDEF p a b) ∧
      Trail (Edge G) p (atDEF p a b) 3 := by
  have pd := d_of_base base
  have pda := d_keep an pd
  have pdab := d_keep bn pda
  have e1 := side_extend pD.1 pDa.1 pd pda ⟨a,rfl⟩
  have e2 := side_extend pDa.1 pDab.1 pda pdab ⟨b,rfl⟩
  have enter : Edge G p (atD p) := ⟨⟨7,rfl⟩,pG,pD.1⟩
  have trail := (Trail.single e1).step e2
  exact ⟨trail.reach, (Trail.single enter).append (trail_from_side trail)⟩

theorem case_three_row_time {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (radius : ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {i : Nat} {x : Vertex} (lo : 1 ≤ i) (hi : i < M)
    (atX : r[i]? = some x) (rank : HighCount x = 3) :
    (x &&& BitVec.ofNat 8 (2 ^ e.val) ≠ 0 → PoleTime (distance (LowWord x) 4) i) ∧
      (x &&& BitVec.ofNat 8 (2 ^ f.val) ≠ 0 → PoleTime (distance (LowWord x) 11) (M - i)) := by
  have V := P.view h
  have openX := P.upstairs i x lo hi atX
  have xp := V.base i x atX
  have sx := V.side i x lo hi atX
  have ⟨lPole,rPole⟩ := case_three_tile_poles h.original.square h.original.active lift radius
  constructor
  · intro active
    obtain ⟨g, gh, gn, ge, hx, _, lowp, _⟩ := tile_word openX rank lift.hiE lift.notDE active
    have cp := lPole g gh gn ge
    obtain ⟨sr, trail⟩ := center_to_tile h.core.p.1 (by decide) lift.notDE gn lift.pins.pD lift.entry cp
    have t := pole_time good trail hx ((reach_reverse sr).trans sx) cp.1 xp.1
      (t := i) (fun n q => by
        have bound := center_lower h.core h.minimum h.allPorts _ (q.append (V.back _ _ atX))
        omega)
    simpa only [lowp] using t
  · intro active
    obtain ⟨g, gh, gn, gf, _, hx, _, lowq⟩ := tile_word openX rank lift.hiF lift.notDF active
    have cp := rPole g gh gn gf
    obtain ⟨sr, trail⟩ := center_to_tile h.core.q.1 (by decide) lift.notDF gn lift.pins.qD lift.exit cp
    have t := pole_time good trail hx ((reach_reverse (lift.upstairs.reach.trans sr)).trans sx) cp.1 xp.1
      (t := M - i) (fun n q => by
        have bound := center_lower h.core h.minimum h.allPorts _ ((V.front _ _ atX).append (q.reverse reverse_edge))
        omega)
    simpa only [lowq] using t

end EightGeometry
