# The slow modes of Sinkhorn are the contracted transport graphs

## Result

Let \(C\) be any finite real \(n\times m\) cost matrix and let \(a,b\) be strictly positive probability marginals. Let
\[
P^\varepsilon=\arg\min_{P\mathbf 1=a,\ P^\top\mathbf 1=b,\ P\ge0}
\left[\langle C,P\rangle+\varepsilon\sum_{ij}P_{ij}(\log P_{ij}-1)\right].
\]
Write \(P^0\) for the maximum-entropy unregularized optimal plan. Its positive entries have support \(E\), which is also the union of supports of all unregularized optimal plans. All graphs used below have a separate vertex for each row and for each column, even if the two sets index the same space.

**Theorem.** There are rates \(r_{ij}\ge0\) and constants \(k_{ij}>0\) with
\[
P_{ij}^\varepsilon=(k_{ij}+o(1))e^{-r_{ij}/\varepsilon}.
\]
Here \(r_{ij}=0\) exactly on \(E\). The rates and constants are uniquely determined by \(C,a,b\) through the cut equations below. Consider the Jacobian of one row-to-column-to-row Sinkhorn update in logarithmic scaling coordinates,
\[
M_\varepsilon=D_a^{-1}P^\varepsilon D_b^{-1}(P^\varepsilon)^\top.
\]
A gap is an eigenvalue of \(I-M_\varepsilon\), with its multiplicity. Exclude the one identically zero gap. For any \(\lambda>0\), partition the bipartite vertex set into connected components of the undirected edges \(ij\) with \(r_{ij}<\lambda\). Give each block \(A\) mass \(\mu_A=\sum_{i\in A,\ i\ \mathrm{row}}a_i\). Between distinct blocks \(A,B\), give the edge conductance
\[
W_\lambda(A,B)=\sum_{\substack{r_{ij}=\lambda\\
                 i,j\text{ in different blocks }A,B}}k_{ij}.
\]
Every summand is counted once as a bipartite edge. Let \(Q_\lambda\) be the weighted graph Laplacian on the blocks, with Dirichlet form and inner product
\[
\langle f,Q_\lambda f\rangle_\mu
=\sum_{\{A,B\}}W_\lambda(A,B)(f(A)-f(B))^2,\qquad
\langle f,g\rangle_\mu=\sum_A\mu_A f(A)g(A).
\]
For each positive eigenvalue \(\xi\) of \(Q_\lambda\), with multiplicity, there is a gap
\[
( \xi+o(1))e^{-\lambda/\varepsilon}.
\]
These lists comprise every vanishing nontrivial gap, with no other exponents. In particular, the multiplicity at \(\lambda\) is the number of connected components lost when replacing \(r<\lambda\) by \(r\le\lambda\). The remaining gaps converge to the positive eigenvalues of \(I-D_a^{-1}P^0D_b^{-1}(P^0)^\top\). No simplicity is assumed, including at a tied merging rate. The result is about local Sinkhorn linearization, with no bound on the number of iterations from an arbitrary initialization.

More strongly, write \(E_\lambda\) for weighted block averaging of row functions with weights \(a_i\), and \(J_\lambda\) for lifting a block function to a row function. For each fixed \(t>0\),
\[
M_\varepsilon^{\lfloor t\,e^{\lambda/\varepsilon}\rfloor}
\ \longrightarrow\ J_\lambda e^{-tQ_\lambda}E_\lambda
\tag{1}
\]
in operator norm on the finite row space. This identifies the entire limiting linear dynamics at each exponential iteration scale.

## Cut equations for the rates and leading coefficients

The function \(\sum P_{ij}(\log P_{ij}-1)\) is continuous and strictly convex on the transportation polytope, with \(0\log0=0\). A full-support plan is available because \(a,b>0\). The one-sided derivative of entropy into positive coordinates where a putative minimizer is zero forces \(P^\varepsilon>0\). The same argument within the optimal face makes \(P^0\) positive on every coordinate used by any optimal plan, by mixing with that plan. Compactness and the objective comparison against \(P^0\) give \(P^\varepsilon\to P^0\). Indeed, any limit is unregularized optimal and has entropy at least that of \(P^0\), which is unique.

By finite-dimensional linear programming duality select optimal potentials \(u_i,v_j\). Put \(h_{ij}=C_{ij}-u_i-v_j\). They give \(h\ge0\), with \(h=0\) on \(E\) by complementary slackness. Strict complementarity is unnecessary for what follows. Let \(s(i)\) and \(s(j)\) denote the connected components of \(E\) containing the respective row and column. All components have both sides by positivity of \(a,b\). Each component has equal total row and column mass because \(P^0\) is supported on \(E\).

