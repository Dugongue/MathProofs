import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Matrix.Order
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathproof.Quantum.FourOutcomeGramCholData

/-! Positive semidefiniteness of the two scalar Gram matrices in the sharp
four-outcome certificate. Rounded Cholesky factors are checked by an exact
entrywise rational error bound and are used only through that bound. -/

namespace FourOutcomeTriple

open scoped BigOperators Matrix

def gramCenterNum : ℕ := 9396926207859083840541092
def gramCenterDen : ℕ := 10000000000000000000000000

private def factorDen : ℕ := 100000000000000000000
private def shiftDen : ℕ := 1000000000000
private def errorDen : ℕ := 10000000000000000

noncomputable def gramCenter : ℝ := (gramCenterNum : ℝ) / gramCenterDen

noncomputable def gramValue (den : ℕ) (v : ℤ × ℤ × ℤ) (c : ℝ) : ℝ :=
  (v.1 : ℝ) / den + (v.2.1 : ℝ) / den * c + (v.2.2 : ℝ) / den * c ^ 2

noncomputable def realGram (n den : ℕ) (A : Array (Array (ℤ × ℤ × ℤ))) (c : ℝ) :
    Matrix (Fin n) (Fin n) ℝ := fun i j => gramValue den ((A[i.val]!)[j.val]!) c

private def factorDot (n : ℕ) (L : Array (Array ℤ)) (i j : Fin n) : ℤ :=
  (List.ofFn fun k : Fin n => (L[i.val]!)[k.val]! * (L[j.val]!)[k.val]!).sum

private abbrev entryOK (n den : ℕ) (A : Array (Array (ℤ × ℤ × ℤ)))
    (L : Array (Array ℤ)) (i j : Fin n) : Prop :=
  let v := (A[i.val]!)[j.val]!
  let t := (gramCenterNum : ℚ) / gramCenterDen
  let residual := (v.1 : ℚ) / den + (v.2.1 : ℚ) / den * t + (v.2.2 : ℚ) / den * t ^ 2 -
    (factorDot n L i j : ℚ) / (factorDen : ℚ) ^ 2 -
    (if i = j then 1 / (shiftDen : ℚ) else 0)
  v = (A[j.val]!)[i.val]! ∧ |v.2.1| ≤ 64 * (den : ℤ) ∧
    |v.2.2| ≤ 64 * (den : ℤ) ∧ |residual| ≤ 1 / (2 * (errorDen : ℚ))

def gramCheckRow (n den : ℕ) (A : Array (Array (ℤ × ℤ × ℤ)))
    (L : Array (Array ℤ)) (i : Fin n) : Bool :=
  (List.finRange n).all fun j => decide (entryOK n den A L i j)

def gramCheckAll (n den : ℕ) (A : Array (Array (ℤ × ℤ × ℤ)))
    (L : Array (Array ℤ)) : Bool :=
  (List.finRange n).all (gramCheckRow n den A L)

private theorem checkAll_entry {n den : ℕ} {A : Array (Array (ℤ × ℤ × ℤ))}
    {L : Array (Array ℤ)} (h : gramCheckAll n den A L = true) (i j : Fin n) :
    entryOK n den A L i j :=
  of_decide_eq_true ((List.all_eq_true.mp ((List.all_eq_true.mp h) i (List.mem_finRange i))) j (List.mem_finRange j))

private noncomputable def realFactor (n : ℕ) (L : Array (Array ℤ)) : Matrix (Fin n) (Fin n) ℝ :=
  fun i k => ((L[i.val]!)[k.val]! : ℝ) / factorDen

