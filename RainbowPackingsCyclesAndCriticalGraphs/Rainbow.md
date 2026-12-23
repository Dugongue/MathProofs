# Repacking arbitrary matchings into almost full rainbow matchings

Let $M_1,\ldots,M_n$ be matchings of size $n$ in a finite loopless graph. Regard an occurrence of an edge in $M_c$ as having colour $c$. Occurrences in distinct matchings count separately, even with identical endpoints.

**Theorem.** There are $n$ rainbow matchings using disjoint sets of occurrences and together covering $n^2-O(n^{49/25})$ occurrences. In particular there is a rainbow matching of size $n-O(n^{24/25})$. The errors are uniform over the input.

This leaves the exact $n-1$ question of [Aharoni and Berger, as discussed in Rainbow paths and large rainbow matchings](https://arxiv.org/abs/2012.14992), open. No multiplicity bound or bipartition is assumed.

The difficulty with assigning each occurrence uniformly to a slot is that two vertices in one slot may then have large joint load. We first reserve a matching of high-multiplicity pairs in each slot. We balance these reservations against the demands of individual colours and simultaneously keep track of the pairs of vertices still available for low-multiplicity edges.

## Fractional assignments

We need a quantitative form of the fractional matching principle underlying low-codegree results such as [Kahn's asymptotic list-colouring theorem](https://www.sciencedirect.com/science/article/pii/S0097316596900011). We give a direct proof.

**Rounding lemma.** Consider a finite hypergraph with edge sizes between two and four. Give its edges nonnegative weights of sum $W$, with load at most one at each vertex and at most $\delta$ at every pair of distinct vertices, where a load is the sum of weights containing the specified vertices. For small $\delta>0$ there is a matching of size at least $(1-O(\delta^{1/6}))W$.

Put $\theta=\delta^{1/6}$, $q=e^{-\theta}$ and $T=\lceil\log(1/\theta)/\theta\rceil$ with natural logarithm. In round $j=0,\ldots,T-1$, the current weights $w_e$ have sum $W_j$ and vertex loads $d_v\le1$. Pair loads are at most $\delta_j=\delta q^{-3j}\le\theta^3$, by the update below. All expectations in a round condition on its starting state.

Give each edge an independent Poisson count of mean $\theta w_e$, and each vertex a separate independent count of mean $\theta(1-d_v)$. A vertex survives if its own count and all incident counts vanish, with probability $q$. Accept an edge if its count is one and all other counts touching any of its vertices vanish. Accepted edges form a matching and their vertices do not survive. The expected number accepted is at least $\theta e^{-4\theta}W_j$, since the total intensity touching the edge is at most $4\theta$.

Keep edges all of whose vertices survive, multiplying their weights by $q^{1-|e|}$. Trim excess vertex loads down to one by reducing incident weights. This costs at most the sum of positive excesses and increases no pair load. Before trimming, the expected total is at least $qW_j$, since the intensity touching $e$ is at most $|e|\theta$.

To bound trimming, condition also on survival of $v$. For any set $U$ of at most six other vertices, its conditional survival probability lies between
$$
q^{|U|}\quad\text{and}\quad q^{|U|}\exp(21\theta\delta_j).
$$
Indeed the counts meeting $v$ have been fixed to zero. In summing the original intensities at $U$, overcount and removal of those fixed counts are together bounded by $\theta$ times the pair loads over $U\cup\{v\}$. This follows by counting an edge meeting $a$ of these vertices with excess at most $\binom a2$.

Let $D_v$ be the untrimmed load at a surviving vertex. Its conditional mean is between $d_v$ and $d_v\exp(21\theta\delta_j)$. For each incident edge the random multiplier is $q^{1-|e|}$ times the survival indicator of $e-\{v\}$. The conditional covariance of two such multipliers is at most $O(\theta\delta_j)$ when their residual sets are disjoint, by the preceding bound and the lower bound one on each mean. For overlapping sets it is at most $O(\theta)$ since their product is at most $q^{-6}$. For fixed $e$ the sum of weights of incident edges overlapping it away from $v$ is at most $3\delta_j$, including $e$ itself. Thus
$$
\operatorname{Var}(D_v\mid v\text{ survives})=O(\theta\delta_j d_v).
$$
For $d_v\ge1/2$ the mean bound and Cauchy–Schwarz give conditional expected excess $O(\theta^2 d_v)$ since $\theta\delta_j\le\theta^4$. For $d_v<1/2$ the load is at most $q^{-3}d_v<1$ for small $\theta$. Summing and using $\sum_v d_v\le4W_j$ gives
$$
\mathbb E[W_{j+1}\mid\text{state}]\ge(q-C\theta^2)W_j
$$
for an absolute $C$. Summing expected acceptances over the rounds yields at least
$$
\theta e^{-4\theta}W\frac{1-(q-C\theta^2)^T}{1-q+C\theta^2}
=(1-O(\theta))W,
$$
since $q^T\le\theta$. Different rounds use disjoint vertices, proving the lemma.

Write $m_e$ for the multiplicity of an unordered pair $e$. Call it heavy if $m_e\ge n^{2/3}$ and light otherwise. Put $\ell=n^{1/25}$, and work throughout with sufficiently large $n$. Discard isolated vertices so that there are at most $2n^2$ vertices. Define
$$
t_v=1-\sum_{e\ni v,\ e\ \mathrm{heavy}}m_e/n.
$$
At most $nt_v$ light occurrences touch $v$. Ignore light occurrences with either endpoint having $t_v<1/\ell$. This ignores $O(n^2/\ell)$ occurrences since there are at most $2n/(1-1/\ell)$ such vertices by the total heavy degree. Denote retained light multiplicities by $b_{uv}$. For a retained light pair put
$$
w_{uv}=\frac{1}{nt_ut_v}\le\ell^2/n .
$$

A slot will carry a matching of reserved heavy pairs, indicated by bits $Y_e$, and a set of available vertices, indicated by bits $X_v$. No available vertex belongs to a reserved pair. For each occurrence $i=(c,e)$ define the proposed weight in a slot by
$$
p_i=
\begin{cases}
Y_e/m_e & e\text{ heavy},\\
w_{uv}X_u X_v & e=uv\text{ retained light},\\
0 & \text{otherwise}.
\end{cases}
$$

We construct a random slot with these estimates, where $z_+=\max(z,0)$.
$$
\begin{aligned}
&\sum_i|\mathbb E p_i-1/n|=O(n/\ell), \tag{1}\\
&\mathbb E\sum_c\left(\sum_{i\in M_c}p_i-1\right)_+=O(n/\ell), \tag{2}\\
&\mathbb E\sum_v X_v\left(\sum_{u:b_{uv}>0} b_{uv} w_{uv}X_u-1\right)_+=O(n/\ell). \tag{3}
\end{aligned}
$$

## Averaging on paths and cycles

Take $N$ a power of two in $[n^2,2n^2)$. Initially take $\lfloor N/n\rfloor$ copies of the heavy part of each $M_c$, padding to $N$ with empty matchings. Mark all vertices off each matching as available in that copy. Pair the copies arbitrarily and merge each pair into one new copy. Repeat until one slot remains.

For a merge superpose the two heavy matchings, counting common edges twice. Components are paths, even cycles including digons, and isolated vertices. Split each component larger than $L=\lceil n^{1/20}\rceil$ vertices into consecutive pieces of at most $L$ vertices. Cut the edges between pieces. Use full pieces except possibly the last in each component. The number of cuts is at most a constant times the sum of the two input matching sizes divided by $L$, since only components larger than $L$ are split.

Independently in each piece choose one of the two inputs by a fair coin. Inherit its availability bits on the entire piece and its reserved edges internal to the piece. This maintains disjointness of the reserved matching from available vertices. A cut edge need not free a new available vertex.

At each level let $x_v,y_e$ denote the averages of the bits over the current copies. Use primes for the next level. All conditional statements below condition on the current copies and the chosen partitions before the coins. Then
$$
\mathbb E x'_v=x_v,\qquad
\mathbb E y'_e=y_e-\delta_e,\qquad \delta_e\ge0.
$$
The expected average matching size never increases, so $\mathbb E\sum_e\delta_e=O(n/L)$ per level by the cut bound. In total this costs $O(n\log n/L)=O(n/\ell)$. Initially $|x_v-t_v|\le n/N$ and $y_e=m_e\lfloor N/n\rfloor/N$. At the final level the averages are the single slot bits.

For a retained light pair $uv$, write
$$
\eta_{uv}=\mathbb E(x'_u x'_v)-x_u x_v
$$
conditionally. If there are $a$ merges this level, the absolute covariance is at most $a^{-2}$ times the number of merges in which $u,v$ belong to the same piece, by independence. In any merge the number of unordered pairs sharing a piece is at most $L$ times the number of nonisolated vertices. Therefore
$$
\mathbb E\sum_{uv} b_{uv}w_{uv}|\eta_{uv}|
=O(n^{2/3}\ell^2 L)=o(n/(\ell\log n)).
\tag{4}
$$
Here we used $b_{uv}<n^{2/3}$ and expected total nonisolated vertex count $O(an)$ over the merges. Sums over pairs with $b_{uv}=0$ contribute zero by convention.

Telescoping over $O(\log n)$ levels now proves (1). For heavy occurrences summing the losses over their colours cancels the denominators $m_e$, and the padding loss is at most $n^2/N$. For retained light occurrences use (4) and the initial product error at most $2n/N$ times the weight per occurrence. The ignored occurrences contribute $O(n/\ell)$.

## Controlling the loads

Consider the functions of the level averages
$$
F_v(x)=\sum_{u:b_{uv}>0} b_{uv}w_{uv}x_u,\qquad
Q_c(x,y)=\sum_{e\in M_c\ \mathrm{heavy}}y_e/m_e+
\sum_{uv\in M_c\ \mathrm{retained\ light}} w_{uv}x_ux_v .
$$
Initially $F_v\le 1+O(1/\ell)$ uniformly since at $x=t$ the sum equals $\sum_u b_{uv}/(nt_v)\le1$ for vertices with retained light edges, and its coefficient sum is at most $\ell^2$. Similarly $Q_c\le1+O(1/\ell)$ uniformly since every retained occurrence would contribute exactly $1/n$ without padding, and the light coefficient sum is at most $\ell^2$.

At every step the conditional expectations of the next $F_v$ equal the current values. For $Q_c$ the heavy terms can only lose in conditional expectation, and the positive drifts of the light terms summed over all colours have expectation $o(n/(\ell\log n))$ by (4).

We check that with probability $1-o(n^{-4})$ every one of these functions at every step differs from its conditional expectation by at most $1/(\ell\log_2 n)$. For an individual function give each coordinate its Lipschitz coefficient on the unit cube. For $F_v$ use its linear coefficients. For $Q_c$ give a light term's coefficient to each endpoint, and use $1/m_e$ on each heavy coordinate in that colour. Because $M_c$ is a matching, for either function the sum of coefficients is at most $3\ell^2+n^{1/3}$ and the largest coefficient is at most $\ell^2 n^{-1/3}$. More precisely, the sum of their squares is at most
$$
n^{-1/3}\ell^4+2\ell^4/n+n^{-1/3}.
$$
Indeed for $F_v$ multiply the coefficient sum by the largest coefficient. For $Q_c$ there are at most $2n$ light coordinates of size at most $\ell^2/n$ and at most $n$ heavy coordinates of size at most $n^{-2/3}$.

A single coin changes at most $2L$ coordinates by at most $1/a$ each. In one merge each affected coordinate belongs to only one piece. By Cauchy–Schwarz the sum over coins of squared bounded differences is at most $2L/a$ times the sum of squared coefficients. Since $L n^{-1/3}\ell^6\log^2 n=o(1/\log n)$, the bounded differences inequality gives failure probability smaller than any fixed inverse power of $n$, even after a union bound over all the functions and levels.

Summing the deviations and positive drifts yields (2). On the exceptional event the total proposed weight is at most $n^2$, so its expectation there is negligible. Also on the good event every $F_v(X)\le1+O(1/\ell)$ uniformly. To justify (3) even with many vertices, use $X_v(F_v-1)_+\le O(1/\ell) X_v F_v$ there, and $\sum_v X_v F_v\le2\sum_i p_i$, whose expectation is $O(n)$ by (1). The exceptional event again costs negligibly.

## Repacking

Take $n$ independent slots. Build a hypergraph of possible assignments of occurrences to slots. An assignment of positive weight uses the following vertices, with resource types kept distinct.

* The occurrence itself.
* The colour in that slot.
* For heavy assignments, the reserved pair in that slot. For light assignments, the two available endpoints in that slot.

These edges have size at most four. A matching is a valid repacking since the reserved pairs already form a matching disjoint from the available vertices.

By (1) the expected total weight is $n^2-O(n^{49/25})$. By (2) and (3) the expected sum of excess loads above one on slot colours and available vertices is $O(n^2/\ell)$. A reserved pair has load at most one. For occurrence $i$ let $Z_i$ be its total load across slots. The sum of absolute errors $|\mathbb E Z_i-1|$ is $O(n^2/\ell)$ by (1). Moreover by independence and the uniform bound $p_i\le\gamma=\max(n^{-2/3},\ell^2/n)$,
$$
\sum_i\operatorname{Var}Z_i\le\gamma\sum_i\mathbb E Z_i=O(n^2/\ell^2).
$$
Cauchy–Schwarz gives $\sum_i\mathbb E|Z_i-\mathbb E Z_i|=O(n^2/\ell)$. Hence some realization has total weight minus all positive excess loads at least $n^2-O(n^{49/25})$. Trim weights at overloaded vertices to bring each load down to one, losing at most this sum of excesses.

A pair of distinct resources can occur together in multiple assignments only if they are two available endpoints in one slot. Indeed each colour class is a matching and an occurrence has just one assignment per slot. Such endpoint pairs have joint load at most $n^{2/3}\ell^2/n=o(1)$ by lightness. All other pair loads are at most $\gamma=o(1)$. In fact all pair loads are at most $\delta=n^{-1/3}\ell^2$ for large $n$, so $\delta^{1/6}=O(1/\ell)$. The rounding lemma therefore produces a matching of size $n^2-O(n^{49/25})$, as claimed.

