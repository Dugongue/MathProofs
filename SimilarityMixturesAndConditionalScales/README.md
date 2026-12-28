# The Erdős similarity problem through mixtures and finite tests

**Status.** These notes give partial results and an exact reformulation of [the similarity conjecture](https://www.erdosproblems.com/120). They leave the general conjecture open. A set is measure universal if every positive Lebesgue measure subset of the line contains some translate of a nonzero dilate of it. Testing compact targets suffices by inner regularity. For bounded patterns one may take the closure, since copies in compact targets contain their limit points in the target. Unbounded patterns already fail on bounded targets.

## What would rule out a universal sequence?

The strongest general test in these notes concerns an arbitrary infinite compact pattern $A$. Fix one point $a$ of $A$ and a compact host $E$ of positive measure. At $y\in E$ consider the scales
$$
                  S_y=\{s\ne0:y+s(A-a)\subset E\}.
$$
If $A$ is universal, for every $0<\beta<1$ we must have
$$
 \frac{|\{y\in E:S_y\text{ meets at most }2^{(1-\beta)n}
 \text{ dyadic cells of length }2^{-n}\}|}{|E|}\longrightarrow0 .
$$
The same holds for the common scale set of any fixed finite number of independent locations in different hosts, with arbitrary fixed nonzero coefficients. Thus a positive proportion of sparse locations along even one subsequence of resolutions would suffice to disprove universality. The estimate is convergence in probability. It does not give an almost sure lower box dimension bound.

## Proof guide

1. [Exact mixtures](mixtures.md) gives an equivalent formulation. Fix any full-support probability on the pattern. Every probability density on the line must be an exact mixture of its affine images. The note also constructs hosts excluding positive-length pieces of smooth parameter curves.
2. [Periodic grids](grids.md) controls exceptional scales for any finite pattern of size $N$ and diameter-to-spacing ratio $R$. A deletion of measure $\alpha$ leaves at most $O(R\exp(-c\alpha N))$ intervals of length $O(1/R)$ in a fixed band where a translate can survive with few misses. The count permits changing translations and sublinear omissions. A Sidon example uses the absence of four-cycles in affine incidence graphs.
3. [Conditional scales](conditional.md) combines the first two arguments. Many independent affine charts share one unknown scale. Ratios cancel it, giving conditional packing and entropy bounds while the aggregate output distribution remains exact. Section 6 proves the test above. It also permits a predictor to choose a short list of cells after seeing the observed point.
4. [Growing runs](runs.md) uses a separate tree construction. A single compact host of arbitrarily large measure in the unit interval excludes all affine copies of all subsequences of geometric progressions with gaps eventually bounded by a prescribed nondecreasing $h(n)=o(\log\log\log n)$. The result allows both signs, growing menus of coefficients under a size restriction and errors. It builds on the [geometric case](https://arxiv.org/abs/2611.02454) and earlier fixed-block arguments.

## The remaining obstruction

For arbitrary fast decay the ratio $R$ can grow so fast that the grid bound still allows many intervals. A set of scales of zero length may still have box dimension one. The entropy and packing statements are necessary conditions for universality. They do not contradict the gauge estimates at such spacings. The growing-run proof also requires sufficiently many indices on the tested ranges of physical scales.

The group action here is the ordinary real affine action. The proofs use observations of a common parameter, independent chart changes and finite incidence structures. No complexity-class assertion or reduction from finite tensor isomorphism is needed. These are research arguments for independent review, without a claim of priority.
