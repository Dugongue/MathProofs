# Tenth graph-cubic cost threshold

This companion result depends on the full proof of $M(F_G)=|E(G)|+\tau(G)$ in the accompanying graph-cubic note. It is not a separate proof of that identity.

**Theorem.** For every $n\ge5$, deciding $M(F_G)\ge10$ by deterministic adjacency queries on an $n$-vertex graph requires all $\binom n2$ pairs, over every field.

Put $\mu(G)=|E(G)|+\tau(G)$, $N=\binom n2$, and $P_{10}(n)=\sum_{\mu(G)<10}(-1)^{|E(G)|}$. A nonzero sum implies evasiveness by the decision-tree Euler obstruction. All graphs with at most four edges qualify. At five edges, exclude only five-edge matchings; at six edges, include precisely graphs with $\tau\le3$; at seven, include precisely graphs with $\tau\le2$; at eight, include only stars. No graph with more edges qualifies.

A five-edge matching has $945$ labeled realizations on ten fixed vertices. The remaining counts of labeled graphs on a fixed nonisolated support are:

| Edges | Cover condition | Counts by support size $v$ |
|:---:|:---:|---|
| 6 | $\tau\le3$ | $4:1,\ 5:205,\ 6:3750,\ 7:21672,\ 8:41048,\ 9:24570$ |
| 7 | $\tau\le2$ | $5:10,\ 6:480,\ 7:3255,\ 8:6784,\ 9:4284$ |

Thus
$$
\begin{aligned}
P_{10}(n)={}&\sum_{m=0}^{5}(-1)^m\binom Nm+945\binom n{10}\\
&+\binom n4+205\binom n5+3750\binom n6+21672\binom n7
 +41048\binom n8+24570\binom n9\\
&-10\binom n5-480\binom n6-3255\binom n7-6784\binom n8-4284\binom n9
 +n\binom{n-1}{8}\\
={}&\frac{(n-4)(n-3)(n-2)}{40320}
 (1835n^6-21056n^5+81580n^4-118258n^3+58377n^2-7518n-1680).
\end{aligned}
$$
The last factor at $n=5+t$ is
$$
497280+1103152t+1404632t^2+836842t^3+243305t^4+33994t^5+1835t^6,
$$
strictly positive for $t\ge0$. Hence $P_{10}(n)>0$ for every $n\ge5$. For $n\le4$, even the complete graph has cost below ten, so the threshold is trivial.

Here is an exact finite enumeration certificate for the two support-count rows. It generates graphs from all candidate covers and deduplicates graphs with several covers. A graph with $m$ edges and a cover of size $r$ has at most $m+r$ nonisolated vertices, so nine ambient vertices exhaust both rows.

    from itertools import combinations
    from math import comb

    def counts(m, r, n=9):
        pairs = list(combinations(range(n), 2))
        graphs = set()
        for cover in combinations(range(n), r):
            C = set(cover)
            allowed = [i for i, (a, b) in enumerate(pairs) if a in C or b in C]
            for indices in combinations(allowed, m):
                graphs.add(sum(1 << i for i in indices))
        by_support = {}
        for graph in graphs:
            support = 0
            for i, (a, b) in enumerate(pairs):
                if graph >> i & 1:
                    support |= (1 << a) | (1 << b)
            v = support.bit_count()
            by_support[v] = by_support.get(v, 0) + 1
        return {v: total // comb(n, v) for v, total in by_support.items()}

    assert counts(6, 3) == {4:1, 5:205, 6:3750, 7:21672, 8:41048, 9:24570}
    assert counts(7, 2) == {5:10, 6:480, 7:3255, 8:6784, 9:4284}
