import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import Mathproof.Quantum.FourOutcomeSharpnessData

open Matrix
open scoped BigOperators Matrix ComplexConjugate ComplexOrder MatrixOrder

namespace FourOutcomeTriple.Sharpness

abbrev Op := Matrix (Fin 8) (Fin 8) ℂ

private def complexify : Matrix (Fin 8) (Fin 8) GaussianInt →+* Op :=
  GaussianInt.toComplex.mapMatrix

private lemma complexify_star (M : Matrix (Fin 8) (Fin 8) GaussianInt) :
    complexify Mᴴ = (complexify M)ᴴ := by
  ext i j
  exact GaussianInt.toComplex_star _

private noncomputable def scaledP (x : Fin 3) (a : Fin 4) : Op :=
  complexify (intP x a)

/-- The witness triple on the eight-dimensional space. -/
noncomputable def A (x : Fin 3) (a : Fin 4) : Op :=
  (1 / 4 : ℂ) • scaledP x a

private lemma scaledP_star (x : Fin 3) (a : Fin 4) :
    (scaledP x a)ᴴ = scaledP x a := by
  rw [scaledP, ← complexify_star, intP_hermitian]

private lemma four_mul (M : Op) : 4 * M = (4 : ℂ) • M := by
  rw [Algebra.smul_def]
  congr 1

theorem A_star (x : Fin 3) (a : Fin 4) : (A x a)ᴴ = A x a := by
  simp [A, Matrix.conjTranspose_smul, scaledP_star]

theorem A_mul_self (x : Fin 3) (a : Fin 4) : A x a * A x a = A x a := by
  have h : scaledP x a * scaledP x a = (4 : ℂ) • scaledP x a := by
    simpa [pow_two, scaledP, map_ofNat, four_mul] using congrArg complexify (intP_sq x a)
  rw [A, smul_mul_smul_comm, h, smul_smul]
  congr 1
  norm_num

theorem A_psd (x : Fin 3) (a : Fin 4) : (A x a).PosSemidef := by
  simpa [A_star, A_mul_self] using Matrix.posSemidef_conjTranspose_mul_self (A x a)

theorem A_sum (x : Fin 3) : ∑ a, A x a = 1 := by
  change (∑ a, (1 / 4 : ℂ) • complexify (intP x a)) = 1
  rw [← Finset.smul_sum, ← map_sum, intP_sum, map_ofNat]
  rw [← mul_one (4 : Op), four_mul, smul_smul]
  norm_num

theorem A_trace (x : Fin 3) (a : Fin 4) : (A x a).trace = 2 := by
  have h : (scaledP x a).trace = 8 := by
    change (complexify (intP x a)).trace = 8
    rw [show (complexify (intP x a)).trace = GaussianInt.toComplex (intP x a).trace by
      simp only [Matrix.trace, map_sum]
      rfl]
    rw [intP_trace, map_ofNat]
  rw [A, Matrix.trace_smul, h, smul_eq_mul]
  norm_num

private lemma map_quartic {R T : Type*} [Ring R] [Ring T] (f : R →+* T) (r : R) :
    f (quartic r) = quartic (f r) := by
  simp [quartic, map_ofNat]

theorem cos_cubic :
    8 * Real.cos (Real.pi / 9) ^ 3 - 6 * Real.cos (Real.pi / 9) - 1 = 0 := by
  have h := Real.cos_three_mul (Real.pi / 9)
  rw [show 3 * (Real.pi / 9) = Real.pi / 3 by ring, Real.cos_pi_div_three] at h
  nlinarith

theorem cos_gt_half : 1 / 2 < Real.cos (Real.pi / 9) := by
  rw [← Real.cos_pi_div_three]
  exact Real.cos_lt_cos_of_nonneg_of_le_pi (by positivity)
    (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])

