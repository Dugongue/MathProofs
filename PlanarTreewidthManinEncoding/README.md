# The planar-treewidth speed-up does not reach the box-encoding graphs

**Status: written assessment with proofs; not independently audited.**

Hexagon 2612.00702 computes planar treewidth in $2^{O(\sqrt n\log\log n)}$ via a
polynomial bound on signature chains from corridors. Does it sharpen the
bounded-pathwidth compiler form of the box reductions, or the treewidth of the box
encoding graphs? No, on both sides, and this package proves why — a negative
crossover recorded as ammunition.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1 | The compiler chain-form graph has pathwidth $O(1)$ by construction: treewidth is known a priori, DP tables are $O(1)$, and the signature-chain bound is already constant — the planar refinement changes nothing | PROVED |
| Prop 2 | The hardness encoding graph (from arbitrary/expander 3-CNF) is non-planar with treewidth $\Theta(n)$, so the planar PMC enumeration and its bound do not apply | PROVED |
| §4 | Verdict: the box reductions sit at the two extremes the planar result does not address; the improved signature-chain bound (planarity-specific) sharpens neither | PROVED |

## Known versus new

* KNOWN: expander 3-CNFs of treewidth $\Theta(n)$; planar graphs have treewidth
  $O(\sqrt n)$; the Bodlaender–Kloks typical-sequence DP; the compiler's
  bounded-pathwidth chain form (ours, cited not re-proved).
* NEW: the explicit two-sided placement of the box reductions relative to the planar
  treewidth algorithm, and the proof that it gives no handle on either side.

## Open questions

1. Does a **planar** NP-hard box family exist (planar encoding graph of treewidth
   $\Theta(\sqrt n)$)? Known box hardness constructions are intrinsically non-planar;
   planar/bounded-genus cases of the underlying geometry tend to collapse the hardness.
2. Is there any box sub-family whose witness-size bound is actually governed by a
   typical-sequence chain length (rather than by the chain's block count), where a
   sharper chain bound would help?

## Credits

Hexagon 2612.00702 (planar treewidth in $2^{O(\sqrt n\log\log n)}$; AI-produced,
unaudited) for the result assessed. Bodlaender–Kloks (typical sequences). The box
compiler form and encoding graphs, and the assessment, are ours.

Files: [Proof.md](Proof.md).
