import Mathproof.Computability.EngineCoverage

/-!
# Moving free observations to the start of a finite strategy

For a given budget, charging more than the budget for each free question
forbids asking it in the residual tree.
-/

namespace UEFreeMenu
open EngineCoverage

def paid (price : Nat → Nat) (b q : Nat) :=
  if price q = 0 then b + 1 else price q

theorem scanFree {X A : Type} [Nonempty A] (read : Nat → X → Bool)
    (price : Nat → Nat) (good : X → A → Prop) (legal : X → Prop)
    (b : Nat) (qs : List Nat) (free : ∀ q ∈ qs, price q = 0)
    (localPlan : ∀ x, legal x → Feasible read price good
      (fun y => legal y ∧ ∀ q ∈ qs, read q x = read q y) b) :
    Feasible read price good legal b := by
  induction qs generalizing legal with
  | nil =>
    by_cases h : ∃ x, legal x
    · obtain ⟨x, hx⟩ := h
      simpa using localPlan x hx
    · obtain ⟨a⟩ := ‹Nonempty A›
      exact .finish a (fun x hx => False.elim (h ⟨x, hx⟩))
  | cons q qs ih =>
    have branch (d : Bool) :
        Feasible read price good (fun y => legal y ∧ read q y = d) b := by
      apply ih _ (fun r hr => free r (List.mem_cons_of_mem _ hr))
      intro x hx
      obtain ⟨t, ht, ok⟩ := (exactBudget _ _ _ _ _).mp (localPlan x hx.1)
      refine (exactBudget _ _ _ _ _).mpr ⟨t, ht, ?_⟩
      intro y hy
      apply ok y
      refine ⟨hy.1.1, ?_⟩
      intro r hr
      rcases List.mem_cons.mp hr with rfl | h
      · exact hx.2.trans hy.1.2.symm
      · exact hy.2 r h
    exact .split q (by simp [free q (by simp)]) (branch false) (branch true)

theorem specializeFree {X A : Type} (read : Nat → X → Bool)
    (price : Nat → Nat) (x : X) (b : Nat) (t : Tree Nat A) :
    ∃ u : Tree Nat A, u.price (paid price b) ≤ t.price price ∧
      ∀ y, (∀ q, q ≤ t.price id → price q = 0 → read q x = read q y) →
        u.run read y = t.run read y := by
  induction t with
  | stop a => exact ⟨.stop a, Nat.le_refl _, fun _ _ => rfl⟩
  | ask q l r ihl ihr =>
    obtain ⟨u, hu, su⟩ := ihl
    obtain ⟨v, hv, sv⟩ := ihr
    have same (y : X) (h : ∀ p, p ≤ (Tree.ask q l r).price id → price p = 0 →
            read p x = read p y) :
        u.run read y = l.run read y ∧ v.run read y = r.run read y := by
      exact ⟨su y (fun p hp => h p (Nat.le_trans hp (Nat.le_trans
        (Nat.le_max_left _ _) (Nat.le_add_left _ _)))),
        sv y (fun p hp => h p (Nat.le_trans hp (Nat.le_trans
        (Nat.le_max_right _ _) (Nat.le_add_left _ _))))⟩
    by_cases hq : price q = 0
    · cases hd : read q x with
      | false =>
        refine ⟨u, Nat.le_trans hu (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_add_left _ _)), ?_⟩
        intro y h
        have hy := (h q (Nat.le_add_right _ _) hq).symm.trans hd
        simpa [Tree.run, hy] using (same y h).1
      | true =>
        refine ⟨v, Nat.le_trans hv (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_add_left _ _)), ?_⟩
        intro y h
        have hy := (h q (Nat.le_add_right _ _) hq).symm.trans hd
        simpa [Tree.run, hy] using (same y h).2
    · refine ⟨.ask q u v, ?_, ?_⟩
      · simp only [Tree.price, paid, if_neg hq]
        exact Nat.add_le_add_left (Nat.max_le.mpr ⟨Nat.le_trans hu (Nat.le_max_left _ _),
          Nat.le_trans hv (Nat.le_max_right _ _)⟩) _
      · intro y h
        simp only [Tree.run, (same y h).1, (same y h).2]

theorem upfront {X A : Type} [Nonempty A] (read : Nat → X → Bool)
    (price : Nat → Nat) (good : X → A → Prop) (legal : X → Prop) (b : Nat) :
    Feasible read price good legal b ↔
    ∃ n : Nat, ∀ x, legal x → Feasible read (_root_.UEFreeMenu.paid price b) good
      (fun y => legal y ∧ ∀ q, q ≤ n → price q = 0 → read q x = read q y) b := by
  constructor
  · intro h
    obtain ⟨t, ht, ok⟩ := (exactBudget _ _ _ _ _).mp h
    refine ⟨t.price id, fun x _ => ?_⟩
    obtain ⟨u, hu, su⟩ := specializeFree read price x b t
    refine (exactBudget _ _ _ _ _).mpr ⟨u, Nat.le_trans hu ht, ?_⟩
    intro y hy
    rw [su y hy.2]
    exact ok y hy.1
  · rintro ⟨n, h⟩
    let qs := (List.range (n+1)).filter (fun q => price q == 0)
    refine scanFree read price good legal b qs (fun q hq =>
      eq_of_beq (List.mem_filter.mp hq).2) ?_
    intro x hx
    obtain ⟨u, hu, ok⟩ := (exactBudget _ _ _ _ _).mp (h x hx)
    have lower (v : Tree Nat A) : v.price price ≤ v.price (paid price b) := by
      induction v with
      | stop => exact Nat.le_refl _
      | ask q l r ihl ihr =>
        apply Nat.add_le_add _ (Nat.max_le.mpr ⟨Nat.le_trans ihl (Nat.le_max_left _ _),
          Nat.le_trans ihr (Nat.le_max_right _ _)⟩)
        unfold paid
        split
        · omega
        · exact Nat.le_refl _
    refine (exactBudget _ _ _ _ _).mpr ⟨u, Nat.le_trans (lower u) hu, ?_⟩
    intro y hy
    refine ok y ⟨hy.1, ?_⟩
    intro q hq hp
    exact hy.2 q (List.mem_filter.mpr ⟨List.mem_range.mpr (Nat.lt_succ_of_le hq), by simp [hp]⟩)

end UEFreeMenu