private lemma quartic_real_bound {c t : ℝ}
    (hc : 1 / 2 < c) (hroot : 8*c^3 - 6*c - 1 = 0) (ht : quartic t = 0) :
    t ≤ 4 * (1 + c) := by
  by_contra! h
  let d : ℝ := 4 * (1 + c)
  let u : ℝ := t - d
  have hd : d ^ 3 - 12 * d ^ 2 + 36 * d - 24 = 0 := by
    dsimp [d]
    nlinarith
  have hu : 0 < u := by dsimp [u, d]; linarith
  have hcd : 0 < (c - 1 / 2) * (c + 1 / 2) :=
    mul_pos (by linarith) (by linarith)
  have hb : 0 < 3*d^2 - 24*d + 36 := by dsimp [d]; nlinarith
  have ha : 0 < 3*d - 12 := by dsimp [d]; linarith
  have ht' : 0 < t := by linarith
  have hp : 0 < u ^ 3 + (3*d - 12) * u ^ 2 + (3*d^2 - 24*d + 36) * u :=
    add_pos (add_pos (pow_pos hu 3) (mul_pos ha (pow_pos hu 2))) (mul_pos hb hu)
  have he : quartic t =
      (u ^ 3 + (3*d - 12) * u ^ 2 + (3*d^2 - 24*d + 36) * u) * t := by
    unfold quartic
    dsimp [u]
    linear_combination t * hd
  exact (ne_of_gt (mul_pos hp ht')) (he ▸ ht)

private lemma psd_scaled_sub_of_quartic {M : Op}
    (hM : M.IsHermitian) (hq : quartic M = 0) {c : ℝ}
    (hc : 1 / 2 < c) (hroot : 8*c^3 - 6*c - 1 = 0) :
    ((4 * (1+c) : ℝ) • (1 : Op) - M).PosSemidef := by
  let U := hM.eigenvectorUnitary
  let e := Unitary.conjStarAlgAut ℂ Op U
  let v : Fin 8 → ℂ := fun i => (hM.eigenvalues i : ℂ)
  let f : (Fin 8 → ℂ) →+* Op :=
    e.toAlgEquiv.toRingEquiv.toRingHom.comp (Matrix.diagonalRingHom (Fin 8) ℂ)
  have hv : f v = M := hM.spectral_theorem.symm
  have hf : Function.Injective f := e.injective.comp Matrix.diagonal_injective
  have hz : quartic v = 0 := hf (by rw [map_quartic, hv, hq, map_zero])
  have hbound (i : Fin 8) : hM.eigenvalues i ≤ 4 * (1 + c) := by
    apply quartic_real_bound hc hroot
    apply Complex.ofReal_injective
    change Complex.ofRealHom (quartic (hM.eigenvalues i)) = Complex.ofRealHom 0
    rw [map_quartic, map_zero]
    exact congrFun hz i
  let w : Fin 8 → ℂ := fun i => ((4 * (1 + c) - hM.eigenvalues i : ℝ) : ℂ)
  have hw : (Matrix.diagonal w).PosSemidef := Matrix.PosSemidef.diagonal
    (fun i => (RCLike.ofReal_nonneg (K := ℂ)).mpr (sub_nonneg.mpr (hbound i)))
  have he : (4 * (1 + c) : ℝ) • (1 : Op) - M = e (Matrix.diagonal w) := by
    rw [← hv]
    change (4 * (1 + c) : ℝ) • (1 : Op) - e (Matrix.diagonal v) = _
    rw [show (4 * (1 + c) : ℝ) • (1 : Op) =
      e ((4 * (1 + c) : ℝ) • (1 : Op)) by
        rw [RCLike.real_smul_eq_coe_smul (K := ℂ), map_smul, map_one]]
    rw [← map_sub]
    congr 1
    ext i j
    by_cases h : i = j
    · subst j; simp [v, w, Matrix.diagonal_apply_eq, Matrix.smul_apply]
    · simp [v, w, Matrix.diagonal_apply_ne _ h, Matrix.one_apply_ne h]
  rw [he]
  change (Unitary.conjStarAlgAut ℂ Op U (Matrix.diagonal w)).PosSemidef
  rw [Unitary.conjStarAlgAut_apply]
  exact hw.mul_mul_conjTranspose_same (U : Op)

private lemma sum_selected (o : Outcome) :
    ∑ x, A x (pick x o) = (1 / 4 : ℂ) • complexify (intS o) := by
  simp [Fin.sum_univ_succ, A, pick, intS, scaledP, smul_add, add_assoc]

private lemma selected_le (o : Outcome) {c : ℝ}
    (hc : 1 / 2 < c) (hroot : 8*c^3 - 6*c - 1 = 0) :
    ((1 + c : ℝ) • (1 : Op) - ∑ x, A x (pick x o)).PosSemidef := by
  let M := complexify (intS o)
  have hM : M.IsHermitian := by
    change Mᴴ = M
    unfold M
    rw [← complexify_star]
    simp [intS, intP_hermitian]
  have hq : quartic M = 0 := by
    change quartic (complexify (intS o)) = 0
    rw [← map_quartic, intS_quartic, map_zero]
  have hp := (psd_scaled_sub_of_quartic hM hq hc hroot).smul
    (show (0 : ℝ) ≤ 1 / 4 by norm_num)
  rw [sum_selected]
  change ((1+c : ℝ) • (1 : Op) - (1/4 : ℂ) • M).PosSemidef
  rw [show (1/4 : ℂ) • M = (1/4 : ℝ) • M by
    rw [RCLike.real_smul_eq_coe_smul (K := ℂ)]; norm_num]
  simpa [smul_sub, smul_smul] using hp

private def reTrace : Op →+ ℝ :=
  Complex.reAddGroupHom.comp (Matrix.traceAddMonoidHom (Fin 8) ℂ)

private lemma reTrace_apply (M : Op) : reTrace M = M.trace.re := rfl

private lemma reTrace_smul (r : ℝ) (M : Op) : reTrace (r • M) = r * reTrace M := by
  rw [reTrace_apply, reTrace_apply, Matrix.trace_smul, Complex.smul_re, smul_eq_mul]

private lemma reTrace_mul_nonneg {X Y : Op} (hX : X.PosSemidef) (hY : Y.PosSemidef) :
    0 ≤ reTrace (X * Y) := by
  obtain ⟨B, hB⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hX.nonneg
  rw [reTrace_apply, hB, Matrix.mul_assoc, Matrix.trace_mul_comm]
  exact (RCLike.nonneg_iff.mp (hY.mul_mul_conjTranspose_same B).trace_nonneg).1

/-- Any parent witnessing a visibility for the explicit triple must lie below the
universal threshold. A marginal is indexed by the selected outcome at a setting. -/
theorem upper_bound {c η : ℝ} (hc : 1 / 2 < c) (hroot : 8*c^3 - 6*c - 1 = 0)
    (G : Outcome → Op) (hG : ∀ o, (G o).PosSemidef) (hGsum : ∑ o, G o = 1)
    (hm : ∀ x a, ((∑ o, if pick x o = a then G o else 0) - η • A x a).PosSemidef) :
    η ≤ (1 + c) / 3 := by
  let b : Fin 3 → Fin 4 → ℝ := fun x a =>
    reTrace (A x a * (∑ o, if pick x o = a then G o else 0))
  let t : Outcome → ℝ := fun o => reTrace ((∑ x, A x (pick x o)) * G o)
  have hleft (x : Fin 3) (a : Fin 4) : 2 * η ≤ b x a := by
    have h := reTrace_mul_nonneg (A_psd x a) (hm x a)
    have hA : reTrace (A x a) = 2 := by rw [reTrace_apply, A_trace]; norm_num
    rw [mul_sub, map_sub, mul_smul_comm, A_mul_self, reTrace_smul, hA] at h
    change 0 ≤ b x a - η * 2 at h
    linarith
  have hright (o : Outcome) : t o ≤ (1 + c) * reTrace (G o) := by
    have h := reTrace_mul_nonneg (selected_le o hc hroot) (hG o)
    rw [sub_mul, map_sub, smul_mul_assoc, one_mul, reTrace_smul] at h
    change 0 ≤ (1+c)*reTrace (G o) - t o at h
    linarith
  have hswap : (∑ x, ∑ a, b x a) = ∑ o, t o := by
    simp only [b, t, Finset.mul_sum, Finset.sum_mul, map_sum, mul_zero,
      apply_ite, map_zero]
    calc
      _ = ∑ x : Fin 3, ∑ o : Outcome, reTrace (A x (pick x o) * G o) := by
        apply Finset.sum_congr rfl
        intro x _
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro o _
        simp
      _ = _ := Finset.sum_comm
  have hl : 24 * η ≤ ∑ x, ∑ a, b x a := by
    have h : (∑ (_ : Fin 3), ∑ (_ : Fin 4), 2 * η) ≤ ∑ x, ∑ a, b x a :=
      Finset.sum_le_sum fun x _ => Finset.sum_le_sum fun a _ => hleft x a
    norm_num at h
    linarith
  have hr : (∑ o, t o) ≤ 8 * (1 + c) := by
    calc
      _ ≤ ∑ o, (1 + c) * reTrace (G o) := Finset.sum_le_sum fun o _ => hright o
      _ = _ := by rw [← Finset.mul_sum, ← map_sum, hGsum, reTrace_apply, Matrix.trace_one]; norm_num; ring
  linarith

#print axioms upper_bound

end FourOutcomeTriple.Sharpness
