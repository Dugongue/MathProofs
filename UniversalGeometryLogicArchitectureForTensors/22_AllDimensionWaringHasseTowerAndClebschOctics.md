# The All-Dimension ($n \ge 3$) Waring-Border-Rank Hasse Failure Tower, Characteristic-$5$ Closure on $E \cup L$, and Rational Clebsch Ternary Quartics

## Abstract

We establish three main theorems advancing the arithmetic complexity of tensor border rank and Waring rank over $\mathbb{Q}$ and general fields:

1. **The All-Dimension ($n \ge 3$) Explicit Waring-Border-Rank Hasse Failure Tower and Universal Hardness (§1).**
   Using a sharp **border-substitution / determinantal-restriction dichotomy** over $K((\varepsilon))$, we prove unconditionally—over **every** field $K$ of **every** characteristic, with no restriction on $|K|$ or $\mathrm{char}\,K$—that for any $d \times d \times d$ tensor $S \in K^d \otimes K^d \otimes K^d$ ($d \ge 2$) whose determinantal form $\det S$ fails to split completely into $K$-linear forms on every $K$-hyperplane $H \subset \mathbb{P}^{d-1}_K$ (in particular, any $3 \times 3 \times 3$ tensor $S$ with $C_S(K) = \emptyset$),
   $$B_K\bigl(S \oplus \langle 1 \rangle^{\oplus (n - d)}\bigr) \ge n + 2 \qquad \forall\, n \ge d.$$
   For $d = 3$ and any smooth-Hessian ternary cubic $f \in K[x, y, z]_3$ over an infinite field $K$ ($\mathrm{char}\,K \neq 2, 3$), this yields the exact criterion for the $n$-ary cubic $F^{(n)}(x, y, z, w_4, \dots, w_n) := f(x, y, z) + \sum_{j=4}^n w_j^3$:
   $$\underline{\mathrm{wrank}}_K(F^{(n)}) \le n + 1 \iff B_K(T_{F^{(n)}}) \le n + 1 \iff H_f(K) \neq \emptyset \qquad (\forall\, n \ge 3).$$
   Evaluating at the $7$-term $\Sha(\mathtt{681b3}/\mathbb{Q})[3]$ ternary cubic $f_{\Sha}$ produces, for **every** integer $n \ge 3$, an explicit $(n + 4)$-term single-digit integer $n$-ary cubic $F_{\Sha}^{(n)} \in \mathbb{Z}[x, y, z, w_4, \dots, w_n]_3$ violating the Hasse principle for both weighted Waring border rank and $n \times n \times n$ symmetric tensor border rank:
   $$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(F_{\Sha}^{(n)}) = B_{\mathbb{Q}_v}(T_{F_{\Sha}^{(n)}}) = n + 1 \quad (\forall\, v \le \infty), \qquad \underline{\mathrm{wrank}}_{\mathbb{Q}}(F_{\Sha}^{(n)}) = \mathrm{wrank}_{\mathbb{Q}}(F_{\Sha}^{(n)}) = B_{\mathbb{Q}}(T_{F_{\Sha}^{(n)}}) = n + 2.$$
   Consequently, for every $n \ge 3$, deciding $\underline{\mathrm{wrank}}_{\mathbb{Q}}(F) \le n + 1$ on $n$-ary cubics (and deciding $B_{\mathbb{Q}}(T) \le n + 1$ on symmetric $n \times n \times n$ tensors) is at least as hard under polynomial-time many-one reduction as $\mathbf{SHA3\_SOL}_{2\text{-tors}}$.

2. **Complete Characteristic-$5$ Closure for Border-Rank Additivity on $E \cup L$ (§2).**
   We close the characteristic-$5$ exception in the $4 \times 4 \times 3$ shared-third-mode border-rank additivity theorem $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ (which previously required $\mathrm{char}\,K \neq 2, 3, 5$ because $\binom{5}{p} \equiv 0 \pmod 5$ for $1 \le p \le 4$ blocked extracting degree-$5$ moments from the power-sum series $\widehat{S}_5$). Using explicit $5$-point annihilating polynomials $P_{p,q}(U, V) = U^{p-p_1} V^{q-q_1} \prod_{i=1}^{p_1}(U - \alpha_i(\varepsilon)) \prod_{j=p_1+1}^5(V - \beta_j(\varepsilon)) \in K[[\varepsilon]][U, V]$ to express every monomial of degree $\ge 5$ as a $K[[\varepsilon]]$-linear combination of monomials of degree $\le 4$ modulo $\ker \widehat{L}_\varepsilon$, we prove $v_\varepsilon(\widehat{L}_\varepsilon(U^p V^q)) \ge 1 - r$ for all $p + q \ge 5$ without ever invoking $\widehat{S}_5$ or $\widehat{S}_6$. This yields $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ unconditionally for **all** infinite fields $K$ with $\mathrm{char}\,K \neq 2, 3$.

3. **Rational Clebsch Ternary Quartics with $Q_f(\mathbb{Q}) \neq \emptyset$: Exact Border-Rank Criterion, Explicit Real Obstruction, and Faltings Finiteness (§3).**
   For a Clebsch ternary quartic $f \in K[x, y, z]_4$ ($\mathrm{char}\,K = 0$) with $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and smooth apolar conic $Q_f$ satisfying $Q_f(K) \neq \emptyset$, let $g_f \in K[s, t]_8$ be the pulled-back binary octic and $\mathcal{P}(g_f) = \mathbb{P}((g_f)^\perp_5) \cong \mathbb{P}^1_K$ its base-point-free apolar quintic pencil. We prove:
   - *(Exact and border rank criterion)* $\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 5$ iff $\mathcal{P}(g_f)$ contains a **squarefree** completely $K$-split quintic, whereas $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5$ iff $\mathcal{P}(g_f)$ contains **any** (possibly non-squarefree) completely $K$-split quintic. Over $K = \mathbb{R}$ and $K = \mathbb{Q}_p$, both predicates are unconditionally decidable; over $K = \mathbb{Q}$, the strictly-border (non-squarefree) locus is decidable in polynomial time via factorization of the degree-$\le 8$ discriminant $\Delta(a P_1 + b P_2)$.
   - *(Insufficiency of $Q_f(\mathbb{Q}) \neq \emptyset$ even over $\mathbb{R}$)* We construct an explicit $9$-term integer Clebsch quartic $f_{\mathrm{split}} \in \mathbb{Z}[x, y, z]_4$ with $Q_{f_{\mathrm{split}}} = \{u w - v^2 = 0\}$ (so $Q_{f_{\mathrm{split}}}(\mathbb{Q}) \neq \emptyset$), $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f_{\mathrm{split}}) = 5$, yet $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{split}}) \ge 6$ (every real quintic in $\mathcal{P}(g_{f_{\mathrm{split}}})$ has exactly one real root).
   - *(Riemann–Hurwitz and Faltings finiteness)* For any generic (simply branched) Clebsch quartic $f \in \mathbb{Q}[x, y, z]_4$ with $Q_f(\mathbb{Q}) \neq \emptyset$, the $S_5$-splitting curve $X_{\mathcal{P}(g_f)} \to \mathbb{P}^1$ has degree $120$ and genus $g(X_{\mathcal{P}}) = 121$, and its canonical $A_5$-quotient is the **genus-$3$ hyperelliptic discriminant curve** $Y_{\mathcal{P}} : y^2 = \Delta(a P_1 + b P_2)$. By Faltings' theorem (already at the level of $Y_{\mathcal{P}}$ whenever $\Delta$ has $\ge 5$ odd-multiplicity roots), $f$ admits **at most finitely many $\mathbb{Q}$-rational weighted rank-$5$ Waring decompositions**, despite having a $1$-dimensional $\mathbb{P}^1$-family over $\mathbb{C}$.

---

## Summary of Results

