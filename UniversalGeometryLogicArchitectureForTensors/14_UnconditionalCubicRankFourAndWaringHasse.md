# Unconditional $3 \times 3 \times 3$ Rank-$4$ / $\Sha[3]$ Hasse Theorems, Border-Rank Additivity on $E \cup L$, and Rational Waring Rank of Ternary Cubics

## Abstract

We establish three main results completing the unconditional arithmetic theory of low-rank $3 \times 3 \times 3$ tensors, $4 \times 4 \times 3$ reducible quartic tensors, and ternary cubic forms over $\mathbb{Q}$ and general fields:

1. **100% Unconditional, Self-Contained Proof of the Smooth $3 \times 3 \times 3$ Rank-$4$ Converse (§1).**
   We give a direct, completely self-contained proof over **any** field $F$ that if a $3 \times 3 \times 3$ tensor $T \in F^3 \otimes F^3 \otimes F^3$ has smooth determinantal cubic $C_T$ with $O \in C_T(F)$ (identifying $(C_T, O) = E$ with hyperplane class $H \sim 2O + h$), cokernel $2$-torsion class $L_T = [Q - O] \in \mathrm{Pic}^0(E)[2](F) \setminus \{0\}$, and either $|E(F)| \ge 8$ or ($E(F) \cong \mathbb{Z}/6\mathbb{Z}$ with $\bar{h} = 0 \in E(F)/\langle Q \rangle$), then $\mathrm{rank}_F(T) = 4$. The proof combines a $5$-line abelian-group sum lemma, an explicit complete-quadrilateral rank-$4$ symmetric matrix $M' = \sum_{i=1}^4 \lambda_i c_i u_i u_i^{\mathsf{T}}$, a direct stalkwise computation showing $\operatorname{coker}(M')(-1) \cong_F \mathcal{O}_C(p_{23} - p_{14}) \cong_F L_T$, and minimal-free-resolution uniqueness over $F$. This **completely eliminates** the caveat `modulo Ishitsuka Thm 5.2` from every theorem across the $3 \times 3 \times 3$ rank-$4$, border-rank-$4$, Hasse-failure ($T_{\Sha}$), and many-one equivalence ($\mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$) program.

2. **Border-Rank Additivity $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ on the Reducible Quartic Stratum $E \cup L$ (§2).**
   For a concise $3 \times 3 \times 3$ tensor $S$ with smooth determinantal cubic $C_S$ and a nonzero linear form $\ell \in (K^3)^* \setminus \{0\}$, the $4 \times 4 \times 3$ tensor $S \oplus \langle \ell \rangle$ (with shared third mode) satisfies:
   - **Exact algebraic border-rank additivity over $\overline{K}$:** $B_{\overline{K}}(S \oplus \langle \ell \rangle) = B_{\overline{K}}(S) + 1$ unconditionally (proved via Strassen's commutator-rank equation $\mathrm{rank}([A_0^{-1} A_1, A_0^{-1} A_2]) \le 2$ on $\sigma_5 \subset \overline{K}^4 \otimes \overline{K}^4 \otimes \overline{K}^3$ when $B_{\overline{K}}(S) = 5$, and complete reducibility of $\det$ on $\sigma_4$ when $B_{\overline{K}}(S) = 4$).
   - **Exact rational border-rank additivity whenever $C_S(K) \neq \emptyset$ or $S \notin \sigma_4$:** $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ unconditionally.
   - **Structural Obstruction on the Remaining Case ($S \in \sigma_4^{\mathrm{sm}}(K)$ with $C_S(K) = \emptyset$, where $B_K(S) = 5$ and $B_K(S \oplus \langle \ell \rangle) \in \{5, 6\}$):** Any putative border-rank-$5$ approximation $T(\varepsilon) = \sum_{i=1}^5 a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) \to S \oplus \langle \ell \rangle$ over $K((\varepsilon))$ must satisfy $a_{i, 4}(0) = b_{i, 4}(0) = 0$ for all $i$, generic non-degeneracy over $K((\varepsilon))$, **total line collapse** $L_i(0) = L = \{\ell = 0\}$ for all $i = 1, \dots, 5$, and cannot have pairwise distinct first-order separation directions $g_1(0), \dots, g_5(0)$ (ruling out generic-separation degenerations via a $6 \times 5$ quadratic Veronese obstruction). Full impossibility across clustered-line degenerations remains open.

3. **Unconditional Rational Waring Rank, Waring Border Rank, and an Explicit $7$-Term Integer Waring-Border-Rank Hasse Failure for Ternary Cubics (§3).**
   - For any ternary cubic $f \in F[x, y, z]_3$ ($\mathrm{char}\,F \neq 2, 3$) with **irreducible** Hessian cubic $H_f = V(\det \mathrm{Hess}(f))$ and associated totally symmetric tensor $T_f = \frac{1}{6} \mathrm{Hess}(f) \in \mathrm{Sym}^3(F^3)$, we prove via an elementary $6$-line exterior-algebra argument that $\mathrm{rank}_F(T_f) = 4 \iff \mathrm{wrank}_F(f) = 4$.
   - Combined with §1, this yields **unconditional** exact criteria over any infinite field $K$ ($\mathrm{char}\,K \neq 2, 3$) for smooth-Hessian ternary cubics:
     $$\underline{\mathrm{wrank}}_K(f) = 4 \iff H_f(K) \neq \emptyset, \qquad \mathrm{wrank}_K(f) = 4 \iff H_f(K) \neq \emptyset \text{ and } \bigl(|E(K)| \ge 8 \text{ or } (E(K) \cong \mathbb{Z}/6\mathbb{Z},\; \bar{h} = 0)\bigr),$$
     together with the universal bound $\underline{\mathrm{wrank}}_K(f) \le \mathrm{wrank}_K(f) \le 5$ (proved via the explicit cube subtraction $g(x) = f(x) - f(w)^{-2}(\frac{1}{3} \nabla f(w) \cdot x)^3$).
   - Computing the Hesse syzygy $Q_{F_1}(t) = (422t - 1)(518t - 1)(940t + 1)$ for the $\Sha(\mathtt{681b3}/\mathbb{Q})[3]$ torsor $C = V(F_1)$ yields the **explicit $7$-term single-digit integer ternary cubic**
     $$f_{\Sha}(x, y, z) = 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 \in \mathbb{Z}[x, y, z]_3,$$
     with $\det \mathrm{Hess}(f_{\Sha}) = 648\, F_1(x, y, z)$, providing an **unconditional** Waring-border-rank Hasse failure (and a totally symmetric $3 \times 3 \times 3$ border-rank Hasse failure):
     $$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(f_{\Sha}) = 4 \quad \forall\, v \le \infty, \qquad \text{yet} \qquad \underline{\mathrm{wrank}}_{\mathbb{Q}}(f_{\Sha}) = \mathrm{wrank}_{\mathbb{Q}}(f_{\Sha}) = 5.$$
   - Using the $\mathrm{SL}_3$-covariant Hesse syzygy $Q_F(u, v) = 0$ (whose roots are in Galois-equivariant bijection with $E[2] \setminus \{O\}$), we prove **unconditionally** that deciding $\underline{\mathrm{wrank}}_{\mathbb{Q}}(f) \le 4$ for smooth-Hessian ternary cubics is many-one equivalent to $\mathbf{SHA3\_SOL}_{2\text{-tors}}$ and $\mathbf{BORDER4}_{3 \times 3 \times 3}$.

---

## Summary of Results

| # | Result | Status | Section |
|---|---|---|---|
| Lem 1.1 | Abelian-group three-distinct-sum criterion: $\exists$ distinct $\bar{u}, \bar{v}, \bar{w} \in A$ with $\bar{u} + \bar{v} + \bar{w} = \bar{h} \iff |A| \ge 4$ or ($|A| = 3$ and $\bar{h} = 0$) | **PROVED** | §1.1 |
| Lem 1.2 | Complete-quadrilateral basis lemma: $g_i = \prod_{j \neq i} c_j$ form a basis of $H^0(\mathbb{P}^2_F, \mathcal{I}_Z(3))$ over any field $F$ | **PROVED** | §1.2 |
| Lem 1.3 | Exact cokernel of $M' = \sum_{i=1}^4 \lambda_i c_i u_i u_i^{\mathsf{T}}$: $\operatorname{coker}(M') \cong_F \mathcal{O}_C(p_{23} + p_{24} + p_{34})$ and $L' \cong_F \mathcal{O}_C(p_{23} - p_{14})$ | **PROVED** | §1.3 |
| Lem 1.4 | Uniqueness of minimal free resolution of $\operatorname{coker}(M)$ up to $\mathrm{GL}_3(F)^2$ over any field $F$ | **PROVED** | §1.4 |
| Thm 1.5 | Direct, self-contained proof of the smooth $3 \times 3 \times 3$ rank-$4$ converse over any field $F$ | **PROVED** | §1.5 |
| Cor 1.6 | Complete removal of `modulo Ishitsuka Thm 5.2` from all smooth rank-$4$, border-rank-$4$, $T_{\Sha}$, universal stratification, and $\mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$ theorems | **PROVED** | §1.6 |
| Thm 2.1 | Exact algebraic border-rank additivity $B_{\overline{K}}(S \oplus \langle \ell \rangle) = B_{\overline{K}}(S) + 1$ over $\overline{K}$ for smooth (and non-completely-reducible) $3 \times 3 \times 3$ tensors $S$ | **PROVED** | §2.1 |
| Cor 2.2 | Exact rational border-rank additivity $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ whenever $C_S(K) \neq \emptyset$ or $S \notin \sigma_4$ | **PROVED** | §2.2 |
| Thm 2.3 | Structural obstructions to $B_K(S \oplus \langle \ell \rangle) = 5$ when $S \in \sigma_4^{\mathrm{sm}}(K)$ and $C_S(K) = \emptyset$: boundary collapse $a_{i,4}(0) = b_{i,4}(0) = 0$, total line collapse $L_i(0) = L$, and Veronese obstruction to distinct first-order separation | **PROVED** (clustered-line degenerations **OPEN**) | §2.3 |
| Thm 3.1 | Exact equivalence $\mathrm{rank}_F(T_f) = 4 \iff \mathrm{wrank}_F(f) = 4$ for every ternary cubic $f$ with irreducible Hessian cubic $H_f$ | **PROVED** | §3.1 |
| Thm 3.2 | Unconditional exact criteria for $\underline{\mathrm{wrank}}_K(f) = 4$ and $\mathrm{wrank}_K(f) = 4$, plus universal bound $\mathrm{wrank}_K(f) \le 5$, for smooth-Hessian ternary cubics | **PROVED** | §3.2 |
| Thm 3.3 | Explicit $7$-term integer ternary cubic $f_{\Sha}$ violating the Hasse principle for Waring border rank: $\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(f_{\Sha}) = 4$ ($\forall\, v \le \infty$) and $\underline{\mathrm{wrank}}_{\mathbb{Q}}(f_{\Sha}) = \mathrm{wrank}_{\mathbb{Q}}(f_{\Sha}) = 5$ | **PROVED** | §3.3 |
| Cor 3.4 | Unconditional many-one equivalence $\mathbf{WARING\_BORDER4}_{\mathrm{sm}} \equiv_m \mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$ via the Hesse syzygy $Q_F(u, v) = 0$ | **PROVED** | §3.4 |

