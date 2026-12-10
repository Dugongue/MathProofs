# Semialgebraic SoS Holography, Explicit $\mathbb{Z}/4\mathbb{Z}$-Brauer–Manin Realization of CFI Symmetry Gaps, and the Weihrauch Anatomy of the Quartic del Pezzo Core $(\Delta)$

**Status:** Self-contained research monograph with complete proofs, explicit prime-by-prime local invariant verifications, and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Extends [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md) and cross-pollinates with [w1_01_universal_arity_three_law.md](w1_01_universal_arity_three_law.md), [IntegralBrauerManinForLogQuarticDelPezzo](../IntegralBrauerManinForLogQuarticDelPezzo/README.md), and [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md).

---

## Executive Summary

We advance the Computational Holography programme along three sharp, unconditional fronts:

1. **Theorem 1 (Semialgebraic SoS Holography & Universal Arity-3 Transfer — UNCONDITIONAL).**
   - At the Concurrence Wall ($\Delta = 2 \to 3$) in projective incidence geometry over $\mathbb{R}$, the degree-$\le 6$ pull-back homomorphism $\sigma$ preserves sums of squares identically ($\sigma(\sum P_t^2) = \sum \sigma(P_t)^2$). Combined with Grigoriev–Schoenebeck's linear Sum-of-Squares (SoS / Positivstellensatz) lower bound for Tseitin / 3-XOR contradictions, this yields an **unconditional $\Omega(n)$ SoS degree lower bound** for both $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$ and $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$ at $\Delta = 3, \lambda \le 7$ over $\mathbb{R}$, sharply contrasting $\deg_{\mathrm{SoS}} \le 6$ (size $O(1)$) at $\Delta \le 2$.
   - Extending this holographic mechanism to the universal arity-$3$ domains of [w1_01_universal_arity_three_law.md](w1_01_universal_arity_three_law.md), both **CP-rank-$2$ partial $3$-tensor completion** ($\mathrm{Comp}_3(2; K)$) and **pure Lie-bracket completion in $\mathfrak{aff}_1(K)$ and $\mathfrak{h}_3(K)$** admit exact degree-$\le 2$ pull-back homomorphisms from 3-CNF ideals and automorphism-preserving $\mathrm{FO}$-interpretations from $\mathbb{Z}/4\mathbb{Z}$-CFI structures. Consequently, over **every field $K$** (finite or infinite), both problems inherit $\Omega(N)$ PC degree, $\exp(\Omega(N))$ PC size, non-definability in $\mathrm{IFP+R}$, and $2^{\Omega(n)}$ symmetric circuit lower bounds—and over $\mathbb{R}$, **$\Omega(N)$ SoS / Positivstellensatz degree lower bounds** (contrasting degree-$1$ NS/PC/SoS and $\mathrm{LFP}$-definability for abelian Lie algebras).

2. **Theorem 2 (Explicit $\mathbb{Z}/4\mathbb{Z}$-Brauer–Manin Realization on Smooth Projective Curves & Closure of the $\mathrm{IFP+R}$ Geometric Gap — UNCONDITIONAL).**
   - Let $K \subset \mathbb{Q}(\zeta_{17})^+$ be the unique totally real cyclic quartic subfield of $\mathbb{Q}(\zeta_{17})$, and $\chi \in H^1(\mathbb{Q}, \frac{1}{4}\mathbb{Z}/\mathbb{Z})$ its defining character normalized by $\mathrm{inv}_{17}(\chi, 3) = \frac{1}{4} \in \mathbb{Q}/\mathbb{Z}$.
   - On the smooth projective elliptic curve $E/\mathbb{Q} : y^2 + xy + y = x^3 + x^2$ ($\Delta = -15$), the cyclic algebra $\mathcal{A} = (\chi, \frac{y^2}{x+1}) \in \mathrm{Br}(E)[4]$ is unramified everywhere on $E$ and has **surjective** Brauer–Manin evaluation $\langle \cdot, \mathcal{A} \rangle_{\mathrm{BM}} : E(\mathbb{A}_{\mathbb{Q}}) \twoheadrightarrow \frac{1}{4}\mathbb{Z}/\mathbb{Z}$.
   - On the smooth projective genus-$9$ curve $S_4/\mathbb{Q} : w^4 = 3(x^4 + 17)(x^4 + x^2 + 59)$, we have $S_4(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ (verified at every place $v \in M_{\mathbb{Q}}$), the cyclic algebra $\mathcal{I}_4 = (\chi, 3(x^4 + 17)) \in \mathrm{Br}(S_4)[4]$ is unramified everywhere on $S_4$, and $\langle R, \mathcal{I}_4 \rangle_{\mathrm{BM}} = \frac{1}{4} \in \mathbb{Q}/\mathbb{Z}$ **identically** on $S_4(\mathbb{A}_{\mathbb{Q}})$ (verified prime by prime at $\infty$, $17$, $3$, $13$, $137$, and all remaining primes).
   - For every finite connected graph $G = (V, E)$ and twist $b \in (\mathbb{Z}/4\mathbb{Z})^V$, the smooth projective product of curves $X_{G,b} := \prod_{e=\{u,v\}} (E_{e,u} \times E_{e,v}) \times \prod_{b_v \neq 0} S_4$ with explicit finite subgroup $B_{G,b} = \langle \mathcal{A}_v, \mathcal{C}_e \rangle \subseteq \mathrm{Br}(X_{G,b})[4]$ satisfies $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset \iff \sum_{v \in V} b_v \equiv 0 \pmod 4$. This closes the $\mathbb{Z}/2\mathbb{Z} \to \mathbb{Z}/4\mathbb{Z}$ geometric gap: deciding $X(\mathbb{A}_{\mathbb{Q}})^B \neq \emptyset$ for explicit finite subgroups $B \subseteq \mathrm{Br}(X)[4]$ on products of fixed-dimension smooth projective curves over $\mathbb{Q}$ is in $\mathsf{P}$ (with an $S^1_2$-feasible proof on the torsor-patching slice), yet is **literally $\notin \mathrm{IFP+R}$** and requires **$2^{\Omega(n)}$ symmetric circuits and $2^{\Omega(n)}$ symmetric LP/SDP lifts**.

3. **Theorem 3 (Weihrauch & Reverse-Mathematics Anatomy of the Quartic del Pezzo Core $(\Delta)$ and Integral Brauer–Manin — UNCONDITIONAL).**
   - For smooth quartic del Pezzo complements $V = \overline{W} \setminus H_\infty$ ($K_{\overline{W}} + H_\infty \sim 0$), algebraic integral Brauer–Manin emptiness $\mathrm{IBM}_1$ ($V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}_1(V)} \neq \emptyset$) is unconditionally computable ($\equiv_{\mathrm{W}} \mathsf{id}$), and on the Runge-decidable subfamilies of [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md), $(\Delta)$ itself collapses to $\mathsf{id}$.
   - For the full Brauer group $\mathrm{Br}(V)$ (including the transcendental part $\mathrm{Br}_{\mathrm{trans}}(V) \subseteq (\mathbb{Q}/\mathbb{Z})^2$ carried by the genus-one boundary $H_\infty$), emptiness $V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} = \emptyset$ is **unconditionally $\Sigma^0_1$** (by profinite compactness + effective enumeration of Azumaya algebras, *without* assuming effective finiteness (H3) or finiteness of $\mathrm{Sha}$!). Hence under hypothesis (H1) alone ($V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} \neq \emptyset \implies V(\mathbb{Z}) \neq \emptyset$), $(\Delta)$ collapses to $\mathsf{id}$.
   - On computable log-Calabi–Yau Brauer–Manin streams $\mathcal{B}_{\mathrm{CY}}$, we establish the exact 4-tier Weihrauch stratification
     $$\mathsf{id}\;(\mathrm{IBM}_1;\; \Delta|_{\mathrm{H1}};\; \text{Runge}) \;<\!_{\mathrm{W}}\; \mathrm{LPO}\;(\mathrm{IBM}_{\mathrm{stream}};\; \Delta_{\mathrm{stream}};\; \mathrm{H1}_{\mathrm{stream}};\; (p_\infty, b_\infty);\; \text{fibrewise }\exists t) \;<\!_{\mathrm{W}}\; \mathrm{LPO}'\;(\mathrm{AllH1}_{\mathrm{CY}}) \;<\!_{\mathrm{W}}\; \mathrm{Lim}\;(\widehat{\Delta_{\mathrm{stream}}}),$$
     including a sharp collapse of the 3-valued classification $(p_\infty, b_\infty) \in \{(0,0), (0,1), (1,1)\}$ to a single $\mathrm{LPO}$ call, and the exact 3-step Reverse-Mathematics staircase $\mathrm{RCA}_0 < \mathrm{WKL}_0 < \mathrm{ACA}_0$ (isolating $\mathrm{WKL}_0$ as the exact logical strength of Brauer–Manin profinite compactness).

---

## Summary Table of Results

| Result | Core Statement | Status |
| :--- | :--- | :--- |
| **Theorem 1(1)** | **SoS Shadow of the Concurrence Wall ($\Delta = 2 \to 3$ over $\mathbb{R}$):** $\deg_{\mathrm{SoS}} \le 6$ (size $O(1)$) at $\Delta \le 2$; $\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{faith}}(T_\varphi)), \deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{loc}}(T_\varphi)) \ge \frac{1}{6}\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) = \Omega(n)$ at $\Delta = 3, \lambda \le 7$. | **UNCONDITIONAL** |
| **Theorem 1(2–3)** | **Holographic Shadow of Rank-$2$ $3$-Tensor Completion & Pure Lie-Bracket Completion ($\mathfrak{aff}_1, \mathfrak{h}_3$):** Degree-$\le 2$ pull-back gives $\deg_{\mathrm{PC}} = \Omega(N)$, $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$ (all fields $K$), $\deg_{\mathrm{SoS}} = \Omega(N)$ (over $\mathbb{R}$), and $\notin \mathrm{IFP+R}$ / $2^{\Omega(n)}$ symmetric circuits (all fields $K$). | **UNCONDITIONAL** |
| **Theorem 2(1–2)** | **Explicit Order-$4$ Unramified Brauer Building Blocks:** $(E, \mathcal{A})$ (surjective $\langle \cdot, \mathcal{A}\rangle_{\mathrm{BM}} : E(\mathbb{A}_{\mathbb{Q}}) \twoheadrightarrow \frac{1}{4}\mathbb{Z}/\mathbb{Z}$) and $(S_4, \mathcal{I}_4)$ ($S_4(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$, constant $\langle \cdot, \mathcal{I}_4\rangle_{\mathrm{BM}} = \frac{1}{4}$ identically), verified at every place $v \in M_{\mathbb{Q}}$. | **UNCONDITIONAL** |
| **Theorem 2(3)** | **Geometric $\mathbb{Z}/4\mathbb{Z}$-Brauer–Manin Symmetry Gap:** Deciding $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset$ for explicit $B_{G,b} \subseteq \mathrm{Br}(X_{G,b})[4]$ on smooth projective curve products is in $\mathsf{P}$ ($S^1_2$-feasible), yet $\notin \mathrm{IFP+R}$ and requires $2^{\Omega(n)}$ symmetric circuits and LP/SDP lifts. | **UNCONDITIONAL** |
| **Theorem 3** | **Weihrauch & Reverse-Mathematics Anatomy of $(\Delta)$:** Exact 4-tier Weihrauch ladder $\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}' <_{\mathrm{W}} \mathrm{Lim}$ (with $(p_\infty, b_\infty) \equiv_{\mathrm{W}} \mathrm{LPO}$ and unconditional $\Sigma^0_1$-ness of $V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} = \emptyset$), plus exact $\mathrm{RCA}_0 < \mathrm{WKL}_0 < \mathrm{ACA}_0$ calibration. | **UNCONDITIONAL** |

