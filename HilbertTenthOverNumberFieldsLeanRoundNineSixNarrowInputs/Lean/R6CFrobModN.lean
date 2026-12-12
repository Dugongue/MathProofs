import Mathproof.H10NumberFields.R5DTwist

/-!
# weakening the consumer of `R5D.Gap_FrobInEis`

`R5D.gap_CMFrobFinite_of` (formula (3.4) of arXiv 2612.08971 over a finite field) uses
`Gap_FrobInEis` ("the `q`-Frobenius is `[π]` on `E(L)` for every extension `L`") only on finitely
many points of `E_a(k̄)`: the image of `E_a(k)` and the twist-preimage of `E_{a'}(k)`.  All of them
are killed by `N = #E_a(k) · #E_{a'}(k)`.  So it suffices that

* `Gap_FrobModN`: for every algebraically closed `L ⊇ k` and every `n > 0`, Frobenius acts on the
  `n`-torsion `E_a(L)[n]` as some `[π_n]`, `π_n ∈ ℤ[ω]` (`π_n` may depend on `n`).

This is implied by `Gap_FrobInEis` (`gap_frobModN_of_frobInEis`), and it is implied by the
Frobenius-free statement

* `Gap_EisTorsionCyclic`: over an algebraically closed field, `E_a[n]` is a cyclic
  `ℤ[ω]`-module (Silverman AEC III.6.4 and V.3.1, Advanced Topics II.1.4: `T_ℓ E` is free of rank
  one over `ℤ[ω] ⊗ ℤ_ℓ`; `E[p^e]` is cyclic or zero),

by the commutant argument (`gap_frobModN_of_cyclic`): Frobenius is an additive map commuting with
`[ω]` and preserving `E[n] = ℤ[ω]·Z`, hence is multiplication by the coefficient of `Frob(Z)`.

`gap_CMFrobFinite_of_modN : Gap_FrobModN → R5D.Gap_CMFrobFinite` repeats R5-D's cubic-twist
argument, using Frobenius only on the `N`-torsion.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R6C

open WeierstrassCurve WeierstrassCurve.Affine R3A R2A R5D

/-! ## The weaker gap -/

/-- **Sub-gap: Frobenius acts through `ℤ[ω]` on each torsion level** (Deuring; Silverman AEC
II.10, III.4.2, V.3.1; equivalently, by `gap_frobModN_of_cyclic`, a consequence of the cyclicity
of `E[n]` as a `ℤ[ω]`-module).  For `y² = x³ + a²` over `𝔽_q ∋ ω`, an algebraically closed
`L ⊇ 𝔽_q` and `n > 0`, there is `π ∈ ℤ[ω]` with `Frob_q P = [π] P` for every `P ∈ E(L)[n]`. -/
def Gap_FrobModN : Prop :=
  ∀ (k : Type) [Field k] [Fintype k] [DecidableEq k] (ω a : k) (_hω : ω ^ 2 + ω + 1 = 0)
    (_hE : (Wa a).IsElliptic) (L : Type) [Field L] [Algebra k L] [IsAlgClosed L] [DecidableEq L]
    (hωL : (algebraMap k L ω) ^ 2 + algebraMap k L ω + 1 = 0)
    (hEL : (Wa (algebraMap k L a)).IsElliptic) (n : ℕ), 0 < n →
    ∃ π : ℤ × ℤ, ∀ P : (curveE (algebraMap k L a)).Point, n • P = 0 →
      frobPt (FiniteField.frobeniusAlgHom k L).toRingHom
          ((FiniteField.frobeniusAlgHom k L).commutes a) hEL P =
        act (sigmaG hωL hEL) π P

