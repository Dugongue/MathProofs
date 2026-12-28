# Height-three matchings and prediction

**P versus NP remains open.** These four research notes present reductions, structural classifications and lower bounds for specified methods. The proofs await independent review. No historical priority claim is made.

## The strongest reduction

Let $M=2^r\ge8$, $n=2M-1$ and $p=1^M0^{M-1}$. Use a single output, positive inputs, constants, AND, OR and NOT. The target is a conjunction of implications from a directed acyclic graph and a negative unit on a separate variable. Supply two circuits using at most $r$ negations. Exactly one computes the target, which requires $r$ negations. The problem is to predict the first NOT output at $p$ in **any** correct implementation at that budget.

A drop is a change from one to zero along an increasing chain of inputs. Write $d_-,d_+$ for the most drops possible up to $p$ and from $p$ to the top. The following two cases suffice, with a fixed absolute $\gamma>0$.

| Promise | Required first NOT output |
|---|---|
| $d_-=M/2$ and $d_+\le(1/2-\gamma)M$ | Zero |
| $d_+=M/2$ and $d_-\le(1/2-\gamma)M$ | One |

The implication graph is bipartite, has maximum degree three and has no directed path on four vertices. Even with both candidate circuits provided, a deterministic polynomial-time predictor on this promise exists **if and only if** $\mathsf P=\mathsf{NP}$. See [Theorems 2 and 5](structure.md).

Theorem 6 shows a specific difficulty with certifying that one side loses. Even with a constant fractional shortfall, refuting the matching and order-label certificate can take exponential resolution size and linear sum-of-squares degree. The hard examples for those systems are made from inconsistent parity equations, which can themselves be recognized by linear algebra.

## Three ways to count the same witnesses

Start with a formula having one to three literals per clause. Give each variable an even cycle with two alternating matchings. A clause creates a directed cycle after contraction exactly when it is false. Next make a graph by joining incompatible clause records and making each clause's records a clique. Its independent sets index a monomial basis in the local ring of a supplied optimal slice tuple.

When every variable occurs and there are $m$ clauses, the following integers agree.

* The number of satisfying assignments.
* The number of perfect matchings with acyclic contraction.
* The dimension of the $m$th power of the maximal ideal of the indicated local ring.

The highest surviving power equals the maximum number of simultaneously satisfiable clauses. The maximum number of drops for an implication graph has a different exact formula. It is the largest number of disjoint matched arcs whose simultaneous contraction is acyclic, allowing unmatched vertices. [Sections 6 and 7](structure.md) distinguish these objectives and prove the links.

## What each note establishes

| Note | Result | Limitation |
|---|---|---|
| [Orders and matching](structure.md) | At budget $r$, height two admits efficient compilation on feasible instances. At height three feasibility is coNP-complete. At budget $r-1$ even height two has coNP-complete feasibility. The original clause construction also transfers counting, reconfiguration and extension complexity. | The prediction construction adds synchronization. Planarity of the counting construction is a separate claim. |
| [Optimal slice tuples](algebra.md) | For linear support with third mode unselected, degrees $(2,2,2)$ give explicit chart factors. Already $(3,3,2)$ realizes every independence polynomial. On one constructible tensor per input length, choosing which of two products annihilates an ideal power is equivalent in polynomial-time solvability to SAT. | The difficult invariant uses nilpotents at a supplied optimum. The slice rank in the construction is certified. |
| [Nonnegative counts](counting.md) | With polynomial advice, an exact #P predictor is equivalent to unambiguous verification for all NP languages with the corresponding advice convention. A uniform predictor would give the latter with at most $n+1$ negative examples at length $n$ and imply $\mathsf{NP}\subseteq\mathsf{SPP}$. | Uniform production of the examples is unresolved. Signed cancellation alone does not supply the positive verifier used here. |
| [Robust queries](circuits.md) | With globally valid tests of certificate width $k\ge2$, $q\ge2$ queries can handle exactly $k2^{q-1}$ positions under a one-mark promise. With up to two marks the capacity is $2k+(q-2)(2k-2)$. Everywhere-promised templates have an exact connection to disjoint NP pairs. | The query bound concerns a hidden table. An algorithm with access to explicit formula syntax has more information. |

## Relation to earlier arguments

The [cut compiler](../SparseSliceChartsAndNegationComplexity/structure.md) turns a short description of a separating cut into a budgeted circuit. The [paired-order reduction](../OneBitPredictionAndPairedOrders/structure.md) supplies the earlier occurrence threshold and a separate exact candidate-error correspondence. The new checkpoint makes a partial order reveal the assignment before the end of the chain. This lets the reduction supply both candidates without deciding SAT.

The common operation is to encode a verifier while preserving a specified property of its witnesses. For counting, uniqueness of the extension matters. For a proof lower bound, a failed local constraint must be traced to a failed source clause using boundedly many bits. For prediction, a SAT search may issue off-promise queries when both branches succeed. Requiring every query to be promised changes the question, as explained in the [last section of the query note](circuits.md#6-an-ordinary-complexity-barrier).

The outstanding step is to recover the required bit from unrestricted explicit descriptions efficiently, or to rule out every polynomial-time method of doing so. The restrictions on tests, proof systems and advice above do not apply to an arbitrary deterministic polynomial-time algorithm.
