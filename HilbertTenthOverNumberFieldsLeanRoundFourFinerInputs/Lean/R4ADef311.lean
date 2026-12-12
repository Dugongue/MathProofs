import Mathproof.H10NumberFields.R4AValLemmas

/-!
# `R3A.Gap_Def311` reduced to its Diophantine clause

arXiv 2612.08971, Definition 3.11 and the proof of Proposition 3.13 (pp. 20–21).

The relation `Cc` of Definition 3.11 is defined here explicitly (`Def311.Cc`): there are `y ∈ K` and
`|Θ|` rows of decompositions `[3]P_j = U_ij + V_ij` in `Λ` (`U_i0, V_i0 ≠ 0_E`) such that `R(T) ≠ 0`
and at every place `w ∉ S_c` of `M` with `w(R(T))` odd some `Gal(M/K)`-conjugate of some row has all
ten entries `ξ(U_ij), ξ(V_ij^σ), B_ij - C_ij, B_i1² - B_i2, f(y)` in `m_w` (the condition of
Lemma 3.10 over `M` on the array of all conjugate rows, `g = R(T)`).

Proved here (`gap_Def311_of_dioph`): `R3A.Gap_Def311` from the single sub-gap
`Gap_Def311Dioph` (this `Cc` is Diophantine over `K` in the point coding, given Lemma 3.10 over `M`).
All three logical clauses are proved:
* `Cc ∧ StrongAdm ⇒` contacts split in `H` (row entry `f(y)`, `exists_root_of_inMax`, Dedekind–
  Kummer as stated in `Gap_FrobSplit`, unramified parity `odd_ord_Rpol_iff`);
* `Cc ∧ StrongAdm ∧ δ ≠ 0 ⇒ N(δ) ∈ v` (successful conjugate row at `w`, moved to the conjugate place
  `τ⁻¹ w`, Lemma 3.6(1), `N(δ) = δ δ̄`);
