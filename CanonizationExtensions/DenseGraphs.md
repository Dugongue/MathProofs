[Proof guide](README.md)

# Canonization after hidden flips and low-rank changes

Let $`G`$ and $`H`$ be simple undirected graphs on the same vertex set $`V`$. Say that $`G`$ is a $`k`$-flip of $`H`$ if there are a map $`c:V\to[k]`$ and a symmetric binary matrix $`B`$ of order $`k`$ such that, for distinct vertices,

```math
A_G(v,w)=A_H(v,w)\oplus B_{c(v),c(w)}.
```


Here $`\oplus`$ is addition modulo two. A diagonal one of $`B`$ complements all distinct pairs in that part. The graph $`G`$ may have ordered vertex colors.

## Theorem 1. Hidden flips

There is a single deterministic algorithm producing a canonical labeled copy of $`G`$ and the coset of all labelings to that copy. Whenever $`G`$ is a $`k`$-flip of some graph $`H`$ excluding a subdivision of $`K_h`$, with $`k\ge 1`$ and $`h\ge 3`$, its running time is

```math
2^{O(\log^2(k+h+2))}(n+2)^{O(1)},\qquad n=|V|.
```


Color names can be read and restored with additional polynomial overhead. Only $`G`$ is given. The algorithm uses no witness, bound on the parameters, or ordering of hidden parts. Its output is the same for every witness. The time bound applies in particular to the best choice of $`k+h`$.

The input may have arbitrarily large cliques even for $`k=1`$ and $`h=3`$. For instances with $`k+h\le 2^{O(\sqrt{\log(n+2)})}`$ the bound is polynomial.

