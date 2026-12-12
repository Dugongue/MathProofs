import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# Exact precision for a triangle of singular edge matrices

For three output labels and a binary wire on each edge, a local row
separable in its two wire coordinates gives an edge product Xᵢⱼ Yⱼₖ Zₖᵢ.
Each edge matrix factors through two coordinates, hence has determinant
zero. We work directly with integral singular edge matrices and allow
arbitrary entries, including negative ones.

In the simultaneous approximation model of OpenAI, *Arithmetic tensor
geometry*, §1, divide by D and discard arbitrary multiples of q. The
minimum squared error for the three-way diagonal is zero if q divides
D² and 1 / D² otherwise. The theorem uses squared numerator units.

The key divisibility lemma is independent of the choice of denominator.
A divisor common to all mixed corners divides the product of the three
diagonal corners. At each prime, the determinant relation yields a directed
cycle of entries of controlled valuation on each edge. The three cycles
and their loops force a mixed corner.
-/

namespace ArithmeticEdgeTriangle

open Finset Matrix

private abbrev Edge := Matrix (Fin 3) (Fin 3) ℤ

private def base (A : Edge) := A 0 0 * A 1 1 * A 2 2

private def cycle (R : Fin 3 → Fin 3 → Prop) :=
  (R 1 2 ∧ R 2 1) ∨ (R 0 1 ∧ R 1 0) ∨ (R 0 1 ∧ R 1 2 ∧ R 2 0) ∨
    (R 0 2 ∧ R 1 0 ∧ R 2 1) ∨ (R 0 2 ∧ R 2 0)

private theorem mixed {X Y Z : Fin 3 → Fin 3 → Prop}
    (lx : ∀ i, X i i) (ly : ∀ i, Y i i) (lz : ∀ i, Z i i)
    (cx : cycle X) (cy : cycle Y) (cz : cycle Z) :
    ∃ i j k, ¬ (i = j ∧ j = k) ∧ X i j ∧ Y j k ∧ Z k i := by
  unfold cycle at cx cy cz
  by_contra! h
  have h001 := h 0 0 1 (by decide)
  have h002 := h 0 0 2 (by decide)
  have h010 := h 0 1 0 (by decide)
  have h011 := h 0 1 1 (by decide)
  have h012 := h 0 1 2 (by decide)
  have h020 := h 0 2 0 (by decide)
  have h021 := h 0 2 1 (by decide)
  have h022 := h 0 2 2 (by decide)
  have h100 := h 1 0 0 (by decide)
  have h101 := h 1 0 1 (by decide)
  have h102 := h 1 0 2 (by decide)
  have h110 := h 1 1 0 (by decide)
  have h112 := h 1 1 2 (by decide)
  have h120 := h 1 2 0 (by decide)
  have h121 := h 1 2 1 (by decide)
  have h122 := h 1 2 2 (by decide)
  have h200 := h 2 0 0 (by decide)
  have h201 := h 2 0 1 (by decide)
  have h202 := h 2 0 2 (by decide)
  have h210 := h 2 1 0 (by decide)
  have h211 := h 2 1 1 (by decide)
  have h212 := h 2 1 2 (by decide)
  have h220 := h 2 2 0 (by decide)
  have h221 := h 2 2 1 (by decide)
  clear h
  grind

private theorem short_cycle {A : Edge} (hA : A.det = 0)
    {m : ℤ} (hm : ¬ m ∣ base A) :
    (∀ i, ¬ m ∣ A i i) ∧ cycle (fun i j => ¬ m ∣ A i j) := by
  constructor
  · intro i hi
    apply hm
    unfold base
    have cases3 : ∀ n : Fin 3, n = 0 ∨ n = 1 ∨ n = 2 := by decide
    rcases cases3 i with rfl | rfl | rfl
    · exact (hi.mul_right _).mul_right _
    · exact (hi.mul_left _).mul_right _
    · exact hi.mul_left _
  · by_contra hn
    have d1 : m ∣ A 0 0 * A 1 2 * A 2 1 := by
      by_contra h
      exact hn (.inl ⟨fun h' => h ((h'.mul_left _).mul_right _), fun h' => h (h'.mul_left _)⟩)
    have d2 : m ∣ A 0 1 * A 1 0 * A 2 2 := by
      by_contra h
      exact hn (.inr (.inl ⟨fun h' => h ((h'.mul_right _).mul_right _),
        fun h' => h ((h'.mul_left _).mul_right _)⟩))
    have d3 : m ∣ A 0 1 * A 1 2 * A 2 0 := by
      by_contra h
      exact hn (.inr (.inr (.inl ⟨fun h' => h ((h'.mul_right _).mul_right _),
        fun h' => h ((h'.mul_left _).mul_right _), fun h' => h (h'.mul_left _)⟩)))
    have d4 : m ∣ A 0 2 * A 1 0 * A 2 1 := by
      by_contra h
      exact hn (.inr (.inr (.inr (.inl ⟨fun h' => h ((h'.mul_right _).mul_right _),
        fun h' => h ((h'.mul_left _).mul_right _), fun h' => h (h'.mul_left _)⟩))))
    have d5 : m ∣ A 0 2 * A 1 1 * A 2 0 := by
      by_contra h
      exact hn (.inr (.inr (.inr (.inr ⟨fun h' => h ((h'.mul_right _).mul_right _),
        fun h' => h (h'.mul_left _)⟩))))
    apply hm
    rw [det_fin_three] at hA
    have he : base A = A 0 0 * A 1 2 * A 2 1 + A 0 1 * A 1 0 * A 2 2 -
        A 0 1 * A 1 2 * A 2 0 - A 0 2 * A 1 0 * A 2 1 + A 0 2 * A 1 1 * A 2 0 := by
      unfold base
      omega
    rw [he]
    exact dvd_add (dvd_sub (dvd_sub (dvd_add d1 d2) d3) d4) d5

