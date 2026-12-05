# Status of dimension eight

The explicitly verified nine-dimensional example is the first face-minimal bridge obstruction above seven. This note records the separate path-length census in dimension eight. The all-length exclusion uses the independent-phase and opposite-edge reductions in DimensionEightClosure.md.

## Unrestricted coloring with a shortest cut path of length 14 or 16

Normalize a bad pair to $0,3$ in phase one. In a face-minimal eight-cube, every connecting path between these two rows uses all eight axes. The two differing axes occur an odd number of times and each other axis an even positive number of times. Thus a shortest path has length at least 14. At equality the counts are one, one, and two for each remaining axis.

Enumerate all direction sequences with these counts up to separate permutations of the difference axes and the other axes. A shortest path has no repeated row or Hamming-one chord. If two path vertices at Hamming distance two are separated by more than four steps on the path, their subpath must use all eight axes. Otherwise they are connected inside a proper face, where the bridge gives a cut path of at most four edges.

For each such sequence, force its rows into phase one. A subpath of length at least four between rows at Hamming distance two forces both intermediate square corners into phase zero, else the square shortens the path. Each such hole is isolated in phase zero by the active-axis lemma. In the case of a separation of at least six path steps, forbid a common phase-one helper and propagate more isolated holes. If a forced phase-one path connects $0,3$ in any proper facet, discard the phase assignment. This generates 29,895 distinct forced assignments after deduplication from 44,740 direction sequences, with the endpoint directions and hole checks applied.

For each remaining assignment, solve paired distance-three exchange, all four-face bridge clauses, and the six separator constraints for the facets containing the bad pair. If a candidate model has a failed bridge in a seven-dimensional facet, add a sound clause that forces one phase change on its exhibited cut path or a short bridge for that pair in the same facet. All 29,895 assignments were rejected, with 20 connected models refined by explicit proper-face failures and no undecided assignments.

The same exhaustive procedure covers length 16. The added two occurrences must be on either a difference axis or an external axis. The former case has 595,002 canonical sequences and 444,322 candidates after propagation; the latter has 447,263 canonical sequences and 299,044 candidates after propagation. Every candidate was rejected, with 9 and 11 verified proper-face refinements respectively and no conflict-budget exits. Thus a face-minimal eight-dimensional obstruction, if one exists, requires at least 18 cut edges in a shortest path for any failed pair.

At length 18 all five cases were exhausted. For the extra occurrences on one difference axis, on both difference axes, on a difference and an external axis, on one external axis, or on two external axes, the surviving assignment counts were 41,068, 1,689,819, 5,755,042, 2,604, and 1,490,945 respectively. All 8,979,478 assignments were rejected without a budget exit in the completed runs. The mixed distribution with one difference and one external axis was streamed in two exact intervals. The first had 3,895,675 surviving assignments and the second skipped precisely that many and covered the remaining 1,859,367. The cutoff at length 18 is separate evidence from the all-length proof.

## One-parity support

The one-parity subclass also has an independent complete proof. A shortest red-center path has at most 20 red edges. Exact forced-label geometry over that range gives 932 potential red-center paths, all rejected by a DRAT-certified SAT formula. The all-length proof for arbitrary colorings combines that result with the independent-hole projection and the opposite-edge certificates.
