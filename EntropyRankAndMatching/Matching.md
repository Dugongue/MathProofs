# Exact Matching at the half-degree threshold and in sparse random graphs

16 December 2026

## Results

In a finite simple graph, assign each edge an integer cost in $\{0,\ldots,W\}$ for fixed $W\ge1$. The **spectrum** is the set of total costs of perfect matchings. Exact Matching asks for membership in this spectrum when red edges cost one and blue edges cost zero. We compute the entire spectrum and one matching at each attained cost.

**Theorem 1.** For every fixed nonnegative integer $c$, there is a deterministic polynomial-time algorithm for each of these classes.

* General graphs on $n$ vertices of minimum degree at least $n/2-c$.
* Balanced bipartite graphs on two sides of size $n$ of minimum degree at least $n/2-c$.

For every fixed $0<\gamma<1$ the same task on graphs of minimum degree at least $n/2-n^\gamma$ is polynomial-time equivalent to the unrestricted task, separately in each setting. The hardness direction preserves exact costs even for $W=1$.

**Theorem 2.** Fix $0<\varepsilon\le1$ and $0<\eta<1/2$. Suppose $p\ge n^{-1+\varepsilon}$. With probability tending to one the random graph $G(n,p)$ has the following property. One deterministic polynomial-time algorithm is correct simultaneously on **all spanning subgraphs** of minimum degree at least $(1/2+\eta)pn$, for **all edge cost assignments** as above. The same holds for the independent bipartite model $G(n,n,p)$ with $n$ the side size. In particular both random graphs themselves are covered with high probability. The algorithm has a polynomial time bound on every input.

In the random graph result only the uncolored host is random. The deletions, costs and requested target can be chosen after seeing the host. The exponents in the algorithms can be very large. No algorithm for unrestricted graphs follows here.

### Comparison

