# All-Order ($d \ge 3$) Concise Border-Rank Hasse Failure Towers, an Explicit Degree-$4$ Clebsch Ternary Quartic Hasse Failure, and the Arithmetic of Mukai's $\mathrm{VSP}(f, 6) \cong V_{22}$

## Abstract

We establish three main results advancing the arithmetic complexity of higher-order tensor border rank and degree-$4$ Waring border rank over $\mathbb{Q}$ and general fields:

1. **All-Order ($d \ge 3$) Concise Tensor Border-Rank Hasse Failure Towers and Universal Hardness (§1.1).**
   Combining mode-contraction invariance with the all-dimension cubic border-rank dichotomy, we construct explicit concise $d$-tensors violating the Hasse principle for algebraic border rank in **every** tensor order $d \ge 3$ and **every** format $n_1 \times \dots \times n_d$ satisfying (up to mode permutation) $n_1 = n_2 = n_3 = n \ge 3$ and $1 \le n_k \le n - 2$ for $k = 4, \dots, d$ (in particular, concise formats with all mode dimensions $\ge 3$ for every $d \ge 3$ and every $n \ge 5$, as well as non-concise formats $n_1 \times \dots \times n_d$ for all $n_i \ge 3$):
   $$B_{\mathbb{Q}_v}\bigl(T_{\Sha}(n; n_4, \dots, n_d)\bigr) = n + 1 \quad (\forall\, v \le \infty), \qquad B_{\mathbb{Q}}\bigl(T_{\Sha}(n; n_4, \dots, n_d)\bigr) = n + 2.$$
   Consequently, for every order $d \ge 3$ and every such format, deciding $B_{\mathbb{Q}}(T) \le n + 1$ is at least as hard under polynomial-time many-one reduction as $\mathbf{SHA3\_SOL}_{2\text{-tors}}$. We also prove a general multi-mode pole-free border substitution lemma for $d$-tensors and identify why the threshold $n_k \le n - 2$ is sharp for constant-contraction lifts.

2. **First Explicit Degree-$4$ Clebsch Ternary Quartic Violating the Hasse Principle for Waring Border Rank (§1.2).**
   Using the exact polynomial identity
   $$s(-13 s^2 + 51 s t + 27 t^2)^2 + 20\, t(11 s^2 + s t - 2 t^2)^2 = (169 s + 80 t)(s^2 + 3 s t + t^2)^2,$$
   we construct an explicit integer Clebsch ternary quartic $f_{\mathrm{Cl}} \in \mathbb{Z}[x, y, z]_4$ with $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{Cl}}) = 5$, smooth $\mathbb{Q}$-split unique apolar conic $Q_{f_{\mathrm{Cl}}} = \{u w - v^2 = 0\}$ ($Q_{f_{\mathrm{Cl}}}(\mathbb{Q}) \neq \emptyset$), and base-point-free apolar quintic pencil $\mathcal{P}(g_{f_{\mathrm{Cl}}}) = \langle P_1, P_2 \rangle$ whose binary octic discriminant factors as
   $$\Delta(a P_1 + b P_2) = 2^8 \cdot 5^6 \cdot 11^4 \cdot a^2 b^2 (a - b)^2 \cdot H(a, b)$$
   with $H(a, b)$ strictly negative definite over $\mathbb{R}$. The three non-squarefree fibers $P_1, P_2, P_1 + P_2$ split over $\mathbb{Q}(\sqrt{445})$, $\mathbb{Q}(\sqrt{89})$, and $\mathbb{Q}(\sqrt{5})$ respectively; quadratic reciprocity guarantees that at least one of $\{5, 89, 445\}$ is a square in $\mathbb{Q}_v^\times$ for **every** place $v \le \infty$, while negative definiteness of $H(a, b)$ rules out all other rational fibers. Thus $f_{\mathrm{Cl}}$ violates the Hasse principle for degree-$4$ weighted Waring border rank unconditionally:
   $$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}^{\mathrm{wt}}(f_{\mathrm{Cl}}) = 5 \quad (\forall\, v \le \infty), \qquad \underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{Cl}}) \ge 6.$$

3. **Arithmetic of Mukai's $\mathrm{VSP}(f, 6) \cong V_{22}$ for Generic Ternary Quartics (§2).**
   For a generic ternary quartic $f \in K[x, y, z]_4$ ($\mathrm{char}\,K = 0$), Mukai's compactified variety of sums of $6$ powers $\mathrm{VSP}(f, 6)$ is a smooth prime Fano $3$-fold $V_{22}$ of genus $12$ and index $1$. We prove three sharp arithmetic structural results:
   - *(Trace decompositions vs. $K$-split rank $6$)* A $K$-point $[\Gamma] \in \mathrm{VSP}^\circ(f, 6)(K)$ corresponds to a unique Galois-invariant apolar $6$-tuple and a $K$-rational trace decomposition $f = \sum_{j=1}^m \mathrm{Tr}_{L_j/K}(c_j \ell_j^4)$ ($\sum [L_j : K] = 6$), which yields a $K$-split rank-$6$ Waring decomposition if and only if its class $\delta([\Gamma]) \in H^1(K, S_6)$ in the finite étale $S_6$-torsor $\widetilde{\mathrm{VSP}}^\circ(f, 6) \to \mathrm{VSP}^\circ(f, 6)$ is trivial.
   - *(Vanishing of the Brauer group)* By $\overline{K}$-rationality of $V_{22}$ and triviality of the Galois action on $\operatorname{Pic}(\overline{V_{22}}) = \mathbb{Z}(-K_{V_{22}})$, both the algebraic and transcendental Brauer groups vanish: $\mathrm{Br}(V_{22}) / \mathrm{Br}_0(V_{22}) = 0$, so $V_{22}(\mathbb{A}_K)^{\mathrm{Br}} = V_{22}(\mathbb{A}_K)$ over every number field $K$. Thus $V_{22}$ carries **no** Brauer–Manin obstruction, in sharp contrast to the non-abelian $S_6$-splitting obstruction on $\widetilde{\mathrm{VSP}}^\circ(f, 6)$.
   - *(Open real border-rank obstruction)* Working over the ordered field $\mathbb{R}((\varepsilon))$, we give a self-contained convexity proof that any real ternary quartic $f$ whose middle catalecticant $\mathrm{Cat}_2(f)$ has signature $(5, 1)$ and which changes sign $4$ times on some real line satisfies $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f) \ge 7$. Evaluating at the smooth integer quartic $f_{\mathrm{BBO}} = 10 z^4 + 20(x^2 y^2 + x^2 z^2 + y^2 z^2) - x^4 - y^4$ yields a nonempty Euclidean-open set of generic Mukai ternary quartics with $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f) = 6 < 7 \le \underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f) \le \underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f)$.

---

## Summary of Results

| # | Result | Status | Section |
|---|---|---|---|
| Lem 1.1 | Mode-contraction lower bound and rank-$1$ tensoring invariance $B_K(T \otimes v_4 \otimes \dots \otimes v_d) = B_K(T)$ for $d$-tensors over arbitrary fields | **PROVED** | §1.1 |
| Lem 1.2 | Multi-mode pole-free border substitution for $d$-tensors $T + w_1 \otimes \dots \otimes w_d$ with new basis vectors in $\ge 2$ modes | **PROVED** | §1.1 |
| Thm 1.3 | All-order ($d \ge 3$), all-format concise border-rank Hasse failure tower $T_{\Sha}(n; n_4, \dots, n_d)$ ($n_1 = n_2 = n_3 = n \ge 3$, $1 \le n_k \le n - 2$) and polynomial-time $\mathbf{SHA3\_SOL}_{2\text{-tors}}$ hardness | **PROVED** | §1.1 |
| Lem 1.4 | Exact coprime double-root quintic pencil identity $P_1 + P_2 = P_3$ with splitting fields $\mathbb{Q}(\sqrt{445}), \mathbb{Q}(\sqrt{89}), \mathbb{Q}(\sqrt{5})$ and negative-definite discriminant conic $H(a, b)$ | **PROVED** | §1.2 |
| Thm 1.5 | Explicit integer Clebsch ternary quartic $f_{\mathrm{Cl}} \in \mathbb{Z}[x, y, z]_4$ with $Q_{f_{\mathrm{Cl}}}(\mathbb{Q}) \neq \emptyset$, $\underline{\mathrm{wrank}}_{\mathbb{Q}_v}^{\mathrm{wt}}(f_{\mathrm{Cl}}) = 5$ ($\forall\, v \le \infty$), and $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{Cl}}) \ge 6$ | **PROVED** | §1.2 |
| Prop 2.1 | Correspondence between $\mathrm{VSP}^\circ(f, 6)(K)$ and Galois-invariant trace decompositions vs. the $S_6$-torsor criterion for $\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 6$ | **PROVED** | §2.1 |
| Thm 2.2 | Triviality of the algebraic and transcendental Brauer groups $\mathrm{Br}(\mathrm{VSP}(f, 6)) = \mathrm{Br}_0(\mathrm{VSP}(f, 6))$ and absence of Brauer–Manin obstruction on $V_{22}$ | **PROVED** (modulo Mukai 1992 / Iskovskikh 1978) | §2.2 |
| Thm 2.3 | Signature-$(5, 1)$ convexity obstruction forcing $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f) \ge 7$ over the ordered field $\mathbb{R}((\varepsilon))$ | **PROVED** | §2.3 |
| Cor 2.4 | Explicit smooth integer quartic $f_{\mathrm{BBO}}$ and nonempty Euclidean-open set of generic Mukai ternary quartics with $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f) = 6 < 7 \le \underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f)$ | **PROVED** | §2.3 |
| Open 3.1–3.3 | Concise cubical $n^{\times d}$ ($d \ge 4$) and $B_{\mathbb{Q}}(T_{f_{\mathrm{Cl}}})$; all-degree $d \ge 5$ symmetric Hasse failures and exact-rank Clebsch Hasse failures; Hasse principle on the $S_6$-torsor $\widetilde{\mathrm{VSP}}^\circ(f, 6)$ | **OPEN** | §3 |

