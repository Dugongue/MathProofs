# Hardness of approximating the symmetric border rank of a cubic

There is an absolute constant $\gamma>1$ for which it is NP-hard to distinguish real symmetric Euclidean border rank at most $r$ from ordinary complex border rank greater than $\gamma r$, even on fully specified symmetric zero-one tensors. This is a proposed mathematical proof for review.

The cubic forms are
$$
 F_G=\sum_i x_i^3+6z\sum_{\{i,j\}\in E(G)} x_i x_j
$$
for graphs of bounded degree. Zero-one refers to tensor entries. All vertices share the same variable $z$.

1. [The free diagonal](CubicDiagonal.md) determines both complex border ranks to within two terms. The proof includes an explicit six-row completion with two choices and a reduction from subset sum.
2. [The approximation gap](CubicGap.md) converts a bounded-occurrence satisfiability gap into a rank gap, then removes signs and weights. The negative instance also has large complex border cactus rank using the cited common-subspace theorem.

A useful direct consequence is hardness of approximating the smallest rank of a complex symmetric matrix with a prescribed bounded-degree adjacency matrix off the diagonal. Indeed the affirmative completions use no deletions, while the negative bound allows even deletion at unit cost. Both thresholds before the cubic step are linear in the formula size.
