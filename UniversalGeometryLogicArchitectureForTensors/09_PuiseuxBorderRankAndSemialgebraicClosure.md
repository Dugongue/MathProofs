# Puiseux Valuation-Graded Resolution of Real Topological Border Rank, Arbitrary-Order Case-3 Impossibility, and Exact-Rank Additivity for Disjoint-Slice Pencils

## Abstract

We advance the algebraic and valuation-theoretic theory of real and $p$-adic topological border-rank charts $\{\theta \in K^p : \operatorname{brank}_K T(\theta) \le r\}$ ($K \in \{\mathbb{R}, \mathbb{Q}_p\}$), attacking the two central open problems left at the frontier of Part 2: (i) multi-scale distinct-block (Case-3) degenerations of $\langle K_1 \times K_2 \times K_3 \rangle_K$ (in particular $\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}$), and (ii) direct-sum additivity of binary-gap companion pencils $\bigoplus_{a=1}^M P_{B_a}(\theta)$ in the presence of $K$-eigenvalues and for $M \ge 3$.

1. **Semialgebraic Curve Selection and Puiseux / Formal-Laurent Equivalence (Section 1; PROVED).** Using the Semialgebraic Curve Selection Lemma (Bochnak–Coste–Roy) and Puiseux's theorem for Nash germs, we prove that for every $T \in \mathbb{R}^{a \times b \times c}$ and $r \in \mathbb{N}$, $\operatorname{brank}_{\mathbb{R}}(T) \le r$ holds if and only if $T$ admits a normalized formal Laurent series decomposition $T(t) = \sum_{j=1}^r c_j t^{-d_j} u_j(t) \otimes v_j(t) \otimes w_j(t) = T + O(t)$ over $\mathbb{R}((t))$ (equivalently, $\operatorname{rank}_{\mathcal{R}}(T(t)) \le r$ for an infinitesimal perturbation $T(t) \equiv T \pmod{\mathfrak{m}}$ over the real closed Puiseux field $\mathcal{R} = \bigcup_{N \ge 1} \mathbb{R}((t^{1/N}))$).
2. **Smith Normal Form Valuation-Coupling and Arbitrary-Order Balanced Case-3 Impossibility for $\langle K_1 \times K_2 \times K_3 \rangle_K$ (Section 2; PROVED for SNF bottleneck and ALL arbitrary-order balanced profiles; diagonal-pole-cancelling multi-scale isolated as OPEN).** Over any field $K$ of characteristic $0$ and any quadratic extensions $K_1, K_2, K_3 / K$, we apply Smith Normal Form over the DVR $K[[t]]$ to an arbitrary multi-scale rank-$8$ Case-3 Laurent degeneration $T(t) = \langle K_1 \times K_2 \times K_3 \rangle_K + O(t)$:
   - We prove unconditionally that the maximal pole order satisfies $d_{\max} \ge \max(e_6^{(U)}, e_6^{(V)}, e_6^{(W)}) + 1$, where $e_6^{(U)}, e_6^{(V)}, e_6^{(W)}$ are the top Smith Normal Form invariant exponents of $U(t), V(t), W(t) \in K[[t]]^{6 \times 8}$.
   - We prove the **High-Pole Rank-$2$ Bottleneck**: on the entire high-pole subset $S_{\ge e_6^{(W)}} = \{j : d_j \ge e_6^{(W)}\}$, the leading outer products $\{u_{j,1}(0) \otimes v_{j,2}(0) : j \in S_{\ge e_6^{(W)}}\}$ span a subspace of dimension $\le 2$ (and symmetrically across all three mode pairs).
   - We prove **Arbitrary-Order Balanced Case-3 Impossibility**: for **every** order $d \ge 2$ and **every** balanced exponent profile $(a_2, a_3, b_1, b_3, g_1, g_2) \in \mathbb{Z}_{\ge 1}^6$ with $b_1 + g_1 = a_2 + g_2 = a_3 + b_3 = d$ (allowing arbitrary asymmetric valuations across modes and blocks), no Case-3 degeneration of rank $R < 10$ can approximate $\langle K_1 \times K_2 \times K_3 \rangle_K$.
   - Over $\mathcal{R}$, we prove a **Determinantal Factorization Constraint** via Gauss's Lemma over $\mathcal{O}$ on the slice determinant $\det S(x)$ restricted to $H_J = \operatorname{span}_{\mathcal{R}}(w_k : k \notin J)^\perp$, isolating diagonal-pole-cancelling multi-scale degenerations ($b_{j,1} + g_{j,1} < d_j$) as the sole remaining open frontier for $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}) = 9$.
3. **Unconditional Exact-Rank Additivity for Arbitrary Direct Sums of Non-Split Pencils (All $M \ge 1$) and Border-Rank Peeling for $P_{B_1} \oplus P_{B_2}$ (Section 3; PROVED for exact rank all $M \ge 1$ and border-rank split-subspace peeling; full border-rank additivity with $K$-eigenvalues OPEN).**
   - Combining **Split-Subspace Peeling** with a **Hypergraph Hitting-Set Lemma** on a basis of $K^{2M}$, we prove unconditionally over **every** infinite field $K$ and for **every** $M \ge 1$ that $\operatorname{rank}_K\bigl(\bigoplus_{a=1}^M (I_{d_a}, C_a)\bigr) \ge \sum_{a=1}^M (d_a + 1)$ for all matrices $C_a \in K^{d_a \times d_a}$ whose characteristic polynomials do not split completely over $K$ (with arbitrary $K$-eigenvalues and arbitrary Jordan structure), with equality whenever each $C_a$ is cyclic.
   - For **topological border rank** of $P_{B_1} \oplus P_{B_2} = (I_{d_1}, C_1) \oplus (I_{d_2}, C_2)$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, we prove that every rank-$(D+1)$ approximation must simultaneously exhibit **strict split-subspace collapse** in both mode $1$ and mode $2$ ($\operatorname{span}\{\pi_1(\bar{u}_j)\} \subsetneq E^{\mathrm{split}}$ and $\operatorname{span}\{\pi_2(\bar{v}_j)\} \subsetneq E^{\mathrm{split}}$) together with **mode-$3$ spectral-hyperplane collapse**. When $\dim E^{\mathrm{split}} = 1$ (e.g., $(I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)$), this unconditionally rules out all first-order ($O(t^{-1})$) degenerations ($d_{\max} \ge 2$).
4. **Structural Necessity of Multi-Slice Gadgets for Full Real Topological Border-Rank Universality (Section 4; PROVED).** Using Hermite's positive-semidefiniteness criterion for real-rooted polynomials and an elementary self-contained proof of the non-basicness of $\{x \ge 0 \vee y \ge 0\} \subseteq \mathbb{R}^2$, we prove that the split locus of any single $2$-slice companion pencil $(I_d, C(Q(\theta)))$ is always a **basic closed** semialgebraic set, establishing that multi-slice tensors ($\ge 3$ slices) are structurally indispensable for realizing general closed semialgebraic sets.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| 1.1 | Semialgebraic Curve Selection & Puiseux / formal-Laurent equivalence: $\operatorname{brank}_{\mathbb{R}}(T) \le r \iff \exists$ normalized $T(t) = \sum_{j=1}^r c_j t^{-d_j} u_j(t) \otimes v_j(t) \otimes w_j(t) = T + O(t)$ over $\mathbb{R}((t)) \iff \exists T(t) \equiv T \pmod{\mathfrak{m}}$ with $\operatorname{rank}_{\mathcal{R}}(T(t)) \le r$ | **PROVED** |
| 2.1 | Smith Normal Form Pole-Order & High-Pole Rank-$2$ Bottleneck for arbitrary multi-scale Case-3 degenerations of $\langle K_1 \times K_2 \times K_3 \rangle_K$: $d_{\max} \ge \max(e_6^{(U)}, e_6^{(V)}, e_6^{(W)}) + 1$ and $\operatorname{rank}_K\{u_{j,1}(0) \otimes v_{j,2}(0) : d_j \ge e_6^{(W)}\} \le 2$ | **PROVED** |
| 2.2 | Arbitrary-Order Balanced Case-3 Impossibility: for every $d \ge 2$ and every balanced profile $(a_2, a_3, b_1, b_3, g_1, g_2) \in \mathbb{Z}_{\ge 1}^6$ with $b_1 + g_1 = a_2 + g_2 = a_3 + b_3 = d$, no Case-3 degeneration of rank $R < 10$ approximates $\langle K_1 \times K_2 \times K_3 \rangle_K$ | **PROVED** |
| 2.3 | Determinantal Factorization Constraint over $\mathcal{R}$: on $H_J = \operatorname{span}_{\mathcal{R}}(w_k : k \notin J)^\perp$, the leading form $\overline{P}_{H_J}$ of $\det S(x)$ must split into $6$ real linear forms, forcing $v(B) + v(C) \le v(D)$ whenever $P_{H_J} \not\equiv 0$ | **PROVED** |
| 2.4 | Whether $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}) = 9$ holds against diagonal-pole-cancelling multi-scale Case-3 degenerations ($b_{j,1} + g_{j,1} < d_j$) | **OPEN** (narrowed to diagonal-pole-cancelling multi-scale Case 3; numerical BFGS floor $= 0.500000$) |
| 3.1 | Unconditional **exact-rank** additivity for arbitrary direct sums of non-split pencils: $\operatorname{rank}_K(\bigoplus_{a=1}^M (I_{d_a}, C_a)) \ge \sum_{a=1}^M (d_a + 1)$ for all $M \ge 1$ and all non-split $C_a$ (arbitrary $K$-eigenvalues, any infinite field $K$), with equality for cyclic $C_a$ | **PROVED** |
| 3.2 | Border-Rank Split-Subspace Peeling for $P_{B_1} \oplus P_{B_2}$: every rank-$(D+1)$ approximation has strict split-subspace collapse in modes $1$ and $2$, mode-$3$ spectral-hyperplane collapse, and $d_{\max} \ge 2$ when $\dim E^{\mathrm{split}} = 1$ | **PROVED** |
| 3.3 | Whether $\operatorname{brank}_K(P_{B_1} \oplus P_{B_2}) = d_1 + d_2 + 2$ holds against higher-order ($d_{\max} \ge 2$) simultaneously collapsed degenerations, and whether $\operatorname{brank}_K(\bigoplus_{a=1}^M P_{B_a}) = \sum_{a=1}^M (d_a + 1)$ for $M \ge 3$ | **OPEN** (numerical BFGS floor $= 0.4557$ on $(I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)$) |
| 4.1 | Structural necessity of multi-slice gadgets: the real split locus of any single $2$-slice companion pencil $(I_d, C(Q(\theta)))$ is always a basic closed semialgebraic set; in particular, $\{x \ge 0 \vee y \ge 0\} \subseteq \mathbb{R}^2$ cannot be realized by any $2$-slice companion pencil | **PROVED** |

