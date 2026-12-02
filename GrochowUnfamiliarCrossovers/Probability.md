# Sharp random-noise recovery and permutation entropy for affine polar graphs

Let \(V=\mathbb F_2^d\), with \(d\) even and tending to infinity, \(N=2^d\), and \(Q\) a nondegenerate binary quadratic form. A labeled affine polar graph is encoded by the signs
\[
A(x,y)=(-1)^{Q(x+y)}
\]
on distinct vertices. The diagonal sign is defined to be \(1\). Starting from an unknown permutation of this graph, independently retain each unordered pair with probability \(\rho\), and on retained pairs flip its sign with probability \(p\le1/2\). The erasure locations are observed. Let \(\delta=1-2p\). In the full-edge model \(\rho=1\).

**Theorem 1.** Suppose \(\rho N/\log N\longrightarrow\infty\). For every fixed \(\epsilon>0\), maximum likelihood recovers the exact labeled graph with probability tending to \(1\) if
\[
\rho\delta^2 N\ge (4+\epsilon)\log N.
\]
The success guarantee is uniform in the hidden permutation. If the permuted graph is uniform over its labeled orbit and
\[
\rho\delta^2 N\le (4-\epsilon)\log N,
\]
the probability of exact recovery tends to \(0\) for every estimator, even if it knows \(Q,\rho,p\). Every predicted sign matrix also has vanishing expected absolute adjacency overlap with the clean graph in this regime. Exact labeled-graph recovery is equivalent to recovering the hidden permutation modulo automorphisms. The threshold holds when the form is known. If its isometry type is unknown, maximization over the two nondegenerate binary types also attains the upper threshold.

**Theorem 2.** For a permutation \(f\) of \(V\), let
\[
\gamma(f)=N^{-2}\sum_{x,y\in V}A(x,y)A(f(x),f(y)).
\]
For every fixed \(t\in(0,1)\), the number of permutations with \(\gamma(f)\ge t\) is
\[
\exp\big((1-\sqrt t+o(1))N\log N\big).
\]
Equivalently the uniform permutation probability has logarithm \((-\sqrt t+o(1))N\log N\). The upper bound also applies to the corresponding overlap between any two nondegenerate binary quadratic forms of dimension \(d\).

**Theorem 3.** In the full-edge model there is a deterministic polynomial-time decoder with success probability tending to \(1\) when \(\delta^8N/\log N\longrightarrow\infty\). It reconstructs the form, graph and a coordinate labeling without being supplied the form or flip probability.

## 1. Local rigidity and edit distance

For two forms \(Q_0,Q_1\) with polar forms \(\beta_0,\beta_1\), let \(\Delta\) be the number of unordered disagreements between \(Q_0(x+y)\) and \(Q_1(f(x)+f(y))\). Then
\[
\gamma=1-4\Delta/N^2.
\tag{1}
\]
Here and below the local assertions allow \(Q_0=Q_1\). If \(\Delta\le N^2/512\), there is an affine isometry \(g\) from \(Q_0\) to \(Q_1\) agreeing with \(f\) except on at most \(32\Delta/N\) vertices.

Indeed, discard each vertex whose disagreement row has more than \(N/16\) entries. At most \(32\Delta/N\) vertices are discarded, since the sum of row disagreements is \(2\Delta\). The remaining set \(S\) has size at least \(15N/16\). On any two rows of the original graph their binary difference has affine slope \(x+z\), because
\[
Q_0(x+y)+Q_0(z+y)=Q_0(x)+Q_0(z)+\beta_0(x+z,y).
\]
Two exact pair-row differences agree up to complement if their slopes coincide, and otherwise they differ in \(N/2\) positions even after a complement. The same holds for the second graph after permuting the column labels. Four rows in \(S\) differ by at most \(N/4\) total errors between the two graphs. Consequently any pair-sum equality on \(S\) holds exactly when the corresponding pair-sum equality holds on \(f(S)\).

