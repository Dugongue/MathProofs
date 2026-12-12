import Mathproof.H10NumberFields.R4BNormPoly

/-!
# `R4B.Gap_NormPolySplit` (arXiv 2612.08971, l.1840–1850)

`gap_NormPolySplit_proved : R4B.Gap_NormPolySplit`.

Choices:
* `ω` = Mathlib's integral basis of `𝓞 F`, reindexed by `Fin n`;
* `G` = the `T`-coefficients of the universal integer polynomial
  `D(Y, T) = det (1 + ∑_{j,k} Y_j T_k C_{jk})`, where `C_{jk}` is the integer matrix of
  multiplication by `ω_j ω_k` in the basis `ω` (the structure constants). This is
  `N_{F/ℚ}(1 + a(Y) a(T))`, but only the matrix identity below is needed;
* `L` = splitting field over `F` of the minimal polynomial of a primitive element of `F/ℚ`
  (it contains `n` distinct `ℚ`-embeddings of `F`);
* `S_ram` = places `v` of `F` with `disc F · disc L ∈ v`;
* `w` = a prime of `𝓞 L` over `v`, unramified over `ℤ` (since `p ∤ disc L`), hence with
  `e(w | v) = 1` (tower), so `w ∘ ι = v` (`valuation_liesOver`);
* `M = (σ(ωⱼ))`, `M' = M⁻¹`: `M` is integral, `(det M)² = disc F` is a `w`-unit.

The coefficient identity is the matrix identity `M · N = diag(1 + u_σ S_σ) · M` for
`N = 1 + ∑ ι(y_j) T_k C_{jk}` (`PT_eq_det`), from `σ(ω_j)σ(ω_k)σ(ω_i) = ∑_l C_{jk}(l,i) σ(ω_l)`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5A

open NumberField IsDedekindDomain MvPolynomial R4B

noncomputable section

section MatrixPart

variable {F : Type} [Field F] [NumberField F] {n : ℕ} (bZ : Module.Basis (Fin n) ℤ (𝓞 F))

/-- Structure constants: `ω_j ω_k ω_i = ∑_l sc j k l i · ω_l`. -/
def sc (j k l i : Fin n) : ℤ := bZ.repr (bZ j * bZ k * bZ i) l

/-- The matrix `1 + ∑_{j,k} Y_j T_k C_{jk}` over a commutative ring. -/
def Nmat {R : Type*} [CommRing R] (Y T : Fin n → R) : Matrix (Fin n) (Fin n) R :=
  Matrix.of fun l i => (if l = i then 1 else 0) + ∑ j, ∑ k, Y j * T k * (sc bZ j k l i : R)

theorem map_Nmat {R R' : Type*} [CommRing R] [CommRing R'] (f : R →+* R') (Y T : Fin n → R) :
    f.mapMatrix (Nmat bZ Y T) = Nmat bZ (fun j => f (Y j)) (fun k => f (T k)) := by
  ext l i
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Nmat, Matrix.of_apply, map_add, map_sum,
    map_mul, map_intCast]
  split_ifs <;> simp

theorem sc_emb {L : Type*} [Field L] [CharZero L] (σ : F →ₐ[ℚ] L) (j k i : Fin n) :
    σ (algebraMap (𝓞 F) F (bZ j)) * σ (algebraMap (𝓞 F) F (bZ k)) *
        σ (algebraMap (𝓞 F) F (bZ i)) =
      ∑ l, (sc bZ j k l i : L) * σ (algebraMap (𝓞 F) F (bZ l)) := by
  have h := bZ.sum_repr (bZ j * bZ k * bZ i)
  have h2 := congrArg (fun z => σ (algebraMap (𝓞 F) F z)) h
  simp only [map_sum, map_zsmul, map_mul] at h2
  rw [← h2]
  refine Finset.sum_congr rfl (fun l _ => ?_)
  rw [zsmul_eq_mul]; rfl

