import Mathproof.H10NumberFields.R2DProp313
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.RingTheory.DedekindDomain.Ideal.Basic
import Mathlib.RingTheory.Ideal.Norm.AbsNorm

/-!
# `R2D.Gap_KMM20` decomposed along the architecture of [KMMSY]

[KMMSY] W. Kai, M. Mimura, A. Munemasa, S. Seki, K. Yoshino, *Constellations in prime elements
of number fields*, arXiv 2012.15669v2 (local copy:
arXiv 2012.15669v2 (PDF); page numbers below are
the printed page numbers of that PDF).

`R2D.Gap_KMM20` is [KMMSY, Thm 1.4] without the "no associate pairs" clause. The paper proves
Thm 1.4 as follows (Remark 8.30, §7.5, §8.4):

* **Thm 2.11 (= Cor 8.29)**: a set `A` of prime elements of positive relative upper `β`-density
  meets some NL-compatible `O_K^×`-fundamental domain `D` in a set of positive relative density
  in `P_K ∩ D` (geometry of numbers, §8). Here `Gap_KMM_Thm211`.
* **Cor 2.10** (infinitary, inside `D`) follows from **Thm 2.8 (= Thm 7.11)** (finitary,
  inside `D`); `Gap_KMM_Thm28`. The deduction (p. 85) is proved here: `gap_KMM20_of`.
* **Thm 2.8** is proved in §7.5 (pp. 83–84) from
  - **Thm 5.4** (relative multidimensional Szemerédi theorem, p. 38, with the
    `(ρ, N, S)`-linear forms condition, Def 5.3, pp. 37–38): `Gap_KMM_RMST`;
  - the W-tricked pseudorandom majorant `λ̃ = φ_K(W) W^{-n} (λ ∘ Aff_{W,b})` of Def 7.3 with
    Thm 7.5 (pseudorandomness), Lemma 7.9 (exceptional set) and Prop 7.10 (weighted density),
    packaged as `Gap_KMM_Majorant`.
  The §7.5 deduction, including the reduction to standard shapes (Setting 7.1), is **proved**
  here: `gap_KMM_Thm28_of`.
* The majorant comes (§7.2–§7.4) from the **Goldston–Yıldırım type asymptotic formula** in the
  form of **Thm 7.4** (pp. 76–77; = Thm 6.2, p. 48): `Gap_KMM_GY`, and the prime-element count
  in boxes **Prop 7.8** (p. 80, Landau prime ideal theorem + NL-compatibility):
  `Gap_KMM_PrimeCount`. The remaining §7.2–§7.4 argument is the named implication
  `Gap_KMM_Sec7 : Gap_KMM_GY → Gap_KMM_PrimeCount → Gap_KMM_Majorant`.

Faithfulness conventions (each makes the sub-gap weaker than, or equivalent to, the paper):
* the integral basis is Mathlib's `RingOfIntegers.basis K` (NL-compatibility does not depend on
  the basis, p. 11; Thm 1.4 holds for every integral basis);
* the main parameter `M` is a natural number (`O_K(β, M) = O_K(β, ⌊M⌋)`);
* Thm 5.4 is stated for `Z = O_K` with that basis (the paper allows any free `ℤ`-module);
* the standard shape `S = {s₁, …, s_r, s_{r+1} = 0}` is given by an enumeration
  `s : Fin (r+1) → O_K` with `s (last r) = 0` (`IsStdEnum`);
* "interval of length `≥ N`" in Def 5.3 is read as `Ico c (c + L)` with `N ≤ L` (the stronger
  reading, so the hypothesis of Thm 5.4 is stronger and the statement weaker);
* in Thm 7.4 the constant `κ_K` of Thm 3.19 is existentially quantified (per field `K`), and the
  constants `c^{(1)}, c^{(2)}` may depend on the linear maps `ψ` (the paper: only on `χ, m, n`
  resp. `χ, m, t, K`); they are quantified before `w, W, b, R, B`, so the inequality is not
  automatic;
* Prop 7.8's `liminf ≥ C/((n+1)h) > 0` is weakened to "eventually `≥ c M^n / log M`".
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields
namespace R7B

open NumberField MeasureTheory
open scoped Classical

section defs

variable (K : Type) [Field K] [NumberField K]

/-- Coordinates in Mathlib's integral basis. -/
def coord (x : 𝓞 K) (i : Module.Free.ChooseBasisIndex ℤ (𝓞 K)) : ℤ :=
  (RingOfIntegers.basis K).repr x i

/-- `O_K(β, M)` of Def 2.2 (p. 7), as a set. -/
def boxSet (M : ℕ) : Set (𝓞 K) := {x | ∀ i, |coord K x i| ≤ (M : ℤ)}

