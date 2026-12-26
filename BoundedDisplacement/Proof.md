# A sharp distance threshold for cancellation on sparse regular bipartite graphs

A bijection between the $d$ tagged copies of two languages gives a bipartite graph of degree $d$, by forgetting the tags but retaining the edges. [Grochow's Question 4.38](https://arxiv.org/pdf/2301.07123#page=21) asks about cancelling the factor by a polynomial-time bijection with polynomial-time inverse. We study how far the new pairs may have to move within the given graph.

Manaster and Rosenstein constructed computable regular bipartite graphs with no computable perfect matching in *Effective matchmaking and k-chromatic graphs* (1973). [Bowen, Conley and Weilacher](https://arxiv.org/pdf/2408.09597#page=3) discuss extensions to $k$-factors and prove a Baire measurable classification. See also the comparison with computable local problems by [Berlow, Bernshteyn, Lyons and Weilacher](https://arxiv.org/pdf/2501.17445#page=9). Here a single graph can realize an entire class of forbidden-value problems, with a sharp transition from polynomial time to noncomputability even for pairs permitted to travel long distances. The metric is graph distance, with its bound specified in terms of the chosen word lengths. This does not decide the unrestricted cancellation question.

## 1. Statement

Let $H$ be any partial computable function from the natural numbers to $\{0,1,2\}$. Let $\mathcal A_H$ consist of the total functions $a$ to the same three values such that $a(e)\ne H(e)$ whenever $H(e)$ is defined. Two solution problems are **uniformly equivalent** if each admits a single algorithm computing a solution from oracle access to any solution of the other. This is equivalence in the Medvedev degrees.

For a graph on a left language $A$ and right language $B$, a pairing of multiplicity $m\ge1$ is a bijection $A\times\{1,\ldots,m\}\to B\times\{1,\ldots,m\}$. Solutions give the two directions. Measure distance on the underlying vertices, with distance infinite between components. For a nondecreasing computable function $g\colon\mathbb N\to\mathbb N$, require every pair $x,y$ to satisfy
$$
 \operatorname{dist}(x,y)\le \max\{1,2n-g(n)\},
 \qquad n=\min\{|x|,|y|\}.                                     \tag{1}
$$
Lengths refer to the vertex names before adjoining multiplicities.

**Theorem.** Fix $d\ge2$ and any unbounded nondecreasing computable $h\colon\mathbb N\to\mathbb N$. For each $H$ as above, there is one simple $d$-regular bipartite graph on disjoint polynomial-time decidable languages with at most $h(n)$ vertices of length $n$ in total. Its neighbor lists are polynomial-time computable, and adjacent lengths differ by at most four. The graph has all of the following properties.

* For every $1\le k<d$, finding a $k$-regular spanning subgraph is uniformly equivalent to $\mathcal A_H$. The same holds for a proper $d$-edge coloring.
* If $d\nmid m$ and $g$ is unbounded, pairing under (1) is uniformly equivalent to $\mathcal A_H$.
* If $d\mid m$ or $g$ is bounded, there is a pairing under (1) computable in polynomial time in both directions. The polynomial-time assertion for bounded $g$ is existential for each fixed bound.

Take $H(e)$ equal to the output of program $e$ on input $e$ if that output is a trit, undefined otherwise, for a standard acceptable programming system. No computable $a$ avoids this $H$, by applying its own index. In this case the uniform degree in the theorem is exactly that of three-valued diagonally nonrecursive functions. The oracles computing solutions are exactly those of PA degree by [Jockusch's finite-range theorem](https://doi.org/10.1016/S0049-237X(08)70045-4). The latter identification concerns Turing degrees and makes no uniform reduction to or from binary diagonal avoidance beyond what the theorem states.

Thus for one sparse presentation, with a given polynomial-time bijection on $d$ copies, a single copy admits a polynomial-time pairing even with an arbitrary constant subtracted from twice the shorter length, subject to the floor of one. Subtracting any computable nondecreasing unbounded amount precludes **every computable pairing**.

## 2. Blocks and arms

Use a block consisting of $K_{d,d}$ with the edge between the distinguished right and left vertices removed. Number the vertices on each side from $0$ to $d-1$, with zero distinguished. The two distinguished vertices have degree $d-1$ inside the block and are at distance exactly three. A chain proceeds from right to left through each block, using a single edge from its distinguished left vertex to the next distinguished right vertex. Traversing a block and passing to the next entrance costs four edges.

At index $e$ use $d^2$ arms labelled by $(i,j)\in(\mathbb Z/d\mathbb Z)^2$. Each arm has an exterior sequence of blocks $E_0,E_1,\ldots$ in chain order. Before this sequence are interior blocks in reverse index order, ending with $I_1$ just before $E_0$.

Run the machine for $H(e)$ with steps counted from one. Until it halts, extend this chain inward. More precisely $I_r$ exists for $r\ge1$ exactly when the machine did not halt in the first $r-1$ steps. For divergence this gives a doubly infinite chain on each arm. On a halt at step $s$ with value $b$, add $d$ left centers indexed by residues. Each center has one edge to the distinguished right vertex in $I_s$ on each of the $d$ arms assigned to it. The center of arm $(i,j)$ is given by the corresponding entry of
$$
 P_0(i,j)=i,\qquad P_1(i,j)=j,\qquad
 P_2(i,j)=i+\mathbf 1_{\{j=0\}}\pmod d.                          \tag{2}
$$
Use $P_b$. Nothing connects different indices $e$.

All vertices have degree $d$, and the graph is simple. In the halting case each component has one center, and its finite interior, consisting of this center and the interior blocks, has one more left vertex than right vertices.

### Word lengths

Choose strictly increasing computable base lengths $K_e$ so that $K_e$ exceeds $e$ by a sufficiently large constant, $h(K_e)\ge (4d^3+d)(e+1)$, and all $K_e\le n$ can be found in time polynomial in $n$. Indeed run a fixed machine emitting one tick for each successive $e$, taking the time of this tick for $K_e$. Before the tick search for an integer $u$ with $h(u)\ge(4d^3+d)(e+1)$, spend at least $u$ additional steps and allow the required initial delay. Simulate the machine for $n$ steps to find the ticks.

The lengths are $K_e+4r$ for $I_r$, $K_e+4t$ for $E_t$, and $K_e+4s$ for a center added at step $s$. Use a unary index, a delimiter, constant-size fields specifying block type, arm or center, side and local vertex, and zero padding to the required length. The length itself supplies the block index or halting step once $K_e$ is known. At each possible base length there are at most $4d^3+d$ contributions to any one length, since there is at most one block of each type on each arm at that length, and at most $d$ centers. This proves the bound by $h$.

The test for an interior block, its neighbors and all center information needed there uses at most $r$ simulated steps. Center validity uses $s$ steps. The exterior is independent of the halt. These are polynomial-time tests, and directly joined lengths differ by at most four. Ordering neighbors lexicographically on each side now gives reciprocal ports computable in polynomial time. This supplies the tagged bijection at multiplicity $d$ and hence at every multiple of $d$, always at distance one.

## 3. Coloring from one avoided value

Given $a\in\mathcal A_H$, use the two partitions other than $P_{a(e)}$. Make a finite bipartite multigraph with a side for each of the two partitions, one vertex per class and one edge per arm between its classes. Both sides have degree $d$ at each vertex. It has a proper edge coloring with $d$ colors. Indeed counting incident edges gives Hall's condition, so one can remove a perfect matching repeatedly. Fix a deterministic choice by finite search.

Give each arm its resulting color. Every class in either of the two partitions has all $d$ colors. Use the arm color on all edges between blocks and on any center edge of that arm. This works at every actual center, since the actual partition is one of the two. Inside each block color a complete bipartite graph by the difference of the vertex indices modulo $d$, permuting colors so that the deleted edge would have had the arm color. This is a proper coloring on the graph, also on every doubly infinite chain. No decision of nonhalting was used.

Using any fixed $k$ colors gives a $k$-factor. One color gives a perfect matching and thus a pairing for every multiplicity, at distance one.

## 4. Computing an avoided value from a pairing

Suppose $d\nmid m$, $g$ is unbounded and a pairing satisfies (1). Fix $e$ and put $K=K_e$. For each arm let its exterior mean the union of all its $E_t$. We count only pairs having exactly one endpoint in this exterior.

First we show that these pairs can be listed effectively from the pairing. If a vertex in $E_t$ is paired outside this exterior, the other vertex is in the same component. Give the endpoints depth parameters $p=4t$ and $q$, respectively, where $q$ is the other vertex's length minus $K$. Their distance is at least $p+q-4$. Indeed, to leave the exterior one must return through its first entrance, at cost at least $p$. From that entrance reaching $I_r$ requires passing back through $r-1$ blocks, reaching a center traverses all its intervening blocks, and reaching another exterior requires entering it at its own first entrance. These give the stated lower bound also for $d=2$.

Write $w=\min(p,q)$ and $n=K+w$. Since the distance is at most $2n$,
$$
 \max(p,q)\le 2K+w+4.
$$
Compute $N\ge3$ with $g(N)>2K+4$. If $w\ge N$, the lower bound $2w-4$ exceeds both $1$ and $2(K+w)-g(K+w)$, a contradiction. Thus both depths are bounded by $2K+N+4$. Scan all exterior vertices up to this depth, using both directions of the pairing and all $m$ copies. This computes the full crossing list even if the halting behavior is unknown.

Let $u_{ij}$ be the number of right copies in the exterior of arm $(i,j)$ paired outside it, minus the corresponding number of left copies. On halting with value $b$, count in the component of each center $c$. Internal pairs in the finite interior use equal numbers of left and right copies. Pairs between different exteriors of the same component cancel in the signed sum. The remaining excess in the interior therefore gives
$$
 \sum_{P_b(i,j)=c}u_{ij}=m \qquad\text{for every }c.               \tag{3}
$$

All three systems cannot hold. Comparing $P_0$ and $P_2$ gives $u_{c,0}=u_{c-1,0}$ for all $c$. Then the $P_1$ equation for column zero makes $m$ a multiple of $d$. Output the least index of a failed system as $a(e)$. Equation (3) guarantees avoidance whenever needed.

For a $k$-factor, take $m=k$. At each vertex order the $k$ selected edges by neighbor name and pair the corresponding ports across each selected edge. This is a pairing at distance one, so the argument applies with $g(n)=2n$. A proper $d$-edge coloring supplies the case $k=1$. This proves both uniform reductions claimed for factors and colorings.

## 5. Polynomial time at every bounded saving

Let $g\le C$ for a fixed constant $C$. We describe a pairing for one copy. On each of the finitely many indices with $2K_e<C+1$ use the edge matching of Section 3, hardwiring one valid avoided value for each such index. This is a finite choice and asserts no algorithm for finding these constants from a machine index.

Everywhere else match each block internally by the cyclic shift of one between its two sides, which avoids the missing edge. Make the following changes only when the machine halts at step $s$. Each center chooses its lexicographically first arm. Pair the center directly to the distinguished right vertex in $E_s$ of that arm. For each $t\ge s$ on this arm, pair the distinguished left vertex of $E_t$ to the distinguished right vertex of $E_{t+1}$, matching the nondistinguished vertices in each such block by equal indices. Leave the other blocks unchanged.

These instructions give a bijection. On each changed arm the first distinguished right vertex of the modified suffix is used by the center, and every later one comes from its predecessor. The sole possible nonedge per center has distance
$$
 1+4s+4s=8s+1\le 2(K_e+4s)-C.
$$
The two endpoint lengths both equal $K_e+4s$. This proves (1).

A vertex in $E_t$ needs only the first $t$ machine steps to determine its status, including whether its inverse partner is a center. A center carries the time of its own creation, and the interior blocks use the unchanged matching. Both directions thus take polynomial time. Repeating on each copy finishes the proof.
