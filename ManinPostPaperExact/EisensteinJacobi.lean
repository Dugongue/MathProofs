import Mathlib.NumberTheory.JacobiSum.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Primary Eisenstein coordinates of cubic Jacobi sums

The proof uses Mathlib's cyclotomic-integrality and congruence theorem for
Jacobi sums. It keeps explicit integral coordinates in the basis 1, ω.
-/

open scoped BigOperators

namespace ManinCM

private theorem cube_relation {z : ℂ} (h₃ : z ^ 3 = 1) (hz : z ≠ 1) :
    z ^ 2 = -z - 1 := by
  have hf : (z - 1) * (z ^ 2 + z + 1) = 0 := by linear_combination h₃
  rcases mul_eq_zero.mp hf with h | h
  · exact (hz (sub_eq_zero.mp h)).elim
  · linear_combination h

private theorem conj_eq_sq_of_cube {z : ℂ} (h : z ^ 3 = 1) :
    star z = z ^ 2 := by
  have h0 : z ≠ 0 := by intro hz; simp [hz] at h
  have hN : Complex.normSq z = 1 := by
    have hn := congrArg Complex.normSq h
    rw [map_pow, map_one] at hn
    have hpos := Complex.normSq_nonneg z
    nlinarith [sq_nonneg (Complex.normSq z - 1)]
  apply (mul_right_inj' h0).mp
  rw [show z * star z = 1 by
    rw [RCLike.star_def, Complex.mul_conj, hN, Complex.ofReal_one]]
  simpa [pow_succ, mul_comm] using h.symm

private def coordinateRing (ω : ℂ) (hω : ω ^ 2 = -ω - 1) : Subalgebra ℤ ℂ where
  carrier := {z | ∃ a b : ℤ, z = (a : ℂ) + (b : ℂ) * ω}
  zero_mem' := ⟨0, 0, by simp⟩
  one_mem' := ⟨1, 0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨a, b, rfl⟩ ⟨c, d, rfl⟩
    refine ⟨a+c, b+d, ?_⟩
    push_cast
    ring
  mul_mem' := by
    rintro _ _ ⟨a, b, rfl⟩ ⟨c, d, rfl⟩
    refine ⟨a*c-b*d, a*d+b*c-b*d, ?_⟩
    push_cast
    linear_combination ((b : ℂ) * (d : ℂ)) * hω
  algebraMap_mem' a := ⟨a, 0, by simp⟩

private theorem coords_of_adjoin {ω z : ℂ} (hω : ω ^ 2 = -ω - 1)
    (hz : z ∈ Algebra.adjoin ℤ {ω}) :
    ∃ a b : ℤ, z = (a : ℂ) + (b : ℂ) * ω := by
  apply (show Algebra.adjoin ℤ {ω} ≤ coordinateRing ω hω from
    Algebra.adjoin_le (Set.singleton_subset_iff.mpr ⟨0, 1, by simp⟩)) hz

private theorem cubic_inverse {F : Type*} [Field F] (χ : MulChar F ℂ)
    (hχ : χ ^ 3 = 1) : χ ^ 2 = χ⁻¹ := by
  apply eq_inv_of_mul_eq_one_left
  simpa [pow_succ] using hχ

private theorem jacobi_star_cubic {F : Type*} [Field F] [Fintype F]
    (χ : MulChar F ℂ) (hχ : χ ^ 3 = 1) :
    star (jacobiSum χ χ) = jacobiSum (χ ^ 2) (χ ^ 2) := by
  rw [← starRingEnd_apply, ← jacobiSum_ringHomComp]
  have hs : χ.ringHomComp (starRingEnd ℂ) = χ ^ 2 := by
    ext a
    change star (χ (a : F)) = (χ ^ 2) (a : F)
    rw [MulChar.pow_apply_coe]
    apply conj_eq_sq_of_cube
    have ha := congrArg (fun ψ : MulChar F ℂ => ψ (a : F)) hχ
    simpa only [MulChar.pow_apply_coe, MulChar.one_apply_coe] using ha
  rw [hs]

/-- The cubic Jacobi sum has primary Eisenstein coordinates and norm equal
to the cardinality of the source field. The two conjugate sums add to 2a−b. -/
theorem primary_cubic_jacobi {F : Type*} [Field F] [Fintype F]
    (χ : MulChar F ℂ) (horder : orderOf χ = 3)
    (hcard : 3 ∣ Fintype.card F - 1) {ω : ℂ} (hω : IsPrimitiveRoot ω 3) :
    ∃ a b : ℤ, a % 3 = 2 ∧ b % 3 = 0 ∧
      a^2 - a*b + b^2 = (Fintype.card F : ℤ) ∧
      jacobiSum χ χ = (a : ℂ) + (b : ℂ)*ω ∧
      jacobiSum χ χ + jacobiSum (χ^2) (χ^2) = ((2*a-b : ℤ) : ℂ) := by
  have hχ₃ : χ ^ 3 = 1 := horder ▸ pow_orderOf_eq_one χ
  have hχ : χ ≠ 1 := by
    intro h
    rw [h, orderOf_one] at horder
    contradiction
  have hχ₂ : χ * χ ≠ 1 := by
    intro h
    have hd := orderOf_dvd_of_pow_eq_one (show χ ^ 2 = 1 by simpa [pow_two] using h)
    rw [horder] at hd
    omega
  have hω₃ : ω^3 = 1 := hω.pow_eq_one
  have hω₁ : ω ≠ 1 := by
    intro h
    have hd := hω.dvd_of_pow_eq_one 1 (by simp [h])
    omega
  have hsq := cube_relation hω₃ hω₁
  have hwstar : star ω = -ω - 1 := (conj_eq_sq_of_cube hω₃).trans hsq
  have hchar : ringChar ℂ ≠ ringChar F := by
    rw [ringChar.eq_zero]
    exact (CharP.ringChar_ne_zero_of_finite F).symm
  have hJstar := jacobi_star_cubic χ hχ₃
  have hJnorm : jacobiSum χ χ * star (jacobiSum χ χ) = Fintype.card F := by
    rw [hJstar, cubic_inverse χ hχ₃]
    exact jacobiSum_mul_jacobiSum_inv hchar hχ hχ hχ₂
  obtain ⟨w, hw, hJ⟩ := exists_jacobiSum_eq_neg_one_add (by decide : 2 < 3)
    hχ₃ hχ₃ hcard hω
  obtain ⟨u, v, rfl⟩ := coords_of_adjoin hsq hw
  let a : ℤ := 3*v-1
  let b : ℤ := 3*(v-u)
  have hcoords : jacobiSum χ χ = (a : ℂ) + (b : ℂ)*ω := by
    rw [hJ]
    dsimp [a,b]
    push_cast
    linear_combination (((u : ℂ) + (v : ℂ)*ω) - 3*(v : ℂ)) * hsq
  have hconj : star (jacobiSum χ χ) = (a : ℂ) + (b : ℂ)*(-ω-1) := by
    rw [hcoords, star_add, star_mul, hwstar]
    simp [mul_comm]
  refine ⟨a, b, by dsimp [a]; omega, by dsimp [b]; omega, ?_, hcoords, ?_⟩
  · have hn : ((a : ℂ)^2-(a : ℂ)*(b : ℂ)+(b : ℂ)^2) = Fintype.card F := by
      rw [hconj, hcoords] at hJnorm
      linear_combination hJnorm + (b : ℂ)^2 * hsq
    exact_mod_cast hn
  · rw [← hJstar, hconj, hcoords]
    push_cast
    ring


def eisensteinNorm (a b : ℤ) : ℤ := a^2-a*b+b^2

def IsPrimaryPair (p : ℕ) (a b : ℤ) : Prop :=
  a % 3 = 2 ∧ b % 3 = 0 ∧ eisensteinNorm a b = p

private theorem primary_same_oriented_pair {p : ℕ} (hp : p.Prime)
    (hp3 : p % 3 = 1) {a b c d : ℤ} (hab : IsPrimaryPair p a b)
    (hcd : IsPrimaryPair p c d) (hdet : (p : ℤ) ∣ b*c-a*d) :
    a = c ∧ b = d := by
  rcases hab with ⟨ha, hb, hn⟩
  rcases hcd with ⟨hc, hd, hm⟩
  let A := a*c-a*d+b*d
  let B := b*c-a*d
  have hpm : (p : ℤ) % 3 = 1 := by exact_mod_cast hp3
  have hAmod : A % 3 = 1 := by
    have ha' : a ≡ -1 [ZMOD 3] := ha
    have hb' : b ≡ 0 [ZMOD 3] := hb
    have hc' : c ≡ -1 [ZMOD 3] := hc
    have hd' : d ≡ 0 [ZMOD 3] := hd
    have h := ((ha'.mul hc').sub (ha'.mul hd')).add (hb'.mul hd')
    exact h
  have hBmod : B % 3 = 0 := by
    have hb' : b ≡ 0 [ZMOD 3] := hb
    have hd' : d ≡ 0 [ZMOD 3] := hd
    have h := (hb'.mul (Int.ModEq.refl c)).sub ((Int.ModEq.refl a).mul hd')
    simpa [Int.ModEq, B] using h
  have hnorm : eisensteinNorm A B = (p : ℤ)^2 := by
    calc
      eisensteinNorm A B = eisensteinNorm a b * eisensteinNorm c d := by
        dsimp [A, B, eisensteinNorm]
        ring
      _ = _ := by rw [hn, hm, pow_two]
  obtain ⟨k, hk⟩ := hdet
  change B = (p : ℤ)*k at hk
  have hp0 : (0:ℤ) < p := by exact_mod_cast hp.pos
  have hkbd : k^2 ≤ 1 := by
    by_contra! hbad
    have hge : 2 ≤ k^2 := by omega
    have hm' := mul_le_mul_of_nonneg_left hge (sq_nonneg (p : ℤ))
    unfold eisensteinNorm at hnorm
    rw [hk] at hnorm
    nlinarith [sq_nonneg (2*A-(p : ℤ)*k), sq_pos_of_pos hp0]
  have hk_cases : k = -1 ∨ k = 0 ∨ k = 1 := by
    by_contra! hh
    have hcases : k ≤ -2 ∨ 2 ≤ k := by omega
    rcases hcases with h | h
    · nlinarith [mul_nonneg (show 0 ≤ -2-k by omega) (show 0 ≤ -2-k by omega)]
    · nlinarith [mul_nonneg (show 0 ≤ k-2 by omega) (show 0 ≤ k-2 by omega)]
  have hB0 : B = 0 := by
    rcases hk_cases with rfl | rfl | rfl <;> simp at hk
    · omega
    · exact hk
    · omega
  have hAp : A = p := by
    have hf : (A-p)*(A+p) = 0 := by
      unfold eisensteinNorm at hnorm
      rw [hB0] at hnorm
      nlinarith
    rcases mul_eq_zero.mp hf with h | h
    · omega
    · omega
  have haeq : A*c-B*d = (p:ℤ)*a := by
    calc
      A*c-B*d = eisensteinNorm c d*a := by dsimp [A,B,eisensteinNorm]; ring
      _ = _ := by rw [hm]
  have hbeq : A*d+B*c-B*d = (p:ℤ)*b := by
    calc
      A*d+B*c-B*d = eisensteinNorm c d*b := by dsimp [A,B,eisensteinNorm]; ring
      _ = _ := by rw [hm]
  rw [hAp, hB0] at haeq hbeq
  simp only [zero_mul, sub_zero, add_zero] at haeq hbeq
  exact ⟨((mul_right_inj' hp0.ne').mp haeq).symm, ((mul_right_inj' hp0.ne').mp hbeq).symm⟩

/-- Every primary representation of a rational prime of residue 1 modulo 3
has the same trace. The pairs differ at most by Eisenstein conjugation. -/
theorem primary_pair_eq_or_conjugate {p : ℕ} (hp : p.Prime) (hp3 : p % 3 = 1)
    {a b c d : ℤ} (hab : IsPrimaryPair p a b) (hcd : IsPrimaryPair p c d) :
    (a = c ∧ b = d) ∨ (a = c-d ∧ b = -d) := by
  have : Fact p.Prime := ⟨hp⟩
  have hdiv : (p : ℤ) ∣ (b*c-a*d)*(b*(c-d)+a*d) := by
    refine ⟨b^2-d^2, ?_⟩
    calc
      (b*c-a*d)*(b*(c-d)+a*d) =
          b^2 * eisensteinNorm c d - d^2*eisensteinNorm a b := by
        unfold eisensteinNorm
        ring
      _ = _ := by rw [hab.2.2, hcd.2.2]; ring
  have hz := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr hdiv
  rw [Int.cast_mul, mul_eq_zero] at hz
  rcases hz with h | h
  · exact Or.inl (primary_same_oriented_pair hp hp3 hab hcd
      ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp h))
  · apply Or.inr
    have hc' : IsPrimaryPair p (c-d) (-d) := by
      have ha3 := hcd.1
      have hb3 := hcd.2.1
      refine ⟨by omega, by omega, ?_⟩
      have hnorm := hcd.2.2
      unfold eisensteinNorm at hnorm ⊢
      nlinarith
    have hd' := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp h
    have heq : b*(c-d)-a*(-d) = b*(c-d)+a*d := by ring
    exact primary_same_oriented_pair hp hp3 hab hc' (heq.symm ▸ hd')

theorem primary_trace_unique {p : ℕ} (hp : p.Prime) (hp3 : p % 3 = 1)
    {a b c d : ℤ} (hab : IsPrimaryPair p a b) (hcd : IsPrimaryPair p c d) :
    2*a-b = 2*c-d := by
  rcases primary_pair_eq_or_conjugate hp hp3 hab hcd with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · rfl
  · ring

end ManinCM
