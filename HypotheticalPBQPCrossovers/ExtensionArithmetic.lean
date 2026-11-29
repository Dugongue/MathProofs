import Mathlib.Data.Nat.Factorization.Basic

namespace PBQPCrossovers

/-- A nonsquare in a residue field of degree e becomes a square at degree d precisely
when the relative degree d / gcd(e,d) is even. -/
theorem even_relativeDegree_iff (e d : ℕ) (he : e ≠ 0) (hd : d ≠ 0) :
    2 ∣ d / e.gcd d ↔ e.factorization 2 < d.factorization 2 := by
  have hgd : e.gcd d ∣ d := Nat.gcd_dvd_right e d
  have hg : 0 < e.gcd d := Nat.gcd_pos_of_pos_right _ (Nat.pos_of_ne_zero hd)
  have hq : d / e.gcd d ≠ 0 :=
    (Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hd) hgd) hg).ne'
  rw [Nat.prime_two.dvd_iff_one_le_factorization hq, Nat.factorization_div hgd,
    Finsupp.tsub_apply, Nat.factorization_gcd he hd, Finsupp.inf_apply]
  omega

end PBQPCrossovers

#print axioms PBQPCrossovers.even_relativeDegree_iff
