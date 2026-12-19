# Unconditional Clustered-Line Border-Rank Additivity on $E \cup L$, Quaternary Cubic Sylvester Decidability vs. the Escape Boundary, and Ternary Quartics at Waring Rank $\le 4, 5, 6$

## Abstract

We establish three main results advancing the arithmetic and geometric complexity theory of low-rank tensors and symmetric forms over $\mathbb{Q}$ and general fields:

1. **Unconditional Border-Rank Additivity $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ on $E \cup L$ Across All Clustered-Line Degenerations (§1).**
   Let $K$ be an infinite field of characteristic $\neq 2, 3, 5$ (in particular, any field of characteristic $0$), let $S \in K^3 \otimes K^3 \otimes K^3$ be a concise $3 \times 3 \times 3$ tensor with smooth determinantal cubic $C_S$, and let $\ell \in (K^3)^* \setminus \{0\}$. We close the remaining clustered-line gap from the $E \cup L$ border-rank additivity theorem by proving unconditionally that $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$. Rather than performing a case-by-case elimination over the six line-clustering partitions $(1+1+1+1+1,\ 2+1+1+1,\ 2+2+1,\ 3+1+1,\ 3+2,\ 4+1)$, we convert the Cauchy–Binet determinantal identity for any putative rank-$5$ degeneration $T(\varepsilon) \to S \oplus \langle \ell \rangle$ over $K((\varepsilon))$ into a power-sum generating series for a $5$-point moment functional $\widehat{L}_\varepsilon : K((\varepsilon))[U, V] \to K((\varepsilon))$. A sharp Leibniz valuation bound on a $6 \times 6$ principal submatrix of the moment matrix $M(\widehat{L}_\varepsilon)$—built from the rank-$2$ catalecticant of the rootless binary cubic $F_S|_{L}$—forces $\det N(\varepsilon) = -c_0^2 (\det B)^2 + O(\varepsilon) \neq 0$, contradicting $\mathrm{rank}\, M(\widehat{L}_\varepsilon) \le 5$ uniformly across **all** cluster partitions at once. As immediate corollaries:
   - $T_{\Sha} \oplus \langle \ell \rangle \in \mathbb{Z}^4 \otimes \mathbb{Z}^4 \otimes \mathbb{Z}^3$ is an unconditional $4 \times 4 \times 3$ border-rank Hasse failure ($B_{\mathbb{Q}_v} = 5$ for all $v \le \infty$, yet $B_{\mathbb{Q}} = 6$);
   - deciding $B_{\mathbb{Q}}(T) \le 5$ on $4 \times 4 \times 3$ tensors is at least as hard (under polynomial-time many-one reduction) as $\mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$.

2. **Quaternary Cubics ($4 \times 4 \times 4$ Symmetric Tensors): Generic Sylvester Pentahedral Decidability vs. an Explicit $8$-Term Integer Hasse Failure on the Escape Boundary (§2).**
   - *Interior Proper-Finite Decidability:* Off the Zariski-closed Sylvester escape locus $\Sigma_{\mathrm{Syl}} \subset \mathrm{Sym}^3(K^4)^*$, on the Zariski-open locus $U_{\mathrm{Syl}}$ of smooth quaternary cubics $f$ whose Hessian quartic surface $H_f = V(\det \mathrm{Hess}(f)) \subset \mathbb{P}^3$ has exactly $10$ ordinary double points ($A_1$ nodes) in pentahedral position, we give a self-contained proof (using Milnor-number semicontinuity to exclude node collisions) that the rank-$5$ Waring sum map is proper and finite over $U_{\mathrm{Syl}}$. Hence exact and border Waring rank $\le 5$ coincide on $U_{\mathrm{Syl}}$ (both weighted and unweighted) and are unconditionally decidable over every factorial computable field $K$ of characteristic $0$ (in polynomial time over $\mathbb{Q}$).
   - *Arithmetic Wall on the Escape Boundary $\Sigma_{\mathrm{Syl}}$:* Using Theorem 1.2 via third-mode linear restriction $w \mapsto \ell(x, y, z)$, we prove unconditionally that for any smooth-Hessian ternary cubic $f \in K[x, y, z]_3$ ($\mathrm{char}\,K \neq 2, 3, 5$),
     $$\underline{\mathrm{wrank}}_K(f + w^3) \le 5 \iff B_K(T_{f+w^3}) \le 5 \iff H_f(K) \neq \emptyset.$$
     Evaluating at the $7$-term $\Sha[3]$-torsor cubic $f_{\Sha}$ yields the **explicit $8$-term single-digit integer quaternary cubic**
     $$F_{\Sha}(x, y, z, w) = 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 + w^3 \in \mathbb{Z}[x, y, z, w]_3,$$
     lying on the Sylvester escape boundary $\Sigma_{\mathrm{Syl}}$ and violating the Hasse principle for both Waring border rank and $4 \times 4 \times 4$ symmetric tensor border rank:
     $$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(F_{\Sha}) = B_{\mathbb{Q}_v}(T_{F_{\Sha}}) = 5 \quad \forall\, v \le \infty, \qquad \text{yet} \qquad \underline{\mathrm{wrank}}_{\mathbb{Q}}(F_{\Sha}) = \mathrm{wrank}_{\mathbb{Q}}(F_{\Sha}) = B_{\mathbb{Q}}(T_{F_{\Sha}}) = 6.$$
     Consequently, deciding $\underline{\mathrm{wrank}}_{\mathbb{Q}}(F) \le 5$ (or $B_{\mathbb{Q}}(T_F) \le 5$) on $\Sigma_{\mathrm{Syl}}$ is at least as hard as $\mathbf{SHA3\_SOL}_{2\text{-tors}}$.

3. **Ternary Quartics (Genus-$3$ Plane Quartics) at Waring Rank $\le 4, 5, 6$ (§3).**
   We establish the sharp structural trichotomy for ternary quartics $f \in K[x, y, z]_4$ ($\mathrm{char}\,K = 0$) via the $6 \times 6$ catalecticant $\mathrm{Cat}_2(f)$:
   - *Correction on the Clebsch Hypersurface:* Contrary to the naive expectation that Waring rank $\le 5$ is generically identifiable on the degree-$6$ Clebsch hypersurface $\sigma_5(v_4(\mathbb{P}^2)) = V(\det \mathrm{Cat}_2(f))$, this claim is **FALSE** (Clebsch 1861): $\sigma_5(v_4(\mathbb{P}^2))$ is defective of projective dimension $13$, so the generic fibre of the rank-$5$ Waring map has dimension $14 - 13 = 1$, and its entire non-properness locus is $S_{\Phi_5} = \sigma_5(v_4(\mathbb{P}^2))$.
   - *Rank $\le 4$ (Proper-Finite Identifiable Interior):* It is instead $\sigma_4(v_4(\mathbb{P}^2))$ ($\dim = 11$) that is generically identifiable. On the Zariski-open locus $U_4 \subset \sigma_4(v_4(\mathbb{P}^2))$ where $\mathrm{rank}\,\mathrm{Cat}_2(f) = 4$ and the base locus of the $2$-dimensional pencil $\ker \mathrm{Cat}_2(f)$ consists of $4$ distinct reduced points, exact and border Waring rank $\le 4$ coincide (weighted and unweighted) and are unconditionally decidable.
   - *Rank $\le 5$ (Clebsch Hypersurface, $\dim\text{ fibre} = 1$):* When $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and the unique apolar conic $Q_f = V(\ker \mathrm{Cat}_2(f)) \subset (\mathbb{P}^2_K)^*$ is smooth, $Q_f(K) \neq \emptyset$ is a decidable necessary condition for $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5$ (illustrated by an explicit integer harmonic quartic $f_{\mathrm{harm}}$ with $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f_{\mathrm{harm}}) = 5 < 6 \le \underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{harm}})$); when $Q_f(K) \neq \emptyset$, the problem reduces via $Q_f \cong_K \mathbb{P}^1_K$ to rank-$\le 5$ decomposition of a binary octic $g_f \in K[s, t]_8$.
   - *Rank $\le 6$ (Generic Non-Proper Regime, $\dim\text{ fibre} = 3$):* For general ternary quartics, $\sigma_6(v_4(\mathbb{P}^2)) = \mathbb{P}^{14}$ with $3$-dimensional generic fibre compactified by Mukai's prime Fano $3$-fold $\mathrm{VSP}(f, 6) \cong V_{22}$, placing the entire ambient space in $S_{\Phi_6}$.

---

## Summary of Results

