# Measuring entropy increments changes the optimal capacity

Fix $m\ge2$ atoms with positive rational probabilities at zero and rational affine dependence on a parameter. Take integer linear combinations of natural-log entropies of deterministic observations. Continue them along closed paths based at zero, avoiding the roots of nonconstant block masses. Measure the **increment** from each initial value. What is the maximum number of outputs whose joint increments are exactly $(2\pi i)\mathbb Z^s$?

| Allowed observations | Maximum $s$ |
|---|---:|
| At most two outcomes | $2^{m-1}-1$ |
| At most three outcomes | $2^m-m-1$ |
| Arbitrary number of outcomes | $2^m-m-1$ |

Thus ternary observations already achieve the unrestricted optimum, and binary ones fall short for $m\ge3$. The initial values here may be nonzero. Requiring them all to vanish costs [order $2^{m/2}$ additional coordinates](../TensorMethodsCorner/Entropy.md). For either rule, ternary observations suffice for every integer combination of partition entropies.

## Block incidence and refinement

Index coordinates by the $N=2^m-2$ nonempty proper subsets $A$. Let $H$ have column $(1_{i\in A}-1_{m\in A})_{i<m}$. A signed integer vector $b$ records multiplicities of partition blocks in an integer combination exactly when $Hb=0$. Indeed, each partition covers each atom once. Conversely use a partition with block $A$ and all remaining atoms singleton $b_A$ times for each nonsingleton $A$. The singleton corrections are then equal and supplied by the discrete partition. Ignore the trivial partition of zero entropy.

Splitting one proper block $A$ into $B,C$ changes entropy by the entropy of $(B,C,A^c)$ minus the entropy of $(A,A^c)$. Start with a binary partition and refine repeatedly. This integer identity also holds after continuation along every common path. This explains the arity-three assertion.

The first $m-1$ singleton columns form the identity in $H$. All increments therefore come from at most $N-m+1$ independent block vectors. With only binary observations there are at most $N/2$ different partitions. These upper bounds permit root collisions.

## Realizing both bounds

Choose slopes summing to zero so every nonempty proper block mass has a distinct root. Such rational choices exist for every positive rational starting distribution. Each prohibited zero slope or equality of normalized slopes is a proper linear condition on that hyperplane. Indeed the difference between normalized indicator vectors could be constant only if it were zero, by taking its expectation at zero.

Write the probability of block $A$ at zero as the reduced fraction $u_A/v_A$. A circuit around its root contributes $-2\pi i\, b_Au_A/v_A$. First consider each binary partition $(A,A^c)$ separately. Multiplying its entropy by $v_A$ gives the coprime integers $u_A,v_A-u_A$ as winding coefficients. Independent circuits at this disjoint pair of roots therefore give exactly one full integer coordinate per partition.

For unrestricted observations let $K$ be the integer kernel of $H\operatorname{diag}(v_A)$. Its rank is $N-m+1$. Take an integer basis of $K$ as rows and multiply column $A$ by $u_A$ to get a matrix $C$. Each row gives integer increments in units of $-2\pi i$ by using $b_A=v_A x_A$ for the original basis row $x$. This spans exactly the allowable integral winding rows.

**Sufficient arithmetic criterion.** If the reduced numerators $u_A$ are pairwise coprime then all $N-m+1$ rows achieve full joint increments. The kernel is a direct summand of the integer lattice, so its basis retains full row rank modulo every prime $p$. Scaling kills at most one column, say $A$. No nonzero reduced kernel vector can be supported there alone, because $p\nmid v_A$ and the column of $H$ is nonzero modulo $p$. Thus $C$ retains full row rank modulo every prime, and [Smith normal form](https://math.mit.edu/~rstan/papers/snf_survey.pdf) shows that its columns generate the full integer lattice.

To meet the criterion take $M=2^{m-1}-1$, $D=2\operatorname{lcm}(1,\ldots,M)^2$ and assign the first $m-1$ atoms masses $2^{i-1}/D$ for $1\le i<m$. Give the remaining mass to the last atom. Each nonempty subset of the first atoms has a unique numerator $k$ before reduction, $1\le k\le M$. Its reduced numerator is one. Its complement has reduced numerator $D/k-1$, whose prime divisors all exceed $M$. A common divisor prime for two such complements would divide the difference of the corresponding $k$'s, which is impossible.

**Scope and prior work.** The refinement identity is related to classical [Shannon entropy recursion](https://www.mdpi.com/1099-4300/10/3/261). The proposed result is the exact lattice capacity when both circuit orientations are allowed. The construction may need large denominators. No optimal bit bound or claim of priority is made.
