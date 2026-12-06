# Exact low-temperature spectral exponents for finite entropic transport

Let \(a\in\mathbb Q_{>0}^{m}\) and \(b\in\mathbb Q_{>0}^{n}\) be probability vectors and let \(C\in\mathbb Q^{m\times n}\) be a finite cost matrix. Write \(P_\epsilon\) for the unique minimizer of
\[
 \langle C,P\rangle+\epsilon\sum_{ij}P_{ij}(\log P_{ij}-1)
 \quad\text{subject to}\quad P\ge0,\quad P\mathbf1=a,\quad P^T\mathbf1=b.
\]
Set \(S_\epsilon=D_a^{-1/2}P_\epsilon D_b^{-1/2}\), with singular values \(1=\sigma_1\ge\cdots\ge\sigma_q\), where \(q=\min(m,n)\).

**Theorem.** There is an exact polynomial-bit-time algorithm producing the \(q-1\) rational numbers
\[
 h_i=-\lim_{\epsilon\downarrow0}\epsilon\log(1-\sigma_i^2),
 \qquad 2\le i\le q.
\]
It also produces nonnegative rational edge rates \(R_{ij}\). Take a minimum spanning tree of the complete bipartite row–column graph with edge costs \(R_{ij}\). Order its edge costs **largest first**. Its first \(q-1\) entries are \(h_2,\ldots,h_q\), including zeros and repeated values. More precisely, \(P_{\epsilon,ij}=\Theta(e^{-R_{ij}/\epsilon})\) and \(1-\sigma_i^2=\Theta(e^{-h_i/\epsilon})\), with comparison constants independent of sufficiently small \(\epsilon\). With rational input these rescaled quantities each have a strictly positive real algebraic limit.

There is no generic-position hypothesis on the costs, the optimal face or the spectrum. The bit-time claim concerns the exponents. Section 6 gives additional information about prefactors and the limiting slow subspaces.

## 1. An optimal plan gives the starting graph

Compute any rational primal and dual optimum of ordinary transport. Call the plan \(p\), the dual potentials \(f_i,g_j\), and the nonnegative slacks \(s_{ij}=C_{ij}-f_i-g_j\). The slacks vanish wherever \(p_{ij}>0\). Form the undirected support graph with its row and column vertices. Every component \(A\) has at least one row and one column, and
\[
 \sum_{i\in A}a_i=\sum_{j\in A}b_j .
\]
Write \(A(i)\) for the component containing row \(i\), and \(B(j)\) for the component containing column \(j\). Between different components put a directed arc \(A(i)\to B(j)\) of cost \(s_{ij}\) for every cell. Keeping just the smallest cost among parallel arcs suffices to compute the shifts below. The graph is strongly connected if it has more than one vertex.

Find shifts \(\phi_A\) for which the arc costs
\[
 R_{ij}=s_{ij}+\phi_{A(i)}-\phi_{B(j)}
 \tag{1}
\]
are *minimum-balanced*: for each proper nonempty set of components, the minimum cost leaving the set equals the minimum entering it. Apply (1) to every cell, including internal cells. With just one component use shift zero. The next section constructs the shifts. The proof that they give the rates of the actual transport entries is in Section 3.

## 2. Exact minimum balancing

