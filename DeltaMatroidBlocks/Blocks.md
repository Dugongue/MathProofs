# Eliminating blocks of arbitrary arity in Boolean edge CSP

A Boolean edge CSP assigns one bit to each edge of a loopless multigraph. Each vertex requires the ordered incident bits to belong to its own table. The table is a delta-matroid if it is nonempty and satisfies symmetric exchange. From one row toward another, a prescribed differing coordinate can be flipped alone or with one further differing coordinate to give a row. Write $x+i$ for a single flip. Every library here is fixed before the input graph is given. The tables can have different arities and mixed parity.

## 1. A test using adjacent words

Split a table $R$ into nonempty core and control blocks. Write
$$
             R_x=\{y:(x,y)\in R\},\quad
             F=\{x:R_x\ne\varnothing\},\quad
             U=\{x:R_x\text{ is the entire control cube}\}.
$$
Use the following condition.

**Adjacent words.** If $x,x'$ differ in one bit and both fibers are nonempty and proper, then $R_x=R_{x'}$.

**Theorem.** At arbitrarily many vertices satisfying this condition we can simultaneously eliminate the indicated tables by deterministic polynomial-time reduction to strictly smaller arities at those vertices. All incident edges, including those between two different control blocks or between a control and an unrelated core, are allowed. The other vertices may be arbitrary delta-matroids and are left available to the reduced problems. The reduction includes witness recovery.

Specifically, the core replacements are $U$ together with any core words whose fiber meets a specified subset of the control cube. The control replacements are unions of the fibers of exceptional cores in $F\setminus U$, or free controls. Empty tables reject their particular query. All nonempty replacements used here are delta-matroids. Pins and projections are allowed. The reduction needs no hypothesis on the number of distinct fibers.

Consequently take as a base the [arity-four theorem](../MixedParityEdgeCSP/Four.md) and any fixed coverable library. Close it in finitely many stages under the above rule whenever all resulting tables can be handled at earlier stages. The resulting fixed library has a deterministic polynomial-time algorithm. Pins and projections requested at a later stage can always be imposed as boundary conditions by unary vertices on the original ports. This avoids assuming that a particular split survives the pinning. An alternative base algorithm with such boundary operations works equally well.

The proof uses the [rank reduction](Rank.md). We must construct its auxiliary delta-matroid and verify the conditions on the control tests. This is the substantive local step.

## 2. Moving to a full fiber

