import Mathlib

/-!
# Lemma A.2 of arXiv 2612.08971 as abstract linear algebra (P5)

arXiv 2612.08971 §A.1, Lemma A.2 (l.1729–1760 of `lit/2612.08971.txt`): a cubic twist that
changes the local conditions at three good primes `q₁, q₂, q₃`, replacing the unramified lines by
ramified lines, gives `dim V_new ≤ dim V_r + 3 − 2e`, `e` the rank of the old residue map.

The paper's proof uses only:
* (`hS`, `hS'`) old classes localise into the old (unramified) lines `U = ⊕ Uᵢ`, new classes into
  the new (ramified) lines `R = ⊕ Rᵢ`;
* (`hker`) a new class with trivial localisation at the three primes is an old class (the local
  conditions agree elsewhere, and `0 ∈ Uᵢ`);
* (`hrec`) global reciprocity plus isotropy of the common local conditions elsewhere:
  `Σᵢ ⟨locᵢ x, locᵢ y⟩ = 0` for `x` old and `y` new;
* (`hB`) the local pairing `Uᵢ × Rᵢ → 𝔽₃` is non-degenerate in the `R` variable (from
  `Uᵢ = Uᵢ^⊥` and `Uᵢ ∩ Rᵢ = 0`).

`lemmaA2` proves `dim S' + 2e ≤ dim S + dim U` over any field, `e = dim loc(S)`; with
`dim U ≤ 3` this is (A.1). No Selmer theory, no cubic symbols: pure linear algebra.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8C

open Module

section A2

variable {k V H : Type} [Field k] [AddCommGroup V] [Module k V] [AddCommGroup H] [Module k H]

theorem finrank_map_add_finrank_inf_ker (f : V →ₗ[k] H) (p : Submodule k V)
    [FiniteDimensional k p] :
    finrank k (p.map f) + finrank k ↥(p ⊓ LinearMap.ker f) = finrank k p := by
  haveI : FiniteDimensional k ↥(p ⊓ LinearMap.ker f) :=
    Submodule.finiteDimensional_of_le inf_le_left
  have h := LinearMap.rank_map_add_rank_inf_ker f p
  rw [← finrank_eq_rank, ← finrank_eq_rank, ← finrank_eq_rank] at h
  exact_mod_cast h

