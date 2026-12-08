# Mod-p solvability, the real place, and Nullstellensatz fragments of function-ring Hilbert's tenth problems

**Status:** written proof, not independently audited. The conditional results depend on the GRH statements cited below.

This package does two things.

**Function rings.** It places the Nullstellensatz fragments of Hilbert's tenth problem over the function rings C[z] ⊂ O(C) ⊂ C^ω ⊂ C^∞ ⊂ C(C, C) in complexity classes:
- The constant-coefficient fragment is exactly HN, so it is NP-hard, in CH unconditionally, and in AM under the announced ERH.
- The bounded-degree fragment over C[z] is equivalent to HN.
- The fibre-dimension-0 fragment meets an exponential degree barrier: solutions have degree ≤ D^n, and 2^{n−1} is attained.
- Over real function rings the constant fragment is ∃R-complete, and no GRH gain is known.

**Real place.** It explains why Koiran's mod-p method has no real analogue, while showing that for zero-dimensional systems real solvability *is* determined by the set of primes of mod-p solvability, modulo density-zero sets. This extends the known univariate result (arXiv:2210.13735). The 2-adic analogue fails, with an explicit example. Under the announced ERH, or Lean-verified Dirichlet GRH for abelian splitting fields, a real-infeasible zero-dimensional system fails mod an explicitly small prime.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Constant fragment of H10 over C[z], O(C), C^ω, C^∞, C⁰ equals HN: NP-hard, in CH, in AM | PROVED; AM part CONDITIONAL on announced ERH |
| 1.1' | Real function rings: constant fragment ∃R-complete | PROVED (reduction), KNOWN (∃R ⊆ PSPACE) |
| 1.2 | Bounded-degree H10 over C[z] (degree in unary) ≡ HN | PROVED; AM CONDITIONAL on announced ERH |
| 1.3 | Fibre dimension 0: solution degrees ≤ D^n, and 2^{n−1} is attained | PROVED |
| 2.1 | Zero-dimensional S_1 real and R_{S_1} ⊆ R_{S_2} up to density 0 ⇒ S_2 real | PROVED |
| 2.2 | Zero-dimensional S solvable mod a density-1 set of primes ⇒ real solution | PROVED (univariate: KNOWN) |
| 2.3 | Fails for density alone, positive dimension, and the 2-adic place: (x²+1)(x²+2)(x²−2) | PROVED (examples) |
| 2.4 | No real solution ⇒ some p ≤ c(log d_L + n_L log N_S)²(log ...)⁴ with S unsolvable mod p | CONDITIONAL on announced ERH; on Lean-verified Dirichlet GRH if L is abelian |
| — | Fibre-dimension-0 C[z] fragment in PH; real feasibility in PH | OPEN |

## Known versus new

- **Known:** HN ∈ AM under GRH (Koiran), HN ∈ CH (Andrews–Garg–Schost), ∃R ⊆ PSPACE (Canny), the univariate real-root theorem (arXiv:2210.13735), effective Chebotarev (Lagarias–Odlyzko).
- **New here:** the function-ring transfers 1.1–1.3 for these specific rings; the extension 2.1–2.2 to systems and to density statements; the 2-adic counterexample framing; and the effective form 2.4 with its exact hypothesis. That hypothesis is ERH for ζ_L of the Galois closure only, since the Hecke L-functions used by Lagarias–Odlyzko are factors of ζ_L. Artin holomorphy is not needed.

## Weakest step

- **2.4:** the explicit Lagarias–Odlyzko constants, and the integer N_S of bad primes from spreading out, which is effective but not computed.
- **2.1:** standard spreading-out (Lemma 2.0) for non-reduced zero-dimensional schemes.

## Open questions

1. Is the fibre-dimension-0 fragment of H10(C[z]) in PH under ERH? This needs a protocol with succinctly described F_p[z]-solutions of exponential degree.
2. Is any NP-hard real feasibility problem in PH under any Riemann hypothesis?
3. Exactly which ramified p-adic solvability questions are invariants of R_S? Unramified good places are; Q_2 is not in general.

## Credits

- P. Koiran (1996).
- R. Andrews, A. Garg and É. Schost (arXiv:2602.17904).
- J. Canny (1988).
- J. Lagarias and A. Odlyzko (1977); J. Lagarias, H. Montgomery and A. Odlyzko (1979).
- Authors of arXiv:2210.13735 (a polynomial with a root mod p for every p has a real root).
- A. Klivans and D. van Melkebeek; P. B. Miltersen and N. V. Vinodchandran.
- L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026.
- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
- Companion package: HilbertNullstellensatzInAMUnderAnnouncedERH. Project index: HilbertTenthFunctionRingsAndProductSystemsIndex.
