# PowerfulValuesOfQuadraticsAndPellSeeds

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

Conditionally on the abc inequality over number fields announced in December 2026 by L. Alpöge and a coauthor (released without proof), "is F(t) m-full for some integer t" is decided for every polynomial F except one Euclidean type. Its basic case is: **is a quadratic polynomial ever powerful?** This package studies that residue. It gives:
- an exact criterion in terms of Pell units (unconditional);
- explicit sufficient criteria, one of them decidable;
- the local–global conjecture the question reduces to;
- a proof, using the announced abc, that every system of m-full conditions on one integer unknown has this same residue.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Seed theorem: apart from an explicit finite sporadic set, F(t) = at² + bt + c is powerful for some t iff there is a "good seed" t₀. A good seed: local conditions at primes dividing 2a·disc; aF(t₀) > 0 non-square; the norm-1 Pell unit of Z[√(κF(t₀))] has √-coefficient coprime to the primes dividing F(t₀) exactly once. Then there are infinitely many t, ≫ log x of them up to x. | PROVED, unconditional (generalises De Koninck–Doyon–Luca, Prop. 2) |
| Cor 1.2 | Exact obstruction: with no local obstruction, P(F) = ∅ iff every admissible value has an Ankeny–Artin–Chowla-type congruence (unit ≡ rational mod p√d) at one of its simple primes | PROVED |
| Thm 2 | Richaud–Degert seeds: if the congruences "v_p(F(t)) ≠ 1 at bad primes" and "Δ \| 2X(t)" have a common solution class, P(F) is infinite. Decidable criterion; covers t² ± 1, t² ± 2, (t + 2)(t − 1), …; fails exactly when an odd bad prime has v_p(Δ) − v_p(κ) = 1 | PROVED, unconditional |
| Thm 3 | Every good seed comes from a divisor e of 1 − Δs² (s = unit coefficient), so the problem is "divisors of a quadratic in progressions" | PROVED, unconditional |
| Conj LG | P(F) ≠ ∅ iff locally solvable at the primes dividing 2a·disc. For t² + k this is the conjecture of De Koninck–Doyon–Luca. LG implies decidability. | OPEN; heuristic: every non-constant Brauer class is prolific for Campana points, so no Brauer–Manin obstruction is expected |
| Thm 4 | Systems "F_i(t) m_i-full" on one unknown: general-type combined types finite and computable; types ∅, (μ) decided by local conditions; type (2, 2) equals PV_2 of one quadratic with congruences | (a) CONDITIONAL on AbcInequalityFields.lean; (b), (c) PROVED |
| §6 | Few unknowns: PV_2 is a 3-unknown equation F(t) = x²y³ on a rational Campana-special surface; it would be decided by decidability of 3-unknown equations. Degree sets: no consequence | remarks |

## Known versus new

Known:
- the Pell mechanism for t² + k, and density-one existence (De Koninck–Doyon–Luca 2011);
- every integer is a difference of powerful numbers infinitely often (McDaniel; Mollin–Walsh);
- the Campana Brauer–Manin framework (Mitankin–Nakahara–Streeter).

New here:
- the exact seed criterion for all quadratics, with only the exactly-once primes mattering;
- the reading of the obstruction as an Ankeny–Artin–Chowla-type congruence;
- the decidable Richaud–Degert criterion;
- the divisor parametrisation of all seeds;
- the general local–global conjecture;
- the statement that the abc-decided map of one-variable m-full systems has exactly this residue.

## Weakest step

Theorem 4(a) inherits the explicit height comparison (Belyi map) of the companion package, whose constants are not written out. Theorems 1–3 are elementary. The decidability of PV_2 itself is **not** proved: it is equivalent to Conjecture LG, up to Theorem 1.

## Open questions

1. Conjecture LG. Even for all t² + k it is open: the density-one result does not cover every k.
2. Is there a seed family, like Theorem 3 with s ranging over B-smooth numbers, that provably meets every local class?
3. Number-field version of Theorem 1 over O_K (unit rank ≥ 1): expected, not written out.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
- J.-M. De Koninck, N. Doyon, F. Luca (J. Integer Seq. 2011).
- V. Mitankin, M. Nakahara, S. Streeter (arXiv:2209.15582).
- N. C. Ankeny, E. Artin, S. Chowla; C. Richaud; G. Degert; R. A. Mollin, P. G. Walsh; W. L. McDaniel; F. Campana.
- Companion packages: PowerfulPolynomialValuesDecidabilityBoundary; EffectiveOrbifoldMordellAndNonSpecialSurfaces.
