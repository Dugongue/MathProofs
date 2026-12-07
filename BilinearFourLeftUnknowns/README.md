# Integer bilinear systems with four left unknowns (BLIN_4)

BLIN_4 asks: given integer matrices A_1, …, A_4 and a vector c, are there x ∈ Z⁴ and y ∈ Z^N with (Σ x_iA_i)y = c? It is open whether this is decidable. This folder continues [BilinearThreeLeftUnknowns](../BilinearThreeLeftUnknowns), [FewLeftUnknownsThreeToFive](../FewLeftUnknownsThreeToFive) and [FewLeftUnknownsPinning](../FewLeftUnknownsPinning). Full statements and proofs: [Proof.md](Proof.md).

**Status: informal written proofs, not independently audited. BLIN_4 is not settled.**

## Results
- **Order makes three unknowns undecidable (H).** BLIN_3 becomes undecidable unconditionally if finitely many constant-coefficient linear inequalities on the right unknowns are added. The same holds with O(1) four-square rows instead. The proof uses the Matiyasevich–Robinson representation ∃b∃c ∧ ∃d [P < D·d < Q]. So BLIN_4 is undecidable as soon as those interval atoms can be certified with one extra left unknown.
- **Position relative to HTP (H).** HTP_Z(3) ≤ LinHTP_Z(3) ≤ BLIN_4 ≤ LinHTP_Z(4), and HTP_Z(4) restricted to a fixed Pell conic also reduces to BLIN_4. BLIN_4 ≤_m HTP_Z(k) holds with k = 5 conditionally on Sun–Xie, and with k = 11 unconditionally. A gcd-divisibility costs 3 HTP unknowns whatever the number of terms. BLIN_4 is undecidable under Sun's Conjecture 1.1 (2017, "∃³ over squares is undecidable"). No route was found from Schinzel, Bunyakovsky or Artin.
- **Decidable part is independent of r (S).** The Hasse principle on the main stratum holds for every r. Linear-factor denominators reduce to finitely many BLIN_3 planes. Quadric denominators for r = 4 with W = ∅ are decidable, using Cao–Huang arithmetic purity (arXiv 1906.06967), quoted. HTP_Z(3) enters only through a genuine hypersurface (Case I), never through the main stratum. So any undecidability encoding at any r needs one of three things:
  - a polynomial equation;
  - a denominator with ≥ 2 non-proportional linear factors, or of degree ≥ 3;
  - a quadric with W ≠ ∅.
- **Lucas + one free integer (L).** This fits exactly in BLIN_4. Off an exceptional curve the index is visible only in a window of size about log|z|/log|T|, otherwise only modulo a polynomial. So no quantity equals n unless z is exponentially large. Matiyasevich's comparison "z ≡ n mod 2T−2 plus a bound" is killed at its endpoint, whatever the bound costs, and with it every MRDP-type route in this family.
- **Pell frame + two free integers (P).** Off an exceptional set every system is either pure band or pure discrete-log; the two channels never combine generically. Orders of the unit are only ever compared with each other. No local gadget tracks a polynomial exponent, by Schur's theorem plus Hensel counting, which kills the Lucas/Zsigmondy emulation. Pins s = z₁ survive only through the band or a root certificate.

## Open
- BLIN_4 itself; BLIN_4 ≡_T BLIN_3.
- Whether {(m,n) : m | εⁿ − 1} over two free integers can be defined in the Pell shape.
- Whether |z| < |T| can be expressed in the Lucas family.
- BLIN_2 with order.
- Quadric denominators with W ≠ ∅.

## Credits
Matiyasevich–Robinson (1974); Sun (arXiv 1704.03504; 2609.01594); Sun–Xie (Hexagon 2612.00568); Cao–Huang (arXiv 1906.06967); Colliot-Thélène–Xu (2009); Gasarch (arXiv 2104.07220); Siegel; Baker–Coates; Poulakis.
