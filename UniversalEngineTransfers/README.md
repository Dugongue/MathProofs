# Universal Engine transfers

These are mathematical proofs and conditional results. Each transfer specifies what the new representation preserves and how to read a result back. None gives a decision procedure for all mathematical statements.

## Where to start

| Source question | What can be lost in translation | What to retain |
|---|---|---|
| How long must a common auxiliary list be? | Entropy alone cannot distinguish equal-entropy pairs. | The [first unequal information moment](InformationMoments.md) gives the loss exponent and interval energy. For several pairs, retain a [common limiting log distribution](SharedCatalysts.md). |
| Can counts recover a channel? | Counting all fibers together hides singleton letters. | [Cross-color moments](logarithmic-degree.md) recover every fiber-size coefficient at bounded degree. [One connected test](single-observation.md) suffices on a finite catalogue. |
| What does a largest-plane construction actually represent? | Existence alone forgets multiplicities and maps. | Preserve the [whole scheme](SmoothCubicUniversality.md), then express [maps by graph homomorphisms](ProjectiveDiagramGraphs.md). |
| Which real subfields admit rounding rules? | A polynomial equation over the rationals cannot distinguish isomorphic copies of a field inside the reals. | A [single product sign on plane coordinates](SignedPlanes.md) selects the required embeddings. [Count the planes](PlaneCount.md) by the minimal fields. |
| Is threshold feasibility enough for a rule? | Inclusive comparisons can depend entirely on choices at ties. | Recover [fixed centers](Rigid.md) and solve their finite label constraints. Even [one fixed center vector](Ties.md) can carry an arbitrary Boolean circuit. |

## Three routes across subjects

1. **Probability to finite incidence systems.** The [entropy formula](EntropyRounding.md) gives a threshold. At the same threshold, [sorted product matching](InformationMoments.md) distinguishes infinitely many growth exponents for the number of vertices required in a finite witness.
2. **Graphs to algebraic geometry.** [One sparse incidence count](PlaneObservation.md) realizes the bounded-degree graph experiment on largest planes of smooth cubics. It carries over both the reconstruction theorem and the first indistinguishable pair.
3. **Rounding to arithmetic.** [Binary tests over real subfields](FieldTransfer.md) reduce to finitely many algebraic membership clauses for a finite instance. [Signed planes](SignedPlanes.md) encode precisely their obstruction, with a criterion for dropping the sign.

## Reading guide

The articles below are grouped by mathematical question. Hypotheses on the field, input model and type of comparison are local to each theorem. Numerical thresholds, point existence, solution counts and scheme isomorphisms give different conclusions.

### Catalysts, information and tensor products

For two distinct finite probability multisets, find the first unequal moment of the information variable. This determines the power of the log auxiliary size in the loss of sorted affinity. For joint conversion the same measure must satisfy every derivative inequality. In tensor powers the relevant scales depend on both the number of copies and which moments agree.

- [The first unequal information moment determines the cost of a catalyst](InformationMoments.md)
- [Shared catalysts and simultaneous information moment bounds](SharedCatalysts.md)
- [The price of nearly optimal entropy conversion](EntropyTradeoff.md)
- [The sharp second-order information constant on an interval](SecondInformation.md)
- [Tensor powers with one returned auxiliary](Powers.md)
- [A staircase and its Gaussian transition law for many-copy catalysts](Staircase.md)
- [The uniform case at the jumps](UniformJump.md)
- [Higher information moments at the square-root scale](GaussianMoments.md)
- [Optimal Gaussian mixtures for derivative information](GaussianMixtures.md)
- [Polynomial auxiliary size suffices at the first higher-moment scale](PolynomialAuxiliary.md)
- [Polynomial size is sometimes necessary for a returned auxiliary](LatticeAuxiliary.md)
- [Approaching equality of information moments](Crossover.md)

### Reconstructing a channel from counts

The tests count all independent sets of a strong product. For degree $d\ge4$ the first indistinguishable pair occurs at order $2^d+d+1$. If only optimal codes are counted, use the separate results in the next section.

