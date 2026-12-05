# Entanglement undecidability in a fixed stationary quantum source

## Theorems

There are a fixed finite-dimensional memory, a fixed finite visible alphabet with a qubit per site, one fixed primitive rational channel on the memory, and one fixed rational stationary memory state with the following property. From a nonnegative integer \(t\), one can compute a rational output map using this memory channel. The resulting stationary family \(\rho^{(t)}_\ell\) has a consecutive marginal with negative partial transpose across its first site versus the rest if and only if machine \(t\) halts. If the machine does not halt, every consecutive marginal is fully separable. If it halts, the partial transpose has a negative eigenvalue at every sufficiently large length. The set of affirmative inputs is computably enumerable complete. The same construction works when the input to the test is the rational one-site postprocessing map on the outputs of one fixed stationary primitive **pure-ancilla** quantum source.

The memory channel reduces trace distance to at most half per step. The visible classical flag process, stationary memory state, and one-site density matrix are independent of \(t\). For a retained opening and its closing flag, the register at the closing site is a depolarized partner of the qubit at the opening site. The hidden transition matrices for the interior flags are fixed, commute, and are strictly positive doubly stochastic matrices. There is no computable bound on the first entangled length for positive inputs as a function of the input-description length.

## Arithmetic register

Use one fixed integral polynomial \(U(t,x_1,\ldots,x_s)\) from the Davis–Putnam–Robinson–Matiyasevich theorem, with \(t\) in the halting set exactly when \(U(t,x)=0\) for some \(x\in\mathbb N^s\). Put \(J_t(x)=1-2U(t,x)^2\). Its sign is positive exactly at a witness. Let \(v(x)\) be the column of monomials of total degree at most a fixed bound on the degree of the \(J_t\) in \(x\), and write \(J_t(x)=c_t v(x)\) using a coefficient row \(c_t\). Fix \(A_0=I\) and the translation matrices \(A_i v(x)=v(x+e_i)\) for \(1\leq i\leq s\). Translation composition and linear independence of monomials imply that the \(A_i\) commute. For \(w\) over \(\{0,\ldots,s\}\),
\[
c_t A_{w_1}\cdots A_{w_m} v(0)=J_t(k_1(w),\ldots,k_s(w)),
\]
where \(k_i(w)\) counts letter \(i\). Letter \(0\) permits padding.

If \(N\) is twice the number of monomials, let \(\omega\) be the uniform row on \(N\) states, \(Z=\mathbf1\omega\) the uniformly averaging matrix, and set
\[
E_i=\frac12\begin{pmatrix}A_i&-A_i\\-A_i&A_i\end{pmatrix},
\qquad
T_i=Z+\beta E_i .
\]
Choose a fixed positive rational \(\beta\) small enough that every entry of every \(T_i\) is positive. The row and column sums of \(E_i\) vanish, so \(T_i\) is doubly stochastic and \(\omega T_i=\omega\). The products \(E_i E_j\) encode \(A_i A_j\) by the same block formula. Also \(Z E_i=E_i Z=0\) and \(Z^2=Z\). Thus all \(T_i\) commute. Put \(h=\binom{v(0)}{-v(0)}\). Its entries lie in \(\{-1,0,1\}\), and \(\omega h=0\). With
\[
 \pi_t=\omega+\gamma_t(c_t,-c_t),
 \qquad
 \gamma_t=\frac{1}{4N(1+\sum_j |c_{t,j}|)},
\]
both \(\pi_t\) and \(2\omega-\pi_t\) are positive probability rows. The zero-sum signed row \((c_t,-c_t)\) evolves under \(T_i\) as \(\beta(c_t A_i,-c_t A_i)\). This gives, including the empty word,
\[
\pi_t T_{w_1}\cdots T_{w_m}h
 =2\gamma_t\beta^m J_t(k_1(w),\ldots,k_s(w)).
\tag{1}
\]

## A fixed stationary generator

The memory Hilbert space is \(\mathbb C|I\rangle\oplus\bigoplus_{j=1}^N\mathbb C^2_j\). A step first dephases between the displayed sectors. The visible site has orthogonal flags \(I,B,F,E,0,\ldots,s\) and one qubit. Use the following completely positive operations on the sector indicated, retaining the output flag as a classical label.

- In the idle sector \(I\), with probability \(1/2\) emit flag \(I\) with a fixed qubit in \(|0\rangle\) and stay idle. With the remaining probability \(1/2\) draw \(j\) uniformly, create a Bell pair \(\Phi=(|00\rangle+|11\rangle)/\sqrt2\), and place its second qubit in the active memory sector \(j\). With probability \(b_{t,j}=\pi_{t,j}/(2\omega_j)\), emit flag \(B\) and retain the first Bell qubit as the visible qubit. Otherwise emit flag \(F\), erase the first Bell qubit and emit \(I_2/2\) in its place.
- In an active sector \(j\), with probability \(1/2\) emit flag \(E\), apply the depolarizing channel \(D_{\lambda_j}(X)=\lambda_j X+(1-\lambda_j)\operatorname{Tr}(X)I_2/2\) to the stored qubit and put the result in the visible qubit. The memory becomes idle. Here \(\lambda_j=1/3+h_j/6\), so \(1/6\leq\lambda_j\leq1/2\). With the remaining probability \(1/2\) choose a uniform letter \(a\), emit the letter and \(|0\rangle\), and update the classical sector using \(T_a\), carrying the memory qubit unchanged.

