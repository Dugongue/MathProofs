# Injective diagonal binary forms over number fields

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.** Results labelled PROVED (cond.) use the announced statement `FourTermEquation.lean` of L. Alpöge and coauthor
(announced statements, December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public).

## Question

H. Friedman asked whether some f ∈ Q[x, y] is injective on Q × Q; D. Zagier suggested x^7 + 3y^7. Poonen (2010)
showed that Bombieri–Lang for surfaces gives such an f over every number field, non-constructively; a four-term
generalized abc conjecture was known to give x^n + 3y^n for large odd n over Q. The announcement contains this case
directly (`FueterPolyaConjecture` part `RatInjective`, and `FueterPolyaExplicit` with the explicit threshold
(2^x)^[6](421)). Which coefficients c and which number fields does the announced four-term height bound reach, and
why 3?

## Results

| # | Statement | Status |
|---|---|---|
| Fidelity | `OffLines`: N·h(x) ≤ h(c⁻¹) + ack(13,28)·Σ_{bad v} log Nv + ack(13, d+29)(1 + log\|D_F\|) for solutions of Σ cᵢxᵢ^N = 0 with no vanishing two-term subsum, N ≥ 7, N ≠ 8, any number field | reading |
| Lemma 1 | x^n + c y^n is never injective on F² if gcd(n, w_F) > 1, or if c ∈ E_F = {(η₂−η₁)/(η₃−η₄) : ηᵢ ∈ μ(F) ∪ {0}} and n ≡ 1 mod w_F. Over Q: E_Q = {±1, ±2, ±1/2}; e.g. x^n + 2y^n takes the value 1 at (1,0) and (−1,1) for every odd n | PROVED (unconditional) |
| Lemma 2 | Rational \|c\| > 2 (in particular 3) is outside E_F for every number field F | PROVED (unconditional) |
| Lemma 3 | No polynomial of total degree e is injective on F² for all fields F of degree ≤ e | PROVED (unconditional) |
| Thm 4 | For every number field F and c ∉ E_F: x^n + c y^n is injective on F² for all n ≥ n₀(c, F) (explicit) with gcd(n, w_F) = 1. So for large n injectivity holds iff gcd(n, w_F) = 1 and c ∉ E_F | PROVED (cond. `FourTermEquation`) |
| Cor 5 | Over Q: c = a/b ∉ {0, ±1, ±2, ±1/2} gives injectivity for all odd n > (log max(\|a\|,\|b\|) + ack(13,28) log rad(ab) + ack(13,30))/log 2 | PROVED (cond.) |
| Cor 6 | x^n + 3y^n is injective on F² for every number field F (n large, coprime to w_F); composition gives explicit polynomial injections F^k → F for all k | PROVED (cond.) |
| Cons | The announced c = 3 statements over Q are special cases of Cor 5 with far better thresholds; consistent; `NoRatPairing` and bijections over F ≠ Q or Q^k (k ≥ 3) not touched | check / OPEN |

## Known versus new

Known: the question (Friedman), the candidate (Zagier), Poonen's conditional existence over every number field, the
generalized-abc route to x^n + 3y^n over Q, and the announced c = 3 statements. New here: the complete answer for
diagonal forms x^n + c y^n over every number field from the four-term bound alone (exceptional set E_F, the
coprimality condition with w_F, explicit thresholds), the elementary explanation of the coefficient 3 (c = 2 fails
for every odd n), the field-uniformity obstruction (Lemma 3), and the observation that the announced c = 3 statements
are qualitatively implied by `FourTermEquation`.

## Weakest step

The height normalisation of the Lean statement for F ≠ Q (absolute or relative) rescales the constants by [F:Q]; the
conclusions do not change. The positive gap δ_F uses Voutier's explicit Lehmer-type bound.

## Open questions

- Polynomial bijections F² → F for F ≠ Q, and Q^k → Q for k ≥ 3.
- Small exponents: n = 5 (excluded from the announced four-term statement), and odd n between 7 and the threshold for
  a given c (each is a Bombieri–Lang question for one surface of general type).
- Non-diagonal injective forms with smaller degree over a given field.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. H. Friedman; D. Zagier;
B. Poonen (Acta Arith. 145, 2010); H. Pasten; P. Voutier; E. Bombieri, S. Lang.

Proofs: [Proof.md](Proof.md).
