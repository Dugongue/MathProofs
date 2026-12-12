import Mathproof.H10NumberFields.R4ADef311
import Mathproof.H10NumberFields.R5BDiophTools
import Mathproof.H10NumberFields.R2AMultipleHeight
import Mathproof.H10NumberFields.R2CIntDioph

/-!
# `R4A.Gap_Def311Dioph` proved

arXiv 2612.08971, proof of Proposition 3.13, first sentence ("Diophantine by Lemma 3.10 and the
preceding local descriptions"), and §3.1, l.1213–1218 (Weil restriction of the curve, its group law
and its `K`-conjugations).

Route.
1. `row_eq`, `tau_row` : every `Gal(M/K)`-conjugate of a row of Definition 3.11 is one fixed
   rational expression `rrow` (field operations, junk value `0⁻¹ = 0`) in the `M`-values
   `(x, y, flag)` of the points `[c_j]P₀` moved by `τ` and of `[d_j]P₀` moved by `τσ`, and in
   `f(y)` (fixed by `τ`). Here `ξ(P) = (x_P)⁻¹` and `Z(P) = -x_P / y_P` hold also at `0_E`.
2. `coreM_dioph` : the Lemma 3.10 condition over `M` on the array of these rows (one row per pair
   (row index, `τ`)) is a `DiophPred` over `M`, by substituting the graph-Diophantine entries
   (`R5B.RatDioph`) into the hypothesis `Lemma310Cond` for `q = |Θ| · |Gal(M/K)|`, `r = 10`.
3. `core_idxDioph` : Weil restriction (`R5B.diophPred_weil_subst`): the `M`-values are
   `K`-polynomial in the point codes, `τ` and `σ` are `K`-linear, `R(T)` and `f(y)` are
   polynomials over `K`.
4. `gap_Def311Dioph_proved` : the index conditions `c + d = 3·idx` (group law `addRel`,
   `mulRel 3`, the constant `(3, 0)`) and `c_i0, d_i0 ≠ 0` (flag of the code), existential
   quantification over the `6|Θ|` row indices, the three sums and `y`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5B

open Manin72Full.Dioph MvPolynomial NumberField IsDedekindDomain L4

/-! ## The rational row -/

section Row

variable {M : Type} [Field M]

/-- `Z = -x/y` from the values `(x, y, flag)`. -/
noncomputable def zr (p : Fin 3 → M) : M := -(p 0) / p 1

/-- `B_j = Z_j / Z_0`. -/
noncomputable def Br (p : Fin 3 → Fin 3 → M) (j : Fin 3) : M := zr (p j) / zr (p 0)

/-- The ten entries of a row of Definition 3.11 as a rational expression in point values. -/
noncomputable def rrow (pc pd : Fin 3 → Fin 3 → M) (F : M) : Fin 10 → M :=
  ![(pc 0 0)⁻¹, (pc 1 0)⁻¹, (pc 2 0)⁻¹, (pd 0 0)⁻¹, (pd 1 0)⁻¹, (pd 2 0)⁻¹,
    Br pc 1 - Br pd 1, Br pc 2 - Br pd 2, Br pc 1 ^ 2 - Br pc 2, F]

theorem map_rrow {K : Type} [Field K] [Algebra K M] (φ : M ≃ₐ[K] M) (pc pd : Fin 3 → Fin 3 → M)
    (F : M) (k : Fin 10) :
    φ (rrow pc pd F k) = rrow (fun j t => φ (pc j t)) (fun j t => φ (pd j t)) (φ F) k := by
  fin_cases k <;> simp [rrow, Br, zr, map_inv₀, map_div₀, map_neg, map_sub, map_pow]

theorem ratDioph_zr {α : Type} (p : Fin 3 → α) :
    RatDioph (fun X : α → M => zr (fun t => X (p t))) :=
  (RatDioph.var (p 0)).neg.div (RatDioph.var (p 1))

theorem ratDioph_Br {α : Type} (p : Fin 3 → Fin 3 → α) (j : Fin 3) :
    RatDioph (fun X : α → M => Br (fun i t => X (p i t)) j) :=
  (ratDioph_zr (p j)).div (ratDioph_zr (p 0))