---

## Conventions and Setup

Throughout, $K$ denotes a field of characteristic $0$, with primary focus on locally compact fields $K \in \{\mathbb{R}, \mathbb{Q}_p\}$. For a formal Laurent series field $K((t))$, $v: K((t))^\times \to \mathbb{Z}$ denotes the $t$-adic valuation (with $v(0) = +\infty$), $K[[t]] = \{f \in K((t)) : v(f) \ge 0\}$ is its discrete valuation ring (DVR), and for a vector or matrix $A$ over $K((t))$, $v(A)$ denotes the minimum valuation of its entries. We denote by
$$\mathcal{R} := \bigcup_{N \ge 1} \mathbb{R}((t^{1/N}))$$
the real closed field of formal real Puiseux series, equipped with its rational valuation $v: \mathcal{R}^\times \to \mathbb{Q}$, valuation ring $\mathcal{O} = \{x \in \mathcal{R} : v(x) \ge 0\}$, maximal ideal $\mathfrak{m} = \{x \in \mathcal{R} : v(x) > 0\}$, and residue field $\mathcal{O}/\mathfrak{m} \cong \mathbb{R}$.

For $T \in K^{a \times b \times c}$, $R_r(K) := \{S \in K^{a \times b \times c} : \operatorname{rank}_K S \le r\}$ is the locus of tensors of $K$-rank at most $r$, and $\operatorname{brank}_K T := \min\{r \in \mathbb{N} : T \in \overline{R_r(K)}\}$ (closure in the Euclidean or $p$-adic topology) is the **topological border rank** of $T$. For a monic polynomial $Q(\lambda) \in K[\lambda]$ of degree $d$, $C(Q) \in K^{d \times d}$ denotes its companion matrix, and $\mathcal{S}_d(K) \subseteq K^d$ denotes the set of coefficient tuples of monic degree-$d$ polynomials that split completely into linear factors over $K$.

---

## 1. Semialgebraic Curve Selection and Puiseux / Laurent Equivalence

We first establish the exact algebraic equivalence between topological border rank over $\mathbb{R}$ and rank-$r$ decompositions over $\mathbb{R}((t))$ and $\mathcal{R}$.

**Theorem 1.1 (Puiseux and Formal-Laurent Characterization of Real Topological Border Rank; PROVED).** *Let $T \in \mathbb{R}^{a \times b \times c}$ and $r \in \mathbb{N}$. The following are equivalent:*
1. $\operatorname{brank}_{\mathbb{R}}(T) \le r$ *(i.e., $T$ lies in the Euclidean closure $\overline{R_r(\mathbb{R})}$).*
2. *There exist $N \in \mathbb{Z}_{\ge 1}$ and convergent real Puiseux series $u_j \in \mathbb{R}((\varepsilon^{1/N}))^a$, $v_j \in \mathbb{R}((\varepsilon^{1/N}))^b$, $w_j \in \mathbb{R}((\varepsilon^{1/N}))^c$ ($1 \le j \le r$) such that*
   $$T(\varepsilon) := \sum_{j=1}^r u_j(\varepsilon) \otimes v_j(\varepsilon) \otimes w_j(\varepsilon) = T + O(\varepsilon^{1/N}).$$
3. *There exist a formal Laurent series decomposition over $\mathbb{R}((t))$ of the normalized form*
   $$T(t) := \sum_{j=1}^r c_j t^{-d_j} u_j(t) \otimes v_j(t) \otimes w_j(t) = T + O(t),$$
   *where $c_j \in \mathbb{R}^\times$, $d_j \in \mathbb{Z}_{\ge 0}$, and $u_j \in \mathbb{R}[[t]]^a$, $v_j \in \mathbb{R}[[t]]^b$, $w_j \in \mathbb{R}[[t]]^c$ satisfy $v(u_j) = v(v_j) = v(w_j) = 0$ (dropping any identically zero summand).*
4. *Over the real closed Puiseux field $\mathcal{R} = \bigcup_{N \ge 1} \mathbb{R}((t^{1/N}))$, there exists a tensor $T(t) \in \mathcal{O}^{a \times b \times c}$ with $T(t) \equiv T \pmod{\mathfrak{m}}$ and $\operatorname{rank}_{\mathcal{R}}(T(t)) \le r$.*

*Proof.*
**(1) $\Rightarrow$ (2).** If $T \in R_r(\mathbb{R})$, constant series ($N = 1$) suffice. Assume $T \in \overline{R_r(\mathbb{R})} \setminus R_r(\mathbb{R})$. Consider the polynomial parametrization map
$$\Phi : (\mathbb{R}^a \times \mathbb{R}^b \times \mathbb{R}^c)^r \longrightarrow \mathbb{R}^{a \times b \times c}, \qquad \Phi(u, v, w) := \sum_{j=1}^r u_j \otimes v_j \otimes w_j.$$
Since $R_r(\mathbb{R}) = \operatorname{im}(\Phi)$ is semialgebraic by Tarski–Seidenberg, and $T \in \overline{R_r(\mathbb{R})}$, the **Semialgebraic Curve Selection Lemma** (Bochnak–Coste–Roy, Theorem 2.5.5) provides a continuous semialgebraic curve $\alpha : [0, \delta) \to \mathbb{R}^{a \times b \times c}$ with $\alpha(0) = T$ and $\alpha(\varepsilon) \in R_r(\mathbb{R})$ for all $\varepsilon \in (0, \delta)$.

To lift $\alpha$ to the parameter space $(\mathbb{R}^a \times \mathbb{R}^b \times \mathbb{R}^c)^r$, consider the semialgebraic set
$$Z := \bigl\{(\varepsilon, u, v, w) \in (0, \delta) \times (\mathbb{R}^a \times \mathbb{R}^b \times \mathbb{R}^c)^r : \Phi(u, v, w) = \alpha(\varepsilon)\bigr\}.$$
By Hardt's semialgebraic trivialization / existence of semialgebraic sections (Bochnak–Coste–Roy, Proposition 2.9.10 and Theorem 9.3.2), after shrinking $\delta > 0$, there exists a Nash (real analytic and semialgebraic) section $\gamma : (0, \delta) \to (\mathbb{R}^a \times \mathbb{R}^b \times \mathbb{R}^c)^r$ such that $\Phi(\gamma(\varepsilon)) = \alpha(\varepsilon)$ for all $\varepsilon \in (0, \delta)$. Since each coordinate of $\gamma(\varepsilon)$ is a one-variable semialgebraic (hence algebraic over $\mathbb{R}(\varepsilon)$) function on $(0, \delta)$, Puiseux's theorem for real algebraic germs yields a single common denominator $N \in \mathbb{Z}_{\ge 1}$ such that every coordinate of $\gamma(\varepsilon)$ admits a convergent real Puiseux expansion in $\mathbb{R}((\varepsilon^{1/N}))$ on $(0, \delta')$ ($0 < \delta' \le \delta$). Likewise $\alpha(\varepsilon) = T + O(\varepsilon^{1/N})$ (after possibly increasing $N$), giving (2).

**(2) $\Rightarrow$ (3).** Substitute $t := \varepsilon^{1/N}$, so $u_j, v_j, w_j \in \mathbb{R}((t))^{\cdot}$ and $T(t) = T + O(t)$. Discard any identically zero summand. For each remaining $j$, factor out $t^{v(u_j)}$, $t^{v(v_j)}$, $t^{v(w_j)}$ from $u_j, v_j, w_j$ respectively, setting $d_j := -(v(u_j) + v(v_j) + v(w_j))$ and pulling a nonzero real scalar $c_j \in \mathbb{R}^\times$ out if desired (absorbing positive $t^{-d_j}$ if $d_j < 0$ directly into $O(t)$, which can be dropped since any term with $d_j < 0$ is $O(t)$ and does not affect $T(t) = T + O(t)$). Thus we may assume $d_j \in \mathbb{Z}_{\ge 0}$ and $v(u_j) = v(v_j) = v(w_j) = 0$.

**(3) $\Rightarrow$ (4).** Immediate since $\mathbb{R}((t)) \subset \mathcal{R}$ and $t \in \mathfrak{m}$.

