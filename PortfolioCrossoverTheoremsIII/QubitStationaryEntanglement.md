# Undecidable entanglement with one physical qubit per site

## Theorem

There is one fixed finite-dimensional primitive pure-ancilla quantum Markov source, and a family of one-site output maps to a single qubit parametrized by a coin bias \(u\in[0,1]\), with the following properties.

1. The resulting stationary chain has exactly one visible qubit per lattice site, with one-site density matrix \(I_2/2\). It has no additional visible registers. Its memory transfer channel and faithful stationary memory state are fixed and rational. It contracts trace distance by a strict fixed factor after a fixed number of steps.
2. The output map is rational at rational \(u\), polynomial of degree at most two in \(u\), and uses two tosses of the same coin where the parameter is needed.
3. On rational \(u\), it is computably enumerable complete to decide whether some consecutive marginal is NPT across its first qubit versus the rest. If the answer is positive, every sufficiently long consecutive marginal has that property. If the answer is negative, all finite marginals are fully separable.

The affirmative set, as a subset of \([0,1]\), is exactly the intersection with \([0,1]\) of
\[
  \bigcup_{n\text{ halts}}
      \left(\frac1{n+1+1/4},\,\frac1{n+1-1/4}\right).
\tag{1}
\]
A binary code implemented within the visible qubits is used in the proof. A product measurement of code positions leaves the two endpoint qubits intact.

## Fixed renewal operations with the parameter only at a closing site

Let \(U(n,x_1,\ldots,x_s)\) be one fixed integer polynomial representing the halting set by solvability in nonnegative integers. Use a finite alphabet \(\mathcal A\) with a padding letter \(0\) and one letter for each variable \(n,x_1,\ldots,x_s\). For its count vector write \(y=(n,x)\) and define the signed score
\[
 R(u,y)=u^2/16-\big((n+1)u-1\big)^2-U(n,x)^2.
\tag{2}
\]
Let \(v(y)\) be the column of all monomials of degree at most the fixed degree bound in \(y\), and \(c(u)\) its coefficient row so that \(R(u,y)=c(u)v(y)\). Translation by the unit count of letter \(a\) is \(v(y+e_a)=A_a v(y)\), with the padding translation the identity. These matrices commute. We transpose the translations to put all parameter dependence at the end of a block. Set \(B_a=A_a^\top\). Let \(\omega\) be the uniform row on twice the monomial dimension and set
\[
 T_a=\mathbf1\omega+\frac{\beta}{2}\begin{pmatrix}B_a&-B_a\\-B_a&B_a\end{pmatrix},
 \qquad
 \pi=\omega+\gamma(v(0)^\top,-v(0)^\top).
\]
Choose fixed positive rational \(\beta,\gamma\) sufficiently small, so the \(T_a\) are strictly positive doubly stochastic and \(\pi\) is a strictly positive probability row. The centered block matrices have row and column sums zero and multiply by the same block formula, so the \(T_a\) commute. Choose a fixed positive rational \(\delta\) small enough that \(h(u)=\delta\binom{c(u)^\top}{-c(u)^\top}\) has coordinates in \([-1,1]\) for \(u\in[0,1]\). Then
\[
 \pi T_w h(u)=2\gamma\delta\,\beta^{|w|}R(u,y(w)).
\tag{3}
\]
The uniform row contributes zero, and the signed row is multiplied by the transposed translations. The translation order is immaterial.

The old memory is the direct sum of a one-dimensional idle sector and an active qubit for each hidden classical index \(j\). Dephase between the sectors each step. In idle, with probability \(1/2\) emit an idle flag and a maximally mixed qubit, staying idle. Otherwise emit flag \(B\) and one half of a fresh Bell pair, placing the partner in a sector sampled from the fixed row \(\pi\). In an active sector, with probability \(1/2\) emit flag \(E\), emit the stored qubit, and replace the memory by idle. Otherwise choose a uniform letter \(a\), update the active index by \(T_a\), and emit the letter and a fresh maximally mixed qubit, leaving the stored qubit untouched. At the closing payload output, apply the depolarizing channel \(D_{\lambda_j(u)}\) to the emitted qubit using the old active index, where \(\lambda_j(u)=1/3+h_j(u)/6\) and \(D_\lambda(X)=\lambda X+(1-\lambda)\operatorname{Tr}(X)I_2/2\). To implement it with two tosses, express \(\lambda_j(u)\) in the degree-two Bernstein basis and choose the depolarizing map associated with the number of successes. The fixed scaling \(\delta\) can be chosen so that all three coefficients are in \([1/6,1/2]\) for every \(j\).

