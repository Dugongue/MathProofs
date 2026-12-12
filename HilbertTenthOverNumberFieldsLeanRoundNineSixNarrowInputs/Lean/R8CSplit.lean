import Mathproof.H10NumberFields.R8CBridge
import Mathproof.H10NumberFields.R8CLemmaA2
import TauCeti.NumberTheory.LocalField.Unramified.Inertia.Basic
import TauCeti.RingTheory.DedekindDomain.AdicValuation.ValuativeRel

/-!
# `Gap_A1_SelmerT` split into SelBase / LocalCmp / GoodLocal / Recip /
# ResidueFinal / KerTors, with Lemma A.2 proved

arXiv 2612.08971 §A.1 (l.1688–1823).

Everything is stated with TauCeti's Galois cohomology of `π = 1 − [ω]` on `E_a`
(`R8C.psiW`, module `R8CBridge`):

* `selT hω ha = Sel_π(E_a/M) ⊆ H¹(G_M, E_a[π])` (all places);
* `locQ q : H¹(G_M, E_a[π]) → H¹(G_{M_q}, E_a[π])` (restriction to the completion at `q`),
  `unrQ q` its unramified classes (kernel of restriction to inertia), `kumQ q` the local Kummer
  image of `E_a` at `q`;
* `oldSel hω ha q`: the classes whose localisation is in the Kummer image of `E_a` at every place
  other than `q₁, q₂, q₃` and unramified at `q₁, q₂, q₃` — the old Selmer structure of `E_r`
  (Lemma A.2's `V_r`), written in the coefficients of `E_a`.

The six inputs are stated for every §A.1 configuration `BaseCfg` (the paper's choices of
`r, C, u, w`) and every admissible prime triple; only `Gap_SelBase` is existential.
`gap_A1_SelmerT_of_split` proves `R8C.Gap_A1_SelmerT` from them, through the **proved** abstract
Lemma A.2 (`R8C.lemmaA2_nine`) and the proved facts
* new Selmer classes localise into the Kummer lines at `qᵢ` (`hS'`, TauCeti
  `mem_selmerGroup_iff_forall_kerRes_mem_range_kummerMap`),
* a new Selmer class with trivial localisation at the `qᵢ` is old (`hker`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8C

open TauCeti TauCeti.Isogeny TauCeti.ContCohomology NumberField IsDedekindDomain WeierstrassCurve
open scoped Classical

noncomputable section

section Objects

variable {M : Type} [Field M] [NumberField M] [DecidableEq M] {ω : M} (hω : ω ^ 2 + ω + 1 = 0)
  {a : M} (ha : a ≠ 0)

/-- The global cohomology group `H¹(G_M, E_a[π])`. -/
abbrev GH : Type :=
  haveI := R2A.isElliptic_Wa ha
  H1 (AbsoluteGaloisGroup M) (Hom.ofIsogeny (psiW hω ha)).KerCoeff

/-- `Sel_π(E_a/M)` (TauCeti, all places). -/
def selT : AddSubgroup (GH hω ha) :=
  haveI := R2A.isElliptic_Wa ha
  (psiW hω ha).selmerGroup (tauAll M)

/-- The local cohomology group `H¹(G_{M_q}, E_a[π])` at a finite place `q`. -/
abbrev LocH (q : HeightOneSpectrum (𝓞 M)) : Type :=
  haveI := R2A.isElliptic_Wa ha
  H1 (AbsoluteGaloisGroup (q.adicCompletion M))
    (Hom.ofIsogeny ((psiW hω ha).baseChange (q.adicCompletion M))).KerCoeff

/-- Restriction to the completion at `q`. -/
def locQ (q : HeightOneSpectrum (𝓞 M)) : GH hω ha →+ LocH hω ha q :=
  haveI := R2A.isElliptic_Wa ha
  (psiW hω ha).kerRes
    (IsSepClosed.lift : SeparableClosure M →ₐ[M] SeparableClosure (q.adicCompletion M))

/-- The local Kummer image of `E_a` at `q`. -/
def kumQ (q : HeightOneSpectrum (𝓞 M)) : AddSubgroup (LocH hω ha q) :=
  haveI := R2A.isElliptic_Wa ha
  ((psiW hω ha).baseChange (q.adicCompletion M)).kummerMap.range

/-- The unramified classes at `q`: kernel of restriction to the inertia subgroup. -/
def unrQ (q : HeightOneSpectrum (𝓞 M)) : AddSubgroup (LocH hω ha q) :=
  haveI := R2A.isElliptic_Wa ha
  haveI : Finite (𝓞 M ⧸ q.asIdeal) := Ring.HasFiniteQuotients.finiteQuotient q.ne_bot
  (explicitRes1 (AbsoluteGaloisGroup (q.adicCompletion M))
    (Hom.ofIsogeny ((psiW hω ha).baseChange (q.adicCompletion M))).KerCoeff
    ((inertiaSubgroup (q.adicCompletion M)).map
      (absoluteGaloisGroupRestrictEquiv (q.adicCompletion M)).toMonoidHom)).ker

/-- The local Kummer image of `E_a` at an arbitrary place `v`, in `H¹(G_{M_v}, E_a[π])`. -/
def kumV (v : GlobalNumberFields.Place M) :
    AddSubgroup (haveI := R2A.isElliptic_Wa ha
      H1 (AbsoluteGaloisGroup v.Completion)
        (Hom.ofIsogeny ((psiW hω ha).baseChange v.Completion)).KerCoeff) :=
  haveI := R2A.isElliptic_Wa ha
  ((psiW hω ha).baseChange v.Completion).kummerMap.range

/-- **The old Selmer structure in the coefficients of `E_a`**: Kummer image of `E_a` at every
place other than `q₁, q₂, q₃`, unramified at `q₁, q₂, q₃`. -/
def oldSel (q : Fin 3 → HeightOneSpectrum (𝓞 M)) : AddSubgroup (GH hω ha) :=
  haveI := R2A.isElliptic_Wa ha
  (⨅ (v : GlobalNumberFields.Place M) (_ : ∀ i, v ≠ .inl (q i)),
      (kumV hω ha v).comap ((psiW hω ha).kerRes (tauAll M v))) ⊓
    ⨅ i, (unrQ hω ha (q i)).comap (locQ hω ha (q i))

/-- Localisation at the three primes. -/
def locT (q : Fin 3 → HeightOneSpectrum (𝓞 M)) : GH hω ha →+ ((i : Fin 3) → LocH hω ha (q i)) :=
  Pi.addMonoidHom fun i => locQ hω ha (q i)

/-- The three old (unramified) lines. -/
def UT (q : Fin 3 → HeightOneSpectrum (𝓞 M)) : AddSubgroup ((i : Fin 3) → LocH hω ha (q i)) :=
  AddSubgroup.pi Set.univ fun i => unrQ hω ha (q i)

/-- The three new (Kummer) lines. -/
def RT (q : Fin 3 → HeightOneSpectrum (𝓞 M)) : AddSubgroup ((i : Fin 3) → LocH hω ha (q i)) :=
  AddSubgroup.pi Set.univ fun i => kumQ hω ha (q i)

theorem mem_oldSel {q : Fin 3 → HeightOneSpectrum (𝓞 M)} {c : GH hω ha} :
    c ∈ oldSel hω ha q ↔
      (∀ v : GlobalNumberFields.Place M, (∀ i, v ≠ .inl (q i)) →
        (haveI := R2A.isElliptic_Wa ha; (psiW hω ha).kerRes (tauAll M v) c) ∈ kumV hω ha v) ∧
      ∀ i, locQ hω ha (q i) c ∈ unrQ hω ha (q i) := by
  simp only [oldSel, AddSubgroup.mem_inf, AddSubgroup.mem_iInf, AddSubgroup.mem_comap]

end Objects

/-! ### The six inputs -/

/-- The finite place of a prime element (verbatim `R7C.primePlace`). -/
def primePl {M : Type} [Field M] [NumberField M] {π : 𝓞 M} (hπ : Prime π) :
    HeightOneSpectrum (𝓞 M) :=
  ⟨Ideal.span {π}, (Ideal.span_singleton_prime hπ.ne_zero).2 hπ, by
    rw [Ne, Ideal.span_singleton_eq_bot]; exact hπ.ne_zero⟩

/-- **A §A.1 configuration** (arXiv 2612.08971, proof of Lemma 3.3, "Reducing the Selmer group"
and "The final twist"): `M ∋ ω`; `r` integral after the reduction and the rescaling `r ↦ C³r`;
`C` divisible by every prime above `2`, `3` and `r` and deep enough that `1 (mod C)` is a local
cube above `C`; residues `u₁ = u`, `u₂ = u⁴`; a prime `w ∣ C` prime to `6` with
`ord_w r ≡ 1 (mod 3)` and `u` a non-cube mod `w`; elements `≡ uᵢ (mod C)` are local cubes at
the primes above `C` other than `w`; an exceptional set `T`. -/
structure BaseCfg where
  M : Type
  [instField : Field M]
  [instNF : NumberField M]
  [instDec : DecidableEq M]
  ω : M
  hω : ω ^ 2 + ω + 1 = 0
  r : 𝓞 M
  C : 𝓞 M
  u₁ : 𝓞 M
  u₂ : 𝓞 M
  k : ℕ
  hr : r ≠ 0
  hC : C ≠ 0
  hCr : C ∣ r
  hrC : 2 * r ∣ C ^ k
  h3C : (3 : 𝓞 M) ∣ C ^ k
  hu₁ : IsCoprime u₁ C
  hu₂ : IsCoprime u₂ C
  hu₄ : u₂ = u₁ ^ 4
  T : Finset (Ideal (𝓞 M))
  w : HeightOneSpectrum (𝓞 M)
  hwC : C ∈ w.asIdeal
  hw6 : (6 : 𝓞 M) ∉ w.asIdeal
  hwr : ord M w (algebraMap (𝓞 M) M r) % 3 = 1
  hwu : ∀ z : 𝓞 M, z ^ 3 - u₁ ∉ w.asIdeal
  hcube : ∀ x : 𝓞 M, C ∣ x - 1 → ∀ v : HeightOneSpectrum (𝓞 M), C ∈ v.asIdeal →
    ∃ y : v.adicCompletion M, y ^ 3 = ((algebraMap (𝓞 M) M x : M) : v.adicCompletion M)
  hloc : ∀ x : 𝓞 M, ∀ v : HeightOneSpectrum (𝓞 M), v ≠ w → C ∈ v.asIdeal →
    (C ∣ x - u₁ ∨ C ∣ x - u₂) →
    ∃ y : v.adicCompletion M, y ^ 3 = ((algebraMap (𝓞 M) M x : M) : v.adicCompletion M)

attribute [instance] BaseCfg.instField BaseCfg.instNF BaseCfg.instDec

namespace BaseCfg

variable (D : BaseCfg)

theorem r_ne_zero : (algebraMap (𝓞 D.M) D.M D.r) ≠ 0 := by
  rw [RingOfIntegers.coe_ne_zero_iff]; exact D.hr

/-- The three primes `(π₁), (π₂), (π₁ + 2rπ₂)` of an admissible triple. -/
def qs {π₁ π₂ : 𝓞 D.M} (h : TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂) :
    Fin 3 → HeightOneSpectrum (𝓞 D.M) :=
  ![primePl h.1, primePl h.2.1, primePl h.2.2.1]

end BaseCfg

/-- **Gap: SelBase** (arXiv 2612.08971 §A.1, "Reducing the Selmer group" and "The final twist"
up to the prime triple: Chebotarev/ray-class prime triples, Lemma A.2 iterated down to
`Sel_π(E_r) = ⟨[2r]⟩`, the rescaling `r ↦ C³r`, the choice of `u`; plus the valuation conditions
at `w` for the final twist, l.1771–1818). For every number field `K` and Galois `H/K` there is a
Galois `M/K` with a configuration `D` on it such that `#Sel_π(E_r/M) ≤ 3` and every admissible
final twist satisfies the `ExtraA` valuation conditions. -/
structure SelBaseData (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [Algebra K H] where
  D : BaseCfg
  [instAlg : Algebra K D.M]
  [instGal : IsGalois K D.M]
  m : ℕ
  basis : Module.Basis (Fin m) K D.M
  σ : D.M ≃ₐ[K] D.M
  hσω : σ D.ω = D.ω
  selBase : Nat.card (selT D.hω D.r_ne_zero) ≤ 3
  extra : ∀ π₁ π₂ : 𝓞 D.M, TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂ →
    ExtraA K H D.M σ (tripleA D.r π₁ π₂)

attribute [instance] SelBaseData.instAlg SelBaseData.instGal

def Gap_SelBase : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H], Nonempty (SelBaseData K H)

/-- **Gap: LocalCmp** (arXiv 2612.08971 §A.1: Lemma A.1's local images at good places and at the
places above `6r`, and the conclusion "Only the three new lines change", l.1818–1819
). For the final twist `a = rπ₁π₂π₃`, the old Selmer structure written in the
coefficients of `E_a` is finite and no larger than `Sel_π(E_r/M)`: `a/r` is a local cube above
`C`, both curves have unramified Kummer images at the other good places, and `E_r` has good
reduction at the `qᵢ`. -/
def Gap_LocalCmp : Prop :=
  ∀ (D : BaseCfg) (π₁ π₂ : 𝓞 D.M) (h : TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂)
    (ha : tripleA D.r π₁ π₂ ≠ 0),
    Finite (oldSel D.hω ha (D.qs h)) ∧
      Nat.card (oldSel D.hω ha (D.qs h)) ≤ Nat.card (selT D.hω D.r_ne_zero)

/-- **Gap: GoodLocal** (local fact at the three new primes: `H¹_ur(M_q, ℤ/3)` has order `3`;
). -/
def Gap_GoodLocal : Prop :=
  ∀ (D : BaseCfg) (π₁ π₂ : 𝓞 D.M) (h : TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂)
    (ha : tripleA D.r π₁ π₂ ≠ 0),
    Finite (UT D.hω ha (D.qs h)) ∧ Nat.card (UT D.hω ha (D.qs h)) ≤ 27

/-- **Gap: Recip** (arXiv 2612.08971 Lemma A.1 self-duality and the global reciprocity step of
Lemma A.2, l.1745–1760: TauCeti `localTateKerWeilPairing` (perfect, isotropic
on Kummer images) summed over the three primes, and the Brauer sum formula). There is an
`𝔽₃`-valued pairing on `⊕ᵢ H¹(M_{qᵢ}, E_a[π])` that kills (old, new) Selmer pairs and is
non-degenerate on (unramified lines) × (Kummer lines) in the second variable. -/
def Gap_Recip : Prop :=
  ∀ (D : BaseCfg) (π₁ π₂ : 𝓞 D.M) (h : TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂)
    (ha : tripleA D.r π₁ π₂ ≠ 0),
    ∃ B : ((i : Fin 3) → LocH D.hω ha (D.qs h i)) →+
        ((i : Fin 3) → LocH D.hω ha (D.qs h i)) →+ ZMod 3,
      (∀ x ∈ oldSel D.hω ha (D.qs h), ∀ y ∈ selT D.hω ha,
        B (locT D.hω ha (D.qs h) x) (locT D.hω ha (D.qs h) y) = 0) ∧
      ∀ ρ ∈ RT D.hω ha (D.qs h), (∀ u ∈ UT D.hω ha (D.qs h), B u ρ = 0) → ρ = 0

/-- **Gap: ResidueFinal** (arXiv 2612.08971 §A.1, l.1811–1814: `[2r]` has non-zero cubic residue
at each `(πᵢ)`, by the cubic Hilbert symbol at `w` and reciprocity). The old
Selmer structure contains a class with non-zero localisation at the three primes. -/
def Gap_ResidueFinal : Prop :=
  ∀ (D : BaseCfg) (π₁ π₂ : 𝓞 D.M) (h : TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂)
    (ha : tripleA D.r π₁ π₂ ≠ 0),
    ∃ x ∈ oldSel D.hω ha (D.qs h), locT D.hω ha (D.qs h) x ≠ 0

/-- **Gap: KerTors** (plumbing: `E_a[π] ⊆ E_a[3]`, so the global and local `H¹` are
`𝔽₃`-vector spaces; follows from `TauCeti.Isogeny.degree_nsmul_kerCoeff_eq_zero` once
`deg π = 3`, or from `1 + [ω] + [ω]² = 0` in `Hom`). -/
def Gap_KerTors : Prop :=
  ∀ (D : BaseCfg) (π₁ π₂ : 𝓞 D.M) (h : TripleOK D.r D.C D.u₁ D.u₂ D.T π₁ π₂)
    (ha : tripleA D.r π₁ π₂ ≠ 0),
    (∀ c : GH D.hω ha, 3 • c = 0) ∧ ∀ (i : Fin 3) (c : LocH D.hω ha (D.qs h i)), 3 • c = 0

/-! ### Assembly -/

section Assembly

variable {M : Type} [Field M] [NumberField M] [DecidableEq M] {ω : M} (hω : ω ^ 2 + ω + 1 = 0)
  {a : M} (ha : a ≠ 0) (q : Fin 3 → HeightOneSpectrum (𝓞 M))

set_option maxHeartbeats 4000000 in
/-- New Selmer classes localise into the Kummer lines at the three primes. -/
theorem locT_mem_RT {y : GH hω ha} (hy : y ∈ selT hω ha) : locT hω ha q y ∈ RT hω ha q := by
  haveI := R2A.isElliptic_Wa ha
  haveI := isSeparable_of_charZero (psiW hω ha)
  have h := ((psiW hω ha).mem_selmerGroup_iff_forall_kerRes_mem_range_kummerMap (tauAll M)).1 hy
  rw [RT, AddSubgroup.mem_pi]
  intro i _
  have hi := h (.inl (q i))
  exact hi

/-- A new Selmer class with trivial localisation at the three primes is an old class. -/
theorem mem_oldSel_of_locT {y : GH hω ha} (hy : y ∈ selT hω ha) (h0 : locT hω ha q y = 0) :
    y ∈ oldSel hω ha q := by
  haveI := R2A.isElliptic_Wa ha
  haveI := isSeparable_of_charZero (psiW hω ha)
  have h := ((psiW hω ha).mem_selmerGroup_iff_forall_kerRes_mem_range_kummerMap (tauAll M)).1 hy
  rw [mem_oldSel]
  refine ⟨fun v _ => h v, fun i => ?_⟩
  have : locQ hω ha (q i) y = 0 := congrFun h0 i
  rw [this]
  exact zero_mem _

theorem locT_mem_UT {x : GH hω ha} (hx : x ∈ oldSel hω ha q) : locT hω ha q x ∈ UT hω ha q := by
  intro i _
  exact ((mem_oldSel hω ha).1 hx).2 i

/-- **The final count from the six inputs**: `#Sel_π(E_a/M) ≤ 9`. -/
theorem card_selT_le_nine (hfin : Finite (oldSel hω ha q)) (hold : Nat.card (oldSel hω ha q) ≤ 3)
    (hUf : Finite (UT hω ha q)) (hU : Nat.card (UT hω ha q) ≤ 27)
    (B : ((i : Fin 3) → LocH hω ha (q i)) →+ ((i : Fin 3) → LocH hω ha (q i)) →+ ZMod 3)
    (hrec : ∀ x ∈ oldSel hω ha q, ∀ y ∈ selT hω ha, B (locT hω ha q x) (locT hω ha q y) = 0)
    (hB : ∀ ρ ∈ RT hω ha q, (∀ u ∈ UT hω ha q, B u ρ = 0) → ρ = 0)
    (he : ∃ x ∈ oldSel hω ha q, locT hω ha q x ≠ 0)
    (hV : ∀ c : GH hω ha, 3 • c = 0) (hH : ∀ (i : Fin 3) (c : LocH hω ha (q i)), 3 • c = 0) :
    Nat.card (selT hω ha) ≤ 9 := by
  haveI := R2A.isElliptic_Wa ha
  haveI : Finite (selT hω ha) := (psiW hω ha).finite_selmerGroup_place (tauAll M)
  exact lemmaA2_nine hV (fun h => funext fun i => by
      rw [Pi.smul_apply]; exact hH i (h i))
    (oldSel hω ha q) (selT hω ha) (locT hω ha q) (UT hω ha q) (RT hω ha q) B
    (fun x hx => locT_mem_UT hω ha q hx) (fun y hy => locT_mem_RT hω ha q hy)
    (fun y hy h0 => mem_oldSel_of_locT hω ha q hy h0) hrec hB hold hU he

end Assembly

/-- **`Gap_A1_SelmerT` from the six inputs** (Lemma A.2 and the bridge proved). -/
theorem gap_A1_SelmerT_of_split (gB : Gap_SelBase) (gL : Gap_LocalCmp) (gG : Gap_GoodLocal)
    (gR : Gap_Recip) (gF : Gap_ResidueFinal) (gT : Gap_KerTors) : Gap_A1_SelmerT := by
  intro K _ _ H _ _ _ _ _
  obtain ⟨S⟩ := gB K H
  refine ⟨⟨S.D.M, S.m, S.basis, S.D.ω, S.D.hω, S.σ, S.hσω, S.D.r, S.D.C, S.D.u₁, S.D.u₂, S.D.k,
    S.D.hr, S.D.hC, S.D.hCr, S.D.hrC, S.D.hu₁, S.D.hu₂, S.D.T, fun π₁ π₂ hok ha => ?_⟩⟩
  refine ⟨S.extra π₁ π₂ hok, ?_⟩
  obtain ⟨hfin, hcmp⟩ := gL S.D π₁ π₂ hok ha
  obtain ⟨hUf, hU⟩ := gG S.D π₁ π₂ hok ha
  obtain ⟨B, hrec, hB⟩ := gR S.D π₁ π₂ hok ha
  obtain ⟨hV, hH⟩ := gT S.D π₁ π₂ hok ha
  exact card_selT_le_nine S.D.hω ha (S.D.qs hok) hfin (hcmp.trans S.selBase) hUf hU B hrec hB
    (gF S.D π₁ π₂ hok ha) hV hH

end

end R8C
end H10NumberFields

#print axioms H10NumberFields.R8C.locT_mem_RT
#print axioms H10NumberFields.R8C.mem_oldSel_of_locT
#print axioms H10NumberFields.R8C.card_selT_le_nine
#print axioms H10NumberFields.R8C.gap_A1_SelmerT_of_split
