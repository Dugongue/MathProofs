import Mathproof.H10NumberFields.L3Section3
import Mathproof.H10NumberFields.L4Prop41

/-!
# L4: §4 of arXiv 2612.08971 and the assembly of `TheoremB`

* Bridges between L1's `IsDiophantine` and the `DiophPred`/`IdxDioph` calculus.
* `prop41` : Proposition 4.1 for the handoff `Sec3Handoff K` — the squaring relation
  `n₂ = n₁²` on `Λ` is Diophantine — from the abstract core `prop41_core` (L4Prop41) and three
  named inputs about the curve `E_a` (Gaps below).
* `integersDiophantine_of_prop42` : "Proof of Theorem B" (l.1560): the first coordinates of `I`
  form `ℤ`, and they are Diophantine.
* `theoremB_of_gaps` : L1's `TheoremB` from L3's `prop31` and the Gaps.

Gaps (each an explicit hypothesis, never an axiom):
`Gap_MultipleCoordsDioph`, `Gap_HeightBasis`, `Gap_NeronTateLower` (inputs of Prop 4.1),
`Gap_Prop42` (Proposition 4.2), plus L3's `Gap_Lemma32`, `Gap_Prop313`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace L4

open Manin72Full.Dioph MvPolynomial NumberField

/-! ## Bridges -/

section Bridge

variable {K : Type} [Field K]

theorem diophPred_of_isDiophantine {n : ℕ} {S : Set (Fin n → K)} (h : IsDiophantine K S) :
    DiophPred (fun v : Fin n → K => v ∈ S) := by
  obtain ⟨m, k, p, rfl⟩ := h
  exact ⟨Fin k, Fin m, inferInstance, inferInstance, p, fun v => Iff.rfl⟩

theorem isDiophantine_of_diophPred {n : ℕ} {P : (Fin n → K) → Prop} (h : DiophPred P) :
    IsDiophantine K {v | P v} := by
  classical
  obtain ⟨eqs, wits, he, hw, p, hp⟩ := h
  letI := Fintype.ofFinite eqs
  letI := Fintype.ofFinite wits
  exact isDiophantine_of_fintype _ wits eqs p (Set.ext fun v => hp v)

end Bridge

variable {K : Type} [Field K] [NumberField K]

/-- A coded triple relation of L3 (`codedSet`) as an index relation. -/
theorem idxDioph_of_codedSet (D : CurveData K) {t : ℕ}
    (R : ℤ × ℤ → ℤ × ℤ → (Fin t → K) → Prop) (h : IsDiophantine K (D.codedSet R)) :
    IdxDioph D.ptCode (Fin 2) (Fin t) (fun n b => R (n 0) (n 1) b) := by
  let f : Fin (D.L + D.L + t) → (Fin 2 × Fin D.L) ⊕ Fin t :=
    Fin.append (Fin.append (fun j => Sum.inl (0, j)) (fun j => Sum.inl (1, j))) Sum.inr
  have h1 := diophPred_comap f (diophPred_of_isDiophantine h)
  refine DiophPred.congr (fun v => ?_) h1
  have hv : v ∘ f = Fin.append (Fin.append (fun j => v (Sum.inl (0, j)))
      (fun j => v (Sum.inl (1, j)))) (fun s => v (Sum.inr s)) := by
    funext x
    refine Fin.addCases (fun y => ?_) (fun s => ?_) x
    · refine Fin.addCases (fun j => ?_) (fun j => ?_) y
      · simp only [f, Function.comp_apply, Fin.append_left, Fin.append_right]
      · simp only [f, Function.comp_apply, Fin.append_left, Fin.append_right]
    · simp only [f, Function.comp_apply, Fin.append_left, Fin.append_right]
  simp only [CurveData.codedSet, Set.mem_setOf_eq, hv, CurveData.tripleCode]
  constructor
  · rintro ⟨n₁, n₂, b, hR, heq⟩
    obtain ⟨h12, hb⟩ := fin_append_inj heq
    obtain ⟨e₁, e₂⟩ := fin_append_inj h12
    refine ⟨![n₁, n₂], fun i j => ?_, ?_⟩
    · fin_cases i
      · exact congrFun e₁ j
      · exact congrFun e₂ j
    · have : (v ∘ Sum.inr) = b := funext fun s => congrFun hb s
      simpa [this] using hR
  · rintro ⟨n, hn, hR⟩
    refine ⟨n 0, n 1, v ∘ Sum.inr, hR, ?_⟩
    congr 1
    · congr 1
      · funext j; exact hn 0 j
      · funext j; exact hn 1 j

