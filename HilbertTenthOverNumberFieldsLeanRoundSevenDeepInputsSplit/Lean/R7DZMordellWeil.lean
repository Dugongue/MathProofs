/-
Ported (2026-12-11) from Deicyde/diophantine-z-q, commit
f81ade8be515a0864bab15aacb80ffdbfd923d5d, file ZInQKernel/Contrib/PoleRC/MordellWeilM.lean,
licensed under the Apache License 2.0 (http://www.apache.org/licenses/LICENSE-2.0).
`even_padicValRat_of_sq_eq` and `sqc_eq_divisor_of_even` are verbatim; the finiteness of the
Kummer image and Mordell's theorem are adapted from `E_ℓ : y² = x(x − ℓ)(x + 3ℓ)` to
`C_d : y² = x³ − d² x` (the curve of the former Route K `fg_points`), on `kummerAt`/`delta` of
`R7DZKummerAt`/`R7DZDelta`, for Lean/Mathlib v4.36.
-/
import Mathproof.H10NumberFields.R7DZImage
import Mathlib.NumberTheory.Height.EllipticCurve
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Data.Nat.Squarefree

/-!
# Mordell's theorem for `C_d : y² = x³ − d² x` over `ℚ`

* `range_delta_finite`: the image of the complete 2-descent map `δ_d` is finite (both coordinates
  are square classes of signed divisors of `2d`, or of `f'(e)` at a 2-torsion point).
* `finiteIndex_two`: `[C_d(ℚ) : 2C_d(ℚ)] < ∞` (weak Mordell–Weil, via `ker δ_d = 2C_d(ℚ)`).
* `mordellWeil_C`: `C_d(ℚ)` is finitely generated (Mathlib's `AddCommGroup.fg_of_descent'`, naive
  height, approximate parallelogram law, Northcott over `ℚ`).
-/

namespace ZInQ.RouteK.Rank

open WeierstrassCurve WeierstrassCurve.Affine ZInQ.Descent Height

/-- **Even valuation away from the bad primes** (verbatim from Deicyde). -/
theorem even_padicValRat_of_sq_eq {p : ℕ} [Fact p.Prime] {t d₂ d₃ y : ℚ} (ht : t ≠ 0)
    (hd₂ : d₂ ≠ 0) (hd₃ : d₃ ≠ 0) (hv₂ : padicValRat p d₂ = 0) (hv₃ : padicValRat p d₃ = 0)
    (h : y ^ 2 = t * (t + d₂) * (t + d₃)) : Even (padicValRat p t) := by
  have hn : ∀ {d : ℚ}, padicValRat p d = 0 → padicValRat p t ≠ 0 → t + d ≠ 0 := by
    intro d hv ht0 h0
    apply ht0
    rw [show t = -d by linear_combination h0, padicValRat.neg, hv]
  rcases lt_trichotomy (padicValRat p t) 0 with hneg | hzero | hpos
  · have n₂ := hn hv₂ hneg.ne
    have n₃ := hn hv₃ hneg.ne
    have e₂ : padicValRat p (t + d₂) = padicValRat p t :=
      padicValRat.add_eq_of_lt n₂ ht hd₂ (by rw [hv₂]; exact hneg)
    have e₃ : padicValRat p (t + d₃) = padicValRat p t :=
      padicValRat.add_eq_of_lt n₃ ht hd₃ (by rw [hv₃]; exact hneg)
    have hy := congrArg (padicValRat p) h
    rw [padicValRat.pow, padicValRat.mul (mul_ne_zero ht n₂) n₃, padicValRat.mul ht n₂, e₂,
      e₃] at hy
    exact ⟨padicValRat p y - padicValRat p t, by push_cast at hy; omega⟩
  · exact ⟨0, by omega⟩
  · have n₂ := hn hv₂ hpos.ne'
    have n₃ := hn hv₃ hpos.ne'
    have e₂ : padicValRat p (t + d₂) = 0 := by
      rw [add_comm, padicValRat.add_eq_of_lt (by rwa [add_comm]) hd₂ ht (by rw [hv₂]; exact hpos),
        hv₂]
    have e₃ : padicValRat p (t + d₃) = 0 := by
      rw [add_comm, padicValRat.add_eq_of_lt (by rwa [add_comm]) hd₃ ht (by rw [hv₃]; exact hpos),
        hv₃]
    have hy := congrArg (padicValRat p) h
    rw [padicValRat.pow, padicValRat.mul (mul_ne_zero ht n₂) n₃, padicValRat.mul ht n₂, e₂,
      e₃] at hy
    exact ⟨padicValRat p y, by push_cast at hy; omega⟩

/-- A nonzero rational with even valuation at every prime not dividing `B` is a signed divisor
of `B` modulo squares (verbatim from Deicyde). -/
theorem sqc_eq_divisor_of_even {q : ℚ} (hq : q ≠ 0) {B : ℕ} (hB : B ≠ 0)
    (h : ∀ p : ℕ, p.Prime → ¬p ∣ B → Even (padicValRat p q)) :
    ∃ m : ℤ, m.natAbs ∣ B ∧ sqc q = sqc (m : ℚ) := by
  set N : ℤ := q.num * q.den with hN
  have hden : (q.den : ℚ) ≠ 0 := by exact_mod_cast q.den_nz
  have hNq : (N : ℚ) = q * (q.den : ℚ) ^ 2 := by
    rw [hN, Int.cast_mul, ← Rat.mul_den_eq_num]; push_cast; ring
  have hN0 : N ≠ 0 := mul_ne_zero (Rat.num_ne_zero.mpr hq) (by exact_mod_cast q.den_nz)
  obtain ⟨a, s, ha, hs, hsa, hsq⟩ := Nat.sq_mul_squarefree_of_pos (Int.natAbs_pos.mpr hN0)
  refine ⟨N.sign * a, ?_, ?_⟩
  · rw [Int.natAbs_mul, Int.natAbs_sign_of_ne_zero hN0, one_mul, Int.natAbs_natCast]
    rw [← Nat.prod_primeFactors_of_squarefree hsq, Nat.prod_primeFactors_dvd_iff hB]
    intro p hp
    rw [Nat.mem_primeFactors] at hp ⊢
    refine ⟨hp.1, ?_, hB⟩
    by_contra hpB
    have := Fact.mk hp.1
    obtain ⟨r, hr⟩ := h p hp.1 hpB
    have hvN : padicValRat p (N : ℚ) = padicValRat p q + 2 * padicValRat p (q.den : ℚ) := by
      rw [hNq, padicValRat.mul hq (pow_ne_zero 2 hden), padicValRat.pow]; norm_num
    have hvN' : padicValRat p (N : ℚ) = 2 * padicValNat p s + padicValNat p a := by
      rw [padicValRat.of_int, padicValInt, ← hsa,
        padicValNat.mul (pow_ne_zero 2 hs.ne') ha.ne', padicValNat.pow]
      push_cast; rw [padicValRat.of_nat, padicValRat.of_nat]; simp only [Nat.padicValNat_def]
    have h1 := one_le_padicValNat_of_dvd ha.ne' hp.2.1
    have h2 : 2 ≤ padicValNat p a := by
      rw [hvN', hr, padicValRat.of_nat] at hvN
      simp only [Nat.padicValNat_def] at hvN h1 ⊢
      omega
    have : p * p ∣ a := by
      rw [← pow_two]; exact (pow_dvd_pow p h2).trans (by rw [Nat.padicValNat_def]; exact pow_multiplicity_dvd p a)
    exact hp.1.one_lt.ne' (Nat.isUnit_iff.mp (hsq p this))
  · rw [← (by rw [hNq, sqc_mul_sq _ hden] : sqc (N : ℚ) = sqc q)]
    conv_lhs => rw [← Int.sign_mul_natAbs N, ← hsa]
    push_cast
    rw [show (N.sign : ℚ) * ((s : ℚ) ^ 2 * a) = N.sign * a * (s : ℚ) ^ 2 by ring,
      sqc_mul_sq _ (by exact_mod_cast hs.ne')]

variable {d : ℕ}

/-- **The Kummer map of `C_d` at a root `e` has finite image** (adapted from Deicyde's
`kum_range_finite`). -/
theorem kummerAt_range_finite {e d₂ d₃ : ℚ} (hd₂ : d₂ ≠ 0) (hd₃ : d₃ ≠ 0)
    (hfac : ∀ x : ℚ, x ^ 3 + -(d : ℚ) ^ 2 * x = (x - e) * (x - e + d₂) * (x - e + d₃))
    {B : ℕ} (hB : B ≠ 0)
    (hgood : ∀ p : ℕ, p.Prime → ¬ p ∣ B → padicValRat p d₂ = 0 ∧ padicValRat p d₃ = 0) :
    (Set.range (kummerAt (-(d : ℚ) ^ 2) e)).Finite := by
  have hS : ((fun m : ℤ => sqc (m : ℚ)) '' {m : ℤ | m.natAbs ∣ B}).Finite := by
    refine Set.Finite.image _ ((Set.finite_Icc (-(B : ℤ)) B).subset ?_)
    intro m hm
    have := Nat.le_of_dvd (Nat.pos_of_ne_zero hB) hm
    simp only [Set.mem_Icc]
    omega
  refine (hS.insert (sqc (3 * e ^ 2 + -(d : ℚ) ^ 2))).subset ?_
  rintro _ ⟨P, rfl⟩
  rcases P with _ | ⟨x, y, h⟩
  · refine Set.mem_insert_of_mem _ ⟨1, by simp, ?_⟩
    show sqc ((1 : ℤ) : ℚ) = 1
    rw [Int.cast_one, sqc_one]
  by_cases hx : x = e
  · rw [kummerAt_some h, if_pos hx]
    exact Set.mem_insert _ _
  rw [kummerAt_some_of_ne h hx]
  have heq : y ^ 2 = x ^ 3 + -(d : ℚ) ^ 2 * x := (shortCurve_equation_iff _ x y).mp h.1
  rw [hfac] at heq
  have hxe : x - e ≠ 0 := sub_ne_zero.mpr hx
  obtain ⟨m, hm, hsq⟩ := sqc_eq_divisor_of_even hxe hB fun p hp hpB => by
    have := Fact.mk hp
    obtain ⟨h₂, h₃⟩ := hgood p hp hpB
    exact even_padicValRat_of_sq_eq hxe hd₂ hd₃ h₂ h₃ heq
  exact Set.mem_insert_of_mem _ ⟨m, hm, hsq.symm⟩

theorem padicValRat_eq_zero_of_not_dvd {p : ℕ} [Fact p.Prime] {n : ℕ} (h : ¬ p ∣ n) :
    padicValRat p (n : ℚ) = 0 := by
  rw [padicValRat.of_nat, padicValNat.eq_zero_of_not_dvd h]; rfl

/-- **The image of `δ_d` is finite** (`d ≠ 0`). -/
theorem range_delta_finite (hd : d ≠ 0) : (Set.range (delta (d : ℚ))).Finite := by
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  have hB : 2 * d ≠ 0 := by omega
  have hgood : ∀ p : ℕ, p.Prime → ¬ p ∣ 2 * d →
      padicValRat p (d : ℚ) = 0 ∧ padicValRat p (2 * (d : ℚ)) = 0 := by
    intro p hp hpB
    have := Fact.mk hp
    have h2 : ¬ p ∣ 2 := fun h => hpB (h.mul_right _)
    have hdd : ¬ p ∣ d := fun h => hpB (h.mul_left _)
    refine ⟨padicValRat_eq_zero_of_not_dvd hdd, ?_⟩
    rw [padicValRat.mul (by norm_num) hd', padicValRat_eq_zero_of_not_dvd hdd,
      show (2 : ℚ) = ((2 : ℕ) : ℚ) by norm_num, padicValRat_eq_zero_of_not_dvd h2, add_zero]
  have h1 : (Set.range (kummerAt (-(d : ℚ) ^ 2) 0)).Finite :=
    kummerAt_range_finite (d₂ := -(d : ℚ)) (d₃ := (d : ℚ)) (neg_ne_zero.mpr hd') hd'
      (fun x => by ring) hB fun p hp hpB => by
        have := Fact.mk hp
        obtain ⟨hv, -⟩ := hgood p hp hpB
        exact ⟨by rw [padicValRat.neg]; exact hv, hv⟩
  have h2 : (Set.range (kummerAt (-(d : ℚ) ^ 2) (d : ℚ))).Finite :=
    kummerAt_range_finite (d₂ := (d : ℚ)) (d₃ := 2 * (d : ℚ)) hd' (mul_ne_zero (by norm_num) hd')
      (fun x => by ring) hB hgood
  refine (h1.prod h2).subset ?_
  rintro _ ⟨P, rfl⟩
  exact ⟨⟨P, rfl⟩, ⟨P, rfl⟩⟩

theorem deltaHom_ker_eq (hd : d ≠ 0) :
    (deltaHom (d := (d : ℚ)) rat_two_ne_zero (rat_d_ne_zero hd)).ker =
      (nsmulAddMonoidHom 2 : (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point →+ _).range := by
  ext P
  rw [AddMonoidHom.mem_ker, AddMonoidHom.mem_range]
  simp only [nsmulAddMonoidHom_apply]
  rw [← delta_eq_one_iff hd P]
  constructor
  · intro h; exact congrArg Additive.toMul h
  · intro h; exact congrArg Additive.ofMul h

/-- **Weak Mordell–Weil for `C_d`**: `[C_d(ℚ) : 2C_d(ℚ)] < ∞`. -/
theorem finiteIndex_two (hd : d ≠ 0) :
    (nsmulAddMonoidHom 2 : (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point →+ _).range.FiniteIndex := by
  rw [← deltaHom_ker_eq hd]
  set δ := deltaHom (d := (d : ℚ)) rat_two_ne_zero (rat_d_ne_zero hd)
  have hfin : (Set.range δ).Finite :=
    ((range_delta_finite hd).image Additive.ofMul).subset (by
      rintro _ ⟨P, rfl⟩
      exact ⟨delta (d : ℚ) P, ⟨P, rfl⟩, rfl⟩)
  have : Finite δ.range := by
    rw [← AddMonoidHom.coe_range] at hfin
    exact hfin.to_subtype
  infer_instance

/-- **Mordell's theorem for `C_d : y² = x³ − d² x`** (`d ≠ 0`). -/
theorem mordellWeil_C (hd : d ≠ 0) : AddGroup.FG (shortCurve (-(d : ℚ) ^ 2)).toAffine.Point := by
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd
  haveI : (shortCurve (-(d : ℚ) ^ 2)).IsElliptic :=
    shortCurve_isElliptic (neg_ne_zero.mpr (pow_ne_zero 2 hd'))
  obtain ⟨C, hC⟩ := approx_parallelogram_law (shortCurve (-(d : ℚ) ^ 2)).toAffine
  exact AddCommGroup.fg_of_descent' (finiteIndex_two hd)
    (fun P => by rw [Point.naiveHeight_eq_logHeight]; exact logHeight_nonneg _) hC

end ZInQ.RouteK.Rank

#print axioms ZInQ.RouteK.Rank.mordellWeil_C
