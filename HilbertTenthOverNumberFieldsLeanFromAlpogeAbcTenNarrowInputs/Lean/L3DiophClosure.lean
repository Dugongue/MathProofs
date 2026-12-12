import Mathproof.H10NumberFields.Interfaces

/-!
# L3: closure properties of `IsDiophantine`

`IsDiophantine.of_conj` is the one general closure statement: finitely many Diophantine conditions
applied to polynomial expressions in the free variables `x` and existentially quantified `z`.
It contains preimages under polynomial maps, finite intersections and existential projections.
-/

set_option autoImplicit false

namespace H10NumberFields

open MvPolynomial

variable {K : Type} [Field K]

theorem eval_bind₁' {σ τ : Type} (v : τ → K) (g : σ → MvPolynomial τ K) (φ : MvPolynomial σ K) :
    eval v (bind₁ g φ) = eval (fun i => eval v (g i)) φ :=
  eval₂Hom_bind₁ _ _ _ _

/-- `IsDiophantine` with arbitrary finite witness and equation index types. -/
theorem isDiophantine_of_fintype {n : ℕ} (S : Set (Fin n → K)) (ι κ : Type) [Fintype ι]
    [Fintype κ] (p : κ → MvPolynomial (Fin n ⊕ ι) K)
    (hS : S = {x | ∃ y : ι → K, ∀ i, eval (Sum.elim x y) (p i) = 0}) : IsDiophantine K S := by
  classical
  let e := Fintype.equivFin ι
  let f := Fintype.equivFin κ
  refine ⟨Fintype.card ι, Fintype.card κ, fun i => rename (Sum.map id e) (p (f.symm i)), ?_⟩
  rw [hS]; ext x
  simp only [Set.mem_ofPred_eq, eval_rename]
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨y ∘ e.symm, fun i => ?_⟩
    have hfun : (Sum.elim x (y ∘ e.symm) ∘ Sum.map id e) = Sum.elim x y := by
      funext a; cases a <;> simp
    rw [hfun]; exact hy _
  · rintro ⟨y, hy⟩
    refine ⟨y ∘ e, fun i => ?_⟩
    have hfun : (Sum.elim x y ∘ Sum.map id e) = Sum.elim x (y ∘ e) := by
      funext a; cases a <;> simp
    have := hy (f i)
    simp only [Equiv.symm_apply_apply, hfun] at this
    exact this

