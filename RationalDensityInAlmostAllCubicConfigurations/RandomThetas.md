# Many induced thetas in almost every cubic configuration

An abstract $n_3$ configuration has $n$ points and $n$ three-element lines, with three lines through each point and no repeated point pair. Equivalently its incidence graph is bipartite and cubic on two sides of size $n$, simple and without four-cycles. A theta is the union of three paths between the same two vertices, with pairwise disjoint interiors.

**Theorem.** Let $h$ be the largest even integer at most $(5/7)\log_2 n$ and put $s=\lfloor n^{1/8}\rfloor$. With probability tending to one the following properties hold.

1. Every cut into two nonempty sets with at most three crossing edges isolates a single vertex.
2. There are $s$ vertex-disjoint induced thetas with all three paths of length $h+1$. For each theta its internal vertices have distinct neighbours outside the theta and these neighbours form an independent set. Deleting the theta and all these neighbours leaves a nonempty connected graph.

The conclusions hold for uniform labelled configurations, uniform unlabelled isomorphism types preserving the two sorts, and uniform types up to duality. In the labelled model we may prescribe $s$ distinct point labels in advance and get one as an endpoint of each of the disjoint thetas. For any fixed $0<\gamma<1/7$ one may replace $1/8$ by $\gamma$.

This is the graph part of a method for studying rational realization by forgetting a theta. For the context of exact incidences and exterior coordinates see [*The decidability frontier of Diophantine problems*, §8](https://hexagonmath.org/pdf/2612.00860v1) and [*Sparse Point-Line Incidence Systems*](https://arxiv.org/abs/2612.08355). The proof below is purely combinatorial.

## The pairing model and cuts

Give each vertex three labelled stubs and take a uniform bijection from the $3n$ left stubs to the $3n$ right stubs. Write $(m)_j=m(m-1)\cdots(m-j+1)$. Specifying $j$ compatible distinct pairs has probability $1/(3n)_j$.

The event $E$ of simplicity and no four-cycles has probability tending to $e^{-6}$. The numbers of double-edge pairs and four-cycles have means
$$
 \frac{18n^2}{(3n)_2}\longrightarrow 2,\qquad
 \frac{\binom n2^2\,6^4}{(3n)_4}\longrightarrow4.
$$
In any fixed joint factorial moment, vertex-disjoint patterns give the product of the corresponding limiting means. Any overlap of distinct cycles has a component with more edges than vertices, and thus contributes $O(n^{-1})$ in total by summing over the finitely many abstract patterns. This gives independent Poisson limits, or one can apply the Bonferroni inequalities to the sum of the counts. Every simple graph has $6^{2n}$ stub assignments, so conditioning on $E$ is uniform.

The two vertex counts on one side of a cut of size at most three differ by at most one, by subtracting the stub counts. Taking complements and exchanging colours as needed, they are $(k,k)$ or $(k,k+1)$ with $k\le n/2$. The case $k=0$ is empty or a singleton. For $k=1$ simplicity precludes the required internal edge count. For $k\ge2$ upper bounds for the expected counts are
$$
 \binom nk^2\frac{1+9k(n-k)}{\binom{3n}{3k}},\qquad
 \binom nk\binom n{k+1}\frac{\binom{3k+3}3}{\binom{3n}{3k}}.
$$
At most one of the $3k$ images can be outside in the balanced case, and none in the unbalanced case. Since $\binom{3n}{3k}\ge\binom nk^3$ by splitting into three groups, both bounds are at most $Cnk^2(k/n)^k$ for an absolute constant $C$. They tend to zero for fixed $k\ge2$ and are bounded by the summable $Ck^3 2^{1-k}$. This proves the cut assertion after conditioning.

## Simultaneous growth from prescribed roots

Use $s=\lfloor n^\gamma\rfloor$, $0<\gamma<1/7$. Grow a breadth-first forest from these $s$ point roots in parallel. Each root starts three different branches, one per stub. In round $j$, starting at $j=0$, expose all free stubs from depth $j$. Give each newly reached vertex to its first incoming branch, and discard subsequent edges to it from the forest. All vertices of a layer have the same colour. Earlier layers have no free stubs, so a collision only hits a vertex already discovered in this round.

Without collisions, each branch would have $2^h$ available stubs at depth $h$. A collision in round $j<h$ instead of a fresh vertex loses two possible outgoing stubs and consumes one already counted, costing at most $3\cdot2^{h-j-1}$ in the total eventual frontier. There are at most $3s2^j$ exposures in that round, each with conditional collision probability $O(s2^j/n)$ since $s2^h=o(n)$. The expected total deficit divided by $2^h$ is therefore
$$
 O\left(\sum_{j<h} s^2 2^j/n\right)=O(n^{2\gamma-2/7})=o(1).
$$
By Markov's inequality, simultaneously every branch retains at least $2^{h-1}$ free stubs with probability tending to one.

Now the free frontier is on the left. All remaining right vertices with free stubs are entirely fresh, since each earlier right layer has been processed. Write $N$ for their number, with $N=n-o(n)$, and $M=3N$. For one root let $b_1,b_2,b_3$ be the frontier sizes in its three branches. Count fresh right vertices receiving exactly one stub from each of these sets. Conditionally on the exploration the mean of this count $Z$ is
$$
 \mu=N\,\frac{6b_1b_2b_3}{(M)_3}\ \gg\ 2^{3h}/n^2\ \gg\ n^{1/7}.
$$
For two distinct fresh vertices, the joint probability divided by the square of the single probability is
$$
 \frac{(M)_3^2}{(M)_6}\prod_{i=1}^3(1-1/b_i)\le1+O(1/n).
$$
By the variance bound, $\Pr(Z=0)\le 1/\mu+O(1/n)$. Summing over the $s$ roots still gives $o(1)$. A successful vertex closes three paths of length $h+1$ from its root. Using one per root gives vertex-disjoint thetas, since the forest is disjoint and a closing vertex uses all three stubs for only one root.

## The exterior after deletion

The preceding adaptive exploration need not preserve the distribution of the exterior of the chosen theta. We instead show that with high probability **every** theta of these lengths at the prescribed roots has the required exterior.

The abstract theta has $t=3(h+1)-1$ vertices, equally divided between the two colours, and $t+1$ edges. For a fixed root the expected number of stub embeddings is at most
$$
 \frac{n^{t-1}6^t}{(3n)_{t+1}}=O(2^t/n^2)=O(n^{1/7}),
$$
since both degree-two and degree-three vertices have six ways to assign their incident stubs. Conditional on one such embedding, expose the single unused stub at each internal vertex. Require distinct fresh neighbours, then expose the remaining two stubs at each of those neighbours and again require distinct fresh vertices outside both layers. The total failure probability is $O(t^2/n)$. This ensures the induced and independence conditions. After deleting the theta and its first neighbours, the remaining pairing is uniform on two sides of the same size $N=n-O(t)$. All remaining degrees are three except for $d=O(t)$ vertices of degree two per side. The equality of the counts follows from the balanced path parity and the two outgoing stubs at each first neighbour.

Let $m=3N-d$. A disconnected pairing has a nonempty union of components with $2\le k\le m/2$ stubs per side. Its probability is bounded by
$$
 \sum_{2\le k\le m/2}\frac{A_k^2}{\binom mk},\qquad
 A_k=[x^k] (1+x^2)^d(1+x^3)^{N-d}.
$$
For $p=k/m$, put $x=(p/(1-p))^{1/3}$ and $H(p)=-p\log p-(1-p)\log(1-p)$. Bounding the coefficient by evaluation and using $N-d\le m/3$ gives
$$
 A_k\le \exp(mH(p)/3+dx^2).
$$
Stirling's bounds give $\binom mk\gg e^{mH(p)}/\sqrt k$. As $dx^2=O((\log m)(k/m)^{2/3})=o(k)$ uniformly, each summand is at most
$$
 C\sqrt{k}\exp\left(-\frac{k}{3}\log(m/k)+o(k)\right).
$$
For $k\le\sqrt m$ this sums to $O(m^{-1/3})$ by comparison with $\sum_{k\ge2}\sqrt k(2m^{-1/6})^k$. The rest is exponentially small in $\sqrt m$ since $\log(m/k)\ge\log2$.

The expected number of bad embedded thetas over all prescribed roots is consequently
$$
 O\left(n^{\gamma+1/7}\big((\log n)^2/n+n^{-1/3}\big)\right)=o(1).
$$
Conditioning on $E$ keeps all these vanishing error probabilities. This proves the labelled result.

## Uniform isomorphism types

To pass to uniform types it suffices to show that the expected number of nonidentity colour-preserving automorphisms of the labelled graph tends to zero. We include the estimate because a vanishing probability of symmetry alone need not justify this change of sampling.

Work in the pairing model, counting only simple outcomes. Every automorphism of the graph preserving the two sides lifts uniquely to permutations of the stub sets preserving the matching, because each edge is determined by its endpoints. Suppose it moves $a,b$ vertices on the two sides, in $c,d$ nontrivial cycles, respectively. At an additional $f,g$ fixed vertices the lifts act nontrivially on the stubs. Write $A=a+b>0$. Both lifts move the same number $k$ of stubs, and the number $l$ of nontrivial stub cycles is also common. We have
$$
 2k\ge3A+2(f+g),\quad k\le 3A,\quad
 l\le\min(3c+f,3d+g).
$$
Indeed each moved edge touches a moved vertex by simplicity. A vertex cycle contributes at most three stub cycles, as each must visit a given vertex of that cycle. At a fixed vertex a nontrivial permutation of three stubs contributes just one.

For fixed parameters the number of candidate lift pairs is bounded by
$$
 C^A\frac{n^{A+f+g}}{c!\,d!\,f!\,g!}.
$$
For example, list the $a$ moved vertices in order, cut the list into $c$ ordered cycles in at most $2^a$ ways and divide by $c!$ for the possible orders of the cycles. Choose the additional fixed vertices by subsets. At each affected vertex there are at most six stub choices, and $f+g=O(A)$.

For fixed lifts the matching must conjugate them. With $m_j$ cycles of length $j\ge2$ on each side the probability is
$$
 \frac{\prod_{j\ge2}j^{m_j}m_j!}{(3n)_k}
 \le\frac{k^l}{(3n/e)^k},
$$
and unequal cycle data give probability zero. The numerator bound uses $jm_j\le k$. The denominator bound follows by comparing the geometric mean of the first $k$ descending factors with that of all $3n$ and applying the elementary factorial lower bound.

Set $T=c+d+f+g$. Then $k^T/(c!d!f!g!)\le e^{4k}$ by expanding four exponential series. The expected contribution is therefore at most
$$
 C_1^A n^{A+f+g-k}k^{l-T}\le C_2^A n^{-A/4},
$$
since $A+f+g-k\le-A/2$ and $l-T\le(c+d-f-g)/2\le A/4$. There are only polynomially many parameter tuples per $A$, absorbed into a further exponential factor. Summation and conditioning on $E$ prove the expectation bound.

Write $G=S_n\times S_n$. Each type contributes exactly $|G|$ to the sum of automorphism counts over its labellings. Thus for any invariant bad property its proportion among types equals the labelled expectation of its indicator times the automorphism count, divided by the labelled expected automorphism count. This tends to zero whenever the labelled probability does. Finally duality groups at most two types together, and the unrooted conclusion is duality invariant. This proves all variants.

*Status.* Written proof. The probability estimates concern the incidence graph alone. Transferring them to arithmetic statements requires a geometric realization theorem.

