# Bounded probes for binary tensors and a Gram criterion for clique-width

We use ordinary vertex-set MSO, finitely many unary parameters and a fixed number of tagged copies. A host class is **nonuniversal** if no such transduction produces all finite simple graphs. A supplied object is given by fixed formulas on these copies. We can restrict attention to selected assignments of the parameters. Bounds are uniform over those assignments. A set variable on several sorts means one set per copy. No counting predicates are available.

All arithmetic is over $\mathbb F_2$. Subsets are characteristic vectors and addition is symmetric difference. An index is a single point of a supplied sort. Additional parameters common to the whole family may include points and sets. Supplying a polynomial means supplying an MSO test for its **value on arbitrary set inputs**. Its values on singleton inputs alone do not suffice.

## Statements

**Bounded probes.** In a nonuniversal host, let $T_j(X_1,\ldots,X_d)$ be a supplied family of scalar multilinear forms of fixed order. Then a bounded number of input tuples suffice to make every nonzero form evaluate to one on at least one tuple. The tuples are common to all indices in an instance. The same result holds for Boolean functions $f_j(X)$ of uniformly bounded algebraic degree in the set bits.

**Essential coordinates.** Under the same hypotheses on $f_j$, put
$$
 E(j,y)=[\exists X\quad f_j(X)\ne f_j(X+e_y)].
$$
For arbitrary $Y$, the bit $\sum_{y\in Y} E(j,y)$ has an ordinary MSO test. This also holds for every supplied subrelation of $E$. Consequently these matrices, any fixed number together, have uniformly bounded ranks in both directions on the cuts of one common subcubic tree.

**Gram criterion.** On a nonuniversal class of finite simple graphs with adjacency matrices $A$, the following are equivalent.

1. The graphs have bounded clique-width.
2. On a supplied coordinate sort $D$ there is one supplied Boolean function $f_v(X)$ per original vertex, of bounded degree, whose essential-coordinate matrix $F$ satisfies $A=FF^\top$.
3. On a common supplied coordinate sort there are two such families with essential-coordinate matrices $F,G$ satisfying $A=FG^\top$.

In fact linear functions suffice in item 2. The number of coordinates is at most a fixed multiple of the number of original vertices. The requirement of a common MSO description is crucial. The factorization is an identity of matrices and does not require an MSO test for the parity of the overlap of two arbitrary subsets.

We prove these assertions below. The only width results we need are the finite-field matroid grid theorem, the [one-direction operator theorem](../SeeseOneSided/Operators.md) and the [origin-preserving clique expression theorem of Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387).

## Linear probes from branch decompositions

Write $T_j(X)=v_j\cdot X$. Consider the binary matroid of the vectors $v_j$, keeping repeated and zero vectors as separate elements. Independence of $I$ is testable. For every $B\subseteq I$ there must be a set $X$ such that $T_j(X)=[j\in B]$ for all $j\in I$. This is equivalent to surjectivity of the evaluation map on $I$, hence to independence.

There is a uniform bound $b$ on the least possible maximum of
$$
 \dim(\langle v_j:j\in L\rangle\cap\langle v_j:j\notin L\rangle)
