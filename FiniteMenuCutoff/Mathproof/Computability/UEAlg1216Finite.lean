import Mathproof.Computability.EngineCoverage

/-!
# Finiteness of strategies on an unbounded menu

Any bounded level of the menu can be exhausted. Cells may have infinitely
many worlds, and the common answer is allowed to depend on the cell.
-/

namespace UEFiniteMenu
open EngineCoverage

theorem affordable {Q X A : Type} (read : Q → X → Bool) (cost : Q → Nat)
    (x y : X) (t : Tree Q A)
    (same : ∀ q, cost q ≤ t.price cost → read q x = read q y) :
    t.run read x = t.run read y := by
  induction t with
  | stop => rfl
  | ask q l r ihl ihr =>
    have hp : read q x = read q y := same q (Nat.le_add_right _ _)
    have hl : l.run read x = l.run read y := ihl fun p h => same p
      (Nat.le_trans h (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_add_left _ _)))
    have hr : r.run read x = r.run read y := ihr fun p h => same p
      (Nat.le_trans h (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_add_left _ _)))
    simp only [Tree.run, hp, hl, hr]

theorem cutoff {Q X A : Type} [Nonempty A] (read : Q → X → Bool)
    (price level : Q → Nat) (good : X → A → Prop) (legal : X → Prop)
    (menu : Nat → List Q) (complete : ∀ n q, level q ≤ n → q ∈ menu n) :
    (∃ b, Feasible read price good legal b) ↔
    ∃ n : Nat, ∀ x, legal x → ∃ a, ∀ y, legal y →
      (∀ q, level q ≤ n → read q x = read q y) → good y a := by
  constructor
  · rintro ⟨b, h⟩
    obtain ⟨t, _, ok⟩ := (exactBudget _ _ _ _ _).mp h
    refine ⟨t.price level, fun x _ => ⟨t.run read x, ?_⟩⟩
    intro y hy he
    rw [affordable read level x y t he]
    exact ok y hy
  · rintro ⟨n, h⟩
    refine ⟨_, scan read price good legal (menu n) ?_⟩
    intro x hx
    obtain ⟨a, ha⟩ := h x hx
    exact ⟨a, fun y hy he => ha y hy (fun q hq => he q (complete n q hq))⟩

end UEFiniteMenu
