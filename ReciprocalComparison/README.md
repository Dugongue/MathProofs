# Reciprocal witnesses and unique comparison

**Unrestricted UP membership remains open** for graph isomorphism (GI), ordinary dense finite-field tensor isomorphism (TI) and its determinant-one version ($\mathrm{TI}_{\mathrm{SL}}$). We give new sufficient conditions, exact witness transfers and a characterization of what would turn reciprocal scores into UP. These are informal mathematical proofs for review.

Use simple labeled graphs and explicit three-tensors with three named slots of positive dimensions. In the special-linear problem every map has determinant one in its own slot. A finite field is fixed or specified by a binary prime and a dense irreducible polynomial. The rank, pin and coordinate conventions of each result are made explicit in its proof.

## What transfers between the three problems?

**One tensor map for every graph map.** [The graph encoding](Bridge.md) uses a doubled permutation, an extra set of fixed vertices and a prime dimension coprime to $q-1$. It gives a bijection of actual GI maps with special-linear tensor maps on concise tensors, uniformly in the field. The inverse reads the permutation from the first matrix. The same tensors admit exactly $(q-1)^2$ ordinary maps per graph map. Even after independent changes of bases, one can verify a unique decoding and test the three determinant conditions separately from finding a graph map. On this recognizable family, with recognition included in acceptance, each tensor decision is in UP **if and only if GI is in UP**. The same equivalence holds with PermUP.

**One ordinary certificate for all determinant tests.** [Determinant profiles](Determinants.md) takes the ordinary paired tables below. A single uniquely verified transcript gives monomial equations for the full set of attainable determinant triples. One can impose determinant one, prescribe arbitrary triples, or couple polynomially many independent comparisons by products of determinant powers over the same field. The exact count including zero has a unique certificate. This holds even with a binary prime and very large scalar fibers. The reduction in data required is from two separate certification conditions to one ordinary condition. The ordinary decision bit alone does not supply these tables.

## What does reciprocity buy?

Let $L$ denote any of the three individual comparison languages in self-delimiting encodings. A reciprocal witness relation is a simple undirected graph on strings whose nonisolated vertices are exactly $L$. Adjacency is decidable in polynomial time, and adjacent lengths polynomially bound one another. The earlier [SelfNP construction](../IsomorphismClassMap/Witnesses.md) gave degree equal to the number of actual maps, with a local bijection. The new [matching theorem](Matching.md) gives the following equivalences.

| Condition on $L$ | Equivalent reciprocal construction |
|---|---|
| Polynomially bounded score with a unique maximum on positives | Symmetric edge scores, with **mutual** unique first choices at every nonisolated vertex. One may require every positive degree to be a prime-exponent Mersenne number, or instead a factorial or a power of two. |
| UP | The same property with two scores, requiring positive degrees at least two. |
| UP | A relation of exactly the actual map degrees with a polynomial-time **edge test** for a perfect matching on the nonisolated vertices. |
| UP | PermUP with the unique witness operation a fixed-point-free involution. |

For the first line GI has a direct proof by subgroup tables. TI and $\mathrm{TI}_{\mathrm{SL}}$ there use the earlier [full-order theorem](../TensorUniqueMaxima/FullOrder.md), a substantial separate input. No such input is required for the equivalences themselves. The relations in different rows may differ. In particular we do not assert that the matching on a particular preassigned graph can be recognized efficiently. A well-defined best edge can have exponentially many competitors.

## When do we obtain unique accepting words?

A domain $D$ in these results is a condition on an instance. The proofs give a polynomial-time predicate with exactly one valid word on $D$ and no words outside. When the word also gives the count, filtering it by zero or positivity proves UP membership of the two **total languages** $D\cap L$ and $D\cap\overline L$. This yields UP and coUP for comparison on the promise $D$. A proof for $D\cap\overline L$ does not give a verifier for all of $\overline L$.

| Proof | Sufficient hypothesis and conclusion |
|---|---|
| [Partial graph maps](Graphs.md) | A polynomial bound on the number of surviving **orbits** of unordered partial maps through the first resolved vertex at each stage. Depth can reach the whole graph. Source certification suffices for positive GI. Two certified sides give both answers, the exact count and the transporter coset. |
| [Reciprocal point stabilizers](Isolation.md) | Polynomial individual pin orbits, with omissions excluded by suborbit indices, fractional permutation constraints or simultaneous polynomial identities. Applies to all three problems and gives the actual count. |
| [Combining order bounds](Orders.md) | A short base for the chosen image and enough bounds on pinned orbit sizes. Different primes can use different paths of pins. Several tests can certify a single canonical table, even when no individual bound determines its order. |
| [Adjoint actions](Tensors.md) | Small successive orbits and certified coverage on centers and graded commutants. The original projective orbits can be exponentially large. Direct sums of weighted matrix multiplication tensors illustrate both answers with factorially many actions. |

In the last row the fixed-record counting result of [Dimension](../TensorAmbiguityAndWidths/Dimension.md) is an explicit input. The projective and scalar variants use the earlier [paired lines](../NegativeIsomorphismCertificates/Lines.md) and [projected ratios](../NegativeIsomorphismCertificates/Ratios.md). The graph proof and the map bijection use no tensor stabilizer structure theorem.

## Using more than one positive result

There is a distinction between combining **tests on the same data** and guessing one of several proofs. For example a table for a subgroup of a graph source can be checked by the procedure in [Graphs](Graphs.md), the source version of [Orders](Orders.md), or both. Use the ordinary canonical group table in a fixed base throughout. Recompute the ordering and representatives for the other test by permutation group operations. Accept the table if either check proves fullness and use the same least map in the certified coset. Every passing table is the one canonical full table, so even overlapping successes give a single accepting word. This also transfers to graph sources recovered by [the tensor decoding](Bridge.md).

More generally, deterministic polynomially adaptive requests to any fixed menu of the unique count verifiers can be combined on the domain where every request on the true path is eligible for its specified verifier. Require every auxiliary word, use fixed padding, and check each question from the preceding verified answers. The first difference between two successful transcripts would occur at the same request, contradicting uniqueness. This permits branching on an exact count or a determinant profile. It does not allow a free choice between two unrelated proofs for the same question.

The full-order problem and the matching problem meet at this distinction. A certificate which enforces a unique accepted edge gives UP. A proof that some edge is the unique best gives only the first row of the matching table until the winning condition can be checked unambiguously. No coverage assumption is made about all graph or tensor instances.