/-- **Lemma A.2, abstract form.** `S` (old Selmer group) and `S'` (new Selmer group) are
subspaces of `V` (global cohomology), `loc : V → H` is localisation at the three new primes,
`U` (old lines) and `R` (new lines) are subspaces of `H`, and `B` is the sum of the three local
pairings. Then `dim S' + 2·dim loc(S) ≤ dim S + dim U`. -/
theorem lemmaA2 (S S' : Submodule k V) [FiniteDimensional k S] [FiniteDimensional k S']
    (loc : V →ₗ[k] H) (U R : Submodule k H) [FiniteDimensional k U] (B : H →ₗ[k] H →ₗ[k] k)
    (hS : ∀ x ∈ S, loc x ∈ U) (hS' : ∀ y ∈ S', loc y ∈ R)
    (hker : ∀ y ∈ S', loc y = 0 → y ∈ S)
    (hrec : ∀ x ∈ S, ∀ y ∈ S', B (loc x) (loc y) = 0)
    (hB : ∀ r ∈ R, (∀ u ∈ U, B u r = 0) → r = 0) :
    finrank k S' + 2 * finrank k (S.map loc) ≤ finrank k S + finrank k U := by
  set W := S.map loc with hW
  set W' := S'.map loc with hW'
  -- kernels
  have hS1 : finrank k W + finrank k ↥(S ⊓ LinearMap.ker loc) = finrank k S :=
    finrank_map_add_finrank_inf_ker loc S
  have hS2 : finrank k W' + finrank k ↥(S' ⊓ LinearMap.ker loc) = finrank k S' :=
    finrank_map_add_finrank_inf_ker loc S'
  haveI : FiniteDimensional k ↥(S ⊓ LinearMap.ker loc) :=
    Submodule.finiteDimensional_of_le inf_le_left
  have hkle : S' ⊓ LinearMap.ker loc ≤ S ⊓ LinearMap.ker loc := by
    rintro y ⟨hy, hy0⟩
    exact ⟨hker y hy hy0, hy0⟩
  have hk := Submodule.finrank_mono hkle
  -- the image part
  have hWU : W ≤ U := by
    rintro _ ⟨x, hx, rfl⟩
    exact hS x hx
  set W₀ : Submodule k U := W.comap U.subtype with hW₀
  have hW₀ : finrank k W₀ = finrank k W :=
    (Submodule.comapSubtypeEquivOfLe hWU).finrank_eq
  set Φ : H →ₗ[k] Module.Dual k U := U.subtype.dualMap ∘ₗ B.flip with hΦ
  have hΦapp : ∀ (r : H) (u : U), Φ r u = B u r := fun _ _ => rfl
  haveI : FiniteDimensional k W' := Module.Finite.map _ _
  have hinj : W' ⊓ LinearMap.ker Φ = ⊥ := by
    rw [eq_bot_iff]
    rintro r ⟨⟨y, hy, rfl⟩, hr0⟩
    have hr0' : Φ (loc y) = 0 := hr0
    rw [Submodule.mem_bot]
    refine hB _ (hS' y hy) fun u hu => ?_
    have := LinearMap.congr_fun hr0' ⟨u, hu⟩
    rw [hΦapp] at this
    exact this
  have hΦ1 := finrank_map_add_finrank_inf_ker Φ W'
  rw [hinj, finrank_bot, add_zero] at hΦ1
  have hann : W'.map Φ ≤ W₀.dualAnnihilator := by
    rintro _ ⟨r, ⟨y, hy, rfl⟩, rfl⟩
    rw [Submodule.mem_dualAnnihilator]
    intro w hw
    rw [hΦapp]
    obtain ⟨x, hx, hxw⟩ := (Submodule.mem_comap.mp hw : (w : H) ∈ W)
    rw [show (w : H) = loc x from hxw.symm]
    exact hrec x hx y hy
  have hann2 := Submodule.finrank_mono hann
  have hdual := Subspace.finrank_add_finrank_dualAnnihilator_eq W₀
  omega

end A2

section Nine

variable {V H : Type} [AddCommGroup V] [AddCommGroup H]

theorem natCard_toZModSubmodule [Module (ZMod 3) V] (S : AddSubgroup V) :
    Nat.card ↥(AddSubgroup.toZModSubmodule 3 S) = Nat.card S :=
  Nat.card_congr (Equiv.subtypeEquivRight fun _ => Iff.rfl)

/-- **Lemma A.2 in the case `h = e = 1`** (the final twist of §A.1), for `𝔽₃`-elementary abelian
groups: old Selmer group of order `≤ 3` with non-zero residue map, three local lines `Uᵢ`
(`#U ≤ 27`) ⟹ `#S' ≤ 9`. -/
theorem lemmaA2_nine (hV : ∀ x : V, 3 • x = 0) (hH : ∀ h : H, 3 • h = 0)
    (S S' : AddSubgroup V) [Finite S] [Finite S'] (loc : V →+ H) (U R : AddSubgroup H)
    [Finite U] (B : H →+ H →+ ZMod 3)
    (hS : ∀ x ∈ S, loc x ∈ U) (hS' : ∀ y ∈ S', loc y ∈ R)
    (hker : ∀ y ∈ S', loc y = 0 → y ∈ S)
    (hrec : ∀ x ∈ S, ∀ y ∈ S', B (loc x) (loc y) = 0)
    (hB : ∀ r ∈ R, (∀ u ∈ U, B u r = 0) → r = 0)
    (hSc : Nat.card S ≤ 3) (hUc : Nat.card U ≤ 27) (he : ∃ x ∈ S, loc x ≠ 0) :
    Nat.card S' ≤ 9 := by
  letI : Module (ZMod 3) V := AddCommGroup.zmodModule hV
  letI : Module (ZMod 3) H := AddCommGroup.zmodModule hH
  set Sm := AddSubgroup.toZModSubmodule 3 S
  set Sm' := AddSubgroup.toZModSubmodule 3 S'
  set Um := AddSubgroup.toZModSubmodule 3 U
  set Rm := AddSubgroup.toZModSubmodule 3 R
  haveI : Finite Sm := Finite.of_equiv S ⟨fun x => ⟨x.1, x.2⟩, fun x => ⟨x.1, x.2⟩, fun _ => rfl, fun _ => rfl⟩
  haveI : Finite Sm' := Finite.of_equiv S' ⟨fun x => ⟨x.1, x.2⟩, fun x => ⟨x.1, x.2⟩, fun _ => rfl, fun _ => rfl⟩
  haveI : Finite Um := Finite.of_equiv U ⟨fun x => ⟨x.1, x.2⟩, fun x => ⟨x.1, x.2⟩, fun _ => rfl, fun _ => rfl⟩
  haveI : FiniteDimensional (ZMod 3) Sm := Module.Finite.of_finite
  haveI : FiniteDimensional (ZMod 3) Sm' := Module.Finite.of_finite
  haveI : FiniteDimensional (ZMod 3) Um := Module.Finite.of_finite
  set locl := loc.toZModLinearMap 3
  set Bl : H →ₗ[ZMod 3] H →ₗ[ZMod 3] ZMod 3 :=
    LinearMap.mk₂ (ZMod 3) (fun x y => B x y) (fun x x' y => by simp)
      (fun c x y => by
        show B (c • x) y = c • B x y
        rw [ZMod.map_smul B c x]; rfl)
      (fun x y y' => map_add _ _ _) (fun c x y => ZMod.map_smul (B x) c y)
  have key := lemmaA2 Sm Sm' locl Um Rm Bl hS hS' hker hrec hB
  have c3 : Nat.card (ZMod 3) = 3 := Nat.card_zmod 3
  have cS := Module.natCard_eq_pow_finrank (K := ZMod 3) (V := Sm)
  have cS' := Module.natCard_eq_pow_finrank (K := ZMod 3) (V := Sm')
  have cU := Module.natCard_eq_pow_finrank (K := ZMod 3) (V := Um)
  rw [natCard_toZModSubmodule, c3] at cS cS' cU
  -- dimensions
  have dS : finrank (ZMod 3) Sm ≤ 1 := by
    by_contra h
    push_neg at h
    have : 3 ^ 2 ≤ 3 ^ finrank (ZMod 3) Sm := Nat.pow_le_pow_right (by norm_num) h
    omega
  have dU : finrank (ZMod 3) Um ≤ 3 := by
    by_contra h
    push_neg at h
    have : 3 ^ 4 ≤ 3 ^ finrank (ZMod 3) Um := Nat.pow_le_pow_right (by norm_num) h
    omega
  have de : 1 ≤ finrank (ZMod 3) (Sm.map locl) := by
    obtain ⟨x, hx, hx0⟩ := he
    haveI : FiniteDimensional (ZMod 3) (Sm.map locl) := Module.Finite.map _ _
    rw [Nat.one_le_iff_ne_zero]
    intro h0
    rw [Submodule.finrank_eq_zero] at h0
    have : locl x ∈ Sm.map locl := ⟨x, hx, rfl⟩
    rw [h0, Submodule.mem_bot] at this
    exact hx0 this
  have dS' : finrank (ZMod 3) Sm' ≤ 2 := by omega
  rw [cS']
  calc 3 ^ finrank (ZMod 3) Sm' ≤ 3 ^ 2 := Nat.pow_le_pow_right (by norm_num) dS'
    _ = 9 := by norm_num

end Nine

end R8C
end H10NumberFields

#print axioms H10NumberFields.R8C.lemmaA2
#print axioms H10NumberFields.R8C.lemmaA2_nine