* the witness converse (Lemma 3.6(2) at one place per contact, Galois transitivity on places,
  CRT for `y` over the contacts, default rows `[3]P_j = P_j + [2]P_j`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R4A

open NumberField IsDedekindDomain Polynomial
open scoped Pointwise

namespace Def311

variable {K : Type} [Field K] [NumberField K]

variable (D : R3A.RankOneData K)

/-- The ten entries of one row of Definition 3.11. -/
noncomputable def row (f : Polynomial (𝓞 K)) (c d : Fin 3 → ℤ × ℤ) (y : K) : Fin 10 → D.M :=
  ![R3A.xiF (D.pt (c 0)), R3A.xiF (D.pt (c 1)), R3A.xiF (D.pt (c 2)),
    D.σ (R3A.xiF (D.pt (d 0))), D.σ (R3A.xiF (D.pt (d 1))), D.σ (R3A.xiF (D.pt (d 2))),
    D.Bq c 1 - D.Cq d 1, D.Bq c 2 - D.Cq d 2, D.Bq c 1 ^ 2 - D.Bq c 2,
    algebraMap K D.M (f.eval₂ (algebraMap (𝓞 K) K) y)]

/-- **Definition 3.11** (the part not involving the admissibility shape): the relation
`C(P₁, P₂; T)` for `P_j = [n_j]P₀`, with the exceptional set `Sc` of Lemma 3.10 over `M` and the
monic polynomial `f` of the splitting condition. -/
def Cc (Sc : Finset (HeightOneSpectrum (𝓞 D.M))) (Mk : Marks K) (f : Polynomial (𝓞 K))
    (n₁ n₂ : ℤ × ℤ) (T : K) : Prop :=
  ∃ (y : K) (c d : Fin Mk.Θ.card → Fin 3 → ℤ × ℤ),
    (∀ i j, c i j + d i j = (3 : ℤ) • R3A.idx3 n₁ n₂ j) ∧ (∀ i, c i 0 ≠ 0 ∧ d i 0 ≠ 0) ∧
    Rpol Mk T ≠ 0 ∧
    ∀ w : HeightOneSpectrum (𝓞 D.M), w ∉ Sc →
      Odd (ord D.M w (algebraMap K D.M (Rpol Mk T))) →
        ∃ (i : Fin Mk.Θ.card) (τ : D.M ≃ₐ[K] D.M),
          ∀ k, R2D.InMax D.M w (τ (row D f (c i) (d i) y k))

theorem localCong_of_row {w : HeightOneSpectrum (𝓞 D.M)} {n₁ n₂ : ℤ × ℤ}
    {c d : Fin 3 → ℤ × ℤ} {f : Polynomial (𝓞 K)} {y : K}
    (hcd : ∀ j, c j + d j = (3 : ℤ) • R3A.idx3 n₁ n₂ j) (hc : c 0 ≠ 0) (hd : d 0 ≠ 0)
    (h : ∀ k, R2D.InMax D.M w (row D f c d y k)) : D.LocalCong w n₁ n₂ := by
  refine ⟨c, d, hcd, hc, hd, fun j => ?_, h 6, h 7, h 8⟩
  fin_cases j
  · exact ⟨h 0, h 3⟩
  · exact ⟨h 1, h 4⟩
  · exact ⟨h 2, h 5⟩

theorem row_of_localCong {w : HeightOneSpectrum (𝓞 D.M)} {c d : Fin 3 → ℤ × ℤ}
    {f : Polynomial (𝓞 K)} {y : K}
    (hl : ∀ j, R2D.InMax D.M w (R3A.xiF (D.pt (c j))) ∧
      R2D.InMax D.M w (D.σ (R3A.xiF (D.pt (d j)))))
    (h6 : R2D.InMax D.M w (D.Bq c 1 - D.Cq d 1)) (h7 : R2D.InMax D.M w (D.Bq c 2 - D.Cq d 2))
    (h8 : R2D.InMax D.M w (D.Bq c 1 ^ 2 - D.Bq c 2))
    (h9 : R2D.InMax D.M w (algebraMap K D.M (f.eval₂ (algebraMap (𝓞 K) K) y))) :
    ∀ k, R2D.InMax D.M w (row D f c d y k) := by
  intro k
  fin_cases k
  · exact (hl 0).1
  · exact (hl 1).1
  · exact (hl 2).1
  · exact (hl 0).2
  · exact (hl 1).2
  · exact (hl 2).2
  · exact h6
  · exact h7
  · exact h8
  · exact h9

end Def311

/-- **Gap: the Diophantine clause of Definition 3.11** (arXiv 2612.08971, Prop. 3.13 proof, first
sentence: "The relation is Diophantine by Lemma 3.10 and the preceding local descriptions"; §3.1,
l.1213–1218). Given the exceptional set `Sc` of Lemma 3.10 over `M` (with the Diophantine array
conditions for all dimensions), `Def311.Cc` is Diophantine over `K` in the point coding: the
indices are points of `Λ` (Diophantine, `D.Coding`), `c + d = 3·idx` is the group law, the entries
are rational functions of the point coordinates with fixed `K`-linear `Gal(M/K)`-conjugations, and
the array of the `|Θ| · |Gal(M/K)|` conjugate rows is fed to Lemma 3.10 over `M` and restricted to
`K` (Weil restriction, `R2C.diophPred_weilRes`). Pure coding: no arithmetic input. -/
def Gap_Def311Dioph : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : R3A.RankOneData K) (hc : D.Coding)
    (Sc : Finset (HeightOneSpectrum (𝓞 D.M))),
    (∀ q r : ℕ, 0 < q → IsDiophantine D.M {x | R2D.Lemma310Cond D.M (↑Sc) q r x}) →
    ∀ (Mk : Marks K) (f : Polynomial (𝓞 K)),
      IsDiophantine K ((D.toCurveData hc).codedSet (t := 1)
        (fun n₁ n₂ b => Def311.Cc D Sc Mk f n₁ n₂ (b 0)))

section Aux

variable {K : Type} [Field K] [NumberField K]

