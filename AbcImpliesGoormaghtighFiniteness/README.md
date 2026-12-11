# abc implies that Goormaghtigh's equation has only finitely many solutions, lengths three and four included

**Status: written proof, not independently audited. CONDITIONAL on an abc inequality (any exponent η < 19/18 with some constant K). The explicit box uses the announced abc inequality of Alpöge and coauthor (a named input, statement announced without proof). Goormaghtigh's conjecture itself is not proved.**

## Problem

Goormaghtigh's conjecture (Diophantine equations section of the list of unsolved problems): the only solutions of

  (x^m − 1)/(x − 1) = (y^n − 1)/(y − 1),  y > x ≥ 2, m > n ≥ 3

are (x, y, m, n) = (2, 5, 5, 3) and (2, 90, 13, 3), i.e. 31 and 8191 are the only numbers that are repunits of length at least 3 in two bases. It is not known unconditionally that there are finitely many solutions. The best conditional statement we found in the literature (C. Pomerance's argument, as corrected in arXiv 2410.03677v3, October 2026) gives finiteness under abc only when neither representation has length three or four, i.e. n ≥ 5. Both known solutions have n = 3.

## Main results

| # | Statement | Status |
|---|---|---|
| Thm 1 | n = 3, m ≥ 6: from (x−1)(2y+1)² + (3x+1) = 4x^m, abc(η, K) with η < 12/11 gives x^{m − η(m+5)/2} ≤ 26^η K, so x and m are bounded | CONDITIONAL on abc(η, K) |
| Thm 2 | n ≥ 4: from y^n(x−1) + (y−x) = x^m(y−1), keeping the factor y − 1, abc(η, K) with η < 19/18 gives x^{E} ≤ 2K with E = m − 2η − (3η−1)(m−1)/(n−1) ≥ 19/3 − 6η > 0 | CONDITIONAL on abc(η, K) |
| Thm 3 | abc(η, K) for one η < 19/18 implies finitely many solutions, with explicit bounds in K; so abc implies finitely many Goormaghtigh numbers and primes (no extra input for primes) | CONDITIONAL; uses Makowski–Schinzel (m ≤ 5) unconditionally |
| Cor 3 | Under the announced `AbcInequalityRationals` at k = 18 (η = 20/19, K₁₈ = tower(3, 306)): every solution has x ≤ (2K₁₈)^57 and m ≤ (57/16)(log₂(2K₁₈) + 3); the conjecture is equivalent to a bounded check, hence decidable | CONDITIONAL on the named announced input |
| Prop 5 | Every solution with n = 3 gives an abc triple of quality ≥ 2m/(m + 14.41); so a solution with n = 3, m ≥ 64 would beat the largest known abc quality (Reyssat, 1.6299…) | PROVED (unconditional; the "largest known" part is empirical) |

Sanity check: the known solution (2, 90, 13, 3) gives 181² + 7 = 2^15, an abc triple of quality ≈ 1.3266.

## Comparison with the literature

| Case | Known | Here | Status |
|---|---|---|---|
| n ≥ 5 | abc ⇒ finitely many (Pomerance's argument, arXiv 2410.03677v3), ineffective form | explicit bounds; threshold η < 19/18 | CONDITIONAL |
| n = 4 | unconditional only for special (m, n): m = 5 (Bennett–Garbuz–Marten), gcd(m−1, 3) > 1 with m ≤ 50, (m−1)/(n−1) = 3; no conditional finiteness found | abc ⇒ finitely many | CONDITIONAL, new as far as we found |
| n = 3 | unconditional for m odd (Yuan 2005; Bennett–Gherga–Kreso), m ≤ 5 (Makowski–Schinzel), m ∈ {6, 8} (Bennett–Garbuz–Marten); m even open; no conditional finiteness found | abc ⇒ m and x bounded | CONDITIONAL, new as far as we found |
| Whole equation | finiteness open; under abc open because of n = 3, 4 | abc ⇒ finite; announced explicit abc ⇒ explicit box | CONDITIONAL |
| Goormaghtigh primes | abc + Bennett–Gherga–Kreso ⇒ finite (arXiv 2410.03677) | abc alone ⇒ finite | CONDITIONAL |

Why the published argument stops at n ≥ 5: it bounds the largest term only by x^m and the radical by x²y³. Keeping the factor y − 1 of the largest term (it cancels against the radical) recovers n = 4; for n = 3 the right triple is a different one, obtained by completing the square in y² + y + 1, in which y enters the radical only once while x^m stays the largest term. A related remark in the literature (that complete lists of solutions need an explicit abc of Baker's type) is about complete lists, not finiteness; finiteness needs only one ε-abc inequality.

## Logical form

The conjecture is Π⁰₁. Finiteness is a priori Σ⁰₂. Under abc with an explicit constant it becomes provable, and the conjecture becomes a bounded statement; with the announced constant the bound is a tower of exponentials and the check is not feasible.

## Open questions

- Unconditional finiteness for n = 3 with m even, or for n = 4: the abc step is the only non-classical input here, and the n = 3 triple shows that any solution with m ≥ 64 is an abc triple of record quality.
- A feasible bound: an explicit abc inequality with a moderate constant at one exponent below 19/18 (for example Baker's explicit form) would turn Corollary 3 into a computation.
- The two-coefficient version a·(x^m − 1)/(x − 1) = b·(y^n − 1)/(y − 1) (Bugeaud–Shorey): the same triples work, with the radical multiplied by rad(ab); the n = 3 triple needs a different completion of the square when b ≠ 1.

## Credits

R. Goormaghtigh (1917); A. Makowski and A. Schinzel, Mathesis 68 (1959); H. Davenport, D. J. Lewis and A. Schinzel, Quart. J. Math. Oxford 12 (1961); P. Yuan, J. Number Theory 112 (2005); Y. Bugeaud and T. N. Shorey, Pacific J. Math. 207 (2002); M. A. Bennett, B. Garbuz and A. Marten, Publ. Math. Debrecen 96 (2020); M. A. Bennett, A. Gherga and D. Kreso, Trans. Amer. Math. Soc. 373 (2020); J. Grantham, arXiv 2410.03677 (v3), with the abc argument credited there to C. Pomerance; J. Oesterlé and D. W. Masser (abc conjecture); E. Reyssat (abc triple). L. Alpöge and coauthor, announced statements (December 2026), used only in Corollary 3. Builds on repository packages VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc and ConditionalLiteratureDischargedByAnnouncedStatements.

Proofs: [Proof.md](Proof.md).
