import Mathlib.Tactic.Ring

namespace RankTwoAlgebraFallout

def omega4 {R : Type*} [CommRing R]
    (a b c d e f g h : R) : R := a * g + b * h - c * e - d * f

theorem dualSubspaces {R : Type*} [CommRing R] (a b c p q r : R) :
    omega4 a b 0 c 0 (-r) p q = a * p + b * q + c * r := by
  unfold omega4
  ring

theorem skewPair {R : Type*} [CommRing R] (a b c d e f g h : R) :
    omega4 a b c d e f g h = -omega4 e f g h a b c d := by
  unfold omega4
  ring

theorem anchorCoordinates {R : Type*} [CommRing R] (a b c d : R) :
    (omega4 1 0 0 0 a b c d, omega4 0 1 0 0 a b c d,
        omega4 0 0 1 0 a b c d, omega4 0 0 0 1 a b c d) = (c, d, -a, -b) := by
  simp [omega4]

def quadraticNorm (t n a b : ℤ) : ℤ := a ^ 2 + t * a * b + n * b ^ 2

theorem quadraticNormMul (t n a b c d : ℤ) :
    quadraticNorm t n (a * c - n * b * d) (a * d + b * c + t * b * d) =
      quadraticNorm t n a b * quadraticNorm t n c d := by
  unfold quadraticNorm
  ring

theorem quadraticConjugate (t n a b : ℤ) :
    (a * (a + t * b) - n * b * (-b), a * (-b) + b * (a + t * b) + t * b * (-b)) =
      (quadraticNorm t n a b, 0) := by
  simp only [Prod.mk.injEq]
  unfold quadraticNorm
  constructor <;> ring

theorem symmetricPairAsDet {R : Type*} [CommRing R] (a b c x y u v : R) :
    x * (a * u + b * v) - y * (-(b * u + c * v)) =
      x * (a * u + b * v) + y * (b * u + c * v) := by
  ring

theorem symmetricTwistSquare {R : Type*} [CommRing R] (a b c : R) :
    ((-b) * (-b) + (-c) * a, (-b) * (-c) + (-c) * b,
      a * (-b) + b * a, a * (-c) + b * b) =
    (-(a * c - b * b), 0, 0, -(a * c - b * b)) := by
  simp only [Prod.mk.injEq]
  constructor
  · ring
  · constructor
    · ring
    · constructor <;> ring

#print axioms dualSubspaces
#print axioms skewPair
#print axioms anchorCoordinates
#print axioms quadraticNormMul
#print axioms quadraticConjugate
#print axioms symmetricPairAsDet
#print axioms symmetricTwistSquare

end RankTwoAlgebraFallout