$$
over edge cuts of a subcubic tree on the indices. Otherwise [Geelen, Gerards and Whittle, Theorem 1.1](https://www.math.uwaterloo.ca/~jfgeelen/Publications/grid.pdf) gives arbitrarily large square-grid cycle matroids as minors. With an MSO independence test these give universality by the [grid interpretation](../SeeseOneSided/Operators.md). Briefly, mark a contraction basis and deletions, and test independence in the minor by adjoining the basis. Four-element circuits in the grid are squares. Mark horizontal edges and their row and column indices modulo six. Two marked edges in a square are vertically consecutive. Two marked edges of equal row parity in distinct squares sharing a vertical edge are horizontally consecutive. Residues orient the successors. Connectivity along these relations identifies rows and columns. A marked diagonal of the largest square subarray identifies the two index sets, and unary marks on its entries encode any smaller square Boolean matrix. Restricting vertices and symmetrizing gives all simple graphs.

We record a linear algebra fact giving a bound on the critical exponent after removing loops. Root a witnessing tree by subdividing an edge. For the leaf set $S$ of a rooted subtree let $V_S=\langle v_j:j\in S\rangle$ and $U_S=V_S\cap V_{\bar S}$. Put $m=\max(1,2b)$. We will map $V_S$ linearly into $\mathbb F_2^m$, injectively on $U_S$, sending each nonzero vector of the given list in $S$ to a nonzero image.

This is immediate at leaves. For children $B,C$ of a node $S$, we have
$$
 V_B\cap V_C\subseteq U_B\cap U_C,\qquad U_S\subseteq U_B+U_C.
$$
Indeed if $u=b'+c'\in U_S$ with $b'\in V_B,c'\in V_C$, then $b'=u+c'\in V_{\bar B}$ and likewise for $c'$. Embed $U_B+U_C$ into $\mathbb F_2^m$ using its dimension bound. Postcompose each child map by an invertible change of coordinates so that it agrees with this embedding on its own boundary. This is possible by extending bases. The maps agree on $V_B\cap V_C$, so they induce a linear map on the sum. It agrees with the embedding on $U_S$ and preserves nonvanishing on all the required vectors.

At the root extend the map linearly to the ambient vector space. Its $m$ coordinates are dot products with $m$ input vectors. These probes jointly detect every nonzero $v_j$. Empty and single-element index sets require at most one probe. The tree and the construction of the probes need not be definable.

## Two logical tools

**First detection.** Suppose that, for a fixed parameter $a$, a relation on $y$ is the support
$$
 R(a,y)=[\exists Z\quad T(a,e_y,Z)=1],
$$
where $T$ is linear in its first vector slot and $Z$ denotes the remaining tuple. Assume there are uniformly bounded lists $Z_1,\ldots,Z_m$ detecting every positive $y$ for this $a$. Define
$$
 B_t=\{y:T(a,e_y,Z_t)=1,\ T(a,e_y,Z_s)=0\text{ for all }s<t\}.
$$
These sets partition the support. Its parity on an arbitrary $Y$ is $\sum_t T(a,Y\cap B_t,Z_t)$. Quantify a list and verify coverage by testing every $y$. Every verified list gives the stated answer. The list can be chosen locally inside the test for $a$, with no obligation to encode a separate list simultaneously for every $a$.

If such a parity test exists uniformly on each row of a supplied matrix, we can test its whole linear map by checking each output bit. Pad by zeros on the disjoint tagged union of row and column sorts. The [one-direction operator theorem](../SeeseOneSided/Operators.md) gives bounded clique-width of the bipartite relation in a nonuniversal host and common cut bounds for any fixed number of these maps.

**Simultaneous choice.** A supplied bipartite graph of bounded clique-width admits a supplied choice of one neighbor for every nonisolated left vertex, with common extra unary advice. This follows from [one-point optimization](../SeeseSelection/Selection.md), taking a singleton answer. Here is a direct construction for this case.

Use the origin-preserving expression tree of Siebertz cited above. At each join a finite table describes edges between leaves from different children according to their labels at the join. Unary recolorings and the labels of leaves at ancestors are readable by finite state runs along paths. Include the shore in each label. For every label at each join mark the first two distinct children offering that label, or all if fewer, in an arbitrary local order. This needs only fixed unary marks on the children, since each has a single parent. A leaf can find the lowest join having an eligible neighbor in a different child. Choose the first eligible label in a fixed alphabet order and the first marked child offering it other than the child of the leaf. Two marks suffice to avoid that child. Within the chosen subtree descend to a leaf of the required label by repeatedly choosing the first offering child, choosing the least attainable preimage label at a recoloring. Existence of a descendant with a specified label is MSO testable. The descending path with these finite states is MSO testable as well. The same advice makes all choices simultaneously.

## Multilinear probes

We induct on the number $d$ of slots, with the linear case proved above. Let $d\ge 2$. Write $Z$ for the last $d-1$ slots. Form
$$
 H(j,y)=[T_j(e_y,\cdot)\ne 0].
$$
For fixed $j$ the forms in the remaining slots are indexed by the points $y$. By induction a bounded list of $Z$ detects them. The bound is uniform because $j$ is just one additional parameter. First detection makes the row parity of $H$ testable. Hence $H$ has bounded clique-width. Simultaneous choice gives a supplied $y(j)$ wherever $H$ has a nonempty row. These are precisely the nonzero $T_j$, by linearity in the first slot.

Now apply induction a second time, to the supplied family $T_j(e_{y(j)},Z)$ indexed by the nonzero rows. We obtain boundedly many common tuples $Z_t$ detecting every one of these forms. For each $t$, apply the linear result to $T_j(X_1,Z_t)$ over the original indices. Concatenate the resulting probes paired with their $Z_t$. A form detected at $e_{y(j)},Z_t$ is nonzero as a linear form in $X_1$ for that $t$, so some concatenated probe detects it. This proves the multilinear assertion. The two uses of induction have different index sets. Using independent choices for every $j$ in the second use without a supplied selector would not justify it.

## Boolean functions and essential coordinates

Every Boolean function on the bits of a set $X$ has a unique squarefree polynomial expansion, by triangular inversion on subsets. Suppose its degree is at most $d\ge 1$. Define
$$
 D^d f(X_1,\ldots,X_d)=
 \sum_{I\subseteq\{1,\ldots,d\}} f\left(\sum_{i\in I}X_i\right).
$$
This is an MSO test using a fixed number of evaluations. Expanding a monomial, every term missing a slot cancels in pairs. Thus only degree $d$ monomials contribute, and each contributes one term for every bijection of its variables to the slots. In particular $D^df$ is multilinear. At distinct unit directions it equals the coefficient of the corresponding monomial. This argument works in characteristic two without division by a factorial.

For the bounded probe assertion, apply multilinear detection to $D^d f_j$. For each detecting tuple include all its subset sums among the probes for $f_j$. A nonzero polarization value forces a nonzero evaluation at one of these sums. The remaining undetected indices can be marked by a unary predicate and have degree at most $d-1$. Induct, starting with a single zero input for constants. This proves the bounded probe assertion for Boolean functions.

For parity of essential coordinates fix a row and suppress its index. The degree zero case is empty. Let
$$
 P=\{y:D^df(e_y,\cdot)\ne 0\}.
$$
These are exactly the variables occurring in degree $d$ monomials. The set is supplied. Its parity on arbitrary subsets is testable by multilinear probes on the remaining slots indexed by $y$, followed by first detection. For $d=1$ simply evaluate $D^1f(Y)$.

Put $h(X)=f(X)+f(X\cap P)$. Every degree $d$ monomial cancels, so $h$ has degree at most $d-1$. Outside $P$ the essential coordinates of $h$ and $f$ coincide, since changing such a coordinate leaves the second summand unchanged. Every member of $P$ is essential for $f$, by uniqueness of the squarefree expansion. Therefore
$$
 |Y\cap\operatorname{ess}(f)|\bmod 2
 =
 |Y\cap P|\bmod 2
 + |(Y\setminus P)\cap\operatorname{ess}(h)|\bmod 2
$$
in the binary field. The second term is testable by induction. If a supplied relation selects only some essential coordinates, first intersect $Y$ with that row of the relation. This proves the essential-coordinate assertion and its cut bounds by the operator theorem.

In particular a sufficient condition for a supplied graph to have bounded width under nonuniversality is that each out-neighborhood be contained in the essential coordinates of a supplied polynomial of uniformly bounded degree. Local extra advice is permitted for this containment version. Verify containment and the degree bound locally and test parity only on the specified neighborhood. Degree at most $d$ is checked by vanishing of every iterated difference of order $d+1$ at every base input. Indeed each difference lowers degree by at least one, while differences at distinct unit vectors in a highest monomial of larger degree leave a nonzero polynomial. The prescribed neighborhood is fixed independently of the local advice.

## Proof of the Gram criterion

Item 2 implies item 3 by repeating the family. Suppose item 3 holds. On the union of vertices and coordinates pad both matrices by zero. Use the common cut tree from the essential-coordinate assertion. If $L,R$ split the leaves, write $V_L,D_L,V_R,D_R$ for the two sorts on each side. Then
$$
 A[V_L,V_R]=F[V_L,D_L]G[V_R,D_L]^\top+
             F[V_L,D_R]G[V_R,D_R]^\top.
$$
The first term has rank bounded by the crossing rank of $G$, the second by that of $F$. Restrict the tree to the vertex leaves and suppress degree-two nodes. Each remaining cut comes from an original cut, so all adjacency cut ranks are uniformly bounded. For clarity, at each node of the rooted binary tree group leaves by their adjacency to the exterior. Rank at most $r$ gives at most $2^r$ such types. Child types map to parent types by restriction and adjacency between two child types is constant. A fixed palette with separate child tags suffices to join the types and then relabel to their parent types, proving bounded clique-width.

Conversely, use the supplied clique expression tree from bounded clique-width, with a leaf of the correct origin for each vertex. At a join $t$ let $J_t$ be its symmetric cross-child adjacency table on the fixed label alphabet. Use the labels at that join, with finite child roles included if necessary. A pair of distinct leaves is tested at its least common ancestor. All label trajectories and the finite tables are supplied.

Each table has a binary factorization $J_t=C_t C_t^\top$ with uniformly bounded column count. Include a column $e_i+e_j$ for each off-diagonal one with $i<j$. Then include $e_i$ for each diagonal position where the resulting Gram matrix disagrees with $J_t$. This corrects exactly those positions. Pad with zero columns and fix the choices once for the finite alphabet.

Use one block of coordinates for each join $t$ and a distinct block for each child $s$ of a join, of the same bounded block length. The blocks are tagged copies of the tree nodes, with separate tags for the two uses of a node. For a leaf $v$, at every join ancestor $t$ put the row of $C_t$ for its label into the join block and also into the block of the child of $t$ containing $v$. Set all other entries to zero. Call the resulting word $F_v$.

For different leaves $u,v$, contributions from strict ancestors of their least common ancestor occur twice in $F_u\cdot F_v$ and cancel. At their least common ancestor they share the join block and have different child blocks. That contribution is exactly the adjacency bit. No other block contributes. A leaf paired with itself has every contribution twice. Hence $A=FF^\top$, including the diagonal.

Finally $f_v(X)=F_v\cdot X$ has an ordinary MSO test. The blocks used by a leaf lie along its ancestor chain with boundedly many positions per step. Mark the cumulative parity bits along that chain, checking each step by a fixed finite truth table on the block positions. This gives the required value, and its essential coordinates are exactly the ones of $F_v$. Empty graphs and single vertices admit the zero family. This proves item 2.

## Why a full-domain detector can fail

On the class of finite pure sets, no single supplied function of uniformly bounded degree can have every coordinate essential on arbitrarily large sets, even with a fixed number of unary parameters. Otherwise the parity result would test arbitrary subset parity. Pure sets are nonuniversal, since with bounded copying and finitely many colors the permutations inside each color class preserve every output relation. Equivalently they have bounded clique-width and so do all their fixed MSO graph transductions.

To see the parity obstruction directly, fix the quantifier rank $q$ of the proposed test after translating copies back. In a unary vocabulary equal color counts truncated at $2^q$ give the same MSO sentences of rank $q$. In the game, a point move pairs one point of matching color, leaving counts equal up to the next threshold. A set move splits each class into two, and one matches the two sizes up to the next threshold since the old threshold is twice as large. Previously paired points are treated individually. Induction proves the assertion. In a large color class choose two marked subsets of consecutive sizes leaving both the marked and unmarked counts above the threshold. Their parities differ but the test cannot distinguish them. Thus even for complete graphs a direct neighborhood detector can fail. The Gram construction permits shared auxiliary coordinates and avoids that requirement.

The criterion reduces the general width question to existence of a uniform supplied family. The arguments do not prove that every nonuniversal host supplies such a family.
