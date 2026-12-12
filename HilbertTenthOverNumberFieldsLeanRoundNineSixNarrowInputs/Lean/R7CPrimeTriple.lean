import Mathproof.Manin72Full.DischargePrimeAP3StrongCore
import Mathproof.Manin72Full.DischargePrimeAP3SieveCheck
import Mathproof.Manin72Full.Kai.ArcsDischarged
import Mathproof.Manin72Full.Kai.BoxPNTFinal
import Mathproof.Manin72Full.Kai.HeckeBridgeCoeff
import Mathproof.Manin72Full.Kai.GrossenPNTFinal
import Mathproof.Manin72Full.Kai.GrossenCardsFinal

/-!
# the prime-triple input of §A.1, proved

arXiv 2612.08971 §A.1 (l.1800–1810), "The final twist": the prime-triple theorem
[ABHS26, Prop. 3.1] (Alpöge–Bhargava–Ho–Shnidman, arXiv 2501.18774v1 p. 6, Invent. Math. 243
(2026)) is applied with `F = M`, `I = O_M`, `β = 2r` and residues `(u, u⁴, u)` mod `C`:

  prime elements `π₁, π₂, π₃ = π₁ + 2rπ₂` with `πᵢ ≡ uᵢ (mod C)`.

ABHS prove Prop. 3.1 by the circle method (Vinogradov, van der Corput, Mitsui 1960) and remark that
it also follows from Kai, arXiv 2306.16983, Thm. 13.1. Our Manin72Full stack already proves the
needed circle-method statement **unconditionally**:

* `ManinKP.Kai.grossenCards` (proved) → `GrossenPNT` → `HeckePrimeSumError` → `BoxPNTError` →
  `ManinKP.PrimeAP3.KaiCor92U2` (Kai, Cor. 9.2 with `s = 1`), all proved;
* `ManinKP.PrimeAP3.circleMethodCoreStrong_of_kai` + `cramerTripleLower_proved` give
  `CircleMethodCoreStrong`: `x, y, x + 2y` prime relative to ideals `I₀, I₁, I₂`, in prescribed
  classes, with pairwise distinct prime factors outside any finite set.

`prime_triple` below specialises it to `I = (⊤, (r), ⊤)`, so that `y = rπ₂` and
`x + 2y = π₁ + 2rπ₂`. The hypothesis `r ∣ C^k` (every prime of `r` divides `C`) is what BB26
arrange: `C` is divisible by every prime below `6rp` and `r` is replaced by `C³r`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7C

open NumberField ManinKP.PrimeAP3

