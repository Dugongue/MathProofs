# The Noncommutative Geometry–Logic Dictionary: Entanglement-Assisted Tripartite Quantum-LU Undecidability, Fixed-Format $C^*$-Minrank, and the Cuntz-Algebra Corner

**Status.** Self-contained mathematical paper with complete proofs. Every theorem, proposition, lemma, corollary, and open problem is explicitly labeled **PROVED**, **PROVED MODULO [...]**, **FALSE**, or **OPEN**.

---

## Executive Summary and Results Table

This paper establishes three main advances linking quantum information theory, noncommutative algebraic geometry, and $C^*$-algebraic rigidity:

1. **Undecidability and Format-Minimal Separation for Entanglement-Assisted Tripartite Quantum-LU Equivalence (§1).**
   - We formulate **entanglement-assisted tripartite quantum-LU equivalence** operationally as **oblivious catalytic quantum-bus local unitary equivalence**: two normalized tripartite pure states $|\Psi_1\rangle, |\Psi_2\rangle \in \mathbb{C}^{d_1} \otimes \mathbb{C}^{d_2} \otimes \mathbb{C}^{d_3}$ satisfy $|\Psi_1\rangle \cong_{q\text{-LU}} |\Psi_2\rangle$ if and only if there exist a finite-dimensional ancilla space $\mathbb{C}^d$ and local unitaries $\widetilde{U}^{(\ell)} \in U(\mathbb{C}^{d_\ell} \otimes \mathbb{C}^d)$ ($\ell = 1, 2, 3$) routing the $d$-dimensional bus sequentially across the three parties so that $(\widetilde{U}^{(1)}\widetilde{U}^{(2)}\widetilde{U}^{(3)})(|\Psi_1\rangle \otimes |\varphi\rangle_A) = |\Psi_2\rangle \otimes |\varphi\rangle_A$ for **every** ancilla state $|\varphi\rangle_A \in \mathbb{C}^d$ (**Proposition 1.1**, **PROVED**), with the commuting-operator / tracial $qc$-model replacing $M_d(\mathbb{C})$ by a unital $C^*$-algebra carrying a faithful tracial state $\tau$.
   - Handling state normalization via an exact **mutual-majorization** proof (showing that the sorted slice-norm vectors $\tilde{\mathbf{d}}(\Gamma_1)$ and $\tilde{\mathbf{d}}(\Gamma_2)$ majorize each other, hence coincide), we prove exact bidirectional reflection for the normalized graph states $|\widetilde{\Psi}(\Gamma)\rangle := \widetilde{T}(\Gamma) / \|\widetilde{T}(\Gamma)\|_2 \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+2}$ (**Theorem 1.2**, **PROVED**). Consequently, while classical LU equivalence is decidable in $\mathrm{PSPACE}$ in general and in quasipolynomial time $2^{O((\log n)^c)}$ on $\{|\widetilde{\Psi}(\Gamma)\rangle\}$ via Babai's algorithm, quantum-LU equivalence is **$\mathrm{RE}$-complete** in the $q$-model and **co-$\mathrm{RE}$-hard** (hence **UNDECIDABLE** in both models, with a strict $q \neq qc$ separation) in the $qc$-model (**Theorem 1.3**, **PROVED MODULO** Atserias et al. 2019, Slofstra 2019, Ji–Natarajan–Vidick–Wright–Yuen 2020, Babai 2016).
   - Proving an explicit **Classical SLOCC Rigidity** theorem for $\widetilde{T}(\Gamma)$ on non-degenerate regular graphs (**Proposition 1.4**, **PROVED**), we exhibit via the 24-vertex, 9-regular Mermin–Peres magic-square graph pair of Atserias et al. (2019) a concrete **$24 \times 24 \times 26$** pair of normalized tripartite pure states that are **quantum-LU equivalent in the $q$-model** (with a $2$-qubit, $d = 4$ catalytic bus) yet **NOT classically SLOCC-equivalent** (**Theorem 1.5**, **PROVED MODULO** Atserias et al. 2019).

2. **The Noncommutative Geometry–Logic Dictionary: Fixed-Format vs. Varying-Format Noncommutative Minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ (§2).**
   - Extending the pinned minrank compiler of Part 1 from commutative fields to **every stably finite unital ring $\mathcal{A}$** (including every $M_k(\mathbb{C})$ and every tracial $C^*$-algebra), we prove that noncommutative inner-rank minimization $\min_{\xi \in \mathcal{A}^n} \operatorname{rank}_{\mathcal{A}}(A_0 \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x) = 2m$ encodes **arbitrary** finite systems of noncommutative polynomial equations $P_1(X) = \dots = P_t(X) = 0$ over $\mathcal{A}$ (**Theorem 2.1**, **PROVED**).
   - Proving a **Unitary = General-Linear = Finite-Quotient Equivalence** for central involutions via Mal'cev's theorem (**Lemma 2.2**, **PROVED**), we eliminate the $*$-operation entirely and obtain **varying-format $\mathrm{RE}$-completeness** of star-free noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ (**Theorem 2.3**, **PROVED MODULO** Slofstra 2019).
   - Introducing a **Trace-Idempotent Rationality Gadget** ($r - E = [A, B]$, $E^2 = E$, commuting with a scalar subalgebra $\mathcal{C}$), we prove that **fixed-format** noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ captures **every $\emptyset$-$\exists$-definable subset of $\mathbb{Q}^p$**—even though every $M_k(\mathbb{C})$ is a complex matrix algebra over $\mathbb{C}$! Consequently, **fixed-format** noncommutative minrank on a single integer affine line $c \in \mathbb{Z}$ over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ is **$\Sigma_1^0$-complete (UNDECIDABLE)** (**Theorem 2.4**, **PROVED** unconditionally for rational existential capture; $\Sigma_1^0$-completeness **PROVED MODULO** Bhargava–Burungale 2026 & MRDP).
   - This establishes a sharp **Noncommutative Wall A** on the exact same linear matrix pencil $L(\xi) = A_0 \otimes I_k + \sum_{x=1}^n A_x \otimes \xi_x$: **maxrank** (noncommutative Edmonds' problem, $\operatorname{rank}_{M_k(\mathbb{C})} L(\xi) = 3m$) lies in **$\mathrm{P}$** (Cohn; Garg–Gurvits–Oliveira–Wigderson; Ivanyos–Qiao–Subrahmanyam), whereas **minrank** ($\operatorname{rank}_{M_k(\mathbb{C})} L(\xi) \le 2m$) is **undecidable even in fixed format** (**Theorem 2.5**, **PROVED MODULO** GGOW 2016 / IQS 2017; extension of Ja'Ja''s slice lemma to unconstrained ordered triple-product 3-tensor rank over $M_k(\mathbb{C})$ localized as **OPEN**).

3. **Complete Resolution of the Cuntz-Algebra $\mathcal{O}_2$ Corner (§3).**
   - We **refute** the conjecture that the Cuntz algebra $\mathcal{O}_2$ admits a non-magic-unitary general unitary quantum isotopy of $\langle n \rangle$ (**FALSE**). Using a five-line $C^*$-positivity argument on pairwise orthogonal row elements $q_{ka} = (u^{(1)}_{ka})^* u^{(1)}_{ka}$, we prove **unconditional rigidity of $\mathrm{QAut}_U(\langle n \rangle)$**: for **every** $n \ge 1$ and **every** nonzero unital $C^*$-algebra $\mathcal{A}$ (with **no** trace and **no** biunitarity assumed), every unitary quantum isotopy $(U^{(1)}, U^{(2)}, V) \in U_n(\mathcal{A})^3$ of $\langle n \rangle$ is **automatically biunitary** and consists of partial isometries generating four magic unitaries $P, Q, R, S \in M_n(\mathcal{A})$ (**Theorem 3.1**, **PROVED**).
   - Conversely, we prove that the **slice Gram-matrix block-diagonalization** step genuinely fails without a trace or biunitarity: we construct an **explicit, non-block-diagonal** unitary $U \in U_2(\mathcal{O}_2)$ (living inside the Toeplitz subalgebra $\mathcal{T} \hookrightarrow \mathcal{O}_2$) that satisfies the full matrix Gram identity $\sum_{c=1}^2 d_c u_{kc}^* u_{lc} = d_k \delta_{kl} 1_{\mathcal{O}_2}$ for $(d_1, d_2) = (1, 2)$ (**Theorem 3.2**, **PROVED**). This pinpoints the exact location of the non-tracial, non-biunitary obstruction.

### Summary of Results

| # | Result | Status | Section |
| :--- | :--- | :--- | :--- |
| **Prop 1.1** | Operational equivalence: $q$-model quantum-LU $\iff$ oblivious catalytic quantum-bus local unitary circuit | **PROVED** | §1.1 |
| **Thm 1.2** | Exact bidirectional quantum-LU reflection for normalized states $|\widetilde{\Psi}(\Gamma)\rangle$ ($q$ and $qc$ models) via mutual majorization | **PROVED** | §1.2 |
| **Thm 1.3** | Complexity dichotomy: classical LU in $\mathrm{PSPACE}$ (quasipolynomial on $|\widetilde{\Psi}(\Gamma)\rangle$) vs. $q$-LU $\mathrm{RE}$-complete, $qc$-LU co-$\mathrm{RE}$-hard, and $q \neq qc$ separation | **PROVED MODULO** Atserias et al. 2019, Slofstra 2019, JNVWY 2020, Babai 2016 | §1.3 |
| **Prop 1.4** | Classical SLOCC rigidity of $\widetilde{T}(\Gamma)$ for non-degenerate regular graphs | **PROVED** | §1.4 |
| **Thm 1.5** | Explicit $24 \times 24 \times 26$ tripartite pure states that are $q$-LU equivalent ($d = 4$ bus) yet NOT classically SLOCC-equivalent | **PROVED MODULO** Atserias et al. 2019 | §1.4 |
| **Thm 2.1** | Stably-finite noncommutative pinned minrank theorem (exact encoding of arbitrary noncommutative polynomial systems) | **PROVED** | §2.1 |
| **Lem 2.2** | Unitary = General-Linear = Finite-Quotient equivalence for central involutions in finitely generated groups | **PROVED** | §2.2 |
| **Thm 2.3** | Varying-format $\mathrm{RE}$-completeness of star-free noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ | **PROVED MODULO** Slofstra 2019 | §2.2 |
| **Thm 2.4** | Trace-idempotent rationality gadget: fixed-format noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ captures all $\exists$-definable subsets of $\mathbb{Q}^p$; fixed-format $\Sigma_1^0$-completeness on an affine line | **PROVED** ($\mathbb{Q}$-capture); $\Sigma_1^0$-completeness **PROVED MODULO** Bhargava–Burungale 2026 & MRDP | §2.3 |
| **Thm 2.5** | Noncommutative Wall A: Maxrank (in $\mathrm{P}$) vs. Minrank (fixed-format undecidable); unconstrained ordered $M_k(\mathbb{C})$-3-tensor Ja'Ja' extension | **PROVED MODULO** GGOW 2016 / IQS 2017; ordered 3-tensor rank **OPEN** | §2.4 |
| **Thm 3.1** | Unconditional rigidity & automatic biunitarity of $\mathrm{QAut}_U(\langle n \rangle)$ in every unital $C^*$-algebra (refutes $\mathcal{O}_2$ non-magic-unitary counterexample as **FALSE**) | **PROVED** | §3.1 |
| **Thm 3.2** | Explicit non-block-diagonal unitary $U \in U_2(\mathcal{O}_2)$ satisfying the full slice Gram identity for $(d_1, d_2) = (1, 2)$; non-tracial non-biunitary general 3-tensor isotopy undecidability | **PROVED** (separation); undecidability **OPEN** | §3.2 |

---

## 1. Entanglement-Assisted Tripartite Quantum-LU Equivalence and Its Undecidability

### 1.1 Operational Formulation: Oblivious Catalytic Quantum-Bus Local Unitaries

