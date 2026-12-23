# Ordinary MSO on trees of locally orderable bags

**Theorem.** Let a class of finite simple graphs contain, as induced subgraphs, a family of unbounded clique-width. Suppose each member of this family admits the following data definable by fixed ordinary vertex-MSO formulas with finitely many unary parameters.

* A partition into nonempty bags, each with a representative in it, and a rooted tree on the representatives. Every edge lies in one bag or joins two ancestor-comparable bags.
* Each union of bags on a root-to-node path admits a linear order defined by a fixed MSO formula with further unary parameters. These parameters can be chosen separately for each path, even using the ambient graph.

Then the original class MSO-transduces all nonempty finite simple graphs. Its ordinary MSO theory is undecidable. There is no bound on depth, branching, bag size or rank across a subtree cut.

In particular a definable depth-first search forest suffices. Use singleton bags, ordered on every path by ancestry. For several roots connect one chosen root to the others by artificial tree edges. A spanning forest merely existing is insufficient for this application, since the forest relation must be MSO-definable with unary parameters. The order hypothesis also holds when each bag can be ordered with parameters internally in its own induced structure, by pooling these predicates along a chosen path and comparing distinct bags by ancestry.

For each local sum over siblings, choose and verify one order of the parent path outside the quantifiers over those siblings. All comparisons in that sum use this same order. Different local sums may make different choices.

We use the following conventions. All matrices and vector spaces are binary. Unary sets represent vectors. A parity on a locally orderable bag is tested by guessing local order parameters, checking the order axioms and alternating two colors on the selected positions. This also handles the empty subset. Different successful orders give the same parity. Sets on two tagged copies are pairs of unary sets. Ancestorhood in the named tree is MSO-definable by closure under the parent map. Parameter guesses throughout need only give the intended results for some choices. For arbitrary choices one can enforce nonempty output, symmetrize adjacency and discard loops. A linear order needed on a final output must be checked.

## Subtree relations

Write $A$ for the adjacency matrix. Fix arbitrary diagonal matrices $\alpha,\beta$ whose entries are unary parameters. Consider
$$
 y=Ax,\qquad \alpha x+\beta y=e_b .
$$
We will either have universality directly or be able to test feasibility, with an additional local linear condition at a vertex $j$ on $x_j,y_j$, for all $b,j$ with one common assignment of advice.

Index nodes by their bags. For a nonroot node $C$ write $T_C$ for its entire subtree of positions and $P$ for the union of its strict ancestor bags. Put $F_C=A[P,T_C]$ and $U_C=\operatorname{im}F_C$. Group siblings by equality of $U_C$. In a group write $U$ for this space and $r$ for its dimension. Choose $I\subseteq P$ of size $r$ giving an isomorphism $U\to\mathbb F_2^I$ by restriction. Such a choice follows by taking basis rows of a basis matrix. For the homogeneous equations on the subtree rooted at $C$, specify the outside input $x_P$ by a vector $u$ supported on $I$. Every outside input is equivalent to exactly one such vector since the kernel of $F_C^\top$ is $U^\perp$ and the coordinate subspace on $I$ is a complement. The output to $P$ is $w=F_C x_{T_C}$, recorded on $I$. The feasible pairs $(u,w|_I)$ form a linear relation $R_C$ on two copies of $I$ by projection of a homogeneous linear system. Equality of these relations is independent of the choice of common $I$.

For a fixed parent input, nonempty output fibers of a given relation are cosets of the same vertical subspace. The children interact only through their sum of outputs on the ancestor path. These facts allow two different uses of linearity.

## Disjoint sets for encoding labels

Even with overlapping subtrees there is a fixed-predicate way to label each child by any fixed number of vectors of $U_C$, with one distinguished exception per group.

First, membership of $w$ in $U_C$ is definable without counting on the subtree. For every subset $z$ of $P$ for which $z^\top A[P,t]=0$ at every $t\in T_C$, require $z^\top w=0$. This is exactly membership by double orthogonal complementation, and all parities are on the path $P$. We can order the spaces of siblings lexicographically by the first subset of the ordered $P$ on which membership differs, using set quantifiers and lexicographic comparison of bit strings. A local choice of path order suffices.

At every node mark one reserved child in each group by one unary predicate. Define $S_C$ to consist of the bag $C$ and descendants reached from it exclusively along edges to reserved children. These sets are definable by ancestry. The columns $A[P,S_C]$ span $U_C$. Indeed, induct from leaves. At each group of children of $C$, the reserved child supplies the entire common space by induction, projected from $P\cup C$ to $P$. This accounts for all descendants, and the bag $C$ itself supplies the remaining columns.

