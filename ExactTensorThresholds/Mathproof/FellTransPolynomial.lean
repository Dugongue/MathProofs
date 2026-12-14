import Mathlib.Analysis.Complex.Exponential
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
import Mathlib.RingTheory.MvPolynomial.Basic

/-!
# Polynomial exponentials of independent logarithms

The sole transcendence input is the statement of OpenAI, *Schanuel's
conjecture* (December 2026), Theorem 1.1. It is a hypothesis throughout.
The argument compares the generated fields using the transcendence basis
criterion, then tests linear independence in a polynomial ring.
-/

namespace PolynomialExponentials

open MvPolynomial Set

/-- The complex Schanuel bound, including the empty family. -/
def SchanuelBound : Prop :=
  ∀ (n : ℕ) (z : Fin n → ℂ), LinearIndependent ℚ z →
    (n : Cardinal) ≤ Algebra.trdeg ℚ (IntermediateField.adjoin ℚ
      (range z ∪ range (Complex.exp ∘ z)))

private theorem in_subring {A : Type} [Field A] [Algebra ℚ A]
    (B : Subalgebra ℚ A) {x : A} (hx : x ∈ B) : IsAlgebraic B x :=
  isAlgebraic_algebraMap (A := A) (⟨x, hx⟩ : B)

private theorem transfer {S : Set ℂ} {I : Type} [Fintype I] (y : I → ℂ)
    (cover : ∀ z ∈ S, IsAlgebraic ℚ z ∨ z ∈ Algebra.adjoin ℚ (range y))
    (bound : (Fintype.card I : Cardinal) ≤ Algebra.trdeg ℚ (IntermediateField.adjoin ℚ S)) :
    AlgebraicIndependent ℚ y := by
  let T := S ∪ range y
  let K := IntermediateField.adjoin ℚ T
  let Y : I → K := fun i => ⟨y i, IntermediateField.subset_adjoin _ _ (Or.inr (mem_range_self i))⟩
  let B := Algebra.adjoin ℚ (range Y)
  have lift_mem (z : ℂ) (hz : z ∈ Algebra.adjoin ℚ (range y)) :
      ∀ h : z ∈ K, (⟨z, h⟩ : K) ∈ B := by
    have incl : Algebra.adjoin ℚ (range y) ≤ K.toSubalgebra :=
      Algebra.adjoin_le fun _ h => IntermediateField.subset_adjoin _ _ (Or.inr h)
    induction hz using Algebra.adjoin_induction with
    | mem z hz =>
      obtain ⟨i,rfl⟩ := hz
      exact fun _ => Algebra.subset_adjoin (mem_range_self (f := Y) i)
    | algebraMap r => exact fun _ => B.algebraMap_mem r
    | add x y hx hy ix iy =>
      exact fun _ => B.add_mem (ix (incl hx)) (iy (incl hy))
    | mul x y hx hy ix iy =>
      exact fun _ => B.mul_mem (ix (incl hx)) (iy (incl hy))
  have alg (z : ℂ) (hz : z ∈ K) : IsAlgebraic B (⟨z, hz⟩ : K) := by
    refine IntermediateField.adjoin_induction (F := ℚ) (s := T)
      (p := fun x h => IsAlgebraic B (⟨x, h⟩ : K)) ?_ ?_ ?_ ?_ ?_ hz
    · intro x hx
      have d : IsAlgebraic ℚ x ∨ x ∈ Algebra.adjoin ℚ (range y) :=
        hx.elim (cover x) (fun h => Or.inr (Algebra.subset_adjoin h))
      rcases d with h | h
      · apply IsAlgebraic.extendScalars (R := ℚ) (algebraMap ℚ B).injective
        exact (isAlgebraic_algHom_iff K.val K.val.injective).mp h
      · exact in_subring B (lift_mem x h _)
    · intro r
      exact in_subring B (B.algebraMap_mem r)
    · exact fun _ _ _ _ a b => a.add b
    · exact fun _ _ a => a.inv
    · exact fun _ _ _ _ a b => a.mul b
  let _ : Algebra.IsAlgebraic B K := ⟨fun z => alg z z.property⟩
  let f : IntermediateField.adjoin ℚ S →ₐ[ℚ] K :=
    IntermediateField.inclusion (IntermediateField.adjoin.mono _ _ _ subset_union_left)
  have h := bound.trans (trdeg_le_of_injective f f.injective)
  rw [← Cardinal.mk_fintype] at h
  exact (Algebra.IsAlgebraic.isTranscendenceBasis_of_le_trdeg_of_finite ℚ Y h).1.map'
    (f := K.val) K.val.injective

