import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Data.Matrix.Basis

/-!
# Extracting a shared label from a direct sum of paths

In block i the middle party holds both wire labels of sizes a i and b i.
The two endpoint maps have blocks L i and R i. Each slice at the middle
party can independently select any coefficient matrix M i. Thus the image
contains every diagonal exactly when it contains the single-entry diagonals,
which supply the slices of a restriction to the shared-label tensor.

For the sum of paths of sizes (d,1) and (1,d), a midpoint placement in
OpenAI's *Euclidean geometry in the asymptotic spectrum of tensors* predicts
the spectral value 2 √d. The theorem computes the finite subrank directly,
including for products expanded as block sums. It uses no spectral theorem.
-/

namespace BlockPath

open Matrix

def Extract (K : Type) [Field K] {I : Type} [Fintype I] (a b : I → ℕ)
    (U : Type) [DecidableEq U] : Prop :=
  ∃ (L : ∀ i, Matrix U (Fin (a i)) K) (R : ∀ i, Matrix (Fin (b i)) U K),
    ∀ y : U → K, ∃ M : ∀ i, Matrix (Fin (a i)) (Fin (b i)) K,
      ∑ i, L i * M i * R i = Matrix.diagonal y

variable {K U : Type} [Field K]

private theorem compress {a b : ℕ} (L : Matrix U (Fin a) K)
    (M : Matrix (Fin a) (Fin b) K) (R : Matrix (Fin b) U K) :
    ∃ (X : Matrix U (Fin (min a b)) K) (Y : Matrix (Fin (min a b)) U K),
      L * M * R = X * Y := by
  rcases le_total a b with h | h
  · rw [min_eq_left h]
    exact ⟨L, M * R, Matrix.mul_assoc _ _ _⟩
  · rw [min_eq_right h]
    exact ⟨L * M, R, rfl⟩

private theorem route [DecidableEq U] {a b : ℕ}
    (p : Fin (min a b) → U) :
    ∃ (L : Matrix U (Fin a) K) (R : Matrix (Fin b) U K),
      ∀ y : U → K, ∃ M : Matrix (Fin a) (Fin b) K,
        L * M * R = ∑ j, Matrix.single (p j) (p j) (y (p j)) := by
  let e : Fin (min a b) → Fin a := Fin.castLE (min_le_left a b)
  let f : Fin (min a b) → Fin b := Fin.castLE (min_le_right a b)
  let L : Matrix U (Fin a) K := Matrix.of fun u i =>
    if h : i.val < min a b then if u = p ⟨i.val,h⟩ then 1 else 0 else 0
  let R : Matrix (Fin b) U K := Matrix.of fun i u =>
    if h : i.val < min a b then if u = p ⟨i.val,h⟩ then 1 else 0 else 0
  refine ⟨L, R, fun y => ⟨∑ j, Matrix.single (e j) (f j) (y (p j)), ?_⟩⟩
  rw [Matrix.mul_sum, Matrix.sum_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  ext u v
  rw [Matrix.mul_apply, Fintype.sum_eq_single (f j)]
  · rw [Matrix.mul_single_apply_same]
    have hu : L u (e j) = if u = p j then 1 else 0 := by
      exact dif_pos j.isLt
    have hv : R (f j) v = if v = p j then 1 else 0 := by
      exact dif_pos j.isLt
    rw [hu, hv]
    by_cases h : u = p j <;> by_cases k : v = p j <;> simp [h, k, Matrix.single] <;> grind
  · intro t ht
    rw [Matrix.mul_single_apply_of_ne _ _ _ _ _ ht, zero_mul]

theorem exact_subrank (K : Type) [Field K] {I : Type} [Fintype I] (a b : I → ℕ) :
    (∀ (U : Type) [Fintype U] [DecidableEq U], Extract K a b U →
      Fintype.card U ≤ ∑ i, min (a i) (b i)) ∧
    (∃ (U : Type) (_ : Fintype U) (_ : DecidableEq U), Extract K a b U ∧
      Fintype.card U = ∑ i, min (a i) (b i)) := by
  classical
  let S := Σ i, Fin (min (a i) (b i))
  have card : Fintype.card S = ∑ i, min (a i) (b i) := by simp [S, Fintype.card_sigma]
  constructor
  · rintro U _ _ ⟨L, R, h⟩
    obtain ⟨M, hm⟩ := h (fun _ => 1)
    choose X Y he using fun i => compress (L i) (M i) (R i)
    let P : Matrix U S K := Matrix.of fun u t => X t.1 u t.2
    let Q : Matrix S U K := Matrix.of fun t u => Y t.1 t.2 u
    have hh : P * Q = 1 := by
      change P * Q = Matrix.diagonal (fun _ => 1)
      rw [← hm]
      simp_rw [he]
      ext u v
      rw [Matrix.mul_apply, Fintype.sum_sigma, Matrix.sum_apply]
      rfl
    have ht := (Matrix.rank_mul_le_left P Q).trans P.rank_le_card_width
    rwa [hh, Matrix.rank_one, card] at ht
  · refine ⟨S, inferInstance, inferInstance, ?_, card⟩
    choose L R h using fun i =>
      route (K := K) (a := a i) (b := b i) (fun j => (⟨i,j⟩ : S))
    refine ⟨L, R, fun y => ?_⟩
    choose M hm using fun i => h i y
    refine ⟨M, ?_⟩
    simp_rw [hm]
    exact (Fintype.sum_sigma (fun t : S => Matrix.single t t (y t))).symm.trans
      (Matrix.sum_single_eq_diagonal y)

end BlockPath
