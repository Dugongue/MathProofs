# Exact queries for a dense test with sparse witnesses

A second model gives sharp finite bounds. This theorem concerns ordinary Boolean queries. The [multilinear oracle argument](Oracle.md) uses a different coupled promise.

Let $d\ge1$, $N\ge 2d^2$, and $0\le D<N$. There are two $N$-bit arrays $A,B$. The negative input has both arrays zero. Positive inputs have at most $D$ zeros in $A$ and either one or $d+1$ ones in $B$. An accepting nondeterministic computation on a positive input must have between one and $d$ accepting paths. No path may accept the negative input. Cost is maximum queries on a path, with free local computation.

**Theorem.** The minimum cost is

$$
 \min\left\{\left\lceil (D+1)/d\right\rceil,
             \left\lceil (N+d)/(2d)\right\rceil\right\}.
$$

The nondeterministic cost of recognizing the negative case without an ambiguity restriction is exactly $D+1$.

**Lower bound.** Let $T$ be the query bound. For fixed $B$ of either positive weight the accepting path count $P(A,B)$ agrees with a polynomial in $A$ of degree at most $T$, by adding the products of literal indicators on accepting computation paths. Trees can be truncated at the promised bound and inconsistent paths removed. If $dT\le D$, the multilinear reduction of

$$
 \prod_{i=1}^d(P(A,B)-i)
$$

in the missing-bit variables $1-A_j$ vanishes for every input of missing weight at most $D$. Its degree is at most $D$. Each coefficient is determined by those values by inclusion-exclusion on subsets of its support. Thus it vanishes on the whole Boolean cube. In particular at $A=0$ every specified $B$ still has between one and $d$ accepting paths, even though this is outside the promise.

For every singleton $\{j\}$ choose one such path at $A=0$. It must read the marked bit or it accepts the all-zero input. Draw an arc from $j$ to each other queried position of $B$. Out-degree is at most $T-1$. On any induced subset the underlying simple graph has average degree at most $2(T-1)$. Successively taking a minimum-degree vertex and discarding its closed neighborhood produces an independent set of size at least $\lceil N/(2T-1)\rceil$. Here $T\ge1$ because the two labels occur. If $N>d(2T-1)$, mark $d+1$ independent positions. Their chosen paths all survive and are distinct, since each reads a different single positive bit. This contradicts the interpolated bound. Hence either $dT>D$ or $N\le d(2T-1)$.

**Upper bounds.** Partition $D+1$ designated positions of $A$ into $d$ nearly equal chunks. Guess a chunk and accept precisely if its deterministic scan finds a one. This attains the first cost.

For the second put $T=\lceil(N+d)/(2d)\rceil$. Partition $B$ into $d$ groups of size at most $2T-1$. Inside each group orient a tournament of maximum out-degree at most $T-1$ by restricting a regular cyclic tournament on $2T-1$ vertices. Guess a position and check that it is marked and all its out-neighbors are unmarked. Each group has at most one successful guess. Singletons always succeed. A larger set may have no winner. Add a disjoint branch guessing the complete sorted list of $d+1$ marks, verifying them and accepting only if the induced tournaments have **no** successful guess. Under the promise there is at most one such list, and only when the first procedure has no success. The cost $d+1$ fits since $N\ge2d^2$.

For the complement, checking $D+1$ fixed zeros in $A$ suffices. With at most $D$ queries an accepting path on the negative input can be preserved by filling unread positions of $A$ with ones and placing a singleton in an unread position of $B$. This proves exactness.

For example $d=1$ and $D=N/2$ with even $N$ give cost $N/2+1$ for both tasks. One uniformly random bit of $A$ already gives a one-sided test of success at least one half. The discrepancy is about the specified access and multiplicity models.
