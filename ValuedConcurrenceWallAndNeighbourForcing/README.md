# Valued concurrence wall and neighbour forcing

Status: informal, not independently audited.

## Question

What is the analogue of the Desargues Δ = 3 theorem (DesarguesForcingAndTheConcurrenceWallAtThree) for a **valued field** (K, v) and its existential theory Th_∃⁰(K, O) in the language of rings with a predicate for the valuation ring O?

## Answer

The natural extra data is the **neighbour relation** of the Hjelmslev–Klingenberg plane over O. Two points of P²(K) are neighbours when they have the same reduction in P²(k), where k is the residue field. The same goes for lines. A **neighbour scheme** is a line-scheme together with declared neighbour pairs N⁺ and declared non-neighbour pairs N⁻.

| | Statement | Status |
|---|---|---|
| Lemma 1 | **Frame values read the valuation.** If A, B, U ∈ λ are pairwise non-neighbours, then fv(A,B,U;V) ∈ O ⟺ V ≁ B, and fv ∈ 𝔪 ⟺ V ∼ A. | proved |
| Thm 1 | For every nontrivially valued field (K, v), faithful neighbour-scheme realisability with every point on ≤ 3 lines (lines ≤ 8 points, neighbour data on lines) is polynomial-time equivalent to Th_∃⁰(K, O), by reductions that do not depend on (K, v). The same holds for the primal class (lines of exactly 3 points, neighbour data on points). | proved, using the Desargues Δ = 3 construction (unaudited) as input; the steps used are re-checked |
| Thm 2 | **Point-degree ≤ 2 sees only the completion.** If (K, v) ⊆ (L, w) is a dense extension of valued fields, then neighbour realisability at point-degree ≤ 2 is the same set over K and over L. | proved |
| Cor 1 | Over (ℚ, v_p), point-degree ≤ 2 is decidable (it equals the ℚ_p problem, and Th_∃(ℚ_p, O) is decidable by Ax–Kochen–Ershov). Point-degree 3 is Σ⁰₁-complete (Bhargava–Burungale). | proved, modulo AKE decidability of ℚ_p (classical) |
| Cor 2 | Over (F_q(t), v_t), point-degree ≤ 2 is decidable, because it equals the F_q((t)) problem, and Th_∃(F_q((t)), O) is decidable (Anscombe–Fehm, Cor. 7.5). Over F_q((t)) itself, every degree is decidable. | proved, modulo Anscombe–Fehm Cor. 7.5 (opened) |
| Cor 3 | Over every equicharacteristic henselian nontrivially valued field, neighbour realisability at point-degree 3 depends only on Th_∃ of the residue field, and is decidable iff that is (via Anscombe–Fehm Cor. 1.2 and 7.4). | proved, modulo Anscombe–Fehm (opened) |

**The gadget.** Collinearity is forced, as before, by the Desargues gadget. Membership in O is forced by a **neighbour pin** on one port (A, B, U, V) of value w:
- A, B and U are declared pairwise non-neighbours;
- then V ≁ B forces w ∈ O, and V ∼ B forces w ∉ O.

No new points or lines are needed: the pin adds decorations, not incidences. So the degree bounds of the Desargues theorem are unchanged.

**Why point-degree ≤ 2 sees only the completion.** At point-degree ≤ 2 the realisation space is freely parametrised by K^N, and the neighbour conditions are clopen in the valuation topology. So realisability is a nonempty-open-set question, which a dense subfield cannot distinguish. This is the valued twin of the ordered-field "open wall" (OrientedConcurrenceWallsAtZeroAndThree).

## Relation to the Desargues Δ = 3 theorem

- Thm 1 is its valued-field analogue: same wall, same reduction, one extra decoration type.
- Thm 2 and Cor 1 show that the decoration does not create hardness below 3 beyond what the completion already has. Global versus local is decided exactly at the wall: (ℚ, v_p) and ℚ_p agree for Δ ≤ 2 and disagree at Δ = 3 (Σ⁰₁-complete versus decidable).

## Prior art

- Hjelmslev planes and the neighbour relation: Hjelmslev; Klingenberg (projective planes over local rings). The neighbour relation of P²(O) is exactly what is used here.
- Decidability: Ax–Kochen and Ershov for ℚ_p (recounted in the introduction of Anscombe–Fehm, arXiv 1501.04522, opened). Anscombe–Fehm, *The existential theory of equicharacteristic henselian valued fields* (arXiv 1501.04522, opened: Cor. 1.2, 7.4 and 7.5). Denef–Schoutens (conditional, with a constant for t).
- Input constructions: BoundedDegreeConcurrenceUniversality and DesarguesForcingAndTheConcurrenceWallAtThree (unaudited). The steps used are re-checked.

## Open questions

1. The complexity of neighbour realisability at point-degree ≤ 2 over ℚ_p: is it already equivalent to Th_∃(ℚ_p, O), as orientations give ∃ℝ at degree 0 for ordered fields, or strictly weaker? With neighbour data alone and no lines, it is trivial.
2. Th_∃⁰(F_q(t), O_t) without a constant for t: decidable? By Thm 1 this is exactly point-degree-3 neighbour realisability over F_q(t).
3. Tropical / Bruhat–Tits reading: neighbour classes at higher depth (congruence mod 𝔪^n) give a tower of decorations. Does each level add anything at Δ ≤ 2?

## Credits

J. Hjelmslev; W. Klingenberg; J. Ax, S. Kochen; Yu. Ershov; S. Anscombe, A. Fehm; J. Denef, H. Schoutens; M. Bhargava, A. Burungale; G. Desargues.
