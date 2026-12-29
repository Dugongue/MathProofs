# What large cut tables miss on one permutation

This note gives an explicit family separating exact matching from literal status enumeration, and records checks of the earlier reductions. The lower bound applies to the inside statuses of [Structure](Structure.md), even with a filter that recognizes every globally extendible status word exactly.

## 1. Exponentially many states at some cut of every tree

Let $t\ge4$ be $1$ modulo $3$, set $N=t(t-1)$ and work modulo $N$. Use blue edges from $u_i$ to $v_i,v_{i-1}$ and the red edge from $u_i$ to $v_{i+t}$. The target is $N/3$. The graph is simple and cubic with one blue Hamiltonian cycle. It is a brace in the strict Hall sense of [the single-permutation reduction](../AtlasStructuralReductions/Graphs.md). Indeed if $X$ is a nonempty row set of size at most $N-2$ with at least two cyclic runs then its blue neighbors alone number at least $|X|+2$. For one run of length $s$, the blue neighbors form a run of length $s+1<N$. Containment of the red neighbors in them would require a translated run of length $s$ to start at one of the first two positions of this larger run. That requires offset $-1$ or $0$ rather than $t$.

**Proposition.** In every binary union tree whose leaves partition the vertices into parts each containing at most $N/3$ rows, some cut has $2^{\Omega(\sqrt N)}$ distinct inside status words realized by perfect matchings of the target quota.

Choose a node $X$ containing between $N/3$ and $2N/3$ rows. Descend to a child with more than $2N/3$ rows as long as possible, then take the larger child. Identify $u_{a+tb}$ with the grid position $(a,b)$ for $0\le a<t$, $0\le b<t-1$. Consider ordinary grid neighbors without wrap. There are $\Omega(t)$ separated neighboring pairs of rows. Indeed if at least $(t-1)/4$ horizontal lines are mixed, count a horizontal change on each. Otherwise at least one line is full and one empty, by balance, so every vertical line contains a change.

For each $i$ use the six-cycle
$$
         C_i=(u_i,v_i,u_{i+1},v_{i+t+1},u_{i+t+1},v_{i+t}).
$$
For each fixed class of $i$ modulo three these cycles partition all vertices. The offsets of the three row indices in a cycle have residues $0,1,2$, as do those of the three column indices. Each cycle has two opposite red edges, so either alternating matching uses exactly one red edge. Choosing either matching independently on each cycle of a single class always gives a perfect matching of quota $N/3$.

A separated grid pair $u_a,u_{a+1}$ shares $v_a$ and lies on $C_a$. A separated pair $u_a,u_{a+t}$ shares $v_{a+t}$ and lies on $C_{a-1}$. If the shared column belongs to $X$, these cycles toggle its status between internal and external. Otherwise take the edge between the inside row and this outside column. Choose a six-cycle in our list containing that edge and the red edge of the inside row. Such a cycle always exists. At $u_j$ the red edge occurs with $v_j$ on $C_j$ and with $v_{j-1}$ on $C_{j-1}$. If the prescribed edge is itself red, either cycle works. The inside row then changes status, since at least one option is external and the two options have different colors.

Any one cycle can be charged only a bounded number of times. It must contain an inside row of the corresponding grid pair, or in the shared-column case contain both rows, and the grid degree is at most four. One residue class thus contains $\Omega(t)$ distinct charged cycles. Their status changes are independent on disjoint vertices. This proves the proposition.

Every such word also survives the quota LP test. In particular the width in Theorem A of Structure is $\Omega(\sqrt N)$ on these trees. This family also escapes Theorem B for any fixed parameters as $t$ grows. In the whole graph a ball of radius $r$ has at most $2(2r+1)^2$ vertices since each index reached differs from the center by $a+bt$ with $|a|,|b|\le r$. In a spectral piece the ball grows by a factor at least $1+\epsilon/6$ while its size is at most half the piece, by the cut bound and maximum degree three. Thus all spectral pieces have bounded size for fixed $\epsilon$. A logarithmic-width quotient would give a tree with these pieces as leaves and logarithmically many crossing edges per cut by the tree conversions in Structure. Such a tree has polynomially many words at every cut, contradicting the proposition.

The obstruction is to listing distinct words. It is no lower bound against algebraic compression or against algorithms compressing sets of words by their effect on the exterior.

## 2. A short constructive alternative on the entire rotation family

For a shift $t$ and counts $k,l$ on red edges and blue edges of shift $-1$, respectively, attainability is equivalent to
$$
        k,l\ge0,\qquad k+l\le N,\qquad tk-l\equiv0\pmod N .
