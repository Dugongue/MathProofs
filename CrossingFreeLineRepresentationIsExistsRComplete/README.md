# Crossing-free line representations of hypergraphs are ∃ℝ-complete

Status: **written proof, not independently audited.** Full proofs in [Proof.md](Proof.md).

## Summary

Dobler, Kobourov, Mondal and Nöllenburg (arXiv 2411.13985, SOFSEM 2025; DMTCS 28(3) 2026) classify eight variants of representing a hypergraph by points and lines or segments. For crossing-free line representations (two hyperedge lines share a point exactly when the hyperedges intersect) their Table 2 has "?" in both the rank and the degree column, and the first problem of their §7 asks for the time complexity of this variant. We show it is ∃ℝ-complete. The reduction is short: projective duality turns a rank-3 simple matroid into a pairwise intersecting linear hypergraph, and for pairwise intersecting hypergraphs every line representation is automatically crossing-free. Hardness then comes from Kim–de Mesmay–Miltzow (arXiv 2301.03221: rank-3 matroid representability over ℝ is ∃ℝ-complete).

## Main results

**Theorem 1 (dual hypergraph).** Let M be a simple matroid of rank 3 on E. Let H_M be the hypergraph whose vertices are the lines of M (rank-2 flats, including 2-point lines) and whose hyperedges are the sets e* = {lines of M through e}, e ∈ E. Then H_M is linear and pairwise intersecting, its hyperedges are distinct, and for every infinite field K the following are equivalent:
1. M is representable over K;
2. H_M has a line representation in K²;
3. H_M has a crossing-free line representation in K².

**Theorem 2 (answer to the §7 question of DKMN).** Deciding whether a hypergraph has a crossing-free line representation in ℝ² is ∃ℝ-complete. Hardness holds already for linear, pairwise intersecting hypergraphs.

**Corollary 3.** Line representability (DKMN Problem 1, lines, strict or not) stays ∃ℝ-hard on pairwise intersecting linear hypergraphs, where the crossing-free and the ordinary variants coincide.

**Proposition 4 (structure of the general instance).** If H has a crossing-free line representation, then disjointness of hyperedges is an equivalence relation on hyperedges (the parallel classes). Given that, H is crossing-free representable over K iff a projective configuration obtained by adding one line at infinity and one point per parallel class is faithfully realisable over K. So the problem is a matroid-representability problem in dual form, with a polynomial-time combinatorial precheck.

**Remark 5 (ℚ).** Over K = ℚ, Theorem 1 makes crossing-free line representability equivalent to rank-3 matroid representability over ℚ. That problem is equivalent to Hilbert's tenth problem over ℚ (Sturmfels 1987, via von Staudt coordinatisation; used as a named input, not re-read here), and that problem is undecidable because ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130). So rational crossing-free line representability is undecidable.

## Results table

| Statement | Status |
|---|---|
| Thm 1: M representable over K ⟺ H_M has a (crossing-free) line representation over K, K infinite | PROVED |
| Thm 2: crossing-free line representability over ℝ is ∃ℝ-complete | PROVED (hardness via Kim–de Mesmay–Miltzow, opened) |
| Cor 3: line representability ∃ℝ-hard on pairwise intersecting linear hypergraphs | PROVED |
| Prop 4: general instances reduce to a dual matroid problem after a polynomial-time precheck | PROVED |
| Remark 5: rational version undecidable | PROVED modulo the named input Sturmfels 1987 (ℚ-representability of matroids ≡ H10(ℚ)) |
| Bounded degree: crossing-free line representability with maximum vertex degree d | OPEN (see below) |

## Relation to the literature

- DKMN §7, first open problem: "What is the time complexity of deciding whether a hypergraph has a crossing-free line representation?" Answered: ∃ℝ-complete.
- DKMN Thm 5 and Cor 6 give ∃ℝ-hardness for (non-crossing-free) line representations, of rank 3 or of maximum degree 3. Their instances are not pairwise intersecting, so the crossing-free variant did not follow.
- Kim, de Mesmay, Miltzow (arXiv 2301.03221; DMTCS 26(2) 2024): rank-3 matroid representability is ∃ℝ-complete. This is the only hardness input.

## Open questions

1. Bounded degree. In H_M the degree of a vertex is the size of the corresponding line of M. So crossing-free representability with maximum degree d is ∃ℝ-hard as soon as representability of rank-3 matroids whose lines have at most d points is. Is that so for d = 3, i.e. for full rank-3 matroids all of whose non-trivial lines are triples? Bounding the rank as well is pointless in the pairwise intersecting case: there a hypergraph with n hyperedges and maximum degree d has rank at least (n − 1)/(d − 1).
2. The crossing-free segment versions (DKMN Table 2) with small rank and degree.

## Credits

A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg (the question and the problem variants); E. J. Kim, A. de Mesmay, T. Miltzow (rank-3 matroid representability is ∃ℝ-complete); B. Sturmfels (matroid representability over ℚ and Hilbert's tenth problem); A. Bhargava, A. Burungale (ℤ is Diophantine in ℚ).
