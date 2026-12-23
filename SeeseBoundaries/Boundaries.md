# Eliminating parity at ordered boundaries

The point of this argument is to treat unboundedly many components whose **individual interactions with the separator may have unbounded binary rank**. We never order the components themselves. We order their possible behaviors on a boundary, record one bit of multiplicity per behavior, and correct at most two exceptions per lookup. The same advice works for all pairs of queried vertices.

## The graph theorem

All graphs are finite and undirected. MSO means ordinary monadic second-order logic on vertices, with no order or counting predicates built in. A set is locally orderable for a fixed formula if some assignment of its finitely many unary parameters makes the formula a strict linear order on that set. The formula may refer to the ambient graph and the set, and different sets may use independent assignments. A fixed finite list of formulas works as well.

Here is one form of the result.

**Theorem 1.** Suppose a class contains, as induced subgraphs, a family of unbounded clique-width with the following decompositions, for fixed constants $h,c$ and a fixed list of order formulas.

* Start with the entire induced subgraph as a region. In a region one may first partition the vertices into at most $c$ colors and toggle adjacency according to any symmetric table on the colors. This operation is optional and only changes distinct pairs inside the region.
* Remove a locally orderable bag of arbitrary size. Recurse separately on all connected components left in the modified region. There are at most $h$ levels, with all vertices eventually removed.

Then the original class MSO-transduces all finite graphs. In particular its ordinary MSO theory is undecidable.

The depth, palette and formulas are uniform. There is no width bound on a bag, its set of neighbors, the number of children, or the size of any intersection of neighborhoods with earlier bags. The decomposition need not be computably obtainable from the graph. For example, without any toggles, one may take an induced path as a first bag, with an arbitrary number of remaining path components, each having arbitrary adjacencies to the first path. More generally each bag may induce any graph with an MSO-definable order using parameters. A path can be ordered by fixing one end and testing separation from it by deletion of an interior vertex. Both endpoint choices and singletons are harmless.

We first prove a more general lemma about linear systems. It explains why checking one column at a time avoids counting an unordered set.

## Linear systems on a tree of bags

Work over $\mathbb F_2$. A rooted tree has height bounded by a constant. Its nodes carry disjoint bags of positions. Empty bags are allowed provided nodes have separate names. Each position indexes a scalar variable and an equation. Nodes, bags, ancestry, and a binary matrix $M$ on positions are MSO-definable in the input with a fixed number of unary parameters. A bounded number of tagged copies of vertices can be used throughout. Quantification over a tagged union is ordinary MSO by splitting each set into its tracks and each individual into tag choices. No tuples of unbounded arity are positions.

Assume the following.

1. $M_{ij}=0$ whenever the nodes holding $i,j$ are incomparable.
2. The strict ancestor positions of each node are locally orderable. It suffices that the bags be locally orderable, since at most a fixed number of orders must be concatenated along a branch.
3. Internal bags are locally orderable. For a leaf bag and any matrix row indexed there or at a strict ancestor, the parity of its intersection with any specified subset of that bag must be uniformly MSO-definable. This follows from a local order of the bag, but also holds for unordered leaves when the relevant row restrictions have bounded size.

**Lemma 2.** With a fixed number of additional unary predicates chosen once for the system, MSO decides feasibility of
$$
 Mx=e_b,\qquad x_j=1
$$
simultaneously for every choice of $b,j$. Here $e_b$ is the unit vector at $b$. More generally one may specify a bounded number of exceptional right-hand-side bits and coordinate constraints. No invertibility is assumed.

**Proof.** Parity over a locally ordered set is available by existentially choosing an order, checking its axioms, and alternating two colors along the ordered subset to be counted. The empty set has even size. The result of the count is independent of the order. This also permits binary dot products of vectors represented by unary subsets of ordered positions.

