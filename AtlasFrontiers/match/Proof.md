# Exact matching on expanding graphs by local repair of residues

## 1. Target and theorem

[ProofAtlas #203, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for deterministic polynomial time for exact matching in **all** bipartite graphs with red and blue edges. Count each red edge with weight one, each blue edge with weight zero. We get a partial result toward this target and a proposed solution to the **random graph question** of [El Maalouly, Haslebacher and Wulf, §5](https://arxiv.org/pdf/2401.03924#page=15), including graphs that need not be bipartite.

**Theorem.** For each fixed $\varepsilon>0$ and integer $c\ge1$ there is a deterministic polynomial-time algorithm with the following guarantee. With probability tending to one over the underlying graph, the algorithm is correct **simultaneously for every** assignment of edge weights from $\{0,\ldots,c\}$ and every prescribed integer total. It outputs a perfect matching of that total or reports its nonexistence. This holds on $G(n,p)$ and on the random balanced bipartite graph of side $n$ whenever $p\ge n^{-1+\varepsilon}$. The weights can be assigned after seeing the graph. An odd number of vertices needs no computation. There is also a deterministic graph condition sufficient for correctness, given below.

**Stronger guarantee.** Section 8 gives an always-correct deterministic algorithm of polynomial expected cost for these distributions, counting even the maximum running time over all weight assignments and legal targets on the sampled graph. Its worst-case cost on arbitrary graphs is uncontrolled. Section 9 permits an adversary to modify the sampled graph before assigning weights.

For the first algorithm, the probability concerns inputs. The algorithm makes no random choices. On arbitrary inputs outside the guarantee it can fail to find a witness but never invents one. The always-correct algorithm uses a different fallback based on local certificates and branching.

**Context.** The cited paper gives, among other results, an approach via locality and a quasipolynomial bound on random graphs. The question in its conclusion includes $G(n,1/2)$. We use polynomial-size lists of matchings connected by small steps, plus a residue argument that does not require short distance to a solution from *every* approximate answer. A [December discussion digest](https://louyu2015.github.io/AI-chatgroup-daily/en/daily/2026/12/13/daily/) mentions an unreviewed random-graph algorithm without supplying a proof there. We make no priority claim. For general inputs compare [Goel's subexponential-time paper](https://arxiv.org/abs/2612.04427), which specifies the permanent lower bounds used. The claimed general bipartite solution of [Du](https://arxiv.org/abs/2604.01571) was withdrawn.

## 2. Expansion and short changes

Fix an integer $t\ge1$. Constants below depend only on $t,c$. They are deliberately wasteful. Define
$$
 b=2t+1,\quad \ell=4b,\quad J=64b,\quad W=c\ell,\qquad
 Z=100(1+b+\ell+J+W+c),
$$
$$
 F=Z^{12},\qquad A=F^{2W},\qquad R=Z^5 A,\qquad H=Z^{18} A,\qquad K=Z^7H .
$$

Assume there are integers $q\ge100(Z^4 H+20)$ and $s_0\ge1$ with $(q/16)^t\ge s_0$ such that

1. Every nonempty set $S$ of size at most $s_0$ has at least $q|S|$ neighbors outside $S$.
2. Any two disjoint sets of size $s_0$ have an edge between them.

For the bipartite variant impose (1) only on subsets of either **one** side and (2) only on pairs from opposite sides. Use this variant on balanced bipartite input with the sides specified. The algorithm does not have to know $q,s_0$ or verify these conditions.

Fix a perfect matching $M$. Write $\bar x$ for the mate of $x$. Make a directed graph of states with an arc $x\to y$ whenever $x\bar y$ is an edge outside $M$. Use both states per pair in the ordinary graph, and just the states on the left in the bipartite variant. A path is clean if it uses at most one state of each pair and never repeats a pair. For a cycle count its start only once. A clean directed cycle of length $j$ gives a switch changing $j$ matching edges. Its increment is the sum of arc costs
$$
 a(x,y)=w(x\bar y)-w(y\bar y).
$$
Every component cycle of a symmetric difference has such an orientation.

**Routing lemma.** Take two sets of $s$ states each, $1\le s\le s_0$, on $2s$ distinct pairs. Mark as forbidden their pairs and at most $Z^4H+16s$ pairs in total, counting the terminal pairs within this bound. There is a clean path of length at most $b$ from some first terminal to some second terminal using only fresh pairs internally.

Grow disjoint forward and backward forests from the two sets. At each step both frontiers have size $a$, initially $s$. Unless $a=s_0$, grow both to $a'=\min(s_0,\lfloor qa/8\rfloor)$. For the forward frontier take neighbors of its vertices, then the mates of those neighbors. For the backward frontier take neighbors of its mates. In either case these give at least $qa$ candidates before removing used pairs, allowing the matching edge in the initial neighborhood calculation and dropping it when excluding used pairs. Each candidate pair accounts for at most two candidates. At the start of this step the old pairs, including forbidden ones, number at most $Z^4H+16s+4a$, by at least doubling in each preceding untruncated step. Thus even after the first forest takes $a'$ new pairs, the second can take $a'$ others, since
$$
 qa/2-(Z^4H+16s+4a)-a'\ge a'.
$$
Store one parent per chosen state. After at most $t$ rounds both frontiers have size $s_0$. An edge from the forward frontier to the mates of the backward frontier supplies the last arc by (2). The disjoint pairs guarantee cleanliness.

**Path of matchings.** With distance $d(M,N)=|M\setminus N|$, any two perfect matchings can be connected in polynomial time by a list of polynomial length with each step of distance at most $J$.

Work on one component of a symmetric difference at a time, so assume $M,N$ differ on a single cycle of $m$ pairs. If $m\le J$ use the direct step. Otherwise orient it as above. Take the first $\min(s_0,\lfloor m/8\rfloor)$ states and the same number beginning halfway around. When this number is $s_0$, a direct arc exists by (2). Otherwise forbid the entire cycle and use the routing lemma, since $m\le16\lfloor m/8\rfloor$. The connecting path has length at most $b$ and its internal pairs are outside the cycle. Close it by the remaining directed segment on the cycle from the end back to the start. That segment has length between $m/4$ and $3m/4$. Switching produces a matching $P$ whose distances from **both** $M$ and $N$ are at most $3m/4+b\le7m/8$. Indeed the cycle segment consists of new edges that agree with $N$, and the extra affected pairs are confined to the connecting path. Both new differences are single cycles, by the two complementary arcs and the same detour in reverse in the second comparison. Alternatively, if any subproblem splits into components, treat each separately. For the single cycles the recursion has logarithmic depth and binary branching. For the component version one can use $\sum_i m_i^8\le(\sum_i m_i)^8$ and $2(7/8)^8<1$ to bound the tree. A search for the short connecting path can simply enumerate all paths of length at most $b$. Abort on failure. This keeps the runtime polynomial on all inputs.

## 3. Local information determines the residue

In this section fix $M$ and let $E$ be a set of its **pairs**, written also for the union of their endpoints. Keep only pairs outside $E$. We will use $|E|\le 2 W\ell H$, where cardinality counts pairs.

**Potential lemma.** Suppose every clean cycle of length at most $\ell$ avoiding $E$ has cost zero in an abelian group, using the images of the integer costs in the group. Then any two matchings on the remaining graph covering the same vertex subset have the same total in the group.

For two states on distinct remaining pairs the cost of a clean path between them of length at most $2b$ avoiding $E$ depends only on the endpoints. Given two such paths choose a short return path avoiding the internal pairs of both, by the routing lemma. Closing either gives a clean cycle of length at most $3b$. Denote the common cost by $d(x,y)$. Such paths exist already at length at most $b$. Closing one by a disjoint return path gives $d(y,x)=-d(x,y)$. Concatenating internally disjoint short paths gives
$$
 d(x,z)=d(x,y)+d(y,z)
$$
for three states on distinct pairs. Choose the first path avoiding the third pair, then the second avoiding all pairs of the first except their shared endpoint. There is ample budget since $|E|+4b+10\le Z^4H$.

Thus $d(x,y)=\phi(y)-\phi(x)$. Explicitly take an origin $o$ and use $\phi(x)=d(o,x)$ off its pair, with $\phi(o)=0$. If both orientations are used define $\phi(\bar o)=d(o,u)+d(u,\bar o)$ using an auxiliary pair. The triple identity makes this independent of $u$ by comparing choices on distinct pairs, using a third auxiliary pair when necessary. There are enough pairs by the minimum degree bound.

In the bipartite variant every edge $x\bar y$ now has weight
$$
 -\phi(x)+\big(w(y\bar y)+\phi(y)\big),
$$
also for a matching edge. In the ordinary variant each edge $xz$ has weight $-\phi(x)+w(z\bar z)+\phi(\bar z)$. Symmetry makes $w(z\bar z)+\phi(\bar z)+\phi(z)$ constant along edges, including the matching edges. Hence on each component the weight is a constant minus $\phi(x)+\phi(z)$. Summing proves the assertion without dividing in the group.

**Local prescription.** Given any witness matching $N$, there is a matching $P$ agreeing with $N$ on all edges incident to $E$, with $d(M,P)\le(b+2)|E|$. Start by taking those edges of $N$. At most $2|E|$ additional pairs outside $E$ are touched. Preserve intact pairs and pair up the remaining exposed endpoints arbitrarily, on opposite sides in the bipartite case. Their count is even, and balanced in that case, since complete pairs were initially exposed and complete edges inserted. For exposed endpoints $u,v$ connect $u$ to $\bar v$ by a clean short path (start with the left endpoint in the bipartite case). Each exposed endpoint belongs to a different touched pair. Use path edges $x\bar y$ and remove matching edges of internal pairs. Forbid all touched pairs and all internal pairs already used in previous paths. There are at most $|E|$ paths and at most $(b+2)|E|$ affected pairs, within $Z^4H$. This constructs $P$. With the potential hypothesis, the unused endpoints after fixing the prescribed edges are the same for $N$ and $P$, so their total weights agree in the group.


**Residue repair lemma.** For every $1\le p\le W$ and any $N$ there is a matching $M'$ with
$$
 d(M,M')\le R,\qquad w(M')\equiv w(N)\pmod p .
$$

For each of the at most $2W$ nonzero signed increments of short clean cycles (length at most $\ell$) consider the maximum number of pairwise pair-disjoint such cycles with that increment. Among the $2W+1$ disjoint intervals $[F^i,F^{i+1})$, $0\le i\le2W$, one contains no packing number. Set $u=F^i\le A$. Call an increment rare if its packing number is below $u$, plentiful if at least $Fu$. The gap lets us perform a repair without consuming the supply of correcting cycles.

For each rare increment take a maximal disjoint packing and put its pairs into $E$. Thus $|E|\le 2W\ell u$ and no rare increment survives outside $E$. Put $g=\gcd(p,\text{all plentiful increments})$, using $p$ if there are none. The potential lemma modulo $g$ and local prescription give $P$ at distance at most $(b+2)2W\ell u$ from $M$ with $w(P)\equiv w(N)\pmod g$.

The residue $w(N)-w(P)$ modulo $p$ belongs to the subgroup generated by the plentiful increments. A sum of at most $p-1$ of them suffices, allowing repetition and only nonnegative multiplicities. Indeed in a finite group the generated semigroup with zero contains inverses, and a shortest walk from zero never repeats a residue. Select cycles realizing this word in turn. At most $(b+2)2W\ell u+p\ell$ pairs are unavailable because of the initial change or earlier choices, strictly less than $Fu$. A disjoint packing of $Fu$ for any requested increment therefore contains an available cycle. Each such switch is still valid, with the same cost, since its pairs have not changed. This yields $M'$ within distance $(b+2)2W\ell u+p\ell\le R$. No algorithm for maximum disjoint packing is required.

## 4. From residues to exact equality

Call a matching positive-rich if some positive increment has a packing of at least $H$ short clean cycles, and negative-rich if the same holds with negative sign. These are properties used for the existence proof only.

If some $M$ has neither property, take maximal disjoint packings for each nonzero increment and let $E$ be their combined support, of size at most $2W\ell H$. Every short clean cycle outside $E$ has integer cost zero. By the potential lemma and local prescription **over the integers**, every attainable total is within $c(b+2)2W\ell H$ of $w(M)$. Thus the range of all matching weights has length less than $K$.

Put $B=cR+cJ+1$. For a target $k$ strictly more than $K$ from both extremal weights, all matchings have at least one richness property, and $K>B+cJ$.

Suppose $N$ of weight $k$ exists. Join a minimum matching to a maximum matching by §2. Take the first list entry of weight at least $k+B$, and the last entry of weight at most $k-B$ preceding it. Consider this inclusive sublist. The weight of each entry differs from $k$ by at most $B+cJ$, since adjacent weights differ by at most $cJ$.

* If the low endpoint is positive-rich, use it as $M$ with a packing of at least $H$ cycles of increment $p>0$. Apply residue repair modulo $p$. The repaired weight is at most $k$, and $k-w(M')$ is divisible by $p$ and at most $2B+cJ$. At least $H-R$ of the original cycles remain usable. Switch $(k-w(M'))/p$ of them to get exactly $k$.
* If the high endpoint is negative-rich, reverse the signs in the same argument.
* Otherwise a negative-rich entry $M$ is immediately followed by a positive-rich one. Indeed take the first positive-rich entry in the sublist. At $M$ there are packings of sizes at least $H-J$ for an increment $p>0$ and an increment $-a<0$, since changing at most $J$ pairs destroys at most that many members of a disjoint packing. Repair modulo $p$ as before. Now $|k-w(M')|\le 2B+cJ$. If $w(M')>k$, switch a number of $-a$ cycles equal to the smallest multiple of $p$ sufficient to lower the weight to at most $k$. This is at most $2B+cJ+p$ cycles and the overshoot is less than $ap\le W^2$. The remaining deficit is divisible by $p$ and can be filled by positive cycles.

In all cases the total number of pairs touched, counted with multiplicity across repairs, is at most
$$
 R+\ell(4B+2cJ+W+W^2)<H/2.
$$
The inequality follows by substitution from the definitions of $Z,R,H$. This also justifies using the two packings even if they overlap, by avoiding every pair already touched. Some matching on the computed path has a weight-$k$ witness within distance $H$. Simply enumerate those neighborhoods. For a fixed center choose at most $H$ pairs and try every pairing of their endpoints. The center is kept elsewhere. This is polynomial time for fixed parameters.

## 5. Near either extremum

The following consequence of weighted matching duality works without any graph hypothesis. If a perfect matching $N$ has integral cost at most $D$ above the minimum, there is a set of at most $3D$ of its edges such that **every minimum-cost extension** of that set has cost $w(N)$.

Use maximum-weight matching with integer profits $C-w(e)$, where $C>c|V(G)|+1$ ensures a perfect optimum whenever possible. By the Cunningham–Marsh integral dual theorem for weighted matching (see [Yonebayashi](https://doi.org/10.1016/j.disopt.2018.10.004)), there is an optimum nonnegative integral dual on vertices and odd sets $S$, with the latter constraints in the form $x(E(S))\le(|S|-1)/2$. No dual needs to be computed. The cost difference between $N$ and a minimum perfect matching equals the sum of its selected edge dual slacks and
$$
 \sum_{S\text{ odd}} z_S\frac{|N\cap\delta(S)|-1}{2},
$$
where $z_S$ is the odd-set multiplier. All vertex constraints are tight. This identity follows by expanding the dual objective minus the profit.

Prescribe all edges of $N$ with positive dual slack and all crossing edges of $N$ for every $S$ with positive summand. Such a summand is at least one and $2r+1\le3r$ for its crossing excess $r=(|N\cap\delta(S)|-1)/2\ge1$. Thus at most $3D$ prescribed edges suffice. Any perfect extension pays at least the original positive terms in this expression and $N$ itself attains that lower bound. This proves the claim. In the bipartite case the integral assignment dual alone suffices.

For $D=K$ enumerate all such small edge sets and minimize on the leftover graph using deterministic weighted matching. The same applies at the maximum with costs $c-w(e)$. Discard targets outside the extrema and graphs without a perfect matching. These tests, followed in the interior by the path and bounded-distance enumeration above, prove the deterministic theorem. In particular the argument needs neither a modular matching oracle nor a promise of proximity to an extremal coloring.

## 6. Density and random inputs

For fixed $0<\varepsilon\le1$ take $t=\lceil4/\varepsilon\rceil$, $q=\lfloor n^{\varepsilon/3}\rfloor$ and $s_0=\lceil 10(\log n)/p\rceil$. For sufficiently large $n$, $q$ meets all fixed bounds, $(q/16)^t\ge s_0$, and $(q+1)s_0=o(n)$. Here $n$ counts vertices or the size of a bipartite side.

For (1) a failure at size $s\le s_0$ is witnessed by a set of size $s$ and a set of $qs$ permitted neighbors with all other relevant edges absent. The union bound is at most
$$
 \sum_{s=1}^{s_0}2(2n)^{(q+1)s}\exp(-ps(n-(q+1)s))=o(1)
$$
since $pn\ge n^\varepsilon$. For (2) the failure bound is at most $(2n)^{2s_0}\exp(-p s_0^2)=o(1)$. Neither event depends on coloring or on the particular perfect matchings examined. This proves §1.

For a deterministic application, if minimum degree is $\delta$ and every two allowable disjoint sets of size $s_0$ have an edge, then (1) follows for $q=\lfloor\delta/s_0\rfloor-1$. For example $\delta\ge n^\alpha s_0$ with fixed $\alpha>0$ suffices for large $n$ with a suitable constant $t$. In all these bounds the algorithm can be run with $t,c$ alone. Its polynomial degree is very large.

## 7. Why the proof stops here

Without the routing hypothesis a long alternating cycle can be isolated. Its only two perfect matchings can be far apart, with arbitrary color difference. Such cycles are themselves easy, but the bounded-step path and the potential extension from short cycles both fail. A solution of #203 would have to handle arbitrary sparse obstructions and their interactions. An algorithm succeeding with high probability over the graph for all colorings does not settle that question.

[Check.py](Check.py) checks small exact switches, potential identities, the near-minimum certificate and selected routing operations. These finite tests supplement the proof. They do not establish a general worst-case runtime.

## 8. An always-correct deterministic algorithm of polynomial expected cost

In fact no conjectural worst-case fallback is necessary. The procedure below is correct on **every input**, with polynomial expected bit cost on the same random graphs, even for the worst assignment of colors and target after observing the graph. The bound counts the actual input length as usual. Take the maximum over canonical binary targets $0\le k\le cn$. Other targets are rejected at parsing, whose cost is charged separately to the input length. We keep $c$ fixed and choose a fixed rational $0<\varepsilon\le1$, decreasing a supplied real exponent if necessary.

**Certifying a run locally.** Keep $q,s_0,t$ fixed throughout recursion. At a node of the algorithm run the procedure of §§2–5, implementing the path splits by the stated two-forest construction, or seeking the single arc when both terminal sets have size $s_0$. After obtaining the list of centers, perform the following additional tests before relying on any negative conclusion for an interior target. At every matching on the list, run the two-forest procedure on every pair of possible single terminals on different matched pairs and every set of at most $Z^4 H$ forbidden pairs including those terminals. This is polynomial time since all parameters except $q,s_0$ are fixed. The minimum graph size below will ensure enough pairs for the auxiliary states of §3.

If all tests pass, the potential, local prescription and residue arguments hold at every center, which is all the proof of §4 needs. The range bound only uses them at a center with neither richness property. Every negative answer is then correct. A computed witness can always be returned directly. The near-extremum procedure is unconditional. A failed forest growth or connection at any point, including the list construction, supplies one of the following certificates in the **current induced graph**.

* Some set $X$ of size $1\le s\le s_0$ has fewer than $qs$ outside neighbors. Indeed the two frontier neighborhoods can be checked directly before each attempted growth. If both meet the size requirement the counting proof of §2 guarantees the growth. For backward search use the mates of the frontier as $X$.
* Some disjoint sets $X,Y$ of size $s_0$ have no edge between them. Use the two frontiers at a failed final connection, taking the mates on the second side. The same certificate holds if a direct arc between terminal sets of size $s_0$ was needed and missing.

Use the corresponding side restrictions on bipartite graphs. This certification checks only polynomially many sets, possibly chosen adaptively. Its success suffices even when the expansion hypotheses would have failed on unexamined sets.

**Recursion.** If a certificate occurs, branch over all assignments of matching partners for all vertices in $X$. Discard inconsistent choices. Each branch removes all forced pairs (including every vertex of $X$) and subtracts their weight from the target. Recurse on the remainder. Some branch must preserve any possible solution. There are at most $(2n)^s$ branches, and each removes between $s$ and $2s$ vertices. If the current size drops below $n/2$, measured by total vertices or bipartite side as appropriate, stop and use exhaustive matching search. This rule applies to sizes relative to the **original** $n$. All recursive graphs in the bipartite version remain balanced.

**Parameters and accounting.** Put $h=\lfloor\varepsilon\lfloor\log_2 n\rfloor\rfloor$, $p_0=2^h/n$, $q=2^{\lfloor h/3\rfloor}$ and $s_0=\lceil 200\lceil\log_2 n\rceil/p_0\rceil$, with the same $t$ as in §6. Thus $p\ge p_0$. All parameters are computable with integer arithmetic. For sufficiently large $n$ we have the required lower bounds on $q,(q/16)^t$ and $(q+1)s_0\le n/6$. Use brute force if the numeric requirements fail or $n<10 Z^4H$. These exceptions affect only finitely many sizes.

We bound the expected size of the recursion by counting possible descriptions of paths in it, including those arising under any coloring. Consider one step on a fixed remaining vertex set above the cutoff. For a fixed small-neighborhood certificate, describe $X$ and a set of exactly $qs$ vertices containing its outside neighbors. At least $ns/3$ edges must be absent, since the current size is at least $n/2$. The sum of probabilities of the necessary absences, over all such descriptions and partner choices for a step of size $s$, is at most
$$
 2(2n)^{(q+2)s} \exp(-p_0 n s/3).
$$
For a hole step, $s=s_0$, the analogous bound is
$$
 2(2n)^{3s}\exp(-p_0s^2).
$$
Each is at most $n^{-100s}$ for all sufficiently large $n$. In the first estimate $q\le (p_0n)^{1/3}$ and $p_0 n$ grows as a positive power of $n$. In the second use $p_0s\ge200\log n$. We have ignored the requirement that chosen partner edges actually exist, which can only increase these bounds.

For a **fixed description of a chain**, each absence test concerns only edges incident to the current $X$ within the current induced graph. All those vertices of $X$ are removed immediately. Hence the sets of edge variables tested for absence at successive steps are disjoint. Their probabilities multiply. This argument does not condition on the choices of the algorithm or on an adversary's coloring. Given any prefix of a description the bounds for summing over the next step hold uniformly for its remaining vertex set. For a chain with $\sum s=L$ there are at most $2^L$ ordered compositions of $L$ and at most $2^L$ choices of certificate types. Consequently the expected number of possible descriptions is at most $n^{-90L}$ for $L>0$ and large $n$. Within one run each recursion node has a distinct description of its branch path, taking partners in a fixed order. The sum over all descriptions in the graph bounds even the maximum node count over all adversarial choices.

Above the cutoff each node has polynomial overhead, charging partner enumeration to its descriptions (or processing each assignment in polynomial time and including discarded choices as terminal descriptions). Below the cutoff the exhaustive work per terminal node is at most $(2n)^{2n}$ times a polynomial, but reaching that cutoff requires $L\ge n/4$. The tail $\sum_{L\ge n/4} n^{-90L}$ more than pays for it. This proves the expected polynomial bound and also a high-probability polynomial bound for a procedure that is always correct. On unrestricted worst-case instances the number of recursive branches is uncontrolled by this expectation. The general ProofAtlas question remains open in this argument.

## 9. Robustness to edge additions and local deletions

Fix $0\le\gamma<\varepsilon\le1$. After observing the sample with $p\ge n^{-1+\varepsilon}$, allow an adversary to delete up to $n^\gamma$ sampled edges incident to each vertex and add arbitrary edges, preserving the bipartition in the bipartite setting. The guarantees of §§1 and 8 still hold, even for the maximum runtime over all such modifications, colorings and targets in §8. Only the algorithm parameters change. This includes taking the union with an arbitrary input graph. We may round $\gamma$ up and $\varepsilon$ down to rationals keeping strict separation.

Use $h,p_0$ as in §8, $D=\lceil n^\gamma\rceil$ and
$$
 q=2^{\lfloor(\varepsilon-\gamma)\lfloor\log_2 n\rfloor/3\rfloor},
 \qquad s_0=\lceil1600 D\lceil\log_2 n\rceil/p_0\rceil,
 \qquad t=\lceil4/(\varepsilon-\gamma)\rceil .
$$
The conditions on $q,(q/16)^t$ hold eventually and $(q+1)s_0=o(n)$. All sizes can be computed by integer arithmetic, using integer roots for fixed rational exponents.

For a fixed step description in §8 let $U$ be the set of edges required absent on the **modified** graph. It consists only of edges incident to $X$. At most $Ds$ members of $U$ can have been present in the sample. In a small-neighborhood step their expected number is $\mu\ge p_0ns/3$, and in a hole step it is $\mu\ge p_0s_0s$. In either case $Ds\le\mu/2$ for large $n$. The probability of at most $Ds$ successes is at most $\exp(-\mu/8)$. Indeed for the sampled count $B$ apply Markov's inequality to $2^{-B}$, whose expectation is at most $\exp(-\mu/2)$ by independence.

The two bounds after summing over descriptions of one step are therefore at most
$$
 2(2n)^{(q+2)s}e^{-p_0ns/24},
 \qquad 2(2n)^{3s}e^{-p_0s_0s/8}.
$$
Each is at most $n^{-100s}$ eventually. For any fixed chain the sets $U$ are disjoint across steps. The events bounding their **sampled** counts are independent, regardless of dependencies between the adversary's choices. Thus the same chain sum and cutoff calculation prove the expected bound. At the root the same estimates without partner choices exclude all violations of (1) and (2) simultaneously with high probability, proving the first guarantee too. No knowledge of the deleted or added edges is used by the algorithm.
