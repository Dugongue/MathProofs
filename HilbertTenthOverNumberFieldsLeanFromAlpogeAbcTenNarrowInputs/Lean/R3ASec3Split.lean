import Mathproof.H10NumberFields.R3AShape

/-!
# `Gap_Sec3Setup'` split into one sub-gap per item

arXiv 2612.08971 (Bhargava–Burungale), §3.1–§3.4 and Appendix A.1. The composite gap
`Gap_Sec3Setup'` (K1-corrected form of `R2D.Gap_Sec3Setup`, see `R3AShape`) is reduced to:

| sub-gap | item | source |
|---|---|---|
| `Gap_Lemma33` | rank-one `O`-module on `y² = x³ + a²` with the valuation conditions at `w` | Lemma 3.3, §A.1 (Lemmas A.1, A.2), [ABHS26, Prop. 3.1] |
| `Gap_Sec31Coding` | `Λ = e_tors E(M)` and the graph of `+` on `Λ` are Diophantine over `K` | §3.1, l.1213–1218 (Weil restriction of the group law) |
| `Gap_Lemma36_one` | local congruences at `w ∤ 6aσ(a)` force `δ ∈ m_w` | Lemma 3.6(1) (formal groups, CM by `ℤ[ζ₃]`) |
| `Gap_Lemma36_two` | `λ = σ(a)/a` non-cube mod `w` and `δ ∈ m_w` give local congruences | Lemma 3.6(2) (Frobenius in `O`, formula (3.4)) |
| `Gap_FrobSplit` | `v ∤ disc f`: `v` splits completely in `H` iff `f` has a root mod `v` | Dedekind–Kummer + Galois (Neukirch I.8.3, I.9.4) |
| `Gap_Lemma38Cheb` | good totally positive prime elements have positive relative upper density | Lemma 3.8 proof: Chebotarev, unit adjustment, [KMM+20, Prop. 8.17] |
| `Gap_Def311` | Definition 3.11 bookkeeping: the core relation is Diophantine with Prop 3.13 (1)–(2) and the bounded witness converse | Def 3.11, Prop 3.13 proof, given Lemma 3.10, Lemma 3.6, `Gap_FrobSplit` |

Proved: `gap_Sec3Setup'_of_subgaps` (the assembly). The parts of Definition 3.11 that use
Rumely and Siegel (the admissibility shape) are proved in `R3AShape.strongAdm_dioph` and are
removed from the bookkeeping gap: `Gap_Def311` does not take Rumely or Siegel.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3A

open NumberField IsDedekindDomain

/-! ## Lemma 3.3: the rank-one data -/

