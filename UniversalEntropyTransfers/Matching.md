# Exact Matching with a dense fractional matching

## 1. Results

Write $N$ for the number of vertices of a finite simple graph, possibly nonbipartite. Each edge has an integer cost in $[0,W]$. The spectrum consists of the costs of all perfect matchings. Red and blue edges with costs one and zero give Exact Matching. We compute the spectrum and a witness for each member.

**Theorem 1.** Fix positive constants $\alpha,W$ and a nonnegative constant $h$. There is a deterministic polynomial-time algorithm on every graph admitting edge weights $w_e$ with
$$
 0\le w_e\le 1/(\alpha N),\qquad
 \sum_{e\ni v} w_e\le 1,\qquad
 \sum_v\left(1-\sum_{e\ni v}w_e\right)\le h.
$$
The weights can be found by linear programming. There is no positivity requirement on individual edges, and no odd-set condition.

In particular the algorithm works on every graph **containing a spanning regular subgraph of degree at least $\alpha N$**, even with arbitrary additional edges. Give the regular edges weight reciprocal to the degree and all others weight zero. The same conclusion holds for a bounded number of exceptional vertices outside the regular subgraph. The result includes all dense regular graphs, even with large independent sets, bottlenecks and almost bipartite components.

More quantitatively put $1\le d\le N$ for the denominator in the weight cap $1/d$, $R=N/d$, and $h$ for total deficit. For $W\ge1$ the running time apart from polynomial input processing is bounded by
$$
 (N+W+2)^{(1+h)(1+W)^{O(1)}2^{O(R)}} . \tag{1}
$$
For instance a spanning regular graph of degree $\Omega(N/\log\log N)$ suffices for quasi-polynomial time at bounded costs. A second theorem below shows that for any fixed $0<\gamma<1$, a polynomial algorithm for regular graphs of degree at least $N^{1-\gamma}$ would give one for unrestricted graphs. This reduction holds separately in the bipartite setting and preserves binary costs.

