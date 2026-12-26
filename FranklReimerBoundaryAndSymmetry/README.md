# Frankl's conjecture: a boundary term in Reimer's theorem, influential elements, and symmetric families

Frankl's union-closed sets conjecture is open, and it is not settled here. This package proves a stronger form of Reimer's average size theorem and uses it to settle dense families with a large symmetry group.

𝓕 is a nonempty union-closed family of m subsets of an n-point set, d = m/2ⁿ, k = log₂(1/d). U counts the pairs (S, j) with S ∈ 𝓕, j ∉ S, S∪j ∉ 𝓕. D counts the pairs (S, i) with S ∈ 𝓕, i ∈ S, S∖i ∉ 𝓕.

## Results

| | Statement | Status |
|---|---|---|
| Thm 1 | U − 0.2075·D ≤ mk, with 0.2075… = ½log₂(4/3). Equivalently, the average member size is at least ½log₂ m + ¼log₂3 · D/m. Reimer's theorem is the bound without the last term. | proved |
| Cor 2 | The same for the average frequency on any subset Y of the points, with a conditional entropy in place of log₂ m. | proved |
| Thm 3 | If the average member size is below n/2 (as in any counterexample), the edge boundary of 𝓕 in the cube is less than 2.524·mk, and some element has influence at least a quantity depending only on d, of order d^3.65 up to a constant for small d. | proved |
| Cor 4 | Such a family agrees with a family determined by d^(−C/η) points, up to η·m sets. | proved, using Friedgut's theorem |
| Thm 5, 6 | If a permutation group preserves 𝓕, all its orbits have at least N points, and m ≥ N^(−γ)·2ⁿ with γ < 0.3786, N ≥ N₀(γ), then the average member size is at least n/2. For a transitive group on n points, every element then lies in at least half of the members when m ≥ n^(−γ)·2ⁿ and n is large. | proved |

Proofs are in [Proof.md](Proof.md). They are written by hand and use no computation. They have not been independently audited.

## Idea

Split the cube into cells: X belongs to the cell of the largest member inside X. The cell of S contains all S∪J with J ⊆ U(S), except where such a union reaches a new member. The minimal sets J reaching a new member T from below are pairwise disjoint for fixed T, by union-closure, and all their points are counted in D. So few cells lose much, and convexity gives Theorem 1. An average below n/2 means D < U, so both are at most a constant times mk. A family with so small a boundary must have an influential element, by the argument of Kahn, Kalai and Linial. Under a group with large orbits no element can be influential.

## Relation to earlier work

* D. Reimer, *An average set size theorem* (2003). Refinements in terms of an associated up-set: E. Rodaro, arXiv:1208.5371.
* I. Karpas, arXiv:1708.01434, proved U ≤ 2^(n−1) and conjectured (Conjecture 6.1) a bound for small d which follows from U ≤ mk. Theorem 1 is this bound up to the term 0.2075·D. The conjecture remains open as far as we know.
* Density thresholds for arbitrary families: 17/48 (C. D. Long, Hexagon 2612.01185) and 83/384 (X. Bai, *The union-closed sets conjecture for dense families*, 22 December 2026, DOI 10.5281/zenodo.25519906, a recent preprint). Theorem 6 goes below any fixed density, but only for families with large orbits and for large n. We do not use either result.
* Symmetric families: J. Aaronson, D. Ellis and I. Leader (arXiv:2010.08795) proved that the unions of translates of one set in a finite abelian group have average size at least half the group, at every density. This rests on a self-duality; for self-dual lattices and bipartite graphs with a side-swapping automorphism see also E. Knill (arXiv:math/9409215) and arXiv:2411.06588. Theorem 6 needs no duality and allows several orbits of generators, but it needs density.
* We searched the arXiv and Hexagon listings on union-closed families and the web for Theorem 1 and for influence arguments under symmetry, and did not find them. The argument for Theorem 1 is short, so it may be known.

## Open

* Is U ≤ m·log₂(2ⁿ/m) for every union-closed family? It holds for m ≥ 2^(n−1).
* Union-closed families with a transitive group and small density. We do not know whether this case is equivalent to the full conjecture.
