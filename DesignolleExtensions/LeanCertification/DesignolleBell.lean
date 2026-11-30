import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic.Linarith

/-! Quantitative consistency and cross-moment bounds used in Bell certification. -/

namespace DesignolleBell

open scoped InnerProductSpace

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

abbrev Operator (H : Type*) [NormedAddCommGroup H] [NormedSpace ℝ H] :=
  H →L[ℝ] H

theorem projection_marginal (P : Operator H) (ψ : H)
    (hid : ∀ v, P (P v) = P v)
    (hsymm : ∀ x y, ⟪P x, y⟫_ℝ = ⟪x, P y⟫_ℝ) :
    ‖P ψ‖ ^ 2 = ⟪ψ, P ψ⟫_ℝ := by
  rw [← real_inner_self_eq_norm_sq, hsymm, hid]

/-- Entrywise error in the joint diagonal entry and both marginals controls
the agreement of Alice's and Bob's copies of a projection on the state. -/
theorem synchrony_le (A B : Operator H) (ψ : H) (p ε : ℝ)
    (hA : ∀ v, A (A v) = A v)
    (hB : ∀ v, B (B v) = B v)
    (hsA : ∀ x y, ⟪A x, y⟫_ℝ = ⟪x, A y⟫_ℝ)
    (hsB : ∀ x y, ⟪B x, y⟫_ℝ = ⟪x, B y⟫_ℝ)
    (hma : ⟪ψ, A ψ⟫_ℝ ≤ p + ε)
    (hmb : ⟪ψ, B ψ⟫_ℝ ≤ p + ε)
    (hc : p - ε ≤ ⟪ψ, A (B ψ)⟫_ℝ) :
    ‖A ψ - B ψ‖ ^ 2 ≤ 4 * ε := by
  rw [norm_sub_sq_real, projection_marginal A ψ hA hsA,
    projection_marginal B ψ hB hsB, hsA]
  linarith

/-- The joint cross moment and the consistency error control each residual. -/
theorem residual_sq_le (A B : Operator H) (ψ : H) (q d : ℝ)
    (hsA : ∀ x y, ⟪A x, y⟫_ℝ = ⟪x, A y⟫_ℝ)
    (hc : ⟪ψ, A (B ψ)⟫_ℝ ≤ q)
    (hd : ‖A ψ - B ψ‖ ^ 2 ≤ d) :
    ‖A ψ‖ ^ 2 ≤ 2 * q + d ∧ ‖B ψ‖ ^ 2 ≤ 2 * q + d := by
  rw [norm_sub_sq_real, hsA] at hd
  constructor <;>
    nlinarith [sq_nonneg ‖A ψ‖, sq_nonneg ‖B ψ‖]

/-- Exact vanishing of a selected-sum residual on the shared state. -/
theorem residual_eq_zero (A B : Operator H) (ψ : H)
    (hsA : ∀ x y, ⟪A x, y⟫_ℝ = ⟪x, A y⟫_ℝ)
    (hc : ⟪ψ, A (B ψ)⟫_ℝ = 0)
    (hd : A ψ = B ψ) :
    A ψ = 0 ∧ B ψ = 0 := by
  have h := residual_sq_le A B ψ 0 0 hsA (le_of_eq hc) (by simp [hd])
  constructor
  · exact norm_eq_zero.mp (by nlinarith [h.1] : ‖A ψ‖ = 0)
  · exact norm_eq_zero.mp (by nlinarith [h.2] : ‖B ψ‖ = 0)

def wordOp (xs : List (Operator H)) : Operator H :=
  xs.foldr (fun X W => X.comp W) (ContinuousLinearMap.id ℝ H)

theorem wordOp_nil (v : H) : wordOp [] v = v := rfl

theorem wordOp_cons (X : Operator H) (xs : List (Operator H)) (v : H) :
    wordOp (X :: xs) v = X (wordOp xs v) := rfl

theorem wordOp_append (xs ys : List (Operator H)) (v : H) :
    wordOp (xs ++ ys) v = wordOp xs (wordOp ys v) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.cons_append, wordOp_cons, ih]

theorem wordOp_norm_le (xs : List (Operator H)) (v : H)
    (h : ∀ X ∈ xs, ‖X‖ ≤ 1) :
    ‖wordOp xs v‖ ≤ ‖v‖ := by
  induction xs with
  | nil => exact le_rfl
  | cons X xs ih =>
    rw [wordOp_cons]
    calc
      ‖X (wordOp xs v)‖ ≤ ‖X‖ * ‖wordOp xs v‖ := X.le_opNorm _
      _ ≤ 1 * ‖wordOp xs v‖ :=
        mul_le_mul_of_nonneg_right (h X (by simp)) (norm_nonneg _)
      _ ≤ ‖v‖ := by simpa using ih (fun Y hy => h Y (by simp [hy]))

