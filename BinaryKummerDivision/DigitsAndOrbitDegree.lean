import Mathlib.Tactic
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.GroupTheory.Index

namespace BinaryKummer

theorem shortest_clock (f b k : ℕ) (h : (f : ℤ) - b = k) :
    k ≤ f+b ∧ (f+b = k ↔ b = 0) := by omega

/-- At equal length the control evaluation in an infinite cyclic subgroup
uniquely determines every digit, including the padded zeros. -/
theorem control_digits {G : Type*} [AddCommMonoid G] {P : G}
    (hp : Function.Injective (fun n : ℕ => n • P))
    {r : ℕ} (hr : 1 < r) {xs ys : List ℕ} (hl : xs.length = ys.length)
    (hx : ∀ d ∈ xs, d < r) (hy : ∀ d ∈ ys, d < r)
    (h : Nat.ofDigits r xs • P = Nat.ofDigits r ys • P) : xs = ys :=
  Nat.ofDigits_inj_of_len_eq hr hl hx hy (hp h)

/-- Equivariant projection gives divisibility of the orbit sizes; the actions
can be correlated and the acting group can be infinite. -/
theorem projected_orbit_dvd {G X Y : Type*} [Group G] [MulAction G X] [MulAction G Y]
    (f : X → Y) (hf : ∀ (g : G) (x : X), f (g • x) = g • f x) (x : X) :
    (MulAction.orbit G (f x)).ncard ∣ (MulAction.orbit G x).ncard := by
  rw [← MulAction.index_stabilizer, ← MulAction.index_stabilizer]
  apply Subgroup.index_dvd_of_le
  intro g hg
  change g • x = x at hg
  change g • f x = f x
  rw [← hf, hg]

theorem composite_orbit_degree (m d : ℕ) (hm : m ≠ 0) (hd : 0 < d)
    (hupper : d ≤ m^2)
    (hprime : ∀ p : ℕ, p.Prime → p^(2 * m.factorization p) ∣ d) : d = m^2 := by
  apply Nat.le_antisymm hupper
  apply Nat.le_of_dvd hd
  apply (Nat.factorization_le_iff_dvd (pow_ne_zero _ hm) hd.ne').mp
  intro p
  by_cases hp : p.Prime
  · have h := (hp.pow_dvd_iff_le_factorization hd.ne').mp (hprime p hp)
    simpa [Nat.factorization_pow] using h
  · simp [Nat.factorization_eq_zero_of_not_prime _ hp]

end BinaryKummer
