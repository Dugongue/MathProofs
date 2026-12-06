import ActiveHoles

namespace EightGeometry

/-- A walk with its exact length retained in the proposition. -/
inductive Trail {X : Type*} (E : X → X → Prop) (x : X) : X → Nat → Prop
  | refl : Trail E x x 0
  | step {y z length} : Trail E x y length → E y z → Trail E x z (length + 1)

namespace Trail
variable {X : Type*} {E : X → X → Prop} {x y z : X} {m n : Nat}

theorem single (h : E x y) : Trail E x y 1 := .step .refl h

theorem append (p : Trail E x y m) (q : Trail E y z n) : Trail E x z (m + n) := by
  induction q with
  | refl => exact p
  | step _ e ih => exact ih.step e

theorem reverse (p : Trail E x y m) (symm : ∀ {u v}, E u v → E v u) :
    Trail E y x m := by
  induction p with
  | refl => exact .refl
  | step _ e ih => simpa only [Nat.add_comm 1] using (single (symm e)).append ih

theorem reach (p : Trail E x y m) : Relation.ReflTransGen E x y := by
  induction p with
  | refl => exact .refl
  | step _ e ih => exact ih.tail e

theorem exists_of_reach (p : Relation.ReflTransGen E x y) : ∃ m, Trail E x y m := by
  induction p with
  | refl => exact ⟨0, .refl⟩
  | tail _ e ih =>
    obtain ⟨m, pm⟩ := ih
    exact ⟨m + 1, pm.step e⟩
end Trail

def CoreSlice (G : Vertex → Prop) (x : Vertex) : Prop := G x ∧ x.toNat < 16

def TooShort (G : Vertex → Prop) (x y : Vertex) : Prop :=
  ∃ k, k ≤ 4 ∧ Trail (Edge G) x y k

abbrev lowAxis (i : Fin 4) : Axis := ⟨i.val, by have h := i.isLt; omega⟩

abbrev leftPort (i : Fin 4) : Vertex := flip 4 (lowAxis i)
abbrev rightPort (i : Fin 4) : Vertex := flip 11 (lowAxis i)

private theorem reach_edge {G : Vertex → Prop} {x y : Vertex}
    (hx : G x) (hy : G y) (link : Unit x y) : Reach G x y :=
  Relation.ReflTransGen.single ⟨link, hx, hy⟩

private theorem edge_reverse {G : Vertex → Prop} {x y : Vertex}
    (h : Edge G x y) : Edge G y x := ⟨unit_reverse h.1, h.2.2, h.2.1⟩

structure CoreLabel (G : Vertex → Prop) : Prop where
  p : Chosen G 0 4
  q : Chosen G 0 11
  left : ∀ i, Chosen G 0 (leftPort i)
  right : ∀ i, Chosen G 0 (rightPort i)
  h1 : Hole G 0 1
  h2 : Hole G 0 2
  h7 : Hole G 0 7
  h8 : Hole G 0 8
  h13 : Hole G 0 13
  h14 : Hole G 0 14

