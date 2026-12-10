import Mathlib
import Mathproof.Manin72Full.Manin72Unconditional

/-!
# Audit 2026-12-10, S4: sandwich transfer with a Lean-proved source of undecidability

Companion of the v4.33 file `Mathproof/LibraryBridges/Claude/S4FunctionRingSandwich_20261210.lean`.
There, H10(ℤ) undecidability (MRDP) enters as a named classical hypothesis.  Here it is
replaced by the formalized Manin Conjecture 7.2 (`ManinKP.Manin72Unconditional.manin72`):
for every nonzero integer bilinear map `B : ℤ^m × ℤ^n → ℤ^p`, solvability of the integer
quadratic systems `ManinBilinear.rawSat B` (`Σ c · B(u_i, v_j) = d`, unknown vectors over ℤ)
is undecidable.  These are integer Diophantine systems, so the sandwich package's reduction
`G ↦ S_G` (Theorems A/B) applies to them; that reduction is the only unformalized input,
and it enters as the two hypotheses `hfwd`, `hbwd`.
-/

namespace Audit20261210.S4

open MvPolynomial

/-- A finite polynomial system with coefficients in `C` (unknowns indexed by `ℕ`). -/
abbrev System (C : Type*) [CommRing C] := List (MvPolynomial ℕ C)

/-- Solvability of a system over a `C`-algebra `R`. -/
def Solvable (C : Type*) [CommRing C] (R : Type*) [CommRing R] [Algebra C R]
    (S : System C) : Prop :=
  ∃ x : ℕ → R, ∀ p ∈ S, aeval x p = 0

theorem Solvable.map {C R R' : Type*} [CommRing C] [CommRing R] [CommRing R']
    [Algebra C R] [Algebra C R'] (φ : R →ₐ[C] R') {S : System C}
    (h : Solvable C R S) : Solvable C R' S := by
  obtain ⟨x, hx⟩ := h
  refine ⟨fun i => φ (x i), fun p hp => ?_⟩
  rw [← MvPolynomial.comp_aeval_apply (f := x) φ p, hx p hp, map_zero]

/-- **Sandwich principle** (from any source problem `P`). -/
theorem sandwich {C A R T : Type*} [CommRing C] [CommRing A] [CommRing R] [CommRing T]
    [Algebra C A] [Algebra C R] [Algebra C T] (i : A →ₐ[C] R) (j : R →ₐ[C] T)
    {ι : Type*} (P : ι → Prop) (S : ι → System C)
    (hfwd : ∀ n, P n → Solvable C A (S n)) (hbwd : ∀ n, Solvable C T (S n) → P n) :
    ∀ n, Solvable C R (S n) ↔ P n :=
  fun n => ⟨fun h => hbwd n (h.map j), fun h => (hfwd n h).map i⟩

/-- Undecidability transfer from an arbitrary undecidable source problem. -/
theorem undecidable_of_sandwich_src {C A R T : Type*} [CommRing C] [CommRing A]
    [CommRing R] [CommRing T] [Algebra C A] [Algebra C R] [Algebra C T]
    (i : A →ₐ[C] R) (j : R →ₐ[C] T)
    {α : Type*} [Primcodable α] (P : α → Prop) (hP : ¬ ComputablePred P)
    (dec : ℕ → System C) (f : α → ℕ) (hf : Computable f)
    (hfwd : ∀ a, P a → Solvable C A (dec (f a)))
    (hbwd : ∀ a, Solvable C T (dec (f a)) → P a) :
    ¬ ComputablePred (fun c => Solvable C R (dec c)) := by
  intro hR
  apply hP
  refine ComputablePred.computable_of_manyOneReducible ⟨f, hf, fun a => ?_⟩ hR
  exact (sandwich i j P (fun a => dec (f a)) hfwd hbwd a).symm

/-- **H10 is undecidable for every ring between `A` and `T`**, with the source of
undecidability the formalized Manin 7.2 (no classical hypothesis).  `hfwd`/`hbwd` are the
content of Theorems A/B of `HilbertTenthSandwichFunctionRings` applied to the integer
systems `rawSat B S` (with `A = ℚ[z₁,z₂]`, `T = C(ℂ², ℂ)`, `C = ℤ[z₁,z₂]` in the package). -/
theorem undecidable_of_sandwich_manin72 {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)) (hB : B ≠ 0)
    {C A R T : Type*} [CommRing C] [CommRing A] [CommRing R] [CommRing T]
    [Algebra C A] [Algebra C R] [Algebra C T] (i : A →ₐ[C] R) (j : R →ₐ[C] T)
    (dec : ℕ → System C) (f : ManinBilinear.RawSystem → ℕ) (hf : Computable f)
    (hfwd : ∀ S, ManinBilinear.rawSat B S → Solvable C A (dec (f S)))
    (hbwd : ∀ S, Solvable C T (dec (f S)) → ManinBilinear.rawSat B S) :
    ¬ ComputablePred (fun c => Solvable C R (dec c)) :=
  undecidable_of_sandwich_src i j (ManinBilinear.rawSat B)
    (ManinKP.Manin72Unconditional.manin72 B hB) dec f hf hfwd hbwd

/-- **No sandwich reduction when the top ring is decidable** (abstract Theorem 3 of
`ContinuousComplexFunctionsOneVariable`, `T = C(ℂ, ℂ)`), again from Manin 7.2. -/
theorem no_sandwich_reduction_manin72 {m n p : ℕ}
    (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)) (hB : B ≠ 0)
    {C A T : Type*} [CommRing C] [CommRing A] [CommRing T]
    [Algebra C A] [Algebra C T] (i : A →ₐ[C] T) (dec : ℕ → System C)
    (hT : ComputablePred (fun c => Solvable C T (dec c))) :
    ¬ ∃ f : ManinBilinear.RawSystem → ℕ, Computable f ∧
      (∀ S, ManinBilinear.rawSat B S → Solvable C A (dec (f S))) ∧
      (∀ S, Solvable C T (dec (f S)) → ManinBilinear.rawSat B S) := by
  rintro ⟨f, hf, hfwd, hbwd⟩
  exact undecidable_of_sandwich_manin72 B hB i (AlgHom.id C T) dec f hf hfwd hbwd hT

end Audit20261210.S4
