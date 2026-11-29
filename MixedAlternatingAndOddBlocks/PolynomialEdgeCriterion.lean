import AlternatingPencil
import Mathlib.RingTheory.Localization.FractionRing

open Matrix

namespace MatchingRank

private noncomputable def edgeMatrix {R ι : Type*} [CommRing R]
    (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) R) :
    Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) (Polynomial R) :=
  let B := A.map (Polynomial.C : R →+* Polynomial R)
  Matrix.fromBlocks
    (B.toBlocks₁₁ + (Polynomial.X : Polynomial R) •
      (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) (Polynomial R)))
    B.toBlocks₁₂ B.toBlocks₂₁ B.toBlocks₂₂

/-- The other edges may carry indeterminates in the coefficient domain.
The single-edge deletion recurrence holds without assuming a field there. -/
theorem domain_polynomial_alternating_edge_nonzero_iff {R ι : Type*}
    [CommRing R] [IsDomain R] [Fintype ι] [DecidableEq ι]
    (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) R)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i) :
    (edgeMatrix A).det ≠ 0 ↔ A.det ≠ 0 ∨ A.toBlocks₂₂.det ≠ 0 := by
  let K := FractionRing R
  let j : R →+* K := algebraMap R K
  let A' := A.map j
  have hj : Function.Injective j := IsFractionRing.injective R K
  have hdiag' (u : Fin 2 ⊕ ι) : A' u u = 0 := by
    change j (A u u) = 0
    rw [hdiag, map_zero]
  have hskew' (u v : Fin 2 ⊕ ι) : A' u v = -A' v u := by
    change j (A u v) = -j (A v u)
    rw [hskew u v, map_neg]
  have hp : (edgeMatrix A).map (Polynomial.mapRingHom j) = edgeMatrix A' := by
    ext i k
    rcases i with i | i <;> rcases k with k | k
    · fin_cases i <;> fin_cases k <;> simp [edgeMatrix, A', Matrix.toBlocks₁₁,
        Matrix.vecHead, Matrix.vecTail]
    · simp [edgeMatrix, A', Matrix.toBlocks₁₂]
    · simp [edgeMatrix, A', Matrix.toBlocks₂₁]
    · simp [edgeMatrix, A', Matrix.toBlocks₂₂]
  have hpdet : ((edgeMatrix A).det).map j = (edgeMatrix A').det := by
    change (Polynomial.mapRingHom j) (edgeMatrix A).det = _
    rw [RingHom.map_det]
    exact congrArg Matrix.det hp
  have ha : A'.det = j A.det := (RingHom.map_det j A).symm
  have ha₂ : A'.toBlocks₂₂.det = j A.toBlocks₂₂.det := by
    change (A.toBlocks₂₂.map j).det = _
    exact (RingHom.map_det j A.toBlocks₂₂).symm
  rw [← Polynomial.map_ne_zero_iff (f := j) hj, hpdet]
  have hkey := polynomial_alternating_edge_nonzero_iff A' hdiag' hskew'
  change (edgeMatrix A').det ≠ 0 ↔ A'.det ≠ 0 ∨ A'.toBlocks₂₂.det ≠ 0 at hkey
  rw [hkey, ha, ha₂, map_ne_zero_iff j hj, map_ne_zero_iff j hj]

/-- One-step deletion recurrence for a genuinely independent indeterminate.
The remaining variables are arbitrary and can include other marked edges. -/
theorem mvPolynomial_alternating_edge_nonzero_iff {F σ ι : Type*}
    [Field F] [Fintype ι] [DecidableEq ι]
    (A : Matrix (Fin 2 ⊕ ι) (Fin 2 ⊕ ι) (MvPolynomial σ F))
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i) :
    let B := A.map (MvPolynomial.rename (Option.some : σ → Option σ))
    (Matrix.fromBlocks
      (B.toBlocks₁₁ + (MvPolynomial.X none : MvPolynomial (Option σ) F) •
        (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) (MvPolynomial (Option σ) F)))
      B.toBlocks₁₂ B.toBlocks₂₁ B.toBlocks₂₂).det ≠ 0 ↔
      A.det ≠ 0 ∨ A.toBlocks₂₂.det ≠ 0 := by
  classical
  let e := MvPolynomial.optionEquivLeft F σ
  have hrename (q : MvPolynomial σ F) :
      e (MvPolynomial.rename (Option.some : σ → Option σ) q) = Polynomial.C q := by
    induction q using MvPolynomial.induction_on with
    | C a => simp [e, MvPolynomial.optionEquivLeft_C]
    | add p q hp hq => simp only [map_add, hp, hq]
    | mul_X p i hp => simp only [map_mul, MvPolynomial.rename_X, hp, e,
        MvPolynomial.optionEquivLeft_X_some]
  let B := A.map (MvPolynomial.rename (Option.some : σ → Option σ))
  let P := Matrix.fromBlocks
    (B.toBlocks₁₁ + (MvPolynomial.X none : MvPolynomial (Option σ) F) •
      (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) (MvPolynomial (Option σ) F)))
    B.toBlocks₁₂ B.toBlocks₂₁ B.toBlocks₂₂
  have hp : P.map e.toRingHom = edgeMatrix A := by
    ext i j
    rcases i with i | i <;> rcases j with j | j
    · fin_cases i <;> fin_cases j <;> simp [P, B, edgeMatrix,
        Matrix.toBlocks₁₁, Matrix.vecHead, Matrix.vecTail, hrename,
        show e (MvPolynomial.X none) = Polynomial.X from MvPolynomial.optionEquivLeft_X_none F σ]
    · simp [P, B, edgeMatrix, Matrix.toBlocks₁₂, hrename]
    · simp [P, B, edgeMatrix, Matrix.toBlocks₂₁, hrename]
    · simp [P, B, edgeMatrix, Matrix.toBlocks₂₂, hrename]
  have hdet : e P.det = (edgeMatrix A).det := by
    change e.toRingHom P.det = _
    rw [RingHom.map_det]
    exact congrArg Matrix.det hp
  change P.det ≠ 0 ↔ _
  rw [← map_ne_zero_iff e.toRingHom e.injective, show e.toRingHom P.det = _ from hdet]
  exact domain_polynomial_alternating_edge_nonzero_iff A hdiag hskew


end MatchingRank

