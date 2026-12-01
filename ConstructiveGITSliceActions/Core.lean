import Mathlib.Tactic.Ring

namespace EffectiveGIT

variable {R : Type*} [CommRing R]

def powerSum (h : R) : ℕ → R
  | 0 => 0
  | n + 1 => powerSum h n + h ^ n

theorem determinant_geometric_factor (h : R) (n : ℕ) :
    (h - 1) * powerSum h n = h ^ n - 1 := by
  induction n with
  | zero => simp [powerSum]
  | succ n ih =>
      rw [powerSum, mul_add, ih, pow_succ]
      ring

def determinantResiduals (n : ℕ) : List R → R
  | [] => 0
  | h :: hs =>
      (h - 1) * powerSum h n + h ^ n * determinantResiduals n hs

theorem determinant_product_residual (n : ℕ) (hs : List R) :
    (hs.map (fun h => h ^ n)).prod - 1 = determinantResiduals n hs := by
  induction hs with
  | nil => simp [determinantResiduals]
  | cons h hs ih =>
      simp only [List.map_cons, List.prod_cons, determinantResiduals]
      rw [determinant_geometric_factor, ← ih]
      ring

theorem clear_determinant_certificate
    (hPow difference detSum residual : R)
    (hdet : hPow * difference = detSum)
    (hres : hPow - 1 = residual) :
    detSum - residual * difference = difference := by
  rw [← hdet, ← hres]
  ring

theorem raw_orbit_certificate_identity
    (hPow fx fy c detSum residual tensorSum : R)
    (hdet : hPow * (fx - c) = detSum)
    (hres : hPow - 1 = residual)
    (htensor : fx - fy = tensorSum) :
    tensorSum - (detSum - residual * (fx - c)) = c - fy := by
  rw [clear_determinant_certificate _ _ _ _ hdet hres, ← htensor]
  ring

#print axioms determinant_geometric_factor
#print axioms determinant_product_residual
#print axioms raw_orbit_certificate_identity

end EffectiveGIT