Every direction \(v\) is the difference of two points of \(S\) because \(|S|>N/2\). The equality test defines \(L(v)=f(x)+f(x+v)\) independently of the pair. To check additivity of \(L\), for any \(u,v\) choose \(x,x+u,x+u+v\in S\), possible since the union of the three translated complements has size less than \(N\). Telescoping then gives \(L(u)+L(v)=L(u+v)\). Injectivity follows from that of \(f\). Choosing one origin in \(S\) gives an affine bijection \(g(x)=L(x)+b\) agreeing with \(f\) on \(S\).

If \(Q_1(L(v))+Q_0(v)\) is a nonzero multilinear polynomial in \(v\) of degree at most two, it is \(1\) at at least \(N/4\) points. For a nonzero quadratic coefficient, fix all coordinates except the indicated two and sum the four values. Their parity is \(1\). The constant and affine cases give the same lower bound. For any fixed \(x\in S\), this would give at least \(N/4-(N-|S|)>N/16\) disagreements with \(y\in S\), a contradiction. Thus \(g\) is an isometry. In particular, taking \(\Delta=0\) shows every automorphism lies in the affine group, of size \(\exp(O((\log N)^2))\).

In the same-type case, compose the permutation with an automorphism so its number \(r\) of moved vertices is minimal. If the alternatives differ, \(r>0\). For each moved vertex \(x\), its original and moved rows disagree in exactly \(N/2\) columns before other labels are moved. Therefore at least \(N/2-r\) disagreements are between \(x\) and a fixed vertex. These sets of edges are counted once, so
\[
\Delta\ge r(N/2-r).
\tag{2}
\]
There are at most \(N^r\) different labeled alternatives of minimal moved count \(r\), by using a representative that moves exactly those \(r\) vertices. The local rigidity estimate shows that an alternative of small \(\Delta\) has such a representative with small \(r\). The same estimate precludes small \(\Delta\) between distinct isometry types.

## 2. The entropy of globally correlated permutations

Put \(X=V\oplus V\), of size \(N^2\), and \(Q'=Q_0\oplus Q_1\), with nondegenerate polar form \(\beta'\). The graph of \(f\) is \(W=\{(x,f(x)):x\in V\}\). For \(R\subset W\), define \(b_R(w)=1_R(w)(-1)^{Q'(w)}\) and the unnormalized transform \(\widehat b_R(z)=\sum_w b_R(w)(-1)^{\beta'(z,w)}\). By polarization,
\[
N^2\gamma=\sum_{w\in W}b_W(w)\widehat b_W(w).
\tag{3}
\]
Let \(E(R)=|\{(w_1,w_2,w_3,w_4)\in R^4:w_1+w_2=w_3+w_4\}|\). Fourth-moment orthogonality gives
\[
\sum_{z\in X}|\widehat b_R(z)|^4\le N^2 E(R).
\tag{4}
\]
Each surviving term after summing a character has absolute value 1. If \(E(R)\le\nu N^3\), then for any \(D\subset W\), Hölder bounds \(|\langle b_D,\widehat b_R\rangle|\) by \(N^{3/4}(N^2E(R))^{1/4}\le\nu^{1/4}N^2\).

Fix \(\nu>0\). If \(E(R)>\nu N^3\), then \(|R|\ge\nu^{1/3}N\) and \(E(R)>\nu|R|^3\). The Balog–Szemerédi–Gowers theorem gives a subset \(B\) of size at least \(c_\nu N\) with \(|B+B|\le K_\nu|B|\), where the constants depend only on \(\nu\). In a binary vector space such a set lies in an affine subspace of size at most \(C_\nu N\). For completeness, translate \(B\) to contain zero. Plünnecke's inequality gives \(|4B|\le K_\nu^4|B|\). A maximal disjoint family of translates \(t+B\), \(t\in3B\), has at most \(K_\nu^4\) members and their centers \(T\) satisfy \(3B\subset T+2B\). Iterating shows \(\langle B\rangle\subset\langle T\rangle+2B\), so the size bound follows from \(|\langle T\rangle|\le2^{|T|}\). [Balog–Szemerédi–Gowers](https://arxiv.org/abs/2308.10245) · [Petridis on the Plünnecke inequality](https://arxiv.org/abs/1101.3507).

