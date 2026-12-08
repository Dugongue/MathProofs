# Where an honest Diophantine definition of Z in Q can live

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

By [ShortSolutionsPolynomialRings](../ShortSolutionsPolynomialRings/) (Theorem 5(a)), NP = D over Q holds iff Z is *honestly* Diophantine in Q: one polynomial F(x, w) over Q such that every integer x has a rational zero w of F(x, ·) with polynomially many bits in the length of x, and no non-integer x has a zero at all. Bhargava–Burungale (arXiv 2611.16130) define Z in Q, but their definition is not honest (same package, Theorem 4). The question here: do the height and finiteness statements announced by L. Alpöge and coauthor force every definition of Z in Q to be dishonest, which would give NP ≠ D over Q? Answer: no, and the package says exactly what they do force. The witnesses of an honest definition must live on a variety of a narrow, explicitly described kind; the announced statements remove the general-type part of the picture but leave the rest.

## Results

V = {F = 0} ⊆ A^{1+k}, π the x-coordinate, Ω the set of honest witnesses.

| # | Statement | Status |
|---|---|---|
| 1 | **Support lemma.** Some irreducible component W of the Zariski closure of Ω has: Ω ∩ W dense in W; π nonconstant on W; honest witnesses in W for at least X/m integers in [−X, X], for infinitely many X; hence #{P ∈ W(Q) : H(P) ≤ B} ≥ exp(c (log B)^{1/a}) for infinitely many B (a = degree of the length bound) | PROVED, unconditional |
| 2 | **Real topology.** For every Diophantine definition (honest or not) of an infinite subset of Z, some component W as in 1 has W(Q) dense in W and the closure of W(Q) in W(R) with **infinitely many** connected components; W violates Mazur's conjecture | PROVED (mechanism KNOWN: Mazur, Cornelissen–Zahidi) |
| 3 | π is constant on every unirational Q-subvariety and on every subvariety birational to an abelian variety in which the Q-points are dense. So W is **not** a curve, not unirational, not birational to an abelian variety; dim W ≥ 2 | PROVED, unconditional |
| 4 | W admits **no dominant rational map onto a positive-dimensional variety of general type**; in particular W is not of general type | CONDITIONAL on the announced BombieriLangConjecture.lean (`BombieriLang`, part of `BombieriLangBound`) |
| 5 | If W is fibred over Y with fibres (open subsets of) abelian varieties whose Mordell–Weil ranks over the base points used are bounded by r, then Y itself has superpolylogarithmic growth in the honest range; if Y is a curve, it is a rational curve | CONDITIONAL on LangSilvermanConjecture.lean `HeightGap` and on the rank hypothesis (stated) |
| 6 | **Surfaces.** If dim W = 2 then, given 4, W is birationally one of: a rational surface not known to be unirational (conic bundle over P¹ with no section, del Pezzo of degree 1 or 2), a K3 or Enriques surface, a bielliptic surface, or a properly elliptic surface (κ = 1) over a base of genus 0 or 1. Abelian, ruled over a positive-genus curve, unirational, and general-type surfaces are excluded | PROVED from 2–4 and the Enriques–Kodaira classification |
| 7 | **Consistency.** Bhargava–Burungale's theorem contradicts Mazur's conjecture (as they note), but no announced statement implies Mazur's conjecture or any bound on the number of real components or on point growth for non-general-type varieties. No announced statement conflicts with BB, and none decides NP = D over Q | PROVED (reading of the statements) |
| 8 | Is there an honest definition of Z in Q (equivalently NP = D over Q)? | **OPEN**. Not decided by the announced statements; the surviving geometry is listed in 6 |

## Known versus new

KNOWN: Mazur's observation that his conjecture on the real topology of rational points forbids a Diophantine definition of Z in Q, and Cornelissen–Zahidi's strengthening to Diophantine models; Faltings; the classification of surfaces; Segre–Manin–Kollár unirationality of del Pezzo surfaces of degree ≥ 3 with a point. New: the honest (growth) form of the support lemma, the combination with the announced Bombieri–Lang and HeightGap statements, the explicit list of surviving witness surfaces, and the conclusion that the announcement cannot refute NP = D over Q along these lines.

## Weakest step

Theorem 6 uses the classification of surfaces over Q̄ and transfers "unirational over Q" only where it is known (del Pezzo of degree ≥ 3 with a rational point; conic bundles with a section). The list is therefore an upper bound: some of its entries may be excluded by finer arguments (for example, Brauer–Manin being the only obstruction for conic bundles would remove them, conditionally on Schinzel's hypothesis). Theorem 5 needs the rank hypothesis; without it, ranks in a family can grow linearly in the height of the base point and the counting gives nothing.

## Open questions

- Exclude K3 surfaces and properly elliptic surfaces, or construct an honest definition on one. The Bhargava–Burungale witnesses involve dense points on Kummer-type surfaces, which is consistent with Theorem 6.
- A growth bound for the rational points of K3 surfaces in the honest range would be a lower bound for witness lengths in NP = D over Q. Nothing announced provides it.

## Credits

Bhargava–Burungale (arXiv 2611.16130). B. Mazur (conjectures on the topology of rational points), G. Cornelissen and K. Zahidi (Topology of Diophantine sets, 2000), G. Faltings, S. Łojasiewicz (finiteness of components of semianalytic sets), B. Segre, Yu. Manin, J. Kollár (unirationality), A. Néron. J. Yu (NP = D, hexagon 2612.00279). L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (BombieriLangConjecture.lean, LangSilvermanConjecture.lean).

Full text: [Proof.md](Proof.md).
