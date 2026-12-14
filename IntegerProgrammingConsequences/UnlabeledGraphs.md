# Unlabeled graphs contain large Hamming quotients isometrically

Let $\mathcal G_n$ be all simple undirected graphs on $n$ vertices up to isomorphism. We use only edge insertions and deletions. Write

$$
d(U,V)=\min_{\pi\in S_n}|E(U)\mathbin{\triangle}E(\pi V)|.
$$

Thus $\sqrt d$ is Euclidean distance between binary edge vectors after optimal alignment. For fixed $1\le q<\infty$ and $0<\alpha\le1$,

$$
c_q(\mathcal G_n,d^\alpha)\ge \frac{c}{q} n^\alpha .
\tag{1}
$$

In particular ordinary edge edit distance requires at least linear Hilbert distortion. For the square root metric we have the nearly matching bounds

$$
c\sqrt n\le c_2(\mathcal G_n,\sqrt d)\le C\sqrt{n\log(2n)} .
$$

The upper bound is immediate from [finite isometry group quotients](FiniteOrbitDistortion.md) applied to the edge cube and the $n!$ vertex permutations. The lower bound holds already on a family with $\exp(\Theta(n))$ members. It arises from quotienting by vertex relabeling. Without that operation the square root metric is isometric to a subset of Euclidean space.

The construction combines parity gadgets in the spirit of [Cai, Fürer and Immerman](https://doi.org/10.1007/BF01305232) with [the code quotient method of Khot and Naor](https://arxiv.org/abs/math/0510547). We first give an exact encoding that preserves the number of violated parity checks even under arbitrary vertex bijections.

## 1. An exact encoding of parity constraints

Let $B$ be an $m$ by $s$ binary matrix with exactly three ones in each row, $s\le m$. For each $x\in\mathbb F_2^m$ we construct an uncolored graph $U_x$ on $n$ vertices, for any sufficiently large $m$ and $n\ge C_0m$, such that

$$
d(U_x,U_y)=8\min_{u\in\mathbb F_2^s}\operatorname{wt}(x+y+Bu).
\tag{2}
$$

Start with a pair of vertices indexed by $0,1$ for each variable. For each row introduce a block of eight vertices indexed by bit triples $v$ in the order of that row's three variables. A triple vertex is adjacent to the three variable vertices specified by its triple. Add one distinguished vertex $w$, adjacent to a triple vertex of row $j$ exactly when the parity of $v$ equals $x_j$. No other edges are present at this stage. Regard each pair, each block, and the singleton $\{w\}$ as a separate class.

First restrict to bijections preserving these classes. The swaps on variable pairs specify $u\in\mathbb F_2^s$. Within a row the natural matching of triples is $v\mapsto v+u_{\rm row}$, with the three restricted bits of $u$. This matches every variable incidence and creates exactly eight discrepancies at $w$ if the row is violated, zero otherwise. For any other matching, a triple not matched to its natural partner costs at least two variable incidence discrepancies and can save at most one discrepancy at $w$. These counts add over triples, because the edges counted are distinguished by their triple endpoint. Thus the natural matching is optimal for fixed swaps, proving (2) under the restriction.

## 2. Enforcing the classes without colors

Use $a=n-(2s+8m+1)$ more vertices as anchors. We can arrange that

* their induced graph has minimum degree at least $a/3$, and every nonidentity permutation changes at least $a/100$ edges in symmetric difference,
* the neighborhood of each class among the anchors has size at most $a/5$, is the same for all its members, and differs from each other class neighborhood in at least $a/10$ entries.

Both requirements hold simultaneously for some choices independent of $x$. Take independent fair bits for the edges among anchors. The minimum degree condition holds with probability tending to one by a binomial tail bound. For an anchor permutation moving $t\ge2$ points, at least

$$
\binom a2-\binom{a-t}2-t/2\ge t(a-2)/2
$$

unordered pairs are moved. From the cycles on those moved pairs one can select at least a third as many disjoint comparisons of a pair with its image, by matching consecutive entries in each cycle. The corresponding discrepancies are independent fair bits, so the probability of fewer than $a/100$ discrepancies is at most $\exp(-c at)$ by a binomial tail bound for large $a$. Sum over at most $a^t$ permutations per $t$. Finally take independent anchor membership bits of probability $1/8$ for the different classes. The mean fractional distance of two neighborhoods is $7/32$. The second requirement follows with high probability by concentration and a union bound over the $O(m^2)$ class pairs and individual sizes.

Choose the absolute $C_0$ large enough that $a/100>8m$ and $a/3-a/5-(2s+8m+1)>8m$. A class-preserving bijection fixing anchors costs at most $8m$. Sending any anchor to a nonanchor or conversely would already cost more, by the degree difference at that vertex. Permuting the anchors nontrivially costs more by their induced graph. With anchors fixed, moving a vertex between classes costs more by its anchor neighborhood. Therefore the unrestricted optimum is precisely the restricted one. This proves (2).

## 3. A sparse matrix giving a spectral gap

Take $m=2s$, and choose each row independently and uniformly among triples of distinct variables. There is an absolute $\eta>0$ for which some choice has

$$
0\ne z\in\ker B^{\mathsf T}\quad\Longrightarrow\quad
\operatorname{wt}(z)>\eta m .
\tag{3}
$$

Indeed a collection of $l$ rows summing to zero uses at most $3l/2$ variables since each used variable occurs at least twice. For $1\le l\le\eta m$ put $h=\lfloor3l/2\rfloor$. For small enough $\eta$ the probability of such a collection is at most

$$
\binom ml\binom sh (h/s)^{3l}
\le (C\sqrt{l/m})^l.
$$

Use $\binom sh\le(es/h)^h\le (2es/(3l))^{3l/2}$ by monotonicity for $3l/2\le s$. The sum tends to zero, since for fixed $l$ the bound tends to zero and after decreasing $\eta$ it is dominated by $2^{-l}$.

Let $H=\mathbb F_2^m/\operatorname{im}B$. This group has size at least $2^{m/2}$. A uniform coset has minimum Hamming weight at least $c m$ with probability at least half, since $\sum_{j\le cm}\binom mj\le 2^{m/4}$ for a small absolute $c>0$. The walk adding a uniform coordinate vector has spectral gap at least $2\eta$ by (3), since its eigenvalues are $1-2\operatorname{wt}(z)/m$ on the characters indexed by $\ker B^{\mathsf T}$.

By (2) the quotient Hamming metric times eight embeds isometrically in $\mathcal G_n$. Thus a noncontracting $L_q$ embedding for $d^\alpha$ has $L_q$ mean separation at independent uniform cosets at least $(8cm)^\alpha/2$, and mean step separation at most $8^\alpha$ times its Lipschitz constant. The scalar median and level-set argument in [Finite witnesses for Lebesgue targets, Section 3](FiniteTorusWitnesses.md) bounds the first mean by $Cq$ times the second, since the gap is absolute. This proves (1) by taking the largest even $m\le n/C_0$ and adjusting constants for small $n\ge2$.

