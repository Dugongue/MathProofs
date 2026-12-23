# Naming overlapping pieces and combining their interpretations

An MSO set system here is a finite universe $U$ with a predicate on subsets. It may be given by a formula on a host structure. We use ordinary monadic quantification and finitely many unary parameters. In particular, we cannot initially quantify a family of sets. A name is a point of a fixed tagged copy of $U$. The number of tags and parameters below depends on fixed bounds alone.

## Naming lemma

Let $\mathcal F$ consist of distinct nonempty subsets of $U$, with each point in at most $k$ members. There is an MSO transduction naming each member by a distinct name and defining the membership relation between names and points. Each member can be named at a copy of one of its own points.

This concerns bounded overlap, allowing arbitrary crossings. For comparison, the [laminar transduction theorem](https://arxiv.org/abs/2512.02617) treats nested or disjoint sets with no overlap bound.

**Proof.** Induct on $k$, starting with the empty family at zero. Choose an inclusion-minimal hitting set $X$ by a unary parameter. Each $x\in X$ has a private member meeting $X$ just at $x$, by minimality. Group members by their nonempty traces on $X$. Singleton traces have names at their unique points. Distinct traces of size at least two form a definable set system on $X$ of overlap at most $k-1$, since at every point at least one incidence was spent on a private member. Apply induction to these traces, using fresh tags. Thus all groups have names hosted in their traces, and each contains at most $k$ members.

The remaining task is to distinguish members inside every group simultaneously. For each group $g$ choose a list of at most $b=\binom{k}{2}$ witnesses, one point of the symmetric difference for each pair of members. Give the groups a directed conflict graph with an arc $g\to h$ for $h\ne g$ if some witness of $g$ belongs to a member of $h$. Its outdegree is at most $bk$. Every induced subgraph therefore has average undirected degree at most $2bk$. A proper coloring with $2bk+1$ colors exists by greedy removal. It is stored on the already available group names by one unary predicate per tag and color. The graph itself need never be defined.

For each color and each list position, mark the union of the corresponding witness points. A member of a group of that color meets the mark exactly when it contains the group's own witness at that position. A missing position gives a negative test. Indeed any interference from a different group of the same color would be a conflict. Hence the $b$ resulting bits distinguish the members within a group. Use the group's name with these bits as extra tags. The named membership formula asks for a member having that trace and bit string and containing the queried point. Use only realized strings. This establishes the induction, since all members of a group contain its trace. The recursion has fixed depth. If desired, require by MSO that every name defines a member, that no two define the same member, and that every member is named. These checks quantify only points and individual sets. $\square$

## Cover theorem

Suppose one fixed ordinary MSO transduction from a graph class yields selected structures on vertex sets $V$ with the following data, using fixed formulas with unary parameters.

* There is a family of nonempty pieces $P\subseteq V$ of overlap at most $k$, given by a predicate on sets. For each piece a formula with $P$ as argument defines a simple graph $G_P$ on it.
* The graphs $G_P$ together have uniformly bounded clique-width. No bound on their sizes or their number is assumed.
* On $V$ one may also have a fixed finite list of directed relations whose joint row maps are MSO-testable as in [the operator theorem](Operators.md). This list can be empty.

From the joint structure consisting of the vertices, piece names, membership, the ternary relation $E(P,x,y)$ for edges of $G_P$, the directed relations and unary colors, suppose a fixed MSO transduction produces graphs of unbounded clique-width. Then the original class MSO-transduces all finite graphs.

In particular this applies if an unbounded-clique-width family has a definable cover of its edges by induced subgraphs of bounded clique-width with bounded vertex overlap. The local graphs may also be specified edge subsets, provided their edge predicates are uniformly definable. There is no requirement that the overlap graph of pieces be given, sparse, or colorable with a bounded palette.

**Proof.** Assume the original class does not transduce all graphs. Apply the naming lemma. On the piece names build the intersection graph. It has bounded degeneracy by the bounded-size co-occurrence argument in [the pair-graph proof](../SeeseAncestorTrees/Stable.md), since each vertex of $V$ gives a row with at most $k$ names. To recall the argument, exact two-element traces on arbitrary restrictions give graphs all of whose subgraphs can be chosen by marking witnessing rows. Unbounded treewidth would give universality by subdivided walls. Thus these pair graphs have at most $w$ times their order many edges for a uniform $w$. On any subset of names sample independently with probability $1/2$. Each intersecting pair has a fixed row witnessing just that pair on the sample with probability at least $2^{-k}$. Taking expectations bounds the average degree on every subset by $2^k w$. A proper coloring with a bounded palette can therefore be guessed on the names.

For each color the pieces are disjoint. Use a tagged occurrence of each vertex for its unique piece of that color, if any. By [Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387) each local graph admits a bounded-width MSO-definable expression tree with leaf origins. All these trees can be transduced at once. For each color pool the finitely many local parameters on the disjoint domains. Relativize local formulas to the piece, substituting its edge predicate. The local tree copies are tagged also by the piece color. The decomposer has a fixed copy bound, so this is a single finite-copy transduction, regardless of the number of pieces.

Take the enlarged domain of original vertices, piece names and expression nodes. Add directed relations from each expression node to its parent if present, from each leaf to its origin, and from each root to its piece name. Retain finite syntax labels including any child roles. Every added relation has outdegree at most one, hence its binary row map is MSO-testable. Extend the original row maps by zero on other sorts. All maps are available simultaneously.

From this directed structure recover membership by leaf origins below a root, and recover each local edge by evaluation of its expression tree. Explicitly, for the two leaves track their construction colors and the adjacency bit up the tree, using a special absent state before a leaf is present. Each expression operation has a fixed update on these finite states. One set per state suffices to check the run at all nodes. Thus the joint structure and the hypothesized unbounded-width graphs are MSO-transducible from the directed structure. [One-direction parity](Operators.md) contradicts nonuniversality. $\square$

## Consequences

* A fixed coloring into $q\ge2$ classes for which every two classes induce a graph of uniformly bounded clique-width suffices at unbounded global clique-width. Take all two-color unions, ignoring empty sets and duplicates. No definability of the coloring is required because $q$ is fixed.
* More generally, each of a fixed number of definable simple graph relations on the same vertex set may have bounded clique-width separately. If their joint structure transduces graphs of unbounded clique-width, the host is universal. Apply the construction separately to each one-piece family with fresh tags, so identical domains do not merge distinct relations.
* If the local graph family satisfies the alternative of bounded clique-width or ordinary MSO universality, the width assumption on the pieces can be dropped. In the universal case select just one piece by its set and compose. In the bounded case the theorem applies. This includes the case of edge-stable local graphs with linear adjacency traces by [the stable theorem](../SeeseAncestorTrees/Stable.md).

The family predicate is important. Naming the members of a given definable cover does not recognize an arbitrary externally chosen collection of subsets.
