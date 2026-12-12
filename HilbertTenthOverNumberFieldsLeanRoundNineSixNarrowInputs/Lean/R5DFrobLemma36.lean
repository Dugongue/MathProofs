import Mathproof.H10NumberFields.R4DLemma36

/-!
# `R4D.Gap_Lemma36_two_Frob` reduced to reduction + finite-field CM

`R4D.Gap_Lemma36_two_Frob` (arXiv 2612.08971, proof of Lemma 3.6(2), formula (3.4)) asks, at a
good place `w` of `M` with `λ = σ(a)/a` a non-cube at `w`, for `c, d ∈ ℤ[ω] \ {0}` with
`c + d = 3` such that `[c]Λ` reduces to the identity of `E_a` mod `w` and `[d]Λ^σ` reduces to the
identity of `E_{σ(a)}` mod `w`.

This file proves it (`gap_lemma36_two_frob_of`) from two strictly smaller statements:

* `Gap_PointReduction` (Silverman AEC VII.2.1): for a valued field `(M, v)` and a curve
  `y² = x³ + a²` with `v(a) = v(6) = 1`, reduction of points to `Ẽ(k)` (any field `k` receiving
  the valuation ring with kernel the maximal ideal) is a group homomorphism commuting with `[ω]`
  whose kernel consists of points with `v(1/x) < 1` (or the origin). Only `⇒` is asked
  (the junk value `xiF (0, ±a) = 0` makes `⇐` false, see `xiF_junk`).