$$
Necessity follows by summing displacements. This is the three-line circulant support condition of [Loehr, Warrington and Wilf](https://arxiv.org/abs/math/0312350), after reindexing. Here is a direct construction that also works for some noncommuting permutations.

Index a bipartite graph by a common finite set on both shores. Assume three available matchings, identity and permutations $A,B$. Suppose there is a function $\phi$ from the index set into $\mathbb Z/N$ with
$$
   \phi(A(i))=\phi(i)+l,\qquad
   \phi(B(i))=\phi(i)-k .
$$
Take $N$ to be the order of the index set. With representatives from zero to $N-1$, use $A$ on the first $k$ residues, $B$ on the next $l$ residues and identity elsewhere. The first two image intervals are $[l,k+l)$ and $[0,l)$, hence form a partition with the unchanged residues. Each fiber is carried bijectively to its image fiber. The fiber sizes are constant on each residue class modulo $\gcd(k,l,N)$ because the two translations generate exactly the multiples of this gcd. Thus the three intervals contain exactly $k,l,N-k-l$ indices. Such a $\phi$ can be found or ruled out by propagating differences on each connected component, with arithmetic modulo $N$.

For the shift instance take $\phi(i)=ki\bmod N$, $A(i)=i+t$ and $B(i)=i-1$. This proves sufficiency. In particular a query for just $k$ is answered by checking the least nonnegative residue of $tk$ against $N-k$. The general propagation test is only sufficient outside the shift setting.

More generally suppose $A,B$ commute and the subgroup they generate is transitive. Let
$$
          \Lambda=\{(s,t)\in\mathbb Z^2:A^sB^t=1\}.
$$
The action is regular, since fixing one point then fixes the orbit. Consequently $\Lambda$ has index $N$. A perfect matching of counts $k,l$ implies $(k,l)\in\Lambda$, by identifying the index set with the abelian quotient and summing all displacements there. Conversely given $(k,l)\in\Lambda$, prescribe $\phi(A^sB^t(i_0))=sl-tk\bmod N$. This is well-defined because the determinant of any two elements of an index-$N$ sublattice of $\mathbb Z^2$ is a multiple of $N$, as seen in a lattice basis. The propagation construction applies. For several orbits combine the separate two-count tables by convolution. There are only polynomially many entries and witnesses, and one may replace each table entry by the red score when the three colors have constant scores.

## 3. Checks on the reduction and earlier parameters

These checks concern the mathematical mechanisms, independent of any accompanying experimental files.

**[Single permutation](../AtlasStructuralReductions/Graphs.md).** For positive red count the chord bits determine the matching uniquely when the selected endpoints alternate, by matching the even residual paths. For red count zero there are two blue matchings. In the binary-tree packing construction a traversal must use the central path of its gadget, so every used index has one predecessor and one successor. The doubled length is $2(sd+k)$ for $s$ used indices and $k$ red choices. For $s<n$ one has $sd+k\le(n-1)(d+1)<nd$. Thus the target range forces full use of the source indices.

The final completion uses $w\ge12$ lanes and $L=2T+3$ layers in that notation. The shifted arcs used in consecutive exchanges of heads are distinct. Each layer has at most one horizontal arc after the exchanges, so a directed cycle using a new vertex must reach the final layer from layer zero or one before returning. The forward step bound of two forces at least $\lceil(L-2)/2\rceil=T+1$ steps. In checking strong connectivity after one deletion, the internal ordinary shifts of each lane are lost on at most one class of layer indices modulo three. Two consecutive desired shifts therefore still have a class of starts available to bypass a damaged lane, with several choices avoiding the deleted vertex. The exceptional final swap puts the former base exit at $(1,2)$ and gives the first vertex of lane $w-1$ an entry from lane one. These changes do not disturb the intact directed lane cycles. For a base deletion the subdivision property supplies two distinct one-step neighbors with exits or entries whenever either is needed. For a layer deletion at most one base exit and at most one base entry are lost, and a retained exit into the damaged lane has a lane-changing continuation. This confirms the single-deletion argument behind the strict Hall property. Nothing in that argument bounds the expansion constant away from zero.

**[Positive gap and walks](../AtlasPermutationMatching/Blocks.md).** In a minimum-cost assignment the shortest-distance potentials make the reduced costs nonnegative integers. Contracting zero-cost strongly connected components leaves no zero-cost cycle among the external arcs, including positive internal arcs treated as loops. A simple quotient cycle lifts because each block is visited once and contains a zero path between the required local endpoints. For a balanced external set with repeated block visits this argument no longer suffices. The local deletion test on its actual row and column labels is necessary and sufficient. When that test passes the local bijections of incoming and outgoing arcs are auxiliary orderings, counted by $\prod_v d_v!$ independently of internal perfect matching multiplicities.

The [short-walk summation](../AtlasPermutationMatching/Algorithms.md) retains separate arc occurrences after vertex identifications. The local partition identity restores the prescribed weight on each true host fiber even when different pattern vertices have the same image. The length argument is applied to each contributing pattern via a witnessing map. Subdivision length $(n+1)h_e+1$ is positive even on zero-length arcs. A feedback arc set of the subdivided pattern can be pulled back by deleting each original occurrence containing a cut. The feedback bound controls the number of strands for fixed length ratio. The number of host identities stored per strand remains bounded, but the exponent depends on the ratio. This is not a polynomial guarantee when the ratio grows.

**[Order](../AtlasPermutationMatching/Order.md) and [exchange](../AtlasPermutationMatching/Exchange.md).** In a linear endpoint scan each chord coefficient is a signed interval. Differences at adjacent positions of a chord order are exactly the coefficients of the retained internal prefixes. The total variation bound summed over all scan gaps is $4N$. Every adjacency consumes at least four units and those outside the paired-distance-two graph consume at least six, since a chord avoids adjacent endpoints on the blue cycle. This yields the stated factor-three bound on prefix pieces. It does not imply that a bounded number of pieces exists.

For fixed totals the signed-pair potential argument first takes half the difference of opposite shortest-path potentials. Tight edges between half-integral nodes give the only nontrivial rounding implications. A component containing opposite nodes would give two odd-weight tight walks in opposite directions of total weight zero, excluded by the parity test. Conversely violation of that test with no negative cycle must have total weight zero since the sum is even. In the two-sheet lift the reachability case uses shortest distances and the unreachable case allows shifting unreachable potentials upward since no edge leaves the reachable set. These checks justify the projection for fixed parities. They leave the number of integer totals as a parameter.