| # | Result | Status | Section |
|---|---|---|---|
| Lem 1.1 | Power-sum valuation bounds for the rescaled $5$-point moment functional $\widehat{L}_\varepsilon$ on $E \cup L$ | **PROVED** | §1.2 |
| Thm 1.2 | Impossibility of $B_K(S \oplus \langle \ell \rangle) = 5$ when $S \in \sigma_4^{\mathrm{sm}}(K)$, $C_S(K) = \emptyset$, $\mathrm{char}\,K \neq 2, 3, 5$ (eliminates **all** clustered-line partitions simultaneously) | **PROVED** | §1.3 |
| Cor 1.3 | Unconditional border-rank additivity $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ for every smooth $3 \times 3 \times 3$ tensor $S$ over any infinite field $K$ ($\mathrm{char}\,K \neq 2, 3, 5$) | **PROVED** | §1.4 |
| Cor 1.4 | Explicit $4 \times 4 \times 3$ integer border-rank Hasse failure $T_{\Sha} \oplus \langle \ell \rangle$: $B_{\mathbb{Q}_v} = 5$ ($\forall v \le \infty$) vs. $B_{\mathbb{Q}} = 6$ | **PROVED** | §1.4 |
| Cor 1.5 | Polynomial-time many-one hardness of $B_{\mathbb{Q}}(T) \le 5$ on $4 \times 4 \times 3$: $\mathbf{SHA3\_SOL}_{2\text{-tors}} \le_m \mathbf{BORDER5}_{4 \times 4 \times 3}$ | **PROVED** | §1.4 |
| Lem 2.1 | Cauchy–Binet formula and exact $10$-node characterization of the Hessian quartic $H_f$ of a smooth Sylvester pentahedral cubic | **PROVED** (classical — Sylvester, Clebsch) | §2.1 |
| Thm 2.2 | Interior proper-finite decidability of weighted/unweighted exact and border Waring rank $\le 5$ for quaternary cubics on $U_{\mathrm{Syl}}$ | **PROVED** (modulo Milnor-number semicontinuity) | §2.2 |
| Prop 2.3 | Boundary strata of the Sylvester escape locus $\Sigma_{\mathrm{Syl}}$: tangential stratum (exact-vs-border gap) and cone-plus-cube stratum ($\dim\text{ fibre} = 1$) | **PROVED** | §2.3 |
| Thm 2.4 | Exact criterion $\underline{\mathrm{wrank}}_K(f + w^3) \le 5 \iff B_K(T_{f+w^3}) \le 5 \iff H_f(K) \neq \emptyset$ for smooth-Hessian ternary cubics ($\mathrm{char}\,K \neq 2, 3, 5$) | **PROVED** | §2.4 |
| Cor 2.5 | Explicit $8$-term integer quaternary cubic $F_{\Sha} = f_{\Sha} + w^3$ violating the Hasse principle at rank $5$ vs. $6$, and $\mathbf{SHA3\_SOL}_{2\text{-tors}}$ hardness on $\Sigma_{\mathrm{Syl}}$ | **PROVED** | §2.4 |
| Prop 3.1 | Refutation of generic identifiability on the Clebsch hypersurface $\sigma_5(v_4(\mathbb{P}^2))$: $\dim\text{ fibre} = 1$, $S_{\Phi_5} = \sigma_5(v_4(\mathbb{P}^2))$ | **PROVED** (**FALSE** as stated for identifiability; defect due to Clebsch 1861) | §3.1 |
| Thm 3.2 | Proper-finite interior decidability of exact and border Waring rank $\le 4$ on $U_4 \subset \sigma_4(v_4(\mathbb{P}^2))$ via the $2$-dimensional pencil $\ker \mathrm{Cat}_2(f)$ | **PROVED** | §3.2 |
| Thm 3.3 | Clebsch hypersurface ($\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$): decidable apolar-conic obstruction $Q_f(K) \neq \emptyset$, explicit integer harmonic quartic $f_{\mathrm{harm}}$ ($\underline{\mathrm{wrank}}_{\mathbb{C}} = 5 < 6 \le \underline{\mathrm{wrank}}_{\mathbb{R}}$), and reduction to binary octics | **PROVED** | §3.3 |
| Prop 3.4 | Generic ternary quartics at rank $\le 6$: $S_{\Phi_6} = \mathbb{P}^{14}$, $\dim\text{ fibre} = 3$, Mukai's prime Fano $3$-fold compactification $\mathrm{VSP}(f, 6) \cong V_{22}$ | **PROVED MODULO** Mukai (1992, 2004) / Ranestad–Schreyer (2000) | §3.4 |
| Open 4.1–4.3 | Characteristic $5$ on $E \cup L$; decidability of $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}} \le 5$ on Clebsch quartics with $Q_f(\mathbb{Q}) \neq \emptyset$; rational points on $\mathrm{VSP}(f, 6) \cong V_{22}$ | **OPEN** | §4 |

---

## 1. Unconditional Border-Rank Additivity on $E \cup L$ Across All Clustered-Line Degenerations

Let $K$ be an infinite field with $\mathrm{char}\,K \neq 2, 3, 5$ (in particular, any field of characteristic $0$). Let $S \in K^3 \otimes K^3 \otimes K^3$ be a concise $3 \times 3 \times 3$ tensor with smooth determinantal cubic $C_S = V(F_S) \subset \mathbb{P}^2_K$, and let $\ell \in (K^3)^* \setminus \{0\}$ define the line $L = V(\ell) \subset \mathbb{P}^2_K$. Consider the $4 \times 4 \times 3$ block-diagonal tensor with shared third mode:
$$T := S \oplus \langle \ell \rangle = \begin{pmatrix} S(x, y, z) & 0 \\ 0 & \ell(x, y, z) \end{pmatrix} \in K^4 \otimes K^4 \otimes K^3,$$
whose determinantal quartic is $C_T = C_S \cup L = V(\ell \cdot F_S)$.

From earlier results (exact algebraic additivity over $\overline{K}$ and unconditional smooth $3 \times 3 \times 3$ border-rank-$4$ characterization), $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ is already established whenever $S \notin \sigma_4^{\mathrm{sm}}(K)$ or $C_S(K) \neq \emptyset$. The **sole** remaining case is
$$S \in \sigma_4^{\mathrm{sm}}(K) \qquad \text{with} \qquad C_S(K) = \emptyset,$$
where $B_K(S) = 5$ and $B_K(S \oplus \langle \ell \rangle) \in \{5, 6\}$. We now rule out $B_K(S \oplus \langle \ell \rangle) = 5$ unconditionally across **all** line-degeneration geometries (both distinct and clustered) via a single moment-matrix obstruction.

### 1.1 Setup and Power-Sum Generating Series

Assume for contradiction that $B_K(S \oplus \langle \ell \rangle) = 5$, witnessed by a rank-$\le 5$ power-series approximation over $K((\varepsilon))$:
$$T(\varepsilon) = \sum_{i=1}^5 a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) \in K[[\varepsilon]]^4 \otimes K[[\varepsilon]]^4 \otimes K[[\varepsilon]]^3, \qquad T(0) = S \oplus \langle \ell \rangle,$$
where $a_i(\varepsilon), b_i(\varepsilon) \in K[[\varepsilon]]^4$ satisfy $a_i(0), b_i(0) \neq 0$, and $c_i(\varepsilon) = \varepsilon^{-m_i} \tilde{c}_i(\varepsilon)$ with $\tilde{c}_i(\varepsilon) \in K[[\varepsilon]]^3$ and $\tilde{c}_i(0) \in (K^3)^* \setminus \{0\}$.

Recall the structural properties already proved for any such degeneration (using only irreducibility of $F_S$ and $C_S(K) = \emptyset$):
1. Over $F = K((\varepsilon))$, all five lines $L_i(\varepsilon) = \{\tilde{c}_i(\varepsilon) = 0\} \subset \mathbb{P}^2_F$ are pairwise distinct, and every $4$-subset of $\{a_i(\varepsilon)\}$ and of $\{b_i(\varepsilon)\}$ is linearly independent over $F$. In particular, by Cauchy–Binet,
   $$H(x, y, z, \varepsilon) := \det T(\varepsilon)(x, y, z) = \sum_{i=1}^5 \hat{\mu}_i(\varepsilon) \prod_{j \neq i} \tilde{c}_j(\varepsilon)(x, y, z),$$
   with $\hat{\mu}_i(\varepsilon) \in K((\varepsilon))^\times$ for all $i = 1, \dots, 5$.
2. Every specialized line collapses onto $L$: $L_i(0) = L = \{\ell = 0\}$ for all $i = 1, \dots, 5$.

Choose linear coordinates $(x, y, z)$ on $K^3$ such that $\ell(x, y, z) = z$. Since $\tilde{c}_i(0) \in K^\times \cdot z$, rescaling each $\tilde{c}_i(\varepsilon)$ by a unit in $K[[\varepsilon]]^\times$ (and absorbing the inverse units into $\hat{\mu}_i(\varepsilon)$) puts
$$\tilde{c}_i(\varepsilon)(x, y, z) = z + \delta_i(\varepsilon)(x, y), \qquad \delta_i(\varepsilon) \in \varepsilon K[[\varepsilon]][x, y]_1 \qquad (i = 1, \dots, 5).$$
Because the five lines $L_i(\varepsilon)$ are pairwise distinct over $K((\varepsilon))$, not all $\delta_i(\varepsilon)$ vanish identically. Hence the minimum $\varepsilon$-valuation
$$r := \min_{1 \le i \le 5} v_\varepsilon(\delta_i(\varepsilon))$$
is a finite positive integer $1 \le r < \infty$. Write
$$\delta_i(\varepsilon)(x, y) = \varepsilon^r g_i(\varepsilon)(x, y), \qquad g_i(\varepsilon)(x, y) = \alpha_i(\varepsilon) x + \beta_i(\varepsilon) y \in K[[\varepsilon]][x, y]_1.$$
(We impose **no** restriction on whether $g_1(0), \dots, g_5(0)$ are distinct, partially clustered, or even equal.)

Now substitute $z = \varepsilon^r Z$ into $H(x, y, z, \varepsilon)$ and divide by $\varepsilon^r$:
$$G(x, y, Z, \varepsilon) := \varepsilon^{-r} H(x, y, \varepsilon^r Z, \varepsilon) = \sum_{i=1}^5 \widehat{\nu}_i(\varepsilon) \prod_{j \neq i} \bigl(Z + g_j(\varepsilon)(x, y)\bigr), \qquad \widehat{\nu}_i(\varepsilon) := \varepsilon^{3r} \hat{\mu}_i(\varepsilon) \in K((\varepsilon))^\times.$$
Dividing both sides by $\prod_{j=1}^5 (Z + g_j(\varepsilon))$ in the Laurent series ring $K((\varepsilon))[x, y][[Z^{-1}]]$ produces the partial-fraction and power-sum expansion:
$$\frac{G(x, y, Z, \varepsilon)}{\prod_{j=1}^5 (Z + g_j(\varepsilon)(x, y))} = \sum_{i=1}^5 \frac{\widehat{\nu}_i(\varepsilon)}{Z + g_i(\varepsilon)(x, y)} = \sum_{m=0}^{\infty} (-1)^m \widehat{S}_m(x, y, \varepsilon)\, Z^{-(m+1)},$$
where
$$\widehat{S}_m(x, y, \varepsilon) := \sum_{i=1}^5 \widehat{\nu}_i(\varepsilon)\, g_i(\varepsilon)(x, y)^m \in K((\varepsilon))[x, y]_m.$$

### 1.2 Valuation Bounds on the Moment Functional

Define the $K((\varepsilon))$-linear **moment functional** $\widehat{L}_\varepsilon : K((\varepsilon))[U, V] \to K((\varepsilon))$ by
$$\widehat{L}_\varepsilon(P) := \sum_{i=1}^5 \widehat{\nu}_i(\varepsilon)\, P\bigl(\alpha_i(\varepsilon), \beta_i(\varepsilon)\bigr).$$
Expanding $g_i(\varepsilon)^m = (\alpha_i x + \beta_i y)^m$ yields
$$\widehat{S}_m(x, y, \varepsilon) = \sum_{p+q=m} \binom{m}{p} \widehat{L}_\varepsilon(U^p V^q)\, x^p y^q.$$
Since $\mathrm{char}\,K \neq 2, 3, 5$, every binomial coefficient $\binom{m}{p}$ with $0 \le p \le m \le 6$ is a unit in $K^\times$.

