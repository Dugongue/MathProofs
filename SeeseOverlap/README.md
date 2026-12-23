# Overlap decompositions and Seese's conjecture for edge-stable classes

**Result.** For classes excluding a fixed semi-induced half-graph, unbounded clique-width implies that ordinary vertex-set MSO transduces every finite simple graph. In particular decidability of the common MSO theory implies bounded clique-width on these classes. A semi-induced half-graph of order $n$ consists of two disjoint lists of $n$ distinct vertices each, with cross adjacency exactly $i\le j$ and no conditions within a list.

These are informal mathematical proofs, subject to independent review. The unrestricted conjecture remains open in this work. No priority claim is made.

## Proof order

1. [Sparse graphs and bounded point multiplicity](Foundations.md) records the grid, coloring and naming arguments used throughout.
2. [Exact traces](Trace.md) uses finite Ramsey theory and private points in a rectangular array to exclude dense graphs of pairs witnessed by fixed-size traces.
3. [Large sets with bounded pairwise intersections](Overlap.md) turns this into simultaneous vertex names. The proof counts on both sides before names exist.
4. [Majority words](Parity.md) gives the elimination procedure and a first sufficient hypothesis using local parity factorizations.
5. [Suppression by intersections](Controls.md) bounds the total number of corrections per row. This yields the decomposition into a residual and a bounded list of named incidences.
6. [The edge-stable theorem](Stable.md) supplies the same hierarchy directly from Littlestone dimension. No assumption on neighborhood counts, hereditary closure, hidden labels or bounded degree is needed.
7. [Stable relations together with orders](Transfer.md) treats structures recoverable from stable relations and partial orders with biclique-free cover graphs.

Two additional arguments describe [overlapping bicliques](Patterns.md) and [mixed majorities](Naming.md). The main theorem does not depend on either.

## Relation to the literature

[Courcelle and Oum](https://www.sciencedirect.com/science/article/pii/S0095895606000463) established the counting-logic version. [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) study ordinary MSO undecidability on hereditary classes. [Rankwidth meets stability](https://arxiv.org/abs/2007.07857) and [Dreier's parity decompositions](https://arxiv.org/abs/2104.10446) give structural context for the stable bounded-width side. [Dreier, Gajarský and Pilipczuk](https://arxiv.org/abs/2601.14906) study reversal to sparse classes. The present argument uses the inability to transduce all graphs to obtain names by exact traces, then uses those names to bound the number of corrections. It does not assume a linear trace count for the input. For a related use of hereditary Delaunay graph sparsity see [New Sufficient Conditions for Linear-Sized Epsilon-Nets and (p,2)-Theorems](https://arxiv.org/abs/2507.07269).