theorem ratDioph_rrow {α : Type} (pc pd : Fin 3 → Fin 3 → α) (a : α) (k : Fin 10) :
    RatDioph (fun X : α → M => rrow (fun j t => X (pc j t)) (fun j t => X (pd j t)) (X a) k) := by
  fin_cases k
  · exact (RatDioph.var _).inv
  · exact (RatDioph.var _).inv
  · exact (RatDioph.var _).inv
  · exact (RatDioph.var _).inv
  · exact (RatDioph.var _).inv
  · exact (RatDioph.var _).inv
  · exact (ratDioph_Br pc 1).sub (ratDioph_Br pd 1)
  · exact (ratDioph_Br pc 2).sub (ratDioph_Br pd 2)
  · exact ((ratDioph_Br pc 1).pow 2).sub (ratDioph_Br pc 2)
  · exact RatDioph.var _

end Row

/-! ## The Lemma 3.10 condition on the array of rational rows -/

section CoreM

variable {M : Type} [Field M] [NumberField M] {ρ : Type} [Fintype ρ]

/-- The condition of Lemma 3.10 over `M` on the array of rows `rrow` indexed by `ρ`, with
`g = X (inr 0)` and the last entry `X (inr 1)` common to all rows. -/
def CoreM (Sc : Set (HeightOneSpectrum (𝓞 M))) (X : (ρ × Fin 2 × Fin 3 × Fin 3) ⊕ Fin 2 → M) :
    Prop :=
  X (Sum.inr 0) ≠ 0 ∧ ∀ w, w ∉ Sc → Odd (ord M w (X (Sum.inr 0))) →
    ∃ r : ρ, ∀ k, R2D.InMax M w (rrow (fun j t => X (Sum.inl (r, 0, j, t)))
      (fun j t => X (Sum.inl (r, 1, j, t))) (X (Sum.inr 1)) k)

theorem coreM_dioph [Nonempty ρ] (Sc : Set (HeightOneSpectrum (𝓞 M)))
    (h310 : ∀ q r : ℕ, 0 < q → IsDiophantine M {x | R2D.Lemma310Cond M Sc q r x}) :
    DiophPred (CoreM (ρ := ρ) Sc) := by
  classical
  let e := Fintype.equivFin ρ
  have hq : 0 < Fintype.card ρ := Fintype.card_pos
  have hL := L4.diophPred_of_isDiophantine (h310 (Fintype.card ρ) 10 hq)
  let ent : Fin (Fintype.card ρ * 10) → ((ρ × Fin 2 × Fin 3 × Fin 3) ⊕ Fin 2 → M) → M :=
    fun l X => rrow (fun j t => X (Sum.inl (e.symm (finProdFinEquiv.symm l).1, 0, j, t)))
      (fun j t => X (Sum.inl (e.symm (finProdFinEquiv.symm l).1, 1, j, t))) (X (Sum.inr 1))
      (finProdFinEquiv.symm l).2
  let xv : Fin (Fintype.card ρ * 10 + 1) → ((ρ × Fin 2 × Fin 3 × Fin 3) ⊕ Fin 2 → M) → M :=
    fun l X => Fin.snoc (α := fun _ => M) (fun l' => ent l' X) (X (Sum.inr 0)) l
  have hrat : ∀ l, RatDioph (xv l) := by
    intro l
    induction l using Fin.lastCases with
    | last =>
      have : xv (Fin.last _) = fun X => X (Sum.inr 0) := by
        funext X; simp [xv]
      rw [this]; exact RatDioph.var _
    | cast l =>
      have : xv (Fin.castSucc l) = ent l := by
        funext X; simp [xv]
      rw [this]
      exact ratDioph_rrow _ _ _ _
  have h := diophPred_subst_rat hL xv hrat
  refine DiophPred.congr (fun X => ?_) h
  simp only [Set.mem_setOf_eq, R2D.Lemma310Cond, xv, Fin.snoc_last, Fin.snoc_castSucc, ent,
    Equiv.symm_apply_apply, CoreM]
  constructor
  · rintro ⟨h0, h1⟩
    refine ⟨h0, fun w hw ho => ?_⟩
    obtain ⟨i, hi⟩ := h1 w hw ho
    exact ⟨e.symm i, hi⟩
  · rintro ⟨h0, h1⟩
    refine ⟨h0, fun w hw ho => ?_⟩
    obtain ⟨r, hr⟩ := h1 w hw ho
    exact ⟨e r, by simpa using hr⟩

