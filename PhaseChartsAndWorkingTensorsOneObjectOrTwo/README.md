# Phase Charts and Working Tensors: One Object or Two? A Synthesis of Four Notes

**Status.** Informal, for review. This is an index and synthesis; every proof is in the four packages it links. Nothing here has been independently audited.

## The question

A family of problems indexed by parameters (degree, number of unknowns, format, rank bound, field, genus) can be coloured by its complexity or decidability class. With n parameters this is an n-way array, a "phase chart", in the way temperature and pressure index the phases of a substance. Separately, tensors are the working objects of a large body of recent mathematics: rank, border rank, orbit closures, the asymptotic spectrum, and the encoding of polynomial systems into sparse binary tensors (D. Ganz, "Changing the Domain of a Mathematical Problem", Hexagon 2612.03193).

**Thesis tested.** These are the same object: the tensor that carries a problem is the tensor that records where its complexity or decidability changes.

Four precise forms of the thesis were tested. The verdict is not uniform, and the places where it fails are as informative as the places where it holds.

## Verdict in one table

| Form of the thesis | Verdict | Where |
| :--- | :--- | :--- |
| Rank charts of 3-tensors are exactly the Diophantine charts; matrices give exactly the algebraic ones | TRUE (the order law; proved for matrices, proved modulo Hexagon 2612.03193 for 3-tensors) | [Rank charts](../RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams/) |
| Every phase chart is a section of the rank stratification | TRUE BUT VACUOUS as a statement about tensors: any Diophantine-universal family does the same | same |
| The boundary of a chart can be read from tensor-native data (format, sparsity, border rank, gap) | FALSE: every compiled instance lands in one stratum | same, and [Invariant and witness charts](../InvariantAndWitnessPhaseChartsOnTensorSpace/) |
| Amortized exponent charts are Legendre duals of the asymptotic spectrum, with phase transitions as faces | TRUE (the base duality is Strassen 1988; the Gibbs form, the face classification and the exact charts are new) | [Exponent charts](../ExponentChartsAreSupportFunctionsOfTheAsymptoticSpectrum/) |
| Discrete complexity or decidability charts are a zero-temperature limit of that duality | FALSE: rational tensor rank is undecidable over Q and decidable over C with identical spectral data | same |
| The sign of the Euler (Tits) form of the tensor category is the phase chart | HALF TRUE: it fixes where the walls are, not which side is hard; the pointwise sign law is false | [Euler form law](../EulerFormPhaseLawSignAndZeroSet/) |
| Phases are group-stable strata cut out by invariants; complexity is monotone under degeneration | "Stable" is true and empty; "cut out by invariants" is false for rational rank; monotonicity is false for Holant problems | [Invariant and witness charts](../InvariantAndWitnessPhaseChartsOnTensorSpace/) |
| A phase fails to be closed exactly at a rank versus border-rank gap | FALSE as an equivalence; the correct statement is the escape-locus theorem below | same |

## What is true: four laws

**1. The order law (one quantifier per tensor leg beyond two).** Over every field, the sets cut out by rank conditions on matrices with integer-polynomial entries are exactly the algebraic sets. For 3-tensors they are exactly the Diophantine sets, already with entries in {0, 1, parameter}, each parameter used once, at most four nonzero entries per slice and constant border rank. Order four and higher adds nothing, and border-rank charts stay algebraic in every order. So the passage from matrices to 3-tensors is exactly one block of existential quantifiers, and that block sits inside a one-step gap between rank and border rank. This is the precise sense in which a tensor "is" a phase chart: the rank stratification of 3-tensor space over Q, a number field or Z realises every computably enumerable chart on a line, and over an algebraically closed, real closed or finite field it realises exactly the constructible, semialgebraic or Frobenius-stable ones. Tameness of a chart comes from the field, not from the tensor.

**2. The escape-locus law (where undecidability lives).** For witness problems such as rank, the set of limits of decompositions running to infinity (the escape locus) contains every rank versus border-rank gap and every undecidable instance. Off it, the decomposition map is proper with finite fibres, exact and approximate witnessing coincide, and both are decidable over number fields. Hilbert's tenth problem over Q can be placed on a single affine line T₀ + cE in one fixed format, where the rational rank is r or r + 1, the rank over R, every Q_p and the adèles is r, and the local-global defect is exactly 0 or 1. Every invariant definable over C or R, and asymptotic rank, sees only finite or cofinite subsets of that line.

