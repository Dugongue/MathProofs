import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.PrimitiveElement
import Mathlib.RingTheory.Nullstellensatz

open scoped Polynomial BigOperators

namespace RationalTensorGeometry

variable {k : Type*} [Field k]
variable {σ ι : Type*}

/-- A common zero in the chosen algebraic closure. -/
def GeometricSolvable (P : ι → MvPolynomial σ k) : Prop :=
  ∃ x : σ → AlgebraicClosure k, ∀ i, MvPolynomial.aeval x (P i) = 0

/-- A finite common-zero certificate. A root of the nonconstant polynomial serves as a
single parameter for all coordinates. The displayed multiplication equalities are polynomial
identities, so the certificate does not require a test for irreducibility. -/
def PositiveCertificate (P : ι → MvPolynomial σ k) : Prop :=
  ∃ (f : k[X]) (q : σ → k[X]) (r : ι → k[X]),
    0 < f.natDegree ∧ ∀ i, MvPolynomial.aeval q (P i) = f * r i

/-- A Nullstellensatz certificate with coefficients in the input field itself. -/
def NegativeCertificate [Fintype ι] (P : ι → MvPolynomial σ k) : Prop :=
  ∃ a : ι → MvPolynomial σ k, ∑ i, a i * P i = 1

private theorem degree_ne_zero_of_natDegree_pos {f : k[X]} (hf : 0 < f.natDegree) :
    f.degree ≠ 0 := by
  exact (Polynomial.natDegree_pos_iff_degree_pos.mp hf).ne'

/-- Every positive certificate gives a point over any extension containing a root of its
parameter polynomial. -/
theorem solution_of_parameter_root {P : ι → MvPolynomial σ k} {L : Type*} [Field L]
    [Algebra k L] {f : k[X]} {q : σ → k[X]} {r : ι → k[X]}
    (h : ∀ i, MvPolynomial.aeval q (P i) = f * r i) {z : L} (hz : f.aeval z = 0) :
    ∀ i, MvPolynomial.aeval (fun j ↦ (q j).aeval z) (P i) = 0 := by
  intro i
  rw [← MvPolynomial.comp_aeval_apply q (Polynomial.aeval z), h i, map_mul, hz, zero_mul]

theorem geometricSolvable_of_positiveCertificate {P : ι → MvPolynomial σ k}
    (h : PositiveCertificate P) : GeometricSolvable P := by
  obtain ⟨f, q, r, hf, h⟩ := h
  obtain ⟨z, hz⟩ := IsAlgClosed.exists_aeval_eq_zero (AlgebraicClosure k) f
    (degree_ne_zero_of_natDegree_pos hf)
  exact ⟨fun j ↦ (q j).aeval z, solution_of_parameter_root h hz⟩

theorem positiveCertificate_of_geometricSolvable [CharZero k] [Finite σ]
    {P : ι → MvPolynomial σ k} (h : GeometricSolvable P) : PositiveCertificate P := by
  classical
  obtain ⟨x, hx⟩ := h
  let L : IntermediateField k (AlgebraicClosure k) := IntermediateField.adjoin k (Set.range x)
  let y : σ → L := fun j ↦ ⟨x j, IntermediateField.subset_adjoin k _ (Set.mem_range_self j)⟩
  let : FiniteDimensional k L :=
    IntermediateField.finiteDimensional_adjoin
      (fun a _ ↦ Algebra.IsIntegral.isIntegral (R := k) a)
  have hy (i : ι) : MvPolynomial.aeval y (P i) = 0 := by
    apply L.val.injective
    change L.val (MvPolynomial.aeval y (P i)) = L.val (0 : L)
    rw [MvPolynomial.comp_aeval_apply, map_zero]
    exact hx i
  obtain ⟨z, hz⟩ := Field.exists_primitive_element k L
  have htop : Algebra.adjoin k {z} = ⊤ := Algebra.adjoin_eq_top_of_primitive_element
    (Algebra.IsIntegral.isIntegral (R := k) z).isAlgebraic hz
  have hq (j : σ) : ∃ q : k[X], q.aeval z = y j := by
    have hm : y j ∈ Algebra.adjoin k {z} := by rw [htop]; trivial
    rwa [Algebra.adjoin_singleton_eq_range_aeval] at hm
  choose q hq using hq
  have hdvd (i : ι) : minpoly k z ∣ MvPolynomial.aeval q (P i) := by
    apply minpoly.dvd k z
    rw [MvPolynomial.comp_aeval_apply]
    simpa only [hq] using hy i
  choose r hr using hdvd
  exact ⟨minpoly k z, q, r, minpoly.natDegree_pos (Algebra.IsIntegral.isIntegral (R := k) z), hr⟩

