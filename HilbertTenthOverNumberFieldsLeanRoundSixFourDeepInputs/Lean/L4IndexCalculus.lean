import Mathproof.Manin72Full.TotallyRealDioph

/-!
# L4: a calculus of Diophantine relations on coded indices (for §4 of arXiv 2612.08971)

§4 of Bhargava–Burungale works with relations between points `[n]P₀` of a rank-one module
`Λ = O·P₀` (`O = ℤ[ζ₃]`), each point represented by a vector of `K`-coordinates (`pointCode`).
This file is the bookkeeping behind every sentence of the form "... is Diophantine over `K`"
in §4: given an injective coding `code : ℤ × ℤ → (Fin N → K)` whose image `Λ` is Diophantine,
relations between finitely many indices and finitely many free `K`-values that are Diophantine
in the coordinates are closed under conjunction, existential quantification over indices and over
`K`-values, renaming, and adjoining polynomial conditions.

Built on `Manin72Full.Dioph.DiophPred` (Mathproof/Manin72Full/TotallyRealDioph.lean, reused).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace L4

open Manin72Full.Dioph MvPolynomial

section DiophExtra

variable {R : Type} [CommRing R]

/-- Substituting variables. -/
theorem diophPred_comap {α β : Type} {P : (α → R) → Prop} (f : α → β) (hP : DiophPred P) :
    DiophPred (fun v : β → R => P (v ∘ f)) := by
  obtain ⟨m, n, hm, hn, p, hp⟩ := hP
  refine ⟨m, n, hm, hn, fun j => rename (Sum.map f id) (p j), fun v => ?_⟩
  have e (w : n → R) : Sum.elim v w ∘ Sum.map f id = Sum.elim (v ∘ f) w := by
    funext a; rcases a with a | a <;> rfl
  simp only [eval_rename, e]
  exact hp (v ∘ f)

/-- A finite family of copies of one predicate. -/
theorem diophPred_forall {ι β : Type} [Finite ι] {P : (β → R) → Prop} (hP : DiophPred P) :
    DiophPred (fun v : (ι × β) → R => ∀ i, P (fun b => v (i, b))) := by
  obtain ⟨m, n, hm, hn, p, hp⟩ := hP
  refine ⟨ι × m, ι × n, inferInstance, inferInstance,
    fun ij => rename (Sum.map (fun b => (ij.1, b)) (fun w => (ij.1, w))) (p ij.2), fun v => ?_⟩
  have e (w : ι × n → R) (i : ι) :
      Sum.elim v w ∘ Sum.map (fun b => (i, b)) (fun w => (i, w)) =
        Sum.elim (fun b => v (i, b)) (fun x => w (i, x)) := by
    funext a; rcases a with a | a <;> rfl
  simp only [eval_rename, e]
  constructor
  · intro h
    choose w hw using fun i => (hp _).mp (h i)
    exact ⟨fun x => w x.1 x.2, fun ij => hw ij.1 ij.2⟩
  · rintro ⟨w, hw⟩ i
    exact (hp _).mpr ⟨fun x => w (i, x), fun j => hw (i, j)⟩

/-- Equality of two coordinates. -/
theorem diophPred_eq_var {α : Type} (a b : α) : DiophPred (fun v : α → R => v a = v b) :=
  DiophPred.eq (IsPolyFun.var a) (IsPolyFun.var b)

end DiophExtra

section Index

variable {K : Type} [Field K] {N : ℕ} (code : ℤ × ℤ → Fin N → K)

/-- A relation between indices `n : ι → O` (`O = ℤ[ω]` as pairs) and free values `b : τ → K` is
Diophantine over `K` in the coordinates `code (n i)`. -/
def IdxDioph (ι τ : Type) (Rel : (ι → ℤ × ℤ) → (τ → K) → Prop) : Prop :=
  DiophPred (fun v : (ι × Fin N) ⊕ τ → K =>
    ∃ n : ι → ℤ × ℤ, (∀ i j, v (Sum.inl (i, j)) = code (n i) j) ∧ Rel n (v ∘ Sum.inr))

/-- The image `Λ` of the coding is Diophantine. -/
def CodeDioph : Prop := DiophPred (fun c : Fin N → K => ∃ n, c = code n)

variable {code}

namespace IdxDioph

variable {ι τ : Type}

