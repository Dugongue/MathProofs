# Cospectral graphs with a common equitable partition can differ in their WL1 closure

Let $X$ and $Y$ be two $r$-regular simple graphs on $m$ vertices whose adjacency matrices have different spectra. Suppose $r\geq1$. Define $G$ on two disjoint $m$-vertex sets $A,B$ and one vertex $z$. Put $X$ on $A$ and $Y$ on $B$. Join every vertex of $A$ to every vertex of $B$, and join $z$ to all of $A$. Define $H$ by interchanging the internal graphs on $A$ and $B$ and keeping all other edges. Then $G,H$ are cospectral connected graphs with a common equitable partition and cospectral complements, but they are spectrally distinguished by an expression in the WL1 closure of their adjacency matrices. This gives a counterexample for every $m\geq6$ by taking $X=C_m$ and $Y=C_3\sqcup C_{m-3}$.

## Common equitable partition and cospectrality

In the order $A,B,\{z\}$ each graph has quotient matrix
\[
\begin{pmatrix}
r&m&1\\
m&r&0\\
m&0&0
\end{pmatrix}.
\]
The subspace of vectors constant on each of the three cells is invariant under each adjacency operator, and the operators agree there in the same basis of indicator vectors. The other summands are the subspace of vectors supported on $A$ whose entries sum to zero, and the corresponding subspace for $B$. They are invariant because the internal graphs are regular and every cross-cell block is constant. The restrictions on those two summands are the restrictions for $X$ and $Y$ in one graph, and the same pair in the reverse order in the other. This is an orthogonal direct-sum decomposition, so the full spectra agree including multiplicities.

More explicitly, the map that is the identity on the cell-constant subspace and exchanges the two zero-sum summands via any common identification of their coordinates intertwines the two adjacency operators. It is orthogonal and fixes the global all-ones vector, so it intertwines the complementary adjacency operators too, since the complement of an adjacency matrix $M$ is $J-I-M$.

## Distinguishing expression

For either adjacency matrix $M$, the degree diagonal $D(M)=\mathrm{diag}(M\mathbf{1})$ is in the WL1 closure. The three diagonal values are $m+r+1$ on $A$, $m+r$ on $B$, and $m$ at $z$. Therefore the closure contains the expression
\[
E(M)=\frac{1}{r+1}\bigl(D(M)-mI\bigr)\bigl(D(M)-(m+r)I\bigr).
\]
It evaluates to the coordinate projection onto $A$ in both graphs. The expression $E(M)ME(M)$ retains the adjacency matrix on $A$ and is zero on all other coordinates. Its spectra consequently differ between $G$ and $H$ by hypothesis. Since the degree values are distinct, any isomorphism of $G$ and $H$ would preserve the cell $A$ and force $X$ and $Y$ to be isomorphic, so the graphs are also nonisomorphic.

For the stated family, both graphs on $m$ vertices are 2-regular. $C_m$ contains no triangle for $m\geq6$. The graph $C_3\sqcup C_{m-3}$ contains a triangle, and contains two when $m=6$. Each triangle contributes six to the trace of the cube of the adjacency matrix, and for a simple graph every closed walk of length three is such an oriented triangle. Thus the traces of the cubes differ, and so do the spectra. In the smallest member, the graphs have 13 vertices, and the two traces for $E(M)ME(M)$ are $0$ and $12$.

This answers the revised question of Sirolf in [MathOverflow 332452](https://mathoverflow.net/questions/332452). The question builds on [Van Dam, Haemers and Koolen, *Cospectral graphs and the generalized adjacency matrix*](https://doi.org/10.1016/j.laa.2006.07.017). The argument above gives a direct proof without relying on a characterization of the WL1 closure. This is an informal proof.

David Roberson previously gave a different nine-vertex counterexample to the same implication. His pair has different Laplacian spectra, and the Laplacian is a WL1 expression. The construction here gives an independent family. [MathOverflow answer by Roberson](https://mathoverflow.net/a/334539).

## The Laplacian also distinguishes the entire family

Let $d_A=m+r+1$ and $d_B=m+r$. The two Laplacians still agree on cell constants. On the two zero-sum summands their restrictions are $d_A I-X$ and $d_B I-Y$ for the first graph, and $d_A I-Y$ and $d_B I-X$ for the second, with $X,Y$ restricted to zero-sum vectors. Removing the common constant eigenvalue $r$ leaves distinct multisets. Let $k$ be the first power for which the traces of the restricted $X^k$ and $Y^k$ differ. Such a power exists by the Newton identities, and the zeroth traces agree because the dimensions are the same.

In the binomial expansion of the difference of the traces of the Laplacian powers $k+1$, all terms of adjacency order below $k$ vanish by minimality. The term of order $k+1$ cancels between the two cells. The one remaining term is
\[
(k+1)(-1)^k (d_A-d_B)\bigl(\operatorname{tr}(X^k)-\operatorname{tr}(Y^k)\bigr),
\]
which is nonzero. Hence the two Laplacians have different spectra for every pair of cospectrally distinct regular internal graphs in the construction. This extension is proved informally here.
