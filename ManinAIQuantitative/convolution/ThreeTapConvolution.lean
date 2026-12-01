import Mathlib.Tactic.Ring

/-! The products on the right form an eleven-product convolution circuit. -/

theorem threeTapElevenProducts {R : Type*} [CommRing R]
    (a b c d e f g h i : R) :
    let p₀ := a * d
    let p₁ := b * e
    let p₂ := (a + b) * (d + e)
    let p₄ := (b - c) * (e - f)
    let p₅ := (a + b - c) * (d + e - f)
    let q₀ := c * i
    let q₁ := b * h
    let q₂ := (c + b) * (i + h)
    let q₄ := (b - a) * (h - g)
    let q₅ := (c + b - a) * (i + h - g)
    let s := (a - c) * (d - f + g - i)
    (a*d = p₀) ∧
    (a*e + b*d = -p₀ - p₁ + p₂) ∧
    (a*f + b*e + c*d = p₂ + p₄ - p₅) ∧
    (a*g + b*f + c*e = -p₀ + p₂ - p₅ - q₀ - q₁ + q₂ + q₄ - q₅ + s) ∧
    (a*h + b*g + c*f = -p₀ - p₁ + p₂ + p₄ - p₅ - q₀ + q₂ - q₅ + s) ∧
    (a*i + b*h + c*g = q₂ + q₄ - q₅) ∧
    (b*i + c*h = -q₀ - q₁ + q₂) ∧
    (c*i = q₀) := by
  dsimp
  repeat' apply And.intro
  all_goals ring

theorem threeTapSixOutputGateCount (g p₁ p₂ p₃ p₄ p₅ p₆ p₇ : Nat)
    (total : p₁ + p₂ + p₃ + p₄ + p₅ + p₆ + p₇ ≤ g)
    (h₁ : 6 ≤ p₁ + p₃ + p₅ + p₇)
    (h₂ : 6 ≤ p₂ + p₃ + p₆ + p₇)
    (h₃ : 6 ≤ p₁ + p₂ + p₅ + p₆)
    (h₄ : 6 ≤ p₄ + p₅ + p₆ + p₇)
    (h₅ : 6 ≤ p₁ + p₃ + p₄ + p₆)
    (h₆ : 6 ≤ p₂ + p₃ + p₄ + p₅)
    (h₇ : 6 ≤ p₁ + p₂ + p₄ + p₇) : 11 ≤ g := by
  omega

theorem threeTapSevenGateSaturation (p₁ p₂ p₃ p₄ p₅ p₆ p₇ : Nat)
    (total : p₁ + p₂ + p₃ + p₄ + p₅ + p₆ + p₇ ≤ 7)
    (h₁ : 4 ≤ p₁ + p₃ + p₅ + p₇)
    (h₂ : 4 ≤ p₂ + p₃ + p₆ + p₇)
    (h₃ : 4 ≤ p₁ + p₂ + p₅ + p₆)
    (h₄ : 4 ≤ p₄ + p₅ + p₆ + p₇)
    (h₅ : 4 ≤ p₁ + p₃ + p₄ + p₆)
    (h₆ : 4 ≤ p₂ + p₃ + p₄ + p₅)
    (h₇ : 4 ≤ p₁ + p₂ + p₄ + p₇) :
    p₇ = 1 ∧ p₁ + p₃ + p₅ + p₇ = 4 ∧
    p₄ + p₅ + p₆ + p₇ = 4 ∧ p₁ + p₂ + p₄ + p₇ = 4 := by
  omega

theorem convolutionSliceIntersection {R : Type*} [Ring R]
    (g₀ g₁ g₂ g₃ : R) (h₀ : g₀ = 0) (h₁ : g₀+g₁ = 0)
    (h₄ : g₂+g₃ = 0) (h₅ : g₃ = 0) :
    g₀ = 0 ∧ g₁ = 0 ∧ g₂ = 0 ∧ g₃ = 0 := by
  simp_all
