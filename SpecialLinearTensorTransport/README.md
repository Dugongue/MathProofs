# Tensor isomorphism with prescribed determinants

**Status.** [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) remains open on unrestricted inputs. Ordinary TI reduces to special-linear TI by adding one unused coordinate to each mode. In the other direction the results below cover classes of inputs and give equivalent restrictions of the open problem.

In the fixed finite field results $q$ denotes field size and $N$ the dense input length. A comparison of trilinear forms is a triple of invertible maps with $T'(fx,gy,hz)=T(x,y,z)$. The determinant set consists of the triples of determinants attained by the **same** comparison. When nonempty it is a translate of a subgroup of $(\mathbb F_q^\times)^3$. Special-linear TI asks whether it contains $(1,1,1)$. Over the two-element field the determinant requirement is automatic, but search and counting are separate problems.

## Start with the small-rank result

| Assumptions | What is computed | TI decisions required |
| --- | --- | --- |
| A product of three subspaces on which the tensor vanishes, and the three maps on the quotients are fixed | Feasibility, witnesses and counts for every determinant triple in polynomial time | None |
| Slice rank $s$ of the source, no decomposition supplied | Same outputs in $q^{s^2+O(s)}\operatorname{poly}(N)$ time | None |
| Same input | Same outputs in $q^{O(s)}\operatorname{poly}(N)$ time with an oracle | Adaptive ordinary TI |

In particular ordinary TI decisions suffice in polynomial time for logarithmic slice or analytic rank. At square-root logarithmic rank the algorithms are polynomial without an oracle. The analytic-rank conclusion uses [Moshkovitz and Zhu, Corollary 1.5](https://arxiv.org/pdf/2603.11038#page=3).

The proof proceeds in three steps.

1. [Heavy](Heavy.md) constructs equivariant lists of frequent contraction values by deterministic sampling. [OneRound](OneRound.md) sharpens this to one round. These lists contain a basis of each space of linear factors in every minimum slice decomposition. They also give an exact enumeration algorithm in each fixed order.
2. [Pinned](Pinned.md) reduces comparisons with fixed quotient maps to a problem in an algebra with involution and an additive correction. Read [Constructive](Constructive.md) for the odd-characteristic solution, [Even](Even.md) for characteristic two, [Residue](Residue.md) and [Orthogonal](Orthogonal.md) for group calculations. [EvenResidue](EvenResidue.md) gives a second lifting argument and shows the last residual restriction is redundant even over the two-element field.
3. With an oracle, use a stabilizer chain on the lists as in [Heavy, Section 4](Heavy.md). Without one, enumerate the images of just one basis tuple as in [SingleInstance](SingleInstance.md). The two counting arguments are in [Constructive, Section 5](Constructive.md).

A separate application is [ordered quadratic form tuple isometry](Quadratic.md) in characteristic two, including over varying finite fields. The proof uses the lifting argument to give deterministic polynomial time, search and counting for the tuple problem in [Grochow, Ivanyos, Qiao and Sun, Theorem 1.3](https://arxiv.org/pdf/2610.00874#page=4). Allowing the output coordinates to mix freely would change that problem.

## Where the unrestricted difficulty persists

* [Algebra](Algebra.md) shows how one square-zero addition to a split simple matrix space can encode the full question, even at maximum slice rank and nearly maximum analytic rank. Small deletions from the simple space admit a reduction to TI.
* [SingleRelation](SingleRelation.md) encodes the question in polynomial multiplication modulo a single relation. [ThreeSlots](ThreeSlots.md) reduces its degree to $q+2$. [Subsystem](Subsystem.md) and [SubsystemWitnesses](SubsystemWitnesses.md) give positive results for other families of relations.

The equivalences use a constant number of character tests over a fixed field. The tests still ask for special-linear isomorphism. No elimination of the determinant constraint on the hard family is known from these arguments.

## Other sufficient classes

| Available structure | Main arguments |
| --- | --- |
| Many intrinsic subspaces with small local restrictions | [Locally bounded matrix rank](LocalRanks.md), [overlapping restrictions](SmallSlice.md), [rank gaps](Intrinsic.md) |
| Large matrix spaces | [Almost alternating](General.md), [hidden coordinate supports](HiddenSupport.md), [division tensors with small determinant factors](Next.md) |
| Computed symmetry algebras | [Three adjoints](Operators.md), [classical lifts](Classical.md), [Lie algebras](Lie.md), [higher derivatives](Jets.md) |
| Covering groups | [Solvable](Solvable.md), [one ordinary comparison](Single.md), [one covered mode](Quotient.md), [growing fields](UniformCovers.md) |
| Low-dimensional factors over large extensions | [Projective correspondences](Geometry.md), [joint descent](Graph.md), [projective operators](Projective.md) |

Some classes require supplied covering groups or promises. The individual notes specify which algorithms are randomized and which tests can be run on raw inputs.

## Arithmetic and the December 12 preprints

The [OpenAI release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md) led to two different uses. [Arithmetic geometry](ArithmeticGeometry.md) uses local weights and a common set of places, inspired by the tensor and adelic manuscripts. Its prime-list argument and [the finite-stabilizer extension](FinitePrimes.md) are conditional on Dedekind ERH. They change fields and retain the special-linear requirement. [Uniform comparison](Uniform.md) explains the conditional role of the same hypothesis for prescribed witnesses. Its decision algorithm is unconditional. See also [norm towers](Cyclic.md) and [partial assignments](Boxes.md).

The finite-field small-rank and quadratic tuple proofs do not depend on the new preprints. We have not independently verified the claimed proof of ERH.

## Verification scope

These algorithms are written mathematical arguments. Two individual lemmas have Lean proofs. [RelaxedImage](RelaxedImage.lean) proves the group image assembly used when auxiliary marks are forgotten. [LiftQuadratic](LiftQuadratic.lean) proves the correction through a nilpotent filtration used in [EvenResidue, Section 2](EvenResidue.md). For that application take the filtration by powers $J^{2^i}$ in the corner and take the residue projection. The lifted element is a unit because it is a unit modulo the nilpotent ideal. Neither formalization verifies a complete algorithm or a complexity bound.

