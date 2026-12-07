# P29: Regularized Unassisted Quantum Capacity for Commuting MPO Channel Families

## Context and Advance over `Top30InformalProofs/12/resources.md`

In `Top30InformalProofs/12/resources.md` (Theorem 4), the repository proved that for an explicit fixed-commuting-bulk MPO family of classically output-flagged channels $\mathcal{N}_{t,m}: M_2(\mathbb{C}) \to M_2(\mathbb{C}) \otimes M_{q^m}(\mathbb{C})$, deciding whether there exists $m$ with **two-way-assisted** quantum capacity $Q_2(\mathcal{N}_{t,m}) > 0$ is $\Sigma_1^0$-complete. However, Lemma B of `resources.md` proved that for output-flagged channels, **unassisted** quantum capacity $Q(\mathcal{N}_{t,m})$ fails to transfer (for erasure blocks, $\exists m,\, Q(\mathcal{N}_{t,m}) > 0$ is even decidable) because the witness block of weight $q^{-m}$ is swamped by averaging over all flags.

Here we **close this gap** (Gap 2: $Q_2 \to Q$) by switching from *output-flagged* channels to *input-flagged (classical-control)* erasure switches, while preserving the exact fixed commuting MPO bulk structure of `TensorHaltingThresholds/Network.md`. We also document the remaining **Gap 1** separating this from full **P29** (arXiv:2601.22471: uncomputability of $Q(\mathcal{N})$ for a *single* finite-dimensional channel).

---

## Theorem (c.e.-Completeness of Regularized Unassisted Quantum Capacity for Commuting MPO Families)

Let $Q(\mathcal{M}) = \lim_{n \to \infty} \frac{1}{n} Q^{(1)}(\mathcal{M}^{\otimes n})$ denote the exact regularized unassisted quantum capacity of a CPTP channel $\mathcal{M}$.

There exist a fixed alphabet size $s + 1$, a fixed rational commuting MPO bulk tensor, and a computable map from a Turing machine index $t$ to a rational left boundary vector, defining for every $m \ge 1$ an explicit rational CPTP channel
$$\mathcal{M}_{t,m} : M_2(\mathbb{C}) \otimes M_{(s+1)^m}(\mathbb{C}) \longrightarrow M_3(\mathbb{C}) \otimes M_{(s+1)^m}(\mathbb{C})$$
such that:
1. If $t$ **never halts**, then for every $m \ge 1$, $\mathcal{M}_{t,m}$ is **anti-degradable**, and hence $Q(\mathcal{M}_{t,m}) = 0$.
2. If $t$ **halts**, then there exists $m_0(t) \ge 1$ such that for all $m \ge m_0(t)$,
   $$Q(\mathcal{M}_{t,m}) \ge \frac{1}{4 L_t b^m} > 0.$$
3. Consequently, $\{t : \exists m \ge 1,\; Q(\mathcal{M}_{t,m}) > 0\}$ is **$\Sigma_1^0$-complete** (halting-complete) under computable many-one reductions.

---

## Proof