/-- Every common divisor of the mixed corners divides the product
of the three diagonal corners. -/
theorem mixed_divisor (X Y Z : Matrix (Fin 3) (Fin 3) ℤ)
    (hx : X.det = 0) (hy : Y.det = 0) (hz : Z.det = 0)
    (m : ℕ) (hm : ∀ i j k, ¬ (i = j ∧ j = k) → (m : ℤ) ∣ X i j * Y j k * Z k i) :
    (m : ℤ) ∣ (X 0 0 * Y 0 0 * Z 0 0) * (X 1 1 * Y 1 1 * Z 1 1) *
      (X 2 2 * Y 2 2 * Z 2 2) := by
  suffices h : (m : ℤ) ∣ base X * base Y * base Z by
    have he : base X * base Y * base Z = (X 0 0 * Y 0 0 * Z 0 0) *
        (X 1 1 * Y 1 1 * Z 1 1) * (X 2 2 * Y 2 2 * Z 2 2) := by
      unfold base
      ring
    exact he ▸ h
  by_cases hzero : base X * base Y * base Z = 0
  · rw [hzero]; exact dvd_zero _
  obtain ⟨hxy, hz0⟩ := mul_ne_zero_iff.mp hzero
  obtain ⟨hx0, hy0⟩ := mul_ne_zero_iff.mp hxy
  rw [Int.natCast_dvd, Nat.dvd_iff_prime_pow_dvd_dvd]
  intro p r hp hpr
  have : Fact p.Prime := ⟨hp⟩
  let bound := fun a : ℤ => (p : ℤ) ^ (padicValInt p a + 1)
  have hb (a : ℤ) (ha : a ≠ 0) : ¬ bound a ∣ a := by
    unfold bound
    rw [padicValInt_dvd_iff]
    simp [ha]
  obtain ⟨lx, cx⟩ := short_cycle hx (hb _ hx0)
  obtain ⟨ly, cy⟩ := short_cycle hy (hb _ hy0)
  obtain ⟨lz, cz⟩ := short_cycle hz (hb _ hz0)
  obtain ⟨i, j, k, hne, hi, hj, hk⟩ := mixed lx ly lz cx cy cz
  have small (a b : ℤ) (h : ¬ bound b ∣ a) : a ≠ 0 ∧ padicValInt p a ≤ padicValInt p b := by
    unfold bound at h
    rw [padicValInt_dvd_iff, not_or] at h
    exact ⟨h.1, by omega⟩
  obtain ⟨hi0, hix⟩ := small _ _ hi
  obtain ⟨hj0, hjy⟩ := small _ _ hj
  obtain ⟨hk0, hkz⟩ := small _ _ hk
  have hd : (p : ℤ) ^ r ∣ X i j * Y j k * Z k i :=
    dvd_trans (by exact_mod_cast hpr : (p : ℤ) ^ r ∣ (m : ℤ)) (hm i j k hne)
  rw [padicValInt_dvd_iff, or_iff_right (mul_ne_zero (mul_ne_zero hi0 hj0) hk0),
    padicValInt.mul (mul_ne_zero hi0 hj0) hk0, padicValInt.mul hi0 hj0] at hd
  rw [← Int.natCast_dvd, Int.natCast_pow, padicValInt_dvd_iff,
    or_iff_right hzero, padicValInt.mul hxy hz0, padicValInt.mul hx0 hy0]
  omega

