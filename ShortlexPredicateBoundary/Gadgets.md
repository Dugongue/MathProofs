# Seven lemmas for shortlex canonization

The Lean code below proves the two NAE identities, the first-change and weight-gap lemmas, the ternary equality and clause simulations, and the closed-chain identity.

~~~lean
import Lean

namespace ShortlexBoundary

def nae (a b c : Bool) : Bool := !((a == b) && (b == c))

theorem relative_or (a b z : Bool) :
    (nae (!a) z false = true ∧ nae (!b) z false = true ∧
      nae a b (!z) = true) ↔ z = (a || b) := by
  cases a <;> cases b <;> cases z <;> decide

theorem self_dual_test (a b c : Bool) : nae (!a) (!b) (!c) = nae a b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem first_change_pin (f : Nat → Bool) (t w : Nat)
    (hle : w ≤ t) (hfirst : ∀ i < t, f i = f 0)
    (hchange : f t ≠ f 0) : f w = f t ↔ w = t := by
  constructor
  · intro h
    by_cases e : w = t
    · exact e
    · exact False.elim (hchange (h.symm.trans (hfirst w (by omega))))
  · rintro rfl
    rfl

theorem gap_restriction (f : Nat → Bool) (a d w : Nat) (b : Bool)
    (hw : w ≤ d) (hl : f a = b) (hr : f (a + d) = b)
    (hgap : ∀ j, 0 < j → j < d → f (a + j) ≠ b) :
    f (a + w) = b ↔ w = 0 ∨ w = d := by
  constructor
  · intro h
    by_cases h0 : w = 0
    · exact Or.inl h0
    · right
      by_cases hd : w = d
      · exact hd
      · exact False.elim (hgap w (by omega) (by omega) h)
  · rintro (rfl | rfl)
    · simpa using hl
    · exact hr

end ShortlexBoundary

namespace ShortlexBoundary

def row (mask : Nat) (x y z : Bool) : Bool :=
  mask.testBit (x.toNat + 2 * y.toNat + 4 * z.toNat)

theorem triangle_fanout (x y z : Bool) :
    (∃ i j k : Bool, row 0x19 x i j = true ∧ row 0x46 y j k = true ∧
      row 0x64 z k i = true) ↔ (x = y ∧ y = z) := by
  cases x <;> cases y <;> cases z <;> decide

theorem clause_from_complement (a b c : Bool) :
    (∃ u v : Bool, row 0x19 a u true = false ∧ row 0x19 b v true = false ∧
      row 0x19 u v c = false) ↔ (a || b || c) = true := by
  cases a <;> cases b <;> cases c <;> decide

theorem closed_chain_constant (s : Nat → Nat) (n : Nat)
    (up : ∀ i, i < n → s i ≤ s (i+1)) (closed : s n = s 0) :
    ∀ i, i ≤ n → s i = s 0 := by
  have ordered : ∀ j, j ≤ n → ∀ i, i ≤ j → s i ≤ s j := by
    intro j
    induction j with
    | zero =>
      intro hj i hi
      have e : i = 0 := by omega
      subst i
      exact Nat.le_refl _
    | succ j ih =>
      intro hj i hi
      by_cases e : i = j+1
      · subst i
        exact Nat.le_refl _
      · exact Nat.le_trans (ih (by omega) i (by omega)) (up j (by omega))
  intro i hi
  exact Nat.le_antisymm (closed ▸ ordered n (Nat.le_refl _) i hi)
    (ordered i hi 0 (Nat.zero_le _))

end ShortlexBoundary



~~~
