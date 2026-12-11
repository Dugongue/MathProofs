# Pure pairs track colouring for rank over every field, but not for sign-rank or minrank

Status: written proof, not independently audited.

## Summary

This package sharpens PurePairsAreEquivalentToLogRank (6d018c1) in three ways and finds where it stops.

First, adjacency rank is additive over complete pairs as well as anticomplete ones, up to +2. That removes the clique-number potential. It also turns the recursion into a Nisan–Wigderson-type sum: if every rank-s graph has a pure pair with sides 2^{−φ(s)} n, then log₂ χ ≤ Σ_i φ(r/2^i + 2) + log₂ r + 4. So the extra log r factor disappears at every polynomial rate.

Second, there is a self-contained cleanup lemma in the style of Gavinsky–Lovett. A pair with edge density ≤ 1/(4(r+1)), or ≥ 1 − 1/(4(r+1)), contains a pure pair on half of each side.

Third, the whole argument uses only five facts, and all five hold for rank over every field. Two axioms, splitting and the twin bound, therefore capture the equivalence. Over F₂ the equivalence holds but both sides are exponential (Lindsey-type inner-product graph). For sign-rank and minrank the equivalence fails, and a single classical object separates both. The shift graph has sign-rank ≤ 10, its complement has real minrank ≤ 4, every induced subgraph of either has a pure pair with sides ≥ n/24, and yet χ (respectively the clique cover number) equals ⌈log₂ n⌉, which is unbounded.

## The law

**Splitting–twin law.** Let μ be a graph parameter that is monotone under induced subgraphs and satisfies two axioms:
- (S) splitting: μ(G[A]) + μ(G[B]) ≤ μ(G) + c for every pure pair (A, B);
- (T) twin bound: graphs with μ ≤ s have at most 2^{Ks} twin classes.

Then pure pairs and colourings of the class {μ ≤ r} have the same rate up to the Nisan–Wigderson sum:

  log₂ χ ≤ Σ_{i<k} φ(r_i) + log₂(Kr) + O(1), where r_{i+1} = ⌊(r_i + c)/2⌋,  and  χ ≤ X ⇒ pure pairs of sides n/(4X).

Rank over any field F satisfies (S) with c = 2 and (T) with K = 1. Sign-rank and minrank violate (T), and for both of them the equivalence itself fails.

## Instance table

| Previously separate result | How it is an instance |
|---|---|
| Lovász–Saks (1988): log-rank ⇔ log χ ≤ polylog rank | the χ endpoint over F = ℝ |
| Nisan–Wigderson (1995): rectangles of size 2^{−c(r)} give D ≤ O(log² r + Σ c(r/2^i)) | Theorem A is the symmetric graph analogue of this same sum |
| Gavinsky–Lovett (2014): almost-monochromatic rectangles clean up to monochromatic ones at density O(1/r) | Lemma C is the pure-pair version, with a self-contained proof over any field |
| Lindsey's lemma / inner-product graphs: log-rank fails over F₂ | Proposition D: the law holds over F₂, with δ* = 2^{−Θ(r)} and log χ* = Θ(r) |
| Erdős–Hajnal (1968): χ(shift graph S_n) = ⌈log₂ n⌉ | Theorem E: S_n is the separator for sign-rank (≤ 10) and, by complementation, for minrank (≤ 4) |
| Haemers (1979): α ≤ minrk ≤ clique cover | explains why clique cover is the right colouring target for minrank, and why it still fails |
| PurePairsAreEquivalentToLogRank (6d018c1) | the case F = ℝ, with the ω potential and the extra log r removed |

## New proved cases

