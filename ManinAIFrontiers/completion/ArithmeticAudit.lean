import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace RankTwoIntegerCompletion

def det (v w : ℤ × ℤ) : ℤ := v.1 * w.2 - v.2 * w.1

theorem rotatedDot (a b c d : ℤ) : det (a, b) (-d, c) = a * c + b * d := by
  simp [det]

theorem basisPreservesDet (a b c d x y z w : ℤ) (h : a * d - b * c = 1) :
    det (a * x + b * y, c * x + d * y) (a * z + b * w, c * z + d * w) =
      det (x, y) (z, w) := by
  unfold det
  dsimp
  linear_combination (x * w - y * z) * h

theorem crossingDetAtLeastTwo (a b c d : ℤ) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (hc : 1 ≤ c) (hd : 1 ≤ d) : 2 ≤ |det (a, b) (c, -d)| := by
  have had : 1 ≤ a * d := by
    simpa using (mul_le_mul ha hd (by omega : (0 : ℤ) ≤ 1) (by omega : 0 ≤ a))
  have hbc : 1 ≤ b * c := by
    simpa using (mul_le_mul hb hc (by omega : (0 : ℤ) ≤ 1) (by omega : 0 ≤ b))
  simp only [det, mul_neg]
  rw [abs_of_nonpos (by omega : -(a * d) - b * c ≤ 0)]
  omega

theorem earDeterminants (a b c d : ℤ) :
    det (a, b) (a + c, b + d) = det (a, b) (c, d) ∧
      det (a + c, b + d) (c, d) = det (a, b) (c, d) := by
  constructor <;> simp only [det] <;> ring

theorem normalizesColumn (a d r s : ℤ) :
    (a + (r + s) * d) - (a + r * d) = s * d := by
  ring

theorem centralizerSign (a b c d : ℤ) (hc : c = 0) (ha : a = d)
    (hdet : a * d - b * c = 1) : a = 1 ∨ a = -1 := by
  rw [hc, ← ha] at hdet
  have h : (a - 1) * (a + 1) = 0 := by
    linear_combination hdet
  rcases mul_eq_zero.mp h with h | h
  · exact Or.inl (by omega)
  · exact Or.inr (by omega)

#print axioms rotatedDot
#print axioms basisPreservesDet
#print axioms crossingDetAtLeastTwo
#print axioms earDeterminants
#print axioms normalizesColumn
#print axioms centralizerSign

end RankTwoIntegerCompletion
