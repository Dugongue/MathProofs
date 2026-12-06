import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

namespace MatrixCornerRates

theorem splitProduct {R : Type*} [CommRing R] (a b : R) :
    2 * (1 + a * b) = (a + b) ^ 2 + (1 - a ^ 2) + (1 - b ^ 2) := by
  ring

theorem splitWeightedSquare {R : Type*} [CommRing R] (t f : R) :
    t * (1 - t) * f ^ 2 =
      t * ((1 - t) * f) ^ 2 + (1 - t) * (t * f) ^ 2 := by
  ring

def lensPencil {R : Type*} [CommRing R] (a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1, a, b; a, 1, 0; b, 0, 1]

def lensTriangular {R : Type*} [CommRing R] (a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1, a, b; 0, 1, 0; 0, 0, 1]

def lensSchur {R : Type*} [CommRing R] (a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1, 0, 0; 0, 1 - a ^ 2, -(a * b); 0, -(a * b), 1 - b ^ 2]

theorem lensCongruence {R : Type*} [CommRing R] (a b : R) :
    lensPencil a b = (lensTriangular a b).transpose * lensSchur a b * lensTriangular a b := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [lensPencil, lensTriangular, lensSchur, Matrix.mul_apply, Fin.sum_univ_succ] <;>
    ring

def lensDifference {R : Type*} [CommRing R] (a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![2, -a, -b; -a, 2 - a ^ 2, -(a * b); -b, -(a * b), 2 - b ^ 2]

theorem lensShiftDifference {R : Type*} [CommRing R] (a b : R) :
    lensDifference a b = (3 : R) • (1 : Matrix (Fin 3) (Fin 3) R) -
      (lensTriangular a b).transpose * lensTriangular a b := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [lensDifference, lensTriangular, Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] <;>
    ring

#print axioms splitProduct
#print axioms splitWeightedSquare
#print axioms lensCongruence
#print axioms lensShiftDifference

end MatrixCornerRates