Any two nonreserved nodes have disjoint sets $S_C$, since entry into the lower one would use a nonreserved edge. Thus arbitrary vectors in $U_C$ can be named simultaneously for all nonreserved nodes by a single predicate recording their respective preimages on $S_C$. To read one coordinate of such a vector, guess a bit at each node in this reserved subtree and check that it equals the parity contribution of its own marked bag positions plus the sum of the bits at its reserved children. The children are ordered by their distinct spaces, so this is an MSO test by alternation on the child representatives with bit one. Each check can choose the relevant path order afresh. Induction from leaves shows the root bit is the desired coordinate. This procedure is a single set quantifier for a table of bits followed by local checks, without recursively nested formulas.

Consequently, if a group needs at most $2^{kr}$ labels for some fixed $k$, assign the labels to distinct tuples of $k$ vectors of its common space. Represent the tuples for all nonreserved nodes with $k$ unary predicates. For comparison give the reserved child its own singleton class, splitting its label if necessary. Order the resulting tie classes by space, reserved status and lexicographic tuple comparison. Equality of labels among nonreserved siblings is independent of all local order choices.

## Pruning a homogeneous computation

Within a group one can keep at most $2r+r^2$ children and preserve the relation from the parent input to the sum of child outputs. In fact let $D$ be the intersection of input domains and $V$ the sum of vertical subspaces. Pick at most $r$ children witnessing the intersection, adding a child whenever it strictly reduces the current intersection until $D$ is reached. Similarly pick at most $r$ witnessing the sum. Keep the union of these witnesses. On $D$ each child induces a linear map to $\mathbb F_2^I/V$, since the ambiguity lies in $V$. Among the remaining maps choose a basis of their span and keep the subset of this basis whose sum equals the sum of all remaining maps. This needs at most $r^2$ more children. The domain and vertical space have been preserved, and the same map to the quotient specifies the same relation. This includes $r=0$, when all children may be removed.

Apply this deletion bottom-up inside any chosen subtree, never deleting its root bag. By induction the homogeneous response of its root is unchanged, since for each root assignment the equations see precisely the attainable sums from below. All bag definitions and orders continue to use the original structure. Only the equations use the retained positions.

The retained subtree can now be evaluated by one fixed MSO formula. Name retained bags by a unary predicate. At every retained parent individually order its retained children by the preceding construction with three vectors, since $2r+r^2\le 2^{3r}$. The reserved subtrees used for labels still refer to the original graph and may include removed vertices.

Quantify $x,y$ on all retained positions and check the equations simultaneously. For each row position the contributions from its own and earlier bags use parity along its path, including the specified outside input. To compute contributions below its bag, guess one bit per retained descendant node and check that each bit is the contribution of that bag to the row plus the sum of its retained children's bits. These sums are available by alternation on the locally ordered children. Sum at the row's bag in the same way. Incomparable positions make no contribution. Read each output coordinate on the outside path by the same subtree sum. Again the bit sets are quantified separately per coordinate, and the advice depends only on the homogeneous system and subtree. This formula works irrespective of depth.

## Many relations expose ordered graphs

Consider all the stipulated decompositions and all choices of $\alpha,\beta$. Suppose there is no integer $k\ge 1$ bounding the number of different relations in every sibling group by $2^{kr}$. The rank-zero group has only one possible relation.

Choose any one child and its parent, an order of the ancestor path and an information set $I$ as above, all by parameters. The preceding construction reads its relation on $2r$ ordered points, the input copy followed by the output copy of $I$. Encode a subspace $R$ on these points by choosing an information set $J$ for $R$, again by basis rows. For each $j\in J$ there is exactly one member of $R$ restricting to the unit vector at $j$ on $J$. Join $j$ to the points outside $J$ at which this member has bit one. This defines an ordered simple graph by MSO with the chosen $J$ as parameter. Together with $J$ the graph recovers the subspace, since the indicated members form a basis. Thus forgetting $J$ costs at most a factor $2^{2r}$ in the count. In comparing siblings use the same path order and $I$, so their ordered points have a common identification.

