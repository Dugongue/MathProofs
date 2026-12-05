# Undecidable prescribed-time identification for uniformly mixing Markov chains

**Theorem.** There are a fixed finite state space, a fixed affine rational generator pencil \(Q(\theta)\), a fixed rational initial distribution, and fixed positive integer sample times with the following property. An input consists of the known rational probabilities of emitting one binary observation from each hidden state. Within a computable family of such inputs, global identifiability and generic identifiability of the real parameter vector from the exact sampled probabilities are each co-c.e.-complete as index sets. Generic identifiability can mean singleton fibres outside a proper real algebraic subset of parameter space or almost everywhere. Generic finiteness with the algebraic exception convention is also co-c.e.-complete. Generic finiteness in the almost-everywhere sense holds on every input. Every full observation trajectory identifies its parameter globally.

The parameters range over one fixed open box with some unbounded coordinates. All off-diagonal rates are strictly positive, with a common positive lower bound. Every chain has the same uniform stationary distribution and reduces total variation between any two initial distributions to at most \(e^{-t}\) times its initial value. The initial distribution of the experiment is known and need not be stationary.

## 1. A bistochastic realization of a damped linear pencil

Use column distributions. A Markov generator has nonnegative off-diagonal entries and zero column sums. It is bistochastic if its row sums also vanish. For any rational affine matrix pencil \(A(\theta)\) of size \(d\), whose parameters have positive coordinates, put
\[
L=\frac12\begin{pmatrix}A&-A\\-A&A\end{pmatrix},
\qquad
G=L+\lambda(J-I),
\]
where \(J\) is the \(2d\)-dimensional uniform averaging matrix. Choose a positive rational affine \(\lambda\) for which \(\lambda/(2d)\) strictly dominates every \(|L_{ij}|\) throughout the domain. Taking the coefficientwise sum of absolute values of all entries of \(dA\) and adding a positive constant suffices. The signed blocks make both row and column sums of \(L\) zero, so \(G\) is bistochastic. On vectors \((z,-z)\), it acts as \(((A-\lambda I)z,-(A-\lambda I)z)\). On the uniform vector it vanishes.

For any fixed rational initial vector \(z_0\), choose a positive rational \(\alpha\) small enough that the uniform probability vector plus \(\alpha(z_0,-z_0)\) is a probability vector. For a rational row functional \(c\), the centered observable with values \((c,-c)/(2\alpha)\) then has expectation precisely \(e^{-\lambda t}c e^{tA}z_0\). Multiple readouts on one embedded pencil share the same \(\lambda\), initial distribution, and generator. This is an exact construction using only rational affine rates.

Products of independent bistochastic chains have the generator which sums the coordinate generators acting in their own factors. A product observable has expectation the product of its factor expectations from a product initial distribution. If \(G_0\) is any such product generator, the modified generator \(G_0+(J-I)\), with \(J\) now the uniform average on the entire product, adds a reset to the uniform distribution at rate one. Because \(G_0 J=JG_0=0\), every centered observable has its expectation multiplied by \(e^{-t}\) under this modification. For two trajectories the difference of their distributions is \(e^{-t}e^{tG_0}\) applied to the original difference, so the total variation bound has factor \(e^{-t}\). The modification makes every off-diagonal entry at least \(1/N\), where \(N\) is the fixed number of states.

## 2. The arithmetic detector before damping

