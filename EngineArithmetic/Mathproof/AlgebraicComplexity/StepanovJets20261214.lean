import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.LinearAlgebra.Matrix.Polynomial
import Mathproof.Computability.EngineCoverage

/-!
# Hasse jets, local determinant tests and exact observation budgets

A question asks whether a batch of initial Hasse derivatives all vanish.
Overlapping batches provide the maximum depth at each point.
-/

open Polynomial EngineCoverage

namespace StepanovJets

noncomputable section

variable {K Q : Type} [Field K]

theorem jets_iff (p : K[X]) (x : K) (r : ℕ) :
    (∀ k < r, (hasseDeriv k p).eval x = 0) ↔ (X - C x) ^ r ∣ p := by
  rw [X_sub_C_pow_dvd_iff, X_pow_dvd_iff, ← taylor_apply]
  simp only [taylor_coeff]

theorem degree_budget (s : Finset K) (r : K → ℕ) (p : K[X]) (hp : p ≠ 0)
    (h : ∀ x ∈ s, (X - C x) ^ r x ∣ p) :
    ∑ x ∈ s, r x ≤ p.natDegree := by
  classical
  calc
    ∑ x ∈ s, r x ≤ ∑ x ∈ s, p.roots.count x := by
      apply Finset.sum_le_sum
      intro x hx
      rw [count_roots, le_rootMultiplicity_iff hp]
      exact h x hx
    _ ≤ ∑ x ∈ s ∪ p.roots.toFinset, p.roots.count x :=
      Finset.sum_le_sum_of_subset (Finset.subset_union_left)
    _ = p.roots.card := Multiset.sum_count_eq_card (fun x hx =>
      Finset.mem_union_right _ (Multiset.mem_toFinset.mpr hx))
    _ ≤ p.natDegree := card_roots' p

/-- The least common vanishing constraints of a list of queries. -/
def depth (m : Q → K → ℕ) : List Q → K → ℕ
  | [], _ => 0
  | q :: qs, x => max (m q x) (depth m qs x)

open Classical in
def observe (s : Finset K) (m : Q → K → ℕ) (q : Q) (p : K[X]) : Bool :=
  decide (∀ x ∈ s, ∀ k < m q x, (hasseDeriv k p).eval x = 0)

@[simp] theorem observe_zero (s : Finset K) (m : Q → K → ℕ) (q : Q) :
    observe s m q 0 = true := by simp [observe]

theorem batch_iff (s : Finset K) (m : Q → K → ℕ) (qs : List Q) (p : K[X]) :
    (∀ q ∈ qs, observe s m q p = true) ↔ ∀ x ∈ s, (X - C x) ^ depth m qs x ∣ p := by
  simp only [← jets_iff, observe, decide_eq_true_eq]
  induction qs with
  | nil => simp [depth]
  | cons q qs ih =>
    rw [List.forall_mem_cons, ih]
    simp only [depth, lt_max_iff]
    constructor
    · rintro ⟨ha, hb⟩ x hx k (hk | hk)
      · exact ha x hx k hk
      · exact hb x hx k hk
    · intro h
      exact ⟨fun x hx k hk => h x hx k (.inl hk), fun x hx k hk => h x hx k (.inr hk)⟩

theorem all_yes_path (s : Finset K) (m : Q → K → ℕ) (c : Q → ℕ) (t : Tree Q Bool) :
    ∃ qs : List Q, (qs.map c).sum ≤ t.price c ∧ ∀ p : K[X],
      (∀ q ∈ qs, observe s m q p = true) → t.run (observe s m) p = t.run (observe s m) 0 := by
  induction t with
  | stop a => exact ⟨[], le_rfl, fun _ _ => rfl⟩
  | ask q l r _ ih =>
    obtain ⟨qs, hc, hr⟩ := ih
    refine ⟨q :: qs, ?_, ?_⟩
    · simp only [List.map_cons, List.sum_cons, Tree.price]
      exact Nat.add_le_add_left (hc.trans (le_max_right _ _)) _
    · intro p h
      obtain ⟨hq, hs⟩ := List.forall_mem_cons.mp h
      simp [Tree.run, hq, hr p hs]