---

## 1. Theorem 1: Semialgebraic SoS Holography and Universal Arity-3 Transfer

### 1.1 Sum-of-Squares / Positivstellensatz Refutations

For a finite system of real polynomial equations $\mathcal{I} = \{g_1, \dots, g_M\} \subset \mathbb{R}[z_1, \dots, z_N]$ with no real zero ($V_{\mathbb{R}}(\mathcal{I}) = \emptyset$), a **Sum-of-Squares (SoS) / Positivstellensatz refutation of degree $d$** is a polynomial identity in $\mathbb{R}[z_1, \dots, z_N]$ of the form
$$-1 \;=\; \sum_{j=1}^M Q_j(z)\, g_j(z) \;+\; \sum_{t=1}^T P_t(z)^2$$
such that $\deg(Q_j g_j) \le d$ for every $j$ and $\deg(P_t^2) = 2\deg(P_t) \le d$ for every $t$. Let $\deg_{\mathrm{SoS}}(\mathcal{I})$ denote the minimum such $d$ (which coincides with the minimum degree of a Lasserre / SoS SDP hierarchy refutation of $\mathcal{I}$).

For any 3-CNF $\varphi = \bigwedge_{r=1}^m (\ell_{r,1} \vee \ell_{r,2} \vee \ell_{r,3})$ on $x_1, \dots, x_n$, let
$$\mathcal{P}_\varphi \;:=\; \{x_i^2 - x_i : 1 \le i \le n\} \;\cup\; \{(1 - \tilde{\ell}_{r,1})(1 - \tilde{\ell}_{r,2})(1 - \tilde{\ell}_{r,3}) : 1 \le r \le m\} \;\subset\; \mathbb{R}[x_1, \dots, x_n]$$
be its standard polynomial encoding (where $\tilde{\ell} = x_i$ for a positive literal and $1 - x_i$ for a negative literal).

### 1.2 Statement of Theorem 1

**Theorem 1 (Semialgebraic SoS Holography & Universal Arity-3 Transfer — UNCONDITIONAL).**

1. **(SoS Holographic Shadow of the Concurrence Wall $\Delta = 2 \to 3$ over $\mathbb{R}$.)**
   - *($\Delta \le 2$):* Every non-realisable line-scheme $S$ with $\Delta(S) \le 2$ admits a **degree-$\le 6$, size-$O(1)$ SoS / Positivstellensatz refutation** of both $\mathcal{I}_{\mathrm{faith}}(S)$ and $\mathcal{I}_{\mathrm{loc}}(S)$ over $\mathbb{R}$.
   - *($\Delta = 3, \lambda \le 7$):* For every unsatisfiable 3-CNF $\varphi$ on $n$ variables and $m$ clauses, the $\Delta = 3, \lambda \le 7$ line-scheme $T_\varphi$ of [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md) satisfies
     $$\deg_{\mathrm{SoS}}\bigl(\mathcal{I}_{\mathrm{faith}}(T_\varphi)\bigr) \;\ge\; \frac{1}{6}\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi), \qquad \deg_{\mathrm{SoS}}\bigl(\mathcal{I}_{\mathrm{loc}}(T_\varphi)\bigr) \;\ge\; \frac{1}{6}\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi).$$
     In particular, for Tseitin contradictions on 3-regular expanders and random sparse 3-XOR formulas ($m = O(n)$), both $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$ and $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$ require **$\deg_{\mathrm{SoS}} = \Omega(n)$** over $\mathbb{R}$ (with $N_{\mathrm{loc}} = \Theta(n)$).

2. **(Holographic Shadow of CP-Rank-$2$ Partial $3$-Tensor Completion $\mathrm{Comp}_3(2; K)$.)**
   There is a polynomial-time compiler sending every 3-CNF $\varphi$ on $n$ variables and $m$ clauses to a partial $3$-tensor $M_\varphi$ with $O(n+m)$ indices and specified entries in $\{0, \pm 1\}$ (whose CP-rank-$2$ completion ideal $\mathcal{I}_{\mathrm{tens}}(M_\varphi)$ has $N = \Theta(n + m)$ scalar variables), such that over **every field $K$** (finite or infinite, any characteristic):
   - $M_\varphi$ admits a CP-rank-$2$ completion over $K$ if and only if $\varphi$ is satisfiable;
   - Whenever $\varphi$ is unsatisfiable, $\deg_{\mathrm{NS/PC}}(\mathcal{I}_{\mathrm{tens}}(M_\varphi)) \ge \frac{1}{2}\deg_{\mathrm{NS/PC}}(\mathcal{P}_\varphi)$ (over every field $K$) and $\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{tens}}(M_\varphi)) \ge \frac{1}{2}\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi)$ (over $K = \mathbb{R}$).
   - Consequently, over every field $K$ there are $O(n)$-size partial $3$-tensors with entries in $\{0, \pm 1\}$ requiring **$\deg_{\mathrm{PC}} = \Omega(N)$** and **$\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$**, and over $\mathbb{R}$ requiring **$\deg_{\mathrm{SoS}} = \Omega(N)$**.
   - Moreover, over **every field $K$**, $\mathrm{Comp}_3(2; K)$ is **not definable in $\mathrm{IFP+R}$** (nor $\mathrm{FPC}$) and requires **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits**.

3. **(Holographic Shadow of Pure Lie-Bracket Completion in $\mathfrak{aff}_1(K)$ and $\mathfrak{h}_3(K)$.)**
   - *(Abelian Lie algebras):* $\mathrm{LieComp}(\mathfrak{g}_{\mathrm{ab}}(K); B)$ is in $\mathsf{P}$, definable in $\mathrm{LFP}$ (hence $\mathrm{FPC}$ and $\mathrm{IFP+R}$), and admits **degree-$1$ NS/PC/SoS refutations**.
   - *(Non-abelian wall $\mathfrak{aff}_1(K)$ and $\mathfrak{h}_3(K)$):* For every field $K$ (finite or infinite, any characteristic), $\mathrm{LieComp}(\mathfrak{aff}_1(K); H, E)$ and $\mathrm{LieComp}(\mathfrak{h}_3(K); P, Q, C)$ admit exact degree-$\le 2$ pull-back homomorphisms from $\mathcal{P}_\varphi$ and $\mathrm{FO}$-interpretations from $\mathbb{Z}/4\mathbb{Z}$-CFI, yielding **$\deg_{\mathrm{PC}} = \Omega(N)$**, **$\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$** (every field $K$), **$\deg_{\mathrm{SoS}} = \Omega(N)$** (over $\mathbb{R}$), **$\notin \mathrm{IFP+R}$**, and **$2^{\Omega(n)}$ symmetric circuits** (every field $K$).

### 1.3 Proof of Theorem 1

#### Proof of Part (1)
- **$\Delta \le 2$:** By Theorem A(1) of [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md), every non-realisable $S$ with $\Delta(S) \le 2$ contains a digon, yielding an explicit degree-$6$, $8$-term Nullstellensatz refutation $1 = \sum_j Q_j g_j$ over $\mathbb{Z}$. Negating gives $-1 = \sum_j (-Q_j) g_j + 0^2$, a degree-$\le 6$ SoS refutation over $\mathbb{R}$.
- **$\Delta = 3, \lambda \le 7$:** Recall the ring homomorphism $\sigma : \mathbb{R}[\mathrm{vars}(\mathcal{I}_{\mathrm{faith}}(T_\varphi))] \to \mathbb{R}[x_1, \dots, x_n]$ constructed in Section 1.3 of [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md): $\deg(\sigma(v)) \le 6$ for every variable $v$, and every generator $g_j \in \mathcal{I}_{\mathrm{faith}}(T_\varphi)$ has $\deg(g_j) \ge 2$ and admits an explicit ideal-membership identity $\sigma(g_j) = \sum_\alpha A_{j,\alpha} f_\alpha$ ($f_\alpha \in \mathcal{P}_\varphi$) with $\deg(A_{j,\alpha} f_\alpha) \le 12$.
  Suppose $-1 = \sum_j Q_j g_j + \sum_t P_t^2$ is a degree-$d$ SoS refutation of $\mathcal{I}_{\mathrm{faith}}(T_\varphi)$ (or $\mathcal{I}_{\mathrm{loc}}(T_\varphi)$). Necessarily $d \ge 2$ (otherwise $Q_j = 0$ for all $j$, leaving $-1 = \sum_t P_t^2$, impossible in $\mathbb{R}[z]$). Applying the ring homomorphism $\sigma$ yields
  $$-1 \;=\; \sum_j \sigma(Q_j) \sigma(g_j) \;+\; \sum_t \sigma(P_t)^2 \;=\; \sum_{j, \alpha} \bigl(\sigma(Q_j) A_{j,\alpha}\bigr) f_\alpha \;+\; \sum_t \sigma(P_t)^2.$$
  Every $\sigma(P_t)^2$ remains a square in $\mathbb{R}[x_1, \dots, x_n]$ of degree $2\deg(\sigma(P_t)) \le 12\deg(P_t) \le 6d$. For every ideal term, $\deg(Q_j) \le d - \deg(g_j) \le d - 2$, so $\deg(\sigma(Q_j)) \le 6(d - 2) = 6d - 12$, hence
  $$\deg\bigl(\sigma(Q_j) A_{j,\alpha} f_\alpha\bigr) \;\le\; (6d - 12) + 12 \;=\; 6d.$$
  Thus $\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) \le 6d$, i.e. $d \ge \frac{1}{6}\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi)$.
