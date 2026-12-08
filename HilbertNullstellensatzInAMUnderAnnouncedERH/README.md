# Hilbert's Nullstellensatz in AM under the announced ERH, and an abelian case under Lean-verified Dirichlet GRH

**Status:** written proof, not independently audited. The conditional results depend on the GRH statements cited below.

Koiran (1996) showed that, under GRH, deciding whether a system of integer polynomial equations has a complex solution (HN) is in AM ⊆ Π₂^p. This package checks exactly which Riemann hypothesis that proof uses. It uses GRH for the Dedekind zeta function of a single field per instance, K = Q[X]/(R), where R is the minimal polynomial of a primitive element of one small-height solution. Neither the Galois closure of K nor any Artin L-function is involved.

The announced statement ExtendedRiemannHypothesis covers every such K. So HN ∈ AM, and everything that rests on it (DIM, the parametric Nullstellensatz, tensor rank over C, Schubert vanishing in coAM), is now conditional only on that announced statement. Artin holomorphy is not needed.

Using only the Lean-verified GRH for Dirichlet L-functions, we prove that an NP-hard promise version is in AM. The YES instances are zero-dimensional systems with a solution over Q^ab.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Koiran's HN ∈ AM ∩ RP^NP needs GRH only for ζ_{Q[X]/(R)}, with deg R ≤ 2^{(n log d)^{O(1)}} | KNOWN (checked in the source) |
| 1.2 | HN ∈ AM, conditional only on the announced ERH (no Artin holomorphy) | KNOWN-IMPLICATION, CONDITIONAL on announced ERH |
| 1.3 | DIM, HNP, tensor rank over C ∈ AM; Schubert vanishing ∈ coAM | KNOWN-IMPLICATION, CONDITIONAL on announced ERH |
| 1.4 | HN coNP-hard ⇒ PH = AM; HN ∉ coAM unless PH collapses; HN NP-complete under derandomization | KNOWN-IMPLICATION, CONDITIONAL on announced ERH |
| 2.1 | ABELIAN-HN₀ (finitely many solutions, one over Q^ab, versus none) is NP-hard and in promise-AM | PROVED, CONDITIONAL on Lean-verified Dirichlet GRH |
| 2.3 | Graded form: GRH known for Galois type 𝒢 gives promise-AM for solutions with Galois closure in 𝒢 | PROVED (same argument) |
| — | HN ∈ AM from Dirichlet GRH alone | OPEN; this route cannot give it |
| — | HN ∈ PH unconditionally | OPEN (unconditional: HN ∈ CH, Andrews–Garg–Schost 2026) |

## Known versus new

- Theorem 1.1 and its corollaries are classical consequences, here restated with the exact hypothesis. The value is the bookkeeping: one non-Galois Dedekind zeta function per instance, covered by the announced statement.
- New: Theorem 2.1, the observation that the satisfiable side needs ERH only for the field carrying the chosen solution. For zero-dimensional systems, Koiran's height bounds apply to every solution, so an abelian solution has an abelian field with controlled discriminant, and Dirichlet GRH suffices. NP-hardness comes from the standard 3-colouring encoding, whose solutions lie in Q(ζ_3).

## Weakest step

- **Corollary 1.2:** the announced statement itself, which has no proof released.
- **Theorem 2.1:** uniformity of Koiran's zero-dimensional height bound over all solutions. We checked this against the source; it is immediate from quantifier elimination applied to a finite projection.
- **Corollary 1.3 (4):** for the AM half of Schubert vanishing we did not check the route by which GRH enters.

## Open questions

1. Does the abelian promise extend to positive-dimensional systems with an isolated abelian solution? This needs arithmetic Bézout height bounds for isolated points.
2. Is there a natural NP-hard problem, beyond the promise class, whose Koiran fields are provably abelian (or Kummer over cyclotomic, where Hecke L-functions would be needed)?
3. Close the gap between CH (unconditional) and AM (conditional) for HN.

## Credits

- P. Koiran, Hilbert's Nullstellensatz is in the polynomial hierarchy, J. Complexity 12 (1996); P. Koiran, randomized and deterministic algorithms for the dimension of algebraic varieties (FOCS 1997).
- L. Adleman and A. Odlyzko (1983); P. Weinberger (1984); J. Lagarias and A. Odlyzko, effective Chebotarev (1977).
- J. Kollár; T. Krick and L. M. Pardo (effective Nullstellensatz).
- R. Ait El Manssour, N. Balaji, K. Nosan, M. Shirmohammadi and J. Worrell, parametric Nullstellensatz (arXiv:2408.13027).
- I. Pak and C. Robichaux (arXiv:2412.02064, arXiv:2504.03004).
- M. Schaefer and D. Štefankovič, the complexity of tensor rank.
- R. Andrews, A. Garg and É. Schost, Hilbert's Nullstellensatz is in the counting hierarchy (arXiv:2602.17904).
- R. Boppana, J. Håstad and S. Zachos; A. Klivans and D. van Melkebeek; P. B. Miltersen and N. V. Vinodchandran.
- L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026.
- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