Every map is completely positive and the instrument sums to a trace-preserving map. Its superoperator entries are rational, including the preparation of \(|\Phi\rangle\langle\Phi|\). Tracing out the visible site yields a single channel \(\mathcal E\) independent of \(t\). In both an idle and an active sector a probability-\(1/2\) branch resets the memory to \(I\). Hence \(\mathcal E=(R+\mathcal U)/2\), where \(R(X)=\operatorname{Tr}(X)|I\rangle\langle I|\) and \(\mathcal U\) is a channel. Trace-norm contraction on Hermitian traceless inputs follows from positivity and trace preservation of \(\mathcal U\). Also \(\mathcal E^2\) maps every nonzero positive operator to a positive definite one. A positive idle weight is obtained at the first step from the reset, and from the idle sector the next memory output has positive idle weight and a positive multiple of \(I_2\) in every active block. The state
\[
 \sigma=\tfrac12|I\rangle\langle I|
      \oplus \bigoplus_{j=1}^N \tfrac12\omega_j I_2/2
\]
is stationary. This follows from the fixed opening distribution \(\omega\), the stationary interior distributions \(\omega T_a=\omega\), and equal opening and closing probabilities. It is faithful and rational.

For a fixed-source implementation, use a fixed output instrument that at every opening emits a flag \(O_j\) recording the chosen \(j\) and keeps the first Bell qubit. Its other branches are unchanged. Take a Stinespring isometry of this instrument, emitting the environment alongside the flag and qubit. This defines one pure-ancilla source and has the same memory channel \(\mathcal E\). It can be implemented with algebraic amplitudes by factoring its rational positive Choi matrix over the algebraic numbers. On each output apply a channel that first discards the environment, reads the classical flag, and on \(O_j\) performs the prescribed \(B/F\) relabelling and erasure. This local postprocessing is rational, and doing it at each site gives the same stationary process even though the source alone is fixed and pure-ancilla. The indexed process is the visible postprocessed output.

## Exact separability reduction

Condition a consecutive interval on its classical flag string. Conditional on an opening \(B\), the hidden starting distribution is \(\pi_t\). Subsequent letter choices and the closing probability are independent of the hidden state. Thus a complete `B w E` block has a Bell-diagonal endpoint state
\[
  \tau(\overline\lambda)=\overline\lambda |\Phi\rangle\langle\Phi|
         +(1-\overline\lambda) I_4/4,
  \qquad \overline\lambda=1/3+\pi_t T_w h/6.
\tag{2}
\]
Its partial transpose has eigenvalue \((1-3\overline\lambda)/4\) on the antisymmetric line, and three eigenvalues \((1+\overline\lambda)/4\). For an explicit separable decomposition at the threshold, write \(Q_{u,\pm}=(I_2\pm \sigma_u)/2\) for the eigenprojections of the three Pauli matrices, and use the uniform average of the six states \(Q_{u,\pm}\otimes\overline{Q_{u,\pm}}\). Expanding gives \(I_4/4+\sum_u\sigma_u\otimes\overline{\sigma_u}/12=\tau(1/3)\). For \(0\leq\overline\lambda\leq1/3\), mix this with \(I_4/4\). A negative partial transpose excludes separability because partial transposition preserves positivity of product states. Thus throughout the interval \([1/6,1/2]\) the separability threshold is exactly \(1/3\). A complete opening \(F\) instead has a tensor product of mixed one-qubit endpoint states, since erasure breaks the Bell pair at its opening. The middle qubits are fixed product states. An interval that starts within a block starts with a classically weighted maximally mixed memory qubit, as the state is \(\sigma\) and the earlier emissions are traced out. It therefore receives a maximally mixed qubit at a closing without an opening. An interval that ends inside a block traces out the stored qubit and has a maximally mixed opening qubit. Different complete blocks and any incomplete boundary blocks factor conditionally on the flags, because each closing resets to a fixed idle state and all later randomness is freshly generated. These facts cover every finite flag string of positive probability, including strings with no openings or no closings.

