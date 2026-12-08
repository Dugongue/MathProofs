# Perfect powers in linear recurrences with a dominant root: effective, from the announced subspace statement

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

For binary recurrences, perfect powers are effectively finite (Pethő; Shorey–Stewart), and for Fibonacci they are
known exactly (Bugeaud–Mignotte–Siksek). For order ≥ 3 much less is known. Shorey and Stewart bound the exponent q
effectively when there is a dominant root; for fixed q, finiteness comes from Corvaja–Zannier's subspace-theorem method
and is **ineffective**. Pethő (2001) combined the two: a third-order integer recurrence with irreducible characteristic
polynomial and a dominant root has only finitely many perfect powers, with no algorithm to find them. In particular
his question whether 0, 1, 4, 81, 3136 = 56², 10609 = 103² are the only squares among the Tribonacci numbers is open
(checked numerically for indices up to about 10⁹; no proof).

In December 2026 L. Alpöge and a coauthor announced (Lean statements, no proofs) an effective subspace theorem with
explicit bounds on the height of the exceptional hyperplanes, and a computable description of zero sets of integer
recurrences. Do these make the perfect powers in such recurrences computable?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Let G be a simple integer LRS of order k ≥ 2 with a positive real dominant root α₁ > \|α_i\| (i ≥ 2), coefficient g₁ ≠ 0. For each fixed q ≥ 2 the set {n : G_n is a q-th power of an integer} is computable as an explicit finite set together with finitely many arithmetic progressions on which G_n = E(n)^q identically for an explicit exponential polynomial E | PROVED from `EffectiveSubspace.lean` + `SkolemProblem.lean` (SkolemZeroSet); effective form of Corvaja–Zannier |
| Cor 2 | Under the hypotheses of Pethő's Theorem 4 (simple roots, α₁ > \|α₂\| ≥ \|α_i\|), the full set {(n, y, q) : G_n = y^q, \|y\| ≥ 2, q ≥ 2} is computable up to explicit identity families G_{Ln+r} = E(n)^q | PROVED from the same + Shorey–Stewart / Pethő (effective bound on q, Baker's method) |
| Cor 3 | Third order, irreducible characteristic polynomial, positive dominant root: all perfect powers are finite and **computable** (no identity families, by Pethő's algebraic argument). In particular the perfect powers among the Tribonacci numbers, and Pethő's square question, are decided by an explicitly bounded finite computation | PROVED from the same (conditional only on the two announced statements) |
| Prop 4 | Theorem 1 uses the subspace statement with forms at a single archimedean place and coordinate forms elsewhere; the Lean normalisation (exponent r + 1/(t+1) on the relative height, places outside T contribute nothing) matches the Corvaja–Zannier set-up after one checks that y is a rational integer | PROVED (fidelity check) |
| Remark 5 | No numerical bound is extracted: the bound on n is a composite of singleBound for a dimension m+1 that depends on the expansion length J, of Baker-type constants and of the Skolem zero-set algorithm; it is computable, not displayed | honest scope |

## Known versus new

KNOWN: the Shorey–Stewart exponent bound and Pethő's explicit version (unconditional, effective); the Corvaja–Zannier
theorem (ineffective) and Pethő's Theorem 6 (finiteness for cubic recurrences, ineffective); the folklore principle
that an effective subspace theorem makes Corvaja–Zannier-type arguments effective. NEW: the effective procedure written
out against the exact announced statement, including the non-degeneracy splitting that avoids a recursion on
exceptional hyperplanes, and the consequence that Pethő's Tribonacci question becomes a finite computation conditional
on the announcement.

## Weakest step

Step 3 of Theorem 1 (Proof.md): the choice of the expansion length J so that the archimedean gain beats both the
contribution of |y| at all archimedean places and the J-dependent height growth of the monomials. We give the
inequality and the order of choices (first δ, then J); the constants are computable but not written down.

## Open questions

- Explicit numerical bound on n for Tribonacci (needs the constants of Steps 3–4; astronomically large in any case).
- Corvaja–Zannier's general equation G_n = T(y) with T monic: the same method should give computability conditional on
  the announcement; not written here.
- Recurrences without a dominant root (e.g. several roots of maximal modulus): even ineffective finiteness is open.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (statements used:
`EffectiveSubspace.lean`, `SkolemProblem.lean`). P. Corvaja and U. Zannier; A. Pethő; T. N. Shorey and C. L. Stewart;
Y. Bugeaud, M. Mignotte, S. Siksek; W. M. Schmidt; H. P. Schlickewei; A. J. van der Poorten; J.-H. Evertse; P. Voutier;
A. Baker; T. Skolem, K. Mahler, C. Lech.

Proofs: [Proof.md](Proof.md).
