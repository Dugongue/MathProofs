import Excursion
import ArrayRoute

namespace EightGeometry

open EightBridge (ShortPair)
open CoreTileLean (adj)
set_option maxRecDepth 20000

abbrev BottomStar : List Vertex := [62, 94, 110, 126]

private abbrev EarlyPole (p x : Vertex) : Prop :=
  x = p ∨ adj p x = true ∨ ∃ a : Axis, 4 ≤ a.val ∧ a ≠ 7 ∧
    (x = flip p a ∨ adj (flip p a) x = true)

private abbrev PortApart (p x : Vertex) : Prop :=
  ∃ j : Fin 4, ∃ a b : Axis, a ≠ b ∧ x = flip (flip (flip p (lowAxis j)) a) b

private theorem tower_classify {x : Vertex} (hd : DZero x) (strict : Rank x < FromT x) :
    x ∈ BottomStar ∨ Balanced x ∨ EarlyPole 4 x ∨ EarlyPole 11 x ∨
      PortApart 4 x ∨ PortApart 11 x := by
  have tab : ∀ r : Fin 256, let x := (BitVec.ofFin r : Vertex)
      DZero x → Rank x < FromT x → x ∈ BottomStar ∨
        (x.toNat < 16 ∧ CoreTileLean.distance x 4 = 2) ∨ EarlyPole 4 x ∨ EarlyPole 11 x ∨
          PortApart 4 x ∨ PortApart 11 x := by decide
  exact tab x.toFin hd strict

private theorem port_of_tower {G : Vertex → Prop} (tower : TowerFacts G)
    {a : Axis} (high : 4 ≤ a.val) (notD : a ≠ 7) :
    Chosen G 0 (flip 4 a) ∧ Chosen G 0 (flip 11 a) := by
  have tab : ∀ i : Axis, 4 ≤ i.val → i ≠ 7 →
    BitVec.ofNat 8 (2 ^ i.val) ∈ ([16, 32, 64] : List Vertex) := by decide
  exact tower.poles _ (tab a high notD)

private theorem early_trail {G : Vertex → Prop} {p x : Vertex}
    (gp : G p) (gx : G x)
    (outer : ∀ a : Axis, 4 ≤ a.val → a ≠ 7 → G (flip p a))
    (h : EarlyPole p x) : ∃ n, n ≤ 2 ∧ Trail (Edge G) p x n := by
  rcases h with rfl | h | ⟨a, ha, ne, rfl | hx⟩
  · exact ⟨0, by decide, .refl⟩
  · exact ⟨1, by decide, Trail.single ⟨unit_of_adj h, gp, gx⟩⟩
  · exact ⟨1, by decide, Trail.single ⟨⟨a, rfl⟩, gp, gx⟩⟩
  · exact ⟨2, by decide,
      (Trail.single ⟨⟨a, rfl⟩, gp, outer a ha ne⟩).step
        ⟨unit_of_adj hx, outer a ha ne, gx⟩⟩

theorem center_lower {G : Vertex → Prop} {M : Nat} (core : CoreLabel G)
    (min : GloballyMinimal G (ShortPair G) (M + 2))
    (bad : ∀ i j, i ≠ j → Bad G (ShortPair G) (leftPort i) (rightPort j))
    (n : Nat) (p : Trail (Edge G) 4 11 n) : M ≤ n := by
  have en := min _ _ _ (bad 0 1 (by decide))
    (((Trail.single (core.left_edge 0)).append p).step (core.right_edge 1))
  omega

