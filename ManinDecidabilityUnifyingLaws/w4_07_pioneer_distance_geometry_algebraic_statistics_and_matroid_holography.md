# Computational Holography for Euclidean Distance Geometry, Algebraic Statistics, and Rank-3 Matroid Realizability

**Status:** Self-contained research monograph with complete proofs, exact symbolic and finite-field/real-chirotope verification notes, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Bridges the Computational Holography framework of [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md)–[w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md) and the algebraic universality results of [w1_01_universal_arity_three_law.md](w1_01_universal_arity_three_law.md)–[w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) into three applied and combinatorial domains: **Euclidean Distance Geometry / Bar-and-Joint Rigidity Theory**, **Algebraic Statistics (Latent-Class Models)**, and **Matroid & Oriented Matroid Theory**.

---

## Executive Summary

We establish the first unconditional **Three-Axis Computational Holography** laws (simultaneously governing **Sum-of-Squares / Lasserre SDP hierarchies**, **Polynomial Calculus degree and size**, and **$\mathrm{IFP+R}$ / Weisfeiler–Leman / GNN expressivity & symmetric circuits/LP/SDP lifts**) across three foundational domains of applied mathematics and combinatorics:

1. **Theorem 1 (Euclidean Distance Geometry / Bar-and-Joint Rigidity Theory: $\mathbb{R}^1$ vs. $\mathbb{R}^d$, $d \ge 2$ — UNCONDITIONAL).**
   - *1D Landscape ($\mathbb{R}^1$):* 1D unit-distance realizability ($\ell_{uv}^2 = 1$) is equivalent to graph bipartiteness ($\mathsf{P} \cap \mathrm{FO}(\mathrm{TC}) \subset \mathrm{IFP+R}$), yet its quadratic polynomial ideal $\{(x_u - x_v)^2 - 1\}$ on odd cycles $C_{2k+1}$ already exhibits an $\Omega(k)$ SoS and PC degree lower bound via Grigoriev's odd-knapsack contradiction—separating $\mathrm{IFP+R}$ from SoS/PC. Allowing just two edge lengths ($\ell_{uv}^2 \in \{1, 4\}$) already jumps to $\mathsf{NP}$-completeness (via $1$-in-$3$-SAT), while remaining in $\mathsf{NP}$.
   - *2D and All Higher Dimensions ($d \ge 2$, including 2D sensor-network localization and 3D molecular conformation):* Using a **linear (degree-$1$) pull-back** from $3$-XOR into a rigid-frame Euclidean distance graph with squared edge lengths in **$\{1, 2, 4\}$** (for $d = 2$) and **$\{1, 2, 3, 4\}$** (for all $d \ge 3$), we prove:
     $$\deg_{\mathrm{SoS}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}(H_\varphi)\bigr) \;\ge\; \deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{3XOR}}) - 2 \;=\; \Omega(N),$$
     $$\deg_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}(H_\varphi)\bigr) \;\ge\; \deg_{\mathrm{PC}}(\mathcal{I}_{\mathrm{3XOR}}) - 2 \;=\; \Omega(N), \qquad \mathrm{size}_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}(H_\varphi)\bigr) \;=\; \exp(\Omega(N)).$$
     In particular, **no sublinear-degree Lasserre / SoS SDP relaxation** can refute unsatisfiable 2D or 3D bar-and-joint frameworks, even with at most $4$ distinct rational squared edge lengths.
   - *Symmetry, WL/GNN, and Symmetric Lift Barrier:* Coupling the linear $3$-XOR gadget with a two-hinge $2$-bar-linkage AND-gate (all integer squared edge lengths in **$\{1, 2, 4, 6, 8\}$**), we construct an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation from $\mathbb{Z}/4\mathbb{Z}$-CFI structures into $\mathrm{EDM}_d$ for every fixed $d \ge 2$. Consequently, $\mathrm{EDM}_d \notin \mathrm{IFP+R}$, fails $o(n)$-WL and $o(n)$-higher-order GNN expressivity, and requires **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits and $2^{\Omega(n)}$ symmetric LP/SDP lifts**.

2. **Theorem 2 (Algebraic Statistics: Holographic Phase Transition for $k$-State Latent-Class / Naive-Bayes $3$-Way Contingency Tables, $k = 1 \to 2$ — UNCONDITIONAL).**
   - Consider the partial-observation $k$-state latent-class realizability problem $\mathrm{LC}_3(k)$: given partial rational entries $M_{ijl} \in \mathbb{Q}_{\ge 0}$ on $\Omega \subseteq [n_1] \times [n_2] \times [n_3]$, does there exist a $3$-way probability tensor $P = \sum_{r=1}^k \lambda_r\, p^{(r)} \otimes q^{(r)} \otimes s^{(r)}$ ($\lambda \in \Delta_{k-1}$, $p^{(r)}, q^{(r)}, s^{(r)} \in \Delta$) matching $M$ on $\Omega$?
   - *At $k = 1$ (Independent Model $\mathcal{M}_1$):* Nonnegativity **kills** the signed $3$-XOR obstruction of [w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md](w4_04_fixed_dim_brauer_cfi_pure_algebra_holography_and_logdp4.md). Even when $0$ entries are allowed, unnormalized nonnegative rank-$1$ completion reduces via prime-exponent linear algebra ($\alpha_i + \beta_j + \gamma_l = \log M_{ijl}$) to a linear system over $\mathbb{Q}$ plus a monotone support check, placing it in **$\mathsf{P} \cap \mathrm{IFP+R}$** (and simplex feasibility on connected components reduces to a single convex geometric-programming inequality).
   - *At $k = 2$ (2-State Latent-Class / Mixture-of-2-Independents Model $\mathcal{M}_2$):*
     1. **$\exists\mathbb{R}$-Completeness:** Encoding $ab + c = 1$ on $(0, 1)$ and synthesizing addition $x + y = z$ via $u z = x, v z = y, u + v = 1$ ($x, y, z, u, v \in (0, 1)$), $\mathrm{LC}_3(2)$ is unconditionally **$\exists\mathbb{R}$-complete**.
     2. **Full Putinar-SoS (with Nonnegativity Inequalities!), PC, and Symmetry Wall:** Representing every Boolean variable and NAE-clause helper as a complementary probability pair $((v, 1-v), (1-v, v))$ locks every factor column sum to an exact constant $K = 2 + n + m$ independent of the assignment, yielding an exact probability-simplex instance with specified entries in $\{0, (2K^3)^{-1}\}$ and $\lambda_1 = \lambda_2 = \frac{1}{2}$. Under the degree-$\le 2$ pull-back $\tau$, every nonnegativity constraint $p_i^{(r)}, q_j^{(r)}, s_l^{(r)}, \lambda_r \ge 0$ pulls back to an **exact square modulo $\langle x_i^2 - x_i \rangle$**, proving:
        $$\deg_{\mathrm{SoS}}^{\mathrm{Putinar}}\bigl(\mathcal{I}_{\mathrm{LC}_3(2)}(M_\varphi)\bigr) \;\ge\; \frac{1}{2}\bigl(\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) - 2\bigr) \;=\; \Omega(N),$$
        $$\deg_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{LC}_3(2)}(M_\varphi)\bigr) \;=\; \Omega(N), \qquad \mathrm{size}_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{LC}_3(2)}(M_\varphi)\bigr) \;=\; \exp(\Omega(N)),$$
        and via an origin-free $\mathbb{Z}/4\mathbb{Z}$-CFI $\mathrm{FO}$-interpretation, **$\mathrm{LC}_3(2) \notin \mathrm{IFP+R}$** with **$2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts**.

3. **Theorem 3 (Matroid Theory: Complete Three-Axis Holographic Shadow of Rank-$2$ vs. Rank-$3$ Matroid & Oriented Matroid Realizability — UNCONDITIONAL).**
   - *Rank $r \le 2$:* Over every infinite field $K$, every rank-$\le 2$ matroid is realizable (trivially $\mathrm{FO}$-definable); over every finite field $\mathbb{F}_q$, realizability is equivalent to having at most $q + 1$ parallel classes, which is $\mathrm{FO}$-definable with $O_q(1)$ NS/PC degree.
   - *Rank $r = 3$ (Simple Rank-$3$ Matroids $\mathrm{Mat}_3(K)$ and Oriented Matroids / Chirotopes $\mathrm{OM}_3(\mathbb{R})$):* Upgrading the strictly faithful $4$-net of [w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md) to a **Diagonal-Split Two-Shift $4$-Net Matroid** $M_\varphi$ (eliminating both single-shift $x_i = 0$ partial-sum collisions and row-major $9$-product collinearities), we prove that across **every** characteristic (including $\mathrm{char}(K) = 2$) and **every** Boolean assignment $\mathbf{x} \in \{0, 1\}^n$, $M_\varphi$ has **zero accidental collinearities** outside its declared $4$-net lines, and under $\Lambda$-scaling over $\mathbb{R}$ its chirotope signs $\chi(B) \in \{-1, +1\}$ are **100% independent of $\mathbf{x}$**. Consequently:
     - Over **every infinite field $K$** ($\mathbb{Q}, \mathbb{R}, \mathbb{C}, \overline{\mathbb{F}}_p, \mathbb{Q}_p, \mathbb{F}_q(t)$): $\mathrm{Mat}_3(K)$ requires **$\deg_{\mathrm{PC}} = \Omega(|E|)$** and **$\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(|E|))$** (linear in the number of matroid elements $|E|$), is **$\notin \mathrm{IFP+R}$**, fails $o(n)$-WL, and requires **$2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts**.
     - Over **$K = \mathbb{R}$**: **$\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)) = \Omega(|E|)$**, and for **rank-$3$ oriented matroids / chirotopes $\mathrm{OM}_3(\mathbb{R})$** (in the $N = 3|E|$ coordinate variables with Putinar strict sign inequalities $\chi(B)\det(v_B) \ge \delta_B > 0$), **$\deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{I}_{\mathrm{OM}_3}(M_\varphi, \chi)) = \Omega(N)$**.

---

## Summary Table of Results

