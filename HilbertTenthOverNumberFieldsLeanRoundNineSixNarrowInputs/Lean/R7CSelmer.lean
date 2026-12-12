import Mathproof.H10NumberFields.R4CLemma33
import Mathproof.H10NumberFields.R7CPrimeTriple

/-!
# `R4C.Gap_Lemma33_Selmer` without the prime-triple theorem

arXiv 2612.08971, proof of Lemma 3.3 (§A.1, l.1771–1823). The proof has two inputs of different
nature:

1. **descent** (Lemmas A.1, A.2, the reduction of `Sel_π(E_r)` to `⟨[2r]⟩`, the final rescaling
   `r ↦ C³r`, the choice of `u`, and the Selmer count on the final twist): for *every* triple of
   prime elements `π₁, π₂, π₃ = π₁ + 2rπ₂` in the classes `(u, u⁴, u) mod C`, generating distinct
   primes, the curve `E_a`, `a = rπ₁π₂π₃`, has `dim E_a(M)/πE_a(M) = 2` and the valuation
   conditions at `w`;
2. **existence of such a triple** ([ABHS26, Prop. 3.1]).

Input 2 is now a theorem (`R7C.prime_triple`, from the Manin72Full circle method, unconditional).
Input 1 is the new, strictly smaller gap `Gap_A1_Descent`: it has no analytic content.

Proved here: `gap_Lemma33_Selmer_of_descent : Gap_A1_Descent → R4C.Gap_Lemma33_Selmer`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7C

open NumberField IsDedekindDomain WeierstrassCurve WeierstrassCurve.Affine

/-- The valuation conditions of Lemma 3.3 for an element `a` (verbatim the `extra` field of
`R4C.TwistData`, i.e. `R3A.RankOneData.Extra`). -/
def ExtraA (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H]
    (M : Type) [Field M] [NumberField M] [Algebra K M] (σ : M ≃ₐ[K] M) (a : M) : Prop :=
  ∃ (p : ℕ) (w : HeightOneSpectrum (𝓞 M)), p.Prime ∧ 3 < p ∧ ((p : 𝓞 M) ∈ w.asIdeal) ∧
    ord M w a % 3 = 1 ∧ ord M w (σ a) % 3 = 0 ∧
    ∀ v : HeightOneSpectrum (𝓞 K), ((p : 𝓞 K) ∈ v.asIdeal) →
      ∀ P : Ideal (𝓞 H), P.IsPrime → P.LiesOver v.asIdeal → P.ramificationIdx (𝓞 K) = 1

/-- `a = rπ₁π₂π₃`, `π₃ = π₁ + 2rπ₂`, as an element of `M` (§A.1, "Conclusion"). -/
def tripleA {M : Type} [Field M] [NumberField M] (r π₁ π₂ : 𝓞 M) : M :=
  algebraMap (𝓞 M) M (r * π₁ * π₂ * (π₁ + 2 * r * π₂))

/-- The triples supplied by the prime-triple theorem: prime elements `π₁, π₂, π₃ = π₁ + 2rπ₂`,
`π₁ ≡ u₁`, `π₂ ≡ u₂ (mod C)`, generating pairwise distinct prime ideals outside `T`. -/
def TripleOK {M : Type} [Field M] [NumberField M] (r C u₁ u₂ : 𝓞 M) (T : Finset (Ideal (𝓞 M)))
    (π₁ π₂ : 𝓞 M) : Prop :=
  Prime π₁ ∧ Prime π₂ ∧ Prime (π₁ + 2 * r * π₂) ∧ C ∣ π₁ - u₁ ∧ C ∣ π₂ - u₂ ∧
    Ideal.span {π₁} ∉ T ∧ Ideal.span {π₂} ∉ T ∧ Ideal.span {π₁ + 2 * r * π₂} ∉ T ∧
    Ideal.span {π₁} ≠ Ideal.span {π₂} ∧ Ideal.span {π₁} ≠ Ideal.span {π₁ + 2 * r * π₂} ∧
    Ideal.span {π₂} ≠ Ideal.span {π₁ + 2 * r * π₂}

theorem tripleA_ne_zero {M : Type} [Field M] [NumberField M] {r C u₁ u₂ : 𝓞 M}
    {T : Finset (Ideal (𝓞 M))} {π₁ π₂ : 𝓞 M} (hr : r ≠ 0) (h : TripleOK r C u₁ u₂ T π₁ π₂) :
    tripleA r π₁ π₂ ≠ 0 := by
  unfold tripleA
  rw [RingOfIntegers.coe_ne_zero_iff]
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero hr h.1.ne_zero) h.2.1.ne_zero) h.2.2.1.ne_zero

