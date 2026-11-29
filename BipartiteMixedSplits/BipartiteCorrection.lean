import CorrectedRankObstruction
import BipartiteEndpoint

/-!
# A rank-preserving correction preserves the bipartition

If the constant part of a mixed graph has no entries within either side
of a bipartition, neither does a constant rank-preserving correction.
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [Fintype n] [DecidableEq n] [Field F]

/-- A rank-preserving change to a constant block of a mixed graph cannot
introduce an entry within one side of an original bipartition. -/
theorem corrected_rank_preserves_bipartition
    (A K : Matrix n n F)
    (hdA : ∀ a, A a a = 0) (hsA : ∀ a b, A a b = -A b a)
    (hdK : ∀ a, K a a = 0) (hsK : ∀ a b, K a b = -K b a)
    (es : List (n × n)) (X : Finset n)
    (hOff : ∀ a b, ¬(a ∈ X ∧ b ∈ X) → K a b = A a b)
    (hr :
      let G := mixedFractionMatrix A es
      let θ : F →+* FractionRing (MvPolynomial (EdgeVariables es) F) :=
        (algebraMap (MvPolynomial (EdgeVariables es) F)
          (FractionRing (MvPolynomial (EdgeVariables es) F))).comp C
      (Matrix.fromBlocks ((principal K X).map θ)
        (G.submatrix (Subtype.val : ↥X → n) (Subtype.val : ↥Xᶜ → n))
        (G.submatrix (Subtype.val : ↥Xᶜ → n) (Subtype.val : ↥X → n))
        (principal G Xᶜ)).rank = (principal G Xᶜ).rank)
    (c : n → Bool) (hc : ∀ a b, c a = c b → A a b = 0) :
    ∀ x y, c x = c y → K x y = 0 := by
  classical
  intro x y hxy
  by_cases heq : x = y
  · subst y
    exact hdK x
  by_cases hin : x ∈ X ∧ y ∈ X
  · by_contra ht
    obtain ⟨B,hB,hdB,hsing⟩ := exists_constant_principal_obstruction_of_corrected_rank
      A K hdA hsA hdK hsK es X hOff hr x y hin.1 hin.2 heq
    let Y := insert x (insert y B)
    have hxB : x ∉ B := fun hx => Finset.mem_compl.mp (hB hx) hin.1
    have hyB : y ∉ B := fun hy => Finset.mem_compl.mp (hB hy) hin.2
    have hxY : x ∈ Y := Finset.mem_insert_self _ _
    have hyY : y ∈ Y := Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
    have hrem : (Y.erase x).erase y = B := by
      simp [Y,heq,hxB,hyB]
    let re : ↥B ≃ ↥((Y.erase x).erase y) :=
      Equiv.subtypeEquivRight (fun _ => by rw [hrem])
    let e : (Fin 2 ⊕ ↥B) ≃ ↥Y :=
      (Equiv.sumCongr (Equiv.refl _) re).trans (endpointEquiv Y x y hxY hyY heq)
    have he₀ : (e (Sum.inl 0)).val = x := endpointEquiv_zero Y x y hxY hyY heq
    have he₁ : (e (Sum.inl 1)).val = y := endpointEquiv_one Y x y hxY hyY heq
    have heB (i : ↥B) : (e (Sum.inr i)).val = i.val :=
      endpointEquiv_inr Y x y hxY hyY heq (re i)
    have hb (i : ↥B) : (e (Sum.inr i)).val ∉ X := by
      rw [heB]
      exact Finset.mem_compl.mp (hB i.property)
    let H := (principal A Y).submatrix e e
    let d : Fin 2 ⊕ ↥B → Bool := fun u => c (e u).val
    have hd : d (Sum.inl 0) = d (Sum.inl 1) := by
      change c (e (Sum.inl 0)).val = c (e (Sum.inl 1)).val
      rwa [he₀,he₁]
    have hbottom : H.toBlocks₂₂ = principal A B := by
      ext i j
      change A (e (Sum.inr i)).val (e (Sum.inr j)).val = A i.val j.val
      rw [heB,heB]
    have hdet : H.toBlocks₂₂.det ≠ 0 := by rwa [hbottom]
    have htop : H.toBlocks₁₁ = 0 := by
      ext i j
      apply hc
      fin_cases i <;> fin_cases j
      · rfl
      · exact hd
      · exact hd.symm
      · rfl
    have hnew : (principal K Y).submatrix e e =
        Matrix.fromBlocks (H.toBlocks₁₁ + K x y • !![0,1;-1,0])
          H.toBlocks₁₂ H.toBlocks₂₁ H.toBlocks₂₂ := by
      apply Matrix.ext
      rintro (i | i) (j | j)
      · rw [Matrix.fromBlocks_apply₁₁,htop,zero_add]
        fin_cases i <;> fin_cases j
        · change K (e (Sum.inl 0)).val (e (Sum.inl 0)).val = K x y * 0
          rw [he₀,hdK x,mul_zero]
        · change K (e (Sum.inl 0)).val (e (Sum.inl 1)).val = K x y * 1
          rw [he₀,he₁,mul_one]
        · change K (e (Sum.inl 1)).val (e (Sum.inl 0)).val = K x y * (-1)
          rw [he₀,he₁,mul_neg,mul_one]
          exact hsK y x
        · change K (e (Sum.inl 1)).val (e (Sum.inl 1)).val = K x y * 0
          rw [he₁,hdK y,mul_zero]
      · exact hOff _ _ (fun h => hb j h.2)
      · exact hOff _ _ (fun h => hb i h.1)
      · exact hOff _ _ (fun h => hb i h.1)
    have hfull := det_ne_zero_of_added_same_side_edge H d hd
      (fun i j h => hc _ _ h) (fun i j => hsA _ _) hdet (K x y) ht
    rw [← hnew,Matrix.det_submatrix_equiv_self] at hfull
    exact hfull hsing
  · rw [hOff x y hin]
    exact hc x y hxy

end MatchingRank