end CoreM

/-! ## Rows of Definition 3.11 as rational rows -/

section Rows

variable {K : Type} [Field K] [NumberField K]

theorem xiF_eq {M : Type} [Field M] {a : M} (P : (curveE a).Point) :
    R3A.xiF P = (R3A.ptVal P 0)⁻¹ := by
  cases P with
  | zero => simp [R3A.xiF]
  | some x y _ => simp [R3A.xiF]

theorem zF_eq {M : Type} [Field M] {a : M} (P : (curveE a).Point) :
    R3A.zF P = zr (R3A.ptVal P) := by
  cases P with
  | zero => simp [R3A.zF, zr]
  | some x y _ => simp [R3A.zF, zr, neg_div]

variable (D : R3A.RankOneData K)

theorem row_eq (f : Polynomial (𝓞 K)) (c d : Fin 3 → ℤ × ℤ) (y : K) (k : Fin 10) :
    R4A.Def311.row D f c d y k =
      rrow (fun j t => R3A.ptVal (D.pt (c j)) t) (fun j t => D.σ (R3A.ptVal (D.pt (d j)) t))
        (algebraMap K D.M (f.eval₂ (algebraMap (𝓞 K) K) y)) k := by
  fin_cases k <;>
    simp [R4A.Def311.row, rrow, Br, zr, xiF_eq, zF_eq, R3A.RankOneData.Bq,
      R3A.RankOneData.Cq, map_div₀, map_neg, map_inv₀]

theorem tau_row (τ : D.M ≃ₐ[K] D.M) (f : Polynomial (𝓞 K)) (c d : Fin 3 → ℤ × ℤ) (y : K)
    (k : Fin 10) :
    τ (R4A.Def311.row D f c d y k) =
      rrow (fun j t => τ (R3A.ptVal (D.pt (c j)) t)) (fun j t => τ (D.σ (R3A.ptVal (D.pt (d j)) t)))
        (algebraMap K D.M (f.eval₂ (algebraMap (𝓞 K) K) y)) k := by
  rw [row_eq, map_rrow, AlgEquiv.commutes]

end Rows

/-! ## Weil restriction of the core condition -/

section Core

variable {K : Type} [Field K] [NumberField K] (D : R3A.RankOneData K) (hc : D.Coding)

/-- The `M`-values fed to `CoreM`, as functions of the `K`-coordinates of the codes of the row
points and of `(T, y)`. -/
noncomputable def Xf (Mk : Marks K) (f : Polynomial (𝓞 K)) :
    ((Fin Mk.Θ.card × (D.M ≃ₐ[K] D.M)) × Fin 2 × Fin 3 × Fin 3) ⊕ Fin 2 →
      (((Fin Mk.Θ.card × Fin 2 × Fin 3) × Fin (D.toCurveData hc).L) ⊕ (Fin 1 ⊕ Fin 1) → K) → D.M
  | Sum.inl (r, s, j, t) => fun v =>
      if s = 0 then r.2 (R3A.codeVal D.basis (fun l => v (Sum.inl ((r.1, s, j), l))) t)
      else r.2 (D.σ (R3A.codeVal D.basis (fun l => v (Sum.inl ((r.1, s, j), l))) t))
  | Sum.inr s => fun v =>
      if s = 0 then algebraMap K D.M (R4A.Rpol Mk (v (Sum.inr (Sum.inl 0))))
      else algebraMap K D.M (f.eval₂ (algebraMap (𝓞 K) K) (v (Sum.inr (Sum.inr 0))))