/-- **Lemma 3.3 data** (arXiv 2612.08971 §3.1): a finite Galois extension `M/K` containing a
primitive cube root of unity `ω`, a `K`-automorphism `σ` of `M` fixing `ω` (the involution of
`M/K(ζ₃)`), an algebraic integer `a ≠ 0`, and on `E_a : y² = x³ + a²` a point `P₀` of infinite
order with `[ω]P₀ = Q₀`, such that `Λ := e·E(M) = O·P₀` for a positive integer `e` (the torsion
exponent): `E_a(M)/E_a(M)_tors` is free of rank one over `O = ℤ[ω]`. -/
structure RankOneData (K : Type) [Field K] [NumberField K] where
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
  a : M
  ha : a ≠ 0
  a_int : IsIntegral ℤ a
  P₀ : (curveE a).Point
  Q₀ : (curveE a).Point
  hQ₀ : ∃ (x y : M) (h : (curveE a).Nonsingular x y) (h' : (curveE a).Nonsingular (ω * x) y),
    P₀ = .some x y h ∧ Q₀ = .some (ω * x) y h'
  pt_injective : Function.Injective (eisPoint P₀ Q₀)
  e : ℕ
  e_pos : 0 < e
  rank_one : Set.range (fun P : (curveE a).Point => e • P) = Set.range (eisPoint P₀ Q₀)

attribute [instance] RankOneData.instField RankOneData.instNF RankOneData.instAlg
  RankOneData.instDec RankOneData.instGal

variable {K : Type} [Field K] [NumberField K]

namespace RankOneData

variable (D : RankOneData K)

/-- The valuation conditions of Lemma 3.3 at a place `w | p` of `M`, for a rational prime `p > 3`
unramified in `H` (§3.1: `p` splits completely in the normal closure of `L = HM · (narrow Hilbert
class field)`; only "unramified in `H`" is used, by the proof of Lemma 3.8):
`w(a) ≡ 1`, `w(σ(a)) ≡ 0 (mod 3)`. -/
def Extra (H : Type) [Field H] [Algebra K H] : Prop :=
  ∃ (p : ℕ) (w : HeightOneSpectrum (𝓞 D.M)), p.Prime ∧ 3 < p ∧ ((p : 𝓞 D.M) ∈ w.asIdeal) ∧
    ord D.M w D.a % 3 = 1 ∧ ord D.M w (D.σ D.a) % 3 = 0 ∧
    ∀ v : HeightOneSpectrum (𝓞 K), ((p : 𝓞 K) ∈ v.asIdeal) →
      ∀ P : Ideal (𝓞 H), P.IsPrime → P.LiesOver v.asIdeal → P.ramificationIdx (𝓞 K) = 1

/-- The §3.1 coding facts: `Λ` and the graph of its group law are Diophantine over `K` in the point
coding (`CurveData.Λ_dioph`, `CurveData.add_dioph`). -/
def Coding : Prop :=
  IsDiophantine K {c | ∃ n, pointCode D.basis (eisPoint D.P₀ D.Q₀ n) = c} ∧
  IsDiophantine K {c : Fin ((D.m + D.m + 1) + (D.m + D.m + 1) + (D.m + D.m + 1)) → K |
    ∃ n₁ n₂, c = Fin.append (Fin.append (pointCode D.basis (eisPoint D.P₀ D.Q₀ n₁))
      (pointCode D.basis (eisPoint D.P₀ D.Q₀ n₂))) (pointCode D.basis (eisPoint D.P₀ D.Q₀ (n₁ + n₂)))}

/-- The §3.1 curve data. -/
noncomputable def toCurveData (hc : D.Coding) : CurveData K where
  M := D.M
  m := D.m
  basis := D.basis
  ω := D.ω
  hω := D.hω
  a := D.a
  ha := D.ha
  P₀ := D.P₀
  Q₀ := D.Q₀
  hQ₀ := D.hQ₀
  pt_injective := D.pt_injective
  Λ_dioph := hc.1
  add_dioph := hc.2

/-- `[n]P₀`. -/
def pt (n : ℤ × ℤ) : (curveE D.a).Point := eisPoint D.P₀ D.Q₀ n

/-- `n = u + vω ∈ O ⊆ M`. -/
def eisM (n : ℤ × ℤ) : D.M := (n.1 : D.M) + (n.2 : D.M) * D.ω

end RankOneData

/-! ## Lemma 3.6: local congruences -/

section Local

variable {M : Type} [Field M] {a : M}

/-- `ξ = 1/x` (`0` at `0_E`); reduction to the identity at `w` is `w(ξ) > 0`. -/
noncomputable def xiF : (curveE a).Point → M
  | .zero => 0
  | .some x _ _ => x⁻¹

/-- The formal parameter `Z = -x/y` (`0` at `0_E`). -/
noncomputable def zF : (curveE a).Point → M
  | .zero => 0
  | .some x y _ => -x / y

end Local

/-- `(1, n₁, n₂)`: the indices of `P₀, P₁, P₂`. -/
def idx3 (n₁ n₂ : ℤ × ℤ) : Fin 3 → ℤ × ℤ := ![(1, 0), n₁, n₂]

/-- `λ` is not a cube in the residue field at `w` (`λ` a `w`-unit). -/
def NonCubeAt {M : Type} [Field M] [NumberField M] (w : HeightOneSpectrum (𝓞 M)) (l : M) : Prop :=
  ¬ ∃ z : M, 0 ≤ ord M w z ∧ R2D.InMax M w (z ^ 3 - l)

namespace RankOneData

variable (D : RankOneData K)

/-- `w ∤ 6 a σ(a)`. -/
def GoodAt (w : HeightOneSpectrum (𝓞 D.M)) : Prop :=
  ord D.M w 6 = 0 ∧ ord D.M w D.a = 0 ∧ ord D.M w (D.σ D.a) = 0

/-- `B_j = Z(U_j)/Z(U_0)` for `U_j = [c_j]P₀`. -/
noncomputable def Bq (c : Fin 3 → ℤ × ℤ) (j : Fin 3) : D.M :=
  zF (D.pt (c j)) / zF (D.pt (c 0))

/-- `C_j = Z(V_j^σ)/Z(V_0^σ) = σ(Z(V_j)/Z(V_0))` for `V_j = [d_j]P₀`. -/
noncomputable def Cq (d : Fin 3 → ℤ × ℤ) (j : Fin 3) : D.M :=
  D.σ (zF (D.pt (d j)) / zF (D.pt (d 0)))

/-- **Definition 3.5** (the local congruences at `w`): decompositions `[3]P_j = U_j + V_j` in `Λ`
(`j = 0, 1, 2`, `P₀` the generator, `U₀, V₀ ≠ 0_E`) with `U_j` and `V_j^σ` reducing to the
identity at `w`, `B_j - C_j ∈ m_w` (`j = 1, 2`) and `B₁² - B₂ ∈ m_w`. -/
def LocalCong (w : HeightOneSpectrum (𝓞 D.M)) (n₁ n₂ : ℤ × ℤ) : Prop :=
  ∃ c d : Fin 3 → ℤ × ℤ, (∀ j, c j + d j = (3 : ℤ) • idx3 n₁ n₂ j) ∧ c 0 ≠ 0 ∧ d 0 ≠ 0 ∧
    (∀ j, R2D.InMax D.M w (xiF (D.pt (c j))) ∧ R2D.InMax D.M w (D.σ (xiF (D.pt (d j))))) ∧
    R2D.InMax D.M w (D.Bq c 1 - D.Cq d 1) ∧ R2D.InMax D.M w (D.Bq c 2 - D.Cq d 2) ∧
    R2D.InMax D.M w (D.Bq c 1 ^ 2 - D.Bq c 2)

/-- The good primes of Lemma 3.8 for the enlarged set `S`: outside `S`, split completely in `H`
and in `M` (so in `HM`), with a place `w | v` of `M`, `w ∤ 6aσ(a)`, at which `λ = σ(a)/a` is a
non-cube. -/
def Good (H : Type) [Field H] [Algebra K H] (S : Finset (HeightOneSpectrum (𝓞 K)))
    (v : HeightOneSpectrum (𝓞 K)) : Prop :=
  v ∉ S ∧ SplitsCompletelyIn K H v ∧ SplitsCompletelyIn K D.M v ∧
    ∃ w : HeightOneSpectrum (𝓞 D.M), w.asIdeal.LiesOver v.asIdeal ∧ D.GoodAt w ∧
      NonCubeAt w (D.σ D.a / D.a)

end RankOneData

/-! ## The sub-gaps -/

/-- **Gap: Lemma 3.3** (arXiv 2612.08971 p. 17; construction §A.1, Lemmas A.1, A.2, the
prime-triple theorem [ABHS26, Prop. 3.1]): for every number field `K` and Galois `H/K` there are
rank-one data satisfying the valuation conditions at a place above a prime `p > 3` unramified
in `H`. -/
def Gap_Lemma33 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H], ∃ D : RankOneData K, D.Extra H

