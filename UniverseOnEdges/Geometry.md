# Recovering labels and diagrams from adjacency

Use the [graph and notation](Universe.md) with vertex class $`B^2`$. In particular $`D`$ is the class of nonzero diagrams and $`D_0=D\cup\{0\}`$. We describe first-order definitions in the pure graph. Coordinate calculations prove what the definitions mean.

## Lines

**An edge is diagonal exactly when it has four pairwise nonadjacent common neighbors.** Translate an axial edge to $`(0,0),(a,0)`$. Its common neighbors on the horizontal line form a clique. A common neighbor $`(u,v)`$ off the line must satisfy both $`u\in\{0,v\}`$ and $`u\in\{a,a+v\}`$. Hence $`v=a`$ and there are at most two off the line. The vertical case is identical.

For a diagonal edge $`(0,0),(d,d)`$ choose five fresh labels $`z,z_1,\ldots,z_4`$ avoiding the vertices of $`d`$. Let $`q_i`$ be the diagram with the single edge $`\{z,z_i\}`$ on its endpoints. Both $`q_i`$ and $`d+q_i`$ belong to $`D`$, so $`(q_i,q_i)`$ are common neighbors. In $`q_i+q_j`$ for distinct indices the vertex $`z`$ cancels while both edges survive. These differences fail to be diagrams, proving pairwise nonadjacency.

This defines the axial relation. The line of an axial pair consists of both endpoints and all common axial neighbors. It is exactly a row or column, since a point off the line cannot share an axis with both endpoints. Equality of lines means equal point sets. Parallelism means equality or disjointness. Two nonparallel lines have a unique intersection. Thus lines can be quantified over by axial pairs. The two parallelism classes have no preferred ordering.

## Displacements without an origin

For parallel lines $`L,M`$ their displacement is the sum of their fixed coordinates, including zero when equal. Write a line pair as $`(L,M)`$. For two pairs $`(L,M)`$ and $`(P,Q)`$ in transverse directions call them mates if the two intersections $`L\cap P`$ and $`M\cap Q`$ are joined by a diagonal edge. By its definition this holds exactly when both displacements are the same member of $`D`$.

A pair is marked when it admits a mate. Marked pairs give all of $`D`$. Two marked pairs represent the same value exactly when they are mates or have a common mate. The latter alternative compares parallel pairs. Extend this test to pairs of zero displacement by line equality.

Every $`t=(S,F)\in B`$ is a sum of two elements of $`D_0`$. For $`U=S\cup\bigcup F`$ use
```math
t=(U,F)+(U\setminus S,\varnothing).
```
Consequently any two line pairs can be tested for equality of displacement. Split each by an intermediate parallel line so that both steps are marked or zero, and ask that corresponding steps have equal values. Equality follows by adding, and if the values agree use the same decomposition for both pairs, possible from any starting line in either direction.

This quotient of line pairs gives $`B`$. Its ternary addition relation is represented by three parallel lines $`L,M,N`$ with the three given values on $`(L,M),(M,N),(L,N)`$. Every proposed sum is realizable this way if correct. Zero and $`D`$ are defined above. For an actual graph edge the nonzero coordinate displacement is read by the lines through its endpoints in a direction where those lines differ. On a diagonal either choice gives the same answer. On an axial edge only one direction works.

## Connected diagrams and individual labels

Two elements $`d,e`$ of $`D`$ are called compatible if $`d+e\in D_0`$. At a shared vertex, cancellation of that vertex forces identical incident edge sets in the two diagrams. This condition at all shared vertices is sufficient as well, since only edges with surviving endpoints can then survive. Propagating the condition along finite paths shows that components of the two diagrams must be identical or disjoint across diagrams. Conversely this component condition implies compatibility. Isolated vertices count as components.

Let $`N(d)`$ be all diagrams in $`D`$ compatible with $`d`$, including $`d`$. Then
```math
N(e)\subseteq N(d)
\quad\Longleftrightarrow\quad
\text{every component of }d\text{ is a component of }e.
```
The reverse implication follows from the component condition. For the forward implication $`e`$ itself tests compatibility. If a component of $`d`$ is missing from $`e`$, it is disjoint from $`e`$. Take a vertex of that component and join it to a fresh vertex in a diagram consisting of this one edge. The new diagram is compatible with $`e`$ and incompatible with $`d`$, a contradiction.

This comparison is a partial order with the connected diagrams as minimal elements. Among connected diagrams, compatibility together with inequality is disjointness of vertex sets. Thus inclusion of vertex sets is defined by reverse inclusion of the families of disjoint connected diagrams. For the converse direction a one-vertex diagram in a difference witnesses failure. The minimal vertex sets for this preorder are singletons, each represented by exactly one diagram. These recover the labels themselves. A label occurs in $`d\in D`$ exactly when its singleton vertex set is included in the vertex set of some component of $`d`$. Zero has no labels. Edgeless diagrams, including zero, are those whose components are all singletons.

## Reading every entry

For $`t=(S,F)`$ the predicate $`x\in S`$ is exclusive membership in the two vertex sets of any decomposition $`t=d+e`$ with $`d,e\in D_0`$. This is independent of the decomposition. For distinct labels $`x,y`$ one has
```math
\{x,y\}\notin F
\quad\Longleftrightarrow\quad
t=d_1+d_2+d_3
```
for some diagrams in $`D_0`$ with $`x`$ absent from $`d_1`$, $`y`$ absent from $`d_2`$, and $`d_3`$ edgeless. Such a sum cannot contain the indicated edge. Conversely assign all edges avoiding $`x`$ to the first diagram and all remaining edges to the second. These remaining edges avoid $`y`$ by hypothesis. Use just the endpoints as vertex sets and correct their symmetric difference to $`S`$ with the edgeless third diagram.

We can now read all sets of labels as edgeless diagrams, and all graphs on them. The full support of $`t`$ is $`S\cup\bigcup F`$, also definable. Connectivity of arbitrary diagrams was used only to verify the comparison formula. The graph language never needs an unbounded path quantifier.

## Automorphisms

Translations, swapping axes and relabeling both coordinates by the same permutation of labels all preserve adjacency. Here permutations and their inverses are required to take sets to sets. These transformations generate every automorphism.

Indeed the interpretation induces a permutation of the recovered labels. The two entry tests force the induced action on every displacement to be precisely the simultaneous relabeling. Images of sets of labels and inverse images are sets, as seen from edgeless diagrams. After undoing this relabeling, an axis swap if needed and a translation, an automorphism fixes zero, preserves each parallelism class and acts trivially on displacements. The two lines through zero are then fixed. Each other line in either direction is determined by its displacement from the corresponding zero line. Hence every line and every intersection is fixed.

Finally, any specified bijection $`h:A\to C`$ between sets of labels extends to a permutation, including when $`A`$ and $`C`$ overlap. Use a fresh disjoint copy $`J`$ of $`A`$ via a bijection $`j`$. First swap $`a`$ with $`j(a)`$ for all $`a\in A`$, then swap $`j(a)`$ with $`h(a)`$ for all $`a\in A`$. Each family consists of disjoint swaps and each permutation fixes the remaining labels. The composite extends $`h`$ and is supported on a set.
