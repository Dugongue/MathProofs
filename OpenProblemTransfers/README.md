# Open-problem transfers

This packet contains twelve numbered results in tropical algebra, temporal fair division, planar graph algorithms, one-dimensional rigidity and stellar inverse problems.

## Published questions with complete answers

- **Temporal fair division with identical days.** Exact temporal EFX for two days is guaranteed with two agents and can fail for every larger number. For every horizon $T\ge2$, there is an identical-days instance with $T+1$ agents that defeats both temporal EFX and temporal MMS at every buffer $r<T$. These answer the three corresponding open entries in Choi and Li's tables. [Proofs](Combinatorial.md)
- **Linear-time polychromatic coloring.** A simple embedded planar triangulation with $n\ge6$ admits an $O(n)$-time algorithm producing discrepancy strictly below $(5n-24)/7$. For $n\ge70$, the improvement is at least $2n/1757$. This answers the running-time question in §5 of Arevalo Loyola, Biniaz, Bose and Shermer. [Proof](Geometric.md#1-a-better-linear-time-discrepancy-bound-for-triangulations)

## Exact cases, a model correction and extensions

- **Tropical fewnomial testing.** Over rational inputs the exact number of probes for up to three terms is $2n+1$. This answers the three-term case in every dimension of Grigoriev and Podolskii's exact-size problem. The packet also strengthens both published general bounds in the applicable parameter ranges and constructs an explicit moment-curve upper-bound family. [Proofs](Tropical.md)
- **Stellar inverse problems.** At a finite harmonic cutoff, a single nonzero highest observable rotation harmonic determines inclination from two raw astrometric components. This gives a positive-surface counterexample to the inclination-invariant column spaces asserted by Taaki, Corrales and Hero. Further results recover the normalized-only signal generically, give the exact number of aligned inclinations for full-map recovery with standard weighting, and obtain photocentre moments from existing analytic flux operators. [Proofs](Measurement.md)
- **Global rigidity on a line.** With one cable and one strut on every edge, the exact generic fixed-placement extremum is $3n-6$ for even $n\ge6$ and $3n-7$ for odd $n\ge7$. The constructions give the same lower bounds for the unrestricted fixed-framework problem, separating fixed-framework and weakly globally rigid graph extrema. [Proof](Geometric.md#2-sharp-comparison-for-minimally-globally-rigid-tensegrities-on-a-line)
- **EF1 by exchanges.** The exact worst-case distance for $n$ equal-sized bundles of $s$ goods and common binary utilities is $\max_k k\lfloor(n-k)s/n\rfloor$. [Proof](Combinatorial.md#exact-worst-case-ef1-exchange-distance-for-identical-binary-utilities)

The main results are written mathematical proofs. [Core.lean](Core.lean) and [LeanAudit.json](LeanAudit.json) give an independent Lean 4.33.0 kernel and axiom audit of the opposing-axis lemma used in the tropical upper bound. Lean verification is limited to that lemma. General sparsity in the exact tropical testing problem and arbitrary mixed cable–strut fixed-framework extremality remain open.
