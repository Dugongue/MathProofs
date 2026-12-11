# Pure pairs are equivalent to the log-rank conjecture

Status: written proof, not independently audited.

## Summary

Large pure pairs in low-rank graphs are not just a consequence of the log-rank conjecture; they are equivalent to it. If every graph whose adjacency matrix has rank ≤ r contains a pure pair with both sides at least δn, then every such graph has an independent set of size δ^{2⌈log₂(r+1)⌉} n. By a greedy colouring on the twin-reduced graph (≤ 2^r vertices), this gives χ ≤ r ln 2 · δ^{−2⌈log₂(r+1)⌉} + 1. The engine is a splitting law: rank is additive over anticomplete pairs, clique number is additive over complete pairs, and each pure pair halves one of the two. This answers the open question left by RankBoundsTransferToColouringAndPurePairs (a8cb7ef). A companion observation, crossing Hexagon 2612.01265, shows that every eigenvalue lower bound for χ (Hoffman, Ando–Lin, inertial) is capped at the rank in this regime, so pure pairs, not spectra, are the certificate that tracks χ.

## The law

**Additive-potential splitting law.** Let a hereditary class carry two potentials, f additive over anticomplete unions and g additive over complete joins, with f = 0 or g ≤ 1 forcing the graph to be edgeless. If every member has a pure pair with sides ≥ δn, then every member has α ≥ δ^{ℓ(f)+ℓ(g)} n, where ℓ(x) = ⌈log₂(x+1)⌉. For graphs of adjacency rank ≤ r, take f = rank and g = ω ≤ r. This gives:

  PP(r, δ) ⇒ α ≥ δ^{2ℓ(r)} n ⇒ χ ≤ ⌊r ln 2 · δ^{−2ℓ(r)}⌋ + 1, and χ ≤ X ⇒ PP(r, 1/(4X)).

Hence log-rank (log χ ≤ polylog rank) ⇔ pure pairs of size n · 2^{−polylog rank}. Exponent c gives exponent c in one direction and at most c + 1 in the other.

## Instance table

| Previously separate result | How it is an instance |
|---|---|
| Lovász–Saks (1988): log-rank for matrices ⇔ log χ(G) ≤ polylog rk(A_G) | the χ endpoint of the chain (b) ⇔ (c) ⇔ (a) |
| Nisan–Wigderson (1995): log-rank ⇔ large monochromatic rectangles | bipartite form: pure pairs across a fixed bipartition are rectangles; Corollary 4 is the symmetric, non-bipartite analogue |
| Lovász (1975) greedy cover χ ≤ (1 + ln α-ratio) χ_f; Beniamini–Linial–Shraibman (2024) Claim 3.2 with the Kotlov–Lovász rank form | Theorem 2, leg (c) ⇒ (a) |
| Alon–Pach–Pinchasi–Radoičić–Sharir, Fox–Pach: strong Erdős–Hajnal (linear pure pairs) ⇒ polynomial homogeneous sets | Theorem 1 with no additive potential gives only this; the potentials upgrade polynomial to linear with loss δ^{O(log r)} |
| Pure-pair law of a8cb7ef (protocols ⇒ pure pairs n · 2^{−D−2}) | direction (a) ⇒ (b); Theorem 3(ii) gives it directly from χ |
| Hoffman, Ando–Lin and inertial chromatic bounds; Cvetković inertia bound (Hexagon 2612.01265) | Theorem 7: all are ≤ 1 + n₋ ≤ rank on graphs with an edge |

## New proved cases

1. **(Answers the round-1 open question.)** Polylog pure pairs ⇒ log-rank. Precisely: if every graph of rank r has a pure pair of sides n · 2^{−K log^{c} r}, then log₂ χ(G) = O(log^{c+1} rk G) for all graphs, and hence the log-rank conjecture holds (Lovász–Saks).
2. Linear independent sets from pure pairs in the rank-≤ r class: α ≥ δ^{2⌈log₂(r+1)⌉} n (Theorem 1). This is a linear Erdős–Hajnal upgrade that fails for general hereditary classes.
3. With the main theorem of Hexagon 2612.01226 as a named input: pure pairs of size n · 2^{−O(r^{1/3} log⁷ r)}. Conversely, any future pure-pair bound 2^{−φ(r)} gives log χ ≤ 2⌈log₂(r+1)⌉ φ(r) + O(log r).
4. Spectral cap (Theorem 7): on rank-r graphs no Hoffman, Ando–Lin or inertial certificate exceeds r, whereas χ can exceed r (Alon–Seymour) and be superpolynomial in r (Nisan–Wigderson).

## Results

| Statement | Status |
|---|---|
| Splitting lemma, Theorem 1: PP(r, δ) ⇒ α ≥ δ^{ℓ(rk)+ℓ(ω)} n | PROVED |
| Greedy bound, Theorem 2: χ ≤ ⌊r ln 2/β⌋ + 1 | PROVED (known in spirit: Lovász; Beniamini–Linial–Shraibman) |
| Equivalence, Theorem 3 / Corollary 4: log-rank ⇔ polylog pure pairs, exponent loss ≤ 1 | PROVED |
| Cube-root pure pairs | PROVED from the named input 2612.01226 |
| Spectral cap, Theorem 7 | PROVED (elementary) |
| Direct reduction to Nisan–Wigderson through bipartite doubling or the Lovász–Saks 1-entry graph | KILLED: twin classes and the bipartite sides always carry trivial pure pairs; the Lovász–Saks graph route needs recursion depth equal to the fooling-set number, which is poly(r) |
| α-form (c) ⇔ log-rank on its own | KILLED as new: implicit in Beniamini–Linial–Shraibman Claim 3.2; kept only as a link in the chain |

Score: 6/10. Breadth: one of the standing reformulation problems for the log-rank conjecture (a famous open problem) becomes a pure Ramsey statement, a strong Erdős–Hajnal property for the hereditary class of bounded-rank graphs. Combinatorialists working on pure pairs and communication-complexity theorists working on rectangles would both cite it. The proof is short, and the depth of any quantitative improvement still lies in the rank-to-protocol bounds.

## Open questions

- Remove the extra log r: does PP(r, 2^{−φ}) give log χ ≤ O(φ(r)) rather than O(φ(r) log r)?
- Does the splitting law apply to F₂-rank, sign-rank or minrank? For sign-rank the anticomplete additivity fails, and there it is unknown which potential replaces it.
- Is there a pure-pair analogue of the Gavinsky–Lovett "almost monochromatic ⇒ monochromatic" lemma? That would turn one-sided density statements into pure pairs.
- Rank-Ramsey (Beniamini–Linial–Shraibman): does Theorem 1, applied to complements, give new lower bounds for their function ν_d(n)?

## Credits

- Hexagon 2612.01226, Z. Song and X. Zhang, "Communication is Bounded by Cubic Root of Rank" (main theorem used as a named input for case 3).
- Hexagon 2612.01265, Q. Peng and P. Wu, "Tight inertia bounds for downsets and a separation from the weighted Hoffman bound" (the inertia-bound setting crossed in Section 5).
- Builds on RankBoundsTransferToColouringAndPurePairs (a8cb7ef).
- L. Lovász, M. Saks; N. Nisan, A. Wigderson; A. Kotlov, L. Lovász; G. Beniamini, N. Linial, A. Shraibman; N. Alon, J. Pach, R. Pinchasi, R. Radoičić, M. Sharir; J. Fox, J. Pach; N. Alon, P. Seymour; A. J. Hoffman; T. Ando, M. Lin; D. Cvetković; B. Sudakov, I. Tomon; D. Gavinsky, S. Lovett.
