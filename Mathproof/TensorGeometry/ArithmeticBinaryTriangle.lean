import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# Copying with three binary wires

Each edge of a triangle carries a binary index. Arbitrary sitewise
linear maps produce coefficients tr(Aᵢ Bⱼ Cₖ). We determine the exact
integral approximation error for the three-way diagonal when arbitrary
multiples of q may be discarded, in the model of OpenAI, *Arithmetic
tensor geometry*, §1.

The obstruction works over every field. A hypothetical three-label
restriction would force each first-site matrix to be singular. At each
label one adjacent edge would then have to separate it from both other
labels. Neither edge can do this twice.
-/

namespace ArithmeticBinaryTriangle

open Finset Matrix

section Field

variable {K : Type} [Field K]

private abbrev Mat (K : Type) := Matrix (Fin 2) (Fin 2) K

private theorem orthogonal {X Y U V : Mat K}
    (h : X * Y ≠ 0) (a : U * Y = 0) (b : X * V = 0) (c : U * V = 0) :
    U = 0 ∨ V = 0 := by
  by_cases hu : U = 0
  · exact Or.inl hu
  right
  obtain ⟨i, j, hij⟩ : ∃ i j, (X * Y) i j ≠ 0 := by
    by_contra! hn
    exact h (Matrix.ext fun i j => hn i j)
  obtain ⟨k, l, hkl⟩ : ∃ k l, U k l ≠ 0 := by
    by_contra! hn
    exact hu (Matrix.ext fun i j => hn i j)
  ext r s
  have ha := congrArg (fun W : Mat K => W k j) a
  have hb := congrArg (fun W : Mat K => W i s) b
  have hc := congrArg (fun W : Mat K => W k s) c
  simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.zero_apply] at ha hb hc hij
  have hd : Y 0 j * V 1 s - Y 1 j * V 0 s = 0 := by
    apply (mul_eq_zero.mp (show U k l * (Y 0 j * V 1 s - Y 1 j * V 0 s) = 0 from ?_)).resolve_left hkl
    rcases (show ∀ n : Fin 2, n = 0 ∨ n = 1 by decide) l with rfl | rfl
    · linear_combination V 1 s * ha - Y 1 j * hc
    · linear_combination Y 0 j * hc - V 0 s * ha
  rw [Matrix.zero_apply]
  apply (mul_eq_zero.mp (show (X i 0 * Y 0 j + X i 1 * Y 1 j) * V r s = 0 from ?_)).resolve_left hij
  rcases (show ∀ n : Fin 2, n = 0 ∨ n = 1 by decide) r with rfl | rfl
  · linear_combination Y 0 j * hb - X i 1 * hd
  · linear_combination Y 1 j * hb + X i 0 * hd

private theorem sandwich (A B : Mat K) (hd : A.det = 0) :
    A * B * A = (A * B).trace • A := by
  rw [det_fin_two] at hd
  ext i j
  simp only [Matrix.mul_apply, trace, diag_apply, Fin.sum_univ_two, Matrix.smul_apply, smul_eq_mul]
  have cases2 : ∀ n : Fin 2, n = 0 ∨ n = 1 := by decide
  rcases cases2 i with rfl | rfl <;> rcases cases2 j with rfl | rfl
  · linear_combination -B 1 1 * hd
  · linear_combination B 0 1 * hd
  · linear_combination B 1 0 * hd
  · linear_combination -B 0 0 * hd

private def leftRows {I : Type} (D : I → Mat K) : Matrix I (Fin 2 × Fin 2) K :=
  Matrix.of fun i x => D i x.1 x.2

private def rightCols {I : Type} (D : I → Mat K) : Matrix (Fin 2 × Fin 2) I K :=
  Matrix.of fun x i => D i x.2 x.1

private theorem pairing {I J : Type} (D : I → Mat K) (F : J → Mat K) (i : I) (j : J) :
    (leftRows D * rightCols F) i j = (D i * F j).trace := by
  simp [leftRows, rightCols, Matrix.mul_apply, Fintype.sum_prod_type, trace]

