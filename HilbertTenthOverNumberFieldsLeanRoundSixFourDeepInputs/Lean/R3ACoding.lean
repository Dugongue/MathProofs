import Mathproof.H10NumberFields.R3ASec3Split
import Mathproof.H10NumberFields.R2AOmegaAut

/-!
# `Gap_Sec31Coding` proved

arXiv 2612.08971 §3.1 (l.1213–1218): "As the image of a fixed multiplication map, [`Λ = e·E(M)`]
is Diophantine over `K` in field coordinates. … The curve, its group law and its
`K`-conjugations are then given by finite systems over `K`."

* `diophPred_or` : disjunction of finite polynomial systems over a domain.
* `addRelM`, `addCase_iff` : the graph of `+` on `E_a(M)` (`a ≠ 0`, characteristic `0`) as an
  explicit disjunction of polynomial systems over `M` in the values `(x, y, flag)`, checked
  against Mathlib's `WeierstrassCurve.Affine.Point.add` (`slope`, `addX`, `addY`).
* `diophPred_lift` : restriction of scalars from the `M`-values of point codes to the codes
  themselves (via `R2C.diophPred_weilRes`).
* `dp_mulK` : the graph of `P ↦ k•P` in codes is Diophantine (induction on `k`).
* `gap_sec31Coding_proved : Gap_Sec31Coding`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3A

open Manin72Full.Dioph MvPolynomial WeierstrassCurve WeierstrassCurve.Affine

/-! ## Disjunction -/

section Or

variable {R : Type} [CommRing R] [IsDomain R]

theorem diophPred_or {α : Type} {P Q : (α → R) → Prop} (hP : DiophPred P) (hQ : DiophPred Q) :
    DiophPred (fun v => P v ∨ Q v) := by
  classical
  obtain ⟨m₁, n₁, hm₁, hn₁, p₁, hp₁⟩ := hP
  obtain ⟨m₂, n₂, hm₂, hn₂, p₂, hp₂⟩ := hQ
  refine ⟨m₁ × m₂, n₁ ⊕ n₂, inferInstance, inferInstance,
    fun ij => rename (Sum.map id Sum.inl) (p₁ ij.1) * rename (Sum.map id Sum.inr) (p₂ ij.2),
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
    · refine ⟨Sum.elim w₁ (fun _ => 0), fun ij => ?_⟩
      have : (Sum.elim w₁ (fun _ : n₂ => (0 : R)) ∘ Sum.inl) = w₁ := by funext; rfl
      rw [this, hw₁ ij.1, zero_mul]
    · refine ⟨Sum.elim (fun _ => 0) w₂, fun ij => ?_⟩
      have : (Sum.elim (fun _ : n₁ => (0 : R)) w₂ ∘ Sum.inr) = w₂ := by funext; rfl
      rw [this, hw₂ ij.2, mul_zero]
  · rintro ⟨w, hw⟩
    by_cases h : ∀ i, eval (Sum.elim v (w ∘ Sum.inl)) (p₁ i) = 0
    · exact Or.inl ⟨w ∘ Sum.inl, h⟩
    · push_neg at h
      obtain ⟨i, hi⟩ := h
      exact Or.inr ⟨w ∘ Sum.inr, fun j => (mul_eq_zero.mp (hw (i, j))).resolve_left hi⟩

end Or

/-! ## Values of points and of codes -/

/-- `Fin.append_right` in the `addNat` form that `simp` produces. -/
@[simp] theorem append_addNat {α : Type} {p : ℕ} (u v : Fin p → α) (i : Fin p) :
    Fin.append u v (i.addNat p) = v i := by
  have e : i.addNat p = Fin.natAdd p i := Fin.ext (by simp only [Fin.coe_addNat, Fin.coe_natAdd]; omega)
  rw [e, Fin.append_right]

section Values

variable {M : Type} [Field M] {a : M}

/-- `(x, y, flag)` of a point (`(0, 0, 1)` at `0_E`). -/
def ptVal : (curveE a).Point → Fin 3 → M
  | .zero => ![0, 0, 1]
  | .some x y _ => ![x, y, 0]

@[simp] theorem ptVal_zero0 : ptVal (a := a) .zero 0 = 0 := rfl
@[simp] theorem ptVal_zero1 : ptVal (a := a) .zero 1 = 0 := rfl
@[simp] theorem ptVal_zero2 : ptVal (a := a) .zero 2 = 1 := rfl
@[simp] theorem ptVal_some0 {x y : M} (h : (curveE a).Nonsingular x y) :
    ptVal (.some x y h) 0 = x := rfl
@[simp] theorem ptVal_some1 {x y : M} (h : (curveE a).Nonsingular x y) :
    ptVal (.some x y h) 1 = y := rfl
@[simp] theorem ptVal_some2 {x y : M} (h : (curveE a).Nonsingular x y) :
    ptVal (.some x y h) 2 = 0 := rfl