/-- **§A.1 descent data** (arXiv 2612.08971 l.1771–1823, everything in the proof of Lemma 3.3 except
the prime-triple theorem). The field `M` of §3.1 with `ω`, `σ`; an integral `r ≠ 0` (after the
Selmer reduction to `⟨[2r]⟩` and the rescaling `r ↦ C³r`); a modulus `C` with `C ∣ r` and
`2r ∣ C^k` (`C` is divisible by every prime below `6rp`); classes `u₁ = u`, `u₂ = u⁴` prime to `C`
(`u ≡ 1` at every prime-power factor of `C` except the one at `w`, a generator of `𝔽_p^×` there);
an exceptional finite set `T` of primes (`T = ∅` in the paper); such that for **every** admissible
triple the final twist `a = rπ₁π₂π₃` satisfies the valuation conditions at `w` and
`#E_a(M)/πE_a(M) = 9` (Lemma A.2 with `h = e = 1`, the explicit point
`Q = (π₁π₃, π₁π₃(π₁ + rπ₂))` and independence of the Kummer classes `(1,1,1)`, `(1,0,2)`). -/
structure DescentData (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H] where
  M : Type
  [instField : Field M]
  [instNF : NumberField M]
  [instAlg : Algebra K M]
  [instDec : DecidableEq M]
  [instGal : IsGalois K M]
  m : ℕ
  basis : Module.Basis (Fin m) K M
  ω : M
  hω : ω ^ 2 + ω + 1 = 0
  σ : M ≃ₐ[K] M
  hσω : σ ω = ω
  r : 𝓞 M
  C : 𝓞 M
  u₁ : 𝓞 M
  u₂ : 𝓞 M
  k : ℕ
  hr : r ≠ 0
  hC : C ≠ 0
  hCr : C ∣ r
  hrC : 2 * r ∣ C ^ k
  hu₁ : IsCoprime u₁ C
  hu₂ : IsCoprime u₂ C
  T : Finset (Ideal (𝓞 M))
  descent : ∀ π₁ π₂ : 𝓞 M, TripleOK r C u₁ u₂ T π₁ π₂ → ∀ ha : tripleA r π₁ π₂ ≠ 0,
    ExtraA K H M σ (tripleA r π₁ π₂) ∧
      Nat.card ((curveE (tripleA r π₁ π₂)).Point ⧸ (R4C.piHom (R2A.sigma hω ha)).range) = 9

attribute [instance] DescentData.instField DescentData.instNF DescentData.instAlg
  DescentData.instDec DescentData.instGal

/-- **Gap: the descent half of Lemma 3.3** (arXiv 2612.08971 §A.1, l.1688–1823: Lemma A.1 [Sch98,
Thm 2.3], [Fis03, Lemma 2.4]; Lemma A.2; the Selmer reduction by ray-class prime triples; the final
twist's Selmer count and explicit point). Every number field `K` and Galois `H/K` admit §A.1
descent data. No analytic input: the prime-triple theorem is supplied by `prime_triple`. -/
def Gap_A1_Descent : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H], Nonempty (DescentData K H)

/-- **`R4C.Gap_Lemma33_Selmer` from the descent half alone**: the prime triple is
`prime_triple` (proved). -/
theorem gap_Lemma33_Selmer_of_descent (g : Gap_A1_Descent) : R4C.Gap_Lemma33_Selmer := by
  intro K _ _ H _ _ _ _ _
  obtain ⟨D⟩ := g K H
  obtain ⟨π₁, π₂, h1, h2, h3, hc1, hc2, -, hT1, hT2, hT3, hd12, hd13, hd23⟩ :=
    prime_triple D.r D.C D.u₁ D.u₂ D.k D.hr D.hC D.hCr (dvd_trans (dvd_mul_left _ _) D.hrC)
      D.hu₁ D.hu₂ D.T
  have hok : TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂ :=
    ⟨h1, h2, h3, hc1, hc2, hT1, hT2, hT3, hd12, hd13, hd23⟩
  have ha := tripleA_ne_zero D.hr hok
  obtain ⟨hX, hS⟩ := D.descent π₁ π₂ hok ha
  exact ⟨⟨D.M, D.m, D.basis, D.ω, D.hω, DescentData.σ D, D.hσω, tripleA D.r π₁ π₂, ha,
    RingOfIntegers.isIntegral_coe _, hX, hS⟩⟩

end R7C
end H10NumberFields

#print axioms H10NumberFields.R7C.tripleA_ne_zero
#print axioms H10NumberFields.R7C.gap_Lemma33_Selmer_of_descent
