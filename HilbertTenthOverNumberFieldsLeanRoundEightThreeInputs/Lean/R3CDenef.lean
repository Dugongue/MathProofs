import Mathproof.H10NumberFields.R3CDenefCore
import Mathproof.H10NumberFields.R2CIntDioph
import Mathlib.NumberTheory.NumberField.Cyclotomic.Three
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings

/-!
# `R2C.Gap_Prop42_Denef` discharged

`R2C.Gap_Prop42_Denef` says: in the index model of §4 of arXiv 2612.08971 (indices `ℤ × ℤ ≅ ℤ[ζ₃]`
coded by points `[n]P₀`, with the squaring relation of Proposition 4.1 assumed Diophantine), the
integer indices form a Diophantine set. This is Denef's theorem "`ℤ` is Diophantine in `ℤ[ζ₃]`"
read through the ring model.

Proof.
* `K₃ = ℚ(ζ₃)` (Mathlib `CyclotomicField 3 ℚ`) is imaginary quadratic, and `φ : ℤ × ℤ → 𝓞 K₃`,
  `(u, v) ↦ u + v η` (with `η = ζ₃` as an integer) is a bijection that turns `+` and `eisMul` into
  ring operations (`φ_add`, `φ_mul`, `φ_injective`, `φ_surjective`).
* Addition (handoff) and multiplication (`R2C.mulRel`, from squaring) of indices are Diophantine,
  so for every `q ∈ ℤ[X_σ]` the relation `φ(n_out) = q(φ(n_σ))` is Diophantine (`polyEis`).
  Index nonvanishing is Diophantine through the "point at infinity" flag of the code (`ne_zero`).
* `R3C.Shl.int_iff_system` (Denef–Lipshitz, copied from PaperLib) describes `ℤ ⊆ 𝓞 K₃` by five
  integer polynomial conditions, one of them `≠ 0`. Transporting it through `φ` gives the gap.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3C

open Manin72Full.Dioph MvPolynomial L4 NumberField

/-! ### The Eisenstein integers as `𝓞 ℚ(ζ₃)` -/

/-- `ℚ(ζ₃)`. -/
abbrev K₃ : Type := CyclotomicField 3 ℚ

instance K₃_cyc : IsCyclotomicExtension {3} ℚ K₃ :=
  haveI : NeZero ((3 : ℕ) : ℚ) := ⟨by norm_num⟩
  CyclotomicField.isCyclotomicExtension 3 ℚ

instance K₃_numberField : NumberField K₃ := IsCyclotomicExtension.numberField {3} ℚ K₃

theorem hζ₃ : IsPrimitiveRoot (IsCyclotomicExtension.zeta 3 ℚ K₃) 3 :=
  IsCyclotomicExtension.zeta_spec 3 ℚ K₃

/-- `ζ₃` as an algebraic integer. -/
noncomputable def η : 𝓞 K₃ := hζ₃.toInteger

theorem η_sq : η ^ 2 + η + 1 = 0 :=
  IsCyclotomicExtension.Rat.Three.eta_sq_add_eta_add_one hζ₃

theorem K₃_nrRealPlaces : InfinitePlace.nrRealPlaces K₃ = 0 :=
  IsCyclotomicExtension.Rat.nrRealPlaces_eq_zero (n := 3) K₃ (by norm_num)

theorem K₃_nrComplexPlaces : InfinitePlace.nrComplexPlaces K₃ ≤ 1 := by
  have h := IsCyclotomicExtension.Rat.nrComplexPlaces_eq_totient_div_two (n := 3) (K := K₃)
  rw [Nat.totient_prime Nat.prime_three] at h
  omega

/-- The ring model of indices. -/
noncomputable def φ (n : ℤ × ℤ) : 𝓞 K₃ := (n.1 : 𝓞 K₃) + (n.2 : 𝓞 K₃) * η

theorem φ_add (p q : ℤ × ℤ) : φ (p + q) = φ p + φ q := by
  simp only [φ, Prod.fst_add, Prod.snd_add, Int.cast_add]; ring

theorem φ_mul (p q : ℤ × ℤ) : φ (eisMul p q) = φ p * φ q := by
  simp only [φ, eisMul, Int.cast_sub, Int.cast_mul, Int.cast_add]
  linear_combination (-(p.2 : 𝓞 K₃) * (q.2 : 𝓞 K₃)) * η_sq

