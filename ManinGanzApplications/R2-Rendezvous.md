# How much randomness does optimal symmetric rendezvous require?

**Catalogue 1003 · partial result.** For $n\ge2$ locations we give a geometrically convergent sequence of rational lower bounds and a constraint on every optimal law. The optimal expected meeting time for general $n\ge4$ remains on the list.

Use [the symmetric sequence model](https://arxiv.org/html/2604.02058v2). Two independent infinite words with common law $\mu$ are compared after a uniform independent permutation of one alphabet. They meet on the first matching letter. Write $D$ for the number of visits up to and including that match and $M$ for the infimum of $\mathbb E D$. The catalogue counts the first visit as time zero, so its answer is $M-1$. Independent uniform letters give $M\le n$. In [Du, §13](https://arxiv.org/pdf/2612.11388#page=35) the four-location approximation bound uses a restart after a truncated search. Using two successive finite minima lets us turn a restart inequality into a contraction.

## A computable interval

Let $q_j(\mu)$ be the probability of no match in the first $j$ visits, with $q_0=1$. Put
$$
 L_0=0,\qquad L_h=\min_\mu\sum_{j=0}^{h-1}q_j(\mu)
                  =\min_\mu\mathbb E\min(D,h).
$$
For $h\ge1$ this is a quadratic minimization on laws of words of length $h-1$. Its matrix is symmetric by inversion of the permutation, with rational entries by enumeration. A minimizer exists by compactness. An infinite-horizon minimizer exists too, since laws on a compact sequence space form a weakly compact space and the increasing supremum of these continuous truncated costs is lower semicontinuous.

Choose any feasible infinite cost $B$ with $M\le B\le n$. For each $h\ge1$,
$$
 \boxed{0\le M-L_h\le (B-1)(L_h-L_{h-1}),\qquad M-L_h\le B(1-1/B)^h.}
$$
Indeed let $\nu$ minimize the $h$-term sum. Its first $h-1$ terms total at least $L_{h-1}$, so $q_{h-1}(\nu)\le L_h-L_{h-1}$. Play its first $h-1$ visits. On failure both players independently relabel their alphabets uniformly and start the cost-$B$ strategy with fresh private randomness. For each fixed original permutation and history the new relative permutation is uniform. This gives cost
$$
 L_h+(B-1)q_{h-1}(\nu).
$$
The first bound follows. Writing $e_h=M-L_h$ gives $B e_h\le (B-1)e_{h-1}$, proving the second. In particular $h=\lceil n\log(n/\varepsilon)\rceil$ suffices for error $\varepsilon$ when $0<\varepsilon<1$. The restart with $B=n$ also realizes a cost at most $M+(n-1)n(1-1/n)^{h-1}$, since $L_h-L_{h-1}\le M-L_{h-1}$.

Exact computation of $L_h$ needs only rational linear systems and linear inequalities. For every nonempty support $I$ of words solve $C_I p=t\mathbf1$ with $\sum p_i=1$, $p_i\ge0$, where $C_I$ is the restricted cost matrix. At a minimizer on its actual support all first derivatives agree by mass transfers, so some system captures the minimum. Each feasible system has a rational solution by elimination, and $t=p^T C_I p$ is unique within the system since two solutions satisfy $t=p'^T C_I p=t'$. Take the smallest feasible $t$. This gives a terminating uniform approximation algorithm. Enumerating all supports is expensive.

## Every optimal law spreads out

Fix any optimal law $\mu$. For a length-$j$ word let its pattern be its orbit under label permutations. Write $p_j(w)$ for the probability of pattern $w$, and $d_n$ for the positive fraction of permutations of $n$ symbols without fixed points. We claim
$$
 \sum_w p_j(w)^2 \le \frac{M}{d_n}(1-1/M)^j,\qquad
 \max_w p_j(w)\le \frac{M}{d_n}(1-1/n)^j.
$$
Thus even after forgetting label names the negative logarithm of the largest prefix probability grows at least linearly. No countable mixture of deterministic infinite schedules can be optimal.

For the first bound put $F_j=\sum_{k\ge j}q_k(\mu)$. Restarting both players after $j$ visits with freshly relabeled copies of $\mu$ shows $F_j\le M q_j$. Hence $F_{j+1}=F_j-q_j\le(1-1/M)F_j$ and $F_0=M$. Equal patterns imply failure with probability at least $d_n$ because the permutation aligning the words can be followed by any derangement. Thus $d_n\sum_w p_j(w)^2\le q_j\le F_j$.

For the second bound compare a fixed deterministic word $x$ with an independent opponent of law $\mu$, and write $g(x)$ for its expected visit count. First $g(x)\ge M$ for every $x$. Indeed any alternative law $\nu$ of finite self-cost has cross-cost at least $M$ against $\mu$, by expanding the cost of $(1-t)\mu+t\nu$ to first order at $t=0$ using symmetry. If $g(x)<\infty$, follow $x$ for $k$ visits and then use independent uniform letters. This has finite self-cost and cross-cost tending to $g(x)$ since the survival probability tends to zero. The infinite case is immediate.

As $\int g\,d\mu=M$, equality holds almost surely, and in fact everywhere on the support by lower semicontinuity. For such $x$ define $q_j(x)$ and $F_j(x)$ against $\mu$ as above. Replace just this player's tail after $j$ visits by independent uniform letters. The opponent may follow any sequence, and conditional on survival the replacement takes exactly $n$ visits in expectation. The cross-cost inequality yields $F_j(x)\le n q_j(x)$. Iterating as before gives $q_j(x)\le M(1-1/n)^j$. For each positive-mass pattern choose a support word with that prefix pattern. An opponent with the same pattern again fails with conditional probability at least $d_n$, so $d_n p_j(w)\le q_j(x)$. This proves both assertions.

