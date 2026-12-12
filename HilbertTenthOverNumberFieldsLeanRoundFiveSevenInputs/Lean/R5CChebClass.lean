import Mathproof.H10NumberFields.R4DCheb
import Mathproof.H10NumberFields.R4AValLemmas
import TauCeti.NumberTheory.ClassFieldTheory.ClassFields.Splitting
import TauCeti.NumberTheory.Chebotarev.SplitsCompletely

/-!
# `R4D.Gap_Lemma38_ChebClass` (arXiv 2612.08971 p. 19, l.1349–1356)

`Gap_Lemma38_ChebClass` asks for a finite Galois `L/K` and a class `C` whose Frobenius primes,
off a finite set, split completely in `H` and in `M`, have a totally positive generator, and have
a place `w | v` of `M` with `w ∤ 6aσ(a)` at which `λ = σ(a)/a` is a non-cube.

The paper's proof: "`M(λ^{1/3})/M` ramifies at `w` while `L/M` is unramified there. In a common
Galois closure over `K`, choose an element fixing `L` and moving `λ^{1/3}`. Its Chebotarev primes
split in `HM`, have totally positive generators, and admit a place above them where `λ` is a
non-cube."

Everything after the choice of the element is proved here (`gap_Lemma38_ChebClass_of`):

* **splitting in `H`, `M`** (`mem_one_of_fix`, `splits_of_mem_one`): a Frobenius class trivial on
  a Galois subfield `F` restricts to the identity class of `F` (TauCeti
  `frobeniusPrimeSet_subset_map_restrictNormalHom`), and the identity fibre is complete splitting
  (TauCeti `inertiaDeg_eq_one_of_mem_frobeniusPrimeSet_one`, Mathlib `ramificationIdx_eq_one`);
* **totally positive generator** (`totPos_of_mem_one`): complete splitting in the narrow Hilbert
  class field (TauCeti `ncard_primesOver_narrowHilbertClassField_eq_finrank_iff`, a theorem of the
  TauCeti class field theory, standard axioms);
* **non-cube** (`not_cube_mod`, `nonCubeAt_of`): if `τ` is an arithmetic Frobenius at `Q`, fixes
  `M ∋ ω` and moves a cube root `β` of `μ = a²σ(a)`, then `X³ − μ` has no root modulo
  `w = Q ∩ 𝓞_M` when `w ∤ 3μ`: a root `y` gives `y ≡ eβ` (`e³ = 1`), and the Frobenius congruence
  forces `τβ/β ≡ 1`, i.e. `3 = (ω−1)(ω²−1) ∈ Q`;
* **the finite exceptional set** `E` (primes below `6`, `a`, `σ(a)`).

