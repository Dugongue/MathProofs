# A border rank gap with no low-rank slice

**Theorem.** For every fixed integer $k\ge1$, the following promise problem is NP-hard by deterministic polynomial-time many-one reductions. The input consists of $r$ linearly independent symmetric integer matrices with strictly positive entries, the third slices of a tensor $T$. Write $W$ for their complex span.

* In the positive case $W$ has a basis of squares of strictly positive integer vectors, and $T$ has rational rank $r$.
* In the negative case every nonzero member of $W$ has matrix rank greater than $k$, and the complex border rank of $T$ is at least $r+k$.

In particular estimating complex border rank to any fixed additive error is NP-hard, by taking $k$ greater than twice that error. The gap holds simultaneously in every positive grouped power with $r$ replaced by the corresponding power of $r$.

The starting comparison is David Ganz, [Complex Tensor Border Rank Is NP-Hard](https://hexagonmath.org/2612.02001v1). The promise here removes even the low-rank points of the entire negative slice space. This proof gives an additive gap and makes no claim of a fixed relative gap.

## From moments to slices

Use the [moment construction](Moments.md) with $t=2k$. Its columns are symmetric order-$t$ tensors. Flatten each column into a square matrix by taking $k$ indices on each side. The columns have nonnegative rational entries. Select a linearly independent subset spanning their space by rational elimination. The space is nonzero since the constant moment is one.

In the positive case the space is spanned by $v^{\otimes t}$ for zero-one vectors $v$ with constant coordinate one. Each flattened generator is the square of $v^{\otimes k}$. In the negative case every nonzero element has rank greater than $k$ on this cut by Section 4 of the moment proof.

Apply a common congruence $M\mapsto L M L^t$ with $L=I+\mathbf 1\mathbf 1^t$. This invertible integer matrix turns every nonzero nonnegative matrix in the chosen basis strictly positive entrywise and takes each generating vector in the positive case to a strictly positive integer vector. Clear positive denominators of the resulting slices separately. Their number $r$ is the flattening lower bound, and expressing them in the square basis on a positive instance gives a rational rank-$r$ decomposition. Coefficient signs in this expression are unrestricted. These operations have polynomial bit cost for fixed $k$ by the determinant bound.

## A subspace intersection bound

Suppose the $r$ independent slices of a tensor lie in the span of $s\le r+k-1$ independent rank-one matrices. Then $s\ge r$, and the span of any $s-r+1$ of these matrices meets the slice space nontrivially by dimension. This gives a nonzero slice combination of rank at most $k$. An exact decomposition of length at most $r+k-1$ gives such a spanning list by discarding dependent matrices.

On the open set of independent slices this property of having a low-rank combination is closed. Impose the minors of size $k+1$ on the combination and project out its coefficients in projective $(r-1)$-space. Projective projection is closed, and independence excludes a zero matrix. Hence the property persists for border rank at most $r+k-1$. This proves the gap.

Finally the slice space at grouped power $b$ is $W^{\otimes b}$ and has dimension $r^b$. Products of square bases work on the positive side. On the negative side fix row and column coordinates in every factor but one to obtain a nonzero submatrix of any given nonzero element, choosing the coordinates at a nonzero entry. This submatrix belongs to $W$, so the full matrix has rank greater than $k$. The same bound applies for every $b$.
