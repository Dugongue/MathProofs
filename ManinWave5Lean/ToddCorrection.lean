import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# Todd correction on the Manin marked surface and curve

The degree-one and degree-two Todd polynomials come from Google DeepMind,
Formal Papers, `PaperLib/AlgebraicGeometry/RiemannRoch/ToddPolynomial.lean`
at 91adefe6461210c45db016e24d90cbff62062886, Apache License 2.0.

This file formalizes the algebra after the projection formula. It uses no
geometric axioms. The ambient cohomology ring is a parameter, and the class
relations from Chapter 6, Theorem 3 are explicit hypotheses.
-/

namespace ManinWave5

variable {A : Type*} [CommRing A] [Algebra ℚ A]

def toddPoly1 (c1 : A) : A := (1 / 2 : ℚ) • c1

def toddPoly2 (c1 c2 : A) : A := (1 / 12 : ℚ) • (c1 ^ 2 + c2)

/-- This is the Todd multiplier restricted to the classes supported on the marked surface. -/
def surfaceTodd (h : A) (a s : ℚ) : A :=
  1 + toddPoly1 (a • h) + toddPoly2 (a • h) (((a ^ 2 + s) / 2) • (h * h))

private theorem surfaceTodd_eq (h : A) (a s : ℚ) :
    surfaceTodd h a s = 1 + (a / 2) • h + ((3 * a ^ 2 + s) / 24) • (h * h) := by
  unfold surfaceTodd toddPoly1 toddPoly2
  simp only [pow_two, Algebra.smul_mul_assoc, Algebra.mul_smul_comm]
  module

/-- Apply the degree-two inverse Todd correction to the pushed-forward Chern character.
The three supplied classes are the surface, conic and point classes. -/
theorem surface_pushforward_todd (h surface conic point : A) (a s d r e chi : ℚ)
    (hs : h * surface = (d / 2) • conic) (hc : h * conic = (2 : ℚ) • point)
    (hp : h * point = 0) :
    surfaceTodd h a s *
      (r • surface + ((e - a / 2 * r * d) / 2) • conic +
        (chi - a / 2 * e + ((3 * a ^ 2 - s) / 24) * r * d) • point) =
      r • surface + (e / 2) • conic + chi • point := by
  rw [surfaceTodd_eq]
  simp only [add_mul, mul_add, one_mul, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
    mul_assoc, hs, hc, hp, smul_smul, smul_zero, mul_zero, add_zero]
  module

/-- The Todd-corrected expression is unique on the span of the three classes.
Apply this to top-degree-supported classes without assuming the entire ambient class `h` is nilpotent
of index three. -/
theorem surface_todd_cancel (h z z' : A) (a s : ℚ)
    (hz : h * (h * (h * z)) = 0) (hz' : h * (h * (h * z')) = 0)
    (he : surfaceTodd h a s * z = surfaceTodd h a s * z') : z = z' := by
  rw [surfaceTodd_eq] at he
  let invTodd := (1 : A) - (a / 2) • h + ((3 * a ^ 2 - s) / 24) • (h * h)
  have cancel (y : A) (hy : h * (h * (h * y)) = 0) :
      invTodd * ((1 + (a / 2) • h + ((3 * a ^ 2 + s) / 24) • (h * h)) * y) = y := by
    dsimp only [invTodd]
    simp only [mul_add, add_mul, sub_mul, one_mul,
      Algebra.smul_mul_assoc, Algebra.mul_smul_comm, mul_assoc, hy, mul_zero,
      smul_zero, add_zero, sub_zero]
    module
  exact (cancel z hz).symm.trans ((congrArg (invTodd * ·) he).trans (cancel z' hz'))

/-- The cohomological GRR equation determines all three surface coefficients uniquely
on classes annihilated by the cube of the polarization. -/
theorem surface_todd_iff (h surface conic point z : A) (a s d r e chi : ℚ)
    (hs : h * surface = (d / 2) • conic) (hc : h * conic = (2 : ℚ) • point)
    (hp : h * point = 0) (hz : h * (h * (h * z)) = 0) :
    surfaceTodd h a s * z = r • surface + (e / 2) • conic + chi • point ↔
      z = r • surface + ((e - a / 2 * r * d) / 2) • conic +
        (chi - a / 2 * e + ((3 * a ^ 2 - s) / 24) * r * d) • point := by
  refine ⟨fun hEq => ?_, fun hEq => ?_⟩
  · apply surface_todd_cancel h _ _ a s hz
    · simp only [mul_add, Algebra.mul_smul_comm, hs, hc, hp, smul_zero, add_zero]
    · rw [hEq, surface_pushforward_todd h surface conic point a s d r e chi hs hc hp]
  · rw [hEq, surface_pushforward_todd h surface conic point a s d r e chi hs hc hp]

/-- On the elliptic apex curve, the correction changes only the point coefficient. -/
theorem curve_pushforward_todd (h line point : A) (a d r chi : ℚ)
    (hl : h * line = point) (hp : h * point = 0) :
    (1 + toddPoly1 (a • h)) * ((r * d) • line + (chi - a / 2 * r * d) • point) =
      (r * d) • line + chi • point := by
  simp only [toddPoly1, add_mul, mul_add, one_mul, Algebra.smul_mul_assoc,
    Algebra.mul_smul_comm, hl, hp, smul_smul, smul_zero, add_zero]
  module

end ManinWave5

#print axioms ManinWave5.surface_pushforward_todd
#print axioms ManinWave5.surface_todd_cancel
#print axioms ManinWave5.surface_todd_iff
#print axioms ManinWave5.curve_pushforward_todd