**Relation to earlier results.** Gajarský and Král [proved sparse recovery for hidden patterns on degenerate graphs](https://arxiv.org/pdf/1709.09985v3) in Theorem 4, with an exceptional set bounded independently of $`n`$. Their Proposition 2 also recalls the representation of simple first-order interpretations of bounded-degree graphs by flips of graphs of bounded degree. We need recovery that commutes with every isomorphism, together with an encoding of all information used to reverse the correction. The following reduction allows a logarithmic factor in the number of exceptional vertices. This factor fits the [graph canonization bound](../SharpGraphCanonization/README.md) with its [supplementary details](../SharpGraphCanonization/Audit.md).

## Lemma 2. Invariant correction

Suppose $`G`$ is a $`k`$-flip of a $`D`$-degenerate graph $`H`$. Write $`L=\max(1,k,D)`$. In polynomial time from $`G`$ alone one can construct a vertex-colored graph $`W`$ with $`O((n+2)^2)`$ vertices containing a distinguished copy of the vertex set $`V`$, with the following properties.

1. Isomorphisms of input graphs extend uniquely to isomorphisms of the constructed graphs. Every isomorphism of constructed graphs restricts to an input isomorphism.
2. After deleting $`O(L^3\log(n+2))`$ vertices from $`W`$, the remaining graph is an induced subgraph of $`H`$ with possible additional leaves and isolated vertices, ignoring colors.

Both properties hold simultaneously for every such representation, with the deleted vertices in the second property allowed to depend on it.

### The invariant layers

The empty graph is immediate. Try common budgets $`s=1,2,4,8,\ldots`$ for the number of parts and the degeneracy. In each attempt start with $`R=V`$. At a nonempty remainder of size $`m`$ use Hamming distance $`\Delta_R`$ between adjacency rows of $`G[R]`$, with the diagonal entries set to zero. A vertex qualifies if at least $`m/(4s)`$ rows, counting its own, lie at distance at most $`10s`$ from it. If fewer than $`m/4`$ vertices qualify, abandon this budget and restart with the next. Otherwise join two distinct qualifying vertices when their distance is at most $`20s`$. Take the connected components of this auxiliary graph as the groups of the current layer. Remove the whole layer from $`R`$ and repeat. Keep the first attempt reaching the empty remainder.

For $`s\ge L`$ the induced graph $`H[R]`$ has at most $`Dm`$ edges, by successively removing a vertex of degree at most $`D`$. At least $`m/2`$ vertices have degree at most $`4D`$ in $`H[R]`$. Within a single part any two such vertices have distance at most $`8D+2`$, allowing one diagonal discrepancy in each row. At most $`m/4`$ of these vertices are in parts with fewer than $`m/(4s)`$ such vertices. Thus the test succeeds at every remainder. In particular the chosen $`s`$ satisfies $`s\le 2L`$. The process terminates on every graph since the one-part zero mask always works with $`H=G`$. All tests use only invariant data. There are $`O(\log(n+2))`$ attempts and at most $`O(\log(n+2))`$ layers in each, including failed attempts.

In any successful layer a family of qualifying vertices at mutual distances greater than $`20s`$ has size at most $`4s`$. Their radius-$`10s`$ balls in the full remainder are disjoint. Taking one representative per component gives at most $`4s`$ groups. Taking every other vertex of a shortest path in a component gives at most $`4s`$ such vertices, since a shortcut would contradict shortestness. Hence the Hamming diameter of each group is at most $`160s^2`$ by the triangle inequality. These bounds hold even when $`s<L`$.

### Prediction and reversible encoding

For each group $`C`$ in the layer formed on $`R`$, define

```math
f_C(w)=\mathbf 1\{2|N_G(w)\cap C|>|C|\}\quad(w\in R)
```


and put $`f_C(w)=0`$ outside $`R`$. Write $`C(v)`$ for the unique group containing $`v`$. For distinct $`v,w`$ define a symmetric bit $`P(v,w)`$ by the following rule.

- If $`v`$ was removed earlier, use $`f_{C(v)}(w)`$.
- If $`w`$ was removed earlier, use $`f_{C(w)}(v)`$.
- If they were removed together, use the conjunction of the two bits.

The graph on the original vertices of $`W`$ has adjacency $`A_G\oplus P`$ off the diagonal. Tag these vertices by their original role and color. Add one vertex for every group $`C`$, colored by its role and the layer number. For every pair consisting of a group $`C`$ and an original vertex $`w`$, record the two bits

```math
\big(\mathbf 1\{w\in C\}, f_C(w)\big).
```


Represent $`00`$ by absence. For each other value insert a single vertex colored by its role and the bit pair, adjacent precisely to $`C`$ and $`w`$. There are no further edges. At most $`n`$ groups occur since they are disjoint and nonempty, which proves the size bound.

The colors recover the roles, the incidences recover both bits, and membership recovers the removal layer of every original vertex. Thus $`P`$ is recoverable and undoing the toggle recovers $`G`$. Conversely every input isomorphism preserves the first successful attempt, all groups and their layers, and all votes. Its extension is forced on groups by membership and on new incidence vertices by their endpoints. This proves the first assertion.

### Error bound for an arbitrary successful budget

Put $`M=\max(L,s)\le 2L`$. For every set $`T`$ of at least $`32M`$ vertices, at most $`32M`$ vertices have more than $`|T|/8`$ neighbors in $`T`$ in $`H`$. Indeed if $`X`$ is the nonempty set of these vertices, then

```math
|X||T|/8 < 2|E(H[X\cup T])| \le 2M(|X|+|T|).
```


The first inequality allows both endpoints of one edge to be counted. Moving the term $`2M|X|`$ to the left proves the assertion.

Fix one layer on $`R`$ and put $`a=1024M^2`$. Call a hidden part restricted to $`R`$ large if its size is at least $`a`$. Use the same threshold for the groups of this layer. Mark as exceptional the following vertices in $`R`$.

1. Mark all vertices of small restricted parts and of small groups in this layer.
2. Mark every vertex with more than $`|T|/8`$ neighbors in $`H`$ in some large restricted part $`T`$. Denote this second set by $`X_R`$.
3. Mark every vertex with more than $`|C|/8`$ neighbors in $`H`$ in some large group $`C`$ of this layer.

There are at most $`(k+4s)(a+32M)`$ marks per layer, and $`|X_R|\le 32kM`$. This marking is only for the proof.

Fix a group $`C`$ and a large restricted part $`T`$ belonging to hidden class $`i`$. Every $`u\in C\setminus X_R`$ has adjacency row on $`T`$ disagreeing with the constant bit $`B_{c(u),i}`$ at at most $`|T|/8+1`$ positions, including the possible diagonal error. If two such constants differed, the two rows would have distance at least

```math
3|T|/4-2>160M^2,
```


contrary to the diameter bound. Thus the bit is common to all members of $`C\setminus X_R`$, including any in small hidden parts. This last inclusion matters because these members still vote.

Let $`v,w`$ be two distinct vertices outside the union of all marks, with $`v`$ removed in this layer and $`w\in R`$. Then $`C=C(v)`$ and the restricted part of $`w`$ are both large. Among the votes for $`f_C(w)`$ at most

```math
32kM+|C|/8+1<|C|/2
```


can disagree with $`B_{c(v),c(w)}`$. The first term accounts for $`X_R`$, the second for hidden edges incident with $`w`$, and the last for a possible diagonal vote. Consequently the strict majority predicts the true bit. For simultaneous removal the reversed vote is also correct by symmetry. Applying this at the earlier removal of every unmarked pair proves that the corrected graph on unmarked vertices equals $`H`$ there.

Delete all marked original vertices and every group vertex. Each incidence vertex then has degree at most one. The total number deleted is $`O(M^3\log(n+2))`$, proving Lemma 2. No lower bound on the successful $`s`$ relative to the hidden parameters was used in this argument.

## Proof of Theorem 1

By the topological clique extremal bound as stated in [Neuen, Theorem 2.1](https://arxiv.org/abs/2011.14730v3), every subgraph of $`H`$ has average degree $`O(h^2)`$ when nonempty. Thus $`D=O(h^2)`$ suffices in Lemma 2.

If deleting $`q`$ vertices from a graph leaves no subdivision of $`K_h`$, the full graph excludes a subdivision of $`K_{h+q}`$. Indeed deletion of a branch vertex from a clique subdivision costs just that branch and its incident paths. Deletion inside a path costs at most one of its endpoint branches and its incident paths. A vertex outside the subdivision costs nothing. Iterate this argument. Further, leaves and isolated vertices cannot lie on any subdivision of $`K_h`$ for $`h\ge 3`$. Lemma 2 therefore gives an excluded order for $`W`$ of

```math
h'=h+O(L^3\log(n+2)).
```


Use the uniform parameter search of [Lemma 7.16](../FixedParameterCanonization/Graphs.md#lem-core-search) on the entire colored graph $`W`$. Explicitly, for $`b=2,4,8,\ldots`$ and splitting threshold $`t=b^5`$, perform the [piece and core construction](../FixedParameterCanonization/Graphs.md#def-core-rule) on all components. Reject an attempt at any missing required expansion class, empty final core, child boundary larger than $`b`$, or child failing strict size decrease. Use the first value succeeding on every piece. The tests and selected value are invariant and the search is polynomial. That lemma guarantees $`b=O(h')`$. Success at a smaller value supplies all the checked hypotheses of the graph algorithm, irrespective of whether the corresponding exclusion holds. Neither this search nor the earlier budget search compares running times of differently labeled inputs.

The [graph theorem](../SharpGraphCanonization/README.md) now costs $`2^{O(\log^2(b+2))}(n+2)^{O(1)}`$. Indeed the splitting degree $`b^5`$ changes only the absolute constant in the exponent. Since

```math
\log^2(b+2)=O\big(\log^2(k+h+2)+\log^2\log(n+4)\big),
```


the extra factor is polynomial in $`n+2`$.

In the resulting canonical copy of $`W`$ take the original vertices in increasing label order and decode their graph, numbering them consecutively. Restrict one labeling to those positions and restrict the generators of the input automorphism group of $`W`$ to the originals. Lemma 2 identifies that restricted group exactly with $`\operatorname{Aut}(G)`$. Its compositions with the chosen labeling are precisely all labelings to the decoded copy. This proves the theorem.

## Corollary 3. Low rank over any field, with free diagonal

Suppose the off-diagonal entries of $`A_G-A_H`$ over some field admit a completion of rank at most $`r`$, where $`H`$ excludes a subdivision of $`K_h`$. Neither the field, the completion nor $`H`$ need be given. The same output is available in time

```math
2^{O(r^2+\log^2(h+2))}(n+2)^{O(1)}.
```


**Proof.** In a completion of rank $`j\le r`$ choose $`j`$ basis columns. Outside the $`j`$ corresponding row indices their entries lie in $`\{0,1,-1\}`$. The entries in these columns determine the entire row since every column is their linear combination. Hence there are at most $`3^j+j`$ row types, allowing arbitrary diagonal entries on the exceptional indices. In characteristic two the bound is $`2^j+j`$. The completion is symmetric because its off-diagonal data are symmetric. Its nonzero indicator is constant on pairs of row types, by row equality and symmetry. On distinct vertices this indicator records precisely the toggled edges. Theorem 1 with $`k\le 3^r+r`$ proves the bound.

## Further consequences

**Local complementations and deletions.** Starting with any graph excluding a subdivision of $`K_h`$, perform at most $`p`$ local complementations and arbitrarily many vertex deletions in any order. Each complementation toggles the pairs of distinct vertices in the current neighborhood of its center. Restrict these sets to the surviving vertices. The surviving adjacency differs from the original induced graph by their toggles. The sum over the binary field of the $`p`$ outer products of the respective indicator columns with themselves has rank at most $`p`$ and the required off-diagonal entries. Corollary 3 gives $`2^{O(p^2+\log^2(h+2))}(n+2)^{O(1)}`$ time in the size of the final graph, even when the centers have disappeared. The same conclusion holds for arbitrary induced-subgraph complementations. For toggles between two disjoint sets use the two transposed outer products, at cost at most two in rank per operation.

**Arbitrary changes at a few vertices.** If edges incident with a set of at most $`z`$ vertices are also changed arbitrarily, retain the old flip on all vertices and absorb these changes into the hidden graph. Off this set the hidden graph is unchanged, so the deletion argument above replaces $`h`$ by $`h+z`$. For the rank version one may first pass to the flip representation and then apply this argument. The dependence on $`z`$ is through $`\log^2(h+z+2)`$.

**Interpretations of bounded-degree graphs.** By [Gajarský and Král, Proposition 2](https://arxiv.org/pdf/1709.09985v3), for each fixed simple first-order graph interpretation and degree bound the outputs admit a fixed number of parts over hidden graphs of fixed maximum degree $`d'`$. Such a hidden graph excludes a subdivision of $`K_{d'+2}`$ by branch degrees, increasing the order to at least three if needed. Thus the single algorithm above is polynomial on every such class. The explicit quantitative bound is in the number of parts and the degree of the representing graph. No quantitative translation from formula length is needed.

## Theorem 4. Independent changes on pairs of named color classes

A different reduction allows an unbounded number of named color classes and a different hidden pattern for each ordered pair of classes. Here we use the [extension to records with small position orbits](Records.md), assertion 3.

Suppose that for every ordered pair $`A,B`$ of nonempty color classes, including $`A=B`$, the rows of $`A_G[A,B]`$ are covered by at most $`k`$ Hamming balls of radius $`e`$. The centers need not be rows. Covers for different ordered pairs need not agree. A single deterministic algorithm computes a canonical labeled copy and the full labeling coset in time

```math
2^{O(\log^2(k+e+2))}(n+2)^{O(1)}.
```


Only the colored graph is given. There is no bound on the total number of classes or on the number of different profiles across all classes.

**Applications.** The theorem includes [color valence](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf) at most $`d`$ by using the two constant strings and $`e=d+1`$ to allow diagonal conventions. More generally, start with a graph having at most $`d`$ neighbors per vertex in each individual color class. For each unordered class pair independently refine each side into at most $`k`$ parts and toggle arbitrary cells, symmetrically on a class paired with itself. The cover hypothesis holds with $`e=d+1`$ using the ideal toggle rows. For a change of rank at most $`r`$ on each rectangular block over any field, with free diagonal on square blocks, the basis-column argument of Corollary 3 gives $`k\le 3^r+r`$ and again $`e=d+1`$. Different blocks may even use different fields.

If additional classes of size at most $`d`$ have completely unrestricted edges, the hypothesis still holds on pairs involving those classes with radius $`d`$ and at most $`\max(1,d)`$ centers. For a small target use the all-zero center and for a small source take all its rows. This gives the same time bound with parameter $`d`$ for [Schweitzer's generalized color valence](https://arxiv.org/abs/1411.1977).

### Unordered partitions

For a nonempty input try $`s=1,2,4,\ldots`$. For every ordered pair $`A,B`$ make a graph on $`A`$ joining distinct rows at Hamming distance at most $`2s`$ on $`B`$. Accept the first $`s`$ for which each graph has at most $`s`$ connected components and each component has Hamming diameter at most $`r_0=4s^2`$ on its target. For $`s\ge\max(1,k,e)`$ any rows in a common covering ball are joined. Every other vertex on a shortest path lies in a different covering ball, since two in the same ball would give a shortcut. Thus both tests succeed and the chosen $`s`$ is at most $`2\max(1,k,e)`$. This invariant search takes polynomial time even without any parameter promise, since $`s\ge n`$ suffices.

For each pair $`A,B`$ call its components groups for this ordered pair. Do not assign them an arbitrary order. For an unordered class pair use groups for $`A,B`$ on the row side and groups for $`B,A`$ on the column side. Thus each rectangular cell $`C\times D`$ has row diameter and column diameter at most $`r_0`$, computed on the cell. For $`A=B`$ the two partitions coincide. Call a group small if it has at most $`4r_0`$ vertices.

### Correction on large cells

For a cell with both groups large, toggle every entry if its density of ones is greater than one half. Count the diagonal as zero before the test, temporarily retaining it even after the toggle. The remaining density is at most one half. The column sums differ by at most $`r_0`$, hence every column contains at most

```math
|C|/2+r_0\le 3|C|/4
```


ones. Compare a fixed row with a uniform random row. Each one in the fixed row contributes at least $`1/4`$ to the expected Hamming distance, which is at most $`r_0`$. Thus the fixed row contains at most $`4r_0`$ ones. Transposition gives the same bound on each column. This argument also handles cells with very unequal side lengths.

Use these corrected edges in a simple graph $`Y`$ on the original vertices, dropping loops and putting no edges on cells with a small side. The construction is symmetric. Each vertex has at most $`4sr_0`$ neighbors in any one original color class in $`Y`$, since that target is partitioned into at most $`s`$ groups for the relevant source.

### A common boundary

Represent the remaining information by a set $`U`$ of auxiliary vertices. All their colors are disjoint from original colors and include their role and ordered pair $`A,B`$.

- For every group for $`A,B`$ put in a marker, whose color also records whether the group is small. Join it to exactly the original vertices of its group.
- For every $`v`$ in a small group for $`A,B`$ put in two auxiliary vertices of different roles, matched by an edge inside $`U`$. Join the first to $`v`$ alone among original vertices and the second to precisely $`N_G(v)\cap B`$ among original vertices.
- For each toggled large cell record its toggle by an edge between its two markers. When both markers are the same, store the toggle as a bit in the marker color.

The original vertices induce $`Y`$. Each color class of $`U`$ has size at most $`t=\max(2,4sr_0)`$, even when $`U`$ is large. The entire encoding has polynomial size. On a large cell the two appropriate membership markers and the toggle recover the original adjacency. On a cell with a small side the matched pair for an endpoint on that side gives the original adjacency directly. Two available answers agree by construction. In particular every isomorphism of encodings restricts to one of original graphs. Every input isomorphism extends uniquely, since groups are invariant as a family for each ordered pair, and the matched pairs are determined by their first incidences and ordered class names.

### Canonization with the same boundary across all pieces

First canonize the graph on $`U`$ under the product of symmetric groups on its color classes by the [string theorem](../SharpGraphCanonization/README.md) on ordered pairs. Use consecutive intervals for colors and any initial numbering within them. This gives a numbered boundary with the full group of remaining changes of numbering in $`\widehat\Gamma_t`$. The empty input is handled separately by the trivial labeling.

For each connected component $`Z`$ of $`Y`$ use one piece on $`Z\cup U`$ with all of $`U`$ marked as boundary, even when some boundary vertices have no neighbor in $`Z`$. Canonize this colored piece allowing all its boundary vertices to move within their colors. To do so try one root in $`Z`$ at a time. Starting with this singleton, refinement with splitting threshold $`t`$ makes every boundary vertex a singleton because each boundary color has size at most $`t`$. From any singleton inside $`Z`$ its neighbors in any unresolved original color class are separated by refinement and are at most $`t`$ in number. Splitting such classes propagates along paths throughout $`Z`$. Thus the closure is full. Use [Lemma 7.11](../FixedParameterCanonization/Graphs.md#lem-core-refine) and impose actual adjacency and colors by the string theorem. Take the least unrooted output over the trials and combine all winning families as in [the proof of Theorem 7.9](../FixedParameterCanonization/Graphs.md#thm-graph). This gives a canonical piece and all maps to it in $`2^{O(\log^2(t+2))}(n+2)^{O(1)}`$ time, since the encoded size is polynomial.

Use the actual canonical piece as type. In its label order list the boundary positions. The possible maps from these positions onto the numbered $`U`$ are one record, obtained by restricting the inverse piece labelings. Its position group is induced by the automorphism group of the canonical piece. Every orbit of this group has size at most $`t`$ since the boundary colors are preserved. This holds without assuming independent action on the different orbits.

Canonize the multiset of these records under the remaining group of the numbered $`U`$ by [the small-orbit record theorem](Records.md), assertion 3 with $`a=d=t`$. The cost is $`2^{O(\log^2(t+2))}(n+2)^{O(1)}`$ including all correlations across colors. No bound on the total length $`|U|`$ is used here. Realize the canonical records in sorted order by gluing their piece copies on the canonical $`U`$ using the least injection in each record. Such an injection can be found by successive point stabilizers. Equivalent injections give isomorphic gluings via a piece automorphism. Matching each original piece to its chosen record and lifting its boundary map through the stored piece coset yields a labeling.

For completeness, the image of the automorphism group on $`U`$ is the returned record stabilizer within the boundary group. Every such boundary move matches pieces with compatible records. Equality of the records gives the required piece maps by their definition, and these glue since distinct interiors have no mutual edges. Lift generators using these matches. The pointwise kernel on $`U`$ is generated by the independent pointwise boundary kernels of the pieces and exchanges of pieces with identical records through boundary-fixing maps. Indeed one can cancel the permutation of identical pieces by these exchanges and then act separately inside each piece. All lifts are restrictions and preimages in the stored permutation groups. This gives the full group. Restrict to original vertices and decode as in Theorem 1. As $`t=O(s^3)`$, the asserted time follows.

## Corollary 5. Substitution at arbitrary depth

The time bound of Theorem 1 also holds for graphs formed by arbitrary iterated substitution with templates satisfying that theorem for the same bounds $`k,h`$. At an internal node each template vertex is replaced by a nonempty child graph, and two different child graphs are completely joined or completely nonadjacent according to the template. Only the final graph with its vertex colors is given. Neither a tree nor a bound on its depth is required.

**Proof.** We give the elementary modular decomposition argument for this application. For the general reduction to colored prime graphs see [Capturing Polynomial Time using Modular Decomposition](https://lmcs.episciences.org/5256). A module is a nonempty set seen uniformly by each outside vertex. Compute modules ignoring colors. On a graph of size at least two, split into connected components if disconnected, or into connected components of the complement if the complement is disconnected. The quotient is then empty or complete, respectively.

Otherwise the maximal proper modules form an invariant partition. Indeed two distinct overlapping maximal proper modules have modular union, which must be the whole graph. The three sets given by their intersection and their two differences are then nonempty. All edges between distinct sets have the same status, by applying the module property first to a vertex of one difference and then to a vertex of the other. This contradicts connectivity of the graph or its complement. Singletons are modules, so the disjoint maximal proper modules cover. To find them, start from each pair and repeatedly add every outside vertex seeing the current set nonuniformly. Every addition is forced in any module containing the pair. The final module is proper exactly when the pair belongs to the same maximal proper module. This computes the partition in polynomial time.

The quotient obtained in this latter case has no proper module of size at least two, since its union of children would be a larger proper module. It is an induced subgraph of the original graph by choosing one representative from each child. In any hidden substitution expression descend to the lowest node containing all these representatives. At least two children of this node meet them. The representatives within each such child form a proper module on the representatives and hence a singleton. Thus the quotient is induced in a single template. The hypothesis of Theorem 1 is hereditary, by restricting both the hidden graph and the hidden parts. Empty and complete quotients also satisfy it with one part. The argument applies at every recursive node because its vertex set induces a subgraph of the input.

Work upwards, coloring each quotient vertex by the complete canonical colored copy of its child. Canonize this quotient by Theorem 1, then substitute the child copies in quotient label order. Isomorphisms preserve the partition, and every automorphism of the colored quotient lifts by identifying equal child copies via their labelings. Its kernel consists of independent child automorphisms. Lifts and kernel generators therefore recover all labelings. The decomposition tree has at most $`2n-1`$ nodes for $`n\ge1`$. Each quotient uses its children's stored answers just once and its colors have polynomial explicit size. The depth adds no parameter factor.
