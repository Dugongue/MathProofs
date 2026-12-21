# A single compact set testing convergence of a covering series

For a nonempty bounded real set $T$, let $N_j(T)$ be the least number of closed intervals of length $2^{-j}$ covering it. Write
$$
 B_K(T)=\{x:x+T\subset K\}.
$$
Take positive weights $p_j$ with $\sum_{j\ge1}p_j<\infty$. Assume for now $p_j\ge 2^{-a j}$ eventually for some $0<a<1/2$.

**Theorem.** For each $\epsilon>0$ there is a compact $K\subset[0,1]$ of length greater than $1-\epsilon$ such that for **every** bounded nonempty $T\subset\mathbb R$,
$$
 \sum_j p_j N_j(T)<\infty
 \quad\Longleftrightarrow\quad
 |B_K(tT)|>0\text{ for some }t\ne0
 \quad\Longleftrightarrow\quad
 \lim_{t\to0}|B_K(tT)|=|K|.
$$
In the last condition require $|K|>0$, as we may throughout. No measurability of $T$ is needed. In fact the translation sets are compact. This describes positive translation measure and leaves open the possibility of individual copies when the series diverges.

The host is the complement in the unit interval of at most $C2^jp_j$ open intervals of length at most $3\cdot 2^{-j}$ per level $j$. The forward implication holds for **every** positive compact host of this description. Compare the gap condition for nested Cantor sets of [Berger and Moreira](https://arxiv.org/abs/1303.0971), and the random-cell approach surveyed by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). We allow all patterns at once in the reverse implication.

## Convergence

We may translate $T$ to contain zero. Its covering series is unchanged by translation, and multiplying by any fixed nonzero $t$ changes each covering number by at most a constant factor in either direction by subdividing intervals. For $|t|\le1$ a hole at level $j$ forbids translations in a union of at most $N_j(T)$ intervals of length at most $4\cdot2^{-j}$. The tail cost beyond $J$ is bounded by
$$
 4C\sum_{j>J} p_jN_j(T).
$$
For the finitely many earlier holes the additional forbidden length inside $K$ tends to zero with $t$, since each hole only expands by at most $|t|\sup_{u\in T}|u|$ on either side. The endpoints of the unit interval cost just as little. This proves convergence to $|K|$.

## Uniform deletion

Work on the unit circle. Start at a large $j_0$ so that $p_j<1/2$ thereafter. At level $j$, put $n=2^j$ and independently mark each cell of the regular $n$-partition with probability $p_j$. Regard cells as half-open for testing. Actually delete the open interval of length $3/n$ centered on each marked cell, taken periodically. Restricting to the unit interval uses at most three intervals per mark.

At every level $i$ from $j_0$ to $j$, allow **any** nonempty subset $D_i$ of the $2^i$ grid points of size at most $\lfloor 1/p_i\rfloor$. Given the previous marks, let $F$ be the set of $x$ passing the previous tests, meaning $x+d$ was in an unmarked cell at level $i$ for every $d\in D_i$, $i<j$. Let $Z$ be the length passing all tests through $j$. For $m=|D_j|$,
$$
 \mathbb E Z=(1-p_j)^m |F|,
$$
since current grid translates visit distinct cells. Changing one mark changes $Z$ by at most $m/n$.

In the martingale exposing marks one by one, an increment is a centered Bernoulli variable times a predictable difference of size at most $m/n$. Its conditional variance is at most $p_j(m/n)^2$. The total conditional variance is at most $p_j m^2/n\le m/n$. For any $0<e<1$,
$$
 \Pr(Z>\mathbb E Z+e)\le \exp(-e^2 n/(4m)).
$$
Indeed for $\lambda=e n/(2m)$ use $\exp(v)\le1+v+v^2$ for $|v|\le1$, iterate conditional expectations and apply Markov's inequality.

The logarithm of the number of histories including the current test is at most
$$
 C_a\sum_{i=j_0}^j i\,2^{ai}\le C'_a j\,2^{aj}
$$
by listing grid points. With $e=j^{-2}$ the negative exponent has magnitude at least $2^{(1-a)j}/(4j^4)$. Thus for all sufficiently large levels the chance of **any** failure is less than $1/4$, uniformly in previous marks. The probability that more than $2np_j$ cells are marked is at most $1/2$ by Markov. We may fix levels successively ensuring both requirements. Start late enough that $6\sum_{j\ge j_0}p_j<\min(\epsilon,1)$ and all stated bounds hold. The resulting compact remainder is $K$.

## Divergence

Normalize $T$ to contain zero, absorbing the chosen fixed dilation first. If its diameter exceeds one there are no translations. Otherwise $T\subset[-1,1]$. Round its points down to the current grid modulo one. There are at least $N_j(T)/3$ distinct residues since at most three cells in this bounded range can represent one residue. Retain as many residues as possible subject to the cap on $|D_j|$. Every translation into $K$ passes this test since the rounding error is strictly less than the enlargement margin.

The surviving lengths $z_j$ satisfy
$$
 z_j\le e^{-p_j|D_j|}z_{j-1}+j^{-2},
 \qquad p_j|D_j|\ge \tfrac13\min(1,p_j N_j(T)).
$$
Divergence sends $z_j$ to zero. Indeed the contribution through any fixed initial segment tends to zero by multiplication, and the remaining errors have arbitrarily small total. This applies to every fixed nonzero dilation, with no exceptional choices.

## Consequences

* With $p_j=2^{-aj}$ the exact test is finiteness of $\int_0^1 r^{a-1}N(T,r)\,dr$, by dyadic comparison. For example at the critical growth $N_j(T)\asymp 2^{aj}/j^b$ the transition is exactly $b=1$, with divergence at equality.
* For any increasing unbounded sequence $L_j$, one compact host of arbitrarily large length in the unit interval makes all fixed nonzero translation sections null simultaneously whenever $N_j(T)\ge c_T L_j$ eventually for some $c_T>0$. Take $p_j=2^{-j/3}$ plus spikes of size $k^{-2}$ at increasing $j_k$ with $L_{j_k}\ge k^2$.
* A finite or countable list of such growth tests can be imposed by taking summably weighted mixtures of the spike sequences. The baseline only needs to be added once.

The cutoff $a<1/2$ is used for the uniform history estimate. No optimality of that cutoff is asserted.