| # | Result | Status | Section |
|---|---|---|---|
| Lem 1.1 | Border-substitution lemma for $T \oplus \langle 1 \rangle$ when a third-mode limit has nonzero last coordinate | **PROVED** | §1.1 |
| Thm 1.2 | All-dimension lower bound $B_K(S \oplus \langle 1 \rangle^{\oplus (n-d)}) \ge n + 2$ for every $n \ge d$ and every field $K$ (any characteristic) when $(\det S)|_H$ never splits over $K$ | **PROVED** | §1.1 |
| Thm 1.3 | Exact all-dimension criterion $\underline{\mathrm{wrank}}_K(f + \sum_{j=4}^n w_j^3) \le n + 1 \iff B_K(T_{F^{(n)}}) \le n + 1 \iff H_f(K) \neq \emptyset$ ($\forall\, n \ge 3$, $\mathrm{char}\,K \neq 2, 3$) | **PROVED** | §1.2 |
| Cor 1.4 | All-dimension explicit $(n + 4)$-term integer Waring-border-rank Hasse failure tower $F_{\Sha}^{(n)}$ ($\forall\, n \ge 3$): $\underline{\mathrm{wrank}}_{\mathbb{Q}_v} = n + 1$ vs. $\underline{\mathrm{wrank}}_{\mathbb{Q}} = n + 2$ | **PROVED** | §1.2 |
| Cor 1.5 | All-dimension polynomial-time hardness $\mathbf{SHA3\_SOL}_{2\text{-tors}} \le_m \mathbf{WARING\_BORDER}(n, 3, n+1)$ and $\mathbf{TENSOR\_BORDER}(n \times n \times n, n+1)$ ($\forall\, n \ge 3$) | **PROVED** | §1.2 |
| Lem 2.1 | Universal line-collapse lemma on $E \cup L$ over any field $K$ (any characteristic) when $C_S(K) = \emptyset$ | **PROVED** | §2.1 |
| Lem 2.2 | Characteristic-$5$ moment valuation bounds for all degrees $p + q \ge 5$ via $5$-point annihilating polynomials | **PROVED** | §2.2 |
| Thm 2.3 | Unconditional $E \cup L$ border-rank additivity $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ for every infinite field $K$ with $\mathrm{char}\,K \neq 2, 3$ (closes $\mathrm{char}\,K = 5$) | **PROVED** | §2.3 |
| Thm 3.1 | Exact and border weighted Waring rank $\le 5$ criterion on Clebsch quartics with $Q_f(K) \neq \emptyset$ via $\mathcal{P}(g_f) \cong \mathbb{P}^1_K$, plus $\mathbb{R}/\mathbb{Q}_p$-decidability and polynomial-time detection of non-squarefree border decompositions over $\mathbb{Q}$ | **PROVED** | §3.1 |
| Prop 3.2 | Explicit $9$-term integer Clebsch quartic $f_{\mathrm{split}}$ with $Q_{f_{\mathrm{split}}}(\mathbb{Q}) \neq \emptyset$, $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}} = 5$, yet $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}} \ge 6$ | **PROVED** | §3.2 |
| Thm 3.3 | Riemann–Hurwitz genera of the $S_5$-splitting curve $X_{\mathcal{P}}$ ($g = 121$), its intermediate quotients, and the genus-$3$ hyperelliptic discriminant curve $Y_{\mathcal{P}} : y^2 = \Delta(a P_1 + b P_2)$, yielding Faltings finiteness of $\mathbb{Q}$-rational rank-$5$ decompositions | **PROVED** (modulo Faltings 1983) | §3.3 |
| Open 4.1–4.3 | Effective decidability and Hasse principle for $\mathbb{Q}$-split quintics in $\mathcal{P}(g_f)$; $4 \times 4 \times 3$ additivity in char $2, 3$; $\mathrm{VSP}(f, 6) \cong V_{22}$ | **OPEN** | §4 |

---

## Conventions

Throughout this paper, for a homogeneous form $F \in K[x_1, \dots, x_n]_d$ over a field $K$ of characteristic $\nmid d!$:
- $\mathrm{wrank}_K(F) = \mathrm{wrank}_K^{\mathrm{wt}}(F)$ denotes the **weighted Waring rank** over $K$, i.e., the minimum $r$ such that $F = \sum_{i=1}^r c_i \ell_i^d$ with $c_i \in K$ and $\ell_i \in (K^n)^*$;
- $\underline{\mathrm{wrank}}_K(F) = \underline{\mathrm{wrank}}_K^{\mathrm{wt}}(F)$ denotes the **weighted Waring border rank** over $K$, i.e., the minimum $r$ such that there exist $c_i(\varepsilon) \in K((\varepsilon))$ and $\ell_i(\varepsilon) \in K((\varepsilon))[x_1, \dots, x_n]_1$ with $\sum_{i=1}^r c_i(\varepsilon) \ell_i(\varepsilon)^d \in F + \varepsilon K[[\varepsilon]][x_1, \dots, x_n]_d$;
- for a $3$-tensor $T \in K^{n_1} \otimes K^{n_2} \otimes K^{n_3}$, $B_K(T)$ denotes the **algebraic border rank** over $K$, i.e., the minimum $r$ such that there exist $a_i(\varepsilon) \in K((\varepsilon))^{n_1}$, $b_i(\varepsilon) \in K((\varepsilon))^{n_2}$, $c_i(\varepsilon) \in K((\varepsilon))^{n_3}$ with $\sum_{i=1}^r a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) \in T + \varepsilon K[[\varepsilon]]^{n_1 \times n_2 \times n_3}$.

For a cubic form $F \in K[x_1, \dots, x_n]_3$ ($\mathrm{char}\,K \neq 2, 3$), $T_F \in \mathrm{Sym}^3(K^n) \subset K^n \otimes K^n \otimes K^n$ denotes its polarized symmetric $n \times n \times n$ tensor, whose slice matrix in linear variables $(x_1, \dots, x_n)$ is $\frac{1}{6}\mathrm{Hess}(F)$. Polarization immediately gives $B_K(T_F) \le \underline{\mathrm{wrank}}_K(F) \le \mathrm{wrank}_K(F)$.

---

## 1. The All-Dimension ($n \ge 3$) Waring-Border-Rank Hasse Failure Tower

### 1.1 The Border-Substitution / Determinantal-Restriction Dichotomy

Strassen's substitution method proves exact-rank additivity $R_K(T \oplus \langle 1 \rangle) = R_K(T) + 1$ for every tensor $T$ over every field $K$. For **border rank**, direct-sum additivity fails in general for $T_1 \oplus T_2$ (Schönhage 1981; Shitov 2019), and naive border substitution for $T \oplus \langle 1 \rangle$ can be obstructed by poles in $\varepsilon$ when all third-mode limit vectors lie in the complementary hyperplane. We isolate the exact sufficient condition under which border substitution succeeds with zero pole blowup, and then show that its negation triggers an elementary determinantal factorization obstruction whenever the base tensor $S$ has no $K$-split hyperplane section.

**Lemma 1.1 (Pole-Free Border Substitution for $T \oplus \langle 1 \rangle$).** **[PROVED]**
*Let $K$ be an arbitrary field, let $T \in K^{n_1} \otimes K^{n_2} \otimes K^{n_3}$, and let $T' := T \oplus \langle 1 \rangle \in K^{n_1+1} \otimes K^{n_2+1} \otimes K^{n_3+1}$ (with $\langle 1 \rangle = e_{n_1+1} \otimes e_{n_2+1} \otimes e_{n_3+1}$). Suppose*
$$T'(\varepsilon) = \sum_{i=1}^{r} a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) \in T' + \varepsilon K[[\varepsilon]]^{(n_1+1) \times (n_2+1) \times (n_3+1)}$$
*is a rank-$r$ border decomposition over $K((\varepsilon))$, where each nonzero $c_i(\varepsilon)$ is written as $c_i(\varepsilon) = \varepsilon^{-m_i} \tilde{c}_i(\varepsilon)$ with $\tilde{c}_i(\varepsilon) \in K[[\varepsilon]]^{n_3+1}$ primitive ($\tilde{c}_i(0) \neq 0$). If there exists an index $i_0 \in \{1, \dots, r\}$ whose primitive limit vector $\tilde{c}_{i_0}(0)$ has **nonzero** $(n_3 + 1)$-th coordinate, then*
$$B_K(T) \le r - 1.$$

