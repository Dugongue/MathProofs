import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Ring

namespace TorusTraceJets

variable {R : Type*} [CommRing R]

def commutatorBlock (e a b : R) : Matrix (Fin 2) (Fin 2) R :=
  !![1, e*a; 0, 1] * !![1, 0; e*b, 1] *
  !![1, -(e*a); 0, 1] * !![1, 0; -(e*b), 1]

def diagonalJet (e z : R) : Matrix (Fin 2) (Fin 2) R :=
  !![1 + e^2*z, 0; 0, 1 - e^2*z]

theorem commutatorBlock_eq (e a b : R) (he : e^3 = 0) :
    commutatorBlock e a b = diagonalJet e (a*b) := by
  have h4 : e^4 = 0 := by rw [show (4:ℕ) = 3+1 by decide, pow_succ, he, zero_mul]
  simp only [commutatorBlock, diagonalJet, Matrix.mul_fin_two]
  congr 1 <;> ext i <;> fin_cases i <;> simp <;> ring_nf <;> simp [he,h4]

theorem diagonalJet_mul (e x y : R) (he : e^3 = 0) :
    diagonalJet e x * diagonalJet e y = diagonalJet e (x+y) := by
  have h4 : e^4 = 0 := by rw [show (4:ℕ) = 3+1 by decide, pow_succ, he, zero_mul]
  simp only [diagonalJet, Matrix.mul_fin_two]
  congr 1 <;> ext i <;> fin_cases i <;> simp <;> ring_nf <;> simp [h4]

def blockProduct (e : R) : List (R × R) → Matrix (Fin 2) (Fin 2) R
  | [] => diagonalJet e 0
  | (a,b) :: rest => commutatorBlock e a b * blockProduct e rest

def pairing (pairs : List (R × R)) : R := (pairs.map (fun p => p.1*p.2)).sum

theorem blockProduct_eq (e : R) (he : e^3 = 0) (pairs : List (R × R)) :
    blockProduct e pairs = diagonalJet e (pairing pairs) := by
  induction pairs with
  | nil => rfl
  | cons p rest ih =>
    rcases p with ⟨a,b⟩
    simpa [blockProduct, commutatorBlock_eq e a b he, ih, diagonalJet_mul e _ _ he, pairing]

def observedMatrix (e : R) (pairs : List (R × R)) : Matrix (Fin 2) (Fin 2) R :=
  !![2,1;1,1] * blockProduct e pairs

theorem squaredTrace_pairing (e : R) (he : e^3 = 0) (pairs : List (R × R)) :
    ((observedMatrix e pairs) 0 0 + (observedMatrix e pairs) 1 1)^2 =
      9 + 6 * e^2 * pairing pairs := by
  have h4 : e^4 = 0 := by rw [show (4:ℕ) = 3+1 by decide, pow_succ, he, zero_mul]
  simp [observedMatrix, blockProduct_eq e he, diagonalJet, Matrix.mul_fin_two]
  ring_nf
  simp [h4]

end TorusTraceJets
