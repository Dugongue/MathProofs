# Five variables and the universe in a triangle-free graph

**Theorem (ZF).** One parameter-free definable simple undirected class graph $`G`$ has all the following properties.

* It is a Cayley graph of an elementary abelian group of exponent two. It is vertex-transitive, triangle-free and of diameter two.
* Every unordered edge represents a set. Two parameter-free first-order formulas on pairs of edges give equality and membership, with quotient isomorphic to $`(V,\in)`$. Equality is exactly automorphism equivalence. Every vertex is incident with a representative of every set.
* Its four-variable first-order theory admits effective elimination to equality and adjacency tests. Its **five-variable** theory and full first-order truth in $`(V,\in)`$ have effective sentence translations in both directions.
* Its chromatic number is four. It realizes every triangle-free extension by one vertex of any configuration of at most three vertices. Every set-sized bipartite graph with specified parts occurs as an induced subgraph.

Variable counts allow rebinding and use ordinary first-order logic with equality, without counting quantifiers. The five-variable bound concerns sentences. The global formulas for equality and membership of arbitrary edge representatives are given separately, without that bound.

A proper class is necessary for the actual universe. The image of a set of finite tuples under a definable map would be a set by Replacement. Statements about classes in ZF use definable classes, with set parameters allowed in the witnessing automorphisms. The interpretation itself takes no parameters. One may also use a class theory with replacement for class functions. Truth translations are schemes on formulas, with no internal truth predicate claimed.

## Construction and proof map

Start with labels $`X`$ and a simple graph $`R`$ on them. The specific choice, given in [the variable argument](Variables.md), codes finite trees over points, sets of points and binary relations by ordinary undirected incidence. The supply of points is the class of all sets used only as distinct labels. The choice has the following property. Outside every set of labels one can find arbitrarily many new labels joined in $`R`$ to all the old ones and to each other. In fact copies of any given set of indices can be made this way.

