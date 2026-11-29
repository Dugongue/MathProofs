import PolynomialEdgeCriterion

/-!
# Mixed alternating matrices with independently marked edges

A list of marked edges supplies one distinct indeterminate per list position.
Its endpoints need not be distinct across positions. Restricting to a set of
vertices simply removes edges with an endpoint outside the set.
-/

open Finset Matrix

namespace MatchingRank

abbrev EdgeVariables {α : Type*} : List α → Type
  | [] => PEmpty
  | _ :: es => Option (EdgeVariables es)

variable {n : Type*} [DecidableEq n]

/-- The elementary alternating matrix of a marked edge. A loop contributes zero. -/
def markedEdge (R : Type*) [Ring R] (a b : n) : Matrix n n R :=
  Matrix.of fun i j => (if i = a ∧ j = b then 1 else 0) - (if i = b ∧ j = a then 1 else 0)

theorem markedEdge_diag {R : Type*} [Ring R] (a b i : n) : markedEdge R a b i i = 0 := by
  simp [markedEdge, and_comm]

theorem markedEdge_skew {R : Type*} [Ring R] (a b i j : n) :
    markedEdge R a b i j = -markedEdge R a b j i := by
  simp only [markedEdge, Matrix.of_apply]
  simp only [and_comm (a := j = a), and_comm (a := j = b), neg_sub]

/-- Add independent alternating edge variables to a constant matrix. -/
noncomputable def mixedEdgeMatrix {F : Type*} [Field F] (A : Matrix n n F) :
    (es : List (n × n)) → Matrix n n (MvPolynomial (EdgeVariables es) F)
  | [] => A.map (MvPolynomial.C : F →+* MvPolynomial PEmpty F)
  | (a, b) :: es =>
    (mixedEdgeMatrix A es).map (MvPolynomial.rename Option.some) +
      (MvPolynomial.X none : MvPolynomial (Option (EdgeVariables es)) F) • markedEdge _ a b

/-- Principal restriction to a chosen finite set of vertices. -/
abbrev principal {R : Type*} (A : Matrix n n R) (s : Finset n) : Matrix s s R :=
  A.submatrix (Subtype.val : s → n) (Subtype.val : s → n)

/-- A marking certificate recursively discards an edge or uses it and deletes its two endpoints.
The remaining principal minor must be nonsingular. Taking edges this way selects a matching. -/
def EdgeDeletion {F : Type*} [Field F] (A : Matrix n n F) :
    List (n × n) → Finset n → Prop
  | [], s => (principal A s).det ≠ 0
  | (a, b) :: es, s => EdgeDeletion A es s ∨
    (a ≠ b ∧ a ∈ s ∧ b ∈ s ∧ EdgeDeletion A es ((s.erase a).erase b))

theorem mixedEdgeMatrix_diag {F : Type*} [Field F] (A : Matrix n n F)
    (hA : ∀ i, A i i = 0) (es : List (n × n)) :
    ∀ i, mixedEdgeMatrix A es i i = 0 := by
  induction es with
  | nil =>
    intro i
    change (MvPolynomial.C (A i i) : MvPolynomial PEmpty F) = 0
    rw [hA i, map_zero]
  | cons p ps ih =>
    rcases p with ⟨a, b⟩
    intro i
    change MvPolynomial.rename (Option.some : EdgeVariables ps → _) (mixedEdgeMatrix A ps i i) +
      MvPolynomial.X none * markedEdge (MvPolynomial (Option (EdgeVariables ps)) F) a b i i = 0
    rw [ih i, map_zero, markedEdge_diag, mul_zero, add_zero]

theorem mixedEdgeMatrix_skew {F : Type*} [Field F] (A : Matrix n n F)
    (hA : ∀ i j, A i j = -A j i) (es : List (n × n)) :
    ∀ i j, mixedEdgeMatrix A es i j = -mixedEdgeMatrix A es j i := by
  induction es with
  | nil =>
    intro i j
    change (MvPolynomial.C (A i j) : MvPolynomial PEmpty F) = -MvPolynomial.C (A j i)
    rw [hA i j, map_neg]
  | cons p ps ih =>
    rcases p with ⟨a, b⟩
    intro i j
    let R := MvPolynomial (Option (EdgeVariables ps)) F
    let r := MvPolynomial.rename (R := F) (Option.some : EdgeVariables ps → Option (EdgeVariables ps))
    change r (mixedEdgeMatrix A ps i j) +
      MvPolynomial.X none * markedEdge R a b i j =
      -(r (mixedEdgeMatrix A ps j i) + MvPolynomial.X none * markedEdge R a b j i)
    rw [ih i j, map_neg, markedEdge_skew a b i j]
    ring

