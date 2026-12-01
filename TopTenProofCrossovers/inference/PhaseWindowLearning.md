# Sharp shot complexity with a bounded number of phase interrogation times

A single globally identifiable oscillator already shows a sharp distinction between exact identifiability and stable finite-sample learning. If the frequency lies in an interval of width \(B\), and the experiment can use only \(m\) batches of equal-time shots, the number of independent qubits needed for uniformly accurate frequency recovery grows as \(B^{2/m}\), for fixed \(m\). This lower bound allows adaptive batch choices and entangled measurements on the outputs.

Fix \(m\ge1\) and \(B\ge3\). An unknown \(s\in[0,B]\) generates the one-qubit state
\[
|\psi_s(t)\rangle=\frac{|0\rangle+e^{ist}|1\rangle}{\sqrt2},
\qquad 0\le t\le1 .
\]
An experiment has at most \(m\) batches. Within a batch, it obtains \(n_j\) independently initialized copies at one chosen time \(t_j\). It may choose the time and size of the next batch using previous classical outcomes, keep quantum memory, and apply arbitrary joint operations or measurements to the received states. The shot bound \(n\) is a worst-case bound on \(\sum_j n_j\). Each fresh qubit is supplied in the stated state, independently of all earlier qubits given \(s\) and the actual batch choice.

**Theorem.** The minimum \(n\) permitting \(|\widehat s-s|\le1\) with probability at least \(2/3\) for every frequency is
\[
\Theta_m(B^{2/m}).
\]
The upper bound uses \(m\) rational times and only one-qubit Pauli measurements. In the corresponding adversarial classical model, where a query at \(t\) returns any complex number within \(\eta\) of \(e^{ist}\), the largest order of tolerable \(\eta\) is \(\Theta_m(B^{-1/m})\). The classical lower bound also allows randomized adaptive choices of the \(m\) query times.

## 1. Geometric times and a uniform inverse

Take \(a=\max\{2,\lceil B^{1/m}\rceil\}\), with times \(t_j=a^{-j}\), \(j=1,\ldots,m\). Suppose all complex phasor estimates are accurate to \(\eta=1/(8a)\). The phase error modulo \(2\pi\) is at most \(2\eta\). For example, a disk of radius \(\eta<1/2\) about a unit phasor subtends angular half-width \(\arcsin(\eta)\le2\eta\). At the smallest time \(t_m\), the true angle lies in \([0,1]\), so its principal argument unwraps directly. Dividing by \(t_m\) gives a frequency estimate of error at most \(2\eta a^m\).

Proceed from the smallest to the largest time. At \(t_j\), the previous estimate determines the current phase to error at most \(2\eta a\). The measured phase has a representative within \(2\eta\) of the true phase. This representative is the unique closest to the previous prediction, because \(2\eta(a+1)<\pi\) and other representatives differ by \(2\pi\). Choose it and divide by \(t_j\). The new frequency error is at most \(2\eta a^j\). The final error is at most \(2\eta a=1/4\). This is an explicit reconstruction procedure with one unwrapping step per time.

For the qubit experiment, the expectations of Pauli \(X\) and \(Y\) are \(\cos(st)\) and \(\sin(st)\). Use independent shots to estimate each to error \(\eta/2\). By Hoeffding's inequality, \(O(\eta^{-2}\log(6m))\) shots per observable give success probability at least \(2/3\) across all \(2m\) estimates. Thus the total is \(O(m a^2\log(6m))\), which is \(O_m(B^{2/m})\).

## 2. Adaptive noisy phasor queries

For a lower bound take \(K=\lfloor B/3\rfloor+1\) hypotheses \(s_j=3j\), \(0\le j<K\). Recovery with error at most one identifies the correct hypothesis, since their radius-one intervals are disjoint. For any \(\eta>0\), an admissible noise rule rounds the true phase at each requested time to the nearest of \(J=\lceil\pi/\eta\rceil\) equally spaced points of the unit circle. The angular error is at most \(\pi/J\le\eta\), which also bounds the chordal error. This rule depends only on the true phasor, so is valid even against randomized adaptive algorithms.

After fixing the algorithm's random seed, there are at most \(J^m\) transcripts and outputs. Each output can be correct for at most one of the \(K\) hypotheses. The mean probability of success under a uniform hypothesis is therefore at most \(J^m/K\), even after averaging the seed. A uniform success probability \(2/3\) requires \(J^m\ge2K/3\). This bounds the noise tolerance by \(O_m(B^{-1/m})\). The geometric schedule gives the matching lower order.

## 3. Independent qubits and arbitrary output measurements