For $x,x'\in F$ with different fibers and $x\notin U$, there is a coordinate $d$ of their difference with $x+d\in U$. Indeed, if $y'\in R_{x'}\setminus R_x$, choose $y\in R_x$ nearest to $y'$. Exchange from $(x,y)$ toward $(x',y')$ in any differing control bit. A single flip or two control flips contradict minimal distance. Hence a differing core flip gives a neighbor of $x$ admitting a new control word, which forces a full fiber by the adjacency condition. If $R_{x'}$ is a proper subset of $R_x$, first use this argument from $x'$ toward $x$, obtaining a regular core in their coordinate interval. Apply it again from $x$ toward that regular core.

A second fact holds without the adjacency condition. At a missing core $w\notin F$ all neighbors in $F$ have identical fibers. Compare $(w+i,y)$ to $(w+j,y')$ at $i$ for distinct $i,j$. Since $w$ is missing, the only possible second flip is $j$, transferring $y$. Interchange the endpoints for the reverse inclusion.

If $U$ is empty the first fact makes all nonempty fibers identical, so $R$ is a product and the result follows directly by projection. If $U=F$ the product conclusion also holds. Hence assume both regular and exceptional cores occur.

## 3. The auxiliary delta-matroid

Let $L$ be the whole control cube viewed as a set of labels. Use one marker per label. Define
$$
        H=\{(x,K):K\subseteq L,\quad
              x\in U\ \text{or}\ R_x\setminus K\ne\varnothing\}.
$$
Here the absent core fiber is empty, so missing cores are excluded. A regular core allows all $h=|L|$ markers. An exceptional one allows at most $h-1$, with omission of a single label $y$ possible precisely for $y\in R_x$. Use the singleton control test $\{y\}$ for that type. Thus the original table has exactly the form in the rank reduction.

We check exchange from $(x,K)$ toward $(x',K')$. Dropping a marker is free. An indicated addition of $t$ fails alone only if $x$ is exceptional and $R_x\setminus K=\{t\}$. If $g\in R_x\setminus K'$ exists, exchange $t$ with $g$, which belongs to $K\setminus K'$. Otherwise the target has a different fiber, so Section 2 gives a differing core flip to a regular row, allowing the requested addition.

For a requested core flip $i$ put $w=x+i$. If $x$ is exceptional and $w\in F$, the flip works by adjacency. If $w\notin F$, use exchange in $R$ from an admitted control word at $x$ outside $K$ toward any admitted word at $x'$. A second core flip is necessary and it preserves that control word.

Let $x$ now be regular. A regular $w$ works. If $w$ is missing, exchange in $R$ toward a row over $x'$ forces some second core flip from $w$ into $F$. Every such neighbor is regular, by the missing-core fact applied with neighbor $x$. Finally suppose $w$ is exceptional. If $R_{x'}\ne R_w$, Section 2 gives a flip from $w$ toward $x'$ into $U$. This is another differing coordinate, since $w$ already agrees with $x'$ at $i$. Otherwise take a label in $R_{x'}\setminus K'$. It also belongs to $R_w$, so we may take the first flip alone or drop that label with it if necessary. This proves exchange in $H$.

## 4. Why arbitrary required unions work

At any exceptional core $x$, a neighbor is regular by Section 2. Pinning the remaining core positions of $R$ and orienting this last bit gives the table with output zero free and output one requiring $R_x$.

In particular, from any control word outside $R_x$ toward any word inside it, a single differing bit enters $R_x$. This follows by exchange at the output bit. The same property holds for any nonempty union $A$ of such fibers by choosing a fiber containing the target.

The table with output zero free and output one requiring $A$ satisfies exchange. To add the output bit use the single-step property if needed. To drop it simply drop it. From a free row any control change works. From a restricted row toward a free row the control flip can accompany dropping the output. Between restricted rows a failed first flip reaches a word outside $A$, so the single-step property supplies a second flip. The empty union simply pins the output to zero.

At a forcing basis in the rank reduction the available omissions are the union of the entire fibers of the exceptional cores that can occur there. All permitted omissions at a fixed realized core can be used without changing the rest of the witness. Hence Section 4 applies to every aggregate test even though a single omitted label need not define a valid test by itself.

Finally, pinning a set $K$ of markers of $H$ to one and projecting away the others leaves $U$ together with the exceptional cores whose fiber meets $L\setminus K$. This is exactly the smaller table in Section 1. The marker count depends only on the library. No explicit large-arity marker table is needed in the recursive calls.

**Corollary.** Arbitrary control size is allowed when each split leaves a core of at most five bits. Indeed the control unions satisfy the [separated subcube condition](Cubes.md) by the single-step property. The [five-bit theorem](Five.md) solves the core tables jointly with any fixed coverable library, including the co-independent tables needed in the separated subcube argument. Thus these splits may occur at every vertex, or be mixed with five-bit tables, separated subcube tables and coverable tables.

## 5. Finding a split and recognizing examples

Given an explicit table one can find a proper control block whenever one exists. Start at each singleton control coordinate. If a violation of adjacency occurs along a remaining core direction $d$, move $d$ into the control block. Every successful larger block containing the current one must do this. Otherwise fix the newly moved coordinates at their common values in the witness. The two enlarged fibers still differ, are nonempty and each misses a word. Continue until the test succeeds or the core is exhausted. This takes at most quadratically many adjacency scans in the arity over all starts. The closure argument finds a split satisfying adjacency. If a particular recursive library also restricts the smaller tables, one may test all proper blocks in that fixed library.

For a single control bit a violation is precisely a two-dimensional coordinate face on which only opposite corners occur, with the control bit one of the two free coordinates. Thus any port on no such face can be eliminated without any condition at the far end. The intersection of its two slices is automatically empty or a delta-matroid by Section 3. For example, all arity-five instances in which each arity-five vertex has such a port reduce to the arity-four theorem. The [earlier paired reduction](../MixedParityEdgeCSP/Pairs.md) required a matching of suitable endpoints.

Whole blocks can be needed for this rule. Take three core bits and any $k\ge2$ control bits. Allow every even core with all controls, and additionally the all-one core exactly at odd control parity. This is a delta-matroid. The only cross case needing a control adjustment is a requested last core change into the exception, where a single differing control flip corrects parity if needed. From the exception a requested control change toward a regular core can accompany a differing core flip. Within the exception use even exchange on the controls. For a requested core change from a regular core with at least two core differences, flip two differing core bits. The remaining cases are immediate from the free controls and even parity.

Every control coordinate belongs to an opposite-corner face by fixing the exceptional core. Every core coordinate belongs to one by fixing controls of even parity. Yet the complete control block passes adjacency. The core replacements have arity three and the only nonempty exceptional control union is an ordinary parity table. Pinning all but one control to zero gives the noncoverable four-bit example, so the larger example is itself noncoverable by closure under pinning. The block theorem applies with any number of such vertices.

The theorem does not require the input graph to decompose. Its local hypothesis concerns each table to be eliminated. A proof that all remaining delta-matroids can be handled by this or another rule would be needed for unrestricted Boolean edge CSP.
