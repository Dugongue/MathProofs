import Mathproof.Computability.EngineCoverage
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! A finite test bound for adaptive strategies from common-answer tests. -/

namespace EngineCoverage

/-- The local test size obeys a weighted recurrence. The initial size is the
Helly bound for a constant answer. No topology on worlds or answers is needed. -/
theorem adaptiveHelly {Q X A : Type} (menu : Finset Q) (allQ : ∀ q, q ∈ menu)
    (read : Q → X → Bool) (cost : Q → Nat) (positive : ∀ q, 0 < cost q)
    (good : X → A → Prop) (h : Nat)
    (base : ∀ R : X → Prop,
      (∀ F : Finset X, F.card ≤ h → ∃ a, ∀ x, (R x ∧ x ∈ F) → good x a) →
      ∃ a, ∀ x, R x → good x a)
    (B : Nat → Nat) (start : ∀ b, h ≤ B b)
    (step : ∀ b, (∑ q ∈ menu, if cost q ≤ b then B (b - cost q) else 0) ≤ B b)
    (S : X → Prop) (b : Nat) :
    EngineCoverage.Feasible read cost good S b ↔
    ∀ F : Finset X, F.card ≤ B b →
      EngineCoverage.Feasible read cost good (fun x => S x ∧ x ∈ F) b := by
  classical
  constructor
  · intro ok F _
    obtain ⟨t, ht, hw⟩ := (exactBudget _ _ _ _ _).mp ok
    exact (exactBudget _ _ _ _ _).mpr ⟨t, ht, fun x hx => hw x hx.1⟩
  induction b using Nat.strongRecOn generalizing S with
  | ind b ih =>
    intro test
    by_cases can : ∃ q, cost q ≤ b
    · obtain ⟨p, hp⟩ := can
      by_contra fail
      let works := fun (q : Q) (F : Finset X) =>
        ∃ l r : Tree Q A, cost q + max (l.price cost) (r.price cost) ≤ b ∧
          ∀ x, (S x ∧ x ∈ F) → good x ((Tree.ask q l r).run read x)
      have blocks : ∀ q, ∃ F : Finset X,
          F.card ≤ (if cost q ≤ b then B (b - cost q) else 0) ∧ ¬ works q F := by
        intro q
        by_cases pay : cost q ≤ b
        · rw [if_pos pay]
          by_contra hno
          have localTrees : ∀ F : Finset X, F.card ≤ B (b - cost q) → works q F := by
            intro F hf
            by_contra no
            exact hno ⟨F, hf, no⟩
          have lt : b - cost q < b :=
            Nat.sub_lt (lt_of_lt_of_le (positive q) pay) (positive q)
          apply fail
          refine .split (n := b - cost q) q (Nat.add_sub_of_le pay).le
            (ih _ lt _ ?_) (ih _ lt _ ?_)
          · intro F hf
            obtain ⟨l, r, hlr, hw⟩ := localTrees F hf
            have hl : l.price cost ≤ b - cost q := by omega
            refine (exactBudget _ _ _ _ _).mpr ⟨l, hl, ?_⟩
            intro x hx
            simpa only [Tree.run, hx.1.2, Bool.false_eq_true, ↓reduceIte] using
              hw x ⟨hx.1.1, hx.2⟩
          · intro F hf
            obtain ⟨l, r, hlr, hw⟩ := localTrees F hf
            have hr : r.price cost ≤ b - cost q := by omega
            refine (exactBudget _ _ _ _ _).mpr ⟨r, hr, ?_⟩
            intro x hx
            simpa only [Tree.run, hx.1.2, ↓reduceIte] using hw x ⟨hx.1.1, hx.2⟩
        · refine ⟨∅, by simp, ?_⟩
          rintro ⟨l, r, hlr, _⟩
          exact pay ((Nat.le_add_right _ _).trans hlr)
      choose F size bad using blocks
      have bound : (menu.biUnion F).card ≤ B b :=
        Finset.card_biUnion_le.trans ((Finset.sum_le_sum (fun q _ => size q)).trans (step b))
      obtain ⟨tree, cheap, valid⟩ := (exactBudget _ _ _ _ _).mp (test _ bound)
      have inside : ∀ q x, x ∈ F q → x ∈ menu.biUnion F :=
        fun q x hx => Finset.mem_biUnion.mpr ⟨q, allQ q, hx⟩
      cases tree with
      | stop a =>
        refine bad p ⟨.stop a, .stop a, by simpa [Tree.price] using hp, ?_⟩
        intro x hx
        simpa [Tree.run] using valid x ⟨hx.1, inside p x hx.2⟩
      | ask q l r =>
        exact bad q ⟨l, r, cheap, fun x hx => valid x ⟨hx.1, inside q x hx.2⟩⟩
    · have fixed : ∃ a, ∀ x, S x → good x a := by
        apply base S
        intro F hf
        obtain ⟨tree, cheap, valid⟩ := (exactBudget _ _ _ _ _).mp (test F (hf.trans (start b)))
        cases tree with
        | stop a => exact ⟨a, valid⟩
        | ask q l r => exact False.elim (can ⟨q, (Nat.le_add_right _ _).trans cheap⟩)
      obtain ⟨a, ha⟩ := fixed
      exact .finish a ha

/-- With a finite answer menu one may take a completely explicit bound. -/
theorem finiteAdaptiveTest {Q X A : Type} (menu : Finset Q) (allQ : ∀ q, q ∈ menu)
    (answers : Finset A) (allA : ∀ a, a ∈ answers)
    (read : Q → X → Bool) (cost : Q → Nat) (positive : ∀ q, 0 < cost q)
    (good : X → A → Prop) (S : X → Prop) (b : Nat) :
    EngineCoverage.Feasible read cost good S b ↔
    ∀ F : Finset X, F.card ≤ answers.card * max 1 menu.card ^ b →
      EngineCoverage.Feasible read cost good (fun x => S x ∧ x ∈ F) b := by
  classical
  let m := max 1 menu.card
  have hm : 1 ≤ m := le_max_left _ _
  refine adaptiveHelly menu allQ read cost positive good answers.card ?_
    (fun n => answers.card * m ^ n) ?_ ?_ S b
  · intro R test
    by_contra no
    have bad : ∀ a, ∃ x, R x ∧ ¬ good x a := by
      intro a
      by_contra none
      apply no
      refine ⟨a, ?_⟩
      intro x hx
      by_contra ng
      exact none ⟨x, hx, ng⟩
    choose x fail using bad
    obtain ⟨a, ok⟩ := test (answers.image x) Finset.card_image_le
    exact (fail a).2 (ok (x a) ⟨(fail a).1, Finset.mem_image_of_mem x (allA a)⟩)
  · intro n
    exact Nat.le_mul_of_pos_right _ (Nat.pow_pos hm)
  · intro n
    cases n with
    | zero =>
      have off : ∀ q, ¬ cost q ≤ 0 := fun q => Nat.not_le.mpr (positive q)
      simp [off]
    | succ n =>
      calc
        _ ≤ ∑ _q ∈ menu, answers.card * m ^ n := by
          apply Finset.sum_le_sum
          intro q _
          split
          · exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right hm (by have := positive q; omega))
          · exact Nat.zero_le _
        _ = menu.card * (answers.card * m ^ n) := by simp
        _ ≤ m * (answers.card * m ^ n) := Nat.mul_le_mul_right _ (le_max_right _ _)
        _ = answers.card * m ^ (n + 1) := by rw [Nat.mul_comm m, pow_succ, Nat.mul_assoc]

end EngineCoverage