theorem geometricSolvable_iff_positiveCertificate [CharZero k] [Finite σ]
    (P : ι → MvPolynomial σ k) : GeometricSolvable P ↔ PositiveCertificate P :=
  ⟨positiveCertificate_of_geometricSolvable, geometricSolvable_of_positiveCertificate⟩

theorem not_geometricSolvable_of_negativeCertificate [Fintype ι]
    {P : ι → MvPolynomial σ k} (h : NegativeCertificate P) : ¬ GeometricSolvable P := by
  obtain ⟨a, ha⟩ := h
  rintro ⟨x, hx⟩
  have he := congrArg (MvPolynomial.aeval x) ha
  simp only [map_sum, map_mul, hx, mul_zero, Finset.sum_const_zero, map_one] at he
  exact zero_ne_one he

theorem negativeCertificate_of_not_geometricSolvable [Finite σ] [Fintype ι]
    {P : ι → MvPolynomial σ k} (h : ¬ GeometricSolvable P) : NegativeCertificate P := by
  classical
  apply Ideal.mem_span_range_iff_exists_fun.mp
  by_contra h1
  have hproper : Ideal.span (Set.range P) ≠ ⊤ := fun e ↦ h1 (by rw [e]; trivial)
  obtain ⟨M, hM, hle⟩ := (Ideal.span (Set.range P)).exists_le_maximal hproper
  obtain ⟨x, hx⟩ := MvPolynomial.eq_vanishingIdeal_singleton_of_isMaximal (AlgebraicClosure k) hM
  apply h
  refine ⟨x, fun i ↦ MvPolynomial.mem_vanishingIdeal_singleton_iff x (P i) |>.mp ?_⟩
  rw [← hx]
  exact hle (Ideal.subset_span (Set.mem_range_self i))

theorem not_geometricSolvable_iff_negativeCertificate [Finite σ] [Fintype ι]
    (P : ι → MvPolynomial σ k) : ¬ GeometricSolvable P ↔ NegativeCertificate P :=
  ⟨negativeCertificate_of_not_geometricSolvable, not_geometricSolvable_of_negativeCertificate⟩

theorem geometric_certificate_dichotomy [CharZero k] [Finite σ] [Fintype ι]
    (P : ι → MvPolynomial σ k) :
    (PositiveCertificate P ∨ NegativeCertificate P) ∧
      ¬ (PositiveCertificate P ∧ NegativeCertificate P) := by
  constructor
  · by_cases h : GeometricSolvable P
    · exact Or.inl (positiveCertificate_of_geometricSolvable h)
    · exact Or.inr (negativeCertificate_of_not_geometricSolvable h)
  · rintro ⟨hy, hn⟩
    exact not_geometricSolvable_of_negativeCertificate hn
      (geometricSolvable_of_positiveCertificate hy)


namespace Sparse

/-- Sparse terms permit arbitrary order, duplicate exponents, and zero coefficients. -/
abbrev Terms (E R : Type*) := List (E × R)

/-- Direct coefficient extraction from encoded terms. -/
def coefficient {E R : Type*} [DecidableEq E] [AddMonoid R]
    (terms : Terms E R) (exponent : E) : R :=
  terms.foldr (fun term c ↦ (if term.1 = exponent then term.2 else 0) + c) 0