Let $|\Psi_1\rangle, |\Psi_2\rangle \in \mathcal{H}_1 \otimes \mathcal{H}_2 \otimes \mathcal{H}_3 := \mathbb{C}^{d_1} \otimes \mathbb{C}^{d_2} \otimes \mathbb{C}^{d_3}$ be two normalized tripartite pure states ($\||\Psi_\alpha\rangle\|_2 = 1$), with computational-basis amplitudes $(\Psi_\alpha)_{abc} = \langle a b c | \Psi_\alpha \rangle$. Recall that $|\Psi_1\rangle$ and $|\Psi_2\rangle$ are **classically locally unitarily (LU) equivalent** ($|\Psi_1\rangle \cong_{\mathrm{LU}} |\Psi_2\rangle$) if there exist $U^{(\ell)} \in U(d_\ell)$ ($\ell = 1, 2, 3$) such that $(U^{(1)} \otimes U^{(2)} \otimes U^{(3)}) |\Psi_1\rangle = |\Psi_2\rangle$, and **classically SLOCC-equivalent** ($|\Psi_1\rangle \cong_{\mathrm{SLOCC}} |\Psi_2\rangle$) if $(A \otimes B \otimes C) |\Psi_1\rangle = |\Psi_2\rangle$ for some $A \in \mathrm{GL}_{d_1}(\mathbb{C}), B \in \mathrm{GL}_{d_2}(\mathbb{C}), C \in \mathrm{GL}_{d_3}(\mathbb{C})$.

We now define the two operator-algebraic / entanglement-assisted quantum generalizations of LU equivalence:

- **Finite-dimensional ($q$-model) Quantum-LU Equivalence ($|\Psi_1\rangle \cong_{q\text{-LU}} |\Psi_2\rangle$):** There exist an integer $d \ge 1$ and three block-unitaries $U^{(\ell)} = (u^{(\ell)}_{ij}) \in U_{d_\ell}(M_d(\mathbb{C}))$ ($\ell = 1, 2, 3$)—with no commutation assumed among their $M_d(\mathbb{C})$-entries—such that
  $$\sum_{a=1}^{d_1} \sum_{b=1}^{d_2} \sum_{c=1}^{d_3} (\Psi_1)_{abc}\, u^{(1)}_{ia}\, u^{(2)}_{jb}\, u^{(3)}_{kc} = (\Psi_2)_{ijk}\, I_d \qquad \forall\, i \in [d_1],\; j \in [d_2],\; k \in [d_3]. \tag{1.1}$$
- **Tracial / Commuting-Operator ($qc$-model) Quantum-LU Equivalence ($|\Psi_1\rangle \cong_{qc\text{-LU}} |\Psi_2\rangle$):** There exist a nonzero unital $C^*$-algebra $\mathcal{A}$ equipped with a faithful tracial state $\tau : \mathcal{A} \to \mathbb{C}$ (equivalently, via GNS, a finite von Neumann algebra $\mathcal{M} \subseteq B(\mathcal{H}_{\mathrm{anc}})$ with faithful normal tracial state $\tau$) and unitaries $U^{(\ell)} \in U_{d_\ell}(\mathcal{A})$ satisfying (1.1) with $I_d$ replaced by $1_{\mathcal{A}}$.

#### Proposition 1.1 (Operational Characterization as Oblivious Catalytic Quantum-Bus LU) — **PROVED**
*Let $|\Psi_1\rangle, |\Psi_2\rangle \in \mathbb{C}^{d_1} \otimes \mathbb{C}^{d_2} \otimes \mathbb{C}^{d_3}$ be normalized tripartite pure states. Then $|\Psi_1\rangle \cong_{q\text{-LU}} |\Psi_2\rangle$ holds with ancilla dimension $d$ if and only if there exist local unitaries $U^{(1)}_{1A} \in U(\mathcal{H}_1 \otimes \mathbb{C}^d)$, $U^{(2)}_{2A} \in U(\mathcal{H}_2 \otimes \mathbb{C}^d)$, and $U^{(3)}_{3A} \in U(\mathcal{H}_3 \otimes \mathbb{C}^d)$ coupling each party individually to a $d$-dimensional ancilla register $A$ such that the sequential one-round quantum-bus circuit*
$$\widetilde{U}^{(1)} \widetilde{U}^{(2)} \widetilde{U}^{(3)} := \bigl(U^{(1)}_{1A} \otimes I_{23}\bigr)\bigl(U^{(2)}_{2A} \otimes I_{13}\bigr)\bigl(U^{(3)}_{3A} \otimes I_{12}\bigr)$$
*transforms $|\Psi_1\rangle$ into $|\Psi_2\rangle$ **obliviously and catalytically** for every state of the ancilla register:*
$$\bigl(\widetilde{U}^{(1)} \widetilde{U}^{(2)} \widetilde{U}^{(3)}\bigr)\bigl(|\Psi_1\rangle_{123} \otimes |\varphi\rangle_A\bigr) = |\Psi_2\rangle_{123} \otimes |\varphi\rangle_A \qquad \forall\, |\varphi\rangle_A \in \mathbb{C}^d. \tag{1.2}$$
*In particular, taking $|\varphi\rangle_A$ to be one half of a maximally entangled state $|\Phi_d^+\rangle_{A A'}$ shows that the bus $A$ decouples completely from the tripartite system without disturbing any entanglement with an external reference $A'$.*

*Proof.* Under the canonical $*$-isomorphism $M_{d_\ell}(M_d(\mathbb{C})) \cong B(\mathcal{H}_\ell \otimes \mathbb{C}^d)$, a matrix $U^{(\ell)} = (u^{(\ell)}_{ia}) \in U_{d_\ell}(M_d(\mathbb{C}))$ corresponds to the unitary operator $U^{(\ell)}_{\ell A} = \sum_{i, a=1}^{d_\ell} |i\rangle\langle a|_\ell \otimes u^{(\ell)}_{ia} \in U(\mathcal{H}_\ell \otimes \mathbb{C}^d)$. Applying $\widetilde{U}^{(3)}$, then $\widetilde{U}^{(2)}$, then $\widetilde{U}^{(1)}$ to $|a b c\rangle \otimes |\varphi\rangle_A$ yields
$$\widetilde{U}^{(1)}\widetilde{U}^{(2)}\widetilde{U}^{(3)}\bigl(|a b c\rangle \otimes |\varphi\rangle_A\bigr) = \sum_{i, j, k} |i j k\rangle \otimes u^{(1)}_{ia} u^{(2)}_{jb} u^{(3)}_{kc} |\varphi\rangle_A.$$
By linearity,
$$\widetilde{U}^{(1)}\widetilde{U}^{(2)}\widetilde{U}^{(3)}\bigl(|\Psi_1\rangle \otimes |\varphi\rangle_A\bigr) = \sum_{i, j, k} |i j k\rangle \otimes \left(\sum_{a, b, c} (\Psi_1)_{abc}\, u^{(1)}_{ia} u^{(2)}_{jb} u^{(3)}_{kc}\right) |\varphi\rangle_A.$$
This equals $|\Psi_2\rangle \otimes |\varphi\rangle_A = \sum_{i, j, k} |i j k\rangle \otimes (\Psi_2)_{ijk} |\varphi\rangle_A$ for all $|\varphi\rangle_A \in \mathbb{C}^d$ if and only if the operator in parentheses equals $(\Psi_2)_{ijk} I_d$ for every $(i, j, k)$, which is precisely (1.1). $\blacksquare$

*Connection to Entanglement-Assisted Nonlocal Games.* In the synchronous graph-isomorphism nonlocal game $G_{\mathrm{iso}}(\Gamma_1, \Gamma_2)$ (Atserias et al. 2019), Alice and Bob share an entangled state and win with probability $1$ in the finite-dimensional ($q$) or commuting-operator ($qc$) model if and only if there exists a magic unitary $P \in M_n(\mathcal{A})$ (with $\mathcal{A} = M_d(\mathbb{C})$ or a tracial $C^*$-algebra $\mathcal{A}$) satisfying $P A_{\Gamma_1} = A_{\Gamma_2} P$. As Theorem 1.2 below shows, for the normalized graph states $|\widetilde{\Psi}(\Gamma)\rangle$, quantum-LU equivalence is **bi-directionally equivalent** to the existence of a winning entanglement-assisted strategy for $G_{\mathrm{iso}}(\Gamma_1, \Gamma_2)$ in the exact same correlation model ($q$ or $qc$).

---

### 1.2 Exact Bidirectional Reflection for Normalized Tripartite Pure States

For any finite simple graph $\Gamma$ on $n \ge 2$ vertices with adjacency matrix $A_\Gamma$ and complement adjacency matrix $A_{\overline{\Gamma}} = J_n - I_n - A_\Gamma$, recall the unnormalized integer 3-tensor
$$\widetilde{T}(\Gamma) := \sum_{i=1}^n |i i i\rangle \;+\; n \sum_{i, j=1}^n (A_\Gamma)_{ij}\, |i j\rangle |n+1\rangle \;+\; n^3 \sum_{i, j=1}^n (A_{\overline{\Gamma}})_{ij}\, |i j\rangle |n+2\rangle \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+2},$$
and define the **normalized tripartite pure state**
$$|\widetilde{\Psi}(\Gamma)\rangle := \frac{\widetilde{T}(\Gamma)}{\|\widetilde{T}(\Gamma)\|_2} \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+2}, \qquad \|\widetilde{T}(\Gamma)\|_2^2 = n + 2 n^2 |E(\Gamma)| + 2 n^6 |E(\overline{\Gamma})|. \tag{1.3}$$

Because dividing $\widetilde{T}(\Gamma_1)$ and $\widetilde{T}(\Gamma_2)$ by their respective norms $C_\alpha := \|\widetilde{T}(\Gamma_\alpha)\|_2$ could a priori rescale graphs with different edge counts to equal total norm $1$, one must verify that normalization does not create spurious quantum-LU equivalences. We establish this via an exact **mutual-majorization** argument.

#### Theorem 1.2 (Exact Bidirectional Quantum-LU Reflection for Normalized States $|\widetilde{\Psi}(\Gamma)\rangle$) — **PROVED**
*Let $\Gamma_1, \Gamma_2$ be finite simple graphs on $n \ge 2$ vertices, neither empty nor complete. Then:*
1. *$|\widetilde{\Psi}(\Gamma_1)\rangle \cong_{q\text{-LU}} |\widetilde{\Psi}(\Gamma_2)\rangle \iff \Gamma_1 \cong_q \Gamma_2$.*
2. *$|\widetilde{\Psi}(\Gamma_1)\rangle \cong_{qc\text{-LU}} |\widetilde{\Psi}(\Gamma_2)\rangle \iff \Gamma_1 \cong_{qc} \Gamma_2$.*
3. *$|\widetilde{\Psi}(\Gamma_1)\rangle \cong_{\mathrm{LU}} |\widetilde{\Psi}(\Gamma_2)\rangle \iff \Gamma_1 \cong \Gamma_2$.*

*Proof.*
**($\Leftarrow$)** If $P \in M_n(\mathcal{A})$ is a magic unitary with $P A_{\Gamma_1} = A_{\Gamma_2} P$, then $\Gamma_1$ and $\Gamma_2$ have the same number of edges: indeed, taking any state $\varphi$ on $\mathcal{A}$ gives a doubly stochastic matrix $S_{ia} = \varphi(p_{ia})$ satisfying $S A_{\Gamma_1} = A_{\Gamma_2} S$, and summing all entries yields $2|E(\Gamma_1)| = \mathbf{1}^\top S A_{\Gamma_1} \mathbf{1} = \mathbf{1}^\top A_{\Gamma_2} S \mathbf{1} = 2|E(\Gamma_2)|$. Hence $C_1 = C_2$, so setting $U^{(1)} = U^{(2)} = P$ and $U^{(3)} = P \oplus 1_{\mathcal{A}} \oplus 1_{\mathcal{A}}$ gives a quantum-LU equivalence from $|\widetilde{\Psi}(\Gamma_1)\rangle$ to $|\widetilde{\Psi}(\Gamma_2)\rangle$ in the exact same $C^*$-algebra $\mathcal{A}$.

