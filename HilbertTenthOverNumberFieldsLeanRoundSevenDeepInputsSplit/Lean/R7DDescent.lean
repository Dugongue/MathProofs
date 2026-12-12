import Mathproof.H10NumberFields.R7DProp314
import Mathproof.H10NumberFields.R7DZMordellWeil
import Mathproof.H10NumberFields.R7DZTorsion2
import Mathproof.H10NumberFields.R7DZCounting

/-!
# `Gap_MordellWeil` proved, `Gap_Descent` reduced to the Selmer bound

Uses the port (files `R7DZ*.lean`, Apache-2.0, from Deicyde/diophantine-z-q commit f81ade8) of
the complete 2-descent `δ_l(P) = (x, x − l)` on `E_l = C_l : y² = x³ − l² x`, its kernel `2E_l(ℚ)`,
`#E_l(ℚ)[2] = 4`, the RK9 counting lemma and Mordell's theorem.

* `gap_MordellWeil_proved : Gap_MordellWeil`.
* `Gap_SelmerBound` (new, strictly smaller than `Gap_Descent`): the upper-bound half of v1
  Lemma 3.3 + Proposition 3.6 — every `δ_l(P)` lies in `δ_l(E_l[2]) · {1, (q^u, q^v)}` when `N(l)` is
  the line through `(u, v)`.
* `gap_Descent_of_selmerBound : Gap_SelmerBound → Gap_Descent`: the counting argument of v1
  l.1129–1135 (`δ` injective on `E/2E`, `#E/2E ≥ 8`, `#(T_l ∪ T_l c) ≤ 8`, so `c ∈ δ(E)`; a preimage
  is not 2-torsion since otherwise the image would have at most 4 elements).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7D

open ZInQ ZInQ.Descent ZInQ.RouteK.Rank WeierstrassCurve WeierstrassCurve.Affine

theorem curveE_eq (l : ℚ) : curveE l = shortCurve (-l ^ 2) := rfl

