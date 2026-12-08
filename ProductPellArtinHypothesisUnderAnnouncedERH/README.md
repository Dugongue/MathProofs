# Product × Pell: the Artin-type hypothesis follows from the announced ERH

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

The repository decides integer solvability of pq = αr + βt, r² − dt² = 1 with congruence conditions (a stratum of
three-product systems) by a 2-adic Kummer criterion. On the non-Lucas branches the criterion was proved sufficient
only under an Artin-type hypothesis (H): primes with a prescribed Frobenius class at which the Pell unit ε is a
"near-primitive root" in the norm-one residue group. In December 2026 L. Alpöge and a coauthor announced, as a Lean
statement without proof, the Riemann hypothesis for every Dedekind zeta function (`ExtendedRiemannHypothesis.lean`).
Does (H) follow?

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | For a good prime ℓ and odd q, "q divides \|G_ℓ\| and ε is a q-th power in G_ℓ" is a Frobenius condition B_q in the Galois extension K(ζ_q, ε^{1/q})/Q, at split and at inert primes, with \|B_q\| = 2 | PROVED |
| Lemma 1.2 | For squarefree n prime to the excluded set, the fields M·K(ζ_q, ε^{1/q}), q \| n, are linearly disjoint over M, each of degree q(q − 1) | PROVED (Schinzel's theorem on abelian binomials) |
| Thm 2.1 | The primes required by (H) have density δ = (\|C\|/[M:Q]) Π_q (1 − 1/(q(q − 1))) > 0 | CONDITIONAL on `ExtendedRiemannHypothesis.lean` (Hooley–Lenstra–Moree–Stevenhagen argument with Lagarias–Odlyzko) |
| Cor 3.1 | Non-Lucas branches (saturated case): the 2-adic criterion is necessary and sufficient; decision procedure | CONDITIONAL on `ExtendedRiemannHypothesis.lean` |
| Cor 3.2 | Same without the saturation assumption (bad primes) | CONDITIONAL on `ExtendedRiemannHypothesis.lean` |
| Section 4 | The announced effective subspace, Skolem and positivity statements do not bear on this stratum (divisor-distribution, not zero or sign questions) | observation |

## Known versus new

Theorem 2.1 is the classical conditional method (Hooley 1967; Lenstra 1977; Moree–Stevenhagen 2001), here written out
for the exact hypothesis used by the repository; it holds under classical GRH for Dedekind zeta functions, so the
announcement adds only that this input is now an announced theorem. The new content is the verification that (H) is
exactly of this type (Lemmas 1.1–1.2), which those packages had left as "expected".

## Weakest step

The inert (norm-one torus) case of Hooley's four ranges, which reduces to a Chebotarev condition by Lemma 1.1; the
Lagarias–Odlyzko error term is used in its standard form without re-deriving constants.

## Open questions

- An unconditional proof of (H) in the needed classes (unconditional lower bounds for two-variable Artin problems
  might suffice, since only one prime per class is needed).
- Product × Pell with c ≠ 0, nonzero linear terms in the Pell equation, or non-unit residue classes.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. C. Hooley;
H. W. Lenstra Jr.; P. Moree and P. Stevenhagen; J. C. Lagarias and A. M. Odlyzko; A. Schinzel. Builds on repository
packages ProductPellNonLucasBranches, ProductPellNonLucasBadPrimes, ProductPellLucasBranches.

Proofs: [Proof.md](Proof.md).