theorem fin3_ext_iff {u v : Fin 3 → M} : u = v ↔ u 0 = v 0 ∧ u 1 = v 1 ∧ u 2 = v 2 :=
  ⟨fun h => h ▸ ⟨rfl, rfl, rfl⟩, fun ⟨h0, h1, h2⟩ => funext fun k => by
    fin_cases k
    · exact h0
    · exact h1
    · exact h2⟩

theorem ptVal_inj {P Q : (curveE a).Point} (h0 : ptVal P 0 = ptVal Q 0)
    (h1 : ptVal P 1 = ptVal Q 1) (h2 : ptVal P 2 = ptVal Q 2) : P = Q := by
  cases P with
  | zero =>
    cases Q with
    | zero => rfl
    | some x y h => simp at h2
  | some x y h =>
    cases Q with
    | zero => simp at h2
    | some x' y' h' =>
      simp only [ptVal_some0, ptVal_some1] at h0 h1
      subst h0; subst h1; rfl

theorem eq_zero_of_flag {P : (curveE a).Point} (h : ptVal P 2 = 1) : P = .zero := by
  cases P with
  | zero => rfl
  | some x y _ => simp at h

theorem eq_some_iff_ptVal {P : (curveE a).Point} {x y : M} {h : (curveE a).Nonsingular x y} :
    P = .some x y h ↔ ptVal P 0 = x ∧ ptVal P 1 = y ∧ ptVal P 2 = 0 := by
  cases P with
  | zero => simp
  | some x' y' h' =>
    simp only [ptVal_some0, ptVal_some1, ptVal_some2, and_true]
    constructor
    · intro e; cases e; exact ⟨rfl, rfl⟩
    · rintro ⟨rfl, rfl⟩; rfl

variable {K : Type} [Field K] [Algebra K M] {m : ℕ} (β : Module.Basis (Fin m) K M)

/-- The `M`-values `(x, y, flag)` read off a code. -/
noncomputable def codeVal (c : Fin (m + m + 1) → K) : Fin 3 → M :=
  ![∑ i, c (Fin.castSucc (Fin.castAdd m i)) • β i, ∑ i, c (Fin.castSucc (Fin.natAdd m i)) • β i,
    algebraMap K M (c (Fin.last _))]

theorem codeVal_pointCode (P : (curveE a).Point) : codeVal β (pointCode β P) = ptVal P := by
  funext k
  cases P with
  | zero => fin_cases k <;> simp [codeVal, pointCode, ptVal]
  | some x y _ => fin_cases k <;> simp [codeVal, pointCode, ptVal, β.sum_repr, append_addNat]

theorem codeVal_injective : Function.Injective (codeVal (M := M) β) := by
  intro c c' h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp only [codeVal, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2
  have e0 := congrArg (fun x => (β.repr x : Fin m → K)) h0
  have e1 := congrArg (fun x => (β.repr x : Fin m → K)) h1
  simp only [β.repr_sum_self] at e0 e1
  have e2 := (algebraMap K M).injective h2
  funext l
  induction l using Fin.lastCases with
  | last => exact e2
  | cast l =>
    induction l using Fin.addCases with
    | left i => exact congrFun e0 i
    | right i => exact congrFun e1 i

theorem codeVal_eq_iff {c : Fin (m + m + 1) → K} {P : (curveE a).Point} :
    codeVal β c = ptVal P ↔ c = pointCode β P :=
  ⟨fun h => codeVal_injective β (h.trans (codeVal_pointCode β P).symm),
    fun h => h ▸ codeVal_pointCode β P⟩

/-- `K`-coordinate selectors giving the `K`-coordinates of `x`, `y` and `flag · 1`. -/
noncomputable def selK {r : ℕ} (s : (Fin r × Fin 3) × Fin m)
    (c : Fin r × Fin (m + m + 1) → K) : K :=
  ![c (s.1.1, Fin.castSucc (Fin.castAdd m s.2)), c (s.1.1, Fin.castSucc (Fin.natAdd m s.2)),
    c (s.1.1, Fin.last _) * β.repr 1 s.2] s.1.2

theorem isPolyFun_selK {r : ℕ} (s : (Fin r × Fin 3) × Fin m) : IsPolyFun (selK β s) := by
  obtain ⟨⟨j, k⟩, i⟩ := s
  fin_cases k
  · exact IsPolyFun.var _
  · exact IsPolyFun.var _
  · exact (IsPolyFun.var _).mul (IsPolyFun.const _)

theorem sum_scalar' (f : K) : ∑ i, (f * β.repr 1 i) • β i = algebraMap K M f := by
  simp_rw [mul_smul, ← Finset.smul_sum, β.sum_repr, Algebra.algebraMap_eq_smul_one]

