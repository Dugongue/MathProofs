# Noncommutative 3-Tensor Rank Collapse, the $\bigcup_k M_k(\mathbb{C})$ vs. $\mathrm{II}_1$-Factor Phase Transition, and Unconditional Non-Tracial Slice Separation

**Status.** Self-contained mathematical paper with complete proofs. Every theorem, proposition, lemma, corollary, and open problem is explicitly labeled **PROVED**, **PROVED MODULO [...]**, **FALSE**, or **OPEN**.

---

## Executive Summary and Results Table

This paper resolves three fundamental structural problems at the intersection of noncommutative algebraic geometry, operator algebras, and quantum tensor rigidity:

1. **Exact Trichotomy and Collapse of Noncommutative 3-Tensor Rank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ and $\mathcal{R}_{\mathrm{vN}}$ (§1).**
   - In the companion paper on the noncommutative geometry–logic dictionary, fixed-format noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ was proved to capture all $\emptyset$-$\exists$-definable subsets of $\mathbb{Q}^p$ ($\Sigma_1^0$-complete on a single integer affine line), while upgrading this to unconstrained ordered triple-product 3-tensor rank over $M_k(\mathbb{C})$ was left open.
   - We resolve **both** intrinsic models of 3-tensor rank over a noncommutative unital $\mathbb{C}$-algebra $\mathcal{A}$ (specifically $\mathcal{A} = M_k(\mathbb{C})$ and $\mathcal{A} = \mathcal{R}_{\mathrm{vN}}$), proving that **both** collapse dramatically—for opposite algebraic reasons:
     - **Model 1 (Central-third-mode / scalar-slice rank $\operatorname{rank}_{\mathcal{A}}^{\mathrm{cent}}(T \otimes 1_{\mathcal{A}})$):** For every stably finite unital $\mathbb{C}$-algebra $\mathcal{A}$ with $Z(\mathcal{A}) = \mathbb{C} \cdot 1_{\mathcal{A}}$ and every Ja'Ja' slice tensor $T = (A_0, A_1, \dots, A_n)$ ($A_1, \dots, A_n$ linearly independent rank-$1$ matrices), Ja'Ja''s slice lemma holds cleanly with scalar coefficients and **collapses identically** to classical complex tensor rank: $\operatorname{rank}_{\mathcal{A}}^{\mathrm{cent}}(T \otimes 1_{\mathcal{A}}) = \operatorname{rank}_{\mathbb{C}}(T) = n + \operatorname{minrank}_{\mathbb{C}}(A_0; A_1, \dots, A_n)$ (decidable in $\mathrm{PSPACE}$; **Theorem 1.1**, **PROVED**).
     - **Model 2 (Unconstrained ordered triple-product rank $\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}})$):** Even more surprisingly, for **every** 3-tensor $T \in \mathbb{C}^{n_1 \times n_2 \times n_3}$, the infimum over $k \ge 1$ (and the value over $\mathcal{R}_{\mathrm{vN}}$) **collapses all the way to the flattening rank** in deterministic polynomial time ($\mathrm{P}$):
       $$\min_{k \ge 1} \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) = \operatorname{rank}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) = \max\bigl(\operatorname{rank}_{\mathbb{C}}(T_{(1)}),\, \operatorname{rank}_{\mathbb{C}}(T_{(3)})\bigr),$$
       achieved explicitly at $k = \max(\operatorname{rank}_{\mathbb{C}}(T_{(1)}), \operatorname{rank}_{\mathbb{C}}(T_{(3)}))$ (**Theorem 1.2**, **PROVED**). In particular, the speculated undecidability of unconstrained ordered 3-tensor rank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ is **FALSE** (it lies in **$\mathrm{P}$**), and Model 2 strictly separates from Model 1 and from $n + \operatorname{minrank}_{M_k(\mathbb{C})}$ already on the $2 \times 2 \times 2$ minimal Jordan-block tensor $T = (I_2, E_{12})$ at $k = 2$, where $\operatorname{rank}_{M_2(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_2) = 2 < 3 = 1 + \operatorname{minrank}_{M_2(\mathbb{C})}(I_2; E_{12}) = \operatorname{rank}_{M_2(\mathbb{C})}^{\mathrm{cent}}(T \otimes I_2)$.
     - **Model 3 (Bipartite-commuting lower bound & slice-anchored rank):** Imposing bipartite commutation $v_{r,b} \in M_m(\mathbb{C}) \otimes I_\ell$, $w_{r,c} \in I_m \otimes M_\ell(\mathbb{C})$ restores the noncommutative minrank lower bound $R \ge n + \operatorname{minrank}_{M_\ell(\mathbb{C})}(A_0; A_1, \dots, A_n)$ (**Proposition 1.3**, **PROVED**), while slice-anchored $\mathcal{A}$-tensor rank equals $n + \operatorname{minrank}_{\mathcal{A}}(A_0; A_1, \dots, A_n)$ and inherits fixed-format $\Sigma_1^0$-completeness (**Proposition 1.4**, **PROVED** / **PROVED MODULO** Bhargava–Burungale 2026 & MRDP).

2. **The $\bigcup_{k \ge 1} M_k(\mathbb{C})$ vs. $\mathrm{II}_1$-Factor Phase Transition in the Noncommutative Geometry–Logic Dictionary (§2).**
   - Evaluating the **exact same** fixed-format self-adjoint Trace-Idempotent Gadget $\mathcal{S}_{\mathrm{nc}}^*(\theta)$ (where $r_{i,\alpha} - E_{i,\alpha} = [A_{i,\alpha}, B_{i,\alpha}]$, $E_{i,\alpha}^2 = E_{i,\alpha}$, and $X^* = X$ for $X \in \mathcal{C}$) over the hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}_{\mathrm{vN}}$ reveals a sharp complexity phase transition:
     - We prove directly (via a self-contained $5$-line irrational-rotation crossed product construction $L^\infty(\mathbb{T}) \rtimes_{\alpha_\rho} \mathbb{Z} \cong \mathcal{R}_{\mathrm{vN}}$, without needing heavy commutator theorems) that every $\rho \in [0, 1]$ is realized as $\rho \cdot 1_{\mathcal{R}_{\mathrm{vN}}} - E = [A, B]$ for a projection $E \in \mathcal{R}_{\mathrm{vN}}$ (**Lemma 2.2**, **PROVED**), while every (not necessarily self-adjoint) idempotent $E^2 = E$ in a finite von Neumann algebra satisfies $\tau(E) = \tau(P) \in [0, 1]$ (**Lemma 2.1**, **PROVED**).
     - Consequently, in $\mathcal{R}_{\mathrm{vN}}$ the discrete trace quantization $\operatorname{tr}_k(E) \in \{0, \frac{1}{k}, \dots, 1\} \subseteq \mathbb{Q}$ **melts completely into the real continuum $[0, 1]$**: the **exact same** fixed-format $*$-minrank chart that captures all $\exists$-definable subsets of $\mathbb{Q}^p$ (**$\Sigma_1^0$-complete**) over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ drops back in complexity over $\mathcal{R}_{\mathrm{vN}}$ to capturing **precisely** all $\exists$-definable subsets of $\mathbb{R}^p$ (all semialgebraic sets, **$\exists\mathbb{R}$-complete**, decidable in $\mathrm{PSPACE}$; **Theorem 2.3**, **PROVED**).
     - For the **star-free** version $\mathcal{S}_{\mathrm{nc}}(\theta)$ over $\mathcal{R}_{\mathrm{vN}}$, we prove Brown-measure localization $\operatorname{supp}(\mu_{r_{i,\alpha}}) \subseteq [0, 1]$ (**Proposition 2.4**, **PROVED MODULO** Haagerup–Schultz 2009) and isolate non-normal spectral containment $\sigma_{\mathcal{R}_{\mathrm{vN}}}(r) \subseteq [0, 1]$ as **OPEN**.
     - Crucially, this fixed-format melting into $\exists\mathbb{R}$ does **not** make the full varying-format theory of $\mathcal{R}_{\mathrm{vN}}$ decidable: via synchronous nonlocal games and $\mathrm{MIP}^* = \mathrm{RE}$, **varying-format** exact $*$-polynomial solvability (and $*$-minrank) over $\mathcal{R}_{\mathrm{vN}}$ remains **UNDECIDABLE** (**Theorem 2.5**, **PROVED MODULO** Ji–Natarajan–Vidick–Wright–Yuen 2020 & Paulsen et al. 2016). We assemble the complete **Noncommutative Phase-Transition Table** (§2.4).

3. **Non-Tracial, Non-Biunitary Slice Separation in $\mathcal{O}_2$ and Unconditional 4-Tensor Rigidity (§3).**
   - In the companion paper, an explicit non-block-diagonal unitary $U \in U_2(\mathcal{O}_2)$ was constructed satisfying the orthogonal slice Gram identity for $(d_1, d_2) = (1, 2)$. We advance this on three fronts:
     - **Self-adjoint unitary 3-tensor slice separation:** For every nonzero unital $C^*$-algebra $\mathcal{A}$ (no trace, no biunitarity—including $\mathcal{O}_2$), every **self-adjoint** unitary $U = U^* \in U_m(\mathcal{A})$ preserving a sufficiently separated block-ordered slice Gram matrix (in particular for $\widetilde{T}(\Gamma)$ on any non-empty, non-complete graph on $n \ge 2$ vertices) is **automatically block-diagonal** (**Theorem 3.1**, **PROVED**).
     - **Rank-1 obstruction inequality and non-liftability of the $\mathcal{O}_2$ Gram counterexample:** Any general (non-self-adjoint) unitary quantum isotopy $(U^{(1)}, U^{(2)}, U^{(3)}) \in U_3(\mathcal{A})^2 \times U_2(\mathcal{A})$ of the prototype 2-slice tensor $T = (E_{11}, E_{22} + E_{33})$ satisfies the non-tracial operator inequality $a a^* + \frac{1}{2} c c^* \le 1_{\mathcal{A}}$, with equality forcing $a$ to be a partial isometry and hence $b = c = 0$. Consequently, the companion paper's explicit $U \in U_2(\mathcal{O}_2)$ **cannot** lift to a unitary quantum isotopy of $T = (E_{11}, E_{22} + E_{33})$ (**Theorem 3.2**, **PROVED**).
     - **Unconditional 4-tensor slice separation and undecidability over arbitrary unital $C^*$-algebras:** Passing to the 4-tensor $\widehat{T}^{(4)}(\Gamma) \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+2} \otimes \mathbb{C}^{n+2}$ forces automatic magic-unitary block-diagonalization of $(U^{(3)}, U^{(4)})$ and **exact bidirectional reflection** $\widehat{T}^{(4)}(\Gamma_1) \cong_{U(\mathcal{A})} \widehat{T}^{(4)}(\Gamma_2) \iff \Gamma_1 \cong_{\mathcal{A}} \Gamma_2$ over **every** nonzero unital $C^*$-algebra $\mathcal{A}$—with **no** trace, **no** biunitarity, and **no** self-adjointness assumed (including $\mathcal{O}_2$ and $B(\mathcal{H})$; **Theorem 3.3**, **PROVED**). Consequently, general non-tracial, non-biunitary 4-tensor unitary quantum isotopy over arbitrary nonzero unital $C^*$-algebras (equivalently over $B(\mathcal{H})$) is **co-$\mathrm{RE}$-hard (UNDECIDABLE)** (**Corollary 3.4**, **PROVED MODULO** Atserias et al. 2019 & Slofstra 2019/2020).

### Summary of Results