**($\Rightarrow$)** Let $(U^{(1)}, U^{(2)}, U^{(3)}) \in U_n(\mathcal{A}) \times U_n(\mathcal{A}) \times U_{n+2}(\mathcal{A})$ be a quantum-LU equivalence from $|\widetilde{\Psi}(\Gamma_1)\rangle$ to $|\widetilde{\Psi}(\Gamma_2)\rangle$ over a unital $C^*$-algebra $\mathcal{A}$ with faithful tracial state $\tau$ (which covers all three parts: $\mathcal{A} = \mathbb{C}$, $\mathcal{A} = M_d(\mathbb{C})$, and general tracial $\mathcal{A}$).

Let $\tilde{d}_c(\Gamma_\alpha) := d_c(\Gamma_\alpha) / C_\alpha^2$ ($c \in [n+2]$) be the squared Hilbert–Schmidt norms of the pairwise orthogonal mode-$3$ slices of $|\widetilde{\Psi}(\Gamma_\alpha)\rangle$, where $d_1 = \dots = d_n = 1$, $d_{n+1}(\Gamma_\alpha) = 2 n^2 |E(\Gamma_\alpha)|$, and $d_{n+2}(\Gamma_\alpha) = 2 n^6 |E(\overline{\Gamma}_\alpha)|$. Since $1 \le |E(\Gamma_\alpha)| \le \binom{n}{2} - 1$ and $n \ge 2$, we have the strict ordering
$$0 < \tilde{d}_1(\Gamma_\alpha) = \dots = \tilde{d}_n(\Gamma_\alpha) < \tilde{d}_{n+1}(\Gamma_\alpha) < \tilde{d}_{n+2}(\Gamma_\alpha) \qquad (\alpha = 1, 2).$$

We derive **two** Gram identities relating $\tilde{\mathbf{d}}(\Gamma_1)$ and $\tilde{\mathbf{d}}(\Gamma_2)$:
- *Forward Gram identity:* Applying the slice Gram-matrix identity (Lemma 1.1(1) of the companion paper on unitary 3-tensor quantum isotopy) to (1.1) gives
  $$\sum_{c=1}^{n+2} \tilde{d}_c(\Gamma_1)\, (u^{(3)}_{kc})^* u^{(3)}_{kc} = \tilde{d}_k(\Gamma_2)\, 1_{\mathcal{A}} \qquad \forall\, k \in [n+2]. \tag{1.4}$$
