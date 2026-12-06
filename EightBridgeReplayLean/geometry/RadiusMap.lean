import RouteTransfer

namespace EightGeometry

set_option maxRecDepth 20000

open CoreTileLean (distance adj)

private abbrev bit (i : Axis) : Vertex := BitVec.ofNat 8 (2 ^ i.val)

private theorem small_mask (x : Vertex) (short : distance x 0 ≤ 2) :
    x = 0 ∨ (∃ i : Axis, x = bit i) ∨ (∃ i j : Axis, x = bit i ^^^ bit j) := by
  have check : ∀ r : Fin 256, let x := (BitVec.ofFin r : Vertex)
      distance x 0 ≤ 2 →
        x = 0 ∨ (∃ i : Axis, x = bit i) ∨ (∃ i j : Axis, x = bit i ^^^ bit j) := by decide
  exact check x.toFin short

theorem nearTwo_of_distance_le {x y : Vertex} (short : distance x y ≤ 2) : NearTwo x y := by
  have h : distance (x ^^^ y) 0 ≤ 2 := by
    simpa [CoreTileLean.distance, CoreTileLean.xor] using short
  have eq : y = x ^^^ (x ^^^ y) := by rw [← BitVec.xor_assoc]; simp
  rcases small_mask (x ^^^ y) h with zero | ⟨i, one⟩ | ⟨i, j, two⟩
  · refine .inl (eq.trans ?_).symm
    rw [zero]
    exact BitVec.xor_zero
  · exact .inr (.inl ⟨i, eq.trans (congrArg (fun m => x ^^^ m) one)⟩)
  · refine .inr (.inr ⟨flip x i, ⟨i, rfl⟩, j, eq.trans ?_⟩)
    rw [two, ← BitVec.xor_assoc]

theorem radius_avoid {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    {u v : Vertex} (hu : ¬ G u) (hv : ¬ G v) (edge : Unit u v) :
    ∀ x, distance x u ≤ 2 ∨ distance x v ≤ 2 → ¬ Chosen G 0 x := by
  intro x inRadius chosen
  rcases inRadius with left | right
  · exact opposite_edge_avoids sq act chosen hu hv edge (nearTwo_of_distance_le left)
  · exact opposite_edge_avoids sq act chosen hv hu (unit_reverse edge)
      (nearTwo_of_distance_le right)

theorem hard_radius113 {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    {kind : Nat} (h : kind = 0 ∨ kind = 3 ∨ kind = 5)
    (first : ¬ G (CoreTileLean.edge kind).1) (second : ¬ G (CoreTileLean.edge kind).2) :
    ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x := by
  intro x near
  rcases h with eq | eq | eq <;> subst kind
  · exact radius_avoid sq act (u := 49) (v := 113) first second ⟨6, by decide⟩ x (.inr near)
  · exact radius_avoid sq act (u := 113) (v := 241) first second ⟨7, by decide⟩ x (.inl near)
  · exact radius_avoid sq act (u := 112) (v := 113) first second ⟨0, by decide⟩ x (.inr near)

end EightGeometry
