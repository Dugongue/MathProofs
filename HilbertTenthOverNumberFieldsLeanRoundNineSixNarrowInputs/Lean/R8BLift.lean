import Mathproof.H10NumberFields.R8BRelSzem
import Mathproof.H10NumberFields.R7BThm211Main
import Mathproof.H10NumberFields.R8SBOKDilation
import Mathproof.Manin72Full.TotallyRealPositivity

/-!
# `R7B.Gap_KMM_RMST` discharged in its `𝓞_K`-dilation form

[KMMSY] = Kai–Mimura–Munemasa–Seki–Yoshino, arXiv 2012.15669v2.

The `ℤ`-dilation relative multidimensional Szemerédi theorem `R7B.Gap_KMM_RMST` ([KMMSY, Thm 5.4])
is replaced, by the finite-ring theorem
`R8B.relative_szemeredi_shape` (**proved**, `R8BRelSzem`), run on a finite ring
`R ≅ 𝓞_K / N 𝓞_K`. What remains of the [KMMSY] cluster is the pseudorandom majorant, restated
on that ring:

* `Gap_KMM_MajorantOK` — [KMMSY, §7.2–§7.4] (Thm 7.5, Lemma 7.9, Prop 7.10 and the bullets of the
  proof of Thm 7.11, p. 84) in the Green–Tao / Conlon–Fox–Zhao finite-ring formulation
  ([GT08, §9–§10], [CFZ14, §9]: the W-tricked majorant on a box of side `L` is placed in
  `𝓞_K / N` with `N > C L`, `N` coprime to any prescribed `Q`; the linear forms condition is the
  CFZ condition for the shape hypergraph with coefficients `s_j - s_i`, which are units mod `N`).
  `Gap_KMM_Sec7OK := Gap_KMM_GY → Gap_KMM_PrimeCount → Gap_KMM_MajorantOK` is its source form;
  the shape forms satisfy (6.3) (`R7B.Cond63`), so `R7B.Gap_KMM_GY` is the GY input unchanged.

Proved here (standard axioms):
* `gap_KMM_Thm28OK_of` : `Gap_KMM_MajorantOK → Gap_KMM_Thm28OK` ([KMMSY] §7.5 in the finite-ring
  form): relative Szemerédi on `R`, removal of `k = 0` by the smallness bound, lift of the
  constellation from `R` to `𝓞_K` through coordinates (box side `L`, `N > C L`, `C` from the
  multiplication table), and `W`-trick;
* `gap_KMM20_OKne_of` : Thm 2.11 (proved, `R7B.gap_KMM_Thm211_proved`) + `Gap_KMM_Thm28OK` ⇒
  constellations with a nonzero `𝓞_K`-dilation;
* `gap_KMM20_OK_of_ne` : sign fix — nonzero dilations ⇒ totally positive dilations
  (`R8SB.Gap_KMM20_OK`), via elements of every sign pattern (`Manin72Full.exists_sign_element`);
* `gap_KMM20_OK_of_majorant : Gap_KMM_MajorantOK → R8SB.Gap_KMM20_OK`.
-/

set_option autoImplicit false

noncomputable section

open NumberField Finset
open scoped BigOperators

namespace H10NumberFields
namespace R8B

/-! ## The inputs -/

