import Mathlib

/-! The two determinant identities in [MathOverflow 324744](https://mathoverflow.net/questions/324744). -/

open scoped BigOperators

namespace OMA.S_mo_324744

def binomial (a : ℕ) (b : ℤ) : ℤ :=
  if b < 0 then 0 else a.choose b.toNat

abbrev Staircase (n : ℕ) :=
  { partition : Fin n → Fin n // Antitone partition ∧ ∀ i, (partition i).val ≤ n - 1 - i.val }

noncomputable instance (n : ℕ) : Fintype (Staircase n) :=
  Fintype.ofFinite _

def partitionMatrix {n : ℕ} (partition : Staircase n) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => binomial (n - 1 - i.val) ((partition.val j).val + (i.val : ℤ) - j.val)

def leftMatrix (n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => binomial (i.val + j.val + 1) (2 * (j.val : ℤ) - i.val) +
    binomial (i.val + j.val) (2 * (j.val : ℤ) - i.val - 1)

def diagonalMatrix (n : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => binomial (i.val + j.val) (2 * (j.val : ℤ) - i.val)

noncomputable def sumMinors (n k : ℕ) : ℤ :=
  ∑ partition : Staircase n, (partitionMatrix partition).det ^ k


end OMA.S_mo_324744

/- The polynomial Sylvester proof of Cauchy–Binet below is adapted from
   OpenAI, Problem 336, Apache-2.0.
   Source: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/lean/OAI/Probability/SpanningForest/CauchyBinet.lean -/

namespace StaircaseCauchyBinet

noncomputable section

open Matrix Polynomial
open scoped BigOperators

variable {R m n : Type*} [CommRing R]
variable [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

private theorem coeff_det_one_add_X_smul_card (M : Matrix n n R) :
    (Matrix.det (1 + (X : R[X]) • M.map C)).coeff (Fintype.card n) = M.det := by
  rw [Matrix.coeff_det_one_add_X_smul_eq_sum_minors]
  have hsets : (Finset.univ : Finset n).powersetCard (Fintype.card n) =
      {Finset.univ} := by
    ext s
    simp only [Finset.mem_powersetCard, Finset.subset_univ, true_and,
      Finset.mem_singleton]
    exact Finset.card_eq_iff_eq_univ s
  rw [hsets, Finset.sum_singleton]
  let e : (Finset.univ : Finset n) ≃ n :=
    { toFun := Subtype.val
      invFun := fun i => ⟨i, Finset.mem_univ i⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  exact Matrix.det_submatrix_equiv_self e M

private theorem det_one_add_X_mul_comm (A : Matrix n m R) (B : Matrix m n R) :
    Matrix.det (1 + (X : R[X]) • (A * B).map C) =
      Matrix.det (1 + (X : R[X]) • (B * A).map C) := by
  simpa only [Matrix.smul_mul, Matrix.mul_smul, ← Matrix.map_mul] using
    Matrix.det_one_add_mul_comm ((X : R[X]) • A.map C) (B.map C)

private theorem det_mul_eq_sum_principal_minors (A : Matrix n m R) (B : Matrix m n R) :
    Matrix.det (A * B) =
      ∑ s ∈ (Finset.univ : Finset m).powersetCard (Fintype.card n),
        Matrix.det ((B * A).submatrix (Subtype.val : s → m) (Subtype.val : s → m)) := by
  rw [← coeff_det_one_add_X_smul_card (A * B), det_one_add_X_mul_comm A B,
    Matrix.coeff_det_one_add_X_smul_eq_sum_minors]

abbrev ColumnSets (n : ℕ) (m : Type*) [Fintype m] :=
  ((Finset.univ : Finset m).powersetCard n)

omit [DecidableEq m] in
theorem columnCard {n : ℕ} [LinearOrder m] (s : ColumnSets n m) : (s.val : Finset m).card = n :=
  (Finset.mem_powersetCard.mp s.property).2

def sortedColumns {n : ℕ} [LinearOrder m] (s : ColumnSets n m) : Fin n ↪o m :=
  s.val.orderEmbOfFin (columnCard s)

def sortedMinor {n : ℕ} [LinearOrder m] (A : Matrix (Fin n) m R) (s : ColumnSets n m) :
    Matrix (Fin n) (Fin n) R := A.submatrix id (sortedColumns s)

omit [DecidableEq n] [Fintype n] in
theorem det_mul_transpose_eq_sum_sq_minors {n : ℕ} [LinearOrder m]
    (A : Matrix (Fin n) m R) :
    (A * A.transpose).det = ∑ s : ColumnSets n m, (sortedMinor A s).det ^ 2 := by
  rw [det_mul_eq_sum_principal_minors, Fintype.card_fin, ← Finset.sum_coe_sort]
  apply Finset.sum_congr rfl
  intro s _
  let e : Fin n ≃ (s.val : Finset m) := (s.val.orderIsoOfFin (columnCard s)).toEquiv
  rw [← Matrix.det_submatrix_equiv_self e]
  change ((A.transpose * A).submatrix (sortedColumns s) (sortedColumns s)).det = _
  have hmul : (A.transpose * A).submatrix (sortedColumns s) (sortedColumns s) =
      (sortedMinor A s).transpose * sortedMinor A s := by
    ext i j
    simp [Matrix.mul_apply, sortedMinor]
  rw [hmul, Matrix.det_mul, Matrix.det_transpose, pow_two]

end

end StaircaseCauchyBinet

namespace StaircaseBinomial

open Matrix Finset OMA.S_mo_324744 StaircaseCauchyBinet
open scoped BigOperators

abbrev Width (n : ℕ) := Fin (2 * n - 1)

def rectangular (n : ℕ) : Matrix (Fin n) (Width n) ℤ :=
  fun r u => binomial r.val ((u.val : ℤ) - r.val)

private theorem binomial_eq_choose_of_nonneg (a : ℕ) {b : ℤ} (hb : 0 ≤ b) :
    binomial a b = (a.choose b.toNat : ℤ) := by simp [binomial, not_lt.mpr hb]

private theorem binomial_of_neg (a : ℕ) {b : ℤ} (hb : b < 0) : binomial a b = 0 := by
  simp [binomial, hb]

private theorem binomial_of_large {a : ℕ} {b : ℤ} (hab : (a : ℤ) < b) :
    binomial a b = 0 := by
  rw [binomial_eq_choose_of_nonneg a (by omega), Nat.choose_eq_zero_of_lt (by omega)]
  rfl

private theorem binomial_symm (a : ℕ) (b : ℤ) :
    binomial a b = binomial a ((a : ℤ) - b) := by
  by_cases hb : b < 0
  · rw [binomial_of_neg a hb, binomial_of_large (by omega)]
  by_cases hab : (a : ℤ) < b
  · rw [binomial_of_large hab, binomial_of_neg a (by omega)]
  have hc : ((a : ℤ) - b).toNat = a - b.toNat := by omega
  rw [binomial_eq_choose_of_nonneg a (by omega),
    binomial_eq_choose_of_nonneg a (by omega), hc, Nat.choose_symm (by omega)]

theorem mul_transpose_eq_diagonalMatrix (n : ℕ) :
    rectangular n * (rectangular n).transpose = diagonalMatrix n := by
  classical
  ext r s
  change (∑ u : Width n, binomial r.val ((u.val : ℤ) - r.val) *
    binomial s.val ((u.val : ℤ) - s.val)) = binomial (r.val + s.val) (2 * (s.val : ℤ) - r.val)
  have hsymm (u : Width n) : binomial s.val ((u.val : ℤ) - s.val) =
      binomial s.val (2 * (s.val : ℤ) - u.val) := by
    convert binomial_symm s.val ((u.val : ℤ) - s.val) using 2 <;> ring
  simp_rw [hsymm]
  let good : Finset (Width n) := univ.filter fun u => r.val ≤ u.val ∧ u.val ≤ 2 * s.val
  have hfiltered : (∑ u : Width n, binomial r.val ((u.val : ℤ) - r.val) *
        binomial s.val (2 * (s.val : ℤ) - u.val)) =
      ∑ u ∈ good, binomial r.val ((u.val : ℤ) - r.val) *
        binomial s.val (2 * (s.val : ℤ) - u.val) := by
    symm
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro u _ hu
    have hc : ¬ (r.val ≤ u.val ∧ u.val ≤ 2 * s.val) := by simpa [good] using hu
    rcases not_and_or.mp hc with h | h
    · rw [binomial_of_neg r.val (by omega), zero_mul]
    · rw [binomial_of_neg s.val (by omega), mul_zero]
  rw [hfiltered]
  by_cases hk : r.val ≤ 2 * s.val
  · let k : ℕ := 2 * s.val - r.val
    have hcast : (k : ℤ) = 2 * (s.val : ℤ) - r.val := by dsimp [k]; omega
    rw [← hcast, binomial_eq_choose_of_nonneg _ (by omega)]
    simp only [Int.toNat_natCast]
    rw [Nat.add_choose_eq]
    push_cast
    refine Finset.sum_bij (fun (u : Width n) _ => (u.val - r.val, 2 * s.val - u.val)) ?_ ?_ ?_ ?_
    · intro u hu
      have hc : r.val ≤ u.val ∧ u.val ≤ 2 * s.val := by simpa [good] using hu
      simp only [Finset.HasAntidiagonal.mem_antidiagonal]
      dsimp [k]
      omega
    · intro u hu v hv eq
      have hu' : r.val ≤ u.val := ((by simpa [good] using hu : r.val ≤ u.val ∧ u.val ≤ 2*s.val)).1
      have hv' : r.val ≤ v.val := ((by simpa [good] using hv : r.val ≤ v.val ∧ v.val ≤ 2*s.val)).1
      have eq' := congrArg Prod.fst eq
      apply Fin.ext
      dsimp at eq'
      omega
    · intro ij hij
      have hj := Finset.HasAntidiagonal.mem_antidiagonal.mp hij
      have hs := s.isLt
      let u : Width n := ⟨r.val + ij.1, by dsimp [k] at hj; omega⟩
      refine ⟨u, ?_, ?_⟩
      · simp only [good, Finset.mem_filter, Finset.mem_univ, true_and]
        dsimp [u, k] at *
        omega
      · apply Prod.ext <;> dsimp [u, k] at * <;> omega
    · intro u hu
      have hc : r.val ≤ u.val ∧ u.val ≤ 2 * s.val := by simpa [good] using hu
      rw [binomial_eq_choose_of_nonneg _ (by omega), binomial_eq_choose_of_nonneg _ (by omega)]
      have hu₁ : ((u.val : ℤ) - r.val).toNat = u.val - r.val := by omega
      have hu₂ : (2 * (s.val : ℤ) - u.val).toNat = 2 * s.val - u.val := by omega
      rw [hu₁, hu₂]
  · have he : good = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro u hu
      have hc : r.val ≤ u.val ∧ u.val ≤ 2 * s.val := by simpa [good] using hu
      omega
    rw [he, Finset.sum_empty, binomial_of_neg _ (by omega)]

end StaircaseBinomial

namespace StaircaseBinomial

open Matrix Finset OMA.S_mo_324744 StaircaseCauchyBinet
open scoped BigOperators

abbrev Sets (n : ℕ) := ColumnSets n (Width n)

def admissible {n : ℕ} (s : Sets n) : Prop := ∀ i : Fin n, (sortedColumns s i).val ≤ 2 * i.val

private theorem rev_val_eq {n : ℕ} (i : Fin n) : i.rev.val = n - 1 - i.val := by
  rw [Fin.val_rev]
  omega

private theorem rev_val_add_eq {n : ℕ} (i : Fin n) : i.rev.val + i.val = n - 1 := by
  have := i.isLt
  rw [rev_val_eq]
  omega

def chosenColumn {n : ℕ} (p : Staircase n) (i : Fin n) : Width n :=
  ⟨i.val + (p.val i.rev).val, by
    have hp := p.property.2 i.rev
    have hi := i.isLt
    rw [← rev_val_eq, Fin.rev_rev] at hp
    omega⟩

private theorem chosenColumn_mono {n : ℕ} (p : Staircase n) : StrictMono (chosenColumn p) := by
  intro i j hij
  have hrev : j.rev ≤ i.rev := Fin.rev_le_rev.mpr hij.le
  have hp := p.property.1 hrev
  change (p.val i.rev).val ≤ (p.val j.rev).val at hp
  change i.val + (p.val i.rev).val < j.val + (p.val j.rev).val
  change i.val < j.val at hij
  omega

def columnsOfStaircase {n : ℕ} (p : Staircase n) : Sets n :=
  ⟨univ.image (chosenColumn p), Finset.mem_powersetCard.mpr ⟨subset_univ _, by
    rw [Finset.card_image_of_injective _ (chosenColumn_mono p).injective, Finset.card_univ,
      Fintype.card_fin]⟩⟩

private theorem sortedColumns_ofStaircase {n : ℕ} (p : Staircase n) :
    ⇑(sortedColumns (columnsOfStaircase p)) = chosenColumn p := by
  symm
  exact Finset.orderEmbOfFin_unique (columnCard (columnsOfStaircase p))
    (fun i => Finset.mem_image.mpr ⟨i, mem_univ _, rfl⟩) (chosenColumn_mono p)

private theorem columnsOfStaircase_admissible {n : ℕ} (p : Staircase n) :
    admissible (columnsOfStaircase p) := by
  intro i
  rw [show (sortedColumns (columnsOfStaircase p) i) = chosenColumn p i from
    congrFun (sortedColumns_ofStaircase p) i]
  have hp := p.property.2 i.rev
  rw [← rev_val_eq, Fin.rev_rev] at hp
  change i.val + (p.val i.rev).val ≤ 2 * i.val
  omega

private theorem val_le_sorted {n m : ℕ} (f : Fin n ↪o Fin m) (i : Fin n) : i.val ≤ (f i).val := by
  cases n with
  | zero => exact Fin.elim0 i
  | succ n =>
    induction i using Fin.induction with
    | zero => exact Nat.zero_le _
    | succ i ih =>
      have h0 := f.strictMono i.castSucc_lt_succ
      change (f i.castSucc).val < (f i.succ).val at h0
      simp only [Fin.val_castSucc, Fin.val_succ] at *
      omega

private theorem sorted_gap_monotone {n m : ℕ} (f : Fin n ↪o Fin m) :
    Monotone (fun i : Fin n => (f i).val - i.val) := by
  cases n with
  | zero => exact fun i => Fin.elim0 i
  | succ n =>
    apply Fin.monotone_iff_le_succ.mpr
    intro i
    have h := f.strictMono i.castSucc_lt_succ
    change (f i.castSucc).val < (f i.succ).val at h
    have hl := val_le_sorted f i.castSucc
    simp only [Fin.val_castSucc, Fin.val_succ] at *
    omega

def staircaseOfColumns {n : ℕ} (s : Sets n) (hs : admissible s) : Staircase n := by
  let f := sortedColumns s
  let p (j : Fin n) : Fin n := ⟨(f j.rev).val - j.rev.val, by
    have h := hs j.rev
    have hj := j.rev.isLt
    change (f j.rev).val ≤ 2 * j.rev.val at h
    omega⟩
  refine ⟨p, ?_, ?_⟩
  · intro i j hij
    have hrev : j.rev ≤ i.rev := Fin.rev_le_rev.mpr hij
    exact sorted_gap_monotone f hrev
  · intro j
    have h := hs j.rev
    change (f j.rev).val ≤ 2 * j.rev.val at h
    rw [← rev_val_eq]
    change (f j.rev).val - j.rev.val ≤ j.rev.val
    omega

private theorem chosenColumn_staircaseOfColumns {n : ℕ} (s : Sets n) (hs : admissible s) :
    chosenColumn (staircaseOfColumns s hs) = ⇑(sortedColumns s) := by
  funext i
  apply Fin.ext
  change i.val + ((sortedColumns s i.rev.rev).val - i.rev.rev.val) = (sortedColumns s i).val
  rw [Fin.rev_rev]
  have h := val_le_sorted (sortedColumns s) i
  omega

private theorem columnsOf_staircaseOfColumns {n : ℕ} (s : Sets n) (hs : admissible s) :
    columnsOfStaircase (staircaseOfColumns s hs) = s := by
  apply Subtype.ext
  change univ.image (chosenColumn (staircaseOfColumns s hs)) = s.val
  rw [chosenColumn_staircaseOfColumns]
  exact Finset.image_orderEmbOfFin_univ s.val (columnCard s)

private theorem columnsOfStaircase_injective (n : ℕ) :
    Function.Injective (columnsOfStaircase (n := n)) := by
  intro p q hpq
  have he : chosenColumn p = chosenColumn q := by
    rw [← sortedColumns_ofStaircase p, ← sortedColumns_ofStaircase q, hpq]
  apply Subtype.ext
  funext j
  apply Fin.ext
  have h := congrArg Fin.val (congrFun he j.rev)
  change j.rev.val + (p.val j.rev.rev).val = j.rev.val + (q.val j.rev.rev).val at h
  simpa using h

private theorem sortedMinor_eq_reversed (n : ℕ) (p : Staircase n) :
    sortedMinor (rectangular n) (columnsOfStaircase p) =
      (partitionMatrix p).submatrix Fin.revPerm Fin.revPerm := by
  ext r j
  simp only [sortedMinor, submatrix_apply, id_eq]
  rw [show (sortedColumns (columnsOfStaircase p) j) = chosenColumn p j from
    congrFun (sortedColumns_ofStaircase p) j]
  change binomial r.val ((↑(j.val + (p.val j.rev).val) : ℤ) - r.val) =
    binomial (n - 1 - r.rev.val) ((p.val j.rev).val + (r.rev.val : ℤ) - j.rev.val)
  rw [← rev_val_eq, Fin.rev_rev]
  have hr := rev_val_add_eq r
  have hj := rev_val_add_eq j
  congr 1
  omega

private theorem exists_small_row_large_column {n : ℕ} (r : Fin n) (σ : Equiv.Perm (Fin n)) :
    ∃ j : Fin n, r ≤ j ∧ σ j ≤ r := by
  by_contra! h
  have hsub : (Ici r).image σ ⊆ Ioi r := by
    intro y hy
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hy
    exact Finset.mem_Ioi.mpr (h j (Finset.mem_Ici.mp hj))
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ σ.injective, Fin.card_Ici, Fin.card_Ioi] at hcard
  have hr := r.isLt
  omega

private theorem sortedMinor_det_eq_zero {n : ℕ} (s : Sets n) (hs : ¬admissible s) :
    (sortedMinor (rectangular n) s).det = 0 := by
  have hbad : ∃ r : Fin n, 2 * r.val < (sortedColumns s r).val := by
    classical
    simpa [admissible, not_le] using hs
  obtain ⟨r, hr⟩ := hbad
  rw [Matrix.det_apply']
  apply Finset.sum_eq_zero
  intro σ _
  obtain ⟨j, hj, hjσ⟩ := exists_small_row_large_column r σ
  have hj' := (sortedColumns s).monotone hj
  change (sortedColumns s r).val ≤ (sortedColumns s j).val at hj'
  change (σ j).val ≤ r.val at hjσ
  have hlarge : ((σ j).val : ℤ) < (sortedColumns s j).val - (σ j).val := by omega
  have hz : sortedMinor (rectangular n) s (σ j) j = 0 := binomial_of_large hlarge
  rw [Finset.prod_eq_zero (f := fun i => sortedMinor (rectangular n) s (σ i) i) (Finset.mem_univ j) hz, mul_zero]

/-- The second identity of MathOverflow 324744. See Di Francesco, eqs. (3.8)–(3.10). -/
theorem question2 (n : ℕ) : (diagonalMatrix n).det = sumMinors n 2 := by
  classical
  rw [← mul_transpose_eq_diagonalMatrix, det_mul_transpose_eq_sum_sq_minors]
  have hsum : (∑ s : Sets n, (sortedMinor (rectangular n) s).det ^ 2) =
      ∑ s ∈ (univ : Finset (Sets n)).filter admissible, (sortedMinor (rectangular n) s).det ^ 2 := by
    symm
    apply Finset.sum_subset (Finset.filter_subset _ _)
    intro s _ hs
    have hbad : ¬admissible s := by simpa using hs
    simp [sortedMinor_det_eq_zero s hbad]
  rw [hsum]
  unfold sumMinors
  symm
  refine Finset.sum_bij (fun p _ => columnsOfStaircase p) ?_ ?_ ?_ ?_
  · intro p _
    simp [columnsOfStaircase_admissible p]
  · intro p _ q _ hpq
    exact columnsOfStaircase_injective n hpq
  · intro s hs
    have hgood : admissible s := by simpa using hs
    exact ⟨staircaseOfColumns s hgood, Finset.mem_univ _, columnsOf_staircaseOfColumns s hgood⟩
  · intro p _
    rw [sortedMinor_eq_reversed, Matrix.det_submatrix_equiv_self]

end StaircaseBinomial

#print axioms StaircaseBinomial.question2