theorem wordOp_comm (xs : List (Operator H)) (B : Operator H) (v : H)
    (h : ∀ A ∈ xs, ∀ x, A (B x) = B (A x)) :
    wordOp xs (B v) = B (wordOp xs v) := by
  induction xs with
  | nil => rfl
  | cons A xs ih =>
    rw [wordOp_cons, ih (fun X hx => h X (by simp [hx])),
      h A (by simp), wordOp_cons]


/-- Reverse-word transport by commuting one Alice factor through the already
transported Bob word and then replacing its action on the state. -/
theorem reverse_word_transport {I : Type*} (A B : I → Operator H)
    (w : List I) (ψ : H) (δ : ℝ)
    (hA : ∀ i, ‖A i‖ ≤ 1) (hB : ∀ i, ‖B i‖ ≤ 1)
    (hcomm : ∀ i j v, A i (B j v) = B j (A i v))
    (hcons : ∀ i, ‖A i ψ - B i ψ‖ ≤ δ) :
    ‖wordOp (w.map A) ψ - wordOp (w.reverse.map B) ψ‖ ≤ (w.length : ℝ) * δ := by
  induction w with
  | nil => simp [wordOp]
  | cons i w ih =>
    have hn : ∀ Y ∈ w.reverse.map B, ‖Y‖ ≤ 1 := by
      intro Y hy
      obtain ⟨j, _, rfl⟩ := List.mem_map.mp hy
      exact hB j
    have hc : ∀ Y ∈ w.reverse.map B, ∀ x, Y (A i x) = A i (Y x) := by
      intro Y hy x
      obtain ⟨j, _, rfl⟩ := List.mem_map.mp hy
      exact (hcomm i j x).symm
    let W := wordOp (w.reverse.map B)
    simp only [List.map_cons, List.reverse_cons, List.map_append, wordOp_append,
      wordOp_cons, wordOp_nil, List.map_nil, List.length_cons, Nat.cast_add, Nat.cast_one]
    change ‖A i (wordOp (w.map A) ψ) - W (B i ψ)‖ ≤ ((w.length : ℝ) + 1) * δ
    have hcommute : W (A i ψ) = A i (W ψ) := wordOp_comm _ _ _ hc
    have hfirst :
        ‖A i (wordOp (w.map A) ψ) - A i (W ψ)‖ ≤ (w.length : ℝ) * δ := by
      rw [← map_sub]
      exact ((A i).le_opNorm _).trans
        ((mul_le_mul_of_nonneg_right (hA i) (norm_nonneg _)).trans (by simpa [W] using ih))
    have hsecond : ‖W (A i ψ) - W (B i ψ)‖ ≤ δ := by
      rw [← map_sub]
      exact (wordOp_norm_le _ _ hn).trans (hcons i)
    calc
      _ ≤ ‖A i (wordOp (w.map A) ψ) - A i (W ψ)‖ +
            ‖A i (W ψ) - W (B i ψ)‖ := by
        simpa only [dist_eq_norm] using dist_triangle
          (A i (wordOp (w.map A) ψ)) (A i (W ψ)) (W (B i ψ))
      _ ≤ (w.length : ℝ) * δ + δ := add_le_add hfirst (by simpa only [hcommute] using hsecond)
      _ = _ := by rw [add_mul, one_mul]


