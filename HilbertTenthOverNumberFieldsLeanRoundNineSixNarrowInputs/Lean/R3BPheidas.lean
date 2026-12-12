import Mathproof.H10NumberFields.R2Final
import Mathproof.H10NumberFields.R2DSquareDenom
import Mathlib.RingTheory.DedekindDomain.FiniteAdeleRing

/-!
# `L4.Gap_BB26Th_ThmA` from Burungale's Definition 3.1 / Proposition 3.14

The predicate of [BB26-Th, Thm. A] (a Diophantine `Ψ ⊆ F` containing `ℤ`, with no element of
negative odd valuation at any finite place) is obtained, over every number field `F`, from the
positive existential formula `Φ` of **Definition 3.1 of arXiv 2611.16130v1** (A. Burungale,
"A Diophantine definition of ℤ in ℚ", v1), read over `F` exactly as in arXiv 2611.24748, Thm. 3.1
(Garcia-Fritz–Pasten, "Pheidas predicates"):

* (Ph1) `ℤ ⊆ Φ(F)`: v1 Proposition 3.14 over `ℚ` (every `b ∈ ℚ` with square denominator satisfies
  `Φ` over `ℚ`), transported to `F` by the same rational witnesses (`phi_map`). This is the only
  non-elementary input, the named gap `Gap_Prop314Z` (its faithful form `Gap_Prop314` implies it).
* (Ph2) the valuation check of v1 Proposition 3.2, redone here over an arbitrary number field
  (`phiAt_excl`): at every finite place `v` of `F` at which all elements of `M ∪ D` are units,
  `Φ(b)` fails when `v(b)` is negative and odd.
* The finitely many remaining places are handled by intersecting with the sets
  `X_v = {b : v(b) is not negative odd}`, Diophantine by Rumely [Rum80, §3] (`R2D.Gap_Rumely`).

Result: `gap_BB26Th_ThmA_of g314 gR : L4.Gap_BB26Th_ThmA`, standard axioms.

`Φ`: for `b ≠ 0`, some `μ ∈ M` (3.1), `δ ∈ D` and `t, e` with
`b' = μ b`, `U = (1 - δ b t²) / (μ (1 + δ b t²))`, `H' = 1 - b' U²`, `1 + δ b t² ≠ 0`,
`e H' ≠ 0`, and each of `E_e`, `E_{eH'}` (`E_l : y² = x³ - l² x`) has a point with
`x ∈ b' F^{×2}` (v1 (3.4), p. 14).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3B

open NumberField IsDedekindDomain Manin72Full.Dioph MvPolynomial

/-! ## Generic closure: disjunction over a domain -/

section Closure

variable {R : Type} [CommRing R]

theorem diophPred_or [IsDomain R] {α : Type} {P Q : (α → R) → Prop}
    (hP : DiophPred P) (hQ : DiophPred Q) : DiophPred (fun v => P v ∨ Q v) := by
  classical
  obtain ⟨m₁, n₁, hm₁, hn₁, p₁, hp₁⟩ := hP
  obtain ⟨m₂, n₂, hm₂, hn₂, p₂, hp₂⟩ := hQ
  refine ⟨m₁ × m₂, n₁ ⊕ n₂, inferInstance, inferInstance,
    fun jk => rename (Sum.map id Sum.inl) (p₁ jk.1) * rename (Sum.map id Sum.inr) (p₂ jk.2),
    fun v => ?_⟩
  have e₁ (w : n₁ ⊕ n₂ → R) :
      Sum.elim v w ∘ Sum.map id Sum.inl = Sum.elim v (w ∘ Sum.inl) := by
    funext a; cases a <;> rfl
  have e₂ (w : n₁ ⊕ n₂ → R) :
      Sum.elim v w ∘ Sum.map id Sum.inr = Sum.elim v (w ∘ Sum.inr) := by
    funext a; cases a <;> rfl
  simp only [map_mul, eval_rename, e₁, e₂]
  rw [hp₁, hp₂]
  constructor
  · rintro (⟨w₁, hw₁⟩ | ⟨w₂, hw₂⟩)
    · refine ⟨Sum.elim w₁ (fun _ => 0), fun jk => ?_⟩
      rw [Sum.elim_comp_inl, hw₁ jk.1, zero_mul]
    · refine ⟨Sum.elim (fun _ => 0) w₂, fun jk => ?_⟩
      rw [Sum.elim_comp_inr, hw₂ jk.2, mul_zero]
  · rintro ⟨w, hw⟩
    by_cases h : ∀ j, eval (Sum.elim v (w ∘ Sum.inl)) (p₁ j) = 0
    · exact Or.inl ⟨w ∘ Sum.inl, h⟩
    · push_neg at h
      obtain ⟨j, hj⟩ := h
      exact Or.inr ⟨w ∘ Sum.inr, fun k => (mul_eq_zero.mp (hw (j, k))).resolve_left hj⟩

theorem diophPred_false [Nontrivial R] {α : Type} : DiophPred (fun _ : α → R => False) :=
  DiophPred.congr (fun _ => iff_of_false one_ne_zero id) (DiophPred.eq_zero (IsPolyFun.const 1))