**Lemma 1.1 (Power-Sum and Moment Valuation Bounds).** **[PROVED]**
*In the setting above ($\mathrm{char}\,K \neq 2, 3, 5$):*
1. $v_\varepsilon(\widehat{S}_m) \ge (3 - m) r$ *for $m \in \{0, 1, 2\}$;*
2. $\widehat{S}_3(x, y, \varepsilon) = -F_S(x, y, 0) + O(\varepsilon)$ *in $K[[\varepsilon]][x, y]_3$;*
3. $v_\varepsilon(\widehat{S}_m) \ge 1 - r$ *for all $m \ge 4$.*

*Consequently, for every monomial $U^p V^q$ of total degree $m = p + q \le 6$:*
- $v_\varepsilon\bigl(\widehat{L}_\varepsilon(U^p V^q)\bigr) \ge (3 - m) r$ *for $m \in \{0, 1, 2\}$;*
- $\widehat{L}_\varepsilon(U^p V^q) \in K[[\varepsilon]]$ *for $m = 3$, with constant term equal to $\binom{3}{p}^{-1} [x^p y^q]\bigl(-F_S(x, y, 0)\bigr)$;*
- $v_\varepsilon\bigl(\widehat{L}_\varepsilon(U^p V^q)\bigr) \ge 1 - r$ *for $m \in \{4, 5, 6\}$.*

*Proof.* Expand $H(x, y, z, \varepsilon) = \sum_{d=0}^4 H_d(x, y, \varepsilon) z^d$ with $H_d \in K[[\varepsilon]][x, y]_{4-d}$. Since $H(x, y, z, 0) = \det(S \oplus \langle z \rangle) = z F_S(x, y, z)$, we have:
- $H_0(x, y, 0) = 0$, hence $v_\varepsilon(H_0) \ge 1$;
- $H_1(x, y, 0) = F_S(x, y, 0)$;
- $v_\varepsilon(H_d) \ge 0$ for $d \in \{2, 3, 4\}$.

Thus $G(x, y, Z, \varepsilon) = \sum_{d=0}^4 G_d(x, y, \varepsilon) Z^d$ with $G_d := \varepsilon^{(d-1)r} H_d$ satisfies
$$v_\varepsilon(G_0) \ge 1 - r, \qquad G_1 = F_S(x, y, 0) + O(\varepsilon), \qquad v_\varepsilon(G_d) \ge (d - 1) r \quad (d = 2, 3, 4).$$
Next, expand
$$\frac{1}{\prod_{j=1}^5 (Z + g_j(\varepsilon))} = \sum_{k=0}^{\infty} (-1)^k h_k\bigl(g_1(\varepsilon), \dots, g_5(\varepsilon)\bigr)\, Z^{-(5+k)},$$
where $h_k$ is the $k$-th complete homogeneous symmetric polynomial; since $g_j(\varepsilon) \in K[[\varepsilon]][x, y]_1$, we have $h_k(g_1, \dots, g_5) \in K[[\varepsilon]][x, y]_k$ (valuation $\ge 0$) for all $k \ge 0$, with $h_0 = 1$. Multiplying by $G(x, y, Z, \varepsilon)$ and extracting the coefficient of $Z^{-(m+1)}$ gives
$$(-1)^m \widehat{S}_m(x, y, \varepsilon) = \sum_{d = \max(0, 4-m)}^{4} (-1)^{m+d-4} G_d(x, y, \varepsilon)\, h_{m+d-4}\bigl(g_1(\varepsilon), \dots, g_5(\varepsilon)\bigr).$$
Evaluating the minimum $\varepsilon$-valuation across the summands:
- For $m \in \{0, 1, 2\}$, every summand has $d \ge 4 - m \ge 2$, so $v_\varepsilon(G_d h_{m+d-4}) \ge (d - 1)r \ge (3 - m)r$.
- For $m = 3$, the $d = 1$ summand is $G_1 h_0 = F_S(x, y, 0) + O(\varepsilon)$, while the $d \in \{2, 3, 4\}$ summands all have valuation $\ge r \ge 1$; hence $-\widehat{S}_3 = F_S(x, y, 0) + O(\varepsilon)$.
- For $m \ge 4$, the $d = 0$ summand has valuation $\ge 1 - r$, and all $d \ge 1$ summands have valuation $\ge 0 > 1 - r$; hence $v_\varepsilon(\widehat{S}_m) \ge 1 - r$.

Finally, dividing by $\binom{m}{p} \in K^\times$ for $m \le 6$ transfers all three bounds verbatim to $\widehat{L}_\varepsilon(U^p V^q)$. $\square$

### 1.3 The $6 \times 6$ Block-Anti-Triangular Moment-Matrix Obstruction

**Theorem 1.2 (Uniform Elimination of All Clustered-Line Degenerations).** **[PROVED]**
*Let $K$ be an infinite field with $\mathrm{char}\,K \neq 2, 3, 5$, let $S \in \sigma_4^{\mathrm{sm}}(K)$ have $C_S(K) = \emptyset$, and let $\ell \in (K^3)^* \setminus \{0\}$. Then*
$$B_K(S \oplus \langle \ell \rangle) = 6.$$

*Proof.* Suppose for contradiction that $B_K(S \oplus \langle \ell \rangle) = 5$, and construct the moment functional $\widehat{L}_\varepsilon$ as in §1.1–§1.2. Write the binary cubic $f(x, y) := -F_S(x, y, 0) \in K[x, y]_3$ in binomial-normalized form:
$$f(x, y) = c_0 x^3 + 3 c_1 x^2 y + 3 c_2 x y^2 + c_3 y^3 \qquad (c_0, c_1, c_2, c_3 \in K).$$
Because $C_S(K) = \emptyset$, the binary cubic $f(x, y)$ has **no** root in $\mathbb{P}^1(K)$. Two consequences follow immediately:
1. $c_0 = f(1, 0) \neq 0$.
2. The $2 \times 3$ catalecticant matrix
   $$C_f := \begin{pmatrix} c_0 & c_1 & c_2 \\ c_1 & c_2 & c_3 \end{pmatrix}$$
   has **rank $2$**. Indeed, if $\mathrm{rank}\, C_f \le 1$, there would exist $(\lambda, \mu) \in K^2 \setminus \{(0, 0)\}$ with $\lambda (c_0, c_1, c_2) + \mu (c_1, c_2, c_3) = (0, 0, 0)$, whence
   $$f(\lambda, \mu) = \lambda^2(\lambda c_0 + \mu c_1) + 2\lambda\mu(\lambda c_1 + \mu c_2) + \mu^2(\lambda c_2 + \mu c_3) = 0,$$
   giving a root $[\lambda : \mu] \in \mathbb{P}^1(K)$, contradiction.

Since $\mathrm{rank}\, C_f = 2$, choose two degree-$2$ monomials $q_1, q_2 \in \{U^2, UV, V^2\}$ indexing two linearly independent columns of $C_f$, and let $B \in \mathrm{GL}_2(K)$ be the corresponding $2 \times 2$ submatrix of $C_f$ (so $\det B \neq 0$).

Form the $6 \times 6$ symmetric moment matrix $N(\varepsilon)$ indexed by the six monomials
$$\mathcal{I} = (b_1, b_2, b_3, b_4, b_5, b_6) := (1,\; U,\; V,\; q_1,\; q_2,\; U^3),$$
with degrees $(d_1, d_2, d_3, d_4, d_5, d_6) = (0, 1, 1, 2, 2, 3)$ and entries
$$N_{j, k}(\varepsilon) := \widehat{L}_\varepsilon(b_j b_k) = \sum_{i=1}^5 \widehat{\nu}_i(\varepsilon)\, b_j(\alpha_i, \beta_i)\, b_k(\alpha_i, \beta_i).$$
On the one hand, $N(\varepsilon) = V_\varepsilon \, \mathrm{diag}(\widehat{\nu}_1, \dots, \widehat{\nu}_5) \, V_\varepsilon^{\mathsf{T}}$ where $V_\varepsilon \in M_{6 \times 5}(K((\varepsilon)))$ has entries $b_j(\alpha_i, \beta_i)$, so $\mathrm{rank}_{K((\varepsilon))}\, N(\varepsilon) \le 5$ and therefore
$$\det N(\varepsilon) = 0 \quad \text{in } K((\varepsilon)).$$

On the other hand, expand $\det N(\varepsilon) = \sum_{\sigma \in S_6} \mathrm{sgn}(\sigma) \prod_{k=1}^6 N_{k, \sigma(k)}(\varepsilon)$. For each $\sigma \in S_6$, set $m_k := d_k + d_{\sigma(k)} \in \{0, 1, 2, 3, 4, 5, 6\}$. Since $\sum_{k=1}^6 d_k = 9$, we have $\sum_{k=1}^6 (m_k - 3) = 0$.
- **Block-anti-diagonal permutations ($m_k = 3$ for all $k = 1, \dots, 6$):** Such $\sigma$ must map $\{1\} \leftrightarrow \{U^3\}$ and $\{U, V\} \leftrightarrow \{q_1, q_2\}$. By Lemma 1.1, on entries with $m_k = 3$ we have $N_{1, 6}(\varepsilon) = c_0 + O(\varepsilon)$ and $N_{\{2,3\}, \{4,5\}}(\varepsilon) = B + O(\varepsilon)$ (and symmetrically $N_{\{4,5\}, \{2,3\}}(\varepsilon) = B^{\mathsf{T}} + O(\varepsilon)$). Summing over all $4$ block-anti-diagonal permutations yields the determinant of the block-anti-diagonal matrix
  $$\det \begin{pmatrix} 0 & 0 & 0 & c_0 \\ 0 & 0 & B & 0 \\ 0 & B^{\mathsf{T}} & 0 & 0 \\ c_0 & 0 & 0 & 0 \end{pmatrix} + O(\varepsilon) = -c_0^2 (\det B)^2 + O(\varepsilon),$$
  whose constant term $-c_0^2 (\det B)^2 \in K^\times$ is **nonzero**.
- **All remaining permutations ($\exists\, k$ with $m_k \neq 3$):** Set
  $$A := \sum_{m_k < 3} (3 - m_k) > 0, \qquad B' := \sum_{m_k > 3} (m_k - 3) > 0, \qquad q := \#\{k : m_k > 3\} \ge 1.$$
  Since $\sum_{k=1}^6 (m_k - 3) = 0$, we have $A = B'$. Because every $k$ with $m_k > 3$ contributes $m_k - 3 \ge 1$ to $B'$, we have $1 \le q \le B' = A$. Applying the valuation bounds of Lemma 1.1 to each factor $N_{k, \sigma(k)}(\varepsilon)$ (valuation $\ge (3 - m_k)r$ for $m_k \le 3$, and $\ge 1 - r$ for $m_k \in \{4, 5, 6\}$) gives
  $$v_\varepsilon\Bigl(\prod_{k=1}^6 N_{k, \sigma(k)}(\varepsilon)\Bigr) \ge \sum_{m_k < 3} (3 - m_k) r + \sum_{m_k > 3} (1 - r) = A r + q(1 - r) = (A - q) r + q \ge 0 + 1 = 1.$$
  Hence every non-block-anti-diagonal permutation contributes an element of $\varepsilon K[[\varepsilon]]$.

