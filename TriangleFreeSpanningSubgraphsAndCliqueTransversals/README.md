# Triangle-free spanning subgraphs and the Erdős–Gallai clique-transversal problem

Status: written proof, audited once; not peer-reviewed.

## Summary

Erdős and Gallai asked whether every graph on $n$ vertices has a set of at most $n-H(n)$ vertices meeting all its maximal cliques with at least two vertices, where $H(n)$ is the largest $k$ with $R(3,k)\le n$ (Erdős problem 151). Equivalently: does every graph have a *free* set (one containing no such maximal clique) of size $H(n)$? The problem is open.

We give a simple sufficient condition: if $G$ has a triangle-free spanning subgraph meeting every such maximal clique in an edge, the answer for $G$ is yes. From this we deduce that every counterexample must arrow $(3,3)^e$ (every 2-colouring of its edges has a monochromatic triangle); that for $K_4$-free graphs the condition is equivalent to not arrowing $(3,3)^e$; and that the answer is yes for all graphs of chromatic number at most $4$, in particular for all planar graphs. A Rado-type matroid lemma shows that graphs in which each edge lies in at most two triangles never arrow $(3,3)^e$, and it reduces the case of at most three triangles per edge to special "closed" components. Finally we prove deletion lemmas that constrain a minimal counterexample.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1.1 | Triangle-free spanning $F$ meeting every nontrivial maximal clique in an edge gives $\beta(G)\ge\alpha(F)\ge H(n)$ | [Proof](Proof.md), §1 |
| Corollary 1.2 | If $G\not\to(3,3)^e$ then $\beta(G)\ge H(n)$; every counterexample arrows $(3,3)^e$ | [Proof](Proof.md), §1 |
| Corollary 1.3 | For $K_4$-free $G$ the criterion is equivalent to $G\not\to(3,3)^e$ | [Proof](Proof.md), §1 |
| Corollary 1.4 | The answer is yes if $V(G)$ splits into two parts with no maximal clique of size $\ge3$ inside a part; in particular if $\chi(G)\le4$ (all planar graphs) | [Proof](Proof.md), §1 |
| Lemma 2.1 | A 3-uniform family in which every connected subfamily $\mathcal F$ covers at least $\lvert\mathcal F\rvert+1$ points is 2-colourable | [Proof](Proof.md), §2 |
| Theorem 2.2 | If every edge lies in at most two triangles, then $G\not\to(3,3)^e$ and $\beta(G)\ge H(n)$ | [Proof](Proof.md), §2 |
| Proposition 2.3 | With at most three triangles per edge, $G\not\to(3,3)^e$ iff every closed triangle component is 2-colourable | [Proof](Proof.md), §2 |
| Lemmas 3.1, 3.2 | Deletion lemmas for independent sets and for adjacent pairs | [Proof](Proof.md), §3 |
| Proposition 3.3 | Lower bounds on $t(v)$, $t(u)+t(w)$ in a minimal counterexample; low-$t$ vertices form a clique | [Proof](Proof.md), §3 |

## What is new

All results above are, to our knowledge, new in this form; the case $|W|=1$ of Lemma 3.1 is a standard deletion estimate. Theorem 2.2 is a special case that may have been observed before by other means; Lemma 2.1 is a direct application of Rado's matroid version of Hall's theorem. Known context: Erdős, Gallai and Tuza [EGT] proved $\tau(G)\le n-\sqrt{2n}+O(1)$, and $H(n)$ has order $\sqrt{n\log n}$ by the theorems of Ajtai–Komlós–Szemerédi and Kim on $R(3,k)$.

## Open questions

- The problem itself. By Corollary 1.3, a $K_4$-free counterexample must be a $K_4$-free graph arrowing $(3,3)^e$.
- Is every closed triangle component in Proposition 2.3 two-colourable when all vertex links have small $\beta$? This would extend Theorem 2.2 to three triangles per edge.
- The criterion of Theorem 1.1 cannot apply to every graph: by Corollary 1.3 it fails for every $K_4$-free graph arrowing $(3,3)^e$, and such graphs exist [Fo]. For these graphs, is $\beta(G)\ge H(n)$ nevertheless true, perhaps with room to spare?

## References

- [AH] K. Appel and W. Haken, Every planar map is four colorable, Illinois J. Math. 21 (1977), 429–567.
- [EGT] P. Erdős, T. Gallai and Zs. Tuza, Covering the cliques of a graph with vertices, Discrete Math. 108 (1992), 279–289.
- [Fo] J. Folkman, Graphs with monochromatic complete subgraphs in every edge coloring, SIAM J. Appl. Math. 18 (1970), 19–24.
- [Ra] R. Rado, A theorem on independence relations, Quart. J. Math. Oxford 13 (1942), 83–89.
- M. Ajtai, J. Komlós and E. Szemerédi, A note on Ramsey numbers, J. Combin. Theory Ser. A 29 (1980), 354–360.
- J. H. Kim, The Ramsey number $R(3,t)$ has order of magnitude $t^2/\log t$, Random Structures Algorithms 7 (1995), 173–207.
