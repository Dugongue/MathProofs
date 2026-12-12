import Mathproof.H10NumberFields.R7DMonsky
import Mathproof.H10NumberFields.R3BPheidas
import Mathlib.AlgebraicGeometry.EllipticCurve.LFunction
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# `R3B.Gap_Prop314Z` decomposed into its literature inputs

`R3B.Gap_Prop314Z` is the integer case of Proposition 3.14 of arXiv 2611.16130v1 (A. Burungale,
"A Diophantine definition of ℤ in ℚ"; text of arXiv 2611.16130v1
l.1306–1345). Its proof (§3.2–3.6) is assembled here from:

Deep (analytic) inputs, each a statement about the congruent-number curves
`E_l : y² = x³ − l² x` over `ℚ`, with Mathlib's `WeierstrassCurve.LSeries`:
* `Gap_TYZ` — v1 Theorem 3.7 minus the root number: for squarefree `l ≡ 5 (mod 8)` with non-zero
  bordered Monsky determinant, `ord_{s=1} L(E_l, s) ≤ 1`. Tian–Yuan–Zhang, Asian J. Math. 21 (2017)
  721–774, Thm 1.4 (first genus sum), in Smith's determinant form (arXiv 1603.08479, Thm 2.2,
  Table 2 row 5(a); the identity is proved in v1 Appendix A). Rests on Waldspurger and
  Yuan–Zhang–Zhang.
* `Gap_RootNumber` — `L(E_l, 1) = 0` for `l ≡ 5 (mod 8)` (root number `−1`: Birch–Stephens,
  Topology 5 (1966); functional equation from Deuring/Shimura, `E_l` has CM by `ℤ[i]`).
