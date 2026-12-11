# Proofs

This is an index package. Every proof is in the Proof.md of the package it lists:

- FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace
- UniformCyclicIsogenyDegreesOverFieldsOfBoundedDegree
- PrimePowerLevelGaloisImagesAndAtkinLehnerQuotientsUniformly
- TwoUnknownEquationsAlongTheSubringAxis
- RestrictedMultiplicationLadderOverSIntegers
- ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers
- SparseExponentialIdentitiesAreDeterministicUnderAnnouncedSubspace
- LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists
- PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing
- LowDegreePointsCountedByFieldDiscriminant
- BoundedDegreeHeckeOrbitsAndSpecialClosuresInModularProducts
- LogicalComplexityOfTheAnnouncedDiophantineStatements

## The shared joint lemma (33 + 23): sketch

Let E/K be a non-CM elliptic curve, [K:ℚ] ≤ d, with a K-rational cyclic subgroup C of order ℓ^k.
- Prime step (33): for ℓ > P(d), the mod-ℓ image contains SL₂(𝔽_ℓ), so it is irreducible and fixes no line. So ℓ ≤ P(d).
- Exponent step (23): for each i ≤ k − j, the cyclic ℓ^j-subgroup ℓ^i C[ℓ^{i+j}] gives a K-point of X₀(ℓ^j). For non-CM E the quotient curves E/C[ℓ^i] are pairwise non-isomorphic, so these points are distinct. Choose j minimal with genus X₀(ℓ^j) ≥ 2. Then k − j + 1 ≤ ack(11, g + d + 5), which bounds k.

Package 2 gives the full statement and the constant N₀(d).
