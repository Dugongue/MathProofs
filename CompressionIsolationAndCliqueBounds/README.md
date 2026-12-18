# Compression, isolation and CLIQUE bounds: extending seven AI-written complexity papers

**Status.** Written proofs, informal, for review. Not independently audited. Every finite numeric claim was checked by exhaustive or exact-integer C++ enumeration (no mismatch); two tensor bounds at n = 6, 7 rest on floating point with wide margins. No literature search beyond the papers named.

**What this is.** About 27 new results that extend seven papers posted on 2026-12-17 by Max Kanat-Alexander, written by an AI (GPT-6, "Astra") under his direction and, as he says, not all checked by him: https://mkanat.github.io/axioms/complexity/ . The papers are on optimal graph codes, membership comparability of SAT, satisfiability-preserving compression of 3-CNF and CLIQUE, a 2/3 exponent for monotone CLIQUE, negation counts for CLIQUE, and witness isolation. The extensions combine them with our own work on tensor isomorphism, exact query complexity over F_2 ([ExactQueryComplexity](../ExactQueryComplexity/), [ExactQueryComplexityII](../ExactQueryComplexityII/)) and quadratic forms.

Each file also audits the source steps it relies on. **No error was found in any of the seven papers** in the parts checked (listed in each file); a few minor imprecisions are noted.

Results cited as given: ETH is false (OpenAI, 2026-10-25: deterministic #k-SAT in 2^{O_k(n log log n / √log n)}); recent approximate-colouring hardness preprints.

## Files

| File | Contents | Results |
|---|---|---|
| [OptimalCodesUpToSymmetry.md](OptimalCodesUpToSymmetry.md) | whole-bit-optimal codes for tensors, algebras and matrix tuples under GL actions; exact graph thresholds; canonisation barrier; colourability compression; other S_n structures | 8 |
| [ComparabilityThresholdsAndIsolation.md](ComparabilityThresholdsAndIsolation.md) | unknown-subspace and unknown-variety reductions; sequential comparability at polynomial arity; concept classes of polynomial threshold dimension; exact threshold of the tag-hybrid isolation method | 7 |
| [SatisfiabilityPreservingCompression.md](SatisfiabilityPreservingCompression.md) | a cubic lower bound for compressing quadratic F_2 systems; bilinear systems are incompressible; k-colouring constants; variety counts; what ETH-false changes | 6 |
| [MonotoneAndNegationBounds.md](MonotoneAndNegationBounds.md) | r-uniform hypergraph CLIQUE; negation counts for F_2 singularity, rank ≤ 1 and even perfect matchings; monotone arithmetic and (min,+) bounds for the Harnik–Raz polynomial; evasiveness of linear codes | 6 |

## Selected results

| Result | File |
|---|---|
| **Tensors up to symmetry.** n×n×n binary tensors up to GL_n(F_2)³ carry exactly n³ − 3n² + 5 message bits and need exactly n³ − 3n² + 6 storage bits, for every n ≥ 4 (fails for n ≤ 3). n-dimensional F_2-algebras: n³ − n² + 1 and + 2 for every n ≥ 2. K-tuples of n×n matrices under simultaneous conjugation (K ≥ 3): (K−1)n² + 1 and + 2. Unlike graphs, no number-theoretic proviso. | Codes |
| A polynomial-time tensor code of exactly optimal length would canonise a constant fraction of all tensors (about 45.9% from storage, 77.1% from messages). One extra storage bit removes the barrier. | Codes |
| The graph limits (b, b+1) hold for every 10 ≤ n ≤ 10^6 (the paper's 28 is a method cutoff) and fail for every n ≤ 9. In general they hold iff frac(log₂ n!) > log₂(1 + δ_n), δ_n ≈ n²2^{1−n}. The general message limit for a group G is ⌊log₂(2^M/|G|)⌋, which corrects the formula when |G| is a power of two. | Codes |
| **Unknown subspaces.** If SAT reduces to membership of f(φ) in one unknown subspace per length, over any field, then P = NP. The same for varieties of fixed degree, single zero/nonzero tests, and determinantal sets of fixed rank, where our exact F_2-degree of [rank ≤ r] shows the zero-set route is the only polynomial one. | Comparability |
| SAT is sequentially comparable at any polynomial arity iff P = NP (the paper needs O(log n) arity). One unknown concept per length from a class of polynomial threshold dimension or Littlestone dimension O(log n) also gives P = NP. | Comparability |
| The tag-hybrid isolation method has exact threshold 2/(d+1); an input-ignoring filter attains it, so the method never uses a guarantee of 2/n or less. The best input-ignoring isolation lies between (1 − 1/ln N)/(ln N + ln ln N) and 1/(ln N − 1/e), about 1.4427/n. | Comparability |
| **Quadratic systems.** A deterministic satisfiability-preserving compressor for degree-d F_2 systems needs ≥ (c_d − o(1))·n^{d+1} bits on some unsatisfiable instance, c_d = d^d/((d+1)^{d+1} d!), so 2n³/27 for MQ, unless NP ⊆ coNP. The first case in this framework above one bit per possible constraint. | Compression |
| Bilinear systems: with a small control part the map is injective on the whole tensor space, so not one bit can be saved; optimum tM² + O(M log M). | Compression |
| k-colouring compresses to (1 − 1/k + o(1))·C(v,2) bits unconditionally and needs (1/32)·C(v,2) for every k ≥ 3, and (1 − 1/(k−4))·C(v,2) for k ≥ 6, unless NP ⊆ coNP. (This supersedes the weaker colourability bound in the Codes file.) | Compression |
| **Hypergraph CLIQUE.** Splitting each symbol over r vertices gives monotone size 2^{Ω(n^{r/(r+1)}/log n)} for r-uniform half-clique (r = 2 is the 2/3 exponent), and at polynomial size log N − O(log log N) NOT gates, within O(log log N) of Fischer's upper bound. r/(r+1) is optimal for the method. | Monotone |
| Singularity of n×n matrices over F_2 needs L − 2 or L − 1 NOT gates at any circuit size, L = ⌈log₂(n²+1)⌉. "Even number of perfect matchings", a property in P, needs log N − 2 − o(1) at any size. Rank ≤ 1 over F_2: exactly ⌈log₂(m+n−2)⌉. | Monotone |
| Monotone arithmetic and (min,+) circuits for the Harnik–Raz (Reed–Solomon) polynomial need Q^D gates. Every linear-code membership function with surjective coordinate projections is evasive. | Monotone |

## Open

Polynomial-time tensor codes within O(n) bits of optimal; pairs of matrices under conjugation for general n; whether n = 10 is the last graph exception; a deterministic O(n³) compressor for MQ and the 3-colouring constant (between 1/32 and 2/3); a logspace version of the comparability results; the window between 1.4427/n and 2/n for isolation; the exact alternation number ⌊(n² − 3n + 4)/2⌋ of F_2 singularity (checked n ≤ 5).

## Credits

The seven source papers are by Max Kanat-Alexander, written by GPT-6 under his direction, 2026-12-16/17, at https://mkanat.github.io/axioms/complexity/ (Lean at https://github.com/mkanat/axioms). Classical inputs are credited in each file: Valiant–Vazirani, Buhrman–Fortnow–Torenvliet, Dell–van Melkebeek, Harnik–Raz, Fischer, Markov, Hell–Nešetřil, Balogh–Dong–Lidický–Mani–Zhao.
