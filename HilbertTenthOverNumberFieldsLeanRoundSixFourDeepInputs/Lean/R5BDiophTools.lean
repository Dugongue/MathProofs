import Mathproof.H10NumberFields.R3ACoding

/-!
# closure tools for the Diophantine clause of Definition 3.11

arXiv 2612.08971, §3.1 (l.1213–1218): "the curve, its group law and its `K`-conjugations are then
given by finite systems over `K`".

* `RatDioph f` : the graph `e = f(v)` of an `M`-valued function is a finite polynomial system over
  `M` (with witnesses). Closed under variables, constants, `+ - *`, powers, inversion with Lean's
  junk value `0⁻¹ = 0`, division, and substitution (`RatDioph.comp`); and
  `diophPred_subst_rat` substitutes such functions into any `DiophPred`.
* `KPoly β F` : an `M`-valued function of `K`-variables whose `K`-coordinates in the basis `β` are
  polynomials. Closed under `+`, fixed `K`-linear maps (in particular `Gal(M/K)`), `algebraMap` of
  `K`-polynomials, and basis expansions.
* `diophPred_weil_subst` : **Weil restriction with substitution.** A `DiophPred` over `M` evaluated
  at `KPoly` arguments is a `DiophPred` over `K` (via `R2C.diophPred_weilRes`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R5B

open Manin72Full.Dioph MvPolynomial

/-! ## Finite conjunctions and substitution of rational functions -/

section Rat

variable {M : Type} [Field M]

theorem diophPred_forall_fin {α ι : Type} [Finite ι] {P : ι → (α → M) → Prop}
    (h : ∀ i, DiophPred (P i)) : DiophPred (fun v => ∀ i, P i v) := by
  classical
  haveI := Fintype.ofFinite ι
  have hs : ∀ s : Finset ι, DiophPred (fun v => ∀ i ∈ s, P i v) := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact DiophPred.congr (fun v => by simp) DiophPred.true_
    | insert a s ha ih =>
      exact DiophPred.congr (fun v => by simp [Finset.forall_mem_insert]) ((h a).and ih)
  exact DiophPred.congr (fun v => by simp) (hs Finset.univ)

/-- The graph `e = f v` is a finite polynomial system over `M`. -/
def RatDioph {α : Type} (f : (α → M) → M) : Prop :=
  DiophPred (fun v : α ⊕ Unit → M => v (Sum.inr ()) = f (v ∘ Sum.inl))

/-- Substituting graph-Diophantine functions into a Diophantine predicate. -/
theorem diophPred_subst_rat {α β : Type} [Finite β] {P : (β → M) → Prop} (hP : DiophPred P)
    (f : β → (α → M) → M) (hf : ∀ b, RatDioph (f b)) :
    DiophPred (fun v : α → M => P (fun b => f b v)) := by
  have h1 : DiophPred (fun v : α ⊕ β → M => ∀ b, v (Sum.inr b) = f b (v ∘ Sum.inl)) := by
    refine diophPred_forall_fin (fun b => ?_)
    exact DiophPred.congr (fun v => Iff.rfl)
      (L4.diophPred_comap (Sum.elim Sum.inl (fun _ : Unit => Sum.inr b) : α ⊕ Unit → α ⊕ β) (hf b))
  have h2 : DiophPred (fun v : α ⊕ β → M => P (v ∘ Sum.inr)) := L4.diophPred_comap Sum.inr hP
  refine DiophPred.congr (fun v => ?_) (DiophPred.exists_ (β := β) (h1.and h2))
  simp only [Sum.elim_inr, Sum.elim_comp_inl, Sum.elim_comp_inr]
  constructor
  · rintro ⟨u, hu, hPu⟩
    have : u = fun b => f b v := funext hu
    subst this
    exact hPu
  · intro h
    exact ⟨fun b => f b v, fun b => rfl, h⟩

namespace RatDioph

variable {α : Type}

theorem of_poly {f : (α → M) → M} (hf : IsPolyFun f) : RatDioph f :=
  DiophPred.eq (IsPolyFun.var _) hf.comp_inl

theorem var (a : α) : RatDioph (fun v : α → M => v a) := of_poly (IsPolyFun.var a)

theorem const (c : M) : RatDioph (fun _ : α → M => c) := of_poly (IsPolyFun.const c)

theorem comap {α' : Type} (e : α → α') {f : (α → M) → M} (hf : RatDioph f) :
    RatDioph (fun v : α' → M => f (v ∘ e)) :=
  DiophPred.congr (fun _ => Iff.rfl) (L4.diophPred_comap (Sum.map e id) hf)

theorem comp {β : Type} [Finite β] {F : (β → M) → M} (hF : RatDioph F) (f : β → (α → M) → M)
    (hf : ∀ b, RatDioph (f b)) : RatDioph (fun v => F (fun b => f b v)) := by
  have hg : ∀ s : β ⊕ Unit, RatDioph
      ((Sum.elim (fun b (v : α ⊕ Unit → M) => f b (v ∘ Sum.inl))
        (fun _ (v : α ⊕ Unit → M) => v (Sum.inr ()))) s) := by
    rintro (b | u)
    · exact comap Sum.inl (hf b)
    · exact var _
  exact DiophPred.congr (fun _ => Iff.rfl) (diophPred_subst_rat hF _ hg)

theorem map₂ {F : M → M → M} (hF : IsPolyFun (fun u : Fin 2 → M => F (u 0) (u 1)))
    {f g : (α → M) → M} (hf : RatDioph f) (hg : RatDioph g) :
    RatDioph (fun v => F (f v) (g v)) := by
  have := comp (of_poly hF) ![f, g] (fun b => by fin_cases b <;> simpa)
  refine DiophPred.congr (fun v => ?_) this
  simp

theorem add {f g : (α → M) → M} (hf : RatDioph f) (hg : RatDioph g) :
    RatDioph (fun v => f v + g v) :=
  map₂ (F := fun a b => a + b) ((IsPolyFun.var 0).add (IsPolyFun.var 1)) hf hg

theorem sub {f g : (α → M) → M} (hf : RatDioph f) (hg : RatDioph g) :
    RatDioph (fun v => f v - g v) :=
  map₂ (F := fun a b => a - b) ((IsPolyFun.var 0).sub (IsPolyFun.var 1)) hf hg

theorem mul {f g : (α → M) → M} (hf : RatDioph f) (hg : RatDioph g) :
    RatDioph (fun v => f v * g v) :=
  map₂ (F := fun a b => a * b) ((IsPolyFun.var 0).mul (IsPolyFun.var 1)) hf hg

theorem neg {f : (α → M) → M} (hf : RatDioph f) : RatDioph (fun v => -f v) := by
  have := comp (of_poly (IsPolyFun.var (0 : Fin 1)).neg) (fun _ => f) (fun _ => hf)
  exact DiophPred.congr (fun _ => Iff.rfl) this

theorem pow {f : (α → M) → M} (hf : RatDioph f) (k : ℕ) : RatDioph (fun v => f v ^ k) := by
  have := comp (of_poly ((IsPolyFun.var (0 : Fin 1)).pow k)) (fun _ => f) (fun _ => hf)
  exact DiophPred.congr (fun _ => Iff.rfl) this

/-- Inversion, with Lean's junk value `0⁻¹ = 0`. -/
theorem inv {f : (α → M) → M} (hf : RatDioph f) : RatDioph (fun v => (f v)⁻¹) := by
  have hI : RatDioph (fun u : Unit → M => (u ())⁻¹) := by
    have h1 : DiophPred (fun w : Unit ⊕ Unit → M =>
        (w (Sum.inl ()) = 0 ∧ w (Sum.inr ()) = 0) ∨ w (Sum.inl ()) * w (Sum.inr ()) = 1) :=
      R3A.diophPred_or ((DiophPred.eq (IsPolyFun.var _) (IsPolyFun.const 0)).and
          (DiophPred.eq (IsPolyFun.var _) (IsPolyFun.const 0)))
        (DiophPred.eq ((IsPolyFun.var _).mul (IsPolyFun.var _)) (IsPolyFun.const 1))
    refine DiophPred.congr (fun w => ?_) h1
    show _ ↔ w (Sum.inr ()) = (w (Sum.inl ()))⁻¹
    constructor
    · rintro (⟨h0, h1⟩ | h)
      · rw [h0, h1, inv_zero]
      · exact (inv_eq_of_mul_eq_one_right h).symm
    · intro h
      by_cases h0 : w (Sum.inl ()) = 0
      · exact Or.inl ⟨h0, by rw [h, h0, inv_zero]⟩
      · exact Or.inr (by rw [h]; exact mul_inv_cancel₀ h0)
  exact DiophPred.congr (fun _ => Iff.rfl) (comp hI (fun _ => f) (fun _ => hf))

theorem div {f g : (α → M) → M} (hf : RatDioph f) (hg : RatDioph g) :
    RatDioph (fun v => f v / g v) := by
  have := mul hf (inv hg)
  exact DiophPred.congr (fun v => by simp only [div_eq_mul_inv]) this

end RatDioph

end Rat

/-! ## `K`-polynomial `M`-valued functions and Weil restriction -/

section KPoly

variable {K M : Type} [Field K] [Field M] [Algebra K M] {m : ℕ} (β : Module.Basis (Fin m) K M)

/-- `F` is `K`-polynomial: its `K`-coordinates in `β` are polynomials. -/
def KPoly {γ : Type} (F : (γ → K) → M) : Prop := ∀ k, IsPolyFun (fun v => β.repr (F v) k)

/-- **Weil restriction with substitution.** -/
theorem diophPred_weil_subst {α γ : Type} [Finite α] {P : (α → M) → Prop} (hP : DiophPred P)
    (F : α → (γ → K) → M) (hF : ∀ a, KPoly β (F a)) :
    DiophPred (fun v : γ → K => P (fun a => F a v)) := by
  have h1 := R2C.diophPred_weilRes β hP
  have h2 := R2C.diophPred_subst h1 (fun s v => β.repr (F s.1 v) s.2) (fun s => hF s.1 s.2)
  refine DiophPred.congr (fun v => ?_) h2
  have e : R2C.ofCoords β (fun s : α × Fin m => β.repr (F s.1 v) s.2) = fun a => F a v := by
    funext a
    exact β.sum_repr (F a v)
  show P (R2C.ofCoords β _) ↔ _
  rw [e]

namespace KPoly

variable {β} {γ : Type}

theorem add {F G : (γ → K) → M} (hF : KPoly β F) (hG : KPoly β G) :
    KPoly β (fun v => F v + G v) := fun k => by
  simpa only [map_add, Finsupp.add_apply] using (hF k).add (hG k)

theorem linear {F : (γ → K) → M} (hF : KPoly β F) (φ : M →ₗ[K] M) :
    KPoly β (fun v => φ (F v)) := by
  intro k
  have e : ∀ v, β.repr (φ (F v)) k = ∑ i, β.repr (F v) i * β.repr (φ (β i)) k := by
    intro v
    conv_lhs => rw [← β.sum_repr (F v)]
    simp only [map_sum, map_smul, Finsupp.finsetSum_apply, Finsupp.smul_apply, smul_eq_mul]
  simp only [e]
  exact R2C.isPolyFun_sum _ _ (fun i => (hF i).mul (IsPolyFun.const _))

theorem algEquiv {F : (γ → K) → M} (hF : KPoly β F) (τ : M ≃ₐ[K] M) :
    KPoly β (fun v => τ (F v)) := by
  have := hF.linear τ.toLinearMap
  simpa only [AlgEquiv.toLinearMap_apply] using this

theorem algebraMap' {g : (γ → K) → K} (hg : IsPolyFun g) :
    KPoly β (fun v => algebraMap K M (g v)) := by
  intro k
  have e : ∀ v, β.repr (algebraMap K M (g v)) k = g v * β.repr 1 k := by
    intro v
    rw [Algebra.algebraMap_eq_smul_one, map_smul, Finsupp.smul_apply, smul_eq_mul]
  simp only [e]
  exact hg.mul (IsPolyFun.const _)

theorem sum_basis {g : Fin m → (γ → K) → K} (hg : ∀ i, IsPolyFun (g i)) :
    KPoly β (fun v => ∑ i, g i v • β i) := by
  intro k
  have e : ∀ v, β.repr (∑ i, g i v • β i) k = g k v := by
    intro v
    rw [β.repr_sum_self]
  simp only [e]
  exact hg k

/-- The `M`-values `(x, y, flag)` read off a block of `K`-variables are `K`-polynomial. -/
theorem codeVal {g : Fin (m + m + 1) → γ} (t : Fin 3) :
    KPoly β (fun v => R3A.codeVal β (fun l => v (g l)) t) := by
  fin_cases t
  · exact sum_basis (β := β) (g := fun i v => v (g (Fin.castSucc (Fin.castAdd m i))))
      (fun i => IsPolyFun.var _)
  · exact sum_basis (β := β) (g := fun i v => v (g (Fin.castSucc (Fin.natAdd m i))))
      (fun i => IsPolyFun.var _)
  · exact algebraMap' (β := β) (IsPolyFun.var (g (Fin.last _)))

end KPoly

end KPoly

/-! ## Polynomial functions on `K` -/

section PolyK

variable {R : Type} [CommRing R]

theorem isPolyFun_prod {α ι : Type} (s : Finset ι) (f : ι → (α → R) → R)
    (h : ∀ i, IsPolyFun (f i)) : IsPolyFun (fun v => ∏ i ∈ s, f i v) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (IsPolyFun.const (α := α) (1 : R))
  | insert a s ha ih =>
    simp only [Finset.prod_insert ha]
    exact (h a).mul ih

theorem isPolyFun_eval₂ {S : Type} [CommRing S] (φ : S →+* R) (p : Polynomial S) {α : Type}
    (a : α) : IsPolyFun (fun v : α → R => p.eval₂ φ (v a)) := by
  simp only [Polynomial.eval₂_eq_sum_range]
  exact R2C.isPolyFun_sum _ _ (fun i => (IsPolyFun.const _).mul ((IsPolyFun.var a).pow i))

end PolyK

end R5B
end H10NumberFields

#print axioms H10NumberFields.R5B.diophPred_subst_rat
#print axioms H10NumberFields.R5B.diophPred_weil_subst
#print axioms H10NumberFields.R5B.RatDioph.inv
