# Cycles of weight divisible by an odd prime $p$ at minimum degree $p+2$

Status: written proof, audited once; not peer-reviewed.

## Summary

Put integer weights on the vertices and edges of a graph. Diwan proved that if every vertex has degree at least $2k-1$, some cycle has total weight divisible by $k$, and he conjectured that degree $k+1$ is enough. We prove that for every odd prime $p$, minimum degree $p+2$ is enough. For $p \ge 5$ this improves Diwan's bound $2p-1$ and is one above the conjectured value. The proof is an induction over "states" (a connected closed part $T$ of the graph and a component $U$ outside it), counting the possible weights of paths that enter $U$. It also shows that at degree $p+1$ the only obstruction comes from trees of zero-weight edges containing several vertices of degree exactly $p+1$, and it gives structural properties that a counterexample at degree $p+1$ would have to satisfy.

## Results

| Result | Statement (one line) | Where proved |
|---|---|---|
| Theorem 1 (new) | $p$ odd prime, minimum degree $\ge p+2$ $\Rightarrow$ a cycle of weight $\equiv 0 \pmod p$ | [Main proof](Proof.md), Corollary 3.2(1) |
| Theorem 2 (new) | If the zero edges (after absorbing vertex weights) can be oriented with $\deg(x) - \mathrm{indeg}(x) \ge p+1$ everywhere, there is a cycle of weight $\equiv 0 \pmod p$; only one component of $G - s$ needs the condition | [Main proof](Proof.md), Section 3 |
| Corollary 3.2 (new) | Minimum degree $p+1$ suffices when no edge has absorbed weight $0$, or when every zero subtree $S$ satisfies $\sum_S(\deg - p - 1) \ge \lvert S\rvert - 1$ | [Main proof](Proof.md) |
| Lemma 2.1 (new) | Induction lemma at degree $p+1$ with no degree condition on attached vertices: a "single" or a "pair" unit always exists | [Degree $p+1$ structure](DegreePPlusOneStructure.md) |
| Corollary 3.1, Remark 3.2 (new) | "Rich states" cannot exist; their existence in every 2-connected graph would prove the conjecture for $p$ | [Degree $p+1$ structure](DegreePPlusOneStructure.md) |
| Theorem 3.3 (new) | 2-connected, no zero cycle, minimum degree $\ge p+1$ $\Rightarrow$ any two vertices are joined by paths of at least $p-1$ distinct weights | [Degree $p+1$ structure](DegreePPlusOneStructure.md) |
| Theorem 3.4 (new) | Same hypotheses $\Rightarrow$ every edge lies on cycles of every nonzero weight | [Degree $p+1$ structure](DegreePPlusOneStructure.md) |

## What is new and what is known

* Known: Diwan [D, Theorem 2] proved minimum degree $2k-1$ for all $k$ (for any abelian group of order $k$) and conjectured $k+1$ [D, Question 2]; he also gave examples of minimum degree $k$ without such cycles, so $k+1$ would be best possible. For complete directed graphs, the optimal bound for groups of odd order was obtained by Campbell, Gollin, Hendrey and Steiner [CGHS]; the final step of our main lemma (a directed cycle of "arcs" whose path-weight sets are translates of each other) is in the same spirit.
* New: Theorems 1 and 2, Corollary 3.2, and all results of the degree $p+1$ file. For $p = 3$, Theorem 1 coincides with Diwan's bound; for every prime $p \ge 5$ it is an improvement. We know of no earlier bound below $2k-1$ for any $k \ge 4$ in the undirected setting with vertex and edge weights.
* The orientation lemma for forests (Lemma 3.1 of the main proof) is the forest case of Hakimi's theorem [H]; a short proof is included.

## Open questions

* Diwan's conjecture itself: does minimum degree $p+1$ suffice for primes $p \ge 5$? By Corollary 3.2, a counterexample must contain a tree of zero edges (after absorption) violating the orientation condition, i.e. with many vertices of degree exactly $p+1$.
* Do rich states (Corollary 3.1) always exist in 2-connected zero-cycle-free graphs of the type described in Remark 3.2? This would prove the conjecture for $p$.
* A version of Theorem 3.4 for cycles through a vertex $v$ that use one edge into each part of a given partition of $N(v)$.
* Composite odd $k$ and even $k$: the argument uses primality in the last step of the main lemma (a translation-invariant nonempty subset of $\mathbb{Z}_p$ is everything) and oddness to absorb vertex weights; neither bound below $2k-1$ nor a modification of the argument is known to us for these $k$.

## References

* [D] A. A. Diwan, *Cycles of weight divisible by $k$*, arXiv:2407.01198 (2024).
* [CGHS] R. Campbell, J. P. Gollin, K. Hendrey, R. Steiner, *Optimal bounds for zero-sum cycles. I. Odd order*, arXiv:2406.19855 (2024).
* [H] S. L. Hakimi, *On the degrees of the vertices of a directed graph*, J. Franklin Inst. 279 (1965), 290–308.
