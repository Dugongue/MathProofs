# Schemes of lines: generalisations of universality (index)

This index lists thirteen packages. Each extends the theorem that every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface (Hexagon 2612.00619, D. Ganz), or its extension to complete intersections of every codimension (LinesOnCompleteIntersections). All are written informal proofs that have not been independently audited.

## Other fields and bases
| Package | Result | Status |
|---|---|---|
| LineSchemeUniversalityOverFiniteFields | Every projective W over 𝔽_q is the scheme of lines of a smooth hypersurface, or of a smooth complete intersection of any codimension, over 𝔽_q. The degree needed depends on q, and the good equations have positive density. Over a Dedekind base, good reduction can be prescribed at any finite set of primes. Over all of Spec ℤ the statement fails in dimension ≤ 3. | PROVED |
| ThresholdsForSchemesOfLinesOnCompleteIntersections | In codimension c, non-reduced schemes of lines occur at index ≤ 3 − 2c, and cones of lines are impossible at index ≥ 1. Pencil-type lines exist in every codimension. The least degree of a smooth hypersurface whose scheme of lines is one reduced point is exactly 2N − 2. | PROVED; Q1 at index 0 and 1 OPEN |

## Other moduli and ambients
| Package | Result | Status |
|---|---|---|
| HilbertSchemesOfCurvesOnSmoothHypersurfacesAreUniversal | Fix any integral curve C. The Hilbert scheme of copies of C on a smooth hypersurface can be any W. The Hilbert schemes of rational curves of degree up to D can be prescribed independently on one smooth hypersurface over ℚ, and they determine the stable-map stacks. | PROVED; the conic/H10 part is a sketch |
| ExtremalGenusHilbertSchemesOfCurvesOnSmoothHypersurfacesAreIndependent | Only the extremal (minimal-χ) level of a Hilbert scheme of curves is free. Strictly superadditive genus profiles can be prescribed independently on one hypersurface. | PROVED |
| LineClosedSchemesAreTheFanoSchemesOfSmoothDivisors | A closed W ⊂ F(A) is the scheme of lines of a smooth divisor or complete intersection in A exactly when it is line-closed, given enough room. This covers Grassmannians, quadrics and products. Chains W₁ ⊂ … ⊂ W_k are realised by flags, and maximal k-planes can be prescribed independently. | PROVED |

## Families, real geometry, complexity
| Package | Result | Status |
|---|---|---|
| EveryProjectiveFamilyIsLinesThroughAMovingPointButRelativeFanoSchemesAreIsotrivial | Relative schemes of lines of smooth families over a proper base are isotrivial. Every projective family over a projective base is the family of lines through a moving point on one smooth hypersurface. | PROVED |
| RealLinesOnRealHypersurfacesUniversalityAndExistentialRealsCompleteness | Every compact smooth manifold is the space of real lines of a smooth real hypersurface. Odd degree d ≤ 2N − 3 forces a real line. For dense input, deciding whether a real line exists is in P for d = 2 and for odd d, and ∃ℝ-complete for even d ≥ 4. | PROVED (sparse hardness randomised) |
| ComplexityOfDetectingLinesOnSmoothHypersurfacesOverTheComplexNumbers | Over ℂ: a line always exists when d ≤ 2N − 3; the problem is in P for fixed N; for sparse smooth input it is NP-hard and counting lines is #P-hard. | PROVED (reductions randomised; AM upper bound CONDITIONAL on ERH) |

## Arithmetic
| Package | Result | Status |
|---|---|---|
| RationalLinesOnSmoothHypersurfacesAreManyOneCompleteOverEveryNumberFieldInAFixedProjectiveSpace | Over every number field K and in every codimension, deciding whether a K-line exists is many-one Σ⁰₁-complete in the fixed ambient ℙ^{2n_K+7}. The Hasse principle for lines is also complete. | PROVED, given Bhargava–Burungale |
| TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass | For any geometric class of schemes of lines, the K-line problem is equivalent to the K-point problem on that class. Curves and general-type surfaces sit in the genus-one layer; hereditarily general-type classes are decidable. | PROVED; rationally connected classes OPEN |
| RationalLinesOnHypersurfacesInFourSpaceReduceToTheGenusOneLayerWhichReducesToFiveSpace | Lines in ℙ⁴ Turing-reduce to the genus-one layer, which many-one reduces to lines in ℙ⁵. | PROVED |
| CountsOfRationalLinesByPluckerHeightAreExactlyPointCountsOnTheFanoScheme | Counting lines by Plücker height is exactly counting points on the scheme of lines. Every rational growth exponent occurs, growth rates are undecidable, and the number of lines is uniformly bounded (Alpöge statements 22 and 28). | PROVED |
| LinesOnOneFixedHypersurfaceOverAVaryingNumberFieldAreTheFixedVarietyPointProblem | For one fixed hypersurface and varying number field, the line problem is the point problem on one fixed variety. It is decidable for several classes. | Hardness CONDITIONAL on a uniform definition of ℤ over the fields ℚ(√p) |

## Open
- The non-reducedness threshold at index 0 and 1 in codimension ≥ 2.
- Rationally connected schemes of lines over number fields.
- Whether smooth real quartics are ∃ℝ-hard.
- One smooth family over an affine base.
- Derandomising the hardness reductions.

## Credits
D. Ganz (Hexagon 2612.00619); C. Yu (arXiv 2610.38812); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); Alpöge et al. (Dec 2026 statements); B. Poonen, A. Bucur and K. Kedlaya, and Wutz (Bertini over finite fields); S. Finashin and V. Kharlamov (real lines); Clemens–Griffiths and Roulleau (Fano surfaces of cubic threefolds).
