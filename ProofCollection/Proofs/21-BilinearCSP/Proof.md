# Unconditional NP-Completeness of Every Nonzero Finite-Image Bilinear Map Over Every Finitely Generated Commutative Ring

## Proofs

---

## 1. Proof of Theorem 1

Let $h : D \to D$ be a retraction of $(D; \Gamma_1(B))$ onto its core $D' := h(D)$ (an endomorphism of $\Gamma_1(B)$ with $h^2 = h$). Since $h$ preserves the unary sort predicates $U_D, V_D$, it restricts to maps $h_U : \bar{U} \to \bar{U}' := h(\bar{U})$ and $h_V : \bar{V} \to \bar{V}' := h(\bar{V})$. Define
$$u_1 := h_U(u_0) \in \bar{U}', \qquad v_1 := h_V(v_0) \in \bar{V}', \qquad z_U := h_U(0) \in \bar{U}', \qquad z_V := h_V(0) \in \bar{V}'.$$
By bi-additivity, $B(0, 0) = B(u_0, 0) = B(0, v_0) = 0$, so $(0, 0), (u_0, 0), (0, v_0) \in R_0$ and $(u_0, v_0) \in R_{w_0}^{(1)}$. Since $h$ preserves $R_0$ and $R_{w_0}^{(1)}$, we obtain
$$B(u_1, v_1) = w_0 \ne 0, \qquad B(z_U, z_V) = B(u_1, z_V) = B(z_U, v_1) = 0. \tag{1}$$

Suppose for contradiction that the core $(D'; \Gamma_1(B)|_{D'})$ admits a $4$-ary Siggers polymorphism $s : D'^4 \to D'$ satisfying $s(a, r, e, a) = s(r, a, r, e)$ for all $a, r, e \in D'$. Because $s$ preserves $U_D$ and $V_D$, it restricts to operations $s_U : \bar{U}'^4 \to \bar{U}'$ and $s_V : \bar{V}'^4 \to \bar{V}'$, both obeying the Siggers identity.

**Step 1 ($B(x_1, y_1) = 0$).** Substituting $(a, r, e) = (z_U, z_U, u_1)$ into $s_U(a, r, e, a) = s_U(r, a, r, e)$ and $(a, r, e) = (z_V, z_V, v_1)$ into $s_V$ gives
$$x_1 := s_U(z_U, z_U, u_1, z_U) = s_U(z_U, z_U, z_U, u_1), \qquad y_1 := s_V(z_V, z_V, v_1, z_V) = s_V(z_V, z_V, z_V, v_1).$$
By (1), all four pairs $(z_U, z_V), (z_U, z_V), (z_U, v_1), (u_1, z_V)$ belong to $R_0|_{D'}$. Applying $(s_U, s_V)$ coordinatewise yields column $1 = (z_U, z_U, z_U, u_1) \mapsto x_1$ and column $2 = (z_V, z_V, v_1, z_V) \mapsto y_1$, so $(x_1, y_1) \in R_0|_{D'}$, i.e., $B(x_1, y_1) = 0$.

**Step 2 ($B(x_2, y_2) = 0$).** Substituting $(a, r, e) = (u_1, z_U, u_1)$ into $s_U$ gives
$$x_2 := s_U(u_1, z_U, u_1, u_1) = s_U(z_U, u_1, z_U, u_1).$$
Substituting $(a, r, e) = (z_V, v_1, z_V)$ and $(a, r, e) = (v_1, z_V, z_V)$ into $s_V$ gives
$$y_2 := s_V(z_V, v_1, z_V, z_V) = s_V(v_1, z_V, v_1, z_V) = s_V(v_1, z_V, z_V, v_1).$$
By (1), all four pairs $(z_U, v_1), (u_1, z_V), (z_U, v_1), (u_1, z_V)$ belong to $R_0|_{D'}$. Applying $(s_U, s_V)$ coordinatewise yields column $1 = (z_U, u_1, z_U, u_1) \mapsto x_2$ and column $2 = (v_1, z_V, v_1, z_V) \mapsto y_2$, so $(x_2, y_2) \in R_0|_{D'}$, i.e., $B(x_2, y_2) = 0$.