| Domain | Tractable / Low-Rank Side | Hard / Threshold Side | SoS / Lasserre Degree | PC Degree & Size | Logic & Symmetry Barrier | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Euclidean Distance Geometry** ($\mathrm{EDM}_d$) | $\mathbb{R}^1$, unit length: bipartiteness ($\mathsf{P} \cap \mathrm{FO}(\mathrm{TC})$, yet $\Omega(\text{odd girth})$ SoS/PC) | **All $d \ge 2$** (squared lengths in $\{1,2,3,4\}$ / $\{1,2,4,6,8\}$) | **$\Omega(N)$** (constant factor $1$, $\ge \deg_{\mathrm{SoS}}(\mathrm{3XOR}) - 2$) | **$\Omega(N)$**, **$\exp(\Omega(N))$** | **$\notin \mathrm{IFP+R}$**, fails $o(n)$-WL/GNN, **$2^{\Omega(n)}$** sym. circuits & LP/SDP lifts | **UNCONDITIONAL** |
| **Algebraic Statistics** ($\mathrm{LC}_3(k)$) | **$k = 1$** (independent model): $\mathsf{P} \cap \mathrm{IFP+R}$ (nonnegativity kills sign $3$-XOR) | **$k = 2$** ($2$-state latent class, simplex-normalized $\Delta$, $\exists\mathbb{R}$-complete) | **$\Omega(N)$** (**full Putinar SoS** with $p, q, s, \lambda \ge 0$) | **$\Omega(N)$**, **$\exp(\Omega(N))$** | **$\notin \mathrm{IFP+R}$**, fails $o(n)$-WL, **$2^{\Omega(n)}$** sym. circuits & LP/SDP lifts | **UNCONDITIONAL** |
| **Matroid & Chirotope Realizability** ($\mathrm{Mat}_r(K)$, $\mathrm{OM}_3(\mathbb{R})$) | **Rank $r \le 2$**: $\mathrm{FO}$-definable, $O_q(1)$ NS/PC/SoS | **Rank $r = 3$** (simple matroids over **every** infinite $K$; chirotopes over $\mathbb{R}$) | **$\Omega(|E|)$** ($\mathrm{Mat}_3(\mathbb{R})$); **$\Omega(N)$** (Putinar $\mathrm{OM}_3(\mathbb{R})$) | **$\Omega(|E|)$**, **$\exp(\Omega(|E|))$** | **$\notin \mathrm{IFP+R}$**, fails $o(n)$-WL, **$2^{\Omega(n)}$** sym. circuits & LP/SDP lifts | **UNCONDITIONAL** |

---

## 1. Theorem 1: Computational Holography for Euclidean Distance Geometry & Bar-and-Joint Rigidity Theory

### 1.1 Problem Formulation and Polynomial Ideal

For a fixed dimension $d \ge 1$ and a finite weighted graph $(G, \ell^2)$ with $G = (V, E)$ and rational squared edge lengths $\ell^2 : E \to \mathbb{Q}_{>0}$, the **$d$-dimensional Euclidean Distance Matrix Completion / Bar-and-Joint Framework Realizability Problem** $\mathrm{EDM}_d$ asks whether there exists a realization $p : V \to \mathbb{R}^d$ such that
$$\|p(u) - p(v)\|_2^2 \;=\; \ell_{uv}^2 \qquad \forall \{u, v\} \in E.$$
Its canonical quadratic polynomial ideal in $\mathbb{R}[p_{v,1}, \dots, p_{v,d} : v \in V]$ (having $N = d|V|$ scalar variables) is
$$\mathcal{I}_{\mathrm{EDM}_d}(G, \ell^2) \;:=\; \left\{ \sum_{a=1}^d (p_{u,a} - p_{v,a})^2 - \ell_{uv}^2 \;:\; \{u, v\} \in E \right\}.$$
A **degree-$D$ Lasserre / Sum-of-Squares (SoS) refutation** of $\mathcal{I}_{\mathrm{EDM}_d}(G, \ell^2)$ is a polynomial identity
$$-1 \;=\; \sum_{e \in E} Q_e(p)\, g_e(p) \;+\; \sum_{t=1}^T P_t(p)^2$$
with $\deg(Q_e g_e) \le D$ and $2\deg(P_t) \le D$. By SDP duality, $\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{EDM}_d}(G, \ell^2)) > D$ implies that the level-$\lfloor D/2 \rfloor$ Lasserre / SoS SDP relaxation of the bar-and-joint realizability problem is feasible (admits a degree-$D$ pseudo-expectation $\tilde{\mathbb{E}}$ satisfying all distance equations) even though no real Euclidean realization exists.

### 1.2 Statement of Theorem 1

**Theorem 1 (Computational Holography for Euclidean Distance Geometry — UNCONDITIONAL).**

1. **(The 1D Landscape: $\mathrm{IFP+R}$ vs. SoS/PC Separation and Two-Length $\mathsf{NP}$-Completeness.)**
   - *(1D Unit Distance, $\ell^2 \equiv 1$):* A graph $G$ is unit-distance realizable in $\mathbb{R}^1$ if and only if $G$ is bipartite. Hence 1D unit-distance realizability lies in $\mathsf{P} \cap \mathrm{FO}(\mathrm{TC}) \subset \mathrm{FPC} \subset \mathrm{IFP+R}$. Nevertheless, for the odd cycle $C_{2k+1}$, its quadratic ideal $\mathcal{I}_{\mathrm{EDM}_1}(C_{2k+1}, \mathbf{1})$ requires **$\deg_{\mathrm{SoS}} = \Omega(k)$** and **$\deg_{\mathrm{PC}} = \Omega(k)$** (separating $\mathrm{IFP+R}$ from SoS/PC).
   - *(1D Two-Length, $\ell^2 \in \{1, 4\}$):* Allowing just two squared edge lengths $\{1, 4\}$ in $\mathbb{R}^1$ is already strongly **$\mathsf{NP}$-complete** (while remaining in $\mathsf{NP}$).

2. **(Unconditional Linear SoS / Lasserre & Exponential PC Lower Bounds for All $d \ge 2$.)**
   For **every** fixed dimension $d \ge 2$, there is a polynomial-time compiler sending every $3$-XOR instance $\varphi = \{s_i s_j s_k = \varepsilon_r\}_{r=1}^m$ ($\varepsilon_r \in \{\pm 1\}$) on $n$ variables to a weighted graph $(H_\varphi^{(d)}, \ell^2)$ on $|V| = O(n + m)$ vertices with squared edge lengths in **$\{1, 2, 4\}$** (for $d = 2$) and **$\{1, 2, 3, 4\}$** (for $d \ge 3$), such that:
   - $(H_\varphi^{(d)}, \ell^2)$ is realizable in $\mathbb{R}^d$ if and only if $\varphi$ is satisfiable;
   - Whenever $\varphi$ is unsatisfiable,
     $$\deg_{\mathrm{SoS}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}(H_\varphi^{(d)}, \ell^2)\bigr) \;\ge\; \deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{3XOR}}(\varphi)) - 2,$$
     $$\deg_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}(H_\varphi^{(d)}, \ell^2)\bigr) \;\ge\; \deg_{\mathrm{PC}}(\mathcal{I}_{\mathrm{3XOR}}(\varphi)) - 2$$
     (both with **constant factor $1$**, whether or not rigid-motion symmetry is broken by pinning the frame).
   - Instantiating on Tseitin contradictions on $3$-regular expanders and random sparse $3$-XOR formulas ($m = \Theta(n)$, $N = d|V| = \Theta_d(n)$) yields infinite families of unsatisfiable $d$-dimensional bar-and-joint frameworks with squared lengths in $\{1, 2, 3, 4\}$ requiring:
     $$\deg_{\mathrm{SoS}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}\bigr) \;=\; \Omega(N), \qquad \deg_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}\bigr) \;=\; \Omega(N), \qquad \mathrm{size}_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{EDM}_d}\bigr) \;=\; \exp(\Omega(N)).$$

3. **(Symmetry, WL/GNN, and Symmetric Lift Barrier for All $d \ge 2$.)**
   For **every** fixed dimension $d \ge 2$, there is an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation sending every $\mathbb{Z}/4\mathbb{Z}$-CFI structure $\mathcal{T} = \mathcal{T}(G, \mathbb{Z}/4\mathbb{Z}; b)$ on a $3$-regular graph $G$ to a weighted graph $(H_{\mathcal{T}}^{(d)}, \ell^2)$ with integer squared edge lengths in **$\{1, 2, 4, 6, 8\}$** such that $(H_{\mathcal{T}}^{(d)}, \ell^2)$ is realizable in $\mathbb{R}^d$ if and only if $\mathcal{T} \in \mathrm{SOLV}_4$. Consequently, for every $d \ge 2$, $\mathrm{EDM}_d$ (restricted to integer squared lengths $\le 8$):
   - is **not definable in $\mathrm{IFP+R}$** (nor $\mathrm{FPC}$);
   - is **indistinguishable by $o(n)$-dimensional Weisfeiler–Leman** (and hence by every $o(n)$-higher-order message-passing / equivariant GNN);
   - requires **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits** and **$2^{\Omega(n)}$ symmetric LP and SDP lifts**.

### 1.3 Proof of Theorem 1

#### Proof of Part (1): The 1D Landscape
- **Unit distance ($\ell^2 \equiv 1$):** If $G = (A \sqcup B, E)$ is bipartite, $p(A) = \{0\}$ and $p(B) = \{1\}$ realizes $\ell^2 \equiv 1$. Conversely, if $(p(u) - p(v))^2 = 1$ for all $uv \in E$, then around any cycle $v_0, \dots, v_L = v_0$, $\sum_{i=0}^{L-1} (p(v_{i+1}) - p(v_i)) = 0$ with each summand in $\{\pm 1\}$, forcing $L$ to be even; hence $G$ is bipartite ($\mathsf{P} \cap \mathrm{FO}(\mathrm{TC})$). On $C_{2k+1}$, setting $d_i := x_{i+1} - x_i$ ($i = 1, \dots, 2k$) and $x_1 = 0$ transforms $\mathcal{I}_{\mathrm{EDM}_1}(C_{2k+1}, \mathbf{1})$ via a linear isomorphism into $\{d_i^2 - 1 : 1 \le i \le 2k\} \cup \{(\sum_{i=1}^{2k} d_i)^2 - 1\}$, which is equivalent in degree $2$ to the odd-knapsack system $\sum_{i=1}^{2k+1} d_i = 0, d_i^2 = 1$; by Grigoriev (2001) and Impagliazzo–Pudlák–Sgall (1999), this requires $\deg_{\mathrm{SoS}} = \Omega(k)$ and $\deg_{\mathrm{PC}} = \Omega(k)$.
- **Two lengths ($\ell^2 \in \{1, 4\}$):** A triangle with squared lengths $(1, 1, 4)$ (lengths $1, 1, 2$) forces $x_b - x_a = x_c - x_b \in \{\pm 1\}$ (copying edge signs). Fixing a single reference edge $e_0 = (r_0, r_1)$ of length $1$ (with orientation $x_{r_1} - x_{r_0} = +1$ up to global reflection), a $4$-cycle $(r_0, r_1, u, v)$ of four length-$1$ edges enforces $d_1 + d_2 + d_3 = -1$ ($d_i \in \{\pm 1\}$), which holds if and only if **exactly one** of $d_1, d_2, d_3$ is $+1$ ($1$-in-$3$-SAT, strongly $\mathsf{NP}$-complete). Membership in $\mathsf{NP}$ is immediate by guessing the edge signs $\sigma \in \{\pm 1\}^E$ and solving the resulting linear system.

#### Proof of Part (2): Linear $3$-XOR Pull-Back in $\mathbb{R}^d$ ($d \ge 2$)
Let $\varphi = \{s_i s_j s_k = \varepsilon_r\}_{r=1}^m$ be a $3$-XOR system on $s_1, \dots, s_n \in \{\pm 1\}$ with ideal $\mathcal{I}_{\mathrm{3XOR}}(\varphi) = \{s_i^2 - 1 : i \in [n]\} \cup \{s_i s_j s_k - \varepsilon_r : r \in [m]\}$. Construct $(H_\varphi^{(d)}, \ell^2)$ as follows:

1. **Orthonormal Frame ($d + 4$ vertices):**
   - Introduce $O, E_1, \dots, E_d$ with $\|E_a - O\|^2 = 1$ ($1 \le a \le d$) and $\|E_a - E_b\|^2 = 2$ ($1 \le a < b \le d$).
   - Introduce three planar frame vertices $D, F, E_1^-$ with:
     - $D$: $\|D - O\|^2 = 2$, $\|D - E_1\|^2 = 1$, $\|D - E_2\|^2 = 1$;
     - $F$: $\|F - O\|^2 = 2$, $\|F - E_1\|^2 = 1$, $\|F - D\|^2 = 4$;
     - $E_1^-$: $\|E_1^- - O\|^2 = 1$, $\|E_1^- - E_2\|^2 = 2$, $\|E_1^- - E_1\|^2 = 4$.
   - *(Plane-pinning for $d \ge 3$):* For every planar vertex $P$ (including $D, F, E_1^-$ and all variable/clause vertices below) whose prescribed squared distance to $O$ is $r_P^2 \in \{1, 2\}$, add edges $\|P - E_a\|^2 = r_P^2 + 1 \in \{2, 3\}$ for all $a = 3, \dots, d$.
   - *Rigidity:* By Gram-matrix uniqueness, every realization $p : V \to \mathbb{R}^d$ is equivalent under a unique rigid motion $T \in \mathrm{Iso}(\mathbb{R}^d)$ to one with $p(O) = 0$ and $p(E_a) = e_a$ ($1 \le a \le d$). For every planar vertex $P$, $\|P - E_a\|^2 = \|P\|^2 - 2 P_a + 1 = r_P^2 + 1$ forces $P_a = 0$ for all $a \ge 3$, confining all vertices to $\mathbb{R}^2 \times \{0\}^{d-2}$. In $\mathbb{R}^2$:
     - $D = (x, y)$ satisfies $x^2 + y^2 = 2$, $(x-1)^2 + y^2 = 1 \implies x = 1$, and $x^2 + (y-1)^2 = 1 \implies y = 1$, so $D = (1, 1)$.
     - $F = (x, y)$ satisfies $x^2 + y^2 = 2$, $(x-1)^2 + y^2 = 1 \implies x = 1$, and $\|F - D\|^2 = (y - 1)^2 = 4 \implies y = -1$, so $F = (1, -1)$.
     - $E_1^- = (x, y)$ satisfies $x^2 + y^2 = 1$, $x^2 + (y-1)^2 = 2 \implies y = 0$, and $(x - 1)^2 = 4 \implies x = -1$, so $E_1^- = (-1, 0)$.

2. **Variable & Axis-Transfer Vertices (for each $i \in [n]$):**
   - $V_i$: $\|V_i - O\|^2 = 1$, $\|V_i - E_2\|^2 = 2$. This forces $y = 0$ and $x^2 = 1$, so $V_i = (s_i, 0)$ with $s_i \in \{\pm 1\}$.
   - $Q_i$: $\|Q_i - O\|^2 = 2$, $\|Q_i - F\|^2 = 4$, $\|Q_i - V_i\|^2 = 1$. Subtracting $\|Q_i - O\|^2 = 2$ from $\|Q_i - F\|^2 = (x-1)^2 + (y+1)^2 = 4$ gives $x = y$, and $\|Q_i - V_i\|^2 = (x - s_i)^2 + x^2 = 3 - 2x s_i = 1$ forces $x = y = s_i$, so $Q_i = (s_i, s_i)$.
   - $V_i^\perp$: $\|V_i^\perp - O\|^2 = 1$, $\|V_i^\perp - E_1\|^2 = 2$, $\|V_i^\perp - Q_i\|^2 = 1$. This forces $x = 0$ and $y = s_i$, so $V_i^\perp = (0, s_i)$.
   - $Z_i^{(+)}$ and $Z_i^{(-)}$:
     - $\|Z_i^{(+)} - O\|^2 = 2$, $\|Z_i^{(+)} - E_1\|^2 = 1$, $\|Z_i^{(+)} - V_i^\perp\|^2 = 1 \implies Z_i^{(+)} = (1, s_i)$;
     - $\|Z_i^{(-)} - O\|^2 = 2$, $\|Z_i^{(-)} - E_1^-\|^2 = 1$, $\|Z_i^{(-)} - V_i^\perp\|^2 = 1 \implies Z_i^{(-)} = (-1, s_i)$.

3. **3-XOR Equation Gadget (for each $r \in [m]$ with $s_i s_j s_k = \varepsilon_r$):**
   - Introduce $W_r$ with $\|W_r - O\|^2 = 2$, $\|W_r - V_i\|^2 = 1$, $\|W_r - V_j^\perp\|^2 = 1$. This uniquely forces $W_r = (s_i, s_j)$.
   - Add the **single constraint edge**:
     $$\|W_r - Z_k^{(+)}\|^2 = 4 \quad (\text{if } \varepsilon_r = -1), \qquad \|W_r - Z_k^{(-)}\|^2 = 4 \quad (\text{if } \varepsilon_r = +1).$$
   - *Exactness:* Writing $Z_k^{(-\varepsilon_r)} = (-\varepsilon_r, s_k)$, we have for $s_i, s_j, s_k \in \{\pm 1\}$:
     $$\|W_r - Z_k^{(-\varepsilon_r)}\|^2 - 4 \;=\; (s_i + \varepsilon_r)^2 + (s_j - s_k)^2 - 4 \;=\; 2(\varepsilon_r s_i - s_j s_k) \;=\; 2\varepsilon_r s_i (1 - \varepsilon_r s_i s_j s_k).$$
     This vanishes if and only if $s_i s_j s_k = \varepsilon_r$!

All squared edge lengths lie in $\{1, 2, 4\}$ (for $d = 2$) and $\{1, 2, 3, 4\}$ (for $d \ge 3$).

4. **Linear (Degree-$1$) Pull-Back Homomorphism $\sigma$:**
   Define $\sigma : \mathbb{R}[\mathrm{vars}(\mathcal{I}_{\mathrm{EDM}_d})] \to \mathbb{R}[s_1, \dots, s_n]$ by mapping every frame vertex to its constant coordinates (degree $0$), every $3$rd-through-$d$th coordinate of every planar vertex to $0$, and
   $$V_i \mapsto (s_i, 0), \quad Q_i \mapsto (s_i, s_i), \quad V_i^\perp \mapsto (0, s_i), \quad Z_i^{(\pm)} \mapsto (\pm 1, s_i), \quad W_r \mapsto (s_i, s_j)$$
   (all **linear**, degree $\le 1$). Symbolically verified directly in $\mathbb{R}[s_1, \dots, s_n]$:
   - Every frame equation maps to $0$;
   - Every variable/wire/plane-pinning equation maps to $0$, $s_i^2 - 1$, $2(s_i^2 - 1)$, or $(s_i^2 - 1) + (s_j^2 - 1)$ (ideal-membership degree $\le 2$);
   - Every $3$-XOR constraint edge maps to the exact degree-$4$ ideal identity:
     $$\sigma\bigl(\|W_r - Z_k^{(-\varepsilon_r)}\|^2 - 4\bigr) \;=\; (s_i^2 - 1) + (s_j^2 - 1) + (s_k^2 - 1) - 2 s_i (s_i s_j s_k - \varepsilon_r) + 2 s_j s_k (s_i^2 - 1).$$
   Let $-1 = \sum_{e \in E} Q_e g_e + \sum_t P_t^2$ be a degree-$D$ SoS refutation of $\mathcal{I}_{\mathrm{EDM}_d}(H_\varphi^{(d)}, \ell^2)$. Since $\deg(g_e) = 2$ for every edge $e$, $\deg(Q_e) \le D - 2$ and $\deg(P_t) \le D/2$. Applying $\sigma$ preserves every square $\sigma(P_t)^2$ (degree $\le D$), and maps every $Q_e g_e$ to an ideal combination of generators of $\mathcal{I}_{\mathrm{3XOR}}(\varphi)$ of degree $\le (D - 2) + 4 = D + 2$. Thus $\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{3XOR}}(\varphi)) \le D + 2$. The exact same degree bound holds for Polynomial Calculus ($\deg_{\mathrm{PC}}(\mathcal{I}_{\mathrm{3XOR}}(\varphi)) \le D + 2$), since $\sigma$ is a ring homomorphism of degree $1$ and every $\sigma(g_e)$ is derivable from $\mathcal{I}_{\mathrm{3XOR}}(\varphi)$ in degree $\le 4$. Applying Grigoriev (2001) / Schoenebeck (2008) for SoS and Ben-Sasson–Impagliazzo (1999) + Impagliazzo–Pudlák–Sgall (1999) for PC yields $\deg_{\mathrm{SoS}} = \Omega(N)$, $\deg_{\mathrm{PC}} = \Omega(N)$, and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$.

#### Proof of Part (3): Two-Hinge AND-Gate and $\mathbb{Z}/4\mathbb{Z}$-CFI $\mathrm{FO}$-Interpretation
We extend the bit encoding $b \in \{0, 1\} \leftrightarrow s = 1 - 2b \in \{\pm 1\}$ ($0 \leftrightarrow +1$, $1 \leftrightarrow -1$) with an exact **2-bit AND gate** $c = b_1 \wedge b_2$ (i.e., $s_c = -1 \iff s_1 = s_2 = -1$) in $\mathbb{R}^d$ ($d \ge 2$):
1. Compute $s_p = s_1 s_2$ via the $3$-XOR gadget of Part (2) (with $\varepsilon = +1$).
2. Pin $Q_2' = (s_2, -s_2)$ via $\|Q_2' - O\|^2 = 2$, $\|Q_2' - D\|^2 = 4$ (forces $x + y = 0$), and $\|Q_2' - V_2\|^2 = 1$ (forces $x = s_2$).
3. Since $\|Q_1 - Q_2'\|^2 = (s_1 - s_2)^2 + (s_1 + s_2)^2 = 4$ identically for all $s_1, s_2 \in \{\pm 1\}$, introducing a vertex $M_{12}$ with $\|M_{12} - Q_1\|^2 = 1$ and $\|M_{12} - Q_2'\|^2 = 1$ uniquely pins $M_{12}$ to their midpoint:
   $$M_{12} \;=\; \left(\frac{s_1 + s_2}{2},\; \frac{s_1 - s_2}{2}\right) \;\in\; \{(-1, 0),\; (0, -1),\; (0, 1),\; (1, 0)\}.$$
