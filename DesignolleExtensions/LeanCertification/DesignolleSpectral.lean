import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

open scoped BigOperators Matrix ComplexOrder

namespace DesignolleFormal

/-- A Hermitian cycle defect has nonnegative real trace square. -/
theorem trace_cycle_defect_sq_nonneg {ι : Type*} [Fintype ι]
    (D : Matrix ι ι ℂ) (hD : D.IsHermitian) :
    0 ≤ (Matrix.trace (D * D)).re := by
  have hp : (D * D).PosSemidef := by
    simpa only [hD.eq] using Matrix.posSemidef_conjTranspose_mul_self D
  exact (Complex.nonneg_iff.mp hp.trace_nonneg).1

/-- A Hermitian cycle defect with zero trace square vanishes as a matrix. -/
theorem cycle_defect_zero_of_trace_sq_zero {ι : Type*} [Fintype ι]
    (D : Matrix ι ι ℂ) (hD : D.IsHermitian)
    (h : (Matrix.trace (D * D)).re = 0) : D = 0 := by
  have hp : (D * D).PosSemidef := by
    simpa only [hD.eq] using Matrix.posSemidef_conjTranspose_mul_self D
  have hn := Complex.nonneg_iff.mp hp.trace_nonneg
  have hz : Matrix.trace (D * D) = 0 := Complex.ext h hn.2.symm
  apply Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp
  simpa only [hD.eq] using hz

/-- A positive weighted sum of Hermitian trace squares detects every defect
when it is zero, including every outcome of a finite uniform average. -/
theorem cycle_defects_zero_of_weighted_trace_sum_zero
    {ι α : Type*} [Fintype ι] [Fintype α]
    (D : α → Matrix ι ι ℂ) (w : α → ℝ) (hD : ∀ a, (D a).IsHermitian)
    (hw : ∀ a, 0 < w a)
    (h : ∑ a, w a * (Matrix.trace (D a * D a)).re = 0) :
    ∀ a, D a = 0 := by
  have hn : ∀ a ∈ Finset.univ, 0 ≤ w a * (Matrix.trace (D a * D a)).re :=
    fun a _ => mul_nonneg (hw a).le (trace_cycle_defect_sq_nonneg (D a) (hD a))
  intro a
  have hwa := (Finset.sum_eq_zero_iff_of_nonneg hn).mp h a (Finset.mem_univ a)
  exact cycle_defect_zero_of_trace_sq_zero (D a) (hD a)
    ((mul_eq_zero.mp hwa).resolve_left (ne_of_gt (hw a)))

/-- Induction closes the cycle identities from the first-defect trace-square
identity and benchmark equality at every order. The identity is an input. -/
theorem all_cycle_defects_zero_of_first_defect_identity
    {ι α : Type*} [Fintype ι] [Fintype α] (D : ℕ → α → Matrix ι ι ℂ)
    (w : ℕ → α → ℝ) (actual benchmark : ℕ → ℝ)
    (hD : ∀ m a, (D m a).IsHermitian) (hw : ∀ m a, 0 < w m a)
    (hmom : ∀ m, actual m = benchmark m)
    (hfirst : ∀ m, (∀ j < m, ∀ a, D j a = 0) →
      actual m - benchmark m = ∑ a, w m a * (Matrix.trace (D m a * D m a)).re) :
    ∀ m a, D m a = 0 := by
  intro m
  induction m using Nat.strong_induction_on with
  | h m ih =>
    have hs := hfirst m ih
    rw [hmom m, sub_self] at hs
    exact cycle_defects_zero_of_weighted_trace_sum_zero (D m) (w m) (hD m) (hw m) hs.symm

/-- The iterated outcome sum of an ordered word with independently chosen
labels. The factors may belong to a noncommutative semiring. -/
def orderedOutcomeSum {α R : Type*} [Fintype α] [Semiring R] :
    List (α → R) → R
  | [] => 1
  | P :: rest => ∑ a, P a * orderedOutcomeSum rest

