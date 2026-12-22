# Sparse phase tests for Erdős similarity

Does each infinite real set $A$ admit a compact set of positive measure containing no $x+tA$ with $t\ne0$? These twelve results are written proofs for review. They leave the arbitrary bounded case open. Several are intermediate estimates or adaptations of known methods. No priority claim is intended.

* [Theorems 1–5](Sparse.md) construct a sequence for any prescribed lower bound on diameter divided by minimum gap as a function of subset size, starting at size three. A large compact set forces a prescribed vanishing fraction of omissions up to a constant on selected levels even for nonlinear maps. The sequence has no accurate three-by-three sum grid.
* [Theorems 6–9](Tests.md) give sufficient criteria for a **given** pattern. In particular one can separate the cost of trying tests from the cost of repairing the surviving slope intervals.
* [Theorems 10–12](Infinity.md) extend the two-parameter argument at infinity to varying changes of variable, nonlinear growth families and unbounded linear images of planar inputs.

## How the results fit together

For each fixed slope the translation must be eliminated completely. In Theorem 1 the choice of a row may depend on the slope, but the good row works for every translation. This lets the proof use very small clusters at unrelated positions. In Theorem 7 this order is reversed only after accounting for a finite translation grid. A failed grid point is repaired with an actual interval. In Theorem 10 the anchor turns the second parameter into a single common circular phase.

The bounded construction gives one way to keep the first quantifier order even when large sum grids are absent. To settle the full question it would suffice to establish the estimate in Conjecture 1. Every infinite bounded set has a monotone subsequence converging to an accumulation point. Translate, reflect if necessary and pass to a subsequence with ratios at most $1/2$. Avoiding this subpattern suffices, and an unbounded set cannot fit inside a compact interval under a nonzero dilation.

## Five conjectures

These are proposals, with no claim that they are independent or previously unasked.

1. **Repair on separated scales.** For every positive sequence with $a_{i+1}\le a_i/2$ and every compact interval of slopes away from zero, the bound in Theorem 6 has infimum zero using only finite periodic tests at internal nodes and the explicit cost of Theorem 7 at leaves. This would settle the problem by the reduction above. The key estimate would have to charge very small terminal intervals only on branches that actually reach them.
2. **A quantitative test on factorial gaps.** For $A_N=\{2^{-j!}:1\le j\le N\}$ and slopes $[1,2]$, open deletions of measure $O((\log N)^{-1/2})$ in $[0,1]$ suffice to hit every contained translate of every such dilate. This tests the rate in a fixed finite problem. The probes have extreme separation even on a logarithmic scale.
3. **Logarithmic perturbations.** For each integer $b\ge2$ and fixed sequence $|\epsilon_j|\le 1/10$, one compact set of arbitrarily large measure in $[0,1]$ misses infinitely many points of every nonconstant affine image of $(b^{-j^2+\epsilon_j})$. This asks for stability under prescribed independent shifts of the logarithms where adjacent ratios go to zero.
4. **Omissions in every large block.** There exists a strictly decreasing positive null sequence with successive ratios tending to zero and a compact set of positive measure missing at least $2^n/n^2$ terms of every fixed nonconstant affine image in each sufficiently late index block $[2^n,2^{n+1})$. The starting index may depend on the image. The clustered rows of Theorem 2 do not have vanishing successive ratios.
5. **Three independent columns at infinity.** For every real sequence tending to positive infinity and every tolerance there is a set large at infinity missing infinitely many terms of every $\lambda x_i^2+t x_i+b$ with $\lambda\ne0$. The free constant adds a second residual phase after anchoring. A proof would extend Theorem 11 beyond two coefficients.

## Literature and scope

The following distinctions matter for the proposed tests.

| Source | What it supplies |
|---|---|
| [Erdős problem 120](https://www.erdosproblems.com/120) | The positive-measure similarity question. The [withdrawn Cruz–Lai–Pramanik manuscript](https://arxiv.org/abs/2001.02395) reports a gap in Proposition 3.3. |
| [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454) | The geometric case and the use of nested grids to control translations. |
| [Jiang and Xi](https://arxiv.org/abs/2610.11449) | Positive null sequences with adjacent ratios bounded below. The sequences in Conjectures 2–4 lie outside that assumption. |
| [Mora Cuéllar and collaborators](https://arxiv.org/abs/2607.03584) and [Ganz](https://hexagonmath.org/pdf/2612.05234v1) | A geometric summand and then two arbitrary infinite summands with independent dilations. Theorem 5 compares the resulting approximate grid mechanism with the present construction. |
| [Burgin, Gao and Yip](https://arxiv.org/abs/2611.19824v2) | Polynomial sumsets and analytic images under a positive Assouad dimension hypothesis. Theorem 3 gives examples at dimension zero. |
| [Iosevich and collaborators](https://arxiv.org/abs/2609.04456) | Fourier decay on the input pattern. Theorem 8 permits a different finite measure for each window. |
| [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) | Exceptional slope estimates. Vanishing measure leaves open whether any slope survives. |
| [Left to Solve, scale reduction](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2.R2.H2) | Related finite tests using relative scales. Theorem 9 keeps the local probability of each interval under each dilation. |
| [Yip](https://arxiv.org/abs/2611.14056) | Affine avoidance in the large for unbounded sets, the starting point of Theorem 10. |
| [Li, Wang and Xu](https://arxiv.org/abs/2512.02146) | Higher-dimensional affine avoidance for slowly decaying vector sequences. Theorem 12 instead concerns escape to infinity. |
| [Jung and Lai](https://arxiv.org/abs/2410.01275) | Topological universality on the line is equivalent to strong measure zero. This does not decide the measure question for countable sets. |