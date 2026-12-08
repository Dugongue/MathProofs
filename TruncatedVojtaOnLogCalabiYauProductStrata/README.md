# TruncatedVojtaOnLogCalabiYauProductStrata

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

H_n asks whether a linear system over Z together with n product constraints l·l' = l'' has an integer solution. Under the normal form, a stratum is a system of e quadrics in s unknowns. The residual strata of H_3 have e = 2 and s = 4, 5, 6.

This package asks what the explicit Vojta inequality with truncated counting function can do on these strata. That inequality was announced in December 2026 by L. Alpöge and a coauthor (VojtaConjecture.lean, Lean statement released without proof).

Answers:
- No statement in the announced Vojta family decides any generic stratum with 2e ≤ s. In particular none of the H_3 strata of dimension 2, 3 or 4 is decided.
- On the log Calabi–Yau product × Pell stratum, the truncated inequality yields a uniform radical inequality.
- The same stratum becomes decidable once both product factors carry a Campana condition.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Complete intersection of e quadrics in A^s: κ̄ ≤ κ(K + D) ≤ sign of (2e − s). If 2e ≤ s and the compactified pair is log canonical, there is **no fibration over a base of any dimension with a general-type Campana orbifold base**. So abc / orbifold Mordell, the truncated inequality and log Lang–Vojta all give nothing on an open set | PROVED, given the cited canonical bundle formula for lc-trivial fibrations (Ambro; Fujino–Gongyo) |
| 1.2 | Exact generic boundary: the announced Vojta family decides generic strata only when 2e > s. The H_3 strata (2,4), (2,5), (2,6) are all undecided; this settles the 3- and 4-dimensional generic H_3 strata (open question in OrbifoldFibrationsOfThreeProductSurfaces) | CONDITIONAL only through the cited formula |
| 1.3 | 3 ≤ m*(H) ≤ 99 is unchanged by the whole announced Vojta / Bombieri–Lang family | follows |
| 2.1 | **Radical inequality on product × Pell** (pq = ar + bt + c, r² − dt² = up + vq + w). Off an explicit curve Z_ε, every integral point satisfies max(\|r\|, \|t\|, min(\|p\|, \|q\|)) ≤ C_ε · rad(pq) · max(\|p\|,\|q\|,\|r\|,\|t\|)^ε. Proof: truncated Vojta on the dP4 blown up at the two boundary vertices, with Ẽ_p + Ẽ_q ≡ −K' big | CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`) |
| 2.2 | Consistency: the dense Pell family (1, x_j, x_j, y_j) lies on an exceptional curve and satisfies the inequality anyway, by abc | PROVED |
| 2.3 | **Product × Pell with p and q both m-full** (any m ≥ 2; inside H_9): integral points lie on an explicit curve or have explicitly bounded height. No curve fibration has a general-type base, so the two-dimensional truncated inequality is essential | CONDITIONAL on `vojtaExplicit` |
| 2.4 | A Campana condition on p alone gives nothing: the divisor is not big, and p = 1 carries infinitely many solutions | PROVED |
| 2.5 | p, q perfect squares (inside H_5): a log-general-type double cover, decided by log Lang–Vojta without truncation | CONDITIONAL on BombieriLangHeights.lean (`LogarithmicHeights.Special`) |

## Known versus new

Known:
- the canonical bundle formula and b-nefness of moduli parts (Ambro; Fujino–Gongyo);
- Campana's orbifold bases;
- Vojta's conjecture implies Campana-point degeneracy (Abramovich–Várilly-Alvarado);
- log Calabi–Yau geometry of the product × Pell surface (earlier packages).

New, as far as we found:
- the exclusion of general-type orbifold bases of every dimension for log canonical log Fano and log Calabi–Yau product strata, which gives the exact generic boundary 2e > s;
- the uniform radical inequality on product × Pell;
- the Campana-on-both-factors decidability and its failure for one factor.

## Weakest step

1. Theorem 1.1(b) compares Campana's inf-multiplicities with the discriminant of the canonical bundle formula on a neat model. This is standard and sketched, not re-proved. Degenerate (non-log-canonical) strata are not covered.
2. The computation of the Weil-function modulus from the Lean atlas (effective Nullstellensatz) is not written out. The exceptional curves are explicit but enormous.
3. The dP4 is assumed smooth (the generic product × Pell instance).

## Open questions

1. Non-log-canonical (degenerate) H_3 strata of dimension 3 and 4: can they carry a general-type orbifold fibration?
2. Is the uniform radical inequality 2.1 derivable from abc alone, e.g. by a uniform version of abc over Q(√d) applied fibrewise?
3. The least product count of a Campana condition that makes a log Calabi–Yau H_3 stratum decidable: 2.3 gives 9. Can one gadget on a mixed product, such as pq itself, do it?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. F. Ambro; O. Fujino and Y. Gongyo; F. Campana; D. Abramovich and A. Várilly-Alvarado; S. Iitaka. Companion packages: CampanaPointsOnPlaneOrbifoldsInSixProductSystems, OrbifoldFibrationsOfThreeProductSurfaces, SpecialStrataOfThreeProductAndBilinearSystems, ThreeProductSystemsStrata, IntegralPointsInManyUnknownsUnderAnnouncedLangVojta, PointsOffSpecialSubvarietiesDecidable.

Full proofs: [Proof.md](Proof.md).
