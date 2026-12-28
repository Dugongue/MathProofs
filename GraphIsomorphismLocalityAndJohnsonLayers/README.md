# Graph isomorphism via local constraints and hidden bijections

**Scope.** These six notes give written mathematical proofs for review. They establish polynomial-time canonization under structural hypotheses and a lower bound for an intermediate step in a proposed general algorithm. Unrestricted graph isomorphism in polynomial time remains open here. No priority claim is intended.

## Where the general argument loses information

Suppose an exact assignment can be checked on every subspace of dimension at most $R$. If only part of the assignment is given, the local completions can disagree. How much larger must the tests be?

Over the binary field, for every $r\ge2$ and $R\ge2r+2$, there are homogeneous linear systems supported on subspaces of dimension at most $r$ with the following behavior. Full assignments can be checked through dimension $R$. A single partial assignment has a completion on every subspace through dimension

$$
2^{r-1}(R-r+1)-1
$$

and none on the whole space. Even a transitive action on the positions suffices if one allows larger coefficients. With scalar coefficients only one orbit needs to be prescribed.

* [The cost of leaving readings free](Exposure.md) gives the local witnesses explicitly and proves incompatibility by an alternating sum of commuting shears. Its only prerequisite is Lemma 2 of the next note.
* [The rank needed to fill cycles of paired frames](Avoidance.md) proves the underlying tensor relation by a polynomial argument over an extension field. It constructs a first homology class surviving the same rank interval and gives related lower bounds for module degree.

The comparison is with [Ye, version 1](https://hexagonmath.org/2612.07827v1), particularly Proposition 51.8, Theorem 53.8 and Lemma 60.8. The examples obstruct replacing the general cost of one locality step by a polynomial in its support parameter. They do not show that these examples occur in a graph comparison or that the successive costs must multiply. Neither proof relies on the correctness of the proposed graph algorithm.

## What can be canonized

A canonical copy is a numbered graph that is identical for isomorphic inputs. The algorithm must retain the available permutations after each constraint, since they may be needed for the next constraint.

| Note | Sufficient condition or conclusion |
| --- | --- |
| [Successive restrictions across a cut](Rectangles.md) | In a recursive ordered partition, it suffices at each step that the action on one side of a table of distinct rows and columns have bounded nonabelian composition factors after a bounded number of point choices. The other action can be arbitrary. |
| [Permutable colors](Palettes.md) | If naming the colors allows the stated refinement tests to identify vertices or components, canonization takes $2^{O(b)}N^{O(1)}$ for maximum orbit size $b$ on the color names. A separate comparison estimate depends on recent preprints. |
| [Hidden bijections between Johnson graphs](Johnson.md) | With $c$ interchangeable layers, connected recovered letter graph or exact intersection masks give $2^{O(c)}N^{O(1)}$ canonization. Ordered layers with bounded repetition of letter components also admit polynomial time. |
| [Sparse words under products of semiregular groups](Sparse.md) | For bounded multiplicity of each component type, the cost is singly exponential in the number of letter occurrences per word and polynomial in the input length. |

The Johnson result has a sharp limitation. On two distinguished copies of $J(m,2)$, changing at most one entry in each row and column of a fixed cross table already suffices to encode arbitrary graphs. The underlying correspondence of letters remains recoverable. An unrestricted argument must also handle the permutations left over after that recovery.

## Questions left by the proofs

1. Can one bound the rank increase for an entire sequence of abelian quotients at once, exploiting which common lifts are present in actual graph instances?
2. Can one canonize a family of repeated components with fewer hypotheses on the residual relations? The two-layer construction shows that a bound on row and column errors alone would face the full graph isomorphism problem.

The graph results are independent of the two lower-bound notes. Background on the general problem is in [Babai's quasipolynomial algorithm](https://arxiv.org/abs/1512.03547). For a different treatment of consistency of local bijections see [Chen and Li](https://arxiv.org/abs/2612.35979v2).
