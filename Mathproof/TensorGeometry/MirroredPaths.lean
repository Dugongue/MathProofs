import Mathproof.TensorGeometry.BlockPath
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic.Ring

/-!
# Matching a path tensor with its mirror

Take any finite direct sum of paths, with wire dimensions a i and b i.
Pair it with the sum obtained by exchanging the endpoints. In the expanded
n-fold product the blocks are pairs of words (u,v). Their left and right
dimensions are A(u) B(v) and B(u) A(v), where A and B multiply the
respective wire dimensions along a word.

At sites 0, 1/2, 1 the wire and direct sum rules of OpenAI's *Euclidean
geometry in the asymptotic spectrum of tensors* give the midpoint value
P = ∑ i, √(a i * b i). For n mirrored pairs we prove that the optimum
shared-label size lies between P^(2n)/(n+1)^|I| and P^(2n).

The upper estimate compares each block with its geometric mean. For the
lower estimate keep only pairs with the same letter counts. Each such block
attains its geometric mean. Cauchy-Schwarz bounds the cost of this selection.
-/

namespace MirroredPaths

open Finset

variable {I : Type} [Fintype I]

def dim (a : I → ℕ) {n : ℕ} (u : Fin n → I) := ∏ j, a (u j)

def edge (a b : I → ℕ) (n : ℕ) (p : (Fin n → I) × (Fin n → I)) :=
  dim a p.1 * dim b p.2

noncomputable def price (a b : I → ℕ) := ∑ i, Real.sqrt ((a i : ℝ) * b i)

def capacity (a b : I → ℕ) (n : ℕ) :=
  ∑ p, min (edge a b n p) (edge b a n p)

private theorem collisions {W H : Type} [Fintype W] [Fintype H]
    (g : W → H) (w : W → ℝ) (f : W → W → ℝ) (hn : ∀ u v, 0 ≤ f u v)
    (he : ∀ u v, g u = g v → w u * w v = f u v) :
    (∑ u, w u)^2 ≤ (Fintype.card H : ℝ) * ∑ u, ∑ v, f u v := by
  classical
  let S (h : H) := univ.filter fun u => g u = h
  have hh (h : H) : (∑ u ∈ S h, w u)^2 ≤ ∑ u ∈ S h, ∑ v, f u v := by
    rw [sq, sum_mul]
    refine sum_le_sum fun u hu => ?_
    rw [mul_sum]
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg (subset_univ (S h))
      (fun v _ _ => hn u v))
    exact le_of_eq (sum_congr rfl fun v hv =>
      he u v ((mem_filter.mp hu).2.trans (mem_filter.mp hv).2.symm))
  rw [← sum_fiberwise univ g w, ← sum_fiberwise univ g (fun u => ∑ v, f u v)]
  refine le_trans (sq_sum_le_card_mul_sum_sq (s := univ)
    (f := fun h => ∑ u ∈ S h, w u)) ?_
  rw [card_univ]
  exact mul_le_mul_of_nonneg_left (sum_le_sum fun h _ => hh h) (Nat.cast_nonneg _)

variable {n : ℕ}

private def counts [DecidableEq I] (u : Fin n → I) (i : I) : Fin (n+1) :=
  ⟨(univ.filter fun j => u j = i).card, Nat.lt_succ_of_le
    ((card_filter_le _ _).trans (by simp))⟩

private theorem same_dim [DecidableEq I] (a : I → ℕ) (u v : Fin n → I)
    (h : counts u = counts v) : dim a u = dim a v := by
  unfold dim
  rw [← prod_fiberwise' univ u a, ← prod_fiberwise' univ v a]
  refine prod_congr rfl fun i _ => ?_
  rw [prod_const, prod_const]
  exact congrArg (fun k : ℕ => a i ^ k) (congrArg Fin.val (congrFun h i))

private noncomputable def wt (a b : I → ℕ) (u : Fin n → I) :=
  Real.sqrt ((dim a u : ℝ) * dim b u)

private theorem total (a b : I → ℕ) (n : ℕ) :
    (∑ u : Fin n → I, wt a b u) ^ 2 = price a b ^ (2*n) := by
  have h : price a b ^ n = ∑ u : Fin n → I, wt a b u := by
    calc
      _ = ∏ _j : Fin n, ∑ i, Real.sqrt ((a i : ℝ) * b i) := by simp [price]
      _ = _ := by
        rw [Fintype.prod_sum (fun (_ : Fin n) (i : I) => Real.sqrt ((a i : ℝ) * b i))]
        refine sum_congr rfl fun u _ => ?_
        unfold wt dim
        rw [Nat.cast_prod, Nat.cast_prod, ← prod_mul_distrib, Real.sqrt_prod]
        exact fun j _ => mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  rw [← h, ← pow_mul, Nat.mul_comm n 2]

omit [Fintype I] in
private theorem pair_weight (a b : I → ℕ) (u v : Fin n → I) :
    wt a b u * wt a b v =
      Real.sqrt ((edge a b n (u,v) : ℝ) * edge b a n (u,v)) := by
  unfold wt edge
  rw [← Real.sqrt_mul (mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))]
  simp only [Nat.cast_mul]
  congr 1
  ring

theorem mirror_rate (K : Type) [Field K] {I : Type} [Fintype I] (a b : I → ℕ) (n : ℕ) :
    (∀ (U : Type) [Fintype U] [DecidableEq U],
      BlockPath.Extract K (edge a b n) (edge b a n) U →
      Fintype.card U ≤ capacity a b n) ∧
    (∃ (U : Type) (_ : Fintype U) (_ : DecidableEq U),
      BlockPath.Extract K (edge a b n) (edge b a n) U ∧
      Fintype.card U = capacity a b n) ∧
    (capacity a b n : ℝ) ≤ price a b ^ (2*n) ∧
    price a b ^ (2*n) ≤ ((n : ℝ)+1)^Fintype.card I * capacity a b n := by
  classical
  obtain ⟨hu, hl⟩ := BlockPath.exact_subrank K (edge a b n) (edge b a n)
  refine ⟨hu, hl, ?_, ?_⟩
  · rw [← total, sq, sum_mul, capacity, Fintype.sum_prod_type, Nat.cast_sum]
    refine sum_le_sum fun u _ => ?_
    rw [mul_sum, Nat.cast_sum]
    refine sum_le_sum fun v _ => ?_
    rw [pair_weight]
    apply Real.le_sqrt_of_sq_le
    rw [sq]
    exact mul_le_mul (Nat.cast_le.mpr (min_le_left _ _))
      (Nat.cast_le.mpr (min_le_right _ _)) (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  · rw [← total, capacity, Fintype.sum_prod_type, Nat.cast_sum]
    simp only [Nat.cast_sum]
    have hc : ((n : ℝ)+1)^Fintype.card I =
        (Fintype.card (I → Fin (n+1)) : ℝ) := by simp
    rw [hc]
    refine collisions counts (wt a b) _ (fun _ _ => Nat.cast_nonneg _) ?_
    intro u v h
    have eq : edge a b n (u,v) = edge b a n (u,v) := by
      simp only [edge, same_dim a u v h, same_dim b u v h, mul_comm]
    rw [pair_weight, eq, min_self, Real.sqrt_mul_self (Nat.cast_nonneg _)]

end MirroredPaths
