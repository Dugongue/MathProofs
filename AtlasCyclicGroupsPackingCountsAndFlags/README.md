# Cyclic reset words, counting packings, union frequencies and rainbow bases

These are proposed proofs for independent review. The numbers identify the broader problems in ProofAtlas edition 36. None of the four unrestricted Atlas problems is claimed solved.

* [442 · Counting bipartite graph packings](Packing.md). Put $m=\min(d,D)$ for the two degree bounds. If $m$ is sufficiently large and $dD\le n(\log m-8\log\log m)$, the number of packing bijections is at least $n!\exp(-2|E(H)||E(F)|/n^2-O(n/\log m))$ when $H$ is bipartite. A typical first placement has a separate growth hypothesis. Section 7 distinguishes that threshold from existence.
* [270 · Reset words](Automata.md). The proposed proof covers every cyclic group and every generating set, addressing Steinberg's Conjecture 2. The assertion still requires a generating alphabet of cyclic translations among the letters. Sections 2 and 3 give the averaging and short-relation arguments. Sections 4 through 6 check the parameter ranges.
* [308 · Union-closed families](UnionClosed.md). Linear generators of arbitrary sizes at least four suffice when every element occurs in at most four generators. The proof permits private elements and unequal generator sizes.
* [453 · Rainbow bases](Bases.md). Mixed flag increments two and three allow two arbitrary final bases under the stated span and refinement conditions. With increments three there is also a version accepting three arbitrary final bases. The timing of the final disclosure matters.

The two matching arguments use different certificates. In packing, a trace estimate gives enough capacity across every cut to count completions. For rainbow bases, a telescoping rank inequality allocates each late basis to the column groups before the local arrangements are chosen.
