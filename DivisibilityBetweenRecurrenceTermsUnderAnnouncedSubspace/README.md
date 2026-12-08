# Divisibility between recurrence terms: what the announced subspace theorem decides

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

The companion package FixedBaseExponentialEquationsAndPellToriDecidability located the first open cell of fixed-base
exponential Diophantine problems at "one unknown in the coefficients, two exponent unknowns", which contains
divisibility between terms of linear recurrences: ∃ n with G(n) | F(n) (one index), ∃ m, n with u_m | v_n (two
indices). Are these decidable, conditionally on the effective subspace theorem announced (Lean statement, no proof) by
L. Alpöge and a coauthor in December 2026, or is there an obstruction?

## Results

| # | Statement | Status |
|---|---|---|
| Kill | The tempting claim "the one-index set D(F, G) = {n : G(n) \| F(n)} is a finite union of points and progressions" is false: {n : n \| F_n} (Fibonacci) is infinite of density 0 | PROVED (counterexample, classical) |
| Thm 1 | Corvaja–Zannier: D(F, G) infinite ⇒ there is a polynomial P ≠ 0 with G/P and P·F/G linear recurrences | KNOWN |
| Prop 2 | Whether such a P exists is decidable, by algebra in the ring of exponential polynomials: P must divide the content of G, and then G/P must divide F; if it exists, D(F, G) = {n : K(n)/P(n) ∈ Z} exactly, with K = F·P/G | PROVED |
| Thm 3 | If no admissible P exists, D(F, G) is finite and computable | CONDITIONAL on `EffectiveSubspace.lean`; the effective form of the Corvaja–Zannier argument is a sketch |
| Cor 4 | Exact reduction: one-index divisibility ≡ polynomial-index divisibility PDIV: "P(n) \| K(n)" for a polynomial P and a recurrence K. PDIV with P constant is decidable when the roots of K are algebraic integers (periodicity), and a p-adic Skolem-type question otherwise; PDIV with P non-constant contains {n : n \| 2^n − 2} ⊇ primes, and its decidability (existence, infinitude) is OPEN | reduction CONDITIONAL (Thm 3); rest PROVED / OPEN |
| Thm 5 | Two indices, large divisors: for recurrences satisfying the hypotheses of the Bugeaud–Corvaja–Zannier / Fuchs gcd theorems (e.g. a^m − 1, b^n − 1 with a, b multiplicatively independent), the pairs with u_m \| v_n and log\|u_m\| ≥ ε·max(m, n) are finitely many and computable | CONDITIONAL on `EffectiveSubspace.lean` (sketch of the effective gcd bound) |
| Prop 6 | Two indices, small divisors: for each m the set N_m = {n : u_m \| v_n} is eventually periodic and computable, so "∃ m, n: u_m \| v_n" is Σ₁; for Lucas sequences u = v it is decidable (u_m \| u_n ⇔ m \| n, up to finitely many m with \|u_m\| = 1) | PROVED (Lucas case KNOWN) |
| Boundary | The announced height statements decide the large-divisor part and the structural part; the residue is a uniform-in-q Skolem problem modulo q = u_m (multiplicative orders), which no height bound controls. Two-index divisibility needs a third unknown (the quotient), so in the Pell-torus language it lives in fibre dimension 3, just above the decidable fibre dimension 2 | PROVED (location); decidability OPEN |

## Known versus new

Theorem 1 (Corvaja–Zannier 2002) and the gcd theorems (Bugeaud–Corvaja–Zannier 2003, Corvaja–Zannier 2005, Fuchs 2003)
are known and ineffective; the counting results of Alba González–Luca–Pomerance–Shparlinski and Sanna are known. New:
the decidable algebraic criterion (Proposition 2), the conditional effective finite part (Theorem 3, Theorem 5), and the
exact reduction of the open cell to PDIV and to uniform Skolem-modulo-q problems.

## Weakest step

Theorems 3 and 5 rely on the effective version of subspace-theorem arguments: the announced statement places all large
solutions in hyperplanes of explicitly bounded height, and we assert that the Corvaja–Zannier and gcd proofs then become
effective by the usual descent on the dimension. We sketch this; we have not re-derived either proof in full.

## Open questions

- Is PDIV (existence of n with P(n) | K(n)) decidable? Even "infinitely many n with n | K(n)" for general recurrences K.
- Is "∃ m, n: u_m | v_n" decidable for general pairs of recurrences?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. P. Corvaja and U. Zannier;
Y. Bugeaud, P. Corvaja, U. Zannier; C. Fuchs; C. Sanna; J. J. Alba González, F. Luca, C. Pomerance, I. Shparlinski;
A. J. van der Poorten (Hadamard quotient theorem); É. Lucas, R. D. Carmichael (strong divisibility); C. Smyth and
L. Somer (n | u_n). Builds on FixedBaseExponentialEquationsAndPellToriDecidability and PellToriFibreDimensionTwoDecidable.

Proofs: [Proof.md](Proof.md).