* `Gap_GZ` — analytic rank one ⇒ a point of infinite order: Gross–Zagier, Invent. Math. 84 (1986),
  with an auxiliary imaginary quadratic field satisfying the Heegner hypothesis and
  `L(E^K, 1) ≠ 0` (Bump–Friedberg–Hoffstein, Ann. of Math. 131 (1990); Murty–Murty, Ann. of
  Math. 133 (1991)); modularity of the CM curve `E_l` (Deuring, Shimura). Kolyvagin is **not**
  needed (only rank ≥ 1 is used). The stronger Kolyvagin form (Deicyde's `KolyvaginRankOne`)
  implies it: `gap_GZ_of_kolyvagin`.

Elementary (textbook / in-paper) inputs, not formalized here:
* `Gap_MordellWeil` — `E_l(ℚ)` finitely generated (Mordell 1922). Proved in Lean (v4.35) for these
  curves in Deicyde/diophantine-z-q (Route K `fg_points`, now `Contrib/PoleRC/MordellWeilM.lean`).
* `Gap_Descent` — v1 Lemma 3.3 + Proposition 3.6 (`Sel₂(E_l) = T_l ⊕ N(l)`) with Silverman X.1.4:
  if `N(l)` is the line through `(u, v)` and `E_l(ℚ)` is finitely generated with a point of infinite
  order, then `E_l` has a rational point with `x ∈ q^u ℚ^{×2}`. The counting step is Deicyde's
  RK9 (`loc_of_mem_sel2_of_infinite_order`, proved in Lean v4.35 for its explicit `Sel2 d`).
* `Gap_Prop311` — v1 Proposition 3.11 (Pfaffian, CRT, Dirichlet).
* `Gap_WeakApprox` — v1 §3.1 ((3.2), (3.3), the choice of `D`) and the first two paragraphs of
  the proof of Proposition 3.14 (choice of `μ, δ, t`, verification of (3.7)).

Proved here (standard axioms): Lemma 3.5, 3.8, 3.9 (in `R7DMonsky`), Corollary 3.10 from the gaps
(`cor310`), the root-number step (`thm37_of`), the last paragraph of the proof of Proposition 3.14
(twist `E_{nη} ≅ E_{nH'}`, square classes, `q^{1_B} = β`, `yᵀ1_B = 1`), and
`gap_Prop314Z_of_subgaps : … → R3B.Gap_Prop314Z`.

External code: the definitions `AnalyticRankOne` and `KolyvaginRankOne` and the lemma
`exists_not_isOfFinAddOrder_of_rank` are copied from Deicyde/diophantine-z-q (commit f81ade8,
`ZInQKernel/Hypotheses/PoleManuscript.lean`, `ZInQKernel/Contrib/PoleRC/CRM.lean`),
Apache License 2.0.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7D

open Finset Matrix

/-! ## The curves and analytic rank -/

/-- `E_l : y² = x³ − l² x`. -/
def curveE (l : ℚ) : WeierstrassCurve ℚ := ⟨0, 0, 0, -l ^ 2, 0⟩

theorem curveE_isElliptic {l : ℚ} (hl : l ≠ 0) : (curveE l).IsElliptic := by
  refine ⟨?_⟩
  have : (curveE l).Δ = 64 * l ^ 6 := by
    simp only [curveE, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆, WeierstrassCurve.b₈]; ring
  rw [this]
  exact isUnit_iff_ne_zero.mpr (mul_ne_zero (by norm_num) (pow_ne_zero 6 hl))

/-- `ord_{s=1} L(E, s) = 1` (copied from Deicyde/diophantine-z-q, `ZInQ.Manuscript.AnalyticRankOne`,
Apache-2.0): some entire function agrees with Mathlib's `L`-series on `Re s > 3/2` and vanishes to
order exactly one at `s = 1`. -/
def AnalyticRankOne (E : WeierstrassCurve ℚ) : Prop :=
  ∃ F : ℂ → ℂ, Differentiable ℂ F ∧ (∀ s : ℂ, 3 / 2 < s.re → F s = E.LSeries s) ∧
    analyticOrderAt F 1 = 1

/-- `ord_{s=1} L(E, s) ≤ 1`, same convention. -/
def AnalyticOrderLeOne (E : WeierstrassCurve ℚ) : Prop :=
  ∃ F : ℂ → ℂ, Differentiable ℂ F ∧ (∀ s : ℂ, 3 / 2 < s.re → F s = E.LSeries s) ∧
    analyticOrderAt F 1 ≤ 1

/-! ## The deep gaps -/

/-- **Gap (v1 Theorem 3.7, analytic half; Tian–Yuan–Zhang).** For squarefree `l ≡ 5 (mod 8)` with
`det [[M₁, w], [wᵀ, 0]] ≠ 0` over `𝔽₂` (Monsky data of the primes of `l`), `L(E_l, s)` continues to
an entire function vanishing to order at most one at `s = 1`.
Source: Y. Tian, X. Yuan, S.-W. Zhang, *Genus periods, genus points and congruent number problem*,
Asian J. Math. 21 (2017) 721–774, Theorem 1.4 (first genus sum; **peer-reviewed**), in A. Smith's
determinant form (arXiv 1603.08479, Thm 2.2, Table 2 row 5(a); preprint), whose identity is proved
in arXiv 2611.16130v1 Appendix A (preprint). Caution (Deicyde, `RouteK/Rank5b/Sec3/TYZ.lean`):
TYZ's Thm 1.2 is false as printed when all `d_i > 1`; the `n ≡ 5 (mod 8)` case is read from TYZ
Thm 3.5 and §3.3. Inputs: Waldspurger (Compositio 54 (1985)), Yuan–Zhang–Zhang (Annals of Math.
Studies 184 (2013)). The continuation itself exists by modularity of the CM curve `E_l`. -/
def Gap_TYZ : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → (bord l.primeFactors).det ≠ 0 →
    AnalyticOrderLeOne (curveE l)

/-- **Gap (root number −1).** For squarefree `l ≡ 5 (mod 8)`, every entire continuation of
`L(E_l, s)` vanishes at `s = 1`. Source: the root number of `E_l` is `−1` for `l ≡ 5, 6, 7 (mod 8)`
(B. J. Birch, N. M. Stephens, *The parity of the rank of the Mordell–Weil group*, Topology 5 (1966)
295–299; **peer-reviewed**), and the functional equation `Λ(2 − s) = −Λ(s)` (Hecke L-function of
the Grössencharacter of `ℚ(i)`, Deuring). -/
def Gap_RootNumber : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → ∀ F : ℂ → ℂ, Differentiable ℂ F →
    (∀ s : ℂ, 3 / 2 < s.re → F s = (curveE l).LSeries s) → F 1 = 0

/-- **v1 Theorem 3.7** as printed (Tian–Yuan–Zhang in Smith's form): analytic rank one. -/
def Gap_Thm37 : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → (bord l.primeFactors).det ≠ 0 →
    AnalyticRankOne (curveE l)

/-- **Gap (Gross–Zagier).** For positive squarefree `l`, analytic rank one of `E_l` gives a rational
point of infinite order. Source: B. Gross, D. Zagier, *Heegner points and derivatives of
L-series*, Invent. Math. 84 (1986) 225–320 (Thm I.6.3 with V.2.1: `ĥ(y_K) = c·L'(E/K, 1)`;
**peer-reviewed**), applied over an imaginary quadratic `K` with the Heegner hypothesis and
`L(E^K, 1) ≠ 0` (Bump–Friedberg–Hoffstein, Ann. of Math. 131 (1990) 53–127; Murty–Murty, Ann. of
Math. 133 (1991) 447–475; **peer-reviewed**); `E_l` is modular as a CM curve (Deuring; Shimura,
J. Math. Soc. Japan 23 (1971)). -/
def Gap_GZ : Prop :=
  ∀ l : ℕ, 0 < l → Squarefree l → AnalyticRankOne (curveE l) →
    ∃ P : (curveE l).toAffine.Point, ¬ IsOfFinAddOrder P

/-- Kolyvagin's rank-one theorem for all elliptic curves over `ℚ` (copied from Deicyde,
`ZInQ.Manuscript.PoleRC.KolyvaginRankOne`, Apache-2.0): BCDT modularity (J. AMS 14 (2001)) +
Gross–Zagier + Kolyvagin (Grothendieck Festschrift II, 1990). Stronger than `Gap_GZ`. -/
def KolyvaginRankOne : Prop :=
  ∀ E : WeierstrassCurve ℚ, E.IsElliptic → AnalyticRankOne E →
    Module.rank ℤ E.toAffine.Point = 1

/-- Rank one gives a point of infinite order (Deicyde, `CRM.lean`, Apache-2.0). -/
theorem exists_not_isOfFinAddOrder_of_rank {M : Type*} [AddCommGroup M]
    (h : Module.rank ℤ M = 1) : ∃ P : M, ¬ IsOfFinAddOrder P := by
  by_contra hcon
  have hcon' : ∀ P : M, IsOfFinAddOrder P := fun P => by_contra fun h => hcon ⟨P, h⟩
  have : Module.rank ℤ M = 0 := by
    rw [rank_eq_zero_iff]
    intro x
    obtain ⟨n, hn, hx⟩ := isOfFinAddOrder_iff_nsmul_eq_zero.mp (hcon' x)
    exact ⟨n, by exact_mod_cast hn.ne', by rw [natCast_zsmul]; exact hx⟩
  rw [this] at h
  exact zero_ne_one h

theorem gap_GZ_of_kolyvagin (h : KolyvaginRankOne) : Gap_GZ := fun l hl _ hA =>
  exists_not_isOfFinAddOrder_of_rank
    (h _ (curveE_isElliptic (by exact_mod_cast hl.ne')) hA)

/-- v1 Theorem 3.7 from Tian–Yuan–Zhang (order ≤ 1) and the root number (order ≥ 1). -/
theorem thm37_of (gT : Gap_TYZ) (gR : Gap_RootNumber) : Gap_Thm37 := by
  intro l h5 hsq hdet
  obtain ⟨F, hF, hagree, hle⟩ := gT l h5 hsq hdet
  refine ⟨F, hF, hagree, ?_⟩
  have h0 : F 1 = 0 := gR l h5 hsq F hF hagree
  have hne : analyticOrderAt F 1 ≠ 0 :=
    analyticOrderAt_ne_zero.mpr ⟨hF.analyticAt 1, h0⟩
  rcases lt_or_eq_of_le hle with h | h
  · exact absurd (Order.lt_one_iff.mp h) hne
  · exact h

/-! ## The elementary gaps -/

/-- **Gap (Mordell).** `E_l(ℚ)` is finitely generated. Source: Mordell 1922; Silverman AEC VIII.6.7.
Proved in Lean v4.35 for these curves in Deicyde/diophantine-z-q (Route K `fg_points`; Apache-2.0),
from Mathlib's `AddCommGroup.fg_of_descent'` and the naive-height API. -/
def Gap_MordellWeil : Prop :=
  ∀ l : ℕ, 0 < l → AddGroup.FG (curveE l).toAffine.Point

/-- `q^u = ∏_{q : u_q = 1} q`. -/
noncomputable def qpow (S : Finset ℕ) (u : S → ZMod 2) : ℚ :=
  ∏ q : S, if u q = 1 then ((q : ℕ) : ℚ) else 1

/-- `N(l)` is the line spanned by `(u, v) ≠ 0`. -/
def SpanN (S : Finset ℕ) (u v : S → ZMod 2) : Prop :=
  InN S u v ∧ ¬ (u = 0 ∧ v = 0) ∧
    ∀ u' v', InN S u' v' → (u' = 0 ∧ v' = 0) ∨ (u' = u ∧ v' = v)

/-- **Gap (2-descent; v1 Lemma 3.3, Proposition 3.6, Silverman X.1.4 / X.4.2).** For squarefree
`l ≡ 5 (mod 8)`: if `N(l)` is the line through `(u, v)`, `E_l(ℚ)` is finitely generated and has a
point of infinite order, then `E_l` has a rational point with `x ∈ q^u ℚ^{×2}`.
Proof (v1 l.1129–1135): `δ(E_l(ℚ)) ⊆ Sel₂ = T_l ⊕ N(l)` has 8 elements; `δ` is injective on
`E/2E`, which has ≥ 8 elements; so `(q^u, q^v) = δ(R)`. Elementary, not formalized here; Deicyde
RK9 (`loc_of_mem_sel2_of_infinite_order`) is the same counting argument in Lean (v4.35). -/
def Gap_Descent : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → ∀ u v : l.primeFactors → ZMod 2,
    SpanN l.primeFactors u v → AddGroup.FG (curveE l).toAffine.Point →
    (∃ P : (curveE l).toAffine.Point, ¬ IsOfFinAddOrder P) →
    R3B.HasPtSq (l : ℚ) (qpow l.primeFactors u)

/-- The hypotheses (3.7) on `(β, η)` (v1 §3.5, l.1148–1152). -/
def Cond37 (β η : ℕ) : Prop :=
  0 < β ∧ 0 < η ∧ Squarefree β ∧ Squarefree η ∧ Nat.Coprime β η ∧ β % 8 = 7 ∧ η % 8 = 1 ∧
    (∀ b ∈ β.primeFactors, jacobiSym (η : ℤ) b = 1) ∧ (∀ j ∈ η.primeFactors, jacobiSym (β : ℤ) j = 1)

/-- `1_B` on the primes of `l`, `B` = primes of `β`. -/
def uB (β l : ℕ) : l.primeFactors → ZMod 2 := fun q => if (q : ℕ) ∣ β then 1 else 0

/-- `N(l)` is spanned by some `(1_B, v)` with `zᵀv = 0`. -/
def SpannedB (β l : ℕ) : Prop :=
  ∃ v, SpanN l.primeFactors (uB β l) v ∧ zv l.primeFactors ⬝ᵥ v = 0

/-- **Gap (v1 Proposition 3.11, l.1161–1260).** Under (3.7) there is a squarefree `n ≡ 5 (mod 8)`,
divisible by `β` and prime to `η`, such that `N(n)` and `N(nη)` are lines, each spanned by a vector
`(1_B, v)` with `zᵀv = 0`. Proof in v1: Pfaffian of `P(ε)`, Chinese remainder theorem and
Dirichlet's theorem for the auxiliary primes `I`, `q₀` (Lemma 3.12). Elementary, not formalized. -/
def Gap_Prop311 : Prop :=
  ∀ β η : ℕ, Cond37 β η → ∃ n : ℕ, n % 8 = 5 ∧ Squarefree n ∧ β ∣ n ∧ Nat.Coprime n η ∧
    SpannedB β n ∧ SpannedB β (n * η)

/-- **Gap (weak approximation; v1 §3.1 (3.2)–(3.3) and l.1308–1338).** There is a finite `D ⊆ ℚ^×`
such that for every non-zero integer `z` some `μ ∈ M`, `δ ∈ D`, `t ∈ ℚ` give `1 + δ z t² ≠ 0`,
`H' ≠ 0`, and positive squarefree `β, η` satisfying (3.7) with `μ z ∈ β ℚ^{×2}`, `H' ∈ η ℚ^{×2}`.
Elementary (weak approximation, local square classes), not formalized. -/
def Gap_WeakApprox : Prop :=
  ∃ D : Finset ℚ, ∀ z : ℤ, z ≠ 0 → ∃ μ ∈ R3B.multM, ∃ δ ∈ D, ∃ t : ℚ, ∃ β η : ℕ,
    Cond37 β η ∧ 1 + (δ : ℚ) * (z : ℚ) * t ^ 2 ≠ 0 ∧ R3B.H μ δ (z : ℚ) t ≠ 0 ∧
    (∃ s : ℚ, s ≠ 0 ∧ (μ : ℚ) * (z : ℚ) = (β : ℚ) * s ^ 2) ∧
    (∃ c : ℚ, c ≠ 0 ∧ R3B.H μ δ (z : ℚ) t = (η : ℚ) * c ^ 2)

/-! ## Corollary 3.10 -/

theorem oddPrimes_of_five {l : ℕ} (h5 : l % 8 = 5) : OddPrimes l.primeFactors := by
  intro q hq
  have hp := Nat.prime_of_mem_primeFactors hq
  refine ⟨hp, ?_⟩
  rcases hp.eq_two_or_odd with h2 | h2
  · exfalso
    have := Nat.dvd_of_mem_primeFactors hq
    rw [h2] at this
    omega
  · exact h2

/-- **Corollary 3.10** (v1 l.1120–1135), from Lemmas 3.5, 3.8, 3.9 (proved) and the gaps. -/
theorem cor310 (gT : Gap_Thm37) (gGZ : Gap_GZ) (gMW : Gap_MordellWeil) (gD : Gap_Descent)
    {l : ℕ} (h5 : l % 8 = 5) (hsq : Squarefree l) (u v : l.primeFactors → ZMod 2)
    (hS : SpanN l.primeFactors u v)
    (h1 : yv l.primeFactors ⬝ᵥ u + zv l.primeFactors ⬝ᵥ v = 1) :
    R3B.HasPtSq (l : ℚ) (qpow l.primeFactors u) := by
  have hprod : ∏ q ∈ l.primeFactors, q = l := Nat.prod_primeFactors_of_squarefree hsq
  have hdet := bord_det_ne_zero l.primeFactors (oddPrimes_of_five h5) (by rw [hprod]; exact h5)
    u v hS.1 hS.2.2 h1
  have hl : 0 < l := by omega
  exact gD l h5 hsq u v hS (gMW l hl) (gGZ l hl hsq (gT l h5 hsq hdet))

/-! ## The last paragraph of the proof of Proposition 3.14 -/

theorem filter_dvd_eq {β l : ℕ} (hβ : β ∣ l) (hl : l ≠ 0) :
    l.primeFactors.filter (· ∣ β) = β.primeFactors := by
  ext q
  simp only [mem_filter, Nat.mem_primeFactors]
  constructor
  · rintro ⟨⟨hp, -, -⟩, hq⟩
    exact ⟨hp, hq, fun h => hl (by rw [h] at hβ; exact Nat.eq_zero_of_zero_dvd hβ)⟩
  · rintro ⟨hp, hq, hβ0⟩
    exact ⟨⟨hp, hq.trans hβ, hl⟩, hq⟩

theorem uB_eq_one {β l : ℕ} (q : l.primeFactors) : uB β l q = 1 ↔ (q : ℕ) ∣ β := by
  unfold uB
  split_ifs with h
  · simp [h]
  · simp only [h, iff_false]; decide

theorem qpow_uB {β l : ℕ} (hβ : β ∣ l) (hl : l ≠ 0) (hsq : Squarefree β) :
    qpow l.primeFactors (uB β l) = β := by
  unfold qpow
  simp only [uB_eq_one]
  rw [prod_coe_sort l.primeFactors (fun q => if q ∣ β then ((q : ℕ) : ℚ) else 1),
    ← prod_filter, filter_dvd_eq hβ hl, ← Nat.cast_prod, Nat.prod_primeFactors_of_squarefree hsq]

theorem y_uB {β l : ℕ} (hβ : β ∣ l) (hl : l ≠ 0) (hsq : Squarefree β) (h7 : β % 8 = 7) :
    yv l.primeFactors ⬝ᵥ uB β l = 1 := by
  have hs : yv l.primeFactors ⬝ᵥ uB β l = ∑ q ∈ β.primeFactors, ybit q := by
    unfold dotProduct yv uB
    simp only [mul_ite, mul_one, mul_zero]
    rw [sum_coe_sort l.primeFactors (fun q => if q ∣ β then ybit q else 0), ← sum_filter,
      filter_dvd_eq hβ hl]
  rw [hs]
  have hodd : ∀ q ∈ β.primeFactors, q % 2 = 1 := by
    intro q hq
    have hp := Nat.prime_of_mem_primeFactors hq
    rcases hp.eq_two_or_odd with h2 | h2
    · have := Nat.dvd_of_mem_primeFactors hq
      rw [h2] at this; omega
    · exact h2
  have hc := prod_cls β.primeFactors hodd
  rw [Nat.prod_primeFactors_of_squarefree hsq] at hc
  have h8 : (β : ZMod 8) = 7 := by
    rw [← ZMod.natCast_mod, h7]; rfl
  rw [h8] at hc
  exact (bits_of_seven _ _ hc.symm).1

/-- From `SpannedB β l`, a point on `E_l` with `x ∈ β ℚ^{×2}` (Corollary 3.10 applied). -/
theorem pt_of_spannedB (gT : Gap_Thm37) (gGZ : Gap_GZ) (gMW : Gap_MordellWeil) (gD : Gap_Descent)
    {β l : ℕ} (h5 : l % 8 = 5) (hsq : Squarefree l) (hβ : β ∣ l) (hβsq : Squarefree β)
    (h7 : β % 8 = 7) (hB : SpannedB β l) : R3B.HasPtSq (l : ℚ) (β : ℚ) := by
  obtain ⟨v, hS, hz⟩ := hB
  have hl : l ≠ 0 := by omega
  have h1 : yv l.primeFactors ⬝ᵥ uB β l + zv l.primeFactors ⬝ᵥ v = 1 := by
    rw [y_uB hβ hl hβsq h7, hz, add_zero]
  have := cor310 gT gGZ gMW gD h5 hsq _ _ hS h1
  rwa [qpow_uB hβ hl hβsq] at this

theorem hasPtSq_scale {l c c' s : ℚ} (h : R3B.HasPtSq l c) (hs : s ≠ 0) (hc : c' = c * s ^ 2) :
    R3B.HasPtSq l c' := by
  obtain ⟨w, y, hw, hy⟩ := h
  refine ⟨w / s, y, div_ne_zero hw hs, ?_⟩
  have : c' * (w / s) ^ 2 = c * w ^ 2 := by rw [hc]; field_simp
  rw [this]; exact hy

/-- The isomorphism `E_l ≅ E_{l k²}`, `(x, y) ↦ (k² x, k³ y)`, preserves the square class of `x`. -/
theorem hasPtSq_twist {l c k : ℚ} (h : R3B.HasPtSq l c) (hk : k ≠ 0) :
    R3B.HasPtSq (l * k ^ 2) c := by
  obtain ⟨w, y, hw, hy⟩ := h
  refine ⟨k * w, k ^ 3 * y, mul_ne_zero hk hw, ?_⟩
  calc (k ^ 3 * y) ^ 2 = k ^ 6 * y ^ 2 := by ring
    _ = k ^ 6 * ((c * w ^ 2) ^ 3 - l ^ 2 * (c * w ^ 2)) := by rw [hy]
    _ = (c * (k * w) ^ 2) ^ 3 - (l * k ^ 2) ^ 2 * (c * (k * w) ^ 2) := by ring

/-- **`R3B.Gap_Prop314Z` from the sub-gaps** (v1 Proposition 3.14, integer case). -/
theorem gap_Prop314Z_of_thm37 (gT : Gap_Thm37) (gGZ : Gap_GZ) (gMW : Gap_MordellWeil)
    (gD : Gap_Descent) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox) : R3B.Gap_Prop314Z := by
  obtain ⟨D, hD⟩ := gWA
  refine ⟨D, fun z => ?_⟩
  by_cases hz : z = 0
  · left; simp [hz]
  obtain ⟨μ, hμ, δ, hδ, t, β, η, hc, h1, hH, ⟨s, hs, hbs⟩, ⟨c, hc0, hHc⟩⟩ := hD z hz
  obtain ⟨n, hn5, hnsq, hβn, hnη, hBn, hBnη⟩ := g311 β η hc
  obtain ⟨-, -, hβsq, hηsq, -, h7, h1η, -, -⟩ := hc
  have hnη5 : (n * η) % 8 = 5 := by rw [Nat.mul_mod, hn5, h1η]
  have hnηsq : Squarefree (n * η) := Nat.squarefree_mul_iff.mpr ⟨hnη, hnsq, hηsq⟩
  have P1 := pt_of_spannedB gT gGZ gMW gD hn5 hnsq hβn hβsq h7 hBn
  have P2 := pt_of_spannedB gT gGZ gMW gD hnη5 hnηsq (hβn.trans (Nat.dvd_mul_right n η)) hβsq h7
    hBnη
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

/-- **`R3B.Gap_Prop314Z` from the finest sub-gaps.** -/
theorem gap_Prop314Z_of_subgaps (gT : Gap_TYZ) (gR : Gap_RootNumber) (gGZ : Gap_GZ)
    (gMW : Gap_MordellWeil) (gD : Gap_Descent) (g311 : Gap_Prop311) (gWA : Gap_WeakApprox) :
    R3B.Gap_Prop314Z :=
  gap_Prop314Z_of_thm37 (thm37_of gT gR) gGZ gMW gD g311 gWA

/-! ## Non-vacuity checks -/

/-- Example 3.13: `(β, η) = (7, 113)` satisfies (3.7). -/
theorem cond37_example : Cond37 7 113 := by
  have p7 : Nat.Prime 7 := by norm_num
  have p113 : Nat.Prime 113 := by norm_num
  refine ⟨by norm_num, by norm_num, p7.squarefree, p113.squarefree, by norm_num, by norm_num,
    by norm_num, ?_, ?_⟩
  · intro b hb
    rw [p7.primeFactors, mem_singleton] at hb
    subst hb
    norm_num
  · intro j hj
    rw [p113.primeFactors, mem_singleton] at hj
    subst hj
    norm_num

/-- Example 3.13: `(28, 98) ∈ E_21(ℚ)`, `x = 28 = 7 · 2²`, so the conclusion of `Gap_Descent` at
`l = 21`, `q^u = 7` holds. -/
theorem hasPtSq_21 : R3B.HasPtSq (21 : ℚ) 7 := ⟨2, 98, by norm_num, by norm_num⟩

end R7D
end H10NumberFields

#print axioms H10NumberFields.R7D.bord_det_ne_zero
#print axioms H10NumberFields.R7D.thm37_of
#print axioms H10NumberFields.R7D.gap_GZ_of_kolyvagin
#print axioms H10NumberFields.R7D.cor310
#print axioms H10NumberFields.R7D.gap_Prop314Z_of_thm37
#print axioms H10NumberFields.R7D.gap_Prop314Z_of_subgaps
#print axioms H10NumberFields.R7D.cond37_example
#print axioms H10NumberFields.R7D.hasPtSq_21
