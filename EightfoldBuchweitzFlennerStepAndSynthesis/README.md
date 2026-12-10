# EightfoldBuchweitzFlennerStepAndSynthesis

The last conditional step in the eightfold route to Weil classes is the twisted Buchweitz–Flenner semiregularity step that Markman used for split Weil sixfolds. We re-check it and find that it is dimension-independent, so for sheaves it is a theorem in every dimension. The check also finds a hypothesis missing from the earlier (M4) formulation: Orlov's image Φ(F₁^∨ ⊠ F₂), or its derived dual, must be a sheaf up to shift. Without that, the step needs Pridham's perfect-complex semiregularity theorem, which is cited here but not checked. We also prove two no-go results for the alternatives. A semiregular direct sum never enlarges a first-order Hodge locus, which kills direct sums of box products at product points. Pure-tensor boundary objects carry no limit Weil class, which kills the naive k = 1 boundary lift of Markman's sixfold object.

**Status: written proof, not independently audited; partial results. The Weil frontier (non-split sixfolds, Weil eightfolds) remains open. No new case of the Hodge conjecture is proved.**

**Companion result.** The package [SecantSemiregularityNoGoOnAbelianFourfolds](../SecantSemiregularityNoGoOnAbelianFourfolds/) proves that no *simple* equivariant object with Chern character in a polarized secant plane is semiregular. So any witness for (M4) + (H4) must be non-simple, or the route must leave the polarized-secant setting.

## Results

| Statement | Status |
|---|---|
| A1: twisted Buchweitz–Flenner theorem for families of abelian varieties, every dimension (Markman's reduction re-checked) | PROVED, given Buchweitz–Flenner Thm. 5.1; CONDITIONAL on Pridham for twisted perfect complexes |
| A2: descent of G-equivariant sheaves (rank ≠ 0, no reflexivity needed) to twisted sheaves on Y = A/Ḡ, Ext = invariants, semiregularity transfers; freeness criterion for any polarization | PROVED |
| A3: semiregularity criterion (ob onto invariants + ker ob = Ann ch), and how it relates to the (M4) conditions | PROVED |
| A4: (M4) + (H4) sheaf property ⟹ Weil classes algebraic on the whole split Weil 2n-fold family, any n ≥ 2 | PROVED, using Markman 2509.23079 for the Hodge type and non-degeneracy (cited) |
| A5: single-point semiregularity principle on every Sh(n,d) | PROVED for (twisted, equivariant) sheaves; CONDITIONAL on Pridham for complexes |
| B1: first-order Hodge locus is all of T_t ⟺ class ∈ Inv | PROVED |
| B2: Direct-Sum No-Go; semiregular direct sums of box products at product points carry no Weil class | PROVED; naive tensor-rank-2 direct sums KILLED |
| B3: no rational pure tensor in L₁ ⊗_K L₂ | PROVED |
| B4: k = 1 boundary route: pure-tensor boundary lifts KILLED; route reduced to a log-semiregularity theorem + tensor-rank-2 boundary object | reduction PROVED; route OPEN |
| Existence of an (M4) + (H4) witness on an abelian fourfold | OPEN |
| Non-split extensions / cones of box products; factor-mixing FM images | OPEN |

## Corrections to earlier packages

- WeilFrontierObstacleErasure §10 and §12(3): "(S₈) ⟸ (M4), CONDITIONAL on the 8-fold BF step" becomes "(S₈) ⟸ (M4) + (H4), PROVED".
- The Buchweitz–Flenner semiregularity paper is Compositio Math. 137 (2003), not Duke.

## Open questions

1. Find an (M4) witness on an abelian fourfold for which Φ(F₁^∨ ⊠ F₂) is a sheaf up to shift or dual (analogue of Markman's local-freeness proposition), or verify Pridham's perfect-complex theorem in the needed Hodge-locus form.
2. Is a non-split extension of two box products at a (split sixfold) × (Weil surface) point ever semiregular?
3. Is there a log-semiregularity theorem for toroidal degenerations of abelian varieties?

## Credits

Markman (arXiv 2502.03415, 2509.23079, 2509.23403); Buchweitz–Flenner (Compositio 2003; Adv. Math. 2008); Pridham (arXiv 1208.3111); Huang (JPAA 2021); Calaque–Rossi–Van den Bergh; Mukai; Elagin; Schoen; Weil; Floyd (arXiv 2603.20268). Earlier packages: WeilFrontierObstacleErasure, HodgeSandwichAndUniformWitnessReductions.