/-- After excluding the first and last three positions, every lower-facet
vertex on the center path is one of the four vertices of the bottom star. -/
theorem bottom_star_of_radial {G : Vertex → Prop} (core : CoreLabel G) (tower : TowerFacts G)
    {M t s : Nat} (time : M = t + s) (ht : 4 ≤ t) (hs : 4 ≤ s)
    (min : GloballyMinimal G (ShortPair G) (M + 2))
    (bad : ∀ i j, i ≠ j → Bad G (ShortPair G) (leftPort i) (rightPort j))
    {x : Vertex} (cx : Chosen G 0 x) (hx : DZero x)
    (leftPath : Trail (Edge G) 4 x t) (rightPath : Trail (Edge G) x 11 s) :
    x ∈ BottomStar := by
  have ⟨l, r⟩ := radial_distances core leftPath rightPath bad (time ▸ min)
  rcases tower_classify hx (tower.distance _ hx cx) with star | balanced | early | early | apart | apart
  · exact star
  · exact ((balanced_hole core balanced).1 cx).elim
  · obtain ⟨n, le, p⟩ := early_trail core.p.1 cx.1
      (fun a ha ne => (port_of_tower tower ha ne).1.1) early
    have lower := center_lower core min bad _ (p.append rightPath)
    omega
  · obtain ⟨n, le, p⟩ := early_trail core.q.1 cx.1
      (fun a ha ne => (port_of_tower tower ha ne).2.1) early
    have lower := center_lower core min bad _ (leftPath.append (p.reverse reverse_edge))
    omega
  · obtain ⟨j, a, b, ne, eq⟩ := apart
    have short := radial_two_apart min (l j) (by omega) ⟨a,b,ne,eq⟩
    omega
  · obtain ⟨j, a, b, ne, eq⟩ := apart
    have short := radial_two_apart min (r j) (by omega) ⟨a,b,ne,eq⟩
    omega

private theorem bottom_of_not_upper {x : Vertex} (h : ¬ DOne x) : DZero x := by
  have tab : ∀ j : Fin 256, let x := (BitVec.ofFin j : Vertex)
      x.getLsbD 7 ≠ true → DZero x := by decide
  exact tab x.toFin h

private theorem vertical_step {x y : Vertex} (up : DOne x) (down : ¬ DOne y)
    (e : Unit x y) : x = atD y := by
  obtain ⟨i, rfl⟩ := e
  by_cases eq : i = 7
  · subst i
    exact (flip_cancel x 7).symm
  · exfalso
    exact down (d_keep eq up)

private theorem star_center {x y : Vertex} (hx : x ∈ BottomStar) (hy : y ∈ BottomStar)
    (a : adj x y = true) : x = 126 ∨ y = 126 := by
  simp only [BottomStar, List.mem_cons, List.mem_nil_iff, or_false] at hx hy
  rcases hx with rfl | rfl | rfl | rfl <;>
    rcases hy with rfl | rfl | rfl | rfl <;> revert a <;> decide

private theorem star_frame {x z y : Vertex} (hx : x ∈ BottomStar) (hz : z ∈ BottomStar)
    (hy : y ∈ BottomStar) (xz : adj x z = true) (zy : adj z y = true) (ne : x ≠ y) :
    ∃ i a b : Axis, 4 ≤ i.val ∧ i ≠ 7 ∧ a ≠ 7 ∧ b ≠ 7 ∧
      x = flip (flip 14 i) a ∧ y = flip (flip 14 i) b ∧ z = flip x b := by
  simp only [BottomStar, List.mem_cons, List.mem_nil_iff, or_false] at hx hz hy
  rcases hx with rfl | rfl | rfl | rfl <;>
    rcases hz with rfl | rfl | rfl | rfl <;>
    rcases hy with rfl | rfl | rfl | rfl <;> revert xz zy ne <;> decide

