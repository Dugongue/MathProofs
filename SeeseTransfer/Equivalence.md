# Adaptive transfer characterizes ordinary MSO universality

All hosts are classes of finite graphs. Ordinary vertex-set MSO transductions use fixed finite copying and finitely many unary parameters. All descriptions and finite menus in this theorem are fixed across instances. Blocks are disjoint, nonempty and supplied with individual names as in [counter verification](Counters.md). Their sequence can be chosen externally. All unboundedness requirements on two quantities mean that their minimum is unbounded.

**Theorem.** The following conditions are equivalent.

1. The host transduces every finite simple graph.
2. It supplies arbitrarily long sequences with the record tests of the counter theorem supporting just the following words on the same global advice. The all-positive word must work. So must any word with a positive interval of steps followed by a disjoint negative interval of the same length, all other changes zero. The latter words must pass the strong final zero test.
3. It supplies [adequate sequences](Counters.md) for every length, with arbitrary legal unit-change words.
4. It supplies sequences of unbounded length on which local bijections between successive blocks can be chosen independently and the common block size is unbounded jointly with length.
5. It satisfies the [forward rank condition](Forward.md) on binary entry predicates.
6. It admits [locally testable linear relations](Linear.md) with unbounded length and composite rank.
7. It satisfies the [undirected cut condition with local linear actions](Linking.md).
8. It satisfies the [undirected cut condition with locally supplied graphs of bounded clique-width](Trees.md).
9. It supplies [local tree networks](Trees.md) of unbounded length and unbounded disjoint path capacity.
10. It satisfies the [terminal partial matching condition](Terminals.md).

In particular all ten conditions imply the [sharp Busy Beaver growth rate](../SeeseGrowth/Tower.md) for unrestricted minimum representative sizes and minimum widths. This theorem concerns the stronger transduction property. The existence of a class with undecidable common theory and bounded clique-width, for instance a class of edgeless graphs whose orders form a nonrecursive set, shows why the implication from mere undecidability to universality would be false.

## Two intervals are enough

Assume condition 2. Mark the selected names and the all-positive records. The step test for $+1$ between two names recovers exactly the successor relation on the intended sequence, since their values are $0,1,\ldots,t$. Thus the order is supplied by reachability, with no order in the input language.

For $a\le b\le c\le d$ on this order compare the number of steps in $[a,b)$ and $[c,d)$. Existentially choose a new record assignment along the entire path. Require initial value zero via the initial test, a positive step on the first interval, a negative step on the second, zero steps elsewhere, and the strong final test. The soundness of every step and both end tests forces equal lengths by telescoping. Equality suffices by hypothesis for nonempty intervals. Both empty can be handled directly. These fresh choices occur **inside a formula with the four endpoints free**. The selected name set, blocks and global advice stay fixed. Thus no family of assignments for all queries has to be stored at once.

Choose any $l\ge2$ and a path with at least $l+l^2$ steps. Mark a reference interval of length $l$, then $l^2$ consecutive points after its steps, in row-major order. Mark the row ends. Horizontal successor is the path successor off row ends inside this array. For two array points $x<y$ define vertical successor by equality of the reference length and the number of steps from $x$ to $y$. This yields the exact square grid. Horizontal and vertical connectivity give rows and columns. Mark the diagonal and the entries of any Boolean matrix. On the diagonal output vertices, two distinct points are adjacent if the entry in the first point's row and the second point's column is marked, symmetrizing as necessary. This is one transduction for all sizes. A restricted domain covers smaller targets. Therefore 2 implies 1.

## Implications and converse constructions

Condition 3 implies 2. The local bijection construction gives 4 implies 3. The proofs of [forward thinning](Forward.md), [exterior propagation](Linear.md), [Lagrangian linking](Linking.md) and [routing through trees](Trees.md) give respectively 5 implies 4, 6 implies 3, 7 implies 6 and 8 implies 9 implies 3. For 5 one marks the selected equal-size subblocks, leaving the same names. The [terminal argument](Terminals.md) gives the equivalence between 1 and 10.

To see that 1 supplies condition 4, use a finite output with a name vertex per layer, vertices for all its sites, edges from the name to those sites, and matching edges between consecutive layers of equal size. Mark the two sorts. One may also mark the names by their layer index modulo three to distinguish the two directions if desired. The underlying simple graph and marks supply the blocks and the bijections for arbitrary length and size. Any further unary parameters on this output are implemented by one predicate per original copy. All compositions are fixed transductions.

From 4 use the local bijections as permutation matrices. Their action and transpose are testable by transporting sets, and their composite has full rank, giving 6. For both forward and undirected cuts, identify the common coordinate labels along the sequence by the chosen bijections. Every label crosses from the chosen side to its complement along some step. The forward ranks sum to at least the common size. For the full undirected cut, the graph is a disjoint union of paths, one per label. Its crossing matrix has at least one independent contribution per path by disjoint supports. This proves 5 and 7. Matchings have bounded clique-width, giving 8 as well. This closes all implications.

## Quantifier boundary

Uniform fixed descriptions are essential to the conclusion about one transduction. With a varying budget, [the forward theorem](Forward.md) still gives a sufficient noncomputable-growth criterion for undecidability. For fixed descriptions the length comparison upgrades all the adaptive chain arguments to universality. The [one-sided estimates](Estimates.md) and [odd boundary test](Flow.md) on an individual program do not assume the availability of the length comparisons and retain their separate soundness arguments.
