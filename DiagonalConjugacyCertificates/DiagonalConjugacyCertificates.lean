import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

open Matrix
variable {F : Type*} [CommRing F] {n : Type*} [Fintype n] [DecidableEq n]

def shiftedProduct (A : Matrix n n F) (v : n → F) : List F → n → F
  | [] => v
  | c :: cs => A *ᵥ shiftedProduct A v cs - c • shiftedProduct A v cs

theorem diagonal_polynomial_refutation (A : Matrix n n F) (b : n → F)
    (cs : List F) (covers : ∀ i, b i ∈ cs) (v : n → F)
    (hu : shiftedProduct A v cs ≠ 0) :
    ¬ ∃ X Y : Matrix n n F, X * A = diagonal b * X ∧ Y * X = 1 := by
  rintro ⟨X, Y, hX, hY⟩
  have row (i : n) (w : n → F) (c : F) :
      (X *ᵥ (A *ᵥ w - c • w)) i = (b i - c) * (X *ᵥ w) i := by
    rw [mulVec_sub, mulVec_smul, mulVec_mulVec, hX, ← mulVec_mulVec]
    simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, mulVec_diagonal]
    ring
  have kill (i : n) (xs : List F) (h : b i ∈ xs) :
      (X *ᵥ shiftedProduct A v xs) i = 0 := by
    induction xs with
    | nil => simp at h
    | cons c cs ih =>
      rw [shiftedProduct, row]
      rcases List.mem_cons.mp h with h | h
      · rw [h, sub_self, zero_mul]
      · rw [ih h, mul_zero]
  have hx : X *ᵥ shiftedProduct A v cs = 0 := funext (fun i => kill i cs (covers i))
  apply hu
  calc
    shiftedProduct A v cs = (Y * X) *ᵥ shiftedProduct A v cs := by rw [hY, one_mulVec]
    _ = 0 := by rw [← mulVec_mulVec, hx, mulVec_zero]

theorem common_shift_refutation (A : Matrix n n F) (b : n → F) (u : n → F)
    (vs : n → n → F) (hu : u ≠ 0)
    (hs : ∀ i, A *ᵥ vs i - b i • vs i = u) :
    ¬ ∃ X Y : Matrix n n F, X * A = diagonal b * X ∧ Y * X = 1 := by
  rintro ⟨X, Y, hX, hY⟩
  have hx : X *ᵥ u = 0 := by
    funext i
    rw [← hs i, mulVec_sub, mulVec_smul, mulVec_mulVec, hX, ← mulVec_mulVec]
    simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, mulVec_diagonal, sub_self, Pi.zero_apply]
  apply hu
  calc
    u = (Y * X) *ᵥ u := by rw [hY, one_mulVec]
    _ = 0 := by rw [← mulVec_mulVec, hx, mulVec_zero]

omit [DecidableEq n] in
theorem shiftedProduct_has_preimage (A : Matrix n n F) (e : n → F) (b : F)
    (cs : List F) (hb : b ∈ cs) :
    ∃ w : n → F, A *ᵥ w - b • w = shiftedProduct A e cs := by
  induction cs with
  | nil => simp at hb
  | cons c cs ih =>
    rcases List.mem_cons.mp hb with h | h
    · subst c
      exact ⟨shiftedProduct A e cs, rfl⟩
    · obtain ⟨w, hw⟩ := ih h
      refine ⟨A *ᵥ w - c • w, ?_⟩
      rw [shiftedProduct, ← hw]
      simp only [mulVec_sub, mulVec_smul]
      ext j
      simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      ring

theorem diagonal_row_certificate (A : Matrix n n F) (b : n → F) (u : n → F)
    (vs : n → n → F) (hs : ∀ i, A *ᵥ vs i - b i • vs i = u)
    (X Y : Matrix n n F) (k : n) :
    (Y *ᵥ (fun i => ((X * A - diagonal b * X) *ᵥ vs i) i)) k
      - ((Y * X - 1) *ᵥ u) k = u k := by
  have rows : (fun i => ((X * A - diagonal b * X) *ᵥ vs i) i) = X *ᵥ u := by
    funext i
    rw [← hs i, sub_mulVec, mulVec_sub, mulVec_smul]
    simp only [← mulVec_mulVec, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, mulVec_diagonal]
  rw [rows, mulVec_mulVec, sub_mulVec, one_mulVec]
  simp only [Pi.sub_apply]
  ring

theorem factored_diagonal_row_certificate (A : Matrix n n F) (b : n → F)
    (cs : List F) (covers : ∀ i, b i ∈ cs) (e : n → F)
    (hu : shiftedProduct A e cs ≠ 0) :
    ∃ (vs : n → n → F) (k : n), (shiftedProduct A e cs) k ≠ 0 ∧
      ∀ X Y : Matrix n n F,
        (Y *ᵥ (fun i => ((X * A - diagonal b * X) *ᵥ vs i) i)) k
          - ((Y * X - 1) *ᵥ shiftedProduct A e cs) k = (shiftedProduct A e cs) k := by
  classical
  have hv := fun i => shiftedProduct_has_preimage A e (b i) cs (covers i)
  choose vs hvs using hv
  obtain ⟨k, hk⟩ : ∃ k, shiftedProduct A e cs k ≠ 0 := by
    by_contra! hz
    exact hu (funext hz)
  exact ⟨vs, k, hk, fun X Y => diagonal_row_certificate A b _ vs hvs X Y k⟩

theorem rational_diagonal_conjugacy_example :
    ¬ ∃ X Y : Matrix (Fin 4) (Fin 4) ℚ,
      X * !![-1, 1, 0, 0; -1, 1, 0, 0; -2, 1, 1, 0; 0, 1, 0, -1] = diagonal (![0, 0, 1, -1] : Fin 4 → ℚ) * X ∧ Y * X = 1 := by
  apply common_shift_refutation _ _ (![1, 1, 1, 1] : Fin 4 → ℚ)
    (![![0, 1, 0, 0], ![0, 1, 0, 0], ![-1, -1, 0, -1], ![1, 1, 1, 0]] : Fin 4 → Fin 4 → ℚ)
  · intro h
    have hh := congrFun h 0
    norm_num at hh
  · intro i
    fin_cases i <;> funext j <;> fin_cases j <;> norm_num [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, Matrix.of_apply, smul_eq_mul]