*Proof.* Write $\tilde{c}_{i_0}(\varepsilon) = (\tilde{w}(\varepsilon), \gamma(\varepsilon)) \in K[[\varepsilon]]^{n_3} \oplus K[[\varepsilon]]$. By hypothesis, $\gamma(0) \neq 0$, so $\gamma(\varepsilon) \in K[[\varepsilon]]^\times$ is a unit and $v(\varepsilon) := \gamma(\varepsilon)^{-1} \tilde{w}(\varepsilon) \in K[[\varepsilon]]^{n_3}$ has entries in $K[[\varepsilon]]$ (no poles). Define the $K[[\varepsilon]]$-linear maps
$$\pi_1 : K[[\varepsilon]]^{n_1+1} \to K[[\varepsilon]]^{n_1}, \qquad \pi_2 : K[[\varepsilon]]^{n_2+1} \to K[[\varepsilon]]^{n_2}, \qquad P_\varepsilon : K[[\varepsilon]]^{n_3+1} \to K[[\varepsilon]]^{n_3},$$
where $\pi_1, \pi_2$ drop the last coordinate and $P_\varepsilon(w, \gamma) := w - \gamma \, v(\varepsilon)$. Extending $K((\varepsilon))$-linearly and applying $\Phi_\varepsilon := \pi_1 \otimes \pi_2 \otimes P_\varepsilon$ to $T'(\varepsilon)$:
1. Since $P_\varepsilon(\tilde{c}_{i_0}(\varepsilon)) = \tilde{w}(\varepsilon) - \gamma(\varepsilon) \gamma(\varepsilon)^{-1} \tilde{w}(\varepsilon) = 0$, we have $P_\varepsilon(c_{i_0}(\varepsilon)) = 0$, so the $i_0$-th summand vanishes:
   $$\Phi_\varepsilon(T'(\varepsilon)) = \sum_{i \neq i_0} \pi_1(a_i(\varepsilon)) \otimes \pi_2(b_i(\varepsilon)) \otimes P_\varepsilon(c_i(\varepsilon)),$$
   which has rank $\le r - 1$ over $K((\varepsilon))$.
2. Writing $T'(\varepsilon) = T \oplus \langle 1 \rangle + \varepsilon E(\varepsilon)$ with $E(\varepsilon) \in K[[\varepsilon]]^{(n_1+1) \times (n_2+1) \times (n_3+1)}$, we have $\Phi_\varepsilon(T) = T$ (since $\pi_1, \pi_2, P_\varepsilon$ act as the identity on the first $n_1, n_2, n_3$ coordinates), $\Phi_\varepsilon(e_{n_1+1} \otimes e_{n_2+1} \otimes e_{n_3+1}) = 0 \otimes 0 \otimes (-v(\varepsilon)) = 0$, and $\Phi_\varepsilon(\varepsilon E(\varepsilon)) \in \varepsilon K[[\varepsilon]]^{n_1 \times n_2 \times n_3}$ (since $\pi_1, \pi_2, P_\varepsilon$ all have entries in $K[[\varepsilon]]$).

Hence $\Phi_\varepsilon(T'(\varepsilon)) \in T + \varepsilon K[[\varepsilon]]^{n_1 \times n_2 \times n_3}$, giving $B_K(T) \le r - 1$. $\square$

**Theorem 1.2 (All-Dimension Border-Rank Lower Bound for $S \oplus \langle 1 \rangle^{\oplus (n-d)}$).** **[PROVED]**
*Let $K$ be an **arbitrary** field (any characteristic, finite or infinite), let $d \ge 2$, and let $S \in K^d \otimes K^d \otimes K^d$ be a $d \times d \times d$ tensor whose determinantal form $F_S(x_1, \dots, x_d) := \det S(x_1, \dots, x_d) \in K[x_1, \dots, x_d]_d$ satisfies the non-splitting condition:*
$$\text{for every } K\text{-hyperplane } H \subset \mathbb{P}^{d-1}_K, \quad F_S|_H \not\equiv 0 \text{ and } F_S|_H \text{ does NOT split completely into } d \text{ } K\text{-linear factors.}$$
*(In particular, this holds for $d = 3$ whenever the determinantal cubic $C_S = V(F_S) \subset \mathbb{P}^2_K$ satisfies $C_S(K) = \emptyset$.)*
*Then for every integer $n \ge d$, the $n \times n \times n$ tensor $T_n := S \oplus \langle 1 \rangle^{\oplus (n-d)}$ satisfies*
$$B_K(T_n) \ge n + 2.$$

*Proof.* We proceed by induction on $n \ge d$. Write the slice matrix of $T_n$ in linear coordinates $(x_1, \dots, x_d, w_{d+1}, \dots, w_n)$ as
$$T_n(x_1, \dots, x_d, w_{d+1}, \dots, w_n) = \mathrm{diag}\bigl(S(x_1, \dots, x_d),\; w_{d+1},\; \dots,\; w_n\bigr),$$
so $\det T_n = w_{d+1} \cdots w_n \cdot F_S(x_1, \dots, x_d)$.

Suppose for contradiction that $B_K(T_n) \le n + 1$ for some $n \ge d$ (where, if $n > d$, we assume inductively that $B_K(T_{n-1}) \ge n + 1$). Let
$$T_n(\varepsilon) = \sum_{i=1}^{r} a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) \in T_n + \varepsilon K[[\varepsilon]]^{n \times n \times n}$$
be a minimal-length border decomposition over $K((\varepsilon))$ with $r \le n + 1$ and all terms nonzero. Note first that $r \le n$ is impossible: if $r < n$ then $\det T_n(\varepsilon) \equiv 0$, while if $r = n$ then $\det T_n(\varepsilon) = \mu(\varepsilon) \prod_{i=1}^n \tilde{c}_i(\varepsilon)$ with primitive $\tilde{c}_i(\varepsilon) \in K[[\varepsilon]][x_1, \dots, w_n]_1$, forcing $w_{d+1} \cdots w_n F_S = \mu(0) \prod_{i=1}^n \tilde{c}_i(0)$ at $\varepsilon = 0$, which by unique factorization in $K[x_1, \dots, w_n]$ would split $F_S$ (and hence $F_S|_H$) into $d$ $K$-linear factors, contradiction. Thus $r = n + 1$.

Write $c_1(\varepsilon) = \varepsilon^{-m_1} \tilde{c}_1(\varepsilon)$ with $\tilde{c}_1(\varepsilon) \in K[[\varepsilon]]^n$ primitive ($\tilde{c}_1(0) \in (K^n)^* \setminus \{0\}$). We inspect the single limit linear form $\tilde{c}_1(0)$:

- **Case 1 ($n > d$ and $\tilde{c}_1(0)$ has a nonzero $w_{j_0}$-coefficient for some $j_0 \in \{d+1, \dots, n\}$).**
  Permuting the disjoint summands $w_{d+1}, \dots, w_n$ so that $j_0 = n$, Lemma 1.1 applied to $T_n = T_{n-1} \oplus \langle 1 \rangle$ with $i_0 = 1$ yields $B_K(T_{n-1}) \le (n + 1) - 1 = n$, contradicting the induction hypothesis $B_K(T_{n-1}) \ge n + 1$.

- **Case 2 (either $n = d$, or $n > d$ and every $w_j$-coefficient of $\tilde{c}_1(0)$ for $j \in \{d+1, \dots, n\}$ is zero).**
  In either case, $\tilde{c}_1(0) \in (K^d)^* \setminus \{0\}$ is a nonzero $K$-linear form in $(x_1, \dots, x_d)$ alone, defining a $K$-hyperplane $H := \{\tilde{c}_1(0) = 0\} \subset \mathbb{P}^{d-1}_K$. Changing $K$-linear coordinates on $(x_1, \dots, x_d)$ so that $\tilde{c}_1(0) = x_1$, we have
  $$\tilde{c}_1(\varepsilon) = u(\varepsilon) x_1 + \sum_{k=2}^{d} \alpha_k(\varepsilon) x_k + \sum_{j=d+1}^{n} \gamma_j(\varepsilon) w_j, \qquad u(\varepsilon) \in K[[\varepsilon]]^\times,\; \alpha_k, \gamma_j \in \varepsilon K[[\varepsilon]].$$
  Substitute $x_1 = -u(\varepsilon)^{-1}\bigl(\sum_{k=2}^d \alpha_k(\varepsilon) x_k + \sum_{j=d+1}^n \gamma_j(\varepsilon) w_j\bigr)$ into the slice matrix $T_n(\varepsilon)$. This kills the $i = 1$ summand identically, yielding an $n \times n$ matrix of linear forms $P(\varepsilon)(x_2, \dots, x_d, w_{d+1}, \dots, w_n)$ over $K[[\varepsilon]]$ that is a sum of $n$ rank-$1$ matrices over $K((\varepsilon))$:
  $$P(\varepsilon) = \sum_{i=2}^{n+1} a_i(\varepsilon) \otimes b_i(\varepsilon) \cdot \ell_i(\varepsilon)(x_2, \dots, w_n).$$
  Taking the $n \times n$ determinant gives
  $$\det P(\varepsilon) = \det(a_2, \dots, a_{n+1})\, \det(b_2, \dots, b_{n+1}) \prod_{i=2}^{n+1} \ell_i(\varepsilon).$$
  At $\varepsilon = 0$, the substitution reduces to $x_1 = 0$, so
  $$\det P(0)(x_2, \dots, w_n) = w_{d+1} \cdots w_n \cdot F_S(0, x_2, \dots, x_d).$$
  This polynomial is nonzero by the hypothesis $F_S|_H \not\equiv 0$, so no $\ell_i(\varepsilon)$ vanishes identically. Factoring out the minimum $\varepsilon$-valuation of each $\ell_i(\varepsilon)$ writes $\ell_i(\varepsilon) = \varepsilon^{k_i} \tilde{\ell}_i(\varepsilon)$ with $\tilde{\ell}_i(\varepsilon) \in K[[\varepsilon]][x_2, \dots, w_n]_1$ primitive ($\tilde{\ell}_i(0) \neq 0$), and absorbing $\varepsilon^{\sum k_i}$ into the scalar prefactor gives
  $$\det P(\varepsilon) = \mu(\varepsilon) \prod_{i=2}^{n+1} \tilde{\ell}_i(\varepsilon).$$
  Since $K[x_2, \dots, w_n]$ is an integral domain, $\prod_{i=2}^{n+1} \tilde{\ell}_i(0) \neq 0$; because $\det P(\varepsilon) \in K[[\varepsilon]][x_2, \dots, w_n]_n$ has nonzero constant term $\det P(0)$, we must have $\mu(\varepsilon) \in K[[\varepsilon]]^\times$. Setting $\varepsilon = 0$ yields
  $$w_{d+1} \cdots w_n \cdot F_S(0, x_2, \dots, x_d) = \mu(0) \prod_{i=2}^{n+1} \tilde{\ell}_i(0)(x_2, \dots, x_d, w_{d+1}, \dots, w_n).$$
  By unique factorization in $K[x_2, \dots, x_d, w_{d+1}, \dots, w_n]$, the $n - d$ irreducible linear forms $w_{d+1}, \dots, w_n$ must be scalar multiples of $n - d$ of the factors $\tilde{\ell}_i(0)$; cancelling them leaves $F_S(0, x_2, \dots, x_d)$ as a nonzero scalar multiple of the product of the remaining $d$ linear forms $\tilde{\ell}_{i_1}(0), \dots, \tilde{\ell}_{i_d}(0)$, which cannot involve $w_{d+1}, \dots, w_n$ by degree comparison. Thus $F_S|_H = F_S(0, x_2, \dots, x_d)$ splits completely into $d$ $K$-linear factors, contradicting the hypothesis.

Both cases yield a contradiction, completing the induction. $\square$

*Remark.* Theorem 1.2 bypasses the $6 \times 6$ moment-matrix machinery of the shared-third-mode $4 \times 4 \times 3$ problem entirely for $n \times n \times n$ tensors $S \oplus \langle 1 \rangle^{\oplus (n-3)}$, because the independent third-mode coordinates $w_4, \dots, w_n$ enable Case 1 (pole-free border substitution) whenever any limit linear form leaves $(x, y, z)$-space. In contrast, for $4 \times 4 \times 3$ tensors $S \oplus \langle \ell \rangle$ (where mode 3 is shared), Case 1 is unavailable and the moment-matrix obstruction of §2 is genuinely required.

---

### 1.2 The All-Dimension Explicit Hasse Failure Tower and Hardness

**Theorem 1.3 (Exact All-Dimension Criterion on $f(x, y, z) + \sum_{j=4}^n w_j^3$).** **[PROVED]**
*Let $K$ be any infinite field with $\mathrm{char}\,K \neq 2, 3$, let $f \in K[x, y, z]_3$ be a ternary cubic with smooth Hessian cubic $H_f = V(\det \mathrm{Hess}(f)) \subset \mathbb{P}^2_K$, and for each integer $n \ge 3$ define the $n$-ary cubic*
$$F^{(n)}(x, y, z, w_4, \dots, w_n) := f(x, y, z) + \sum_{j=4}^n w_j^3 \in K[x, y, z, w_4, \dots, w_n]_3$$
*with associated totally symmetric $n \times n \times n$ tensor $T_{F^{(n)}} = T_f \oplus \langle 1 \rangle^{\oplus (n-3)}$. Then:*
1. $\underline{\mathrm{wrank}}_K(F^{(n)}) \le n + 1 \iff B_K(T_{F^{(n)}}) \le n + 1 \iff H_f(K) \neq \emptyset$.
2. *If $H_f(K) \neq \emptyset$, then*
   $$\underline{\mathrm{wrank}}_K(F^{(n)}) = B_K(T_{F^{(n)}}) = n + 1.$$
3. *If $H_f(K) = \emptyset$, then*
   $$\underline{\mathrm{wrank}}_K(F^{(n)}) = \mathrm{wrank}_K(F^{(n)}) = B_K(T_{F^{(n)}}) = n + 2, \qquad \text{while} \qquad \underline{\mathrm{wrank}}_{\overline{K}}(F^{(n)}) = B_{\overline{K}}(T_{F^{(n)}}) = n + 1.$$

*Proof.*
- *Universal lower bound over $\overline{K}$:* We claim $B_{\overline{K}}(T_{F^{(n)}}) \ge n + 1$. Indeed, if $B_{\overline{K}}(T_{F^{(n)}}) \le n$, then any rank-$\le n$ border decomposition $T_{F^{(n)}}(\varepsilon)$ over $\overline{K}((\varepsilon))$ has $\det T_{F^{(n)}}(\varepsilon)$ equal to $0$ (if $< n$ terms) or a single product of $n$ linear forms over $\overline{K}((\varepsilon))$ (if $n$ terms). Passing to $\varepsilon = 0$ as in Theorem 1.2 forces $w_4 \cdots w_n \det \mathrm{Hess}(f)$ to split completely into $n$ linear forms over $\overline{K}$, whence by UFD $\det \mathrm{Hess}(f)$ splits into $3$ linear forms over $\overline{K}$, contradicting smoothness (irreducibility) of $H_f$.
- *Case $H_f(K) \neq \emptyset$:* By the unconditional smooth-Hessian ternary cubic border-rank criterion (`Part 4`), $\underline{\mathrm{wrank}}_K(f) = 4$. Adding $\sum_{j=4}^n w_j^3$ gives $n + 1 \le B_{\overline{K}}(T_{F^{(n)}}) \le B_K(T_{F^{(n)}}) \le \underline{\mathrm{wrank}}_K(F^{(n)}) \le 4 + (n - 3) = n + 1$, proving (2).
- *Case $H_f(K) = \emptyset$:* Applying Theorem 1.2 with $d = 3$ and $S = T_f$ (whose determinantal cubic is $C_S = H_f$ with $H_f(K) = \emptyset$) gives $B_K(T_{F^{(n)}}) \ge n + 2$. On the other hand, every smooth-Hessian ternary cubic over an infinite field $K$ ($\mathrm{char}\,K \neq 2, 3$) satisfies $\mathrm{wrank}_K(f) \le 5$ (indeed $\mathrm{wrank}_K(f) = 5$ when $H_f(K) = \emptyset$), so
  $$n + 2 \le B_K(T_{F^{(n)}}) \le \underline{\mathrm{wrank}}_K(F^{(n)}) \le \mathrm{wrank}_K(F^{(n)}) \le \mathrm{wrank}_K(f) + (n - 3) = 5 + (n - 3) = n + 2,$$
  forcing equality throughout. Over $\overline{K}$, $H_f(\overline{K}) \neq \emptyset$, so (2) over $\overline{K}$ gives $\underline{\mathrm{wrank}}_{\overline{K}}(F^{(n)}) = B_{\overline{K}}(T_{F^{(n)}}) = n + 1$. This proves (3), and (1) combines (2) and (3). $\square$

**Corollary 1.4 (The All-Dimension Explicit Waring-Border-Rank Hasse Failure Tower).** **[PROVED]**
*Let $f_{\Sha}(x, y, z) = 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 \in \mathbb{Z}[x, y, z]_3$ be the explicit $7$-term $\Sha(\mathtt{681b3}/\mathbb{Q})[3]$ ternary cubic (whose smooth Hessian cubic satisfies $H_{f_{\Sha}}(\mathbb{Q}_v) \neq \emptyset$ for all places $v \le \infty$ while $H_{f_{\Sha}}(\mathbb{Q}) = \emptyset$). Then for **every** integer $n \ge 3$, the explicit $(n + 4)$-term single-digit integer $n$-ary cubic*
$$F_{\Sha}^{(n)}(x, y, z, w_4, \dots, w_n) := 4x^3 - 3x^2 y - 6x y^2 - 3x z^2 + 8y^3 - 9y^2 z + 3y z^2 + \sum_{j=4}^n w_j^3 \in \mathbb{Z}[x, y, z, w_4, \dots, w_n]_3$$
*violates the Hasse principle for both weighted Waring border rank and $n \times n \times n$ symmetric tensor border rank:*
$$\underline{\mathrm{wrank}}_{\mathbb{Q}_v}(F_{\Sha}^{(n)}) = B_{\mathbb{Q}_v}(T_{F_{\Sha}^{(n)}}) = n + 1 \quad (\forall\, v \le \infty), \qquad \underline{\mathrm{wrank}}_{\mathbb{Q}}(F_{\Sha}^{(n)}) = \mathrm{wrank}_{\mathbb{Q}}(F_{\Sha}^{(n)}) = B_{\mathbb{Q}}(T_{F_{\Sha}^{(n)}}) = n + 2.$$

*Proof.* Apply Theorem 1.3(2) over $K = \mathbb{Q}_v$ ($\forall\, v \le \infty$) and Theorem 1.3(3) over $K = \mathbb{Q}$. $\square$

**Corollary 1.5 (All-Dimension Arithmetic Hardness of Cubic Waring and Symmetric Tensor Border Rank).** **[PROVED]**
*For every fixed integer $n \ge 3$, deciding $\underline{\mathrm{wrank}}_{\mathbb{Q}}(F) \le n + 1$ for $n$-ary cubics $F \in \mathbb{Q}[x_1, \dots, x_n]_3$—as well as deciding $B_{\mathbb{Q}}(T) \le n + 1$ for symmetric $n \times n \times n$ tensors $T \in \mathrm{Sym}^3(\mathbb{Q}^n)$—is at least as hard under polynomial-time many-one reduction as $\mathbf{SHA3\_SOL}_{2\text{-tors}}$:*
$$\mathbf{SHA3\_SOL}_{2\text{-tors}} \;\le_m\; \mathbf{WARING\_BORDER}(n, 3, n+1), \qquad \mathbf{SHA3\_SOL}_{2\text{-tors}} \;\le_m\; \mathbf{TENSOR\_BORDER}(n \times n \times n, n+1).$$

*Proof.* By Theorem 1.3(1), the linear-time map $f(x, y, z) \mapsto F^{(n)} = f(x, y, z) + \sum_{j=4}^n w_j^3$ reduces $\mathbf{WARING\_BORDER4}_{\mathrm{sm}} \equiv_m \mathbf{SHA3\_SOL}_{2\text{-tors}}$ to both decision problems. $\square$

---

## 2. Complete Characteristic-$5$ Closure for Border-Rank Additivity on $E \cup L$

Let $K$ be a field with $\mathrm{char}\,K \neq 2, 3$, let $S \in K^3 \otimes K^3 \otimes K^3$ be a concise $3 \times 3 \times 3$ tensor with smooth determinantal cubic $C_S = V(F_S) \subset \mathbb{P}^2_K$, and let $\ell \in (K^3)^* \setminus \{0\}$ define the line $L = V(\ell) \subset \mathbb{P}^2_K$. Consider the $4 \times 4 \times 3$ shared-third-mode direct sum
$$T := S \oplus \langle \ell \rangle \in K^4 \otimes K^4 \otimes K^3.$$
Previously, $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ was proved unconditionally for all infinite fields $K$ with $\mathrm{char}\,K \neq 2, 3, 5$; the sole obstruction in $\mathrm{char}\,K = 5$ was that $\binom{5}{p} \equiv 0 \pmod 5$ for $1 \le p \le 4$ prevented reading off the valuation bounds for the degree-$5$ moments $\widehat{L}_\varepsilon(U^4 V)$ and $\widehat{L}_\varepsilon(U^3 V^2)$ from the power-sum series $\widehat{S}_5(x, y, \varepsilon)$. We now eliminate this obstruction completely.

### 2.1 Characteristic-Free Line Collapse on $E \cup L$

**Lemma 2.1 (Universal Line Collapse on $E \cup L$).** **[PROVED]**
*Let $K$ be any field (of arbitrary characteristic), let $S \in K^3 \otimes K^3 \otimes K^3$ have $C_S(K) = \emptyset$, and let $\ell \in (K^3)^* \setminus \{0\}$. Suppose $T(\varepsilon) = \sum_{i=1}^5 a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) \in (S \oplus \langle \ell \rangle) + \varepsilon K[[\varepsilon]]^{4 \times 4 \times 3}$ is a rank-$5$ border decomposition over $K((\varepsilon))$, with $c_i(\varepsilon) = \varepsilon^{-m_i} \tilde{c}_i(\varepsilon)$ and $\tilde{c}_i(\varepsilon) \in K[[\varepsilon]]^3$ primitive. Then every specialized line $L_i(0) := \{\tilde{c}_i(0) = 0\}$ equals $L = \{\ell = 0\}$.*

