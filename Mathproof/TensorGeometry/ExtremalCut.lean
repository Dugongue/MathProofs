import Mathproof.TensorGeometry.ExtremalUnitriangular
import Mathlib.Data.Fintype.Fin

/-!
# A uniform matching bound for binary upper unitriangular matrices

Place the first half of the indices at zero and the second half at one.
At least half the strict upper entries cross this cut. The three-site
bound charges each crossing slot the binary matching price. Pairing the
remaining slots with crossing slots yields the integer bound N⁶ ≤ 54^m,
where m is the number of strict upper entries. The full group has 2^m
elements. The saving is uniform as the matrix dimension grows.
-/

namespace UpperMatching

open Finset

variable {U : Type} [Fintype U] {n : ℕ}

private def cut (i : Fin n) : ℕ := if i.val < n / 2 then 0 else 1

private def crossing (n : ℕ) : Finset (Slot (Fin n)) :=
  univ.filter fun e => e.val.1.val < n / 2 ∧ n / 2 ≤ e.val.2.val

private theorem crossing_size (n : ℕ) :
    (crossing n).card = n / 2 * (n - n / 2) := by
  let A := univ.filter fun i : Fin n => i.val < n / 2
  have size : A.card = n / 2 := by
    rw [show A = univ.filter (fun i : Fin n => i.val < n / 2) from rfl,
      Fin.card_filter_val_lt, min_eq_right (by omega)]
  have eq : (crossing n).card = (A ×ˢ Aᶜ).card := by
    refine Finset.card_bij (fun e _ => e.val) ?_ ?_ ?_
    · intro e he
      simpa [A, crossing] using he
    · exact fun _ _ _ _ h => Subtype.ext h
    · rintro ⟨i, j⟩ h
      simp [A] at h
      have lt : i < j := show i.val < j.val from lt_of_lt_of_le h.1 h.2
      exact ⟨⟨(i, j), lt⟩, mem_filter.mpr ⟨mem_univ _, h⟩, rfl⟩
  rw [eq, card_product, card_compl, size, Fintype.card_fin]

private theorem slots (n : ℕ) :
    (crossing n).card + (crossing n)ᶜ.card = n.choose 2 := by
  rw [card_add_card_compl, Fintype.card_subtype, Fintype.card_product_filter_lt, Fintype.card_fin]

private theorem balanced (n : ℕ) : (crossing n)ᶜ.card ≤ (crossing n).card := by
  have h := slots n
  rw [Nat.choose_two_right] at h
  have le : n * (n - 1) ≤ 4 * (crossing n).card := by
    rw [crossing_size]
    calc
      _ ≤ (2 * (n - n / 2)) * (2 * (n / 2)) := Nat.mul_le_mul (by omega) (by omega)
      _ = (2 * 2) * (n / 2 * (n - n / 2)) := by ac_rfl
  omega

private theorem combine {N m r : ℕ} (h : N ^ 3 * 4 ^ m ≤ (3 ^ m * 2 ^ r) ^ 3)
    (hr : r ≤ m) : N ^ 6 ≤ 54 ^ (m + r) := by
  have h2 := Nat.pow_le_pow_left h 2
  rw [mul_pow (N ^ 3) (4 ^ m) 2, ← pow_mul N, ← pow_mul (3 ^ m * 2 ^ r),
    mul_pow (3 ^ m) (2 ^ r), ← pow_mul 3, ← pow_mul 2, mul_comm m (3 * 2),
    mul_comm r (3 * 2), pow_mul 3, pow_mul 2] at h2
  apply Nat.le_of_mul_le_mul_right _ (show 0 < (4 ^ m) ^ 2 from pow_pos (pow_pos (by decide) _) _)
  refine h2.trans ?_
  calc
    (3 ^ (3 * 2)) ^ m * (2 ^ (3 * 2)) ^ r =
        729 ^ (m - r) * (729 * 64) ^ r := by
          rw [mul_pow, ← mul_assoc, ← pow_add, Nat.sub_add_cancel hr]
          rfl
    _ ≤ (54 * 16) ^ (m - r) * ((54 * 16) * 54) ^ r :=
      Nat.mul_le_mul (Nat.pow_le_pow_left (by decide) _) (Nat.pow_le_pow_left (by decide) _)
    _ = 54 ^ (m + r) * (4 ^ m) ^ 2 := by
      rw [mul_pow (54 * 16) 54, ← mul_assoc, ← pow_add, Nat.sub_add_cancel hr, mul_pow,
        pow_add, ← pow_mul 4, mul_comm m 2, pow_mul 4]
      change 54 ^ m * 16 ^ m * 54 ^ r = 54 ^ m * 54 ^ r * 16 ^ m
      ac_rfl

