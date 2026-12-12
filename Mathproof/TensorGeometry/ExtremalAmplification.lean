import Mathproof.TensorGeometry.ExtremalThreeTests
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Field.ZMod

/-!
# Exponential bound for protocols using additive tests

Tensor powers remove the prefactor in the three-site cover bound. The
argument uses integers throughout. The binary specialization recovers
the entropy bound for tricolored sum-free sets. The test theorem allows
arbitrary fields and arbitrary scores at each site.
-/

namespace ThreeTests

open Finset

variable {I U K : Type} [Fintype I] [Fintype U] [Field K]

private theorem layer_estimate (I : Type) [Fintype I] [DecidableEq I] :
    (layer I 0).card * 2 ^ (Fintype.card I - Fintype.card I / 3) ≤ 3 ^ Fintype.card I := by
  let n := Fintype.card I
  have total : (∑ s : Finset I, 2 ^ (n - s.card)) = (3 : ℕ) ^ n := by
    simpa [n, Finset.card_compl] using
      (Fintype.prod_add (fun _ : I => (1 : ℕ)) (fun _ => 2)).symm
  calc
    _ = ∑ _s ∈ layer I 0, 2 ^ (n - n / 3) := by simp [n]
    _ ≤ ∑ s ∈ layer I 0, 2 ^ (n - s.card) := by
      refine Finset.sum_le_sum fun s hs => Nat.pow_le_pow_right (by decide) ?_
      have h : 3 * s.card + 0 ≤ n := (mem_filter.mp hs).2
      omega
    _ ≤ ∑ s : Finset I, 2 ^ (n - s.card) := Finset.sum_le_sum_of_subset (subset_univ _)
    _ = _ := total

private theorem rough (a b c : U → I → K)
    (live : ∀ u i, a u i + b u i + c u i ≠ 0)
    (kill : ∀ u v w, ¬ (u = v ∧ v = w) → ∃ i, a u i + b v i + c w i = 0) :
    Fintype.card U ^ 3 * 4 ^ Fintype.card I ≤ 27 * 27 ^ Fintype.card I := by
  classical
  let n := Fintype.card I
  have mono (j : ℕ) : (layer I j).card ≤ (layer I 0).card := by
    refine card_le_card fun s hs => mem_filter.mpr ⟨mem_univ _, ?_⟩
    have h : 3 * s.card + j ≤ n := (mem_filter.mp hs).2
    change 3 * s.card + 0 ≤ n
    omega
  have base : Fintype.card U ≤ 3 * (layer I 0).card := by
    have h := shifted_bound a b c live kill
    have h1 := mono 1
    have h2 := mono 2
    omega
  have wt : Fintype.card U * 2 ^ (n - n / 3) ≤ 3 * 3 ^ n :=
    (Nat.mul_le_mul_right _ base).trans (by
      rw [mul_assoc]
      exact Nat.mul_le_mul_left _ (layer_estimate I))
  have cubed := Nat.pow_le_pow_left wt 3
  rw [mul_pow, ← pow_mul, mul_pow, ← pow_mul, mul_comm n 3, pow_mul 3 3 n] at cubed
  refine le_trans (Nat.mul_le_mul_left _ ?_) cubed
  change (2 ^ 2) ^ n ≤ 2 ^ ((n - n / 3) * 3)
  rw [← pow_mul]
  exact Nat.pow_le_pow_right (by decide) (by omega)

/-- Integer tensor-power trick, including an arbitrary constant loss. -/
theorem remove_constant {a b c : ℕ} (hb : 0 < b)
    (h : ∀ m : ℕ, a ^ m ≤ c * b ^ m) : a ≤ b := by
  by_contra! ha
  have grow (m : ℕ) : (m + 1) * b ^ m ≤ a ^ (m + 1) := by
    induction m with
    | zero => simpa using (show 1 ≤ a by omega)
    | succ m ih =>
      calc
        _ = (m + 1) * b ^ m * b + b ^ (m + 1) := by
          rw [add_mul, one_mul, pow_succ b m, mul_assoc]
        _ ≤ a ^ (m + 1) * b + a ^ (m + 1) :=
          Nat.add_le_add (Nat.mul_le_mul_right b ih) (Nat.pow_le_pow_left ha.le _)
        _ = a ^ (m + 1) * (b + 1) := by rw [mul_add, mul_one]
        _ ≤ a ^ (m + 1) * a := Nat.mul_le_mul_left _ ha
        _ = _ := (pow_succ _ _).symm
  have impossible := (grow (c * b)).trans (h (c * b + 1))
  rw [pow_succ b (c * b), mul_comm (b ^ (c * b)), ← mul_assoc] at impossible
  exact Nat.not_succ_le_self _ (Nat.le_of_mul_le_mul_right impossible (pow_pos hb _))

/-- With N labels and n coordinates, any three-site additive equality
test over a field satisfies 4^n N^3 ≤ 27^n. -/
theorem exponential_bound (a b c : U → I → K)
    (live : ∀ u i, a u i + b u i + c u i ≠ 0)
    (kill : ∀ u v w, ¬ (u = v ∧ v = w) → ∃ i, a u i + b v i + c w i = 0) :
    Fintype.card U ^ 3 * 4 ^ Fintype.card I ≤ 27 ^ Fintype.card I := by
  classical
  refine remove_constant (c := 27) (pow_pos (by decide) _) fun m => ?_
  let lift (f : U → I → K) (x : Fin m → U) (i : I × Fin m) := f (x i.2) i.1
  have kill' (x y z : Fin m → U) (h : ¬ (x = y ∧ y = z)) :
      ∃ i, lift a x i + lift b y i + lift c z i = 0 := by
    have ne : ¬ ∀ j, x j = y j ∧ y j = z j :=
      fun he => h ⟨funext fun j => (he j).1, funext fun j => (he j).2⟩
    obtain ⟨j, hj⟩ := not_forall.mp ne
    obtain ⟨i, hi⟩ := kill _ _ _ hj
    exact ⟨(i, j), hi⟩
  have hm := rough (lift a) (lift b) (lift c) (fun x i => live _ _) kill'
  rw [Fintype.card_fun, Fintype.card_prod, Fintype.card_fin, ← pow_mul, mul_comm m 3] at hm
  rwa [mul_pow, ← pow_mul, ← pow_mul, ← pow_mul]

/-- The binary tricolored sum-free bound, in division-free form. -/
theorem binary_matching (a b c : U → I → ZMod 2)
    (matching : ∀ u v w, (∀ i, a u i + b v i + c w i = 0) ↔ u = v ∧ v = w) :
    Fintype.card U ^ 3 * 4 ^ Fintype.card I ≤ 27 ^ Fintype.card I := by
  have test : ∀ x : ZMod 2, x ≠ 0 → x + 1 = 0 := by decide
  refine exponential_bound a b (fun u i => c u i + 1) ?_ ?_
  · intro u i
    rw [← add_assoc, (matching u u u).mpr ⟨rfl, rfl⟩ i, zero_add]
    exact one_ne_zero
  · intro u v w h
    obtain ⟨i, hi⟩ := not_forall.mp (fun e => h ((matching u v w).mp e))
    exact ⟨i, by rw [← add_assoc]; exact test _ hi⟩

end ThreeTests

#print axioms ThreeTests.exponential_bound
#print axioms ThreeTests.binary_matching
