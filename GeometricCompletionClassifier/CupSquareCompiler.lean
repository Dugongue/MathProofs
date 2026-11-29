import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Fin

namespace CupSquareCompiler

open scoped BigOperators

structure Term (n : ℕ) where
  left : Fin n
  right : Fin n
  marker : Fin n
  weight : ℤ

abbrev Axis (n : ℕ) := Fin n → ℤ

def evaluate {n m : ℕ} (rows : Fin m → Term n) (x y z : Axis n) : ℤ :=
  ∑ k, (rows k).weight * x (rows k).left * y (rows k).right * z (rows k).marker

def squareTest {n m : ℕ} (rows : Fin m → Term n) (x y z a b c : Axis n) : ℤ :=
  2 * (evaluate rows a y z + evaluate rows x b z + evaluate rows x y c)

theorem square_iff_bilinear {n m : ℕ} (rows : Fin m → Term n) (target : Axis n → ℤ) :
    (∃ x y z, ∀ a b c, squareTest rows x y z a b c = target c) ↔
    (∃ x y, ∀ c, 2 * evaluate rows x y c = target c) := by
  constructor
  · rintro ⟨x, y, z, h⟩
    refine ⟨x, y, fun c => ?_⟩
    simpa [squareTest, evaluate] using h (fun _ => 0) (fun _ => 0) c
  · rintro ⟨x, y, h⟩
    refine ⟨x, y, fun _ => 0, fun a b c => ?_⟩
    simpa [squareTest, evaluate] using h c

end CupSquareCompiler
