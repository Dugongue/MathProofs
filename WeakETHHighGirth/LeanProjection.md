# Lean check of Boolean implication projection

The theorem formalizes the exact condition under which a partially fixed assignment extends to an existing satisfiable 2-CNF. Both the theorem and the comparison to its frozen statement passed the Lean kernel. The transitive axiom audit lists propext, Classical.choice and Quot.sound.

~~~lean
import Init

namespace WeakETHProjection

abbrev Literal := Nat × Bool
abbrev Edges := Literal → Literal → Prop

def flip (x : Literal) : Literal := (x.1, !x.2)

@[simp] theorem flip_flip (x : Literal) : flip (flip x) = x := by
  rcases x with ⟨n, b⟩
  cases b <;> rfl

def Closed (edge : Edges) (set : Literal → Prop) : Prop :=
  ∀ ⦃x y⦄, edge x y → set x → set y

def Reach (edge : Edges) (x y : Literal) : Prop :=
  ∀ set : Literal → Prop, Closed edge set → set x → set y

def Dual (edge : Edges) : Prop :=
  ∀ ⦃x y⦄, edge x y → edge (flip y) (flip x)

def Forced (edge : Edges) (pins : Literal → Prop) (y : Literal) : Prop :=
  ∃ x, pins x ∧ Reach edge x y

def Holds (assignment : Nat → Bool) (x : Literal) : Prop :=
  assignment x.1 = x.2

theorem reach_dual {edge : Edges} (dual : Dual edge) {x y : Literal}
    (path : Reach edge x y) : Reach edge (flip y) (flip x) := by
  intro set hclosed hy
  have reverseClosed : Closed edge (fun z => set (flip z) → set (flip x)) := by
    intro a b hab backward hb
    exact backward (hclosed (dual hab) hb)
  exact path _ reverseClosed (fun hx => hx) hy

theorem forced_closed (edge : Edges) (pins : Literal → Prop) :
    Closed edge (Forced edge pins) := by
  intro x y hxy hx
  obtain ⟨p, hp, path⟩ := hx
  exact ⟨p, hp, fun set hclosed hpin => hclosed hxy (path set hclosed hpin)⟩

theorem consistent_forces {edge : Edges} {pins : Literal → Prop} (dual : Dual edge)
    (compatible : ∀ p q, pins p → pins q → ¬ Reach edge p (flip q)) :
    ∀ x, Forced edge pins x → ¬ Forced edge pins (flip x) := by
  intro x hx hflip
  obtain ⟨p, hp, fromP⟩ := hx
  obtain ⟨q, hq, fromQ⟩ := hflip
  have backward : Reach edge x (flip q) := by
    simpa only [flip_flip] using reach_dual dual fromQ
  exact compatible p q hp hq
    (fun set hclosed hpin => backward set hclosed (fromP set hclosed hpin))

theorem holds_flip_inconsistent {assignment : Nat → Bool} {x : Literal}
    (hx : Holds assignment x) (hflip : Holds assignment (flip x)) : False := by
  rcases x with ⟨n, b⟩
  cases b <;> simp_all [Holds, flip]

theorem projection_iff (edge : Edges) (pins : Literal → Prop) (dual : Dual edge)
    (base : Nat → Bool) (baseModel : Closed edge (Holds base)) :
    (∃ assignment, Closed edge (Holds assignment) ∧
        ∀ x, pins x → Holds assignment x) ↔
      (∀ p q, pins p → pins q → ¬ Reach edge p (flip q)) := by
  constructor
  · intro solution p q hp hq path
    obtain ⟨assignment, model, keeps⟩ := solution
    exact holds_flip_inconsistent (keeps q hq)
      (path (Holds assignment) model (keeps p hp))
  · intro compatible
    classical
    have consistent := consistent_forces dual compatible
    let assignment : Nat → Bool := fun n =>
      if Forced edge pins (n, true) then true
      else if Forced edge pins (n, false) then false else base n
    have keepsForced : ∀ x, Forced edge pins x → Holds assignment x := by
      intro x hx
      rcases x with ⟨n, b⟩
      cases b
      · have hnot : ¬ Forced edge pins (n, true) :=
          fun ht => consistent (n, true) ht hx
        simp [Holds, assignment, hnot, hx]
      · simp [Holds, assignment, hx]
    have unchanged : ∀ x, ¬ Forced edge pins x → ¬ Forced edge pins (flip x) →
        assignment x.1 = base x.1 := by
      intro x hx hflip
      rcases x with ⟨n, b⟩
      cases b <;> simp_all [assignment, flip]
    refine ⟨assignment, ?_, ?_⟩
    · intro x y hxy hx
      by_cases hy : Forced edge pins y
      · exact keepsForced y hy
      have noForceX : ¬ Forced edge pins x :=
        fun force => hy (forced_closed edge pins hxy force)
      have noForceFlipX : ¬ Forced edge pins (flip x) :=
        fun force => holds_flip_inconsistent hx (keepsForced (flip x) force)
      have noForceFlipY : ¬ Forced edge pins (flip y) :=
        fun force => noForceFlipX (forced_closed edge pins (dual hxy) force)
      have baseHoldsX : Holds base x := by
        unfold Holds at hx ⊢
        rwa [unchanged x noForceX noForceFlipX] at hx
      have baseHoldsY := baseModel hxy baseHoldsX
      unfold Holds at baseHoldsY ⊢
      rwa [unchanged y hy noForceFlipY]
    · intro x hx
      exact keepsForced x ⟨x, hx, fun _ _ truth => truth⟩

end WeakETHProjection
~~~