/-- `O_K(β, N)` of Def 2.2, as a finset. -/
def boxFin (N : ℕ) : Finset (𝓞 K) :=
  (Fintype.piFinset fun _ : Module.Free.ChooseBasisIndex ℤ (𝓞 K) =>
    Finset.Icc (-(N : ℤ)) N).image (RingOfIntegers.basis K).equivFun.symm

/-- The `β`-length `‖α‖_β` (Def 2.2). -/
def lengthB (x : 𝓞 K) : ℕ := Finset.univ.sup fun i => (coord K x i).natAbs

/-- `E(f | O_K(β, N))`. -/
def boxExp (N : ℕ) (f : 𝓞 K → ℝ) : ℝ := (∑ x ∈ boxFin K N, f x) / (boxFin K N).card

/-- The prime elements `P_K`. -/
def primeSet : Set (𝓞 K) := {x | Prime x}

/-- `A` contains an `S`-constellation `α + kS`, `k` a positive integer (p. 1). -/
def HasConstellation (A : Set (𝓞 K)) (S : Finset (𝓞 K)) : Prop :=
  ∃ (α : 𝓞 K) (k : ℕ), 0 < k ∧ ∀ s ∈ S, α + (k : 𝓞 K) * s ∈ A

/-- `O_K^×`-fundamental domain (Def 2.6, p. 11): `O_K \ {0} = ⨆_{ε ∈ O_K^×} ε D` (disjoint). -/
def IsUnitFundDomain (D : Set (𝓞 K)) : Prop :=
  (0 : 𝓞 K) ∉ D ∧ ∀ x : 𝓞 K, x ≠ 0 → ∃! d, d ∈ D ∧ Associated d x

/-- NL-compatibility (Def 2.7, p. 11): `C ‖α‖_β^n ≤ N(α)` on `D`. -/
def IsNLCompatible (D : Set (𝓞 K)) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ α ∈ D,
    C * (lengthB K α : ℝ) ^ Module.finrank ℚ K ≤ ((Algebra.norm ℤ α).natAbs : ℝ)

/-- Positive relative upper `β`-density of `A` in `X` (Def 2.9(2), p. 12):
`limsup_M #(A ∩ O_K(β,M)) / #(X ∩ O_K(β,M)) > 0`. -/
def RelDensityPos (X A : Set (𝓞 K)) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∀ M₀ : ℕ, ∃ M : ℕ, M₀ ≤ M ∧
    c * ((X ∩ boxSet K M).ncard : ℝ) ≤ ((A ∩ boxSet K M).ncard : ℝ)

/-- A standard shape (Def 2.3, p. 8: `0 ∈ S`, `S = -S`, `S` generates `O_K`) enumerated as
`S = {s₁, …, s_r, s_{r+1} = 0}` (Setting 5.1, p. 37). -/
structure IsStdEnum {r : ℕ} (s : Fin (r + 1) → 𝓞 K) : Prop where
  last : s (Fin.last r) = 0
  inj : Function.Injective s
  neg : ∀ i, ∃ j, s j = -s i
  span : Submodule.span ℤ (Set.range s) = ⊤

/-- Coefficient of `a_i` in `ψ_S^{(ω)}` for the face `j` ((5.1), (5.2), p. 37). -/
def coef {r : ℕ} (s : Fin (r + 1) → 𝓞 K) (j i : Fin (r + 1)) : 𝓞 K :=
  if i = Fin.last r then s j else s i - s j

