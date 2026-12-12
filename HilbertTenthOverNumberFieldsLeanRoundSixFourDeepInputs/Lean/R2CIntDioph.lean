import Mathproof.H10NumberFields.R2CProp42

/-!
# `Gap_Prop42_IntDioph` from Denef alone

`gap_prop42_intDioph_of_denef : Gap_Prop42_Denef → Gap_Prop42_IntDioph`.

Given the Diophantine squaring relation (Proposition 4.1) and the handoff's addition relation,
multiplication of indices is Diophantine (`(u + v)² - u² - v² = 2uv`, doubling injective), hence
every integer polynomial relation on integer indices is Diophantine (`polyRel`), and with Denef's
`ℤ ⊆ O` every `ℤ`-Diophantine set is Diophantine on integer indices. This is the "ring model"
paragraph at the end of §4.1 and the first paragraph of §4.2 of arXiv 2612.08971. What remains is
Denef's theorem itself (`Gap_Prop42_Denef`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2C

open Manin72Full.Dioph MvPolynomial L4

/-- **Sub-gap: Denef** [Den75] (arXiv 2612.08971 §4.2: "The set `ℤ` is Diophantine in `O` by
Denef [Den75], so `Λ_ℤ` is now Diophantine in `Λ`"), read through the Diophantine ring model of
`O = ℤ[ζ₃]` on `Λ` (squaring from Proposition 4.1, addition from the handoff): the integer indices
`{[u]P₀ : u ∈ ℤ}` form a Diophantine subset of `Λ`. -/
def Gap_Prop42_Denef : Prop :=
  ∀ (K : Type) [Field K] [NumberField K] (D : Sec3Handoff K),
    IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)) →
    IdxDioph D.ptCode (Fin 1) Empty (fun n _ => (n 0).2 = 0)

section Calculus

variable {K : Type} [Field K] {N : ℕ} {code : ℤ × ℤ → Fin N → K}

/-- Finite conjunctions. -/
theorem idxDioph_forall {ι τ κ : Type} [Finite ι] [Fintype κ] (hinj : Function.Injective code)
    (hΛ : CodeDioph code) {R : κ → (ι → ℤ × ℤ) → (τ → K) → Prop}
    (h : ∀ k, IdxDioph code ι τ (R k)) : IdxDioph code ι τ (fun n b => ∀ k, R k n b) := by
  classical
  have hs : ∀ s : Finset κ, IdxDioph code ι τ (fun n b => ∀ k ∈ s, R k n b) := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact IdxDioph.congr (fun _ _ => by simp) (IdxDioph.true_ hΛ)
    | insert a s ha ih =>
      exact IdxDioph.congr (fun _ _ => by simp [Finset.forall_mem_insert]) ((h a).and hinj ih)
  exact IdxDioph.congr (fun _ _ => by simp) (hs Finset.univ)

end Calculus

theorem eis_sq_add (a b : ℤ × ℤ) :
    eisMul (a + b) (a + b) = eisMul a a + eisMul b b + (eisMul a b + eisMul a b) := by
  obtain ⟨a1, a2⟩ := a
  obtain ⟨b1, b2⟩ := b
  ext <;> simp [eisMul] <;> ring

theorem eisMul_int (x y : ℤ) : eisMul (x, 0) (y, 0) = (x * y, 0) := by
  simp [eisMul]

theorem half_eq {x y : ℤ × ℤ} (h : x + x = y + y) : x = y := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [Prod.fst_add, Prod.snd_add] at h1 h2
  ext <;> omega

variable {K : Type} [Field K] [NumberField K]