/-- All sixteen labels of the normalized core follow from the first and last
outgoing edges, the active-hole law, and face minimality. -/
theorem normalized_core {G : Vertex → Prop} (square : SquareRule G) (active : AllActive G 0)
    (g0 : G 0) (g3 : G 3) (g4 : G 4) (g11 : G 11) (connected : Reach G 0 3)
    (noShort : ¬ TooShort G 0 3) (noCore : ¬ Reach (CoreSlice G) 0 3) :
    CoreLabel G := by
  have c0 : Chosen G 0 0 := ⟨g0, .refl⟩
  have c3 : Chosen G 0 3 := ⟨g3, connected⟩
  have c4 : Chosen G 0 4 := chosen_extend c0 ⟨2, by decide⟩ g4
  have c11 : Chosen G 0 11 := chosen_extend c3 ⟨3, by decide⟩ g11
  have off1 : ¬ G 1 := by
    intro h
    exact noShort ⟨2, by decide, (Trail.single ⟨⟨0, by decide⟩, g0, h⟩).step
      ⟨⟨1, by decide⟩, h, g3⟩⟩
  have off2 : ¬ G 2 := by
    intro h
    exact noShort ⟨2, by decide, (Trail.single ⟨⟨1, by decide⟩, g0, h⟩).step
      ⟨⟨0, by decide⟩, h, g3⟩⟩
  have h1 : Hole G 0 1 := ⟨fun h => off1 h.1, 0, c0, ⟨0, by decide⟩⟩
  have h2 : Hole G 0 2 := ⟨fun h => off2 h.1, 0, c0, ⟨1, by decide⟩⟩
  have g5 : G 5 := hole_is_isolated square active h1 2
  have g6 : G 6 := hole_is_isolated square active h2 2
  have g9 : G 9 := hole_is_isolated square active h1 3
  have g10 : G 10 := hole_is_isolated square active h2 3
  have off7 : ¬ G 7 := by
    intro h
    exact noShort ⟨4, by decide,
      ((((Trail.single ⟨⟨2, by decide⟩, g0, g4⟩).step ⟨⟨0, by decide⟩, g4, g5⟩).step
        ⟨⟨1, by decide⟩, g5, h⟩).step ⟨⟨2, by decide⟩, h, g3⟩)⟩
  have off8 : ¬ G 8 := by
    intro h
    exact noShort ⟨4, by decide,
      ((((Trail.single ⟨⟨3, by decide⟩, g0, h⟩).step ⟨⟨0, by decide⟩, h, g9⟩).step
        ⟨⟨1, by decide⟩, g9, g11⟩).step ⟨⟨3, by decide⟩, g11, g3⟩)⟩
  have h7 : Hole G 0 7 := ⟨fun h => off7 h.1, 3, c3, ⟨2, by decide⟩⟩
  have h8 : Hole G 0 8 := ⟨fun h => off8 h.1, 0, c0, ⟨3, by decide⟩⟩
  have g12 : G 12 := hole_is_isolated square active h8 2
  have g15 : G 15 := hole_is_isolated square active h7 3
  have c5 : Chosen G 0 5 := chosen_extend c4 ⟨0, by decide⟩ g5
  have c6 : Chosen G 0 6 := chosen_extend c4 ⟨1, by decide⟩ g6
  have c9 : Chosen G 0 9 := chosen_extend c11 ⟨1, by decide⟩ g9
  have c10 : Chosen G 0 10 := chosen_extend c11 ⟨0, by decide⟩ g10
  have c12 : Chosen G 0 12 := chosen_extend c4 ⟨3, by decide⟩ g12
  have c15 : Chosen G 0 15 := chosen_extend c11 ⟨2, by decide⟩ g15
  have off13 : ¬ G 13 := by
    intro h
    apply noCore
    have p : Reach (CoreSlice G) 0 4 :=
      reach_edge ⟨g0, by decide⟩ ⟨g4, by decide⟩ ⟨2, by decide⟩
    exact (((((p.tail ⟨⟨0, by decide⟩, ⟨g4, by decide⟩, ⟨g5, by decide⟩⟩).tail
      ⟨⟨3, by decide⟩, ⟨g5, by decide⟩, ⟨h, by decide⟩⟩).tail
      ⟨⟨1, by decide⟩, ⟨h, by decide⟩, ⟨g15, by decide⟩⟩).tail
      ⟨⟨2, by decide⟩, ⟨g15, by decide⟩, ⟨g11, by decide⟩⟩).tail
      ⟨⟨3, by decide⟩, ⟨g11, by decide⟩, ⟨g3, by decide⟩⟩)
  have off14 : ¬ G 14 := by
    intro h
    apply noCore
    have p : Reach (CoreSlice G) 0 4 :=
      reach_edge ⟨g0, by decide⟩ ⟨g4, by decide⟩ ⟨2, by decide⟩
    exact (((((p.tail ⟨⟨1, by decide⟩, ⟨g4, by decide⟩, ⟨g6, by decide⟩⟩).tail
      ⟨⟨3, by decide⟩, ⟨g6, by decide⟩, ⟨h, by decide⟩⟩).tail
      ⟨⟨0, by decide⟩, ⟨h, by decide⟩, ⟨g15, by decide⟩⟩).tail
      ⟨⟨2, by decide⟩, ⟨g15, by decide⟩, ⟨g11, by decide⟩⟩).tail
      ⟨⟨3, by decide⟩, ⟨g11, by decide⟩, ⟨g3, by decide⟩⟩)
  have h13 : Hole G 0 13 := ⟨fun h => off13 h.1, 5, c5, ⟨3, by decide⟩⟩
  have h14 : Hole G 0 14 := ⟨fun h => off14 h.1, 6, c6, ⟨3, by decide⟩⟩
  refine ⟨c4, c11, ?_, ?_, h1, h2, h7, h8, h13, h14⟩
  · intro i
    have enumerate : ∀ j : Fin 4, leftPort j ∈ ([5, 6, 0, 12] : List Vertex) := by decide
    have h := enumerate i
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with h | h | h | h <;> rw [h] <;> assumption
  · intro i
    have enumerate : ∀ j : Fin 4, rightPort j ∈ ([10, 9, 15, 3] : List Vertex) := by decide
    have h := enumerate i
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
    rcases h with h | h | h | h <;> rw [h] <;> assumption

