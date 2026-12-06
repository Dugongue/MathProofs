# Identical local Glauber laws with different global mixing

## Theorem

There is an absolute bound on the number of spins per clause and the number of clauses per spin, and there are two sequences of connected parity spin systems on the same numbers \(n_j\to\infty\) of spins and clauses with the following properties.

1. Both have a unique ground state. At each \(n_j\) their multivariate partition functions are identical for every assignment of real inverse temperatures to the individual clauses.
2. At every fixed finite \(\beta\ge 0\), every fixed radius \(R\) and every fixed time horizon \(T\), they have the same limiting law of the rooted radius-\(R\) factor graph with each visible spin marked by its full stationary continuous-time single-site heat-bath trajectory on \([0,T]\). The root is a uniformly random spin and all spins update at rate one.
3. The fast sequence has polynomial total-variation mixing time at every fixed finite \(\beta\).
4. There are constants \(\rho>0\) and \(\beta_0<\infty\) such that at every fixed \(\beta\ge\beta_0\), the slow sequence has exponential total-variation mixing time. In discrete time, this holds for every sequence of Markov kernels that individually preserve the Gibbs law and change at most \(\lfloor \rho n_j\rfloor\) spins per transition. For some \(c=c(\beta)>0\), an initial spin configuration drawn from the Gibbs law has probability \(1-e^{-\Omega(n_j)}\) of being a starting state from which the conditional distance to equilibrium remains \(1-e^{-\Omega(n_j)}\) at all times \(t\le e^{cn_j}\).

Thus the exact partition function together with the entire limiting local stationary process cannot determine even whether global single-site mixing is polynomial. The local observations include the interaction graph and the spin histories in any fixed neighborhood.

## Sparse invertible matrices with small-set expansion

For all sufficiently large \(n\), take the bipartite multigraph on two \(n\)-element sets obtained by superposing twelve independent uniform perfect matchings. For a fixed side, the probability that some \(s\)-element set has neighborhood of size at most \(10s\) is at most
\[
\binom ns\binom n{10s}(10s/n)^{12s}
\le [100e^{11}(s/n)]^s .
\]
Indeed, once the source and a candidate \(10s\)-element target set are fixed, one matching maps the source into the target with probability at most \((10s/n)^s\). Fix \(a>0\) with \(100e^{11}a<1/4\) and \(10a<1\). Sum over \(1\le s\le an\), using \(s/n\le n^{-1/2}\) for \(s\le\sqrt n\) and the geometric bound \(4^{-s}\) for larger \(s\). The probability is \(o(1)\) on each side. Choose a graph with both expansion properties.

Reduce its biadjacency entries modulo two to obtain \(B\). A set \(S\) of size \(s\le an\) sends \(12s\) edges into at least \(10s\) neighbors, counted with multiplicity for the edges. At least \(2|N(S)|-12s\ge 8s\) neighbors receive exactly one edge, each contributing to the support of \(B\mathbf1_S\). Apply the same argument to \(B^\top\). The multilinear polynomial
\[
\det(B+\operatorname{diag}(t_1,\dots,t_n))
\]
has coefficient one on \(t_1\cdots t_n\). A nonzero multilinear polynomial over \(\mathbb F_2\) is nonzero at some Boolean evaluation, by induction on the number of variables. Hence some diagonal toggle makes \(B\) invertible. The toggle reduces the two small-set expansion bounds by at most \(s\) and raises the degree bound by at most one.

If this support graph has multiple components, each component gives a square invertible block, since the full matrix is an invertible direct sum of the component maps. Join consecutive components by adding one entry in a row of the earlier component and a column of the next. The matrix becomes block upper triangular with its original diagonal blocks, so it remains invertible. The joining entries have at most one entry in each row and column and lose at most another \(s\) in each expansion bound. The resulting matrix \(A_n\) has connected support, row and column weights at most 14, and
\[
|A_nz|,\ |A_n^\top z|\ \ge 6|z|\qquad(0<|z|\le an).
\tag{1}
\]

Choose sizes recursively so that each divides the next and the next is at least the exponential of the previous. The laws of finite rooted balls of the \(A_n\) factor graphs, rooted at a uniform spin, have a convergent subsequence by diagonal extraction over the finite set of bounded-degree rooted ball types at each radius. Relabel the subsequence \(n_j\). The divisibility and growth conditions survive the extraction.

The slow system uses \(A_{n_j}\). For \(j\ge 2\), the fast system places copies of \(A_{n_{j-1}}\) along a chain and links consecutive copies with the same upper-triangular operation. Write \(m=n_{j-1}\). Then \(m\le\log n_j\) and \(m\to\infty\). The fast matrix is invertible with connected support and maximum row and column weight 15. Before joining the copies, (1) applied in each block gives both expansion bounds up to total size \(am\). The joining entries reduce each bound by at most \(|z|\), leaving \(5|z|\). For every fixed radius only \(O_R(1)\) spin roots per joining entry see an affected neighborhood. The fraction of affected roots is \(O_R(1/m)\), so both systems have the same limiting rooted factor graph law.

