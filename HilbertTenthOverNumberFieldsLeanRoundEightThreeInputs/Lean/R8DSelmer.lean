import Mathproof.H10NumberFields.R7DDescent
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.Rank5b.Kernel
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.Rank.ImageSel

/-!
# `R7D.Gap_SelmerBound` proved

`R7D.Gap_SelmerBound` (arXiv 2611.16130v1, Lemma 3.3 + Proposition 3.6, upper-bound half): for
squarefree `l ≡ 5 (mod 8)` whose Monsky kernel `N(l)` is the line through `(u, v)`, every rational
point `P` of `E_l : y² = x³ − l²x` has `δ_l(P) ∈ δ_l(E_l[2]) · {1, (q^u, q^v)}`.

Proof. The pair of squarefree representatives of `δ_l(P)` lies in `Sel₂(E_l)` (`selRep_mem_sel2`,
Silverman X.1.4 / X.4.2 in Deicyde's covering form), hence is `selPair l σ` for a solution `σ` of the
explicit system `Σ(𝒞_l)` (Deicyde's Proposition 0: `prop0`, `sel2_subset_range_selPair`; real
place, place 2 and all odd places, with quadratic reciprocity). Adding the torsion class
`tors σ.a₀ σ.b₁` (`isSol_uadd_tors`, class `5`) gives a solution `τ` with `a₀ = a₁ = b₀ = b₁ = 0`,
whose rows `E1`, `E2` are literally the two block rows of `M₀ = [[A, D_y], [D_z, A + D_y]]`
(`amat = Lc`, `legBit = lbit`). So `(τ.u, τ.v) ∈ N(l) = {0, (u, v)}`. Reading square classes,
`δ_l(P) = (q^{τ.u}, q^{τ.v}) · δ_l(T)` for the 2-torsion point `T` whose class is
`tors σ.a₀ σ.b₁` (`O`, `(0,0)`, `(l,0)`, `(−l,0)` for `(−1,−l)^e (l,2)^f`).

External code: Deicyde/diophantine-z-q (Apache-2.0), vendored under `Vendor/Deicyde`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8D

open ZInQ ZInQ.Descent ZInQ.RouteK ZInQ.RouteK.Selmer ZInQ.RouteK.Rank ZInQ.RouteK.Rank5b
open WeierstrassCurve WeierstrassCurve.Affine Matrix Finset
open R7D

/-! ## Bits -/

theorem lam8_eq_ybit {q : ℕ} (hq : q % 2 = 1) : lam8 ((q : ℕ) : ZMod 8) = ybit q := by
  unfold ybit
  have h4 : q % 4 = q % 8 % 4 := (Nat.mod_mod_of_dvd q (by norm_num : 4 ∣ 8)).symm
  have h : q % 8 = 1 ∨ q % 8 = 3 ∨ q % 8 = 5 ∨ q % 8 = 7 := by omega
  rcases h with h | h | h | h <;> rw [natCast_zmod8_of_mod h, h4, h] <;> decide

theorem mu8_eq_zbit {q : ℕ} (hq : q % 2 = 1) : mu8 ((q : ℕ) : ZMod 8) = zbit q := by
  unfold zbit
  have h : q % 8 = 1 ∨ q % 8 = 3 ∨ q % 8 = 5 ∨ q % 8 = 7 := by omega
  rcases h with h | h | h | h <;> rw [natCast_zmod8_of_mod h, h] <;> decide

theorem legBit_eq_lbit {q : ℕ} (hq : q.Prime) (r : ℕ) : legBit q (r : ℤ) = lbit q r := by
  haveI := Fact.mk hq
  unfold lbit
  rw [← jacobiSym.legendreSym.to_jacobiSym]
  rcases legBit_eq_zero_or_one q r with h | h
  · rw [h, if_neg]
    intro hj
    have := (legBit_eq_one_iff (p := q)).2 hj
    rw [h] at this
    exact absurd this (by decide)
  · rw [h, if_pos (legBit_eq_one_iff.1 h)]

section Config

variable {l : ℕ} (hl : Odd l)
include hl

theorem odd_of_mem {q : ℕ} (hq : q ∈ l.primeFactors) : q % 2 = 1 := by
  have := prime_ne_two_of_mem_primeFactors hl hq
  exact Nat.odd_iff.mp ((this.1.eq_two_or_odd').resolve_left this.2)

theorem natConfig_lam_eq (q : l.primeFactors) : (natConfig l hl).lam q = yv l.primeFactors q :=
  (natConfig_lam_eq_lam8 hl q).trans (lam8_eq_ybit (odd_of_mem hl q.2))

theorem natConfig_mu_eq (q : l.primeFactors) : (natConfig l hl).mu q = zv l.primeFactors q :=
  (natConfig_mu_eq_mu8 hl q).trans (mu8_eq_zbit (odd_of_mem hl q.2))

/-- Monsky's `K` is `A` of Definition 3.4. -/
theorem amat_mulVec_eq (w : l.primeFactors → ZMod 2) (x : l.primeFactors) :
    (amat l.primeFactors *ᵥ w) x = (natConfig l hl).monsky w x := by
  rw [← Rank5b.Config.Lc_mulVec]
  congr 2
  funext i j
  unfold amat Rank5b.Config.Lc
  have hb : ∀ s t : l.primeFactors, lbit (s : ℕ) (t : ℕ) = (natConfig l hl).bit t s := fun s t => by
    rw [natConfig_bit, legBit_eq_lbit (Nat.prime_of_mem_primeFactors s.2)]
  split_ifs
  · exact Finset.sum_congr rfl fun k _ => hb _ _
  · exact hb _ _

/-- A solution of `Σ(𝒞_l)` with `a₀ = a₁ = b₀ = b₁ = 0` is a vector of `N(l)`. -/
theorem inN_of_isSol {σ : Unknowns l.primeFactors} (hσ : (natConfig l hl).IsSol σ)
    (ha0 : σ.a0 = 0) (ha1 : σ.a1 = 0) (hb0 : σ.b0 = 0) (hb1 : σ.b1 = 0) :
    InN l.primeFactors σ.u σ.v := by
  obtain ⟨h1, h2, -, -⟩ := hσ
  constructor
  · funext x
    have := h1 x
    simp only [RouteK.Config.E1, ha0, ha1, zero_mul, add_zero] at this
    simp only [Pi.add_apply, Pi.zero_apply, dg, amat_mulVec_eq hl, ← natConfig_lam_eq hl]
    exact this
  · funext x
    have := h2 x
    simp only [RouteK.Config.E2, hb0, hb1, zero_mul, add_zero] at this
    simp only [Pi.add_apply, Pi.zero_apply, dg, amat_mulVec_eq hl, ← natConfig_lam_eq hl,
      ← natConfig_mu_eq hl]
    rw [← add_assoc]
    exact this

end Config

/-! ## Square classes of `classInt` -/

theorem sqc_one' : sqc (1 : ℚ) = 1 := by simpa using sqc_sq (1 : ℚ)

theorem sqc_prod' {κ : Type*} (s : Finset κ) (f : κ → ℚ) (hf : ∀ i ∈ s, f i ≠ 0) :
    sqc (∏ i ∈ s, f i) = ∏ i ∈ s, sqc (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [sqc_one']
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.prod_insert ha,
      sqc_mul (hf a (Finset.mem_insert_self a s))
        (Finset.prod_ne_zero_iff.2 fun i hi => hf i (Finset.mem_insert_of_mem hi)),
      ih fun i hi => hf i (Finset.mem_insert_of_mem hi)]

theorem sqc_pow_val_add {x : ℚ} (hx : x ≠ 0) (a b : ZMod 2) :
    sqc (x ^ (a + b).val) = sqc (x ^ a.val) * sqc (x ^ b.val) := by
  have h1 : (1 : ZMod 2).val = 1 := rfl
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl
  · simp [sqc_one', ZMod.val_zero]
  · simp [sqc_one', ZMod.val_zero, h1]
  · simp [sqc_one', ZMod.val_zero, h1]
  · show sqc (x ^ ((1 : ZMod 2) + 1).val) = sqc (x ^ (1 : ZMod 2).val) * sqc (x ^ (1 : ZMod 2).val)
    rw [show (1 : ZMod 2) + 1 = 0 from rfl, SqClass.mul_self, ZMod.val_zero, pow_zero, sqc_one']

theorem sqc_classInt (d : ℕ) (e₀ e₁ : ZMod 2) (w : d.primeFactors → ZMod 2) :
    sqc ((classInt d e₀ e₁ w : ℤ) : ℚ) = sqc ((-1 : ℚ) ^ e₀.val) * sqc ((2 : ℚ) ^ e₁.val) *
      ∏ p : d.primeFactors, sqc (((p : ℕ) : ℚ) ^ (w p).val) := by
  have hp : ∀ p : d.primeFactors, (((p : ℕ) : ℚ)) ≠ 0 := fun p => by
    exact_mod_cast (Nat.prime_of_mem_primeFactors p.2).ne_zero
  unfold classInt
  push_cast
  rw [sqc_mul (mul_ne_zero (pow_ne_zero _ (by norm_num)) (pow_ne_zero _ (by norm_num)))
      (Finset.prod_ne_zero_iff.2 fun p _ => pow_ne_zero _ (hp p)),
    sqc_mul (pow_ne_zero _ (by norm_num)) (pow_ne_zero _ (by norm_num)),
    sqc_prod' _ _ fun p _ => pow_ne_zero _ (hp p)]

theorem sqc_classInt_add (d : ℕ) (e₀ e₁ f₀ f₁ : ZMod 2) (w w' : d.primeFactors → ZMod 2) :
    sqc ((classInt d (e₀ + f₀) (e₁ + f₁) (w + w') : ℤ) : ℚ) =
      sqc ((classInt d e₀ e₁ w : ℤ) : ℚ) * sqc ((classInt d f₀ f₁ w' : ℤ) : ℚ) := by
  have hp : ∀ p : d.primeFactors, (((p : ℕ) : ℚ)) ≠ 0 := fun p => by
    exact_mod_cast (Nat.prime_of_mem_primeFactors p.2).ne_zero
  rw [sqc_classInt, sqc_classInt, sqc_classInt, sqc_pow_val_add (by norm_num),
    sqc_pow_val_add (by norm_num)]
  simp only [Pi.add_apply]
  rw [Finset.prod_congr rfl fun p _ => sqc_pow_val_add (hp p) (w p) (w' p),
    Finset.prod_mul_distrib]
  ac_rfl

/-- `classInt l 0 0 u = q^u`. -/
theorem classInt_zero_zero (d : ℕ) (u : d.primeFactors → ZMod 2) :
    ((classInt d 0 0 u : ℤ) : ℚ) = qpow d.primeFactors u := by
  unfold classInt qpow
  push_cast
  simp only [ZMod.val_zero, pow_zero, one_mul]
  refine Finset.prod_congr rfl fun p _ => ?_
  rcases zmod2_cases (u p) with h | h <;> rw [h] <;> simp [show (1 : ZMod 2).val = 1 from rfl]

theorem classInt_tors_fst (d : ℕ) (hsq : Squarefree d) (e f : ZMod 2) :
    ((classInt d e 0 (fun _ => f) : ℤ) : ℚ) = (-1 : ℚ) ^ e.val * (d : ℚ) ^ f.val := by
  unfold classInt
  push_cast
  rw [ZMod.val_zero, pow_zero, mul_one, Finset.prod_pow]
  congr 2
  have : ∏ p ∈ d.primeFactors.attach, ((p : ℕ) : ℚ) = (d : ℚ) := by
    rw [Finset.prod_attach d.primeFactors (fun p => (p : ℚ))]
    rw [← Nat.cast_prod, Nat.prod_primeFactors_of_squarefree hsq]
  rw [← this, Finset.prod_coe_sort_eq_attach]

theorem classInt_tors_snd (d : ℕ) (hsq : Squarefree d) (e f : ZMod 2) :
    ((classInt d e f (fun _ => e) : ℤ) : ℚ) = (-1 : ℚ) ^ e.val * 2 ^ f.val * (d : ℚ) ^ e.val := by
  unfold classInt
  push_cast
  rw [Finset.prod_pow]
  congr 2
  have : ∏ p ∈ d.primeFactors.attach, ((p : ℕ) : ℚ) = (d : ℚ) := by
    rw [Finset.prod_attach d.primeFactors (fun p => (p : ℚ))]
    rw [← Nat.cast_prod, Nat.prod_primeFactors_of_squarefree hsq]
  rw [← this, Finset.prod_coe_sort_eq_attach]

/-! ## The 2-torsion points -/

section Torsion

variable {d : ℚ} (hd : d ≠ 0)

theorem root_eq (e : ℚ) (he : e = 0 ∨ e = d ∨ e = -d) : e ^ 3 + -d ^ 2 * e = 0 := by
  rcases he with rfl | rfl | rfl <;> ring

include hd in
/-- Every class `(−1, −d)^e (d, 2)^f` is `δ_d` of a 2-torsion point. -/
theorem exists_tors (e f : ZMod 2) :
    ∃ Q : (shortCurve (-d ^ 2)).toAffine.Point, 2 • Q = 0 ∧
      delta d Q = (sqc ((-1 : ℚ) ^ e.val * d ^ f.val),
        sqc ((-1 : ℚ) ^ e.val * 2 ^ f.val * d ^ e.val)) := by
  have hb : -d ^ 2 ≠ 0 := neg_ne_zero.mpr (pow_ne_zero 2 hd)
  have h2 : (2 : ℚ) ≠ 0 := two_ne_zero
  have hd2 : d ≠ -d := fun h => hd (by linarith)
  have tors_of : ∀ (x : ℚ) (hx : x = 0 ∨ x = d ∨ x = -d), ∃ Q : (shortCurve (-d ^ 2)).toAffine.Point,
      2 • Q = 0 ∧ delta d Q = (kummerAt (-d ^ 2) 0 (tRootPt h2 hb (root_eq x hx)),
        kummerAt (-d ^ 2) d (tRootPt h2 hb (root_eq x hx))) := fun x hx => by
    refine ⟨tRootPt h2 hb (root_eq x hx), ?_, rfl⟩
    obtain ⟨h, e'⟩ := tRootPt_def h2 hb (root_eq x hx)
    rw [e', shortCurve_two_nsmul_some_eq_zero_iff]
  rcases zmod2_cases e with rfl | rfl <;> rcases zmod2_cases f with rfl | rfl
  · refine ⟨0, nsmul_zero 2, ?_⟩
    simp [delta, sqc_one', ZMod.val_zero]
  · -- `(d, 2)` from `(d, 0)`
    obtain ⟨Q, hQ, hδ⟩ := tors_of d (Or.inr (Or.inl rfl))
    refine ⟨Q, hQ, ?_⟩
    obtain ⟨h, e'⟩ := tRootPt_def h2 hb (root_eq d (Or.inr (Or.inl rfl)))
    rw [hδ, e', kummerAt_some_of_ne h hd, kummerAt_some_eq h rfl]
    show _ = (sqc ((-1 : ℚ) ^ 0 * d ^ 1), sqc ((-1 : ℚ) ^ 0 * 2 ^ 1 * d ^ 0))
    rw [show 3 * d ^ 2 + -d ^ 2 = 2 * d ^ 2 by ring, sqc_mul_sq _ hd]
    simp
  · -- `(−1, −d)` from `(0, 0)`
    obtain ⟨Q, hQ, hδ⟩ := tors_of 0 (Or.inl rfl)
    refine ⟨Q, hQ, ?_⟩
    obtain ⟨h, e'⟩ := tRootPt_def h2 hb (root_eq 0 (Or.inl rfl))
    rw [hδ, e', kummerAt_some_eq h rfl, kummerAt_some_of_ne h (Ne.symm hd)]
    show _ = (sqc ((-1 : ℚ) ^ 1 * d ^ 0), sqc ((-1 : ℚ) ^ 1 * 2 ^ 0 * d ^ 1))
    rw [show (3 : ℚ) * 0 ^ 2 + -d ^ 2 = -1 * d ^ 2 by ring, sqc_mul_sq _ hd]
    simp
  · -- `(−d, −2d)` from `(−d, 0)`
    obtain ⟨Q, hQ, hδ⟩ := tors_of (-d) (Or.inr (Or.inr rfl))
    refine ⟨Q, hQ, ?_⟩
    obtain ⟨h, e'⟩ := tRootPt_def h2 hb (root_eq (-d) (Or.inr (Or.inr rfl)))
    rw [hδ, e', kummerAt_some_of_ne h (neg_ne_zero.mpr hd), kummerAt_some_of_ne h (Ne.symm hd2)]
    show _ = (sqc ((-1 : ℚ) ^ 1 * d ^ 1), sqc ((-1 : ℚ) ^ 1 * 2 ^ 1 * d ^ 1))
    congr 1 <;> congr 1 <;> ring

end Torsion

/-! ## The Selmer bound -/

/-- **`R7D.Gap_SelmerBound` proved** (v1 Lemma 3.3 + Proposition 3.6, upper-bound half). -/
theorem gap_SelmerBound_proved : Gap_SelmerBound := by
  intro l h5 hsq u v hspan P
  have hl0 : l ≠ 0 := by omega
  have hodd : Odd l := odd_of_mod_eight_eq_five h5
  have hl' : (l : ℚ) ≠ 0 := by exact_mod_cast hl0
  set 𝒞 := natConfig l hodd
  have hcls : 𝒞.prodClass = 5 := by
    rw [natConfig_prodClass hodd hsq, natCast_zmod8_of_mod h5]; rfl
  -- `selRep P = selPair l σ` with `σ` a solution
  obtain ⟨σ, hσP⟩ := sel2_subset_range_selPair hodd (selRep_mem_sel2 hl0 P)
  have hσ : 𝒞.IsSol σ := (prop0 h5 hsq σ).2 (hσP ▸ selRep_mem_sel2 hl0 P)
  set e := σ.a0
  set f := σ.b1
  set τ := uadd σ (tors e f)
  have hτ : 𝒞.IsSol τ := (Rank5b.Config.isSol_uadd_tors 𝒞 hcls σ e f).2 hσ
  have ha1 : σ.a1 = 0 := RouteK.Config.IsSol.a1_eq_zero 𝒞 hσ
  have hab : σ.a0 = σ.b0 := hσ.2.2.1
  have hτa0 : τ.a0 = 0 := by simp only [τ, uadd, tors, e, CharTwo.add_self_eq_zero]
  have hτa1 : τ.a1 = 0 := by simp only [τ, uadd, tors, ha1, add_zero]
  have hτb0 : τ.b0 = 0 := by simp only [τ, uadd, tors, e, hab, CharTwo.add_self_eq_zero]
  have hτb1 : τ.b1 = 0 := by simp only [τ, uadd, tors, f, CharTwo.add_self_eq_zero]
  have hN := inN_of_isSol hodd hτ hτa0 hτa1 hτb0 hτb1
  -- `σ = τ + tors e f`
  have hστ : σ = uadd τ (tors e f) := (uadd_tors_tors σ e f).symm
  -- `δ(P)` in square classes
  have hδP : delta (l : ℚ) P =
      (sqc ((classInt l τ.a0 τ.a1 τ.u : ℤ) : ℚ) * sqc ((classInt l e 0 (fun _ => f) : ℤ) : ℚ),
       sqc ((classInt l τ.b0 τ.b1 τ.v : ℤ) : ℚ) * sqc ((classInt l e f (fun _ => e) : ℤ) : ℚ)) := by
    have h1 : delta (l : ℚ) P = (sqc ((selRep P).1 : ℚ), sqc ((selRep P).2 : ℚ)) := by
      simp only [selRep, sqc_sqfRep]
    rw [h1, ← hσP, hστ]
    simp only [selPair, uadd, tors]
    rw [sqc_classInt_add, show (fun _ : l.primeFactors => f) = fun _ => f from rfl,
      sqc_classInt_add]
  obtain ⟨Q, hQ, hδQ⟩ := exists_tors hl' e f
  refine ⟨Q, hQ, ?_⟩
  rw [hδP, hδQ, classInt_tors_fst l hsq, classInt_tors_snd l hsq, hτa0, hτa1, hτb0, hτb1,
    classInt_zero_zero, classInt_zero_zero]
  rcases hspan.2.2 τ.u τ.v hN with ⟨hu, hv⟩ | ⟨hu, hv⟩
  · left
    have h0 : ∀ S : Finset ℕ, qpow S 0 = 1 := fun S => by simp [qpow]
    simp only [hu, hv, h0, sqc_one', one_mul]
  · right
    rw [hu, hv, cvec, Prod.mk_mul_mk, mul_comm (sqc (qpow _ u)), mul_comm (sqc (qpow _ v))]

end R8D
end H10NumberFields

#print axioms H10NumberFields.R8D.gap_SelmerBound_proved