/-- The matrix identity: `∏_σ (1 + u_σ S_σ) = det N`. -/
theorem PT_eq_det {L : Type} [Field L] (M : Matrix (Fin n) (Fin n) L)
    (hM : ∀ σ j k i, M σ j * M σ k * M σ i = ∑ l, (sc bZ j k l i : L) * M σ l)
    (hdet : M.det ≠ 0) (v : Fin n → L) :
    PT (fun σ => ∑ j, M σ j * v j) M = (Nmat bZ (fun j => C (v j)) X).det := by
  set Mr : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) L) := (C : L →+* _).mapMatrix M
  have key : Mr * Nmat bZ (fun j => C (v j)) X =
      Matrix.diagonal (fun σ => 1 + C (∑ j, M σ j * v j) * linForm M σ) * Mr := by
    refine Matrix.ext fun σ i => ?_
    rw [Matrix.mul_apply, Matrix.diagonal_mul]
    simp only [Mr, RingHom.mapMatrix_apply, Matrix.map_apply, Nmat, Matrix.of_apply]
    have e1 : ∀ l, C (M σ l) * ((if l = i then (1 : MvPolynomial (Fin n) L) else 0) +
        ∑ j, ∑ k, C (v j) * X k * ((sc bZ j k l i : ℤ) : MvPolynomial (Fin n) L)) =
        (if l = i then C (M σ l) else 0) +
          ∑ j, ∑ k, C (v j) * X k * C ((sc bZ j k l i : L) * M σ l) := by
      intro l
      rw [mul_add, Finset.mul_sum]
      congr 1
      · split_ifs <;> simp
      · refine Finset.sum_congr rfl (fun j _ => ?_)
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl (fun k _ => ?_)
        rw [map_mul, map_intCast]; ring
    rw [Finset.sum_congr rfl (fun l _ => e1 l), Finset.sum_add_distrib,
      Finset.sum_ite_eq' Finset.univ i, if_pos (Finset.mem_univ _), Finset.sum_comm]
    have e2 : ∀ j, ∑ l, ∑ k, C (v j) * X k * C ((sc bZ j k l i : L) * M σ l) =
        ∑ k, C (v j) * X k * C (M σ j * M σ k * M σ i) := by
      intro j
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl (fun k _ => ?_)
      rw [hM, map_sum, Finset.mul_sum]
    rw [Finset.sum_congr rfl (fun j _ => e2 j), add_mul, one_mul, linForm, map_sum,
      Finset.sum_mul_sum, Finset.sum_mul]
    refine congrArg (fun z : MvPolynomial (Fin n) L => C (M σ i) + z)
      (Finset.sum_congr rfl (fun j _ => ?_))
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    simp only [map_mul]; ring
  have h := congrArg Matrix.det key
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_diagonal, ← RingHom.map_det] at h
  have hC : (C M.det : MvPolynomial (Fin n) L) ≠ 0 := by
    rw [Ne, C_eq_zero]; exact hdet
  rw [mul_comm _ (C M.det)] at h
  exact (mul_left_cancel₀ hC h).symm

end MatrixPart

