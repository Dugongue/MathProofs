# ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

This package gives explicit bounds for m-full numbers in short configurations: fixed differences, three consecutive integers, and coprime sums a + b = c. It uses the abc inequality over Q with explicit tower constants, as announced in December 2026 by L. Alpöge and a coauthor (AbcInequalityRationals.lean, released without proof). In each configuration it identifies the exact boundary between finitely and infinitely many solutions.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | x − y = k (k ≠ 0 fixed), x m₁-full, y m₂-full: finitely many with max(\|x\|, \|y\|) ≤ (K_n\|k\|^{2+ε})^{1/η} if 1/m₁ + 1/m₂ < 1; infinitely many iff (m₁, m₂) = (2, 2). Example: n and n + 1, one cube-full and the other powerful, only below tower(3, 150)^36 | finite side CONDITIONAL on AbcInequalityRationals.lean (qualitatively KNOWN-IMPLICATION); (2, 2) side KNOWN (McDaniel; Mollin–Walsh) |
| Thm 2 | Erdős–Mollin–Walsh: n and n² − 1 both powerful ⇒ n < tower(3, 126)^8; so three consecutive powerful numbers lie below this bound. Each hypothesis alone holds infinitely often | CONDITIONAL on AbcInequalityRationals.lean |
| Thm 3 | Coprime a + b = c with a, b, c of fullness m₁, m₂, m₃: if 1/m₁ + 1/m₂ + 1/m₃ < 1, then max ≤ tower(3, 582)^1764, uniformly over all such types. Euclidean (3, 3, 3) infinite (Nitaj, Cohn); (2, 4, 4) and (2, 3, 6) via Cohn-type rank seeds (not checked); spherical types infinite | (a) CONDITIONAL; (b), (c) KNOWN |
| Cor | Fermat–Catalan with explicit uniform value bound tower(3, 582)^1764 | CONDITIONAL; qualitatively KNOWN-IMPLICATION |
| §4 | Binary forms G(u, v) m-full: hyperbolic types finite (cond. AbcInequalityFields via effective Orbifold Mordell); Euclidean (2,2,2,2), (3,3,3), (2,4,4), (2,3,6) tied to ranks of twist families, OPEN; spherical quadratic forms: Campana points exist and are dense (Mitankin–Nakahara–Streeter) | map; cited |
| §5 | Consistency: every known infinite family sits at Σ 1/m_i ≥ 1, where the announced inequality is vacuous; no tension | checked |

## Known versus new

Known:
- abc ⇒ finitely many three consecutive powerful numbers, and abc ⇒ Fermat–Catalan;
- infinitude of powerful differences (McDaniel, Mollin–Walsh) and of coprime cube-full triples (Nitaj, Cohn);
- spherical parametrisations (Beukers).

New here:
- explicit numerical bounds from the announced constants, with the optimal choice of ε among the announced ones;
- a single uniform bound for all hyperbolic three-term types;
- the exact finite/infinite dichotomies stated as one table, matching the affine and projective orbifold thresholds of the companion packages.

## Weakest step

Section 4, hyperbolic row: the effective bound for binary forms passes through a Belyi map whose constants are not written out (inherited from EffectiveOrbifoldMordellAndNonSpecialSurfaces). Theorems 1–3 use only the rational abc and are fully explicit.

## Open questions

1. Euclidean types (2, 4, 4) and (2, 3, 6) for coprime a + b = c: are there infinitely many solutions? A positive-rank seed curve would suffice.
2. Quartic forms with squarefull values (type (2, 2, 2, 2)): is existence decidable relative to ranks of quadratic twists?
3. Erdős–Mollin–Walsh unconditionally.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
- P. Erdős; R. A. Mollin and P. G. Walsh; W. L. McDaniel; A. Nitaj; J. H. E. Cohn; F. Beukers; N. Elkies; M. Langevin; V. Mitankin, M. Nakahara and S. Streeter.
- Companion packages: PowerfulValuesOfQuadraticsAndPellSeeds; PowerfulPolynomialValuesDecidabilityBoundary; EffectiveOrbifoldMordellAndNonSpecialSurfaces.
