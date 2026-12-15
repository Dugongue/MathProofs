# Laws of Shannon capacity

Can the order of several zero-error channels be chosen from the letters already sent? Can two inputs be compared in a channel that only some inputs use? Can one system of bounds evaluate a whole tree of such choices?

For a finite graph $G$, write $\alpha(G)$ for the maximum number of pairwise distinguishable inputs. Equal or adjacent letters are confusable. Parallel use is the strong product, so one distinguishing coordinate suffices. Ordinary Shannon capacity in multiplicative units is

$$
\Theta(G)=\lim_{n\to\infty}\alpha(G^{\boxtimes n})^{1/n}.
$$

In a family of states the same code must work for every state. The state stays fixed throughout a transmission. One state recovers the ordinary graph problem.

## The main results

**Sharing.** A tag selects a set of active channels. When two different tags are confusable, permitting extra comparisons in their shared channels leaves capacity unchanged. This holds in parallel with every extra graph, and also simultaneously for a family of states. For a pentagon used as both tag and payload, sharing can raise the one-use code size from four to five. The asymptotic equality therefore carries information beyond the one-use comparison.

**Order.** Suppose the next channel is selected from the previous input letters, with fixed quotas on every path. Comparing paths at just their first difference gives the same asymptotic rate as comparing all corresponding occurrences of all channels in parallel. This holds even with a fixed unknown state.

**Composition.** For an arbitrary tree of graph substitutions and a prescribed leaf distribution, sum the conditional contributions of its nodes, weighted by visitation probability. Use the same spectral point throughout. Only then take the infimum over points and the minimum over states. [The chain rule and the order theorem](Calculus.md) give the formula and its proof.

**How many states matter?** For parallel alphabets of sizes $d_1,\ldots,d_l$, some subfamily of at most

$$
1+\sum_{r=1}^l(d_r-1)
$$

states preserves capacity. This is sharp for pairwise coprime sizes at least three, already when each state reports one bit per alphabet. [Theorem 4 of the chain rule chapter](Calculus.md) constructs the states by partitioning an interval.

**Recovery from codes.** A single nested sequence of auxiliary graphs $L_j$ works simultaneously for every finite graph $X$,

$$
\Theta(X)=\liminf_j
 \frac{\alpha(L_j\boxtimes X)}{\alpha(L_j)} .
$$

Subsequences recover every minimal spectral point. The sequence is existential. The proof supplies no effective convergence cutoff.

## Chapters and dependencies

| Chapter | Main question | Result |
| --- | --- | --- |
| [Substitution](Substitution.md) | Can shared coordinates help? | Two code conversions, an exact formula for fixed counts, and a uniform cost for one composition |
| [Powers](Powers.md) | What do long codes reveal? | Recovery by ratios, stability under extra factors, and a lattice condition for consecutive powers |
| [States](States.md) | Which weighted bounds hold for every common code? | A sharp factorization, finite-block equality criteria and a uniform reduction to ordinary graph capacities |
| [Calculus](Calculus.md) | How do the preceding laws compose? | Arbitrary substitution, conditional entropy, simultaneous optimization, sharp state bounds and variable order |
| [Geometry](Geometry.md) | Which graph comparisons suffice? | Recovery of product comparisons from unions, and separate characterizations for one use and asymptotic capacity |

The first three chapters can be read independently. The fourth combines them. The last gives a separate comparison theory. The proof of the common-code statements uses the Gargano–Körner–Vaccaro theorem as specified in [States](States.md). The ordinary substitution proof uses direct finite code arguments, extending the delay method of [Kripner and coauthors](https://hexagonmath.org/2610.00268v1).

## Scope

All results use finite graphs. The chain rule is proved on the closure of the minimal spectral points. The proofs leave open whether every spectral point obeys it. They also leave open whether a single ordinary graph can always realize the capacity of a family of states, or whether an ordinary finite graph can have transcendental Shannon capacity. No transcendence conjecture is assumed.
