# The rank of all compression differences on a graph

Assign a complex frame $W_v: \mathbb C^{d_v}\to\mathbb C^r$ to each vertex of a finite graph, where $W_v^*W_v=I$ and $1\le d_v\le r$. Every edge $uv$ joins vertices of the same frame size. Its observation on a Hermitian $r\times r$ matrix $X$ is
$$
 W_u^*XW_u-W_v^*XW_v.
$$
Different components may have different sizes. We allow isolated vertices, loops and repeated edges. Set
$$
 c(d)=
 \begin{cases}d^2 & d<r,\\ r^2-r & d=r.\end{cases}
$$

**Rank theorem.** For generic frames, simultaneously for every edge subset $F$, the real rank of its joint observation map is
$$
 \min\left\{r^2-1,\ \sum_{H} (|V(H)|-1)c(d_H)\right\},
$$
where $H$ ranges over connected components with edges in $F$ and $d_H$ is their common frame size. The same number is the complex rank for arbitrary complex inputs. In particular this formula determines exactly when the measurements identify $X$ up to a scalar. Before saturation a new edge has positive value precisely when it joins separate components and its coefficient is nonzero.

**Upper bound.** In each component, differences on a spanning tree determine all others by summation. For full frames a single comparison has kernel dimension at least $r$, since one may take every matrix diagonal in a fixed eigenbasis of the relative unitary. Smaller frames yield $d^2$ real coordinates per edge. Scalar inputs are invisible.

It suffices to prove existence of identifying frames whenever the sum is at least $r^2-1$. In the smaller case adjoin as many disjoint single edges of frame size one as the rank deficit. For $r>1$ each adds at most one, so removing them again proves attainment for the original graph. The case $r=1$ is immediate.
Attainment implies genericity by a nonvanishing rank minor on the connected real analytic product of frame manifolds. Connectivity follows by completing frames to unitaries and using their spectral decompositions. The exceptional set is semialgebraic with empty interior, hence of smaller dimension. Take the finite union over edge subsets. Complexification gives the assertion about complex inputs.

## 1. Proper frames of different sizes

Assume first every nontrivial component uses frames of size $d<r$. Fix a nonscalar Hermitian $X$, normalized to trace zero and Frobenius norm one. Write $q_1,\dots,q_m$ for its eigenvalue multiplicities. Put
$$
 Z=r^2-1-\sum_{i=1}^m(q_i^2-1).
$$
This normalized stratum has dimension $Z-1$, from the unitary orbit and $m-2$ eigenvalue parameters.

For a component of $k\ge2$ frames of size $d$, let $B$ denote their common compression when the differences all vanish. Put $p=r-d$, let $b_i$ be the multiplicity in $B$ of the corresponding eigenvalue of $X$, and set $z_i=(b_i+q_i-p)_+/2$. Here $x_+=\max(x,0)$. One has $0\le z_i\le b_i$, since intersecting an eigenspace with the frame loses at most $p$ dimensions.

Use the single-compression fiber bound in Section 1 of *Sharp simultaneous compression with any number of frames*. It gives codimension at least $d^2-\sum_i z_i^2$ for fixed $B$, independently of the number of frames. The possible $B$ occupy dimension at most $d^2-\sum_i b_i^2$ by choosing the prescribed eigenspaces and the remaining Hermitian block. Thus the codimension for this component at fixed $X$, on the given multiplicity stratum, is at least
$$
 f(k)=k\left(d^2-\sum_i z_i^2\right)-\left(d^2-\sum_i b_i^2\right).
$$

**Interpolation.** Regard $f$ as an affine function on the reals. Its slope is nonnegative and $f(1)\ge0$. At the real number
$$
 \kappa=1+\frac{r^2-1}{d^2}>2
$$
we claim $f(\kappa)\ge Z$. Once proved, this gives
$$
 f(k)\ \ge\ Z\min\left\{1,\frac{(k-1)d^2}{r^2-1}\right\}.
$$
The components use independent frames, so their codimensions at fixed $X$ add. When the stated capacity sum reaches $r^2-1$ their sum is therefore at least $Z$. This exceeds the dimension of the normalized stratum of $X$. By the fiber dimension bound and projection for semialgebraic sets, the exceptional incidence projects into a set of smaller dimension. The finite union over multiplicities proves existence.

**Proof of the interpolation claim.** It suffices to show, for each $q=q_i$ and $b=b_i$,
$$
 \frac{\kappa}{4}(b+q-p)_+^2-b^2\le q^2-1 . \tag{1}
