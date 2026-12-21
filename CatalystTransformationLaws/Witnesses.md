# Sparse graph witnesses with the sharp transformation constant

Here is a transfer to graphs where the cost of suppressing short cycles can be separated from the cost of accuracy. Use natural logarithms and the notation of [Homogeneous costs](Homogeneous.md).

Take two copies of the same finite weighted vertex set with weights $z_v>0$ summing to one on each side. Give each left vertex one port per letter of $p$ and each right vertex one per letter of $q$, padding the shorter list by zeros to common length $k$. Require a perfect pairing of all left and right ports by edges. A left port $i$ at $u$ carries mass $p_i z_u$ and a right port $j$ at $v$ carries $q_j z_v$. Charge $c$ on each pair and sum. Require the bipartite graph to have girth greater than $g$, treating parallel edges as a cycle of length two. Write $F(N,g)$ for the infimum with at most $N$ vertices per side.

**Theorem.** If $g=o(\log N)$ and $p,q$ differ as positive multisets, then
$$
 \lim_{N\to\infty}(\log N)^{dr}F(N,g)=\kappa |A|^r J_{d,r}.
$$
For $k\ge3$ the least side size for loss at most $\epsilon$ satisfies
$$
 \log N_{\min}(\epsilon,g)=\Theta_{p,q,c}(g+\epsilon^{-1/(dr)})
$$
uniformly in integers $g\ge1$ for small $\epsilon$. If $g=o(\epsilon^{-1/(dr)})$, the coefficient of $\epsilon^{-1/(dr)}$ is exactly $(\kappa |A|^r J_{d,r})^{1/(dr)}$ asymptotically.

**Proof.** Reading the port masses gives an admissible unrestricted matching. Conversely the decreasing pairing gives a regular bipartite multigraph with labelled ports. Delete simultaneous zero entries of the auxiliary list before constructing it. Subdivide each edge once to get a simple graph and use the [bounded degree cover lemma](../UniversalEngineTransfers/GirthSize.md) with girth parameter $2g$. Suppress the subdivision vertices. Every cycle of length at most $g$ would lift to a forbidden cycle in the subdivided cover. The number $m$ of sheets can be fixed in advance using only $k,g$, with $\log m=O_k(g+1)$. On each fiber divide the old weight equally over its $m$ vertices. Every edge is repeated $m$ times with both arguments divided by $m$, preserving cost by homogeneity.

Thus the unrestricted optimum at size $N$ bounds $F$ below and the decreasing optimum at $\lfloor N/m\rfloor$ bounds it above when $N\ge m$. The sharp limit follows by squeezing. Inverting the two bounds gives the accuracy term and the upper estimate on size. For the girth term, a ball of radius $\lfloor(g-1)/2\rfloor$ in a $k$-regular graph of girth greater than $g$ is a tree, giving the exponential lower bound for $k\ge3$ up to a constant factor. The maximum of the two lower bounds is at least half their sum.

**Simultaneous version.** For a fixed finite menu require the same weighted vertices for every task and girth greater than $g$ in the union of all the edge sets, with task labels retained. The joint price of [one common catalyst](JointPrice.md) is unchanged for $g=o(\log N)$ if one uses the same matching convention on both sides of the comparison (unrestricted pairings on the spectral side). Indeed form the union before subdivision, with degree the sum of the padded alphabet sizes. Lift all colors at once. At size $N$ start with the common sequence at $\lfloor N/m\rfloor$. Every task cost is preserved and the two logarithmic sizes have ratio tending to one. Conversely every colored witness reads out a common auxiliary and one matching per task. Taking infima proves equality, even if the infimum is approached only by a sequence of strategies.
