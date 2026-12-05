# The opposite-edge case for eight-coordinate bridge obstructions

Consider an eight-coordinate coloring satisfying ordinary delta exchange through distance three in both fibers. Suppose every proper coordinate face has the three-face bridge property, while the full cube fails it. This note treats the case in which the phase opposite to a selected failing component has a nontrivial component. The normalization reduces this case to eight opposite-edge configurations. The geometric and propositional certificates below exclude all eight.

## Normalization

Give each vertex the phase obtained by taking the xor of its color with its Hamming parity. The cut graph is the union of the two graphs induced by the phase classes. Ordinary delta exchange through distance three is equivalent to the following square rule. If a square has exactly one vertex of one phase, that vertex has no incident edge in its own phase. Indeed, a nonisolated singleton gives a sensitive two-axis set disjoint from the cut axes at the singleton. Across any incident cut edge this gives a failed ordinary exchange at distance three. Conversely any failed exchange at distance three supplies this square and the incident cut edge. Exchanges at distance at most two are automatic. [Even-neighbor definitions](https://arxiv.org/pdf/1602.03124#page=5)

Choose a failed bridge pair of minimum connected cut distance $L$. Let $C$ be its component in the cut graph. Each coordinate occurs on at least one edge of $C$. Otherwise $C$ lies in a proper face and the same pair fails there. In fact each path joining the failed endpoints must use all eight coordinates. Since exactly two coordinates differ between the endpoints, $L\ge 14$.

For an axis $k$ active in a phase component, every vertex of the component whose $k$-neighbor lies outside the component has an isolated opposite-phase neighbor in that direction. To see this, start at any vertex with an available $k$-edge and walk within the component. An unavailable next $k$-edge creates a singleton opposite-phase corner of a square if the previous $k$-edge was available. If the previous $k$-neighbor was already isolated, its translated neighbor along the path cannot also have the opposite phase. This inducts along the walk. Consequently the outer vertex boundary of $C$ is independent and consists of isolated opposite-phase vertices.

Normalize the two failing vertices to $0,3$ in integer bit notation. Take the first and last edges of a shortest cut path between them to have weights $4,8$. These directions are outside the two differing axes, since the two direct intermediate vertices are outside $C$. The directions are distinct, since a common helper gives a three-face bridge by the preceding isolation argument. Put $p=4$, $q=11$, and let $1,2,4,8$ be the low axes. In the low four-face, $C$ contains exactly
\[
\{0,3,4,5,6,9,10,11,12,15\}.
\]
The four rows $1,2,7,8$ are outside $C$ and are isolated. The last two are missing because available helper $4$ at both ends, or available helper $8$ at both ends, would give a short bridge. Shifting these isolated rows in the low four-face forces the other six even rows into $C$ using their adjacency to $p$, $q$, or the forced even rows. More explicitly, $5,6$ are adjacent to $p$ and to $1,2$, respectively, and $9,10$ are adjacent to $q$ and to $1,2$; $12$ is adjacent to $p$ and to $8$, and $15$ is adjacent to $q$ and to $7$. If either remaining low row $13,14$ joined $C$, it would connect $12$ to $15$ in this four-face and give a failed bridge on a proper face. They are therefore also excluded and isolated.

For each low axis $i$, put $U_i=p\mathbin{\triangle}\{i\}$ and $V_i=q\mathbin{\triangle}\{i\}$, interpreting a vertex as its set of one-bits. Every off-matching pair $U_i,V_j$ with $i\ne j$ differs in two coordinates. It is connected via $p,q$. A short bridge for such a pair would give a $p,q$ cut path of length at most six and hence a $0,3$ cut path of length at most eight, contradicting $L\ge14$. The shortest cut distance of every off-matching pair is therefore $L$. The $p,q$ portion of the initially chosen shortest path is a shortest center path of length $M=L-2$. If $w_t$ is at step $t$ on this path, then
\[
d_C(U_i,w_t)=t+1,\qquad d_C(V_j,w_t)=M-t+1 .
\]
For the first identity, the route through $p$ gives the upper bound. A shorter route can be followed by the remaining center path and an edge to any off-matching $V_j$, contradicting the minimum $L$. The other identity follows by reversal. In particular, the internal center path avoids the low face and every vertex with high weight one and even low weight, since the latter is adjacent to one of the $U_i,V_j$.

## Eight edge configurations

Let $(d,e)$ be a cut-graph edge in the opposite phase. No vertex of $C$ is within Hamming distance two of either endpoint. Distance one contradicts isolation of the outer boundary of $C$. For a distance-two route from $C$ to $d$, the intermediate lies in the outer boundary and would be adjacent to $d$ within the opposite phase, again contradicting isolation.

Write a vertex in high and low four-bit blocks. A high word of weight zero or one cannot occur at an endpoint of such an edge because its low word is within one flip of the even low core. At high weight two, the low word must be odd and distinct from $p,q$. At high weight three or four, every low word lies far enough from the core. The low symmetries preserving the unordered antipodal pair $\{p,q\}$ act by permuting coordinates relative to $p$ and optionally interchanging the two poles. The high axes can be permuted independently. These symmetries preserve the full list of twelve off-matching requirements.

A high-axis edge has endpoint high weights two and three, or three and four. In the first case its common low word has distance two from both poles, giving one class. In the second case its low distance to the nearer pole can be zero, one, or two, giving three classes. A low-axis edge has common high weight three or four. Its low endpoints have distances zero and one or one and two from the nearer pole, giving two classes at each high weight. The resulting representatives and verified outcomes are as follows.

| ID | Opposite edge | Verified outcome |
|---:|---|---|
| 0 | $(49,113)$ | Radial-clause refutation |
| 1 | $(116,244)$ | Geometric disconnection |
| 2 | $(112,240)$ | Unit-propagation refutation |
| 3 | $(113,241)$ | Radial-clause refutation |
| 4 | $(116,112)$ | Unit-propagation refutation |
| 5 | $(112,113)$ | Radial-clause refutation |
| 6 | $(244,240)$ | Geometric disconnection |
| 7 | $(240,241)$ | Resolution refutation |

For geometric disconnection, delete the low-face and radial-forbidden vertices described above, retaining $p,q$, and then delete the closed radius-two neighborhood of the chosen opposite edge. The reachable sets from $p$ are $\{4,132\}$ in case 1 and $\{4,20,36,68,132\}$ in case 6. Neither contains $q$.

## Necessary SAT conditions and independent replay

The six propositional certificates use the following conditions, without a path-length bound.

- Indicator $c_x$ represents membership in $C$. If $c_x$ holds, $y$ is adjacent, and $c_y$ fails, an auxiliary variable marks $y$ as an outer-boundary vertex. Marked vertices are outside $C$ and pairwise nonadjacent. All low-core memberships and the closed radius-two exclusions are pinned.
- The twelve off-matching pairs cannot have a common high helper. Such a helper would give a short bridge because the base intermediate vertices are isolated and their translates have the correct phase. Its two lifted endpoints cannot both belong to $C$.
- For each four-face, the same-phase bridge condition gives the following implication. Suppose the two endpoints differ by low directions $a,b$, and the two helpers $e,f$ start at opposite endpoints. If the two direct intermediates and the two other helper neighbors are outside $C$, then the two $ef$ translates of the direct intermediates must also be outside $C$. Otherwise boundary independence forces a connecting cut path in the four-face through the helper translates, while the missing four rows exclude a short bridge. The checker imposes both dictated absences for each translated pattern.
- Each high facet through the low core separates $p$ from $q$. In a low facet on the $p$ side, the three retained $U$ vertices remain joined to $p$ and only $V_i$ remains on the opposite side. The three required pair separations therefore reduce to separating $p$ from $V_i$. The opposite facet separates $q$ from $U_i$. A separator is encoded as a set containing its source, excluding its target, and closed under every edge whose two endpoints lie in $C$.
- A selected subgraph along the allowed center path has degree one at $p,q$, degree zero or two elsewhere, and uses only vertices in $C$. The two odd-degree vertices must belong to the same component. Every actual shortest center path provides such a subgraph.

- In cases 0, 3 and 5, selecting a path edge marks its two endpoints as visited. For visited $w$, let $d=d_H(p,w)$. If $u=U_i$ satisfies $0<d_H(u,w)<d$ and $d_H(u,w)\le4$, every cube geodesic from $u$ to $w$ must have an intermediate vertex outside $C$. Otherwise it gives $d_C(u,w)\le d_H(u,w)<d\le t$ at $w=w_t$, contrary to the radial identity $d_C(u,w_t)=t+1$. Impose the same rule from $q$ and each $V_j$. Intermediate low-core vertices are already fixed in $C$ and can be omitted from the clause. The cutoff four restricts which necessary clauses are generated. It imposes no bound on the selected center path.

A true normalized obstruction supplies all of these variables by selecting its shortest center path. The refutations remain sufficient if the formula also admits extraneous components of the chosen membership set.

### Compact proof replay

The [standalone Python checker](CoreEdgeChecker.md) reconstructs the necessary formulas with the standard library. For each SAT case it checks that every clause of the compact core belongs to the reconstructed formula with that case's radius-two exclusions. It checks every added clause by reverse unit propagation and verifies the empty clause. Deletion commands can be ignored because adding earlier clauses back cannot invalidate a unit-propagation inference. It also replays the two geometric exclusions by graph search.

Run the checker with the accompanying directory core-edge-qw-evidence beside it. The compact inputs are the six files ending in .core.cnf and the six files ending in .trimmed.drat. The verifier reports the following counts.

| ID | Clauses in reproduced core | Checked proof additions |
|---:|---:|---:|
| 0 | 993 | 422 |
| 2 | 36 | 1 |
| 3 | 582 | 306 |
| 4 | 7 | 1 |
| 5 | 934 | 349 |
| 7 | 49 | 3 |