/-- **The `W`-tricked pseudorandom majorant on `𝓞_K / N`** ([KMMSY] Setting 7.2, Def 7.3, Thm 7.5,
Lemma 7.9, Prop 7.10 and the proof of Thm 7.11, p. 84, in the finite-ring formulation of
[GT08, §9] / [CFZ14, §9]). For an NL-compatible fundamental domain `D`, a shape `s` (injective),
`δ > 0` and a constant `C`, there is `δ' > 0` such that for all `η, γ > 0` and `Q ≥ 1`, for `M`
large, every `A ⊆ P_K ∩ D ∩ O_K(β, M)` of relative size `≥ δ` yields `W ≥ 1`, `N` coprime to `Q`,
a box side `L` with `C L < N`, a finite ring `R` with a ring map `π : 𝓞_K → R` of kernel `N 𝓞_K`,
a weight `ν ≥ 0` on `R` satisfying the linear forms condition for the shape `π ∘ s` with error
`η`, and `B ⊆ O_K(β, L)` with `W B + b ⊆ A`, such that `f = ν · 1_{π(B)}` has mean `≥ δ'` and
`𝔼 f^{m+2} ≤ γ |R|` (smallness, [KMMSY] Thm 5.4(ii)). -/
def Gap_KMM_MajorantOK : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Set (𝓞 K)), R7B.IsUnitFundDomain K D →
    R7B.IsNLCompatible K D → ∀ (m : ℕ) (s : Fin (m + 2) → 𝓞 K), Function.Injective s →
    ∀ δ : ℝ, 0 < δ → ∀ C : ℕ, ∃ δ' : ℝ, 0 < δ' ∧ ∀ η : ℝ, 0 < η → ∀ γ : ℝ, 0 < γ →
    ∀ Q : ℕ, 0 < Q → ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
      ∀ A : Set (𝓞 K), A ⊆ R7B.primeSet K ∩ D ∩ R7B.boxSet K M →
        δ * ((R7B.primeSet K ∩ D ∩ R7B.boxSet K M).ncard : ℝ) ≤ (A.ncard : ℝ) →
        ∃ (W N L : ℕ) (b : 𝓞 K) (R : Type) (_ : CommRing R) (_ : Fintype R)
          (_ : DecidableEq R) (π : 𝓞 K →+* R) (ν : R → ℝ) (B : Finset (𝓞 K)),
          0 < W ∧ N.Coprime Q ∧ C * L < N ∧ (∀ x : 𝓞 K, π x = 0 ↔ (N : 𝓞 K) ∣ x) ∧
          (∀ x, 0 ≤ ν x) ∧ IsShapePseudorandom (fun j => π (s j)) ν η ∧
          B ⊆ R7B.boxFin K L ∧ (∀ x ∈ B, (W : 𝓞 K) * x + b ∈ A) ∧
          δ' ≤ 𝔼 x : R, (if x ∈ B.image π then ν x else 0) ∧
          𝔼 x : R, (if x ∈ B.image π then ν x ^ (m + 2) else 0) ≤ γ * Fintype.card R

/-- Source form of the majorant input ([KMMSY] §7.2–§7.4 from Thm 7.4 and Prop 7.8). -/
def Gap_KMM_Sec7OK : Prop := R7B.Gap_KMM_GY → R7B.Gap_KMM_PrimeCount → Gap_KMM_MajorantOK

/-- [KMMSY, Thm 2.8] with a nonzero `𝓞_K`-dilation. -/
def Gap_KMM_Thm28OK : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Set (𝓞 K)), R7B.IsUnitFundDomain K D →
    R7B.IsNLCompatible K D → ∀ δ : ℝ, 0 < δ → ∀ S : Finset (𝓞 K), ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
      ∀ A : Set (𝓞 K), A ⊆ R7B.primeSet K ∩ D ∩ R7B.boxSet K M →
        δ * ((R7B.primeSet K ∩ D ∩ R7B.boxSet K M).ncard : ℝ) ≤ (A.ncard : ℝ) →
        ∃ β k : 𝓞 K, k ≠ 0 ∧ ∀ x ∈ S, β + k * x ∈ A

/-- [KMMSY, Thm 1.4] with a nonzero `𝓞_K`-dilation. -/
def Gap_KMM20_OKne : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (P : Set (𝓞 K)), (∀ π ∈ P, Prime π) →
    R2D.PosRelUpperDensity K P → ∀ B : Finset (𝓞 K), ∃ β k : 𝓞 K, k ≠ 0 ∧ ∀ b ∈ B, β + k * b ∈ P

section Lemmas

variable (K : Type) [Field K] [NumberField K]

theorem coord_add (x y : 𝓞 K) (i) : R7B.coord K (x + y) i = R7B.coord K x i + R7B.coord K y i := by
  simp [R7B.coord]

theorem coord_sub (x y : 𝓞 K) (i) : R7B.coord K (x - y) i = R7B.coord K x i - R7B.coord K y i := by
  simp [R7B.coord]

theorem coord_natCast_mul (N : ℕ) (w : 𝓞 K) (i) :
    R7B.coord K ((N : 𝓞 K) * w) i = N * R7B.coord K w i := by
  have h : (N : 𝓞 K) * w = (N : ℤ) • w := by rw [zsmul_eq_mul, Int.cast_natCast]
  simp only [R7B.coord]
  rw [h, map_zsmul, Finsupp.smul_apply, smul_eq_mul]

