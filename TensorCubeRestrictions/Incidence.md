# Predicting a planted matrix entry by separate comparisons

Fix $n\ge2$, $G=\mathrm{GL}_n(\mathbb F_q)^3$ acting on ordinary cubes, and a planted pair $A,B=gA$ for independent uniform $g\in G$ and a $G$-invariant source law. The source can be uniform or uniform on **any one orbit**. Put
$$
 Z=\mathbf 1\{(g_1)_{11}=0\},\qquad
 M=(q^n-1)/(q-1),\qquad
 p=(q^{n-1}-1)/(q^n-1),\qquad
 \sigma=\sqrt{p(1-p)/(M-1)}.
$$
For a score $D(A,B)\in[0,1]$ measure its advantage by $|\mathbb E[(Z-p)D]|$. The absolute difference of expected scores conditional on $Z=1$ and $Z=0$ is this advantage divided by $p(1-p)$. This convention removes the contribution of guessing the majority class at nonbinary fields.

**Theorem.** Each row gives an upper bound on advantage. No assumption on stabilizers, local computation time or local memory is needed.

| Model | Bound |
|---|---|
| A score matrix of rank at most $r$ on every orbit, under ordinary real or complex rank | $\sqrt r\,\sigma$ |
| Inner product of local vectors of norm at most one, of any dimension | $\sigma$ |
| Arbitrary shared entanglement, with $c$ classical bits exchanged | $2^{c/2}\sigma$ |
| Arbitrary shared entanglement, with $c$ qubits exchanged in a fixed schedule | $2^c\sigma$ |

In the third row we allow a public binary protocol tree of depth at most $c$, with the next speaker specified by the transcript, and a final decision by either party. All bounds allow shared randomness. For the rank row it is enough that the bound hold separately for each fixing of the coins, and only after averaging the scores onto the point and hyperplane labels below.

At fixed $q$, advantage $q^{-o(n)}$ requires rank $q^{n-o(n)}$, or at least $(n-o(n))\log_2 q$ classical bits, or at least $(n/2-o(n))\log_2 q$ qubits in the indicated models. These are restrictions on separate comparisons. General centralized algorithms have access to both tensors. Even exchanging an entire input costs only polynomially many bits, so these bounds do not give a time lower bound for such algorithms.

## 1. Exact incidence reduction

Condition on one orbit with representative $T$. Sample independent uniform $h,k\in G$ and take
$$
          A=hT,\qquad B=kT,\qquad g=kh^{-1}.
$$
This has the required joint law including the planted map. The event is precisely $y x=0$ for the independent uniform projective point $x=[h_1^{-1} e_1]$ and hyperplane $y=[e_1^\mathsf T k_1]$. Conditional on these labels the two local inputs are independent.

Write $H_{xy}=\mathbf 1\{yx=0\}-p$. Each row and column sums to zero. Two distinct points are equivalent under change of basis to any other ordered distinct pair. Thus $HH^\mathsf T$ has constant diagonal $Mp(1-p)$ and constant off-diagonal determined by its zero row sums. On the orthogonal complement of the constants all singular values of $H/M$ are $\sigma$. In particular for any local vector functions $a(h),b(k)$ in a common Hilbert space,
$$
 |\mathbb E_{h,k} H_{xy}\langle a(h),b(k)\rangle|
 \le \sigma\sqrt{\mathbb E_h\|a(h)\|^2\,\mathbb E_k\|b(k)\|^2}.     \tag{1}
$$
Average each vector conditional on its own label, use the scalar singular-value bound in each coordinate and sum by Cauchy–Schwarz. This proves the vector bound, including the case where the average is the only bounded quantity in mean square.

For scalar scores put $R_{xy}=\mathbb E[D\mid x,y,T]$. Separate averaging does not increase matrix rank. Since $\|R\|_F\le M$, summing its at most $r$ singular values gives $\|R\|_*\le\sqrt r\,M$. Pairing with $H$ and dividing by $M^2$ proves the rank bound. If instead the predicted score has root mean square error at most $\eta$ from a rank-$r$ approximation, the bound becomes
$$
              (1+\eta)\sqrt r\,\sigma+\eta\sqrt{p(1-p)}