---

## Conventions

Throughout this paper, let $K$ be a field.
- For an order-$d$ tensor $T \in K^{n_1} \otimes \dots \otimes K^{n_d}$ ($d \ge 3$), $B_K(T)$ denotes its **algebraic border rank** over $K$: the minimum integer $r \ge 0$ such that there exist $v_{i, k}(\varepsilon) \in K((\varepsilon))^{n_k}$ ($1 \le i \le r$, $1 \le k \le d$) satisfying
  $$\sum_{i=1}^{r} v_{i, 1}(\varepsilon) \otimes \dots \otimes v_{i, d}(\varepsilon) \in T + \varepsilon K[[\varepsilon]]^{n_1 \times \dots \times n_d}.$$
  A tensor $T \in K^{n_1} \otimes \dots \otimes K^{n_d}$ is **concise** if its $k$-th mode flattening $T_{(k)} : (K^{n_k})^* \to \bigotimes_{j \neq k} K^{n_j}$ is injective (has rank $n_k$) for every $k \in \{1, \dots, d\}$.
- For a homogeneous form $F \in K[x_1, \dots, x_n]_d$ ($\mathrm{char}\,K \nmid d!$), $\mathrm{wrank}_K^{\mathrm{wt}}(F)$ and $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(F)$ denote its **weighted Waring rank** and **weighted Waring border rank** over $K$, i.e., the minimum $r$ such that $F = \sum_{i=1}^r c_i \ell_i^d$ ($c_i \in K$, $\ell_i \in K[x_1, \dots, x_n]_1$) or $\sum_{i=1}^r c_i(\varepsilon) \ell_i(\varepsilon)^d \in F + \varepsilon K[[\varepsilon]][x_1, \dots, x_n]_d$ ($c_i(\varepsilon) \in K((\varepsilon))$, $\ell_i(\varepsilon) \in K((\varepsilon))[x_1, \dots, x_n]_1$), respectively.
- For a degree-$4$ form $f \in K[x, y, z]_4$ ($\mathrm{char}\,K = 0$), $\mathrm{Cat}_2(f)$ denotes the $6 \times 6$ symmetric middle catalecticant matrix representing the apolar contraction map $K[\partial_x, \partial_y, \partial_z]_2 \to K[x, y, z]_2$, $q \mapsto q(f)$.
- We denote by $f_{\Sha}(x, y, z) := 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 \in \mathbb{Z}[x, y, z]_3$ the explicit $7$-term $\Sha(\mathtt{681b3}/\mathbb{Q})[3]$ ternary cubic whose smooth Hessian cubic satisfies $H_{f_{\Sha}}(\mathbb{Q}_v) \neq \emptyset$ for all places $v \le \infty$ while $H_{f_{\Sha}}(\mathbb{Q}) = \emptyset$, and by $T_{f_{\Sha}} \in \mathrm{Sym}^3(\mathbb{Q}^3) \subset \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$ its polarized symmetric $3 \times 3 \times 3$ tensor.

---

## 1. All-Order ($d \ge 3$) Concise Border-Rank Hasse Failures and Degree-$4$ Clebsch Quartics

### 1.1 Constant-Contraction Reduction and the All-Order ($d \ge 3$) Concise Border-Rank Hasse Failure Tower

We first record two elementary, characteristic-free tools for $d$-tensors over an arbitrary field $K$.

**Lemma 1.1 (Mode-Contraction Lower Bound and Rank-$1$ Tensoring Invariance).** **[PROVED]**
*Let $K$ be an arbitrary field, $d \ge 3$, and $T \in V_1 \otimes \dots \otimes V_d$ a $d$-tensor over $K$.*
1. *For any $K$-linear maps $\phi_k : V_k \to W_k$ ($1 \le k \le d$), the constant-coefficient contraction $\Phi := \phi_1 \otimes \dots \otimes \phi_d$ satisfies*
   $$B_K\bigl(\Phi(T)\bigr) \le B_K(T).$$
2. *In particular, for any $3$-tensor $S \in V_1 \otimes V_2 \otimes V_3$ and any nonzero vectors $v_4 \in V_4, \dots, v_d \in V_d$,*
   $$B_K\bigl(S \otimes v_4 \otimes \dots \otimes v_d\bigr) = B_K(S).$$

*Proof.*
*(1)* Extend $\phi_k$ $K((\varepsilon))$-linearly to $V_k \otimes_K K((\varepsilon)) \to W_k \otimes_K K((\varepsilon))$. Because each $\phi_k$ has entries in $K \subset K[[\varepsilon]]$ (zero poles), applying $\Phi$ to any rank-$r$ border decomposition $T(\varepsilon) = \sum_{i=1}^r v_{i,1}(\varepsilon) \otimes \dots \otimes v_{i,d}(\varepsilon) \in T + \varepsilon K[[\varepsilon]] \otimes (V_1 \otimes \dots \otimes V_d)$ yields
$$\Phi(T(\varepsilon)) = \sum_{i=1}^r \phi_1(v_{i,1}(\varepsilon)) \otimes \dots \otimes \phi_d(v_{i,d}(\varepsilon)) \in \Phi(T) + \varepsilon K[[\varepsilon]] \otimes (W_1 \otimes \dots \otimes W_d),$$
giving $B_K(\Phi(T)) \le r$.

*(2)* The inequality $B_K(S \otimes v_4 \otimes \dots \otimes v_d) \le B_K(S)$ is immediate by tensoring each rank-$1$ summand of a border decomposition of $S$ with $v_4 \otimes \dots \otimes v_d$. Conversely, choose $K$-linear functionals $\lambda_k \in V_k^*$ with $\lambda_k(v_k) = 1$ for $k = 4, \dots, d$, and apply (1) with $\Phi = \mathrm{id}_{V_1} \otimes \mathrm{id}_{V_2} \otimes \mathrm{id}_{V_3} \otimes \lambda_4 \otimes \dots \otimes \lambda_d$ (mapping $S \otimes v_4 \otimes \dots \otimes v_d \mapsto S$) to obtain $B_K(S) \le B_K(S \otimes v_4 \otimes \dots \otimes v_d)$. $\square$

**Lemma 1.2 (Multi-Mode Pole-Free Border Substitution for $d$-Tensors).** **[PROVED]**
*Let $K$ be an arbitrary field, $d \ge 3$, and let $T' := T + w_1 \otimes \dots \otimes w_d \in K^{m_1} \otimes \dots \otimes K^{m_d}$ where $T$ has zero last coordinate in two distinct modes $k \neq \ell$, while $w_k = e_{m_k}$ and $w_\ell = e_{m_\ell}$ (the remaining $w_j \in K^{m_j}$ for $j \notin \{k, \ell\}$ are arbitrary). If $T'(\varepsilon) = \sum_{i=1}^r v_{i,1}(\varepsilon) \otimes \dots \otimes v_{i,d}(\varepsilon) \in T' + \varepsilon K[[\varepsilon]]^{m_1 \times \dots \times m_d}$ is a rank-$r$ border decomposition over $K((\varepsilon))$ and there exists an index $i_0 \in \{1, \dots, r\}$ whose primitive mode-$k$ limit $\tilde{v}_{i_0, k}(0)$ has **nonzero** $m_k$-th coordinate, then*
$$B_K(T) \le r - 1.$$

*Proof.* Write the primitive mode-$k$ factor as $\tilde{v}_{i_0, k}(\varepsilon) = (\tilde{u}(\varepsilon), \gamma(\varepsilon)) \in K[[\varepsilon]]^{m_k - 1} \oplus K[[\varepsilon]]$. By hypothesis, $\gamma(0) \neq 0$, so $\gamma(\varepsilon) \in K[[\varepsilon]]^\times$ and $u(\varepsilon) := \gamma(\varepsilon)^{-1} \tilde{u}(\varepsilon) \in K[[\varepsilon]]^{m_k - 1}$ has no poles. Define $P_\varepsilon : K[[\varepsilon]]^{m_k} \to K[[\varepsilon]]^{m_k - 1}$ by $P_\varepsilon(w, \gamma) := w - \gamma u(\varepsilon)$ in mode $k$, let $\pi_\ell : K[[\varepsilon]]^{m_\ell} \to K[[\varepsilon]]^{m_\ell - 1}$ drop the $m_\ell$-th coordinate in mode $\ell$, and set $\phi_j := \mathrm{id}$ for all $j \notin \{k, \ell\}$. Applying $\Phi_\varepsilon := \phi_1 \otimes \dots \otimes \phi_d$ to $T'(\varepsilon)$ kills the $i_0$-th summand (since $P_\varepsilon(v_{i_0, k}(\varepsilon)) = 0$), fixes $T$ identically (since $T$ has zero $m_k$-th and $m_\ell$-th coordinates), kills $w_1 \otimes \dots \otimes w_d$ (since $\pi_\ell(e_{m_\ell}) = 0$), and preserves $\varepsilon K[[\varepsilon]]$ (since all entries of $\Phi_\varepsilon$ lie in $K[[\varepsilon]]$). Thus $B_K(T) \le r - 1$. $\square$

We now prove the all-order concise border-rank Hasse failure theorem by reducing concise $d$-tensors via constant contractions to the all-dimension $3$-tensor tower $T_{F^{(n)}} = T_f \oplus \langle 1 \rangle_3^{\oplus (n-3)}$.

