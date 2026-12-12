import Mathproof.H10NumberFields.Interfaces

/-!
# L4: Lemma A.3 of arXiv 2612.08971 (testing at odd valuations)

Lemma A.3 (l.1834): for any number field `F` there is a Diophantine `D ⊆ F` containing `𝓞_F`
such that no element of `D` has negative odd valuation at any finite place.

It is used only inside the proof of Lemma 3.10 (§A.2), which L3 carries inside its
`Gap_Prop313`; it is not on the Lean path of `TheoremB`. Its proof cites
[BB26-Th, Thm. A] (Bhargava–Burungale, "manuscript, November 2026", unpublished), stated here as
`Gap_BB26Th_ThmA`; the norm-polynomial argument (l.1838–1858, which also uses Rumely [Rum80, §3])
is `Gap_LemmaA3_normPolynomial`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace L4

open NumberField IsDedekindDomain

/-- No negative odd valuation at any finite place. -/
def NoNegOddVal (F : Type) [Field F] [NumberField F] (S : Set (Fin 1 → F)) : Prop :=
  ∀ y ∈ S, ∀ v : HeightOneSpectrum (𝓞 F), ¬ (ord F v (y 0) < 0 ∧ Odd (ord F v (y 0)))

/-- **Lemma A.3** (arXiv 2612.08971, l.1834). -/
def LemmaA3 : Prop :=
  ∀ (F : Type) [Field F] [NumberField F], ∃ S : Set (Fin 1 → F), IsDiophantine F S ∧
    (∀ x : 𝓞 F, (fun _ => (x : F)) ∈ S) ∧ NoNegOddVal F S

/-- **Gap** [BB26-Th, Thm. A], as quoted in the proof of Lemma A.3 (arXiv 2612.08971, l.1836):
a Diophantine `Ψ ⊆ F` containing `ℤ` with no element of negative odd valuation.
Unpublished (cited as a November 2026 manuscript). -/
def Gap_BB26Th_ThmA : Prop :=
  ∀ (F : Type) [Field F] [NumberField F], ∃ S : Set (Fin 1 → F), IsDiophantine F S ∧
    (∀ z : ℤ, (fun _ => (z : F)) ∈ S) ∧ NoNegOddVal F S

/-- **Gap**: the proof of Lemma A.3 proper (arXiv 2612.08971, l.1838–1858): from `Ψ ⊇ ℤ` to
`D ⊇ 𝓞_F` via the coefficients of `G(Y,T) = N_{F/ℚ}(1 + a(Y) a(T))`, valuations in the normal
closure at unramified primes, and Rumely's Diophantine valuation rings [Rum80, §3] at the
ramified ones. -/
def Gap_LemmaA3_normPolynomial : Prop := Gap_BB26Th_ThmA → LemmaA3

theorem lemmaA3 (g : Gap_BB26Th_ThmA) (gn : Gap_LemmaA3_normPolynomial) : LemmaA3 := gn g

/-- Non-vacuity: the conditions are not satisfied by everything — `S = Set.univ` violates
`NoNegOddVal` as soon as some element has valuation `-1`; and `∅` violates the containment.
Here: `∅` never contains `0 ∈ 𝓞 F`, so `LemmaA3` is not trivially true by the empty set. -/
theorem empty_not_witness (F : Type) [Field F] [NumberField F] :
    ¬ (∀ x : 𝓞 F, (fun _ => (x : F)) ∈ (∅ : Set (Fin 1 → F))) := fun h => h 0

end L4
end H10NumberFields

#print axioms H10NumberFields.L4.lemmaA3
