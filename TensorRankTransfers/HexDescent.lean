import Mathlib.LinearAlgebra.Lagrange
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.RingTheory.PowerBasis

/-!
# Interpolation descent for tensors of arbitrary order

The descent in §2 of Alman, Conner, Michałek and Vassilevska Williams,
*The sharp universal exponent for asymptotic tensor rank* (Hexagon 2612.05793v1),
uses two basis expansions for three factors. For a power basis we can instead
interpolate all but one factor together. The last factor absorbs the linear
projection. The nodes are shared by all terms and all tensor entries.
-/

open Polynomial Finset

namespace TensorDescent

variable {K L : Type*} [Field K] [Field L] [Algebra K L]

theorem descend {I R B : Type*} [Fintype I] [Fintype R] {A : I → Type*}
    (p : PowerBasis K L)
    (v : Fin (Fintype.card I * (p.dim - 1) + 1) ↪ K)
    (T : ((i : I) → A i) → B → K)
    (u : R → (i : I) → A i → L) (w : R → B → L)
    (h : ∀ x y, algebraMap K L (T x y) = ∑ r, (∏ i, u r i (x i)) * w r y) :
    ∃ (a : R × Fin (Fintype.card I * (p.dim - 1) + 1) → (i : I) → A i → K)
      (b : R × Fin (Fintype.card I * (p.dim - 1) + 1) → B → K),
      ∀ x y, T x y = ∑ t, (∏ i, a t i (x i)) * b t y := by
  classical
  obtain ⟨π, hπ⟩ := Module.Projective.exists_dual_eq_one K (one_ne_zero : (1 : L) ≠ 0)
  choose f hf he using p.exists_eq_aeval
  let s := (univ : Finset (Fin (Fintype.card I * (p.dim - 1) + 1)))
  refine ⟨fun t i z => (f (u t.1 i z)).eval (v t.2),
    fun t y => π (aeval p.gen (Lagrange.basis s v t.2) * w t.1 y), ?_⟩
  intro x y
  have retract (k : K) : π (algebraMap K L k) = k := by
    rw [← mul_one (algebraMap K L k), ← Algebra.smul_def, map_smul, hπ, smul_eq_mul, mul_one]
  rw [← retract (T x y), h, map_sum, Fintype.sum_prod_type]
  refine sum_congr rfl fun r _ => ?_
  let q := ∏ i, f (u r i (x i))
  have deg : q.degree < s.card := by
    apply lt_of_le_of_lt degree_le_natDegree
    have le : q.natDegree ≤ Fintype.card I * (p.dim - 1) := by
      refine (natDegree_prod_le _ _).trans ?_
      calc
        _ ≤ ∑ _i : I, (p.dim - 1) := sum_le_sum fun i _ => Nat.le_sub_one_of_lt (hf _)
        _ = _ := by simp
    simp only [s, card_univ, Fintype.card_fin]
    exact_mod_cast Nat.lt_succ_of_le le
  have eq : (∏ i, u r i (x i)) = aeval p.gen q := by
    unfold q
    rw [map_prod]
    exact prod_congr rfl fun i _ => he _
  rw [eq, Lagrange.eq_interpolate (v.injective.injOn) deg, Lagrange.interpolate_apply,
    map_sum, sum_mul, map_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [map_mul (aeval (R := K) p.gen), aeval_C, mul_assoc, ← Algebra.smul_def, map_smul, smul_eq_mul]
  simp only [q, eval_prod]


/-- Pay for interpolation once for an entire tensor power. The first index
is a word of length n in the original summands, as in the finite block
expansion for powers of wire networks. -/
theorem descend_power {I R B : Type*} [Fintype I] [Fintype R] {A : I → Type*}
    (p : PowerBasis K L)
    (v : Fin (Fintype.card I * (p.dim - 1) + 1) ↪ K)
    (T : ((i : I) → A i) → B → K)
    (u : R → (i : I) → A i → L) (w : R → B → L)
    (h : ∀ x y, algebraMap K L (T x y) = ∑ r, (∏ i, u r i (x i)) * w r y)
    (n : ℕ) :
    ∃ (a : (Fin n → R) × Fin (Fintype.card I * (p.dim - 1) + 1) →
          (i : I) → (Fin n → A i) → K)
      (b : (Fin n → R) × Fin (Fintype.card I * (p.dim - 1) + 1) → (Fin n → B) → K),
      ∀ (x : (i : I) → Fin n → A i) (y : Fin n → B), (∏ j, T (fun i => x i j) (y j)) = ∑ t, (∏ i, a t i (x i)) * b t y := by
  classical
  refine descend (A := fun i => Fin n → A i) (R := Fin n → R) (B := Fin n → B)
    p v (fun x y => ∏ j, T (fun i => x i j) (y j))
    (fun r i z => ∏ j, u (r j) i (z j)) (fun r y => ∏ j, w (r j) (y j)) ?_
  intro x y
  rw [map_prod]
  simp_rw [h]
  rw [Fintype.prod_sum (κ := fun _ : Fin n => R)]
  refine sum_congr rfl fun r _ => ?_
  rw [prod_mul_distrib, prod_comm]

end TensorDescent