| # | Result | Status | Section |
| :--- | :--- | :--- | :--- |
| **Thm 1.1** | Model 1 (central-third-mode) collapse on Ja'Ja' tensors: $\operatorname{rank}_{\mathcal{A}}^{\mathrm{cent}}(T \otimes 1_{\mathcal{A}}) = \operatorname{rank}_{\mathbb{C}}(T)$ (in $\mathrm{PSPACE}$) | **PROVED** | §1.1 |
| **Thm 1.2** | Model 2 (unconstrained ordered triple-product) complete flattening collapse: $\min_{k \ge 1} \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) = \operatorname{rank}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) = \max(\operatorname{rank}_{\mathbb{C}}(T_{(1)}), \operatorname{rank}_{\mathbb{C}}(T_{(3)})) \in \mathrm{P}$; explicit $2 \times 2 \times 2$, $k = 2$ separation; refutes Model 2 undecidability as **FALSE** | **PROVED** | §1.2 |
| **Prop 1.3** | Bipartite-commuting noncommutative minrank lower bound $R \ge n + \operatorname{minrank}_{M_\ell(\mathbb{C})}(A_0; A_1, \dots, A_n)$ | **PROVED** | §1.3 |
| **Prop 1.4** | Slice-anchored $\mathcal{A}$-tensor rank equals $n + \operatorname{minrank}_{\mathcal{A}}(A_0; A_1, \dots, A_n)$ ($\Sigma_1^0$-complete in fixed format over $\bigcup_k M_k(\mathbb{C})$) | **PROVED** / **PROVED MODULO** Bhargava–Burungale 2026 & MRDP | §1.3 |
| **Lem 2.1** | Every (not necessarily self-adjoint) idempotent $E^2 = E$ in a finite von Neumann algebra $(\mathcal{M}, \tau)$ satisfies $\tau(E) \in [0, 1]$ | **PROVED** | §2.1 |
| **Lem 2.2** | Self-contained single-commutator realization $\rho \cdot 1_{\mathcal{R}_{\mathrm{vN}}} - E = [A, B]$ for every $\rho \in [0, 1]$ via irrational-rotation crossed products | **PROVED** | §2.1 |
| **Thm 2.3** | Phase transition on the exact same fixed-format $*$-Trace-Idempotent Gadget: $\exists$-definable subsets of $\mathbb{Q}^p$ ($\Sigma_1^0$-complete) over $\bigcup_k M_k(\mathbb{C})$ vs. $\exists$-definable subsets of $\mathbb{R}^p$ ($\exists\mathbb{R}$-complete, $\mathrm{PSPACE}$) over $\mathcal{R}_{\mathrm{vN}}$ | **PROVED** ($\mathbb{R}$-capture & $\mathbb{Q}$-capture); $\Sigma_1^0$-completeness **PROVED MODULO** Bhargava–Burungale 2026 & MRDP | §2.2 |
| **Prop 2.4** | Star-free Trace-Idempotent Gadget over $\mathcal{R}_{\mathrm{vN}}$: Brown-measure localization $\operatorname{supp}(\mu_{r_{i,\alpha}}) \subseteq [0, 1]$; non-normal spectral containment $\sigma(r) \subseteq [0, 1]$ | **PROVED MODULO** Haagerup–Schultz 2009; non-normal spectrum **OPEN** | §2.2 |
| **Thm 2.5** | Varying-format exact $*$-polynomial solvability and $*$-minrank over $\mathcal{R}_{\mathrm{vN}}$ are **UNDECIDABLE**; star-free varying-format exact solvability over $\mathcal{R}_{\mathrm{vN}}$ | **PROVED MODULO** JNVWY 2020 & Paulsen et al. 2016; star-free **OPEN** | §2.3 |
| **Thm 3.1** | Self-adjoint unitary ($U = U^*$) 3-tensor slice separation in arbitrary unital $C^*$-algebras (including $\mathcal{O}_2$) | **PROVED** | §3.1 |
| **Thm 3.2** | Non-tracial rank-$1$ obstruction inequality $a a^* + \frac{1}{2} c c^* \le 1_{\mathcal{A}}$ and non-liftability of the $\mathcal{O}_2$ Gram counterexample to $T = (E_{11}, E_{22} + E_{33})$ | **PROVED** | §3.2 |
| **Thm 3.3** | Unconditional 4-tensor slice separation and exact bidirectional reflection $\widehat{T}^{(4)}(\Gamma_1) \cong_{U(\mathcal{A})} \widehat{T}^{(4)}(\Gamma_2) \iff \Gamma_1 \cong_{\mathcal{A}} \Gamma_2$ over **every** nonzero unital $C^*$-algebra $\mathcal{A}$ (including $\mathcal{O}_2$, $B(\mathcal{H})$) | **PROVED** | §3.3 |
| **Cor 3.4** | General non-tracial, non-biunitary 4-tensor unitary quantum isotopy over arbitrary unital $C^*$-algebras (equivalently $B(\mathcal{H})$) is **co-$\mathrm{RE}$-hard (UNDECIDABLE)** | **PROVED MODULO** Atserias et al. 2019 & Slofstra 2019/2020 | §3.3 |

---

## 1. Noncommutative 3-Tensor Rank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ and $\mathcal{R}_{\mathrm{vN}}$: Exact Trichotomy and Flattening Collapse

Let $\mathcal{A}$ be a nonzero unital (possibly noncommutative) $\mathbb{C}$-algebra with center $Z(\mathcal{A})$, and let $T = (T_{abc}) \in \mathbb{C}^{n_1 \times n_2 \times n_3}$ be a scalar 3-tensor. Its $\mathcal{A}$-extension is the 3-tensor $T \otimes 1_{\mathcal{A}} \in \mathcal{A}^{n_1 \times n_2 \times n_3}$ with entries $(T \otimes 1_{\mathcal{A}})_{abc} := T_{abc} 1_{\mathcal{A}}$. We denote the mode-$1$ and mode-$3$ flattenings of $T$ by $T_{(1)} \in M_{n_1 \times (n_2 n_3)}(\mathbb{C})$ and $T_{(3)} \in M_{n_3 \times (n_1 n_2)}(\mathbb{C})$, respectively.

Recall that for a matrix $M \in M_{p \times q}(\mathcal{A})$, its **inner rank** (Cohn 1971) is
$$\operatorname{rank}_{\mathcal{A}}(M) := \min\bigl\{r \ge 0 : \exists\, U \in M_{p \times r}(\mathcal{A}),\; V \in M_{r \times q}(\mathcal{A}),\; M = U V\bigr\},$$
and for a linear matrix pencil $(A_0; A_1, \dots, A_n) \in M_D(\mathbb{C})^{n+1}$, its **noncommutative minrank** over $\mathcal{A}$ is
$$\operatorname{minrank}_{\mathcal{A}}(A_0; A_1, \dots, A_n) := \min_{\xi_1, \dots, \xi_n \in \mathcal{A}} \operatorname{rank}_{\mathcal{A}}\!\left(A_0 \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x\right).$$
Recall also that $\mathcal{A}$ is **stably finite** if $XY = I_r \implies YX = I_r$ for all $r \ge 1$ and $X, Y \in M_r(\mathcal{A})$; every $M_k(\mathbb{C})$ and every tracial von Neumann algebra (in particular $\mathcal{R}_{\mathrm{vN}}$) is stably finite. Over any stably finite unital $\mathbb{C}$-algebra $\mathcal{A}$, every scalar matrix $B \in M_{p \times q}(\mathbb{C})$ satisfies $\operatorname{rank}_{\mathcal{A}}(B \otimes 1_{\mathcal{A}}) = \operatorname{rank}_{\mathbb{C}}(B)$: indeed, choosing $P \in \mathrm{GL}_p(\mathbb{C}), Q \in \mathrm{GL}_q(\mathbb{C})$ with $PBQ = I_s \oplus 0$ ($s = \operatorname{rank}_{\mathbb{C}}(B)$), any factorization $I_s \otimes 1_{\mathcal{A}} = U_1 V_1$ with $U_1 \in M_{s \times r}(\mathcal{A}), V_1 \in M_{r \times s}(\mathcal{A})$ and $r < s$ pads with $s - r$ zero columns/rows to $\widetilde{U}_1 \widetilde{V}_1 = I_s$ in $M_s(\mathcal{A})$, contradicting stable finiteness $\widetilde{V}_1 \widetilde{U}_1 = I_s$ (whose bottom-right entry is $0$).

We now compare the two natural intrinsic definitions of 3-tensor rank over $\mathcal{A}$:

- **Model 1 (Central-third-mode / scalar-slice $\mathcal{A}$-tensor rank):**
  $$\operatorname{rank}_{\mathcal{A}}^{\mathrm{cent}}(T \otimes 1_{\mathcal{A}}) := \min\left\{R \ge 0 : \exists\, u_{r,a}, v_{r,b} \in \mathcal{A},\; w_{r,c} \in Z(\mathcal{A}),\; T_{abc} 1_{\mathcal{A}} = \sum_{r=1}^R u_{r,a} v_{r,b} w_{r,c}\right\}.$$
- **Model 2 (Unconstrained ordered triple-product $\mathcal{A}$-tensor rank):**
  $$\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}}) := \min\left\{R \ge 0 : \exists\, u_{r,a}, v_{r,b}, w_{r,c} \in \mathcal{A},\; T_{abc} 1_{\mathcal{A}} = \sum_{r=1}^R u_{r,a} v_{r,b} w_{r,c}\right\}.$$

---

### 1.1 Model 1: Exact Collapse to Classical Complex Rank on Ja'Ja' Tensors

#### Theorem 1.1 (Collapse of Central-Third-Mode Rank on Ja'Ja' Tensors) — **PROVED**
*Let $\mathcal{A}$ be any stably finite unital $\mathbb{C}$-algebra with trivial center $Z(\mathcal{A}) = \mathbb{C} \cdot 1_{\mathcal{A}}$ (in particular $\mathcal{A} = M_k(\mathbb{C})$ for any $k \ge 1$, or any $\mathrm{II}_1$ factor $\mathcal{M}$). Let $T = (A_0, A_1, \dots, A_n) \in \mathbb{C}^{D \times D \times (n+1)}$ be any Ja'Ja' slice tensor, meaning $A_1, \dots, A_n \in M_D(\mathbb{C})$ are $\mathbb{C}$-linearly independent rank-$1$ matrices. Then:*
$$\operatorname{rank}_{\mathcal{A}}^{\mathrm{cent}}(T \otimes 1_{\mathcal{A}}) = n + \operatorname{minrank}_{\mathbb{C}}(A_0; A_1, \dots, A_n) = \operatorname{rank}_{\mathbb{C}}(T).$$
*In particular, Model 1 rank on Ja'Ja' tensors is independent of $k$, fails to capture $\operatorname{minrank}_{M_k(\mathbb{C})}$, and is decidable in $\mathrm{PSPACE}$.*

*Proof.*
Every classical complex rank-$R$ decomposition of $T$ embeds into $\mathcal{A}$ via $\lambda \mapsto \lambda 1_{\mathcal{A}}$, giving $\operatorname{rank}_{\mathcal{A}}^{\mathrm{cent}}(T \otimes 1_{\mathcal{A}}) \le \operatorname{rank}_{\mathbb{C}}(T) = n + \operatorname{minrank}_{\mathbb{C}}(A_0; A_1, \dots, A_n)$ by Ja'Ja''s classical slice lemma (Ja'Ja' 1979).

Conversely, suppose $T \otimes 1_{\mathcal{A}}$ admits a Model 1 decomposition of rank $R$:
$$A_c \otimes 1_{\mathcal{A}} = \sum_{r=1}^R w_{r,c}\, u_r v_r^\top \qquad (c = 0, 1, \dots, n),$$
with $u_r \in M_{D \times 1}(\mathcal{A})$, $v_r^\top \in M_{1 \times D}(\mathcal{A})$, and scalars $w_{r,c} \in \mathbb{C}$ (since $Z(\mathcal{A}) = \mathbb{C} \cdot 1_{\mathcal{A}}$). Because $A_1, \dots, A_n$ are $\mathbb{C}$-linearly independent and $\mathcal{A} \neq 0$, the last $n$ columns $W_{[1..n]} = (w_{r,x})_{r \in [R],\, x \in [n]} \in M_{R \times n}(\mathbb{C})$ are $\mathbb{C}$-linearly independent: any $\alpha \in \mathbb{C}^n$ with $W_{[1..n]} \alpha = 0$ satisfies $(\sum_{x=1}^n \alpha_x A_x) \otimes 1_{\mathcal{A}} = 0$, forcing $\alpha = 0$.

Hence $R \ge n$, and after permuting the index $r \in [R]$, the bottom $n \times n$ submatrix $W_2 = (w_{r,x})_{r=R-n+1..R,\, x \in [n]}$ is invertible in $M_n(\mathbb{C})$. Set $\lambda = (\lambda_1, \dots, \lambda_n)^\top := -(W_2^\top)^{-1} (w_{R-n+1,0}, \dots, w_{R,0})^\top \in \mathbb{C}^n$. Then $w_{r,0} + \sum_{x=1}^n \lambda_x w_{r,x} = 0$ for every $r \in \{R-n+1, \dots, R\}$, so
$$\left(A_0 + \sum_{x=1}^n \lambda_x A_x\right) \otimes 1_{\mathcal{A}} = \sum_{r=1}^{R-n} \left(w_{r,0} + \sum_{x=1}^n \lambda_x w_{r,x}\right) u_r v_r^\top.$$
The right-hand side is a sum of $R - n$ inner-rank-$1$ matrices over $\mathcal{A}$, so its inner rank over $\mathcal{A}$ is at most $R - n$. Since $\mathcal{A}$ is stably finite, the inner rank of the left-hand side equals $\operatorname{rank}_{\mathbb{C}}\bigl(A_0 + \sum_{x=1}^n \lambda_x A_x\bigr)$. Therefore
$$R - n \ge \operatorname{rank}_{\mathbb{C}}\!\left(A_0 + \sum_{x=1}^n \lambda_x A_x\right) \ge \operatorname{minrank}_{\mathbb{C}}(A_0; A_1, \dots, A_n). \qquad \blacksquare$$

---

### 1.2 Model 2: Complete Flattening Collapse into $\mathrm{P}$ and Minimal $2 \times 2 \times 2$ Separation

In Model 2, dropping the centrality restriction on $w_{r,c}$ might appear to restore noncommutative minrank. Instead, noncommutativity between $v_{r,b}$ and $w_{r,c}$ allows the middle factor $v_{r,b}$ to absorb the entire tensor structure inside $M_k(\mathbb{C})$, collapsing the infimum over $k \ge 1$ all the way down to deterministic polynomial time ($\mathrm{P}$).

#### Theorem 1.2 (Complete Flattening Collapse of Unconstrained Ordered 3-Tensor Rank) — **PROVED**
*Let $T \in \mathbb{C}^{n_1 \times n_2 \times n_3}$ be **any** 3-tensor, and set $R^*(T) := \max\bigl(\operatorname{rank}_{\mathbb{C}}(T_{(1)}),\, \operatorname{rank}_{\mathbb{C}}(T_{(3)})\bigr)$.*
1. *(Universal Lower Bound)* *For **every** stably finite unital $\mathbb{C}$-algebra $\mathcal{A}$,*
   $$\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}}) \ge R^*(T).$$
