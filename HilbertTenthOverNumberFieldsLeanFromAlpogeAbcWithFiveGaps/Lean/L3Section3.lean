import Mathproof.H10NumberFields.L3Prop31Core
import Mathproof.H10NumberFields.L3DiophClosure

/-!
# L3: Theorem B, part I — §3 of arXiv 2612.08971 (Bhargava–Burungale)

* `CurveData K` : the output of §3.1 (Lemma 3.3 and the paragraph after it): `M ⊇ K(ζ₃)`,
  `E_a : y² = x³ + a²`, a free rank-one `O`-module `Λ = O·P₀ ⊆ E_a(M)` (`O = ℤ[ζ₃]`), Diophantine over
  `K` in the point coding of §3.1, together with the Diophantine graph of `+` on `Λ`.
* `Sec3Handoff K` : **the §3 → §4 handoff** = Proposition 3.1 (relations `T_t` with (1), (2)),
  used by Section 4.
* `Gap_Lemma32`, `Gap_Prop313` : the two statements of §3 that are not formalized here (exact
  sources in the docstrings).
* `prop31` : Proposition 3.1 from (1.1) + `Gap_Lemma32` + `Gap_Prop313`, i.e. the paper's "Proof of
  Proposition 3.1" (p. 21) and Definition 3.12, fully formalized.
-/

set_option autoImplicit false

namespace H10NumberFields

open NumberField IsDedekindDomain MvPolynomial

/-! ## §3.1 data -/

