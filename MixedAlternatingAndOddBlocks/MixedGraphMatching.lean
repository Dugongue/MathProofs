import MixedGraphDet

/-!
# Matchings selected by the mixed determinant criterion

This file expresses the recursive deletion criterion as a finite set of marked
edges with pairwise disjoint endpoints and a nonsingular remaining principal block.
-/

open Finset Matrix

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

/-- The two endpoint vertices of a marked edge. -/
def markedEndpoints (e : n × n) : Finset n := {e.1, e.2}

/-- A selection of marked edges with disjoint endpoints in the given vertex set. -/
def IsMarkedMatching (es : List (n × n)) (s : Finset n) (M : Finset (n × n)) : Prop :=
  (∀ e ∈ M, e ∈ es ∧ e.1 ≠ e.2 ∧ markedEndpoints e ⊆ s) ∧
  ∀ e ∈ M, ∀ f ∈ M, e ≠ f → Disjoint (markedEndpoints e) (markedEndpoints f)

private theorem remaining_insert (s : Finset n) (a b : n) (M : Finset (n × n)) :
    s \ (insert (a,b) M).biUnion markedEndpoints =
      ((s.erase a).erase b) \ M.biUnion markedEndpoints := by
  ext x
  simp only [Finset.biUnion_insert, markedEndpoints, Finset.mem_sdiff, Finset.mem_union,
    Finset.mem_insert, Finset.mem_singleton, Finset.mem_erase]
  tauto

private theorem disjoint_of_subset_erased {a b : n} {s t : Finset n}
    (h : t ⊆ (s.erase a).erase b) : Disjoint (markedEndpoints (a,b)) t := by
  rw [Finset.disjoint_left]
  intro x hx ht
  have hxb := (Finset.mem_erase.mp (h ht)).1
  have hxa := (Finset.mem_erase.mp (Finset.mem_erase.mp (h ht)).2).1
  have he : x = a ∨ x = b :=
    (Finset.mem_insert.mp hx).imp_right Finset.mem_singleton.mp
  exact he.elim hxa hxb

private theorem subset_erased_of_disjoint {a b : n} {s t : Finset n} (h : t ⊆ s)
    (hd : Disjoint (markedEndpoints (a,b)) t) : t ⊆ (s.erase a).erase b := by
  intro x hx
  have hxa : x ≠ a := by
    intro he
    exact Finset.disjoint_left.mp hd (Finset.mem_insert.mpr (Or.inl he)) hx
  have hxb : x ≠ b := by
    intro he
    exact Finset.disjoint_left.mp hd
      (Finset.mem_insert.mpr (Or.inr (Finset.mem_singleton.mpr he))) hx
  exact Finset.mem_erase.mpr ⟨hxb, Finset.mem_erase.mpr ⟨hxa, h hx⟩⟩