/-- Multiplication of indices is Diophantine (from squaring and addition). -/
theorem mulRel (D : CurveData K)
    (hsq : IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0))) :
    IdxDioph D.ptCode (Fin 3) Empty (fun n _ => n 2 = eisMul (n 0) (n 1)) := by
  have hinj := D.ptCode_injective
  have hΛ := R2A.CurveData'.codeDioph D
  have hadd := R2A.CurveData'.addRel D
  have r1 := IdxDioph.comap_idx hinj hΛ
    (![Sum.inl 0, Sum.inl 1, Sum.inr 0] : Fin 3 → Fin 3 ⊕ Fin 6) hadd
  have r2 := IdxDioph.comap_idx hinj hΛ (![Sum.inl 0, Sum.inr 1] : Fin 2 → Fin 3 ⊕ Fin 6) hsq
  have r3 := IdxDioph.comap_idx hinj hΛ (![Sum.inl 1, Sum.inr 2] : Fin 2 → Fin 3 ⊕ Fin 6) hsq
  have r4 := IdxDioph.comap_idx hinj hΛ (![Sum.inr 0, Sum.inr 3] : Fin 2 → Fin 3 ⊕ Fin 6) hsq
  have r5 := IdxDioph.comap_idx hinj hΛ
    (![Sum.inl 2, Sum.inl 2, Sum.inr 4] : Fin 3 → Fin 3 ⊕ Fin 6) hadd
  have r6 := IdxDioph.comap_idx hinj hΛ
    (![Sum.inr 1, Sum.inr 2, Sum.inr 5] : Fin 3 → Fin 3 ⊕ Fin 6) hadd
  have r7 := IdxDioph.comap_idx hinj hΛ
    (![Sum.inr 5, Sum.inr 4, Sum.inr 3] : Fin 3 → Fin 3 ⊕ Fin 6) hadd
  have hall := IdxDioph.exists_idx (κ := Fin 6)
    (r1.and hinj (r2.and hinj (r3.and hinj (r4.and hinj (r5.and hinj (r6.and hinj r7))))))
  refine IdxDioph.congr (fun n _ => ?_) hall
  simp only [Function.comp_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons, Sum.elim_inl, Sum.elim_inr]
  constructor
  · rintro ⟨m, h1, h2, h3, h4, h5, h6, h7⟩
    apply half_eq
    have hs := eis_sq_add (n 0) (n 1)
    rw [← h1, ← h4, ← h2, ← h3, h7, h6, h5] at hs
    exact add_left_cancel hs
  · intro h
    refine ⟨![n 0 + n 1, eisMul (n 0) (n 0), eisMul (n 1) (n 1),
      eisMul (n 0 + n 1) (n 0 + n 1), n 2 + n 2, eisMul (n 0) (n 0) + eisMul (n 1) (n 1)],
      rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
    show eisMul (n 0 + n 1) (n 0 + n 1) =
      eisMul (n 0) (n 0) + eisMul (n 1) (n 1) + (n 2 + n 2)
    rw [eis_sq_add, h]

/-- Integer polynomial relations on integer indices are Diophantine. -/
theorem polyRel (D : CurveData K)
    (hsq : IdxDioph D.ptCode (Fin 2) Empty (fun n _ => n 1 = eisMul (n 0) (n 0)))
    (hDen : IdxDioph D.ptCode (Fin 1) Empty (fun n _ => (n 0).2 = 0))
    {σ : Type} [Fintype σ] (q : MvPolynomial σ ℤ) :
    IdxDioph D.ptCode (σ ⊕ Unit) Empty (fun n _ => (∀ s, (n (Sum.inl s)).2 = 0) ∧
      n (Sum.inr ()) = (eval (fun s => (n (Sum.inl s)).1) q, 0)) := by
  have hinj := D.ptCode_injective
  have hΛ := R2A.CurveData'.codeDioph D
  have hadd := R2A.CurveData'.addRel D
  have hmul := mulRel D hsq
  have hint : IdxDioph D.ptCode (σ ⊕ Unit) Empty (fun n _ => ∀ s, (n (Sum.inl s)).2 = 0) :=
    idxDioph_forall hinj hΛ (fun s =>
      IdxDioph.comap_idx hinj hΛ (fun _ : Fin 1 => (Sum.inl s : σ ⊕ Unit)) hDen)
  induction q using MvPolynomial.induction_on with
  | C a =>
    refine IdxDioph.congr (fun n _ => ?_) (hint.and hinj
      (IdxDioph.eq_const hinj hΛ (Sum.inr () : σ ⊕ Unit) (a, 0)))
    simp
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
    · rintro ⟨m, ⟨hi, h1⟩, ⟨_, h2⟩, h3⟩
      refine ⟨hi, ?_⟩
      rw [h3, h1, h2]
      simp
    · rintro ⟨hi, h⟩
      refine ⟨![(eval (fun s => (n (Sum.inl s)).1) p, 0), (eval (fun s => (n (Sum.inl s)).1) q, 0)],
        ⟨hi, rfl⟩, ⟨hi, rfl⟩, ?_⟩
      rw [h]
      simp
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
    · rintro ⟨m, ⟨hi, h1⟩, h2⟩
      refine ⟨hi, ?_⟩
      have hs : n (Sum.inl s) = ((n (Sum.inl s)).1, 0) := Prod.ext rfl (hi s)
      rw [h2, h1, hs, eisMul_int]
      simp
    · rintro ⟨hi, h⟩
      refine ⟨![(eval (fun s => (n (Sum.inl s)).1) p, 0)], ⟨hi, rfl⟩, ?_⟩
      have hs : n (Sum.inl s) = ((n (Sum.inl s)).1, 0) := Prod.ext rfl (hi s)
      rw [h]
      simp only [Matrix.cons_val_fin_one]
      rw [hs, eisMul_int]
      simp

