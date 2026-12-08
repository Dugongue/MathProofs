# Coefficient-computable witnesses for Hilbert's tenth problem over entire functions

**Status: written proof, not independently audited.**

Over entire functions on $\mathbb C^2$ with the constants $z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}$, restricting witnesses to *computable* entire functions makes solvability $\Sigma^0_3$-complete (companion package *WitnessEffectivityLadderForAnalyticHilbertTenth*). That package left open the level when witnesses only need a computable sequence of Taylor coefficients (known: $\Sigma^0_3$-hard, in $\Sigma^0_4$). This package settles it: $\Sigma^0_4$-complete.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1.1 | An entire function has computable Taylor coefficients iff its restriction to every compact polydisc is computable (non-uniformly in the radius). Strict inclusions: computable ⊊ coefficient-computable ⊊ computable from $0'$ | PROVED (likely folklore) |
| Lemma 2.1 | Limit gluing: line data given by a computable approximation that changes finitely often on each line can be glued into a coefficient-computable function of two variables (corrections are added, never replaced) | PROVED |
| Thm 1 | H10 with coefficient-computable witnesses is $\Sigma^0_4$-complete, $\equiv_1\emptyset^{(4)}$; for the standard family $\Phi_e$: solvable iff the tree $T_e$ has a path computable from $0'$ | PROVED |
| Cor 4.1 | Coefficients from a Turing ideal $\mathcal C$ behave like names from the jump ideal $\mathcal C^+$; coefficients computable from $0^{(n)}$ give $\Sigma^0_{n+4}$-complete | PROVED |
| §5 | A natural ring with $\Sigma^1_2$-complete H10 | OPEN (two elementary non-candidate observations) |

## Known versus new

* KNOWN: Shoenfield's limit lemma; Cenzer–Remmel index sets of $\Pi^0_1$ classes; Cauchy estimates; the $\Sigma^1_1$-completeness theorem and the witness ladder of the companion packages.
* NOT FOUND IN THE LITERATURE (search December 2026): the exact level for coefficient-computable witnesses and the limit-gluing lemma. Prop 1.1 is a short standard argument and may be folklore.

## Weakest step

Completeness reuses the companion system $\Phi_e$ and checks that every witness in its completeness proof is either glued line data (Lemma 2.1) or obtained by a local operator (division by $e^{2\pi iz_2}-1$, difference-quotient integrals), Lemma 1.2. This bookkeeping is the place to check.

## Open questions

1. A natural ring whose H10 is $\Sigma^1_2$-complete, or a theorem excluding natural examples.
2. The rungs $\emptyset^{(\alpha+1)}$ and $\emptyset^{(\alpha+2)}$ by a witness restriction (coefficient restrictions only move along the existing $\emptyset^{(\alpha+3)}$ ladder).

## Credits

J. Shoenfield (limit lemma); D. Cenzer and J. Remmel (index sets of $\Pi^0_1$ classes); K. Kuratowski and C. Ryll-Nardzewski (selection theorem); M. B. Pour-El and J. I. Richards (computable analysis background); Davis, Putnam, Robinson, Matiyasevich (DPRM, used through the companion system).

Files: [Proof.md](Proof.md).
