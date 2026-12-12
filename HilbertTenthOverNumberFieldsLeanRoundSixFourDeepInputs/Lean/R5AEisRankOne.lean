import Mathproof.H10NumberFields.R4CLemma33

/-!
# `R4C.Gap_EisRankOne` (arXiv 2612.08971, l.1823–1827)

`gap_EisRankOne_proved : R4C.Gap_EisRankOne`.

Proof (pure algebra over the Eisenstein integers `O = 𝓞 ℚ(ζ₃)`, a PID by Mathlib's
`IsCyclotomicExtension.Rat.three_pid`):
1. `ρ` with `1 + ρ + ρ² = 0` makes `A` an `O`-module (`PowerBasis.lift` of the integral power
   basis `{1, η}`, `minpoly ℤ η = Φ₃`).
2. `T` = `O`-torsion = `ℤ`-torsion (norm trick `(a + bη)((a−b) − bη) = a² − ab + b²`), finite.
3. Index count, `π = 1 − η`, `S = πA`, `U = S ⊔ T`: `[A : S] = [T : T ∩ S]·[A : U]`,
   `[T : πT] = #T[π] = #A[π] = 3`, so `[A : U] = 3`.
4. `F = A/T` is free over `O` (`Module.free_of_finite_type_torsion_free'`). Rank `0` gives
   `[A : U] = 1`; rank `≥ 2` gives four classes `εᵢPᵢ + εⱼPⱼ` distinct mod `U` (since `π` is not a
   unit), so `[A : U] ≥ 4`. Hence rank one, and a lift `P` of the basis vector works.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5A

open NumberField Polynomial R4C

noncomputable section

/-- `ℚ(ζ₃)`. -/
abbrev KE : Type := CyclotomicField 3 ℚ

/-- The Eisenstein integers `𝓞 ℚ(ζ₃)`. -/
abbrev OE : Type := 𝓞 KE

instance : NeZero ((3 : ℕ) : ℚ) := ⟨by norm_num⟩

instance instCycKE : IsCyclotomicExtension {3} ℚ KE := CyclotomicField.isCyclotomicExtension 3 ℚ

theorem hζ : IsPrimitiveRoot (IsCyclotomicExtension.zeta 3 ℚ KE) 3 :=
  IsCyclotomicExtension.zeta_spec 3 ℚ KE

/-- `η = ζ₃ ∈ 𝓞 ℚ(ζ₃)`. -/
def η : OE := hζ.toInteger

theorem eta_rel : η ^ 2 + η + 1 = 0 := by
  have h := hζ.toInteger_isPrimitiveRoot.geom_sum_eq_zero (by norm_num : 1 < 3)
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one] at h
  unfold η
  linear_combination h

instance : IsPrincipalIdealRing OE := IsCyclotomicExtension.Rat.three_pid KE

/-- The integral power basis `{1, η}`. -/
def pbE : PowerBasis ℤ OE := hζ.integralPowerBasis

theorem pbE_gen : pbE.gen = η := hζ.integralPowerBasis_gen

theorem minpoly_eta : minpoly ℤ pbE.gen = cyclotomic 3 ℤ := by
  have h1 : ((η : OE) : KE) = IsCyclotomicExtension.zeta 3 ℚ KE := hζ.coe_toInteger
  rw [pbE_gen, ← RingOfIntegers.minpoly_coe, h1]
  exact (cyclotomic_eq_minpoly hζ (by norm_num)).symm

/-! ## Elementary facts about `ℤ[η]` -/