**Theorem 1.3 (All-Order, All-Format Concise Border-Rank Hasse Failure Tower and Hardness).** **[PROVED]**
*Let $d \ge 3$ and let $(n_1, \dots, n_d)$ be any tuple of positive integers satisfying (up to permuting modes)*
$$n_1 = n_2 = n_3 = n \ge 3, \qquad 1 \le n_k \le n - 2 \quad (\forall\, k = 4, \dots, d).$$
*For any ternary cubic $f \in K[x, y, z]_3$ with smooth Hessian cubic $H_f$ over an infinite field $K$ ($\mathrm{char}\,K \neq 2, 3$), define the $d$-tensor $T_f(n; n_4, \dots, n_d) \in K^n \otimes K^n \otimes K^n \otimes K^{n_4} \otimes \dots \otimes K^{n_d}$ by*
$$T_f(n; n_4, \dots, n_d) := T_f \otimes e_1^{\otimes (d-3)} \;+\; \sum_{j=4}^{n} e_j \otimes e_j \otimes e_j \otimes e_{\min(j-2, n_4)} \otimes \dots \otimes e_{\min(j-2, n_d)}.$$
*Then:*
1. *(Conciseness)* $T_f(n; n_4, \dots, n_d)$ *is **concise** in $K^n \otimes K^n \otimes K^n \otimes K^{n_4} \otimes \dots \otimes K^{n_d}$.*
2. *(Exact border-rank criterion)*
   $$B_K\bigl(T_f(n; n_4, \dots, n_d)\bigr) = \begin{cases} n + 1 & \text{if } H_f(K) \neq \emptyset, \\ n + 2 & \text{if } H_f(K) = \emptyset. \end{cases}$$
   *(Moreover, the lower bound $B_K \ge n + 2$ when $H_f(K) = \emptyset$ holds over **every** field $K$ of **arbitrary** characteristic.)*
3. *(All-order concise Hasse failure tower)* *Setting $f = f_{\Sha}$ produces, for every order $d \ge 3$ and every format $(n, n, n, n_4, \dots, n_d)$ with $n \ge 3$ and $1 \le n_k \le n - 2$ (in particular, with all mode dimensions $\ge 3$ whenever $n \ge 5$), an explicit concise integer $d$-tensor $T_{\Sha}(n; n_4, \dots, n_d)$ satisfying*
   $$B_{\mathbb{Q}_v}\bigl(T_{\Sha}(n; n_4, \dots, n_d)\bigr) = n + 1 \quad (\forall\, v \le \infty), \qquad B_{\mathbb{Q}}\bigl(T_{\Sha}(n; n_4, \dots, n_d)\bigr) = n + 2.$$
   *(For arbitrary formats $n_1 \times \dots \times n_d$ with $n_i \ge 3$ without conciseness, the tensor $T_{F_{\Sha}^{(m)}} \otimes e_1^{\otimes (d-3)}$ with $m := \min(n_1, n_2, n_3) \ge 3$ satisfies $B_{\mathbb{Q}_v} = m + 1$ for all $v \le \infty$ and $B_{\mathbb{Q}} = m + 2$.)*
4. *(All-order arithmetic hardness)* *For every fixed order $d \ge 3$ and every format $(n, n, n, n_4, \dots, n_d)$ as above,*
   $$\mathbf{SHA3\_SOL}_{2\text{-tors}} \;\le_m\; \mathbf{TENSOR\_BORDER}(n \times n \times n \times n_4 \times \dots \times n_d,\; n + 1).$$

*Proof.*
*(1)* Since $H_f$ is smooth, $T_f$ is concise in $K^3 \otimes K^3 \otimes K^3$. In modes $1, 2, 3$, the summand $T_f \otimes e_1^{\otimes (d-3)}$ spans $\mathrm{span}\{e_1, e_2, e_3\}$ while the disjoint summands $e_j \otimes e_j \otimes e_j \otimes \dots$ ($4 \le j \le n$) span $\mathrm{span}\{e_4, \dots, e_n\}$; their projections onto modes $1, 2, 3$ have disjoint supports, so the mode-$1, 2, 3$ flattenings each have full rank $n$. For each mode $k \in \{4, \dots, d\}$, as $j$ runs over $\{4, \dots, n\}$, the index $\min(j - 2, n_k)$ covers $\{2, 3, \dots, n_k\}$ surjectively because $n - 2 \ge n_k$. The $n_k$ mode-$k$ slices along $e_1, e_2, \dots, e_{n_k}$ are:
- slice along $e_1$: $T_f \otimes e_1^{\otimes (d-4)}$ (supported in $\{e_1, e_2, e_3\}^{\otimes 3}$ in modes $1, 2, 3$);
- slice along $e_r$ ($2 \le r \le n_k - 1$): $e_{r+2}^{\otimes 3} \otimes \bigotimes_{m \ge 4,\, m \neq k} e_{\min(r, n_m)}$ (supported at $e_{r+2}^{\otimes 3}$ in modes $1, 2, 3$);
- slice along $e_{n_k}$: $\sum_{j = n_k + 2}^{n} e_j^{\otimes 3} \otimes \bigotimes_{m \ge 4,\, m \neq k} e_{\min(j-2, n_m)}$ (supported in $\mathrm{span}\{e_{n_k+2}^{\otimes 3}, \dots, e_n^{\otimes 3}\}$ in modes $1, 2, 3$, nonempty since $n \ge n_k + 2$).

These $n_k$ slices are nonzero and have pairwise disjoint supports in modes $1, 2, 3$, hence are linearly independent. Thus $T_f(n; n_4, \dots, n_d)$ is concise.

*(2)* Let $T := T_f(n; n_4, \dots, n_d)$. For each $k \in \{4, \dots, d\}$, define the constant $K$-linear functional $\lambda_k \in (K^{n_k})^*$ by $\lambda_k(e_r) = 1$ for all $1 \le r \le n_k$. Applying $\Lambda := \mathrm{id}_n^{\otimes 3} \otimes \lambda_4 \otimes \dots \otimes \lambda_d$ yields
$$\Lambda(T) = T_f + \sum_{j=4}^{n} e_j \otimes e_j \otimes e_j = T_f \oplus \langle 1 \rangle_3^{\oplus (n-3)} = T_{F^{(n)}} \in K^n \otimes K^n \otimes K^n.$$
By Lemma 1.1(1), $B_K(T) \ge B_K(T_{F^{(n)}})$. On the other hand, by subadditivity of border rank and Lemma 1.1(2),
$$B_K(T) \le B_K\bigl(T_f \otimes e_1^{\otimes (d-3)}\bigr) + (n - 3) = B_K(T_f) + (n - 3).$$
By the all-dimension cubic border-rank theorem (using pole-free border substitution and determinantal restriction on $T_f \oplus \langle 1 \rangle_3^{\oplus (n-3)}$), $B_K(T_{F^{(n)}}) = B_K(T_f) + (n - 3)$, which equals $n + 1$ if $H_f(K) \neq \emptyset$ and $n + 2$ if $H_f(K) = \emptyset$ (and $B_K(T_{F^{(n)}}) \ge n + 2$ over any field of arbitrary characteristic when $H_f(K) = \emptyset$). Sandwiching $B_K(T)$ between $B_K(T_{F^{(n)}})$ and $B_K(T_f) + (n - 3)$ forces equality throughout.

*(3)–(4)* Immediate from (2) applied to $f = f_{\Sha}$ over $K = \mathbb{Q}_v$ ($\forall\, v \le \infty$) and $K = \mathbb{Q}$, and from the linear-time reduction $f \mapsto T_f(n; n_4, \dots, n_d)$ of $\mathbf{SHA3\_SOL}_{2\text{-tors}}$. The non-concise statement follows directly from Lemma 1.1(2). $\square$

*Remark (Sharpness of $n_k \le n - 2$ for Constant Contractions).* In Theorem 1.3, the $n - 3$ disjoint unit summands can span at most $n - 3$ new basis vectors in each higher mode $k \ge 4$, yielding at most $1 + (n - 3) = n - 2$ independent slices in mode $k$. Attempting to increase $n_k$ beyond $n - 2$ without enlarging $n_1, n_2, n_3$ forces adding tensors that share modes $1, 2, 3$ with $T_f$ or with the unit summands. In particular, adding a rank-$1$ slice sharing modes $1, 2, 3$ with $T_f$—such as $T_{f_{\Sha}} \otimes e_1 + e_1^{\otimes 3} \otimes e_2 \in K^3 \otimes K^3 \otimes K^3 \otimes K^2$—destroys the Hasse obstruction: rewriting it as $(T_{f_{\Sha}} - \lambda e_1^{\otimes 3}) \otimes e_1 + e_1^{\otimes 3} \otimes (\lambda e_1 + e_2)$ shows its border rank is at most $\min_{\lambda \in K} B_K(T_{f_{\Sha} - \lambda x^3}) + 1$, and choosing $\lambda \in \mathbb{Q}$ so that $H_{f_{\Sha} - \lambda x^3}$ passes through a fixed rational point forces $B_{\mathbb{Q}} \le 5$ while $B_{\mathbb{C}} \le 4$ (as the line $f_{\Sha} - \lambda x^3$ meets the degree-$4$ Aronhold hypersurface $\sigma_3(\nu_3(\mathbb{P}^2))$ over $\mathbb{C}$). Concise cubical formats $n^{\times d}$ for $d \ge 4$ therefore require genuinely higher-order invariants (Open Problem 3.1).

---

### 1.2 Explicit Degree-$4$ Clebsch Ternary Quartic Violating the Hasse Principle for Waring Border Rank

We now construct the first explicit degree-$4$ symmetric form—a Clebsch ternary quartic $f_{\mathrm{Cl}} \in \mathbb{Z}[x, y, z]_4$ with smooth $\mathbb{Q}$-split apolar conic $Q_{f_{\mathrm{Cl}}}(\mathbb{Q}) \neq \emptyset$—violating the Hasse principle for weighted Waring border rank.

