# Intermediate degrees of tensor isomorphism revisited

These are informal proofs and a cross-reference to earlier proofs. The default field is $\mathbb F_3$. A many-one reduction uses one output pair. A bounded conjunction uses a fixed number of nonadaptive comparison queries and accepts if all are positive. A truth-table reduction permits an arbitrary decision function after the nonadaptive answers. A Turing reduction permits adaptation. The distinction affects the counts below.

Write $P_0$ for ordinary three-tensor isomorphism, $P_j$ for requiring determinant one on the first $j$ independent maps, and $P_3$ for special-linear comparison. Write $Q_{\rm orth}$ for a sign on an isometric role in a coupled tensor system, and $Q_{\rm quad}$ for the quadratic semilinear norm problem. These last two were both called $Q$ in different sources. No equivalence between them is assumed.

## What is proved here

* [Sign profiles](Profiles.md) classifies every fixed Boolean predicate of a finite tuple of independent sign profiles by a truth-table representative, with a positive version for monotone rules. It also gives a quotient criterion for one comparison over any fixed finite field and an exponent criterion for constant conjunctions.
* [Field towers](Tower.md) classifies the extension-degree parameter of the single-block norm problems. Candidate 19 represents the entire family of even degrees taken together. It also suffices to consider odd cubes for bounded conjunctions. The result over a general fixed finite base uses a finite list of divisibility minima.
* [Moving blocks](Blocks.md) removes the extra orientation in a single comparison for transported hierarchies with small branching or lists of local orders. This includes connected bounded-valence marking graphs with logarithmic leaf dimension, even with arbitrary coupled tensor data.
* [Determinant rows](Rows.md) treats variable finite fields. A list of binary-exponent monomial constraints on the same triple reduces by one comparison to $P_3$. One and two short rows have respective product and two-equation representatives. The note also treats marked permutation signs under Turing reductions.

The proofs use the earlier [six-cycle encoding](../TensorDeterminantsOnCubes/Cycles.md). They do not rely on a conjectural class containment or a procedure extracting an arbitrary linear transporter from a decision oracle.

## The two numbered catalogues

The [twenty definitions](../TensorIsomorphismInterval/RESULTS.md) already have the following [many-one identifications](../TensorIsomorphismCollapses/RESULTS.md). We retain those results. The row for number 19 has the additional interpretations proved above.

| Representative | Original numbers | Count |
|---|---|---:|
| $P_1$ | 1, 2, 3, 10, 15, 18 | 6 |
| $P_2$ | 4, 5, 6, 16 | 4 |
| $P_3$ | 7, 8, 9, 11, 12, 13, 14, 17, 20 | 9 |
| $Q_{\rm quad}$ | 19 | 1 |

For the [thirty additional definitions](../TensorDeterminantIntervalThirty/RESULTS.md) the letters L, M and U refer to the ten entries in each interval. They are independent of the numbered palette colors.

| Representative or bound under many-one reductions | Labels | Count |
|---|---|---:|
| $P_0$ | L6, L8, L9, L10 | 4 |
| $Q_{\rm orth}$ | L5, L7 | 2 |
| $P_1$ | L1 to L4 and M6 to M8 | 7 |
| $P_2$ | M9, M10 | 2 |
| Two independent $P_1$ tests | M1, M2 | 2 |
| Shared reference | M3 | 1 |
| $P_1$ and an independent reversal test | M4, M5 | 2 |
| Each between $P_2$ and $P_3$ | U1 to U10 | 10 |

The multiplication classifications are in the [socle guide](../IntermediateTensorClasses/ClassGuide.md). For the other rows see [middle comparisons](../TensorDeterminantIntervalThirty/Middle.md), [upper comparisons](../TensorDeterminantIntervalThirty/Upper.md) and [refinements of both](../TensorDeterminantIntervalCollapses/RESULTS.md). These tables give at most nineteen many-one representatives among the fifty definitions, counting each U row separately. This bound does not claim that any two representatives differ.

