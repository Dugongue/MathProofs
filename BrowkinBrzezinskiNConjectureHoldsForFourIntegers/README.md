# The Browkin–Brzeziński n-conjecture holds for four integers

Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.

## Summary

The Wikipedia list has the entry "n conjecture: a generalization of the abc conjecture to more than three integers". Browkin and Brzeziński (1994) conjectured that if a_1 + … + a_n = 0 with gcd 1 and no vanishing subsum, then max|a_i| ≪_ε rad(a_1⋯a_n)^{2n−5+ε}. The case n = 3 is abc. We prove the case **n = 4** (exponent 3) from Vojta's conjecture (statement 24), which is now a theorem.

Vojta's inequality on the plane with the four lines a_i = 0 gives exponent 1 + ε, but only off a finite union of curves Z_ε. The exceptional set is not explicit, so the whole question is what happens on an arbitrary curve. On a curve of degree e and genus g, meeting the four lines in s points, Vojta's inequality gives exponent e/(2g − 2 + s). A Wronskian argument (Voloch; Brownawell–Masser), proved here in full, shows e ≤ 3(2g − 2 + s) for every curve except the seven lines a_i = 0 and a_i + a_j = 0, which the hypotheses exclude. For n = 4 the Wronskian constant (n−1)(n−2)/2 equals 2n − 5, and that coincidence is why the method closes exactly at n = 4.

## Main theorems

**Theorem 1.** For every ε > 0 there is C(ε) such that every quadruple of integers with a_1 + a_2 + a_3 + a_4 = 0, gcd(a_1, a_2, a_3, a_4) = 1 and no vanishing subsum satisfies
  max|a_i| ≤ C(ε) · rad(a_1a_2a_3a_4)^{3+ε}.

**Theorem 2.** Off finitely many plane curves the exponent is 1 + ε. On each such curve it is e/(2g − 2 + s) + ε, and this is ≤ 3 + ε (Lemma 2.1 and Corollary 2.2 of Proof.md). The exponent 3 is attained by the Browkin–Brzeziński families, so Theorem 1 is sharp.

## Table

| entry | status before | ours | basis |
|---|---|---|---|
| n conjecture, n = 3 | = abc (statement 4) | not repackaged | statement 4 |
| n conjecture, n = 4 (exponent 3) | open; earlier noted "Vojta gives 1+ε off an unexplicit Z, Z contains the extremal curves" | **SOLVED** | VojtaConjecture (24) on P² and on curves + Wronskian bound e ≤ 3(2g−2+s) |
| n conjecture, n ≥ 5 | open | NOT REACHED: Z has components of dimension ≥ 2, and the curve constant (n−1)(n−2)/2 exceeds 2n−5 | — |
| strong n conjecture (pairwise coprime, exponent 1+ε), n = 4 | open | PARTIAL: holds off finitely many curves | VojtaConjecture (24) |

## Known vs new

Known: Vojta (1998) observed that his conjecture gives the n-term abc inequality with exponent 1 + ε outside a Zariski-closed exceptional set; Voloch and Brownawell–Masser proved the function-field S-unit bound. New here: closing the exceptional set for n = 4. Each exceptional curve is controlled by Vojta's inequality on its normalisation together with the Wronskian bound, which yields exactly the Browkin–Brzeziński exponent 2n − 5 = 3. So the n = 4 case of the list entry is settled.

## Weakest step

Step 2 of §3 bounds the truncated counting function on the normalised curve by log rad(a_1a_2a_3a_4), via a regular model and a finite set of excluded primes. It is standard but is written at the level of model-theoretic local heights, not fully expanded. C(ε) is not computed, because the exceptional set in the clean form of statement 24 is not explicit.

## Open questions

1. n = 5: is there a function-field bound H ≤ 5(2g − 2 + |S|) for nondegenerate five-term sums on curves, and a corresponding bound for surfaces in P³ with five planes? Either one is the missing piece.
2. The strong (pairwise coprime) form for n = 4 on the curves with e > 2g − 2 + s.
3. An explicit C(ε) from the explicit clause of statement 24.

## Credits

J. Browkin and J. Brzeziński (Math. Comp. 62 (1994)); P. Vojta (IMRN 1998); J. F. Voloch (Bol. Soc. Brasil. Mat. 16 (1985)); W. D. Brownawell and D. W. Masser (Math. Proc. Cambridge Philos. Soc. 100 (1986)); R. C. Mason. Alpöge et al. (Dec 2026), VojtaConjecture.
