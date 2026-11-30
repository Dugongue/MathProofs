import Mathlib.Algebra.Group.Basic

theorem segre_relation_character {G : Type*} [CommGroup G]
    (a b d : G) (h : ∀ x : G, x ^ 2 = 1) (s m r : ℕ) :
    (a ^ (4*s)) ^ m * b ^ ((2*s)*(4*s+1)) *
      (a ^ (4*s+2)) ^ r * d ^ ((2*s+1)*(4*s+1)) = d := by
  have evenPow (x : G) (j : ℕ) : x ^ (2*j) = 1 := by rw [pow_mul, h, one_pow]
  have oddPow (x : G) (j : ℕ) : x ^ (2*j+1) = x := by rw [pow_succ, evenPow, one_mul]
  have ha : a ^ (4*s) = 1 := by
    rw [show 4*s = 2*(2*s) by omega]
    exact evenPow a _
  have ha' : a ^ (4*s+2) = 1 := by
    rw [show 4*s+2 = 2*(2*s+1) by omega]
    exact evenPow a _
  have hb : b ^ ((2*s)*(4*s+1)) = 1 := by
    rw [pow_mul, evenPow, one_pow]
  have hd : d ^ ((2*s+1)*(4*s+1)) = d := by
    rw [pow_mul, oddPow, show 4*s+1 = 2*(2*s)+1 by omega, oddPow]
  simp [ha, ha', hb, hd]