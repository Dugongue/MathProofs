# Which abelian variety maps have uniformly periodic return sets?

Fix a self-map of an abelian variety over a number field. For every closed geometric target and every degree bound, when can **one cutoff and one period** describe all orbit hits for all starting points of that bounded degree?

The answer depends on the restriction to the eventual image. It must have a periodic point. Its linear part must either have finite order or satisfy both of these conditions.

* Every abelian subvariety is periodic.
* No eigenvalue on rational first homology is an algebraic unit.

This characterizes the same property over all fixed finitely generated extensions for constant targets. For polarized isogenies of weight greater than one only the subgroup condition remains. A product of two conjugate complex multiplications shows why polarization alone does not suffice.

[Written proof](Proof.md) · The sufficiency argument balances powers by units in endomorphism orders and uses [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) as a preprint input. Necessity does not use this input. Related orbit decidability work appears in [Goel, Hexagon 2612.00876v2](https://hexagonmath.org/2612.00876v2). The classification does not compute the cutoff.