What is left is the existence of the element itself, `Gap_KummerTau` below: a common finite Galois
extension `L/K` containing `H`, `M`, the narrow Hilbert class field of `K` (TauCeti
`narrowHilbertClassField`) and a cube root `β` of `a²σ(a)`, and `τ ∈ Gal(L/K)` fixing `H`, `M`, the
narrow Hilbert class field, with `τβ ≠ β`. Mathematically this is `β ∉ H·M·H⁺_K`, which follows
from ramification at the place `w | p` of `Extra`: `w(a²σ(a)) ≡ 2 (mod 3)` and `p ∤ 3`, so
`M(β)/M` is ramified at `w`, while `H·M·H⁺_K / M` is unramified at `w` (`H` is unramified above
`p` by `Extra`, `H⁺_K` at every finite prime by `isUnramifiedAt_narrowHilbertClassField`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5C

open NumberField IsDedekindDomain NumberField.Chebotarev R3A TauCeti.ClassFieldTheory Polynomial

/-- The narrow Hilbert class field of `K` (TauCeti), as a type. -/
abbrev NH (K : Type) [Field K] [NumberField K] : Type := ↥(narrowHilbertClassField K)

/-- **The Kummer element of Lemma 3.8.** A finite Galois `L/K` with embeddings of `H`, `M` and the
narrow Hilbert class field `H⁺_K` (as `K`-algebras), a cube root `β ∈ L` of `a²σ(a)`, and
`τ ∈ Gal(L/K)` fixing `H`, `M`, `H⁺_K` and moving `β`. -/
structure KummerData (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H]
    (D : RankOneData K) where
  L : Type
  [instField : Field L]
  [instNF : NumberField L]
  [instAlg : Algebra K L]
  [instFD : FiniteDimensional K L]
  [instGal : IsGalois K L]
  [instH : Algebra H L]
  [towH : IsScalarTower K H L]
  [instM : Algebra D.M L]
  [towM : IsScalarTower K D.M L]
  [instN : Algebra (NH K) L]
  [towN : IsScalarTower K (NH K) L]
  β : L
  hβ : β ^ 3 = algebraMap D.M L (D.a ^ 2 * D.σ D.a)
  τ : L ≃ₐ[K] L
  fixH : ∀ x : H, τ (algebraMap H L x) = algebraMap H L x
  fixM : ∀ x : D.M, τ (algebraMap D.M L x) = algebraMap D.M L x
  fixN : ∀ x : NH K, τ (algebraMap (NH K) L x) = algebraMap (NH K) L x
  moves : τ β ≠ β

attribute [instance] KummerData.instField KummerData.instNF KummerData.instAlg
  KummerData.instFD KummerData.instGal KummerData.instH KummerData.towH KummerData.instM
  KummerData.towM KummerData.instN KummerData.towN

/-- **Gap: the Kummer element of Lemma 3.8** (arXiv 2612.08971 p. 19, proof of Lemma 3.8,
l.1349–1352: "Since `w(λ) ≡ −1 (mod 3)`, the cubic Kummer extension `M(λ^{1/3})/M` ramifies at `w`
while `L/M` is unramified there. In a common Galois closure over `K`, choose an element fixing `L`
and moving `λ^{1/3}`"; here `L = H·M·H⁺_K` and `a²σ(a) = a³λ`). Ingredients: a common Galois
closure (splitting field over `K` of the product of the minimal polynomials of primitive elements
of `H`, `M`, `H⁺_K` and of `∏_{g ∈ Gal(M/K)} (X³ − g(a²σ(a)))`); the Galois correspondence (an
element of `L` fixed by `Gal(L/HMH⁺_K)` lies in `HMH⁺_K`); ramification: `H⁺_K/K` is unramified at
every finite prime (TauCeti `isUnramifiedAt_narrowHilbertClassField`), `H/K` above `p` (`Extra`),
so inertia at `w` in `Gal(L/M)` fixes `HMH⁺_K` and `e(HMH⁺_K / M) = 1` above `w`, whereas
`w(a²σ(a)) ≡ 2 (mod 3)` rules out a cube root of `a²σ(a)` in any extension of `M` with `e = 1`
above `w`. -/
def Gap_KummerTau : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (D : RankOneData K), D.Extra H →
    Nonempty (KummerData K H D)

/-! ## Identity fibres -/

section Fibre

variable {K L F : Type} [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
  [FiniteDimensional K L] [IsGalois K L] [Field F] [NumberField F] [Algebra K F]
  [FiniteDimensional K F] [IsGalois K F] [Algebra F L] [IsScalarTower K F L]

/-- A Frobenius class trivial on a Galois subfield `F` lands in the identity fibre of `F`. -/
theorem mem_one_of_fix (τ : L ≃ₐ[K] L) (hfix : ∀ x : F, τ (algebraMap F L x) = algebraMap F L x)
    {v : HeightOneSpectrum (𝓞 K)} (hv : v ∈ frobeniusPrimeSet K L (ConjClasses.mk τ)) :
    v ∈ frobeniusPrimeSet K F 1 := by
  have h := frobeniusPrimeSet_subset_map_restrictNormalHom (M := F) (ConjClasses.mk τ) hv
  have h1 : AlgEquiv.restrictNormalHom F τ = 1 := by
    ext x
    apply (algebraMap F L).injective
    change algebraMap F L (τ.restrictNormal F x) = algebraMap F L x
    rw [AlgEquiv.restrictNormal_commutes, hfix]
  have h2 : ConjClasses.map (AlgEquiv.restrictNormalHom F) (ConjClasses.mk τ) = 1 := by
    rw [ConjClasses.one_eq_mk_one, ← h1]; rfl
  rwa [h2] at h

end Fibre

section Split

variable {K F : Type} [Field K] [NumberField K] [Field F] [NumberField F] [Algebra K F]
  [FiniteDimensional K F] [IsGalois K F]

/-- The identity fibre is complete splitting in the sense of `SplitsCompletelyIn`. -/
theorem splits_of_mem_one {v : HeightOneSpectrum (𝓞 K)} (h : v ∈ frobeniusPrimeSet K F 1) :
    SplitsCompletelyIn K F v := by
  intro P hP hPv
  haveI := hP
  haveI := hPv
  haveI : Algebra.IsUnramifiedAt (𝓞 K) P := isUnramifiedAt_of_mem_frobeniusPrimeSet h P
  exact ⟨Ideal.ramificationIdx_eq_one P (𝓞 K), inertiaDeg_eq_one_of_mem_frobeniusPrimeSet_one h P⟩

end Split

section Narrow

variable {K : Type} [Field K] [NumberField K]

/-- The identity fibre of the narrow Hilbert class field: a totally positive generator. -/
theorem totPos_of_mem_one {v : HeightOneSpectrum (𝓞 K)} (h : v ∈ frobeniusPrimeSet K (NH K) 1) :
    ∃ π : 𝓞 K, R2D.IsTotPos K π ∧ v.asIdeal = Ideal.span {π} := by
  haveI := v.isPrime
  rw [mem_frobeniusPrimeSet_one_iff_ncard_primesOver_eq_finrank] at h
  obtain ⟨α, hα, hspan⟩ :=
    (ncard_primesOver_narrowHilbertClassField_eq_finrank_iff K v.asIdeal v.ne_bot).1 h
  refine ⟨α, fun φ => ?_, hspan⟩
  let ψ : K →+* ℂ := Complex.ofRealHom.comp φ
  have hψ : ComplexEmbedding.IsReal ψ := by
    rw [ComplexEmbedding.isReal_iff]
    ext x
    simp [ψ]
  have hw : (InfinitePlace.mk ψ).IsReal := ⟨ψ, hψ, rfl⟩
  have key := hα ⟨InfinitePlace.mk ψ, hw⟩
  have heq : InfinitePlace.embedding_of_isReal hw (algebraMap (𝓞 K) K α) =
      φ (algebraMap (𝓞 K) K α) := by
    apply Complex.ofReal_injective
    rw [InfinitePlace.embedding_of_isReal_apply, InfinitePlace.embedding_mk_eq_of_isReal hψ]
    rfl
  rw [← heq]
  exact key

end Narrow

/-! ## The non-cube argument -/

section NonCube

variable {K M L : Type} [Field K] [NumberField K] [Field M] [NumberField M] [Field L]
  [NumberField L] [Algebra K M] [Algebra K L] [Algebra M L] [IsScalarTower K M L]
  [FiniteDimensional K L] [IsGalois K L]

/-- **No root of `X³ − μ` modulo `Q ∩ 𝓞_M`.** `τ` an arithmetic Frobenius at `Q`, fixing `M ∋ ω`,
moving a cube root `β` of `μ`, with `μ, 3 ∉ Q`. -/
theorem not_cube_mod (ω : M) (hω : ω ^ 2 + ω + 1 = 0) (μ : 𝓞 M) (β : L)
    (hβ : β ^ 3 = algebraMap M L (μ : M)) (τ : L ≃ₐ[K] L)
    (hfix : ∀ x : M, τ (algebraMap M L x) = algebraMap M L x) (hmove : τ β ≠ β)
    (Q : Ideal (𝓞 L)) [hQ : Q.IsPrime] (hfrob : IsArithFrobAt (𝓞 K) τ Q)
    (hμ : algebraMap (𝓞 M) (𝓞 L) μ ∉ Q) (h3 : (3 : 𝓞 L) ∉ Q) (y : 𝓞 M)
    (hy : algebraMap (𝓞 M) (𝓞 L) (y ^ 3 - μ) ∈ Q) : False := by
  have hω3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have hωi : IsIntegral ℤ ω := IsIntegral.of_pow (by norm_num : 0 < 3) (hω3 ▸ isIntegral_one)
  let ωO : 𝓞 M := ⟨ω, hωi⟩
  have hβi : IsIntegral ℤ β := by
    have : IsIntegral ℤ (algebraMap M L (μ : M)) := μ.2.map (IsScalarTower.toAlgHom ℤ M L)
    exact IsIntegral.of_pow (by norm_num : 0 < 3) (hβ ▸ this)
  let βO : 𝓞 L := ⟨β, hβi⟩
  let φ := algebraMap (𝓞 M) (𝓞 L)
  let mk := Ideal.Quotient.mk Q
  set q := Nat.card (𝓞 K ⧸ Q.under (𝓞 K)) with hq
  have hfr : ∀ x : 𝓞 L, mk (τ • x) = mk x ^ q := fun x => hfrob.mk_apply x
  have hτφ : ∀ x : 𝓞 M, τ • φ x = φ x := fun x => RingOfIntegers.ext (hfix (x : M))
  -- the action of `τ` on `β`
  set ωL := algebraMap M L ω with hωLdef
  have hωL : ωL ^ 2 + ωL + 1 = 0 := by
    have := congrArg (algebraMap M L) hω
    simpa [hωLdef] using this
  have hτβ3 : (τ β) ^ 3 = β ^ 3 := by rw [← map_pow, hβ, hfix]
  have hprod : (τ β - β) * (τ β - ωL * β) * (τ β - ωL ^ 2 * β) = 0 := by
    linear_combination hτβ3 + (-β * (τ β) ^ 2 + ωL * β ^ 2 * τ β - (ωL - 1) * β ^ 3) * hωL
  -- `τβ = cβ` with `(c − 1) c' = 3`
  have hc : ∃ c c' : 𝓞 M, τ • βO = φ c * βO ∧ (c - 1) * c' = 3 := by
    have h3' : ((3 : 𝓞 M) : M) = 3 := map_ofNat _ 3
    rcases mul_eq_zero.1 hprod with h | h
    · rcases mul_eq_zero.1 h with h | h
      · exact absurd (sub_eq_zero.1 h) hmove
      · refine ⟨ωO, ωO ^ 2 - 1, RingOfIntegers.ext ?_, RingOfIntegers.ext ?_⟩
        · exact sub_eq_zero.1 h
        · push_cast
          rw [h3']
          show (ω - 1) * (ω ^ 2 - 1) = 3
          linear_combination (ω - 2) * hω
    · refine ⟨ωO ^ 2, ωO - 1, RingOfIntegers.ext ?_, RingOfIntegers.ext ?_⟩
      · have := sub_eq_zero.1 h
        show τ β = algebraMap M L (ω ^ 2) * β
        rw [map_pow]
        exact this
      · push_cast
        rw [h3']
        show (ω ^ 2 - 1) * (ω - 1) = 3
        linear_combination (ω - 2) * hω
  obtain ⟨c, c', hτβ, hcc⟩ := hc
  -- the quotient
  set b := mk βO with hb
  set o := mk (φ ωO) with ho
  set Y := mk (φ y) with hY
  set m := mk (φ μ) with hm
  have hb3 : b ^ 3 = m := by
    rw [hb, hm, ← map_pow]
    congr 1
    exact RingOfIntegers.ext (by first | exact hβ | (push_cast; exact hβ))
  have hY3 : Y ^ 3 = m := by
    have : mk (φ (y ^ 3 - μ)) = 0 := Ideal.Quotient.eq_zero_iff_mem.mpr hy
    rw [map_sub, map_sub, map_pow, map_pow] at this
    exact sub_eq_zero.1 this
  have hm0 : m ≠ 0 := fun h => hμ (Ideal.Quotient.eq_zero_iff_mem.mp h)
  have hb0 : b ≠ 0 := fun h => hm0 (by rw [← hb3, h]; ring)
  have ho2 : o ^ 2 + o + 1 = 0 := by
    have : φ ωO ^ 2 + φ ωO + 1 = 0 :=
      RingOfIntegers.ext (by first | exact hωL | (push_cast; exact hωL))
    have := congrArg mk this
    simpa using this
  have ho3 : o ^ 3 = 1 := by linear_combination (o - 1) * ho2
  have hoq : o ^ q = o := by rw [ho, ← hfr, hτφ]
  have hYq : Y ^ q = Y := by rw [hY, ← hfr, hτφ]
  have hbq : b ^ q = mk (φ c) * b := by rw [hb, ← hfr, hτβ, map_mul]
  -- `Y = e b` with `e³ = 1`, `e^q = e`
  have hfac : (Y - b) * (Y - o * b) * (Y - o ^ 2 * b) = 0 := by
    linear_combination hY3 - hb3 + (-b * Y ^ 2 + o * b ^ 2 * Y - (o - 1) * b ^ 3) * ho2
  have he : ∃ e, e ^ 3 = 1 ∧ e ^ q = e ∧ Y = e * b := by
    rcases mul_eq_zero.1 hfac with h | h
    · rcases mul_eq_zero.1 h with h | h
      · exact ⟨1, by ring, by simp, by rw [one_mul]; exact sub_eq_zero.1 h⟩
      · exact ⟨o, ho3, hoq, sub_eq_zero.1 h⟩
    · refine ⟨o ^ 2, by rw [← pow_mul]; norm_num; rw [show o ^ 6 = (o ^ 3) ^ 2 by ring, ho3]; ring,
        by rw [← pow_mul, mul_comm, pow_mul, hoq], sub_eq_zero.1 h⟩
  obtain ⟨e, he3, heq, hYe⟩ := he
  have he0 : e ≠ 0 := fun h => by rw [h] at he3; simp at he3
  have hc1 : mk (φ c) = 1 := by
    have h1 : Y ^ q = e * (mk (φ c) * b) := by rw [hYe, mul_pow, heq, hbq]
    rw [hYq, hYe] at h1
    have h2 : e * b * (mk (φ c) - 1) = 0 := by linear_combination -h1
    rcases mul_eq_zero.1 h2 with h | h
    · exact absurd h (mul_ne_zero he0 hb0)
    · exact sub_eq_zero.1 h
  apply h3
  have : mk (φ ((c - 1) * c')) = 0 := by
    rw [map_mul, map_mul, map_sub, map_sub, map_one, map_one, hc1, sub_self, zero_mul]
  rw [hcc, map_ofNat] at this
  exact Ideal.Quotient.eq_zero_iff_mem.mp this

/-- **`λ = s/a` is a non-cube at `w = Q ∩ 𝓞_M`.** -/
theorem nonCubeAt_of (ω : M) (hω : ω ^ 2 + ω + 1 = 0) (a s : M) (ha : a ≠ 0)
    (hai : IsIntegral ℤ a) (hsi : IsIntegral ℤ s) (β : L)
    (hβ : β ^ 3 = algebraMap M L (a ^ 2 * s)) (τ : L ≃ₐ[K] L)
    (hfix : ∀ x : M, τ (algebraMap M L x) = algebraMap M L x) (hmove : τ β ≠ β)
    (Q : Ideal (𝓞 L)) [hQ : Q.IsPrime] (hfrob : IsArithFrobAt (𝓞 K) τ Q)
    (w : HeightOneSpectrum (𝓞 M)) (hwQ : w.asIdeal = Q.comap (algebraMap (𝓞 M) (𝓞 L)))
    (haw : (⟨a, hai⟩ : 𝓞 M) ∉ w.asIdeal) (hsw : (⟨s, hsi⟩ : 𝓞 M) ∉ w.asIdeal)
    (h3w : (3 : 𝓞 M) ∉ w.asIdeal) : NonCubeAt w (s / a) := by
  rintro ⟨z, -, hz⟩
  let aO : 𝓞 M := ⟨a, hai⟩
  let sO : 𝓞 M := ⟨s, hsi⟩
  let μ : 𝓞 M := aO ^ 2 * sO
  let f : Polynomial (𝓞 M) := X ^ 3 - C μ
  have hf : f.Monic := monic_X_pow_sub_C μ (by norm_num)
  have hval : f.eval₂ (algebraMap (𝓞 M) M) (a * z) = (z ^ 3 - s / a) * a ^ 3 := by
    simp only [f, eval₂_sub, eval₂_X_pow, eval₂_C, μ]
    show (a * z) ^ 3 - (a ^ 2 * s) = _
    field_simp
  have hin : R2D.InMax M w (f.eval₂ (algebraMap (𝓞 M) M) (a * z)) := by
    rw [hval]
    refine R4A.inMax_mul w hz ?_
    have : w.valuation M (algebraMap (𝓞 M) M aO) ≤ 1 := HeightOneSpectrum.valuation_le_one w aO
    rw [map_pow]
    exact pow_le_one' this 3
  obtain ⟨y, hy⟩ := R4A.exists_root_of_inMax w hf hin
  have hy' : y ^ 3 - μ ∈ w.asIdeal := by simpa [f] using hy
  have hμw : μ ∉ w.asIdeal := by
    haveI := w.isPrime
    intro h
    rcases (Ideal.IsPrime.mul_mem_iff_mem_or_mem w.isPrime).1 h with h | h
    · exact haw (w.isPrime.mem_of_pow_mem 2 h)
    · exact hsw h
  rw [hwQ] at hy' hμw h3w
  refine not_cube_mod ω hω μ β ?_ τ hfix hmove Q hfrob hμw ?_ y hy'
  · rw [hβ]; rfl
  · intro h
    apply h3w
    rw [Ideal.mem_comap, map_ofNat]
    exact h

end NonCube

/-! ## The reduction -/

/-- **`R4D.Gap_Lemma38_ChebClass` from the Kummer element.** -/
theorem gap_Lemma38_ChebClass_of (gK : Gap_KummerTau) : R4D.Gap_Lemma38_ChebClass := by
  intro K _ _ H _ _ _ _ _ D hX
  classical
  obtain ⟨Kd⟩ := gK K H D hX
  have hsi : IsIntegral ℤ (D.σ D.a) := D.a_int.map (D.σ.toRingEquiv.toRingHom.toIntAlgHom)
  let aO : 𝓞 D.M := ⟨D.a, D.a_int⟩
  let sO : 𝓞 D.M := ⟨D.σ D.a, hsi⟩
  have haO : aO ≠ 0 := fun h => D.ha (congrArg (fun x : 𝓞 D.M => (x : D.M)) h)
  have hsO : sO ≠ 0 := fun h => D.ha (by
    have h' : D.σ D.a = 0 := congrArg (fun x : 𝓞 D.M => (x : D.M)) h
    exact (map_eq_zero_iff D.σ D.σ.injective).mp h')
  have h6 : (6 : 𝓞 D.M) ≠ 0 := fun h => by
    have := congrArg (fun x : 𝓞 D.M => (x : D.M)) h
    norm_num at this
  let E : Finset (HeightOneSpectrum (𝓞 K)) :=
    (R4A.supp h6 ∪ R4A.supp haO ∪ R4A.supp hsO).image (HeightOneSpectrum.under (𝓞 K))
  refine ⟨{ L := Kd.L, C := ConjClasses.mk Kd.τ }, E, fun v hv hvE => ?_⟩
  change v ∈ frobeniusPrimeSet K Kd.L (ConjClasses.mk Kd.τ) at hv
  refine ⟨splits_of_mem_one (mem_one_of_fix Kd.τ Kd.fixH hv),
    splits_of_mem_one (mem_one_of_fix Kd.τ Kd.fixM hv), ?_,
    totPos_of_mem_one (mem_one_of_fix Kd.τ Kd.fixN hv)⟩
  obtain ⟨⟨Q, hQ⟩, hfrob⟩ := exists_isArithFrobAt_of_mem_frobeniusPrimeSet_mk hv
  haveI : Q.IsPrime := hQ.1
  haveI : Q.LiesOver v.asIdeal := hQ.2
  let w : HeightOneSpectrum (𝓞 D.M) :=
    ⟨Q.under (𝓞 D.M), inferInstance,
      Ideal.ne_bot_of_liesOver_of_ne_bot v.ne_bot (Q.under (𝓞 D.M))⟩
  haveI hwv : w.asIdeal.LiesOver v.asIdeal := by
    show (Q.under (𝓞 D.M)).LiesOver v.asIdeal
    infer_instance
  have hunder : HeightOneSpectrum.under (𝓞 K) w = v := R4A.under_eq_of_liesOver v w
  have h6w : (6 : 𝓞 D.M) ∉ w.asIdeal := fun h =>
    hvE (Finset.mem_image.2 ⟨w, by simp [Finset.mem_union, R4A.mem_supp, h], hunder⟩)
  have haw : aO ∉ w.asIdeal := fun h =>
    hvE (Finset.mem_image.2 ⟨w, by simp [Finset.mem_union, R4A.mem_supp, h], hunder⟩)
  have hsw : sO ∉ w.asIdeal := fun h =>
    hvE (Finset.mem_image.2 ⟨w, by simp [Finset.mem_union, R4A.mem_supp, h], hunder⟩)
  have h3w : (3 : 𝓞 D.M) ∉ w.asIdeal := fun h => h6w (by
    have := w.asIdeal.mul_mem_left 2 h
    norm_num at this
    exact this)
  have hgood : D.GoodAt w := by
    have e1 : algebraMap (𝓞 D.M) D.M aO = D.a := rfl
    have e2 : algebraMap (𝓞 D.M) D.M sO = D.σ D.a := rfl
    have o1 := R2D.ord_alg_eq_zero w haw
    have o2 := R2D.ord_alg_eq_zero w hsw
    have o6 := R2D.ord_alg_eq_zero w h6w
    rw [e1] at o1
    rw [e2] at o2
    rw [map_ofNat] at o6
    exact ⟨o6, o1, o2⟩
  exact ⟨w, hwv, hgood, nonCubeAt_of D.ω D.hω D.a (D.σ D.a) D.ha D.a_int hsi Kd.β Kd.hβ Kd.τ
    Kd.fixM Kd.moves Q hfrob w rfl haw hsw h3w⟩

end R5C
end H10NumberFields

#print axioms H10NumberFields.R5C.gap_Lemma38_ChebClass_of
#print axioms H10NumberFields.R5C.not_cube_mod
#print axioms H10NumberFields.R5C.totPos_of_mem_one
#print axioms H10NumberFields.R5C.splits_of_mem_one
#print axioms H10NumberFields.R5C.mem_one_of_fix
