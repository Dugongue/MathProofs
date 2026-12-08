# Riemann Hypotheses and the Manin Project: Index

Status: index of written proofs, not independently audited. Conditional results depend on the cited GRH statements.

This package indexes twelve packages. Each one applies two recent GRH-type statements to the Manin / Hilbert's-tenth-problem project: product systems, product × Pell, three-product strata H_3, function rings, degree sets and number-field H10. The two statements have different status, and every package keeps them apart.

- **DGRH (Lean-verified).** RH, and GRH for every Dirichlet L-function. Source: L. Alpöge with Claude, a Lean proof of RH and GRH for Dirichlet L-functions, November 2026. It has been checked by machine and by kernel replay, but no human has checked it. By Kronecker–Weber it also covers Dedekind zeta functions of abelian number fields.
- **ERH (announced).** GRH for the Dedekind zeta function of every number field, together with Artin holomorphy and the Dedekind conjecture. Source: L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. Only the statements have been released, with no proof. Results that use them are CONDITIONAL.

## Headline findings

1. **One of the two always suffices.** Every GRH-type hypothesis found in the project's written results needs only DGRH or only ERH. Artin holomorphy is never needed, and GRH for L(E,s) is never needed. ERH alone gives GRH for finite-order Hecke L-functions and effective Chebotarev; adding Artin holomorphy gives full Artin GRH. See GRHDependencyTableForArithmeticDecisionResults and ArtinAndHeckeGRHFromAnnouncedERH.
2. **Complexity moves under ERH.**
   - HN ∈ AM (Koiran) now rests on ERH alone; it needs GRH for a single non-Galois ζ_K.
   - Constant-coefficient H10 over C[z], O(C), C^ω, C^∞ and C⁰ is exactly HN.
   - Class number, class group and principal-ideal testing are in NP ∩ coNP.
   - Norm equations with fixed degree and boundedly many prime factors are in NP ∩ coNP.
   - Under DGRH alone: "h_F ≥ m" is in NP for abelian F, and the abelian zero-dimensional promise HN is in promise-AM.
3. **Some cases need no GRH at all.**
   - The real-quadratic ternary H_3 case is decidable.
   - Hasse-principle densities for three-product fibres are worked out, with a prime-free fibre bound of M^{2+ε}.
   - The self-degree set of the x⁴ − x + 1 mapping torus equals the norm set of O_K and is in NP ∩ coNP.
   - Shifted product × Pell has a splitting obstruction when Δ is not a square.
4. **Product × Pell beyond earlier packages, under ERH.**
   - The general norm w is handled.
   - Shifted forms with Δ a square are decidable.
   - Hypothesis (H) is given with an explicit prime bound.
   - A bookkeeping gap in the earlier non-Lucas sufficiency proof is closed.

   DGRH is not enough for these: the Kummer fields involved are non-abelian.
5. **Logic.** The primitive-root predicate over prime fields gives a decidable "infinitely many p" theory for sentences without variables, under ERH. No arithmetical level, tier or definability result of the project moves under either statement, since both are Π⁰₁. Z-definability over number fields is also unchanged: the missing input is central values of twisted L(E⊗χ, s).

## Packages

| Package | Uses | Main result |
|---|---|---|
| [ArtinAndHeckeGRHFromAnnouncedERH](../ArtinAndHeckeGRHFromAnnouncedERH/) | ERH | ERH ⇒ finite-order Hecke GRH and effective Chebotarev; adding Artin holomorphy gives Artin GRH |
| [GRHDependencyTableForArithmeticDecisionResults](../GRHDependencyTableForArithmeticDecisionResults/) | both | about 45 results sorted; DGRH or ERH alone always suffices |
| [ThreeProductTernaryRealQuadraticCase](../ThreeProductTernaryRealQuadraticCase/) | none | real-quadratic ternary H_3 case decidable, unconditionally |
| [ThreeProductSearchBoundsAndGRH](../ThreeProductSearchBoundsAndGRH/) | DGRH | unconditional search bound; DGRH only improves a least-prime exponent |
| [HilbertNullstellensatzInAMUnderAnnouncedERH](../HilbertNullstellensatzInAMUnderAnnouncedERH/) | ERH, DGRH | HN ∈ AM on ERH alone; abelian promise-HN under DGRH |
| [ModPSolvabilityRealPlaceAndFunctionRingNullstellensatz](../ModPSolvabilityRealPlaceAndFunctionRingNullstellensatz/) | ERH | function-ring H10 equals HN; mod-p solvability determines real solvability |
| [ClassGroupsNormEquationsAndTheTwoRiemannHypotheses](../ClassGroupsNormEquationsAndTheTwoRiemannHypotheses/) | both | class groups and norm equations in NP ∩ coNP; no definability change |
| [HassePrincipleDensitiesForThreeProductFibres](../HassePrincipleDensitiesForThreeProductFibres/) | none / DGRH | fibre densities; prime-free fibre choice |
| [PrimitiveRootPredicateOverPrimeFieldsUnderAnnouncedERH](../PrimitiveRootPredicateOverPrimeFieldsUnderAnnouncedERH/) | ERH | "infinitely many p" decidable for sentences without variables |
| [SelfDegreesOfAQuarticMappingTorusAreNorms](../SelfDegreesOfAQuarticMappingTorusAreNorms/) | none | D(X,X) = Nm(O_K), K = Q(α), α⁴ − α + 1 = 0; NP ∩ coNP |
| [AuxiliaryPrimeChoicesAndTheTwoRiemannHypotheses](../AuxiliaryPrimeChoicesAndTheTwoRiemannHypotheses/) | both | census of 12 auxiliary-prime choices; no complexity class changes |
| [ProductPellGeneralNormsAndShiftedForms](../ProductPellGeneralNormsAndShiftedForms/) | ERH | general-norm and shifted product × Pell; explicit (H) |

## Open questions

- Product × Pell:
  - Can the Artin-type hypothesis (H) be obtained from DGRH alone?
  - Is the splitting obstruction sufficient when Δ is not a square?
  - Can κ = [M : M^ab] be removed from the exponent of the explicit prime?
- H_3:
  - The cone-fibre case h ≡ 0.
  - Is the p-adic precision polynomial in the input size?
- Is the zero-dimensional fragment of H10 over C[z] in PH under ERH?
- Is HN ∈ AM true for solvable Galois groups under DGRH alone?
- Is the integral norm equation with unboundedly many prime factors NP-hard?
- Is "h_F ≤ m" in NP for abelian F under DGRH?
- What is the existential theory of the primitive-root predicate?
- Self-degree sets of general mapping tori.

## Credits

- L. Alpöge with Claude: Lean proof of RH and GRH for Dirichlet L-functions, November 2026.
- L. Alpöge and coauthor: announced statements, December 2026.
- Classical results used throughout: Lagarias–Odlyzko, Bach, Koiran, Hooley, Lenstra, Thiel, Buchmann, Weinberger, Colliot-Thélène–Xu, Linnik, Burgess, Kronecker–Weber.