/-- **Closure.** Finitely many Diophantine conditions on polynomial expressions in `x` and
existential witnesses `z` define a Diophantine set of `x`. -/
theorem IsDiophantine.of_conj {p q r : ℕ} {n : Fin r → ℕ} (S : ∀ j, Set (Fin (n j) → K))
    (hS : ∀ j, IsDiophantine K (S j))
    (g : ∀ j, Fin (n j) → MvPolynomial (Fin p ⊕ Fin q) K) :
    IsDiophantine K {x : Fin p → K | ∃ z : Fin q → K, ∀ j,
      (fun l => eval (Sum.elim x z) (g j l)) ∈ S j} := by
  classical
  choose m k P hP using hS
  let σ : ∀ j, Fin (n j) ⊕ Fin (m j) → MvPolynomial (Fin p ⊕ (Fin q ⊕ (Σ j, Fin (m j)))) K :=
    fun j => Sum.elim (fun l => rename (Sum.map id Sum.inl) (g j l))
      (fun w => X (Sum.inr (Sum.inr ⟨j, w⟩)))
  refine isDiophantine_of_fintype _ (Fin q ⊕ (Σ j, Fin (m j))) (Σ j, Fin (k j))
    (fun ji => bind₁ (σ ji.1) (P ji.1 ji.2)) ?_
  ext x
  simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨z, hz⟩
    have hz' : ∀ j, ∃ w : Fin (m j) → K, ∀ i,
        eval (Sum.elim (fun l => eval (Sum.elim x z) (g j l)) w) (P j i) = 0 := by
      intro j
      have := hz j
      rw [hP j] at this
      exact this
    choose w hw using hz'
    refine ⟨Sum.elim z (fun jw => w jw.1 jw.2), ?_⟩
    rintro ⟨j, i⟩
    rw [eval_bind₁']
    have hfun : (fun a => eval (Sum.elim x (Sum.elim z (fun jw => w jw.1 jw.2))) (σ j a)) =
        Sum.elim (fun l => eval (Sum.elim x z) (g j l)) (w j) := by
      funext a
      cases a with
      | inl l =>
        simp only [σ, Sum.elim_inl, eval_rename]
        refine congrArg (fun f => eval f (g j l)) ?_
        funext b; cases b <;> simp
      | inr w' => simp [σ]
    rw [hfun]; exact hw j i
  · rintro ⟨y, hy⟩
    refine ⟨fun l => y (Sum.inl l), fun j => ?_⟩
    rw [hP j]
    refine ⟨fun w => y (Sum.inr ⟨j, w⟩), fun i => ?_⟩
    have := hy ⟨j, i⟩
    rw [eval_bind₁'] at this
    have hfun : (fun a => eval (Sum.elim x y) (σ j a)) =
        Sum.elim (fun l => eval (Sum.elim x (fun l => y (Sum.inl l))) (g j l))
          (fun w => y (Sum.inr ⟨j, w⟩)) := by
      funext a
      cases a with
      | inl l =>
        simp only [σ, Sum.elim_inl, eval_rename]
        refine congrArg (fun f => eval f (g j l)) ?_
        funext b; cases b <;> simp
      | inr w' => simp [σ]
    rw [hfun] at this; exact this

/-- Zero sets of finitely many polynomials are Diophantine. -/
theorem IsDiophantine.of_poly {n k : ℕ} (f : Fin k → MvPolynomial (Fin n) K) :
    IsDiophantine K {x : Fin n → K | ∀ i, eval x (f i) = 0} := by
  refine ⟨0, k, fun i => rename Sum.inl (f i), ?_⟩
  ext x
  simp only [Set.mem_ofPred_eq, eval_rename]
  constructor
  · intro hx; exact ⟨Fin.elim0, fun i => by
      have : (Sum.elim x (Fin.elim0 : Fin 0 → K) ∘ Sum.inl) = x := by funext a; simp
      rw [this]; exact hx i⟩
  · rintro ⟨y, hy⟩ i
    have : (Sum.elim x y ∘ Sum.inl) = x := by funext a; simp
    have := hy i
    rwa [show (Sum.elim x y ∘ Sum.inl) = x by funext a; simp] at this

/-- Preimage of a Diophantine set under a polynomial map. -/
theorem IsDiophantine.preimage_poly {n p : ℕ} {S : Set (Fin n → K)} (hS : IsDiophantine K S)
    (g : Fin n → MvPolynomial (Fin p) K) :
    IsDiophantine K {x : Fin p → K | (fun l => eval x (g l)) ∈ S} := by
  have := IsDiophantine.of_conj (q := 0) (r := 1) (n := fun _ => n) (fun _ => S) (fun _ => hS)
    (fun _ l => rename Sum.inl (g l))
  convert this using 1
  ext x
  simp only [Set.mem_ofPred_eq, eval_rename]
  have hfun : ∀ z : Fin 0 → K, (Sum.elim x z ∘ Sum.inl) = x := fun z => by funext a; simp
  constructor
  · intro hx; exact ⟨Fin.elim0, fun _ => by simpa [hfun] using hx⟩
  · rintro ⟨z, hz⟩; simpa [hfun] using hz 0

/-- Intersection of two Diophantine sets. -/
theorem IsDiophantine.inter {n : ℕ} {S T : Set (Fin n → K)} (hS : IsDiophantine K S)
    (hT : IsDiophantine K T) : IsDiophantine K (S ∩ T) := by
  have := IsDiophantine.of_conj (q := 0) (r := 2) (n := fun _ => n) ![S, T]
    (fun j => by fin_cases j <;> simpa) (fun _ l => X (Sum.inl l))
  convert this using 1
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_inter_iff, eval_X, Sum.elim_inl]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨Fin.elim0, fun j => ?_⟩
    fin_cases j
    · simpa using h1
    · simpa using h2
  · rintro ⟨_, hz⟩
    exact ⟨by simpa using hz 0, by simpa using hz 1⟩

end H10NumberFields
