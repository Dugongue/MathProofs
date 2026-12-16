# Complete EFX by delaying the first turns of exceptional-good owners

This note gives a sufficient condition for the [additive EFX problem](https://epoch.ai/frontiermath/open-problems/efx) with any number of agents and goods. It allows differing rankings, arbitrarily large values for exceptional goods, and several agents interested in the same exceptional good. The case of unrestricted additive valuations remains open here.

Utilities are nonnegative and additive. An allocation $A$ must partition all goods and satisfy $v_i(A_i)\ge v_i(A_j\setminus\{g\})$ for every $i,j$ and every $g\in A_j$, including goods worth zero. We use a picking sequence with initial delays. For a different use of delayed turns in the two-value setting, see [Amanatidis et al., *Maximum Nash Welfare and Other Stories About EFX*](https://arxiv.org/abs/2001.09838).

## Statement

Divide the goods into a set $R$ of ordinary goods and a set of exceptions. Assign the exceptions injectively to their owners. Write $H_i$ for the singleton or empty set so assigned to agent $i$, and $u_i=v_i(H_i)$. In every row $i$ assume that the value of any one ordinary good is at most the sum of the values of any two distinct ordinary goods. In particular a personal factor of two between the largest and smallest ordinary values suffices.

For a nonnegative integer $s$, let $U_i(s)$ and $L_i(s)$ be the sums of the largest and smallest $\min(s,|R|)$ ordinary values in row $i$, respectively. Both sums start at zero.

**Theorem.** Give each owner a positive integer delay $d_i$ and each nonowner delay zero. Complete EFX follows when the delays satisfy
$$
 u_i \ge U_i(d_i)
$$
and for every ordered pair $i,j$,
$$
\begin{array}{ll}
 u_i\ge v_i(H_j)+U_i(d_i-d_j) &\text{if }d_i\ge d_j,\\
 v_i(H_j)\le u_i+L_i(d_j-d_i+1) &\text{if }d_i<d_j.
\end{array}
$$
For fixed owners, feasible delays can be found in polynomial time for rational input.

For example, take a common delay $d$ for all owners. Each must value her exception at least as much as every other exception and at least as much as her best $d$ ordinary goods combined. Each nonowner must value every exception at most as much as her worst $d+1$ ordinary goods combined. Thus a good can be contested even when its value to a nonowner exceeds the value of any $d$ ordinary goods to that agent.

The common-delay case also allows polynomial-time owner selection. Mark as compulsory each agent who would fail the nonowner test. Draw an edge from each exception to each agent meeting both owner tests for it. Add enough dummy goods to make the sides equal, each adjacent to every noncompulsory agent. A perfect matching is exactly a permitted assignment. If there are more exceptions than agents this test does not apply.

## Algorithm and proof

Keep all initial assignments. Order agents by decreasing delay, with ties broken once. In round $t=1,2,\ldots$, agents satisfying $d_i<t$ are eligible. If $b$ goods remain, the last $\min(b,\text{number eligible})$ agents of the eligible list participate. Visit these agents in the original order, each taking a favorite remaining ordinary good. A full round includes every eligible agent, even if there are none. Stop when the goods run out. An incomplete last round therefore gives its extra picks to a suffix of the fixed order.

Write $T_i$ for the number of rounds through the last full round, plus one if $i$ participates in an incomplete final round. Count even rounds skipped because of the delay. In the fixed order, $i$ before $j$ implies $T_i\le T_j\le T_i+1$. This follows because eligibility and participation in the last round are suffixes. Agent $i$ picks exactly in rounds $d_i+1,\ldots,T_i$, an empty range if necessary. A pick in row $i$ is worth at least any ordinary good taken later.

Fix a comparison by $i$ against $j$. There is nothing to check if $j$ has no ordinary pick, since her initial set has at most one item. In each case we use distinct picks to pay for distinct retained goods, measuring everything in row $i$.

**Earlier observer.** Suppose $i$ precedes $j$. Then $d_i\ge d_j$. If an ordinary good is removed from $j$, enumerate her remaining ordinary picks in order. The $s$-th such pick occurs no earlier than round $d_j+s$. Pay for the first at most $d_i-d_j$ of them, together with $H_j$, using $u_i$ by the theorem's first pair inequality. The remaining picks are covered in order by the ordinary picks of $i$. Indeed their rounds are at least $d_i+1,d_i+2,\ldots$, and their number is at most $\max(0,T_j-d_i-1)\le\max(0,T_i-d_i)$. Ties in round favor $i$.

If instead the exception of $j$ is removed, then $d_j\ge1$. Pay for the first at most $d_i-d_j+1$ ordinary picks using $u_i\ge U_i(d_i)$. The same count and time comparisons cover the rest.

**Later observer with smaller delay.** Here $d_i<d_j$ and $T_i\ge T_j$. For each retained ordinary pick of $j$ in round $t$, use the pick of $i$ in round $t-1$. All these picks exist and precede the corresponding goods. If the exception remains, one ordinary good was removed, so at least $d_j-d_i+1$ picks of $i$ remain unused. Together with $u_i$ their value covers the exception by the second pair inequality.

**Later observer with equal delay.** Here $u_i\ge v_i(H_j)$. If the first ordinary pick of $j$ is removed, shifting every other pick back one round works as before. If a later ordinary pick is removed, shift all retained ordinary picks except the first back one round. At least two picks of $i$ remain unused, enough together for that first pick by the ordinary-good hypothesis.

Finally, if the exception is removed at equal delays, then $d_i=d_j\ge1$. Use $u_i\ge U_i(1)$ for the first ordinary pick and shift the others. This proves every deletion inequality.

## Two extensions for specified delays

The ordinary-good comparison enters only when an observer comes later than an agent with the same delay. Consequently one row per delay class may have completely unrestricted ordinary values if that agent goes first in the class. More generally it suffices, for every earlier $j$ with the same delay as $i$, that
$$
 u_i-v_i(H_j)+L_i(2)\ge U_i(1).
$$
Indeed the extra term on the left is precisely the surplus from comparing the initial sets in the only case where two ordinary picks were needed.

There is also a version in which the $H_i$ are arbitrary disjoint initial bundles. Use positive delays for nonempty bundles and delay zero for the rest. Keep the theorem's hypotheses on ordinary values and the two displayed delay tests. Assume in addition that each good in a bundle of size at least two is worth at least $U_i(1)$ to every observer $i$, and that
$$
 |R|\ge\sum_i(\max_j d_j-d_i).
$$
The last condition gives $T_i\ge d_i$ for every agent by paying for all turns through the maximum delay. If there are empty initial rounds and no goods, one may count the empty rounds through that delay.

Only deletion of a good from a nonsingleton initial bundle $H_j$ requires a new check. If $i$ precedes $j$, the first pair inequality covers $H_j$ and the first $d_i-d_j$ ordinary picks, or all available if fewer. The deleted good pays for at most one more ordinary pick, and the remaining picks are covered in order as before. If $i$ follows with equal delay, the deletion pays for the first ordinary pick, if any, and the shifted comparison covers the rest. Finally, if $d_i<d_j$, shift all ordinary picks of $j$ back one round. At least $d_j-d_i$ picks of $i$ are left even when $j$ has no ordinary picks. The deletion adds at least $U_i(1)$ to the available slack and hence covers the possible difference between $L_i(d_j-d_i+1)$ and $L_i(d_j-d_i)$. This proves complete EFX also in this version.

## Computing delays for the original theorem

Put $r=|R|$. It suffices to try delays at most $n(r+1)$, where $n$ is the number of agents. Indeed, list the distinct delays together with zero in increasing order and shorten every consecutive gap larger than $r+1$ to $r+1$. This preserves strict comparisons. Every changed difference still has magnitude at least $r+1$, where the sums are already constant, and individual delays only decrease.

In this range each pair test is an upper bound on $d_i-d_j$. Its permitted integers form an initial segment, since increasing the difference makes the inequality weakly harder on either side of zero, including the transition from $-1$ to zero. Individual constraints give intervals. Reject empty segments. For every bound $d_i-d_j\le c$ draw an arc from $j$ to $i$ of length $c$, using an extra vertex for zero in individual bounds. Add a source with zero-length arcs to every vertex. A negative cycle is impossible for feasible delays by summing inequalities. Otherwise shortest-path distances satisfy all bounds. Subtracting the distance of the zero vertex gives the required integer delays. The delay bound also makes the picking procedure polynomial.

## An instance with unbounded ratios

For each integer $d\ge3$ take four agents and $4d$ ordinary goods. In the first two rows give the ordinary goods any distinct values in $[1,1.1]$, in any orders. In each other row let the ordinary goods have value 1. Give the first agent an exception valued $10^d$ by her and $d+1/2$ by everyone else. Give the second agent another exception with the analogous values. The common-delay test passes. Both nonowners value each exception above every $d$-element ordinary set, and the ratio of largest to smallest value can grow without bound in every row.
