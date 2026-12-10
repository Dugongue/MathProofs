# Recognising Hodge classes: membership, certificates and dimension

**Status: informal, not independently audited.** The statements are elementary given the cited inputs. Parts may well be folklore. See the honest assessment below.

## Statements

Let X be smooth projective over ℚ̄ and λ a rational Betti class of degree 2p.

- **Theorem 1 (proved).** "λ is a Hodge class" is Π⁰₁, uniformly. It is a finite conjunction of vanishing statements for periods ⟨PD(λ), ω⟩, with ω running over F^{d−p+1} of algebraic de Rham cohomology.
- **Theorem 2 (proved).** "λ is algebraic" is Σ⁰₁: search for a cycle, then compute its integral class exactly. Hence HC_p(X) ⇒ membership is decidable. Unconditional for p ∈ {0, 1, d − 1, d} (Lefschetz (1,1), hard Lefschetz) and for every X on which HC is known.
- **Theorem 3 (proved modulo the Kontsevich–Zagier formal-relation conjecture, named).** Membership is decidable for every X and every p.
- **Theorem 4 (proved, using the companion package).** Membership and dimension come apart. For p = 1, membership is decidable unconditionally, while the dimension ρ is Turing equivalent to the ℂ(t)-torsor problem TOR2 of PicardNumbersFromTorsorPointsOverCt.
- **Proposition 5 (schema).** Hodge membership and Th(ℝ, exp) have the same logical shape: a Π⁰₁ zero test, decidable iff true vanishings are certifiable. For Hodge membership the certifying hypothesis is HC or KZ; for Th(ℝ, exp) it is Weak Schanuel.

## Relation to earlier results in this collection

| Earlier result | What happens here |
|---|---|
| HodgeSandwichAndUniformWitnessReductions (generic HC is Σ⁰₁; membership does not give dimension) | pointwise version: membership is Δ⁰₁ under HC_p or KZ. The dimension gap is made exact for p = 1 through TOR2 |
| RealExponentialDecidabilityIsZeroRecognition (Th(ℝ,exp) ≡_T a Π⁰₁ zero test) | same shape (Proposition 5); no reduction between the two is claimed |
| HilbertTenthForCurvesOverCtAndPicardNumbers | enters through Theorem 4(b) |
| **New** | Hodge membership is decidable under KZ alone, without HC (Theorem 3). Hodge membership in degrees 2 and 2d − 2 is decidable unconditionally, while the dimension in degree 2 is as hard as a Diophantine problem over ℂ(t) |

Honest assessment: Theorems 1 and 2 are probably folklore. Theorem 3 is a short observation. The value of the package is the clean separation between membership (decidable from either of two conjectures, and unconditional in low degree) and dimension (tied to arithmetic over ℂ(t)). It does not subsume several strong results, and it does not meet a "fundamental law" bar.

## Prior art

Kontsevich–Zagier, *Periods* (2001), the formal-relation conjecture, cited by name. Huber–Müller-Stach, *Periods and Nori Motives*, for the equivalence of period definitions, cited by name. Poonen–Testa–van Luijk, arXiv 1210.3720 (abstract opened). Markman, arXiv 2509.23403, quoted from a companion package and not opened. Companion packages HodgeSandwichAndUniformWitnessReductions, HodgeObstacleMapAndSynthesis, RealExponentialDecidabilityIsZeroRecognition, PicardNumbersFromTorsorPointsOverCt.

## Open questions

1. Is Hodge membership decidable unconditionally for abelian varieties? A route is through André's motivated cycles, which are enumerable; not checked here.
2. Is h_p(X) computable under HC_p alone, for p ≥ 2? This needs Σ⁰₁ certificates for upper bounds.
3. Is there a reduction between Hodge membership and KCP₀ (real exponentiation)?
4. Does the Grothendieck period conjecture, as opposed to KZ, give decidability of membership?

## Credits

Cited authors: M. Kontsevich, D. Zagier; A. Huber, S. Müller-Stach; B. Poonen, D. Testa, R. van Luijk; E. Markman; A. Macintyre, A. Wilkie; S. Lefschetz.
