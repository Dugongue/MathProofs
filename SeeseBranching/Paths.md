# A width dichotomy for ordered tree patterns

Consider any collection of the infinite paired trees described in [the recurrence construction](Recurrent.md), with arbitrary tables, and take all their finite induced subgraphs. Assume every sibling list has order type $\mathbb N$. One may keep the bipartite side marks. A vertex is one of the two bits at a node. Between a strict ancestor and descendant adjacency depends just on their depths and the ancestor bit. At consecutive depths the bits give opposite answers. Between incomparable nodes adjacency depends on depths, meet depth and left-to-right order, independently of the bits.

**Theorem.** This class has bounded clique-width or ordinary MSO-transduces all finite simple graphs. The transduction needs no supplied tree, order, pairing or depth predicates.

## Exterior neighborhoods

For a node $u$ look down into a child subtree. For vertices there record their adjacency to the two bits at every ancestor through $u$, and to the outside subtrees diverging at any of those ancestors. Record both a left and a right divergence, with every possible outside depth, even if one side happens to be empty. These entries use the table at that meet depth. Call the resulting binary function the exterior profile. It depends only on the depth of the vertex and the depth of $u$. Each finite selection of its coordinates can be tested simultaneously in the tree. Choose the spine to $u$ through nonfirst children, reserving sibling subtrees on both sides at each step. A single sibling subtree on each side supplies any finite list of the required depths. At $u$ put the tested children between the left and right testers. Use the actual ancestor bits for ancestor coordinates.

If the number of profiles below every such cut is bounded by $p$, all finite samples have bounded rank-width. Indeed take a finite prefix tree containing the sample. Form a binary grouping of the child subtrees at each node by successively combining consecutive groups, then attach the at most two sampled vertices of the node. For a consecutive group the exterior signatures of its vertices are restrictions of their profiles at that node, since the remaining siblings lie to the left or right of the entire group. Thus the cut has at most $p$ distinct rows. During attachment of the two bits at most two extra rows are needed. Singleton cuts have rank at most one. Empty groups may be skipped and unary nodes suppressed. This is a rank decomposition of width at most $p+2$, so clique-width is bounded by the inequalities of Oum and Seymour, *Approximating clique-width and branch-width*, JCTB 96 (2006).

## Parallel paths

Otherwise choose a cut with at least $n$ distinct profiles and a finite interval of consecutive depths beginning at the child level and reaching all $n$ chosen depths. Select a finite set of exterior testers distinguishing these profiles. Call this unary set $Z$.

Take $n$ paths, called data paths, in distinct child subtrees of $u$. Each contains one vertex at each depth in the interval. Between every two consecutive data paths put two more paths called spacers, in separate child subtrees. Add a left and right reference path outside this entire list but inside the testers. All paths have the same depth interval. Use distinct unary marks for data, spacers, each reference path and $Z$. No unary mark identifies an individual data path or spacer.

For levels $i,j$ let $B(i,j)$ be the entry from a level $i$ vertex on an earlier path to a level $j$ vertex on a later path. In a data path choose the bit at level $i$ so that adjacency to the next level differs from $B(i,i+1)$. This is possible simultaneously because adjacency to a descendant ignores its bit. Final bits and all other paths' bits are arbitrary.

Here is how to read both directed table entries for any two data or spacer vertices $x,y$ at unknown levels $i,j$. Use a left reference vertex $x'$ whose adjacency to the entire right reference agrees with that of $x$. Such a vertex exists at level $i$. Then $E(x',y)=B(i,j)$, since the right reference tests every level. Exchanging $x,y$ reads $B(j,i)$. Also, two data or spacer vertices have the same type when their adjacency vectors on both references agree. Thus substituting any vertex of the same type preserves both table entries. Every type present is represented on every spacer path.

## Separating the paths

Define an auxiliary symmetric graph on the data vertices.

* If $B(i,j)=B(j,i)$, join $x,y$ exactly when their actual adjacency differs from that bit. This cannot join distinct paths.
* Otherwise, on a pair of these two types from **distinct** paths, the actual adjacency determines which path is earlier by comparison with the two bits. Say that $x,y$ have a forward separation if there are spacer vertices $w,z$ of the types of $y,x$ respectively for which the three comparisons give $x<w$, $w<z$, $z<y$. These symbols refer to the bit test just described, which need not order vertices on a common path. Test reverse separation by exchanging $x,y$. Join the data vertices when neither separation exists.

If the data paths are distinct, the two spacers between them in the appropriate direction give a separation in the second case. If the data path is the same, the first and last comparisons in a purported forward separation put $w$ strictly to its right and $z$ strictly to its left. They therefore occupy distinct paths and the middle comparison is impossible. The reverse argument is identical. Thus the second case joins precisely same-path pairs of those types.

Every consecutive pair within a data path is joined, by the bit choice in the symmetric case and automatically in the asymmetric case. Consequently the connected components are exactly the data paths. All tests up to connectivity are first-order with unary advice. Connectivity itself is ordinary MSO by the closed-set formula.

## Decoding

Each component has every selected profile, identified simply by equality of neighborhoods on $Z$. Choose one output vertex per component, giving the $n$ output vertices distinct selected profiles. A unary set of data vertices now specifies the matrix entry at $(x,y)$ by the existence of a marked vertex in the component of $x$ with the profile of $y$. Each cell is nonempty and different cells are disjoint. This realizes every graph of order $n$. On arbitrary input choices one can symmetrize the output, suppress loops and require a nonempty domain. This proves universality by a fixed formula.

## Consequence for minimality

In a nonuniversal host the union of **all** such paired template families contained in the recurrent matrix class must therefore have bounded clique-width, with a common bound. The proof uses only finite induced submatrices of the templates, so it composes with the original transduction. In particular the alternative in which one such template generates the minimal unbounded class is impossible. This also applies to the one-vertex stable template obtained by deleting bits from the paired template. The stable template therefore gives a bounded-clique-width subfamily of unbounded linear rank-width by [the recurrence argument](Recurrent.md).

More generally, suppose each witness in an unbounded-width family can be partitioned into a fixed number of row and column colors so each color rectangle belongs to one of the contained template families, allowing different templates for every rectangle. Then the host is universal. Indeed otherwise the common bound and [the joint width theorem](../SeeseOneSided/Covers.md) bound the entire family. No such partition is guaranteed merely by recurrence.
