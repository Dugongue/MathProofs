# Localizing incomparable edges on a definable tree

The [ancestor theorem](../SeeseAncestorTrees/Trees.md) requires that incomparable bags be anticomplete. The following extension allows arbitrary edges between them under a rank condition that ignores all edges to ancestors. The remaining complexity can be localized to graphs on the children of a **single** node.

## Setting and statement

All structures are finite. MSO here has vertex-set quantification, finitely many unary parameters, no counting and no edge-set quantification. Fixed finite copying is allowed in transductions. The width of a graph means clique-width unless stated otherwise.

Let a class of simple graphs contain induced witnesses $G$ of unbounded width. On these witnesses suppose fixed MSO formulas with parameters give a partition into nonempty bags and a rooted tree on their representatives, one representative in each bag. Each union of bags on a root path admits a linear order by a fixed MSO formula with parameters selectable separately for that path. The tree and the witness may be selected using the ambient input. Path orders must be definable in the witness itself, allowing its named bag and tree relations and finitely many unary predicates.

Write $S_u$ for the union of bags in the subtree of $u$. Let $H$ be obtained from $G$ by keeping exactly the edges whose bags are incomparable. Assume a fixed bound $k$ on
$$
 \operatorname{rank}_{\mathbb F_2} H[S_u,V(G)\setminus S_u]
$$
at every node, where the same letter denotes the adjacency matrix. In particular the edges of $G$ from $S_u$ to strict ancestors are unrestricted.

Choose coherent ordered row bases for these matrices as described below. At each node $u$ form the following simple graph $L_u$.

* For each child $v$ put a marker and one port per active basis slot of $v$. Join the marker to precisely its own ports.
* Join ports of different children according to adjacency in $H$ of their basis vertices. There are no other edges.

**Theorem.** The original class MSO-transduces either all finite simple graphs or a family of the graphs $L_u$ of unbounded width. More precisely, if the local graphs have bounded width for some coherent choices throughout an unbounded-width witness family, then the first conclusion holds. Otherwise unbounded-width local graphs are available directly by a fixed transduction.

Consequently the first conclusion holds if every local graph admits an MSO order with fixed formulas and parameters, even if the parameters are chosen separately at each node. The same holds if the local graphs exclude a fixed complete bipartite subgraph, or are edge-stable with linear neighborhood counts. Indeed in the unbounded case apply the ancestor theorem with one ordered bag, or the respective sampling and stable adjacency theorems, to the local family and compose. No decidability assumption about a selected subfamily is used. These applications need only that the local family transduces every graph. Extra outputs can always be restricted to finite simple graphs by symmetrization and deletion of loops.

## Coherent bases and transport

