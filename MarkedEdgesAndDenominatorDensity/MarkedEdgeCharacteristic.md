# Exactly what marking a single graph edge reveals

Let \(G\) be a finite simple graph with adjacency matrix \(A\), and let \(e=uv\)
be an edge. Define
\[
F_e(\lambda,x)=\det\bigl(\lambda I-A+x(E_{uv}+E_{vu})\bigr),
\]
where \(E_{ij}\) is the matrix unit. Write \(\chi_H\) for the adjacency
characteristic polynomial of a graph \(H\). Then
\[
F_e(\lambda,x)=\chi_G(\lambda)
+x\bigl(\chi_{G-e}(\lambda)-\chi_G(\lambda)+\chi_{G-\{u,v\}}(\lambda)\bigr)
-x^2\chi_{G-\{u,v\}}(\lambda).
\]

Only two rows contain \(x\), so the degree in \(x\) is at most two. Taking
\(x\) in both rows forces the transposition \(u\leftrightarrow v\) in the
determinant expansion. The remaining determinant is the principal minor
with \(u,v\) deleted and the transposition contributes a minus sign.
Evaluating at \(x=0\) and \(x=1\) now gives the constant and linear terms.

In a fixed graph, two edge markings therefore have the same polynomial
exactly when the graphs obtained by deleting the marked edge are cospectral
and the graphs obtained by deleting its two endpoints are cospectral.

These conditions need not imply that the marked edges are in the same
automorphism orbit, even in a six-vertex tree. On vertices \(0,\ldots,5\)
take edges \(04,14,05,25,35\). Mark either \(25\) or \(04\). Their endpoint
degree pairs are respectively \(\{1,3\}\) and \(\{2,2\}\), which rules out
an automorphism carrying one mark to the other. Deleting their endpoints
gives \(P_3\sqcup K_1\) in both cases. Deleting the marked edges gives
\(P_5\sqcup K_1\) and \(K_{1,3}\sqcup K_2\), respectively. Both have
characteristic polynomial \(\lambda^6-4\lambda^4+3\lambda^2\), by the
path recurrence or direct determinant expansion. The common full marked
polynomial is
\[
\lambda^6-5\lambda^4+5\lambda^2+(2x-x^2)(\lambda^4-2\lambda^2).
\]

Chris Godsil discusses the one-edge weight update in the original thread.
The elementary rank-two interpolation above gives the exact equivalence
for a fixed graph and a small explicit counterexample to orbit detection.

- [MathOverflow 247416, question and Godsil's answer](https://mathoverflow.net/questions/247416/colored-graph-characteristic-polynomial)
- [Godsil, Sun, and Zhang, Cospectral Graphs Obtained by Edge Deletion, §3](https://arxiv.org/abs/2302.03854)