Recall that for a Clebsch ternary quartic $f \in K[x, y, z]_4$ ($\mathrm{char}\,K = 0$) with $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and unique smooth apolar conic $Q_f$ satisfying $Q_f(K) \neq \emptyset$, pulling $f$ back along a $K$-isomorphism $\varphi : \mathbb{P}^1_K \xrightarrow{\sim} Q_f$ yields a binary octic $g_f \in K[s, t]_8$ with $\mathrm{rank}\,\mathrm{Cat}_4(g_f) = 5$ and a base-point-free apolar quintic pencil $\mathcal{P}(g_f) = \mathbb{P}((g_f)^\perp_5) = \langle P_1, P_2 \rangle \cong \mathbb{P}^1_K$ ($\gcd(P_1, P_2) = 1$). By the Clebsch border-rank criterion (via Sylvester's theorem and Nakayama deformation of the apolarity contraction map),
$$\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5 \iff \mathcal{P}(g_f) \text{ contains a (possibly non-squarefree) nonzero completely } K\text{-split binary quintic.}$$
Conversely, any base-point-free pencil $\mathcal{P} = \langle P_1, P_2 \rangle \subset \mathbb{Q}[\partial_s, \partial_t]_5$ with $\gcd(P_1, P_2) = 1$ forms a regular sequence of degrees $(5, 5)$, so the quotient $\mathbb{Q}[\partial_s, \partial_t]/(P_1, P_2)$ has Hilbert function $1$ in degree $8$, uniquely determining (up to scaling) a binary octic $g \in \mathbb{Q}[s, t]_8$ with $(g)^\perp = (P_1, P_2)$ and $\mathrm{rank}\,\mathrm{Cat}_4(g) = 5$.

**Lemma 1.4 (Coprime Double-Root Quintic Pencil with Negative-Definite Discriminant Conic).** **[PROVED]**
*Define the three quadratic forms and three binary quintics in $\mathbb{Z}[s, t]$:*
$$Q_1(s, t) := -13 s^2 + 51 s t + 27 t^2, \qquad Q_2(s, t) := 11 s^2 + s t - 2 t^2, \qquad Q_3(s, t) := s^2 + 3 s t + t^2,$$
$$P_1(s, t) := s\, Q_1(s, t)^2 = 169 s^5 - 1326 s^4 t + 1899 s^3 t^2 + 2754 s^2 t^3 + 729 s t^4,$$
$$P_2(s, t) := 20\, t\, Q_2(s, t)^2 = 2420 s^4 t + 440 s^3 t^2 - 860 s^2 t^3 - 80 s t^4 + 80 t^5,$$
$$P_3(s, t) := (169 s + 80 t)\, Q_3(s, t)^2.$$
*Then:*
1. *(Exact pencil identity and coprimality)* $P_1(s, t) + P_2(s, t) = P_3(s, t)$ *identically, and $\gcd(P_1, P_2) = 1$ (with $\mathrm{Res}(Q_1, Q_2) = -605 \neq 0$).*
2. *(Quadratic discriminants)*
   $$\mathrm{disc}(Q_1) = 4005 = 3^2 \cdot 5 \cdot 89, \qquad \mathrm{disc}(Q_2) = 89, \qquad \mathrm{disc}(Q_3) = 5.$$
   *Hence $P_1, P_2, P_3$ split completely over $\mathbb{Q}(\sqrt{445})$, $\mathbb{Q}(\sqrt{89})$, and $\mathbb{Q}(\sqrt{5})$, respectively, and none of them splits over $\mathbb{Q}$.*
3. *(Discriminant factorization and negative definiteness)* *The homogeneous binary octic discriminant $\Delta(a P_1 + b P_2) \in \mathbb{Z}[a, b]_8$ factors as*
   $$\Delta(a P_1 + b P_2) = 2^8 \cdot 5^6 \cdot 11^4 \cdot a^2 b^2 (a - b)^2 \cdot H(a, b),$$
   *where*
   $$H(a, b) := -164{,}172{,}222{,}279\, a^2 + 297{,}670{,}120{,}560\, a b - 134{,}948{,}492{,}800\, b^2$$
   *is **strictly negative definite** over $\mathbb{R}$: its leading coefficient is $-164{,}172{,}222{,}279 < 0$ and its discriminant is*
   $$\mathrm{disc}(H) = 297{,}670{,}120{,}560^2 - 4(-164{,}172{,}222{,}279)(-134{,}948{,}492{,}800) = -11{,}675{,}150{,}505{,}589{,}651{,}200 < 0.$$

*Proof.*
*(1)* Direct expansion gives
$$P_1(s, t) + P_2(s, t) = 169 s^5 + 1094 s^4 t + 2339 s^3 t^2 + 1894 s^2 t^3 + 649 s t^4 + 80 t^5 = (169 s + 80 t)(s^4 + 6 s^3 t + 11 s^2 t^2 + 6 s t^3 + t^4) = P_3(s, t).$$
For coprimality: $P_2(0, 1) = 80 \neq 0$ implies $s \nmid P_2$; $P_1(1, 0) = 169 \neq 0$ implies $t \nmid P_1$; and the Sylvester resultant of $Q_1, Q_2$ is
$$\mathrm{Res}(Q_1, Q_2) = \det \begin{pmatrix} -13 & 51 & 27 & 0 \\ 0 & -13 & 51 & 27 \\ 11 & 1 & -2 & 0 \\ 0 & 11 & 1 & -2 \end{pmatrix} = -605 \neq 0,$$
so $\gcd(Q_1, Q_2) = 1$ and hence $\gcd(P_1, P_2) = 1$.

*(2)* Direct computation gives $\mathrm{disc}(Q_1) = 51^2 - 4(-13)(27) = 2601 + 1404 = 4005 = 3^2 \cdot 445$, $\mathrm{disc}(Q_2) = 1^2 - 4(11)(-2) = 89$, and $\mathrm{disc}(Q_3) = 3^2 - 4(1)(1) = 5$. Since $5, 89, 445$ are squarefree integers $> 1$, none is a square in $\mathbb{Q}$.

*(3)* The three fibers $P_1$ ($b = 0$), $P_2$ ($a = 0$), and $P_3 = P_1 + P_2$ ($a = b$) each possess two distinct double roots, accounting for the factor $a^2 b^2 (a - b)^2$ of degree $6$ in the degree-$8$ binary quintic discriminant $\Delta(a P_1 + b P_2)$. Exact symbolic evaluation of $\Delta(a P_1 + b P_2) / (a^2 b^2 (a - b)^2)$ yields $2^8 \cdot 5^6 \cdot 11^4 \cdot H(a, b)$, with $\mathrm{disc}(H) = -2^8 \cdot 3^{13} \cdot 5^2 \cdot 61^3 \cdot 71^2 < 0$ and $H(1, 0) = -164{,}172{,}222{,}279 < 0$, so $H(a, b) < 0$ for all $(a, b) \in \mathbb{R}^2 \setminus \{(0, 0)\}$. $\square$

**Theorem 1.5 (Explicit Degree-$4$ Clebsch Ternary Quartic Hasse Failure for Waring Border Rank).** **[PROVED]**
*Let $(a_0, a_1, \dots, a_8) \in \mathbb{Z}^9$ be the primitive integer vector*
$$\begin{aligned}
a_0 &= 161{,}877{,}230{,}568, & a_1 &= -341{,}957{,}754{,}216, & a_2 &= 722{,}373{,}001{,}740, \\
a_3 &= -1{,}525{,}980{,}743{,}664, & a_4 &= 3{,}223{,}554{,}737{,}572, & a_5 &= -6{,}809{,}567{,}701{,}352, \\
a_6 &= 14{,}384{,}756{,}515{,}064, & a_7 &= -30{,}386{,}729{,}835{,}280, & a_8 &= 64{,}189{,}494{,}247{,}541,
\end{aligned}$$
*and define the explicit integer Clebsch ternary quartic*
$$f_{\mathrm{Cl}}(x, y, z) := \sum_{\substack{i, j, k \ge 0 \\ i + j + k = 4}} \frac{4!}{i!\, j!\, k!}\, a_{j + 2k}\, x^i y^j z^k \in \mathbb{Z}[x, y, z]_4.$$
*Then:*
1. $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{Cl}}) = 5$, *the unique apolar conic of $f_{\mathrm{Cl}}$ is the smooth $\mathbb{Q}$-split conic $Q_{f_{\mathrm{Cl}}} = \{u w - v^2 = 0\} \subset (\mathbb{P}^2_{\mathbb{Q}})^*$ ($Q_{f_{\mathrm{Cl}}}(\mathbb{Q}) \neq \emptyset$), the pulled-back binary octic $g_{f_{\mathrm{Cl}}}(s, t) = f_{\mathrm{Cl}}(s^2, 2 s t, t^2) = \sum_{m=0}^8 \binom{8}{m} a_m s^{8-m} t^m$ has $\det \mathrm{Cat}_4(g_{f_{\mathrm{Cl}}}) = 265{,}610{,}893{,}794{,}836{,}424{,}977{,}748{,}408{,}137{,}764{,}000{,}000 \neq 0$, and its apolar quintic pencil is $\mathcal{P}(g_{f_{\mathrm{Cl}}}) = \langle P_1, P_2 \rangle$ from Lemma 1.4.*
2. *(Everywhere local solubility)* *For **every** place $v \le \infty$ of $\mathbb{Q}$ (including $v = \infty$ and every prime $p$),*
   $$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}^{\mathrm{wt}}(f_{\mathrm{Cl}}) = 5.$$
3. *(Global obstruction)* *Over $\mathbb{Q}$,*
   $$\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{Cl}}) \ge 6.$$
*In particular, $f_{\mathrm{Cl}}$ violates the Hasse principle for degree-$4$ weighted Waring border rank despite passing the apolar-conic condition $Q_{f_{\mathrm{Cl}}}(\mathbb{Q}) \neq \emptyset$.*