/-- **Gap: the §3.1 coding** (arXiv 2612.08971 p. 17, l.1213–1218): "As the image of a fixed
multiplication map, [`Λ`] is Diophantine over `K` in field coordinates … The curve, its group law
and its `K`-conjugations are then given by finite systems over `K`." Elementary (Weil restriction
of the Weierstrass addition formulas). -/
def Gap_Sec31Coding : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : RankOneData K), D.Coding

/-- **Gap: Lemma 3.6(1)** (arXiv 2612.08971 p. 18, formal groups): at `w ∤ 6aσ(a)`, the local
congruences force `δ = n₂ - n₁² ∈ m_w`. -/
def Gap_Lemma36_one : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : RankOneData K) (w : HeightOneSpectrum (𝓞 D.M))
    (n₁ n₂ : ℤ × ℤ), D.GoodAt w → D.LocalCong w n₁ n₂ → R2D.InMax D.M w (D.eisM (eisDelta n₁ n₂))

/-- **Gap: Lemma 3.6(2)** (arXiv 2612.08971 pp. 18–19, Frobenius in `O`, formula (3.4)): at
`w ∤ 6aσ(a)` where `λ = σ(a)/a` is a non-cube in the residue field, `δ ∈ m_w` implies the local
congruences. -/
def Gap_Lemma36_two : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : RankOneData K) (w : HeightOneSpectrum (𝓞 D.M))
    (n₁ n₂ : ℤ × ℤ), D.GoodAt w → NonCubeAt w (D.σ D.a / D.a) →
      R2D.InMax D.M w (D.eisM (eisDelta n₁ n₂)) → D.LocalCong w n₁ n₂