Fix an integral polynomial \(P(n,\mathbf z)\) witnessing one c.e.-complete halting set, with positive integral witnesses \(z_i\), \(1\leq i\leq m\). This is the Davis–Putnam–Robinson–Matiyasevich theorem with a shift of witnesses. Fix a common degree bound \(d\ge1\) in the witness variables. For \(P_n(X)=\sum_\alpha c_{n,\alpha}X^\alpha\), take the homogeneous form
\[
\widetilde P_n(\eta,X)=\sum_\alpha c_{n,\alpha}\eta^{d-|\alpha|}X^\alpha.
\]
Use real parameters \(3<\eta<4\), \(x_i>2\), \(s>0\). Let \(q=(\eta,x_1,\dots,x_m)\). Put
\[
M_n(X)=\left(1+d\sum_\alpha |c_{n,\alpha}|\right)(5+\textstyle\sum_i X_i^2)^d,
\quad
B_n(q)=32\left(\widetilde P_n(q)^2+
M_n(X)^2(\sin^2\eta+\textstyle\sum_i\sin^2 x_i)\right).
\]
If \(P_n\) has no positive integral zero, \(B_n\ge2\) throughout the parameter box. In fact, round \(x_i/\pi\) to the nearest integer \(z_i\ge1\) and let \(\delta\) be the maximum coordinate difference from \(q\) to \((\pi,\pi\mathbf z)\). Then \(\delta\le\pi/2\), and the absolute values of all coordinates on the connecting segment are bounded by \(5+\sum_i x_i^2\). Differentiation along the segment gives
\(\lvert \widetilde P_n(q)-\pi^d P_n(\mathbf z)\rvert\le M_n(X)\delta\).
If \(M_n\delta\le1/2\), the square of the homogenized polynomial is at least \(1/4\). Otherwise the sine of the coordinate realizing \(\delta\) has absolute value at least \(2\delta/\pi\ge\delta/2\), so the weighted sine-square term exceeds \(1/16\). Conversely if \(P_n(\mathbf z)=0\), \(B_n\) vanishes at \((\pi,\pi\mathbf z)\), which lies in the open box.