/-! ## Proposition 4.1 -/

section Prop41

variable {K' : Type} [Field K'] {N : ℕ} {code : ℤ × ℤ → Fin N → K'}

theorem fin_append_eq_iff {α : Type} {p q : ℕ} (c : Fin (p + q) → α) (a : Fin p → α)
    (b : Fin q → α) :
    c = Fin.append a b ↔ (∀ s, c (Fin.castAdd q s) = a s) ∧ ∀ s, c (Fin.natAdd p s) = b s := by
  constructor
  · rintro rfl; simp
  · rintro ⟨ha, hb⟩
    funext x
    refine Fin.addCases (fun s => ?_) (fun s => ?_) x
    · simp [ha]
    · simp [hb]

/-- The squaring graph is Diophantine once (4.1) holds for one `k`. -/
theorem square_dioph (hinj : Function.Injective code) (hΛ : CodeDioph code) {t : ℕ}
    (T : Set ((ℤ × ℤ) × (ℤ × ℤ) × (Fin (t + t) → K'))) (xk : ℤ × ℤ → Fin t → K')
    (hT : IdxDioph code (Fin 2) (Fin (t + t)) (fun n b => (n 0, n 1, b) ∈ T))
    (hx : IdxDioph code (Fin 1) (Fin t) (fun n b => b = xk (n 0)))
    (h41 : ∀ n₁ n₂, n₂ = eisMul n₁ n₁ ↔ (n₁, n₂, Fin.append (xk n₁) (xk n₂)) ∈ T) :
    IdxDioph code (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)) := by
  have hx₀ := IdxDioph.comap_idx hinj hΛ (fun _ : Fin 1 => (0 : Fin 2))
    (IdxDioph.comap_free (fun s : Fin t => (Sum.inr (Fin.castAdd t s) : Empty ⊕ Fin (t + t))) hx)
  have hx₁ := IdxDioph.comap_idx hinj hΛ (fun _ : Fin 1 => (1 : Fin 2))
    (IdxDioph.comap_free (fun s : Fin t => (Sum.inr (Fin.natAdd t s) : Empty ⊕ Fin (t + t))) hx)
  have hT' := IdxDioph.comap_free (Sum.inr : Fin (t + t) → Empty ⊕ Fin (t + t)) hT
  have hall := IdxDioph.exists_free (hx₀.and hinj (hx₁.and hinj hT'))
  refine IdxDioph.congr (fun n b => ?_) hall
  simp only [Function.comp_apply, Sum.elim_inr]
  rw [h41]
  constructor
  · rintro ⟨c, h₀, h₁, hc⟩
    have : c = Fin.append (xk (n 0)) (xk (n 1)) :=
      (fin_append_eq_iff c _ _).mpr ⟨fun s => congrFun h₀ s, fun s => congrFun h₁ s⟩
    rw [← this]; exact hc
  · intro hc
    refine ⟨Fin.append (xk (n 0)) (xk (n 1)), ?_, ?_, ?_⟩
    · funext s; exact Fin.append_left _ _ s
    · funext s; exact Fin.append_right _ _ s
    · exact hc

end Prop41

/-- The `x`-coordinate of a point, `0` at `0_E`. -/
def xCoord {M : Type} [Field M] {a : M} : (curveE a).Point → M
  | .zero => 0
  | .some x _ _ => x

section SecDefs


/-- The `K`-coordinates of `x([k][n]P₀)`: the list `B_k` of Proposition 4.1 for one point. -/
noncomputable def secXk (D : Sec3Handoff K) (k : ℕ) (n : ℤ × ℤ) : Fin D.m → K :=
  fun i => D.basis.repr (xCoord (eisPoint D.P₀ D.Q₀ (k • n))) i

/-- `h(x([k][n]P₀))` (absolute logarithmic height in `M`). -/
noncomputable def secHk (D : Sec3Handoff K) (k : ℕ) (n : ℤ × ℤ) : ℝ :=
  h (xCoord (eisPoint D.P₀ D.Q₀ (k • n)))

end SecDefs

/-! ## Gaps for §4 -/

/-- **Gap** (arXiv 2612.08971 §4.1, "Multiplication by this fixed k involves only the group law"):
for each `k`, the graph `[n]P₀ ↦ B_k = K`-coordinates of `x([k][n]P₀)` is Diophantine over `K`.
It follows from `add_dioph` (the handoff) by iterating the group law `k` times and projecting to the
`x`-block of `pointCode`; not yet written out. -/
def Gap_MultipleCoordsDioph : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Sec3Handoff K) (k : ℕ),
    IdxDioph D.ptCode (Fin 1) (Fin D.m) (fun n b => b = secXk D k (n 0))

/-- **Gap** (arXiv 2612.08971 §4.1, "Since the basis of M/K is fixed, h(∑ bᵢβᵢ) ≤ ∑ h(bᵢ) + O(1)";
standard, Bombieri–Gubler, *Heights in Diophantine Geometry*, Prop. 1.5.15–1.5.16 and Lemma 1.5.18
(invariance of the absolute height under field extension)). -/
def Gap_HeightBasis : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Sec3Handoff K),
    ∃ C₁ : ℝ, ∀ k n, secHk D k n ≤ ∑ i, h (secXk D k n i) + C₁

/-- **Gap** (arXiv 2612.08971 §4.1, "h(x(P)) = 2ĥ(P) + O_E(1) and ĥ([c]P) = |c|²ĥ(P)", with
`ĥ(P₀) > 0` since `P₀` has infinite order; Néron–Tate, Silverman AEC VIII.9.3 and Thm. VIII.9.3(e)
with CM by `ℤ[ζ₃]`; Northcott for `ĥ(P₀) > 0`). Lower bound only. -/
def Gap_NeronTateLower : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Sec3Handoff K),
    ∃ c₀ : ℝ, 0 < c₀ ∧ ∃ C₂ : ℝ, ∀ c : ℤ × ℤ, c ≠ 0 →
      c₀ * (eisNorm c : ℝ) - C₂ ≤ h (xCoord (eisPoint D.P₀ D.Q₀ c))

/-- **Gap: Proposition 4.2** (arXiv 2612.08971, l.1526–1558). Given the Diophantine squaring
relation of Proposition 4.1 (hence the ring model of `O` on `Λ`), there is a Diophantine relation
`I ⊆ K × Λ_ℤ` with `(b, [n]P₀) ∈ I ↔ b = n` for `n ∈ ℤ`. Its proof uses: Denef [Den75] (`ℤ`
Diophantine in `ℤ[ζ₃]`), the formal group of `E_a` at a place `w | p` (`Z([n]V) ≡ n Z(V) mod Z(V)²`,
`w(Z([p^m]W)) ≥ m`), Rumely [Rum80, §3] (Diophantine valuation rings), DPRM for `e = p^m`
(available: Mathlib `pow_dioph`; Freer's DPRM port), Lagrange's four squares, Proposition 3.1(2)
with `|δ|^{1/2}` and the product formula. The prime `p` must be chosen after the constant of
Proposition 3.1(2). -/
def Gap_Prop42 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Sec3Handoff K),
    IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)) →
    ∃ I : K → ℤ × ℤ → Prop,
      IdxDioph D.ptCode (Fin 1) (Fin 1) (fun n b => I (b 0) (n 0)) ∧
      (∀ b n, I b n → n.2 = 0 ∧ b = (n.1 : K)) ∧ ∀ z : ℤ, I (z : K) (z, 0)