*Proof.*
*(1)* For every monomial $x^i y^j z^k$ of degree $4$, the index $m = j + 2k$ is invariant under $(i, j, k) \mapsto (i - 1, j + 2, k - 1)$, so $(\partial_x \partial_z - \partial_y^2)(f_{\mathrm{Cl}}) = 0$ identically; hence $q = u w - v^2 \in \ker \mathrm{Cat}_2(f_{\mathrm{Cl}})$. Moreover, substituting $(x, y, z) = (s^2, 2 s t, t^2)$ gives
$$f_{\mathrm{Cl}}(s^2, 2 s t, t^2) = \sum_{m=0}^{8} a_m \Bigl(\sum_{j + 2k = m} \frac{4!}{i!\, j!\, k!} 2^j\Bigr) s^{8-m} t^m = \sum_{m=0}^{8} \binom{8}{m} a_m s^{8-m} t^m = g_{f_{\mathrm{Cl}}}(s, t),$$
since $(s^2 + 2 s t + t^2)^4 = (s + t)^8$. Direct linear algebra verifies $P_1(\partial_s, \partial_t)(g_{f_{\mathrm{Cl}}}) = P_2(\partial_s, \partial_t)(g_{f_{\mathrm{Cl}}}) = 0$ and $\det \mathrm{Cat}_4(g_{f_{\mathrm{Cl}}}) \neq 0$, whence $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{Cl}}) = \mathrm{rank}\,\mathrm{Cat}_4(g_{f_{\mathrm{Cl}}}) = 5$ and $(g_{f_{\mathrm{Cl}}})^\perp_5 = \langle P_1, P_2 \rangle$.

*(2)* Since $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{Cl}}) = 5$, we have $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f_{\mathrm{Cl}}) \ge 5$ over every field $K$ of characteristic $0$. By the Clebsch border-rank criterion, to prove $\underline{\mathrm{wrank}}_{\mathbb{Q}_v}^{\mathrm{wt}}(f_{\mathrm{Cl}}) = 5$ it suffices to exhibit at each place $v \le \infty$ a nonzero (possibly non-squarefree) member of $\mathcal{P}(g_{f_{\mathrm{Cl}}})$ that splits completely over $\mathbb{Q}_v$. By Lemma 1.4(2), the three members $P_1, P_2, P_3 = P_1 + P_2$ split completely over $\mathbb{Q}(\sqrt{445})$, $\mathbb{Q}(\sqrt{89})$, and $\mathbb{Q}(\sqrt{5})$, respectively. We check every place $v \le \infty$:
- **$v = \infty$ ($\mathbb{Q}_\infty = \mathbb{R}$):** $5, 89, 445 > 0$, so $P_1, P_2, P_3$ all split over $\mathbb{R}$.
- **$v = 2$:** $89 \equiv 1 \pmod 8$, so $89 \in (\mathbb{Q}_2^\times)^2$ by Hensel's lemma, and $P_2$ splits over $\mathbb{Q}_2$.
- **$v = 5$:** $89 \equiv 4 = 2^2 \pmod 5$, so $89 \in (\mathbb{Q}_5^\times)^2$ by Hensel's lemma, and $P_2$ splits over $\mathbb{Q}_5$.
- **$v = 89$:** $19^2 = 361 = 4 \cdot 89 + 5 \equiv 5 \pmod{89}$, so $5 \in (\mathbb{Q}_{89}^\times)^2$ by Hensel's lemma, and $P_3$ splits over $\mathbb{Q}_{89}$.
- **$v = p$ for any prime $p \notin \{2, 5, 89\}$:** Both $5$ and $89$ are $p$-adic units, and their Legendre symbols satisfy
  $$\left(\frac{5}{p}\right)\left(\frac{89}{p}\right) = \left(\frac{445}{p}\right).$$
  Hence at least one of $5, 89, 445$ is a quadratic residue modulo $p$, and therefore a square in $\mathbb{Q}_p^\times$ by Hensel's lemma; thus at least one of $P_1, P_2, P_3$ splits completely over $\mathbb{Q}_p$.

Consequently, $\underline{\mathrm{wrank}}_{\mathbb{Q}_v}^{\mathrm{wt}}(f_{\mathrm{Cl}}) = 5$ for every place $v \le \infty$.

*(3)* Suppose for contradiction that $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{Cl}}) \le 5$. By the Clebsch border-rank criterion, there exists $[a : b] \in \mathbb{P}^1(\mathbb{Q})$ such that $a P_1 + b P_2$ splits completely into $5$ $\mathbb{Q}$-linear factors.
- If $[a : b] \notin \{[1 : 0], [0 : 1], [1 : 1]\}$, then $a b (a - b) \neq 0$, so by Lemma 1.4(3),
  $$\Delta(a P_1 + b P_2) = 2^8 \cdot 5^6 \cdot 11^4 \cdot a^2 b^2 (a - b)^2 \cdot H(a, b) < 0 \quad \text{in } \mathbb{R}.$$
  However, any real binary quintic splitting into $5$ real linear factors has $\Delta \ge 0$ (as the square of a real Vandermonde product), contradiction.
- If $[a : b] \in \{[1 : 0], [0 : 1], [1 : 1]\}$, then $a P_1 + b P_2$ is a nonzero scalar multiple of $P_1$, $P_2$, or $P_3 = P_1 + P_2$; by Lemma 1.4(2), none of these splits over $\mathbb{Q}$, contradiction.

Therefore $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{Cl}}) \ge 6$. $\square$

*Remark 1.6 (Border vs. Exact Rank and Non-Symmetric $3^{\times 4}$ Border Rank).* Because $\Delta(a P_1 + b P_2) \le 0$ for all $(a, b) \in \mathbb{R}^2$, no squarefree real member of $\mathcal{P}(g_{f_{\mathrm{Cl}}})$ splits over $\mathbb{R}$; hence $\mathrm{wrank}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{Cl}}) \ge 6$, and the local rank-$5$ witness over $\mathbb{R}$ is strictly a border decomposition. Constructing a Clebsch ternary quartic violating the Hasse principle for **exact** weighted Waring rank $\mathrm{wrank}_{\mathbb{Q}_v}^{\mathrm{wt}}(f) = 5$ ($\forall\, v \le \infty$) vs. $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}}(f) \ge 6$—as well as determining whether the non-symmetric $3 \times 3 \times 3 \times 3$ tensor border rank $B_{\mathbb{Q}}(T_{f_{\mathrm{Cl}}})$ also equals $\ge 6$—remains open (Open Problems 3.1–3.2).

---

## 2. Arithmetic of Mukai's $\mathrm{VSP}(f, 6) \cong V_{22}$ for Generic Ternary Quartics

We now turn from the codimension-$1$ Clebsch hypersurface $\{\det \mathrm{Cat}_2(f) = 0\}$ to the open locus of **generic** ternary quartics $f \in K[x, y, z]_4$ ($\mathrm{char}\,K = 0$), whose complex Waring rank is $6$.

For a ternary quartic $f \in K[x, y, z]_4$ with $\det \mathrm{Cat}_2(f) \neq 0$, let $\mathrm{VSP}^\circ(f, 6) \subset \mathrm{Hilb}^6((\mathbb{P}^2_K)^*)$ denote the locally closed $K$-subscheme parameterizing reduced $0$-dimensional subschemes $\Gamma \subset (\mathbb{P}^2)^*$ of length $6$ apolar to $f$ ($I(\Gamma) \subset f^\perp$), and let $\mathrm{VSP}(f, 6) := \overline{\mathrm{VSP}^\circ(f, 6)} \subset \mathrm{Hilb}^6((\mathbb{P}^2_K)^*)$ be its Zariski closure. By Mukai (1992) (see also Ranestad–Schreyer 2000, Theorem 1.7; Schreyer 2001), for $f$ in a nonempty Zariski-open subset $U_{\mathrm{Mukai}} \subset \mathbb{P}(K[x, y, z]_4) \cong \mathbb{P}^{14}_K$, $\mathrm{VSP}(f, 6)$ is a **smooth prime Fano $3$-fold $V_{22}$** of index $1$ and genus $12$:
$$\operatorname{Pic}(\overline{V_{22}}) = \mathbb{Z} \cdot (-K_{\overline{V_{22}}}), \qquad (-K_{\overline{V_{22}}})^3 = 22, \qquad h^0(V_{22}, -K_{V_{22}}) = 14,$$
and $\overline{V_{22}} := V_{22} \times_K \overline{K}$ is rational over $\overline{K}$ (Iskovskikh 1978; Mukai 1992). Note that $\mathrm{VSP}(f, 6)$ is canonically defined over the base field $K$ of $f$ because both $\mathrm{Hilb}^6((\mathbb{P}^2_K)^*)$ and the linear apolarity condition $I(\Gamma) \subset f^\perp$ are defined over $K$.

### 2.1 Galois-Invariant Apolar $6$-Tuples vs. $K$-Split Weighted Waring Rank $\le 6$

**Proposition 2.1 (Trace-Decomposition Correspondence and the $S_6$-Torsor Criterion).** **[PROVED]**
*Let $K$ be a field of characteristic $0$, let $f \in K[x, y, z]_4$ satisfy $\det \mathrm{Cat}_2(f) \neq 0$, and let $\pi : \widetilde{\mathrm{VSP}}^\circ(f, 6) \to \mathrm{VSP}^\circ(f, 6)$ be the finite étale $S_6$-torsor parameterizing **ordered** reduced apolar $6$-tuples $([\ell_1], \dots, [\ell_6])$.*
1. *Every $K$-rational point $[\Gamma] \in \mathrm{VSP}^\circ(f, 6)(K)$ corresponds to a reduced $\mathrm{Gal}(\overline{K}/K)$-invariant $6$-point subscheme $\Gamma = \bigsqcup_{j=1}^m \operatorname{Spec} L_j \subset (\mathbb{P}^2_K)^*$ (with $\sum_{j=1}^m [L_j : K] = 6$), which determines a unique $K$-rational **trace decomposition***
   $$f = \sum_{j=1}^{m} \mathrm{Tr}_{L_j / K}\bigl(c_j \ell_j^4\bigr), \qquad c_j \in L_j^\times,\; \ell_j \in L_j[x, y, z]_1 \setminus \{0\}$$
   *(unique up to rescaling $\ell_j \mapsto \lambda_j \ell_j$, $c_j \mapsto \lambda_j^{-4} c_j$ with $\lambda_j \in L_j^\times$).*