/-- Exchange logarithms for exponential values when the remaining entries
are algebraic numbers or polynomial expressions in the retained entries. -/
theorem exchange (sc : SchanuelBound) {I : Type} [Fintype I] (z y : I → ℂ)
    (hz : LinearIndependent ℚ z)
    (h : ∀ a ∈ range z ∪ range (Complex.exp ∘ z),
      IsAlgebraic ℚ a ∨ a ∈ Algebra.adjoin ℚ (range y)) :
    AlgebraicIndependent ℚ y := by
  let e := (Fintype.equivFin I).symm
  apply transfer y h
  have bound := sc _ (z ∘ e) (hz.comp e e.injective)
  have hs : range (z ∘ e) ∪ range (Complex.exp ∘ z ∘ e) ⊆
      range z ∪ range (Complex.exp ∘ z) := by
    rintro _ (⟨i,rfl⟩ | ⟨i,rfl⟩)
    · exact Or.inl ⟨e i,rfl⟩
    · exact Or.inr ⟨e i,rfl⟩
  let f := IntermediateField.inclusion (IntermediateField.adjoin.mono ℚ _ _ hs)
  exact bound.trans (trdeg_le_of_injective f f.injective)

theorem independent_logs (sc : SchanuelBound)
    {I : Type} [Fintype I] (x : I → ℂ)
    (hx : LinearIndependent ℚ x) (ha : ∀ i, IsAlgebraic ℚ (Complex.exp (x i))) :
    AlgebraicIndependent ℚ x := by
  apply exchange sc x x hx
  rintro a (h | ⟨i,rfl⟩)
  · exact Or.inr (Algebra.subset_adjoin h)
  · exact Or.inl (ha i)

/-- Joint independence for any family of polynomials linearly independent
together with the coordinate functions. Constants are allowed. -/
theorem polynomial_exponentials (sc : SchanuelBound)
    {I J : Type} [Fintype I] [Fintype J] (x : I → ℂ)
    (hx : LinearIndependent ℚ x) (ha : ∀ i, IsAlgebraic ℚ (Complex.exp (x i)))
    (P : J → MvPolynomial I ℚ)
    (hp : LinearIndependent ℚ (Sum.elim X P)) :
    AlgebraicIndependent ℚ (Sum.elim x (fun j => Complex.exp (aeval x (P j)))) := by
  let y : I ⊕ J → ℂ := Sum.elim x (fun j => Complex.exp (aeval x (P j)))
  let z : I ⊕ J → ℂ := (aeval x : MvPolynomial I ℚ →ₐ[ℚ] ℂ) ∘ Sum.elim X P
  have hz : LinearIndependent ℚ z :=
    hp.map_injOn (aeval x).toLinearMap
      (algebraicIndependent_iff_injective_aeval.mp (independent_logs sc x hx ha)).injOn
  have xi : range x ⊆ range y := by
    rintro _ ⟨i,rfl⟩
    exact ⟨.inl i,rfl⟩
  apply exchange sc z y hz
  rintro _ (⟨i,rfl⟩ | ⟨i,rfl⟩)
  · right
    apply Algebra.adjoin_mono xi
    rw [Algebra.adjoin_range_eq_range_aeval]
    exact ⟨Sum.elim X P i, rfl⟩
  · cases i with
    | inl i =>
      left
      change IsAlgebraic ℚ (Complex.exp (aeval x (X i : MvPolynomial I ℚ)))
      rw [aeval_X]
      exact ha i
    | inr j =>
      exact Or.inr (Algebra.subset_adjoin (show _ ∈ range y from ⟨.inr j,rfl⟩))