2. *(Exact Collapse over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ and $\mathcal{R}_{\mathrm{vN}}$)* *Whenever $\mathcal{A}$ is a stably finite unital $\mathbb{C}$-algebra containing a unital copy of $M_{R^*(T)}(\mathbb{C})$ (in particular $\mathcal{A} = M_{R^*(T)}(\mathbb{C})$ or $\mathcal{A} = \mathcal{R}_{\mathrm{vN}}$),*
   $$\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}}) = \min_{k \ge 1} \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) = \operatorname{rank}_{\mathcal{R}_{\mathrm{vN}}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{R}_{\mathrm{vN}}}) = R^*(T).$$
3. *(Polynomial-Time Complexity — Refutation of Model 2 Undecidability)* *Deciding whether $\exists\, k \ge 1,\; \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_k) \le R$ is decidable in **deterministic polynomial time ($\mathrm{P}$)**. In particular, the speculation in the companion paper that fixed-format unconstrained ordered 3-tensor rank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ might be undecidable is **FALSE**.*
4. *(Minimal $2 \times 2 \times 2$, $k = 2$ Separation from Model 1 and Minrank)* *For the $2 \times 2 \times 2$ minimal Jordan-block tensor $T = (I_2, E_{12})$ (whose classical rank is $3$ and whose $1 + \operatorname{minrank}_{M_k(\mathbb{C})}(I_2; E_{12}) = 3$ for every $k \ge 1$),*
   $$\operatorname{rank}_{M_2(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_2) = 2 < 3 = 1 + \operatorname{minrank}_{M_2(\mathbb{C})}(I_2; E_{12}) = \operatorname{rank}_{M_2(\mathbb{C})}^{\mathrm{cent}}(T \otimes I_2).$$

*Proof.*
(1) Suppose $T_{abc} 1_{\mathcal{A}} = \sum_{r=1}^R u_{r,a} v_{r,b} w_{r,c}$ in $\mathcal{A}$.
- Viewing the mode-$1$ flattening $T_{(1)} \otimes 1_{\mathcal{A}} \in M_{n_1 \times (n_2 n_3)}(\mathcal{A})$ as the matrix product $U Z$, where $U \in M_{n_1 \times R}(\mathcal{A})$ has $(a, r)$-entry $u_{r,a}$ and $Z \in M_{R \times (n_2 n_3)}(\mathcal{A})$ has $(r, (b,c))$-entry $v_{r,b} w_{r,c}$, yields $R \ge \operatorname{rank}_{\mathcal{A}}(T_{(1)} \otimes 1_{\mathcal{A}}) = \operatorname{rank}_{\mathbb{C}}(T_{(1)})$ by stable finiteness of $\mathcal{A}$.
- Symmetrically, viewing $T_{(3)}^\top \otimes 1_{\mathcal{A}} \in M_{(n_1 n_2) \times n_3}(\mathcal{A})$ as the product $Y W$, where $Y \in M_{(n_1 n_2) \times R}(\mathcal{A})$ has $((a,b), r)$-entry $u_{r,a} v_{r,b}$ and $W \in M_{R \times n_3}(\mathcal{A})$ has $(r, c)$-entry $w_{r,c}$, yields $R \ge \operatorname{rank}_{\mathcal{A}}(T_{(3)}^\top \otimes 1_{\mathcal{A}}) = \operatorname{rank}_{\mathbb{C}}(T_{(3)})$.
Thus $R \ge R^*(T)$.

(2) Let $r_1 := \operatorname{rank}_{\mathbb{C}}(T_{(1)})$, $r_3 := \operatorname{rank}_{\mathbb{C}}(T_{(3)})$, and $k := R^*(T) = \max(r_1, r_3)$. Factoring $T$ through its mode-$1$ and mode-$3$ column spaces gives matrices $P \in \mathbb{C}^{n_1 \times r_1}$, $Q \in \mathbb{C}^{r_3 \times n_3}$, and a core tensor $\widetilde{T} \in \mathbb{C}^{r_1 \times n_2 \times r_3}$ such that
$$T_{abc} = \sum_{\alpha=1}^{r_1} \sum_{\gamma=1}^{r_3} P_{a\alpha}\, \widetilde{T}_{\alpha b \gamma}\, Q_{\gamma c}.$$
Let $\{E_{st}\}_{1 \le s, t \le k}$ be the standard matrix units of $M_k(\mathbb{C})$. For each $r \in \{1, \dots, k\}$, define
$$u_{r,a} := \sum_{\alpha=1}^{r_1} P_{a\alpha} E_{r, \alpha} \in M_k(\mathbb{C}), \qquad v_{r,b} := \sum_{\alpha=1}^{r_1} \sum_{\gamma=1}^{r_3} \widetilde{T}_{\alpha b \gamma} E_{\alpha, \gamma} \in M_k(\mathbb{C}), \qquad w_{r,c} := \sum_{\gamma=1}^{r_3} Q_{\gamma c} E_{\gamma, r} \in M_k(\mathbb{C}).$$
Since $E_{r,\alpha} E_{\alpha', \gamma'} E_{\gamma, r} = \delta_{\alpha \alpha'} \delta_{\gamma \gamma'} E_{r,r}$, we obtain for every $r \in [k]$:
$$u_{r,a} v_{r,b} w_{r,c} = \left(\sum_{\alpha=1}^{r_1} \sum_{\gamma=1}^{r_3} P_{a\alpha} \widetilde{T}_{\alpha b \gamma} Q_{\gamma c}\right) E_{r,r} = T_{abc} E_{r,r}.$$
Summing over $r = 1, \dots, k$ gives $\sum_{r=1}^k u_{r,a} v_{r,b} w_{r,c} = T_{abc} \sum_{r=1}^k E_{r,r} = T_{abc} I_k$. Embedding $M_k(\mathbb{C}) \hookrightarrow \mathcal{A}$ unitally (in particular $M_k(\mathbb{C}) \hookrightarrow \mathcal{R}_{\mathrm{vN}}$) yields $\operatorname{rank}_{\mathcal{A}}^{\mathrm{ord}}(T \otimes 1_{\mathcal{A}}) \le k = R^*(T)$, matching (1).

(3) Immediate from (2), since $\operatorname{rank}_{\mathbb{C}}(T_{(1)})$ and $\operatorname{rank}_{\mathbb{C}}(T_{(3)})$ are computed in deterministic polynomial time by Gaussian elimination.

(4) For $T = (I_2, E_{12}) \in \mathbb{C}^{2 \times 2 \times 2}$, any $\xi \in M_k(\mathbb{C})$ gives $I_2 \otimes I_k + E_{12} \otimes \xi = \begin{pmatrix} I_k & \xi \\ 0 & I_k \end{pmatrix} \in \mathrm{GL}_{2k}(\mathbb{C})$, so $\operatorname{minrank}_{M_k(\mathbb{C})}(I_2; E_{12}) = 2$ for all $k \ge 1$. By Theorem 1.1, $\operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{cent}}(T \otimes I_k) = 1 + 2 = 3$. On the other hand, $R^*(T) = \max(2, 2) = 2$, and the explicit $k = 2$ matrices
$$u_{1,1} = E_{11},\; u_{1,2} = E_{12},\quad v_{1,1} = E_{12},\; v_{1,2} = I_2,\quad w_{1,0} = E_{21},\; w_{1,1} = E_{11},$$
$$u_{2,1} = E_{22},\; u_{2,2} = E_{21},\quad v_{2,1} = E_{21},\; v_{2,2} = I_2,\quad w_{2,0} = E_{12},\; w_{2,1} = E_{22}$$
satisfy $u_{1,a} v_{1,b} w_{1,c} = T_{abc} E_{11}$ and $u_{2,a} v_{2,b} w_{2,c} = T_{abc} E_{22}$ for all $a, b \in \{1, 2\}$, $c \in \{0, 1\}$, whence $\sum_{r=1}^2 u_{r,a} v_{r,b} w_{r,c} = T_{abc} I_2$ and $\operatorname{rank}_{M_2(\mathbb{C})}^{\mathrm{ord}}(T \otimes I_2) = 2$. $\blacksquare$

---

### 1.3 Pinpointing the Obstruction: Bipartite-Commuting Lower Bound and Slice-Anchored Rank

Why did Model 2 collapse below $n + \operatorname{minrank}_{M_k(\mathbb{C})}$? In a Model 2 decomposition $A_c \otimes I_k = \sum_{r=1}^R u_r v_r^\top (I_D \otimes w_{r,c})$, the $Rk \times nk$ matrix $W_{[1..n]}$ still has full column rank $nk$, so there exists $\Xi = (\xi_1, \dots, \xi_n)^\top \in M_k(\mathbb{C})^n$ such that $\widetilde{w}_r := w_{r,0} + \sum_{x=1}^n w_{r,x} \xi_x$ satisfies $\sum_{r=1}^R \operatorname{rank}_{\mathbb{C}}(\widetilde{w}_r) \le (R - n)k$. However, because $\widetilde{w}_r$ sits to the *right* of $v_r^\top$, the matrix $u_r v_r^\top (I_D \otimes \widetilde{w}_r)$ can have $\mathbb{C}$-rank up to $\min(k, D \cdot \operatorname{rank}_{\mathbb{C}}(\widetilde{w}_r))$ rather than $\operatorname{rank}_{\mathbb{C}}(\widetilde{w}_r)$. When $v_{r,b}$ commutes with $\widetilde{w}_r$ in a bipartite factorization, this obstruction vanishes completely:

#### Proposition 1.3 (Bipartite-Commuting Noncommutative Minrank Lower Bound) — **PROVED**
*Let $T = (A_0, A_1, \dots, A_n) \in \mathbb{C}^{D \times D \times (n+1)}$ be a Ja'Ja' slice tensor. Suppose $T \otimes I_m \otimes I_\ell$ admits a rank-$R$ ordered decomposition over $M_m(\mathbb{C}) \otimes M_\ell(\mathbb{C})$ with $u_{r,a} \in M_m(\mathbb{C}) \otimes M_\ell(\mathbb{C})$, $v_{r,b} \in M_m(\mathbb{C}) \otimes I_\ell$, and $w_{r,c} \in I_m \otimes M_\ell(\mathbb{C})$. Then*
$$R \ge n + \operatorname{minrank}_{M_\ell(\mathbb{C})}(A_0; A_1, \dots, A_n).$$

*Proof.*
Write $w_{r,c} = I_m \otimes \widehat{w}_{r,c}$ with $\widehat{w}_{r,c} \in M_\ell(\mathbb{C})$. By linear independence of $A_1, \dots, A_n$, the $R\ell \times n\ell$ matrix $\widehat{W}_{[1..n]} = (\widehat{w}_{r,x})$ has full column rank $n\ell$ over $\mathbb{C}$. Choosing $n\ell$ linearly independent rows of $\widehat{W}_{[1..n]}$ yields $\xi_1, \dots, \xi_n \in M_\ell(\mathbb{C})$ such that $\widetilde{w}_r := \widehat{w}_{r,0} + \sum_{x=1}^n \widehat{w}_{r,x} \xi_x \in M_\ell(\mathbb{C})$ has at most $(R - n)\ell$ nonzero rows in total across $r = 1, \dots, R$, whence $\sum_{r=1}^R \operatorname{rank}_{\mathbb{C}}(\widetilde{w}_r) \le (R - n)\ell$. Because $I_m \otimes \widetilde{w}_r$ commutes with every $v_{r,b} \in M_m(\mathbb{C}) \otimes I_\ell$, we obtain
$$I_m \otimes \left(A_0 \otimes I_\ell + \sum_{x=1}^n A_x \otimes \xi_x\right) = \sum_{r=1}^R u_r \cdot (I_m \otimes \widetilde{w}_r) \cdot v_r^\top.$$
Each summand has $\mathbb{C}$-rank at most $\operatorname{rank}_{\mathbb{C}}(I_m \otimes \widetilde{w}_r) = m \cdot \operatorname{rank}_{\mathbb{C}}(\widetilde{w}_r)$. Summing over $r \in [R]$ gives
$$m \cdot \operatorname{rank}_{\mathbb{C}}\!\left(A_0 \otimes I_\ell + \sum_{x=1}^n A_x \otimes \xi_x\right) \le m \sum_{r=1}^R \operatorname{rank}_{\mathbb{C}}(\widetilde{w}_r) \le m (R - n)\ell.$$
Dividing by $m\ell$ yields $\operatorname{rank}_{M_\ell(\mathbb{C})}\bigl(A_0 \otimes I_\ell + \sum_{x=1}^n A_x \otimes \xi_x\bigr) \le R - n$. $\blacksquare$

Finally, to capture noncommutative minrank *exactly* as a 3-tensor decomposition, one must anchor the $n$ rank-$1$ slice terms to the scalar slice basis. Define the **slice-anchored $\mathcal{A}$-tensor rank** $\operatorname{rank}_{\mathcal{A}}^{\mathrm{anch}}(T \otimes 1_{\mathcal{A}})$ of $T = (A_0, A_1, \dots, A_n)$ ($A_1, \dots, A_n$ linearly independent rank-$1$) as the minimum $R \ge n$ such that $T_{abc} 1_{\mathcal{A}} = \sum_{r=1}^R u_{r,a} v_{r,b} w_{r,c}$ with $w_{r,c} = \delta_{c0} 1_{\mathcal{A}}$ for $r \le R - n$ and $u_{r,a}, v_{r,b} \in Z(\mathcal{A})$ for $r > R - n$.