Combining both sums yields
$$\det N(\varepsilon) = -c_0^2 (\det B)^2 + O(\varepsilon) \neq 0 \quad \text{in } K[[\varepsilon]],$$
contradicting $\det N(\varepsilon) = 0$. Thus $B_K(S \oplus \langle \ell \rangle) \ge 6$; since $B_K(S \oplus \langle \ell \rangle) \le B_K(S) + 1 = 6$, we conclude $B_K(S \oplus \langle \ell \rangle) = 6$. $\square$

### 1.4 Unconditional Additivity, $4 \times 4 \times 3$ Hasse Failure, and Hardness

**Corollary 1.3 (Unconditional Border-Rank Additivity on $E \cup L$).** **[PROVED]**
*Let $K$ be any infinite field with $\mathrm{char}\,K \neq 2, 3, 5$ (in particular, any field of characteristic $0$), let $S \in K^3 \otimes K^3 \otimes K^3$ be a concise $3 \times 3 \times 3$ tensor with smooth determinantal cubic $C_S$, and let $\ell \in (K^3)^* \setminus \{0\}$. Then*
$$B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1.$$

*Proof.* Combine Theorem 1.2 (for $S \in \sigma_4^{\mathrm{sm}}(K)$ with $C_S(K) = \emptyset$) with the previously established additivity for $C_S(K) \neq \emptyset$ and for $S \notin \sigma_4^{\mathrm{sm}}(K)$. $\square$

**Corollary 1.4 (Explicit $4 \times 4 \times 3$ Border-Rank Hasse Failure at Rank $5$ vs. $6$).** **[PROVED]**
*Let $T_{\Sha} \in \mathrm{Sym}^3(\mathbb{Z}^3)$ be the explicit symmetric integer $3 \times 3 \times 3$ tensor associated to the $\Sha(\mathtt{681b3}/\mathbb{Q})[3]$ torsor (so $B_{\mathbb{Q}_v}(T_{\Sha}) = 4$ for all $v \le \infty$ and $B_{\mathbb{Q}}(T_{\Sha}) = 5$), and let $\ell \in (\mathbb{Z}^3)^* \setminus \{0\}$ be any nonzero linear form. Then $T_{\Sha} \oplus \langle \ell \rangle \in \mathbb{Z}^4 \otimes \mathbb{Z}^4 \otimes \mathbb{Z}^3$ satisfies*
$$B_{\mathbb{Q}_v}(T_{\Sha} \oplus \langle \ell \rangle) = 5 \quad \forall\, v \le \infty, \qquad \text{yet} \qquad B_{\mathbb{Q}}(T_{\Sha} \oplus \langle \ell \rangle) = 6.$$

*Proof.* Apply Corollary 1.3 over $K = \mathbb{Q}_v$ (giving $4 + 1 = 5$) and over $K = \mathbb{Q}$ (giving $5 + 1 = 6$). $\square$

**Corollary 1.5 (Arithmetic Hardness of $4 \times 4 \times 3$ Border Rank $\le 5$).** **[PROVED]**
*Deciding $B_{\mathbb{Q}}(T) \le 5$ for $4 \times 4 \times 3$ tensors over $\mathbb{Q}$ (even restricted to symmetric block-diagonal $E \cup L$ tensors) is at least as hard under polynomial-time many-one reduction as $\mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$.*

*Proof.* For any smooth $3 \times 3 \times 3$ tensor $S \in \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$, the map $S \mapsto S \oplus \langle z \rangle$ is computable in linear time and satisfies $B_{\mathbb{Q}}(S) \le 4 \iff B_{\mathbb{Q}}(S \oplus \langle z \rangle) \le 5$ by Corollary 1.3. $\square$

---

## 2. Quaternary Cubics ($4 \times 4 \times 4$ Symmetric Tensors): Generic Sylvester Pentahedral Decidability vs. the Escape Boundary

Let $K$ be a field of characteristic $0$, and let $V := \mathrm{Sym}^3(K^4)^* \cong K[x, y, z, w]_3$ ($\dim_K V = 20$) be the space of quaternary cubic forms. Each $f \in V$ corresponds to a totally symmetric $4 \times 4 \times 4$ tensor $T_f = \frac{1}{6} \mathrm{Hess}(f) \in \mathrm{Sym}^3(K^4)$, with Hessian quartic surface
$$H_f := V\bigl(\det \mathrm{Hess}(f)\bigr) \subset \mathbb{P}^3_K.$$
Consider the weighted and unweighted rank-$5$ Waring sum maps:
$$\Phi_5^{\mathrm{unwt}} : ((K^4)^*)^5 \longrightarrow V, \quad (\ell_1, \dots, \ell_5) \longmapsto \sum_{i=1}^5 \ell_i^3,$$
$$\Phi_5^{\mathrm{wt}} : (K \times (K^4)^*)^5 \longrightarrow V, \quad \bigl((c_i, \ell_i)\bigr)_{i=1}^5 \longmapsto \sum_{i=1}^5 c_i \ell_i^3.$$
By Sylvester's Pentahedral Theorem (1851; Clebsch 1861), $\Phi_5^{\mathrm{unwt}}$ is dominant of equal dimension $\dim ((K^4)^*)^5 = 20 = \dim V$ and is **generically finite** (generically identifiable up to permutation and cube roots of unity).

### 2.1 The Sylvester Hessian Surface and Its $10$ Nodes

**Lemma 2.1 (Hessian Quartic of a Smooth Sylvester Pentahedral Cubic).** **[PROVED; classical — Sylvester, Clebsch]**
*Let $f = \sum_{i=1}^5 c_i \ell_i^3 \in \overline{K}[x, y, z, w]_3$ with $c_i \in \overline{K}^\times$ and $\ell_1, \dots, \ell_5 \in (\overline{K}^4)^*$ in general linear position (every $4$-subset is a basis). Assume $V(f) \subset \mathbb{P}^3_{\overline{K}}$ is smooth. Then:*
1. *Up to a nonzero constant factor depending only on $\det(\ell_1, \dots, \ell_4)$ and $c_1, \dots, c_5$,*
   $$\det \mathrm{Hess}(f) \propto \sum_{i=1}^5 c_i^{-1} \prod_{j \neq i} \ell_j.$$
2. *The singular locus $\mathrm{Sing}(H_f)(\overline{K})$ consists of **exactly** the $\binom{5}{3} = 10$ vertices $P_{ijk} := \{\ell_i = \ell_j = \ell_k = 0\}$ ($1 \le i < j < k \le 5$) of the pentahedron, and every $P_{ijk}$ is an ordinary double point ($A_1$ node, Milnor number $\mu = 1$).*
3. *The $5$ Sylvester planes $H_m := \{\ell_m = 0\}$ ($m = 1, \dots, 5$) are **uniquely determined** by $\mathrm{Sing}(H_f)$ as the only planes in $\mathbb{P}^3_{\overline{K}}$ containing $6$ points of $\mathrm{Sing}(H_f)$; every other plane contains at most $4$ points of $\mathrm{Sing}(H_f)$.*

*Proof.*
*(1)* Choose coordinates over $\overline{K}$ with $\ell_1 = x, \ell_2 = y, \ell_3 = z, \ell_4 = w, \ell_5 = x + y + z + w$. Then $\frac{1}{6}\mathrm{Hess}(f) = \mathrm{diag}(c_1 \ell_1, c_2 \ell_2, c_3 \ell_3, c_4 \ell_4) + c_5 \ell_5 \mathbf{1}\mathbf{1}^{\mathsf{T}}$, whose determinant by Cauchy–Binet is $(c_1 c_2 c_3 c_4 c_5) \sum_{i=1}^5 c_i^{-1} \prod_{j \neq i} \ell_j$.

*(2)* Let $F_H := \sum_{i=1}^5 c_i^{-1} \prod_{j \neq i} \ell_j$. At $P_{123} = [0 : 0 : 0 : 1]$ (where $\ell_4 = \ell_5 = 1$), the Taylor expansion of $F_H$ in affine coordinates $(x, y, z)$ is
$$F_H(x, y, z, 1) = c_1^{-1} y z + c_2^{-1} x z + c_3^{-1} x y + O(3),$$
whose quadratic Hessian matrix has determinant $2(c_1 c_2 c_3)^{-1} \neq 0$; hence $P_{123}$ (and by symmetry every $P_{ijk}$) is an ordinary double point ($A_1$, Milnor number $\mu = 1$). Now let $p \in H_f(\overline{K})$ be any other point:
- If exactly one $\ell_i(p) = 0$ (say $\ell_1(p) = 0$), then $F_H(p) = c_1^{-1} \ell_2(p)\ell_3(p)\ell_4(p)\ell_5(p) \neq 0$, so $p \notin H_f$.
- If exactly two $\ell_i(p) = 0$ (say $\ell_1(p) = \ell_2(p) = 0$), then $\frac{\partial F_H}{\partial x}(p) = c_2^{-1} \ell_3(p)\ell_4(p)\ell_5(p) \neq 0$, so $p$ is smooth on $H_f$.
- If all five $\ell_i(p) \neq 0$, writing $F_H = (\prod \ell_j) \sum_{i=1}^5 c_i^{-1} \ell_i^{-1}$, vanishing of $F_H$ and $\nabla F_H$ at $p$ implies $\frac{\partial}{\partial x_k} (\sum_{i=1}^5 c_i^{-1} \ell_i^{-1}) = 0$ for $k = 1, 2, 3, 4$, i.e., $c_k^{-1} \ell_k(p)^{-2} + c_5^{-1} \ell_5(p)^{-2} = 0$ for $k = 1, 2, 3, 4$. Defining $q = [q_1 : q_2 : q_3 : q_4] \in \mathbb{P}^3(\overline{K})$ by $q_k := (c_k \ell_k(p))^{-1}$ ($k = 1, \dots, 4$), the equation $F_H(p) = 0$ gives $\ell_5(q) = \sum_{k=1}^4 q_k = -(c_5 \ell_5(p))^{-1}$, whence for every $k = 1, 2, 3, 4$:
  $$\frac{1}{3}\frac{\partial f}{\partial x_k}(q) = c_k q_k^2 + c_5 \ell_5(q)^2 = c_k^{-1} \ell_k(p)^{-2} + c_5^{-1} \ell_5(p)^{-2} = 0.$$
  Thus $q \in \mathrm{Sing}(V(f))(\overline{K})$, contradicting smoothness of $V(f)$.

