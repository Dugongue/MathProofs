# BuiumGluingWieferichObstruction

Tests Buium's p-derivations as the source of an arithmetic Kodaira–Spencer datum ω_x = dx/(x(x − 1)) on Spec O_K,
the input that a reconstruction of the December 2026 announcement predicts for abc.

Status: written argument, not independently audited; the main conjectures (abc, Szpiro, ...) remain OPEN. This
package states no proof of them.

Context: L. Alpöge and coauthor, announcement and statements, December 2026 (statements only, cited only as
announced), alpo.ge/statements_only.tar.gz. The axiom tested is the one stated in the companion package
ArithmeticKodairaSpencerSzpiroAbc: (K1) finite local calculus, (K2) archimedean log-derivative lemma,
(K3) degree formula with log|D_K|; there (K1) + (K2) + (K3) ⇔ abc.

## Results

| # | statement | status |
|---|---|---|
| 1 | the p-derivation datum satisfies (K1) at every unramified prime, with equality (order −1 at zeros of x and x − 1, m − 1 at poles of order m) | PROVED |
| 2 | the datum vanishes iff x is 0 or a root of unity: the constants of the absolute derivation are the roots of unity | PROVED |
| 3 | at ramified primes there is no Frobenius lift and no datum: the gap is exactly the support of the different, where log|D_K| must come from | PROVED |
| 4 | over Q, for a + b = c coprime, the glued degree is log|c| − log rad(abc) + W(a, c), with W the weighted sum over Wieferich primes p ∤ abc (a^{p−1} ≡ c^{p−1} mod p²) | PROVED |
| 5 | (K3) for the glued datum is equivalent to abc-W: h + W ≤ N¹ + error, and implies finitely many Wieferich primes in every base | PROVED |
| 6 | if base-2 Wieferich primes are infinite (heuristically expected), the glued datum has degree +∞ at x = 1/2 and fails (K3) | KILLED, conditional |
| 7 | discarding the Wieferich zeros gives back exactly abc (tautology) | PROVED |
| — | an object satisfying (K1) and (K3); abc | OPEN |

## Known versus new

Known: Buium's p-derivations and their arithmetic; no Frobenius lift on ramified local rings; Silverman's theorem
that abc implies infinitely many non-Wieferich primes; the Wieferich heuristic. New here (as far as checked): the
reading of Buium's derivation as an exact local Kodaira–Spencer datum; the exact formula for the glued degree with
the Wieferich sum; the equivalence of the degree formula with abc-W; the location of the missing datum on the
different.

## Weakest step

Theorem 7 is a conditional kill: it rests on the infinitude of base-2 Wieferich primes, which is open (only 1093 and
3511 are known). Only the naive gluing is tested, not Buium's p-jet spaces or δ-modular forms.

## Open questions

- Is there a "moving" Frobenius lift (on a self-product or a q-deformation) whose p-derivation keeps (K1) and has no
  Wieferich-type extra zeros, so that (K3) could be a theorem?
- Can a correction at ramified places plus an archimedean term carry the necessary √h/log h error?

## Credits

L. Alpöge and coauthor (announced statements, December 2026). Buium; Joyal; Silverman; Crandall, Dilcher and
Pomerance.
