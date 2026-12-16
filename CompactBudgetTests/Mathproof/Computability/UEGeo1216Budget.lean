import Mathproof.Computability.EngineCoverage
import Mathlib.Topology.Compactness.Compact
import Mathlib.Data.Finset.Union

/-! Compactness of bounded decision strategies on arbitrary sets of worlds. -/

namespace EngineCoverage
open Set

/-- One fixed price bound passes from all finite restrictions to the whole task.
Compactness is on the menu and answer spaces. No topology is required on worlds. -/
theorem finiteBudgetCompact {Q X A : Type} [TopologicalSpace Q] [CompactSpace Q]
    [TopologicalSpace A] [CompactSpace A]
    (read : Q → X → Bool) (bits : ∀ x b, IsOpen {q | read q x = b})
    (cost : Q → Nat) (positive : ∀ q, 0 < cost q)
    (prices : ∀ n, IsOpen {q | n ≤ cost q})
    (good : X → A → Prop) (closed : ∀ x, IsClosed {a | good x a})
    (S : X → Prop) (b : Nat) :
    EngineCoverage.Feasible read cost good S b ↔
    ∀ F : Finset X, EngineCoverage.Feasible read cost good (fun x => S x ∧ x ∈ F) b := by
  classical
  constructor
  · intro h F
    obtain ⟨t, hp, ht⟩ := (exactBudget _ _ _ _ _).mp h
    exact (exactBudget _ _ _ _ _).mpr ⟨t, hp, fun x hx => ht x hx.1⟩
  induction b using Nat.strongRecOn generalizing S with
  | ind b ih =>
    intro h
    by_cases stop : ∀ F : Finset X, ∃ a, ∀ x ∈ F, S x → good x a
    · let V := fun x => {a | S x → good x a}
      have hv : ∀ x, IsClosed (V x) := by
        intro x
        by_cases hs : S x
        · simpa [V, hs] using closed x
        · simp [V, hs]
      have finite : ∀ F : Finset X, (univ ∩ ⋂ x ∈ F, V x).Nonempty := by
        intro F
        obtain ⟨a, ha⟩ := stop F
        exact ⟨a, mem_univ _, mem_iInter₂.mpr ha⟩
      obtain ⟨a, _, ha⟩ := isCompact_univ.inter_iInter_nonempty V hv finite
      exact .finish a (fun x hx => mem_iInter.mp ha x hx)
    obtain ⟨G, hG⟩ := not_forall.mp stop
    let ask := fun (q : Q) (F : Finset X) =>
      ∃ l r : Tree Q A, cost q + max (l.price cost) (r.price cost) ≤ b ∧
        ∀ x ∈ F, S x → good x ((Tree.ask q l r).run read x)
    have root : ∃ q, ∀ F, ask q F := by
      by_contra none
      have fail : ∀ q, ∃ F, ¬ ask q F :=
        fun q => not_forall.mp (fun ok => none ⟨q, ok⟩)
      choose F bad using fail
      let U := fun q => {p | cost q ≤ cost p} ∩ ⋂ x ∈ F q, {p | read p x = read q x}
      have hu : ∀ q, IsOpen (U q) := fun q =>
        (prices _).inter (isOpen_biInter_finset fun x _ => bits x (read q x))
      have cover : univ ⊆ ⋃ q, U q := by
        intro p _
        exact mem_iUnion.mpr ⟨p, Nat.le_refl (cost p), mem_iInter₂.mpr fun _ _ => rfl⟩
      obtain ⟨T, ht⟩ := isCompact_univ.elim_finite_subcover U hu cover
      obtain ⟨tree, hp, hw⟩ := (exactBudget _ _ _ _ _).mp (h (G ∪ T.biUnion F))
      cases tree with
      | stop a =>
        exact hG ⟨a, fun x hx hs => hw x ⟨hs, Finset.mem_union.mpr (Or.inl hx)⟩⟩
      | ask p l r =>
        obtain ⟨q, hq, huq⟩ := mem_iUnion₂.mp (ht (mem_univ p))
        refine bad q ⟨l, r, (Nat.add_le_add_right huq.1 _).trans hp, ?_⟩
        intro x hx hs
        have he : read p x = read q x := mem_iInter₂.mp huq.2 x hx
        have ok := hw x ⟨hs, Finset.mem_union.mpr (Or.inr
          (Finset.mem_biUnion.mpr ⟨q, hq, hx⟩))⟩
        simpa only [Tree.run, he] using ok
    obtain ⟨q, hq⟩ := root
    have pay : cost q ≤ b := by
      obtain ⟨l, r, hp, _⟩ := hq ∅
      exact (Nat.le_add_right _ _).trans hp
    have lt : b - cost q < b :=
      Nat.sub_lt (lt_of_lt_of_le (positive q) pay) (positive q)
    refine .split (n := b - cost q) q (Nat.add_sub_of_le pay).le
      (ih _ lt _ ?_) (ih _ lt _ ?_)
    · intro F
      obtain ⟨l, r, hp, hw⟩ := hq F
      have hl : l.price cost ≤ b - cost q := by omega
      refine (exactBudget _ _ _ _ _).mpr ⟨l, hl, ?_⟩
      intro x hx
      simpa only [Tree.run, hx.1.2, Bool.false_eq_true, ↓reduceIte] using hw x hx.2 hx.1.1
    · intro F
      obtain ⟨l, r, hp, hw⟩ := hq F
      have hr : r.price cost ≤ b - cost q := by omega
      refine (exactBudget _ _ _ _ _).mpr ⟨r, hr, ?_⟩
      intro x hx
      simpa only [Tree.run, hx.1.2, ↓reduceIte] using hw x hx.2 hx.1.1

end EngineCoverage