---

## 1. Unconditional, Self-Contained Proof of the Smooth $3 \times 3 \times 3$ Rank-$4$ Converse

Throughout §1, $F$ is an **arbitrary** field (no restriction on $\mathrm{char}\,F$ is needed for Theorem 1.5 itself; $\mathrm{char}\,F \neq 2, 3$ is only invoked in Corollary 1.6 when matching $2L_T = 0$ with Strassen's Koszul equation $\det(\Phi_T) = 0$).

### 1.1 The Abelian-Group Three-Distinct-Sum Lemma

**Lemma 1.1 (Three-Distinct-Sum Criterion).** **[PROVED]**
*Let $A$ be any abelian group (finite or infinite) and let $\bar{h} \in A$. There exist three pairwise distinct elements $\bar{u}, \bar{v}, \bar{w} \in A$ such that $\bar{u} + \bar{v} + \bar{w} = \bar{h}$ if and only if*
$$|A| \ge 4 \qquad \text{or} \qquad \bigl(|A| = 3 \;\text{ and }\; \bar{h} = 0\bigr).$$

*Proof.*
- If $|A| \le 2$, $A$ has no $3$-element subset.
- If $|A| = 3$, then $A \cong \mathbb{Z}/3\mathbb{Z}$, whose unique $3$-element subset $\{0, 1, 2\}$ sums to $0$; hence a solution exists iff $\bar{h} = 0$.
- If $|A| = 4$, let $\Sigma := \sum_{g \in A} g \in A$. The sums of the four $3$-element subsets of $A$ are $\Sigma - a$ ($a \in A$), which range over all four elements of $A$; taking $a = \Sigma - \bar{h}$ gives a solution for every $\bar{h} \in A$.
- If $|A| \ge 5$, consider two cases for the doubling subgroup $2A \le A$:
  1. *$2A \neq A$:* Pick $x \in A$ such that $\bar{h} - x \notin 2A$. Then the equation $2y = \bar{h} - x$ has **no** solution $y \in A$. Since $|A| \ge 5 > 2$, pick any $y \in A \setminus \{x, \bar{h} - 2x\}$, and set $z := \bar{h} - x - y$. Then $x \neq y$, $z \neq x$ (as $y \neq \bar{h} - 2x$), $z \neq y$ (as $2y \neq \bar{h} - x$), and $x + y + z = \bar{h}$.
  2. *$2A = A$:* Since $A / A[2] \cong 2A = A$, either $A$ is finite of odd order $|A| \ge 5$ (whence $|A[2]| = 1$, so for any $x \in A$ the equation $2y = \bar{h} - x$ has a unique solution $y_0$, leaving $|A| - 3 \ge 2$ valid choices of $y \in A \setminus \{x, \bar{h} - 2x, y_0\}$), or $A$ is infinite (whence every coset of $A[2]$ has infinite index, hence infinite complement, in $A$, so for any $x \in A$ we may pick $y \in A \setminus (\{x, \bar{h} - 2x\} \cup \{y' : 2y' = \bar{h} - x\})$). Setting $z := \bar{h} - x - y$ gives three pairwise distinct elements summing to $\bar{h}$. $\square$

### 1.2 Complete-Quadrilateral Basis Lemma

**Lemma 1.2 (Cubics Through the Six Vertices of a Complete Quadrilateral).** **[PROVED]**
*Let $F$ be any field, let $\ell_i = \{c_i(x, y, z) = 0\} \subset \mathbb{P}^2_F$ ($i = 1, 2, 3, 4$) be four $F$-lines in general linear position (no three concurrent), and let $Z := \{p_{ij} = \ell_i \cap \ell_j : 1 \le i < j \le 4\} \subset \mathbb{P}^2(F)$ be their six pairwise intersection vertices. Then the four cubic forms*
$$g_i(x, y, z) := \prod_{j \neq i} c_j(x, y, z) \qquad (i = 1, 2, 3, 4)$$
*form an $F$-basis of $H^0(\mathbb{P}^2_F, \mathcal{I}_Z(3))$. In particular, if $C = V(F_C) \subset \mathbb{P}^2_F$ is an irreducible plane cubic containing $Z$, then there exist unique scalars $\nu_1, \nu_2, \nu_3, \nu_4 \in F^\times$ such that*
$$F_C(x, y, z) = \sum_{i=1}^4 \nu_i \prod_{j \neq i} c_j(x, y, z).$$

*Proof.*
1. *Linear independence of $g_1, g_2, g_3, g_4$:* Suppose $\sum_{i=1}^4 \alpha_i g_i = 0$ in $F[x, y, z]_3$. Since $c_1 \mid g_2, g_3, g_4$, we obtain $c_1 \mid \alpha_1 c_2 c_3 c_4$. Because $\ell_1$ is distinct from $\ell_2, \ell_3, \ell_4$, the prime element $c_1$ does not divide $c_2 c_3 c_4$, forcing $\alpha_1 = 0$. By symmetry, $\alpha_2 = \alpha_3 = \alpha_4 = 0$.
2. *Dimension of $H^0(\mathbb{P}^2_F, \mathcal{I}_Z(3))$:* Clearly $g_1, g_2, g_3, g_4 \in H^0(\mathbb{P}^2_F, \mathcal{I}_Z(3))$. For each pair $\{i, j\} \subset \{1, 2, 3, 4\}$ with complement $\{k, l\}$, the cubic form $c_k^2 c_l \in F[x, y, z]_3$ vanishes at all five points of $Z \setminus \{p_{ij}\}$ (since every $\{a, b\} \neq \{i, j\}$ meets $\{k, l\}$) and satisfies $(c_k^2 c_l)(p_{ij}) \neq 0$ (since no three of $\ell_1, \dots, \ell_4$ are concurrent). Hence the evaluation map $F[x, y, z]_3 \to F^6$ at $Z$ is surjective, so $\dim_F H^0(\mathbb{P}^2_F, \mathcal{I}_Z(3)) = \binom{5}{2} - 6 = 4$.
3. *Expansion of $F_C$:* Thus $\{g_1, g_2, g_3, g_4\}$ is an $F$-basis of $H^0(\mathbb{P}^2_F, \mathcal{I}_Z(3))$. Since $F_C$ vanishes on $Z$, $F_C = \sum_{i=1}^4 \nu_i g_i$ for unique $\nu_i \in F$. If any $\nu_i = 0$, then $c_i \mid F_C$, contradicting the irreducibility of $C$. Hence $\nu_i \in F^\times$ for all $i = 1, 2, 3, 4$. $\square$

### 1.3 Exact Cokernel of the Complete-Quadrilateral Rank-$4$ Matrix

**Lemma 1.3 (Cokernel Line Bundle of the Complete-Quadrilateral Matrix).** **[PROVED]**
*In the setting of Lemma 1.2, assume $C = V(F_C)$ is smooth over $F$, set $\lambda_i := \nu_i^{-1} \in F^\times$ ($i = 1, 2, 3, 4$), and let $u_1 = e_1, u_2 = e_2, u_3 = e_3, u_4 = (1, 1, 1)^{\mathsf{T}} \in F^3$. Define the symmetric rank-$\le 4$ linear matrix*
$$M'(x, y, z) := \sum_{i=1}^4 \lambda_i c_i(x, y, z)\, u_i u_i^{\mathsf{T}} = \begin{pmatrix} \lambda_1 c_1 + \lambda_4 c_4 & \lambda_4 c_4 & \lambda_4 c_4 \\ \lambda_4 c_4 & \lambda_2 c_2 + \lambda_4 c_4 & \lambda_4 c_4 \\ \lambda_4 c_4 & \lambda_4 c_4 & \lambda_3 c_3 + \lambda_4 c_4 \end{pmatrix}.$$
*Then:*
1. $\det M'(x, y, z) = (\lambda_1 \lambda_2 \lambda_3 \lambda_4)\, F_C(x, y, z)$, *so $V(\det M') = C$.*
2. *The cokernel sheaf $\operatorname{coker}(M') \cong i_*(\mathcal{L}')$ is pushed forward from an invertible sheaf $\mathcal{L}'$ on $C$ satisfying*
   $$\mathcal{L}' \cong_F \mathcal{O}_C(p_{23} + p_{24} + p_{34}), \qquad \text{and hence} \qquad L' := \mathcal{L}'(-1) \cong_F \mathcal{O}_C(p_{23} - p_{14}).$$

*Proof.*
*(1)* By Cauchy–Binet (or direct cofactor expansion along row $1$, writing $A_{11} = \lambda_2 \lambda_3 c_2 c_3 + \lambda_2 \lambda_4 c_2 c_4 + \lambda_3 \lambda_4 c_3 c_4$ for the $(1, 1)$-minor):
$$\det M' = \lambda_1 c_1 A_{11} + \lambda_2 \lambda_3 \lambda_4 c_2 c_3 c_4 = (\lambda_1 \lambda_2 \lambda_3 \lambda_4) \sum_{i=1}^4 \nu_i \prod_{j \neq i} c_j = (\lambda_1 \lambda_2 \lambda_3 \lambda_4)\, F_C.$$

