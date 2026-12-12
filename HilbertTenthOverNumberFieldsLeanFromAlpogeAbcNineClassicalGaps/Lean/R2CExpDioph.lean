import Mathproof.H10NumberFields.R2CProp42

/-!
# `Gap_Prop42_ExpDioph` from Mathlib's DPRM machinery

`gap_prop42_expDioph_proved : Gap_Prop42_ExpDioph`. The exponential relation `e = pᵐ` is
Diophantine over `ℕ` by Mathlib's `Dioph.pow_dioph` (Matiyasevich via the Pell equation,
`Mathlib/NumberTheory/Dioph.lean`); `diophPred_of_dioph` transfers any Mathlib `Dioph` set over `ℕ`
to a `DiophPred` over `ℤ` (finitely many witnesses, nonnegativity by Lagrange's four squares).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R2C

open Manin72Full.Dioph MvPolynomial

theorem eval_bind₁_int {σ τ : Type} (v : τ → ℤ) (g : σ → MvPolynomial τ ℤ)
    (φ : MvPolynomial σ ℤ) : eval v (bind₁ g φ) = eval (fun i => eval v (g i)) φ :=
  eval₂Hom_bind₁ _ _ _ _

/-- Mathlib's `IsPoly` functions are `MvPolynomial` evaluations. -/
theorem isPoly_mv {σ : Type} {f : (σ → ℕ) → ℤ} (hf : IsPoly f) :
    ∃ q : MvPolynomial σ ℤ, ∀ x, f x = eval (fun i => (x i : ℤ)) q := by
  induction hf with
  | proj i => exact ⟨X i, fun x => by simp⟩
  | const n => exact ⟨C n, fun x => by simp⟩
  | sub _ _ ihf ihg =>
    obtain ⟨p, hp⟩ := ihf
    obtain ⟨q, hq⟩ := ihg
    exact ⟨p - q, fun x => by simp [hp, hq]⟩
  | mul _ _ ihf ihg =>
    obtain ⟨p, hp⟩ := ihf
    obtain ⟨q, hq⟩ := ihg
    exact ⟨p * q, fun x => by simp [hp, hq]⟩

theorem four_sq (n : ℕ) : ∃ w : Fin 4 → ℤ, ∑ k, w k ^ 2 = n := by
  obtain ⟨a, b, c, d, h⟩ := Nat.sum_four_squares n
  refine ⟨![a, b, c, d], ?_⟩
  have h' : (a : ℤ) ^ 2 + (b : ℤ) ^ 2 + (c : ℤ) ^ 2 + (d : ℤ) ^ 2 = n := by exact_mod_cast h
  simpa [Fin.sum_univ_four] using h'

theorem sum_sq_nonneg (w : Fin 4 → ℤ) : 0 ≤ ∑ k, w k ^ 2 :=
  Finset.sum_nonneg fun k _ => sq_nonneg _

/-- A Mathlib `Dioph` set over `ℕ` is `DiophPred` over `ℤ` on nonnegative inputs. -/
theorem diophPred_of_dioph {α : Type} [Finite α] {S : Set (α → ℕ)} (hS : Dioph S) :
    DiophPred (R := ℤ) (fun v : α → ℤ => (∀ i, 0 ≤ v i) ∧ (fun i => (v i).toNat) ∈ S) := by
  classical
  obtain ⟨β, p, hp⟩ := hS
  obtain ⟨q, hq⟩ := isPoly_mv p.isPoly
  let β' := {b : β // (Sum.inr b : α ⊕ β) ∈ q.vars}
  haveI : Finite β' := Finite.of_injective
    (fun b : β' => (⟨Sum.inr b.1, b.2⟩ : {x // x ∈ q.vars}))
    (fun x y h => Subtype.ext (Sum.inr_injective (congrArg Subtype.val h)))
  let f : α ⊕ β' → α ⊕ β := Sum.map id Subtype.val
  have hfi : Function.Injective f :=
    Sum.map_injective.mpr ⟨Function.injective_id, Subtype.val_injective⟩
  have hsub : (q.vars : Set (α ⊕ β)) ⊆ Set.range f := by
    intro i hi
    rcases i with a | b
    · exact ⟨Sum.inl a, rfl⟩
    · exact ⟨Sum.inr ⟨b, hi⟩, rfl⟩
  obtain ⟨q', hq'⟩ := exists_rename_eq_of_vars_subset_range q f hfi hsub
  let eqA : α → MvPolynomial (α ⊕ ((α × Fin 4) ⊕ (β' × Fin 4))) ℤ :=
    fun a => X (Sum.inl a) - ∑ k, X (Sum.inr (Sum.inl (a, k))) ^ 2
  let sb : α ⊕ β' → MvPolynomial (α ⊕ ((α × Fin 4) ⊕ (β' × Fin 4))) ℤ :=
    Sum.elim (fun a => X (Sum.inl a)) (fun b => ∑ k, X (Sum.inr (Sum.inr (b, k))) ^ 2)
  let eqM := bind₁ sb q'
  refine ⟨α ⊕ Unit, (α × Fin 4) ⊕ (β' × Fin 4), inferInstance, inferInstance,
    Sum.elim eqA (fun _ => eqM), fun v => ?_⟩
  have evA : ∀ (u : (α × Fin 4) ⊕ (β' × Fin 4) → ℤ) (a : α),
      eval (Sum.elim v u) (eqA a) = v a - ∑ k, u (Sum.inl (a, k)) ^ 2 := by
    intro u a; simp [eqA]
  have evM : ∀ u : (α × Fin 4) ⊕ (β' × Fin 4) → ℤ, eval (Sum.elim v u) eqM =
      eval (Sum.elim v (fun b : β' => ∑ k, u (Sum.inr (b, k)) ^ 2)) q' := by
    intro u
    simp only [eqM, eval_bind₁_int]
    refine congrArg (fun x => eval x q') ?_
    funext i
    rcases i with a | b <;> simp [sb]
  have hpq : ∀ x : α ⊕ β → ℕ, (p x : ℤ) = eval (fun i => (x (f i) : ℤ)) q' := by
    intro x
    rw [hq x, ← hq', eval_rename]
    rfl
  constructor
  · rintro ⟨hv, hSv⟩
    obtain ⟨t, ht⟩ := (hp _).mp hSv
    choose wa hwa using fun a => four_sq (v a).toNat
    choose wb hwb using fun b : β' => four_sq (t b.1)
    refine ⟨Sum.elim (fun ak => wa ak.1 ak.2) (fun bk => wb bk.1 bk.2), ?_⟩
    rintro (a | _)
    · simp only [Sum.elim_inl]
      rw [evA]
      simp [hwa, Int.toNat_of_nonneg (hv a)]
    · simp only [Sum.elim_inr]
      rw [evM]
      have h1 := hpq (Sum.elim (fun i => (v i).toNat) t)
      rw [ht] at h1
      rw [h1]
      refine congrArg (fun x => eval x q') ?_
      funext i
      rcases i with a | b
      · simp [f, Int.toNat_of_nonneg (hv a)]
      · simp [f, hwb]
  · rintro ⟨u, hu⟩
    have hv : ∀ a, 0 ≤ v a := by
      intro a
      have h1 := hu (Sum.inl a)
      simp only [Sum.elim_inl] at h1
      rw [evA, sub_eq_zero] at h1
      rw [h1]
      exact sum_sq_nonneg _
    refine ⟨hv, (hp _).mpr ⟨fun b => if h : (Sum.inr b : α ⊕ β) ∈ q.vars then
      (∑ k, u (Sum.inr (⟨b, h⟩, k)) ^ 2).toNat else 0, ?_⟩⟩
    have hM := hu (Sum.inr ())
    simp only [Sum.elim_inr] at hM
    rw [evM] at hM
    rw [hpq]
    rw [← hM]
    refine congrArg (fun x => eval x q') ?_
    funext i
    rcases i with a | b
    · simp [f, Int.toNat_of_nonneg (hv a)]
    · have hb := b.2
      simp only [f, Sum.map_inr, Sum.elim_inr, dif_pos hb]
      rw [Int.toNat_of_nonneg (sum_sq_nonneg _)]

/-- **`Gap_Prop42_ExpDioph` proved**: `e = pᵐ` (`m ≥ 0`) is Diophantine over `ℤ`, from Mathlib's
`Dioph.pow_dioph`. -/
theorem gap_prop42_expDioph_proved : Gap_Prop42_ExpDioph := by
  intro p
  have hd := Dioph.pow_dioph (Dioph.const_dioph (α := Unit) p) (Dioph.proj_dioph ())
  unfold Dioph.DiophFn at hd
  have h1 := diophPred_of_dioph hd
  have h2 := diophPred_subst h1 (fun (i : Option Unit) (v : Fin 2 → ℤ) => i.elim (v 1) fun _ => v 0)
    (by intro i; cases i <;> exact IsPolyFun.var _)
  refine DiophPred.congr (fun v => ?_) h2
  simp only [Set.mem_setOf_eq, Option.forall, Option.elim, Function.comp_apply,
    Function.const_apply]
  constructor
  · rintro ⟨⟨h1n, h1s⟩, heq⟩
    refine ⟨h1s (), ?_⟩
    have : ((v 1).toNat : ℤ) = v 1 := Int.toNat_of_nonneg h1n
    rw [← this, ← heq]
    push_cast
    rfl
  · rintro ⟨h0, h1⟩
    refine ⟨⟨by rw [h1]; positivity, fun _ => h0⟩, ?_⟩
    rw [h1, ← Nat.cast_pow, Int.toNat_natCast]

#print axioms gap_prop42_expDioph_proved

end R2C
end H10NumberFields
