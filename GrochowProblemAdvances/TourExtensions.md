# Size of a path polytope projecting onto directed tours

**Theorem.** Suppose a real affine map takes the entire directed simple $s$–$t$ path polytope on a complete digraph with $m$ internal vertices onto the convex hull of permutation matrices of $n$-cycles. Then

$$
m\ge n^{\Omega(n)}.
$$

Conversely, $(n-1)!$ internal vertices suffice.

This gives a negative answer for directed tours in [Jukna's question, Grochow 5.3](https://arxiv.org/pdf/1510.08417#page=10). The [cycle cover alternative](../GrochowQuestions/Paths.md) admits a polynomial extension. We require the map to be valid on every simple path. The lower bound extends to undirected path sources by precomposing with the map adding opposite arc coordinates, which maps directed paths onto undirected paths. We make no assertion for projections from proper faces or for undirected tour targets.

For the upper bound, index the internal vertices by tours and output the tour indexed by the first internal vertex, using a fixed tour for the direct path. This is linear in the arcs leaving $s$.

For the lower bound, suppose along a sequence tending to infinity that $\log_n(m+2)=o(n)$. We use [isolated gaps in a path](../FurtherGrochowProblems/RealPaths.md) to shorten lifts of tours. The new ingredient is a consistency argument. Almost all of the positive weight representing a typical tour arc must complete triangles with two independently chosen lifts. This will force a typical source transition to contribute essentially to only one row of the tour.

## 1. A normalized pair expansion

Write $F(w)$ for the path image, using a word of distinct internal symbols. Assume $m\ge4$, as holds for large $n$ by counting vertices. For distinct symbols set $Q_{uv}=F(uv)-F(v)$ and put $Q_{uu}=0$. Define

$$
r_u=m^{-1}\sum_v Q_{uv},\qquad W_{uv}=Q_{uv}+r_v-r_u.
$$

Arc cancellation gives

$$
F(v_1\cdots v_k)=F(v_k)+r_{v_1}-r_{v_k}
 +\sum_{i<k}W_{v_i v_{i+1}}.
\tag{1}
$$

In particular $W_{uu}=0$ and every row of the array of matrices $W$ has the same mean $\mu=m^{-1}\sum_u r_u$. The effect of deleting $v$ between $u,w$, with sign old minus new, is

$$
D(u,v,w)=W_{uv}+W_{vw}-W_{uw}.
\tag{2}
$$

All target row and column sums of each $W$ and $D$ vanish.

## 2. Negative mass of a nonnegative function

Fix one target entry and use lower-case $f$ for this scalar path statistic, suppressing the target indices of $W,r,\mu$. The argument in this section works for any nonnegative scalar affine path statistic. Let $b_1$ and $b_m$ be the mean on single symbols and the mean on uniform permutations of all symbols, respectively. Put $b=b_1+b_m$. We claim

$$
L=\max_M\sum_{(u,v)\in M}(-W_{uv})_+\le C b,
\tag{3}
$$

where $M$ ranges over collections of ordered pairs disjoint as sets of symbols and $C$ is absolute.

From (1), $b_m=b_1+m\mu$, since each ordered pair of distinct symbols is consecutive with probability $1/m$. Hence $m|\mu|\le b$. Write $c_v=m^{-1}\sum_u W_{uv}$. We have

$$
\sum_{u,v}|W_{uv}|\le C_0m(L+b).
\tag{4}
$$

Indeed all ordered pairs of distinct symbols can be partitioned into at most $4m$ disjoint collections by greedy coloring, since a pair meets fewer than $4m$ others. This bounds the negative mass by $4mL$, and the signed sum is $m^2\mu$.

First bound $P=\sum_v(c_v)_+$. Let $S=\{v:c_v>0\}$ and include each element of $S$ in $T$ independently with probability $p$. For the remaining set $J=[m]\setminus T$, if nonempty, the mean on a random ordering of $J$, multiplied by $|J|$, is

$$
\sum_{v\in J} f(v)+\sum_{u,v\in J}W_{uv}\ge0.
$$

The inequality holds for empty $J$ too. The double sum equals

$$
m^2\mu-m\mu |T|-m\sum_{v\in T}c_v+\sum_{u,v\in T}W_{uv}.
$$

Taking expectations, the last term is bounded in absolute value by $p^2 C_0m(L+b)$, since $W_{uu}=0$. By nonnegativity of the singleton values,

$$
p P\le 3b+C_0p^2(L+b).
\tag{5}
$$

Choose a maximizing $M$ in (3) with only negative pairs. Independently retain each pair with probability $q$. For the retained pairs let $U$ be their tails and $V$ their heads, with $k=|U|=|V|$. Use each retained pair in order as one block, and all other symbols as singleton blocks. Order these $m-k$ blocks uniformly. The mean singleton term in (1) is at most $2b_1$ since $m-k\ge m/2$. The endpoint potential contributes

$$
\frac{\sum_{u\in U} r_u-\sum_{v\in V}r_v}{m-k}.
$$

This is $O(b)$ uniformly. Indeed condition an ordinary uniform permutation on ending at $v$. For each tail other than $v$ every symbol distinct from that tail is equally likely as successor. Thus its conditional mean in (1), summed over the whole word, gives

$$
0\le f(v)+\frac m{m-1}(\mu-r_v)+m\mu.
$$

In particular $(r_v-\mu)_+\le f(v)+b$, and $\sum_v |r_v-\mu|\le 4mb$ since the deviations sum to zero.

The transitions within blocks contribute $-qL$ in expectation over the retention. For fixed retained blocks the mean sum of the remaining transitions equals

$$
\frac{1}{m-k}
\left(
m^2\mu-km\mu-m\sum_{v\in V}c_v
+\sum_{u\in U,v\in V}W_{uv}
-\sum_{(u,v)\ {\rm retained}} W_{vu}
\right).
$$

In fact a block end can precede a block start with probability $1/(m-k)$ except within the same block. Exclude rows $U$ and columns $V$, and remove the reverse transitions inside retained blocks. The first three terms after division are bounded above by $O(b+P)$ since the negative mass of the $c_v$ is at most $P+b$. In the double sum the diagonal pairing of each retained tail with its own head is negative and may be dropped for an upper bound. The other pairs have joint retention probability $q^2$, so (4) bounds their expected absolute contribution after division by $2 C_0 q^2(L+b)$. For the reversed transitions the negative mass is at most $L$ by disjointness, contributing at most $2qL/m$ in expectation.

The mean path value is nonnegative. Thus

$$
qL\le O(b+P)+2 C_0 q^2(L+b)+2qL/m .
$$

Fix $q>0$ sufficiently small and absorb the last two coefficients of $L$, giving $L\le C_1(b+P)$. Now use (5) with a sufficiently small fixed $p>0$ to absorb the remaining multiple of $L$. This proves (3).

For a tour $\pi$ define $B(\pi)=\sum_i L_{i,\pi(i)}$ with the subscripts restored. Each of the two mean matrices is doubly stochastic. A uniform tour uses any given off-diagonal position with probability $1/(n-1)$, so

$$
\mathbb E B(\pi)=O(1).
\tag{6}
$$

## 3. Bounds for forests and endpoints

Write $E_{uv}=F(v)+r_u-r_v$ for the endpoint term in (1). Entrywise,

$$
E_{uv}\ge -C b.
\tag{7}
$$

Here and below absolute constants can increase from line to line. Indeed, in the scalar notation the conditional inequality for an ending symbol gives $f(v)+\mu-r_v\ge -b$. Conditioning instead on starting at $u$ gives

$$
0\le \frac{\sum_{v\ne u}f(v)}{m-1}
+\frac m{m-1}(r_u-\mu)+\frac{m^2\mu-m c_u}{m-1}.
$$

Every ordered pair except those entering $u$ has probability $1/(m-1)$ of occurring. Since $|c_u|\le P+b=O(b)$, we get $r_u-\mu\ge -O(b)$ as required. Also every endpoint term has entries bounded in absolute value by a constant and total absolute mass $O(n)$, directly from its definition. Include $F(\varnothing)$ in the list of endpoint terms for these estimates.

A directed linear forest is a collection of disjoint directed paths. For any such forest $H$ on the source symbols and any target positions $T$,

$$
\sum_{e\in H}\sum_{ij\in T}(W_{e,ij})_+
\le \max_{\pi}\#\{i:(i,\pi(i))\in T\}+C\sum_{ij\in T} b_{ij},
\tag{8}
$$

where the maximum ranges over tours. Concatenate the paths to make a word. The negative mass at each position in the whole word is at most $2L_{ij}$ by alternating its edges. Apply (1), (3) and (7). In particular the first term is at most one for positions in one row or one column, and at most two for a directed triangle when $n>3$.

There are nonnegative matrices $A_u$ such that

$$
W_{uv}+A_u+A_v\ge0,\qquad \sum_u A_{u,ij}\le 2L_{ij}.
\tag{9}
$$

For each target position separately, choose a pair with greatest remaining negative magnitude, charge that magnitude to both symbols and discard all pairs incident with either. Continue until no negatives remain. The chosen pairs are disjoint and each discarded negative is covered.

Put $a_u=\sum_{ij}A_{u,ij}$. Thus $\sum_u a_u=O(n)$. The positive part $W_{uv}^+$ is dominated by the shifted matrix in (9), whose row and column sums equal those of $A_u+A_v$. In particular

$$
\tfrac12\|W_{uv}\|_1=\|W_{uv}^+\|_1\le a_u+a_v
\tag{10}
$$

with entrywise norms.

## 4. Large contributions on a random tour

For each tour $\pi$ choose any word $w(\pi)$ with mean deficit

$$
\mathbb E_\pi d_\pi(F(w(\pi)))=o(n),\qquad
d_\pi(Y)=n-\sum_i Y_{i,\pi(i)},
$$

under the uniform distribution on tours. Initially exact lifts exist since each target vertex must be the image of a source vertex. We will need the following assertion also after shortening. Put $p_e(i)=(W_{e,i\pi(i)})_+$ for every ordered pair of distinct source symbols. In sums indexed by a word we use just its consecutive pairs. Then

$$
\mathbb E_\pi\sum_{e\in w(\pi)}
\left(\sum_i p_e(i)-\max_i p_e(i)\right)=o(n).
\tag{11}
$$

Choose integers $k$ with $1+\log_n(m+2)=o(k)$ and $k=o(n)$. Set

$$
\eta=\max\{n^{-1/4},\sqrt{k/n}\},\qquad \theta=\eta/(2k).
$$

Thus $\eta=o(1)$ and $n\theta\to\infty$. For any fixed nonnegative matrix of total mass at most one and entries at most $\theta$, the probability that its mass along $\pi$ exceeds $\eta$ is at most

$$
\frac{(2/\eta)^k}{(n-1)(n-2)\cdots(n-k)}.
$$

Indeed the sum of products over ordered selections of $k$ distinct arcs along such a tour is at least $(\eta/2)^k$ by successive choice. Any prescribed $k$ distinct arcs occur with probability at most the reciprocal falling product, by contracting paths or by incompatibility. The unrestricted sum of products is at most one.

Apply this to $W_{uv}^+/(a_u+a_v)$ with entries at least $\theta$ zeroed out, skipping zero denominators. Also apply it to the positive parts of all endpoint terms divided by $Cn$, whose entries are $O(1/n)$. The union bound over $O((m+2)^2)$ matrices is $o(1)$ since the probability bound is at most $n^{-k/2}$ for large $n$. Every word uses each symbol at most twice as an edge endpoint. Consequently the expected positive mass along $\pi$ from the discarded small entries and the endpoint term together is $o(n)$ even for the chosen words. On the exceptional event use the uniform $O(n)$ bound from (10).

Mark $i$ uniformly and independently, put $j=\pi(i)$ and keep the edges $e=uv$ of the word satisfying

$$
W_{e,ij}>0,\qquad W_{e,ij}\ge\theta(a_u+a_v).
\tag{12}
$$

Use $W_{e,ij}$ as weight. Their total converges to one in mean absolute deviation. Its expectation is at least $1-o(1)$ by the deficit bound and the preceding estimate. Its excess over one is at most $C b_{ij}$ by (8), with mean $O(1/n)$.

## 5. Separating three groups of symbols

Let $S$ be a uniformly ordered triple of distinct target labels. We use its entries as named labels in any fixed order. Write $B_S=\sum_{i,j\in S,\ i\ne j} b_{ij}$. Then $B_S=O(1)$ and $\mathbb E B_S=O(1/n)$. For two of the labels $i,j$ take a uniform tour conditioned on $i\to j$. We also allow conditioning on two arcs making a directed path through the triple and containing $i\to j$. In both cases, averaging over $S$ gives the uniform marked tour of Section 4. Indeed for each tour and marked arc the third label has either $n-2$ choices or one prescribed choice. We can couple several such samples arbitrarily given $S$ as long as each has its stated marginal law.

For $a_u>0$, call a label large at $u$ if its row or its column in $A_u$ has sum at least $\theta a_u/2$. There are at most $4/\theta$ such labels. Use none when $a_u=0$. Assign $u$ to group $i$ if $i$ is its unique large label in $S$. Call $u$ bad if at least two labels of $S$ are large there. Put

$$
h_u(S)=\sum_{i\in S}\left(\sum_j A_{u,ij}+\sum_j A_{u,ji}\right).
$$

Then

$$
\mathbb E\sum_{u\ {\rm bad}} h_u(S)=O(1/(n\theta))=o(1).
\tag{13}
$$

For each fixed label contributing to this sum, it must be sampled together with some *other* large label at $u$. The probability is $O(1/(\theta n^2))$ by a union bound. The sum of all marginal weights is $2\sum_u a_u=O(n)$.

For each edge in (12) choose the endpoint with greater row $i$ sum in its $A$ matrix, and likewise the endpoint with greater column $j$ sum, breaking ties deterministically. By (9) and the zero sums of $W$ each chosen marginal is at least half the edge weight. In particular the corresponding label is large there. Discard the edge if either choice is bad. The cost is at most $4\sum_{u\ {\rm bad}}h_u(S)$ since each symbol is incident with at most two edges. Otherwise the two chosen endpoints are distinct and in groups $i,j$. Denote the surviving weighted forest by $P_{ij}$. Its source edges can point either way between these groups. Its total weight is still $1+o(1)$ in mean absolute deviation.

## 6. Consistency forces triangles

Each symbol has two slots, one for an entering edge and one for a leaving edge. Record a forest on a group by the vector of weights occupying its slots, using zero for vacancies.

**Slot comparison.** For $P_{ij}$ and $P_{il}$ on the same triple, the expected $\ell^1$ distance of their vectors on group $i$ is $o(1)$. The same holds for $P_{ji},P_{li}$ there.

Start with $P_{ij}$. At all slots of group $i$ where the second vector is larger and the proposed edge points into group $l$, remove the old edge if present and insert the proposed one. No slot conflicts occur, and the new edges end at sinks in the previously unused group, so there is no cycle. Each old edge uses just one slot in group $i$. The weight gain is exactly the sum of the indicated positive differences. By (8) on the two positions in row $i$, the new total is at most $1+C B_S$. Thus the expected gain is $o(1)$. Starting afresh, do the same for proposed edges leaving group $l$, now using sources. Interchange the two forests for negative differences. The column version uses the same argument. By comparison with a third forest for the other choice of destination or origin, two samples of the *same* arc also agree in expected slot distance up to $o(1)$ at either end.

Take $P_{ij},P_{jl},P_{li}$ on the triple. For each two consecutive target arcs, their slot conflicts have expected total minimum weight $o(1)$. Indeed, sample one auxiliary tour containing those two arcs, and form both auxiliary forests from its one chosen word. These forests have disjoint slots since they lie in that word and connect different group pairs. Transfer this statement to the original two forests by the same-arc comparison on their common group. At each slot the minimum of the original weights is at most the sum of the two absolute changes.

Delete the cheaper edge at every conflict, breaking ties by fixed order and counting an edge deleted twice only once. The remaining union has in-degree and out-degree at most one and expected total weight $3+o(1)$. A two-cycle is impossible since both edges would be in the same forest. Break each cycle by removing a cheapest edge. If $M$ is the weight before breaking and $N$ the portion outside three-cycles, the weight left is at least

$$
\tfrac23 M+\tfrac1{12}N.
$$

By (8) for the three target positions it is at most $2+C B_S$. Hence $\mathbb E N=o(1)$. In particular all but expected weight $o(1)$ of $P_{ij}$ lies on three-cycles of the union after conflict removal and before cycle breaking.

## 7. Independent completion and concentration

Now sample the three forests independently given $S$, each using only its own single-arc conditioning. Given $S$ and the last two forests, list all possible source edges between groups $i,j$ closing a directed triangle with one edge from each of those forests. Keep only those satisfying (12) for $ij$, calling the resulting set $R$. This list is independent of the first tour given $S$ and the auxiliary forests. In each orientation it is a matching. Indeed the closing edge's tail determines the incoming auxiliary edge there, which determines its predecessor in the other forest. Its head likewise determines both successors. Applying (8) separately in each orientation gives

$$
\theta\sum_{uv\in R}(a_u+a_v)\le \sum_{e\in R} W_{e,ij}\le 2+O(B_S).
$$

Conditional on $S$ and these two forests, any target arc other than $i\to j$ occurs in the first tour with probability at most $1/(n-2)$ by contraction. Thus (10) gives

$$
\mathbb E\sum_{e\in R}\sum_{r\ne i}p_e(r)=O(1/(n\theta))=o(1).
$$

Choose a maximizing row on each edge of the first word, breaking ties by row index. If this row differs from $i$, then $p_e(i)\le\sum_{r\ne i}p_e(r)$. Every edge of $P_{ij}$ on a surviving triangle is in $R$. The expected weight lost to small entries, bad endpoints, conflicts and edges outside triangles is $o(1)$ for the marked arc. Hence the expected sum of $p_e(i)$ over edges where $i$ was not chosen is $o(1)$. The marked tour is uniform, so multiplying by $n$ proves (11).

## 8. Shortening the words

Start with one fixed exact lift for every tour. Retain the first and last symbols throughout, leaving words of length at most two unchanged. For any subsequence so retained, charge each gap between successive retained symbols the deficit of the image obtained by deleting only the original symbols in that gap. These costs are nonnegative and add to the current deficit, since the changes of source arcs add and the original deficit is zero.

For two adjacent gaps with retained symbols $u,v,w$, let $a$ be their combined cost and $b'$ the cost of the merged gap after deleting $v$. Make these deletions in isolation in the original word. If $Y,Z$ are the images before and after deleting $v$, then

$$
d_\pi(Y)=a,\quad d_\pi(Z)=b',\quad Y-Z=D(u,v,w),\quad
b'-a=\sum_i D(u,v,w)_{i,\pi(i)}.
$$

Each aligned difference is at most $1-Z_{i,\pi(i)}\le b'/3$. Indeed a different tour must differ in at least three successors, since swapping two would split the cycle. Take a convex combination to obtain the claim for $Z$.

Let $q_e=\sum_i p_e(i)-\max_i p_e(i)$. Use the preceding bound for the at most two rows maximizing the contributions on $uv$ and $vw$, choosing one per edge. For all remaining rows use (2) directly. This gives

$$
b'\le 3\left(a+q_{uv}+q_{vw}+\sum_i(-W_{uw,i\pi(i)})_+\right).
$$

Delete alternating interior symbols, choosing the parity that leaves at most half the total interior $a_u$ weight. Resolve ties deterministically. The merged pairs of gaps are disjoint as sets of gaps. The new shortcut edges form a directed linear forest, so their total aligned negative mass is at most $2B(\pi)$. Thus the new deficit is at most

$$
3d_\pi(F(w(\pi)))+3\sum_e q_e+6B(\pi).
$$

By (6) and (11), if the current mean deficit is $o(n)$ then so is the next. This induction is only for a fixed number of rounds.

After $h$ rounds the interior weight is at most $Cn2^{-h}$. Keep the first and last symbols of this interior, if present, deleting everything strictly between them in one step. The endpoint term in (1) is unchanged. By (10) the half norm of the difference is at most four times the interior weight, summing over the old and new internal edges. This bounds the deficit increase since the matrix difference has total sum zero. Choose $h$ fixed sufficiently large and then $n$ large. The mean deficit is then below $n/32$ with words of length at most four.

At least half the tours now have deficit at most $n/8$. For such a tour, outside at most $n/4$ rows the entry at the successor exceeds $1/2$, uniquely identifying it from the image. Each word can therefore serve at most $2^n n^{n/4}$ tours. There are at most $(m+1)^4$ words of length at most four. The product is $o((n-1)!)$ under $\log_n(m+2)=o(n)$, a contradiction. This proves the lower bound.
