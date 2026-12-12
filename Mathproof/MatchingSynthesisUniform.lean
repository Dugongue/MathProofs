import Mathproof.MatchingSynthesisCut

/-!
# Uniform multiplicative matching bounds for all finite strict orders

A monotone cut prices every crossing entry at the prime field rate.
The half-cut theorem ensures that at least half the entries receive
that price, independently of height, width and matrix dimension.
In characteristic two this gives N⁶ ≤ 54ᵐ on a group of order 2ᵐ.
-/

namespace PrimeMatching

open Finset

private theorem mix {N Q A B m r : ℕ} (hq : 0 < Q) (hr : r ≤ m)
    (h : N * Q ^ m ≤ A ^ m * B ^ r) (hn : N ≤ B ^ (m + r)) :
    N ^ 2 * Q ^ (m + r) ≤ (B * A) ^ (m + r) := by
  have flip : N * Q ^ r ≤ A ^ r * B ^ m := by
    rcases le_total A (B * Q) with small | large
    · apply Nat.le_of_mul_le_mul_right _ (pow_pos hq (m - r))
      rw [mul_assoc N, ← pow_add, Nat.add_sub_of_le hr]
      refine h.trans ?_
      calc
        _ = A ^ r * A ^ (m - r) * B ^ r := by rw [← pow_add, Nat.add_sub_of_le hr]
        _ ≤ A ^ r * (B * Q) ^ (m - r) * B ^ r :=
          Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left small _))
        _ = _ := by
          rw [mul_pow, mul_assoc, mul_right_comm (B ^ (m - r)), ← pow_add,
            Nat.sub_add_cancel hr, mul_assoc]
    · calc
        _ ≤ B ^ (m + r) * Q ^ r := Nat.mul_le_mul_right _ hn
        _ = (B * Q) ^ r * B ^ m := by rw [pow_add, mul_pow, mul_assoc, mul_comm (B ^ m)]
        _ ≤ _ := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left large _)
  calc
    _ = (N * Q ^ m) * (N * Q ^ r) := by rw [pow_two, pow_add]; ac_rfl
    _ ≤ (A ^ m * B ^ r) * (A ^ r * B ^ m) := Nat.mul_le_mul h flip
    _ = _ := by rw [mul_pow, pow_add, pow_add]; ac_rfl

