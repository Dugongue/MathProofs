import TileArray

namespace EightGeometry

set_option maxRecDepth 20000
open CoreTileLean (adj distance)
open EightBridge (CenterObstruction ShortPair)

abbrev HighWord (x : Vertex) : Vertex := x &&& 240
abbrev LowWord (x : Vertex) : Vertex := x &&& 15
abbrev HighCount (x : Vertex) : Nat := distance 0 (HighWord x)

structure RouteView (G : Vertex → Prop) (M : Nat) (r : Array Vertex) : Prop where
  front : ∀ (i : Nat) (x : Vertex), r[i]? = some x → Trail (Edge G) 4 x i
  back : ∀ (i : Nat) (x : Vertex), r[i]? = some x → Trail (Edge G) x 11 (M - i)
  base : ∀ (i : Nat) (x : Vertex), r[i]? = some x → Chosen G 0 x
  sep : ∀ (i j : Nat) (x y : Vertex) (n : Nat), i ≤ j → r[i]? = some x → r[j]? = some y →
    Trail (Edge G) x y n → j - i ≤ n
  side : ∀ (i : Nat) (x : Vertex), 1 ≤ i → i < M → r[i]? = some x → Reach (DSide G) (atD 4) x

theorem TileCenterPath.view {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (P : TileCenterPath G M e f r) : RouteView G M r := by
  have m := fun i x v => (P.route.selected i x v).1
  have inRange {i : Nat} {x : Vertex} (h : r[i]? = some x) : i ≤ M := by
    have hh := (Array.getElem?_eq_some_iff.mp h).1
    rw [P.route.size] at hh
    omega
  have fore (i : Nat) (x : Vertex) (p : r[i]? = some x) : Trail (Edge G) 4 x i := by
    simpa using trail_of_array_segment m P.route.edges P.route.first p (Nat.zero_le i)
  have aft (i : Nat) (x : Vertex) (p : r[i]? = some x) : Trail (Edge G) x 11 (M - i) :=
    trail_of_array_segment m P.route.edges p P.route.last (inRange p)
  refine ⟨fore, aft, P.route.selected, ?_, ?_⟩
  · intro i j x y n le hx hy t
    have lower := center_lower h.core h.minimum h.allPorts _
      (((fore i x hx).append t).append (aft j y hy))
    have := inRange hy
    omega
  · have walk (i : Nat) (x : Vertex) (hi : i + 1 < M) (hx : r[i + 1]? = some x) :
        Reach (DSide G) (atD 4) x := by
      induction i generalizing x with
      | zero =>
        rw [P.leftD, Option.some.injEq] at hx
        subst x
        exact .refl
      | succ i ih =>
        obtain ⟨v, hv⟩ : ∃ v, r[i + 1]? = some v := by
          cases p : r[i + 1]? with
          | none =>
            have lt := Array.getElem?_eq_none_iff.mp p
            rw [P.route.size] at lt
            omega
          | some v => exact ⟨v, rfl⟩
        have eu := unit_of_adj (P.route.edges _ _ _ hv hx)
        exact (ih v (by omega) hv).tail
          (side_extend (m _ _ hv) (m _ _ hx) (P.upstairs _ _ (by omega) (by omega) hv)
            (P.upstairs _ _ (by omega) hi hx) eu)
    intro i x ilo ihi hx
    have eq : i = i - 1 + 1 := by omega
    exact walk (i - 1) x (by omega) (eq ▸ hx)

private theorem low_class {x : Vertex} (up : DOne x) (hl : HighCount x ≤ 2) :
    ((LowWord x = 4 ∨ LowWord x = 11) ∧
        (x = atD (LowWord x) ∨ adj (atD (LowWord x)) x = true)) ∨
      ((LowWord x).toNat < 16 ∧ distance (LowWord x) 4 = 2 ∧
        (x = atD (LowWord x) ∨ adj (atD (LowWord x)) x = true)) ∨
      (∃ j, x = atD (leftPort j) ∨ x = atD (rightPort j)) ∨
      (∃ j a b, a ≠ b ∧ x = flip (flip (leftPort j) a) b) ∨
      (∃ j a b, a ≠ b ∧ x = flip (flip (rightPort j) a) b) := by
  have tab : ∀ r : Fin 256, let x := (BitVec.ofFin r : Vertex)
      x.getLsbD 7 = true → HighCount x ≤ 2 →
      ((LowWord x = 4 ∨ LowWord x = 11) ∧
        (x = atD (LowWord x) ∨ adj (atD (LowWord x)) x = true)) ∨
      ((LowWord x).toNat < 16 ∧ distance (LowWord x) 4 = 2 ∧
        (x = atD (LowWord x) ∨ adj (atD (LowWord x)) x = true)) ∨
      (∃ j : Fin 4, x = atD (leftPort j) ∨ x = atD (rightPort j)) ∨
      (∃ (j : Fin 4) (a b : Axis), a ≠ b ∧ x = flip (flip (leftPort j) a) b) ∨
      (∃ (j : Fin 4) (a b : Axis), a ≠ b ∧ x = flip (flip (rightPort j) a) b) := by decide
  exact tab x.toFin up hl

theorem below_count {G : Vertex → Prop} {M : Nat} {x : Vertex}
    (h : CenterObstruction G M) (core : CoreLabel G)
    (good : CubeModel.Good (DSide G))
    {e f : Axis} (lift : LiftedCenter G M e f)
    (hb : Balanced (LowWord x))
    (p : Reach (DSide G) (atD 4) x) (xG : G x)
    (up : DOne x)
    (link : x = atD (LowWord x) ∨ adj (atD (LowWord x)) x = true) : False := by
  have bG := hole_is_isolated h.original.square h.original.active (balanced_hole core hb) 7
  have bD := d_of_base hb.1
  have pb : Reach (DSide G) (atD 4) (atD (LowWord x)) := by
    rcases link with eq | a
    · exact eq ▸ p
    · exact p.tail (side_reverse (side_extend bG xG bD up (unit_of_adj a)))
  obtain ⟨dp,dq⟩ := balanced_distances hb
  obtain ⟨m, ml, l⟩ := short_in_D good dp pb
  obtain ⟨n, nl, r⟩ := short_in_D good dq ((reach_reverse pb).trans lift.upstairs.reach)
  have enter : Edge G 4 (atD 4) := ⟨⟨7, rfl⟩, core.p.1, lift.pins.pD.1⟩
  have exit : Edge G (atD 11) 11 := ⟨unit_reverse ⟨7, rfl⟩, lift.pins.qD.1, core.q.1⟩
  have low := center_lower core h.minimum h.allPorts _ ((((Trail.single enter).append l).append r).step exit)
  have long := h.length
  omega

/-- A normalized center row at distance at least four from both poles occupies
one of the four high tiles. -/
theorem bulk_high {G : Vertex → Prop} {M : Nat} {x : Vertex} {i : Nat}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G)) {e f : Axis}
    (lift : LiftedCenter G M e f) (lo : 4 ≤ i) (hi : i ≤ M - 4)
    (up : DOne x) (xC : Chosen G 0 x) (side : Reach (DSide G) (atD 4) x)
    (front : Trail (Edge G) 4 x i) (back : Trail (Edge G) x 11 (M - i)) :
    3 ≤ HighCount x := by
  by_contra! nc
  have xG := xC.1
  have min := center_lower h.core h.minimum h.allPorts
  have rad := h.radial (show M = i + (M - i) by omega) front back
  rcases low_class up (by omega : HighCount x ≤ 2) with
    ⟨pole, link⟩ | ⟨bl, bd, link⟩ | ⟨j, pos⟩ | ap | ap
  · rcases pole with p | q
    · rw [p] at link
      have enter : Edge G 4 (atD 4) := ⟨⟨7,rfl⟩,h.core.p.1,lift.pins.pD.1⟩
      rcases link with eq | ea
      · have bound := min _ ((Trail.single enter).append (eq ▸ back))
        omega
      · have ex : Edge G (atD 4) x := ⟨unit_of_adj ea,lift.pins.pD.1,xG⟩
        have bound := min _ (((Trail.single enter).step ex).append back)
        omega
    · rw [q] at link
      have exit : Edge G (atD 11) 11 := ⟨unit_reverse ⟨7,rfl⟩,lift.pins.qD.1,h.core.q.1⟩
      rcases link with eq | ea
      · have bound := min _ ((eq ▸ front).step exit)
        omega
      · have ex : Edge G (atD 11) x := ⟨unit_of_adj ea,lift.pins.qD.1,xG⟩
        have bound := min _ ((front.step (reverse_edge ex)).step exit)
        omega
  · exact below_count h h.core good lift ⟨bl,bd⟩ side xG up link
  · have off (i j : Fin 4) (ne : i ≠ j) : Bad G (CubeModel.Short G) (leftPort i) (rightPort j) :=
      ⟨(h.allPorts i j ne).1, (h.allPorts i j ne).2.1, fun s =>
        (h.allPorts i j ne).2.2 ⟨EightBridge.twoApart_iff_dist_two.mp (h.allPorts i j ne).1, s⟩⟩
    have long := h.length
    obtain ⟨l,r⟩ := empty_shifted_ports h.original.square h.original.active h.core tower good off
      (fun n t => by have hn := min n t; omega)
      lift.hiE lift.hiF lift.notDE lift.notDF lift.entry lift.exit lift.inner.reach
    rcases pos with p | p
    · exact l j (p ▸ xC)
    · exact r j (p ▸ xC)
  · obtain ⟨j,a,b,n,eq⟩ := ap
    have t := radial_two_apart h.minimum (rad.1 j) (by omega) ⟨a,b,n,eq⟩
    omega
  · obtain ⟨j,a,b,n,eq⟩ := ap
    have t := radial_two_apart h.minimum (rad.2 j) (by omega) ⟨a,b,n,eq⟩
    omega

end EightGeometry
