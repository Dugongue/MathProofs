# Unambiguous graph and tensor isomorphism

These research notes study graph isomorphism (GI) and three-tensor isomorphism (TI) in UP. In UP, a polynomial-time verifier accepts exactly one certificate on a yes input and none on a no input. The two unrestricted membership questions remain open here. The notes give proposed mathematical proofs, with hypotheses and literature dependencies in the individual files.

## How far can one reduce the negative graph problem?

The strongest general reduction here combines [maximum orbits](MaximumOrbits.md) with [Sylow descent](SylowDescent.md). For each of $\mathsf P,\mathsf{NP},\mathsf{UP}$, **general graph nonisomorphism belongs to that class if and only if it does under the promise of nilpotent automorphism groups with both full groups supplied**. In the UP case this would also imply GI in UP. The equivalence is about the negative problem. It makes no assumption that GI in UP would give unambiguous nonisomorphism.

There are two separate reasons the reduction works.

* At the last pin where a proposed group is too small, taking a largest orbit guarantees an isomorphic pair of rooted graphs with both proposed stabilizers full. A verifier for the promise problem must reject that comparison. When the proposed group is correct, all the required negative tests meet the promise.
* For a Sylow subgroup, an equality relation on the orbit labels of ordered pairs forces exactly its normalizer within the current group. Every comparison can be adjusted by a target automorphism to respect this relation. Repeating the construction reduces the order until all Sylow subgroups are normal.

Nilpotent groups include the trivial group. Even a complete procedure for passing to rigid graphs would still leave the negative comparison problem for rigid inputs. [Iterated affine sections](AffineSections.md) treats several families of nilpotent actions and states its tests for continuing the reduction. [Filtered moments](FilteredMoments.md), [normal cores](NormalCore.md), [linear sections](LinearSections.md) and [radical charts](RadicalCharts.md) give other ways of carrying constraints through successive quotients.

## Which actions can already be recognized unambiguously?

For bounded-arity structures with any number of named sets, [recovering two-homogeneous projections](ColorGrowth.md) proves a total UP result when the full group acts transitively on unordered pairs in each set. Eligibility, positive comparison with an eligible source and negative comparison with both inputs eligible each have an unambiguous test. From any supplied subgroup meeting the same condition, the full group can be recovered deterministically in polynomial time.

The proof starts with [one two-homogeneous action](TwoHomogeneous.md). [Linked actions](LinkedColors.md) treats simultaneous changes across many sets. The recovery argument detects growth of simple factors by finding an element on one set and propagating its allowed images through the local constraints. The assumption that the sets are named matters. A hidden orbit partition cannot simply be supplied by an unchecked guess.

Related recognition results use [alternating quotients](AlternatingQuotients.md), [projective special linear quotients](LinearSupports.md), and [Sylow intersections](SylowIntersections.md). Their restrictions on group actions and available tests differ.

## What can one mode of a tensor determine?

Over a fixed finite field, [weighted anchors](WeightedAnchors.md) gives deterministic comparison of a polystable matrix tuple under upper triangular changes of labels and unrestricted left and right changes of basis. The proof chooses a weighted degeneration, compares finite algebras through square-zero extensions and recovers the two unrestricted maps by matching simple module multiplicities.

[One projected Sylow subgroup](SingleMode.md) uses that result to obtain UP tests with a condition on just one projected automorphism group. It includes a logarithmic bound on the loss of the defining-characteristic Sylow order relative to the general linear group, and full symplectic or unitary Sylow actions in the stated dimensions. The other two projections need no Sylow hypothesis. Polystability is still required. [Classical flags](ClassicalFlags.md) gives a different route with conditions on two projections.

## Where do the problems meet?

[High-girth frames](GirthFrames.md) proves that for every fixed finite field GI in UP is equivalent to UP membership for the total language of isomorphic tensor pairs whose source admits the stated frames. The support must have minimum degree two and incidence girth at least ten. The frames are unknown, and the nonzero entries may have arbitrary weights.

[Scalar tensors](ScalarTensors.md) encodes graph comparisons with affine constraints into ordinary tensor comparisons. Rigid instances give tensors with only the unavoidable scalar symmetries. This isolates a specific missing negative verifier in the applications to graph isomorphism. Having only one comparison modulo scalars on positive pairs does not certify that a negative pair has none.
