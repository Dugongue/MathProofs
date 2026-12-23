# Local parity factorizations with a restriction on one side only

In the [branching criterion](Branch.md) one can discard the entire second condition about samples of columns. The argument below uses intersections of column tests and inversion on a finite inclusion order.

**Theorem.** For any positive integers $k,t$ there is a computable $m$ such that the following holds. Suppose an ordinary MSO transduction from a host class supplies bipartite matrices of unbounded clique-width. Every submatrix with at most $m$ rows and columns in total must admit the following representation for this criterion to apply.

* Each row and each column has a set of at most $k$ labels. The entry is the parity of the intersection size.
* Any two distinct labels co-occur on at most $t$ rows.

Then the host MSO-transduces all finite graphs. No pair restriction is imposed on columns. The representations need not be definable or agree between samples.

## Recovering the coefficients

Use the dictionary test of [the branching criterion](Branch.md) with $q=4k^2t+1$. Recall that it keeps all nonempty sets $D$ of columns obtained by taking $q$ distinct rows, requiring each column to have at most $kt$ or at least $q-kt$ neighbors on this list, and taking the high columns. Under the two hypotheses above, every dictionary member is the column support of a label, and all nonempty column supports of labels occurring on at least $q$ rows are present. This part of the dictionary proof used only the row bound. Every column belongs to at most $k$ members.

For now assume the entire possibly infinite matrix has the stated factorization. Put $f_D(r)$ equal to the parity of all labels of support $D$ that occur on at least $q$ rows. Each row has at most $k$ positive coefficients. For distinct $D,E$, at most $k^2t$ rows have both coefficients positive. Indeed each nonempty support has at most $k$ labels and each cross pair occurs on at most $t$ rows. For column $a$ we have
$$
 M(r,a)=\sum_{D\ni a} f_D(r)
$$
over the binary field except on at most $d=k(q-1)$ rows, since the omitted labels on that column occur on fewer than $q$ rows each.

For $D$ choose a list $T_D$ of at most $k$ points of $D$ so that every dictionary member containing the list contains $D$. Start with one point, then for each of its at most $k-1$ other dictionary members not containing $D$ add a point of $D$ outside that member. Let
$$
 h_D(r)=\bigwedge_{a\in T_D} M(r,a).
$$
We claim that except on at most $e=kd+\binom{k^2}{2}k^2t$ rows,
$$
 h_D(r)=\sum_{E\supseteq D} f_E(r).
$$
Indeed remove the exceptions to the column equations on the list. There are at most $k^2$ members meeting the list. Remove rows with at least two positive coefficients among those members, using the pair bound. With at most one remaining positive coefficient the conjunction is one exactly when that coefficient belongs to a member containing the whole list. This proves the claim.

Define $g_D$ by downward substitution in $h_D=\sum_{E\supseteq D}g_E$. Only the at most $k$ supersets of $D$ including $D$ are involved. This is an ordinary bounded truth table. If all their equations for $h$ are correct at a row, inversion gives $g_D=f_D$ there. Thus $g_D$ has at most $ke$ exceptional rows.

It follows that the incidence $g_D(r)=1$ excludes a square biclique of side $k+ke+1$. Its edges come from at most $k$ true ones per row and at most $ke$ errors per member. Moreover
$$
 M(r,a)+\sum_{D\ni a}g_D(r)
$$
is one on at most $d+k^2e$ rows per column.

## Transfer and decoding

The dictionary load bound, biclique exclusion and residual degree bound are first-order tests of the original matrix. For the last two universally quantify over valid lists for all involved members and their supersets, using the same list for repeated members. Only boundedly many are involved in any violation. Members are represented by $q$-tuples with equality by extensionality. The existence of each list follows from the load bound. Any consistent finite choices can be extended independently to the other members.

The compactness argument of [the branching criterion](Branch.md) applies verbatim to these tests with the second sample assumption deleted. More explicitly, every structure all of whose finite submatrices admit the representation has a representation, by taking an extra label sort and imposing the two incidence bounds and the parity rule with constants for the points. The finite representation checks are decidable by enumerating at most $k$ times the sample size many used labels. The recursively enumerable first-order theory forbidding all finite failures therefore entails the three tests. Proof search by first-order completeness yields a finite size bound.

Under nonuniversality, the [bounded overlap lemma and coloring argument](../SeeseOneSided/Covers.md) name the dictionary members and properly color their intersection graph with boundedly many colors. Each list position for each color is stored by a unary predicate on the columns, since same-color members are disjoint. Therefore $g$, the residual and dictionary membership are jointly available by MSO. They all exclude fixed bicliques, so each has bounded clique-width by [the weakly sparse criterion](../SeeseAncestorTrees/Sampling.md). Use unary tags and isolated vertices to place them on one common domain. The joint width theorem in the same [cover argument](../SeeseOneSided/Covers.md) bounds the width of their MSO interpretation recovering $M$, since each column requires a bounded sum. This contradiction proves the theorem.

## A case with no explicit pair bound

It suffices that all small submatrices admit parity factorizations with row load at most two and column load at most a fixed $k$. First keep one representative of each distinct full row. For each small sample of these representatives and columns, add a column distinguishing each pair of sampled rows. This costs at most $\binom m2$ extra columns. In a representation of that enlarged sample the row label sets are distinct. Two fixed labels can therefore co-occur in at most one row, and the same holds after restricting back to the sample. Use the theorem with load $\max(k,2)$ and $t=1$. The representative submatrices have unbounded width, since duplicate rows can be restored by replacing a leaf in a clique-width expression with a union of copies of that label.