private theorem realFactor_mul_transpose (n : ℕ) (L : Array (Array ℤ)) (i j : Fin n) :
    (realFactor n L * (realFactor n L)ᵀ) i j =
      (factorDot n L i j : ℝ) / (factorDen : ℝ) ^ 2 := by
  rw [Matrix.mul_apply, factorDot, List.sum_ofFn, Int.cast_sum, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro k _
  simp only [realFactor, Matrix.transpose_apply, Int.cast_mul]
  ring

private theorem shift_isHermitian {n : ℕ} (δ : ℝ) :
    (δ • (1 : Matrix (Fin n) (Fin n) ℝ)).IsHermitian := by
  rw [Matrix.IsHermitian.ext_iff]
  intro i j
  simp [Matrix.one_apply, eq_comm]

private theorem psd_shift_of_small {n : ℕ} (E : Matrix (Fin n) (Fin n) ℝ)
    (hE : E.IsHermitian) (δ ε : ℝ) (hε : 0 ≤ ε) (hδε : (n : ℝ) * ε ≤ δ)
    (herr : ∀ i j, |E i j| ≤ ε) :
    (δ • (1 : Matrix (Fin n) (Fin n) ℝ) + E).PosSemidef := by
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
    ((shift_isHermitian δ).add hE)
  intro x
  have hterm (i j : Fin n) :
      -(ε * ((x i)^2 + (x j)^2) / 2) ≤ x i * E i j * x j := by
    have hxy : |x i| * |x j| ≤ ((x i)^2 + (x j)^2) / 2 := by
      nlinarith [sq_nonneg (|x i| - |x j|), sq_abs (x i), sq_abs (x j)]
    have habs : |x i * E i j * x j| ≤ ε * ((x i)^2 + (x j)^2) / 2 := by
      rw [abs_mul, abs_mul]
      calc
        |x i| * |E i j| * |x j| ≤ |x i| * ε * |x j| :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (herr i j) (abs_nonneg _))
            (abs_nonneg _)
        _ = ε * (|x i| * |x j|) := by ring
        _ ≤ ε * (((x i)^2 + (x j)^2) / 2) := mul_le_mul_of_nonneg_left hxy hε
        _ = _ := by ring
    exact (abs_le.mp habs).1
  have hs :
      (∑ i : Fin n, ∑ j : Fin n, ε * ((x i)^2 + (x j)^2) / 2) =
        (n : ℝ) * ε * ∑ i : Fin n, (x i)^2 := by
    simp_rw [mul_add, add_div, Finset.sum_add_distrib, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    rw [← Finset.mul_sum, ← Finset.sum_div, ← Finset.mul_sum]
    ring
  have hsum :
      -((n : ℝ) * ε * ∑ i : Fin n, (x i)^2) ≤
        ∑ i : Fin n, ∑ j : Fin n, x i * E i j * x j := by
    rw [← hs, ← Finset.sum_neg_distrib]
    simp_rw [← Finset.sum_neg_distrib]
    exact Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => hterm i j
  have hpos : 0 ≤ (δ - (n : ℝ) * ε) * ∑ i : Fin n, (x i)^2 :=
    mul_nonneg (sub_nonneg.mpr hδε) (Finset.sum_nonneg fun i _ => sq_nonneg (x i))
  rw [star_trivial, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    dotProduct_add, dotProduct_smul, smul_eq_mul]
  have hxx : x ⬝ᵥ x = ∑ i : Fin n, (x i)^2 := by
    simp only [dotProduct, pow_two]
  have hEx : x ⬝ᵥ (E *ᵥ x) = ∑ i : Fin n, ∑ j : Fin n, x i * E i j * x j := by
    simp only [dotProduct, Matrix.mulVec, Finset.mul_sum, mul_assoc]
  rw [hxx, hEx]
  linarith

theorem gramCos_cubic : 8 * Real.cos (Real.pi / 9) ^ 3 -
    6 * Real.cos (Real.pi / 9) - 1 = 0 := by
  have h := Real.cos_three_mul (Real.pi / 9)
  rw [show 3 * (Real.pi / 9) = Real.pi / 3 by ring, Real.cos_pi_div_three] at h
  linarith

private theorem cubic_monotone {a b : ℝ} (ha : 1 / 2 ≤ a) (hab : a ≤ b) :
    8 * a ^ 3 - 6 * a - 1 ≤ 8 * b ^ 3 - 6 * b - 1 := by
  have hb : 1 / 2 ≤ b := ha.trans hab
  have hs : 0 ≤ 8 * (b ^ 2 + b * a + a ^ 2) - 6 := by
    nlinarith [sq_nonneg (a - 1 / 2), sq_nonneg (b - 1 / 2),
      mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)]
  nlinarith [mul_nonneg (sub_nonneg.mpr hab) hs]

