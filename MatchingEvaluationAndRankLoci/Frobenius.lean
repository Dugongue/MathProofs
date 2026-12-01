namespace NormOrientation

def iter (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem odd_fixed {α : Type} (f : α → α) (x : α) (m : Nat)
    (period : iter f (2*m+1) x = x) (twice : f (f x) = x) : f x = x := by
  have odd : ∀ j : Nat, iter f (2*j+1) x = f x := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih =>
      have step : 2*(j+1)+1 = (2*j+1)+1+1 := by omega
      rw [step]
      change f (f (iter f (2*j+1) x)) = f x
      rw [ih, twice]
  exact (odd m).symm.trans period

end NormOrientation