#### Proposition 1.4 (Exact Equivalence of Slice-Anchored 3-Tensor Rank and Noncommutative Minrank) — **PROVED** (identity) / **PROVED MODULO** Bhargava–Burungale 2026 & MRDP ($\Sigma_1^0$-completeness)
*For every stably finite unital $\mathbb{C}$-algebra $\mathcal{A}$ with $Z(\mathcal{A}) = \mathbb{C} \cdot 1_{\mathcal{A}}$ and every Ja'Ja' slice tensor $T = (A_0, A_1, \dots, A_n)$:*
$$\operatorname{rank}_{\mathcal{A}}^{\mathrm{anch}}(T \otimes 1_{\mathcal{A}}) = n + \operatorname{minrank}_{\mathcal{A}}(A_0; A_1, \dots, A_n).$$
*In particular, fixed-format $\min_{k \ge 1} \operatorname{rank}_{M_k(\mathbb{C})}^{\mathrm{anch}}(T(c) \otimes I_k) \le R$ is $\Sigma_1^0$-complete on a single integer affine line $c \in \mathbb{Z}$.*

*Proof.*
If $\operatorname{rank}_{\mathcal{A}}\bigl(A_0 \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x\bigr) = r$ with $A_x = \alpha_x \beta_x^\top$, setting $(u_t, v_t, w_{t,c}) = (u_t, v_t, \delta_{c0} 1_{\mathcal{A}})$ ($1 \le t \le r$) and $(u_{r+x}, v_{r+x}, w_{r+x,c}) = (\alpha_x 1_{\mathcal{A}}, \beta_x 1_{\mathcal{A}}, -\delta_{c0} \xi_x + \delta_{cx} 1_{\mathcal{A}})$ ($1 \le x \le n$) achieves $R = n + r$. Conversely, in any slice-anchored decomposition of rank $R$, the last $n$ terms span $A_1 \otimes 1_{\mathcal{A}}, \dots, A_n \otimes 1_{\mathcal{A}}$ via scalar rank-$1$ matrices $\alpha_s \beta_s^\top \in M_D(\mathbb{C})$; linear independence of $A_1, \dots, A_n$ forces $\mathrm{span}_{\mathbb{C}}\{\alpha_s \beta_s^\top\} = \mathrm{span}_{\mathbb{C}}\{A_1, \dots, A_n\}$, so changing basis in the last $n$ terms expresses $A_0 \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x = \sum_{r=1}^{R-n} u_r v_r^\top$ for some $\xi_x \in \mathcal{A}$, giving $R - n \ge \operatorname{minrank}_{\mathcal{A}}(A_0; A_1, \dots, A_n)$. Fixed-format $\Sigma_1^0$-completeness over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ then follows directly from Theorem 2.4 of the companion paper. $\blacksquare$

**Summary of the §1 Trichotomy.** Intrinsic noncommutative 3-tensor rank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ splits sharply across three regimes: **Model 1** (central third mode) collapses to $\operatorname{rank}_{\mathbb{C}}(T)$ ($\mathrm{PSPACE}$); **Model 2** (unconstrained ordered triple-product) collapses even further to $\max(\operatorname{rank}_{\mathbb{C}}(T_{(1)}), \operatorname{rank}_{\mathbb{C}}(T_{(3)}))$ ($\mathrm{P}$); and **Noncommutative Wall A** ($\Sigma_1^0$-completeness in fixed format) lives specifically at **noncommutative minrank** (equivalently, slice-anchored 3-tensor rank).

---

## 2. The $\bigcup_{k \ge 1} M_k(\mathbb{C})$ vs. $\mathrm{II}_1$-Factor Phase Transition

In the companion paper (Theorem 2.4), fixed-format noncommutative minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ achieved $\Sigma_1^0$-completeness by **quantizing** real scalars to $\mathbb{Q}$ via the Trace-Idempotent Rationality Gadget: an idempotent $E^2 = E$ in $M_k(\mathbb{C})$ has normalized trace $\operatorname{tr}_k(E) \in \{0, \frac{1}{k}, \dots, 1\} \subseteq \mathbb{Q}$. We now evaluate this **exact same** gadget over the **hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}_{\mathrm{vN}}$** (with unique faithful normal tracial state $\tau : \mathcal{R}_{\mathrm{vN}} \to \mathbb{C}$), where the trace spectrum of projections is the entire real interval $[0, 1]$.

### 2.1 Two Elementary Lemmas for Idempotents and Commutators in $\mathcal{R}_{\mathrm{vN}}$

#### Lemma 2.1 (Trace of Arbitrary Idempotents in Finite von Neumann Algebras) — **PROVED**
*Let $(\mathcal{M}, \tau)$ be any finite von Neumann algebra with faithful normal tracial state $\tau$, and let $E \in \mathcal{M}$ be **any** idempotent ($E^2 = E$, not necessarily self-adjoint). Then $\tau(E) \in [0, 1]$.*

*Proof.*
Let $P \in \mathcal{M}$ be the orthogonal projection onto $\overline{\operatorname{im}(E)}$ (the range projection of $E$, which lies in $\mathcal{M}$). Since $\operatorname{im}(E) \subseteq \operatorname{im}(P)$, we have $P E = E$. Since $E^2 = E$, $E$ acts as the identity on $\operatorname{im}(E)$ and hence by continuity on $\overline{\operatorname{im}(E)} = \operatorname{im}(P)$, giving $E P = P$. By traciality of $\tau$,
$$\tau(E) = \tau(P E) = \tau(E P) = \tau(P) \in [0, 1]. \qquad \blacksquare$$

#### Lemma 2.2 (Explicit Single-Commutator Realization of $\rho \cdot 1_{\mathcal{R}_{\mathrm{vN}}} - E$ in $\mathcal{R}_{\mathrm{vN}}$) — **PROVED**
*For **every** real number $\rho \in [0, 1]$, there exist an orthogonal projection $E \in \mathcal{R}_{\mathrm{vN}}$ with $\tau(E) = \rho$ and bounded operators $A, B \in \mathcal{R}_{\mathrm{vN}}$ such that*
$$\rho \cdot 1_{\mathcal{R}_{\mathrm{vN}}} - E = [A, B] = A B - B A.$$

*Proof.*
- If $\rho \in \{0, 1\}$, take $E := \rho \cdot 1_{\mathcal{R}_{\mathrm{vN}}}$ and $A := B := 0$.
- If $\rho = p/q \in \mathbb{Q} \cap (0, 1)$ ($p, q \in \mathbb{Z}_{\ge 1}$, $p < q$), embed $M_q(\mathbb{C}) \hookrightarrow \mathcal{R}_{\mathrm{vN}}$ unitally (preserving $\tau$), let $E \in M_q(\mathbb{C})$ be a diagonal projection of rank $p$, and conjugate $\rho I_q - E$ by the $q \times q$ discrete Fourier transform $F$ to a zero-diagonal matrix $M' = F(\rho I_q - E)F^*$; setting $A' := \mathrm{diag}(1, \dots, q)$, $B'_{uv} := M'_{uv}/(u - v)$ ($u \neq v$), $B'_{uu} := 0$, and $A := F^* A' F$, $B := F^* B' F$ yields $[A, B] = \rho I_q - E$ (as in Theorem 2.4 of the companion paper).
- If $\rho \in (0, 1) \setminus \mathbb{Q}$ is irrational, let $\alpha_\rho : \mathbb{T} \to \mathbb{T}$ be the measure-preserving rotation $\alpha_\rho(x) := x - \rho \pmod 1$ on $\mathbb{T} = [0, 1)$ with Lebesgue measure $m$. Because $\rho$ is irrational, $\alpha_\rho$ is free and ergodic, and because $\mathbb{Z}$ is amenable, the von Neumann crossed product $\mathcal{N}_\rho := L^\infty(\mathbb{T}, m) \rtimes_{\alpha_\rho} \mathbb{Z}$ is a hyperfinite $\mathrm{II}_1$ factor, hence $*$-isomorphic to $\mathcal{R}_{\mathrm{vN}}$ (Murray–von Neumann). Let $u \in \mathcal{N}_\rho$ be the canonical unitary implementing $\alpha_\rho$, so that $u g u^* = g \circ \alpha_\rho^{-1}$ for all $g \in L^\infty(\mathbb{T}, m)$, where $\alpha_\rho^{-1}(x) = x + \rho \pmod 1$. Define $f \in L^\infty([0, 1), m)$ by $f(x) := x$ ($\|f\|_\infty = 1$) and let $E := \mathbf{1}_{[1-\rho, 1)} \in L^\infty([0, 1), m)$ be the orthogonal projection of trace $\tau(E) = \rho$. Setting $A := u$ and $B := f u^*$ gives
  $$[A, B] = u (f u^*) - (f u^*) u = u f u^* - f = f \circ \alpha_\rho^{-1} - f.$$
  For $x \in [0, 1 - \rho)$, $f(x + \rho \bmod 1) - f(x) = (x + \rho) - x = \rho$; for $x \in [1 - \rho, 1)$, $f(x + \rho \bmod 1) - f(x) = (x + \rho - 1) - x = \rho - 1$. Hence $[A, B] = \rho \cdot 1 - E$ in $\mathcal{N}_\rho \cong \mathcal{R}_{\mathrm{vN}}$. $\blacksquare$

*(Remark.)* Fack–de la Harpe (1980) proved that every trace-zero element in a $\mathrm{II}_1$ factor is a sum of at most $10$ commutators; Lemma 2.2 shows directly and self-containedly that for $\rho \cdot 1 - E$, a **single** commutator suffices in $\mathcal{R}_{\mathrm{vN}}$ for every $\rho \in [0, 1]$.

---

### 2.2 Melting of Rationality Quantization: $\Sigma_1^0$-Complete over $\bigcup_k M_k(\mathbb{C})$ vs. $\exists\mathbb{R}$-Complete over $\mathcal{R}_{\mathrm{vN}}$

Given any finite integer polynomial system $P_1(\theta, q_1, \dots, q_s) = \dots = P_t(\theta, q_1, \dots, q_s) = 0$ over $\mathbb{Z}$, define the **self-adjoint Trace-Idempotent Gadget** $\mathcal{S}_{\mathrm{nc}}^*(\theta)$ in the $11s$ variables $\mathcal{C} := \{q_i, r_{i,1}, r_{i,2}, r_{i,3}, z_i : i \in [s]\}$ and $\{A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha} : i \in [s],\, \alpha \in \{1, 2, 3\}\}$ by:
1. $P_j(\theta, q_1, \dots, q_s) = 0$ for $j = 1, \dots, t$;
2. $q_i r_{i,3} = r_{i,1} - r_{i,2}$ and $r_{i,3} z_i = z_i r_{i,3} = 1$ for $i \in [s]$;
3. $[X, Y] = 0$ for all $X, Y \in \mathcal{C}$, and $[Y, X] = 0$ for all $X \in \mathcal{C}$ and $Y \in \{A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha}\}$;
4. $E_{i,\alpha}^2 = E_{i,\alpha}$ and $r_{i,\alpha} - E_{i,\alpha} = A_{i,\alpha} B_{i,\alpha} - B_{i,\alpha} A_{i,\alpha}$ for all $i \in [s]$, $\alpha \in \{1, 2, 3\}$;
5. $X^* = X$ for all $X \in \mathcal{C}$.

Applying the stably-finite noncommutative pinned minrank compiler (Theorem 2.1 of the companion paper) to $\mathcal{S}_{\mathrm{nc}}^*(\theta)$ (treating $X^*$ as an auxiliary variable with equation $X - X^* = 0$ for $X \in \mathcal{C}$) produces a **single fixed-format** $*$-linear matrix pencil
$$L^*(\theta; \xi) = A_0(\theta) \otimes 1_{\mathcal{A}} + \sum_{x=1}^n A_x \otimes \xi_x + \sum_{x=1}^n B_x \otimes \xi_x^* \in M_{3m}(\mathcal{A})$$
such that over every stably finite $*$-algebra $\mathcal{A}$ and every real parameter $\theta \in \mathbb{R}^p$, $\min_{\xi \in \mathcal{A}^n} \operatorname{rank}_{\mathcal{A}} L^*(\theta; \xi) \le 2m \iff \mathcal{S}_{\mathrm{nc}}^*(\theta)$ is solvable in $\mathcal{A}$.

#### Theorem 2.3 (The $\bigcup_{k \ge 1} M_k(\mathbb{C})$ vs. $\mathcal{R}_{\mathrm{vN}}$ Fixed-Format Phase Transition)
*On the **exact same** fixed-format $*$-minrank pencil $L^*(\theta; \xi)$ compiled from $\mathcal{S}_{\mathrm{nc}}^*(\theta)$:*
1. *(Finite-Dimensional Matrix Union $\bigcup_{k \ge 1} M_k(\mathbb{C})$ — **PROVED** for $\mathbb{Q}$-capture; $\Sigma_1^0$-completeness **PROVED MODULO** Bhargava–Burungale 2026 & MRDP)* *For every $\theta \in \mathbb{Q}^p$,*
   $$\Bigl(\exists\, k \ge 1,\; \exists\, \xi \in M_k(\mathbb{C})^n,\; \operatorname{rank}_{M_k(\mathbb{C})} L^*(\theta; \xi) \le 2m\Bigr) \iff \Bigl(\exists\, q \in \mathbb{Q}^s,\; P_1(\theta, q) = \dots = P_t(\theta, q) = 0\Bigr).$$
   *Hence fixed-format $*$-minrank over $\bigcup_{k \ge 1} M_k(\mathbb{C})$ captures every $\emptyset$-$\exists$-definable subset of $\mathbb{Q}^p$ and is **$\Sigma_1^0$-complete (UNDECIDABLE)** on a single integer affine line.*
