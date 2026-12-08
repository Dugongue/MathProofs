# S-unit equations with the primes in the input: where NP-hardness can and cannot live

**Status: written proof, not independently audited; conditional results depend on statements announced without proof (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz).**

## Question

S-UNIT: given nonzero integers a, b, c and primes p_1, ..., p_s (all in binary), are there S-units u, v ∈ Z[1/p_1⋯p_s]^* with au + bv = c? The package NPCertificatesForAbcDecidableEquations showed that, under the announced abc inequality over Q, S-UNIT is in NP, and in P for each fixed s. It asked whether S-UNIT is NP-hard when s is part of the input. We locate exactly where NP-hardness could live, by three independent mechanisms: running time, witness count, and witness recovery. We also prove a collapse for witness-preserving reductions, which applies to every bounded-ambiguity Diophantine problem in this series.

## Results

n is the input length.

| # | Statement | Status |
|---|---|---|
| 1 | S-UNIT over Q, with rational S-units (negative exponents allowed), is solvable in deterministic time n^{O(s)}. So it is in P for s = O(1) and in quasi-polynomial time 2^{O(log^{k+1} n)} for s ≤ (log n)^k | PROVED using announced `AbcInequalityRationals` |
| 2 | **Hardness needs polynomially many primes.** If S-UNIT restricted to s ≤ (log n)^k is NP-hard, even under randomized reductions, then NP ⊆ quasi-polynomial (randomized) time. Under the Exponential Time Hypothesis, any polynomial-time reduction of 3-SAT to S-UNIT of size n^c must produce instances with s ≥ ε·n^{1/c}/log n primes | PROVED from 1 |
| 3 | **Witness counts.** An instance has at most 2^{8(s+3)} solutions (Beukers–Schlickewei), hence n^{o(1)} when s = o(log n). Conversely, for every s there are sets of s primes for which u + v = 1 has at least exp(s^{2−√2−ε}) solutions (Konyagin–Soundararajan; earlier Erdős–Stewart–Tijdeman with exp(c√(s/log s))). So counting arguments alone cannot exclude hardness once s ≥ (log n)^{1.71}; Result 1 still does up to every polylogarithm | KNOWN inputs, assembled |
| 4 | **Witness-preserving reductions collapse PH.** Let Π be an NP search problem in which every yes-instance of size n has between 1 and k(n) witnesses, with k constant or k = n^{o(1)}. If SAT reduces to Π by a reduction that recovers a satisfying assignment from any witness in polynomial time (a Levin reduction), then PH = Σ₂^p | PROVED from Naik–Rogers–Royer–Selman 1998 (k constant) and Ogihara 1996 (k ≤ n^ε) |
| 5 | Result 4 applies to: S-UNIT with s = o(log n); Thue equations F(x, y) = ±1 with F irreducible and deg F = n^{o(1)} (Bombieri–Schmidt count, no announced statement needed for the count); Thue–Mahler equations with fixed degree, the primes in the input and s + ω(m) = o(log n) (Evertse count); rational points on curves of bounded degree over fields of bounded degree, and the other bounded-ambiguity classes of the companion package ConstantAmbiguityBarrierForHyperbolicDiophantineProblems | PROVED; NP membership (needed for Result 4) uses announced `AbcInequalityRationals`, `AllDegrees.Siegel`, `AllDegrees.Mordell`; counts as cited |
| 6 | The one known natural mechanism for randomized NP-hardness in this area (random primes in prescribed residue classes, as in TwoUnknownDiophantineEquationsAreNPComplete) uses n primes, consistent with Result 2. For S-UNIT itself NP-hardness remains open even with s = n: the extra exact additive relation au + bv = c is what no random-prime construction controls | OPEN, discussion |

## Known versus new

KNOWN: Beukers–Schlickewei, Evertse (counts); Erdős–Stewart–Tijdeman, Konyagin–Soundararajan (many solutions); Bombieri–Schmidt (Thue counts); Naik–Rogers–Royer–Selman and Ogihara (refining NP multivalued functions collapses PH); Hemaspaandra–Naik–Ogihara–Selman (the unique-value case). NP membership and the fixed-s algorithm are from NPCertificatesForAbcDecidableEquations; the many-one barrier for constant ambiguity (NP ⊆ SPP) is in ConstantAmbiguityBarrierForHyperbolicDiophantineProblems.

NEW, to our knowledge:
- the n^{O(s)} algorithm for rational S-units, and the resulting quasi-polynomial and ETH thresholds for the number of primes;
- the window between the witness-count bounds;
- the application of the output-multiplicity collapse to Diophantine problems. This also answers, for witness-preserving reductions, the companion package's question whether constant ambiguity collapses PH: it does, to Σ₂^p.

## Weakest step

Result 1 relies on the height bound of NPCertificatesForAbcDecidableEquations (abc over Q with explicit constant), extended here from integral to rational S-units by clearing denominators. Results 4 and 5 assume that every reduction considered recovers an assignment from every short witness. Plain many-one reductions are covered only by the weaker SPP barrier of the companion package.

## Open questions

1. Is S-UNIT NP-hard (under any reductions) with s ≈ n primes? Same question for Thue–Mahler equations with the primes in the input.
2. Is S-UNIT with s = (log n)^{O(1)} in P?
3. Can the witness-count window (s between o(log n) and (log n)^{1.71}) be closed by a better lower-bound construction, or by an upper bound polynomial in s?

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz: AbcInequalityRationals.lean, EffectiveMordellSharp.lean (`AllDegrees.Siegel`, `AllDegrees.Mordell`), UniformBombieriLang.lean (via the companion package).
- F. Beukers and H. P. Schlickewei; J.-H. Evertse; P. Erdős, C. L. Stewart and R. Tijdeman; S. Konyagin and K. Soundararajan; E. Bombieri and W. M. Schmidt.
- A. Naik, J. Rogers, J. Royer and A. Selman; M. Ogihara; L. Hemaspaandra, A. Naik, M. Ogihara and A. Selman; P. Faliszewski and L. Hemaspaandra (survey); L. Levin; R. Impagliazzo and R. Paturi (ETH).
- Related packages: NPCertificatesForAbcDecidableEquations, IntegralPointsThueMahlerAndTwoUnknownComplexity, ConstantAmbiguityBarrierForHyperbolicDiophantineProblems, TwoUnknownDiophantineEquationsAreNPComplete.

Full proofs: [Proof.md](Proof.md).
