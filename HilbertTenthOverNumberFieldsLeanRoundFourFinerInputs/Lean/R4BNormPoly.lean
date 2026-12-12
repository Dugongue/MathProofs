import Mathproof.H10NumberFields.R3BLemmaA3

/-!
# the norm-polynomial valuation core of Lemma A.3 (arXiv 2612.08971, l.1840–1856)

`R3B.Gap_NormPolyCore` is reduced to the strictly smaller `Gap_NormPolySplit` (the algebraic number
theory of l.1846–1850: normal closure, embeddings, integral and locally invertible change of
variables `S_σ = ∑ⱼ σ(ωⱼ) Tⱼ` at unramified places, and `G(y, T) = ∏_σ (1 + u_σ S_σ)`), by proving
the local valuation argument of l.1850–1854 over an arbitrary valued field (`np2_core`):

* `PS_eq`: in the `S`-variables, `∏_σ (1 + u_σ S_σ) = ∑_B (∏_{σ ∈ B} u_σ) S^B`;
* `exists_A`: ordering the valuations, the first negative odd one at position `m` gives a set `A` of
  size `m` whose valuation sum is negative odd and is the least among all `m`-sets;
* `coeff_bind_lt`: an integral linear substitution does not lower the least coefficient valuation in
  any fixed homogeneous degree (and, applied to the inverse substitution, does not raise it);
* hence some `T`-coefficient of degree `m` has valuation exactly the sum over `A`, negative and odd.

Valuations are Mathlib's `Valuation L ℤᵐ⁰`; "negative odd valuation" is `0 < log w(z)` and odd.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4B

open NumberField IsDedekindDomain MvPolynomial

section Local

variable {L : Type} [Field L] (w : Valuation L (WithZero (Multiplicative ℤ))) {n : ℕ}

/-- The linear forms `S_σ = ∑ⱼ M_{σj} Tⱼ`. -/
noncomputable def linForm (M : Matrix (Fin n) (Fin n) L) (σ : Fin n) : MvPolynomial (Fin n) L :=
  ∑ j, C (M σ j) * X j

/-- `∏_σ (1 + u_σ S_σ)` in the `S`-variables. -/
noncomputable def PS (u : Fin n → L) : MvPolynomial (Fin n) L := ∏ σ, (1 + C (u σ) * X σ)

/-- `∏_σ (1 + u_σ S_σ(T))` in the `T`-variables. -/
noncomputable def PT (u : Fin n → L) (M : Matrix (Fin n) (Fin n) L) : MvPolynomial (Fin n) L :=
  ∏ σ, (1 + C (u σ) * linForm M σ)

theorem PT_eq (u : Fin n → L) (M : Matrix (Fin n) (Fin n) L) :
    PT u M = bind₁ (linForm M) (PS u) := by
  simp [PT, PS, map_prod]

/-- Polynomials with `w`-integral coefficients. -/
def IntCoeffs (p : MvPolynomial (Fin n) L) : Prop := ∀ β, w (p.coeff β) ≤ 1

theorem intCoeffs_one : IntCoeffs w (1 : MvPolynomial (Fin n) L) := by
  intro β
  classical
  rw [coeff_one]
  split_ifs <;> simp

theorem intCoeffs_mul {p q : MvPolynomial (Fin n) L} (hp : IntCoeffs w p) (hq : IntCoeffs w q) :
    IntCoeffs w (p * q) := by
  intro β
  classical
  rw [coeff_mul]
  refine Valuation.map_sum_le _ (fun x _ => ?_)
  rw [map_mul]
  exact mul_le_one' (hp _) (hq _)

theorem intCoeffs_prod {ι : Type} (s : Finset ι) (f : ι → MvPolynomial (Fin n) L)
    (h : ∀ i ∈ s, IntCoeffs w (f i)) : IntCoeffs w (∏ i ∈ s, f i) :=
  Finset.prod_induction f (IntCoeffs w) (fun _ _ => intCoeffs_mul w) (intCoeffs_one w) h

theorem intCoeffs_pow {p : MvPolynomial (Fin n) L} (hp : IntCoeffs w p) (k : ℕ) :
    IntCoeffs w (p ^ k) := by
  induction k with
  | zero => rw [pow_zero]; exact intCoeffs_one w
  | succ k ih => rw [pow_succ]; exact intCoeffs_mul w ih hp