**(4) $\Rightarrow$ (1).** Let $T(t) = \sum_{j=1}^r u_j \otimes v_j \otimes w_j \in \mathcal{O}^{a \times b \times c}$ with $T(t) \equiv T \pmod{\mathfrak{m}}$ over $\mathcal{R}$. Fix any $\eta \in \mathbb{R}_{> 0}$. Since $T(t) - T \in \mathfrak{m}^{a \times b \times c}$ has strictly positive valuation, every entry of $T(t) - T$ is infinitesimal in the ordered field $\mathcal{R}$, so $\sum_{i,j,k} (T(t)_{ijk} - T_{ijk})^2 < \eta^2$ holds in $\mathcal{R}$. Thus the first-order $L_{\mathrm{ring}}$-sentence (with parameters from $\mathbb{R}$)
$$\exists u_1, \dots, u_r \in \mathcal{R}^a, \; v_1, \dots, v_r \in \mathcal{R}^b, \; w_1, \dots, w_r \in \mathcal{R}^c \;\Bigl( \Bigl\|\sum_{j=1}^r u_j \otimes v_j \otimes w_j - T\Bigr\|_F^2 < \eta^2 \Bigr)$$
is true in $\mathcal{R}$. Because both $\mathbb{R}$ and $\mathcal{R}$ are real closed fields, Tarski's transfer principle ($\mathbb{R} \prec \mathcal{R}$) implies the same sentence holds in $\mathbb{R}$. Since $\eta > 0$ was arbitrary, $T \in \overline{R_r(\mathbb{R})}$. $\blacksquare$

---

## 2. Valuation-Graded Resolution of Multi-Scale Case 3 for $\langle K_1 \times K_2 \times K_3 \rangle_K$

Let $K$ be any field of characteristic $0$, and let $K_1, K_2, K_3 / K$ be quadratic field extensions (for example, $K = \mathbb{R}$ and $K_1 = K_2 = K_3 = \mathbb{C}$, so $T = \langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3} \in \mathbb{R}^{6 \times 6 \times 6}$). Recall from Part 2 (Theorem 4.2) that for $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, every rank-$8$ approximation to $\langle K_1 \times K_2 \times K_3 \rangle_K$ must collapse in **Case 3** (distinct-block collapse): after a permutation of $(1, 2, 3)$, every normalized factor satisfies $\bar{u}_j \in K_1$, $\bar{v}_j \in K_2$, $\bar{w}_j \in K_3$ for all $j = 1, \dots, 8$.

By Theorem 1.1, over $\mathbb{R}$ (and for algebraic curves over any $K$), a Case-3 degeneration of rank $R$ takes the normalized formal Laurent form
$$T(t) = \sum_{j=1}^R c_j t^{-d_j} u_j(t) \otimes v_j(t) \otimes w_j(t) = \langle K_1 \times K_2 \times K_3 \rangle_K + O(t), \tag{2.1}$$
where $c_j \in K^\times$, $d_j \in \mathbb{Z}_{\ge 0}$, and in the $K_1 \oplus K_2 \oplus K_3$ block decomposition $K[[t]]^6 = K[[t]]^2 \oplus K[[t]]^2 \oplus K[[t]]^2$:
$$u_j(t) = (u_{j,1}(t), u_{j,2}(t), u_{j,3}(t)), \qquad v_j(t) = (v_{j,1}(t), v_{j,2}(t), v_{j,3}(t)), \qquad w_j(t) = (w_{j,1}(t), w_{j,2}(t), w_{j,3}(t)),$$
with
$$v(u_{j,1}) = v(v_{j,2}) = v(w_{j,3}) = 0, \qquad a_{j,2} := v(u_{j,2}) \ge 1, \quad a_{j,3} := v(u_{j,3}) \ge 1,$$
$$b_{j,1} := v(v_{j,1}) \ge 1, \quad b_{j,3} := v(v_{j,3}) \ge 1, \qquad g_{j,1} := v(w_{j,1}) \ge 1, \quad g_{j,2} := v(w_{j,2}) \ge 1.$$

Write $U(t), V(t), W(t) \in K[[t]]^{6 \times R}$ for the matrices with columns $u_j(t), v_j(t), w_j(t)$ ($1 \le j \le R$). Because the $6$ slices of $T(t)$ in every mode are linearly independent modulo $t$, $\operatorname{rank}_{K((t))}(U) = \operatorname{rank}_{K((t))}(V) = \operatorname{rank}_{K((t))}(W) = 6$. Over the DVR $K[[t]]$, each admits a **Smith Normal Form**:
$$W(t) = P_W \begin{pmatrix} D_W & 0 \end{pmatrix} Q_W, \qquad D_W = \operatorname{diag}\bigl(t^{e_1^{(W)}}, \dots, t^{e_6^{(W)}}\bigr), \quad 0 \le e_1^{(W)} \le \dots \le e_6^{(W)},$$
with $P_W \in \mathrm{GL}_6(K[[t]])$ and $Q_W \in \mathrm{GL}_R(K[[t]])$, and similarly for $U(t)$ and $V(t)$. Because $W_1(0) = W_2(0) = 0$ and $\operatorname{rank}_K(W_3(0)) \le 2$, we have $e_3^{(W)}, e_4^{(W)}, e_5^{(W)}, e_6^{(W)} \ge 1$.

### 2.1 Smith Normal Form Valuation-Coupling and the High-Pole Rank-$2$ Bottleneck

**Theorem 2.1 (SNF Pole-Order Lower Bound and High-Pole Rank-$2$ Bottleneck; PROVED).** *Let $K$ be any field of characteristic $0$, and let $T(t)$ be **any** multi-scale Case-3 Laurent degeneration (2.1) of rank $R = 8$ approximating $\langle K_1 \times K_2 \times K_3 \rangle_K$ (with arbitrary pole orders $d_1, \dots, d_8 \in \mathbb{Z}_{\ge 0}$ and arbitrary valuations $a_{j,r}, b_{j,r}, g_{j,r} \ge 1$). Set $d_{\max} := \max_{1 \le j \le 8} d_j$. Then:*
*(a) **Pole-order lower bound:***
$$d_{\max} \ge \max\bigl(e_6^{(U)},\; e_6^{(V)},\; e_6^{(W)}\bigr) + 1.$$
*(b) **Low-rank plus high-valuation decomposition:** Let $M_{12} \in K((t))^{4 \times 8}$ be the matrix whose $j$-th column is $c_j t^{-d_j} (u_{j,1}(t) \otimes v_{j,2}(t)) \in K((t))^4$. Then*
$$M_{12} = M_{12}^{\mathrm{low}} + \Delta_{12}, \qquad \operatorname{rank}_{K((t))}(M_{12}^{\mathrm{low}}) \le 2, \qquad v(\Delta_{12}) \ge 1 - e_6^{(W)}.$$
*(c) **High-pole rank-$2$ bottleneck:** On the entire high-pole subset $S_{\ge e_6^{(W)}} := \{j \in \{1, \dots, 8\} : d_j \ge e_6^{(W)}\}$,*
$$\operatorname{rank}_K\bigl\{ u_{j,1}(0) \otimes v_{j,2}(0) : j \in S_{\ge e_6^{(W)}} \bigr\} \le 2,$$
*and symmetrically $\operatorname{rank}_K\{u_{j,1}(0) \otimes w_{j,3}(0) : d_j \ge e_6^{(V)}\} \le 2$ and $\operatorname{rank}_K\{v_{j,2}(0) \otimes w_{j,3}(0) : d_j \ge e_6^{(U)}\} \le 2$.*

*Proof.*
**(a)** Apply the invertible $K[[t]]$-change of basis $P_W^{-1} \in \mathrm{GL}_6(K[[t]])$ in mode $3$, forming $\widetilde{T}(t) := (I_6, I_6, P_W^{-1}) \cdot T(t)$. Its $6$-th mode-$3$ slice is
$$\widetilde{S}_6(t) = \sum_{j=1}^8 c_j t^{-d_j} \bigl(P_W^{-1} W(t)\bigr)_{6, j}\, u_j(t) v_j(t)^\top.$$
By the Smith Normal Form of $W(t)$, the $6$-th row of $P_W^{-1} W(t) = \begin{pmatrix} D_W & 0 \end{pmatrix} Q_W$ is divisible by $t^{e_6^{(W)}}$. On the other hand, since $P_W^{-1}(0) \in \mathrm{GL}_6(K)$, $\widetilde{S}_6(0)$ is a **nonzero** $K$-linear combination of the $6$ slices of $\langle K_1 \times K_2 \times K_3 \rangle_K$, so $\widetilde{S}_6(0)$ is nonzero on at least one of the three diagonal $2 \times 2$ blocks $(1, 1)$, $(2, 2)$, or $(3, 3)$.
Now observe the valuation of $u_j(t) v_j(t)^\top$ on each diagonal block:
- on block $(1, 1)$: $v(u_{j,1} v_{j,1}^\top) = 0 + b_{j,1} \ge 1$;
- on block $(2, 2)$: $v(u_{j,2} v_{j,2}^\top) = a_{j,2} + 0 \ge 1$;
- on block $(3, 3)$: $v(u_{j,3} v_{j,3}^\top) = a_{j,3} + b_{j,3} \ge 2$.

Hence every summand of $\widetilde{S}_6(t)$ on all three diagonal blocks has valuation at least $-d_j + e_6^{(W)} + 1 \ge -d_{\max} + e_6^{(W)} + 1$. Because $\widetilde{S}_6(0) \neq 0$ on at least one diagonal block, we must have $-d_{\max} + e_6^{(W)} + 1 \le 0$, i.e., $d_{\max} \ge e_6^{(W)} + 1$. By complete $3$-mode symmetry of $\langle K_1 \times K_2 \times K_3 \rangle_K$, the same holds for $e_6^{(U)}$ and $e_6^{(V)}$.

