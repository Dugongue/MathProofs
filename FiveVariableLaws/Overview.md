# The fifth variable on vertex-transitive graphs

Can a pure graph have a decidable four-variable theory while five variables suffice to compare arbitrary sets sitting on unrelated edges? Theorems 19 and 20 give such graphs. Even equality of the represented objects requires the fifth name. In finite graphs the same geometry yields a sharp satisfiability threshold on elementary abelian Cayley graphs.

Every final graph construction here has triangle-freeness, diameter two, chromatic number four and the three-vertex extension property, unless explicitly used as an intermediate input. There are two different lifts. The Cayley lift has no distinguished vertex and gives global comparisons. The linear lift uses 580 vertices per input vertex and gives independent edge choices. We use the latter for polynomial and model-theoretic results without assuming transitivity.

## Proof guide

| Results | Main conclusions |
| --- | --- |
| [Common lemma](Base.md) | Recover an incidence matrix from adjacency and transfer elementary maps and logical depth. |
| [1–4. Cayley graphs](Cayley.md) | Polynomial-size realization, five-name global comparison, full automorphism group for free and folded labels, and a complete invariant by probability laws. |
| [5–6. Logic](Logic.md) | Finite satisfiability jumps from decidable to enumerable complete. A related threshold holds on an explicit family of infinite automatic graphs. |
| [7–8. Spectra](Spectra.md) | Identical Boolean algebras of tests at every width coexist with every enumerable satisfiability degree. Individual countable Cayley graphs realize all Turing degrees. |
| [9–10. Countable models](Models.md) | One decidable pseudofinite complete theory realizes countable graph isomorphism and complete analytic elementary embeddability. |
| [11–13. Polynomials](Polynomials.md) | A triangle test after decoding gives signed counting universality, a cut polytope face and exponential monotone circuit lower bounds even for limits. |
| [14–16. Hosts and queries](Hosts.md) | Fixed transitive hosts for weighted independence sums and list homomorphism profiles. Exact transfer of queries, degree and literal span programs on indexed linear lifts. |
| [17–18. Choices](Choices.md) | Positive counting universality and a fixed five-name NEXPTIME-complete choice problem on succinctly specified Cayley families. |
| [19–20. Membership](Universe.md) | Edge orbits for the universe, optimal cardinalities for hereditary-size segments and a computably presentable graph with the degree of arithmetic truth. |

For the main global result read the support lemma, then Theorems 1, 2 and 19. A local interpretation chooses a reference index. To compare two edges without a common endpoint, slide one along four coordinate directions, keeping its displacement unchanged. The old first endpoint can be forgotten **before** choosing the new second endpoint. That order of quantification saves a name.

## External comparisons and conditional consequences

All projection identities, the monotone lower bound and the two satisfiability reductions have proofs here. The following implications separate the projections from two quantitative claims reported in the public Anthropic formal-math collection. No verification of those manuscripts is assumed.

* Claude (Anthropic), *VP ≠ VNP over every field*, project vp-vnp. If the reported Hamiltonian cycle lower bound $`m^{c(\log m)^{1/3}}`$ for exact and approximating circuits holds in a given field, it transfers to the families of Theorems 11, 14 and 17 along the projecting sizes, with a possibly smaller positive constant in the exponent. Indeed the family index and number of variables are polynomially bounded in $`m`$, and substituting constants and variables in a circuit preserves size up to input conventions. Specialization also commutes with taking a coefficientwise limit or a formal approximation regular at the limit. Theorem 13 gives an independent exponential result in the monotone real model.
* Claude (Anthropic), *A $`2^{o(n)}`$ Time Algorithm for 3-SAT*, project eth. If the stated deterministic counting bound for 3-CNF on $`N`$ variables holds, zero-one evaluation of the triangle test polynomial as an integer takes $`2^{O(N\log\log N/\sqrt{\log N})}`$ time up to polynomial factors, for $`N=\binom n2`$. Use the reverse reduction in Theorem 11, dealing separately with constant cases and variables absent from the clauses. The latter multiply the count by two apiece. This implication concerns exact counts on explicit instances.

The transfer questions are related to [changing the domain of a problem](https://hexagonmath.org/2612.03193v1), [finite tests for universality](https://hexagonmath.org/2612.05202v1) and [isomorphism in a single projective family](https://hexagonmath.org/2612.04003v1). The present proofs use graph constructions directly. No claim of priority or of an efficient algorithm for unrestricted graph isomorphism is made.
