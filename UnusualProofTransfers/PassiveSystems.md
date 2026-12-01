# Exact one-port reconstruction of passive thermal and RC networks

Consider a reciprocal lumped network with \(n\) labeled vertices, an accessible vertex \(o\), and unknown symmetric conductances \(g_{ij}=g_{ji}\ge0\) for \(i\ne j\). The positive-conductance graph is connected. Let \(C=\operatorname{diag}(c_i)\) with \(c_i>0\) denote the thermal capacities or electrical capacitances. The conductance matrix \(K\) has \(K_{ij}=-g_{ij}\) off its diagonal and \(K_{ii}=\sum_{j\ne i}g_{ij}+\ell_i\), with \(\ell_i\ge0\) the unknown direct losses to the reference environment. The dynamics, in coordinates relative to equilibrium, are \(C\dot T=-KT+e_o f\), and the readout is \(e_o^{\mathsf T}T\). A shunt adds a known nonnegative diagonal matrix to \(K\). All results use exact responses and assume reproducible shunt calibration and unchanged \(C\) and edge conductances.

Boundary heat measurements can identify graphs under appropriate geometric hypotheses. General switched realization recovers dynamics up to a common state-space similarity, and structured identification of RC systems studies which physical models fit such an orbit. The protocols below use controlled diagonal information to reconstruct the labeled physical matrices for every connected support graph. The static protocol requires access to command the stated shunts. It uses just one vertex for actuation and readout of the signal. [Discrete inverse heat problem](https://arxiv.org/abs/2107.00494), [Switched realization](https://arxiv.org/abs/1103.1343), [Structured RC identification](https://arxiv.org/abs/2007.10046)

## 1. Optimal-count static shunt reconstruction

**Theorem 1.** Fix any real Laplace parameter \(s>0\) and two fixed positive, distinct shunt amplitudes. The following fixed set of \(n(n+1)/2\) scalar measurements uniquely determines \(H=sC+K\): the baseline one-port transfer, two singleton shunts at each \(i\ne o\), and one joint shunt of the first amplitude at each unordered pair \(i,j\ne o\). The reconstruction uses arithmetic, positive square roots, and one quadratic root selection per pair. When the baseline leaks \(\ell_i\) are known, one \(s\) determines the full network. When they are unknown, the same measurements at any two distinct positive \(s\)'s determine the full network. In the known-leak case the count for one \(s\) is dimension-optimal among continuous nonadaptive scalar experiments on this unrestricted class.

The measured one-port transfer with shunt \(U\) is
\[
z(U)=e_o^{\mathsf T}(H+U)^{-1}e_o .
\]
In electrical terms a frequency parameter here means a positive real Laplace parameter. In the time-domain model this is the integral of the impulse readout against \(e^{-st}\). The same inverse formula also works at direct current for a grounded resistor matrix that is positive definite and has connected negative off-diagonal support.

Write \(G=H^{-1}\). Every entry of \(G\) and every entry of \((H+U)^{-1}\) is strictly positive. To see this, for any one such matrix choose \(a\) at least its largest eigenvalue, so \(P=aI-(H+U)\) is entrywise nonnegative with \(\|P\|<a\) and the same connected off-diagonal support. The expansion \(a^{-1}\sum_{k\ge0}(P/a)^k\) has a strictly positive entry between any two vertices because a path makes some power positive. Thus \(z(0)=G_{oo}\). The drop \(d_i(\alpha)=z(0)-z(\alpha e_i e_i^{\mathsf T})\) satisfies the rank-one inverse identity
\[
\frac{1}{d_i(\alpha)}=\frac{G_{ii}+\alpha^{-1}}{G_{oi}^2}.
\]
The two amplitudes recover \(G_{ii}\) and the positive \(G_{oi}\) by linear interpolation in \(\alpha^{-1}\) and a positive square root.

For a pair, let \(\alpha\) be the first amplitude, and abbreviate \(a=G_{ii}+\alpha^{-1}\), \(b=G_{jj}+\alpha^{-1}\), \(u=G_{oi}\), \(v=G_{oj}\), and \(x=G_{ij}\). The rank-two inverse identity gives the drop
\[
d_{ij}=\Phi(x)=\frac{bu^2+av^2-2uvx}{ab-x^2}.
\]
The physical \(x\) lies in
\[
0<x<\min\{bu/v,\;av/u\}.
\]
Indeed the single shunt at \(j\) leaves the \(oi\) entry of the inverse equal to \(u-vx/b>0\), and the single shunt at \(i\) leaves its \(oj\) entry equal to \(v-ux/a>0\). The product of the two upper bounds is \(ab\). Therefore the denominator is positive throughout the interval, and there
\[
\Phi'(x)=-\frac{2(bu-vx)(av-ux)}{(ab-x^2)^2}<0 .
\]
This certifies exactly one admissible root of the quadratic obtained from the measured \(d_{ij}\). It recovers the pair entry even if the physical conductance \(g_{ij}\) vanishes. Recover every entry of \(G\), then invert. The same formulas give a local analytic inverse at every physical data vector, by the positive denominators, positive radicands, and the strictly nonzero derivative. These quantities can be checked from the reconstruction and expose the local conditioning of the scalar inversions. A physical-model certificate also checks the reconstructed positive definiteness, off-diagonal signs, row sums, and forward responses.

The off-diagonal of \(H\) gives \(g_{ij}\). With known \(\ell\), \(c_i=((H\mathbf{1})_i-\ell_i)/s\). With unknown \(\ell\), take the difference \(H(s_2)-H(s_1)=(s_2-s_1)C\), then recover \(K\) and \(\ell=K\mathbf 1\). The count is \(1+2(n-1)+\binom{n-1}{2}=n(n+1)/2\). With fixed known losses, strictly positive complete-graph conductances and strictly positive capacities range over an open subset in dimension \(n(n+1)/2\). Fewer continuous real scalar outputs cannot be injective on this open set by invariance of domain, applied after appending zero coordinates. This lower bound concerns the total count for one \(s\) with known losses and fixed continuous experiments.

**Corollary.** With unknown losses, after recovering \(H\) at the first frequency, \(n\) adaptively designed additional scalar measurements at a common second frequency suffice. This brings the total count to \(n(n+3)/2\), the dimension of the unrestricted model with unknown losses.

Write \(v=G e_o\), \(w_i=G e_i\), and \(U_i=\alpha e_i e_i^{\mathsf T}\) for \(i\ne o\), with \(U_o=0\). Choose \(\alpha>0\) small enough so that the matrix \(M\) whose \(i\)-th row is the entrywise square of \((H+U_i)^{-1}e_o\) is invertible. This condition is achievable and can be checked from \(H\) alone. The updated column at \(i\ne o\) is \(v-\lambda_i w_i\) with \(\lambda_i=\alpha v_i/(1+\alpha G_{ii})>0\). Subtract the baseline row and divide by \(\lambda_i\). These rows tend to \(-2(v\odot w_i)^{\mathsf T}\) as \(\alpha\) tends to zero, where \(\odot\) is the entrywise product. The baseline row is \((v\odot w_o)^{\mathsf T}\). The limiting rows are independent because \(G\) is invertible and \(v>0\). Thus any decreasing sequence of positive trial amplitudes tending to zero eventually gives invertible \(M\), with no new measurements needed for this search.

Let \(c=(c_i)\), let \(\mu=\lambda_{\min}(H)>0\), and let \(c_{\max}=\max_i (H\mathbf 1)_i/s\). The physical \(c\) lies in the known convex box \(0\le c_i\le (H\mathbf 1)_i/s\). For a positive frequency increment \(\eta\), the new data vector is
\[
F_\eta(c)_j=e_o^{\mathsf T}\bigl(H+U_j+\eta\operatorname{diag}(c)\bigr)^{-1}e_o.
\]
The negative Jacobian divided by \(\eta\) consists of entrywise squared inverse columns, one per row. By the resolvent identity, the change of each inverse column from \(\eta=0\) in Euclidean norm is at most \(\eta c_{\max}/\mu^2\), and both columns have norm at most \(1/\mu\). Each squared entry changes by at most \(2\eta c_{\max}/\mu^3\). Consequently throughout the box,
\[
\left\|-M^{-1}DF_\eta(c)/\eta-I\right\|_2
\ \le\ \frac{2n\|M^{-1}\|_2\,\eta c_{\max}}{\mu^3}.
\]
Choose \(\eta>0\) to make the right side at most \(1/2\). Integrating the normalized Jacobian along the segment between any two box points \(c,c'\) gives
\[
\frac12\|c-c'\|_2
\ \le\ \|M^{-1}(F_\eta(c)-F_\eta(c'))/\eta\|_2
\ \le\ \frac32\|c-c'\|_2.
\]
The \(n\) additional scalar measurements therefore identify the capacities uniquely over the entire box. They can be decoded by solving the rational equations for \(c\) on this box, for instance via real quantifier elimination with exact data, and then \(\ell=H\mathbf1-sc\). The inequality gives a conditioning bound for this stage conditional on the recovered \(H\). The dimension comparison uses the open set of models with every edge, capacity and loss positive, and applies to continuous nonadaptive scalar data. The design attaining that count here uses adaptive choices after the first stage.

**Adaptive lower bound.** The two experiment counts are also optimal in the worst case for deterministic adaptive static scalar probes, even if each probe may choose any positive frequency, any port and any nonnegative shunt profile. Start with the open parameter family in which all allowed edge weights, capacities and unknown losses are strictly positive. Its dimension is the corresponding parameter count. Each fixed probe is a smooth real function of these parameters. Maintain a nonempty connected smooth local manifold of parameters giving an identical transcript. The protocol's next probe is fixed on that manifold. If its differential vanishes everywhere there, it is constant and the manifold can be retained. Otherwise choose a point with nonzero differential. The implicit function theorem gives a connected local patch of a response level set through that point of codimension one. Restrict to this patch and extend the transcript by the selected response. With fewer probes than the initial dimension, the final manifold still has positive dimension. It therefore contains distinct networks on which the adaptive protocol produces the same data and output. Every transcript constructed in this argument is realized by a physical network.

## 2. One scalar command for all static shunts

**Theorem 2.** The same \(H\) at one chosen \(s>0\) is identifiable by a single prescribed one-parameter shunt profile \(U(t)=\operatorname{diag}(0,t^{a_1},\ldots,t^{a_{n-1}})\), where vertex \(o\) takes the zero. There are explicit positive integer exponents \(a_i=O(n^2)\) such that measurements of the one-port transfer at \(O(n^3)\) fixed distinct positive commands determine the entire matrix. At each command only one scalar control value is supplied and all shunts follow their calibrated power laws. All experiments are static configurations.

There is also a constructive choice of at most \(n(n+1)+1\) fixed positive rational commands with the same uniqueness guarantee, using real quantifier elimination for the command design and the exact inverse.

Use integers \(b_i\) with all unordered pair sums \(b_i+b_j\) for \(i\le j\) distinct. To construct them for \(m=n-1>0\), take an odd prime \(p\ge\max(3,m)\) of size \(O(m+1)\), let \(i\) run from \(0\) to \(m-1\), and set
\[
b_i=2pi+(i^2\bmod p).
\]
If two sums of these integers agree, the sums of their two remainders below \(p\) agree, since they lie in \([0,2p)\). Thus the two index sums agree and the two sums of squares agree modulo \(p\). The products also agree modulo \(p\) by division by \(2\). The unordered pairs are the same, as they give the same roots of a monic quadratic over \(\mathbb F_p\) and all indices lie in \([0,p)\). Take \(B=\max b_i\), \(L=2B+1\), and \(a_i=L+b_i\). The exponent bands for one and two factors are disjoint, and all two-factor exponents are below \(3L\). If \(m=0\), the baseline alone suffices. [Erdős–Turán Sidon construction](https://doi.org/10.1112/jlms/s1-16.4.212)

For \(t\) near zero, expand the inverse using its convergent Neumann series,
\[
z(t)=e_o^{\mathsf T}\bigl(G-GU(t)G+GU(t)GU(t)G-\cdots\bigr)e_o .
\]
The constant coefficient is \(G_{oo}\). The coefficient at \(a_i\) is \(-G_{oi}^2\). At \(2a_i\) the coefficient is \(G_{oi}^2G_{ii}\). At \(a_i+a_j\), \(i<j\), the coefficient is \(2G_{oi}G_{oj}G_{ij}\). Every \(G_{oi}\) is strictly positive and is recovered by a positive square root, so these coefficients determine all entries. No term with three or more factors contributes to these exponents.

Let \(E_0=\sum_i a_i\). The determinant of \(H+U(t)\) and its \(oo\)-cofactor are polynomials of degree at most \(E_0\), by multilinearity in the diagonal entries. The denominator is positive for real \(t\ge0\). Read \(z(t)\) at \(2E_0+1\) distinct positive command values. The rational response of numerator and denominator degrees at most \(E_0\) is unique: the cross-multiplied difference of any two candidates vanishes at these values and has degree at most \(2E_0\). A candidate is found by solving the homogeneous linear interpolation equations for the numerator and denominator coefficients. For clarity, a nonzero solution cannot have zero denominator polynomial, as that would force its numerator to vanish at all samples and hence identically. The cross-multiplication against the true response still vanishes at every sample irrespective of zeros of the candidate denominator there, so the candidate represents the true function and cancellation recovers a function analytic at zero. Extract its specified Taylor coefficients, then use the reconstruction of Theorem 1. This proof does not assert favorable numerical conditioning of the interpolation or of the power laws.

For the smaller count, specialize the general \(2d+1\) experiment dimension argument. Let \(\mathcal H\) be the semialgebraic set of symmetric positive definite \(H\) with nonpositive off-diagonal entries and connected support. Its dimension is \(d=n(n+1)/2\). Take \(m=2d+1\) and consider the semialgebraic incidence set of \((H,H',t_1,\ldots,t_m)\) with \(H\ne H'\) in \(\mathcal H\) and equal readings at all listed commands. For each fixed distinct pair the possible command values where their readings agree are finite, because the two rational functions are distinct by the Taylor reconstruction. Thus the incidence fibres over pairs are finite and its dimension is at most \(2d\). Its image in command coordinates has dimension at most \(2d\), so its closure omits an open set of positive pairwise distinct commands. One can even restrict the commands to any fixed open interval of positive values. Enumerate tuples of rational commands and use real quantifier elimination to test whether there is any indistinguishable pair. The dimension argument proves termination. For these commands the exact inverse is the unique semialgebraic solution in \(\mathcal H\) of the rational measurement constraints. With exact real data this statement means quantifier elimination over the ordered field generated by the measured values, in an exact coefficient model. [Sontag's experiment bound](https://arxiv.org/abs/math/0111135)

## 3. Two globally switched configurations and a fixed dwell time

**Theorem 3.** Suppose known closed bounds \(0<c_i^-\le c_i\le c_i^+<\infty\) are available for each labeled vertex. Choose positive calibrated shunts \(d_i\) so that the known intervals \([d_i/c_i^+,d_i/c_i^-]\) are pairwise disjoint. Use only the two configurations \(K\) and \(K+\operatorname{diag}(d_i)\). For any fixed dwell time \(\delta>0\), \(O(n^2)\) adaptively selected one-port impulse experiments, each of length at most \(2n-1\) dwell intervals, recover all \(c_i,g_{ij},\ell_i\) in the exact measurement model. An experiment selects an ordered word of the two configurations, injects a unit impulse at \(o\) at its start, and reads the temperature or voltage at \(o\) at its end.

The shunt assignment is feasible by choosing the intervals in increasing order. The required dynamic range can grow rapidly if the capacity bounds are wide.

Put \(A=C^{-1/2}KC^{-1/2}\), \(D=\operatorname{diag}(d_i/c_i)\), and \(b=C^{-1/2}e_o\). In normalized coordinates \(x=C^{1/2}T\), the two dwell operators and the readout for a word \(w\) are
\[
S_0=\exp(-\delta A),\qquad S_1=\exp(-\delta(A+D)),\qquad q(w)=b^{\mathsf T}S_w b .
\]
Here a word denotes the corresponding matrix product, and an experiment applies its factors in reverse written order. The empty word is the immediate readout after the impulse. Both dwell operators are real symmetric positive definite. Let \(\mathcal R\) be the real span of the \(S_w b\). It is invariant under both \(S_j\), and hence under their real symmetric logarithms. For example, on the finite positive spectrum the logarithm is represented by an interpolating polynomial, so invariance under the matrix implies invariance under its logarithm. Thus \(\mathcal R\) is invariant under \(A\) and \(D\).

The spectrum of \(D\) is simple by separation of the calibration intervals. Its coordinate projections are polynomials in \(D\). Since \(b\) is a nonzero multiple of \(e_o\), it follows inductively that all other coordinate axes lie in \(\mathcal R\). Indeed, from a known \(e_i\) and a neighbor \(j\) with \(A_{ji}\ne0\), apply that polynomial projection to \(A e_i\) to obtain a nonzero multiple of \(e_j\). Connectedness gives \(\mathcal R=\mathbb R^n\). This argument holds for repeated eigenvalues in either mode and arbitrarily small positive individual edges.

Construct a basis of reachable words starting from the empty word. For each selected word \(w_i\), try \(S_0 S_{w_i}b\) and \(S_1S_{w_i}b\). Check linear dependence on the current candidates from their Gram matrix, whose entries are \(q(w_i^{\mathrm{rev}} w_j)\) by symmetry. Continue until \(n\) independent words are present. If the process were to exhaust all extensions before then, the current span would be invariant under both dwell operators, contradicting full reachability. At most \(2n\) candidate vectors are tested. Each test adds at most \(n+1\) scalar queries. A word of length \(j\) arises only after independent words along its construction chain have been accepted, so all words tested before the known rank \(n\) is achieved have length at most \(n-1\). Both their Gram queries and the additional queries \(q(w_i^{\mathrm{rev}} \sigma w_j)\) for \(\sigma=0,1\) therefore have length at most \(2n-1\).

Let \(G\) be the Gram matrix of the accepted basis, and \(J_\sigma\) its matrix with entries \(\langle S_{w_i}b,S_\sigma S_{w_j}b\rangle\). In the orthonormalized basis recover the simultaneous representatives \(\widehat S_\sigma=G^{-1/2}J_\sigma G^{-1/2}\) and the coordinates of \(b\). Take the real symmetric logarithms to get the representatives \(\widehat A,\widehat D\). The eigenvectors of \(\widehat D\) are the desired physical coordinate axes, each labeled by its unique calibration interval. Orient each by a positive inner product with the recovered vector \(S_0b\). This fixes all signs in physical coordinates, since \(S_0b\) is strictly positive there. Indeed choose \(a\) so \(aI-A\) is nonnegative. Then \(S_0=e^{-\delta a}\exp(\delta(aI-A))\), and the connected support ensures some strictly positive term of each entry of the exponential series. Finally \(c_i=d_i/D_{ii}\), \(K=C^{1/2}AC^{1/2}\), \(g_{ij}=-K_{ij}\), and \(\ell=K\mathbf1\).

This recovers the physical network rather than stopping at a realization class. The Gram and logarithm steps use standard exact realization and matrix functional calculus. The connected-support proof of full reachable rank and the labeled physical-coordinate reconstruction are the additional steps. The positive Gram matrix, the separated spectrum of the recovered diagonal change, and the sign and row-sum conditions give explicit checks for the measured reconstruction. A finite list of queries suffices, with no assumption about unknown mode symmetries or a generic realization. The theorem concerns exact identifiability, not error bounds for noisy measurements or a claim that fixed physical shunts are available in every application.

These are written mathematical proofs. Hardware performance and literature priority have not been independently established.
