import Mathlib.Topology.CantorBendixson
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Exact cylinder hits of Cantor–Bendixson derivatives

The finite-neighborhood lemma is copied from Google DeepMind, Formal Papers,
`PaperLib/Topology/Sets/CantorBendixson.lean` at
91adefe6461210c45db016e24d90cbff62062886, Apache License 2.0.
-/

open Set Filter Topology
open scoped CantorBendixson

namespace ManinPostpaperRays

private theorem not_mem_derivedSet_of_inter_finite {X : Type*} [TopologicalSpace X]
    [T1Space X] {A U : Set X} (hU : IsOpen U) {x : X}
    (hxU : x ∈ U) (hfin : (U ∩ A).Finite) : x ∉ derivedSet A := by
  intro hx
  have hV_open : IsOpen (U \ ((U ∩ A) \ {x})) :=
    hU.sdiff (hfin.subset Set.sdiff_subset).isClosed
  have hxV : x ∈ U \ ((U ∩ A) \ {x}) := ⟨hxU, fun h ↦ h.2 rfl⟩
  rw [mem_derivedSet, accPt_iff_frequently, frequently_nhds_iff] at hx
  obtain ⟨y, hyV, hyne, hyA⟩ := hx _ hxV hV_open
  exact hyV.2 ⟨⟨hyV.1, hyA⟩, hyne⟩

/-- The successor observation of a compact set in a clopen window tests infinitude. -/
theorem derived_hit_iff_infinite {X : Type*} [TopologicalSpace X] [T1Space X]
    {K U : Set X} (hK : IsCompact K) (hU : IsClopen U) :
    (U ∩ derivedSet K).Nonempty ↔ (U ∩ K).Infinite := by
  constructor
  · rintro ⟨x, hxU, hx⟩ hfin
    exact not_mem_derivedSet_of_inter_finite hU.2 hxU hfin hx
  · intro hinf
    have hc : IsCompact (U ∩ K) := hK.inter_left hU.1
    obtain ⟨x, hx, ha⟩ := hinf.exists_accPt_of_subset_isCompact hc Subset.rfl
    exact ⟨x, hx.1, derivedSet_mono _ _ inter_subset_right ha⟩

abbrev Tape := ℕ → Fin 2

/-- `n` is the common length of the extending words. Distinct length-`n` cylinders
are disjoint, so the chosen centers give the paper's incompatible word certificates. -/
def SplitTest (K : Set Tape) (x : Tape) (d m : ℕ) : Prop :=
  ∃ n ≥ d, ∃ y : Fin m → Tape,
    (∀ i, y i ∈ K ∩ PiNat.cylinder x d) ∧
      Pairwise fun i j => Disjoint (PiNat.cylinder (y i) n) (PiNat.cylinder (y j) n)

private theorem cylinder_isClopen (x : Tape) (n : ℕ) : IsClopen (PiNat.cylinder x n) := by
  refine ⟨?_, PiNat.isOpen_cylinder _ _ _⟩
  rw [PiNat.cylinder_eq_pi]
  exact isClosed_set_pi fun _ _ => isClosed_singleton

/-- Any finite family of distinct tapes can be separated at a common finite depth. -/
private theorem finite_separation {m : ℕ} {y : Fin m → Tape} (hy : Function.Injective y) (d : ℕ) :
    ∃ n ≥ d, Pairwise fun i j => Disjoint (PiNat.cylinder (y i) n) (PiNat.cylinder (y j) n) := by
  classical
  let coord (ij : Fin m × Fin m) := PiNat.firstDiff (y ij.1) (y ij.2)
  let n := max d ((Finset.univ.sup coord) + 1)
  refine ⟨n, le_max_left .., ?_⟩
  intro i j hij
  have hne : y i ≠ y j := fun h => hij (hy h)
  have hlt : coord (i,j) < n :=
    lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := coord) (Finset.mem_univ (i,j))))
      (le_max_right ..)
  refine Set.disjoint_left.mpr fun z hzi hzj => PiNat.apply_firstDiff_ne hne ?_
  exact ((hzi _ hlt).symm.trans (hzj _ hlt))

