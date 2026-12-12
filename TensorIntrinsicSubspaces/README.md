# Input-dependent subspaces for tensor search

These are written research proofs for independent review. The source is uniform on the stated tensor or form space. The modes of an ordinary tensor are distinguished. The results use three different guarantees about the source and the target.

## Ordinary tensors over extension fields

[Short subspaces](ShortSubspaces.md) gives a deterministic source test for ordinary balanced tensors. On acceptance it lists every transporter to every target. For example, fix the field of order $8192$. For all sufficiently large $n$, on more than 30 percent of uniform sources simultaneously in every presentation, the algorithm accepts and the time bound is
$$
                      q^{n/4+O_q(\sqrt n)} .
$$
The constants are asymptotic. This example gives no practical parameter estimate. The previous [exact average-time algorithm](../ExactAverageTensorSearch/ExactAverage.md) has a square-root leading exponent and covers the entire input distribution.

The main idea is to find a short subspace of source labels whose image under **any** isomorphism can be computed by solving linear equations. For fixed characteristic $p$ and sufficiently large fixed extension degree $e$, the same method gives time $p^{n+O_q(\sqrt n)}$ on a class with a lower density bound approaching one as $e$ increases. The paper gives the tradeoff between the field size, running time and fraction of accepted sources.

Two proofs supply the main ingredients.

- [Intrinsic endomorphisms](Intrinsic.md) derives two matrices from a relative invariant and its gradient. A perturbation proves generic generation. A separate finite-field estimate controls rank certificates when the field size stays fixed.
- [Module decomposition](Modules.md) gives the deterministic composition-series procedure used to choose the subspace. The choice need not be canonical.

The test can decline. The fixed-field density estimate does not suffice to pay for an expensive fallback in the mean. In particular this leaves open a subexponential bound for balanced tensors at fixed field size.

## Exact symmetric and cubic comparison

[Symmetric search](SymmetricSearch.md) gives a deterministic algorithm that lists every transporter on every pair for symmetric trilinear forms in every characteristic and homogeneous cubic polynomials in odd characteristic. Over each fixed finite field the mean time is
$$
                       q^{n/2+O_q(\sqrt n)}
$$
even when the source presentation and the target are chosen adversarially before averaging over the source. This improves the leading exponent in the [earlier form bound](../TensorSpaceAndWidth/FormsSharper.md) from $2n/3$. A regular pencil turns a marked vector and a trace functional into an ordered basis through repeated multiplication. The proof does not cover alternating forms or characteristic-two cubics.

## Time and storage for ordinary tensors

[Polynomial overhead](Overhead.md) gives a uniform deterministic listing algorithm that is exact on every pair. For $0\le s\le\lfloor n/2\rfloor$ it uses $q^s\operatorname{poly}_q(n)$ bits of working storage with streamed output.

| Target and algorithm | Mean time with arbitrary source presentation |
| --- | --- |
| Any isomorphic presentation, uniform algorithm | $q^{n-s}\operatorname{poly}_q(n)$ |
| Arbitrary target, uniform algorithm | $q^{n-s+O_q(\sqrt n)}$ |
| Arbitrary target, polynomial advice | $q^{n-s}\operatorname{poly}_q(n)$ |

At $s=\lfloor n/2\rfloor$ this removes the subexponential overhead for deterministic recovery between isomorphic presentations. At $s=0$ the leading exponent is $n$. The earlier [randomized walk](../TensorSpaceAndWidth/LowSpaceSearch.md) reaches the square-root time scale in polynomial space with a small chance of omitting a map.

## Review priorities

Check the perturbation of the cube contraction and the passage from a relative invariant to the fixed-field probability bound. In the subspace argument, check the removal of large composition factors in the radical filtration. In symmetric search, check the trace constraint in small dimensions in characteristics two and three. For the storage bound, the most sensitive step is conditioning on restricted tensors while retaining independent trial seeds.

No novelty or independent verification claim is made here.
