import MixedGraphMatching
import BipartiteRank
import PrincipalBasisGrowth

/-!
# Bipartite paired representation for linear matroid matching

A pair label gives two column vertices, joined by its own independent marked edge.
The constant matrix couples the row vertices to the column vertices.
-/

open Finset Matrix Function

namespace MatchingRank

section SumParts

variable {r c : Type*} [Fintype r] [Fintype c] [DecidableEq r] [DecidableEq c]

def leftPart (s : Finset (r ⊕ c)) : Finset r :=
  Finset.univ.filter fun x => Sum.inl x ∈ s

def rightPart (s : Finset (r ⊕ c)) : Finset c :=
  Finset.univ.filter fun x => Sum.inr x ∈ s

omit [Fintype c] in
@[simp] theorem mem_leftPart (s : Finset (r ⊕ c)) (x : r) :
    x ∈ leftPart s ↔ Sum.inl x ∈ s := by simp [leftPart]

omit [Fintype r] in
@[simp] theorem mem_rightPart (s : Finset (r ⊕ c)) (x : c) :
    x ∈ rightPart s ↔ Sum.inr x ∈ s := by simp [rightPart]

/-- Decompose the subtype of a sum finset into its left and right parts. -/
noncomputable def sumPartIndex (s : Finset (r ⊕ c)) :
    (↥(leftPart s) ⊕ ↥(rightPart s)) ≃ ↥s :=
  Equiv.ofBijective (Sum.elim
    (fun i : ↥(leftPart s) => (⟨Sum.inl i.val, (mem_leftPart s _).mp i.property⟩ : ↥s))
    (fun j : ↥(rightPart s) => ⟨Sum.inr j.val, (mem_rightPart s _).mp j.property⟩)) <| by
    constructor
    · intro a b h
      have he := congrArg (fun w : ↥s => w.val) h
      rcases a with a | a <;> rcases b with b | b
      · exact congrArg Sum.inl (Subtype.ext (Sum.inl.inj he))
      · exact (Sum.inl_ne_inr he).elim
      · exact (Sum.inr_ne_inl he).elim
      · exact congrArg Sum.inr (Subtype.ext (Sum.inr.inj he))
    · intro x
      rcases x with ⟨x,hx⟩
      rcases x with x | x
      · exact ⟨Sum.inl ⟨x,(mem_leftPart s x).mpr hx⟩,rfl⟩
      · exact ⟨Sum.inr ⟨x,(mem_rightPart s x).mpr hx⟩,rfl⟩

@[simp] theorem sumPartIndex_inl_val (s : Finset (r ⊕ c)) (x : ↥(leftPart s)) :
    (sumPartIndex s (Sum.inl x)).val = Sum.inl x.val := rfl

@[simp] theorem sumPartIndex_inr_val (s : Finset (r ⊕ c)) (x : ↥(rightPart s)) :
    (sumPartIndex s (Sum.inr x)).val = Sum.inr x.val := rfl

theorem card_sum_parts (s : Finset (r ⊕ c)) : s.card = (leftPart s).card + (rightPart s).card := by
  have h := Fintype.card_congr (sumPartIndex s)
  rw [Fintype.card_sum, Fintype.card_coe, Fintype.card_coe, Fintype.card_coe] at h
  exact h.symm

end SumParts

section PairData

variable {r l : Type*} [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l]

abbrev PairVertex (r l : Type*) := r ⊕ (l ⊕ l)

/-- The edge joining the two column occurrences of one pair label. -/
def pairEdge (r : Type*) (i : l) : PairVertex r l × PairVertex r l :=
  (Sum.inr (Sum.inl i), Sum.inr (Sum.inr i))

def pairEdgeEmbedding (r : Type*) : l ↪ (PairVertex r l × PairVertex r l) :=
  ⟨pairEdge r, fun _ _ h => Sum.inl.inj (Sum.inr.inj (congrArg Prod.fst h))⟩

omit [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l] in
@[simp] theorem pairEdgeEmbedding_apply (i : l) :
    pairEdgeEmbedding r i = pairEdge r i := rfl

/-- All pair variables, once each and in an arbitrary fixed order. -/
noncomputable def pairEdgeList (r l : Type*) [Fintype l] [DecidableEq l] :
    List (PairVertex r l × PairVertex r l) :=
  (Finset.univ : Finset l).toList.map (pairEdge r)

omit [Fintype r] [DecidableEq r] in
theorem mem_pairEdgeList_iff (e : PairVertex r l × PairVertex r l) :
    e ∈ pairEdgeList r l ↔ ∃ i : l, pairEdge r i = e := by
  simp [pairEdgeList]

/-- The two copies of each selected label in the ambient vertex set. -/
def pairSupport (r : Type*) [DecidableEq r] (J : Finset l) : Finset (PairVertex r l) :=
  (J.map (pairEdgeEmbedding r)).biUnion markedEndpoints

omit [Fintype r] [Fintype l] in
@[simp] theorem mem_pairSupport_left (J : Finset l) (i : l) :
    Sum.inr (Sum.inl i) ∈ pairSupport r J ↔ i ∈ J := by
  simp [pairSupport, markedEndpoints, pairEdge, Finset.mem_biUnion]

