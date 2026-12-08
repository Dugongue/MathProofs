# BuchiProblemUniformOverNumberFields

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Büchi's problem asks whether long sequences whose squares have constant second difference 2 must be the trivial ones
(x_i = ±(c + i)). Vojta showed that Bombieri–Lang implies a positive answer over Q, and the argument extends to number
fields. The announced uniform Bombieri–Lang statement of L. Alpöge and coauthor (December 2026, Lean statements without
proofs; UniformBombieriLang.lean, conjunct `Lang`) bounds the number of special subvarieties carrying all K-points by
ack(23, σ + 1), uniformly over fields K of degree ≤ σ. This package turns it into a Büchi bound that is uniform in the
field, and into a field-independent positive-existential definition of multiplication from addition and squares.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Exact reading of `Lang`: no hypothesis on X; points lie on ≤ ack(23, σ + 1) closed irreducible subsets that do not dominate a variety of general type; uniform over K of degree ≤ σ over a purely transcendental field | PROVED (reading) |
| **2.1** | **For every number field K of degree ≤ σ (σ ≥ 8), every Büchi sequence in K of length ≥ ack(23, σ + 1) + 8 is trivial; the same over every field of degree ≤ σ over a purely transcendental extension of Q** | CONDITIONAL on UniformBombieriLang.lean (`Lang`) and Vojta's classification of low-genus curves on the Büchi surface X_8 (cited) |
| 3.1 | One formula, independent of K: y = x² iff y + 2ix + i² is a square for i = 1, …, M; so the positive-existential theory of (K; 0, 1, +, Sq) is many-one equivalent to H10(K), uniformly in K of degree ≤ σ | CONDITIONAL, same |
| 3.2 | That theory is Σ₁-complete for Q, every quadratic field and every multiquadratic field | CONDITIONAL, additionally on the announced abc over K and Bhargava–Burungale (repository packages cited in the proof) |

## Known versus new

KNOWN: Büchi's problem over Q and over each number field from Bombieri–Lang (Vojta; Yamagishi; Pasten), and over
function fields unconditionally (Vojta, Pheidas–Vidaux); the reduction from Büchi's problem to definability of
squaring (Büchi, Lipshitz, Pheidas–Vidaux).

New here: the uniformity of the Büchi length in the field (one explicit M for all number fields of degree ≤ σ),
obtained from the announced uniform `Lang` statement by a window-counting argument, and the resulting field-independent
definition. The window argument is elementary and may be known in the uniform-Bombieri–Lang literature; we did not find
it stated.

Reverse direction: Theorem 2.1 over function fields agrees with the unconditional function-field results, a
consistency check on the announced statement.

## Weakest step

Vojta's geometric classification (for n ≥ 8, the only curves of geometric genus ≤ 1 on X_n are the trivial lines), cited
through the survey of Pasten, Pheidas and Vidaux and not re-derived; and the fidelity of the Lean `GeneralType`
predicate to classical general type.

## Open questions

1. A bound independent of the degree σ (Büchi's problem uniformly over all number fields), which would need a version of
   `Lang` uniform in the degree.
2. Higher powers (Büchi's problem for k-th powers) under the same statement: the surfaces change, and the low-genus
   curve classification is the missing input.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (UniformBombieriLang,
AbcInequalityFields). J. R. Büchi; P. Vojta; K. Yamagishi; H. Pasten; T. Pheidas; X. Vidaux; L. Lipshitz; M. Bhargava
and A. Burungale; E. Bombieri; S. Lang.

Proofs: [Proof.md](Proof.md).