**Step 3 (The $4 \times 6$ contradiction matrix for $R_{w_0}^{(3)}|_{D'}$).** Consider the $4$ tuples in $(\bar{U}' \times \bar{V}')^3$:
$$\begin{array}{c|cc|cc|cc|c}
\text{Row} & u_1\text{-col} & v_1\text{-col} & u_2\text{-col} & v_2\text{-col} & u_3\text{-col} & v_3\text{-col} & \sum_{j=1}^3 B(u_j, v_j) \\ \hline
1 & z_U & z_V & z_U & z_V & u_1 & v_1 & 0 + 0 + w_0 = w_0 \\
2 & z_U & z_V & u_1 & v_1 & z_U & z_V & 0 + w_0 + 0 = w_0 \\
3 & u_1 & v_1 & z_U & z_V & u_1 & z_V & w_0 + 0 + 0 = w_0 \\
4 & z_U & z_V & u_1 & z_V & u_1 & v_1 & 0 + 0 + w_0 = w_0
\end{array}$$
By (1), every row belongs to $R_{w_0}^{(3)}|_{D'}$. Applying $(s_U, s_V)$ to each of the $6$ columns produces:
- Column $1$: $s_U(z_U, z_U, u_1, z_U) = x_1$,
- Column $2$: $s_V(z_V, z_V, v_1, z_V) = y_1$,
- Column $3$: $s_U(z_U, u_1, z_U, u_1) = x_2$,
- Column $4$: $s_V(z_V, v_1, z_V, z_V) = y_2$,
- Column $5$: $s_U(u_1, z_U, u_1, u_1) = x_2$,
- Column $6$: $s_V(v_1, z_V, z_V, v_1) = y_2$.

Since $s$ preserves $R_{w_0}^{(3)}|_{D'}$, we must have $(x_1, y_1, x_2, y_2, x_2, y_2) \in R_{w_0}^{(3)}$, giving
$$w_0 = B(x_1, y_1) + B(x_2, y_2) + B(x_2, y_2) = 0 + 0 + 0 = 0,$$
contradicting $w_0 \ne 0$. $\square$

---

## 2. Proof of Theorem 2

**Effective trichotomy & Regimes I and III.** By [01 Bilinear Decidability And Map Extension](../01-BilinearDecidabilityAndMapExtension/Proof.md) (strong Gröbner bases over $\mathbb{Z}$) and the associated-prime decidability dichotomy for bilinear systems over finitely generated commutative rings, it is effectively decidable whether $N_B = 0$ (Regime I), $0 < |N_B| < \infty$ (Regime II), or $|N_B| = \infty$ (Regime III). In Regime I ($B \equiv 0$), an instance $\sum_{i,j} r_{e,i,j} B(u_i, v_j) = w_e$ is satisfiable if and only if $w_e = 0$ for all $e$, which is decidable in linear time ($\mathbf{P}$). In Regime III ($|N_B| = \infty$), $\mathrm{BLIN}(B)$ is recursively enumerable (by enumerating finite tuples in the countable modules $U, V$) and undecidable via Hilbert's Tenth Problem reduction, hence $\mathbf{\Sigma^0_1}$-complete.

**Finiteness of the radical quotient in Regime II ($0 < |N_B| < \infty$).** Let $I := \operatorname{Ann}_R(N_B) = \{r \in R : r \cdot N_B = 0\}$. The natural ring map $R / I \hookrightarrow \operatorname{End}_{\mathbb{Z}}(N_B)$ is injective into the finite ring $\operatorname{End}_{\mathbb{Z}}(N_B)$, so $R / I$ is a finite ring. For every $r \in I$, $u \in U$, $v \in V$, we have $B(r u, v) = r B(u, v) = 0$ (as $B(u, v) \in N_B$), so $I U \subseteq \operatorname{rad}_L(B) := \{u \in U : B(u, V) = 0\}$. Since $U$ is finitely generated over $R$, the quotient $\bar{U} := U / \operatorname{rad}_L(B)$ is a quotient of the finite $(R / I)$-module $U / I U$, hence $\bar{U}$ is finite. Symmetrically, $\bar{V} := V / \operatorname{rad}_R(B)$ is finite, and $B$ descends to a nonzero bi-additive (in fact $(R/I)$-bilinear) map $\bar{B} : \bar{U} \times \bar{V} \to N_B$.

**Membership in $\mathbf{NP}$ (Regime II).** Given a $\mathrm{BLIN}(B)$ instance $\sum_{i,j} r_{e,i,j} B(u_i, v_j) = w_e$ ($e = 1, \dots, E$): if any $w_e \notin N_B$, reject (membership in the fixed finite submodule $N_B \subseteq W$ is decidable in polynomial time). Otherwise, since $B(u, v) = \bar{B}(\bar{u}, \bar{v})$ depends only on $(\bar{u}, \bar{v}) \in \bar{U} \times \bar{V}$ and $r_{e,i,j} \bar{B}(\bar{u}_i, \bar{v}_j)$ depends only on $r_{e,i,j} \bmod I \in R/I$, the instance is satisfiable over $U^m \times V^n$ if and only if it is satisfiable over the fixed finite quotient $\bar{U}^m \times \bar{V}^n$. Because $|\bar{U}|, |\bar{V}|, |N_B|, |R/I| = O(1)$ are fixed constants independent of the instance, a satisfying assignment in $\bar{U}^m \times \bar{V}^n$ has size $O(m + n)$ bits and can be verified in polynomial time. Thus $\mathrm{BLIN}(B) \in \mathbf{NP}$.

**Unconditional $\mathbf{NP}$-hardness (Regime II).** Fix $u_0 \in \bar{U}, v_0 \in \bar{V}$ with $w_0 := \bar{B}(u_0, v_0) \ne 0$, and form the finite relational structure $(D; \Gamma_1(\bar{B}))$ on $D = \bar{U} \sqcup \bar{V}$. By the Bulatov–Zhuk Finite-Domain CSP Dichotomy Theorem (Bulatov 2017; Zhuk 2017/2020) combined with Siggers' Theorem (Siggers 2010; Kearnes–Marković–McKenzie 2014), for any finite relational structure $(D; \Gamma)$ with finitely many relations, $\mathrm{CSP}(\Gamma)$ is in $\mathbf{P}$ if and only if the core of $(D; \Gamma)$ admits an *idempotent* $4$-ary Siggers polymorphism, and is $\mathbf{NP}$-complete otherwise. By Theorem 1, the core of $(D; \Gamma_1(\bar{B}))$ admits *no* $4$-ary Siggers polymorphism at all (idempotent or non-idempotent), so a fortiori it admits no idempotent $4$-ary Siggers polymorphism; therefore $\mathrm{CSP}(\Gamma_1(\bar{B}))$ is $\mathbf{NP}$-complete.

Finally, $\mathrm{CSP}(\Gamma_1(\bar{B}))$ reduces in linear time to $\mathrm{BLIN}(B)$: if any variable is constrained to lie in both $U_D$ and $V_D$ (either via unary sort predicates or by appearing in both a left and a right argument of $R_0, R_{w_0}^{(1)}, R_{w_0}^{(3)}$), output a fixed trivial unsatisfiable $\mathrm{BLIN}(B)$ instance (e.g., $0 \cdot B(u, v) = w_0$). Otherwise, drop unconstrained variables (since $D \ne \emptyset$), map each $U_D$-variable to an unknown $u_i \in U$ and each $V_D$-variable to an unknown $v_j \in V$, and translate each $R_0, R_{w_0}^{(1)}, R_{w_0}^{(3)}$ constraint into the corresponding $1$-term or $3$-term equation of $\mathrm{BLIN}(B)$ with coefficients $1 \in R$ and right-hand side $0$ or $w_0$. Surjectivity of $U \twoheadrightarrow \bar{U}$ and $V \twoheadrightarrow \bar{V}$ guarantees exact equivalence of satisfiability. Hence $\mathrm{BLIN}(B)$ is $\mathbf{NP}$-hard, and therefore $\mathbf{NP}$-complete. $\square$
