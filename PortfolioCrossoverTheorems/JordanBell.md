# Optimal square-root Bell certification of Jordan identities

## Theorem

Fix finitely many projection-valued measurement questions and a finite list of real unital Jordan-polynomial identities satisfied by some finite-dimensional projective tuple. A Jordan polynomial is built from real linear combinations, \(I\), squares of self-adjoint expressions, and the original projections. In particular \(X\circ Y=(XY+YX)/2\) is allowed by polarization.

There is an explicit finite bipartite correlation, with the original questions and additional binary questions, which certifies every specified identity on the reduced-state support of each party in every exact finite-dimensional realization. In any projective realization whose joint probabilities and marginals differ entrywise from the reference by at most \(\epsilon\), each identity residual \(F\) satisfies
\[
 \|F^A\psi\|,\ \|F^B\psi\|\ \leq C\sqrt{\epsilon}.
\]
The constant depends on the fixed polynomial expressions and their coefficient bounds and is independent of the honest and realizing Hilbert-space dimensions and of the number of spectral thresholds. The number of auxiliary questions is finite and may grow with the honest rank. For POVM realizations the same state-norm estimates hold in a common local projective dilation. If a listed identity has any violating projective tuple, the exponent \(1/2\) is optimal for this state-norm assertion.

The entire test can also be given as a single explicit Bell loss whose quantum minimum is zero. If its observed value is at most \(\delta\), all residuals have the same \(O(\sqrt\delta)\) bound with constants depending on the gate expressions and independent of the threshold counts.

### The reference correlation and linear tests

Use a maximally entangled state of the honest tuple's dimension. Give Bob the transposes of Alice's projectors. Then the reference joint probabilities are normalized traces of products of the two displayed projectors before transposing. In particular reference answers to equal questions agree. For any tested outcome projection \(X\) in a realization,
\[
 \|(X^A-X^B)\psi\|^2
 =\langle X^A\rangle+\langle X^B\rangle-2\langle X^AX^B\rangle\le4\epsilon.
\tag{1}
\]
If a real linear expression \(L=cI+\sum_i a_iX_i\) in these tested projections is zero in the reference, its cross expectation \(\langle L^AL^B\rangle\) is zero there and is \(O_L(\epsilon)\) in a realization. The bound is by the square of \(|c|+\sum_i|a_i|\), because constant and marginal terms are included in the entrywise assumption. Also (1) bounds \(\|(L^A-L^B)\psi\|\) by \(2\sum_i|a_i|\sqrt\epsilon\). Since left and right observables commute, the identity
\[
 \|L^A\psi\|^2+\|L^B\psi\|^2
  =2\langle L^AL^B\rangle+\|(L^A-L^B)\psi\|^2
\tag{2}
\]
bounds the norm on either side by \(O_L(\sqrt\epsilon)\). All implied constants may be expressed using the coefficient mass alone.

There is also a product propagation rule. For a word \(W^A=X_1^A\cdots X_\ell^A\) in original projections, move its rightmost projection to Bob using (1), commute it past Alice, and repeat. The error between \(W^A\psi\) and the reversed \(W_{\rm rev}^B\psi\) is at most \(2\ell\sqrt\epsilon\). For every bounded operator \(K^A\) on Alice,
\[
 \|K^AW^A\psi\|\leq\|K^A\psi\|+2\ell\|K^A\|\sqrt\epsilon.
\tag{3}
\]
The Bob word commutes with \(K^A\) and is a contraction. By linearity there is a same-order estimate for right multiplication by any fixed polynomial in original projections, with constants controlled by its coefficients and word lengths.

### A spectral threshold construction for each square

Choose a gate representation of the desired polynomials taking a gate to be an original projection, a real linear combination of earlier gates and the identity, or the square of an earlier gate. At each auxiliary gate the honest self-adjoint observable \(H\) has spectrum contained in \([-M,M]\) for a fixed polynomial-dependent \(M>0\). Form the increasing partition \(-M=d_0<d_1<\cdots<d_q=M\) using the distinct eigenvalues in the open interval. For each open interval pick a midpoint \(u_j\) and add the binary PVM with yes-projector \(E_j=\mathbf1_{[u_j,\infty)}(H)\). These exact projections are nested in descending order. Set
\[
 a_j=d_j-d_{j-1},\qquad b_j=d_j^2-d_{j-1}^2.
\]
The honest spectral calculus gives
\[
 H=-MI+\sum_j a_jE_j,\qquad H^2=M^2I+\sum_j b_jE_j.
\tag{4}
\]
The coefficient masses satisfy \(\sum_j a_j=2M\) and \(\sum_j|b_j|\le 2M^2\), regardless of how many questions are needed. The first display in (4) supplies the linear observable \(\widetilde H\) representing this gate in a realization. Original gates can use their given projections and, if needed as input to a square, use the binary question reporting presence of that same projection, tied to the given projection by (2). An identity gate known to be zero may equivalently be represented by zero or tested against it by (2).

