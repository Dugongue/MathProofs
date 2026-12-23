# The stable bounded-width branch and repeated label pairs

Use the [recurrent matrix class](../SeeseMinimal/Minimal.md) $\mathcal D$ of a nonuniversal host of unbounded clique-width. Call the class edge-stable if it excludes a fixed length of half-graph across its two sides. All occurrences of a matrix in this note respect the side marks.

## What the structure theorems give

Suppose $\mathcal D$ is edge-stable and of bounded clique-width. Its underlying graphs have bounded rank-width and stable adjacency, since a half-graph is connected and its bipartition is unique up to exchange. By [Nešetřil, Ossona de Mendez, Pilipczuk, Rabinovich and Siebertz, Theorem 1.2](https://arxiv.org/abs/2007.07857) these graphs are first-order transducible from graphs of bounded treewidth. By [Dreier, Definition 1.4 and Theorem 1.8](https://arxiv.org/abs/2104.10446) they therefore have parity decompositions of bounded target degree on graphs of bounded treewidth.

In particular every matrix in $\mathcal D$ admits a parity factorization of bounded load $k$ as in [the one-sided theorem](OneSide.md). Use the hidden neighbors of a target vertex as its labels. Two targets on opposite sides are adjacent exactly for an odd number of common labels. The incidence graph on points and labels even has bounded treewidth. For any fixed size, every sufficiently late witness passes this size of local test, since only finitely many patterns are relevant. The pair condition in the one-sided theorem requires additional work.

## A sufficient condition allowing repeated pairs

For a factorization of load at most $k$ form a graph on labels joining two different labels if they appear together on more than $t$ rows. Suppose this graph has maximum degree at most $d$ for fixed $d,t$. There is no bound on the number of occurrences of an individual joined pair.

In each row partition its labels into connected components of the graph induced on that row's labels. Replace each component by one new label identified with its vertex set, the same label across all rows. In a column include the new label exactly when the old column meets that set oddly. This preserves every entry because each row has been partitioned. The row load stays at most $k$. Every connected set of at most $k$ labels containing a given label is in its radius-$k$ ball, of size at most $(d+1)^k$ by padding walks with stationary steps. Thus each column uses at most $k2^{(d+1)^k}$ new labels. If two distinct new labels occur in a common row then they are disjoint with no edge between them. Fix one old label from each. Every shared occurrence is an occurrence of this old pair, so there are at most $t$.

Consequently the [local theorem](OneSide.md) applies with the enlarged load and bound $t$. In particular if all members of a candidate recurrent class admit these factorizations with uniform bounds, that class cannot be the recurrent class of a nonuniversal host. Take the finite threshold from the theorem and use stabilization of the finitely many patterns through that size in the witness sequence. The same conclusion works for a fixed finite partition into row and column colors on the witnesses if every resulting rectangle satisfies the local criterion in either orientation. Otherwise under nonuniversality the rectangles all have bounded width by the criterion, and their union has bounded width by [joint interpretation](../SeeseOneSided/Covers.md).

## Why bounded treewidth alone does not justify the pair hypothesis

For positive $n$ take columns $a,b_i,c_{ij}$ and rows $r_{ij}$, with $1\le i,j\le n$. Give row $r_{ij}$ precisely the three neighbors $a,b_i,c_{ij}$. The graph is a forest after removing $a$, hence has treewidth at most two by adding $a$ to every bag of a forest decomposition. Both sides have distinct neighborhoods for $n\ge2$. These matrices have load-three parity factorizations by using the column names themselves as singleton column labels.

Nevertheless there are no uniform $k,t$ giving the one-sided row-pair bound on this family. Fix them and let $q=4k^2t+1$. For $n\ge q$ take $q$ rows with a common first index $i$. In the [dictionary test](Branch.md) the support they define is exactly $\{a,b_i\}$ since every other column has at most one contact. Thus the point $a$ lies in at least $n$ distinct dictionary members. This violates the load bound $k$ proved for that test for every admissible representation when $n>k$. By the component argument there are no uniform bounds on load, threshold and maximum degree in the repeated-pair graph either.

This example concerns a particular factorization criterion. Its matrices have bounded clique-width and are easily split into the single column $a$ and the remaining columns. It gives no counterexample to Seese. The missing implication is a general local reduction permitting unbounded branching of repeated pairs.
