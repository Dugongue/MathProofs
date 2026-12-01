import Mathlib.Tactic.Ring

theorem fifteenProductThreeTap {R : Type*} [CommRing R]
    (a b c d e f g h i j k : R) :
    let p₀ := a*d
    let p₁ := (a-b)*(d-e)
    let p₂ := c*f
    let p₃ := (a-c)*(d-f)
    let p₄ := (b+c)*g
    let p₅ := (a-b-c)*(d-e-f+g)
    let p₆ := b*e
    let q₀ := c*k
    let q₁ := (c-b)*(k-j)
    let q₂ := a*i
    let q₃ := (c-a)*(k-i)
    let q₄ := (b+a)*h
    let q₅ := (c-b-a)*(k-j-i+h)
    let q₆ := b*j
    let s := b*(g-h)
    a*d = p₀ ∧
    a*e+b*d = p₀-p₁+p₆ ∧
    a*f+b*e+c*d = p₀+p₂-p₃+p₆ ∧
    a*g+b*f+c*e = p₀-p₁-p₃+p₄+p₅ ∧
    a*h+b*g+c*f = p₂+s+q₄ ∧
    a*i+b*h+c*g = p₄-s+q₂ ∧
    a*j+b*i+c*h = q₀-q₁-q₃+q₄+q₅ ∧
    a*k+b*j+c*i = q₀+q₂-q₃+q₆ ∧
    b*k+c*j = q₀-q₁+q₆ ∧
    c*k = q₀ := by
  dsimp
  repeat' apply And.intro
  all_goals ring

theorem fourteenGateSaturatedDirections (p₁ p₂ p₃ p₄ p₅ p₆ p₇ : Nat)
    (total : p₁+p₂+p₃+p₄+p₅+p₆+p₇ ≤ 14)
    (h₁ : 8 ≤ p₁+p₃+p₅+p₇)
    (h₂ : 8 ≤ p₂+p₃+p₆+p₇)
    (h₃ : 8 ≤ p₁+p₂+p₅+p₆)
    (h₄ : 8 ≤ p₄+p₅+p₆+p₇)
    (h₅ : 8 ≤ p₁+p₃+p₄+p₆)
    (h₆ : 8 ≤ p₂+p₃+p₄+p₅)
    (h₇ : 8 ≤ p₁+p₂+p₄+p₇) :
    p₁=2 ∧ p₂=2 ∧ p₃=2 ∧ p₄=2 ∧ p₅=2 ∧ p₆=2 ∧ p₇=2 := by
  omega