For \(s\le t\) the reference forbidden answer pair, no at threshold \(s\) and yes at threshold \(t\), has probability zero. Its probability in the realization is at most \(\epsilon\), so \(\|(I-E_s^A)E_t^B\psi\|\le\sqrt\epsilon\). Move \(E_t^B\) to Alice with (1), obtaining \(\|(I-E_s^A)E_t^A\psi\|\le3\sqrt\epsilon\). Swapping the parties and transferring the complement likewise gives \(\|E_t^A(I-E_s^A)\psi\|\le3\sqrt\epsilon\). Consequently for all ordered pairs,
\[
 \|(E_i^AE_j^A-E_{\max(i,j)}^A)\psi\|\le3\sqrt\epsilon.
\tag{5}
\]
The exact same inequalities hold for Bob.

Expand \(\widetilde H^2\) and in each product replace \(E_iE_j\) by \(E_{\max(i,j)}\) on the state. This costs at most \(3(\sum_j a_j)^2\sqrt\epsilon=12 M^2\sqrt\epsilon\). The resulting coefficient at \(E_j\) is
\[
 -2Ma_j+a_j^2+2a_j\sum_{i<j}a_i=d_j^2-d_{j-1}^2=b_j.
\tag{6}
\]
Hence \(\widetilde H^2\psi\) is within this cost of the second linear expression in (4) built from the realizing projections. For the gate representing the honest square \(H^2\), its own linear observable differs from that expression in state norm by \(O(\sqrt\epsilon)\) using (2). This uses the honest equality built into the reference correlation.

### Induction through all gates

A linear gate is compared with the corresponding linear combination of the realizing representatives by (2), and then with the original-operator polynomial by the earlier induction bounds. For a square gate, write \(H_{\rm eval}\) for the operator obtained by evaluating the intended input polynomial at the original realizing projectors. The square-gate comparison from (4)–(6) reduces the problem to comparing \(\widetilde H^2\) and \(H_{\rm eval}^2\). The identity
\[
 \widetilde H^2-H_{\rm eval}^2
  =\widetilde H(\widetilde H-H_{\rm eval})+
     (\widetilde H-H_{\rm eval})H_{\rm eval}
\]
and rule (3) give a bound of order \(\sqrt{\epsilon}\). Both operators have norm bounded by their coefficient masses, and \(H_{\rm eval}\) is a fixed polynomial in original projections. The induction starts with original projections or constants. At the final gates the honest operator is zero, so the representative has norm \(O(\sqrt\epsilon)\) on the state, once more by (2). This proves the simultaneous norm estimates, with no error exponent lost at a square gate.

For exact realizations, synchronization implies that each original projection commutes with its party's reduced density. Indeed, taking a partial trace of the two sides of \(X^A\psi=X^B\psi\) and associated adjoints gives \(X^A\rho_A=\rho_A X^A\) by cyclicity on Bob. Each residual that annihilates the shared state therefore vanishes as an operator on the support of its party's reduced density. For an arbitrary finite collection of POVMs, use a simultaneous local Naimark dilation with common input embedding and separate measurement operators. The exact support invariance makes the restriction of the dilated projectors agree with the original effects compressed to that support. A mixed shared state can be purified to one side for the argument and the norm interpreted through the given state.

For optimality, take an honest projective strategy and one projective strategy using a violating tuple, completing it with arbitrary auxiliary binary measurements. Use the direct sum of the two local spaces on each side, with block diagonal projectors and pure state \(\sqrt{1-\epsilon}\psi_{\rm honest}\oplus\sqrt\epsilon\psi_{\rm bad}\) in the two matched local sectors. Choose \(\psi_{\rm bad}\) so the violating residual has nonzero norm. Every correlation entry changes by at most \(\epsilon\), while that norm on the combined state equals its fixed nonzero bad value times \(\sqrt\epsilon\). Thus a higher exponent uniformly in the realizing strategies is impossible.

### One Bell loss

For any tested projection \(X\), denote its synchronization probability of disagreement by \(s_X\), so \(s_X=\|(X^A-X^B)\psi\|^2\). An outcome projection of a nonbinary question uses the two complementary events corresponding to whether that outcome occurred. For each linear gate identity \(L=cI+\sum_i a_i X_i\), let \(M_L=\sum_i|a_i|\) and include in the Bell loss the term
\[
 2\langle L^AL^B\rangle+M_L\sum_i |a_i|s_{X_i}.
\]
By weighted Cauchy–Schwarz, the second term bounds \(\|(L^A-L^B)\psi\|^2\). Identity (2) then makes the loss term nonnegative and bounds both squared residual norms by it. Include all such linear gate identities and final zero tests.