theorem intCoeffs_linForm {M : Matrix (Fin n) (Fin n) L} (hM : ∀ i j, w (M i j) ≤ 1)
    (σ : Fin n) : IntCoeffs w (linForm M σ) := by
  intro β
  classical
  rw [linForm, coeff_sum]
  refine Valuation.map_sum_le _ (fun j _ => ?_)
  rw [coeff_C_mul, map_mul, coeff_X]
  split_ifs
  · rw [map_one, mul_one]; exact hM σ j
  · rw [map_zero, mul_zero]; exact zero_le'

theorem linForm_isHomogeneous (M : Matrix (Fin n) (Fin n) L) (σ : Fin n) :
    (linForm M σ).IsHomogeneous 1 :=
  IsHomogeneous.sum _ _ _ (fun j _ => (isHomogeneous_X (R := L) j).C_mul _)

/-- **An integral linear substitution does not lower the least coefficient valuation in a fixed
homogeneous degree** (strict form). -/
theorem coeff_bind_lt {M : Matrix (Fin n) (Fin n) L} (hM : ∀ i j, w (M i j) ≤ 1)
    (Q : MvPolynomial (Fin n) L) (m : ℕ) (γ : WithZero (Multiplicative ℤ))
    (hQ : ∀ α : Fin n →₀ ℕ, α.degree = m → w (Q.coeff α) < γ) :
    ∀ β : Fin n →₀ ℕ, β.degree = m → w ((bind₁ (linForm M) Q).coeff β) < γ := by
  classical
  intro β hβ
  have hγ : γ ≠ 0 := by
    intro h
    have := hQ β hβ
    rw [h] at this
    exact not_lt_zero' this
  conv_lhs => rw [Q.as_sum]
  rw [map_sum, coeff_sum]
  refine Valuation.map_sum_lt _ hγ (fun α _ => ?_)
  rw [bind₁_monomial, coeff_C_mul, map_mul]
  have hhom : (∏ i ∈ α.support, linForm M i ^ α i).IsHomogeneous α.degree := by
    have := IsHomogeneous.prod α.support (fun i => linForm M i ^ α i) (fun i => 1 * α i)
      (fun i _ => (linForm_isHomogeneous M i).pow (α i))
    simpa [Finsupp.degree_apply] using this
  by_cases hα : α.degree = m
  · have h1 := hQ α hα
    have h2 : w ((∏ i ∈ α.support, linForm M i ^ α i).coeff β) ≤ 1 :=
      intCoeffs_prod w _ _ (fun i _ => intCoeffs_pow w (intCoeffs_linForm w hM i) _) β
    calc w (Q.coeff α) * w ((∏ i ∈ α.support, linForm M i ^ α i).coeff β)
        ≤ w (Q.coeff α) * 1 := mul_le_mul_right h2 _
      _ = w (Q.coeff α) := mul_one _
      _ < γ := h1
  · rw [hhom.coeff_eq_zero (by rw [hβ]; exact fun h => hα h.symm), map_zero, mul_zero]
    exact zero_lt_iff.mpr hγ

/-- The same, non-strict form. -/
theorem coeff_bind_le {M : Matrix (Fin n) (Fin n) L} (hM : ∀ i j, w (M i j) ≤ 1)
    (Q : MvPolynomial (Fin n) L) (m : ℕ) (γ : WithZero (Multiplicative ℤ)) (hγ : γ ≠ 0)
    (hQ : ∀ α : Fin n →₀ ℕ, α.degree = m → w (Q.coeff α) ≤ γ) :
    ∀ β : Fin n →₀ ℕ, β.degree = m → w ((bind₁ (linForm M) Q).coeff β) ≤ γ := fun β hβ =>
  (WithZero.lt_mul_exp_iff_le hγ).mp (coeff_bind_lt w hM Q m _
    (fun α hα => (WithZero.lt_mul_exp_iff_le hγ).mpr (hQ α hα)) β hβ)

