# One finite-dimensional rank body carries the approximation problem in every dimension

Work over $k=\mathbb Q$ or any fixed finite field of odd characteristic. For $n\ge1$ let $K_n$ be the closure of vectors
$$
 r(S)=\frac{\dim\sum_{i\in S} V_i}{\dim\sum_{i=1}^n V_i},
 \qquad S\subseteq[n],
$$
from finite-dimensional arrangements of nonzero total span over $k$. It is compact and convex by repetition and direct sums. An approximation to a body means a finite list of rational points within prescribed Hausdorff error, using the maximum norm. A real oracle supplies arbitrary absolute precision.

**Theorem.** There is a fixed $n_*$ such that each of the following approximation tasks computes all the others, with a common choice of $n_*$ for all indicated fields.

1. Evaluate one number $h_k(U)$ for the [universal graph](Algebra.md).
2. Evaluate $h_k$ on arbitrary finite nonempty graphs.
3. Approximate $K_n$ uniformly in $n$.
4. Approximate $K_{n_*}$ alone.

Moreover the degree in question is that of a computably enumerable set. In particular noncomputability of normalized rank bodies as a family would imply a single noncomputable ordinary graph value. These claims concern approximations and do not require deciding exact membership or testing equality of values.

## Reading a graph from a body

Number the vertices of $G$ from $1$ to $n$, and let $A_i$ be the set of nonneighbors of $i$ other than itself. Then
$$
 \frac1{h_k(G)}=\max_{r\in K_n}
 \min_i\left(r(A_i\cup\{i\})-r(A_i)\right). \tag{1}
$$

Indeed in a rank factorization of a fitting matrix with block size $b$, take $V_i$ to be the column space of the $i$th block of the right factor. It has dimension $b$ and intersects the span of conflicting columns trivially by the corresponding row test. Conversely for an arrangement take $b$ the least unnormalized increment. Inside each $V_i$ choose $b$ vectors independent modulo the conflicting span, and a row map killing that span and sending the vectors to the standard basis. This gives a fitting matrix whenever $b>0$. Passing to the closure proves (1). The objective is $2$-Lipschitz, and its maximum is at least $1/n$. Taking $n_*=|V(U)|$ proves that task 4 computes task 1. The [universal graph theorem](Algebra.md) gives the reduction from task 2 to task 1 as an oracle.

## Reading arbitrary support values from graphs

For an integer vector $a$ write $H=\max_{r\in K_n}a\cdot r$. We give the details ensuring that the graph for this objective can be chosen effectively. Use the sign encoding of subspace sums in [the directional derivative proof](Directions.md), through its equations for $p_I$, without the output forms or rank comparisons. Impose $p_{[n]}=e$ and require a partition into four events beginning with $e$, each conjugate to $e$ by a sign. Exact arrangements on their total spans lift by the four-copy construction there, taking block swaps as conjugators.

With residual ranks at most $\eta$ in dimension $m$, the corner rank is $m/4+O(\eta)$, since the four ranks differ by at most $\eta$ from the first and their sum differs from $m$ by $O(\eta)$. For the latter statement compose the sum map from the external sum of their images with the column of projections in both orders, using the partition equations. 
The sum ranks of the actual singleton images differ from $\operatorname{rank}p_I$ by $O(\eta)$, including for the full span. Thus
$$
 \sum_I a_I\operatorname{rank}p_I\le Hm/4+C\eta ,
$$
using $|H|\le\|a\|_1$. A zero span also satisfies the estimate by the full-span error bound.

Apply the [partition conversion](Compiler.md). Give every part weight $K$ times its partition multiplicity and add $|a_I|$ to the positive or negative binary part of $p_I$ according to the sign of $a_I$. With $b$ partitions and $A=\sum_{a_I<0}|a_I|$, the maximum normalized packing sum in the sense of supremum is
$$
 Kb+A+H/4
$$
for sufficiently large integer $K$. Indeed the negative parts have ranks at most $m-\operatorname{rank}p_I$, and the lost partition weight absorbs all errors. Exact lifts approach equality. The constants here are effective. In the corner estimates each sum loses at most one residual rank per summand per failed equation, and each block matrix loses at most the sum of the bounds for its blocks. For the conversion one can enumerate finite ideal certificates over the dyadic rationals expressing each original equation as a sum of left and right multiples of the partition and conflict equations after substitution. The algebraic deductions in the appendix ensure termination. Count the summands to bound residual rank by a multiple of the partition deficit. Thus an integer dominating the total error coefficient can be chosen without knowing $H$. Duplicating vertices and applying the layer formula now recovers $H$ from one ordinary fractional Haemers bound by a known affine map.

## From support to finite lists

Enumerate actual normalized arrangements over $k$. For a requested accuracy $\epsilon>0$, take a finite rational $\epsilon/8$-net of the unit sphere of the dual sum norm and approximate the support at these directions within $\epsilon/8$ by clearing denominators. Extend the finite list of arrangements until its support is within $\epsilon/4$ of each estimated value. This terminates by density. Both true and list support functions are $1$-Lipschitz in that norm. Consequently the convex hull of the list has Hausdorff error at most $5\epsilon/8$ by separation, since adding a maximum-norm ball adds its radius to the support in each unit direction. A finite rational $\epsilon/4$-net of that hull obtained by rounding barycentric coefficients suffices. This proves that task 2 computes task 3. Task 3 includes task 4.

Finally $h_k(U)$ is upper semicomputable by enumeration of fitting matrices. If irrational its strict rational upper cut is enumerable and equivalent to the value by comparison and bisection. If rational the degree is computable. This is a degree assertion and uses no uniform rationality test.