Starting from \(W\), repeatedly remove such a \(B\) until the residual \(R\) has energy at most \(\nu N^3\). This takes at most \(1/c_\nu\) steps. The removed set \(S=W\setminus R\) lies in the resulting bounded list of affine subspaces. Every subspace in the list has first-coordinate projection of size at least \(c_\nu N\) because it contained that many distinct graph points. Each nonempty fiber therefore has size at most \(C_\nu/c_\nu\). By symmetry of the Fourier kernel, (3)–(4) give
\[
N^2\gamma \le |S|^2+2\nu^{1/4}N^2.
\]
The \(S\)-against-\(S\) contribution was bounded by \(|S|^2\) and each part involving \(R\) by (4).

The number of possible bounded lists of affine subspaces in dimension \(2d\) is \(\exp(O_\nu(d^2))\), by specifying a translate and a spanning list of at most \(2d\) vectors for each. Given a list and a prescribed set of \(s\) first-coordinate labels, the values of \(f\) on those labels have at most \(O_\nu(1)^s\) possibilities in the corresponding fibers. The other values have at most \(N^{N-s}\) possibilities. There are at most \(2^N\) ways to prescribe the \(s\) labels. Thus for fixed \(t>2\nu^{1/4}\) the number of permutations with overlap at least \(t\) is at most
\[
\exp\!\left(\big(1-\sqrt{t-2\nu^{1/4}}+o_\nu(1)\big)N\log N\right).
\tag{5}
\]
Take the asymptotic upper limit for each fixed \(\nu\), then send \(\nu\) to zero to get the upper half of Theorem 2. For varying \(Q_0,Q_1\) the constants above are unchanged.

For the lower half, take the same form on both sides. Fix \(0<\eta<1-t\). Force a specified set \(S_0\) of \(\lceil\sqrt{t+\eta}\,N\rceil\) vertices fixed and permute its complement uniformly. The part of the overlap on the fixed square is \(|S_0|^2/N^2\). For every fixed vertex the expected cross sum over its row is a squared row sum divided by the complement size. The expected off-diagonal sum on the moving square is also a squared sum divided by the number of ordered distinct pairs there, and the diagonal contributes positively. Thus the expected overlap is at least \(t+\eta\). Since it is at most 1, a positive fraction, bounded below independently of \(N\), of these permutations has overlap at least \(t\). Their factorial count gives the required lower exponent after sending \(\eta\) to zero.

## 3. Sharp recovery by maximum likelihood

By symmetry take the true labeling to be the identity. Write \(L=\binom N2\) for the number of pairs, \(L'\) for its retained count, and \(\Delta'\) for the retained disagreements of a particular alternative. With probability tending to 1 over erasures,
\[
L'=(1+o(1))\rho L,\qquad
\Delta'=(1+o(1))\rho\Delta
\quad\text{simultaneously for all distinct alternatives.}
\tag{6}
\]
For example, take relative tolerance \((\log N/(\rho N))^{1/4}\). Each retained disagreement count is binomial of mean \(\rho\Delta\). If \(\gamma>1-\eta\) for a sufficiently small fixed \(\eta\), local rigidity gives a representative moving at most \(8\eta N\) vertices, and (2) gives \(\Delta\ge c rN\) for a fixed \(c>0\). Use a relative Chernoff bound and sum over at most \(N^r\) alternatives for each \(r\). Its exponent divided by \(r\log N\) tends to infinity. Outside that near regime, \(\Delta\ge\eta N^2/4\), and the same bound sums over at most \(2N!\) alternatives since its exponent divided by \(N\log N\) tends to infinity. Chernoff also gives the retained total estimate. Different form types occur only in the latter case. These estimates include \(\rho=1\), when (6) is exact.

