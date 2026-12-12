import Mathproof.H10NumberFields.L4Section4
import TauCeti.NumberTheory.Height.NumberField

/-!
# `Gap_MultipleCoordsDioph` and `Gap_HeightBasis` (arXiv 2612.08971, §4.1)

* `gap_multipleCoordsDioph_proved : L4.Gap_MultipleCoordsDioph` — "multiplication by a fixed `k`
  involves only the group law": the index relation `n' = k • n` is Diophantine (induction on `k`
  from the handoff's `add_dioph`), and the `x`-block of `pointCode` is a coordinate projection
  (also at `0_E`, where both sides are `0`).
* `gap_heightBasis_proved : L4.Gap_HeightBasis` — `h(∑ bᵢ βᵢ) ≤ ∑ h(bᵢ) + O(1)` for a fixed
  `K`-basis `β` of `M` (Bombieri–Gubler 1.5.15–1.5.18): Mathlib's `logHeight₁_sum_le`,
  `logHeight₁_mul_le`, and TauCeti's `NumberField.logHeight₁_algebraMap`
  (`h_M(b) = h_K(b)` for `b ∈ K`).

K1 (provability as stated): both Gaps are about genuine points `eisPoint P₀ Q₀ n : (curveE a).Point`
and the fixed basis of `CurveData`; no structure change was needed.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2A

open Manin72Full.Dioph MvPolynomial L4

/-! ## Heights -/

section Heights

variable {F : Type} [Field F] [NumberField F]

theorem h_def (x : F) : h x = Height.logHeight₁ x / Module.finrank ℚ F := rfl

theorem finrank_pos' : (0 : ℝ) < Module.finrank ℚ F := by exact_mod_cast Module.finrank_pos

