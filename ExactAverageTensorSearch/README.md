# Exact average-time tensor search

Research drafts and a proof audit. External review is pending.

## Main result

**[A deterministic algorithm correct on every pair](ExactAverage.md)** lists every ordinary isomorphism between two three-tensors of side $n$ over any fixed $\mathbb F_q$. For a uniform first tensor $A$ its running time satisfies
$$
                 \mathbb E_A\max_{A'\simeq A,\,B} T(A',B)
                      \le q^{n/2+O_q(\sqrt n)}.
$$
The maximum allows an adversary to choose the presentation of the first tensor and the entire target. Consequences include listing all automorphisms, exact counting, determining all simultaneous determinants and testing arbitrary polynomial-time constraints on the isomorphisms. The bound also covers uniform matrix spaces of dimension $n$ in $M_n(\mathbb F_q)$ in arbitrary bases.

The earlier [two-subspace algorithm](../TensorSearchAndDeterminants/SingularSlices.md) may decline on exceptional inputs. The new argument uses disjoint subspaces to control the cost of bad labels, independent paths from several singular slices to bound the probability of needing a last resort, and a second moment for endomorphism spaces to pay for exact completion. Some individual inputs can still be expensive.

## Supporting results

* **[Proof audit](Review.md)** checks the two original square-case drafts, including the Fourier estimates, characteristic two, extension fields and witnesses for every determinant triple.
* **[Cumulative path cost](PathConsequences.md)** removes the logarithmic factor in the additive exponent of the original test, giving $q^{n/2+O(\sqrt n)}$ times a polynomial uniformly over finite fields on its accepted class.
* **[Singular subspaces](Blocking.md)** bounds the probability that all matrices in a large family of translates are singular. The estimate includes the binary field.
* **[Rectangular tensors](Rectangular.md)** gives deterministic comparison on a typical-source class for widths $m\le(2-\eta)n$ at cost $q^{m/2+O_\eta(\sqrt m+\log(n+1))}$ times a polynomial. This includes $m=n+1$. Efficient recognition of the full class is not claimed. A separate result gives an explicit test for $m=n+\delta$ with $2\le\delta=o(n)$.
* **[Gram nullity law](GramConsequences.md)** gives a limiting distribution over directions of one random tensor and a polynomial-cost record on a positive fraction of those directions. It yields bounded-error search on typical sources with polynomial overhead above the square root of the number of directions.
* **[Matrix spaces and quantum search](QuantumSearch.md)** derives a classical memory tradeoff and a bounded-error quantum bound of $q^{n/3+O_q(\sqrt n)}$ on average with coherent access to a table of comparable size. The paper distinguishes this model from a gate count without that memory access.

These results concern a uniform source and an arbitrary target. The exponents remain linear in $n$, leaving [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14) open. The quantum estimate is asymptotic and gives no concrete security assessment of a deployed scheme.