- *Reverse Gram identity:* Multiply (1.1) on the left by $(u^{(1)}_{ia'})^*$ and sum over $i \in [n]$, then on the left by $(u^{(2)}_{jb'})^*$ and sum over $j \in [n]$, then on the right by $(u^{(3)}_{kc'})^*$ and sum over $k \in [n+2]$; using $U^{(1)*} U^{(1)} = I_n$, $U^{(2)*} U^{(2)} = I_n$, and $U^{(3)} U^{(3)*} = I_{n+2}$, we obtain the inverted relation
  $$(\Psi_1)_{a' b' c'}\, 1_{\mathcal{A}} = \sum_{i, j, k} (\Psi_2)_{ijk}\, (u^{(2)}_{jb'})^* (u^{(1)}_{ia'})^* (u^{(3)}_{kc'})^*.$$
  Taking the adjoint gives $\overline{(\Psi_1)_{a' b' c'}}\, 1_{\mathcal{A}} = \sum_{i, j, k} \overline{(\Psi_2)_{ijk}}\, u^{(3)}_{kc'} u^{(1)}_{ia'} u^{(2)}_{jb'}$. Multiplying this on the right by its adjoint and summing over $a', b' \in [n]$ uses $\sum_{b'} u^{(2)}_{jb'} (u^{(2)}_{j' b'})^* = \delta_{j j'} 1_{\mathcal{A}}$ and $\sum_{a'} u^{(1)}_{ia'} (u^{(1)}_{i' a'})^* = \delta_{i i'} 1_{\mathcal{A}}$, collapsing the right-hand side to
  $$\tilde{d}_{c'}(\Gamma_1)\, 1_{\mathcal{A}} = \sum_{k=1}^{n+2} \tilde{d}_k(\Gamma_2)\, u^{(3)}_{kc'} (u^{(3)}_{kc'})^* \qquad \forall\, c' \in [n+2]. \tag{1.5}$$

Now define the matrix $S = (s_{kc}) \in M_{n+2}(\mathbb{R}_{\ge 0})$ by $s_{kc} := \tau\bigl((u^{(3)}_{kc})^* u^{(3)}_{kc}\bigr) = \tau\bigl(u^{(3)}_{kc} (u^{(3)}_{kc})^*\bigr)$. Because $U^{(3)}$ is unitary and $\tau$ is a tracial state, $S$ is **doubly stochastic**. Applying $\tau$ to (1.4) and (1.5) yields simultaneously
$$\tilde{\mathbf{d}}(\Gamma_2) = S\, \tilde{\mathbf{d}}(\Gamma_1) \qquad \text{and} \qquad \tilde{\mathbf{d}}(\Gamma_1) = S^\top \tilde{\mathbf{d}}(\Gamma_2).$$
By the Hardy–Littlewood–Pólya theorem, $\tilde{\mathbf{d}}(\Gamma_2) \prec \tilde{\mathbf{d}}(\Gamma_1)$ and $\tilde{\mathbf{d}}(\Gamma_1) \prec \tilde{\mathbf{d}}(\Gamma_2)$, so $\tilde{\mathbf{d}}(\Gamma_1)$ and $\tilde{\mathbf{d}}(\Gamma_2)$ are permutations of each other. Since both vectors are already sorted in nondecreasing order, they must be equal: $\tilde{d}_c(\Gamma_1) = \tilde{d}_c(\Gamma_2)$ for all $c \in [n+2]$.

In particular, $\tilde{d}_1(\Gamma_1) = \tilde{d}_1(\Gamma_2)$ gives $1/C_1^2 = 1/C_2^2$, hence $C_1 = C_2$ (and $|E(\Gamma_1)| = |E(\Gamma_2)|$). Multiplying (1.1) by $C_1 = C_2$ reduces directly to an unnormalized unitary quantum isotopy between $\widetilde{T}(\Gamma_1)$ and $\widetilde{T}(\Gamma_2)$ over $\mathcal{A}$, whence $\Gamma_1 \cong_{\mathcal{A}} \Gamma_2$ by Theorem 1.3 of the companion paper on unitary 3-tensor quantum isotopy. $\blacksquare$

---

### 1.3 Classical vs. Quantum-LU Complexity Dichotomy

#### Theorem 1.3 (Undecidability of Entanglement-Assisted Tripartite Quantum-LU Equivalence) — **PROVED MODULO** Atserias et al. 2019, Slofstra 2019, JNVWY 2020, Babai 2016
*Consider the decision problem of testing whether two normalized tripartite pure states $|\Psi_1\rangle, |\Psi_2\rangle \in \mathbb{C}^{d_1} \otimes \mathbb{C}^{d_2} \otimes \mathbb{C}^{d_3}$ (specified by integer unnormalized tensors $T_1, T_2 \in \mathbb{Z}^{d_1 \times d_2 \times d_3}$ with $|\Psi_\alpha\rangle = T_\alpha / \|T_\alpha\|_2$) are equivalent:*
1. *(Classical LU Equivalence — Decidable)* *In general, $|\Psi_1\rangle \cong_{\mathrm{LU}} |\Psi_2\rangle$ is decidable in $\mathrm{PSPACE}$ (via the existential theory of $\mathbb{R}$). On the graph-state family $\{|\widetilde{\Psi}(\Gamma)\rangle\}$, classical LU equivalence reduces to Graph Isomorphism, hence is decidable in quasipolynomial time $2^{O((\log n)^c)}$ (Babai 2016).*
2. *(Finite-Dimensional $q$-Model Quantum-LU Equivalence — $\mathrm{RE}$-Complete)* *Deciding $|\Psi_1\rangle \cong_{q\text{-LU}} |\Psi_2\rangle$ is **$\mathrm{RE}$-complete** (hence **UNDECIDABLE**).*
3. *(Tracial $qc$-Model Quantum-LU Equivalence — co-$\mathrm{RE}$-Hard)* *Deciding $|\Psi_1\rangle \cong_{qc\text{-LU}} |\Psi_2\rangle$ is **co-$\mathrm{RE}$-hard** (hence **UNDECIDABLE**).*
4. *(Strict $q \neq qc$ Separation)* *There exist explicit normalized tripartite pure states $|\widetilde{\Psi}(\Gamma_1)\rangle, |\widetilde{\Psi}(\Gamma_2)\rangle$ that are $qc$-LU equivalent yet **NOT** $q$-LU equivalent.*

*Proof.*
(1) Writing $U^{(\ell)} = X^{(\ell)} + i Y^{(\ell)}$ ($X^{(\ell)}, Y^{(\ell)} \in M_{d_\ell}(\mathbb{R})$) expresses $(U^{(1)} \otimes U^{(2)} \otimes U^{(3)})|\Psi_1\rangle = |\Psi_2\rangle$ as an existential polynomial system over $\mathbb{R}$ (with $\|T_\alpha\|_2$ eliminated by squaring or introducing positive real variables $c_\alpha > 0$, $c_\alpha^2 = \|T_\alpha\|_2^2$), which lies in $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ (Canny 1988). On $\{|\widetilde{\Psi}(\Gamma)\rangle\}$, Theorem 1.2(3) gives $|\widetilde{\Psi}(\Gamma_1)\rangle \cong_{\mathrm{LU}} |\widetilde{\Psi}(\Gamma_2)\rangle \iff \Gamma_1 \cong \Gamma_2$, which is in $2^{O((\log n)^c)}$ by Babai (2016).

(2) For each fixed $d \ge 1$, equation (1.1) over $U_{d_\ell}(M_d(\mathbb{C}))$ is a first-order sentence in $\exists\mathbb{R}$, hence decidable; enumerating $d = 1, 2, \dots$ places $\cong_{q\text{-LU}}$ in $\mathrm{RE}$. Hardness follows by composing the polynomial-time reduction $\mathcal{F} \mapsto (\Gamma_1(\mathcal{F}), \Gamma_2(\mathcal{F}))$ of Atserias et al. (2019, Thm 5.13) with Theorem 1.2(1) and the $\mathrm{RE}$-hardness of finite-dimensional linear BCS satisfiability (Slofstra 2019; Ji–Natarajan–Vidick–Wright–Yuen 2020).

(3)–(4) By $\mathrm{MIP}^* = \mathrm{RE}$ (JNVWY 2020) and the Atserias et al. (2019) BCS-to-graph-isomorphism reduction, deciding $\Gamma_1 \cong_{qc} \Gamma_2$ is co-$\mathrm{RE}$-hard (specifically, via the failure of Connes' embedding problem, there is no algorithm separating $q$-unsatisfiable from $qc$-satisfiable instances, and the $qc$-satisfiability of BCS / synchronous games is co-$\mathrm{RE}$-hard—in fact, the NPA hierarchy gives a co-$\mathrm{RE}$ semidecision procedure for non-existence of a tracial strategy). Theorem 1.2(2) transfers both co-$\mathrm{RE}$-hardness and the $q \neq qc$ separation directly to $|\widetilde{\Psi}(\Gamma_1)\rangle, |\widetilde{\Psi}(\Gamma_2)\rangle$. $\blacksquare$

---

### 1.4 Classical SLOCC Rigidity and the Format-Minimal $24 \times 24 \times 26$ Separation

We now prove that for non-degenerate regular graphs, even the far coarser relation of **classical SLOCC equivalence** ($\mathrm{GL}_n(\mathbb{C}) \times \mathrm{GL}_n(\mathbb{C}) \times \mathrm{GL}_{n+2}(\mathbb{C})$) faithfully reflects graph isomorphism on $\widetilde{T}(\Gamma)$.

#### Proposition 1.4 (Classical SLOCC Rigidity of $\widetilde{T}(\Gamma)$) — **PROVED**
*Let $\Gamma_1, \Gamma_2$ be finite simple $d$-regular graphs on an even number $n \ge 4$ of vertices with $2 \le d \le n - 3$, such that neither $\Gamma_1$ nor $\overline{\Gamma}_1$ is a complete bipartite graph or a disjoint union of cliques. Then:*
$$|\widetilde{\Psi}(\Gamma_1)\rangle \cong_{\mathrm{SLOCC}} |\widetilde{\Psi}(\Gamma_2)\rangle \iff \Gamma_1 \cong \Gamma_2.$$

*Proof.*
($\Leftarrow$) A graph isomorphism $\pi \in S_n$ gives $(P_\pi, P_\pi, P_\pi \oplus 1 \oplus 1) \in U(n) \times U(n) \times U(n+2) \subseteq \mathrm{SLOCC}$.

($\Rightarrow$) Suppose $(A, B, C) \in \mathrm{GL}_n(\mathbb{C}) \times \mathrm{GL}_n(\mathbb{C}) \times \mathrm{GL}_{n+2}(\mathbb{C})$ maps $\widetilde{T}(\Gamma_1)$ to $\widetilde{T}(\Gamma_2)$. Then the linear isomorphism $\Phi(M) := A M B^\top$ maps the $(n+2)$-dimensional slice space
$$\mathcal{S}(\Gamma_1) := \mathrm{span}_{\mathbb{C}}\bigl\{E_{11}, \dots, E_{nn}, A_{\Gamma_1}, A_{\overline{\Gamma}_1}\bigr\}$$
onto $\mathcal{S}(\Gamma_2)$, preserving matrix rank.

*Step 1 (Classification of rank-$1$ matrices in $\mathcal{S}(\Gamma)$).* Let $M = D + \alpha A_\Gamma + \beta A_{\overline{\Gamma}} \in \mathcal{S}(\Gamma)$ ($D$ diagonal) have rank $1$, say $M = u v^\top$ with $u, v \neq 0$.
- If $\alpha = \beta = 0$, then $M = D$ has rank $1$, so $M \in \mathbb{C}^\times E_{ii}$ for some $i \in [n]$.
- If $\alpha = \beta \neq 0$, then $M = (D - \alpha I_n) + \alpha J_n$. Since $M_{ij} = \alpha \neq 0$ for all $i \neq j$ and $n \ge 4$, every $u_i, v_j$ is nonzero, and $u_i v_j = \alpha$ for all $i \neq j$ forces $u_i$ to be constant and $v_j$ to be constant, hence $M = \alpha J_n$.
- If $\alpha \neq 0, \beta = 0$, then the off-diagonal support of $u v^\top$ equals $E(\Gamma)$. Setting $S = \{i : u_i \neq 0\}$ and $T = \{j : v_j \neq 0\}$, symmetry of $A_\Gamma$ forces $S = T$ (if $i \in S \setminus T$, then since $d \ge 2$ and $\Gamma$ has no isolated vertices, $u_i v_j = \alpha \neq 0$ for some $j \neq i$, so $(j, i) \in E(\Gamma) \implies u_j v_i \neq 0 \implies i \in T$). Thus $\Gamma$ would be a clique on $S$ plus isolated vertices, impossible for a $d$-regular graph with $2 \le d \le n - 3$. Similarly $\alpha = 0, \beta \neq 0$ is impossible.
- If $\alpha, \beta$ are both nonzero and $\alpha \neq \beta$, then $M_{ij} \in \{\alpha, \beta\}$ for all $i \neq j$, so $u_i, v_j \neq 0$ for all $i, j$. Symmetry $u_i v_j = u_j v_i$ ($i \neq j$) forces $v = c u$ ($c \neq 0$), so $c u_i u_j \in \{\alpha, \beta\}$ for all $i \neq j$. Thus $u_i$ takes at most two distinct values $\lambda, \mu$. If $\lambda = \mu$ then $\alpha = \beta$, contradiction; otherwise $\{\lambda^2, \mu^2, \lambda\mu\} \subseteq \{\alpha/c, \beta/c\}$ forces $\lambda = -\mu$ and $\beta = -\alpha$, making $\Gamma$ either a disjoint union of two cliques or a complete bipartite graph, excluded by hypothesis.

Hence $\mathcal{S}(\Gamma_1)$ and $\mathcal{S}(\Gamma_2)$ each contain **exact** $n + 1$ rank-$1$ lines: $\mathcal{L} := \{\mathbb{C} E_{11}, \dots, \mathbb{C} E_{nn}, \mathbb{C} J_n\}$. The map $\Phi(M) = A M B^\top$ must permute $\mathcal{L}$.

*Step 2 (Ruling out $\Phi(\mathbb{C} J_n) \neq \mathbb{C} J_n$).* Suppose for contradiction that $\Phi(J_n) \in \mathbb{C}^\times E_{kk}$ and $\Phi(E_{i_0 i_0}) \in \mathbb{C}^\times J_n$. Relabeling vertices of $\Gamma_1, \Gamma_2$, assume $i_0 = k = n$ and $\Phi(E_{ii}) \in \mathbb{C}^\times E_{ii}$ for $1 \le i \le n - 1$. Then $A e_i = a_i e_i$ and $B e_i = b_i e_i$ for $i < n$, while $A e_n = a_n \mathbf{1}$ and $B e_n = b_n \mathbf{1}$. Since $A \mathbf{1} = \sum_{i=1}^{n-1}(a_i + a_n) e_i + a_n e_n$ must be proportional to $e_n$, we get $a_i = -a_n$ for all $i < n$, and likewise $b_i = -b_n$. Thus up to nonzero scalars $A = B = H$, where $H e_i = e_i$ ($i < n$) and $H e_n = -\mathbf{1}$. Writing $A_{\Gamma_1} = \begin{pmatrix} M & v \\ v^\top & 0 \end{pmatrix}$ with $v \in \{0, 1\}^{n-1}$ the neighborhood indicator of vertex $n$, a direct block multiplication gives
$$H A_{\Gamma_1} H^\top = \begin{pmatrix} M - \mathbf{1} v^\top - v \mathbf{1}^\top & -v \\ -v^\top & 0 \end{pmatrix} \in \mathcal{S}(\Gamma_2).$$
Because $2 \le d \le n - 3$, the vector $v$ has both $0$ and $1$ entries, so the last row of $H A_{\Gamma_1} H^\top$ displays both off-diagonal values $0$ and $-1$. Since every matrix in $\mathcal{S}(\Gamma_2)$ takes at most two off-diagonal values, every off-diagonal entry $(A_{\Gamma_1})_{ij} - v_i - v_j$ ($1 \le i \neq j \le n-1$) must lie in $\{0, -1\}$. Hence the neighborhood $N = \{i < n : v_i = 1\}$ is a clique and $\overline{N} = \{i < n : v_i = 0\}$ is an independent set, making $\Gamma_1$ a **split graph** with clique $K = N \cup \{n\}$ ($|K| = d + 1$) and independent set $I = \overline{N}$. Every vertex in $K$ already has $d$ neighbors in $K$, so there can be no edges between $K$ and $I$, forcing every vertex in $I$ to have degree $0 \neq d$, a contradiction!

*Step 3 (Conclusion).* Therefore $\Phi(\mathbb{C} J_n) = \mathbb{C} J_n$, and $\Phi$ permutes $\{\mathbb{C} E_{11}, \dots, \mathbb{C} E_{nn}\}$ via some $\pi \in S_n$. Hence $A = P_\pi D_1$ and $B = P_\pi D_2$ for invertible diagonal matrices $D_1, D_2$. The condition $D_1 J_n D_2 \in \mathbb{C}^\times J_n$ forces $D_1 = c_1 I_n$ and $D_2 = c_2 I_n$, so $P_\pi A_{\Gamma_1} P_\pi^\top \in \mathcal{S}(\Gamma_2)$. Since $P_\pi A_{\Gamma_1} P_\pi^\top$ has zero diagonal and entries in $\{0, 1\}$, we must have $P_\pi A_{\Gamma_1} P_\pi^\top \in \{A_{\Gamma_2}, A_{\overline{\Gamma}_2}\}$, i.e., $\Gamma_1 \cong \Gamma_2$ or $\Gamma_1 \cong \overline{\Gamma}_2$. Finally, because $n$ is even, $d \neq (n-1)/2$, so $|E(\Gamma_1)| = nd/2 \neq n(n-1-d)/2 = |E(\overline{\Gamma}_2)|$, excluding $\Gamma_1 \cong \overline{\Gamma}_2$. Thus $\Gamma_1 \cong \Gamma_2$. $\blacksquare$

#### Theorem 1.5 (Explicit $24 \times 24 \times 26$ Quantum-LU vs. Classical-SLOCC Separation) — **PROVED MODULO** Atserias et al. 2019
*Let $(\Gamma_1, \Gamma_2)$ be the explicit $24$-vertex pair of non-isomorphic, quantum-isomorphic graphs constructed from the Mermin–Peres magic-square binary constraint system (Atserias et al. 2019, §5.3). Then the two normalized tripartite pure states*
$$|\widetilde{\Psi}(\Gamma_1)\rangle,\; |\widetilde{\Psi}(\Gamma_2)\rangle \in \mathbb{C}^{24} \otimes \mathbb{C}^{24} \otimes \mathbb{C}^{26}$$
*satisfy:*
1. *$|\widetilde{\Psi}(\Gamma_1)\rangle \cong_{q\text{-LU}} |\widetilde{\Psi}(\Gamma_2)\rangle$ via an explicit $2$-qubit ($d = 4$) oblivious catalytic quantum-bus local unitary circuit ($U^{(\ell)} \in U_{d_\ell}(M_4(\mathbb{C}))$);*
2. *$|\widetilde{\Psi}(\Gamma_1)\rangle \not\cong_{\mathrm{SLOCC}} |\widetilde{\Psi}(\Gamma_2)\rangle$ (and a fortiori $|\widetilde{\Psi}(\Gamma_1)\rangle \not\cong_{\mathrm{LU}} |\widetilde{\Psi}(\Gamma_2)\rangle$).*

*Proof.*
In the Atserias et al. (2019) construction for the Mermin–Peres magic square (6 equations of 3 variables each, 4 local satisfying assignments per equation), each graph $\Gamma_\alpha$ has $n = 6 \times 4 = 24$ vertices. Each vertex $(e, \alpha)$ is adjacent in the inconsistency graph to the $3$ other assignments of the same equation $e$ and to $2$ of the $4$ assignments of each of the $3$ equations sharing a variable with $e$, so both $\Gamma_1$ and $\Gamma_2$ are **$9$-regular** on $n = 24$ vertices (and $\overline{\Gamma}_\alpha$ is $14$-regular). Neither $9 + 1 = 10$ nor $14 + 1 = 15$ divides $24$ (ruling out disjoint unions of cliques), and neither $2 \cdot 9 = 18$ nor $2 \cdot 14 = 28$ equals $24$ (ruling out regular complete bipartite graphs). By Atserias et al. (2019), $\Gamma_1 \not\cong \Gamma_2$, while the $2$-qubit Pauli solution of the Mermin–Peres square yields a magic unitary $P \in M_{24}(M_4(\mathbb{C}))$ with $P A_{\Gamma_1} = A_{\Gamma_2} P$. Applying Theorem 1.2(1) and Proposition 1.1 gives (1), and applying Proposition 1.4 gives (2). $\blacksquare$

---

## 2. The Noncommutative Geometry–Logic Dictionary: Fixed-Format vs. Varying-Format Noncommutative Minrank

In Part 1, replacing the commutative base field $K$ moves the complexity of **fixed-format** 3-tensor rank charts from constructible ($\mathrm{PSPACE}$) over $\mathbb{C}$, to semialgebraic ($\exists\mathbb{R}$-complete) over $\mathbb{R}$, to $\Sigma_1^0$-complete over $\mathbb{Q}$. We now replace the commutative field $K$ by the class of **noncommutative finite-dimensional complex matrix algebras $\bigcup_{k \ge 1} M_k(\mathbb{C})$** (and stably finite unital $C^*$-algebras $\mathcal{A}$).

### 2.1 Noncommutative Inner Rank and the Stably-Finite Pinned Minrank Theorem

Let $\mathcal{A}$ be a unital (possibly noncommutative) ring. The **inner rank** (Cohn 1971) of a matrix $M \in M_{p \times q}(\mathcal{A})$ is
$$\operatorname{rank}_{\mathcal{A}}(M) := \min\bigl\{r \ge 0 : \exists\, U \in M_{p \times r}(\mathcal{A}),\; V \in M_{r \times q}(\mathcal{A}),\; M = U V\bigr\}.$$
Over $\mathcal{A} = M_k(\mathbb{C})$, identifying $M_{p \times q}(M_k(\mathbb{C})) \cong M_{pk \times qk}(\mathbb{C})$ yields immediately
$$\operatorname{rank}_{M_k(\mathbb{C})}(M) = \left\lceil \frac{\operatorname{rank}_{\mathbb{C}}(M)}{k} \right\rceil, \qquad \text{so} \qquad \operatorname{rank}_{M_k(\mathbb{C})}(M) \le r \iff \operatorname{rank}_{\mathbb{C}}(M) \le r k. \tag{2.1}$$
Recall that $\mathcal{A}$ is **stably finite** if for every $r \ge 1$ and $X, Y \in M_r(\mathcal{A})$, $X Y = I_r \implies Y X = I_r$. Every finite-dimensional matrix algebra $M_k(\mathbb{C})$ and every unital $C^*$-algebra admitting a faithful tracial state $\tau$ (via its GNS embedding into a finite von Neumann algebra) is stably finite.

Given a linear matrix pencil $L(\xi) = A_0 \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x \in M_D(\mathcal{A})$ specified by a $D \times D \times (n+1)$ scalar 3-tensor $(A_0, A_1, \dots, A_n) \in \mathbb{C}^{D \times D \times (n+1)}$, its **noncommutative minrank over $\mathcal{A}$** is
$$\operatorname{minrank}_{\mathcal{A}}(A_0; A_1, \dots, A_n) := \min_{\xi_1, \dots, \xi_n \in \mathcal{A}} \operatorname{rank}_{\mathcal{A}}\!\left(A_0 \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x\right).$$

#### Theorem 2.1 (Stably-Finite Noncommutative Pinned Minrank Theorem) — **PROVED**
*Let $\mathcal{P}(\theta, X) = (P_1(\theta, X), \dots, P_t(\theta, X))$ be any finite system of noncommutative polynomials in $\mathbb{Z}[\theta_1, \dots, \theta_p]\langle X_1, \dots, X_s \rangle$. There exist integers $m, n \ge 1$ and explicit scalar matrices $A_0(\theta), A_1, \dots, A_n \in M_{3m}(\mathbb{Z}[\theta])$ (computable in polynomial time from $\mathcal{P}$, with $A_1, \dots, A_n$ linearly independent rank-$1$ $\{0, \pm 1\}$-matrices and $A_0(\theta)$ affine-linear in $\theta$ with each $\theta_j$ occurring once) such that for **every stably finite unital ring $\mathcal{A}$** (in particular, for every $M_k(\mathbb{C})$ and every tracial $C^*$-algebra) and every central parameter tuple $\theta \in Z(\mathcal{A})^p$:*
$$\operatorname{minrank}_{\mathcal{A}}\bigl(A_0(\theta); A_1, \dots, A_n\bigr) \in [2m, 3m],$$
*and*
$$\operatorname{minrank}_{\mathcal{A}}\bigl(A_0(\theta); A_1, \dots, A_n\bigr) = 2m \iff \exists\, X \in \mathcal{A}^s,\; P_1(\theta, X) = \dots = P_t(\theta, X) = 0.$$

*Proof.*
Convert $\mathcal{P}(\theta, X) = 0$ into a noncommutative quadratic system $\mathcal{S}_\theta$ of $m$ equations of the forms $c = a + b$, $c = a b$ (respecting multiplication order), $c = a$, and $c = \kappa$ ($\kappa \in \{1, \theta_1, \dots, \theta_p\}$), enforcing the three structural conditions of Part 1 §1.2 via fresh copy equations $v' = v$:
- **(A1)** no variable occurs twice in the same equation;
- **(A2)** any two distinct equations share at most one variable;
- **(A3)** in every product equation $c = a b$, the left factor $a$ occurs only in this equation and as the left-hand side of a copy equation $a = z$.

Build the $3m \times 3m$ matrix $L(\theta, \xi) = A_0(\theta) \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x$ whose $\ell$-th diagonal $3 \times 3$ block $B^\ell$ is:
- for $c = a + b$: $\begin{pmatrix} 1 & 0 & a \\ 0 & 1 & b \\ 1 & 1 & c \end{pmatrix}$ (noncommutative Schur complement $c - a - b$);
- for $c = a b$: $\begin{pmatrix} 1 & 0 & c \\ 0 & 1 & b \\ -1 & a & 0 \end{pmatrix}$ (noncommutative Schur complement $0 - (-1 \cdot c + a \cdot b) = c - a b$);
- for $c = a$ (resp. $c = \kappa$): the sum block with $b := 0$ (resp. $b := 0, a := \kappa$).

As in Part 1 §1.2, for each variable $u$ with occurrence row/column lists $(r_1, \dots, r_d)$ and $(c_1, \dots, c_d)$, introduce copy variables $u_j$ and place $u - u_j$ at $(r_j, c_k)$ for all $j \neq k$. Permuting all non-third block indices to the top-left $2m \times 2m$ corner yields
$$L(\theta, \xi) \sim \begin{pmatrix} I_{2m} & B(\theta, \xi) \\ C(\theta, \xi) & D(\theta, \xi) \end{pmatrix}.$$
By invertible elementary block operations over **every** unital ring $\mathcal{A}$,
$$\begin{pmatrix} I_{2m} & 0 \\ -C & I_m \end{pmatrix} \begin{pmatrix} I_{2m} & B \\ C & D \end{pmatrix} \begin{pmatrix} I_{2m} & -B \\ 0 & I_m \end{pmatrix} = \begin{pmatrix} I_{2m} & 0 \\ 0 & S(\theta, \xi) \end{pmatrix}, \qquad S(\theta, \xi) := D - C B \in M_m(\mathcal{A}).$$

We claim that over any stably finite ring $\mathcal{A}$, $\operatorname{rank}_{\mathcal{A}}\!\begin{pmatrix} I_{2m} & 0 \\ 0 & S \end{pmatrix} \le 2m \iff S = 0$.
- ($\Leftarrow$) Immediate, since $\begin{pmatrix} I_{2m} & 0 \\ 0 & 0 \end{pmatrix} = \begin{pmatrix} I_{2m} \\ 0 \end{pmatrix} \begin{pmatrix} I_{2m} & 0 \end{pmatrix}$ has inner rank $\le 2m$.
- ($\Rightarrow$) Suppose $\begin{pmatrix} I_{2m} & 0 \\ 0 & S \end{pmatrix} = \begin{pmatrix} U_1 \\ U_2 \end{pmatrix} \begin{pmatrix} V_1 & V_2 \end{pmatrix}$ with $U_1, V_1 \in M_{2m}(\mathcal{A})$. Then $U_1 V_1 = I_{2m}$. By stable finiteness of $\mathcal{A}$, $V_1 U_1 = I_{2m}$, so $U_1$ is invertible with $U_1^{-1} = V_1$. From $U_1 V_2 = 0$ we get $V_2 = V_1 U_1 V_2 = 0$, hence $S = U_2 V_2 = 0$.

Now verify the equivalence:
- If $\sigma$ solves $\mathcal{S}_\theta$ in $\mathcal{A}$, setting $\xi(u) = \xi(u_j) = \sigma(u)$ zeroes all off-block entries, so $S(\theta, \xi)$ is diagonal with $(\ell, \ell)$-entry equal to the Schur complement of $B^\ell$, which vanishes for every $\ell$. Hence $S(\theta, \xi) = 0$ and $\operatorname{rank}_{\mathcal{A}} L(\theta, \xi) = 2m$.
- Conversely, if $\operatorname{rank}_{\mathcal{A}} L(\theta, \xi) \le 2m$, then $S(\theta, \xi) = 0$. For each $\ell \in [m]$, the $(\ell, \ell)$-entry of $S = D - C B$ is
  $$D_{\ell\ell} - \sum_{i=1}^m \bigl(C_{\ell, 2i-1} B_{2i-1, \ell} + C_{\ell, 2i} B_{2i, \ell}\bigr).$$
  For $i = \ell$, this equals the exact noncommutative Schur complement of block $B^\ell$. For $i \neq \ell$, $B_{2i-1, \ell} = 0$ identically because first block-columns carry no variables; and $C_{\ell, 2i} B_{2i, \ell} = 0$ because if both were nonzero, block $i$ would be a product block whose variables $a$ and $b$ both occur in equation $\ell$, contradicting (A2). Hence every diagonal entry of $S(\theta, \xi)$ is identically the $\ell$-th equation of $\mathcal{S}_\theta$, so $S(\theta, \xi) = 0$ forces the restriction of $\xi$ to solve $\mathcal{S}_\theta$ in $\mathcal{A}$. $\blacksquare$

---

### 2.2 Varying-Format $\mathrm{RE}$-Completeness Without $*$-Adjoints

A priori, Theorem 2.1 encodes *star-free* noncommutative polynomial systems, whereas quantum constraint systems (Slofstra 2019) ask for *unitary* representations $\pi : \Gamma(\mathcal{F}) \to U(k)$ of a solution group with $\pi(J) = -I_k$. The following lemma shows that for central involutions, unitarity is redundant over $\bigcup_{k \ge 1} M_k(\mathbb{C})$.

#### Lemma 2.2 (Unitary = General-Linear = Finite-Quotient Equivalence for Central Involutions) — **PROVED**
*Let $G$ be any finitely generated group with a central involution $J \in Z(G)$ ($J^2 = 1$). Then the following three statements are equivalent:*
1. *There exist $k \ge 1$ and a general linear representation $\pi : G \to \mathrm{GL}_k(\mathbb{C})$ with $\pi(J) = -I_k$.*
2. *There exist $k \ge 1$ and a unitary representation $\pi : G \to U(k)$ with $\pi(J) = -I_k$.*
3. *There exist a finite group $Q$ and a homomorphism $\phi : G \to Q$ with $\phi(J) \neq 1$.*

*Proof.*
$(2) \implies (1)$ is immediate. For $(1) \implies (3)$, $\pi(G)$ is a finitely generated subgroup of $\mathrm{GL}_k(\mathbb{C})$, hence residually finite by Mal'cev's theorem (1940); since $\pi(J) = -I_k \neq I_k$, there is a homomorphism $\psi : \pi(G) \to Q$ to a finite group $Q$ with $\psi(\pi(J)) \neq 1$, and $\phi := \psi \circ \pi$ suffices. For $(3) \implies (2)$, let $\rho_{\mathrm{reg}} : Q \hookrightarrow U(|Q|)$ be the left regular representation. Then $\rho_{\mathrm{reg}}(\phi(J))$ is a central unitary involution $\neq I_{|Q|}$, so its $(-1)$-eigenspace $V_- \subseteq \mathbb{C}^{|Q|}$ is nonzero and $G$-invariant; restricting $\rho_{\mathrm{reg}} \circ \phi$ to $V_-$ yields a unitary representation $\pi : G \to U(\dim V_-)$ with $\pi(J) = -I_{\dim V_-}$. $\blacksquare$

#### Theorem 2.3 (Varying-Format $\mathrm{RE}$-Completeness of Star-Free Noncommutative Minrank) — **PROVED MODULO** Slofstra 2019
*Given a tuple of integer matrices $(A_0, A_1, \dots, A_n) \in M_D(\mathbb{Z})^{n+1}$ and a threshold $r \in \mathbb{N}$, deciding whether*
$$\exists\, k \ge 1,\; \exists\, \xi_1, \dots, \xi_n \in M_k(\mathbb{C}),\; \operatorname{rank}_{M_k(\mathbb{C})}\!\left(A_0 \otimes I_k + \sum_{x=1}^n A_x \otimes \xi_x\right) \le r$$
*is **$\mathrm{RE}$-complete** (unconditionally on Bhargava–Burungale).*

*Proof.*
Membership in $\mathrm{RE}$ holds because for each fixed $k \ge 1$, $\operatorname{rank}_{\mathbb{C}}(L(\xi)) \le r k$ is an existential sentence over $\mathbb{C}$ (decidable by quantifier elimination in $\mathrm{ACF}_0$). For $\mathrm{RE}$-hardness, given any binary linear constraint system $\mathcal{F}$ with solution group $\Gamma(\mathcal{F}) = \langle x_1, \dots, x_s, J \mid x_i^2 = 1,\, J^2 = 1,\, [J, x_i] = 1,\, [x_i, x_j] = 1\;(i, j \in e),\, \prod_{i \in e} x_i = J^{b_e} \rangle$, write the star-free polynomial system $\mathcal{P}_{\mathcal{F}}$ consisting of the group relations together with $J + 1 = 0$. By Lemma 2.2, $\mathcal{P}_{\mathcal{F}}$ has a solution in $M_k(\mathbb{C})$ for some $k \ge 1$ if and only if $\Gamma(\mathcal{F})$ admits a finite-dimensional unitary representation with $\pi(J) = -I_k$, i.e., $\mathcal{F}$ has a finite-dimensional quantum satisfying assignment—which is $\mathrm{RE}$-complete by Slofstra (2019) (and JNVWY 2020). Applying Theorem 2.1 completes the reduction. $\blacksquare$

---

### 2.3 The Trace-Idempotent Rationality Gadget and Fixed-Format $\Sigma_1^0$-Completeness over $\bigcup_{k \ge 1} M_k(\mathbb{C})$

We now prove the noncommutative analogue of Part 1 Theorem 1.3: even in **FIXED FORMAT** (constant matrix dimension $D = 3m$ and constant variable count $n$, independent of both the input parameter $\theta$ and the matrix size $k$), noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ captures **every $\emptyset$-$\exists$-definable subset of $\mathbb{Q}^p$**—jumping from constructible ($\mathrm{PSPACE}$) at $k = 1$ to $\Sigma_1^0$-complete over $\bigcup_{k \ge 1} M_k(\mathbb{C})$!

#### Theorem 2.4 (Fixed-Format Noncommutative Minrank Dictionary over $\bigcup_{k \ge 1} M_k(\mathbb{C})$)
1. *(Exact Capture of Rational Existential Definability — **PROVED**)* *For every finite integer polynomial system $P_1(\theta, q_1, \dots, q_s) = \dots = P_t(\theta, q_1, \dots, q_s) = 0$ over $\mathbb{Z}$, there exist fixed dimensions $(3m, 3m, n+1)$ and a single affine integer matrix pencil $L(\theta; \xi) = A_0(\theta) \otimes I_k + \sum_{x=1}^n A_x \otimes \xi_x$ such that for **every** $\theta \in \mathbb{Q}^p$:*
   $$\Bigl(\exists\, k \ge 1,\; \exists\, \xi \in M_k(\mathbb{C})^n,\; \operatorname{rank}_{M_k(\mathbb{C})} L(\theta; \xi) \le 2m\Bigr) \iff \Bigl(\exists\, q \in \mathbb{Q}^s,\; P_1(\theta, q) = \dots = P_t(\theta, q) = 0\Bigr).$$
2. *(Fixed-Format $\Sigma_1^0$-Completeness on One Affine Line — **PROVED MODULO** Bhargava–Burungale 2026 & MRDP)* *For every $\Sigma_1^0$ set $D \subseteq \mathbb{Z}$, there exist a **fixed** format $3m \times 3m \times (n+2)$ and fixed integer matrices $A_0, A_{\mathrm{in}}, A_1, \dots, A_n \in M_{3m}(\mathbb{Z})$ such that for all $c \in \mathbb{Z}$:*
   $$\exists\, k \ge 1,\; \exists\, \xi \in M_k(\mathbb{C})^n,\; \operatorname{rank}_{M_k(\mathbb{C})}\!\left((A_0 + c A_{\mathrm{in}}) \otimes I_k + \sum_{x=1}^n A_x \otimes \xi_x\right) \le 2m \iff c \in D.$$
   *In particular, **fixed-format** noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ is **$\Sigma_1^0$-complete (UNDECIDABLE)**.*

*Proof.*
(1) Construct the fixed finite star-free noncommutative polynomial system $\mathcal{S}_{\mathrm{nc}}(\theta)$ in the $11s$ matrix variables $\mathcal{C} := \{q_i, r_{i,1}, r_{i,2}, r_{i,3}, z_i : i \in [s]\}$ and $\{A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha} : i \in [s],\, \alpha \in \{1, 2, 3\}\}$:
1. $P_j(\theta, q_1, \dots, q_s) = 0$ for $j = 1, \dots, t$;
2. $q_i r_{i,3} = r_{i,1} - r_{i,2}$ and $r_{i,3} z_i = z_i r_{i,3} = 1$ for $i \in [s]$;
3. $[X, Y] = 0$ for all $X, Y \in \mathcal{C}$, and $[Y, X] = 0$ for all $X \in \mathcal{C}$ and $Y \in \{A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha}\}$;
4. $E_{i,\alpha}^2 = E_{i,\alpha}$ and $r_{i,\alpha} - E_{i,\alpha} = A_{i,\alpha} B_{i,\alpha} - B_{i,\alpha} A_{i,\alpha}$ for all $i \in [s]$ and $\alpha \in \{1, 2, 3\}$.

We verify that $\mathcal{S}_{\mathrm{nc}}(\theta)$ is solvable in $M_k(\mathbb{C})$ for some $k \ge 1$ if and only if $P(\theta, q) = 0$ has a solution $q \in \mathbb{Q}^s$:

- **($\Leftarrow$)** Suppose $q = (q_1, \dots, q_s) \in \mathbb{Q}^s$ solves $P(\theta, q) = 0$. Write $q_i = (a_i - b_i) / d_i$ with $a_i, b_i, d_i \in \mathbb{Z}_{\ge 0}$, $d_i \ge 1$, and pick an integer $k \ge \max_i \{a_i, b_i, d_i\} \ge 1$. Set $q_i := q_i I_k$, $r_{i,1} := \frac{a_i}{k} I_k$, $r_{i,2} := \frac{b_i}{k} I_k$, $r_{i,3} := \frac{d_i}{k} I_k$, and $z_i := \frac{k}{d_i} I_k$. Then (1)–(3) hold trivially because every element of $\mathcal{C}$ is a scalar matrix. For each $(i, \alpha)$, choose a diagonal idempotent $E_{i,\alpha} \in M_k(\mathbb{C})$ of rank $k \cdot (r_{i,\alpha})_{11} \in \{0, 1, \dots, k\}$. Then $D_{i,\alpha} := r_{i,\alpha} - E_{i,\alpha}$ is a diagonal matrix of trace $0$. Let $F \in U(k)$ be the discrete Fourier transform ($F_{uv} = k^{-1/2} e^{2\pi i uv/k}$). Then $M' := F D_{i,\alpha} F^*$ has all diagonal entries equal to $\frac{1}{k}\mathrm{Tr}(D_{i,\alpha}) = 0$. Setting $A' := \mathrm{diag}(1, 2, \dots, k)$ and $B'_{uv} := M'_{uv}/(u - v)$ for $u \neq v$ (with $B'_{uu} = 0$) gives $[A', B'] = M'$, so $A_{i,\alpha} := F^* A' F$ and $B_{i,\alpha} := F^* B' F$ satisfy $[A_{i,\alpha}, B_{i,\alpha}] = D_{i,\alpha} = r_{i,\alpha} - E_{i,\alpha}$.

- **($\Rightarrow$)** Suppose $\mathcal{S}_{\mathrm{nc}}(\theta)$ has a solution in $M_k(\mathbb{C})$ for some $k \ge 1$. Since $\mathcal{C}$ is a finite commuting family of $k \times k$ complex matrices, $\mathbb{C}^k$ decomposes into a direct sum of nonzero simultaneous generalized eigenspaces of $\mathcal{C}$. Choose one nonzero simultaneous generalized eigenspace $V \subseteq \mathbb{C}^k$ of dimension $m_0 := \dim_{\mathbb{C}} V \ge 1$, with associated joint eigenvalue tuple $(\lambda_i, \rho_{i,\alpha}, \zeta_i) \in \mathbb{C}^{5s}$. Because every $A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha}$ commutes with every matrix in $\mathcal{C}$, the subspace $V$ is **invariant** under all matrices in the solution (if $(X - \mu I)^k v = 0$ and $YX = XY$, then $(X - \mu I)^k (Yv) = 0$). Restricting (4) to $V$ and taking traces on $V$ yields
  $$m_0 \rho_{i,\alpha} - \operatorname{rank}(E_{i,\alpha}|_V) = \mathrm{Tr}_V(r_{i,\alpha}|_V - E_{i,\alpha}|_V) = \mathrm{Tr}_V([A_{i,\alpha}|_V, B_{i,\alpha}|_V]) = 0,$$
  so $\rho_{i,\alpha} = \operatorname{rank}(E_{i,\alpha}|_V) / m_0 \in \mathbb{Q}$ for every $i, \alpha$. Since $\mathcal{C}|_V$ is a commuting family on $V \neq \{0\}$, it admits a nonzero common eigenvector $v \in V$ with eigenvalues $(\lambda_i, \rho_{i,\alpha}, \zeta_i)$. Evaluating (2) and (1) on $v$ yields $\rho_{i,3} \zeta_i = 1$ (so $\rho_{i,3} \neq 0$), $\lambda_i = (\rho_{i,1} - \rho_{i,2})/\rho_{i,3} \in \mathbb{Q}$, and $P_j(\theta, \lambda_1, \dots, \lambda_s) = 0$ for all $j = 1, \dots, t$. Thus $\lambda \in \mathbb{Q}^s$ solves $P(\theta, q) = 0$.

Applying Theorem 2.1 to $\mathcal{S}_{\mathrm{nc}}(\theta)$ proves (1).

(2) By MRDP and Bhargava–Burungale (arXiv:2611.16130, $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$), every $\Sigma_1^0$ set $D \subseteq \mathbb{Z}$ is defined over $\mathbb{Q}$ by an integer system $\exists q \in \mathbb{Q}^s\, P(c, q) = 0$. Applying (1) with $\theta = c$ yields the stated fixed-format affine pencil. $\blacksquare$

---

### 2.4 Noncommutative Wall A and the Complete Commutative-to-Noncommutative Dictionary

Theorem 2.4 reveals a striking noncommutative counterpart to the order-2 / order-3 separation (**Wall A**) of Part 1: on the **exact same** 3-tensor $(A_0, A_1, \dots, A_n) \in M_D(\mathbb{Z})^{n+1}$, maximizing matricial rank is in $\mathrm{P}$ while minimizing matricial rank is undecidable even in fixed format.

#### Theorem 2.5 (Noncommutative Wall A: Maxrank vs. Minrank) — **PROVED MODULO** GGOW 2016 / IQS 2017
*For a $D \times D \times (n+1)$ integer 3-tensor $(A_0, A_1, \dots, A_n)$ defining the linear matrix pencil $L(\xi) = A_0 \otimes I_k + \sum_{x=1}^n A_x \otimes \xi_x$:*
1. *(Maxrank / Noncommutative Edmonds' Problem — in $\mathrm{P}$)* *Deciding whether $\exists k \ge 1, \exists \xi \in M_k(\mathbb{C})^n$ such that $\operatorname{rank}_{M_k(\mathbb{C})} L(\xi) = D$ (invertibility over the free skew field $\mathbb{C}\!\not\!\langle \xi_1, \dots, \xi_n \rangle$) is decidable in **deterministic polynomial time** (Cohn 1971; Garg–Gurvits–Oliveira–Wigderson 2016; Ivanyos–Qiao–Subrahmanyam 2017).*
2. *(Minrank — Undecidable even in Fixed Format)* *Deciding whether $\exists k \ge 1, \exists \xi \in M_k(\mathbb{C})^n$ such that $\operatorname{rank}_{M_k(\mathbb{C})} L(\xi) \le r$ is **$\mathrm{RE}$-complete** in varying format (Theorem 2.3) and **$\Sigma_1^0$-complete** already in **fixed format** on a single affine line $c \in \mathbb{Z}$ (Theorem 2.4).*
3. *(Unconstrained Ordered 3-Tensor Rank over $M_k(\mathbb{C})$ — **OPEN**)* *For the unconstrained ordered triple-product 3-tensor rank $\operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T) := \min\{R : T_{abc} I_k = \sum_{t=1}^R u_{t,a} v_{t,b} w_{t,c}\}$, Ja'Ja''s slice lemma (Part 1, Lemma 1.1) encounters a genuine noncommutativity obstruction: eliminating $\ell k$ scalar rows of the third-mode factor matrix $W \in M_{Rk \times (\ell+1)k}(\mathbb{C})$ does not separate the internal matrix-multiplication index between $u_{t,a}$ and $v_{t,b}$ unless the third-mode scalars commute with $v_{t,b}$. Whether fixed-format $\min_{k \ge 1} \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T(\theta) \otimes I_k) \le r$ is also undecidable remains **OPEN**.*

| Base Algebra / Class | Fixed-Format Minrank / 3-Tensor Rank Charts | Varying-Format Complexity | Maxrank / Linear Invertibility |
| :--- | :--- | :--- | :--- |
| $\mathbb{C}$ ($k = 1$) | Constructible over $\mathbb{Q}$ ($\mathrm{PSPACE}$) | $\mathrm{NP}$-hard (in $\mathrm{PSPACE}$) | $\mathrm{RP}$ (Edmonds / Schwartz–Zippel) |
| $\mathbb{R}$ | Semialgebraic over $\mathbb{Q}$ ($\exists\mathbb{R}$-complete) | $\exists\mathbb{R}$-complete | $\mathrm{RP}$ |
| $\mathbb{Q}$ | $\Sigma_1^0$ sets ($\Sigma_1^0$-complete, mod. Bhargava–Burungale) | $\Sigma_1^0$-complete | $\mathrm{RP}$ |
| $\bigcup_{k \ge 1} M_k(\mathbb{C})$ (star-free) | Captures all $\exists$-definable subsets of $\mathbb{Q}^p$; **$\Sigma_1^0$-complete** (Thm 2.4) | **$\mathrm{RE}$-complete** (Thm 2.3, mod. Slofstra) | **$\mathrm{P}$** (GGOW / IQS) |
| Tracial $C^*$-algebras ($*$-model) | Captures all semialgebraic sets ($\exists\mathbb{R}$-complete via $x = x^*, y^*y$) | **co-$\mathrm{RE}$-hard** (mod. JNVWY / Connes embedding) | **$\mathrm{P}$** (free skew field) |

---

## 3. Complete Resolution of the Cuntz-Algebra $\mathcal{O}_2$ Corner

In the companion paper on unitary 3-tensor quantum isotopy (§1.3, Remark & Corollary 1.4(2)), it was observed that in the Cuntz algebra $\mathcal{O}_2$ (generated by isometries $S_1, S_2$ with $S_1^* S_1 = S_2^* S_2 = 1$ and $S_1 S_1^* + S_2 S_2^* = 1$), the single-row elements $y_1 = \frac{1}{\sqrt{2}} S_1^*$, $y_2 = \frac{1}{\sqrt{2}} S_2^*$ satisfy $y_1 y_2^* = 0$ and $y_1 y_1^* + y_2 y_2^* = 1$ without $y_a y_a^*$ being projections—leaving **OPEN** whether $\mathcal{O}_2$ admits a genuine non-magic-unitary general unitary quantum isotopy of $\langle n \rangle$.

We resolve this completely in two sharp theorems: **(i)** no such counterexample exists for $\mathrm{QAut}_U(\langle n \rangle)$ for **any** $n \ge 1$ and **any** unital $C^*$-algebra $\mathcal{A}$ (the Cuntz single-row obstruction cannot be completed to a global unitary matrix!); **(ii)** by contrast, the non-tracial, non-biunitary **slice Gram-matrix block-diagonalization** (Lemma 1.1(2)) genuinely **fails** in $\mathcal{O}_2$.

### 3.1 Unconditional Rigidity of $\mathrm{QAut}_U(\langle n \rangle)$ in Arbitrary Unital $C^*$-Algebras

#### Theorem 3.1 (Unconditional Rigidity and Automatic Biunitarity of $\mathrm{QAut}_U(\langle n \rangle)$) — **PROVED**
*Let $\mathcal{A}$ be **any** nonzero unital $C^*$-algebra (no trace, no biunitarity assumed; in particular $\mathcal{A} = \mathcal{O}_2$ or $B(\mathcal{H})$), let $n \ge 1$, and let $(U^{(1)}, U^{(2)}, V) \in U_n(\mathcal{A})^3$ satisfy the unitary quantum isotopy equation for $\langle n \rangle$:*
$$\sum_{a=1}^n u^{(1)}_{ia}\, u^{(2)}_{ja}\, v_{ka} = \delta_{ijk}\, 1_{\mathcal{A}} \qquad \forall\, i, j, k \in [n]. \tag{3.1}$$
*Then:*
1. *Every entry $u^{(1)}_{ka}, u^{(2)}_{ka}, v_{ka}$ is a **partial isometry** in $\mathcal{A}$.*
2. *The four $n \times n$ matrices $P = (p_{ka})$, $Q = (q_{ka})$, $R = (r_{ka})$, and $S = (s_{ka})$ defined by*
   $$p_{ka} := u^{(1)}_{ka}(u^{(1)}_{ka})^* = v_{ka}^* v_{ka}, \qquad q_{ka} := (u^{(1)}_{ka})^* u^{(1)}_{ka} = u^{(2)}_{ka}(u^{(2)}_{ka})^*, \qquad r_{ka} := (u^{(2)}_{ka})^* u^{(2)}_{ka}, \qquad s_{ka} := v_{ka} v_{ka}^*$$
   *are **magic unitaries** in $\mathcal{A}$.*
3. *All three matrices $U^{(1)}, U^{(2)}, V$ are **automatically biunitary** ($U^{(1)}, U^{(2)}, V \in U_n^{\mathrm{bi}}(\mathcal{A})$).*

*In particular, the conjectured existence of a non-magic-unitary general unitary quantum isotopy of $\langle 2 \rangle$ (or $\langle n \rangle$) over $\mathcal{O}_2$ is **FALSE**.*

*Proof.*
By Lemma 1.2(1) of the companion paper on unitary 3-tensor quantum isotopy (which uses **only** $U^{(1)*} U^{(1)} = U^{(2)*} U^{(2)} = I_n$, with no trace and no biunitarity), (3.1) implies for all $j, k, a, a' \in [n]$:
$$u^{(2)}_{ja}\, v_{ka} = \delta_{jk}\, (u^{(1)}_{ja})^*, \qquad u^{(1)}_{ka}\, u^{(2)}_{ka'} = \delta_{aa'}\, v_{ka}^*, \tag{3.2}$$
$$u^{(1)}_{ka}(u^{(1)}_{ka'})^* = 0 \;\;(a \neq a'), \qquad v_{ja}^* v_{ka} = 0 \;\;(j \neq k), \qquad u^{(1)}_{ka}(u^{(1)}_{ka})^* = v_{ka}^* v_{ka}. \tag{3.3}$$

*Step 1 ($Q$ is a magic unitary).* Set $q_{ka} := (u^{(1)}_{ka})^* u^{(1)}_{ka} \ge 0$. From $U^{(1)*} U^{(1)} = I_n$, we have $\sum_{k=1}^n q_{ka} = 1_{\mathcal{A}}$ for every $a \in [n]$, whence $0 \le q_{ka} \le 1_{\mathcal{A}}$ and $\|q_{ka}\| \le 1$. By (3.3), for each fixed $k \in [n]$ and $a \neq a'$,
$$q_{ka} q_{ka'} = (u^{(1)}_{ka})^* \bigl(u^{(1)}_{ka}(u^{(1)}_{ka'})^*\bigr) u^{(1)}_{ka'} = 0.$$
Thus $q_{k1}, \dots, q_{kn}$ are pairwise orthogonal self-adjoint elements, hence generate a **commutative** $C^*$-subalgebra $C^*(q_{k1}, \dots, q_{kn}) \subseteq \mathcal{A}$. For every character $\chi$ of this commutative $C^*$-algebra, at most one $\chi(q_{ka})$ is nonzero and $0 \le \chi(q_{ka}) \le 1$, so $\chi\bigl(\sum_{a=1}^n q_{ka}\bigr) \le 1$. By Gelfand duality, $1_{\mathcal{A}} - \sum_{a=1}^n q_{ka} \ge 0$ in $\mathcal{A}$ for every $k \in [n]$.

Now sum these $n$ positive elements over $k = 1, \dots, n$:
$$\sum_{k=1}^n \left(1_{\mathcal{A}} - \sum_{a=1}^n q_{ka}\right) = n \cdot 1_{\mathcal{A}} - \sum_{a=1}^n \left(\sum_{k=1}^n q_{ka}\right) = n \cdot 1_{\mathcal{A}} - n \cdot 1_{\mathcal{A}} = 0.$$
Because every summand is positive in $\mathcal{A}$, every summand vanishes: $\sum_{a=1}^n q_{ka} = 1_{\mathcal{A}}$ for all $k \in [n]$. Multiplying by $q_{ka}$ gives $q_{ka} = q_{ka} \sum_{a'=1}^n q_{ka'} = q_{ka}^2$. Thus each $q_{ka}$ is an orthogonal projection and $Q = (q_{ka})$ is a magic unitary in $\mathcal{A}$.

*Step 2 ($P$, $R$, and $S$ are magic unitaries, and all entries are partial isometries).* Since $q_{ka} = (u^{(1)}_{ka})^* u^{(1)}_{ka}$ is a projection, $u^{(1)}_{ka}$ is a partial isometry in $\mathcal{A}$ (as $(u u^* u - u)^*(u u^* u - u) = q^3 - 2q^2 + q = 0$), so $p_{ka} = u^{(1)}_{ka}(u^{(1)}_{ka})^* = v_{ka}^* v_{ka}$ is also an orthogonal projection. Its row sums equal $\sum_a u^{(1)}_{ka}(u^{(1)}_{ka})^* = 1_{\mathcal{A}}$ (from $U^{(1)} U^{(1)*} = I_n$) and its column sums equal $\sum_k v_{ka}^* v_{ka} = 1_{\mathcal{A}}$ (from $V^* V = I_n$), so $P = (p_{ka})$ is a magic unitary.

For $U^{(2)}$, equation (3.2) and $v_{ka} v_{ka}^* \le \sum_{a'} v_{ka'} v_{ka'}^* = 1_{\mathcal{A}}$ yield
$$q_{ka} = (u^{(1)}_{ka})^* u^{(1)}_{ka} = u^{(2)}_{ka}(v_{ka} v_{ka}^*)(u^{(2)}_{ka})^* \le u^{(2)}_{ka}(u^{(2)}_{ka})^*.$$
Summing over $a \in [n]$ gives $\sum_{a=1}^n \bigl(u^{(2)}_{ka}(u^{(2)}_{ka})^* - q_{ka}\bigr) = 1_{\mathcal{A}} - 1_{\mathcal{A}} = 0$, so $u^{(2)}_{ka}(u^{(2)}_{ka})^* = q_{ka}$ for all $k, a$. Hence $u^{(2)}_{ka}$ is a partial isometry and $r_{ka} := (u^{(2)}_{ka})^* u^{(2)}_{ka}$ is an orthogonal projection. For $a \neq a'$, $r_{ka} r_{ka'} = (u^{(2)}_{ka})^* q_{ka} q_{ka'} u^{(2)}_{ka'} = 0$, so $1_{\mathcal{A}} - \sum_{a=1}^n r_{ka} \ge 0$; summing over $k$ using $\sum_{k=1}^n r_{ka} = 1_{\mathcal{A}}$ (from $U^{(2)*} U^{(2)} = I_n$) yields $\sum_{a=1}^n r_{ka} = 1_{\mathcal{A}}$, so $R = (r_{ka})$ is a magic unitary.

For $V$, since $v_{ka}^* v_{ka} = p_{ka}$ is a projection, $v_{ka}$ is a partial isometry and $s_{ka} := v_{ka} v_{ka}^*$ is a projection satisfying $s_{ja} s_{ka} = v_{ja}(v_{ja}^* v_{ka})v_{ka}^* = 0$ ($j \neq k$) by (3.3). Hence $1_{\mathcal{A}} - \sum_{k=1}^n s_{ka} \ge 0$; summing over $a$ using $\sum_{a=1}^n s_{ka} = 1_{\mathcal{A}}$ (from $V V^* = I_n$) yields $\sum_{k=1}^n s_{ka} = 1_{\mathcal{A}}$, so $S = (s_{ka})$ is a magic unitary.

*Step 3 (Automatic biunitarity).* We verify $\overline{U^{(1)}} \overline{U^{(1)}}^* = I_n$ and $\overline{U^{(1)}}^* \overline{U^{(1)}} = I_n$:
- $(\overline{U^{(1)}} \overline{U^{(1)}}^*)_{kk'} = \sum_{a=1}^n (u^{(1)}_{ka})^* u^{(1)}_{k'a}$. For $k = k'$ this equals $\sum_a q_{ka} = 1_{\mathcal{A}}$; for $k \neq k'$, $(u^{(1)}_{ka})^* u^{(1)}_{k'a} = (u^{(1)}_{ka})^* p_{ka} p_{k'a} u^{(1)}_{k'a} = 0$ because $P$ is a magic unitary.
- $(\overline{U^{(1)}}^* \overline{U^{(1)}})_{aa'} = \sum_{k=1}^n u^{(1)}_{ka}(u^{(1)}_{ka'})^*$. For $a = a'$ this equals $\sum_k p_{ka} = 1_{\mathcal{A}}$; for $a \neq a'$ every term vanishes by (3.3).

Identical calculations using $(Q, R)$ for $U^{(2)}$ and $(S, P)$ for $V$ prove $U^{(1)}, U^{(2)}, V \in U_n^{\mathrm{bi}}(\mathcal{A})$. $\blacksquare$

---

### 3.2 Sharp Separation at Slice Gram-Matrix Block-Diagonalization in $\mathcal{O}_2$

Theorem 3.1 removes the trace/biunitarity hypothesis completely from $\langle n \rangle$-rigidity. Where, then, does the non-tracial, non-biunitary obstruction actually live? We prove that it lives **precisely** in the slice Gram-matrix block-diagonalization lemma (Lemma 1.1(2) of the companion paper on unitary 3-tensor quantum isotopy): in $\mathcal{O}_2$, a non-block-diagonal unitary $U \in U_2(\mathcal{O}_2)$ can preserve a distinct-norm diagonal Gram matrix $\mathrm{diag}(1, 2)$.

#### Theorem 3.2 (Failure of Non-Tracial Gram-Matrix Block-Diagonalization in $\mathcal{O}_2$) — **PROVED**
*Let $S_1, S_2 \in \mathcal{O}_2$ be the canonical Cuntz isometries ($S_1^* S_1 = S_2^* S_2 = 1$, $S_1 S_1^* + S_2 S_2^* = 1$). Define the pairwise orthogonal projections $P_m := S_1^m S_2 S_2^* (S_1^*)^m$ ($m \ge 0$) and the norm-convergent positive operator*
$$D := \sum_{m=0}^\infty 2^{-(m+1)/2}\, P_m \in \mathcal{O}_2.$$
*Then the $2 \times 2$ matrix*
$$U := \begin{pmatrix} a & b \\ c & d \end{pmatrix} := \begin{pmatrix} S_1^* \sqrt{1 - 2 D^2} & D \\ \sqrt{2}\, D & -S_1 \sqrt{1 - D^2} \end{pmatrix} \in M_2(\mathcal{O}_2)$$
*satisfies:*
1. *$U \in U_2(\mathcal{O}_2)$ is **unitary** ($U^* U = U U^* = I_2$), with nonzero off-diagonal entries $b = D \neq 0$, $c = \sqrt{2} D \neq 0$ (hence **not** block-diagonal and **not** biunitary);*
2. *$U$ satisfies the **full** noncommutative slice Gram-matrix identity for $(d_1, d_2) = (1, 2)$:*
   $$\sum_{r=1}^2 d_r\, u_{kr}^* u_{lr} = d_k \delta_{kl}\, 1_{\mathcal{O}_2} \qquad \forall\, k, l \in \{1, 2\}. \tag{3.4}$$

*Proof.*
First note the exact algebraic relations satisfied by $D$ and $S_1$ in $\mathcal{O}_2$:
- $0 \le D^2 = \sum_{m=0}^\infty 2^{-(m+1)} P_m \le \frac{1}{2} 1_{\mathcal{O}_2}$, so both $\sqrt{1 - D^2}$ and $\sqrt{1 - 2 D^2}$ are well-defined positive elements of $\mathcal{O}_2$.
- Since $P_0 = S_2 S_2^* = 1 - S_1 S_1^*$ and $D P_0 = 2^{-1/2} P_0$, we have $(1 - 2 D^2) P_0 = 0$, hence $(1 - 2 D^2) S_1 S_1^* = 1 - 2 D^2$.
- Because $S_1 P_m = P_{m+1} S_1$ for all $m \ge 0$, we have
  $$S_1 D = \sum_{m=0}^\infty 2^{-(m+1)/2} P_{m+1} S_1 = \sqrt{2}\, D S_1, \qquad S_1 D^2 = 2 D^2 S_1, \qquad S_1^* D^2 S_1 = \tfrac{1}{2} D^2,$$
  and taking adjoints gives $D S_1^* = \sqrt{2}\, S_1^* D$. By continuous functional calculus on $[0, \frac{1}{2}]$, $S_1 f(D^2) = f(2 D^2) S_1$ and $S_1^* f(2 D^2) = f(D^2) S_1^*$; in particular,
  $$S_1 \sqrt{1 - D^2} = \sqrt{1 - 2 D^2}\, S_1, \qquad S_1^* \sqrt{1 - 2 D^2} = \sqrt{1 - D^2}\, S_1^*.$$

Now verify $U^* U = I_2$:
- $a^* a + c^* c = \sqrt{1 - 2 D^2}\, S_1 S_1^*\, \sqrt{1 - 2 D^2} + 2 D^2 = (1 - 2 D^2) + 2 D^2 = 1$;
- $b^* b + d^* d = D^2 + \sqrt{1 - D^2}\, S_1^* S_1\, \sqrt{1 - D^2} = D^2 + (1 - D^2) = 1$;
- $a^* b + c^* d = \sqrt{1 - 2 D^2}\, S_1 D - \sqrt{2}\, D S_1 \sqrt{1 - D^2} = \sqrt{1 - 2 D^2} (\sqrt{2} D S_1) - \sqrt{2} D \sqrt{1 - 2 D^2} S_1 = 0$.

Verify $U U^* = I_2$:
- $a a^* + b b^* = S_1^* (1 - 2 D^2) S_1 + D^2 = (1 - D^2) + D^2 = 1$;
- $c c^* + d d^* = 2 D^2 + S_1 (1 - D^2) S_1^* = 2 D^2 + (1 - 2 D^2) S_1 S_1^* = 2 D^2 + (1 - 2 D^2) = 1$;
- $a c^* + b d^* = S_1^* \sqrt{1 - 2 D^2} (\sqrt{2} D) - D \sqrt{1 - D^2}\, S_1^* = \sqrt{1 - D^2} (\sqrt{2} S_1^* D) - D \sqrt{1 - D^2} S_1^* = 0$ (since $\sqrt{2} S_1^* D = D S_1^*$).

Finally, verify the full slice Gram-matrix identity (3.4) for $(d_1, d_2) = (1, 2)$:
- $(k, l) = (1, 1)$: $a^* a + 2 b^* b = (1 - 2 D^2) + 2 D^2 = 1$;
- $(k, l) = (2, 2)$: $c^* c + 2 d^* d = 2 D^2 + 2(1 - D^2) = 2$;
- $(k, l) = (1, 2)$: $a^* c + 2 b^* d = \sqrt{1 - 2 D^2}\, S_1 (\sqrt{2} D) - 2 D S_1 \sqrt{1 - D^2} = \sqrt{1 - 2 D^2}(2 D S_1) - 2 D \sqrt{1 - 2 D^2} S_1 = 0$;
- $(k, l) = (2, 1)$: adjoint of $(1, 2)$, hence $0$. $\blacksquare$

*Open Problem (Non-Tracial, Non-Biunitary General Unitary Quantum Isotopy — **OPEN**).* Because Theorem 3.1 establishes unconditional rigidity of $\mathrm{QAut}_U(\langle n \rangle)$ over every unital $C^*$-algebra while Theorem 3.2 shows that distinct-norm Gram-matrix separation fails over $\mathcal{O}_2$, deciding whether general (non-biunitary) unitary quantum isotopy of 3-tensors over arbitrary (possibly non-tracial) unital $C^*$-algebras is undecidable reduces to designing a slice-separation mechanism (or higher-order tensor invariant) that enforces block-diagonalization of $U^{(3)}$ without relying on a trace or biunitarity.

---

## References (External and Companion)

- A. Atserias, L. Mančinska, D. E. Roberson, R. Šámal, S. Severini, and A. Varvitsiotis (2019), *Quantum and non-signalling graph isomorphisms*, J. Combin. Theory Ser. B **136**, 289–328.
- L. Babai (2016), *Graph isomorphism in quasipolynomial time*, STOC 2016.
- M. Bhargava and A. Burungale (2026), arXiv:2611.16130 (Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$).
- J. Canny (1988), *Some algebraic and geometric computations in PSPACE*, STOC 1988.
- P. M. Cohn (1971), *Free Rings and Their Relations*, Academic Press.
- J. Cuntz (1977), *Simple $C^*$-algebras generated by isometries*, Comm. Math. Phys. **57**, 173–185.
- A. Garg, L. Gurvits, R. Oliveira, and A. Wigderson (2016), *Operator scaling: theory and applications*, FOCS 2016 / Found. Comput. Math. **20** (2020).
- G. Ivanyos, Y. Qiao, and K. V. Subrahmanyam (2017), *Constructive non-commutative rank computation in deterministic polynomial time over fields of characteristic zero*, ITCS 2017 / Comput. Complexity **27** (2018).
- Z. Ji, A. Natarajan, T. Vidick, J. Wright, and H. Yuen (2020), *$\mathrm{MIP}^* = \mathrm{RE}$*, arXiv:2001.04383.
- A. I. Mal'cev (1940), *On isomorphic matrix representations of infinite groups*, Mat. Sb. **8(50)**, 405–422.
- M. Schaefer and D. Štefankovič (2017), *Fixed points, Nash equilibria, and the existential theory of the reals*, Theory Comput. Syst. **60**, 172–193.
- W. Slofstra (2019), *The set of quantum correlations is not closed*, Forum Math. Pi **7**, e1; and *Tsirelson's problem and an embedding theorem for groups arising from non-local games*, J. Amer. Math. Soc. **33** (2020), 1–56.
