# A dichotomy for local-to-global realization

A finite cover is a nonempty family of subsets of a finite vertex set with union that set. Its members are called bags. A join tree is a tree on the bags in which the bags containing any fixed vertex form a connected subtree. Use a finite affine coordinate block at each vertex, allowing a point as a block. In bag $`E`$ impose a closed affine subscheme $`Y_E`$ of the product of its blocks. On a pair of bags require a common closed overlap scheme in the shared blocks such that both restrictions land there and both projections to it have sections. A global solution means a single assignment satisfying every bag, with the scheme structure given by the sum of the pulled-back ideals.

The join-tree criterion for local and global consistency of relations is classical. See [Beeri, Fagin, Maier and Yannakakis](https://cse.unl.edu/~choueiry/Documents/jacm83a.pdf). The result below specifies the entire possible obstruction scheme in the other case.

**Theorem 21.** Over an algebraically closed field of any characteristic the following are equivalent.

1. The cover has a join tree.
2. For every system as above the projection from the global scheme to each bag has a section.
3. For every such system with all bags and overlaps affine spaces and the overlap projections trivial affine bundles, nonempty bags imply a nonempty global scheme.

More strongly, for **every** cover without a join tree and **every** affine finite type scheme $`X\subseteq\mathbb A^b`$ defined by a polynomial column $`p`$ of length $`r\ge1`$, the following can be achieved.

* All bag and overlap schemes are affine spaces. Each restriction to an overlap is a product projection in polynomial coordinates.
* Each of a distinguished collection of vertices has block $`\mathbb A^b\times\mathbb A^r`$. At any of them the projection of the global scheme is an isomorphism onto $`X\times\mathbb A^r`$ as a closed subscheme of that block.
* Prescribe zero in the second coordinate of one distinguished vertex. The scheme of extendable first coordinates is exactly $`X`$, and extensions, when they exist, are unique over every commutative $`k`$-algebra.
* There is a list of distinct local equation types on this cover. After deleting any one type everywhere it occurs, every value at every distinguished vertex extends by a polynomial section.

All these tests, including the global one, can be realized as observations of a single family with maximal stacks and equivalent independent pencils.

### The positive case

Root a join tree at the desired bag. Start with its universal assignment. For each child apply a fixed section to the restriction from its parent. The running intersection condition ensures that any vertex already assigned and now encountered belongs to the parent overlap, so the assignments agree. This constructs a morphism to the global solution scheme whose projection is the identity. Indeed it works on arbitrary test rings, with no assumption of reducedness. For trivial affine overlap bundles the construction also gives a global product of the root and one affine factor per edge: a matching assignment is specified by the parent overlap value and the remaining free child coordinates. This proves the implications from (1) to (2) to (3).

### The two possible defects

Form the graph joining two vertices when they occur in a common bag. A cover without a join tree either has an induced cycle of length at least four in this graph or has a clique not contained in any bag. For completeness, suppose neither occurs. A graph with no such cycle has a vertex whose neighbors form a clique. Here is the induction proving the stronger assertion that a noncomplete such graph has two nonadjacent vertices of this kind. In a disconnected graph choose one in each of two components by induction. In a connected noncomplete graph take a minimal separator between nonadjacent vertices. Each separator vertex meets both separated endpoint components by minimality. Two nonadjacent separator vertices would have shortest joining paths with interior in each component, producing an induced cycle. Thus the separator is a clique. Apply induction to each endpoint component together with the separator. If complete take a vertex of the component, otherwise one of the two nonadjacent choices lies outside the separator. These choices have all their neighbors in the corresponding subgraphs and are nonadjacent. This proves the assertion.

For a vertex with clique neighborhood some bag contains it and all its neighbors. Every other bag containing it is a subset of that bag. Temporarily remove those smaller bags, erase the vertex from its remaining bag and apply induction to the remaining cover, which retains the two properties on the induced graph. Contained or duplicate bags can always be restored as leaves at their containing bag. Reinsert the vertex into its chosen bag before restoring the removed bags. The one-bag and empty-vertex cases are immediate. This constructs a join tree and proves the defect assertion.

### Encoding on a chordless cycle

Use only the cycle vertices, taking point blocks elsewhere. Give each active vertex variables $`(x_i,y_i)\in\mathbb A^b\times\mathbb A^r`$. Within each bag identify all its active $`x_i`$. A bag meets the cycle in at most two consecutive vertices. For each consecutive pair in cyclic order impose
```math
 y_{i+1}-y_i=0
```
except on the closing pair, where $`y_1-y_m=p(x_m)`$ for a cycle of length $`m`$. Each pair occurs in at least one bag and its rule is repeated whenever it occurs. Overlaps with at most one active vertex are unrestricted there, and overlaps with a whole pair retain that same graph. Projections are trivial affine bundles, since either endpoint determines the other by polynomial translation.

Globally all $`x_i`$ coincide, all $`y_i`$ coincide, and the remaining equation is exactly $`p(x)=0`$. This substitution is by unit elimination, hence scheme-theoretic. Dropping any pair rule leaves a path, for which propagation from any vertex gives a polynomial section.

### Encoding on a missing clique

Take an inclusion-minimal clique not contained in a bag, with vertices $`1,\ldots,m`$. We have $`m\ge3`$. Every facet, the set omitting just one vertex, occurs inside some bag. No bag sees them all. Use the same blocks, identify the active $`x_i`$ within each bag and ignore other vertices.

Choose an $`m`$ by $`m`$ matrix $`A=(a_{ij})`$ with zero diagonal, nonzero off-diagonal entries, row sums zero, and any $`m-1`$ rows independent. To see existence work in the product of the row spaces given by the two linear conditions. The off-diagonal nonvanishing conditions are nonempty opens. For independence after removing row $`l`$, let $`\sigma`$ be a fixed-point-free permutation of the other indices. The rows $`e_{\sigma(i)}-e_l`$ for $`i\ne l`$ witness that open condition. The product of the row spaces is irreducible over the infinite field, so the finite intersection is nonempty. The right kernel is the constant line, and the unique row dependence up to scalar has every coefficient nonzero.

In bags containing the facet omitting $`i`$ impose, for the common $`x`$ there,
```math
 \sum_{j\ne i} a_{ij}y_j=
 \begin{cases}
  p(x) & i=1,\\
 0 & i\ne1.
 \end{cases}
```
Every other bag imposes just the common-$`x`$ condition. A projection from a facet to any proper subset of its active vertices permits solving for a missing $`y_j`$ with unit coefficient, leaving the others free. If no active vertex remains the overlap is a point. Overlaps containing the same whole facet have identical equations. This checks every pair and proves the trivial-bundle assertion.

Globally the equations from $`i\ne1`$ force the $`y_j`$ to be constant since those rows are independent and kill the constants. The first row gives $`p(x)=0`$. Conversely these conditions suffice. Taking any one vertex as coordinates gives precisely the asserted isomorphism. If any row rule is removed the remaining $`m-1`$ rows give a surjection with constant kernel, so fixing any one $`y_j`$ yields an invertible linear system for the others. All these inverses are over $`k`$, so the description works over all $`k`$-algebras. This completes both defect constructions. Taking $`p=1`$ disproves (3) in the negative case.

### One observed family for the gluing problem

Use [Lemma 7](Coordinates.md) with a block per active vertex and a fixed selector per local rule, so each equation is imposed exactly when its participating variables and selector are present. Use separate selectors for equality of first coordinates, the displayed row or pair rules, and any desired pinning equation. Observing the corresponding subsets gives the bag sections, overlap sections, global section and the partial tests obtained by deleting rule types. In particular the obstruction is realized while even the ranks of all observation stacks are fixed. The affine-space assertion concerns the local solution charts before the optional pin at the distinguished vertex.

### A fixed diagram and actual global witnesses

For any finite diagram of affine schemes let $`L`$ be its limit. An observation $`X_p`$ is exactly the image of global witnesses on **all** test algebras if and only if $`L\to X_p`$ has a section. Necessity uses the universal input over the coordinate algebra of $`X_p`$, and sufficiency uses its section. This gives a separate exact test for the stronger demand that locally presented solutions actually extend. Even when a diagram admits the literal realization of [Theorem 8](Diagrams.md), global extendability requires this additional condition.
