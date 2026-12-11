# Independence for ring solvability, done correctly

**Status: informal, not independently audited.**

Tested claim: "many conjectures resist proof because they sit at $\Pi^1_1$ or $\Sigma^1_2$ and may be ZFC-independent; reductions to Diophantine problems over $\Sigma^1_1$-complete rings (big Witt vectors with Frobenius/Verschiebung, entire functions with exponentials) would prove unprovability." As stated the claim is false. This package states the correct version as a theorem, with proofs and counterexamples.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1.1 | Absoluteness ceiling: over every $\Sigma^1_1$- or $\Sigma^1_2$-presented ring, solvability is the same in $V$, $L[p]$, all forcing extensions and all countable transitive models; only $\omega$-models can disagree | PROVED (restated prior art: Ceiling Thm 1, LogicalForm Thm 6) |
| Thm 2.1 | Over $\mathbb Z$ (any ring with $\Sigma^0_1$ solvability) every true solvability statement is provable in Q; independence occurs only for unsolvability | PROVED (classical) |
| Thm 2.2 | Over the Witt ring: for every consistent c.e. $T\supseteq\mathrm{ACA}_0$ an explicit system $\Phi_T$ ("$T$ has an $\omega$-model") with $T\nvdash$ solvable; for $T$ with an $\omega$-model and $\Pi^1_1$-sound (e.g. $\mathrm{ACA}_0,\mathrm{ATR}_0,\Pi^1_1\text{-}\mathrm{CA}_0,\mathrm{Z}_2$) it is solvable and not refutable either | PROVED |
| Rem 2.2 | Same for ZFC, assuming a transitive model of ZFC: a ZFC-independent ring statement in Gödel's sense, with absolute truth value | PROVED under the stated hypothesis |
| Prop 2.3 | No unprovability of a ring statement is provable in ZFC outright; all such results are relative to consistency hypotheses | PROVED |
| Thm 3.1, Cor 3.2 | Compilation transports provability exactly; an arithmetical conjecture compiled into a $\Sigma^1_1$ ring has its own proof-theoretic status | PROVED |
| Thm 4.1 | Corrected claim 3 (five parts: no forcing independence below $\Sigma^1_3$; Gödel independence on both sides; ordinal calibration; transport not creation; genuine independence first at $\Sigma^1_3$ for two-sorted flag rings, never CH/SH projectively) | PROVED (parts 3, 5 via companion packages) |
| §4 | Counterexamples: Kruskal ($\Pi^1_1$, unprovable in $\mathrm{ATR}_0$, not independent); Con(ZFC)-equation over $\mathbb Z$ (independence without $\Sigma^1_1$); Sierpiński ring (forcing independence with trivial $\mathrm{H10}$) | PROVED / cited (Simpson 1985 Satz 2.8, Bem. 2.9, opened) |

## Relation to the thesis

**Claim 3 is refuted as stated and corrected.** Independence and position in the analytical hierarchy are orthogonal in both directions. Forcing independence is excluded for every statement at $\Pi^1_1$, $\Sigma^1_2$ and $\Pi^1_2$ (Shoenfield). Gödel-type independence already occurs over $\mathbb Z$. A trivially decidable-or-total $\mathrm{H10}$ can be forcing-independent (Sierpiński). The reductions transport unprovability and never create it. The true kernel: over $\Sigma^1_1$-complete rings, *existence* statements can be true and unprovable, which is impossible over $\mathbb Z$. Unsolvability statements carry the $\Pi^1_1$ ordinal scale (companion OrdinalCalibrationOfUnsolvableWittSystems). Forcing independence needs $\Sigma^1_3$ and a two-sorted product structure (companion ProjectiveFlagRingsOfWittVectors).

## Known versus new

* KNOWN: Shoenfield and Mostowski absoluteness; Gödel's theorems; $\Sigma^0_1$-completeness of Q; $\omega$-model reflection implies consistency; Friedman's Kruskal results. The absoluteness of our ring statements is already in our repository (LogicalFormOfDecidabilityQuestions, Theorem 6; SetTheoreticIndependenceVersusTheDecidabilityHierarchy).
* NEW here, as far as we found: the existence-side independence over a natural ring (Theorem 2.2) and its contrast with $\mathbb Z$; the explicit correction of claim 3 as a five-part theorem with counterexamples in both directions. The mathematical inputs are classical; the contribution is the exact placement.

## Weakest step

Theorem 2.2(a) for the analytic ring depends on the $\mathrm{ACA}_0$-provability of the analytic reduction, which is argued, not written out (Weihrauch package, Lemma 3.2). The Witt version does not depend on it (companion Theorem 1.1, $\mathrm{RCA}_0$).

## Open questions

1. A natural theorem of analysis or algebra, as opposed to a reflection or combinatorial principle, whose ring compilation is a true existence statement unprovable in $\mathrm{ATR}_0$.
2. The exact $\Sigma^1_1$ "existence ordinal" analogue of Theorem 3.2 of the companion: which solvable Witt systems does $\mathrm{ATR}_0$ prove solvable?

## Credits

J. Shoenfield; A. Mostowski; K. Gödel; H. Friedman; S. G. Simpson; W. Sierpiński; Davis, Putnam, Robinson, Matiyasevich; B. Dwork; S. C. Kleene.

Files: [Proof.md](Proof.md).