def TwoApart (x y : Vertex) : Prop :=
  ∃ i j : Axis, i ≠ j ∧ y = flip (flip x i) j

def Bad (G : Vertex → Prop) (short : Vertex → Vertex → Prop) (x y : Vertex) : Prop :=
  TwoApart x y ∧ Reach G x y ∧ ¬ short x y

def GloballyMinimal (G : Vertex → Prop) (short : Vertex → Vertex → Prop)
    (length : Nat) : Prop :=
  ∀ x y k, Bad G short x y → Trail (Edge G) x y k → length ≤ k

theorem offmatching_two_apart (i j : Fin 4) (ne : i ≠ j) :
    TwoApart (leftPort i) (rightPort j) := by
  have certificate : ∀ a b : Fin 4, a ≠ b →
      ∃ c d : Axis, c ≠ d ∧ rightPort b = flip (flip (leftPort a) c) d := by decide
  exact certificate i j ne

theorem CoreLabel.left_edge {G : Vertex → Prop} (core : CoreLabel G) (i : Fin 4) :
    Edge G (leftPort i) 4 :=
  ⟨unit_reverse ⟨lowAxis i, rfl⟩, (core.left i).1, core.p.1⟩

theorem CoreLabel.right_edge {G : Vertex → Prop} (core : CoreLabel G) (i : Fin 4) :
    Edge G 11 (rightPort i) :=
  ⟨⟨lowAxis i, rfl⟩, core.q.1, (core.right i).1⟩

/-- All twelve off-matching port pairs are bad, even without invoking the
minimum among any bad pairs except for the original center route. -/
theorem offmatching_bad {G : Vertex → Prop} {short : Vertex → Vertex → Prop}
    {m : Nat} (core : CoreLabel G) (center : Trail (Edge G) 4 11 m)
    (start : Edge G 0 4) (finish : Edge G 11 3) (long : 8 < m + 2)
    (minimum : ∀ k, Trail (Edge G) 0 3 k → m + 2 ≤ k)
    (short_bound : ∀ x y, short x y → TooShort G x y)
    (i j : Fin 4) (ne : i ≠ j) : Bad G short (leftPort i) (rightPort j) := by
  refine ⟨offmatching_two_apart i j ne, ?_, ?_⟩
  · exact (((Trail.single (core.left_edge i)).append center).step (core.right_edge j)).reach
  · intro h
    obtain ⟨k, small, inside⟩ := short_bound _ _ h
    have route := ((((Trail.single start).step (edge_reverse (core.left_edge i))).append inside).step
      (edge_reverse (core.right_edge j))).step finish
    have impossible := minimum _ route
    omega

structure ExactDistance (G : Vertex → Prop) (x y : Vertex) (length : Nat) : Prop where
  trace : Trail (Edge G) x y length
  lower : ∀ k, Trail (Edge G) x y k → length ≤ k

private theorem other_port (i : Fin 4) : ∃ j : Fin 4, j ≠ i := by
  by_cases h : i = 0
  · exact ⟨1, by simp [h]⟩
  · exact ⟨0, Ne.symm h⟩

/-- The distance from each port to each point of the selected center path
is fixed by global shortest-bad-pair minimality. -/
theorem radial_distances {G : Vertex → Prop} {short : Vertex → Vertex → Prop}
    {w : Vertex} {t s : Nat} (core : CoreLabel G)
    (lead : Trail (Edge G) 4 w t) (rest : Trail (Edge G) w 11 s)
    (offmatching : ∀ i j, i ≠ j → Bad G short (leftPort i) (rightPort j))
    (minimum : GloballyMinimal G short (t + s + 2)) :
    (∀ i, ExactDistance G (leftPort i) w (t + 1)) ∧
    (∀ i, ExactDistance G (rightPort i) w (s + 1)) := by
  constructor
  · intro i
    constructor
    · simpa only [Nat.add_comm 1] using (Trail.single (core.left_edge i)).append lead
    · intro k faster
      obtain ⟨j, ne⟩ := other_port i
      have bound := minimum _ _ _ (offmatching i j ne.symm)
        ((faster.append rest).step (core.right_edge j))
      omega
  · intro i
    constructor
    · simpa only [Nat.add_comm 1] using
        (Trail.single (edge_reverse (core.right_edge i))).append (rest.reverse edge_reverse)
    · intro k faster
      obtain ⟨j, ne⟩ := other_port i
      have bound := minimum _ _ _ (offmatching j i ne)
        (((Trail.single (core.left_edge j)).append lead).append (faster.reverse edge_reverse))
      omega

end EightGeometry
