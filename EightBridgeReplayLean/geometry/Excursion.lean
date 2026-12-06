import EmptyShift
import GeodesicInput

namespace EightGeometry

open EightBridge (ShortPair)
set_option maxRecDepth 20000

theorem reverse_edge {G : Vertex → Prop} {x y : Vertex} (h : Edge G x y) : Edge G y x :=
  ⟨unit_reverse h.1, h.2.2, h.2.1⟩

theorem radial_two_apart {G : Vertex → Prop} {x y : Vertex} {M n : Nat}
    (minimum : GloballyMinimal G (ShortPair G) (M + 2))
    (exactDist : ExactDistance G x y n) (small : n < M + 2)
    (apart : TwoApart x y) : n ≤ 4 := by
  by_contra! big
  have dist := EightBridge.twoApart_iff_dist_two.mp apart
  have bad : Bad G (ShortPair G) x y := ⟨apart, exactDist.trace.reach, fun h => by
    obtain ⟨k, hk, trace⟩ := tooShort_of_short dist h.2
    have lower := exactDist.lower k trace
    omega⟩
  exact (Nat.not_le_of_lt small) (minimum x y n bad exactDist.trace)

private theorem balanced_rank_one_ports {i : Axis} (hi : 4 ≤ i.val) :
    TwoApart (leftPort 3) (flip 14 i) ∧ TwoApart (rightPort 2) (flip 14 i) := by
  refine ⟨⟨1, i, by
    intro e
    have hx := congrArg Fin.val e
    change 1 = i.val at hx
    omega, ?_⟩, ⟨0, i, by
    intro e
    have hx := congrArg Fin.val e
    change 0 = i.val at hx
    omega, ?_⟩⟩
  · have row : flip (leftPort 3) 1 = 14 := by decide
    rw [row]
  · have row : flip (rightPort 2) 0 = 14 := by decide
    rw [row]

theorem rank_one_balanced_forbidden {G : Vertex → Prop} {M : Nat} (long : 12 ≤ M)
    (core : CoreLabel G) (min : GloballyMinimal G (ShortPair G) (M + 2))
    (bad : ∀ i j, i ≠ j → Bad G (ShortPair G) (leftPort i) (rightPort j))
    {i : Axis} (hi : 4 ≤ i.val) {r s : Nat} (rs : M = r + s)
    (leftPath : Trail (Edge G) 4 (flip 14 i) r) (rightPath : Trail (Edge G) (flip 14 i) 11 s) :
    False := by
  obtain ⟨radL, radR⟩ := radial_distances core leftPath rightPath bad (rs ▸ min)
  obtain ⟨dl, dr⟩ := balanced_rank_one_ports hi
  have l := radial_two_apart min (radL 3) (by omega) dl
  have r := radial_two_apart min (radR 2) (by omega) dr
  omega

private theorem neighbor_core_port {G : Vertex → Prop} (core : CoreLabel G) (k : Fin 4) :
    Chosen G 0 (flip 14 (lowAxis k)) ∧
    ((∃ j : Fin 4, flip 14 (lowAxis k) = leftPort j) ∨
      (∃ j : Fin 4, flip 14 (lowAxis k) = rightPort j)) := by
  have tab : ∀ k : Fin 4, ((∃ j : Fin 4, flip 14 (lowAxis k) = leftPort j) ∨
      (∃ j : Fin 4, flip 14 (lowAxis k) = rightPort j)) := by decide
  refine ⟨?_, tab k⟩
  rcases tab k with ⟨j, eq⟩ | ⟨j, eq⟩
  · rw [eq]; exact core.left j
  · rw [eq]; exact core.right j

