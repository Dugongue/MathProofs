# An exact regular form for ordinary Shannon capacity

Two letters of a finite simple graph are confusable when equal or adjacent. In the strong product $`\boxtimes`$ this means confusable in every coordinate. A cohomomorphism preserves nonconfusable pairs. Such a map carries independent codes injectively to independent codes, even with arbitrary additional factors. A graph is prime if every set of at least two but fewer than all vertices is distinguished by some outside vertex adjacent to some but not all of the set. An undistinguished set is called a module.

**Theorem.** For every nonempty finite graph $`G`$ there is a regular prime graph $`R`$ of order $`O(|V(G)|)`$ such that both $`R`$ and its complement have diameter two. The disjoint union $`5G`$ of five copies of $`G`$ embeds as an induced subgraph of $`R`$ with a cohomomorphism back fixing it pointwise. Consequently for every graph $`B`$ and every $`k\ge1`$,
```math
 \alpha(R^{\boxtimes k}\boxtimes B)
 =5^k\alpha(G^{\boxtimes k}\boxtimes B),\qquad
 \Theta(R\boxtimes B)=5\Theta(G\boxtimes B).
```
Here $`\Theta(G)=\sup_k\alpha(G^{\boxtimes k})^{1/k}`$ is the ordinary Shannon capacity. For the first equality partition the power of $`5G`$ into $`5^k`$ disconnected copies. For the second use $`B^{\boxtimes k}`$ as auxiliary graph and take roots and suprema.

In particular the set of Turing degrees of individual capacities is unchanged by these restrictions. This includes noncomputable degrees if they occur. Every attaining length and every normalized finite-length loss is preserved. The construction is effective by finite search with the order bound below, without a complexity claim.

## Five classes of additional vertices

Replace each vertex of $`G`$ by a clique of twins, all of the same size, choosing the smallest positive size making the resulting order $`n`$ at least 32. Call the result $`T`$. It contains $`G`$ and projection to $`G`$ is a cohomomorphism. We have $`n\le32|V(G)|`$.

Start with $`X=5T`$, in copies $`X_i`$ indexed modulo five. Set
```math
 s=100n+1,\qquad D=3s-1.
```
Add five cliques $`Y_i`$ each of size $`s`$. Initially join consecutive cliques completely and put no edges between other distinct cliques. Every new vertex now has degree $`D`$ within $`Y=\bigcup_iY_i`$.

Join each $`x\in X_i`$ to all of $`Y_i`$. Divide $`2s-1-\deg_X(x)`$ as equally as possible into four integers, assigned to the other classes. Use the same assignment by cyclic offsets for corresponding vertices of the five copies. Join $`x`$ to exactly the assigned number in each such class. These numbers lie between $`s/3`$ and $`2s/3`$. Every old vertex has degree $`D`$. The number $`t`$ of edges from any one $`Y_i`$ to $`X`$ is independent of $`i`$ by the cyclic assignment. It equals
```math
 t=nD-2|E(T)|,
```
which is even and at least $`2ns`$.

We can arrange that all old vertices have distinct neighborhoods in $`Y`$, and that within each $`Y_i`$ all vertices have distinct neighborhoods in $`X`$. Choose each partial row independently and uniformly with its prescribed size. For old vertices from different copies the full class already distinguishes them. For a pair in one copy the probability of equality is at most $`1/\binom{s}{\lfloor s/3\rfloor}\le2^{-\lfloor s/3\rfloor}`$ by examining one partial row. For a pair in $`Y_i`$, each of $`4n`$ independent partial rows of size $`a`$ separates them with probability
```math
 \frac{2a(s-a)}{s(s-1)}\ge4/9.
```
The union bound is at most
```math
 5 n^2 2^{-\lfloor s/3\rfloor}+5s^2(5/9)^{4n}<1.
```
Use $`s\le101n`$, $`(5/9)^4<1/8`$ and $`n^2\le 2^n`$ for $`n\ge32`$. Fix such choices.

## Restoring regularity

For $`y\in Y_i`$ let $`b_y`$ be its number of old neighbors, at most $`5n`$. Split these degrees into two nonnegative lists summing respectively to $`t/2`$ toward $`Y_{i-1}`$ and $`t/2`$ toward $`Y_{i+1}`$. This is possible by assigning $`t/2`$ of the $`t`$ incidence slots to the first list. Across each consecutive pair delete a simple bipartite graph with those degrees.

To see this is possible, start with any pairing of the two lists of slots. If an edge $`uv`$ occurs twice, choose an edge $`u'v'`$ whose left endpoint is outside the neighborhood of $`v`$ and whose right endpoint is outside the neighborhood of $`u`$. At most $`2(5n)^2`$ edges counted with multiplicity are excluded, fewer than $`t/2\ge ns`$. Replace one copy of $`uv`$ and one of $`u'v'`$ by $`uv'`$ and $`u'v`$. The total excess over simple multiplicities strictly decreases. This proves the assertion and the resulting graph $`R`$ is $`D`$-regular.

Map each $`Y_i`$ to any chosen vertex of $`X_i`$ and fix $`X`$. Nonconfusable pairs stay nonconfusable since all pairs within $`Y_i`$ and between $`Y_i`$ and $`X_i`$ are confusable, and distinct old copies have no edges between them. Composing with twin projection proves the retraction assertion.

## Diameter and primeness

Two new vertices in classes at cyclic distance two have a common neighbor in the intervening class, losing at most $`10n`$ choices. For a deleted edge in consecutive classes use the class of one endpoint, avoiding that endpoint and at most $`5n`$ other choices. An old and a new vertex have a common neighbor in the class of the new vertex. Two old vertices have a common neighbor in the full class of the first. In the complement two new vertices needing a common neighbor have one in a class at distance two from both. For an old and a new vertex use one of the two classes at distance two from the new vertex that is partial for the old one. Two old vertices adjacent in $`R`$ are in the same copy of $`T`$. To give these a common nonneighbor, observe that all four partial sizes are at most $`(s-1)/2`$ when $`\deg_X(x)\ge1`$, since $`2s-1-\deg_X(x)\le 2s-2`$ and $`s`$ is odd. Thus some vertex in any partial class misses both. This proves both diameter claims.

Let $`M`$ be a module. If it meets two distinct new classes, a third class consecutive to exactly one of them contributes at least $`s-5n`$ vertices to $`M`$ by distinguishing the two chosen vertices. For a consecutive pair $`i,i+1`$ the two classes $`i-1,i+2`$ both do this. For a distance-two pair $`i,i+2`$ the classes $`i-1,i+3`$ do this and are consecutive. In either case $`M`$ meets a consecutive pair. Applying the consecutive-pair argument to successive pairs gives at least $`s-5n`$ members in every class. Every remaining new vertex sees some but not all of these, as does every old vertex by the partial-row bounds. Hence $`M`$ is the whole graph.

If $`M`$ meets only one new class and contains an old vertex, some vertex at class distance two witnesses mixed adjacency since the old vertex has neighbors in every class. If $`M`$ lies inside a single new class, distinct columns on $`X`$ rule out a pair. If $`M`$ lies entirely in $`X`$, distinct rows on $`Y`$ do the same. This proves primeness.