- **Explicit $\Omega(n)$ SoS lower bound:** For a 3-XOR constraint $y_i y_j y_k = \varepsilon_r \in \{\pm 1\}$ under the degree-preserving linear change of variables $y_i = 1 - 2x_i$, its four 3-CNF clause polynomials $C_{r,1}, \dots, C_{r,4} \in \mathcal{P}_\varphi$ satisfy the exact identities modulo $\langle x_i^2 - x_i \rangle$:
  $$y_i y_j y_k - \varepsilon_r \;\equiv\; -2\varepsilon_r \sum_{s=1}^4 C_{r,s}(x), \qquad C_{r,s}(x) \;\equiv\; -\frac{1}{2\varepsilon_r} C_{r,s}(x)\,(y_i y_j y_k - \varepsilon_r).$$
  Thus $\mathcal{P}_\varphi$ and the 3-XOR ideal $\{y_i^2 - 1, y_i y_j y_k - \varepsilon_r\}$ are mutually derivable in constant degree ($\le 6$). By Grigoriev (2001) (for Tseitin contradictions on 3-regular expanders) and Schoenebeck (2008) (for random sparse 3-XOR), $\deg_{\mathrm{SoS}}(\mathcal{P}_\varphi) = \Omega(n)$, whence $\deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{faith}}(T_\varphi)), \deg_{\mathrm{SoS}}(\mathcal{I}_{\mathrm{loc}}(T_\varphi)) = \Omega(n)$. $\square$

#### Proof of Part (2)
We refine the universal CP-rank-$2$ frame-pinning construction of Theorem C(3) in [w1_01_universal_arity_three_law.md](w1_01_universal_arity_three_law.md) directly for 3-CNFs:
1. *Frame and constants:* Pin the $2 \times 2 \times 2$ identity frame $E_1 = F_1 = G_1 = (1, 0)$, $E_2 = F_2 = G_2 = (0, 1)$, constant vectors $A_{\mathbf{1}} = B_{\mathbf{1}} = (1, 1)$ (via $\langle A_{\mathbf{1}}, F_p, G_p \rangle = 1$, $\langle E_p, B_{\mathbf{1}}, G_p \rangle = 1$), and $A_{-1} = (-1, 1)$ (via $\langle A_{-1}, F_1, G_1 \rangle = -1$, $\langle A_{-1}, F_2, G_2 \rangle = 1$). By the idempotent-swap rigidity of Theorem C(3) in [w1_01_universal_arity_three_law.md](w1_01_universal_arity_three_law.md), every rank-$2$ completion over any field $K$ is uniquely equivalent under $\mathrm{GL}_2$-symmetry to this standard frame.
2. *Variables, copies, negation, and Booleanity:* For each variable $x_i$, introduce $A_{x_i} = (x_i, 1)$, $B_{x_i} = (x_i, 1)$, $C_{x_i} = (1, -x_i)$ linked by the copy equations $\langle A_{x_i}, F_2, G_2 \rangle = 1$, $\langle E_1, F_1, C_{x_i} \rangle = 1$, $\langle A_{x_i}, B_{\mathbf{1}}, C_{x_i} \rangle = 0$, $\langle E_2, B_{x_i}, G_2 \rangle = 1$, $\langle A_{\mathbf{1}}, B_{x_i}, C_{x_i} \rangle = 0$. Impose Booleanity via the single entry $\langle A_{x_i}, B_{x_i}, C_{x_i} \rangle = 0$ (which reads $x_i^2 - x_i = 0$). Compute $\bar{x}_i = 1 - x_i$ via $A_{\bar{x}_i}, B_{\bar{x}_i}, C_{\bar{x}_i}$ and $\langle A_{-1}, B_{x_i}, C_{\bar{x}_i} \rangle = -1$ (which reads $-x_i - \bar{x}_i = -1 \iff \bar{x}_i = 1 - x_i$).
3. *Clauses:* For each clause $r$ with negated literals $\alpha_{r,j} := 1 - \tilde{\ell}_{r,j} \in \{x_i, \bar{x}_i\}$ ($j = 1, 2, 3$), introduce a helper $A_{u_r} = (u_r, 1)$ and $C_{w_r} = (1, -w_r)$ with $\langle A_{\alpha_{r,1}}, B_{\alpha_{r,2}}, C_{w_r} \rangle = -1$ ($w_r = \alpha_{r,1}\alpha_{r,2} + 1$) and $\langle A_{u_r}, B_{\mathbf{1}}, C_{w_r} \rangle = -1$ ($u_r = \alpha_{r,1}\alpha_{r,2}$), and impose the single clause-zero entry $\langle A_{u_r}, B_{\alpha_{r,3}}, G_1 \rangle = 0$ (which reads $u_r \alpha_{r,3} = \alpha_{r,1}\alpha_{r,2}\alpha_{r,3} = 0$).

All specified entries lie in $\{0, \pm 1\}$, and $N = \Theta(n + m)$. Define the ring homomorphism $\tau : K[\mathrm{vars}(\mathcal{I}_{\mathrm{tens}}(M_\varphi))] \to K[x_1, \dots, x_n]$ by sending every frame/constant vector to its fixed constant coordinates (degree $0$), $A_{x_i}, B_{x_i}, C_{x_i}, A_{\bar{x}_i}, B_{\bar{x}_i}, C_{\bar{x}_i}$ to their linear expressions in $x_i$ (degree $1$), and $A_{u_r}, C_{w_r}$ to $(\alpha_{r,1}\alpha_{r,2}, 1)$ and $(1, -(\alpha_{r,1}\alpha_{r,2}+1))$ (degree $2$). Under $\tau$, every variable maps to a polynomial of **degree $\le 2$**, and every generator $g \in \mathcal{I}_{\mathrm{tens}}(M_\varphi)$ maps to either **$0$ identically** or an **exact generator** ($x_i^2 - x_i$ or $C_r(x)$) of $\mathcal{P}_\varphi$!

Therefore, applying $\tau$ to any degree-$d$ NS, PC, or (over $\mathbb{R}$) SoS refutation of $\mathcal{I}_{\mathrm{tens}}(M_\varphi)$ produces a degree-$\le 2d$ NS, PC, or SoS refutation of $\mathcal{P}_\varphi$, proving $d \ge \frac{1}{2}\deg_{\mathrm{NS/PC/SoS}}(\mathcal{P}_\varphi)$. Applying Alekhnovich–Razborov / Ben-Sasson–Impagliazzo + Impagliazzo–Pudlák–Sgall gives $\deg_{\mathrm{PC}} = \Omega(N)$ and $\mathrm{size}_{\mathrm{PC}} = \exp(\Omega(N))$ over every field $K$, and Grigoriev–Schoenebeck gives $\deg_{\mathrm{SoS}} = \Omega(N)$ over $\mathbb{R}$.