*(3)* Each Sylvester plane $H_m$ contains the $\binom{4}{2} = 6$ vertices $P_{mab}$ ($a, b \neq m$). Conversely, let $H \subset \mathbb{P}^3_{\overline{K}}$ be any plane distinct from $H_1, \dots, H_5$. For each $m$, the intersection $H \cap H_m$ is a line, and any line in $H_m$ contains at most $3$ vertices of $H_m$ (the $6$ vertices of $H_m$ are the vertices of a complete quadrilateral, so no $4$ are collinear). Summing over $m = 1, \dots, 5$ and noting each vertex lies on $3$ Sylvester planes:
$$3\, |H \cap \{P_{ijk}\}| = \sum_{m=1}^5 |H \cap H_m \cap \{P_{ijk}\}| \le 15 \implies |H \cap \{P_{ijk}\}| \le 5.$$
Equality $|H \cap \{P_{ijk}\}| = 5$ would require $|H \cap H_m \cap \{P_{ijk}\}| = 3$ for all $m = 1, \dots, 5$, forcing $H \cap H_m$ to be one of the pentahedral edges $L_{ma} = H_m \cap H_a$ for every $m$; then $H$ would contain at least $3$ distinct edges $L_{ab}$, which is impossible since two edges either are skew (disjoint indices) or span one of the Sylvester planes $H_a$ (shared index). Thus $|H \cap \{P_{ijk}\}| \le 4$. $\square$

### 2.2 Interior Proper-Finite Decidability on $U_{\mathrm{Syl}}$

Define the Zariski-open **Sylvester interior** $U_{\mathrm{Syl}} \subset \mathrm{Sym}^3(K^4)^*$ to consist of all smooth quaternary cubics $f$ whose Hessian quartic $H_f$ has singular locus consisting of exactly $10$ isolated ordinary double points ($A_1$ nodes) in pentahedral position (equivalently, $f$ lies in the image of $\Phi_5^{\mathrm{unwt}}$ over $\overline{K}$ with smooth $V(f)$ and $\ell_1, \dots, \ell_5$ in general position). Its complement $\Sigma_{\mathrm{Syl}} := V \setminus U_{\mathrm{Syl}}$ is a proper Zariski-closed subset of $V$.

**Theorem 2.2 (Interior Proper-Finite Decidability for Quaternary Cubics).** **[PROVED modulo Milnor-number semicontinuity]**
*Let $K$ be a field of characteristic $0$, and let $f \in U_{\mathrm{Syl}}(K)$.*
1. *(No boundary escapes on $U_{\mathrm{Syl}}$)* *The rank-$5$ Waring maps $\Phi_5^{\mathrm{wt}}$ (modulo scaling and $S_5$) and $\Phi_5^{\mathrm{unwt}}$ are proper and finite over $U_{\mathrm{Syl}}$ (i.e., $U_{\mathrm{Syl}} \cap S_{\Phi_5} = \emptyset$). Consequently, exact and border Waring rank $\le 5$ coincide on $U_{\mathrm{Syl}}(K)$:*
   $$\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5 \iff \mathrm{wrank}_K^{\mathrm{wt}}(f) \le 5, \qquad \underline{\mathrm{wrank}}_K^{\mathrm{unwt}}(f) \le 5 \iff \mathrm{wrank}_K^{\mathrm{unwt}}(f) \le 5.$$
2. *(Exact Galois criterion)* *Let $\{H_1, \dots, H_5\}$ be the unique set of $5$ Sylvester planes of $f$ over $\overline{K}$ determined by $\mathrm{Sing}(H_f)$ (Lemma 2.1(3)). Then:*
   - *$\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 5 \iff$ all five planes $H_1, \dots, H_5$ are defined over $K$ (equivalently, the Galois action on the $5$ Sylvester planes is trivial);*
   - *$\mathrm{wrank}_K^{\mathrm{unwt}}(f) \le 5 \iff$ all five planes $H_m = \{\ell_m = 0\}$ are defined over $K$ and the unique coefficients $c_1, \dots, c_5 \in K^\times$ in $f = \sum_{m=1}^5 c_m \ell_m^3$ satisfy $c_m \in (K^\times)^3$ for all $m = 1, \dots, 5$.*
3. *(Unconditional decidability)* *Over any factorial computable field $K$ of characteristic $0$, membership in $U_{\mathrm{Syl}}(K)$ as well as all four predicates $\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 5$, $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5$, $\mathrm{wrank}_K^{\mathrm{unwt}}(f) \le 5$, and $\underline{\mathrm{wrank}}_K^{\mathrm{unwt}}(f) \le 5$ on $U_{\mathrm{Syl}}(K)$ are unconditionally decidable (and computable in polynomial time over $\mathbb{Q}$ via fixed-degree $0$-dimensional elimination and LLL factorization).*

*Proof.*
*(1)* Suppose $f(\varepsilon) = \sum_{i=1}^5 c_i(\varepsilon) \ell_i(\varepsilon)^3 \in K[[\varepsilon]][x, y, z, w]_3$ specializes to $f \in U_{\mathrm{Syl}}(K)$, with $c_i(\varepsilon) \in K((\varepsilon))^\times$ and $\ell_i(\varepsilon) \in K[[\varepsilon]][x, y, z, w]_1$ primitive. Since $f \in U_{\mathrm{Syl}}$, $V(f)$ is smooth, so $V(f(\varepsilon))$ is smooth over $F = K((\varepsilon))$. Moreover, $\ell_1(\varepsilon), \dots, \ell_5(\varepsilon)$ must be in general linear position over $F$: if some $4$-subset were linearly dependent (say $\ell_1, \dots, \ell_4$ all vanished at a point $p \in \mathbb{P}^3(F)$), then $F_H(\varepsilon)$ would vanish along the $1$-dimensional locus of a cone or acquire a singular point of multiplicity $\ge 3$ at $p$, whose specialization $p(0) \in \mathrm{Sing}(H_f)$ would have multiplicity $\ge 3$, contradicting that every point of $\mathrm{Sing}(H_f)$ is a double point ($A_1$).

Hence by Lemma 2.1(2), $\mathrm{Sing}(H_{f(\varepsilon)})$ consists of the $10$ ordinary double points $P_{ijk}(\varepsilon)$ over $F$. By properness of $\mathbb{P}^3$, each $P_{ijk}(\varepsilon)$ specializes to a point $P_{ijk}(0) \in \mathrm{Sing}(H_f)(K)$. By upper semicontinuity of the sum of local Milnor numbers under deformation of isolated hypersurface singularities, if two distinct $A_1$ nodes $P_{ijk}(\varepsilon)$ and $P_{i'j'k'}(\varepsilon)$ specialized to the same point $P \in \mathrm{Sing}(H_f)$, then $\mu(H_f, P) \ge 1 + 1 = 2$, contradicting $\mu(H_f, P) = 1$ for every $P \in \mathrm{Sing}(H_f)$. Therefore $\{P_{ijk}(0)\}$ consists of $10$ **distinct** points of $\mathrm{Sing}(H_f)$, hence equals all of $\mathrm{Sing}(H_f)$. By Lemma 2.1(3), the specialized planes $\{\ell_m(0) = 0\}$ must be the $5$ distinct Sylvester planes of $f$ in general linear position. Because $\ell_1(0)^3, \dots, \ell_5(0)^3$ are linearly independent in $K[x, y, z, w]_3$ (in coordinates $\ell_1(0) = x, \dots, \ell_5(0) = x+y+z+w$, the monomial $x^2 y$ appears only in $\ell_5(0)^3$, and then $x^3, y^3, z^3, w^3$ are linearly independent), the coefficients $c_i(\varepsilon)$ cannot have poles at $\varepsilon = 0$; thus $c_i(\varepsilon) \in K[[\varepsilon]]$ and $f = \sum_{i=1}^5 c_i(0) \ell_i(0)^3$. The unweighted case follows identically by absorbing $c_i(\varepsilon) = 1$ (since $c_i(\varepsilon)$ is a cube in $K[[\varepsilon]]^\times$ iff $c_i(0) \in (K^\times)^3$ by Hensel's lemma).

*(2)* Immediate from Lemma 2.1(3): $\mathrm{Gal}(\overline{K}/K)$ preserves $\mathrm{Sing}(H_f)$ and hence permutes $\{H_1, \dots, H_5\}$. Once each $H_m = \{\ell_m = 0\}$ is defined over $K$, the unique scalars $c_1, \dots, c_5 \in \overline{K}^\times$ in $f = \sum c_m \ell_m^3$ are Galois-invariant by linear independence of $\ell_1^3, \dots, \ell_5^3$, hence lie in $K^\times$. Unweighted rank $\le 5$ holds iff each $c_m$ is a cube in $K^\times$.

*(3)* Given $f \in K[x, y, z, w]_3$, smoothness of $V(f)$ and the condition that $\mathrm{Sing}(H_f) = V(\nabla \det \mathrm{Hess}(f))$ is a $0$-dimensional reduced scheme of degree $10$ with nondegenerate local quadratic Hessians (Milnor number $1$) are decidable by fixed-degree Gröbner-basis / elimination computation over $K$. On $U_{\mathrm{Syl}}(K)$, finding the $5$ planes containing $6$ points of $\mathrm{Sing}(H_f)$ reduces to a $0$-dimensional scheme of degree $5$ in $(\mathbb{P}^3_K)^*$, whose $K$-rational points are listed algorithmically over any factorial computable field $K$ (and in polynomial time over $\mathbb{Q}$ via LLL factorization of a degree-$5$ univariate polynomial); solving the $20 \times 5$ linear system for $c_1, \dots, c_5 \in K^\times$ and testing $c_m \in (K^\times)^3$ are immediate. $\square$

### 2.3 Contrast with Ternary Cubics and Stratification of the Escape Boundary $\Sigma_{\mathrm{Syl}}$

