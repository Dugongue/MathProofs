# The Grothendieck ring of complex varieties is not reduced

**Status: informal written proof, for review. Not independently audited. Prior art was searched for and not found;
the search was not exhaustive.**

## Statement

There is a nonzero element x of K₀(Var_C) with x² = 0. The same holds over every algebraically closed field of
characteristic 0 containing a field of definition of the abelian variety below.

This would answer, in characteristic 0, the question of Bot–Cangini–van Santen (arXiv 2509.10464) whether the
Grothendieck ring of varieties contains nilpotent elements.

## Construction

Let B be the definite quaternion algebra over Q ramified at {11, ∞} and O a maximal order; O has class number 2.

1. By Shimura (Ann. of Math. 78, 1963), there is a complex abelian variety A of dimension 6 with End(A) = O (a very
   general member of the PEL family of type III with m = 3).
2. Let I be a non-principal right ideal of O and A_I = I ⊗_O A (Serre's tensor construction). Then A_I is not
   isomorphic to A, because the construction is fully faithful on projective modules.
3. Every locally free right O-module of rank 2 is free: GL₂(B) has reduced-norm-one subgroup SL₂(B), which is simply
   connected with noncompact real points, so strong approximation applies, and the reduced norm condition is met
   because Q has class number 1. Hence I ⊕ O ≅ O² ≅ I ⊕ I, and so A_I × A ≅ A × A ≅ A_I × A_I as varieties.
4. Put x = [A_I] − [A]. Then x² = [A_I × A_I] − 2[A_I × A] + [A × A] = 0.
5. x ≠ 0: by Larsen–Lunts, K₀(Var_C)/(L) ≅ Z[SB]; if x were 0 then A_I and A would be stably birational, hence
   have isomorphic Albanese varieties, hence be isomorphic.

This is Poonen's 2002 argument that K₀(Var) is not a domain, run with a noncommutative endomorphism ring for which
cancellation of projective modules fails. With a commutative (Dedekind) endomorphism ring the same argument gives
zero divisors but never nilpotents.

The full proof, with the general statement (Theorem 1), the strong-approximation lemma (Lemma 2) and the theorem
(Theorem 3), is in [Proof.md](Proof.md).

## What to check

- Shimura 1963, Theorem 5: that type III with m = 3 is not among the exceptional cases, for every definite
  quaternion algebra over Q, so that the very general member has endomorphism algebra exactly B. This is the one
  input taken on citation.
- Prior art.
- Whether a point with End = O exists over the algebraic closure of Q (expected from Masser's specialization
  theorem; not checked).

## Related

The characteristic-p analogue (nilpotents in K₀(Var_k) for every k ⊇ F̄_p and every prime p, where x² = 0 is
unconditional but x ≠ 0 depends on Larsen–Lunts in characteristic p) is in
[ResolutionFallout/GrothendieckRingNilpotents.md](../ResolutionFallout/GrothendieckRingNilpotents.md), together
with a proof that no motivic measure additive on abelian varieties can detect such classes.

## Credits

Poonen (the tensor construction and the zero-divisor argument), Larsen–Lunts, Shimura, Eichler and
Kneser–Platonov (strong approximation), Bot–Cangini–van Santen (the question).
