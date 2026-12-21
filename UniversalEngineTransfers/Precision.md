# Sharp scales for separating infeasible local tests

At each of $n$ binary sites a rule selects a supported bit for every probability in $[0,1]$. On a designated triple take the two costs $C=(1-AB)Z$ and $1-C$, forbidding $001$ and $110$ respectively when the independent expected cost falls below the common threshold. These are precisely the pairs of [Operation.md](Operation.md). Assume at least one pair. Let $T$ denote the supremal feasible threshold, unchanged if the comparisons include equality.

**Theorem.** If $T<1/2$, then

$$
1/2-T\ \ge\ 2^{-2^{O(n)}}.
$$

A common uniform grid of denominator at most $2^{2^{O(n)}}$ already witnesses infeasibility at $1/2$, even under strict comparisons. Both orders are sharp. In a family having linearly many pairs, $1/2-T\le 2^{-2^{\Omega(n)}}$ and rules on *all* rational laws of denominator at most $2^{2^{\Omega(n)}}$ still succeed at $1/2$, even under inclusive comparisons. The family can have planar incidence graph, three pairs per site at most and pairwise intersections of size at most one among its designated triples.

The hypothesis concerns a gap in the supremum. A tie obstruction at $T=1/2$ is a separate question.

## Exact minimax formula

For each designated triple $e=(i,j,k)$ put $F_e(u)=(1-u_i u_j)u_k$. Then

$$
1/2-T=\rho=\min_{u\in[0,1]^n}\max_e |F_e(u)-1/2|.
$$

Indeed independently choose a common closure point of the two colors at every site. At a feasible threshold $t$ the two limiting forbidden patterns give $t\le F_e(u)\le1-t$. Conversely use any minimizing vector for thresholds with supported tie choices. On $001$ the cost $F_e$ is at least its center value by monotonicity. On $110$ the cost $1-F_e$ is at least its center value. Thus strict input comparisons permit $1/2-\rho$ and inclusive comparisons permit every smaller threshold.

Minimize $r$ over the compact set given by the box, $0\le r\le1$ and

$$
-r\le 2F_e(u)-1\le r .
$$

Its minimum is $2\rho$. The component containing a minimizer is compact. After deleting duplicate triples, the number of constraints is $O(n^3)$ and the degree and integer coefficient bounds are absolute constants. Apply [Jeronimo, Perrucci and Tsigaridas, Theorem 1](https://arxiv.org/pdf/1112.0544#page=2) with even degree bound four. For positive minimum the bound on its negative binary logarithm is at most $2^{O(n)}$, giving the claimed estimate.

Suppose rules work at $1/2$ on the grid of denominator $N$. At each site choose adjacent grid values with outputs zero then one, which exist by support at the endpoints. Use the lower of each pair as center. On each triple the two forbidden patterns occur within $1/N$ in every coordinate of these centers. Each $F_e$ changes by at most the sum of the coordinate changes, so the grid rules force $\rho\le3/N$. Taking $N>3/\rho$ gives the upper bound on a witnessing grid.

## A family hiding its defect near an endpoint

Use the ordinary multiplication and equality pieces and private constants of [Operation.md](Operation.md), with the unit device of [Cubic.md](Cubic.md). Generate

$$
t_0=1/4,\qquad t_{j+1}=t_j^2\quad(0\le j<m)
$$

using separate equal copies for the two inputs of each square. At the end take three copies $p,q,r$ of $t=t_m=2^{-2^{m+1}}$. Add a fresh $z$ with two pairs imposing

$$
(1-p\cdot1)z=(1-qr)z=1/2.
$$

Exact equations would force $t=t^2$, which is impossible. Compactness gives $\rho>0$. But using the ordinary values and setting $z=1/(2(1-t))$ gives only one erroneous triple, with error

$$
(1-t^2)z-1/2=t/2.
$$

This proves the upper bound on the gap for the examples.

Use the tie choices from the construction, in particular label one at the thresholds of $p,q,r,z$. All tests except the erroneous triple work even on real laws. In that triple $001$ can only increase the already excessive cost. On $110$ the first two laws have positive probabilities, each at least $1/B$ if all tested rational denominators are at most $B$. The last law has probability strictly below $z$. If $B\le t^{-1/2}$, the cost is therefore strictly below $(1-t)z=1/2$. This proves feasibility on the entire stated rational set, since $t^{-1/2}=2^{2^m}$.

The construction uses linearly many sites and pairs. Each squaring step is a fork into two equality copies and a multiplication joining them, with one outgoing value. It fits in a planar strip, as do the last three copies by using a tree of equality connections and placing $p,q,r$ around the final multiplication piece. Use a junction of at most three incident equalities whenever branching is needed. The incidence and intersection checks of [Cubic.md](Cubic.md) apply throughout.
