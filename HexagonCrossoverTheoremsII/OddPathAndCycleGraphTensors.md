# Graph-tensor ranks for complements of balanced branches and almost-complete cycle deletions

For every field the exponent of the graph tensor of the complement of an odd path on \(2m+1\) vertices is
\[
 m^2+m-1+\frac{(m-1)^2}{4m^2}\qquad(m\ge2).
\]
The same exponent holds when the two length-\(m\) branches from the middle vertex are replaced by arbitrary rooted connected graphs on \(m\) vertices. A weighted extension allows a further deletion of up to \(m/(2m-1)\) along the edge joining the two outer path endpoints. We also improve Tomar's metric-only upper endpoint for complements of odd cycles by an explicit \(1/[4{,}000{,}000(2m+1)^2]\), using Ptolemy. The exact rank results use Zhou's complete-graph upper bound and the exact rectangular matrix-multiplication exponent over every field. The Ptolemy improvement uses Strassen's spectral representation, Ptolemy for the spectral wire pseudometrics, and Zhou's quadratic mass bound. [Tomar, Section 8 and Conjecture 10.3](https://hexagonmath.org/pdf/2612.00226v2) · [Wang–Cao–Li–Gao, Proposition 3](https://arxiv.org/html/2611.37796v1#S2.SS3) · [Zhou, Theorem 4.10](https://arxiv.org/html/2610.34273v3) · [Exact rectangular exponents, formalization summary](https://github.com/openai/math/blob/main/lean/docs/107.md)

## 1. Routing into complete graphs with vertex masses

A graph tensor with nonnegative widths \(w_{uv}\) has one wire of dimension \(2^{\lfloor t w_{uv}\rfloor}\) on each pair \(\{u,v\}\), with local factors grouped by vertices. Write \(\Gamma_F(w)\) for the limit of \(t^{-1}\) times the base-two log rank. For rational widths this follows by submultiplicativity and the standard tensor-power limit. Rational approximation gives the general case because adding one bit to one wire raises log rank by at most one, and decreasing a wire dimension is a restriction. The usual graph tensor with integer wire dimension \(q\ge2\) on every present edge has asymptotic rank \(q^{\Gamma_F(w)}\) for its zero-one width vector \(w\), by sandwiching \(q^t\) between two consecutive powers of two.

Suppose demands \(w_{uv}\) can be carried as fractional path flows with capacities \(b_ub_v\), where \(b_u\) are nonnegative real vertex masses. The exponent is at most \((\sum_u b_u)^2/4\). To see the restriction, allocate \(\lfloor t f\rfloor\) binary wires to a path of flow \(f\) on each of its edges. The allocations fit because their sums are at most the floors of the scaled capacities. At interior vertices pair basis vectors with the Kronecker delta, producing a wire between the endpoints, and contract unused wires against fixed basis covectors. There are finitely many paths, so rounding costs \(O(1)\) bits. For the capacity tensor, a vector of integer masses comes from a complete graph by grouping \(b_u\) vertices into party \(u\) and removing local internal wires. Zhou's complete-graph bound gives the stated exponent. Scaling and approximating give the same bound for real masses. [Zhou, Theorem 4.10 and Lemma 5.4](https://arxiv.org/html/2610.34273v3)

For the lower bound, group the vertices into three nonempty blocks and remove their internal wires. The result is the rectangular matrix-multiplication tensor with widths \(x,y,z>0\) equal to the three crossing-weight sums. For masses \(t_1,t_2,t_3>0\) such that \(x=t_1t_2,y=t_1t_3,z=t_2t_3\), its exponent is \((t_1+t_2+t_3)^2/4\) if the masses satisfy the strict triangle inequalities. Indeed the first case of the rectangular exponent formula gives \((xy+xz+yz)^2/(4xyz)\); the reciprocal-width condition is the strict triangle inequality on the masses. Thus if a routing into product capacities exists, the crossing-weight sums equal the crossing-capacity sums, and the three block masses satisfy the triangle inequalities, the upper and lower bounds agree. [Vassilevska Williams, Theorem 1](https://people.csail.mit.edu/virgi/rectangularmultopt.pdf) · [Exact rectangular exponents, formalization summary](https://github.com/openai/math/blob/main/lean/docs/107.md)

## 2. Exact formula for balanced weighted deletions

Partition the vertices into \(A,B,\{z\}\). Give each vertex \(u\ne z\) a positive mass \(b_u\), with total \(M>0\) on each shore. Fix \(0<\lambda<2M\). All cross-shore widths are \(b_ub_v\). Within each shore \(U\in\{A,B\}\), set
\[
 w_{uv}=b_ub_v-h_{uv},\qquad 0\le h_{uv}\le b_ub_v.
\]
Write \(d_u=w_{zu}\ge0\), and assume \(\sum_{u\in U}d_u=\lambda M\) on each shore. If for every \(S\subseteq U\) on either shore one has
\[
 \left|\sum_{u\in S}(d_u-\lambda b_u)\right|
       \le \sum_{u\in S,v\in U\setminus S}h_{uv},
 \tag{1}
\]
then
\[
 \Gamma_F(w)=M^2+M\lambda+\frac{\lambda^2}{4}.
 \tag{2}
\]

Give \(z\) mass \(\lambda\). Route direct every demand between \(A\) and \(B\), every within-shore demand, and \(\min(d_u,\lambda b_u)\) on \(zu\). This leaves within-shore capacity \(h_{uv}\), and the signed excess demand at \(u\) on the \(z\)-edges is \(d_u-\lambda b_u\). The sum of these excesses is zero on each shore. Add a source and sink to the capacitated graph of the shore to connect to the vertices with surplus and deficit, respectively, including their available amounts as capacities. Condition (1) is exactly the source-saturation condition from max-flow/min-cut. One can use opposite directed copies of the internal edges and cancel any flow that travels in both directions before passing to the undirected capacities. Discard circulations and decompose the flow into source-to-sink paths. Prepending the corresponding unused edge from \(z\) gives paths to fulfill the residual demands. This routes all widths into the product capacities. The three crossing totals are \(M^2,\lambda M,\lambda M\), and \(M,M,\lambda\) satisfy the triangle inequalities. Equation (2) follows by the routing and grouping bounds.

Condition (1) also exactly characterizes routing into these chosen capacities. Indeed, take the cut with only \(S\) on one side and sum the demands crossing it. Its cross-shore demand equals its cross-shore capacity, its within-shore slack is the sum of \(h_{uv}\) in (1), and its remaining demand minus capacity is \(\sum_{u\in S}(d_u-\lambda b_u)\). Taking the complementary subset of the same shore gives the other sign.

### Unweighted rooted branches

Let \(H\) be formed from a vertex \(z\) and \(2j\) disjoint connected graphs, each on \(\ell\ge2\) vertices, by joining \(z\) to one marked root in each connected graph. Let \(w\) be the edge indicator of the complement of \(H\). Put \(j\) branches on each shore, \(m=j\ell\), and take \(b_u=1\) for \(u\ne z\) and \(\lambda=(\ell-1)/\ell\). The missing root edge has capacity \((\ell-1)/\ell\), while each other \(z\)-edge in its branch leaves a residual demand \(1/\ell\). Send all residuals via the missing root edge and onward along a rooted spanning tree of the deleted branch. Each internal tree edge carries at most \((\ell-1)/\ell\) on capacity one. Thus the above routing exists and
\[
 \Gamma_F(w)=m^2+m-j+\frac{(\ell-1)^2}{4\ell^2}.
\]
The cut between one shore and the rest has weight \(m^2+m-j\). Since all cut weights are integers and bounded above by the exponent, this is maximum cut and the excess is exactly \((\ell-1)^2/(4\ell^2)\). Taking \(j=1\), \(\ell=m\), and both branches to be endpoint-rooted paths proves the odd-path case. The branching and cross-cut statements do not depend on the chosen spanning trees.

## 3. Closing an odd path by a partial deletion

For \(m\ge2\), start from the zero-one widths of the complement of a path on \(2m+1\) vertices. Index its middle vertex by \(z\) and the vertices on its two sides by \(a_1,\ldots,a_m\) and \(b_1,\ldots,b_m\), in order away from \(z\). Reduce the width of \(a_m b_m\) from \(1\) to \(1-\delta\), with
\[
 0\le\delta\le\frac{m}{2m-1}.
\]
The exponent over every field is
\[
 m^2-\delta+(m-1)+\frac{(m-1)^2}{4(m^2-\delta)} .
 \tag{3}
\]

Put \(\varepsilon=\delta/m^2\), \(p=1-\varepsilon\), and \(q=(m-1)/m\). The desired product capacities are \(p\) off \(z\) and \(q\) at \(z\), obtained by assigning masses \(\sqrt p\) to the two shores and \(q/\sqrt p\) to \(z\). Route \(p\) directly on all width-one pairs off \(z\), and route the width \(1-\delta\) directly on \(a_mb_m\). The exceptional edge has spare capacity \(\delta-\varepsilon=(m^2-1)\varepsilon\). Route the \(\varepsilon\) residual of every other cross-shore pair along the missing paths to \(a_m,b_m\) and through this exceptional edge. Route the \(\varepsilon\) residual of every width-one internal pair along its missing path. At \(z\) route \(q\) directly on each present edge, and route the \(1/m\) residual through the deleted root edge of its shore and onward along the missing path. Each deleted root edge is saturated.

On either missing path, the edge between positions \(k,k+1\) has load
\[
 \frac{m-k}{m}+km\varepsilon+\bigl(k(m-k)-1\bigr)\varepsilon .
\]
The terms count the \(z\)-residuals, cross-shore residuals, and nonconsecutive internal residuals that use it. This load is at most \(p\) exactly when \(\delta\le m/(2m-k)\), which holds for \(1\le k<m\) by the hypothesis. All widths therefore route into the stated capacities. The crossing totals are \(m^2-\delta,m-1,m-1\), and the masses of the three blocks satisfy the triangle inequalities. The three-block bound gives (3).

## 4. An explicit Ptolemy saving for every odd cycle complement

Let \(n=2m+1\ge5\). For a Ptolemaic pseudometric \(d\) on \(\mathbb Z/n\), put
\[
 C(d)=4\max_{\lambda_i\ge0,\,\sum_i\lambda_i=1}\sum_{i<j}\lambda_i\lambda_jd(i,j),
 \qquad L=\frac{m(m+1)}2,\qquad U_m=\frac{n^2}{4}\left(1-\frac1L\right).
\]
Then
\[
 \sum_{ij\in E(\overline C_n)}d(i,j)
 \le\left(U_m-\frac1{4{,}000{,}000\,n^2}\right) C(d).
 \tag{4}
\]
In particular, each normalized spectral wire pseudometric obeys Ptolemy and \(C(d)\le1\). The exponent is the supremum of their edge sums, so (4) gives the same upper bound on \(\Gamma_F(\overline C_n)\). Tomar's Proposition 8.11(b) gives \(U_m\) as the exact endpoint if only triangle inequalities and the mass bound are used. For lengths already covered by the known exact graph-tensor formula, that formula is sharper than (4). [Tomar, Propositions 8.4 and 8.11, Theorem 8.12](https://hexagonmath.org/pdf/2612.00226v2) · [Wang–Cao–Li–Gao, Proposition 3](https://arxiv.org/html/2611.37796v1#S2.SS3)

Normalize the perimeter \(\sum_i s_i=1\), where \(s_i=d(i,i+1)\). If the perimeter is zero the whole metric is zero. Every distance is at most \(1/2\), using the shorter of the two paths by total side length. Let \(\ell(i,j)\) instead sum the side lengths on the arc from \(i\) to \(j\) having at most \(m\) edges. Then \(\ell\ge d\) and \(\sum_{i<j}\ell(i,j)=L\), because for each \(k=1,\ldots,m\) every side contributes to \(k\) chosen arcs of \(k\) edges. Write \(D=\sum_{i<j}d(i,j)\), \(\Delta=L-D\), and \(M=\max_i R_i(d)-\min_i R_i(d)\) with \(R_i(d)=\sum_j d(i,j)\).

We show that
\[
 \max_{i,j}\left|d(i,j)-\frac{\operatorname{dist}_{C_n}(i,j)}{n}\right|
 \le 2n M+9\Delta .
 \tag{5}
\]
For an arc of \(m\) vertices starting at \(i\), let \(\chi_i\) be its cut pseudometric. There are unique signed coefficients \(\alpha_i\) with
\[
 s_i=\alpha_{i+1}+\alpha_{i-m+1}.
\]
The homogeneous kernel is zero because stepping by \(m\) visits the entire odd cycle and alternates the sign. The equality \(\ell=\sum_i\alpha_i\chi_i\) follows by summing the edge equations along the chosen shorter arc. Each cut is crossed at most once by an arc of at most \(m\) edges, since its two cut edges are \(m\) positions apart. Put \(R_i=R_i(\ell)\) and \(r_i=R_i-\overline R\). Counting how many vertices lie across each cut gives
\[
 R_i=m\sum_j\alpha_j+\sum_{j=i-m+1}^{i}\alpha_j,\qquad
 \alpha_i-\alpha_{i-m}=R_i-R_{i-1}.
\]
Since \(i-2m=i+1\) modulo \(n\), it follows that \(\alpha_{i+1}+R_i+R_{i-m}\) is constant. Averaging and using \(\sum\alpha_i=1/2\) gives
\[
 s_i-\frac1n=-(r_i+2r_{i-m}+r_{i+1}).
 \tag{6}
\]
The centered row sums of \(d\) have absolute value at most \(M\). In (6), write \(r_i=(R_i(d)-\overline{R(d)})+(u_i-\bar u)\), where \(u_i=R_i(\ell)-R_i(d)\ge0\), \(\sum_i u_i=2\Delta\). On a chosen arc of \(k\le m\) edges, the centered \(d\)-row terms contribute at most \(4kM\le 2nM\). The coefficients of each \(u_i\) in the sum before centering are nonnegative, at most four, and total \(4k\). Thus the uncentered \(u_i\) terms lie between zero and \(8\Delta\), and subtracting their mean contribution \(4k(2\Delta/n)\le4\Delta\) leaves absolute value at most \(8\Delta\). Finally \(\ell(i,j)-d(i,j)\le\Delta\) for every pair. This proves (5).

The normalized cyclic distance \(d_0=\operatorname{dist}_{C_n}/n\) violates Ptolemy on four vertices with consecutive arcs chosen as follows. If \(n=4k+1\), use lengths \(k,k,k,k+1\). If \(n=4k+3\), use \(k,k+1,k+1,k+1\). In the first case the two diagonal distances both equal \(2k/n\). The product of the diagonals exceeds the sum of the two opposite-side products by \(k(2k-1)/n^2\). In the second case the diagonal distances both equal \((2k+1)/n\), and the excess is \(k(2k+1)/n^2\). Both excesses are at least \(1/25\) for \(n\ge5\). All the entries of \(d,d_0\) are at most \(1/2\). If their entries differ by at most \(\eta\), each product in Ptolemy changes by at most \(\eta\). It follows from (5) that we cannot have both \(\Delta<1/1000\) and \(M<1/(1000n)\), since \(3(2/1000+9/1000)<1/25\).

Write \(E=D-1\) for the complement-edge sum and \(C_0=4D/n^2\) for the uniform-mass value. If \(\Delta\ge1/1000\), then
\[
 U_m-\frac{E}{C(d)}
 \ge U_m-\frac{E}{C_0}
 =\frac{n^2\Delta}{4DL}\ \ge\ \frac{16\Delta}{n^2}.
\]
Here \(D\ge1\), as the sum defining it includes the sides, and \(D\le L<n^2/8\).

If \(\Delta<1/1000\), take indices giving the maximum and minimum row sums and move mass \(M_0/n\) from the latter to the former, where \(M_0=1/(1000n)\). The mass vector is nonnegative. Its value is at least \(C_0+\gamma\) with \(\gamma=2M_0^2/n^2\). Indeed, the change is \(4(M_0/n)M/n-4(M_0/n)^2d(i,j)\), and \(M\ge M_0\) and \(d(i,j)\le1/2\). Since \(E=L-\Delta-1>n^2/16\), \(C_0<1/2\), and \(C_0+\gamma\le1\), this improvement gives
\[
 U_m-\frac{E}{C(d)}
 \ge \frac{E}{C_0}-\frac{E}{C_0+\gamma}
 =\frac{E\gamma}{C_0(C_0+\gamma)}
 \ge \frac{M_0^2}{4}.
\]
Both cases give (4).