/-- Kai, Cor. 9.2 (`s = 1`), from the proved Grössencharacter cards (Manin72Full). -/
theorem kaiCor92U2_proved : KaiCor92U2 :=
  ManinKP.Kai.kaiCor92U2_of_boxPNTError (ManinKP.Kai.boxPNTError_of_hecke
    (ManinKP.Kai.heckePrimeSumError_of_grossenPNT'
      (ManinKP.Kai.grossenPNT_of_cards' ManinKP.Kai.grossenCards)))

/-- The strong circle-method core for `x, y, x + 2y`, unconditionally. -/
theorem circleMethodCoreStrong_proved : CircleMethodCoreStrong :=
  circleMethodCoreStrong_of_kai kaiCor92U2_proved cramerTripleLower_proved

variable {M : Type} [Field M] [NumberField M]

theorem span_ne_bot {x : 𝓞 M} (hx : x ≠ 0) : Ideal.span ({x} : Set (𝓞 M)) ≠ ⊥ := by
  rwa [Ne, Ideal.span_singleton_eq_bot]

theorem ne_zero_of_span_eq {x : 𝓞 M} {P : Ideal (𝓞 M)} (h : Ideal.span {x} = P) (hP : P ≠ ⊥) :
    x ≠ 0 := by
  rintro rfl; apply hP; rw [← h, Ideal.span_singleton_eq_bot]

theorem prime_of_span_eq {x : 𝓞 M} {P : Ideal (𝓞 M)} (h : Ideal.span {x} = P) (hP : P.IsPrime)
    (hP0 : P ≠ ⊥) : Prime x := by
  have hx := ne_zero_of_span_eq h hP0
  rw [← Ideal.span_singleton_prime hx, h]; exact hP

/-- **The prime triple of BB26 §A.1** ([ABHS26, Prop. 3.1] in the case `I = O_M`, `β = 2r`),
proved from the Manin72Full circle-method core. For `r, C ≠ 0` with `C ∣ r` and `r ∣ C^k`, and
classes `u₁, u₂` prime to `C`, and any finite set `T` of ideals, there are prime elements
`π₁, π₂, π₃ = π₁ + 2rπ₂` with `π₁ ≡ u₁`, `π₂ ≡ u₂`, `π₃ ≡ u₁ (mod C)`, generating pairwise
distinct prime ideals outside `T`. -/
theorem prime_triple (r C u₁ u₂ : 𝓞 M) (k : ℕ) (hr : r ≠ 0) (hC : C ≠ 0) (hCr : C ∣ r)
    (hrC : r ∣ C ^ k) (hu₁ : IsCoprime u₁ C) (hu₂ : IsCoprime u₂ C)
    (T : Finset (Ideal (𝓞 M))) :
    ∃ π₁ π₂ : 𝓞 M, Prime π₁ ∧ Prime π₂ ∧ Prime (π₁ + 2 * r * π₂) ∧
      C ∣ π₁ - u₁ ∧ C ∣ π₂ - u₂ ∧ C ∣ π₁ + 2 * r * π₂ - u₁ ∧
      Ideal.span {π₁} ∉ T ∧ Ideal.span {π₂} ∉ T ∧ Ideal.span {π₁ + 2 * r * π₂} ∉ T ∧
      Ideal.span {π₁} ≠ Ideal.span {π₂} ∧ Ideal.span {π₁} ≠ Ideal.span {π₁ + 2 * r * π₂} ∧
      Ideal.span {π₂} ≠ Ideal.span {π₁ + 2 * r * π₂} := by
  classical
  set 𝔪 : Ideal (𝓞 M) := Ideal.span {C} with h𝔪
  set I : Fin 3 → Ideal (𝓞 M) := ![⊤, Ideal.span {r}, ⊤] with hI
  set c : Fin 3 → 𝓞 M := ![u₁, r * u₂, u₁] with hc
  have h𝔪ne : 𝔪 ≠ ⊥ := span_ne_bot hC
  have hrne : Ideal.span ({r} : Set (𝓞 M)) ≠ ⊥ := span_ne_bot hr
  have hpow : 𝔪 ^ (k + 1) ≤ Ideal.span {r} := by
    rw [h𝔪, Ideal.span_singleton_pow, Ideal.span_singleton_le_span_singleton, pow_succ]
    exact hrC.mul_right C
  have hcop₁ : Ideal.span {u₁} ⊔ 𝔪 = ⊤ :=
    Ideal.isCoprime_iff_sup_eq.mp ((Ideal.isCoprime_span_singleton_iff u₁ C).mpr hu₁)
  have hcop₂ : Ideal.span {u₂} ⊔ 𝔪 = ⊤ :=
    Ideal.isCoprime_iff_sup_eq.mp ((Ideal.isCoprime_span_singleton_iff u₂ C).mpr hu₂)
  have hrC' : Ideal.span ({r} : Set (𝓞 M)) ≤ 𝔪 := by
    rw [h𝔪, Ideal.span_singleton_le_span_singleton]; exact hCr
  have hgen1 : Ideal.span {r * u₂} ⊔ Ideal.span {r} * 𝔪 = Ideal.span {r} := by
    rw [← Ideal.span_singleton_mul_span_singleton, ← Ideal.mul_sup, hcop₂, Ideal.mul_top]
  have hcore := circleMethodCoreStrong_proved M (RingOfIntegers.basis M) ⊤ 𝔪 (k + 1) I
    (fun _ => 𝔪) c T top_ne_bot h𝔪ne
    (by
      intro j
      fin_cases j
      · exact ⟨top_ne_bot, le_top, le_top⟩
      · exact ⟨hrne, by simpa [hI] using hpow, le_top⟩
      · exact ⟨top_ne_bot, le_top, le_top⟩)
    (fun _ => ⟨le_rfl, Ideal.pow_le_self (Nat.succ_ne_zero k)⟩)
    (by
      intro j
      fin_cases j
      · refine ⟨Submodule.mem_top, ?_⟩
        show Ideal.span {u₁} ⊔ ⊤ * 𝔪 = ⊤
        rw [Ideal.top_mul, hcop₁]
      · refine ⟨Ideal.mem_span_singleton.mpr (dvd_mul_right r u₂), ?_⟩
        show Ideal.span {r * u₂} ⊔ Ideal.span {r} * 𝔪 = Ideal.span {r}
        exact hgen1
      · refine ⟨Submodule.mem_top, ?_⟩
        show Ideal.span {u₁} ⊔ ⊤ * 𝔪 = ⊤
        rw [Ideal.top_mul, hcop₁])
    (by
      intro x y hx hy
      refine ⟨Submodule.mem_top, ?_⟩
      show x + 2 * y - u₁ ∈ ⊤ * 𝔪
      have hx2 : x - u₁ ∈ ⊤ * 𝔪 := hx.2
      rw [Ideal.top_mul] at hx2 ⊢
      have hy1 : y ∈ 𝔪 := hrC' hy.1
      have : x + 2 * y - u₁ = (x - u₁) + 2 * y := by ring
      rw [this]
      exact Ideal.add_mem _ hx2 (Ideal.mul_mem_left _ _ hy1))
    0 0 1 one_pos
  obtain ⟨N₀, hN⟩ := hcore
  obtain ⟨x, y, -, -, hx, hy, hz, P, hP, hx', hy', hz', h01, h02, h12⟩ := hN N₀ le_rfl
  -- unpack the classes
  have hx2 : x - u₁ ∈ ⊤ * 𝔪 := hx.2
  have hz2 : x + 2 * y - u₁ ∈ ⊤ * 𝔪 := hz.2
  rw [Ideal.top_mul, h𝔪, Ideal.mem_span_singleton] at hx2 hz2
  obtain ⟨π₂, hπ₂⟩ := Ideal.mem_span_singleton'.mp hy.1
  have hy2 : y - r * u₂ ∈ Ideal.span {r} * 𝔪 := hy.2
  rw [h𝔪, Ideal.span_singleton_mul_span_singleton, Ideal.mem_span_singleton, ← hπ₂,
    show π₂ * r - r * u₂ = r * (π₂ - u₂) by ring] at hy2
  have hCdiv : C ∣ π₂ - u₂ := (mul_dvd_mul_iff_left hr).mp hy2
  have hyr : y = r * π₂ := by rw [← hπ₂, mul_comm]
  have h3 : x + 2 * y = x + 2 * r * π₂ := by rw [hyr]; ring
  -- the prime ideals
  have hP0 : Ideal.span {x} = P 0 := by rw [hx']; exact Ideal.top_mul _
  have hP2 : Ideal.span {x + 2 * r * π₂} = P 2 := by rw [← h3, hz']; exact Ideal.top_mul _
  have hP1 : Ideal.span {π₂} = P 1 := by
    have h : Ideal.span {r} * Ideal.span {π₂} = Ideal.span {r} * P 1 := by
      rw [Ideal.span_singleton_mul_span_singleton, ← hyr]; exact hy'
    exact mul_left_cancel₀ hrne h
  refine ⟨x, π₂, prime_of_span_eq hP0 (hP 0).1 (hP 0).2.1, prime_of_span_eq hP1 (hP 1).1 (hP 1).2.1,
    prime_of_span_eq hP2 (hP 2).1 (hP 2).2.1, hx2, hCdiv, by rw [← h3]; exact hz2, ?_, ?_, ?_,
    ?_, ?_, ?_⟩
  · rw [hP0]; exact (hP 0).2.2
  · rw [hP1]; exact (hP 1).2.2
  · rw [hP2]; exact (hP 2).2.2
  · rw [hP0, hP1]; exact h01
  · rw [hP0, hP2]; exact h02
  · rw [hP1, hP2]; exact h12

end R7C
end H10NumberFields

#print axioms H10NumberFields.R7C.kaiCor92U2_proved
#print axioms H10NumberFields.R7C.circleMethodCoreStrong_proved
#print axioms H10NumberFields.R7C.prime_triple
