# Average-Case Special-Linear Tensor Isomorphism over Infinite and Global Fields ($\mathbb{C}, \mathbb{R}, \mathbb{Q}$, Number Fields, and Function Fields)

> **Earlier draft.** The arguments and status labels below are provisional. See the [revised notes](../../AverageCaseSpecialLinearTensorIsomorphism/README.md) for qualifications and open questions.

**Scope.** This document establishes complete, self-contained **average-case** algorithms, algebraic orbit criteria, and global-to-local prime-reduction transfer theorems for Special-Linear Tensor Isomorphism ($\mathrm{TI}_{\mathrm{SL}}$) over $\mathbb{C}$, $\mathbb{R}$, $\mathbb{Q}$, arbitrary number fields $K$, and global function fields $\mathbb{F}_q(t)$.

**Worst-case caveat.** Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv:2306.03135: whether worst-case $\mathrm{TI}_{\mathrm{SL}}$ reduces in polynomial time to $\mathrm{TI}$) remains open over every field. All polynomial-time results below apply to explicit, efficiently checkable, Zariski-open generic source classes of bounded-height density $1 - O(1/H)$ (and full Lebesgue measure over $\mathbb{R}, \mathbb{C}$).

---

## 1. Setting and Charge Decomposition for General $d$-Tensors