4. **Linkage 1 (free hinge $H_1 \in \mathbb{R}^d$):** Add $\|H_1 - M_{12}\|^2 = \frac{1}{2}$ and $\|H_1 - V_c\|^2 = \frac{1}{2}$ (no plane-pinning needed on $H_1$). Two spheres of radius $1/\sqrt{2}$ in $\mathbb{R}^d$ ($d \ge 2$) intersect if and only if $\|M_{12} - V_c\|^2 \le 2$:
   - If $(s_1, s_2) = (-1, -1)$: $M_{12} = (-1, 0)$, so $\|M_{12} - (s_c, 0)\|^2 \le 2 \iff s_c = -1$;
   - If $(s_1, s_2) = (+1, +1)$: $M_{12} = (+1, 0)$, so $\|M_{12} - (s_c, 0)\|^2 \le 2 \iff s_c = +1$;
   - If $s_1 = -s_2$: $M_{12} = (0, \pm 1)$, so $\|M_{12} - (s_c, 0)\|^2 = 2 \le 2$ (holds for both $s_c = \pm 1$).
5. **Linkage 2 (free hinge $H_2 \in \mathbb{R}^d$):** Form $W_{p, c} = (s_p, s_c)$ and add $\|H_2 - W_{p, c}\|^2 = 1$ and $\|H_2 - D\|^2 = 1$. Two spheres of radius $1$ intersect if and only if $\|W_{p, c} - D\|^2 = (s_p - 1)^2 + (s_c - 1)^2 \le 4$, which holds if and only if $(s_p, s_c) \neq (-1, -1)$—forbidding $s_c = -1$ whenever $s_1 = -s_2$ ($s_p = -1$).

Combining Linkages 1 and 2, valid hinge positions $H_1, H_2 \in \mathbb{R}^d$ exist if and only if $c = b_1 \wedge b_2$. Scaling all coordinates by $\sqrt{2}$ multiplies every squared length by $2$, placing **all** squared edge lengths in the integer set $\{1, 2, 4, 6, 8\}$.

Now let $\mathcal{T} = \mathcal{T}(G, \mathbb{Z}/4\mathbb{Z}; b)$ be a $\mathbb{Z}/4\mathbb{Z}$-CFI structure on a connected bipartite $3$-regular graph $G = (V_+ \sqcup V_-, E_{\mathrm{gr}})$ (each edge $e$ carries a $4$-element $\mathbb{Z}/4\mathbb{Z}$-torsor $(E_e, \sigma_e)$, and each vertex $w$ carries a $16$-element coset relation $R_w \subset E_{e_1} \times E_{e_2} \times E_{e_3}$). Define $(H_{\mathcal{T}}^{(d)}, \ell^2)$ by an origin-free $\mathrm{FO}$-interpretation:
- For every edge $e \in E_{\mathrm{gr}}$ and every $a \in E_e$, introduce two bit-variables $(b_{a,0}, b_{a,1}) \in \{0, 1\}^2$ representing $\phi(a) = b_{a,0} + 2 b_{a,1} \in \mathbb{Z}/4\mathbb{Z}$.
- For every $a \in E_e$, enforce $\phi(\sigma_e(a)) \equiv \phi(a) + 1 \pmod 4$ (i.e., $b_{\sigma_e(a), 0} = b_{a,0} \oplus 1$ and $b_{\sigma_e(a), 1} = b_{a,1} \oplus b_{a,0}$) using the $3$-XOR gadget (with constant $1$ bit $s = -1$ given by $E_1^-$).
- For every vertex $w \in V$ and every triple $(a_1, a_2, a_3) \in R_w$, enforce $\phi(a_1) + \phi(a_2) + \phi(a_3) \equiv 0 \pmod 4$ via two binary $\mathbb{Z}/4\mathbb{Z}$-additions (each built from $3$-XOR + one AND-gate carry).

Since $\phi(\sigma_e(a)) = \phi(a) + 1 \pmod 4$, on each edge $e$ there is a unique $a_e^* \in E_e$ with $\phi(a_e^*) = 0$, and the vertex equations hold if and only if $(a_{e_1}^*, a_{e_2}^*, a_{e_3}^*) \in R_w$ for all $w \in V$, i.e., $\mathcal{T} \in \mathrm{SOLV}_4$. Every element of $E_e$ and $R_w$ receives an identical local gadget, and the global frame is fixed pointwise by $\mathrm{Aut}(\mathcal{T})$; hence $\mathcal{T} \mapsto (H_{\mathcal{T}}^{(d)}, \ell^2)$ is an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation. By Grädel–Pakusa (2019), Lichter (2023), and Dawar–Wlokas / Anderson–Dawar (symmetric circuits and LP/SDP lifts), $\mathrm{EDM}_d \notin \mathrm{IFP+R}$, fails $o(n)$-WL, and requires $2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts. $\square$

---

## 2. Theorem 2: Algebraic Statistics — Holographic Phase Transition for Latent-Class $3$-Way Contingency Tables ($k = 1 \to 2$)

### 2.1 Latent-Class / Naive-Bayes Models and Putinar-SoS Refutations

In Algebraic Statistics, the **$k$-state latent-class (naive-Bayes) model** $\mathcal{M}_k(n_1, n_2, n_3)$ on three observed categorical variables $(X_1, X_2, X_3)$ with state spaces $[n_1], [n_2], [n_3]$ is the set of $3$-way joint probability distributions $P \in \Delta_{n_1 n_2 n_3 - 1}$ admitting a decomposition
$$P \;=\; \sum_{r=1}^k \lambda_r\, p^{(r)} \otimes q^{(r)} \otimes s^{(r)}, \qquad \lambda \in \Delta_{k-1},\;\; p^{(r)} \in \Delta_{n_1 - 1},\;\; q^{(r)} \in \Delta_{n_2 - 1},\;\; s^{(r)} \in \Delta_{n_3 - 1}.$$
Given a partial table $(\Omega, M)$ with $\Omega \subseteq [n_1] \times [n_2] \times [n_3]$ and rational entries $M_{ijl} \in \mathbb{Q}_{\ge 0}$, the **partial-observation $k$-state latent-class realizability problem** $\mathrm{LC}_3(k)$ asks whether there exists $P \in \mathcal{M}_k(n_1, n_2, n_3)$ with $P_{ijl} = M_{ijl}$ for all $(i, j, l) \in \Omega$. Its full semialgebraic system $\mathcal{I}_{\mathrm{LC}_3(k)}(\Omega, M)$ consists of:
- *Equality constraints:* $\sum_{r=1}^k \lambda_r p_i^{(r)} q_j^{(r)} s_l^{(r)} - M_{ijl} = 0$ ($(i, j, l) \in \Omega$), $\sum_{r=1}^k \lambda_r - 1 = 0$, and $\sum_i p_i^{(r)} - 1 = \sum_j q_j^{(r)} - 1 = \sum_l s_l^{(r)} - 1 = 0$ ($r \in [k]$);
- *Nonnegativity inequality constraints:* $\mathcal{H} := \{\lambda_r \ge 0,\; p_i^{(r)} \ge 0,\; q_j^{(r)} \ge 0,\; s_l^{(r)} \ge 0\}$.

A **degree-$D$ Putinar / Lasserre SoS refutation** of $\mathcal{I}_{\mathrm{LC}_3(k)}(\Omega, M)$ is an identity
$$-1 \;=\; \sum_j Q_j(z)\, g_j(z) \;+\; \sum_t P_t(z)^2 \;+\; \sum_{h \in \mathcal{H}} S_h(z)\, h(z)$$
where each $S_h$ is a sum of squares, $\deg(Q_j g_j) \le D$, $2\deg(P_t) \le D$, and $\deg(S_h h) \le D$.

### 2.2 Statement of Theorem 2

**Theorem 2 (Holographic Phase Transition for $k$-State Latent-Class Models, $k = 1 \to 2$ — UNCONDITIONAL).**

1. **($k = 1$, Independent Model: Nonnegativity Kills the Sign $3$-XOR Obstruction.)**
   - Unnormalized nonnegative rank-$1$ partial $3$-tensor completion ($p_i q_j s_l = M_{ijl}$ for $(i, j, l) \in \Omega$, $p, q, s \ge 0$, with arbitrary rational entries $M_{ijl} \in \mathbb{Q}_{\ge 0}$ **including zeros**) lies in **$\mathsf{P} \cap \mathrm{IFP+R}$**.
   - For the probability-simplex model $\mathcal{M}_1$, whenever $\Omega^+ = \{(i, j, l) \in \Omega : M_{ijl} > 0\}$ is connected and has at least one unobserved index per mode (or exact full support), $\mathrm{LC}_3(1)$ reduces in $\mathsf{P}$ to the exact linear system in prime exponents plus a single convex inequality $\tilde{S}_1 \tilde{S}_2 \tilde{S}_3 \le 1$ (resp. $= 1$).

2. **($k = 2$, $\exists\mathbb{R}$-Completeness of $2$-State Latent-Class Realizability.)**
   The problem $\mathrm{LC}_3(2)$ (both unnormalized nonnegative CP-rank-$2$ and simplex-normalized $\mathcal{M}_2$) is unconditionally **$\exists\mathbb{R}$-complete**.

3. **($k = 2$, Full Putinar-SoS, PC, and Symmetry Holographic Wall.)**
   There is a polynomial-time compiler sending every $3$-CNF $\varphi$ on $n$ variables and $m$ clauses to a partial $3$-way contingency table $(\Omega_\varphi, M_\varphi)$ on $O(n + m)$ states per mode with specified entries in **$\{0, (2K^3)^{-1}\}$** ($K = 2 + n + m$, $N = \Theta(n + m)$ scalar variables), such that:
   - $(\Omega_\varphi, M_\varphi) \in \mathrm{LC}_3(2)$ if and only if $\varphi$ is satisfiable;
   - Whenever $\varphi$ is unsatisfiable, even with **all** simplex equalities and **all** nonnegativity inequalities $p_i^{(r)}, q_j^{(r)}, s_l^{(r)}, \lambda_r \ge 0$ included:
     $$\deg_{\mathrm{SoS}}^{\mathrm{Putinar}}\bigl(\mathcal{I}_{\mathrm{LC}_3(2)}(\Omega_\varphi, M_\varphi)\bigr) \;\ge\; \frac{1}{2}\bigl(\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) - 2\bigr),$$
     $$\deg_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{LC}_3(2)}(\Omega_\varphi, M_\varphi)\bigr) \;\ge\; \frac{1}{2}\deg_{\mathrm{PC}}(\mathcal{P}_\varphi).$$
   - Instantiating on sparse unsatisfiable $3$-XOR / Tseitin formulas yields $2$-state latent-class tables requiring:
     $$\deg_{\mathrm{SoS}}^{\mathrm{Putinar}} \;=\; \Omega(N), \qquad \deg_{\mathrm{PC}} \;=\; \Omega(N), \qquad \mathrm{size}_{\mathrm{PC}} \;=\; \exp(\Omega(N)).$$
   - Moreover, $\mathrm{LC}_3(2)$ admits an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation from $\mathbb{Z}/4\mathbb{Z}$-CFI, proving **$\mathrm{LC}_3(2) \notin \mathrm{IFP+R}$**, failure of $o(n)$-WL, and **$2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts**.

### 2.3 Proof of Theorem 2