theorem φ_int (a : ℤ) : φ (a, 0) = (a : 𝓞 K₃) := by simp [φ]

theorem φ_zero : φ 0 = 0 := by simp [φ]

theorem φ_eq_zero {p : ℤ × ℤ} (h : φ p = 0) : p = 0 := by
  obtain ⟨u, v⟩ := p
  simp only [φ] at h
  have hN : ((u ^ 2 - u * v + v ^ 2 : ℤ) : 𝓞 K₃) = 0 := by
    push_cast
    linear_combination ((u : 𝓞 K₃) - v - v * η) * h + (v : 𝓞 K₃) ^ 2 * η_sq
  have hN' : u ^ 2 - u * v + v ^ 2 = 0 := by exact_mod_cast hN
  have hv : v ^ 2 = 0 := by nlinarith [sq_nonneg (2 * u - v), sq_nonneg v]
  have hv0 : v = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp hv
  subst hv0
  have hu : u ^ 2 = 0 := by nlinarith
  have hu0 : u = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp hu
  subst hu0
  rfl

theorem φ_injective : Function.Injective φ := by
  intro p q h
  have : φ (p - q) = 0 := by
    have e : p - q + q = p := sub_add_cancel p q
    have h2 := φ_add (p - q) q
    rw [e, h] at h2
    linear_combination -h2
  exact sub_eq_zero.mp (φ_eq_zero this)

theorem φ_surjective : Function.Surjective φ := by
  intro x
  let pb := hζ₃.integralPowerBasis
  have hd : pb.dim = 2 := by
    simp only [pb, IsPrimitiveRoot.integralPowerBasis_dim, Nat.totient_prime Nat.prime_three]
  have hgen : pb.gen = η := IsPrimitiveRoot.integralPowerBasis_gen hζ₃
  have hsum := pb.basis.sum_repr x
  simp only [PowerBasis.coe_basis, hgen] at hsum
  have key : ∀ (d : ℕ) (_ : d = 2) (c : Fin d → ℤ), ∃ p : ℤ × ℤ,
      φ p = ∑ i : Fin d, c i • η ^ (i : ℕ) := by
    intro d hd c
    subst hd
    refine ⟨(c 0, c 1), ?_⟩
    simp [φ, Fin.sum_univ_two, zsmul_eq_mul]
  obtain ⟨p, hp⟩ := key pb.dim hd (pb.basis.repr x)
  exact ⟨p, hp.trans hsum⟩

theorem φ_int_iff (n : ℤ × ℤ) : (∃ z : ℤ, (z : 𝓞 K₃) = φ n) ↔ n.2 = 0 := by
  constructor
  · rintro ⟨z, hz⟩
    rw [← φ_int] at hz
    have := φ_injective hz
    rw [← this]
  · intro h
    refine ⟨n.1, ?_⟩
    rw [← φ_int]
    congr 1
    ext <;> simp [h]

/-! ### Diophantine calculus on indices through `φ` -/

section Calc

variable {K : Type} [Field K] [NumberField K]

/-- Index nonvanishing is Diophantine: `[n]P₀ ≠ O` iff the flag coordinate of its code is `0`. -/
theorem ne_zero (D : CurveData K) :
    IdxDioph D.ptCode (Fin 1) Empty (fun n _ => n 0 ≠ 0) := by
  have hΛ := R2A.CurveData'.codeDioph D
  have hQ : DiophPred (fun v : (Fin 1 × Fin D.L) ⊕ Empty → K =>
      v (Sum.inl (0, Fin.last (D.m + D.m))) = 0) :=
    DiophPred.eq (IsPolyFun.var _) (IsPolyFun.const 0)
  refine IdxDioph.congr (fun n _ => ?_) (IdxDioph.of_diophPred (τ := Empty) hΛ hQ)
  simp only [Sum.elim_inl]
  have h0 : eisPoint D.P₀ D.Q₀ 0 = 0 := by simp [eisPoint]
  by_cases hn : n 0 = 0
  · rw [hn]
    simp only [CurveData.ptCode, h0, ne_eq, not_true_eq_false, iff_false]
    show ¬ pointCode D.basis (0 : (curveE D.a).Point) (Fin.last (D.m + D.m)) = 0
    simp [pointCode]
  · simp only [ne_eq, hn, not_false_eq_true, iff_true, CurveData.ptCode]
    rcases hP : eisPoint D.P₀ D.Q₀ (n 0) with _ | ⟨x, y, h⟩
    · exact absurd (D.pt_injective (hP.trans h0.symm)) hn
    · simp [pointCode]

