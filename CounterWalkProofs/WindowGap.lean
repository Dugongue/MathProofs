import Mathlib.Tactic.Ring

/- Inspiration — deckard -/

namespace WindowGap

structure Edge where
  dx : ℤ
  dy : ℤ
  xlo : -1 ≤ dx
  xhi : dx ≤ 1
  ylo : -1 ≤ dy
  yhi : dy ≤ 1

def Edge.fast (e : Edge) : Prop := e.dx = -1 ∧ e.dy = 1

/-- Endpoint tags, round count, two drop counts and fast count. -/
inductive Walk (L : ℤ) : ℤ → ℤ → ℤ → ℤ → ℤ → ℤ → Prop where
  | nil (p : ℤ) : Walk L p p 0 0 0 0
  | snoc {p q n x y k : ℤ} (w : Walk L p q n x y k) (r : ℤ) (e : Edge)
      (b : ℤ) (hb : (e.fast ∧ b = 1) ∨ (¬ e.fast ∧ b = 0)) :
      Walk L p r (n+1) (x + (2*L+1 - L*e.dx + q-r))
        (y + (2*L+1 - L*e.dy + q-r)) (k+b)

end WindowGap

open WindowGap

theorem Walk_fast_le {L p q n x y k : ℤ} (w : Walk L p q n x y k) : k ≤ n := by
  induction w with
  | nil => exact le_rfl
  | snoc w r e b hb ih => omega

theorem ordinary_score (e : Edge) (h : ¬ e.fast) : 2*e.dy - e.dx ≤ 2 := by
  have := e.xlo
  have := e.yhi
  unfold Edge.fast at h
  omega

theorem window_gap {L p q n x y k : ℤ} (hL : 6 ≤ L) (w : Walk L p q n x y k) :
    (3*x - 2*(2*n+x+y) ≤ -5*n + L*k + q-p) ∧
    (k = n → 3*x - 2*(2*n+x+y) = (L-5)*n + q-p) := by
  induction w with
  | nil => simp
  | @snoc q n x y k w r e b hb ih =>
    have hk := Walk_fast_le w
    have add : L*(k+b) = L*k + L*b := mul_add _ _ _
    have add' : (L-5)*(n+1) = (L-5)*n + (L-5) := by ring
    rcases hb with ⟨⟨hx, hy⟩, rfl⟩ | ⟨h, rfl⟩
    · rw [hx, hy, mul_neg_one, mul_one, add, mul_one, add']
      omega
    · have hl := Int.mul_le_mul_of_nonneg_left (ordinary_score e h) (by omega : 0 ≤ L)
      rw [mul_sub, mul_left_comm L 2, mul_comm L 2] at hl
      rw [add, mul_zero]
      omega
