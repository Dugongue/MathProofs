# Recovering entire tracks in comparison arrays

An ordinary MSO transduction uses vertex sets, finitely many unary parameters and a fixed number of copies. A structure is supplied when fixed formulas with some such parameters give it. A host is nonuniversal if no such transduction produces all finite simple graphs. No assertion here depends on recognizing the correct parameter choices.

Fix a supplied finite list of binary relations, including their converses. Consider distinct vertices $v_{pa}$ for positions $p$ in an arbitrary finite set $L$ and indices $1\le a\le n$. Write $L_p$ for the list at position $p$. The track at $a$ consists of all the $v_{pa}$ for this index. Assume for each pair of positions and each relation that
$$
 R(v_{pa},v_{qb})=T^R_{pq}(\operatorname{cmp}(a,b))
$$
for some Boolean table on $<,=,>$. This includes $p=q$. The tables can depend arbitrarily on both positions. Join distinct positions whenever one table is nonconstant. Assume this graph on positions is connected. Neither coordinate of the array nor the graph on positions has to be supplied.

The profile of $p$ consists of the two strict entries $T^R_{pq}(<), T^R_{pq}(>)$ for all $q,R$.

**Theorem.** On a nonuniversal host there is a constant $b$ depending only on the original supply and host. If $n\ge b$, then there are at most $b$ profiles, regardless of the number of positions. One fixed ordinary MSO transduction recovers the equivalence relation of being on the same track, simultaneously on the entire array. Auxiliary marks may depend on the array. Only the two extreme indices are needed as probes for the profile bound. No indices need to be discarded for the recovery conclusion.

## Transport between any two lists

First we give a fixed test which, with parameters chosen for the two lists, supplies the bijection $v_{pa}\mapsto v_{qa}$ on all indices $3\le a\le n-2$ for $n\ge7$. Use a shortest path of positions from $p$ to $q$. Tables between nonconsecutive positions on this path are constant. Mark its lists by position along the path modulo four, with start and finish marks, and mark the interior indices from 3 through $n-2$. For each nonfinal list mark a chosen outgoing relation and the nonconstant table, uniformly on its rows. A possible complementation of that relation makes the table equality, $b\le a$ or $b<a$ on the intended next list, where $a$ indexes a row and $b$ a column.

For equality, mark one spare row of excluded index on every list using this mode. Compare a given interior row with an eligible spare of the same residue and mode and chosen predicate, using only interior columns of the next residue. Require a singleton symmetric difference. Its own spare works. Every eligible spare is constant on the intended interior target list, including the spare in the same list. Since there are at least three interior indices, any singleton difference must give exactly the intended partner.

For $b\le a$, compare on all columns of the next residue with a row of the same residue and mode and predicate that drops one positive bit and changes nothing else. For $b<a$ ask instead for adding one bit. Within the list the preceding or following row works since all other tested lists give constant tables. A row from another eligible list is constant on the intended target, where at least two bits of each kind occur in the given row. It cannot work. The changed column is thus exactly the partner. Restrict the resulting edges to interior indices. Directed reachability along these edges is an MSO test by successor-closed sets. This proves transport, including paths of unbounded length. The argument uses the comparison step of the [unnamed sequence theorem](../SeeseLinks/Anonymous.md).

## A uniform bound on profiles

Suppose both $n$ and the profile count can grow jointly without bound. Keep one list per profile for this argument. Mark the union of their interior indices. As probes mark separately the sets of first and last index points of **all** lists, including those whose interior points were not retained. Equality of all traces on these probes defines exactly the retained lists as disjoint blocks. Indeed for an interior row these traces are the strict entries in the profile in their two directions. Mark one name per block.

In any external order of these blocks, neighboring blocks admit local bijections of their entire marked sets by transport. The advice for each pair can be chosen afresh, including marks on the unretained positions. The [adaptive transfer theorem, condition 4](../SeeseTransfer/Equivalence.md) now gives universality. To recall the mechanism, put an arbitrary subset in each block and use a locally guessed and verified bijection to check cardinality change by zero or one in either direction. Using subsets of sizes $0,1,\ldots,t$ at $t+1$ blocks of size at least $t$ makes the possible increments define exactly a path on the names. Fresh subset choices allow comparison of the lengths of two disjoint intervals by starting and ending empty and incrementing on the first and decrementing on the second. Equal lengths thus supply vertical steps of a square grid laid out along the path. This contradicts nonuniversality. Increasing the resulting constant to at least seven proves the bound.

## Simultaneous recovery

Mark the union of the array and the profile classes by boundedly many colors. For each predicate the strict entries depend only on the ordered pair of profiles, since the converse predicate is also present. These finitely many bits may be recorded as advice.

If for two classes and a predicate the strict entries agree, keep edges on this ordered rectangle precisely where the actual bit disagrees with their common value. These edges stay within tracks. They include every same-index pair of distinct positions in this rectangle with nonconstant table.

If the strict entries disagree, complement if necessary so that the support in the second class runs from smaller indices up to a cutoff. Choose one fixed position of the second class and mark its whole list as probes for this rectangle. Each row in the first class sees either the first $a$ or the first $a-1$ probes in the normalized predicate. Mark which rule holds for each row by a unary bit. The probes are linearly ordered by reverse inclusion of their sets of positive rows in the first class. Indeed, even one fixed row position gives all prefixes of lengths $1,\dots,n$ or $0,\dots,n-1$, distinguishing every pair of probes. Thus each row can identify its probe at index $a$, as the last positive or first negative respectively.

For precision in aligning the other shore, choose one position of the first class and mark its entire list as well. Every member of this list has already been linked to its probe of the same index. Order the marked list by these links. A point of index $b$ in the second class has either a weak or strict suffix on this ordered row list. One further unary bit specifies the convention. The first positive in the weak case or the last negative in the strict case identifies its row of index $b$. This labels both shores by the same probes and supplies all same-index links in the rectangle. The method also works when the two classes coincide. There are only boundedly many rectangles and predicates.

Forget directions and take connected components of the union of the links. None changes the index. Every edge of the connected graph on positions has been retained at each index, proving exact recovery. $\square$

The width of the graph induced by an individual track is unrestricted by the argument. The result controls the interactions between tracks and the number of vertex colors needed to recover them.