2. *(Hyperfinite $\mathrm{II}_1$ Factor $\mathcal{R}_{\mathrm{vN}}$ — **PROVED**)* *For every $\theta \in \mathbb{R}^p$,*
   $$\Bigl(\exists\, \xi \in \mathcal{R}_{\mathrm{vN}}^n,\; \operatorname{rank}_{\mathcal{R}_{\mathrm{vN}}} L^*(\theta; \xi) \le 2m\Bigr) \iff \Bigl(\exists\, x \in \mathbb{R}^s,\; P_1(\theta, x) = \dots = P_t(\theta, x) = 0\Bigr).$$
   *Hence over $\mathcal{R}_{\mathrm{vN}}$, the rationality quantization **melts completely into $\mathbb{R}$**: the exact same fixed-format chart captures **precisely** all $\emptyset$-$\exists$-definable subsets of $\mathbb{R}^p$ (all semialgebraic sets over $\mathbb{Q}$), dropping in complexity from $\Sigma_1^0$-complete to **$\exists\mathbb{R}$-complete** (decidable in $\mathrm{PSPACE}$).*

*Proof.*
(1) In the proof of Theorem 2.4 of the companion paper, every rational solution $q \in \mathbb{Q}^s$ is realized in $M_k(\mathbb{C})$ with every $X \in \mathcal{C}$ equal to a **real scalar matrix** $c I_k$, which automatically satisfies (5) ($X^* = X$). Conversely, any solution of $\mathcal{S}_{\mathrm{nc}}^*(\theta)$ in $M_k(\mathbb{C})$ is a solution of $\mathcal{S}_{\mathrm{nc}}(\theta)$, hence yields a rational solution $q \in \mathbb{Q}^s$.

(2) **($\Leftarrow$)** Suppose $x = (x_1, \dots, x_s) \in \mathbb{R}^s$ solves $P(\theta, x) = 0$. Pick $M \ge \max_i |x_i| + 1$ and set
$$q_i := x_i \cdot 1_{\mathcal{R}_{\mathrm{vN}}}, \qquad r_{i,3} := \frac{1}{M} \cdot 1_{\mathcal{R}_{\mathrm{vN}}}, \qquad z_i := M \cdot 1_{\mathcal{R}_{\mathrm{vN}}},$$
$$r_{i,1} := \frac{\max(x_i, 0)}{M} \cdot 1_{\mathcal{R}_{\mathrm{vN}}}, \qquad r_{i,2} := \frac{\max(-x_i, 0)}{M} \cdot 1_{\mathcal{R}_{\mathrm{vN}}}.$$
Every element of $\mathcal{C}$ is a real scalar multiple of $1_{\mathcal{R}_{\mathrm{vN}}}$, so (1), (2), (3), and (5) hold identically, and each $r_{i,\alpha} = \rho_{i,\alpha} \cdot 1_{\mathcal{R}_{\mathrm{vN}}}$ has $\rho_{i,\alpha} \in [0, 1]$. For each $(i, \alpha)$ independently, Lemma 2.2 supplies a projection $E_{i,\alpha} \in \mathcal{R}_{\mathrm{vN}}$ and $A_{i,\alpha}, B_{i,\alpha} \in \mathcal{R}_{\mathrm{vN}}$ satisfying $r_{i,\alpha} - E_{i,\alpha} = [A_{i,\alpha}, B_{i,\alpha}]$ (since no commutation is required between different $(i, \alpha)$ pairs, and every operator commutes with the scalar family $\mathcal{C}$). Thus $\mathcal{S}_{\mathrm{nc}}^*(\theta)$ is solvable in $\mathcal{R}_{\mathrm{vN}}$.

**($\Rightarrow$)** Suppose $\mathcal{S}_{\mathrm{nc}}^*(\theta)$ has a solution in $\mathcal{R}_{\mathrm{vN}}$. Because $\mathcal{C}$ is a finite commuting family of **self-adjoint** operators in $\mathcal{R}_{\mathrm{vN}}$, the von Neumann subalgebra $\mathcal{W} := W^*(\mathcal{C}) = \mathcal{C}'' \subseteq \mathcal{R}_{\mathrm{vN}}$ is abelian, hence $*$-isomorphic to $L^\infty(\Omega, \nu)$ for a standard probability space $(\Omega, \nu)$ where $\nu$ is the restriction of $\tau$ to $\mathcal{W}$. Moreover, for any $Y \in \{A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha}\}$ and any $X \in \mathcal{C}$, $Y X = X Y$ and $X = X^*$ imply $X Y^* = (Y X)^* = (X Y)^* = Y^* X$, so $Y \in \mathcal{C}' = \mathcal{W}'$. In particular, every $A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha}$ commutes with **every** orthogonal projection $Q \in \mathcal{W}$.

Fix any nonzero projection $Q \in \mathcal{W}$ and any $(i, \alpha)$. Multiplying (4) by $Q$ yields
$$Q r_{i,\alpha} - Q E_{i,\alpha} = [Q A_{i,\alpha} Q, Q B_{i,\alpha} Q], \qquad (Q E_{i,\alpha})^2 = Q E_{i,\alpha}$$
inside the corner finite von Neumann algebra $Q \mathcal{R}_{\mathrm{vN}} Q$ (with normalized trace $\tau_Q(\cdot) = \tau(\cdot)/\tau(Q)$). Applying Lemma 2.1 to the idempotent $Q E_{i,\alpha} \in Q \mathcal{R}_{\mathrm{vN}} Q$ gives
$$\frac{\tau(Q r_{i,\alpha})}{\tau(Q)} = \tau_Q(Q r_{i,\alpha}) = \tau_Q(Q E_{i,\alpha}) \in [0, 1] \implies 0 \le \tau(Q r_{i,\alpha}) \le \tau(Q).$$
Under $\mathcal{W} \cong L^\infty(\Omega, \nu)$, this means $\int_S r_{i,\alpha}(\omega)\, d\nu(\omega) \in [0, \nu(S)]$ for every measurable $S \subseteq \Omega$, whence $r_{i,\alpha}(\omega) \in [0, 1]$ for $\nu$-a.e. $\omega \in \Omega$. Since $q_i, r_{i,\alpha}, z_i \in L^\infty(\Omega, \nu)$ are real-valued functions satisfying (1) and (2) pointwise $\nu$-a.e., choosing any $\omega \in \Omega$ in the full-measure intersection gives $r_{i,3}(\omega) \neq 0$, $q_i(\omega) = (r_{i,1}(\omega) - r_{i,2}(\omega))/r_{i,3}(\omega) \in \mathbb{R}$, and $P_j(\theta, q(\omega)) = 0$ for all $j = 1, \dots, t$. $\blacksquare$

What if we omit condition (5) ($X^* = X$ for $X \in \mathcal{C}$) and evaluate the **star-free** gadget $\mathcal{S}_{\mathrm{nc}}(\theta)$ over $\mathcal{R}_{\mathrm{vN}}$?

#### Proposition 2.4 (Star-Free Trace-Idempotent Gadget over $\mathcal{R}_{\mathrm{vN}}$) — **PROVED MODULO** Haagerup–Schultz 2009 (Brown-measure localization); non-normal spectrum **OPEN**
*For every star-free solution of $\mathcal{S}_{\mathrm{nc}}(\theta)$ in $\mathcal{R}_{\mathrm{vN}}$, the Brown spectral distribution measure $\mu_{r_{i,\alpha}}$ (Brown 1986) of every $r_{i,\alpha}$ is supported in $[0, 1]$. Whether every such (possibly non-normal) $r_{i,\alpha} \in \mathcal{R}_{\mathrm{vN}}$ must also satisfy $\sigma_{\mathcal{R}_{\mathrm{vN}}}(r_{i,\alpha}) \subseteq [0, 1]$ remains **OPEN**.*

*Proof.*
Let $\lambda \in \mathbb{C} \setminus [0, 1]$ and choose $R > 0$ such that the closed disk $\overline{D(\lambda, R)}$ is disjoint from $[0, 1]$. By the Haagerup–Schultz theorem (2009, Thms 1.1 & 8.1), there exists a **hyperinvariant** projection $P = P(r_{i,\alpha} - \lambda 1, R) \in \mathcal{R}_{\mathrm{vN}}$ such that $\tau(P) = \mu_{r_{i,\alpha}}(\overline{D(\lambda, R)})$, $\sigma_{P \mathcal{R}_{\mathrm{vN}} P}(P r_{i,\alpha} P) \subseteq \overline{D(\lambda, R)}$, and $X P = P X P$ for every $X \in \{r_{i,\alpha}\}' \cap \mathcal{R}_{\mathrm{vN}}$. Because $A_{i,\alpha}, B_{i,\alpha}, E_{i,\alpha}$ commute with $r_{i,\alpha}$, the compression $X \mapsto P X P$ is a unital algebra homomorphism on $\{r_{i,\alpha}\}' \cap \mathcal{R}_{\mathrm{vN}}$ into $P \mathcal{R}_{\mathrm{vN}} P$. If $P \neq 0$, then $(P E_{i,\alpha} P)^2 = P E_{i,\alpha} P$ and $P r_{i,\alpha} P - P E_{i,\alpha} P = [P A_{i,\alpha} P, P B_{i,\alpha} P]$, so Lemma 2.1 gives $\tau_P(P r_{i,\alpha} P) = \tau_P(P E_{i,\alpha} P) \in [0, 1]$. On the other hand, by Brown's theorem (1986), $\tau_P(P r_{i,\alpha} P) = \int_{\sigma(P r_{i,\alpha} P)} z\, d\mu_{P r_{i,\alpha} P}(z) \in \overline{D(\lambda, R)}$, contradicting $\overline{D(\lambda, R)} \cap [0, 1] = \emptyset$. Thus $\mu_{r_{i,\alpha}}(\overline{D(\lambda, R)}) = 0$, proving $\operatorname{supp}(\mu_{r_{i,\alpha}}) \subseteq [0, 1]$. $\blacksquare$

*(Remark.)* Note that whenever $r_{i,\alpha}$ is normal (in particular self-adjoint), $\sigma(r_{i,\alpha}) = \operatorname{supp}(\mu_{r_{i,\alpha}}) \subseteq [0, 1]$; if $\sigma_{\mathcal{R}_{\mathrm{vN}}}(r_{i,\alpha}) \subseteq [0, 1]$ held for all non-normal solutions as well, then taking any character $\chi$ of the inverse-closed commutative Banach algebra $\mathcal{C}'' \cap \mathcal{R}_{\mathrm{vN}}$ would immediately extend Theorem 2.3(2) to the star-free gadget $\mathcal{S}_{\mathrm{nc}}(\theta)$.

---

### 2.3 Varying-Format Undecidability in $\mathcal{R}_{\mathrm{vN}}$ via Non-Abelian Projection Systems

Theorem 2.3 shows that the **abelian-trace** Trace-Idempotent Gadget melts from $\Sigma_1^0$-complete to $\exists\mathbb{R}$ when passing from $\bigcup_{k \ge 1} M_k(\mathbb{C})$ to $\mathcal{R}_{\mathrm{vN}}$. Does the **full varying-format** $*$-minrank problem over $\mathcal{R}_{\mathrm{vN}}$ also become decidable? **No**—non-abelian projection relations in $\mathcal{R}_{\mathrm{vN}}$ retain undecidability via $\mathrm{MIP}^* = \mathrm{RE}$.

#### Theorem 2.5 (Varying-Format $*$-Minrank Undecidability over $\mathcal{R}_{\mathrm{vN}}$) — **PROVED MODULO** JNVWY 2020 & Paulsen et al. 2016
*Given a finite tuple of integer matrices $(A_0, A_1, \dots, A_n, B_1, \dots, B_n) \in M_D(\mathbb{Z})^{2n+1}$ and a threshold $r \in \mathbb{N}$, deciding whether there exists $\xi \in \mathcal{R}_{\mathrm{vN}}^n$ such that*
$$\operatorname{rank}_{\mathcal{R}_{\mathrm{vN}}}\!\left(A_0 \otimes 1_{\mathcal{R}_{\mathrm{vN}}} + \sum_{x=1}^n A_x \otimes \xi_x + \sum_{x=1}^n B_x \otimes \xi_x^*\right) \le r$$
*is **UNDECIDABLE** (in fact $\mathrm{RE}$-hard to separate from finite-dimensional satisfiability). Whether the **star-free** varying-format problem ($B_x = 0$) over $\mathcal{R}_{\mathrm{vN}}$ is also undecidable remains **OPEN**.*

