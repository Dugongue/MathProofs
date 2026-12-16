# Exact five-set counts, Bruhat paths and two extremal bounds

*Four research notes for independent review*

The question numbers refer to the [ProofAtlas Top 500, December 13 edition 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The path model covers the full stated finite-set target. The other three notes give results in restricted ranges or bounds. None of the arguments has been formally verified, and we make no priority claim.

## 344 · Planar k-sets

[The maximum number of planar five-sets at every size](FiveSets.md) counts all directions. For $n\ge14$ the answer is $\lfloor7n/3\rfloor$, reduced by one when $3\mid n$ but $18\nmid n$. The proof computes a periodic upper bound using 103 states and constructs point sets meeting it. The [certificate and coordinates](FiveChecks.md) cover all sizes. This answers the five-set and complementary cases. The extremal growth for general $k$ remains open.

## 379 · Maximal determinants

[Four possible determinant levels near the Hadamard bound](Levels.md) classifies the normalized spectrum from $\exp(-4/n-2/n^2)$ to one for multiples of four at least 65,536. At Hadamard orders in this range it determines the three highest distinct values and their multiplicities in terms of the number of labelled Hadamard matrices. The fourth value is attained exactly when a specified complementary pair of weighing matrices exists. This leaves the maximum at general orders unresolved.

## 399 · Kazhdan–Lusztig polynomials

[A suffix-closed path model](Paths.md) gives a nonrecursive finite set and statistic for every Coxeter system. A simultaneous marking of directed Bruhat paths is forced by block lengths and counts of subsets. The construction uses neither a reduced word nor a linear independence test. Its existence proof uses the positivity theorem. This is a different answer to a target also treated in [Shunia's mask construction](https://hexagonmath.org/pdf/2612.01387v1). The rule need not be efficient.

## 493 · Regular tetrahedron packing

[Clipped wedges and competing edge tests](Wedges.md) give the proposed upper density bound $0.999999794$. The guaranteed uncovered fraction is $2.06\cdot10^{-7}$, compared with $1.28\cdot10^{-7}$ in *Adaptive edge radii for regular tetrahedron packings* and $5\cdot10^{-8}$ in [Zhang and Yang](https://hexagonmath.org/pdf/2612.02294v1). We use their disk estimates. The optimal density remains unknown.

## Verification

[Checks for the four notes](Checks.md) contains the determinant, path, scalar and Universal Engine tests. For five-sets the finite certificate is part of the proof. Elsewhere the examples test selected steps. They do not replace the general arguments.