theorem principal_markedEdge_eq_zero {R : Type*} [Ring R] (s : Finset n)
    (a b : n) (h : a = b ∨ a ∉ s ∨ b ∉ s) :
    principal (markedEdge R a b) s = 0 := by
  apply Matrix.ext
  intro i j
  rcases h with (rfl | ha | hb)
  · simp [markedEdge, Matrix.submatrix_apply]
  · have hi : i.val ≠ a := fun he => ha (he ▸ i.property)
    have hj : j.val ≠ a := fun he => ha (he ▸ j.property)
    simp [markedEdge, Matrix.submatrix_apply, hi, hj]
  · have hi : i.val ≠ b := fun he => hb (he ▸ i.property)
    have hj : j.val ≠ b := fun he => hb (he ▸ j.property)
    simp [markedEdge, Matrix.submatrix_apply, hi, hj]

private def endpointMap (s : Finset n) (a b : n) (ha : a ∈ s) (hb : b ∈ s) :
    Fin 2 ⊕ ↥((s.erase a).erase b) → ↥s :=
  Sum.elim
    (fun i => if i = 0 then ⟨a, ha⟩ else ⟨b, hb⟩)
    (fun i => ⟨i.val, Finset.mem_erase.mp (Finset.mem_erase.mp i.property).2 |>.2⟩)

/-- Put two distinct marked endpoints first and the remaining vertices afterward. -/
noncomputable def endpointEquiv (s : Finset n) (a b : n) (ha : a ∈ s) (hb : b ∈ s)
    (hab : a ≠ b) : (Fin 2 ⊕ ↥((s.erase a).erase b)) ≃ ↥s :=
  Equiv.ofBijective (endpointMap s a b ha hb) <| by
    constructor
    · intro x y h
      rcases x with i | i <;> rcases y with j | j
      · have he := congrArg Subtype.val h
        fin_cases i <;> fin_cases j <;> simp [endpointMap, hab, hab.symm] at he ⊢
      · have hea : j.val ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp j.property).2).1
        have heb : j.val ≠ b := (Finset.mem_erase.mp j.property).1
        have he := congrArg Subtype.val h
        fin_cases i <;> simp [endpointMap, hea.symm, heb.symm] at he
      · have hea : i.val ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp i.property).2).1
        have heb : i.val ≠ b := (Finset.mem_erase.mp i.property).1
        have he := congrArg Subtype.val h
        fin_cases j <;> simp [endpointMap, hea, heb] at he
      · exact congrArg Sum.inr (Subtype.ext (congrArg (fun w : ↥s => w.val) h))
    · intro x
      by_cases hxa : x.val = a
      · exact ⟨Sum.inl 0, Subtype.ext (by simp [endpointMap, hxa])⟩
      · by_cases hxb : x.val = b
        · exact ⟨Sum.inl 1, Subtype.ext (by simp [endpointMap, hxb])⟩
        · exact ⟨Sum.inr ⟨x.val, Finset.mem_erase.mpr ⟨hxb,
              Finset.mem_erase.mpr ⟨hxa, x.property⟩⟩⟩, rfl⟩

@[simp] theorem endpointEquiv_zero (s : Finset n) (a b : n) (ha : a ∈ s) (hb : b ∈ s)
    (hab : a ≠ b) : (endpointEquiv s a b ha hb hab (Sum.inl 0)).val = a := by
  simp [endpointEquiv, endpointMap]

@[simp] theorem endpointEquiv_one (s : Finset n) (a b : n) (ha : a ∈ s) (hb : b ∈ s)
    (hab : a ≠ b) : (endpointEquiv s a b ha hb hab (Sum.inl 1)).val = b := by
  simp [endpointEquiv, endpointMap]

@[simp] theorem endpointEquiv_inr (s : Finset n) (a b : n) (ha : a ∈ s) (hb : b ∈ s)
    (hab : a ≠ b) (i : ↥((s.erase a).erase b)) :
    (endpointEquiv s a b ha hb hab (Sum.inr i)).val = i.val := rfl

theorem principal_markedEdge_reindex {R : Type*} [Ring R] (s : Finset n)
    (a b : n) (ha : a ∈ s) (hb : b ∈ s) (hab : a ≠ b) :
    let e := endpointEquiv s a b ha hb hab
    (principal (markedEdge R a b) s).submatrix e e =
      Matrix.fromBlocks (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) R) 0 0 0 := by
  dsimp only
  apply Matrix.ext
  rintro (i | i) (j | j)
  · fin_cases i <;> fin_cases j <;>
      simp [markedEdge, Matrix.submatrix_apply, hab, hab.symm]
  · have hja : j.val ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp j.property).2).1
    have hjb : j.val ≠ b := (Finset.mem_erase.mp j.property).1
    fin_cases i <;> simp [markedEdge, Matrix.submatrix_apply, hja, hjb]
  · have hia : i.val ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp i.property).2).1
    have hib : i.val ≠ b := (Finset.mem_erase.mp i.property).1
    fin_cases j <;> simp [markedEdge, Matrix.submatrix_apply, hia, hib]
  · have hia : i.val ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp i.property).2).1
    have hib : i.val ≠ b := (Finset.mem_erase.mp i.property).1
    simp [markedEdge, Matrix.submatrix_apply, hia, hib]

end MatchingRank
