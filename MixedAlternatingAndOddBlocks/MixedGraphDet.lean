import MixedGraphBasics

/-!
# The all-edge mixed determinant criterion

The determinant of a principal restriction of the mixed matrix is nonzero exactly
when one can choose a matching of the marked edges whose deletion leaves a nonsingular
constant principal restriction. This is the determinant criterion of Murota, as used in
Geelen–Iwata, Theorem 2.6, with explicit independent variables over an arbitrary field.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

private theorem principal_cons {A : Matrix n n F} (a b : n) (es : List (n × n))
    (s : Finset n) :
    principal (mixedEdgeMatrix A ((a,b)::es)) s =
    (principal (mixedEdgeMatrix A es) s).map (MvPolynomial.rename Option.some) +
      (MvPolynomial.X none : MvPolynomial (Option (EdgeVariables es)) F) •
        principal (markedEdge _ a b) s := rfl

private theorem inactive_edge_det {A : Matrix n n F} (a b : n) (es : List (n × n))
    (s : Finset n) (h : a = b ∨ a ∉ s ∨ b ∉ s) :
    (principal (mixedEdgeMatrix A ((a,b)::es)) s).det ≠ 0 ↔
      (principal (mixedEdgeMatrix A es) s).det ≠ 0 := by
  rw [principal_cons, principal_markedEdge_eq_zero s a b h, smul_zero, add_zero]
  let r := (MvPolynomial.rename (Option.some : EdgeVariables es → _)
    (R := F)).toRingHom
  change (r.mapMatrix (principal (mixedEdgeMatrix A es) s)).det ≠ 0 ↔ _
  rw [← RingHom.map_det]
  exact map_ne_zero_iff r (MvPolynomial.rename_injective _ (Option.some_injective _))

private theorem active_edge_det {A : Matrix n n F} (a b : n) (es : List (n × n))
    (s : Finset n) (ha : a ∈ s) (hb : b ∈ s) (hab : a ≠ b)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i) :
    (principal (mixedEdgeMatrix A ((a,b)::es)) s).det ≠ 0 ↔
      (principal (mixedEdgeMatrix A es) s).det ≠ 0 ∨
      (principal (mixedEdgeMatrix A es) ((s.erase a).erase b)).det ≠ 0 := by
  let T := MvPolynomial (Option (EdgeVariables es)) F
  let r := MvPolynomial.rename (Option.some : EdgeVariables es → Option (EdgeVariables es))
    (R := F)
  let t := (s.erase a).erase b
  let e := endpointEquiv s a b ha hb hab
  let M := principal (mixedEdgeMatrix A es) s
  let N := M.submatrix e e
  let B := N.map r
  let Q := Matrix.fromBlocks
    (B.toBlocks₁₁ + (MvPolynomial.X none : T) • (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) T))
    B.toBlocks₁₂ B.toBlocks₂₁ B.toBlocks₂₂
  let D := principal (mixedEdgeMatrix A ((a,b)::es)) s
  have hD : D.submatrix e e = Q := by
    change (principal (mixedEdgeMatrix A ((a,b)::es)) s).submatrix e e = Q
    rw [principal_cons]
    change B + (MvPolynomial.X none : T) •
      (principal (markedEdge T a b) s).submatrix e e = Q
    have hEdge : (principal (markedEdge T a b) s).submatrix e e =
        Matrix.fromBlocks (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) T) 0 0 0 :=
      principal_markedEdge_reindex s a b ha hb hab
    rw [hEdge]
    apply Matrix.ext
    rintro (i | i) (j | j)
    · rfl
    · simp [Q, Matrix.toBlocks₁₂]
    · simp [Q, Matrix.toBlocks₂₁]
    · simp [Q, Matrix.toBlocks₂₂]
  have hbot : N.toBlocks₂₂ = principal (mixedEdgeMatrix A es) t := rfl
  have hdiag' (i : Fin 2 ⊕ ↥t) : N i i = 0 :=
    mixedEdgeMatrix_diag A hdiag es (e i).val
  have hskew' (i j : Fin 2 ⊕ ↥t) : N i j = -N j i :=
    mixedEdgeMatrix_skew A hskew es (e i).val (e j).val
  have hm := mvPolynomial_alternating_edge_nonzero_iff N hdiag' hskew'
  change Q.det ≠ 0 ↔ N.det ≠ 0 ∨ N.toBlocks₂₂.det ≠ 0 at hm
  have hDdet : (D.submatrix e e).det = D.det := Matrix.det_submatrix_equiv_self e D
  have hNdet : N.det = M.det := Matrix.det_submatrix_equiv_self e M
  rw [← hD, hDdet, hNdet, hbot] at hm
  exact hm

/-- The full determinant criterion, for every list of independent edge variables
and every principal restriction of the vertex set. -/
theorem mixed_edge_det_nonzero_iff (A : Matrix n n F)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i)
    (es : List (n × n)) (s : Finset n) :
    (principal (mixedEdgeMatrix A es) s).det ≠ 0 ↔ EdgeDeletion A es s := by
  induction es generalizing s with
  | nil =>
    let r : F →+* MvPolynomial PEmpty F := MvPolynomial.C
    change (r.mapMatrix (principal A s)).det ≠ 0 ↔ (principal A s).det ≠ 0
    rw [← RingHom.map_det]
    exact map_ne_zero_iff r (MvPolynomial.C_injective _ _)
  | cons e es ih =>
    rcases e with ⟨a,b⟩
    by_cases hab : a = b
    · rw [inactive_edge_det a b es s (Or.inl hab), ih, EdgeDeletion]
      simp [hab]
    by_cases ha : a ∈ s
    · by_cases hb : b ∈ s
      · rw [active_edge_det a b es s ha hb hab hdiag hskew, ih, ih, EdgeDeletion]
        simp [hab, ha, hb]
      · rw [inactive_edge_det a b es s (Or.inr (Or.inr hb)), ih, EdgeDeletion]
        simp [hb]
    · rw [inactive_edge_det a b es s (Or.inr (Or.inl ha)), ih, EdgeDeletion]
      simp [ha]

end MatchingRank