*Proof.* Choose $K$-coordinates $(x, y, z)$ on $K^3$ with $\ell = z$. Suppose for contradiction that for some $i_0 \in \{1, \dots, 5\}$, $\tilde{c}_{i_0}(0)$ is not a scalar multiple of $z$. After a $K$-linear change of $(x, y, z)$ fixing $z$, we may assume $\tilde{c}_{i_0}(0) = x$. Then $\tilde{c}_{i_0}(\varepsilon) = u(\varepsilon) x + \alpha(\varepsilon) y + \beta(\varepsilon) z$ with $u(\varepsilon) \in K[[\varepsilon]]^\times$ and $\alpha, \beta \in \varepsilon K[[\varepsilon]]$. Substituting $x = -u(\varepsilon)^{-1}(\alpha(\varepsilon) y + \beta(\varepsilon) z)$ into $T(\varepsilon)$ kills term $i_0$, yielding a $4 \times 4$ matrix pencil $P(\varepsilon)(y, z)$ over $K[[\varepsilon]]$ that is a sum of $4$ rank-$1$ terms over $K((\varepsilon))$, with $\det P(0)(y, z) = z F_S(0, y, z) \neq 0$ (as $C_S(K) = \emptyset$). Extracting $\varepsilon$-valuations from the $4$ linear factors of $\det P(\varepsilon)$ and setting $\varepsilon = 0$ gives $z F_S(0, y, z) = \mu(0) \prod_{j \neq i_0} \tilde{\ell}_j(0)(y, z)$ in $K[y, z]$. By unique factorization, $F_S(0, y, z)$ splits into $3$ $K$-linear factors, giving a point of $C_S(K)$, contradiction. $\square$