/-- Every element is `a + bη`. -/
theorem span_eta (c : OE) : ∃ a b : ℤ, c = (a : OE) + (b : OE) * η := by
  have hpow : ∀ i : ℕ, ∃ a b : ℤ, η ^ i = (a : OE) + (b : OE) * η := by
    intro i
    induction i with
    | zero => exact ⟨1, 0, by simp⟩
    | succ i ih =>
      obtain ⟨a, b, h⟩ := ih
      refine ⟨-b, a - b, ?_⟩
      rw [pow_succ, h]
      push_cast
      linear_combination (b : OE) * eta_rel
  have hc := pbE.basis.sum_repr c
  rw [← hc]
  refine Finset.sum_induction _ (fun z => ∃ a b : ℤ, z = (a : OE) + (b : OE) * η) ?_ ?_ ?_
  · rintro x y ⟨a, b, rfl⟩ ⟨a', b', rfl⟩
    exact ⟨a + a', b + b', by push_cast; ring⟩
  · exact ⟨0, 0, by simp⟩
  · intro i _
    rw [pbE.basis_eq_pow, pbE_gen]
    obtain ⟨a, b, h⟩ := hpow i
    refine ⟨pbE.basis.repr c i * a, pbE.basis.repr c i * b, ?_⟩
    rw [h, zsmul_eq_mul]
    push_cast; ring

theorem norm_identity (a b : ℤ) :
    ((a : OE) + (b : OE) * η) * (((a - b : ℤ) : OE) - (b : OE) * η) =
      ((a ^ 2 - a * b + b ^ 2 : ℤ) : OE) := by
  push_cast
  linear_combination (-(b : OE) ^ 2) * eta_rel

/-- `1, η` are `ℤ`-independent. -/
theorem indep_eta {a b : ℤ} (h : (a : OE) + (b : OE) * η = 0) : a = 0 ∧ b = 0 := by
  have h1 := norm_identity a b
  rw [h, zero_mul] at h1
  have h2 : a ^ 2 - a * b + b ^ 2 = 0 := by exact_mod_cast h1.symm
  constructor <;> nlinarith [sq_nonneg (2 * a - b), sq_nonneg b, sq_nonneg a, sq_nonneg (a - 2 * b)]

/-- `π = 1 − η` is not a unit. -/
theorem pi_not_unit : ¬ IsUnit (1 - η) := by
  rintro ⟨u, hu⟩
  have hu' : (1 - η) * ((u⁻¹ : OEˣ) : OE) = 1 := by rw [← hu]; exact u.mul_inv
  obtain ⟨a, b, hab⟩ := span_eta ((u⁻¹ : OEˣ) : OE)
  rw [hab] at hu'
  have h0 : ((a + b - 1 : ℤ) : OE) + ((2 * b - a : ℤ) : OE) * η = 0 := by
    push_cast
    linear_combination hu' + (b : OE) * eta_rel
  obtain ⟨h1, h2⟩ := indep_eta h0
  omega

theorem pi_ne_zero : (1 - η : OE) ≠ 0 := by
  intro h
  have h0 : ((1 : ℤ) : OE) + ((-1 : ℤ) : OE) * η = 0 := by
    push_cast; linear_combination h
  have := (indep_eta h0).1
  omega

/-! ## The ring map `O → End A` -/

section Lift

variable {A : Type} [AddCommGroup A]

