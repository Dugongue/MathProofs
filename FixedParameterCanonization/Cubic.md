[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-cubic"></a>

# 8.1 · A cubic bound for the splitting parameter

We sharpen the dependence of the group parameter on $`h`$. The argument builds on the closure graph and the shortest paths between its terminal components in [NeuenTopo, Section 4](Sources.md#neuentopo). We make two changes. We permit a class to be split using a system of blocks obtained from an earlier closure graph. We also select only some terminal components when the middle layer of shortest paths is small. The selection is used only in the proof of existence.

<a name="thm-cubic"></a>

### Theorem 8.2

In Definition [7.14](Graphs.md#def-core-rule) one can use $`t=b^3`$ with the modified pair closure below, leaving ordinary closure unchanged. On a graph excluding a subdivision of $`K_h`$, $`h\ge3`$, the first successful power of two still satisfies $`b=O(h)`$. Every candidate numbering group used within a trial at a core belongs to $`\widehat\Gamma_t`$ with $`t=O(h^3)`$. In particular if the group routines for parameter $`t`$ cost $`F(t)N^{O(1)}`$ in the convention of the recursion proof, the graph reduction uses $`F(O(h^3))(n+2)^{O(1)}`$ time with the same conventions on colors and output as before.

## Splitting with a list of equivalence relations

Fix the graph $`W`$ and the ordered pair coloring $`\chi_W`$ used in Proposition [7.12](Graphs.md#prop-core-structure). Abbreviate it to $`\chi`$. With an ordered list of equivalence relations on $`V(W)`$, start the usual pair closure from any seeds. In addition to the ordinary small splits, allow splitting a class $`C`$ into singletons when for one listed relation $`E`$ the class meets at most $`t`$ equivalence classes and each intersection has size at most $`t`$. At each split stage use the first applicable rule for each class, ordinary splits first. The eligibility test is hereditary under taking subsets. The coarsest stable refinement argument preceding Lemma [7.11](Graphs.md#lem-core-refine) therefore applies unchanged. In particular enlarging the list or adding seeds can only increase the closure, which is idempotent for a fixed list.

Starting with the empty list, compute the reflexive relation $`R`$ given by $`uRv`$ when $`v`$ lies in the current closure from $`u`$. This is transitive by monotonicity and idempotence. Append the equivalence relation $`R\cap R^{-1}`$ and recompute $`R`$. Stop when the relation no longer changes, keeping this last equivalence on the list. Strict increases occur at most $`|V(W)|^2`$ times. The whole list is invariant under isomorphisms. Use the closure with this final list as the modified pair closure.

For the numbering version of Lemma [7.11](Graphs.md#lem-core-refine), before a split canonize on the old class slots the string recording the chosen rule and the sorted list of intersection sizes for each eligible class. Use a special symbol on the remaining classes. For a split using $`E`$, put the intersections in order by size and use successive intervals. Allow every permutation of equal size intervals and all bijections within intervals. This group has a kernel that is a product of symmetric groups of degree at most $`t`$ and a quotient contained in a symmetric group of degree at most $`t`$. Lift the old slot action by matching corresponding intervals in order, just as for ordinary small splits. The new target group still belongs to $`\widehat\Gamma_t`$. Corresponding classes under an isomorphism have the same rule and corresponding intersections because the list is invariant. Thus the resulting families are covariant, whether or not the earlier slot group preserved all the extra relations. The number of additional string calls is polynomial.

## What the stable colors determine

We detail the definability needed in the argument, following [NeuenTopo, Theorem 4.6](Sources.md#neuentopo). Call a relation visible if it is a union of $`\chi`$-colors. The matrices constant on pair colors contain the identity and the all-ones matrix and are closed under transpose, entrywise operations and matrix multiplication. These facts follow from the stable refinement on triples. Coordinate permutations and repetitions preserve equality of stable colors (by induction on rounds, using the equality pattern to specify a repeated coordinate). The stable signature also counts intermediate vertices realizing any prescribed pair of colors. For a fixed $`u`$, the finer coloring

```math
\lambda_u(v,w)=\xi_\infty(u,v,w)
```

has these same properties on pairs $`(v,w)`$, including intersection numbers independent of the choice of $`u`$ whenever the displayed triple colors agree. This follows by retaining the two replacement coordinates for $`v,w`$ in a common signature. In this coloring the singleton $`\{u\}`$ is distinguished. These are the usual stability properties of [NeuenTopo, Facts 2.2–2.3](Sources.md#neuentopo).

Suppose all installed equivalences are visible. For the closure from $`u`$ the equivalence $`B(v,w)`$ of being in the same current class is determined by $`\lambda_u(v,w)`$ with a common set of colors for all $`u`$. This holds initially. For the refinement step, the counts from $`v`$ into the class of $`z`$, for any prescribed oriented pair color, are entries at $`(v,z)`$ of a color matrix multiplied by the indicator matrix of $`B`$. Equality of these counts for $`v,w`$ for every $`z`$ is detected by counting disagreements with the intersection numbers. For the new splitting rule, the size $`s(z)`$ of the intersection of the $`B`$-class and $`E`$-class of $`z`$ is determined by the diagonal color of $`z`$. On each $`B`$-class $`C`$ the number of $`E`$-classes met equals $`\sum_{z\in C}1/s(z)`$. This sum and the maximum of $`s(z)`$ over $`C`$ are likewise determined. It follows that the new class equivalence is still determined by the colors. One can run a common number of rounds by repeating stable rounds. Whether $`v`$ ends in a singleton is then determined by $`\lambda_u(v,v)=\chi(u,v)`$. This proves visibility of $`R`$ and hence of every installed equivalence by induction.

We record a useful consequence of these same matrix rules. For visible partitions, replace a pair of blocks by the multiset of pair colors between them. For each color the number of entries of that color in the rectangle is computed by multiplying its matrix on the two sides by the equivalence matrices. Thus a single pair color in a rectangle determines the entire multiset. In particular two such multisets are disjoint or equal. Counting blocks in a union of rectangles is possible by weighting each point by the reciprocal of its block size. This also explains the quotient coloring used in [NeuenTopo, Lemma 4.3](Sources.md#neuentopo).

## Terminal components and their boundaries

Assume $`W`$ connected and excluding a subdivision of $`K_h`$. Choose $`A\ge1`$ such that every simple topological subgraph of $`W`$ has average degree at most $`Ah^2`$, by the extremal theorem quoted in [NeuenTopo, Theorem 2.1](Sources.md#neuentopo). Use

```math
B=Ah^3,\qquad t\ge 10^6 A^2 h^3 .
```

We will prove the anchor condition [7.13](Graphs.md#eq-core-anchor) for the modified pair closure.

Choose a diagonal color class $`X`$ containing a vertex in a sink strongly connected component of the final $`R`$. All its vertices have this property, since the existence of an outgoing arrow without a return arrow is determined by the diagonal color. The closures from $`X`$ are exactly the distinct sink classes they meet, say $`D_1,\ldots,D_k`$. Their union $`D`$ is visible on the diagonal. If $`k=1`$ we are done. Suppose $`k>1`$. The sets $`D_i`$ are blocks of the last installed equivalence. They have a common diagonal quotient color, since each meets $`X`$.

For each $`i`$ use the final stable partition from a vertex of $`X\cap D_i`$. Its singletons are exactly $`D_i`$. Every other class has size greater than $`t`$. Consecutive classes along a path with distinct classes give nonempty biregular bipartite graphs between them. A walk started uniformly on one class and moved by uniform neighbors successively through these classes is uniform at each step. In particular, if two distinct singletons can be joined by a path whose internal vertices avoid $`D_i`$, there are at least $`t`$ internally disjoint paths between them when they are nonadjacent. Indeed one can use a simple path in the graph of classes. Each internal vertex then has probability at most $`1/t`$ of being used, so every separating set has size at least $`t`$.

Each $`D_i`$ is closed also for ordinary closure from $`D_i`$. The final partition refines the partition into these seeds and the remaining vertices and is stable for ordinary refinement and small splits. By Proposition [7.12](Graphs.md#prop-core-structure) every component of $`W-D_i`$ has fewer than $`h`$ neighbors outside it. Consequently any $`D_j`$ with $`j\ne i`$ lies within one such component. Otherwise take a path between vertices of $`D_j`$ in different components, and consecutive visits to $`D_j`$ on that path lying in different components. The two corresponding vertices are separated by fewer than $`h`$ vertices, contrary to the preceding disjoint paths assertion for $`D_j`$.

In fact there is a component $`Z_i`$ of $`W-D_i`$ containing every other $`D_j`$. To see this first maximize over $`i`$ and components $`Z`$ the number of other blocks contained in $`Z`$. If $`D_j`$ lies in another component then $`Z`$ is connected to $`D_i`$ in $`W-D_j`$ and all of $`D_i`$ lies in a single component there. This contradicts maximality. To transfer the assertion to every $`i`$, fix a seed $`u\in X\cap D_i`$. The set $`D_i`$ is distinguished in $`\lambda_u`$, and reachability in $`W-D_i`$ is determined by that coloring, by taking powers of the restricted adjacency matrix. Existence of two vertices in $`D\setminus D_i`$ not mutually reachable there is therefore determined by the color of $`(u,u,u)`$. Indeed the counts of pairs of each $`\lambda_u`$-color are obtained by two successive sums using the intersection numbers at the distinguished point. This color is common to $`X`$.

Put $`S_i=N_W(Z_i)\subseteq D_i`$, so $`|S_i|<h`$. The union $`\bigcup_i S_i`$ is visible on the diagonal. For $`u\in X\cap D_i`$ membership in $`Z_i`$ is determined by reachability to $`D\setminus D_i`$ in $`W-D_i`$. Adjacency to $`Z_i`$ at a vertex $`v`$ is therefore detected by $`\lambda_u(v,v)=\chi(u,v)`$. Taking the union over such seeds gives the assertion. This argument uses the boundary construction of [NeuenTopo, Lemmas 4.19–4.21](Sources.md#neuentopo).

Every off-diagonal quotient color on the ordered pairs $`(D_i,D_j)`$ has outdegree greater than $`t`$. The outdegree is constant since the blocks have common diagonal quotient color, by the rectangle calculation above. If there were at most $`t`$ neighbors, choose $`v\in S_i`$ and $`w\in S_j`$ for a pair of that color. The set of vertices $`w'`$ with $`\chi(v,w')=\chi(v,w)`$ is contained in the union of the neighbor blocks and meets each only in its boundary. It is a union of classes of the final partition from the seed of $`D_i`$, since $`v`$ is a singleton. Every one of these classes must split by the installed equivalence, forcing $`w\in D_i`$, a contradiction.

## Short paths and their outer portions

Let $`l`$ be the least distance between distinct $`D_i,D_j`$. A shortest path between any pair at this distance has endpoints in $`S_i,S_j`$ and all its internal vertices outside $`D`$. Choose one such path and consider the uniform distribution on ordered paths with its pair color of endpoints and its sequence of oriented edge colors. Equivalently use walks satisfying these constraints. The endpoint color enforces distinct blocks, so every walk is a shortest path. Every position has uniform marginal on its diagonal color. In fact, if $`M_1,\ldots,M_l`$ are the arc color matrices and $`C`$ is the endpoint color matrix, the counts at position $`a`$ are the diagonal entries of

```math
M_{a+1}\cdots M_l C^{\mathsf T} M_1\cdots M_a .
```

All these matrices are in the color algebra. The endpoint color also fixes the number of walks between any given pair of its color, and its multiplicity on pairs of blocks is constant on a quotient color. Thus each ordered pair of block indices receives mass at most $`1/(kt)`$. If $`l=1`$, there are at least $`kt/2`$ distinct edges on the at most $`kh`$ boundary vertices, contradicting the degree bound. Hence $`l\ge2`$.

Set $`r=\lfloor(l-1)/2\rfloor`$. For $`1\le a\le r`$ let $`L_i^a`$ consist of the vertices at distance $`a`$ from $`D_i`$. The unions of these layers for distinct $`i`$ are disjoint and avoid $`D`$. Membership in $`L_i^a`$ is a union of classes of the partition from the seed of $`D_i`$, by distances to its singletons. Also the relation that a point of the union of the $`a`$th layers belongs to the layer of a specified block is visible, using distances and the last equivalence matrix.

When $`r>0`$ call $`L_i^r`$ the rim of $`i`$. An arm at $`i`$ is a path through successive layers from $`L_i^1`$ to its rim. A rim point used by a shortest connection can be reached from $`S_i`$ by such an arm with an initial edge added. We always require the first vertex of an arm to neighbor $`S_i`$. This condition is a union of classes because $`S_i`$ consists of singletons. For $`r=1`$ an arm may consist of one point. When $`r=0`$ the rim is $`S_i`$ itself, no arms are needed and boundary vertices can be reused.

For $`r>0`$ fix $`\ell_i`$ distinct rim points already joined by vertex-disjoint arms at $`i`$. Call a further point blocked if it is already selected or cannot be added while retaining all old rim points and allowing the arms to change. For any distribution of eligible rim points uniform within each class of the seed partition, the blocked mass is at most $`\ell_i/t`$. To prove this, in the layered directed graph use vertex capacities one, a source at all permitted first vertices and a sink at the blocked points. There cannot be a flow of value greater than $`\ell_i`$. Otherwise an augmenting path from the old flow adds a new terminal without losing any saturated terminal edge, contradicting the definition of blocked. Hence a vertex cut of size at most $`\ell_i`$ separates all blocked points, by integral flow duality, taking source and sink arcs of unrestricted capacity. Starting in each eligible terminal class, choose a sequence of classes along a witnessing arm and walk backwards through these classes by uniform neighbors. All classes have size greater than $`t`$. Each vertex is hit with probability at most $`1/t`$, and a walk from a blocked point hits the cut. This proves the estimate. The argument is an alternative to the expansion calculation of [NeuenTopo, Lemma 4.30](Sources.md#neuentopo).

## Middle edges and abundant middle vertices

For odd $`l`$ keep the middle edge and its two rim points from each path in the distribution. For even $`l`$ keep the middle vertex and the two adjacent rim points. Call these choices connections. We can use a connection if its unordered pair of indices has not been used, neither rim point is blocked and, in the even case, the middle vertex has not been used. Since the near layers for the two indices are disjoint, the arm systems can be enlarged independently. All old connections can be kept since they use the same rim points as before. Middle vertices for even $`l`$ lie outside the near layers and $`D`$ by minimality of $`l`$. The resulting paths are internally disjoint between boundary vertices. They form a subdivision of a simple graph because each unordered pair of indices occurs only once.

If $`e`$ connections have been chosen using a set of $`s`$ indices, the degree bound gives $`e\le Bs/2`$. Each ordered side has uniform index by the rectangle counts or the common sizes of the diagonal color in the layers of the blocks. Conditional on the index its rim marginal is uniform on the intersection of the rim and that diagonal color. For $`r>0`$ this is a union of classes of the seed partition. Thus the total mass excluded by blocked points on the two sides is at most $`2\sum_i\ell_i/(kt)=4e/(kt)`$, using the number of incidences for $`\ell_i`$ also when $`r=0`$. Previously used pairs cost at most $`2e/(kt)`$. For odd $`l`$ this sum is less than one since $`e\le Bk/2`$, contradicting maximality of a system of connections. For even $`l`$ write $`M`$ for the diagonal color of the middle vertex, regarded as a vertex set, and $`m=|M|`$. The additional loss is at most $`e/m`$ by uniformity. This gives the same contradiction for $`m\ge 1024 Bk`$.

## Sampling one boundary vertex per selected block

Suppose $`l`$ is even and $`m<1024 Bk`$. Write $`H=Ah^2`$, so $`B=Hh`$. We work with the first half of the chosen shortest path. Write $`P_1,\ldots,P_{r+1}`$ for its arc color matrices in order, ending at the middle vertex. Let $`A_i`$ be the points of $`S_i`$ of the first diagonal color of this path. Their number $`s`$ is positive, common to all blocks by the rectangle counts, and at most $`h`$. Use the term center for a vertex in $`M`$.

Every walk with this sequence of arc colors runs from some $`A_i`$ through the successive near layers of that same block to a center. Indeed every intermediate diagonal color is in the corresponding union of layers. The starting block is forced by distance and uniqueness of the block at that layer. Every center is outside all near layers and $`D`$, since the original center has this property by minimality of $`l`$ and the sets are visible. For $`r=0`$ the walk consists just of the arc from a boundary point to a center.

Let $`E(a,v)`$ mean that there exists such a walk from $`a`$ to $`v`$. This is the support of $`P_1\cdots P_{r+1}`$, hence visible. Write $`X_v`$ for the indices $`i`$ for which some $`a\in A_i`$ satisfies $`E(a,v)`$. For each such incidence let $`C_{iv}`$ be the set of these $`a`$'s. We have constants

```math
|X_v|=q,\qquad |C_{iv}|=c,\qquad |\{v:E(a,v)\}|=f,\qquad mqc=ksf.
```

To see constancy of $`c`$, let $`Z`$ be the matrix of membership in the same $`D_i`$, zero outside $`D`$. The entries of $`ZE`$ count the eligible starting points in a given block at a given center. Let $`T(w,a)`$ indicate that $`w`$ belongs to the rim of the block of $`a`$, with $`a`$ restricted to the union of the $`A_i`$. Use the boundary itself as rim for $`r=0`$. This relation is visible. On the last arc $`(w,v)`$, the entry of $`TE`$ is exactly the number of eligible starting points for its block. This entry is constant on the prescribed arc color and every incidence has such an arc. Row and column counts for $`E`$ now give the other assertions. For each $`a\in A_i`$ the eligible centers form a nonempty union of classes of the seed partition at $`D_i`$, since $`a`$ is a singleton. They lie outside $`D_i`$, so $`f>t`$.

#### An additional factor from the arms.

We claim

```math
m\ge \frac{kst}{Hc}.
```

At one block choose $`a`$ uniformly in $`A_i`$, then walk by uniform neighbors in the prescribed arc colors up to a center. Such walks never get stuck, since the outdegree at each step is constant on the preceding diagonal color. Conditional on $`a`$, each subsequent position is uniform within classes of the seed partition, by equitability for oriented colors in both directions. No vertex at these positions has conditional mass greater than $`1/t`$.

Moreover any vertex at any one of these positions can occur for at most $`c`$ choices of $`a`$. Fix one continuation from it to a center $`v`$. Every prefix reaching it can be followed by that same continuation, so all the starting points belong to $`C_{iv}`$. This also holds at the center. Thus the unconditional mass of any vertex after the start is at most $`c/(st)`$, and the successive layers are disjoint. Scaling this fractional flow and using integral flow with capacity one on all vertices after the start gives at least $`st/c`$ paths to distinct centers, permitting common initial vertices. The integral paths may change the starting points. The only required properties are that these points belong to $`A_i`$ and that the centers are distinct within the block.

Use these paths for every block. The near layers are disjoint across blocks. Repeated centers occur only as endpoints and there are no repeated endpoint pairs. This gives a topological subgraph with at least $`kst/c`$ edges on at most $`ks+m`$ vertices. The inequality $`2kst/c\le H(ks+m)`$ gives the claim since $`t\ge Hc`$.

#### A distribution on candidate connections.

Set

```math
p=\min\{1/s,\ m/(1024Hks)\}.
```

We have

```math
pct\ge\min\{t/h,t^2/(1024H^2)\}>100 H,\qquad pqc>\min\{t/(1024B),t/(1024H)\}>4 .
```

For the first inequality use the lower bound on $`m`$, and for the second use $`mqc=ksf`$ and the upper bound on $`m`$. Thus $`q>4`$ and $`pks\ge pqc>4`$.

Choose a uniform center $`v`$, then two distinct ordered indices uniformly from $`X_v`$, then independent uniform $`a,b`$ from their respective $`C_{iv},C_{jv}`$. For each endpoint independently choose a uniform walk of the prescribed colors to $`v`$. Retain its rim point. The walks certify that an arm from the specified point exists. Both sides use the same sequence of colors. Each ordered side has uniform endpoint among the $`ks`$ points. Conditional on its endpoint, the center is uniform over eligible centers and the rim point is uniform within classes of that block's seed partition. Indeed the center distribution is constant within each such class. With the end $`a`$ fixed, the number of walks to a given center is constant within each class by equitability. Moving backwards along the walk weights each predecessor by its number of prefixes from $`a`$, again constant on classes. For $`r=0`$ the rim point is the endpoint itself.

The mass of any ordered pair of endpoints is at most

```math
1/(ks\,t\,c).
```

To verify this, fix $`a\in A_i`$. The mass with first endpoint $`a`$ and second index $`j\ne i`$ is proportional to the number of centers $`v`$ with $`E(a,v)`$ and $`j\in X_v`$. For $`z\in D_j`$ that number is the entry at $`(a,z)`$ of the matrix $`E\,{\mathbf{1}}_{ZE>0}^{\mathsf T}`$, so it is determined by the pair color and is constant across that block. Any positive value occurs on more than $`t`$ other blocks. Otherwise restrict the corresponding level set outside $`D_i`$ to the union of the $`A_j`$. It is a nonempty union of seed classes because $`a`$ is a singleton. Each meets at most $`t`$ blocks in at most $`s\le t`$ points each, forcing a split. This contradicts the definition of $`D_i`$. Hence the mass with fixed $`a,j`$ is at most $`1/(kst)`$. Conditional on the center and these choices, the probability of a specified second endpoint is at most $`1/c`$. This proves the estimate.

#### Sampling and routing.

Independently in each block select each one of its $`s`$ possible points with probability $`p`$, mutually exclusively, leaving the block unselected with probability $`1-sp`$. Keep a connection if both its endpoints were selected, the total number selected is at most $`8pks`$, and at its center at most $`8pqc`$ of the eligible points were selected. Conditional on selecting the two endpoints, the expectations of the two counts are at most $`pks+2`$ and $`pqc+2`$. Markov's inequality and the union bound show that both caps hold with conditional probability at least $`1/2`$. Some fixed selection therefore retains mass at least $`p^2/2`$. All subsequent masses refer to the original distribution.

Take a maximal usable system of retained connections, now requiring arms at each selected block to start at its one selected point. For $`r>0`$ the blocked mass proof works with just this point as allowed initial boundary vertex. Its neighbor set is a union of seed classes, and the backward walks in that proof may follow any class sequence witnessing eligibility for this fixed start. For $`r=0`$ no points are blocked. In particular rerouting never changes a selected endpoint. With $`e`$ connections the simple graph on the selected endpoints gives $`e\le4Hpks`$.

Previously used unordered pairs exclude mass at most $`2e/(ks t c)`$, since there is only one selected endpoint per selected block. At a used center with $`a'\le8pqc`$ eligible selected points the conditional retained mass is at most

```math
\frac{a'(a'-1)}{q(q-1)c^2}\le 80p^2 .
```

Given one selected side including its center and walk, the conditional probability of a selected other endpoint with the cap enforced is at most $`8pqc/((q-1)c)\le16p`$. Thus the blocked rim points exclude at most $`16p\cdot4e/(kst)`$ by the conditional uniformity and the sum of the numbers of arms. In total the excluded mass is at most

```math
\frac{8Hp}{tc} +\frac{80p^2\cdot4Hpks}{m} +\frac{256Hp^2}{t}.
```

The center estimate uses $`q/(q-1)\le5/4`$ for $`q\ge5`$. The three terms sum to less than $`p^2/2`$, since $`pct>100H`$, $`pks\le m/(1024H)`$, and $`t\ge10^6 A^2 h^3`$. This contradicts maximality.

We conclude $`k=1`$. The selection and flow arguments prove existence only. The algorithm tests the modified closure on the ordered diagonal classes. Use $`b^3`$ in Lemma [7.16](Graphs.md#lem-core-search), since the ordinary boundary condition and this anchor condition both hold once $`b`$ exceeds a suitable absolute multiple of $`h`$. Use the modified numbering in Lemma [7.17](Graphs.md#lem-core-trials) for the last pair closure. This proves Theorem [8.2](Cubic.md#thm-cubic).

[Proof index](README.md)