**3. The wall law (Euler form).** For categories of tensor systems the finite, tame and wild phases are separated by the sign behaviour of one Euler polynomial of the shape, and every shape containing a tensor of order at least three is wild. Through weighted projective lines the same Euler characteristic governs representation type, decidability of the theory of modules (undecidable exactly when χ < 0, by Gregory, Prest and Geisler), and finiteness of integral and rational points. But arithmetic decidability is open exactly on the wall χ = 0, and the group algebra of the orbifold fundamental group follows neither pattern. Several charts share walls; they do not share colours. A by-product: any isomorphism-reflecting algebraic reduction from d-tensors to 3-tensors has output size Ω(N^{d/3}).

**4. The thermodynamic law (exponent charts only).** For amortized quantities the analogy with chemistry is exact. The asymptotic rank of a direct sum is a free-energy maximum, log R̃(⊕ c_j t^{p_j}) = max_q [ρ(Σ q_j p_j) + ⟨q, log c⟩ + H(q)], with Schönhage's asymptotic sum inequality as its Gibbs inequality. A phase transition is a face of the spectral body, the latent heat is the width of the face, the Gibbs phase rule holds exactly when faces are simplices, and a polyhedral body has no critical point. For asymptotic subrank the same expression is only a lower bound, exact if and only if the upward-closed spectral shadow is convex.

## What is false, and why it matters

The thesis fails in the direction that would have been most useful: tensor geometry does not locate arithmetic or complexity boundaries.

- Over Q the rank charts are all existentially definable sets, so the geometry of the stratification forces nothing.
- The asymptotic spectrum is blind to the boundary: the same spectral data sit under a decidable problem over C and an undecidable one over Q.
- For contraction problems (Holant, tensor networks) the chart lives on the quotient by the orthogonal group, not on GL-orbits. Two GL₂-isomorphic signatures lie in P and in #P-hard respectively, so rank, border rank and the spectrum are not order parameters.
- The two notions of rank are independent. The array rank of a chart (the number of minimal hard cells for a two-valued chart, a Dilworth width for a chain-valued one) is additive under direct sums of families; tensor rank is not.

The route "encode into tensors, read the boundary off geometry, pull back" therefore settles a cell only when the encoding itself carries new arithmetic information. It did so once here (the line T₀ + cE), and it provably cannot settle fixed-format border rank over Q, because every encoded tensor lies on the escape locus with the same border rank over every field.

## Cells settled

- rank_K ≤ 3 is decidable over every computable field with root finding (Q, number fields, finite fields). The first undecidable rank over Q is therefore at least 4.
- The cell (3×3×3, rank 4) is arithmetic: rank_K ≤ 4 forces a K-point on the determinantal cubic and a nonzero 2-torsion determinantal class in its Jacobian. Conjecturally these two conditions with membership in Strassen's hypersurface are also sufficient.
- Hilbert's tenth problem over Q on one affine line of tensors with local-global defect exactly 0 or 1.
- Exact asymptotic rank of every direct sum of matrix-multiplication tensors in terms of the rectangular exponent; exact subrank charts for sums of matrix multiplications and for wires sharing a vertex; a three-phase closed form for the Shannon capacity of sums of powers of a 63-vertex graph pair.

## Open questions carried forward

1. Is fixed-format border rank over Q decidable on the escape locus? After the results above this is the whole remaining problem.
2. Is rank_Q ≤ 4 decidable, or Turing-equivalent to rational points on genus-one curves with rational 2-torsion?
3. For complex tensors, is the upward-closed spectral shadow convex for every finite tuple?
4. Is the bilinear-systems threshold equal to 3? Does the zero law (arithmetic decidability open only on χ = 0) extend to families of bounded dimension?
5. Exact mechanism counts for the chart of Hilbert's tenth problem by (degree, unknowns) and for the incidence chart of Hexagon 2612.00860.
6. Prest's conjecture (tame if and only if decidable theory of modules) remains open in general.

## Inputs and caveats

Results stated modulo cited work rely on: Ganz (Hexagon 2612.03193, 2612.00860); Bhargava–Burungale (arXiv 2611.16130); Matiyasevich–Robinson–Davis–Putnam; Koymans–Pagano and Alpöge et al. for number fields; Strassen 1988 and 1991; Christandl–Vrana–Zuiddam (arXiv 1709.07851); Shitov (arXiv 1611.01559); Cai–Guo–Williams (arXiv 1204.6445); Gregory (arXiv 1603.03284), Gregory–Prest, Geisler; Futorny–Grochow–Sergeichuk (arXiv 1810.09219); Belitskii–Sergeichuk; Ishitsuka (arXiv 1512.05167). Effective abc, where used, is an announced and not an established input. Each package marks the classical facts it quotes from recollection and did not check against a primary source.
