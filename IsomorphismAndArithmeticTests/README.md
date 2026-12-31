# Sublinear nondeterminism for graph isomorphism and comparisons on tensor weight lines

These are informal mathematical proofs for review. All the combinatorial bounds below are independent of the analytic claims in the [December 31 preprint release](https://raw.githubusercontent.com/openai/math/main/history.md). No priority claim is made.

## Worst-case bounds

For an absolute $\delta>0$ write
$$
                 B(n)=1+\frac{n}{2^{(\log_2(n+1))^\delta}}.
$$
This is $o(n/\log^j n)$ for every fixed $j$. It is much larger than $\log n$.

**[Graphs](Graphs.md).** For arbitrary $n$-vertex graphs, a polynomial-time verifier guesses $O(B(n))$ **bits**, by guessing only the images of a short list of vertices. Thus the number of accepting paths is at most $2^{O(B(n))}$. The same scale bounds the number of adaptive smart Unique-SAT calls for either decision or the exact count, and the number of globally unambiguous alternating blocks for either decision. The proof uses a refinement followed by removal of successive balls, then the largest-color-class bound of Babai. No orbit information is supplied.

**[Finite-field tensors](WeightLines.md).** Use ordinary or special-linear comparison on three distinct named spaces and let $n$ be their total dimension. Assume smooth ordinary stabilizer schemes with one-dimensional maximal-torus weight spaces in each mode. The number of accepting paths for comparison is at most $2^{O(B(n))}$ and the number of smart calls for either decision is $O(B(n))$. The bit bound holds in polynomially bounded characteristic. In general we allow additional uniquely verified arithmetic. Neither the field size nor the Frobenius cycle lengths nor the incidence degrees are restricted. The argument uses earlier geometric descent and coefficient compression. A separate calculation with shared scalars handles arbitrary multiplicity of small components. It restores permutations of repeated components before imposing determinants.

Neither a unique maximum certificate nor the above estimates give unrestricted FewP or two-sided unambiguity. In particular these proofs do not give an unrestricted tensor analogue of the graph theorem.

## What the four preprint families contribute

* [Arithmetic](Arithmetic.md) uses Dedekind GRH, a specialization of the stated theorem in family 389, Paper VII. The difference of two Galois orbit counts gives a prime-field test for rational tensor comparison with small geometric automorphism group after the indicated scalar normalization. The rational conclusion has explicit Galois hypotheses.
* [Cubics](Cubics.md) takes the single-count question of family 389, Paper XX to finite fields. A smooth rational affine cubic records the difference of two counts over every extension. For comparison, equality with the affine-space count is equivalent to an actual piecewise isomorphism. The proof uses explicit pieces.
* [Random presentations](Presentations.md) gives a high-density promise on every orbit after padding. With probability at least $1-N^{-a}$ over presentation, both decisions have $O(\log N)$ ambiguity for any fixed $a>0$. For tensors this uses the cited subgroup coding input. A separate statement for Martin-Löf random advice has a conditional application to family 391, Paper IV.
* [Quadratic returns](Returns.md) encodes graph comparisons as exact conjugacies, preserving their number. The small-characteristic version uses a bilinear product with one shared basis change. The interpretation as projected second-order data uses family 390, Paper IV conditionally.
* [Profile observations](Profiles.md) applies the prescription in family 388, Paper V conditionally. Equal-interval response kernels distinguish nonisomorphic graphs by a uniform quantitative gap for every coupling. The statement concerns the observations and makes no claim about computing a velocity field.

The applications identify the specific preprint assertions they use. They do not constitute a verification of those manuscripts.