/-- Independent outcome averaging of each factor can be done individually.
For scaled projectors summing to c, the averaged word is c to its length. -/
theorem orderedOutcomeSum_eq_pow {α R : Type*} [Fintype α] [Semiring R]
    (c : R) (factors : List (α → R))
    (h : ∀ P ∈ factors, ∑ a, P a = c) :
    orderedOutcomeSum factors = c ^ factors.length := by
  induction factors with
  | nil => simp [orderedOutcomeSum]
  | cons P rest ih =>
    have hP := h P (by simp)
    have hrest : ∀ Q ∈ rest, ∑ a, Q a = c := fun Q hQ => h Q (by simp [hQ])
    simp only [orderedOutcomeSum, ← Finset.sum_mul, hP, ih hrest, List.length_cons, pow_succ']

/-- The support calculation in the singleton recurrence. The discrepancy
is zero on supports smaller than m. At degree at most 2m, the only remaining
possible support has size m with exponent two on each variable. -/
theorem coefficient_zero_except_double_support
    {ι R : Type*} [DecidableEq ι] [MulZeroClass R]
    (C : Finset ι → (ι → ℕ) → R) (factor : Finset ι → (ι → ℕ) → ι → R)
    (m : ℕ) (hsmall : ∀ s e, s.card < m → C s e = 0)
    (hstep : ∀ s e i, i ∈ s → e i = 1 → C s e = factor s e i * C (s.erase i) e)
    (s : Finset ι) (e : ι → ℕ) (hpos : ∀ i ∈ s, 0 < e i)
    (hdeg : s.sum e ≤ 2 * m)
    (hshape : ¬ (s.card = m ∧ ∀ i ∈ s, e i = 2)) :
    C s e = 0 := by
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    by_cases hcard : s.card < m
    · exact hsmall s e hcard
    by_cases hone : ∃ i ∈ s, e i = 1
    · obtain ⟨i, hi, hei⟩ := hone
      have hs : (s.erase i).sum e + e i = s.sum e := Finset.sum_erase_add s e hi
      have hedeg : (s.erase i).sum e < 2 * m := by omega
      have heshape : ¬ ((s.erase i).card = m ∧ ∀ j ∈ s.erase i, e j = 2) := by
        rintro ⟨hc, ha⟩
        have hh : (s.erase i).sum e = 2 * m := by
          calc
            (s.erase i).sum e = ∑ _j ∈ s.erase i, (2 : ℕ) := Finset.sum_congr rfl ha
            _ = 2 * m := by simp [hc, Nat.mul_comm]
        exact (Nat.ne_of_lt hedeg) hh
      rw [hstep s e i hi hei, ih (s.erase i) (Finset.erase_ssubset hi)
        (fun j hj => hpos j (Finset.mem_of_mem_erase hj)) hedeg.le heshape, mul_zero]
    · have htwo : ∀ i ∈ s, 2 ≤ e i := by
        intro i hi
        have hi0 := hpos i hi
        have hi1 : e i ≠ 1 := fun h => hone ⟨i, hi, h⟩
        omega
      have hsum : 2 * s.card ≤ s.sum e := by
        simpa [Nat.mul_comm] using
          (Finset.sum_le_sum htwo : (∑ _i ∈ s, (2 : ℕ)) ≤ s.sum e)
      have hc : s.card = m := by omega
      exfalso
      apply hshape
      refine ⟨hc, ?_⟩
      intro i hi
      have hi2 := htwo i hi
      have hres : 2 * (s.erase i).card ≤ (s.erase i).sum e := by
        have hh : (∑ _j ∈ s.erase i, (2 : ℕ)) ≤ (s.erase i).sum e :=
          Finset.sum_le_sum fun j hj => htwo j (Finset.mem_of_mem_erase hj)
        simpa [Nat.mul_comm] using hh
      have hs : (s.erase i).sum e + e i = s.sum e := Finset.sum_erase_add s e hi
      have hce := Finset.card_erase_of_mem hi
      omega

/-- Centering the conditional average of the non-anchor factors removes a
scalar baseline after compression by a fixed idempotent anchor. -/
theorem anchored_outcome_centering {α R : Type*} [Fintype α] [Ring R]
    (factors : List (α → R)) (p c : R) (hp : p * p = p)
    (h : ∀ P ∈ factors, ∑ a, P a = c)
    (hc : Commute p c) :
    p * orderedOutcomeSum factors * p - c ^ factors.length * p = 0 := by
  rw [orderedOutcomeSum_eq_pow c factors h, (hc.pow_right factors.length).eq,
    mul_assoc, hp, sub_self]

section PairMoment

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The exact fourth moment of two idempotents in terms of their two
alternating cyclic words. No commutativity of the idempotents is assumed. -/
theorem trace_fourth_add_idempotents (P Q : Matrix ι ι ℂ)
    (hP : P * P = P) (hQ : Q * Q = Q) :
    Matrix.trace ((P + Q) ^ 4) =
      Matrix.trace P + Matrix.trace Q +
      12 * Matrix.trace (P * Q) + 2 * Matrix.trace (P * (Q * (P * Q))) := by
  have hQP : Matrix.trace (Q * P) = Matrix.trace (P * Q) := Matrix.trace_mul_comm Q P
  have hPQP : Matrix.trace (P * (Q * P)) = Matrix.trace (P * Q) := by
    rw [← Matrix.mul_assoc, Matrix.trace_mul_cycle, hP]
  have hQPQ : Matrix.trace (Q * (P * Q)) = Matrix.trace (P * Q) := by
    rw [← Matrix.mul_assoc, Matrix.trace_mul_cycle, hQ, hQP]
  have hAlt : Matrix.trace (Q * (P * (Q * P))) =
      Matrix.trace (P * (Q * (P * Q))) := by
    rw [Matrix.trace_mul_comm Q]
    simp only [Matrix.mul_assoc]
  simp only [pow_succ, pow_zero, one_mul, mul_add, add_mul, Matrix.mul_assoc,
    hP, hQ, Matrix.trace_add, hQP, hPQP, hQPQ, hAlt]
  ring

/-- The first-defect square expansion for a pair of idempotents. -/
theorem trace_pair_defect_sq (P Q : Matrix ι ι ℂ) (c : ℂ)
    (hP : P * P = P) :
    Matrix.trace ((P * (Q * P) - c • P) * (P * (Q * P) - c • P)) =
      Matrix.trace (P * (Q * (P * Q))) -
        2 * c * Matrix.trace (P * Q) + c ^ 2 * Matrix.trace P := by
  have hPP (A : Matrix ι ι ℂ) : P * (P * A) = P * A := by rw [← Matrix.mul_assoc, hP]
  have hPQP : Matrix.trace (P * (Q * P)) = Matrix.trace (P * Q) := by
    rw [← Matrix.mul_assoc, Matrix.trace_mul_cycle, hP]
  have hAlt : Matrix.trace (P * (Q * (P * (Q * P)))) =
      Matrix.trace (P * (Q * (P * Q))) := by
    rw [Matrix.trace_mul_comm P]
    simp only [Matrix.mul_assoc]
    rw [Matrix.trace_mul_comm Q]
    simp only [Matrix.mul_assoc, hPP]
  simp only [sub_mul, mul_sub, Matrix.trace_sub, smul_mul_assoc, mul_smul_comm,
    Matrix.trace_smul, smul_eq_mul, Matrix.mul_assoc, hP, hPP, hPQP, hAlt]
  ring

/-- A pointwise form of the two-setting first-defect moment identity.
The terms outside the trace square are precisely those fixed by one-label
completeness when averaging the two chosen outcomes independently. -/
theorem trace_fourth_add_eq_pair_defect (P Q : Matrix ι ι ℂ) (c : ℂ)
    (hP : P * P = P) (hQ : Q * Q = Q) :
    Matrix.trace ((P + Q) ^ 4) =
      (1 - 2 * c ^ 2) * Matrix.trace P + Matrix.trace Q +
      (12 + 4 * c) * Matrix.trace (P * Q) +
      2 * Matrix.trace ((P * (Q * P) - c • P) * (P * (Q * P) - c • P)) := by
  rw [trace_fourth_add_idempotents P Q hP hQ, trace_pair_defect_sq P Q c hP]
  ring

end PairMoment

end DesignolleFormal

#print axioms DesignolleFormal.trace_cycle_defect_sq_nonneg
#print axioms DesignolleFormal.cycle_defect_zero_of_trace_sq_zero
#print axioms DesignolleFormal.cycle_defects_zero_of_weighted_trace_sum_zero
#print axioms DesignolleFormal.all_cycle_defects_zero_of_first_defect_identity
#print axioms DesignolleFormal.orderedOutcomeSum_eq_pow

#print axioms DesignolleFormal.coefficient_zero_except_double_support
#print axioms DesignolleFormal.anchored_outcome_centering

#print axioms DesignolleFormal.trace_fourth_add_idempotents
#print axioms DesignolleFormal.trace_pair_defect_sq

#print axioms DesignolleFormal.trace_fourth_add_eq_pair_defect
