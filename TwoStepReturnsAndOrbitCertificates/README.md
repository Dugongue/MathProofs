# Two-step returns and orbit certificates

The length-two return of an incidence polynomial can count independent sets even on instances whose length-one return vanishes. A separate pair of alternating determinants retains the matching numbers of a regular graph in the signed support counts. Each observation has unique evaluation exactly when $\mathrm{PP}=\mathrm{UP}$.

For the graph questions, the results below give positive certificates on specified classes. The unrestricted statements $\mathrm{GI}\in\mathrm{UP}$ and $\mathrm{GI}\in\mathrm{UP}\cap\mathrm{coUP}$ remain open here. These are AI-assisted informal mathematical proofs for review.

## Results

* [Rooted returns](Returns.md) gives a two-query counting reduction for arrays whose rows of multiplicity two are precisely the coordinate vectors. A second instance with the same dimensions cancels the contribution of these forced rows. The proof also treats first returns, zeta functions, determinant variants and occupation counts.
* [Signed support counts](Alternants.md) sums over two alternating permutations. Terms with sufficiently many unconstrained rows cancel. The remaining terms recover all matching numbers by two triangular systems. On the hard family a single sufficiently precise Poisson expectation suffices. For a perfect matching against a forest the whole histogram is computable in polynomial time, including from an equivalent circuit.
* [Common vertex orbits](Orbits.md) uses stabilizers of a certified subgroup to recover the relevant true orbits and their regular actions. It includes tests for repeated stabilizers, a prime decomposition and a separate theorem for minimal nonsolvable constituents. A span construction shows what can already be expressed with orbit sizes one, two and four.
* [Colored separation](Separation.md) transports differences across a Sylow subgroup's orbit trees. A bounded class exposure test on the resulting structure gives unique certificates for both comparison outcomes under a normal Sylow promise or a connectivity and intersection promise. Examples allow unbounded local dimension and unbounded initial multiplicity.

## Scope of the reductions

A one-sided verifier has one accepting word for a true assertion and none for a false assertion. Unique evaluation requires exactly one accepted answer and proof together on **every** valid input. For absolute error $2^{-b}$ with unary $b$, the dyadic answer is part of that unique pair. All encodings have polynomial length and canonical padding.

We use [unique counting and Laurent coefficient extraction](../CountingAndUniqueCertificates/Counting.md). Deterministic polynomial-time reductions using unique total evaluations preserve uniqueness by checking the ordered transcript. A first difference would give two answers or proofs to the same query. Thus a counting reduction supplies one direction of a certificate equivalence. For the converse under $\mathrm{PP}=\mathrm{UP}$ one may extract coefficients of the promised circuits and sum polynomial-bit values over polynomial-length indices. Only the final Laurent polynomial needs to obey the supplied degree and mass bounds.

The graph promises are used for completeness and uniqueness. No certificate for an unpromised graph class is inferred by applying a general reduction that could leave the class.
