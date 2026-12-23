# Adding paths to a graph of bounded twin-width

Let $f$ assign a nonnegative integer to each integer $\ell\ge2$. Starting with a finite simple graph $G$, add paths of length $\ell$ between distinct vertices of $G$. Their interiors are new and pairwise disjoint. For each $\ell$, at most $f(\ell)$ different vertices of $G$ may occur as ends of paths of that length. Allow arbitrary multiplicities, overlapping endpoint sets and finitely many paths in all. Keep all original edges.

**Theorem.** This operation preserves bounded twin-width on every class of bounded twin-width if and only if $f$ is at most exponential. It preserves polynomial expansion on every class of polynomial expansion if and only if $f$ is polynomially bounded.

This gives a sufficient family for the question about polynomial expansion and twin-width in [Bonnet et al., Twin-width II](https://arxiv.org/abs/2006.09877). That paper gives the logarithmic threshold for subdivisions of cliques. Here the base can have its own edges and contraction sequence, and there is no common minimum length in terms of the total number of endpoints. The general question remains open in this work.

## Obstructions

A contraction sequence starts with singletons and merges two parts at a time down to one. Two distinct parts are red neighbors if adjacency between them is neither complete nor empty. Twin-width is the minimum achievable maximum red degree.

Take an edgeless base of size $s=f(\ell)\ge3$ and add a path of length $\ell$ for every pair. Immediately after the first merger putting two base vertices together, call that part $U$. If the width is $d$, every part containing an internal vertex has at most $d+2$ ordinary quotient neighbors, since a completely adjacent part must use a neighbor of that vertex. This also holds for $U$ if it contains only two base vertices, since these have at most one common neighbor.

From $U$ one reaches each other base part in at most $\ell$ steps with all intermediate parts containing internal vertices, by projecting a subdivided edge and erasing loops. Thus $s-2\le\sum_{j=1}^{\ell}(d+2)^j$. Contracting the paths up to their middle gives a clique minor of depth at most $\ell$, forcing a polynomial budget bound for polynomial expansion.

## Polynomial expansion

Suppose each depth-$r$ minor of the base has at most $p(r)$ edges per vertex. Consider disjoint connected branch sets of radius at most $r$ in the enlarged graph. Count edges of their simple adjacency graph. Sets missing the base are intervals of individual paths and have degree at most two.

Mark the sets containing an endpoint of any added path of length at most $4r+1$. There are at most $\sum_{2\le\ell\le4r+1}f(\ell)$ such sets. All edges touching them cost at most this sum times the number of sets.

In any unmarked set meeting the base, a simple route inside the set between base vertices of length at most $2r$ cannot traverse an added path. Its intersection with the base thus has intrinsic radius at most $2r$, using any of its base vertices as center. An adjacency between two such sets via an added path requires reaching the joining edge from opposite ends, each within $2r$ steps inside its set. Indeed each occupied interior segment must connect to an endpoint in its own set. This would mark both sets. The remaining edges thus cost at most $p(2r)$ per vertex.

## Lifting interval mergers

Assume $f(\ell)\le A^\ell$ for an integer $A\ge2$. Put $b=A^6$. Fix a width-$d$ sequence of the base and order its vertices by reading the binary merger tree from left to right. All parts are intervals. Write $P$ for the current partition. On subsets restrict $P$ by dropping empty intersections.

On an ordered set of size at most $b^h$, level zero starts discrete and follows prescribed mergers of consecutive intervals. At level $j$ initially use consecutive blocks of size $b^j$, with a possibly shorter final block, for $1\le j\le h$. The last level is one block. We lift each level-zero merger by mergers alone, keeping bounded incidence between consecutive levels.

In the stable state each upper block meets at most $b$ lower blocks, and no two consecutive upper blocks together meet at most $b$ lower blocks. These conditions hold initially. A lower block then meets at most three upper blocks, since otherwise two consecutive upper blocks lie entirely inside it. After a single lower merger this latter bound becomes at most six and the bound $b$ still holds. Merge adjacent upper blocks whenever their union meets at most $b$ lower blocks. After each such merger immediately perform the same repair one level higher before continuing. Termination follows from finiteness. During repair the lower-to-upper incidence can only decrease at the interface being repaired. Hence the bounds $6,b$ hold throughout. When level zero becomes one block all levels become single blocks.

## Labels on the paths

For $\ell\ge5$ put

$$
k=\lfloor(\ell-1)/2\rfloor,\qquad q=\lfloor k/2\rfloor,\qquad h=k-q.
$$

From each end take $k$ interior positions, leaving at most one central vertex. For each such length in use take the interval system above on its endpoint set $S_\ell$. Indeed $\ell\le 4h+2\le6h$, so $|S_\ell|\le b^h$.

Give interior positions the following labels, with different types kept distinct.

* At distance $i$ from an end $v$, for $1\le i\le q$, use $(i,P(v))$, shared across all lengths reaching that far in this first segment.
* At distance $q+j$, for $1\le j\le h$, use $(\ell,j,B)$ where $B$ is the level-$j$ block containing $v$ in the system for $\ell$.
* Give the optional central vertex a label depending only on $\ell$.

The two innermost positions have the same label because the top level is a single block. Hence their connecting edge, or the two edges to the central vertex, introduces no dependence on the pairing of endpoints.

For $\ell=2,3,4$ instead use a distinct label for each unordered endpoint pair, length and interior position, measuring positions from the smaller endpoint. There are at most $E=6A^8$ such labels. Keep them unchanged throughout the base sequence.

Initially $P$ is discrete. A shared position sees at most one preceding and one following shared position and at most $4b$ first blocks of separate systems, because at most four lengths have any given $q$. Each position in a separate system sees at most $b+6+2$ labels, counting also possible meetings with its own label or a center. At the first level use the restricted base partition as the preceding level. Centers and short-path positions have at most two neighboring labels. Thus $D=10b+10$ bounds all interior label neighborhoods, including base neighbors.

Start with a separate group for each path. Within one path identify positions carrying the same label. Then combine groups of paths two at a time, merging equal labels across the two groups one pair at a time. At intermediate stages each neighboring interior label has at most two representatives accessible inside the group being combined. No interior edges go between unrelated groups. Every base vertex still sees only complete or empty adjacency to each interior part because its adjacency is determined by the initial label. This proves a width bound of $2D$ for this stage.

## Following the base

Perform a base merger. At each shared distance merge the two corresponding labels if both exist, in increasing order of distance. Then update each length system by the interval repair above. A restricted base merger is either a single consecutive merger or has no effect.

During this procedure consecutive shared layers differ by at most one merger, so a part sees at most two parts in either neighboring shared layer. At each transition into a separate system the shared layer undergoes exactly the lower merger used in the interval argument, after restriction. Before repair a merged part sees at most six first blocks per length and each first block still sees at most $b$ preceding parts. Thus $D$ continues to bound the ordinary degree of interior parts. Base red degrees are at most $d+2+E$, allowing two first shared parts and all short-path labels.

At the end each shared layer is one part and each separate system has one part per level. Absorb the at most $E$ short-path parts into the base. They only touch each other and the base. The remaining ordinary quotient is a path starting at the base with pendant paths for individual lengths. Its maximum degree is at most $D$. Repeatedly merging a leaf into its neighbor cannot increase ordinary maximum degree. This finishes the sequence and the proof.