/-- For a nonzero logarithm of an algebraic number, adjoining exponentials
of any distinct powers except the first preserves joint independence.
The exponent zero includes Euler's number. -/
theorem power_exponentials (sc : SchanuelBound)
    (u : ℂ) (hu : u ≠ 0) (ha : IsAlgebraic ℚ (Complex.exp u))
    {J : Type} [Fintype J] (d : J → ℕ) (hd : Function.Injective d)
    (hne : ∀ j, d j ≠ 1) :
    AlgebraicIndependent ℚ (Sum.elim (fun _ : Unit => u)
      (fun j => Complex.exp (u ^ d j))) := by
  let P := fun j => (X () : MvPolynomial Unit ℚ) ^ d j
  let f : Unit ⊕ J → ℕ := Sum.elim (fun _ => 1) d
  have hf : Function.Injective f := by
    rintro (i | i) (j | j) h
    · exact congrArg Sum.inl (Subsingleton.elim i j)
    · exact False.elim (hne j h.symm)
    · exact False.elim (hne i h)
    · exact congrArg Sum.inr (hd h)
  have hl := (basisMonomials Unit ℚ).linearIndependent.comp
    ((Finsupp.single ()) ∘ f) ((Finsupp.single_injective ()).comp hf)
  rw [coe_basisMonomials] at hl
  have e : (fun s => (monomial s (1 : ℚ) : MvPolynomial Unit ℚ)) ∘
      (Finsupp.single () ∘ f) = Sum.elim X P := by
    funext i
    cases i with
    | inl i =>
      cases i
      rfl
    | inr i => exact X_pow_eq_monomial.symm
  rw [e] at hl
  have result := polynomial_exponentials sc (fun _ : Unit => u)
    (linearIndependent_unique_iff.mpr hu) (fun _ => ha) P hl
  simpa only [P, map_pow, aeval_X] using result

/-- A system with parameter slots and witness slots. Its coefficients are rational. -/
def Solvable {D W E K : Type} [Field K] [Algebra ℚ K]
    (a : D → K) (F : E → MvPolynomial (D ⊕ W) ℚ) : Prop :=
  ∃ w : W → K, ∀ i, aeval (Sum.elim a w) (F i) = 0

private theorem transport {D W E K L : Type} [Field K] [Field L]
    [Algebra ℚ K] [Algebra ℚ L] {a : D → K} {b : D → L}
    (f : K →ₐ[ℚ] L) (hf : ∀ d, f (a d) = b d)
    (F : E → MvPolynomial (D ⊕ W) ℚ) :
    Solvable a F → Solvable b F := by
  rintro ⟨w, hw⟩
  refine ⟨f ∘ w, fun i => ?_⟩
  have eq : (fun k => f (Sum.elim a w k)) = Sum.elim b (f ∘ w) := by
    funext k
    cases k with
    | inl d => exact hf d
    | inr j => rfl
  rw [← eq, ← comp_aeval_apply, hw, map_zero]

/-- Rational-function witnesses exist exactly when witnesses exist over the
field generated by the concrete parameters. No extension of either field
is allowed here. This applies in particular to tensor restriction equations. -/
theorem symbolic_solvability {D W E : Type} (a : D → ℂ)
    (ha : AlgebraicIndependent ℚ a) (F : E → MvPolynomial (D ⊕ W) ℚ) :
    Solvable (fun d : D => algebraMap (MvPolynomial D ℚ)
      (FractionRing (MvPolynomial D ℚ)) (X d)) F ↔
    Solvable (fun d => (⟨a d, IntermediateField.subset_adjoin _ _
      (mem_range_self d)⟩ : IntermediateField.adjoin ℚ (range a))) F := by
  let e := ha.aevalEquivField
  let b := fun d : D => algebraMap (MvPolynomial D ℚ)
    (FractionRing (MvPolynomial D ℚ)) (X d)
  let c := fun d => (⟨a d, IntermediateField.subset_adjoin _ _
    (mem_range_self d)⟩ : IntermediateField.adjoin ℚ (range a))
  have he : ∀ d, e (b d) = c d := by
    intro d
    apply Subtype.ext
    exact (ha.aevalEquivField_algebraMap_apply_coe (X d)).trans (aeval_X _ d)
  refine ⟨transport e.toAlgHom he F, transport e.symm.toAlgHom ?_ F⟩
  intro d
  exact e.symm_apply_eq.mpr (he d).symm

end PolynomialExponentials