private theorem singular (A B C : Fin 3 → Mat K)
    (h : ∀ i j k, (A i * B j * C k).trace = if i = j ∧ j = k then 1 else 0)
    (i : Fin 3) : (A i).det = 0 := by
  by_contra hn
  let s := univ.erase i
  let D : ↥s → Mat K := fun j => A i * B j.val
  let F : ↥s → Mat K := fun j => C j.val * A j.val * (A i)⁻¹
  have hDF : leftRows D * rightCols F = 1 := by
    ext j k
    rw [pairing]
    change (A i * B j.val * (C k.val * A k.val * (A i)⁻¹)).trace = _
    rw [trace_mul_comm, Matrix.mul_assoc (C k.val * A k.val),
      nonsing_inv_mul_cancel_left _ _ (isUnit_iff_ne_zero.mpr hn),
      ← trace_mul_cycle (A k.val) (B j.val) (C k.val), h]
    simp [one_apply, eq_comm]
  have hC : leftRows (fun j => A j * B j) * rightCols C = 1 := by
    ext j k
    rw [pairing, h]
    simp [one_apply]
  have hz : leftRows D * rightCols C = 0 := by
    ext j k
    have hij : i ≠ j.val := (mem_erase.mp j.property).1.symm
    rw [pairing]
    simp [D, h, hij]
  have h1 := rank_mul_le_left (leftRows D) (rightCols F)
  have h2 := rank_mul_le_right (leftRows (fun j => A j * B j)) (rightCols C)
  rw [hDF, rank_one, Fintype.card_coe, show s.card = 2 by simp [s]] at h1
  rw [hC, rank_one, Fintype.card_fin] at h2
  have h3 := rank_add_rank_le_card_of_mul_eq_zero hz
  rw [Fintype.card_prod, Fintype.card_fin] at h3
  omega

