# UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

The abc inequality announced by L. Alpöge and coauthor (December 2026, Lean statements without proofs;
AbcInequalityRelative, `AllDegrees`) is uniform over all number fields, with an error term in the root discriminant
and in log of the degree. Combined with Pasten–Vidaux and its subfield extension (companion package
MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc), it makes Z Diophantine in many individual number fields. This
package asks what survives uniformly across fields and in infinite algebraic extensions such as Q^ab, and answers with
one unconditional impossibility theorem and an exact list of failing inputs.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | A Diophantine formula defining Z in every member of a cofinal family of number fields inside L defines Z in L | PROVED |
| **1.2** | **No single Diophantine formula defines Z in all totally real number fields; nor in all number fields with a real place; nor in all number fields with a degree-1 unramified prime above a fixed p; nor in all number fields** | PROVED (unconditional; uses decidability of Q^tr (Fried–Haran–Völklein), of p-adically closed fields (Ax–Kochen, Ershov), of real closed fields (Tarski)) |
| 2.1 | Every elliptic curve over Q gains rank in infinitely many quadratic fields; so it has infinite rank over Q^ab, Q^(2), Q^tr, Q^(d) | PROVED (elementary: twist trick plus Hilbert irreducibility) |
| 2.2 | Inside an infinite algebraic field, the Pasten–Vidaux height bound obtained from the announced uniform abc reads h(b) ≤ c₁δ_F + c₂(1 + log[F:Q])^E + c₃ + c₄ρ_F; the root-discriminant term is unavoidable in any uniform abc (explicit Kummer example); so the bound gives no finiteness in fields with infinitely many subfields having a real place, nor in Q(μ_{p^∞}) | PROVED; one step cites the Vaaler–Widmer small-generator theorem |
| 2.3 | Over Q^ab both rank stability and Northcott fail, so the Pasten–Vidaux mechanism cannot reach H10(Q^ab), with or without the announced explicit constants | PROVED (as a statement about the mechanism); H10(Q^ab) itself stays OPEN |

## Known versus new

KNOWN: the decidability theorems used; non-uniformity of Diophantine definitions for rings of integers (Mazur–Rubin–
Shlapentokh); infinitely many quadratic twists of positive rank (classical, several proofs); the need for a
discriminant term in uniform abc over number fields (observed by Masser and others; our example is elementary); the
ring version over abelian fields with finitely many ramified primes (Mazur–Rubin–Shlapentokh, Theorem 1.10).

New here, as far as we found: Theorem 1.2 as a statement about fields and cofinal families, in particular the
totally real and split-prime cases, which are immediate from persistence once stated; and the exact accounting of which
of the three inputs (rank stability, abc constant, Northcott) fails over which infinite field, with the announced
uniform constants plugged in. These are short arguments; their value is locating the obstruction.

Reverse direction: the announced uniform abc is consistent with Theorem 1.2: it is a single inequality over all fields
but yields field-dependent definitions only.

## Weakest step

Proposition 2.2(b), which relies on the cited Vaaler–Widmer bound for generators of fields with a real embedding.
Proposition 2.1 is proved for elliptic curves over Q only; for Weil restrictions over larger fields the twist trick
produces irrational twisting parameters, and that case is left open.

## Open questions

1. Is there one Diophantine formula defining Z in all quadratic fields (conditionally on the announcement)? In all real
   multiquadratic fields? Theorem 1.2 does not exclude this, because these families are not cofinal in Q^tr.
2. A replacement for Northcott in Q(μ_{p^∞}), where rank stability is available: would give Z Diophantine in the field,
   not only in its ring of integers.
3. Do Weil restrictions Res_{F/Q}E (F ≠ Q) always gain rank in infinitely many rational quadratic twists?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRelative,
AbcInequalityFields). H. Pasten and X. Vidaux; M. Fried, D. Haran and H. Völklein; J. Ax and S. Kochen; Yu. Ershov;
A. Tarski; J. Robinson; B. Mazur, K. Rubin and A. Shlapentokh; K. Kato; D. Rohrlich; K. Ribet; J. Vaaler and M. Widmer;
E. Bombieri and U. Zannier; D. Masser; S. Kamienny; M. Kenku and F. Momose; B. Mazur.

Proofs: [Proof.md](Proof.md).