/-- `h(∑ xᵢ) ≤ log #s + ∑ h(xᵢ)`. -/
theorem h_sum_le {ι : Type} (s : Finset ι) (x : ι → F) :
    h (∑ i ∈ s, x i) ≤ Real.log s.card + ∑ i ∈ s, h (x i) := by
  have hs := Height.logHeight₁_sum_le s x
  rw [NumberField.totalWeight_eq_finrank F] at hs
  have hd : (0 : ℝ) < Module.finrank ℚ F := finrank_pos'
  simp only [h_def]
  rw [← Finset.sum_div, div_le_iff₀ hd, add_mul, div_mul_cancel₀ _ hd.ne']
  linarith [mul_comm (Real.log s.card) (Module.finrank ℚ F : ℝ)]

/-- `h(xy) ≤ h(x) + h(y)`. -/
theorem h_mul_le (x y : F) : h (x * y) ≤ h x + h y := by
  have hm := Height.logHeight₁_mul_le x y
  have hd : (0 : ℝ) < Module.finrank ℚ F := finrank_pos'
  simp only [h_def]
  rw [← add_div]
  exact div_le_div_of_nonneg_right hm hd.le

/-- Invariance of the absolute height under extension: `h_M(b) = h_K(b)` for `b ∈ K`. -/
theorem h_algebraMap {K M : Type} [Field K] [NumberField K] [Field M] [NumberField M]
    [Algebra K M] (b : K) : h (algebraMap K M b) = h b := by
  haveI : IsScalarTower ℚ K M := IsScalarTower.of_algebraMap_eq (fun q => by simp)
  have hKM := Module.finrank_mul_finrank ℚ K M
  have hK : (0 : ℝ) < Module.finrank ℚ K := finrank_pos'
  have hM : (0 : ℝ) < Module.finrank ℚ M := finrank_pos'
  have hKM' : (Module.finrank ℚ M : ℝ) =
      (Module.finrank ℚ K : ℝ) * (Module.finrank K M : ℝ) := by
    rw [← hKM]; push_cast; ring
  have hKMpos : (0 : ℝ) < Module.finrank K M := by
    have : (0 : ℝ) < (Module.finrank ℚ K : ℝ) * (Module.finrank K M : ℝ) := hKM' ▸ hM
    exact pos_of_mul_pos_right this hK.le
  simp only [h_def]
  rw [NumberField.logHeight₁_algebraMap, hKM']
  field_simp

/-- **Heights in a fixed basis** (Bombieri–Gubler 1.5.15–1.5.18): for a `K`-basis `β` of `M`,
`h(x) ≤ ∑ h(βᵢ-coordinate of x) + C`. -/
theorem h_le_sum_repr {K M : Type} [Field K] [NumberField K] [Field M] [NumberField M]
    [Algebra K M] {m : ℕ} (β : Module.Basis (Fin m) K M) :
    ∃ C : ℝ, ∀ x : M, h x ≤ ∑ i, h (β.repr x i) + C := by
  refine ⟨Real.log m + ∑ i, h (β i), fun x => ?_⟩
  have hx : x = ∑ i, algebraMap K M (β.repr x i) * β i := by
    conv_lhs => rw [← β.sum_repr x]
    simp only [Algebra.smul_def]
  calc h x = h (∑ i, algebraMap K M (β.repr x i) * β i) := by rw [← hx]
    _ ≤ Real.log (Finset.univ : Finset (Fin m)).card +
        ∑ i, h (algebraMap K M (β.repr x i) * β i) := h_sum_le _ _
    _ ≤ Real.log m + ∑ i, (h (β.repr x i) + h (β i)) := by
        rw [Finset.card_univ, Fintype.card_fin]
        gcongr with i
        calc h (algebraMap K M (β.repr x i) * β i)
            ≤ h (algebraMap K M (β.repr x i)) + h (β i) := h_mul_le _ _
          _ = h (β.repr x i) + h (β i) := by rw [h_algebraMap]
    _ = ∑ i, h (β.repr x i) + (Real.log m + ∑ i, h (β i)) := by
        rw [Finset.sum_add_distrib]; ring

end Heights

/-- **`Gap_HeightBasis` proved** (arXiv 2612.08971 §4.1). -/
theorem gap_heightBasis_proved : L4.Gap_HeightBasis := by
  intro K _ _ D
  obtain ⟨C, hC⟩ := h_le_sum_repr D.basis
  exact ⟨C, fun k n => by unfold secHk secXk; exact hC _⟩

/-! ## Multiplication by `k` is Diophantine -/

variable {K : Type} [Field K] [NumberField K]

namespace CurveData'

variable (D : CurveData K)

theorem codeDioph : CodeDioph D.ptCode :=
  DiophPred.congr (fun c => by
    simp only [Set.mem_setOf_eq, CurveData.ptCode, eq_comm]) (diophPred_of_isDiophantine D.Λ_dioph)

/-- Index of the `i`-th `x`-coordinate inside a point code. -/
def xIdx (i : Fin D.m) : Fin D.L := Fin.castSucc (Fin.castAdd D.m i)

/-- The `x`-block of the code of `[n]P₀` is the basis vector of `x([n]P₀)` (`0` at `0_E`). -/
theorem repr_xCoord (n : ℤ × ℤ) (i : Fin D.m) :
    D.basis.repr (xCoord (eisPoint D.P₀ D.Q₀ n)) i = D.ptCode n (xIdx D i) := by
  unfold CurveData.ptCode xIdx
  generalize eisPoint D.P₀ D.Q₀ n = P
  cases P with
  | zero => simp [pointCode, xCoord]
  | some x y _ => simp [pointCode, xCoord]

/-- The graph of `+` on indices. -/
theorem addRel : IdxDioph D.ptCode (Fin 3) Empty (fun n _ => n 2 = n 0 + n 1) := by
  have hinj := D.ptCode_injective
  let f : Fin (D.L + D.L + D.L) → (Fin 3 × Fin D.L) ⊕ Empty :=
    Fin.append (Fin.append (fun j => Sum.inl (0, j)) (fun j => Sum.inl (1, j)))
      (fun j => Sum.inl (2, j))
  have h1 := diophPred_comap f (diophPred_of_isDiophantine D.add_dioph)
  refine DiophPred.congr (fun v => ?_) h1
  have hv : v ∘ f = Fin.append (Fin.append (fun j => v (Sum.inl (0, j)))
      (fun j => v (Sum.inl (1, j)))) (fun j => v (Sum.inl (2, j))) := by
    funext x
    refine Fin.addCases (fun y => ?_) (fun s => ?_) x
    · refine Fin.addCases (fun j => ?_) (fun j => ?_) y
      · simp only [f, Function.comp_apply, Fin.append_left, Fin.append_right]
      · simp only [f, Function.comp_apply, Fin.append_left, Fin.append_right]
    · simp only [f, Function.comp_apply, Fin.append_left, Fin.append_right]
  simp only [Set.mem_setOf_eq, hv]
  constructor
  · rintro ⟨n₁, n₂, heq⟩
    obtain ⟨h12, h3⟩ := fin_append_inj heq
    obtain ⟨e₁, e₂⟩ := fin_append_inj h12
    refine ⟨![n₁, n₂, n₁ + n₂], fun i j => ?_, by simp⟩
    fin_cases i
    · exact congrFun e₁ j
    · exact congrFun e₂ j
    · exact congrFun h3 j
  · rintro ⟨n, hn, h2⟩
    refine ⟨n 0, n 1, ?_⟩
    have e₀ : (fun j => v (Sum.inl (0, j))) = D.ptCode (n 0) := funext fun j => hn 0 j
    have e₁ : (fun j => v (Sum.inl (1, j))) = D.ptCode (n 1) := funext fun j => hn 1 j
    have e₂ : (fun j => v (Sum.inl (2, j))) = D.ptCode (n 0 + n 1) := by
      rw [← h2]; exact funext fun j => hn 2 j
    rw [e₀, e₁, e₂]
    rfl

/-- The graph of `n ↦ k • n` on indices. -/
theorem mulRel (k : ℕ) : IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = k • n 0) := by
  have hinj := D.ptCode_injective
  have hΛ := codeDioph D
  induction k with
  | zero =>
    exact IdxDioph.congr (fun n _ => by simp) (IdxDioph.eq_const hinj hΛ (1 : Fin 2) 0)
  | succ k ih =>
    let f : Fin 2 → Fin 2 ⊕ Fin 1 := ![Sum.inl 0, Sum.inr 0]
    let g : Fin 3 → Fin 2 ⊕ Fin 1 := ![Sum.inr 0, Sum.inl 0, Sum.inl 1]
    have hA := IdxDioph.comap_idx hinj hΛ f ih
    have hB := IdxDioph.comap_idx hinj hΛ g (addRel D)
    have hAB := IdxDioph.exists_idx (κ := Fin 1) (hA.and hinj hB)
    refine IdxDioph.congr (fun n b => ?_) hAB
    simp only [Function.comp_apply, f, g, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Sum.elim_inl, Sum.elim_inr]
    constructor
    · rintro ⟨m, h1, h2⟩
      rw [h2, h1, succ_nsmul]
    · intro h
      exact ⟨fun _ => k • n 0, rfl, by rw [h, succ_nsmul]⟩

/-- The `x`-block relation `b = x`-coordinates of the point with index `n 0`. -/
theorem xRel : IdxDioph D.ptCode (Fin 1) (Fin D.m)
    (fun n b => ∀ i, b i = D.ptCode (n 0) (xIdx D i)) := by
  have hQ : DiophPred (fun v : (Fin 1 × Fin D.L) ⊕ Fin D.m → K =>
      ∀ i, v (Sum.inr i) = v (Sum.inl (0, xIdx D i))) := by
    refine ⟨Fin D.m, Empty, inferInstance, inferInstance,
      fun i => rename Sum.inl (X (Sum.inr i) - X (Sum.inl (0, xIdx D i))), fun v => ?_⟩
    simp only [eval_rename, Sum.elim_comp_inl, map_sub, eval_X, sub_eq_zero]
    exact ⟨fun h => ⟨Empty.elim, h⟩, fun ⟨_, h⟩ => h⟩
  refine IdxDioph.congr (fun n b => ?_) (IdxDioph.of_diophPred (τ := Fin D.m) (codeDioph D) hQ)
  simp only [Sum.elim_inl, Sum.elim_inr]

end CurveData'

/-- **`Gap_MultipleCoordsDioph` proved** (arXiv 2612.08971 §4.1, "Multiplication by this fixed
`k` involves only the group law"). -/
theorem gap_multipleCoordsDioph_proved : L4.Gap_MultipleCoordsDioph := by
  intro K _ _ D k
  let C := D.toCurveData
  have hinj := C.ptCode_injective
  have hΛ := CurveData'.codeDioph C
  let f : Fin 2 → Fin 1 ⊕ Fin 1 := ![Sum.inl 0, Sum.inr 0]
  have hA := IdxDioph.comap_free (Empty.elim : Empty → Fin C.m)
    (IdxDioph.comap_idx hinj hΛ f (CurveData'.mulRel C k))
  have hB := IdxDioph.comap_idx hinj hΛ (fun _ : Fin 1 => (Sum.inr 0 : Fin 1 ⊕ Fin 1))
    (CurveData'.xRel C)
  have hAB := IdxDioph.exists_idx (κ := Fin 1) (hA.and hinj hB)
  refine IdxDioph.congr (fun n b => ?_) hAB
  simp only [Function.comp_apply, f, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.head_cons, Sum.elim_inl, Sum.elim_inr]
  have hx : ∀ i, secXk D k (n 0) i = C.ptCode (k • n 0) (CurveData'.xIdx C i) :=
    fun i => CurveData'.repr_xCoord C (k • n 0) i
  constructor
  · rintro ⟨m, h1, h2⟩
    funext i
    rw [h2 i, h1, hx]
  · intro h
    refine ⟨fun _ => k • n 0, rfl, fun i => ?_⟩
    rw [h, hx]

end R2A
end H10NumberFields

#print axioms H10NumberFields.R2A.gap_heightBasis_proved
#print axioms H10NumberFields.R2A.gap_multipleCoordsDioph_proved