On (6), the probability that a fixed alternative ties or beats the true labeling is at most \((1-\delta^2)^{\Delta'/2}\le\exp(-\delta^2\Delta'/2)\), by the binomial Chernoff bound on the number of flips among its disagreement edges. If \(\eta\) is chosen sufficiently small in terms of \(\epsilon\), then \(\gamma>1-\eta\) gives \(r\le8\eta N\) and (2) makes \(\delta^2\Delta'/2\ge(1+c_\epsilon)r\log N\) for some \(c_\epsilon>0\). The sum over these local alternatives tends to zero.

For the remaining alternatives also condition on the total number \(t_{\rm flip}\) of flips among the retained edges. With probability tending to 1 its density \(u=t_{\rm flip}/L'\) satisfies \(1-2u=(1+o(1))\delta>0\). For instance Hoeffding with tolerance \(\delta/\sqrt{\log N}\) suffices under the upper-threshold hypothesis. Conditional on this number and the erasures, the flips are uniform among all subsets of size \(t_{\rm flip}\). Put \(q=\Delta'/L'\). The alternative ties or wins only if the hypergeometric count \(x\) of flips in its disagreement set is at least \(\Delta'/2\). For any feasible such \(x\), writing \(v=x/\Delta'\), \(w=(t_{\rm flip}-x)/(L'-\Delta')\),
\[
\frac{\binom{\Delta'}{x}\binom{L'-\Delta'}{t_{\rm flip}-x}}{\binom{L'}{t_{\rm flip}}}
\le (L'+1)\exp\!\left(-L'[q D(v\|u)+(1-q)D(w\|u)]\right).
\]
Here \(D\) is the binary relative entropy in natural logarithms. The bound follows from the usual binary entropy bounds on each binomial coefficient. For \(0<q<1\), \(D(a\|u)\ge2(a-u)^2\) follows from the second derivative in \(a\), which is at least 4, and extends to endpoints by continuity. Since \(v\ge1/2>u\) and \(qv+(1-q)w=u\), summing over feasible counts bounds the tie-or-win probability by
\[
(L'+1)^2\exp\!\left(-\frac{L'(1-2u)^2}{2}\frac{q}{1-q}\right).
\tag{7}
\]
If \(u=0\) or \(q=1\), the event is impossible for a nonzero disagreement set unless \(u\ge1/2\) in the latter case. Those cases do not weaken the estimate.

Uniformly for \(\gamma\) in a closed subinterval of \([0,1)\), equations (1) and (6) give \(q=(1-\gamma)/2+o(1)\). The exponent in (7), on the typical total-flip event, is at least
\[
\left((1+c'_\epsilon)\frac{1-\gamma}{1+\gamma}-o(1)\right)N\log N
\tag{8}
\]
for some \(c'_\epsilon>0\), since \(\rho\delta^2 N\ge(4+\epsilon)\log N\). The same lower bound at a fixed upper cutoff \(\gamma_0>0\) works for all \(\gamma\le\gamma_0\), including negative overlaps, by monotonicity of \(q/(1-q)\) and (6). Choose \(\gamma_0\) so small that \((1+c'_\epsilon)(1-\gamma_0)/(1+\gamma_0)>1\). Those alternatives are handled by the bound \(2N!\).

For \(\gamma\in[\gamma_0,1-\eta]\), the difference
\[
\frac{1-\gamma}{1+\gamma}-(1-\sqrt\gamma)
=\frac{(1-\sqrt\gamma)(\sqrt\gamma-\gamma)}{1+\gamma}
\]
has a positive minimum. Choose the fixed \(\nu\) in (5) sufficiently small to keep a positive gap after replacing \(\sqrt\gamma\) by \(\sqrt{\gamma-2\nu^{1/4}}\). Subdivide the interval into a finite sufficiently fine mesh. On each subinterval use its lower endpoint for the counting exponent in (5) and its upper endpoint for the probability exponent in (8). By continuity and the positive minimum the union bound tends to zero on each subinterval. This proves the recovery claim, in both form types.

## 4. The strong converse

The number \(M\) of distinct labeled graphs is \(N!/|\operatorname{Aut}|\), and the affine bound from §1 gives \(\log M=(1+o(1))N\log N\). Take a uniform transmitted graph. As a reference observation law take the same independent erasure pattern and independent fair signs on retained edges. For a fixed transmitted graph the log likelihood ratio \(\ell\) against this reference is a sum of \(L\) independent variables each equal to \(0\) on erasure, \(\log(2(1-p))\) on a retained unflipped edge, and \(\log(2p)\) on a retained flipped edge. Its law is independent of the graph, and
\[
\mathbb E\ell=L\rho(\log2-h(p)),\qquad
\operatorname{Var}\ell=O(L\rho\delta^2)
\]
in the lower-threshold regime, where \(\delta=o(1)\) because \(\rho N/\log N\to\infty\). With \(h\) the binary entropy, \(\log2-h((1-\delta)/2)=\delta^2/2+O(\delta^4)\). Thus the mean is at most \((1-\epsilon/4+o(1))N\log N\).

For any \(s>0\), any decoder has success probability at most
\[
\Pr(\ell\ge\log M-s)+e^{-s}.
\tag{12}
\]
To see this, split the average success over the graphs according to that likelihood-ratio event. On its complement, bound the conditional observation probability by \(M e^{-s}\) times the reference probability and use that the decoder's output probabilities sum to at most one for each observation. Choosing \(s=cN\log N\) with \(0<c<\epsilon/4\) makes (12) tend to zero by the variance bound. This is the claimed strong converse.


## 5. Below threshold even partial adjacency prediction fails

For a uniform hidden labeled graph write \(X_e\) for its sign on pair \(e\). Suppose \(\rho N/\log N\to\infty\) and \(\rho\delta^2N\le(4-\epsilon)\log N\). For every estimator \(\widehat X_e\in[-1,1]\) based on the observations, possibly randomized,
\[
\mathbb E\left|\frac1L\sum_e X_e\widehat X_e\right|\longrightarrow0 .
\tag{13}
\]
Thus there is an all-or-nothing transition for adjacency prediction at the threshold for exact recovery. This is an adjacency overlap statement.

First fix \(\rho\) and let the common sign bias \(z\in[0,1)\) vary. For each pair define its extrinsic posterior mean \(m_e(z)=\mathbb E[X_e\mid Y_{-e}(z)]\), conditional on the observations at all other pairs. Let \(I(z)=I(X;Y(z))\) in nats, and \(C(z)=\log2-h((1-z)/2)\). The conditional entropy chain rule, differentiating one channel bias at a time, yields for the capacity deficit
\[
\frac{d}{dz}\big(L\rho C(z)-I(z)\big)
=\rho\sum_e\mathbb E\big[m_e(z)\operatorname{arctanh}(z m_e(z))\big]
\ge \rho z\sum_e\mathbb E[m_e(z)^2].
\tag{14}
\]
For the derivative in coordinate \(e\), hold the other channels fixed. Conditional on them and on retention at \(e\), its output sign has mean \(z m_e\). Its entropy derivative is \(-m_e\operatorname{arctanh}(z m_e)\), while the conditional entropy given \(X\) has derivative \(-\operatorname{arctanh}z\). The erasure flag is independent, giving the factor \(\rho\). Sum the partial derivatives. The inequality is \(u\operatorname{arctanh}u\ge u^2\). The functions \(\mathbb E[m_e(z)^2]\) are nondecreasing in \(z\), since the weaker observations are obtained from the stronger ones by independent additional flips, and conditional Jensen applies.

Take \(z_\pm\) with \(\rho z_-^2N=(4-\epsilon)\log N\) and \(\rho z_+^2N=(4+\eta)\log N\), for fixed \(0<\epsilon<4\) and arbitrary fixed \(\eta>0\). The deficit is nonnegative by the per-pair capacity bound. At \(z_+\), exact recovery and the conditional entropy bound for a vanishing decoding error give \(I(z_+)=(1-o(1))N\log N\). Consequently its deficit is at most \((\eta/4+o(1))N\log N\). Integrating (14) from \(z_-\) to \(z_+\) therefore gives
\[
\frac1L\sum_e\mathbb E[m_e(z_-)^2]\le \frac{\eta}{\eta+\epsilon}+o(1).
\]
First take the upper limit in \(N\), then send \(\eta\) to zero. The same conclusion holds at any \(z\le z_-\) by monotonicity. The actual posterior conditioned on all observations differs from \(m_e\) by zero on erasure and by at most \(2z/(1-z)\) on retention, using the binary Bayes formula. Since \(z_-=o(1)\), the average full posterior square tends to zero. In particular, uniformly over all sign estimators, the absolute value of the **expected signed overlap** tends to zero by conditional expectation and Cauchy–Schwarz.

To obtain (13), it remains to rule out cancellation between opposite correlations. It suffices to prove it at \(z=z_-\), since any weaker channel can be simulated by further flips. Put \(\rho_1=\rho,\ \delta_1=z_-\), and take \(\rho_2=N^{-1/8}\rho_1,\ \delta_2=N^{-1/8}\delta_1\). Two observations, independent conditionally on \(X\), with these respective retention and bias parameters can be simulated from a single channel with
\[
\rho_*=\rho_1+\rho_2-\rho_1\rho_2,\qquad
\delta_*=\frac{\delta_1+\delta_2}{1+\delta_1\delta_2}.
\]
For each pair, on a retained signal from the stronger channel first draw the two flags with the law of independent Bernoulli flags conditioned on their union. When one is retained, its weaker BSC can be obtained by further flips. When both are retained, a single BSC of bias \(\delta_*\) simulates their independent BSC signs. To check the last assertion, take a fair reference input \(x\in\{-1,1\}\), let \(y\) be the desired pair of outputs, denote its marginal probability by \(P_0(y)\) and its reference posterior input mean by \(a(y)\). Direct Bayes gives \(|a(y)|\le\delta_*\). Given the stronger BSC sign \(b\), use the probability kernel \(P_0(y)(1+b\,a(y)/\delta_*)\). It is nonnegative, sums to one, and averaging over \(b\) given input \(x\) gives \(P_0(y)(1+x a(y))\), the correct conditional law for either input. This verifies independence of the two outputs conditional on the input. If the stronger channel erases, erase both outputs.

Apply the proposed estimator to the first simulated observation. Put \(C_X=L^{-1}\sum_e X_e\widehat X_e\) and use the independent second observation \(Y^{(2)}_e\), set to zero on erasure, to compute \(V=L^{-1}\sum_e\widehat X_eY^{(2)}_e\). Conditional on \(X\), the first observation and any estimator randomness, \(V\) has mean \(\rho_2\delta_2 C_X\) and variance at most \(\rho_2/L\). Change the estimator's global sign according to \(\operatorname{sign}V\). Its expected signed overlap differs from \(\mathbb E|C_X|\) by at most \(2/(\delta_2\sqrt{\rho_2 L})=o(1)\). This follows because the sign can be wrong only at a point where \(\rho_2\delta_2 |C_X|\le |V-\rho_2\delta_2 C_X|\). But \(\rho_*/\rho_1=1+o(1)\) and \(\delta_*/\delta_1=1+o(1)\), so the stronger channel is still strictly subcritical, for example with margin \(\epsilon/2\), and its expected signed overlap must vanish by the first part. This proves (13). The case \(\delta=0\) also follows by degradation from \(z_-\). [Palomar–Verdú on derivatives and extrinsic posteriors](https://palomar.home.ece.ust.hk/papers/2007/PalomarVerdu_TransIT2007_representation-I.pdf) · [Reeves–Xu–Zadik on all-or-nothing transitions](https://proceedings.mlr.press/v99/reeves19a.html).

## 6. A polynomial-time decoder in the full-edge model

For a pair \(P=\{x,z\}\), the noiseless product of its two sign rows is an affine character with slope \(x+z\), up to an overall sign. Compare two distinct pairs by summing products of their observed pair rows over columns outside their endpoints. If the pairs meet, their slopes cannot coincide. For disjoint pairs, terms at different columns use disjoint edges and are independent. Their expectations are the corresponding exact signs times \(\delta^4\). For equal slopes the correlation has expected absolute value \(\delta^4(N-4)\). For different slopes the complete exact sum is zero, so its observed expectation has absolute value at most \(4\delta^4\). Hoeffding and a union bound over at most \(N^4\) comparisons give a uniform error \(O(\sqrt{N\log N})\) with probability tending to 1. Under the stated hypothesis, a fixed sufficiently large constant times \(\sqrt{N\log N}\) is a decision threshold for equality of slopes. The sign of a same-slope correlation gives the exact relative sign of the noiseless pair rows. Neither threshold requires knowing the flip probability.

Every nonzero slope class is a perfect matching of the vertices. Align the observed pair rows in a class with one reference using the recovered relative signs. For a column \(y\), omit the pair containing \(y\). The remaining \(N/2-1\) pair records in that column use disjoint noisy edges. Each correctly oriented record has expected sign equal to the target sign times \(\delta^2\). The probability of a wrong majority is at most \(\exp(-c\delta^4N)\). Union bound over every slope and column, together with the alignment event, recovers all exact pair words up to sign. This argument analyzes the ideal orientations before intersecting the event that the algorithm obtained them.

Fix any observed origin \(o\). Normalize each recovered pair word to be positive at \(o\). In binary coordinates it is then \(b_v(y)=\beta(v,y+o)\). Choose \(d\) independent normalized words by binary linear algebra. Their values at any vertex give coordinates \(c(y)\) for \(y+o\), since \(\beta\) is nondegenerate. For each selected word \(b_{v_i}\), choose one pair \(\{x,z\}\) in the class. Its slope vector in the new coordinates is \(c(x)+c(z)\). These \(d\) slope vectors form a basis and, by the definition of the coordinates, pairing the \(i\)-th with any vector gives its \(i\)-th coordinate. This determines the whole polar form. Finally, for any \(x\ne o\), the binary expression
\[
Q(x+y)+Q(o+y)+\beta(x+o,y+o)
\]
is constantly \(Q(x+o)\). Take its observed majority over \(y\notin\{o,x\}\), again with bias \(\delta^2\) and independent observations across those columns. With probability tending to 1 this recovers every quadratic value simultaneously. It gives the quadratic refinement of the recovered form and the exact graph. Pair comparisons, majority decisions and the final linear algebra take polynomial time.

## Scope and sources

The full and partial edge-observation thresholds here concern independent edge erasures, in contrast to deleting vertices. The deterministic adversarial row-slope decoder in the portfolio supplies the coordinate reconstruction. The new analysis uses local rigidity and a sharp count of globally correlated permutations on a quadratic graph, followed by conditioning the noise on its total number of flips. Results on graph matching with a random parent graph do not provide the deterministic affine-polar permutation counts used here. The probability and additive-combinatorial arguments are written proofs. [Portfolio balanced affine polar decoding](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseFifthRound/BalancedAffinePolarDecoding.md) · [Grochow–Urisman, Question 1.9](https://arxiv.org/html/2606.26244v2#S1.SS3) · [Random-parent graph matching](https://arxiv.org/abs/2102.00082).
