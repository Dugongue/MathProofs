# Two crossing directions certify a site threshold

Let $p_c$ be the critical probability for independent nearest-neighbor site percolation on the square lattice. On the rectangle of vertices $[0,2n]\times[0,6n]$, give each site an independent uniform label in $[0,1]$. Choose the short or long crossing direction by a fair coin. Let $T$ be the first level at which the sites with labels at most that level cross in the chosen direction. Both opposite sides must be reached. Let $T'$ be an independent repetition, including a fresh coin.

**Theorem.** Write $m_n=\mathbb E T$ and $D_n=\mathbb E|T-T'|$. Both numbers are rational. At every integer $n\ge1$,

$$
 \tfrac12 D_n\le\mathbb E|T-p_c|\le 200D_n,\qquad
 |m_n-p_c|\le 200D_n.
$$

There exist absolute $C,\alpha>0$ such that for $u\ge0$,

$$
 \Pr(|T-p_c|>u)\le C\exp(-n^\alpha u/C).
$$

Thus a single distribution provides a certificate for the error of its own mean, with no unknown constants in the stopping rule. Even its mean absolute error can be estimated within fixed factors without knowing the target. A finite counting method takes $2^{O(n)}$ bit operations. A sampling version below gives rigorous confidence intervals.

This is a finite observation approach to [Problem 316](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). [Zhang and Yang](https://hexagonmath.org/2612.02114v1) already obtain a certified rational series using lattice animals. [Mertens](https://doi.org/10.1088/1751-8121/ac4195) studies exact finite crossing polynomials. Here we focus on certifying errors from the dispersion of crossing levels. We do not infer a new numerical record or a closed form.

## 1. A finite test with explicit constants

Use also the matching graph, which adds both diagonals to each unit square. We use the classical matching-pair facts surveyed by [Grimmett](https://www.statslab.cam.ac.uk/~grg1000/papers/russo2.pdf). Its critical probability is $1-p_c$. In a rectangular array either there is a horizontal nearest-neighbor open crossing or there is a vertical matching closed crossing, exclusively. The latter finite alternative is the usual pixel duality, tracing the boundary of the open component attached to a wired left side. The closed cells bordering that boundary can meet at corners.

In **either** graph at its own critical probability the chance of a short crossing is at least $1/100$. To see this, tile the plane with disjoint blocks of $l\times l$ sites, $l=2n$. Mark a block if there is an open connection from it to the outer vertex layer of its centered three-by-three array of blocks, within that array. Such a path crosses one of four strips in the short direction. For example, for a right exit it goes from the last column of the central block to the rightmost column of the array, a distance $l$, staying in that strip after the last visit to the starting column. The array has $3l$ rows, so adding a row fits the test rectangle. Thus the marking probability is at most four times the short crossing probability.

An infinite simple open path from the origin visits only marked blocks. Starting at its first block, take the block immediately after the last visit to the index ball of sup radius two about the current index. Such last visits exist by simplicity. Each new index has sup distance three from the current one, hence 24 possibilities, and all selected indices have pairwise distance at least three since later selections stay outside every earlier ball. Their testing arrays are disjoint. For short crossing probability at most $1/100$, the probability of such chains of $k$ blocks is at most $24^{k-1}(4/100)^k$, tending to zero. The conclusion persists at slightly larger parameters by continuity and $24(4/100)<1$. This excludes such a probability at criticality.

It follows that $\Pr(T\le p_c)\ge1/200$ by the short direction, and $\Pr(T\ge p_c)\ge1/200$ by the long direction and duality. Conditional on $T$, the other draw lies on the opposite side of $p_c$ with probability at least $1/200$. On this event $|T-T'|\ge|T-p_c|$. This proves the upper error bound. The other inequalities follow by the triangle inequality and Jensen.

## 2. Why the measured error decreases at a power rate

At $p_c$ the nearest-neighbor short crossing probability $E$ is at least $1/100$, and the long probability $L$ is at most $99/100$ by Section 1. Declare an edge open if both endpoints are open. These bonds have square lattice symmetries and positive association by Harris's inequality. Their rectangle crossings are exactly the site crossings. Hence the [Köhler-Schindler and Tassion RSW theorem](https://arxiv.org/abs/2011.04618) gives $L\ge\psi(E)$ for an increasing homeomorphism of the unit interval independent of scale. Thus $L$ is bounded away from zero and $E$ away from one. Also $L\le E$ by comparison with a square, restricting a long crossing to its first square and fitting a square into the short test. Complementation gives uniform two-sided bounds in the matching model too.

In either graph, the critical probability that the origin reaches sup distance $r$ is at most $C_0 r^{-\alpha}$ for some $0<\alpha<1$. Indeed, place four strips of thickness $2j$ along the inside of the sides of $[-3j,3j]^2$. With probability bounded below, all four have long crossings of the opposite color in the complementary graph, by positive association. An arm from the origin leaving the square would cross a strip in the short direction, impossible by the finite alternative. Scales $j=4^i$ use independent strips across scales, proving the bound. By monotonicity it holds below criticality as well.

For either direction and either graph let $F(p)$ denote the corresponding crossing probability in its own occupation parameter. Explore clusters from a uniformly random perpendicular line of sites spanning the rectangle, chosen among all columns for a horizontal crossing or rows for a vertical crossing. Query the line, then search all adjacent unexplored sites from reached open sites. Every crossing meets the line. Record actual connected components to decide the event. At line distance $d\ge2$, a queried site must have a neighbor reaching distance at least $d-1$. The arm bound, a union bound over neighbors and averaging over the line give maximum query probability at most $C_1 n^{-\alpha}$ up to the graph's critical parameter.

For clarity the decision-tree inequality used here is the [OSSS inequality](https://www.ihes.fr/~duminil/publi/2017_PIMS.pdf), in the following elementary form. With Boolean answer $f$ and independent inputs of density $p$, run the tree on one configuration and successively replace its queried bits with independent fresh bits in query order. Conditional on the transcript the final configuration has product law, since unqueried bits are untouched and independent. Thus the initial and final answers differ with probability $2F(1-F)$. Before each replacement, given the past queries and their original answers, the hybrid still has product law. The probability of a change at the next bit $i$ is therefore $2p(1-p)$ times its pivotal probability. Summing and differentiating the product probability one coordinate at a time gives

$$
 F(1-F)\le C_1 n^{-\alpha}p(1-p) F'(p).
$$

Integrating the log odds derivative from a subcritical parameter up to criticality bounds the subcritical probability by $C_2\exp(-n^\alpha u/C_2)$ at distance $u$ from the critical parameter. Use the matching graph for the other tail. This proves the theorem and gives $D_n=O(n^{-\alpha})$ by integration.

## 3. Evaluation and a sampling alternative

For $N=(2n+1)(6n+1)$ let $c_i$ be the average of the two counts of crossing configurations with $i$ open sites. The distribution function of $T$ is $F(p)=\sum_i c_i p^i(1-p)^{N-i}$. Integrating $1-F$ and $2F(1-F)$ gives the two desired numbers

$$
 m_n=1-\sum_i\frac{c_i}{(N+1)\binom Ni},\qquad
 D_n=2\left(1-m_n-\sum_{i,j}\frac{c_i c_j}{(2N+1)\binom{2N}{i+j}}\right).
$$

For each orientation sweep by rows of $2n+1$ sites. Keep the open subset on the current row, its connectivity partition through processed rows, two flags per component recording contacts with the starting and destination sides, a bit recording a completed crossing and the total open count. Add the next row by joining horizontal neighbors and joining to open predecessors, updating flags and testing whether any component touches both sides before forgetting the old row. A vanished component cannot participate later. Thus summing counts into each new state is exact by induction. The partitions are noncrossing by planarity, so there are at most Catalan many for a fixed subset, and all flags together cost $O(n)$ bits. Each row has $2^{O(n)}$ possibilities and every count uses at most $N+1$ bits. The final rational sums have polynomial bit lengths by using factorial denominators. This proves the stated time bound.

In particular $m_1+\sum_{j\ge0}(m_{2^{j+1}}-m_{2^j})$ converges absolutely to $p_c$. For the signed remainder at any dyadic cutoff use $200D_n$ as an absolute bound. Taking successive intersections of the certified intervals also gives monotone endpoints.

Alternatively take $m$ independent samples of $T$ at one scale. Put $a=1/400$ and $k=\lceil am\rceil$. Use the interval from the $k$th smallest to the $k$th largest. It misses $p_c$ with probability at most $2e^{-2ma^2}$ by Hoeffding's inequality on the two side counts. Its expected width is at most $2\mathbb E|T-p_c|/a$, since each endpoint is at distance at most the sum of all sample distances divided by $k$. Rounding labels to a mesh of step $h$ perturbs thresholds and order statistics by at most $h$, so widen both ends by $h$. This uses finite random bits for dyadic meshes. To stop adaptively at the first sufficiently narrow interval across dyadic scales $n=2^j$, assign failure probabilities $\eta 2^{-j-1}$, choose the corresponding sample sizes and use $h=2^{-j}$. The widths go to zero almost surely by summability of their expectations. Coverage at the selected scale is at least $1-\eta$. This argument needs no estimate of the critical exponent.


In the finite checks we wire each of the two opposite sides separately by an exterior vertex for horizontal crossings. Joining the two vertices is equivalent to a crossing, since any simple path between them uses only ordinary sites internally. Label 1 denotes the starting side and 2 the destination. For vertical crossings only the starting side needs a label since the entire destination is the final row. The row transition determines a unique sequence of states for each sequence of row masks. In the graph solver each transition is a ternary relation between consecutive states and a mask, so counting satisfying assignments gives the desired multiplicities. This is the same use of shared finite decisions as in discrete control.

With three columns and seven rows the exact values are $m_1=20058403/35814240$ and $D_1=2170842115177577/9661116060310176$. These small-board values test the formulas. The stated error bound is uninformative at that size.
