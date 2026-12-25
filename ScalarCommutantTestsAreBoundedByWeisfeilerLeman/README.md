# Scalar-commutant isomorphism tests are bounded by Weisfeiler–Leman

Status: written proof, audited once; not peer-reviewed.

## Summary

A natural algebraic approach to graph isomorphism computes, from a graph $G$, a family of matrices $B_s(G)$ indexed by the vertices, and checks whether the only matrices commuting with all of them are scalars. If so, any isomorphism $G\to H$ is recovered by solving one linear system, and one may hope to gain power by doing the linear algebra over a finite field. We show that this hope fails for all constructions definable in bounded-variable counting logic. If the matrices depend only on the $C^m$-type of the index pair (for instance anything built from the adjacency matrix by sums, products, transposes, entrywise products and inverses, with $m=3$), then acceptance over $\mathbb Q$ or over any field of good characteristic forces every pair of vertices to have its own $C^m$-type. In particular $(m-1)$-dimensional Weisfeiler–Leman already individualizes every vertex, and canonization of accepted graphs is easy. The proof combines semicontinuity of matrix rank under reduction modulo $p$, the coherent algebra spanned by $C^m$-types, and the double commutant theorem. We also note that individualizing vertices does not help on CFI graphs: any equivariant scalar-commutant test needs at least a feedback vertex set of the base graph to be individualized.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Lemma 2.1 | The $C^m$-types of pairs ($m\ge3$) span a coherent algebra. | [Proof](Proof.md), §2 |
| Lemma 2.2 | Commutant dimension can only grow, and generation can only fail, after reduction modulo $p$. | [Proof](Proof.md), §2 |
| Theorem 3.1 | A width-$m$ scalar-commutant or generation test accepting $G$ over any field of good characteristic forces all $n^2$ pairs to have distinct $C^m$-types; $(m-1)$-WL individualizes $G$. | [Proof](Proof.md), §3 |
| Corollary 3.2 | Accepted graphs are canonized in polynomial time by bounded-dimensional Weisfeiler–Leman. | [Proof](Proof.md), §3 |
| Corollary 4.2 | On $\mathrm{CFI}(H)$ an equivariant scalar-commutant test rejects unless at least $\mathrm{fvs}(H)$ vertices are individualized; $\mathrm{fvs}(H)\ge(N+2)/4$ for cubic $H$. | [Proof](Proof.md), §4 |

## What is new and what is known

* Theorem 3.1 is, as far as we know, not stated in the literature. Its ingredients are standard: Hella's bijective pebble game, the Cai–Fürer–Immerman correspondence between Weisfeiler–Leman and counting logic, semicontinuity of rank, and the Jacobson density (double commutant) theorem.
* The point of the theorem is that finite-field linear algebra, which does solve CFI instances, gains its power from kernels, images and solution cosets of intermediate linear systems, not from tests that demand a transporter unique up to scalars. Theorem 3.1 does not cover constructions that use kernels or images of intermediate maps; the expected limit there is rank logic and the invertible-map equivalences (Dawar–Holm; Lichter; Dawar–Grädel–Lichter).
* A test of this scalar-commutant type for tensors arising from graphs is proposed in the preprint *Invariants versus Canonical Forms* (Hexagon 2612.00981); the present theorem was motivated by it but is stated for general constructions of bounded width.
* Corollary 4.2 is a simple observation based on the standard automorphisms of CFI graphs.

## Open questions

* Extend Theorem 3.1 to constructions that may take kernels, images and preimages of subspaces over $\mathbb F_p$ (rank-logic definable constructions): does acceptance then imply identification by the invertible-map equivalence of bounded dimension?
* For which natural encodings of graphs as alternating matrix spaces or tensors (as in the reductions from graph isomorphism to tensor isomorphism) do average-case tensor isomorphism algorithms based on scalar commutants reject every encoded graph?

## References

* J.-Y. Cai, M. Fürer, N. Immerman, An optimal lower bound on the number of variables for graph identification, Combinatorica 12 (1992) 389–410.
* A. Dawar, E. Grädel, M. Lichter, Limitations of the invertible-map equivalences, Journal of Logic and Computation (2023).
* A. Dawar, B. Holm, Pebble games with algebraic rules, ICALP 2012.
* L. Hella, Logical hierarchies in PTIME, Information and Computation 129 (1996) 1–19.
* *Invariants versus Canonical Forms*, Hexagon 2612.00981.
* S. Lang, Algebra, revised 3rd ed., Springer 2002.
* M. Lichter, Separating rank logic from polynomial time, LICS 2021.