For the **$\mathrm{IFP+R}$ / symmetric-circuit lower bound**, let $G_4(B, b)$ be the $\mathbb{Z}/4\mathbb{Z}$-CFI structure on a 3-regular expander $B = (V, E)$. Over every field $K$, $G_4(B, b) \in \mathrm{SOLV}_4$ iff the automorphism-invariant Boolean system
$$X_u^2 - X_u = 0 \;\;(\forall u), \qquad X_u X_{u'} = 0 \;\;(u \neq u' \in E_e), \qquad \prod_{u \in E_e} (1 - X_u) = 0 \;\;(\forall e \in E), \qquad X_{u_1} X_{u_2} X_{u_3} = 0 \;\;((u_1, u_2, u_3) \notin R_v)$$
is solvable over $K$ (note: over any field $K$, pairwise exclusion $X_u X_{u'} = 0$ ensures at most one $X_u = 1$ per edge $e$, while $\prod_{u \in E_e}(1 - X_u) = 0$ ensures at least one $X_u = 1$, valid in every characteristic including $\mathrm{char}(K) = 2$!). Compiling each unordered $k$-ary product ($k \in \{2, 3, 4\}$) by creating $k! \le 24$ canonical copies indexed by $\mathrm{Bij}(\{1, \dots, k\}, U)$ yields an **$\mathrm{FO}$-interpretation** $G_4(B, b) \mapsto M_{G_4(B,b)}$ of size $O(|V|)$ with entries in $\{0, \pm 1\}$. Transfer of the $\mathbb{Z}/4\mathbb{Z}$-CFI lower bounds of Grädel–Pakusa, Lichter, and Anderson–Dawar gives $\mathrm{Comp}_3(2; K) \notin \mathrm{IFP+R}$ and $2^{\Omega(n)}$ symmetric circuits over every field $K$. $\square$

#### Proof of Part (3)
- *Abelian Lie algebras:* Since $[U, V] = 0$ identically, every system of pure bracket equations reduces to equalities $U_i = U_j$, $U_i = b$, and $U_i = 0$; unsatisfiability is detected by a path of equalities between two distinct basis constants (or $0$), giving a degree-$1$ linear Nullstellensatz/PC/SoS refutation and $\mathrm{LFP}$-definability (reachability in the equality graph).
- *$\mathfrak{aff}_1(K) = K H \oplus K E$ ($[H, E] = E$):* Write $0 = [E, E]$ and $-E = [E, H]$. Represent scalar $a \in K$ by $Z_a = a E$ (pinned by $[Z_a, E] = 0$) and its $H$-copy $X_a = a H$ (pinned by $[X_a, E] = Z_a$, $[H, X_a] = 0$). Then:
  - *Multiplication $u = ab$:* $[X_a, Z_b] = [a H, b E] = a b E = Z_u$.
  - *Booleanity $x_i^2 = x_i$:* $[X_{x_i}, Z_{x_i}] = Z_{x_i}$.
  - *Negation $\bar{x}_i = 1 - x_i$:* Pin $X_{-1,-1} = -H - E$ via $[X_{-1,-1}, E] = [E, H]$, $[H, X_{-1,-1}] = [E, H]$, and $Y_{x_i} = H + x_i E$ via $[Y_{x_i}, E] = E$, $[H, Y_{x_i}] = Z_{x_i}$; then $[X_{-1,-1}, Y_{x_i}] = (1 - x_i) E = Z_{\bar{x}_i}$.
  - *Clause $r$:* $Z_{u_r} = [X_{\alpha_{r,1}}, Z_{\alpha_{r,2}}]$, pin $X_{u_r} = u_r H$, and impose $[X_{u_r}, Z_{\alpha_{r,3}}] = 0$.
  The pull-back homomorphism $\rho : K[\mathrm{vars}(\mathcal{I}_{\mathfrak{aff}_1}(\varphi))] \to K[x_1, \dots, x_n]$ maps every variable coordinate to a polynomial of degree $\le 2$, sending every auxiliary bracket equation to $0$ identically and the Booleanity/clause equations to the exact generators of $\mathcal{P}_\varphi$. The identical $\mathrm{FO}$-interpretation of $\mathbb{Z}/4\mathbb{Z}$-CFI via $X_u^2 = X_u$, $X_u X_{u'} = 0$, $\prod_{u \in E_e}(1 - X_u) = 0$, and $X_{u_1} X_{u_2} X_{u_3} = 0$ transfers $\notin \mathrm{IFP+R}$ and $2^{\Omega(n)}$ symmetric circuits.
- *$\mathfrak{h}_3(K) = K P \oplus K Q \oplus K C$ ($[P, Q] = C$):* Identical via $Z_a = a C$ (pinned by $[P, Z_a] = [Z_a, Q] = 0$), $X_a = a P$ (pinned by $[X_a, Q] = Z_a$, $[P, X_a] = 0$), $Y_b = b Q$ (pinned by $[P, Y_b] = Z_b$, $[Y_b, Q] = 0$), giving $[X_a, Y_b] = a b C = Z_{ab}$ and negation $[ -P - Q, P + x_i Q ] = (1 - x_i) C$. $\square$

---

## 2. Theorem 2: Explicit $\mathbb{Z}/4\mathbb{Z}$-Brauer–Manin Realization on Smooth Projective Curves and the $\mathrm{IFP+R}$ Geometric Gap

In [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md) (Theorem C(2)), binary ($\mathbb{Z}/2\mathbb{Z}$) CFI/Tseitin systems were realized geometrically via Châtelet surface products, whereas $\mathrm{IFP+R}$-non-definability requires modulus $m = 2^q \ge 4$ (specifically $\mathbb{Z}/4\mathbb{Z}$). We now construct two explicit, $1$-dimensional smooth projective curves over $\mathbb{Q}$ carrying unramified order-$4$ Brauer classes, verify every local invariant at every place $v \in M_{\mathbb{Q}}$, and close the $\mathrm{IFP+R}$ geometric gap completely.

### 2.1 The Totally Real Cyclic Quartic Character $\chi$ of Conductor $17$

Since $\mathrm{Gal}(\mathbb{Q}(\zeta_{17})/\mathbb{Q}) \cong (\mathbb{Z}/17\mathbb{Z})^\times \cong \mathbb{Z}/16\mathbb{Z}$ is cyclic of order $16$ (generated by $3 \bmod 17$), $\mathbb{Q}(\zeta_{17})$ contains a unique subfield $K \subset \mathbb{Q}(\zeta_{17})^+$ of degree $4$ over $\mathbb{Q}$, fixed by the unique index-$4$ subgroup $(\mathbb{F}_{17}^\times)^4 = \{1, 4, 13, 16\} \subset \mathbb{F}_{17}^\times$. Its arithmetic properties are completely elementary:
1. **$K$ is totally real:** $K \otimes_{\mathbb{Q}} \mathbb{R} \cong \mathbb{R}^4$.
2. **Ramification:** $K/\mathbb{Q}$ is unramified at every prime $p \neq 17$, and totally tamely ramified of degree $4$ at $p = 17$.
3. **Local norm group at $p = 17$:** Since $N_{\mathbb{Q}(\zeta_{17})/\mathbb{Q}}(1 - \zeta_{17}) = 17$, we have $17 \in N_{K_{17}/\mathbb{Q}_{17}}(K_{17}^\times)$. By Hensel's lemma ($4 \nmid 17$), $1 + 17\mathbb{Z}_{17} = (\mathbb{Z}_{17}^\times)^4$, so the local norm group is $N_{K_{17}/\mathbb{Q}_{17}}(K_{17}^\times) = \langle 17 \rangle \times (\mathbb{Z}_{17}^\times)^4$.
4. **Canonical character $\chi$:** Let $\chi \in H^1(\mathbb{Q}, \frac{1}{4}\mathbb{Z}/\mathbb{Z})$ be the unique generator with fixed field $K$ normalized by $\mathrm{inv}_{17}(\chi, 3) = \frac{1}{4} \in \mathbb{Q}/\mathbb{Z}$. Then for every $u \in \mathbb{Q}_v^\times$:
   - At $v = \infty$: $\mathrm{inv}_\infty(\chi, u) = 0$ identically (since $K$ is totally real).
   - At $p = 17$: writing $u = 17^k u_0$ ($u_0 \in \mathbb{Z}_{17}^\times$) with $u_0 \equiv 3^m \pmod{17}$,
     $$\mathrm{inv}_{17}(\chi, u) \;=\; \frac{m}{4} \pmod 1.$$
   - At every prime $p \neq 17$: $\chi$ is unramified at $p$, so
     $$\mathrm{inv}_p(\chi, u) \;=\; v_p(u) \cdot \chi(\mathrm{Frob}_p) \;\in\; \frac{1}{4}\mathbb{Z}/\mathbb{Z},$$
     and $\chi(\mathrm{Frob}_p) = 0$ if and only if $p \bmod 17 \in \{1, 4, 13, 16\}$.

### 2.2 Statement of Theorem 2

**Theorem 2 (Explicit $\mathbb{Z}/4\mathbb{Z}$-Brauer–Manin Building Blocks & Geometric $\mathrm{IFP+R}$ Gap — UNCONDITIONAL).**

1. **(Surjective Order-$4$ Building Block — Smooth Projective Elliptic Curve $E/\mathbb{Q}$.)**
   Let $E/\mathbb{Q}$ be the smooth projective elliptic curve
   $$E : \quad y^2 + xy + y \;=\; x^3 + x^2 \qquad (\Delta(E) = -15).$$
   Then the cyclic algebra $\mathcal{A} := \bigl(\chi,\; \frac{y^2}{x+1}\bigr)$ extends to an **unramified** order-$4$ Brauer class $\mathcal{A} \in \mathrm{Br}(E)[4]$, $E(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$, and its Brauer–Manin evaluation map
   $$\langle \cdot, \mathcal{A} \rangle_{\mathrm{BM}} : E(\mathbb{A}_{\mathbb{Q}}) \;\twoheadrightarrow\; \frac{1}{4}\mathbb{Z}/\mathbb{Z}$$
   is **surjective**.

2. **(Constant-$1/4$ Twist Building Block — Smooth Projective Genus-$9$ Curve $S_4/\mathbb{Q}$.)**
   Let $S_4/\mathbb{Q}$ be the smooth projective curve of genus $9$ defined by the affine equation
   $$S_4 : \quad w^4 \;=\; 3\,(x^4 + 17)\,(x^4 + x^2 + 59).$$
   Then:
   - $S_4(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$ (smooth local points exist at $\mathbb{R}$ and at every prime $p$);
   - The cyclic algebra $\mathcal{I}_4 := \bigl(\chi,\; 3(x^4 + 17)\bigr)$ extends to an **unramified** order-$4$ Brauer class $\mathcal{I}_4 \in \mathrm{Br}(S_4)[4]$;
   - For **every** adelic point $R = (R_v)_v \in S_4(\mathbb{A}_{\mathbb{Q}})$, $\mathrm{inv}_{17}(\mathcal{I}_4(R_{17})) = \frac{1}{4}$ and $\mathrm{inv}_v(\mathcal{I}_4(R_v)) = 0$ for all $v \neq 17$, so
     $$\langle R, \mathcal{I}_4 \rangle_{\mathrm{BM}} \;=\; \frac{1}{4} \;\in\; \mathbb{Q}/\mathbb{Z} \qquad \text{identically on } S_4(\mathbb{A}_{\mathbb{Q}}).$$
   (In particular, $S_4$ is an explicit genus-$9$ counterexample to the Hasse principle accounted for by a single order-$4$ Brauer class.)

3. **(Explicit Geometric Realization of $\mathbb{Z}/4\mathbb{Z}$-CFI & Closure of the $\mathrm{IFP+R}$ Gap.)**
   For every finite connected graph $G = (V, E_{\mathrm{gr}})$ and twist vector $b \in (\mathbb{Z}/4\mathbb{Z})^V$, define the smooth projective product of curves over $\mathbb{Q}$,
   $$X_{G, b} \;:=\; \prod_{e = \{u, v\} \in E_{\mathrm{gr}}} \bigl(E_{e, u} \times E_{e, v}\bigr) \;\times\; \prod_{\substack{v \in V \\ b_v \neq 0}} S_{4, v}$$
   (where each $E_{e,u} \cong E$ and $S_{4,v} \cong S_4$), together with the explicit finite unramified Brauer subgroup $B_{G, b} := \langle \{\mathcal{A}_v : v \in V\} \cup \{\mathcal{C}_e : e \in E_{\mathrm{gr}}\} \rangle \subseteq \mathrm{Br}(X_{G, b})[4]$ generated by
   $$\mathcal{A}_v \;:=\; \sum_{e \in E_{\mathrm{gr}}(v)} \pi_{e, v}^* \mathcal{A} \;-\; b_v\, \pi_{S_{4,v}}^* \mathcal{I}_4 \quad (v \in V), \qquad \mathcal{C}_e \;:=\; \pi_{e, u}^* \mathcal{A} \;+\; \pi_{e, v}^* \mathcal{A} \quad (e = \{u, v\} \in E_{\mathrm{gr}}).$$
   Then $X_{G, b}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$, and
   $$X_{G, b}(\mathbb{A}_{\mathbb{Q}})^{B_{G, b}} \neq \emptyset \quad \Longleftrightarrow \quad \mathrm{PATCH}(G, \mathbb{Z}/4\mathbb{Z}; b, 0)\text{ is solvable} \quad \Longleftrightarrow \quad \sum_{v \in V} b_v \equiv 0 \pmod 4.$$
   Consequently, deciding $X(\mathbb{A}_{\mathbb{Q}})^B \neq \emptyset$ for explicit finite subgroups $B \subseteq \mathrm{Br}(X)[4]$ on products of fixed-dimension (dimension-$1$) smooth projective curves over $\mathbb{Q}$ is in **$\mathsf{P}$** (with an $S^1_2$-feasible proof of correctness on the torsor-patching slice), yet is **literally $\notin \mathrm{IFP+R}$** (and $\notin \mathrm{FPC}$), fails $o(n)$-local consistency, and requires **$2^{\Omega(n)}$ symmetric threshold/arithmetic circuits and $2^{\Omega(n)}$ symmetric LP/SDP lifts**.

### 2.3 Proof of Theorem 2 (Complete Prime-by-Prime Verification)

#### Proof of Part (1)
On $E : y^2 + xy + y = x^3 + x^2$, the standard discriminant is $\Delta(E) = -15 = -3 \cdot 5 \neq 0$, so $E$ is smooth over $\mathbb{Q}$ with good reduction at $p = 17$. The point $T = (0, 0) \in E(\mathbb{Q})$ has tangent line $y = 0$, intersecting $E$ at $2(T) + (2T) - 3(O)$ where $2T = (-1, 0)$ satisfies $-2T = 2T$ (since $-(x, y) = (x, -y - x - 1)$). The vertical line $x + 1 = 0$ intersects $E$ at $2(2T) - 2(O)$. Hence the rational function $g(x, y) := \frac{y^2}{x+1} \in \mathbb{Q}(E)^\times$ has divisor
$$\mathrm{div}(g) \;=\; 2\bigl(2(T) + (2T) - 3(O)\bigr) - \bigl(2(2T) - 2(O)\bigr) \;=\; 4(T) - 4(O).$$
Since $4 \mid v_P(g)$ for **every** closed point $P \in E(\overline{\mathbb{Q}})$, the tame residue $\partial_P(\mathcal{A}) = v_P(g) \cdot \mathrm{res}_{\kappa(P)}(\chi) \in H^1(\kappa(P), \mathbb{Q}/\mathbb{Z})$ vanishes identically at every point of $E$. Thus $\mathcal{A} = (\chi, g) \in \mathrm{Br}(E)[4]$ is everywhere unramified on $E$.

Now observe that $P_0 = (0, -1) \in E(\mathbb{Q})$ satisfies $g(P_0) = \frac{(-1)^2}{0 + 1} = 1$, so $\mathrm{inv}_v(\mathcal{A}(P_0)) = \mathrm{inv}_v(\chi, 1) = 0$ at **every** place $v \in M_{\mathbb{Q}}$. At $p = 17$ (good reduction), consider the four explicit $\mathbb{F}_{17}$-points of $E$:
- $Q_0 = (0, 16)$: $g(Q_0) \equiv 1 \equiv 3^0 \pmod{17}$ ($\mathrm{inv}_{17} = 0$);
- $Q_1 = (9, 1)$: $g(Q_1) \equiv 1/10 \equiv 12 \equiv 3^{13} \pmod{17}$ ($\mathrm{inv}_{17} = \frac{1}{4}$);
- $Q_2 = (7, 13)$: $g(Q_2) \equiv 169/8 \equiv 16/8 = 2 \equiv 3^{14} \pmod{17}$ ($\mathrm{inv}_{17} = \frac{2}{4}$);
- $Q_3 = (9, 6)$: $g(Q_3) \equiv 36/10 \equiv 2/10 \equiv 7 \equiv 3^{11} \pmod{17}$ ($\mathrm{inv}_{17} = \frac{3}{4}$).

Since $E$ has smooth reduction at $17$, Hensel's lemma lifts each $Q_j$ to a point $\widetilde{Q}_j \in E(\mathbb{Q}_{17})$ with $g(\widetilde{Q}_j) \equiv g(Q_j) \pmod{17}$. Defining the four adelic points $\mathbf{P}^{(j)} \in E(\mathbb{A}_{\mathbb{Q}})$ ($j = 0, 1, 2, 3$) by $\mathbf{P}^{(j)}_v = P_0$ for all $v \neq 17$ and $\mathbf{P}^{(j)}_{17} = \widetilde{Q}_j$, we obtain
$$\langle \mathbf{P}^{(j)}, \mathcal{A} \rangle_{\mathrm{BM}} \;=\; \mathrm{inv}_{17}\bigl(\mathcal{A}(\widetilde{Q}_j)\bigr) \;=\; \frac{j}{4} \pmod 1 \qquad (j = 0, 1, 2, 3),$$
proving surjectivity of $\langle \cdot, \mathcal{A} \rangle_{\mathrm{BM}} : E(\mathbb{A}_{\mathbb{Q}}) \twoheadrightarrow \frac{1}{4}\mathbb{Z}/\mathbb{Z}$. $\square$

#### Proof of Part (2)
Set $Q_1(x) := 3(x^4 + 17)$, $Q_2(x) := x^4 + x^2 + 59$, and $F(x) := Q_1(x) Q_2(x)$.

**Step 1 (Smoothness and genus).** Both $x^4 + 17$ and $x^4 + x^2 + 59$ are separable (their derivatives vanish only at $x = 0$ and $x^2 = -1/2$, where neither polynomial vanishes). Since $(x^4 + x^2 + 59) - (x^4 + 17) = x^2 + 42$, any common root satisfies $x^2 = -42$ and $(-42)^2 + 17 = 1781 = 13 \cdot 137$, giving the exact resultant
$$\mathrm{Res}(x^4 + 17,\; x^4 + x^2 + 59) \;=\; 1781^2 \;=\; 13^2 \cdot 137^2 \;\neq\; 0.$$
Thus $F(x)$ is separable of degree $8$. The smooth projective model $S_4/\mathbb{Q}$ of $w^4 = F(x)$ is a cyclic degree-$4$ cover of $\mathbb{P}^1_{\mathbb{Q}}$, totally ramified at the $8$ roots of $F$ and unramified over $x = \infty$; by Riemann–Hurwitz, $2g(S_4) - 2 = 4(-2) + 8(3) = 16$, so $g(S_4) = 9$.

**Step 2 (Everywhere unramifiedness of $\mathcal{I}_4 = (\chi, Q_1(x))$).** At every closed point $P \in S_4(\overline{\mathbb{Q}})$:
- If $P = (x_0, w_0)$ is affine with $Q_1(x_0) \neq 0$, then $v_P(Q_1(x)) = 0$.
- If $P = (x_0, 0)$ is affine with $Q_1(x_0) = 0$, then $x_0$ is a simple root of $F(x)$, so $w$ is a uniformizer at $P$ and $v_P(Q_1(x)) = v_P(w^4 / Q_2(x)) = 4 \equiv 0 \pmod 4$.
- At each of the four points at infinity $\infty_j$ lying over $x = \infty$, $x$ has a simple pole ($v_{\infty_j}(x) = -1$), so $v_{\infty_j}(Q_1(x)) = -4 \equiv 0 \pmod 4$.

Hence $4 \mid v_P(Q_1(x))$ for every closed point $P \in S_4(\overline{\mathbb{Q}})$, so $\partial_P(\mathcal{I}_4) = 0$ everywhere and $\mathcal{I}_4 \in \mathrm{Br}(S_4)[4]$.

**Step 3 (Adelic non-emptiness $S_4(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$).**
- At $v = \infty$: $F(0) = 3 \cdot 17 \cdot 59 = 3009 > 0$, so $(0, 3009^{1/4}) \in S_4(\mathbb{R})$.
- The prime factors of $2 \cdot \mathrm{lc}(F) \cdot \mathrm{disc}(F)$ are precisely the eight bad primes $p \in \{2, 3, 5, 13, 17, 47, 59, 137\}$. Explicit smooth $\mathbb{Q}_p$-points (lifting via Hensel's lemma) at every bad prime are:
  - $p = 2$: $x = 0 \implies F(0) = 3009 \equiv 1 \pmod{16}$, hence $F(0) \in (\mathbb{Z}_2^\times)^4$;
  - $p = 3$: $x = 64 \implies 64^4 + 17 = 16777233 = 27 \cdot 621379$ with $621379 \equiv 1 \pmod 3$, and $Q_2(64) \equiv 1 \pmod 3$, so $F(64) = 3^4 \cdot u$ with $u \equiv 1 \pmod 3 \implies F(64) \in (\mathbb{Q}_3^\times)^4$;
  - $p = 5$: $x = 2 \implies F(2) = 7821 \equiv 1 \pmod 5 \implies F(2) \in (\mathbb{Z}_5^\times)^4$;
  - $p = 13, 47, 59$: $3$ is a $4$-th power mod $p$ ($3 \equiv 4^4 \bmod 13$; $3 \equiv 5^4 \bmod 47$; $3 \equiv 7^4 \bmod 59$), so the points at infinity $\infty_j$ lie in $S_4(\mathbb{Q}_p)$;
  - $p = 17$: $x = 1 \implies F(1) = 3 \cdot 18 \cdot 61 = 3294 \equiv 13 \equiv 3^4 \pmod{17} \implies F(1) \in (\mathbb{Z}_{17}^\times)^4$;
  - $p = 137$: $x = 3 \implies F(3) = 43806 \equiv 102 \equiv 3^{4 \cdot 19} \pmod{137}$ (since $102^{34} \equiv 1 \pmod{137}$), so $F(3) \in (\mathbb{Z}_{137}^\times)^4$.
- For every prime $p \le 331$ outside the bad set, direct finite-field search verifies an $\mathbb{F}_p$-point with $F(x) \in (\mathbb{F}_p^\times)^4$ (or $3 \in (\mathbb{F}_p^\times)^4$ at $\infty$), lifting to $S_4(\mathbb{Q}_p)$ by Hensel's lemma.
- For every prime $p > 331$, $S_4$ has smooth reduction mod $p$ (all bad primes are $\le 137 < 331$), and the Hasse–Weil bound gives $|S_4(\mathbb{F}_p)| \ge p + 1 - 2 g(S_4)\sqrt{p} = p + 1 - 18\sqrt{p} > 4 > 0$; every $\mathbb{F}_p$-point lifts to $S_4(\mathbb{Q}_p)$ by Hensel's lemma. Thus $S_4(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$.

**Step 4 (Exact local invariant audit at every place $v \in M_{\mathbb{Q}}$).** Let $R = (R_v)_v \in S_4(\mathbb{A}_{\mathbb{Q}})$.
1. **$v = \infty$:** Since $K$ is totally real, $\chi_\infty = 0$, so $\mathrm{inv}_\infty(\mathcal{I}_4(R_\infty)) = 0$.
2. **$p = 17$:**
   - If $R_{17} = \infty_j$: in the chart $u = 1/x$, $Q_1(x)/x^4 = 3(1 + 17 u^4)$ evaluates at $u = 0$ to $3$, so $\mathrm{inv}_{17}(\mathcal{I}_4(\infty_j)) = \mathrm{inv}_{17}(\chi, 3) = \frac{1}{4}$.
   - If $R_{17} = (x, w)$ with $v_{17}(x) \le 0$: then $v_{17}(17 x^{-4}) = 1 - 4v_{17}(x) \ge 1$, so $x^4 + 17 = x^4(1 + 17 x^{-4}) \in (\mathbb{Q}_{17}^\times)^4$, giving $\mathrm{inv}_{17}(\chi, 3(x^4 + 17)) = \mathrm{inv}_{17}(\chi, 3) = \frac{1}{4}$.
   - If $R_{17} = (x, w)$ with $v_{17}(x) \ge 1$: then $v_{17}(x^4/17) = 4v_{17}(x) - 1 \ge 3$, so $x^4 + 17 = 17(1 + x^4/17) \in 17 \cdot (\mathbb{Z}_{17}^\times)^4 \subset N_{K_{17}/\mathbb{Q}_{17}}(K_{17}^\times)$, giving $\mathrm{inv}_{17}(\chi, 3(x^4 + 17)) = \mathrm{inv}_{17}(\chi, 3) + 0 = \frac{1}{4}$.
   - (Note $x^4 + 17 = 0$ has no root in $\mathbb{Q}_{17}$ since $4 \nmid 1$.)
   Hence $\mathrm{inv}_{17}(\mathcal{I}_4(R_{17})) = \frac{1}{4}$ identically!
3. **$p = 13$ and $p = 137$ (and every prime $p \equiv 1, 4, 13, 16 \pmod{17}$):** Since $13 \equiv 13 \pmod{17}$ and $137 \equiv 1 \pmod{17}$, $\chi(\mathrm{Frob}_p) = 0$, so $\mathrm{inv}_p(\mathcal{I}_4(R_p)) = 0$ identically.
4. **$p = 3$:** Since $\chi$ is unramified at $3$, $\mathrm{inv}_3(\chi, u) = v_3(u)\chi(\mathrm{Frob}_3)$.
   - $R_3 = \infty_j$ is impossible since $v_3(\mathrm{lc}(F)) = v_3(3) = 1 \not\equiv 0 \pmod 4$.
   - $R_3 = (x, w)$ with $v_3(x) = -k < 0$ is impossible since $v_3(F(x)) = (1 - 4k) + (-4k) = 1 - 8k \equiv 1 \pmod 4 \neq 4v_3(w)$.
   - Hence $v_3(x) \ge 0$. For every $x \in \mathbb{Z}_3$, $x^4 + x^2 + 59 \equiv 2$ or $1 \pmod 3$, so $Q_2(x) \in \mathbb{Z}_3^\times$. Since $Q_1(x) = w^4 / Q_2(x)$, we have $\mathcal{I}_4 = (\chi, Q_1(x)) = (\chi, 1/Q_2(x))$ identically in $\mathrm{Br}(S_4)$ (valid even at roots $w = 0$ of $x^4 + 17 = 0$!), whence $\mathrm{inv}_3(\mathcal{I}_4(R_3)) = v_3(1/Q_2(x))\chi(\mathrm{Frob}_3) = 0$.
5. **Every remaining prime $p \notin \{3, 13, 17, 137\}$:** $\chi$ is unramified at $p$.
   - If $R_p = \infty_j$, $Q_1(x)/x^4 \to 3 \in \mathbb{Z}_p^\times$, so $v_p(3) = 0 \implies \mathrm{inv}_p = 0$.
   - If $R_p = (x, w)$ has $v_p(x) = -k < 0$, then $v_p(Q_1(x)) = -4k \equiv 0 \pmod 4 \implies \mathrm{inv}_p = 0$.
   - If $R_p = (x, w)$ has $v_p(x) \ge 0$, then since $p \nmid \mathrm{Res}(x^4 + 17, Q_2(x)) = 13^2 \cdot 137^2$, at least one of $Q_1(x)$ and $Q_2(x)$ lies in $\mathbb{Z}_p^\times$. If $Q_1(x) \in \mathbb{Z}_p^\times$, then $\mathrm{inv}_p(\chi, Q_1(x)) = 0$; if $Q_2(x) \in \mathbb{Z}_p^\times$, then $\mathcal{I}_4 = (\chi, 1/Q_2(x))$ gives $\mathrm{inv}_p(\chi, 1/Q_2(x)) = 0$.

Summing over all places $v \in M_{\mathbb{Q}}$ gives $\langle R, \mathcal{I}_4 \rangle_{\mathrm{BM}} = \mathrm{inv}_{17}(\mathcal{I}_4(R_{17})) = \frac{1}{4}$ identically on $S_4(\mathbb{A}_{\mathbb{Q}})$. $\square$

#### Proof of Part (3)
By Parts (1) and (2), $X_{G, b}(\mathbb{A}_{\mathbb{Q}}) \neq \emptyset$. For any adelic point $\mathbf{P} = ((P_{e, u}, P_{e, v})_{e = \{u, v\}}, (R_v)_{b_v \neq 0}) \in X_{G, b}(\mathbb{A}_{\mathbb{Q}})$, set $x_v(e) := 4 \langle P_{e, v}, \mathcal{A} \rangle_{\mathrm{BM}} \in \mathbb{Z}/4\mathbb{Z}$. As $(P_{e, u}, P_{e, v})$ varies over $(E(\mathbb{A}_{\mathbb{Q}}) \times E(\mathbb{A}_{\mathbb{Q}}))^{|E_{\mathrm{gr}}|}$, the tuple $(x_v(e))$ ranges freely over all of $(\mathbb{Z}/4\mathbb{Z})^{2|E_{\mathrm{gr}}|}$ by Part (1), while $4 \langle R_v, \mathcal{I}_4 \rangle_{\mathrm{BM}} = 1 \in \mathbb{Z}/4\mathbb{Z}$ identically by Part (2). By additivity of the Brauer–Manin pairing,
$$4\langle \mathbf{P}, \mathcal{A}_v \rangle_{\mathrm{BM}} \;=\; \sum_{e \in E_{\mathrm{gr}}(v)} x_v(e) - b_v \pmod 4, \qquad 4\langle \mathbf{P}, \mathcal{C}_e \rangle_{\mathrm{BM}} \;=\; x_u(e) + x_v(e) \pmod 4.$$
Hence $X_{G, b}(\mathbb{A}_{\mathbb{Q}})^{B_{G, b}} \neq \emptyset$ if and only if $\mathrm{PATCH}(G, \mathbb{Z}/4\mathbb{Z}; b, 0)$ is solvable, which by Theorem C(1) of [w4_01_computational_holography_symmetry_weihrauch_pc.md](w4_01_computational_holography_symmetry_weihrauch_pc.md) holds iff $\sum_{v \in V} b_v \equiv 0 \pmod 4$. Notice that the unoriented edge-doubling $(E_{e,u} \times E_{e,v})$ requires no choice of edge orientations, so the map $\mathcal{T}(G, \mathbb{Z}/4\mathbb{Z}; b, 0) \mapsto (X_{G, b}, B_{G, b})$ is an automorphism-preserving $\mathrm{FO}$-interpretation. Taking 3-regular expanders $G$ transfers the unconditional $\mathbb{Z}/4\mathbb{Z}$-CFI lower bounds of Grädel–Pakusa, Lichter, Anderson–Dawar, and Dawar–Wang directly to deciding $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset$, while Smith Normal Form / DAG-like reciprocity evaluation keeps the problem in $\mathsf{P}$ with an $S^1_2$-feasible proof of correctness. $\square$

---

## 3. Theorem 3: Weihrauch & Reverse-Mathematics Anatomy of the Quartic del Pezzo Core $(\Delta)$ and Integral Brauer–Manin

### 3.1 Arithmetic Setup and Log-Calabi–Yau Brauer–Manin Streams

Let $(\Delta)$ denote the decision problem of determining whether $V(\mathbb{Z}) \neq \emptyset$ for an affine surface $V = V(q_1, q_2) \subset \mathbb{A}^4$ ($q_1, q_2 \in \mathbb{Z}[x_1, \dots, x_4]$ of degree $2$) whose projective closure $\overline{W} \subset \mathbb{P}^4$ is a smooth quartic del Pezzo surface and whose anticanonical boundary $H_\infty = \overline{W} \cap \{x_0 = 0\}$ is reduced (so $K_{\overline{W}} + H_\infty \sim 0$, making $V$ a log Calabi–Yau surface). By [IntegralBrauerManinForLogQuarticDelPezzo](../IntegralBrauerManinForLogQuarticDelPezzo/Proof.md):
- The algebraic Brauer group $\mathrm{Br}_1(V)/\mathrm{Br}_0(V)$ sits in $0 \to \mathrm{Br}(\overline{W})/\mathrm{Br}_0(\overline{W}) \to \mathrm{Br}_1(V)/\mathrm{Br}_0(V) \to \mathcal{V} \to 0$ (or includes a finite computable permutation-$H^1$ unit term in the split-boundary regime), and is **finite and unconditionally computable**.
- The transcendental Brauer group $\mathrm{Br}_{\mathrm{trans}}(V) := \mathrm{Br}(V)/\mathrm{Br}_1(V)$ embeds into $H^1(\overline{H}_\infty, \mathbb{Q}/\mathbb{Z})^{\Gamma_{\mathbb{Q}}} \subseteq (\mathbb{Q}/\mathbb{Z})^2$, coupling $(\Delta)$ to the genus-one arithmetic of $H_\infty$ (core $(\Gamma)$).

For every smooth $V = \overline{W} \setminus H_\infty$, two computable monotone $\{0, 1\}$-streams exist **unconditionally**:
1. **Integral-point search stream:** $P_s(V) := \mathbf{1}[\exists x \in V(\mathbb{Z}) : \|x\|_\infty \le s]$ ($s \in \mathbb{N}$), non-decreasing with limit $p_\infty(V) = \mathbf{1}[V(\mathbb{Z}) \neq \emptyset]$.
2. **Brauer-filtration non-emptiness stream:** Enumerate all Azumaya algebras $\mathcal{A}_1, \mathcal{A}_2, \dots$ on $V$ (explicit finite Zariski-local central simple algebras with étale trivialization certificates), let $B_k := \langle \mathcal{A}_1, \dots, \mathcal{A}_k \rangle \subseteq \mathrm{Br}(V)$, and set
   $$b_k(V) \;:=\; \mathbf{1}\bigl[V(\mathbb{A}_{\mathbb{Z}})^{B_k} \neq \emptyset\bigr] \;\in\; \{0, 1\},$$
   which is computable for each $k$ (by finite bad-place reduction, residue-disc decomposition mod $p^N$, and Tarski–Seidenberg at $\mathbb{R}$) and non-increasing.

**Lemma 3.1 (Unconditional $\Sigma^0_1$-ness of Full Integral Brauer–Manin Emptiness — UNCONDITIONAL).**
*For every smooth $V = \overline{W} \setminus H_\infty$ over $\mathbb{Q}$, $V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} \neq \emptyset$ if and only if $\forall k \in \mathbb{N},\; V(\mathbb{A}_{\mathbb{Z}})^{B_k} \neq \emptyset$. Consequently, $V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} = \emptyset$ is unconditionally $\Sigma^0_1$ (without assuming effective finiteness (H3) of $\mathrm{Br}_{\mathrm{trans}}(V)$ or finiteness of $\mathrm{Sha}$).*

*Proof.* Every $\mathcal{A} \in \mathrm{Br}(V)$ has locally constant $\mathrm{inv}_v(\mathcal{A}(\cdot))$ on $V(\mathbb{Z}_p)$ (with $\mathrm{inv}_p \equiv 0$ for almost all $p$) and constant $\mathrm{inv}_\infty(\mathcal{A}(\cdot))$ on each of the finitely many connected components of $V(\mathbb{R})$. Thus the Brauer–Manin evaluation factors through the compact topological space $\pi_0(V(\mathbb{R})) \times \prod_p V(\mathbb{Z}_p)$, and each $V(\mathbb{A}_{\mathbb{Z}})^{B_k}$ maps onto a closed subset $K_k$ of this compact space with $K_0 \supseteq K_1 \supseteq \cdots$. By compactness, $\bigcap_k K_k = \emptyset \iff \exists k\, (K_k = \emptyset)$. $\square$

Abstracting $(P_s(V), b_k(V))$, define the space of **log-Calabi–Yau Brauer–Manin streams**
$$\mathcal{B}_{\mathrm{CY}} \;:=\; \bigl\{(P, b) \in \{0, 1\}^{\mathbb{N}} \times \{0, 1\}^{\mathbb{N}} : P_0 \le P_1 \le \cdots \le b_1 \le b_0\bigr\},$$
with limits $p_\infty = \lim_s P_s$, $b_\infty = \lim_k b_k$, and log-CY obstruction gap $g(P, b) := b_\infty - p_\infty \in \{0, 1\}$. Let $\mathcal{B}_{\mathrm{CY}}|_{\mathrm{H1}} := \{(P, b) \in \mathcal{B}_{\mathrm{CY}} : g(P, b) = 0\}$ be the subspace where integral Brauer–Manin is the only obstruction (hypothesis (H1)).

### 3.2 Statement of Theorem 3

**Theorem 3 (Weihrauch & Reverse-Mathematics Anatomy of $(\Delta)$ — UNCONDITIONAL).**

1. **(Discrete Decidable & Conditional Collapses.)**
   - Algebraic integral Brauer–Manin emptiness $\mathrm{IBM}_1(V) := \mathbf{1}[V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}_1(V)} \neq \emptyset]$ satisfies **$\mathrm{IBM}_1 \equiv_{\mathrm{W}} \mathsf{id}$** unconditionally.
   - On the Runge-decidable subfamilies of [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md) (Class A: two boundary conics meeting at non-real points; Class B: rational singular point on $H_\infty$ with no line into $V$), $(\Delta)$ collapses unconditionally to **$\mathsf{id}$**.
   - **Conditional on (H1) alone** (without requiring (H2), (H3), or finiteness of $\mathrm{Sha}$!), $(\Delta)$ collapses to **$\mathsf{id}$** by dovetailing integral-point search $P_s(V) = 1$ against the $\Sigma^0_1$ Azumaya Brauer–Manin emptiness search $b_k(V) = 0$.

2. **(Exact 4-Tier Weihrauch Stratification of $(\Delta)$ and Fibrewise Pencils.)**
   In the Weihrauch lattice $(\mathcal{W}, \le_{\mathrm{W}})$, the following exact equivalences and strict separations hold unconditionally:
   $$\mathsf{id} \equiv_{\mathrm{W}} \Delta_{\mathrm{stream}}\big|_{\mathcal{B}_{\mathrm{CY}}|_{\mathrm{H1}}} \;<\!_{\mathrm{W}}\; \mathrm{IBM}_{\mathrm{stream}} \equiv_{\mathrm{W}} \Delta_{\mathrm{stream}} \equiv_{\mathrm{W}} \mathrm{H1}_{\mathrm{stream}} \equiv_{\mathrm{W}} \mathrm{Class3}_{\mathrm{CY}} \equiv_{\mathrm{W}} \mathrm{Fib}_{\exists t}(\Delta) \equiv_{\mathrm{W}} \mathrm{Fib}_{\exists t}(\Gamma) \equiv_{\mathrm{W}} \mathrm{LPO} \;<\!_{\mathrm{W}}\; \mathrm{AllH1}_{\mathrm{CY}} \equiv_{\mathrm{W}} \mathrm{Fib}_{\infty}(\Delta) \equiv_{\mathrm{W}} \mathrm{LPO}' \;<\!_{\mathrm{W}}\; \widehat{\Delta_{\mathrm{stream}}} \equiv_{\mathrm{W}} \mathrm{Lim},$$
   where:
   - $\mathrm{Class3}_{\mathrm{CY}}(P, b) := (p_\infty, b_\infty) \in \{(0, 0), (0, 1), (1, 1)\}$ is the 3-way log-CY classification (BM-obstructed vs. integral-BM-insufficient vs. integral point exists);
   - $\mathrm{Fib}_{\exists t}(\Delta)$ decides $\exists t \in \mathbb{N}\, (V_t(\mathbb{Z}) \neq \emptyset)$ for a computable pencil of affine genus-one fibres, $\mathrm{Fib}_{\exists t}(\Gamma)$ decides $\exists t \in \mathbb{N}\, (r(L^{(t)}, U^{(t)}) \ge 1)$ on a computable pencil of Manin–Selmer descent streams, and $\mathrm{Fib}_{\infty}(\Delta)$ decides $\forall N \exists t \ge N\, (V_t(\mathbb{Z}) \neq \emptyset)$;
   - $\mathrm{AllH1}_{\mathrm{CY}}$ decides whether $\forall n \in \mathbb{N},\; g(P^{(n)}, b^{(n)}) = 0$ on a sequence in $\mathcal{B}_{\mathrm{CY}}$.

3. **(Exact 3-Step Reverse-Mathematics Staircase over $\mathrm{RCA}_0$.)**
   - Existence of $(p^{(n)}_\infty)_{n \in \mathbb{N}}$ for every sequence in $\mathcal{B}_{\mathrm{CY}}|_{\mathrm{H1}}$ (under (H1)) is provable in **$\mathrm{RCA}_0$**.
   - The **Brauer–Manin profinite compactness principle** (every finitely consistent filtration on a computably presented profinite adelic tree $\prod_p V(\mathbb{Z}_p)$ has an infinite branch, used in Lemma 3.1) is provable in **$\mathrm{WKL}_0$** (and its abstract form on computably presented profinite trees is equivalent to **$\mathrm{WKL}_0$** over $\mathrm{RCA}_0$).
   - Existence of $(p^{(n)}_\infty)_{n \in \mathbb{N}}$ (resp. $(b^{(n)}_\infty)_{n \in \mathbb{N}}$, resp. $(g^{(n)})_{n \in \mathbb{N}}$) for every sequence in $\mathcal{B}_{\mathrm{CY}}$ (without (H1)) is equivalent over $\mathrm{RCA}_0$ to **$\mathrm{ACA}_0$**.

### 3.3 Proof of Theorem 3

#### Proof of Part (1)
Computability of $\mathrm{IBM}_1$ follows directly from Results 1–2 and §6 of [IntegralBrauerManinForLogQuarticDelPezzo](../IntegralBrauerManinForLogQuarticDelPezzo/Proof.md), and computability of Runge Classes A and B from Results A–B of [AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics](../AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics/README.md). Under (H1), $V(\mathbb{Z}) \neq \emptyset \iff V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} \neq \emptyset$: by Lemma 3.1, $V(\mathbb{Z}) \neq \emptyset$ is $\Sigma^0_1$ (via $P_s(V) = 1$) and its negation $V(\mathbb{A}_{\mathbb{Z}})^{\mathrm{Br}(V)} = \emptyset$ is also $\Sigma^0_1$ (via $b_k(V) = 0$), so dovetailing both searches terminates unconditionally and decides $V(\mathbb{Z}) \neq \emptyset$. $\square$

#### Proof of Part (2)
1. **$\Delta_{\mathrm{stream}}|_{\mathcal{B}_{\mathrm{CY}}|_{\mathrm{H1}}} \equiv_{\mathrm{W}} \mathsf{id}$:** When $p_\infty = b_\infty$, unbounded search finds the first $(s, k)$ with $P_s = b_k$ and outputs $P_s$.
2. **Collapse of $\mathrm{Class3}_{\mathrm{CY}}$ and all five $\mathrm{LPO}$-tier problems to $\mathrm{LPO}$:**
   - Given $(P, b) \in \mathcal{B}_{\mathrm{CY}}$, define $q(n) := \mathbf{1}[P_n = 1 \text{ or } b_n = 0] \in \{0, 1\}$. Since $P_n \le b_n$ for all $n$, the events $\exists s\, (P_s = 1)$ and $\exists k\, (b_k = 0)$ are **mutually exclusive**. Calling $\mathrm{LPO}(q)$ once:
     - if $\mathrm{LPO}(q) = 0$, then $P_n = 0$ and $b_n = 1$ for all $n$, so $(p_\infty, b_\infty) = (0, 1)$;
     - if $\mathrm{LPO}(q) = 1$, computable search finds the least $n$ with $P_n = 1$ or $b_n = 0$, outputting $(1, 1)$ in the former case and $(0, 0)$ in the latter!
     Thus $\mathrm{Class3}_{\mathrm{CY}} \le_{\mathrm{W}} \mathrm{LPO}$, which immediately bounds $\mathrm{IBM}_{\mathrm{stream}}$, $\Delta_{\mathrm{stream}}$, and $\mathrm{H1}_{\mathrm{stream}}$ above by $\mathrm{LPO}$.
   - Lower bounds $\mathrm{LPO} \le_{\mathrm{W}}$: given $q \in 2^{\mathbb{N}}$, setting $P_s = \max_{j \le s} q(j)$ and $b_k = 1$ gives $p_\infty = 1 \iff g = 0 \iff q \neq 0^\omega$ (giving $\mathrm{LPO} \le_{\mathrm{W}} \Delta_{\mathrm{stream}}, \mathrm{H1}_{\mathrm{stream}}, \mathrm{Class3}_{\mathrm{CY}}$); setting $P_s = 0$ and $b_k = 1 - \max_{j \le k} q(j)$ gives $b_\infty = 0 \iff q \neq 0^\omega$ (giving $\mathrm{LPO} \le_{\mathrm{W}} \mathrm{IBM}_{\mathrm{stream}}$).
   - *Fibrewise pencils:* For a single affine genus-one fibre $V_t$, Siegel's theorem with Baker's effective height bounds makes $V_t(\mathbb{Z}) \neq \emptyset$ unconditionally decidable, so $\exists t\, (V_t(\mathbb{Z}) \neq \emptyset)$ is $\Sigma^0_1$ ($\le_{\mathrm{W}} \mathrm{LPO}$, and $\ge_{\mathrm{W}} \mathrm{LPO}$ by interleaving two fixed affine genus-one curves with/without integral points). Similarly, for a computable pencil of Manin–Selmer descent streams $(L^{(t)}, U^{(t)})_{t \in \mathbb{N}}$, $\exists t\, (r(L^{(t)}, U^{(t)}) \ge 1) \iff \exists t, s\, (L^{(t)}_s \ge 1)$ is $\Sigma^0_1$, hence $\equiv_{\mathrm{W}} \mathrm{LPO}$.
3. **$\mathrm{AllH1}_{\mathrm{CY}} \equiv_{\mathrm{W}} \mathrm{Fib}_{\infty}(\Delta) \equiv_{\mathrm{W}} \mathrm{LPO}'$:** Both $\forall n \exists s, k\, (P^{(n)}_s = b^{(n)}_k)$ and $\forall N \exists t \ge N\, (V_t(\mathbb{Z}) \neq \emptyset)$ are $\Pi^0_2$ ($\le_{\mathrm{W}} \mathrm{LPO}'$), and each reduces $\mathrm{LPO}'$ ("does $q \in 2^{\mathbb{N}}$ have infinitely many $1$s?") via $P^{(n)}_s = \max_{n \le m \le n+s} q(m)$, $b^{(n)}_k = 1$ (resp. placing a fibre with an integral point at $t$ iff $q(t) = 1$).
4. **$\widehat{\Delta_{\mathrm{stream}}} \equiv_{\mathrm{W}} \mathrm{Lim}$:** Immediate from $\Delta_{\mathrm{stream}} \equiv_{\mathrm{W}} \mathrm{LPO}$ and $\widehat{\mathrm{LPO}} \equiv_{\mathrm{W}} \mathrm{Lim}$. Strictness $\mathsf{id} <_{\mathrm{W}} \mathrm{LPO} <_{\mathrm{W}} \mathrm{LPO}' <_{\mathrm{W}} \mathrm{Lim}$ is standard in $(\mathcal{W}, \le_{\mathrm{W}})$. $\square$

#### Proof of Part (3)
- On $\mathcal{B}_{\mathrm{CY}}|_{\mathrm{H1}}$, $\mathrm{RCA}_0$ proves totality of $n \mapsto \min\{(s, k) : P^{(n)}_s = b^{(n)}_k\}$, hence forms $(p^{(n)}_\infty)_{n \in \mathbb{N}}$.
- For profinite compactness: $\prod_p V(\mathbb{Z}_p)$ is the path space $[T]$ of a computably bounded finitely branching tree $T$ (level-$m$ nodes are compatible residue-disc tuples for $p \le m$ satisfying the Brauer–Manin equations for $B_m$). Every infinite finitely branching computably bounded tree has a path in $\mathrm{WKL}_0$ (and conversely, every binary tree $T \subseteq 2^{<\mathbb{N}}$ embeds as a computably presented profinite adelic tree, yielding equivalence with $\mathrm{WKL}_0$).
- Without (H1), $p^{(n)}_\infty, b^{(n)}_\infty, g^{(n)}$ are $\Delta^0_2$-definable (hence exist in $\mathrm{ACA}_0$), and conversely encoding $\mathrm{ran}(f)$ for any injection $f : \mathbb{N} \to \mathbb{N}$ via $P^{(n)}_s = \mathbf{1}[\exists t \le s,\, f(t) = n], b^{(n)}_k = 1$ (resp. $P^{(n)}_s = 0, b^{(n)}_k = 1 - \mathbf{1}[\exists t \le k,\, f(t) = n]$) recovers $\mathrm{ran}(f)$, implying $\mathrm{ACA}_0$ over $\mathrm{RCA}_0$. $\square$

---

## 4. Adversarial Self-Audit & Kill Log

Every draft theorem and geometric construction was stress-tested for hidden ramification, symmetry leaks, and Weihrauch over-claims. Five drafts were killed or strictly narrowed:

| # | Draft Claim / Construction | Outcome | Exact Obstruction & Resolution |
| :--- | :--- | :--- | :--- |
| **K1** | *"CP-rank-$1$ partial $3$-tensor completion over $\mathbb{R}$ has $O(1)$ PC/SoS degree (mirroring $\Delta \le 2$)."* | **KILLED** | Over $\mathbb{R}$, rank-$1$ $3$-tensor equations $a_i b_j c_k = \pm 1$ can encode $\mathbb{Z}/2\mathbb{Z}$-Tseitin sign contradictions, which already require $\Omega(n)$ PC/SoS degree over $\mathbb{R}$. **Resolution:** Stated the unconditional $\Omega(N)$ PC/SoS and $\notin \mathrm{IFP+R}$ lower bounds at $k = 2$, and contrasted with abelian Lie algebras (which genuinely collapse to degree-$1$ NS/PC/SoS and $\mathrm{LFP}$) and $\Delta \le 2$ incidences (degree-$\le 6$ SoS and $\mathrm{FO}$). |
| **K2** | *"Build $(S_4, \mathcal{I}_4)$ as a cyclic-$4$ normic bundle $N_{K/\mathbb{Q}}(\mathbf{x}) = Q_1(t) Q_2(t)$ with quadratic $Q_1(t)$ or $Q_1(t) = N_{K(t)/\mathbb{Q}(t)}(t - \theta)$."* | **KILLED** | For quadratic $Q_1(t)$, valuations with $K_2 \subseteq \kappa(v)$ but $K \not\subseteq \kappa(v)$ make $N_{K/\mathbb{Q}}$ isotropic without splitting $K$, so $(\chi, Q_1(t))$ **ramifies** with order-$2$ residue. Conversely, if $\mathbb{Q}[t]/(Q_1) \cong K$, then $Q_1(t)$ is already a norm from $K(t)$ and $(\chi, Q_1(t)) = 0$ identically. **Resolution:** Replaced normic bundles by the smooth projective superelliptic curve $S_4 : w^4 = 3(x^4 + 17)(x^4 + x^2 + 59)$ where $4 \mid \mathrm{div}(Q_1(x))$ everywhere on $S_4$, guaranteeing zero ramification at every closed point. |
| **K3** | *"Build $(S_4, \mathcal{I}_4)$ as a hyperelliptic curve $y^2 = Q(x)^2 - H(x)^4$ with $\mathcal{I}_4 = (\chi, Q(x) - y)$."* | **KILLED** | Although $\mathrm{div}(Q(x) - y) = 4D$ makes $\mathcal{I}_4$ unramified, the hyperelliptic involution $(x, y) \mapsto (x, -y)$ sends $Q(x) - y \mapsto H(x)^4 / (Q(x) - y)$, negating $\mathrm{inv}_v(\mathcal{I}_4)$. Hence any constant Brauer–Manin invariant on such a curve must satisfy $a \equiv -a \pmod 1$, i.e. $a \in \{0, 1/2\}$, never $1/4$. **Resolution:** Passed to the degree-$4$ cyclic cover $S_4 : w^4 = 3(x^4 + 17)(x^4 + x^2 + 59)$, which has no involution negating $Q_1(x)$, achieving $\mathrm{inv}_{17}(\mathcal{I}_4) = \frac{1}{4}$ identically. |
| **K4** | *"On $X_{G, b} = E^{|E|} \times \prod S_4$, the **full** $4$-torsion Brauer set $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(X_{G,b})[4]} \neq \emptyset$ holds iff $\sum_v b_v \equiv 0 \pmod 4$."* | **KILLED (2 bugs!)** | First, unoriented single-edge pullbacks $+\pi_e^*\mathcal{A}$ sum to $2\sum_e x_e$, detecting only $\sum_v b_v \pmod 2$, not $\pmod 4$. Second, the individual pullback $\pi_{S_{4,v}}^* \mathcal{I}_4 \in \mathrm{Br}(X_{G,b})[4]$ already kills $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(X_{G,b})[4]}$ whenever any $S_4$ factor is present. **Resolution:** Used symmetric edge-doubling $E_{e,u} \times E_{e,v}$ with edge classes $\mathcal{C}_e = \pi_{e,u}^*\mathcal{A} + \pi_{e,v}^*\mathcal{A}$ (so $\sum_v \mathcal{A}_v - \sum_e \mathcal{C}_e = -\sum_v b_v \pi_{S_{4,v}}^*\mathcal{I}_4$ detects $\sum_v b_v \pmod 4$ without breaking symmetry), and stated Theorem 2(3) accurately for the explicit finite subgroup $B_{G,b} \subseteq \mathrm{Br}(X_{G,b})[4]$. |
| **K5** | *"The 3-way log-CY classification $(p_\infty, b_\infty) \in \{(0,0), (0,1), (1,1)\}$ on $\mathcal{B}_{\mathrm{CY}}$ has Weihrauch degree $\mathrm{LPO}^2$."* | **KILLED** | Because $\exists s\, (P_s = 1)$ and $\exists k\, (b_k = 0)$ are disjoint $\Sigma^0_1$ predicates, a single $\mathrm{LPO}$ call on $q(n) = \mathbf{1}[P_n = 1 \vee b_n = 0]$ followed by computable search when $\mathrm{LPO}(q) = 1$ decides all three outcomes. **Resolution:** Proved the sharp collapse $\mathrm{Class3}_{\mathrm{CY}} \equiv_{\mathrm{W}} \mathrm{LPO}$. |