On the current loopless quotient graph, let \(\mu\) be the minimum mean cost of a directed cycle. Subtract \(\mu\) from each arc temporarily, attach a zero-cost source to all vertices and compute shortest-path distances \(d_u\). No negative cycle exists. Replace each **original** current weight \(w_{uv}\) by \(w_{uv}+d_u-d_v\); these weights are at least \(\mu\). Find the strongly connected components of the arcs at equality and contract them. Add \(d_u\) to the accumulated shift on every original vertex represented by \(u\). Drop loops on the quotient and keep the cheapest parallel arcs. Stop at a single vertex. This is the classical minimum-balance construction; the following details establish the properties needed here. [Young, Tarjan and Orlin](https://arxiv.org/abs/cs/0205041)

The minimum cycle mean is attained by a simple cycle. Every edge of a minimizing cycle is tight after reweighting, since potentials telescope around it. At least two vertices merge in each round. A cycle of tight arcs between distinct contracted components would lift, by tight paths inside each component, to a closed tight walk and join those components already in this round. Thus the next minimum cycle mean, if there is another round, is strictly larger. Internal edges that disappear during a contraction retain their weights, since all later shifts are constant on their endpoints. In particular all final weights are nonnegative, because the initial costs are nonnegative. The same lower bound holds for the more expensive parallel arcs that were dropped.

Fix a cut of the initial component graph. At the first round where one merged component meets both sides, no crossing edge was internalized earlier. Some tight directed path crosses each way within the strong component being merged. Crossing edges have final weight at least this round's \(\mu\), and the two tight crossings retain weight exactly \(\mu\). This proves cut balance. For uniqueness, if two balanced weightings differ by vertex shifts, take the set on which their shift difference is maximal. Unless this set is the whole graph, every leaving edge strictly increases and every entering edge strictly decreases. The two cut equalities cannot then both hold. The balanced weights are unique within this potential class.

## 3. Why balanced weights are the entry rates

Let \(p^*\) be the unique minimizer of the entropy term on the unregularized optimal face. Compactness and comparison with \(p^*\) imply \(P_\epsilon\to p^*\): every accumulation point has optimal cost and entropy at most that of \(p^*\). Moreover \(p^*_{ij}>0\) wherever any optimal plan has a positive entry. Mixing toward such a plan at a missing entry would give entropy directional derivative \(-\infty\), and positive coordinates have finite derivative. In particular every edge of the chosen support has mass bounded away from zero for sufficiently small \(\epsilon\). The same derivative argument with the feasible product \(ab^T\) gives strict positivity of \(P_\epsilon\) for each \(\epsilon>0\).

The first-order equations say that \(C_{ij}+\epsilon\log P_{\epsilon,ij}\) is a sum of row and column potentials, since it annihilates every variation with zero margins. Formula (1) differs from \(C\) by row and column terms. Consequently there are real numbers \(X_v\) on the bipartite vertices, depending on \(\epsilon\), such that
\[
 \log P_{\epsilon,ij}+R_{ij}/\epsilon=X_i-X_j
\]
with \(i\) the row and \(j\) the column. On every chosen support edge \(R_{ij}=0\), and the difference on the right is bounded in absolute value. Choose one representative per component and denote its potential by \(H_A\). Paths of support edges show that each vertex potential differs from its own \(H_A\) by a uniformly bounded amount. Thus for constants \(0<l\le u<\infty\), independent of small \(\epsilon\),
\[
 P_{\epsilon,ij}=k_{ij}e^{-R_{ij}/\epsilon}e^{H_{A(i)}-H_{B(j)}},
 \qquad l\le k_{ij}\le u.
 \tag{2}
\]

Order the \(H_A\). Across any consecutive gap of size \(g\), take the cut of components on the higher side. The total mass crossing out equals the total crossing in, by the fixed marginals and the component mass equality in Section 1. Let \(\rho\) be the common minimum crossing rate. One outgoing term in (2) is at least \(l e^{g-\rho/\epsilon}\). The sum entering is at most \(mn\,u e^{-g-\rho/\epsilon}\). Hence \(e^{2g}\le mn\,u/l\). All component differences are uniformly bounded by summing finitely many such gaps. This proves the entry estimates, including at cells with rate zero. It also proves independence from the initial optimal primal and dual solutions: (1) gives the actual limit \(-\lim\epsilon\log P_{\epsilon,ij}\) cell by cell.

## 4. The tree gives the full spectrum

Give the bipartite graph vertex masses \(D=\operatorname{diag}(a,b)\) and edge conductances \(P_{\epsilon,ij}\). Its normalized Laplacian is
\[
 \mathcal L_\epsilon=
 \begin{pmatrix}I&-S_\epsilon\\-S_\epsilon^T&I\end{pmatrix}.
\]
Its spectrum consists of \(1\pm\sigma_i\) and \(|m-n|\) further ones. The graph is connected; the first eigenvalue is a simple zero. Write its eigenvalues in increasing order as \(\lambda_1,\ldots,\lambda_N\), \(N=m+n\). For \(2\le i\le q\), \(\lambda_i=1-\sigma_i\), and \(1-\sigma_i^2=(1+\sigma_i)\lambda_i\) with multiplier in \([1,2]\).

Fix a minimum spanning tree \(T\) for the *rates*. Give each tree edge model conductance \(w_e=e^{-R_e/\epsilon}\). For an edge \(e=uv\), all tree-path edges joining \(u\) to \(v\) have rate at most \(R_e\), by the exchange property of a minimum spanning tree. Thus their model conductances are at least \(w_e\). For any vertex function \(F\), Cauchy–Schwarz on its telescoping signed drops gives
\[
 e^{-R_e/\epsilon}(F_u-F_v)^2
 \le (N-1)\sum_{t\in T[u,v]}w_t(\Delta_t F)^2 .
\]
Summing this inequality and using Section 3 bounds the full Dirichlet form above by a fixed multiple of the model tree form. Retaining just the tree edges gives the reverse bound by another fixed multiple.

On the subspace \(\sum_vD_{vv}F_v=0\), the map \(F\mapsto(\Delta_t F)_{t\in T}\) is an isomorphism. Its kernel on all functions consists of constants and both spaces here have dimension \(N-1\). Its Euclidean output norm and the input norm \((\sum D_{vv}F_v^2)^{1/2}\) are equivalent by constants depending only on the fixed tree and masses. In these coordinates the tree energy is diagonal with entries \(w_t\). The min–max principle therefore bounds each \(\lambda_i\), \(i=2,\ldots,N\), above and below by fixed multiples of the \((i-1)\)-st **smallest** tree conductance. This is the \((i-1)\)-st **largest** tree rate. The proof treats ties as repeated eigenvalues at the level of exponents and never subtracts competing exponential terms.

Equivalently, as edges are added in increasing order of rates, each joining of two previously disconnected components contributes that edge's rate once. In particular the number of strictly positive exponents is the number of connected components of the full optimal support minus one. Indeed \(R_{ij}=0\) exactly on that support by (2) and convergence to \(p^*\); every such component contains at least one vertex of each colour, so their number is at most \(q\).

## 5. Bit complexity

Ordinary transport and its dual are rational linear programs of polynomial description length and admit polynomial-bit optimal solutions in polynomial bit time. Alternatively, the accompanying algorithm starts at the northwest-corner feasible plan and uses minimum-mean negative cycle cancellation in the residual network; this is the Goldberg–Tarjan minimum-cost-flow algorithm. A forward cell arc has cost \(C_{ij}\), and a reverse arc is available at cost \(-C_{ij}\) precisely for positive mass. One can put capacity 2 on the forward cells since all feasible cell masses are at most 1. A push along a simple improving cycle is limited by the smallest reverse capacity. With no negative cycle, shortest-path potentials give nonnegative reduced costs and equality at positive cells. These certify optimality. All flows stay on the common denominator grid of the marginals. The minimum-mean cancellation bound gives polynomially many iterations, including in the presence of ties. [Goldberg and Tarjan](https://dspace.mit.edu/entities/publication/a53c4cbf-e72b-41a3-8445-10707c36369b)

For an elementary polynomial subroutine for the cycle mean, compute, for every start \(v\) and length \(1\le k\le n'\), the least cost of a length-\(k\) walk back to \(v\), where \(n'\) is the current graph order. The usual length recurrence takes polynomially many additions and comparisons. Minimize cost divided by length over finite entries. Any closed walk decomposes into simple cycles and a minimizing simple cycle has length at most \(n'\). Super-source shortest paths, strong components and Kruskal's tree algorithm also take polynomially many operations.

For the bit bound in the contraction algorithm, clear initial cost denominators together; their product already has bit length at most the sum of their input bit lengths. Initial residual-network shortest paths have at most \(N-1\) edges in a simple representative. In each contraction round a single new denominator factor of at most \(N\) suffices, the length of a cycle attaining the current mean. Distances have simple representatives after subtracting the mean. If absolute arc weights are bounded by \(B\), reweighting increases this bound by at most a factor \(1+4N\). There are fewer than \(N\) rounds. The logarithms of the common denominator and the magnitude bound thus grow by \(O(N\log N)\) beyond the initial bit sizes. Accumulated potentials have polynomial bit length as well. This proves the stated binary-input complexity without approximating \(P_\epsilon\) or resolving small differences of singular values.

## 6. What can also be recovered

**Prefactors.** Take a positive integer \(L\) clearing denominators of all costs and rates and put \(t=\exp(-1/(L\epsilon))\). Positive KKT scalings \(P_{ij}=x_i y_j t^{LC_{ij}}\), together with the marginal equations, describe the graph of the unique plan by polynomial equalities and inequalities over the rationals for \(0<t<1\), after clearing negative powers. Eliminating the scalings makes each entry semialgebraic. The ordered singular gaps are semialgebraic too, by the characteristic polynomial, ordering with multiplicity, and the positive algebraic mass square roots. Each rescaled entry \(P_{ij}/t^{LR_{ij}}\) and rescaled gap \((1-\sigma_i^2)/t^{Lh_i}\) is bounded above and bounded away from zero. A bounded one-variable semialgebraic function has a one-sided limit by semialgebraic monotonicity. The limit is definable over the real algebraic numbers and so is itself real algebraic, by quantifier elimination for real closed fields. This gives exact computability of the prefactors, with no polynomial-time bound asserted for them.

**Slow subspaces.** Take \(s>0\) different from every edge rate. The eigenspace spanned by the modes of \(\mathcal L_\epsilon\) below \(e^{-s/\epsilon}\), including the stationary mode, converges in function coordinates \(F=D^{-1/2}v\) to the functions constant on each component of \(\{ij:R_{ij}<s\}\). The eigenvalue count in Section 4 gives the dimension of this space for all small \(\epsilon\): deleting the tree edges above \(s\) produces exactly these components. A unit vector in the slow spectral subspace has energy at most \(e^{-s/\epsilon}\). On any edge below \(s\), (2) then forces its squared drop to approach zero uniformly. Compactness of the unit sphere and equality of the dimensions give subspace convergence. This identifies the entire cluster subspace without choosing a basis in a repeated spectral band.

**The operator at a repeated positive rate.** For \(h>0\) equal to an edge rate, contract all edges with \(R_e<h\). Give each resulting vertex the sum of its original masses, and each pair of distinct resulting vertices a conductance equal to the sum of \(\lim_{\epsilon\downarrow0}e^{h/\epsilon}P_{\epsilon,e}\) over joining edges of rate \(h\). Denote the corresponding mass-normalized Laplacian by \(L_h\). Its positive eigenvalues, with multiplicity, are the prefactors of the bipartite Laplacian eigenvalues at rate \(h\). The prefactors for the singular gaps \(1-\sigma_i^2\) at that rate are **twice** those positive eigenvalues.

To see this, let \(V_h\) be the functions constant on the contracted components and let \(d_h=\dim V_h\). On this fixed space the rescaled energy \(e^{h/\epsilon}\mathcal E_\epsilon\) converges to the quotient energy. Smaller-rate edges vanish identically on these functions, and larger-rate edges vanish in the limit. Thus the first \(d_h\) rescaled eigenvalues are bounded by the min–max principle. Along any sequence tending to zero take a subsequence on which these eigenvalues and their mass-orthonormal eigenvectors converge. Bounded energy forces the limits of those eigenvectors into \(V_h\). In the eigenvalue equation test against a fixed vector of \(V_h\). On edges below \(h\) its drop is zero, and on all other edges the rescaled coefficients converge, so the limiting equation is exactly the quotient eigenvalue equation. The \(d_h\) orthonormal limits fill \(V_h\), identifying the whole ordered limiting list. By the tree comparison the remaining rescaled eigenvalues diverge. For every positive-rate singular gap we have \(\sigma_i\to1\), giving the factor 2. This argument allows several modes at the same rate to have different prefactors.

**Which exponent lists occur?** Every finite nonincreasing list of nonnegative rationals occurs. Given \(q-1\) prescribed numbers \(h_i\), use a \(q\times q\) matrix with uniform marginals and diagonal cost zero. Choose index 1 as a centre, put \(C_{1i}=C_{i1}=h_i\) on the spokes \(i=2,\ldots,q\), and set all remaining off-diagonal entries to a common rational greater than every prescribed value. The diagonal plan is optimal and symmetry balances all cuts already, so \(R=C\). Contract its zero diagonal edges for Kruskal's algorithm. The spokes form a cheapest tree on the \(q\) resulting vertices, and give precisely the specified rates, including zero spokes. The empty list is realized in dimension one.

## 7. An asymmetric test with a repeated exponent

Use uniform marginals on three rows and columns and take
\[
 C=\begin{pmatrix}0&0&2\\6&0&1\\4&5&0\end{pmatrix}.
\]
The diagonal is optimal and the zero dual potentials are optimal. Its slack at \((1,2)\) is zero even though this entry decays exponentially. Minimum balancing assigns rate \(5/3\) to the forward three-cycle and \(13/3\) to its reverse, leaving the diagonal at zero. Indeed the forward cycle mean is \(5/3\), all three two-cycles have mean 3, and the reverse cycle has mean \(13/3\). The forward cycle alone connects all three diagonal blocks. Thus \(h_2=h_3=5/3\).

There is an independent calculation. Shifting row and column potentials produces the circulant cost matrix with exactly these rates and leaves the optimizer unchanged. Set \(x=e^{-5/(3\epsilon)}, y=e^{-13/(3\epsilon)}\). The normalized optimizer has circulant rows formed by \(1,x,y\), divided by \(1+x+y\). Its Fourier modes give both nontrivial gaps exactly as
\[
 1-\sigma_i^2=\frac{3(x+y+xy)}{(1+x+y)^2},\qquad i=2,3 .
\]
Both prefactors are 3. For a distinct-band comparison the uniform instance with rows \((0,0,9),(4,0,1),(8,7,0)\) first merges blocks 1 and 2 at mean 2; the next merge occurs at \(7/2\). The spectrum in the requested order is \((7/2,2)\).

Ties need not propagate to the prefactors. For uniform marginals on three sites, take the symmetric matrix with diagonal zero, \(C_{12}=C_{21}=C_{23}=C_{32}=1\) and \(C_{13}=C_{31}=3\). The balanced costs are already \(C\). Symmetry and uniqueness give a scaling \(P_{ij}=z_i z_j e^{-C_{ij}/\epsilon}\), and \(z_i^2=P_{ii}\to 1/3\). At rate 1 the three diagonal blocks each have mass \(2/3\), and the two nearest-neighbour conductances between blocks are each asymptotic to \((2/3)e^{-1/\epsilon}\) after summing both orientations. The quotient operator is the ordinary three-vertex path Laplacian, with eigenvalues \(0,1,3\). Both exponents are 1, while the ordered singular gaps have respective leading coefficients 2 and 6.

The entry asymptotics are related to the classical exponential-penalty trajectory of linear programming and to diagonal scaling limits for assignment. Minimum balancing and spanning-tree descriptions of low-temperature graph modes also have prior histories. The proof here composes them for arbitrary positive rational rectangular marginals and derives the bit bound and tied-band statement directly. [Cominetti and San Martín](https://www.ceremade.dauphine.fr/~carlier/Cominetti-SanMartin.pdf) · [Sharify, Gaubert and Grigori](https://arxiv.org/abs/1104.3830) · [Young, Tarjan and Orlin](https://arxiv.org/abs/cs/0205041) · [Cameron](https://arxiv.org/abs/1402.2869)