theorem edge_precision (D q e : ℕ) (hD : 0 < D) (_hq : 1 < q) :
    (∃ (X Y Z : Matrix (Fin 3) (Fin 3) ℤ) (G : Fin 3 → Fin 3 → Fin 3 → ℤ),
      X.det = 0 ∧ Y.det = 0 ∧ Z.det = 0 ∧
      (∑ i, ∑ j, ∑ k, ((if i = j ∧ j = k then (D : ℤ) else 0) -
        X i j * Y j k * Z k i - (q : ℤ) * D * G i j k).natAbs ^ 2) ≤ e) ↔
      q ∣ D ^ 2 ∨ 1 ≤ e := by
  constructor
  · rintro ⟨X, Y, Z, G, hx, hy, hz, he⟩
    by_cases he1 : 1 ≤ e
    · exact Or.inr he1
    left
    let E := fun i j k => (if i = j ∧ j = k then (D : ℤ) else 0) -
      X i j * Y j k * Z k i - (q : ℤ) * D * G i j k
    have zero (i j k) : E i j k = 0 := by
      have he0 : (∑ u, ∑ v, ∑ w, (E u v w).natAbs ^ 2) = 0 :=
        Nat.eq_zero_of_le_zero (he.trans (by omega))
      simp only [sum_eq_zero_iff, mem_univ, forall_const] at he0
      simpa using he0 i j k
    let t := fun i => 1 - (q : ℤ) * G i i i
    have ht (i) : (t i : ZMod q) = 1 := by simp [t]
    have val (i) : X i i * Y i i * Z i i = (D : ℤ) * t i := by
      have h := zero i i i
      simp only [E, and_self, if_true, sub_eq_zero] at h
      unfold t
      rw [mul_sub, mul_one, ← mul_assoc, mul_comm (D : ℤ) (q : ℤ)]
      omega
    have hd := mixed_divisor X Y Z hx hy hz (q * D) (by
      intro i j k hne
      have h := zero i j k
      unfold E at h
      rw [if_neg hne] at h
      refine ⟨-G i j k, ?_⟩
      rw [Int.natCast_mul, mul_neg]
      omega)
    rw [val, val, val, Int.natCast_mul] at hd
    have hprod : (q : ℤ) * D ∣ (D : ℤ) * ((D : ℤ) ^ 2 * t 0 * t 1 * t 2) := by
      rw [show (D : ℤ) * ((D : ℤ) ^ 2 * t 0 * t 1 * t 2) =
        ((D : ℤ) * t 0) * (D * t 1) * (D * t 2) by ring]
      exact hd
    rw [mul_comm (q : ℤ), mul_dvd_mul_iff_left (by omega : (D : ℤ) ≠ 0)] at hprod
    have hm := (ZMod.intCast_zmod_eq_zero_iff_dvd _ q).mpr hprod
    rw [← ZMod.natCast_eq_zero_iff]
    simpa [ht] using hm
  · intro h
    obtain ⟨u, v, l, huv, hl⟩ :
        ∃ u v l : ℤ, u * v = D ∧ (u ^ 3 - (q : ℤ) * D * l).natAbs ^ 2 ≤ e := by
      rcases h with hd | he
      · obtain ⟨l, hl⟩ := hd
        have ht : (q : ℤ) * D * l = (D : ℤ) ^ 3 := by
          have hx : (D : ℤ) ^ 2 = (q : ℤ) * l := by exact_mod_cast hl
          rw [mul_right_comm, ← hx]
          ring
        exact ⟨D, 1, l, by simp, by simp [ht]⟩
      · exact ⟨1, D, 0, by simp, by simpa using he⟩
    let x := fun i : Fin 3 => decide (i ≠ 0)
    let y := fun i : Fin 3 => decide (i ≠ 1)
    let z := fun i : Fin 3 => decide (i ≠ 2)
    let a := fun i : Fin 3 => if i = 2 then u else if i = 0 then v else 1
    let b := fun i : Fin 3 => if i = 0 then u else if i = 1 then v else 1
    let c := fun i : Fin 3 => if i = 1 then u else if i = 2 then v else 1
    let G := fun i j k : Fin 3 => if i = 2 ∧ j = 0 ∧ k = 1 then -l else 0
    let X : Edge := Matrix.of fun i j => if y i = y j then a i else 0
    let Y : Edge := Matrix.of fun j k => if z j = z k then b j else 0
    let Z : Edge := Matrix.of fun k i => if x k = x i then c k else 0
    refine ⟨X, Y, Z, G, ?_, ?_, ?_, ?_⟩
    · rw [det_fin_three]; simp +decide [X, y]
    · rw [det_fin_three]; simp +decide [Y, z]
    · rw [det_fin_three]; simp +decide [Z, x]
    have value (i j k : Fin 3) :
        (if i = j ∧ j = k then (D : ℤ) else 0) -
          X i j * Y j k * Z k i - (q : ℤ) * D * G i j k =
        if i = 2 ∧ j = 0 ∧ k = 1 then -(u ^ 3 - (q : ℤ) * D * l) else 0 := by
      fin_cases i <;> fin_cases j <;> fin_cases k <;>
        simp +decide [X, Y, Z, a, b, c, x, y, z, G, ← huv] <;> ring
    simp_rw [value]
    rw [Fintype.sum_eq_single 2 (fun i hi => by simp [hi]),
      Fintype.sum_eq_single 0 (fun j hj => by simp [hj]),
      Fintype.sum_eq_single 1 (fun k hk => by simp [hk])]
    simpa only [if_pos, and_self, Int.natAbs_neg] using hl

end ArithmeticEdgeTriangle