theorem sum_sq_eq_zero_iff {E : Type} [Fintype E] (f : E → ℤ) :
    ∑ j, f j ^ 2 = 0 ↔ ∀ j, f j = 0 := by
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg (f j))]
  simp

/-- **`Gap_Prop42_IntDioph` from Denef.** -/
theorem gap_prop42_intDioph_of_denef (gD : Gap_Prop42_Denef) : Gap_Prop42_IntDioph := by
  intro K _ _ D hsq k S hS
  have hinj := D.ptCode_injective
  have hΛ := R2A.CurveData'.codeDioph D.toCurveData
  obtain ⟨E, W, hE, hW, P, hP⟩ := hS
  haveI := Fintype.ofFinite E
  haveI := Fintype.ofFinite W
  let Q : MvPolynomial (Fin k ⊕ W) ℤ := ∑ j, P j ^ 2
  have hQ : ∀ x, eval x Q = 0 ↔ ∀ j, eval x (P j) = 0 := by
    intro x
    simp only [Q, map_sum, map_pow]
    exact sum_sq_eq_zero_iff _
  have hR := polyRel D.toCurveData hsq (gD K D hsq) Q
  have hR0 := hR.and hinj (IdxDioph.eq_const hinj hΛ (Sum.inr () : (Fin k ⊕ W) ⊕ Unit) (0, 0))
  have hR1 := IdxDioph.comap_idx hinj hΛ (Equiv.sumAssoc (Fin k) W Unit) hR0
  have hE := IdxDioph.exists_idx (κ := W ⊕ Unit) hR1
  refine IdxDioph.congr (fun n _ => ?_) hE
  constructor
  · rintro ⟨m, ⟨hi, ho⟩, h0⟩
    have ho' : m (Sum.inr ()) =
        (eval (Sum.elim (fun i => (n i).1) (fun x => (m (Sum.inl x)).1)) Q, 0) := by
      convert ho using 3 <;> first
        | rfl
        | (funext s; rcases s with i | x <;> rfl)
        | (congr 1; funext s; rcases s with i | x <;> rfl)
    have h0' : m (Sum.inr ()) = (0, 0) := h0
    rw [h0'] at ho'
    have hz : eval (Sum.elim (fun i => (n i).1) (fun x => (m (Sum.inl x)).1)) Q = 0 :=
      (congrArg Prod.fst ho').symm
    refine ⟨fun i => (n i).1, (hP _).mpr ⟨fun x => (m (Sum.inl x)).1, (hQ _).mp hz⟩,
      fun i => Prod.ext rfl (hi (Sum.inl i))⟩
  · rintro ⟨t, hSt, ht⟩
    obtain ⟨w, hw⟩ := (hP t).mp hSt
    have hz : eval (Sum.elim t w) Q = 0 := (hQ _).mpr hw
    have ht' : (fun i => (n i).1) = t := funext fun i => by rw [ht i]
    refine ⟨Sum.elim (fun x => (w x, 0)) (fun _ => (0, 0)), ⟨?_, ?_⟩, rfl⟩
    · rintro (i | x)
      · show (n i).2 = 0
        rw [ht i]
      · rfl
    · have key : ((0 : ℤ), (0 : ℤ)) = (eval (Sum.elim (fun i => (n i).1) w) Q, 0) := by
        rw [ht', hz]
      convert key using 3 <;> first
        | rfl
        | (funext s; rcases s with i | x <;> rfl)
        | (congr 1; funext s; rcases s with i | x <;> rfl)

#print axioms gap_prop42_intDioph_of_denef

end R2C
end H10NumberFields
