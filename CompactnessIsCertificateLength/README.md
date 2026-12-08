# No algebraic compactness law: only certificate length gives NP

Status: **informal, not independently audited.** The refutation (§1) uses only prior packages, each cited; Theorems 2 and 3 are proved below; Theorem 4 is new and proved; the remaining items are labelled.

## The candidate law

A tempting summary of the complexity results built on Manin's Conjecture 7.2 is:

> **(CL)** Every bounding device — a box, idempotence, finite residue data, finite stalks, tropicalisation, genericity, bounded degree, few unknowns — turns the Σ⁰₁-complete bilinear problem into an NP-complete problem, or into something easier.

The evidence for (CL) is real: constant boxes (FeasibleManinBilinearSystems, 0eaa0f3), the Boolean and tropical semirings (IdempotentSemiringBilinearSystems, ff2d8ac), finite groups in 𝔹[G] (BooleanGroupSemiringsAndTheIdempotenceWall, c817a36), tropical configurations (TropicalConcurrenceWall, 85a7245), binomial systems (MonoidSchemeShadowOfManinsTheorem, 9038dd0), two-product systems (TwoProductSystemsAreInNP, b2ee67a), the concurrence-two stratum (ConcurrenceTwoStratumFieldFreeAndFeasible, db9d776) all fit.

**(CL) is false**, in both directions and for most device types. §1 gives the counterexamples from this repository; §2 gives what survives.

## §1 Counterexamples from the repository

| # | Device | Prior result (package, commit) | Outcome | Why (CL) fails |
|---|---|---|---|---|
| 1 | idempotence | BooleanGroupSemiringsAndTheIdempotenceWall, c817a36 | 𝔹[G] with torsion-free rank ≥ 2: Σ⁰₁-complete | idempotent, still at the wall |
| 2 | finite residue data | TropicalShadowsOfManinSystems, 4e6d39e | one fixed p-adic shadow (finitely many primes) has a Σ⁰₁-complete fibre | finite-place information bounds nothing |
| 3 | finite stalks | PierceStalkTransferForManinBilinearSystems, 8d8ed83 | uniformly decidable stalks realise any c.e. degree | finite local data, arbitrary global degree |
| 4 | real box | RealBilinearSystemsCentroidDichotomy, 89c0675 | boxed complex-type real B-systems (B_C) are ∃R-complete, while unboxed they are equivalent to the complex Nullstellensatz problem | compact, but over R: the box raises HN_C to ∃R; above NP unless NP = ∃R |
| 5 | bounded degree over C[z] | ManinBilinearProblemOverFieldsAndFunctionRings, b8b0dd9; CountingBoundedDegreeSolutionsOverPolynomialRings, 6e229b5 | ≡ Nullstellensatz problem (PSPACE, AM from announced ERH); component counting FPSPACE-complete | bounded degree bounds dimension, not bits |
| 6 | polynomial-time witnesses | PolynomialTimeWitnessRungsForEntireFunctionHilbertTenth, 6210f53 | Σ⁰₂-complete | a bounding device that *raises* the level above Σ⁰₁ |
| 7 | continuity | ComplexityOfContinuousSolutionsInOneComplexVariable, 72bb693 | decidable, 2-EXPTIME upper bound, NP-hard | decidable but far from NP |
| 8 | bounded concurrence | TriplePointSlicewiseRealisability, 15fb9dd | each slice τ ≤ k is AC⁰ over each infinite field, but over Q the tables are not uniformly computable | the device yields only non-uniform decidability |
| 9 | genericity | GenericDecidabilityOfManinSystemsAtFixedShape, 99cdf2c; DistributionalCompletenessOfBoundedBilinearSystems, 0a01a64 | generically decidable, yet every B has a Levin-complete distribution | generic easiness says nothing about NP |
| 10 | few unknowns | FewLeftUnknownsThreeToFive, cc5ba3f; TwoLeftUnknownBilinearSystemsAreNPComplete, c7a092c | BLIN_1 ∈ P; BLIN_2 ∈ NP only via announced effective Mordell; BLIN_3 contains sums of three cubes (open); BLIN_r undecidable for r ≥ 12 | few unknowns is not a bound at all past r = 2 |
| 11 | real compactness alone | ArchimedeanCompactnessLaw, companion | x_{i+1} = x_i², x_1 = 2: compact real locus, integer solution of 2^{n−1} bits | compact ⇒ decidable, not NP |

Eleven counterexamples. Rows 1–3 and 6 are not even decidable; rows 4, 5 and 7 are decidable but (under standard assumptions) outside NP; rows 8–11 fail uniformity or membership.

## §2 What survives

Call a device Δ on an existential problem over a countable structure with a fixed polynomial-time encoding **certificate-compact** if there is a polynomial-time verifier V and a polynomial p such that Δ(Sys) ≠ ∅ iff some certificate of length ≤ p(|Sys|) is accepted by V on Sys. This is NP-membership restated; the content is in which *structural* properties imply it.

**Theorem 2 (four routes to certificate compactness).** Each of the following implies certificate compactness, and every NP-membership result for a device in this repository uses one of them:

