# The concurrence wall at point-degree 3: audit of the degree-four input, and prior art

Status: **written proof, not independently audited.** This is a repair and repositioning note. Full proofs in [Proof.md](Proof.md).

## Summary

Our packages BoundedDegreeConcurrenceUniversality (BDCU) and DesarguesForcingAndTheConcurrenceWallAtThree (9365f5c) state that realisability of point–line schemes over an infinite field K is linear-time at point-degree ≤ 2 and equivalent to Th_∃⁰(K) at point-degree 3, with lines of at most 8 (later 7) points. The hardness at degree 3 was proved by Desargues forcing from the degree-four construction of BDCU, whose completeness had not been audited. This note does two things.

1. **Audit.** The BDCU degree-four theorem is correct. We supply the genericity checks that BDCU asserted without proof (the internal non-incidences of a relay, and a proof that the second relay centre sweeps a dense set), and a polynomial-size version of the value program. With this, the Desargues-wall proof no longer has an unaudited input.
2. **Prior art.** The literature check of BDCU ("no bounded-point-degree universality theorem") missed two papers:
   - Dobler, Kobourov, Mondal, Nöllenburg, *Representing hypergraphs by point-line incidences* (arXiv 2411.13985, Nov 2024; SOFSEM 2025; DMTCS 2026). Corollary 6: line representability of hypergraphs of maximum degree 3 is ∃ℝ-hard. Observation 7: every linear hypergraph of maximum degree 2 has a line representation. Their representations are exactly our faithful realisations. So the wall at point-degree 3, over ℝ, is theirs, proved by Pappus forcing, the same mechanism as our Desargues forcing.
   - Roy, *Sparse point-line incidence systems* (arXiv 2612.08355, 4 Dec 2026). Theorem 1: a linear-time transformation from signed collinearity to systems in which every line has exactly 3 points and every point lies on exactly 5 lines, realisability-preserving over every infinite field, including characteristic 2. Dualising gives point-degree exactly 3 with lines of exactly 5 points, which is stronger than our bound 7 and predates our 9365f5c.

So entry #11 of our ranking should be credited to these papers. What remains ours is small: the explicit Th_∃⁰(K) formulation, an alternative (Desargues) gadget with a kernel-checked forcing lemma, and the field-by-field corollaries.

## Results table

| Statement | Status |
|---|---|
| BDCU Thm 1 (point-degree ≤ 4, lines ≤ 5, realisable over infinite K ⟺ F solvable in K) | PROVED; audit complete, gaps filled in §2–3 of Proof.md |
| Polynomial-size version (BDCU expanded f(a − b) and repeated additions, both exponential) | PROVED: flatten to x + y = z, xy = z, x = 1 first (§4) |
| Point-degree 3 is ∃ℝ-hard over ℝ | KILLED as new: Dobler–Kobourov–Mondal–Nöllenburg 2024, Cor 6 |
| Point-degree ≤ 2 is trivial for linear schemes | KILLED as new: DKMN Obs 7 (and our 3efa3e5) |
| Point-degree exactly 3 with bounded line size, every infinite field | KILLED as new: dual of Roy 2612.08355 Thm 1, line size 5 (ours 7) |
| Capacity bound: with 3-point lines and point-degree ≤ 4, a pencil port carries at most two direct cross-ratio links (§6) | PROVED; a no-go for cross-ratio transport only, not for the realisability question |
| Roy's question: triple lines and maximum degree 3 or 4, ∃ℝ-hard? | OPEN |

## Main statements

**Theorem A (BDCU, audited).** For every finite F ⊂ ℤ[x_1..x_n] one computes in polynomial time a line-scheme S_F, every point on ≤ 4 lines and every line with ≤ 5 points, such that for every infinite field K: S_F is faithfully realisable over K ⟺ F has a zero in K^n.

**Corollary B.** The reduction 9365f5c Theorem A (all lines of 3 points, point-degree ≤ 8; ≤ 7 after the later improvement) and its dual (point-degree exactly 3) hold with no unaudited input beyond the written proofs of BDCU and 9365f5c.

**Proposition C (capacity).** In a scheme whose lines all have 3 points and whose points have degree ≤ 4, call a point with 4 lines a *pencil port*. A *direct link* between pencil ports Z, Z′ consists of a common line ZZ′ and three declared points R_k = ℓ_k ∩ ℓ′_k on a declared line. It forces equal cross-ratios up to an anharmonic twist. Each direct link uses one of the two free places on every line through Z, so a pencil port has at most two direct links. The multiplication identity of BDCU needs five concurrent lines, i.e. degree 5. Hence transport-and-multiply calculi (BDCU, 9365f5c) cannot reach Roy's open case; any construction there needs closure-theorem gadgets.

## Open questions

1. (Roy 2612.08355 §17.) "Whether simultaneous triple size and maximum degree three or four permit ∃ℝ-hardness remains unresolved." Dually: point-degree 3 with lines of at most 4 points.
2. The scheme-universality threshold for triple systems, which Roy places in {4, 5}.

## Credits

A. Dobler, S. Kobourov, D. Mondal, M. Nöllenburg; B. Roy; E. J. Kim, A. de Mesmay, T. Miltzow; von Staudt; Mnëv; Sturmfels; the source packages BoundedDegreeConcurrenceUniversality and DesarguesForcingAndTheConcurrenceWallAtThree (9365f5c) and DesarguesForcingKernelChecked.