theorem gramCos_interval : gramCenter ≤ Real.cos (Real.pi / 9) ∧
    Real.cos (Real.pi / 9) ≤ gramCenter + 1 / gramCenterDen := by
  have hlow : 1 / 2 ≤ Real.cos (Real.pi / 9) := by
    rw [← Real.cos_pi_div_three]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (by positivity)
      (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hl : 1 / 2 ≤ gramCenter := by norm_num [gramCenter, gramCenterNum, gramCenterDen]
  have hlo : 8 * gramCenter ^ 3 - 6 * gramCenter - 1 < 0 := by
    norm_num [gramCenter, gramCenterNum, gramCenterDen]
  have hhi : 0 < 8 * (gramCenter + 1 / gramCenterDen) ^ 3 -
      6 * (gramCenter + 1 / gramCenterDen) - 1 := by
    norm_num [gramCenter, gramCenterNum, gramCenterDen]
  constructor
  · by_contra! hn
    have h := cubic_monotone hlow hn.le
    rw [gramCos_cubic] at h
    exact (not_lt_of_ge h) hlo
  · by_contra! hn
    have hu : 1 / 2 ≤ gramCenter + 1 / gramCenterDen := by
      norm_num [gramCenter, gramCenterNum, gramCenterDen]
    have h := cubic_monotone hu hn.le
    rw [gramCos_cubic] at h
    exact (not_lt_of_ge h) hhi

theorem realGram_psd_of_check {n den : ℕ} {A : Array (Array (ℤ × ℤ × ℤ))}
    {L : Array (Array ℤ)} (h : gramCheckAll n den A L = true) (hd : 0 < den) (hn : n ≤ 10000)
    (c : ℝ) (hlo : gramCenter ≤ c) (hhi : c ≤ gramCenter + 1 / gramCenterDen) :
    (realGram n den A c).PosSemidef := by
  let G := realGram n den A c
  let K := realFactor n L
  let δ : ℝ := 1 / shiftDen
  let ε : ℝ := 1 / errorDen
  let E := G - K * Kᵀ - δ • (1 : Matrix (Fin n) (Fin n) ℝ)
  have hden : (0 : ℝ) < den := by exact_mod_cast hd
  have hG : G.IsHermitian := by
    rw [Matrix.IsHermitian.ext_iff]
    intro i j
    have hentry := checkAll_entry h i j

    simp only [star_trivial, G, realGram]
    rw [hentry.1]
  have hK : (K * Kᵀ).PosSemidef := by
    rw [← Matrix.conjTranspose_eq_transpose_of_trivial]
    exact Matrix.posSemidef_self_mul_conjTranspose K
  have hE : E.IsHermitian := (hG.sub hK.1).sub (shift_isHermitian δ)
  have hbound (i j : Fin n) : |E i j| ≤ ε := by
    let v := (A[i.val]!)[j.val]!
    have hentry := checkAll_entry h i j
    change v = _ ∧ |v.2.1| ≤ 64 * (den : ℤ) ∧ |v.2.2| ≤ 64 * (den : ℤ) ∧
      |(v.1 : ℚ) / den + (v.2.1 : ℚ) / den * ((gramCenterNum : ℚ) / gramCenterDen) +
        (v.2.2 : ℚ) / den * ((gramCenterNum : ℚ) / gramCenterDen) ^ 2 -
        (factorDot n L i j : ℚ) / (factorDen : ℚ) ^ 2 -
        (if i = j then 1 / (shiftDen : ℚ) else 0)| ≤ 1 / (2 * (errorDen : ℚ)) at hentry
    have h1 : |(v.2.1 : ℝ) / den| ≤ 64 := by
      rw [abs_div, abs_of_pos hden, div_le_iff₀ hden]
      exact_mod_cast hentry.2.1
    have h2 : |(v.2.2 : ℝ) / den| ≤ 64 := by
      rw [abs_div, abs_of_pos hden, div_le_iff₀ hden]
      exact_mod_cast hentry.2.2.1
    have hdif : |c - gramCenter| ≤ 1 / (gramCenterDen : ℝ) := by
      rw [abs_of_nonneg (sub_nonneg.mpr hlo)]
      linarith
    have ht : 0 ≤ gramCenter := by norm_num [gramCenter, gramCenterNum, gramCenterDen]
    have hsum : |c + gramCenter| ≤ 2 := by
      rw [abs_of_nonneg (add_nonneg (ht.trans hlo) ht)]
      have hmax : gramCenter + 1 / (gramCenterDen : ℝ) + gramCenter ≤ 2 := by
        norm_num [gramCenter, gramCenterNum, gramCenterDen]
      linarith
    have hdif2 : |c ^ 2 - gramCenter ^ 2| ≤ 2 / (gramCenterDen : ℝ) := by
      rw [show c ^ 2 - gramCenter ^ 2 = (c - gramCenter) * (c + gramCenter) by ring, abs_mul]
      calc
        _ ≤ (1 / (gramCenterDen : ℝ)) * 2 :=
          mul_le_mul hdif hsum (abs_nonneg _) (by norm_num [gramCenterDen])
        _ = _ := by ring
    have hperturb : |gramValue den v c - gramValue den v gramCenter| ≤ ε / 2 := by
      rw [show gramValue den v c - gramValue den v gramCenter =
        ((v.2.1 : ℝ) / den) * (c - gramCenter) +
        ((v.2.2 : ℝ) / den) * (c ^ 2 - gramCenter ^ 2) by unfold gramValue; ring]
      refine (abs_add_le _ _).trans ?_
      simp only [abs_mul]
      calc
        _ ≤ 64 * (1 / (gramCenterDen : ℝ)) + 64 * (2 / (gramCenterDen : ℝ)) := by
          exact add_le_add
            (mul_le_mul h1 hdif (abs_nonneg _) (by norm_num))
            (mul_le_mul h2 hdif2 (abs_nonneg _) (by norm_num))
        _ ≤ _ := by norm_num [ε, gramCenterDen, errorDen]
    have hres : |gramValue den v gramCenter -
        (factorDot n L i j : ℝ) / (factorDen : ℝ) ^ 2 -
        (if i = j then 1 / (shiftDen : ℝ) else 0)| ≤ ε / 2 := by
      have hq := hentry.2.2.2
      unfold gramValue gramCenter ε
      rw [show 1 / (errorDen : ℝ) / 2 = 1 / (2 * (errorDen : ℝ)) by ring]
      by_cases hij : i = j
      · simp only [if_pos hij] at hq ⊢
        have hcast := (Rat.cast_le (K := ℝ)).mpr hq
        push_cast [Rat.cast_divInt] at hcast
        exact hcast
      · simp only [if_neg hij] at hq ⊢
        have hcast := (Rat.cast_le (K := ℝ)).mpr hq
        push_cast [Rat.cast_divInt] at hcast
        exact hcast
    have heval : E i j = gramValue den v c -
        (factorDot n L i j : ℝ) / (factorDen : ℝ) ^ 2 -
        (if i = j then 1 / (shiftDen : ℝ) else 0) := by
      simp only [E, G, realGram, K, Matrix.sub_apply, realFactor_mul_transpose, Matrix.smul_apply,
        Matrix.one_apply, smul_eq_mul, mul_ite, mul_one, mul_zero, δ, v]
    rw [heval, show gramValue den v c -
        (factorDot n L i j : ℝ) / (factorDen : ℝ) ^ 2 -
        (if i = j then 1 / (shiftDen : ℝ) else 0) =
        (gramValue den v c - gramValue den v gramCenter) +
        (gramValue den v gramCenter -
          (factorDot n L i j : ℝ) / (factorDen : ℝ) ^ 2 -
          (if i = j then 1 / (shiftDen : ℝ) else 0)) by ring]
    have habs := (abs_add_le _ _).trans (add_le_add hperturb hres)
    linarith
  have hε : 0 ≤ ε := by norm_num [ε, errorDen]
  have hδε : (n : ℝ) * ε ≤ δ := by
    have hnr : (n : ℝ) ≤ 10000 := by exact_mod_cast hn
    calc
      _ ≤ (10000 : ℝ) * ε := mul_le_mul_of_nonneg_right hnr hε
      _ = _ := by norm_num [δ, ε, errorDen, shiftDen]
  change G.PosSemidef
  rw [show G = K * Kᵀ + (δ • (1 : Matrix (Fin n) (Fin n) ℝ) + E) by dsimp [E]; abel]
  exact hK.add (psd_shift_of_small E hE δ ε hε hδε hbound)

/- The kernel checker uses integer comparisons with common denominators
and traverses each pair of Cholesky rows in order. -/
private def fastFactorDot (n : ℕ) (L : Array (Array ℤ)) (i j : Fin n) : ℤ :=
  (List.zipWith (· * ·) (L[i.val]!).toList (L[j.val]!).toList).sum

private theorem fastFactorDot_eq (n : ℕ) (L : Array (Array ℤ)) (i j : Fin n)
    (hi : (L[i.val]!).size = n) (hj : (L[j.val]!).size = n) :
    fastFactorDot n L i j = factorDot n L i j := by
  unfold fastFactorDot factorDot
  congr 1
  apply List.ext_getElem
  · simp [hi, hj]
  · intro k hk hk'
    have hkn : k < n := by simpa using hk'
    have hki : k < (L[i.val]!).size := by rw [hi]; exact hkn
    have hkj : k < (L[j.val]!).size := by rw [hj]; exact hkn
    simp [List.getElem_zipWith, getElem!_pos, hki, hkj]

private def gramScaledCenter (v : ℤ × ℤ × ℤ) : ℤ :=
  v.1 * (gramCenterDen : ℤ)^2 + v.2.1 * (gramCenterNum : ℤ) * gramCenterDen +
    v.2.2 * (gramCenterNum : ℤ)^2

private def gramScale (den : ℕ) : ℤ := (den : ℤ) * (gramCenterDen : ℤ)^2
private def factorScale : ℤ := (factorDen : ℤ)^2
private def shiftNumerator : ℤ := 10000000000000000000000000000

private def residualNumerator (n den : ℕ) (v : ℤ × ℤ × ℤ) (L : Array (Array ℤ))
    (i j : Fin n) : ℤ :=
  gramScaledCenter v * factorScale -
    gramScale den * (fastFactorDot n L i j + if i = j then shiftNumerator else 0)

private abbrev fastEntryOK (n den : ℕ) (A : Array (Array (ℤ × ℤ × ℤ)))
    (L : Array (Array ℤ)) (i j : Fin n) : Prop :=
  let v := (A[i.val]!)[j.val]!
  v = (A[j.val]!)[i.val]! ∧ |v.2.1| ≤ 64 * (den : ℤ) ∧ |v.2.2| ≤ 64 * (den : ℤ) ∧
    |residualNumerator n den v L i j| * (2 * (errorDen : ℤ)) ≤ gramScale den * factorScale

def gramFastRow (n den : ℕ) (A : Array (Array (ℤ × ℤ × ℤ)))
    (L : Array (Array ℤ)) (i : Fin n) : Bool :=
  (List.finRange n).all fun j => decide (fastEntryOK n den A L i j)

private theorem entryOK_of_fast {n den : ℕ} {A : Array (Array (ℤ × ℤ × ℤ))}
    {L : Array (Array ℤ)} (hd : 0 < den) (i j : Fin n)
    (hi : (L[i.val]!).size = n) (hj : (L[j.val]!).size = n)
    (h : fastEntryOK n den A L i j) : entryOK n den A L i j := by
  let v := (A[i.val]!)[j.val]!
  let t := (gramCenterNum : ℚ) / gramCenterDen
  let R := (v.1 : ℚ) / den + (v.2.1 : ℚ) / den * t + (v.2.2 : ℚ) / den * t ^ 2 -
    (factorDot n L i j : ℚ) / (factorDen : ℚ) ^ 2 -
    (if i = j then 1 / (shiftDen : ℚ) else 0)
  let D : ℚ := (gramScale den : ℚ) * (factorScale : ℚ)
  have hdq : (0 : ℚ) < den := by exact_mod_cast hd
  have hD : 0 < D := by
    dsimp [D, gramScale, factorScale, gramCenterDen, factorDen]
    push_cast
    positivity
  have heq : (residualNumerator n den v L i j : ℚ) = D * R := by
    unfold residualNumerator gramScaledCenter D R t
    rw [fastFactorDot_eq n L i j hi hj]
    by_cases hij : i = j <;> simp only [hij, if_true, if_false] <;>
      norm_num [gramScale, factorScale, gramCenterDen, gramCenterNum, factorDen, shiftDen,
        shiftNumerator] <;> field_simp <;> ring
  have hq : |(residualNumerator n den v L i j : ℚ)| * (2 * (errorDen : ℚ)) ≤ D := by
    have hh := (Int.cast_le (R := ℚ)).mpr h.2.2.2
    push_cast at hh
    exact hh
  rw [heq, abs_mul, abs_of_pos hD] at hq
  refine ⟨h.1, h.2.1, h.2.2.1, ?_⟩
  change |R| ≤ 1 / (2 * (errorDen : ℚ))
  rw [le_div_iff₀ (by norm_num [errorDen])]
  apply le_of_mul_le_mul_left ?_ hD
  rw [← mul_assoc, mul_one]
  exact hq

theorem gramCheckAll_of_fast {n den : ℕ} {A : Array (Array (ℤ × ℤ × ℤ))}
    {L : Array (Array ℤ)} (hd : 0 < den)
    (hSize : ∀ i : Fin n, (L[i.val]!).size = n)
    (hRows : ∀ i : Fin n, gramFastRow n den A L i = true) :
    gramCheckAll n den A L = true := by
  apply List.all_eq_true.mpr
  intro i _
  apply List.all_eq_true.mpr
  intro j hj
  exact decide_eq_true (entryOK_of_fast hd i j (hSize i) (hSize j)
    (of_decide_eq_true (List.all_eq_true.mp (hRows i) j hj)))

end FourOutcomeTriple