For a batch of \(\ell\) shots, let \(|D_{\ell,w}\rangle\) be the normalized symmetric Dicke vector of Hamming weight \(w\). The state has the expansion
\[
|\psi_s(t)\rangle^{\otimes\ell}
=\sum_{w=0}^{\ell}2^{-\ell/2}\sqrt{\binom{\ell}{w}}\,
 e^{iwst}|D_{\ell,w}\rangle .
\]
The weight distribution is binomial and independent of the unknown phase. Project to the central band
\[
|w-\ell/2|\le \sqrt{\frac{\ell}{2}\log(288m^2)} .
\]
For zero shots use the one-dimensional space. Hoeffding bounds the discarded weight in each nonempty batch by \(1/(144m^2)\). The dimension of the band is at most
\[
d=1+\sqrt{2n\log(288m^2)}
\]
uniformly in every adaptive history with shot budget \(n\).

Replace each received batch density operator \(|v\rangle\langle v|\) by the subnormalized operator \(|Pv\rangle\langle Pv|\), where \(P\) is its band projection. The trace-norm change is at most \(2\|(I-P)v\|\le1/(6m)\). The bound is uniform over the true frequency, time, and count chosen in that batch. A hybrid argument through the adaptive protocol gives change of any final success probability at most \(1/6\). To justify the hybrid with adaptive choices, represent the past as a classical record and a subnormalized quantum memory in each record branch. Given that record, the future setting and count are already chosen. Appending an independent state changes the sum of branch trace norms by at most the bound times the total branch trace, at most one. Subsequent instruments are positive and trace nonincreasing on the full record, so they cannot amplify this trace-norm change. Telescoping over the batches gives the claim.

A projected batch state is bounded in positive semidefinite order by \(P\), and hence by \(d\) times the maximally mixed state on its band. Consider replacing all projected batches by the corresponding maximally mixed states. Conditional on any classical history, that replacement depends only on the chosen count and does not depend on \(s\). Consequently every final output of this reference experiment is independent of \(s\). By positivity, the probabilities in the projected experiment are at most \(d^m\) times the reference probabilities. More explicitly, start with equal initial memory in the two experiments. If before a batch the projected memory in a record branch is bounded by \(d^{j-1}\) times the reference memory, then appending the two independent batch states preserves that order with factor \(d^j\). A joint instrument with retained quantum memory preserves the order in each new record branch. The same argument applies to early stopping by padding with empty batches. It therefore applies to all final output events.

Use the same uniform \(K\)-point prior as above. The reference experiment identifies the hypothesis with probability at most \(1/K\), since its output is independent of it. If the actual experiment succeeds with probability at least \(2/3\), the projected experiment succeeds with probability at least \(1/2\), and so \(d^m\ge K/2\). In particular
\[
n\ \ge\
\frac{\big((K/2)^{1/m}-1\big)^2}{2\log(288m^2)}
\]
when \((K/2)^{1/m}\ge1\). This gives \(\Omega_m(B^{2/m})\) for fixed \(m\). The bound uses independent input qubits as specified. Repeated coherent interaction with the same probe, or entangled inputs across interrogations, are different resource models.

## 4. The cost of a compulsory time

Suppose the protocol must use the exact interrogation time \(1\) in at least one batch with at least one shot on every transcript path by design. For a nonadaptive schedule with at most \(m\) distinct times this means that \(1\) belongs to the schedule, with all shots at each time viewed as one batch. For adaptive protocols the budget is at most \(m\) batches as before, so revisiting a time uses another batch. For \(m\ge2\) the optimal order changes to \(\Theta_m(B^{2/(m-1)})\). The analogous phasor-query tolerance is \(\Theta_m(B^{-1/(m-1)})\) if every query path must include time \(1\). These are asymptotic statements as \(B\) grows with \(m\) fixed.

Use the previous constructive schedule with \(m-1\) freely chosen times and add one shot or query at time \(1\). For the lower bounds use the prior \(s_j=2\pi j\), \(0\le j\le\lfloor B/(2\pi)\rfloor\). Its error-one intervals are disjoint and the time-\(1\) response is identical for all hypotheses. In the classical quantized experiment, each transcript path has at most \(m-1\) branching choices because every time-\(1\) query has one possible reply under this prior. A tree with at most \(J\) children per node and at most \(m-1\) branching nodes on each path has at most \(J^{m-1}\) leaves, by contracting unary nodes and applying the ordinary depth bound. This gives the classical lower bound with \(m-1\) in place of \(m\).

