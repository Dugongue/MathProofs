# Sierksma's conjecture and Tverberg partitions on a sphere

Let $T_r(X)$ count unordered partitions of the labels of $X$ into $r$ nonempty blocks whose ordinary convex hulls have a common point. Put $n_d=(d+1)(r-1)+1$ and $F=(r-1)!$. Sierksma asks whether $T_r(X)\ge F^d$ for every $n_d$-point set in $\mathbb R^d$. This note gives an informal reduction to configurations of distinct points on a round sphere. The universal lower bound remains open in the sources located. Priority for the reduction has not been established.

## Prior proof check

Sarkaria's 1997 preprint explicitly claims the full result, via a stronger formula assigning a sign to every partition. The parity argument below rules out that formula. The affine unsigned inequality is still posed as a conjecture in the October 2026 preprint by Matija Blagojević and Pavle V. M. Blagojević. They obtain bounds also for non-prime-powers. [Sarkaria, Theorems 1 and 2](https://arxiv.org/abs/math/9703208) · [Blagojević and Blagojević](https://arxiv.org/abs/2610.32086)

The cases $r=2$ and $d=1$ follow from Radon's theorem and the median matching argument, respectively. Hell proved the seven-point planar case, and Soberón gave an elementary proof. For the nine-point case $(d,r)=(3,3)$, Sungsoo Na's public Lean solution states the bound of eight for every labelled nine-tuple, even with coincident points. The theorem uses unordered finite partitions and a common point of ordinary convex hulls. It is an externally reported formalization. No independent build was performed here. [Soberón, Theorem 2](https://arxiv.org/html/2604.18485v1) · [Na, solution source and verification description](https://github.com/TEAM-42KR/sierksma33)

Schöneborn and Ziegler already obtained a factorial correspondence in a lift from planar winding partitions to three-dimensional winding partitions in the proof of their Theorem 4.3. Bukh, Loh and Nivasch constructed large families attaining Sierksma's number. The statement below uses ordinary affine partitions in every dimension, constrains the output to a round sphere, and starts in any generic configuration chamber. [Schöneborn and Ziegler, §4](https://arxiv.org/abs/math/0409081) · [Bukh, Loh and Nivasch](https://arxiv.org/abs/1611.01078)

## Exact lift to a sphere

**Theorem.** From any strongly generic $n_d$-point configuration $Y$ in $\mathbb R^d$, one can construct $n_{d+1}$ distinct points $Z$ on a round sphere in $\mathbb R^{d+1}$ with
$$
T_r(Z)=F\,T_r(Y).
$$
Every partition downstairs has exactly $F$ extensions upstairs. An arbitrarily small preliminary perturbation of $Y$ within the region where its list of partitions is fixed is allowed. All the points of $Z$ can lie in an arbitrarily small spherical cap. Their list of partitions is stable under small perturbations, even in the ambient Euclidean space.

**Genericity and minima.** Use strong general position for affine hulls of disjoint subsets. At the critical cardinality every Tverberg partition consists of affinely independent blocks. Their affine hulls meet in a single point $q$, and the barycentric coordinates of $q$ in each block are strictly positive. Indeed, take minimal supports in each block. The sum of their dimensions is at most $n_d-r=d(r-1)$, while a nonempty intersection in strong general position requires at least $d(r-1)$. Equality forces use of every vertex and an intersection of dimension zero. The affine equations for the block weights and common point are square and nonsingular, so positivity persists locally. Conversely, the realization condition for each fixed index partition is closed, by compactness of the coefficient simplices. There are finitely many index partitions. It follows that a generic input has a neighborhood with the same list, and that an arbitrary input can be approximated by a generic one with no larger count. In particular a minimum over all inputs is attained on a generic chamber. [Perles and Sigron on strong general position](https://arxiv.org/abs/1409.2899)

**Radial construction.** Take the origin $O$ in $\mathbb R^{d+1}$ and the sphere with equation $\|z\|^2=z_{d+1}$. Lift each old point by
$$
p_i=s_i(y_i,1),\qquad s_i=\frac{1}{1+\|y_i\|^2}.
$$
The $p_i$ lie on this sphere and have positive last coordinate. At first put all $r-1$ distinct *labels* for the new vertices at $O$.

Fix a base partition and write $\alpha_{Bi}$ for the barycentric coordinates of its common point $q$ in a block $B$. The convex hull of the lifted vertices of $B$ meets the ray through $(q,1)$ at a unique point $t_B(q,1)$. Renormalizing the barycentric weights gives
$$
t_B^{-1}=\sum_{i\in B}\alpha_{Bi}/s_i
=1+\|q\|^2+\sum_{i\in B}\alpha_{Bi}\|y_i-q\|^2 .
$$
Indeed the new weights are $t_B\alpha_{Bi}/s_i$, which are positive and sum to one. Adding $O$ to the block changes the intersection with the ray into the interval from height zero to $t_B$.

We can arrange for the $r$ heights to be distinct in **every** base partition. Each pairwise equality is closed locally. At most one of the two disjoint blocks is a singleton. Dilate a nonsingleton block about its $q$ by a factor close to one, holding all other sites fixed. The point $q$, the two barycentric coefficient lists and the two affine hulls stay fixed. The moving block's strictly positive variance is multiplied by the square of the dilation factor. Thus the equality has empty interior. Avoid the finitely many equalities within the original chamber. A common translation of all old sites preserves all variance differences. Translating far enough makes every $p_i$ arbitrarily close to $O$ on the fixed sphere.

**All extensions and their multiplicities.** At least one of the $r$ blocks upstairs gets no new label. It contains only old vertices, so a common point must have positive last coordinate. In particular no block can contain only apex labels. Central projection onto the plane of last coordinate one now takes any partition upstairs to a partition of all old labels downstairs. To see containment, discard the apex weights and renormalize the old weights after multiplying them by $s_i$. This produces convex coefficients in every projected block. The projected common point has to be the unique $q$ of that base partition.

The block without an apex forces the common height to equal its $t_B$. All blocks have maximum height $t_B$ on this ray. Consequently the unique minimum-height block must be the block without an apex, and each other block must have an apex. The $r-1$ labels are therefore assigned bijectively to those $r-1$ blocks. Every such assignment works at the minimum height, with strictly positive barycentric weight on every used vertex. Different assignments are distinct unordered partitions because their restrictions to the old labels identify the blocks. This gives exactly $F$ extensions.

**Splitting the coincident sites.** For a surviving partition, write $W_B=\operatorname{span}\{(y_i,1):i\in B\}$. The common intersection of these linear spaces is precisely the line through $(q,1)$. Any independent direction in their intersection would give a second point in the intersection of the base affine hulls at height one. The affine span of each augmented block is $W_B$. The remaining, unaugmented block meets that line at its one prescribed height, even for affine coefficients, by the same normalization equation. The lifted block vectors are linearly independent within each block since the base sites there are affinely independent. Thus the augmented affine system has a unique solution. It is square: there are $n_{d+1}$ barycentric unknowns, and after eliminating the common point there are $r+(d+1)(r-1)=n_{d+1}$ equations. Its determinant is nonzero and its solution is strictly positive. All surviving partitions persist under small independent movements of the new sites. Closedness and finiteness exclude all the absent partitions in a common neighborhood. Choose distinct new sites on the sphere in this neighborhood, avoiding every old vertex. This proves the theorem for honest sets.

## What this proves about the conjecture

Let $M_d(r)$ be the unrestricted minimum and $S_D(r)$ the minimum for configurations on a round sphere in ambient dimension $D\ge2$. Then
$$
M_{d+1}(r)\ \le\ S_{d+1}(r)\ \le\ F M_d(r).
$$
In particular, **a sharp lower bound for all inscribed configurations in dimension $D$ proves the unrestricted conjecture in each smaller dimension for the same $r$**. A counterexample in any dimension produces inscribed counterexamples in every higher dimension. Those counterexamples can be confined to arbitrarily small spherical caps, and all their points are exposed vertices.

For fixed $r$, $M_d(r)/F^d$ is nonincreasing and at most one. The latter also follows by iteration from the line: for $2r-1$ distinct line points the median is a singleton and the two sides match in exactly $F$ ways. For $D\ge2$ the normalized spherical minimum lies between the normalized unrestricted minima in dimensions $D$ and $D-1$. In particular a spherical lower bound $(1-o(1))F^D$ along arbitrarily large dimensions would already prove the **exact** unrestricted conjecture in every dimension. The known estimates located do not provide this asymptotic bound. Sharp equality configurations on a round sphere follow unconditionally by starting on a line and iterating, with a partition-preserving generic perturbation before the next lift. This last assertion concerns the constructed configurations.

For example, a proof of 216 partitions for every 13-point set on the ordinary sphere in $\mathbb R^3$ would imply 36 partitions for every ten-point set in the plane. The argument also gives 36 exactly on an open family of planar ten-point configurations containing examples on a circle. It does not establish the universal ten-point bound.

## Why the signed-count route fails

There is a short parity test for the 1997 claim that a sum with one sign $\pm1$ per unordered partition is always $F^d$. In the plane take three segments on three distinct lines crossing at an interior point of each segment, and a seventh point off the three lines. Choose the six endpoint distances and the seventh point generically subject to this concurrence. There are no collinear triples or other concurrent triples of lines through disjoint pairs. For the latter assertion, any other pairing of six sites has a line joining sites on different original lines or using the seventh point. Vary an endpoint along its original line, or move the seventh point freely. The intersection of the other two lines is fixed and the varied line can avoid it; generically that intersection is not its fixed endpoint. The excluded incidences are finite in number.

Translate one of the original segments a short distance across the common crossing, taking configurations on the two sides. Partitions with a singleton keep the same status, because triangle membership of a site is stable without three collinear points. Partitions with no singleton consist of two pairs and a triple. Their status can change only when the crossing of the two segments meets an edge of the triangle, since the segments themselves continue crossing or remain disjoint in the absence of collinearities. At our sole concurrence the only affected candidates assign the seventh site to one of the three original pairs to make the triangle, leaving the other two pairs as segments. Each of the three candidates works on exactly one side: the crossing passes transversely across the relative interior of that triangle edge. All other candidates retain their status. Thus the two nearby generic configurations have opposite count parities. One has an odd count, and no sum of one sign per partition on it can equal four. This rules out the stronger signed formula while leaving the unsigned lower bound intact. A different signed identity with extra constraints, such as those in Na's nine-point proof, is compatible with this argument.

All arguments here are informal. No enumeration, numerical search, or Lean proof execution was used.