theorem diophPred_finset_exists [IsDomain R] {α ι : Type} (s : Finset ι)
    {P : ι → (α → R) → Prop} (hP : ∀ i ∈ s, DiophPred (P i)) :
    DiophPred (fun v => ∃ i ∈ s, P i v) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact DiophPred.congr (fun v => by simp) diophPred_false
  | insert a s ha ih =>
    have h := diophPred_or (hP a (Finset.mem_insert_self a s))
      (ih (fun i hi => hP i (Finset.mem_insert_of_mem hi)))
    exact DiophPred.congr (fun v => (Finset.exists_mem_insert a s _).symm) h

theorem diophPred_finset_forall {α ι : Type} (s : Finset ι)
    {P : ι → (α → R) → Prop} (hP : ∀ i ∈ s, DiophPred (P i)) :
    DiophPred (fun v => ∀ i ∈ s, P i v) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact DiophPred.congr (fun v => by simp) DiophPred.true_
  | insert a s ha ih =>
    have h := (hP a (Finset.mem_insert_self a s)).and
      (ih (fun i hi => hP i (Finset.mem_insert_of_mem hi)))
    exact DiophPred.congr (fun v => (Finset.forall_mem_insert a s _).symm) h

end Closure

/-! ## The formula `Φ` of Definition 3.1 (arXiv 2611.16130v1) over a field of characteristic 0 -/

/-- The multiplier set `M` of v1 (3.1). -/
def multM : Finset ℤ := {1, -1, 2, -2, 3, -3, 5, -5, 6, -6, 7, -7, 10, -10, 14, -14}

theorem multM_ne_zero : ∀ μ ∈ multM, μ ≠ 0 := by
  intro μ hμ
  simp only [multM, Finset.mem_insert, Finset.mem_singleton] at hμ
  omega

section Formula

variable {F : Type} [Field F] [CharZero F]

/-- `U = (1 - δ b t²) / (μ (1 + δ b t²))` (v1 (3.4)). -/
def U (μ : ℤ) (δ : ℚ) (b t : F) : F :=
  (1 - (δ : F) * b * t ^ 2) / ((μ : F) * (1 + (δ : F) * b * t ^ 2))

/-- `H' = 1 - b' U²` with `b' = μ b` (v1 (3.4)). -/
def H (μ : ℤ) (δ : ℚ) (b t : F) : F := 1 - (μ : F) * b * U μ δ b t ^ 2