*Proof.*
For any synchronous nonlocal game $G = (I, O, \lambda)$ with question set $I$, answer set $O$, and winning predicate $\lambda : I \times I \times O \times O \to \{0, 1\}$, consider the finite $*$-polynomial system $\mathcal{P}^*_G$ in variables $\{p_{x,a} : x \in I,\, a \in O\}$:
$$p_{x,a}^2 = p_{x,a}, \qquad p_{x,a}^* = p_{x,a}, \qquad \sum_{a \in O} p_{x,a} = 1, \qquad p_{x,a} p_{y,b} = 0 \quad (\text{whenever } \lambda(x,y,a,b) = 0).$$
- If $G$ admits a finite-dimensional ($q$-model) synchronous winning strategy, then by Paulsen et al. (2016, Thm 5.5) $\mathcal{P}^*_G$ has a solution in $M_k(\mathbb{C})$ for some $k \ge 1$; embedding $M_k(\mathbb{C}) \hookrightarrow \mathcal{R}_{\mathrm{vN}}$ unitally yields an **exact** solution of $\mathcal{P}^*_G$ in $\mathcal{R}_{\mathrm{vN}}$.
- Conversely, if $\mathcal{P}^*_G$ has an **exact** solution $\{p_{x,a}\} \subseteq \mathcal{R}_{\mathrm{vN}}$, then the correlation $C(a, b \mid x, y) := \tau(p_{x,a} p_{y,b})$ wins $G$ with probability $1$ and lies in the closure $C_{qa} = \overline{C_q}$ (since $\mathcal{R}_{\mathrm{vN}}$ is the weak closure of an increasing union of matrix algebras $M_{2^m}(\mathbb{C})$, hence Connes-embeddable into $\mathcal{R}^\omega$), so $\omega^*(G) = 1$.

By $\mathrm{MIP}^* = \mathrm{RE}$ (Ji–Natarajan–Vidick–Wright–Yuen 2020), it is undecidable (and $\mathrm{RE}$-hard) to separate synchronous games $G$ with a finite-dimensional winning strategy from those with $\omega^*(G) \le 1/2$. Compiling $\mathcal{P}^*_G$ into a $*$-minrank pencil via Theorem 2.1 of the companion paper (which holds over the stably finite algebra $\mathcal{R}_{\mathrm{vN}}$) proves undecidability of varying-format $*$-minrank over $\mathcal{R}_{\mathrm{vN}}$. (For the continuous first-order theory $\mathrm{Th}_\exists(\mathcal{R}_{\mathrm{vN}})$, compare Goldbring–Hart 2021.) $\blacksquare$

---

### 2.4 The Complete Noncommutative Phase-Transition Table

| Base Algebra / Class | Fixed-Format Trace-Idempotent Minrank Chart | Varying-Format Minrank | Unconstrained Ordered 3-Tensor Rank $\inf \operatorname{rank}^{\mathrm{ord}}$ | Maxrank / Linear Invertibility |
| :--- | :--- | :--- | :--- | :--- |
| $\mathbb{C}$ ($k = 1$, star-free) | Constructible over $\mathbb{Q}$ ($\mathrm{PSPACE}$) | $\mathrm{NP}$-hard (in $\mathrm{PSPACE}$) | Classical $\operatorname{rank}_{\mathbb{C}}(T)$ ($\mathrm{NP}$-hard / $\mathrm{PSPACE}$) | $\mathrm{RP}$ (Edmonds / Schwartz–Zippel) |
| $\mathbb{R}$ ($k = 1$, $*$-model) | Semialgebraic over $\mathbb{Q}$ ($\exists\mathbb{R}$-complete) | $\exists\mathbb{R}$-complete | Classical $\operatorname{rank}_{\mathbb{R}}(T)$ ($\exists\mathbb{R}$-complete) | $\mathrm{RP}$ |
| $\mathbb{Q}$ | $\Sigma_1^0$ sets ($\Sigma_1^0$-complete, mod. Bhargava–Burungale) | $\Sigma_1^0$-complete | Classical $\operatorname{rank}_{\mathbb{Q}}(T)$ ($\Sigma_1^0$-complete) | $\mathrm{RP}$ |
| $\bigcup_{k \ge 1} M_k(\mathbb{C})$ (star-free or $*$-model) | **Quantized trace** $\operatorname{tr}_k(E) \in \mathbb{Q} \cap [0,1]$: captures all $\exists$-definable subsets of $\mathbb{Q}^p$; **$\Sigma_1^0$-complete** (Thm 2.3(1)) | **$\mathrm{RE}$-complete** (mod. Slofstra 2019) | **Collapses to $\max(\operatorname{rank}(T_{(1)}), \operatorname{rank}(T_{(3)})) \in \mathrm{P}$** (Thm 1.2) | **$\mathrm{P}$** (GGOW 2016 / IQS 2017) |
| $\mathcal{R}_{\mathrm{vN}}$ (hyperfinite $\mathrm{II}_1$ factor, $*$-model) | **Trace melts to $[0,1]$**: captures all semialgebraic sets ($\exists$-definable in $\mathbb{R}^p$); **$\exists\mathbb{R}$-complete ($\mathrm{PSPACE}$)** (Thm 2.3(2)) | **UNDECIDABLE** via non-abelian projections (Thm 2.5, mod. JNVWY 2020) | **Collapses to $\max(\operatorname{rank}(T_{(1)}), \operatorname{rank}(T_{(3)})) \in \mathrm{P}$** (Thm 1.2) | **$\mathrm{P}$** (free skew field) |
| General tracial $C^*$-algebras ($*$-model) | Captures all semialgebraic sets ($\exists\mathbb{R}$-complete) | **co-$\mathrm{RE}$-hard** (mod. JNVWY 2020) | $\max(\operatorname{rank}(T_{(1)}), \operatorname{rank}(T_{(3)})) \in \mathrm{P}$ (over $\mathcal{R}_{\mathrm{vN}}$) | **$\mathrm{P}$** (free skew field) |

---

## 3. Non-Tracial, Non-Biunitary Slice Separation in $\mathcal{O}_2$ and Unconditional 4-Tensor Rigidity

In the companion paper (Theorem 3.2), an explicit non-block-diagonal unitary $U \in U_2(\mathcal{O}_2)$ was constructed satisfying the orthogonal slice Gram identity $\sum_{r=1}^2 d_r u_{kr}^* u_{lr} = d_k \delta_{kl} 1_{\mathcal{O}_2}$ for $(d_1, d_2) = (1, 2)$, localizing the non-tracial, non-biunitary obstruction to slice block-diagonalization. We now prove three sharp theorems resolving this obstruction across self-adjoint unitaries, rank-$1$ 3-tensor liftability, and 4-tensor quantum isotopy.

---

### 3.1 Self-Adjoint Unitary Slice Separation in Arbitrary Unital $C^*$-Algebras

#### Theorem 3.1 (Automatic Block-Diagonalization of Self-Adjoint Unitaries) — **PROVED**
*Let $\mathcal{A}$ be **any** nonzero unital $C^*$-algebra (no trace, no biunitarity assumed—in particular $\mathcal{A} = \mathcal{O}_2$ or $B(\mathcal{H})$). Let $d = (d_1, \dots, d_m)$ be a weight vector partitioned into $r$ blocks $B_1, \dots, B_r$ of sizes $n_1, \dots, n_r$ with constant weights $0 < \lambda_1 < \lambda_2 < \dots < \lambda_r$ satisfying the separation condition*
$$\lambda_{j+1} > n_j \left(\sum_{t > j} n_t\right) \lambda_j \qquad \forall\, j \in \{1, \dots, r - 1\}. \tag{3.1}$$
*If $U = (u_{kc}) \in U_m(\mathcal{A})$ is a **self-adjoint** unitary ($U = U^*$, i.e., $u_{kc}^* = u_{ck}$) satisfying the forward slice Gram identity $\sum_{c=1}^m d_c u_{kc}^* u_{kc} = d_k 1_{\mathcal{A}}$ for all $k \in [m]$, then $U$ is **block-diagonal** with respect to $B_1 \sqcup \dots \sqcup B_r$.*

*In particular, for $\widetilde{T}(\Gamma)$ on any non-empty, non-complete simple graph $\Gamma$ on $n \ge 2$ vertices (where $n_1 = n, \lambda_1 = 1$; $n_2 = 1, \lambda_2 = 2 n^2 |E(\Gamma)| \ge 2 n^2 > 2n$; $n_3 = 1, \lambda_3 = 2 n^6 |E(\overline{\Gamma})| \ge 2 n^6 > \lambda_2$), every self-adjoint unitary $U^{(3)} \in U_{n+2}(\mathcal{A})$ satisfying the forward slice Gram identity is automatically block-diagonal.*

*Proof.*
We proceed by induction on the number of blocks $r$. For $r = 1$ there is nothing to prove. For $r \ge 2$, sum the two identities
$$\sum_{c=1}^m d_c u_{kc}^* u_{kc} = \lambda_1 1_{\mathcal{A}} \qquad \text{and} \qquad \sum_{c=1}^m u_{kc} u_{kc}^* = 1_{\mathcal{A}}$$
over all $k \in B_1$. Because $U = U^*$ ($u_{kc}^* = u_{ck}$), the $(B_1, B_1)$ sub-sums are identically equal:
$$\sum_{k \in B_1} \sum_{c \in B_1} u_{kc}^* u_{kc} = \sum_{k \in B_1} \sum_{c \in B_1} u_{ck} u_{ck}^* = \sum_{c \in B_1} \sum_{k \in B_1} u_{ck} u_{ck}^*.$$
Subtracting $\lambda_1$ times the second summed identity from the first therefore cancels the $(B_1, B_1)$ block completely and yields
$$\sum_{k \in B_1} \sum_{c \notin B_1} d_c u_{kc}^* u_{kc} = \lambda_1 \sum_{k \in B_1} \sum_{c \notin B_1} u_{kc} u_{kc}^*.$$
Let $M := \max_{k \in B_1,\, c \notin B_1} \|u_{kc}\|^2$. Because every summand on the left-hand side is positive in $\mathcal{A}$ and $d_c \ge \lambda_2$ for all $c \notin B_1$, the left-hand side has operator norm at least $\lambda_2 M$. By the triangle inequality, the right-hand side is a sum of $n_1 \sum_{t > 1} n_t$ positive elements each of norm at most $\lambda_1 M$, so its operator norm is at most $\lambda_1 n_1 \bigl(\sum_{t > 1} n_t\bigr) M$. Hence
$$\lambda_2 M \le \lambda_1 n_1 \left(\sum_{t > 1} n_t\right) M.$$
By (3.1) for $j = 1$, this forces $M = 0$, so $u_{kc} = 0$ for all $k \in B_1, c \notin B_1$, and by self-adjointness $u_{ck} = u_{kc}^* = 0$ as well. Restricting $U$ to the remaining blocks $B_2 \sqcup \dots \sqcup B_r$ gives a smaller self-adjoint unitary satisfying the same hypotheses, completing the induction. $\blacksquare$

---

### 3.2 Rank-1 Obstruction Inequality and Non-Liftability of the $\mathcal{O}_2$ Gram Counterexample

We next test whether the companion paper's explicit non-block-diagonal unitary $U \in U_2(\mathcal{O}_2)$ for $(d_1, d_2) = (1, 2)$ can be lifted to a genuine unitary quantum isotopy $(U^{(1)}, U^{(2)}, U) \in U_3(\mathcal{O}_2)^2 \times U_2(\mathcal{O}_2)$ of the prototype 2-slice tensor $T = (E_{11}, E_{22} + E_{33}) \in \mathbb{C}^{3 \times 3 \times 2}$ (whose slices are orthogonal with squared norms $(1, 2)$ and ranks $(1, 2)$). We prove that **no** such lift exists.

#### Theorem 3.2 (Rank-$1$ Non-Tracial Obstruction Inequality and Non-Liftability in $\mathcal{O}_2$) — **PROVED**
*Let $\mathcal{A}$ be **any** nonzero unital $C^*$-algebra (no trace, no biunitarity assumed), and let $(U^{(1)}, U^{(2)}, U^{(3)}) \in U_3(\mathcal{A}) \times U_3(\mathcal{A}) \times U_2(\mathcal{A})$ be a unitary quantum isotopy of $T = (E_{11}, E_{22} + E_{33})$, with $U^{(3)} = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$. Then:*
1. *The entries $a, c$ satisfy the non-tracial operator inequality*
   $$a a^* + \frac{1}{2} c c^* \le 1_{\mathcal{A}}. \tag{3.2}$$
2. *Whenever equality $a a^* + \frac{1}{2} c c^* = 1_{\mathcal{A}}$ holds, $a$ is necessarily a partial isometry and $b = c = 0$ ($U^{(3)}$ is block-diagonal).*
3. *In particular, the explicit non-block-diagonal unitary $U \in U_2(\mathcal{O}_2)$ of Theorem 3.2 of the companion paper (which satisfies $a a^* = 1 - D^2$ and $c c^* = 2 D^2$, hence $a a^* + \frac{1}{2} c c^* = 1_{\mathcal{O}_2}$ with $D \neq 0$) **cannot** lift to a unitary quantum isotopy of $T = (E_{11}, E_{22} + E_{33})$.*