2. *A $K$-point $[\Gamma] \in \mathrm{VSP}^\circ(f, 6)(K)$ yields a $K$-split weighted rank-$6$ Waring decomposition $f = \sum_{i=1}^6 c_i \ell_i^4$ ($c_i \in K^\times$, $\ell_i \in K[x, y, z]_1$) **if and only if** $[\Gamma]$ lies in $\pi(\widetilde{\mathrm{VSP}}^\circ(f, 6)(K))$, equivalently its Galois cohomology class*
   $$\delta([\Gamma]) \in H^1(K, S_6) \cong \bigl\{\text{étale } K\text{-algebras of degree } 6\bigr\}/\!\cong$$
   *is trivial ($H^0(\Gamma, \mathcal{O}_\Gamma) \cong K^6$). Consequently,*
   $$\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 6 \iff \widetilde{\mathrm{VSP}}^\circ(f, 6)(K) \neq \emptyset.$$

*Proof.*
*(1)* Let $[\Gamma] \in \mathrm{VSP}^\circ(f, 6)(K)$, so $\Gamma_{\overline{K}} = \{[\ell_1], \dots, [\ell_6]\} \subset (\mathbb{P}^2_{\overline{K}})^*$ is a $\mathrm{Gal}(\overline{K}/K)$-invariant set of $6$ distinct points with $I(\Gamma) \subset f^\perp$. Since $\det \mathrm{Cat}_2(f) \neq 0$, we have $f^\perp_2 = 0$, so $I(\Gamma)_2 = 0$; that is, no nonzero conic vanishes on $\Gamma_{\overline{K}}$, which means the $6$ quadratic forms $\ell_1^2, \dots, \ell_6^2$ are linearly independent in $\mathrm{Sym}^2(\overline{K}^3)$ (and hence $\ell_1^4, \dots, \ell_6^4$ are linearly independent in $\mathrm{Sym}^4(\overline{K}^3)$). By the Apolarity Lemma, $f \in \mathrm{span}_{\overline{K}}\{\ell_1^4, \dots, \ell_6^4\}$, so there exist unique $c_i \in \overline{K}$ (all nonzero, else $\mathrm{rank}\,\mathrm{Cat}_2(f) \le 5$) with $f = \sum_{i=1}^6 c_i \ell_i^4$. Since $f$ is $\mathrm{Gal}(\overline{K}/K)$-invariant and $\ell_1^4, \dots, \ell_6^4$ are linearly independent, $\mathrm{Gal}(\overline{K}/K)$ permutes the terms $c_i \ell_i^4$ transitively on each orbit $\operatorname{Spec} L_j \subset \Gamma$. Picking one representative $[\ell_j] \in (\mathbb{P}^2(L_j))^*$ per orbit gives $c_j \in L_j^\times$ (since the stabilizer $\mathrm{Gal}(\overline{K}/L_j)$ fixes $[\ell_j]$ and hence fixes $c_j \ell_j^4$) and $f = \sum_{j=1}^m \mathrm{Tr}_{L_j/K}(c_j \ell_j^4)$.

*(2)* Since $\det \mathrm{Cat}_2(f) \neq 0$, any weighted rank-$\le 6$ decomposition $f = \sum_{i=1}^6 c_i \ell_i^4$ over $K$ must have $6$ pairwise non-proportional $K$-linear forms $\ell_1, \dots, \ell_6$ with $c_i \in K^\times$, defining a $K$-point $([\ell_1], \dots, [\ell_6]) \in \widetilde{\mathrm{VSP}}^\circ(f, 6)(K)$ whose image $[\Gamma] \in \mathrm{VSP}^\circ(f, 6)(K)$ has $H^0(\Gamma, \mathcal{O}_\Gamma) \cong K^6$ (trivial class $\delta([\Gamma]) = 1 \in H^1(K, S_6)$). Conversely, any $K$-point of $\widetilde{\mathrm{VSP}}^\circ(f, 6)$ gives $L_j = K$ for all $j = 1, \dots, 6$ in (1), hence a $K$-split rank-$6$ decomposition. $\square$

### 2.2 Vanishing of the Brauer Group $\mathrm{Br}(V_{22})/\mathrm{Br}_0(V_{22}) = 0$ vs. the $S_6$-Splitting Obstruction

We next show that—unlike cubic surfaces or genus-$1$ curves—Mukai's Fano $3$-fold $\mathrm{VSP}(f, 6) \cong V_{22}$ carries **no Brauer–Manin obstruction whatsoever**.

**Theorem 2.2 (Triviality of the Brauer Group of $\mathrm{VSP}(f, 6) \cong V_{22}$).** **[PROVED modulo Mukai (1992) / Iskovskikh (1978)]**
*Let $K$ be a field of characteristic $0$, and let $f \in U_{\mathrm{Mukai}}(K)$ be a generic ternary quartic so that $X := \mathrm{VSP}(f, 6)$ is a smooth prime Fano $3$-fold $V_{22}$ over $K$. Then:*
1. *(Vanishing of the transcendental Brauer group)* $\mathrm{Br}(\overline{X}) = 0$, *so $\mathrm{Br}(X) = \mathrm{Br}_1(X) := \ker(\mathrm{Br}(X) \to \mathrm{Br}(\overline{X}))$.*
2. *(Vanishing of the algebraic Brauer group)* $H^1(K, \operatorname{Pic}(\overline{X})) = 0$, *so*
   $$\mathrm{Br}(X) = \mathrm{Br}_0(X) := \mathrm{im}\bigl(\mathrm{Br}(K) \to \mathrm{Br}(X)\bigr), \qquad \text{i.e., } \mathrm{Br}(X)/\mathrm{Br}_0(X) = 0.$$
3. *(Absence of Brauer–Manin obstruction)* *When $K$ is a number field (in particular $K = \mathbb{Q}$), the Brauer–Manin set equals the full adelic space:*
   $$X(\mathbb{A}_K)^{\mathrm{Br}} = X(\mathbb{A}_K).$$

*Proof.*
*(1)* By Iskovskikh (1978) and Mukai (1992), $\overline{X} = X \times_K \overline{K}$ is a smooth projective rational $3$-fold over the algebraically closed field $\overline{K}$ of characteristic $0$. By Grothendieck's birational invariance of the cohomological Brauer group $\mathrm{Br}(-) = H^2_{\text{ét}}(-, \mathbb{G}_m)$ for smooth projective varieties in characteristic $0$ (Grothendieck 1968, *Le groupe de Brauer III*, Cor. 7.3),
$$\mathrm{Br}(\overline{X}) \cong \mathrm{Br}(\mathbb{P}^3_{\overline{K}}) = 0.$$
Hence $\mathrm{Br}(X)/\mathrm{Br}_1(X) \hookrightarrow \mathrm{Br}(\overline{X})^{G_K} = 0$.

*(2)* The Hochschild–Serre spectral sequence $E_2^{p, q} = H^p(K, H^q_{\text{ét}}(\overline{X}, \mathbb{G}_m)) \Rightarrow H^{p+q}_{\text{ét}}(X, \mathbb{G}_m)$ yields the exact sequence of low-degree terms
$$\mathrm{Br}(K) \longrightarrow \mathrm{Br}_1(X) \longrightarrow H^1\bigl(K, \operatorname{Pic}(\overline{X})\bigr),$$
since $H^0(\overline{X}, \mathbb{G}_m) = \overline{K}^\times$ and $H^1_{\text{ét}}(\overline{X}, \mathbb{G}_m) = \operatorname{Pic}(\overline{X})$. Because $X$ is a prime Fano $3$-fold of index $1$, $\operatorname{Pic}(\overline{X}) = \mathbb{Z} \cdot (-K_{\overline{X}})$. The canonical class $K_{\overline{X}}$ is canonically defined over $K$ and therefore fixed by $G_K = \mathrm{Gal}(\overline{K}/K)$. Thus $\operatorname{Pic}(\overline{X}) \cong \mathbb{Z}$ as a **trivial** discrete $G_K$-module, whence
$$H^1\bigl(K, \operatorname{Pic}(\overline{X})\bigr) = H^1(K, \mathbb{Z}) = \operatorname{Hom}_{\mathrm{cont}}(G_K, \mathbb{Z}) = 0$$
because $G_K$ is profinite (compact) while $\mathbb{Z}$ is discrete and torsion-free. Combining this with (1) gives $\mathrm{Br}(X) = \mathrm{Br}_1(X) = \mathrm{Br}_0(X)$.

*(3)* If $K$ is a number field and $(x_v)_v \in X(\mathbb{A}_K)$, then by (2) every $\mathcal{A} \in \mathrm{Br}(X)$ is the pullback of some constant class $\mathcal{A}_0 \in \mathrm{Br}(K)$, so $\sum_v \mathrm{inv}_v(\mathcal{A}(x_v)) = \sum_v \mathrm{inv}_v(\mathcal{A}_0) = 0$ by the Albert–Brauer–Hasse–Noether reciprocity law. Thus $X(\mathbb{A}_K)^{\mathrm{Br}} = X(\mathbb{A}_K)$. $\square$

*Remark (Contrast Between $V_{22}$ and $\widetilde{\mathrm{VSP}}^\circ(f, 6)$).* Theorem 2.2 shows that there is no cohomological Brauer–Manin obstruction to the existence of Galois-invariant apolar $6$-tuples on $\mathrm{VSP}(f, 6) \cong V_{22}$ (and indeed, by Kuznetsov–Prokhorov 2018, $V_{22}$ is $K$-unirational—and even $K$-rational under mild geometric hypotheses—once it possesses a suitable $K$-point). However, Proposition 2.1 shows that **actual $K$-split weighted Waring rank $\le 6$** is governed not by $V_{22}(K)$ alone, but by $K$-points on the degree-$720$ finite étale **$S_6$-torsor** $\widetilde{\mathrm{VSP}}^\circ(f, 6) \to \mathrm{VSP}^\circ(f, 6)$. This non-abelian $H^1(K, S_6)$ Galois-splitting obstruction can fail even over $K = \mathbb{R}$, as we prove next.