* `Gap_CMFrobFinite` (Silverman AEC II.10 / Ireland–Rosen 18.3 and the paper's (3.4)): over a
  finite field `k ∋ ω`, for `E: y² = x³ + a²` and its cubic twist `E': y² = x³ + a'²` with `a'/a`
  a non-cube, there are `c, d ∈ ℤ[ω]` with `c + d = 3`, `[c] E(k) = 0`, `[d] E'(k) = 0`.
  This is the CM content: `c = (1 − ζ)(1 − π)`, `d = (1 − ζ⁻¹)(1 − ζπ)` with `π ∈ ℤ[ω]` the
  `q`-Frobenius.

Everything else is proved here: the residue field of `w` is finite (`residueField_finite`),
the non-cube transfers to the residue field, the twist side is the reduction of `E_a` at the
valuation `v ∘ σ` with residue map `ρ ∘ σ`, and `c, d` are made nonzero by adding a multiple of
`#E(k)·#E'(k)` (`perturb_nonzero`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5D

open WeierstrassCurve WeierstrassCurve.Affine NumberField IsDedekindDomain ManinKP.Approx R3A R2A
open scoped WithZero

/-! ## `[ω]` on `E_a` over any field where `E_a` is elliptic -/

section OmegaGeneral

variable {F : Type} [Field F] [DecidableEq F]

/-- `[ω] : (x, y) ↦ (ωx, y)` on `E_a`, over any field in which `E_a` is elliptic (`R2A.sigma`
needs characteristic zero only to produce the ellipticity instance). -/
noncomputable def sigmaG {ω : F} (hω : ω ^ 2 + ω + 1 = 0) {a : F} (hE : (Wa a).IsElliptic) :
    (curveE a).Point →+ (curveE a).Point :=
  haveI := hE
  (Point.mapVariableChange (Wa a) (omegaChange hω)).comp
    (Point.equivOfEq (omegaChange_smul hω a).symm).toAddMonoidHom

theorem nonsingular_omegaG {ω : F} (hω : ω ^ 2 + ω + 1 = 0) {a : F} (hE : (Wa a).IsElliptic)
    {x y : F} (h : (curveE a).Nonsingular x y) : (curveE a).Nonsingular (ω * x) y := by
  haveI := hE
  rw [curveE_eq, ← equation_iff_nonsingular, equation_iff] at h ⊢
  have h3 := omega_cube hω
  simp only [Wa] at h ⊢
  linear_combination h - x ^ 3 * h3

theorem sigmaG_some {ω : F} (hω : ω ^ 2 + ω + 1 = 0) {a : F} (hE : (Wa a).IsElliptic) {x y : F}
    (h : (curveE a).Nonsingular x y) :
    sigmaG hω hE (.some x y h) = .some (ω * x) y (nonsingular_omegaG hω hE h) := by
  have h3 := omega_cube hω
  have h6 := omega_six hω
  haveI := hE
  show Point.mapVariableChangeFun (Wa a) (omegaChange hω)
    (Point.equivOfEq (omegaChange_smul hω a).symm (.some x y h)) = _
  have e := Point.equivOfEq_some (omegaChange_smul hω a).symm (x := x) (y := y) h
  rw [e]
  erw [Point.mapVariableChangeFun_some]
  apply Point.some_eq_some
  · simp only [omegaChange, omegaUnit, add_zero]
    linear_combination (ω * x) * h3
  · simp only [omegaChange, omegaUnit, mul_zero, zero_mul, add_zero]
    linear_combination y * h6

/-- `E_a` is elliptic as soon as `6 ≠ 0` and `a ≠ 0`. -/
theorem isElliptic_Wa' {a : F} (h6 : (6 : F) ≠ 0) (ha : a ≠ 0) : (Wa a).IsElliptic := by
  refine ⟨?_⟩
  have hΔ : (Wa a).Δ = -(2 * 6 ^ 3) * a ^ 4 := by
    simp only [Wa, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆, WeierstrassCurve.b₈]
    ring
  have h2 : (2 : F) ≠ 0 := by
    intro h; apply h6; rw [show (6 : F) = 2 * 3 by norm_num, h, zero_mul]
  rw [hΔ, isUnit_iff_ne_zero]
  exact mul_ne_zero (neg_ne_zero.mpr (mul_ne_zero h2 (pow_ne_zero 3 h6))) (pow_ne_zero 4 ha)

end OmegaGeneral

/-- In characteristic zero `sigmaG` is `R2A.sigma`. -/
theorem sigmaG_eq_sigma {F : Type} [Field F] [DecidableEq F] [CharZero F] {ω : F}
    (hω : ω ^ 2 + ω + 1 = 0) {a : F} (ha : a ≠ 0) :
    sigmaG hω (isElliptic_Wa ha) = R2A.sigma hω ha := rfl

/-! ## The two sub-gaps -/

/-- **Sub-gap: reduction of points is an `[ω]`-equivariant homomorphism** (Silverman AEC,
Prop. VII.2.1 and §VII.2 (reduction map `E(K) → Ẽ(k)`, a homomorphism on `E₀(K) = E(K)` for good
reduction, kernel `E₁(K) = {P : v(x(P)) < 0} ∪ {O}`); equivariance is the formula
`[ω](x, y) = (ωx, y)` reduced coefficientwise). `ρ` is any ring map from the valuation ring to a
field with kernel the maximal ideal; `v(a) = v(6) = 1` is good reduction of `y² = x³ + a²`. -/
def Gap_PointReduction : Prop :=
  ∀ (M : Type) [Field M] [DecidableEq M] (v : Valuation M ℤᵐ⁰) (k : Type) [Field k]
    [DecidableEq k] (ρ : v.valuationSubring →+* k), (∀ x, ρ x = 0 ↔ v (x : M) < 1) →
    ∀ (a : v.valuationSubring) (hE : (Wa (a : M)).IsElliptic) (hE' : (Wa (ρ a)).IsElliptic),
      v (a : M) = 1 → v (6 : M) = 1 →
      ∃ r : (curveE (a : M)).Point →+ (curveE (ρ a)).Point,
        (∀ P, r P = 0 → v (xiF P) < 1) ∧
        ∀ (ω : M) (hω : ω ^ 2 + ω + 1 = 0) (hωv : ω ∈ v.valuationSubring) (ω' : k)
          (hω' : ω' ^ 2 + ω' + 1 = 0), ρ ⟨ω, hωv⟩ = ω' →
          ∀ P, r (sigmaG hω hE P) = sigmaG hω' hE' (r P)

/-- **Sub-gap: CM Frobenius over a finite field** (arXiv 2612.08971 p. 18–19, formula (3.4);
Silverman AEC II.10 / Ireland–Rosen Ch. 18 §3: the `q`-Frobenius `π` of `y² = x³ + a²` over
`𝔽_q ∋ ζ₃` lies in `ℤ[ω]`, the cubic twist by a non-cube `a'/a` has Frobenius `ζπ` with
`ζ = (a'/a)^{±2(q−1)/3} ≠ 1`, and `c = (1 − ζ)(1 − π)`, `d = (1 − ζ⁻¹)(1 − ζπ)`). -/
def Gap_CMFrobFinite : Prop :=
  ∀ (k : Type) [Field k] [Finite k] [DecidableEq k] (ω a a' : k) (hω : ω ^ 2 + ω + 1 = 0)
    (hE : (Wa a).IsElliptic) (hE' : (Wa a').IsElliptic), (¬ ∃ t : k, t ^ 3 * a = a') →
    ∃ c d : ℤ × ℤ, c + d = (3, 0) ∧
      (∀ P : (curveE a).Point, c.1 • P + c.2 • sigmaG hω hE P = 0) ∧
      (∀ P : (curveE a').Point, d.1 • P + d.2 • sigmaG hω hE' P = 0)

/-- Why only `⇒` in `Gap_PointReduction`: `(0, ±a)` has `xiF = 0` (junk `0⁻¹ = 0`) but does not
reduce to the identity. -/
theorem xiF_junk {M : Type} [Field M] {a : M} {y : M} (h : (curveE a).Nonsingular 0 y) :
    xiF (Point.some 0 y h : (curveE a).Point) = 0 := by
  show (0 : M)⁻¹ = 0; exact inv_zero

/-! ## Finite groups: making `c, d` nonzero -/

theorem point_finite {k : Type} [Field k] [Finite k] (W : WeierstrassCurve.Affine k) :
    Finite W.Point := by
  refine Finite.of_injective (β := Option (k × k))
    (fun P => match P with
      | .zero => none
      | .some x y _ => some (x, y)) ?_
  rintro (_ | ⟨x, y, h⟩) (_ | ⟨x', y', h'⟩) e
  · rfl
  · simp at e
  · simp at e
  · simp only [Option.some.injEq, Prod.mk.injEq] at e
    obtain ⟨rfl, rfl⟩ := e
    rfl

theorem shift_kill {G : Type} [AddCommGroup G] (s : G →+ G) (c : ℤ × ℤ) (t : ℤ)
    (hc : ∀ P, c.1 • P + c.2 • s P = 0) (ht : ∀ P : G, t • P = 0) :
    ∀ P, (c + (t, 0)).1 • P + (c + (t, 0)).2 • s P = 0 := by
  intro P
  simp only [Prod.fst_add, Prod.snd_add, add_zero, add_zsmul, ht P]
  simpa using hc P

theorem shift_kill' {G : Type} [AddCommGroup G] (s : G →+ G) (c : ℤ × ℤ) (t : ℤ)
    (hc : ∀ P, c.1 • P + c.2 • s P = 0) (ht : ∀ P : G, t • P = 0) :
    ∀ P, (c - (t, 0)).1 • P + (c - (t, 0)).2 • s P = 0 := by
  intro P
  simp only [Prod.fst_sub, Prod.snd_sub, sub_zero, sub_zsmul, ht P]
  simpa using hc P

/-- `c + d = 3` with `[c]G = 0`, `[d]G' = 0` can be made to have `c, d ≠ 0`. -/
theorem perturb_nonzero {G G' : Type} [AddCommGroup G] [AddCommGroup G'] [Finite G] [Finite G']
    (s : G →+ G) (s' : G' →+ G') (c d : ℤ × ℤ) (hcd : c + d = (3, 0))
    (hc : ∀ P, c.1 • P + c.2 • s P = 0) (hd : ∀ P, d.1 • P + d.2 • s' P = 0) :
    ∃ c' d' : ℤ × ℤ, c' + d' = (3, 0) ∧ c' ≠ 0 ∧ d' ≠ 0 ∧
      (∀ P, c'.1 • P + c'.2 • s P = 0) ∧ (∀ P, d'.1 • P + d'.2 • s' P = 0) := by
  set e : ℤ := (Nat.card G : ℤ) * (Nat.card G' : ℤ) with hedef
  have hepos : 0 < e := by
    have h1 : 0 < Nat.card G := Nat.card_pos
    have h2 : 0 < Nat.card G' := Nat.card_pos
    positivity
  have heG : ∀ (m : ℤ) (P : G), (m * e) • P = 0 := by
    intro m P
    rw [hedef, show m * ((Nat.card G : ℤ) * (Nat.card G' : ℤ)) =
      (m * (Nat.card G' : ℤ)) * (Nat.card G : ℤ) by ring, mul_zsmul, natCast_zsmul,
      card_nsmul_eq_zero', zsmul_zero]
  have heG' : ∀ (m : ℤ) (P : G'), (m * e) • P = 0 := by
    intro m P
    rw [hedef, show m * ((Nat.card G : ℤ) * (Nat.card G' : ℤ)) =
      (m * (Nat.card G : ℤ)) * (Nat.card G' : ℤ) by ring, mul_zsmul, natCast_zsmul,
      card_nsmul_eq_zero', zsmul_zero]
  have key : ∀ m : ℤ, (c + (m * e, 0) ≠ 0 ∧ d - (m * e, 0) ≠ 0) →
      ∃ c' d' : ℤ × ℤ, c' + d' = (3, 0) ∧ c' ≠ 0 ∧ d' ≠ 0 ∧
        (∀ P, c'.1 • P + c'.2 • s P = 0) ∧ (∀ P, d'.1 • P + d'.2 • s' P = 0) := by
    intro m hm
    refine ⟨c + (m * e, 0), d - (m * e, 0), ?_, hm.1, hm.2,
      shift_kill s c _ hc (heG m), shift_kill' s' d _ hd (heG' m)⟩
    rw [← hcd]; abel
  have h1 := congrArg Prod.fst hcd
  have h2 := congrArg Prod.snd hcd
  simp only [Prod.fst_add, Prod.snd_add] at h1 h2
  by_cases hc0 : c = 0
  · subst hc0
    refine key 4 ⟨fun h => ?_, fun h => ?_⟩
    · have := congrArg Prod.fst h; simp at this; omega
    · have := congrArg Prod.fst h; simp at this h1; omega
  · by_cases hd0 : d = 0
    · subst hd0
      refine key (-4) ⟨fun h => ?_, fun h => ?_⟩
      · have := congrArg Prod.fst h; simp at this h1; omega
      · have := congrArg Prod.fst h; simp at this; omega
    · exact key 0 ⟨by rw [zero_mul, Prod.mk_zero_zero, add_zero]; exact hc0,
        by rw [zero_mul, Prod.mk_zero_zero, sub_zero]; exact hd0⟩

/-! ## The residue field of `w` -/

section Residue

variable {M : Type} [Field M] [NumberField M]

/-- Every element of the valuation ring of `w` is congruent mod `𝔪_w` to an algebraic integer. -/
theorem exists_int_approx (w : HeightOneSpectrum (𝓞 M)) (z : M) (hz : w.valuation M z ≤ 1) :
    ∃ α : 𝓞 M, w.valuation M (z - algebraMap (𝓞 M) M α) < 1 := by
  obtain ⟨n, d, h | h⟩ := w.exists_primeCompl_mul_eq_or_mul_eq (K := M) z
  · -- `z d = n`, `d ∉ w`
    have hd : (d : 𝓞 M) ∉ w.asIdeal := d.2
    obtain ⟨e, i, hi, hei⟩ := Ideal.IsMaximal.exists_inv w.isMaximal hd
    refine ⟨n * e, ?_⟩
    have : z - algebraMap (𝓞 M) M (n * e) = z * algebraMap (𝓞 M) M i := by
      have hei' : algebraMap (𝓞 M) M e * algebraMap (𝓞 M) M d + algebraMap (𝓞 M) M i = 1 := by
        rw [← map_mul, ← map_add, hei, map_one]
      rw [map_mul, ← h]; linear_combination (-z) * hei'
    rw [this, map_mul]
    have hvi : w.valuation M (algebraMap (𝓞 M) M i) < 1 := (w.valuation_lt_one_iff_mem i).2 hi
    exact lt_of_le_of_lt (mul_le_of_le_one_left' hz) hvi
  · -- `z n = d`, `d ∉ w`: then `v(n) = 1`
    have hd : (d : 𝓞 M) ∉ w.asIdeal := d.2
    have hvd : w.valuation M (algebraMap (𝓞 M) M d) = 1 :=
      (w.valuation_eq_one_iff_notMem).2 hd
    have hn : n ∉ w.asIdeal := by
      intro hn
      have hvn : w.valuation M (algebraMap (𝓞 M) M n) < 1 := (w.valuation_lt_one_iff_mem n).2 hn
      have : w.valuation M (z * algebraMap (𝓞 M) M n) < 1 := by
        rw [map_mul]; exact lt_of_le_of_lt (mul_le_of_le_one_left' hz) hvn
      rw [h, hvd] at this
      exact lt_irrefl _ this
    obtain ⟨e, i, hi, hei⟩ := Ideal.IsMaximal.exists_inv w.isMaximal hn
    refine ⟨d * e, ?_⟩
    have : z - algebraMap (𝓞 M) M (d * e) = z * algebraMap (𝓞 M) M i := by
      have hei' : algebraMap (𝓞 M) M e * algebraMap (𝓞 M) M n + algebraMap (𝓞 M) M i = 1 := by
        rw [← map_mul, ← map_add, hei, map_one]
      rw [map_mul, ← h]; linear_combination (-z) * hei'
    rw [this, map_mul]
    have hvi : w.valuation M (algebraMap (𝓞 M) M i) < 1 := (w.valuation_lt_one_iff_mem i).2 hi
    exact lt_of_le_of_lt (mul_le_of_le_one_left' hz) hvi

/-- The residue field of the valuation ring of `w` is finite. -/
theorem residueField_finite (w : HeightOneSpectrum (𝓞 M)) :
    Finite (IsLocalRing.ResidueField (w.valuation M).valuationSubring) := by
  haveI : Finite (𝓞 M ⧸ w.asIdeal) := Ideal.finiteQuotientOfFreeOfNeBot w.asIdeal w.ne_bot
  set A := (w.valuation M).valuationSubring
  let f : 𝓞 M →+* A := (algebraMap (𝓞 M) M).codRestrict A (fun x => by
    rw [Valuation.mem_valuationSubring_iff]; exact w.valuation_le_one x)
  let g : 𝓞 M →+* IsLocalRing.ResidueField A := (IsLocalRing.residue A).comp f
  have hg : ∀ x ∈ w.asIdeal, g x = 0 := by
    intro x hx
    show IsLocalRing.residue A (f x) = 0
    rw [IsLocalRing.residue_eq_zero_iff, Valuation.mem_maximalIdeal_iff]
    exact (w.valuation_lt_one_iff_mem x).2 hx
  refine Finite.of_surjective (Ideal.Quotient.lift w.asIdeal g hg) ?_
  intro y
  obtain ⟨z, rfl⟩ := IsLocalRing.residue_surjective y
  obtain ⟨α, hα⟩ := exists_int_approx w (z : M) z.2
  refine ⟨Ideal.Quotient.mk _ α, ?_⟩
  rw [Ideal.Quotient.lift_mk]
  show IsLocalRing.residue A (f α) = IsLocalRing.residue A z
  rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff, Valuation.mem_maximalIdeal_iff]
  rw [← Valuation.map_neg]
  convert hα using 2
  simp [f]

theorem ord_nonneg_of_le (w : HeightOneSpectrum (𝓞 M)) {z : M} (h : w.valuation M z ≤ 1) :
    0 ≤ ord M w z := by
  by_cases hz : z = 0
  · simp [ord, hz]
  · have hne : w.valuation M z ≠ 0 := (Valuation.ne_zero_iff _).mpr hz
    have : WithZero.log (w.valuation M z) ≤ 0 :=
      (WithZero.log_le_iff_le_exp hne).2 (by rw [WithZero.exp_zero]; exact h)
    unfold ord; omega

end Residue

/-! ## The reduction of `R4D.Gap_Lemma36_two_Frob` -/

/-- **`R4D.Gap_Lemma36_two_Frob` from point reduction and finite-field CM Frobenius.** -/
theorem gap_lemma36_two_frob_of (gA : Gap_PointReduction) (gB : Gap_CMFrobFinite) :
    R4D.Gap_Lemma36_two_Frob := by
  intro K _ _ D w hw hl
  set v := w.valuation D.M with hvdef
  set A := v.valuationSubring with hAdef
  let k := IsLocalRing.ResidueField A
  letI : DecidableEq k := Classical.decEq k
  haveI : Finite k := residueField_finite w
  let ρ : A →+* k := IsLocalRing.residue A
  have hker : ∀ x : A, ρ x = 0 ↔ v (x : D.M) < 1 := fun x => by
    rw [IsLocalRing.residue_eq_zero_iff, Valuation.mem_maximalIdeal_iff]
  -- the σ side: valuation `v ∘ σ`, residue map `ρ ∘ σ`
  set v' := R4D.vσ D v with hv'def
  set A' := v'.valuationSubring with hA'def
  let τ : A' →+* A := (D.σ.toRingEquiv.toRingHom).restrict A' A (fun x hx => hx)
  let ρ' : A' →+* k := ρ.comp τ
  have hker' : ∀ x : A', ρ' x = 0 ↔ v' (x : D.M) < 1 := fun x => hker (τ x)
  -- local facts
  obtain ⟨h6o, hao, hσao⟩ := hw
  have hva : v D.a = 1 := R4D.val_eq_one_of_ord w D.ha hao
  have hσa0 : D.σ D.a ≠ 0 := (map_ne_zero D.σ).mpr D.ha
  have hvσa : v (D.σ D.a) = 1 := R4D.val_eq_one_of_ord w hσa0 hσao
  have h60 : (6 : D.M) ≠ 0 := by norm_num
  have hv6 : v (6 : D.M) = 1 := R4D.val_eq_one_of_ord w h60 h6o
  have hv'6 : v' (6 : D.M) = 1 := by
    rw [hv'def, R4D.vσ_apply, map_ofNat]; exact hv6
  have hvω : v D.ω = 1 := R4D.val_omega v D.hω
  have hv'ω : v' D.ω = 1 := R4D.val_omega v' D.hω
  let aA : A := ⟨D.a, by rw [hAdef, Valuation.mem_valuationSubring_iff]; exact hva.le⟩
  let aA' : A' := ⟨D.a, by
    rw [hA'def, Valuation.mem_valuationSubring_iff, hv'def, R4D.vσ_apply]; exact hvσa.le⟩
  have hωA : D.ω ∈ A := by rw [hAdef, Valuation.mem_valuationSubring_iff]; exact hvω.le
  have hωA' : D.ω ∈ A' := by rw [hA'def, Valuation.mem_valuationSubring_iff]; exact hv'ω.le
  let ωk : k := ρ ⟨D.ω, hωA⟩
  have hωk : ωk ^ 2 + ωk + 1 = 0 := by
    have : (⟨D.ω, hωA⟩ : A) ^ 2 + ⟨D.ω, hωA⟩ + 1 = 0 := Subtype.ext (by simpa using D.hω)
    have := congrArg ρ this
    rw [map_add, map_add, map_pow, map_one, map_zero] at this
    exact this
  have hρ'ω : ρ' ⟨D.ω, hωA'⟩ = ωk := by
    show ρ (τ ⟨D.ω, hωA'⟩) = ρ ⟨D.ω, hωA⟩
    congr 1; exact Subtype.ext D.hσω
  -- residue field facts
  have hk6 : (6 : k) ≠ 0 := by
    intro h
    have h' : ρ (6 : A) = 0 := by rw [map_ofNat]; exact h
    rw [hker] at h'
    have e6 : ((6 : A) : D.M) = 6 := map_ofNat A.subtype 6
    have : v (6 : D.M) < 1 := by rw [← e6]; exact h'
    rw [hv6] at this; exact lt_irrefl _ this
  have hka : ρ aA ≠ 0 := by
    rw [Ne, hker]; show ¬ v D.a < 1; rw [hva]; exact lt_irrefl _
  have hka' : ρ' aA' ≠ 0 := by
    rw [Ne, hker']; show ¬ v' D.a < 1; rw [hv'def, R4D.vσ_apply, hvσa]; exact lt_irrefl _
  have hEa : (Wa D.a).IsElliptic := isElliptic_Wa D.ha
  have hEk : (Wa (ρ aA)).IsElliptic := isElliptic_Wa' hk6 hka
  have hEk' : (Wa (ρ' aA')).IsElliptic := isElliptic_Wa' hk6 hka'
  -- the non-cube transfers to `k`
  have hnc : ¬ ∃ t : k, t ^ 3 * ρ aA = ρ' aA' := by
    rintro ⟨t, ht⟩
    obtain ⟨z, rfl⟩ := IsLocalRing.residue_surjective t
    apply hl
    refine ⟨(z : D.M), ord_nonneg_of_le w z.2, ?_⟩
    rw [R4D.inMax_iff]
    have h0 : ρ (z ^ 3 * aA - τ aA') = 0 := by
      rw [map_sub, map_mul, map_pow]; exact sub_eq_zero.2 ht
    rw [hker] at h0
    have e : (z : D.M) ^ 3 - D.σ D.a / D.a = ((z ^ 3 * aA - τ aA' : A) : D.M) / D.a := by
      have : ((z ^ 3 * aA - τ aA' : A) : D.M) = (z : D.M) ^ 3 * D.a - D.σ D.a := by
        simp [aA, aA', τ]
      rw [this]; field_simp [D.ha]
    rw [e, map_div₀, hva, div_one]
    exact h0
  -- the two reductions
  obtain ⟨r, hr0, hrω⟩ := gA D.M v k ρ hker aA hEa hEk hva hv6
  obtain ⟨r', hr0', hrω'⟩ := gA D.M v' k ρ' hker' aA' hEa hEk'
    (show v' D.a = 1 from hvσa) hv'6
  -- the finite-field CM input, made nonzero
  obtain ⟨c₀, d₀, hcd₀, hc₀, hd₀⟩ := gB k ωk (ρ aA) (ρ' aA') hωk hEk hEk' hnc
  haveI := point_finite (curveE (ρ aA))
  haveI := point_finite (curveE (ρ' aA'))
  obtain ⟨c, d, hcd, hc0, hd0, hc, hd⟩ :=
    perturb_nonzero (sigmaG hωk hEk) (sigmaG hωk hEk') c₀ d₀ hcd₀ hc₀ hd₀
  refine ⟨c, d, hcd, hc0, hd0, fun n => ⟨?_, ?_⟩⟩
  · rw [R4D.inMax_iff]
    apply hr0
    rw [R4D.pt_eisMul, ← sigmaG_eq_sigma D.hω D.ha, map_add, map_zsmul, map_zsmul,
      hrω D.ω D.hω hωA ωk hωk rfl]
    exact hc (r (D.pt n))
  · rw [R4D.inMax_iff, ← R4D.vσ_apply]
    apply hr0'
    rw [R4D.pt_eisMul, ← sigmaG_eq_sigma D.hω D.ha, map_add, map_zsmul, map_zsmul,
      hrω' D.ω D.hω hωA' ωk hωk hρ'ω]
    exact hd (r' (D.pt n))

end R5D
end H10NumberFields

#print axioms H10NumberFields.R5D.gap_lemma36_two_frob_of
#print axioms H10NumberFields.R5D.residueField_finite
#print axioms H10NumberFields.R5D.perturb_nonzero
