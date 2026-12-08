# Value sets of binary polynomials and the Lew–Poonen question

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

J. S. Lew and B. Poonen asked whether some polynomial F ∈ Q[x, y] satisfies F(Z²) = Z≥0. Known: no for degree 4
(Xiao–Yamagishi 2023) and degree 6 (Xiao 2023); odd degrees and degree 2 are easy. Open for even degree ≥ 8. In three
variables the answer is yes. In December 2026 L. Alpöge and a coauthor announced, as a Lean statement without proof
(`PolynomialValues.lean`, part `FewValues`), a Landau-type bound for the value set of every binary polynomial bounded
below. What does it settle?

## Results

| # | Statement | Status |
|---|---|---|
| Fidelity | `FewValues` says: for every f ∈ Q[x, y] with f(Z²) bounded below there is C with #(f(Z²) ∩ [−N, N]) ≤ C·N/√(log N) for all N ≥ 2. (The other part, `Sectors`, is a Fueter–Pólya statement on lattice sectors; not used here) | reading of the statement |
| Thm 1 | No f ∈ Q[x, y] has f(Z²) = Z≥0, in every degree. More: if f is bounded below on Z², then f(Z²) has asymptotic density 0, so it contains no set of positive upper density (no arithmetic progression's worth of values, no set like "integers that are sums of three squares") | CONDITIONAL on `PolynomialValues.lean` (FewValues) |
| Prop 2 | Unconditional parts: odd total degree forces f unbounded below on Z²; degree 2: bounded below forces f(Z²) of size O(N/√(log N)) (Landau, Bernays), and x² + y² shows the announced bound is sharp up to the constant | PROVED / KNOWN |
| Thm 3 | Exact variable count: the least v such that some polynomial bounded below on Z^v has image exactly Z≥0 is v = 3. v = 1 impossible (unconditional), v = 2 impossible (conditional), v = 3 attained by x² + y² + z² + z ∈ Z[x, y, z] (unconditional, Gauss–Legendre) | v = 1, 3: PROVED; v = 2: CONDITIONAL on `PolynomialValues.lean` |
| Cons | Consistency: the announced statement agrees with the published degree-4 and degree-6 answers and with Landau–Bernays in degree 2; no conflict found | check, PROVED |

## Known versus new

The Lew–Poonen question, its quartic and sextic cases (Xiao, Yamagishi) and the three-variable examples are known.
Theorem 1 as a consequence of a Landau-type bound for all bounded-below binary polynomials is immediate once that bound
is stated; the announced statement is the first claim of such a bound that we know of. New here: the explicit
derivation, the reduction of the question to even degree ≥ 8 by the elementary odd-degree argument, the integer-
coefficient three-variable example x² + y² + z² + z with its two-line proof, and the resulting exact threshold v = 3.

## Weakest step

None in the derivations; all the weight is on the announced bound itself. For f with rational coefficients the
values lie in (1/D)Z for the common denominator D, which the statement allows (it counts rational values).

## Open questions

- Unconditionally, even degree ≥ 8.
- The same question for bounded-below polynomials on N² or on lattice points in a cone (the `Sectors` part of the
  announced statement concerns bijections onto N from lattice points in a sector).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. J. S. Lew and B. Poonen
(question); S. Y. Xiao and S. Yamagishi, Quartic polynomials in two variables do not represent all non-negative integers
(arXiv:2307.05712); S. Y. Xiao, Sextic polynomials in two variables do not represent all non-negative integers
(arXiv:2310.20021); E. Landau, P. Bernays (values of binary quadratic forms); C. F. Gauss, A.-M. Legendre (three
squares); Z.-W. Sun (mixed sums of squares and triangular numbers, Acta Arith. 2007).

Proofs: [Proof.md](Proof.md).