/-- The inverse substitution. -/
theorem bind_bind_inv (M M' : Matrix (Fin n) (Fin n) L) (hMM : M * M' = 1)
    (p : MvPolynomial (Fin n) L) : bind₁ (linForm M') (bind₁ (linForm M) p) = p := by
  classical
  rw [bind₁_bind₁]
  have h : (fun i => bind₁ (linForm M') (linForm M i)) = X := by
    funext σ
    have e : ∀ τ, ∑ j, M σ j * M' j τ = if σ = τ then 1 else 0 := fun τ => by
      rw [← Matrix.mul_apply, hMM, Matrix.one_apply]
    calc bind₁ (linForm M') (linForm M σ)
        = ∑ j, ∑ τ, C (M σ j * M' j τ) * X τ := by
          simp only [linForm, map_sum, map_mul, bind₁_C_right, bind₁_X_right]
          refine Finset.sum_congr rfl (fun j _ => ?_)
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl (fun τ _ => ?_)
          rw [← mul_assoc, ← map_mul]
      _ = ∑ τ, C (∑ j, M σ j * M' j τ) * X τ := by
          rw [Finset.sum_comm]; simp only [map_sum, Finset.sum_mul]
      _ = X σ := by simp [e]
  rw [h, bind₁_X_left]
  rfl

/-- The indicator monomial `S^B`. -/
noncomputable def ind (B : Finset (Fin n)) : Fin n →₀ ℕ := ∑ σ ∈ B, Finsupp.single σ 1

theorem ind_apply (B : Finset (Fin n)) (σ : Fin n) : ind B σ = if σ ∈ B then 1 else 0 := by
  classical
  simp [ind, Finsupp.finsetSum_apply, Finsupp.single_apply]

theorem ind_degree (B : Finset (Fin n)) : (ind B).degree = B.card := by
  simp [ind, map_sum]

theorem ind_injective {B B' : Finset (Fin n)} (h : ind B = ind B') : B = B' := by
  ext σ
  have := congrArg (fun f => f σ) h
  simp only [ind_apply] at this
  by_cases h1 : σ ∈ B <;> by_cases h2 : σ ∈ B' <;> simp_all

theorem PS_eq (u : Fin n → L) :
    PS u = ∑ B ∈ (Finset.univ : Finset (Fin n)).powerset, monomial (ind B) (∏ σ ∈ B, u σ) := by
  rw [PS, Finset.prod_one_add]
  refine Finset.sum_congr rfl (fun B _ => ?_)
  rw [Finset.prod_mul_distrib, ← map_prod]
  have hX : (∏ σ ∈ B, (X σ : MvPolynomial (Fin n) L)) = monomial (ind B) 1 := by
    rw [ind, monomial_sum_one]; rfl
  rw [hX, C_mul_monomial, mul_one]

theorem coeff_PS (u : Fin n → L) (β : Fin n →₀ ℕ) :
    (PS u).coeff β = ∑ B ∈ (Finset.univ : Finset (Fin n)).powerset,
      if ind B = β then ∏ σ ∈ B, u σ else 0 := by
  classical
  rw [PS_eq, coeff_sum]
  refine Finset.sum_congr rfl (fun B _ => ?_)
  rw [coeff_monomial]

theorem coeff_PS_ind (u : Fin n → L) (A : Finset (Fin n)) :
    (PS u).coeff (ind A) = ∏ σ ∈ A, u σ := by
  classical
  rw [coeff_PS, Finset.sum_eq_single A]
  · simp
  · intro B _ hB; rw [if_neg (fun h => hB (ind_injective h))]
  · intro h; exact absurd (Finset.mem_powerset.mpr (Finset.subset_univ A)) h

theorem log_prod_val (u : Fin n → L) (B : Finset (Fin n)) (hB : ∀ σ ∈ B, u σ ≠ 0) :
    WithZero.log (w (∏ σ ∈ B, u σ)) = ∑ σ ∈ B, WithZero.log (w (u σ)) := by
  classical
  induction B using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    have ha0 : w (u a) ≠ 0 := (Valuation.ne_zero_iff w).mpr (hB a (Finset.mem_insert_self a s))
    have hs0 : w (∏ σ ∈ s, u σ) ≠ 0 := (Valuation.ne_zero_iff w).mpr
      (Finset.prod_ne_zero_iff.mpr (fun σ hσ => hB σ (Finset.mem_insert_of_mem hσ)))
    rw [Finset.prod_insert ha, Finset.sum_insert ha, map_mul, WithZero.log_mul ha0 hs0,
      ih (fun σ hσ => hB σ (Finset.mem_insert_of_mem hσ))]

/-- **The ordering argument** (l.1852–1853): the first negative odd valuation, at position `m`,
gives an `m`-set `A` of least valuation sum, and that sum is negative and odd. (Written with
`log w = -ord`.) -/
theorem exists_A (u : Fin n → L) (σ₀ : Fin n) (h0 : u σ₀ ≠ 0)
    (hodd : 0 < WithZero.log (w (u σ₀)) ∧ Odd (WithZero.log (w (u σ₀)))) :
    ∃ A : Finset (Fin n), (∀ σ ∈ A, u σ ≠ 0) ∧ 0 < ∑ σ ∈ A, WithZero.log (w (u σ)) ∧
      Odd (∑ σ ∈ A, WithZero.log (w (u σ))) ∧
      ∀ B : Finset (Fin n), B.card = A.card → (∀ σ ∈ B, u σ ≠ 0) →
        ∑ σ ∈ B, WithZero.log (w (u σ)) ≤ ∑ σ ∈ A, WithZero.log (w (u σ)) := by
  classical
  obtain ⟨lam, hlam⟩ : ∃ lam : Fin n → ℤ, ∀ σ, lam σ = WithZero.log (w (u σ)) :=
    ⟨_, fun _ => rfl⟩
  simp only [← hlam] at hodd ⊢
  obtain ⟨s, hsO, hsmax⟩ := (Finset.univ.filter
    (fun σ => u σ ≠ 0 ∧ 0 < lam σ ∧ Odd (lam σ))).exists_max_image lam
    ⟨σ₀, by simp [h0, hodd.1, hodd.2]⟩
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hsO hsmax
  obtain ⟨A₁, hA₁⟩ : ∃ A₁ : Finset (Fin n), A₁ = Finset.univ.filter
      (fun σ => u σ ≠ 0 ∧ lam s < lam σ) := ⟨_, rfl⟩
  have hmemA₁ : ∀ σ, σ ∈ A₁ ↔ u σ ≠ 0 ∧ lam s < lam σ := fun σ => by simp [hA₁]
  have hsA₁ : s ∉ A₁ := by rw [hmemA₁]; intro h; exact lt_irrefl _ h.2
  have heven : ∀ σ ∈ A₁, Even (lam σ) := by
    intro σ hσ
    rw [hmemA₁] at hσ
    rw [← Int.not_odd_iff_even]
    intro ho
    have := hsmax σ ⟨hσ.1, by omega, ho⟩
    omega
  have hsum_even : Even (∑ σ ∈ A₁, lam σ) :=
    Finset.sum_induction _ Even (fun _ _ => Even.add) ⟨0, by simp⟩ heven
  have hsum_nonneg : 0 ≤ ∑ σ ∈ A₁, lam σ :=
    Finset.sum_nonneg (fun σ hσ => by rw [hmemA₁] at hσ; omega)
  refine ⟨insert s A₁, ?_, ?_, ?_, ?_⟩
  · intro σ hσ
    rcases Finset.mem_insert.mp hσ with rfl | h
    · exact hsO.1
    · exact ((hmemA₁ σ).mp h).1
  · rw [Finset.sum_insert hsA₁]; omega
  · rw [Finset.sum_insert hsA₁]; exact hsO.2.2.add_even hsum_even
  · intro B hcard hB
    set A := insert s A₁ with hAdef
    have hBA : ∀ σ ∈ B \ A, lam σ ≤ lam s := by
      intro σ hσ
      rw [Finset.mem_sdiff] at hσ
      have h1 : σ ∉ A₁ := fun h => hσ.2 (Finset.mem_insert_of_mem h)
      rw [hmemA₁] at h1
      push_neg at h1
      exact h1 (hB σ hσ.1)
    have hAB : ∀ σ ∈ A \ B, lam s ≤ lam σ := by
      intro σ hσ
      rw [Finset.mem_sdiff] at hσ
      rcases Finset.mem_insert.mp hσ.1 with rfl | h
      · exact le_rfl
      · exact le_of_lt ((hmemA₁ σ).mp h).2
    have hc1 := Finset.card_sdiff_add_card_inter B A
    have hc2 := Finset.card_sdiff_add_card_inter A B
    rw [Finset.inter_comm] at hc2
    have hc : (B \ A).card = (A \ B).card := by omega
    have e1 := Finset.sum_le_card_nsmul (B \ A) lam (lam s) hBA
    have e2 := Finset.card_nsmul_le_sum (A \ B) lam (lam s) hAB
    have s1 := Finset.sum_inter_add_sum_sdiff B A lam
    have s2 := Finset.sum_inter_add_sum_sdiff A B lam
    rw [Finset.inter_comm] at s2
    rw [nsmul_eq_mul] at e1 e2
    rw [hc] at e1
    linarith

/-- **The local valuation argument of Lemma A.3** (arXiv 2612.08971, l.1850–1854), over any field
with a `ℤᵐ⁰`-valued valuation: if `M` is integral with integral inverse and some `u_σ₀` has negative
odd valuation, some coefficient of `∏_σ (1 + u_σ (M T)_σ)` has negative odd valuation. -/
theorem np2_core (u : Fin n → L) (M M' : Matrix (Fin n) (Fin n) L)
    (hM : ∀ i j, w (M i j) ≤ 1) (hM' : ∀ i j, w (M' i j) ≤ 1) (hMM : M * M' = 1)
    (σ₀ : Fin n) (h0 : u σ₀ ≠ 0)
    (hodd : 0 < WithZero.log (w (u σ₀)) ∧ Odd (WithZero.log (w (u σ₀)))) :
    ∃ β, (PT u M).coeff β ≠ 0 ∧ 0 < WithZero.log (w ((PT u M).coeff β)) ∧
      Odd (WithZero.log (w ((PT u M).coeff β))) := by
  classical
  obtain ⟨A, hA0, hApos, hAodd, hAmax⟩ := exists_A w u σ₀ h0 hodd
  obtain ⟨γ, hγ⟩ : ∃ γ, γ = w (∏ σ ∈ A, u σ) := ⟨_, rfl⟩
  have hγ0 : γ ≠ 0 := by
    rw [hγ]; exact (Valuation.ne_zero_iff w).mpr (Finset.prod_ne_zero_iff.mpr hA0)
  have hlogγ : WithZero.log γ = ∑ σ ∈ A, WithZero.log (w (u σ)) := by
    rw [hγ]; exact log_prod_val w u A hA0
  -- the `S`-coefficients of degree `#A`
  have hS : ∀ β : Fin n →₀ ℕ, β.degree = A.card → w ((PS u).coeff β) ≤ γ := by
    intro β hβ
    rw [coeff_PS]
    refine Valuation.map_sum_le _ (fun B _ => ?_)
    split_ifs with hB
    · have hcard : B.card = A.card := by rw [← ind_degree, hB, hβ]
      by_cases hz : ∀ σ ∈ B, u σ ≠ 0
      · have hne : w (∏ σ ∈ B, u σ) ≠ 0 :=
          (Valuation.ne_zero_iff w).mpr (Finset.prod_ne_zero_iff.mpr hz)
        rw [← WithZero.log_le_log hne hγ0, log_prod_val w u B hz, hlogγ]
        exact hAmax B hcard hz
      · push_neg at hz
        obtain ⟨σ, hσ, hσ0⟩ := hz
        rw [Finset.prod_eq_zero hσ hσ0, map_zero]; exact zero_le'
    · rw [map_zero]; exact zero_le'
  -- the `T`-coefficients of degree `#A`
  have hT : ∀ β : Fin n →₀ ℕ, β.degree = A.card → w ((PT u M).coeff β) ≤ γ := by
    rw [PT_eq]; exact coeff_bind_le w hM (PS u) A.card γ hγ0 hS
  have hex : ∃ β : Fin n →₀ ℕ, β.degree = A.card ∧ w ((PT u M).coeff β) = γ := by
    by_contra hcon
    push_neg at hcon
    have hlt : ∀ β : Fin n →₀ ℕ, β.degree = A.card → w ((PT u M).coeff β) < γ :=
      fun β hβ => lt_of_le_of_ne (hT β hβ) (hcon β hβ)
    have h1 := coeff_bind_lt w hM' (PT u M) A.card γ hlt (ind A) (ind_degree A)
    rw [PT_eq, bind_bind_inv M M' hMM, coeff_PS_ind, ← hγ] at h1
    exact lt_irrefl _ h1
  obtain ⟨β, _, hβ⟩ := hex
  refine ⟨β, ?_, ?_, ?_⟩
  · intro h; rw [h, map_zero] at hβ; exact hγ0 hβ.symm
  · rw [hβ, hlogγ]; exact hApos
  · rw [hβ, hlogγ]; exact hAodd

end Local

/-- **Gap: the unramified splitting of the norm polynomial** (arXiv 2612.08971, l.1840–1850).
For every number field `F` there are an integral basis `ω` (`a(Y) = ∑ ωⱼ Yⱼ`), integer polynomials
`G_i` (the `T`-coefficients of `G(Y, T) = N_{F/ℚ}(1 + a(Y) a(T)) ∈ ℤ[Y, T]`) and a finite set
`S_ram` of places (over the primes dividing `disc F`) such that every algebraic integer is `a(y)`
with `y ∈ ℤⁿ`, and at every `v ∉ S_ram` there are a field `L ⊇ F` (the normal closure, embedded by
`ι`), a valuation `w` of `L` restricting to `v` with ramification index one, and the matrix
`M = (σ(ωⱼ))_{σ,j}` of the embeddings, integral with integral inverse `M'` at `w`, with `M σ₀ = ι ∘ ω`
for the identity embedding `σ₀`, such that every non-zero coefficient of
`∏_σ (1 + u_σ ∑ⱼ σ(ωⱼ) Tⱼ)`, `u_σ = ∑ⱼ σ(ωⱼ) ι(yⱼ)` (that is, of `G(y, T)` in `L[T]`), is
`ι(G_i(y))` for some `i`. -/
def Gap_NormPolySplit : Prop :=
  ∀ (F : Type) [Field F] [NumberField F], ∃ (n : ℕ) (ω : Fin n → F) (m : ℕ)
    (G : Fin m → MvPolynomial (Fin n) ℤ) (Sram : Finset (HeightOneSpectrum (𝓞 F))),
    (∀ u : 𝓞 F, ∃ y : Fin n → ℤ, algebraMap (𝓞 F) F u = ∑ j, (y j : F) * ω j) ∧
    ∀ v ∉ Sram, ∃ (L : Type) (_ : Field L) (ι : F →+* L)
      (w : Valuation L (WithZero (Multiplicative ℤ))) (M M' : Matrix (Fin n) (Fin n) L)
      (σ₀ : Fin n),
      (∀ z : F, w (ι z) = v.valuation F z) ∧ (∀ i j, w (M i j) ≤ 1) ∧
      (∀ i j, w (M' i j) ≤ 1) ∧ M * M' = 1 ∧ (∀ j, M σ₀ j = ι (ω j)) ∧
      ∀ (y : Fin n → F) (β : Fin n →₀ ℕ),
        (PT (fun σ => ∑ j, M σ j * ι (y j)) M).coeff β ≠ 0 →
          ∃ i, (PT (fun σ => ∑ j, M σ j * ι (y j)) M).coeff β =
            ι (eval₂ (Int.castRingHom F) y (G i))

/-- **`R3B.Gap_NormPolyCore` from the unramified splitting.** -/
theorem gap_NormPolyCore_of_split (gS : Gap_NormPolySplit) : R3B.Gap_NormPolyCore := by
  intro F _ _
  obtain ⟨n, ω, m, G, Sram, hint, hloc⟩ := gS F
  refine ⟨n, ω, m, G, Sram, hint, fun y v hv hG hneg => ?_⟩
  obtain ⟨L, _, ι, w, M, M', σ₀, hcomp, hM, hM', hMM, hMσ, hcoef⟩ := hloc v hv
  obtain ⟨hlt, hodd⟩ := hneg
  have ha0 : (∑ j, y j * ω j) ≠ 0 := by
    intro h; rw [h] at hlt; simp [ord] at hlt
  have hu0 : (fun σ => ∑ j, M σ j * ι (y j)) σ₀ = ι (∑ j, y j * ω j) := by
    simp only [map_sum, map_mul]
    exact Finset.sum_congr rfl (fun j _ => by rw [hMσ, mul_comm])
  have hlog : WithZero.log (w ((fun σ => ∑ j, M σ j * ι (y j)) σ₀)) =
      - ord F v (∑ j, y j * ω j) := by
    rw [hu0, hcomp]; simp [ord]
  have hne : (fun σ => ∑ j, M σ j * ι (y j)) σ₀ ≠ 0 := by
    rw [hu0]; exact (map_ne_zero ι).mpr ha0
  obtain ⟨β, hβ0, hβpos, hβodd⟩ := np2_core w (fun σ => ∑ j, M σ j * ι (y j)) M M' hM hM' hMM
    σ₀ hne ⟨by rw [hlog]; omega, by rw [hlog]; exact hodd.neg⟩
  obtain ⟨i, hi⟩ := hcoef y β hβ0
  apply hG i
  rw [hi, hcomp] at hβpos hβodd
  refine ⟨?_, ?_⟩
  · unfold ord; omega
  · unfold ord; exact hβodd.neg

end R4B
end H10NumberFields

#print axioms H10NumberFields.R4B.np2_core
#print axioms H10NumberFields.R4B.gap_NormPolyCore_of_split
