# Ternary-table canonization and ordinary AND rank

\(P\) versus \(NP\) and the unrestricted ordinary-rank conjecture remain open. This packet gives a complete classification for the fixed-table canonization question and new unconditional ordinary-rank results for explicit classes of projected quadratic presentations.

## One-row NAE and the ternary classification

- [All 256 ordered tables](TernaryCanonizationClassification.md) are classified for planar read-two explicit canonization. For 184 tables every fixed uniform family has a polynomial-time canonizer. For the other 72, a fixed planar uniform family has such a canonizer exactly when \(P=NP\). The one-row NAE change belongs to the latter class.
- [The two signed-cut exceptions for shortlex](ShortlexTwoComplementClasses.md) complete the planar shortlex classification. The NAE and signed-equality orbits add eight tables to the 72 hard ones. Thus 176 tables have unconditional polynomial-time shortlex canonization, while for each of the other 80 some fixed family has polynomial-time shortlex canonization exactly when \(P=NP\).
- [Without planarity](NonplanarTernaryOrbits.md), the same eight tables also become hard for arbitrary explicit canonization. The resulting split for arbitrary explicit representatives is 176 unconditional and 80 equivalent to \(P=NP\) on some fixed family.
- [Exact counting and sampling for the one-row NAE table](PlanarOneRowFiberCounting.md) gives one fixed planar read-two family with arbitrarily high polynomial girth and low cycle rank. Its explicit polynomial-time canonization is equivalent to \(P=NP\), exact same-length fiber counting is \(\#P\)-complete under one-query metric reductions, and approximate counting and almost-uniform sampling are each equivalent to \(NP=RP\). Queries in the counting reduction are actual members of the target fibers. A separate planar variant has \(\oplus P\)-complete same-length parity.
- [Exact counting for complement-invariant ternary tables](ComplementInvariantExactCounting.md) uses a Pfaffian cut coefficient. It is polynomial on planar incidence graphs, with fixed-parameter extensions in genus and for prescribed bits on a small cover by faces. The pinning result also gives exact uniform sampling.

## Ordinary rank of independent AND presentations

Write \(R\) for the ordinary generic polar rank, \(k\) for the number of independent effective compatibility equations after eliminating the common radical, and \(S\subseteq\mathbb F_2^n\) for the effective feasible set.

- [A density criterion for ordinary rank](FibreDivisibilityAndRank.md) proves \(R\ge2m\) whenever \(|S|/2^n<2^{1-k}\), with no auxiliary-variable bound. This includes every presentation with at most one independent compatibility equation, and every presentation with minimum compatibility polar rank at least \(2k\). The same note proves the bound when every compatibility equation is a product of an affine bit with one fixed affine selector or its complement.
- [High-rank compatibility spaces](HighRankCompatibilityAndRank.md) additionally give exact recovery of the quadratic vanishing space at minimum compatibility rank \(4k+2\), with a sharp threshold of six for a single equation. At rank \(4k+6\) the proof constructs affine-flat representatives of the visible point indicators, whose normals witness the ordinary-rank bound.
- [Support and low-rank compatibility](AndFiberDivisibility.md) prove \(R\ge2m\) for effective support at most \(2m+1\), except for a possible case with exactly two compatibility equations and a rank-four member. For four gates, every constant-binary-rank-six pencil of effective support at most ten is excluded, including the ten-dimensional exterior-power pencil.

The full results are written proofs. Separate Lean components verify the [AND encoding and parity stretch counts](FormalComponents.md) and [selected finite certificates for the ternary classification](FormalComponents.md). [Clay Mathematics Institute](https://www.claymath.org/millennium/p-vs-np/)