The old memory channel \(\mathcal E\) is independent of the terminal depolarization and has a reset-to-idle summand of weight \(1/2\) from either type of sector. The unique normalized stationary memory is idle with probability \(1/2\) and active with row \((1/2)r\) and maximally mixed qubit, where
\[
  r=\tfrac12\pi+\tfrac12 r\,\overline T,\qquad
  \overline T=|\mathcal A|^{-1}\sum_{a\in\mathcal A}T_a .
\]
The linear system has the explicit rational solution \(r=\pi(2I-\overline T)^{-1}\), which is a strictly positive probability row by the geometric-series expansion. Call the full stationary density \(\sigma\). The square of \(\mathcal E\) sends every nonzero positive operator to a positive definite one, since the reset supplies idle mass and the idle branch subsequently gives strictly positive weights to all active sectors as well as idle. All subsequent powers are also strictly positive on nonzero positive inputs, because \(\mathcal E\) fixes the faithful \(\sigma\).

Conditional on a complete flagged renewal block \(B\,w\,E\), the two endpoint qubits are in
\[
  \tau(\lambda)=\lambda|\Phi\rangle\langle\Phi|+(1-\lambda)I_4/4,
  \qquad
  \lambda=1/3+\pi T_w h(u)/6 .
\tag{4}
\]
The interior qubits are separate maximally mixed states. The state in (4) is separable for \(\lambda\le1/3\), and is NPT for \(\lambda>1/3\). Indeed its partial transpose has antisymmetric eigenvalue \((1-3\lambda)/4\). At the threshold it is the uniform mixture of the six product states of corresponding eigenprojections of the three Pauli matrices on one side and their complex conjugates on the other. Mix this with \(I_4/4\) for smaller \(\lambda\). If every score is nonpositive, conditioned on any finite flag word all payloads are fully separable. Incomplete blocks contain at most one endpoint and that endpoint is maximally mixed. Complete blocks factor across resets.

## Binary token scheduling

The old operations so far describe which payload qubit should be emitted and which flag \(f\) it carries. Encode each flag by a fixed binary string of common length \(k\), and Manchester-encode its bits by \(b\mapsto b(1-b)\); denote the resulting word \(M(f)\). Each old output is emitted as one token
\[
    \text{payload qubit}\;\;10\;\;111111\;\;01\;\;M(f)\;\;10.
\tag{5}
\]
Independently toss a fair coin per token and either use the displayed classical suffix or complement its every bit. The payload qubit is untouched by this coin. Independently after each token, either emit one extra maximally mixed spacer qubit or emit no spacer, with probabilities \(1/2\) each. The next old memory operation runs only when its next payload is emitted. Every token has the same deterministic length \(R_0=13+2k\) before its optional spacer.

There is no run of six consecutive identical bits in the computational-basis record outside the displayed delimiter. In \(M(f)\) every run has length at most two. The adjacent guards in (5) bound the runs crossing into or out of \(M(f)\) by three, and prevent extending the delimiter itself. Across a token boundary the last guard bit, optional spacer, next payload bit, and first guard bit give at most four consecutive identical bits, since both guards are alternating. This remains true for each outcome of a computational-basis measurement of all payloads and spacers, and both coin values. Consequently a projective event demanding six consecutive \(1\)'s identifies the delimiter of one uncomplemented token exactly.

Every emitted qubit is locally maximally mixed. Payload and spacer qubits are so even before averaging the suffix coin. Each individual suffix position is a classical bit xor an independent uniform bit. The visible qubits carry no separate classical flag register.

## Primitivity of the qubit-time source

Use a finite scheduler with a ready sector carrying the old memory, code sectors labelled by the already determined flag \(f\), complement choice and suffix position, and a spacer sector. The update at ready applies the old instrument once and emits its payload. At each code step, emit the designated basis bit and advance the clock. After the last suffix bit choose ready or spacer by the independent fair coin. The spacer emits \(I_2/2\) and enters ready. These are completely positive operations with rational coordinates. For a code sector \(f\), take as its memory space the support of \(\mathcal I_f(\sigma)\), where \(\mathcal I_f\) is the unnormalized old memory operation after tracing its payload. This space contains the outputs of \(\mathcal I_f\) on every positive old memory input by comparison with a positive multiple of the faithful \(\sigma\). Every displayed code sector has positive stationary weight.

The faithful stationary state of the scheduler has ready block \(q\sigma\), code block \(q\mathcal I_f(\sigma)/2\) at every suffix position for each complement value, and spacer block \(q\sigma/2\), where \(q=(R_0+1/2)^{-1}\). The equations follow by deterministic propagation of code sectors, by \(\sum_f\mathcal I_f(\sigma)=\sigma\) at completion, and by the separate spacer coin. In the old memory's computational direct-sum basis, the sector operators are rational; compression to the reachable support can be taken in positional sector coordinates because each flag leaves either an idle scalar, a subset of active sectors, or all active sectors with maximally mixed qubit.

