import Mathproof.Manin72Full.KPSelmerDescent
import Mathproof.Manin72Full.GlueKPStatement

/-! # Step 7 (c): minimal `2`-Selmer group of the quadratic twist ⇒ rank stability

`TwoSelmerMinimal (shortQuadraticTwist W d)` (Stoll-style `2`-Selmer group of the twist has
order `#E^d(K)[2]`) gives `rk E^d(K) = 0` (`KPSelmerDescent`), which is plugged into
`elliptic_rank_stable_of_nonsquare_twist_rank_zero` (`ManinKPTwistRank`).

`KPTwistSelmerMinimal` packages the Koymans–Pagano input in Selmer form and implies
`KoymansPaganoRankStability`. -/

namespace ManinKP.KPSelmer

open WeierstrassCurve WeierstrassCurve.Affine
open scoped WeierstrassCurve.Affine

instance shortQuadraticTwist_isCharNeTwoNF {K : Type*} [Field K] (W : Affine K) (d : K) :
    (shortQuadraticTwist W d).IsCharNeTwoNF :=
  ⟨rfl, rfl⟩

/-- (c) If the twist `E^d` (`d` nonsquare in `K`, square of `t ∈ L`) has minimal `2`-Selmer group,
then `E` is rank-stable in `L/K`. -/
theorem rank_stable_of_twist_twoSelmerMinimal {K L : Type} [Field K] [NumberField K] [Field L]
    [NumberField L] [Algebra K L] [DecidableEq K] [DecidableEq L]
    (W : Affine K) [W.IsElliptic] (h1 : W.a₁ = 0) (h3 : W.a₃ = 0)
    (d : K) (hdns : ¬ IsSquare d) (t : L) (ht2 : t ^ 2 = algebraMap K L d)
    (hd : Module.finrank K L = 2) [(shortQuadraticTwist W d).IsElliptic]
    (hsel : TwoSelmerMinimal (shortQuadraticTwist W d)) :
    Module.finrank ℤ (W⁄K).Point = Module.finrank ℤ (W⁄L).Point := by
  have : Algebra.IsQuadraticExtension K L := { finrank_eq_two' := hd }
  have : FiniteDimensional K L := Module.finite_of_finrank_eq_succ hd
  have : Module.Finite ℤ (W⁄L).Point := ManinKP.mordellWeilNumberField L (W⁄L)
  have : Module.Finite ℤ ((shortQuadraticTwist W d)⁄K).Point :=
    ManinKP.mordellWeilNumberField K ((shortQuadraticTwist W d)⁄K)
  have h0 : Module.finrank ℤ ((shortQuadraticTwist W d)⁄K).Point = 0 :=
    finrank_eq_zero_of_twoSelmerMinimal (shortQuadraticTwist W d) hsel
  exact elliptic_rank_stable_of_nonsquare_twist_rank_zero W h1 h3 d hdns t ht2 hd h0

/-- The Koymans–Pagano input in Selmer form: for every quadratic `L/K` of number fields there is
`E : y² = x³ + a₂x² + a₄x + a₆` over `K` of positive rank and a nonsquare `d ∈ K` that is a square
in `L` whose twist `E^d` has minimal `2`-Selmer group. -/
def KPTwistSelmerMinimal : Prop :=
  ∀ (K L : Type) [Field K] [NumberField K] [Field L] [NumberField L] [Algebra K L]
    [DecidableEq K] [DecidableEq L], Module.finrank K L = 2 →
    ∃ (W : Affine K) (_ : W.IsElliptic), W.a₁ = 0 ∧ W.a₃ = 0 ∧
      0 < Module.finrank ℤ W.Point ∧
      ∃ (d : K) (t : L), ¬ IsSquare d ∧ t ^ 2 = algebraMap K L d ∧
        ∃ (_ : (shortQuadraticTwist W d).IsElliptic), TwoSelmerMinimal (shortQuadraticTwist W d)

theorem koymansPaganoRankStability_of_twistSelmerMinimal (h : KPTwistSelmerMinimal) :
    KoymansPaganoRankStability := by
  intro K L _ _ _ _ _ _ _ hd
  obtain ⟨W, hW, h1, h3, hpos, d, t, hdns, ht2, hE, hsel⟩ := h K L hd
  refine ⟨W, hW, ?_, hpos⟩
  exact (rank_stable_of_twist_twoSelmerMinimal W h1 h3 d hdns t ht2 hd hsel).symm

end ManinKP.KPSelmer

#print axioms ManinKP.KPSelmer.rank_stable_of_twist_twoSelmerMinimal
#print axioms ManinKP.KPSelmer.koymansPaganoRankStability_of_twistSelmerMinimal
