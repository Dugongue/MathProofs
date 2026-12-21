# Computational complexity results, December 2026

**Status:** Informal mathematical proofs for independent review. Finite certificates are exact and reproducible. No Lean kernel audit or claim of external priority is made.

## Exact query-complexity results

| Result | Scope |
|---|---|
| [Symmetric rank evasiveness](SymmetricRankEvasiveness.md) | Every nonconstant pair-constant rank predicate on symmetric binary matrices, n = 1 mod 4, is evasive; includes the previously open 9 by 9 threshold. Its [supporting character-sum proof](SymmetricCharacterSums.md) is included. |
| [Divisibility by five](DivisibilityByFive.md) | Exact zero-certificate complexity for all n >= 7. |
| [Divisibility by seven](DivisibilityBySeven.md) | Exact zero-certificate complexity at every length from a finite-state certificate and a 21-periodic continuation. |
| [Divisibility by nine](DivisibilityNineC0.md) | Exact zero-certificate complexity at every length from a finite-state certificate and a 54-periodic continuation. |
| [Unbounded real-degree drops](DivisibilityRealDegreeDrop.md) | Odd divisibility predicates with any prescribed real-degree deficit while decision-tree depth stays maximal. |
| [Signed-sum correction](DivisibilityRealDegreeCorrection.md) | Consecutive vanishing signed sums alone do not certify a two-degree drop; an explicit divisor-19 counterexample identifies the missing coefficients. |
| Binary addition | Exact [F_2 algebraic degree](BinaryAdditionDegree.md) 2n - 1 and [zero-certificate complexity](BinaryAdditionCertificates.md) 5 for n >= 2. |
| [Binary addition real degree](BinaryAdditionRealDegree.md) | Exact real degree 3n and exact signed top coefficient; one-certificate complexity and decision-tree depth also equal 3n. |
| [Odd-modulus equality](OddModulusEqualityRealDegree.md) | Full real degree, one-certificate complexity, and decision-tree depth for every odd modulus; [zero-certificate complexity](OddModulusEqualityCertificates.md) has an explicit eventual period. [Binary algebraic degree](OddModulusEqualityBinaryDegree.md) also has an explicit eventual period and bounded deficit. [Modulus three](ModThreeEqualityComplexity.md) has a full exact table of binary degree, sensitivity, block sensitivity, and both certificate sides. |
| [Modular linear certificate periodicity](ModularLinearCertificates.md) | For any fixed odd modulus, any number of words with unit coefficients, and any nontrivial residue set, both certificate deficits are bounded and eventually periodic with an explicit cutoff. |
| [Modular linear zero sensitivity](ModularLinearZeroSensitivity.md) | Exact computable s₀ for any number of words with unit coefficients over every odd modulus m≥5 and n≥2m; signed words have the closed form h ceil(n/h_m). |
| [Multiword sums modulo three](ModThreeSumComplexity.md) | Complete all-length table for any number of words: sensitivity, block sensitivity, certificates, deterministic depth, and real and binary degrees. |
| [Congruence modulo five](ModFiveEqualityCertificates.md) | Exact zero-certificate complexity at every length from a 101-state finite certificate. |
| [Congruence modulo seven](ModSevenEqualityCertificates.md) | Exact zero-certificate complexity at every length from a 3,317-state finite certificate. |
| [Congruence modulo nine](ModNineEqualityCertificates.md) | Exact zero-certificate complexity at every length from an 8,423-state finite certificate. |
| [Small-modulus equality degrees](SmallModulusEqualityBinaryDegrees.md) | Exact binary algebraic degree at every length for moduli 3, 5, 7 and 9. |
| [Primitive-root prime sum periodicity](PrimeModularSumRealPeriodicity.md) | The real-degree deficit of a two-word modular sum is bounded and eventually periodic for every odd prime with 2 primitive, with an explicit cutoff. |
| [Two-word sums at five primes](PrimeModularSumRealDegrees.md) | Exact real algebraic degrees at every length for moduli 5, 11, 13, 19 and 29, with explicit periodic one-degree drops. |
| [Multiword Mersenne modular sums](MersenneMultiSumBinaryDegree.md) | Exact binary algebraic degree for every number of words, every length, and every modulus 2^k−1; one-certificate complexity and decision-tree depth are maximal. |
| [Fermat-type modular sum degree](FermatSumBinaryDegree.md) | Exact binary algebraic degree for every k≥1 and every length; one-certificate complexity and decision-tree depth are maximal. |
| [Mersenne modular equality degrees](MersenneEqualityBinaryDegree.md) | Exact binary algebraic degree for every 2^k−1 modulus and every length, with a symbolic support-coefficient criterion. |
| [Fermat-type equality degrees](FermatEqualityBinaryDegree.md) | Exact binary algebraic degree at every length for every k≥1, with a [finite certificate](FermatEqualityDegreeCertificate.md) as corroboration. |
| [Odd-modulus degree periodicity](OddDivisibilityPeriodicity.md) | Universal eventual periodicity with an explicit cutoff; exact degree for divisor 21. |
| [Odd-modulus certificate periodicity](OddDivisibilityCertificatePeriodicity.md) | For every fixed odd divisor m, zero-certificate complexity is n minus a bounded offset with explicit period m·ord_m(2) from n >= ord_m(2)(3m-5). |
| [Residue-set degree periodicity](ResidueSetDegreePeriodicity.md) | Every nontrivial residue-set predicate for a fixed odd modulus has an eventually periodic F_2-degree deficit with an explicit cutoff. |
| [Residue-set certificate periodicity](ResidueSetCertificatePeriodicity.md) | Both certificate complexities of every nontrivial fixed odd-modulus residue predicate have bounded periodic offsets with an explicit period and cutoff. |
| [Divisibility by nine](DivisibilityByNine.md), [eleven](DivisibilityByEleven.md) ([certificate](Divisibility11Certificate.md)), and [seventeen](DivisibilityBySeventeen.md) | Exact binary algebraic degree at every length. |
| [Fermat-form divisors](FermatDivisibilityDegree.md) | Exact binary algebraic degree for every divisor 2^k+1, k >= 2, at every length. A [finite certificate](FermatDegreeCertificate.md) for k = 3 through 8 corroborates the structural proof. |
| Alternating singularity certificates | Exact one-certificate complexity at sizes [8](AlternatingSingularity8.md), [10](AlternatingSingularity10.md), [12](AlternatingSingularity12.md), [14](AlternatingSingularity14.md), [16](AlternatingSingularity16.md), [18](AlternatingSingularity18.md), [20](AlternatingSingularity20.md), and [24](AlternatingSingularity24.md). An [infinite exact certificate formula](AlternatingSingularityN12.md) covers every order divisible by 12; [One-sensitivity](AlternatingSingularitySensitivity.md) equals floor(n²/3), while zero-certificate complexity and decision-tree depth equal binom(n,2), in every even order. |
| [Bipartite quadratics with one side of degree at most two](DegreeTwoSideBipartiteQuadratics.md) | D=C=bs for every linear term; an exact incidence formula includes Max-Cut and NP-complete and coNP-complete thresholds. |
| [Tree-indexed biclique petals](TreeIndexedBicliquePetals.md) | Exact D=C=bs formula for every linear term on edge-subdivided tree skeletons with arbitrary twin multiplicities. |
| [Ladder graph quadratics](LadderQuadraticMeasures.md) | Exact D=C=bs for every linear term on every two-row ladder; the depth is 2m or 2m−1 by an explicit kernel parity test. |
| [Bouquets of biclique petals](BicliqueBouquetQuadraticMeasures.md) | Exact D=C=bs for every linear term on any number of K_(2,m) petals sharing one vertex, with arbitrary attached trees and disconnected forest components. |
| [Bipartite pseudoforests and biclique cores](BipartitePseudoforests.md) | Decision-tree depth, certificate complexity and block sensitivity coincide on both classes, including attached trees; the common value is computable in linear time on pseudoforests. |
| [One-sided saturation in bipartite quadratics](OneSidedSaturationQuadratics.md) | Exact D=C=bs and an optimal query order whenever one side can be made fully sensitive; includes all full-column-rank biadjacency matrices. |
| [Square biadjacency of corank one](CorankOneBiadjacencyQuadratics.md) | Exact D=C=bs, including the double-defect cases where neither color side can be made fully sensitive. |
| [Full-rank bipartite query thresholds](QueryMeasureThresholdNPComplete.md) | An exact Max-Cut equivalence for D, C, bs and sensitivity on connected C4-free graphs with left degree at most two; ≥ thresholds are NP-complete and ≤ thresholds are coNP-complete. |
| [Corank-one Eulerian graph quadratics](CorankOneGraphQuadraticMeasures.md) | Exact D, C and bs for every linear term, including odd cycles and a one-query separation when the linear support has even size. |