[El Maalouly, Haslebacher and Wulf, STACS 2024](https://doi.org/10.4230/LIPIcs.STACS.2024.33) treat other dense families, including bounded neighborhood diversity and exclusion of a complete bipartite hole of fixed size. They also give a quasi-polynomial guarantee for random graphs of constant edge probability. [Goel](https://arxiv.org/abs/2612.04427) reports a general deterministic subexponential bound. Neither is needed here. Our result concerns structural hypotheses and does not settle unrestricted Exact Matching.

The method combines short augmentations and cost interpolation with a decomposition into subproblems whose spectra are joined by adding costs. The key point is to **find a bounded interface from a failed augmentation**. A short directed walk need not lift to a simple alternating path. We retain enough alternative paths to avoid repeated matching edges. A fractional estimate then controls the number of disjoint edges crossing the interface, even if those edges have zero weight. Notice that $w_e$ is unrelated to the cost of $e$.

## 2. An algorithm with a failure certificate

We use deterministic polynomial-time minimum-cost perfect matching, [Edmonds' perfect matching polytope theorem](https://doi.org/10.6028/jres.069B.013), and [Silina's lattice basis theorem, Theorem 1.1](https://arxiv.org/abs/2511.03863). The last is used to verify residues without a promise.

**Lemma 2.** For odd $L\ge1$ and integer $W\ge1$ there is a bound $B=\operatorname{poly}(L,W)$ and a deterministic algorithm taking time $(N+W+2)^{\operatorname{poly}(L,W)}$ with the following alternatives.

* It gives the exact spectrum with witnesses.
* It gives a set of at most $B$ vertices and, after their deletion, a matching exposing exactly two vertices with no augmenting path of length at most $L$.

In a balanced bipartite graph the deletion is balanced. We give details, in particular how to make $B$ polynomial.

**Extreme costs.** If a perfect matching $X$ is above minimum, one or two of its edges cannot be included together in any minimum matching. Otherwise let $y$ be the average of all minimizers. Each edge of $X$ belongs to the support of $y$. Every odd cut met just once by $y$ is met just once by every minimizer, hence also by $X$, since two edges of $X$ on it could not occur together in a minimizer. Thus all tight nonnegativity and odd-cut inequalities at $y$ are tight at $X$. By Edmonds' theorem $y+\epsilon(y-X)$ remains feasible for sufficiently small positive $\epsilon$, contradicting optimality.

Consequently to get every attainable cost within $q$ of minimum, enumerate sets of at most $2q$ forced edges and minimize subject to each. Given a target matching in that range, whenever the constrained optimum is still too low apply the preceding argument on the remaining vertices. Force at most two more target edges, raising the optimum by at least one. The enumeration includes the final set. For the upper end replace costs $c$ by $W-c$.

**Interpolation.** Between any two perfect matchings switch the alternating cycles of their difference in turn. On a cycle remove one old edge, then insert the next new edge and remove the old edge at its far endpoint, moving the exposure until the last new edge closes the cycle. Successive matchings differ by at most two edges and intermediate terms have just two exposures. Repair each intermediate term independently by an augmentation of length at most $L$, found by exhaustive search. If impossible, report the failure. Retain the original terms for moving the exposure. The repaired sequence has consecutive symmetric differences of size at most $2L+2$. Set $b=L+1$ and $D=Wb$. The absolute cost jump is at most $D$, and each signed jump is a signed sum of changes of even cycles of length at most $2b$, where change means the absolute difference of the two alternating costs.

**Disjoint cycles.** Set $a=D+1$, $T=4baD$. In the current graph pack disjoint cycles of each positive change $j\le D$ occurring among these short cycles, separately by change, greedily to maximality or until $T+2a$ are obtained. If some present change has a smaller maximal packing, branch immediately on all matching edges covering its vertices. Enumerate sets consisting just of edges incident with those vertices, requiring each such vertex to be covered once and all edges to be disjoint. Delete both endpoints of the fixed edges. Repeat the packing procedure from scratch. Maximality destroys that change on the residual graph. No change can reappear, so the total number deleted on a branch is at most $B_0=4bD(T+2a)$. This immediate conditioning avoids the cost of preserving earlier packings through later deletions.

At a leaf $H$ keep the fixed cost for the final translation. Handle a graph without perfect matchings directly. If the surviving change set $J$ is empty and the two extremes differ, interpolate between them. Some repair must fail. If the extremes agree the spectrum is known.

Otherwise let $g=\gcd J$. Verify that all costs on $H$ agree modulo $g$. Discard edges not belonging to any perfect matching by testing each edge, for this verification only. Each remaining component is matching covered. Compute a lattice basis of its perfect matching vectors consisting of perfect matching vectors by Silina's theorem, treating single edges directly. Congruence on the basis suffices, because every matching vector is an integer combination and its coefficients sum to one by any degree equation. If two basis elements disagree, extend identically on other components and interpolate in $H$. A repair must fail since every successful jump is divisible by $g$. In the bipartite case the lattice input can be avoided. Contract one fixed matching, direct each remaining edge from its row pair to its column pair, with weight equal to its cost minus the matched cost at its row. A directed cycle is a switch. All cycle sums vanish modulo $g$ exactly when the weights are potential differences within each strongly connected component. To test this, assign potentials by directed paths from one root and check each arc. On a failure close the two disagreeing paths by the same return path, then split the resulting walks into simple cycles to obtain a violating switch.

**Filling the middle.** For each $j\in J$ choose $2a$ cycles from its packing, disjoint across all choices. Earlier choices occupy at most $T$ vertices and thus block at most $T$ members of any one packing. Their union $U$ has size at most $T$. Fix a matching on $U$ taking the cheaper alternation on half the cycles of each change and the dearer on the other half. By independent switches this cost can be adjusted by any multiple $z$ of $g$ in $[-D,D]$. Indeed fix $j\in J$ and take a shortest walk from zero to $z$ modulo $j$ adding elements of $J$. The reachable set is the subgroup generated by $J$ since the group is finite. The walk has at most $j-1$ steps and uses no $j$. Its ordinary sum $s$ satisfies $|(z-s)/j|\le D$, proving the assertion.

Starting separately from a minimum and maximum matching on $H$, delete $U$ and repair the resulting at most $T$ exposures in pairs. For each pair temporarily delete the other exposed vertices and search for a short augmentation as before. This either gives a failure with at most $B=B_0+2T$ deleted vertices in total or produces two perfect matchings on $H-U$. In bipartite graphs choose pairs of opposite sides. The cycles delete equally many vertices on each side and each repair preserves balance.

Restore the fixed pattern on $U$. Each new cost is within $q=WT(L+2)$ of its respective extreme by counting the removed, switched and restored edges. The extreme-cost procedure on $H$ handles both end strips of width $q$. For a target between these strips in the verified residue class, interpolate on $H-U$, retaining the fixed pattern on $U$. At the first crossing the discrepancy is at most $D$ and divisible by $g$, so the switches on $U$ give the desired cost. Any failed repair again gives the asserted certificate. Combining the successful leaves by union with their fixed costs added back gives exactly the spectrum. All enumerations have the stated bound. This proves Lemma 2.

## 3. From long augmentations to a cut

Fix $d\ge100$, $R=N/d$, and set
$$
 t=128\lceil R\rceil+7,\quad L=8t+5,\quad \tau=10t+10.
$$
Use the same parameters on smaller graphs. Suppose $H$ has at most $N$ vertices, edge weights at most $1/d$, weighted degrees between $1/3$ and $1$, and total deficit $h'$. Suppose a matching with mate map $M$ exposes exactly $x,y$ and has no augmentation of length at most $L$.

**Lemma 3.** Among matched vertices one can find in polynomial time a set $S$ containing all mates of neighbors of $x$, disjoint from the neighbors of $y$, and a set of $O(h'+\tau R)$ vertices meeting every edge from $S$ to a matched vertex outside $M(S)$. In particular $|S|$ and the size of its complement among matched vertices are each at least $d/3$. In a bipartite graph with opposite exposures $S$ lies on the side of $x$.

**Proof.** On matched vertices draw an arc $u\to v$ when $uM(v)$ is an edge, giving it the weight of that edge. Include zero-weight arcs and allow directed loops. Each incoming and outgoing weight is at least $1/3-2/d\ge1/4$ and at most one. The sum of the deficits from one on either side is at most $h'+2$, since at most two units of weight were incident with the exposed vertices. Thus for any cut the reverse flow is bounded by its forward flow plus $h'+2$, by summing outgoing minus incoming weights over the cut side.

Start with $S_0=M(N_H(x))$, where $N_H$ denotes the neighborhood. The edge $xy$ is absent. At each step $i<t$, retain $S_i$ and add to $S_{i+1}$ each vertex $z$ passing either test.

1. There are at least $\tau$ distinct in-neighbors in $S_i$.
2. Greedily pack paths $u\to v\to z$ from $u\in S_i$ where the three matching pairs are distinct and the first two pairs are disjoint across paths. Stop at $\tau$ paths (success) or maximality. On failure every such packing has size at most $2\tau$, by charging a shared pair to a greedy path.

Each $z\in S_i$ can be reached from $x$ by a simple alternating path of length at most $2+4i$ ending with a matching edge and avoiding any specified set of at most $2(t-i)$ matching pairs other than its own. This holds initially by a path of length two. For a newly added vertex choose an extension avoiding the forbidden pairs and with its starting pair distinct from the terminal pair. In test 1 each forbidden pair and the terminal pair rule out at most two starting vertices each. In test 2 the packing ensures the choice. By induction reach the start while additionally avoiding the one or two pairs about to be appended. Each arc appends an unmatched edge and a matching edge, preserving simplicity. Old vertices inherit the property. Hence $S_t$ avoids all neighbors of $y$, since appending one more edge would augment. In the bipartite case all reached vertices are on the side of $x$.

Let $A_0=S_0$ and $A_i=S_i\setminus S_{i-1}$. At most $16R$ layers have size at least $d/16$, so there are three consecutive smaller layers $A_{j-1},A_j,A_{j+1}$ with $2\le j<t$ (partition layers 1 through $t$ into triples). The flow out of $S_{j-1}$ is at most
$$
 |A_{j-1}|\,|A_j|/d + 2\tau R.
$$
Indeed arcs to vertices outside $S_j$ contribute at most $\tau R$ by test 1. Arcs from $S_{j-2}$ into $A_j$ also contribute at most $\tau R$ by that test. The rest obey the weight cap. Flow from $A_j$ back to $S_{j-1}$ is bounded by this display plus $h'+2$, flow to $A_j\cup A_{j+1}$ by $|A_j|/8$, and flow beyond $S_{j+1}$ by $\tau R$. Consequently
$$
 |A_j|/4\le 3|A_j|/16+3\tau R+h'+2.
$$
Set $S=S_j$. The flow leaving $S$ is at most $|A_j|+\tau R$ by test 1. The reverse flow is therefore $O(h'+\tau R)$.

Greedily pack arcs $u\to v$ out of $S$ with all endpoint matching pairs distinct, to maximality. An arc across the cut cannot join mates since the original graph has no loops. Let $r$ be the packing size. The $r$ middle vertices $v$ have combined outgoing weight at least $r/4$. Flow back to $S$ is bounded by the reverse flow above, flow to $A_{j+1}$ by $r/16$, and flow to either of the respective pairs of $u,v$ by $4r/d$. For each remaining destination $z$ outside $S_{j+1}$ the paths $u\to v\to z$ form a packing of the type in test 2, so there are at most $2\tau$ of them. Their total weight on the second arcs is at most $2\tau R$. It follows that $r=O(h'+\tau R)$. By maximality the vertices of the selected pairs, at most $4r$ in number, meet every specified edge, as required.

## 4. Recursive solution

**Proof of Theorem 1.** Keep $N,d,R,L,\tau,B$ fixed throughout. A subproblem inherits the weights on retained edges. Write $h_1$ for its current total deficit. Removing $s$ vertices raises total deficit by at most $s$ by the degree upper bound. Test existence of a perfect matching first. Maintain a balanced bipartition whenever passed one.

If $d\le1000(1+h_1+B)$, enumerate all perfect matchings directly. There are at most $N^{N}$ possibilities and $N=Rd$. Otherwise fewer than $2h_1$ vertices have weighted degree below $1/2$ when $h_1>0$, and none when $h_1=0$. Branch over matching edges covering these vertices as in Lemma 2. Delete their endpoints, at most $4h_1$ vertices. On this residual graph apply Lemma 2. If successful, translate the spectrum by the fixed cost.

On failure, temporarily delete the certificate's at most $B$ vertices. This gives $H$ with weighted degrees at least $1/2-(4h_1+B)/d\ge1/3$ and $h'\le5h_1+B$. Apply Lemma 3 and write $V'=M(S)$. Return to the residual graph **before** the temporary deletion. Branch over matching edges covering the certificate's deleted vertices, its two exposures and the cover from Lemma 3. This fixes only $O(k)$ edges for $k=1+h_1+B+\tau R$. Delete their endpoints and restrict the two labels $S,V'$ by intersection with the remaining vertices. Every remaining neighbor of $S$ is in $V'$. Originally $|S|=|V'|$, so their sizes now differ by at most $O(k)$.

Partition the remaining vertices into
$$
 P=S\cap V',\qquad A=S\setminus V',\qquad C=V'\setminus S,\qquad
 F=\text{the complement of }S\cup V'.
$$
All neighbors of $A$ lie in $C$, since an edge to $P\subseteq S$ would require its endpoint in $A$ to lie in $V'$. There are no edges from $P$ to $F$. Reject if $|A|>|C|$. Otherwise enumerate disjoint edges covering exactly $|C|-|A|$ vertices of $C$ by matching them outside $A$. Each enumerated edge must touch $C$, and edges internal to $C$ count twice toward the quota. Delete their endpoints. Now $|A|=|C|$, so all of $C$ must match to $A$. Solve independently the bipartite graph between $A,C$ and the induced graphs on $P$ and $F$, ignoring empty parts. Take all sums of one cost per part and the fixed costs, and take the union across branches. The empty graph contributes zero. Every matching determines a branch, and all combinations lift by disjoint union.

For the deficit bound, before dropping edges between retained vertices the total deficit is $O(k)$. The only dropped edges touch $C$ and avoid $A$. The unused capacity on $C$ after counting its edges to $A$ is exactly the total deficit on $A$, since the sets have equal sizes. Dropping the edges thus costs at most twice this amount in total deficit, including the loss at opposite endpoints. Each child's deficit is bounded by
$$
 C_0(1+h_1+B+\tau R)
$$
for an absolute constant $C_0$.

For depth, count sizes in $H$ before the label restrictions. A child in $P$ omits at least $d/3$ vertices outside the original $S$, and a child in $F$ omits at least $d/3$ vertices in it. The $A,C$ child is always passed a bipartition. In a call with a bipartition, $S,V'$ lie on opposite sides, and the $A,C$ child omits all neighbors in $H$ of $y$, at least $d/3$ vertices on the side of $x$. Balance is preserved in all surviving children since fixed edges delete opposite pairs and the $A,C$ child is balanced. Thus along any path there is at most one transition without a decrease of at least $d/3$, giving depth $O(R)$.

All local running times and child counts are at most $(N+W+2)^{O(h_1(1+R))+\operatorname{poly}(R,W)}$, including enumeration in the small-$d$ case. The absolute multiplier in the deficit recurrence and the depth bound give (1) by multiplication along the levels. Tables of attainable costs have at most $NW+1$ entries and can store witnesses throughout. For fixed parameters a rational constant smaller than $\alpha$ suffices in the linear program. This completes the proof.

## 5. A limit to extending the degree range

**Theorem 4.** Fix $0<\gamma<1$. Exact Matching on simple regular graphs with degree at least $N^{1-\gamma}$ is polynomial-time equivalent to unrestricted Exact Matching. This holds also when both problems are confined to bipartite graphs.

**Proof.** First test ordinary perfect matching and answer trivial instances directly. In an input on $s$ vertices, keep a list of perfect matchings witnessing each edge that belongs to some perfect matching. Find this list by forcing each edge in turn. Repeat the whole list to length $d$, a polynomially bounded multiple of its length large enough that $d^\gamma\ge(2s)^{1-\gamma}$. For example repeat it $(2s)^m$ times for any fixed integer $m>(1-\gamma)/\gamma$.

Replace each vertex by a complete bipartite graph with $d$ ports and $d-1$ auxiliary vertices. Index the ports by list positions. For each listed matching join corresponding ports of its matched vertices at that position, copying the original costs. All internal edges cost zero. This gives a simple $d$-regular graph on $N=s(2d-1)$ vertices with $d\ge N^{1-\gamma}$. For a bipartite input put each port on the side of its original vertex and auxiliaries opposite.

Each gadget must use exactly one external edge because every auxiliary vertex must match a distinct port. Thus projection gives an original perfect matching at the same cost. Conversely for each edge in an original perfect matching choose any witnessing position independently. The selected external edges leave equal internal sides in every gadget, giving a lift. This preserves the entire spectrum. Even the $d$-regular output has an explicit decomposition into perfect matchings. For each gadget number the ports modulo $d$ and the auxiliaries by the nonzero residues. At position $i$ match auxiliary $j$ to port $i+j$ and use the external matching at $i$. This uses every edge exactly once.

The theorem leaves open the range between inverse polylogarithmic losses and fixed power losses in degree. It gives no lower bound on the complexity of Exact Matching.

## 6. Random graphs with adversarial deletions and additions

**Corollary.** Fix $0<p\le1$ and $0<\epsilon<1/2$. With probability tending to one, a graph $G$ sampled from $G(N,p)$ has the following simultaneous guarantee. For **every** spanning subgraph $H$ of minimum degree at least $(1/2+\epsilon)pN$, on every supergraph of $H$ on the same vertices, and for every bounded integer cost assignment, the algorithm of Theorem 1 computes the spectrum and witnesses in deterministic polynomial time. The algorithm needs neither the sampled graph nor the retained subgraph.

Write $e_G(X,Y)$ for the number of ordered adjacent pairs from $X$ to $Y$, allowing overlap. Set $\eta=\epsilon p^2/16$. With high probability
$$
 e_G(X,Y)\le p|X||Y|+\eta N^2
$$
simultaneously for all $X,Y$. Each unordered pair contributes an independent variable of range length at most two, and the mean sum is at most $p|X||Y|$. Hoeffding's inequality gives failure probability $\exp(-\Omega_\eta(N^2))$ for each choice, sufficient for a union bound over at most $4^N$ choices.

Use the bipartite double cover of $H$. We show it has a spanning regular factor of degree $r=\lfloor\epsilon pN/2\rfloor$. By integral max-flow with source and sink capacities $r$ per vertex and unit edge capacities it suffices that
$$
 e_H(X,Y)\ge r(|X|+|Y|-N)
$$
for all $X,Y$. Suppose $|X|+|Y|>N$ and by symmetry $|X|\le |Y|$. If $|X|\le pN/4$, each vertex in $X$ has at least $(1/4+\epsilon)pN$ neighbors in $Y$ since $|Y^c|<|X|$. Otherwise subtract the upper bound on $e_G(X,Y^c)$ from the total degree of $X$. Since $|Y|\ge N/2$ this leaves at least $\epsilon pN|X|-\eta N^2\ge r|X|$. Both bounds suffice.

Give each original edge weight equal to the number of its orientations in this factor divided by $2r$. For large $N$ these weights have degree one everywhere and are bounded by $1/r$. Extra edges receive weight zero. Theorem 1 applies, with constants depending only on $p,\epsilon$ and the cost bound. This proof needs only the displayed upper bound on ordered edge counts for the host graph.