- [The exact order threshold for reconstruction by bounded-degree homomorphism and code counts](exact-order.md)
- [Compressing a family of code observations to one connected regular test](single-observation.md)
- [Logarithmic regular degree suffices to reconstruct every channel from total code counts](logarithmic-degree.md)
- [A single test with degree controlled by one channel](LocalColoring.md)
- [Reconstruction at a degree controlled by coloring](BoundedDegree.md)
- [Reconstruction from one regular degree and arbitrarily large girth](regular-counts.md)
- [Reconstructing a channel by counting codes with highly connected auxiliaries](counting-reconstruction.md)
- [Parity traces, short subdivisions and the first ambiguities in channel reconstruction](parity-observations.md)
- [A Boolean certificate for bounded-degree homomorphism indistinguishability](boolean-certificate.md)
- [The exact nullity threshold for reconstruction by bounded-degree observations](exact-nullity.md)
- [The sharp edge count for reconstruction by bounded-degree graph tests](exact-edges.md)
- [A single sparse incidence count on smooth cubics](PlaneObservation.md)

### Counting optimal codes

An explicit formula for the maximum size can coexist with a difficult counting problem. These statements specify the channel, auxiliary restrictions and type of reduction.

- [Recovering an arbitrary graph from the number of maximum zero-error codes](optimal-counts.md)
- [A counting dichotomy with a fixed channel and an explicit optimum](count-dichotomy.md)
- [Counting maximum codes on regular bipartite graphs of prescribed girth](regular-optimal-counts.md)
- [Counting optimal codes at logarithmic girth](logarithmic-girth.md)

### Capacity, comparison and spectral data

Read the comparison addendum with the uniform realization result. The minimal-spectrum proofs have their own justification. Statements involving a join identity on the whole spectrum should be read with the hypothesis indicated in the notes.

- [Substitution at the minimal graph spectrum](MinimalJoin.md)
- [A proof of minimal profile representation by type classes](minimal-types.md)
- [Independent support for the capacity and channel comparison proofs](comparison-addendum.md)
- [Exact scope of simultaneous edge responses on the minimal boundary](minimal-response.md)
- [Uniform realization of simultaneous edge losses in the graph spectrum](uniform-edge-losses.md)
- [A Hilbert cube of minimal graph spectral points with independent graph coordinates](minimal-cube.md)
- [Countably many independent reciprocal coordinates on the minimal graph spectrum](reciprocal-cube.md)
- [Recovering spectral evaluations from sparse channel experiments](spectral-profiles.md)
- [Exact polynomial optimization by one channel edge](polynomial-edge.md)
- [Finite auxiliaries for algebraic optima and simultaneous channel responses](AlgebraicEdges.md)
- [Sharp edge counts for prescribed Shannon-capacity losses](sharp-edge-counts.md)
- [Capacity approximation from one-edge losses with identical near-optimal codes](capacity-promise.md)
- [Capacity gains below the two-to-one order ratio](order-ratio.md)
- [Agreement below twice the independence number](Agreement.md)
- [A quantitative order bound from a one-use code gap](one-use-gap.md)
- [A single edge invisible to bounded auxiliaries at every block length](hidden-edge.md)
- [Preserving every optimal short code while changing the next block length](short-codes.md)
- [A strict improvement over the optimized three-block return rule](Timeouts.md)
- [Relative fractional independence on regular graphs of large girth](regular-auxiliaries.md)
- [Comparing finite optimization problems on sparse instances](sparse-transfer.md)
- [Simultaneous sparse approximation of graph codes and semidefinite bounds](sparse-semidefinite.md)
- [The fractional packing cost of simultaneous zero-error tests](packing-cost.md)

### Projective schemes on smooth hypersurfaces

The full scheme of largest planes retains nilpotents. Over infinite fields the classification treats degrees of the defining equations, while the arithmetic refinements distinguish rational from extension-field points.

- [Every nonempty projective scheme is the full scheme of largest planes on a smooth cubic](SmoothCubicUniversality.md)
- [Which smooth complete intersections can realize every scheme of largest planes?](MultidegreeClassification.md)
- [Universality of the largest planes in smooth complete intersections of prescribed multidegree](PrescribedMultidegree.md)
- [Balanced optimal planes for standard graded cubic algebras](BalancedCubicPlanes.md)
- [Arithmetic, heights and field size in the smooth cubic construction](CubicArithmetic.md)
- [One smooth cubic detects both rational and quadratic points by the size of its largest plane](ArithmeticPlaneSpectrum.md)
- [Field permissions, plane dimensions and the least degree of success](PlaneDegreeCosts.md)
- [Every projective scheme occurs among the largest planes on three smooth quadrics](ThreeQuadrics.md)
- [Arbitrary projective schemes on a smooth intersection of three quadrics](SmoothThreeQuadrics.md)
- [Three quadrics whose full scheme of largest planes is prescribed](FullThreeQuadrics.md)
- [Every nonempty projective scheme as the full scheme of largest planes on a smooth intersection of three quadrics](FullSmoothThreeQuadrics.md)
- [Three quadrics can encode arbitrary schemes while every pencil stays the same](PairwisePencils.md)
- [Arbitrarily many simultaneous observations can miss the full scheme of solutions](Exterior.md)