/-- **Gap: splitting via a monic polynomial** (used in the proof of Prop. 3.13, p. 21: "Since
`y ∈ K` and `f` is monic, `y` is integral at `v` and `f` has a root modulo `v`. The extension
`H/K` is Galois and `v` avoids the discriminant of `f`, so Frobenius is the identity"; Dedekind–
Kummer, Neukirch ANT I (8.3), (9.4)): `f` = monic minimal polynomial of a primitive integral
element of `H/K`, `S_f` = primes dividing its discriminant. -/
def Gap_FrobSplit : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H],
    ∃ (f : Polynomial (𝓞 K)) (Sf : Finset (HeightOneSpectrum (𝓞 K))), f.Monic ∧
      ∀ v, v ∉ Sf → (SplitsCompletelyIn K H v ↔ ∃ y : 𝓞 K, f.eval y ∈ v.asIdeal)

/-- **Gap: the Chebotarev half of Lemma 3.8** (arXiv 2612.08971 p. 19, proof of Lemma 3.8:
Chebotarev in the Galois closure of `L(λ^{1/3})/K`, the totally positive unit adjustment, and the
upper bound [KMM+20, Prop. 8.17]): for every finite `S`, the totally positive prime elements
whose prime is good have positive relative upper density. -/
def Gap_Lemma38Cheb : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (D : RankOneData K), D.Extra H →
    ∀ S : Finset (HeightOneSpectrum (𝓞 K)), R2D.PosRelUpperDensity K
      {π : 𝓞 K | Prime π ∧ R2D.IsTotPos K π ∧
        ∀ v : HeightOneSpectrum (𝓞 K), π ∈ v.asIdeal → D.Good H S v}

/-- **Gap: Definition 3.11 bookkeeping** (arXiv 2612.08971 pp. 20–21, Def. 3.11 and the proof of
Prop. 3.13), given Lemma 3.10, both halves of Lemma 3.6 and `Gap_FrobSplit`. Over any rank-one
data with the coding, for marks with `|Θ|` even there are an enlarged set `S ⊇ S₀` (primes below
the discriminant of `f`, ramified in `M`, dividing `N(6aσ(a))`, or below `S_c`), deeper poles
`b'`, and a relation `Cc` (the rows of Def. 3.11 with their `Gal(M/K)`-conjugates, `g = R(T)`,
and `f(y)`) such that
* `Cc` is Diophantine over `K` in the point coding (Lemma 3.10 over `M`, restriction of scalars);
* with the strong shape, every contact splits completely in `H` (`f(y) ∈ m_v`, `Gap_FrobSplit`);
* with the strong shape and `δ ≠ 0`, every contact contains `N(δ)` (Lemma 3.6(1) + conjugation);
* conversely a strongly admissible `T` with at most `|Θ|` contacts, all good, and `δ ∈ N·O` with
  `N` in every contact satisfies `Cc` (Lemma 3.6(2) at one place per contact, its conjugates,
  and `y` from `Gap_FrobSplit` + CRT).