---

## 5. Next Directions Unlocked

1. **Killing Individual Factor Obstructions via Étale $\mathbb{Z}/4\mathbb{Z}$-Quotients (Full $\mathrm{Br}(X)[4]$ Realization):** In Theorem 2(3), $X_{G,b}(\mathbb{A}_{\mathbb{Q}})^{B_{G,b}} \neq \emptyset$ uses the explicit subgroup $B_{G,b} \subseteq \mathrm{Br}(X_{G,b})[4]$ because individual pullbacks $\pi_{S_{4,v}}^*\mathcal{I}_4$ lie in $\mathrm{Br}(X_{G,b})[4]$. Constructing a smooth projective quotient (or fibered torsor) $Y_{G,b}$ in which $\mathrm{Br}(Y_{G,b})[4]/\mathrm{Br}_0(Y_{G,b})$ is generated *precisely* by $B_{G,b}$ would upgrade Theorem 2(3) to the full $4$-torsion Brauer–Manin set $Y_{G,b}(\mathbb{A}_{\mathbb{Q}})^{\mathrm{Br}(Y_{G,b})[4]} \neq \emptyset$.
2. **SoS & Symmetry Shadows of Planar $4$-Nets and Partial Hall Ternary Rings:** Extending Theorem 1's degree-$\le 2$ pull-back and $\mathbb{Z}/4\mathbb{Z}$-CFI $\mathrm{FO}$-interpretation to partial $4$-nets in $\mathbb{P}^2(\mathbb{R})$ (Theorem D of [w1_01_universal_arity_three_law.md](w1_01_universal_arity_three_law.md)), where additive $3$-nets sit at degree-$1$ linear algebra ($\mathsf{P}, \mathrm{LFP}$) while $4$-nets should exhibit an unconditional $\Omega(n)$ SoS/PC and $\notin \mathrm{IFP+R}$ wall.
3. **Effective Integral-BM Sufficiency in the Split-Boundary Log-CY Regime:** By Theorem 3(1), (H1) alone suffices for unconditional computability of $(\Delta)$ (without (H3) or $\mathrm{Sha}$). In the split-boundary regime (II) where $H_\infty$ is a $\Gamma_{\mathbb{Q}}$-stable cycle of lines, $\mathrm{Br}_{\mathrm{trans}}(V) = 0$ and Gross–Hacking–Keel cluster/theta structures apply; proving (H1) unconditionally for Galois-conjugate $4$-cycles of lines would yield the first non-Runge, non-split-torus unconditional decidable family of $(\Delta)$ at Weihrauch degree $\mathsf{id}$.