theorem congr {R S : (ι → ℤ × ℤ) → (τ → K) → Prop} (h : ∀ n b, R n b ↔ S n b)
    (hR : IdxDioph code ι τ R) : IdxDioph code ι τ S :=
  DiophPred.congr (fun v => by simp only [h]) hR

theorem codes_eq (hinj : Function.Injective code) {n n' : ι → ℤ × ℤ}
    {v : (ι × Fin N) ⊕ τ → K} (hn : ∀ i j, v (Sum.inl (i, j)) = code (n i) j)
    (hn' : ∀ i j, v (Sum.inl (i, j)) = code (n' i) j) : n = n' := by
  funext i
  exact hinj (funext fun j => (hn i j).symm.trans (hn' i j))

theorem and (hinj : Function.Injective code) {R S : (ι → ℤ × ℤ) → (τ → K) → Prop}
    (hR : IdxDioph code ι τ R) (hS : IdxDioph code ι τ S) :
    IdxDioph code ι τ (fun n b => R n b ∧ S n b) := by
  refine DiophPred.congr (fun v => ?_) (DiophPred.and hR hS)
  constructor
  · rintro ⟨⟨n, hn, hr⟩, ⟨n', hn', hs⟩⟩
    obtain rfl := codes_eq hinj hn hn'
    exact ⟨n, hn, hr, hs⟩
  · rintro ⟨n, hn, hr, hs⟩
    exact ⟨⟨n, hn, hr⟩, ⟨n, hn, hs⟩⟩

/-- Existential quantification over further indices. -/
theorem exists_idx {κ : Type} [Finite κ] {R : (ι ⊕ κ → ℤ × ℤ) → (τ → K) → Prop}
    (hR : IdxDioph code (ι ⊕ κ) τ R) :
    IdxDioph code ι τ (fun n b => ∃ m : κ → ℤ × ℤ, R (Sum.elim n m) b) := by
  let h : ((ι ⊕ κ) × Fin N) ⊕ τ → ((ι × Fin N) ⊕ τ) ⊕ (κ × Fin N)
    | Sum.inl (Sum.inl i, j) => Sum.inl (Sum.inl (i, j))
    | Sum.inl (Sum.inr k, j) => Sum.inr (k, j)
    | Sum.inr t => Sum.inl (Sum.inr t)
  have h1 := DiophPred.exists_ (β := κ × Fin N) (diophPred_comap h hR)
  refine DiophPred.congr (fun v => ?_) h1
  constructor
  · rintro ⟨u, nn, hnn, hr⟩
    refine ⟨nn ∘ Sum.inl, fun i j => hnn (Sum.inl i) j, nn ∘ Sum.inr, ?_⟩
    rw [Sum.elim_comp_inl_inr]
    exact hr
  · rintro ⟨n, hn, m, hr⟩
    refine ⟨fun kj => code (m kj.1) kj.2, Sum.elim n m, ?_, hr⟩
    rintro (i | k) j
    · exact hn i j
    · rfl

/-- Existential quantification over further free `K`-values. -/
theorem exists_free {σ : Type} [Finite σ] {R : (ι → ℤ × ℤ) → (τ ⊕ σ → K) → Prop}
    (hR : IdxDioph code ι (τ ⊕ σ) R) :
    IdxDioph code ι τ (fun n b => ∃ c : σ → K, R n (Sum.elim b c)) := by
  let h : (ι × Fin N) ⊕ (τ ⊕ σ) → ((ι × Fin N) ⊕ τ) ⊕ σ := (Equiv.sumAssoc _ _ _).symm
  have h1 := DiophPred.exists_ (β := σ) (diophPred_comap h hR)
  refine DiophPred.congr (fun v => ?_) h1
  have e (c : σ → K) : (Sum.elim v c ∘ h) ∘ Sum.inr = Sum.elim (v ∘ Sum.inr) c := by
    funext a; rcases a with a | a <;> rfl
  constructor
  · rintro ⟨c, n, hn, hr⟩
    refine ⟨n, fun i j => hn i j, c, ?_⟩
    rw [← e]; exact hr
  · rintro ⟨n, hn, c, hr⟩
    refine ⟨c, n, fun i j => hn i j, ?_⟩
    rw [e]; exact hr

/-- Renaming free values. -/
theorem comap_free {τ' : Type} (g : τ → τ') {R : (ι → ℤ × ℤ) → (τ → K) → Prop}
    (hR : IdxDioph code ι τ R) : IdxDioph code ι τ' (fun n b => R n (b ∘ g)) :=
  diophPred_comap (Sum.map id g) hR

/-- All coordinate blocks are codes. -/
theorem allCodes [Finite ι] (hΛ : CodeDioph code) :
    DiophPred (fun v : (ι × Fin N) ⊕ τ → K => ∀ i, ∃ n, (fun j => v (Sum.inl (i, j))) = code n) :=
  diophPred_comap Sum.inl (diophPred_forall (ι := ι) hΛ)

/-- Renaming indices. -/
theorem comap_idx {ι' : Type} [Finite ι'] (hinj : Function.Injective code)
    (hΛ : CodeDioph code) (f : ι → ι') {R : (ι → ℤ × ℤ) → (τ → K) → Prop}
    (hR : IdxDioph code ι τ R) : IdxDioph code ι' τ (fun n b => R (n ∘ f) b) := by
  have h1 := diophPred_comap (Sum.map (fun p : ι × Fin N => (f p.1, p.2)) id) hR
  refine DiophPred.congr (fun v => ?_) (DiophPred.and (allCodes (τ := τ) hΛ) h1)
  constructor
  · rintro ⟨hc, n, hn, hr⟩
    choose n' hn' using hc
    refine ⟨n', fun i j => congrFun (hn' i) j, ?_⟩
    have : n = n' ∘ f := by
      funext i
      exact hinj (funext fun j => (hn i j).symm.trans (congrFun (hn' (f i)) j))
    subst this
    exact hr
  · rintro ⟨n', hn', hr⟩
    exact ⟨fun i => ⟨n' i, funext fun j => hn' i j⟩, n' ∘ f, fun i j => hn' (f i) j, hr⟩

/-- A polynomial-system condition on the coordinates and free values. -/
theorem of_diophPred [Finite ι] (hΛ : CodeDioph code)
    {Q : ((ι × Fin N) ⊕ τ → K) → Prop} (hQ : DiophPred Q) :
    IdxDioph code ι τ (fun n b => Q (Sum.elim (fun p => code (n p.1) p.2) b)) := by
  refine DiophPred.congr (fun v => ?_) (DiophPred.and (allCodes (τ := τ) hΛ) hQ)
  constructor
  · rintro ⟨hc, hq⟩
    choose n hn using hc
    refine ⟨n, fun i j => congrFun (hn i) j, ?_⟩
    convert hq using 1
    funext a
    rcases a with ⟨i, j⟩ | t
    · exact (congrFun (hn i) j).symm
    · rfl
  · rintro ⟨n, hn, hq⟩
    refine ⟨fun i => ⟨n i, funext fun j => hn i j⟩, ?_⟩
    convert hq using 1
    funext a
    rcases a with ⟨i, j⟩ | t
    · exact hn i j
    · rfl

theorem true_ [Finite ι] (hΛ : CodeDioph code) : IdxDioph code ι τ (fun _ _ => True) :=
  congr (fun _ _ => iff_of_true trivial trivial)
    (of_diophPred hΛ (Q := fun _ => True) DiophPred.true_)

/-- An index equals a fixed index. -/
theorem eq_const [Finite ι] (hinj : Function.Injective code) (hΛ : CodeDioph code)
    (i : ι) (c : ℤ × ℤ) : IdxDioph code ι τ (fun n _ => n i = c) := by
  have hQ : DiophPred (fun v : (ι × Fin N) ⊕ τ → K =>
      ∀ j : Fin N, v (Sum.inl (i, j)) = code c j) := by
    refine ⟨Fin N, Empty, inferInstance, inferInstance,
      fun j => rename Sum.inl (X (Sum.inl (i, j)) - C (code c j)), fun v => ?_⟩
    simp only [eval_rename, Sum.elim_comp_inl, map_sub, eval_X, eval_C, sub_eq_zero]
    exact ⟨fun h => ⟨Empty.elim, h⟩, fun ⟨_, h⟩ => h⟩
  refine congr (fun n b => ?_) (of_diophPred (τ := τ) hΛ hQ)
  simp only [Sum.elim_inl]
  exact ⟨fun h => hinj (funext h), fun h j => by rw [h]⟩

end IdxDioph

end Index

end L4
end H10NumberFields