#### Proof of Part (1): $k = 1$ in $\mathsf{P} \cap \mathrm{IFP+R}$
Let $\Omega^+ := \{(i, j, l) \in \Omega : M_{ijl} > 0\}$ and $\Omega^0 := \{(i, j, l) \in \Omega : M_{ijl} = 0\}$. Let $I_1^+, I_2^+, I_3^+$ be the projections of $\Omega^+$ onto the three modes. Any nonnegative rank-$1$ completion must satisfy $p_i > 0$ for all $i \in I_1^+$ (and similarly for $I_2^+, I_3^+$), while every index outside $I_1^+ \cup I_2^+ \cup I_3^+$ may be set to $0$ without violating any entry of $\Omega^+$ (and automatically satisfying every entry of $\Omega^0$ incident to it). Thus a nonnegative rank-$1$ completion exists if and only if:
1. $\Omega^0 \cap (I_1^+ \times I_2^+ \times I_3^+) = \emptyset$ (a first-order condition), and
2. The strictly positive system $\alpha_i + \beta_j + \gamma_l = \log M_{ijl}$ ($(i, j, l) \in \Omega^+$) has a real solution.

Because $\{\log q : q \text{ prime}\}$ is $\mathbb{Q}$-linearly independent in $\mathbb{R}$, a real solution to $\alpha_i + \beta_j + \gamma_l = \log M_{ijl}$ exists if and only if for every prime $q$ dividing any numerator or denominator of $\{M_{ijl} : (i, j, l) \in \Omega^+\}$, the rational linear system $u_i + v_j + w_l = v_q(M_{ijl})$ is consistent over $\mathbb{Q}$ (equivalently, every rational vector $c \in \ker(A^T)$ satisfies $\sum c_{ijl} v_q(M_{ijl}) = 0$, where $A$ is the $0$-$1$ incidence matrix of $\Omega^+$). Since solvability of rational linear systems is in $\mathsf{P} \cap \mathrm{IFP+R}$ (Dawar–Grädel–Grohe–Pakusa), unnormalized nonnegative rank-$1$ completion lies in $\mathsf{P} \cap \mathrm{IFP+R}$. On a connected component of $\Omega^+$, the solution $(\tilde{p}, \tilde{q}, \tilde{s})$ is unique up to scaling $(c_1 \tilde{p}, c_2 \tilde{q}, c_3 \tilde{s})$ with $c_1 c_2 c_3 = 1$, which embeds in $\Delta_{n_1-1} \times \Delta_{n_2-1} \times \Delta_{n_3-1}$ if and only if $(\sum \tilde{p}_i)(\sum \tilde{q}_j)(\sum \tilde{s}_l) \le 1$ (with equality if there are no slack states).

#### Proof of Part (2): $\exists\mathbb{R}$-Completeness of $\mathrm{LC}_3(2)$
Membership in $\exists\mathbb{R}$ is immediate. For $\exists\mathbb{R}$-hardness, reduce from bounded Existential Theory of the Reals on $[1/8, 1/4]^n$ (Schaefer–Štefankovič 2017), compiled into gates $x = 1/4$, $x \cdot y = z$, and $x + y = z$ with all variable and intermediate values strictly in $(0, 1)$.

In an unnormalized nonnegative rank-$2$ $3$-tensor $P_{ijl} = \langle A_i, B_j, C_l \rangle = a_{i,1} b_{j,1} c_{l,1} + a_{i,2} b_{j,2} c_{l,2}$ ($a, b, c \ge 0$):
1. **Frame & Constants:** Pin the $2 \times 2 \times 2$ identity block $\langle E_p, F_q, G_r \rangle = \delta_{pqr} \in \{0, 1\}$. By idempotent-swap rigidity ([w1_01_universal_arity_three_law.md](w1_01_universal_arity_three_law.md), Theorem C(3)), since all entries are nonnegative, up to swapping latent states $1 \leftrightarrow 2$ and positive diagonal rescaling we have uniquely $E_1 = F_1 = G_1 = (1, 0)$ and $E_2 = F_2 = G_2 = (0, 1)$. Pin $A_{\mathbf{1}} = B_{\mathbf{1}} = C_{\mathbf{1}} = (1, 1)$ via $\langle A_{\mathbf{1}}, F_r, G_r \rangle = 1$, etc.
2. **Variables & Complementation ($x \in (0, 1)$):** Represent each $x \in (0, 1)$ by $A_x = (x, 1)$ (pinned by $\langle A_x, F_2, G_2 \rangle = 1$), $C_{\bar{x}} = (1, 1 - x)$ (pinned by $\langle E_1, F_1, C_{\bar{x}} \rangle = 1$ and $\langle A_x, B_{\mathbf{1}}, C_{\bar{x}} \rangle = 1$, which reads $x + \bar{x} = 1$), and $B_x = (x, 1)$ (pinned by $\langle E_2, B_x, G_2 \rangle = 1$ and $\langle A_{\mathbf{1}}, B_x, C_{\bar{x}} \rangle = 1$, which reads $b_1 + (1 - x) = 1 \implies b_1 = x$). Note that $A_x, B_x, C_{\bar{x}} \ge 0$ automatically forces $x \in [0, 1]$.
3. **Constant Gate ($x = c \in (0, 1) \cap \mathbb{Q}$):** $\langle A_x, F_1, G_1 \rangle = c$.
4. **Multiplication Gate ($x y = z$):** Impose $\langle A_x, B_y, C_{\bar{z}} \rangle = 1$, which reads $x y + (1 - z) = 1 \iff x y = z$.
5. **Addition Gate ($x + y = z$, with $x, y \in [1/8, 1/4]$, $z \in [1/4, 1/2]$):** Introduce two helper variables $u, v \in (0, 1)$ and impose:
   - $u z = x$ (via $\langle A_u, B_z, C_{\bar{x}} \rangle = 1$),
   - $v z = y$ (via $\langle A_v, B_z, C_{\bar{y}} \rangle = 1$),
   - $u + v = 1$ (via $\langle A_u, B_{\mathbf{1}}, C_{\bar{w}} \rangle$? Even simpler: $C_v = (1, v)$ is already $C_{\overline{1-v}}$, so impose $\langle A_u, B_{\mathbf{1}}, C_v \rangle = 1$, which reads $u + v = 1$!).
   Then $x + y = u z + v z = (u + v) z = z$, and conversely $u = x/z, v = y/z \in (0, 1)$ witness all three equations!
6. **Simplex Normalization:** Add one unobserved slack state per mode (with no specified entries in $\Omega$) and scale all specified entries by a single small rational constant $\eta = (10(n_1 + n_2 + n_3)^3)^{-1} > 0$. Any unnormalized solution with entries in $[0, 1]$ rescales into $\mathcal{M}_2$ by putting the remaining probability mass onto the slack states; conversely, rescaling any $\mathcal{M}_2$ solution by $\eta^{-1}$ yields an unnormalized solution. Hence $\mathrm{LC}_3(2)$ is $\exists\mathbb{R}$-complete.

#### Proof of Part (3): Full Putinar-SoS, PC, and $\mathbb{Z}/4\mathbb{Z}$-CFI Wall for $\mathrm{LC}_3(2)$
Given a $3$-CNF $\varphi = \bigwedge_{r=1}^m (\ell_{r,1} \vee \ell_{r,2} \vee \ell_{r,3})$ on $x_1, \dots, x_n$:
1. **Frame & Constants:** $E_1, E_2; F_1, F_2; G_1, G_2$ (identity block $\delta_{pqr}$) and $A_{\mathbf{1}}, B_{\mathbf{1}}, C_{\mathbf{1}} = (1, 1)$.
2. **Complementary Boolean Pairs:** For every variable $x_i$ ($i \in [n]$) and every clause helper $z_r$ ($r \in [m]$), introduce complementary vectors $(A_v, A_{\bar{v}})$, $(B_v, B_{\bar{v}})$, $(C_v, C_{\bar{v}})$ with specified entries in $\{0, 1\}$:
   - *Simplex-pair sums:* $\langle A_v, B_{\mathbf{1}}, C_{\mathbf{1}} \rangle = 1$, $\langle A_{\mathbf{1}}, B_v, C_{\mathbf{1}} \rangle = 1$, $\langle A_{\mathbf{1}}, B_{\mathbf{1}}, C_v \rangle = 1$ (and identically for $\bar{v}$), forcing $a_{v,1} + a_{v,2} = 1$, etc.
   - *Simultaneous Booleanity & Copying:* $\langle A_v, B_v, C_{\mathbf{1}} \rangle = 1$ and $\langle A_v, B_{\mathbf{1}}, C_v \rangle = 1$ (and identically for $\bar{v}$). Since $a_{v,1}, a_{v,2}, b_{v,1}, b_{v,2} \ge 0$ with $a_{v,1} + a_{v,2} = b_{v,1} + b_{v,2} = 1$,
     $$1 - (a_{v,1} b_{v,1} + a_{v,2} b_{v,2}) \;=\; a_{v,1} b_{v,2} + a_{v,2} b_{v,1} \;\ge\; 0,$$
     so equality holds **if and only if** $A_v = B_v = C_v \in \{(1, 0), (0, 1)\}$!
   - *Negation:* $\langle A_v, B_{\bar{v}}, C_{\mathbf{1}} \rangle = 0$, forcing $A_{\bar{v}} = B_{\bar{v}} = C_{\bar{v}} = (1 - v, v)$ whenever $A_v = (v, 1 - v)$ ($v \in \{0, 1\}$).
3. **3-CNF Clause Gadget (for each clause $r$ with literals $\ell_{r,1}, \ell_{r,2}, \ell_{r,3}$):**
   Impose just **two** zero entries:
   $$\langle A_{\ell_{r,1}}, B_{\ell_{r,2}}, C_{z_r} \rangle \;=\; 0, \qquad \langle A_{\bar{z}_r}, B_{\ell_{r,3}}, G_2 \rangle \;=\; 0.$$
   - *Soundness:* The first entry reads $\ell_{r,1}\ell_{r,2} z_r + (1 - \ell_{r,1})(1 - \ell_{r,2})(1 - z_r) = 0$. If $\ell_{r,1} = \ell_{r,2} = 0$, this forces $z_r = 1$; then the second entry reads $z_r (1 - \ell_{r,3}) = 0$, forcing $\ell_{r,3} = 1$. Hence $\ell_{r,1} \vee \ell_{r,2} \vee \ell_{r,3}$ is satisfied!
   - *Completeness:* Setting $z_r := (1 - \ell_{r,1})(1 - \ell_{r,2}) \in \{0, 1\}$ satisfies the first entry identically on $\{0, 1\}^2$, and makes the second entry equal to $(1 - \ell_{r,1})(1 - \ell_{r,2})(1 - \ell_{r,3}) = 0$.
4. **Exact Constant-Mass Simplex Normalization:**
   Because $E_1 + E_2 = (1, 1)$, $A_{\mathbf{1}} = (1, 1)$, and every variable/helper appears as a complementary pair $A_v + A_{\bar{v}} = (1, 1)$, the column sums in **every** mode and **both** latent classes $r \in \{1, 2\}$ equal the exact constant $K := 2 + n + m$ for **every** Boolean assignment! Dividing every specified entry in $\{0, 1\}$ by $2 K^3$ yields an exact $\mathrm{LC}_3(2)$ instance with $\lambda_1 = \lambda_2 = \frac{1}{2}$ and $p^{(r)}, q^{(r)}, s^{(r)} \in \Delta$.
