import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Fintype.Option

namespace ManinWave5.CubicPointCount

open Function

theorem cube_bijective {p : ℕ} [hp : Fact p.Prime] (h₂ : p % 3 = 2) :
    Bijective (fun x : ZMod p => x ^ 3) := by
  have hmod : (p - 1) % 3 = 1 := by omega
  have hcop : (Nat.card (ZMod p)ˣ).Coprime 3 := by
    rw [Nat.card_eq_fintype_card, ZMod.card_units, Nat.coprime_comm]
    change Nat.gcd 3 (p - 1) = 1
    rw [Nat.gcd_rec, hmod]
    decide
  have hb := hcop.pow_left_bijective
  constructor
  · intro x y hxy
    by_cases hx : x = 0
    · subst x
      by_contra hn
      exact (pow_ne_zero 3 (Ne.symm hn)) (by simpa using hxy.symm)
    have hy : y ≠ 0 := by
      intro hy0
      subst y
      exact (pow_ne_zero 3 hx) (by simpa using hxy)
    have he : Units.mk0 x hx ^ 3 = Units.mk0 y hy ^ 3 := Units.ext (by simpa using hxy)
    simpa using congrArg (fun u : (ZMod p)ˣ => (u : ZMod p)) (hb.injective he)
  · intro y
    by_cases hy : y = 0
    · exact ⟨0, by simp [hy]⟩
    obtain ⟨x, h⟩ := hb.surjective (Units.mk0 y hy)
    exact ⟨x, by simpa using congrArg (fun u : (ZMod p)ˣ => (u : ZMod p)) h⟩

/-- The affine equation at an inert prime has one point for each y-coordinate.
None in the option type denotes the sole point at infinity. -/
theorem cubic_point_count {p : ℕ} [Fact p.Prime] (h₂ : p % 3 = 2) (d : ZMod p) :
    Fintype.card (Option {xy : ZMod p × ZMod p // xy.2 ^ 2 = xy.1 ^ 3 + d}) = p + 1 := by
  let projection : {xy : ZMod p × ZMod p // xy.2 ^ 2 = xy.1 ^ 3 + d} → ZMod p :=
    fun xy => xy.1.2
  have hc := cube_bijective h₂
  have he : Bijective projection := by
    constructor
    · intro x y h
      apply Subtype.ext
      apply Prod.ext
      · apply hc.injective
        have hx := (sub_eq_iff_eq_add.mpr x.property)
        have hy := (sub_eq_iff_eq_add.mpr y.property)
        change x.val.2 = y.val.2 at h
        exact hx.symm.trans ((congrArg (fun z : ZMod p => z ^ 2 - d) h).trans hy)
      · exact h
    · intro y
      obtain ⟨x, hx⟩ := hc.surjective (y ^ 2 - d)
      exact ⟨⟨(x,y), sub_eq_iff_eq_add.mp hx.symm⟩, rfl⟩
  let e := Equiv.ofBijective projection he
  rw [Fintype.card_option, Fintype.card_congr e, ZMod.card]

end ManinWave5.CubicPointCount

