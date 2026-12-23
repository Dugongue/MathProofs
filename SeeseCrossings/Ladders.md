# External ladder partitions

A row part $P$ has its own ladder if its points can be enumerated $x_1,\ldots,x_n$ with columns $y_1,\ldots,y_n$ such that $M(x_i,y_j)=[i\le j]$. The list need not be supplied. On one marked part its order is given by strict reverse inclusion on the marked pivot columns. Thus its strip has bounded width on a nonuniversal host by [one-direction parity](../SeeseOneSided/Operators.md).

## A one-shore theorem

**Theorem.** Suppose the rows are partitioned externally into parts each having its own ladder. If there is no three-row ladder from three different parts, then the matrix has bounded width on a nonuniversal host. No condition is imposed on overlap among different pivot lists or on the columns outside them.

**Proof.** Call a part private if its last pivot $y_n$ has no neighbor outside it. Mark these last pivots. Their supports are exactly the private parts, so these are recovered simultaneously by equality of nonempty traces on the mark.

For each other part choose a row $w$ outside it seeing $y_n$. Draw an arc to the part of $w$. The underlying contact graph is three-colorable since every induced subgraph has at most as many edges as vertices. Mark the color of each row, including the private parts. On nonprivate rows of one color join two whenever they belong to a three-row ladder with a row of a different color. This supplied graph has no edge between different parts by hypothesis.

Within one part classify index $i$ by the bit $M(w,y_i)$. Any two zero indices $i<j$ are adjacent since rows $x_i,x_j,w$ and columns $y_i,y_j,y_n$ give a ladder. For two one indices $i<j$ other than the first one index, choose a one index $s<i$. Rows $w,x_i,x_j$ and columns $y_s,y_i,y_n$ give a ladder. Hence at most three components occur per part, including the possible exceptional first one. These components together with the private parts form a supplied refinement. Each strip is a restriction of an original strip and a ladder on seven different refined parts would use three original parts. Apply the [transversal theorem](../SeeseCovers/Transversals.md). $\square$

## Arbitrary transversal bounds with a stable sample of pivots

**Theorem.** Let the external row parts have their own ladders and no row-transversal ladder of fixed length $h\ge2$. Suppose that marking at most $2h^2$ of the chosen pivots per part, and taking the union of the marks, always gives a matrix on those columns and all rows with bounded ladder length. Then width is bounded under nonuniversality.

For instance, suppose an external column partition also excludes a fixed column-transversal ladder and every pivot list lies in a single column part, with boundedly many lists assigned to any column part. The sample condition follows by thinning a ladder to one index per column part. Neither partition needs names.

**Proof.** In the ordered row part call an interval cheap if its rows share a bit pattern on at most $h$ of that part's pivots and the corresponding cell on **all** rows meets fewer than $h$ row parts. Starting at the first remaining row take the longest cheap initial interval, or take just that row if none exists. Repeat to exhaustion.

There are fewer than $2h$ steps. Otherwise take the first $2h$ starting points and pair them consecutively. Use the $h$ pivots at the second points of the pairs. Both members of each pair have the same signature, and the signatures in order form a ladder. If every such signature occurred in at least $h$ row parts, greedily choose representatives in distinct parts to give a forbidden ladder. Thus some pair belongs to a cheap cell. Every row between them in the part has that same signature by the threshold form of the pivots. This contradicts the first step of that pair stopping before the next start.

Mark the union of the witnessing pivot tuples, using fewer than $2h^2$ per part. The family of cells on at most $h$ marked columns, together with all singletons, is supplied and stable. Indeed a long ladder of cells can first be thinned to one fixed arity and bit pattern. Pair Ramsey makes each coordinate bit constant separately above and below the diagonal. At least one coordinate changes between the two sides. Interleaving two disjoint sublists then gives an arbitrarily long ladder on the marked columns, contrary to the sample condition. Singletons cannot alone give a long ladder.

Keep only cells whose full row strips have a fixed bounded-width expression, together with singletons. This is an MSO test by the expression verification in [the stable cover theorem](../SeeseCovers/Cover.md), taking the expression bound large enough for the cheap cells. Indeed each cheap cell is covered by fewer than $h$ original strips, and a bounded union of individually marked strips has uniformly bounded width by [joint width](../SeeseOneSided/Covers.md). The family remains stable.

Every ladder meets fewer than $h$ original parts and each such part is covered by fewer than $2h$ retained sets. Hence one set captures an unbounded number of its rows as the ladder length grows. The stable cover theorem gives bounded width. $\square$

The second proof uses only the ability to choose one successful bounded sample. The stated hypothesis guaranteeing success of all such samples makes it applicable without identifying the greedy choices by a formula.
