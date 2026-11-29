# Joint limits and sharp local oscillation of rooted graphon densities

Let \(I=[0,1]\) with Lebesgue probability measure. The cut norm of a bounded real kernel is
\[
\|D\|_\square=\sup_{A,B\subseteq I}\left|\int_{A\times B}D\right|,
\]
with measurable sets in the supremum. All convergence and norms below use the given coordinates on \(I\).

## A conditional joint limit for decorated patterns

Let \(K\) be a compact metric space. Let \(U_n:I^2\to K\) be symmetric Borel maps and let \(\nu_{s,t}=\nu_{t,s}\) be a measurable probability kernel on \(K\). For each continuous \(h:K\to[-1,1]\), write \(M_h(s,t)=\int_K h\,d\nu_{s,t}\). Assume
\[
\|h\circ U_n-M_h\|_\square\longrightarrow0
\quad\text{for every such }h.
\]

Fix finitely many simple rooted patterns \(F_j=(V_j,E_j,R)\), with a common finite root set \(R\) and possibly different unrooted vertices. Give each edge \(e\in E_j\) a continuous decoration \(h_{j,e}:K\to[-1,1]\). Write
\[
 T_{j,n}(x_R)=\int_{I^{V_j\setminus R}}\prod_{e=uv\in E_j}h_{j,e}(U_n(x_u,x_v))\,dx_{V_j\setminus R}.
\]
Let \(A_j\) consist of the edges of \(F_j\) with both endpoints in \(R\). Define \(Q_j(x_R)\) by integrating only the factors for \(E_j\setminus A_j\) with each decorated input kernel replaced by \(M_{h_{j,e}}\).

Conditional on \(x_R\), independently sample one \(Z_{uv}\) of law \(\nu_{x_u,x_v}\) for each unordered pair of roots. Use the same \(Z_{uv}\) in every pattern that uses that pair, and put
\[
Y_j=Q_j(x_R)\prod_{uv\in A_j} h_{j,uv}(Z_{uv}).
\]
For every bounded measurable \(\psi:I^R\to\mathbb R\) and continuous \(\Phi:[-1,1]^k\to\mathbb R\), where \(k\) is the number of patterns,
\[
\lim_{n\to\infty}\int_{I^R}\psi(x_R)\Phi(T_{1,n},\ldots,T_{k,n})(x_R)\,dx_R
=\int_{I^R}\psi(x_R)\,\mathbb E[\Phi(Y_1,\ldots,Y_k)\mid x_R]\,dx_R .
\tag{1}
\]
The conditional expectation is an integral under a finite product of probability kernels, hence is measurable. If \(R\) is empty all products in the roots are empty and (1) is ordinary joint convergence of the scalar densities.

### Proof