### 2.3 Open Real Border-Rank Obstruction on Generic Mukai Ternary Quartics

We now prove—entirely from scratch, extending the signature-$(5, 1)$ real-rank obstruction of Bernardi–Blekherman–Ottaviani (2018) from exact rank to **algebraic border rank** over the ordered field $\mathbb{R}((\varepsilon))$—that $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f) \le 6$ fails on a nonempty Euclidean-open subset of generic ternary quartics.

**Theorem 2.3 (Signature-$(5, 1)$ Convexity Obstruction to Real Weighted Border Rank $\le 6$).** **[PROVED]**
*Let $f \in \mathbb{R}[x, y, z]_4$ be a real ternary quartic satisfying:*
1. *the $6 \times 6$ middle catalecticant $\mathrm{Cat}_2(f)$ is nonsingular of signature $(5, 1)$ (five positive eigenvalues and one negative eigenvalue);*
2. *there exists a real line $L_0 \subset \mathbb{P}^2(\mathbb{R})$ containing four points $p_1, p_2, p_3, p_4 \in L_0(\mathbb{R})$ in cyclic order around $L_0(\mathbb{R}) \cong \mathbb{R}\mathbb{P}^1$ such that*
   $$f(p_1) < 0, \qquad f(p_2) > 0, \qquad f(p_3) < 0, \qquad f(p_4) > 0.$$
*Then*
$$\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f) \ge 7 \qquad \text{(and hence } \mathrm{wrank}_{\mathbb{R}}^{\mathrm{wt}}(f) \ge 7\text{)}.$$

*Proof.* Endow the Laurent series field $F := \mathbb{R}((\varepsilon))$ with its standard archimedean-infinitesimal ordering in which $\varepsilon > 0$ is smaller than every positive real number (so $\sum_{k \ge k_0} a_k \varepsilon^k > 0 \iff a_{k_0} > 0$). Suppose for contradiction that $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f) \le 6$, witnessed by
$$f(\varepsilon) = \sum_{i=1}^{6} c_i(\varepsilon)\, \ell_i(\varepsilon)^4 \in f + \varepsilon \mathbb{R}[[\varepsilon]][x, y, z]_4$$
with $c_i(\varepsilon) \in F$ and $\ell_i(\varepsilon) \in F[x, y, z]_1$.

1. *(Sylvester inertia over $F$)* Since $\mathrm{Cat}_2(f(\varepsilon)) = \mathrm{Cat}_2(f) + O(\varepsilon)$ is a symmetric $6 \times 6$ matrix over $\mathbb{R}[[\varepsilon]]$ whose $\varepsilon = 0$ specialization is nonsingular of signature $(5, 1)$, its leading principal minors (after an orthogonal basis change over $\mathbb{R}$ diagonalizing $\mathrm{Cat}_2(f)$) have the same signs in $F$ as at $\varepsilon = 0$. Hence $\mathrm{Cat}_2(f(\varepsilon))$ has signature $(5, 1)$ over the ordered field $F$. On the other hand, $\mathrm{Cat}_2(f(\varepsilon)) = \sum_{i=1}^6 c_i(\varepsilon)\, (\ell_i(\varepsilon)^2)(\ell_i(\varepsilon)^2)^T$. By Sylvester's law of inertia over $F$, the $6$ quadrics $\ell_i(\varepsilon)^2$ are linearly independent over $F$, and **exactly five** of the coefficients $c_i(\varepsilon)$ are positive in $F$ while **exactly one** is negative; relabeling, assume
   $$c_1(\varepsilon), \dots, c_5(\varepsilon) > 0, \qquad c_6(\varepsilon) < 0 \qquad \text{in } F.$$

2. *(Nonnegativity on the limiting line $L_6$)* Factor out the minimum $\varepsilon$-valuation of $\ell_6(\varepsilon)$ to write $\ell_6(\varepsilon) = \varepsilon^{m_6} \tilde{\ell}_6(\varepsilon)$ with $\tilde{\ell}_6(\varepsilon) \in \mathbb{R}[[\varepsilon]][x, y, z]_1$ primitive ($\tilde{\ell}_6(0) \neq 0$), defining the real line $L_6 := \{\tilde{\ell}_6(0) = 0\} \subset \mathbb{P}^2(\mathbb{R})$. For **any** point $p \in L_6(\mathbb{R})$ (represented by $v_0 \in \mathbb{R}^3 \setminus \{0\}$ with $\tilde{\ell}_6(0)(v_0) = 0$), because $\tilde{\ell}_6(0)$ is nonzero, we can lift $v_0$ to a vector $v(\varepsilon) \in \mathbb{R}[[\varepsilon]]^3$ with $v(0) = v_0$ and $\tilde{\ell}_6(\varepsilon)(v(\varepsilon)) = 0$ identically. Evaluating $f(\varepsilon)$ at $v(\varepsilon)$ kills the negative term:
   $$f(\varepsilon)(v(\varepsilon)) = \sum_{i=1}^{5} c_i(\varepsilon) \bigl(\ell_i(\varepsilon)(v(\varepsilon))\bigr)^4 \ge 0 \qquad \text{in } F.$$
   Since $f(\varepsilon)(v(\varepsilon)) \in f(v_0) + \varepsilon \mathbb{R}[[\varepsilon]]$, its constant term must be nonnegative:
   $$f(p) \ge 0 \qquad \forall\, p \in L_6(\mathbb{R}).$$

3. *(Convexity contradiction on $L_0 \setminus L_6$)* Because $f(p_1) < 0$ on $L_0$, we have $L_6 \neq L_0$, so $L_0 \cap L_6$ is a single real point $q_0 \in L_0(\mathbb{R})$ with $f(q_0) \ge 0$ (hence $q_0 \notin \{p_1, p_3\}$). Deleting the single point $q_0$ from the circle $L_0(\mathbb{R}) \cong \mathbb{R}\mathbb{P}^1$ leaves an affine line $L_0(\mathbb{R}) \setminus \{q_0\} \cong \mathbb{R}$ on which $p_1$ and $p_3$ are separated by at least one of $p_2, p_4$: that is, there is a triple $(p_-, p_+, p_-') \in \{p_1, p_3\} \times \{p_2, p_4\} \times \{p_1, p_3\}$ appearing in linear order on $L_0(\mathbb{R}) \setminus \{q_0\}$ with $f(p_-) < 0$, $f(p_+) > 0$, and $f(p_-') < 0$.

   Choose $u_0, v_0 \in \mathbb{R}^3$ spanning the $2$-plane of $L_0$ such that $\tilde{\ell}_6(0)(u_0) = 1$ and $\tilde{\ell}_6(0)(v_0) = 0$ (so $v_0$ represents $q_0$, and $t \mapsto u_0 + t v_0$ parametrizes $L_0(\mathbb{R}) \setminus \{q_0\}$). Lift $u_0, v_0$ to $u(\varepsilon), v(\varepsilon) \in \mathbb{R}[[\varepsilon]]^3$ with $u(0) = u_0$, $v(0) = v_0$, $\tilde{\ell}_6(\varepsilon)(u(\varepsilon)) = 1$, and $\tilde{\ell}_6(\varepsilon)(v(\varepsilon)) = 0$. Then for every $t \in \mathbb{R}$, $\tilde{\ell}_6(\varepsilon)(u(\varepsilon) + t v(\varepsilon)) = 1$ is independent of $t$, so
   $$h_\varepsilon(t) := f(\varepsilon)\bigl(u(\varepsilon) + t v(\varepsilon)\bigr) = \sum_{i=1}^{5} c_i(\varepsilon)\bigl(\alpha_i(\varepsilon) + \beta_i(\varepsilon) t\bigr)^4 + c_6(\varepsilon) \varepsilon^{4 m_6} \in \mathbb{R}[[\varepsilon]][t]_4,$$
   where $\alpha_i(\varepsilon) := \ell_i(\varepsilon)(u(\varepsilon))$ and $\beta_i(\varepsilon) := \ell_i(\varepsilon)(v(\varepsilon))$. Differentiating twice with respect to $t$ eliminates the constant $c_6(\varepsilon) \varepsilon^{4 m_6}$ term:
   $$h_\varepsilon''(t) = 12 \sum_{i=1}^{5} c_i(\varepsilon)\, \beta_i(\varepsilon)^2 \bigl(\alpha_i(\varepsilon) + \beta_i(\varepsilon) t\bigr)^2 \ge 0 \qquad \text{in } F \quad (\forall\, t \in \mathbb{R}).$$
   Since $h_\varepsilon''(t) \in h_0''(t) + \varepsilon \mathbb{R}[[\varepsilon]]$ for every $t \in \mathbb{R}$ (where $h_0(t) = f(u_0 + t v_0)$), taking constant terms yields $h_0''(t) \ge 0$ for all $t \in \mathbb{R}$. Thus $h_0 : \mathbb{R} \to \mathbb{R}$ is a convex function. Yet for $t_1 < t_2 < t_3$ corresponding to $(p_-, p_+, p_-')$, we have $h_0(t_1) < 0$, $h_0(t_2) > 0$, and $h_0(t_3) < 0$, contradicting convexity. $\square$

**Corollary 2.4 (Explicit Smooth Integer Quartic and Open Set of Generic Mukai Quartics Failing $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}} \le 6$).** **[PROVED]**
*Consider the explicit smooth integer ternary quartic (Bernardi–Blekherman–Ottaviani 2018)*
$$f_{\mathrm{BBO}}(x, y, z) := 10 z^4 + 20(x^2 y^2 + x^2 z^2 + y^2 z^2) - x^4 - y^4 \in \mathbb{Z}[x, y, z]_4.$$
1. *The projective quartic curve $V(f_{\mathrm{BBO}}) \subset \mathbb{P}^2_{\mathbb{C}}$ is smooth, and $\mathrm{Cat}_2(f_{\mathrm{BBO}})$ has signature $(5, 1)$.*
2. *On the line $L_0 = \{z = 0\}$, $f_{\mathrm{BBO}}$ takes values $-1, +18, -1, +18$ at the cyclically ordered points $[1:0:0], [1:1:0], [0:1:0], [-1:1:0]$. Hence*
   $$\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f_{\mathrm{BBO}}) = 6 \;<\; 7 \;\le\; \underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{BBO}}) \;\le\; \underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{BBO}}).$$
