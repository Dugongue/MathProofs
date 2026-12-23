# Crossing every maximal packing

In a bipartite matrix a pack consists of two equally long lists with entries $[i\le j]$ between them. A packing is a collection of vertex-disjoint packs. Fix a threshold $p\ge2$. Take any packing with every length at least $p$ which is maximal for adding a disjoint pack of length $p$. In particular the lengths can be very different. On either shore the owner of a packed point is its pack.

**Crossing theorem.** On a nonuniversal host fix $p$ and a positive integer $m$. Suppose each supplied matrix admits such a packing with neither of the following patterns.

* A ladder of length $m$ whose rows are packed and have distinct owners, with arbitrary columns.
* A ladder of length $m$ whose columns are packed and have distinct owners, with arbitrary rows.

Then the matrices have uniformly bounded width. The packing need not be supplied. The same conclusion holds if, for some fixed $q$, one cannot find $q$ such crossings in the chosen packing, vertex-disjoint and with no pack touched by two crossings. One can require each crossing to have the additional form below, allowing either orientation.

1. One shore uses distinct owners and the other shore is entirely unpacked.
2. One shore uses distinct owners and the other shore lies in a single different pack.
3. Both shores use distinct owners, with the two owner sets disjoint.

**Proof.** First exclude the two unrestricted patterns. Write $X_1,Y_1$ for the packed points and $X_0,Y_0$ for the leftovers. The strip on $X_1$ against all columns has a partition into row ladders with their own pivots in the corresponding packed column parts. It has no row-transversal ladder of length $m$. On any sample of at most $2m^2$ of its own pivots per pack, a ladder of length greater than $2m^2(m-1)$ would yield a column-transversal ladder of length $m$, by selecting one index per owner. Thus the [stable sample theorem](Ladders.md) bounds this strip. The same proof bounds the strip on $Y_1$ against all rows. One can increase $m$ to at least two throughout.

On $X_0\times Y_0$ there is no ladder of length $p$ by maximality. This last matrix has bounded width by the [edge-stable theorem](../SeeseOverlap/Stable.md). Mark the two packed shores by unary sets. All three strips are supplied by restrictions and their union has bounded width by [joint width](../SeeseOneSided/Covers.md).

For the more precise forms consider a long row crossing in its given index order. If at least $m$ opposite points are unpacked we are done. If at least $m+1$ belong to one owner, at most one corresponding row belongs to that owner and we are done again. Otherwise an arbitrarily long crossing gives arbitrarily many indices with distinct owners also on the opposite side. On those indices join two different indices if the row owner of one equals the column owner of the other in either direction. The degree is at most two, so retain an independent subsequence of length $2m$. Take the rows at odd positions and columns at even positions. They still form a ladder and no owner occurs on both shores. This gives a finite threshold for one of the three forms, with the same proof in reverse orientation.

Finally choose a maximal collection of crossings of the required forms with disjoint vertices and disjoint sets of touched owners. If there are fewer than $q$, remove all touched packs and all used unpacked vertices. This removes a bounded number of whole packs and individual vertices. The remaining packing is still maximal because the remaining unpacked submatrix only shrank. There is now no crossing of the required forms. By the previous two paragraphs the remaining matrix has bounded width. For each removed pack the strip on each of its two shores against the entire opposite side has bounded width by individual orderability. Removed singletons have the same property. Each of these boundedly many strips can be marked separately. Joint width gives the conclusion. $\square$

## Application at every surviving order

Fix $p,m,q$ before applying the [simultaneous linkage reduction](../SeeseLinks/Tower.md). Under nonuniversality and unbounded rank-width, its bipartite witnesses can be required to have the following property in addition to the earlier conclusions. In each sufficiently large inherited minimal sublinkage of order $k$, even after deleting at most $hk$ internal points, **every** maximal packing in the remaining internal graph has $q$ crossings of the three indicated forms with the stated disjointness. Use either bipartition of each component.

Indeed the distant family for fixed distance is supplied by a bounded list of marks. The subfamily of marked internal remainders with some bad packing has a uniform width bound by the crossing theorem, including the bipartition as two unary marks. No recognition test for this subfamily is used. Take the width bound in the simultaneous reduction large enough to exclude those remainders by the one-bag case. It is chosen before the matching failure size. One can impose this conclusion jointly with any fixed list of the [recursive equation tests](Errors.md).

Consequently it would suffice for decidable classes to find a single sufficiently large surviving sublinkage admitting a packing with bounded crossings, at any rate of growth of its order tending to infinity as in the cited reduction. This statement is sufficient even when some individual packs are arbitrarily long. The proof does not preclude a crossing confined on one side to one large pack. It also does not synchronize the orders of different crossings.