/-- The center path between its second and next-to-last unit steps has an
equally long replacement within the upper facet. -/
theorem lift_center_route {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (core : CoreLabel G) (tower : TowerFacts G) {M : Nat} (long : 12 ≤ M)
    (min : GloballyMinimal G (ShortPair G) (M + 2))
    (bad : ∀ i j, i ≠ j → Bad G (ShortPair G) (leftPort i) (rightPort j))
    {r : Array Vertex} (route : ArrayRoute G 0 4 11 M r) {e f : Axis}
    (he : 4 ≤ e.val) (hf : 4 ≤ f.val) (en : e ≠ 7) (fn : f ≠ 7)
    (entrance : r[2]? = some (atDE 4 e)) (exit : r[M - 2]? = some (atDE 11 f)) :
    Trail (Edge (DSide G)) (atDE 4 e) (atDE 11 f) (M - 4) := by
  classical
  let row (i : Nat) : Vertex := r[i]?.getD 0
  have hit (i : Nat) (hi : i ≤ M) : r[i]? = some (row i) := by
    cases h : r[i]? with
    | none =>
      have out := Array.getElem?_eq_none_iff.mp h
      rw [route.size] at out
      omega
    | some x => simp [row, h]
  have c (i : Nat) (hi : i ≤ M) : Chosen G 0 (row i) := route.selected _ _ (hit i hi)
  have one (i : Nat) (hi : i + 1 ≤ M) : adj (row i) (row (i + 1)) = true :=
    route.edges _ _ _ (hit i (by omega)) (hit (i + 1) hi)
  have lrow : row 2 = atDE 4 e := by simp [row, entrance]
  have rrow : row (M - 2) = atDE 11 f := by simp [row, exit]
  have lD : DOne (row 2) := lrow.symm ▸ d_keep en (d_of_base (by decide))
  have rD : DOne (row (M - 2)) := rrow.symm ▸ d_keep fn (d_of_base (by decide))
  have member : ∀ i v, r[i]? = some v → G v := fun i v p => (route.selected i v p).1
  have fore (i : Nat) (hi : i ≤ M) : Trail (Edge G) 4 (row i) i := by
    simpa using trail_of_array_segment member route.edges route.first (hit i hi) (Nat.zero_le _)
  have aft (i : Nat) (hi : i ≤ M) : Trail (Edge G) (row i) 11 (M - i) :=
    trail_of_array_segment member route.edges (hit i hi) route.last hi
  have opt (i j n : Nat) (hij : i ≤ j) (hM : j ≤ M) (t : Trail (Edge G) (row i) (row j) n) :
      j - i ≤ n := by
    have lower := center_lower core min bad _ (((fore i (by omega)).append t).append (aft j hM))
    omega
  have radj (i j : Nat) (h : i + 1 = j) (bound : j ≤ M) : Unit (row i) (row j) := by
    subst j
    exact unit_of_adj (one i bound)
  have thirdL : DOne (row 3) := by
    by_contra no
    have flipEq := vertical_step lD no (radj 2 3 (by decide) (by omega))
    have same : row 3 = flip 4 e := by
      rw [lrow] at flipEq
      have same := (congrArg atD flipEq).symm
      simpa only [atDE, atD, flip_cancel, flip_comm 4 7 e] using same
    have edge : Edge G 4 (row 3) := ⟨⟨e, same⟩, core.p.1, (c _ (by omega)).1⟩
    have bound := center_lower core min bad _ ((Trail.single edge).append (aft 3 (by omega)))
    omega
  have thirdR : DOne (row (M - 3)) := by
    by_contra no
    have flipEq := vertical_step rD no
      (unit_reverse (radj (M - 3) (M - 2) (by omega) (by omega)))
    have same : row (M - 3) = flip 11 f := by
      rw [rrow] at flipEq
      have same := (congrArg atD flipEq).symm
      simpa only [atDE, atD, flip_cancel, flip_comm 11 7 f] using same
    have edge : Edge G 11 (row (M - 3)) := ⟨⟨f, same⟩, core.q.1, (c _ (by omega)).1⟩
    have bound := center_lower core min bad _
      ((fore (M - 3) (by omega)).step (reverse_edge edge))
    omega
  have star (i : Nat) (lo : 2 ≤ i) (hi : i ≤ M - 2) (off : ¬ DOne (row i)) : row i ∈ BottomStar := by
    have ht : 4 ≤ i := by
      by_contra! ng
      have cases : i = 2 ∨ i = 3 := by omega
      rcases cases with rfl | rfl
      · exact off lD
      · exact off thirdL
    have hs : 4 ≤ M - i := by
      by_contra! ng
      have cases : i = M - 2 ∨ i = M - 3 := by omega
      rcases cases with rfl | rfl
      · exact off rD
      · exact off thirdR
    exact bottom_star_of_radial core tower (by omega) ht hs min bad (c i (by omega))
      (bottom_of_not_upper off) (fore i (by omega)) (aft i (by omega))
  have unique (i j : Nat) (ij : i < j) (hj : j ≤ M) : row i ≠ row j := by
    intro same
    have zero : Trail (Edge G) (row i) (row j) 0 := same ▸ .refl
    have lo := opt i j 0 (by omega) hj zero
    omega
  have lift (j : Nat) (lo : 2 ≤ j) (hi : j ≤ M - 2) (up : DOne (row j)) :
      Trail (Edge (DSide G)) (row 2) (row j) (j - 2) := by
    induction j using Nat.strong_induction_on with
    | h j ih =>
      by_cases start : j = 2
      · subst j
        exact .refl
      let v := j - 1
      have vj : v + 1 = j := by dsimp [v]; omega
      have hv : v ≤ M - 2 := by omega
      by_cases prev : DOne (row v)
      · have fast := ih v (by omega) (by omega) hv prev
        have edge := side_extend (c v (by omega)).1 (c j (by omega)).1 prev up
          (radj v j vj (by omega))
        have len : v - 2 + 1 = j - 2 := by omega
        exact len ▸ fast.step edge
      let z := j - 2
      have vz : z + 1 = v := by dsimp [z, v]; omega
      have zz : 2 ≤ z := by
        by_contra! small
        have eq : v = 2 := by omega
        exact prev (eq.symm ▸ lD)
      have cutV := vertical_step up prev (unit_reverse (radj v j vj (by omega)))
      have stepZ := radj z v vz (by omega)
      have notZ : ¬ DOne (row z) := by
        intro zu
        have eq := vertical_step zu prev stepZ
        exact unique z j (by omega) (by omega) (eq.trans cutV.symm)
      let x := j - 3
      have xz : x + 1 = z := by dsimp [x, z]; omega
      have xx : 2 ≤ x := by
        by_contra! small
        have eq : z = 2 := by omega
        exact notZ (eq.symm ▸ lD)
      have stepX := radj x z xz (by omega)
      have notX : ¬ DOne (row x) := by
        intro xu
        have eq := vertical_step xu notZ stepX
        have shorten : Edge G (row x) (row j) := by
          refine ⟨?_, (c x (by omega)).1, (c j (by omega)).1⟩
          rw [eq, cutV]
          exact both_shift 7 stepZ
        have lo := opt x j 1 (by omega) (by omega) (Trail.single shorten)
        omega
      let a := j - 4
      have ax : a + 1 = x := by dsimp [a, x]; omega
      have aa : 2 ≤ a := by
        by_contra! small
        have eq : x = 2 := by omega
        exact notX (eq.symm ▸ lD)
      have xStar := star x xx (by omega) notX
      have zStar := star z zz (by omega) notZ
      have vStar := star v (by omega) hv prev
      have zCenter : row z = 126 := by
        rcases star_center xStar zStar (adj_of_unit stepX) with h | h
        · rcases star_center zStar vStar (adj_of_unit stepZ) with k | k
          · exact k
          · exact (unique x v (by omega) (by omega) (h.trans k.symm)).elim
        · exact h
      have ach := radj a x ax (by omega)
      have aD : DOne (row a) := by
        by_contra no
        rcases star_center (star a aa (by omega) no) xStar (adj_of_unit ach) with k | k
        · exact unique a z (by omega) (by omega) (k.trans zCenter.symm)
        · exact unique x z (by omega) (by omega) (k.trans zCenter.symm)
      have cutA := vertical_step aD notX ach
      obtain ⟨i, b, d, hi, inD, bn, dn, X, Y, Z⟩ := star_frame xStar zStar vStar
        (adj_of_unit stepX) (adj_of_unit stepZ) (unique x v (by omega) (by omega))
      have switch : Trail (Edge (DSide G)) (atD (row x)) (atD (row v)) 4 :=
        lift_excursion sq act long (show M = a + 4 + (M - j) by omega) aa (by omega) core min bad
          hi inD bn dn _ _ _ X Y Z (c _ (by omega)) (c _ (by omega)) (c _ (by omega))
          (cutA ▸ c _ (by omega)) (cutV ▸ c _ (by omega))
          (cutA ▸ fore a (by omega)) (cutV ▸ aft j (by omega))
      rw [← cutA, ← cutV] at switch
      have init := ih a (by omega) aa (by omega) aD
      have leq : a - 2 + 4 = j - 2 := by omega
      exact leq ▸ init.append switch
  have out := lift (M - 2) (by omega) (by omega) rD
  rw [lrow, rrow] at out
  have final : M - 2 - 2 = M - 4 := by omega
  exact final ▸ out

end EightGeometry