Theorem 2.2 illustrates the sharp geometric contrast predicted by the Unified Non-Properness Meta-Theorem (`Part 3`, Theorem 1.2 & Proposition 1.3):
- For **ternary cubics at Waring rank $\le 4$**, $\dim \mathrm{Sym}^3(\mathbb{C}^3)^* = 10 < 12 = 4 \times 3$, so the generic fibre has **dimension $1$** (the elliptic curve $H_f$), $S_{\Phi_4} = \mathrm{Sym}^3(\mathbb{C}^3)^*$, and arithmetic hardness ($\mathbf{SHA3\_SOL}_{2\text{-tors}}$) spreads across the entire smooth interior.
- For **quaternary cubics at Waring rank $\le 5$**, $\dim \mathrm{Sym}^3(\mathbb{C}^4)^* = 20 = 5 \times 4$ and $\Phi_5$ is **generically finite** ($\dim\text{ fibre} = 0$), so the entire interior $U_{\mathrm{Syl}}$ is proper-finite and decidable, and **all** exact-vs-border gaps and arithmetic hardness are compressed onto the **Sylvester escape boundary** $\Sigma_{\mathrm{Syl}} \subset \mathrm{Sym}^3(K^4)^*$.

**Proposition 2.3 (Boundary Strata of $\Sigma_{\mathrm{Syl}}$).** **[PROVED]**
*The Sylvester escape boundary $\Sigma_{\mathrm{Syl}}$ contains at least two geometrically distinct strata:*
1. *(Tangential border-gap stratum)* *The explicit cubic $f = x^2(y + z + w) + y^3 + z^3 + w^3$ satisfies $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) = 5 < 6 = \mathrm{wrank}_{\overline{K}}^{\mathrm{wt}}(f)$.*
2. *(Cone-plus-cube positive-dimensional-fibre stratum)* *Forms $F(x, y, z, w) = f(x, y, z) + w^3$ with $H_f$ smooth have reducible Hessian $H_F = \{w = 0\} \cup \mathrm{Cone}(H_f)$ (singular along the entire curve $H_f \subset \{w = 0\}$), and the complex fibre $(\Phi_5^{\mathrm{wt}})^{-1}(F)$ has dimension $\ge 1$ (parametrized by the $1$-dimensional family of rank-$4$ decompositions of $f$ plus $w^3$).*

*Proof.*
*(1)* The arc $\frac{1}{3\varepsilon}((x + \varepsilon(y + z + w))^3 - x^3) + y^3 + z^3 + w^3 \to f$ shows $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5$. Direct computation gives $\det \mathrm{Hess}(f) = -144 H_1$ with $H_1 := x^2(yz + yw + zw) - 3yzw(y + z + w)$, which is irreducible over $\overline{K}$ (it is linear in $x^2$ with coprime coefficients $yz+yw+zw$ and $-3yzw(y+z+w)$ whose ratio is not a square). In particular, $f \notin \sigma_4$, so $\underline{\mathrm{wrank}}_{\overline{K}}^{\mathrm{wt}}(f) = \underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) = 5$. Moreover, $V(f)$ is smooth over $\overline{K}$: $\nabla f = 0$ forces $2x(y+z+w) = 0$ and $x^2 + 3y^2 = x^2 + 3z^2 = x^2 + 3w^2 = 0$; if $x = 0$ then $y = z = w = 0$, while if $x \neq 0$ then $y, z, w \in \{\pm x/\sqrt{-3}\}$, so $y + z + w \neq 0$. Now suppose for contradiction that $f = \sum_{i=1}^5 c_i \ell_i^3$ over $\overline{K}$ ($c_i \neq 0$). If some $4$-subset of $\{\ell_1, \dots, \ell_5\}$ were linearly dependent (say $\ell_1, \dots, \ell_4$ spanned a $3$-space), then $f = g(u, v, t) + c_5 \ell_5^3$, forcing $\ell_5 \mid \det \mathrm{Hess}(f)$ and contradicting irreducibility of $H_1$. Hence $\ell_1, \dots, \ell_5$ are in general linear position, so by Lemma 2.1(2) every singular point of $H_f$ must be an $A_1$ node (quadratic tangent cone of rank $3$). Yet at $[0 : 1 : 0 : 0]$ (setting $y = 1$), $H_1(x, 1, z, w) = -3zw + x^2(z + w) - 3zw(z + w) + x^2 zw$ has quadratic tangent cone $-3zw$ of rank $2 < 3$, contradiction. Thus $\mathrm{wrank}_{\overline{K}}^{\mathrm{wt}}(f) \ge 6$; conversely, $f = \frac{1}{2}\sum_{u \in \{y, z, w\}} ((u + x/\sqrt{3})^3 + (u - x/\sqrt{3})^3)$ achieves $\mathrm{wrank}_{\overline{K}}^{\mathrm{wt}}(f) = 6$.
*(2)* Direct computation gives $\mathrm{Hess}(f + w^3) = \mathrm{Hess}(f) \oplus (6w)$, so $\det \mathrm{Hess}(F) = 6w \det \mathrm{Hess}(f)$, which vanishes to order $2$ along $\{w = 0\} \cap \mathrm{Cone}(H_f) \cong H_f$. Every rank-$4$ Waring decomposition $f = \sum_{i=1}^4 c_i \ell_i(x, y, z)^3$ over $\overline{K}$ (which forms a $1$-dimensional family indexed by $H_f$) yields a rank-$5$ decomposition $F = \sum_{i=1}^4 c_i \ell_i^3 + w^3$. $\square$

### 2.4 Explicit Quaternary Cubic Waring-Border-Rank Hasse Failure and Hardness on $\Sigma_{\mathrm{Syl}}$

Applying Theorem 1.2 to the cone-plus-cube stratum $F = f(x, y, z) + w^3 \subset \Sigma_{\mathrm{Syl}}$ yields an exact, unconditional arithmetic wall on the Sylvester escape boundary.

**Theorem 2.4 (Exact Quaternary Border-Rank Criterion on $f(x, y, z) + w^3$).** **[PROVED]**
*Let $K$ be any infinite field with $\mathrm{char}\,K \neq 2, 3, 5$ (in particular, any field of characteristic $0$), and let $f \in K[x, y, z]_3$ be a ternary cubic with smooth Hessian cubic $H_f = V(\det \mathrm{Hess}(f)) \subset \mathbb{P}^2_K$. Set $F(x, y, z, w) := f(x, y, z) + w^3 \in K[x, y, z, w]_3$, with associated totally symmetric $4 \times 4 \times 4$ tensor $T_F = \frac{1}{6}\mathrm{Hess}(F) \in \mathrm{Sym}^3(K^4)$. Then:*
1. $\underline{\mathrm{wrank}}_K(F) \le 5 \iff B_K(T_F) \le 5 \iff H_f(K) \neq \emptyset$.
2. *If $H_f(K) = \emptyset$, then*
   $$\underline{\mathrm{wrank}}_K(F) = \mathrm{wrank}_K(F) = B_K(T_F) = 6, \qquad \text{while} \qquad \underline{\mathrm{wrank}}_{\overline{K}}(F) = B_{\overline{K}}(T_F) = 5.$$

*Proof.*
- If $H_f(K) \neq \emptyset$, then by the unconditional smooth-Hessian ternary cubic border-rank criterion, $\underline{\mathrm{wrank}}_K(f) = 4$. Adding $w^3$ gives $B_K(T_F) \le \underline{\mathrm{wrank}}_K(F) \le 4 + 1 = 5$.
- Conversely, suppose $H_f(K) = \emptyset$. We have the chain of inequalities
  $$\underline{\mathrm{wrank}}_K(F) \ge B_K(T_F) \ge B_K\bigl(T_F|_{w = z}\bigr),$$
  where the first inequality holds by polarization of any Waring border-rank decomposition and the second holds because setting $w = z$ is a $K$-linear projection $K^4 \to K^3$ on the third mode of $T_F$, which cannot increase border rank. Evaluating $T_F(x, y, z, w) = T_f(x, y, z) \oplus \langle w \rangle$ at $w = z$ yields precisely the $4 \times 4 \times 3$ tensor
  $$T_F|_{w = z} = T_f \oplus \langle z \rangle \in K^4 \otimes K^4 \otimes K^3.$$
  Since $T_f \in \sigma_4^{\mathrm{sm}}(K)$ has smooth determinantal cubic $H_f$ with $H_f(K) = \emptyset$, Theorem 1.2 gives $B_K(T_f \oplus \langle z \rangle) = 6$. Therefore $6 \le B_K(T_F) \le \underline{\mathrm{wrank}}_K(F) \le \mathrm{wrank}_K(F) \le \mathrm{wrank}_K(f) + 1 = 5 + 1 = 6$, forcing equality throughout. Over $\overline{K}$, $H_f(\overline{K}) \neq \emptyset$, so $\underline{\mathrm{wrank}}_{\overline{K}}(F) = B_{\overline{K}}(T_F) = 5$ (and $\ge 5$ since $\det \mathrm{Hess}(F) = 6w \det \mathrm{Hess}(f)$ is not completely reducible). $\square$

**Corollary 2.5 (Explicit $8$-Term Integer Quaternary Cubic Waring-Border-Rank Hasse Failure and Escape-Boundary Hardness).** **[PROVED]**
1. *Let $f_{\Sha}(x, y, z) = 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 \in \mathbb{Z}[x, y, z]_3$ be the $7$-term $\Sha(\mathtt{681b3}/\mathbb{Q})[3]$ ternary cubic. Then the **$8$-term single-digit integer quaternary cubic***
   $$F_{\Sha}(x, y, z, w) := 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 + w^3 \in \mathbb{Z}[x, y, z, w]_3$$
   *lies on the Sylvester escape boundary $\Sigma_{\mathrm{Syl}}(\mathbb{Q})$ (with $\det \mathrm{Hess}(F_{\Sha}) = 3888\, w \, F_1(x, y, z)$) and violates the Hasse principle for both Waring border rank and $4 \times 4 \times 4$ symmetric tensor border rank:*
   $$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(F_{\Sha}) = B_{\mathbb{Q}_v}(T_{F_{\Sha}}) = 5 \quad \forall\, v \le \infty, \qquad \text{yet} \qquad \underline{\mathrm{wrank}}_{\mathbb{Q}}(F_{\Sha}) = \mathrm{wrank}_{\mathbb{Q}}(F_{\Sha}) = B_{\mathbb{Q}}(T_{F_{\Sha}}) = 6.$$
2. *Deciding $\underline{\mathrm{wrank}}_{\mathbb{Q}}(F) \le 5$ (or $B_{\mathbb{Q}}(T_F) \le 5$) for quaternary cubics on $\Sigma_{\mathrm{Syl}}(\mathbb{Q})$ is at least as hard under polynomial-time many-one reduction as $\mathbf{SHA3\_SOL}_{2\text{-tors}}$.*

