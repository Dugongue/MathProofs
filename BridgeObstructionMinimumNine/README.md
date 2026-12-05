# The first larger face-minimal bridge obstruction has dimension nine

Assume ordinary delta-matroid exchange through Hamming distance three in both fibers. There is no face-minimal three-face bridge obstruction in dimension eight. There is one in dimension nine with 48 vertices in the smaller fiber. Thus nine is the first dimension greater than seven that supports a face-minimal obstruction. The nine-dimensional witness fails at the blue pair \(0,3\) and its verifier checks every proper coordinate face.

## Exact length-18 census

Every shortest cut path for an eight-dimensional face-minimal obstruction must use all eight axes. At length 18 the two difference axes have odd counts, the six others have positive even counts, and there are four extra occurrences above the minimum 14. The five distributions are listed below. Each normalized necessary direction sequence is either rejected by forced labels or passed to the exact SAT test. Exhaustive reruns left no undecided assignments.

| Extra occurrences | Necessary direction sequences | Surviving phase assignments |
|---|---:|---:|
| Four on one difference axis | 147,458 | 41,068 |
| Two on each difference axis | 2,500,813 | 1,689,819 |
| Two on a difference axis, two on an external axis | 10,068,378 | 5,755,042 |
| Four on one external axis | 18,748 | 2,604 |
| Two on each of two external axes | 2,284,335 | 1,490,945 |
| **Total** | **15,019,732** | **8,979,478** |

The mixed difference/external case was split at 3,895,675 output assignments. The resume skipped exactly that prefix and completed the remaining 1,859,367 assignments. [Length-18 derivation](Length18.md)

## Exclusion at all lengths

For a hypothetical obstruction, choose a shortest failed pair over both colors. Its path has at least 14 and at most 50 edges. The upper bound follows from the spectrum of the halved eight-cube and the spacing of four-step folds. [Shortest-path bound](PathBounds.md)

If the opposite phase is independent, filling its even holes preserves a global failure and cannot create a smaller failed proper face. The classified four- and seven-dimensional possibilities give this last assertion. The remaining one-parity formula is unsatisfiable by an exhaustive red-center path check and an independently replayed DRAT certificate. [Reduction](Reduction.md) · [One-parity certificate](OddProof.md)

If the opposite phase has an edge, then the radius-two neighborhood of that edge is disjoint from the component of the chosen failed pair. The four-coordinate core gives twelve required short-witness failures and constrains their distances. There are eight opposite-edge types. Two are excluded by graph separation, and the other six by independent DRAT checks. A separate exhaustive shortest-path program also eliminated all 64,360 surviving assignments in this case, including all allowable lengths through 50. [Mixed-phase certificate](MixedProof.md) · [Path replay](PathReplay.md)

The upper bound of nine is independently witnessed by the explicit 48-point coloring and the associated cut path. [Nine-dimensional verifier](NineWitnessSource.md)

[Replay instructions](Replay.md)
