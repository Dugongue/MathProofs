import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Four-site binary sharing by two trivalent copy tensors

Use the Euclidean wire price of OpenAI, *Euclidean geometry in the asymptotic
spectrum of tensors*, Introduction. A binary wire costs its length. The
independent wires of a graph tensor have additive prices. For a single shared
bit the planar formula gives half the hull perimeter. These formulas specify
the two costs compared here. We do not assume a spectral extension theorem.

This is the rectangular Steiner problem for the input graph. The three entries
in the conclusion cover all pairings of four leaves. Hubs may coincide.
-/

namespace TensorGeometry.Rectangle

/-- The local copy tensor on three legs. -/
def copy (i j k : Bool) : ℕ := if i = j ∧ j = k then 1 else 0

/-- Contraction over the shared leg of two local copy tensors. -/
def joined (i j k l : Bool) : ℕ :=
  copy i j false * copy false k l + copy i j true * copy true k l

noncomputable def wire (x y : ℝ) : ℝ := Real.sqrt (x ^ 2 + y ^ 2)

/-- The two hubs are at `(a,b)` and `(c,d)`. The signs of the displacement
components are chosen outward at each leaf. -/
noncomputable def columns (x y a b c d : ℝ) : ℝ :=
  wire (x - a) (y - b) + wire (x - a) (y + b) +
  wire (x + c) (y - d) + wire (x + c) (y + d) + wire (a - c) (b - d)

noncomputable def rows (x y a b c d : ℝ) : ℝ :=
  columns y x b a d c

noncomputable def diagonals (x y a b c d : ℝ) : ℝ :=
  wire (x - a) (y - b) + wire (x + a) (y + b) +
  wire (x - c) (y + d) + wire (x + c) (y - d) + wire (a - c) (b - d)

private lemma projection (x y : ℝ) : x + Real.sqrt 3 * y ≤ 2 * wire x y := by
  have hs : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hw : wire x y ^ 2 = x ^ 2 + y ^ 2 :=
    Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))
  have hi : (x + Real.sqrt 3 * y)^2 + (Real.sqrt 3 * x - y)^2 = (2 * wire x y)^2 := by
    linear_combination (x^2 + y^2) * hs - 4 * hw
  have hn : 0 ≤ wire x y := Real.sqrt_nonneg _
  nlinarith only [hi, sq_nonneg (Real.sqrt 3 * x - y), hn]

private lemma horizontal (x y : ℝ) : x ≤ wire x y := by
  have hw : wire x y ^ 2 = x ^ 2 + y ^ 2 :=
    Real.sq_sqrt (add_nonneg (sq_nonneg _) (sq_nonneg _))
  have hn : 0 ≤ wire x y := Real.sqrt_nonneg _
  nlinarith only [hw, sq_nonneg y, hn]

private lemma columnBound (x y a b c d : ℝ) :
    2*x + 2*Real.sqrt 3*y ≤ columns x y a b c d := by
  unfold columns
  linarith only [projection (x-a) (y-b), projection (x-a) (y+b),
    projection (x+c) (y-d), projection (x+c) (y+d), horizontal (a-c) (b-d)]

private lemma diagonalBound (x y a b c d : ℝ) :
    2*x + 2*Real.sqrt 3*y ≤ diagonals x y a b c d := by
  have hn : 0 ≤ wire (a-c) (b-d) := Real.sqrt_nonneg _
  unfold diagonals
  linarith only [projection (x-a) (y-b), projection (x+a) (y+b),
    projection (x-c) (y+d), projection (x+c) (y-d), hn]

/-- For half-width `x` and half-height `√3 h`, the minimum input wire price
is `2 x + 6 h`. It strictly exceeds the shared-bit half-perimeter price. -/
theorem optimal (x h : ℝ) (hh : 0 < h) (hx : Real.sqrt 3 * h ≤ x) :
    (∀ i j k l, joined i j k l = if i = j ∧ j = k ∧ k = l then 1 else 0) ∧
    columns x (Real.sqrt 3 * h) (x - h) 0 (h - x) 0 = 2*x + 6*h ∧
    2*x + 2*(Real.sqrt 3 * h) < 2*x + 6*h ∧
    ∀ a b c d, 2*x + 6*h ≤ columns x (Real.sqrt 3 * h) a b c d ∧
      2*x + 6*h ≤ rows x (Real.sqrt 3 * h) a b c d ∧
      2*x + 6*h ≤ diagonals x (Real.sqrt 3 * h) a b c d := by
  have hs : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h1 : 1 ≤ Real.sqrt 3 := by nlinarith [Real.sqrt_nonneg 3]
  have hx' : h ≤ x := by nlinarith
  have hid : 2*Real.sqrt 3*(Real.sqrt 3*h) = 6*h := by linear_combination 2*h*hs
  refine ⟨?_, ?_, ?_, ?_⟩
  · decide
  · have ha : wire h (Real.sqrt 3*h) = 2*h := by
      unfold wire
      rw [show h^2 + (Real.sqrt 3*h)^2 = (2*h)^2 by linear_combination h^2*hs]
      exact Real.sqrt_sq (by linarith)
    have hb : wire (2*(x-h)) 0 = 2*(x-h) := by
      unfold wire
      rw [zero_pow (by decide : 2 ≠ 0), add_zero, Real.sqrt_sq (by linarith)]
    unfold columns
    rw [show x - (x-h) = h by ring, show x + (h-x) = h by ring,
        show x-h-(h-x) = 2*(x-h) by ring, sub_zero, add_zero, sub_zero, ha, hb]
    ring
  · have h3 : Real.sqrt 3 < 3 := by nlinarith
    nlinarith
  · intro a b c d
    refine ⟨?_, ?_, ?_⟩
    · linarith only [columnBound x (Real.sqrt 3*h) a b c d, hid]
    · unfold rows
      linarith only [columnBound (Real.sqrt 3*h) x b a d c, hid,
        mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr hx)]
    · linarith only [diagonalBound x (Real.sqrt 3*h) a b c d, hid]

end TensorGeometry.Rectangle
