# Two observations of an array of ladders

Use ordinary MSO with unary parameters and bounded copying. The arrays and their index orders below can be entirely external. The observations must be supplied.

## Reading independent coordinates

Suppose there are marked points $x_{ij}$, one per occupied cell of a bipartite incidence pattern, with two supplied equivalences on them identifying precisely equality of $i$ and equality of $j$. If the incidence patterns have unbounded treewidth the host is universal.

Indeed mark a representative per equivalence class on each shore. Every subgraph of the incidence pattern can be supplied by marking arbitrary cell points and restricting vertices. The [grid argument](../SeeseOverlap/Foundations.md) interprets all finite graphs, via subdivisions of subcubic split grids, hence proves the claim. In a full square one may simply mark a diagonal to identify the shores and then mark the entries of an arbitrary graph.

It suffices to give two binary observations of each point, as words on marked probe sets. If on the first side all observed words are at Hamming distance at most a fixed $b$ from ideal words $a_i$ with mutual distances greater than $4b$, the distance test at $2b$ recovers the first equivalence. Use the analogous condition on the other side. Neither the ideal words nor the error locations have to be given.

On full squares it even suffices that the error divided by the minimum distance on its side tends uniformly to zero as the sizes tend to infinity. Fix a target $m$ and take an $m$ by $m$ subarray of a sufficiently late instance. On each shore, for each pair of ideal labels choose a probe uniformly among their disagreements. The probability that any of the $m^2$ points is in error on any selected probe is at most $2m^2\binom m2$ times the maximum relative error. Thus the probes can all be correct. Mark their union on each side. Equality of traces now recovers both coordinates by a fixed formula independent of $m$.

## A dichotomy for comparison tables

Take disjoint ladders with row points $x_{ij}$ and column points $y_{ij}$, where $i$ is the ladder and $j$ its position. Assume they have a common length by restriction. For comparison signs $-,0,+$ write
$$
 M(x_{ij},y_{kl})=T(\operatorname{cmp}(i,k),\operatorname{cmp}(j,l)).
$$
The middle row of the three by three table is $(1,1,0)$. Call the first and last rows and the first and last columns strict.

**Theorem.** If such arrays have unbounded length and number of ladders jointly and some strict row and some strict column are nonconstant throughout, the host is universal. Otherwise, on arrays avoiding that pair of observations, the whole displayed matrix has bounded width. On an arbitrary nonuniversal host, arbitrarily many arbitrarily long disjoint ladders always have arbitrarily large subarrays of the latter form.

For the first claim reserve an extreme ladder $k$ producing the nonconstant strict row for every interior $i$. Mark its column points. As the position $j$ varies, their traces on $x_{ij}$ identify $j$ exactly, independently of $i$. Indeed a nonconstant binary comparison table gives a singleton, a prefix, a suffix or a complement of one of these, with distinct traces. In the same way reserve an extreme position $l$ and mark its column points across all ladders. Their traces identify $i$ independently of $j$. The two equivalences read a square of arbitrary size. The two probes can even come from different supplied predicates on the same row points, if their tables have the indicated variations.

If both strict rows are constant, blocks for unequal ladder indices are constant by direction and each diagonal block is a ladder. Otherwise both strict columns must be constant, so unequal positions give the threshold relation independently of ladder index. Within a fixed position the bits depend only on the comparison of ladder indices. Both cases have bounded width. In the first, linearly concatenate ladder blocks. In the second, concatenate position blocks, each a comparison matrix. A comparison block can be built in order using separate labels for the old rows, old columns and two new vertices, adding the three possible types of edges according to the three bits. Keep the finished blocks on two separate shore labels, joining each new block to them by the two fixed directional bits.

For the last assertion, given a desired finite size thin first to comparison tables by finite product Ramsey. Color each pair of ladder indices and pair of positions by the entire table on the resulting four cells per shore. For a fixed initial number of ladders use ordinary pair Ramsey on positions with the vector of colors for all ladder pairs. Then apply pair Ramsey to the ladder indices. Retain spare larger indices on both axes to handle equalities consistently. A fixed finite list of predicates can be homogenized together. If arbitrarily large tables had both variations the first claim would apply. Thus all sufficiently large homogeneous tables on a nonuniversal host fall into the bounded-width alternatives. $\square$

The last assertion controls the extracted subarrays. It gives no width bound on the entries discarded by Ramsey thinning. The [external partition theorems](Ladders.md) provide conditions under which one can instead control the entire matrix.
