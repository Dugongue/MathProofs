# Genus-one point problems of period prime to the degree are many-one invariant under finite extensions of number fields

**Status: written proof, not independently audited.** Unconditional. No hypothesis on Ш is used.

## Summary

Over every number field K the genus-one hub g_K is one c.e. Turing degree: ranks, genus-one points, curves, two-unknown equations, BLIN_3, surfaces of general type. It is monotone in K (TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField). That monotonicity was a Turing reduction through the rank function and the trace, and a many-one version was recorded as not obtained. This package gives the many-one and truth-table form wherever the period of the curve is prime to the degree of the extension, and isolates the exact obstruction everywhere else.

Let GO^{[m]}(K) be the genus-one point problem for curves given with a K-rational divisor of degree m, so of period dividing m: double covers (m = 2), plane cubics (m = 3), intersections of two quadrics (m = 4), and so on. Let L ⊇ K have degree d.

**Theorem 1 (many-one transfer).** If gcd(m, d) = 1, then C(K) ≠ ∅ ⇔ C(L) ≠ ∅ for every C of period dividing m. Hence GO^{[m]}(K) ≤_m GO^{[m]}(L) by base change. On curves defined over K, the problem over L coincides with the problem over K, a partial reverse direction. The proof uses restriction–corestriction.

**Theorem 2 (two coprime extensions).** If [L_1:K] and [L_2:K] are coprime, then C(K) ≠ ∅ ⇔ C(L_1) ≠ ∅ and C(L_2) ≠ ∅, for every genus-one C. This is an index argument.

**Theorem 3 (primary decomposition).** C(K) ≠ ∅ iff each q-primary torsor Pic^{e_q}_C has a K-point. For L ⊇ K, all primes not dividing d collapse into one many-one query over L. Every obstruction to GO(K) ≤_m GO(L) lies in the finite group ker(H^1(K, J) → H^1(L, J)), killed by d.

**Theorem 4 (ranks by truth table, from one prime and one field).** For every prime q:
- RANK(K) ≤_tt GO^{[q]}(K), via q-coverings, computable over every K;
- for every q ∤ [L:K], RANK(K) ≤_tt GO^{[q]}(L).

So every member of the hub over K is truth-table reducible to one fixed c.e. set of the hub over L. The earlier reduction was a Turing reduction to the rank function.

**Corollaries.**
- **Hardness transfer.** If GO^{[q]}(K) is undecidable or Σ⁰₁-complete, so is GO^{[q]}(L) for every L with q ∤ [L:K].
- **Decidability descent.** Decidability of GO^{[q]}(L) gives g_K = 0.
- **Each prime period carries the hub.** GO^{[q]}(K) ≡_T g_K for each q.
- **Ш.** For q ∤ [L:K], Ш(E/K)[q^∞] injects into Ш(E/L)[q^∞]. So infinite q-primary Ш over K stays infinite over L, and the "infinite Ш at every prime" set B_K pushes into L at every prime not dividing the degree.

## What changed versus earlier packages

- **TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField**: its monotonicity RANK(K) ≤_1q RANK(L) through the trace becomes a truth-table reduction into the single set GO^{[q]}(L). Its "many-one GO(K) ≤_m GO(L): not obtained" is resolved on every period class prime to the degree, and the remaining obstruction is identified as ker(H^1(K, J) → H^1(L, J)).
- **GenusOneLayerTuringEquivalencesAndHypothesisLadder** (over ℚ: truth-table reductions of RANK to G1^{(n)} for n = 2, 3, 4): extended to every number field and every prime period, and across fields.
- **TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime**: its consistency remark (Ш[p^∞] injects for p ∤ [L:K]) is proved and used for hardness transfer.

## Open questions

1. GO(K) ≤_m GO(L) when the period shares primes with [L:K]. The kernel ker(H^1(K, J)[q^∞] → H^1(L, J)) is the only obstruction.
2. The reverse direction g_L ≤_T g_K for curves over L not defined over K. Ranks over L are ranks of Weil restrictions, which are abelian varieties over K.
3. Many-one comparisons between different prime periods over one field: is GO^{[2]}(K) ≡_m GO^{[3]}(K)?

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971), used through the hub package. J. W. S. Cassels; J. E. Cremona, T. A. Fisher, C. O'Neil, D. Simon, M. Stoll (explicit n-descent); S. Lichtenbaum (period and index); J.-P. Serre; J. Neukirch, A. Schmidt, K. Wingberg.

Files: [Proof.md](Proof.md).
