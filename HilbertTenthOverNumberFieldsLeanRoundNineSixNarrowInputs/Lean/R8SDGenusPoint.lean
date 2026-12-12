import Mathproof.H10NumberFields.R7Full

/-!
# Spike: Prop 3.14 without Gross–Zagier or the root number

Bhargava–Burungale, arXiv 2611.16130 **v2**, §2, "The genus-point criterion" (lit/2611.16130.txt
l.~430–455), obtain *positive algebraic rank* of `E_D` directly from Tian–Yuan–Zhang's genus point,
with no Gross–Zagier and no L-function:

* the proof of [TYZ17, Thm 3.5(2)] forces **each** of its two bracketed genus sums (indexed by
  `d₀ ≡ 5` and by `d₀ ≡ 7 (mod 8)`) to be even if `P(D) ∈ A(K_D)⁻ + A[4]`;
* [TYZ17, Lemma 3.18]: a torsion `P(D)` would lie in `A[4]`;
* [TYZ17, Thm 3.5(1)]: the image of `2P(D)` under a 2-isogeny `A → E₁` lies in `E₁(K_D)⁻ ≅ E_D(ℚ)`.

So an odd genus sum gives a point of infinite order on `E_D(ℚ)`. v2 records this for the second
sum (its (2.4)); the argument is identical for the first sum `T_5a`, which is the one our v1 route
uses (and the one whose literal and intended readings agree, per Deicyde nt-tyz §1.2).

`Gap_TYZGenusPt5a` below therefore replaces the three hypotheses `R7D.Gap_TYZ5a` (analytic),
`R7D.Gap_RootNumber` and `R7D.Gap_GZ` of `R7Full.undecidable` by ONE statement, about points only.
Everything else here is a copy of R7-D's glue (`cor310`, `pt_of_spannedB`,
`gap_Prop314Z_of_thm37`) with the analytic step swapped out.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8SD

open R7D Finset Matrix

/-- **Gap (TYZ genus point, first sum).** For squarefree `l ≡ 5 (mod 8)` with odd first genus sum
`T_5a(l)`, `E_l(ℚ)` has a point of infinite order. Source: Y. Tian, X. Yuan, S.-W. Zhang,
Asian J. Math. 21 (2017), Thm 3.5(1), Lemma 3.18 and the proof of Thm 3.5(2) (refereed paper;
an in-proof implication, recorded for the second sum as (2.4) of arXiv 2611.16130v2 §2). -/
def Gap_TYZGenusPt5a : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → T5a l = 1 →
    ∃ P : (R7D.curveE (l : ℚ)).toAffine.Point, ¬ IsOfFinAddOrder P

/-- What `cor310` actually consumes: positive rank on the determinant family. -/
def Gap_PosRankDet : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → (bord l.primeFactors).det ≠ 0 →
    ∃ P : (R7D.curveE (l : ℚ)).toAffine.Point, ¬ IsOfFinAddOrder P

theorem gap_PosRankDet_of (gP : Gap_TYZGenusPt5a) (gS : Gap_Smith5a) : Gap_PosRankDet := by
  intro l h5 hsq hdet
  apply gP l h5 hsq
  rw [← gS l h5 hsq]
  exact zmod2_eq_one_of_ne_zero hdet

/-- The old analytic chain is one instance of `Gap_PosRankDet` (sanity: nothing is lost). -/
theorem gap_PosRankDet_of_analytic (gT : Gap_TYZ) (gR : Gap_RootNumber) (gGZ : Gap_GZ) :
    Gap_PosRankDet := fun l h5 hsq hdet =>
  gGZ l (by omega) hsq (thm37_of gT gR l h5 hsq hdet)

theorem cor310' (gP : Gap_PosRankDet) (gD : Gap_Descent)
    {l : ℕ} (h5 : l % 8 = 5) (hsq : Squarefree l) (u v : l.primeFactors → ZMod 2)
    (hS : SpanN l.primeFactors u v)
    (h1 : yv l.primeFactors ⬝ᵥ u + zv l.primeFactors ⬝ᵥ v = 1) :
    R3B.HasPtSq (l : ℚ) (qpow l.primeFactors u) := by
  have hprod : ∏ q ∈ l.primeFactors, q = l := Nat.prod_primeFactors_of_squarefree hsq
  have hdet := bord_det_ne_zero l.primeFactors (oddPrimes_of_five h5) (by rw [hprod]; exact h5)
    u v hS.1 hS.2.2 h1
  have hl : 0 < l := by omega
  exact gD l h5 hsq u v hS (gap_MordellWeil_proved l hl) (gP l h5 hsq hdet)