/-- Compare only the exponent keys present in either list. -/
def equal {E R : Type*} [DecidableEq E] [DecidableEq R] [AddMonoid R]
    (lhs rhs : Terms E R) : Bool :=
  (lhs ++ rhs).all (fun term ↦ decide (coefficient lhs term.1 = coefficient rhs term.1))

/-- Expand the product without any normalization or division. -/
def multiply {E R : Type*} [Add E] [Mul R] (lhs rhs : Terms E R) : Terms E R :=
  lhs.flatMap (fun a ↦ rhs.map (fun b ↦ (a.1 + b.1, a.2 * b.2)))

variable {E R : Type*} [AddMonoid E] [CommSemiring R]

/-- Interpret a list in the corresponding polynomial algebra. -/
noncomputable def interpret (terms : Terms E R) : AddMonoidAlgebra R E :=
  terms.foldr (fun term p ↦ AddMonoidAlgebra.single term.1 term.2 + p) 0

@[simp]
theorem interpret_nil : interpret ([] : Terms E R) = 0 := rfl

@[simp]
theorem interpret_cons (a : E × R) (xs : Terms E R) :
    interpret (a :: xs) = AddMonoidAlgebra.single a.1 a.2 + interpret xs := rfl

theorem interpret_append (xs ys : Terms E R) :
    interpret (xs ++ ys) = interpret xs + interpret ys := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, add_assoc]

theorem interpret_coefficient [DecidableEq E] (terms : Terms E R) (e : E) :
    (interpret terms).coeff e = coefficient terms e := by
  induction terms with
  | nil => simp [coefficient]
  | cons a terms ih =>
    change (interpret (a :: terms)).coeff e =
      (if a.1 = e then a.2 else 0) + coefficient terms e
    simp [AddMonoidAlgebra.coeff_single, Finsupp.single_apply, ih]