### 2.2 Annihilating-Polynomial Valuation Bounds in Characteristic $5$

With coordinates $(x, y, z)$ such that $\ell = z$, Lemma 2.1 gives $\tilde{c}_i(\varepsilon) = z + \delta_i(\varepsilon)(x, y)$ with $\delta_i(\varepsilon) \in \varepsilon K[[\varepsilon]][x, y]_1$ for all $i = 1, \dots, 5$. Since $H(x, y, z, 0) = z F_S(x, y, z)$ is not a multiple of $z^4$, not all $\delta_i$ vanish identically, so $r := \min_{1 \le i \le 5} v_\varepsilon(\delta_i) \in \mathbb{Z}_{\ge 1}$ is finite. Write $\delta_i(\varepsilon) = \varepsilon^r g_i(\varepsilon)$ with $g_i(\varepsilon) = \alpha_i(\varepsilon) x + \beta_i(\varepsilon) y \in K[[\varepsilon]][x, y]_1$. By Cauchy–Binet,
$$H(x, y, z, \varepsilon) := \det T(\varepsilon)(x, y, z) = \sum_{i=1}^5 \hat{\mu}_i(\varepsilon) \prod_{j \neq i} \bigl(z + \varepsilon^r g_j(\varepsilon)\bigr),$$
and defining $G(x, y, Z, \varepsilon) := \varepsilon^{-r} H(x, y, \varepsilon^r Z, \varepsilon)$ and $\widehat{\nu}_i(\varepsilon) := \varepsilon^{3r} \hat{\mu}_i(\varepsilon) \in K((\varepsilon))$, the partial-fraction expansion in $K((\varepsilon))[x, y][[Z^{-1}]]$ yields
$$\frac{G(x, y, Z, \varepsilon)}{\prod_{j=1}^5 (Z + g_j(\varepsilon))} = \sum_{i=1}^5 \frac{\widehat{\nu}_i(\varepsilon)}{Z + g_i(\varepsilon)} = \sum_{m=0}^{\infty} (-1)^m \widehat{S}_m(x, y, \varepsilon)\, Z^{-(m+1)},$$
where $\widehat{S}_m(x, y, \varepsilon) = \sum_{p+q=m} \binom{m}{p} \widehat{L}_\varepsilon(U^p V^q) x^p y^q$ for the $5$-point moment functional $\widehat{L}_\varepsilon(P) := \sum_{i=1}^5 \widehat{\nu}_i(\varepsilon) P(\alpha_i(\varepsilon), \beta_i(\varepsilon))$.

**Lemma 2.2 (All-Degree Moment Valuation Bounds for $\mathrm{char}\,K \neq 2, 3$).** **[PROVED]**
*Assume $\mathrm{char}\,K \neq 2, 3$ (specifically allowing $\mathrm{char}\,K = 5$). Then for every monomial $U^p V^q$ of total degree $m = p + q \ge 0$:*
1. $v_\varepsilon\bigl(\widehat{L}_\varepsilon(U^p V^q)\bigr) \ge (3 - m) r$ *for $m \in \{0, 1, 2\}$;*
2. $\widehat{L}_\varepsilon(U^p V^q) = \binom{3}{p}^{-1} [x^p y^q]\bigl(-F_S(x, y, 0)\bigr) + O(\varepsilon)$ *for $m = 3$;*
3. $v_\varepsilon\bigl(\widehat{L}_\varepsilon(U^p V^q)\bigr) \ge 1 - r$ *for **every** $m \ge 4$.*

*Proof.* For $m \in \{0, 1, 2, 3, 4\}$, every binomial coefficient $\binom{m}{p}$ ($0 \le p \le m$) lies in $\{1, 2, 3, 4, 6\}$, all of which are units in $K^\times$ whenever $\mathrm{char}\,K \neq 2, 3$ (in particular, $6 \equiv 1 \not\equiv 0 \pmod 5$). Therefore, the power-sum valuation proof of `Part 5`, Lemma 1.1 establishes (1), (2), and (3) for $m = 4$ verbatim without any $\mathrm{char}\,K \neq 5$ hypothesis.

We now prove (3) for all $m \ge 5$ by induction on $m$. Let $U^p V^q$ have degree $m = p + q \ge 5$. Set $p_1 := \min(p, 5)$ and $q_1 := 5 - p_1$; then $0 \le p_1 \le p$, $0 \le q_1 \le q$, and $p_1 + q_1 = 5$. Define the polynomial
$$P_{p, q}(U, V) := U^{p - p_1} V^{q - q_1} \prod_{i=1}^{p_1} \bigl(U - \alpha_i(\varepsilon)\bigr) \prod_{j=p_1 + 1}^{5} \bigl(V - \beta_j(\varepsilon)\bigr) \in K[[\varepsilon]][U, V].$$
For every $k \in \{1, \dots, 5\}$, either $k \le p_1$ (making $U - \alpha_k(\varepsilon)$ vanish at $(\alpha_k, \beta_k)$) or $k > p_1$ (making $V - \beta_k(\varepsilon)$ vanish at $(\alpha_k, \beta_k)$). Hence $P_{p, q}(\alpha_k(\varepsilon), \beta_k(\varepsilon)) = 0$ for all $k = 1, \dots, 5$, and therefore
$$\widehat{L}_\varepsilon(P_{p, q}) = \sum_{k=1}^5 \widehat{\nu}_k(\varepsilon)\, P_{p, q}\bigl(\alpha_k(\varepsilon), \beta_k(\varepsilon)\bigr) = 0.$$
Expanding $P_{p, q}(U, V)$ isolates its unique top-degree monomial $U^p V^q$:
$$P_{p, q}(U, V) = U^p V^q + \sum_{a + b < m} \gamma_{a, b}(\varepsilon)\, U^a V^b,$$
where every $\gamma_{a, b}(\varepsilon)$ is a polynomial in $\alpha_1, \dots, \alpha_{p_1}, \beta_{p_1+1}, \dots, \beta_5 \in K[[\varepsilon]]$, hence $\gamma_{a, b}(\varepsilon) \in K[[\varepsilon]]$ ($v_\varepsilon(\gamma_{a, b}) \ge 0$). Thus
$$\widehat{L}_\varepsilon(U^p V^q) = -\sum_{a + b < m} \gamma_{a, b}(\varepsilon)\, \widehat{L}_\varepsilon(U^a V^b).$$
By parts (1)–(2), the $m = 4$ case, and the induction hypothesis on $a + b < m$, every term $\widehat{L}_\varepsilon(U^a V^b)$ on the right-hand side has valuation $\ge \min(0, 1 - r) = 1 - r$ (since $r \ge 1$). Therefore $v_\varepsilon(\widehat{L}_\varepsilon(U^p V^q)) \ge 1 - r$. $\square$

### 2.3 Unconditional $E \cup L$ Additivity for $\mathrm{char}\,K \neq 2, 3$