/-- **Sub-gap (Frobenius-free): the torsion of `y² = x³ + a²` is a cyclic `ℤ[ω]`-module**
over an algebraically closed field (Silverman AEC III.6.4(b), V.3.1; Silverman, Advanced Topics,
II.1.4: for `ℓ ≠ char`, `T_ℓ E` is free of rank one over `ℤ[ω] ⊗ ℤ_ℓ`, hence `E[n] ≅ ℤ[ω]/n`
for `char ∤ n`; `E[p^e]` is cyclic (ordinary) or zero (supersingular)).  `Z` generates
`E[n]`. -/
def Gap_EisTorsionCyclic : Prop :=
  ∀ (L : Type) [Field L] [IsAlgClosed L] [DecidableEq L] (ω a : L) (hω : ω ^ 2 + ω + 1 = 0)
    (hE : (Wa a).IsElliptic) (n : ℕ), 0 < n →
    ∃ Z : (curveE a).Point, n • Z = 0 ∧
      ∀ X : (curveE a).Point, n • X = 0 → ∃ r : ℤ × ℤ, X = act (sigmaG hω hE) r Z

/-- `Gap_FrobInEis` implies the weaker `Gap_FrobModN`. -/
theorem gap_frobModN_of_frobInEis (gF : R5D.Gap_FrobInEis) : Gap_FrobModN := by
  intro k _ _ _ ω a hω hE L _ _ _ _ hωL hEL n _
  obtain ⟨π, hπ⟩ := gF k ω a hω hE
  exact ⟨π, fun P _ => hπ L hωL hEL P⟩

/-! ## Helpers -/

section Helpers

variable {F : Type} [Field F] [DecidableEq F]

theorem twist_injective {μ : F} (hμ : μ ≠ 0) {A A' : F} (hA' : A' = μ ^ 3 * A)
    (hE : (Wa A).IsElliptic) (hE' : (Wa A').IsElliptic) :
    Function.Injective (twist hμ hA' hE') := by
  rw [injective_iff_map_eq_zero]
  intro P hP
  cases P with
  | zero => rfl
  | some x y h =>
    rw [twist_some hμ hA' hE hE'] at hP
    cases hP

theorem frobPt_sigma (φ : F →+* F) {A : F} (hA : φ A = A) (hE : (Wa A).IsElliptic) {ω : F}
    (hω : ω ^ 2 + ω + 1 = 0) (hφω : φ ω = ω) (P : (curveE A).Point) :
    frobPt φ hA hE (sigmaG hω hE P) = sigmaG hω hE (frobPt φ hA hE P) := by
  cases P with
  | zero =>
    have : frobPt φ hA hE (sigmaG hω hE 0) = sigmaG hω hE (frobPt φ hA hE 0) := by
      rw [map_zero, frobPt_zero, map_zero]
    exact this
  | some x y h =>
    rw [sigmaG_some, show frobPt φ hA hE (.some x y h) = .some (φ x) (φ y) _ from rfl,
      sigmaG_some]
    show Point.some (φ (ω * x)) (φ y) _ = _
    apply Point.some_eq_some
    · rw [map_mul, hφω]
    · rfl

