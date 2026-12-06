import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Basic

/-!
# Exact finite splitting-cap monitor height after a puncture

A word is a nonempty finite vector of natural numbers. A stream passes the finite monitor if
none of its prefixes is a rejected word. For rejected tests closed under lowering coordinates,
the least height cap, including the fixed unit, is the maximum of one and the successor of the
largest minimum coordinate of a rejected word. The constant stream at this cap is optimal.
-/

namespace ManinPuncture

abbrev Word := Σ n : ℕ, Fin (n + 1) → ℕ

def weight (w : Word) : ℕ := ∑ i, (w.2 i + 1)

def minCoord (w : Word) : ℕ := Finset.univ.inf' Finset.univ_nonempty w.2

def ClosedUnderLowering (bad : Finset Word) : Prop :=
  ∀ w ∈ bad, ∀ v : Fin (w.1 + 1) → ℕ, (∀ i, v i ≤ w.2 i) →
    (⟨w.1, v⟩ : Word) ∈ bad

def passes (bad : Finset Word) (H : ℕ → ℕ) : Prop :=
  ∀ w ∈ bad, ¬ ∀ i : Fin (w.1 + 1), H i = w.2 i

def optimumHeight (bad : Finset Word) : ℕ :=
  max 1 (bad.sup fun w => minCoord w + 1)

private theorem le_minCoord_iff (B : ℕ) (w : Word) :
    B ≤ minCoord w ↔ ∀ i, B ≤ w.2 i := by
  simp [minCoord, Finset.le_inf'_iff]

private theorem weight_strict (w : Word) (v : Fin (w.1 + 1) → ℕ)
    (hle : ∀ i, v i ≤ w.2 i) (hne : v ≠ w.2) : weight ⟨w.1, v⟩ < weight w := by
  classical
  have hlt : ∃ i, v i < w.2 i := by
    by_contra h
    apply hne
    ext i
    exact le_antisymm (hle i) (Nat.le_of_not_gt fun hi => h ⟨i, hi⟩)
  obtain ⟨i, hi⟩ := hlt
  exact Finset.sum_lt_sum (fun j _ => Nat.add_le_add_right (hle j) 1)
    ⟨i, Finset.mem_univ i, Nat.add_lt_add_right hi 1⟩

/-- A finite initial segment of the weight ordering is sufficient for downward closure of
its rejected subfamily. The acceptance test must be increasing at each fixed length. -/
theorem rejected_closed_under_lowering (tests : Finset Word) (accepts : Word → Prop)
    [DecidablePred accepts]
    (hprefix : ∀ w ∈ tests, ∀ u, weight u < weight w → u ∈ tests)
    (hmono : ∀ (w : Word) (v : Fin (w.1 + 1) → ℕ),
      (∀ i, v i ≤ w.2 i) → accepts ⟨w.1, v⟩ → accepts w) :
    ClosedUnderLowering (tests.filter fun w => ¬ accepts w) := by
  classical
  intro w hw v hle
  obtain ⟨hwt, hwa⟩ := Finset.mem_filter.mp hw
  change ¬ accepts w at hwa
  by_cases heq : v = w.2
  · subst v
    exact hw
  · exact Finset.mem_filter.mpr
      ⟨hprefix w hwt _ (weight_strict w v hle heq), fun ha => hwa (hmono w v hle ha)⟩

/-- The explicit threshold always reconstructs a passing stream at every adequate cap. -/
theorem constant_passes (bad : Finset Word) {B : ℕ} (hB : optimumHeight bad ≤ B) :
    passes bad (fun _ => B) := by
  intro w hw heq
  have hmin : B ≤ minCoord w := (le_minCoord_iff B w).mpr fun i => (heq i).le
  have hbound : minCoord w + 1 ≤ B :=
    (Finset.le_sup (f := fun w => minCoord w + 1) hw).trans
      ((le_max_right _ _).trans hB)
  omega

/-- Exact existence criterion for all height caps on a punctured finite monitor. The output is an
actual infinite stream, with the finite avoidance tests and the fixed unit both enforced. -/
theorem exists_bounded_passes_iff (bad : Finset Word) (hclosed : ClosedUnderLowering bad) (B : ℕ) :
    (∃ H : ℕ → ℕ, passes bad H ∧ 1 ≤ B ∧ ∀ i, H i ≤ B) ↔ optimumHeight bad ≤ B := by
  constructor
  · rintro ⟨H, hH, hunit, hle⟩
    refine max_le hunit (Finset.sup_le fun w hw => ?_)
    by_contra hn
    have hmin : B ≤ minCoord w := by omega
    let v (i : Fin (w.1 + 1)) := H i
    have hv : ∀ i, v i ≤ w.2 i := fun i =>
      (hle i).trans ((le_minCoord_iff B w).mp hmin i)
    exact hH ⟨w.1, v⟩ (hclosed w hw v hv) fun _ => rfl
  · intro hB
    exact ⟨fun _ => B, constant_passes bad hB, (le_max_left _ _).trans hB, fun _ => le_rfl⟩

/-- The ordinary weight-ordered splitting tests and their monotone acceptance predicate instantiate
the complete height formula. -/
theorem weight_ordered_monitor_height (tests : Finset Word) (accepts : Word → Prop)
    [DecidablePred accepts]
    (hprefix : ∀ w ∈ tests, ∀ u, weight u < weight w → u ∈ tests)
    (hmono : ∀ (w : Word) (v : Fin (w.1 + 1) → ℕ),
      (∀ i, v i ≤ w.2 i) → accepts ⟨w.1, v⟩ → accepts w) (B : ℕ) :
    let bad := tests.filter fun w => ¬ accepts w
    (∃ H : ℕ → ℕ, passes bad H ∧ 1 ≤ B ∧ ∀ i, H i ≤ B) ↔
      max 1 (bad.sup fun w => minCoord w + 1) ≤ B :=
  exists_bounded_passes_iff _ (rejected_closed_under_lowering tests accepts hprefix hmono) B

open Classical in
/-- Only constant rejected words are needed for the optimum. This identifies the closed form
with the chapter's maximum over lengths of the first permitted constant cap, truncated by the
number of constant words examined at that length. -/
theorem optimumHeight_eq_constant_tests (bad : Finset Word) (hclosed : ClosedUnderLowering bad) :
    optimumHeight bad = optimumHeight (bad.filter fun w => ∀ i, w.2 i = minCoord w) := by
  unfold optimumHeight
  apply congrArg (max 1)
  apply le_antisymm
  · refine Finset.sup_le fun w hw => ?_
    let v : Word := ⟨w.1, fun _ => minCoord w⟩
    have hv : v ∈ bad := hclosed w hw _ ((le_minCoord_iff _ _).mp le_rfl)
    have hmin : minCoord v = minCoord w := by simp [minCoord, v, Finset.inf'_const]
    have hv' : v ∈ bad.filter (fun w => ∀ i, w.2 i = minCoord w) :=
      Finset.mem_filter.mpr ⟨hv, fun _ => hmin.symm⟩
    simpa only [hmin] using (Finset.le_sup (f := fun w => minCoord w + 1) hv')
  · exact Finset.sup_le fun w hw => Finset.le_sup (f := fun t => minCoord t + 1) (Finset.mem_of_mem_filter w hw)

end ManinPuncture

#print axioms ManinPuncture.rejected_closed_under_lowering
#print axioms ManinPuncture.constant_passes
#print axioms ManinPuncture.exists_bounded_passes_iff
#print axioms ManinPuncture.weight_ordered_monitor_height
#print axioms ManinPuncture.optimumHeight_eq_constant_tests