### Incidence, diagrams and fixed languages

Distinguish an isomorphism of solution schemes from a presentation by descent or an equivalence of point existence. Also distinguish excess intersection at least one from excess exactly one. The latter excludes constant assignments in the unlabelled construction.

- [Simultaneous solution spaces as orthogonality among largest planes on one smooth cubic](Incidence.md)
- [One smooth cubic realizes projective relations by intersections of its largest planes](IntrinsicIncidence.md)
- [Three constant planes suffice, and two give only a distance test](ThreeConstants.md)
- [A single smooth cubic and three named planes express the projective point problem](OneCubicProjectiveLogic.md)
- [A single smooth cubic presents every projective scheme by descent](OneCubicDescent.md)
- [Unlabelled graphs of planes on one smooth cubic](UnlabelledPlaneGraphs.md)
- [Sharp dimension two for projective schemes from unlabelled graphs](DimensionTwoGraphs.md)
- [Exact universality in each bounded dimension on a single smooth cubic](BoundedDimensionUniversality.md)
- [The exact binary dimension threshold, including finite local schemes](BinaryDimensionThreshold.md)
- [A ternary intersection relation lowers the universal dimension from two to one](TernaryDimensionThreshold.md)
- [Finite diagrams of projective schemes as graphs on one smooth cubic](ProjectiveDiagramGraphs.md)
- [Finite schemes determine the field needed for a universal language](FiniteSchemeLanguages.md)
- [All affine schemes on one smooth cubic and the exact number of open tests](AffineIntersectionCost.md)
- [One unlabelled graph problem on one smooth cubic for all affine schemes](OneRelationAffine.md)
- [When a plane test needs a sign](SignedPlanes.md)
- [The exact number of geometric planes for a field obstruction](PlaneCount.md)

### Counting, symmetries and local probes

These transfers ask which probes recover the object and which counts can be realized by a single construction. Check the field and characteristic in each result.

- [How many simultaneous symmetries recover a finite solution space?](GluingAndMarks.md)
- [Combining simultaneous fixed-point counts with modular tests](HybridMarks.md)
- [From common fixed points to a global matching in class two](TransitiveFixedPoints.md)
- [Counting points over arbitrary short local algebras using Gorenstein algebras](GorensteinProbes.md)
- [Smoothable Gorenstein targets recover arbitrary local algebras with radical cube zero](SmoothableProbes.md)
- [Arbitrary singularities of maps between smoothable Gorenstein algebras](SmoothableMapSchemes.md)
- [Arbitrary singularities among optimal zero rectangles of a minimal border rank tensor](OptimalTensorPlanes.md)
- [Counting all optimal zero rectangles recovers finite-field point counts](CountingOptimalPlanes.md)
- [Counting optimal zero rectangles in characteristic two](CountingPlanesCharacteristicTwo.md)
- [One unmarked rectangle count suffices](SingleRectangleCount.md)
- [One local tensor suffices for the entire point count](OneLocalTensor.md)
- [A single ideal count in a smoothable standard graded cubic algebra](StandardCubicCount.md)
- [One count on three smooth quadrics over a finite field](CountThreeQuadrics.md)

### Retractions and topology of costs

The marked block, allowable entries, error convention and topology on the simplices affect the resulting decision problem. The finite, completed and countable settings have separate statements.