Let \(T=m+2\) be the last sample time and use sample times \(1,\ldots,T\). These same components define a time-dependent detector \(D_n(t,q)\) by replacing \(\eta,x_i\) in the polynomial factors by \(\eta t/T,x_i t/T\) and replacing the sine arguments by those same scaled values. Then \(D_n(T,q)=B_n(q)\) and \(D_n(0,q)=0\). To produce the detector via a fixed linear pencil, take a constant state \(1\), ramps \(r_j'=q_j/T\) initially zero, and oscillators \((u_j',v_j')=(q_j v_j/T,-q_j u_j/T)\) initially \((0,1)\). The lifts to all state monomials of degree through the fixed degree of the detector polynomial are again linear constant-coefficient equations affine in \(q\), by the product rule. Their initial vector is rational and fixed. Applying Section 1 to this pencil gives centered readouts with expectations \(e^{-\lambda_D(q)t}D_n(t,q)\) and \(e^{-\lambda_D(q)t}\) on one fixed bistochastic factor. Only the first readout depends on the given seed \(n\).

## 3. A single probability implements the sample schedule

The clock factor is the signed embedding of the linear constant-coefficient chain producing \(1,t,t^2,\ldots,t^{T-1}\) from fixed rational initial values, by taking the derivative of each monomial. For the rational Lagrange interpolation polynomials \(\ell_j\) at the nodes \(1,\ldots,T\), its centered readouts have expectations \(e^{-\lambda_C t}\ell_j(t)\), with \(\lambda_C\) fixed independent of the parameters. Use the following extra Markov factors.

- For each of the first \(T-1\) parameter coordinates \(q_j\), two states with each direction's rate \(q_j/2\), initially in the first state, give centered signed readout \(e^{-q_jt}\).
- For the hidden parameter, a two-state factor of rate \(s/(2T)\) each way similarly gives \(e^{-st/T}\). A directed four-cycle with rate \(s/T\) on each edge, initially at vertex zero, gives \(e^{-st/T}\sin(st/T)\) by reading the sine weights \((0,1,0,-1)\) along the cycle. Indeed these weights are the imaginary parts of the powers of \(i\), so their expectation is the imaginary part of \(e^{(i-1)st/T}\).

Take the product of the clock, detector, and all these factors, and add the uniform reset of Section 1. On its finite state space take a centered rational row \(L_n\) which sums the products of the relevant factor readouts. For each \(j<T\) use clock \(j\) times base factor \(j\). The final term uses clock \(T\) times the sum of detector times hidden exponential, and the detector's constant readout times the hidden sine. Each summand is centered under the uniform law because its clock readout is centered. Put the binary observation probability at state \(a\) equal to \(1/2+\kappa_n L_n(a)\), with rational \(\kappa_n>0\) small enough that all these probabilities lie strictly between \(1/4\) and \(3/4\). The observed probability therefore equals
\[
\frac12+\kappa_n e^{-(1+\lambda_C)t}
 \left[\sum_{j<T}\ell_j(t)e^{-q_jt}+
 \ell_T(t)e^{-\lambda_D(q)t-st/T}(D_n(t,q)+\sin(st/T))\right].
\]
All state dimensions and dynamics, the initial law, and the sampling times are fixed. Only the rational binary observation channel varies with \(n\).

## 4. Identification and nonidentification

The sample at \(j<T\) determines \(q_j\) strictly monotonically. Once these coordinates are fixed, the last sample determines the level of \(g_b(s)=e^{-s}(b+\sin s)\) with \(b=B_n(q)\). If there is no witness then \(b\ge2\), and
\[
g_b'(s)=e^{-s}(\cos s-\sin s-b)<0,
\]
so the sampled map is globally injective. If there is a witness, take a point \(q_*\) where \(b=0\). Choose \(s_*\in(2\pi,5\pi/2)\) sufficiently near \(2\pi\) that \(g_0(3\pi)=0<g_0(s_*)<g_0(5\pi/2)\). These two strict inequalities persist for all \((q,s)\) in an open neighborhood. The intermediate value theorem supplies a distinct hidden parameter between \(5\pi/2\) and \(3\pi\) giving the same sample. Thus a nonempty Euclidean open set of parameters fails identifiability, so both generic conventions fail. This proves the asserted index-set completeness.

For each \(q\) with \(B_n(q)<1\), the level \(g_b(s)=0\) has infinitely many positive solutions. If the input halts, this happens on a nonempty open set of \(q\). Every polynomial in \((q,s)\) vanishing on this exceptional parameter set vanishes identically: at each \(q\) in that open set it has infinitely many zeros as a polynomial in \(s\), so all its coefficients vanish on the open set. Thus there is no proper real algebraic exceptional set outside which all parameter fibres are finite. For each \(q\), every nonzero level of \(g_b\) has finitely many preimages, because \(g_b\) tends to zero at infinity and is nonconstant analytic on a neighborhood of every bounded interval including \(s=0\). Each zero-level slice is countable, being a solution set of \(\sin s=-b\). Fubini's theorem gives measure zero for the set of all parameters in zero-level fibres, establishing generic finiteness almost everywhere for every seed.

Finally, the full trajectory recovers \(q\) by its samples. Holding \(q\) fixed, the derivative at zero of the last term in brackets determines \(s\), with coefficient \(\ell_T(0)/T\ne0\). In fact the term being damped vanishes at zero, so the damping contributes no derivative involving \(s\), whereas the hidden sine contributes \(s/T\). The detector and earlier terms are then known. The full trajectory is consequently globally identifiable for every seed.

## Relation to prior work

This strengthens the portfolio's prescribed-time ODE result by imposing Markov positivity, uniform mixing, and one fixed affine generator. The older construction obtains undecidability of generic finiteness under both generic conventions. Here the exponential damping makes all nonzero levels finite, and the zero-level fibres separate the algebraic and measure conventions. The signed block realization shares the positive transfer idea in the portfolio's entanglement and stationary channel work. The observation is the binary marginal probability from separately initialized experiments at prescribed times. Whole sample-path laws and randomly timed observations are different identification tasks. [Prior prescribed-time ODE result](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/MemoryInvariantTransfers/SampledODE.md) · [Open Problem 6 and its sampled-identifiability definitions](https://link.springer.com/article/10.1007/s11538-022-01088-2) · [Positive doubly stochastic discrete-time cutpoint construction, Rote](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.MFCS.2025.86)