/-- The occupied cylinder test used by the derivative certificate is exact. -/
theorem derived_cylinder_hit_iff (K : Set Tape) (hK : IsCompact K) (x : Tape) (d : ℕ) :
    (PiNat.cylinder x d ∩ derivedSet K).Nonempty ↔ ∀ m, SplitTest K x d m := by
  rw [derived_hit_iff_infinite hK (cylinder_isClopen x d), inter_comm]
  constructor
  · intro hinf m
    let e := Set.Infinite.natEmbedding _ hinf
    let y (i : Fin m) : Tape := (e i).val
    have hy : Function.Injective y := fun _ _ h => Fin.ext (e.injective (Subtype.ext h))
    obtain ⟨n, hdn, hn⟩ := finite_separation hy d
    exact ⟨n, hdn, y, fun i => (e i).property, hn⟩
  · intro h hfin
    classical
    let := hfin.fintype
    obtain ⟨n, _, y, hy, hd⟩ := h (Fintype.card ↑(K ∩ PiNat.cylinder x d) + 1)
    let v : Fin (Fintype.card ↑(K ∩ PiNat.cylinder x d) + 1) → ↑(K ∩ PiNat.cylinder x d) :=
      fun i => ⟨y i, hy i⟩
    have hv : Function.Injective v := by
      intro i j hEq
      by_contra hne
      have eq : y i = y j := congrArg Subtype.val hEq
      exact Set.disjoint_left.mp (hd hne) (PiNat.self_mem_cylinder _ _) (by rw [eq]; exact PiNat.self_mem_cylinder _ _)
    have hle := Fintype.card_le_of_injective v hv
    simp only [Fintype.card_fin] at hle
    exact Nat.not_succ_le_self _ hle

/-- An equivalent certificate uses only finite words and their hit bits. -/
theorem splitTest_iff_finite_words (K : Set Tape) (x : Tape) (d m : ℕ) :
    SplitTest K x d m ↔
      ∃ n ≥ d, ∃ w : Fin m ↪ (Fin n → Fin 2),
        ∀ i, ∃ y ∈ K ∩ PiNat.cylinder x d, ∀ j : Fin n, y j = w i j := by
  constructor
  · rintro ⟨n, hn, y, hy, hd⟩
    let w (i : Fin m) (j : Fin n) := y i j
    have hw : Function.Injective w := by
      intro i j h
      by_contra hne
      have hm : y i ∈ PiNat.cylinder (y j) n := fun k hk => congrFun h ⟨k, hk⟩
      exact Set.disjoint_left.mp (hd hne) (PiNat.self_mem_cylinder _ _) hm
    exact ⟨n, hn, ⟨w, hw⟩, fun i => ⟨y i, hy i, fun _ => rfl⟩⟩
  · rintro ⟨n, hn, w, h⟩
    choose y hy hw using h
    refine ⟨n, hn, y, hy, fun i j hne => Set.disjoint_left.mpr ?_⟩
    intro z hzI hzJ
    apply hne
    exact w.injective (funext fun k =>
      (hw i k).symm.trans (((hzI k k.isLt).symm.trans (hzJ k k.isLt)).trans (hw j k)))

/-- Product cylinders separate a closed set from its exterior. -/
theorem mem_closed_iff_prefix_hits {K : Set Tape} (hK : IsClosed K) (x : Tape) :
    x ∈ K ↔ ∀ d, (PiNat.cylinder x d ∩ K).Nonempty := by
  refine ⟨fun hx d => ⟨x, PiNat.self_mem_cylinder _ _, hx⟩, ?_⟩
  intro H
  by_contra hx
  obtain ⟨U, ⟨y, d, rfl⟩, hxU, hU⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ => Fin 2).exists_subset_of_mem_open
      (show x ∈ Kᶜ from hx) hK.isOpen_compl
  have hC := PiNat.mem_cylinder_iff_eq.mp hxU
  obtain ⟨z, hzC, hzK⟩ := H d
  exact hU (hC ▸ hzC) hzK

private theorem iterated_eq_inter (K : Set Tape) (a : Ordinal) :
    Kᵈ[a] = K ∩ ⋂ b : Set.Iio a, relDerivedSet Kᵈ[b.val] := by
  ext x
  conv_lhs => rw [CantorBendixson.iteratedDerivedSet, OrdinalApprox.gfpApprox]
  change (x ∈ K ∧ x ∈ ⋂ b, ⋂ (_ : b < a), relDerivedSet Kᵈ[b]) ↔ _
  simp only [Set.mem_iInter, Set.mem_inter_iff]
  exact and_congr_right' ⟨fun h b => h b.1 b.2, fun h b hb => h ⟨b, hb⟩⟩

def Hit (K : Set Tape) (x : Tape) (d : ℕ) : Prop :=
  (PiNat.cylinder x d ∩ K).Nonempty