In the quantum experiment, leave each time-\(1\) batch unchanged in both the hybrid and reference experiments, since its joint state is already independent of \(s\). The positive-semidefinite domination argument then incurs factor \(d\) only at other times. For an adaptive schedule the factor can be tracked separately in each record branch, since the next time is a function of the branch's record. Every final record has factor at most \(d^{m-1}\), which bounds the sum of the probabilities of any final event by the same multiplier. This gives the shot lower bound with \(m-1\) in the exponent. With \(m=1\) and \(B\ge2\pi\), compulsory sampling at time \(1\) cannot distinguish \(0\) from \(2\pi\), even with exact outputs.

## 5. Several commuting frequencies

The same orders hold when there are \(p\ge1\) unknown frequencies \(\theta\in[0,B]^p\), for fixed \(p,m\). Replace each fresh probe by the \((p+1)\)-level state
\[
\frac{|0\rangle+\sum_{j=1}^p e^{it\theta_j}|j\rangle}{\sqrt{p+1}},
\]
and require maximum-coordinate frequency error at most one. The two off-diagonal Hermitian observables connecting \(0\) with \(j\) give the two phasor coordinates of \(\theta_j\), each scaled by \(2/(p+1)\). Estimating these fixed \(2p\) observables at each geometric time and unwrapping coordinatewise proves the upper bound.

For the lower bound use the \(p\)-fold product of the preceding grid prior, with \(K^p\) hypotheses. In a batch of \(\ell\) shots the symmetric occupation basis has amplitude squared distributed as a multinomial with all outcome probabilities \(1/(p+1)\). Each of the \(p\) nonreference occupation counts separately has binomial tails. Restrict each of them to distance at most \(\sqrt{\tfrac{\ell}{2}\log(288p m^2)}\) from its expected count. The union bound gives discarded mass at most \(1/(144m^2)\), and the occupation of the reference level is determined by the other counts. The band dimension is therefore at most \((1+\sqrt{2n\log(288p m^2)})^p\). Applying the adaptive hybrid and domination proof gives
\[
(1+\sqrt{2n\log(288p m^2)})^{pm}\ge K^p/2.
\]
This is the matching \(\Omega_{p,m}(B^{2/m})\) order. On the product grid of the compulsory-time aliases the domination exponent becomes \(p(m-1)\), with the corresponding \(B^{2/(m-1)}\) conclusion. If a classical query returns all \(p\) phasors with coordinatewise adversarial tolerance, quantizing each phasor gives at most \(J^p\) outcomes per informative stage, and the same comparison of exponents follows. Prior multiphase metrology also treats correlated inputs or different cost measures. Here the input ensemble is fixed and the estimators compete under worst-case accuracy over a growing frequency range. [Humphreys et al., *Quantum Enhanced Multiple Phase Estimation*](https://arxiv.org/abs/1307.7653) · [Chesi et al., *Protocol for Global Multiphase Estimation*](https://journals.aps.org/pra/abstract/10.1103/PhysRevA.108.012613)

## 6. Exact observation and quantitative learning

The classical phasor is the output of the rational linear ODE \(x'=-s y,\ y'=s x\) with initial data \((1,0)\), whose full trace identifies \(s\). On the unbounded positive frequency domain, every finite rational schedule has exact aliases. If \(L\) is a common denominator of the times, shifting \(s\) by \(2\pi L\) preserves every sample. Two nonzero times with irrational ratio instead give exact global injectivity, since a nonzero shift preserving both outputs would make their ratio rational. Even that exact injectivity cannot provide a fixed positive uniform adversarial precision tolerance with a fixed finite number of queries on an unbounded frequency domain, by §2. The bounded-window theorem gives the sharp dependence on the missing quantitative size bound. [Sampled ODE result](https://github.com/Dugongue/MathProofs/blob/4a0a0d03/MemoryInvariantTransfers/SampledODE.md)

Geometric interrogation and phase unwrapping are established mechanisms in robust phase estimation and high-dynamic-range sensing. The contribution here is the matching fixed-batch minimax exponent under a bounded interrogation time and independent fresh probes, including adaptive choices and joint output measurements. Multipass protocols that count coherent uses of a phase shift address a different resource. [Kimmel, Low and Yoder, *Robust Calibration of a Universal Single-Qubit Gate-Set via Robust Phase Estimation*](https://arxiv.org/abs/1502.02677) · [Higgins et al., *Entanglement-free Heisenberg-limited phase estimation*](https://arxiv.org/abs/0709.2996) · [Nusran et al., *High-dynamic-range magnetometry with a single electronic spin in diamond*](https://www.nature.com/articles/nnano.2011.225)

This is a written proof. The checker tests exact rational unwrapping and compulsory-time aliases in turn units, and verifies finite binomial and multinomial band calculations. [Exact checker](verify_hankel.py)