/-- **§3.1 / Lemma 3.3** (arXiv 2612.08971, p. 17): a finite extension `M/K` containing a primitive
cube root of unity `ω`, `a ∈ M^×`, points `P₀` and `Q₀ = [ω]P₀` on `E_a : y² = x³ + a²` such that
`n ↦ [n]P₀` is injective on `O = ℤ[ω]` (`Λ = O·P₀` free of rank one), with `Λ` and the graph of its
group law Diophantine over `K` in the coding `pointCode` (coordinates in the `K`-basis `basis` of `M`
and a flag for `0_E`). -/
structure CurveData (K : Type) [Field K] [NumberField K] where
  M : Type
  [instField : Field M]
  [instNF : NumberField M]
  [instAlg : Algebra K M]
  [instDec : DecidableEq M]
  m : ℕ
  basis : Module.Basis (Fin m) K M
  ω : M
  hω : ω ^ 2 + ω + 1 = 0
  a : M
  ha : a ≠ 0
  P₀ : (curveE a).Point
  Q₀ : (curveE a).Point
  hQ₀ : ∃ (x y : M) (h : (curveE a).Nonsingular x y) (h' : (curveE a).Nonsingular (ω * x) y),
    P₀ = .some x y h ∧ Q₀ = .some (ω * x) y h'
  pt_injective : Function.Injective (eisPoint P₀ Q₀)
  Λ_dioph : IsDiophantine K {c | ∃ n, pointCode basis (eisPoint P₀ Q₀ n) = c}
  add_dioph : IsDiophantine K {c : Fin ((m + m + 1) + (m + m + 1) + (m + m + 1)) → K |
    ∃ n₁ n₂, c = Fin.append (Fin.append (pointCode basis (eisPoint P₀ Q₀ n₁))
      (pointCode basis (eisPoint P₀ Q₀ n₂))) (pointCode basis (eisPoint P₀ Q₀ (n₁ + n₂)))}

attribute [instance] CurveData.instField CurveData.instNF CurveData.instAlg CurveData.instDec

variable {K : Type} [Field K] [NumberField K]

namespace CurveData

variable (D : CurveData K)

/-- Length of a point code. -/
abbrev L : ℕ := D.m + D.m + 1

/-- The code of `[n]P₀`. -/
noncomputable def ptCode (n : ℤ × ℤ) : Fin D.L → K :=
  pointCode D.basis (eisPoint D.P₀ D.Q₀ n)

theorem ptCode_injective : Function.Injective D.ptCode :=
  (pointCode_injective D.basis).comp D.pt_injective

/-- The code of `(P₁, P₂, b)`. -/
noncomputable def tripleCode {t : ℕ} (n₁ n₂ : ℤ × ℤ) (b : Fin t → K) : Fin (D.L + D.L + t) → K :=
  Fin.append (Fin.append (D.ptCode n₁) (D.ptCode n₂)) b

theorem tripleCode_inj {t : ℕ} {n₁ n₂ n₁' n₂' : ℤ × ℤ} {b b' : Fin t → K}
    (h : D.tripleCode n₁ n₂ b = D.tripleCode n₁' n₂' b') : n₁ = n₁' ∧ n₂ = n₂' ∧ b = b' := by
  obtain ⟨h12, hb⟩ := fin_append_inj h
  obtain ⟨h1, h2⟩ := fin_append_inj h12
  exact ⟨D.ptCode_injective h1, D.ptCode_injective h2, hb⟩

/-- Coded relation on `Λ × Λ × K^t`. -/
def codedSet {t : ℕ} (R : ℤ × ℤ → ℤ × ℤ → (Fin t → K) → Prop) : Set (Fin (D.L + D.L + t) → K) :=
  {c | ∃ n₁ n₂ b, R n₁ n₂ b ∧ c = D.tripleCode n₁ n₂ b}

end CurveData

/-! ## The §3 → §4 handoff: Proposition 3.1 -/

/-- **Proposition 3.1** (arXiv 2612.08971, p. 16), the §3 → §4 handoff agreed with L4.
`T t n₁ n₂ b` is the relation `T_t` on `([n₁]P₀, [n₂]P₀, b)`, Diophantine over `K` in the point
coding; `δ = n₂ - n₁²`, `|δ| = √N(δ)`, so `|δ|^{1/2} = √√N(δ)`.
(1) for every `b ∈ K^t` there is `N_b > 0` with `δ ∈ N_b O ⇒ T_t`;
(2) `T_t` and `δ ≠ 0` imply `max h(b_i) ≪ |δ|^{1/2} = N(δ)^{1/4}` (the paper states `≪ |δ|`, its proof gives `|δ|^{1/2}` from `κ ≤ 1/(4d)`, and §4.2 needs the exponent `1/2`). -/
structure Sec3Handoff (K : Type) [Field K] [NumberField K] extends CurveData K where
  T : (t : ℕ) → ℤ × ℤ → ℤ × ℤ → (Fin t → K) → Prop
  T_dioph : ∀ t, IsDiophantine K (toCurveData.codedSet (T t))
  T_one : ∀ t (b : Fin t → K), ∃ N : ℕ, 0 < N ∧
    ∀ n₁ n₂, eisDvd N (eisDelta n₁ n₂) → T t n₁ n₂ b
  T_two : ∀ t, ∃ C : ℝ, ∀ n₁ n₂ (b : Fin t → K), T t n₁ n₂ b → eisDelta n₁ n₂ ≠ 0 →
    ∀ i, h (b i) ≤ C * Real.sqrt (Real.sqrt (eisNorm (eisDelta n₁ n₂)))

/-! ## Gaps -/

/-- **Gap: Lemma 3.2** (arXiv 2612.08971, p. 16, "translates"). If (1.1) holds for some data
and `κ > 0`, then for every `ε > 0` there are new marks `Θ'` of even cardinality (a disjoint union
of integer translates of `Θ`) and strengthened pole conditions with `h(T) ≤ C' D_{Θ'}(T)^ε` for
all `T` admissible for the new data (the paper proves the stronger `1 + h(T) ≪ D_{Θ'}(T)^ε`). -/
def Gap_Lemma32 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (M : Marks K) (B : PoleBounds K M) (C κ : ℝ),
    0 < C → 0 < κ → HeightHypothesis H M B C κ →
      ∀ ε : ℝ, 0 < ε → ∃ (M' : Marks K) (B' : PoleBounds K M') (C' : ℝ),
        0 < C' ∧ Even M'.Θ.card ∧ HeightHypothesis H M' B' C' ε

/-- The conclusions of **Proposition 3.13** for a relation `C n₁ n₂ T` ("`C(P₁, P₂; T)`",
Definition 3.11) on `Λ × Λ × K`:
* it is Diophantine over `K` (in the point coding);
* if it holds, `T` is admissible (Definition 1.3, original data);
* if it holds and `δ ≠ 0`, the residue characteristic of every contact prime divides `N(δ)`,
  i.e. the rational integer `N(δ)` lies in the prime;
* for every finite `U ∋ 0` there are `s ∈ K` and `N_U > 0` (product of the residue
  characteristics of the contacts of the `s + u`) with `δ ∈ N_U O ⇒ C(P₁, P₂; s + u)` for all `u ∈ U`. -/
def Prop313Holds (H : Type) [Field H] [Algebra K H] (M : Marks K) (B : PoleBounds K M)
    (D : CurveData K) (C : ℤ × ℤ → ℤ × ℤ → K → Prop) : Prop :=
  IsDiophantine K (D.codedSet (t := 1) (fun n₁ n₂ b => C n₁ n₂ (b 0))) ∧
  (∀ n₁ n₂ T, C n₁ n₂ T → Admissible H M B T) ∧
  (∀ n₁ n₂ T, C n₁ n₂ T → eisDelta n₁ n₂ ≠ 0 → ∀ v, IsContactPrime M T v →
    ((eisNorm (eisDelta n₁ n₂) : ℤ) : 𝓞 K) ∈ v.asIdeal) ∧
  (∀ U : Finset K, 0 ∈ U → ∃ (s : K) (N : ℕ), 0 < N ∧
    ∀ n₁ n₂, eisDvd N (eisDelta n₁ n₂) → ∀ u ∈ U, C n₁ n₂ (s + u))

/-- **Gap: Lemma 3.3 + Proposition 3.13** (arXiv 2612.08971, §3.1–§3.4, pp. 17–21, with
Appendix A.1 (Lemmas A.1, A.2, proof of Lemma 3.3) and A.2 (proof of Lemma 3.10)). For any number
field `K`, Galois `H/K` and admissibility data with `|Θ|` even, there are §3.1 curve data and a
relation `C` (Definition 3.11) with the conclusions of Proposition 3.13. Its proof in the paper uses
Lemma 3.6 (formal groups, CM by `ℤ[ζ₃]`), Lemma 3.8 (Chebotarev + the prime-constellation theorem
[KMM+20, Thm. 1.4]), Lemma 3.9, Lemma 3.10 (through Lemma A.3 and [BB26-Th, Thm. A]), Rumely's
Diophantine valuation rings, Siegel's four squares, and [ABHS26, Prop. 3.1] (prime triples). -/
def Gap_Prop313 : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (H : Type) [Field H] [NumberField H] [Algebra K H]
    [FiniteDimensional K H] [IsGalois K H] (M : Marks K) (B : PoleBounds K M),
    Even M.Θ.card → ∃ (D : CurveData K) (C : ℤ × ℤ → ℤ × ℤ → K → Prop), Prop313Holds H M B D C

/-! ## Heights and contact norms -/

/-- `h(x - y) ≤ h(x) + h(y) + log 2`. -/
theorem h_sub_le (x y : K) : h (x - y) ≤ h x + h y + Real.log 2 := by
  have hsub := Height.logHeight₁_sub_le x y
  rw [NumberField.totalWeight_eq_finrank K] at hsub
  have hd : (0 : ℝ) < Module.finrank ℚ K := by exact_mod_cast Module.finrank_pos
  show Height.logHeight₁ (x - y) / Module.finrank ℚ K ≤
    Height.logHeight₁ x / Module.finrank ℚ K + Height.logHeight₁ y / Module.finrank ℚ K +
      Real.log 2
  rw [← add_div, div_le_iff₀ hd, add_mul, div_mul_cancel₀ _ hd.ne']
  linarith [mul_comm (Real.log 2) (Module.finrank ℚ K : ℝ)]

theorem one_le_contactNorm (M : Marks K) (T : K) : 1 ≤ contactNorm M T := by
  unfold contactNorm
  apply one_le_finprod'
  intro v
  apply one_le_finprod'
  intro _
  apply Nat.one_le_iff_ne_zero.mpr
  rw [Ne, Ideal.absNorm_eq_zero_iff]
  exact v.ne_bot

/-- `D_Θ(T) ≤ |N|^d` when every contact prime contains the integer `N ≠ 0`. -/
theorem contactNorm_le (M : Marks K) (T : K) (N : ℤ) (hN : N ≠ 0)
    (hc : ∀ v, IsContactPrime M T v → ((N : 𝓞 K)) ∈ v.asIdeal) :
    contactNorm M T ≤ N.natAbs ^ Module.finrank ℚ K := by
  classical
  unfold contactNorm
  set s : Set (HeightOneSpectrum (𝓞 K)) := {v | IsContactPrime M T v} with hs_def
  change ∏ᶠ v ∈ s, Ideal.absNorm v.asIdeal ≤ _
  by_cases hs : s.Finite
  · rw [finprod_mem_eq_finite_toFinset_prod _ hs]
    exact prod_absNorm_le_of_mem _ N hN (fun v hv => hc v (hs.mem_toFinset.mp hv))
  · rw [finprod_mem_eq_one_of_infinite]
    · exact Nat.one_le_iff_ne_zero.mpr (pow_ne_zero _ (Int.natAbs_ne_zero.mpr hN))
    · have : s ∩ Function.mulSupport (fun v : HeightOneSpectrum (𝓞 K) => Ideal.absNorm v.asIdeal)
          = s := by
        ext v
        simp only [Set.mem_inter_iff, Function.mem_mulSupport, and_iff_left_iff_imp]
        intro _
        rw [Ne, Ideal.absNorm_eq_one_iff]
        exact v.isPrime.ne_top
      rw [this]; exact hs

/-! ## Definition 3.12 and the proof of Proposition 3.1 -/

/-- **Definition 3.12**: `T_t(P₁, P₂, b) :⇔ ∃ s, C(P₁, P₂; s) ∧ ∀ i, C(P₁, P₂; s + b_i)`. -/
def relT (C : ℤ × ℤ → ℤ × ℤ → K → Prop) (t : ℕ) (n₁ n₂ : ℤ × ℤ) (b : Fin t → K) : Prop :=
  ∃ s, C n₁ n₂ s ∧ ∀ i, C n₁ n₂ (s + b i)

/-- The polynomial map `(x, z) ↦ (x_{<2L}, z₀ + e)` used for the `j`-th condition of `T_t`. -/
noncomputable def condMap (L t : ℕ) (j : Fin (t + 1)) :
    Fin (L + L + 1) → MvPolynomial (Fin (L + L + t) ⊕ Fin 1) K :=
  Fin.append (fun l => X (Sum.inl (Fin.castAdd t l)))
    (fun _ => X (Sum.inr 0) + Fin.cases (0 : MvPolynomial _ K)
      (fun i => X (Sum.inl (Fin.natAdd (L + L) i))) j)

theorem eval_condMap (L t : ℕ) (j : Fin (t + 1)) (x : Fin (L + L + t) → K) (z : Fin 1 → K) :
    (fun l => eval (Sum.elim x z) (condMap L t j l)) =
      Fin.append (fun l => x (Fin.castAdd t l))
        (fun _ : Fin 1 => z 0 + Fin.cases (0 : K) (fun i => x (Fin.natAdd (L + L) i)) j) := by
  funext l
  refine Fin.addCases (fun l => ?_) (fun l => ?_) l
  · simp [condMap]
  · simp only [condMap, Fin.append_right, map_add, eval_X, Sum.elim_inr]
    congr 1
    refine Fin.cases ?_ (fun i => ?_) j <;> simp

theorem relT_dioph (D : CurveData K) (C : ℤ × ℤ → ℤ × ℤ → K → Prop)
    (hC : IsDiophantine K (D.codedSet (t := 1) (fun n₁ n₂ b => C n₁ n₂ (b 0)))) (t : ℕ) :
    IsDiophantine K (D.codedSet (relT C t)) := by
  have key := IsDiophantine.of_conj (q := 1) (r := t + 1) (n := fun _ => D.L + D.L + 1)
    (fun _ => D.codedSet (t := 1) (fun n₁ n₂ b => C n₁ n₂ (b 0))) (fun _ => hC)
    (condMap D.L t)
  convert key using 1
  ext c
  simp only [Set.mem_ofPred_eq, eval_condMap]
  constructor
  · rintro ⟨n₁, n₂, b, ⟨s, hs, hsb⟩, rfl⟩
    refine ⟨fun _ => s, fun j => ?_⟩
    refine Fin.cases ?_ (fun i => ?_) j
    · refine ⟨n₁, n₂, fun _ => s, by simpa using hs, ?_⟩
      funext l
      refine Fin.addCases (fun l => ?_) (fun l => ?_) l
      · simp [CurveData.tripleCode]
      · simp [CurveData.tripleCode]
    · refine ⟨n₁, n₂, fun _ => s + b i, by simpa using hsb i, ?_⟩
      funext l
      refine Fin.addCases (fun l => ?_) (fun l => ?_) l
      · simp [CurveData.tripleCode]
      · simp [CurveData.tripleCode]
  · rintro ⟨z, hz⟩
    obtain ⟨n₁, n₂, b0, hb0, hc0⟩ := hz 0
    have hc0' := fin_append_inj hc0
    simp only [Fin.cases_zero, add_zero] at hc0'
    refine ⟨n₁, n₂, fun i => c (Fin.natAdd (D.L + D.L) i), ⟨z 0, ?_, fun i => ?_⟩, ?_⟩
    · have : z 0 = b0 0 := congrFun hc0'.2 0
      rw [this]; exact hb0
    · obtain ⟨n₁', n₂', bi, hbi, hci⟩ := hz i.succ
      have hci' := fin_append_inj hci
      have h12 : Fin.append (D.ptCode n₁') (D.ptCode n₂') = Fin.append (D.ptCode n₁) (D.ptCode n₂) :=
        hci'.1.symm.trans hc0'.1
      obtain ⟨e1, e2⟩ := fin_append_inj h12
      have e1' := D.ptCode_injective e1
      have e2' := D.ptCode_injective e2
      subst e1' e2'
      have := congrFun hci'.2 0
      simp only [Fin.cases_succ] at this
      rw [this]; exact hbi
    · have hfirst : (fun l => c (Fin.castAdd t l)) = Fin.append (D.ptCode n₁) (D.ptCode n₂) :=
        hc0'.1
      conv_lhs => rw [← Fin.append_castAdd_natAdd (f := c)]
      unfold CurveData.tripleCode
      rw [← hfirst]

/-- **Proposition 3.1** from Lemma 3.3 + Proposition 3.13 at even `|Θ|` and `κ ≤ 1/(4d)`:
the paper's "Proof of Proposition 3.1" (p. 21). -/
theorem prop31_of_prop313 (H : Type) [Field H] [Algebra K H] (M : Marks K) (B : PoleBounds K M)
    (C κ : ℝ) (hC : 0 < C) (hκ0 : 0 < κ) (hκ : κ ≤ 1 / (4 * Module.finrank ℚ K))
    (hH : HeightHypothesis H M B C κ) (D : CurveData K) (R : ℤ × ℤ → ℤ × ℤ → K → Prop)
    (hR : Prop313Holds H M B D R) : Nonempty (Sec3Handoff K) := by
  obtain ⟨hRd, hRadm, hRcont, hRwit⟩ := hR
  have hd : 0 < Module.finrank ℚ K := Module.finrank_pos
  -- heights of parameters satisfying `C`
  have hbound : ∀ n₁ n₂ T, R n₁ n₂ T → eisDelta n₁ n₂ ≠ 0 →
      h T ≤ C * Real.sqrt (Real.sqrt (eisNorm (eisDelta n₁ n₂))) := by
    intro n₁ n₂ T hT hδ
    have hN0 : eisNorm (eisDelta n₁ n₂) ≠ 0 := (eisNorm_pos hδ).ne'
    have hle := contactNorm_le M T _ hN0 (hRcont n₁ n₂ T hT hδ)
    have hnat : ((eisNorm (eisDelta n₁ n₂)).natAbs : ℝ) = (eisNorm (eisDelta n₁ n₂) : ℝ) := by
      rw [Nat.cast_natAbs, Int.cast_abs, abs_of_nonneg (by exact_mod_cast eisNorm_nonneg _)]
    have hleR : (contactNorm M T : ℝ) ≤ (eisNorm (eisDelta n₁ n₂) : ℝ) ^ Module.finrank ℚ K := by
      rw [← hnat]; exact_mod_cast hle
    calc h T ≤ C * (contactNorm M T : ℝ) ^ κ := hH T (hRadm n₁ n₂ T hT)
      _ ≤ C * Real.sqrt (Real.sqrt (eisNorm (eisDelta n₁ n₂))) :=
        rpow_le_sqrt_sqrt_of_le hd hC.le (by exact_mod_cast one_le_contactNorm M T)
          (by exact_mod_cast one_le_eisNorm hδ) hleR hκ0.le hκ
  refine ⟨⟨D, relT R, relT_dioph D R hRd, ?_, ?_⟩⟩
  · intro t b
    classical
    obtain ⟨s, N, hN, hsN⟩ := hRwit (insert 0 (Finset.univ.image b)) (Finset.mem_insert_self _ _)
    refine ⟨N, hN, fun n₁ n₂ hdvd => ⟨s, ?_, fun i => ?_⟩⟩
    · simpa using hsN n₁ n₂ hdvd 0 (Finset.mem_insert_self _ _)
    · exact hsN n₁ n₂ hdvd (b i) (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ _)))
  · intro t
    refine ⟨2 * C + Real.log 2, fun n₁ n₂ b hT hδ i => ?_⟩
    exact prop31_two_core h (Real.log 2) C (Real.log_nonneg one_le_two) h_sub_le
      (fun p => Real.sqrt (Real.sqrt (eisNorm p))) (fun p hp => one_le_sqrt_sqrt_eisNorm hp) R hbound n₁ n₂ b
      hT hδ i

/-- **Proposition 3.1** (the §3 → §4 handoff) from the height hypothesis (1.1) for arbitrary data
and `κ > 0`, given the two §3 Gaps. -/
theorem prop31 (g32 : Gap_Lemma32) (g313 : Gap_Prop313)
    (H : Type) [Field H] [NumberField H] [Algebra K H] [FiniteDimensional K H] [IsGalois K H]
    (M : Marks K) (B : PoleBounds K M) (C κ : ℝ) (hC : 0 < C) (hκ : 0 < κ)
    (hH : HeightHypothesis H M B C κ) : Nonempty (Sec3Handoff K) := by
  have hd : (0 : ℝ) < Module.finrank ℚ K := by exact_mod_cast Module.finrank_pos
  obtain ⟨M', B', C', hC', hev, hH'⟩ :=
    g32 K H M B C κ hC hκ hH (1 / (4 * Module.finrank ℚ K)) (div_pos one_pos (by linarith))
  obtain ⟨D, R, hR⟩ := g313 K H M' B' hev
  exact prop31_of_prop313 H M' B' C' _ hC' (div_pos one_pos (by linarith)) le_rfl hH' D R hR

/-- §3 handoff with the Corollary 1.4 data: if `κ ≤ 1/(4d)` and `|Θ|` is even (Lemma 5.1 gives
`κ = 1/(4d)` and `Θ = {0,…,5}`), Lemma 3.2 is not needed. -/
theorem prop31_small_kappa (g313 : Gap_Prop313)
    (H : Type) [Field H] [NumberField H] [Algebra K H] [FiniteDimensional K H] [IsGalois K H]
    (M : Marks K) (B : PoleBounds K M) (hev : Even M.Θ.card) (C κ : ℝ) (hC : 0 < C) (hκ0 : 0 < κ)
    (hκ : κ ≤ 1 / (4 * Module.finrank ℚ K))
    (hH : HeightHypothesis H M B C κ) : Nonempty (Sec3Handoff K) := by
  obtain ⟨D, R, hR⟩ := g313 K H M B hev
  exact prop31_of_prop313 H M B C κ hC hκ0 hκ hH D R hR

end H10NumberFields
