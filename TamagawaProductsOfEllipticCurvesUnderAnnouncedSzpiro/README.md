# TamagawaProductsOfEllipticCurvesUnderAnnouncedSzpiro

**Status: informal, not independently audited.**

**Label.** Results marked "given 8" hold given the 41 announced statements (Alpöge, Dec 2026; proofs not public), and use only statement 8, `SzpiroConjectureSharp.lean`, clause `OverRationals`, first conjunct: max(|c₄|³, c₆², 1728|Δ|) ≤ B¹². The derivations are proved. Results marked "unconditional" need nothing announced.

## Setting

E/Q is an elliptic curve with conductor N, minimal discriminant Δ and Tamagawa product c(E) = ∏_p c_p. The Lean clause `OverRationals` has three conjuncts: the Szpiro-type bound above, a Faltings-height bound, and a Tamagawa bound c(E) ≤ (2k)^{2^k} B^{12/k} for every k ≥ 1. Here B = 6(K(36N)^{1+ε})^{1/(2(1−5ε))}, ε = 1/(n+6), K = tower(3, 12n + 150).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **The Tamagawa clause is redundant.** Unconditionally, c(E) ≤ (2k)^{2^k}·\|Δ\|^{1/k} for every k ≥ 1. With 1728\|Δ\| ≤ B¹² this gives the announced Tamagawa conjunct exactly, constant (2k)^{2^k} included, which suggests this is how it was derived | PROVED, unconditional (lemma); redundancy is a comparison of clauses |
| 2 | **Ogg bound.** Unconditionally, c_p ≤ m_p = v_p(Δ) − f_p + 1 ≤ v_p(Δ) at every bad prime, with f_p the conductor exponent | PROVED from Ogg–Saito's formula and Kodaira–Néron (cited by name) |
| 3 | **Sharp-order upper bound.** log c(E) ≤ (log 6 + o(1))·log N / log log N as N → ∞. In particular c(E) ≤ C_ε N^ε with C_ε explicit (tower-type) | PROVED given 8 |
| 4 | **Matching lower bound.** For D = ∏_{3≤p≤y} p, the twist E_D: y² = x³ − D²x has c_p = 4 at every p \| D and conductor ≤ 2⁸D². Hence log c(E) ≥ (log 2 − o(1))·log N / log log N for infinitely many E | PROVED, unconditional |
| 5 | **Window.** Given 8, log 2 ≤ limsup_{E} log c(E)/(log N/log log N) ≤ log 6. The upper constant log 6 is the optimum of the linear programme "conductor budget log N, discriminant budget (6+δ) log N", attained only by I₆-reduction at about log N/log log N primes | 3 + 4; LP optimality PROVED (elementary) |
| 6 | Without 8, the derivable bound is only log c(E) = O((log N)²/log log N), from c_p ≤ v_p and any effective polynomial bound log\|Δ\| ≤ N^{O(1)} | PROVED, conditional only on the cited effective Szpiro-type bound (by name: modular-degree / Baker routes, not opened); better unconditional bounds: not known to us |

## Corollaries

- In the BSD quotient, the Tamagawa factor is N^{O(1/log log N)} given 8. So it cannot account for more than a subpolynomial part of L^{(r)}(E,1)/Ω_E.
- The repository package ExistenceOfEllipticCurvesWithGivenConductorIsInNP lists all E of conductor N with N^ε NP-oracle queries. Each listed curve now carries an explicit subpolynomial Tamagawa product, computable from the certificate (Tate's algorithm).

## Prior art

That Szpiro's conjecture implies c(E) ≪ N^ε is folklore (stated by Hindry in work on the difficulty of computing Mordell–Weil groups; cited by name, not opened). To our knowledge, the two-sided order exp(Θ(log N/log log N)), the explicit window [log 2, log 6] and the observation that the announced Tamagawa clause follows from the discriminant clause by an elementary lemma are not in the literature. Earlier repository packages on the announced Szpiro statement (AnnouncedVojtaAbcSzpiroRothRedundancies, SharpMordellClausesAbcHallAndOptimality) did not treat the Tamagawa clause.

## Open questions

1. Determine limsup log c(E)/(log N/log log N) given 8. Is it log 6, which needs curves with split I₆ reduction at almost all bad primes and a Szpiro-extremal discriminant, or log 2?
2. The number-field version through `OverField` (slope 6 + 1/(m+1) with the root-discriminant term): same proof, normalisations to be checked.

## Credits

Statement: L. Alpöge and coauthor (announced Dec 2026). Classical inputs: Kodaira, Néron, Ogg, Saito (Ogg's formula in all residue characteristics), Tate's algorithm.