## Additional complexity theorems

| Result | Scope |
|---|---|
| [Binary matrix sublevel topology](MatrixSublevelTopology.md) and [sparse contractibility chart](SparseMatrixContractibilityChart.md) | Undecidability and exact fixed-sparsity reductions. [Integral homology remains polynomial-time](SparseMatrixIntegralHomology.md). |
| Matrix sublevel invariants | [Euler characteristic](MatrixEulerCharacteristic.md) is #P-hard and lies in GapP; [fixed-degree Betti numbers](MatrixBettiDegreeDichotomy.md) are polynomial-time, while variable degree is #P-hard under Turing reductions. |
| [Sparse simple connectivity](SparseMatrixSimpleConnectivity.md) and [higher homotopy rank](SparseMatrixHigherHomotopy.md) | An exact undecidability threshold at three zeros per column and #P-hardness of variable-degree homotopy rank at five zeros. |
| [Nilpotence-three ideal counts](NilpotenceThree.md) | Gaussian formula and polynomial-time counting. |
| Nilpotence-four bounded layers | Exact [one-layer formula](NilpotenceFourOneLayer.md) and Las Vegas polynomial-time algorithms for [two](NilpotenceFourTwoLayer.md) and [three](NilpotenceFourThreeLayer.md) middle-layer dimensions. |
| [Two-plane ideals](TwoPlaneIdeals.md) | Exact polynomial-time count at any nilpotence index. |
| Tensor decompositions | Exact count and polynomial-time algorithm when [two flattenings attain rank](TwoFullFlatteningDecompositions.md); deterministic polynomial-time count for [all rank-three tensors](RankThreeTensorDecompositions.md). |
| [General nilpotence-four formula](NilpotenceFourFrontier.md) | Exact constrained subspace sum and parameterized algorithm; unrestricted counting complexity remains open. |
| [Diagonal cubic cores](NilpotenceFourDiagonalCore.md) | Deterministic polynomial-time ideal counts at nilpotence four with an unbounded middle layer and a supplied diagonal basis. |
| [Bounded-block cubic cores](NilpotenceFourBoundedBlocks.md) | Polynomial-time counts for arbitrarily many bounded-size blocks; for blocks of size at most two, polynomial even when the field varies. |
| [Many three-dimensional cubic blocks](NilpotenceFourManyThreeBlocks.md) | Las Vegas polynomial-time ideal counts at variable field size with arbitrarily many supplied blocks of dimension at most three. |
| [Fixed-characteristic bounded blocks](NilpotenceFourFixedCharBlocks.md) | Deterministic polynomial-time counts with variable field size and arbitrarily many fixed-size blocks when the characteristic is fixed. |
| [Full-slice rank-four tensors](RankFourFullSliceDecompositions.md) | Exact decomposition count for flattening-rank pattern (4, 2, 2). |
| [Twisted-cubic rank-four slices](RankFourTwistedCubicDecompositions.md) | Exact count for a nondegenerate (4, 3, 2) class, including a rank jump over the binary field. |
| [Hankel tensor family](HankelTensorDecompositions.md) | An unbounded-rank rational-normal-curve family with exact decomposition count and a field-size rank threshold. |
| [Full binary truncated multiplication at length six](FullTruncatedT6RankGap.md) | Explicit checked 14-product certificate; published lower bound 13. The exact rank remains open. |
| [Binary linear-by-cubic multiplication](HankelT5BinaryRank.md) | Explicit six-product decomposition and matching lower bound. |
| [Linear-by-polynomial multiplication](LinearPolynomialRankExact.md) | Exact bilinear complexity n + ceil(n/q) over every finite field. |
| [Truncated linear multiplication](TruncatedLinearRankExact.md) | Exact bilinear complexity n + ceil((n-1)/q) modulo x^n over every finite field. |
| [All F4 constacyclic linear ranks](F4CyclicLinearRankSeven.md) | Exact rank at every length and nonzero twist, using a checked seven-product certificate at length six to close the last one-product gap. |
| [Prime-power constacyclic rank chart](ConstacyclicPrimePowerChart.md) | Exact rank in five broad regions over every finite field, with a one-product interval and explicit repeated-root gap in the rest. |
| [Prime-field constacyclic linear multiplication](ConstacyclicLinearRankPrimeField.md) | Exact restricted constacyclic convolution rank for every prime field, length and nonzero twist; the cyclic case is included. |
| [Linear multiplication in finite-field quotients](QuotientLinearRank.md) | Exact rank when rational roots are simple, optimal-decomposition counts for split-squarefree quotients, and unbounded rank drop after scalar extension; a one-bit interval remains only for some repeated-root cases. |
| [A binary quotient with five products](BinaryQuotientFiveProducts.md) | Explicit optimal bilinear algorithm for a case left one bit open by the general bound. |
| [Fixed-field tensor counting](TensorCountFPT.md) | A q^{O(r^2)} parameterized algorithm for minimal rank-r decompositions. |

Each note states its input encoding and verification limit. Exact certificate source is embedded in the accompanying certificate notes.

[Unresolved targets and exact missing ingredients](OpenTargets.md) are listed separately.