private theorem no_three (A B C : Fin 3 → Mat K)
    (h : ∀ i j k, (A i * B j * C k).trace = if i = j ∧ j = k then 1 else 0) : False := by
  have h1 (i : Fin 3) : (A i * B i * C i).trace = 1 := by simp [h]
  have hA (i) : A i ≠ 0 := fun hi => by have := h1 i; simp [hi] at this
  have hB (i) : B i ≠ 0 := fun hi => by have := h1 i; simp [hi] at this
  have hC (i) : C i ≠ 0 := fun hi => by have := h1 i; simp [hi] at this
  have hab (i) : A i * B i ≠ 0 := fun hi => by have := h1 i; simp [hi] at this
  have hca (i) : C i * A i ≠ 0 := by
    intro hi
    have hh := h1 i
    rw [trace_mul_cycle, hi, zero_mul, trace_zero] at hh
    exact zero_ne_one hh
  have prod (i j k) : A i * B j * (C k * A i) =
      (if i = j ∧ j = k then (1 : K) else 0) • A i := by
    rw [← h, Matrix.mul_assoc (A i) (B j) (C k), ← sandwich _ _ (singular A B C h i)]
    simp only [Matrix.mul_assoc]
  let L := fun i => ∀ j, i ≠ j → A i * B j = 0
  let R := fun i => ∀ j, i ≠ j → C j * A i = 0
  have side (i : Fin 3) : L i ∨ R i := by
    by_cases hl : L i
    · exact Or.inl hl
    right
    unfold L at hl
    push Not at hl
    obtain ⟨j, hij, hj⟩ := hl
    intro k hik
    have hn : A i * B i * (C i * A i) ≠ 0 := by simpa [prod] using hA i
    exact (orthogonal (U := A i * B j) (V := C k * A i) hn
      (by simp [prod, hij]) (by simp [prod, hik]) (by simp [prod, hij])).resolve_left hj
  have alone (i j k) (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
      ¬ (L i ∧ L j) ∧ ¬ (R i ∧ R j) := by
    constructor
    · rintro ⟨li, lj⟩
      exact (orthogonal (hab i) (lj i hij.symm) (li k hik) (lj k hjk)).elim (hA j) (hB k)
    · rintro ⟨ri, rj⟩
      exact (orthogonal (hca i) (ri k hik) (rj i hij.symm) (rj k hjk)).elim (hC k) (hA j)
  have h01 := alone 0 1 2 (by decide) (by decide) (by decide)
  have h02 := alone 0 2 1 (by decide) (by decide) (by decide)
  have h12 := alone 1 2 0 (by decide) (by decide) (by decide)
  rcases side 0 with h0 | h0 <;> rcases side 1 with h1' | h1' <;>
    rcases side 2 with h2 | h2 <;> tauto

end Field

theorem binary_triangle (n e q : ℕ) (hq : 1 < q) :
    (∃ (A B C : Fin n → Matrix (Fin 2) (Fin 2) ℤ)
       (G : Fin n → Fin n → Fin n → ℤ),
      (∑ i, ∑ j, ∑ k, ((if i = j ∧ j = k then 1 else 0) -
        (A i * B j * C k).trace - (q : ℤ) * G i j k).natAbs ^ 2) ≤ e) ↔
    n ≤ 2 + e := by
  constructor
  · rintro ⟨A, B, C, G, he⟩
    let E := fun i j k => (if i = j ∧ j = k then 1 else 0) -
      (A i * B j * C k).trace - (q : ℤ) * G i j k
    let cost := fun i => ∑ j, ∑ k, (E i j k).natAbs ^ 2
    let s := univ.filter fun i => cost i = 0
    have hs : (sᶜ).card ≤ e := by
      calc
        _ = ∑ _i ∈ sᶜ, 1 := by simp
        _ ≤ ∑ i ∈ sᶜ, cost i := by
          refine sum_le_sum fun i hi => Nat.one_le_iff_ne_zero.mpr ?_
          simpa [s] using hi
        _ ≤ ∑ i, cost i := sum_le_sum_of_subset (subset_univ _)
        _ ≤ e := he
    rw [card_compl, Fintype.card_fin] at hs
    by_contra! hn
    let p := q.minFac
    have : Fact p.Prime := ⟨Nat.minFac_prime (by omega)⟩
    have hq0 : (q : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff _ _).mpr (Nat.minFac_dvd _)
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card (Fin 3) ≤ Fintype.card ↥s by rw [Fintype.card_coe, Fintype.card_fin]; omega)
    let φ := Int.castRingHom (ZMod p)
    refine no_three (fun i => (A (f i).val).map φ) (fun j => (B (f j).val).map φ)
      (fun k => (C (f k).val).map φ) ?_
    intro i j k
    have hz : cost (f i).val = 0 := (mem_filter.mp (f i).property).2
    have hj : (∑ l, (E (f i).val (f j).val l).natAbs ^ 2) ≤ cost (f i).val :=
      single_le_sum (f := fun a => ∑ l, (E (f i).val a l).natAbs ^ 2)
        (fun _ _ => Nat.zero_le _) (mem_univ _)
    have hk : (E (f i).val (f j).val (f k).val).natAbs ^ 2 ≤ cost (f i).val :=
      (single_le_sum (f := fun l => (E (f i).val (f j).val l).natAbs ^ 2)
        (fun _ _ => Nat.zero_le _) (mem_univ _)).trans hj
    rw [hz, Nat.le_zero] at hk
    have heq : E (f i).val (f j).val (f k).val = 0 := by simpa using hk
    have hc := congrArg (fun x : ℤ => (x : ZMod p)) heq
    symm
    simpa [E, hq0, sub_eq_zero, φ, trace, Matrix.mul_apply] using hc
  · intro h
    obtain ⟨s, _, hcard⟩ := exists_subset_card_eq
      (s := (univ : Finset (Fin n))) (n := min n 2) (by simp)
    obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
      (show Fintype.card ↥s ≤ Fintype.card (Fin 2) by simp [hcard])
    let D : Fin n → Matrix (Fin 2) (Fin 2) ℤ := fun i =>
      diagonal fun x => if hi : i ∈ s then (if f ⟨i, hi⟩ = x then 1 else 0) else 0
    refine ⟨D, D, D, fun _ _ _ => 0, ?_⟩
    have value (i j k : Fin n) (hi : i ∈ s) :
        (D i * D j * D k).trace = if i = j ∧ j = k then 1 else 0 := by
      unfold D
      rw [diagonal_mul_diagonal, diagonal_mul_diagonal, trace_diagonal,
        Fintype.sum_eq_single (f ⟨i, hi⟩) (fun x hx => by simp [hi, Ne.symm hx])]
      by_cases hj : j ∈ s
      · by_cases hk : k ∈ s
        · by_cases hij : i = j
          · subst j
            simp [hi, hk, eq_comm]
          · simp [hi, hj, hij, Ne.symm hij]
        · have hjk : j ≠ k := by rintro rfl; contradiction
          simp [hk, hjk]
      · have hij : i ≠ j := by rintro rfl; contradiction
        simp [hj, hij]
    calc
      _ = ∑ i : Fin n, if i ∈ sᶜ then 1 else 0 := by
        refine sum_congr rfl fun i _ => ?_
        by_cases hi : i ∈ s
        · simp [value i _ _ hi, hi]
        · have hz : D i = 0 := by simp [D, hi]
          rw [Fintype.sum_eq_single i (fun j hj => by simp [hz, Ne.symm hj])]
          simp [hz, hi, apply_ite Int.natAbs]
      _ = (sᶜ).card := by rw [sum_boole]; simp only [Nat.cast_id, filter_mem_eq_inter, univ_inter]
      _ ≤ e := by rw [card_compl, Fintype.card_fin]; omega

end ArithmeticBinaryTriangle