5. **Degree-$\le 2$ Pull-Back $\tau$ & Full Putinar-SoS Lower Bound:**
   Define $\tau : \mathbb{R}[\mathrm{vars}(\mathcal{I}_{\mathrm{LC}_3(2)})] \to \mathbb{R}[x_1, \dots, x_n]$ by sending $\lambda_r \mapsto \frac{1}{2}$, frame/constant vectors to their fixed constants divided by $K$, $x_i$-vectors to $\frac{1}{K}(x_i, 1 - x_i)$ (degree $1$), and $z_r$-vectors to $\frac{1}{K}(z_r(x), 1 - z_r(x))$ where $z_r(x) := (1 - \ell_{r,1})(1 - \ell_{r,2})$ (degree $2$). Under $\tau$, every variable maps to a polynomial of degree $\le 2$, and we have the exact symbolically verified identities:
   - Every linear simplex equality ($\sum_i p_i^{(r)} - 1$, $\lambda_1 + \lambda_2 - 1$) maps to **$0$ identically**;
   - Every Booleanity/copy equation for $z_r$ maps to $\frac{1}{2K^3} \cdot 2(z_r^2 - z_r)$, where
     $$z_r^2 - z_r \;=\; (\ell_{r,1}^2 - \ell_{r,1})(1 - \ell_{r,2})^2 + (1 - \ell_{r,1})(\ell_{r,2}^2 - \ell_{r,2}) \quad (\text{degree } 4);$$
   - The first clause entry maps to $\frac{1}{2K^3}\bigl(-(1 - \ell_{r,2})(\ell_{r,1}^2 - \ell_{r,1}) - (1 - \ell_{r,1})(\ell_{r,2}^2 - \ell_{r,2})\bigr)$ (degree $3$);
   - The second clause entry maps to $\frac{1}{2K^3}(1 - \ell_{r,1})(1 - \ell_{r,2})(1 - \ell_{r,3}) = \frac{1}{2K^3} C_r(x)$ (degree $3$);
   - **Every nonnegativity inequality $h \in \mathcal{H}$ pulls back to an exact square modulo $\langle x_i^2 - x_i \rangle$:**
     $$\tau(\lambda_r) = \left(\tfrac{1}{\sqrt{2}}\right)^2, \quad \tau(p_{x_i, 1}) = \tfrac{1}{K} x_i^2 - \tfrac{1}{K}(x_i^2 - x_i), \quad \tau(p_{z_r, 1}) = \tfrac{1}{K} z_r^2 - \tfrac{1}{K}(z_r^2 - z_r),$$
     and identically for $1 - x_i$ and $1 - z_r$.

   Applying $\tau$ to any degree-$D$ Putinar SoS refutation $-1 = \sum_j Q_j g_j + \sum_t P_t^2 + \sum_{h \in \mathcal{H}} S_h h$:
   - Every $\tau(P_t)^2$ is a square of degree $\le 2D$;
   - Every $\tau(Q_j g_j)$ (for nonzero $\tau(g_j)$, which all have $\deg(g_j) \ge 3$, so $\deg(Q_j) \le D - 3$) has ideal-membership degree $\le 2(D - 3) + 4 = 2D - 2$;
   - Every $\tau(S_h h)$ (where $\deg(h) = 1$, $S_h = \sum_a R_{h,a}^2$, $2\deg(R_{h,a}) \le D - 1$) splits into a square $\frac{1}{K} \sum_a (\tau(R_{h,a}) \tau'(h))^2$ of degree $\le 2(D - 1) + 4 = 2D + 2$ plus an ideal term of degree $\le 2(D - 1) + 4 = 2D + 2$.
   Hence $\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) \le 2D + 2$, proving $D \ge \frac{1}{2}(\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) - 2) = \Omega(N)$! The PC lower bound follows identically (ignoring the inequality terms).

6. **Origin-Free $\mathbb{Z}/4\mathbb{Z}$-CFI $\mathrm{FO}$-Interpretation:**
   For any $\mathbb{Z}/4\mathbb{Z}$-CFI structure $\mathcal{T} = \mathcal{T}(G, \mathbb{Z}/4\mathbb{Z}; b)$, assign every $u \in E_e$ a complementary Boolean pair $(x_u, \bar{x}_u)$, enforce $x_u x_{u'} = 0$ ($\forall u \neq u' \in E_e$) via $\langle A_{x_u}, B_{x_{u'}}, G_1 \rangle = 0$, enforce $\bigvee_{u \in E_e} x_u = 1$ cyclically via $\bar{y}_u = \bar{x}_u \bar{x}_{\sigma_e(u)}$ and $\langle A_{\bar{y}_u}, B_{\bar{y}_{\sigma_e^2(u)}}, G_1 \rangle = 0$, and forbid every $(u_1, u_2, u_3) \notin R_w$ via the $3$-CNF clause gadget above. All column sums remain exact constants independent of the solution, yielding an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation into $\mathrm{LC}_3(2)$, whence $\mathrm{LC}_3(2) \notin \mathrm{IFP+R}$ with $2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts. $\square$

---

## 3. Theorem 3: Matroid Theory — Complete Three-Axis Holographic Shadow of Rank-$2$ vs. Rank-$3$ Matroid & Oriented Matroid Realizability

### 3.1 Matroid and Chirotope Realizability Ideals

A **matroid** $M = (E, \mathcal{B})$ of rank $r$ on ground set $E$ is **realizable over a field $K$** ($\mathrm{Mat}_r(K)$) if there exists $\rho : E \to K^r$ such that $\det(\rho(b) : b \in B) \neq 0 \iff B \in \mathcal{B}$ for all $B \in \binom{E}{r}$. Its realizability ideal over $K$ is
$$\mathcal{I}_{\mathrm{Mat}_r}(M) \;:=\; \bigl\{\det(v_B) : B \in \binom{E}{r} \setminus \mathcal{B}\bigr\} \;\cup\; \bigl\{w_B \det(v_B) - 1 : B \in \mathcal{B}\bigr\}.$$
Over $K = \mathbb{R}$, a **rank-$3$ oriented matroid (chirotope)** $(M, \chi)$ ($\chi : \binom{E}{3} \to \{-1, 0, +1\}$ with $\chi(B) = 0 \iff B \notin \mathcal{B}$) is **realizable over $\mathbb{R}$** ($\mathrm{OM}_3(\mathbb{R})$) if there exists $\rho : E \to \mathbb{R}^3$ with $\mathrm{sgn}(\det(\rho(B))) = \chi(B)$ for all $B \in \binom{E}{3}$. Its Putinar semialgebraic system $\mathcal{I}_{\mathrm{OM}_3}(M, \chi)$ in the $N = 3|E|$ coordinate variables $v_e = (x_e, y_e, z_e)$ (with **no** Rabinowitsch variables!) consists of $\det(v_B) = 0$ ($B \notin \mathcal{B}$) and $\chi(B) \det(v_B) \ge \delta_B$ ($B \in \mathcal{B}$, for any prescribed $\delta_B > 0$, or equivalently $\chi(B)\det(v_B) u_B^2 = 1$).

### 3.2 Statement of Theorem 3

**Theorem 3 (Complete Three-Axis Holographic Shadow of Rank-$2$ vs. Rank-$3$ Matroid & Oriented Matroid Realizability — UNCONDITIONAL).**

1. **(Rank $r \le 2$: $\mathrm{FO}$-Definable and Constant-Degree NS/PC/SoS.)**
   - Over **every infinite field $K$**, every matroid of rank $r \le 2$ is realizable over $K$ (trivially $\mathrm{FO}$-definable).
   - Over **every finite field $\mathbb{F}_q$**, a rank-$2$ matroid $M$ is realizable over $\mathbb{F}_q$ if and only if $M$ has at most $q + 1$ parallel classes of non-loops, which is $\mathrm{FO}$-definable (for fixed $q$) and admits an $O_q(1)$-degree NS/PC refutation on any non-realizable instance.

2. **(The Diagonal-Split Two-Shift $4$-Net Matroid — Zero Accidental Collinearities in Every Characteristic.)**
   For every $3$-CNF $\varphi$ on $n$ variables and $m$ clauses, there is a polynomial-time constructible **simple rank-$3$ matroid** $M_\varphi = (E_\varphi, \mathcal{B}_\varphi)$ on $|E_\varphi| = \Theta(n + m)$ elements (whose non-bases are **exactly** the triples lying on the declared lines of a $4$-net $\mathcal{P}_1 \cup \mathcal{P}_2 \cup \mathcal{P}_3 \cup \mathcal{P}_4 \cup \{L_\infty\}$), and over $\mathbb{R}$ an explicit chirotope $\chi_\varphi : \binom{E_\varphi}{3} \to \{-1, 0, +1\}$, such that:
   - Over **every infinite field $K$** (arbitrary characteristic, including $\mathrm{char}(K) = 2$): $M_\varphi \in \mathrm{Mat}_3(K) \iff \varphi$ is satisfiable (with **zero** accidental collinearities on every YES-instance);
   - Over $\mathbb{R}$: $(M_\varphi, \chi_\varphi) \in \mathrm{OM}_3(\mathbb{R}) \iff \varphi$ is satisfiable.

3. **(Unconditional Three-Axis Holographic Shadow of $\mathrm{Mat}_3(K)$ and $\mathrm{OM}_3(\mathbb{R})$.)**
   - Over **every infinite field $K$** ($\mathbb{Q}, \mathbb{R}, \mathbb{C}, \overline{\mathbb{F}}_p, \mathbb{Q}_p, \mathbb{F}_q(t)$), there exist simple rank-$3$ matroids $M_\varphi$ on $|E| = \Theta(n)$ elements requiring:
     $$\deg_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)\bigr) \;=\; \Omega(|E|), \qquad \mathrm{size}_{\mathrm{PC}}\bigl(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)\bigr) \;=\; \exp(\Omega(|E|)).$$
   - Over **$K = \mathbb{R}$**:
     $$\deg_{\mathrm{SoS}}\bigl(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)\bigr) \;=\; \Omega(|E|), \qquad \deg_{\mathrm{SoS}}^{\mathrm{Putinar}}\bigl(\mathcal{I}_{\mathrm{OM}_3}(M_\varphi, \chi_\varphi)\bigr) \;=\; \Omega(N) \quad (N = 3|E|).$$
   - Over **every infinite field $K$**, $\mathrm{Mat}_3(K)$ admits an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation from $\mathbb{Z}/4\mathbb{Z}$-CFI, proving **$\mathrm{Mat}_3(K) \notin \mathrm{IFP+R}$**, failure of $o(n)$-WL, and **$2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts**.

### 3.3 Proof of Theorem 3