/-- The adaptive optimum equals the cheapest fixed cover of total depth above d. -/
theorem exactJetBudget {K Q : Type} [Field K] (s : Finset K) (m : Q → K → ℕ)
    (c : Q → ℕ) (d b : ℕ) :
    Feasible (observe s m) c (fun p a => a = true ↔ p = 0)
      (fun p => p.natDegree ≤ d) b ↔
    ∃ qs : List Q, (qs.map c).sum ≤ b ∧ d < ∑ x ∈ s, depth m qs x := by
  constructor
  · intro h
    obtain ⟨t, ht, hgood⟩ := (exactBudget _ _ _ _ _).mp h
    obtain ⟨qs, hqs, hrun⟩ := all_yes_path s m c t
    refine ⟨qs, hqs.trans ht, ?_⟩
    by_contra! hsmall
    let f := fun x : K => (X - C x) ^ depth m qs x
    have hf : ∀ x ∈ s, (f x).Monic := fun x _ => (monic_X_sub_C x).pow _
    have hne : (∏ x ∈ s, f x) ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun x hx => (hf x hx).ne_zero)
    have hd : (∏ x ∈ s, f x).natDegree ≤ d := by
      rw [natDegree_prod_of_monic _ _ hf]
      simpa [f, natDegree_pow] using hsmall
    apply hne
    apply (hgood _ hd).mp
    rw [hrun _ ((batch_iff s m qs _).mpr (fun x hx => Finset.dvd_prod_of_mem f hx))]
    exact (hgood 0 (by simp)).mpr rfl
  · rintro ⟨qs, hc, hd⟩
    have classify (p : K[X]) (hp : p.natDegree ≤ d) :
        (∀ q ∈ qs, observe s m q p = true) ↔ p = 0 := by
      constructor
      · intro h
        by_contra hne
        exact (not_lt_of_ge ((degree_budget s _ p hne ((batch_iff s m qs p).mp h)).trans hp)) hd
      · rintro rfl
        simp
    have plan := scan (observe s m) c (fun p a => a = true ↔ p = 0)
      (fun p => p.natDegree ≤ d) qs (by
        intro p hp
        classical
        refine ⟨decide (p = 0), fun y hy he => ?_⟩
        rw [decide_eq_true_eq, ← classify p hp, ← classify y hy]
        exact forall_congr' fun q => forall_congr' fun hq => by rw [he q hq])
    obtain ⟨t, ht, hw⟩ := (exactBudget _ _ _ _ _).mp plan
    exact (exactBudget _ _ _ _ _).mpr ⟨t, ht.trans hc, hw⟩

variable {n : Type} [Fintype n] [DecidableEq n]

/-- Every permutation term acquires at least the certified local order. -/
theorem det_local (x : K) (M : Matrix n n K[X]) (w : n → n → ℕ) (r : ℕ)
    (hj : ∀ i j, ∀ k < w i j, (hasseDeriv k (M i j)).eval x = 0)
    (hw : ∀ σ : Equiv.Perm n, r ≤ ∑ j, w (σ j) j) :
    (X - C x) ^ r ∣ M.det := by
  rw [Matrix.det_apply]
  apply Finset.dvd_sum
  intro σ _
  have hp : (X - C x) ^ r ∣ ∏ j, M (σ j) j := by
    apply dvd_trans (pow_dvd_pow (X - C x) (hw σ))
    rw [← Finset.prod_pow_eq_pow_sum]
    exact Finset.prod_dvd_prod_of_dvd _ _ fun j _ => (jets_iff _ _ _).mp (hj (σ j) j)
  rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h | h
  · rwa [h, one_smul]
  · rwa [h, Units.neg_smul, one_smul, dvd_neg]