## Exact thermodynamics and local processes

For either matrix \(A\), the configuration is \(x\in\mathbb F_2^n\) and clause \(i\) is violated when \((Ax)_i=1\). The Hamiltonian is \(H_A(x)=|Ax|\). Since \(A\) is a bijection, the ground state is \(0\) and
\[
Z_A(\beta_1,\dots,\beta_n)
=\sum_x \exp\left(-\sum_i\beta_i(Ax)_i\right)
=\prod_i(1+e^{-\beta_i}).
\tag{2}
\]
At homogeneous \(\beta\), \(Ax\) under the Gibbs law has independent Bernoulli-\(q\) coordinates, where \(q=(1+e^\beta)^{-1}\).

Fix a radius \(R\) and let \(K\) bound the number of spins in a radius-\(R\) ball. For a spin indicator \(u\) supported there, set \(v=A^{-\top}u\). Its Gibbs Fourier coefficient is
\[
\mathbb{E}_{\pi_A}(-1)^{u\cdot x}
=(1-2q)^{|v|}.
\tag{3}
\]
Define \(b=n\) on the slow sequence and \(b=m\) on the fast sequence. If \(|v|\le ab\), then \(|v|\le K/5\) by the transpose expansion. Group the check vertices supporting \(v\) into components by joining two checks when they touch a common spin. The spin supports of the transpose images of different components are disjoint. Each component has nonzero transpose image by invertibility, so it touches some spin in the support of \(u\). Every check in the support of \(v\) is therefore within distance \(2K+1\) of that support. The larger ball of radius \(R+2K+2\) contains these checks and every spin incident to them. It determines whether a solution of weight at most \(K/5\) exists, and determines its weight when it exists. If no such solution exists, \(|v|>ab\) for all sufficiently large \(b\). For \(0<\beta<\infty\), (3) is then bounded by \((1-2q)^{ab}\), which tends to zero. At \(\beta=0\) all nontrivial Fourier coefficients vanish exactly. Fourier inversion on the visible spins and convergence of the enlarged rooted graph balls thus give the same joint limiting Gibbs-marked law.

For the trajectory version, generate heat-bath dynamics using independent rate-one Poisson clocks and update uniforms at every spin. A site's update depends only on its neighboring spins in the graph where two spins are adjacent if they share a clause. That graph has a fixed degree bound \(\Delta\). Dependence of a trajectory in the root ball on spins outside a larger neighborhood requires an ordered sequence of at least \(L\) clock rings along a neighboring path, where \(L\) tends to infinity with the enlarged radius. The probability of such a path over \([0,T]\) is at most \(K\Delta^LT^L/L!\), by a union bound over spin paths and the Poisson factorial moment formula. Couple the initial marked enlarged neighborhood and the clocks and uniforms within it. For fixed enlarged radius the initial marked laws approach the same law. Let the enlarged radius grow after the system-size limit to obtain equality of the limiting trajectory laws. This also proves existence of the limit, by approximation with dynamics on finite enlarged neighborhoods.

## Exponential obstruction on the slow sequence

Write \(n=n_j\), fix \(\rho=a/3\), and put \(r=\lfloor\rho n\rfloor\). Use sufficiently large fixed \(\beta\) that \(q\le \rho/4\) and \(3\beta\rho>\log 2+1\). With Gibbs probability \(1-e^{-\Omega(n)}\), an initial state \(x\) has \(H_A(x)\le 2qn\) by the Bernoulli law for the syndrome.

Any first exit from the radius-\(r\) Hamming ball about such an \(x\), under the stipulated steps, lands at \(y\) with \(r<|y+x|\le 2r\le an\). Therefore
\[
H_A(y)-H_A(x)
\ge |A(y+x)|-2H_A(x)
\ge 4\rho n-4qn\ge3\rho n.
\tag{4}
\]
The weaker coefficient 4 suffices here. If \(P_{1:t}\) is the product of the first \(t\) Gibbs-preserving kernels, then \(\pi_A(x)P_{1:t}(x,y)\le \pi_A(y)\) by stationarity. The probability of reaching any such boundary point at time \(t\), from \(x\), is at most \(2^n e^{-3\beta \rho n}\le e^{-n}\). Union-bounding times gives \(1-e^{-\Omega(n)}\) confinement throughout \(t\le e^{n/2}\).