*Proof.*
*(1)* Since $H_{f_{\Sha}}(\mathbb{Q}_v) \neq \emptyset$ for all $v \le \infty$ while $H_{f_{\Sha}}(\mathbb{Q}) = \emptyset$, apply Theorem 2.4 over $K = \mathbb{Q}_v$ and $K = \mathbb{Q}$.
*(2)* Combine Theorem 2.4 with the polynomial-time many-one equivalence $\mathbf{WARING\_BORDER4}_{\mathrm{sm}} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$ via $f(x, y, z) \mapsto f(x, y, z) + w^3$. $\square$

---

## 3. Ternary Quartics (Genus-$3$ Plane Quartics) at Waring Rank $\le 4, 5, 6$

Let $K$ be a field of characteristic $0$, and let $V := \mathrm{Sym}^4(K^3)^* \cong K[x, y, z]_4$ ($\dim_K V = 15$, $\mathbb{P}(V) \cong \mathbb{P}^{14}$) be the space of ternary quartic forms. For each $f \in V$, define its $6 \times 6$ symmetric **catalecticant** (apolarity) matrix
$$\mathrm{Cat}_2(f) : K[\partial_x, \partial_y, \partial_z]_2 \longrightarrow K[x, y, z]_2, \qquad D \longmapsto D(f).$$
For any linear form $\ell = a x + b y + c z$, $D(\ell^4) = 12 D(\ell)^2 \ell^2$, so $\mathrm{Cat}_2(\ell^4)$ has rank $1$, with image spanned by $\ell^2$ and kernel consisting of all dual conics vanishing at $[a : b : c] \in (\mathbb{P}^2)^*$. Thus $\mathrm{rank}\,\mathrm{Cat}_2(f) \le r$ for every $f \in \sigma_r(v_4(\mathbb{P}^2))$.

### 3.1 Sharp Correction on the Clebsch Hypersurface: Defectivity at Rank $5$

A common misconception is that Waring rank $\le 5$ is generically identifiable on the degree-$6$ Clebsch hypersurface $\sigma_5(v_4(\mathbb{P}^2)) = V(\det \mathrm{Cat}_2(f))$. In fact, this is **FALSE**:

**Proposition 3.1 (Refutation of Generic Identifiability on the Clebsch Hypersurface).** **[PROVED; defectivity due to Clebsch (1861)]**
*The claim that the rank-$5$ Waring map $\Phi_5 : ((K^3)^*)^5 \to \sigma_5(v_4(\mathbb{P}^2))$ is generically finite (identifiable) on the Clebsch hypersurface $\mathrm{Clebsch}(f) := \det \mathrm{Cat}_2(f) = 0$ is **FALSE**. Specifically:*
1. *$\sigma_5(v_4(\mathbb{P}^2)) = V(\det \mathrm{Cat}_2(f)) \subset \mathbb{P}^{14}$ is a defective secant variety of projective dimension $13$ (one less than the expected dimension $5 \times 3 - 1 = 14$).*
2. *The generic fibre of $\Phi_5$ over $\sigma_5(v_4(\mathbb{P}^2))$ has **dimension $1$** (for general $f \in \sigma_5$, the unique apolar conic $Q_f = V(\ker \mathrm{Cat}_2(f)) \cong \mathbb{P}^1$ reduces $f$ to a binary octic, whose apolar quintics form a $\mathbb{P}^1$-pencil).*
3. *By `Part 3`, Proposition 1.3(b), Jelonek's non-properness locus of $\Phi_5$ is the **entire** Clebsch hypersurface: $S_{\Phi_5} = \sigma_5(v_4(\mathbb{P}^2))$.*

*Proof.* For any $5$ general points $p_1, \dots, p_5 \in (\mathbb{P}^2_{\overline{K}})^*$, there is a unique smooth conic $Q \subset (\mathbb{P}^2_{\overline{K}})^*$ passing through $p_1, \dots, p_5$. Every $f = \sum_{i=1}^5 c_i \ell_i^4$ lies in $\ker(q : \mathrm{Sym}^4 \to \mathrm{Sym}^2)$, where $q \in \overline{K}[\partial_x, \partial_y, \partial_z]_2$ defines $Q$. Since $\dim \ker(q) = 15 - 6 = 9$ (corresponding to $H^0(Q, \mathcal{O}_Q(4)) \cong H^0(\mathbb{P}^1, \mathcal{O}(8))$), and $\sigma_5(v_8(\mathbb{P}^1)) = \mathbb{P}^8$ with $1$-dimensional generic fibre (as $5 \times 2 - 1 = 9 > 8$), the space of pairs $(Q, f)$ with $f \in \ker(q)$ has projective dimension $\dim \mathbb{P}^5 + \dim \mathbb{P}^8 = 5 + 8 = 13$. Hence $\dim \sigma_5(v_4(\mathbb{P}^2)) = 13$, the generic fibre of $\Phi_5$ has dimension $14 - 13 = 1$, and $S_{\Phi_5} = \sigma_5(v_4(\mathbb{P}^2))$ by `Part 3`, Proposition 1.3(b). $\square$

### 3.2 Proper-Finite Interior Decidability at Waring Rank $\le 4$

It is instead **rank $\le 4$** ($\sigma_4(v_4(\mathbb{P}^2))$, projective dimension $4 \times 3 - 1 = 11$) that is generically identifiable with a proper-finite interior. Define the Zariski-open subset $U_4 \subset \sigma_4(v_4(\mathbb{P}^2))$ consisting of all $f \in \sigma_4(v_4(\mathbb{P}^2))$ such that:
- $\mathrm{rank}\,\mathrm{Cat}_2(f) = 4$ (so $\ker \mathrm{Cat}_2(f)$ is a $2$-dimensional pencil of dual conics $\langle q_1, q_2 \rangle$), and
- the base locus $Z_f := V(q_1, q_2) \subset (\mathbb{P}^2_K)^*$ is $0$-dimensional reduced of degree $4$ (four distinct points over $\overline{K}$; by Bézout's theorem, no three are collinear, since a line containing $3$ points of $Z_f$ would lie in both $V(q_1)$ and $V(q_2)$).

**Theorem 3.2 (Interior Proper-Finite Decidability for Ternary Quartics at Rank $\le 4$).** **[PROVED]**
*Let $K$ be a field of characteristic $0$, and let $f \in U_4(K)$.*
1. *(Interior properness and identifiability)* *The rank-$4$ Waring map $\Phi_4$ is proper and finite over $U_4$ (i.e., $U_4 \cap S_{\Phi_4} = \emptyset$). Hence exact and border Waring rank $\le 4$ coincide on $U_4(K)$ (both weighted and unweighted).*
2. *(Exact Galois criterion and decidability)* *Weighted rank $\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 4$ holds if and only if all $4$ points of $Z_f = V(\ker \mathrm{Cat}_2(f))$ are $K$-rational (say $\ell_1, \dots, \ell_4 \in (K^3)^*$); unweighted rank $\mathrm{wrank}_K^{\mathrm{unwt}}(f) \le 4$ holds iff, in addition, the unique scalars $c_1, \dots, c_4 \in K^\times$ in $f = \sum_{i=1}^4 c_i \ell_i^4$ satisfy $c_i \in (K^\times)^4$. Over any factorial computable field $K$ of characteristic $0$, membership in $U_4(K)$ and all four rank-$\le 4$ predicates on $U_4(K)$ are unconditionally decidable (in polynomial time over $\mathbb{Q}$).*

*Proof.*
*(1)* Let $f(\varepsilon) = \sum_{i=1}^4 c_i(\varepsilon) \ell_i(\varepsilon)^4 \in K[[\varepsilon]][x, y, z]_4$ specialize to $f \in U_4(K)$. Since $\mathrm{rank}\,\mathrm{Cat}_2(f) = 4$ and $\mathrm{rank}\,\mathrm{Cat}_2(f(\varepsilon)) \le 4$, we have $\mathrm{rank}\,\mathrm{Cat}_2(f(\varepsilon)) = 4$ identically over $K[[\varepsilon]]$, so $\ker \mathrm{Cat}_2(f(\varepsilon))$ is a free rank-$2$ $K[[\varepsilon]]$-module generated by two dual conics $q_1(\varepsilon), q_2(\varepsilon)$ specializing to a basis of $\ker \mathrm{Cat}_2(f)$. Because $\mathrm{rank}\,\mathrm{Cat}_2(f(\varepsilon)) = 4$, the four Veronese vectors $v_2(\ell_i(\varepsilon))$ are linearly independent over $K((\varepsilon))$, so every $q(\varepsilon) \in \ker \mathrm{Cat}_2(f(\varepsilon))$ vanishes on all four points $\ell_i(\varepsilon) \in (\mathbb{P}^2)^*(K((\varepsilon)))$. Thus the reduced $4$-point scheme $\{\ell_1(\varepsilon), \dots, \ell_4(\varepsilon)\}$ coincides with the complete intersection $V(q_1(\varepsilon), q_2(\varepsilon))$ over $K((\varepsilon))$. Since $V(q_1(\varepsilon), q_2(\varepsilon))$ is flat over $K[[\varepsilon]]$ with **reduced** degree-$4$ special fibre $Z_f$, the four specializations $\ell_1(0), \dots, \ell_4(0) \in (\mathbb{P}^2)^*(K)$ must be the $4$ distinct points of $Z_f$ (no two can collide without creating non-reduced multiplicity in the flat limit). Since no three points of $Z_f$ are collinear, $\ell_1(0)^4, \dots, \ell_4(0)^4$ are linearly independent (their $\mathrm{Cat}_2$ images $v_2(\ell_i(0))$ are already linearly independent), so $c_i(\varepsilon)$ cannot have poles in $\varepsilon$; hence $c_i(\varepsilon) \in K[[\varepsilon]]$ and $f = \sum_{i=1}^4 c_i(0) \ell_i(0)^4$.

*(2)* Immediate from the uniqueness of $Z_f = V(\ker \mathrm{Cat}_2(f))$, linear independence of $\ell_1^4, \dots, \ell_4^4$, and algorithmic listing of $K$-points of a degree-$4$ $0$-dimensional scheme over any factorial computable field $K$ (solving a quartic over $\mathbb{Q}$ in polynomial time via LLL). $\square$

### 3.3 The Defective Clebsch Hypersurface ($\mathrm{wrank} \le 5$): Apolar-Conic Obstruction and Binary Octic Reduction

Even though $S_{\Phi_5} = \sigma_5(v_4(\mathbb{P}^2))$ has no proper-finite interior, the $1$-dimensional kernel of $\mathrm{Cat}_2(f)$ yields a sharp arithmetic obstruction and an exact reduction to binary octics.

**Theorem 3.3 (Apolar-Conic Obstruction and Binary Octic Reduction on the Clebsch Hypersurface).** **[PROVED]**
*Let $K$ be a field of characteristic $0$, and let $f \in K[x, y, z]_4$ satisfy $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ with smooth unique apolar conic $Q_f := V(\ker \mathrm{Cat}_2(f)) \subset (\mathbb{P}^2_K)^*$. Then:*
1. *(Decidable conic obstruction)* *If $Q_f(K) = \emptyset$, then*
   $$\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \ge 6 \qquad \text{while} \qquad \underline{\mathrm{wrank}}_{\overline{K}}^{\mathrm{wt}}(f) = 5.$$
   *Over $K = \mathbb{Q}$ (or any number field), the condition $Q_f(K) = \emptyset$ is decidable by Hasse–Minkowski / Hilbert symbols.*
2. *(Explicit integer harmonic counterexample)* *The integer harmonic ternary quartic*
   $$f_{\mathrm{harm}}(x, y, z) := (x^4 - 6x^2 y^2 + y^4) + 2(y^4 - 6y^2 z^2 + z^4) + 3(z^4 - 6z^2 x^2 + x^4) + 4(x^3 y - x y^3) + 5(y^3 z - y z^3)$$
   *satisfies $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{harm}}) = 5$ with unique apolar conic $Q_{f_{\mathrm{harm}}} = \{a^2 + b^2 + c^2 = 0\}$, whence $Q_{f_{\mathrm{harm}}}(\mathbb{R}) = \emptyset$ and*
   $$\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f_{\mathrm{harm}}) = 5 < 6 \le \underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{harm}}) \le \underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{harm}}).$$
