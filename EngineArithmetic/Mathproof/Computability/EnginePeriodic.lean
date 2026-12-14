import Mathproof.Computability.EngineCoverage

/-! # Exact prices on images and periodic observations -/

namespace EnginePeriodic
open EngineCoverage

variable {X Y Q A : Type}

theorem run_image (read : Q → X → Bool) (view : Q → Y → Bool)
    (f : X → Y) (x : X) (same : ∀ q, read q x = view q (f x)) (t : Tree Q A) :
    t.run read x = t.run view (f x) := by
  induction t with
  | stop => rfl
  | ask q l r hl hr => simp only [Tree.run, same q, hl, hr]

/-- Intersect acceptable answers over all reachable members of each fiber. -/
theorem fiberBudget (read : Q → X → Bool) (view : Q → Y → Bool)
    (cost : Q → Nat) (good : X → A → Prop) (S : X → Prop) (b : Nat)
    (f : X → Y) (same : ∀ x, S x → ∀ q, read q x = view q (f x)) :
    Feasible read cost good S b ↔
    Feasible view cost (fun y a => ∀ x, S x → f x = y → good x a)
      (fun y => ∃ x, S x ∧ f x = y) b := by
  rw [exactBudget, exactBudget]
  constructor
  · rintro ⟨t, ht, ok⟩
    refine ⟨t, ht, ?_⟩
    intro y _ x hx he
    subst y
    rw [← run_image read view f x (same x hx) t]
    exact ok x hx
  · rintro ⟨t, ht, ok⟩
    refine ⟨t, ht, ?_⟩
    intro x hx
    rw [run_image read view f x (same x hx) t]
    exact ok (f x) ⟨x, hx, rfl⟩ x hx rfl

theorem residue (B n P : Nat) (h : B ≤ n) :
    n % P = (B + (n - B) % P) % P := by
  calc
    n % P = (B + (n - B)) % P := by rw [Nat.add_sub_of_le h]
    _ = (B + (n - B) % P) % P := by
      rw [Nat.add_mod B (n - B), Nat.add_mod B ((n - B) % P), Nat.mod_mod]

theorem periodicBudget {Q A : Type} (read : Q → Nat → Bool) (cost : Q → Nat)
    (good : Nat → A → Prop) (S : Nat → Prop) (B P b : Nat) (hp : 0 < P)
    (period : ∀ n m, B ≤ n → B ≤ m → n % P = m % P →
      (∀ q, read q n = read q m) ∧ (∀ a, good n a ↔ good m a)) :
    Feasible read cost good S b ↔
    Feasible read cost good
      (fun m => m < B + P ∧ ∃ n, S n ∧
        m = (if n < B then n else B + (n - B) % P)) b := by
  let f := fun n => if n < B then n else B + (n - B) % P
  have agree (n : Nat) :
      (∀ q, read q n = read q (f n)) ∧ (∀ a, good n a ↔ good (f n) a) := by
    by_cases hn : n < B
    · simp [f, hn]
    · simp only [f, if_neg hn]
      exact period n _ (Nat.le_of_not_lt hn) (Nat.le_add_right _ _)
        (residue B n P (Nat.le_of_not_lt hn))
  rw [exactBudget, exactBudget]
  constructor
  · rintro ⟨t, ht, ok⟩
    refine ⟨t, ht, ?_⟩
    rintro m ⟨_, n, hn, rfl⟩
    change good (f n) (t.run read (f n))
    rw [← run_image read read f n (agree n).1 t]
    exact ((agree n).2 _).mp (ok n hn)
  · rintro ⟨t, ht, ok⟩
    refine ⟨t, ht, ?_⟩
    intro n hn
    rw [run_image read read f n (agree n).1 t]
    apply ((agree n).2 _).mpr
    refine ok _ ⟨?_, n, hn, rfl⟩
    have := Nat.mod_lt (n - B) hp
    unfold f
    split <;> omega

end EnginePeriodic