We spell out the basis method of [Siebertz, Lemma 9.1 and Section 9.2](https://arxiv.org/abs/2611.36387). At the root the basis is empty. If a basis vertex of a parent lies in the subtree of a child, keep it in the same slot for that child. These inherited rows are independent on the exterior of the parent, hence independent on the larger exterior of the child. Complete to a basis using free slots among $1,\ldots,k$. Thus bases exist. They can be named by fixed unary predicates. Record active slots at each node, and for each active slot at a parent record on its destination child that the slot continues there, or mark its final vertex in the parent's own bag. For each slot this gives a unique downward path ending at the representative vertex of that row. Following marked child edges is MSO-definable by closure under those edges. The naming scheme works for all nodes simultaneously. This already gives the claimed transduction of individual $L_u$ by choosing $u$, taking tagged copies of its children and using the basis vertices to read the edges.

For $x\in S_u$ let $a_u(x)$ be its length-$k$ row of coordinates on the basis, padded with zeros. Store $a_u(x)$ at each vertex $x$ of the bag of $u$. At each nonroot $v$ with parent $u$, store a binary $k$ by $k$ matrix $M_v$ whose active rows are $a_u(r)$ for the corresponding representatives $r$ of $v$, with inactive rows zero. All this is finite unary advice. Restricting the basis expansion at $v$ to the exterior of $u$ gives
$$
 a_u(x)=a_v(x) M_v  \qquad(x\in S_v).
$$
Thus any single requested coordinate vector at an ancestor is computable by ordinary MSO. Guess one of the finitely many states at each point on the path, check the initial state and all successive matrix transitions. The finite transition table uses no counting.

For $x,y$ in incomparable bags let $u$ be their least common ancestor and let $v,w$ be its children leading to $x,y$ respectively. Write $B_{vw}$ for the matrix of edges between the two groups of ports in $L_u$, padded by zeros. Expansion first on the $v$ side and then on the $w$ side gives
$$
 G[x,y]=a_v(x)B_{vw}a_w(y)^\top .
$$
The two expansions are valid because each subtree lies outside the other. Thus only the edges between comparable bags, the labeled tree, and the local graphs are needed for recovery.

## Splicing expression trees

Suppose the local graphs have uniformly bounded width. By [Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387) they admit a fixed ordinary MSO transduction producing bounded-width expression trees with leaves corresponding to the input vertices via their origins. Keep unary tags on the leaves for markers and port numbers. The local graphs here can be realized all at once on disjoint domains of tagged copies of nonroot representatives, because each child has just one parent. The same finite list of parameters for the decomposer can therefore be pooled over those domains. Relativize every local formula to the children of its specified parent and their copies. This realizes all nonempty expression trees simultaneously in one transduction, with no iteration of formulas down the original tree. Empty child lists need no tree.

Make a new rooted tree of bags. Below each original bag $u$ place its local expression tree, one singleton bag per expression node, joining its root to $u$. Attach each former child $v$ below the unique leaf for its marker. Keep the original bags intact. The result is a tree since every original edge was replaced by descent through the expression tree of its parent to a distinct marker leaf. Ancestry on the original bags is unchanged.

Realize this structure as a finite simple graph $Q$ with the following edges and a fixed finite collection of unary labels.

1. Include the new tree edges between representatives, alternating depth modulo three so parent direction is readable. Join each nonrepresentative original vertex to its own bag representative for membership.
2. Keep the edges of $G$ between comparable bags, using a separate data copy of each original vertex inside its bag. Join each data copy to its own original vertex. The data copies alone carry these retained edges.
3. Within each expression tree, the marker leaf must identify the ports of its child. The expression itself encodes these incidences as the marker edges of $L_u$. Thus no extra edges are needed. Use finite tags for expression operations and for child roles if the syntax distinguishes them.

All vertex sorts, original representatives, the root, and all stored advice are marked by unary predicates. This list distinguishes data edges, copy links, membership links and tree edges by their endpoint sorts. In particular a tree edge has two representatives as ends, counting expression vertices as representatives. All choices, including depth residues, are available as monadic parameters on the finitely many copies. The resulting graph is transducible from the original input, and every graph edge lies in one bag or between comparable bags.

Conversely MSO recovers the original graph on the original vertices from this labeled graph. The original tree is obtained by skipping intermediate expression nodes between original representatives. The local expression trees are the components on the expression sort. Their evaluations are MSO-definable by tracking the two colors of any two leaves up the tree and whether an edge between them has been added, using a finite transition table for the expression syntax. Equivalently one may use the standard MSO evaluation of clique-width expressions. The leaf above a child is its marker, whose neighbors in this evaluation give its numbered ports. Thus the preceding transport calculation recovers all incomparable edges, and the data copies give the remaining edges.

By hypothesis the original part of a path in $Q$ is orderable using the recovered labeled witness. For singleton bags this is automatic. Insert data copies beside their originals and singleton expression bags in ancestry order, comparing distinct bags by ancestry. These orders still require only local choices of parameters. The definable tree and original witnesses may themselves have been selected using the ambient graph.

Finally $Q$ has unbounded clique-width even after forgetting its unary predicates. Otherwise the recovered $G$ would have bounded clique-width by MSO preservation for unary-colored inputs, as in [Siebertz, Lemma 2.1](https://arxiv.org/abs/2611.36387). The unary labels can be guessed back on $Q$. Apply the ancestor theorem to these graphs and compose with the construction of $Q$. This proves the result.

The rank bound and logical availability of the tree are hypotheses. The theorem does not assert that every class of unbounded width admits this organization.