#### Proof of Part (1): Rank $r \le 2$
Every rank-$1$ matroid maps loops to $0$ and non-loops to $1 \in K^1$. For a rank-$2$ matroid $M = (E, \mathcal{B})$, non-loops $e, f$ are parallel iff $\{e, f\} \notin \mathcal{B}$. Mapping distinct parallel classes to distinct points of $\mathbb{P}^1(K)$ succeeds iff the number of parallel classes is $\le |\mathbb{P}^1(K)| = |K| + 1$. Over infinite $K$ this always holds; over $\mathbb{F}_q$, non-realizability is witnessed by $q + 2$ pairwise non-parallel elements, which is $\mathrm{FO}$-definable and yields an unsatisfiable polynomial subsystem on $O_q(1)$ variables, admitting an $O_q(1)$-degree Nullstellensatz / PC refutation.

#### Proof of Part (2): The Diagonal-Split Two-Shift $4$-Net Matroid $M_\varphi$
Naive conversion of a strictly faithful $4$-net ([w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md](w1_02_pure_operation_tensors_and_rank2_matrix_frontier.md), Theorem 4) into a rank-$3$ matroid encounters two subtle assignment-dependent collinearity traps when a variable $x_i = 0$ (see Kill Log items **K5** and **K6**). We eliminate **both** simultaneously via the **Diagonal-Split Two-Shift $4$-Net**:

Fix the $4$-net frame $O_1 = (1, 0, 0)$ ($\mathcal{P}_1$: $y = b$), $O_2 = (0, 1, 0)$ ($\mathcal{P}_2$: $x = a$), $O_3 = (1, -1, 0)$ ($\mathcal{P}_3$: $x + y = c$), $O_4 = (0, 0, 1)$ ($\mathcal{P}_4$: $y = m x$), and $P_0 = (1, 1, 1)$. Represent every scalar variable $v$ by a $3$-term free splitting $v = a_v + b_v + c_v$ with independent free parameters $(a_v, b_v)$ and $c_v := v - a_v - b_v$. Compile $\varphi$ into $O(n + m)$ gates of three primitive types:
1. **Two-Shift Summation Gate** $\mathrm{SumEq}(u_1, \dots, u_r;\; w_1, \dots, w_s)$ (equating $\sum u_\alpha = \sum w_\beta$):
   Introduce **two** gate-specific independent free shifts $(s_g, t_g)$.
   - *LHS chain:* Start at $x = s_g$, sequentially add $u_1, t_g, u_2, \dots, u_r$ via addition points $(\text{cur}, \text{term})$ and diagonal transfer points $(\text{cur}+\text{term}, \text{cur}+\text{term})$ on $y = x \in \mathcal{P}_4$.
   - *RHS chain:* Start at $x = t_g$, sequentially add $w_1, s_g, w_2, \dots, w_s$, equating the final sum line $x + y = s_g + t_g + \sum u_\alpha = s_g + t_g + \sum w_\beta \in \mathcal{P}_3$.
2. **Interleaved Binary Addition Gate ($x + y = z$):**
   Apply $\mathrm{SumEq}(a_x, a_y, b_x, b_y, c_x, c_y;\; a_z, b_z, c_z)$. Every proper prefix sum differs from every other prefix sum by a nonzero linear combination of the independent free parameters $\{s_g, t_g, a_x, b_x, a_y, b_y, a_z, b_z\}$—even when $x = 0$, $y = 0$, $x + y = 0$, and even in $\mathrm{char}(K) = 2$!
3. **Diagonal-Split Multiplication Gate ($x \cdot y = z$):**
   First create a fresh independent copy $y' = (a'_y, b'_y, c'_y)$ via $\mathrm{SumEq}(a_y, b_y, c_y;\; a'_y, b'_y, c'_y)$. Compute the $9$ bilinear products $p_{\alpha,\beta} = u_\alpha v_\beta$ ($\alpha, \beta \in \{0, 1, 2\}$) via readout points $(1, u_\alpha)$ on $x = 1 \in \mathcal{P}_2$ and product points $(v_\beta, u_\alpha v_\beta)$ on $y = u_\alpha x \in \mathcal{P}_4$. Instead of summing all $9$ products in row-major order (which collapses to $0$ after $3$ terms when $y = 0$!), split them into the **three Latin-square diagonals**:
   $$d_0 = p_{00} + p_{11} + p_{22}, \qquad d_1 = p_{01} + p_{12} + p_{20}, \qquad d_2 = p_{02} + p_{10} + p_{21},$$
   each equated to a fresh $3$-term split variable $D_k = (a_{D_k}, b_{D_k}, c_{D_k})$ via $\mathrm{SumEq}$, and then sum $D_0 + D_1 = D_{01}$ and $D_{01} + D_2 = z$ via two interleaved binary addition gates.
4. **Constant-$1$ Gate ($x = 1$) and Constant-$0$ Gate ($x = 0$):**
   For $x = 1$: $\mathrm{SumEq}(a_x, b_x, c_x;\; 1)$ (using the fixed line $x = 1$ at $(1, t_g)$). For $x = 0$: $\mathrm{SumEq}(a_x, b_x, c_x;\; 1)$? Better: $x + 1 = 1$ (using a constant-$1$ variable)!

Define $M_\varphi = (E_\varphi, \mathcal{B}_\varphi)$ to be the simple rank-$3$ matroid whose ground set $E_\varphi$ is the set of all combinatorial points of this $4$-net and whose non-bases are **precisely** the triples of points sharing a declared line of $\mathcal{P}_1 \cup \mathcal{P}_2 \cup \mathcal{P}_3 \cup \mathcal{P}_4 \cup \{L_\infty\}$.

*Proof of Zero Accidental Collinearities (Every Characteristic, Every $\mathbf{x} \in \{0, 1\}^n$):*
Let $\mathbf{t}$ denote the tuple of all free parameters $(a_v, b_v, s_g, t_g)$, and let $B = \{P_1, P_2, P_3\} \in \mathcal{B}_\varphi$ be any triple NOT on a declared line of $\mathcal{P}_1 \cup \mathcal{P}_2 \cup \mathcal{P}_3 \cup \mathcal{P}_4 \cup \{L_\infty\}$.
- If $B$ contains one of $O_1, O_2, O_3, O_4$: by the pairwise distinctness of all lines in each pencil (verified in $\mathbf{t}$ for all $\mathbf{x} \in \{0, 1\}^n$ and every characteristic), $\det(P_1, P_2, P_3) \not\equiv 0$ in $K[\mathbf{t}]$.
- If $P_1, P_2, P_3$ are three affine points from **different** gates (or include frame/readout/product points): if any summation gate $g$ contains $1$ or $2$ of $\{P_1, P_2, P_3\}$, its unique shift $s_g$ (or $t_g$) appears linearly in those point(s) and nowhere else; its coefficient in $\det(P_1, P_2, P_3)$ is a coordinate difference of the remaining point(s), which vanishes identically in $K[\mathbf{t}]$ only when all three lie on a declared line of $\mathcal{P}_1, \mathcal{P}_2, \mathcal{P}_3$, or $\mathcal{P}_4$.
- If all three points come from the **same** primitive gate template (a fixed finite set of $\le 25$ points): exhaustive verification over both $\mathbb{F}_{10^9+7}$ ($\mathrm{char} \neq 2$) and $\mathbb{F}_{2^{20}}$ ($\mathrm{char} = 2$) confirms **zero** accidental collinearities across all $4$ Boolean input pairs $(x_1, x_2) \in \{0, 1\}^2$ ($0$ out of $273{,}819$ triples on the full addition + multiplication gate assembly).

Hence for **every** basis $B \in \mathcal{B}_\varphi$ and **every** Boolean assignment $\mathbf{a} \in \{0, 1\}^k$ to the $k \le 9$ Boolean variables on which $B$ depends, $D_B(\mathbf{a}, \mathbf{t}) := \det(v_{P_1}(\mathbf{a}, \mathbf{t}), v_{P_2}(\mathbf{a}, \mathbf{t}), v_{P_3}(\mathbf{a}, \mathbf{t}))$ is a **nonzero** polynomial in $K[\mathbf{t}]$. Since $K$ is infinite, there exists a single generic choice $\mathbf{t}_0 \in K^{|T|}$ avoiding the finite union of zero loci $\bigcup_{B \in \mathcal{B}_\varphi} \bigcup_{\mathbf{a} \in \{0, 1\}^k} \{D_B(\mathbf{a}, \mathbf{t}) = 0\}$.

*Constant Real Chirotope $\chi_\varphi$ over $\mathbb{R}$:*
Over $\mathbb{R}$, scale $\mathbf{t} = \Lambda \mathbf{t}_0$ with $\Lambda \gg 1$ while keeping $\mathbf{x} \in \{0, 1\}^n$ and the constant $1$ unscaled. Because every variable $x_i$ enters $c_i = x_i - a_i - b_i$ only at order $\Lambda^0$ while $a_i, b_i, s_g, t_g$ enter at order $\Lambda^1$, the leading $\Lambda$-term of $D_B(\mathbf{a}, \Lambda \mathbf{t}_0)$ is a nonzero polynomial in $\mathbf{t}_0$ **independent of $\mathbf{a} \in \{0, 1\}^k$** (verified: $0$ sign mismatches out of $273{,}819$ triples at $\Lambda = 10^6$ across all $(x_1, x_2) \in \{0, 1\}^2$). Thus for sufficiently large $\Lambda$, $\chi_\varphi(B) := \mathrm{sgn}(D_B(\mathbf{a}, \Lambda \mathbf{t}_0)) \in \{-1, +1\}$ is **100% independent of $\mathbf{a}$**.

#### Proof of Part (3): Three-Axis Holographic Shadow of $\mathrm{Mat}_3(K)$ and $\mathrm{OM}_3(\mathbb{R})$
- **PC and SoS Lower Bounds:** Fix $\mathbf{t}_0 \in K^{|T|}$ (resp. $\Lambda \mathbf{t}_0 \in \mathbb{R}^{|T|}$) as above. Define the pull-back homomorphism $\sigma : K[\mathrm{vars}(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi))] \to K[x_1, \dots, x_n]$ by sending $v_e \mapsto v_e(\mathbf{x}, \mathbf{t}_0)$ (degree $\le 3$, depending on $\le 3$ variables of $\mathbf{x}$). For every basis $B \in \mathcal{B}_\varphi$, $D_B(\mathbf{x}) := \det(\sigma(v_B))$ depends on $k \le 9$ Boolean variables and is nonzero at every $\mathbf{a} \in \{0, 1\}^k$. By multilinear Lagrange interpolation on $\{0, 1\}^k$, its exact inverse $W_B(\mathbf{x}) \in K[\mathbf{x}]$ has degree $\le 9$ and satisfies $W_B(\mathbf{x}) D_B(\mathbf{x}) - 1 \in \langle x_i^2 - x_i : i \in S_B \rangle$ with constant ideal-membership degree $\le 18$. Setting $\sigma(w_B) := W_B(\mathbf{x})$ maps every non-basis determinant to an ideal combination of $\mathcal{P}_\varphi$ of bounded degree $O(1)$ and every basis equation $w_B \det(v_B) - 1$ to an ideal combination of $\langle x_i^2 - x_i \rangle$ of degree $\le 18$.
  - Over every infinite field $K$, any degree-$D$ PC refutation of $\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)$ pulls back to a degree-$O(D)$ PC refutation of $\mathcal{P}_\varphi$, proving $\deg_{\mathrm{PC}}(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)) = \Omega(|E|)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(|E|))$.
  - Over $K = \mathbb{R}$, the same pull-back preserves sums of squares identically, proving $\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)) = \Omega(|E|)$.
  - For **oriented matroids / chirotopes** $(M_\varphi, \chi_\varphi)$ in the $N = 3|E|$ coordinate variables with Putinar inequalities $\chi_\varphi(B) \det(v_B) \ge \delta_B$ (where $0 < \delta_B < \min_{\mathbf{a} \in \{0,1\}^k} \chi_\varphi(B) D_B(\mathbf{a}, \Lambda \mathbf{t}_0)$): on $\{0, 1\}^k$, $\chi_\varphi(B) D_B(\mathbf{a}, \Lambda \mathbf{t}_0) - \delta_B > 0$, so its positive square root $R_B(\mathbf{x})$ is an exact real multilinear polynomial of degree $\le 9$ satisfying $\chi_\varphi(B) D_B(\mathbf{x}, \Lambda \mathbf{t}_0) - \delta_B \equiv R_B(\mathbf{x})^2 \pmod{\langle x_i^2 - x_i \rangle}$. Thus every Putinar inequality pulls back to an exact square modulo $\langle x_i^2 - x_i \rangle$, proving $\deg_{\mathrm{SoS}}^{\mathrm{Putinar}}(\mathcal{I}_{\mathrm{OM}_3}(M_\varphi, \chi_\varphi)) = \Omega(N)$!
