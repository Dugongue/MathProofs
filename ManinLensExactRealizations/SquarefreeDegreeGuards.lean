import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace SquarefreeDegreeGuards

private theorem nat_anchor_dvd {a u t z : ℕ} (ha : Squarefree a)
    (hut : u * t = a ^ 2) (htz : t ^ 2 = u * z) : u ∣ a := by
  have hutNonzero : u * t ≠ 0 := by
    rw [hut]
    exact pow_ne_zero 2 ha.ne_zero
  have hu : u ≠ 0 := left_ne_zero_of_mul hutNonzero
  have ht : t ≠ 0 := right_ne_zero_of_mul hutNonzero
  have huzNonzero : u * z ≠ 0 := by
    rw [← htz]
    exact pow_ne_zero 2 ht
  have hz : z ≠ 0 := right_ne_zero_of_mul huzNonzero
  apply (Nat.factorization_le_iff_dvd hu ha.ne_zero).mp
  rw [Finsupp.le_def]
  intro p
  have hfirst :=
    congrArg (fun n : ℕ => n.factorization p) hut
  have hsecond :=
    congrArg (fun n : ℕ => n.factorization p) htz
  simp only [pow_two, Nat.factorization_mul hu ht,
    Nat.factorization_mul ha.ne_zero ha.ne_zero, Finsupp.add_apply] at hfirst
  simp only [pow_two, Nat.factorization_mul ht ht,
    Nat.factorization_mul hu hz, Finsupp.add_apply] at hsecond
  have ha' := ha.natFactorization_le_one p
  omega

/-- At a squarefree degree the anchor divides the degree and every guarded coordinate. -/
theorem anchor_descent {a u t z x w : ℤ} (ha : Squarefree a)
    (hut : u * t = a ^ 2) (htz : t ^ 2 = u * z)
    (hxw : x ^ 2 = u * w) : u ∣ a ∧ u ∣ x := by
  have hnat : u.natAbs ∣ a.natAbs := nat_anchor_dvd
    (Int.squarefree_natAbs.mpr ha)
    (by simpa only [Int.natAbs_mul, Int.natAbs_pow] using congrArg Int.natAbs hut)
    (by simpa only [Int.natAbs_mul, Int.natAbs_pow] using congrArg Int.natAbs htz)
  have hdiv : u ∣ a := Int.natAbs_dvd_natAbs.mp hnat
  have hu : Squarefree u.natAbs := (Int.squarefree_natAbs.mpr ha).squarefree_of_dvd hnat
  have hpower : u.natAbs ∣ x.natAbs ^ 2 :=
    ⟨w.natAbs, by simpa only [Int.natAbs_mul, Int.natAbs_pow] using congrArg Int.natAbs hxw⟩
  have hxNat : u.natAbs ∣ x.natAbs :=
    (hu.dvd_pow_iff_dvd (by decide : (2 : ℕ) ≠ 0)).mp hpower
  exact ⟨hdiv, Int.natAbs_dvd_natAbs.mp hxNat⟩
/-- The second degree gadget has no solution at a squarefree degree. -/
theorem nonsquarefree_obstruction {b x z r w₁ w₂ w₃ w₄ : ℤ}
    (hbz : b * z = x ^ 2) (hxr : x * r = b ^ 2)
    (hbound : b ^ 2 = 2 * x ^ 2 + w₁ ^ 2 + w₂ ^ 2 + w₃ ^ 2 + w₄ ^ 2) :
    ¬ Squarefree b := by
  intro hb
  have hbNat : Squarefree b.natAbs := Int.squarefree_natAbs.mpr hb
  have hpower : b.natAbs ∣ x.natAbs ^ 2 :=
    ⟨z.natAbs, by simpa only [Int.natAbs_mul, Int.natAbs_pow] using congrArg Int.natAbs hbz.symm⟩
  have hdivNat : b.natAbs ∣ x.natAbs :=
    (hbNat.dvd_pow_iff_dvd (by decide : (2 : ℕ) ≠ 0)).mp hpower
  have hdiv : b ∣ x := Int.natAbs_dvd_natAbs.mp hdivNat
  have hx : x ≠ 0 := by
    intro hx
    have heq : b ^ 2 = 0 := by simpa only [hx, zero_mul] using hxr.symm
    exact hb.ne_zero (eq_zero_of_pow_eq_zero heq)
  have hleNat : b.natAbs ≤ x.natAbs := Int.natAbs_le_of_dvd_ne_zero hdiv hx
  have hleInt : (b.natAbs : ℤ) ≤ (x.natAbs : ℤ) := by
    exact_mod_cast hleNat
  have hle : |b| ≤ |x| := by
    simpa only [Int.natCast_natAbs] using hleInt
  have hlt : x ^ 2 < b ^ 2 := by
    nlinarith [sq_pos_of_ne_zero hx, sq_nonneg w₁, sq_nonneg w₂, sq_nonneg w₃, sq_nonneg w₄]
  exact (not_lt_of_ge hle) (sq_lt_sq.mp hlt)

end SquarefreeDegreeGuards

#print axioms SquarefreeDegreeGuards.anchor_descent
#print axioms SquarefreeDegreeGuards.nonsquarefree_obstruction