theorem aeval_cyc (ρ : A →+ A) (hρ : ∀ x, x + ρ x + ρ (ρ x) = 0) :
    aeval ρ.toIntLinearMap (cyclotomic 3 ℤ) = 0 := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  rw [cyclotomic_prime]
  simp only [map_sum, aeval_X_pow, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  refine LinearMap.ext fun x => ?_
  simpa [sq] using hρ x

/-- The `O`-action on `A` through `η ↦ ρ`. -/
def phi (ρ : A →+ A) (hρ : ∀ x, x + ρ x + ρ (ρ x) = 0) : OE →ₐ[ℤ] Module.End ℤ A :=
  pbE.lift ρ.toIntLinearMap (by rw [minpoly_eta]; exact aeval_cyc ρ hρ)

theorem phi_eta (ρ : A →+ A) (hρ : ∀ x, x + ρ x + ρ (ρ x) = 0) :
    phi ρ hρ η = ρ.toIntLinearMap := by
  rw [← pbE_gen]; exact pbE.lift_gen _ _

end Lift

/-! ## The module-theoretic core -/

section Core

variable {A : Type} [AddCommGroup A] [Module OE A]

theorem isTor_iff_mem (x : A) : IsTor x ↔ x ∈ Submodule.torsion OE A := by
  rw [Submodule.mem_torsion_iff]
  constructor
  · rintro ⟨k, hk, hkx⟩
    refine ⟨⟨(k : OE), mem_nonZeroDivisors_of_ne_zero (Nat.cast_ne_zero.2 hk.ne')⟩, ?_⟩
    show (k : OE) • x = 0
    rw [Nat.cast_smul_eq_nsmul]; exact hkx
  · rintro ⟨⟨c, hc⟩, hcx⟩
    have hc0 : c ≠ 0 := nonZeroDivisors.coe_ne_zero ⟨c, hc⟩
    change c • x = 0 at hcx
    obtain ⟨a, b, rfl⟩ := span_eta c
    have hN : a ^ 2 - a * b + b ^ 2 ≠ 0 := by
      intro hN
      apply hc0
      have : a = 0 ∧ b = 0 := by
        constructor <;> nlinarith [sq_nonneg (2 * a - b), sq_nonneg b, sq_nonneg (a - 2 * b)]
      rw [this.1, this.2]; simp
    have hz : (a ^ 2 - a * b + b ^ 2) • x = 0 := by
      rw [← Int.cast_smul_eq_zsmul OE, ← norm_identity, mul_comm, mul_smul, hcx, smul_zero]
    exact ⟨(a ^ 2 - a * b + b ^ 2).natAbs, Int.natAbs_pos.2 hN, natAbs_nsmul_eq_zero.2 hz⟩

theorem finite_torsion [AddGroup.FG A] : Finite (Submodule.torsion OE A) := by
  haveI : Module.Finite ℤ A := Module.Finite.iff_addGroup_fg.mpr inferInstance
  haveI : Finite (Submodule.torsion ℤ A) :=
    Module.finite_of_fg_torsion _ (Submodule.torsion_isTorsion)
  refine Finite.of_injective (fun t : Submodule.torsion OE A =>
    (⟨t.1, ?_⟩ : Submodule.torsion ℤ A)) ?_
  · obtain ⟨k, hk, hkt⟩ := (isTor_iff_mem t.1).2 t.2
    rw [Submodule.mem_torsion_iff]
    refine ⟨⟨(k : ℤ), mem_nonZeroDivisors_of_ne_zero (by exact_mod_cast hk.ne')⟩, ?_⟩
    show ((k : ℤ) • t.1) = 0
    rw [natCast_zsmul]; exact hkt
  · intro s t h
    simp only [Subtype.mk.injEq] at h
    exact Subtype.ext h

variable (ρ : A →+ A) (hρ : ∀ x, ρ x = η • x)
include hρ

theorem piHom_eq (x : A) : piHom ρ x = (1 - η) • x := by
  simp [piHom, hρ, sub_smul]

theorem mem_torsion_of_pi (y : A) (h : piHom ρ y ∈ Submodule.torsion OE A) :
    y ∈ Submodule.torsion OE A := by
  rw [piHom_eq ρ hρ, Submodule.mem_torsion_iff] at h
  obtain ⟨⟨c, hc⟩, hcy⟩ := h
  rw [Submodule.mem_torsion_iff]
  have hc0 : c ≠ 0 := nonZeroDivisors.coe_ne_zero ⟨c, hc⟩
  refine ⟨⟨c * (1 - η), mem_nonZeroDivisors_of_ne_zero (mul_ne_zero hc0 pi_ne_zero)⟩, ?_⟩
  change (c * (1 - η)) • y = 0
  rw [mul_smul]; exact hcy

theorem ker_le_torsion (x : A) (h : piHom ρ x = 0) : x ∈ Submodule.torsion OE A :=
  mem_torsion_of_pi ρ hρ x (by rw [h]; exact Submodule.zero_mem _)

/-- `[T : T ∩ πA] = #A[π]`. -/
theorem relIndex_pi [AddGroup.FG A] :
    (piHom ρ).range.relIndex (Submodule.torsion OE A).toAddSubgroup =
      Nat.card (piHom ρ).ker := by
  set T := (Submodule.torsion OE A).toAddSubgroup with hT
  haveI : Finite T := finite_torsion
  have hmem : ∀ t : T, piHom ρ t.1 ∈ T := fun t => by
    rw [piHom_eq ρ hρ]; exact (Submodule.torsion OE A).smul_mem _ t.2
  let g : T →+ T := ((piHom ρ).comp T.subtype).codRestrict T hmem
  have hg : ∀ t : T, (g t : A) = piHom ρ t.1 := fun t => rfl
  have hrange : (piHom ρ).range.addSubgroupOf T = g.range := by
    ext t
    rw [AddSubgroup.mem_addSubgroupOf, AddMonoidHom.mem_range, AddMonoidHom.mem_range]
    constructor
    · rintro ⟨y, hy⟩
      have hyT : y ∈ T := mem_torsion_of_pi ρ hρ y (by rw [hy]; exact t.2)
      exact ⟨⟨y, hyT⟩, Subtype.ext (by rw [hg]; exact hy)⟩
    · rintro ⟨s, hs⟩
      exact ⟨s.1, by rw [← hg, hs]⟩
  have hker : Nat.card g.ker = Nat.card (piHom ρ).ker := by
    refine Nat.card_congr
      { toFun := fun s => ⟨s.1.1, ?_⟩
        invFun := fun x => ⟨⟨x.1, ker_le_torsion ρ hρ x.1 x.2⟩, ?_⟩
        left_inv := fun s => rfl
        right_inv := fun x => rfl }
    · have := s.2
      rw [AddMonoidHom.mem_ker] at this ⊢
      have h2 := congrArg Subtype.val this
      rw [hg] at h2; exact h2
    · rw [AddMonoidHom.mem_ker]
      apply Subtype.ext
      rw [hg]; exact x.2
  rw [AddSubgroup.relIndex, hrange, AddSubgroup.index_range, hker]

omit hρ in
theorem mem_sup_iff_quot (x : A) (hx : x ∈ (piHom ρ).range ⊔ (Submodule.torsion OE A).toAddSubgroup)
    (hρ : ∀ x, ρ x = η • x) :
    ∃ y : A, Submodule.Quotient.mk (p := Submodule.torsion OE A) x =
      (1 - η) • Submodule.Quotient.mk (p := Submodule.torsion OE A) y := by
  obtain ⟨s, ⟨y, rfl⟩, t, ht, hst⟩ := AddSubgroup.mem_sup.1 hx
  refine ⟨y, ?_⟩
  rw [← hst, Submodule.Quotient.mk_add, (Submodule.Quotient.mk_eq_zero _).2 ht, add_zero,
    piHom_eq ρ hρ, Submodule.Quotient.mk_smul]

/-- The core: rank one. -/
theorem core [AddGroup.FG A] (h9 : Nat.card (A ⧸ (piHom ρ).range) = 9)
    (h3 : Nat.card (piHom ρ).ker = 3) : ∃ P : A, FreeRankOneModTors ρ P := by
  set T := Submodule.torsion OE A with hTdef
  set S := (piHom ρ).range
  set U := S ⊔ T.toAddSubgroup with hU
  haveI : Module.Finite ℤ A := Module.Finite.iff_addGroup_fg.mpr inferInstance
  haveI : Module.Finite OE A := Module.Finite.of_restrictScalars_finite ℤ OE A
  -- the index count
  have hS : S.index = 9 := by rw [AddSubgroup.index_eq_card]; exact h9
  have hrel : S.relIndex U = 3 := by
    rw [hU, AddSubgroup.relIndex_sup_left, relIndex_pi ρ hρ, h3]
  have hUidx : U.index = 3 := by
    have := AddSubgroup.relIndex_mul_index (H := S) (K := U) le_sup_left
    rw [hrel, hS] at this
    omega
  -- the free quotient
  let F := A ⧸ T
  let b := Module.Free.chooseBasis OE F
  let ι := Module.Free.ChooseBasisIndex OE F
  have hmk0 : ∀ x : A, Submodule.Quotient.mk (p := T) x = 0 → x ∈ T := fun x hx =>
    (Submodule.Quotient.mk_eq_zero _).1 hx
  by_cases hemp : IsEmpty ι
  · -- rank zero: `U = ⊤`
    exfalso
    have htop : U = ⊤ := by
      rw [eq_top_iff]
      intro x _
      apply AddSubgroup.mem_sup_right
      show x ∈ T
      apply hmk0
      exact b.ext_elem (fun i => (hemp.false i).elim)
    rw [htop, AddSubgroup.index_top] at hUidx
    omega
  rw [not_isEmpty_iff] at hemp
  obtain ⟨i₀⟩ := hemp
  by_cases htwo : ∃ i j : ι, i ≠ j
  · -- rank `≥ 2`: four distinct classes mod `U`
    exfalso
    obtain ⟨i, j, hij⟩ := htwo
    obtain ⟨Pi, hPi⟩ := Submodule.Quotient.mk_surjective T (b i)
    obtain ⟨Pj, hPj⟩ := Submodule.Quotient.mk_surjective T (b j)
    -- coordinates of `n • b i + m • b j`
    have hcoord : ∀ n m : ℤ, b.repr (n • b i + m • b j) i = (n : OE) := by
      intro n m
      rw [map_add, map_zsmul, map_zsmul, Finsupp.add_apply, Finsupp.smul_apply,
        Finsupp.smul_apply, b.repr_self, b.repr_self, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne hij, smul_zero, add_zero, zsmul_eq_mul, mul_one]
    have hcoord' : ∀ n m : ℤ, b.repr (n • b i + m • b j) j = (m : OE) := by
      intro n m
      rw [map_add, map_zsmul, map_zsmul, Finsupp.add_apply, Finsupp.smul_apply,
        Finsupp.smul_apply, b.repr_self, b.repr_self, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne hij.symm, smul_zero, zero_add, zsmul_eq_mul, mul_one]
    -- membership in `U` forces both coefficients to vanish
    have hU0 : ∀ n m : ℤ, n • Pi + m • Pj ∈ U → (n = 1 ∨ n = -1 ∨ n = 0) →
        (m = 1 ∨ m = -1 ∨ m = 0) → n = 0 ∧ m = 0 := by
      intro n m hmem hn hm
      obtain ⟨y, hy⟩ := mem_sup_iff_quot ρ _ hmem hρ
      have hy' : n • b i + m • b j = (1 - η) • Submodule.Quotient.mk (p := T) y := by
        rw [← hy, Submodule.Quotient.mk_add, Submodule.Quotient.mk_smul,
          Submodule.Quotient.mk_smul, hPi, hPj]
      have hdvd : ∀ k : ℤ, (k = 1 ∨ k = -1 ∨ k = 0) → (1 - η) ∣ (k : OE) → k = 0 := by
        intro k hk hdk
        rcases hk with hk | hk | hk
        · exfalso; apply pi_not_unit
          rw [hk, Int.cast_one] at hdk; exact isUnit_of_dvd_one hdk
        · exfalso; apply pi_not_unit
          rw [hk, Int.cast_neg, Int.cast_one] at hdk
          exact isUnit_of_dvd_one ((dvd_neg).1 hdk)
        · exact hk
      refine ⟨hdvd n hn ⟨b.repr (Submodule.Quotient.mk (p := T) y) i, ?_⟩,
        hdvd m hm ⟨b.repr (Submodule.Quotient.mk (p := T) y) j, ?_⟩⟩
      · rw [← hcoord n m, hy', map_smul, Finsupp.smul_apply, smul_eq_mul]
      · rw [← hcoord' n m, hy', map_smul, Finsupp.smul_apply, smul_eq_mul]
    haveI : Finite (A ⧸ U) := Nat.finite_of_card_ne_zero (by
      rw [← AddSubgroup.index_eq_card, hUidx]; norm_num)
    let f : Fin 2 × Fin 2 → A ⧸ U := fun p =>
      QuotientAddGroup.mk (((p.1 : ℕ) : ℤ) • Pi + ((p.2 : ℕ) : ℤ) • Pj)
    have hf : Function.Injective f := by
      intro p q hpq
      rw [QuotientAddGroup.eq] at hpq
      have hre : -(((p.1 : ℕ) : ℤ) • Pi + ((p.2 : ℕ) : ℤ) • Pj) +
          (((q.1 : ℕ) : ℤ) • Pi + ((q.2 : ℕ) : ℤ) • Pj) =
          (((q.1 : ℕ) : ℤ) - ((p.1 : ℕ) : ℤ)) • Pi + (((q.2 : ℕ) : ℤ) - ((p.2 : ℕ) : ℤ)) • Pj := by
        rw [sub_smul, sub_smul]; abel
      rw [hre] at hpq
      have hp1 := p.1.isLt; have hp2 := p.2.isLt; have hq1 := q.1.isLt; have hq2 := q.2.isLt
      obtain ⟨h1, h2⟩ := hU0 _ _ hpq (by omega) (by omega)
      exact Prod.ext (Fin.ext (by omega)) (Fin.ext (by omega))
    have hle := Nat.card_le_card_of_injective f hf
    rw [← AddSubgroup.index_eq_card, hUidx] at hle
    simp at hle
  -- rank one
  push_neg at htwo
  haveI : Subsingleton ι := ⟨fun i j => htwo i j⟩
  have hspan : ∀ z : F, z = b.repr z i₀ • b i₀ := by
    intro z
    conv_lhs => rw [← b.sum_repr z]
    exact Fintype.sum_subsingleton _ i₀
  obtain ⟨P, hP⟩ := Submodule.Quotient.mk_surjective T (b i₀)
  have heis : ∀ n : ℤ × ℤ, eisComb ρ P n = ((n.1 : OE) + (n.2 : OE) * η) • P := by
    intro n
    rw [eisComb, hρ, add_smul, mul_smul, Int.cast_smul_eq_zsmul, Int.cast_smul_eq_zsmul]
  refine ⟨P, fun n hn htor => ?_, fun R => ?_⟩
  · rw [heis, isTor_iff_mem] at htor
    have h0 : ((n.1 : OE) + (n.2 : OE) * η) • b i₀ = 0 := by
      rw [← hP, ← Submodule.Quotient.mk_smul]
      exact (Submodule.Quotient.mk_eq_zero _).2 htor
    have h1 : (n.1 : OE) + (n.2 : OE) * η = 0 := by
      have := congrArg (fun z => b.repr z i₀) h0
      simpa [Finsupp.single_eq_same] using this
    obtain ⟨ha, hb⟩ := indep_eta h1
    exact hn (Prod.ext ha hb)
  · obtain ⟨a, c, hac⟩ := span_eta (b.repr (Submodule.Quotient.mk (p := T) R) i₀)
    refine ⟨(a, c), ?_⟩
    rw [heis, isTor_iff_mem]
    apply hmk0
    rw [Submodule.Quotient.mk_sub, Submodule.Quotient.mk_smul, hP]
    rw [sub_eq_zero]
    conv_lhs => rw [hspan (Submodule.Quotient.mk (p := T) R)]
    rw [hac]

end Core

/-- **`R4C.Gap_EisRankOne` is proved.** -/
theorem gap_EisRankOne_proved : Gap_EisRankOne := by
  intro A _ ρ hfg hρ h9 h3
  letI : Module OE A := Module.compHom A (phi ρ hρ).toRingHom
  have hρη : ∀ x, ρ x = η • x := by
    intro x
    show ρ x = (phi ρ hρ η) x
    rw [phi_eta]; rfl
  haveI := hfg
  exact core ρ hρη h9 h3

end

end R5A
end H10NumberFields

#print axioms H10NumberFields.R5A.gap_EisRankOne_proved
