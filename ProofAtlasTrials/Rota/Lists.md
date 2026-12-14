# Completion with sparse restrictions

The [five-sixteenths theorem](Proof.md) has enough slack for a prefix and a linear number of forbidden positions. Take the same excess bound and let $\eta=1/50000$. Suppose a prefix of whole rows has already been filled with independent columns. For each remaining occurrence at most $\gamma n$ columns already span it. In each remaining row an occurrence forbids at most $\rho n$ columns and each column is forbidden by at most $\sigma n$ occurrences. Assume $\rho+\sigma+\gamma\le\eta$ with all three parameters nonnegative. Then for all sufficiently large $n$ the same algorithm completes the array respecting the restrictions.

**Proof.** Use the constants and notation of the main argument. Count only *new* blockages in $H_x$, excluding columns already spanning $x$ at initialization. Stop at $H_x\ge Ln$. Retain $a_{tj}$ as the total matroid blockage count in the row at the column. Remove the list-forbidden edges as well. Every column has degree at least $(1-b-\sigma)n$ and every occurrence degree greater than $(1-L-\gamma-\rho)n$. Their sum exceeds $n$, as required for Hall. For the switching argument replace $d_{tjx}$ by the integer

$$
 n-1-a_{tj}-H_x-\lceil\eta n\rceil.
$$

This still lower bounds legal transpositions by the union bound and is at least $(h-b-\eta)n-2$. Include only legal dangerous choices. A later occurrence can acquire a new matroid blockage regardless of whether its own list permits that column. The dangerous edges thus refer to list legality of the **current** choice, and the potential counts all new matroid blockages of the later occurrence.

Start the weights after the prefix. Count in $A_j$ only subsequently processed occurrences whose blockage at $j$ was new. The prefix belongs to the independent sets in all flat arguments. The disjointness counts in (1) and (3) still hold, since taking subsets of the charged occurrences only discards terms. The same geometric sum proves (2) for new blockages, and (3) now has $h-\eta$ on the left in place of $h$. In (4) this adds at most $\eta X_s$ to the available right side when written as

$$
 (X_s+Y_s)^2/(2(2-L))\le bR_s-hX_s+\eta X_s+o(1).
$$

Here $t_x$ and $X_s$ use only new blockages. Since $X_s\le b$, the loss in the summed dual inequality is at most $\eta bW_{100}$.

In (5), each normalized reciprocal denominator increases by at most

$$
 \frac{\eta}{(h-b)(h-b-\eta)}+O(1/n).
$$

This follows by subtracting the old reciprocal from the new one, with the rounding error absorbed uniformly. There are at most $bn^2$ charged occurrences counted with multiplicity. Consequently the total bound on $L$ is at most

$$
 4/9+0.1343+\eta bW_{100}
 +\frac{b\eta}{(h-b)(h-b-\eta)}+o(1)<0.58
$$

for sufficiently large $n$, using the sharper dual sum bound 0.1343 and $W_{100}<10$. The [rational check](Check.py) includes this inequality. The remaining computation and bit bounds are unchanged.
