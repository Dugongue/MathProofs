# A Universality Conjecture for Tensor Phase Charts: What Holds, What Is Classical, What Is False

**Status.** Informal, for review. Index of four notes; every proof is in the linked packages.

## The conjecture tested

For a problem family encoded into tensors over a field or ring K:
1. **Definability.** Its parameter chart is exactly an existentially definable set of K, every such set arises, and tensor-native questions climb the arithmetical and analytic hierarchy level by level.
2. **Non-properness.** The undetermined or hard part of the chart lies on a non-properness locus: the nullcone for counting problems, Jelonek's non-properness set for witness problems.
3. **χ = 0 wall.** The undecided boundary sits on the χ = 0 (genus-one, tame) wall: χ < 0 undecidable, χ > 0 decidable, χ = 0 open.

## Outcome

| Part | Verdict | Package |
| :--- | :--- | :--- |
| 1, definability | TRUE over every field and integral domain, and essentially CLASSICAL: the parametric reading of Schaefer–Štefankovič (arXiv 1612.04338) and Shitov (arXiv 1611.01559). Not special to tensors (matrix completion and point–line configurations behave the same). New refinements: one field-uniform 0/±1/parameter family; full rank charts = Boolean combinations of existential sets (over Q exactly the k-c.e. sets); finite fields reconciled; number fields: the automorphism-invariant c.e. sets. FALSE for matrices as first stated: matrix rank-at-most charts are the closed sets | [Definability](../TensorRankChartsAreExactlyTheExistentiallyDefinableSets/) |
| 1, hierarchy | TRUE as a transfer theorem (n − 1 quantifiers plus one rank condition ≡ prenex Σ_n of K), so Σ⁰_n-complete for every n over Q and number fields, collapsing over R, C, Q_p, F_q. Any Σ⁰₁-universal compiler gives the same ladder. Intrinsic asymptotic tensor questions cannot climb over Q (asymptotic rank over Q equals that over C). New natural complete problems: emptiness Π⁰₁, finiteness Σ⁰₂, infinitude Π⁰₂, cofiniteness and convergence of the rank sequence Σ⁰₃, Turing-completeness Σ⁰₄; a Σ¹₁-complete chain problem for one fixed family | [Ladder](../TensorLadderRealisesTheArithmeticalAndAnalyticHierarchy/) |
| 2, non-properness | TRUE for witness problems: exact and approximate witnessing differ only on Jelonek's set; exact witnessing is decidable off the positive-dimensional-fibre locus and approximate witnessing off the non-properness set; approximate witnessing is always a rational-point problem on a proper model; the nullcone is the orbit case of the same set. FALSE for counting: the nullcone carries only the trivial vanishing part, and the #P-hard locus is open and dense away from it. The locus contains undecidability but does not characterise it | [Non-properness](../NonPropernessLociOfWitnessAndCountingCharts/) |
| 3, χ = 0 wall | FALSE as stated. For problems invariant under commensurability or quasi-isometry, walls at the sign changes of χ are automatic (the selection-bias mechanism made precise). No chart in a nine-row table over one orbifold family is coloured (decidable, open, undecidable); explicit charts are coloured the other way (subgroup membership in right-angled Artin groups; the domino problem is undecidable at χ = 0). Of about 95 open cells in our frontier lists, 6 lie on χ = 0, all from the genus-one Mordell–Weil layer or integral points on log Calabi–Yau surfaces; about 80 have no χ-type parameter. The wall that recurs most is tensor order three, which belongs to part 1 | [χ = 0 wall](../TheEulerCharacteristicZeroWallTestedAcrossCharts/) |

## What survives

- Tensors are a complete language for existential definability over every field and integral domain. This is a classical fact given an exact, field-uniform form.
- The hierarchy over Q is reached by quantifying over rank charts, not by tensor geometry.
- For witness problems, everything hard lives on one geometric locus, Jelonek's non-properness set, which also contains the nullcone. After a proper compactification, border-type questions become rational-point questions.
- The genus-one layer remains the arithmetic bottleneck. It enters tensor rank through determinantal curves: for n×n×3 tensors, rank at most n + 1 forces rational points on the determinantal curve, so the n = 3 case is at least as hard as Mordell–Weil rank positivity.

## Open questions carried forward

1. Is there any natural chart coloured (decidable, open, undecidable) along an Euler-characteristic axis? It cannot be commensurability-invariant.
2. Do intrinsic, parameter-free tensor questions (ranks of tensor powers, border rank over Q) climb the hierarchy?
3. Is fixed-format border rank over Q decidable? Equivalently, rational points on fibres of one fixed projective family.
4. Do real and p-adic border-rank charts give every closed semialgebraic (resp. closed definable) set?

## Credits

Schaefer–Štefankovič; Shitov; Ja'Ja; Buss–Frandsen–Shallit; Derksen; Mnëv; Chevalley, Tarski, Macintyre, Ax; Jelonek; Hilbert–Mumford, Kempf, Mumford; Cai–Young; Serre; Matiyasevich–Robinson–Davis–Putnam; Jones; Bhargava–Burungale (arXiv 2611.16130); Bhargava–Ho; Ishitsuka; Gregory, Prest, Geisler; Berger, Aubrun–Barbieri–Moutot; D. Ganz, Hexagon 2612.00860. Each package marks inputs quoted from recollection.