For primitivity, dephase all scheduler sectors on entry. Starting in any sector, there is a positive-probability path to ready in a bounded number of physical steps, preserving a nonzero old positive operator. From ready, any \(m\) complete tokens with a specified pattern of \(j\) spacers, \(0\le j\le m\), has length \(mR_0+j\) and induces a strictly positive scalar multiple of \(\mathcal E^m\) when all old flags are summed. For \(m\ge2\) the old output is positive definite. Every sufficiently large integer is in one of the integer intervals \([mR_0,m(R_0+1)]\) with \(m\ge2\), since consecutive intervals have no missing integer once \(m\ge R_0-1\). From a ready full-rank old state, every target scheduler sector is reached in a bounded number of steps with a positive definite operator on that sector. For a code sector this follows by comparing the old state below with a positive multiple of \(\sigma\), and for ready and spacer from faithfulness of the complete old channel. Choose a single sufficiently large total length so that, for any of the finitely many initial and final sectors, subtracting the initial and final path lengths leaves an allowed complete-token length. For any positive nonzero input, a positive diagonal block supplies one initial path, and the construction supplies a positive definite contribution in every final sector. Thus this fixed power of the scheduler channel is strictly positive. It also has a fixed strict trace-distance contraction: compactness gives a constant \(\varepsilon>0\) for which the outputs of all normalized positive inputs under this power dominate \(\varepsilon I\). Applying this bound to both normalized positive and negative parts of a traceless Hermitian input gives a common trace-distance contraction factor strictly below one.

For the fixed pure-ancilla realization, keep the old closing index \(j\) alongside an unaltered closing payload before terminal depolarization, and give the emitted register a fixed auxiliary indicator identifying those closing branches. At all other times the fixed instrument emits the predetermined or mixed output in (5). Dilate the whole fixed finite instrument by one Stinespring isometry, emitting its environment as part of the local source output. The local postprocessing discards that environment and the indicator, applies \(D_{\lambda_j(u)}\) only at a closing payload, and returns the single qubit. The fixed source has the same primitive memory channel. The indicator and \(j\) are absent from the postprocessed physical chain.

## Exact recovery of a witnessing block

Suppose \(R(u,y(w))>0\) for a word \(w\). Observe a physical interval beginning at the candidate opening payload qubit and extending through the full suffix of the candidate closing token. Set the hypothesized spacer count to zero throughout and use uncomplemented suffixes. Measure the indicated delimiter and flag-code positions in the computational basis, postselecting on the record for \(B\,w\,E\), and leave the opening and closing payloads untouched.

The first demanded delimiter fixes the position of the opening payload because its offset in (5) is fixed, with no spacer inside a token. Every subsequent demanded delimiter is at distance \(R_0\) from the preceding one. Actual token delimiter gaps are \(R_0\) or \(R_0+1\), so precisely these successive tokens occur and no spacers intervene. The required delimiter values also certify the uncomplemented orientations. The Manchester bits then identify every indicated flag. This postselection has positive stationary probability because the initial ready and idle weights, every opening, every required letter and closing, and all required scheduler choices have positive probability. The two surviving endpoint qubits are exactly (4). In particular they are NPT. The measurement and the trace discarding everything except the last payload act on the complement of the first qubit only. Such operations preserve PPT across the first qubit versus its complement, so the original entire interval is NPT across that cut. Every longer consecutive interval is NPT across its first qubit too, since taking its prefix would otherwise preserve PPT.

If every score is nonpositive, each finite visible marginal is fully separable. To see this for an observation window not aligned with token boundaries, condition on its starting scheduler phase, the finitely many subsequent spacer choices, code orientations, and old flags that contribute to the observation. The resulting selected payloads are a subset of a conditional old flagged state. If the initial phase is inside an existing token, its old block is proportional to \(\mathcal I_f(\sigma)\), which is the old flag-conditioned stationary memory with the preceding payload traced out. Thus the same separability argument applies. The code and spacer qubits are product states conditional on this data, and ignoring the data takes a convex combination. Arbitrary finite sets then follow by tracing unselected sites in an interval.

Finally, for \(u\in[0,1]\), a nonzero \(U(n,x)\) contributes a square at least one to (2), making the score negative. If \(U(n,x)=0\) and \(u>0\), positivity is exactly \(|(n+1)-1/u|<1/4\). Each count tuple appears in some word. This gives (1), and \(u=1/(t+1)\) is affirmative exactly for halting \(t\). Rational inputs admit exact enumeration of words and positivity of (2), proving the claimed c.e. completeness.

## Attribution and scope

The portfolio's open-boundary result encodes halting in a commuting tensor network with large flagged internal sites. The earlier stationary crossover supplies the renewal construction with visible flag and qubit registers. Here the transposed stochastic embedding moves the entire input to a terminal qubit channel, and the self-synchronizing scheduler removes the separate physical flag register while preserving a common primitive transfer. The test is on the resulting qubit state itself; local projections onto certain qubit code positions only prove the positive case. The halting input is not hidden in the choice of source or finite clock. This is a written proof. External priority for the qubit restriction remains provisional. [Portfolio open-boundary theorem](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/TensorHaltingThresholds/Network.md) · [DPRM representation](https://doi.org/10.2307/2273588) · [Fixed stochastic automata](https://doi.org/10.4230/LIPIcs.MFCS.2025.86) · [MPO positivity undecidability](https://arxiv.org/abs/1404.4466)