/-- Integer polynomial relations on arbitrary indices, through `φ`. -/
theorem polyEis (D : CurveData K)
    (hsq : IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)))
    {σ : Type} [Fintype σ] (q : MvPolynomial σ ℤ) :
    IdxDioph D.ptCode (σ ⊕ Unit) Empty (fun n _ =>
      φ (n (Sum.inr ())) = eval₂ (Int.castRingHom (𝓞 K₃)) (fun s => φ (n (Sum.inl s))) q) := by
  have hinj := D.ptCode_injective
  have hΛ := R2A.CurveData'.codeDioph D
  have hadd := R2A.CurveData'.addRel D
  have hmul := R2C.mulRel D hsq
  induction q using MvPolynomial.induction_on with
  | C a =>
    refine IdxDioph.congr (fun n _ => ?_)
      (IdxDioph.eq_const (τ := Empty) hinj hΛ (Sum.inr () : σ ⊕ Unit) (a, 0))
    rw [eval₂_C, eq_intCast, ← φ_int]
    exact ⟨fun h => by rw [h], fun h => φ_injective h⟩
  | add p q hp hq =>
    let fP : σ ⊕ Unit → (σ ⊕ Unit) ⊕ Fin 2 := Sum.elim (fun s => Sum.inl (Sum.inl s))
      (fun _ => Sum.inr 0)
    let fQ : σ ⊕ Unit → (σ ⊕ Unit) ⊕ Fin 2 := Sum.elim (fun s => Sum.inl (Sum.inl s))
      (fun _ => Sum.inr 1)
    have A := IdxDioph.comap_idx hinj hΛ fP hp
    have B := IdxDioph.comap_idx hinj hΛ fQ hq
    have Cd := IdxDioph.comap_idx hinj hΛ
      (![Sum.inr 0, Sum.inr 1, Sum.inl (Sum.inr ())] : Fin 3 → (σ ⊕ Unit) ⊕ Fin 2) hadd
    have hall := IdxDioph.exists_idx (κ := Fin 2) (A.and hinj (B.and hinj Cd))
    refine IdxDioph.congr (fun n _ => ?_) hall
    simp only [Function.comp_apply, fP, fQ, Sum.elim_inl, Sum.elim_inr, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    constructor
    · rintro ⟨m, h1, h2, h3⟩
      rw [h3, φ_add, h1, h2, eval₂_add]
    · intro h
      obtain ⟨m0, hm0⟩ := φ_surjective (eval₂ (Int.castRingHom (𝓞 K₃)) (fun s => φ (n (Sum.inl s))) p)
      obtain ⟨m1, hm1⟩ := φ_surjective (eval₂ (Int.castRingHom (𝓞 K₃)) (fun s => φ (n (Sum.inl s))) q)
      refine ⟨![m0, m1], hm0, hm1, φ_injective ?_⟩
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
      rw [h, φ_add, hm0, hm1, eval₂_add]
  | mul_X p s hp =>
    let fP : σ ⊕ Unit → (σ ⊕ Unit) ⊕ Fin 1 := Sum.elim (fun s => Sum.inl (Sum.inl s))
      (fun _ => Sum.inr 0)
    have A := IdxDioph.comap_idx hinj hΛ fP hp
    have Cm := IdxDioph.comap_idx hinj hΛ
      (![Sum.inr 0, Sum.inl (Sum.inl s), Sum.inl (Sum.inr ())] : Fin 3 → (σ ⊕ Unit) ⊕ Fin 1) hmul
    have hall := IdxDioph.exists_idx (κ := Fin 1) (A.and hinj Cm)
    refine IdxDioph.congr (fun n _ => ?_) hall
    simp only [Function.comp_apply, fP, Sum.elim_inl, Sum.elim_inr, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    constructor
    · rintro ⟨m, h1, h2⟩
      rw [h2, φ_mul, h1, eval₂_mul, eval₂_X]
    · intro h
      obtain ⟨m0, hm0⟩ := φ_surjective (eval₂ (Int.castRingHom (𝓞 K₃)) (fun s => φ (n (Sum.inl s))) p)
      refine ⟨![m0], hm0, φ_injective ?_⟩
      simp only [Matrix.cons_val_fin_one]
      rw [h, φ_mul, hm0, eval₂_mul, eval₂_X]

end Calc

/-! ### Denef's system, transported -/

/-- The five conditions of `Shl.int_iff_system`. -/
def Sys (e : ℕ) (U : 𝓞 K₃) (u : Fin 6 → 𝓞 K₃) : Prop :=
  u 0 ^ 2 - 3 * u 1 ^ 2 = 1 ∧
  u 2 ^ 2 - 3 * u 3 ^ 2 = 1 ∧
  Shl.pow3Y e (u 0) (u 1) ≠ 0 ∧
  Shl.pow3Y e (u 0) (u 1) = (2 * (4 * U + 1) ^ 2 + 1) * u 5 ∧
  Shl.pow3Y e (u 2) (u 3) = Shl.pow3Y e (u 0) (u 1) * (2 * U + 1 - u 4 * Shl.pow3Y e (u 0) (u 1))

/-- Variables: `inl 0` is `U`, `inr j` is `u j`. -/
abbrev Var : Type := Fin 1 ⊕ Fin 6

/-- The five polynomials (each condition reads `qᵢ = 0`, except `q₂ ≠ 0`). -/
noncomputable def qs (e : ℕ) : Fin 5 → MvPolynomial Var ℤ :=
  let U : MvPolynomial Var ℤ := X (Sum.inl 0)
  let u : Fin 6 → MvPolynomial Var ℤ := fun j => X (Sum.inr j)
  ![u 0 ^ 2 - 3 * u 1 ^ 2 - 1,
    u 2 ^ 2 - 3 * u 3 ^ 2 - 1,
    Shl.pow3Y e (u 0) (u 1),
    Shl.pow3Y e (u 0) (u 1) - (2 * (4 * U + 1) ^ 2 + 1) * u 5,
    Shl.pow3Y e (u 2) (u 3) - Shl.pow3Y e (u 0) (u 1) * (2 * U + 1 - u 4 * Shl.pow3Y e (u 0) (u 1))]

theorem eval_pow3Y (V : Var → 𝓞 K₃) (e : ℕ) (a b : Var) :
    eval₂ (Int.castRingHom (𝓞 K₃)) V (Shl.pow3Y e (X a) (X b)) = Shl.pow3Y e (V a) (V b) := by
  have := Shl.map_pow3Y (eval₂Hom (Int.castRingHom (𝓞 K₃)) V) e (X a) (X b)
  simpa using this

theorem sys_iff (e : ℕ) (V : Var → 𝓞 K₃) :
    (eval₂ (Int.castRingHom (𝓞 K₃)) V (qs e 0) = 0 ∧
      eval₂ (Int.castRingHom (𝓞 K₃)) V (qs e 1) = 0 ∧
      eval₂ (Int.castRingHom (𝓞 K₃)) V (qs e 2) ≠ 0 ∧
      eval₂ (Int.castRingHom (𝓞 K₃)) V (qs e 3) = 0 ∧
      eval₂ (Int.castRingHom (𝓞 K₃)) V (qs e 4) = 0) ↔
    Sys e (V (Sum.inl 0)) (fun j => V (Sum.inr j)) := by
  simp only [qs, Sys, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val, Matrix.head_cons, Matrix.tail_cons, eval₂_sub, eval₂_add, eval₂_mul,
    eval₂_pow, eval₂_X, eval₂_one, eval₂_ofNat, eval_pow3Y, sub_eq_zero]

/-- **`R2C.Gap_Prop42_Denef` is proved.** -/
theorem gap_prop42_denef_proved : R2C.Gap_Prop42_Denef := by
  intro K _ _ D hsq
  obtain ⟨e, -, he⟩ := Shl.int_iff_system K₃_nrRealPlaces K₃_nrComplexPlaces
  have hinj := D.ptCode_injective
  have hΛ := R2A.CurveData'.codeDioph D.toCurveData
  -- indices: `inl 0` is `n`, `inr (inl j)` is `u j`, `inr (inr i)` is the value of `qᵢ`
  let ι : Type := Fin 1 ⊕ (Fin 6 ⊕ Fin 5)
  let g : Var → ι := Sum.elim Sum.inl (fun j => Sum.inr (Sum.inl j))
  let fq : Fin 5 → Var ⊕ Unit → ι := fun i => Sum.elim g (fun _ => Sum.inr (Sum.inr i))
  have P : ∀ i : Fin 5, IdxDioph D.ptCode ι Empty (fun N _ =>
      φ (N (Sum.inr (Sum.inr i))) =
        eval₂ (Int.castRingHom (𝓞 K₃)) (fun s => φ (N (g s))) (qs e i)) := fun i =>
    IdxDioph.comap_idx hinj hΛ (fq i) (polyEis D.toCurveData hsq (qs e i))
  have Z : ∀ i : Fin 5, IdxDioph D.ptCode ι Empty (fun N _ => N (Sum.inr (Sum.inr i)) = 0) :=
    fun i => IdxDioph.eq_const hinj hΛ _ 0
  have NZ : IdxDioph D.ptCode ι Empty (fun N _ => N (Sum.inr (Sum.inr 2)) ≠ 0) :=
    IdxDioph.comap_idx hinj hΛ (fun _ : Fin 1 => (Sum.inr (Sum.inr 2) : ι)) (ne_zero D.toCurveData)
  have hall := IdxDioph.exists_idx (κ := Fin 6 ⊕ Fin 5)
    ((P 0).and hinj ((Z 0).and hinj ((P 1).and hinj ((Z 1).and hinj ((P 2).and hinj
      (NZ.and hinj ((P 3).and hinj ((Z 3).and hinj ((P 4).and hinj (Z 4))))))))))
  refine IdxDioph.congr (fun n _ => ?_) hall
  rw [← φ_int_iff, he]
  constructor
  · rintro ⟨m, h0, z0, h1, z1, h2, nz, h3, z3, h4, z4⟩
    refine ⟨fun j => φ (m (Sum.inl j)), ?_⟩
    have := (sys_iff e (fun s => φ (Sum.elim n m (g s)))).mp ⟨?_, ?_, ?_, ?_, ?_⟩
    · exact this
    · rw [← h0, z0, φ_zero]
    · rw [← h1, z1, φ_zero]
    · rw [← h2]; exact fun h => nz (φ_eq_zero h)
    · rw [← h3, z3, φ_zero]
    · rw [← h4, z4, φ_zero]
  · rintro ⟨u, hu⟩
    let V : Var → 𝓞 K₃ := Sum.elim (fun _ => φ (n 0)) u
    have hs := (sys_iff e V).mpr hu
    have hV : ∀ i, ∃ p : ℤ × ℤ, φ p = eval₂ (Int.castRingHom (𝓞 K₃)) V (qs e i) :=
      fun i => φ_surjective _
    choose w hw using hV
    choose c hc using fun j => φ_surjective (u j)
    have hVg : ∀ s : Var, φ (Sum.elim n (Sum.elim c w) (g s)) = V s := by
      rintro (s | s)
      · fin_cases s; rfl
      · exact hc s
    have hVg' : (fun s => φ (Sum.elim n (Sum.elim c w) (g s))) = V := funext hVg
    obtain ⟨s0, s1, s2, s3, s4⟩ := hs
    refine ⟨Sum.elim c w, ?_, φ_eq_zero ((hw 0).trans s0), ?_, φ_eq_zero ((hw 1).trans s1), ?_,
      fun h => s2 ?_, ?_, φ_eq_zero ((hw 3).trans s3), ?_, φ_eq_zero ((hw 4).trans s4)⟩
    · convert hw 0 using 2 <;> first | rfl | exact hVg'
    · convert hw 1 using 2 <;> first | rfl | exact hVg'
    · convert hw 2 using 2 <;> first | rfl | exact hVg'
    · have h' : w 2 = 0 := h
      rw [← hw 2, h', φ_zero]
    · convert hw 3 using 2 <;> first | rfl | exact hVg'
    · convert hw 4 using 2 <;> first | rfl | exact hVg'

end R3C
end H10NumberFields

#print axioms H10NumberFields.R3C.gap_prop42_denef_proved