theorem eq_zero_of_dvd_of_coord_lt {N : ℕ} {z : 𝓞 K} (h : (N : 𝓞 K) ∣ z)
    (hb : ∀ i, |R7B.coord K z i| < N) : z = 0 := by
  obtain ⟨w, rfl⟩ := h
  have hw : ∀ i, R7B.coord K w i = 0 := by
    intro i
    have h1 := hb i
    rw [coord_natCast_mul, abs_mul, Nat.abs_cast] at h1
    by_contra hc
    have h2 : (1 : ℤ) ≤ |R7B.coord K w i| := Int.one_le_abs hc
    nlinarith
  have hw0 : w = 0 := by
    apply (RingOfIntegers.basis K).repr.injective
    rw [map_zero]
    exact Finsupp.ext fun i => by rw [Finsupp.coe_zero, Pi.zero_apply]; exact hw i
  rw [hw0, mul_zero]

theorem coord_mul (x y : 𝓞 K) (l) : R7B.coord K (x * y) l =
    ∑ i, R7B.coord K x i * R7B.coord K (RingOfIntegers.basis K i * y) l := by
  have hx := (RingOfIntegers.basis K).sum_repr x
  conv_lhs => rw [← hx]
  simp only [R7B.coord, Finset.sum_mul, smul_mul_assoc, map_sum, map_zsmul,
    Finset.sum_apply', Finsupp.smul_apply, smul_eq_mul]

/-- A bound for the coordinates of multiplication by `y`. -/
def cmul (y : 𝓞 K) : ℤ := ∑ l, ∑ i, |R7B.coord K (RingOfIntegers.basis K i * y) l|

theorem cmul_nonneg (y : 𝓞 K) : 0 ≤ cmul K y :=
  sum_nonneg fun _ _ => sum_nonneg fun _ _ => abs_nonneg _

theorem abs_coord_mul_le (x y : 𝓞 K) {X : ℤ} (hX : 0 ≤ X) (hx : ∀ i, |R7B.coord K x i| ≤ X)
    (l) : |R7B.coord K (x * y) l| ≤ X * cmul K y := by
  rw [coord_mul]
  calc |∑ i, R7B.coord K x i * R7B.coord K (RingOfIntegers.basis K i * y) l|
      ≤ ∑ i, |R7B.coord K x i * R7B.coord K (RingOfIntegers.basis K i * y) l| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, X * |R7B.coord K (RingOfIntegers.basis K i * y) l| := by
        refine sum_le_sum fun i _ => ?_
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_right (hx i) (abs_nonneg _)
    _ = X * ∑ i, |R7B.coord K (RingOfIntegers.basis K i * y) l| := by rw [mul_sum]
    _ ≤ X * cmul K y := by
        refine mul_le_mul_of_nonneg_left ?_ hX
        exact single_le_sum (f := fun l => ∑ i, |R7B.coord K (RingOfIntegers.basis K i * y) l|)
          (fun _ _ => sum_nonneg fun _ _ => abs_nonneg _) (mem_univ l)

theorem abs_coord_le_of_mem_boxFin {L : ℕ} {x : 𝓞 K} (hx : x ∈ R7B.boxFin K L) (i) :
    |R7B.coord K x i| ≤ L := by
  classical
  obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hx
  rw [Fintype.mem_piFinset] at hv
  have : R7B.coord K ((RingOfIntegers.basis K).equivFun.symm v) i = v i := by
    show (RingOfIntegers.basis K).repr _ i = v i
    rw [← Module.Basis.equivFun_apply, LinearEquiv.apply_symm_apply]
  rw [this]
  exact abs_le.mpr (Finset.mem_Icc.mp (hv i))

/-- A finite set inside the values of an injective shape with `s 0 = 0`, `s 1 = 1`. -/
theorem exists_shape_enum (S : Finset (𝓞 K)) :
    ∃ (m : ℕ) (s : Fin (m + 2) → 𝓞 K), Function.Injective s ∧ s 0 = 0 ∧ s 1 = 1 ∧
      ∀ x ∈ S, ∃ j, s j = x := by
  classical
  set T := (S.erase 0).erase 1 with hT
  let e : Fin T.card ≃ T := T.equivFin.symm
  let t : Fin T.card → 𝓞 K := fun p => (e p : 𝓞 K)
  have ht0 : ∀ p, t p ≠ 0 := fun p => (Finset.mem_erase.mp (Finset.mem_erase.mp (e p).2).2).1
  have ht1 : ∀ p, t p ≠ 1 := fun p => (Finset.mem_erase.mp (e p).2).1
  have htinj : Function.Injective t := fun p q h => e.injective (Subtype.ext h)
  refine ⟨T.card, Fin.cons 0 (Fin.cons 1 t), ?_, by simp, by simp, ?_⟩
  · rw [Fin.cons_injective_iff]
    refine ⟨?_, ?_⟩
    · rintro ⟨j, hj⟩
      revert hj
      refine Fin.cases ?_ (fun p => ?_) j
      · simp
      · simpa using ht0 p
    · rw [Fin.cons_injective_iff]
      exact ⟨fun ⟨p, hp⟩ => ht1 p hp, htinj⟩
  · intro x hx
    by_cases h0 : x = 0
    · exact ⟨0, by simp [h0]⟩
    by_cases h1 : x = 1
    · exact ⟨1, by simp [h1]⟩
    have hxT : x ∈ T := Finset.mem_erase.mpr ⟨h1, Finset.mem_erase.mpr ⟨h0, hx⟩⟩
    refine ⟨(e.symm ⟨x, hxT⟩).succ.succ, ?_⟩
    simp [t]

/-- A unit modulo `N`: `x` is invertible in any ring `R` in which `N = 0`, if `N` is coprime to
the norm of `x`. -/
theorem isUnit_map_of_coprime {R : Type} [CommRing R] (π : 𝓞 K →+* R) {N : ℕ}
    (hN : π (N : 𝓞 K) = 0) {x : 𝓞 K} (hc : N.Coprime (Ideal.absNorm (Ideal.span {x}))) :
    IsUnit (π x) := by
  obtain ⟨y, hy⟩ : x ∣ ((Ideal.absNorm (Ideal.span {x}) : ℕ) : 𝓞 K) :=
    Ideal.mem_span_singleton.mp (Ideal.absNorm_mem _)
  obtain ⟨a, b, hab⟩ := Nat.isCoprime_iff_coprime.mpr hc
  have h2 := congrArg (fun z : ℤ => (z : 𝓞 K)) hab
  simp only [Int.cast_add, Int.cast_mul, Int.cast_natCast, Int.cast_one] at h2
  have h3 := congrArg π h2
  rw [map_add, map_mul, map_mul, hN, hy, map_mul, map_one] at h3
  exact IsUnit.of_mul_eq_one (π b * π y) (by linear_combination h3)

end Lemmas

/-! ## §7.5 in the finite-ring form -/

/-- **[KMMSY, Thm 2.8] with `𝓞_K`-dilations from the majorant on `𝓞_K / N`**, using the proved
relative multidimensional Szemerédi theorem `relative_szemeredi_shape`. -/
theorem gap_KMM_Thm28OK_of (gM : Gap_KMM_MajorantOK) : Gap_KMM_Thm28OK := by
  intro K _ _ D hD hNL δ hδ S
  classical
  obtain ⟨m, s, hinj, hs0, hs1, hS⟩ := exists_shape_enum K S
  set Cz : ℤ := 2 + 2 * ∑ j, cmul K (s j) with hCz
  have hCz0 : 0 ≤ Cz := by
    have := sum_nonneg fun j (_ : j ∈ (univ : Finset (Fin (m + 2)))) => cmul_nonneg K (s j)
    linarith
  set C : ℕ := Cz.toNat with hC
  have hCC : (C : ℤ) = Cz := Int.toNat_of_nonneg hCz0
  set Q : ℕ := ∏ i, ∏ j, (if i = j then 1 else Ideal.absNorm (Ideal.span {s i - s j})) with hQ
  have hQ0 : 0 < Q := by
    refine prod_pos fun i _ => prod_pos fun j _ => ?_
    split_ifs with hij
    · exact one_pos
    · refine Nat.pos_of_ne_zero ?_
      rw [Ne, Ideal.absNorm_eq_zero_iff, Ideal.span_singleton_eq_bot, sub_eq_zero]
      exact fun h => hij (hinj h)
  obtain ⟨δ', hδ', hM⟩ := gM K D hD hNL m s hinj δ hδ C
  obtain ⟨c, hc, η, hη, hRS⟩ := relative_szemeredi_shape.{0} m hδ'
  obtain ⟨M₀, hM₀⟩ := hM η hη (c / 2) (by positivity) Q hQ0
  refine ⟨M₀, fun M hM A hA hdens => ?_⟩
  obtain ⟨W, N, L, b, R, _, _, _, π, ν, B, hW, hNQ, hCL, hker, hν0, hνps, hB, hBA, hden,
    hsmall⟩ := hM₀ M hM A hA hdens
  set s' : Fin (m + 2) → R := fun j => π (s j) with hs'
  have hπN : π (N : 𝓞 K) = 0 := (hker _).mpr dvd_rfl
  have hunits : ∀ i j, i ≠ j → IsUnit (s' i - s' j) := by
    intro i j hij
    have h1 : (if i = j then 1 else Ideal.absNorm (Ideal.span {s i - s j})) ∣
        ∏ j', (if i = j' then 1 else Ideal.absNorm (Ideal.span {s i - s j'})) :=
      dvd_prod_of_mem _ (mem_univ j)
    have h2 : (∏ j', (if i = j' then 1 else Ideal.absNorm (Ideal.span {s i - s j'}))) ∣ Q :=
      dvd_prod_of_mem (fun i => ∏ j', (if i = j' then 1 else
        Ideal.absNorm (Ideal.span {s i - s j'}))) (mem_univ i)
    rw [if_neg hij] at h1
    have := isUnit_map_of_coprime K π hπN (Nat.Coprime.coprime_dvd_right (h1.trans h2) hNQ)
    simpa [hs', map_sub] using this
  set f : R → ℝ := fun x => if x ∈ B.image π then ν x else 0 with hfdef
  have hf : ∀ x, 0 ≤ f x ∧ f x ≤ ν x := by
    intro x
    simp only [hfdef]
    split_ifs
    · exact ⟨hν0 x, le_rfl⟩
    · exact ⟨le_rfl, hν0 x⟩
  have hcount := hRS s' hunits ν f hνps hf hden
  have hR0 : (0 : ℝ) < Fintype.card R := by exact_mod_cast Fintype.card_pos
  -- a constellation with `k ≠ 0` in `π(B)`
  have hex : ∃ a k : R, k ≠ 0 ∧ ∀ j, s' j * k - a ∈ B.image π := by
    by_contra hno
    push Not at hno
    have hF0 : ∀ a k : R, k ≠ 0 → ∏ j : Fin (m + 2), f (s' j * k - a) = 0 := by
      intro a k hk
      obtain ⟨j, hj⟩ := hno a k hk
      exact prod_eq_zero (mem_univ j) (by simp only [hfdef]; rw [if_neg hj])
    have hinner : ∀ a : R, 𝔼 k : R, ∏ j : Fin (m + 2), f (s' j * k - a) =
        f (-a) ^ (m + 2) / Fintype.card R := by
      intro a
      rw [Finset.expect_eq_sum_div_card, Finset.sum_eq_single (0 : R)
        (fun k _ hk => hF0 a k hk) (by simp), card_univ]
      simp [prod_const]
    have hpow : ∀ x : R, f x ^ (m + 2) = if x ∈ B.image π then ν x ^ (m + 2) else 0 := by
      intro x
      simp only [hfdef]
      split_ifs <;> simp
    have htot : (𝔼 a : R, 𝔼 k : R, ∏ j : Fin (m + 2), f (s' j * k - a)) ≤ c / 2 := by
      rw [Finset.expect_congr rfl fun a _ => hinner a, ← Finset.expect_div]
      have hneg : (𝔼 a : R, f (-a) ^ (m + 2)) = 𝔼 x : R, f x ^ (m + 2) :=
        Fintype.expect_equiv (Equiv.neg R) _ _ fun _ => rfl
      rw [hneg, Finset.expect_congr rfl fun x _ => hpow x, div_le_iff₀ hR0]
      exact hsmall
    linarith
  obtain ⟨a, k, hk, hjB⟩ := hex
  choose bj hbjB hbj using fun j => Finset.mem_image.mp (hjB j)
  have hs'0 : s' 0 = 0 := by simp [hs', hs0]
  have hs'1 : s' 1 = 1 := by simp [hs', hs1]
  set kt : 𝓞 K := bj 1 - bj 0 with hkt
  have hπkt : π kt = k := by
    rw [hkt, map_sub, hbj, hbj, hs'0, hs'1]; ring
  have hkt0 : kt ≠ 0 := fun h => hk (by rw [← hπkt, h, map_zero])
  -- coordinate bounds
  have hbox : ∀ j l, |R7B.coord K (bj j) l| ≤ L := fun j l =>
    abs_coord_le_of_mem_boxFin K (hB (hbjB j)) l
  have hktbox : ∀ l, |R7B.coord K kt l| ≤ 2 * L := by
    intro l
    rw [hkt, coord_sub]
    have h1 := hbox 1 l
    have h0 := hbox 0 l
    rw [abs_le] at h1 h0 ⊢
    constructor <;> linarith
  have hlift : ∀ j, bj j = bj 0 + kt * s j := by
    intro j
    have hz : π (bj 0 + kt * s j - bj j) = 0 := by
      rw [map_sub, map_add, map_mul, hπkt, hbj, hbj, hs'0]
      show 0 * k - a + k * s' j - (s' j * k - a) = 0
      ring
    have hdvd := (hker _).mp hz
    have hcoord : ∀ l, |R7B.coord K (bj 0 + kt * s j - bj j) l| < N := by
      intro l
      rw [coord_sub, coord_add]
      have h0 := hbox 0 l
      have hj := hbox j l
      have hm := abs_coord_mul_le K kt (s j) (by positivity) hktbox l
      have hsj : cmul K (s j) ≤ ∑ j', cmul K (s j') :=
        single_le_sum (f := fun j' => cmul K (s j')) (fun j' _ => cmul_nonneg K (s j'))
          (mem_univ j)
      have hL0 : (0 : ℤ) ≤ L := by positivity
      have hCLz : (C : ℤ) * L < N := by exact_mod_cast hCL
      rw [hCC] at hCLz
      have htri : |R7B.coord K (bj 0) l + R7B.coord K (kt * s j) l - R7B.coord K (bj j) l| ≤
          |R7B.coord K (bj 0) l| + |R7B.coord K (kt * s j) l| + |R7B.coord K (bj j) l| := by
        have := abs_sub (R7B.coord K (bj 0) l + R7B.coord K (kt * s j) l) (R7B.coord K (bj j) l)
        have := abs_add_le (R7B.coord K (bj 0) l) (R7B.coord K (kt * s j) l)
        linarith
      have hprod : 2 * (L : ℤ) * cmul K (s j) ≤ 2 * L * ∑ j', cmul K (s j') :=
        mul_le_mul_of_nonneg_left hsj (by positivity)
      have : (2 * L : ℤ) * ∑ j', cmul K (s j') + 2 * L = L * Cz := by rw [hCz]; ring
      linarith
    have h0 := eq_zero_of_dvd_of_coord_lt K hdvd hcoord
    linear_combination -h0
  have hW0 : (W : 𝓞 K) ≠ 0 := Nat.cast_ne_zero.mpr hW.ne'
  refine ⟨(W : 𝓞 K) * bj 0 + b, (W : 𝓞 K) * kt, mul_ne_zero hW0 hkt0, fun x hx => ?_⟩
  obtain ⟨j, rfl⟩ := hS x hx
  have hmem := hBA (bj j) (hbjB j)
  rw [hlift j] at hmem
  convert hmem using 1
  ring

/-- **Thm 1.4 with nonzero `𝓞_K`-dilations** from Thm 2.11 (proved) and `Gap_KMM_Thm28OK` (the
proof of Cor 2.10, p. 85, as in `R7B.gap_KMM20_of`). -/
theorem gap_KMM20_OKne_of (g28 : Gap_KMM_Thm28OK) : Gap_KMM20_OKne := by
  intro K _ _ P hP hdens B
  obtain ⟨D, hD, hNL, c, hc, hfreq⟩ := R7B.gap_KMM_Thm211_proved K P (fun x hx => hP x hx) hdens
  obtain ⟨M₀, hM₀⟩ := g28 K D hD hNL c hc B
  obtain ⟨M, hM, hineq⟩ := hfreq M₀
  have hA : P ∩ D ∩ R7B.boxSet K M ⊆ R7B.primeSet K ∩ D ∩ R7B.boxSet K M := by
    rintro x ⟨⟨hxP, hxD⟩, hxB⟩
    exact ⟨⟨hP x hxP, hxD⟩, hxB⟩
  obtain ⟨β, k, hk, hcon⟩ := hM₀ M hM (P ∩ D ∩ R7B.boxSet K M) hA hineq
  exact ⟨β, k, hk, fun b hb => (hcon b hb).1.1⟩

/-! ## Sign fix: totally positive dilations -/

section Signs

variable {K : Type} [Field K] [NumberField K]

/-- For a real embedding `τ`, an integer negative at `τ` and positive at every other real
embedding. -/
theorem exists_neg_at (τ : K →+* ℝ) :
    ∃ h : 𝓞 K, τ (algebraMap (𝓞 K) K h) < 0 ∧
      ∀ τ' : K →+* ℝ, τ' ≠ τ → 0 < τ' (algebraMap (𝓞 K) K h) := by
  let ψ : K →+* ℂ := Complex.ofRealHom.comp τ
  have hψ : ComplexEmbedding.IsReal ψ := by
    rw [ComplexEmbedding.isReal_iff]; ext x; simp [ψ]
  have hw : (InfinitePlace.mk ψ).IsReal := ⟨ψ, hψ, rfl⟩
  obtain ⟨h, hpos, hneg⟩ := Manin72Full.exists_sign_element (InfinitePlace.mk ψ)
  -- `embedding_of_isReal` at the place of a real embedding is that embedding
  have hemb : ∀ (σ : K →+* ℝ) (hσ : (InfinitePlace.mk (Complex.ofRealHom.comp σ)).IsReal)
      (x : K), InfinitePlace.embedding_of_isReal hσ x = σ x := by
    intro σ hσ x
    have hψσ : ComplexEmbedding.IsReal (Complex.ofRealHom.comp σ) := by
      rw [ComplexEmbedding.isReal_iff]; ext y; simp
    apply Complex.ofReal_injective
    rw [InfinitePlace.embedding_of_isReal_apply, InfinitePlace.embedding_mk_eq_of_isReal hψσ]
    rfl
  refine ⟨h, ?_, fun τ' hτ' => ?_⟩
  · have := hneg hw
    rw [hemb τ hw] at this
    linarith
  · let ψ' : K →+* ℂ := Complex.ofRealHom.comp τ'
    have hψ' : ComplexEmbedding.IsReal ψ' := by
      rw [ComplexEmbedding.isReal_iff]; ext x; simp [ψ']
    have hw' : (InfinitePlace.mk ψ').IsReal := ⟨ψ', hψ', rfl⟩
    have hne : InfinitePlace.mk ψ' ≠ InfinitePlace.mk ψ := by
      intro heq
      rcases InfinitePlace.mk_eq_iff.mp heq with h1 | h1
      · apply hτ'
        ext x
        exact Complex.ofReal_injective (congrArg (fun φ : K →+* ℂ => φ x) h1)
      · apply hτ'
        rw [ComplexEmbedding.isReal_iff.mp hψ'] at h1
        ext x
        exact Complex.ofReal_injective (congrArg (fun φ : K →+* ℂ => φ x) h1)
    have := hpos _ hne hw'
    rwa [hemb τ' hw'] at this

instance finite_realEmbeddings : Finite (K →+* ℝ) :=
  Finite.of_injective (fun τ : K →+* ℝ => Complex.ofRealHom.comp τ) fun τ τ' h => by
    ext x; exact Complex.ofReal_injective (congrArg (fun φ : K →+* ℂ => φ x) h)

/-- A finite set of nonzero integers containing, for every nonzero `k`, an element `c` with
`k c` totally positive. -/
theorem exists_sign_set :
    ∃ Cs : Finset (𝓞 K), (∀ c ∈ Cs, c ≠ 0) ∧ ∀ k : 𝓞 K, k ≠ 0 →
      ∃ c ∈ Cs, R2D.IsTotPos K (k * c) := by
  classical
  haveI : Fintype (K →+* ℝ) := Fintype.ofFinite _
  choose h hneg hpos using fun τ : K →+* ℝ => exists_neg_at τ
  have hh0 : ∀ τ, h τ ≠ 0 := by
    intro τ h0
    have := hneg τ
    rw [h0, map_zero, map_zero] at this
    exact lt_irrefl _ this
  refine ⟨(univ : Finset (Finset (K →+* ℝ))).image fun T => ∏ τ ∈ T, h τ, ?_, ?_⟩
  · intro c hc
    obtain ⟨T, -, rfl⟩ := mem_image.mp hc
    exact prod_ne_zero_iff.mpr fun τ _ => hh0 τ
  · intro k hk
    set T : Finset (K →+* ℝ) := univ.filter fun τ => τ (algebraMap (𝓞 K) K k) < 0 with hT
    refine ⟨∏ τ ∈ T, h τ, mem_image_of_mem _ (mem_univ T), fun σ => ?_⟩
    have hkK : algebraMap (𝓞 K) K k ≠ 0 := by
      rw [Ne, map_eq_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)]; exact hk
    have hσk : σ (algebraMap (𝓞 K) K k) ≠ 0 := by
      rw [Ne, map_eq_zero_iff _ σ.injective]; exact hkK
    rw [map_mul, map_mul, map_prod, map_prod]
    by_cases hσ : σ ∈ T
    · have hlt : σ (algebraMap (𝓞 K) K k) < 0 := (mem_filter.mp hσ).2
      rw [← mul_prod_erase T _ hσ]
      have hrest : 0 < ∏ τ ∈ T.erase σ, σ (algebraMap (𝓞 K) K (h τ)) :=
        prod_pos fun τ hτ => hpos τ σ (ne_of_mem_erase hτ).symm
      have := hneg σ
      have : 0 < σ (algebraMap (𝓞 K) K k) * σ (algebraMap (𝓞 K) K (h σ)) :=
        mul_pos_of_neg_of_neg hlt this
      calc (0 : ℝ) < σ (algebraMap (𝓞 K) K k) * σ (algebraMap (𝓞 K) K (h σ)) *
            ∏ τ ∈ T.erase σ, σ (algebraMap (𝓞 K) K (h τ)) := mul_pos this hrest
        _ = _ := by ring
    · have hgt : 0 < σ (algebraMap (𝓞 K) K k) := by
        rcases lt_or_gt_of_ne hσk with hlt | hgt
        · exact absurd (mem_filter.mpr ⟨mem_univ σ, hlt⟩) hσ
        · exact hgt
      refine mul_pos hgt (prod_pos fun τ hτ => hpos τ σ ?_)
      rintro rfl
      exact hσ hτ

end Signs

/-- **Sign fix**: nonzero `𝓞_K`-dilations give totally positive ones (enlarge the shape by a
finite set of elements of every sign pattern). -/
theorem gap_KMM20_OK_of_ne (g : Gap_KMM20_OKne) : R8SB.Gap_KMM20_OK := by
  intro K _ _ P hP hd B
  classical
  obtain ⟨Cs, hCs0, hCs⟩ := exists_sign_set (K := K)
  obtain ⟨β, k, hk, hB⟩ := g K P hP hd (Cs.biUnion fun c => B.image (c * ·))
  obtain ⟨c, hc, hpos⟩ := hCs k hk
  refine ⟨β, k * c, mul_ne_zero hk (hCs0 c hc), hpos, fun b hb => ?_⟩
  have := hB (c * b) (mem_biUnion.mpr ⟨c, hc, mem_image_of_mem _ hb⟩)
  rwa [mul_assoc]

/-- **`R8SB.Gap_KMM20_OK` from the majorant input alone** (Thm 2.11, Prop 8.17 and the relative
multidimensional Szemerédi theorem proved). -/
theorem gap_KMM20_OK_of_majorant (gM : Gap_KMM_MajorantOK) : R8SB.Gap_KMM20_OK :=
  gap_KMM20_OK_of_ne (gap_KMM20_OKne_of (gap_KMM_Thm28OK_of gM))

/-- Source form: from Thm 7.4 (GY) and the §7.2–7.4 glue (Prop 7.8 is proved). -/
theorem gap_KMM20_OK_of_sources (gGY : R7B.Gap_KMM_GY) (g7 : Gap_KMM_Sec7OK) :
    R8SB.Gap_KMM20_OK :=
  gap_KMM20_OK_of_majorant (g7 gGY R7B.gap_KMM_PrimeCount_proved)

end R8B
end H10NumberFields

#print axioms H10NumberFields.R8B.gap_KMM_Thm28OK_of
#print axioms H10NumberFields.R8B.gap_KMM20_OKne_of
#print axioms H10NumberFields.R8B.gap_KMM20_OK_of_ne
#print axioms H10NumberFields.R8B.gap_KMM20_OK_of_majorant
#print axioms H10NumberFields.R8B.gap_KMM20_OK_of_sources
