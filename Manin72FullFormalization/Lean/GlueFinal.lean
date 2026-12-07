import Mathproof.Manin72Full.GlueAssembly
import Mathproof.Manin72Full.GlueMordellWeil
import Mathproof.Manin72Full.PoonenSet
import Mathproof.Manin72Full.ApproxPoonen

/-! # Manin's Conjecture 7.2: final assembly

`PoonenSet` and `ApproxPoonen` discharge `PoonenSetProperties`; Mordell–Weil is proved (Stoll). What remains as
explicit hypotheses: `TotallyRealIntegerSystems` (the totally real base case) and `KoymansPaganoRankStability`. -/

namespace ManinKP

open WeierstrassCurve WeierstrassCurve.Affine
open scoped WeierstrassCurve.Affine

theorem tCoord_eq_ellipticT {F : Type*} [Field F] {V : WeierstrassCurve.Affine F}
    (P : V.Point) : Approx.tCoord P = ellipticT P := by
  cases P <;> rfl

theorem approxPoonenSet_eq_poonenSet {K : Type*} [Field K] (W : WeierstrassCurve.Affine K)
    (L : Type*) [Field L] [Algebra K L] [DecidableEq L] (N : ℕ) :
    approxPoonenSet W L N = poonenSet W L N := by
  ext s
  simp only [approxPoonenSet, poonenSet, Set.mem_setOf_eq, tCoord_eq_ellipticT]

/-- `PoonenSet` + `ApproxPoonen`: the Poonen set of rank-stable data has the three properties. -/
theorem poonenSetProperties : PoonenSetProperties := by
  intro K L _ _ _ _ _ _ _ _ _ _ D
  have := D.elliptic
  refine ⟨poonenSet D.W.toAffine L D.N, fractionSystem_poonenSet _ _,
    poonenSet_subset_range _ _ D.nsmul_mem, ?_⟩
  rw [← approxPoonenSet_eq_poonenSet]
  exact coprimeFractionApproximation_of_nonTorsion D.W.toAffine ⟨D.a₁, D.a₂, D.a₃⟩
    (short_disc_ne_zero D.W D.a₁ D.a₂ D.a₃) D.a₄_int D.a₆_int D.N D.N_pos D.P D.P_nontorsion

/-- `QuadraticCoprimeFractionSystems` from rank stability alone (Mordell–Weil proved). -/
theorem quadraticCoprimeFractionSystems_of_rankStability (hKP : KoymansPaganoRankStability) :
    QuadraticCoprimeFractionSystems :=
  quadraticCoprimeFractionSystems_of_rankStability_of_poonen mordellWeilNumberField hKP
    poonenSetProperties

/-- **Manin's Conjecture 7.2**, modulo the totally real base case and rank stability:
every nonzero integral bilinear map has undecidable solvability. -/
theorem manin72_of_real (hreal : TotallyRealIntegerSystems) (hKP : KoymansPaganoRankStability) :
    ∀ {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)), B ≠ 0 →
      ¬ ComputablePred (ManinBilinear.rawSat B) :=
  fun B hB => manin_bilinear_of_real_and_coprimeFractionSystems B hB hreal
    (quadraticCoprimeFractionSystems_of_rankStability hKP)

end ManinKP

#print axioms ManinKP.poonenSetProperties
#print axioms ManinKP.quadraticCoprimeFractionSystems_of_rankStability
#print axioms ManinKP.manin72_of_real