/-- A bound depending only on the field size and number of comparable
pairs, simultaneously for all positive integer parameters s ≤ t. -/
theorem uniform_bound {p : ℕ} [Fact p.Prime] {I U : Type}
    [Fintype I] [DecidableEq I] [Fintype U] (R : I → I → Prop) [DecidableRel R]
    (irr : ∀ i, ¬ R i i) (trans : ∀ i j k, R i j → R j k → R i k)
    (x y z : U → Matrix I I (ZMod p))
    (hx : ∀ u i j, ¬ R i j → x u i j = (1 : Matrix I I (ZMod p)) i j)
    (hy : ∀ u i j, ¬ R i j → y u i j = (1 : Matrix I I (ZMod p)) i j)
    (hz : ∀ u i j, ¬ R i j → z u i j = (1 : Matrix I I (ZMod p)) i j)
    (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w)
    (s t : ℕ) (hs : 0 < s) (hst : s ≤ t) :
    Fintype.card U ^ 6 * ((s * t ^ 2) ^ (p - 1)) ^ Fintype.card (Edge R) ≤
      (p ^ 3 * (∑ j : Fin p, s ^ j.val * t ^ (p - 1 - j.val)) ^ 3) ^
        Fintype.card (Edge R) := by
  obtain ⟨L, hL, mono, half⟩ := half_cut R irr trans
  let d (i j : I) := L i - L j
  let D (e : Edge R) := d e.val.1 e.val.2
  let C := univ.filter fun e : Edge R => D e = 1
  have one (e : Edge R) (he : e ∈ C) : D e = 1 := (mem_filter.mp he).2
  have zero (e : Edge R) (he : e ∈ Cᶜ) : D e = 0 := by
    have hn : D e ≠ 1 := fun h => (mem_compl.mp he) (mem_filter.mpr ⟨mem_univ _, h⟩)
    have := hL e.val.1
    unfold D d at *
    omega
  have mass : (∑ e, D e) = C.card := by
    rw [← sum_add_sum_compl C, sum_congr rfl one, sum_congr rfl zero]
    simp
  have small : Cᶜ.card ≤ C.card := by
    have hc := card_add_card_compl C
    change Fintype.card (Edge R) ≤ 2 * ∑ e, D e at half
    omega
  have weight (i j k : I) (h : R i j) (h' : R j k) : d i j + d j k ≤ d i k := by
    have := mono i j h
    have := mono j k h'
    unfold d
    omega
  let F (u v a : ℕ) := ∑ j : Fin p, u ^ (a * j.val) * v ^ (a * (p - 1 - j.val))
  have est (u v : ℕ) (hu : u ≤ v) :
      Fintype.card U ^ 3 * ((u * v ^ 2) ^ (p - 1)) ^ C.card ≤
        (F u v 1 ^ 3) ^ C.card * (p ^ 3) ^ Cᶜ.card := by
    have h := pattern_bound R trans d weight x y z hx hy hz matching u v hu
    change Fintype.card U ^ 3 * (u * v ^ 2) ^ ((p - 1) * ∑ e, D e) ≤
        (∏ e, F u v (D e)) ^ 3 at h
    have flat : F u v 0 = p := by simp [F]
    have prod : (∏ e, F u v (D e)) = F u v 1 ^ C.card * p ^ Cᶜ.card := by
      rw [← prod_mul_prod_compl C,
        prod_congr rfl (fun e he => congrArg (F u v) (one e he)),
        prod_congr (s₁ := Cᶜ) rfl (fun e he => congrArg (F u v) (zero e he)),
        prod_const, prod_const, flat]
    rw [mass, prod, pow_mul, mul_pow _ _ 3, ← pow_mul (F u v 1), ← pow_mul p,
      mul_comm C.card 3, mul_comm Cᶜ.card 3, pow_mul (F u v 1), pow_mul p] at h
    exact h
  have trivial : Fintype.card U ^ 3 ≤ (p ^ 3) ^ (C.card + Cᶜ.card) := by
    rw [pow_add]
    simpa [F] using est 1 1 le_rfl
  have h := mix (pow_pos (Nat.mul_pos hs (pow_pos (hs.trans_le hst) 2)) (p - 1))
    small (est s t hst) trivial
  rw [← pow_mul (Fintype.card U), card_add_card_compl] at h
  simpa only [F, one_mul] using h

/-- At most 54^(m/6) matching labels on m binary entries of a strict order. -/
theorem binary_bound {I U : Type}
    [Fintype I] [DecidableEq I] [Fintype U] (R : I → I → Prop) [DecidableRel R]
    (irr : ∀ i, ¬ R i i) (trans : ∀ i j k, R i j → R j k → R i k)
    (x y z : U → Matrix I I (ZMod 2))
    (hx : ∀ u i j, ¬ R i j → x u i j = (1 : Matrix I I (ZMod 2)) i j)
    (hy : ∀ u i j, ¬ R i j → y u i j = (1 : Matrix I I (ZMod 2)) i j)
    (hz : ∀ u i j, ¬ R i j → z u i j = (1 : Matrix I I (ZMod 2)) i j)
    (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w)
    : Fintype.card U ^ 6 ≤ 54 ^ Fintype.card (Edge R) := by
  have h := uniform_bound R irr trans x y z hx hy hz matching 1 2 (by decide) (by decide)
  apply Nat.le_of_mul_le_mul_right _ (pow_pos (by decide : 0 < (4 : ℕ)) (Fintype.card (Edge R)))
  rw [← mul_pow]
  have val : (2 ^ 3 * (∑ j : Fin 2, (1 : ℕ) ^ j.val * 2 ^ (2 - 1 - j.val)) ^ 3) = 54 * 4 := by
    rw [Fin.sum_univ_two]
    decide
  rw [val] at h
  exact h

end PrimeMatching

#print axioms PrimeMatching.uniform_bound
#print axioms PrimeMatching.binary_bound
