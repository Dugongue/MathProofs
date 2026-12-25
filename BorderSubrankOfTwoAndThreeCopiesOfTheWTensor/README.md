# Border subrank of two and three copies of the W-tensor

Status: written proof, audited once; not peer-reviewed.

## Summary

The W-tensor $W=f_0f_0f_1+f_0f_1f_0+f_1f_0f_0$ is the structure tensor of the dual numbers $\mathbb F[x]/(x^2)$ and, over $\mathbb C$, the three-qubit W-state. Its border subrank is $1$, and $k$ copies trivially degenerate to the unit tensor $\langle k\rangle$. We prove that two copies cannot degenerate to $\langle3\rangle$ and three copies cannot degenerate to $\langle4\rangle$, over every algebraically closed field: $\underline Q(W\oplus W)=2$ and $\underline Q(W\oplus W\oplus W)=3$.

The obstruction is not a polynomial in the tensor alone. Every restriction of $W^{\oplus k}$ to format $(k+1)^{3}$ is a sum of $k$ tangent vectors to the Segre cone, and it carries three auxiliary linear functionals (a "corner") that annihilate all base points of the tangents. Compactness of projective space carries the corner to the limit, where it must satisfy compression equations and the vanishing of an explicit determinantal contraction. At the unit tensor these conditions are incompatible.

As applications we determine the border subrank of graph tensors in new cases. Together with two general upper bounds (removal of a slice of rank one, and a bound by the fractional cover number of the support), both proved here in full, we obtain $\underline Q(T_G)=\nu(G)$ for every properly $3$-coloured graph with matching number at most $2$ and for every such graph on at most $7$ vertices. This answers, in these cases, a question in *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank* (Hexagon 2612.04195), which names $G=2K_3$, that is $T_G=W\oplus W$, as the smallest open case.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Theorem 1 ($k=2$) | $\langle3\rangle\not\trianglelefteq W\oplus W$; hence $\underline Q(W\oplus W)=2$ and $Q_F(W\oplus W)=2$ over every field | [Border subrank of W⊕W and W⊕W⊕W](Proof.md), Section 7 |
| Theorem 1 ($k=3$, new extension) | $\langle4\rangle\not\trianglelefteq W^{\oplus3}$; hence $\underline Q(W^{\oplus3})=3$ | [Border subrank of W⊕W and W⊕W⊕W](Proof.md), Section 7 |
| Lemma 4.1 | the determinantal contractions vanish on every restriction equipped with a corner | [Border subrank of W⊕W and W⊕W⊕W](Proof.md), Section 4 |
| Lemma 2.1 (known) | $\underline Q(T+x\otimes M)\le\underline Q(T)+1$ | [Graph tensors](GraphTensors.md), Section 2 |
| Theorem 3.2 (known in substance) | $\underline Q(T)\le\lfloor\tau^*(\operatorname{supp}T)\rfloor$, in every characteristic | [Graph tensors](GraphTensors.md), Section 3 |
| Corollary 4.2 (known consequence) | $\nu(G)\le Q_F(T_G)\le\underline Q(T_G)\le\lfloor\tau^*(G)\rfloor$; equality for bipartite graphs and all odd cycles | [Graph tensors](GraphTensors.md), Section 4 |
| Theorem 5.3 (new) | $\underline Q(T_G)=Q_F(T_G)=\nu(G)$ whenever $\nu(G)\le2$ | [Graph tensors](GraphTensors.md), Section 5 |
| Corollary 6.1 (new) | $\underline Q(T_G)=\nu(G)$ for all graphs on at most $7$ vertices | [Graph tensors](GraphTensors.md), Section 6 |
| Corollary 6.2 (new) | $\underline Q(T_G)=\nu(G)$ if deleting $U$ leaves at most three triangles plus single edges and $|U|+\nu(G-U)=\nu(G)$ | [Graph tensors](GraphTensors.md), Section 6 |
| Corollary 6.4 (new) | $k\le\underline Q(W^{\oplus k})\le\min(2k-3,\lfloor3k/2\rfloor)$ for $k\ge3$ | [Graph tensors](GraphTensors.md), Section 6 |

## What is new and what is known

- **New.** The values $\underline Q(W\oplus W)=2$ and $\underline Q(W^{\oplus3})=3$, the corner method used to prove them, and the graph-tensor consequences (Theorem 5.3, Corollaries 6.1, 6.2, 6.4). We are not aware of an earlier proof of either value. The value for $W\oplus W$ also shows that for the algebra $\mathbb F[x]/(x^2)\times\mathbb F[x]/(x^2)$ the border subrank of the structure tensor is the sum of the border subranks of the two factors.
- **Known.** $\underline Q(W)=1$ is classical. The slice removal lemma is in Hexagon 2612.04195. The fractional cover bound is a Hilbert–Mumford type statement closely related to Derksen's $G$-stable rank; Corollary 4.2 is a direct consequence of it. The general graph-tensor framework ($T_G$, the lower bound $\nu(G)\le Q(T_G)$, and the question whether $\underline Q(T_G)=\nu(G)$) is from Hexagon 2612.04195. We include complete proofs of everything we use.

## Open questions

- Is $\underline Q(W^{\oplus k})=k$ for all $k$? The first open case is $k=4$, where $4\le\underline Q(W^{\oplus4})\le5$. The natural analogue of the determinantal contraction vanishes identically for $k\ge4$ (Remark 8.3 of the proof file), so a new idea is needed.
- Is $\underline Q(T_G)=\nu(G)$ for every properly $3$-coloured graph? Among graphs on $8$ vertices, $K_3\sqcup C_5$ (with $\nu=3$ and $\lfloor\tau^*\rfloor=4$) is not settled by the results here.

## References

- P. Bürgisser, M. Clausen, M. A. Shokrollahi, *Algebraic Complexity Theory*, Grundlehren der mathematischen Wissenschaften 315, Springer, 1997 (background on restriction, degeneration and border rank).
- H. Derksen, *The G-stable rank for tensors*, Algebra & Number Theory 16 (2022), 1071–1097; arXiv:2002.08435.
- *Graph Tensors and the Complexity of Geometric, Partition and Analytic Rank*, Hexagon 2612.04195 (definition of graph tensors, the slice removal lemma, and the question on $\underline Q(T_G)$).
- R. Hartshorne, *Algebraic Geometry*, Graduate Texts in Mathematics 52, Springer, 1977, Theorem II.4.9 (projective morphisms are proper).
- I. R. Shafarevich, *Basic Algebraic Geometry 1*, Springer, Chapter I, Section 5.2 (images of projective varieties are closed).
- V. Strassen, *Relative bilinear complexity and matrix multiplication*, J. Reine Angew. Math. 375 and 376 (1987), 406–443 (degeneration and subrank).
