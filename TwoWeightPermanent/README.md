# Two-weight approximation of the permanent and partial matchings

**Main claim.** A nonnegative arithmetic circuit approximating the permanent within a factor of two on matrices with entries in $\{1,2\}$ requires $\exp(\Omega(n))$ gates. The proof permits arbitrary powers and sharing. It uses no test between the two entry values.

More generally let $1<B\le B_0$ and $q=1-1/B$. For the sum of products over size-$k$ matchings of the complete bipartite graph on $n+n$ vertices, the optimal logarithmic size for any fixed approximation factor $K>1$ is
$$
\Theta(qk)\qquad\text{if}\qquad qk\ge A_K\sqrt n.
$$
The lower bound tests only $\{1,B\}$. The upper bound works on $[1,B]$. If $qk\le a_K\sqrt n$ for a sufficiently small constant $a_K$, a power of the mean entry gives the requested accuracy. The constants do not locate the transition exactly.

## Three parts of the argument

1. [Two positive weights suffice](TwoWeights.md) develops the lower bound. Expanding each input as one plus a possible increment produces a set of marked edges. Assigning shared random bits to incident edges controls conflicts. A stopping rule decomposes a circuit into independent pieces while retaining control of the bias from conditioning.
2. [The square-root threshold](Partial.md) adjusts the argument to matchings covering a small fraction of the vertices. A comparison of weighted and uniform sampling without replacement gives the upper bound on log distortion. Sampling monomials gives the complementary size upper bound.
3. [Applications](Consequences.md) treats entry-dependent levels, long directed paths with a prescribed start, absolute contributions in signed expansions and finite randomized mixtures.

A concrete special case is the permanent itself with $B=1+A/\sqrt n$. For sufficiently large fixed $A$ the factor-two size is $\exp(\Theta(\sqrt n))$. Equivalently, at fixed $B=2$ this size law already appears in partial permanents when $k$ is a sufficiently large constant times $\sqrt n$.

## Scope and background

The model uses binary addition and multiplication and arbitrary nonnegative real constants. A single circuit must work on all test inputs. The signed-circuit conclusion is a cancellation alternative. The upper bounds by sampling are nonuniform. These arguments do not rule out efficient approximation by other models.

[Classical semiring lower bounds](https://snir.cs.illinois.edu/listed/J7.pdf) motivate the circuit question. The path applications use the [dense Hamilton cycle counting theorem](https://arxiv.org/abs/1212.4667) and are motivated by the path lengths in [Brukhman](https://arxiv.org/abs/2612.09406) and [Cheng and Folz](https://arxiv.org/abs/2612.21328).

These are written research proofs. Independent review and priority assessment remain open.
