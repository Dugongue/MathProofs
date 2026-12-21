# A logarithmic obstruction to retaining every block

Let $(a_i)$ be any sequence of distinct real numbers. Let $B_j$ be pairwise disjoint nonempty finite sets of indices and $m_j=|B_j|$. Suppose
$$
                  \sum_j e^{-\beta m_j}=\infty
                   \quad\text{for every }\beta>0 .
$$
This includes $m_j=o(\log(j+2))$. For every $0<\epsilon<1$ there is a compact $E\subset[0,1]$ of length greater than $1-\epsilon$ such that for almost every $(x,t)\in\mathbb R^2$, infinitely many blocks have **no** point $x+t a_i$ in $E$.

For positive lacunary sequences the [squared logarithm bound](../ErdosBlocksAndImages/QuadraticBlocks.md) gives asymptotic retention of a fraction tending to one almost everywhere over any positive finite host when $m_j/\log^2(j+2)\to\infty$. This leaves a gap in the growth conditions. Almost-everywhere failure cannot rule out an exceptional exact copy.

**Proof.** At stage $k\ge1$ set $p_k=\epsilon 2^{-k-2}$. Choose a finite batch of at least two blocks beyond all earlier batches such that $\sum_{j\text{ in batch}}p_k^{m_j}\ge k^2$. Choose a dyadic mesh on $[0,1]$ shorter than $1/(2k)$ times the minimum distance between distinct pattern values in this finite batch. Delete each cell independently with probability $p_k$, also taking choices independent between stages.

Fix $(x,t)$ with $1/k\le|t|\le k$. The observed points of this batch in the unit interval occupy distinct cells, using any partition convention at endpoints. Points outside the interval are already lost. Therefore the events that individual blocks are emptied at this stage are independent and each has probability at least $p_k^{m_j}$. The probability of no empty block in the batch is at most $\exp(-k^2)$. Every fixed nonzero $t$ lies in the tested range eventually. Summability and Fubini on a countable exhaustion of the plane prove that almost surely almost every parameter loses a whole block in every sufficiently late batch.

The expected total deleted length is at most $\sum_k p_k<\epsilon$. Choose a realization with the asserted property and remaining length greater than $1-\epsilon$. Pass to a compact subset still of length greater than $1-\epsilon$ by inner regularity. Empty blocks stay empty.

**Bounded multiplicity.** Suppose instead that each row occurs in at most $D$ blocks. Take a batch with $\sum_j p_k^{2m_j}\ge D k^2$. Greedily select a smallest remaining block of size $m$ and remove it and every intersecting block. At most $Dm$ blocks are removed with total squared weight at most $Dm p_k^{2m}\le D p_k^m$. Thus the selected disjoint family has $\sum_j p_k^{m_j}\ge k^2$, which suffices for the proof.
