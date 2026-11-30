# Four directions in Fedor Manin's research

These results build on the repository's [Manin proofs](../ManinTop20/) and [Complexity Lens constructions](../ComplexityLensCrossovers/). The two Morse results below address questions posed explicitly by Manin, Tshishiku and Weinberger. The other theorems develop the extension problem, local homotopy tests and mapping-space persistence. Priority outside the inspected literature and project remains provisional.

## Morse and CW complexity

1. **The dimension-four case of CW complexity.** Every integral degree-four homology class in a finite CW complex has an oriented pseudomanifold representative with a uniform bound on the number of cells in a CW homotopy model. The proof uses the complementary dual graph of a triangulated four-manifold. [Proof](MorseComplexity.md#1-uniformly-bounded-cw-complexity-in-dimension-four) · [Question in §2.5](https://arxiv.org/html/2607.20259v1#S2.SS5)
2. **Positive stable Morse complexity missed by the compact dual.** For every $n\ge 5$, one closed arithmetic real-hyperbolic $n$-manifold has such classes in every even degree $4\le d<n$. [Proof](MorseComplexity.md#2-positive-morse-complexity-beyond-the-compact-dual-classes) · [Question in the introduction](https://arxiv.org/html/2607.20259v1#S1)
3. **The stable vanishing criterion for products of surfaces.** On products of closed hyperbolic surfaces and their finite covers, the compact-dual coordinates bound Morse complexity above and below, up to constant factors and a bounded additive term in the upper estimate. [Proof](MorseComplexity.md#3-a-complete-stable-vanishing-criterion-for-products-of-hyperbolic-surfaces)

## Fixed-target extension problems

4. **A sharp threshold for Hopf factorization.** A single fixed closed simply connected stably parallelizable spin six-manifold and the fixed Hopf attaching map give a halting-complete extension problem on a primitive affine line of boundary classes. Every input factors after localization at each prime. The factorization problem is decidable for each fixed closed simply connected manifold of dimension at most five. [Proof](HopfSixManifold.md) · [Manin, §8](https://arxiv.org/html/2007.10632v3#S8)
5. **Every integral bilinear pairing inside one Whitehead product.** A determinant-one normalization identifies the fibers of a pairing with single-bracket factorizations modulo change of the two factors. A fixed 2-connected target already gives halting completeness. [Proof](SingleWhiteheadProduct.md)

## Prime completions and finite target tests

6. **Graph isomorphism with all prime completions fixed.** Explicit simply connected five-dimensional complexes distinguish graphs up to rational or integral homotopy equivalence even when every prime completion agrees. [Proof](PrimeCompletions.md)
7. **The same separation with cup rings and suspensions fixed.** A 2-connected 11-dimensional realization places the distinguishing information in the kernel of an iterated Whitehead product. The full integral cup ring and the suspension also agree within each input order. [Proof](WhiteheadRelations.md)
8. **Retraction hardness invisible to finite Postnikov targets.** A fixed nilmanifold pair with computably enumerable complete integral retractions admits every finite Postnikov test, with natural splitting of the derived pointed mapping spaces. A companion simply connected sphere-marking example has rational and all prime-completed retractions. [Proof](FinitePostnikovTargets.md)

## Mapping-space persistence

9. **Quadratic death cutoff for every finite source in class two.** For a class-two nilmanifold, a class that eventually dies and is represented at Lipschitz level $L$ dies by $C(L+1)^2$, uniformly in homological degree. [Proof](NilmanifoldPersistence.md#1-a-quadratic-cutoff-for-every-finite-source-in-class-two)
10. **Finite covers preserve every graph-source death exponent.** Over characteristic zero, every admissible polynomial cutoff exponent is a commensurability invariant, separately in each homological degree. [Proof](NilmanifoldPersistence.md#2-finite-covers-preserve-every-graph-source-death-exponent)
11. **An effective barcode model for every finite graph source.** A semialgebraic model computes bounded windows and is interleaved with the Lipschitz filtration by a constant shift in $\log(L+1)$. [Proof](NilmanifoldPersistence.md#3-an-effective-barcode-model-for-all-graph-sources)
12. **Exact persistence of the trivial-representation component.** For a grading-compatible left-invariant metric on a positively graded nilmanifold, a single deformation onto constant maps preserves every Lipschitz level. [Proof](NilmanifoldPersistence.md#4-a-level-preserving-contraction-for-trivial-fundamental-group-image) · [Block–Manin–Weinberger, Question 1.4](https://arxiv.org/html/2505.16907v2#S1.SS3)

## Verification

The twelve results have written mathematical proofs that use the references identified in each manuscript. The [Lean file](ClassTwoInterpolation.lean) independently checks the class-two exponential interpolation identity. Its transitive axioms are the standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`. The main topology theorems remain written proofs. The working comparison included the [current project snapshot](https://github.com/Dugongue/MathProofs/tree/6a758fa9f9389ffe5db3fc5de12063bfc14611ef) and primary literature cited with each result.