**Theorem 2.3 (Unconditional Border-Rank Additivity on $E \cup L$ in All Characteristics $\neq 2, 3$).** **[PROVED]**
*Let $K$ be any field with $\mathrm{char}\,K \neq 2, 3$ (including $\mathrm{char}\,K = 5$), let $S \in K^3 \otimes K^3 \otimes K^3$ be a concise $3 \times 3 \times 3$ tensor with smooth determinantal cubic $C_S$, and let $\ell \in (K^3)^* \setminus \{0\}$.*
1. *If $C_S(K) = \emptyset$, then $B_K(S \oplus \langle \ell \rangle) \ge 6$ (with equality $B_K(S \oplus \langle \ell \rangle) = 6 = B_K(S) + 1$ whenever $B_K(S) = 5$, in particular whenever $K$ is infinite and $S \in \sigma_4^{\mathrm{sm}}(K)$).*
2. *If $K$ is infinite, then $B_K(S \oplus \langle \ell \rangle) = B_K(S) + 1$ unconditionally.*

*Proof.* For (1), assume for contradiction that $B_K(S \oplus \langle \ell \rangle) \le 5$. By Lemma 2.1 and Lemma 2.2, the $5$-point moment functional $\widehat{L}_\varepsilon$ satisfies all valuation bounds needed for the $6 \times 6$ block-anti-triangular moment matrix $N(\varepsilon)$ indexed by $\mathcal{I} = (1, U, V, q_1, q_2, U^3)$ (where $q_1, q_2 \in \{U^2, UV, V^2\}$ index a nonsingular $2 \times 2$ submatrix $B$ of the rank-$2$ catalecticant $C_f$ of $f(x, y) = -F_S(x, y, 0) = c_0 x^3 + 3 c_1 x^2 y + 3 c_2 x y^2 + c_3 y^3$, which requires only $3 \in K^\times$). Just as in `Part 5`, Theorem 1.2, every non-block-anti-diagonal permutation in $\det N(\varepsilon)$ has valuation $\ge (A - q) r + q \ge 1$, yielding $\det N(\varepsilon) = -c_0^2 (\det B)^2 + O(\varepsilon) \neq 0$ and contradicting $\mathrm{rank}_{K((\varepsilon))}\, N(\varepsilon) \le 5$. Part (2) combines (1) with the cases $C_S(K) \neq \emptyset$ and $S \notin \sigma_4^{\mathrm{sm}}(K)$ (which require only $\mathrm{char}\,K \neq 2, 3$). $\square$

---

## 3. Rational Clebsch Ternary Quartics with $Q_f(\mathbb{Q}) \neq \emptyset$

Let $K$ be a field of characteristic $0$, and let $f \in K[x, y, z]_4$ be a Clebsch ternary quartic with $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and smooth unique apolar conic $Q_f = V(q) \subset (\mathbb{P}^2_K)^*$, where $\ker \mathrm{Cat}_2(f) = \langle q \rangle$. Assume $Q_f(K) \neq \emptyset$, and fix a $K$-isomorphism $\varphi : \mathbb{P}^1_K \xrightarrow{\sim} Q_f$.

Pulling $f \in \ker(q : \mathrm{Sym}^4 \to \mathrm{Sym}^2) \cong H^0(Q_f, \mathcal{O}_{Q_f}(4))$ back via $\varphi$ yields a binary octic $g_f \in K[s, t]_8$ whose $5 \times 5$ catalecticant $\mathrm{Cat}_4(g_f)$ has full rank $5$. By Sylvester's theorem on the apolar ideal of binary forms (Iarrobino–Kanev 1999, Theorem 1.44), $(g_f)^\perp \subset K[\partial_s, \partial_t]$ is a complete intersection generated by two forms of degrees $d_1 \le d_2$ with $d_1 + d_2 = 8 + 2 = 10$. Since $\mathrm{rank}\,\mathrm{Cat}_4(g_f) = 5$ forces $(g_f)^\perp_4 = 0$, we have $d_1 = d_2 = 5$, so
$$(g_f)^\perp = (P_1, P_2), \qquad P_1, P_2 \in K[\partial_s, \partial_t]_5, \qquad \gcd(P_1, P_2) = 1.$$
Thus the **apolar quintic pencil** $\mathcal{P}(g_f) := \mathbb{P}((g_f)^\perp_5) = \{[a P_1 + b P_2] : [a : b] \in \mathbb{P}^1_K\} \cong \mathbb{P}^1_K$ is always base-point-free.

### 3.1 Exact and Border Rank $\le 5$ Criterion and Decidability Regimes

**Theorem 3.1 (Exact and Border Waring Rank $\le 5$ Criterion on Clebsch Quartics with $Q_f(K) \neq \emptyset$).** **[PROVED]**
*In the setting above ($\mathrm{char}\,K = 0$, $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$, $Q_f$ smooth with $Q_f(K) \neq \emptyset$):*
1. *(Exact weighted rank)* $\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 5 \iff \mathrm{wrank}_K^{\mathrm{wt}}(g_f) \le 5 \iff \mathcal{P}(g_f)$ *contains a **squarefree** nonzero binary quintic splitting completely into $5$ distinct $K$-linear factors.*
2. *(Weighted border rank)* $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5 \iff \underline{\mathrm{wrank}}_K^{\mathrm{wt}}(g_f) \le 5 \iff \mathcal{P}(g_f)$ *contains **any** (possibly non-squarefree) nonzero binary quintic splitting completely into $5$ $K$-linear factors.*
3. *(Local decidability and polynomial-time boundary check)*
   - *Over $K = \mathbb{R}$ and over $K = \mathbb{Q}_p$ (for every prime $p$), both $\mathrm{wrank}_K^{\mathrm{wt}}(f) \le 5$ and $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5$ are unconditionally decidable.*
   - *Over $K = \mathbb{Q}$, deciding whether $\mathcal{P}(g_f)$ contains a **non-squarefree** completely $\mathbb{Q}$-split quintic (i.e., whether $f$ admits a strictly-border, non-exact $\mathbb{Q}$-rational rank-$5$ apolar scheme) is decidable in **polynomial time**.*

*Proof.*
*(1)* Proved in `Part 5`, Theorem 3.3(3) via the Apolarity Lemma for binary forms.

*(2)* ($\Rightarrow$) Suppose $f(\varepsilon) = \sum_{i=1}^5 c_i(\varepsilon) \ell_i(\varepsilon)^4 \in f + \varepsilon K[[\varepsilon]][x, y, z]_4$ witnesses $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5$. Since $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and $\mathrm{rank}\,\mathrm{Cat}_2(f(\varepsilon)) \le 5$, $\ker \mathrm{Cat}_2(f(\varepsilon)) = \langle q(\varepsilon) \rangle$ is a free rank-$1$ $K[[\varepsilon]]$-module with $q(0) = q$, and every $\ell_i(\varepsilon)$ lies on $Q_{f(\varepsilon)} = V(q(\varepsilon))$ over $K((\varepsilon))$. Since $Q_f$ is smooth and $Q_f(K) \neq \emptyset$, Hensel's lemma lifts a $K$-point of $Q_f$ to a $K[[\varepsilon]]$-section of $Q_{f(\varepsilon)}$, yielding a $K[[\varepsilon]]$-isomorphism $\varphi_\varepsilon : \mathbb{P}^1_{K[[\varepsilon]]} \xrightarrow{\sim} Q_{f(\varepsilon)}$ with $\varphi_0 = \varphi$. Pulling $f(\varepsilon)$ back along $\varphi_\varepsilon$ produces $g(\varepsilon) = \sum_{i=1}^5 c_i(\varepsilon) L_i(\varepsilon)^8 \in g_f + \varepsilon K[[\varepsilon]][s, t]_8$ with primitive $L_i(\varepsilon) \in K[[\varepsilon]][s, t]_1$ pairwise non-proportional over $K((\varepsilon))$ (as $\mathrm{rank}\,\mathrm{Cat}_4(g(\varepsilon)) = 5$). Their dual product $h(\varepsilon) := \prod_{i=1}^5 L_i^\perp(\varepsilon) \in K[[\varepsilon]][\partial_s, \partial_t]_5$ is primitive and annihilates $g(\varepsilon)$. Setting $\varepsilon = 0$ yields a nonzero completely $K$-split quintic $h(0) = \prod_{i=1}^5 L_i^\perp(0) \in (g_f)^\perp_5$.

($\Leftarrow$) Conversely, suppose $h_0 = \prod_{i=1}^5 (\alpha_i \partial_s + \beta_i \partial_t) \in (g_f)^\perp_5 \setminus \{0\}$ splits completely over $K$ (possibly with repeated factors). Deform $h_0$ to a **squarefree** completely $K[[\varepsilon]]$-split quintic $h(\varepsilon) = \prod_{i=1}^5 ((\alpha_i + i \gamma_i \varepsilon) \partial_s + (\beta_i + i \delta_i \varepsilon) \partial_t) \in K[[\varepsilon]][\partial_s, \partial_t]_5$ with $h(0) = h_0$ (choosing $(\gamma_i, \delta_i) \in K^2$ so the $5$ factors are pairwise non-proportional over $K((\varepsilon))$). Consider the $K[[\varepsilon]]$-linear apolarity contraction map
$$M_{h(\varepsilon)} : K[[\varepsilon]][s, t]_8 \longrightarrow K[[\varepsilon]][s, t]_3, \qquad g \longmapsto h(\varepsilon)(g).$$
At $\varepsilon = 0$, the transpose of $M_{h_0}$ is multiplication by $h_0 : K[s, t]_3 \to K[s, t]_8$, which is injective because $K[s, t]$ is an integral domain and $h_0 \neq 0$; hence $M_{h_0}$ is **surjective** ($\mathrm{char}\,K = 0$). By Nakayama's lemma, $M_{h(\varepsilon)}$ is surjective onto the free $K[[\varepsilon]]$-module $K[[\varepsilon]][s, t]_3$, so $\ker M_{h(\varepsilon)}$ is a free rank-$5$ $K[[\varepsilon]]$-module whose reduction mod $\varepsilon$ is $\ker M_{h_0}$. Since $g_f \in \ker M_{h_0}$, there exists $g(\varepsilon) \in \ker M_{h(\varepsilon)}$ with $g(0) = g_f$. Over $F = K((\varepsilon))$, $h(\varepsilon)$ is a squarefree product of $5$ distinct $F$-linear forms $L_1^\perp(\varepsilon), \dots, L_5^\perp(\varepsilon)$, so by the Apolarity Lemma $\ker(M_{h(\varepsilon)} \otimes F) = \mathrm{span}_F\{L_1(\varepsilon)^8, \dots, L_5(\varepsilon)^8\}$, giving $g(\varepsilon) = \sum_{i=1}^5 c_i(\varepsilon) L_i(\varepsilon)^8$ and hence (via $\varphi$) $\underline{\mathrm{wrank}}_K^{\mathrm{wt}}(f) \le 5$.

