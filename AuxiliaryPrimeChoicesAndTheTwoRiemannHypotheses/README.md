# Auxiliary prime choices in the Manin / Hilbert-tenth series and the two Riemann hypotheses

**Status: written proof, not independently audited; conditional results depend on the cited GRH statements.**

## Question

Many proofs in this series pick an auxiliary prime (Dirichlet primes for fibres, Chebotarev primes, non-residues,
coding primes, primes avoiding a degree set). Does the Lean-verified Dirichlet GRH, or the announced ERH, turn any of
these existence statements into explicit bounds that change a decision procedure's complexity?

## Results

| # | statement | status |
|---|---|---|
| Thm 1.1 | Census of 12 prime-choice sites: each is (I) elementary/removable, (II) fixed field, (III) abelian input-dependent (Dirichlet GRH improves an exponent only), or (IV) Kummer–cyclotomic Chebotarev (only ERH helps, used existentially). No decision procedure changes complexity class through its auxiliary primes | PROVED (as a census) |
| Prop 2.1 | The CRT-Dirichlet prime sequence of GaloisSourcesOfUndecidability has log q_m ≥ 2^{m−1} log 3 under any hypothesis; ≤ 6^m (Linnik–Xylouris), ≤ 3^m (Dirichlet GRH) | PROVED / CONDITIONAL (Lean Dirichlet GRH) |
| **Prop 2.2** | **Those primes are removable: degree-q subfields of Q(ζ_{q²}) replace Q(ζ_q, 2^{1/q}); the Galois-source theorem then needs no prime in a progression and gives polynomial-time reductions in unary m** | PROVED |
| §3 | Finding a prime ≡ a mod q: Las Vegas polynomial time under Lean-verified Dirichlet GRH; unconditional bound q^{−1/2+o(1)} per trial (exceptional zero); deterministic polynomial time open under any hypothesis | KNOWN-IMPLICATION |
| Prop 4.1 | Product × Pell Kummer–cyclotomic primes: least prime poly(M, 2^ν) under announced ERH versus doubly exponential unconditionally; Dirichlet GRH useless (non-abelian) | CONDITIONAL on the announced ERH / KNOWN-IMPLICATION |

Known vs new: all least-prime bounds are classical (Linnik, Xylouris, Lamzouri–Li–Soundararajan, Bach–Sorenson,
Lagarias–Odlyzko, Lagarias–Montgomery–Odlyzko, Serre). New: the census, Props 2.1–2.2, and the instantiation 4.1.
The degree-set prime (row 5) is treated in the companion package SelfDegreesOfAQuarticMappingTorusAreNorms, which
replaces it by an exact membership law. The three-product rows reuse ThreeProductSearchBoundsAndGRH.

## Weakest step

The census is by search of the proofs; an unflagged prime choice could be missed. §3(b) is a literature statement.

## Open questions

1. Deterministic polynomial-time construction of the fibre prime in the three-product procedures (open even under
   Dirichlet GRH; equivalent in difficulty to deterministic prime construction in progressions).
2. A uniform-in-conductor density rate for the two-product sieve under Dirichlet GRH.
3. Is there a sparse (log-size) family of instances for the Galois-source reduction with polynomially growing primes
   satisfying q_n ∤ q_m − 1, i.e. polynomial-time reductions in binary m?

## Credits

L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026; L. Alpöge and coauthor,
announced statements, December 2026, alpo.ge/statements_only.tar.gz. Classical: Dirichlet, Linnik, Xylouris,
Lamzouri–Li–Soundararajan, Bach–Sorenson, Lagarias–Odlyzko, Lagarias–Montgomery–Odlyzko, Zaman, Thorner–Zaman,
Kadiri–Ng–Wong, Serre, Ankeny, Bach, Deuring, Heilbronn, Siegel, Agrawal–Kayal–Saxena, Gauss (periods).