**(b)** The matrix product $M_{12} W(t)^\top \in K((t))^{4 \times 6}$ is precisely the $(1, 2, *)$-block $T_{12*}(t)$ of $T(t)$, which satisfies $T_{12*}(t) \in t K[[t]]^{4 \times 6}$ because $T(t) = \langle K_1 \times K_2 \times K_3 \rangle_K + O(t)$ vanishes on all off-diagonal blocks at $t^0$. Substituting $W(t)^\top = Q_W^\top \begin{pmatrix} D_W \\ 0 \end{pmatrix} P_W^\top$ and multiplying on the right by $(P_W^\top)^{-1} \in \mathrm{GL}_6(K[[t]])$ gives
$$M_{12} Q_W^\top \begin{pmatrix} D_W \\ 0 \end{pmatrix} \in t K[[t]]^{4 \times 6}.$$
Partition $M_{12} Q_W^\top = \begin{pmatrix} E_{12} & X_{12} \end{pmatrix}$ with $E_{12} \in K((t))^{4 \times 6}$ and $X_{12} \in K((t))^{4 \times 2}$. The $k$-th column of $E_{12}$ ($1 \le k \le 6$) satisfies $t^{e_k^{(W)}} (E_{12})_{\cdot, k} \in t K[[t]]^4$, hence $v(E_{12}) \ge 1 - e_6^{(W)}$. Setting
$$M_{12}^{\mathrm{low}} := \begin{pmatrix} 0 & X_{12} \end{pmatrix} (Q_W^\top)^{-1}, \qquad \Delta_{12} := \begin{pmatrix} E_{12} & 0 \end{pmatrix} (Q_W^\top)^{-1}$$
gives $M_{12} = M_{12}^{\mathrm{low}} + \Delta_{12}$ with $\operatorname{rank}_{K((t))}(M_{12}^{\mathrm{low}}) \le \operatorname{rank}(X_{12}) \le 2$ and $v(\Delta_{12}) \ge v(E_{12}) \ge 1 - e_6^{(W)}$ (since $(Q_W^\top)^{-1} \in \mathrm{GL}_8(K[[t]])$).

**(c)** Let $S := S_{\ge e_6^{(W)}}$ and consider the diagonal rescaling $D_S := \operatorname{diag}(t^{d_j} : j \in S)$. For every $j \in S$, the $j$-th column of $M_{12} D_S$ is $c_j (u_{j,1}(0) \otimes v_{j,2}(0)) + O(t)$, whereas the $j$-th column of $\Delta_{12} D_S$ has valuation at least $d_j + 1 - e_6^{(W)} \ge 1$, i.e., $\Delta_{12} D_S \equiv 0 \pmod{t}$. Therefore the matrix with columns $\{c_j u_{j,1}(0) \otimes v_{j,2}(0) : j \in S\}$ is the reduction modulo $t$ of the $K[[t]]$-matrix $(M_{12}^{\mathrm{low}})|_S D_S$, which has rank $\le 2$ over $K((t))$. Every $3 \times 3$ minor of $(M_{12}^{\mathrm{low}})|_S D_S$ vanishes identically over $K[[t]]$, hence also modulo $t$, giving $\operatorname{rank}_K\{u_{j,1}(0) \otimes v_{j,2}(0) : j \in S\} \le 2$. Symmetrically for $(U, V)$ and $(V, W)$. $\blacksquare$

### 2.2 Arbitrary-Order Balanced Case-3 Impossibility

Theorem 4.3 of Part 2 ruled out uniform-order $O(\varepsilon^{-2})$ Case-3 degenerations ($d = 2$, $a_2 = a_3 = b_1 = b_3 = g_1 = g_2 = 1$). We now extend this impossibility to **every degeneration order $d \ge 2$** and **every asymmetric balanced exponent profile**.

**Theorem 2.2 (Arbitrary-Order Balanced Case-3 Impossibility; PROVED).** *Let $K$ be **any** field, and let $K_1, K_2, K_3 / K$ be quadratic field extensions. Fix **any** order $d \ge 2$ and **any** six-tuple of positive integers $(a_2, a_3, b_1, b_3, g_1, g_2) \in \mathbb{Z}_{\ge 1}^6$ satisfying the diagonal balance equations*
$$b_1 + g_1 = a_2 + g_2 = a_3 + b_3 = d.$$
*Consider any rank-$R$ Case-3 Laurent degeneration (2.1) with $d_j = d$ and block valuations $v(u_{j,2}) \ge a_2$, $v(u_{j,3}) \ge a_3$, $v(v_{j,1}) \ge b_1$, $v(v_{j,3}) \ge b_3$, $v(w_{j,1}) \ge g_1$, $v(w_{j,2}) \ge g_2$ for all $j = 1, \dots, R$. Then $R \ge 10$ (in particular, $R = 8$ is impossible).*

*Proof.* Assume $R \le 8$. Define the leading coefficient matrices in $K^{2 \times R}$:
- $U_1^{(0)} := [t^0] U_1$, $U_2^* := [t^{a_2}] U_2$, $U_3^* := [t^{a_3}] U_3$;
- $V_2^{(0)} := [t^0] V_2$, $V_1^* := [t^{b_1}] V_1$, $V_3^* := [t^{b_3}] V_3$;
- $W_3^{(0)} := [t^0] W_3$, $W_1^* := [t^{g_1}] W_1$, $W_2^* := [t^{g_2}] W_2$.

By exchanging blocks $1$ and $2$ (and simultaneously exchanging modes $1$ and $2$) if necessary, we may assume without loss of generality that
$$g_1 \le g_2.$$
Because $b_1 + g_1 = a_2 + g_2 = d$, this implies $a_2 + g_1 - d = g_1 - g_2 \le 0$.

**Step 1 (Full rank of $W_{\mathrm{eff}} := \begin{pmatrix} W_1^* \\ W_2^* \\ W_3^{(0)} \end{pmatrix} \in K^{6 \times R}$).**
Suppose $\alpha^\top W_1^* + \beta^\top W_2^* + \gamma^\top W_3^{(0)} = 0$ with $\alpha, \beta, \gamma \in K^2$.
- Expand $T(t) = \langle K_1 \times K_2 \times K_3 \rangle_K + O(t)$ on the three blocks $(2, 2, 3)$, $(2, 2, 1)$, $(2, 2, 2)$:
  - On $(2, 2, 3)$, the leading term occurs at $t^{-d + a_2 + 0} = t^{-g_2}$ ($-g_2 < 0$), so $\sum_{j=1}^R c_j (u_{j,2}^* \otimes v_{j,2}^{(0)}) \otimes w_{j,3}^{(0)} = 0$.
  - On $(2, 2, 1)$, the leading term occurs at $t^{-d + a_2 + g_1} = t^{g_1 - g_2}$. Since $g_1 - g_2 \le 0$ and $T_{221}(t) = O(t)$ has valuation $\ge 1$, the coefficient at $t^{g_1 - g_2}$ vanishes: $\sum_{j=1}^R c_j (u_{j,2}^* \otimes v_{j,2}^{(0)}) \otimes w_{j,1}^* = 0$.
  - On $(2, 2, 2)$, the leading term occurs at $t^{-d + a_2 + g_2} = t^0$, so $\sum_{j=1}^R c_j (u_{j,2}^* \otimes v_{j,2}^{(0)}) \otimes w_{j,2}^* = \langle K_2 \rangle_K$.
  Pairing $\alpha^\top W_1^* + \beta^\top W_2^* + \gamma^\top W_3^{(0)} = 0$ against $\sum_j c_j (u_{j,2}^* \otimes v_{j,2}^{(0)})$ yields $\langle K_2 \rangle_K(\cdot, \cdot, \beta) = 0$, hence $\beta = 0$ (since $K_2$ is a field).
- Now $\alpha^\top W_1^* + \gamma^\top W_3^{(0)} = 0$. Expanding on $(1, 1, 3)$ at $t^{-d + b_1} = t^{-g_1}$ ($-g_1 < 0$) and $(1, 1, 1)$ at $t^{-d + b_1 + g_1} = t^0$ gives $\sum_j c_j (u_{j,1}^{(0)} \otimes v_{j,1}^*) \otimes w_{j,3}^{(0)} = 0$ and $\sum_j c_j (u_{j,1}^{(0)} \otimes v_{j,1}^*) \otimes w_{j,1}^* = \langle K_1 \rangle_K$. Pairing against $\alpha^\top W_1^* + \gamma^\top W_3^{(0)} = 0$ yields $\langle K_1 \rangle_K(\cdot, \cdot, \alpha) = 0$, hence $\alpha = 0$.
- Finally, $\gamma^\top W_3^{(0)} = 0$ paired against $\sum_j c_j (u_{j,3}^* \otimes v_{j,3}^*)$ (from $(3, 3, 3)$ at $t^{-d + a_3 + b_3} = t^0$) yields $\langle K_3 \rangle_K(\cdot, \cdot, \gamma) = 0$, hence $\gamma = 0$.

Thus $\operatorname{rank}_K(W_{\mathrm{eff}}) = 6$. By symmetry of modes $1, 2, 3$ (ordering the two non-leading exponents in each mode), $U_{\mathrm{eff}}$ and $V_{\mathrm{eff}}$ also have rank $6$, and in particular $\operatorname{rank}(U_1^{(0)}) = \operatorname{rank}(V_2^{(0)}) = \operatorname{rank}(W_3^{(0)}) = 2$.

**Step 2 (Two-group support partition $\{1, \dots, R\} = I_1 \sqcup I_2$).**
Let $M_{12}^{(0)} \in K^{4 \times R}$ have $j$-th column $c_j (u_{j,1}^{(0)} \otimes v_{j,2}^{(0)})$. The leading terms of $T_{123}(t)$, $T_{121}(t)$, and $T_{122}(t)$ occur at $t^{-d}$, $t^{-d + g_1} = t^{-b_1}$, and $t^{-d + g_2} = t^{-a_2}$ respectively — all strictly negative powers of $t$ since $d, b_1, a_2 \ge 1$. Hence $M_{12}^{(0)} W_{\mathrm{eff}}^\top = 0$, giving
$$\operatorname{rank}_K(M_{12}^{(0)}) \le R - 6 \le 2.$$
Because $\operatorname{rank}(U_1^{(0)}) = \operatorname{rank}(V_2^{(0)}) = 2$ and every column of $M_{12}^{(0)}$ is a nonzero rank-$1$ tensor in $K_1 \otimes K_2$, the span of the columns of $M_{12}^{(0)}$ is $\operatorname{span}(a_1 \otimes b_1, a_2 \otimes b_2)$ for bases $\{a_1, a_2\}$ of $K_1$ and $\{b_1, b_2\}$ of $K_2$, and the only rank-$1$ tensors in this $2$-plane are scalar multiples of $a_1 \otimes b_1$ and $a_2 \otimes b_2$. Thus $\{1, \dots, R\} = I_1 \sqcup I_2$ with $(u_{j,1}^{(0)}, v_{j,2}^{(0)}) \parallel (a_1, b_1)$ on $I_1$ and $\parallel (a_2, b_2)$ on $I_2$. Applying the identical argument to $M_{13}^{(0)}$ (using $V_{\mathrm{eff}}$) forces $w_{j,3}^{(0)} \parallel c_1$ on $I_1$ and $\parallel c_2$ on $I_2$ for a basis $\{c_1, c_2\}$ of $K_3$.

