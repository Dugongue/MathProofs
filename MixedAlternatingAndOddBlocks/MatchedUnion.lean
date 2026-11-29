import MixedGraphMatching

/-!
# Adding an even matched vertex set

An independent marking on an even clique can cover every vertex. Combining such a
marking with the determinant certificate for a disjoint principal block preserves
nonsingularity. These are the matching steps in Geelen–Iwata, Proposition 3.2.
-/

open Finset Matrix

namespace MatchingRank

variable {n : Type*} [DecidableEq n]

/-- Between each two different vertices there is an available marked edge,
in at least one orientation. -/
def MarkedClique (es : List (n × n)) (s : Finset n) : Prop :=
  ∀ a ∈ s, ∀ b ∈ s, a ≠ b → ((a,b) ∈ es ∨ (b,a) ∈ es)

private theorem insert_edge_of_disjoint_selection {es : List (n × n)} {s : Finset n}
    {p : n × n} {M : Finset (n × n)}
    (hp : p ∈ es) (hpne : p.1 ≠ p.2) (hps : markedEndpoints p ⊆ s)
    (hM : IsMarkedMatching es (s \ markedEndpoints p) M) :
    IsMarkedMatching es s (insert p M) := by
  constructor
  · intro e he
    rcases Finset.mem_insert.mp he with (rfl | he)
    · exact ⟨hp, hpne, hps⟩
    · have h := hM.1 e he
      exact ⟨h.1, h.2.1, h.2.2.trans Finset.sdiff_subset⟩
  · intro e he f hf hne
    rcases Finset.mem_insert.mp he with (hep | hem) <;>
      rcases Finset.mem_insert.mp hf with (hfp | hfm)
    · exact (hne (hep.trans hfp.symm)).elim
    · rw [hep]
      exact ((Finset.subset_sdiff.mp (hM.1 f hfm).2.2).2).symm
    · rw [hfp]
      exact (Finset.subset_sdiff.mp (hM.1 e hem).2.2).2
    · exact hM.2 e hem f hfm hne

/-- Every even clique in the marked graph has a full marked matching. -/
theorem exists_perfect_markedMatching_of_even_clique (es : List (n × n)) (s : Finset n)
    (hc : MarkedClique es s) (heven : Even s.card) :
    ∃ M : Finset (n × n), IsMarkedMatching es s M ∧ M.biUnion markedEndpoints = s := by
  induction s using Finset.strongInduction with
  | H s ih =>
    obtain rfl | ⟨a, ha⟩ := s.eq_empty_or_nonempty
    · exact ⟨∅, by simp [IsMarkedMatching], by simp⟩
    have hpos : 0 < s.card := Finset.card_pos.mpr ⟨a,ha⟩
    have htwo : 2 ≤ s.card := by obtain ⟨k,hk⟩ := heven; omega
    have hs' : (s.erase a).Nonempty := by
      apply Finset.card_pos.mp
      rw [Finset.card_erase_of_mem ha]
      omega
    obtain ⟨b,hb⟩ := hs'
    have hab : a ≠ b := (Finset.mem_erase.mp hb).1.symm
    have hbs : b ∈ s := (Finset.mem_erase.mp hb).2
    have hp : ∃ p : n × n, p ∈ es ∧ p.1 ≠ p.2 ∧ markedEndpoints p = {a,b} := by
      rcases hc a ha b hbs hab with (hin | hin)
      · exact ⟨(a,b), hin, hab, rfl⟩
      · exact ⟨(b,a), hin, hab.symm, Finset.pair_comm _ _⟩
    obtain ⟨p,hp,hpne,hend⟩ := hp
    have hks : markedEndpoints p ⊆ s := by
      rw [hend]
      intro x hx
      rcases Finset.mem_insert.mp hx with (rfl | hx)
      · exact ha
      · rw [Finset.mem_singleton.mp hx]
        exact hbs
    let r := s \ markedEndpoints p
    have hsubset : r ⊆ s := Finset.sdiff_subset
    have hss : r ⊂ s := Finset.sdiff_ssubset hks (by rw [hend]; simp)
    have hrc : MarkedClique es r :=
      fun x hx y hy hxy => hc x (hsubset hx) y (hsubset hy) hxy
    have hre : Even r.card := by
      change Even (s \ markedEndpoints p).card
      rw [Finset.card_sdiff_of_subset hks, hend, Finset.card_pair hab]
      obtain ⟨k,hk⟩ := heven
      exact ⟨k-1, by omega⟩
    obtain ⟨M,hM,hcover⟩ := ih r hss hrc hre
    refine ⟨insert p M, insert_edge_of_disjoint_selection hp hpne hks hM, ?_⟩
    rw [Finset.biUnion_insert, hcover]
    ext v
    simp only [Finset.mem_union, r, Finset.mem_sdiff]
    exact ⟨fun h => h.elim (fun hv => hks hv) And.left,
      fun h => by by_cases hv : v ∈ markedEndpoints p
                  · exact Or.inl hv
                  · exact Or.inr ⟨h,hv⟩⟩

/-- Adjoining a disjoint fully matched set preserves the nonzero principal determinant
of a mixed alternating matrix. -/
theorem mixed_det_union_ne_zero_of_perfect_matching {F : Type*} [Field F]
    (A : Matrix n n F) (hdiag : ∀ i, A i i = 0) (hskew : ∀ i j, A i j = -A j i)
    (es : List (n × n)) (s t : Finset n) (hst : Disjoint s t)
    (hs : (principal (mixedEdgeMatrix A es) s).det ≠ 0)
    (M : Finset (n × n)) (hM : IsMarkedMatching es t M)
    (hcover : M.biUnion markedEndpoints = t) :
    (principal (mixedEdgeMatrix A es) (s ∪ t)).det ≠ 0 := by
  have hcriterion := mixed_edge_det_nonzero_iff_exists_markedMatching A hdiag hskew es
  obtain ⟨N,hN,hd⟩ := (hcriterion s).mp hs
  refine (hcriterion (s ∪ t)).mpr ⟨N ∪ M, ⟨?_, ?_⟩, ?_⟩
  · intro e he
    rcases Finset.mem_union.mp he with (he | he)
    · have h := hN.1 e he
      exact ⟨h.1,h.2.1,h.2.2.trans Finset.subset_union_left⟩
    · have h := hM.1 e he
      exact ⟨h.1,h.2.1,h.2.2.trans Finset.subset_union_right⟩
  · intro e he f hf hne
    rcases Finset.mem_union.mp he with (he | he) <;>
      rcases Finset.mem_union.mp hf with (hf | hf)
    · exact hN.2 e he f hf hne
    · exact hst.mono (hN.1 e he).2.2 (hM.1 f hf).2.2
    · exact hst.symm.mono (hM.1 e he).2.2 (hN.1 f hf).2.2
    · exact hM.2 e he f hf hne
  · have hres : (s ∪ t) \ (N ∪ M).biUnion markedEndpoints =
        s \ N.biUnion markedEndpoints := by
      rw [Finset.union_biUnion, hcover]
      ext x
      simp only [Finset.mem_sdiff, Finset.mem_union]
      have h : ¬ (x ∈ s ∧ x ∈ t) := fun hxt => Finset.disjoint_left.mp hst hxt.1 hxt.2
      tauto
    rwa [hres]

end MatchingRank
