# Polynomial-time graph isomorphism under structural hypotheses

These five written proofs give sufficient conditions for deterministic polynomial-time graph isomorphism. They do not settle unrestricted graph isomorphism. All graphs and permutation domains are explicit. No priority claim is made.

| Hypothesis | Result |
| --- | --- |
| [Hidden low-rank perturbation](Perturbations.md) | If binary adjacency is a symmetric rank-at-most-$k$ matrix plus a matrix of row weight at most fixed $d$, comparison and canonical labeling take $2^{O_d(k^2)}(n+2)^{O_d(1)}$ time. There is no minimum class size. |
| [Recursive spectral partitions](Neighborhoods.md) | If each neighborhood splits by the listed degree, component, eigenvector and bounded-size rules, a linear-size colored graph of bounded degree preserves every isomorphism uniquely. |
| [Permutation groups on trees](Trees.md) | On each child orbit of size $r$, allow a supplied subgroup of index at most $r^k$ with bounded nonabelian composition factors. The string comparison bound is polynomial for fixed parameters at arbitrary depth. |
| [Modular difference spaces](Modules.md) | Bounded matrix sizes in the semisimple quotient of a simultaneous centralizer suffice. The method can also use different matrices and different characteristics at different splits. |
| [Overlapping neighborhoods](Overlap.md) | Local modular criteria can hold at different primes. A layer construction enforces agreement of all copies of each vertex. A separate result uses unique continuation across overlaps. |

Each graph comparison recovers witnesses and exact counts within its stated scope. The first two proofs also give canonical labeling. The modular proof uses the tree theorem. The overlap proof uses the modular comparison and the group recursion from the tree theorem.

The rank argument uses a short list of majority tests to order many classes of similar rows. In the tree argument the cost of a subgroup restriction is charged to the original size of the subtree, even when only a small part is still active. Both arguments keep track of the information needed to recover actual vertex maps.