/-- Deep poles: no contact and even `v(R(T))`. -/
theorem pole_facts (Mk : Marks K) (v : HeightOneSpectrum (𝓞 K)) {T : K} (hT : T ∉ Mk.Θ)
    (h : ord K v T ≤ -((1 + ∑ θ ∈ Mk.Θ, (ord K v θ).natAbs : ℕ) : ℤ)) (hev : Even Mk.Θ.card) :
    ¬ IsContactPrime Mk T v ∧ Even (ord K v (Rpol Mk T)) := by
  push_cast at h
  have hsum0 : (0 : ℤ) ≤ ∑ x ∈ Mk.Θ, |ord K v x| := Finset.sum_nonneg (fun _ _ => abs_nonneg _)
  have hneg : ord K v T < 0 := by linarith
  have hlt : ∀ θ ∈ Mk.Θ, θ ≠ 0 → ord K v T < ord K v θ := by
    intro θ hθ _
    have h2 : |ord K v θ| ≤ ∑ x ∈ Mk.Θ, |ord K v x| :=
      Finset.single_le_sum (f := fun x => |ord K v x|) (fun _ _ => abs_nonneg _) hθ
    have h3 := neg_abs_le (ord K v θ)
    linarith
  obtain ⟨h1, h2⟩ := ord_Rpol_of_pole Mk v hT hneg hlt
  refine ⟨?_, ?_⟩
  · rintro ⟨_, θ, hθ, hpos, _⟩
    rw [h1 θ hθ] at hpos
    exact absurd hpos (not_lt.mpr hneg.le)
  · rw [h2]
    obtain ⟨k, hk⟩ := hev
    exact ⟨k * ord K v T, by rw [hk]; push_cast; ring⟩

variable {M : Type} [Field M] [NumberField M]

theorem val_omega_le (w : HeightOneSpectrum (𝓞 M)) {ω : M} (hω : ω ^ 2 + ω + 1 = 0) :
    w.valuation M ω ≤ 1 := by
  have h3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have h : w.valuation M ω ^ 3 = 1 := by rw [← map_pow, h3, map_one]
  by_contra hg
  push Not at hg
  exact absurd h (ne_of_gt (one_lt_pow₀ hg (by norm_num)))

theorem val_eis_le (w : HeightOneSpectrum (𝓞 M)) {ω : M} (hω : ω ^ 2 + ω + 1 = 0)
    (k₁ k₂ : ℤ) (e : ℕ) : w.valuation M ((k₁ : M) + (k₂ : M) * ω ^ e) ≤ 1 := by
  refine Valuation.map_add_le _ (val_intCast_le_one w k₁) ?_
  rw [map_mul, map_pow]
  exact mul_le_one' (val_intCast_le_one w k₂) (pow_le_one' (val_omega_le w hω) e)

end Aux

