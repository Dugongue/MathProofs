import Mathlib.Logic.Relation
import Mathlib.Tactic.Tauto
import Mathlib.Tactic.FinCases

namespace EightGeometry

abbrev Vertex := BitVec 8
abbrev Axis := Fin 8

abbrev flip (x : Vertex) (i : Axis) : Vertex :=
  x ^^^ BitVec.ofNat 8 (2 ^ i.val)

def Unit (x y : Vertex) : Prop := ∃ i : Axis, y = flip x i

def Edge (G : Vertex → Prop) (x y : Vertex) : Prop := Unit x y ∧ G x ∧ G y

abbrev Reach (G : Vertex → Prop) := Relation.ReflTransGen (Edge G)

def Chosen (G : Vertex → Prop) (root x : Vertex) : Prop := G x ∧ Reach G root x

def Hole (G : Vertex → Prop) (root x : Vertex) : Prop :=
  ¬ Chosen G root x ∧ ∃ y, Chosen G root y ∧ Unit y x

/-- The square clause for the phase complementary to `G`. -/
def SquareRule (G : Vertex → Prop) : Prop :=
  ∀ x i j, i ≠ j → ¬ G x → G (flip x i) → G (flip x j) →
    G (flip (flip x i) j) → ∀ k, G (flip x k)

theorem flip_cancel (x : Vertex) (i : Axis) : flip (flip x i) i = x := by
  simp [BitVec.xor_assoc]

theorem flip_comm (x : Vertex) (i j : Axis) :
    flip (flip x i) j = flip (flip x j) i := by
  unfold flip
  rw [BitVec.xor_assoc, BitVec.xor_assoc, BitVec.xor_comm (BitVec.ofNat 8 (2 ^ i.val))]

theorem unit_reverse {x y : Vertex} (h : Unit x y) : Unit y x := by
  obtain ⟨i, rfl⟩ := h
  exact ⟨i, (flip_cancel x i).symm⟩

theorem chosen_extend {G : Vertex → Prop} {root x y : Vertex}
    (hx : Chosen G root x) (edge : Unit x y) (hy : G y) : Chosen G root y :=
  ⟨hy, hx.2.tail ⟨edge, hx.1, hy⟩⟩

private def NonisolatedTranslate (G : Vertex → Prop) (d : Axis) (x : Vertex) : Prop :=
  ¬ G (flip x d) ∧ ∃ k : Axis, ¬ G (flip (flip x d) k)

private theorem nonisolated_translate_step {G : Vertex → Prop}
    (square : SquareRule G) {x y : Vertex} {d : Axis} (edge : Edge G x y)
    (bad : NonisolatedTranslate G d x) : NonisolatedTranslate G d y := by
  obtain ⟨⟨i, rfl⟩, hx, hy⟩ := edge
  obtain ⟨notx, k, notk⟩ := bad
  have di : d ≠ i := by
    intro h
    subst i
    exact notx hy
  have noty : ¬ G (flip (flip x i) d) := by
    intro yesy
    apply notk
    apply square (flip x d) d i di notx
    · simpa only [flip_cancel] using hx
    · rw [flip_comm]
      exact yesy
    · simpa only [flip_cancel] using hy
  refine ⟨noty, i, ?_⟩
  rw [flip_comm x i d, flip_cancel]
  exact notx

/-- A missing neighbor in a direction used elsewhere in its component is isolated. -/
theorem active_hole {G : Vertex → Prop} (square : SquareRule G)
    {x z : Vertex} {d : Axis} (walk : Reach G x z) (hasAxis : G (flip z d))
    (missing : ¬ G (flip x d)) : ∀ k, G (flip (flip x d) k) := by
  classical
  intro k
  by_contra absent
  have carry {v} (trace : Reach G x v) : NonisolatedTranslate G d v := by
    induction trace with
    | refl => exact ⟨missing, k, absent⟩
    | tail _ edge ih => exact nonisolated_translate_step square edge ih
  exact (carry walk).1 hasAxis

theorem reach_reverse {G : Vertex → Prop} {x y : Vertex} (p : Reach G x y) : Reach G y x := by
  induction p with
  | refl => exact .refl
  | tail _ e ih => exact ih.head ⟨unit_reverse e.1, e.2.2, e.2.1⟩

def AllActive (G : Vertex → Prop) (root : Vertex) : Prop :=
  ∀ i : Axis, ∃ z, Chosen G root z ∧ G (flip z i)

