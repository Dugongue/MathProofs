import TwistTrace
import MixedJacobi
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Tactic.NormNum

open scoped BigOperators
open ManinFormalNext.TwistTrace ManinFormalNext.MixedJacobi

namespace ManinBigProofs.OrdinaryTrace

variable {F C : Type*} [Field F] [Fintype F] [DecidableEq F] [Field C]

/-- The weighted cube sum from its exact fibre counts. -/
theorem sum_cubes_from_counts (χ ψ : MulChar F C)
    (hcount : ∀ a : F, (Fintype.card {x : F // x ^ 3 = a} : C) = 1 + χ a + ψ a)
    (g : F → C) :
    (∑ x : F, g (x ^ 3)) = ∑ a : F, (1 + χ a + ψ a) * g a := by
  let e : F ≃ (Σ a : F, {x : F // x ^ 3 = a}) :=
    { toFun := fun x => ⟨x ^ 3, ⟨x,rfl⟩⟩
      invFun := fun q => q.2.val
      left_inv := fun _ => rfl
      right_inv := fun ⟨a, x, hx⟩ => by subst a; rfl }
  calc
    (∑ x : F, g (x ^ 3)) = ∑ z : (Σ a : F, {x : F // x ^ 3 = a}), g z.1 :=
      Equiv.sum_comp e (fun z : (Σ a : F, {x : F // x ^ 3 = a}) => g z.1)
    _ = _ := by
      rw [Fintype.sum_sigma]
      apply Finset.sum_congr rfl
      intro x _
      simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcount]

/-- The trace of the negative member of the signed pair, once the cube
fibres have been counted. -/
theorem trace_neg_two_from_cube_counts (hF : ringChar F ≠ 2) (h2 : (2 : F) ≠ 0)
    (χ ψ : MulChar F C) (hχ : χ ≠ 1) (hψ : ψ ≠ 1)
    (hχ2 : χ (2 : F) ^ 3 = 1) (hψ2 : ψ (2 : F) ^ 3 = 1)
    (hcount : ∀ a : F, (Fintype.card {x : F // x ^ 3 = a} : C) = 1 + χ a + ψ a) :
    (pointTrace (0 : F) (-2) : C) =
      -(quadraticChar F (-2) : C) * (jacobiSum χ χ + jacobiSum ψ ψ) := by
  let ρ := (quadraticChar F).ringHomComp (Int.castRingHom C)
  have hρ (a : F) : ρ a = (quadraticChar F a : C) := rfl
  have hconst : (∑ a : F, ρ (a - 2)) = 0 := by
    have hn : (∑ a : F, quadraticChar F a) = 0 := quadraticChar_sum_zero hF
    rw [show (∑ a : F, ρ (a - 2)) = ∑ a : F, ρ a from
      Equiv.sum_comp (Equiv.subRight (2 : F)) ρ]
    simp only [hρ, ← Int.cast_sum, hn, Int.cast_zero]
  have hterm (θ : MulChar F C) (hne : θ ≠ 1) (hpow : θ (2 : F)^3 = 1) :
       (∑ a : F, θ a * ρ (a - 2)) = ρ (-2) * jacobiSum θ θ := by
    have hr := Equiv.sum_comp (Equiv.mulLeft₀ (2 : F) h2)
      (fun a : F => θ a * ρ (a - 2))
    change (∑ a : F, θ (2 * a) * ρ (2 * a - 2)) = _ at hr
    rw [← hr]
    have hsub (a : F) : 2*a-2 = (-2)*(1-a) := by ring
    simp only [hsub, map_mul]
    calc
      (∑ a : F, (θ 2 * θ a) * (ρ (-2) * ρ (1-a))) =
          ρ (-2) * (θ 2 * jacobiSum ρ θ) := by
        rw [jacobiSum_comm ρ θ, jacobiSum, Finset.mul_sum, Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro a _
        ring
      _ = _ := by rw [cubic_mixed_cancellation hF h2 θ hne hpow]
  rw [pointTrace_eq_neg_sum hF]
  simp only [zero_mul, add_zero, ← sub_eq_add_neg, Int.cast_neg, Int.cast_sum, ← hρ]
  rw [sum_cubes_from_counts χ ψ hcount (fun a => ρ (a - 2))]
  simp only [add_mul, one_mul, Finset.sum_add_distrib, hconst,
    zero_add, hterm χ hχ hχ2, hterm ψ hψ hψ2]
  rw [hρ]
  ring


/-- A nontrivial cubic character detects the subgroup of cubed units. -/
theorem cube_range_eq_character_kernel (χ : MulChar F C) (hχ : χ ≠ 1) (hχ3 : χ ^ 3 = 1) :
    (powMonoidHom 3 : Fˣ →* Fˣ).range = χ.toUnitHom.ker := by
  let ch := χ.toUnitHom
  let f : Fˣ →* Fˣ := powMonoidHom 3
  have hcu (a : Fˣ) : χ a ^ 3 = 1 := by
    rw [← MulChar.pow_apply_coe, hχ3, MulChar.one_apply_coe]
  have hc (a : Fˣ) : ch a ^ 3 = 1 := by
    apply Units.ext
    simpa [ch, Units.val_pow_eq_pow_val] using hcu a
  have : IsCyclic ch.range := isCyclic_of_surjective ch.rangeRestrict ch.rangeRestrict_surjective
  obtain ⟨g,hg⟩ := IsCyclic.exists_generator (α := ch.range)
  have hg3 : g ^ 3 = 1 := by
    obtain ⟨a,ha⟩ := g.property
    apply Subtype.ext
    change (g.val : Cˣ) ^ 3 = 1
    rw [← ha, hc]
  have hgn : g ≠ 1 := by
    intro h
    apply hχ
    apply MulChar.ext
    intro a
    let a' : ch.range := ⟨ch a, ⟨a,rfl⟩⟩
    have ha := hg a'
    rw [h, Subgroup.zpowers_one_eq_bot, Subgroup.mem_bot] at ha
    simpa [a', ch, MulChar.one_apply_coe] using congrArg (fun u : ch.range => ((u.val : Cˣ) : C)) ha
  have hchidx : ch.ker.index = 3 := by
    rw [Subgroup.index_ker, ← orderOf_eq_card_of_forall_mem_zpowers hg]
    exact orderOf_eq_prime hg3 hgn
  have hod : orderOf χ = 3 := orderOf_eq_prime hχ3 hχ
  have hdiv : 3 ∣ Nat.card Fˣ := by
    rw [Nat.card_eq_fintype_card, Fintype.card_units, ← hod]
    exact MulChar.orderOf_dvd_card_sub_one F χ
  have hfidx : f.range.index = 3 := by
    exact (IsCyclic.index_powMonoidHom_range Fˣ 3).trans (Nat.gcd_eq_right hdiv)
  have hle : f.range ≤ ch.ker := by
    rintro _ ⟨a,rfl⟩
    change ch (a ^ 3) = 1
    rw [map_pow, hc]
  change f.range = ch.ker
  apply le_antisymm hle
  apply Subgroup.relIndex_eq_one.mp
  have hprod := Subgroup.relIndex_mul_index hle
  rw [hchidx, hfidx] at hprod
  omega

/-- Cubing on a finite field has fibre weight (1+chi+chi^2) for a
nontrivial cubic multiplicative character. -/
theorem cubic_fiber_count (χ : MulChar F C) (hχ : χ ≠ 1) (hχ3 : χ ^ 3 = 1)
    (a : F) :
    (Fintype.card {x : F // x ^ 3 = a} : C) = 1 + χ a + (χ ^ 2) a := by
  classical
  rw [MulChar.pow_apply' _ (by decide : (2 : ℕ) ≠ 0)]
  by_cases ha : a = 0
  · subst a
    let _ : Unique {x : F // x ^ 3 = (0 : F)} :=
      { default := ⟨0, by simp⟩
        uniq := fun x => Subtype.ext (eq_zero_of_pow_eq_zero x.property) }
    simp [MulChar.map_zero]
  let f : Fˣ →* Fˣ := powMonoidHom 3
  have hp (u : Fˣ) : (f u : F) = (u : F)^3 := by simp [f, Units.val_pow_eq_pow_val]
  let v := Units.mk0 a ha
  have hv : (v : F) = a := rfl
  let e : {x : F // x ^ 3 = a} ≃ (f ⁻¹' {v} : Set Fˣ) :=
    { toFun := fun x =>
        ⟨Units.mk0 x.val (by intro h; exact ha (by simpa [h] using x.property.symm)),
          by
            change f (Units.mk0 x.val _) = v
            apply Units.ext
            rw [hp, Units.val_mk0, hv, x.property]⟩
      invFun := fun u =>
        ⟨u.val, by
          have hu : f u.val = v := u.property
          rw [← hp, hu, hv]⟩
      left_inv := fun x => Subtype.ext rfl
      right_inv := fun u => Subtype.ext (Units.ext rfl) }
  have hker : f.range = χ.toUnitHom.ker := cube_range_eq_character_kernel χ hχ hχ3
  by_cases hz : χ a = 1
  · have hr : v ∈ f.range := by
      rw [hker]
      change χ.toUnitHom v = 1
      apply Units.ext
      rw [MulChar.coe_toUnitHom, hv, hz, Units.val_one]
    obtain ⟨w,hw⟩ := hr
    have heq : Nat.card {x : F // x ^ 3 = a} = Nat.card f.ker := by
      rw [Nat.card_congr e, ← hw]
      exact Nat.card_congr (f.fiberEquivKer w)
    have hod : orderOf χ = 3 := orderOf_eq_prime hχ3 hχ
    have hdiv : 3 ∣ Nat.card Fˣ := by
      rw [Nat.card_eq_fintype_card, Fintype.card_units, ← hod]
      exact MulChar.orderOf_dvd_card_sub_one F χ
    have hsize : Fintype.card {x : F // x ^ 3 = a} = 3 := by
      rw [← Nat.card_eq_fintype_card, heq]
      exact (IsCyclic.card_powMonoidHom_ker Fˣ 3).trans (Nat.gcd_eq_right hdiv)
    rw [hsize, hz]
    norm_num
  · have hno : IsEmpty {x : F // x ^ 3 = a} := by
      constructor
      intro x
      have hr : v ∈ f.range := ⟨(e x).val, (e x).property⟩
      rw [hker] at hr
      have hh : χ.toUnitHom v = 1 := hr
      exact hz (by simpa [hv, MulChar.coe_toUnitHom] using congrArg (fun u : Cˣ => (u : C)) hh)
    let _ := hno
    have hp : χ a ^ 3 = 1 := by
      rw [← MulChar.pow_apply' _ (by decide : (3 : ℕ) ≠ 0), hχ3, MulChar.one_apply (isUnit_iff_ne_zero.mpr ha)]
    have hf : (χ a-1)*(1+χ a+χ a^2) = 0 := by
      calc
        _ = χ a^3-1 := by ring
        _ = 0 := by rw [hp, sub_self]
    have hs := (mul_eq_zero.mp hf).resolve_left (sub_ne_zero.mpr hz)
    simpa using hs.symm

theorem trace_neg_two_of_order_three {p : ℕ} [Fact p.Prime] (hp : 5 ≤ p)
    (χ : MulChar (ZMod p) ℂ) (hχ : orderOf χ = 3) :
    (pointTrace (0 : ZMod p) (-2) : ℂ) =
      -(quadraticChar (ZMod p) (-2) : ℂ) *
        (jacobiSum χ χ + jacobiSum (χ ^ 2) (χ ^ 2)) := by
  have hF : ringChar (ZMod p) ≠ 2 := by rw [ZMod.ringChar_zmod_n]; omega
  have h2 : (2 : ZMod p) ≠ 0 := by
    rw [← Nat.cast_two, ne_eq, ZMod.natCast_eq_zero_iff]
    exact Nat.not_dvd_of_pos_of_lt (by decide) (by omega)
  have hc : χ ^ 3 = 1 := hχ ▸ pow_orderOf_eq_one χ
  have hne : χ ≠ 1 := by
    intro he
    simp [he] at hχ
  have hne2 : χ ^ 2 ≠ 1 := by
    intro he
    rw [pow_succ, he, one_mul] at hc
    exact hne hc
  have hc2 : (χ ^ 2) ^ 3 = 1 := by
    rw [← pow_mul, Nat.mul_comm, pow_mul, hc, one_pow]
  have heval (θ : MulChar (ZMod p) ℂ) (hpow : θ ^ 3 = 1) : θ (2 : ZMod p)^3 = 1 := by
    rw [← MulChar.pow_apply' _ (by decide : (3 : ℕ) ≠ 0),
      hpow, MulChar.one_apply (isUnit_iff_ne_zero.mpr h2)]
  exact trace_neg_two_from_cube_counts hF h2 χ (χ ^ 2) hne hne2
    (heval χ hc) (heval (χ ^ 2) hc2) (cubic_fiber_count χ hne hc)

theorem trace_pos_two_of_order_three {p : ℕ} [Fact p.Prime] (hp : 5 ≤ p)
    (χ : MulChar (ZMod p) ℂ) (hχ : orderOf χ = 3) :
    (pointTrace (0 : ZMod p) 2 : ℂ) =
      -(quadraticChar (ZMod p) 2 : ℂ) *
        (jacobiSum χ χ + jacobiSum (χ ^ 2) (χ ^ 2)) := by
  have ht := congrArg (fun n : ℤ => (n : ℂ)) (signed_twins_trace (p := p) (by omega))
  push_cast at ht
  rw [ht, trace_neg_two_of_order_three hp χ hχ, legendreSym, Int.cast_neg, Int.cast_one]
  have hm : (quadraticChar (ZMod p) (-1) : ℂ) * (quadraticChar (ZMod p) (-2) : ℂ) =
      (quadraticChar (ZMod p) 2 : ℂ) := by
    rw [← Int.cast_mul, ← map_mul]
    norm_num
  rw [← mul_assoc, mul_neg, hm]

theorem exists_cubic_character {p : ℕ} [Fact p.Prime] (hp : p % 3 = 1) :
    ∃ χ : MulChar (ZMod p) ℂ, orderOf χ = 3 := by
  apply MulChar.exists_mulChar_orderOf (ZMod p) _ (Complex.isPrimitiveRoot_exp 3 (by decide))
  rw [ZMod.card]
  omega
end ManinBigProofs.OrdinaryTrace
