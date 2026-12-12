import Mathproof.H10NumberFields.R3AShape

/-!
# Round 8: spike — `O_K`-dilations suffice for Lemma 3.8

`R2D.Gap_KMM20` asks for constellations `β + k·B` with `k` a **positive rational integer**
([KMMSY, Thm 1.4]). The only consumer is `R3A.lemma38'` → `R3A.witness'`. This spike shows that
the consumer accepts the weaker statement `Gap_KMM20_OK`, in which the dilation `k` is any
nonzero **totally positive element of `𝓞 K`**:

* `gap_KMM20_OK_of_KMM20 : R2D.Gap_KMM20 → Gap_KMM20_OK` (so `Gap_KMM20_OK` is weaker);
* `witness'_OK` : the witness clause of Prop 3.13 from `Gap_KMM20_OK` (proof of `R3A.witness'`
  with `k : 𝓞 K`; the only changes are `ord(k) ≥ 0` and `τ(k) > 0`);
* `gap_Prop313_of_subgaps'_OK` : `R3A.Gap_Prop313`-assembly with `Gap_KMM20_OK`.

Why it matters: with `O_K`-dilations the Solymosi/Tao hypergraph encoding has vertex classes
`G = 𝓞 K / N` and face maps `x ↦ ∑ (s_i - s_j) x_i` that are bijective after rescaling by units of
`G`, exactly as in atlas-lean's `RelativeSzemeredi` (coefficients `j - i` in `ZMod N`). The relative
multidimensional Szemerédi step then follows the atlas/CFZ route (dense model + relative simplex
counting + a dense count from gdahia's `partite_hypergraph_removal`) instead of [KMMSY, §5].
-/

set_option autoImplicit false

noncomputable section

namespace H10NumberFields
namespace R8SB

open NumberField IsDedekindDomain R3A

/-- **`Gap_KMM20` with `𝓞 K`-dilations** (weaker than [KMMSY, Thm 1.4]): a set of prime
elements of positive relative upper density contains `β + k·B` for every finite `B`, with
`k ∈ 𝓞 K` nonzero and totally positive. -/
def Gap_KMM20_OK : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (P : Set (𝓞 K)), (∀ π ∈ P, Prime π) →
    R2D.PosRelUpperDensity K P → ∀ B : Finset (𝓞 K), ∃ β k : 𝓞 K, k ≠ 0 ∧ R2D.IsTotPos K k ∧
      ∀ b ∈ B, β + k * b ∈ P

/-- The `ℕ`-dilation statement implies the `𝓞 K`-dilation statement. -/
theorem gap_KMM20_OK_of_KMM20 (g : R2D.Gap_KMM20) : Gap_KMM20_OK := by
  intro K _ _ P hP hd B
  obtain ⟨β, k, hk, hB⟩ := g K P hP hd B
  refine ⟨β, (k : 𝓞 K), ?_, ?_, hB⟩
  · exact_mod_cast hk.ne'
  · intro τ
    simp only [map_natCast]
    exact_mod_cast hk

section Witness

variable {K : Type} [Field K] [NumberField K]

theorem lemma38'_OK (gK : Gap_KMM20_OK) {H : Type} [Field H] [Algebra K H] {M : Marks K}
    {B : PoleBounds K M} (X : Sec3Setup' H M B) (Bs : Finset (𝓞 K)) :
    ∃ β k : 𝓞 K, k ≠ 0 ∧ R2D.IsTotPos K k ∧ ∀ b ∈ Bs, Prime (β + k * b) ∧
      R2D.IsTotPos K (β + k * b) ∧
      ∀ v : HeightOneSpectrum (𝓞 K), β + k * b ∈ v.asIdeal → X.good v :=
  gK K {π : 𝓞 K | Prime π ∧ R2D.IsTotPos K π ∧
      ∀ v : HeightOneSpectrum (𝓞 K), π ∈ v.asIdeal → X.good v}
    (fun _ hπ => hπ.1) X.density Bs

/-- **`R3A.witness'` from the `𝓞 K`-dilation statement.** -/
theorem witness'_OK (gK : Gap_KMM20_OK) {H : Type} [Field H] [Algebra K H] {M : Marks K}
    {B : PoleBounds K M} (X : Sec3Setup' H M B) (U : Finset K) :
    ∃ (s : K) (N : ℕ), 0 < N ∧ ∀ n₁ n₂, eisDvd N (eisDelta n₁ n₂) → ∀ u ∈ U,
      X.C n₁ n₂ (s + u) := by
  classical
  set Z : Finset K := (U ×ˢ M.Θ).image (fun p => p.1 - p.2) with hZ
  obtain ⟨y, hy0, hy⟩ := R2D.exists_nat_integral_multiple Z
  set E : ℕ := ∏ w ∈ X.S, (Ideal.absNorm w.asIdeal) ^ (X.b' w + B.b w) with hE
  have hNv0 : ∀ w : HeightOneSpectrum (𝓞 K), Ideal.absNorm w.asIdeal ≠ 0 := by
    intro w
    rw [Ne, Ideal.absNorm_eq_zero_iff]
    exact w.ne_bot
  have hE0 : E ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun w _ => pow_ne_zero _ (hNv0 w))
  set Dn : ℕ := y * E with hDn
  have hDn0 : Dn ≠ 0 := Nat.mul_ne_zero hy0.ne' hE0
  have hDK : (Dn : K) ≠ 0 := Nat.cast_ne_zero.mpr hDn0
  have hint : ∀ z ∈ Z, IsIntegral ℤ ((Dn : K) * z) := by
    intro z hz
    have : (Dn : K) * z = (E : K) * ((y : K) * z) := by rw [hDn]; push_cast; ring
    rw [this]
    have hEI : IsIntegral ℤ (E : K) := by
      have := isIntegral_algebraMap (R := ℤ) (A := K) (x := (E : ℤ))
      simpa using this
    exact hEI.mul (hy z hz)
  have hDord : ∀ v ∈ X.S, ((X.b' v + B.b v : ℕ) : ℤ) ≤ ord K v (Dn : K) := by
    intro v hv
    have hNvmem : ((Ideal.absNorm v.asIdeal : ℕ) : 𝓞 K) ∈ v.asIdeal := Ideal.absNorm_mem _
    have hNvK : ((Ideal.absNorm v.asIdeal : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (hNv0 v)
    have h1 : 1 ≤ ord K v ((Ideal.absNorm v.asIdeal : ℕ) : K) := by
      have := R2D.one_le_ord_alg v (r := ((Ideal.absNorm v.asIdeal : ℕ) : 𝓞 K))
        (Nat.cast_ne_zero.mpr (hNv0 v)) hNvmem
      rwa [map_natCast] at this
    set R : ℕ := ∏ w ∈ X.S.erase v, (Ideal.absNorm w.asIdeal) ^ (X.b' w + B.b w) with hR
    have hR0 : R ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun w _ => pow_ne_zero _ (hNv0 w))
    have hEsplit : E = (Ideal.absNorm v.asIdeal) ^ (X.b' v + B.b v) * R := by
      rw [hE, hR]; exact (Finset.mul_prod_erase _ _ hv).symm
    have hDsplit : (Dn : K) = ((Ideal.absNorm v.asIdeal : ℕ) : K) ^ (X.b' v + B.b v) *
        ((y * R : ℕ) : K) := by
      rw [hDn, hEsplit]; push_cast; ring
    have hyR : ((y * R : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.mul_ne_zero hy0.ne' hR0)
    rw [hDsplit, R2D.ord_mul v (pow_ne_zero _ hNvK) hyR, R2D.ord_pow v hNvK]
    have h2 := R2D.ord_natCast_nonneg (K := K) v (y * R)
    have h3 : ((X.b' v + B.b v : ℕ) : ℤ) ≤ ((X.b' v + B.b v : ℕ) : ℤ) *
        ord K v ((Ideal.absNorm v.asIdeal : ℕ) : K) :=
      le_mul_of_one_le_right (by positivity) h1
    linarith
  let g : Z → 𝓞 K := fun z => ⟨(Dn : K) * z, hint z.1 z.2⟩
  have hg : ∀ z : Z, algebraMap (𝓞 K) K (g z) = (Dn : K) * z := fun _ => rfl
  obtain ⟨β, k, hk0, hkpos, hβ⟩ := lemma38'_OK gK X (Z.attach.image g)
  set kK : K := algebraMap (𝓞 K) K k with hkKdef
  have hkK : kK ≠ 0 := by
    rw [hkKdef, Ne, map_eq_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)]
    exact hk0
  have hDk : (Dn : K) * kK ≠ 0 := mul_ne_zero hDK hkK
  have hDkord : ∀ v : HeightOneSpectrum (𝓞 K), 0 ≤ ord K v ((Dn : K) * kK) := by
    intro v
    rw [R2D.ord_mul v hDK hkK]
    have h1 := R2D.ord_natCast_nonneg (K := K) v Dn
    have h2 := R2D.ord_alg_nonneg (K := K) v k
    linarith
  set s : K := algebraMap (𝓞 K) K β / ((Dn : K) * kK) with hs
  have hmemZ : ∀ u ∈ U, ∀ θ ∈ M.Θ, u - θ ∈ Z := fun u hu θ hθ =>
    Finset.mem_image.mpr ⟨(u, θ), Finset.mem_product.mpr ⟨hu, hθ⟩, rfl⟩
  let π : (u : K) → (θ : K) → u - θ ∈ Z → 𝓞 K := fun u θ h => β + k * g ⟨u - θ, h⟩
  have hπB : ∀ u θ (h : u - θ ∈ Z), g ⟨u - θ, h⟩ ∈ Z.attach.image g :=
    fun u θ h => Finset.mem_image_of_mem g (Finset.mem_attach _ _)
  have hπ : ∀ u θ (h : u - θ ∈ Z),
      algebraMap (𝓞 K) K (π u θ h) = (s + u - θ) * ((Dn : K) * kK) := by
    intro u θ h
    simp only [π, map_add, map_mul, hg, hs, ← hkKdef]
    field_simp
    ring
  have hπprime : ∀ u θ (h : u - θ ∈ Z), Prime (π u θ h) := fun u θ h => (hβ _ (hπB u θ h)).1
  have hπ0 : ∀ u θ (h : u - θ ∈ Z), algebraMap (𝓞 K) K (π u θ h) ≠ 0 := by
    intro u θ h
    rw [Ne, map_eq_zero_iff _ (FaithfulSMul.algebraMap_injective (𝓞 K) K)]
    exact (hπprime u θ h).ne_zero
  set Nn : ℕ := ∏ b ∈ Z.attach.image g, Ideal.absNorm (Ideal.span {β + k * b}) with hNn
  have hspan0 : ∀ b ∈ Z.attach.image g, Ideal.absNorm (Ideal.span {β + k * b}) ≠ 0 := by
    intro b hb
    rw [Ne, Ideal.absNorm_eq_zero_iff, Ideal.span_singleton_eq_bot]
    exact (hβ b hb).1.ne_zero
  have hNnpos : 0 < Nn := Nat.pos_of_ne_zero (Finset.prod_ne_zero_iff.mpr hspan0)
  have hNnmem : ∀ b ∈ Z.attach.image g, ∀ v : HeightOneSpectrum (𝓞 K),
      β + k * b ∈ v.asIdeal → (Nn : 𝓞 K) ∈ v.asIdeal := by
    intro b hb v hv
    have hsplit : Nn = Ideal.absNorm (Ideal.span {β + k * b}) *
        ∏ c ∈ (Z.attach.image g).erase b, Ideal.absNorm (Ideal.span {β + k * c}) := by
      rw [hNn]; exact (Finset.mul_prod_erase _ _ hb).symm
    rw [hsplit, Nat.cast_mul]
    apply Ideal.mul_mem_right
    have h1 := Ideal.absNorm_mem (Ideal.span {β + k * b})
    exact (Ideal.span_singleton_le_iff_mem _).mpr hv h1
  have hcmem : ∀ u (hu : u ∈ U) v θ (hθ : θ ∈ M.Θ), 0 < ord K v (s + u - θ) →
      π u θ (hmemZ u hu θ hθ) ∈ v.asIdeal := by
    intro u hu v θ hθ hpos
    have h := hmemZ u hu θ hθ
    have hne : s + u - θ ≠ 0 := by
      intro h0
      apply hπ0 u θ h
      rw [hπ, h0, zero_mul]
    have hord : 0 < ord K v (algebraMap (𝓞 K) K (π u θ h)) := by
      rw [hπ, R2D.ord_mul v hne hDk]
      have := hDkord v
      linarith
    exact R2D.mem_of_ord_pos v hord
  have hcontact : ∀ u ∈ U, ∀ v, IsContactPrime M (s + u) v →
      X.good v ∧ (Nn : 𝓞 K) ∈ v.asIdeal := by
    intro u hu v ⟨_, θ, hθ, hpos, _⟩
    have hmem := hcmem u hu v θ hθ hpos
    exact ⟨(hβ _ (hπB u θ _)).2.2 v hmem, hNnmem _ (hπB u θ _) v hmem⟩
  have hbound : ∀ u ∈ U, BoundedContacts M (s + u) := by
    intro u hu
    refine ⟨M.Θ.attach.image (fun θ => placeOf (hπprime u θ.1 (hmemZ u hu θ.1 θ.2))), ?_, ?_⟩
    · exact (Finset.card_image_le).trans (Finset.card_attach).le
    · intro v ⟨_, θ, hθ, hpos, _⟩
      have hmem := hcmem u hu v θ hθ hpos
      exact Finset.mem_image.mpr ⟨⟨θ, hθ⟩, Finset.mem_attach _ _,
        (eq_placeOf (hπprime u θ (hmemZ u hu θ hθ)) hmem).symm⟩
  have hadm : ∀ u ∈ U, R2D.StrongAdm M B X.S X.b' (s + u) := by
    intro u hu
    have h0 := hmemZ u hu 0 M.zero_mem
    have hsu : s + u = algebraMap (𝓞 K) K (π u 0 h0) / ((Dn : K) * kK) := by
      rw [hπ]; field_simp; ring
    have hS : ∀ v ∈ X.S, ord K v (s + u) ≤ -((X.b' v + B.b v : ℕ) : ℤ) := by
      intro v hv
      have hnot : π u 0 h0 ∉ v.asIdeal := fun hm =>
        X.good_notMem v ((hβ _ (hπB u 0 h0)).2.2 v hm) hv
      have hk0' := R2D.ord_alg_nonneg (K := K) v k
      rw [hsu, R2D.ord_div v (hπ0 u 0 h0) hDk, R2D.ord_alg_eq_zero v hnot, R2D.ord_mul v hDK hkK]
      linarith [hDord v hv]
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro hmem
      have h := hmemZ u hu (s + u) hmem
      apply hπ0 u (s + u) h
      rw [hπ, sub_self, zero_mul]
    · intro τ
      rw [hsu, map_div₀, map_mul, map_natCast]
      have hτ := (hβ _ (hπB u 0 h0)).2.1 τ
      have hD : (0 : ℝ) < (Dn : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hDn0
      have hkR : (0 : ℝ) < τ kK := hkpos τ
      exact div_pos hτ (mul_pos hD hkR)
    · intro v hv
      have hvS : v ∈ X.S := X.S₀_sub (B.Sp_sub hv)
      have := hS v hvS
      push_cast at this ⊢
      linarith [Nat.zero_le (X.b' v)]
    · intro v hv
      have := hS v hv
      push_cast at this ⊢
      linarith [Nat.zero_le (B.b v)]
  refine ⟨s, Nn, hNnpos, fun n₁ n₂ hdvd u hu => ?_⟩
  exact X.C_lower n₁ n₂ (s + u) (hadm u hu) (hbound u hu) (fun v hv => (hcontact u hu v hv).1)
    Nn hdvd (fun v hv => (hcontact u hu v hv).2)

end Witness

/-- `Gap_Prop313` from the restated setup gap and the `𝓞 K`-dilation constellation statement. -/
theorem gap_Prop313_of_subgaps'_OK (gS : Gap_Sec3Setup') (g310 : R2D.Lemma310)
    (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4) (gK : Gap_KMM20_OK) : Gap_Prop313 := by
  intro K _ _ H _ _ _ _ _ M B hev
  obtain ⟨X⟩ := gS g310 gR gSi K H M B hev
  exact ⟨X.D, X.C, X.C_dioph, X.C_adm, X.C_contact, fun U _ => witness'_OK gK X U⟩

end R8SB
end H10NumberFields

#print axioms H10NumberFields.R8SB.gap_KMM20_OK_of_KMM20
#print axioms H10NumberFields.R8SB.witness'_OK
#print axioms H10NumberFields.R8SB.gap_Prop313_of_subgaps'_OK