theorem ofCoords_selK {r : ℕ} (c : Fin r × Fin (m + m + 1) → K) :
    R2C.ofCoords β (fun s => selK β s c) = fun jk => codeVal β (fun l => c (jk.1, l)) jk.2 := by
  funext ⟨j, k⟩
  fin_cases k
  · simp [R2C.ofCoords, selK, codeVal]
  · simp [R2C.ofCoords, selK, codeVal]
  · simp [R2C.ofCoords, selK, codeVal, sum_scalar']

/-- **Lifting** an `M`-polynomial condition on the values of `r` point codes to the codes. -/
theorem diophPred_lift {r : ℕ} {Q : (Fin r × Fin 3 → M) → Prop} (hQ : DiophPred Q) :
    DiophPred (fun c : Fin r × Fin (m + m + 1) → K =>
      Q (fun jk => codeVal β (fun l => c (jk.1, l)) jk.2)) := by
  have h1 := R2C.diophPred_weilRes β hQ
  have h2 := R2C.diophPred_subst h1 (fun s c => selK β s c) (isPolyFun_selK β)
  refine DiophPred.congr (fun c => ?_) h2
  show Q (R2C.ofCoords β (fun s => selK β s c)) ↔ _
  rw [ofCoords_selK]

end Values

/-! ## The curve and its group law over `M` -/

section GroupLaw

variable {M : Type} [Field M] [DecidableEq M] (a : M)

/-- `(x, y, f)` are the values of a point of `E_a`. -/
def OnC (x y f : M) : Prop := (f = 1 ∧ x = 0 ∧ y = 0) ∨ (f = 0 ∧ y ^ 2 = x ^ 3 + a ^ 2)

/-- The graph of `+` on values (with the points already on the curve). -/
def AddCase (x0 y0 f0 x1 y1 f1 x2 y2 f2 : M) : Prop :=
  (f0 = 1 ∧ x2 = x1 ∧ y2 = y1 ∧ f2 = f1) ∨ (f1 = 1 ∧ x2 = x0 ∧ y2 = y0 ∧ f2 = f0) ∨
  (f0 = 0 ∧ f1 = 0 ∧ x0 = x1 ∧ y0 + y1 = 0 ∧ f2 = 1) ∨
  (f0 = 0 ∧ f1 = 0 ∧ f2 = 0 ∧ ∃ l : M,
    ((x0 - x1 ≠ 0 ∧ l * (x0 - x1) = y0 - y1) ∨
      (x0 = x1 ∧ y0 + y1 ≠ 0 ∧ l * (y0 + y0) = 3 * x0 ^ 2)) ∧
    x2 = l ^ 2 - x0 - x1 ∧ y2 = -(l * (x2 - x0) + y0))

/-- The graph of `+` on three value triples `v (j, ·)`. -/
def AddRelM (v : Fin 3 × Fin 3 → M) : Prop :=
  OnC a (v (0, 0)) (v (0, 1)) (v (0, 2)) ∧ OnC a (v (1, 0)) (v (1, 1)) (v (1, 2)) ∧
  OnC a (v (2, 0)) (v (2, 1)) (v (2, 2)) ∧
  AddCase (v (0, 0)) (v (0, 1)) (v (0, 2)) (v (1, 0)) (v (1, 1)) (v (1, 2))
    (v (2, 0)) (v (2, 1)) (v (2, 2))

theorem dp_onC {α : Type} (ix iy ifl : α) :
    DiophPred (fun v : α → M => OnC a (v ix) (v iy) (v ifl)) :=
  DiophPred.congr (fun _ => Iff.rfl)
    (diophPred_or
      ((DiophPred.eq (IsPolyFun.var ifl) (IsPolyFun.const (1 : M))).and
        ((DiophPred.eq (IsPolyFun.var ix) (IsPolyFun.const (0 : M))).and
          (DiophPred.eq (IsPolyFun.var iy) (IsPolyFun.const (0 : M)))))
      ((DiophPred.eq (IsPolyFun.var ifl) (IsPolyFun.const (0 : M))).and
        (DiophPred.eq ((IsPolyFun.var iy).pow 2)
          (((IsPolyFun.var ix).pow 3).add (IsPolyFun.const (a ^ 2))))))

theorem dp_addCase :
    DiophPred (fun v : Fin 3 × Fin 3 → M => AddCase (v (0, 0)) (v (0, 1)) (v (0, 2))
      (v (1, 0)) (v (1, 1)) (v (1, 2)) (v (2, 0)) (v (2, 1)) (v (2, 2))) := by
  -- the existential part, with `l` the extra variable
  have X : ∀ j k : Fin 3, IsPolyFun (fun w : (Fin 3 × Fin 3) ⊕ Unit → M => w (Sum.inl (j, k))) :=
    fun j k => IsPolyFun.var _
  have Lv : IsPolyFun (fun w : (Fin 3 × Fin 3) ⊕ Unit → M => w (Sum.inr ())) := IsPolyFun.var _
  have inner := (diophPred_or
      ((diophPred_ne_zero ((X 0 0).sub (X 1 0))).and
        (DiophPred.eq (Lv.mul ((X 0 0).sub (X 1 0))) ((X 0 1).sub (X 1 1))))
      ((DiophPred.eq (X 0 0) (X 1 0)).and
        ((diophPred_ne_zero ((X 0 1).add (X 1 1))).and
          (DiophPred.eq (Lv.mul ((X 0 1).add (X 0 1)))
            ((IsPolyFun.const (3 : M)).mul ((X 0 0).pow 2)))))).and
    ((DiophPred.eq (X 2 0) (((Lv.pow 2).sub (X 0 0)).sub (X 1 0))).and
      (DiophPred.eq (X 2 1) (((Lv.mul ((X 2 0).sub (X 0 0))).add (X 0 1)).neg)))
  have ex := DiophPred.exists_ (β := Unit) inner
  have ex' : DiophPred (fun v : Fin 3 × Fin 3 → M => ∃ l : M,
      ((v (0, 0) - v (1, 0) ≠ 0 ∧ l * (v (0, 0) - v (1, 0)) = v (0, 1) - v (1, 1)) ∨
        (v (0, 0) = v (1, 0) ∧ v (0, 1) + v (1, 1) ≠ 0 ∧
          l * (v (0, 1) + v (0, 1)) = 3 * v (0, 0) ^ 2)) ∧
      v (2, 0) = l ^ 2 - v (0, 0) - v (1, 0) ∧
      v (2, 1) = -(l * (v (2, 0) - v (0, 0)) + v (0, 1))) :=
    DiophPred.congr (fun v => ⟨fun ⟨u, h⟩ => ⟨u (), h⟩, fun ⟨l, h⟩ => ⟨fun _ => l, h⟩⟩) ex
  have V : ∀ j k : Fin 3, IsPolyFun (fun v : Fin 3 × Fin 3 → M => v (j, k)) :=
    fun j k => IsPolyFun.var _
  exact DiophPred.congr (fun _ => Iff.rfl)
    (diophPred_or
      ((DiophPred.eq (V 0 2) (IsPolyFun.const (1 : M))).and
        ((DiophPred.eq (V 2 0) (V 1 0)).and ((DiophPred.eq (V 2 1) (V 1 1)).and
          (DiophPred.eq (V 2 2) (V 1 2)))))
      (diophPred_or
        ((DiophPred.eq (V 1 2) (IsPolyFun.const (1 : M))).and
          ((DiophPred.eq (V 2 0) (V 0 0)).and ((DiophPred.eq (V 2 1) (V 0 1)).and
            (DiophPred.eq (V 2 2) (V 0 2)))))
        (diophPred_or
          ((DiophPred.eq (V 0 2) (IsPolyFun.const (0 : M))).and
            ((DiophPred.eq (V 1 2) (IsPolyFun.const (0 : M))).and
              ((DiophPred.eq (V 0 0) (V 1 0)).and
                ((DiophPred.eq ((V 0 1).add (V 1 1)) (IsPolyFun.const (0 : M))).and
                  (DiophPred.eq (V 2 2) (IsPolyFun.const (1 : M)))))))
          ((DiophPred.eq (V 0 2) (IsPolyFun.const (0 : M))).and
            ((DiophPred.eq (V 1 2) (IsPolyFun.const (0 : M))).and
              ((DiophPred.eq (V 2 2) (IsPolyFun.const (0 : M))).and ex'))))))

theorem dp_addRelM : DiophPred (AddRelM a) :=
  DiophPred.congr (fun _ => Iff.rfl)
    ((dp_onC a (0, 0) (0, 1) (0, 2)).and ((dp_onC a (1, 0) (1, 1) (1, 2)).and
      ((dp_onC a (2, 0) (2, 1) (2, 2)).and (dp_addCase (M := M)))))

/-! ### Semantics -/

variable [CharZero M] {a}

theorem negY_curveE (x y : M) : (curveE a).negY x y = -y := by
  simp [WeierstrassCurve.Affine.negY]

theorem addX_curveE (x0 x1 l : M) : (curveE a).addX x0 x1 l = l ^ 2 - x0 - x1 := by
  simp [WeierstrassCurve.Affine.addX]

theorem addY_curveE (x0 x1 y0 l : M) :
    (curveE a).addY x0 x1 y0 l = -(l * ((curveE a).addX x0 x1 l - x0) + y0) := by
  rw [WeierstrassCurve.Affine.addY, negY_curveE, WeierstrassCurve.Affine.negAddY]

theorem onC_ptVal (ha : a ≠ 0) (P : (curveE a).Point) :
    OnC a (ptVal P 0) (ptVal P 1) (ptVal P 2) := by
  cases P with
  | zero => exact Or.inl ⟨rfl, rfl, rfl⟩
  | some x y h => exact Or.inr ⟨rfl, (R2A.nonsingular_iff ha x y).mp h⟩

theorem exists_ptVal_of_onC (ha : a ≠ 0) {x y f : M} (h : OnC a x y f) :
    ∃ P : (curveE a).Point, ptVal P 0 = x ∧ ptVal P 1 = y ∧ ptVal P 2 = f := by
  rcases h with ⟨hf, hx, hy⟩ | ⟨hf, he⟩
  · exact ⟨.zero, hx.symm, hy.symm, hf.symm⟩
  · exact ⟨.some x y ((R2A.nonsingular_iff ha x y).mpr he), rfl, rfl, hf.symm⟩

theorem slopeCond_iff {x0 y0 x1 y1 : M} (e0 : y0 ^ 2 = x0 ^ 3 + a ^ 2)
    (e1 : y1 ^ 2 = x1 ^ 3 + a ^ 2) (hxy : ¬(x0 = x1 ∧ y0 + y1 = 0)) (l : M) :
    ((x0 - x1 ≠ 0 ∧ l * (x0 - x1) = y0 - y1) ∨
      (x0 = x1 ∧ y0 + y1 ≠ 0 ∧ l * (y0 + y0) = 3 * x0 ^ 2)) ↔
      l = (curveE a).slope x0 x1 y0 y1 := by
  by_cases hx : x0 = x1
  · subst hx
    have hy : y0 + y1 ≠ 0 := fun h => hxy ⟨rfl, h⟩
    have hyy : y0 = y1 := by
      have : (y0 - y1) * (y0 + y1) = 0 := by linear_combination e0 - e1
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hy)
    subst hyy
    have hneg : y0 ≠ (curveE a).negY x0 y0 := by
      rw [negY_curveE]
      intro h
      apply hy
      linear_combination h
    have hs : (curveE a).slope x0 x0 y0 y0 = 3 * x0 ^ 2 / (y0 + y0) := by
      rw [slope_of_Y_ne rfl hneg, negY_curveE]
      simp [sub_neg_eq_add]
    rw [hs]
    constructor
    · rintro (⟨h, -⟩ | ⟨-, -, h⟩)
      · exact absurd (sub_self x0) h
      · exact (eq_div_iff hy).mpr h
    · intro hl
      exact Or.inr ⟨rfl, hy, (eq_div_iff hy).mp hl⟩
  · have hx' : x0 - x1 ≠ 0 := sub_ne_zero.mpr hx
    rw [slope_of_X_ne hx]
    constructor
    · rintro (⟨-, h⟩ | ⟨h, -⟩)
      · exact (eq_div_iff hx').mpr h
      · exact absurd h hx
    · intro hl
      exact Or.inl ⟨hx', (eq_div_iff hx').mp hl⟩

/-- **The value graph of `+` is the group law of `E_a`.** -/
theorem addCase_iff (ha : a ≠ 0) (P0 P1 P2 : (curveE a).Point) :
    AddCase (ptVal P0 0) (ptVal P0 1) (ptVal P0 2) (ptVal P1 0) (ptVal P1 1) (ptVal P1 2)
      (ptVal P2 0) (ptVal P2 1) (ptVal P2 2) ↔ P2 = P0 + P1 := by
  cases P0 with
  | zero =>
    have hz : (Point.zero : (curveE a).Point) + P1 = P1 := zero_add P1
    rw [hz]
    constructor
    · rintro (⟨-, h0, h1, h2⟩ | ⟨h1', h0, h1, h2⟩ | ⟨hf, -⟩ | ⟨hf, -⟩)
      · exact ptVal_inj h0 h1 h2
      · rw [eq_zero_of_flag h1', eq_zero_of_flag (h2.trans ptVal_zero2)]
      · simp at hf
      · simp at hf
    · rintro rfl
      exact Or.inl ⟨rfl, rfl, rfl, rfl⟩
  | some x0 y0 h0 =>
    cases P1 with
    | zero =>
      have hz : Point.some x0 y0 h0 + (Point.zero : (curveE a).Point) = Point.some x0 y0 h0 :=
        add_zero _
      rw [hz]
      constructor
      · rintro (⟨hf, -⟩ | ⟨-, h0', h1, h2⟩ | ⟨-, hf, -⟩ | ⟨-, hf, -⟩)
        · simp at hf
        · exact ptVal_inj h0' h1 h2
        · simp at hf
        · simp at hf
      · rintro rfl
        exact Or.inr (Or.inl ⟨rfl, rfl, rfl, rfl⟩)
    | some x1 y1 h1 =>
      have e0 := (R2A.nonsingular_iff ha x0 y0).mp h0
      have e1 := (R2A.nonsingular_iff ha x1 y1).mp h1
      simp only [ptVal_some0, ptVal_some1, ptVal_some2]
      by_cases hxy : x0 = x1 ∧ y0 + y1 = 0
      · have hsum : Point.some x0 y0 h0 + Point.some x1 y1 h1 = Point.zero :=
          Point.add_of_Y_eq hxy.1 (by rw [negY_curveE]; exact eq_neg_of_add_eq_zero_left hxy.2)
        rw [hsum]
        constructor
        · rintro (⟨hf, -⟩ | ⟨hf, -⟩ | ⟨-, -, -, -, hf⟩ | ⟨-, -, -, l, hl, -⟩)
          · exact absurd hf zero_ne_one
          · exact absurd hf zero_ne_one
          · exact eq_zero_of_flag hf
          · rcases hl with ⟨h, -⟩ | ⟨-, h, -⟩
            · exact absurd (sub_eq_zero.mpr hxy.1) h
            · exact absurd hxy.2 h
        · rintro rfl
          exact Or.inr (Or.inr (Or.inl ⟨rfl, rfl, hxy.1, hxy.2, rfl⟩))
      · have hxy' : ¬(x0 = x1 ∧ y0 = (curveE a).negY x1 y1) := by
          rw [negY_curveE]
          rintro ⟨hx, hy⟩
          exact hxy ⟨hx, by rw [hy]; ring⟩
        rw [Point.add_some hxy', eq_some_iff_ptVal, addX_curveE, addY_curveE, addX_curveE]
        constructor
        · rintro (⟨hf, -⟩ | ⟨hf, -⟩ | ⟨-, -, hx, hy, -⟩ | ⟨-, -, hf2, l, hl, hx2, hy2⟩)
          · exact absurd hf zero_ne_one
          · exact absurd hf zero_ne_one
          · exact absurd ⟨hx, hy⟩ hxy
          · have hl' := (slopeCond_iff e0 e1 hxy l).mp hl
            subst hl'
            exact ⟨hx2, by rw [hy2, hx2], hf2⟩
        · rintro ⟨hx2, hy2, hf2⟩
          refine Or.inr (Or.inr (Or.inr ⟨rfl, rfl, hf2, _, (slopeCond_iff e0 e1 hxy _).mpr rfl,
            hx2, ?_⟩))
          rw [hy2, hx2]

end GroupLaw

/-! ## Codes over `K` -/

section CodesK

variable {K M : Type} [Field K] [Field M] [CharZero M] [DecidableEq M] [Algebra K M] {m : ℕ}
  (β : Module.Basis (Fin m) K M) {a : M}

/-- The graph of `+` on codes. -/
def IsAddG (c : Fin 3 × Fin (m + m + 1) → K) : Prop :=
  ∃ P0 P1 : (curveE a).Point, (fun l => c (0, l)) = pointCode β P0 ∧
    (fun l => c (1, l)) = pointCode β P1 ∧ (fun l => c (2, l)) = pointCode β (P0 + P1)

theorem addRelM_codes_iff (ha : a ≠ 0) (c : Fin 3 × Fin (m + m + 1) → K) :
    AddRelM a (fun jk => codeVal β (fun l => c (jk.1, l)) jk.2) ↔ IsAddG β (a := a) c := by
  simp only [AddRelM]
  constructor
  · rintro ⟨o0, o1, o2, hA⟩
    obtain ⟨P0, p00, p01, p02⟩ := exists_ptVal_of_onC ha o0
    obtain ⟨P1, p10, p11, p12⟩ := exists_ptVal_of_onC ha o1
    obtain ⟨P2, p20, p21, p22⟩ := exists_ptVal_of_onC ha o2
    rw [← p00, ← p01, ← p02, ← p10, ← p11, ← p12, ← p20, ← p21, ← p22] at hA
    have hP := (addCase_iff ha P0 P1 P2).mp hA
    refine ⟨P0, P1, ?_, ?_, ?_⟩
    · exact (codeVal_eq_iff β).mp (fin3_ext_iff.mpr ⟨p00.symm, p01.symm, p02.symm⟩)
    · exact (codeVal_eq_iff β).mp (fin3_ext_iff.mpr ⟨p10.symm, p11.symm, p12.symm⟩)
    · rw [← hP]
      exact (codeVal_eq_iff β).mp (fin3_ext_iff.mpr ⟨p20.symm, p21.symm, p22.symm⟩)
  · rintro ⟨P0, P1, e0, e1, e2⟩
    have v0 : codeVal β (fun l => c (0, l)) = ptVal P0 := (codeVal_eq_iff β).mpr e0
    have v1 : codeVal β (fun l => c (1, l)) = ptVal P1 := (codeVal_eq_iff β).mpr e1
    have v2 : codeVal β (fun l => c (2, l)) = ptVal (P0 + P1) := (codeVal_eq_iff β).mpr e2
    rw [v0, v1, v2]
    exact ⟨onC_ptVal ha P0, onC_ptVal ha P1, onC_ptVal ha _, (addCase_iff ha _ _ _).mpr rfl⟩

theorem dp_isAddG (ha : a ≠ 0) : DiophPred (IsAddG β (a := a)) :=
  DiophPred.congr (addRelM_codes_iff β ha) (diophPred_lift β (dp_addRelM a))

/-- The graph of `P ↦ k • P` on codes. -/
def MulK (k : ℕ) (c : Fin 2 × Fin (m + m + 1) → K) : Prop :=
  ∃ P : (curveE a).Point, (fun l => c (0, l)) = pointCode β P ∧
    (fun l => c (1, l)) = pointCode β (k • P)

theorem dp_mulK (ha : a ≠ 0) (k : ℕ) : DiophPred (MulK β (a := a) k) := by
  induction k with
  | zero =>
    have hZ : DiophPred (fun v : Fin 2 × Fin 3 → M => OnC a (v (0, 0)) (v (0, 1)) (v (0, 2)) ∧
        v (1, 0) = 0 ∧ v (1, 1) = 0 ∧ v (1, 2) = 1) :=
      (dp_onC a (0, 0) (0, 1) (0, 2)).and
        ((DiophPred.eq (IsPolyFun.var (1, 0)) (IsPolyFun.const (0 : M))).and
          ((DiophPred.eq (IsPolyFun.var (1, 1)) (IsPolyFun.const (0 : M))).and
            (DiophPred.eq (IsPolyFun.var (1, 2)) (IsPolyFun.const (1 : M)))))
    refine DiophPred.congr (fun c => ?_) (diophPred_lift β hZ)
    show (OnC a (codeVal β (fun l => c (0, l)) 0) (codeVal β (fun l => c (0, l)) 1)
      (codeVal β (fun l => c (0, l)) 2) ∧ codeVal β (fun l => c (1, l)) 0 = 0 ∧
      codeVal β (fun l => c (1, l)) 1 = 0 ∧ codeVal β (fun l => c (1, l)) 2 = 1) ↔ _
    constructor
    · rintro ⟨o, h0, h1, h2⟩
      obtain ⟨P, p0, p1, p2⟩ := exists_ptVal_of_onC ha o
      refine ⟨P, (codeVal_eq_iff β).mp (fin3_ext_iff.mpr ⟨p0.symm, p1.symm, p2.symm⟩), ?_⟩
      rw [zero_nsmul, Point.zero_def]
      exact (codeVal_eq_iff β).mp (fin3_ext_iff.mpr ⟨h0, h1, h2⟩)
    · rintro ⟨P, e0, e1⟩
      rw [zero_nsmul, Point.zero_def] at e1
      have v0 : codeVal β (fun l => c (0, l)) = ptVal P := (codeVal_eq_iff β).mpr e0
      have v1 : codeVal β (fun l => c (1, l)) = ptVal (a := a) .zero := (codeVal_eq_iff β).mpr e1
      rw [v0, v1]
      exact ⟨onC_ptVal ha P, rfl, rfl, rfl⟩
  | succ k ih =>
    let g1 : Fin 2 × Fin (m + m + 1) → (Fin 2 × Fin (m + m + 1)) ⊕ Fin (m + m + 1) :=
      fun jl => ![fun l => Sum.inl (0, l), fun l => Sum.inr l] jl.1 jl.2
    let g2 : Fin 3 × Fin (m + m + 1) → (Fin 2 × Fin (m + m + 1)) ⊕ Fin (m + m + 1) :=
      fun jl => ![fun l => Sum.inr l, fun l => Sum.inl (0, l), fun l => Sum.inl (1, l)] jl.1 jl.2
    have h1 := L4.diophPred_comap g1 ih
    have h2 := L4.diophPred_comap g2 (dp_isAddG β ha)
    refine DiophPred.congr (fun c => ?_) (DiophPred.exists_ (β := Fin (m + m + 1)) (h1.and h2))
    simp only [MulK, IsAddG, Function.comp_apply, g1, g2, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Sum.elim_inl, Sum.elim_inr]
    constructor
    · rintro ⟨u, ⟨P, hP0, hu⟩, ⟨Q0, Q1, hu0, hc0, hc1⟩⟩
      have e1 : Q0 = k • P := pointCode_injective β (hu0.symm.trans hu)
      have e2 : Q1 = P := pointCode_injective β (hc0.symm.trans hP0)
      refine ⟨P, hP0, ?_⟩
      rw [hc1, e1, e2, succ_nsmul]
    · rintro ⟨P, hP0, hP1⟩
      refine ⟨pointCode β (k • P), ⟨P, hP0, rfl⟩, ⟨k • P, P, rfl, hP0, ?_⟩⟩
      rw [hP1, succ_nsmul]

end CodesK

/-! ## `Gap_Sec31Coding` -/

theorem eisPoint_add {M : Type} [Field M] [DecidableEq M] {a : M} (P Q : (curveE a).Point)
    (n₁ n₂ : ℤ × ℤ) : eisPoint P Q (n₁ + n₂) = eisPoint P Q n₁ + eisPoint P Q n₂ := by
  unfold eisPoint
  rw [Prod.fst_add, Prod.snd_add, add_smul, add_smul]
  abel

section Coding

variable {K : Type} [Field K] [NumberField K]

theorem lam_dioph (D : RankOneData K) :
    IsDiophantine K {c | ∃ n, pointCode D.basis (eisPoint D.P₀ D.Q₀ n) = c} := by
  have h := dp_mulK D.basis D.ha D.e
  let g : Fin 2 × Fin (D.m + D.m + 1) → Fin (D.m + D.m + 1) ⊕ Fin (D.m + D.m + 1) :=
    fun jl => ![fun l => Sum.inr l, fun l => Sum.inl l] jl.1 jl.2
  have h1 := DiophPred.exists_ (β := Fin (D.m + D.m + 1)) (L4.diophPred_comap g h)
  refine L4.isDiophantine_of_diophPred (DiophPred.congr (fun c => ?_) h1)
  simp only [MulK, Function.comp_apply, g, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.head_cons, Sum.elim_inl, Sum.elim_inr]
  constructor
  · rintro ⟨u, P, -, hc⟩
    have hm : D.e • P ∈ Set.range (eisPoint D.P₀ D.Q₀) := by
      rw [← D.rank_one]; exact ⟨P, rfl⟩
    obtain ⟨n, hn⟩ := hm
    exact ⟨n, by rw [hn, ← hc]⟩
  · rintro ⟨n, rfl⟩
    have hm : eisPoint D.P₀ D.Q₀ n ∈ Set.range (fun P : (curveE D.a).Point => D.e • P) := by
      rw [D.rank_one]; exact ⟨n, rfl⟩
    obtain ⟨P, hP⟩ := hm
    exact ⟨pointCode D.basis P, P, rfl, by rw [← hP]⟩

theorem add_dioph (D : RankOneData K) :
    IsDiophantine K {c : Fin ((D.m + D.m + 1) + (D.m + D.m + 1) + (D.m + D.m + 1)) → K |
      ∃ n₁ n₂, c = Fin.append (Fin.append (pointCode D.basis (eisPoint D.P₀ D.Q₀ n₁))
        (pointCode D.basis (eisPoint D.P₀ D.Q₀ n₂)))
        (pointCode D.basis (eisPoint D.P₀ D.Q₀ (n₁ + n₂)))} := by
  have hΛ := L4.diophPred_of_isDiophantine (lam_dioph D)
  have hL0 := L4.diophPred_comap (fun l : Fin (D.m + D.m + 1) => ((0 : Fin 3), l)) hΛ
  have hL1 := L4.diophPred_comap (fun l : Fin (D.m + D.m + 1) => ((1 : Fin 3), l)) hΛ
  have hall := hL0.and (hL1.and (dp_isAddG D.basis D.ha))
  let f3 : Fin 3 × Fin (D.m + D.m + 1) →
      Fin ((D.m + D.m + 1) + (D.m + D.m + 1) + (D.m + D.m + 1)) :=
    fun jl => ![fun l => Fin.castAdd (D.m + D.m + 1) (Fin.castAdd (D.m + D.m + 1) l),
      fun l => Fin.castAdd (D.m + D.m + 1) (Fin.natAdd (D.m + D.m + 1) l),
      fun l => Fin.natAdd ((D.m + D.m + 1) + (D.m + D.m + 1)) l] jl.1 jl.2
  have h4 := L4.diophPred_comap f3 hall
  refine L4.isDiophantine_of_diophPred (DiophPred.congr (fun c => ?_) h4)
  simp only [IsAddG, Function.comp_def, f3, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨⟨n₁, h1⟩, ⟨n₂, h2⟩, P0, P1, e0, e1, e2⟩
    have hP0 : P0 = eisPoint D.P₀ D.Q₀ n₁ := pointCode_injective D.basis (e0.symm.trans h1.symm)
    have hP1 : P1 = eisPoint D.P₀ D.Q₀ n₂ := pointCode_injective D.basis (e1.symm.trans h2.symm)
    refine ⟨n₁, n₂, ?_⟩
    rw [eisPoint_add, ← hP0, ← hP1, ← e2, ← e0, ← e1]
    funext i
    induction i using Fin.addCases with
    | left i =>
      induction i using Fin.addCases with
      | left l => simp
      | right l => simp
    | right l => simp
  · rintro ⟨n₁, n₂, rfl⟩
    refine ⟨⟨n₁, ?_⟩, ⟨n₂, ?_⟩, eisPoint D.P₀ D.Q₀ n₁, eisPoint D.P₀ D.Q₀ n₂, ?_, ?_, ?_⟩
    · funext l; simp
    · funext l; simp
    · funext l; simp
    · funext l; simp
    · funext l; simp [eisPoint_add]

/-- **`Gap_Sec31Coding` proved.** -/
theorem gap_sec31Coding_proved : Gap_Sec31Coding :=
  fun _ _ _ D => ⟨lam_dioph D, add_dioph D⟩

end Coding

end R3A
end H10NumberFields

#print axioms H10NumberFields.R3A.addCase_iff
#print axioms H10NumberFields.R3A.dp_mulK
#print axioms H10NumberFields.R3A.gap_sec31Coding_proved
