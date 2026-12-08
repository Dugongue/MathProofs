# Equations in two unknowns: witness size by genus

Status: written proof, not independently audited.

How long is the shortest solution of a solvable equation G(x, y) = 0, against the length of the input? The guess "always polynomial, by the announced effective Mordell-type bounds" is false. It fails exactly at genus 0, unconditionally. From genus 2 on it holds, given the announced MordellPlaneCurves statement, provided the input is dense.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For infinitely many primes p there is r such that x² − 2(pz + r)² = 1 is solvable and every solution has \|x\| ≥ exp(c√p / log p): exponential in the O(log p)-bit input | PROVED, unconditional |
| 2 | If every Q-defined absolutely irreducible factor of G has genus ≥ 2, every rational zero has height polynomial in the degree and the coefficient size; hence, for densely encoded G, integer and rational solvability under this promise are in NP (also over any fixed number field) | PROVED from announced MordellPlaneCurves |
| 3 | With sparse encoding the bound is necessarily exponential: y² = x^{2N} + 2x − 4 (genus N − 1, O(log N) input bits) has only the points (2, ±2^N) | PROVED, unconditional |
| 4 | Two unknowns over N, degree 2: NP-complete (deterministic) | KNOWN (Manders–Adleman 1978) |
| 5 | Two unknowns over Z, degree 2: in NP (succinct certificates), NP-hard under Las Vegas reductions | KNOWN (Lagarias 1979) + earlier package (split family, Gallagher) |
| 6 | Genus-by-genus table over Z, N, Q | Corollary 4 in Proof.md |
| 7 | NP-hardness of the genus ≥ 2 stratum; NP membership of all of two-unknown H10(Z); deterministic hardness over Z | OPEN |

## Known versus new

Known and cited: Manders–Adleman, Lagarias, Holzer (small solutions of conics), Gallagher, and earlier packages of this project for the Las Vegas hardness and for genus-one Weierstrass families. Theorem 1 uses only the unit group of Z[√2] and a counting argument for primes with large multiplicative order. Lagarias already observed that binary quadratic equations can have exponentially long least solutions. The explicit two-unknown family of Theorem 1, the genus ≥ 2 NP statement and the sparse example were not found in the literature.

## Weakest step

Theorem 2 rests on the announced statement (announced December 2026, full proof not yet public), read from its Lean statement: geometric irreducibility plus function-field genus ≥ 2, with a bound linear in the coefficient height and polynomial in the degree for fixed field degree. It also uses a standard factor-height bound to pass to the factors of G. Theorems 1 and 3 are elementary.

## Open questions

1. Is the genus ≥ 2 stratum NP-hard? The hardness mechanisms used so far all need an infinite group acting on the integral points.
2. Is two-unknown H10(Z) with dense input in NP? This needs succinct certificates for Pell-type genus-0 curves of high degree, and genus-one bounds that stay polynomial as the degree grows.
3. Deterministic NP-hardness over Z in two unknowns.

## Credits

K. Manders and L. Adleman; J. C. Lagarias; L. Holzer; P. X. Gallagher; A. O. Gelfond and M. Mignotte (factor bounds); E. Kaltofen. Announced MordellPlaneCurves and EffectiveMordell: L. Alpöge, announced December 2026, full proof not yet public.

Proof: [Proof.md](Proof.md)