For simple patterns with one real kernel per edge, all bounded in modulus by one, changing kernels from \(L_e\) to \(L'_e\) changes the rooted function by at most
\[
4\sum_e\|L_e-L'_e\|_\square
\tag{2}
\]
in rectangular cut norm on \(I^R\). If there are no root–root edges, the same estimate holds in \(L^1\). To prove it, telescope over edges and integrate the corresponding term against a root test. For the changed edge, freeze every coordinate except its endpoints. Simplicity makes all the other factors functions of at most one endpoint. A box indicator on the root coordinates splits into endpoint factors and a scalar. With no root–root edge, any bounded root test depends on at most one of the two unfrozen coordinates and enters the corresponding endpoint factor. For real one-variable tests \(a,b\) bounded by one, the bound
\[
\left|\int D(s,t)a(s)b(t)\,ds\,dt\right|\le 4\|D\|_\square
\]
follows from positive and negative parts and the layer-cake formula. Fubini gives (2), and testing against the sign of the rooted difference gives the claimed \(L^1\) estimate.

Factor \(T_{j,n}=Q_{j,n}P_{j,n}\) by pulling its root–root factors outside the integral. Estimate (2) gives \(Q_{j,n}\to Q_j\) in \(L^1\). All factors are bounded by one. It suffices to prove (1) for the monomial \(\Phi(t)=\prod_j t_j^{a_j}\), where \(a_j\) are nonnegative integers, since polynomials approximate continuous functions uniformly on the cube. For this monomial the error from replacing all \(Q_{j,n}\) by \(Q_j\) is bounded by
\[
\|\psi\|_\infty\sum_j a_j\|Q_{j,n}-Q_j\|_1.
\]

For each root pair \(e\) used by a pattern, put \(g_e=\prod_{j:e\in A_j}h_{j,e}^{a_j}\). This is again continuous and bounded by one. The remaining integrand factor \(\prod_j P_{j,n}^{a_j}\) is exactly \(\prod_e(g_e\circ U_n)(x_e)\). Since there is now only one factor for each unordered pair, (2) implies convergence in rooted rectangular cut norm to \(\prod_e M_{g_e}(x_e)\). Any uniformly bounded sequence that converges in rectangular cut norm converges against each fixed \(L^1\) test: approximate that test in \(L^1\) by finite linear combinations of box indicators, using the generating rectangle algebra on the finite product probability space. Apply this to \(\psi\prod_jQ_j^{a_j}\). Conditional independence shows \(\prod_e M_{g_e}(x_e)\) is exactly the expected product of the decorated root factors. This proves (1).

For ordinary \(\{0,1\}\)-valued \(U_n\) with \(\|U_n-W\|_\square\to0\), every test decoration is affine on the two-point set. The hypothesis holds with \(\nu_{s,t}=\operatorname{Bernoulli}(W(s,t))\). This applies simultaneously to ordinary and induced densities. For example, for two ordinary patterns with root edge sets \(A_1,A_2\), put \(W_e=W(x_e)\). Their conditional covariance in (1) is
\[
Q_1Q_2\left(\prod_{e\in A_1\cup A_2}W_e-
              \left(\prod_{e\in A_1}W_e\right)\left(\prod_{e\in A_2}W_e\right)\right).
\]
This gives zero conditional covariance for disjoint root edge sets and specifies the correlation from edge sharing. For a finite set of colors, it suffices to assume cut convergence of all color indicator kernels to the corresponding color probabilities.

## Sharp local \(L^p\) oscillation

For a single ordinary rooted pattern \(F\), let \(T(U)\) be its rooted density, \(P_U=\prod_{e\in A}U(x_e)\) its product over root–root edges, and \(Q_U\) its density with those edges deleted. Fix \(1\le p<\infty\) and a symmetric \(W:I^2\to[-1,1]\). Write \(P=P_W\), \(Q=Q_W\). The exact oscillation among signed kernels is
\[
\boxed{\ 
\lim_{\delta\downarrow0}\ \sup_{\substack{U:I^2\to[-1,1]\text{ symmetric}\\\|U-W\|_\square\le\delta}}
     \|T(U)-T(W)\|_p^p
=\int_{I^R}|Q|^p\left(\frac{1-P}{2}|1+P|^p+\frac{1+P}{2}|1-P|^p\right).
\ }
\tag{3}
\]
Every \(\{-1,1\}\)-valued cut approximation to \(W\) attains the right-hand side as an actual limit. In particular the answer for \(p=2\) is \(\int |Q|^2(1-P^2)\).

For graphons valued in \([0,1]\), with the supremum over that interval, the right-hand side instead is
\[
\int_{I^R}Q^p\big((1-P)P^p+P(1-P)^p\big).
\tag{4}
\]
Every \(\{0,1\}\)-valued cut approximation attains this value. Formula (4) also holds for induced rooted densities, with \(P_U\) the product of required \(U\) or \(1-U\) factors on all root pairs and \(Q_U\) the integral of the remaining factors. For \(p=2\), (4) equals \(\int Q^2P(1-P)\).

### Proof

Take any \(U_n\) cut-convergent to \(W\). By (2), \(Q_{U_n}\to Q\) in \(L^1\). By the box approximation argument, \(P_{U_n}\to P\) weak-star in \(L^\infty(I^R)\). To estimate the \(p\)-th power of the defect, one can replace \(Q_{U_n}\) by \(Q\), with an error at most \(p\,2^{p-1}\|Q_{U_n}-Q\|_1\). This follows from the Lipschitz bound for \(z\mapsto |z|^p\) on \([-2,2]\).

For \(s\in[-1,1]\), convexity gives
\[
|s-P|^p\le \frac{1-s}{2}|1+P|^p+\frac{1+s}{2}|1-P|^p.
\]
Equality holds at the two endpoints. Integrate with \(s=P_{U_n}\) against \(|Q|^p\), then use weak-star convergence for the affine expression in \(s\). This proves the limsup bound for all sequences and gives equality if \(U_n\) takes values in \(\{-1,1\}\). For \([0,1]\) use the chord with endpoints zero and one, giving (4). Products over no root edges are identically one and both formulas give zero in this case. The induced argument preserves bounds under \(U\mapsto 1-U\) and leaves no decorated root–root factors in \(Q_U\).

Here is a fixed-coordinate binary approximation. For a \([0,1]\)-valued \(W\), take its conditional expectations \(W_N\) on square grids from \(N=2^k\) equally sized dyadic intervals. They converge to \(W\) in \(L^1\). Write \(w_{ij}\) for the cell values. Round off-diagonal cells by independent Bernoulli variables \(B_{ij}\) of mean \(w_{ij}\) for \(i<j\); impose \(B_{ji}=B_{ij}\), and put \(B_{ii}=0\). For subsets \(S,T\) of the \(N\) indices, the normalized centered off-diagonal sum over \(S\times T\) is a sum of independent terms with multipliers in \(\{0,1,2\}\), divided by \(N^2\). Hoeffding bounds the probability of an absolute value exceeding \(3/\sqrt N\) by \(2e^{-9N}\) since the sum of squared unnormalized range lengths is at most \(2N^2\). A union bound over the \(4^N\) pairs makes the total less than one. For measurable rectangles, the normalized sum uses fractional proportions of the \(N\) intervals. The maximum of the absolute bilinear sum on the two cubes is attained at vertices, so the same bound covers all measurable rectangles. Diagonal cells cost at most \(1/N\) in cut norm. Thus a deterministic outcome \(B_N\) exists at each level with \(\|B_N-W\|_\square\to0\). Affine rescaling gives \(\{-1,1\}\)-valued approximations for signed \(W\).

The supremum in each small ball is bounded and decreases as its radius decreases. The sequential limsup bound bounds its limit from above by choosing approximate maximizers at radii tending to zero. A cut-convergent binary sequence attains the claimed value in the limit and gives the lower bound in every positive-radius ball. This proves the equalities.

## References

The probability-valued kernel and decorated edge sampling are from Lovász and Szegedy's decorated graph limit theory. The proof above gives the conditional limit for rooted observables under the stated moment-cut convergence assumption. [Limits of compact decorated graphs, §§2.4–2.5](https://arxiv.org/abs/1010.5155)

The counting argument uses signed edgewise cut estimates. An unrooted edgewise counting lemma and the ordinary conditional independent-edge sampling construction appear in Garbe, Hladký, Šileikis and Skerman. [From flip processes to dynamical systems on graphons, Lemma 3.7 and §3.2.5](https://arxiv.org/abs/2201.12272)

Random-free approximation in cut distance is classical. The dyadic-grid argument above proves the fixed-coordinate form used in (3)–(4). [Janson, Graphons, cut norm and distance, couplings and rearrangements, Lemma 10.5](https://nyjm.albany.edu/m/2013/4p.pdf)

