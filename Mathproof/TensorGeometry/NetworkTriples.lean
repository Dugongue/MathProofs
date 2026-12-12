import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Sharing one bit with two tripartite resources

Use the planar price formulas from OpenAI, *Euclidean geometry in the
asymptotic spectrum of tensors*, Introduction. A shared bit costs half the
perimeter of the convex hull. Thus three sites cost half the sum of the
three pair distances, including collinear or coincident sites.

Split the four corners of a rectangle into two pairs. Each pair shares
one bit with its own relay. Link the relays by a binary wire, and at each
relay contract its two labels against equality. We minimize the sum of
the two triangle prices and the wire length. These are explicit formulas,
so the proof needs no assertion about a spectral extension to other tensors.
-/

namespace TensorGeometry.Triples

def triple (i j u : Bool) : ℕ := if i = j ∧ j = u then 1 else 0

def term (i j k l u v : Bool) : ℕ :=
  triple i j u * (if u = v then 1 else 0) * triple k l v

def contract (i j k l : Bool) : ℕ :=
  term i j k l false false + term i j k l false true +
  term i j k l true false + term i j k l true true

noncomputable def len (x y : ℝ) : ℝ := Real.sqrt (x^2 + y^2)

/-- Half the terminal separation is `s`. The relay distances are `u` and `v`. -/
noncomputable def triangle (s u v : ℝ) : ℝ := s + (u+v)/2

noncomputable def columns (x y a b c d : ℝ) : ℝ :=
  triangle y (len (x-a) (y-b)) (len (x-a) (y+b)) +
  triangle y (len (x+c) (y-d)) (len (x+c) (y+d)) + len (a-c) (b-d)

noncomputable def rows (x y a b c d : ℝ) : ℝ :=
  columns y x b a d c

noncomputable def diagonals (x y a b c d : ℝ) : ℝ :=
  triangle (len x y) (len (x-a) (y-b)) (len (x+a) (y+b)) +
  triangle (len x y) (len (x-c) (y+d)) (len (x+c) (y-d)) + len (a-c) (b-d)

/-- A lower bound with an explicit penalty for separating the relays. -/
noncomputable def bound (x y a b c d : ℝ) : ℝ :=
  len x y * (2*y + 2*len x y) + (len x y - x) * len (a-c) (b-d)

private lemma nn (x y : ℝ) : 0 ≤ len x y := Real.sqrt_nonneg _

private lemma lensq (x y : ℝ) : len x y ^ 2 = x^2 + y^2 :=
  Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))

private lemma flip (x y : ℝ) : len y x = len x y := by
  unfold len
  rw [add_comm]

private lemma horiz (x y : ℝ) : x ≤ len x y := by
  nlinarith only [lensq x y, sq_nonneg y, nn x y]

private lemma project (x y u v : ℝ) :
    x*u + y*v ≤ len x y * len u v := by
  have hi : (x*u+y*v)^2 + (x*v-y*u)^2 = (len x y * len u v)^2 := by
    rw [mul_pow, lensq, lensq]
    ring
  nlinarith only [hi, sq_nonneg (x*v-y*u), mul_nonneg (nn x y) (nn u v)]

private lemma bound_columns (x y a b c d : ℝ) (hx : 0 ≤ x) :
    bound x y a b c d ≤ len x y * columns x y a b c d := by
  unfold bound columns triangle
  linarith only [project x y (x-a) (y-b), project x y (x-a) (y+b),
    project x y (x+c) (y-d), project x y (x+c) (y+d), lensq x y,
    mul_le_mul_of_nonneg_left (horiz (a-c) (b-d)) hx]

private lemma bound_rows (x y a b c d : ℝ) (hy : 0 ≤ y) (hx : y ≤ x) :
    bound x y a b c d ≤ len x y * rows x y a b c d := by
  have h := bound_columns y x b a d c hy
  unfold bound at h ⊢
  rw [flip x y, flip (a-c) (b-d)] at h
  unfold rows
  linarith only [h, mul_le_mul_of_nonneg_left hx (nn x y),
    mul_le_mul_of_nonneg_right hx (nn (a-c) (b-d))]

private lemma bound_diagonals (x y a b c d : ℝ) (hx : 0 ≤ x) :
    bound x y a b c d ≤ len x y * diagonals x y a b c d := by
  have hy : y ≤ len x y := by rw [← flip x y]; exact horiz y x
  unfold bound diagonals triangle
  linarith only [project x y (x-a) (y-b), project x y (x+a) (y+b),
    project x y (x-c) (y+d), project x y (x+c) (y-d), lensq x y,
    mul_nonneg hx (nn (a-c) (b-d)), mul_le_mul_of_nonneg_left hy (nn x y)]

/-- For sides `W ≥ H > 0`, the optimum equals `H + √(W² + H²)`.
It lies strictly between half the perimeter and `W + √3 H`. The last
three inequalities include a penalty with positive coefficient because
the half-diagonal exceeds the half-width. -/
theorem optimal (x y : ℝ) (hy : 0 < y) (hx : y ≤ x) :
    (∀ i j k l, contract i j k l = if i = j ∧ j = k ∧ k = l then 1 else 0) ∧
    columns x y 0 0 0 0 = 2*y + 2*len x y ∧
    2*x + 2*y < 2*y + 2*len x y ∧
    2*y + 2*len x y < 2*x + 2*Real.sqrt 3*y ∧
    ∀ a b c d, len x y * (2*y + 2*len x y) ≤ bound x y a b c d ∧
      bound x y a b c d ≤ len x y * columns x y a b c d ∧
      bound x y a b c d ≤ len x y * rows x y a b c d ∧
      bound x y a b c d ≤ len x y * diagonals x y a b c d := by
  have hx0 : 0 ≤ x := by linarith
  have hdiag : x < len x y := by
    nlinarith only [lensq x y, nn x y, sq_pos_of_pos hy]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · decide
  · have h0 : len 0 0 = 0 := by simp [len]
    unfold columns triangle
    simp only [sub_zero, add_zero, h0]
    ring
  · linarith
  · have hr : 3/2 < Real.sqrt 3 := by
      nlinarith [Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num), Real.sqrt_nonneg 3]
    have hu : len x y < x + y/2 := by
      nlinarith [lensq x y, mul_le_mul_of_nonneg_left hx hy.le]
    linarith only [hu, mul_lt_mul_of_pos_right hr hy]
  · intro a b c d
    refine ⟨?_, bound_columns x y a b c d hx0, bound_rows x y a b c d hy.le hx,
      bound_diagonals x y a b c d hx0⟩
    exact le_add_of_nonneg_right (mul_nonneg (sub_nonneg.mpr hdiag.le) (nn _ _))

end TensorGeometry.Triples