[El Maalouly, Haslebacher and Wulf, STACS 2024](https://doi.org/10.4230/LIPIcs.STACS.2024.33) obtain deterministic algorithms under several structural assumptions and a bound $n^{O(\log^{12}(n)p^{-12})}$ on $G(n,p)$ with high probability over the graph, uniformly over colorings. See also [the full paper, Section 3](https://arxiv.org/abs/2401.03924). Theorem 2 improves this to polynomial time in the indicated range and permits adversarial deletions. Theorem 1 is a worst-case degree result, allowing large independent sets and large missing bipartite subgraphs. [Goel](https://arxiv.org/abs/2612.04427) reports a subexponential algorithm on unrestricted graphs. We do not use a circuit lower bound.

Our proof first describes a sufficient condition on augmenting paths. Interpolating two matchings by moving one exposed vertex gives bounded jumps. A bounded collection of disjoint cycles absorbs the jumps in the correct residue. Two edges suffice to certify leaving the optimal face, which handles the ends of the spectrum. Failure of a short augmentation at the degree threshold reveals a cut where the problem separates.

## 1. The first and last few costs

We use two classical ingredients, the deterministic polynomial algorithm for minimum-cost perfect matching and Edmonds' perfect matching polytope theorem. See [Schrijver, Chapter 5, in particular Corollary 5.6a](https://sites.math.washington.edu/~vinzant/teaching/514/Schrijver.pdf) and [Edmonds, Maximum Matching and a Polyhedron with 0,1-Vertices](https://doi.org/10.6028/jres.069B.013).

**Lemma 3.** In any graph with a perfect matching, if $X$ is a nonminimum perfect matching, some one or two edges of $X$ are contained together in no minimum perfect matching.

**Proof.** Let $y$ be the average of all minimum perfect matchings, viewed as incidence vectors. Suppose each one or two edges of $X$ can be included in some minimum matching. Then $X$ is zero wherever $y$ is zero. For any odd vertex set $S$ with $y(\delta(S))=1$, every minimum matching crosses the cut exactly once, since each crosses at least once. Thus $X$ also crosses exactly once, as two of its crossing edges could never occur together in a minimum. All the tight nonnegativity and odd-cut constraints at $y$ remain tight at $X$. Both satisfy the degree equations. By the polytope theorem $y+t(y-X)$ is feasible for all sufficiently small $t>0$, since the finitely many other inequalities have slack. Its cost is below the minimum, a contradiction. $\square$

Consequently for any fixed $q$ one can obtain all costs within $q$ of the minimum by enumerating sets of at most $2q$ forced edges and taking one minimum matching subject to each feasible choice. Indeed for any target witness $X$ in this range, if the current constrained minimum is too low, apply Lemma 3 on the residual graph after deleting the ends of already forced edges. Adding the indicated one or two edges of $X$ raises the minimum by at least one while keeping $X$ feasible. After at most $q$ iterations the constrained minimum equals the target. Replace costs by $W$ minus costs for the upper end.

## 2. Short augmentations and bounded cost steps

Let $L\ge1$ be odd. Say a graph has property $A(L,B)$ if after deleting any at most $B$ vertices, every matching leaving exactly two vertices exposed has an augmenting path of length at most $L$. In the bipartite version require the deletion to leave equal sides. All uses below in a bipartite graph delete equal numbers on both sides. Augmenting a matching means switching the edges of a simple alternating path between the exposed vertices.

**Lemma 4.** In any graph satisfying $A(L,0)$, any two perfect matchings can be joined by a polynomially constructible sequence of perfect matchings with consecutive symmetric differences of size at most $2L+2$.

**Proof.** The difference of the two matchings is a union of disjoint alternating cycles. Switch them in order. To switch a cycle, first drop one old edge. From one exposed endpoint insert the next new edge and drop the old edge at its other end, moving the exposure two steps. Continue until a final new edge closes the cycle. This gives a sequence with zero or two exposed vertices and consecutive symmetric differences of size at most two. Replace every deficient term independently by an augmentation of length at most $L$. It is crucial to keep the original deficient terms for constructing subsequent ones. The triangle inequality for symmetric difference gives the claim. A bounded search finds each path. $\square$

Put $d=L+1$ and $D=Wd$. Call a simple even cycle of length at most $2d$ a short cycle. Its **change** is the absolute cost difference of its two alternating edge sets. Every step in Lemma 4 has absolute cost change at most $D$, and its signed change is a signed sum of changes of short cycles.

**Lemma 5.** For every fixed $L,W$ there is a constant $B$ such that the spectrum problem is solvable in deterministic polynomial time on graphs with $A(L,B)$. On every input the procedure either gives the exact answer or produces a deletion and a matching witnessing failure of $A(L,B)$.

**Proof.** The constants below depend only on $L,W$. Let $h=D+1$ and $T=4dhD$. Define $r_0=0$ and
$$
 r_{i+1}=r_i+2d(r_i+T+2h),\qquad
 B=2r_D+2T.
$$
First remove a bounded set $R$ of vertices, initially empty, to separate rare and abundant cycle changes. In the graph outside $R$, for each positive change $j\le D$ still present, greedily pack vertex-disjoint short cycles of that change, stopping at $|R|+T+2h$ cycles or when the packing is maximal. If a packing stops below this threshold, add all its vertices to $R$ and restart. This destroys that change permanently by maximality. Thus there are at most $D$ restarts and $|R|\le r_D$. Short cycles are enumerable in polynomial time. At termination retain the large packing for each surviving change. Write $J$ for the set of surviving positive changes.

Enumerate every possible matching $F$ covering $R$ with all its edges incident to $R$. For each branch let $H$ be the induced graph after deleting all endpoints of $F$. This deletes at most $2|R|$ vertices. Ignore the branch if $H$ has no perfect matching. Every full matching occurs in a branch and costs are translated by the cost of $F$.

Each retained packing loses at most $|R|$ cycles to partners of $R$. In $H$ choose $2h$ cycles of each change in $J$, disjoint even across changes, by considering changes in turn. At all stages there are at most $T$ previously chosen vertices, so the packing bounds suffice. Let $U$ be their union, of size at most $T$. Fix a matching on $U$ using the higher-cost pattern on half the cycles of each change and the lower on the other half. Call its cost $b_0$. Independent switches realize every cost
$$
 b_0+\sum_{j\in J} m_j j,\qquad |m_j|\le h,\quad m_j\in\mathbb Z .
$$

If $J$ is empty, Lemma 4 in $H$ implies all matching costs coincide. In this case it suffices to check equality of the maximum and minimum and, if it fails, run Lemma 4 on those two matchings. Some attempted augmentation must fail.

Otherwise put $g=\gcd J$. All perfect matchings of $H$ have the same cost modulo $g$ by Lemma 4, assuming the augmentation property. The reserve on $U$ can realize any adjustment $z$ divisible by $g$ with $|z|\le D$. Indeed for $a\in J$, walk from zero to $z\bmod a$ by adding elements of $J$ in $\mathbb Z/a$. This is possible because the generated semigroup is the subgroup of multiples of $g$, and a shortest walk has at most $a-1$ steps. The sum $s$ of these steps in the integers satisfies $0\le s\le(a-1)D$. A shortest walk never uses $a$, so adjust by $(z-s)/a$ copies of $a$ with the appropriate sign. The absolute number needed is at most $D$ since $|z-s|\le a D$.

For the failure-certificate assertion on inputs without the promise, we explicitly verify the common residue before relying on it. This one safeguard uses [Silina, Theorem 1.1](https://arxiv.org/abs/2511.03863), which gives a polynomial-time lattice basis of perfect matching vectors consisting of perfect matchings for a matching covered graph. Delete edges lying in no perfect matching, testing by forcing each in turn. Each remaining connected component is matching covered, and a single edge can be handled directly. Check that the costs of all basis matchings within each component agree modulo $g$. This suffices since a perfect matching is an integral combination of these vectors whose coefficients sum to one by the degree equation at any vertex. If two basis costs disagree, extend them identically on the other components and run Lemma 4 between them. Some attempted augmentation must fail. This test is unnecessary for the promised algorithm. For $g=1$ it is vacuous.

Let $\ell,u$ be the minimum and maximum costs on $H$. Starting with a matching at either extreme, delete $U$ and retain all matching edges outside $U$. At most $T$ vertices remain exposed. Pair them arbitrarily, respecting the sides in the bipartite case. Augment one pair at a time, temporarily deleting the still-exposed vertices other than the current pair. The number of vertices deleted from the original graph is at most $2r_D+2T$. After repairing all pairs restore $U$ with the fixed pattern of cost $b_0$. The new total cost differs from the original by at most
$$
 q = WT(L+2),
$$
since at most $T$ original edges were removed, at most $T/2$ paths of length at most $L$ were switched and at most $T/2$ edges were put back inside $U$.

Connect the two repaired matchings on $H-U$ by Lemma 4, keeping the fixed pattern on $U$. For any target in $[\ell+q,u-q]$ with the correct residue, the sequence starts at or below the target and ends at or above it. Its first term at or above the target differs by at most $D$. Correct this difference by the reserve. Lemma 3 covers every target within $q$ of either extreme, including the case of overlapping strips.

All uses of short augmentation explicitly search for the paths. If one cannot be found, return the deletion and the deficient matching instead. The residue safeguard ensures that every other return of the algorithm is exact. All packings, forced sets, cycles, and augmentations require polynomial time for fixed $L,W$. $\square$

Thus in each branch the spectrum has a single residue and fills that residue throughout a constant-width trimming of its range. The result allows many different residues across the original branches.

## 3. A five-edge obstruction at the half-degree threshold

**Proof of Theorem 1.** Handle odd order in the general case directly. Apply Lemma 5 with $L=5$. If a spectrum is returned we are done. Otherwise let $H$ denote the graph after the certified deletion, $M$ the matching with exposed vertices $x,y$ and $N$ neighborhoods in $H$. In the general case write $m=|V(H)|$, and in the bipartite case write $m$ for the side size of $H$. Then $\delta(H)\ge m/2-C$ for a constant $C=c+B$. Bounded orders below any fixed cutoff may always be handled by enumeration.

Since $xy$ is absent, define
$$
 A=M(N(x)),\qquad B'=M(N(y)),
$$
using $M$ to send each matched vertex to its partner. Each set has size at least $m/2-C$. There is **no edge between** $A$ and $B'$. Indeed if $a\in A,b\in B'$ are matched together, $x,b,a,y$ is an augmenting path. Otherwise an edge $ab$ gives the augmenting path $x,M(a),a,b,M(b),y$ of length five, whose internal vertices are distinct. Both contradict the certificate.

In each case below the smaller residual instances need only satisfy a strict density margin, say minimum degree at least $3/4$ of their order or side size respectively. For sufficiently large instances this implies $A(3,B_3)$ with $B_3$ the constant of Lemma 5 for $L=3$. Indeed after the allowed deletions either $x,y$ are adjacent or $M(N(x))$ intersects $N(y)$ by the two sizes, giving an augmenting path of length three. Thus we can solve these residual instances without any further structural decomposition.

**Bipartite case.** Take $x$ on the left, so $A$ is on the left and $B'$ on the right. Regard the same empty rectangle in the original graph on sides of size $n$. Both sets have size $n/2+O(1)$ by their lower bounds and the minimum degree. In every perfect matching exactly $n-|A|-|B'|$ edges go from the complement of $A$ to the complement of $B'$. If this quantity is negative reject. Otherwise enumerate these constantly many edges, deleting their endpoints and forbidding further such edges. Two balanced pieces remain. The vertices of $A$ miss only $O(1)$ possible neighbors in their piece, and the same holds for $B'$ in the other piece.

Here and below use the following observation. In a balanced graph on sides of size $s$ with each vertex on one side missing at most $K$ neighbors, at most $8K$ on the other side can have degree below $7s/8$, by counting missing pairs. Enumerate the edges matching these exceptional vertices and delete their ends. The remaining graph has minimum degree at least $3/4$ of its new side size for sufficiently large $s$. This solves both pieces. Combine their cost lists by addition, retaining witnesses.

**General case with disjoint sets.** If $A\cap B'=\varnothing$, at most $O(1)$ original vertices lie outside $A\cup B'$. Enumerate the matching edges covering them and delete their ends. The remaining parts of $A,B'$ have no edges between them. Each has size $n/2+O(1)$ and internal minimum degree at least $n/2-O(1)$ by the original degree bound. Solve the pieces independently as above.

**General case with overlap.** If $A\cap B'\ne\varnothing$, a vertex in the intersection has no neighbors in $A\cup B'$. Thus $|A\cup B'|\le n/2+c$. The intersection $I$ is independent and has size at least $n/2-O(1)$. If $|I|>n/2$ there is no perfect matching. Otherwise exactly $n/2-|I|$ matching edges lie wholly outside $I$. Enumerate them, delete their ends and forbid any others there. This leaves a balanced bipartite problem with all but $O(1)$ possible neighbors present for each vertex of $I$. Use the observation above.

**Avoiding the lattice-basis input.** There is also a direct way to implement this degree theorem using just the promised part of Lemma 5 and classical matching algorithms. Run that procedure without the residue safeguard, keeping only verified witnesses. In parallel try the three structural decompositions independently. They can be found by enumeration if a bounded deletion and a failed length-five augmentation exist, whether or not the first procedure actually encounters the failure.

Indeed set $K=c+2B+1$, so the two sets in a failure have size at least $n/2-K$ each. In the bipartite case, for any $a\in A$, the original nonneighbors of $a$ on the other side contain $B'$ and have size at most $n/2+c$. Try every vertex and delete up to $K+c$ elements of its nonneighbor set. Do this independently on both sides to guess the rectangle. In the disjoint general case enumerate the at most $2K$ vertices outside $A\cup B'$ and the components after their removal. Each of $A,B'$ induces a connected graph for large $n$ by the internal degree bound, so the two parts are recovered. In the overlap case $|I|\ge n/2-2K-c$. For any $i\in I$ the set of original nonneighbors of $i$, including $i$, contains $I$ and has size at most $n/2+c$. Delete at most $2K+2c$ elements to guess $I$. Check the required separation or independence conditions and the final strict density margin before solving any guessed pieces. Use exhaustive search for bounded orders. Take the union of verified witnesses from all procedures. If the augmentation property holds, the first procedure is complete. If it fails, some enumerated decomposition is complete.

Finally, for an arbitrary graph on $s$ vertices add two sets of size $t$ with all edges between the two sets. Join the first set to all original vertices and give the second no other neighbors. Every perfect matching uses all first-set vertices to match the second set. With all new costs zero, the spectrum is unchanged. Minimum degree is at least $t=n/2-s/2$ where $n=s+2t$. For a balanced bipartite instance of side size $s$, add one such forced pair of sets in each orientation. Connect the first set of each pair to the original opposite side. Again the new side size is $n=s+2t$ and minimum degree at least $t$. Choose $t$ a polynomial in $s$ with $n^\gamma\ge s/2$. Matchings lift and project directly. $\square$


## 4. Short augmentations after adversarial deletions

**Proof of Theorem 2.** The following argument uses the same symbols for both random models. For a bipartite graph a set to be expanded lies on one side and its neighbors lie on the opposite side. In the general model all sets lie in the full vertex set. Choose
$$
 r=\lceil 4/\varepsilon\rceil,\qquad L=4r+3,\qquad
 s=\lceil n^{1-\varepsilon/2}\rceil,\qquad t=n^{\varepsilon/4}.
$$
Let $B$ be the constant from Lemma 5. Write $e^*(X,Y)$ for the number of ordered adjacent pairs from $X$ to $Y$, so an internal edge of $X\cap Y$ is counted twice. Let $\rho=\eta/(40r)$.

We need two host properties, which hold with high probability.

1. For $1\le |X|\le s$ and $|Y|\le t|X|$ one has $e^*(X,Y)<\rho pn|X|$.
2. For $|X|=s$ and $|Y|\le(1/2+\eta/2)n$ one has $e^*(X,Y)<(1/2+3\eta/4)pns$.

For the first property put $a=|X|$. The count is bounded by twice a binomial variable with at most $a|Y|$ trials and mean at most $pat s=O(pan^{1-\varepsilon/4})$. This uses distinct unordered edges as trials. By the elementary binomial tail bound $\Pr(Z\ge k)\le(e\,\mathbb EZ/k)^k$ above the mean, failure for a fixed pair has probability at most $\exp(-\Omega(pna\log n))$. The number of choices for each $a$ is at most $\exp(O(ta\log n))$. As $pn\ge n^\varepsilon$ the sum of failure probabilities tends to zero.

For the second property the expected count is at most $(1/2+\eta/2)pns$. It is a sum of independent Bernoulli variables with coefficients one or two. The upper tail for an additional $(\eta/4)pns$ is $\exp(-\Omega_\eta(pns))$. Indeed for any such centered sum with uncentered expectation $\mu$, the log moment generating function at $0<\lambda\le1/2$ is at most $2\mu\lambda^2$, using $e^z-1-z\le z^2$ for $0\le z\le1$. Take a sufficiently small positive constant $\lambda$ depending on $\eta$. Since $pns\ge n^{1+\varepsilon/2}$, this pays for all $\exp(O(n))$ pairs of sets. The usual one-vertex lower tail bound also implies that the host itself meets the degree requirement with high probability. Explicitly a vertex has mean degree at least $(n-1)p$, so the failure probability at any one vertex is at most $\exp(-\Omega_\eta(pn))$.

Fix such a host and any permitted spanning subgraph. Delete at most $B$ vertices and fix any matching $M$ leaving just $x,y$ exposed, on opposite sides in the bipartite case. In the remaining graph $H$ the minimum degree is at least $(1/2+7\eta/8)pn$ for sufficiently large $n$. Every $s$-set has more than $(1/2+\eta/2)n$ neighbors by property 2, applying it with $Y$ the full neighbor set in $H$.

Assign each edge of $M$ independently to one of $2r$ layers with probability $\eta/(8r)$ per layer, leaving it unassigned otherwise. Both endpoints get the same assignment. There exists a choice with the following two features.

* At most $\eta|M|/2$ edges are assigned to layers in total.
* Every vertex has at least $\rho pn$ neighbors in the endpoints of each layer.

The first follows with high probability from the binomial upper tail since the mean is $\eta|M|/4$. For the second the expected number of neighbors per layer is at least $(\delta(H)-2)\eta/(8r)>2\rho pn$ for large $n$. Again the contributions are independent with coefficients at most two. The lower tail below half the mean is exponentially small in $pn$, by the same moment argument with negative exponent. Sum over vertices and layers. This probabilistic choice is used only to prove existence for fixed $H,M$. No union bound over subgraphs or matchings is required.

Starting at $x$, use layers $1,\ldots,r$ in order. At each layer move by an edge to a vertex of that layer, then by its matched edge to its partner. The paths are simple and alternating because no layer is revisited. If the current set of reachable endpoints contains $a\le s$ chosen vertices, their next-layer neighbors number more than $ta$ by property 1 and the per-layer degree. Taking partners preserves cardinality. Thus after $r$ layers one can reach at least $s$ vertices, since $t^r\ge n$ and a set already reaching $s$ may be truncated to $s$ before the next step. Starting at $y$ do the same with layers $r+1,\ldots,2r$. The two systems of paths are disjoint.

Choose $s$ endpoints on each side of the construction. Each set has more than $(1/2+\eta/2)n$ neighbors. Discard the two exposed vertices and all layer vertices from each neighbor set. In the general graph this removes at most $2+\eta n/2$ vertices, and in the bipartite graph at most that many on each relevant side. Both remaining sets have size greater than $n/2-2$ and, more precisely, greater than half the size of the remaining pool of unassigned matched vertices (per side in the bipartite case). To see the latter, if $u$ layer vertices lie in the relevant ground set, at most $u+2$ were discarded and the pool has size at most $n-u$. The excess over half the pool is at least $\eta n/2-u/2-2>0$.

Taking the partners of the first remaining set therefore meets the second. This gives a bridge of three edges using one unassigned matched pair, between an endpoint reachable from $x$ and one reachable from $y$. The paths and bridge concatenate to a simple augmenting path of length $4r+3$. In the bipartite case the even-length paths end on the same sides as their respective starting vertices, so the partner intersection takes place on the correct side.

This proves $A(L,B)$ simultaneously for all permitted subgraphs. Lemma 5 now applies. On a host failing the hypothesis, a failure certificate may be treated as a report that the algorithm has no conclusion. To give a total decision procedure with the stated high-probability guarantee, output a fixed answer in that case. $\square$

## 5. Scope

The interpolation sequence does not require an exact-matching oracle. Ordinary minimum and maximum matching suffice for the endpoint strips, and the polynomial construction of a perfect matching lattice basis is optional for both main theorems. It gives the additional failure-certificate guarantee in Lemma 5. The width $q$ and the number of exceptional vertices are constants only because $W,L$ are fixed. On unrestricted graphs even a cycle with one matching edge deleted can require an augmenting path of length linear in the order. The padding in Theorem 1 explains why simply relaxing the degree hypothesis past a polynomial deficit would confront the full problem. The constants are designed for a proof of polynomial complexity and have not been optimized.