- **(W) witness length:** Δ bounds the bit length of some witness polynomially. Boxes (0eaa0f3, 02ac9e5, 053d102), finite structures (ff2d8ac, 12f9b48e), definite forms with polynomial log-radius (32973d9, 9d6d22c).
- **(V) polyhedral vertices:** the realisation space is a rational polyhedral complex of polynomial description, so a vertex or a rational point of polynomial bit size exists (Khachiyan, Papadimitriou). Tropical configurations (85a7245); tropical semirings by guessing maximisers and solving a linear program (ff2d8ac Thm 5); binomial systems over Z via the support semilattice and Smith normal form (9038dd0).
- **(S) succinct representation:** witnesses are exponentially long but have a polynomial-length description verifiable in polynomial time. Pell-type quadratics via Lagarias's certificates (b2ee67a; TwoUnknownDiophantineEquationsAreNPComplete), 2×2×2 integral cubes via compact certificates (8d4f4ca).
- **(H) height bounds:** an effective theorem gives polynomial height for some witness. ELLCOND via the announced Szpiro inequality (ExistenceOfEllipticCurvesWithGivenConductorIsInNP, 225d2b6); BLIN_2 and genus ≥ 2 curves via announced effective Mordell (c7a092c; RationalPointsOnHigherGenusCurvesInNP).

*Proof.* (W) guess and verify. (V) a nonempty rational polyhedron given by inequalities of bit size L has a point of bit size poly(L); the verifier checks the face pattern and the linear system. (S) is the definition, instantiated in each cited package. (H) reduces to (W). The second sentence is the content of the classification in §1 and in the table of BooleanGadgetTransferLaw: every NP-membership claim there is checked to cite one of these. ∎

**(S) is genuinely needed.** Witness length is not the invariant: Pell-type instances have least solutions of exponential bit length (TwoUnknownEquationsWitnessSizeByGenus, 6a25002) and are nonetheless in NP. So the law is "certificate length", not "witness length".

**Theorem 3 (what real-size devices give).** Over R, bounding the real size of witnesses does not lower ∃R-completeness: the existential theory of the reals is ∃R-complete already restricted to instances whose solution set lies in a ball of radius 2 (Schaefer and Štefankovič, *Fixed points, Nash equilibria, and the existential theory of the reals*, 2017). Hence a real box can at best produce ∃R, matching row 4, and NP only if NP = ∃R.

**The corrected law.** *A bounding device produces NP exactly through one of (W), (V), (S), (H); it produces the existential theory of the field when it bounds only real or complex size; and an algebraic restriction of the coefficient structure (idempotence, residue data, stalks, genericity, degree, few unknowns) has no complexity consequence by itself.* NP-hardness, when present, comes from BooleanGadgetTransferLaw and is independent of the device.

## §3 New case

**Theorem 4.** Let G be a finitely generated abelian group with a fixed generating set and word metric, and B a nonzero bilinear map to which Theorem 3 of ff2d8ac applies. Consider B-systems over 𝔹[G] whose unknown sets are required to lie in the ball of radius N, with N in unary. This problem is NP-complete for every G, including torsion-free rank ≥ 2, where the unbounded problem is Σ⁰₁-complete (c817a36).

*Proof.* Membership (W): an unknown is a subset of a ball with poly(N) elements (rank fixed); unions and Minkowski sums of such sets lie in the ball of radius 2N and are computed in polynomial time, so a solution is a polynomial-size witness. Hardness: the support retraction 𝔹[G] → 𝔹, S ↦ [S ≠ ∅], with section 1 ↦ {0} (BooleanGadgetTransferLaw, Theorem 3 there) transfers the Boolean 3-CNF gadget; its witnesses are ∅ and {0}, inside every ball. ∎

Theorem 4 isolates the device: on 𝔹[Z²] idempotence alone leaves Σ⁰₁-completeness, and adding a length bound, not more idempotence, gives NP-completeness.

## Prediction

**Conjecture 5.** The positive-existential theory of (N, max, ·) (open, c817a36) is decidable via route (V) after taking logarithms on each prime: it is equivalent to linear constraints over exponent vectors together with comparisons of products of primes, and the law predicts NP-membership exactly if comparisons of products 2^a 3^b ⋯ against each other admit polynomial-size certificates (by Baker-type bounds on linear forms in logarithms the comparison of two given products is in P, but existentially quantified exponents may need (S)). Evidence (weak): NP-hardness holds (BooleanGadgetTransferLaw, Theorem 4 there); the undecidable idempotent cases in c817a36 use a second independent additive direction inside one element (a finite set in Z²), and an element of (N, max, ·) is a single number, so that mechanism has no direct analogue. This is a conjecture, not a reduction.

## Open questions

1. Is there an NP-membership result outside (W), (V), (S), (H)? A candidate is a certificate given by an interactive or algebraic proof that is not a description of a witness.
2. Row 7: is H10 over continuous functions of one complex variable in NP? The law gives no route.
3. Does (S) extend from rank-1 tori (Pell) to higher-rank tori (norm forms of degree ≥ 3)? Clause 3 of ArchimedeanCompactnessLaw leaves this open.

## Credits

F. Manin (Conjecture 7.2); J. C. Lagarias (succinct certificates for Pell equations); L. G. Khachiyan and C. H. Papadimitriou (bit size of rational polyhedra and integer programs); M. Schaefer and D. Štefankovič; A. Baker; the prior packages listed above.