3. *(Binary octic reduction when $Q_f(K) \neq \emptyset$)* *If $Q_f(K) \neq \emptyset$, any $K$-isomorphism $\varphi : \mathbb{P}^1_K \xrightarrow{\sim} Q_f$ pulls $f$ back to a binary octic $g_f \in K[s, t]_8$ such that $\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 5 \iff \mathrm{wrank}_K^{\mathrm{wt}}(g_f) \le 5$ (equivalently, the apolar pencil $(g_f)^\perp_5 \subset K[\partial_s, \partial_t]_5$ contains a binary quintic splitting into $5$ distinct $K$-linear factors).*

*Proof.*
*(1)* Suppose $f(\varepsilon) = \sum_{i=1}^5 c_i(\varepsilon) \ell_i(\varepsilon)^4 \in K[[\varepsilon]][x, y, z]_4$ specializes to $f$. Since $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and $\mathrm{rank}\,\mathrm{Cat}_2(f(\varepsilon)) \le 5$, $\ker \mathrm{Cat}_2(f(\varepsilon))$ is a free rank-$1$ $K[[\varepsilon]]$-module generated by a dual conic $q(\varepsilon)$ with $q(0) = q$. Because $\mathrm{rank}\,\mathrm{Cat}_2(f(\varepsilon)) = 5$, the five Veronese vectors $v_2(\ell_i(\varepsilon))$ are linearly independent over $K((\varepsilon))$, so $q(\varepsilon)(\ell_i(\varepsilon)) = 0$ for every $i = 1, \dots, 5$. Specializing $\varepsilon \to 0$ yields $K$-rational points $\ell_i(0) \in Q_f(K)$, contradicting $Q_f(K) = \emptyset$. Over $\overline{K}$, $Q_f \cong_{\overline{K}} \mathbb{P}^1_{\overline{K}}$ identifies $\ker(q : \mathrm{Sym}^4 \to \mathrm{Sym}^2)$ with $\overline{K}[s, t]_8$, every element of which lies in $\sigma_5(v_8(\mathbb{P}^1))$; combined with $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$, this gives $\underline{\mathrm{wrank}}_{\overline{K}}^{\mathrm{wt}}(f) = 5$.

*(2)* Direct computation verifies $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{harm}}) = 5$ and $\ker \mathrm{Cat}_2(f_{\mathrm{harm}}) = \langle \partial_x^2 + \partial_y^2 + \partial_z^2 \rangle$; apply (1) over $K = \mathbb{R}$ and $K = \mathbb{Q}$.

*(3)* Every weighted rank-$5$ decomposition $f = \sum_{i=1}^5 c_i \ell_i^4$ over $K$ has $\ell_i \in Q_f(K)$ (by the exact same kernel argument at $\varepsilon = 0$), and $\varphi^* : \ker(q) \xrightarrow{\sim} K[s, t]_8$ maps $v_4(Q_f)$ isomorphically onto $v_8(\mathbb{P}^1_K)$, preserving weighted rank-$5$ decompositions bijectively. $\square$

### 3.4 Generic Ternary Quartics at Rank $\le 6$ and Comparative Taxonomy

**Proposition 3.4 (Non-Properness and Fano $3$-Fold Compactification at Rank $\le 6$).** **[PROVED MODULO Mukai (1992, 2004) and Ranestad–Schreyer (2000)]**
*For ternary quartics at Waring rank $\le 6$, the sum map $\Phi_6 : ((\mathbb{C}^3)^*)^6 \to \mathrm{Sym}^4(\mathbb{C}^3)^*$ is dominant with **generic fibre of dimension $3$** ($6 \times 3 - 15 = 3$). Consequently:*
1. *Jelonek's non-properness locus is the entire ambient space: $S_{\Phi_6} = \mathrm{Sym}^4(\mathbb{C}^3)^* \cong \mathbb{A}^{15}$ (by `Part 3`, Proposition 1.3(b)).*
2. *For a general ternary quartic $f \in \mathrm{Sym}^4(K^3)^*$, the natural projective compactification $\mathrm{VSP}(f, 6)$ of the quotient $(\Phi_6^{\mathrm{wt}})^{-1}(f) / (\mathbb{G}_m^6 \rtimes S_6)$ is a smooth prime Fano $3$-fold $V_{22}$ of genus $12$ and Picard rank $1$ (Mukai 1992, 2004; Ranestad–Schreyer 2000), defined over $K$.*
3. *By the Proper-Model Compactification Theorem (`Part 3`, Theorem 1.2(4)), $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 6$ is governed by $K$-rational points on this $3$-dimensional projective Fano fibre (which can fail to exist even over $\mathbb{R}$, reflecting the real typical Waring ranks $6$ and $7$ of ternary quartics).*

The following table summarizes the exact landscape across all low-rank symmetric and $3$-way tensor regimes established in this program:

| Problem / Format | Target Secant $\sigma_r$ | Generic Fibre $\dim$ | Proper-Finite Interior | Compactified Fibre / Arithmetic Wall |
|---|---|---|---|---|
| Ternary cubics, $r = 4$ | $\sigma_4 = \mathbb{P}^9$ | $1$ | **Empty** ($S_{\Phi_4} = \mathbb{P}^9$) | Smooth genus-$1$ Hessian cubic $H_f$ ($\chi = 0$); $\equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$; $7$-term Hasse failure $f_{\Sha}$ |
| $4 \times 4 \times 3$ tensors, $r = 5$ on $E \cup L$ | $S \oplus \langle \ell \rangle \subset \sigma_5$ | $\ge 1$ | Boundary stratum | Unconditional $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ ($\mathrm{char} \neq 2, 3, 5$); $\ge_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$; Hasse failure $T_{\Sha} \oplus \langle \ell \rangle$ |
| Quaternary cubics, $r = 5$ | $\sigma_5 = \mathbb{P}^{19}$ | **$0$ (identifiable)** | **$U_{\mathrm{Syl}}$** ($10$ $A_1$-nodes of $H_f$): **decidable** | Escape boundary $\Sigma_{\mathrm{Syl}}$ hits $f + w^3$: $\ge_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$; $8$-term Hasse failure $F_{\Sha}$ |
| Ternary quartics, $r = 4$ | $\sigma_4 \subset \mathbb{P}^{14}$ ($\dim 11$) | **$0$ (identifiable)** | **$U_4$** ($4$ base points of $\ker \mathrm{Cat}_2$): **decidable** | Boundary $\sigma_4 \setminus U_4$ (non-reduced / higher-corank catalecticant) |
| Ternary quartics, $r = 5$ | Clebsch $\sigma_5 = V(\det \mathrm{Cat}_2)$ ($\dim 13$, defective) | $1$ | **Empty** ($S_{\Phi_5} = \sigma_5$) | Unique apolar conic $Q_f$ (decidable obstruction $Q_f(K) = \emptyset$, e.g. $f_{\mathrm{harm}}$) $\to$ binary octic $g_f$ |
| Ternary quartics, $r = 6$ | $\sigma_6 = \mathbb{P}^{14}$ | $3$ | **Empty** ($S_{\Phi_6} = \mathbb{P}^{14}$) | Prime Fano $3$-fold $\mathrm{VSP}(f, 6) \cong V_{22}$ |

---

## 4. Open Problems

1. **Characteristic $5$ for $E \cup L$ Border-Rank Additivity.** **[OPEN]** Theorem 1.2 assumes $\mathrm{char}\,K \neq 2, 3, 5$ solely because the $6 \times 6$ moment-matrix entries of degree $5$ and $6$ invert $\binom{5}{p}$ and $\binom{6}{p}$ ($p \in \{1, 2, 3, 4\}$). Does $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ also hold over infinite fields of characteristic $5$ when $S \in \sigma_4^{\mathrm{sm}}(K)$ and $C_S(K) = \emptyset$?
2. **Decidability on the Clebsch Hypersurface When $Q_f(\mathbb{Q}) \neq \emptyset$.** **[OPEN]** When $f \in \mathbb{Q}[x, y, z]_4$ has $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and $Q_f(\mathbb{Q}) \neq \emptyset$, Theorem 3.3(3) reduces $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}}(f) \le 5$ to deciding whether a $\mathbb{Q}$-pencil of binary quintics $(g_f)^\perp_5$ contains a quintic splitting completely into $5$ distinct $\mathbb{Q}$-linear factors. Is this $1$-dimensional splitting problem decidable over $\mathbb{Q}$, and does it admit a Hasse failure?
3. **Rational Points and Hasse Principle on $\mathrm{VSP}(f, 6) \cong V_{22}$.** **[OPEN]** For smooth ternary quartics $f \in \mathbb{Q}[x, y, z]_4$, does $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f) \le 6$ satisfy the Hasse principle (or Brauer–Manin obstruction) via the prime Fano $3$-fold $\mathrm{VSP}(f, 6) \cong V_{22}$, or can one construct an explicit integer ternary quartic with $\underline{\mathrm{wrank}}_{\mathbb{Q}_v}^{\mathrm{wt}}(f) \le 6$ for all $v \le \infty$ yet $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f) \ge 7$?