/-- Local transformations may be singular. Deduct their determinant orders
from the order certified on the transformed matrix. -/
theorem det_zero_with_loss (s : Finset K) (M : Matrix n n K[X])
    (L R : K → Matrix n n K[X]) (w : K → n → n → ℕ) (r : K → ℕ)
    (hu : ∀ x ∈ s, (L x).det ≠ 0 ∧ (R x).det ≠ 0)
    (hj : ∀ x ∈ s, ∀ i j, ∀ k < w x i j,
      (hasseDeriv k ((L x * M * R x) i j)).eval x = 0)
    (hw : ∀ x ∈ s, ∀ σ : Equiv.Perm n,
      rootMultiplicity x (L x).det + r x + rootMultiplicity x (R x).det ≤ ∑ j, w x (σ j) j)
    (h : M.det.natDegree < ∑ x ∈ s, r x) : M.det = 0 := by
  by_contra hne
  apply (not_le.mpr h)
  apply degree_budget _ _ _ hne
  intro x hx
  obtain ⟨hl, hr⟩ := hu x hx
  have hp := det_local x _ (w x) _ (hj x hx) (hw x hx)
  have hlm := mul_ne_zero hl hne
  rw [Matrix.det_mul, Matrix.det_mul, ← le_rootMultiplicity_iff (mul_ne_zero hlm hr),
    rootMultiplicity_mul (mul_ne_zero hlm hr), rootMultiplicity_mul hlm] at hp
  rw [← le_rootMultiplicity_iff hne]
  exact Nat.le_of_add_le_add_left (Nat.le_of_add_le_add_right hp)

/-- Local bases can depend on the site and can be polynomial matrices. -/
theorem det_zero_of_jets {K n : Type} [Field K] [Fintype n] [DecidableEq n]
    (s : Finset K) (M : Matrix n n K[X]) (L R : K → Matrix n n K[X])
    (w : K → n → n → ℕ) (r : K → ℕ)
    (hu : ∀ x ∈ s, (L x).det.eval x ≠ 0 ∧ (R x).det.eval x ≠ 0)
    (hj : ∀ x ∈ s, ∀ i j, ∀ k < w x i j,
      (hasseDeriv k ((L x * M * R x) i j)).eval x = 0)
    (hw : ∀ x ∈ s, ∀ σ : Equiv.Perm n, r x ≤ ∑ j, w x (σ j) j)
    (h : M.det.natDegree < ∑ x ∈ s, r x) : M.det = 0 := by
  apply det_zero_with_loss s M L R w r _ hj _ h
  · intro x hx
    obtain ⟨hl, hr⟩ := hu x hx
    exact ⟨fun e => hl (by rw [e, eval_zero]), fun e => hr (by rw [e, eval_zero])⟩
  · intro x hx σ
    obtain ⟨hl, hr⟩ := hu x hx
    rw [rootMultiplicity_eq_zero (show ¬ (L x).det.IsRoot x from hl),
      rootMultiplicity_eq_zero (show ¬ (R x).det.IsRoot x from hr), zero_add, add_zero]
    exact hw x hx σ

/-- The determinant of a two-slice pencil is identically zero whenever
the local transformed vanishing orders exceed the matrix size in total.
This also detects the singular direction at infinity. -/
theorem pencil_singular (s : Finset K) (A B : Matrix n n K)
    (L R : K → Matrix n n K[X]) (w : K → n → n → ℕ) (r : K → ℕ)
    (hu : ∀ x ∈ s, (L x).det.eval x ≠ 0 ∧ (R x).det.eval x ≠ 0)
    (hj : ∀ x ∈ s, ∀ i j, ∀ k < w x i j,
      (hasseDeriv k ((L x * ((X : K[X]) • A.map C + B.map C : Matrix n n K[X]) * R x) i j)).eval x = 0)
    (hw : ∀ x ∈ s, ∀ σ : Equiv.Perm n, r x ≤ ∑ j, w x (σ j) j)
    (h : Fintype.card n < ∑ x ∈ s, r x) :
    ((X : K[X]) • A.map C + B.map C : Matrix n n K[X]).det = 0 ∧ A.det = 0 ∧ B.det = 0 := by
  have hz := det_zero_of_jets s ((X : K[X]) • A.map C + B.map C) L R w r hu hj hw ((natDegree_det_X_add_C_le A B).trans_lt h)
  exact ⟨hz, by rw [← coeff_det_X_add_C_card A B, hz, coeff_zero],
    by rw [← coeff_det_X_add_C_zero A B, hz, coeff_zero]⟩

end

end StepanovJets