### 1. Letter-count Diophantine encoding (from `TensorHaltingThresholds/Network.md`)
By DPRM (Jones' universal Diophantine equation), fix an integer polynomial $U(t, x_1, \dots, x_s)$ of fixed degree such that $t \in K$ (the halting set) iff $U(t, k) = 0$ for some $k \in \mathbb{N}^s$. Over the alphabet $\Sigma = \{0, 1, \dots, s\}$, for any word $w \in \Sigma^m$, let $k_i(w)$ be the count of letter $i$ ($1 \le i \le s$). Set
$$J_t(x) = 1 - 2 U(t, x)^2, \qquad L_t = \max\!\left(1, \sum_\alpha |[x^\alpha] J_t|\right), \qquad b = 2^{D+1},$$
where $D = \deg_x(J_t)$ is fixed. Define
$$\delta_{t,w} := \frac{J_t(k(w))}{8 L_t b^m}, \qquad \varepsilon_{t,w} := \frac{1}{2} - \delta_{t,w}.$$
As proved in `TensorHaltingThresholds/Network.md`, $|\delta_{t,w}| \le 2^{-m}/8 \le 1/16$, so $\varepsilon_{t,w} \in [7/16, 9/16] \subset (0, 1)$, and:
- $\varepsilon_{t,w} < \frac{1}{2} \iff \delta_{t,w} > 0 \iff U(t, k(w)) = 0$ (in which case $\delta_{t,w} = \frac{1}{8 L_t b^m}$);
- $\varepsilon_{t,w} > \frac{1}{2} \iff \delta_{t,w} < 0 \iff U(t, k(w)) \neq 0$.

### 2. The input-flagged erasure switch $\mathcal{M}_{t,m}$
Let $\mathcal{E}_\varepsilon : M_2(\mathbb{C}) \to M_3(\mathbb{C})$ be the qubit erasure channel with erasure probability $\varepsilon \in [0, 1]$:
$$\mathcal{E}_\varepsilon(\rho) = (1 - \varepsilon)\,\rho \oplus \varepsilon\,|e\rangle\langle e|,$$
where $|e\rangle$ is the erasure flag state orthogonal to $\mathbb{C}^2$. Define $\mathcal{M}_{t,m}$ on $A \otimes W$ (qubit $A$, classical control register $W = \mathbb{C}^{\Sigma^m}$) by first completely dephasing $W$ in the computational basis $\{|w\rangle\}_{w \in \Sigma^m}$ and then applying $\mathcal{E}_{\varepsilon_{t,w}}$ to $A$ while copying $w$ to the output:
$$\mathcal{M}_{t,m}(X) = \sum_{w \in \Sigma^m} \mathcal{E}_{\varepsilon_{t,w}}\!\left(\langle w|_W X |w\rangle_W\right) \otimes |w\rangle\langle w|_W.$$
This is a valid CPTP channel for all $t, m$. Its Choi matrix is block-diagonal in $w$, with each block linear in $\varepsilon_{t,w} = \frac{1}{2} - \delta_{t,w}$. Since $\delta_{t,w} = c_t A_{w_1} \cdots A_{w_m} v(0) / b^m$ for the fixed commuting translation matrices $A_0, \dots, A_s$ of `TensorHaltingThresholds/Network.md`, the Choi operator of $\mathcal{M}_{t,m}$ has an explicit fixed-commuting-bulk rational MPO representation whose only $t$-dependence is the left boundary vector $c_t$.

### 3. Complementary channel and anti-degradability (NO-instances)
An explicit Stinespring isometry $V_{t,m} : \mathcal{H}_A \otimes \mathcal{H}_W \to (\mathcal{H}_B \otimes \mathcal{H}_W) \otimes (\mathcal{H}_E \otimes \mathcal{H}_{W'})$ for $\mathcal{M}_{t,m}$ is given on basis states $|\psi\rangle_A |w\rangle_W$ by
$$V_{t,m}(|\psi\rangle_A |w\rangle_W) = \left(\sqrt{1 - \varepsilon_{t,w}}\,|\psi\rangle_B |e\rangle_E + \sqrt{\varepsilon_{t,w}}\,|e\rangle_B |\psi\rangle_E\right) \otimes |w\rangle_W \otimes |w\rangle_{W'}.$$
Tracing out $B \otimes W$ gives the complementary channel $\mathcal{M}_{t,m}^c : \mathcal{B}(\mathcal{H}_A \otimes \mathcal{H}_W) \to \mathcal{B}(\mathcal{H}_E \otimes \mathcal{H}_{W'})$:
$$\mathcal{M}_{t,m}^c(X) = \sum_{w \in \Sigma^m} \mathcal{E}_{1 - \varepsilon_{t,w}}\!\left(\langle w|_W X |w\rangle_W\right) \otimes |w\rangle\langle w|_{W'}.$$
Suppose $t$ **never halts**. Then for **every** $w \in \Sigma^m$, $\varepsilon_{t,w} > \frac{1}{2}$, so $1 - \varepsilon_{t,w} < \frac{1}{2} < \varepsilon_{t,w}$. Define the degrading CPTP map $\mathcal{D}_{t,m} : \mathcal{B}(\mathcal{H}_E \otimes \mathcal{H}_{W'}) \to \mathcal{B}(\mathcal{H}_B \otimes \mathcal{H}_W)$ as follows: measure $W'$ in the computational basis to read $w$; if the $E$-register is $|e\rangle$, output $|e\rangle$; if it is in $\mathbb{C}^2$, apply the qubit erasure channel $\mathcal{E}_{p_w}$ with erasure probability
$$p_w := 1 - \frac{1 - \varepsilon_{t,w}}{\varepsilon_{t,w}} = \frac{2\varepsilon_{t,w} - 1}{\varepsilon_{t,w}} \in (0, 1).$$
Then for every $w \in \Sigma^m$ and every qubit state $\rho$:
$$(\mathcal{E}_{p_w} \circ \mathcal{E}_{1 - \varepsilon_{t,w}})(\rho) = (1 - p_w)\varepsilon_{t,w}\,\rho + \bigl((1 - \varepsilon_{t,w}) + p_w \varepsilon_{t,w}\bigr)|e\rangle\langle e| = (1 - \varepsilon_{t,w})\rho + \varepsilon_{t,w}|e\rangle\langle e| = \mathcal{E}_{\varepsilon_{t,w}}(\rho).$$
(Wait: verify the coefficients carefully! $\mathcal{E}_{1 - \varepsilon_{t,w}}$ transmits $\rho$ with probability $1 - (1 - \varepsilon_{t,w}) = \varepsilon_{t,w}$ and erases with probability $1 - \varepsilon_{t,w}$. Applying $\mathcal{E}_{p_w}$ on the non-erased subspace transmits $\rho$ with probability $(1 - p_w)\varepsilon_{t,w} = 1 - \varepsilon_{t,w}$, and erases with total probability $(1 - \varepsilon_{t,w}) + p_w \varepsilon_{t,w} = 1 - \varepsilon_{t,w} + (2\varepsilon_{t,w} - 1) = \varepsilon_{t,w}$! Exact match!)

Hence $\mathcal{D}_{t,m} \circ \mathcal{M}_{t,m}^c = \mathcal{M}_{t,m}$, so $\mathcal{M}_{t,m}$ is **anti-degradable**. By the no-cloning / data-processing inequality for coherent information, every anti-degradable channel has $Q^{(1)}(\mathcal{M}_{t,m}^{\otimes n}) = 0$ for all $n \ge 1$, and therefore $Q(\mathcal{M}_{t,m}) = 0$.

### 4. Positive capacity (YES-instances)
Suppose $t$ **halts**. Let $k^* \in \mathbb{N}^s$ satisfy $U(t, k^*) = 0$, and let $m_0(t) = \max(1, \sum_{i=1}^s k_i^*)$. For every $m \ge m_0(t)$, pad $k^*$ with zeros to obtain a word $w^* \in \Sigma^m$ with $k(w^*) = k^*$, so $\varepsilon_{t,w^*} = \frac{1}{2} - \frac{1}{8 L_t b^m} < \frac{1}{2}$. Restricting Alice's input to states of the form $\rho_A \otimes |w^*\rangle\langle w^*|_W$ on every channel use simulates $\mathcal{E}_{\varepsilon_{t,w^*}}$ with zero overhead, so by the Bennett–DiVincenzo–Smolin formula for the qubit erasure channel:
$$Q(\mathcal{M}_{t,m}) \ge Q(\mathcal{E}_{\varepsilon_{t,w^*}}) = 1 - 2\varepsilon_{t,w^*} = 2\delta_{t,w^*} = \frac{1}{4 L_t b^m} > 0.$$

### 5. Decision classification
Membership in $\Sigma_1^0$: $Q(\mathcal{M}_{t,m}) > 0 \iff \exists w \in \Sigma^m,\, U(t, k(w)) = 0$, which is decidable for each fixed $m$, so $\exists m,\, Q(\mathcal{M}_{t,m}) > 0$ is computably enumerable. Hardness follows directly from the halting reduction above. $\square$

---

## Honest Audit: Remaining Gap to Full P29 (arXiv:2601.22471)

- **Closed here (Gap 2):** Upgraded `resources.md` Theorem 4 from two-way-assisted capacity $Q_2$ to **exact regularized unassisted quantum capacity** $Q(\mathcal{M}_{t,m})$, using anti-degradability of input-flagged erasure switches.
- **Still Open (Gap 1 — Single-channel regularization):** Full **P29** asks for uncomputability of $Q(\mathcal{N})$ for a **single** finite-dimensional channel $\mathcal{N}_t$ (where the unbounded quantifier comes solely from the tensor-power regularization $n \to \infty$ in $\lim_{n\to\infty} \frac{1}{n} Q^{(1)}(\mathcal{N}_t^{\otimes n})$), rather than $\exists m$ over an MPO family of growing dimension $(s+1)^m$. Bridging from an unbounded family $\mathcal{M}_{t,m}$ to a single finite-dimensional channel $\mathcal{N}_t$ requires an encoding where $\mathcal{N}_t^{\otimes n}$ simulates an $n$-step computation while remaining zero-capacity for all $n$ on non-halting inputs; this remains open.