/-- The cut-specific bound, retaining the exact number of crossing entries. -/
theorem cut_bound (x y z : U → Matrix (Fin n) (Fin n) (ZMod 2))
    (hx : ∀ u, UnitUpper (x u)) (hy : ∀ u, UnitUpper (y u)) (hz : ∀ u, UnitUpper (z u))
    (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w) :
    Fintype.card U ^ 3 * 4 ^ (n / 2 * (n - n / 2)) ≤
      (3 ^ (n / 2 * (n - n / 2)) * 2 ^ (n.choose 2 - n / 2 * (n - n / 2))) ^ 3 := by
  have ht : Monotone (cut (n := n)) := by
    intro i j h
    unfold cut
    split_ifs <;> omega
  have one (e : Slot (Fin n)) (he : e ∈ crossing n) : distance cut e = 1 := by
    obtain ⟨h1, h2⟩ := (mem_filter.mp he).2
    simp [distance, cut, h1, not_lt_of_ge h2]
  have zero (e : Slot (Fin n)) (he : e ∈ (crossing n)ᶜ) : distance cut e = 0 := by
    have k := Finset.mem_compl.mp he
    simp only [crossing, mem_filter, mem_univ, true_and] at k
    unfold distance cut
    split_ifs <;> omega
  have mass : (∑ e : Slot (Fin n), distance cut e) = (crossing n).card := by
    rw [← sum_add_sum_compl (crossing n), sum_congr rfl one, sum_congr rfl zero]
    simp
  have value : (∏ e : Slot (Fin n), (1 ^ distance cut e + 2 ^ distance cut e)) =
      3 ^ (crossing n).card * 2 ^ (crossing n)ᶜ.card := by
    rw [← prod_mul_prod_compl (crossing n)]
    congr 1
    · rw [prod_congr rfl (show ∀ e ∈ crossing n, 1 ^ distance cut e + 2 ^ distance cut e = 3
        from fun e he => by rw [one e he]; decide)]
      exact prod_const _
    · rw [prod_congr rfl (show ∀ e ∈ (crossing n)ᶜ, 1 ^ distance cut e + 2 ^ distance cut e = 2
        from fun e he => by rw [zero e he]; decide)]
      exact prod_const _
  have h := potential_bound cut ht x y z hx hy hz matching 1 2 (by decide)
  rw [mass, value] at h
  rw [← crossing_size, ← slots, Nat.add_sub_cancel_left]
  exact h

/-- Uniform exponential saving over all matrix dimensions. -/
theorem uniform_bound (x y z : U → Matrix (Fin n) (Fin n) (ZMod 2))
    (hx : ∀ u, UnitUpper (x u)) (hy : ∀ u, UnitUpper (y u)) (hz : ∀ u, UnitUpper (z u))
    (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w) :
    Fintype.card U ^ 6 ≤ 54 ^ n.choose 2 := by
  have h := cut_bound x y z hx hy hz matching
  rw [← crossing_size, ← slots, Nat.add_sub_cancel_left] at h
  rw [← slots]
  exact combine h (balanced n)

end UpperMatching

#print axioms UpperMatching.cut_bound
#print axioms UpperMatching.uniform_bound
