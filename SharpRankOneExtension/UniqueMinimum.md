# Uniqueness at the minimum code dimension

Use the notation and hypotheses of the accompanying minimum dimension theorem. Assume $N=2q+2$ and that the isometry does not extend.

**Corollary.** After restricting to the two supports, the code is equivalent by left and right multiplication to the example of that theorem. After undoing the fixed support transformations, the isometry multiplies the two displayed families by two distinct nonzero scalars. In particular both support dimensions are exactly $q+2$, even if the ambient dimensions were allowed to be larger.

## Excluding a single class that blocks in both directions

Recall that some multiplier class $A$ has blocking right factors on every left basis, and a class $B$ has the reversed property. Suppose $A=B$. The dimension bounds and their proof force
$$
 |A|=2q+1,\qquad r_U(A)=r_V(A)=q+2.
$$
Indeed there is at least one other index, and each rank is at least $q+2$ with nullity at least $q-1$.

Within $A$ let $D_U$ be the set of indices used with nonzero coefficient in some left relation, and define $D_V$ similarly. Each left basis has $q+2$ elements and the restricted right list is blocking. Its right nullity is at least $q-1$, which equals the right nullity on all of $A$. Extending the restricted relations by zeros therefore gives the entire right relation space. So every left basis contains $D_V$. Each element of $D_U$ can be dropped without changing the left span, hence some left basis omits it. Thus $D_U$ and $D_V$ are disjoint.

The right list on $D_V$ is still blocking. Indeed its span is in direct sum with the independent remaining right factors of any left basis, since every right relation is supported on $D_V$. A functional nonzero on all its entries could therefore be extended to one nonzero on all right factors of that basis. Similarly the left list on $D_U$ is blocking. Both sets have size at least $q+1$, too large to fit disjointly inside $A$.

## Recovering the two planes

It follows that $A$ and $B$ are different and each has exactly $q+1$ elements. The left factors on $A$ are independent, and the right factors on $A$ give all lines of a plane $Q$. The right factors on $B$ are independent, and the left factors on $B$ give all lines of a plane $P$.

The left span of $A$ meets $P$ nontrivially because a mixed left circuit exists. Every nonzero vector in the intersection has all its coordinates nonzero in the left basis on $A$. In fact it lies on one of the listed lines of $P$, so its expansion produces a mixed circuit with that one index of $B$. Such a circuit must contain the whole of $A$ by the blocking bound. A subspace on which even one coordinate functional has zero kernel has dimension at most one. Hence the intersection is a line. The symmetric assertion holds for the right span of $B$ and $Q$.

Choose generators of these two intersection lines and rescale the independent left and right lists so the corresponding generator is the sum of each list. These changes only scale basis matrices. Identify $P,Q$ with the model planes by maps sending the two generators to the corresponding model sums. The plane maps specify the two orderings of the independent lists by matching opposite projective points. Extend the maps by sending the rescaled basis vectors in these orders to the model basis vectors. The maps agree on the intersection lines by construction. This gives the claimed equivalence and the two multiplier classes.
