# Fixed-object universality: extensions (index)

This index lists fifteen packages that extend FixedObjectUniversalityForDecisionProblems ("Murphy's law for decision problems"). They answer its open questions Q2 and Q4, extend it to every level of the arithmetic hierarchy and to bounded versions, and determine which fixed arithmetic objects remain universal once the Alpöge et al. statements (Dec 2026) are taken as proved. All are written informal proofs and none has been independently audited.

## Theory
| Package | Result | Status |
|---|---|---|
| FixedObjectUniversalityThroughOneDefinablePortInterpretsArithmetic | Q4: through a definable port, fixed-object universality is equivalent to interpreting (ℕ,+,×), so it gives a gate and a pinned bilinear interface. Through a non-definable port there are counterexamples. It refutes an earlier gate conjecture and answers a question in the locality package. | PROVED |
| OneFixedBilinearObjectRealisesExactlyNPWhileFixedAffineObjectsAreAutomatic | One fixed bilinear object realises exactly the NP languages. NP = D is equivalent to such an object having polynomially short witnesses. Fixed affine objects have automatic answer sets. | PROVED (uses NP = D) |
| OneFixedObjectRealisesEverySigmaThreeAndSigmaOneOneSetWithExactIndexSets | Counting questions on one fixed object realise every Σ⁰₂/Π⁰₂/Σ⁰₃/Π⁰₃ set. Index sets are given at the Σ¹₁ level. | PROVED; two rows bounds only |
| IteratedCountingQuestionsOnOneFixedObjectRealiseEveryArithmeticalSet | One object realises every Σ⁰_n set, with exact index sets. Chains of markings give every Σ¹₁ set. | PROVED |

## Groups and topology
| Package | Result | Status |
|---|---|---|
| SubgroupMembershipIsUndecidableInAutF2AndOutF3 | Subgroup membership and free generation are undecidable in Aut(F_n) iff n ≥ 2 and in Out(F_n) iff n ≥ 3, with one fixed universal free subgroup in each. | PROVED (Kazachkov, Dyer–Formanek–Grossman) |
| CancellationForcesCosetAnswerSetsInFixedSubgroupMembership | When the marking is a power of an element, membership in a fixed subgroup only gives empty sets or cosets. The package states non-triviality criteria and classifies known examples. | PROVED |
| FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori | Q2 restricted: a fixed target needs self-degrees in {0, ±1} and zero simplicial volume. Degree sets into tori are subgroups; into CP² they are decidable; into CP³ they are equivalent to representation by integral cubic forms. | PROVED; corrected Q2 OPEN |
| LinearSystemsAndCurveClassesOnAFixedComplexProjectiveVarietyAreDecidable | On a fixed complex projective variety, linear systems and curve classes are decidable; so are Dehn-filling slope sets of a fixed 3-manifold. | PROVED; largely KNOWN |

## Rings, completion, templates
| Package | Result | Status |
|---|---|---|
| IntegerEntryCompletionCollapsesAlongRetractions | Integer-entry completion over F_q[t], F_q[t,1/t] and ℤ[t] is the same problem as over the ring each retracts onto. This refutes the rank-2 unit-law conjecture and corrects three table cells in earlier packages. | PROVED |
| SymmetricSkewAndSemidefiniteCompletionShareTheRectangularThresholds | Symmetric, PSD and Gram completion are universal from rank 3 and skew completion from rank 4 over ℤ; over ℚ, from rank 2. PSD rank ≤ 2 over ℝ is ∃ℝ-complete. | PROVED modulo cited packages |
| OneFixedPartialMatrixAndTensorAreUniversalOverNumberRings | A fixed rank-3 partial matrix and a fixed rank-2 partial tensor are universal over ℤ, ℤ[t], O_K, ℚ, ℤ[1/m] and O_{K,S}. | PROVED modulo Koymans–Pagano, Bhargava–Burungale, abc |
| AdditionAndSquaresFormAFixedUniversalConstraintTemplate | One fixed constraint instance over (ℤ; +, squares) with two constants is universal. Addition with divisibility, and addition with powers of 2, stay decidable. | CONDITIONAL on Büchi's problem (Vojta + Bombieri–Lang) |

## Arithmetic under the Alpöge statements
| Package | Result | Status |
|---|---|---|
| FieldSpectraOfFixedVarietiesReduceToFixedSpecialSubvarietiesAndMordellWeilRanks | A fixed variety's points over varying fields are computable outside a fixed special locus (statement 25). Genus one, abelian subvarieties and general-type surfaces reduce to Mordell–Weil ranks. | PROVED |
| TwistSpectraAreUniversalOverEveryNumberFieldForEveryKummerExponent | μ_ℓ-twist universality holds over every number field and every ℓ ≥ 2. The local–global gap is Π⁰₁ and not c.e. Twists of curves of genus ≥ 2 are decidable. | PROVED |
| OneFixedPatternIsUniversalOverEverySubringOfANumberFieldAtOnceButNotAlongTowersToTheAlgebraicNumbers | One pattern per field works over every subring at once. No pattern stays universal along a tower whose union is ℚ̄ or the real algebraic numbers. | PROVED |

## Open
- The corrected degree-set question Q2.
- Whether any fixed variety that is not of general type has an undecidable field spectrum.
- Whether nef, big or movable classes can be universal.
- Subgroup membership in SL₃(ℤ).
- Symmetric rank 2 with prescribed diagonal.
- Transferring "ETH is false" to fixed objects.
- Degree spectra of a fixed object.

## Credits
I. Kazachkov (arXiv 2611.37215); J. Yang and X. Zhang (arXiv 2612.10525); Dyer–Formanek–Grossman; Y. Shitov (arXiv 1611.01559); P. Koymans and C. Pagano (arXiv 2412.01768); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); Alpöge et al. (Dec 2026 statements); Vojta; Büchi; Gromov; Wall; Siegel; Soare.
