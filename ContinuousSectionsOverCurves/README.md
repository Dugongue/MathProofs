# ContinuousSectionsOverCurves

**Status: written proof, not independently audited.** It rests on the same cited singularity theory as `ContinuousComplexFunctionsOneVariable` (Verdier's generic fibration, Lê's Milnor fibration, the Briançon–Maisonobe–Merle a_f theorem, constancy of Milnor data along strata) and on computability of semialgebraic triangulations and Whitney stratifications. No priority claimed.

## Question

Given a complex algebraic map f : V → S over a complex curve S, all defined over Q̄, does f have a continuous section? For S = C this is Hilbert's tenth problem over C(C, C), shown decidable in `ContinuousComplexFunctionsOneVariable`. Here S is:
- a smooth affine curve, or a connected open semialgebraic U ⊆ C (H10 over C(S, C) with constants Q̄[S]); or
- P¹ or a compact Riemann surface, where the local problems at the degenerate fibres are coupled by a global relation.

## Results

| Claim | Status |
|---|---|
| **Theorem A.** Non-compact bases (smooth affine curves; open semialgebraic U ⊆ C): existence of a continuous section is **decidable**. Criterion: some component of f^{-1}(S ∖ B) with connected fibres contains, for every degenerate value b, the Milnor tube of a monodromy-fixed Milnor-fibre component at some point of V_b | PROVED (complete base topology; cited singularity theory) |
| **Theorem B.** Coupling criterion for every curve base: a section exists iff some splitting ψ of π₁(total space over S ∖ B′) → π₁(S ∖ B′) sends each boundary loop ℓ_b into the local set Λ_b of classes of locally extendable sections. Over a compact genus-g curve: ∏[x_i, y_i] ∏ λ_b = 1 with λ_b ∈ Λ_b | PROVED |
| **Theorem C(i,ii).** Homological obstruction over compact curves: a section forces η_b ∈ H_b with Σ η_b = 0 in H₁ of the total space; the condition is computable for every instance | PROVED |
| **Theorem C(iii).** If the generic fibre components have abelian π₁, the obstruction is also sufficient, so existence of a section over P¹ or a compact curve is **decidable** (tori, elliptic curves, C*, simply connected fibres, …) | PROVED |
| **Proposition D.** V = {u ∈ line ζ, a u₁ + c u₂ = 1} ⊂ P¹ × C⁴ has sections over every proper open chart but none over P¹: compact solvability is not chart-wise solvability | PROVED |
| Compact bases with non-abelian fibre groups: decidable or not | OPEN |

## Method

1. **Base topology.** A collapse lemma: a compact surface with a boundary component left free collapses onto a graph containing all other boundary circles (mod 2 Lefschetz duality). For U ⊆ C, a semialgebraic triangulation and a regular neighbourhood of S² ∖ U give a compact core with collared ends.
2. **Local sets.** Sections near a degenerate value b are exactly the transported sections of Milnor tubes over small circles. Lemmas move base points and pass through collars.
3. **Gluing.** A section over the graph is built edge by edge to realise ψ, extended over the surface by relative homotopy lifting, then capped by the local discs. On a compact base the last disc is capped using the relation in π₁.
4. **Non-compact.** π₁(S ∖ B) is free on a basis containing the boundary loops, so only π₀ data survive (Theorem A).
5. **Abelian fibres.** π₁ of the total space is A ⋊ Φ. Its abelianisation is A/I ⊕ Φ^{ab}. The freedom in the equation (conjugating local classes, changing handle lifts) spans exactly I, so the group equation is solvable iff its homology image vanishes.

## Open questions

1. Compact bases with non-abelian fibre groups. Theorem B reduces the problem to a twisted product-of-classes equation in π₁ of the fibre. The topological analogue contains the word problem. An algebraic encoding needs degenerations whose local sets are prescribed conjugacy classes. Obstacles: bundles without degenerate fibres only see central (Gottlieb) elements, and drift loops in linear-subspace fibres are contractible.
2. Relative dimension one with hyperbolic fibres: twisted equations in free or surface groups with coset constraints.
3. Smooth or real-analytic sections, and growth-restricted continuous sections, over curves.

## Credits

- Earlier packages of this repository: `ContinuousComplexFunctionsOneVariable` (the case S = C), `HilbertTenthSandwichFunctionRings`.
- Steenrod and Whitehead (obstruction theory, sections over circles); Rourke–Sanderson (regular neighbourhoods); Gottlieb (1965); Broughton (1988).
- Lê Dũng Tráng (1977), Verdier (1976), Briançon–Maisonobe–Merle (1994), Mostowski–Rannou (1991), Helmer–Nanda (2023), Collins, Basu–Pollack–Roy.
- Čadek, Krčál, Matoušek, Vokřínek, Wagner (2014) and Čadek–Krčál–Vokřínek (2017, arXiv 1307.6444) for algorithmic extension and lifting problems.

See [Proof.md](Proof.md).
