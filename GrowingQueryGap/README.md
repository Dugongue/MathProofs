# A growing query gap and simultaneous lower bounds for polynomial-space complete problems

For each fixed $d\ge 2$ one pair of languages in deterministic $O(n^d)$ space, both logspace many-one PSPACE-complete, exhibits the following transition. A growing number $q(n)+1$ of parallel queries decides the source exactly by parity. At most $q(n)$ adaptive queries give exponentially small advantage over guessing on uniform inputs with $n^d$ advice bits and time $o(n^{2d}/\log^2(n+2))$. Here $q(n)=\Theta(n/\log n)$ is the specific staircase in the [query theorem](Queries.md).

The [simultaneous result](Simultaneous.md) chooses the same source to force three further properties for any exact polynomial-time solver in the stated models on almost all inputs.

* [Nested replay](Replay.md) tests independent descriptions of local tape intervals at several time scales.
* [Backward degree](Degree.md) follows the final answer as a polynomial of a replacement state, checking coefficients after cancellations.
* [Balanced branching](Alternation.md) bounds the reuse of facts and branching needed to certify evaluation, including when a proof is shared as a directed acyclic graph.

These are informal proofs for review. The latter three results allow arbitrary fixed polynomial time exponents but establish costs of representations. A fast algorithm may incur these costs. The query bound concerns specific resource budgets, and completeness supplies unrestricted many-one reductions between the two problems. No separation of P from PSPACE or priority claim is made.