For each use of a threshold list at a square gate, and \(i<j\), let \(\eta_{ij}\) be the sum of the two forbidden cross probabilities no-\(i\)/yes-\(j\) and yes-\(j\)/no-\(i\), and \(s_{E_i}+s_{E_j}\). The proof of (5) then bounds either ordered product defect on either side by \(\sqrt{2\eta_{ij}}\). Include \(\sum_{i<j}a_i a_j\eta_{ij}\) for that gate. If this term is at most \(\delta\), the total replacement cost in (6) is at most \(2\sqrt{2\delta}\,(\sum_{i<j}a_i a_j)^{1/2}\), by Cauchy–Schwarz. The last factor is at most \(2M\). Finally include the synchronization probabilities for the original outcomes, so moving a product of original projections to the other party still costs at most its length times \(\sqrt{\delta}\). All terms are affine in the observed correlation. Every term is nonnegative in any quantum realization, including POVMs by common dilation, and every term vanishes in the honest realization. The same gate induction now gives the claimed bound from the single Bell loss. The direct-sum argument applies to this loss as well, because it is affine and a strategy violating an identity has strictly positive loss.

## Higher-order unbiasedness and the four-outcome extremizer

Let \(P_i\) be selected projections from \(m\) distinct settings of a finite-dimensional algebraic \(k\)-fold unbiased measurement tuple, with \(n\) outcomes per setting. Designolle and Farkas's anchored identity is
\[
 P_i\left(\sum_{\pi}P_{\pi(1)}\cdots P_{\pi(m-1)}\right)P_i
 = (m-1)!\,n^{1-m}P_i ,
\tag{7}
\]
where \(\pi\) runs over all orders of the other selected settings. The middle expression is an alternating sum of \((\sum_{j\in U}P_j)^{m-1}\) over subsets \(U\) of the other settings. This follows by inclusion-exclusion on which indices appear in a word of length \(m-1\). Powers of one element belong to the Jordan algebra: use \(H^0=I\), \(H^1=H\), and \(H^{u+1}=H\circ H^u\), with polarization of squares. For any self-adjoint \(Q\), \(P_i Q P_i=2P_i\circ(P_i\circ Q)-P_i^2\circ Q\). Thus (7) is a Jordan-polynomial identity and the theorem certifies all anchored identities and all hereditary lower orders with the optimal state-norm exponent.

Apply this to Designolle and Farkas's three-setting four-outcome Hadamard–Clifford tuple in dimension eight, which attains the portfolio's sharp generalized incompatibility threshold. Every exact pure realization of the resulting correlation has Schmidt rank at least eight. Indeed, the pair identities \(P_iP_jP_i=P_i/4\) and their reverses force equal nonzero ranks for all distinguished projections on the support. If one selected projection were zero, the pair identity anchored at any nonzero projection from another setting would fail. Ranks are therefore all equal by injectivity in each direction, and the support dimension is a positive multiple of four. Rank one is excluded by the order-four three-unbiased-bases result of Designolle and Farkas. The honest dimension is eight. This certifies algebraic extremizer relations and a rank lower bound. It also gives a positive probability gap from each fixed smaller Schmidt rank by compactness: compress the POVMs to their Schmidt supports, pad the local dimensions to seven and optimize over the compact space of normalized states and finitely many POVMs there.

## Relation to prior work

The earlier spectral-heredity proof and its Bell extension certify the same anchored identities via selected-sum spectrum and give \(O(\epsilon^{1/4})\) robustness for their specified correlation. The present construction changes the correlation and tests Jordan square gates via nested binary thresholds. It gives the sharp power \(1/2\) even for general Jordan identities and applies to the sharp three-setting four-outcome incompatibility extremizer. The standard synchronous-correlation and pairwise Bell certification literature explains the use of maximally entangled reference strategies and algebraic relations. The work here concerns the general Jordan gate estimate and its rank-uniform constants. This is a written proof with Lean-verified supporting scalar identities, and the publication-priority assessment is provisional. [Earlier Bell relations](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/DesignolleExtensions/BellRelations.md) · [Designolle–Farkas](https://arxiv.org/abs/2609.20728) · [Tavakoli et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC7875535/) · [Synchronous correlation self-testing](https://arxiv.org/abs/2301.11291) · [Paddock](https://arxiv.org/abs/2411.03259)