omit [Fintype r] [Fintype l] in
@[simp] theorem mem_pairSupport_right (J : Finset l) (i : l) :
    Sum.inr (Sum.inr i) ∈ pairSupport r J ↔ i ∈ J := by
  simp [pairSupport, markedEndpoints, pairEdge, Finset.mem_biUnion]

omit [Fintype r] [Fintype l] in
@[simp] theorem not_mem_pairSupport_row (J : Finset l) (a : r) :
    Sum.inl a ∉ pairSupport r J := by
  simp [pairSupport, markedEndpoints, pairEdge, Finset.mem_biUnion]

omit [Fintype r] in
theorem pairSelection_is_perfect (J : Finset l) :
    IsMarkedMatching (pairEdgeList r l) (pairSupport r J) (J.map (pairEdgeEmbedding r)) ∧
      (J.map (pairEdgeEmbedding r)).biUnion markedEndpoints = pairSupport r J := by
  refine ⟨⟨?_,?_⟩,rfl⟩
  · intro e he
    obtain ⟨i,hi,rfl⟩ := Finset.mem_map.mp he
    refine ⟨(mem_pairEdgeList_iff _).mpr ⟨i,rfl⟩, by simp [pairEdge], ?_⟩
    intro x hx
    exact Finset.mem_biUnion.mpr ⟨_,Finset.mem_map.mpr ⟨i,hi,rfl⟩,hx⟩
  · intro e he f hf hef
    obtain ⟨i,hi,rfl⟩ := Finset.mem_map.mp he
    obtain ⟨j,hj,rfl⟩ := Finset.mem_map.mp hf
    have hne : i ≠ j := fun h => hef (congrArg (pairEdgeEmbedding r) h)
    rw [Finset.disjoint_left]
    intro x hx hx'
    simp only [pairEdgeEmbedding_apply, pairEdge, markedEndpoints,
      Finset.mem_insert, Finset.mem_singleton] at hx hx'
    rcases hx with (rfl | rfl) <;> simp [hne] at hx'

/-- The constant alternating matrix for a matrix of paired columns. -/
def pairedConstant {F : Type*} [Field F] (A : Matrix r (l ⊕ l) F) :
    Matrix (PairVertex r l) (PairVertex r l) F :=
  Matrix.fromBlocks 0 A (-Aᵀ) 0

omit [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l] in
theorem pairedConstant_diag {F : Type*} [Field F] (A : Matrix r (l ⊕ l) F) (i : PairVertex r l) :
    pairedConstant A i i = 0 := by cases i <;> rfl

omit [Fintype r] [Fintype l] [DecidableEq r] [DecidableEq l] in
theorem pairedConstant_skew {F : Type*} [Field F] (A : Matrix r (l ⊕ l) F)
    (i j : PairVertex r l) : pairedConstant A i j = -pairedConstant A j i := by
  rcases i with i | i <;> rcases j with j | j <;> simp [pairedConstant]

/-- The rectangular submatrix of pair columns and rows specified by a vertex set. -/
abbrev pairedSlice {F : Type*} [Field F] (A : Matrix r (l ⊕ l) F)
    (s : Finset (PairVertex r l)) : Matrix ↥(leftPart s) ↥(rightPart s) F :=
  A.submatrix Subtype.val Subtype.val

theorem pairedConstant_principal_rank {F : Type*} [Field F] (A : Matrix r (l ⊕ l) F)
    (s : Finset (PairVertex r l)) :
    (principal (pairedConstant A) s).rank = 2*(pairedSlice A s).rank := by
  let E := sumPartIndex s
  have hR := Matrix.rank_submatrix (principal (pairedConstant A) s) E E
  have hblock : (principal (pairedConstant A) s).submatrix E E =
      Matrix.fromBlocks 0 (pairedSlice A s) (-(pairedSlice A s)ᵀ) 0 := by
    apply Matrix.ext
    rintro (i | i) (j | j) <;> rfl
  rwa [hblock, rank_bipartite_alternating, eq_comm] at hR

theorem pairedConstant_principal_det_ne_zero_iff {F : Type*} [Field F] (A : Matrix r (l ⊕ l) F)
    (s : Finset (PairVertex r l)) :
    (principal (pairedConstant A) s).det ≠ 0 ↔
      (leftPart s).card = (rightPart s).card ∧ (pairedSlice A s).rank = (rightPart s).card := by
  have hr := pairedConstant_principal_rank A s
  have hc := card_sum_parts s
  constructor
  · intro h
    have hf := Matrix.rank_of_det_ne_zero h
    rw [Fintype.card_coe] at hf
    have hle₁ := Matrix.rank_le_card_height (pairedSlice A s)
    have hle₂ := Matrix.rank_le_card_width (pairedSlice A s)
    rw [Fintype.card_coe] at hle₁ hle₂
    omega
  · rintro ⟨heq,hfull⟩
    apply det_ne_zero_of_rank_card
    rw [hr,hfull,Fintype.card_coe]
    omega

end PairData

end MatchingRank