For a node $v$ write $L$ for its strict ancestor positions, $B$ for its own bag, $D$ for its entire subtree and $P=L\cup B$. Fix the exceptional indices globally. The message at $v$ is the relation between two subsets $u,w$ of $L$ specified by
$$
 \exists x_D\quad
 M_{D,D}x_D+M_{D,L}u=(e_b)_D,\qquad
 M_{L,D}x_D=w,
$$
together with $x_j=1$ if $j\in D$. Equations in $L$ are not imposed. For a fixed input $u$ the possible outputs are either empty or an affine space, by projection of a linear system with constants. The default message uses zero right-hand side and no coordinate constraint. At a leaf both messages are directly definable by the assumed row tests and ordering of $L$.

Suppose the two child message formulas have been constructed. They have the same free input and output domains $P$ for all children of $v$. Guess the values $x_B$ and write $a=(u,x_B)$. For each child $i$ let $F_i(a)$ be its set of possible responses for this input. Require all these sets to be nonempty. We must sum one vector from each $F_i(a)$. If $w'$ is the proposed sum on $P$, the remaining checks are
$$
 M_{B,P}a+w'|_B=(e_b)_B,\qquad
 M_{L,B}x_B+w'|_L=w,
$$
and the coordinate constraint if $j\in B$. These checks use only the order on $P$. There are no interactions between distinct child subtrees, so these equations and an exact sum test suffice.

**The sum test.** For each vector $z$ on $P$, ask whether $z^\top y$ is constant on each $F_i(a)$ separately. When so, write its constant on that child as $\epsilon_i$. Require
$$
                    z^\top w'=\sum_i\epsilon_i .
$$
These tests are necessary and sufficient. In fact, choosing any $y_i^0\in F_i(a)$, write $F_i(a)=y_i^0+V_i$. The tested vectors are exactly the annihilator of $\sum_i V_i$. The equations say $w'-\sum_i y_i^0$ lies in its double annihilator, namely $\sum_i V_i$. For the last identity extend a basis of the sum to a basis of the ambient vector space and use a dual coordinate to detect any vector outside the sum. The sum over no children is the zero vector.

**Implementing the sum without a child order.** Classify children by equality of their entire default message relations, considering every input and output on $P$. This is MSO-definable by universal quantification over two subsets of $P$ using the child formula. Distinct relations have a definable linear order once an order of $P$ is chosen. Use lexicographic order on pairs of bit strings on $P$, then the first pair where the two truth tables differ. Being first is tested by quantifying over all earlier pairs of subsets. No truth table is quantified as an object.

At every node mark just one child of each default type having odd multiplicity and none of each even type. This is a **single unary predicate on child names** since each nonroot node has one parent. It is chosen externally, independently of $a,z,b,j$. The formula need not certify that the multiplicities are right. This is the sole parity advice, and its correctness will be used only on the intended parameter choice.

For any relation define its bit at $a,z$ to be one when the fiber is nonempty and every output has dot product one, zero otherwise. Sum the default bits on marked children using their definable order by type. This equals the sum of default bits over all children. Now correct it by adding both the default and actual bits for each child containing $b$ or $j$, counting a child containing both just once. At most two children change. The convention for empty or nonconstant default fibers makes the cancellation valid even there. When the sum test applies, the corrected bits are exactly the required $\epsilon_i$. For a bounded list of exceptional positions the same correction uses a bounded list of distinct affected children.

This gives the actual message. Use the same construction without exceptions to define the default message. The formulas are unrolled a fixed number of times from leaves to root, so this is ordinary MSO. Local order witnesses need never be synchronized between different calls. The definition at the root on the empty input and output is precisely feasibility. $\square$

The lemma asserts existence of parameters for the whole family of lookups. It is not an elimination of the parity quantifier for arbitrary sentences. Allowing an arbitrary right-hand-side set would invalidate the bounded correction step.

## From bags and toggles to a linear system

