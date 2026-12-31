# A space saving from average growth of neighborhoods

We use the network model and, where indicated, Proposition 55 of M. Cheraghchi and J. Lyu, [Deterministic Space Simulations of Nondeterministic and Randomized Multitape Computation](https://hexagonmath.org/pdf/2612.12960v1). This gives a sufficient condition related to their §11 questions about contraction and the logarithmic saving.

Write $L=\lceil\log_2(2+H)\rceil$. Take an integer tensor network with $O(\sqrt H)$ vertices and wires and incident width $O(\sqrt H)$ at each vertex. Width is the number of bits used by a wire index. Assume the wire list is available and one table entry can be evaluated modulo any given prime of $O(L)$ bits in $O(H^{3/4})$ space. Work with the undirected simple support graph for distances, retaining all multiplicities and widths for contraction.

## A single radius suffices

**Theorem.** Allow a specified set of exceptional wires of total width $E$. Remove them for measuring distances only. Suppose at some integer $1\le R\le H$ the remaining graph on $v>0$ sites satisfies

$$
\frac1v\sum_z |B(z,2R)|\le H^{1/8}.
$$

Then the network value modulo the prime can be obtained deterministically in space

$$
O\left(H^{9/10}+\frac{E}{\sqrt L}+\frac{H\sqrt L}{R}\right).
$$

No order on the vertices is required. The radius and exceptional list may also be found by enumeration given the desired bounds.

**Partition.** Call a vertex bad if $|B(z,2R)|>H^{1/4}$. At most $vH^{-1/8}$ are bad, so all their incident widths sum to $O(H^{7/8})$. Isolate them as singletons and work on the induced good graph, in which distances can only increase.

Choose a uniformly random permutation of the good vertices and an independent uniform integer $j$ in $[1,R]$. Assign each vertex to the first center in its closed radius-$j$ ball. Each class lies inside a radius-$R$ ball and has at most $H^{1/4}$ vertices. For an edge $xy$, the first center in the union of the two balls is uniform there. It assigns both endpoints together if in the intersection. Writing $b_i=|B(x,i)|$ in the good graph, the probability of separation conditional on $j$ is at most

$$
1-\frac{b_{j-1}}{b_{j+1}}
\le \log b_{j+1}-\log b_{j-1}.
$$

Indeed the intersection contains the smaller ball about $x$ and the union lies in the larger. Summing telescopes and gives separation probability $O(L/R)$. Linearity with wire widths therefore gives a partition with total crossing width

$$
W=O(E+H^{7/8}+HL/R).
$$

Only the existence argument used probabilities. Enumerate permutations and radii and retain a minimum-width partition, computing balls by breadth-first search. All lists, distances, counters and the best assignment fit in $O(\sqrt H L)$ bits. The same bound covers enumerating subsets of the wire list and checking the size hypothesis by integer comparisons.

**Contraction.** Collapse each class, absorbing all internal wires by summation. The total incident width of the original vertices in one class is $O(H^{3/4})$. Given its external indices, enumerate internal strings, multiplying entries and summing modulo the prime. This uses $O(H^{3/4})$ bits and leaves a table with incident width at most $H^{4/5}$ for large $H$. The new network has $O(\sqrt H)$ sites and wires and total width at most $O(H)$. [Proposition 55](https://hexagonmath.org/pdf/2612.12960v1#page=54) now gives the stated result by adding $O(H^{9/10}+W/\sqrt L)$ space. Without that proposition, direct enumeration of all crossing indices gives the independent bound $O(H^{7/8}+E+HL/R)$.

## Consequences

Suppose the average ball size at radius $s$ is at most $2^{C s^\alpha}$ for fixed $C>0$ and $0<\alpha<2/3$. Choose $R$ of order $L^{1/\alpha}$ with a sufficiently small constant. The theorem gives

$$
O\left(\frac{H}{L^{1/\alpha-1/2}}+\frac{E}{\sqrt L}\right).
$$

For $E=o(H/\sqrt L)$ this is $o(H/L)$. At $\alpha=1/2$ and $E=0$ the saving is $L^{3/2}$. If the average is $O((1+s)^D)$ for fixed $D\ge1$, taking $R$ a small constant times $H^{1/(8D)}$ gives a power saving for $E=0$ even by direct enumeration.

For an integer total in $[0,2^H]$ the same bounds apply to a requested bit, also for a sum over networks enumerable in $O(\sqrt H L)$ space with uniform hypotheses. For completeness, use the first $H+1$ odd primes, each of $O(L)$ bits by the prime number theorem. Compute residues one prime at a time. For their product $Q$, set $Q_i=Q/p_i$, choose $0<u_i<p_i$ with $u_iQ_i\equiv1\bmod p_i$, and let $a_i$ be the total residue. Then $S=\sum a_i u_i Q_i$ differs from the desired total by $tQ$ with $0\le t<\sum p_i$. Find the largest such $t$ with $tQ\le S$ by comparisons from high bits down. Balanced sum and product trees supply individual bits by regenerating the children, scanning from low columns and carrying $O(L)$ bits per level. All integers have $O(HL)$ bits. The $O(L)$ levels need $O(L^2)$ extra space, with only one residue computation live at a time. This is the bit reconstruction of [§7.4](https://hexagonmath.org/pdf/2612.12960v1#page=30).

In particular take the fixed-code verifier in Corollary 5 and the segment records in Lemma 8 of the same preprint. Its horizon $H$ is a fixed multiple of the path cutoff $T$. Boundary states and head positions for $O(\sqrt H)$ segments use $O(\sqrt H L)$ bits. The record networks have bounded degree, $O(\sqrt H)$ wires of width $O(\sqrt H)$ and local space $O(\sqrt H+L)$. **If the ball hypothesis holds uniformly for the enumerated records**, the improved bound therefore holds for the accepting-path bits and all equal counts in this package. A zero record may be skipped only if identified within budget. A condition only on accepting histories would not justify the enumeration bound. Nothing in the multitape model alone is used to infer the ball hypothesis.