The first-order condition for \(P^\varepsilon\) gives the usual scaling
\[
P_{ij}^\varepsilon=\exp\big((f_i^\varepsilon+g_j^\varepsilon-C_{ij})/\varepsilon\big).
\]
Choose a reference row in each support component \(s\). Write \(f_i^\varepsilon=u_i+\theta_{s(i)}^\varepsilon+\varepsilon\phi_i^\varepsilon\) and \(g_j^\varepsilon=v_j-\theta_{s(j)}^\varepsilon+\varepsilon\psi_j^\varepsilon\), with \(\phi^\varepsilon=0\) on the reference rows. A common dual gauge makes \(\theta_1^\varepsilon=0\). On each edge of \(E\), the equation \(\phi_i^\varepsilon+\psi_j^\varepsilon=\log P_{ij}^\varepsilon\) determines the vertex values by propagation along the connected component. Therefore \(\phi_i^\varepsilon,\psi_j^\varepsilon\) converge to finite \(\phi_i,\psi_j\) computed in the same way from \(P^0\). For all pairs put
\[
w_{ij}^\varepsilon=e^{\phi_i^\varepsilon+\psi_j^\varepsilon},\qquad
w_{ij}=e^{\phi_i+\psi_j}.
\]
These converge to strictly positive values. For ordered distinct components \(s,t\), let \(d_{st}=\min_{i\in s,j\in t} h_{ij}\), where the first vertex is a row and the second a column. Their total flow from \(s\) to \(t\) is exactly
\[
B_{st}^\varepsilon=A_{st}^\varepsilon
e^{-(d_{st}-\theta_s^\varepsilon+\theta_t^\varepsilon)/\varepsilon},\qquad
A_{st}^\varepsilon=\sum_{i\in s,j\in t}
w_{ij}^\varepsilon e^{-(h_{ij}-d_{st})/\varepsilon}.
\tag{2}
\]
Thus \(A_{st}^\varepsilon\to A_{st}=\sum_{h_{ij}=d_{st}}w_{ij}>0\). For any proper nonempty component subset \(S\) the total outgoing flow is exactly the total incoming flow, by equality of total row and column mass on the union of components.

For at least two components, each \(B_{st}^\varepsilon\le1\). Both directed flows in (2) are present for each \(s\ne t\), so \(\theta^\varepsilon\) is bounded after normalization. Any limit \(\theta\) satisfies the cut minimum equations
\[
\lambda_S=\min_{s\in S,t\notin S}(d_{st}-\theta_s+\theta_t)
         =\min_{s\notin S,t\in S}(d_{st}-\theta_s+\theta_t),
\qquad \theta_1=0.
\tag{3}
\]
This follows by taking minus \(\varepsilon\) times the logarithm of the two equal sums, using the positive bounded coefficients on finitely many arcs. If two normalized solutions differed, take \(S\) to be the set where their difference is largest. Outgoing reduced costs strictly decrease from the second solution to the first on this cut, and incoming reduced costs strictly increase. This contradicts (3). Therefore \(\theta^\varepsilon\to\theta\), and (3) determines the unique \(\theta\).

Write \(z^\varepsilon=(\theta^\varepsilon-\theta)/\varepsilon\). Sort its entries, choose a largest adjacent gap \(\delta\), and let \(S\) be the subset above the gap. If the range is zero there is nothing to bound. Otherwise an outgoing edge minimizing (3) contributes at least
\[
A_{\min}e^{-\lambda_S/\varepsilon}e^\delta.
\]
All incoming edges together contribute at most \(N^2A_{\max}e^{-\lambda_S/\varepsilon}e^{-\delta}\), with \(N\) the number of components and uniform positive lower and upper coefficient bounds \(A_{\min},A_{\max}\) from (2). Thus \(\delta\) is bounded. There are at most \(N-1\) gaps, and \(z_1^\varepsilon=0\), so \(z^\varepsilon\) is bounded. Any limit \(z\) satisfies
\[
\sum_{\substack{s\in S,t\notin S\\d_{st}-\theta_s+\theta_t=\lambda_S}}
 A_{st}e^{z_s-z_t}
=
\sum_{\substack{s\notin S,t\in S\\d_{st}-\theta_s+\theta_t=\lambda_S}}
 A_{st}e^{z_s-z_t},\qquad z_1=0.
\tag{4}
\]
To see uniqueness, choose the upper cut for the difference of two solutions as before. Each positive outgoing summand strictly increases and each incoming summand strictly decreases. Both sums are nonempty and positive, so their equalities cannot both hold. It follows that \(z^\varepsilon\to z\). If \(N=1\), use \(\theta=z=0\) and no cut equations.