/-- `ψ_S^{(ω)}(a^{(0)}, a^{(1)})` ((5.1), (5.2)): for `j ≤ r`,
`∑_{i ∈ [r] \ {j}} (s_i - s_j) a_i^{(ω_i)} + s_j a_{r+1}^{(ω_{r+1})}`; for `j = r + 1`,
`∑_{i ∈ [r]} s_i a_i^{(ω_i)}`. -/
def psi {r : ℕ} (s : Fin (r + 1) → 𝓞 K) (j : Fin (r + 1)) (ω : {i // i ≠ j} → Bool)
    (a₀ a₁ : Fin (r + 1) → ℤ) : 𝓞 K :=
  ∑ i : {i // i ≠ j}, coef K s j i * (((if ω i then a₁ i else a₀ i) : ℤ) : 𝓞 K)

/-- The `(r+1)`-fold product of intervals `∏ [c_i, c_i + L_i)`. -/
def intervalBox {r : ℕ} (c : Fin (r + 1) → ℤ) (L : Fin (r + 1) → ℕ) :
    Finset (Fin (r + 1) → ℤ) :=
  Fintype.piFinset fun i => Finset.Ico (c i) (c i + L i)

/-- **The `(ρ, N, S)`-linear forms condition** (Def 5.3, pp. 37–38, (5.3)): for every product
`B ⊆ ℤ^{r+1}` of intervals of lengths `≥ N` and every `(n_ω) ∈ {0,1}^{⨆_j {0,1}^{e_j}}`,
`|E(∏_j ∏_{ω ∈ {0,1}^{e_j}} (λ ∘ ψ_S^{(ω)})^{n_ω} | B × B) - 1| ≤ ρ`. -/
def LinFormsCond {r : ℕ} (s : Fin (r + 1) → 𝓞 K) (ρ : ℝ) (N : ℕ) (lam : 𝓞 K → ℝ) : Prop :=
  ∀ (c : Fin (r + 1) → ℤ) (L : Fin (r + 1) → ℕ), (∀ i, N ≤ L i) →
    ∀ e : (Σ j : Fin (r + 1), ({i // i ≠ j} → Bool)) → Bool,
      |(∑ p ∈ intervalBox c L ×ˢ intervalBox c L,
          ∏ j : Fin (r + 1), ∏ ω : ({i // i ≠ j} → Bool),
            (if e ⟨j, ω⟩ then lam (psi K s j ω p.1 p.2) else 1)) /
        ((intervalBox c L ×ˢ intervalBox c L).card : ℝ) - 1| ≤ ρ

/-- A cutoff `χ` as in Thm 6.2 / Setting 7.2: `C^∞`, `χ(0) = 1`, `0 ≤ χ ≤ 1`,
`supp χ ⊆ [-1, 1]`. -/
def SmoothCutoff (χ : ℝ → ℝ) : Prop :=
  ContDiff ℝ ((⊤ : ℕ∞) : WithTop ℕ∞) χ ∧ χ 0 = 1 ∧ (∀ x, 0 ≤ χ x ∧ χ x ≤ 1) ∧
    Function.support χ ⊆ Set.Icc (-1) 1

/-- `c_χ = ∫_0^∞ χ'(x)² dx` ((6.2)). -/
def cChi (χ : ℝ → ℝ) : ℝ := ∫ x in Set.Ioi (0 : ℝ), (deriv χ x) ^ 2

/-- The Möbius function `μ_K` on nonzero ideals (Def 3.10, p. 22); `0` at the zero ideal. -/
def muK (b : Ideal (𝓞 K)) : ℤ :=
  if b = ⊥ then 0 else
    if (UniqueFactorizationMonoid.normalizedFactors b).Nodup then
      (-1) ^ Multiset.card (UniqueFactorizationMonoid.normalizedFactors b) else 0

/-- The `(R, χ)`-von Mangoldt function (Def 6.1, (6.1), p. 47):
`Λ_{R,χ}(α) = log R · ∑_{b | αO_K} μ_K(b) χ(log N(b) / log R)`. -/
def vonMangoldtR (χ : ℝ → ℝ) (R : ℝ) (α : 𝓞 K) : ℝ :=
  Real.log R * ∑ᶠ b : Ideal (𝓞 K),
    if b ∣ Ideal.span {α} then (muK K b : ℝ) * χ (Real.log (Ideal.absNorm b) / Real.log R)
    else 0

/-- The totient `φ_K(W) = #(O_K / W O_K)^×` (Def 3.8, p. 22). -/
def totientK (W : ℕ) : ℕ := Nat.card ((𝓞 K ⧸ Ideal.span {(W : 𝓞 K)})ˣ)

/-- Condition (6.3) of Thm 6.2: all `coker ψ_j` finite, and `ker ψ_j ⊆ ker ψ_i ⇒ i = j`. -/
def Cond63 {m t : ℕ} (ψ : Fin m → ((Fin t → ℤ) →+ 𝓞 K)) : Prop :=
  (∀ j, Finite (𝓞 K ⧸ (ψ j).range)) ∧ ∀ i j, (ψ j).ker ≤ (ψ i).ker → i = j

end defs

/-! ## The sub-gaps -/

/-- **[KMMSY, Thm 2.11 = Cor 8.29]** (p. 15; proof §8.4, via Thm 8.28 and Prop 8.17): if
`A ⊆ P_K` has positive relative upper `β`-density in `P_K`, there is an NL-compatible
`O_K^×`-fundamental domain `D` with `d̄_{P_K ∩ D, β}(A ∩ D) > 0`. -/
def Gap_KMM_Thm211 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (A : Set (𝓞 K)), A ⊆ primeSet K →
    R2D.PosRelUpperDensity K A → ∃ D : Set (𝓞 K), IsUnitFundDomain K D ∧ IsNLCompatible K D ∧
      RelDensityPos K (primeSet K ∩ D) (A ∩ D)

/-- **[KMMSY, Thm 2.8 = Thm 7.11]** (pp. 11–12, first assertion; proof pp. 83–84): for an
NL-compatible `O_K^×`-fundamental domain `D`, `δ > 0` and a finite `S ⊆ O_K` there is `M₀` such
that every `A ⊆ P_K ∩ D ∩ O_K(β, M)`, `M ≥ M₀`, with `#A ≥ δ #(P_K ∩ D ∩ O_K(β, M))` contains an
`S`-constellation. -/
def Gap_KMM_Thm28 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Set (𝓞 K)), IsUnitFundDomain K D →
    IsNLCompatible K D → ∀ δ : ℝ, 0 < δ → ∀ S : Finset (𝓞 K), ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
      ∀ A : Set (𝓞 K), A ⊆ primeSet K ∩ D ∩ boxSet K M →
        δ * ((primeSet K ∩ D ∩ boxSet K M).ncard : ℝ) ≤ (A.ncard : ℝ) → HasConstellation K A S

/-- **[KMMSY, Thm 5.4]** (relative multidimensional Szemerédi theorem, p. 38), for
`Z = O_K` with the basis `RingOfIntegers.basis K`: for every standard shape and `δ > 0` there
are `γ, ρ > 0` such that, for every `N ≥ 1`, every `(ρ, N, S)`-pseudorandom measure `λ ≥ 0` and
every `B ⊆ O_K(β, N)` with (i) `E(1_B λ | O_K(β,N)) ≥ δ` and (ii) `E(1_B λ^{r+1} | O_K(β,N)) ≤ γN`,
`B` contains an `S`-constellation. Purely combinatorial (relative hypergraph removal,
[CFZ15, Thm 2.12]). -/
def Gap_KMM_RMST : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (r : ℕ) (s : Fin (r + 1) → 𝓞 K), IsStdEnum K s →
    ∀ δ : ℝ, 0 < δ → ∃ γ : ℝ, 0 < γ ∧ ∃ ρ : ℝ, 0 < ρ ∧
      ∀ N : ℕ, 0 < N → ∀ lam : 𝓞 K → ℝ, (∀ x, 0 ≤ lam x) → LinFormsCond K s ρ N lam →
        ∀ B : Finset (𝓞 K), B ⊆ boxFin K N →
          δ ≤ boxExp K N (fun x => if x ∈ B then lam x else 0) →
          boxExp K N (fun x => if x ∈ B then lam x ^ (r + 1) else 0) ≤ γ * N →
          HasConstellation K (↑B) (Finset.univ.image s)

/-- **The W-tricked pseudorandom majorant** ([KMMSY] Setting 7.2, Def 7.3, Thm 7.5 (p. 77),
Lemma 7.9 (p. 81), Prop 7.10 (pp. 81–83), and the three bullet points of the proof of Thm 7.11
(p. 84)): for an NL-compatible fundamental domain `D`, a standard shape and `δ > 0` there is
`δ' > 0` (`δ̃ = u_{DS} δ`) such that for all `ρ, γ > 0`, for `M` large, every
`A ⊆ P_K ∩ D ∩ O_K(β, M)` of relative size `≥ δ` yields `W ≥ 1`, `N ≥ 1`, `b`, a
`(ρ, N, S)`-pseudorandom `λ̃ ≥ 0` and `B ⊆ O_K(β, N)` with `W B + b ⊆ A`
(`B = Aff_{W,b}^{-1}(A \ T) ∩ O_K(β, N)`), weighted density `≥ δ'` and smallness `≤ γN`. -/
def Gap_KMM_Majorant : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Set (𝓞 K)), IsUnitFundDomain K D →
    IsNLCompatible K D → ∀ (r : ℕ) (s : Fin (r + 1) → 𝓞 K), IsStdEnum K s →
    ∀ δ : ℝ, 0 < δ → ∃ δ' : ℝ, 0 < δ' ∧ ∀ ρ : ℝ, 0 < ρ → ∀ γ : ℝ, 0 < γ →
      ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M → ∀ A : Set (𝓞 K), A ⊆ primeSet K ∩ D ∩ boxSet K M →
        δ * ((primeSet K ∩ D ∩ boxSet K M).ncard : ℝ) ≤ (A.ncard : ℝ) →
        ∃ (W N : ℕ) (b : 𝓞 K) (lam : 𝓞 K → ℝ) (B : Finset (𝓞 K)), 0 < W ∧ 0 < N ∧
          (∀ x, 0 ≤ lam x) ∧ LinFormsCond K s ρ N lam ∧ B ⊆ boxFin K N ∧
          (∀ x ∈ B, (W : 𝓞 K) * x + b ∈ A) ∧
          δ' ≤ boxExp K N (fun x => if x ∈ B then lam x else 0) ∧
          boxExp K N (fun x => if x ∈ B then lam x ^ (r + 1) else 0) ≤ γ * N

/-- **[KMMSY, Thm 7.4]** (pp. 76–77; the Goldston–Yıldırım type asymptotic formula, Thm 6.2,
p. 48, rewritten): there is `κ = κ_K > 0` (Thm 3.19) such that for every cutoff `χ` and
homomorphisms `ψ₁, …, ψ_m : ℤ^t → O_K` with (6.3) there are `w₀, R₀, F₀, c₁, c₂ > 0` with
`|(φ_K(W) κ / (W^n c_χ log R))^m · E(∏_j Λ_{R,χ}(Wψ_j(x) + b_j)² | x ∈ B) - 1|
  ≤ c₁/(w log w) + c₂ log w / √(log R)`
whenever `w ≥ w₀`, the prime factors of `W` are exactly the primes `≤ w`, all `b_j` are prime
to `W`, `R ≥ R₀`, `log w ≤ F₀ √(log R)`, and `B` is a product of intervals of lengths
`≥ R^{4m+1}`. -/
def Gap_KMM_GY : Prop :=
  ∀ (K : Type) [Field K] [NumberField K], ∃ κ : ℝ, 0 < κ ∧
    ∀ χ : ℝ → ℝ, SmoothCutoff χ → ∀ m t : ℕ, 0 < m → 0 < t →
    ∀ ψ : Fin m → ((Fin t → ℤ) →+ 𝓞 K), Cond63 K ψ →
    ∃ w₀ R₀ F₀ c₁ c₂ : ℝ, 0 < w₀ ∧ 0 < R₀ ∧ 0 < F₀ ∧ 0 < c₁ ∧ 0 < c₂ ∧
      ∀ (w : ℝ) (W : ℕ), w₀ ≤ w → 0 < W → (∀ p : ℕ, p.Prime → (p ∣ W ↔ (p : ℝ) ≤ w)) →
      ∀ b : Fin m → 𝓞 K, (∀ j, IsCoprime (b j) (W : 𝓞 K)) →
      ∀ R : ℝ, R₀ ≤ R → Real.log w ≤ F₀ * Real.sqrt (Real.log R) →
      ∀ (c : Fin t → ℤ) (L : Fin t → ℕ), (∀ i, R ^ (4 * m + 1) ≤ (L i : ℝ)) →
        |((totientK K W : ℝ) * κ /
              ((W : ℝ) ^ Module.finrank ℚ K * cChi χ * Real.log R)) ^ m *
            ((∑ x ∈ Fintype.piFinset (fun i => Finset.Ico (c i) (c i + L i)),
                ∏ j, vonMangoldtR K χ R ((W : 𝓞 K) * ψ j x + b j) ^ 2) /
              ((Fintype.piFinset (fun i => Finset.Ico (c i) (c i + L i))).card : ℝ)) - 1|
          ≤ c₁ / (w * Real.log w) + c₂ * Real.log w / Real.sqrt (Real.log R)

/-- **[KMMSY, Prop 7.8]** (p. 80; Landau's prime ideal theorem, Thm 3.21(1), through Lemma 7.6
and NL-compatibility), weakened from `liminf ≥ C/((n+1)h)` to an eventual lower bound:
`#(P_K ∩ D ∩ O_K(β, M)) ≥ c M^n / log M` for large `M`. -/
def Gap_KMM_PrimeCount : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Set (𝓞 K)), IsUnitFundDomain K D →
    IsNLCompatible K D → ∃ c : ℝ, 0 < c ∧ ∃ M₀ : ℕ, ∀ M : ℕ, M₀ ≤ M →
      c * (M : ℝ) ^ Module.finrank ℚ K / Real.log M ≤
        ((primeSet K ∩ D ∩ boxSet K M).ncard : ℝ)

/-- **[KMMSY, §7.2–§7.4]** as a named implication: Thm 7.5 (pseudorandomness of `λ̃`, from
Thm 7.4 and Lemma 5.8), Lemma 7.9 (exceptional set `T = A ∩ O_K(R)`, with Prop 3.20 and
Prop 3.25), Prop 7.10 (pigeonhole choice of `b` and the weighted density, from Prop 7.8), and the
smallness estimate of p. 84, give the majorant. -/
def Gap_KMM_Sec7 : Prop := Gap_KMM_GY → Gap_KMM_PrimeCount → Gap_KMM_Majorant

/-! ## Glue (proved) -/

section glue

variable (K : Type) [Field K] [NumberField K]

/-- A finite `S` with `0 ∈ S`, `S = -S`, spanning `O_K`, has a standard enumeration. -/
theorem exists_stdEnum (S : Finset (𝓞 K)) (h0 : (0 : 𝓞 K) ∈ S) (hneg : ∀ x ∈ S, -x ∈ S)
    (hspan : Submodule.span ℤ (S : Set (𝓞 K)) = ⊤) :
    ∃ (r : ℕ) (s : Fin (r + 1) → 𝓞 K), IsStdEnum K s ∧ Finset.univ.image s = S := by
  set T := S.erase 0 with hT
  let e : Fin T.card ≃ T := T.equivFin.symm
  let s : Fin (T.card + 1) → 𝓞 K := fun i =>
    if h : (i : ℕ) < T.card then (e ⟨i, h⟩ : 𝓞 K) else 0
  have he0 : ∀ i, (e i : 𝓞 K) ≠ 0 := fun i => (Finset.mem_erase.mp (e i).2).1
  have heS : ∀ i, (e i : 𝓞 K) ∈ S := fun i => (Finset.mem_erase.mp (e i).2).2
  have himg : Finset.univ.image s = S := by
    ext x
    simp only [Finset.mem_image, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨i, rfl⟩
      by_cases h : (i : ℕ) < T.card
      · simp only [s, dif_pos h]; exact heS _
      · simp only [s, dif_neg h]; exact h0
    · intro hx
      by_cases hx0 : x = 0
      · refine ⟨Fin.last _, ?_⟩
        simp [s, hx0]
      · have hxT : x ∈ T := Finset.mem_erase.mpr ⟨hx0, hx⟩
        refine ⟨Fin.castSucc (e.symm ⟨x, hxT⟩), ?_⟩
        have hlt : ((Fin.castSucc (e.symm ⟨x, hxT⟩) : Fin (T.card + 1)) : ℕ) < T.card := by
          simp
        simp only [s, dif_pos hlt]
        have : (⟨((Fin.castSucc (e.symm ⟨x, hxT⟩) : Fin (T.card + 1)) : ℕ), hlt⟩ : Fin T.card) =
            e.symm ⟨x, hxT⟩ := Fin.ext (by simp)
        rw [this, Equiv.apply_symm_apply]
  have hinj : Function.Injective s := by
    intro i j hij
    by_cases hi : (i : ℕ) < T.card <;> by_cases hj : (j : ℕ) < T.card
    · simp only [s, dif_pos hi, dif_pos hj] at hij
      have h := e.injective (Subtype.ext hij)
      exact Fin.ext (Fin.mk.inj_iff.mp h)
    · simp only [s, dif_pos hi, dif_neg hj] at hij
      exact absurd hij (he0 _)
    · simp only [s, dif_neg hi, dif_pos hj] at hij
      exact absurd hij.symm (he0 _)
    · exact Fin.ext (by have := i.is_lt; have := j.is_lt; omega)
  refine ⟨T.card, s, ⟨?_, hinj, ?_, ?_⟩, himg⟩
  · simp [s]
  · intro i
    have hi : s i ∈ S := by rw [← himg]; exact Finset.mem_image_of_mem s (Finset.mem_univ i)
    have hmem : -s i ∈ Finset.univ.image s := by rw [himg]; exact hneg _ hi
    obtain ⟨j, -, hj⟩ := Finset.mem_image.mp hmem
    exact ⟨j, hj⟩
  · have hr : Set.range s = (S : Set (𝓞 K)) := by
      rw [← himg, Finset.coe_image, Finset.coe_univ, Set.image_univ]
    rw [hr]; exact hspan

end glue

/-- **Theorem 2.8 from Theorem 5.4 and the majorant** (the proof of Thm 7.11, §7.5, pp. 83–84,
with the reduction to standard shapes of Setting 7.1: `S ⊆ S ∪ -S ∪ {0} ∪ β ∪ -β`). -/
theorem gap_KMM_Thm28_of (gR : Gap_KMM_RMST) (gM : Gap_KMM_Majorant) : Gap_KMM_Thm28 := by
  intro K _ _ D hD hNL δ hδ S
  set Bv : Finset (𝓞 K) := Finset.univ.image (RingOfIntegers.basis K) with hBv
  set S' : Finset (𝓞 K) := (S ∪ S.image Neg.neg) ∪ (Bv ∪ Bv.image Neg.neg) ∪ {0} with hS'
  have h0 : (0 : 𝓞 K) ∈ S' := by simp [hS']
  have hneg : ∀ x ∈ S', -x ∈ S' := by
    intro x hx
    simp only [hS', Finset.mem_union, Finset.mem_image, Finset.mem_singleton] at hx ⊢
    rcases hx with ((hx | ⟨y, hy, rfl⟩) | (hx | ⟨y, hy, rfl⟩)) | rfl
    · exact Or.inl (Or.inl (Or.inr ⟨x, hx, rfl⟩))
    · exact Or.inl (Or.inl (Or.inl (by simpa using hy)))
    · exact Or.inl (Or.inr (Or.inr ⟨x, hx, rfl⟩))
    · exact Or.inl (Or.inr (Or.inl (by simpa using hy)))
    · exact Or.inr (by simp)
  have hspan : Submodule.span ℤ (S' : Set (𝓞 K)) = ⊤ := by
    apply eq_top_iff.mpr
    rw [← (RingOfIntegers.basis K).span_eq]
    apply Submodule.span_mono
    rintro _ ⟨i, rfl⟩
    simp [hS', hBv]
  obtain ⟨r, s, hs, himg⟩ := exists_stdEnum K S' h0 hneg hspan
  obtain ⟨δ', hδ', hM⟩ := gM K D hD hNL r s hs δ hδ
  obtain ⟨γ, hγ, ρ, hρ, hR⟩ := gR K r s hs δ' hδ'
  obtain ⟨M₀, hM₀⟩ := hM ρ hρ γ hγ
  refine ⟨M₀, fun M hM A hA hdens => ?_⟩
  obtain ⟨W, N, b, lam, B, hW, hN, hlam, hlin, hB, hBA, hden, hsmall⟩ := hM₀ M hM A hA hdens
  obtain ⟨α, k, hk, hc⟩ := hR N hN lam hlam hlin B hB hden hsmall
  refine ⟨(W : 𝓞 K) * α + b, W * k, Nat.mul_pos hW hk, fun x hx => ?_⟩
  have hx' : x ∈ Finset.univ.image s := by
    rw [himg]; simp [hS', hx]
  have hmem := hBA _ (Finset.mem_coe.mp (hc x hx'))
  have e : (W : 𝓞 K) * (α + (k : 𝓞 K) * x) + b =
      (W : 𝓞 K) * α + b + ((W * k : ℕ) : 𝓞 K) * x := by
    push_cast; ring
  rw [← e]; exact hmem

/-- **Theorem 1.4 (`R2D.Gap_KMM20`) from Theorems 2.11 and 2.8** (Remark 8.30; the proof of
Cor 2.10 from Thm 7.11, p. 85). -/
theorem gap_KMM20_of (g211 : Gap_KMM_Thm211) (g28 : Gap_KMM_Thm28) : R2D.Gap_KMM20 := by
  intro K _ _ P hP hdens B
  obtain ⟨D, hD, hNL, c, hc, hfreq⟩ := g211 K P (fun x hx => hP x hx) hdens
  obtain ⟨M₀, hM₀⟩ := g28 K D hD hNL c hc B
  obtain ⟨M, hM, hineq⟩ := hfreq M₀
  have hA : P ∩ D ∩ boxSet K M ⊆ primeSet K ∩ D ∩ boxSet K M := by
    rintro x ⟨⟨hxP, hxD⟩, hxB⟩
    exact ⟨⟨hP x hxP, hxD⟩, hxB⟩
  obtain ⟨α, k, hk, hcon⟩ := hM₀ M hM (P ∩ D ∩ boxSet K M) hA hineq
  exact ⟨α, k, hk, fun b hb => (hcon b hb).1.1⟩

/-- `Gap_KMM_Majorant` from its sources. -/
theorem gap_KMM_Majorant_of (g7 : Gap_KMM_Sec7) (gGY : Gap_KMM_GY)
    (gPC : Gap_KMM_PrimeCount) : Gap_KMM_Majorant := g7 gGY gPC

/-- **`R2D.Gap_KMM20` from the architecture of [KMMSY]**: Thm 2.11 (geometry of numbers),
Thm 5.4 (combinatorics), Thm 7.4 (Goldston–Yıldırım), Prop 7.8 (prime ideal theorem) and the
§7.2–§7.4 analytic glue. -/
theorem gap_KMM20_of_sources (g211 : Gap_KMM_Thm211) (gR : Gap_KMM_RMST) (gGY : Gap_KMM_GY)
    (gPC : Gap_KMM_PrimeCount) (g7 : Gap_KMM_Sec7) : R2D.Gap_KMM20 :=
  gap_KMM20_of g211 (gap_KMM_Thm28_of gR (gap_KMM_Majorant_of g7 gGY gPC))

/-! ## Non-vacuity checks -/

section sanity

variable (K : Type) [Field K] [NumberField K]

theorem zero_mem_boxFin (N : ℕ) : (0 : 𝓞 K) ∈ boxFin K N := by
  unfold boxFin
  refine Finset.mem_image.mpr ⟨0, ?_, by simp⟩
  rw [Fintype.mem_piFinset]
  intro i
  simp

/-- The constant measure `1` is `(ρ, N, S)`-pseudorandom for every `ρ ≥ 0`, `N ≥ 1`: the
hypothesis of Thm 5.4 is inhabited. -/
theorem linFormsCond_one {r : ℕ} (s : Fin (r + 1) → 𝓞 K) {ρ : ℝ} {N : ℕ} (hN : 0 < N)
    (hρ : 0 ≤ ρ) : LinFormsCond K s ρ N (fun _ => 1) := by
  intro c L hL e
  have h1 : (intervalBox c L).Nonempty := by
    unfold intervalBox
    rw [Fintype.piFinset_nonempty]
    intro i
    rw [Finset.nonempty_Ico]
    have := hL i
    omega
  have hc : ((intervalBox c L ×ˢ intervalBox c L).card : ℝ) ≠ 0 := by
    exact_mod_cast (Finset.card_pos.mpr (h1.product h1)).ne'
  simp only [ite_self, Finset.prod_const_one, Finset.sum_const, nsmul_eq_mul, mul_one]
  rw [div_self hc, sub_self, abs_zero]
  exact hρ

theorem boxExp_one_box (N : ℕ) :
    boxExp K N (fun x => if x ∈ boxFin K N then (1 : ℝ) else 0) = 1 := by
  unfold boxExp
  rw [Finset.sum_congr rfl (fun x hx => if_pos hx), Finset.sum_const, nsmul_eq_mul, mul_one]
  have : ((boxFin K N).card : ℝ) ≠ 0 := by
    exact_mod_cast (Finset.card_pos.mpr ⟨0, zero_mem_boxFin K N⟩).ne'
  exact div_self this

/-- All hypotheses of `Gap_KMM_RMST` hold together (`λ = 1`, `B = O_K(β, N)`, `δ ≤ 1`,
`γN ≥ 1`), so its conclusion is genuinely demanded. -/
theorem rmst_hyps_inhabited {r : ℕ} (s : Fin (r + 1) → 𝓞 K) {N : ℕ} (hN : 0 < N)
    {δ γ ρ : ℝ} (hδ : δ ≤ 1) (hγ : 1 ≤ γ * N) (hρ : 0 ≤ ρ) :
    LinFormsCond K s ρ N (fun _ => 1) ∧
      δ ≤ boxExp K N (fun x => if x ∈ boxFin K N then (1 : ℝ) else 0) ∧
      boxExp K N (fun x => if x ∈ boxFin K N then (1 : ℝ) ^ (r + 1) else 0) ≤ γ * N := by
  refine ⟨linFormsCond_one K s hN hρ, by rw [boxExp_one_box]; exact hδ, ?_⟩
  simp only [one_pow]
  rw [boxExp_one_box]; exact hγ

/-- The conclusion `HasConstellation` is not automatic: it fails for `A = ∅`, `S ≠ ∅`. -/
theorem not_hasConstellation_empty : ¬ HasConstellation K ∅ {0} :=
  fun ⟨_, _, _, h⟩ => h 0 (Finset.mem_singleton_self 0)

/-- `IsUnitFundDomain` is not trivially true: `∅` is not a fundamental domain. -/
theorem not_isUnitFundDomain_empty : ¬ IsUnitFundDomain K ∅ := by
  rintro ⟨-, h⟩
  obtain ⟨d, ⟨hd, -⟩, -⟩ := h 1 one_ne_zero
  exact hd

/-- The cutoff hypothesis of `Gap_KMM_GY` is inhabited (a `C^∞` bump function). -/
theorem smoothCutoff_exists : ∃ χ : ℝ → ℝ, SmoothCutoff χ := by
  let f : ContDiffBump (0 : ℝ) := ⟨1 / 2, 1, by norm_num, by norm_num⟩
  refine ⟨f, f.contDiff, ?_, fun x => ⟨f.nonneg, f.le_one⟩, ?_⟩
  · exact f.one_of_mem_closedBall (Metric.mem_closedBall_self (by norm_num [f]))
  · rw [f.support_eq]
    intro x hx
    have hx' : |x| < 1 := by simpa [f, Metric.mem_ball, Real.dist_eq] using hx
    have := abs_lt.mp hx'
    exact ⟨this.1.le, this.2.le⟩

end sanity

end R7B
end H10NumberFields

#print axioms H10NumberFields.R7B.exists_stdEnum
#print axioms H10NumberFields.R7B.gap_KMM_Thm28_of
#print axioms H10NumberFields.R7B.gap_KMM20_of
#print axioms H10NumberFields.R7B.gap_KMM20_of_sources
#print axioms H10NumberFields.R7B.rmst_hyps_inhabited
#print axioms H10NumberFields.R7B.smoothCutoff_exists
#print axioms H10NumberFields.R7B.not_isUnitFundDomain_empty
