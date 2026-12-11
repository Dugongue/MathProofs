# ManyOneHilbertTenthOverQWithEightyThreeUnknowns

**Every c.e. set is a many-one image of Hilbert's tenth problem over ℚ in 83 unknowns. So HTP_n(ℚ) is Σ⁰₁-complete, creative and computably isomorphic to the halting set, for every n ≥ 83.**

## Summary

Sun–Xie (Hexagon 2612.00568) represent every c.e. set with three integer unknowns and one natural-number unknown. Sun–Li (Hexagon 2612.00115) define ℤ in ℚ with 19 unknowns. A sign gadget fixes the natural-number unknown with three rational unknowns: for an integer z, z ≥ 0 iff 4z + 1 is a sum of three rational squares (Gauss–Legendre). Each of the four integer unknowns then costs 1 + 19 rational unknowns, and the total is 4·20 + 3 = 83. The reduction is many-one, so the result is Σ⁰₁-completeness, not only undecidability. Sun's HTP_27(ℚ) (arXiv:2610.20691) is proved by a Turing reduction that runs an infinite sequence of queries with an ineffective cut-off, so it does not give completeness. The same template gives 4k + 7 unknowns over any formally real field in which ℤ is Diophantine with k unknowns. On inputs that avoid the pointwise 2-converse, the repository's count drops from 297 to 111. Two transfers follow: the primes are the positive values of an integer polynomial on ℤ⁶, and bilinear systems over ℚ with r left unknowns are undecidable for r ≥ 28 and Σ⁰₁-complete for r ≥ 84 (previously r ≥ 109).

## Main theorems

- **Theorem 2.1.** K formally real, ℤ Diophantine in K with k unknowns ⇒ for every c.e. A ⊆ ℕ there is G_A ∈ ℤ[a, u_1..u_{4k+7}] with a ∈ A ⇔ ∃u ∈ K^{4k+7} G_A(a, u) = 0.
- **Corollary 2.2.** HTP_n(ℚ) is Σ⁰₁-complete for n ≥ 83.
- **Corollary 2.3.** Without the pointwise 2-converse (26-unknown definition of the earlier package): n ≥ 111.
- **Corollary 2.4.** Totally real K: n ≥ 4k_K + 7. For non-real K: n ≥ 5(k_K + 1).
- **Proposition 3.1.** A ∖ {0} = ℤ_{>0} ∩ g_A(ℤ⁶) with g_A = a − (a²+1)Q_A²; the primes are the positive values of a polynomial on ℤ⁶.
- **Corollary 4.2.** HTP_n(K) ≤_1 BLIN_{n+1}(K) over every field of characteristic 0, so BLIN_r(ℚ) is undecidable for r ≥ 28 and Σ⁰₁-complete for r ≥ 84.

## Relation to the literature

- Z.-W. Sun and J. Xie, Hexagon 2612.00568: HTP undecidable with 4 unknowns over ℕ and 5 over ℤ. Mixed form ℤ³ × ℕ, Proposition 9.3. Used as a black box.
- Z.-W. Sun and Y. Li, Hexagon 2612.00115: ℤ is Diophantine over ℚ with 19 unknowns. Black box.
- Z.-W. Sun, arXiv:2610.20691v5: HTP_27(ℚ) is undecidable, via a Turing reduction. Our 83 is larger but many-one. It is open whether HTP_27(ℚ) is Σ⁰₁-complete.
- Z.-W. Sun, Hexagon 2612.00791: ℚ ∖ ℤ is Diophantine with 4 unknowns, and the ∀⁴∃⁴ theory of ℚ is undecidable. Not improved here.
- Bhargava–Burungale (arXiv:2611.16130; totally real fields arXiv:2612.08971): ℤ is Diophantine in ℚ and in totally real fields.
- Repository packages: BhargavaBurungalePredicateRemovesTheTwoConverseFromTheTwentySixUnknownDefinition (26 unknowns, HTP_297(ℚ)); OneCertificateForAllRelationsGivesUnconditionalUnknownCountOverQ (3805 with Sun–Xie, on Bhargava–Burungale alone).

## Results

| Statement | Status |
|---|---|
| Sign gadget: z ∈ ℤ, z ≥ 0 ⇔ 4z+1 is a sum of 3 squares in a formally real K | PROVED |
| Theorem 2.1 (4k + 7 unknowns) | PROVED, given Sun–Xie Thm 1.1 |
| HTP_n(ℚ) Σ⁰₁-complete, n ≥ 83 | PROVED, given Sun–Xie and Sun–Li (preprints) |
| Same without the pointwise 2-converse, n ≥ 111 | PROVED, given Sun–Xie and the 26-unknown package (itself conditional on its stated inputs) |
| Primes = positive values of a polynomial on ℤ⁶ | PROVED, given Sun–Xie |
| HTP_n(K) ≤_1 BLIN_{n+1}(K); BLIN_r(ℚ) undecidable r ≥ 28, complete r ≥ 84 | PROVED, given Sun 2610.20691 and Corollary 2.2 |
| A rational terminal certificate in Sun–Xie needs no ℤ-test | KILLED (§5.1): it certifies equalities but not divisibilities |
| One polynomial integrality test for two rationals | KILLED (§5.2) under a non-degeneracy condition: Chebotarev and Hensel give non-integral points with integral value |
| Recount of the product threshold m* and the quadratic-system threshold from Sun–Xie | NOT POSSIBLE: Sun–Xie's polynomial is not explicit (no degree or monomial count) |
| Many-one completeness of HTP_n(ℚ) for 27 ≤ n ≤ 82 | OPEN |

Status: written proof, not independently audited.

## Open questions

1. Is HTP_27(ℚ) Σ⁰₁-complete? A many-one version of Sun's reduction would need one query in place of the infinite sequence of cut-off boxes.
2. Can integrality of the four Sun–Xie unknowns be certified by fewer than four ℤ-tests over ℚ? §5.2 rules out a single polynomial test, but not existential compressions.
3. Is BLIN_r(ℚ) decidable for some 4 ≤ r ≤ 27?
4. Can the primes be the positive values of a polynomial on ℤ⁵?

## Credits

Z.-W. Sun and J. Xie (Hexagon 2612.00568); Z.-W. Sun and Y. Li (Hexagon 2612.00115); Z.-W. Sun (arXiv:2610.20691, Hexagon 2612.00791); M. Bhargava and A. Burungale (arXiv:2611.16130, 2612.08971); H. Putnam (positive-value trick); Gauss–Legendre three-square theorem; J. Myhill (isomorphism theorem).
