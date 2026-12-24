# Agreeing almost surely and disagreeing on a single level

Let $`X=\mathbb N\times\{0,1\}`$ and give $`L=2^X`$ its usual order, topology and fair product measure. Consider the fixed continuous strictly increasing score

```math
h(Y)=\sum_{n\ge0}3^{-n-1}
\big(\mathbf 1_Y(n,0)+\mathbf 1_Y(n,1)\big).
```

Strict increase refers to proper inclusion. For each subset $`A`$ of the level $`E=\{Y:h(Y)=1/2\}`$ let $`g_A`$ output the full set when $`h>1/2`$ or $`Y\in A`$, and the empty set otherwise.

**Theorem.** Adjoin the maps $`g_A`$ to the semigroup of continuous monotone self-maps of $`L`$ with at most two values, closing under composition. The first-order theory of the resulting semigroup is computably equivalent to true third-order arithmetic. The same holds for its idempotents with just the two binary relations $`ef=e`$ and $`ef=f`$. All the added generators are idempotents, continuous off one common null set and equal almost surely.

The theorem also holds for the larger class of all monotone maps with at most two values continuous off $`E`$. Neither the score nor its level set is named in any language. In contrast, if one collapses functions modulo almost-sure agreement before asking about composition, composition need not be well defined. A constant right factor can select the very point where representatives disagree.

## Recovering the exceptional set

The ternary expansion of $`1/2`$ is uniquely $`0.111\ldots`$ in base three. Thus $`E`$ is the antichain of choices of exactly one atom in each pair. It is closed and nowhere dense, and its fair probability is at most $`2^{-m}`$ for every $`m`$. Arbitrary assignments to its points preserve monotonicity of the threshold test. Every point of $`E`$ is a discontinuity of every $`g_A`$ because changing one sufficiently remote chosen or unchosen coordinate accesses either strict side.

Use the cut interpretation of [Two values](TwoValues.md). For clarity, the image preorder recovers points as singleton images. Comparable pairs are exactly pairs forming two-point images, using coordinate cuts. The universally comparable points are the two bounds. For a chosen top, a point lies opposite top in a two-cell kernel exactly when those two points form an idempotent image with that kernel. Postcomposition by a continuous two-valued map suffices to choose those outputs. Thus we recover the oriented cuts and order. Both orientations work because complement sends the score to $`1-h`$ and the family of tie assignments to itself after reversing outputs.

Choose two nested available upper cuts whose difference $`F`$ is an antichain. Every such $`F`$ lies inside $`E`$. Indeed outside $`E`$ both cuts are locally constant, and every nonempty open set contains comparable distinct points. All compositions still have this continuity property since the rightmost map has finite image. Conversely $`E`$ itself is such a difference by using the all-true and all-false tie assignments. Therefore the **largest** antichain obtainable as such a difference exists and is precisely $`E`$. Largest is a first-order condition by quantifying over two more cuts and testing inclusion of their differences pointwise. No definition of continuity or measure is required in the structure.

The pairing of the atoms is now intrinsic. Two distinct atoms are partners exactly when no point of $`E`$ contains them both. Every subset of $`E`$ is the trace of a cut, by the tie assignments.

## Reading arithmetic of three types

Fix any origin $`o\in E`$. Its atoms index the pairs. A point of $`E`$ represents a subset of those indices by the positions at which it differs from $`o`$. This is a definable bijection with the full power set of the index set. For example the point with flips exactly at indices $`i,j`$ is specified by testing each atom below the origin and its partner. On points with exactly two flips a cut can therefore specify an arbitrary undirected graph on indices. On three flips it can specify an arbitrary three-uniform hypergraph.

Partition the origin indices into three infinite blocks with bijections to the first, using graphs of matchings on disjoint blocks. These are encoded by cuts on two-flip points. An arbitrary ternary relation on the first block can now be encoded by a cut on three-flip points, one flip per block. Binary relations use two blocks. Require an order of type $`\omega`$ on the first block by the least-element, successor, predecessor and well-order tests of [Two values](TwoValues.md), or simply require a well-order with a least element, no greatest element and an immediate predecessor for each nonleast element. Well-ordering is tested on all subsets, which are available as points. This also guarantees the required infinitude. Require addition and multiplication by their zero and successor recursions, using the ternary relations. Each successful chart thus presents the standard arithmetic structure.

Points of $`E`$ with flips confined to the first block give all subsets of the naturals. Traces of cuts on those points give all sets of subsets. Equality at each type is extensional. This proves the lower bound. For the upper bound code each map by two subsets of $`X`$ and a set of such subsets. In the generated semigroup membership is expressible by a finite list of generators and the composition condition, or by the simpler observation that every nonconstant composite retains the rightmost cut. Any comparable ordered output pair for that cut is available by continuous postcomposition. The larger class is coded by testing continuity outside the arithmetically defined $`E`$. These are third-order conditions. $`\square`$

## A restriction on competing examples

For a fixed effectively closed exceptional set which is a countable union of chains, every monotone two-valued map continuous off that set is Borel. Indeed the closure of a chain is a chain since comparability is closed. Intersect those closures with the exceptional set to obtain a countable closed cover there. Each chain embeds continuously in the real line by the strictly increasing score $`h`$. On a compact chain this embedding is a homeomorphism to its image, and every upper segment is Borel. Combine the restrictions on these pieces with continuity on the open complement. Borel codes give a second-order upper bound as in Two values. If the exceptional set contains an infinite coinfinite point, the one-point construction there gives the matching lower bound. Thus even among closed null sets, the order structure of the exceptional points can change the order of arithmetic.