set_option maxHeartbeats 1000000 in
open Def311 in
/-- **`Gap_Def311` from its Diophantine clause.** -/
theorem gap_Def311_of_dioph (gD : Gap_Def311Dioph) : R3A.Gap_Def311 := by
  intro g310 g36a g36b gFr K _ _ H _ _ _ _ _ Mk B D hc hev
  classical
  obtain ⟨f, Sf, hfm, hfS⟩ := gFr K H
  obtain ⟨Sc, hSc⟩ := g310 D.M
  -- the bad places of `M`: `Sc` and the divisors of `6 a σ(a)`
  let a' : 𝓞 D.M := ⟨D.a, D.a_int⟩
  let sa' : 𝓞 D.M := ⟨D.σ D.a, D.a_int.map ((D.σ : D.M →ₐ[K] D.M).restrictScalars ℤ)⟩
  have ha' : a' ≠ 0 := fun h => D.ha (congrArg (algebraMap (𝓞 D.M) D.M) h |>.trans (map_zero _))
  have hsa' : sa' ≠ 0 := fun h => D.ha (D.σ.injective
    ((congrArg (algebraMap (𝓞 D.M) D.M) h).trans ((map_zero _).trans (map_zero D.σ).symm)))
  have h6 : (6 : 𝓞 D.M) ≠ 0 := by
    intro h
    have := congrArg (algebraMap (𝓞 D.M) D.M) h
    rw [map_ofNat, map_zero] at this
    norm_num at this
  let r6 : 𝓞 D.M := 6 * a' * sa'
  have hr6 : r6 ≠ 0 := mul_ne_zero (mul_ne_zero h6 ha') hsa'
  let BadM : Finset (HeightOneSpectrum (𝓞 D.M)) := Sc ∪ supp hr6
  let S : Finset (HeightOneSpectrum (𝓞 K)) :=
    Mk.S₀ ∪ Sf ∪ NumberField.Chebotarev.ramifiedPrimes K D.M ∪
      BadM.image (HeightOneSpectrum.under (𝓞 K))
  let b' : HeightOneSpectrum (𝓞 K) → ℕ := fun v => 1 + ∑ θ ∈ Mk.Θ, (ord K v θ).natAbs
  have hS0 : ∀ v, v ∉ S → v ∉ Mk.S₀ := fun v hv h => hv (by simp [S, h])
  have hSf : ∀ v, v ∉ S → v ∉ Sf := fun v hv h => hv (by simp [S, h])
  have hSram : ∀ v, v ∉ S → v ∉ NumberField.Chebotarev.ramifiedPrimes K D.M :=
    fun v hv h => hv (by simp [S, h])
  have hSbad : ∀ (v : HeightOneSpectrum (𝓞 K)) (w : HeightOneSpectrum (𝓞 D.M)),
      w.asIdeal.LiesOver v.asIdeal → v ∉ S → w ∉ BadM := by
    intro v w hw hv hwB
    apply hv
    have : HeightOneSpectrum.under (𝓞 K) w = v := under_eq_of_liesOver v w
    rw [← this]
    exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ hwB)
  have hgoodAt : ∀ w : HeightOneSpectrum (𝓞 D.M), w ∉ BadM → D.GoodAt w := by
    intro w hw
    have hr : r6 ∉ w.asIdeal := fun h => hw (Finset.mem_union_right _ ((mem_supp hr6 w).mpr h))
    have h1 : (6 : 𝓞 D.M) ∉ w.asIdeal := fun h => hr (w.asIdeal.mul_mem_right _
      (w.asIdeal.mul_mem_right _ h))
    have h2 : a' ∉ w.asIdeal := fun h => hr (w.asIdeal.mul_mem_right _
      (w.asIdeal.mul_mem_left _ h))
    have h3 : sa' ∉ w.asIdeal := fun h => hr (w.asIdeal.mul_mem_left _ h)
    refine ⟨?_, ?_, ?_⟩
    · have := R2D.ord_alg_eq_zero w h1
      rwa [map_ofNat] at this
    · have := R2D.ord_alg_eq_zero w h2
      have e : algebraMap (𝓞 D.M) D.M a' = D.a := rfl
      rwa [e] at this
    · have := R2D.ord_alg_eq_zero w h3
      have e : algebraMap (𝓞 D.M) D.M sa' = D.σ D.a := rfl
      rwa [e] at this
  -- contacts of strongly admissible `T` lie outside `S`
  have hcontS : ∀ T, R2D.StrongAdm Mk B S b' T → ∀ v, IsContactPrime Mk T v → v ∉ S :=
    fun T hSA v hv hvS => (pole_facts Mk v hSA.1 (hSA.2.2.2 v hvS) hev).1 hv
  -- at a contact `v`, a place `w | v` with `w ∉ Sc` and `w(R(T))` odd
  have hplace : ∀ T, R2D.StrongAdm Mk B S b' T → ∀ v, IsContactPrime Mk T v →
      ∃ w : HeightOneSpectrum (𝓞 D.M), w.asIdeal.LiesOver v.asIdeal ∧ w ∉ Sc ∧
        Odd (ord D.M w (algebraMap K D.M (Rpol Mk T))) := by
    intro T hSA v hv
    have hvS := hcontS T hSA v hv
    obtain ⟨w, hw⟩ := exists_place_over (M := D.M) v
    refine ⟨w, hw, fun h => hSbad v w hw hvS (Finset.mem_union_left _ h), ?_⟩
    rw [ord_algebraMap v w, ramIdx_eq_one_of_notMem v (hSram v hvS) w, Nat.cast_one, one_mul]
    exact (odd_ord_Rpol_iff Mk v hv.1 hSA.1 hev).mpr hv
  refine ⟨S, b', Cc D Sc Mk f, fun x hx => by simp [S, hx],
    gD K D hc Sc (fun q r hq => (hSc q r hq).1) Mk f, ?_, ?_, ?_⟩
  · -- contacts split in `H`
    rintro n₁ n₂ T ⟨y, c, d, -, -, -, hrows⟩ hSA v hv
    have hvS := hcontS T hSA v hv
    obtain ⟨w, hw, hwSc, hodd⟩ := hplace T hSA v hv
    obtain ⟨i, τ, hrow⟩ := hrows w hwSc hodd
    have h9 : R2D.InMax D.M w (τ (algebraMap K D.M (f.eval₂ (algebraMap (𝓞 K) K) y))) := hrow 9
    rw [AlgEquiv.commutes, inMax_algebraMap_iff v w] at h9
    obtain ⟨y', hy'⟩ := exists_root_of_inMax v hfm h9
    exact (hfS v (hSf v hvS)).mpr ⟨y', hy'⟩
  · -- `N(δ)` lies in every contact
    rintro n₁ n₂ T ⟨y, c, d, hcd, hne, -, hrows⟩ hSA _ v hv
    have hvS := hcontS T hSA v hv
    obtain ⟨w, hw, hwSc, hodd⟩ := hplace T hSA v hv
    obtain ⟨i, τ, hrow⟩ := hrows w hwSc hodd
    obtain ⟨w', hw'⟩ := exists_place_smul τ w
    haveI : w'.asIdeal.LiesOver v.asIdeal := liesOver_of_smul τ hw' v
    have hrow' : ∀ k, R2D.InMax D.M w' (row D f (c i) (d i) y k) :=
      fun k => (inMax_smul_iff τ hw' _).mp (hrow k)
    have hloc := localCong_of_row D (hcd i) (hne i).1 (hne i).2 hrow'
    have hδ := g36a K D w' n₁ n₂ (hgoodAt w' (hSbad v w' inferInstance hvS)) hloc
    -- `N(δ) = δ · δ̄`
    set δ := eisDelta n₁ n₂
    have hnorm : ((eisNorm δ : ℤ) : D.M) =
        D.eisM δ * ((δ.1 : D.M) + (δ.2 : D.M) * D.ω ^ 2) := by
      simp only [eisNorm, R3A.RankOneData.eisM]
      push_cast
      linear_combination (-(δ.1 : D.M) * (δ.2 : D.M) - (δ.2 : D.M) ^ 2 * (D.ω - 1)) * D.hω
    have hN : R2D.InMax D.M w' ((eisNorm δ : ℤ) : D.M) := by
      rw [hnorm]; exact inMax_mul w' hδ (val_eis_le w' D.hω δ.1 δ.2 2)
    have hN' : R2D.InMax D.M w' (algebraMap K D.M (algebraMap (𝓞 K) K ((eisNorm δ : ℤ) : 𝓞 K))) := by
      simpa using hN
    rw [inMax_algebraMap_iff v w', inMax_alg_iff] at hN'
    exact hN'
  · -- witnesses
    intro n₁ n₂ T hSA hBC hgood N hN hNv
    obtain ⟨F, hFcard, hF⟩ := hBC
    have hdef : ∀ j, R3A.idx3 n₁ n₂ j + (2 : ℤ) • R3A.idx3 n₁ n₂ j =
        (3 : ℤ) • R3A.idx3 n₁ n₂ j := by
      intro j; rw [show (3 : ℤ) = 1 + 2 by norm_num, add_smul, one_smul]
    have hdef0 : R3A.idx3 n₁ n₂ 0 ≠ 0 ∧ (2 : ℤ) • R3A.idx3 n₁ n₂ 0 ≠ 0 := by
      simp [R3A.idx3]
    -- per-place data (junk at non-contacts)
    have hdata : ∀ v : HeightOneSpectrum (𝓞 K), ∃ (w : HeightOneSpectrum (𝓞 D.M))
        (c d : Fin 3 → ℤ × ℤ) (yv : 𝓞 K), w.asIdeal.LiesOver v.asIdeal ∧
        (∀ j, c j + d j = (3 : ℤ) • R3A.idx3 n₁ n₂ j) ∧ c 0 ≠ 0 ∧ d 0 ≠ 0 ∧
        (IsContactPrime Mk T v →
          (∀ j, R2D.InMax D.M w (R3A.xiF (D.pt (c j))) ∧
            R2D.InMax D.M w (D.σ (R3A.xiF (D.pt (d j))))) ∧
          R2D.InMax D.M w (D.Bq c 1 - D.Cq d 1) ∧ R2D.InMax D.M w (D.Bq c 2 - D.Cq d 2) ∧
          R2D.InMax D.M w (D.Bq c 1 ^ 2 - D.Bq c 2) ∧ f.eval yv ∈ v.asIdeal) := by
      intro v
      by_cases hv : IsContactPrime Mk T v
      · obtain ⟨hvS, hsplH, -, w, hwl, hgw, hnc⟩ := hgood v hv
        have hδ : R2D.InMax D.M w (D.eisM (eisDelta n₁ n₂)) := by
          obtain ⟨⟨k₁, hk₁⟩, ⟨k₂, hk₂⟩⟩ := hN
          have he : D.eisM (eisDelta n₁ n₂) =
              algebraMap K D.M (N : K) * ((k₁ : D.M) + (k₂ : D.M) * D.ω ^ 1) := by
            simp only [R3A.RankOneData.eisM, hk₁, hk₂, map_natCast, pow_one]
            push_cast; ring
          rw [he]
          refine inMax_mul w ?_ (val_eis_le w D.hω k₁ k₂ 1)
          rw [inMax_algebraMap_iff v w]
          have := (inMax_alg_iff v (N : 𝓞 K)).mpr (hNv v hv)
          simpa using this
        obtain ⟨c, d, hcd, hc, hd, hloc, h6', h7', h8'⟩ := g36b K D w n₁ n₂ hgw hnc hδ
        have hvS' : v ∉ Sf := hSf v hvS
        obtain ⟨yv, hyv⟩ := (hfS v hvS').mp hsplH
        exact ⟨w, c, d, yv, hwl, hcd, hc, hd, fun _ => ⟨hloc, h6', h7', h8', hyv⟩⟩
      · obtain ⟨w, hw⟩ := exists_place_over (M := D.M) v
        exact ⟨w, R3A.idx3 n₁ n₂, (2 : ℤ) • R3A.idx3 n₁ n₂, 0, hw, hdef, hdef0.1, hdef0.2,
          fun h => absurd h hv⟩
    choose wv cv dv yv hwl hcdv hcv hdv hspec using hdata
    -- CRT for `y` over the contacts
    let C : Finset (HeightOneSpectrum (𝓞 K)) := F.filter (fun v => IsContactPrime Mk T v)
    obtain ⟨y0, hy0⟩ := IsDedekindDomain.exists_forall_sub_mem_ideal (s := C)
      (fun v => v.asIdeal) (fun _ => 1) (fun v _ => v.prime)
      (fun v _ v' _ h => fun e => h (HeightOneSpectrum.ext e)) (fun v => yv v.1)
    have hfy0 : ∀ v, IsContactPrime Mk T v → f.eval y0 ∈ v.asIdeal := by
      intro v hv
      have hvC : v ∈ C := Finset.mem_filter.mpr ⟨hF v hv, hv⟩
      have h1 : y0 - yv v ∈ v.asIdeal := by simpa using hy0 v hvC
      obtain ⟨g, hg⟩ := Polynomial.sub_dvd_eval_sub y0 (yv v) f
      have h2 : f.eval y0 - f.eval (yv v) ∈ v.asIdeal := by
        rw [hg]; exact v.asIdeal.mul_mem_right _ h1
      have h3 := v.asIdeal.add_mem h2 (hspec v hv).2.2.2.2
      simpa using h3
    -- the rows
    let rowC : Fin Mk.Θ.card → Fin 3 → ℤ × ℤ := fun i =>
      if h : (i : ℕ) < F.card then cv (F.equivFin.symm ⟨i, h⟩) else R3A.idx3 n₁ n₂
    let rowD : Fin Mk.Θ.card → Fin 3 → ℤ × ℤ := fun i =>
      if h : (i : ℕ) < F.card then dv (F.equivFin.symm ⟨i, h⟩) else (2 : ℤ) • R3A.idx3 n₁ n₂
    have hrel : ∀ i j, rowC i j + rowD i j = (3 : ℤ) • R3A.idx3 n₁ n₂ j := by
      intro i j
      by_cases h : (i : ℕ) < F.card
      · simp only [rowC, rowD, dif_pos h]; exact hcdv _ j
      · simp only [rowC, rowD, dif_neg h]; exact hdef j
    have hne : ∀ i, rowC i 0 ≠ 0 ∧ rowD i 0 ≠ 0 := by
      intro i
      by_cases h : (i : ℕ) < F.card
      · simp only [rowC, rowD, dif_pos h]; exact ⟨hcv _, hdv _⟩
      · simp only [rowC, rowD, dif_neg h]; exact hdef0
    refine ⟨algebraMap (𝓞 K) K y0, rowC, rowD, hrel, hne, Rpol_ne_zero hSA.1, ?_⟩
    intro w hwSc hodd
    set v := HeightOneSpectrum.under (𝓞 K) w with hvdef
    haveI hwv : w.asIdeal.LiesOver v.asIdeal := liesOver_under w
    rw [ord_algebraMap v w] at hodd
    have hvS : v ∉ S := by
      intro hvS
      have hev' := (pole_facts Mk v hSA.1 (hSA.2.2.2 v hvS) hev).2
      exact (Int.not_odd_iff_even.mpr (hev'.mul_left _)) hodd
    have hcont : IsContactPrime Mk T v :=
      (odd_ord_Rpol_iff Mk v (hS0 v hvS) hSA.1 hev).mp (Int.odd_mul.mp hodd).2
    have hvF := hF v hcont
    let i : Fin Mk.Θ.card := Fin.castLE hFcard (F.equivFin ⟨v, hvF⟩)
    have hi : (i : ℕ) < F.card := (F.equivFin ⟨v, hvF⟩).2
    have hsymm : F.equivFin.symm ⟨i, hi⟩ = ⟨v, hvF⟩ := by
      rw [show (⟨i, hi⟩ : Fin F.card) = F.equivFin ⟨v, hvF⟩ from Fin.ext rfl]
      exact Equiv.symm_apply_apply _ _
    have hci : rowC i = cv v := by simp only [rowC, dif_pos hi, hsymm]
    have hdi : rowD i = dv v := by simp only [rowD, dif_pos hi, hsymm]
    haveI := hwl v
    obtain ⟨τ, hτ⟩ := exists_smul_of_liesOver v w (wv v)
    refine ⟨i, τ, fun k => (inMax_smul_iff τ hτ _).mpr ?_⟩
    rw [hci, hdi]
    obtain ⟨hloc, h6', h7', h8', -⟩ := hspec v hcont
    refine row_of_localCong D hloc h6' h7' h8' ?_ k
    rw [eval₂_at_apply, inMax_algebraMap_iff v (wv v), inMax_alg_iff]
    exact hfy0 v hcont

end R4A
end H10NumberFields

#print axioms H10NumberFields.R4A.gap_Def311_of_dioph
