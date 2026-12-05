import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Data.Nat.Prime.Basic

namespace BoundedDegreePoints

/-- Two finite scalar towers with prime degree on one branch force that degree
on the other upper branch when its lower degree is coprime to the prime. -/
theorem upperDegreeEqPrime {p d e f : ℕ} (hp : p.Prime)
    (hd : ¬ p ∣ d) (he : e ≠ 0) (hle : e ≤ p) (htower : d * e = p * f) :
    e = p := by
  have hprod : p ∣ d * e := htower.symm ▸ dvd_mul_right p f
  have hdiv : p ∣ e := (hp.dvd_mul.mp hprod).resolve_left hd
  exact Nat.le_antisymm hle (Nat.le_of_dvd (Nat.pos_of_ne_zero he) hdiv)

/-- The numerical compositum argument in the proof of norm compression. -/
theorem compositumDegree
    (F K E L : Type*) [Field F] [Field K] [Field E] [Field L]
    [Algebra F K] [Algebra F E] [Algebra F L] [Algebra K L] [Algebra E L]
    [IsScalarTower F K L] [IsScalarTower F E L]
    (hp : (Module.finrank F E).Prime)
    (hsmall : Module.finrank F K < Module.finrank F E)
    (hK : Module.finrank F K ≠ 0)
    (hL : Module.finrank K L ≠ 0)
    (hbound : Module.finrank K L ≤ Module.finrank F E) :
    Module.finrank K L = Module.finrank F E := by
  have hnd : ¬ Module.finrank F E ∣ Module.finrank F K :=
    fun h => (not_le_of_gt hsmall) (Nat.le_of_dvd (Nat.pos_of_ne_zero hK) h)
  exact upperDegreeEqPrime hp hnd hL hbound
    ((Module.finrank_mul_finrank F K L).trans (Module.finrank_mul_finrank F E L).symm)

#print axioms upperDegreeEqPrime
#print axioms compositumDegree

end BoundedDegreePoints