Let $`B`$ consist of all pairs $`(S,F)`$ with $`S`$ a set of labels and $`F`$ a set of edges of $`R`$. Addition is symmetric difference in both positions. Let $`D_0`$ consist of the **diagrams**, those pairs with both endpoints of each edge in $`S`$, and put $`D=D_0\setminus\{0\}`$. Write $`A=B^4`$. Define the symmetric reflexive zero-one matrix $`M`$ on $`A`$ by
```math
M(x,y)=1\quad\Longleftrightarrow\quad
x+y\text{ has at most one nonzero coordinate, or }x+y=(d,d,d,d)\text{ for }d\in D_0.
```
The vertices of $`G`$ are triples $`(x,s,i)`$ with $`x\in A`$ and two bits $`s,i`$. Call $`s`$ the side. On a side match the two bits at each index $`x`$. Across different sides join $`(x,s,i)`$ to $`(y,1-s,j)`$ exactly when
```math
i+j=M(x,y)\pmod 2.
```
Only adjacency is retained. This uses the matching construction of Michael Albert, in the matrix formulation discussed by [Even-Zohar and Linial, Section 3](https://arxiv.org/abs/1306.5637), up to a bit convention. We prove the required properties directly.

1. [Recovering the matrix](Switching.md) defines the index quotient and $`M`$ from adjacency with five variables. Four coordinate directions supply witnesses that distinguish the two sides of a cut without counting large finite sets.
2. [Reading diagrams](Diagrams.md) recovers $`R`$ with four variables over one temporary index. It also recovers $`R`$ globally by comparing displacements, and determines the symmetries.
3. [The variable argument](Variables.md) specifies $`R`$, interprets sets, and proves the sharp sentence threshold. The temporary index in the sentence translation is existentially bound.
4. [All edge orbits](Orbits.md) gives the parameter-free quotient on every edge. It permits comparison of representatives at unrelated vertices.
5. [Bounded supports](Bounded.md) gives set-sized versions with the same four-variable theory. Their five-variable theories reach from arithmetic through transfinite rank segments.

## Basic graph properties

Translation in $`A\times\mathbb F_2^2`$ preserves the rule, proving the Cayley assertion. A triangle would use an internal matching edge, whose endpoints have no common neighbor. Two opposite-side nonneighbors have exactly two common neighbors, their respective mates. Indeed any common neighbor must share a side with one of the two.

For an index $`x`$ put $`N(x)=\{z:M(x,z)=1\}`$. This is a union of four full coordinate lines through $`x`$ and part of the diagonal line through it. Distinct lines with these directions meet in at most one point. Given at most three other distinct indices, at least one coordinate line through $`x`$ contains none of them. That line, except for finitely many points, lies in $`N(x)`$ and avoids all their neighborhoods. There are also arbitrarily many indices avoiding any given finite union of these neighborhoods. For example use a line of direction $`(t,t,0,0)`$ with $`t`$ varying, which meets each listed line at most once.

Consequently for two same-side vertices at different indices there are arbitrarily many common neighbors. If their bits coincide use an index outside both neighborhoods. If their bits differ use an index belonging to just the first. Thus the diameter is two and adding any missing edge creates a triangle.

## Extension by one vertex

A subset of at most three given vertices can be prescribed as the neighbors of a new vertex precisely when that subset is independent. Here is the sufficiency argument.

If the desired neighbors lie on a single side, put the new vertex on the opposite side. The desired neighbors and nonneighbors on the first side prescribe, at their respective indices, entries of a row of $`M`$ up to simultaneous complementation by the new bit. If a matched pair occurs among the specified vertices and exactly one is desired, the two requirements agree. For at most three distinct indices every pattern up to complement is either constant or a singleton against the others. The preceding line argument realizes it outside any finite set, so same-side unwanted adjacencies with the new vertex can be avoided.

There is one exception to this placement rule. If a whole matched pair is unwanted, at most one other vertex is specified. If that vertex is desired and on the side of the unwanted pair, use its mate. If it is desired on the opposite side, take a fresh pair on the side of the unwanted pair and the bit adjacent to it. If no vertex is desired, use a fresh pair on the side containing at least as many specified vertices as the other and choose a bit avoiding the at most one opposite vertex.

If desired neighbors lie on both sides, take a desired opposite-side pair. They are nonadjacent. With a third desired vertex, two are on one side, and the mate of the lone vertex works. With a third unwanted vertex, at least one of the two common neighbors works. Indeed the two mates have exactly the original pair as common neighbors. If the unwanted vertex itself is one mate, use the other, since the mates are nonadjacent. This proves the extension assertion.

It fails at four. Take an opposite-side nonedge, demand adjacency to both endpoints and nonadjacency to their two mates. There is no new witness.

## Chromatic number and induced graphs

Two disjoint two-color palettes suffice. Under a proposed three-coloring choose four different indices on one side. Two matched pairs must use the same two colors. Order their endpoints by those colors. Each opposite pair uses at least one color from this common palette. Avoiding a monochromatic edge forces the two cross matchings to that pair to be identical in the reordered coordinates. Hence the original two matrix rows are equal or complementary, impossible by the line argument. This uses only finitely many witnesses, since one can select opposite indices for agreement and disagreement for each of the six row comparisons in advance.

In fact every set-sized simple graph $`H`$ occurs on distinct indices under the off-diagonal relation of $`M`$. For each missing unordered edge $`\{u,v\}`$ choose a fresh center label and two private leaves indexed by its two endpoints. Use a fresh clique of labels in $`R`$ for all these roles and one extra individual label per vertex. In diagram $`d_u`$ include its individual label as an isolate and, for each missing pair involving $`u`$, the single edge from that center to the leaf indexed by $`u`$, with both endpoints. This is a uniform tagged construction, with no choice of order on a pair. For distinct $`u,v`$ the sum $`d_u+d_v`$ is a diagram precisely when $`u,v`$ are adjacent. A shared center would cancel while its edges survive. Otherwise the supports are disjoint. Use indices $`(d_u,d_u,d_u,d_u)`$. In particular take a bipartite graph as $`H`$ and put its parts on opposite sides with bits zero and one respectively. There are no internal edges and the cross relation is the required one.