*Proof.*
Start from the unitary quantum isotopy equation $\sum_{r=1}^2 \sum_{\alpha,\beta=1}^3 (M_r)_{\alpha\beta} u^{(1)}_{i\alpha} u^{(2)}_{j\beta} u^{(3)}_{kr} = (M_k)_{ij} 1_{\mathcal{A}}$ ($M_1 = E_{11}$, $M_2 = E_{22} + E_{33}$). Multiplying on the left by $(u^{(1)}_{i\alpha'})^*$ and summing over $i$ (using $U^{(1)*} U^{(1)} = I_3$), then on the left by $(u^{(2)}_{j\beta'})^*$ and summing over $j$ (using $U^{(2)*} U^{(2)} = I_3$), and taking adjoints gives
$$\sum_{i,j=1}^3 \overline{(M_k)_{ij}}\, u^{(1)}_{i\alpha'} u^{(2)}_{j\beta'} = \sum_{r=1}^2 \overline{(M_r)_{\alpha'\beta'}}\, (u^{(3)}_{kr})^* \qquad \forall\, \alpha', \beta' \in \{1, 2, 3\},\; k \in \{1, 2\}.$$
- For $k = 1$ ($M_1 = E_{11}$), write $p_\alpha := u^{(1)}_{1\alpha}$ and $q_\beta := u^{(2)}_{1\beta}$. Then $p_1 q_1 = a^*$, $p_2 q_2 = p_3 q_3 = b^*$, and $p_\alpha q_\beta = 0$ for $\alpha \neq \beta$. Summing $(p_1 q_\beta)(p_1 q_\beta)^*$ over $\beta \in \{1, 2, 3\}$ using $\sum_\beta q_\beta q_\beta^* = 1_{\mathcal{A}}$ gives $p_1 p_1^* = a^* a$. Moreover, since $p_1^* p_1 \le 1_{\mathcal{A}}$,
  $$a a^* = (p_1 q_1)^*(p_1 q_1) = q_1^* (p_1^* p_1) q_1 \le q_1^* q_1. \tag{3.3}$$
- For $k = 2$ ($M_2 = E_{22} + E_{33}$) at $(\alpha', \beta') = (1, 1)$, we obtain $c^* = u^{(1)}_{21} u^{(2)}_{21} + u^{(1)}_{31} u^{(2)}_{31} = R C$, where $R := \begin{pmatrix} u^{(1)}_{21} & u^{(1)}_{31} \end{pmatrix} \in M_{1 \times 2}(\mathcal{A})$ and $C := \begin{pmatrix} u^{(2)}_{21} \\ u^{(2)}_{31} \end{pmatrix} \in M_{2 \times 1}(\mathcal{A})$. Since $\|R\|^2 = \|R R^*\| = \|u^{(1)}_{21}(u^{(1)}_{21})^* + u^{(1)}_{31}(u^{(1)}_{31})^*\| \le 1 + 1 = 2$, we have $R^* R \le 2 I_2$, whence
  $$c c^* = C^* (R^* R) C \le 2 C^* C = 2\bigl((u^{(2)}_{21})^* u^{(2)}_{21} + (u^{(2)}_{31})^* u^{(2)}_{31}\bigr) = 2(1_{\mathcal{A}} - q_1^* q_1). \tag{3.4}$$

Adding (3.3) and half of (3.4) eliminates $q_1^* q_1$ and proves (3.2). If equality holds in (3.2), then equality must hold in (3.3), so $q_1^*(1_{\mathcal{A}} - p_1^* p_1) q_1 = 0$, whence $(1_{\mathcal{A}} - p_1^* p_1)^{1/2} q_1 = 0$ and $p_1^* p_1 q_1 = q_1$. Multiplying on the left by $p_1$ yields $(p_1 p_1^*)(p_1 q_1) = p_1 q_1$, i.e., $(a^* a) a^* = a^*$, so $a$ is a partial isometry and both $a^* a$ and $a a^*$ are orthogonal projections. From $U^{(3)*} U^{(3)} = I_2$, $c^* c = 1_{\mathcal{A}} - a^* a$ is an orthogonal projection, so $c$ is also a partial isometry and $R := c c^*$ is an orthogonal projection. On the other hand, equality in (3.2) yields $\frac{1}{2} R = 1_{\mathcal{A}} - a a^*$, which is also an orthogonal projection. Hence $\frac{1}{4} R = (\frac{1}{2} R)^2 = \frac{1}{2} R$, forcing $R = 0$, so $c = 0$. Finally, subtracting the forward Gram identity $a^* a + 2 b^* b = 1_{\mathcal{A}}$ from $a^* a + c^* c = 1_{\mathcal{A}}$ gives $2 b^* b = c^* c = 0$, whence $b = 0$. Part (3) follows immediately because the explicit matrix $U \in U_2(\mathcal{O}_2)$ of Theorem 3.2 of the companion paper satisfies $a a^* = 1 - D^2$ and $c c^* = 2 D^2$, hence $a a^* + \frac{1}{2} c c^* = 1_{\mathcal{O}_2}$ with $D \neq 0$. $\blacksquare$

*(Open Problem — **OPEN**.)* Whether there exists a non-block-diagonal unitary $U^{(3)} \in U_2(\mathcal{O}_2)$ satisfying the *strict* inequality $a a^* + \frac{1}{2} c c^* < 1_{\mathcal{O}_2}$ that lifts to a unitary quantum isotopy of $T = (E_{11}, E_{22} + E_{33})$ or $\widetilde{T}(\Gamma)$ over $\mathcal{O}_2$ remains **OPEN**.

---

### 3.3 Unconditional 4-Tensor Non-Tracial, Non-Biunitary Slice Separation and Undecidability

We now show that passing from the 3-tensor $\widetilde{T}(\Gamma)$ to the **4-tensor**
$$\widehat{T}^{(4)}(\Gamma) := \sum_{i=1}^n |i i i i\rangle \;+\; n \sum_{i,j=1}^n (A_\Gamma)_{ij}\, |i j\rangle |n+1, n+1\rangle \;+\; n^3 \sum_{i,j=1}^n (A_{\overline{\Gamma}})_{ij}\, |i j\rangle |n+2, n+2\rangle \in \mathbb{C}^n \otimes \mathbb{C}^n \otimes \mathbb{C}^{n+2} \otimes \mathbb{C}^{n+2}$$
completely eliminates the non-tracial, non-biunitary obstruction in **every** nonzero unital $C^*$-algebra $\mathcal{A}$ (including $\mathcal{O}_2$ and $B(\mathcal{H})$), with **no** trace, **no** biunitarity, and **no** self-adjointness assumed.

For two 4-tensors $T_1, T_2 \in \mathbb{C}^{d_1 \times d_2 \times d_3 \times d_4}$ and a nonzero unital $C^*$-algebra $\mathcal{A}$, write $T_1 \cong_{U(\mathcal{A})} T_2$ if there exist unitaries $U^{(\ell)} \in U_{d_\ell}(\mathcal{A})$ ($\ell = 1, 2, 3, 4$) such that
$$\sum_{a, b, c, d} (T_1)_{abcd}\, u^{(1)}_{ia} u^{(2)}_{jb} u^{(3)}_{kc} u^{(4)}_{ld} = (T_2)_{ijkl}\, 1_{\mathcal{A}} \qquad \forall\, i, j, k, l.$$
Write $\Gamma_1 \cong_{\mathcal{A}} \Gamma_2$ if there exists a magic unitary $Q \in M_n(\mathcal{A})$ ($q_{ij}^2 = q_{ij} = q_{ij}^*$, row and column sums $= 1_{\mathcal{A}}$) with $Q A_{\Gamma_1} = A_{\Gamma_2} Q$.

#### Theorem 3.3 (Unconditional 4-Tensor Slice Separation and Exact Reflection over Arbitrary Unital $C^*$-Algebras) — **PROVED**
*Let $\mathcal{A}$ be **any** nonzero unital $C^*$-algebra (no trace, no biunitarity, no self-adjointness assumed; in particular $\mathcal{A} = \mathcal{O}_2$ or $B(\mathcal{H})$), and let $\Gamma_1, \Gamma_2$ be finite simple graphs on $n \ge 2$ vertices, neither empty nor complete. Then:*
$$\widehat{T}^{(4)}(\Gamma_1) \cong_{U(\mathcal{A})} \widehat{T}^{(4)}(\Gamma_2) \iff \Gamma_1 \cong_{\mathcal{A}} \Gamma_2.$$

*Proof.*
**($\Leftarrow$)** If $Q \in M_n(\mathcal{A})$ is a magic unitary with $Q A_{\Gamma_1} = A_{\Gamma_2} Q$, then $Q A_{\overline{\Gamma}_1} = A_{\overline{\Gamma}_2} Q$ (since $Q J_n = J_n Q$). Setting $U^{(1)} = U^{(2)} = Q$ and $U^{(3)} = U^{(4)} = Q \oplus 1_{\mathcal{A}} \oplus 1_{\mathcal{A}}$ yields a unitary quantum isotopy $\widehat{T}^{(4)}(\Gamma_1) \cong_{U(\mathcal{A})} \widehat{T}^{(4)}(\Gamma_2)$ (using $q_{ia} q_{ja} = \delta_{ij} q_{ia}$ and $q_{ia}^2 = q_{ia}$).

**($\Rightarrow$)** Let $(U^{(1)}, U^{(2)}, U^{(3)}, U^{(4)}) \in U_n(\mathcal{A})^2 \times U_{n+2}(\mathcal{A})^2$ satisfy
$$\sum_{a,b=1}^n \sum_{c=1}^{n+2} (M_c(\Gamma_1))_{ab}\, u^{(1)}_{ia} u^{(2)}_{jb} u^{(3)}_{kc} u^{(4)}_{lc} = \delta_{kl}\, (M_k(\Gamma_2))_{ij}\, 1_{\mathcal{A}} \qquad \forall\, i, j \in [n],\; k, l \in [n+2], \tag{3.5}$$
where $M_1 = E_{11}, \dots, M_n = E_{nn}$, $M_{n+1}(\Gamma_\alpha) = n A_{\Gamma_\alpha}$, $M_{n+2}(\Gamma_\alpha) = n^3 A_{\overline{\Gamma}_\alpha}$, with squared Hilbert–Schmidt norms $d_1(\Gamma_\alpha) = \dots = d_n(\Gamma_\alpha) = 1$, $d_{n+1}(\Gamma_\alpha) = 2 n^2 |E(\Gamma_\alpha)|$, and $d_{n+2}(\Gamma_\alpha) = 2 n^6 |E(\overline{\Gamma}_\alpha)|$. Since $1 \le |E(\Gamma_\alpha)| \le \binom{n}{2} - 1$ and $n \ge 2$, we have
$$1 < 2 n^2 \le d_{n+1}(\Gamma_\alpha) < n^4 < 2 n^6 \le d_{n+2}(\Gamma_\alpha) \qquad (\alpha = 1, 2). \tag{3.6}$$

*Step 1 (Automatic magic-unitary structure of $U^{(3)}$ and $U^{(4)}$).* Multiply (3.5) on the left by its adjoint and sum over $i, j \in [n]$. Using $U^{(1)*} U^{(1)} = U^{(2)*} U^{(2)} = I_n$ and pairwise orthogonality of $\{M_c(\Gamma_1)\}_{c=1}^{n+2}$, we obtain
$$\sum_{c=1}^{n+2} d_c(\Gamma_1)\, (u^{(4)}_{lc})^* (u^{(3)}_{kc})^* u^{(3)}_{kc} u^{(4)}_{lc} = \delta_{kl}\, d_k(\Gamma_2)\, 1_{\mathcal{A}} \qquad \forall\, k, l \in [n+2]. \tag{3.7}$$
For $k \neq l$, the right-hand side is $0$ while every summand on the left-hand side is positive with $d_c(\Gamma_1) > 0$, forcing $u^{(3)}_{kc} u^{(4)}_{lc} = 0$ for all $k \neq l$ and all $c \in [n+2]$. Multiplying by $(u^{(3)}_{kc})^*$ and summing over $k \neq l$ using $U^{(3)*} U^{(3)} = I_{n+2}$ yields
$$\bigl(1_{\mathcal{A}} - (u^{(3)}_{lc})^* u^{(3)}_{lc}\bigr) u^{(4)}_{lc} = 0 \implies (u^{(3)}_{lc})^* u^{(3)}_{lc}\, u^{(4)}_{lc} = u^{(4)}_{lc} \qquad \forall\, l, c \in [n+2]. \tag{3.8}$$
Setting $A_{lc} := (u^{(3)}_{lc})^* u^{(3)}_{lc} \in [0, 1]$ and $B_{lc} := u^{(4)}_{lc} (u^{(4)}_{lc})^* \in [0, 1]$, equation (3.8) gives $A_{lc} B_{lc} = B_{lc}$. Hence $A_{lc}$ and $B_{lc}$ commute ($B_{lc} A_{lc} = (A_{lc} B_{lc})^* = B_{lc}$), and by Gelfand duality on $C^*(A_{lc}, B_{lc})$, $A_{lc} B_{lc} = B_{lc}$ with $0 \le A_{lc}, B_{lc} \le 1$ forces $B_{lc} \le A_{lc}$. Summing the positive differences $A_{lc} - B_{lc} \ge 0$ over all $l, c \in [n+2]$ using $U^{(3)*} U^{(3)} = I_{n+2}$ and $U^{(4)} U^{(4)*} = I_{n+2}$ gives
$$\sum_{l, c=1}^{n+2} (A_{lc} - B_{lc}) = (n+2) 1_{\mathcal{A}} - (n+2) 1_{\mathcal{A}} = 0,$$
so $A_{lc} = B_{lc}$ for all $l, c \in [n+2]$. Then $A_{lc}^2 = A_{lc} B_{lc} = B_{lc} = A_{lc}$, so $p_{lc} := (u^{(3)}_{lc})^* u^{(3)}_{lc} = u^{(4)}_{lc}(u^{(4)}_{lc})^*$ is an orthogonal projection with row sums $\sum_c u^{(4)}_{lc}(u^{(4)}_{lc})^* = 1_{\mathcal{A}}$ and column sums $\sum_l (u^{(3)}_{lc})^* u^{(3)}_{lc} = 1_{\mathcal{A}}$. Thus $P = (p_{lc})$ is a **magic unitary**, every $u^{(3)}_{lc}$ and $u^{(4)}_{lc}$ is a **partial isometry**, and $q_{lc} := (u^{(4)}_{lc})^* u^{(4)}_{lc}$ is an orthogonal projection.