*(3)* Over $K = \mathbb{R}$ and $K = \mathbb{Q}_p$, the existence of $(a, b) \in K^2 \setminus \{(0, 0)\}$ such that $a P_1 + b P_2$ splits into $5$ (distinct or arbitrary) $K$-linear factors is a first-order sentence in the theory of real closed fields (decidable by Tarski–Seidenberg quantifier elimination) and in the theory of $p$-adically closed fields (decidable by Macintyre's quantifier elimination). Over $K = \mathbb{Q}$, a nonzero member $a P_1 + b P_2 \in \mathcal{P}(g_f)$ is non-squarefree iff $[a : b] \in \mathbb{P}^1(\mathbb{Q})$ is a root of the binary discriminant $\Delta(a P_1 + b P_2) \in \mathbb{Q}[a, b]_8$ (which is not identically zero since $\mathcal{P}(g_f)$ is base-point-free in characteristic $0$, by Bertini's theorem). Finding all rational roots of this degree-$\le 8$ polynomial and testing complete $\mathbb{Q}$-splitting of $a P_1 + b P_2$ at each of the at most $8$ rational roots takes polynomial time via LLL factorization. $\square$

---

### 3.2 Explicit Integer Counterexample: $Q_f(\mathbb{Q}) \neq \emptyset$ Is Insufficient Even Over $\mathbb{R}$

**Proposition 3.2 (Explicit Clebsch Quartic Passing $Q_f(\mathbb{Q}) \neq \emptyset$ Yet Failing $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}} \le 5$).** **[PROVED]**
*Consider the explicit $9$-term integer ternary quartic*
$$f_{\mathrm{split}}(x, y, z) := 20x^4 - 64x^3 z - 96x^2 y^2 + 72x^2 z^2 + 144x y^2 z - 32x z^3 + 12y^4 - 48y^2 z^2 + 5z^4 \in \mathbb{Z}[x, y, z]_4.$$
*Then:*
1. $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{split}}) = 5$, *and its unique apolar conic is the smooth $\mathbb{Q}$-split conic*
   $$Q_{f_{\mathrm{split}}} = \{u w - v^2 = 0\} \subset (\mathbb{P}^2_{\mathbb{Q}})^* \qquad \bigl(Q_{f_{\mathrm{split}}}(\mathbb{Q}) \neq \emptyset\bigr).$$
2. *Under the $\mathbb{Q}$-isomorphism $\varphi : \mathbb{P}^1_{\mathbb{Q}} \xrightarrow{\sim} Q_{f_{\mathrm{split}}}$, $[s : t] \mapsto [s^2 : s t : t^2]$, the pulled-back binary octic is*
   $$g_{f_{\mathrm{split}}}(s, t) = 20 s^8 - 448 s^6 t^2 + 840 s^4 t^4 - 224 s^2 t^6 + 5 t^8$$
   *(with $\det \mathrm{Cat}_4(g_{f_{\mathrm{split}}}) = 256 \neq 0$), and its apolar quintic pencil $\mathcal{P}(g_{f_{\mathrm{split}}})$ is spanned by*
   $$P_1(\partial_s, \partial_t) = \partial_s(\partial_s^2 + \partial_t^2)^2, \qquad P_2(\partial_s, \partial_t) = \partial_t(\partial_s^2 + 2\partial_t^2)^2.$$
3. *Every nonzero real quintic $a P_1 + b P_2$ ($a, b \in \mathbb{R}$) has **exactly one** real root in $\mathbb{P}^1(\mathbb{R})$. Consequently,*
   $$\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f_{\mathrm{split}}) = 5 \;<\; 6 \;\le\; \underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{split}}) \;\le\; \underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f_{\mathrm{split}}).$$

*Proof.*
*(1)–(2)* Direct computation verifies $(\partial_x \partial_z - \partial_y^2)(f_{\mathrm{split}}) = 0$ and $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{split}}) = 5$. With binomial-normalized coefficients $(a_0, \dots, a_8) = (20, 0, -16, 0, 12, 0, -8, 0, 5)$ for $g_{f_{\mathrm{split}}} = \sum_{k=0}^8 \binom{8}{k} a_k s^{8-k} t^k$, direct differentiation verifies $P_1(g_{f_{\mathrm{split}}}) = P_2(g_{f_{\mathrm{split}}}) = 0$ and $\det \mathrm{Cat}_4(g_{f_{\mathrm{split}}}) = 256 \neq 0$, so $(g_{f_{\mathrm{split}}})^\perp_5 = \langle P_1, P_2 \rangle$.

*(3)* For $a = 0$, $P_2(s, t) = t(s^2 + 2 t^2)^2$ has only the single real root $[1 : 0] \in \mathbb{P}^1(\mathbb{R})$. For $a \neq 0$ (rescale $a = 1$), $P_1(s, t) + b P_2(s, t) = 0$ does not vanish at $t = 0$, so every real root has $t = 1$ and satisfies $R(s) = -b$, where $R(s) := \frac{s(s^2 + 1)^2}{(s^2 + 2)^2}$. Differentiating gives
$$R'(s) = \frac{(s^2 + 1)(s^4 + 7 s^2 + 2)}{(s^2 + 2)^3} > 0 \qquad \forall\, s \in \mathbb{R}.$$
Since $R : \mathbb{R} \to \mathbb{R}$ is strictly increasing with $\lim_{s \to \pm\infty} R(s) = \pm\infty$, $R(s) = -b$ has a unique real solution for every $b \in \mathbb{R}$. Hence $\mathcal{P}(g_{f_{\mathrm{split}}})$ contains no totally real quintic, and Theorem 3.1(2) yields $\underline{\mathrm{wrank}}_{\mathbb{R}}^{\mathrm{wt}}(f_{\mathrm{split}}) \ge 6$, while $\underline{\mathrm{wrank}}_{\mathbb{C}}^{\mathrm{wt}}(f_{\mathrm{split}}) = 5$ since $\mathrm{rank}\,\mathrm{Cat}_2(f_{\mathrm{split}}) = 5$. $\square$

---

### 3.3 The $S_5$-Splitting Curve, Genus-$3$ Discriminant Obstruction, and Faltings Finiteness

Let $\mathcal{P} = \langle P_1, P_2 \rangle \cong \mathbb{P}^1_{\mathbb{Q}}$ be the base-point-free apolar quintic pencil of $g_f \in \mathbb{Q}[s, t]_8$, defining the degree-$5$ morphism $\pi : \mathbb{P}^1_{\mathbb{Q}} \to \mathbb{P}^1_{\mathbb{Q}}$, $[s : t] \mapsto [P_1(s, t) : P_2(s, t)]$, with binary octic discriminant $\Delta_{\mathcal{P}}(a, b) := \Delta(a P_1 + b P_2) \in \mathbb{Q}[a, b]_8$.

Define:
- the **ordered splitting curve** $X_{\mathcal{P}}$: the smooth projective model of the Galois closure of $\pi : \mathbb{P}^1 \to \mathbb{P}^1$ (the normalization of the main component of $(\mathbb{P}^1)^{\times_{\mathbb{P}^1} 5} \setminus \Delta_{\mathrm{diag}}$);
- the **discriminant hyperelliptic curve** $Y_{\mathcal{P}}$: the smooth projective model of
  $$Y_{\mathcal{P}} : \quad y^2 = \Delta_{\mathcal{P}}(a, b) \qquad \text{in } \mathbb{P}(1, 1, 4).$$