Let $K$ be a field of characteristic $0$ (or a global function field $\mathbb{F}_q(t)$ with $\mathrm{char}(\mathbb{F}_q) \nmid n_i$), let $d \ge 3$, and let $V_k = K^{n_k}$ for $k \in [d] = \{1, \dots, d\}$. The group $G(K) = \prod_{k=1}^d \mathrm{GL}_{n_k}(K)$ acts on $V_1 \otimes \dots \otimes V_d$ via
$$((A_1, \dots, A_d) \cdot T)_{j_1, \dots, j_d} = \sum_{i_1, \dots, i_d} (A_1)_{j_1, i_1} \cdots (A_d)_{j_d, i_d}\, T_{i_1, \dots, i_d}.$$
The scalar kernel acting trivially on $V_1 \otimes \dots \otimes V_d$ is
$$Z_d(K) := \left\{(\lambda_1 I_{n_1}, \dots, \lambda_d I_{n_d}) : \lambda_k \in K^\times,\ \prod_{k=1}^d \lambda_k = 1\right\} \le \mathrm{Aut}_{\mathrm{GL}(K)}(T).$$
A tensor $T \in K^{n_1 \times \dots \times n_d}$ is **geometrically strongly rigid** if $\mathrm{Aut}_{\mathrm{GL}(\bar{K})}(T) = Z_d(\bar{K})$ (in characteristic $0$, this implies scheme-theoretic rigidity $\underline{\mathrm{Aut}}_T = Z_d$ by Cartier's theorem).

### Lemma 1.1 (Exact Charge Criterion for Strongly Rigid Cube Tensors)
Let $n_1 = \dots = n_d = n \ge 2$, and suppose $T \in K^{n^d}$ is strongly rigid over $K$ ($\mathrm{Aut}_{\mathrm{GL}(K)}(T) = Z_d(K)$). Let $T' \in K^{n^d}$. Then $T \cong_{\mathrm{SL}_n(K)^d} T'$ if and only if there exists $g_0 = (A_1, \dots, A_d) \in \mathrm{GL}_n(K)^d$ with $g_0 \cdot T = T'$, and for any such $g_0$ with $\delta_k := \det(A_k) \in K^\times$,
$$\prod_{k=1}^d \delta_k = 1 \qquad \text{and} \qquad \delta_k \in (K^\times)^n \quad \text{for all } k \in \{1, \dots, d-1\}. \tag{1}$$
Equivalently, the **charge** $c(T, T') := [(\delta_1, \dots, \delta_d)]$ vanishes in the format charge group
$$Q_K := (K^\times)^d \Big/ \left\{(\lambda_1^n, \dots, \lambda_d^n) : \lambda_k \in K^\times,\ \prod_{k=1}^d \lambda_k = 1\right\},$$
which fits into the exact sequence
$$1 \longrightarrow \big(K^\times / (K^\times)^n\big)^{d-1} \longrightarrow Q_K \xrightarrow{\;\chi\;} K^\times \longrightarrow 1, \qquad \chi(\delta_1, \dots, \delta_d) = \prod_{k=1}^d \delta_k.$$

*Proof.* The set of all $\mathrm{GL}_n(K)^d$-transporters from $T$ to $T'$ is the coset $g_0 \cdot Z_d(K)$. A transporter $g_0 \cdot (\lambda_1 I_n, \dots, \lambda_d I_n)$ lies in $\mathrm{SL}_n(K)^d$ iff $\lambda_k^n \delta_k = 1$ for all $k \in [d]$ and $\prod_{k=1}^d \lambda_k = 1$.
- ($\Rightarrow$) Taking determinants gives $\delta_k = (\lambda_k^{-1})^n \in (K^\times)^n$ for all $k$ and $\prod_{k=1}^d \delta_k = (\prod_{k=1}^d \lambda_k)^{-n} = 1$.
- ($\Leftarrow$) Suppose $\prod_{k=1}^d \delta_k = 1$ and $\delta_k \in (K^\times)^n$ for $k = 1, \dots, d-1$. Then $\delta_d = (\delta_1 \cdots \delta_{d-1})^{-1} \in (K^\times)^n$ as well. Choose $\mu_k \in K^\times$ with $\mu_k^n = \delta_k^{-1}$ for each $k \in [d]$, and set $\zeta := \prod_{k=1}^d \mu_k \in K^\times$. Then $\zeta^n = (\prod_{k=1}^d \delta_k)^{-1} = 1$, so $\zeta \in \mu_n(K) \subseteq K^\times$. Setting $\lambda_1 := \zeta^{-1} \mu_1 \in K^\times$ and $\lambda_k := \mu_k$ for $k \ge 2$ yields $\lambda_1^n = \zeta^{-n} \mu_1^n = \delta_1^{-1}$, $\lambda_k^n = \delta_k^{-1}$ for $k \ge 2$, and $\prod_{k=1}^d \lambda_k = \zeta^{-1} \zeta = 1$. Hence $g_{\mathrm{SL}} := (\lambda_1 A_1, \dots, \lambda_d A_d) \in \mathrm{SL}_n(K)^d$ satisfies $g_{\mathrm{SL}} \cdot T = T'$. $\blacksquare$

*Remark (General formats).* For rectangular formats $(n_1, \dots, n_d)$ with $L = \mathrm{lcm}(n_1, \dots, n_d)$, the geometric character is $\pi_{\mathrm{fmt}}(\delta_1, \dots, \delta_d) = \prod_{k=1}^d \delta_k^{L/n_k}$, and the Kummer kernel is $\bigoplus_{j=1}^{d-1} K^\times / (K^\times)^{e_j}$, where $e_1 \mid \dots \mid e_{d-1}$ are the elementary divisors of the $(d-1)$-column integer matrix with columns $n_j \mathbf{e}_j - n_d \mathbf{e}_d$. When the $n_k$ are pairwise coprime, every $e_j = 1$ and the Kummer part vanishes identically ($Q_K \cong K^\times$).

---

## 2. Even Orders $d = 2m \ge 4$, $n \ge 3$: Balanced Flattening, Contraction Anchors, and Generic Rigidity

Fix an even order $d = 2m \ge 4$ and dimension $n \ge 3$, and let $K$ be any field of characteristic $0$. Partition $[d] = I \sqcup J$ with $I = \{1, \dots, m\}$ and $J = \{m+1, \dots, 2m\}$.

### 2.1. Equivariant Contraction Operators and Mode Anchors

1. **Balanced flattening.** Reshape $T \in K^{n^d}$ into $F(T) \in \mathrm{Mat}_{n^m}(K)$ with rows indexed by $(i_1, \dots, i_m) \in [n]^m$ and columns by $(i_{m+1}, \dots, i_{2m}) \in [n]^m$. Under $g = (A_1, \dots, A_d) \in \mathrm{GL}_n(K)^d$:
   $$F(g \cdot T) = (A_1 \otimes \dots \otimes A_m)\, F(T)\, (A_{m+1} \otimes \dots \otimes A_{2m})^T.$$
2. **Contragredient tensor.** Whenever $\det F(T) \neq 0$, reshape $F(T)^{-T} \in \mathrm{Mat}_{n^m}(K)$ back to a $d$-tensor $U(T) \in (K^n)^* \otimes \dots \otimes (K^n)^*$. Since $(P F Q^T)^{-T} = P^{-T} F^{-T} Q^{-1} = P^{-T} F^{-T} (Q^{-T})^T$, we have exact contragredient equivariance:
   $$U(g \cdot T) = (A_1^{-T}, A_2^{-T}, \dots, A_d^{-T}) \cdot U(T).$$
3. **Pairwise contraction operators.** For any pair $(a, b) \in I \times J$, contract $T$ with $U(T)$ over all $d - 2$ modes in $[d] \setminus \{a, b\}$ to obtain $C_{\{a,b\}}(T) \in \mathrm{Mat}_{n^2}(K) \cong \mathrm{End}(V_a \otimes V_b)$:
   $$(C_{\{a,b\}}(T))_{(i_a, i_b), (j_a, j_b)} := \sum_{\mathbf{i}_S \in [n]^{d-2}} T_{\mathbf{i}_S, i_a, i_b}\, U(T)_{\mathbf{i}_S, j_a, j_b} \qquad (S = [d] \setminus \{a, b\}).$$
   Because modes in $S$ pair $A_s$ with $A_s^{-T}$, every $s \in S$ cancels identically, giving exact conjugation equivariance:
   $$C_{\{a,b\}}(g \cdot T) = (A_a \otimes A_b)\, C_{\{a,b\}}(T)\, (A_a \otimes A_b)^{-1}. \tag{2}$$
   *(Note: First-order partial traces $\mathrm{Tr}_{V_b}(C_{\{a,b\}}(T)) = n^{m-1} I_n$ and $\mathrm{Tr}_{V_a}(C_{\{a,b\}}(T)) = n^{m-1} I_n$ are identically scalar because contracting all of $J$ or $I$ computes $F F^{-1} = I_{n^m}$. Squaring $C_{\{a,b\}}(T)$ breaks this degeneracy for all $n \ge 3$.)*
4. **Canonical mode anchors.** Define the star set of $d - 1$ cross-cut pairs
   $$\mathcal{S}_d := \{(a, m+1) : a \in \{1, \dots, m\}\} \cup \{(1, b) : b \in \{m+2, \dots, 2m\}\}.$$
   For each $k \in [d]$, fix its partner $p(k) := m+1$ if $k \in I$ and $p(k) := 1$ if $k \in J$, and define
   $$E_k(T) := \mathrm{Tr}_{V_{p(k)}}\!\left(C_{\{k, p(k)\}}(T)^2\right) \in \mathrm{Mat}_n(K).$$
   By (2) and partial-trace invariance under conjugation on the traced factor:
   $$E_k(g \cdot T) = A_k\, E_k(T)\, A_k^{-1} \qquad \text{for all } k \in [d],\ g = (A_1, \dots, A_d) \in \mathrm{GL}_n(K)^d. \tag{3}$$

*Remark (Why $n \ge 3$ is sharp).* For $n = 2$, $\mathrm{Tr}_{V_a}(C) = \mathrm{Tr}_{V_b}(C) = 2^{m-1} I_2$ forces $C \in \mathrm{span}\{I_2 \otimes I_2,\, \sigma_r \otimes \sigma_s : r, s \in \{1,2,3\}\}$ where $\sigma_r \in \mathfrak{sl}_2$. Since the square of every traceless $2 \times 2$ matrix is a scalar matrix, $\mathrm{Tr}_{V_b}(C^k)$ is identically scalar for all $k \ge 1$. Moreover, for $n = 2, d = 4$ (4-qubits), even a generic tensor has nontrivial finite stabilizer $(\mathbb{Z}/2)^2$ in $\mathrm{PGL}_2^4$, so $\mathrm{Aut}_{\mathrm{GL}}(T) \neq Z_4(K)$ generically. Thus $n \ge 3$ is sharp.

### 2.2. The Anchor-Rigid Generic Source Class $\mathcal{G}_{n,d}(K)$

Define $\mathcal{G}_{n,d}(K) \subseteq K^{n^d}$ to be the set of tensors $T$ satisfying:
- **(G1)** $\det F(T) \neq 0$;
- **(G2)** For every $k \in [d]$, the characteristic polynomial $\chi_{E_k(T)}(z) \in K[z]$ is squarefree ($\mathrm{disc}(\chi_{E_k(T)}) \neq 0$);
- **(G3)** For every star pair $(a, b) \in \mathcal{S}_d$, the $K$-linear intertwiner space in $K[E_a(T)] \otimes_K K[E_b(T)]$ is $1$-dimensional:
  $$\dim_K \big\{W \in K[E_a(T)] \otimes_K K[E_b(T)] : W\, C_{\{a,b\}}(T) = C_{\{a,b\}}(T)\, W\big\} = 1.$$

### Theorem 2.1 (Non-Emptiness, Strong Rigidity, and Bounded-Height Density of $\mathcal{G}_{n,d}$)
For every $n \ge 3$ and every even $d = 2m \ge 4$:
1. **(Geometric strong rigidity)** Every $T \in \mathcal{G}_{n,d}(K)$ is geometrically strongly rigid: $\mathrm{Aut}_{\mathrm{GL}(\bar{K})}(T) = Z_d(\bar{K})$.
2. **(Zariski-open non-emptiness)** $\mathcal{G}_{n,d}$ is a nonempty $\mathrm{GL}_n^d$-invariant Zariski-open subset of $\mathbb{A}^{n^d}$ defined over $\mathbb{Q}$, containing the complement of the vanishing locus of a nonzero integer polynomial $Q_{n,d} \in \mathbb{Z}[T_{i_1,\dots,i_d}]$ of total degree
   $$\deg(Q_{n,d}) \le n^m\big(1 + 2 d n(n-1) + (d - 1)(2 n^3 - n^2 - 1)\big) = O(d\, n^{m+3}).$$
3. **(Bounded-height density)** For every integer $H \ge 1$,
   $$\Pr_{T \sim \mathrm{Unif}([-H, H]^{n^d})}\!\big[T \in \mathcal{G}_{n,d}(\mathbb{Q})\big] \ge 1 - \frac{\deg(Q_{n,d})}{2H + 1} = 1 - O\!\left(\frac{d\, n^{m+3}}{H}\right).$$
   Over $\mathbb{R}$ and $\mathbb{C}$, $\mathcal{G}_{n,d}$ has full Lebesgue measure (probability $1$ under any continuous distribution with density).

*Proof.*
**Part 1 (Strong rigidity).** Let $T \in \mathcal{G}_{n,d}(K)$ and $g = (A_1, \dots, A_d) \in \mathrm{Aut}_{\mathrm{GL}(\bar{K})}(T)$. By (3), $A_k E_k(T) A_k^{-1} = E_k(T)$ for all $k \in [d]$. By (G2), $E_k(T)$ has $n$ distinct eigenvalues over $\bar{K}$, so its centralizer in $\mathrm{Mat}_n(\bar{K})$ is $\bar{K}[E_k(T)]$, whence $A_k \in \bar{K}[E_k(T)]^\times$. By (2), for every $(a, b) \in \mathcal{S}_d$, the element $W = A_a \otimes A_b \in \bar{K}[E_a(T)] \otimes_{\bar{K}} \bar{K}[E_b(T)]$ satisfies $W C_{\{a,b\}}(T) = C_{\{a,b\}}(T) W$. Because base change $K \hookrightarrow \bar{K}$ preserves the dimension of the kernel of a $K$-linear map, (G3) forces $A_a \otimes A_b = \mu_{a,b}(I_n \otimes I_n)$ for some $\mu_{a,b} \in \bar{K}^\times$. Since $A_a, A_b \neq 0$, this forces $A_a = \lambda_a I_n$ and $A_b = \lambda_b I_n$ with $\lambda_a, \lambda_b \in \bar{K}^\times$. Because $\mathcal{S}_d$ spans all modes $[d]$, $A_k = \lambda_k I_n$ for all $k \in [d]$. Finally, $g \cdot T = (\prod_{k=1}^d \lambda_k) T = T$ and $T \neq 0$ (by (G1)) force $\prod_{k=1}^d \lambda_k = 1$. Thus $g \in Z_d(\bar{K})$.

**Part 2 (Non-emptiness via the 3-slice Vandermonde perturbation witness).** Since $\mathbb{A}^{n^d}$ is irreducible, it suffices to show each open condition (G1), (G2)$_k$, and (G3)$_{(a,b)}$ is individually nonempty. By mode permutation symmetry within $I$, within $J$, and swapping $I \leftrightarrow J$, it suffices to exhibit a single tensor $T(\varepsilon)$ satisfying (G1), (G2)$_1$, (G2)$_{m+1}$, and (G3)$_{(1, m+1)}$ simultaneously.

Index $(i_2, \dots, i_m) \in [n]^{m-1}$ by $u \in \{0, 1, \dots, n^{m-1} - 1\}$. Since $n \ge 3$ and $m \ge 2$, we have $n^{m-1} \ge 3$, so $u = 0, 1, 2$ all exist and $n^{m-1} - 2 \ge 1$. Fix distinct positive parameters $t_1, \dots, t_n > 0$ and define $T(\varepsilon)$ so that $F(T(\varepsilon))$ is block-diagonal across $u \in \{0, \dots, n^{m-1}-1\}$ with $n \times n$ blocks:
$$B_0 = \mathrm{diag}(t_1, \dots, t_n), \qquad B_1(\varepsilon) = \mathrm{diag}(t_1^2, \dots, t_n^2) + \varepsilon (J_n - I_n), \qquad B_u = I_n \;\; (u \ge 2),$$
where $J_n$ is the $n \times n$ all-ones matrix.
- **At $\varepsilon = 0$:** $\det F(T(0)) = \prod_{i=1}^n t_i^3 > 0$. Computing $C(0) := C_{\{1, m+1\}}(T(0))$ gives $C(0)_{(i, i), (j, j)} = M_{i, j} := (n^{m-1} - 2) + \frac{t_i}{t_j} + \frac{t_i^2}{t_j^2}$ and all other entries $0$. Hence $E_1(T(0)) = E_{m+1}(T(0)) = \mathrm{diag}(\lambda_1, \dots, \lambda_n)$ with $\lambda_i(t) = \sum_{k=1}^n M_{i, k} M_{k, i}$. Evaluating at $t_1 = x \to \infty$ and $t_2 = \dots = t_n = 1$ yields
  $$\lambda_1 = (n - 1)(n^{m-1} - 2) x^2 + O(x), \qquad \lambda_j = (n^{m-1} - 2) x^2 + O(x) \quad (j \ge 2).$$
  Since $n - 1 \ge 2 > 1$ and $n^{m-1} - 2 \ge 1$, $\lambda_1(t) \not\equiv \lambda_j(t)$ as rational functions of $(t_1, \dots, t_n)$. By symmetry, $\prod_{1 \le i < j \le n} (\lambda_i(t) - \lambda_j(t)) \not\equiv 0$, so there exist distinct rational $t_1, \dots, t_n \in \mathbb{Q}_{>0}$ with $\lambda_1, \dots, \lambda_n$ pairwise distinct. Fix such $(t_1, \dots, t_n)$.
- **At order $O(\varepsilon)$:** For sufficiently small $\varepsilon \neq 0$, $E_1(T(\varepsilon))$ and $E_{m+1}(T(\varepsilon))$ remain diagonalizable with $n$ distinct eigenvalues and analytic eigenbases $P_1(\varepsilon) = I_n + \varepsilon X_1 + O(\varepsilon^2)$, $P_2(\varepsilon) = I_n + \varepsilon X_2 + O(\varepsilon^2)$. In this eigenbasis, $\widehat{C}(\varepsilon) = (P_1^{-1} \otimes P_2^{-1}) C(\varepsilon) (P_1 \otimes P_2)$ satisfies:
  1. For all $i, j \in [n]$, $\widehat{C}(\varepsilon)_{(i, i), (j, j)} = M_{i, j} + O(\varepsilon) \neq 0$, so all $n$ diagonal vertices $\{(k, k)\}$ form a clique in the support graph of $\widehat{C}(\varepsilon)$.
  2. Since $(B_1(\varepsilon))_{i, j} = \varepsilon$ for $i \neq j$ and $(B_1(\varepsilon)^{-T})_{k, k} = t_k^{-2} + O(\varepsilon)$, the first-order entry of $C(\varepsilon)_{(i, j), (k, k)}$ for $i \neq j$ is $\varepsilon t_k^{-2}$. Subtracting the commutator $[X_1 \otimes I + I \otimes X_2, C(0)]_{(i, j), (k, k)} = (X_1)_{i, j} M_{j, k} + (X_2)_{j, i} M_{i, k}$ gives the exact $O(\varepsilon)$ coefficient of $\widehat{C}(\varepsilon)_{(i, j), (k, k)}$:
     $$c_{i, j, k} = -(n^{m-1} - 2)\big((X_1)_{i, j} + (X_2)_{j, i}\big) - \big(t_j (X_1)_{i, j} + t_i (X_2)_{j, i}\big) t_k^{-1} + \big(1 - t_j^2 (X_1)_{i, j} - t_i^2 (X_2)_{j, i}\big) t_k^{-2}.$$
     Suppose for contradiction that $c_{i, j, k} = 0$ for all $k \in \{1, \dots, n\}$. Since $n \ge 3$ and $t_1, \dots, t_n$ are distinct, the Vandermonde columns $(1, t_k^{-1}, t_k^{-2})_{k=1}^n$ are linearly independent, forcing all three coefficients to vanish:
     $$(n^{m-1} - 2)((X_1)_{i, j} + (X_2)_{j, i}) = 0, \qquad t_j (X_1)_{i, j} + t_i (X_2)_{j, i} = 0, \qquad 1 - t_j^2 (X_1)_{i, j} - t_i^2 (X_2)_{j, i} = 0.$$
     Since $n^{m-1} - 2 \ge 1$ and $t_i \neq t_j$, the first two equations force $(X_1)_{i, j} = (X_2)_{j, i} = 0$, contradicting the third ($1 = 0$).
  3. Hence for every off-diagonal vertex $(i, j)$ ($i \neq j$), there exists $k \in [n]$ with $\widehat{C}(\varepsilon)_{(i, j), (k, k)} \neq 0$ for all sufficiently small $\varepsilon \neq 0$. Thus the support graph of $\widehat{C}(\varepsilon)$ on $[n]^2$ is connected! Any $W \in K[E_1] \otimes K[E_{m+1}]$ is diagonal in the eigenbasis ($W = \mathrm{diag}(w_{i, j})$), and $W \widehat{C}(\varepsilon) = \widehat{C}(\varepsilon) W$ forces $w_{i, j} = w_{i', j'}$ along every edge, hence all $w_{i, j}$ are equal, i.e., $W \in K \cdot (I_n \otimes I_n)$. This proves (G3)$_{(1, m+1)}$ is nonempty.

**Degree bound and Part 3.** Writing $U = \mathrm{adj}(F)^T / \det F$, the cleared-denominator matrices $\widetilde{C}_{\{a,b\}} = (\det F) C_{\{a,b\}}$ and $\widetilde{E}_k = (\det F)^2 E_k$ have entries of polynomial degree $n^m$ and $2 n^m$ in $T$, respectively. Thus:
- $\det F(T)$ has degree $n^m$;
- $\mathrm{disc}(\chi_{\widetilde{E}_k(T)})$ has degree $n(n-1) \cdot 2n^m = 2 n^{m+1}(n-1)$ for each $k \in [d]$;
- Condition (G3)$_{(a,b)}$ holds iff some $(n^2 - 1) \times (n^2 - 1)$ minor of the $n^4 \times (n^2 - 1)$ commutator matrix $\widetilde{M}_{a,b}(T)$ with columns $\mathrm{vec}([\widetilde{E}_a^r \otimes \widetilde{E}_b^s, \widetilde{C}_{\{a,b\}}])$ ($(r, s) \in \{0, \dots, n-1\}^2 \setminus \{(0,0)\}$) is nonzero. Column $(r, s)$ has degree $2n^m(r + s) + n^m$, so any $(n^2 - 1) \times (n^2 - 1)$ minor has degree at most
  $$\sum_{(r,s) \neq (0,0)} \big(2 n^m(r + s) + n^m\big) = n^m(2 n^3 - n^2 - 1).$$
Multiplying $\det F$, the $d$ discriminants, and one non-identically-zero $(n^2-1) \times (n^2-1)$ minor for each of the $d - 1$ star pairs yields a nonzero polynomial $Q_{n,d} \in \mathbb{Z}[T]$ of total degree at most $n^m(1 + 2 d n(n-1) + (d-1)(2n^3 - n^2 - 1))$ whose non-vanishing implies $T \in \mathcal{G}_{n,d}$. Part 3 follows immediately from the Schwartz–Zippel lemma on $[-H, H]^{n^d}$. $\blacksquare$

---

## 3. Deterministic Polynomial-Time Average-Case $\mathrm{GL}$- and $\mathrm{SL}$-Isomorphism over $\mathbb{Q}$, Number Fields, $\mathbb{R}$, and $\mathbb{C}$

### Theorem 3.1 (Deterministic Polynomial-Time Even-Order $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ over $\mathbb{Q}$ and Number Fields)
Let $d = 2m \ge 4$ and $n \ge 3$, and let $K$ be $\mathbb{Q}$ or an explicitly given number field $K = \mathbb{Q}(\alpha)$ of degree $r = [K : \mathbb{Q}]$. There is a **deterministic polynomial-time** algorithm (in $N = n^d$, $r$, and the bit-length $b$ of the inputs) that, given $T, T' \in K^{n^d}$:
1. Checks whether $T \in \mathcal{G}_{n,d}(K)$ (and aborts with "outside generic class" if not);
2. When $T \in \mathcal{G}_{n,d}(K)$, decides **both** $T \cong_{\mathrm{GL}_n(K)^d} T'$ and $T \cong_{\mathrm{SL}_n(K)^d} T'$ with zero error, and whenever isomorphic, outputs an explicit transporter $g_0 \in \mathrm{GL}_n(K)^d$ (respectively $g_{\mathrm{SL}} \in \mathrm{SL}_n(K)^d$).

*Proof (Algorithm, Correctness, and Bit-Complexity).*
**Algorithm.** Given $T, T' \in K^{n^d}$:
1. **Flattening & contractions.** Compute $F(T), F(T') \in \mathrm{Mat}_{n^m}(K)$. Check $\det F(T) \neq 0$ (if $0$, abort) and $\det F(T') \neq 0$ (if $0$, return NO). Compute $U(T) = F(T)^{-T}$, $U(T') = F(T')^{-T}$, the $d - 1$ contractions $C_{\{a,b\}}(T), C_{\{a,b\}}(T')$ for $(a, b) \in \mathcal{S}_d$, and the $d$ anchors $E_k(T), E_k(T') \in \mathrm{Mat}_n(K)$.
2. **Deterministic cyclic alignment (no factoring, no eigenvalues).** For each $k \in [d]$, evaluate the Krylov matrices $P(t) = [v(t), E_k(T) v(t), \dots, E_k(T)^{n-1} v(t)]$ along the integer moment curve $v(t) = (1, t, t^2, \dots, t^{n-1})^T$ for $t = 0, 1, \dots, n(n-1)$.
   - *Claim:* If $\chi_{E_k(T)}$ is squarefree, at least one $t \in \{0, 1, \dots, n(n-1)\}$ yields $\det P(t) \neq 0$.
   - *Proof of Claim:* Over $\bar{K}$, $E_k(T)$ has $n$ distinct eigenvalues with nonzero left eigenvectors $\ell_1^T, \dots, \ell_n^T$. A vector $v$ is cyclic iff $\prod_{j=1}^n (\ell_j^T v) \neq 0$. Each $\ell_j^T v(t)$ is a nonzero polynomial in $t$ of degree $\le n - 1$, so the product has at most $n(n-1)$ roots. Hence at least one of the $n(n-1) + 1$ integers $t \in \{0, \dots, n(n-1)\}$ gives a cyclic vector!
   - Compute $\chi_{E_k(T)}$ directly from $P(t)^{-1} E_k(T)^n v(t)$ and verify $\gcd(\chi_{E_k(T)}, \chi'_{E_k(T)}) = 1$ (if not, abort). Repeat for $E_k(T')$; if $\chi_{E_k(T)} \neq \chi_{E_k(T')}$, return NO. Setting $B_k := P'_k P_k^{-1} \in \mathrm{GL}_n(K)$ gives $B_k E_k(T) B_k^{-1} = E_k(T')$ deterministically.
3. **Verify (G3) and recover centralizer factors linearly.** Set $E_k := E_k(T')$ and $\widetilde{C}_{\{a,b\}} := (B_a \otimes B_b) C_{\{a,b\}}(T) (B_a^{-1} \otimes B_b^{-1})$. For each $(a, b) \in \mathcal{S}_d$:
   - First check $\dim_K \{W \in K[E_a] \otimes K[E_b] : W \widetilde{C}_{\{a,b\}} = \widetilde{C}_{\{a,b\}} W\} = 1$ (if $> 1$, abort: $T \notin \mathcal{G}_{n,d}(K)$).
   - Solve the homogeneous $K$-linear system of $n^4$ equations in $n^2$ unknowns $\Gamma = (\gamma_{r, s})_{0 \le r, s \le n-1}$:
     $$W(\Gamma)\, \widetilde{C}_{\{a,b\}} = C_{\{a,b\}}(T')\, W(\Gamma), \qquad W(\Gamma) := \sum_{r=0}^{n-1} \sum_{s=0}^{n-1} \gamma_{r, s}\, (E_a^r \otimes E_b^s). \tag{4}$$
   - If the solution space is $\{0\}$, return NO. Otherwise, since any two solutions $W_1, W_2$ with $W_1$ invertible give $W_1^{-1} W_2$ commuting with $\widetilde{C}_{\{a,b\}}$, when $T \cong_{\mathrm{GL}} T'$ the solution space has dimension **exactly $1$**, spanned by a nonzero $\Gamma_{a,b} \in \mathrm{Mat}_n(K)$ of rank $1$.
   - Check $\dim = 1$ and $\mathrm{rank}(\Gamma_{a,b}) = 1$ (if not, return NO). Factor $\Gamma_{a,b} = u_{a,b} v_{a,b}^T$ directly from any nonzero pivot entry of $\Gamma_{a,b}$, and set $\widetilde{D}_a = \sum_{r=0}^{n-1} (u_{a,b})_r E_a^r$ and $\widetilde{D}_b = \sum_{s=0}^{n-1} (v_{a,b})_s E_b^s$. (Since $\mathcal{S}_d$ covers $[d]$, this assigns one $\widetilde{D}_k \in K[E_k]$ to each $k \in [d]$.) Check $\det(\widetilde{D}_k) \neq 0$ for all $k$ (if $0$, return NO).
4. **Exact $\mathrm{GL}_n(K)^d$-transporter recovery.** Set $M_k := \widetilde{D}_k B_k \in \mathrm{GL}_n(K)$ and compute $S := (M_1, \dots, M_d) \cdot T \in K^{n^d}$. Test whether $T' = c \cdot S$ for a unique scalar $c \in K^\times$. If not, return NO. Otherwise,
   $$g_0 := (c M_1, M_2, \dots, M_d) \in \mathrm{GL}_n(K)^d$$
   satisfies $g_0 \cdot T = T'$, and $T \cong_{\mathrm{GL}_n(K)^d} T'$ holds!
5. **Exact $\mathrm{SL}_n(K)^d$ decision and witness reconstruction.** Compute $\delta_k := \det((g_0)_k) \in K^\times$ for $k = 1, \dots, d$.
   - Check $\prod_{k=1}^d \delta_k = 1$; if not, return NO for $\mathrm{TI}_{\mathrm{SL}}$.
   - For each $k = 1, \dots, d$:
     * **Over $K = \mathbb{Q}$:** Write $\delta_k = p_k / q_k$ in lowest terms ($q_k > 0$). If $n$ is even and $p_k < 0$, return NO. Test whether $|p_k|$ and $q_k$ are exact $n$-th powers via deterministic integer binary search (taking $O(\log^2(|p_k| q_k))$ bit operations), yielding $\alpha_k \in \mathbb{Q}^\times$ with $\alpha_k^n = \delta_k$ (or return NO if either fails).
     * **Over a number field $K = \mathbb{Q}(\alpha)$:** Factor $X^n - \delta_k \in K[X]$ in deterministic polynomial time via Lenstra (1983) / Landau (1985) (LLL-based number-field polynomial factorization). Test whether it has a linear factor $X - \alpha_k \in K[X]$; if not, return NO.
   - Set $\mu_k := \alpha_k^{-1}$, $\zeta := \prod_{k=1}^d \mu_k \in \mu_n(K)$, $\lambda_1 := \zeta^{-1} \mu_1$, and $\lambda_k := \mu_k$ ($k \ge 2$). Return YES with $g_{\mathrm{SL}} := (\lambda_1 (g_0)_1, \dots, \lambda_d (g_0)_d) \in \mathrm{SL}_n(K)^d$.

**Correctness.** If $g = (A_1, \dots, A_d) \in \mathrm{GL}_n(K)^d$ satisfies $g \cdot T = T'$, then $D_k := A_k B_k^{-1} \in K[E_k]^\times$ satisfies $(D_a \otimes D_b) \widetilde{C}_{\{a,b\}} = C_{\{a,b\}}(T') (D_a \otimes D_b)$, so $D_a \otimes D_b$ is a nonzero rank-1 solution to (4). By (G3) for $T$, any solution $W$ satisfies $(D_a^{-1} \otimes D_b^{-1}) W \in K \cdot (I_n \otimes I_n)$, so the solution space is $1$-dimensional, spanned by $D_a \otimes D_b$. Hence $\widetilde{D}_k = \beta_k D_k$ for scalars $\beta_k \in K^\times$, so $S = (\prod \beta_k) T'$ is a nonzero scalar multiple of $T'$, and Step 4 recovers a valid $g_0$. Step 5 is exact by Lemma 1.1 and Theorem 2.1(1).

**Exact Bit-Complexity over $\mathbb{Q}$.** Let $T, T' \in \mathbb{Z}^{n^d}$ have entries bounded by $H$ ($b = \lceil \log_2(H+1) \rceil + 1$), $N = n^d$, $M = n^m = \sqrt{N}$.
- By Hadamard's bound, $\log_2 |\det F| \le M(\frac{1}{2}\log_2 M + b) = O(\sqrt{N}(\log N + b))$. Clearing denominators via $\widetilde{U} = \mathrm{adj}(F)^T \in \mathrm{Mat}_M(\mathbb{Z})$, every entry of $\widetilde{U}$, $\widetilde{C}_{\{a,b\}} = (\det F) C_{\{a,b\}}$, and $\widetilde{E}_k = (\det F)^2 E_k$ has bit-length $O(\sqrt{N}(\log N + b))$.
- Moment-curve vectors $v(t)$ ($0 \le t \le n(n-1)$) have bit-length $O(n \log n)$, so $P_k, B_k$, the $n^4 \times n^2$ linear system (4), $\widetilde{D}_k$, $g_0$, and $\delta_k = \det((g_0)_k)$ all have numerator/denominator bit-lengths $\mathrm{poly}(n, \sqrt{N}, b) = \mathrm{poly}(N, b)$.
- Exact Bareiss / fraction-free Gaussian elimination and integer $n$-th root binary search run in deterministic $\mathrm{poly}(N, b) = \mathrm{poly}(n^d, \log H)$ bit operations. Over a number field $K = \mathbb{Q}(\alpha)$, all linear algebra and Landau–Lenstra factoring of $X^n - \delta_k$ run in deterministic $\mathrm{poly}(n^d, [K : \mathbb{Q}], b, b_\alpha)$ bit operations. $\blacksquare$

### Corollary 3.2 (Exact Algebraic Orbit Criteria over $\mathbb{C}$ and $\mathbb{R}$: The Sign Obstruction)
Let $d = 2m \ge 4$, $n \ge 3$, and $T \in \mathcal{G}_{n,d}(K)$ ($K \in \{\mathbb{C}, \mathbb{R}\}$). Let $g_0 = (A_1, \dots, A_d) \in \mathrm{GL}_n(K)^d$ be any $\mathrm{GL}$-transporter from $T$ to $T'$ (computed algebraically by Steps 1–4 of Theorem 3.1).
1. **Over $\mathbb{C}$ (every $n \ge 3$):** Since $(\mathbb{C}^\times)^n = \mathbb{C}^\times$, the Kummer obstruction vanishes identically:
   $$T \cong_{\mathrm{SL}_n(\mathbb{C})^d} T' \iff T \cong_{\mathrm{GL}_n(\mathbb{C})^d} T' \;\wedge\; \prod_{k=1}^d \det(A_k) = 1.$$
2. **Over $\mathbb{R}$, odd $n \ge 3$:** Since every $x \in \mathbb{R}^\times$ has a unique real $n$-th root $\mathrm{sgn}(x)|x|^{1/n}$, the Kummer obstruction vanishes identically:
   $$T \cong_{\mathrm{SL}_n(\mathbb{R})^d} T' \iff T \cong_{\mathrm{GL}_n(\mathbb{R})^d} T' \;\wedge\; \prod_{k=1}^d \det(A_k) = 1.$$
3. **Over $\mathbb{R}$, even $n \ge 4$:** Since $(\mathbb{R}^\times)^n = \mathbb{R}_{>0}$, there is a sharp **sign obstruction** in $(\mathbb{Z}/2)^{d-1}$:
   $$T \cong_{\mathrm{SL}_n(\mathbb{R})^d} T' \iff T \cong_{\mathrm{GL}_n(\mathbb{R})^d} T' \;\wedge\; \prod_{k=1}^d \det(A_k) = 1 \;\wedge\; \det(A_k) > 0 \;\;\forall k \in [d].$$
   In particular, inside any single $\mathrm{GL}_n(\mathbb{R})^d$-orbit of $T \in \mathcal{G}_{n,d}(\mathbb{R})$ with fixed geometric invariant $\prod \det(A_k) = 1$, there are **exactly $2^{d-1}$ distinct $\mathrm{SL}_n(\mathbb{R})^d$-orbits** (indexed by sign tuples $(\varepsilon_1, \dots, \varepsilon_d) \in \{\pm 1\}^d$ with $\prod_{k=1}^d \varepsilon_k = +1$), all of which collapse into a single $\mathrm{SL}_n(\mathbb{C})^d$-orbit!

*Proof.* Immediate from Lemma 1.1 and Theorem 2.1(1) upon substituting $(\mathbb{C}^\times)^n = \mathbb{C}^\times$, $(\mathbb{R}^\times)^n = \mathbb{R}^\times$ ($n$ odd), and $(\mathbb{R}^\times)^n = \mathbb{R}_{>0}$ ($n$ even). $\blacksquare$

---

## 4. Global-to-Local Prime-Reduction Transfer for General Orders $d \ge 3$

We now connect average-case finite-field $\mathrm{TI}_{\mathrm{SL}}$ algorithms (including odd orders $d \ge 5$, even orders $d \ge 4$, and rectangular $3$-tensors $n_1 \times n_2 \times n_3$) to global fields $K$ (number fields and function fields $\mathbb{F}_q(t)$) via Chebotarev–Grunwald–Wang reduction modulo primes.

Recall that a pair $(K, n)$ is **Grunwald–Wang special** if $8 \mid n$ (writing $2^s \parallel n$ with $s \ge 3$) and $K(\zeta_{2^s})/K$ is not cyclic. Note that:
- For **every odd $n$** and every $n \equiv 2, 4 \pmod 8$, $(K, n)$ is **never** special for any global field $K$.
- For $K = \mathbb{F}_q(t)$ with $\mathrm{char}(\mathbb{F}_q) \nmid n$, $(K, n)$ is **never** special (constant-field extensions are cyclic).

### Theorem 4.1 (Average-Case Global-to-Local Transfer for $d$-Tensor $\mathrm{TI}_{\mathrm{SL}}$, All $d \ge 3$)
Fix a tensor order $d \ge 3$ and cube format $n^d$ (the same holds for any format $(n_1, \dots, n_d)$ replacing $n$ by the Kummer elementary divisors $e_j$). Suppose:
- **(H1) Polynomial-degree rigid algorithmic class:** There is a nonzero polynomial $P_{\mathrm{alg}} \in \mathcal{O}_K[T_{i_1,\dots,i_d}]$ of degree $D_{\mathrm{alg}} = \mathrm{poly}(n^d)$ such that over every residue field $k_v$ (of characteristic $\nmid n$), every $\bar{T}$ with $P_{\mathrm{alg}}(\bar{T}) \neq 0$ is strongly rigid ($\mathrm{Aut}_{\mathrm{GL}(\bar{k}_v)}(\bar{T}) = Z_d(\bar{k}_v)$), and there is a uniform polynomial-time algorithm $\mathcal{A}_{\mathrm{fin}}$ deciding $\mathrm{TI}_{\mathrm{SL}, k_v}(\bar{T}, \bar{T}')$ on all pairs with $P_{\mathrm{alg}}(\bar{T}) \neq 0$.
- **(H2) Non-speciality:** $(K, n)$ is not Grunwald–Wang special.
- **(H3) Transporter height promise:** On $\mathrm{GL}_n(K)^d$-isomorphic inputs $(T, T')$ of height $\le H$ with $P_{\mathrm{alg}}(T) \neq 0$, some transporter $g_0$ has logarithmic height $\le H_g = \mathrm{poly}(n^d, \log H)$ (and degree $\le D_g$ over $\mathbb{F}_q(t)$).

Then for integral inputs $T, T' \in \mathcal{O}_K^{n^d}$ with $P_{\mathrm{alg}}(T) \neq 0$ and $T \cong_{\mathrm{GL}_n(K)^d} T'$:
1. **(Automatic Uniform Rigidity)** The total number (or degree, over $\mathbb{F}_q(t)$) of bad places $v$ where $T \bmod v$ fails $P_{\mathrm{alg}}(\bar{T}) \neq 0$ or where $g_0^{\pm 1}$ is not $v$-integral is automatically bounded by $B = O(D_{\mathrm{alg}} [K : \mathbb{Q}] \log H + n^2 H_g) = \mathrm{poly}(n^d, [K : \mathbb{Q}], \log H, H_g)$.
2. **(Unconditional Detecting Density)** If $T \not\cong_{\mathrm{SL}_n(K)^d} T'$, the set of places $v$ at which $\mathcal{A}_{\mathrm{fin}}(T \bmod v, T' \bmod v)$ outputs NO has Dirichlet density $1$ if $\chi(c(T, T')) \neq 1$, and density $\ge \frac{1}{n \varphi(n)}$ if $\chi(c(T, T')) = 1$.
3. **(Function Fields $K = \mathbb{F}_q(t)$, Unconditional)** Over $K = \mathbb{F}_q(t)$ ($\mathrm{char}(\mathbb{F}_q) \nmid n$), reducing modulo randomly sampled places of degree $e = \Theta(\log(n^d D_{\mathrm{alg}} D_T D_g) / \log q)$ and invoking $\mathcal{A}_{\mathrm{fin}}$ decides $\mathrm{TI}_{\mathrm{SL}, K}(T, T')$ in **unconditional randomised polynomial time**.
4. **(Number Fields $K$ under GRH / ERH)** Over a number field $K$, assuming GRH for the Kummer splitting fields $L_k = K(\zeta_n, \delta_k^{1/n})$ (of degree $\le n \varphi(n)$), sampling $O(n \varphi(n) \log(1/\epsilon))$ degree-$1$ primes $\mathfrak{p}$ of norm $p \le X = \mathrm{poly}(n^d, [K : \mathbb{Q}], \log d_K, \log H, H_g)$ and running $\mathcal{A}_{\mathrm{fin}}$ modulo $\mathfrak{p}$ decides $\mathrm{TI}_{\mathrm{SL}, K}(T, T')$ in **randomised polynomial time** (and **deterministic polynomial time** by testing all degree-$1$ primes up to $X$ under ERH for $L_k$).

*Proof.*
- **(1)** Since $T \in \mathcal{O}_K^{n^d}$ has height $\le H$ and $P_{\mathrm{alg}}(T) \neq 0$, the product formula bounds the number of primes dividing $P_{\mathrm{alg}}(T)$ by $\log_2 |N_{K/\mathbb{Q}}(P_{\mathrm{alg}}(T))| = O(D_{\mathrm{alg}} [K : \mathbb{Q}] \log H)$ (and similarly by $D_{\mathrm{alg}} \deg T$ over $\mathbb{F}_q(t)$). Including poles of $g_0^{\pm 1}$ adds at most $O(n^2 H_g)$ bad places.
- **(2)** Let $c = c(T, T') \in Q_K \setminus \{1\}$ be represented by $(\delta_1, \dots, \delta_d)$. At any good place $v$, strong rigidity of $\bar{T} = T \bmod v$ gives $\mathrm{TI}_{\mathrm{SL}, k_v}(\bar{T}, \bar{T}') \iff \mathrm{red}_v(c) = 1 \in Q_{k_v}$. If $\chi(c) = \prod \delta_k \neq 1$, then $\chi(c) \not\equiv 1 \pmod v$ for all but finitely many $v$, giving density $1$. If $\chi(c) = 1$, then some $\delta_k \notin (K^\times)^n$. Because $(K, n)$ is not Grunwald–Wang special, the local-global map $K^\times/(K^\times)^n \to \prod_{v \notin S} K_v^\times/(K_v^\times)^n$ is injective for every finite set $S$. In the Galois extension $L_k = K(\zeta_n, \delta_k^{1/n})$ of degree $|G| \le n \varphi(n)$, an unramified place $v \nmid n$ detects $\delta_k \notin (k_v^\times)^n$ iff $\mathrm{Frob}_v$ lies in the nonempty conjugacy-invariant set $C = \{\sigma \in G : \sigma \text{ fixes no root of } X^n - \delta_k\}$. By Chebotarev's density theorem, the density of detecting places is $|C|/|G| \ge 1/(n \varphi(n))$.
- **(3)–(4)** Over $\mathbb{F}_q(t)$, Weil's effective Chebotarev theorem for curves applies unconditionally to the constant-field coset containing $C$, giving detecting proportion $\ge \frac{1}{2n\varphi(n)}$ among places of degree $e$ once $q^{e/2} \gg (g_{L_k} + |G|)|G|$ (where $g_{L_k} = \mathrm{poly}(n, D_g)$ by Riemann–Hurwitz). Over a number field $K$, the Lagarias–Odlyzko effective Chebotarev theorem under GRH for $\zeta_{L_k}$ bounds the error term by $O(X^{-1/2}(\log d_{L_k} + [L_k : \mathbb{Q}] \log X))$, where $\log d_{L_k} = \mathrm{poly}(n, [K : \mathbb{Q}], \log d_K, H_g)$. Choosing $X = \mathrm{poly}(\log d_{L_k}, B, n)$ ensures the good detecting primes form a $\ge \frac{1}{2n\varphi(n)}$ fraction of degree-$1$ primes of norm $\le X$. $\blacksquare$

### Proposition 4.2 (Sharpness of Grunwald–Wang Exclusion vs. Direct Global Canonization at Even Orders)
Let $K = \mathbb{Q}(\sqrt{7})$, $n = 8$, and let $d = 2m \ge 4$ be any even order (or $d = 3$). Let $T \in \mathcal{G}_{8, d}(\mathbb{Q}) \cap \mathbb{Z}^{8^d}$ (which exists by Theorem 2.1), and let $T' = g_0 \cdot T$ with
$$g_0 = \big(\mathrm{diag}(16, 1, \dots, 1),\ \mathrm{diag}(1/16, 1, \dots, 1),\ I_8, \dots, I_8\big).$$
Then:
1. **(Complete Local-to-Global Failure)** $T \cong_{\mathrm{SL}_8(K_v)^d} T'$ over **every** completion $K_v$ of $K$ (real places since $16 = (\sqrt{2})^8$; odd places since $16 \in \mathbb{F}_p^{\times 8}$ for every odd prime $p$ and Hensel lifts; and the dyadic place since $7 \equiv -1 \pmod 8 \implies \mathbb{Q}_2(\sqrt{7}) = \mathbb{Q}_2(i)$ where $(1+i)^8 = 16$). Yet $T \not\cong_{\mathrm{SL}_8(K)^d} T'$ globally over $K = \mathbb{Q}(\sqrt{7})$, because $x^8 = 16 \implies x^2 \in \{\pm 2, \pm 2i\}$, none of whose square roots lie in $\mathbb{Q}(\sqrt{7})$. Thus **no** mod-$\mathfrak{p}$ local-to-global transfer can decide $(T, T')$.
2. **(Direct Global Resolution)** For every even $d = 2m \ge 4$, Theorem 3.1 decides $T \not\cong_{\mathrm{SL}_8(K)^d} T'$ in **deterministic polynomial time** (unconditionally, with zero GRH), because it recovers $g_0$ globally over $K$ and verifies directly that $X^8 - 16 = (X^2 - 2)(X^2 + 2)(X^4 + 4)$ has no linear factor in $\mathbb{Q}(\sqrt{7})[X]$.

---

## 5. Summary Comparison Table

| Setting | Order / Dimension | Density of Generic Class | Complexity of $\mathrm{TI}_{\mathrm{SL}}$ | Assumptions / Obstructions |
|---|---|---|---|---|
| **$\mathbb{C}$** (char $0$ alg. closed) | Even $d = 2m \ge 4$, $n \ge 3$ | Zariski-open, full Lebesgue measure | Deterministic poly-time (exact arithmetic) | None; $\mathrm{TI}_{\mathrm{SL}} \iff \mathrm{TI} \wedge \prod \det A_k = 1$ |
| **$\mathbb{R}$**, odd $n$ | Even $d = 2m \ge 4$, $n \ge 3$ | Zariski-open, full Lebesgue measure | Deterministic poly-time (exact arithmetic) | None; $\mathrm{TI}_{\mathrm{SL}} \iff \mathrm{TI} \wedge \prod \det A_k = 1$ |
| **$\mathbb{R}$**, even $n$ | Even $d = 2m \ge 4$, $n \ge 4$ | Zariski-open, full Lebesgue measure | Deterministic poly-time (exact arithmetic) | Exact $(\mathbb{Z}/2)^{d-1}$ sign obstruction: $\det A_k > 0\ \forall k$ |
| **$\mathbb{Q}$** (height $\le H$) | Even $d = 2m \ge 4$, $n \ge 3$ | $1 - O(d\, n^{m+3} / H)$ | **Deterministic** $\mathrm{poly}(n^d, \log H)$ | **Unconditional**; works even for $8 \mid n$ |
| **Number field $K$** | Even $d = 2m \ge 4$, $n \ge 3$ | $1 - O(d\, n^{m+3} / H)$ | **Deterministic** $\mathrm{poly}(n^d, [K : \mathbb{Q}], b)$ | **Unconditional**; beats Grunwald–Wang Hasse failure |
| **Function field $\mathbb{F}_q(t)$** | General $d \ge 3$ (given $\mathcal{A}_{\mathrm{fin}}$) | Complement of $P_{\mathrm{alg}} = 0$ | **Unconditional** randomised poly-time | Requires $\mathrm{char}(\mathbb{F}_q) \nmid n$, height promise |
| **Number field $K$** (mod-$\mathfrak{p}$) | General $d \ge 3$ (given $\mathcal{A}_{\mathrm{fin}}$) | Complement of $P_{\mathrm{alg}} = 0$ | Randomised (GRH) / Det. (ERH) poly-time | Requires $(K, n)$ non-special (Grunwald–Wang), height promise |

---

## 6. Computational Verification Summary

An exact-arithmetic Python verification suite (using exact `fractions.Fraction` linear algebra for the $\mathbb{Q}$-algorithm, NumPy eigen-perturbation checks for the Vandermonde witness, and modular arithmetic for the Grunwald–Wang obstruction) verifies:
1. **Complete $\mathbb{Q}/\mathbb{R}/\mathbb{C}$ algorithm on all orbit regimes** for $d = 4$, $n \in \{3, 4\}$:
   - Regime 1 ($\mathrm{SL}_n(\mathbb{Q})^4$-isomorphic): exact recovery of $g_{\mathrm{SL}} \in \mathrm{SL}_n(\mathbb{Q})^4$ verified by direct tensor action $g_{\mathrm{SL}} \cdot T = T'$ and $\det((g_{\mathrm{SL}})_k) = 1$.
   - Regime 2 (Kummer-obstructed $\det = (2, 1/2, 1, 1)$): $\mathrm{GL}(\mathbb{Q}) = \text{True}$, $\mathrm{SL}(\mathbb{C}) = \text{True}$, $\mathrm{SL}(\mathbb{R}) = \text{True}$, $\mathrm{SL}(\mathbb{Q}) = \text{False}$.
   - Regime 3 (sign test $\det = (-1, -1, 1, 1)$): for $n = 4$ (even), $\mathrm{SL}(\mathbb{C}) = \text{True}$ while $\mathrm{SL}(\mathbb{R}) = \mathrm{SL}(\mathbb{Q}) = \text{False}$ (sharp sign obstruction); for $n = 3$ (odd), $\mathrm{SL}(\mathbb{C}) = \mathrm{SL}(\mathbb{R}) = \mathrm{SL}(\mathbb{Q}) = \text{True}$ with reconstructed $g_{\mathrm{SL}}$ verified.
   - Regime 4 (geometric obstruction $\prod \det = 2 \neq 1$): $\mathrm{GL}(\mathbb{Q}) = \text{True}$, $\mathrm{SL}(\mathbb{C}) = \mathrm{SL}(\mathbb{R}) = \mathrm{SL}(\mathbb{Q}) = \text{False}$.
   - Regime 5 (non-isomorphic perturbed tensor): $\mathrm{GL}(\mathbb{Q}) = \text{False}$.
2. **Vandermonde perturbation witness** for $(n, d) \in \{(3,4), (4,4), (5,4), (3,6), (4,6)\}$: confirms distinct anchor eigenvalues ($\min_{i \neq j} |\lambda_i - \lambda_j| > 1$) and $100\%$ support-graph connectivity ($n^2/n^2$ vertices) of $\widehat{C}(\varepsilon)$, confirming $\mathcal{G}_{n,d} \neq \emptyset$.
3. **Grunwald–Wang / Wang Hasse failure** for $n = 8$ over $\mathbb{Q}(\sqrt{7})$: confirms $16 \in \mathbb{F}_p^{\times 8}$ for all $45$ odd primes $p \le 200$, $16 = (\sqrt{2})^8 \in \mathbb{R}^{\times 8}$, and $(1 + i)^8 = 16 \in \mathbb{Q}_2(\sqrt{7})^{\times 8}$, while $16 \notin \mathbb{Q}(\sqrt{7})^{\times 8}$.