theorem edgeDeletion_iff_exists_markedMatching (A : Matrix n n F)
    (es : List (n × n)) (s : Finset n) :
    EdgeDeletion A es s ↔
      ∃ M : Finset (n × n), IsMarkedMatching es s M ∧
        (principal A (s \ M.biUnion markedEndpoints)).det ≠ 0 := by
  induction es generalizing s with
  | nil =>
    change (principal A s).det ≠ 0 ↔ _
    constructor
    · intro h
      refine ⟨∅, by simp [IsMarkedMatching], ?_⟩
      have he : s \ (∅ : Finset (n × n)).biUnion markedEndpoints = s := by simp
      rwa [he]
    · rintro ⟨M, hM, hd⟩
      have h0 : M = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun e he =>
        List.not_mem_nil (hM.1 e he).1
      subst M
      have he : s \ (∅ : Finset (n × n)).biUnion markedEndpoints = s := by simp
      rwa [he] at hd
  | cons e es ih =>
    rcases e with ⟨a,b⟩
    change (EdgeDeletion A es s ∨
      (a ≠ b ∧ a ∈ s ∧ b ∈ s ∧ EdgeDeletion A es ((s.erase a).erase b))) ↔ _
    constructor
    · rintro (h | ⟨hab, ha, hb, h⟩)
      · obtain ⟨M, hM, hd⟩ := (ih s).mp h
        exact ⟨M, ⟨fun e he =>
          ⟨List.mem_cons_of_mem _ (hM.1 e he).1, (hM.1 e he).2⟩, hM.2⟩, hd⟩
      · obtain ⟨M, hM, hd⟩ := (ih ((s.erase a).erase b)).mp h
        have hss : (s.erase a).erase b ⊆ s := (Finset.erase_subset _ _).trans
          (Finset.erase_subset _ _)
        refine ⟨insert (a,b) M, ⟨?_, ?_⟩, ?_⟩
        · intro e he
          rcases Finset.mem_insert.mp he with (rfl | he)
          · refine ⟨List.mem_cons_self, hab, ?_⟩
            intro x hx
            rcases Finset.mem_insert.mp hx with (rfl | hx)
            · exact ha
            · rw [Finset.mem_singleton.mp hx]
              exact hb
          · have h := hM.1 e he
            exact ⟨List.mem_cons_of_mem _ h.1, h.2.1, h.2.2.trans hss⟩
        · intro e he f hf hne
          rcases Finset.mem_insert.mp he with (rfl | he) <;>
            rcases Finset.mem_insert.mp hf with (rfl | hf)
          · exact (hne rfl).elim
          · exact disjoint_of_subset_erased (hM.1 f hf).2.2
          · exact (disjoint_of_subset_erased (hM.1 e he).2.2).symm
          · exact hM.2 e he f hf hne
        · rwa [remaining_insert]
    · rintro ⟨M, hM, hd⟩
      by_cases he : (a,b) ∈ M
      · have hmark := hM.1 (a,b) he
        have ha : a ∈ s := hmark.2.2 (by simp [markedEndpoints])
        have hb : b ∈ s := hmark.2.2 (by simp [markedEndpoints])
        let T := M.erase (a,b)
        have hT : T ⊆ M := Finset.erase_subset _ _
        have hins : insert (a,b) T = M := Finset.insert_erase he
        refine Or.inr ⟨hmark.2.1, ha, hb, (ih ((s.erase a).erase b)).mpr ⟨T, ⟨?_, ?_⟩, ?_⟩⟩
        · intro f hf
          have hf' := hM.1 f (hT hf)
          have hfne : f ≠ (a,b) := (Finset.mem_erase.mp hf).1
          have hfes : f ∈ es := (List.mem_cons.mp hf'.1).resolve_left hfne
          refine ⟨hfes, hf'.2.1, ?_⟩
          exact subset_erased_of_disjoint hf'.2.2
            (hM.2 (a,b) he f (hT hf) hfne.symm)
        · intro e he f hf hne
          exact hM.2 e (hT he) f (hT hf) hne
        · rw [← remaining_insert, hins]
          exact hd
      · refine Or.inl ((ih s).mpr ⟨M, ⟨?_, hM.2⟩, hd⟩)
        intro f hf
        have hf' := hM.1 f hf
        exact ⟨(List.mem_cons.mp hf'.1).resolve_left (fun h => he (h ▸ hf)), hf'.2⟩

/-- Murota's full criterion over any field, with explicit independent edge variables. -/
theorem mixed_edge_det_nonzero_iff_exists_markedMatching (A : Matrix n n F)
    (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i)
    (es : List (n × n)) (s : Finset n) :
    (principal (mixedEdgeMatrix A es) s).det ≠ 0 ↔
      ∃ M : Finset (n × n), IsMarkedMatching es s M ∧
        (principal A (s \ M.biUnion markedEndpoints)).det ≠ 0 :=
  (mixed_edge_det_nonzero_iff A hdiag hskew es s).trans
    (edgeDeletion_iff_exists_markedMatching A es s)

end MatchingRank