theorem kpoly_Xf (Mk : Marks K) (f : Polynomial (𝓞 K)) (a) : KPoly D.basis (Xf D hc Mk f a) := by
  rcases a with ⟨r, s, j, t⟩ | s
  · by_cases hs : s = 0
    · simp only [Xf, if_pos hs]
      exact (KPoly.codeVal t).algEquiv r.2
    · simp only [Xf, if_neg hs]
      exact ((KPoly.codeVal t).algEquiv D.σ).algEquiv r.2
  · by_cases hs : s = 0
    · simp only [Xf, if_pos hs]
      exact KPoly.algebraMap' (isPolyFun_prod _ _ (fun θ => (IsPolyFun.var _).sub (IsPolyFun.const _)))
    · simp only [Xf, if_neg hs]
      exact KPoly.algebraMap' (isPolyFun_eval₂ _ f _)

theorem codeVal_ptCode (n : ℤ × ℤ) (t : Fin 3) :
    R3A.codeVal D.basis (fun l => (D.toCurveData hc).ptCode n l) t = R3A.ptVal (D.pt n) t :=
  congrFun (R3A.codeVal_pointCode D.basis (D.pt n)) t

/-- **The core condition is Diophantine** in the codes of the `6|Θ|` row points and `(T, y)`. -/
theorem core_idxDioph (Sc : Finset (HeightOneSpectrum (𝓞 D.M)))
    (h310 : ∀ q r : ℕ, 0 < q → IsDiophantine D.M {x | R2D.Lemma310Cond D.M (↑Sc) q r x})
    (Mk : Marks K) (f : Polynomial (𝓞 K)) :
    IdxDioph (D.toCurveData hc).ptCode (Fin Mk.Θ.card × Fin 2 × Fin 3) (Fin 1 ⊕ Fin 1)
      (fun n b => R4A.Rpol Mk (b (Sum.inl 0)) ≠ 0 ∧
        ∀ w : HeightOneSpectrum (𝓞 D.M), w ∉ Sc →
          Odd (ord D.M w (algebraMap K D.M (R4A.Rpol Mk (b (Sum.inl 0))))) →
          ∃ (i : Fin Mk.Θ.card) (τ : D.M ≃ₐ[K] D.M), ∀ k,
            R2D.InMax D.M w (τ (R4A.Def311.row D f (fun j => n (i, 0, j)) (fun j => n (i, 1, j))
              (b (Sum.inr 0)) k))) := by
  classical
  haveI : FiniteDimensional K D.M := Module.Finite.of_basis D.basis
  have hΛ : CodeDioph (D.toCurveData hc).ptCode := R2A.CurveData'.codeDioph _
  haveI : Nonempty (Fin Mk.Θ.card × (D.M ≃ₐ[K] D.M)) :=
    ⟨(⟨0, Finset.card_pos.mpr ⟨0, Mk.zero_mem⟩⟩, AlgEquiv.refl)⟩
  have hM := coreM_dioph (M := D.M) (ρ := Fin Mk.Θ.card × (D.M ≃ₐ[K] D.M)) (↑Sc) h310
  have hQ := diophPred_weil_subst D.basis hM (Xf D hc Mk f) (kpoly_Xf D hc Mk f)
  refine IdxDioph.congr (fun n b => ?_) (IdxDioph.of_diophPred hΛ hQ)
  simp only [CoreM, Xf, Sum.elim_inl, Sum.elim_inr, codeVal_ptCode, if_pos, if_true,
    Fin.isValue, one_ne_zero, if_false, ↓reduceIte, ne_eq, map_eq_zero_iff _
      (algebraMap K D.M).injective, Finset.mem_coe, Prod.exists, tau_row]

end Core

/-! ## Index conditions and assembly -/

section Assembly

variable {K : Type} [Field K] [NumberField K]

theorem ptCode_last (C : CurveData K) (n : ℤ × ℤ) :
    C.ptCode n (Fin.last _) = if n = 0 then 1 else 0 := by
  unfold CurveData.ptCode
  by_cases h : n = 0
  · subst h
    have e : eisPoint C.P₀ C.Q₀ 0 = WeierstrassCurve.Affine.Point.zero := by
      simp [eisPoint, WeierstrassCurve.Affine.Point.zero_def]
    rw [e, if_pos rfl]
    simp [pointCode]
  · rw [if_neg h]
    cases hP : eisPoint C.P₀ C.Q₀ n with
    | zero =>
      exfalso
      apply h
      apply C.pt_injective
      rw [hP]
      simp [eisPoint, WeierstrassCurve.Affine.Point.zero_def]
    | some x y _ => simp [pointCode]