**Bounded conjunctions.** Exactly 43 entries of the displayed accounting have the one-sign representative by sandwiching. There are 19 in the first table and 24 in the second. Four more already have ordinary degree, two have the orthogonal representative, and one has the quadratic representative. Thus at most four representatives suffice. The number 43 is a count of guaranteed identifications, not a claim that the other seven lie outside this degree. The essential calculation is

$$
 P_1\le_m X\le_m P_3\quad\Longrightarrow\quad
 P_1\le_m X\le_m P_1^{\wedge7}.
$$

The seven queries come from affine separation, as in the [original hyperplane argument](../TensorIsomorphismInterval/DeterminantGroups.md). They do not require computing the unknown profile.

**A single-output consequence.** For any such $X$, the assertion $X\le_m P_0$ is equivalent to $P_3\le_m P_0$. Indeed it would put $P_1$ in $P_0$, and ordinary TI packs conjunctions by taking independent named systems and compiling once with no determinant tests. The converse is immediate. Hence each of the 43 questions about collapse to ordinary TI carries the whole ternary endpoint question. Also $P_2\le_m P_1$ would suffice for $P_3\le_m P_1$, since two independent $P_1$ instances can be placed on two distinct output axes, and binary conjunction closure then iterates a fixed number of times.

## Other catalogues

| Family | Guaranteed reduction conclusion |
|---|---|
| [25 two-test permission rules](../TensorDeterminantIntervals/Middle.md) | All equivalent to $P_1$ under bounded conjunctions |
| [44 operator-space rows](../TensorDeterminantIntervals/Upper.md) | All equivalent to $P_1$ under bounded conjunctions |
| [15 two-coordinate affine types](../TensorDeterminantComparisons/TwoConditions.md) | All equivalent to $P_1$ under bounded conjunctions |
| [Four-subspace](../TensorDeterminantComparisons/FourSubspaces.md) and [five-subspace](../IntermediateTensorClasses/FiveSubspaces.md) families | Every fixed member equivalent to $P_1$ under bounded conjunctions |
| [Signed comparison variants](../TensorSignIntermediateProblems/Results.md) | Both guarded corrections and the six middle or upper logarithmic-width tests are equivalent to $P_1$ under bounded conjunctions |
| [12,285 palettes](../TensorDeterminantComparisons/Catalogue.md) | All 8,190 middle and upper palettes are equivalent to $P_1$ under bounded conjunctions. The 4,095 lower ones have ordinary degree under quasi-polynomial many-one reductions |
| [Lower permutation chain](../TensorDeterminantIntervals/Lower.md) | Each of the five ordinary-joined permutation variants is Turing equivalent to ordinary TI. The two final metric variants share $Q_{\rm orth}$ |
| [Reversal and fixed-sign comparison](../IntermediateProblemsInTensorOrientation/fourteen-middle.md) | Reversal governs direction queries. The fixed-sign promise is separate. With both tests one recovers $P_1$ by legal adaptive queries |

For the 25 rules, each of two required signs may be waived when some specified linear functional of the source image is nonzero. A single comparison for each bit suffices by adding independent self-comparison contributions for a basis of its permission space, which includes the tested bit. Each rule receives $P_1$ by putting one moving sign on one coordinate and zero on the other, with no other sign directions. For a singleton negative sign there is no waiver and for a profile containing zero both tests pass. For the operator rows, acceptance is $0\in D+\sum_L L H$, with relative profile $D$ and source direction $H$. Independent copies compile the sum. The same one-moving-bit argument works. For the fifteen types the relative maps jointly span the two-dimensional target, so one can put a single moving bit on any nonzero image and pin the others. Again a singleton negative has no correction. These proofs apply directly to the stated definitions without using an enumeration as a separation argument. The remaining bounded-conjunction conclusions use the supplied endpoint inclusions and the same seven-query argument. The family counts are not added together because the definitions overlap.

## What remains open

In particular this analysis does not decide whether $P_1\le_m P_0$, whether either metric or quadratic comparison is equivalent to a ternary endpoint under polynomial many-one reductions, or whether the unrestricted polynomial reduction in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) exists. A limitation on linear processing of profiles or on lifts of specified witnesses does not separate unrestricted degrees. Computable reductions with unrestricted dimension growth also do not imply polynomial ones.