private theorem orbit_bits {i a b : Axis} (hi : i ≠ 7) (ha : a ≠ 7) (hb : b ≠ 7) :
    DOne (atD (flip (flip 14 i) a)) ∧ DOne (atD (flip (flip 14 i) b)) ∧
      DOne (atD (flip (flip (flip 14 i) a) b)) := by
  have perm (x : Vertex) (h k : Axis) :
      flip (flip (flip x h) k) 7 = flip (flip (flip x 7) h) k := by
    rw [flip_comm (flip x h), flip_comm x h]
  have d := d_keep hi (d_of_base (x := 14) (by decide))
  have p (x : Axis) (hx : x ≠ 7) : DOne (atD (flip (flip 14 i) x)) := by
    change DOne (flip (flip (flip 14 i) x) 7)
    rw [perm]
    exact d_keep hx d
  refine ⟨p a ha, p b hb, ?_⟩
  change DOne (flip (flip (flip (flip 14 i) a) b) 7)
  rw [flip_comm _ b 7]
  exact d_keep hb (p a ha)

/-- Replace a center-path excursion through the bottom high-rank star by four
edges in the upper facet, preserving its endpoints and length. -/
theorem lift_excursion {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    {M t s : Nat} (long : 12 ≤ M) (times : M = t + 4 + s) (ht : 2 ≤ t) (hs : 2 ≤ s)
    (core : CoreLabel G) (min : GloballyMinimal G (ShortPair G) (M + 2))
    (bad : ∀ i j, i ≠ j → Bad G (ShortPair G) (leftPort i) (rightPort j))
    {i a b : Axis} (hi : 4 ≤ i.val) (inD : i ≠ 7) (an : a ≠ 7) (bn : b ≠ 7)
    (x y z : Vertex)
    (hx : x = flip (flip 14 i) a) (hy : y = flip (flip 14 i) b)
    (hz : z = flip x b)
    (cx : Chosen G 0 x) (cy : Chosen G 0 y) (cz : Chosen G 0 z)
    (dx : Chosen G 0 (atD x)) (dy : Chosen G 0 (atD y))
    (fore : Trail (Edge G) 4 (atD x) t) (aft : Trail (Edge G) (atD y) 11 s) :
    Trail (Edge (DSide G)) (atD x) (atD y) 4 := by
  classical
  let u := flip 14 i
  have xz : Unit x z := ⟨b, hz⟩
  have zy : Unit z y := by
    apply unit_reverse
    use a
    rw [hz, hx, hy]
    exact flip_comm _ _ _
  have leftExit : Edge G (atD x) x := ⟨unit_reverse ⟨7, rfl⟩, dx.1, cx.1⟩
  have rightExit : Edge G y (atD y) := ⟨⟨7, rfl⟩, cy.1, dy.1⟩
  have lToZ : Edge G x z := ⟨xz, cx.1, cz.1⟩
  have zToR : Edge G z y := ⟨zy, cz.1, cy.1⟩
  have centerMin (n : Nat) (p : Trail (Edge G) 4 11 n) : M ≤ n := by
    have t := min _ _ _ (bad 0 1 (by decide))
      (((Trail.single (core.left_edge 0)).append p).step (core.right_edge 1))
    omega
  have zHole : Hole G 0 (atD z) := by
    refine ⟨?_, atD x, dx, both_shift 7 xz⟩
    intro czD
    have throughZ := (fore.step ⟨both_shift 7 xz, dx.1, czD.1⟩).step
      (show Edge G (atD z) (atD y) from ⟨both_shift 7 zy, czD.1, dy.1⟩)
    have lower := centerMin _ (throughZ.append aft)
    omega
  by_cases removed : ∃ k : Fin 4, ¬ Chosen G 0 (flip x (lowAxis k)) ∧
      ¬ Chosen G 0 (flip y (lowAxis k))
  · obtain ⟨k, xl, yl⟩ := removed
    let h := lowAxis k
    have hn : h ≠ 7 := by
      intro eq
      have val := congrArg Fin.val eq
      change k.val = 7 at val
      have bound := k.isLt
      omega
    have xHole : Hole G 0 (flip x h) := ⟨xl, x, cx, ⟨h, rfl⟩⟩
    have yHole : Hole G 0 (flip y h) := ⟨yl, y, cy, ⟨h, rfl⟩⟩
    have gx : G (flip (atD x) h) := by
      change G (flip (flip x 7) h)
      rw [flip_comm]
      exact hole_is_isolated sq act xHole 7
    have gy : G (flip (atD y) h) := by
      change G (flip (flip y 7) h)
      rw [flip_comm]
      exact hole_is_isolated sq act yHole 7
    have gz := hole_is_isolated sq act zHole h
    have ⟨xd, yd, zd⟩ : DOne (atD x) ∧ DOne (atD y) ∧ DOne (atD z) := by
      rw [hz, hx, hy]
      exact orbit_bits inD an bn
    exact ((((Trail.single (side_extend dx.1 gx xd (d_keep hn xd) ⟨h, rfl⟩)).step
      (side_extend gx gz (d_keep hn xd) (d_keep hn zd) (both_shift h (both_shift 7 xz)))).step
      (side_extend gz gy (d_keep hn zd) (d_keep hn yd) (both_shift h (both_shift 7 zy)))).step
      (side_extend gy dy.1 (d_keep hn yd) yd (unit_reverse ⟨h, rfl⟩)))
  · exfalso
    have lf := fore.step leftExit
    have ra := (Trail.single rightExit).append aft
    have xTail := (((Trail.single lToZ).step zToR).step rightExit).append aft
    have yFore := ((lf.step lToZ).step zToR)
    have ⟨lx, rx⟩ := radial_distances core lf xTail bad
      ((show M + 2 = (t + 1) + (1 + 1 + 1 + s) + 2 by omega) ▸ min)
    have ⟨ly, ry⟩ := radial_distances core yFore ra bad
      ((show M + 2 = (t + 1 + 1 + 1) + (1 + s) + 2 by omega) ▸ min)
    have ux : Unit u x := ⟨a, hx⟩
    have uy : Unit u y := ⟨b, hy⟩
    have highHole (k : Fin 4) : Hole G 0 (flip u (lowAxis k)) := by
      let h := lowAxis k
      let l := flip 14 h
      have ⟨lc, member⟩ := neighbor_core_port core k
      have unitL : Unit l (flip u h) := both_shift h ⟨i, rfl⟩
      refine ⟨?_, l, lc, unitL⟩
      intro good
      have first : Edge G l (flip u h) := ⟨unitL, lc.1, good.1⟩
      by_cases gx : Chosen G 0 (flip x h)
      · have trace : Trail (Edge G) l x 3 := ((Trail.single first).step
          ⟨both_shift h ux, good.1, gx.1⟩).step ⟨unit_reverse ⟨h, rfl⟩, gx.1, cx.1⟩
        change Trail (Edge G) (flip 14 (lowAxis k)) x 3 at trace
        rcases member with ⟨j, p⟩ | ⟨j, p⟩
        · rw [p] at trace
          have lower := (lx j).lower _ trace
          omega
        · rw [p] at trace
          have lower := (rx j).lower _ trace
          omega
      · have gy : Chosen G 0 (flip y h) := by
          by_contra noY
          exact removed ⟨k, gx, noY⟩
        have trace : Trail (Edge G) l y 3 := ((Trail.single first).step
          ⟨both_shift h uy, good.1, gy.1⟩).step ⟨unit_reverse ⟨h, rfl⟩, gy.1, cy.1⟩
        change Trail (Edge G) (flip 14 (lowAxis k)) y 3 at trace
        rcases member with ⟨j, p⟩ | ⟨j, p⟩
        · rw [p] at trace
          have lower := (ly j).lower _ trace
          omega
        · rw [p] at trace
          have lower := (ry j).lower _ trace
          omega
    have uc : Chosen G 0 u := by
      by_contra off
      have h : Hole G 0 u := ⟨off, x, cx, unit_reverse ux⟩
      exact hole_independent sq act h (highHole 0) ⟨lowAxis 0, rfl⟩
    have xu : Edge G x u := ⟨unit_reverse ux, cx.1, uc.1⟩
    have uY : Edge G u y := ⟨uy, uc.1, cy.1⟩
    exact rank_one_balanced_forbidden long core min bad hi (by omega)
      (lf.step xu) (((Trail.single uY).step rightExit).append aft)

end EightGeometry
