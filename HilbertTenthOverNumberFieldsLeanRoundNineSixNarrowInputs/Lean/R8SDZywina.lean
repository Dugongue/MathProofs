import Mathproof.Manin72Full.Manin72Discharged
import Mathproof.Manin72Full.ZywinaPhiHatIneq
import Mathproof.Manin72Full.DischargePrimeAP3Final
import Mathproof.Manin72Full.Kai.ArcsDischarged
import Mathproof.Manin72Full.Kai.BoxPNTFinal
import Mathproof.Manin72Full.Kai.HeckeBridgeCoeff
import Mathproof.Manin72Full.Kai.GrossenPNTFinal
import Mathproof.Manin72Full.Kai.GrossenCardsFinal

/-!
# Spike: Zywina's rank-one / rank-stability theorem is
already proved, unconditionally, inside Manin72Full

The Manin 7.2 tree composes Zywina (arXiv 2505.16960) Thm 1.5 from Kai's prime-AP3 theorem
and six classical inputs, all proved (`Manin72Discharged`). This file only re-composes the
existing proved pieces so that the rank statements themselves are available as theorems:

* `zywinaTheorem15_proved : ManinKP.ZywinaTheorem15` — over every number field `K` and nonsquare
  `D`, on the prime-triple region, `rk E_{a,b,1}(K) = 1` and `rk E_{a,b,D}(K) = 0`;
* `koymansPaganoRankStability_proved : ManinKP.KoymansPaganoRankStability` — for every quadratic
  `L/K` there is an elliptic `E/K` with `rk E(L) = rk E(K) > 0`;
* `exists_rank_one` — for every number field `K` and nonsquare `D` there are `a, b` with
  `rk E_{a,b,1}(K) = 1` and `rk E_{a,b,D}(K) = 0`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8SD

open NumberField

theorem primeAP3_proved : ManinKP.PrimeAP3NumberField :=
  ManinKP.PrimeAP3.primeAP3NumberField_of_kai
    (ManinKP.Kai.kaiCor92U2_of_boxPNTError (ManinKP.Kai.boxPNTError_of_hecke
      (ManinKP.Kai.heckePrimeSumError_of_grossenPNT'
        (ManinKP.Kai.grossenPNT_of_cards' ManinKP.Kai.grossenCards))))

theorem zywinaSelmerCounts_proved : ManinKP.ZywinaFinal.ZywinaSelmerCounts :=
  ManinKP.ZywinaPhiHatIneq.selmerCounts_of_regionData
    ManinKP.DischargeCasselsTau.casselsSelmerRatio_proved
    ManinKP.DischargeReciprocity.quadraticReciprocityK_proved
    (ManinKP.ZywinaRegion.zywinaRegionData ManinKP.DischargeRayClassTau.rayClassPrimes_proved
      ManinKP.DischargeReciprocity.quadraticReciprocityK_proved
      ManinKP.DischargeDyadic.dyadicSquareClassCount_proved
      ManinKP.DischargeWeakApprox.weakApproxSquareClasses_proved
      ManinKP.multiquadraticFrobenius_proved)

theorem zywinaTheorem15_proved : ManinKP.ZywinaTheorem15 :=
  ManinKP.zywinaTheorem15_of_twoDescentCounts
    (ManinKP.ZywinaFinal.twoDescentCounts_of_selmerCounts zywinaSelmerCounts_proved)

theorem koymansPaganoRankStability_proved : ManinKP.KoymansPaganoRankStability :=
  ManinKP.koymansPaganoRankStability_of_theorem15 primeAP3_proved zywinaTheorem15_proved

/-- Rank exactly one over every number field (Zywina Thm 1.5 on a Kai prime triple). -/
theorem exists_rank_one (K : Type) [Field K] [NumberField K] [DecidableEq K] (D : K)
    (hD : ¬ IsSquare D) :
    ∃ a b : K, Module.finrank ℤ (ManinKP.zywinaCurve a b 1).toAffine.Point = 1 ∧
      Module.finrank ℤ (ManinKP.zywinaCurve a b D).toAffine.Point = 0 := by
  obtain ⟨S, a₀, b₀, N, h⟩ := zywinaTheorem15_proved K D hD
  obtain ⟨a, b, -, -, hball, hreal, hP⟩ := primeAP3_proved K S a₀ b₀ N (1 / 2) (by norm_num)
  exact ⟨a, b, h a b hP hball (fun w hw =>
    ManinKP.real_order_of_ratio_near_half (hreal w hw).1 (hreal w hw).2)⟩

end R8SD
end H10NumberFields

#print axioms H10NumberFields.R8SD.koymansPaganoRankStability_proved
#print axioms H10NumberFields.R8SD.exists_rank_one