omit [AddMonoid E] in
private theorem coefficient_zero_of_absent [DecidableEq E] (terms : Terms E R) (e : E)
    (h : ¬ ∃ c : R, (e, c) ∈ terms) : coefficient terms e = 0 := by
  induction terms with
  | nil => rfl
  | cons a terms ih =>
    have hain : a.1 ≠ e := by
      rintro he
      apply h
      refine ⟨a.2, ?_⟩
      have he' : (e, a.2) = a := Prod.ext he.symm rfl
      rw [he']
      exact List.mem_cons_self ..
    have htail : ¬ ∃ c : R, (e, c) ∈ terms := by
      rintro ⟨c, hc⟩
      exact h ⟨c, List.mem_cons_of_mem _ hc⟩
    change (if a.1 = e then a.2 else 0) + coefficient terms e = 0
    simp [hain, ih htail]

theorem equal_iff [DecidableEq E] [DecidableEq R] (lhs rhs : Terms E R) :
    equal lhs rhs = true ↔ interpret lhs = interpret rhs := by
  rw [equal, List.all_eq_true]
  simp only [decide_eq_true_eq]
  constructor
  · intro h
    apply AddMonoidAlgebra.ext
    apply Finsupp.ext
    intro e
    rw [interpret_coefficient, interpret_coefficient]
    by_cases hm : ∃ c : R, (e, c) ∈ lhs ++ rhs
    · obtain ⟨c, hc⟩ := hm
      exact h (e, c) hc
    · rw [coefficient_zero_of_absent lhs e, coefficient_zero_of_absent rhs e]
      · rintro ⟨c, hc⟩
        exact hm ⟨c, List.mem_append.mpr (Or.inr hc)⟩
      · rintro ⟨c, hc⟩
        exact hm ⟨c, List.mem_append.mpr (Or.inl hc)⟩
  · intro h a _
    rw [← interpret_coefficient, ← interpret_coefficient, h]

private theorem interpret_multiply_single (a : E × R) (ys : Terms E R) :
    interpret (ys.map fun b ↦ (a.1 + b.1, a.2 * b.2)) =
      AddMonoidAlgebra.single a.1 a.2 * interpret ys := by
  induction ys with
  | nil => simp
  | cons b ys ih =>
    simp [ih, mul_add, AddMonoidAlgebra.single_mul_single]

theorem interpret_multiply (lhs rhs : Terms E R) :
    interpret (multiply lhs rhs) = interpret lhs * interpret rhs := by
  induction lhs with
  | nil => simp [multiply]
  | cons a lhs ih =>
    change interpret ((rhs.map fun b ↦ (a.1 + b.1, a.2 * b.2)) ++ multiply lhs rhs) = _
    rw [interpret_append, interpret_multiply_single, ih, interpret_cons, add_mul]

theorem interpret_surjective :
    Function.Surjective (interpret : Terms E R → AddMonoidAlgebra R E) := by
  intro p
  induction p using AddMonoidAlgebra.induction with
  | zero => exact ⟨[], rfl⟩
  | single_add e c p _ _ ih =>
    obtain ⟨ts, rfl⟩ := ih
    exact ⟨(e, c) :: ts, rfl⟩


/-- Flatten a list of sparse polynomials to encode their sum. -/
theorem interpret_flatten (ps : List (Terms E R)) :
    interpret ps.flatten = (ps.map interpret).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp [interpret_append, ih]

/-- Executable finite vector as a finitely supported function. -/
def exponentVector {n : ℕ} (values : Fin n → ℕ) : Fin n →₀ ℕ where
  support := Finset.univ.filter (fun j ↦ values j ≠ 0)
  toFun := values
  mem_support_toFun := by simp

/-- Use the executable coordinate sum with exact support for the raw checker. -/
def addExponent {n : ℕ} (d e : Fin n →₀ ℕ) : Fin n →₀ ℕ :=
  exponentVector (fun j ↦ d j + e j)

theorem addExponent_eq_add {n : ℕ} (d e : Fin n →₀ ℕ) :
    addExponent d e = d + e := by
  ext j
  rfl

def multiplyMultivariate {n : ℕ} (lhs rhs : Terms (Fin n →₀ ℕ) ℚ) :
    Terms (Fin n →₀ ℕ) ℚ :=
  lhs.flatMap (fun a ↦ rhs.map (fun b ↦ (addExponent a.1 b.1, a.2 * b.2)))

theorem multiplyMultivariate_eq_multiply {n : ℕ} (lhs rhs : Terms (Fin n →₀ ℕ) ℚ) :
    multiplyMultivariate lhs rhs = multiply lhs rhs := by
  simp only [multiplyMultivariate, multiply, addExponent_eq_add]

/-- Check an explicit Nullstellensatz identity over the rationals by exact coefficient arithmetic. -/
def checkNegative {n m : ℕ}
    (P a : Fin m → Terms (Fin n →₀ ℕ) ℚ) : Bool :=
  equal (List.ofFn (fun i ↦ multiplyMultivariate (a i) (P i))).flatten [(0, 1)]

theorem checkNegative_iff {n m : ℕ}
    (P a : Fin m → Terms (Fin n →₀ ℕ) ℚ) :
    checkNegative P a = true ↔ ∑ i, interpret (a i) * interpret (P i) = 1 := by
  rw [checkNegative, equal_iff, interpret_flatten, List.map_ofFn, List.sum_ofFn]
  simp [multiplyMultivariate_eq_multiply, interpret_multiply, MvPolynomial.one_def,
    ← MvPolynomial.single_eq_monomial]

theorem negativeCertificate_iff_exists_checkNegative {n m : ℕ}
    (P : Fin m → Terms (Fin n →₀ ℕ) ℚ) :
    NegativeCertificate (fun i ↦ interpret (P i)) ↔ ∃ a, checkNegative P a = true := by
  constructor
  · rintro ⟨a, ha⟩
    have hs (i : Fin m) := interpret_surjective (a i)
    choose raw hraw using hs
    exact ⟨raw, (checkNegative_iff P raw).mpr (by simpa only [hraw] using ha)⟩
  · rintro ⟨raw, hraw⟩
    exact ⟨fun i ↦ interpret (raw i), (checkNegative_iff P raw).mp hraw⟩


/-- The executable positive checker expands the substitutions as univariate sparse terms. -/
def power {E R : Type*} [AddMonoid E] [CommSemiring R] (p : Terms E R) : ℕ → Terms E R
  | 0 => [(0, 1)]
  | d + 1 => multiply (power p d) p

def product {E R : Type*} [AddMonoid E] [CommSemiring R]
    (ps : List (Terms E R)) : Terms E R :=
  ps.foldr multiply [(0, 1)]

def substitute {n : ℕ} (p : Terms (Fin n →₀ ℕ) ℚ)
    (q : Fin n → Terms ℕ ℚ) : Terms ℕ ℚ :=
  p.flatMap fun term ↦
    multiply [(0, term.2)] (product (List.ofFn fun j ↦ power (q j) (term.1 j)))

noncomputable def univariate (p : Terms ℕ ℚ) : ℚ[X] :=
  (Polynomial.toFinsuppIso ℚ).symm (interpret p)

@[simp] theorem univariate_nil : univariate [] = 0 := by simp [univariate]

theorem univariate_append (p q : Terms ℕ ℚ) :
    univariate (p ++ q) = univariate p + univariate q := by
  simp [univariate, interpret_append]

theorem univariate_multiply (p q : Terms ℕ ℚ) :
    univariate (multiply p q) = univariate p * univariate q := by
  simp [univariate, interpret_multiply]

@[simp] theorem univariate_constant (c : ℚ) :
    univariate [(0, c)] = Polynomial.C c := by
  change (Polynomial.toFinsuppIso ℚ).symm
    (AddMonoidAlgebra.single 0 c + 0) = _
  rw [add_zero]
  rfl

theorem univariate_power (p : Terms ℕ ℚ) (d : ℕ) :
    univariate (power p d) = univariate p ^ d := by
  induction d with
  | zero => simp [power]
  | succ d ih => rw [power, univariate_multiply, ih, pow_succ]

theorem univariate_product (ps : List (Terms ℕ ℚ)) :
    univariate (product ps) = (ps.map univariate).prod := by
  induction ps with
  | nil => simp [product]
  | cons p ps ih =>
    change univariate (multiply p (product ps)) = univariate p * (ps.map univariate).prod
    rw [univariate_multiply, ih]

theorem univariate_substitute {n : ℕ} (p : Terms (Fin n →₀ ℕ) ℚ)
    (q : Fin n → Terms ℕ ℚ) :
    univariate (substitute p q) = MvPolynomial.aeval (fun j ↦ univariate (q j)) (interpret p) := by
  induction p with
  | nil => simp [substitute]
  | cons a p ih =>
    change univariate (multiply [(0, a.2)] (product
      (List.ofFn fun j ↦ power (q j) (a.1 j))) ++ substitute p q) = _
    rw [univariate_append, ih, interpret_cons, map_add, univariate_multiply,
      univariate_constant, univariate_product, List.map_ofFn, List.prod_ofFn,
      MvPolynomial.single_eq_monomial, MvPolynomial.aeval_monomial,
      Finsupp.prod_fintype _ _ (fun _ ↦ pow_zero _)]
    simp [univariate_power, Polynomial.algebraMap_eq]

theorem equal_iff_univariate (p q : Terms ℕ ℚ) :
    equal p q = true ↔ univariate p = univariate q := by
  rw [equal_iff]
  exact (Polynomial.toFinsuppIso ℚ).symm.injective.eq_iff.symm

def nonconstant (p : Terms ℕ ℚ) : Bool :=
  p.any fun term ↦ decide (0 < term.1 ∧ coefficient p term.1 ≠ 0)

theorem nonconstant_iff (p : Terms ℕ ℚ) :
    nonconstant p = true ↔ 0 < (univariate p).natDegree := by
  have hc (e : ℕ) : (univariate p).coeff e = coefficient p e :=
    interpret_coefficient p e
  rw [nonconstant, List.any_eq_true]
  simp only [decide_eq_true_eq]
  constructor
  · rintro ⟨⟨e, c⟩, _, he, hn⟩
    exact he.trans_le (Polynomial.le_natDegree_of_ne_zero (by rwa [hc]))
  · intro hp
    let d := (univariate p).natDegree
    have hne : univariate p ≠ 0 := by
      intro he
      rw [he, Polynomial.natDegree_zero] at hp
      exact (lt_irrefl 0) hp
    have hn : coefficient p d ≠ 0 := by
      rw [← hc, Polynomial.coeff_natDegree]
      exact Polynomial.leadingCoeff_ne_zero.mpr hne
    have hm : ∃ c : ℚ, (d, c) ∈ p := by
      by_contra hm
      exact hn (coefficient_zero_of_absent p d hm)
    obtain ⟨c, hc⟩ := hm
    exact ⟨(d, c), hc, hp, hn⟩

def checkPositive {n m : ℕ} (P : Fin m → Terms (Fin n →₀ ℕ) ℚ)
    (f : Terms ℕ ℚ) (q : Fin n → Terms ℕ ℚ) (r : Fin m → Terms ℕ ℚ) : Bool :=
  nonconstant f &&
    (List.finRange m).all fun i ↦ equal (substitute (P i) q) (multiply f (r i))

theorem checkPositive_iff {n m : ℕ} (P : Fin m → Terms (Fin n →₀ ℕ) ℚ)
    (f : Terms ℕ ℚ) (q : Fin n → Terms ℕ ℚ) (r : Fin m → Terms ℕ ℚ) :
    checkPositive P f q r = true ↔
      0 < (univariate f).natDegree ∧
        ∀ i, MvPolynomial.aeval (fun j ↦ univariate (q j)) (interpret (P i)) =
          univariate f * univariate (r i) := by
  simp only [checkPositive, Bool.and_eq_true, nonconstant_iff, List.all_eq_true,
    List.mem_finRange, true_implies, equal_iff_univariate, univariate_substitute, univariate_multiply]

theorem univariate_surjective : Function.Surjective univariate :=
  (Polynomial.toFinsuppIso ℚ).symm.surjective.comp interpret_surjective

theorem positiveCertificate_iff_exists_checkPositive {n m : ℕ}
    (P : Fin m → Terms (Fin n →₀ ℕ) ℚ) :
    PositiveCertificate (fun i ↦ interpret (P i)) ↔ ∃ f q r, checkPositive P f q r = true := by
  constructor
  · rintro ⟨f, q, r, hf, h⟩
    obtain ⟨fr, hfr⟩ := univariate_surjective f
    have hq (j : Fin n) := univariate_surjective (q j)
    have hr (i : Fin m) := univariate_surjective (r i)
    choose qr hqr using hq
    choose rr hrr using hr
    refine ⟨fr, qr, rr, (checkPositive_iff P fr qr rr).mpr ?_⟩
    simpa only [hfr, hqr, hrr] using And.intro hf h
  · rintro ⟨f, q, r, h⟩
    obtain ⟨hf, hr⟩ := (checkPositive_iff P f q r).mp h
    exact ⟨univariate f, fun j ↦ univariate (q j), fun i ↦ univariate (r i), hf, hr⟩

/-- Sound and complete Boolean certificates for geometric feasibility of an arbitrary sparse
rational system. The dimensions are unrestricted and roles of the certificates are exclusive. -/
theorem geometricSolvable_iff_exists_checkPositive {n m : ℕ}
    (P : Fin m → Terms (Fin n →₀ ℕ) ℚ) :
    GeometricSolvable (fun i ↦ interpret (P i)) ↔ ∃ f q r, checkPositive P f q r = true :=
  (geometricSolvable_iff_positiveCertificate _).trans (positiveCertificate_iff_exists_checkPositive P)

theorem not_geometricSolvable_iff_exists_checkNegative {n m : ℕ}
    (P : Fin m → Terms (Fin n →₀ ℕ) ℚ) :
    ¬ GeometricSolvable (fun i ↦ interpret (P i)) ↔ ∃ a, checkNegative P a = true :=
  (not_geometricSolvable_iff_negativeCertificate _).trans (negativeCertificate_iff_exists_checkNegative P)

end Sparse

end RationalTensorGeometry
