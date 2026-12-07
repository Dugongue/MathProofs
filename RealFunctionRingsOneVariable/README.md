# Hilbert's tenth problem for real function rings in one variable: decidable

**Status:** informal proofs, checked once by hand, not independently audited. Two theorems are conditional on named classical results: Artin/Greenberg approximation for C^∞, and Hironaka resolution plus Efroymson approximation for C^ω and Nash. Novelty not established: the literature check was light.

## Question

Fix a ring R of real functions on the line. Given P₁,…,P_s ∈ ℤ[x, y₁,…,y_m], are there f₁,…,f_m ∈ R with P_j(x, f(x)) ≡ 0? Equivalently: does the real algebraic set {P = 0} ⊂ ℝ^{1+m} admit a section of class R over the x-line?

The folder `RealFunctionRingsHilbertTenth` of this repository proves this undecidable on ℝⁿ for every n ≥ 2 and each of the five rings below, and leaves n = 1 open. This folder settles n = 1.

## Results

| Ring | Decidable? | Criterion | Status |
|---|---|---|---|
| C(ℝ) | yes | chain of components over the intervals of a good partition, consecutive closures meeting in the exceptional fibre | PROVED-informal |
| C^k(ℝ), 1 ≤ k < ∞ | yes | same chain, with matching one-sided k-jets (a semialgebraic condition) at the exceptional points | PROVED-informal |
| C^∞(ℝ) | yes | same chain, with a Nash germ linking consecutive components at each exceptional point; equivalently C^{K₀}-solvability for some K₀ = K₀(P) | CONDITIONAL on Artin and Greenberg approximation |
| C^ω(ℝ), Nash N(ℝ) | yes; the two problems coincide | a continuous section of x∘σ on the non-critical part of the real points of some resolution σ in a finite tree (components, then singular loci, recursively) | CONDITIONAL on Hironaka resolution, Efroymson approximation, Nash tubular neighbourhoods |

Further:
- The five problems are pairwise different: C ⊋ C¹ ⊋ ⋯ ⊋ C^∞ ⊋ C^ω = N. Witnesses: y³ = x^{3k+1}, which is C^k but not C^{k+1}; and f·g = 0, f − 1 = (x+1)a, g − 1 = (x−1)b, which is C^∞ but not C^ω.
- Each problem is hard for the existential theory of the reals, via constant solutions. Upper complexity bounds are open.
- For finite k, a C^k solution implies a semialgebraic C^k solution (sketch). For k = ∞ this fails.
- The same decidability holds over the circle S¹ (sketch). Monodromy enters only through a cyclic chain.

Together with the two-variable theorem, **the undecidability threshold for these rings is exactly source dimension 2.**

## Method

1. **Good partition.** By Hardt triviality, compatible with a Nash stratification of V, there are finitely many exceptional points. Over each open interval between them V is semialgebraically trivial, strata included, and x is a submersion on every stratum. Such a partition can be found by a terminating search, because every ingredient is first-order checkable (Tarski–Seidenberg).
2. **C⁰.** A section lies in one component over each interval. At an exceptional point it passes through a common closure point. Conversely, curve selection plus monotonicity produces an end germ with any prescribed closure value, and the trivialisation joins the germs.
3. **C^k.** One-sided k-jets of half-sections into a component form a semialgebraic set (nearest-point selection plus Puiseux). Over a good interval, smooth sections are as flexible as continuous ones. The key tool is a one-parameter Puiseux lemma: the trivialisation, restricted to a family of arcs entering a lower stratum, becomes analytic up to the boundary after t = τ^q. This lets a smooth section enter and leave lower strata.
4. **C^∞.** Exceptional points only: by Łojasiewicz separation, a jet of high finite order decides which components a section enters. Artin approximation replaces the Taylor series by a Nash germ, and Greenberg's strong approximation bounds the order needed.
5. **C^ω and Nash.** An analytic section either lies in the singular locus of an irreducible component (recurse) or lifts analytically through a resolution, by the valuative criterion over ℝ{t}. On the smooth model it automatically avoids the critical points of x∘σ. Conversely, a continuous section of a Nash submersion over ℝ becomes a Nash section: Efroymson approximation, a Nash retraction, and a Nash implicit-function correction along the fibres. So analytic solvability equals Nash solvability, and it reduces to the C⁰ problem on finitely many semialgebraic sets.

## What it rests on (cited, not reproved)

Hardt triviality; curve selection; Puiseux; Tarski–Seidenberg; computability of connected components; existence of semialgebraic stratifications; Whitney approximation; Efroymson approximation; Nash tubular neighbourhoods; Artin approximation; Greenberg's strong approximation; Hironaka resolution (existence; verification by Gröbner bases, or algorithmic resolution).

## Relation to earlier work

The C^m-section literature (Fefferman–Kollár on continuous solutions of linear equations; Fefferman–Luli on C^m semialgebraic sections over the plane; recent one-dimensional work of Bierstone–Campesato on linear semialgebraic systems on curves, and of Jiang–Luli on univariate linear inequalities) concerns **linear** problems, in any dimension or in dimension one. These have positive answers ("a section implies a semialgebraic section", finite differential criteria). The present setting is **nonlinear** with integer-polynomial coefficients. There the companion result gives undecidability from dimension 2, and this folder gives decidability in dimension 1. Only the first pages of those papers were read; see Proof.md §11.

## Open questions

- Complexity of each problem; the algorithms here use unbounded certificate searches.
- A resolution-free description of the analytic criterion.
- Mixed regularity (some unknowns analytic, others smooth); non-compact or singular source curves; extra non-algebraic constants such as e^x.

## Files

- `Proof.md`: statements, proofs, examples, weakest steps.