/-- `n ≠ 0` on indices (the flag of the code is not `1`). -/
theorem neRel (C : CurveData K) : IdxDioph C.ptCode (Fin 1) Empty (fun n _ => n 0 ≠ 0) := by
  have hQ : DiophPred (fun v : (Fin 1 × Fin C.L) ⊕ Empty → K =>
      v (Sum.inl (0, Fin.last _)) - 1 ≠ 0) :=
    R3A.diophPred_ne_zero ((IsPolyFun.var _).sub (IsPolyFun.const 1))
  refine IdxDioph.congr (fun n b => ?_)
    (IdxDioph.of_diophPred (τ := Empty) (R2A.CurveData'.codeDioph C) hQ)
  simp only [Sum.elim_inl, ptCode_last, sub_ne_zero]
  split_ifs with h <;> simp [h]

/-- From an index relation back to a coded set. -/
theorem codedSet_of_idxDioph (C : CurveData K) {t : ℕ}
    {R : ℤ × ℤ → ℤ × ℤ → (Fin t → K) → Prop}
    (h : IdxDioph C.ptCode (Fin 2) (Fin t) (fun n b => R (n 0) (n 1) b)) :
    IsDiophantine K (C.codedSet R) := by
  let g : (Fin 2 × Fin C.L) ⊕ Fin t → Fin (C.L + C.L + t) :=
    Sum.elim (fun p => Fin.castAdd t (![Fin.castAdd C.L p.2, Fin.natAdd C.L p.2] p.1))
      (Fin.natAdd (C.L + C.L))
  have h1 := L4.diophPred_comap g h
  have h2 : DiophPred (fun c : Fin (C.L + C.L + t) → K => c ∈ C.codedSet R) := by
    refine DiophPred.congr (fun c => ?_) h1
    constructor
    · rintro ⟨n, hn, hR⟩
      refine ⟨n 0, n 1, fun j => c (Fin.natAdd (C.L + C.L) j), hR, ?_⟩
      funext x
      refine Fin.addCases (fun y => ?_) (fun s => ?_) x
      · refine Fin.addCases (fun j => ?_) (fun j => ?_) y
        · have := hn 0 j
          simp only [Function.comp_apply, g, Sum.elim_inl, Matrix.cons_val_zero] at this
          simp [CurveData.tripleCode, this]
        · have := hn 1 j
          simp only [Function.comp_apply, g, Sum.elim_inl, Matrix.cons_val_one,
            Matrix.cons_val_zero] at this
          have e : j.addNat C.L = Fin.natAdd C.L j := Fin.ext (by simp [Nat.add_comm])
          simp [CurveData.tripleCode]
          rw [e]
          exact this
      · simp [CurveData.tripleCode]
    · rintro ⟨n₁, n₂, b, hR, rfl⟩
      refine ⟨![n₁, n₂], fun i j => ?_, ?_⟩
      · fin_cases i <;> simp [g, CurveData.tripleCode]
      · have e : ((fun j => CurveData.tripleCode C n₁ n₂ b j) ∘ g) ∘ Sum.inr = b := by
          funext s; simp [g, CurveData.tripleCode]
        simpa [e] using hR
  exact L4.isDiophantine_of_diophPred h2

theorem three_smul (x : ℤ × ℤ) : (3 : ℕ) • x = (3 : ℤ) • x := by
  ext <;> simp

/-- **`R4A.Gap_Def311Dioph` proved.** -/
theorem gap_Def311Dioph_proved : R4A.Gap_Def311Dioph := by
  intro K _ _ D hc Sc h310 Mk f
  classical
  let C := D.toCurveData hc
  have hinj : Function.Injective C.ptCode := C.ptCode_injective
  have hΛ : CodeDioph C.ptCode := R2A.CurveData'.codeDioph C
  let q := Mk.Θ.card
  let κ := Fin q × Fin 2 × Fin 3
  let I : Type := Fin 2 ⊕ (κ ⊕ Fin 3)
  have hA := IdxDioph.comap_idx hinj hΛ (fun k => (Sum.inr (Sum.inl k) : I))
    (core_idxDioph D hc Sc h310 Mk f)
  have hB := IdxDioph.eq_const (τ := Fin 1 ⊕ Fin 1) hinj hΛ (Sum.inr (Sum.inr 0) : I)
    ((3 : ℤ), (0 : ℤ))
  have hM1 := IdxDioph.comap_free (Empty.elim : Empty → Fin 1 ⊕ Fin 1)
    (IdxDioph.comap_idx hinj hΛ (![Sum.inl 0, Sum.inr (Sum.inr 1)] : Fin 2 → I)
      (R2A.CurveData'.mulRel C 3))
  have hM2 := IdxDioph.comap_free (Empty.elim : Empty → Fin 1 ⊕ Fin 1)
    (IdxDioph.comap_idx hinj hΛ (![Sum.inl 1, Sum.inr (Sum.inr 2)] : Fin 2 → I)
      (R2A.CurveData'.mulRel C 3))
  have hS := R2C.idxDioph_forall (κ := Fin q × Fin 3) hinj hΛ (fun p =>
    IdxDioph.comap_free (Empty.elim : Empty → Fin 1 ⊕ Fin 1)
      (IdxDioph.comap_idx hinj hΛ (![Sum.inr (Sum.inl (p.1, 0, p.2)),
        Sum.inr (Sum.inl (p.1, 1, p.2)), Sum.inr (Sum.inr p.2)] : Fin 3 → I)
        (R2A.CurveData'.addRel C)))
  have hN := R2C.idxDioph_forall (κ := Fin q × Fin 2) hinj hΛ (fun p =>
    IdxDioph.comap_free (Empty.elim : Empty → Fin 1 ⊕ Fin 1)
      (IdxDioph.comap_idx hinj hΛ (![Sum.inr (Sum.inl (p.1, p.2, 0))] : Fin 1 → I) (neRel C)))
  have hBig := hA.and hinj (hB.and hinj (hM1.and hinj (hM2.and hinj (hS.and hinj hN))))
  have hE := IdxDioph.exists_free (σ := Fin 1) (IdxDioph.exists_idx (κ := κ ⊕ Fin 3) hBig)
  refine codedSet_of_idxDioph C (IdxDioph.congr (fun n b => ?_) hE)
  simp only [Function.comp_apply, Sum.elim_inl, Sum.elim_inr, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
    Prod.forall]
  constructor
  · rintro ⟨yv, m, ⟨hR, hcore⟩, hm0, hm1, hm2, hsum, hne⟩
    refine ⟨yv 0, fun i j => m (Sum.inl (i, 0, j)), fun i j => m (Sum.inl (i, 1, j)),
      fun i j => ?_, fun i => ⟨hne i 0, hne i 1⟩, hR, hcore⟩
    rw [← hsum i j]
    fin_cases j
    · simp [R3A.idx3, hm0]
    · simp [R3A.idx3, hm1, three_smul]
    · simp [R3A.idx3, hm2, three_smul]
  · rintro ⟨y, c, d, hcd, hne, hR, hcore⟩
    refine ⟨fun _ => y, Sum.elim (fun p => if p.2.1 = 0 then c p.1 p.2.2 else d p.1 p.2.2)
      ![(3, 0), 3 • n 0, 3 • n 1], ⟨hR, ?_⟩, ?_, ?_, ?_, fun i j => ?_, fun i s => ?_⟩
    · simpa using hcore
    · simp
    · simp
    · simp
    · have := hcd i j
      fin_cases j
      · simp [R3A.idx3] at this ⊢; rw [this]
      · simp [R3A.idx3] at this ⊢; rw [this]
      · simp [R3A.idx3] at this ⊢; rw [this]
    · fin_cases s
      · simpa using (hne i).1
      · simpa using (hne i).2

end Assembly

end R5B
end H10NumberFields

#print axioms H10NumberFields.R5B.core_idxDioph
#print axioms H10NumberFields.R5B.gap_Def311Dioph_proved
