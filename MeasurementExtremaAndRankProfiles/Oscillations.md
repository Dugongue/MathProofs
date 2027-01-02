# An undecidable interval of finite-dimensional errors for extremal triples

Consider four-outcome projective measurements with two shared settings. Require every triple consisting of those two and one additional setting to have selected-sum norm at most $\lambda_{3,4}$ for every outcome choice. By the [selected-sum theorem](Minimax.md) this is equivalent to the unbiased cycle identities. Impose a list of zero overlaps between outcomes of additional settings. Use normalized trace for all frequencies.

**Theorem.** There is an effective family of such networks with a specified sum of pair-event frequencies and a supplied positive integer $q$ for which the best score $F(m)$ in dimension at most $8m$ satisfies
$$
 1\le m(q-F(m))\le31\qquad (m\ge1).
$$
Every budget is feasible and the limiting score $q$ is never attained. Even under these promises it is undecidable whether the scaled error converges to 16 or has the **whole interval** $[8,16]$ as its set of subsequential limits. These are the only two alternatives in this family. Each finite-budget problem is decidable at rational thresholds. The score is a sum and may exceed one.

## Reduction

Use the graph $H$ before equal-rank transfer in §§4–5 of [the finite-rank construction](rank.md), with the complex orthogonal model. Encode one projection per vertex using the two cyclic shifts in [the network construction](bridge.md), with orthogonality tests for edges. The score is
$$
 \sum_{v\in V(H)}\sum_{a\in\mathbb Z/4}\tau(C_{a+1} U_{v,a}).
$$
Here $C$ is the reference third measurement and $U_v$ the forward shift. The exact decoding makes this the sum of the traces of vertex projections in the commutant of the reference triple. Each irreducible reference block has size at least eight, with eight achievable. Thus in dimension at most $8m$, each multiplicity space has dimension at most $m$ and the score is a convex combination of its packing scores. Tensoring any one packing with the eight-dimensional triple achieves the reverse bound. The zero packing is always allowed. With (5)–(6) of the finite-rank construction,
$$
 F(m)=\max_{1\le u\le m}\frac{M_H(u)}u
 =q-\min_{1\le u\le m}\frac{\delta(u)}u .
$$
The bounds follow from $1\le\delta(u)\le31$. Decidability for each budget follows from real closed field elimination in finitely many dimensions since the constraints are polynomial with algebraic data.

## The two limits

The cyclic component gives $\delta(u)\le16$ at positive $u\equiv8\pmod {16}$. Taking the last such $u\le m$ gives an upper bound $16+O(1/m)$ on the scaled error. Without a perfect finite-dimensional strategy in the input linear system game, $\delta(u)\ge16$ eventually. Any fixed finite initial segment contributes ratios bounded away from zero. This proves convergence to 16.

With a perfect strategy, put $s_j=8(2^j-1)$. For every sufficiently large $j$, $\delta(s_j)=8$. Moreover the only sufficiently large $u$ with $\delta(u)<16$ have
$$
 u=s_j+b,\qquad \delta(u)=8+b,\qquad 0\le b\le7.
$$
Indeed the cyclic part in (5) must be absent and the tree loss must be one before amplification. These intervals are eventually disjoint. Each ratio $(8+b)/(s_j+b)$ is at least $8/s_j$. Thus for $s_j\le m<s_{j+1}$ and large $j$,
$$
 \min(8m/s_j,16)\le m(q-F(m))\le\min(8m/s_j,16+O(1/m)).
$$
Since $s_{j+1}/s_j\to2$, taking $m=\lfloor xs_j\rfloor$ for $1\le x\le2$ gives every limit $8x$, and the bounds exclude all others. Slofstra's [undecidability theorem](https://arxiv.org/abs/1703.08618) now applies. This argument uses exact constraints only and is independent of the constant-gap input in the network construction.

There is no computable budget cutoff in the instance guaranteed to exhibit scaled error below 12 at some $m\ge64$ whenever the interval case holds. In the convergent case all $u\ge24$ have deficit at least 16, and for $1\le u<24$ the cyclic and filler formula gives $\delta(u)/u\ge1/2$. Thus no false positive can occur, and finite testing up to a cutoff would decide the dichotomy.