The resulting ordered graphs have no exponential upper bound on their growth up to isomorphism. Indeed for arbitrarily large $k$ some group yields more than $2^{(k-2)r}$ different ordered graphs on $2r$ points. Take the hereditary closure, available by an extra unary restriction. By [Bonnet et al., Twin-width IV, Theorem 1](https://perso.ens-lyon.fr/edouard.bonnet/publi/twin-width4.pdf) this hereditary ordered class first-order transduces all graphs. Composing yields the desired MSO transduction. Finite copying is harmless since each quantified set translates to a fixed number of unary predicates.

## Few relations allow simultaneous queries

Otherwise fix the uniform $k$. Use the disjoint sets construction with $k$ vectors of $U_C$ as codes within each group, assigning the same code to equal relations and different codes to unequal ones, and splitting off the reserved child. This gives a definable total preorder on siblings. Ties guarantee equality of homogeneous relations. The order of the tie classes may vary with the local path order, but their membership cannot. Mark one representative child per tie class and, separately, mark those representatives whose classes have odd size. This is advice chosen before either query position is given.

For a query $b,j$ call a child exceptional if its subtree contains either position. At most two children per parent are exceptional. Guess $x,y$ globally. We first describe a normal form for feasible assignments. At each parent, among the nonexceptional children in any tie class, all output vectors $F_C x_{T_C}$ agree with a common occurring vector apart from at most one child, whenever this ordinary part is nonempty.

Every feasible assignment can be converted to this form. For fixed $x_P$ the ordinary children in the tie class all have the same nonempty output coset. Pick one occurring value $w$. Write the other values as $w+d_i$ with the $d_i$ in the vertical space lifted to $U$. Assign $w$ to all ordinary children except one, which gets $w+\sum_i d_i$. For a singleton keep its value. For two or more children at least one common value remains. Each replacement is feasible independently inside that child's subtree, and the total contribution on every ancestor coordinate is unchanged. Perform the replacements top-down, leaving exceptional subtrees intact at each step. Later replacements below a child preserve its own bag assignment and the aggregate contributions to all ancestors, hence its output. The two specified query conditions survive because neither lies inside a replaced subtree.

To check a row, contributions from its own and earlier bags use parity on its path. For the strict descendants quantify one bit per descendant node for the contribution of its entire subtree to this row. Verify the bottom-up recurrence at every descendant, and sum at the row's bag itself. In doing so require only the bitwise consequence of normal form. Among ordinary children in each tie class, all bits must equal an occurring bit apart from at most one deviation, unless there are no ordinary children. The ordinary multiplicity parity equals the advised bit toggled once per exceptional child in the tie class. Include the common bit for odd ordinary multiplicity, then toggle once if a deviation exists. Empty ordinary parts contribute zero. Add the exceptional bits directly. Sum the resulting bits along the ordered tie representatives, adding the local bag contribution for each descendant recurrence.

This calculates the actual parity of the displayed bits regardless of which qualifying common bit was used. Thus induction from the leaves forces correct subtree bits in every accepting check, even though the exceptional deviation within an ordinary part can be chosen separately per row. Conversely the vector normal form supplies valid bits for all rows. The guessed $x,y$ are shared across rows. Hence the equations and local query condition pass exactly when feasible, with the same advice for every pair of positions.

## From simultaneous queries to universality

By the rank-width and clique-width inequalities of Oum and Seymour (*Approximating clique-width and branch-width*, JCTB 96, 2006) and [Geelen, Kwon, McCarty and Wollan, Theorem 1.1](https://arxiv.org/abs/1909.08113), every fixed circle graph occurs as a vertex-minor of some family member. Postpone deletions to the end since restriction commutes with local complementation at a retained vertex.

As in the isotropic approach of [Courcelle and Oum](https://doi.org/10.1016/j.jctb.2006.04.003), the graph of the map $x\mapsto Ax$ is carried onto that for the locally equivalent adjacency matrix $B$ by pointwise invertible binary maps
$$
 (x,y)\mapsto(\alpha x+\beta y,\gamma x+\delta y)
$$
with diagonal blocks. Indeed for complementation at $v$ put $a=Ae_v$. The new adjacency is $A+aa^\top+\operatorname{diag}(a)$. Replacing $x$ by $x+e_v y_v$ and $y$ by $y+\operatorname{diag}(a)x$ works by multiplication since $a_v=0$ and $a^\top x=y_v$. Compose these maps, naming their bits by unary predicates. For first output $e_b$ the preimage on the graph of $A$ is unique. The additional query $\gamma_j x_j+\delta_j y_j=1$ therefore tests $B_{jb}$.

For any $n$ draw $n$ disjoint selector chords cutting off disjoint arcs and one probe chord between each pair of arcs with all endpoints distinct. Each probe crosses exactly its two designated selectors among the selectors. In the recovered graph select those selectors and an arbitrary subset of probes by unary predicates. Joining distinct selectors with a common selected probe realizes every graph of size $n$. Extra edges among probes are irrelevant.

Finally the initial induced subgraph is selectable by one predicate with relativization. In either branch all parameter choices yielding an output give a finite simple graph, and every nonempty finite simple graph occurs. Existentially quantifying the parameters in the translated sentence reduces finite graph satisfiability to satisfiability on the original class. This is undecidable by [Trakhtenbrot's theorem](https://arxiv.org/abs/2104.14445), using unary colors for individuals, ordered-pair witnesses and two port sorts to encode a binary relation by paths from each witness through its two ports to its endpoints. Conversely every such colored graph defines a binary relation by the same rule on the nonempty individual sort. This finishes the proof.

The tree of bags is a hypothesis. No claim is made that all classes of unbounded clique-width provide such witnesses.