*(2)* Since $C$ is smooth, $\mathrm{rank}\,M'(p) = 2$ for every $p \in C(\overline{F})$ (a rank-$\le 1$ point would kill all $2 \times 2$ minors and hence $\nabla \det M'(p) = 0$). Therefore $\mathcal{L}' := \operatorname{coker}(M')|_C$ is a line bundle on $C$, fitting into the exact sequence on $\mathbb{P}^2_F$
$$0 \longrightarrow \mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 3} \xrightarrow{\;M'\;} \mathcal{O}_{\mathbb{P}^2}^{\oplus 3} \xrightarrow{\;\pi'\;} i_*(\mathcal{L}') \longrightarrow 0.$$
Computing Hilbert polynomials gives $\chi(C, \mathcal{L}') = \chi(\mathbb{P}^2, \mathcal{O}^{\oplus 3}) - \chi(\mathbb{P}^2, \mathcal{O}(-1)^{\oplus 3}) = 3 - 0 = 3$; by Riemann–Roch on the genus-$1$ curve $C$, $\deg(\mathcal{L}') = \chi(C, \mathcal{L}') = 3$.

Let $s_1 := \pi'(e_1) \in H^0(C, \mathcal{L}')$ be the global section induced by the first standard basis vector $e_1 \in H^0(\mathbb{P}^2_F, \mathcal{O}_{\mathbb{P}^2}^{\oplus 3})$. For any $p \in C(\overline{F})$, $s_1(p) = 0$ in the $1$-dimensional fibre $\mathcal{L}'|_p = \overline{F}^3 / \operatorname{im}(M'(p))$ if and only if $e_1 \in \operatorname{im}(M'(p))$.
- *Non-vanishing of $s_1$:* At $p_{12} = \{c_1 = c_2 = 0\}$, the $(1, 1)$-minor is $A_{11}(p_{12}) = \lambda_3 \lambda_4 c_3(p_{12}) c_4(p_{12}) \neq 0$, so columns $2$ and $3$ of $M'(p_{12})$ project to a basis of coordinates $(2, 3)$, whence $e_1 \notin \operatorname{im}(M'(p_{12}))$ and $s_1(p_{12}) \neq 0$. Thus $s_1 \not\equiv 0$.
- *Zeros of $s_1$ at $p_{23}, p_{24}, p_{34}$:*
  - At $p_{24} = \{c_2 = c_4 = 0\}$, $M'(p_{24}) = \mathrm{diag}(\lambda_1 c_1, 0, \lambda_3 c_3)$ with $\lambda_1 c_1(p_{24}) \neq 0$, so $e_1 \in \operatorname{im}(M'(p_{24}))$, hence $s_1(p_{24}) = 0$.
  - At $p_{34} = \{c_3 = c_4 = 0\}$, $M'(p_{34}) = \mathrm{diag}(\lambda_1 c_1, \lambda_2 c_2, 0)$ with $\lambda_1 c_1(p_{34}) \neq 0$, so $e_1 \in \operatorname{im}(M'(p_{34}))$, hence $s_1(p_{34}) = 0$.
  - At $p_{23} = \{c_2 = c_3 = 0\}$, subtracting column $2$ of $M'$ from column $1$ gives the column-space identity
    $$C_1 - C_2 = (\lambda_1 c_1) e_1 - (\lambda_2 c_2) e_2 \in \operatorname{im}(M').$$
    Evaluating at $p_{23}$ gives $(\lambda_1 c_1(p_{23})) e_1 \in \operatorname{im}(M'(p_{23}))$ with $\lambda_1 c_1(p_{23}) \neq 0$, hence $s_1(p_{23}) = 0$.

Since $s_1 \in H^0(C, \mathcal{L}')$ is a nonzero global section of a degree-$3$ line bundle on $C$ vanishing at the three **distinct** $F$-rational points $p_{23}, p_{24}, p_{34} \in C(F)$, its zero divisor is necessarily
$$\operatorname{div}_C(s_1) = p_{23} + p_{24} + p_{34},$$
establishing the $F$-isomorphism $\mathcal{L}' \cong_F \mathcal{O}_C(p_{23} + p_{24} + p_{34})$. Finally, the $F$-line $\ell_4 = \{c_4 = 0\}$ meets $C$ in the three distinct $F$-points $p_{14}, p_{24}, p_{34}$, so $\mathcal{O}_C(1) \cong_F \mathcal{O}_C(p_{14} + p_{24} + p_{34})$. Tensoring $\mathcal{L}'$ by $\mathcal{O}_C(-1)$ yields
$$L' := \mathcal{L}'(-1) \cong_F \mathcal{O}_C\bigl((p_{23} + p_{24} + p_{34}) - (p_{14} + p_{24} + p_{34})\bigr) = \mathcal{O}_C(p_{23} - p_{14}). \quad \square$$

### 1.4 Uniqueness of the Minimal Free Resolution over Any Field $F$

**Lemma 1.4 (Minimal Free Resolution Uniqueness).** **[PROVED]**
*Let $F$ be any field, and let $M_1, M_2 \in M_3(F[x, y, z]_1)$ be two $3 \times 3$ matrices of linear forms with the same smooth determinantal cubic $C = V(\det M_1) = V(\det M_2) \subset \mathbb{P}^2_F$. If $\operatorname{coker}(M_1) \cong_F \operatorname{coker}(M_2)$ as coherent $\mathcal{O}_{\mathbb{P}^2_F}$-modules, then there exist $g_1, g_2 \in \mathrm{GL}_3(F)$ such that*
$$M_1(x, y, z) = g_1\, M_2(x, y, z)\, g_2.$$

*Proof.* Set $\mathcal{F}_k := \operatorname{coker}(M_k)$ ($k = 1, 2$), fitting into the short exact sequences on $\mathbb{P}^2_F$:
$$0 \longrightarrow \mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 3} \xrightarrow{\;M_k\;} \mathcal{O}_{\mathbb{P}^2}^{\oplus 3} \xrightarrow{\;\pi_k\;} \mathcal{F}_k \longrightarrow 0 \qquad (k = 1, 2).$$
Let $\varphi : \mathcal{F}_2 \xrightarrow{\sim} \mathcal{F}_1$ be an $\mathcal{O}_{\mathbb{P}^2_F}$-module isomorphism over $F$. Since $H^0(\mathbb{P}^2_F, \mathcal{O}_{\mathbb{P}^2}(-1)) = H^1(\mathbb{P}^2_F, \mathcal{O}_{\mathbb{P}^2}(-1)) = 0$ over every field $F$, taking global sections yields $F$-linear isomorphisms
$$F^3 = H^0(\mathbb{P}^2_F, \mathcal{O}_{\mathbb{P}^2}^{\oplus 3}) \xrightarrow[\;\sim\;]{H^0(\pi_k)} H^0(\mathbb{P}^2_F, \mathcal{F}_k) \qquad (k = 1, 2).$$
Define $g_1 := H^0(\pi_1)^{-1} \circ H^0(\varphi) \circ H^0(\pi_2) \in \mathrm{GL}_3(F) = \mathrm{Aut}_{\mathcal{O}_{\mathbb{P}^2}}(\mathcal{O}_{\mathbb{P}^2}^{\oplus 3})$. Because $\mathcal{O}_{\mathbb{P}^2}^{\oplus 3}$ is generated by its global sections, the equality $H^0(\pi_1 \circ g_1) = H^0(\varphi \circ \pi_2)$ implies $\pi_1 \circ g_1 = \varphi \circ \pi_2$ as sheaf morphisms. Restricting $g_1$ to kernels induces an isomorphism $g_2^{-1} \in \mathrm{Aut}_{\mathcal{O}_{\mathbb{P}^2}}(\mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 3}) = \mathrm{GL}_3(F)$ satisfying $g_1 \circ M_2 = M_1 \circ g_2^{-1}$, i.e., $M_1 = g_1 M_2 g_2$. $\square$

### 1.5 Direct Proof of the Smooth $3 \times 3 \times 3$ Rank-$4$ Converse

**Theorem 1.5 (Unconditional Smooth $3 \times 3 \times 3$ Rank-$4$ Converse).** **[PROVED]**
*Let $F$ be **any** field, and let $T \in F^3 \otimes F^3 \otimes F^3$ be a $3 \times 3 \times 3$ tensor with linear matrix $M_T(x, y, z)$ such that:*
1. *$C := V(\det M_T) \subset \mathbb{P}^2_F$ is a smooth plane cubic with an $F$-rational point $O \in C(F)$, identifying $(C, O)$ with an elliptic curve $E/F$ whose hyperplane class satisfies $\mathcal{O}_C(1) \cong_F \mathcal{O}_E(2O + h)$ for a unique $h \in E(F)$;*
2. *the cokernel bundle $\mathcal{F} = \operatorname{coker}(M_T) = i_*(L_T(1))$ satisfies $L_T \in \mathrm{Pic}^0(E)[2](F) \setminus \{0\}$, so $L_T \cong_F \mathcal{O}_E(Q - O)$ for a unique $Q \in E[2](F) \setminus \{O\}$;*
3. *either $|E(F)| \ge 8$, or $E(F) \cong \mathbb{Z}/6\mathbb{Z}$ with $\bar{h} = 0$ in $E(F)/\langle Q \rangle$.*

*Then $\mathrm{rank}_F(T) = 4$.*

*Proof.* Set $G := E(F)$ and $A := G / \langle Q \rangle$, with canonical projection $P \mapsto \bar{P}$. Since $Q \in G$ has order $2$, $|G| = 2|A|$; thus hypothesis (3) is equivalent to $|A| \ge 4$ or ($|A| = 3$ and $\bar{h} = 0$). By Lemma 1.1, there exist three pairwise distinct elements $\bar{u}, \bar{v}, \bar{w} \in A$ such that $\bar{u} + \bar{v} + \bar{w} = \bar{h}$.

Lift $\bar{u}, \bar{v}$ to arbitrary representatives $u, v \in G$, and define $w := h -_E u -_E v \in G$. Then $\bar{w} = \bar{h} - \bar{u} - \bar{v}$ is the third element, and $u +_E v +_E w = h$ in $G$. Define six points of $E(F)$:
$$p_{12} := u, \quad p_{13} := v, \quad p_{14} := w, \qquad p_{34} := u +_E Q, \quad p_{24} := v +_E Q, \quad p_{23} := w +_E Q.$$
Because $\bar{u}, \bar{v}, \bar{w}$ are pairwise distinct in $G/\langle Q \rangle$ and $Q \neq O$, the three cosets $\{u, u+_E Q\}$, $\{v, v+_E Q\}$, $\{w, w+_E Q\}$ are pairwise disjoint of size $2$, so the six points $p_{ij}$ ($1 \le i < j \le 4$) are **all pairwise distinct** in $C(F)$.

Consider the four effective degree-$3$ divisors on $C$:
$$D_1 = p_{12} + p_{13} + p_{14}, \quad D_2 = p_{12} + p_{23} + p_{24}, \quad D_3 = p_{13} + p_{23} + p_{34}, \quad D_4 = p_{14} + p_{24} + p_{34}.$$
Since $2Q = O$ in $E(F)$, the group-law sum of each triple in $(E, +_E, O)$ is identically $u +_E v +_E w = h$. Hence each $D_i$ lies in the complete linear system $|\mathcal{O}_C(1)|$ over $F$. Because $H^0(\mathbb{P}^2_F, \mathcal{O}_{\mathbb{P}^2}(1)) \xrightarrow{\sim} H^0(C, \mathcal{O}_C(1))$, there exist unique $F$-lines $\ell_i = \{c_i = 0\} \subset \mathbb{P}^2_F$ ($i = 1, 2, 3, 4$) with $\ell_i \cap C = D_i$. For each $1 \le i < j \le 4$, $\ell_i \cap \ell_j \cap C = D_i \cap D_j = \{p_{ij}\}$, so $\ell_i \neq \ell_j$ and $\ell_i \cap \ell_j = \{p_{ij}\}$. Moreover, no three lines $\ell_i, \ell_j, \ell_k$ can concur (else $p_{ij} = \ell_i \cap \ell_j = \ell_i \cap \ell_k = p_{ik}$, contradicting distinctness). Thus $\ell_1, \ell_2, \ell_3, \ell_4$ form an $F$-rational complete quadrilateral in general position inscribed in $C$.

Applying Lemmas 1.2 and 1.3 constructs the explicit rank-$\le 4$ matrix $M'(x, y, z) = \sum_{i=1}^4 \lambda_i c_i u_i u_i^{\mathsf{T}}$ over $F$ with $V(\det M') = C$ and cokernel bundle $\mathcal{L}' = L'(1)$ satisfying
$$L' \cong_F \mathcal{O}_C(p_{23} - p_{14}).$$
Since $p_{23} = p_{14} +_E Q$ in $E(F)$, we have $p_{23} +_E O = p_{14} +_E Q$ in $E(F)$; letting $R := h -_E p_{23} \in E(F)$, the $F$-line through $p_{23}, O, R$ and the $F$-line through $p_{14}, Q, R$ have ratio $f \in F(C)^\times$ with $\operatorname{div}_C(f) = (p_{23} + O + R) - (p_{14} + Q + R) = p_{23} - p_{14} - Q + O$, giving an explicit $F$-isomorphism
$$L' \cong_F \mathcal{O}_C(p_{23} - p_{14}) \cong_F \mathcal{O}_C(Q - O) \cong_F L_T.$$
Hence $\operatorname{coker}(M') \cong_F i_*(L_T(1)) \cong_F \operatorname{coker}(M_T)$ as $\mathcal{O}_{\mathbb{P}^2_F}$-modules. By Lemma 1.4, $M_T = g_1 M' g_2$ for some $g_1, g_2 \in \mathrm{GL}_3(F)$, whence
$$\mathrm{rank}_F(T) = \mathrm{rank}_F(M_T) = \mathrm{rank}_F(M') \le 4.$$
Since $C$ is smooth (irreducible of degree $3$), $\mathrm{rank}_F(T) \ge 4$, so $\mathrm{rank}_F(T) = 4$. $\square$

### 1.6 Complete Removal of `modulo Ishitsuka Thm 5.2`

**Corollary 1.6 (Unconditional Status of the $3 \times 3 \times 3$ Rank-$4$ and Border-Rank-$4$ Program).** **[PROVED]**
*Theorem 1.5 renders **100% unconditional** every theorem previously carrying the caveat `modulo Ishitsuka Thm 5.2` across `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, `[MathProofs: RationalBorderRankAndCubicStrata]`, and `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]`. Specifically, over any infinite field $K$ of characteristic $\neq 2, 3$:*
1. *(Smooth Exact Rank-$4$ Criterion)* *For $T \in K^3 \otimes K^3 \otimes K^3$ with smooth $C_T$, $\mathrm{rank}_K(T) \le 4 \iff 2L_T = 0$, $C_T(K) \neq \emptyset$, and $|E(K)| \ge 8$ (or $E(K) \cong \mathbb{Z}/6\mathbb{Z}$ with $\bar{h} = 0$).*
2. *(Smooth Border-Rank-$4$ Criterion)* *For $T \in K^3 \otimes K^3 \otimes K^3$ with smooth $C_T$, $B_K(T) \le 4 \iff \mathrm{rank}_{K((t))}(T) = 4 \iff 2L_T = 0$ and $C_T(K) \neq \emptyset$.*
3. *(Universal Border-Rank-$4$ Criterion & Singular-Stratum Decidability)* *Across all concise $3 \times 3 \times 3$ tensors (including the Hensel-perturbed loci $Q \cup L$ $(0,0)$ transverse with $Q(K) = \emptyset$ and triangle Type 2 $(0,0,0)$), $B_K(T) \le 4 \iff \det(\Phi_T) = 0$ and ($\det T \equiv 0$ or $C_T(K) \neq \emptyset$); both $\mathrm{rank}_K \le 4$ and $B_K \le 4$ are unconditionally decidable on all non-smooth strata over number fields.*
4. *(Explicit Integer $3 \times 3 \times 3$ Border-Rank Hasse Failure)* *The explicit symmetric integer tensor $T_{\Sha}$ satisfies $B_{\mathbb{Q}_v}(T_{\Sha}) = 4$ for every place $v \le \infty$ and $B_{\mathbb{Q}}(T_{\Sha}) = \mathrm{rank}_{\mathbb{Q}}(T_{\Sha}) = 5$.*
5. *(Exact Many-One Equivalence)* *$\mathbf{BORDER4}_{3 \times 3 \times 3} \equiv_m \mathbf{SYM\_CUBIC\_SOL} \equiv_m \mathbf{CUBIC\_SOL}_{2\text{-tors}} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$.*

*Proof.* Every listed result relied on Ishitsuka's Theorem 5.2 exclusively for the implication ($2L_T = 0$, $C_T(F) \neq \emptyset$, $|E(F)| \ge 8$ or $\mathbb{Z}/6, \bar{h} = 0$) $\implies \mathrm{rank}_F(T) = 4$ (applied either over $F = K$ or over $F = K((t))$, where $C_T(K) \neq \emptyset$ gives $|E(K((t)))| = \infty \ge 8$ by Hensel's lemma). Theorem 1.5 supplies a self-contained proof of this implication over every field $F$. $\square$

---

## 2. Border-Rank Additivity $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ on $E \cup L$

Let $K$ be an infinite field of characteristic $\neq 2, 3$, let $S \in K^3 \otimes K^3 \otimes K^3$ be a concise $3 \times 3 \times 3$ tensor with determinantal cubic $C_S = V(F_S) \subset \mathbb{P}^2_K$, and let $\ell \in (K^3)^* \setminus \{0\}$ define the line $L = V(\ell) \subset \mathbb{P}^2_K$. Form the $4 \times 4 \times 3$ block-diagonal tensor (with **shared** $3$-dimensional third mode)
$$T := S \oplus \langle \ell \rangle = \begin{pmatrix} S(x, y, z) & 0 \\ 0 & \ell(x, y, z) \end{pmatrix} \in K^4 \otimes K^4 \otimes K^3,$$
whose determinantal quartic is $C_T = C_S \cup L = V(\ell \cdot F_S)$.

### 2.1 Exact Algebraic Border-Rank Additivity over $\overline{K}$

**Theorem 2.1 (Exact Border-Rank Additivity over $\overline{K}$).** **[PROVED]**
*Let $K$ be a field of characteristic $\neq 2, 3$, let $S \in K^3 \otimes K^3 \otimes K^3$ be concise with $\det S \not\equiv 0$ and $C_S$ not a union of three lines over $\overline{K}$ (in particular, any smooth, irreducible nodal, irreducible cuspidal, or conic-plus-line tensor $S$), and let $\ell \in (K^3)^* \setminus \{0\}$. Then*
$$B_{\overline{K}}(S \oplus \langle \ell \rangle) = B_{\overline{K}}(S) + 1.$$

*Proof.* The upper bound $B_{\overline{K}}(S \oplus \langle \ell \rangle) \le B_{\overline{K}}(S) + 1$ is immediate from subadditivity. Since $C_S$ is not a union of three lines, $B_{\overline{K}}(S) \in \{4, 5\}$ (every $3 \times 3 \times 3$ tensor in $\sigma_3$ has completely reducible or vanishing determinant).

- **Case 1: $B_{\overline{K}}(S) = 4$.** If $B_{\overline{K}}(S \oplus \langle \ell \rangle) \le 4$, then $S \oplus \langle \ell \rangle \in \sigma_4 \subset \overline{K}^4 \otimes \overline{K}^4 \otimes \overline{K}^3$. Every rank-$\le 4$ tensor $M = \sum_{i=1}^4 c_i a_i b_i^{\mathsf{T}}$ has determinant $\det(A)\det(B) c_1 c_2 c_3 c_4$, which is completely reducible or zero; since the locus of completely reducible quartics is Zariski-closed in $\mathbb{P}(\overline{K}[x, y, z]_4)$, every $M \in \sigma_4$ has completely reducible or vanishing determinant. Because $C_S$ is not a union of three lines, $\ell \cdot F_S$ is not completely reducible, forcing $B_{\overline{K}}(S \oplus \langle \ell \rangle) \ge 5 = B_{\overline{K}}(S) + 1$.

- **Case 2: $B_{\overline{K}}(S) = 5$.** We use Strassen's commutator-rank equation for $\sigma_5 \subset \overline{K}^4 \otimes \overline{K}^4 \otimes \overline{K}^3$. Let $M(x, y, z) = x A_0 + y A_1 + z A_2 \in \overline{K}^4 \otimes \overline{K}^4 \otimes \overline{K}^3$ be any tensor with $A_0$ invertible. We claim that
  $$M \in \sigma_5 \implies \mathrm{rank}\bigl([A_0^{-1} A_1,\; A_0^{-1} A_2]\bigr) \le 2.$$
  Indeed, on the Zariski-open subset of rank-$5$ tensors $M = \sum_{i=1}^5 c_i a_i b_i^{\mathsf{T}}$ where $A_0$ is invertible and $a_1, \dots, a_4$ and $b_1, \dots, b_4$ are bases of $\overline{K}^4$, left/right multiplication by $\mathrm{GL}_4(\overline{K})^2$ (which conjugates $A_0^{-1} A_1$ and $A_0^{-1} A_2$ simultaneously) puts $M(x, y, z) = x I_4 + y(D_1 + \beta u v^{\mathsf{T}}) + z(D_2 + \gamma u v^{\mathsf{T}})$ with $D_1, D_2$ diagonal. Since $[D_1, D_2] = 0$, the commutator
  $$[D_1 + \beta u v^{\mathsf{T}},\; D_2 + \gamma u v^{\mathsf{T}}] = (\gamma D_1 - \beta D_2) u v^{\mathsf{T}} - u v^{\mathsf{T}}(\gamma D_1 - \beta D_2)$$
  is a sum of two rank-$1$ matrices, hence has rank $\le 2$. Because $\mathrm{rank}([A_0^{-1} A_1, A_0^{-1} A_2]) \le 2$ is Zariski-closed on $\{ \det A_0 \neq 0 \}$, it holds on all of $\sigma_5 \cap \{ \det A_0 \neq 0 \}$.

  Now apply this to $T = S \oplus \langle \ell \rangle$. Choose coordinates on $\overline{K}^3$ so that $S_0 = S(1, 0, 0)$ is invertible and $\alpha_0 := \ell(1, 0, 0) \neq 0$; then $A_0 = S_0 \oplus (\alpha_0)$ is invertible and
  $$[A_0^{-1} A_1,\; A_0^{-1} A_2] = [S_0^{-1} S_1,\; S_0^{-1} S_2] \oplus (0).$$
  Since $B_{\overline{K}}(S) = 5$, Strassen's degree-$9$ equation for $3 \times 3 \times 3$ tensors (namely $\det([S_0^{-1} S_1, S_0^{-1} S_2]) = 0$, equivalently $\det(\Phi_S) = 0$) is nonzero on $S$, so $\mathrm{rank}([S_0^{-1} S_1, S_0^{-1} S_2]) = 3$. Hence $\mathrm{rank}([A_0^{-1} A_1, A_0^{-1} A_2]) = 3 > 2$, proving $T \notin \sigma_5$ and therefore $B_{\overline{K}}(S \oplus \langle \ell \rangle) = 6 = B_{\overline{K}}(S) + 1$. $\square$

### 2.2 Exact Rational Border-Rank Additivity Whenever $C_S(K) \neq \emptyset$ or $S \notin \sigma_4$

**Corollary 2.2 (Border-Rank Additivity over $K$ Outside the $\Sha$/Local-Obstruction Locus).** **[PROVED]**
*Let $K$ be an infinite field of characteristic $\neq 2, 3$, let $S \in K^3 \otimes K^3 \otimes K^3$ have smooth determinantal cubic $C_S$, and let $\ell \in (K^3)^* \setminus \{0\}$.*
1. *If $S \in \sigma_4^{\mathrm{sm}}(K)$ and $C_S(K) \neq \emptyset$, then $B_K(S \oplus \langle \ell \rangle) = 5 = B_K(S) + 1$.*
2. *If $S \notin \sigma_4^{\mathrm{sm}}(K)$ and $B_K(S) = 5$, then $B_K(S \oplus \langle \ell \rangle) = 6 = B_K(S) + 1$.*
3. *Consequently, the **only** case on the smooth cubic locus where $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ can potentially fail is $S \in \sigma_4^{\mathrm{sm}}(K)$ with $C_S(K) = \emptyset$ (where $B_K(S) = 5$ and $B_K(S \oplus \langle \ell \rangle) \in \{5, 6\}$).*

*Proof.*
*(1)* By Corollary 1.6(2) (unconditional), $B_K(S) = 4$. Hence $5 = B_{\overline{K}}(S \oplus \langle \ell \rangle) \le B_K(S \oplus \langle \ell \rangle) \le B_K(S) + 1 = 5$.
*(2)* By Theorem 2.1, $6 = B_{\overline{K}}(S \oplus \langle \ell \rangle) \le B_K(S \oplus \langle \ell \rangle) \le B_K(S) + 1 = 6$.
*(3)* By Corollary 1.6(2) and Theorem 3.1 of `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]`, every $S \in \sigma_4^{\mathrm{sm}}(K)$ with $C_S(K) = \emptyset$ has $B_K(S) = 5$, so $5 = B_{\overline{K}}(S \oplus \langle \ell \rangle) \le B_K(S \oplus \langle \ell \rangle) \le 6$. $\square$

### 2.3 Structural Obstruction Theorem for the Remaining Case ($C_S(K) = \emptyset$)

**Theorem 2.3 (Structural Obstructions to $B_K(S \oplus \langle \ell \rangle) = 5$ when $C_S(K) = \emptyset$).** **[PROVED; clustered-line degenerations OPEN]**
*Let $S \in \sigma_4^{\mathrm{sm}}(K)$ have $C_S(K) = \emptyset$, and let $\ell \in (K^3)^* \setminus \{0\}$ with $L = V(\ell)$. Suppose that $B_K(S \oplus \langle \ell \rangle) = 5$, witnessed by*
$$T(\varepsilon) = \sum_{i=1}^5 a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) \in K[[\varepsilon]]^4 \otimes K[[\varepsilon]]^4 \otimes K[[\varepsilon]]^3, \qquad T(0) = S \oplus \langle \ell \rangle,$$
*normalized so that $a_i(\varepsilon), b_i(\varepsilon) \in K[[\varepsilon]]^4$ with $a_i(0), b_i(0) \in K^4 \setminus \{0\}$, and $c_i(\varepsilon) = \varepsilon^{-m_i} \tilde{c}_i(\varepsilon)$ with $\tilde{c}_i(\varepsilon) \in K[[\varepsilon]]^3$ and $\tilde{c}_i(0) \in (K^3)^* \setminus \{0\}$. Then:*
1. **(Mode 1–2 Boundary Collapse)** $a_{i, 4}(0) = 0$ *and* $b_{i, 4}(0) = 0$ *for every $i = 1, \dots, 5$; in particular, $\max_i m_i \ge 2$.*
2. **(Generic Non-Degeneracy over $F = K((\varepsilon))$)** *All five lines $L_i(\varepsilon) = \{\tilde{c}_i(\varepsilon) = 0\} \subset \mathbb{P}^2_F$ are pairwise distinct, and every $4$-subset of $\{a_i(\varepsilon)\}$ and of $\{b_i(\varepsilon)\}$ is linearly independent over $F$.*
3. **(Total Line Collapse onto $L$)** *Every specialized line $L_i(0) = \{\tilde{c}_i(0) = 0\}$ equals $L$: that is, $\tilde{c}_i(0) \in K^\times \cdot \ell$ for all $i = 1, \dots, 5$.*
4. **(Veronese Obstruction to Generic First-Order Separation)** *Choosing coordinates $(x, y, z')$ over $K[[\varepsilon]]$ with $z' \equiv \ell \pmod{\varepsilon}$ such that $\tilde{c}_i(\varepsilon) = z' + \varepsilon^r g_i(\varepsilon)(x, y)$ ($r \ge 1$) with $g_1(0), \dots, g_5(0) \in K[x, y]_1$ not all equal, the five binary linear forms $g_1(0), \dots, g_5(0)$ **cannot** be pairwise distinct.*

*Proof.*
*(1)* Suppose for contradiction that $a_{r, 4}(0) \neq 0$ for some $r \in \{1, \dots, 5\}$. Then $a_{r, 4}(\varepsilon) \in K[[\varepsilon]]^\times$ is a unit, so the projections $\pi_A(\varepsilon) : K[[\varepsilon]]^4 \to K[[\varepsilon]]^3$ and $\pi_B : K[[\varepsilon]]^4 \to K[[\varepsilon]]^3$ given by
$$\pi_A(\varepsilon)(v_1, v_2, v_3, v_4) := \Bigl(v_1 - \frac{a_{r, 1}(\varepsilon)}{a_{r, 4}(\varepsilon)} v_4,\; v_2 - \frac{a_{r, 2}(\varepsilon)}{a_{r, 4}(\varepsilon)} v_4,\; v_3 - \frac{a_{r, 3}(\varepsilon)}{a_{r, 4}(\varepsilon)} v_4\Bigr), \qquad \pi_B(w_1, w_2, w_3, w_4) := (w_1, w_2, w_3)$$
are defined over $K[[\varepsilon]]$. Applying $\pi_A(\varepsilon) \otimes \pi_B \otimes \mathrm{id}$ kills the $r$-th summand (since $\pi_A(\varepsilon)(a_r(\varepsilon)) = 0$) and produces a $3 \times 3 \times 3$ power-series tensor $S(\varepsilon) = \sum_{i \neq r} \pi_A(\varepsilon)(a_i(\varepsilon)) \otimes \pi_B(b_i(\varepsilon)) \otimes c_i(\varepsilon) \in K[[\varepsilon]]^{3 \times 3 \times 3}$ with $S(0) = S$, contradicting $B_K(S) = 5$. By symmetry between modes 1 and 2, $b_{i, 4}(0) = 0$ for all $i$. Since $T_{44}(0) = \ell \neq 0$ while $a_{i, 4}(\varepsilon) b_{i, 4}(\varepsilon) \in \varepsilon^2 K[[\varepsilon]]$, we must have $\max_i m_i \ge 2$.

*(2)* By Cauchy–Binet over $F = K((\varepsilon))$, $\det T(\varepsilon) = \sum_{i=1}^5 \mu_i(\varepsilon) \prod_{j \neq i} c_j(\varepsilon)$ with $\mu_i(\varepsilon) = \det(A_{\hat{i}}(\varepsilon))\det(B_{\hat{i}}(\varepsilon))$.
- If two lines coincide over $F$ (say $c_4(\varepsilon) \propto c_5(\varepsilon)$), then $c_4(\varepsilon) \mid \det T(\varepsilon)$, so $\det T(\varepsilon) = c_4(\varepsilon) \cdot G(\varepsilon)$ where $G(\varepsilon) = \mu_1 c_2 c_3 c_4 + \mu_2 c_1 c_3 c_4 + \mu_3 c_1 c_2 c_4 + (\mu_4 + \mu_5) c_1 c_2 c_3$. Since $F_S$ is irreducible of degree $3$, reducing modulo $\varepsilon$ forces $L_4(0) = L$ and $G(0) \propto F_S$. If $L_1(\varepsilon) = L_2(\varepsilon)$, then $c_1(\varepsilon) \mid G(\varepsilon)$, contradicting irreducibility of $F_S$; otherwise $p_{12}(\varepsilon) = L_1(\varepsilon) \cap L_2(\varepsilon) \in V(G(\varepsilon))(F)$ specializes to $p_{12}(0) \in V(G(0))(K) = C_S(K)$, contradicting $C_S(K) = \emptyset$.
- If some $4$-subset of $\{a_i(\varepsilon)\}$ or $\{b_i(\varepsilon)\}$ is linearly dependent over $F$ (say $\mu_5(\varepsilon) = 0$), then $\det T(\varepsilon) = c_5(\varepsilon) \cdot G(\varepsilon)$ where $G(\varepsilon) = \sum_{i=1}^4 \mu_i(\varepsilon) \prod_{j \in \{1,2,3,4\} \setminus \{i\}} c_j(\varepsilon)$. Again $G(0) \propto F_S$, and $p_{12}(\varepsilon) = L_1(\varepsilon) \cap L_2(\varepsilon) \in V(G(\varepsilon))(F)$ specializes to $C_S(K) \neq \emptyset$, contradiction.

*(3)* Suppose for contradiction that $L_1(0) \neq L$. Consider the $K[[\varepsilon]]$-line $\mathcal{L}_1 = \{\tilde{c}_1(\varepsilon) = 0\} \cong \mathbb{P}^1_{K[[\varepsilon]]}$. By Cauchy–Binet, restricting $\det T(\varepsilon)$ to $\mathcal{L}_1$ gives
$$(\det T(\varepsilon))|_{\mathcal{L}_1} = \mu_1(\varepsilon) \prod_{j=2}^5 c_j(\varepsilon)|_{\mathcal{L}_1}.$$
Because $L_1(0) \neq L$ and $C_S$ is irreducible of degree $3$, $L_1(0) \not\subset C_S \cup L$, so the reduction modulo $\varepsilon$ of $(\det T(\varepsilon))|_{\mathcal{L}_1}$ is the nonzero binary quartic $(\ell|_{L_1(0)}) \cdot (F_S|_{L_1(0)}) \in K[s, t]_4$. On the other hand, $(\det T(\varepsilon))|_{\mathcal{L}_1}$ splits completely into four linear factors over $F = K((\varepsilon))$; normalizing each factor to be primitive in $K[[\varepsilon]][s, t]_1$ and reducing modulo $\varepsilon$ shows that $(\ell|_{L_1(0)}) \cdot (F_S|_{L_1(0)})$ splits completely into four linear factors over $K$. Hence $F_S|_{L_1(0)}$ has $K$-rational roots, yielding points in $C_S(K)$, contradicting $C_S(K) = \emptyset$. Thus $L_i(0) = L$ for all $i = 1, \dots, 5$.

*(4)* By (3), choosing coordinates with $\ell = z$, after scaling each $\tilde{c}_i(\varepsilon)$ by a unit in $K[[\varepsilon]]^\times$ we have $\tilde{c}_i(\varepsilon) = z + \varepsilon^{r_i} h_i(\varepsilon)(x, y)$ ($r_i \ge 1$). Let $r := \min_{i < j} v_\varepsilon(\tilde{c}_i - \tilde{c}_j) \ge 1$ (finite by (2)). Replacing $z$ by $z' := \tilde{c}_1(\varepsilon) \equiv z \pmod{\varepsilon}$ puts $\tilde{c}_i(\varepsilon) = z' + \varepsilon^r g_i(\varepsilon)(x, y)$ with $g_1(0), \dots, g_5(0) \in K[x, y]_1$ not all equal. Substitute $z' = \varepsilon^r Z$ into $H(x, y, z', \varepsilon) := \det T(\varepsilon)(x, y, z') = z' F_S(x, y, z') + \varepsilon H_1(x, y, z') + \dots$, and let $s \le r$ be the minimum $\varepsilon$-valuation of the coefficients of $H(x, y, \varepsilon^r Z, \varepsilon)$ (note $s \le r$ because the $Z^1$-term $\varepsilon^r Z F_S(x, y, 0)$ is nonzero). Setting $\widetilde{H}(x, y, Z, \varepsilon) := \varepsilon^{-s} H(x, y, \varepsilon^r Z, \varepsilon) \in K[[\varepsilon]][x, y, Z]_4$, we have
$$\widetilde{H}(x, y, Z, 0) = \begin{cases} Z \cdot F_S(x, y, 0) + Q(x, y) & \text{if } s = r, \\ Q(x, y) & \text{if } s < r, \end{cases}$$
where $Q(x, y) \in K[x, y]_4$ and $\widetilde{H}(x, y, Z, 0) \not\equiv 0$. On the other hand,
$$\widetilde{H}(x, y, Z, \varepsilon) = \sum_{i=1}^5 \nu_i(\varepsilon) \prod_{j \neq i} \bigl(Z + g_j(\varepsilon)(x, y)\bigr)$$
for scalars $\nu_i(\varepsilon) \in K((\varepsilon))^\times$. Now suppose for contradiction that $g_1(0), \dots, g_5(0)$ are **pairwise distinct**. If $d := -\min_i v_\varepsilon(\nu_i) > 0$, multiplying by $\varepsilon^d$ and setting $\varepsilon = 0$ gives $\sum_{i=1}^5 \tilde{\nu}_i(0) \prod_{j \neq i}(Z + g_j(0)) = 0$; evaluating at $Z = -g_k(0)$ kills all $i \neq k$ and leaves $\tilde{\nu}_k(0) \prod_{j \neq k}(g_j(0) - g_k(0)) = 0$, forcing $\tilde{\nu}_k(0) = 0$ for all $k$, contradiction. Thus $\nu_i(\varepsilon) \in K[[\varepsilon]]$ for all $i$, and setting $\varepsilon = 0$ gives
$$\widetilde{H}(x, y, Z, 0) = \sum_{i=1}^5 \nu_i(0) \prod_{j \neq i} \bigl(Z + g_j(0)(x, y)\bigr).$$
Because $\widetilde{H}(x, y, Z, 0)$ has degree $\le 1$ in $Z$, its $Z^4$-, $Z^3$-, and $Z^2$-coefficients vanish identically in $(x, y)$, which by Newton's identities is equivalent to
$$\sum_{i=1}^5 \nu_i(0) = 0, \qquad \sum_{i=1}^5 \nu_i(0) g_i(0) = 0, \qquad \sum_{i=1}^5 \nu_i(0) g_i(0)^2 = 0,$$
while the $Z^1$-coefficient is $-\sum_{i=1}^5 \nu_i(0) g_i(0)^3$. Write $g_i(0)(x, y) = a_i x + b_i y$; the vanishing system says that the images of the five distinct points $P_i = [1 : a_i : b_i] \in \mathbb{P}^2_K$ under the quadratic Veronese embedding $\nu_2 : \mathbb{P}^2 \to \mathbb{P}^5$ are linearly dependent with weights $\nu_i(0)$. Five distinct points in $\mathbb{P}^2$ have linearly dependent $\nu_2$-images if and only if four of them (say $P_1, P_2, P_3, P_4$) are collinear in $\mathbb{P}^2$, forcing $\nu_5(0) = 0$ and $g_i(0) = u + t_i v$ ($i = 1, 2, 3, 4$) for distinct $t_i \in K$ and binary linear forms $u, v \in K[x, y]_1$ ($v \neq 0$). Then the $Z^1$-coefficient is
$$-\sum_{i=1}^4 \nu_i(0)(u + t_i v)^3 = -\Bigl(\sum_{i=1}^4 \nu_i(0) t_i^3\Bigr) v(x, y)^3.$$
- If $s = r$, this equals $F_S(x, y, 0)$, contradicting that $F_S(x, y, 0)$ has no $K$-root (since $C_S(K) = \emptyset$).
- If $s < r$, this equals $0$, so $\sum_{i=1}^4 \nu_i(0) t_i^k = 0$ for $k = 0, 1, 2, 3$; by the $4 \times 4$ Vandermonde determinant, $\nu_1(0) = \dots = \nu_4(0) = 0$, contradicting $\widetilde{H}(x, y, Z, 0) \not\equiv 0$. $\square$

*(Remark: The remaining clustered-line degenerations where at least two of $g_1(0), \dots, g_5(0)$ coincide—patterns $2+1+1+1, 2+2+1, 3+1+1, 3+2, 4+1$—remain **OPEN**; in particular, it remains open whether $B_{\mathbb{Q}}(T_{\Sha} \oplus \langle \ell \rangle) = 6$ or $5$.)*

---

## 3. Rational Waring Rank, Waring Border Rank, and a $7$-Term Integer Waring-Border-Rank Hasse Failure for Ternary Cubics

Let $K$ be a field of characteristic $\neq 2, 3$. A ternary cubic form $f(x, y, z) \in K[x, y, z]_3$ corresponds bijectively to a **totally symmetric** $3 \times 3 \times 3$ tensor $T_f \in \mathrm{Sym}^3(K^3)$, represented as the symmetric linear matrix
$$M_f(x, y, z) := \frac{1}{6} \mathrm{Hess}(f)(x, y, z) = \frac{1}{6}\left(\frac{\partial^2 f}{\partial x_i \partial x_j}\right)_{1 \le i, j \le 3} \in \mathrm{Sym}_3(K[x, y, z]_1).$$
Its determinantal cubic $C_{T_f} = V(\det M_f)$ is the **Hessian cubic** $H_f := V(\det \mathrm{Hess}(f)) \subset \mathbb{P}^2_K$. Recall:
- The **Waring rank** $\mathrm{wrank}_K(f)$ is the minimum $r$ such that $f(x, y, z) = \sum_{i=1}^r \lambda_i \ell_i(x, y, z)^3$ with $\lambda_i \in K^\times$ and $\ell_i \in (K^3)^*$.
- The **algebraic Waring border rank** $\underline{\mathrm{wrank}}_K(f)$ is the minimum $r$ such that there exist $\lambda_i(\varepsilon) \in K((\varepsilon))$ and $\ell_i(\varepsilon) \in K((\varepsilon))[x, y, z]_1$ with $\sum_{i=1}^r \lambda_i(\varepsilon) \ell_i(\varepsilon)^3 \in K[[\varepsilon]][x, y, z]_3$ specializing to $f$ at $\varepsilon = 0$.

Clearly $\underline{\mathrm{wrank}}_K(f) \ge B_K(T_f)$ and $\mathrm{wrank}_K(f) \ge \mathrm{rank}_K(T_f)$.

### 3.1 Exact Equivalence of Rank-$4$ Tensor Rank and Rank-$4$ Waring Rank

**Theorem 3.1 (Rank-$4$ Tensor Rank Equals Rank-$4$ Waring Rank for Irreducible Hessians).** **[PROVED]**
*Let $F$ be any field of characteristic $\neq 2, 3$, and let $f \in F[x, y, z]_3$ be a ternary cubic form whose Hessian cubic $H_f = V(\det \mathrm{Hess}(f))$ is **irreducible** over $\overline{F}$ (smooth, nodal, or cuspidal). Then*
$$\mathrm{rank}_F(T_f) = 4 \iff \mathrm{wrank}_F(f) = 4.$$

*Proof.* ($\Leftarrow$) Immediate, since $f = \sum_{i=1}^4 \lambda_i c_i^3$ polarizes to $T_f = \sum_{i=1}^4 \lambda_i c_i^{\otimes 3}$, and irreducibility of $H_f$ forces $\mathrm{rank}_F(T_f) \ge 4$.

($\Rightarrow$) Suppose $T_f = \sum_{i=1}^4 a_i \otimes b_i \otimes c_i$ over $F$. By Cauchy–Binet,
$$\det M_f(x, y, z) = \sum_{i=1}^4 \det(A_{\hat{i}})\det(B_{\hat{i}}) \prod_{j \neq i} c_j(x, y, z).$$
Because $H_f = V(\det M_f)$ is irreducible over $\overline{F}$, no coefficient $\det(A_{\hat{i}})\det(B_{\hat{i}})$ can vanish (else $c_i \mid \det M_f$), and no two $c_i$ can be proportional; by permuting modes, every $3$-subset of $\{a_1, \dots, a_4\}$, of $\{b_1, \dots, b_4\}$, and of $\{c_1, \dots, c_4\}$ is linearly independent over $F$. In particular, $c_1, c_2, c_3$ is a basis of $F^3$, and $c_4 = \beta_1 c_1 + \beta_2 c_2 + \beta_3 c_3$ with $\beta_1 \beta_2 \beta_3 \neq 0$.

Since $T_f$ is symmetric in modes $1$ and $2$, applying the antisymmetrization map $F^3 \otimes F^3 \to \Lambda^2(F^3)$ on modes $(1, 2)$ yields
$$0 = \sum_{i=1}^4 (a_i \wedge b_i) \otimes c_i = \sum_{j=1}^3 \bigl(a_j \wedge b_j + \beta_j (a_4 \wedge b_4)\bigr) \otimes c_j \quad \text{in } \Lambda^2(F^3) \otimes F^3.$$
Because $c_1, c_2, c_3$ are linearly independent, $a_j \wedge b_j = -\beta_j (a_4 \wedge b_4)$ for each $j = 1, 2, 3$. If $a_4 \wedge b_4 \neq 0$, it represents a unique $2$-plane $P \subset F^3$, and $a_j \wedge b_j \propto a_4 \wedge b_4$ forces $a_j \in P$ for all $j = 1, 2, 3$, contradicting that $a_1, a_2, a_3$ span $F^3$. Therefore $a_4 \wedge b_4 = 0$, hence $a_i \wedge b_i = 0$ for all $i = 1, 2, 3, 4$, so $b_i \in F^\times a_i$. Applying the exact same argument to modes $(1, 3)$ yields $c_i \in F^\times a_i$ for all $i = 1, 2, 3, 4$. Absorbing scalars gives $T_f = \sum_{i=1}^4 \lambda_i c_i^{\otimes 3}$ with $\lambda_i \in F^\times$, i.e., $f = \sum_{i=1}^4 \lambda_i c_i^3$, so $\mathrm{wrank}_F(f) = 4$. $\square$

### 3.2 Unconditional Waring Rank and Waring Border Rank Criteria

**Theorem 3.2 (Exact Waring Rank $\le 4$, Waring Border Rank $\le 4$, and Universal Rank-$\le 5$ Bound).** **[PROVED]**
*Let $K$ be an infinite field of characteristic $\neq 2, 3$, and let $f \in K[x, y, z]_3$ be a ternary cubic form whose Hessian cubic $H_f = V(\det \mathrm{Hess}(f))$ is smooth, with Jacobian $E = \mathrm{Jac}(H_f)$ and cokernel $2$-torsion class $L_{T_f} = [Q - O] \in E[2](K) \setminus \{0\}$. Then:*
1. *(Waring Border Rank $= 4$)*
   $$\underline{\mathrm{wrank}}_K(f) = 4 \iff B_K(T_f) = 4 \iff H_f(K) \neq \emptyset.$$
2. *(Exact Waring Rank $= 4$)*
   $$\mathrm{wrank}_K(f) = 4 \iff \mathrm{rank}_K(T_f) = 4 \iff H_f(K) \neq \emptyset \;\text{ and }\; \bigl(|E(K)| \ge 8 \;\text{ or }\; (E(K) \cong \mathbb{Z}/6\mathbb{Z},\; \bar{h} = 0)\bigr).$$
3. *(Universal Waring Rank-$\le 5$ Bound)* *Every ternary cubic $f \in K[x, y, z]_3$ with smooth Hessian cubic satisfies*
   $$\underline{\mathrm{wrank}}_K(f) \le \mathrm{wrank}_K(f) \le 5.$$

*Proof.* Since $M_f = \frac{1}{6}\mathrm{Hess}(f)$ is symmetric, $2L_{T_f} = 0$ holds automatically (Lemma 1.2 of `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]`).

*(2)* Immediate from Theorem 3.1 and Corollary 1.6(1) (unconditional).

*(1)* If $\underline{\mathrm{wrank}}_K(f) \le 4$, then $B_K(T_f) \le 4$, whence $H_f(K) \neq \emptyset$ by Corollary 1.6(2). Conversely, if $H_f(K) \neq \emptyset$, then $|E(K((t)))| = \infty \ge 8$ by Hensel's lemma; applying Theorem 1.5 and Theorem 3.1 over $F = K((t))$ gives $\mathrm{wrank}_{K((t))}(f) = 4$, i.e., $f = \sum_{i=1}^4 \lambda_i(t) \ell_i(t)^3$ over $K((t))$, whence $\underline{\mathrm{wrank}}_K(f) \le 4$ (and $\ge 4$ since $H_f$ is smooth).

*(3)* For any $w \in K^3$ with $f(w) \neq 0$ and $\det M_f(w) \neq 0$, define $v := M_f(w) w = \frac{1}{3} \nabla f(w) \in K^3$, $\ell_w(x) := v^{\mathsf{T}} x$, and the single-cube subtraction
$$g_w(x) := f(x) - \frac{\ell_w(x)^3}{f(w)^2}, \qquad M_{g_w}(x) = M_f(x) - f(w)^{-2} \ell_w(x)\, v v^{\mathsf{T}}.$$
By Euler's identity, $v^{\mathsf{T}} w = w^{\mathsf{T}} M_f(w) w = f(w)$. Hence:
- $M_{g_w}(w) w = M_f(w) w - f(w)^{-2} f(w) (v^{\mathsf{T}} w) v = v - v = 0$, while $\mathrm{rank}\,M_{g_w}(w) = 2$, so $\mathrm{adj}(M_{g_w}(w)) = c \cdot w w^{\mathsf{T}}$ ($c \in K^\times$).
- For every direction $u \in K^3$, total symmetry of $M_f$ gives
  $$w^{\mathsf{T}} M_{g_w}(u) w = u^{\mathsf{T}} M_f(w) w - f(w)^{-2} (v^{\mathsf{T}} u) (w^{\mathsf{T}} v)^2 = u^{\mathsf{T}} v - v^{\mathsf{T}} u = 0,$$
  so $\nabla \det M_{g_w}(w) = 0$; i.e., $H_{g_w}$ is singular at $w$.

Over $\overline{K}$, every ternary cubic $f$ with smooth Hessian is $\mathrm{GL}_3(\overline{K})$-equivalent to a Hesse form $f_m(x, y, z) = x^3 + y^3 + z^3 + 6mxyz$ with $m \neq 0$ (since $m = 0$ has reducible Hessian $xyz = 0$). For $f_m$ at $w = (1, 0, 0)$, we have $f_m(w) = 1$, $\ell_w = x$, $g_w = y^3 + z^3 + 6mxyz$, and
$$\det M_{g_w}(x, y, z) = m^2(2mxyz - y^3 - z^3),$$
which is **irreducible nodal** at $[1 : 0 : 0]$ for every $m \neq 0$. Thus the Zariski-open subset of $w \in \mathbb{P}^2_{\overline{K}}$ for which $H_{g_w}$ is irreducible nodal is nonempty. Since $K$ is infinite, there exists $w \in \mathbb{P}^2(K)$ such that $H_{g_w}$ is irreducible nodal. Since $M_{g_w}$ is symmetric ($\det(\Phi_{T_{g_w}}) = 0$), Theorem 3.1 of `[MathProofs: RationalBorderRankAndCubicStrata]` yields $\mathrm{rank}_K(T_{g_w}) = 4$, and Theorem 3.1 above gives $\mathrm{wrank}_K(g_w) = 4$. Therefore
$$\underline{\mathrm{wrank}}_K(f) \le \mathrm{wrank}_K(f) \le \mathrm{wrank}_K(g_w) + 1 = 5. \quad \square$$

### 3.3 Explicit $7$-Term Integer Ternary Cubic Violating the Hasse Principle for Waring Border Rank

Recall from `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]` the smooth plane cubic $C = V(F_1) \subset \mathbb{P}^2_{\mathbb{Q}}$, where
$$F_1(x, y, z) = 3x^3 - 13x^2 y + 4x^2 z + 2x y^2 + xyz - y^3 - 5y^2 z - y z^2 + z^3,$$
which satisfies $[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$ for $E = \mathtt{681b3} : Y^2 = X(X + 16)(X - 227)$ (unconditionally proved in Propositions 2.1–2.4 of `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]`). Computing the Hesse syzygy $\det \mathrm{Hess}(F_1 + t H_{F_1}) = P_{F_1}(t) F_1 + Q_{F_1}(t) H_{F_1}$ directly gives
$$Q_{F_1}(t) = (422t - 1)(518t - 1)(940t + 1),$$
whose three rational roots $t \in \{\frac{1}{422}, \frac{1}{518}, -\frac{1}{940}\}$ correspond to the three rational $2$-torsion points of $E[2](\mathbb{Q}) \cong \mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$. Taking the root $t = \frac{1}{518}$ and clearing denominators yields the primitive $7$-term single-digit integer ternary cubic
$$f_{\Sha}(x, y, z) := 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 \in \mathbb{Z}[x, y, z]_3,$$
with totally symmetric polarization matrix
$$T_{f_{\Sha}}(x, y, z) = \frac{1}{6} \mathrm{Hess}(f_{\Sha})(x, y, z) = \begin{pmatrix} 4x - y & -x - 2y & -z \\ -x - 2y & -2x + 8y - 3z & -3y + z \\ -z & -3y + z & -x + y \end{pmatrix}.$$

**Theorem 3.3 (Explicit Integer Waring-Border-Rank Hasse Failure for Ternary Cubics).** **[PROVED — 100% UNCONDITIONAL]**
*For the $7$-term single-digit integer ternary cubic $f_{\Sha}(x, y, z) = 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2$:*
1. $\det T_{f_{\Sha}}(x, y, z) = 3 F_1(x, y, z)$, *so $\det \mathrm{Hess}(f_{\Sha}) = 648\, F_1(x, y, z)$ and $H_{f_{\Sha}} = C = V(F_1)$.*
2. *For **every** place $v \le \infty$ of $\mathbb{Q}$,*
   $$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(f_{\Sha}) = B_{\mathbb{Q}_v}(T_{f_{\Sha}}) = 4.$$
3. *Over $\mathbb{Q}$,*
   $$\underline{\mathrm{wrank}}_{\mathbb{Q}}(f_{\Sha}) = \mathrm{wrank}_{\mathbb{Q}}(f_{\Sha}) = B_{\mathbb{Q}}(T_{f_{\Sha}}) = \mathrm{rank}_{\mathbb{Q}}(T_{f_{\Sha}}) = 5.$$

*Proof.*
*(1)* Direct cofactor expansion of $T_{f_{\Sha}}(x, y, z)$ gives
$$\begin{aligned}
\det T_{f_{\Sha}} &= (4x - y)\bigl[(-2x + 8y - 3z)(-x + y) - (-3y + z)^2\bigr] \\
&\quad + (x + 2y)\bigl[(-x - 2y)(-x + y) + z(-3y + z)\bigr] \\
&\quad - z\bigl[(-x - 2y)(-3y + z) + z(-2x + 8y - 3z)\bigr] \\
&= 9x^3 - 39x^2 y + 12x^2 z + 6x y^2 + 3xyz - 3y^3 - 15y^2 z - 3y z^2 + 3z^3 = 3 F_1(x, y, z).
\end{aligned}$$
Hence $\det \mathrm{Hess}(f_{\Sha}) = 6^3 \cdot 3 F_1 = 648\, F_1$.

*(2)* By Proposition 2.2 of `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]`, $H_{f_{\Sha}}(\mathbb{Q}_v) = C(\mathbb{Q}_v) \neq \emptyset$ for every place $v \le \infty$. Applying Theorem 3.2(1) over each completion $\mathbb{Q}_v$ yields $\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(f_{\Sha}) = B_{\mathbb{Q}_v}(T_{f_{\Sha}}) = 4$.

*(3)* By Proposition 2.4 of `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]`, $H_{f_{\Sha}}(\mathbb{Q}) = C(\mathbb{Q}) = \emptyset$. By Theorem 3.2(1), $B_{\mathbb{Q}}(T_{f_{\Sha}}) \ge 5$, hence $\underline{\mathrm{wrank}}_{\mathbb{Q}}(f_{\Sha}) \ge 5$. For the upper bound, Theorem 3.2(3) already yields $\mathrm{wrank}_{\mathbb{Q}}(f_{\Sha}) \le 5$; explicitly, taking $w = (1, 0, 0)$ (where $f_{\Sha}(w) = 4$ and $\ell_w = 4x - y$) gives $g = f_{\Sha} - \frac{1}{16}(4x - y)^3$, whose Hessian determinant is
$$\det M_g(x, y, z) = \frac{3}{16}\Bigl(3x(9y^2 + 4z^2) - (27y^3 + 72y^2 z + 19y z^2 - 16z^3)\Bigr).$$
This is an irreducible nodal plane cubic with non-split node at $[1 : 0 : 0]$ (tangent cone $9y^2 + 4z^2 = 0$, which shares no root over $\overline{\mathbb{Q}}$ with $27y^3 + 72y^2 z + 19y z^2 - 16z^3$, since evaluating at $y = \frac{2i}{3} z$ gives $\frac{14}{3} i - 48 \neq 0$). By Theorem 3.1 of `[MathProofs: RationalBorderRankAndCubicStrata]` and Theorem 3.1 above, $\mathrm{wrank}_{\mathbb{Q}}(g) = 4$, whence $\mathrm{wrank}_{\mathbb{Q}}(f_{\Sha}) \le 5$. $\square$

### 3.4 Unconditional Many-One Equivalence for Waring Border Rank $\le 4$

Let $\mathbf{WARING\_BORDER4}_{\mathrm{sm}}$ denote the decision problem: given $f \in \mathbb{Q}[x, y, z]_3$ with smooth Hessian cubic $H_f$, decide whether $\underline{\mathrm{wrank}}_{\mathbb{Q}}(f) \le 4$.

**Corollary 3.4 (Exact Many-One Equivalence via the Hesse Syzygy).** **[PROVED]**
*We have unconditional effective many-one equivalences:*
$$\mathbf{WARING\_BORDER4}_{\mathrm{sm}} \;\equiv_m\; \mathbf{BORDER4}_{3 \times 3 \times 3} \;\equiv_m\; \mathbf{CUBIC\_SOL}_{2\text{-tors}} \;\equiv_m\; \mathbf{SHA3\_SOL}_{2\text{-tors}}.$$

*Proof.*
- **$\mathbf{WARING\_BORDER4}_{\mathrm{sm}} \le_m \mathbf{CUBIC\_SOL}_{2\text{-tors}}$:** Given $f \in \mathbb{Q}[x, y, z]_3$ with smooth Hessian $H_f = V(\det \mathrm{Hess}(f))$, the symmetric matrix $\mathrm{Hess}(f)$ forces $\mathrm{Jac}(H_f)[2](\mathbb{Q}) \neq 0$, and by Theorem 3.2(1), $\underline{\mathrm{wrank}}_{\mathbb{Q}}(f) \le 4 \iff H_f(\mathbb{Q}) \neq \emptyset$.
- **$\mathbf{CUBIC\_SOL}_{2\text{-tors}} \le_m \mathbf{WARING\_BORDER4}_{\mathrm{sm}}$:** Given a smooth plane cubic $F \in \mathbb{Q}[x, y, z]_3$ with $E = \mathrm{Jac}(V(F))$ satisfying $E[2](\mathbb{Q}) \neq 0$, compute the projective Hesse syzygy
  $$\det \mathrm{Hess}(u F + v H_F) = P_F(u, v)\, F + Q_F(u, v)\, H_F, \qquad P_F, Q_F \in \mathbb{Q}[u, v]_3.$$
  Because $P_F, Q_F$ are $\mathrm{SL}_3$-covariants of $F$, evaluating them over $\overline{\mathbb{Q}}$ on a short Weierstrass model $F_W = y^2 z - x^3 - A x z^2 - B z^3$ gives
  $$P_{F_W}(u, v) = 576 v(192 A^2 v^2 + 72 B u v - A u^2), \qquad Q_{F_W}(u, v) = u^3 + 576 A u v^2 - 13824 B v^3.$$
  Under the $\mathrm{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$-equivariant substitution $x_0 = -u/(24v)$, we have $Q_{F_W}(u, v) = 0 \iff x_0^3 + A x_0 + B = 0$, so the three roots of $Q_F(u, v) = 0$ in $\mathbb{P}^1(\overline{\mathbb{Q}})$ are in Galois-equivariant bijection with $E[2](\overline{\mathbb{Q}}) \setminus \{O\}$. Since $E[2](\mathbb{Q}) \neq 0$, the homogeneous cubic $Q_F(u, v)$ has at least one rational root $[u_0 : v_0] \in \mathbb{P}^1(\mathbb{Q})$, computable by the rational root test. Moreover, $\mathrm{Res}_v(P_{F_W}(1, v), Q_{F_W}(1, v)) = 1352605460594688\,(4A^3 + 27B^2)^2 \neq 0$ (as $V(F)$ is smooth), so $P_F(u_0, v_0) \neq 0$. Setting $f := u_0 F + v_0 H_F \in \mathbb{Q}[x, y, z]_3$ yields $\det \mathrm{Hess}(f) = P_F(u_0, v_0)\, F$, hence $H_f = V(F)$ is smooth, and by Theorem 3.2(1), $\underline{\mathrm{wrank}}_{\mathbb{Q}}(f) \le 4 \iff V(F)(\mathbb{Q}) \neq \emptyset$.

Combined with Corollary 1.6(5), all four problems are unconditionally many-one equivalent. $\square$

---

## 4. Open Problems

1. **Clustered-Line Degenerations for $B_K(S \oplus \langle \ell \rangle)$ when $C_S(K) = \emptyset$ (`OPEN`).** Theorem 2.3 proves that any border-rank-$5$ approximation $T(\varepsilon) \to S \oplus \langle \ell \rangle$ over $K$ when $S \in \sigma_4^{\mathrm{sm}}(K)$ and $C_S(K) = \emptyset$ must satisfy $a_{i, 4}(0) = b_{i, 4}(0) = 0$, $L_i(0) = L$ for all $i = 1, \dots, 5$, and cannot have pairwise distinct first-order separation directions $g_1(0), \dots, g_5(0)$. Can the remaining clustered-line patterns ($2+1+1+1, 2+2+1, 3+1+1, 3+2, 4+1$) be ruled out—proving exact border-rank additivity $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ unconditionally on all of $E \cup L$—or does a higher-order degeneration lower $B_{\mathbb{Q}}(T_{\Sha} \oplus \langle \ell \rangle)$ to $5$?

---

## References

- **External Literature:** A. Beauville (*Michigan Math. J.* 2000); Y. Ishitsuka (arXiv:1512.05167); J. M. Landsberg (*Tensors: Geometry and Applications*); J. H. Silverman (*The Arithmetic of Elliptic Curves*); V. Strassen; J. J. Sylvester.
- **Archive Deposits:** `[Hexagon 2612.00860]`, `[Hexagon 2612.03193]`, `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, `[MathProofs: RationalBorderRankAndCubicStrata]`, `[MathProofs: ExplicitShaThreeBorderHasseAndQuarticStrata]`.