When \(t\) never halts, (1) is negative for every word. Every conditional quantum state for a visible flag string is then fully separable. The whole marginal adds classical projectors and takes a convex combination of the corresponding product decompositions, so it is fully separable. When \(t\) halts, choose a witness-count word \(w\). The interval whose flag word is exactly `B w E` has positive probability, since the stationarity process has positive idle weight, the probability of flag \(B\) is \(1/4\) conditioned on idle, all letters have positive probability, and the closing has probability \(1/2\). Its flag block inside the interval's density matrix has negative partial transpose on the first site by (1) and (2). Partial transpose preserves the blocks indexed by classical basis flags. Padding \(w\) by zero letters yields a witness at every sufficiently large length. The same argument shows that having all marginals PPT across their first-site cuts is equivalent to all being fully separable in this family. The one-site flag probabilities do not depend on the input because \(\sum_j \omega_j b_{t,j}=1/2\) and other flag choices have fixed probabilities. Each opening or closing qubit is locally maximally mixed and all other flags carry the fixed qubit.

The halting equivalence proves the claimed reduction; witness words can also be enumerated and tested by exact rational arithmetic. A computable upper bound in the description length on the first positive length would decide the halting problem by testing the finitely many lengths up to that bound. For the postprocessed fixed pure source formulation, complete knowledge of the generator and its stationary memory therefore still does not provide an algorithm for the unbounded-length entanglement question.

## A single tunable coin and the exact entangled parameter set

The same conclusion holds for a fixed one-parameter family in which the only tunable operation is the bias \(u\in[0,1]\) of a classical coin tossed twice per opening. The output map is quadratic in \(u\) and rational at each rational parameter. Its set of parameters with an entangled consecutive marginal is exactly
\[
[0,1]\ \cap\
\bigcup_{n\text{ halts}}
\left(\frac{1}{n+1+1/4},\frac{1}{n+1-1/4}\right).
\tag{3}
\]
In particular the intervals are disjoint, and positivity on rational \(u\) is c.e.-complete.

To construct this variant, add a letter counting a new nonnegative integer \(n\), so the register counts \(n,x_1,\ldots,x_s\). Use the uniform-degree polynomial
\[
 J(u,n,x)=u^2/16-\bigl((n+1)u-1\bigr)^2-U(n,x)^2.
\]
Its coefficient row \(c(u)\) for the monomials in \(n,x\) is quadratic in \(u\). Use the same affine signed-row embedding with a single fixed positive rational \(\gamma\) instead of \(\gamma_t\). For the coin implementation, write \(c(u)=(1-u)^2c_0+2u(1-u)c_1+u^2c_2\) in the quadratic Bernstein basis. All three rows are rational. Choose \(\gamma\) small enough that each \(\omega\pm\gamma(c_i,-c_i)\) is strictly positive. With two independent tosses of success probability \(u\), choose the opening rule belonging to \(c_i\) when exactly \(i\) succeed. This gives the opening distribution \(\pi(u)=\omega+\gamma(c(u),-c(u))\) according to the same calculation that gave \(\pi_t\). The complementary \(F\) branch keeps the memory transfer fixed. Equation (1) and the stationary block computation now apply with sign \(J(u,n,x)\).

If \(0\leq u\leq1\) and \(U(n,x)\ne0\), the integer square gives \(J(u,n,x)\leq1/16-1<0\). When \(U(n,x)=0\), positivity is exactly \(|(n+1)u-1|<u/4\). For \(u=0\) no witness is possible, and for \(u>0\) solving the two inequalities gives (3). The intervals belonging to distinct integers are disjoint because their reciprocals lie in disjoint open intervals of radius \(1/4\) around \(n+1\). The rational \(u=1/(t+1)\) tests whether \(t\) halts. For rational \(u\), the integer counts and exact strict inequalities can be enumerated. This proves both the one-parameter claim and its exact locus.

## Sources and verification

The earlier fixed commuting tensor-network proof uses Diophantine count shifts and an entanglement threshold for chains whose shorter marginals need not be consistent. The present proof imposes one stationary primitive generator, a fixed transfer channel and memory state, and commuting positive classical transitions, using reset branches and locally postprocessed emissions. The spectral reconstruction theory for stationary pure-ancilla processes identifies their dynamics from finite exact output data. This construction fixes those dynamics while varying a one-site postprocessing; it supplies the unbounded property as a distinct question. These are the crossovers between December 4 ranks 25 and 28. [Fixed open-boundary result](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/TensorHaltingThresholds/Network.md) · [Stationary reconstruction](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/InvariantConjectures/Quantum.md)

The Diophantine representation is a classical input. Rote proves strict-cutpoint undecidability with fixed positive doubly stochastic transition matrices and varying initial distribution. The quantum conclusion here makes the stationary memory law, transition and underlying source fixed, and limits the input to a single quadratic coin-bias family. Kliesch–Gross–Eisert address positivity of matrix-product operators. Here the output maps generate valid states at every length and the decision concerns entanglement. This is a written proof with Lean-verified supporting scalar identities, and the publication-priority assessment is provisional. [Jones](https://doi.org/10.2307/2273588) · [Horodecki–Horodecki–Horodecki](https://arxiv.org/abs/quant-ph/9605038) · [Rote](https://doi.org/10.4230/LIPIcs.MFCS.2025.86) · [Kliesch–Gross–Eisert](https://arxiv.org/abs/1404.4466) · [Guţă–Kiukas](https://arxiv.org/abs/1402.3535)