3. *The conditions of Theorem 2.3 define a nonempty Euclidean-open subset $W \subset \mathbb{R}[x, y, z]_4$ containing $f_{\mathrm{BBO}}$. Consequently, every rational ternary quartic $f \in W \cap U_{\mathrm{Mukai}}(\mathbb{Q})$ has smooth $\mathrm{VSP}(f, 6) \cong V_{22}$ with $\mathrm{Br}(\mathrm{VSP}(f, 6))/\mathrm{Br}_0(\mathrm{VSP}(f, 6)) = 0$ and $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f) = 6$, yet satisfies $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f) \ge 7$ (and in particular $\widetilde{\mathrm{VSP}}^\circ(f, 6)(\mathbb{R}) = \emptyset$ and $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}}(f) \ge 7$).*

*Proof.*
*(1)* Setting $\partial_x f_{\mathrm{BBO}} = 4 x (-x^2 + 10 y^2 + 10 z^2) = 0$, $\partial_y f_{\mathrm{BBO}} = 4 y (10 x^2 - y^2 + 10 z^2) = 0$, and $\partial_z f_{\mathrm{BBO}} = 40 z (x^2 + y^2 + z^2) = 0$ yields only $(x, y, z) = (0, 0, 0)$ over $\mathbb{C}$, so $V(f_{\mathrm{BBO}})$ is smooth. In the monomial basis $(x^2, y^2, z^2, x y, y z, z x)$, $\mathrm{Cat}_2(f_{\mathrm{BBO}})$ is block-diagonal:
$$\mathrm{Cat}_2(f_{\mathrm{BBO}}) = \begin{pmatrix} -24 & 80 & 80 \\ 80 & -24 & 80 \\ 80 & 80 & 240 \end{pmatrix} \oplus \mathrm{diag}(80, 80, 80).$$
The characteristic polynomial of the $3 \times 3$ block is $(\lambda + 104)(\lambda^2 - 296 \lambda + 640)$, whose roots are $-104 < 0$ and $148 \pm 4\sqrt{1329} > 0$ (since $296 > 0$ and $640 > 0$). Together with the three eigenvalues $+80$, $\mathrm{Cat}_2(f_{\mathrm{BBO}})$ has signature $(5, 1)$ (and determinant $-34{,}078{,}720{,}000 \neq 0$).

*(2)* Direct evaluation on $L_0 = \{z = 0\}$ gives $f_{\mathrm{BBO}}(1, 0, 0) = -1 < 0$, $f_{\mathrm{BBO}}(1, 1, 0) = 18 > 0$, $f_{\mathrm{BBO}}(0, 1, 0) = -1 < 0$, and $f_{\mathrm{BBO}}(-1, 1, 0) = 18 > 0$. Theorem 2.3 gives $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{BBO}}) \ge 7$, while $\det \mathrm{Cat}_2(f_{\mathrm{BBO}}) \neq 0$ implies $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f_{\mathrm{BBO}}) = 6$ (as the generic complex Waring rank of ternary quartics is $6$ and $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}} \ge \mathrm{rank}\,\mathrm{Cat}_2 = 6$).

*(3)* Signature $(5, 1)$ of $\mathrm{Cat}_2(f)$ and the four strict inequalities at $[1:0:0], [1:1:0], [0:1:0], [-1:1:0]$ are open conditions in the Euclidean topology on $\mathbb{R}[x, y, z]_4$, so they hold on an open ball $W \ni f_{\mathrm{BBO}}$. Since $U_{\mathrm{Mukai}}$ is Zariski-open and nonempty in $\mathbb{P}^{14}_{\mathbb{Q}}$, $W \cap U_{\mathrm{Mukai}}(\mathbb{Q})$ is dense in $W$. Applying Theorem 2.2, Proposition 2.1, and Theorem 2.3 to any $f \in W \cap U_{\mathrm{Mukai}}(\mathbb{Q})$ yields (3). $\square$

---

## 3. Open Problems

1. **Concise Cubical $n^{\times d}$ ($d \ge 4$) Border-Rank Hasse Failures and Non-Symmetric $3^{\times 4}$ Border Rank of $T_{f_{\mathrm{Cl}}}$.** **[OPEN]** Theorem 1.3 establishes concise border-rank Hasse failures in every order $d \ge 3$ for all formats $n \times n \times n \times n_4 \times \dots \times n_d$ with $1 \le n_k \le n - 2$. Do concise cubical formats $n^{\times d}$ ($d \ge 4$, $n \ge 3$)—where $n_k = n > n - 2$—also admit explicit border-rank Hasse failures? In particular, for the Clebsch ternary quartic $f_{\mathrm{Cl}}$ of Theorem 1.5 (whose symmetric $4$-tensor $T_{f_{\mathrm{Cl}}}$ is concise in $3 \times 3 \times 3 \times 3$ and satisfies $B_{\mathbb{Q}_v}(T_{f_{\mathrm{Cl}}}) = 5$ for all $v \le \infty$), does the non-symmetric border rank satisfy $B_{\mathbb{Q}}(T_{f_{\mathrm{Cl}}}) \ge 6$?
2. **All-Degree ($d \ge 5$) Symmetric Waring-Border-Rank Hasse Failures and Exact-Rank Clebsch Hasse Failures.** **[OPEN]** Theorem 1.5 lifts Waring-border-rank Hasse failures from degree $d = 3$ to degree $d = 4$, with local rank-$5$ witnesses at $v = \infty$ being strictly border (non-squarefree). Does there exist an explicit Clebsch ternary quartic $f \in \mathbb{Z}[x, y, z]_4$ with $Q_f(\mathbb{Q}) \neq \emptyset$ violating the Hasse principle for **exact** weighted Waring rank ($\mathrm{wrank}_{\mathbb{Q}_v}^{\mathrm{wt}}(f) = 5$ for all $v \le \infty$, yet $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}}(f) \ge 6$)? More broadly, can Waring-border-rank Hasse failures be constructed for symmetric forms of every degree $d \ge 5$?
3. **Hasse Principle on the $S_6$-Torsor $\widetilde{\mathrm{VSP}}^\circ(f, 6)$ over $\mathrm{VSP}(f, 6) \cong V_{22}$.** **[OPEN]** By Theorem 2.2, $\mathrm{VSP}(f, 6) \cong V_{22}$ has trivial Brauer group $\mathrm{Br}(V_{22})/\mathrm{Br}_0(V_{22}) = 0$, whereas Corollary 2.4 shows that $\widetilde{\mathrm{VSP}}^\circ(f, 6)(\mathbb{R})$ can already be empty for generic ternary quartics. Does there exist a generic Mukai ternary quartic $f \in U_{\mathrm{Mukai}}(\mathbb{Q})$ with $\mathrm{wrank}_{\mathbb{Q}_v}^{\mathrm{wt}}(f) = 6$ (i.e., $\widetilde{\mathrm{VSP}}^\circ(f, 6)(\mathbb{Q}_v) \neq \emptyset$) for all places $v \le \infty$, yet $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}}(f) \ge 7$ (a Hasse failure for the $S_6$-torsor $\widetilde{\mathrm{VSP}}^\circ(f, 6)$)?

---

## References

- A. Bernardi, G. Blekherman, and G. Ottaviani, *On real typical ranks*, Boll. Unione Mat. Ital. **11** (2018), 293–307 (arXiv:1512.01853).
- G. Blekherman and Z. Teitler, *On maximum, typical and generic ranks*, Math. Ann. **362** (2015), 1021–1031.
- A. Clebsch, *Ueber Curven vierter Ordnung*, J. Reine Angew. Math. **59** (1861), 125–145.
- A. Grothendieck, *Le groupe de Brauer III: Exemples et compléments*, in *Dix exposés sur la cohomologie des schémas*, North-Holland, 1968, 88–188.
- A. Iarrobino and V. Kanev, *Power Sums, Gorenstein Algebras, and Determinantal Loci*, Lecture Notes in Math. **1721**, Springer, 1999.
- V. A. Iskovskikh, *Fano $3$-folds II*, Izv. Akad. Nauk SSSR Ser. Mat. **42** (1978), 506–549.
- A. Kuznetsov and Yu. Prokhorov, *Prime Fano threefolds of genus $12$ with a $\mathbb{G}_m$-action and their automorphisms*, Épijournal Géom. Algébrique **2** (2018), Art. 3.
- J. M. Landsberg, *Tensors: Geometry and Applications*, Graduate Studies in Mathematics **128**, AMS, 2012.
- S. Mukai, *Fano $3$-folds*, in *Complex Projective Geometry* (Trieste/Bergen, 1989), London Math. Soc. Lecture Note Ser. **179**, Cambridge Univ. Press, 1992, 255–263.
- K. Ranestad and F.-O. Schreyer, *Varieties of sums of powers*, J. Reine Angew. Math. **525** (2000), 147–181.
- B. Reznick, *Sums of even powers of real linear forms*, Mem. Amer. Math. Soc. **96** (1992), no. 463.
- F.-O. Schreyer, *Geometry and algebra of prime Fano $3$-folds of genus $12$*, Compositio Math. **127** (2001), 297–319.
