# A simultaneous transfer of partition shapes

The [interpolation theorem](Interpolation.md) gives numerical inequalities on noncrossing quantum functionals. We give a direct transfer of the underlying nonzero projections. The number of copies tested by the projectors can be arbitrarily large compared with the original block length.

Use the Schur–Weyl notation of [Christandl, Vrana and Zuiddam, Section 3.1](https://arxiv.org/pdf/1709.07851#page=17). On $m$ copies of a tensor, $P^C_\lambda$ is the central isotypic projector of the symmetric group acting on the copies of the legs in $C$, for a partition $\lambda$ of $m$. Fix a distinguished leg $i$. Use a family of cuts oriented to sides $C$ avoiding $i$, pairwise nested or disjoint. These projectors commute because the operator for a smaller side is central under simultaneous permutations of the larger side. The family of sides is fixed throughout.

**Theorem.** Suppose $S\preceq_M T$ for nonzero integral tensors. Given $\epsilon,\gamma>0$, with $\gamma<1$, for every sufficiently large $n$ put $R=\langle\lfloor2^{\epsilon n}\rfloor\rangle\otimes T^{\otimes n}$, with a common label at all legs. For every $m\ge1$ and every tuple of partitions with
$$
     \left(\prod_C P^C_{\lambda_C}\right)(S^{\otimes n})^{\otimes m}\ne0,
$$
there is a **common** $g\ge(1-\gamma)m$, $g\le m$, and partitions $\mu_C$ of $g$ whose Young diagrams satisfy $\mu_C\subseteq\lambda_C$, such that
$$
                    \left(\prod_C P^C_{\mu_C}\right)R^{\otimes g}\ne0 .
$$
The threshold on $n$ is independent of $m$. The label and removal of boxes are part of the conclusion.

## 1. Denominators

On $m$ copies of a $d$-dimensional space the projector onto a partition of at most $d$ rows has a common denominator at most $2^{O(m\log_2(2d))}$. Here is a proof that avoids a factorial loss. The central formula is
$$
           \frac{\dim[\lambda]}{m!}\sum_{\pi\in S_m}
                 \chi_\lambda(\pi^{-1})\,\pi .
$$
The character is an integral combination of permutation characters on words of fixed content with $d$ letters. Indeed the content spaces of $(\mathbb C^d)^{\otimes m}$ are the word modules. By Schur–Weyl duality their multiplicities are the weight multiplicities of the polynomial irreducibles of $\mathrm{GL}_d$. For contents in decreasing order this matrix is unitriangular in dominance order, by the highest weight property and the one-dimensional highest weight space. Invert it over the integers.

For a word character, the matrix entry between words $x,y$ after averaging is a sum over content words $z$ of probabilities that a uniform permutation sends $(x,z)$ to $(y,z)$. Each is zero or the reciprocal of a multinomial coefficient on at most $d^2$ symbols. Thus a common denominator divides the least common multiple of all such multinomials of order $m$.

For $s=d^2$ the exponent at prime $p$ of this least common multiple is bounded by $\sum_{j\ge1}\min(s,\lfloor m/p^j\rfloor)$, by the factorial valuation formula. The elementary Chebyshev bound $\sum_{p^j\le x}\log p=O(x)$ follows by bounding the contribution in $(l,2l]$ by $\log\binom{2l}{l}$ and summing dyadically. Prime powers up to $m/s$ contribute $O(m)$ to the log denominator. Grouping the remaining powers up to $m$ in dyadic intervals gives $O(m)$ per interval over $O(\log(2s))$ intervals. This proves the bound. Projector entries in the orthonormal word basis have modulus at most one.

## 2. Transfer

At block length $n$ every grouped dimension is at most exponential in $n$. The product projector therefore has a common denominator $2^{O(nm)}$ or smaller, in the sense of an integer bounded by this quantity. Its entries have modulus at most one. Fix an output coordinate with nonzero value on the target power and fix its $i$ coordinates. Since the projectors do not touch $i$, clearing the denominator gives an integral linear functional of length at most $2^{Knm}$ on the product of the other spaces, nonzero on a product of $m$ target slices. Here $K$ is uniform in $m$ and the shapes.

Take the list in [the finite approximation lemma](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md) at accuracy $2^{-An}$ for all real target slice combinations with $A$ a sufficiently large constant. Let $U$ be its joint slice span. Each target slice is a sum of integral vectors of the form $u+e$ with $u\in U_{\mathbb R}$, $\|u\|_\infty\le2^{Ln}$ and $\|e\|_\infty\le 3\cdot 2^{-An}$ for $L$ independent of $A$. This follows by subdividing the segment from zero to the slice and taking differences of integral translates as in [the polynomial argument](Polynomial.md).

The functional detects some product of those integral vectors, so has absolute value at least one on it. If it vanished on all products with at most $\lfloor\gamma m\rfloor$ arbitrary positions and all other factors in $U$, expansion would bound this value by
$$
        2^{Knm+m+Lnm}(3\cdot2^{-An})^{\lfloor\gamma m\rfloor+1}<1
$$
for $A$ sufficiently large and all large $n$. Thus the product projector is nonzero on a tensor of slices with $g\ge(1-\gamma)m$ good positions in $U$. By simultaneous permutation put these positions first. The entire product commutes with this permutation.

For each full projector insert the identity decomposition into isotypes of the first $g$ positions on that side just before applying the projector. Only diagrams $\mu_C\subseteq\lambda_C$ survive there, by the symmetric-group branching rule (successive single-box removal). To justify doing this simultaneously, order the full projectors with larger sides acting last. A good-position projector for a larger side commutes past earlier full projectors on subsets, since permutations of the good positions on the larger side act by simultaneous permutations on the subset and its complement there. Disjoint supports commute as well. The good-position projectors also commute with each other. Thus some product of the indicated good-position projectors is nonzero on the good factors alone.

Finally $U$ is contained in the span obtained by taking one map on each leg of $R$ off $i$ and allowing arbitrary contraction against leg $i$. Use the corresponding block maps of the list on each of those other legs. This gives the containment because one can select a single list member on leg $i$ and apply any of its slice rows there. In every good position the off-$i$ maps are identical. Hence they intertwine the permutation actions, while the independent contractions on $i$ commute with the projectors. The claimed product is nonzero already on $R^{\otimes g}$. $\square$

For example the entropy of each $\lambda_C/m$ is at most the entropy of $\mu_C/g$ plus $h_2(1-g/m)+(1-g/m)\log_2 d_C$, since the missing boxes give a second distribution on at most $d_C$ rows, the target dimension at that side. This gives a separate route to the numerical modular inequalities. The simultaneous reordering step for the projections is where noncrossing is used.
