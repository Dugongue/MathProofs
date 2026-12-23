# Linear traces and balanced matchings in Seese's problem

**Status.** Informal proofs for review. The unrestricted implication from decidability of the common ordinary vertex-set MSO theory of a finite graph class to bounded clique-width remains open here. No claim of priority is made.

## Main theorem

Let the logic be first-order logic or ordinary vertex-set monadic second-order logic. Allow a fixed number of unary parameters and tagged copies, and let the constants depend on the fixed transduction. The following are equivalent.

* Every transduced incidence has linearly many distinct traces of size **two** on every marked column set.
* Every transduced incidence has linearly many distinct traces of **all** sizes.
* For every supplied partition of the rows, the sum over parts of the numbers of distinct column words within each part is at most a constant times the number of columns plus the number of parts.

See [pair lemmas](Pairs.md) and [the multiscale and Hamming graph proof](Linear.md). A trace is a row neighborhood restricted to the selected columns. The hypothesis on pairs ranges over the whole family of transductions, which is essential to the proof.

For FO this gives an equivalence with bounded expansion of all weakly sparse FO outputs. For MSO it gives an equivalence with failure to transduce all finite graphs. Thus every class with decidable common MSO theory satisfies the linear bound, even after arbitrary fixed MSO transductions. See [consequences](Consequences.md).

## Implications for Seese

* [Hidden perturbations](Perturbation.md) permits a bounded-degeneracy internal graph hidden by any symmetric error of rank linear in the terminal order. Neither summand needs a supplied description.
* [Relative approximation](Approximation.md) gives a supplied bounded-width approximation with binary rank error at most any fixed positive fraction of the original rank. On nonsingular square matrices one can supply bijections missing at most that fraction of either shore.
* [Generalized flow](Flow.md) identifies balanced open graphs admitting XY generalized flow with deletion-minimal linkages for binary separation rank.
* [Balanced blocks](Blocks.md) supplies exact bijections even for unrestricted off-block interactions when the individual balanced Dulmage–Mendelsohn blocks have bounded width. A more general version only requires local certificates of balance.
* [Three reductions](Reduction.md) gives an exact bijection characterization under nonuniversality, a selection condition for near-twin elimination, and a conditional implication from a published modelization conjecture.

A fixed approximation fraction is insufficient when the number of internal points divided by terminal order is unbounded. The missing step is to obtain a uniform exact or sufficiently accurate choice in that regime, or to prove universality without such a choice.

## Literature and scope

[Courcelle and Oum](https://doi.org/10.1016/j.jctb.2006.04.003) proved the version with parity tests. [Dawar and Sankaran](https://arxiv.org/abs/2011.02894) reduce the finite question to minimal hereditary classes and unbounded induced antichains. [Siebertz, Section 10](https://arxiv.org/pdf/2611.36387) describes the remaining monadically dependent case and a sufficient sparse encoding strategy. We use his ordinary MSO decomposer only where a width bound is already available.

[Dreier et al.](https://arxiv.org/abs/2607.10941) prove almost-linear traces for monadically dependent classes. [Duron, Mählmann and Toruńczyk](https://arxiv.org/abs/2612.26832) give a proof via uniform definability of types. [Sylvester, Zamaraev and Zhukovskii](https://arxiv.org/abs/2611.15299) obtain linear traces for small hereditary classes. The linear theorem here has a different hypothesis requiring a pair bound after transductions. For MSO that bound follows from the grid theorem. We make no assertion of linear traces for all monadically dependent classes.

[Buffière and Ossona de Mendez](https://arxiv.org/pdf/2505.00594) propose stable and ordered descriptions of dependent classes. Their Conjecture 7.2′ is used only as a conditional premise. [Dreier, Gajarský and Pilipczuk](https://arxiv.org/pdf/2601.14906) give a reversal theorem with monadic stability. These hypotheses must be distinguished from general MSO nonuniversality.

The generalized flow equivalence uses [Mhalla et al.](https://arxiv.org/pdf/1006.2616). The [path cover theorem](https://arxiv.org/pdf/1310.4043) gives an external system of paths. The closure argument for the [classical matching blocks](https://arxiv.org/pdf/1612.08828) addresses the extra demand for a description by a fixed formula. It does not require computing parity of the number of path covers.