/-- **`Gap_MordellWeil` proved** (Mordell's theorem for `E_l`, from the Deicyde port). -/
theorem gap_MordellWeil_proved : Gap_MordellWeil := fun l hl => by
  rw [curveE_eq]; exact mordellWeil_C (by omega)

/-- The class `(q^u, q^v) ∈ (ℚ^×/ℚ^{×2})²`. -/
noncomputable def cvec (S : Finset ℕ) (u v : S → ZMod 2) : SqClass ℚ × SqClass ℚ :=
  (sqc (qpow S u), sqc (qpow S v))

/-- **Gap (Selmer bound; v1 Lemma 3.3 and Proposition 3.6, upper-bound half).** For squarefree
`l ≡ 5 (mod 8)` with `N(l)` the line through `(u, v)`, every rational point `P` of `E_l` has
`δ_l(P) ∈ δ_l(E_l(ℚ)[2]) · {1, (q^u, q^v)}`, where `δ_l(P) = (x, x − l)` (Silverman X.1.4).
Source: arXiv 2611.16130v1, Lemma 3.3 (local images `I_v`; parts (2), (3) use
`|E(ℚ_q)/2E(ℚ_q)| = |E(ℚ_q)[2]|·|2|_q^{-1}`, Silverman VII.6.3) and Proposition 3.6 (Monsky matrix
description of `Sel₂`, quadratic reciprocity), with `δ(E(ℚ)) ⊆ Sel₂` (Silverman X.4.2).
Elementary but not formalized here. -/
def Gap_SelmerBound : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → ∀ u v : l.primeFactors → ZMod 2,
    SpanN l.primeFactors u v → ∀ P : (shortCurve (-(l : ℚ) ^ 2)).toAffine.Point,
      ∃ Q : (shortCurve (-(l : ℚ) ^ 2)).toAffine.Point, 2 • Q = 0 ∧
        (delta (l : ℚ) P = delta (l : ℚ) Q ∨
          delta (l : ℚ) P = delta (l : ℚ) Q * cvec l.primeFactors u v)

theorem qpow_ne_zero (S : Finset ℕ) (hS : ∀ q ∈ S, q ≠ 0) (u : S → ZMod 2) : qpow S u ≠ 0 := by
  unfold qpow
  rw [Finset.prod_ne_zero_iff]
  intro q _
  split_ifs
  · exact_mod_cast hS q q.2
  · exact one_ne_zero

/-- **`Gap_Descent` from the Selmer bound** (counting, v1 l.1129–1135). -/
theorem gap_Descent_of_selmerBound (gS : Gap_SelmerBound) : Gap_Descent := by
  intro l h5 hsq u v hspan hfg hinf
  classical
  have hl : l ≠ 0 := by omega
  have hl' : (l : ℚ) ≠ 0 := by exact_mod_cast hl
  set E := (shortCurve (-(l : ℚ) ^ 2)).toAffine.Point
  have hfg' : AddGroup.FG E := mordellWeil_C hl
  obtain ⟨P0, hP0⟩ := hinf
  have hinf' : ∃ a : E, ¬IsOfFinAddOrder a := ⟨P0, hP0⟩
  set δh := deltaHom (d := (l : ℚ)) rat_two_ne_zero hl'
  have hfi := finiteIndex_two hl
  have h8 : 8 ≤ Nat.card (E ⧸ (nsmulAddMonoidHom 2 : E →+ E).range) :=
    eight_le_card_quotient_two (card_ker_two_nsmul_eq_four rat_two_ne_zero hl') hinf'
  -- `#(E/2E) = #δ(E)`
  have hcard : Nat.card (E ⧸ (nsmulAddMonoidHom 2 : E →+ E).range) =
      (Set.range (delta (l : ℚ))).ncard := by
    rw [← deltaHom_ker_eq hl, Nat.card_congr (QuotientAddGroup.quotientKerEquivRange δh).toEquiv,
      ← Nat.card_coe_set_eq]
    have : ((δh.range : AddSubgroup _) : Set (Additive (SqClass ℚ × SqClass ℚ))) =
        Additive.ofMul '' Set.range (delta (l : ℚ)) := by
      rw [AddMonoidHom.coe_range, ← Set.range_comp]; rfl
    rw [show Nat.card δh.range = Nat.card ((δh.range : AddSubgroup _) :
      Set (Additive (SqClass ℚ × SqClass ℚ))) from rfl, this, Nat.card_coe_set_eq,
      Set.ncard_image_of_injective _ Additive.ofMul.injective]
    exact (Nat.card_coe_set_eq _).symm
  rw [hcard] at h8
  -- `T = δ(E[2])`, at most 4 elements, closed under multiplication
  set E2 : Set E := {Q | 2 • Q = 0}
  have hE2card : E2.ncard = 4 := by
    have := card_ker_two_nsmul_eq_four (d := (l : ℚ)) rat_two_ne_zero hl'
    rw [← Nat.card_coe_set_eq]
    exact this
  have hE2fin : E2.Finite := Set.finite_of_ncard_ne_zero (by rw [hE2card]; norm_num)
  set T : Set (SqClass ℚ × SqClass ℚ) := delta (l : ℚ) '' E2
  have hTfin : T.Finite := hE2fin.image _
  have hTcard : T.ncard ≤ 4 := hE2card ▸ Set.ncard_image_le hE2fin
  set c := cvec l.primeFactors u v
  set G : Set (SqClass ℚ × SqClass ℚ) := T ∪ (· * c) '' T
  have hGfin : G.Finite := hTfin.union (hTfin.image _)
  have hrange : Set.range (delta (l : ℚ)) ⊆ G := by
    rintro _ ⟨P, rfl⟩
    obtain ⟨Q, hQ, h | h⟩ := gS l h5 hsq u v hspan P
    · exact Or.inl ⟨Q, hQ, h.symm⟩
    · exact Or.inr ⟨delta (l : ℚ) Q, ⟨Q, hQ, rfl⟩, h.symm⟩
  have hGcard : 8 ≤ G.ncard := h8.trans (Set.ncard_le_ncard hrange hGfin)
  -- `c ∉ T`: otherwise `G = T` has at most 4 elements
  have hcT : c ∉ T := by
    rintro ⟨Q₀, hQ₀, hc⟩
    have hGT : G ⊆ T := by
      rintro _ (h | ⟨_, ⟨Q, hQ, rfl⟩, rfl⟩)
      · exact h
      · refine ⟨Q + Q₀, ?_, ?_⟩
        · show 2 • (Q + Q₀) = 0
          rw [smul_add, show (2 • Q : E) = 0 from hQ, show (2 • Q₀ : E) = 0 from hQ₀, add_zero]
        · rw [delta_add rat_two_ne_zero hl', hc]
    have := (Set.ncard_le_ncard hGT hTfin).trans hTcard
    omega
  -- `c ∈ δ(E)`
  have hd0 : delta (l : ℚ) (0 : E) = 1 := by simp [delta, Prod.one_eq_mk]
  have hcG : c ∈ G := Or.inr ⟨1, ⟨0, show (2 • (0 : E)) = 0 from nsmul_zero 2, hd0⟩, one_mul c⟩
  have hGle : G.ncard ≤ 8 :=
    (Set.ncard_union_le _ _).trans (by have := Set.ncard_image_le (f := (· * c)) hTfin; omega)
  have hreq : Set.range (delta (l : ℚ)) = G :=
    Set.eq_of_subset_of_ncard_le hrange (by omega) hGfin
  rw [← hreq] at hcG
  obtain ⟨R, hR⟩ := hcG
  have hR2 : R ∉ E2 := fun h => hcT ⟨R, h, hR⟩
  rcases R with _ | ⟨x, y, hxy⟩
  · exact absurd (show (2 • (0 : E)) = 0 from nsmul_zero 2) hR2
  have hy : y ≠ 0 := fun h0 =>
    hR2 ((shortCurve_two_nsmul_some_eq_zero_iff (A := -(l : ℚ) ^ 2) hxy).mpr h0)
  have hx : x ≠ 0 := by
    rintro rfl
    have := (shortCurve_equation_iff _ 0 y).mp hxy.1
    apply hy; simpa using this
  have h1 := congrArg Prod.fst hR
  simp only [delta, kummerAt_some_of_ne hxy hx, sub_zero, cvec, c] at h1
  have hq0 : qpow l.primeFactors u ≠ 0 :=
    qpow_ne_zero _ (fun q hq => (Nat.prime_of_mem_primeFactors hq).ne_zero) u
  obtain ⟨w, hw, hxw⟩ := (sqc_eq_sqc_iff hx hq0).mp h1
  refine ⟨w, y, hw, ?_⟩
  rw [← hxw]
  have := (shortCurve_equation_iff _ x y).mp hxy.1
  rw [this]; ring

/-- `Gap_Descent` with Mordell–Weil proved: only the Selmer bound remains. -/
theorem gap_Prop314Z_of_selmer (gT : Gap_TYZ) (gR : Gap_RootNumber) (gGZ : Gap_GZ)
    (gS : Gap_SelmerBound) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox) : R3B.Gap_Prop314Z :=
  gap_Prop314Z_of_subgaps gT gR gGZ gap_MordellWeil_proved (gap_Descent_of_selmerBound gS) g311 gWA

end R7D
end H10NumberFields

#print axioms H10NumberFields.R7D.gap_MordellWeil_proved
#print axioms H10NumberFields.R7D.gap_Descent_of_selmerBound
#print axioms H10NumberFields.R7D.gap_Prop314Z_of_selmer
