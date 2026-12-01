import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Nullstellensatz

/-!
# Complex evolution-algebra idempotents

Question 10 of Kaygorodov, Martín González and Viruel, arXiv:2610.22248v1.
The columns of the structure matrix are the squares of the natural basis vectors.
-/

open scoped BigOperators Matrix

namespace EvolutionIdempotents

noncomputable section

abbrev Poly (r : ℕ) := MvPolynomial (Option (Fin r)) ℂ

/-- In natural coordinates the square of a vector is `A *ᵥ squareCoordinates x`. -/
def squareCoordinates {α : Type*} (x : α → ℂ) : α → ℂ := fun i => x i ^ 2

def HasNonzeroIdempotent {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ∃ x : Fin n → ℂ, x ≠ 0 ∧ A *ᵥ squareCoordinates x = x

def linearForm {n r : ℕ} (U : Matrix (Fin n) (Fin r) ℂ) (a : Fin n) : Poly r :=
  ∑ k, MvPolynomial.C (U a k) * MvPolynomial.X (some k)

def chartSystem {n r : ℕ} (U : Matrix (Fin n) (Fin r) ℂ)
    (V : Matrix (Fin r) (Fin n) ℂ) (j : Fin r) : Option (Fin r) → Poly r
  | none => MvPolynomial.X none * MvPolynomial.X (some j) - 1
  | some i => (∑ a, MvPolynomial.C (V i a) * (linearForm U a) ^ 2) - MvPolynomial.X (some i)

@[simp] theorem aeval_linearForm {n r : ℕ} (U : Matrix (Fin n) (Fin r) ℂ)
    (z : Option (Fin r) → ℂ) (a : Fin n) :
    MvPolynomial.aeval z (linearForm U a) = (U *ᵥ fun i => z (some i)) a := by
  simp [linearForm, Matrix.mulVec, dotProduct]

theorem chartSystem_zero_iff {n r : ℕ} (U : Matrix (Fin n) (Fin r) ℂ)
    (V : Matrix (Fin r) (Fin n) ℂ) (j : Fin r) (z : Option (Fin r) → ℂ) :
    (∀ i, MvPolynomial.aeval z (chartSystem U V j i) = 0) ↔
      z none * z (some j) = 1 ∧
      V *ᵥ squareCoordinates (U *ᵥ fun i => z (some i)) = fun i => z (some i) := by
  constructor
  · intro h
    constructor
    · simpa [chartSystem, sub_eq_zero] using h none
    · funext i
      simpa [chartSystem, linearForm, sub_eq_zero, Matrix.mulVec, dotProduct, squareCoordinates] using h (some i)
  · rintro ⟨hn, hs⟩ (_ | i)
    · simpa [chartSystem, sub_eq_zero] using hn
    · simpa [chartSystem, linearForm, sub_eq_zero, Matrix.mulVec, dotProduct, squareCoordinates] using congrFun hs i

theorem nonzero_iff_has_chart {n r : ℕ} (U : Matrix (Fin n) (Fin r) ℂ)
    (V : Matrix (Fin r) (Fin n) ℂ) (hU : Function.Injective U.mulVec) :
    HasNonzeroIdempotent (U * V) ↔
      ∃ j : Fin r, ∃ z : Option (Fin r) → ℂ, ∀ i, MvPolynomial.aeval z (chartSystem U V j i) = 0 := by
  constructor
  · rintro ⟨x, hx, hxx⟩
    let y := V *ᵥ squareCoordinates x
    have hyx : U *ᵥ y = x := by
      simpa only [y, Matrix.mulVec_mulVec] using hxx
    have hy : y ≠ 0 := by
      intro hy
      apply hx
      simpa [hy] using hyx.symm
    have hz : ∃ j, y j ≠ 0 := by
      by_contra! hn
      exact hy (funext hn)
    obtain ⟨j, hj⟩ := hz
    let z : Option (Fin r) → ℂ := fun i => Option.casesOn i (y j)⁻¹ y
    refine ⟨j, z, (chartSystem_zero_iff U V j z).mpr ⟨?_, ?_⟩⟩
    · change (y j)⁻¹ * y j = 1
      exact inv_mul_cancel₀ hj
    · change V *ᵥ squareCoordinates (U *ᵥ y) = y
      rw [hyx]
  · rintro ⟨j, z, hz⟩
    obtain ⟨hn, hs⟩ := (chartSystem_zero_iff U V j z).mp hz
    let y : Fin r → ℂ := fun i => z (some i)
    refine ⟨U *ᵥ y, ?_, ?_⟩
    · intro hy
      have hy0 : y = 0 := hU (by simpa using hy)
      have hj : z (some j) = 0 := congrFun hy0 j
      simp [hj] at hn
    · rw [← Matrix.mulVec_mulVec, hs]

theorem has_common_zero_iff_one_not_mem {σ ι : Type*} [Finite σ]
    (p : ι → MvPolynomial σ ℂ) :
    (∃ z : σ → ℂ, ∀ i, MvPolynomial.aeval z (p i) = 0) ↔
      (1 : MvPolynomial σ ℂ) ∉ Ideal.span (Set.range p) := by
  classical
  let I := Ideal.span (Set.range p)
  have hz : ∀ z : σ → ℂ, z ∈ MvPolynomial.zeroLocus ℂ I ↔
      ∀ i, MvPolynomial.aeval z (p i) = 0 := by
    intro z
    simp only [I, MvPolynomial.zeroLocus_span, Set.mem_ofPred_eq, Set.forall_mem_range]
  constructor
  · rintro ⟨z, h⟩ hone
    have he := (hz z).mpr h 1 hone
    simp at he
  · intro h
    by_contra! hn
    have hempty : MvPolynomial.zeroLocus ℂ I = ∅ := by
      apply Set.eq_empty_iff_forall_notMem.mpr
      intro z hz'
      obtain ⟨i, hi⟩ := hn z
      exact hi ((hz z).mp hz' i)
    have hrad : I.radical = ⊤ := by
      rw [← MvPolynomial.vanishingIdeal_zeroLocus_eq_radical (K := ℂ), hempty,
        MvPolynomial.vanishingIdeal_empty]
    have hmem : (1 : MvPolynomial σ ℂ) ∈ I.radical := by rw [hrad]; trivial
    obtain ⟨k, hk⟩ := Ideal.mem_radical_iff.mp hmem
    exact h (by simpa using hk)

theorem nonzero_iff_chart_ideal_proper {n r : ℕ} (U : Matrix (Fin n) (Fin r) ℂ)
    (V : Matrix (Fin r) (Fin n) ℂ) (hU : Function.Injective U.mulVec) :
    HasNonzeroIdempotent (U * V) ↔
      ∃ j : Fin r, (1 : Poly r) ∉ Ideal.span (Set.range (chartSystem U V j)) := by
  rw [nonzero_iff_has_chart U V hU]
  exact exists_congr fun j => has_common_zero_iff_one_not_mem (chartSystem U V j)

section CoefficientMatrices

variable {σ ι : Type*}

abbrev Row (σ : Type*) (B : ℕ) := { e : σ →₀ ℕ // e.degree ≤ B }

noncomputable instance [Finite σ] (B : ℕ) : Fintype (Row σ B) :=
  (Finsupp.finite_of_degree_le B).fintype

/-- A column has the form `(equation index, multiplier exponent)`. -/
abbrev Column (p : ι → MvPolynomial σ ℂ) (B : ℕ) :=
  { c : ι × Row σ B // c.2.1.degree + (p c.1).totalDegree ≤ B }

noncomputable instance [Finite ι] [Finite σ] (p : ι → MvPolynomial σ ℂ) (B : ℕ) :
    Fintype (Column p B) := Fintype.ofFinite _

abbrev Bounded (σ : Type*) (B : ℕ) := MvPolynomial.restrictTotalDegree σ ℂ B

def columnPolynomial (p : ι → MvPolynomial σ ℂ) (B : ℕ) (c : Column p B) :
    Bounded σ B :=
  ⟨MvPolynomial.monomial c.1.2.1 (1 : ℂ) * p c.1.1,
    (MvPolynomial.mem_restrictTotalDegree _ _ _).mpr
      ((MvPolynomial.totalDegree_mul _ _).trans (by
        rw [MvPolynomial.totalDegree_monomial _ one_ne_zero]
        exact c.2))⟩

def boundedOne (σ : Type*) (B : ℕ) : Bounded σ B :=
  ⟨1, (MvPolynomial.mem_restrictTotalDegree _ _ _).mpr (by simp)⟩

def coefficientVector (B : ℕ) : Bounded σ B →ₗ[ℂ] (Row σ B → ℂ) :=
  LinearMap.pi fun e => (MvPolynomial.lcoeff ℂ e.1).comp (Bounded σ B).subtype

theorem coefficientVector_injective (B : ℕ) : Function.Injective (coefficientVector (σ := σ) B) := by
  intro f g h
  apply Subtype.ext
  ext a
  by_cases ha : a.degree ≤ B
  · exact congrFun h ⟨a, ha⟩
  · have hz (p : Bounded σ B) : MvPolynomial.coeff a p.1 = 0 := by
      apply MvPolynomial.notMem_support_iff.mp
      intro hp
      exact ha ((MvPolynomial.le_totalDegree hp).trans
        ((MvPolynomial.mem_restrictTotalDegree _ _ _).mp p.2))
    rw [hz f, hz g]

/-- The ordinary finite Macaulay matrix in the monomial basis of degrees at most `B`. -/
def coefficientMatrix (p : ι → MvPolynomial σ ℂ) (B : ℕ) :
    Matrix (Row σ B) (Column p B) ℂ :=
  fun e c => coefficientVector B (columnPolynomial p B c) e

/-- The same matrix with the coefficient vector of `1` as the `none` column. -/
def augmentedMatrix (p : ι → MvPolynomial σ ℂ) (B : ℕ) :
    Matrix (Row σ B) (Option (Column p B)) ℂ :=
  fun e c => match c with
    | none => coefficientVector B (boundedOne σ B) e
    | some j => coefficientMatrix p B e j

def polynomialSpan (p : ι → MvPolynomial σ ℂ) (B : ℕ) :
    Submodule ℂ (MvPolynomial σ ℂ) :=
  Submodule.span ℂ (Set.range fun c => (columnPolynomial p B c).1)

theorem rank_increases_iff [Finite σ] [Finite ι] (p : ι → MvPolynomial σ ℂ) (B : ℕ) :
    (coefficientMatrix p B).rank < (augmentedMatrix p B).rank ↔
      (1 : MvPolynomial σ ℂ) ∉ polynomialSpan p B := by
  classical
  let t : Set (Row σ B → ℂ) := Set.range ((coefficientMatrix p B).col)
  let z : Row σ B → ℂ := coefficientVector B (boundedOne σ B)
  have haug : Set.range ((augmentedMatrix p B).col) = insert z t := by
    ext f
    constructor
    · rintro ⟨(_ | j), rfl⟩
      · exact Set.mem_insert _ _
      · exact Set.mem_insert_of_mem _ ⟨j, rfl⟩
    · intro hf
      rcases Set.mem_insert_iff.mp hf with h | ⟨j, h⟩
      · exact ⟨none, h.symm⟩
      · exact ⟨some j, h⟩
  rw [Matrix.rank_eq_finrank_span_cols, Matrix.rank_eq_finrank_span_cols, haug]
  change Module.finrank ℂ (Submodule.span ℂ t) <
      Module.finrank ℂ (Submodule.span ℂ (insert z t)) ↔ _
  have hspan : z ∈ Submodule.span ℂ t ↔ (1 : MvPolynomial σ ℂ) ∈ polynomialSpan p B := by
    have hcoeff : t = coefficientVector B '' Set.range (columnPolynomial p B) := by
      rw [← Set.range_comp]
      rfl
    have hpoly : (Bounded σ B).subtype '' Set.range (columnPolynomial p B) =
        Set.range (fun c => (columnPolynomial p B c).1) := by rw [← Set.range_comp]; rfl
    rw [hcoeff, polynomialSpan, ← hpoly]
    exact (Submodule.apply_mem_span_image_iff_mem_span (coefficientVector_injective B)).trans
      (Submodule.apply_mem_span_image_iff_mem_span (Bounded σ B).subtype_injective).symm
  rw [← hspan]
  constructor
  · intro hlt hz
    rw [Submodule.span_insert_eq_span hz] at hlt
    exact (lt_irrefl _) hlt
  · intro hz
    apply Submodule.finrank_lt_finrank_of_lt
    apply lt_of_le_of_ne (Submodule.span_mono (Set.subset_insert z t))
    intro h
    exact hz (h ▸ Submodule.subset_span (Set.mem_insert z t))

theorem bounded_identity_mem_polynomialSpan [Fintype ι]
    (p f : ι → MvPolynomial σ ℂ) (B : ℕ)
    (h : ∀ i, (f i).totalDegree + (p i).totalDegree ≤ B) :
    (∑ i, f i * p i) ∈ polynomialSpan p B := by
  classical
  apply Submodule.sum_mem
  intro i hi
  rw [(f i).as_sum, Finset.sum_mul]
  apply Submodule.sum_mem
  intro a ha
  have ha' : a.degree ≤ (f i).totalDegree := MvPolynomial.le_totalDegree ha
  have hc : a.degree + (p i).totalDegree ≤ B := (Nat.add_le_add_right ha' _).trans (h i)
  let c : Column p B := ⟨(i, ⟨a, (Nat.le_add_right _ _).trans hc⟩), hc⟩
  have hcol : (columnPolynomial p B c).1 ∈ polynomialSpan p B :=
    Submodule.subset_span ⟨c, rfl⟩
  have hscaled := (polynomialSpan p B).smul_mem ((f i).coeff a) hcol
  change (f i).coeff a • (MvPolynomial.monomial a (1 : ℂ) * p i) ∈ polynomialSpan p B
    at hscaled
  rwa [← smul_mul_assoc, MvPolynomial.smul_monomial, smul_eq_mul, mul_one] at hscaled

theorem one_mem_ideal_iff_exists_cutoff [Fintype ι] (p : ι → MvPolynomial σ ℂ) :
    (1 : MvPolynomial σ ℂ) ∈ Ideal.span (Set.range p) ↔
      ∃ B, (1 : MvPolynomial σ ℂ) ∈ polynomialSpan p B := by
  classical
  constructor
  · intro h
    obtain ⟨f, hf⟩ := Ideal.mem_span_range_iff_exists_fun.mp h
    let B := ∑ i, ((f i).totalDegree + (p i).totalDegree)
    refine ⟨B, ?_⟩
    rw [← hf]
    apply bounded_identity_mem_polynomialSpan p f B
    intro i
    exact Finset.single_le_sum (f := fun j => (f j).totalDegree + (p j).totalDegree)
      (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
  · rintro ⟨B, hB⟩
    have hle : polynomialSpan p B ≤ (Ideal.span (Set.range p)).restrictScalars ℂ := by
      apply Submodule.span_le.mpr
      rintro q ⟨c, rfl⟩
      exact Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨c.1.1, rfl⟩)
    exact hle hB

end CoefficientMatrices

theorem polynomialSpan_mono {σ ι : Type*} (p : ι → MvPolynomial σ ℂ) {B B' : ℕ} (h : B ≤ B') :
    polynomialSpan p B ≤ polynomialSpan p B' := by
  apply Submodule.span_mono
  rintro q ⟨c, rfl⟩
  let c' : Column p B' := ⟨(c.1.1, ⟨c.1.2.1, c.1.2.2.trans h⟩), c.2.trans h⟩
  exact ⟨c', rfl⟩

theorem exists_rank_factorization {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) :
    ∃ (U : Matrix (Fin n) (Fin A.rank) ℂ) (V : Matrix (Fin A.rank) (Fin n) ℂ),
      A = U * V ∧ Function.Injective U.mulVec := by
  classical
  let W := LinearMap.range A.mulVecLin
  let e : W ≃ₗ[ℂ] (Fin A.rank → ℂ) := (Module.finBasis ℂ W).equivFun
  let u := W.subtype.comp e.symm.toLinearMap
  let v := e.toLinearMap.comp A.mulVecLin.rangeRestrict
  let U := LinearMap.toMatrix' u
  let V := LinearMap.toMatrix' v
  have hUl : Matrix.toLin' U = u := Matrix.toLin'_toMatrix' u
  have hVl : Matrix.toLin' V = v := Matrix.toLin'_toMatrix' v
  refine ⟨U, V, ?_, ?_⟩
  · apply Matrix.toLin'.injective
    rw [Matrix.toLin'_mul, hUl, hVl]
    apply LinearMap.ext
    intro x
    change A.mulVec x = _
    simp [u, v]
  · change Function.Injective (Matrix.toLin' U)
    rw [hUl]
    exact W.subtype_injective.comp e.symm.injective

/-- Exact rank criterion with arbitrary cutoffs. A feasible chart makes the rank increase at
every cutoff. An infeasible chart has a certificate at some finite cutoff. -/
theorem nonzero_iff_macaulay_rank_all_cutoffs {n r : ℕ}
    (U : Matrix (Fin n) (Fin r) ℂ) (V : Matrix (Fin r) (Fin n) ℂ)
    (hU : Function.Injective U.mulVec) :
    HasNonzeroIdempotent (U * V) ↔ ∃ j : Fin r, ∀ B : ℕ,
      (coefficientMatrix (chartSystem U V j) B).rank <
        (augmentedMatrix (chartSystem U V j) B).rank := by
  rw [nonzero_iff_chart_ideal_proper U V hU]
  refine exists_congr fun j => ?_
  simp only [one_mem_ideal_iff_exists_cutoff, not_exists, rank_increases_iff]

/-- If no nonzero idempotent exists, one finite cutoff certifies all charts simultaneously. -/
theorem no_idempotent_iff_one_common_rejection_cutoff {n r : ℕ}
    (U : Matrix (Fin n) (Fin r) ℂ) (V : Matrix (Fin r) (Fin n) ℂ)
    (hU : Function.Injective U.mulVec) :
    ¬HasNonzeroIdempotent (U * V) ↔ ∃ B : ℕ, ∀ j : Fin r,
      ¬(coefficientMatrix (chartSystem U V j) B).rank <
        (augmentedMatrix (chartSystem U V j) B).rank := by
  classical
  simp only [nonzero_iff_macaulay_rank_all_cutoffs U V hU, not_exists,
    Classical.not_forall, rank_increases_iff, not_not]
  constructor
  · intro h
    choose d hd using h
    refine ⟨∑ j, d j, fun j => polynomialSpan_mono _ ?_ (hd j)⟩
    exact Finset.single_le_sum (f := d) (fun k _ => Nat.zero_le _) (Finset.mem_univ j)
  · rintro ⟨B, h⟩ j
    exact ⟨B, h j⟩

/-- Feasible charts pass the specific cutoff in the accompanying informal proof. -/
theorem nonzero_implies_effective_cutoff_rank_increase {n r : ℕ}
    (U : Matrix (Fin n) (Fin r) ℂ) (V : Matrix (Fin r) (Fin n) ℂ)
    (hU : Function.Injective U.mulVec) (h : HasNonzeroIdempotent (U * V)) :
    ∃ j : Fin r,
      (coefficientMatrix (chartSystem U V j) (2^(r+2))).rank <
        (augmentedMatrix (chartSystem U V j) (2^(r+2))).rank := by
  obtain ⟨j, hj⟩ := (nonzero_iff_macaulay_rank_all_cutoffs U V hU).mp h
  exact ⟨j, hj _⟩

/-- Form of the rank criterion for an arbitrary complex structure matrix, including rank zero. -/
theorem structure_matrix_rank_criterion {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) :
    HasNonzeroIdempotent A ↔
      ∃ (U : Matrix (Fin n) (Fin A.rank) ℂ) (V : Matrix (Fin A.rank) (Fin n) ℂ),
        A = U * V ∧ Function.Injective U.mulVec ∧
          ∃ j : Fin A.rank, ∀ B : ℕ, (coefficientMatrix (chartSystem U V j) B).rank <
            (augmentedMatrix (chartSystem U V j) B).rank := by
  constructor
  · intro ha
    obtain ⟨U, V, hA, hU⟩ := exists_rank_factorization A
    refine ⟨U, V, hA, hU, (nonzero_iff_macaulay_rank_all_cutoffs U V hU).mp ?_⟩
    rwa [← hA]
  · rintro ⟨U, V, hA, hU, hj⟩
    rw [hA]
    exact (nonzero_iff_macaulay_rank_all_cutoffs U V hU).mpr hj

theorem rank_one_chart_polynomial {n : ℕ} (U : Matrix (Fin n) (Fin 1) ℂ)
    (V : Matrix (Fin 1) (Fin n) ℂ) :
    chartSystem U V 0 (some 0) =
      MvPolynomial.C (∑ a, V 0 a * (U a 0)^2) * (MvPolynomial.X (some 0))^2 -
        MvPolynomial.X (some 0) := by
  change (∑ a, MvPolynomial.C (V 0 a) * (linearForm U a)^2) - MvPolynomial.X (some 0) = _
  apply congrArg (fun p : Poly 1 => p - MvPolynomial.X (some 0))
  calc
    (∑ a, MvPolynomial.C (V 0 a) * (linearForm U a)^2) =
        ∑ a, MvPolynomial.C (V 0 a * (U a 0)^2) * (MvPolynomial.X (some 0))^2 := by
      apply Finset.sum_congr rfl
      intro a ha
      simp [linearForm, mul_pow, map_mul, map_pow, mul_assoc]
    _ = _ := by rw [map_sum, Finset.sum_mul]

/-- For image rank one, a cutoff of two already gives the exact rank test. -/
theorem rank_one_exact_cutoff {n : ℕ} (U : Matrix (Fin n) (Fin 1) ℂ)
    (V : Matrix (Fin 1) (Fin n) ℂ) (hU : Function.Injective U.mulVec) (B : ℕ) (hB : 2 ≤ B) :
    HasNonzeroIdempotent (U * V) ↔ (coefficientMatrix (chartSystem U V 0) B).rank <
      (augmentedMatrix (chartSystem U V 0) B).rank := by
  constructor
  · intro h
    obtain ⟨j, hj⟩ := (nonzero_iff_macaulay_rank_all_cutoffs U V hU).mp h
    rw [Subsingleton.elim j 0] at hj
    exact hj B
  · intro h
    rw [rank_increases_iff] at h
    let c := ∑ a, V 0 a * (U a 0)^2
    by_cases hc : c = 0
    · exfalso
      let p := chartSystem U V (0 : Fin 1)
      let q : Option (Fin 1) → Poly 1 := fun i => match i with
        | none => -1
        | some _ => -MvPolynomial.X none
      have hsome : p (some 0) = -MvPolynomial.X (some 0) := by
        simpa [c, hc, p] using rank_one_chart_polynomial U V
      have hnone : p none = MvPolynomial.X none * MvPolynomial.X (some 0) - 1 := rfl
      have hd : ∀ i, (q i).totalDegree + (p i).totalDegree ≤ B := by
        rintro (_ | i)
        · have hpn : (p none).totalDegree ≤ 2 := by
            rw [hnone]
            refine (MvPolynomial.totalDegree_sub _ _).trans ?_
            rw [MvPolynomial.totalDegree_one, Nat.max_zero]
            simpa using (MvPolynomial.totalDegree_mul (MvPolynomial.X none : Poly 1)
              (MvPolynomial.X (some 0)))
          simpa [q, MvPolynomial.totalDegree_neg] using hpn.trans hB
        · obtain rfl := Subsingleton.elim i 0
          simpa [q, hsome, MvPolynomial.totalDegree_neg] using hB
      have hs := bounded_identity_mem_polynomialSpan p q B hd
      have he : ∑ i, q i * p i = 1 := by
        simp only [Fintype.sum_option, Fin.sum_univ_one, hnone, hsome, q]
        ring
      rw [he] at hs
      exact h hs
    · apply (nonzero_iff_has_chart U V hU).mpr
      let z : Option (Fin 1) → ℂ := fun i => match i with
        | none => c
        | some _ => c⁻¹
      refine ⟨0, z, ?_⟩
      rintro (_ | i)
      · simp [chartSystem, z, mul_inv_cancel₀ hc]
      · obtain rfl := Subsingleton.elim i 0
        rw [rank_one_chart_polynomial]
        change MvPolynomial.aeval z (MvPolynomial.C c * MvPolynomial.X (some 0) ^ 2 - _) = _
        simp [z, pow_two, ← mul_assoc, mul_inv_cancel₀ hc]

section QuadraticEncoding

variable {ι κ : Type*}

abbrev PolarizationIndex (ι : Type*) := ι ⊕ (ι × ι)

/-- The coordinate linear forms and all sums of two coordinate linear forms. -/
def polarizationEmbedding (ι : Type*) : (ι → ℂ) →ₗ[ℂ] (PolarizationIndex ι → ℂ) where
  toFun x := fun k => match k with
    | Sum.inl i => x i
    | Sum.inr (i, j) => x i + x j
  map_add' x y := by
    funext k
    rcases k with i | ⟨i,j⟩
    · rfl
    · change (x i + y i) + (x j + y j) = (x i + x j) + (y i + y j)
      ring
  map_smul' c x := by
    funext k
    rcases k with i | ⟨i,j⟩
    · rfl
    · change c * x i + c * x j = c * (x i + x j)
      ring

theorem polarizationEmbedding_injective (ι : Type*) :
    Function.Injective (polarizationEmbedding ι) := by
  intro x y h
  funext i
  exact congrFun h (Sum.inl i)

/-- Polarization recovers a coordinate product from three square coordinates. -/
def recoverProduct (i j : ι) : (PolarizationIndex ι → ℂ) →ₗ[ℂ] ℂ where
  toFun z := (z (Sum.inr (i,j)) - z (Sum.inl i) - z (Sum.inl j)) / 2
  map_add' x y := by
    change ((x (.inr (i,j)) + y (.inr (i,j))) - (x (.inl i) + y (.inl i)) -
      (x (.inl j) + y (.inl j))) / 2 = _
    ring
  map_smul' c x := by
    change (c * x (.inr (i,j)) - c * x (.inl i) - c * x (.inl j)) / 2 = _
    simp only [RingHom.id_apply, smul_eq_mul]
    ring



@[simp] theorem recoverProduct_polarized (x : ι → ℂ) (i j : ι) :
    recoverProduct i j (squareCoordinates (polarizationEmbedding ι x)) = x i * x j := by
  change ((x i + x j)^2 - (x i)^2 - (x j)^2) / 2 = _
  ring

variable [Fintype ι]

def quadraticDecoder (T : κ → ι → ι → ℂ) :
    (PolarizationIndex ι → ℂ) →ₗ[ℂ] (κ → ℂ) :=
  LinearMap.pi fun k => ∑ i, ∑ j, T k i j • recoverProduct i j

def quadraticMap (T : κ → ι → ι → ℂ) (x : ι → ℂ) : κ → ℂ :=
  fun k => ∑ i, ∑ j, T k i j * (x i * x j)

theorem quadraticDecoder_polarized (T : κ → ι → ι → ℂ) (x : ι → ℂ) :
    quadraticDecoder T (squareCoordinates (polarizationEmbedding ι x)) = quadraticMap T x := by
  funext k
  simp [quadraticDecoder, quadraticMap]

variable [DecidableEq ι]

/-- A structure matrix for the evolution-algebra encoding of a homogeneous quadratic map. -/
def decoderEvolutionMatrix (decoder : (PolarizationIndex ι → ℂ) →ₗ[ℂ] (ι → ℂ)) :
    Matrix (PolarizationIndex ι) (PolarizationIndex ι) ℂ :=
  LinearMap.toMatrix' ((polarizationEmbedding ι).comp decoder)

theorem decoderEvolutionMatrix_mulVec
    (decoder : (PolarizationIndex ι → ℂ) →ₗ[ℂ] (ι → ℂ)) (z : PolarizationIndex ι → ℂ) :
    decoderEvolutionMatrix decoder *ᵥ z = polarizationEmbedding ι (decoder z) := by
  change Matrix.toLin' (LinearMap.toMatrix' ((polarizationEmbedding ι).comp decoder)) z = _
  simp

/-- The encoding preserves existence of a nonzero fixed point. Every ambient idempotent lies in
the embedded subspace, since its square lies there. -/
theorem decoder_fixed_point_iff_evolution_idempotent
    (decoder : (PolarizationIndex ι → ℂ) →ₗ[ℂ] (ι → ℂ)) :
    (∃ x : ι → ℂ, x ≠ 0 ∧ decoder (squareCoordinates (polarizationEmbedding ι x)) = x) ↔
      (∃ z : PolarizationIndex ι → ℂ, z ≠ 0 ∧ decoderEvolutionMatrix decoder *ᵥ squareCoordinates z = z) := by
  constructor
  · rintro ⟨x, hx, hq⟩
    refine ⟨polarizationEmbedding ι x, ?_, ?_⟩
    · intro h
      apply hx
      exact polarizationEmbedding_injective ι (by simpa using h)
    · rw [decoderEvolutionMatrix_mulVec, hq]
  · rintro ⟨z, hz, hq⟩
    rw [decoderEvolutionMatrix_mulVec] at hq
    let x := decoder (squareCoordinates z)
    have hxz : polarizationEmbedding ι x = z := hq
    refine ⟨x, ?_, ?_⟩
    · intro h
      exact hz (by simpa [h] using hxz.symm)
    · rw [hxz]

theorem quadratic_fixed_point_iff_evolution_idempotent (T : ι → ι → ι → ℂ) :
    (∃ x : ι → ℂ, x ≠ 0 ∧ quadraticMap T x = x) ↔
      (∃ z : PolarizationIndex ι → ℂ,
        z ≠ 0 ∧ decoderEvolutionMatrix (quadraticDecoder T) *ᵥ squareCoordinates z = z) := by
  simpa only [quadraticDecoder_polarized] using
    decoder_fixed_point_iff_evolution_idempotent (quadraticDecoder T)

end QuadraticEncoding

section QuadraticFeasibility

variable {ι κ : Type*} [Fintype ι]

structure AffineQuadraticSystem (ι κ : Type*) where
  constant : κ → ℂ
  linear : κ → ι → ℂ
  bilinear : κ → ι → ι → ℂ

def AffineQuadraticSystem.homogeneous (q : AffineQuadraticSystem ι κ)
    (j : κ) (t : ℂ) (y : ι → ℂ) : ℂ :=
  q.constant j * (t*t) + (∑ i, q.linear j i * (t*y i)) +
    ∑ i, ∑ k, q.bilinear j i k * (y i*y k)

abbrev WitnessIndex (ι κ : Type*) := Option (ι ⊕ κ)

/-- Coordinates `none`, `some (inl i)` and `some (inr j)` are the homogenizer, variables and
slack variables respectively. -/
def systemDecoder (q : AffineQuadraticSystem ι κ) :
    (PolarizationIndex (WitnessIndex ι κ) → ℂ) →ₗ[ℂ] (WitnessIndex ι κ → ℂ) :=
  LinearMap.pi fun a => match a with
    | none => recoverProduct none none
    | some (.inl i) => recoverProduct none (some (.inl i))
    | some (.inr j) =>
      recoverProduct none (some (.inr j)) +
        (q.constant j • recoverProduct none none +
          ∑ i, q.linear j i • recoverProduct none (some (.inl i))) +
        ∑ i, ∑ k, q.bilinear j i k • recoverProduct (some (.inl i)) (some (.inl k))

theorem systemDecoder_apply_polarized (q : AffineQuadraticSystem ι κ) (x : WitnessIndex ι κ → ℂ) :
    systemDecoder q (squareCoordinates (polarizationEmbedding (WitnessIndex ι κ) x)) =
      fun a => match a with
        | none => x none * x none
        | some (.inl i) => x none * x (some (.inl i))
        | some (.inr j) => x none * x (some (.inr j)) +
            q.homogeneous j (x none) (fun i => x (some (.inl i))) := by
  funext a
  rcases a with _ | (i | j) <;>
    simp [systemDecoder, AffineQuadraticSystem.homogeneous, add_assoc]

/-- Feasibility of a finite affine quadratic system is equivalent to existence of a nonzero
idempotent in an explicit evolution algebra. -/
theorem quadratic_feasibility_iff_evolution_idempotent [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (q : AffineQuadraticSystem ι κ) :
    (∃ y : ι → ℂ, ∀ j, q.homogeneous j 1 y = 0) ↔
      ∃ z : PolarizationIndex (WitnessIndex ι κ) → ℂ,
        z ≠ 0 ∧ decoderEvolutionMatrix (systemDecoder q) *ᵥ squareCoordinates z = z := by
  rw [← decoder_fixed_point_iff_evolution_idempotent (systemDecoder q)]
  constructor
  · rintro ⟨y, hy⟩
    let x : WitnessIndex ι κ → ℂ := fun a => match a with
      | none => 1
      | some (.inl i) => y i
      | some (.inr _) => 0
    refine ⟨x, ?_, ?_⟩
    · intro h
      exact one_ne_zero (congrFun h none)
    · rw [systemDecoder_apply_polarized]
      funext a
      rcases a with _ | (i | j) <;> simp [x, hy]
  · rintro ⟨x, hx, h⟩
    rw [systemDecoder_apply_polarized] at h
    have ht : x none * x none = x none := congrFun h none
    have hcases : x none = 0 ∨ x none = 1 := by
      have hz : x none * (x none - 1) = 0 := by rw [mul_sub, mul_one, ht, sub_self]
      exact mul_eq_zero.mp hz |>.imp_right sub_eq_zero.mp
    rcases hcases with ht0 | ht1
    · have hy (i : ι) : x (some (.inl i)) = 0 := by
        simpa [ht0] using (congrFun h (some (.inl i))).symm
      have hs (j : κ) : x (some (.inr j)) = 0 := by
        simpa [ht0, hy, AffineQuadraticSystem.homogeneous] using
          (congrFun h (some (.inr j))).symm
      exact False.elim (hx (by funext a; rcases a with _ | (i | j) <;> simp [ht0, hy, hs]))
    · refine ⟨fun i => x (some (.inl i)), fun j => ?_⟩
      have hs := congrFun h (some (.inr j))
      change x none * x (some (.inr j)) +
        q.homogeneous j (x none) (fun i => x (some (.inl i))) = x (some (.inr j)) at hs
      simpa [ht1] using hs

end QuadraticFeasibility

/- The accompanying informal proof specializes to the one cutoff `2^(r+2)` using an effective
Nullstellensatz. The exact theorem proved here quantifies over all cutoffs and explicitly
establishes the finite coefficient matrix at each cutoff. -/

#print axioms structure_matrix_rank_criterion
#print axioms nonzero_iff_macaulay_rank_all_cutoffs
#print axioms no_idempotent_iff_one_common_rejection_cutoff
#print axioms nonzero_implies_effective_cutoff_rank_increase
#print axioms rank_one_exact_cutoff
#print axioms quadratic_feasibility_iff_evolution_idempotent

end

end EvolutionIdempotents