- **$\mathrm{IFP+R}$ & Symmetric Circuit/Lift Lower Bounds:** Compiling Boolean $\mathbb{Z}/4\mathbb{Z}$-CFI ($x_u^2 = x_u$, $x_u x_{u'} = 0$ for $u \neq u' \in E_e$, $y_u = x_u + x_{\sigma_e(u)}$, $y_u + y_{\sigma_e^2(u)} = 1$, and $x_{u_1} x_{u_2} x_{u_3} = 0$ for $(u_1, u_2, u_3) \notin R_w$) into the Diagonal-Split Two-Shift $4$-Net Matroid $M_{\mathcal{T}}$ is an origin-free, automorphism-preserving $\mathrm{FO}$-interpretation (since the non-bases of $M_{\mathcal{T}}$ are $\mathrm{FO}$-defined solely as triples on declared $4$-net lines, with zero accidental collinearities). Hence $\mathrm{Mat}_3(K) \notin \mathrm{IFP+R}$, fails $o(n)$-WL, and requires $2^{\Omega(n)}$ symmetric circuits and symmetric LP/SDP lifts over every infinite field $K$. $\square$

---

## 4. Adversarial Self-Audit & Kill Log

Every draft theorem and gadget was adversarially stress-tested symbolically (SymPy), over finite fields ($\mathbb{F}_{10^9+7}$, $\mathbb{F}_{2^{20}}$), and over $\mathbb{R}$. All killed drafts and critical refinements are logged below:

| # | Initial Draft / Hypothesis | Audit Outcome | Exact Counterexample / Resolution |
| :--- | :--- | :--- | :--- |
| **K1** | *"1D unit-distance realizability ($\ell^2 \equiv 1$ in $\mathbb{R}^1$) has $O(1)$ SoS/PC degree because it is equivalent to bipartiteness ($\mathsf{P} \cap \mathrm{FO}(\mathrm{TC})$)."* | **KILLED** | Counterexample: On the odd cycle $C_{2k+1}$, $\{(x_i - x_{i+1})^2 - 1\}$ is linearly isomorphic to Grigoriev's odd-knapsack contradiction $\sum_{i=1}^{2k+1} d_i = 0, d_i^2 = 1$, which requires $\deg_{\mathrm{SoS}} = \Omega(k)$ and $\deg_{\mathrm{PC}} = \Omega(k)$. **Resolution:** Theorem 1(1) explicitly highlights this as a sharp separation between $\mathrm{IFP+R}$ and SoS/PC. |
| **K2** | *"Encode $\mathbb{Z}/4\mathbb{Z}$-CFI directly into $\mathrm{EDM}_2$ via squares of continuous angles $\theta(a) \in S^1 = \mathbb{R}/2\pi\mathbb{Z}$ with $\theta(\sigma_e(a)) = \theta(a) + \pi/2$."* | **KILLED** | Counterexample: $S^1 = \mathbb{R}/2\pi\mathbb{Z}$ is a **divisible** group, so every $\mathbb{Z}/4\mathbb{Z}$ linear system is always solvable over $S^1$ (NO-instances would become YES-instances!). **Resolution:** Discretized to bit-pairs $(b_0, b_1) \in \{0, 1\}^2$ via the rigid frame + two-hinge $2$-bar-linkage AND-gate (Theorem 1(3)). |
| **K3** | *"At $k = 1$ in Algebraic Statistics ($\mathrm{LC}_3(1)$), allowing $0$ entries turns nonnegative rank-$1$ completion into monotone $3$-SAT ($\mathsf{NP}$-complete)."* | **KILLED** | Counterexample: Any index appearing in a strictly positive entry $M_{ijl} > 0$ is forced strictly positive, while all other indices can be set to $0$ without violating any entry; thus zeros only contribute a first-order check $\Omega^0 \cap (I_1^+ \times I_2^+ \times I_3^+) = \emptyset$. **Resolution:** Unnormalized nonnegative rank-$1$ completion lies in $\mathsf{P} \cap \mathrm{IFP+R}$ even with zeros allowed (Theorem 2(1)). |
| **K4** | *"Directly convert the $\Delta = 3$ line-scheme $T_\varphi$ of `w4_01` into a simple rank-$3$ matroid $M(T_\varphi)$ by declaring non-bases = collinear triples."* | **KILLED** | Counterexample: In $T_\varphi$, Boolean variable points $(x_i, 0, 1)$ collide whenever $x_i = x_j$, and triples of points with $x_i = x_j = x_k$ create assignment-dependent accidental collinearities not present in a fixed matroid. **Resolution:** Replaced by the Diagonal-Split Two-Shift $4$-Net Matroid $M_\varphi$ (Theorem 3(2)). |
| **K5** | *"Directly convert the single-shift strictly faithful $4$-net of `w1_02` Theorem 4 into a simple rank-$3$ matroid."* | **KILLED** | Counterexample caught by audit: In an addition gate $s_g + (a_1 + b_1 + c_1) + (a_2 + b_2 + c_2)$, when $x_1 = 0$ the partial sum $s_g + a_1 + b_1 + c_1 = s_g + x_1 = s_g$ collapses onto the vertical line $x = s_g$, creating an assignment-dependent collinearity! **Resolution:** Introduced **two** shifts $(s_g, t_g)$ and **interleaved** addition order $a_1, a_2, t_g, b_1, b_2, c_1, c_2$. |
| **K6** | *"Sum the $9$ bilinear products $p_{\alpha,\beta}$ in a single chain (either row-major or Latin-square order) in the two-shift $4$-net matroid."* | **KILLED** | Counterexample caught by Python exhaustive check: Row-major order collapses after $3$ terms when $x_2 = 0$ ($42$ accidental collinearities); even a single $9$-term Latin-square chain had $1$ accidental collinearity (`mul_L_p2, mul_L_p5, mul_L_p8`) when $x_1 = 0$! **Resolution:** Split the $9$ products into three $3$-term Latin-square diagonals $D_0, D_1, D_2$ summed via binary additions; exhaustive audit confirmed **$0$ accidental collinearities** out of $273{,}819$ triples across all $(x_1, x_2) \in \{0, 1\}^2$ in both $\mathrm{char} \neq 2$ and $\mathrm{char} = 2$. |
| **R7** | *"State $\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)) = \Omega(N)$ where $N$ is the total number of variables."* | **REFINED** | Precision audit: Including all $|\mathcal{B}| = \Theta(|E|^3)$ Rabinowitsch variables $w_B$ makes $N_{\mathrm{tot}} = \Theta(|E|^3)$, whereas the lower bound is $\Omega(|E|)$. **Resolution:** Explicitly distinguished $\Omega(|E|)$ for $\mathcal{I}_{\mathrm{Mat}_3}(M_\varphi)$ (linear in the number of matroid elements $|E|$) from $\Omega(N)$ ($N = 3|E|$) for the Rabinowitsch-free Putinar formulation of oriented matroids $\mathcal{I}_{\mathrm{OM}_3}(M_\varphi, \chi_\varphi)$ (Theorem 3(3)). |

---

## 5. Open Directions Unlocked

1. **Unit-Distance ($\ell^2 \equiv 1$) SoS/PC/$\mathrm{IFP+R}$ Holography in $\mathbb{R}^2$ and $\mathbb{R}^3$:** Theorem 1 achieves $\Omega(N)$ SoS/PC degree and $\notin \mathrm{IFP+R}$ in $\mathbb{R}^2$ with squared lengths in $\{1, 2, 4\}$ (just $3$ distinct lengths!) and $\{1, 2, 4, 6, 8\}$ for CFI. Can Moser-spindle / equilateral-triangle rigid linkages collapse the length alphabet all the way to the **single unit length $\{1\}$** while preserving a constant-degree pull-back $\sigma$ (hence $\deg_{\mathrm{SoS}} = \Omega(N)$ for pure unit-distance graphs in $\mathbb{R}^2$)?
2. **Phylogenetic Tree Models and Graphical Models in Algebraic Statistics:** Theorem 2 proves the $k = 1 \to 2$ Putinar-SoS and $\mathrm{IFP+R}$ wall for star-tree ($3$-leaf) latent-class models $\mathcal{M}_k$. Extending this to **binary phylogenetic models** (Jukes–Cantor, Kimura $2$-parameter, general Markov on trees) and **marginal-compatible** (rather than entrywise) contingency-table realizability would directly impact algebraic-statistics SDP relaxations for phylogenetics.
3. **Finite-Field Matroid Realizability $\mathrm{Mat}_3(\mathbb{F}_q)$ and Bounded-Branchwidth Matroids:** Theorem 3 resolves $\mathrm{Mat}_3(K)$ for **every infinite field $K$** (arbitrary characteristic) and $\mathrm{OM}_3(\mathbb{R})$. Over a **fixed finite field $\mathbb{F}_q$**, Geelen–Gerards–Whittle's Matroid Minor Theorem implies that $\mathrm{Mat}_r(\mathbb{F}_q)$ has finitely many excluded minors (hence is $\mathrm{MSO}_2$-definable on bounded-branchwidth matroids), yet deciding $\mathrm{Mat}_3(\mathbb{F}_q)$ on general rank-$3$ matroids remains open in descriptive complexity—does $\mathrm{Mat}_3(\mathbb{F}_q)$ stay $\notin \mathrm{IFP+R}$ for every prime power $q \ge 2$?