/-! ## Proposition 4.1 for the handoff -/

theorem eisNorm_nsmul (k : ℕ) (n : ℤ × ℤ) : eisNorm (k • n) = (k : ℤ) ^ 2 * eisNorm n := by
  obtain ⟨u, v⟩ := n
  simp [eisNorm, nsmul_eq_mul]; ring

theorem nsmul_ne_zero' {k : ℕ} (hk : 0 < k) {n : ℤ × ℤ} (hn : n ≠ 0) : k • n ≠ 0 := by
  intro h
  apply hn
  obtain ⟨u, v⟩ := n
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [Prod.smul_fst, Prod.smul_snd, Prod.fst_zero, Prod.snd_zero, nsmul_eq_mul] at h1 h2
  have hk' : (k : ℤ) ≠ 0 := by exact_mod_cast hk.ne'
  ext <;> simp_all

/-- **Proposition 4.1** (arXiv 2612.08971, l.1496) for the §3 → §4 handoff: the squaring relation
`n₂ = n₁²` on indices is Diophantine over `K`. -/
theorem prop41 (gM : Gap_MultipleCoordsDioph) (gB : Gap_HeightBasis) (gN : Gap_NeronTateLower)
    (D : Sec3Handoff K) :
    IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)) := by
  have hinj := D.ptCode_injective
  have hΛ : CodeDioph D.ptCode := DiophPred.congr (fun c => by
    simp only [Set.mem_setOf_eq, CurveData.ptCode, eq_comm]) (diophPred_of_isDiophantine D.Λ_dioph)
  let T : Set ((ℤ × ℤ) × (ℤ × ℤ) × (Fin (D.m + D.m) → K)) :=
    {x | D.T (D.m + D.m) x.1 x.2.1 x.2.2}
  have hT : IdxDioph D.ptCode (Fin 2) (Fin (D.m + D.m)) (fun n b => (n 0, n 1, b) ∈ T) :=
    idxDioph_of_codedSet D.toCurveData _ (D.T_dioph (D.m + D.m))
  obtain ⟨c₀, hc₀, C₂, hC₂⟩ := gN K D
  have hlow : ∃ c₀ : ℝ, 0 < c₀ ∧ ∃ C₂ : ℝ, ∀ (k : ℕ) n, 0 < k → n ≠ 0 →
      c₀ * (k : ℝ) ^ 2 * (eisNorm n : ℝ) - C₂ ≤ secHk D k n := by
    refine ⟨c₀, hc₀, C₂, fun k n hk hn => ?_⟩
    have := hC₂ (k • n) (nsmul_ne_zero' hk hn)
    rw [eisNorm_nsmul] at this
    push_cast at this
    unfold secHk
    linarith
  have htwo : ∃ C : ℝ, ∀ n₁ n₂ (b : Fin (D.m + D.m) → K), (n₁, n₂, b) ∈ T →
      eisDelta n₁ n₂ ≠ 0 → ∀ i, h (b i) ≤ C * Real.sqrt (eisNorm (eisDelta n₁ n₂)) := by
    obtain ⟨C, hC⟩ := D.T_two (D.m + D.m)
    refine ⟨max C 0, fun n₁ n₂ b hb hδ i => ?_⟩
    have hy : (1 : ℝ) ≤ eisNorm (eisDelta n₁ n₂) := by exact_mod_cast one_le_eisNorm hδ
    have hs1 : 1 ≤ Real.sqrt (eisNorm (eisDelta n₁ n₂)) := Real.one_le_sqrt.mpr hy
    have hss : Real.sqrt (Real.sqrt (eisNorm (eisDelta n₁ n₂))) ≤
        Real.sqrt (eisNorm (eisDelta n₁ n₂)) := by
      rw [Real.sqrt_le_left (by linarith)]
      nlinarith
    calc h (b i) ≤ C * Real.sqrt (Real.sqrt (eisNorm (eisDelta n₁ n₂))) := hC n₁ n₂ b hb hδ i
      _ ≤ max C 0 * Real.sqrt (Real.sqrt (eisNorm (eisDelta n₁ n₂))) :=
          mul_le_mul_of_nonneg_right (le_max_left _ _) (Real.sqrt_nonneg _)
      _ ≤ max C 0 * Real.sqrt (eisNorm (eisDelta n₁ n₂)) :=
          mul_le_mul_of_nonneg_left hss (le_max_right _ _)
  obtain ⟨k, hk⟩ := prop41_core T h (secXk D) (secHk D)
    (fun b => D.T_one (D.m + D.m) b) htwo (gB K D) hlow
  exact square_dioph hinj hΛ T (secXk D k) hT (gM K D k) (hk ·  ·)

/-! ## Proof of Theorem B -/

/-- "Proof of Theorem B" (l.1560): the set of first coordinates of `I` is `ℤ`, Diophantine. -/
theorem integersDiophantine_of_prop42 (D : Sec3Handoff K) (I : K → ℤ × ℤ → Prop)
    (hI : IdxDioph D.ptCode (Fin 1) (Fin 1) (fun n b => I (b 0) (n 0)))
    (hI₁ : ∀ b n, I b n → n.2 = 0 ∧ b = (n.1 : K)) (hI₂ : ∀ z : ℤ, I (z : K) (z, 0)) :
    IntegersDiophantine K := by
  have hinj := D.ptCode_injective
  have hΛ : CodeDioph D.ptCode := DiophPred.congr (fun c => by
    simp only [Set.mem_setOf_eq, CurveData.ptCode, eq_comm]) (diophPred_of_isDiophantine D.Λ_dioph)
  have h1 := IdxDioph.exists_idx (κ := Fin 1)
    (IdxDioph.comap_idx (ι' := Empty ⊕ Fin 1) hinj hΛ Sum.inr hI)
  have h2 := diophPred_comap
    (Sum.elim (fun p : Empty × Fin D.L => p.1.elim) id : (Empty × Fin D.L) ⊕ Fin 1 → Fin 1) h1
  have h3 := isDiophantine_of_diophPred h2
  unfold IntegersDiophantine
  convert h3 using 1
  ext x
  simp only [Set.mem_setOf_eq]
  constructor
  · rintro ⟨z, hz⟩
    refine ⟨Empty.elim, fun i => i.elim, fun _ => (z, 0), ?_⟩
    simpa [hz] using hI₂ z
  · rintro ⟨_, _, m, hm⟩
    obtain ⟨_, hb⟩ := hI₁ _ _ hm
    exact ⟨(m 0).1, by simpa using hb⟩

/-- **Theorem B** of arXiv 2612.08971 (L1's `TheoremB`), from L3's Gaps for §3 and L4's Gaps for
§4. -/
theorem theoremB_of_gaps (g32 : Gap_Lemma32) (g313 : Gap_Prop313)
    (gM : Gap_MultipleCoordsDioph) (gB : Gap_HeightBasis) (gN : Gap_NeronTateLower)
    (g42 : Gap_Prop42) : TheoremB := by
  intro K _ _ H _ _ _ _ _ M B C κ hC hκ hH
  obtain ⟨D⟩ := prop31 g32 g313 H M B C κ hC hκ hH
  obtain ⟨I, hI, hI₁, hI₂⟩ := g42 K D (prop41 gM gB gN D)
  exact integersDiophantine_of_prop42 D I hI hI₁ hI₂

end L4
end H10NumberFields

#print axioms H10NumberFields.L4.prop41
#print axioms H10NumberFields.L4.theoremB_of_gaps