$$
by Cauchy–Schwarz. For example a bounded polynomial of total degree $d$ in $m$ arbitrary local features per side has rank at most $\binom{m+d}{d}$ by grouping the monomials on the first side. More generally a bounded polynomial of degree $d$ in a single dot product of $m$-dimensional local sketches obeys that same bound. Local features may depend on all entries and use arbitrary nonlinear maps.

## 2. Shared entanglement

Use a normalized shared state vector $\psi$, including any purification. Pad short classical branches to depth $c$. For each fixed transcript $t$ the probability of that transcript and acceptance has the form
$$
                  \langle\psi,(E_t(h)\otimes F_t(k))\psi\rangle
$$
for local positive contractions. Indeed compose on each side the local operations for this fixed sequence of outcomes and incoming messages. Summing the squared norms over local unreported outcomes gives the corresponding effect, including the final acceptance filter on its deciding side. This argument also works with local private memory.

Let $L_t$ be the number of messages **received** by the first side on path $t$ and $R_t=c-L_t$ those received by the second. For each fixed local input,
$$
            \sum_t 2^{-L_t}E_t(h)\preceq I,\qquad
            \sum_t 2^{-R_t}F_t(k)\preceq I.
$$
For the first inequality simulate the local protocol with independent fair bits supplied at every reception. The weighted sum represents the probability effect of the local accepting histories. The other inequality follows the same way. Apply (1) with local vectors
$$
      \bigoplus_t 2^{-L_t/2}(E_t(h)\otimes I)\psi,\qquad
      \bigoplus_t 2^{-R_t/2}(I\otimes F_t(k))\psi .
$$
Their squared norms are at most one by the displayed inequalities and $E_t^2\preceq E_t$, $F_t^2\preceq F_t$. Their inner product is $2^{-c/2}$ times the acceptance probability. This proves the classical-bit row.

To simulate each transmitted qubit, use a fresh shared Bell pair. The expansion of a qubit and the sender's half in the Bell basis gives four equiprobable outcomes, leaving the receiver's half equal to the original qubit acted on by $I,X,Z,XZ$, up to phase. This follows by expanding the two computational basis states against $(|00\rangle+|11\rangle)/\sqrt2$ and holds linearly with any reference system. Sending the two outcome bits and undoing the indicated unitary restores the transmitted state exactly. The classical-bit bound with $2c$ bits now proves the qubit row.

The same arguments apply to any specified nonzero row and column in place of the coordinate vectors. Averaging over source orbits preserves every bound. $\square$

## 3. Arbitrarily long local fingerprints

There is a consequence even when the local records themselves are far longer than the communication budgets. Suppose a predictor asks if at least one of $t$ prescribed pairs of local keys agrees, with the keys computed independently from the two tensors and public coins. Their alphabets may be arbitrarily large. If on each planted pair at most $l$ keys agree then
$$
   |\mathbb E[(Z-p)D]|\le \sigma\sum_{j=1}^l\binom{t}{j}.              \tag{2}
$$
Indeed a simultaneous agreement on any fixed subset is equality of two local tuples, an inner product of unit coordinate vectors. Inclusion-exclusion stops at $l$ on the distribution under consideration. With $C$ the actual count of agreements, a distributional version adds the term
$$
                     \mathbb E[\mathbf 1_{C>l}\binom{C-1}{l}]
$$
to (2), by the alternating binomial sum identity. Thus even large dictionaries on both sides with $q^{o(n)}$ possible key comparisons and bounded ambiguity cannot yield the desired advantage by this test. A small probability of very high ambiguity alone would not justify this conclusion.

For nonnegative **counts** of equalities there is a stronger observation. Suppose $D$ equals the number of common elements in two locally prepared sets of sizes at most $a,b$, and this count is always zero or one. The indicator vectors have norms at most $\sqrt a,\sqrt b$, giving
$$
                         |\mathbb E[(Z-p)D]|\le\sqrt{ab}\,\sigma.
$$
The same estimate holds for normalized counts after dividing both sides by the normalization factor. This gives the square-root list barrier on actual planted tensors, with no randomness hypothesis about the record contents. It concerns the stated comparison rules. Extracting information from a more general joint use of local records remains open.