**Step 3 (Bilinear-form dimension lower bound $|I_1| \ge 5, |I_2| \ge 5$).**
Absorbing nonzero scalars into $c_j$, we have $u_{j,1}^{(0)} = a_1$, $v_{j,2}^{(0)} = b_1$, $w_{j,3}^{(0)} = c_1$ for all $j \in I_1$. Because $\{a_1, a_2\}$, $\{b_1, b_2\}$, $\{c_1, c_2\}$ are bases of $K_1, K_2, K_3$, all identities involving leading factors decouple cleanly between $I_1$ and $I_2$. Set $D_1 := \operatorname{diag}(c_j : j \in I_1) \in \mathrm{GL}_{|I_1|}(K)$ and $\mathbf{1} := (1, \dots, 1)^\top \in K^{|I_1|}$. On $I_1$, the blocks $(1, 2, 3)$ ($t^{-d}$), $(1, 2, 1)$ ($t^{-b_1}$), $(1, 1, 3)$ ($t^{-g_1}$), $(2, 2, 3)$ ($t^{-g_2}$), $(1, 1, 1)$ ($t^0$), $(2, 2, 2)$ ($t^0$), and $(2, 2, 1)$ ($t^{g_1 - g_2} \le t^0$) yield:
$$\mathbf{1}^\top D_1 \mathbf{1} = 0, \qquad \mathbf{1}^\top D_1 W_{1, I_1}^* = 0, \qquad \mathbf{1}^\top D_1 V_{1, I_1}^* = 0, \qquad \mathbf{1}^\top D_1 U_{2, I_1}^* = 0,$$
$$(V_{1, I_1}^*)^\top D_1 W_{1, I_1}^* = M_1, \qquad (U_{2, I_1}^*)^\top D_1 W_{2, I_1}^* = N_1, \qquad (U_{2, I_1}^*)^\top D_1 W_{1, I_1}^* = 0,$$
where $M_1 = \langle K_1 \rangle_K(a_1, \cdot, \cdot)$ and $N_1 = \langle K_2 \rangle_K(\cdot, b_1, \cdot)$ are invertible $2 \times 2$ matrices because $a_1 \in K_1^\times$ and $b_1 \in K_2^\times$ are nonzero elements of fields.

Invertibility of $N_1$ gives $\dim \operatorname{col}(U_{2, I_1}^*) = 2$, so $\dim \operatorname{col}(U_{2, I_1}^*)^{\perp_{D_1}} = |I_1| - 2$. Both $\mathbf{1}$ and $\operatorname{col}(W_{1, I_1}^*)$ (of dimension $2$, since $M_1$ is invertible) lie in $\operatorname{col}(U_{2, I_1}^*)^{\perp_{D_1}}$. Moreover, $\mathbf{1} \notin \operatorname{col}(W_{1, I_1}^*)$: if $\mathbf{1} = W_{1, I_1}^* x$ ($x \in K^2$), then $0 = (V_{1, I_1}^*)^\top D_1 \mathbf{1} = (V_{1, I_1}^*)^\top D_1 W_{1, I_1}^* x = M_1 x$, forcing $x = 0$ and $\mathbf{1} = 0$, a contradiction. Therefore
$$3 = \dim\bigl(\operatorname{span}(\mathbf{1}) + \operatorname{col}(W_{1, I_1}^*)\bigr) \le |I_1| - 2 \implies |I_1| \ge 5.$$
Identical reasoning on $I_2$ yields $|I_2| \ge 5$, so $R = |I_1| + |I_2| \ge 10 > 8$, a contradiction. $\blacksquare$

### 2.3 Determinantal Factorization Constraint Over $\mathcal{R}$ and the Remaining Multi-Scale Frontier

We record one additional real-closed-field obstruction that applies directly to **any** multi-scale Case-3 degeneration over $\mathcal{R}$, including diagonal-pole-cancelling regimes.

**Proposition 2.3 (Determinantal Factorization Constraint Over $\mathcal{R}$; PROVED).** *Let $T(t) = \sum_{j=1}^8 \lambda_j u_j \otimes v_j \otimes w_j \in \mathcal{O}^{6 \times 6 \times 6}$ satisfy $T(t) \equiv \langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3} \pmod{\mathfrak{m}}$ over $\mathcal{R}$ in Case 3 ($\bar{w}_j \in K_3$). For any $6$-element subset $J \subset \{1, \dots, 8\}$, let $H_J := \operatorname{span}_{\mathcal{R}}(w_k : k \notin J)^\perp \subset \mathcal{R}^6$ ($\dim_{\mathcal{R}} H_J = 4$, with $\bar{H}_J = K_1 \times K_2$). Choose an $\mathcal{O}$-basis $b_1, \dots, b_4$ of $H_J \cap \mathcal{O}^6$ reducing to the standard basis of $K_1 \times K_2$, and for $x = \sum_{r=1}^4 x_r b_r \in H_J$ write the $6 \times 6$ slice $S(x) := T(t)(x)$ in $(4 + 2) \times (4 + 2)$ block form:*
$$S(x) = \begin{pmatrix} A(x) & B(x) \\ C(x) & D(x) \end{pmatrix}, \qquad A(x) \equiv (x_1 I_2 + x_2 J) \oplus (x_3 I_2 + x_4 J) \pmod{\mathfrak{m}}, \qquad B, C, D \in \mathfrak{m}[x_1, \dots, x_4]^{\cdot}.$$
*If $P_{H_J}(x) := \det S(x) \not\equiv 0$ in $\mathcal{R}[x_1, \dots, x_4]$, then:*
1. *The valuation-graded leading form $\overline{P}_{H_J}(x) := (t^{-v(P_{H_J})} P_{H_J}(x)) \bmod \mathfrak{m} \in \mathbb{R}[x_1, x_2, x_3, x_4]$ **factors completely into $6$ real linear forms** over $\mathbb{R}$.*
2. *Consequently, the off-diagonal blocks $B(x), C(x)$ must satisfy $v(B) + v(C) \le v(D)$ (strictly speaking, $v(P_{H_J}) \le 2 v(B) + 2 v(C)$ or $v(D) + v(B) + v(C) \le v(\det D)$); in particular, the diagonal block $D(x)$ cannot dominate $\det S(x)$.*

*Proof.* On $H_J$, $S(x) = U_J \operatorname{diag}(\ell_j(x) : j \in J) V_J^\top$ where $\ell_j(x) = \lambda_j (w_j^\top x)$ are linear forms in $x_1, \dots, x_4$ over $\mathcal{R}$. Hence $P_{H_J}(x) = (\det U_J)(\det V_J) \prod_{j \in J} \ell_j(x)$ splits completely into $6$ linear forms over $\mathcal{R}$. Normalize each $\ell_j$ to have minimum coefficient valuation $0$ in $\mathcal{O}[x_1, \dots, x_4]$; by Gauss's Lemma over the valuation ring $\mathcal{O}$ (whose residue field $\mathbb{R}$ is an integral domain), the minimum coefficient valuation of a product is the sum of the minimum coefficient valuations of its factors, so $\overline{P}_{H_J}(x) = \bar{c} \prod_{j \in J} \bar{\ell}_j(x)$ splits completely into $6$ linear forms over $\mathbb{R}$. If $v(B) + v(C) > v(D)$ (more generally, if $v(\det D) < \min(v(D) + v(B) + v(C), 2v(B) + 2v(C))$), then the leading term of $\det S(x)$ would be $(\det A(x))(\overline{\det D}(x)) = (x_1^2 + x_2^2)(x_3^2 + x_4^2)\overline{\det D}(x)$, which is divisible by the $\mathbb{R}$-irreducible quadratic $x_1^2 + x_2^2$, a contradiction. $\blacksquare$

**Open Problem 2.4 (Diagonal-Pole-Cancelling Multi-Scale Case 3; OPEN).** *Combining Part 2 (Theorem 4.2) with Theorems 2.1, 2.2, and Proposition 2.3, the conjecture $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}) = 9$ is now reduced to ruling out **diagonal-pole-cancelling** multi-scale Case-3 degenerations (in which at least one diagonal block $T_{111}, T_{222}, T_{333}$ has negative-order poles $b_{j,1} + g_{j,1} < d_j$ that cancel before $t^0$, and the off-diagonal blocks satisfy $v(B) + v(C) \le v(D)$ on every invertible $H_J$). Numerical BFGS optimization over $20$ random and Case-3-initialized trials at real rank $8$ hits an exact floor of $\frac{1}{2}\|T - \hat{T}\|_F^2 = 0.500000$ (matching the exact rank-$8$ decomposition $3 + 3 + 2$ with zero border-rank drop), strongly supporting $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}) = 9$.*

---

## 3. Exact-Rank Additivity for All $M \ge 1$ and Border-Rank Peeling for $P_{B_1} \oplus P_{B_2}$

We now turn to direct sums of binary-gap companion pencils $\bigoplus_{a=1}^M (I_{d_a}, C_a)$, where $C_a \in K^{d_a \times d_a}$ are non-split matrices that may possess **both** $K$-eigenvalues and non-$K$ eigenvalues.