1. **(Round-2 open question 1.)** The extra log r is removed for every polynomial rate. If φ(x)/x^a is nondecreasing for some a > 0, then PP with 2^{−φ} gives log₂ χ ≤ (1 + 1/(1 − 2^{−a})) φ(r) + log₂ r + 4. At polylog rates the remaining factor is exactly the Nisan–Wigderson log r.
2. **(Round-2 open question 3.)** A cleanup lemma for pure pairs at density threshold 1/(4(r+1)). Hence log-rank ⇔ large almost-pure pairs.
3. **(Round-2 open question 2.)**
   - Field ranks: the equivalence holds over every field. Over F₂ both sides are exponential, so the F₂ pure-pair rate is 2^{−Θ(r)}.
   - Sign-rank: the equivalence fails. The shift-graph class has sign-rank ≤ 10 and pure pairs at n/24, yet χ is unbounded.
   - Minrank: the equivalence fails. The complements of shift graphs have real minrank ≤ 4 and pure pairs at n/24, yet clique cover is unbounded and χ ≥ n/2.
4. Combined with the main theorem of Hexagon 2612.01226 as a named input: pure pairs of sides n · 2^{−O(r^{1/3} log⁷ r)} in rank-r graphs. By item 1, any further polynomial improvement on either side transfers to the other with only a constant factor lost.

## Results

| Statement | Status |
|---|---|
| Lemma 1: rk A + rk B ≤ rk G + 2 for complete pairs, over any field | PROVED |
| Theorem A (sum form): PP ⇒ α ≥ n · (1/8) Π δ(r_i) ⇒ χ bound; no clique-number potential needed | PROVED |
| Corollary B: no log loss at polynomial rates | PROVED |
| Lemma C (cleanup at density 1/(4(r+1))) | PROVED |
| Proposition D: the law over every field; over F₂, δ* ∈ [2^{−r−2}, 2^{1−r/2}] and log₂ χ* ∈ [r/2 − 1, r] | PROVED |
| Theorem E: shift graphs have sign-rank ≤ 10 and hereditary pure pairs at n/24, so the sign-rank equivalence fails | PROVED |
| Theorem F: complements of shift graphs have real minrank ≤ 4 and hereditary pure pairs at n/24, so the minrank equivalence fails | PROVED |
| Removing the log r at polylog rates | OPEN; this is equivalent in shape to the same open step in Nisan–Wigderson |
| A law joining Fuglede in F₁₇³ (2612.01266), rank-five pure O-sequences (2612.01255) or Reed counterexamples (2612.01193) with pure pairs | KILLED as forced: the only links found were relabellings (spectral sets as cliques in Cayley graphs of Fourier zero sets), which fail the not-a-renaming test |

Score: 6/10. Breadth: the equivalence between pure pairs and log-rank now has a quantitative form matching Nisan–Wigderson, and an exact scope. It is a rank-over-a-field phenomenon, and the shift graph shows that it fails for sign-rank (unbounded-error communication, real algebraic geometry) and for minrank (index coding, Shannon capacity). This would be cited in communication complexity, Erdős–Hajnal theory and information theory.

## Open questions

- Polylog rates: does PP with 2^{−log^c r} give log χ = O(log^c r)? The same question for rectangles is open.
- Log-rank over F_p for odd p. The law holds there. Is either side polylogarithmic?
- Sign-rank: is χ ≤ O_d(log n) for every graph of sign-rank d whose induced subgraphs all have linear independent sets? The shift graph shows that log n is attained.
- Minrank: is there a weaker colouring target, such as fractional clique cover, for which the equivalence survives?

## Credits

- Hexagon 2612.01226, Z. Song and X. Zhang, "Communication is Bounded by Cubic Root of Rank" (named input for item 4).
- Hexagon 2612.01266, Q. Peng and P. Wu (Fuglede in F₁₇³); Hexagon 2612.01255, Q. Peng and P. Wu (pure O-sequences, rank five); Hexagon 2612.01193, Q. Peng and P. Wu (Reed's conjecture): examined, no law.
- Builds on PurePairsAreEquivalentToLogRank (6d018c1) and RankBoundsTransferToColouringAndPurePairs (a8cb7ef).
- L. Lovász, M. Saks; N. Nisan, A. Wigderson; D. Gavinsky, S. Lovett; P. Erdős, A. Hajnal; W. Haemers; J. H. Lindsey; B. Sudakov, I. Tomon; N. Alon, J. Pach, R. Pinchasi, R. Radoičić, M. Sharir.