Substitute these limits into the scaling equations. Then
\[
r_{ij}=h_{ij}-\theta_{s(i)}+\theta_{s(j)},\qquad
k_{ij}=w_{ij}e^{z_{s(i)}-z_{s(j)}}.
\tag{5}
\]
The entries are bounded, so all rates are nonnegative. Since every prefactor in (5) is strictly positive and \(P^\varepsilon\to P^0\), rate zero is equivalent to membership in \(E\). This also shows that the final outputs in (5) do not depend on the arbitrary initial dual potentials and reference rows. The formulas extend to an arbitrary positive entropy reference matrix by replacing \(w_{ij}^\varepsilon\) with the reference entry times \(e^{\phi_i^\varepsilon+\psi_j^\varepsilon}\), and replacing \(\log P^\varepsilon\) on \(E\) by the logarithm of the ratio to that reference.

## Spectral contraction and proof of the dynamics

For a logarithmic row factor \(f\), column normalization gives \(g_j=\varepsilon\log b_j-\varepsilon\log\sum_i e^{(f_i-C_{ij})/\varepsilon}\). Its derivative at the fixed point is \(-P_{ij}^\varepsilon/b_j\). Row normalization gives the transpose pattern \(-P_{ij}^\varepsilon/a_i\), so their composition gives \(M_\varepsilon\) as claimed. This matrix is similar to a positive semidefinite symmetric matrix and is stochastic, with entries strictly positive. Consequently the eigenvalues are in \([0,1]\) and the trivial eigenvalue \(1\) is simple.

The reversible row Laplacian \(L_\varepsilon=I-M_\varepsilon\) has mass \(a_i\) and edge conductance
\[
D^\varepsilon_{ik}=\sum_j P^\varepsilon_{ij}P^\varepsilon_{kj}/b_j\qquad (i\ne k).
\]
Its quadratic form is the sum over unordered row pairs of \(D^\varepsilon_{ik}(f_i-f_k)^2\), since the symmetric matrix \(P^\varepsilon D_b^{-1}(P^\varepsilon)^\top\) has row sums \(a_i\). From (5), the row edge \(ik\) has rate \(\min_j(r_{ij}+r_{kj})\), with strictly positive prefactor given by the sum of \(k_{ij}k_{kj}/b_j\) over minimizing columns.

The row and bipartite threshold graphs give identical partitions on rows, both at a closed threshold and at a positive open threshold. A row edge at threshold \(\lambda\) is represented by a two-edge row-column-row walk with each nonnegative rate no greater than its sum. Conversely every eligible bipartite edge \(ij\) connects its row \(i\) to some row \(k\) whose edge to column \(j\) has rate zero, because \(P^0\) has the prescribed positive column mass. Every such replacement gives an eligible row edge or a trivial step. For a positive open threshold the same argument uses strict inequalities, and every bipartite block contains rows and columns.

Next, across distinct blocks of the \(r<\lambda\) graph, a row-edge contribution of rate exactly \(\lambda>0\) can include only one bipartite edge of rate \(\lambda\) and one of rate zero. If both rates were positive, they would both be less than \(\lambda\), placing the row endpoints in the same block. When one entry \(ij\) has rate \(\lambda\) across two blocks, its contributions to the row conductance across those blocks sum to
\[
k_{ij}\sum_{k\,:\,r_{kj}=0} k_{kj}/b_j=k_{ij}.
\]
Thus contraction of the row Laplacian at threshold \(\lambda\) gives exactly \(Q_\lambda\) with the stated conductances and row masses.

Here is the finite-dimensional contraction argument. Let \(V\) be the space of row functions constant on the strict-threshold blocks, with orthogonal complement in the \(a\)-weighted inner product. At scale \(e^{\lambda/\varepsilon}\), edge rates less than \(\lambda\) have conductances diverging to infinity. Their forms vanish on \(V\) and have uniformly diverging smallest eigenvalue on \(V^\perp\): a spanning forest within those fixed components gives a fixed positive form on \(V^\perp\) times the minimum rescaled forest weight. The other edge forms are bounded after scaling. Their compression to \(V\) converges to \(J_\lambda Q_\lambda E_\lambda\) restricted to \(V\).