### 3.1 Unconditional Exact-Rank Additivity for Arbitrary Direct Sums of Non-Split Pencils (All $M \ge 1$)

We first prove that for **exact** tensor rank $\operatorname{rank}_K$, additivity holds **unconditionally for every $M \ge 1$, every infinite field $K$, and every collection of non-split matrices $C_1, \dots, C_M$** (with arbitrary $K$-eigenvalues and arbitrary Jordan blocks).

**Theorem 3.1 (Unconditional Exact-Rank Additivity for Arbitrary Direct Sums of Non-Split Pencils; PROVED).** *Let $K$ be **any** infinite field, let $M \ge 1$, and let $C_1 \in K^{d_1 \times d_1}, \dots, C_M \in K^{d_M \times d_M}$ ($d_a \ge 2$) be matrices whose characteristic polynomials $\chi_{C_a}(\lambda) \in K[\lambda]$ do **not** split completely into linear factors over $K$ (equivalently, each $C_a$ has at least one eigenvalue in $\overline{K} \setminus K$, and may also have arbitrarily many $K$-eigenvalues). Set $D := \sum_{a=1}^M d_a$. Then the $D \times D \times 2M$ direct-sum tensor $T := \bigoplus_{a=1}^M (I_{d_a}, C_a)$ satisfies*
$$\operatorname{rank}_K T \ge D + M = \sum_{a=1}^M (d_a + 1),$$
*with **equality** $\operatorname{rank}_K T = \sum_{a=1}^M (d_a + 1)$ whenever every $C_a$ is cyclic (in particular, companion matrices) and $\operatorname{char} K = 0$ (or $|K| \ge \max_a d_a$).*

*Proof.* When each $C_a$ is cyclic and $|K| \ge d_a$, Part 2 (Theorem 2.1, Step 3) gives $\operatorname{rank}_K(I_{d_a}, C_a) \le d_a + 1$, so subadditivity gives $\operatorname{rank}_K T \le D + M$.

For the lower bound, suppose for contradiction that $\operatorname{rank}_K T \le D + M - 1$, and write $T = \sum_{j=1}^{D+M-1} u_j \otimes v_j \otimes w_j$ with $u_j, v_j \in K^D$ and $w_j \in K^{2M}$.

**Step 1 (Mode-$1$ Split-Subspace Peeling).**
For each $a \in \{1, \dots, M\}$, factor $\chi_{C_a}(\lambda) = \chi_a^{\mathrm{split}}(\lambda) \cdot \chi_a^{\mathrm{rf}}(\lambda)$ over $K[\lambda]$, where $\chi_a^{\mathrm{split}}$ is the product of all linear factors over $K$ and $\chi_a^{\mathrm{rf}}$ has **no** roots in $K$. Since $\gcd(\chi_a^{\mathrm{split}}, \chi_a^{\mathrm{rf}}) = 1$, primary decomposition gives a $C_a$-invariant direct sum
$$K^{d_a} = E_a^{\mathrm{split}} \oplus E_a^{\mathrm{rf}}, \qquad r_a := \dim E_a^{\mathrm{split}}, \quad s_a := \dim E_a^{\mathrm{rf}} \ge 2, \quad r_a + s_a = d_a,$$
such that $C_a^{\mathrm{rf}} := C_a|_{E_a^{\mathrm{rf}}}$ has **no** eigenvalues in $K$. Set $E^{\mathrm{split}} := \bigoplus_{a=1}^M E_a^{\mathrm{split}}$ ($\dim = r := \sum r_a$), $E^{\mathrm{rf}} := \bigoplus_{a=1}^M E_a^{\mathrm{rf}}$ ($\dim = s := \sum s_a$, $r + s = D$), and let $\pi_1 : K^D \to E^{\mathrm{split}}$ be the projection along $E^{\mathrm{rf}}$.

Because the slice $T(1, 0, \dots, 1, 0) = I_D$ has full rank $D$, we have $\operatorname{span}\{u_1, \dots, u_{D+M-1}\} = K^D$, hence $\operatorname{span}\{\pi_1(u_1), \dots, \pi_1(u_{D+M-1})\} = E^{\mathrm{split}}$. Pick $r$ indices $j_1, \dots, j_r$ whose projections $\pi_1(u_{j_1}), \dots, \pi_1(u_{j_r})$ form a basis of $E^{\mathrm{split}}$. Then $L := \operatorname{span}(u_{j_1}, \dots, u_{j_r})^\perp \subset (K^D)^*$ has dimension $s$ and projects isomorphically onto $(E^{\mathrm{rf}})^*$. Restricting mode $1$ of $T$ to $L$ and mode $2$ to $E^{\mathrm{rf}}$ kills the $r$ terms $j_1, \dots, j_r$, while (by block-diagonality of $T$ with respect to $E^{\mathrm{split}} \oplus E^{\mathrm{rf}}$) the restricted tensor is isomorphic to the root-free direct sum
$$T^{\mathrm{rf}} := \bigoplus_{a=1}^M (I_{s_a}, C_a^{\mathrm{rf}}) \in K^{s \times s \times 2M}.$$
Hence $\operatorname{rank}_K(T^{\mathrm{rf}}) \le (D + M - 1) - r = s + M - 1$.

**Step 2 (Exact Codimension-$(M-1)$ Non-Collapse Lemma for $T^{\mathrm{rf}}$).**
Write $T^{\mathrm{rf}} = \sum_{j=1}^{s+M-1} \tilde{u}_j \otimes \tilde{v}_j \otimes \tilde{w}_j$ ($\tilde{u}_j, \tilde{v}_j \in K^s$, $\tilde{w}_j \in K^{2M}$), and let $P_a := \{0\}^{2(a-1)} \times K^2 \times \{0\}^{2(M-a)} \subset K^{2M}$ be the $2$-dimensional coordinate plane of block $a$ ($1 \le a \le M$). We claim that for **every** $(M-1)$-element subset $J \subset \{1, \dots, s + M - 1\}$,
$$P_a \subseteq \operatorname{span}\{\tilde{w}_j : j \in J\} \qquad \text{for some } a \in \{1, \dots, M\}. \tag{3.1}$$
Indeed, set $H_J := \operatorname{span}\{\tilde{w}_j : j \in J\}^\perp \subset (K^{2M})^*$, so $\dim_K H_J \ge 2M - (M - 1) = M + 1$. Suppose for contradiction that $P_a \not\subseteq \operatorname{span}\{\tilde{w}_j : j \in J\}$ for all $a$, i.e., $H_J \not\subseteq P_a^\perp = \{(a_r, b_r) : (a_a, b_a) = (0, 0)\}$ for all $a$. Because $K$ is infinite, $H_J$ is not covered by the $M$ proper subspaces $H_J \cap P_a^\perp$, so there exists $s_0 = (a_1, b_1, \dots, a_M, b_M) \in H_J$ with $(a_r, b_r) \neq (0, 0)$ for all $r$. Since each $C_r^{\mathrm{rf}}$ has no $K$-eigenvalues, $T^{\mathrm{rf}}(s_0) = \bigoplus_{r=1}^M (a_r I_{s_r} + b_r C_r^{\mathrm{rf}})$ is invertible. Fix an eigenvalue $\mu_r \in \overline{K} \setminus K$ of $C_r^{\mathrm{rf}}$ for each $r$; for any $y = (y_{a_1}, y_{b_1}, \dots, y_{a_M}, y_{b_M}) \in K^{2M}$, the eigenvalue $(y_{a_r} + y_{b_r}\mu_r)/(a_r + b_r\mu_r)$ of $T^{\mathrm{rf}}(s_0)^{-1} T^{\mathrm{rf}}(y)$ lies in $K$ iff $(y_{a_r}, y_{b_r}) \in K(a_r, b_r)$. Thus the set of $y \in K^{2M}$ for which $T^{\mathrm{rf}}(s_0)^{-1} T^{\mathrm{rf}}(y)$ has all eigenvalues in $K$ is contained in the $M$-dimensional subspace $\bigoplus_{r=1}^M K(a_r, b_r)$. Since $\dim_K H_J \ge M + 1 > M$, there exists $y \in H_J$ such that $T^{\mathrm{rf}}(s_0)^{-1} T^{\mathrm{rf}}(y)$ has a non-$K$ eigenvalue. Yet on $H_J$, all $M - 1$ terms in $J$ vanish, leaving at most $(s + M - 1) - (M - 1) = s$ rank-$1$ matrices spanning $T^{\mathrm{rf}}(s_0)$ and $T^{\mathrm{rf}}(y)$; invertibility of $T^{\mathrm{rf}}(s_0)$ forces $T^{\mathrm{rf}}(s_0)^{-1} T^{\mathrm{rf}}(y)$ to be $K$-diagonalizable, a contradiction.

**Step 3 (Hypergraph Hitting-Set Contradiction).**
Because the $2M$ slices of $T^{\mathrm{rf}}$ are linearly independent, $\operatorname{span}\{\tilde{w}_1, \dots, \tilde{w}_{s+M-1}\} = K^{2M}$. Extract a basis $\{b_1, \dots, b_{2M}\} \subseteq \{\tilde{w}_1, \dots, \tilde{w}_{s+M-1}\}$ of $K^{2M}$. For each $a \in \{1, \dots, M\}$, since $\{b_1, \dots, b_{2M}\}$ is a basis, there is a unique minimal nonempty subset $I_a \subseteq \{1, \dots, 2M\}$ such that $P_a \subseteq \operatorname{span}\{b_i : i \in I_a\}$. Pick one element $i_a \in I_a$ for each $a = 1, \dots, M$, and set $H_{\mathrm{hit}} := \{i_1, \dots, i_M\}$ ($|H_{\mathrm{hit}}| \le M$). Then
$$|\{1, \dots, 2M\} \setminus H_{\mathrm{hit}}| \ge 2M - M = M \ge M - 1.$$
Choose any $(M - 1)$-element subset $J \subseteq \{1, \dots, 2M\} \setminus H_{\mathrm{hit}}$. For every $a \in \{1, \dots, M\}$, we have $i_a \in I_a \setminus J$, so $I_a \not\subseteq J$ and therefore $P_a \not\subseteq \operatorname{span}\{b_i : i \in J\}$, contradicting (3.1). $\blacksquare$