- [The first possible change of topology in a constraint energy](Energy.md)
- [Binary witnesses that preserve topology up to unit error](Binary.md)
- [Exact sublevel topology from a single cost matrix](Matrix.md)
- [The reverse direction from expected cost to games on faces](Games.md)
- [A sharp retraction threshold for a marked identity block](Marked.md)
- [Integral marks on an equal-diagonal determinant](Path.md)
- [Local conversion of smooth costs with simultaneous error control](Local.md)
- [Which integer observations can one cost matrix support?](Spectra.md)
- [One retraction class per integer solution](Classes.md)
- [Polynomial diagrams as restrictions of one matrix](Diagrams.md)
- [Quantitative recovery at the next game value](Recovery.md)
- [The cost of a marked degree](Cost.md)
- [An exact classification of filtered degree spectra](Filtered.md)
- [All possible homology change times below one half](Times.md)
- [Recovery bounds independent of the number of rows](SparseRecovery.md)
- [Sharp column sparsity thresholds for marked retractions](Sparsity.md)
- [An additional decision range from simultaneous row and column bounds](TwoBounds.md)
- [Countable cost matrices with finite zero sets](Countable.md)
- [Infinite compatible witnesses without losing homotopy classes](Towers.md)
- [Completing the probability simplices in norm](Completion.md)
- [An affine line of marked spheres on one complete probability space](Affine.md)
- [Bounded integer sequences and uniformly continuous witnesses](Uniform.md)
- [Every finite restriction retracts, even when the complete space encodes an arbitrary tree](AllFinite.md)
- [A single prime suffices for a tree-dependent integral splitting problem](Prime.md)
- [Exact transfinite depth of integral extension tests](Depth.md)
- [Transfinite tests on actual finite submatrices](DepthMatrices.md)

### Rounding, entropy and finite witnesses

These papers pass from avoidance for independent input laws to threshold tests, variational bounds and finite incidence witnesses. The information moment law above gives sharp witness sizes for one family.

- [Independent changes of law and continuous retractions](Independent.md)
- [The exact error threshold for independent changes of law](Rounding.md)
- [Sharp rounding of independent laws at any number of sites](ManySites.md)
- [A finite variational formula for universal deterministic rounding](Variational.md)
- [A finite criterion including equality at the rounding threshold](Endpoint.md)
- [The complexity of simultaneous rounding, with only pairwise tests](Complexity.md)
- [Binary sites admit quadratic certificates](BinarySites.md)
- [An entropy formula for simultaneous avoidance of specified tuples](EntropyRounding.md)
- [Weighted walks determine the exact binary pair threshold](Walks.md)
- [A finite extremal pattern for weighted walks](Extremal.md)
- [Finite hypergraphs recover the entropy threshold](Hypergraphs.md)
- [A sharp size law for finite spectral witnesses](SizeLaw.md)
- [Joint cost of accuracy and girth](GirthSize.md)
- [Markov entropy is the exact leading cost of a finite spectral witness](Markov.md)

### One Boolean predicate and its rule spaces

For the predicate $(1-AB)Z$ with its complementary test, the space of thresholds and the actual rules can encode different mathematics. Tie choices matter for inclusive comparisons. Planarity and occurrence bounds are stated separately from equivariance.

- [The metric space of all valid local rounding rules](RuleSpaces.md)
- [Real arithmetic from tests on at most three bits](BooleanArithmetic.md)
- [Three distinct inputs suffice without binary tests](ThreeBits.md)
- [One Boolean operation realizes compact polynomial solution spaces](Operation.md)
- [Planar bounded-degree realization by one Boolean operation](Planar.md)
- [Three uses per site and linear triple systems](Cubic.md)
- [Sharp scales for separating infeasible local tests](Precision.md)
- [Encoding a Boolean circuit entirely in tie values](Ties.md)
- [Only the fixed full-support centers carry the endpoint problem](Rigid.md)
- [Isometric realization of compact metric spaces by a fixed three-bit predicate](Isometry.md)
- [One countable system for diagrams and group actions](Actions.md)
- [Which input fields detect an obstruction?](Fields.md)
- [Detecting arbitrary real algebraic extensions with one Boolean predicate](AlgebraicFields.md)
- [Compiling arbitrary binary rounding tests simultaneously over all real subfields](FieldTransfer.md)
- [Sharp degree scale for finite obstructions over real laws](Degree.md)

### Further applications

These are sufficient criteria or restricted results for the stated settings. The allocation notes do not resolve general EFX existence.

- [A finite population test for local progress in additive EFX](EFXStars.md)
- [Reserving one unrestricted bundle in an EFX allocation](FavoriteCohorts.md)
- [From formal relations to simultaneous dense orbits](Orbits.md)
- [Sharp small witnesses for adaptive decisions with many possible answers](Adaptive.md)
- [Exact matching by correcting signs only after exchanges](NormalMatchings.md)
- [Exact matching costs from unions of overlapping intervals](Intervals.md)