**Theorem 3.3 (Riemann–Hurwitz Genera and Faltings Finiteness of $\mathbb{Q}$-Rational Rank-$5$ Decompositions).** **[PROVED modulo Faltings (1983)]**
*Let $f \in \mathbb{Q}[x, y, z]_4$ be a Clebsch ternary quartic with $\mathrm{rank}\,\mathrm{Cat}_2(f) = 5$ and smooth apolar conic $Q_f(\mathbb{Q}) \neq \emptyset$, with apolar quintic pencil $\mathcal{P} = \mathcal{P}(g_f)$.*
1. *(Hyperelliptic discriminant obstruction)* *Every $\mathbb{Q}$-rational exact weighted rank-$5$ Waring decomposition $f = \sum_{i=1}^5 c_i \ell_i^4$ projects to a non-Weierstrass $\mathbb{Q}$-rational point of $Y_{\mathcal{P}}$ (and lifts to $|G|$ $\mathbb{Q}$-rational points of $X_{\mathcal{P}}$, where $G \subseteq S_5$ is the geometric monodromy group of $\pi$).*
2. *(Generic Riemann–Hurwitz spectrum)* *For a generic (simply branched) pencil $\mathcal{P}$—meaning $\Delta_{\mathcal{P}}(a, b)$ is squarefree of degree $8$, so $\pi$ has $8$ simple branch points with transposition monodromy generating $G = S_5$—the curves $X_{\mathcal{P}}$ and its natural quotients $X_{\mathcal{P}}/H \to \mathbb{P}^1$ have the exact degrees and genera:*

   | Curve $X_{\mathcal{P}}/H$ | Subgroup $H \subseteq S_5$ | Degree $d = [S_5 : H]$ | Fixed cosets $f_H$ of $(1\,2)$ | Genus $g = d - 2 f_H + 1$ |
   |---|---|---|---|---|
   | $X_{\mathcal{P}}$ (ordered $5$-tuples) | $\{1\}$ | $120$ | $0$ | **$121$** |
   | $X_{\mathcal{P}}/S_2$ (ordered triples) | $S_2$ | $60$ | $6$ | **$49$** |
   | $X_{\mathcal{P}}/S_3$ (ordered pairs) | $S_3$ | $20$ | $6$ | **$9$** |
   | $X_{\mathcal{P}}/(S_2 \times S_3)$ (unordered pairs) | $S_2 \times S_3$ | $10$ | $4$ | **$3$** |
   | $Y_{\mathcal{P}} = X_{\mathcal{P}}/A_5$ (discriminant curve) | $A_5$ | $2$ | $0$ | **$3$** |
   | $\mathbb{P}^1 = X_{\mathcal{P}}/S_4$ (single root) | $S_4$ | $5$ | $3$ | **$0$** |

3. *(Faltings finiteness)* *Whenever $\Delta_{\mathcal{P}}(a, b)$ has at least $5$ roots of odd multiplicity over $\overline{\mathbb{Q}}$ (in particular, for every generic simply branched Clebsch quartic, where $g(Y_{\mathcal{P}}) = 3$ and $g(X_{\mathcal{P}}) = 121$), we have $g(Y_{\mathcal{P}}) \ge 2$, hence $|Y_{\mathcal{P}}(\mathbb{Q})| < \infty$ by Faltings' theorem. Consequently, $f$ admits **at most finitely many $\mathbb{Q}$-rational weighted rank-$5$ Waring decompositions** (even though its complex rank-$5$ fibre has dimension $1$).*

*Proof.*
*(1)* If $a P_1 + b P_2 = c \prod_{i=1}^5 (\alpha_i s + \beta_i t)$ splits into $5$ distinct $\mathbb{Q}$-linear factors over $\mathbb{Q}$ ($c \in \mathbb{Q}^\times$), then its discriminant is
$$\Delta_{\mathcal{P}}(a, b) = c^8 \prod_{1 \le i < j \le 5} (\alpha_i \beta_j - \alpha_j \beta_i)^2 = \Bigl(c^4 \prod_{1 \le i < j \le 5} (\alpha_i \beta_j - \alpha_j \beta_i)\Bigr)^2 \in (\mathbb{Q}^\times)^2,$$
yielding two non-Weierstrass $\mathbb{Q}$-points $([a : b], \pm y) \in Y_{\mathcal{P}}(\mathbb{Q})$ (and $|G|$ distinct $\mathbb{Q}$-points on $X_{\mathcal{P}}(\mathbb{Q})$ corresponding to all orderings of the $5$ roots in the $G$-orbit).

*(2)* For a degree-$5$ cover $\pi : \mathbb{P}^1 \to \mathbb{P}^1$, Riemann–Hurwitz gives $\deg R_\pi = 2(5) - 2 = 8$. When $\Delta_{\mathcal{P}}$ is squarefree of degree $8$, $\pi$ has $8$ distinct simple branch points, each with monodromy a transposition $\tau \in S_5$; since $\mathbb{P}^1$ is connected, these transpositions generate a transitive subgroup of $S_5$, which must be all of $S_5$. For any subgroup $H \subseteq S_5$ of index $d = 120 / |H|$, the cover $\psi_H : X_{\mathcal{P}}/H \to \mathbb{P}^1$ of degree $d$ is unramified outside the $8$ branch points, and over each branch point the transposition $\tau$ acts on $S_5 / H$ with $f_H$ fixed cosets and $(d - f_H)/2$ $2$-cycles, contributing $(d - f_H)/2$ to $\deg R_{\psi_H}$. By Riemann–Hurwitz,
$$2 g(X_{\mathcal{P}}/H) - 2 = -2 d + 8 \cdot \frac{d - f_H}{2} = 2 d - 4 f_H \implies g(X_{\mathcal{P}}/H) = d - 2 f_H + 1.$$
Evaluating $f_H = \frac{1}{|H|}\#\{g \in S_5 : g^{-1} \tau g \in H\}$ for $H = \{1\}, S_2, S_3, S_2 \times S_3, A_5, S_4$ gives $f_H = 0, 6, 6, 4, 0, 3$ and $g = 121, 49, 9, 3, 3, 0$, respectively.

*(3)* If $\Delta_{\mathcal{P}}(a, b)$ has $2m \ge 6$ (or $2m - 1 \ge 5$) roots of odd multiplicity over $\overline{\mathbb{Q}}$, then the smooth hyperelliptic curve $Y_{\mathcal{P}}$ has genus $g(Y_{\mathcal{P}}) = \lfloor (r_{\mathrm{odd}} - 1)/2 \rfloor \ge 2$. By Faltings' theorem (1983), $Y_{\mathcal{P}}(\mathbb{Q})$ is finite. Since each $\mathbb{Q}$-rational exact rank-$5$ decomposition of $f$ is uniquely determined by its apolar quintic $[a : b] \in \mathbb{P}^1(\mathbb{Q})$, which by (1) is the image of a point in $Y_{\mathcal{P}}(\mathbb{Q})$, there are at most finitely many such decompositions. $\square$

---

## 4. Open Problems

1. **Effective Decidability and Hasse Principle on the $S_5$-Splitting Curve $X_{\mathcal{P}(g_f)}$.** **[OPEN]** Theorem 3.3 proves that for a generic Clebsch quartic $f \in \mathbb{Q}[x, y, z]_4$ with $Q_f(\mathbb{Q}) \neq \emptyset$, $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}}(f) \le 5$ is governed by $\mathbb{Q}$-points on the genus-$121$ curve $X_{\mathcal{P}}$ (projecting to the genus-$3$ hyperelliptic curve $Y_{\mathcal{P}}$). Is deciding $\mathrm{wrank}_{\mathbb{Q}}^{\mathrm{wt}}(f) \le 5$ (equivalently $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f) \le 5$ off the $8$-point discriminant locus) algorithmic, and does there exist an explicit integer Clebsch quartic $f$ with $Q_f(\mathbb{Q}) \neq \emptyset$ and $\underline{\mathrm{wrank}}_{\mathbb{Q}_v}^{\mathrm{wt}}(f) = 5$ for all $v \le \infty$ yet $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f) \ge 6$?
2. **Characteristics $2$ and $3$ for $4 \times 4 \times 3$ Border-Rank Additivity on $E \cup L$.** **[OPEN]** Theorem 2.3 closes $\mathrm{char}\,K = 5$ completely, leaving only $\mathrm{char}\,K \in \{2, 3\}$ for shared-third-mode $4 \times 4 \times 3$ tensors $S \oplus \langle \ell \rangle$ (whereas Theorem 1.2 for $n \times n \times n$ tensors $S \oplus \langle 1 \rangle^{\oplus (n-3)}$ already holds in all characteristics, including $2$ and $3$).
3. **Rational Points and Hasse Principle on $\mathrm{VSP}(f, 6) \cong V_{22}$.** **[OPEN]** For smooth ternary quartics $f \in \mathbb{Q}[x, y, z]_4$ off the Clebsch hypersurface, does $\underline{\mathrm{wrank}}_{\mathbb{Q}}^{\mathrm{wt}}(f) \le 6$ satisfy the Hasse principle via Mukai's prime Fano $3$-fold $\mathrm{VSP}(f, 6) \cong V_{22}$, or does it admit a Brauer–Manin / Hasse failure?

---

## References

- A. Clebsch, *Ueber Curven vierter Ordnung*, J. Reine Angew. Math. **59** (1861), 125–145.
- G. Faltings, *Endlichkeitssätze für abelsche Varietäten über Zahlkörpern*, Invent. Math. **73** (1983), 349–366.
- A. Iarrobino and V. Kanev, *Power Sums, Gorenstein Algebras, and Determinantal Loci*, Lecture Notes in Math. **1721**, Springer, 1999.
- J. M. Landsberg, *Tensors: Geometry and Applications*, Graduate Studies in Mathematics **128**, AMS, 2012.
- A. Macintyre, *On definable subsets of $p$-adic fields*, J. Symbolic Logic **41** (1976), 605–610.
- A. Schönhage, *Partial and total matrix multiplication*, SIAM J. Comput. **10** (1981), 434–455.
- Y. Shitov, *Counterexamples to Strassen's direct sum conjecture*, Acta Math. **222** (2019), 363–379.
- V. Strassen, *Vermeidung von Divisionen*, J. Reine Angew. Math. **264** (1973), 184–202.
- A. Tarski, *A Decision Method for Elementary Algebra and Geometry*, RAND Corp., 1948.