For clarity, a selfadjoint block matrix on \(V\oplus V^\perp\) with convergent \(V\)-block, bounded off-diagonal blocks and smallest eigenvalue of the complementary block tending to infinity has exactly \(\dim V\) bounded eigenvalues. The min-max principle bounds the first \(\dim V\) above by testing \(V\), while the complementary lower bound controls all remaining eigenvalues. A uniformly bounded eigenvector has vanishing \(V^\perp\) component by solving its second block equation. Along subsequences the bounded eigenvectors therefore form a complete orthonormal eigenbasis for the limiting \(V\)-block. This proves convergence with multiplicities and convergence of spectral projections for isolated limiting eigenvalue groups. It applies here because the whole Laplacian is nonnegative. If \(V^\perp\) is zero, ordinary matrix convergence suffices.

This proves the asserted prefactors at every positive rate. Between successive merging levels, there are no extra vanishing gaps because the multiplicities already sum to the number of zero modes of \(L_0\) minus one. That dimension is the number of \(E\)-components by the row threshold correspondence at zero. Since the row Laplacians converge to \(L_0\) without scaling, all other gaps converge to its positive spectrum. For (1), in a bounded scaled spectral block \(e^{\lambda/\varepsilon}\nu_\varepsilon\to\xi\), so \((1-\nu_\varepsilon)^{\lfloor t e^{\lambda/\varepsilon}\rfloor}\to e^{-t\xi}\). In the diverging scaled blocks these powers tend to zero, using \(0\le1-\nu_\varepsilon\le e^{-\nu_\varepsilon}\). The spectral projection convergence just proved yields (1), including the \(\xi=0\) blocks.

## A nonuniform example with a degenerate optimal face

Use three components \(A,B,C\), with a \(2\times2\) zero-cost block on \(A\) and singleton row-column blocks on \(B,C\). Take
\[
a=(1/6,1/3,1/3,1/6),\qquad b=(1/4,1/4,1/3,1/6).
\]
The block masses are \(1/2,1/3,1/6\), and the within-\(A\) optimal face is one-dimensional. Assign the following constant interblock costs:
\[
d_{AB}=1,\quad d_{BA}=3,\quad d_{BC}=4,\quad d_{CB}=6,\quad
d_{AC}=8,\quad d_{CA}=10 .
\]
Take the initial dual zero. The cut equations give \(\theta=(0,1,2)\): corrected rates are \(2\) both ways on \(AB\), \(5\) both ways on \(BC\), and \(10,8\) on \(AC,CA\). One may use within-block limiting factorization \(P^0_{ij}=a_i b_j/\mu_A\) on \(A\), with factors \(a_i/\sqrt{\mu_A}\) and \(b_j/\sqrt{\mu_A}\), and the analogous factorizations on \(B,C\). The resulting aggregated coefficients are \(\sqrt{\mu_s\mu_t}\) on each ordered pair. They balance the minimizing arcs in each cut with \(z=0\). This gauge for the factors is equivalent to changing the references and does not alter (5).

At rate \(2\) the block edge between \(A,B\) has weight \(2\sqrt{(1/2)(1/3)}\), giving the single positive quotient eigenvalue \(10/\sqrt6\). At rate \(5\) the block edge from \(AB\) to \(C\) has weight \(2\sqrt{(1/3)(1/6)}\), giving \(12\sqrt2/5\). Hence the two vanishing nontrivial gaps have these coefficients multiplying \(e^{-2/\varepsilon}\) and \(e^{-5/\varepsilon}\), respectively. The fourth row mode has a positive limiting gap from the internal \(2\times2\) block.

## Prior work and exact scope

Cominetti–San Martín's general exponential-penalty trajectory gives first-order potential expansions that already imply existence of entrywise rates and positive prefactors in finite entropy-penalized problems. Equations (3)–(5) give them directly as graph cut equations. Eriksson's November 2026 manuscript proves the number of slow modes for arbitrary support and determines their Arrhenius exponents for uniform marginals and a unique optimal permutation. Its review record identifies the arbitrary nonuniform and degenerate multilevel cases as open in that treatment. The new conclusion here is a full rate and quotient-prefactor formula in that generality, including repeated rates, and the limiting powers of the Jacobian. Cameron's energy-landscape work provides a related spectral hierarchy via minimum spanning trees. [Cominetti–San Martín, Theorem 5.8](https://www.ceremade.dauphine.fr/~carlier/Cominetti-SanMartin.pdf#page=15) · [Eriksson, Theorems 2.1, 3.1, 4.1](https://airr.science/papers/ARR-2026-15YWB6H0GB91CR4Z/) · [Cameron](https://aimspress.com/article/doi/10.3934/nhm.2014.9.383)

The proof is written mathematics, pending independent specialist and Lean kernel review. The theorem concerns all finite matrices of real costs and positive marginals. It has no claim about continuous supports or nonlinear Sinkhorn trajectories.