/-- `E_l : y² = x³ - l² x` has a point with `x`-coordinate in `b' · F^{×2}`. -/
def HasPtSq (l b' : F) : Prop :=
  ∃ w y : F, w ≠ 0 ∧ y ^ 2 = (b' * w ^ 2) ^ 3 - l ^ 2 * (b' * w ^ 2)

/-- One branch `(μ, δ)` of Definition 3.1. -/
def PhiAt (μ : ℤ) (δ : ℚ) (b : F) : Prop :=
  ∃ t e : F, 1 + (δ : F) * b * t ^ 2 ≠ 0 ∧ e * H μ δ b t ≠ 0 ∧
    HasPtSq e ((μ : F) * b) ∧ HasPtSq (e * H μ δ b t) ((μ : F) * b)

/-- **Definition 3.1** of arXiv 2611.16130v1, with the finite set `D ⊆ ℚ` as a parameter. -/
def Phi (D : Finset ℚ) (b : F) : Prop :=
  b = 0 ∨ ∃ μ ∈ multM, ∃ δ ∈ D, PhiAt μ δ b

end Formula

/-! ## Transport of rational witnesses (2611.24748, proof of Thm. 3.1, (Ph1)) -/

section Transport

variable {F : Type} [Field F] [CharZero F]

theorem U_cast (μ : ℤ) (δ : ℚ) (b t : ℚ) :
    U μ δ (b : F) (t : F) = ((U μ δ b t : ℚ) : F) := by
  unfold U
  push_cast [Rat.cast_id]
  rfl

theorem H_cast (μ : ℤ) (δ : ℚ) (b t : ℚ) :
    H μ δ (b : F) (t : F) = ((H μ δ b t : ℚ) : F) := by
  unfold H
  rw [U_cast]
  push_cast
  rfl

theorem hasPtSq_cast {l b' : ℚ} (h : HasPtSq l b') : HasPtSq (l : F) (b' : F) := by
  obtain ⟨w, y, hw, hy⟩ := h
  exact ⟨w, y, by exact_mod_cast hw, by exact_mod_cast congrArg (fun q : ℚ => (q : F)) hy⟩

theorem phi_map (D : Finset ℚ) {b : ℚ} (h : Phi D b) : Phi D (b : F) := by
  rcases h with h0 | ⟨μ, hμ, δ, hδ, t, e, h1, h2, h3, h4⟩
  · left; simp [h0]
  · right
    refine ⟨μ, hμ, δ, hδ, (t : F), (e : F), ?_, ?_, ?_, ?_⟩
    · simp only [Rat.cast_id] at h1
      exact_mod_cast h1
    · rw [H_cast]; exact_mod_cast h2
    · have := hasPtSq_cast (F := F) h3
      simpa using this
    · have := hasPtSq_cast (F := F) h4
      rw [H_cast]
      simpa using this

end Transport

/-! ## `Φ` is positive existential, hence Diophantine -/

section Dioph

variable {F : Type} [Field F] [CharZero F]

/-- One branch is a polynomial system with 12 witnesses
`t, e, u, h, i₁, i₂, j₁, w₁, y₁, j₂, w₂, y₂`. -/
theorem diophPred_phiAt (μ : ℤ) (hμ : μ ≠ 0) (δ : ℚ) :
    DiophPred (fun v : Fin 1 → F => PhiAt μ δ (v 0)) := by
  have hμF : (μ : F) ≠ 0 := Int.cast_ne_zero.mpr hμ
  let B : MvPolynomial (Fin 1 ⊕ Fin 12) F := X (Sum.inl 0)
  let z : Fin 12 → MvPolynomial (Fin 1 ⊕ Fin 12) F := fun i => X (Sum.inr i)
  let cd : MvPolynomial (Fin 1 ⊕ Fin 12) F := C (δ : F)
  let cm : MvPolynomial (Fin 1 ⊕ Fin 12) F := C (μ : F)
  let den := 1 + cd * B * z 0 ^ 2
  let p : Fin 8 → MvPolynomial (Fin 1 ⊕ Fin 12) F :=
    ![z 4 * den - 1,
      z 2 * (cm * den) - (1 - cd * B * z 0 ^ 2),
      z 3 - (1 - cm * B * z 2 ^ 2),
      z 5 * (z 1 * z 3) - 1,
      z 6 * z 7 - 1,
      z 8 ^ 2 - ((cm * B * z 7 ^ 2) ^ 3 - z 1 ^ 2 * (cm * B * z 7 ^ 2)),
      z 9 * z 10 - 1,
      z 11 ^ 2 - ((cm * B * z 10 ^ 2) ^ 3 - (z 1 * z 3) ^ 2 * (cm * B * z 10 ^ 2))]
  refine ⟨Fin 8, Fin 12, inferInstance, inferInstance, p, fun v => ?_⟩
  have ev : ∀ (w : Fin 12 → F) (j : Fin 8), eval (Sum.elim v w) (p j) =
      ![w 4 * (1 + (δ : F) * v 0 * w 0 ^ 2) - 1,
        w 2 * ((μ : F) * (1 + (δ : F) * v 0 * w 0 ^ 2)) - (1 - (δ : F) * v 0 * w 0 ^ 2),
        w 3 - (1 - (μ : F) * v 0 * w 2 ^ 2),
        w 5 * (w 1 * w 3) - 1,
        w 6 * w 7 - 1,
        w 8 ^ 2 - (((μ : F) * v 0 * w 7 ^ 2) ^ 3 - w 1 ^ 2 * ((μ : F) * v 0 * w 7 ^ 2)),
        w 9 * w 10 - 1,
        w 11 ^ 2 - (((μ : F) * v 0 * w 10 ^ 2) ^ 3
          - (w 1 * w 3) ^ 2 * ((μ : F) * v 0 * w 10 ^ 2))] j := by
    intro w j
    fin_cases j <;> simp [p, den, B, z, cd, cm]
  simp only [ev]
  constructor
  · rintro ⟨t, e, h1, h2, ⟨w₁, y₁, hw₁, hy₁⟩, ⟨w₂, y₂, hw₂, hy₂⟩⟩
    refine ⟨![t, e, U μ δ (v 0) t, H μ δ (v 0) t, (1 + (δ : F) * v 0 * t ^ 2)⁻¹,
      (e * H μ δ (v 0) t)⁻¹, w₁⁻¹, w₁, y₁, w₂⁻¹, w₂, y₂], fun j => ?_⟩
    fin_cases j
    · simp [inv_mul_cancel₀ h1]
    · simp only [U]
      simp
      field_simp
      ring
    · simp [H]
    · simp; rw [sub_eq_zero, ← mul_inv_rev, inv_mul_cancel₀ h2]
    · simp [inv_mul_cancel₀ hw₁]
    · simp only [Fin.isValue]; simp [hy₁]
    · simp [inv_mul_cancel₀ hw₂]
    · simp only [Fin.isValue]; simp [hy₂]
  · rintro ⟨w, hw⟩
    have h0 := hw 0; have h1 := hw 1; have h2 := hw 2; have h3 := hw 3
    have h4 := hw 4; have h5 := hw 5; have h6 := hw 6; have h7 := hw 7
    simp only [Fin.isValue, Matrix.cons_val, Matrix.cons_val_zero, Matrix.cons_val_one,
      sub_eq_zero] at h0 h1 h2 h3 h4 h5 h6 h7
    have hden : 1 + (δ : F) * v 0 * w 0 ^ 2 ≠ 0 := by
      intro hc; rw [hc, mul_zero] at h0; exact zero_ne_one h0
    have hu : w 2 = U μ δ (v 0) (w 0) := by
      unfold U
      rw [eq_div_iff (mul_ne_zero hμF hden)]
      exact h1
    have hh : w 3 = H μ δ (v 0) (w 0) := by
      unfold H; rw [← hu]; exact h2
    refine ⟨w 0, w 1, hden, ?_, ⟨w 7, w 8, ?_, ?_⟩, ⟨w 10, w 11, ?_, ?_⟩⟩
    · rw [← hh]; intro hc; rw [hc, mul_zero] at h3; exact zero_ne_one h3
    · intro hc; rw [hc, mul_zero] at h4; exact zero_ne_one h4
    · exact h5
    · intro hc; rw [hc, mul_zero] at h6; exact zero_ne_one h6
    · rw [← hh]; exact h7

theorem diophPred_phi (D : Finset ℚ) :
    DiophPred (fun v : Fin 1 → F => Phi D (v 0)) := by
  have h0 : DiophPred (fun v : Fin 1 → F => v 0 = 0) :=
    DiophPred.eq (IsPolyFun.var 0) (IsPolyFun.const 0)
  have h1 : DiophPred (fun v : Fin 1 → F => ∃ p ∈ multM ×ˢ D, PhiAt p.1 p.2 (v 0)) :=
    diophPred_finset_exists _ (fun p hp =>
      diophPred_phiAt p.1 (multM_ne_zero _ (Finset.mem_product.mp hp).1) p.2)
  refine DiophPred.congr (fun v => ?_) (diophPred_or h0 h1)
  unfold Phi
  constructor
  · rintro (h | ⟨p, hp, hP⟩)
    · exact Or.inl h
    · exact Or.inr ⟨p.1, (Finset.mem_product.mp hp).1, p.2, (Finset.mem_product.mp hp).2, hP⟩
  · rintro (h | ⟨μ, hμ, δ, hδ, hP⟩)
    · exact Or.inl h
    · exact Or.inr ⟨(μ, δ), Finset.mem_product.mpr ⟨hμ, hδ⟩, hP⟩

end Dioph

/-! ## (Ph2): the valuation check of v1 Proposition 3.2 over a number field -/

section Valuation

variable {F : Type} [Field F] [NumberField F]

theorem ord_one' (v : HeightOneSpectrum (𝓞 F)) : ord F v (1 : F) = 0 := by simp [ord]

theorem ord_add_of_lt (v : HeightOneSpectrum (𝓞 F)) {x y : F} (hx : x ≠ 0) (hy : y ≠ 0)
    (h : ord F v x < ord F v y) : ord F v (x + y) = ord F v x := by
  rw [show x + y = x - (-y) by ring]
  exact R2D.ord_sub_of_lt v hx (neg_ne_zero.mpr hy) (by rwa [R2D.ord_neg])

/-- On `y² = x³ - l² x`, with `v(l)` even, no point has `x ≠ 0` of odd valuation. -/
theorem curve_even (v : HeightOneSpectrum (𝓞 F)) {l x y : F} (hl : l ≠ 0)
    (hle : Even (ord F v l)) (hx : x ≠ 0) (hxo : Odd (ord F v x))
    (h : y ^ 2 = x ^ 3 - l ^ 2 * x) : False := by
  have hfac : x ^ 3 - l ^ 2 * x = x * (x - l) * (x + l) := by ring
  rw [hfac] at h
  have hne : ord F v x ≠ ord F v l := by
    intro he; rw [he] at hxo; exact (Int.not_even_iff_odd.mpr hxo) hle
  obtain ⟨m, hm⟩ := hxo
  obtain ⟨n, hn⟩ := hle
  have hxl : x - l ≠ 0 := by
    intro hc; apply hne; rw [sub_eq_zero.mp hc]
  have hxl' : x + l ≠ 0 := by
    intro hc; apply hne; rw [eq_neg_of_add_eq_zero_left hc, R2D.ord_neg]
  have hP : x * (x - l) * (x + l) ≠ 0 := mul_ne_zero (mul_ne_zero hx hxl) hxl'
  have hy : y ≠ 0 := by rintro rfl; apply hP; rw [← h]; ring
  have hord := congrArg (ord F v) h
  rw [R2D.ord_pow v hy, R2D.ord_mul v (mul_ne_zero hx hxl) hxl', R2D.ord_mul v hx hxl] at hord
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · rw [R2D.ord_sub_of_lt v hx hl hlt, ord_add_of_lt v hx hl hlt] at hord
    push_cast at hord
    omega
  · have e1 : ord F v (x - l) = ord F v l := by
      rw [show x - l = -(l - x) by ring, R2D.ord_neg, R2D.ord_sub_of_lt v hl hx hlt]
    have e2 : ord F v (x + l) = ord F v l := by
      rw [add_comm, ord_add_of_lt v hl hx hlt]
    rw [e1, e2] at hord
    push_cast at hord
    omega

/-- **v1 Proposition 3.2 over a number field**: at a finite place `v` at which `μ` and `δ` are
units, a branch `(μ, δ)` of `Φ` fails for every `b` with `v(b)` negative and odd. -/
theorem phiAt_excl (v : HeightOneSpectrum (𝓞 F)) {μ : ℤ} {δ : ℚ} (hμ0 : μ ≠ 0)
    (hμ : ord F v (μ : F) = 0) (hδ : δ ≠ 0 → ord F v (δ : F) = 0)
    {b : F} (hneg : ord F v b < 0) (hodd : Odd (ord F v b)) : ¬ PhiAt μ δ b := by
  rintro ⟨t, e, hden, heH, ⟨w, y, hw, hy⟩, ⟨w', y', hw', hy'⟩⟩
  have hμF : (μ : F) ≠ 0 := Int.cast_ne_zero.mpr hμ0
  have hb : b ≠ 0 := by
    rintro rfl; rw [R2D.ord_zero'] at hneg; exact lt_irrefl _ hneg
  -- `U` is a `v`-unit
  have hU : U μ δ b t ≠ 0 ∧ ord F v (U μ δ b t) = 0 := by
    by_cases hx : (δ : F) * b * t ^ 2 = 0
    · have : U μ δ b t = 1 / (μ : F) := by unfold U; rw [hx]; simp
      rw [this]
      refine ⟨one_div_ne_zero hμF, ?_⟩
      rw [R2D.ord_div v one_ne_zero hμF, ord_one', hμ]; simp
    · have hδ0 : δ ≠ 0 := by
        rintro rfl; apply hx; simp
      have hδF : (δ : F) ≠ 0 := Rat.cast_ne_zero.mpr hδ0
      have ht : t ≠ 0 := by rintro rfl; apply hx; simp
      have hox : ord F v ((δ : F) * b * t ^ 2) = ord F v b + 2 * ord F v t := by
        rw [R2D.ord_mul v (mul_ne_zero hδF hb) (pow_ne_zero 2 ht), R2D.ord_mul v hδF hb,
          R2D.ord_pow v ht, hδ hδ0]
        push_cast; ring
      have hxodd : Odd (ord F v ((δ : F) * b * t ^ 2)) := by
        rw [hox]; obtain ⟨m, hm⟩ := hodd; exact ⟨m + ord F v t, by rw [hm]; ring⟩
      have hx0 : ord F v ((δ : F) * b * t ^ 2) ≠ 0 := by
        intro h0; rw [h0] at hxodd; exact Int.not_odd_zero hxodd
      have hnum : 1 - (δ : F) * b * t ^ 2 ≠ 0 := by
        intro hc
        rw [← sub_eq_zero.mp hc, ord_one'] at hx0
        exact hx0 rfl
      have heq : ord F v (1 - (δ : F) * b * t ^ 2) = ord F v (1 + (δ : F) * b * t ^ 2) := by
        rcases lt_or_gt_of_ne hx0 with hlt | hlt
        · rw [show (1 : F) - (δ : F) * b * t ^ 2 = -((δ : F) * b * t ^ 2 - 1) by ring,
            R2D.ord_neg, R2D.ord_sub_of_lt v hx one_ne_zero (by rw [ord_one']; exact hlt),
            add_comm, ord_add_of_lt v hx one_ne_zero (by rw [ord_one']; exact hlt)]
        · rw [R2D.ord_sub_of_lt v one_ne_zero hx (by rw [ord_one']; exact hlt),
            ord_add_of_lt v one_ne_zero hx (by rw [ord_one']; exact hlt)]
      refine ⟨div_ne_zero hnum (mul_ne_zero hμF hden), ?_⟩
      unfold U
      rw [R2D.ord_div v hnum (mul_ne_zero hμF hden), R2D.ord_mul v hμF hden, hμ, heq]
      ring
  obtain ⟨hU0, hUo⟩ := hU
  have hbU : (μ : F) * b * U μ δ b t ^ 2 ≠ 0 :=
    mul_ne_zero (mul_ne_zero hμF hb) (pow_ne_zero 2 hU0)
  have hobU : ord F v ((μ : F) * b * U μ δ b t ^ 2) = ord F v b := by
    rw [R2D.ord_mul v (mul_ne_zero hμF hb) (pow_ne_zero 2 hU0), R2D.ord_mul v hμF hb,
      R2D.ord_pow v hU0, hμ, hUo]
    ring
  have hoH : ord F v (H μ δ b t) = ord F v b := by
    unfold H
    rw [show (1 : F) - (μ : F) * b * U μ δ b t ^ 2 = -((μ : F) * b * U μ δ b t ^ 2 - 1) by ring,
      R2D.ord_neg, R2D.ord_sub_of_lt v hbU one_ne_zero (by rw [hobU, ord_one']; exact hneg),
      hobU]
  have he : e ≠ 0 := left_ne_zero_of_mul heH
  have hH : H μ δ b t ≠ 0 := right_ne_zero_of_mul heH
  have hoeH : ord F v (e * H μ δ b t) = ord F v e + ord F v b := by
    rw [R2D.ord_mul v he hH, hoH]
  have hxo : ∀ w₀ : F, w₀ ≠ 0 → Odd (ord F v ((μ : F) * b * w₀ ^ 2)) := by
    intro w₀ hw₀
    rw [R2D.ord_mul v (mul_ne_zero hμF hb) (pow_ne_zero 2 hw₀), R2D.ord_mul v hμF hb,
      R2D.ord_pow v hw₀, hμ]
    obtain ⟨m, hm⟩ := hodd
    exact ⟨m + ord F v w₀, by rw [hm]; push_cast; ring⟩
  rcases Int.even_or_odd (ord F v e) with hev | hod
  · exact curve_even v he hev (mul_ne_zero (mul_ne_zero hμF hb) (pow_ne_zero 2 hw))
      (hxo w hw) hy
  · have hev : Even (ord F v (e * H μ δ b t)) := by
      rw [hoeH]; exact Odd.add_odd hod hodd
    exact curve_even v heH hev (mul_ne_zero (mul_ne_zero hμF hb) (pow_ne_zero 2 hw'))
      (hxo w' hw') hy'

end Valuation

/-! ## The exceptional places and Rumely's local sets -/

section Exceptional

variable {F : Type} [Field F] [NumberField F]

/-- A positive integer divisible by every `|μ|` (`μ ∈ M`) and every numerator and denominator of a
non-zero element of `D`; its prime divisors (with 2, which divides `2 ∈ M`) form v1's `S₁`. -/
def NN (D : Finset ℚ) : ℕ := (∏ m ∈ multM, m.natAbs) * ∏ r ∈ D, (max r.num.natAbs 1 * r.den)

theorem NN_pos (D : Finset ℚ) : 0 < NN D := by
  unfold NN
  refine Nat.mul_pos (Finset.prod_pos fun m hm => Int.natAbs_pos.mpr (multM_ne_zero m hm))
    (Finset.prod_pos fun r _ => Nat.mul_pos (lt_max_of_lt_right one_pos) r.den_pos)

theorem natAbs_dvd_NN (D : Finset ℚ) {μ : ℤ} (hμ : μ ∈ multM) : μ.natAbs ∣ NN D :=
  Dvd.dvd.mul_right (Finset.dvd_prod_of_mem _ hμ) _

theorem num_dvd_NN (D : Finset ℚ) {r : ℚ} (hr : r ∈ D) (hr0 : r ≠ 0) : r.num.natAbs ∣ NN D := by
  have h1 : max r.num.natAbs 1 = r.num.natAbs :=
    max_eq_left (Int.natAbs_pos.mpr (Rat.num_ne_zero.mpr hr0))
  have h2 : r.num.natAbs ∣ max r.num.natAbs 1 * r.den := by rw [h1]; exact dvd_mul_right _ _
  exact Dvd.dvd.mul_left (h2.trans (Finset.dvd_prod_of_mem (fun r : ℚ => max r.num.natAbs 1 * r.den) hr)) _

theorem den_dvd_NN (D : Finset ℚ) {r : ℚ} (hr : r ∈ D) : r.den ∣ NN D :=
  Dvd.dvd.mul_left ((dvd_mul_left _ _).trans (Finset.dvd_prod_of_mem (fun r : ℚ => max r.num.natAbs 1 * r.den) hr)) _

theorem ord_nat_zero_of_dvd (v : HeightOneSpectrum (𝓞 F)) {a N : ℕ} (hN : 0 < N) (ha : a ∣ N)
    (h : ord F v (N : F) = 0) : ord F v (a : F) = 0 := by
  obtain ⟨c, rfl⟩ := ha
  have ha0 : (a : F) ≠ 0 := Nat.cast_ne_zero.mpr (by rintro rfl; simp at hN)
  have hc0 : (c : F) ≠ 0 := Nat.cast_ne_zero.mpr (by rintro rfl; simp at hN)
  push_cast at h
  rw [R2D.ord_mul v ha0 hc0] at h
  have := R2D.ord_natCast_nonneg v a
  have := R2D.ord_natCast_nonneg v c
  omega

theorem ord_int_eq_natAbs (v : HeightOneSpectrum (𝓞 F)) (m : ℤ) :
    ord F v (m : F) = ord F v (m.natAbs : F) := by
  rcases Int.natAbs_eq m with h | h
  · conv_lhs => rw [h]
    rw [Int.cast_natCast]
  · conv_lhs => rw [h]
    rw [Int.cast_neg, Int.cast_natCast, R2D.ord_neg]

/-- Places at which some element of `M ∪ D` is not a unit (subset of those above `NN D`). -/
def Exc (F : Type) [Field F] [NumberField F] (D : Finset ℚ) : Set (HeightOneSpectrum (𝓞 F)) :=
  {v | ord F v (NN D : F) ≠ 0}

theorem exc_finite (D : Finset ℚ) : (Exc F D).Finite := by
  refine (HeightOneSpectrum.Support.finite (𝓞 F) ((NN D : F)⁻¹)).subset ?_
  intro v hv
  have hN0 : (NN D : F) ≠ 0 := Nat.cast_ne_zero.mpr (NN_pos D).ne'
  have hpos : 0 < ord F v (NN D : F) :=
    lt_of_le_of_ne (R2D.ord_natCast_nonneg v _) (Ne.symm hv)
  have hinv : ord F v ((NN D : F)⁻¹) < 0 := by
    rw [← one_div, R2D.ord_div v one_ne_zero hN0, ord_one']; omega
  show 1 < v.valuation F ((NN D : F)⁻¹)
  have ha : v.valuation F ((NN D : F)⁻¹) ≠ 0 :=
    (Valuation.ne_zero_iff _).mpr (inv_ne_zero hN0)
  by_contra hle
  push_neg at hle
  have := (WithZero.log_le_log ha one_ne_zero).mpr hle
  simp only [WithZero.log_one] at this
  unfold ord at hinv
  omega

theorem ord_mu_of_notMem (D : Finset ℚ) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ Exc F D)
    {μ : ℤ} (hμ : μ ∈ multM) : ord F v (μ : F) = 0 := by
  have h : ord F v (NN D : F) = 0 := by simpa [Exc] using hv
  rw [ord_int_eq_natAbs]
  exact ord_nat_zero_of_dvd v (NN_pos D) (natAbs_dvd_NN D hμ) h

theorem ord_delta_of_notMem (D : Finset ℚ) {v : HeightOneSpectrum (𝓞 F)} (hv : v ∉ Exc F D)
    {δ : ℚ} (hδ : δ ∈ D) (hδ0 : δ ≠ 0) : ord F v (δ : F) = 0 := by
  have h : ord F v (NN D : F) = 0 := by simpa [Exc] using hv
  have hn := ord_nat_zero_of_dvd v (NN_pos D) (num_dvd_NN D hδ hδ0) h
  have hd := ord_nat_zero_of_dvd v (NN_pos D) (den_dvd_NN D hδ) h
  have hnum0 : (δ.num : F) ≠ 0 := Int.cast_ne_zero.mpr (Rat.num_ne_zero.mpr hδ0)
  have hden0 : (δ.den : F) ≠ 0 := Nat.cast_ne_zero.mpr δ.den_nz
  rw [Rat.cast_def, R2D.ord_div v hnum0 hden0, ord_int_eq_natAbs, hn, hd]
  rfl

/-- `X_v = {b : v(b) is not negative odd}` in existential form: `b ∈ 𝒪_v` or `b = u w²` with
`u ∈ 𝒪_v^×`, `w ≠ 0` (v1, proof of Theorem C, over `F`). -/
def Xv (v : HeightOneSpectrum (𝓞 F)) (b : F) : Prop :=
  0 ≤ ord F v b ∨ ∃ w w' u u' : F, w * w' = 1 ∧ u * u' = 1 ∧ 0 ≤ ord F v u ∧ 0 ≤ ord F v u' ∧
    b = u * w ^ 2

theorem xv_noNegOdd (v : HeightOneSpectrum (𝓞 F)) {b : F} (h : Xv v b) :
    ¬ (ord F v b < 0 ∧ Odd (ord F v b)) := by
  rintro ⟨hneg, hodd⟩
  rcases h with h | ⟨w, w', u, u', hw, hu, hu1, hu2, rfl⟩
  · omega
  · have hw0 : w ≠ 0 := left_ne_zero_of_mul_eq_one hw
    have hu0 : u ≠ 0 := left_ne_zero_of_mul_eq_one hu
    have hu0' : u' ≠ 0 := right_ne_zero_of_mul_eq_one hu
    have h1 := congrArg (ord F v) hu
    rw [R2D.ord_mul v hu0 hu0', ord_one'] at h1
    have hou : ord F v u = 0 := by omega
    rw [R2D.ord_mul v hu0 (pow_ne_zero 2 hw0), R2D.ord_pow v hw0, hou] at hodd
    obtain ⟨m, hm⟩ := hodd
    push_cast at hm
    omega

theorem xv_intCast (v : HeightOneSpectrum (𝓞 F)) (z : ℤ) : Xv v (z : F) := by
  left
  have := R2D.ord_alg_nonneg v (z : 𝓞 F)
  rwa [map_intCast] at this

theorem diophPred_xv (gR : R2D.Gap_Rumely) (v : HeightOneSpectrum (𝓞 F)) :
    DiophPred (fun x : Fin 1 → F => Xv v (x 0)) := by
  have hR : DiophPred (fun x : Fin 1 → F => 0 ≤ ord F v (x 0)) :=
    L4.diophPred_of_isDiophantine (gR F v)
  have hRi : ∀ i : Fin 4, DiophPred (fun x : Fin 1 ⊕ Fin 4 → F => 0 ≤ ord F v (x (Sum.inr i))) :=
    fun i => L4.diophPred_comap (fun _ : Fin 1 => Sum.inr i) hR
  have hQ : DiophPred (fun x : Fin 1 ⊕ Fin 4 → F =>
      x (Sum.inr 0) * x (Sum.inr 1) = 1 ∧ x (Sum.inr 2) * x (Sum.inr 3) = 1 ∧
      0 ≤ ord F v (x (Sum.inr 2)) ∧ 0 ≤ ord F v (x (Sum.inr 3)) ∧
      x (Sum.inl 0) = x (Sum.inr 2) * x (Sum.inr 0) ^ 2) :=
    (DiophPred.eq ((IsPolyFun.var _).mul (IsPolyFun.var _)) (IsPolyFun.const 1)).and
      ((DiophPred.eq ((IsPolyFun.var _).mul (IsPolyFun.var _)) (IsPolyFun.const 1)).and
        ((hRi 2).and ((hRi 3).and
          (DiophPred.eq (IsPolyFun.var _) ((IsPolyFun.var _).mul ((IsPolyFun.var _).pow 2))))))
  have hE := DiophPred.exists_ (β := Fin 4) hQ
  refine DiophPred.congr (fun x => ?_) (diophPred_or hR hE)
  unfold Xv
  simp only [Sum.elim_inl, Sum.elim_inr]
  constructor
  · rintro (h | ⟨z, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨z 0, z 1, z 2, z 3, h⟩
  · rintro (h | ⟨w, w', u, u', h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨![w, w', u, u'], by simpa using h⟩

end Exceptional

/-! ## The named gap and the discharge of `L4.Gap_BB26Th_ThmA` -/

/-- Rational numbers with square denominator: no negative odd `p`-adic valuation. -/
def SqDen (b : ℚ) : Prop := ∀ p : ℕ, p.Prime → ¬ (padicValRat p b < 0 ∧ Odd (padicValRat p b))

/-- **Gap: arXiv 2611.16130v1, Proposition 3.14** (Burungale): for a suitable finite `D ⊆ ℚ^×`
(chosen by weak approximation as in v1 (3.3)), every rational number with square denominator
satisfies `Φ` over `ℚ`. Its proof (v1 §3.2–3.6) uses 2-descent on `y² = x³ - l² x`, Monsky
matrices, Dirichlet's theorem, **and** the analytic rank-one criterion of Tian–Yuan–Zhang
[TYZ17, Thm 1.4] (Waldspurger, Yuan–Zhang–Zhang) with Gross–Zagier [GZ86] (Theorem 3.7,
Corollary 3.10). Published (arXiv), not unpublished. -/
def Gap_Prop314 : Prop :=
  ∃ D : Finset ℚ, (∀ δ ∈ D, δ ≠ 0) ∧ ∀ b : ℚ, SqDen b → Phi D b

/-- The integer case of Proposition 3.14, the only case used here. -/
def Gap_Prop314Z : Prop := ∃ D : Finset ℚ, ∀ z : ℤ, Phi D (z : ℚ)

theorem gap_Prop314Z_of (g : Gap_Prop314) : Gap_Prop314Z := by
  obtain ⟨D, -, hD⟩ := g
  refine ⟨D, fun z => hD z fun p hp => ?_⟩
  haveI := Fact.mk hp
  rw [padicValRat.of_int]
  omega

/-- **[BB26-Th, Thm. A] discharged** from v1 Proposition 3.14 (integers) and Rumely:
over every number field `F`, `Ψ = Φ(F) ∩ ⋂_{v ∈ Exc} X_v` is Diophantine, contains `ℤ`, and has no
element of negative odd valuation at any finite place. -/
theorem gap_BB26Th_ThmA_of (g : Gap_Prop314Z) (gR : R2D.Gap_Rumely) : L4.Gap_BB26Th_ThmA := by
  intro F _ _
  obtain ⟨D, hD⟩ := g
  have hfin := exc_finite (F := F) D
  refine ⟨{x | Phi D (x 0) ∧ ∀ v ∈ hfin.toFinset, Xv v (x 0)}, ?_, ?_, ?_⟩
  · exact L4.isDiophantine_of_diophPred
      ((diophPred_phi D).and (diophPred_finset_forall _ (fun v _ => diophPred_xv gR v)))
  · intro z
    refine ⟨?_, fun v _ => xv_intCast v z⟩
    have := phi_map (F := F) D (hD z)
    simpa using this
  · rintro y ⟨hphi, hX⟩ v ⟨hneg, hodd⟩
    by_cases hv : v ∈ Exc F D
    · exact xv_noNegOdd v (hX v (hfin.mem_toFinset.mpr hv)) ⟨hneg, hodd⟩
    · rcases hphi with h0 | ⟨μ, hμ, δ, hδ, hat⟩
      · rw [h0, R2D.ord_zero'] at hneg; exact lt_irrefl _ hneg
      · exact phiAt_excl v (multM_ne_zero μ hμ) (ord_mu_of_notMem D hv hμ)
          (ord_delta_of_notMem D hv hδ) hneg hodd hat

/-! ## Non-vacuity of `Φ` -/

/-- `Φ` is not empty off `0`: `b = 1` satisfies it over `ℚ` with `D = {1}` (`t = e = 1`, `U = 0`,
`H' = 1`, the 2-torsion point `(1, 0)` of `E_1`). -/
theorem phi_one : Phi ({1} : Finset ℚ) (1 : ℚ) := by
  right
  refine ⟨1, by simp [multM], 1, by simp, 1, 1, by norm_num, ?_, ⟨1, 0, one_ne_zero, by norm_num⟩,
    ⟨1, 0, one_ne_zero, ?_⟩⟩
  · simp [H, U]
  · simp [H, U]

end R3B
end H10NumberFields

#print axioms H10NumberFields.R3B.gap_BB26Th_ThmA_of
#print axioms H10NumberFields.R3B.gap_Prop314Z_of
#print axioms H10NumberFields.R3B.phi_one
