# Adversarial audit of the absolute Frobenius-plus-derivation programme

Status: written argument, not independently audited; the main conjectures (abc, ERH, ...) remain OPEN unless this
package states a complete proof. It states none. It audits five packages that tried to construct the structure
reconstructed from the announcement of L. Alpöge and coauthor (December 2026, statements only,
alpo.ge/statements_only.tar.gz) and to prove implications from it.

## Results

| item | statement | status |
|---|---|---|
| Audit | Line-by-line verdicts on about 35 claims in AdamsFixedPointsForceLegs, ArithmeticKodairaSpencerSzpiroAbc, BuiumGluingWieferichObstruction, TwistedStepanovBoundsEquivalentToERH, ArithmeticStepanovInterfacesQLine | all PASS except one GAP (Katz–Mazur reformulation at places over N and cusps) and one FAIL (interface list below) |
| Thm 2.1 | No Stepanov-type data can give ψ(x; C) ≤ (\|C\|/\|G\|)x + B x^{1/2} with B independent of x for all classes; so the published interface list with scale-independent errors is jointly false | PROVED (from Littlewood's Ω-theorem) |
| Cor 2.2 | Any Stepanov transport must have a loss growing with the scale (between log log log x and log² x): the "genus" of the arithmetic square must grow with the Frobenius | PROVED |
| Section 3 | Eight features forced on any construction, each with a proof location | collected (PROVED in the cited packages) |

## Known versus new

Littlewood's theorem and von Koch's equivalence are classical. New: the audit verdicts; the observation that the
interface list of the Stepanov transport is inconsistent as stated and how to repair it (allow an explicit loss that
grows with x); the symmetry remark that both halves of the reconstructed structure need an archimedean loss of size
about (main term)^{1/2} where the function-field proofs have a constant.

## Weakest step

The audit checks written proofs; it does not recheck cited primary sources (Serre's Frobenius-fields density result,
Lagarias–Odlyzko, Motohashi) beyond their statements. The FAIL verdict concerns the interface list exactly as written
(errors uniform in x); a reading with x-dependent constants is not affected.

## Open questions

1. Which of the Stepanov inputs carries the growing loss in a correct transport: Riemann–Roch, the agreement step, the
   multiplicity step, or the archimedean degree bound?
2. Is there a single archimedean mechanism that yields both the √h-size loss in abc and the √x-size loss in Chebotarev?

## Credits

L. Alpöge and coauthor (announcement and statements). Classical: Littlewood, von Koch, Bombieri, Stepanov,
Stewart–Tijdeman, Serre, Katz–Mazur, Buium, Minkowski.
