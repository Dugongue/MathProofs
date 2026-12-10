# Contact-order classes for the Segre border rank of the row permanent

Status: informal, written proofs, not independently audited. The conjecture $b_n=2^{n-1}$ remains open.

Let $P_n$ be the row permanent tensor with one Segre factor per row and $b_n$ its geometric Segre border rank. Arcs are normalized over a discrete valuation ring (mixed characteristic allowed); $c_{s,i}$ is the contact order of row $i$ in summand $s$, $\lambda_s$ the weight.

| Result | Status |
|---|---|
| Theorem A: if for two rows $i_0,i_1$ every summand satisfies $v(\lambda_s)+\sum_ic_{s,i}+\min_{i\notin\{i_0,i_1\}}c_{s,i}\ge0$, then $r\ge2^{n-1}$, sharp. Strictly contains the pole-order class (mixed-speed arcs, summands not tending to the anchor in two rows) | proved |
| Theorem C: for arbitrary weights, $r\ge2^{n-1}-(n-2)e$, with $e$ the number of summands violating the condition of Theorem A | proved |
| Theorem B: via the characteristic-2 symmetry of $P_n$ and a Borel fixed point, the characteristic 0 and 2 conjecture reduces to anchored arcs with standard limiting secant flags in residue characteristic 2 | proved |
| Corollary: a characteristic-0 decomposition of length $r<2^{n-1}$ needs at least $\lceil(2^{n-1}-r)/(n-2)\rceil$ summands whose pole exceeds the contact bound | proved |

These are matrix arguments over the rank-one summands, so the border cactus barrier does not apply to them.

Open: bound the pole excess per summand, reduce the loss per violating summand in Theorem C, or show every arc can be re-framed to satisfy the condition of Theorem A.

See [Proof.md](Proof.md).