theorem card_mul_nsmul {G : Type} [AddCommGroup G] [Finite G] (m : ℕ) (P : G) :
    (Nat.card G * m) • P = 0 := by
  rw [mul_nsmul, card_nsmul_eq_zero', nsmul_zero]

theorem mul_card_nsmul {G : Type} [AddCommGroup G] [Finite G] (m : ℕ) (P : G) :
    (m * Nat.card G) • P = 0 := by
  rw [mul_comm, card_mul_nsmul]

end Helpers

section FrobHom

variable {k : Type} [Field k] [DecidableEq k] {L : Type} [Field L] [DecidableEq L] [Algebra k L]

/-- The map `(x, y) ↦ (φx, φy)` for a `k`-algebra endomorphism `φ` of `L`, as a group hom
(Mathlib `Point.map`). -/
noncomputable def frobHom (φ : L →ₐ[k] L) (a : k) :
    (curveE (algebraMap k L a)).Point →+ (curveE (algebraMap k L a)).Point :=
  (castPt (bcE (L := L) a)).toAddMonoidHom.comp
    ((Point.map (W' := curveE a) (S := k) (F := L) (K := L) φ).comp
      (castPt (bcE (L := L) a).symm).toAddMonoidHom)

theorem frobHom_apply (φ : L →ₐ[k] L) (a : k) (hEL : (Wa (algebraMap k L a)).IsElliptic)
    (P : (curveE (algebraMap k L a)).Point) :
    frobHom φ a P = frobPt φ.toRingHom (φ.commutes a) hEL P := by
  cases P with
  | zero => exact map_zero (frobHom φ a)
  | some x y h =>
    simp only [frobHom, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
    rw [castPt_some, Point.map_some, castPt_some]
    rfl

end FrobHom

/-! ## The commutant argument -/

/-- **`Gap_FrobModN` from cyclicity of the torsion.** -/
theorem gap_frobModN_of_cyclic (gC : Gap_EisTorsionCyclic) : Gap_FrobModN := by
  intro k _ _ _ ω a hω hE L _ _ _ _ hωL hEL n hn
  obtain ⟨Z, hZ, hgen⟩ := gC L (algebraMap k L ω) (algebraMap k L a) hωL hEL n hn
  set s := sigmaG hωL hEL with hsdef
  have hss : ∀ P, s (s P) = -P - s P := sigmaG_sq hωL hEL
  let F := frobHom (FiniteField.frobeniusAlgHom k L) a
  have hF : ∀ P, F P = frobPt (FiniteField.frobeniusAlgHom k L).toRingHom
      ((FiniteField.frobeniusAlgHom k L).commutes a) hEL P :=
    frobHom_apply (FiniteField.frobeniusAlgHom k L) a hEL
  have hFs : ∀ P, F (s P) = s (F P) := by
    intro P
    rw [hF, hF]
    exact frobPt_sigma _ _ hEL hωL ((FiniteField.frobeniusAlgHom k L).commutes ω) P
  have hFZ : n • F Z = 0 := by rw [← map_nsmul, hZ, map_zero]
  obtain ⟨π, hπ⟩ := hgen (F Z) hFZ
  refine ⟨π, fun X hX => ?_⟩
  obtain ⟨r, rfl⟩ := hgen X hX
  rw [← hF, act_hom s s F hFs, hπ, ← act_mul s hss, R4D.eisMul_comm, act_mul s hss]

/-! ## `Gap_CMFrobFinite` from `Gap_FrobModN` -/

/-- **`R5D.Gap_CMFrobFinite` from Frobenius on torsion levels** (the cubic-twist half of formula
(3.4); R5-D's argument with Frobenius used only on the `N`-torsion, `N = #E(k)·#E'(k)`). -/
theorem gap_CMFrobFinite_of_modN (gF : Gap_FrobModN) : R5D.Gap_CMFrobFinite := by
  intro k _ _ _ ω a a' hω hE hE' hnc
  haveI := Fintype.ofFinite k
  obtain ⟨h6, ha0⟩ := elliptic_facts hE
  obtain ⟨-, ha'0⟩ := elliptic_facts hE'
  have h3 : (3 : k) ≠ 0 := by
    intro h; apply h6; rw [show (6 : k) = 2 * 3 by norm_num, h, mul_zero]
  obtain ⟨m, hm⟩ := three_dvd_card_sub_one hω h3
  set l := a' / a with hldef
  have hl0 : l ≠ 0 := div_ne_zero ha'0 ha0
  have hla : l * a = a' := div_mul_cancel₀ a' ha0
  set z := l ^ m with hzdef
  have hq1 : 1 ≤ Nat.card k := Nat.one_le_iff_ne_zero.mpr Nat.card_pos.ne'
  have hz3 : z ^ 3 = 1 := by
    rw [hzdef, ← pow_mul, mul_comm, ← hm, Nat.card_eq_fintype_card]
    exact FiniteField.pow_card_sub_one_eq_one l hl0
  have hz1 : z ≠ 1 := by
    intro h
    obtain ⟨t, ht⟩ := cube_of_pow_eq_one hm hl0 h
    exact hnc ⟨t, by rw [ht, hla]⟩
  have hz2 : z ^ 2 + z + 1 = 0 := by
    have : (z - 1) * (z ^ 2 + z + 1) = 0 := by linear_combination hz3
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 hz1)
  have hzω : z = ω ∨ z = ω ^ 2 := by
    have : (z - ω) * (z - ω ^ 2) = 0 := by linear_combination hz2 + (-z + ω - 1) * hω
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl (sub_eq_zero.1 h)
    · exact Or.inr (sub_eq_zero.1 h)
  have hz4 : (z ^ 2) ^ 2 + z ^ 2 + 1 = 0 := by linear_combination hz2 + z * hz3
  -- the exponent `N`
  haveI := point_finite (curveE a)
  haveI := point_finite (curveE a')
  set N := Nat.card (curveE a).Point * Nat.card (curveE a').Point with hN
  have hNpos : 0 < N := Nat.mul_pos Nat.card_pos Nat.card_pos
  have hNk : ∀ P : (curveE a).Point, N • P = 0 := card_mul_nsmul _
  have hNk' : ∀ P : (curveE a').Point, N • P = 0 := mul_card_nsmul _
  -- the algebraic closure
  let L := AlgebraicClosure k
  letI : DecidableEq L := Classical.decEq L
  let ι := algebraMap k L
  obtain ⟨μ, hμ⟩ := IsAlgClosed.exists_pow_nat_eq (ι l) (by norm_num : 0 < 3)
  have hμ0 : μ ≠ 0 := by
    rintro rfl; apply hl0; apply ι.injective; rw [map_zero, ← hμ]; ring
  let φ : L →+* L := (FiniteField.frobeniusAlgHom k L).toRingHom
  have hφι : ∀ x : k, φ (ι x) = ι x := fun x => (FiniteField.frobeniusAlgHom k L).commutes x
  have hφμ : φ μ = ι z * μ := by
    show μ ^ Fintype.card k = _
    rw [← Nat.card_eq_fintype_card, show Nat.card k = 3 * m + 1 by omega, pow_succ, pow_mul, hμ,
      hzdef, map_pow]
  have hι6 : (6 : L) ≠ 0 := by
    intro h; apply h6; apply ι.injective; rw [map_ofNat, map_zero]; exact h
  have hEL : (Wa (ι a)).IsElliptic :=
    isElliptic_Wa' hι6 (fun h => ha0 (ι.injective (by rw [h, map_zero])))
  have hEL' : (Wa (ι a')).IsElliptic :=
    isElliptic_Wa' hι6 (fun h => ha'0 (ι.injective (by rw [h, map_zero])))
  have hωL : (ι ω) ^ 2 + ι ω + 1 = 0 := by
    have := congrArg ι hω; simpa using this
  have hA' : ι a' = μ ^ 3 * ι a := by rw [hμ, ← map_mul, hla]
  -- Frobenius of `E_a` on the `N`-torsion over `L`
  obtain ⟨π, hFrob⟩ := gF k ω a hω hE L hωL hEL N hNpos
  set s := sigmaG hωL hEL with hsdef
  set s' := sigmaG hωL hEL' with hs'def
  have hss : ∀ P, s (s P) = -P - s P := sigmaG_sq hωL hEL
  have ht3 : (ι z) ^ 3 = 1 := by rw [← map_pow, hz3, map_one]
  have ht2 : ((ι z) ^ 2) ^ 2 + (ι z) ^ 2 + 1 = 0 := by
    have := congrArg ι hz4; simpa using this
  obtain ⟨ζ, ζ', hsum, hsig⟩ : ∃ ζ ζ' : ℤ × ℤ,
      (∀ p : ℤ × ℤ, eisMul ((1, 0) - ζ) ((1, 0) - p) +
        eisMul ((1, 0) - ζ') ((1, 0) - eisMul ζ p) = (3, 0)) ∧
      ∀ P, sigmaG ht2 hEL P = act s ζ P := by
    rcases hzω with hz | hz
    · refine ⟨(-1, -1), (0, 1), fun p => ?_, fun P => ?_⟩
      · ext <;> simp [eisMul] <;> ring
      · rw [sigmaG_sq_eq ht2 hωL (by rw [hz]) hEL P, ← hsdef, hss]
        simp [act, sub_eq_add_neg]
    · refine ⟨(0, 1), (-1, -1), fun p => ?_, fun P => ?_⟩
      · ext <;> simp [eisMul] <;> ring
      · have hzz : (ι z) ^ 2 = ι ω := by
          rw [hz, ← map_pow]; congr 1; linear_combination (ω ^ 2 - ω) * hω
        rw [sigmaG_congr ht2 hωL hzz hEL P]
        simp [act, hsdef]
  -- `[1 − π]` kills `E_a(k)`
  have hk1 : ∀ P : (curveE a).Point, act (sigmaG hω hE) ((1, 0) - π) P = 0 := by
    intro P
    have hNP : N • embPt L a P = 0 := by rw [← map_nsmul, hNk, map_zero]
    apply embPt_injective (L := L) a
    rw [map_zero, act_hom (sigmaG hω hE) s (embPt L a) (embPt_sigma hE hEL hω hωL), act_sub,
      act_one, ← hFrob _ hNP, frobPt_embPt hE hEL φ hφι, sub_self]
  -- `[1 − ζπ]` kills `E_{a'}(k)`
  have hk2 : ∀ P : (curveE a').Point, act (sigmaG hω hE') ((1, 0) - eisMul ζ π) P = 0 := by
    intro P
    apply embPt_injective (L := L) a'
    rw [map_zero, act_hom (sigmaG hω hE') s' (embPt L a') (embPt_sigma hE' hEL' hω hωL),
      act_sub, act_one]
    obtain ⟨R, hR⟩ := twist_surj hμ0 hA' hEL hEL' (embPt L a' P)
    have hNR : N • R = 0 := by
      apply twist_injective hμ0 hA' hEL hEL'
      rw [map_nsmul, hR, ← map_nsmul, hNk', map_zero, map_zero]
    have hfix := frobPt_embPt hE' hEL' φ hφι P
    rw [← hR] at hfix ⊢
    rw [frob_twist φ hμ0 hA' hEL hEL' (hφι a) (hφι a') hφμ ht3 ht2, hsig, hFrob R hNR,
      ← act_mul s hss, act_hom s s' (twist hμ0 hA' hEL') (twist_sigma hμ0 hA' hEL hEL' hωL)]
      at hfix
    rw [hfix, sub_self]
  refine ⟨eisMul ((1, 0) - ζ) ((1, 0) - π), eisMul ((1, 0) - ζ') ((1, 0) - eisMul ζ π),
    hsum π, fun P => ?_, fun P => ?_⟩
  · have := act_mul (sigmaG hω hE) (sigmaG_sq hω hE) ((1, 0) - ζ) ((1, 0) - π) P
    rw [hk1, act_zero_pt] at this
    exact this
  · have := act_mul (sigmaG hω hE') (sigmaG_sq hω hE') ((1, 0) - ζ') ((1, 0) - eisMul ζ π) P
    rw [hk2, act_zero_pt] at this
    exact this

/-- The chain `Gap_EisTorsionCyclic → R5D.Gap_CMFrobFinite`. -/
theorem gap_CMFrobFinite_of_cyclic (gC : Gap_EisTorsionCyclic) : R5D.Gap_CMFrobFinite :=
  gap_CMFrobFinite_of_modN (gap_frobModN_of_cyclic gC)

/-- `R4D.Gap_Lemma36_two_Frob` from point reduction and Frobenius on torsion levels. -/
theorem gap_lemma36_two_frob_of_modN (gRed : R5D.Gap_PointReduction) (gF : Gap_FrobModN) :
    R4D.Gap_Lemma36_two_Frob :=
  R5D.gap_lemma36_two_frob_of gRed (gap_CMFrobFinite_of_modN gF)

end R6C
end H10NumberFields

#print axioms H10NumberFields.R6C.gap_frobModN_of_frobInEis
#print axioms H10NumberFields.R6C.gap_frobModN_of_cyclic
#print axioms H10NumberFields.R6C.gap_CMFrobFinite_of_modN
#print axioms H10NumberFields.R6C.gap_CMFrobFinite_of_cyclic
#print axioms H10NumberFields.R6C.gap_lemma36_two_frob_of_modN