Fix a graph $H$ of the stated family with adjacency matrix $A$. A unary predicate per level marks removed vertices. At each level a fixed number of predicates specifies colors and the table used in the region of each vertex. The table can be stored at every member of a region. With bounded depth one can inductively define the current adjacency and the relation of belonging to the same region. Connectedness in a specified induced graph is expressed by absence of a separation into nonempty parts without a crossing edge. Choose a representative vertex for each nonempty region with one predicate per depth. Tags distinguish uses at different depths. Thus the tree of bags has MSO names. All that is needed is definability for the chosen parameters.

Write $A_0$ for the adjacency matrix after all the toggles, keeping earlier bag edges to deeper vertices at their last values. Different child subtrees have no edges between them in $A_0$. For each node $v$ let $C_v$ be the indicator matrix of its colors, one column per color, extended by zero outside its original region. Let $T_v$ be its symmetric toggle table. Over the binary field,
$$
 A=A_0+D+\sum_v C_v T_v C_v^\top ,
$$
where the diagonal $D$ corrects the toggled self-pairs. That diagonal is definable by a bounded exclusive-or along ancestors, including the vertex's own bag.

As in [the local complementation calculation](Logic.md), any graph locally equivalent to $H$ with adjacency $B'$ admits pointwise invertible binary maps
$$
 (x,Ax)\longmapsto (a,b')=(\alpha x+\beta Ax,\ \gamma x+\delta Ax)
$$
taking the graph of $A$ onto the graph of $B'$. The four coefficient matrices are diagonal, named by unary predicates. For a given input $a=e_b$ the preimage is unique. Introduce variables $x,y,b'$ at each original position and at most $c$ variables $q_v$ at each bag. Use the equations
$$
 \alpha x+\beta y=e_b,\qquad
 y+(A_0+D)x+\sum_v C_vT_v q_v=0,\qquad
 b'+\gamma x+\delta y=0,\qquad
 q_v+C_v^\top x=0\quad\text{for every }v.
$$
Give the first three equation blocks their respective tags at the original vertices, and the last block its auxiliary tags on region representatives in the corresponding bags. The right-hand side has one exceptional position. The matrix is definable and zero on incomparable bags. Indeed a color variable interacts only with its own subtree. The auxiliary positions are bounded in number per bag and can be ordered by tags. Consecutive copies of a locally ordered original bag are locally orderable.

By Lemma 2 we can test $b'_j=1$ simultaneously for every input vertex $b$ and output vertex $j$, with the same guessed predicates. This is precisely adjacency in $B'$. Arbitrary local choices which do not give a functional graph can be handled by symmetrizing the output and deleting loops. No correctness assumption is needed for such choices.

## Finishing the reduction

Rank-width and clique-width are bounded together. By the [vertex-minor grid theorem](https://arxiv.org/abs/1909.08113), for every $n$ some $H$ in the family has the circle graph with $n$ disjoint selectors and one probe chord for each selector pair as a vertex-minor. Deletions can be postponed to the end. The preceding construction interprets the whole locally equivalent graph, and a unary predicate restricts it to the desired vertex-minor. Select any subset of probe vertices as the intended edges. Two distinct selectors are adjacent in the final output if they share a selected probe neighbor. This realizes every nonempty finite simple graph, regardless of edges among the probes. Every other choice of parameters still gives a finite simple graph. Pulling back finite satisfiability proves undecidability by [Trakhtenbrot's theorem](https://arxiv.org/abs/2104.14445), as detailed in [the probe reduction](Rank.md). This proves Theorem 1.

The output argument uses the principle of [Courcelle and Oum](https://doi.org/10.1016/j.jctb.2006.04.003), while the ordered sets are in the spirit of [Blumensath and Courcelle](https://www.labri.fr/perso/courcell/Textes1/BC-Blumensath%282014%29.pdf). The distinction from a global definable order is real. Even an independent set of arbitrary size satisfies the two-level hypothesis by using an empty root and singleton children. With finitely many unary parameters two vertices in a sufficiently large independent set have the same colors and can be interchanged, precluding any definable linear order. The lemma counts default behaviors without distinguishing identical children.