Rumely and Siegel are not needed here (`R3AShape.strongAdm_dioph`). -/
def Gap_Def311 : Prop :=
  R2D.Lemma310 → Gap_Lemma36_one → Gap_Lemma36_two → Gap_FrobSplit →
    ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
      [FiniteDimensional K H] [IsGalois K H] (Mk : Marks K) (B : PoleBounds K Mk)
      (D : RankOneData K) (hc : D.Coding), Even Mk.Θ.card →
      ∃ (S : Finset (HeightOneSpectrum (𝓞 K))) (b' : HeightOneSpectrum (𝓞 K) → ℕ)
        (Cc : ℤ × ℤ → ℤ × ℤ → K → Prop),
        Mk.S₀ ⊆ S ∧
        IsDiophantine K ((D.toCurveData hc).codedSet (t := 1) (fun n₁ n₂ b => Cc n₁ n₂ (b 0))) ∧
        (∀ n₁ n₂ T, Cc n₁ n₂ T → R2D.StrongAdm Mk B S b' T →
          ∀ v, IsContactPrime Mk T v → SplitsCompletelyIn K H v) ∧
        (∀ n₁ n₂ T, Cc n₁ n₂ T → R2D.StrongAdm Mk B S b' T → eisDelta n₁ n₂ ≠ 0 →
          ∀ v, IsContactPrime Mk T v → ((eisNorm (eisDelta n₁ n₂) : ℤ) : 𝓞 K) ∈ v.asIdeal) ∧
        (∀ n₁ n₂ T, R2D.StrongAdm Mk B S b' T → BoundedContacts Mk T →
          (∀ v, IsContactPrime Mk T v → D.Good H S v) →
          ∀ N : ℕ, eisDvd N (eisDelta n₁ n₂) →
            (∀ v, IsContactPrime Mk T v → (N : 𝓞 K) ∈ v.asIdeal) → Cc n₁ n₂ T)

/-! ## Assembly -/

/-- **`Gap_Sec3Setup'` from the seven sub-gaps.** The relation of Prop. 3.13 is
`C(T) := StrongAdm(T) ∧ Cc(T)`; its shape part is Diophantine by Rumely and Siegel
(`strongAdm_dioph`, proved). -/
theorem gap_Sec3Setup'_of_subgaps (g33 : Gap_Lemma33) (gC : Gap_Sec31Coding)
    (g36a : Gap_Lemma36_one) (g36b : Gap_Lemma36_two) (gFr : Gap_FrobSplit)
    (gCh : Gap_Lemma38Cheb) (gDef : Gap_Def311) : Gap_Sec3Setup' := by
  intro g310 gR gSi K _ _ H _ _ _ _ _ Mk B hev
  obtain ⟨D, hX⟩ := g33 K H
  obtain ⟨S, b', Cc, hS₀, hCd, hsplit, hcont, hlow⟩ :=
    gDef g310 g36a g36b gFr K H Mk B D (gC K D) hev
  exact ⟨⟨D.toCurveData (gC K D), S, hS₀, b', D.Good H S, fun v h => h.1,
    fun n₁ n₂ T => R2D.StrongAdm Mk B S b' T ∧ Cc n₁ n₂ T,
    codedSet_and_dioph _ (strongAdm_dioph gR gSi Mk B S b') hCd,
    fun n₁ n₂ T h => ⟨h.1.1, h.1.2.1, h.1.2.2.1, hsplit n₁ n₂ T h.2 h.1⟩,
    fun n₁ n₂ T h hδ v hv => hcont n₁ n₂ T h.2 h.1 hδ v hv,
    fun n₁ n₂ T hS hB hg N hN hNv => ⟨hS, hlow n₁ n₂ T hS hB hg N hN hNv⟩,
    gCh K H D hX S⟩⟩

/-! ## Non-vacuity checks -/

/-- `1 ∉ m_w`: the conclusion of `Gap_Lemma36_one` is not automatic (`δ = 1` fails it), so the
gap is false unless the local congruences genuinely fail when `δ ∉ m_w`. -/
theorem not_inMax_one {M : Type} [Field M] [NumberField M] (w : HeightOneSpectrum (𝓞 M)) :
    ¬ R2D.InMax M w 1 := by
  rintro (h | h)
  · exact one_ne_zero h
  · rw [ord_one] at h; exact lt_irrefl _ h

theorem eisM_one (D : RankOneData K) : D.eisM (1, 0) = 1 := by
  simp [RankOneData.eisM]

/-- `1` is a cube, so `NonCubeAt w 1` fails: the non-cube hypothesis of `Gap_Lemma36_two` and of
`Good` is not automatic. -/
theorem not_nonCubeAt_one {M : Type} [Field M] [NumberField M] (w : HeightOneSpectrum (𝓞 M)) :
    ¬ NonCubeAt w 1 :=
  fun h => h ⟨1, (ord_one w).ge, Or.inl (by ring)⟩

/-- `Good` excludes `S`. -/
theorem not_good_of_mem (D : RankOneData K) (H : Type) [Field H] [Algebra K H]
    (S : Finset (HeightOneSpectrum (𝓞 K))) {v : HeightOneSpectrum (𝓞 K)} (hv : v ∈ S) :
    ¬ D.Good H S v := fun h => h.1 hv

/-- `LocalCong` is not automatic: `c₀ = 0` is excluded, so the decomposition `[3]P₀ = 0 + [3]P₀`
does not count. -/
theorem localCong_c0_ne (D : RankOneData K) (w) (n₁ n₂ : ℤ × ℤ) (h : D.LocalCong w n₁ n₂) :
    ∃ c d : Fin 3 → ℤ × ℤ, c 0 ≠ 0 ∧ d 0 ≠ 0 ∧ c 0 + d 0 = (3, 0) := by
  obtain ⟨c, d, hcd, hc, hd, _⟩ := h
  refine ⟨c, d, hc, hd, ?_⟩
  rw [hcd 0]; simp [idx3]

end R3A
end H10NumberFields

#print axioms H10NumberFields.R3A.gap_Sec3Setup'_of_subgaps
