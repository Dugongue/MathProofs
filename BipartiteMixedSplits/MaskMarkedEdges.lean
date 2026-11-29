import MixedRankSplit

/-!
# Masking internal marks without changing the variable count

Replacing marks internal to a vertex set by loops leaves one variable per
original list position. The resulting mixed matrix is constant on the
chosen block and agrees with the original mixed matrix on every other entry.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

/-- A map of edge labels retains the original variable indexing up to the
canonical equivalence obtained from the shape of the list. -/
def edgeVariablesMapEquiv {a b : Type*} (f : a → b) :
    (es : List a) → EdgeVariables (es.map f) ≃ EdgeVariables es
  | [] => Equiv.refl _
  | _ :: es => Equiv.optionCongr (edgeVariablesMapEquiv f es)

/-- Make an internal mark a loop, where its alternating contribution vanishes. -/
def maskInternalMark (X : Finset n) (e : n × n) : n × n :=
  if e.1 ∈ X ∧ e.2 ∈ X then (e.1,e.1) else e

private theorem markedEntry_zero_of_both_inside
    {R : Type*} [Ring R] (X : Finset n) (e : n × n) {i j : n}
    (h : i ∈ X ∧ j ∈ X) :
    markedEdge R (maskInternalMark X e).1 (maskInternalMark X e).2 i j = 0 := by
  classical
  rcases e with ⟨a,b⟩
  by_cases he : a ∈ X ∧ b ∈ X
  · simp [maskInternalMark,he,markedEdge]
  · have h₁ : ¬(i = a ∧ j = b) := by
      rintro ⟨rfl,rfl⟩
      exact he h
    have h₂ : ¬(i = b ∧ j = a) := by
      rintro ⟨rfl,rfl⟩
      exact he h.symm
    simp [maskInternalMark,he,markedEdge,h₁,h₂]

private theorem markedEntry_eq_of_not_both_inside
    {R : Type*} [Ring R] (X : Finset n) (e : n × n) {i j : n}
    (h : ¬(i ∈ X ∧ j ∈ X)) :
    markedEdge R (maskInternalMark X e).1 (maskInternalMark X e).2 i j =
      markedEdge R e.1 e.2 i j := by
  classical
  rcases e with ⟨a,b⟩
  by_cases he : a ∈ X ∧ b ∈ X
  · have h₁ : ¬(i = a ∧ j = b) := by
      rintro ⟨rfl,rfl⟩
      exact h he
    have h₂ : ¬(i = b ∧ j = a) := by
      rintro ⟨rfl,rfl⟩
      exact h he.symm
    simp [maskInternalMark,he,markedEdge,h₁,h₂]
  · simp [maskInternalMark,he]

/-- A variable rename commutes with a marked-entry constant. -/
private theorem rename_markedEntry {σ τ : Type*} (f : σ → τ) (e : n × n) (i j : n) :
    MvPolynomial.rename f (markedEdge (MvPolynomial σ F) e.1 e.2 i j) =
      markedEdge (MvPolynomial τ F) e.1 e.2 i j := by
  classical
  let p : Prop := i = e.1 ∧ j = e.2
  let q : Prop := i = e.2 ∧ j = e.1
  change MvPolynomial.rename f ((if p then (1 : MvPolynomial σ F) else 0) -
    (if q then 1 else 0)) = (if p then (1 : MvPolynomial τ F) else 0) -
      (if q then 1 else 0)
  have h (r : Prop) [Decidable r] :
      MvPolynomial.rename (R := F) f (if r then 1 else 0) = (if r then 1 else 0) := by
    split <;> simp
  rw [map_sub,h,h]

/-- Masking internal marks produces a constant selected block. On the
complementary entries, the base matrix can be replaced by any matrix that
agrees there. -/
theorem rename_mixedEdgeMatrix_mask_internal
    (A D : Matrix n n F) (X : Finset n) (es : List (n × n)) (i j : n)
    (hAD : ¬(i ∈ X ∧ j ∈ X) → D i j = A i j) :
    MvPolynomial.rename (edgeVariablesMapEquiv (maskInternalMark X) es)
      (mixedEdgeMatrix D (es.map (maskInternalMark X)) i j) =
        if i ∈ X ∧ j ∈ X then C (D i j) else mixedEdgeMatrix A es i j := by
  classical
  let f := maskInternalMark X
  induction es with
  | nil =>
    change MvPolynomial.rename (Equiv.refl PEmpty) (C (D i j)) =
      if i ∈ X ∧ j ∈ X then C (D i j) else C (A i j)
    rw [MvPolynomial.rename_C]
    split
    · rfl
    · rename_i h
      rw [hAD h]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    let p := (a,b)
    let e := edgeVariablesMapEquiv f ps
    let e' := edgeVariablesMapEquiv f (p :: ps)
    let k : EdgeVariables ps → Option (EdgeVariables ps) := Option.some
    let k' : EdgeVariables (ps.map f) → Option (EdgeVariables (ps.map f)) := Option.some
    have h₁ : mixedEdgeMatrix D ((p :: ps).map f) i j =
        MvPolynomial.rename k' (mixedEdgeMatrix D (ps.map f) i j) +
          MvPolynomial.X (none : Option (EdgeVariables (ps.map f))) *
            markedEdge (MvPolynomial (Option (EdgeVariables (ps.map f))) F) (f p).1 (f p).2 i j := by
      have he (q : n × n) : mixedEdgeMatrix D (q :: ps.map f) i j =
          MvPolynomial.rename k' (mixedEdgeMatrix D (ps.map f) i j) +
            MvPolynomial.X (none : Option (EdgeVariables (ps.map f))) *
              markedEdge (MvPolynomial (Option (EdgeVariables (ps.map f))) F) q.1 q.2 i j := by
        rcases q with ⟨c,d⟩
        rfl
      exact he (f p)
    have h₂ : mixedEdgeMatrix A (p :: ps) i j =
        MvPolynomial.rename k (mixedEdgeMatrix A ps i j) +
          MvPolynomial.X (none : Option (EdgeVariables ps)) *
            markedEdge (MvPolynomial (Option (EdgeVariables ps)) F) a b i j := rfl
    have hcomp : (e' : _ → _) ∘ k' = k ∘ e := rfl
    have hnone : e' none = none := rfl
    have hmark : MvPolynomial.rename (edgeVariablesMapEquiv (maskInternalMark X) ((a,b) :: ps))
        (markedEdge (MvPolynomial (Option (EdgeVariables (ps.map f))) F) (f p).1 (f p).2 i j) =
        markedEdge (MvPolynomial (Option (EdgeVariables ps)) F) (f p).1 (f p).2 i j :=
      rename_markedEntry (F := F) (σ := Option (EdgeVariables (ps.map f)))
        (τ := Option (EdgeVariables ps)) e' (f p) i j
    rw [h₁,map_add,map_mul,MvPolynomial.rename_rename,hcomp,← MvPolynomial.rename_rename,
      ih,MvPolynomial.rename_X,hnone,hmark]
    by_cases h : i ∈ X ∧ j ∈ X
    · rw [if_pos h,if_pos h,MvPolynomial.rename_C,markedEntry_zero_of_both_inside X p h,
        mul_zero,add_zero]
    · rw [if_neg h,if_neg h,markedEntry_eq_of_not_both_inside X p h,h₂]

end MatchingRank