theorem pt_of_spannedB' (gP : Gap_PosRankDet) (gD : Gap_Descent)
    {β l : ℕ} (h5 : l % 8 = 5) (hsq : Squarefree l) (hβ : β ∣ l) (hβsq : Squarefree β)
    (h7 : β % 8 = 7) (hB : SpannedB β l) : R3B.HasPtSq (l : ℚ) (β : ℚ) := by
  obtain ⟨v, hS, hz⟩ := hB
  have hl : l ≠ 0 := by omega
  have h1 : yv l.primeFactors ⬝ᵥ uB β l + zv l.primeFactors ⬝ᵥ v = 1 := by
    rw [y_uB hβ hl hβsq h7, hz, add_zero]
  have := cor310' gP gD h5 hsq _ _ hS h1
  rwa [qpow_uB hβ hl hβsq] at this

theorem gap_Prop314Z_of_posRank (gP : Gap_PosRankDet) (gD : Gap_Descent) (g311 : Gap_Prop311)
    (gWA : Gap_WeakApprox) : R3B.Gap_Prop314Z := by
  obtain ⟨D, hD⟩ := gWA
  refine ⟨D, fun z => ?_⟩
  by_cases hz : z = 0
  · left; simp [hz]
  obtain ⟨μ, hμ, δ, hδ, t, β, η, hc, h1, hH, ⟨s, hs, hbs⟩, ⟨c, hc0, hHc⟩⟩ := hD z hz
  obtain ⟨n, hn5, hnsq, hβn, hnη, hBn, hBnη⟩ := g311 β η hc
  obtain ⟨-, -, hβsq, hηsq, -, h7, h1η, -, -⟩ := hc
  have hnη5 : (n * η) % 8 = 5 := by rw [Nat.mul_mod, hn5, h1η]
  have hnηsq : Squarefree (n * η) := Nat.squarefree_mul_iff.mpr ⟨hnη, hnsq, hηsq⟩
  have P1 := pt_of_spannedB' gP gD hn5 hnsq hβn hβsq h7 hBn
  have P2 := pt_of_spannedB' gP gD hnη5 hnηsq (hβn.trans (Nat.dvd_mul_right n η)) hβsq h7 hBnη
  have hn0' : n ≠ 0 := by omega
  have hn0 : (n : ℚ) ≠ 0 := by exact_mod_cast hn0'
  right
  refine ⟨μ, hμ, δ, hδ, t, (n : ℚ), ?_, ?_, ?_, ?_⟩
  · simpa using h1
  · exact mul_ne_zero hn0 hH
  · exact hasPtSq_scale P1 hs hbs
  · have P3 := hasPtSq_twist P2 hc0
    have he : ((n * η : ℕ) : ℚ) * c ^ 2 = (n : ℚ) * R3B.H μ δ (z : ℚ) t := by
      rw [hHc]; push_cast; ring
    rw [he] at P3
    exact hasPtSq_scale P3 hs hbs

/-- `R3B.Gap_Prop314Z` with no Gross–Zagier, no root number and no L-function. -/
theorem gap_Prop314Z_of_genusPt (gP : Gap_TYZGenusPt5a) (gSm : Gap_Smith5a)
    (gSB : Gap_SelmerBound) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox) : R3B.Gap_Prop314Z :=
  gap_Prop314Z_of_posRank (gap_PosRankDet_of gP gSm) (gap_Descent_of_selmerBound gSB) g311 gWA

/-- `R7Full.undecidable` with `gT5 gRN gGZ` replaced by the single `gP` (9 inputs instead of 11). -/
theorem undecidable_genusPt (gU : R7C.Gap_A1_SelmerUpper)
    (gR : R7B.Gap_KMM_RMST) (gGY : R7B.Gap_KMM_GY) (g7 : R7B.Gap_KMM_Sec7)
    (gP : Gap_TYZGenusPt5a) (gSm : Gap_Smith5a)
    (gSB : Gap_SelmerBound) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K :=
  R7BFinal.undecidable_AB2
    (R7C.gap_Lemma33_Selmer_of_descent (R7C.gap_A1_Descent_of_upper gU)) gR gGY g7
    (gap_Prop314Z_of_genusPt gP gSm gSB g311 gWA) hA K

end R8SD
end H10NumberFields

#print axioms H10NumberFields.R8SD.gap_PosRankDet_of_analytic
#print axioms H10NumberFields.R8SD.undecidable_genusPt
