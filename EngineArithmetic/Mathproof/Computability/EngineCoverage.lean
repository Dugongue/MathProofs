import Init

/-!
# When observations suffice for a uniform answer

A task specifies which outputs are valid in each possible world.
A question reveals a bit. The budget is the largest total price of a branch.
-/

namespace EngineCoverage

inductive Tree (Q A : Type) where
  | stop (a : A)
  | ask (q : Q) (lo hi : Tree Q A)

variable {Q X A : Type}

def Tree.run (read : Q → X → Bool) (x : X) : Tree Q A → A
  | .stop a => a
  | .ask q l r => if read q x then r.run read x else l.run read x

def Tree.price (cost : Q → Nat) : Tree Q A → Nat
  | .stop _ => 0
  | .ask q l r => cost q + max (l.price cost) (r.price cost)

inductive Feasible (read : Q → X → Bool) (cost : Q → Nat) (good : X → A → Prop) :
    (X → Prop) → Nat → Prop where
  | finish {S : X → Prop} {b : Nat} (a : A) (h : ∀ x, S x → good x a) :
      Feasible read cost good S b
  | split {S : X → Prop} {b n : Nat} (q : Q) (pay : cost q + n ≤ b)
      (l : Feasible read cost good (fun x => S x ∧ read q x = false) n)
      (r : Feasible read cost good (fun x => S x ∧ read q x = true) n) :
      Feasible read cost good S b

theorem exactBudget {Q X A : Type} (read : Q → X → Bool) (cost : Q → Nat)
    (good : X → A → Prop) (S : X → Prop) (b : Nat) :
    Feasible read cost good S b ↔
    ∃ t : Tree Q A, t.price cost ≤ b ∧ ∀ x, S x → good x (t.run read x) := by
  constructor
  · intro h
    induction h with
    | finish a h => exact ⟨.stop a, Nat.zero_le _, h⟩
    | split q pay _ _ ihl ihr =>
      obtain ⟨l, hl, pl⟩ := ihl
      obtain ⟨r, hr, pr⟩ := ihr
      refine ⟨.ask q l r, Nat.le_trans (Nat.add_le_add_left (Nat.max_le.mpr ⟨hl, hr⟩) _) pay, ?_⟩
      intro x hx
      cases he : read q x with
      | false => simpa only [Tree.run, he, Bool.false_eq_true, ↓reduceIte] using pl x ⟨hx, he⟩
      | true => simpa only [Tree.run, he, ↓reduceIte] using pr x ⟨hx, he⟩
  · rintro ⟨t, hp, hw⟩
    induction t generalizing S b with
    | stop a => exact .finish a hw
    | ask q l r ihl ihr =>
      refine .split (n := max (l.price cost) (r.price cost)) q hp
        (ihl _ _ (Nat.le_max_left _ _) ?_) (ihr _ _ (Nat.le_max_right _ _) ?_)
      · intro x hx
        simpa only [Tree.run, hx.2, Bool.false_eq_true, ↓reduceIte] using hw x hx.1
      · intro x hx
        simpa only [Tree.run, hx.2, ↓reduceIte] using hw x hx.1

theorem indistinguishable (read : Q → X → Bool) (x y : X)
    (agree : ∀ q, read q x = read q y) (t : Tree Q A) :
    t.run read x = t.run read y := by
  induction t with
  | stop => rfl
  | ask q l r ihl ihr => simp only [Tree.run, agree q, ihl, ihr]

theorem scan [Nonempty A] (read : Q → X → Bool) (cost : Q → Nat)
    (good : X → A → Prop) (S : X → Prop) (qs : List Q)
    (h : ∀ x, S x → ∃ a, ∀ y, S y → (∀ q ∈ qs, read q x = read q y) → good y a) :
    Feasible read cost good S (qs.map cost).sum := by
  induction qs generalizing S with
  | nil =>
    by_cases hs : ∃ x, S x
    · obtain ⟨x, hx⟩ := hs
      obtain ⟨a, ha⟩ := h x hx
      exact .finish a (fun y hy => ha y hy (by simp))
    · obtain ⟨a⟩ := ‹Nonempty A›
      exact .finish a (fun x hx => False.elim (hs ⟨x, hx⟩))
  | cons q qs ih =>
    refine .split (n := (qs.map cost).sum) q (by simp) (ih _ ?_) (ih _ ?_)
    all_goals
      intro x hx
      obtain ⟨a, ha⟩ := h x hx.1
      refine ⟨a, fun y hy he => ha y hy.1 ?_⟩
      intro p hp
      rcases List.mem_cons.mp hp with hq | hrest
      · subst p
        exact hx.2.trans hy.2.symm
      · exact he p hrest

theorem coverage {Q X A : Type} [Nonempty A] (read : Q → X → Bool) (cost : Q → Nat)
    (good : X → A → Prop) (S : X → Prop) (qs : List Q) (allQ : ∀ q, q ∈ qs) :
    (∃ b, Feasible read cost good S b) ↔
    (∀ x, S x → ∃ a, ∀ y, S y → (∀ q, read q x = read q y) → good y a) := by
  constructor
  · rintro ⟨b, hb⟩ x _
    obtain ⟨t, _, ht⟩ := (exactBudget read cost good S b).mp hb
    refine ⟨t.run read x, fun y hy he => ?_⟩
    rw [indistinguishable read x y he t]
    exact ht y hy
  · intro h
    refine ⟨_, scan read cost good S qs ?_⟩
    intro x hx
    obtain ⟨a, ha⟩ := h x hx
    exact ⟨a, fun y hy he => ha y hy (fun q => he q (allQ q))⟩

end EngineCoverage