$$
When $q\le p$ and $\kappa<4$, the left side is nonpositive. For $2<\kappa<4$ and $a=q-p>0$, maximize over $0\le b\le d$. If $a\ge a_0=(4-\kappa)d/\kappa$, the maximizer is $b=d$. Writing $t=r-q$ and subtracting the right side of (1) gives
$$
 -(\kappa d-2r)t+(\kappa/4-1)t^2\le0,
$$
since $\kappa d-2r=(p^2-1)/d\ge0$.
For $0\le a\le a_0$ the maximum occurs at $b=\kappa a/(4-\kappa)$. The difference from the right side is
$$
 \frac{\kappa a^2}{4-\kappa}-(a+p)^2+1 .
$$
This is convex in $a$, nonpositive at zero because $p\ge1$, and nonpositive at $a_0$ by the previous case.

For $\kappa\ge4$ the left side of (1) is convex in $b$ on the portion where $b+q-p\ge0$. The other part is nonpositive. At the left endpoint of the convex portion it is nonpositive or the derivative is already nonnegative. Hence only $b=d$ requires checking. Write $q_0=\max(0,r-2d)$. For $q<q_0$ the left side at $b=d$ is negative. On $[q_0,r]$ consider the convex function
$$
 \Phi(q)=\frac{\kappa}{4}(q+2d-r)^2-d^2-q^2+1 .
$$
By the choice of $\kappa$, $\Phi(r)=0$. If $r\ge2d$ then $\Phi(q_0)\le0$ immediately. Otherwise $\sqrt3\,d<r<2d$, so $d\ge2$ and $\kappa<5$. Thus
$$
 \Phi(0)\le\left(\tfrac54(2-\sqrt3)^2-1\right)d^2+1<0 .
$$
Convexity proves (1), finishing the claim.

## 2. Adding full frames

Assume $r>1$. When full frames supply at least two spanning-tree edges, choose two independent relative unitaries, a diagonal unitary with distinct entries and a cyclic permutation. This is possible even in one connected component by assigning relative unitaries successively from a root. A Hermitian matrix commuting with both is scalar.

Suppose full frames supply exactly one edge. Choose its relative unitary diagonal with distinct entries, reducing the unknown to a diagonal matrix with entries $x_1,\ldots,x_r$. It remains to force these numbers equal. We show that a component of $k$ smaller frames of size $d$ can force equality on any chosen group of
$$
 q=\min(r,\ 1+(k-1)d^2)
$$
indices. Since the sum of the available increments $(k-1)d^2$ is at least $r-1$, choose groups sharing one index and covering every index. This suffices.

For any $d\le m\le d^2$ choose $m$ vectors $v_i\in\mathbb C^d$ whose outer products $v_i v_i^*$ are linearly independent and sum to $I$. Start with the coordinate vectors and enough vectors $e_i+e_j$ and $e_i+\mathrm i e_j$ with $i<j$, which add independent off-diagonal coordinates. Multiply all vectors by the inverse square root of the sum of the original outer products. This preserves independence by congruence and gives the required normalization. Using the rows $v_i^*$ at the selected indices and zero elsewhere defines a frame.

On the first $m=\min(r,d^2+1)$ indices of the group, use such a frame if $m\le d^2$. When $m=d^2+1$, use $d^2$ rows as above and one zero row. Obtain a second frame by cyclically permuting these $m$ rows. Equality of the two compressions says that the sum of the outer products weighted by consecutive differences of the $x_i$ around this cycle vanishes. All differences at nonzero rows vanish by independence. The possible remaining difference vanishes by telescoping. Hence all these $x_i$ equal a common value $c$, and the common compression is $cI$.

If further indices remain, use each remaining frame to include at most $d^2$ new indices. Pad a final short list with already treated indices if necessary to reach at least $d$ rows. Choose independent outer products summing to $I$ on this support. Its compression must equal $cI$, so all new entries equal $c$ by independence. This realizes the specified group size and proves the rank theorem. $\square$

## 3. A consequence for unequal prices

Suppose edges have nonnegative prices and all available components have a common positive coefficient $c$. To identify up to scalars generically, one needs a forest of at least $\lceil(r^2-1)/c\rceil$ edges, and this suffices. If possible, a minimum-price choice is obtained by taking edges in nondecreasing price order whenever they join separate components, stopping at this size. To justify the claim, in each price prefix the chosen forest before truncation connects exactly the same components as that prefix, hence contains the maximum possible number of independent edges there. Thus its successive prices cannot exceed those of any competing forest of the required size. Redundant edges cannot help by the rank formula.