/-- **`R4B.Gap_NormPolySplit` is proved.** -/
theorem gap_NormPolySplit_proved : Gap_NormPolySplit := by
  intro F _ _
  classical
  -- the integral basis, indexed by `Fin n`
  set ι0 := Module.Free.ChooseBasisIndex ℤ (𝓞 F)
  set n := Fintype.card ι0 with hn_def
  let eb : ι0 ≃ Fin n := Fintype.equivFin ι0
  let bZ : Module.Basis (Fin n) ℤ (𝓞 F) := (RingOfIntegers.basis F).reindex eb
  let ω : Fin n → F := fun j => algebraMap (𝓞 F) F (bZ j)
  have hn : Module.finrank ℚ F = n := by
    rw [← RingOfIntegers.rank, Module.finrank_eq_card_chooseBasisIndex]
  -- the universal polynomial `D(Y, T)` and its `T`-coefficients
  let Dz : MvPolynomial (Fin n) (MvPolynomial (Fin n) ℤ) := (Nmat bZ (fun j => C (X j : MvPolynomial (Fin n) ℤ)) X).det
  let m := Dz.support.card
  let G : Fin m → MvPolynomial (Fin n) ℤ := fun i => Dz.coeff (Dz.support.equivFin.symm i)
  -- the field `L`
  let pb := Field.powerBasisOfFiniteOfSeparable ℚ F
  let f : Polynomial F := (minpoly ℚ pb.gen).map (algebraMap ℚ F)
  let L := f.SplittingField
  haveI : NumberField L := NumberField.of_module_finite F L
  have hsplit : ((minpoly ℚ pb.gen).map (algebraMap ℚ L)).Splits := by
    have h1 := Polynomial.SplittingField.splits f
    have hcomp : (algebraMap F L).comp (algebraMap ℚ F) = algebraMap ℚ L := RingHom.ext_rat _ _
    rw [Polynomial.map_map, hcomp] at h1
    exact h1
  have hcard : Nat.card (F →ₐ[ℚ] L) = n := by
    rw [AlgHom.natCard_of_powerBasis pb (Algebra.IsSeparable.isSeparable ℚ pb.gen) hsplit,
      ← pb.finrank, hn]
  have hnpos : 0 < n := by rw [← hn]; exact Module.finrank_pos
  haveI : Finite (F →ₐ[ℚ] L) := Nat.finite_of_card_ne_zero (by rw [hcard]; exact hnpos.ne')
  let e : Fin n ≃ (F →ₐ[ℚ] L) := ((Finite.equivFin _).trans (finCongr hcard)).symm
  let ι : F →+* L := algebraMap F L
  let M : Matrix (Fin n) (Fin n) L := Matrix.of fun σ j => e σ (ω j)
  let σ₀ : Fin n := e.symm (algebraMap F L).toRatAlgHom
  -- the discriminant
  set dF : ℤ := discr F
  have hdF : dF ≠ 0 := discr_ne_zero F
  have hdet2 : M.det ^ 2 = (dF : L) := by
    -- pass to an algebraic closure `E` of `L`, where Mathlib's discriminant formula applies
    let E := AlgebraicClosure L
    let jE : L →ₐ[ℚ] E := (algebraMap L E).toRatAlgHom
    let c : (F →ₐ[ℚ] L) → (F →ₐ[ℚ] E) := fun σ => jE.comp σ
    have hc : Function.Injective c := by
      intro a b hab
      ext x
      have := congrArg (fun τ : F →ₐ[ℚ] E => τ x) hab
      exact (algebraMap L E).injective this
    have hcardE : Nat.card (F →ₐ[ℚ] E) = Nat.card (F →ₐ[ℚ] L) := by
      rw [hcard, Nat.card_eq_fintype_card, AlgHom.card, hn]
    let e' : Fin n ≃ (F →ₐ[ℚ] E) :=
      e.trans (Equiv.ofBijective c ((Nat.bijective_iff_injective_and_card c).2 ⟨hc, hcardE.symm⟩))
    have h := Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two ℚ E (integralBasis F)
      (eb.trans e')
    rw [← coe_discr, map_intCast] at h
    have hM : jE.toRingHom.mapMatrix M =
        ((Algebra.embeddingsMatrixReindex ℚ E (integralBasis F) (eb.trans e')).reindex
        eb eb).transpose := by
      ext σ j
      simp [M, ω, bZ, e', c, Algebra.embeddingsMatrixReindex, Algebra.embeddingsMatrix,
        integralBasis_apply, Matrix.reindex_apply]
    have h2 : jE (M.det ^ 2) = jE (dF : L) := by
      rw [map_pow, map_intCast, h]
      show (jE.toRingHom M.det) ^ 2 = _
      rw [RingHom.map_det, hM, Matrix.det_transpose, Matrix.det_reindex_self]
    exact (algebraMap L E).injective h2
  have hdet0 : M.det ≠ 0 := by
    intro h0
    rw [h0, zero_pow two_ne_zero] at hdet2
    exact hdF (by exact_mod_cast hdet2.symm)
  -- integrality of `M`
  have hint : ∀ σ j, IsIntegral ℤ (M σ j) := fun σ j =>
    (RingOfIntegers.isIntegral_coe (bZ j)).map ((e σ : F →+* L).toIntAlgHom)
  let Mo : Matrix (Fin n) (Fin n) (𝓞 L) := Matrix.of fun σ j => ⟨M σ j, hint σ j⟩
  have hMo : M = (algebraMap (𝓞 L) L).mapMatrix Mo := by ext σ j; rfl
  -- the ramification set
  set D : ℤ := dF * discr L
  have hD : D ≠ 0 := mul_ne_zero hdF (discr_ne_zero L)
  have hDne : Ideal.span {(D : 𝓞 F)} ≠ 0 := by
    rw [Ne, Ideal.zero_eq_bot, Ideal.span_singleton_eq_bot]
    exact_mod_cast hD
  let Sram : Finset (HeightOneSpectrum (𝓞 F)) := (Ideal.finite_factors hDne).toFinset
  refine ⟨n, ω, m, G, Sram, fun u => ⟨fun j => bZ.repr u j, ?_⟩, fun v hv => ?_⟩
  · conv_lhs => rw [← bZ.sum_repr u]
    simp only [map_sum, map_zsmul, zsmul_eq_mul, ω]
    rfl
  -- the place `v`
  have hDv : (D : 𝓞 F) ∉ v.asIdeal := by
    intro h
    apply hv
    rw [Set.Finite.mem_toFinset, Set.mem_setOf_eq, Ideal.dvd_span_singleton]
    exact h
  haveI : NeZero v.asIdeal := ⟨v.ne_bot⟩
  haveI : v.asIdeal.IsMaximal := v.isMaximal
  set p := Ideal.absNorm (Ideal.under ℤ v.asIdeal) with hp_def
  have hp : p.Prime := Nat.absNorm_under_prime v.asIdeal
  have hpv : ((p : ℤ) : 𝓞 F) ∈ v.asIdeal := by
    have := Int.absNorm_under_mem (I := v.asIdeal)
    exact_mod_cast this
  obtain ⟨P, hPmax, hPlies⟩ :=
    Ideal.exists_maximal_ideal_liesOver_of_isIntegral (S := 𝓞 L) v.asIdeal
  have hpP : ((p : ℤ) : 𝓞 L) ∈ P := by
    have := (Ideal.mem_of_liesOver P v.asIdeal ((p : ℤ) : 𝓞 F)).1 hpv
    rwa [map_intCast] at this
  have hPbot : P ≠ ⊥ := by
    intro h
    rw [h, Ideal.mem_bot] at hpP
    have : ((p : ℤ) : 𝓞 L) ≠ 0 := by exact_mod_cast hp.ne_zero
    exact this hpP
  let wv : HeightOneSpectrum (𝓞 L) := ⟨P, hPmax.isPrime, hPbot⟩
  -- `p ∤ disc L`, so `P` is unramified over `ℤ`
  have hpL : ¬ (p : ℤ) ∣ discr L := by
    rintro ⟨c, hc⟩
    apply hDv
    have : (D : 𝓞 F) = ((p : ℤ) : 𝓞 F) * ((dF * c : ℤ) : 𝓞 F) := by
      rw [← Int.cast_mul]; congr 1; rw [show D = dF * discr L from rfl, hc]; ring
    rw [this]
    exact v.asIdeal.mul_mem_right _ hpv
  have hunr : Algebra.IsUnramifiedAt ℤ P :=
    (NumberField.not_dvd_discr_iff_forall_mem L (𝓞 L) (Nat.prime_iff_prime_int.mp hp)).1 hpL P
      hPmax.isPrime hpP
  have he1 : P.ramificationIdx ℤ = 1 := Ideal.ramificationIdx_eq_one P ℤ
  have htower := Ideal.ramificationIdx_tower (R := ℤ) (q := v.asIdeal) (r := P)
  have heP : P.ramificationIdx (𝓞 F) = 1 := by
    rw [he1] at htower
    exact Nat.dvd_one.1 ⟨v.asIdeal.ramificationIdx ℤ, by rw [htower, mul_comm]⟩
  have hval : ∀ z : F, wv.valuation L (ι z) = v.valuation F z := by
    intro z
    have := HeightOneSpectrum.valuation_liesOver L v wv z
    rw [← this]
    show _ ^ P.ramificationIdx (𝓞 F) = _
    rw [heP, pow_one]
  -- `w(det M) = 1`
  have hwdet_le : wv.valuation L M.det ≤ 1 := by
    rw [hMo, ← RingHom.map_det]
    exact wv.valuation_le_one _
  have hwdet : wv.valuation L M.det = 1 := by
    have h2 : wv.valuation L M.det * wv.valuation L M.det = 1 := by
      rw [← map_mul, ← sq, hdet2]
      have : ((dF : ℤ) : L) = ι ((dF : ℤ) : F) := (map_intCast ι dF).symm
      rw [this, hval, ← map_intCast (algebraMap (𝓞 F) F), HeightOneSpectrum.valuation_of_algebraMap,
        HeightOneSpectrum.intValuation_eq_one_iff]
      intro hmem
      apply hDv
      have : (D : 𝓞 F) = (dF : 𝓞 F) * ((discr L : ℤ) : 𝓞 F) := by push_cast [D]; ring
      rw [this]
      exact v.asIdeal.mul_mem_right _ hmem
    refine le_antisymm hwdet_le ?_
    calc (1 : WithZero (Multiplicative ℤ)) = wv.valuation L M.det * wv.valuation L M.det := h2.symm
      _ ≤ wv.valuation L M.det * 1 := mul_le_mul' le_rfl hwdet_le
      _ = wv.valuation L M.det := mul_one _
  refine ⟨L, inferInstance, ι, wv.valuation L, M, M⁻¹, σ₀, hval, ?_, ?_, ?_, ?_, ?_⟩
  · intro i j
    rw [hMo]
    exact wv.valuation_le_one _
  · intro i j
    rw [Matrix.inv_def, Matrix.smul_apply, smul_eq_mul, map_mul, Ring.inverse_eq_inv',
      map_inv₀, hwdet, inv_one, one_mul, hMo, ← RingHom.map_adjugate]
    exact wv.valuation_le_one _
  · exact Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hdet0)
  · intro j
    show e (e.symm (algebraMap F L).toRatAlgHom) (ω j) = ι (ω j)
    rw [Equiv.apply_symm_apply]
    rfl
  · intro y β hβ
    have hM3 : ∀ σ j k i, M σ j * M σ k * M σ i = ∑ l, (sc bZ j k l i : L) * M σ l :=
      fun σ j k i => sc_emb bZ (e σ) j k i
    let φ : MvPolynomial (Fin n) ℤ →+* L := eval₂Hom (Int.castRingHom L) (fun j => ι (y j))
    have hφ : ∀ g : MvPolynomial (Fin n) ℤ, φ g = ι (eval₂ (Int.castRingHom F) y g) := by
      intro g
      induction g using MvPolynomial.induction_on with
      | C a =>
        show eval₂ (Int.castRingHom L) (fun j => ι (y j)) (C a) =
          ι (eval₂ (Int.castRingHom F) y (C a))
        rw [eval₂_C, eval₂_C]; simp
      | add p q hp hq => rw [map_add, hp, hq, eval₂_add, map_add]
      | mul_X p i hp => rw [map_mul, hp, eval₂_mul, eval₂_X, map_mul]; simp [φ]
    have hPT : PT (fun σ => ∑ j, M σ j * ι (y j)) M = MvPolynomial.map φ Dz := by
      rw [PT_eq_det bZ M hM3 hdet0, RingHom.map_det, map_Nmat]
      congr 2
      · funext j; simp [φ]
      · funext k; simp
    rw [hPT, MvPolynomial.coeff_map] at hβ ⊢
    have hβD : β ∈ Dz.support := by
      rw [MvPolynomial.mem_support_iff]
      intro h0; rw [h0, map_zero] at hβ; exact hβ rfl
    refine ⟨Dz.support.equivFin ⟨β, hβD⟩, ?_⟩
    simp only [G, Equiv.symm_apply_apply]
    exact hφ _

end

end R5A
end H10NumberFields

#print axioms H10NumberFields.R5A.gap_NormPolySplit_proved