open scoped BigOperators in
/-- Finite linear combinations of synchronized observables can be tested by
one weighted sum of measured cross entries. -/
theorem weighted_cross_residual_sq_le {I : Type*} (s : Finset I)
    (c : I → ℝ) (A B : I → Operator H) (ψ : H) (δ q : ℝ)
    (hcons : ∀ i ∈ s, ‖A i ψ - B i ψ‖ ≤ δ)
    (hcross : (∑ i ∈ s, ∑ j ∈ s, c i * c j * ⟪A i ψ, B j ψ⟫_ℝ) ≤ q) :
    ‖∑ i ∈ s, c i • A i ψ‖ ^ 2 ≤ 2 * q + ((∑ i ∈ s, |c i|) * δ) ^ 2 ∧
    ‖∑ i ∈ s, c i • B i ψ‖ ^ 2 ≤ 2 * q + ((∑ i ∈ s, |c i|) * δ) ^ 2 := by
  let a := ∑ i ∈ s, c i • A i ψ
  let b := ∑ i ∈ s, c i • B i ψ
  change ‖a‖ ^ 2 ≤ _ ∧ ‖b‖ ^ 2 ≤ _
  have hd : ‖a - b‖ ≤ (∑ i ∈ s, |c i|) * δ := by
    dsimp only [a, b]
    rw [← Finset.sum_sub_distrib, Finset.sum_mul]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi => ?_)
    rw [← smul_sub, norm_smul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (hcons i hi) (abs_nonneg _)
  have hc : ⟪a, b⟫_ℝ ≤ q := by
    dsimp only [a, b]
    rw [sum_inner]
    simpa only [real_inner_smul_left, inner_sum, real_inner_smul_right,
      Finset.mul_sum, mul_assoc, mul_left_comm, mul_comm] using hcross
  have hsq := (sq_le_sq₀ (norm_nonneg _) ((norm_nonneg _).trans hd)).2 hd
  rw [norm_sub_sq_real] at hsq
  constructor <;> nlinarith [sq_nonneg ‖a‖, sq_nonneg ‖b‖]


/-- Applying an Alice-side operator after a measurement word costs at most
the word transport error multiplied by the operator norm. -/
theorem residual_after_word_le {I : Type*} (A B : I → Operator H)
    (w : List I) (L : Operator H) (ψ : H) (δ : ℝ)
    (hA : ∀ i, ‖A i‖ ≤ 1) (hB : ∀ i, ‖B i‖ ≤ 1)
    (hcomm : ∀ i j v, A i (B j v) = B j (A i v))
    (hL : ∀ j v, L (B j v) = B j (L v))
    (hcons : ∀ i, ‖A i ψ - B i ψ‖ ≤ δ) :
    ‖L (wordOp (w.map A) ψ)‖ ≤ ‖L ψ‖ + (w.length : ℝ) * δ * ‖L‖ := by
  let a := wordOp (w.map A) ψ
  let b := wordOp (w.reverse.map B) ψ
  have hdiff : ‖a - b‖ ≤ (w.length : ℝ) * δ :=
    reverse_word_transport A B w ψ δ hA hB hcomm hcons
  have hb : ‖L b‖ ≤ ‖L ψ‖ := by
    have hc : ∀ Y ∈ w.reverse.map B, ∀ v, Y (L v) = L (Y v) := by
      intro Y hy v
      obtain ⟨j, _, rfl⟩ := List.mem_map.mp hy
      exact (hL j v).symm
    rw [show L b = wordOp (w.reverse.map B) (L ψ) from (wordOp_comm _ L ψ hc).symm]
    apply wordOp_norm_le
    intro Y hy
    obtain ⟨j, _, rfl⟩ := List.mem_map.mp hy
    exact hB j
  calc
    ‖L a‖ ≤ ‖L a - L b‖ + ‖L b‖ := by
      simpa only [dist_eq_norm, sub_zero] using dist_triangle (L a) (L b) (0 : H)
    _ ≤ ‖L‖ * ‖a - b‖ + ‖L b‖ := by
      rw [← map_sub]
      exact add_le_add (L.le_opNorm _) le_rfl
    _ ≤ ‖L‖ * ((w.length : ℝ) * δ) + ‖L ψ‖ :=
      add_le_add (mul_le_mul_of_nonneg_left hdiff (norm_nonneg _)) hb
    _ = _ := by rw [mul_comm ‖L‖, add_comm]


section CoefficientSupport

open scoped BigOperators

variable {K V I : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- A local relation vanishing on every coefficient vector vanishes on the
span of those vectors. In Schmidt coordinates this is the state's local support. -/
theorem annihilates_coefficient_support (ψ : I → V) (L : V →ₗ[K] V)
    (h : ∀ i, L (ψ i) = 0) : Submodule.span K (Set.range ψ) ≤ LinearMap.ker L := by
  apply Submodule.span_le.mpr
  rintro _ ⟨i, rfl⟩
  exact LinearMap.mem_ker.mpr (h i)

/-- A local operator agreeing on the state with an opposite-side operator
preserves the span of the local coefficient vectors. The entries of the
opposite-side matrix appear in the coefficient equation. -/
theorem preserves_coefficient_support [Fintype I] (ψ : I → V) (A : V →ₗ[K] V)
    (B : I → I → K) (h : ∀ j, A (ψ j) = ∑ i, B j i • ψ i) :
    Submodule.span K (Set.range ψ) ≤ (Submodule.span K (Set.range ψ)).comap A := by
  apply Submodule.span_le.mpr
  rintro _ ⟨j, rfl⟩
  change A (ψ j) ∈ Submodule.span K (Set.range ψ)
  rw [h j]
  exact Submodule.sum_smul_mem _ _ fun i _ => Submodule.subset_span ⟨i, rfl⟩

end CoefficientSupport

end DesignolleBell

#print axioms DesignolleBell.projection_marginal
#print axioms DesignolleBell.synchrony_le
#print axioms DesignolleBell.residual_sq_le
#print axioms DesignolleBell.residual_eq_zero
#print axioms DesignolleBell.wordOp_norm_le
#print axioms DesignolleBell.wordOp_comm

#print axioms DesignolleBell.reverse_word_transport

#print axioms DesignolleBell.weighted_cross_residual_sq_le

#print axioms DesignolleBell.residual_after_word_le

#print axioms DesignolleBell.annihilates_coefficient_support
#print axioms DesignolleBell.preserves_coefficient_support