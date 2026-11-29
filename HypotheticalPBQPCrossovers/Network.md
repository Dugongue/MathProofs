# One commuting tensor network for quantum acceptance and unbounded halting

An unchanged bulk from the ranked commuting matrix-product construction also supports circuit-described left boundaries. At any fixed positive length, an input circuit selecting between two fixed rational left boundary tensors gives a PP-complete exact entanglement problem and a PromiseBQP-complete acceptance-gap problem. For every uniform input family with the gap on all inputs, hypothetical `P = BQP` gives deterministic polynomial-time classification from the circuit description, although distinguishing the output states requires exponentially many copies in the chain length. The output states are positive definite and every proper physical-site marginal is exactly maximally mixed.

This is a written proof. The classification from described circuits and the lower bound from copies concern separate access models. The hypothesis is equality of total-language classes.

## 1. The common bulk

Use the fixed alphabet, virtual translations, and bulk and right tensors of [Halting in the entanglement of a commuting matrix-product family](https://github.com/Dugongue/MathProofs/blob/80edc63fed46dea443a7c541782411c68ef5f443/TensorHaltingThresholds/Network.md). Here is the needed interface, including its boundary derivation.

Write `s+1` for the alphabet size, `D` for the fixed degree bound, `b = 2^{D+1}`, `G = (Z/2)^2`, and `q = 4(s+1)`. For an internal word `z = ((a_1,g_1),...,(a_m,g_m))`, let `k(z)` count the nonzero letters and `h(z) = Σ_i g_i`. Let `v(x)` list the monomials of degree at most `D`, including 1. Each fixed matrix `A_a` implements translation by `e_a` on `v(x)`, with `e_0 = 0`. The matrices `S_g` translate the group register by `g`. On the diagonal physical entry `(a,g)`, the two virtual branches have matrices `S_g/q` and `(S_g ⊗ A_a)/(qb)`. Off-diagonal physical entries are zero. These matrices commute. Put

$$
P_\Phi=|\Phi^+\rangle\!\langle\Phi^+|,\qquad
|\Phi^+\rangle=(|00\rangle+|11\rangle)/\sqrt2,\qquad
\sigma(F)=F P_\Phi+\frac{1-F}{3}(I_4-P_\Phi).
$$

The fixed right tensor extracts the appropriately Pauli-conjugated endpoint entries of `σ(1/2)` and `P_Φ − (I_4 − P_Φ)/3` from those branches, with terminal monomial column `v(0)`. The left tensor initializes the key at zero, using coefficient row `c` in the polynomial branch. There is a copy of the two branches for each ordered pair of first-endpoint indices, so the right tensor reads the matrix entries for both endpoints. Contraction of the polynomial branch evaluates `c v(k(z))/b^m`. Consequently the block indexed by `z` is

$$
q^{-m}(I_2\otimes V_{h(z)})\sigma(F_z)(I_2\otimes V_{h(z)})^*,
\qquad F_z=\frac12+b^{-m}c v(k(z)),\qquad V_{(u,v)}=X^u Z^v.
$$

The original halting regime takes the coefficient row of `(1 − 2U(t,x)^2)/(8L_t)`, with `U` the fixed universal Diophantine polynomial and `L_t` the positive coefficient bound. Thus a machine halts exactly when some length has a block with `F_z > 1/2`. This gives the original computably enumerable complete threshold over lengths.

For the circuit regime let `e_{mathrm c}^T v(x)=1` select the constant monomial. Let `C` be a valid circuit over the Hadamard, Toffoli, and classical reversible gates on a specified computational-basis input. Write `p_C` for the probability of measured acceptance. Run `C`, choose coefficient row `+e_{mathrm c}^T/8` on acceptance and `-e_{mathrm c}^T/8` on rejection, and discard the selection bit. The two complete left boundary tensors are fixed, with identical constant-branch initialization. Linearity in the boundary gives the average state `ρ_{C,m}` with the same fidelity in every flag block,

$$
F_C=\frac12+\lambda_m(p_C-\tfrac12),
\qquad
\lambda_m=\frac1{4b^m}.
$$

The left tensor specified by the circuit is an average of the two fixed tensors. Supplying its resulting entries explicitly as rationals would make the endpoint test a comparison of explicit numbers. The circuit encoding retains the acceptance probability as part of the computation.

## 2. Physical properties and exact distance to separability

The displayed state has uniform flag distribution and both one-qubit marginals of every conditional endpoint state equal to `I_2/2`. All conditional fidelities lie strictly between 0 and 1 in the original and circuit regimes. The block spectrum gives strict positivity. Removing either endpoint therefore gives an exactly maximally mixed marginal. Removing a flag averages over its uniform group key. The average of Pauli conjugations on the right endpoint sends it to `I_2/2` tensor the left marginal, so the remaining state is maximally mixed. These single-site deletions imply the assertion for every proper subset of sites. Permuting internal sites preserves the counts and key sum.

Under transpose on the first endpoint, `P_Φ` becomes half the two-qubit swap. The antisymmetric eigenvalue of `σ(F)^{T_1}` is `1/2 − F` and the three symmetric eigenvalues are `(1 + 2F)/6`. If every `F_z ≤ 1/2`, the two-qubit PPT criterion gives separability of every conditional state. Tensoring their separable decompositions with the individual flag projectors gives a fully separable state. A block with `F_z > 1/2` gives a strictly negative eigenvalue across every cut separating the endpoints. When both endpoints lie on the same side, the expansion by classical flags is a separable decomposition across that cut. [Two-qubit PPT criterion](https://arxiv.org/abs/quant-ph/9605038)

In fact, for arbitrary fidelities of this form in `(0,1)`, put

$$
\eta=q^{-m}\sum_z (F_z-\tfrac12)_+ .
$$

The negativity across any cut separating the endpoints is exactly `η`, by the partial-transpose spectrum in each block. The trace-norm distance to the fully separable set, and to the separable set for each such cut, is exactly `2η`. For the upper bound, replace each fidelity exceeding `1/2` by `1/2`. For one block the trace-norm change is twice the change in fidelity, since the eigenspaces of `σ(F)` are independent of `F`. The resulting state is fully separable. For the lower bound, a state separable across the cut remains separable between the endpoints after conditioning on flags. Its overlap with the keyed Bell state in each flag block is therefore at most one half of that block's weight. Use the Hermitian witness

$$
W=\sum_{z:\,F_z>1/2}|z\rangle\!\langle z|\otimes
\left(2(I_2\otimes V_{h(z)})P_\Phi(I_2\otimes V_{h(z)})^*-I_4\right).
$$

It has operator norm at most 1, nonpositive expectation on any state separable across the cut, and expectation `2η` on the constructed state. Trace-norm duality gives the claimed lower bound. In the circuit regime, `η = λ_m(p_C − 1/2)_+`. In particular at the boundary `p_C = 1/2` the state is fully separable.

## 3. Circuit-description complexity

Consider the total language whose yes instances are pairs `(C,1^m)` with `m ≥ 1` and `ρ_{C,m}` NPT across the first endpoint. Invalid encodings are rejected. This language is PP-complete under polynomial-time many-one reductions, even with `m = 1`.

For membership, suppose `C` has `h` Hadamards. A computational branch chooses an output bit for each Hadamard. Its amplitude is a sign times `2^{-h/2}`, and the classical reversible gates propagate its basis labels deterministically. Summing all signed pairs of branches that end at the same accepting basis state gives `p_C = g(C)/2^h` for a GapP integer `g(C)`. Indeed, the predicates for positive and negative matching pairs are polynomial-time decidable and can be counted separately. The sign of the GapP function `2g(C) − 2^h` determines the language. For hardness, a probabilistic polynomial-time computation with fair bits can create those bits with Hadamards and execute its classical reversible computation with Toffoli and basis permutations, preserving the branch contents until acceptance is measured. The acceptance probability is identical, so the threshold `p_C > 1/2` gives a reduction with one internal site. [Quantum acceptance and counting complexity](https://epubs.siam.org/doi/10.1137/S0097539795293639)

The subproblem with `p_C ≥ 2/3` on yes instances and `p_C ≤ 1/3` on no instances is PromiseBQP-complete, again with `m = 1`. Its thresholds in terms of the network are negativity at least `λ_m/6` versus full separability with `F_C ≤ 1/2 − λ_m/6`. Running `C` gives membership. A gap-preserving uniform compilation of the decision circuit of any PromiseBQP problem gives hardness. Hadamard and Toffoli suffice for bounded-error quantum computation with real encoding. Standard amplification before approximation leaves room to preserve the stated gap. [Hadamard–Toffoli universality](https://arxiv.org/abs/quant-ph/0301040)

The exact classifier acts on off-gap circuits as well. When `1/3 < p_C ≤ 1/2` the network is fully separable. When `1/2 < p_C < 2/3` the network is NPT with negativity strictly below `λ_m/6`. Both kinds of circuit are outside the gap promise. This gap promise uses the lower fidelity inequality on the separable side, which can also be read as the corresponding scalar boundary inequality.

For each polynomial-time generator `x ↦ (C_x,1^{m(x)})` whose acceptance gap holds on every `x`, the entanglement language of that generator lies in BQP. Hence under hypothetical `P = BQP` a deterministic polynomial-time algorithm decides exactly which outputs are NPT and which are fully separable. Quantifying over every such generator also gives a converse, since any total BQP language supplies a generator with `m = 1`. This quantification permits the algorithm to depend on the generator. The circuit promise problem itself belongs to PromiseP exactly if `PromiseP = PromiseBQP`. The distinction is real in relativized settings, including an oracle with equality of the total language classes and separation of the promise classes even against polynomial advice. [Promise and language oracle separation](https://arxiv.org/abs/2609.07945)

The output states are physically preparable with polynomial overhead in `|C|+m`. Independently sample the flag word. To choose the endpoint Bell sector, output the preferred sector with probability `F_C`: with probability `λ_m` use the output bit of `C`, and otherwise use a fair bit. The event of probability `λ_m` is a conjunction of `(D+1)m+2` fair bits. If the preferred sector is not selected, sample uniformly from the other three, prepare the indicated Bell state, and apply the right Pauli key. Exact preparation can use fixed algebraic rotation gates to sample the fixed uniform finite distributions. Alternatively, fair-bit rejection gives exact expected polynomial time. The gates used to describe the input `C` are independent of these preparation choices.

## 4. A sharp copy lower bound

Fix `m` and a gap `0 < δ ≤ 1/2` in `p_C` about `1/2`. An experiment receives independent copies of the output state without the circuit description. Each state is diagonal in the same basis, consisting of each flag string and the keyed endpoint Bell basis. A complete basis measurement first yields a bit of mean `F_C` declaring whether the preferred Bell label was observed. Conditional on this bit, all further observations have distributions independent of `C`: the flags are uniform, and the other three Bell labels are uniform when the bit is zero.

For `k` copies, any joint quantum measurement has an outcome distribution obtained by applying a classical stochastic map to the common eigenbasis outcomes. This follows directly from the diagonal entries of its positive measurement operators. In particular, the statistical experiment with all quantum measurements on the copies is equivalent to observing `k` independent Bernoulli bits of mean `F_C`.

Write `a = λ_m δ`. For the two closest fidelities `1/2 ± a`, the likelihood ratio rule is majority of the observed bits with a fair tie break. Its two errors coincide by symmetry. Stochastic monotonicity shows that majority does at least as well on all states farther from the threshold on either side. This identifies the minimax error as the lower binomial tail at `1/2 + a`, with half weight on a tie. If one endpoint of the fidelity interval is not attained by a circuit, its contribution is a supremum approached by circuits with dyadic acceptance probabilities on the promised side. Every dyadic probability in `[0,1]` is realized by generated fair bits and a reversible comparison, so the minimax value is unchanged.

For an explicit lower bound, the Hellinger affinity of Bernoulli means `1/2±a` is `sqrt(1−4a²)`. For `k` copies, Cauchy–Schwarz bounds total variation by `sqrt(1−(1−4a²)^k) ≤ 2a sqrt(k)`. A test with error at most `1/3` on both sides needs total variation at least `1/3`, so `k ≥ 1/(36a²)`. Hoeffding's inequality for the majority rule supplies `O(a^{-2})` copies. Thus the optimal copy count is

$$
\Theta\big((\lambda_m\delta)^{-2}\big).
$$

The same order is achieved with separate measurements at every site and classical communication. Read the classical flags and measure `X` at both endpoints. Multiply the two measurement signs and correct by the `Z` parity in the summed key. The probability of corrected sign `+1` is `(1+2F_C)/3`, since the preferred Bell sector and exactly one of the other three have `X⊗X` eigenvalue `+1`. This leaves a gap `2a/3` about its threshold, sufficient for the same Hoeffding bound. Conversely, any observation that retains only proper marginals on each copy gives the same data for all circuits.

For the fixed acceptance gap `δ = 1/6`, the copy count is `Θ(b^{2m})`. Taking `m(x)` proportional to the input length gives an exponential source-copy lower bound in the same regime where the hypothetical total-language collapse gives a deterministic polynomial-time classifier of all generated descriptions. The lower bound concerns the full promised source family at each length. A particular generator may restrict its output range.

## Relation to earlier work

Gutoski, Hayden, Milner and Wilde establish PromiseBQP-completeness of testing proximity to a pure product state, including their one-way LOCC formulation. The crossover here is the simultaneous exact PP classification, copy bound, and marginal constraints on one fixed commuting bulk, with halting retained in the original boundary regime. The computation in the circuit regime is encoded by a mixture of two boundary tensors. The bulk simply puts that scalar into the global correlations. This identifies the scope of the compiler and preserves the polynomial-time comparison when the averaged scalar is explicitly supplied. Publication priority for the combined statement is provisional. [Prior separability complexity](https://theoryofcomputing.org/articles/v011a003/) · [Ranked commuting construction](https://github.com/Dugongue/MathProofs/blob/80edc63fed46dea443a7c541782411c68ef5f443/TensorHaltingThresholds/Network.md)