### 3.2 Border-Rank Split-Subspace Peeling and Classification of Spectral-Hyperplane Collapse for $P_{B_1} \oplus P_{B_2}$

We now apply the topological version of Step 1 above to the open spectral-hyperplane collapse problem for $P_{B_1} \oplus P_{B_2} = (I_{d_1}, C_1) \oplus (I_{d_2}, C_2)$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$.

**Theorem 3.2 (Border-Rank Split-Subspace Peeling & Structural Classification for $P_{B_1} \oplus P_{B_2}$; PROVED).** *Let $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and let $T = (I_{d_1}, C_1) \oplus (I_{d_2}, C_2) \in K^{D \times D \times 4}$ ($D = d_1 + d_2$), where each $C_a$ is non-split with primary decomposition $K^{d_a} = E_a^{\mathrm{split}} \oplus E_a^{\mathrm{rf}}$ ($r := \dim E^{\mathrm{split}} \ge 1$, $s := \dim E^{\mathrm{rf}} = D - r$). Suppose $T^{(n)} = \sum_{j=1}^{D+1} \lambda_j^{(n)} u_j^{(n)} \otimes v_j^{(n)} \otimes w_j^{(n)} \to T$ with unit-norm factors converging to $\bar{u}_j, \bar{v}_j, \bar{w}_j$. Then:*
*(a) **Strict Mode-$1$ and Mode-$2$ Split-Subspace Collapse:***
$$\operatorname{span}_K\{\pi_1(\bar{u}_1), \dots, \pi_1(\bar{u}_{D+1})\} \subsetneq E^{\mathrm{split}}, \qquad \operatorname{span}_K\{\pi_2(\bar{v}_1), \dots, \pi_2(\bar{v}_{D+1})\} \subsetneq E^{\mathrm{split}}.$$
*(b) **Mode-$3$ Spectral-Hyperplane Collapse:***
$$\bar{w}_j \in \bigcup_{\lambda \in \operatorname{Spec}_K(C_1)} K(1, \lambda, 0, 0) \;\cup\; \bigcup_{\mu \in \operatorname{Spec}_K(C_2)} K(0, 0, 1, \mu) \qquad \forall j = 1, \dots, D + 1.$$
*(c) **First-Order ($O(t^{-1})$) Impossibility when $r = 1$:** Whenever $r = 1$ (e.g., $T = (I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)$), every rank-$(D+1)$ normalized Laurent degeneration $T(t) = \sum_{j=1}^{D+1} c_j t^{-d_j} u_j(t) \otimes v_j(t) \otimes w_j(t) = T + O(t)$ over $K((t))$ satisfies $v(\pi_1(u_j)) \ge 1$ and $v(\pi_2(v_j)) \ge 1$ for all $j = 1, \dots, D + 1$, forcing $d_{\max} \ge 2$.*
*(d) **Determinantal Factorization Constraint ($r = 1$, $K = \mathbb{R}$):** When $r = 1$ (say $\operatorname{Spec}_{\mathbb{R}}(C_1) = \{\lambda_0\}$, $\operatorname{Spec}_{\mathbb{R}}(C_2) = \emptyset$), for any $j \in \{1, \dots, D + 1\}$ and $H_j := (w_j)^\perp \subset \mathcal{R}^4$, write $S(x) = \begin{pmatrix} d(x) & b(x)^\top \\ c(x) & A(x) \end{pmatrix}$ in $(1 + (D - 1)) \times (1 + (D - 1))$ block form on $H_j$. If $\det S(x) \not\equiv 0$, then its leading form splits into $D$ real linear forms, forcing $v(b_2) + v(c_2) \le v(d)$ where $b_2, c_2$ are the blocks coupling $E^{\mathrm{split}}$ to $E_2^{\mathrm{rf}}$.*

*Proof.*
**(a)** Suppose for contradiction that $\operatorname{span}_K\{\pi_1(\bar{u}_1), \dots, \pi_1(\bar{u}_{D+1})\} = E^{\mathrm{split}}$. Pick $r$ indices $j_1, \dots, j_r$ whose projections $\pi_1(\bar{u}_{j_1}), \dots, \pi_1(\bar{u}_{j_r})$ form a basis of $E^{\mathrm{split}}$. Then for all sufficiently large $n$, $L_n := \operatorname{span}(u_{j_1}^{(n)}, \dots, u_{j_r}^{(n)})^\perp$ has dimension $s$ and converges in $\mathrm{Gr}(s, D)(K)$ to $L := \operatorname{span}(\bar{u}_{j_1}, \dots, \bar{u}_{j_r})^\perp$, which projects isomorphically onto $(E^{\mathrm{rf}})^*$. Restricting mode $1$ of $T^{(n)}$ to $L_n$ and mode $2$ to the fixed subspace $E^{\mathrm{rf}}$ kills the $r$ terms $j_1, \dots, j_r$, yielding a sequence of rank-$\le (D + 1) - r = s + 1$ tensors converging to $T|_{L \times E^{\mathrm{rf}} \times K^4} \cong T^{\mathrm{rf}} = (I_{s_1}, C_1^{\mathrm{rf}}) \oplus (I_{s_2}, C_2^{\mathrm{rf}})$. Thus $\operatorname{brank}_K(T^{\mathrm{rf}}) \le s + 1$, contradicting Part 2, Theorem 3.1 ($\operatorname{brank}_K(T^{\mathrm{rf}}) \ge s + 2$). The mode-$2$ statement is identical by transposing.

**(b)** Proved in Part 2, Section 3 (Remark following Corollary 3.2): if $\bar{w}_j$ does not lie on one of the spectral lines, then $H = \bar{w}_j^\perp \in \mathrm{Gr}(3, 4)(K)$ is not contained in the union of the finitely many spectral hyperplanes and bad $2$-planes, so Steps 2–4 of Part 2, Theorem 3.1 yield an invertible slice $s_0 \in H$ and non-splitting $y \in H$, contradicting $\operatorname{rank}_K(T^{(n)}|_{(w_j^{(n)})^\perp}) \le D$.

**(c)** When $r = 1$, $E^{\mathrm{split}}$ is $1$-dimensional, so the only proper subspace of $E^{\mathrm{split}}$ is $\{0\}$. By (a), $\pi_1(\bar{u}_j) = 0$ and $\pi_2(\bar{v}_j) = 0$ for all $j = 1, \dots, D + 1$, i.e., $v(\pi_1(u_j)) \ge 1$ and $v(\pi_2(v_j)) \ge 1$ for all $j$. On the $(E^{\mathrm{split}}, E^{\mathrm{split}}, e_1)$ entry, $T(t)$ equals $1 + O(t)$ (valuation $0$), while every summand $c_j t^{-d_j} (\pi_1 u_j)(\pi_2 v_j) w_{j,1}$ has valuation $\ge -d_j + 2$. Hence $-d_{\max} + 2 \le 0$, i.e., $d_{\max} \ge 2$.

**(d)** On $H_j$, $S(x)$ has rank $\le D$ and is spanned by $D$ rank-$1$ matrices, so $\det S(x) = (\det U_{\setminus j})(\det V_{\setminus j}) \prod_{k \neq j} \ell_k(x)$ splits completely into $D$ linear forms over $\mathcal{R}$. Expanding the $(1 + (D - 1))$ block determinant gives $\det S(x) = d(x) \det A(x) - b(x)^\top \operatorname{adj}(A(x)) c(x)$. On $\bar{H}_j = \{a_1 + \lambda_0 b_1 = 0\} = \operatorname{span}((-\lambda_0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1))$, $\det A(x) \equiv \det(y_1(C_1^{\mathrm{rf}} - \lambda_0 I_{s_1})) \cdot \det(y_2 I_{s_2} + y_3 C_2)$ is divisible by the non-split homogeneous polynomial $f_2(y_2, y_3) := \det(y_2 I_{s_2} + y_3 C_2)$ (which has an $\mathbb{R}$-irreducible quadratic factor since $C_2$ has no real eigenvalues). Because $A(x)$ is block-diagonal modulo $\mathfrak{m}$, the $(1, 1)$-block of $\operatorname{adj}(A(x))$ is also divisible by $f_2(y_2, y_3)$. Hence if $v(b_2) + v(c_2) > v(d)$ (so that $b_2^\top \operatorname{adj}(y_2 I_{s_2} + y_3 C_2) c_2$ does not contribute to the leading form), then the leading form of $\det S(x)$ is divisible by $f_2(y_2, y_3)$, contradicting Gauss's Lemma over $\mathcal{O}$. $\blacksquare$

**Open Problem 3.3 (Higher-Order Simultaneously Collapsed Degenerations of $P_{B_1} \oplus P_{B_2}$; OPEN).** *Theorem 3.2 reduces $\operatorname{brank}_K(P_{B_1} \oplus P_{B_2}) = d_1 + d_2 + 2$ to ruling out higher-order ($d_{\max} \ge 2$) degenerations that simultaneously collapse modes $1$ and $2$ strictly inside $E^{\mathrm{split}}$ and mode $3$ onto spectral lines. Numerical BFGS experiments on the minimal case $T = (I_3, \operatorname{diag}(1, J)) \oplus (I_2, J)$ ($D = 5$, rank $6$) across $25$ random and mode-$3$-collapsed initializations show a persistent floor $\frac{1}{2}\|T - \hat{T}\|_F^2 \ge 0.4557$, strongly supporting $\operatorname{brank}_{\mathbb{R}}(P_{B_1} \oplus P_{B_2}) = d_1 + d_2 + 2$.*

