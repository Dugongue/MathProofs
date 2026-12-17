# Sharp error bounds for rulings of a Segre variety

Let $V_1,\ldots,V_d$ be nonzero finite-dimensional spaces over any field $K$, with $d\ge 2$. A nonzero tensor is **pure** if it is a product $v_1\otimes\cdots\otimes v_d$. A projective pure point records the lines $[v_i]$. A **ruling** fixes every line except one, which varies freely. A **bad pair** of distinct projective pure points has representatives whose sum is impure.

## The bound

For a family of $n\ge 3$ distinct projective pure points, let $r$ be the maximum number on one ruling and $b$ the number of unordered bad pairs. Then

$$
 b\ge (r-1)(n-r).
$$

If the family lies on no ruling, then **$b\ge n-2$**. The latter bound is attained for every $n$ over any field with at least $n-2$ elements when two factors have dimension at least two. Thus even $n-3$ bad pairs force the entire family onto one ruling, and hence force $b=0$.

The first bound is exact for every $2\le r<n$ and $1\le n-r\le r$ provided two factors have at least $r$ projective points each. Its equality cases are described below.

## Why pair sums detect one varying factor

Set $W_i=\bigotimes_{j\ne i} V_j$. Flatten a product at mode $i$ by viewing it as a map $W_i^*\to V_i$ given by contraction. Its image is $K v_i$, since some functional takes the remaining nonzero product to $1$. This recovers all factor lines intrinsically. Conversely, equal lines in every mode give proportional products.

When exactly one line differs, the sum of any two representatives is pure by distributivity and independence in that mode. If lines differ at modes $i$ and $j$, flatten at $i$. The two remaining products are independent since their lines differ at $j$. Functionals dual to this pair show that the sum has image of dimension two. This proves that badness is well defined and occurs exactly at Hamming distance at least two in the tuple of lines. In particular every bad pair has tensor rank exactly two after addition.

Any two points at distance one determine a unique ruling. A point outside this ruling has a mismatch in some fixed coordinate, so it can be at distance one from at most one point on the ruling, namely the point matching its free coordinate. Consequently any set of pairwise distance-one points with at least two members lies on one ruling.

## Counting and equality

Fix a ruling containing $r$ points of the family. Each of the $n-r$ outsiders contributes at least $r-1$ bad pairs with those points. This proves the first bound. If $r=1$ all pairs are bad. For $2\le r\le n-1$, the sharper threshold follows from

$$
 (r-1)(n-r)-(n-2)=(r-2)(n-r-1)\ge 0.
$$

Suppose $2\le r<n$. Equality in the first bound holds exactly when the outsiders are pairwise at distance one and each has a neighbor among the $r$ points. For a single outsider this just requires one neighbor. For two or more outsiders they lie on a second ruling. Write $i$ for the original free coordinate.

* If the second ruling varies $i$, its fixed tuple differs from the original fixed tuple in exactly one entry. Its occupied $i$-values form a subset of the original occupied values. The good pairs across the two rulings form a matching covering the outsiders.
* If the second ruling varies $j\ne i$, every coordinate outside $i,j$ agrees with the original fixed tuple. Indeed a mismatch there would force every outsider to agree at $j$ with the original tuple. The common $i$-value of the outsiders occurs among the original points. The rulings therefore intersect at an occupied point, the unique neighbor of every outsider on the first ruling.

Both descriptions imply equality directly. For sharpness take two parallel rulings as in the first case, occupying $r$ values on the first and any $n-r$ of these on the second. Every transverse ruling contains at most two chosen points, so the maximum is indeed $r$. Taking $r=n-1$ proves sharpness of the threshold.

## An optimal certificate after testing one anchor

Fix a point of the family and suppose all $n-1$ pairs involving it are good. Label every other point by the unique coordinate where it differs from the anchor. Two non-anchor points form a good pair exactly when their labels coincide. Thus testing any spanning tree on these $n-1$ points suffices to certify a common ruling when every test succeeds.

Over a field with at least $n-1$ elements and with two factors of dimension at least two, **$n-2$ additional pair tests are necessary in the worst case** for a deterministic procedure given only the good/bad answers. Along the all-good transcript, a disconnected graph of additional tests cannot distinguish a single common label from assigning one label to a component and a second label to all remaining components. Both configurations can be realized with distinct points by choosing different non-anchor lines for each occurrence of a label. Connectivity requires at least $n-2$ edges. This optimality statement assumes the anchor tests have already been made.

## Linear consequence

If every nonzero member of a linear subspace of the tensor product is pure, its projectivization lies in a ruling whenever the subspace is nonzero. Indeed two distinct projective members have a nonzero sum in the subspace, so the pair criterion applies. A singleton belongs to any ruling through it. The subspace thus has dimension at most $\max_i\dim V_i$, with equality precisely for the full vector space over a ruling of maximum dimension. For two factors this recovers the fixed-left-line or fixed-right-line dichotomy for rank-one matrix spaces.