theorem hole_is_opposite {G : Vertex → Prop} {root z : Vertex} (h : Hole G root z) :
    ¬ G z := by
  intro positive
  obtain ⟨off, x, hx, step⟩ := h
  exact off (chosen_extend hx step positive)

theorem hole_is_isolated {G : Vertex → Prop} (square : SquareRule G)
    {root z : Vertex} (active : AllActive G root) (h : Hole G root z) :
    ∀ k, G (flip z k) := by
  have hz := hole_is_opposite h
  obtain ⟨_, x, hx, i, rfl⟩ := h
  obtain ⟨v, hv, direction⟩ := active i
  exact active_hole square ((reach_reverse hx.2).trans hv.2) direction hz

theorem hole_independent {G : Vertex → Prop} (square : SquareRule G)
    {root x y : Vertex} (active : AllActive G root)
    (hx : Hole G root x) (hy : Hole G root y) (e : Unit x y) : False := by
  obtain ⟨i, rfl⟩ := e
  exact hole_is_opposite hy (hole_is_isolated square active hx i)

def NearTwo (x y : Vertex) : Prop := x = y ∨ Unit x y ∨ ∃ z, Unit x z ∧ Unit z y

theorem opposite_edge_avoids {G : Vertex → Prop} (square : SquareRule G)
    {root x y z : Vertex} (active : AllActive G root)
    (hx : Chosen G root x) (hy : ¬ G y) (hz : ¬ G z) (opposite : Unit y z) :
    ¬ NearTwo x y := by
  have isolate : ∀ {w}, Chosen G root w → Unit w y → False := by
    intro w hw link
    have hole : Hole G root y := ⟨fun h => hy h.1, w, hw, link⟩
    obtain ⟨a, rfl⟩ := opposite
    exact hz (hole_is_isolated square active hole a)
  intro near
  rcases near with equal | adjacent | ⟨w, left, right⟩
  · exact hy (equal ▸ hx.1)
  · exact isolate hx adjacent
  · by_cases hw : G w
    · exact isolate (chosen_extend hx left hw) right
    · have hole : Hole G root w := ⟨fun h => hw h.1, x, hx, left⟩
      obtain ⟨i, rfl⟩ := right
      exact hy (hole_is_isolated square active hole i)

def TripleExchange (R : Vertex → Prop) : Prop :=
  ∀ x i j k, i ≠ j → i ≠ k → j ≠ k → R x →
    R (flip (flip (flip x i) j) k) →
    R (flip x i) ∨ R (flip (flip x i) j) ∨ R (flip (flip x i) k)

def Original (G parity : Vertex → Prop) (x : Vertex) : Prop := G x ↔ parity x

theorem square_rule_of_triple_exchange {G parity : Vertex → Prop}
    (par : ∀ x i, parity (flip x i) ↔ ¬ parity x)
    (red : TripleExchange (Original G parity))
    (blue : TripleExchange (fun x => ¬ Original G parity x)) : SquareRule G := by
  classical
  intro x i j ne nx yesi yesj yesij k
  by_contra nok
  have ki : k ≠ i := fun eq => nok (by simpa only [eq] using yesi)
  have kj : k ≠ j := fun eq => nok (by simpa only [eq] using yesj)
  have neq := par x k
  have pari := par x i
  have parj := par x j
  have parij : parity (flip (flip x i) j) ↔ parity x := by
    rw [par, pari]
    exact not_not
  by_cases px : parity x
  · have fromColor : Original G parity (flip x k) := by simp [Original, nok, neq, px]
    have towards : Original G parity (flip (flip (flip (flip x k) k) i) j) := by
      simp [Original, flip_cancel, yesij, parij, px]
    have h := red (flip x k) k i j ki kj ne fromColor towards
    simpa [Original, flip_cancel, nx, yesi, yesj, pari, parj, px] using h
  · have fromColor : ¬ Original G parity (flip x k) := by simp [Original, nok, neq, px]
    have towards : ¬ Original G parity (flip (flip (flip (flip x k) k) i) j) := by
      simp [Original, flip_cancel, yesij, parij, px]
    have h := blue (flip x k) k i j ki kj ne fromColor towards
    simpa [Original, flip_cancel, nx, yesi, yesj, pari, parj, px] using h

end EightGeometry
