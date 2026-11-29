import PairedKernelNondegenerate

/-!
# Row congruence of paired mixed matrices

Marks supported on column vertices are unaffected by a congruence
acting only on the row vertices. This includes singular row projections.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

/-- A mixed entry depends only on the corresponding base coefficient. -/
theorem mixedEdgeMatrix_eq_of_base_entry_eq
    (A B : Matrix n n F) (es : List (n × n)) (i j : n)
    (h : A i j = B i j) :
    mixedEdgeMatrix A es i j = mixedEdgeMatrix B es i j := by
  induction es with
  | nil =>
    change C (A i j) = (C (B i j) : MvPolynomial PEmpty F)
    rw [h]
  | cons e es ih =>
    rcases e with ⟨a,b⟩
    change MvPolynomial.rename (Option.some : EdgeVariables es → Option (EdgeVariables es))
      (mixedEdgeMatrix A es i j) + MvPolynomial.X none *
        markedEdge (MvPolynomial (Option (EdgeVariables es)) F) a b i j =
      MvPolynomial.rename (Option.some : EdgeVariables es → Option (EdgeVariables es))
      (mixedEdgeMatrix B es i j) + MvPolynomial.X none *
        markedEdge (MvPolynomial (Option (EdgeVariables es)) F) a b i j
    rw [ih]

variable {r c : Type*} [DecidableEq r] [DecidableEq c]

/-- The alternating bipartite matrix of a rectangular constant matrix. -/
def rectangularAlternating (A : Matrix r c F) : Matrix (r ⊕ c) (r ⊕ c) F :=
  Matrix.fromBlocks 0 A (-Aᵀ) 0

/-- The column block contributed by the marks, all other blocks zero. -/
noncomputable def columnMarkBlock (es : List ((r ⊕ c) × (r ⊕ c))) :
    Matrix c c (FractionRing (MvPolynomial (EdgeVariables es) F)) :=
  (mixedFractionMatrix (0 : Matrix (r ⊕ c) (r ⊕ c) F) es).submatrix Sum.inr Sum.inr

/-- Adding marks on column vertices only affects the lower right block. -/
theorem mixed_rectangularAlternating_blocks
    (A : Matrix r c F) (es : List ((r ⊕ c) × (r ⊕ c)))
    (hmarks : ∀ p ∈ es, p.1 ≠ p.2 → ∃ i j : c, p = (Sum.inr i,Sum.inr j)) :
    let φ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
      (algebraMap (MvPolynomial (EdgeVariables es) F)
        (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
    mixedFractionMatrix (rectangularAlternating A) es =
      Matrix.fromBlocks 0 (A.map φ) (-(A.map φ)ᵀ) (columnMarkBlock es) := by
  let φ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
    (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
  change mixedFractionMatrix (rectangularAlternating A) es =
    Matrix.fromBlocks 0 (A.map φ) (-(A.map φ)ᵀ) (columnMarkBlock es)
  have hentry (i j : r ⊕ c)
      (h : ∀ a b : c, (i,j) ≠ (Sum.inr a,Sum.inr b)) :
      mixedFractionMatrix (rectangularAlternating A) es i j =
        φ (rectangularAlternating A i j) := by
    change algebraMap _ _ (mixedEdgeMatrix (rectangularAlternating A) es i j) = _
    rw [mixedEdgeMatrix_entry_eq_C_of_no_live_mark]
    · rfl
    · intro p hp hne
      obtain ⟨a,b,rfl⟩ := hmarks p hp hne
      exact ⟨h a b,fun he =>
        h b a (Prod.ext (congrArg Prod.snd he) (congrArg Prod.fst he))⟩
  apply Matrix.ext
  rintro (i | i) (j | j)
  · rw [hentry]
    · exact map_zero φ
    · intro a b he
      exact Sum.inl_ne_inr (congrArg Prod.fst he)
  · rw [hentry]
    · rfl
    · intro a b he
      exact Sum.inl_ne_inr (congrArg Prod.fst he)
  · rw [hentry]
    · exact map_neg φ _
    · intro a b he
      exact Sum.inl_ne_inr (congrArg Prod.snd he)
  · change algebraMap _ _
        (mixedEdgeMatrix (rectangularAlternating A) es (Sum.inr i) (Sum.inr j)) =
      algebraMap _ _ (mixedEdgeMatrix (0 : Matrix (r ⊕ c) (r ⊕ c) F) es (Sum.inr i) (Sum.inr j))
    exact congrArg (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F)))
      (mixedEdgeMatrix_eq_of_base_entry_eq (rectangularAlternating A)
        (0 : Matrix (r ⊕ c) (r ⊕ c) F) es (Sum.inr i) (Sum.inr j) rfl)

variable [Fintype r] [Fintype c]

/-- Row multiplication corresponds to congruence by the transformed row
block and the identity column block, even for a singular row projection. -/
theorem mixed_rectangularAlternating_row_congruence
    (A : Matrix r c F) (R : Matrix r r F) (es : List ((r ⊕ c) × (r ⊕ c)))
    (hmarks : ∀ p ∈ es, p.1 ≠ p.2 → ∃ i j : c, p = (Sum.inr i,Sum.inr j)) :
    let φ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
      (algebraMap (MvPolynomial (EdgeVariables es) F)
        (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
    let E : Matrix (r ⊕ c) (r ⊕ c) (FractionRing (MvPolynomial (EdgeVariables es) F)) :=
      Matrix.fromBlocks (R.map φ) 0 0 1
    mixedFractionMatrix (rectangularAlternating (R*A)) es =
      E * mixedFractionMatrix (rectangularAlternating A) es * Eᵀ := by
  let φ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
    (algebraMap (MvPolynomial (EdgeVariables es) F)
      (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
  change mixedFractionMatrix (rectangularAlternating (R*A)) es =
    Matrix.fromBlocks (R.map φ) 0 0 1 * mixedFractionMatrix (rectangularAlternating A) es *
      (Matrix.fromBlocks (R.map φ) 0 0 1)ᵀ
  rw [mixed_rectangularAlternating_blocks (R*A) es hmarks,
    mixed_rectangularAlternating_blocks A es hmarks,Matrix.fromBlocks_transpose,
    Matrix.fromBlocks_multiply,Matrix.fromBlocks_multiply,Matrix.map_mul]
  simp [Matrix.transpose_mul,φ]

end MatchingRank
