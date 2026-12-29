# Expected polynomial time for graph isomorphism at linear expected noise

**Theorem.** Let $G_0$ be an arbitrary simple graph on $n$ vertices. Independently toggle each unordered pair with probability $100/n\le p\le 1/2$, obtaining $G$. There is an always correct deterministic graph isomorphism algorithm satisfying

$$
\sup_{G_0}\mathbb E\!\left[\max_{\pi,Y}T(\pi G,Y)\right]=n^{O(1)}.
$$

Here $\pi$ ranges over vertex relabelings and $Y$ over all $n$-vertex graphs. The algorithm receives neither the center nor the perturbation. The same conclusion holds for independent, nonidentical edge probabilities in $[100/n,1-100/n]$.

Anastos, Kwan and Moore prove polynomial-time canonical labeling with high probability at $100/n$ in [Theorem 1.3 of *Smoothed analysis for graph isomorphism*](https://arxiv.org/abs/2410.06095). We use their idea of finding distinguishable vertices in a random core and their disparity graph method. To control the mean running time, we bound the probability of **many** exceptions simultaneously, and allow a search whose cost depends on that count. The other ingredient is a [tail bound for disparity components](Disparity.md). The [separated-neighborhood theorem](SparseNoise.md) treats smaller perturbations under an additional hypothesis.

We use [Babai's quasipolynomial isomorphism theorem](https://arxiv.org/abs/1512.03547) with time $\exp(O((\log n)^b))$ for some fixed $b$. Choose an integer $a>b+3$, and put $L=\lceil(\log n)^a\rceil$. All estimates hold for sufficiently large $n$. Constants may depend on $a$.

## 1. Large signed supports

First work at a rate $p_*\in[90/n,100/n]$. Write $F$ for the independent random graph of toggles, so $G=G_0\triangle F$. Write $A$ for the adjacency matrix of $G$. The stable partition of ordinary color refinement is equitable, meaning that row counts to every cell are constant on each cell. Its space of cell-constant vectors is invariant under $A$, as is the orthogonal complement by symmetry. If $u,v$ have the same stable color, every vector

$$
w_j=A^j(e_u-e_v),\qquad j\ge0,
$$

therefore sums to zero on each stable cell.

**Lemma 1.** Suppose all edges except those within a set $P$ of at least $\epsilon n$ vertices have been fixed, where $\epsilon>0$ is constant. The remaining edges have the independent toggle law at $p_*$ around arbitrary fixed bits. Let $w$ be a fixed real vector, strictly positive throughout $P$, with arbitrary values elsewhere. The probability that $w$ sums to zero over every stable cell is at most $\exp(-\Omega(L))$.

**Proof.** Split $P$ into four nearly equal parts $X,Y,Z,U$. Let $r$ be an even integer of order $\log\log n$ large enough that $\binom r{r/2}\ge16L$. We shall produce many independent choices of neighbor profiles, followed by independent degree changes preserving all the profiles.

Take $\lfloor n^{3/5}\rfloor$ disjoint triples in $X$. In each triple choose two vertices $x_i,x'_i$ agreeing in the original bits on a set $Y_i\subset Y$ of size at least $|Y|/6$, with one common bit throughout that set. Each column has two equal bits, so pigeonhole over three pairs and two bit values.

Process these pairs in order. On the two rows to $Y_i$, require exactly $r$ toggles, to distinct columns unused by earlier successful choices, with exactly $r/2$ on each row. Record the columns, keeping their balanced assignment hidden. On the row from $x_i$ to $Z$, generate each toggle by activating it with probability $2p_*$ and, when active, tossing a fair coin. Require exactly one activation, at a previously unused $z_i$, and leave that coin hidden. If either requirement fails, reveal that trial fully. On success reserve the columns and $z_i$.

The conditional success probability at each trial is at least $n^{-o(1)}$. Only $O(r n^{3/5})=o(n)$ columns have been reserved. There are at least $\binom{\lfloor c n\rfloor}{r}\binom r{r/2}$ acceptable row patterns for some constant $c>0$, each of probability $p_*^r(1-p_*)^{2|Y_i|-r}$. The activation requirement has probability bounded below by a positive constant. Binomial domination gives at least $n^{1/2}$ successes except with probability $\exp(-n^{\Omega(1)})$. Conditional on the recorded data, the balanced assignments are independent and uniform. Later trials use the reserved sets, never the hidden assignments or coins.

Now expose everything else except edges into $U$ from the selected $x_i,z_i$ and their $r$ selected columns. Treat hidden fair toggles as absent for the moment. All current degrees apart from the held edges are independent of how the balanced assignments are made. Each column has one change of a known sign, and both rows have a fixed number of changes of that sign.

Using the held edges, require for each successful trial that $x_i,z_i$ have degrees congruent to zero modulo five before their final coin, and that its $r$ columns have pairwise distinct degrees congruent to two modulo five. This costs only $n^{-o(1)}$ in probability per trial. At each vertex at least $|U|/2$ of the held edges have one common base status. Requiring $k$ toggles on that side and none elsewhere into $U$ has probability at least

$$
\binom{\lfloor |U|/2\rfloor}{k}p_*^k(1-p_*)^{|U|-k}
\ge \exp(-O(r\log(r+2)))
\quad(0\le k\le 5r+5).
$$

These choices give consecutive degree values in one direction, enough to choose the column degrees greedily. Different vertices use disjoint edge sets, so the joint cost has negative logarithm $O(r^2\log(r+2))=o(\log n)$. Reveal the held edges. By independence at least $n^{2/5}$ trials qualify except with probability $\exp(-n^{\Omega(1)})$. Reveal all hidden choices of the other trials.

For every vertex $v$ let $\pi(v)$ be the vector counting its neighbors separately at each degree congruent to two modulo five. This and the degree are constant on stable cells. All profiles are invariant under the remaining fair toggles, since the two endpoints stay outside the counted residues both before and after their change. With the fair toggles absent all degrees are fixed. In each retained trial distinct balanced assignments give distinct profiles of $x_i$, by the distinct counted degrees of the selected columns. The profiles of these $x_i$ are independent because only the corresponding assignment alters their own rows and no assignment alters a degree. Expose them in order. Until $4L$ distinct profiles have appeared, the conditional chance of a repeat is at most $4L/\binom r{r/2}\le1/4$. Thus at least $4L$ appear except with probability $\exp(-n^{\Omega(1)})$.

After revealing the assignments, zero sums on the stable cells imply

$$
\sum_v w(v)\deg_G(v)\,e_{\pi(v)}=0.
$$

The remaining independent fair coins change this vector by columns of the form

$$
\pm\big(w(x_i)e_{\pi(x_i)}+w(z_i)e_{\pi(z_i)}\big).
$$

Their supports cover at least $4L$ coordinates, since both weights are positive even when the profiles coincide. A column basis must cover all these coordinates and each column uses at most two. Its rank is at least $2L$. Fixing all nonbasis bits leaves at most one successful assignment of the basis bits, of probability at most $2^{-2L}$. Including all exceptional probabilities proves the lemma.

## 2. From walk growth to small supports

For each pair define

$$
S_j=\bigcup_{i=0}^j\operatorname{supp} w_i,\quad
D_j=S_j\setminus S_{j-1},\quad S_{-1}=\varnothing,\quad S=\bigcup_{j\ge0}S_j.
$$

By Cayley–Hamilton $S=S_{n-1}$. To compute $w_{j+1}$ from $w_j$, expose the rows in $D_j$. Before this exposure, all pairs with both endpoints outside $S_{j-1}$ are untouched. This remains true for adaptive choices because the next rows are determined by earlier exposures alone. Empty new layers cause no difficulty. We continue for $n$ steps.

**Lemma 2.** With probability $1-\exp(-\Omega(L))$, every pair of the same stable color has $|S|<L$.

**Proof.** Put $h=\lfloor n/1000\rfloor$. If a new layer first has size at least $h$, one sign of $w_j$ occurs on at least $h/2$ new vertices. Take those vertices as $P$, negating the vector if needed. Reveal the remaining edges outside the interior of $P$. Lemma 1 applies conditionally, ruling out a stable tie except with probability $\exp(-\Omega(L))$.

It remains to bound growth without such a layer. While $s_j=|S_j|<4h$ and $f_j=|D_j|<h$, consider a target outside $S_j$. The next entry is a known baseline using the center on the new rows, plus the contributions of independent toggles from $D_j$. If the baseline is nonzero, no toggle suffices for a nonzero entry. Otherwise exactly one suffices, as every new coefficient is nonzero. For $f_j>0$ the conditional probability is at least

$$
\min\{(1-p_*)^{f_j}, f_j p_*(1-p_*)^{f_j-1}\}
\ \ge\ 60 f_j/n.
$$

It is harmless to use zero when $f_j=0$. These events are independent across targets. Thus the conditional expectation of $\exp(4f_j-f_{j+1})$ is at most one, since $1-x\le e^{-x}$ and $60(1-4/1000)(1-e^{-1})>4$. Freeze this product of factors before the first step violating either bound. Its mean after any number of steps is at most one.

If the cumulative size first reaches $4h$ without a large layer, the previous size $s_j$ is at least $3h$. Through that step the sum of the exposed layer sizes is $s_j$, and the sum of the new sizes is $s_j+f_{j+1}-2<2s_j$. If instead all $n$ steps finish below the thresholds with $|S|\ge L$, the same comparison holds since $f_n=0$. In either case the frozen product is at least $\exp(2L)$. Markov's inequality and a union bound over pairs, together with the large-layer estimate, prove the lemma.

## 3. A simultaneous tail in the random core

Let $C_*$ be the 20-core of $F$, obtained by repeatedly removing vertices of degree below 20. Any subgraph of minimum degree at least 20 lies in this core. Let $J$ count the vertices of $C_*$ which do not have singleton colors under ordinary stable refinement of $G$.

**Lemma 3.** For $1\le t\le L$,

$$
\Pr(J\ge t)\le n^{-9t/4}+\exp(-\Omega(L)).
$$

**Proof.** Discard the failure in Lemma 2 and the event $\Delta(F)>L$. The latter has probability at most $n(100e/L)^L$. We will estimate the intersection with the good events without conditioning any fresh edges on them.

Fix $t$ distinct proposed exceptional vertices $u_i$ and partners $v_i\ne u_i$ of the same proposed colors. Partners may repeat. Run the exploration of Section 2 on the matrix with columns $A^j(e_{u_i}-e_{v_i})$, using row vectors of length $t$ in place of scalars. Thus $S_j$ and $D_j$ now concern the union of supports. If the proposals are correct and the discarded events absent, the union $S$ has size at most $K=tL$. Each newly exposed row carries a nonzero vector.

At a step form the baseline for each target outside $S_j$ using the actual known rows and the center on $D_j$. There can be at most $K+KL$ targets with nonzero baseline on the event in question. Indeed at most $K$ are in the next support, and at most $KL$ can receive a toggle from the new rows. Mark the following fresh queries **before** reading their toggle bit, processing the edges of each step in a fixed order.

* Mark all pairs inside $D_j$.
* For an outside target, mark every query to it if its baseline is nonzero. Otherwise mark all queries to it after the first toggle to it in this step.

Only fresh edges are queried. On the indicated event the total number of marks is at most $N=4K^2(L+1)$. Internal queries number at most $K^2$. Queries to nonzero baselines number at most $K(K+KL)$ since the exposed layers are disjoint. In each step at most $KL$ targets can have an earlier toggle that step, accounting for at most another $K^2L$ queries overall. Let $Z$ count toggles at marks. On paths with at most $N$ marks its upper tail is bounded by that of $\operatorname{Bin}(N,p_*)$ without any conditioning. One can supply each marked query from a separate independent stream of Bernoulli bits and use the first $N$ bits of this stream for the bound.

Among the toggle edges queried, keep only those going to a zero-baseline outside target with exactly one toggle from the current layer. Each kept edge leads to a distinct newly reached vertex in the next layer. At most $2Z$ edges are discarded. In fact each internal or nonzero-baseline toggle is marked, and a group of $l\ge2$ toggles to the same zero-baseline target has $l-1$ marked toggles.

Put $B=S\cap C_*$. Every edge of the core incident with $B$ has been queried by the end of the $n$ steps. There are at least $10|B|$ such edges by the degree sum. Every kept one leads to a distinct vertex in $B$, so at most $|B|$ are kept. Therefore $2Z\ge9|B|\ge9t$. This is why overlapping supports do not cost an independence assumption.

For the fixed list the probability of the required marks is at most

$$
\Pr(\operatorname{Bin}(N,p_*)\ge \lceil9t/2\rceil)
\le (100eN/n)^{\lceil9t/2\rceil}=n^{-(9/2-o(1))t}
$$

uniformly for $t\le L$. A union bound over at most $n^{2t}$ proposals and the two discarded events proves Lemma 3.

## 4. Three rounds of singleton colors

Now take $F=F_0\cup F_1$ with independent edge probabilities $45/n$ and $55/n$ in the two independent graphs. Their union has rate $p_*=100/n-2475/n^2$ as required. For any desired rate $p$ in the theorem, first apply independent extra toggles of probability $(p-p_*)/(1-2p_*)$ to the center. Conditional on this new center all our estimates apply uniformly. The same argument starting from the empty graph with separate extra probabilities for each pair proves the stated inhomogeneous version.

Let $C$ be the 20-core of $F_0$. Except with probability $\exp(-\Omega(n))$, $|C|\ge0.9n$. Otherwise the first $k=\lfloor n/10\rfloor$ vertices removed would have at most $19k$ crossing edges to the rest. Each fixed set of this size has mean at least $40.5k$ crossing edges, so the Chernoff bound is at most $\exp(-(40.5-19)^2 k/81)$, beating the $\binom nk\le(en/k)^k$ choices.

Condition on $F_0$ with this size bound, and on $F_1[U]$ for $U=V(G)\setminus C$. The induced graph $H=G[U]$ is fixed. Vertices of $U$ with at least 20 neighbors in $C$ in $F_1$ form a set $S'$ of independent membership indicators of common probability $q$. The binomial mean is at least $49.5$, hence

$$
1-q\le \exp(-(49.5-20)^2/99)<10^{-3}.
$$

The set $C\cup S'$ lies in $C_*$. Represent $S'$ as the union of three independent sets with independent inclusion probability $1-(1-q)^{1/3}\ge0.9$ in each. This is a coupling of the exact law, obtained if necessary by sampling the three indicators at each vertex conditionally on their union. Only $H$ and the three sets are used in the next estimate.

Apply the [disparity theorem and restriction lemma](Disparity.md) to $H$ with $M=L$ and $B=16(2L+1)L$. Outside an event of probability $\exp(-\Omega(L))$, the following holds. If the $J$ exceptional vertices from Lemma 3 are individually colored in $G$ and 2-WL is stabilized, every disparity component has size at most

$$
D=10(B+L).
$$

Indeed the diagonal partition of stable 2-WL refines ordinary stable coloring by equitability, so all vertices of $C_*$ are singletons after these pins. In particular all of $C$ and the three subsets are singletons. The restriction lemma applies, and the vertices of $C$ are isolated in the disparity graph. We used separate bounds on the two failure events. There is no claim that the exceptions are independent of the three sets.

## 5. The deterministic test and its mean running time

Try ordered lists of distinct pins on the first input in increasing lengths, through $T=\lceil(\log n)^{a-2}\rceil$. Give the pins separate ordered colors, stabilize 2-WL, and form the disparity graph of its diagonal partition. Stop at the first list with all component sizes at most $D$. If no such list occurs use the general quasipolynomial test.

For a successful list of length $t$, try every ordered image on the target. Compare refinement colors consistently, rejecting mismatched color multiplicities or block complement choices. One implementation assigns integer names to the sorted distinct signatures at each round and compares the ordered signature lists before going on. Reject targets with oversized components. Match the two multisets of vertex-colored disparity components, using exact colored isomorphism tests and retaining loop status in the vertex colors. Equality suffices because the original matrices are recovered by the same block complement choices. Necessity follows by transporting the pins under any isomorphism. Thus any successful source list suffices regardless of its presentation.

Each comparison costs polynomial time. Pair refinement has polynomially many rounds and polynomial work per round. Components have polylogarithmic order. The colored test on two components of order $m$ reduces to ordinary isomorphism on $O(m^2)$ vertices by ranking the at most $2m$ colors jointly and attaching a distinct number of leaves between $2$ and $2m+1$ for each color. Old vertices are recognized by degree. Thus the quasipolynomial theorem costs $\exp(O((\log\log n)^b))=n^{o(1)}$ per component test. Greedy matching is exact since colored isomorphism is an equivalence relation.

Reaching length $t\ge1$ in **any** presentation implies $J\ge t$ or the component guarantee of Section 4 failed. There are at most $n^t$ source lists at this length, and only the first successful list requires up to $n^t$ target lists. Even the looser work bound $n^{2t+O(1)}$ per length gives the expectation bound

$$
n^{O(1)}\left(1+\sum_{t=1}^T n^{2t}\big(n^{-9t/4}+\exp(-\Omega(L))\big)\right)=n^{O(1)},
$$

since $T\log n=o(L)$. The fallback is reached with probability at most $n^{-9T/4}+\exp(-\Omega(L))$, which absorbs its cost by the choice of $a$. This proves the theorem. The argument establishes expected polynomial time at constant expected noise degree. The unrestricted case of a vanishing power-law noise degree remains open here.
