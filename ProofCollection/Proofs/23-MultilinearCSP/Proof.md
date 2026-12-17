# Universal r-Linear (r >= 2) Three-Regime Complexity Trichotomy and the Exact 2-Term Equation Threshold for Finite-Image Multilinear CSPs

## Proofs

---

## 1. Proof of Theorem 1

Let $h : D \to D'$ be a retraction of $(D; \Gamma_1^{(2)}(M))$ onto its core $D' = \bar{U}_1' \sqcup \dots \sqcup \bar{U}_r'$, restricting to $h_i : \bar{U}_i \to \bar{U}_i'$. For each $i \in \{1, \dots, r\}$, set $e_i := h_i(u_i^0) \in \bar{U}_i'$ and $z_i := h_i(0) \in \bar{U}_i'$. By multi-additivity, $M(\vec{x}) = 0$ whenever $x_j = 0$ for at least one $j$, so preservation of $R_{w_0}^{(1)}$ and $R_0$ under $h$ yields:
$$M(e_1, \dots, e_r) = w_0 \ne 0, \qquad M(x_1, \dots, x_r) = 0 \quad \text{whenever } x_i \in \{z_i, e_i\}\ \forall i \text{ and } \exists j,\; x_j = z_j. \tag{1}$$

Suppose for contradiction that the core $(D'; \Gamma_1^{(2)}(M)|_{D'})$ admits a $4$-ary Siggers polymorphism $s = (s_1, \dots, s_r)$ with $s_i : (\bar{U}_i')^4 \to \bar{U}_i'$ satisfying $s_i(a, b, c, a) = s_i(b, a, b, c)$ for all $a, b, c \in \bar{U}_i'$. For each $i \in \{1, \dots, r\}$, write $0$ for $z_i$ and $1$ for $e_i$ inside $\{0, 1\}^4$. By the Siggers identity (with no idempotence assumption):
- Setting $(a, b, c) = (1, 0, 0)$ gives $p_i := s_i(1, 0, 0, 1) = s_i(0, 1, 0, 0) \in \bar{U}_i'$.
- Setting $(a, b, c) = (1, 0, 1)$ gives $s_i(1, 0, 1, 1) = s_i(0, 1, 0, 1)$, and setting $(a, b, c) = (0, 1, 1)$ gives $s_i(0, 1, 1, 0) = s_i(1, 0, 1, 1)$; hence
  $$q_i := s_i(0, 1, 0, 1) = s_i(1, 0, 1, 1) = s_i(0, 1, 1, 0) \in \bar{U}_i'.$$

Set $\vec{p} := (p_1, \dots, p_r)$ and $\vec{q} := (q_1, \dots, q_r)$. For each binary pair $(u, v) \in \{0, 1\}^2$, denote by $\langle u, v \rangle \in \prod_{i=1}^r \{z_i, e_i\}$ the $r$-tuple whose first coordinate is $u$ and whose coordinates $2, \dots, r$ are all $v$.

**Step 1 ($R_0 \implies M(\vec{p}) = 0$).** Consider the $4$ tuples $\langle 1, 0 \rangle, \langle 0, 1 \rangle, \langle 0, 0 \rangle, \langle 1, 0 \rangle$. Each has at least one $0$, hence lies in $R_0|_{D'}$ by (1). Column $1$ is $(1, 0, 0, 1) \mapsto p_1$, and each column $j \in \{2, \dots, r\}$ is $(0, 1, 0, 0) \mapsto p_j$. Preservation of $R_0|_{D'}$ gives $M(\vec{p}) = 0$.

**Step 2 (First $R_{w_0}^{(2)} \implies M(\vec{q}) = w_0$).** Consider the $4$ pairs in $(\prod_i \{z_i, e_i\})^2$:
- Row $1$: $(\langle 0, 0 \rangle,\; \langle 1, 1 \rangle) \mapsto 0 + w_0 = w_0$,
- Row $2$: $(\langle 1, 1 \rangle,\; \langle 0, 0 \rangle) \mapsto w_0 + 0 = w_0$,
- Row $3$: $(\langle 0, 0 \rangle,\; \langle 1, 1 \rangle) \mapsto 0 + w_0 = w_0$,
- Row $4$: $(\langle 0, 0 \rangle,\; \langle 1, 1 \rangle) \mapsto 0 + w_0 = w_0$.

All four rows lie in $R_{w_0}^{(2)}|_{D'}$. In the first $r$-tuple, every column is $(0, 1, 0, 0) \mapsto p_i$ (giving $\vec{p}$); in the second $r$-tuple, every column is $(1, 0, 1, 1) \mapsto q_i$ (giving $\vec{q}$). Hence $M(\vec{p}) + M(\vec{q}) = w_0$, and since $M(\vec{p}) = 0$, we obtain $M(\vec{q}) = w_0$.

**Step 3 (Second $R_{w_0}^{(2)} \implies w_0 = 0$, contradiction).** Consider the $4$ pairs:
- Row $1$: $(\langle 0, 0 \rangle,\; \langle 1, 1 \rangle) \mapsto 0 + w_0 = w_0$,
- Row $2$: $(\langle 1, 1 \rangle,\; \langle 0, 0 \rangle) \mapsto w_0 + 0 = w_0$,
- Row $3$: $(\langle 0, 1 \rangle,\; \langle 1, 1 \rangle) \mapsto 0 + w_0 = w_0$,
- Row $4$: $(\langle 1, 0 \rangle,\; \langle 1, 1 \rangle) \mapsto 0 + w_0 = w_0$.

All four rows lie in $R_{w_0}^{(2)}|_{D'}$. In the first $r$-tuple, column $1$ is $(0, 1, 0, 1) \mapsto q_1$ and columns $2, \dots, r$ are $(0, 1, 1, 0) \mapsto q_j$ (giving $\vec{q}$); in the second $r$-tuple, every column is $(1, 0, 1, 1) \mapsto q_i$ (giving $\vec{q}$). Preservation of $R_{w_0}^{(2)}|_{D'}$ gives
$$w_0 = M(\vec{q}) + M(\vec{q}) = w_0 + w_0 \implies w_0 = 0$$
(by subtracting $w_0$ in $\bar{W}$, valid in every abelian group regardless of torsion), contradicting $w_0 \ne 0$.

Since the core admits no $4$-ary Siggers polymorphism at all, a fortiori it admits no *idempotent* $4$-ary Siggers polymorphism. By the Bulatov–Zhuk finite-domain CSP dichotomy theorem and Siggers' characterization, $\mathrm{CSP}(\Gamma_1^{(2)}(M))$ is $\mathbf{NP}$-complete. $\square$

---

## 2. Proof of Theorem 2

**(1) Linear-Time $1$-Term Bilinear Solvability Over $\mathbb{F}_q$.** Form the bipartite graph $G_{\ne 0}$ on $\{u_1, \dots, u_a\} \sqcup \{v_1, \dots, v_b\}$ whose edges are the equations $u_i v_j = c_{ij}$ with $c_{ij} \ne 0$. Because $\mathbb{F}_q$ is a field (no zero divisors), every vertex in a nontrivial connected component $C$ of $G_{\ne 0}$ must be nonzero in any satisfying assignment. Running BFS on each nontrivial component $C$ starting from a seed $u_{i_0} = 1 \in \mathbb{F}_q^\times$ uniquely propagates $v_j = c_{ij} u_i^{-1}$ and $u_{i'} = c_{i'j} v_j^{-1}$: any cycle or parallel-edge inconsistency renders the instance unsatisfiable; otherwise, all solutions on $C$ are nonzero scalar rescalings $(\lambda u_i, \lambda^{-1} v_j)$ ($\lambda \in \mathbb{F}_q^\times$), which preserve both nonzero equations and zero-ness of every vertex. Finally, check all zero equations $u_i v_j = 0$: if both $u_i$ and $v_j$ lie in nontrivial components of $G_{\ne 0}$, no solution exists (reject); otherwise, assigning $0$ to every isolated vertex of $G_{\ne 0}$ satisfies all zero equations. Total runtime is $O(a + b + m)$.

**(2) Exact $\mathbb{F}_2$ Phase Transition.** Over $\mathbb{F}_2$, binary AND coincides with multiplication, so $(x_1 \wedge x_2)(y_1 \wedge y_2) = (x_1 y_1) \wedge (x_2 y_2)$. Thus $(\wedge, \wedge)$ preserves $R_0$, $R_1^{(1)}$, and $R_0^{(2)}$ ($x_1 y_1 = z_1 w_1$ and $x_2 y_2 = z_2 w_2 \implies (x_1 \wedge x_2)(y_1 \wedge y_2) = (z_1 \wedge z_2)(w_1 \wedge w_2)$). By Schaefer's theorem (Horn-SAT), $\mathrm{CSP}(\Gamma_{\mathrm{hom}}^{(2)}(\mathbb{F}_2)) \in \mathbf{P}$. By Theorem 1, adding $R_1^{(2)}$ makes the CSP $\mathbf{NP}$-complete. $\square$

---

## 3. Proof of Theorem 3

**(1) Regime I ($N_M = 0$).** Every equation $\sum r M(\cdots) = w_e$ is satisfiable iff $w_e = 0$ for all $e$, decidable in linear time.

**(2) Regime II ($0 < |N_M| < \infty$).** Let $I := \operatorname{Ann}_R(N_M)$. The injection $R / I \hookrightarrow \operatorname{End}_{\mathbb{Z}}(N_M)$ proves that $\bar{R} := R / I$ is a finite ring. For each $i \in \{1, \dots, r\}$, the $i$-th radical $\ker_i(M) := \{u_i \in U_i : \forall u_j\,(j \ne i),\; M(u_1, \dots, u_r) = 0\}$ contains $I U_i$, so $\bar{U}_i := U_i / \ker_i(M)$ is a quotient of the finite $\bar{R}$-module $U_i / I U_i$, hence finite. Since $M$ factors through the fixed finite quotient $\bar{M} : \bar{U}_1 \times \dots \times \bar{U}_r \to N_M$ over the fixed finite ring $\bar{R}$, a satisfying assignment in $\prod_i \bar{U}_i^{a_i}$ has polynomial bit-length and is verifiable in polynomial time, proving $\mathrm{MLIN}(M) \in \mathbf{NP}$. Conversely, $\mathrm{CSP}(\Gamma_1^{(2)}(\bar{M}))$ reduces in linear time to parameter-free $2$-term $\mathrm{MLIN}(M)$ (mapping sort conflicts to a fixed trivial NO-instance and using surjectivity of $U_i \twoheadrightarrow \bar{U}_i$), so Theorem 1 proves $\mathbf{NP}$-completeness.

**(3) Regime III ($|N_M| = \infty$).** Choose finite $R$-generating sets $S_j \subset U_j$ for $3 \le j \le r$. Then
$$N_M = \sum_{(g_3, \dots, g_r) \in S_3 \times \dots \times S_r} R \cdot M(U_1, U_2, g_3, \dots, g_r)$$
is a finite sum of $R$-submodules of $W$. Since $|N_M| = \infty$, at least one summand $N_B := R \cdot B(U_1, U_2)$ for the bilinear slice $B(u_1, u_2) := M(u_1, u_2, g_3, \dots, g_r)$ must be infinite. By the bilinear associated-prime undecidability dichotomy, $\mathrm{BLIN}(B)$ is $\mathbf{\Sigma^0_1}$-complete, and fixing $(g_3, \dots, g_r)$ in slots $3, \dots, r$ reduces $\mathrm{BLIN}(B)$ to parameterized $\mathrm{MLIN}(M)$.

**(4) Effective Meta-Decidability.** Compute the finite generating set $\{M(g_1, \dots, g_r)\}$ of $N_M$ to test $N_M = 0$. If $N_M \ne 0$, compute $J = \operatorname{Ann}_R(N_M)$ and test finiteness of $R / J$ via strong Gröbner bases over $\mathbb{Z}$ ([01 Bilinear Decidability And Map Extension](../01-BilinearDecidabilityAndMapExtension/Proof.md)). $\square$