*Step 2 (Unconditional block-diagonalization of $U^{(3)}$ and $U^{(4)}$).* Substituting (3.8) into the diagonal ($k = l$) case of (3.7) yields
$$\sum_{c=1}^{n+2} d_c(\Gamma_1)\, q_{lc} = d_l(\Gamma_2)\, 1_{\mathcal{A}} \qquad \forall\, l \in [n+2]. \tag{3.9}$$
- For every $l \in [n]$, $d_l(\Gamma_2) = 1$, so $d_{n+1}(\Gamma_1) q_{l, n+1} \le 1_{\mathcal{A}}$ and $d_{n+2}(\Gamma_1) q_{l, n+2} \le 1_{\mathcal{A}}$. Since $q_{l, n+1}, q_{l, n+2}$ are projections and $d_{n+2}(\Gamma_1) > d_{n+1}(\Gamma_1) > 1$ by (3.6), we must have $q_{l, n+1} = q_{l, n+2} = 0$, hence $u^{(4)}_{l, n+1} = u^{(4)}_{l, n+2} = 0$, $p_{l, n+1} = p_{l, n+2} = 0$, and $u^{(3)}_{l, n+1} = u^{(3)}_{l, n+2} = 0$ for all $l \in [n]$.
- Since $P$ is a magic unitary, $\sum_{c=1}^n p_{lc} = 1_{\mathcal{A}}$ for all $l \in [n]$, so summing over $l \in [n]$ gives $\sum_{c=1}^n (1_{\mathcal{A}} - p_{n+1, c} - p_{n+2, c}) = n \cdot 1_{\mathcal{A}}$, forcing $p_{n+1, c} = p_{n+2, c} = 0$ (and hence $u^{(3)}_{n+1, c} = u^{(3)}_{n+2, c} = u^{(4)}_{n+1, c} = u^{(4)}_{n+2, c} = 0$) for all $c \in [n]$.
- For $l = n + 1$, (3.9) becomes $d_{n+1}(\Gamma_1) q_{n+1, n+1} + d_{n+2}(\Gamma_1) q_{n+1, n+2} = d_{n+1}(\Gamma_2) 1_{\mathcal{A}}$. By (3.6), $d_{n+2}(\Gamma_1) > d_{n+1}(\Gamma_2)$, so the projection $q_{n+1, n+2}$ must vanish, whence $u^{(4)}_{n+1, n+2} = u^{(3)}_{n+1, n+2} = 0$ and (by magic-unitarity of $P$) $u^{(4)}_{n+2, n+1} = u^{(3)}_{n+2, n+1} = 0$.

Thus $U^{(3)} = V^{(3)} \oplus u^{(3)}_{n+1} \oplus u^{(3)}_{n+2}$ and $U^{(4)} = V^{(4)} \oplus u^{(4)}_{n+1} \oplus u^{(4)}_{n+2}$ are completely block-diagonal, with $V^{(3)}, V^{(4)} \in U_n(\mathcal{A})$ and $u^{(3)}_{n+1}, u^{(4)}_{n+1}, u^{(3)}_{n+2}, u^{(4)}_{n+2} \in U(\mathcal{A})$.

*Step 3 (Extraction of the magic unitary $Q' A_{\Gamma_1} = A_{\Gamma_2} Q'$).* Define $V = (v_{ka}) \in M_n(\mathcal{A})$ by $v_{ka} := u^{(3)}_{ka} u^{(4)}_{ka}$ ($k, a \in [n]$). Since $u^{(4)}_{ka}$ is a partial isometry with initial projection $q_{ka}$ and $q_{ka} q_{la} = (u^{(4)}_{ka})^* p_{ka} p_{la} u^{(4)}_{la} = 0$ ($k \neq l$), we have $u^{(4)}_{ka}(u^{(4)}_{la})^* = 0$ for $k \neq l$, so $(V V^*)_{kl} = \delta_{kl} \sum_{a=1}^n u^{(3)}_{ka} p_{ka} (u^{(3)}_{ka})^* = \delta_{kl} 1_{\mathcal{A}}$. Likewise, $s_{ka} := u^{(3)}_{ka}(u^{(3)}_{ka})^*$ are projections with $\sum_{a=1}^n s_{ka} = 1_{\mathcal{A}}$, so $s_{ka} s_{ka'} = 0$ ($a \neq a'$), giving $(u^{(3)}_{ka})^* u^{(3)}_{ka'} = 0$ ($a \neq a'$) and $(V^* V)_{aa'} = \delta_{aa'} \sum_{k=1}^n q_{ka} = \delta_{aa'} 1_{\mathcal{A}}$. Hence $V \in U_n(\mathcal{A})$, and setting $k = l \in [n]$ in (3.5) yields $\sum_{a=1}^n u^{(1)}_{ia} u^{(2)}_{ja} v_{ka} = \delta_{ijk} 1_{\mathcal{A}}$.

By Theorem 3.1 of the companion paper (unconditional rigidity of $\mathrm{QAut}_U(\langle n \rangle)$ over every unital $C^*$-algebra), every entry $u^{(1)}_{ia}, u^{(2)}_{jb}$ is a partial isometry generating magic unitaries $P' = (p'_{ia})$, $Q' = (q'_{ia})$, $R' = (r'_{jb})$ with
$$p'_{ia} := u^{(1)}_{ia}(u^{(1)}_{ia})^*, \qquad q'_{ia} := (u^{(1)}_{ia})^* u^{(1)}_{ia} = u^{(2)}_{ia}(u^{(2)}_{ia})^*, \qquad r'_{jb} := (u^{(2)}_{jb})^* u^{(2)}_{jb}.$$
Now set $w_{n+1} := u^{(3)}_{n+1} u^{(4)}_{n+1} \in U(\mathcal{A})$ and $w_{n+2} := u^{(3)}_{n+2} u^{(4)}_{n+2} \in U(\mathcal{A})$. Setting $k = l = n + 1$ in (3.5) and multiplying on the right by $w_{n+1}^*$ gives
$$\sum_{a,b=1}^n (A_{\Gamma_1})_{ab}\, u^{(1)}_{ia} u^{(2)}_{jb} = (A_{\Gamma_2})_{ij}\, w_{n+1}^*.$$
Multiplying on the left by $p'_{ia'}$ (using $p'_{ia'} u^{(1)}_{ia} = \delta_{a'a} u^{(1)}_{ia}$) and on the right by $r'_{jb'}$ (using $u^{(2)}_{jb} r'_{jb'} = \delta_{bb'} u^{(2)}_{jb}$) collapses the double sum to the single term
$$(A_{\Gamma_1})_{a'b'}\, u^{(1)}_{ia'} u^{(2)}_{jb'} = (A_{\Gamma_2})_{ij}\, p'_{ia'} w_{n+1}^* r'_{jb'}.$$
Whenever $(a', b') \in E(\Gamma_1)$ and $(i, j) \notin E(\Gamma_2)$, this forces $u^{(1)}_{ia'} u^{(2)}_{jb'} = 0$; multiplying on the left by $(u^{(1)}_{ia'})^*$ and on the right by $(u^{(2)}_{jb'})^*$ gives $q'_{ia'} q'_{jb'} = 0$. The identical calculation at $k = l = n + 2$ shows that whenever $(a', b') \in E(\overline{\Gamma}_1)$ and $(i, j) \notin E(\overline{\Gamma}_2)$, we also have $q'_{ia'} q'_{jb'} = 0$. Together with $q'_{ia'} q'_{ja'} = 0$ ($i \neq j$) and $q'_{ia'} q'_{ib'} = 0$ ($a' \neq b'$), it follows that $(A_{\Gamma_1})_{a'b'} q'_{ia'} q'_{jb'} = (A_{\Gamma_2})_{ij} q'_{ia'} q'_{jb'}$ for all $i, j, a', b' \in [n]$. Summing over $a'$ and $j$ using $\sum_j q'_{jb'} = 1_{\mathcal{A}}$ and $\sum_{a'} q'_{ia'} = 1_{\mathcal{A}}$ yields $Q' A_{\Gamma_1} = A_{\Gamma_2} Q'$. $\blacksquare$

#### Corollary 3.4 (Undecidability of General Non-Tracial, Non-Biunitary 4-Tensor Unitary Quantum Isotopy) — **PROVED MODULO** Atserias et al. 2019 & Slofstra 2019/2020
*Deciding whether two integer 4-tensors $T_1, T_2 \in \mathbb{Z}^{d_1 \times d_2 \times d_3 \times d_4}$ admit a general (non-tracial, non-biunitary) unitary quantum isotopy $T_1 \cong_{U(\mathcal{A})} T_2$ over **some** nonzero unital $C^*$-algebra $\mathcal{A}$ (equivalently over $B(\mathcal{H})$) is **co-$\mathrm{RE}$-hard (UNDECIDABLE)**.*

*Proof.*
For any binary linear constraint system $\mathcal{F}$ with solution group $\Gamma(\mathcal{F})$ and central involution $J$, the polynomial-time graph construction $(\Gamma_1(\mathcal{F}), \Gamma_2(\mathcal{F}))$ of Atserias et al. (2019, Thm 5.13) satisfies $\Gamma_1(\mathcal{F}) \cong_{\mathcal{A}} \Gamma_2(\mathcal{F})$ for some nonzero unital $C^*$-algebra $\mathcal{A}$ if and only if $\Gamma(\mathcal{F})$ admits a nonzero Hilbert-space unitary representation with $\pi(J) = -I$, i.e., $J \neq 1$ in $\Gamma(\mathcal{F})$. Deciding $J \neq 1$ in $\Gamma(\mathcal{F})$ is co-$\mathrm{RE}$-complete by Slofstra (2019; 2020). Composing with Theorem 3.3 yields co-$\mathrm{RE}$-hardness of 4-tensor unitary quantum isotopy over arbitrary unital $C^*$-algebras (and over $B(\mathcal{H})$ via the GNS representation). $\blacksquare$

*(Remark on the single fixed algebra $\mathcal{O}_2$.)* Theorem 3.3 also proves exact reflection $\widehat{T}^{(4)}(\Gamma_1) \cong_{U(\mathcal{O}_2)} \widehat{T}^{(4)}(\Gamma_2) \iff \Gamma_1 \cong_{\mathcal{O}_2} \Gamma_2$ over $\mathcal{O}_2$. Because every finite-dimensional matrix algebra $M_d(\mathbb{C})$ embeds unitally into $\mathcal{O}_2$, $\Gamma_1 \cong_{\mathcal{O}_2} \Gamma_2$ lies strictly between $\Gamma_1 \cong_q \Gamma_2$ and $\Gamma_1 \cong_{C^*} \Gamma_2$; whether deciding $\Gamma_1 \cong_{\mathcal{O}_2} \Gamma_2$ for the single fixed algebra $\mathcal{O}_2$ is itself undecidable remains **OPEN**.

---

## References (External and Companion)

- A. Atserias, L. Mančinska, D. E. Roberson, R. Šámal, S. Severini, and A. Varvitsiotis (2019), *Quantum and non-signalling graph isomorphisms*, J. Combin. Theory Ser. B **136**, 289–328.
- M. Bhargava and A. Burungale (2026), arXiv:2611.16130 (Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$).
- L. G. Brown (1986), *Lidskii's theorem in the type II case*, in *Geometric Methods in Operator Algebras* (Kyoto, 1983), Pitman Res. Notes Math. Ser. **123**, 1–35.
- P. M. Cohn (1971), *Free Rings and Their Relations*, Academic Press.
- J. Cuntz (1977), *Simple $C^*$-algebras generated by isometries*, Comm. Math. Phys. **57**, 173–185.
- T. Fack and P. de la Harpe (1980), *Simple structure of $\mathrm{II}_1$ factors*, J. Operator Theory **3**, 157–184.
- A. Garg, L. Gurvits, R. Oliveira, and A. Wigderson (2016), *Operator scaling: theory and applications*, FOCS 2016 / Found. Comput. Math. **20** (2020).
- I. Goldbring and B. Hart (2021), *The universal theory of the hyperfinite $\mathrm{II}_1$ factor is not computable*, Bull. Symb. Log. **27**, 222–237.
- U. Haagerup and H. Schultz (2009), *Invariant subspaces for operators in a general $\mathrm{II}_1$-factor*, Publ. Math. Inst. Hautes Études Sci. **109**, 19–111.
- G. Ivanyos, Y. Qiao, and K. V. Subrahmanyam (2017), *Constructive non-commutative rank computation in deterministic polynomial time over fields of characteristic zero*, ITCS 2017 / Comput. Complexity **27** (2018).
- J. Ja'Ja' (1979), *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. **8**, 443–462.
- Z. Ji, A. Natarajan, T. Vidick, J. Wright, and H. Yuen (2020), *$\mathrm{MIP}^* = \mathrm{RE}$*, arXiv:2001.04383.
- V. I. Paulsen, S. Severini, D. Stahlke, I. G. Todorov, and A. Winter (2016), *Estimating quantum chromatic numbers*, J. Funct. Anal. **270**, 2188–2222.
- W. Slofstra (2019), *The set of quantum correlations is not closed*, Forum Math. Pi **7**, e1; and *Tsirelson's problem and an embedding theorem for groups arising from non-local games*, J. Amer. Math. Soc. **33** (2020), 1–56.
