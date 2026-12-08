# Effective Mahler bounds for fractional parts of (p/q)^N, and the ideal Waring formula

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

Mahler (1957) proved, from Ridout's p-adic Thue–Siegel–Roth theorem, that for coprime integers p > q ≥ 2 and every
ε > 0 the distance to the nearest integer satisfies ‖(p/q)^N‖ > e^{-εN} for all N ≥ N₀(p, q, ε). His N₀ is not
effective. For p/q = 3/2 and ε < log(4/3) this is exactly what the ideal Waring formula

  g(k) = 2^k + ⌊(3/2)^k⌋ − 2

needs: by Dickson, Pillai, Rubugunday, Niven, Chen and Balasubramanian–Deshouillers–Dress the formula holds for every
k with 2^k{(3/2)^k} + ⌊(3/2)^k⌋ ≤ 2^k, and Kubina–Wunderlich (1990) checked that inequality for all
k ≤ 471 600 000. Unconditional effective bounds (Beukers; Dubickas; Habsieger; Zudilin, ‖(3/2)^k‖ > 0.5770^k for
large k) stop well below the needed 0.75^k. It is folklore that an explicit abc inequality would close this gap
(see Waldschmidt's list of open Diophantine problems). What do the statements announced in December 2026 by
L. Alpöge and a coauthor (Lean statements, proofs not yet public) give, with constants?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For coprime p > q ≥ 2, every N ≥ 1 and every n ≥ 0: ‖(p/q)^N‖ ≥ p^{−N/(n+1)} / (1.5 · rad(pq) · tower(3, 12n+90)), where tower(3, x) = 2^(2^(2^x)). No threshold in N | PROVED from the announced `AbcInequalityRationals.lean` (AbcStatement.AbcInequality) |
| Thm 2 | Independent second route: for coprime p > q ≥ 2 and t ≥ 0, every N with ‖(p/q)^N‖ ≤ ¼ p^{−N/(t+1)} satisfies N log q ≤ SB_t (1 + log rad(pq)) + log 1.5, where SB_t = singleBound(2, 3, 1, t) of the Lean statement (for t = 3, SB_3 = 2^(2^533.4…)) | PROVED from the announced `EffectiveSubspace.lean` (exists_hyperplane_of_singleBound), applied in dimension 2 over Q |
| Lemma 3 | If ‖(3/2)^k‖ ≥ (3/4)^k then 2^k{(3/2)^k} + ⌊(3/2)^k⌋ ≤ 2^k | PROVED (elementary) |
| Cor 4 | The ideal Waring formula g(k) = 2^k + ⌊(3/2)^k⌋ − 2 holds for every k ≥ 6 outside the explicit window 471 600 000 < k < k₀, with k₀ = ⌈(log 9 + 2^(2^126) log 2)/log(4·3^{−5/4})⌉ < 2^(2^126 + 6). Equivalently, the ideal Waring theorem is reduced to a finite, explicitly bounded check of the inequality of Lemma 3 | PROVED from `AbcInequalityRationals.lean` + the classical Waring literature cited |
| Cor 5 | Same with Theorem 2 instead: window 471 600 000 < k ≤ (SB_3 (1 + log 6) + log 1.5)/log 2 < 2^(2^534) | PROVED from `EffectiveSubspace.lean` + literature |
| Prop 6 | S-unit generalisation of Theorem 1: for coprime integers u > v ≥ 2 whose prime factors lie in a finite set S, ‖u/v‖ ≥ u^{−1/(n+1)} / (1.5 · ∏_{ℓ∈S} ℓ · tower(3, 12n+90)) | PROVED from `AbcInequalityRationals.lean` |
| Remark 7 | The announced effective Ridout statement (`EffectiveRidout.lean`) does not apply directly: it requires an approximated number of degree ≥ 2, while Mahler's problem approximates the integers m by S-unit fractions. The two-dimensional subspace statement covers the rational case | reading of the statements |

## Known versus new

KNOWN: Mahler's ineffective theorem (1957); the conditional reductions of the ideal Waring formula to the inequality of
Lemma 3 (Dickson, Pillai 1936 and successors); the verification to 471 600 000 (Kubina–Wunderlich 1990); the folklore
remark that an effective abc conjecture would make Mahler's bound effective. NEW: the explicit constants extracted from
the two announced statements (Theorem 1 with no threshold at all; Theorem 2 by a direct two-dimensional application of
the announced subspace statement), and the resulting explicit window k₀ < 2^(2^126 + 6) for the ideal Waring formula.
The window is astronomically larger than the verified range, so this does **not** finish the ideal Waring problem;
it turns it into a finite computation of explicitly bounded (infeasible) length.

## Weakest step

Theorem 1 uses only the stated abc inequality and coprime reduction; the only care point is the radical bound after
dividing by the common factor g (Proof.md §1, checked in both sign cases). Corollary 4 relies on the classical theorem
that the inequality of Lemma 3 implies the ideal formula for k ≥ 6, which is cited, not re-proved.

## Open questions

- Shrinking the window: k₀ comes from tower(3, 126); any announced abc constant of size exp(exp(10)) would make the
  check feasible. Neither announced route gives that.
- The algebraic case (Corvaja–Zannier 2004: ‖α^N‖ for algebraic α > 1 not a root of a Pisot number) should become
  effective from the announced subspace statement by the usual recursion on exceptional hyperplanes; not written here.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (full proofs not yet
public; statements used: `AbcInequalityRationals.lean`, `EffectiveSubspace.lean`). K. Mahler (fractional parts of
powers of rationals); D. Ridout; L. E. Dickson, S. S. Pillai, R. K. Rubugunday, I. Niven, J.-R. Chen, R. Balasubramanian,
J.-M. Deshouillers, F. Dress (ideal Waring formula); J. M. Kubina and M. C. Wunderlich (verification); F. Beukers,
A. Dubickas, L. Habsieger, W. Zudilin (unconditional effective bounds); W. M. Schmidt (subspace theorem);
M. Waldschmidt (open problems survey); P. Corvaja and U. Zannier.

Proofs: [Proof.md](Proof.md).