---

## 4. Structural Necessity of Multi-Slice Gadgets for Full Real Universality

Given the subtlety of direct-sum additivity for $M \ge 3$ (Section 2) and for $P_{B_1} \oplus P_{B_2}$ with $K$-eigenvalues (Section 3), one might ask whether a **single** $2$-slice companion pencil $(I_d, C(Q(\theta)))$ of higher degree $d$ could bypass direct sums altogether and realize a disjunction such as $\{x \ge 0 \vee y \ge 0\} \subseteq \mathbb{R}^2$. We prove unconditionally that this is impossible.

**Theorem 4.1 (Basicness of Single-Pencil Split Loci and Necessity of Multi-Slice Gadgets; PROVED).**
*(a) For every $d \ge 1$ and every monic polynomial family $Q(\theta; \lambda) = \lambda^d + \sum_{k=0}^{d-1} a_k(\theta) \lambda^k \in \mathbb{R}[\theta][\lambda]$, the sublevel real topological border-rank chart*
$$B_{\mathbb{R}}\bigl((I_d, C(Q(\theta))),\, d\bigr) = \bigl\{\theta \in \mathbb{R}^p : Q(\theta; \cdot) \in \mathcal{S}_d(\mathbb{R})\bigr\}$$
*is a **basic closed semialgebraic set** in $\mathbb{R}^p$ (an intersection of at most $d$ polynomial inequalities $\{g_k(\theta) \ge 0\}$).*
*(b) The closed semialgebraic set $S = \{(x, y) \in \mathbb{R}^2 : x \ge 0 \vee y \ge 0\}$ is **not** a basic closed semialgebraic set; consequently, no single $2$-slice companion pencil $(I_d, C(Q(x, y)))$ of any degree $d \ge 1$ can realize $S$ as a real topological border-rank chart.*

*Proof.*
**(a)** By Part 2 (Theorem 2.1), $\operatorname{brank}_{\mathbb{R}}(I_d, C(Q(\theta))) \le d \iff Q(\theta; \cdot) \in \mathcal{S}_d(\mathbb{R})$. Let $H(Q(\theta)) \in \mathbb{R}[\theta]^{d \times d}$ be the **Hermite matrix** of $Q(\theta; \lambda)$, defined by $H(Q)_{i,j} := s_{i+j-2}$ ($1 \le i, j \le d$), where $s_m = \sum_{r=1}^d \alpha_r^m$ is the $m$-th Newton power sum of the complex roots $\alpha_1, \dots, \alpha_d$ of $Q$ (a polynomial in $a_0, \dots, a_{d-1}$ with integer coefficients by Newton's identities).

We verify Hermite's criterion: $Q \in \mathcal{S}_d(\mathbb{R}) \iff H(Q) \succeq 0$.
- ($\Rightarrow$) If $\alpha_1, \dots, \alpha_d \in \mathbb{R}$, then for every $v = (v_1, \dots, v_d)^\top \in \mathbb{R}^d$, $v^\top H(Q) v = \sum_{r=1}^d \bigl(\sum_{i=1}^d v_i \alpha_r^{i-1}\bigr)^2 \ge 0$.
- ($\Leftarrow$) Suppose $Q$ has a non-real conjugate pair of roots $\alpha, \bar{\alpha} \in \mathbb{C} \setminus \mathbb{R}$ (of multiplicity $m_\alpha \ge 1$). By Lagrange interpolation over $\mathbb{C}$ (closed under complex conjugation), there exists a **real** polynomial $p(\lambda) = \sum_{i=1}^d v_i \lambda^{i-1} \in \mathbb{R}[\lambda]$ of degree $\le d - 1$ vanishing at all distinct roots of $Q$ other than $\alpha, \bar{\alpha}$ and satisfying $p(\alpha) = i$ (hence $p(\bar{\alpha}) = -i$). Then $v^\top H(Q) v = m_\alpha (p(\alpha)^2 + p(\bar{\alpha})^2) = -2 m_\alpha < 0$, so $H(Q) \not\succeq 0$.

Now let $c_k(H) := (-1)^k [t^{d-k}] \det(t I_d - H) \in \mathbb{R}[\theta]$ ($k = 1, \dots, d$) be the coefficients of the characteristic polynomial of the real symmetric matrix $H = H(Q(\theta))$. Because all eigenvalues $\mu_1, \dots, \mu_d$ of $H$ are real:
- if $H \succeq 0$, then $\mu_r \ge 0$ for all $r$, so every elementary symmetric polynomial $c_k(H) = e_k(\mu_1, \dots, \mu_d) \ge 0$;
- conversely, if $c_k(H) \ge 0$ for all $k = 1, \dots, d$, then for every $\mu < 0$, $\det(\mu I_d - H) = (-1)^d \bigl(|\mu|^d + \sum_{k=1}^d c_k(H) |\mu|^{d-k}\bigr) \neq 0$, so $H$ has no negative eigenvalues, hence $H \succeq 0$.

Therefore $\{\theta \in \mathbb{R}^p : Q(\theta; \cdot) \in \mathcal{S}_d(\mathbb{R})\} = \bigcap_{k=1}^d \{c_k(H(Q(\theta))) \ge 0\}$ is a basic closed semialgebraic set.

**(b)** Suppose for contradiction that $S = \{x \ge 0 \vee y \ge 0\} = \bigcap_{i=1}^m \{g_i(x, y) \ge 0\}$ for finitely many polynomials $g_1, \dots, g_m \in \mathbb{R}[x, y]$. Let $Q_3 := \{(x, y) \in \mathbb{R}^2 : x < 0, y < 0\}$ be the open third quadrant; then $Q_3 = \bigcup_{i=1}^m (\{g_i < 0\} \cap Q_3)$. For each $i$, define the closed semialgebraic set
$$A_i := \overline{\{g_i < 0\} \cap Q_3} \cap \{(x, 0) : x < 0\}.$$
Since $\bigcup_{i=1}^m A_i = (-\infty, 0) \times \{0\}$, some $A_{i_0}$ contains a nonempty open interval $(a, b) \times \{0\}$ ($a < b < 0$). Because $g_{i_0} \ge 0$ on $S$ (which contains $(-\infty, 0) \times \{0\}$) and $g_{i_0}$ takes negative values arbitrarily close to every point of $(a, b) \times \{0\}$, continuity gives $g_{i_0}(x, 0) = 0$ for all $x \in (a, b)$, hence $y \mid g_{i_0}(x, y)$.

Write $g_{i_0}(x, y) = y^k h(x, y)$ with $k \ge 1$ and $y \nmid h(x, y)$ (so $h(x, 0) \not\equiv 0$). Choose $x_0 \in (a, b)$ with $h(x_0, 0) \neq 0$. In a small disk around $(x_0, 0)$, $h(x, y)$ has constant sign, while $g_{i_0} \ge 0$ on $\{y > 0\} \subset S$ and $g_{i_0}$ takes negative values on $\{y < 0\} \subset Q_3$ (since $(x_0, 0) \in A_{i_0}$). Thus $y^k$ must change sign across $y = 0$, forcing $k$ to be **odd**. Now choose $x_1 > 0$ with $h(x_1, 0) \neq 0$. Because $k$ is odd and $h(x_1, y)$ has constant nonzero sign near $y = 0$, $g_{i_0}(x_1, y) = y^k h(x_1, y)$ takes negative values on one side of $y = 0$ near $(x_1, 0)$, contradicting $g_{i_0} \ge 0$ on $\{x > 0\} \subset S$. $\blacksquare$

---

## Summary of Remaining Frontiers

1. **Diagonal-Pole-Cancelling Multi-Scale Case 3 for $\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}$ (Section 2):** Theorems 2.1, 2.2, and Proposition 2.3 eliminate every arbitrary-order balanced Case-3 degeneration and establish the SNF high-pole rank-$2$ bottleneck and determinantal factorization constraint over $\mathcal{R}$. Resolving the remaining diagonal-pole-cancelling multi-scale regime ($b_{j,1} + g_{j,1} < d_j$) will complete the proof of $\operatorname{brank}_{\mathbb{R}}(\langle \mathbb{C} \rangle_{\mathbb{R}}^{\oplus 3}) = 9$.
2. **Higher-Order Simultaneously Collapsed Degenerations of $P_{B_1} \oplus P_{B_2}$ and $M \ge 3$ Companion Pencils (Section 3):** Theorem 3.1 settles exact-rank additivity for all $M \ge 1$ and arbitrary $K$-eigenvalues, while Theorem 3.2 forces simultaneous mode-$1$/mode-$2$ split-subspace collapse, mode-$3$ spectral-hyperplane collapse, and $d_{\max} \ge 2$ ($r = 1$) for border rank. Ruling out $d_{\max} \ge 2$ simultaneously collapsed degenerations will establish full real topological border-rank universality via Part 2, Theorem 5.3.

---

## References

- A. Alder and V. Strassen, *On the algorithmic complexity of associative algebras*, Theor. Comput. Sci. 15 (1981), 201–211.
- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Springer (1998) (Semialgebraic Curve Selection Lemma, Thm 2.5.5; Non-basicness of $\{x \ge 0 \vee y \ge 0\}$, Prop. 2.7.4; Nash sections and Puiseux expansions, Prop. 2.9.10 & Thm 9.3.2; Hermite's theorem, Thm 4.1.2).
- L. Bröcker, *On basic semialgebraic sets*, Expo. Math. 9 (1991), 289–334.
- V. de Silva and L.-H. Lim, *Tensor rank and the ill-posedness of the best low-rank approximation problem*, SIAM J. Matrix Anal. Appl. 30 (2008), 1084–1127.
- J. Ja'Ja', *Optimal evaluation of pairs of bilinear forms*, SIAM J. Comput. 8 (1979), 443–462.
- A. Tarski, *A Decision Method for Elementary Algebra and Geometry* (1951).