It remains to show the balls have exponentially small equilibrium mass for most initial states. Let \(X,Y\) be independent Gibbs draws. The syndrome \(W=A(X+Y)\) has independent Bernoulli-\(p\) coordinates, \(p=2q(1-q)\in(0,1/2)\). With exponentially high probability \(|W|/n\in[p-\epsilon,p+\epsilon]\) for every fixed \(\epsilon\in(0,p)\). In that interval, every outcome has probability at most
\[
\exp[-n\{h(p)-\epsilon \log((1-p)/p)\}],
\]
where \(h\) is binary entropy with natural logarithms. If also \(|X+Y|\le r\), then (1) gives \(|X+Y|\le(p+\epsilon)n/4\). Since \(A\) is invertible, there are at most \(\exp[n h((p+\epsilon)/4)]\) such possible syndromes. Choose \(\epsilon>0\) sufficiently small that
\(h((p+\epsilon)/4)<h(p)-\epsilon\log((1-p)/p)\), possible because \(h\) increases on \((0,1/2)\). Thus
\(\mathbb{E}\pi_A(B_r(X))=\mathbb P(|X+Y|\le r)\le e^{-\Omega(n)}\).
Markov's inequality gives \(\pi_A(B_r(x))\le e^{-\Omega(n)}\) for Gibbs-probability \(1-e^{-\Omega(n)}\) of the initial states. Combine this with (4) and test total variation on \(B_r(x)\). The estimate transfers to rate-one-per-site heat bath by conditioning on the independent rate-\(n\) clock for single-site choices. Up to time \(e^{n/4}/n\), the Poisson clock makes at most \(e^{n/2}\) updates with probability \(1-e^{-\Omega(n)}\).

## Polynomial upper bound on the fast sequence

For a fast system, order sites by blocks and then by a fixed order within each block. From \(x\) to \(y\), give the canonical path that replaces the coordinates of \(x\) by those of \(y\) in this order, skipping identical coordinates. A cut in this order crosses at most \(m+2\) check supports. All clauses are inside single blocks except one connecting each consecutive pair, and only clauses in the block currently being processed and its two incident connectors can cross the cut.

For a directed path edge \(z\to z'\) at site \(i\), let \(w\) be the complementary hybrid of the pair \((x,y)\) relative to the cut just before site \(i\). In \(z\), the prefix is from \(y\) and the suffix is from \(x\). In \(w\), the prefix is from \(x\) and the suffix is from \(y\). Given the edge, \(w\) recovers \(x,y\) uniquely. A clause not crossing this cut contributes zero to
\(H(x)+H(y)-H(z)-H(w)\), and each crossing clause changes this difference by at most 2 in absolute value. It follows that
\[
\pi(x)\pi(y)\le e^{2\beta(m+2)}\pi(z)\pi(w).
\]
For a directed edge, summing over the possible \(w\)'s gives
\(\sum_{(x,y)\,:\,z\to z'\in\gamma_{x,y}}\pi(x)\pi(y)\le e^{2\beta(m+2)}\pi(z)\).
Single-site heat bath has continuous-time edge rates at least \((1+e^{15\beta})^{-1}\). Telescoping the difference of a function along paths, applying Cauchy–Schwarz with path length \(\le n\), then summing over edges in the variance formula gives inverse spectral gap at most
\[
n(1+e^{15\beta})e^{2\beta(m+2)}.
\]
Finally, \(\log(1/\pi_{\min})\le n(\beta+\log 2)\) by (2). The standard reversible \(L^2\) estimate gives polynomial total-variation mixing because \(m\le\log n\). Uniform site choice in discrete time incurs at most an additional factor \(n\).

## Comparison with existing results

Hong, Guo and Lucas established that thermodynamically trivial classical and quantum LDPC systems can already have long-lived local dynamics. Aharon-Holzman, Ilan, Reiner and Ta-Shma constructed explicit full-rank two-sided lossless expanders and used them to obtain quantum confinement on a linear range. The construction above uses elementary non-explicit square matrices. Its distinct claim is a comparison of fast and slow connected families that matches both exact clause-weight thermodynamics and the limiting local stochastic process. Ganguly and Ramanan's local weak convergence theorem gives a general route from marked graph convergence to trajectory convergence. Here the equilibrium Gibbs marks are matched using the transpose expansion. [Hong, Guo and Lucas](https://arxiv.org/abs/2403.10599) · [Aharon-Holzman, Ilan, Reiner and Ta-Shma](https://arxiv.org/abs/2611.02963) · [Ganguly and Ramanan, Theorem 4.7](https://arxiv.org/html/2205.01587v3#S4.SS2.Thmtheorem7)

The setting permits abstract bounded-degree factor graphs and parity clauses of bounded arity. Yin, Li, Placke and Khemani give a fast-mixing result for redundancy-free stabilizer Hamiltonians in fixed-dimensional Euclidean geometry. A bounded-degree construction does not settle that Euclidean setting. [Yin, Li, Placke and Khemani](https://arxiv.org/abs/2611.29689)