/-- At every ordinal, the hit table obeys the all-predecessor equation from RankAudit §1. -/
theorem hit_iterated_iff (K : Set Tape) (hK : IsClosed K) (a : Ordinal) (x : Tape) (d : ℕ) :
    Hit Kᵈ[a] x d ↔ Hit K x d ∧ ∀ b < a, ∀ m, SplitTest Kᵈ[b] x d m := by
  let U := PiNat.cylinder x d
  have hc := cylinder_isClopen x d
  have hd (b : Ordinal) := CantorBendixson.isClosed_iteratedDerivedSet hK (a := b)
  have eqb (b : Ordinal) : relDerivedSet Kᵈ[b] = derivedSet Kᵈ[b] := (hd b).relDerivedSet_eq
  have hcut (b : Ordinal) : (U ∩ relDerivedSet Kᵈ[b]).Nonempty ↔
      ∀ m, SplitTest Kᵈ[b] x d m := by
    rw [eqb]
    exact derived_cylinder_hit_iff _ (hd b).isCompact _ _
  constructor
  · rintro ⟨z, hzU, hz⟩
    have hzK : z ∈ K ∩ ⋂ b : Set.Iio a, relDerivedSet Kᵈ[b.val] := iterated_eq_inter K a ▸ hz
    refine ⟨⟨z, hzU, hzK.1⟩, fun b hb => (hcut b).mp ⟨z, hzU, ?_⟩⟩
    exact Set.mem_iInter.mp hzK.2 ⟨b, hb⟩
  · rintro ⟨h0, hall⟩
    by_cases ha : a = 0
    · simpa [ha, CantorBendixson.iteratedDerivedSet_zero] using h0
    let _ : Nonempty (Set.Iio a) := ⟨⟨0, bot_lt_iff_ne_bot.mpr ha⟩⟩
    let S (b : Set.Iio a) := U ∩ relDerivedSet Kᵈ[b.val]
    have hcl (b : Set.Iio a) : IsClosed (S b) :=
      hc.1.inter (by rw [eqb]; exact isClosed_derivedSet _)
    have antS : Antitone S := fun b c hbc => inter_subset_inter_right _
      (relDerivedSet.monotone (CantorBendixson.iteratedDerivedSet_antitone K hbc))
    have hdir : Directed (fun A B : Set Tape => A ⊇ B) S := fun b c =>
      ⟨max b c, antS (le_max_left _ _), antS (le_max_right _ _)⟩
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed S hdir
      (fun b => (hcut b.val).mpr (hall b.val b.property)) (fun b => (hcl b).isCompact) hcl
    have allz := Set.mem_iInter.mp hz
    let b0 : Set.Iio a := Classical.choice inferInstance
    refine ⟨z, (allz b0).1, ?_⟩
    rw [iterated_eq_inter]
    have hzK := CantorBendixson.iteratedDerivedSet_antitone K (show 0 ≤ b0.val from bot_le)
      (relDerivedSet_subset (allz b0).2)
    exact ⟨by simpa using hzK, Set.mem_iInter.mpr fun b => (allz b).2⟩

/-- The topological recurrence uniquely identifies the stage sets once their finite split tests
are read from their cylinder-hit tables. All stage sets are required to be closed. -/
theorem stage_sets_unique {K : Set Tape} (hK : IsClosed K) (S : Ordinal → Set Tape)
    (hclosed : ∀ a, IsClosed (S a))
    (hrec : ∀ a x d, Hit (S a) x d ↔ Hit K x d ∧ ∀ b < a, ∀ m, SplitTest (S b) x d m) :
    ∀ a, S a = Kᵈ[a] := by
  intro a
  induction a using Ordinal.lt_wf.induction with
  | h a ih =>
    ext x
    rw [mem_closed_iff_prefix_hits (hclosed a),
      mem_closed_iff_prefix_hits (CantorBendixson.isClosed_iteratedDerivedSet hK a)]
    apply forall_congr'
    intro d
    change Hit (S a) x d ↔ Hit Kᵈ[a] x d
    rw [hrec, hit_iterated_iff K hK]
    constructor <;> rintro ⟨h, H⟩ <;> refine ⟨h, fun b hb m => ?_⟩
    · simpa only [ih b hb] using H b hb m
    · simpa only [ih b hb] using H b hb m

end ManinPostpaperRays

#print axioms ManinPostpaperRays.derived_hit_iff_infinite
#print axioms ManinPostpaperRays.derived_cylinder_hit_iff
#print axioms ManinPostpaperRays.splitTest_iff_finite_words
#print axioms ManinPostpaperRays.hit_iterated_iff
#print axioms ManinPostpaperRays.stage_sets_unique
