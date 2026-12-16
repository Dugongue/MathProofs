import Mathproof.Computability.EngineCoverage
import Init.Data.Rat.Lemmas

/-! A multiplicative certificate for adaptive interleavings of discounted tasks. -/

namespace DiscountProduct
open EngineCoverage

structure Game (S Q A : Type) where
  step : S → Q → Bool → S
  weight : Q → Rat
  reward : S → A → Rat
  nonneg : ∀ q, 0 ≤ weight q
  positive : ∀ s a, 0 ≤ reward s a

variable {S T Q R A B : Type}

def score (g : Game S Q A) (s : S) : Tree Q A → Rat
  | .stop a => g.reward s a
  | .ask q l r => g.weight q *
      (score g (g.step s q false) l + score g (g.step s q true) r)

def joint (g : Game S Q A) (h : Game T R B) : Game (S × T) (Q ⊕ R) (A × B) where
  step z q i := match q with
    | .inl x => (g.step z.1 x i, z.2)
    | .inr y => (z.1, h.step z.2 y i)
  weight := Sum.elim g.weight h.weight
  reward z a := g.reward z.1 a.1 * h.reward z.2 a.2
  nonneg q := by cases q with
                 | inl x => exact g.nonneg x
                 | inr y => exact h.nonneg y
  positive z a := Rat.mul_nonneg (g.positive _ _) (h.positive _ _)

structure Bound (g : Game S Q A) (v : S → Rat) : Prop where
  nonneg : ∀ s, 0 ≤ v s
  leaf : ∀ s a, g.reward s a ≤ v s
  ask : ∀ s q, g.weight q *
    (v (g.step s q false) + v (g.step s q true)) ≤ v s

theorem sound {g : Game S Q A} {v : S → Rat} (hv : Bound g v)
    (s : S) (t : Tree Q A) : score g s t ≤ v s := by
  induction t generalizing s with
  | stop a => exact hv.leaf s a
  | ask q l r il ir =>
    apply Rat.le_trans _ (hv.ask s q)
    apply Rat.mul_le_mul_of_nonneg_left _ (g.nonneg q)
    exact Rat.le_trans (Rat.add_le_add_right.mpr (il _)) (Rat.add_le_add_left.mpr (ir _))

theorem productBound {g : Game S Q A} {h : Game T R B}
    {v : S → Rat} {w : T → Rat} (hv : Bound g v) (hw : Bound h w) :
    Bound (joint g h) (fun z => v z.1 * w z.2) := by
  constructor
  · intro z
    exact Rat.mul_nonneg (hv.nonneg _) (hw.nonneg _)
  · intro z a
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (hv.leaf z.1 a.1) (h.positive z.2 a.2))
      (Rat.mul_le_mul_of_nonneg_left (hw.leaf z.2 a.2) (hv.nonneg z.1))
  · intro z q
    cases q with
    | inl x =>
      simp only [joint, Sum.elim, ← Rat.add_mul, ← Rat.mul_assoc]
      exact Rat.mul_le_mul_of_nonneg_right (hv.ask z.1 x) (hw.nonneg z.2)
    | inr y =>
      simp only [joint, Sum.elim, ← Rat.mul_add]
      rw [← Rat.mul_assoc, Rat.mul_comm (h.weight y), Rat.mul_assoc]
      exact Rat.mul_le_mul_of_nonneg_left (hw.ask z.2 y) (hv.nonneg z.1)

def tail (a : A) : Tree R B → Tree (Q ⊕ R) (A × B)
  | .stop b => .stop (a,b)
  | .ask q l r => .ask (.inr q) (tail a l) (tail a r)

def chain (u : Tree R B) : Tree Q A → Tree (Q ⊕ R) (A × B)
  | .stop a => tail a u
  | .ask q l r => .ask (.inl q) (chain u l) (chain u r)

theorem chainScore (g : Game S Q A) (h : Game T R B) (s : S) (t : T)
    (l : Tree Q A) (r : Tree R B) :
    score (joint g h) (s,t) (chain r l) = score g s l * score h t r := by
  induction l generalizing s with
  | stop a =>
    simp only [chain]
    induction r generalizing t with
    | stop b => rfl
    | ask q l r il ir =>
      simp only [tail, score]
      change h.weight q * (score (joint g h) (s,h.step t q false) (tail a l) +
        score (joint g h) (s,h.step t q true) (tail a r)) = _
      rw [il, ir, ← Rat.mul_add, ← Rat.mul_assoc, Rat.mul_comm (h.weight q), Rat.mul_assoc]
      rfl
  | ask q l m il im =>
    simp only [chain, score]
    change g.weight q * (score (joint g h) (g.step s q false,t) (chain r l) +
      score (joint g h) (g.step s q true,t) (chain r m)) = _
    rw [il, im, ← Rat.add_mul, Rat.mul_assoc]

theorem exactDiscount {S T Q R A B : Type}
    {g : Game S Q A} {h : Game T R B} {v : S → Rat} {w : T → Rat}
    (hv : Bound g v) (hw : Bound h w) (s : S) (t : T)
    (l : Tree Q A) (r : Tree R B)
    (hl : score g s l = v s) (hr : score h t r = w t) :
    score (joint g h) (s,t) (chain r l) = v s * w t ∧
    ∀ u : Tree (Q ⊕ R) (A × B), score (joint g h) (s,t) u ≤ v s * w t := by
  constructor
  · rw [chainScore, hl, hr]
  · exact sound (productBound hv hw) (s,t)

end DiscountProduct
