# Complete $3 \times 3 \times 3$ Stratification at Rank and Border-Rank $\le 4$, and Algebraic Border-Rank Field-Descent Gaps on the Escape Locus

## Abstract

We establish two main results completing the arithmetic and boundary theory of low-rank $3 \times 3 \times 3$ tensors and rational border rank:

1. **Complete Stratification of $3 \times 3 \times 3$ Tensors at $\mathrm{rank}_K(T) \le 4$ and $B_K(T) \le 4$ (§1–§5).**
   Over any infinite field $K$ of characteristic $\neq 2, 3$, we classify **every** stratum of the determinantal plane cubic $C_T = \{\det(x_0 A_0 + x_1 A_1 + x_2 A_2) = 0\} \subset \mathbb{P}^2_K$ for $T \in K^3 \otimes K^3 \otimes K^3$: non-concise tensors, degenerate webs ($\det \equiv 0$), irreducible nodal and cuspidal cubics, smooth conic plus line (transverse and tangent), three lines (triangle, concurrent, double plus simple, and triple), and smooth cubics.
   - **Universal Border-Rank Criterion (Theorem 5.1).** Across **all** concise $3 \times 3 \times 3$ tensors (smooth and singular alike),
     $$B_K(T) \le 4 \iff \det(\Phi_T) = 0 \quad \text{and} \quad \bigl(\det T \equiv 0 \;\text{ or }\; C_T(K) \neq \emptyset\bigr),$$
     where $\Phi_T$ is the $9 \times 9$ Koszul flattening (whose determinant is Strassen's degree-$9$ equation cutting out $\sigma_4$).
   - **Unconditional Decidability on Every Singular Stratum (Theorem 5.2).** Over $\mathbb{Q}$ (and every number field $K$), **both** $\mathrm{rank}_K(T) \le 4$ and $B_K(T) \le 4$ are **unconditionally decidable** on the union of all non-concise, degenerate, reducible, and singular strata—reducing to linear algebra, polynomial factorisation, square-testing, and Hasse–Minkowski for plane conics $Q(K) \neq \emptyset$. No norm-1 torus or Brauer obstruction survives on any singular stratum.
   - **Strict Concentration on $\chi(C_T) = 0$ (Corollary 5.3).** Consequently, the **entire** arithmetic/Mordell–Weil/$\Sha$ obstruction for both $\mathrm{rank}_{\mathbb{Q}}(T) \le 4$ and $B_{\mathbb{Q}}(T) \le 4$ in $3 \times 3 \times 3$ is supported **strictly** on the smooth genus-one stratum $\chi(C_T) = 0$, where $B_{\mathbb{Q}} \le 4$ isolates $\Sha(E/\mathbb{Q})[3]$ ($C_T(\mathbb{Q}) \neq \emptyset$) and $\mathrm{rank}_{\mathbb{Q}} \le 4$ layers the Mordell–Weil threshold ($|E(\mathbb{Q})| \ge 8$ or $\mathbb{Z}/6, \bar{h} = 0$) on top of it.

2. **Algebraic Border-Rank Field-Descent Gaps on the Escape Locus & Border-Rank Hasse Failures (§6).**
   We completely resolve the existence of algebraic border-rank field-descent gaps $B_{\mathbb{C}}(T) \le r < B_{\mathbb{Q}}(T)$ on the secant escape locus $\mathrm{Esc}_r(\mathbb{Q}) \cap \sigma_r$:
   - In $2 \times 2 \times 2$ at $r = 2$, **no** gap occurs on $\mathrm{Esc}_2(\mathbb{Q}) = \{\mathrm{Det} = 0\}$ ($B_{\mathbb{Q}} = B_{\mathbb{C}} \le 2$ everywhere on $\mathrm{Esc}_2(\mathbb{Q})$), whereas off $\mathrm{Esc}_2$ a nonsplit tensor $T_d$ gives an interior gap $2 < 3$ (Proposition 6.1).
   - In $3 \times 3 \times 3$ at $r = 4$ (where $\mathrm{Esc}_4 = \sigma_4$ because the secant sum map $\mu_4$ has $2$-dimensional generic fibres), the explicit $9$-entry symmetric integer tensor
     $$T_{\mathrm{gap}}(x, y, z) = \begin{pmatrix} x & z & y \\ z & 2y & x \\ y & x & 4z \end{pmatrix}$$
     has smooth determinantal cubic $x^3 + 2y^3 + 4z^3 - 10xyz = 0$ with $C_{T_{\mathrm{gap}}}(\mathbb{Q}_2) = \emptyset$, yielding $B_{\mathbb{C}}(T_{\mathrm{gap}}) = 4 < 5 \le B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) \le B_{\mathbb{Q}}(T_{\mathrm{gap}})$ (Theorem 6.2).
   - In $4 \times 4 \times 4$ at $r = 4$ (where $\mu_4: \widehat{C}^4 \to \sigma_4 \subset \mathbb{A}^{64}$ is **generically finite** with proper escape locus $\mathrm{Esc}_4 \subsetneq \sigma_4$), the direct sum $T = W \oplus N$ of the $W$-state and a nonsplit $2 \times 2 \times 2$ tensor lies on the strict complex gap $\mathrm{Esc}_4(\mathbb{Q}) \cap (\sigma_4 \setminus \mu_4(\widehat{C}^4(\mathbb{C})))$ and satisfies $B_{\mathbb{C}}(W \oplus N) = 4 < 5 = B_{\mathbb{Q}}(W \oplus N)$ (Theorem 6.3).
   - **Border-Rank Hasse Failures (Theorem 6.4).** A smooth tensor $T \in \sigma_4^{\mathrm{sm}}(\mathbb{Q}) \subset \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$ violates the Hasse principle for border rank ($B_{\mathbb{Q}_v}(T) = 4$ for all places $v \le \infty$, yet $B_{\mathbb{Q}}(T) \ge 5$) **if and only if** $[C_T] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$; conversely, every triple $(E, P, [C])$ with $E/\mathbb{Q}$ elliptic, $P \in E[2](\mathbb{Q}) \setminus \{0\}$, and $[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$ produces such a $3 \times 3 \times 3$ tensor $T$.

---

## Summary of Results

| # | Result | Status | Section |
|---|---|---|---|
| Lem 1.1 | Every non-concise $3 \times 3 \times 3$ tensor over an infinite field $K$ has $\mathrm{rank}_K(T) \le 4$ and $B_K(T) \le 4$ | **PROVED** (modulo Grigoriev–Ja'Ja' pencil-rank formula) | §1.2 |
| Lem 1.2 | Universal Specialization Obstruction: concise $n \times n \times 3$ with $\det T \not\equiv 0$ and $B_K(T) \le n + 1 \implies C_T(K) \neq \emptyset$ | **PROVED** | §1.3 |
| Thm 1.3 | Smooth $3 \times 3 \times 3$ border-rank criterion: $B_K(T) \le 4 \iff 2L_T = 0$ and $C_T(K) \neq \emptyset$ | ($\Rightarrow$) **PROVED**; ($\Leftarrow$) **PROVED MODULO** Ishitsuka Thm 5.2 | §1.3 |
| Thm 2.1 | Stratum (v) ($\det T \equiv 0$): exact classification into 3 orbits ($\mathfrak{so}_3$, v-B1, v-B2), exact $\mathrm{rank}_K$ and $B_K$, decidable | **PROVED** (modulo Atkinson–Lloyd / Eisenbud–Harris for constant-rank-$2$ webs) | §2 |
| Thm 3.1 | Strata (i)–(ii) (irreducible nodal & cuspidal cubics): $B_K(T) \le 4 \iff \mathrm{rank}_K(T) \le 4 \iff \det(\Phi_T) = 0$ (both split and non-split nodes) | **PROVED** | §3 |
| Lem 4.1 | Conic Rational-Point Obstruction: $C_T = Q \cup L$ and $\mathrm{rank}_K(T) \le 4 \implies Q(K) \neq \emptyset$ | **PROVED** | §4.1 |
| Thm 4.2 | Stratum (iii) ($C_T = Q \cup L$, transverse & tangent): $B_K \le 4 \iff \det(\Phi_T) = 0$; $\mathrm{rank}_K \le 4 \iff \det(\Phi_T) = 0$ and $Q(K) \neq \emptyset$ | $\mathrm{rank}_K \le 4$ **PROVED**; $B_K \le 4$ **PROVED** (except $(0,0)$ transverse with $Q(K)=\emptyset$: **PROVED MODULO** Ishitsuka Thm 5.2) | §4.2 |
| Thm 4.3 | Stratum (iv-a) (triangle $L_1 \cup L_2 \cup L_3$): exact classification across Galois Types $1+1+1$, $2+1$, and $3$ | $\mathrm{rank}_K \le 4$ **PROVED**; $B_K \le 4$ **PROVED** (except Type 2 $(0,0,0)$: **PROVED MODULO** Ishitsuka Thm 5.2) | §4.3 |
| Thm 4.4 | Strata (iv-b, c, d) (concurrent lines, double+simple, triple line): exact reduction to nilpotent Cases N1, N2-a, N2-b; complete $\mathrm{rank}_K$ and $B_K$ criteria | **PROVED** | §4.4 |
| Thm 5.1 | Universal $3 \times 3 \times 3$ border-rank criterion across all concise strata: $B_K(T) \le 4 \iff \det(\Phi_T) = 0$ and ($\det T \equiv 0$ or $C_T(K) \neq \emptyset$) | ($\Rightarrow$) **PROVED**; ($\Leftarrow$) **PROVED MODULO** Ishitsuka Thm 5.2 on smooth & two Hensel-perturbed loci | §5 |
| Thm 5.2 | Unconditional decidability of $\mathrm{rank}_K(T) \le 4$ and $B_K(T) \le 4$ on every non-smooth stratum over number fields | **PROVED** (modulo Ishitsuka Thm 5.2 for the two Hensel-perturbed $B_K \le 4$ loci) | §5 |
| Cor 5.3 | Entire arithmetic/Mordell–Weil/$\Sha$ wall in $3 \times 3 \times 3$ at rank/border-rank $\le 4$ is supported strictly on the smooth $\chi(C_T) = 0$ stratum | **PROVED** (same scope as Thm 5.2) | §5 |
| Prop 6.1 | $2 \times 2 \times 2$ at $r = 2$: $\mathrm{Esc}_2 = \{\mathrm{Det} = 0\}$ has **no** border-rank gap ($B_{\mathbb{Q}} = B_{\mathbb{C}} \le 2$); $T_d$ is an interior gap | **PROVED** | §6.1 |
| Thm 6.2 | Explicit $3 \times 3 \times 3$ algebraic border-rank gap on $\mathrm{Esc}_4(\mathbb{Q}) = \sigma_4(\mathbb{Q})$: $T_{\mathrm{gap}}$ has $B_{\mathbb{C}} = 4 < 5 \le B_{\mathbb{Q}_2} \le B_{\mathbb{Q}}$ (and cubic field $E/\mathbb{Q}$ has $B_{\mathbb{C}} = 3 < 5 \le B_{\mathbb{Q}}$) | **PROVED** | §6.2 |
| Thm 6.3 | Explicit $4 \times 4 \times 4$ gap on the **proper** escape locus $\mathrm{Esc}_4 \subsetneq \sigma_4$ of a generically finite secant map: $W \oplus N$ has $B_{\mathbb{C}} = 4 < 5 = B_{\mathbb{Q}}$ and $R_{\mathbb{C}} = 5$ | **PROVED** | §6.3 |
| Thm 6.4 | Border-rank Hasse failures in $3 \times 3 \times 3$: exact equivalence with $[C_T] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$ and unconditional construction from any $(E, P, [C])$ with $P \in E[2](\mathbb{Q}) \setminus \{0\}$ | Equivalence **PROVED MODULO** Ishitsuka Thm 5.2; construction of $T$ from $(E, P, [C])$ **PROVED** | §6.4 |

---

## 1. Preliminaries: Koszul Flattening, Non-Concise Tensors, and the Smooth Border-Rank Criterion

### 1.1 Notation, Strassen's Equation, and Algebraic Border Rank

Throughout, $K$ is an infinite field of characteristic $\neq 2, 3$ (primarily $K = \mathbb{Q}$ or a number field for decidability theorems), and $\overline{K}$ is its algebraic closure. For a $3$-tensor $T \in X \otimes Y \otimes Z \cong K^{n_1} \otimes K^{n_2} \otimes K^{n_3}$:

- **Exact rank** $\mathrm{rank}_K(T)$ (also written $R_K(T)$) is the minimum $r$ such that $T = \sum_{i=1}^r a_i \otimes b_i \otimes c_i$ with $a_i \in X, b_i \in Y, c_i \in Z$.
- **Algebraic border rank** $B_K(T)$ is the minimum $r$ such that there exist vectors $a_i(\varepsilon), b_i(\varepsilon), c_i(\varepsilon) \in K[\varepsilon]^{n_j}$ and an integer $h \ge 0$ with
  $$\sum_{i=1}^r a_i(\varepsilon) \otimes b_i(\varepsilon) \otimes c_i(\varepsilon) = \varepsilon^h T + O(\varepsilon^{h+1}).$$
  Equivalently, there exist $a_i(t), b_i(t), c_i(t) \in K((t))^{n_j}$ whose tensor sum $T(t) = \sum_{i=1}^r a_i(t) \otimes b_i(t) \otimes c_i(t)$ lies in $K[[t]]^{n_1} \otimes K[[t]]^{n_2} \otimes K[[t]]^{n_3}$ with $T(0) = T$. Over $\overline{K}$ of characteristic $0$, $B_{\overline{K}}(T) \le r \iff T \in \sigma_r$ (the Zariski closure of rank-$\le r$ tensors).
- **Conciseness.** $T$ is *concise* if all three flattenings $X^* \to Y \otimes Z$, $Y^* \to X \otimes Z$, $Z^* \to X \otimes Y$ are injective.
- **Determinantal cubic.** For $T \in K^3 \otimes K^3 \otimes K^3$, view $T$ as a $3 \times 3$ matrix of linear forms $T(x) = x_0 A_0 + x_1 A_1 + x_2 A_2$ on $Z^* \cong K^3$. Its determinantal cubic is $C_T = V(\det T(x)) \subset \mathbb{P}(Z^*) \cong \mathbb{P}^2_K$. Permuting the three modes $(X, Y, Z)$ yields the three determinantal cubics $C_T^{(X)}, C_T^{(Y)}, C_T^{(Z)}$; both $\mathrm{rank}_K(T)$ and $B_K(T)$ are invariant under $\mathrm{GL}_3(K)^3$ and under mode permutations.
- **Koszul flattening and Strassen's degree-$9$ equation.** For $T \in A \otimes B \otimes C$ ($\dim A = \dim B = \dim C = 3$), the $p = 1$ Koszul flattening (Landsberg–Ottaviani) is the linear map
  $$\Phi_T : B^* \otimes A \longrightarrow \Lambda^2 A \otimes C, \qquad b^* \otimes a \longmapsto a \wedge T(b^*).$$
  For a rank-$1$ tensor $a_0 \otimes b_0 \otimes c_0$, $\mathrm{im}(\Phi_{a_0 \otimes b_0 \otimes c_0}) \subseteq (a_0 \wedge A) \otimes c_0$ has dimension $2$, so $\mathrm{rank}(\Phi_T) \le 2r$ whenever $B_{\overline{K}}(T) \le r$. For $r = 4$, $\mathrm{rank}(\Phi_T) \le 8 < 9$, so the degree-$9$ $\mathrm{SL}_3^3$-invariant $\det(\Phi_T)$ vanishes identically on $\sigma_4$. Since $\sigma_4 \subset \mathbb{A}^{27}$ is an irreducible hypersurface of degree $9$ (Strassen) and $\det(\Phi_T) \not\equiv 0$ (Theorem 2.1 below evaluates $\mathrm{rank}(\Phi_{T_{\mathrm{skew}}}) = 9$), $\det(\Phi_T)$ is a nonzero scalar multiple of Strassen's degree-$9$ invariant $d_9$, and hence
  $$B_{\overline{K}}(T) \le 4 \iff T \in \sigma_4 \iff \det(\Phi_T) = 0.$$

### 1.2 Non-Concise $3 \times 3 \times 3$ Tensors

**Lemma 1.1 (Non-concise $3 \times 3 \times 3$ tensors).** **[PROVED modulo the Grigoriev–Ja'Ja' pencil-rank formula]**
*Let $K$ be any infinite field and let $T \in K^3 \otimes K^3 \otimes K^3$ be non-concise. Then $\mathrm{rank}_K(T) \le 4$ and $B_K(T) \le 4$.*

*Proof.* After permuting the three modes and changing basis over $K$, $T$ lies in $K^2 \otimes K^3 \otimes K^3$, i.e., $T$ is a $3 \times 3$ matrix pencil $A + \lambda B$. By the Kronecker–Weierstrass classification and the Grigoriev–Ja'Ja' exact rank formula over an infinite field $K$, if the Kronecker normal form of $A + \lambda B$ has nonzero column minimal indices $\varepsilon_1, \dots, \varepsilon_{p_+} \ge 1$, nonzero row minimal indices $\eta_1, \dots, \eta_{q_+} \ge 1$, and an $s \times s$ regular block $R(\lambda)$, then
$$\mathrm{rank}_K(T) = \sum_{i=1}^{p_+}(\varepsilon_i + 1) + \sum_{j=1}^{q_+}(\eta_j + 1) + s + \delta_K(R),$$
where $\delta_K(R)$ is the number of non-trivial invariant factors of $R(\lambda)$ that are not squarefree products of linear forms over $K$.
- Since each $L_{\varepsilon_i}$ has size $\varepsilon_i \times (\varepsilon_i + 1)$ and each $L_{\eta_j}^{\mathsf{T}}$ has size $(\eta_j + 1) \times \eta_j$, comparing row and column sums to $3$ gives
  $$2\Bigl(\sum \varepsilon_i + \sum \eta_j + s\Bigr) + (p_+ + q_+) \le 6.$$
- Since $\varepsilon_i, \eta_j \ge 1$, we have $\sum \varepsilon_i + \sum \eta_j \ge p_+ + q_+$, so $3(p_+ + q_+) + 2s \le 6$.
  - If $p_+ + q_+ = 2$, then $s = 0$, $\sum \varepsilon_i + \sum \eta_j = 2$, $\delta_K(R) = 0$, and $\mathrm{rank}_K(T) = 2 + 2 = 4$.
  - If $p_+ + q_+ = 1$, then $s \le 1$, $\delta_K(R) = 0$, and $\mathrm{rank}_K(T) = (\sum \varepsilon_i + \sum \eta_j + s) + 1 \le 2 + 1 = 3$.
  - If $p_+ + q_+ = 0$, then $s \le 3$. For $\delta_K(R) \ge 2$, $R$ would need two invariant factors $p_1 \mid p_2$ each of degree $\ge 2$, forcing $s \ge \deg p_1 + \deg p_2 \ge 4 > 3$, impossible. Thus $\delta_K(R) \le 1$, and $\mathrm{rank}_K(T) = s + \delta_K(R) \le 3 + 1 = 4$.
Hence $B_K(T) \le \mathrm{rank}_K(T) \le 4$. $\square$

### 1.3 Universal Specialization Obstruction and Smooth Border-Rank Criterion

**Lemma 1.2 (Universal Specialization Obstruction).** **[PROVED]**
*Let $K$ be any field, $n \ge 2$, and $T \in K^3 \otimes K^n \otimes K^n$ be concise with $\det T(x) \not\equiv 0$. If $B_K(T) \le n + 1$, then $C_T(K) \neq \emptyset$.*

*Proof.* Assume $B_K(T) \le n + 1$. Then there exists $T(t) = \sum_{i=1}^{n+1} a_i(t) \otimes b_i(t) \otimes c_i(t) \in K[[t]]^3 \otimes K[[t]]^n \otimes K[[t]]^n$ with $a_i, b_i, c_i \in K((t))$ and $T(0) = T$. Over the field $F = K((t))$, $T(t)$ is concise (its flattenings have full rank at $t = 0$, hence over $F$), satisfies $\det T(t)(x) \not\equiv 0$ (since its reduction modulo $t$ is $\det T(x) \not\equiv 0$), and has $\mathrm{rank}_F(T(t)) \le n + 1$.
If fewer than $n$ summands were nonzero, $\det T(t) \equiv 0$; if $n$ summands, $\det T(t)$ is a product of $n$ $F$-linear forms, so $C_{T(t)}(F) \neq \emptyset$. For $n + 1$ summands, conciseness gives two non-proportional forms $c_i(t), c_j(t)$ over $F$, and by Cauchy–Binet,
$$\det T(t)(x) = \sum_{|S| = n} \det(A_S(t))\det(B_S(t)) \prod_{k \in S} c_k(t)(x).$$
Every $n$-subset $S \subset \{1, \dots, n+1\}$ contains $i$ or $j$, so the intersection $p(t) = \{c_i(t) = c_j(t) = 0\} \in \mathbb{P}^2(F)$ lies in $C_{T(t)}(F)$.
Write $p(t) = [x_0(t) : x_1(t) : x_2(t)]$ and multiply by $t^{-\min_m v_t(x_m)}$ so that $x_m(t) \in K[[t]]$ with at least one $x_m(0) \neq 0$. Reducing $\det T(t)(x_0(t), x_1(t), x_2(t)) = 0$ modulo $t$ gives $[x_0(0) : x_1(0) : x_2(0)] \in C_T(K)$. $\square$

For a smooth determinantal cubic $C_T$, recall from `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]` that $L_T := A(-1) \in \mathrm{Pic}^0(C_T)$ where $A = \kappa^* \mathcal{O}_{\mathbb{P}^2}(1)$ is the pullback along the right kernel map $\kappa: C_T \to \mathbb{P}^2$.

**Theorem 1.3 (Exact Border-Rank Criterion on the Smooth Locus).** **[($\Rightarrow$) PROVED; ($\Leftarrow$) PROVED MODULO Ishitsuka arXiv:1512.05167 Thm 5.2]**
*Let $K$ be any field of characteristic $\neq 2$ and $T \in K^3 \otimes K^3 \otimes K^3$ have smooth determinantal cubic $C_T$. Then:*
$$B_K(T) \le 4 \iff \mathrm{rank}_{K((t))}(T) = 4 \iff 2L_T = 0 \text{ and } C_T(K) \neq \emptyset.$$

*Proof.*
($\Rightarrow$) If $B_K(T) \le 4$, then $B_{\overline{K}}(T) \le 4$, so $2L_T = 0$ (Corollary 3.4 of `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`), and $C_T(K) \neq \emptyset$ by Lemma 1.2 (at $n = 3$).

($\Leftarrow$) Suppose $2L_T = 0$ and $O \in C_T(K)$. Over $F = K((t))$, $C_T$ is smooth with $O \in C_T(F)$, and its Jacobian $E = \mathrm{Jac}(C_T)$ is an elliptic curve over $K$ with origin $O \in E(K)$. In local affine coordinates $(z, w)$ at $O$ (e.g., $z = -x/y, w = -1/y$ in a Weierstrass model), $E$ is cut out by $w = z^3 + \dots$ with $\partial_w(0, 0) = 1 \neq 0$. By Hensel's lemma in the complete local ring $K[[t]]$, for every $c \in t K[[t]]$ (for example $c = t^m$, $m = 1, 2, \dots$), there is a unique $w(t) \in t^3 K[[t]]$ giving a point of $E(K[[t]]) = E(F)$. Hence $|E(F)| = \infty \ge 8$. Applying the exact smooth rank-$4$ criterion (Theorem 3.3 of `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, modulo Ishitsuka Thm 5.2) over $F = K((t))$ yields $\mathrm{rank}_F(T) = 4$. Clearing poles in a rank-$4$ decomposition of $T$ over $K((t))$ gives $B_K(T) \le 4$ (and $B_K(T) \ge 4$ since $C_T$ is smooth, whereas every tensor in $\sigma_3$ has completely reducible or vanishing determinant). $\square$

---

## 2. Stratum (v): Degenerate Webs ($\det T \equiv 0$)

**Theorem 2.1 (Classification and Decidability on Stratum (v)).** **[PROVED modulo Atkinson–Lloyd (1980) / Eisenbud–Harris (1988) for constant-rank-$2$ webs]**
*Let $K$ be any infinite field of characteristic $\neq 2$, and let $T \in K^3 \otimes K^3 \otimes K^3$ be concise with $\det T(x) \equiv 0$. Then $T$ lies in exactly one of three $\mathrm{GL}_3(K)^3$-orbits:*

| Orbit | Normal form $T(x, y, z)$ | $\det(\Phi_T)$ | $B_K(T)$ | $\mathrm{rank}_K(T)$ |
|---|---|---|---|---|
| **(v-A)** $\mathfrak{so}_3$ | $\begin{pmatrix} 0 & x & y \\ -x & 0 & z \\ -y & -z & 0 \end{pmatrix}$ | $\neq 0$ | $5$ | $5$ |
| **(v-B1)** | $\begin{pmatrix} z & x & y \\ x & 0 & 0 \\ y & 0 & 0 \end{pmatrix}$ | $0$ | $3$ | $5$ |
| **(v-B2)** | $\begin{pmatrix} 0 & x & y \\ x & 0 & 0 \\ z & 0 & 0 \end{pmatrix}$ | $0$ | $\le 4$ | $4$ |

*In particular, on Stratum (v), $B_K(T) \le 4 \iff \det(\Phi_T) = 0$, and both $B_K(T) \le 4$ and $\mathrm{rank}_K(T) \le 4$ are unconditionally decidable by linear algebra over every computable field $K$ of characteristic $\neq 2$.*

*Proof.* Let $W = \mathrm{span}_K(A_0, A_1, A_2) \subset M_3(K)$ be the $3$-dimensional slice space, with $\det|_W \equiv 0$ and no common left or right kernel.

1. *Classification over $\overline{K}$.*
   - If $W_{\overline{K}}$ contains no rank-$1$ matrix, then every nonzero matrix in $W_{\overline{K}}$ has rank $2$. By the Atkinson–Lloyd / Eisenbud–Harris theorem on $3$-dimensional spaces of $3 \times 3$ matrices of constant rank $2$, $W_{\overline{K}}$ is $\mathrm{GL}_3(\overline{K})^2$-equivalent to $\mathfrak{so}_3(\overline{K})$. Direct evaluation of the $9 \times 9$ Koszul flattening $\Phi_{T_{\mathrm{skew}}}$ gives $\mathrm{rank}(\Phi_{T_{\mathrm{skew}}}) = 9$, so $\det(\Phi_T) \neq 0$, forcing $B_{\overline{K}}(T) = \mathrm{rank}_{\overline{K}}(T) = 5$ (upper bound $5$ follows since $T_{\mathrm{skew}}$ is a $3 \times 3$ pencil of rank $\le 3$ plus one rank-$2$ slice).
   - Otherwise $W_{\overline{K}}$ contains a rank-$1$ matrix; changing basis over $\overline{K}$ puts $E_{11} \in W_{\overline{K}}$. Since $\det(t E_{11} + M) \equiv 0$ for all $M \in W_{\overline{K}}$, the bottom-right $2 \times 2$ minor of every $M \in W_{\overline{K}}$ vanishes, so the projection $W' \subset M_2(\overline{K})$ to rows/cols $\{2, 3\}$ consists of rank-$\le 1$ matrices.
     - If $W' = 0$, then $W_{\overline{K}}$ has a $2 \times 2$ zero block (Type (v-B)).
     - If $\dim W' = 1$ (say $W' = \langle E_{22} \rangle$), then $M_{23} = M_{32} = M_{33} = 0$, so $\det M = -M_{22} M_{13} M_{31} \equiv 0$, forcing $M_{13} \equiv 0$ or $M_{31} \equiv 0$, contradicting conciseness.
     - If $\dim W' = 2$, say row $3$ of $W'$ vanishes ($M_{32} = M_{33} = 0$); then $\det M = M_{31}(M_{12} M_{23} - M_{13} M_{22}) \equiv 0$ with $M_{31} \not\equiv 0$ (conciseness), so the top-right $2 \times 2$ block has rank $\le 1$. Since $(M_{22}, M_{23})$ surjects onto $\overline{K}^2$, $(M_{12}, M_{13})$ is a fixed scalar multiple of $(M_{22}, M_{23})$. Subtracting that multiple of row $2$ from row $1$ puts a $2 \times 2$ zero block in rows $\{1, 3\}$ and columns $\{2, 3\}$, which is again Type (v-B).

2. *Descent and normal forms for Type (v-B).* In Type (v-B), $T(x, y, z)$ has a $2 \times 2$ zero block $\begin{pmatrix} a & b & c \\ d & 0 & 0 \\ e & 0 & 0 \end{pmatrix}$ with $b, c$ linearly independent and $d, e$ linearly independent (by conciseness). The subspace $U = \mathrm{span}(e_2, e_3) = \mathrm{span}_{M \in W} (\ker M)$ and its image $V = \sum_{M \in W} M(U) = \mathrm{span}(e_1)$ are intrinsic and Galois-invariant, hence defined over $K$. Thus Type (v-B) descends automatically to $K$.
   By Grassmann's formula in $(K^3)^*$, $\dim(\mathrm{span}(b, c) \cap \mathrm{span}(d, e)) \in \{1, 2\}$.
   - **Dimension $2$ (Orbit (v-B1)):** After row/column operations on $\{2, 3\}$ and coordinate change in $Z$, $b = d = x$, $c = e = y$, and (by conciseness) $a = z + \alpha x + \beta y$; shifting $z$ gives $T_{\mathrm{vB1}}$.
     - *Border rank $3$:* $(e_1 + \varepsilon e_2)^{\otimes 2} \otimes x + (e_1 + \varepsilon e_3)^{\otimes 2} \otimes y + e_1^{\otimes 2} \otimes (-x - y + \varepsilon z) = \varepsilon T_{\mathrm{vB1}} + O(\varepsilon^2)$.
     - *Exact rank $5$:* Apply the substitution method to $z$. In any rank-$r$ decomposition over $\overline{K}$, some linear form $c_r = z + \alpha x + \beta y$ has nonzero $z$-coefficient; substituting $z = -\alpha x - \beta y$ yields $\begin{pmatrix} -\alpha x - \beta y & x & y \\ x & 0 & 0 \\ y & 0 & 0 \end{pmatrix}$, which by row/column operations is equivalent to the pencil $L_1 \oplus L_1^{\mathsf{T}} = \begin{pmatrix} 0 & x & y \\ x & 0 & 0 \\ y & 0 & 0 \end{pmatrix}$. By the Grigoriev–Ja'Ja' formula, $\mathrm{rank}_{\overline{K}}(L_1 \oplus L_1^{\mathsf{T}}) = (1+1) + (1+1) = 4$. Hence $r - 1 \ge 4$, so $\mathrm{rank}_{\overline{K}}(T_{\mathrm{vB1}}) = 5$ (upper bound $5$: $z E_{11}$ plus $4$ for $L_1 \oplus L_1^{\mathsf{T}}$).
   - **Dimension $1$ (Orbit (v-B2)):** After coordinate change, $\mathrm{span}(b, c) = \mathrm{span}(x, y)$ and $\mathrm{span}(d, e) = \mathrm{span}(x, z)$, giving $b = d = x, c = y, e = z$; subtracting multiples of rows/cols $\{2, 3\}$ from row/col $1$ kills $a$, yielding $T_{\mathrm{vB2}}$. Clearly $\mathrm{rank}_K(T_{\mathrm{vB2}}) \le 4$: $x(E_{12} + E_{21})$ has rank $2$, $y E_{13}$ has rank $1$, and $z E_{31}$ has rank $1$. Since $\det \equiv 0$ excludes rank $3$ for a concise tensor, $\mathrm{rank}_K(T_{\mathrm{vB2}}) = 4$ and $B_K(T_{\mathrm{vB2}}) \le 4$.

Since $U, V$ and $\dim(\mathrm{span}(b,c) \cap \mathrm{span}(d,e))$ are computed by linear algebra over $K$, both predicates are unconditionally decidable. $\square$

---

## 3. Strata (i)–(ii): Irreducible Singular Cubics (Nodal and Cuspidal)

**Theorem 3.1 (Complete Classification of Irreducible Nodal and Cuspidal Cubics).** **[PROVED]**
*Let $K$ be any infinite field of characteristic $\neq 2, 3$, and let $T \in K^3 \otimes K^3 \otimes K^3$ be concise with irreducible singular determinantal cubic $C_T$ and unique singular point $p_0 \in C_T(K)$.*
1. *(Rank-$1$ singular point)* *If $\mathrm{rank}\,T(p_0) = 1$, then $\mathrm{rank}_K(T) = 4$ and $B_K(T) \le 4$ (and $\det(\Phi_T) = 0$).*
2. *(Cuspidal cubic, $\mathrm{rank}\,T(p_0) = 2$)* *If $C_T$ is cuspidal and $\mathrm{rank}\,T(p_0) = 2$, then $\det(\Phi_T) \neq 0$, so $B_{\overline{K}}(T) = \mathrm{rank}_{\overline{K}}(T) = 5$.*
3. *(Nodal cubic, $\mathrm{rank}\,T(p_0) = 2$)* *If $C_T$ is nodal (split or non-split!) and $\mathrm{rank}\,T(p_0) = 2$, then $\operatorname{coker}(T) \cong i_*(L_T(1))$ with $L_T \in \mathrm{Pic}^0(C_T) \setminus \{0\}$, and*
   $$B_K(T) \le 4 \iff \mathrm{rank}_K(T) \le 4 \iff 2L_T = 0 \iff \det(\Phi_T) = 0.$$
*In particular, on the entire union of Strata (i) and (ii), $B_K(T) \le 4 \iff \mathrm{rank}_K(T) \le 4 \iff \det(\Phi_T) = 0$—unconditionally decidable with zero arithmetic or Brauer obstruction.*

*Proof.* Since $p_0$ is the unique singular point of $C_T$, it is $\mathrm{Gal}(\overline{K}/K)$-fixed, hence $p_0 \in C_T(K)$. Projecting from $p_0$ gives a $K$-birational isomorphism $C_T \dashrightarrow \mathbb{P}^1_K$: every $K$-line through $p_0$ other than the tangent line(s) at $p_0$ meets $C_T$ in a unique third point, which lies in $C_T^{\mathrm{sm}}(K)$. Thus $C_T^{\mathrm{sm}}(K)$ is infinite, and the group law on $C_T^{\mathrm{sm}}(K)$ identifies it with:
- $G = \mathbb{G}_m(K) = K^\times$ (split node),
- $G = R^1_{L/K}\mathbb{G}_m(K) = \{u \in L^\times : N_{L/K}(u) = 1\}$ (non-split node with tangent lines conjugate over $L/K$), or
- $G = \mathbb{G}_a(K) = (K, +)$ (cusp).

*(1)* Suppose $\mathrm{rank}\,T(p_0) = 1$. Pick two distinct points $q_1, q_2 \in C_T^{\mathrm{sm}}(K)$ such that the third collinear point $q_3 = h - q_1 - q_2 \in C_T^{\mathrm{sm}}(K)$ is distinct from $q_1, q_2$ (true for generic $q_1, q_2$ since $G$ is infinite). By Bézout's theorem, the $K$-line $\ell$ through $q_1, q_2, q_3$ does not pass through $p_0$. Hence $T|_\ell$ is a $3 \times 3$ matrix pencil whose determinant has three distinct $K$-rational roots, so $T|_\ell$ is simultaneously diagonalisable over $K$ ($\mathrm{rank}_K(T|_\ell) = 3$). Adding the rank-$1$ slice $T(p_0)$ gives $\mathrm{rank}_K(T) \le 3 + 1 = 4$. Since $C_T$ is irreducible, $\mathrm{rank}_K(T) \ge 4$, so $\mathrm{rank}_K(T) = 4$ and $B_K(T) \le 4$.

*(2) and (3)* Suppose $\mathrm{rank}\,T(p_0) = 2$. At every smooth point $p \in C_T^{\mathrm{sm}}(\overline{K})$, $\mathrm{rank}\,T(p) = 2$ (a rank-$\le 1$ point would kill all $2 \times 2$ minors, hence $\nabla \det T(p) = 0$). Thus $\mathcal{F} = \operatorname{coker}(T)$ is locally free of rank $1$ on $C_T$, so $\mathcal{F} \cong i_*(L_T(1))$ for a line bundle $L_T \in \mathrm{Pic}^0(C_T)$ with $H^0(C_T, L_T) = 0$ (hence $L_T \neq \mathcal{O}_{C_T}$). Since $C_T$ is an integral Gorenstein plane cubic with minimal free resolution
$$0 \longrightarrow \mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 3} \xrightarrow{\;T\;} \mathcal{O}_{\mathbb{P}^2}^{\oplus 3} \longrightarrow i_*(L_T(1)) \longrightarrow 0,$$
any two linear determinantal representations of $C_T$ over $K$ with the same $K$-isomorphism class $L_T \in \mathrm{Pic}^0(C_T) \setminus \{0\}$ have isomorphic minimal free resolutions over $K$ (since $H^1(\mathbb{P}^2, \mathcal{O}(-1)) = 0$ and $\mathrm{Hom}(\mathcal{O}, \mathcal{O}(-1)) = 0$), hence are $\mathrm{GL}_3(K)^2$-equivalent! (No external descent theorem is needed here.)

To evaluate $\det(\Phi_T)$ over $\overline{K}$, note that every $L \in \mathrm{Pic}^0(C_{T, \overline{K}}) \setminus \{0\}$ has the form $[P - O]$ for a unique smooth point $P = (x_0, y_0) \in C_T^{\mathrm{sm}}(\overline{K}) \setminus \{O\}$ on a Weierstrass model $y^2 z = x^3 + a x z^2 + b z^3$, realised by the explicit matrix
$$M_P(x, y, z) = \begin{pmatrix} x - x_0 z & -(y + y_0 z) & 0 \\ 0 & x + x_0 z & z \\ -(y - y_0 z) & (a + x_0^2) z & -x \end{pmatrix}.$$
- **Cuspidal** ($a = b = 0$, $P = (u^2, u^3)$, $u \neq 0$): direct calculation gives $\det(\Phi_{M_P}) = -2u^3 \neq 0$ for all $u \neq 0$. Thus every cuspidal tensor with $\mathrm{rank}\,T(p_0) = 2$ lies outside $\sigma_4$, giving $B_{\overline{K}}(T) = \mathrm{rank}_{\overline{K}}(T) = 5$.
- **Nodal** ($a = -3, b = 2$, $y^2 z = (x - z)^2(x + 2z)$, node at $[1:0:1]$, $P = (u^2 - 2, u(u^2 - 3))$ with $u \neq \pm\sqrt{3}$): direct calculation gives $\det(\Phi_{M_P}) = -2u(u^2 - 3)$, which vanishes if and only if $u = 0$, i.e., $P = (-2, 0)$ is the unique nontrivial $2$-torsion point ($2L_T = 0$).
  Conversely, when $2L_T = 0$ on a nodal cubic (split or non-split), $d = -1 \in G[2] \setminus \{1\}$ is the unique $2$-torsion element of the infinite group $G = C_T^{\mathrm{sm}}(K)$, and $|G[2]| = 2$. Hence $\overline{G} = G / \langle d \rangle$ is infinite, so (exactly as in Step 1 of Theorem 3.3 of `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`) there exist three distinct elements $\bar{u}, \bar{v}, \bar{w} \in \overline{G}$ with $\bar{u} \bar{v} \bar{w} = \bar{h}$, lifting to $6$ distinct smooth $K$-points $u, v, w, ud, vd, wd \in C_T^{\mathrm{sm}}(K)$. The four triples $\{u, v, wd\}$, $\{u, w, vd\}$, $\{v, w, ud\}$, $\{ud, vd, wd\}$ lie on four $K$-lines $\ell_i = \{c_i = 0\}$ forming a complete quadrilateral $Q$ inscribed in $C_T^{\mathrm{sm}}$ (none passing through $p_0$, by Bézout). By Lemma 3.2 of `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, $F = \sum_{i=1}^4 \nu_i \prod_{j \neq i} c_j$ with $\nu_i \in K^\times$ (irreducibility of $C_T$), and $T' = \sum_{i=1}^3 \nu_i^{-1} e_i \otimes e_i \otimes c_i + \nu_4^{-1} j \otimes j \otimes c_4$ has $\mathrm{rank}_K(T') = 4$, $C_{T'} = C_T$, $\mathrm{rank}\,T'(p_0) = 2$ (since all $c_i(p_0) \neq 0$), and $L_{T'} = d = L_T$. By minimal-free-resolution uniqueness over $K$, $T \sim_{\mathrm{GL}_3(K)^2} T'$, so $\mathrm{rank}_K(T) = 4$ and $B_K(T) \le 4$. $\square$

---

## 4. Strata (iii)–(iv): Reducible Cubics

### 4.1 The Conic Rational-Point Obstruction

**Lemma 4.1 (Conic Rational-Point Obstruction for $Q \cup L$).** **[PROVED]**
*Let $T \in K^3 \otimes K^3 \otimes K^3$ be concise with $C_T = Q \cup L$, where $Q = V(q)$ is a smooth conic and $L = V(\ell)$ is a line (both automatically defined over $K$). If $\mathrm{rank}_K(T) \le 4$, then $Q(K) \neq \emptyset$.*

*Proof.* Write $T(x) = \sum_{i=1}^4 c_i(x) a_i b_i^{\mathsf{T}}$ over $K$, so by Cauchy–Binet,
$$q(x)\ell(x) = \det T(x) = \sum_{i=1}^4 \mu_i \prod_{j \neq i} c_j(x).$$
- If two $c_i$ are proportional (say $c_3 = c_4$), then $c_3 \mid q\ell$, so $c_3 = \ell$ and $q = \mu_1 c_2 c_3 + \mu_2 c_1 c_3 + (\mu_3 + \mu_4) c_1 c_2$, which vanishes at the $K$-point $\{c_1 = c_2 = 0\} \in Q(K)$.
- Otherwise the four $K$-lines $\ell_i = \{c_i = 0\}$ are distinct, and every pairwise intersection $p_{ij} = \ell_i \cap \ell_j \in \mathbb{P}^2(K)$ satisfies $\det T(p_{ij}) = 0$, hence lies in $Q(K) \cup L(K)$.
  - If some $\ell_i = L$ (say $\ell_4 = L$), then $\mu_4 = 0$ and $q = \mu_1 c_2 c_3 + \mu_2 c_1 c_3 + \mu_3 c_1 c_2$. The three $K$-lines $\ell_1, \ell_2, \ell_3$ cannot be concurrent (else $q$ would be a pair of lines, not a smooth conic), so their pairwise intersections $p_{12}, p_{13}, p_{23}$ are $K$-points of $Q$.
  - If no $\ell_i = L$, then at most three of the six $p_{ij}$ can lie on $L$ unless all four lines pass through a single point of $L$ (which would make $C_T$ three concurrent lines, impossible). Hence at least one $p_{ij} \in Q(K)$. $\square$

### 4.2 Stratum (iii): Smooth Conic Plus Line ($Q \cup L$)

**Theorem 4.2 (Complete Classification of Stratum (iii): $C_T = Q \cup L$).** **[$\mathrm{rank}_K \le 4$ PROVED; $B_K \le 4$ PROVED, except $(0,0)$ transverse with $Q(K) = \emptyset$: PROVED MODULO Ishitsuka Thm 5.2]**
*Let $K$ be an infinite field of characteristic $\neq 2, 3$ and $T \in K^3 \otimes K^3 \otimes K^3$ be concise with $C_T = Q \cup L$ ($Q$ smooth conic, $L$ line). Then:*
1. *$B_K(T) \le 4 \iff \det(\Phi_T) = 0$ (even when $Q(K) = \emptyset$!).*
2. *$\mathrm{rank}_K(T) \le 4 \iff \det(\Phi_T) = 0 \text{ and } Q(K) \neq \emptyset$.*
*In particular, over $\mathbb{Q}$ (and every number field), $B_K(T) \le 4$ is decided by $\det(\Phi_T) = 0$, and $\mathrm{rank}_K(T) \le 4$ is unconditionally decidable via Hasse–Minkowski / Legendre's theorem for $Q(K) \neq \emptyset$.*

*Proof.* Decompose by the behaviour of $\mathcal{F} = \operatorname{coker}(T)$ at $Q \cap L$:

**Case 1: Non-locally-free ($\exists\, p \in Q \cap L$ with $\mathrm{rank}\,T(p) = 1$).**
- *Subcase 1a ($p \in (Q \cap L)(K)$):* Then $p \in Q(K)$, so $Q \cong \mathbb{P}^1_K$ has infinitely many $K$-points. Choose a $K$-line $\ell' \not\ni p$ meeting $Q$ in two distinct $K$-points and $L$ in a third distinct $K$-point. Then $T|_{\ell'}$ has three distinct $K$-rational roots, so $\mathrm{rank}_K(T|_{\ell'}) = 3$; adding $T(p)$ gives $\mathrm{rank}_K(T) = 4$ (and $B_K(T) \le 4$, $\det(\Phi_T) = 0$).
- *Subcase 1b ($Q \cap L = \{p_1, p_2\}$ conjugate over $K(\sqrt{\delta})$ with $\mathrm{rank}\,T(p_1) = \mathrm{rank}\,T(p_2) = 1$):* The pencil $T|_L$ is spanned by two conjugate rank-$1$ matrices $E_1, E_2$, so its image and row space are Galois-invariant $2$-planes over $K$. After $\mathrm{GL}_3(K)^2$, $T(x, y, z) = \begin{pmatrix} a & b & \gamma_1 z \\ c & d & \gamma_2 z \\ \gamma_3 z & \gamma_4 z & \gamma_5 z \end{pmatrix}$ with $L = \{z = 0\}$. Since $z^2 \nmid \det T$, $\gamma_5 \neq 0$; clearing $\gamma_1, \dots, \gamma_4$ via row/column operations with row/col $3$ gives $T = B_{2 \times 2 \times 3} \oplus \langle z \rangle$ where $\det B = q$. Since $a = b = 0$ has a $K$-point in $\mathbb{P}^2(K)$, $Q(K) \neq \emptyset$ automatically, and every concise $2 \times 2 \times 3$ tensor over $K$ is $\mathrm{GL}_2(K)^2$-equivalent to $\mathfrak{sl}_2(K)$, which has $\mathrm{rank}_K = 3$ (spanned by $E_{12}, E_{21}, \binom{1}{-1}(1, 1)$). Thus $\mathrm{rank}_K(T) = 3 + 1 = 4$.

**Case 2: Locally free ($\mathrm{rank}\,T(p) = 2$ everywhere on $Q \cup L$).**
Then $\mathcal{M} = \mathcal{F}(-1) \in \mathrm{Pic}(Q \cup L)$ has bidegree $(d_Q, d_L)$ with $d_Q + d_L = 0$ and $h^0(\mathcal{M}) = 0$, forcing $(d_Q, d_L) \in \{(0, 0), (1, -1), (-1, 1)\}$.
- *Subcase 2a ($(d_Q, d_L) = (1, -1)$ or $(-1, 1)$, transverse or tangent):* By transposing if needed, take $(1, -1)$. Then $\mathcal{F}|_L \cong \mathcal{O}_L$ has a unique constant section, which is $K$-rational, so after $\mathrm{GL}_3(K)^2$,
  $$T(x, y, z) = \begin{pmatrix} z & \ell_1 & \ell_2 \\ 0 & a & b \\ 0 & c & d \end{pmatrix}, \qquad ad - bc = q(x, y, z).$$
  As above, $a = b = 0$ forces $Q(K) \neq \emptyset$ automatically, and the concise $2 \times 2 \times 3$ block $\begin{pmatrix} a & b \\ c & d \end{pmatrix}$ is $\mathrm{GL}_2(K)^2$-equivalent to $\begin{pmatrix} u & v \\ w & -u \end{pmatrix}$ in coordinates $(u, v, w)$ on $(K^3)^*$. Writing $z = z_1 u + z_2 v + z_3 w \neq 0$, subtract the single rank-$1$ matrix $e_1 \otimes (z, \alpha z, \beta z)$ to leave a $3 \times 3 \times 2$ pencil $P_{\alpha, \beta}(s, t)$ (from columns $2, 3$) whose determinant is
  $$\det P_{\alpha, \beta}(s, t) = P_0(s, t) + (\alpha s + \beta t)(z_1 st - z_2 s^2 + z_3 t^2).$$
  Let $Q_z(s, t) = z_1 st - z_2 s^2 + z_3 t^2 \not\equiv 0$.
  - If $Q_z \nmid P_0$, choosing two distinct generic points $[s_1 : t_1], [s_2 : t_2] \in \mathbb{P}^1(K)$ with $Q_z(s_i, t_i) \neq 0$ uniquely determines $(\alpha, \beta) \in K^2$ making $\det P_{\alpha, \beta}$ vanish at both points; its third root is then automatically $K$-rational and generically distinct, giving $\mathrm{rank}_K(P_{\alpha, \beta}) = 3$, hence $\mathrm{rank}_K(T) = 4$.
  - If $Q_z \mid P_0$, then after row operations using rows $2, 3$, both $\ell_1, \ell_2$ are multiples of $z$; column operations with col $1$ reduce $T$ to $\langle z \rangle \oplus \mathfrak{sl}_2(K)$, which has $\mathrm{rank}_K(T) = 1 + 3 = 4$.
- *Subcase 2b ($(d_Q, d_L) = (0, 0)$, tangent $Q \cap L = \{p_0\}$):* Over $\overline{K}$, $\mathrm{Pic}^{(0,0)}(Q \cup L) \cong \mathbb{G}_a$ has a single nonzero $\mathrm{Aut}(Q \cup L)$-orbit, represented by $M_{\mathrm{tac}} = \begin{pmatrix} 0 & x & y \\ x & z & z \\ y + z & -z & 0 \end{pmatrix}$ ($\det = z(xz - y^2 - yz)$, $\mathrm{rank}\,M_{\mathrm{tac}}(1,0,0) = 2$). Direct calculation gives $\det(\Phi_{M_{\mathrm{tac}}}) = 2 \neq 0$, so $B_{\overline{K}}(T) = \mathrm{rank}_{\overline{K}}(T) = 5$.
- *Subcase 2c ($(d_Q, d_L) = (0, 0)$, transverse $Q \cap L = \{p_1, p_2\}$):* Over $\overline{K}$, $\mathrm{Pic}^{(0,0)}(Q \cup L) \cong \mathbb{G}_m \setminus \{1\}$, represented by $M_\lambda = \begin{pmatrix} z & x & y \\ x & 0 & z \\ \lambda y & z & 0 \end{pmatrix}$ ($\det = z((\lambda + 1)xy - z^2)$, $\lambda \notin \{0, -1\}$), for which direct calculation gives $\det(\Phi_{M_\lambda}) = -\lambda(\lambda - 1)$. Hence $\det(\Phi_T) = 0 \iff \lambda = 1$ (symmetric, $2\mathcal{M} = 0$).
  Now assume $2\mathcal{M} = 0$ (unique $K$-isomorphism class in $\mathrm{Pic}^{(0,0)}(Q \cup L)$ since $\mathrm{Pic}(C_T) \hookrightarrow \mathrm{Pic}(C_{T, \overline{K}})^{\mathrm{Gal}}$ by Hilbert 90):
  - *Exact rank:* If $Q(K) = \emptyset$, then $\mathrm{rank}_K(T) \ge 5$ by Lemma 4.1. If $Q(K) \neq \emptyset$, change coordinates over $K$ so $L = \{z = 0\}$ and $Q = \{d x^2 - y^2 - d z^2 = 0\}$ ($d \in K^\times$). Pick $s \in K^\times$ with $d s^2 \neq \pm 1$, set $t = 2s/(1 - ds^2)$, $a = (1 + ds^2)/(1 - ds^2)$, $p = dt$; then $d a^2 - p^2 = d$, and the four lines $c_1 = x - az, c_2 = x + az, c_3 = y - pz, c_4 = y + pz$ satisfy
    $$-\frac{d}{2p} c_1 c_2 (c_3 - c_4) + \frac{1}{2a} c_3 c_4 (c_1 - c_2) = z(d x^2 - y^2 - d z^2),$$
    producing a symmetric rank-$4$ tensor $T'$ over $K$ with $C_{T'} = Q \cup L$ and $2\mathcal{M}_{T'} = 0$. By minimal-free-resolution uniqueness over $K$, $T \sim_{\mathrm{GL}_3(K)^2} T'$, so $\mathrm{rank}_K(T) = 4$.
  - *Border rank (even when $Q(K) = \emptyset$!):* Since $2\mathcal{M} = 0$, $T$ is $\mathrm{GL}_3(K)^2$-equivalent to a symmetric matrix $T(x, y, z) = \begin{pmatrix} z & x & y \\ x & -\alpha z & 0 \\ y & 0 & -\beta z \end{pmatrix}$ ($\alpha, \beta \in K^\times$, $\det = z(\alpha\beta z^2 + \beta x^2 + \alpha y^2)$). Perturb symmetrically over $K[[\varepsilon]]$ to
    $$T_\varepsilon(x, y, z) = \begin{pmatrix} z & x & y \\ x & -\alpha z + \varepsilon x & 0 \\ y & 0 & -\beta z \end{pmatrix}, \qquad \det T_\varepsilon = z(\alpha\beta z^2 + \beta x^2 + \alpha y^2 - \varepsilon \beta x z) - \varepsilon \alpha x y^2.$$
    Over $F = K((\varepsilon))$, $C_{T_\varepsilon}$ is smooth, $T_\varepsilon$ is symmetric (so $2L_{T_\varepsilon} = 0$), and $p = [1 : 0 : 0]$ is a smooth $K$-point of $C_{T_0}$ ($\partial_z F_0(1, 0, 0) = \beta \neq 0$) lying on $C_{T_\varepsilon}(F)$. By Hensel's lemma in $K[[\varepsilon]]$, for every $c \in K$ there is a unique $z_c(\varepsilon) \in \varepsilon K[[\varepsilon]]$ with $[1 : c : z_c(\varepsilon)] \in C_{T_\varepsilon}(F)$, so $|E_\varepsilon(F)| = \infty$. By Theorem 3.3 of `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]` (modulo Ishitsuka Thm 5.2) over $F = K((\varepsilon))$, $\mathrm{rank}_F(T_\varepsilon) = 4$, whence $B_K(T) = 4$. $\square$

### 4.3 Stratum (iv-a): Triangle ($L_1 \cup L_2 \cup L_3$, Three Non-Concurrent Lines)

**Theorem 4.3 (Complete Classification of Stratum (iv-a): Triangle).** **[$\mathrm{rank}_K \le 4$ PROVED; $B_K \le 4$ PROVED, except Type 2 $(0,0,0)$: PROVED MODULO Ishitsuka Thm 5.2]**
*Let $K$ be an infinite field of characteristic $\neq 2, 3$ and $T \in K^3 \otimes K^3 \otimes K^3$ be concise with $C_T = L_1 \cup L_2 \cup L_3$ (three non-concurrent lines over $\overline{K}$).*
1. **Galois Type 3** ($F$ irreducible over $K$, i.e., $F = c \cdot N_{E/K}(x_0 + x_1\alpha + x_2\alpha^2)$ for a cubic field $E/K$): $C_T(K) = \emptyset$, so **$B_K(T) \ge 5$ and $\mathrm{rank}_K(T) \ge 5$ always** (by Lemma 1.2).
2. **Galois Type 2** ($F = z(y^2 - \delta x^2)$ with $\delta \in K^\times \setminus K^{\times 2}$, unique $K$-rational vertex $p_0 = [0:0:1]$):
   - $B_K(T) \le 4 \iff \det(\Phi_T) = 0$;
   - $\mathrm{rank}_K(T) \le 4 \iff \det(\Phi_T) = 0 \text{ and } \mathrm{rank}\,T(p_0) = 1$.
   *(In particular, the unique symmetric $(0,0,0)$ tensor $T_\delta^{\mathrm{tri}} = \begin{pmatrix} 0 & x & y \\ x & -z & 0 \\ y & 0 & \delta z \end{pmatrix}$ has $B_K = 4 < 5 = \mathrm{rank}_K$.)*
3. **Galois Type 1** ($F = xyz$ split over $K$):
   $$B_K(T) \le 4 \iff \mathrm{rank}_K(T) \le 4 \iff \det(\Phi_T) = 0.$$

*Proof.*
*(1)* Immediate from Lemma 1.2 since $C_T(K) = \emptyset$.

*(2)* Write $F = z(y^2 - \delta x^2)$, $L_1 = \{z = 0\}$, $p_0 = [0:0:1]$, and conjugate vertices $p_1, p_2 \in L_1$.
- If $\mathrm{rank}\,T(p_0) = 1$, write $T(x, y, z) = P(x, y) + z(u v^{\mathsf{T}})$ where $P(x, y)$ is a singular $3 \times 3$ pencil with $v^{\mathsf{T}}\mathrm{adj}(P(x, y)) u = y^2 - \delta x^2$. Among the four Kronecker types of $3 \times 3$ pencils of generic rank $2$: $R_{1 \times 1} \oplus L_1 \oplus L_0^{\mathsf{T}}$ and $L_1 \oplus L_1^{\mathsf{T}}$ have reducible $\mathrm{adj}$-quadratic forms over $K$; only $R_{2 \times 2} \oplus 0_{1 \times 1}$ (with $\det R = y^2 - \delta x^2$) and $L_2 \oplus L_0^{\mathsf{T}}$ can yield $y^2 - \delta x^2$, and both have $\mathrm{rank}_K(P) = 3$ by Grigoriev–Ja'Ja'. Adding $z(u v^{\mathsf{T}})$ gives $\mathrm{rank}_K(T) \le 4$ (and $B_K \le 4$, $\det \Phi_T = 0$).
- If $\mathrm{rank}\,T(p_0) = 2$ and $\mathrm{rank}\,T(p_1) = \mathrm{rank}\,T(p_2) = 1$, then as in Subcase 1b of Theorem 4.2, $T = (R(x, y) + z C) \oplus \langle z \rangle$ with $\det(R(x, y) + z C) \equiv y^2 - \delta x^2$. Writing $R = \begin{pmatrix} y & \delta x \\ x & y \end{pmatrix}$, vanishing of the $z$- and $z^2$-terms forces $c_{22} = -c_{11}$, $c_{12} = -\delta c_{21}$, and $-c_{11}^2 + \delta c_{21}^2 = 0$, hence $C = 0$ (as $\delta \notin K^{\times 2}$), contradicting $\mathrm{rank}\,T(p_0) = 2$.
- If $\mathrm{rank}\,T(p) = 2$ at all three vertices (locally free), Galois invariance forces multidegree $(d_1, d_2, d_3) = (0, 0, 0)$ (since $d_2 = d_3$ and $h^0(\mathcal{M}) = 0$ excludes $(-2, 1, 1)$). Here $\mathrm{Pic}^{(0,0,0)} \cong R^1_{K(\sqrt{\delta})/K}\mathbb{G}_m$, and $\det(\Phi_T) = 0 \iff 2\mathcal{M} = 0$, giving the unique orbit $T_\delta^{\mathrm{tri}} = \begin{pmatrix} 0 & x & y \\ x & -z & 0 \\ y & 0 & \delta z \end{pmatrix}$.
  - *Exact rank $\ge 5$:* If $T_\delta^{\mathrm{tri}} = \sum_{i=1}^4 c_i E_i$ over $K$, every intersection $p_{ij} = \{c_i = c_j = 0\}$ lies in $C_T(K) = L_1(K) \cup \{p_0\}$. No two $c_i \neq z$ can be proportional (since $z$ is the only $K$-linear factor of $F$). If no $c_i = z$, all four lines would be concurrent at a point of $L_1$, impossible. If two $c_i = z$, then $\mathrm{rank}_K(T_\delta^{\mathrm{tri}}(x, y, 0)) \le 2$. If exactly one $c_i = z$ (say $c_4 = z$), then $c_1, c_2, c_3$ must all pass through $p_0$, giving $\mathrm{rank}_K(T_\delta^{\mathrm{tri}}(x, y, 0)) \le 3$. Both contradict $\mathrm{rank}_{\overline{K}}(T_\delta^{\mathrm{tri}}(x, y, 0)) = \mathrm{rank}_{\overline{K}}(L_1 \oplus L_1^{\mathsf{T}}) = 4$. Thus $\mathrm{rank}_K(T_\delta^{\mathrm{tri}}) = 5$.
  - *Border rank $4$:* Perturb symmetrically to $T_\varepsilon = T_\delta^{\mathrm{tri}} + \varepsilon x E_{22}$, with $\det T_\varepsilon = z(y^2 - \delta x^2) - \varepsilon x y^2$. Exactly as in Theorem 4.2, $p = [1 : 0 : 0]$ is a smooth $K$-point of $C_{T_0}$ ($\partial_z F_0(1, 0, 0) = -\delta \neq 0$), so Hensel's lemma gives $|E_\varepsilon(K((\varepsilon)))| = \infty$ and Theorem 3.3 over $K((\varepsilon))$ gives $B_K(T_\delta^{\mathrm{tri}}) = 4$.

*(3)* For $F = xyz$ split over $K$:
- If any vertex $p_0$ has $\mathrm{rank}\,T(p_0) = 1$, a $K$-line $\ell \not\ni p_0$ missing the other vertices meets $L_1, L_2, L_3$ in three distinct $K$-points, giving $\mathrm{rank}_K(T|_\ell) = 3$ and $\mathrm{rank}_K(T) \le 4$.
- If locally free with multidegree $(0, 0, 0)$: $\det(\Phi_T) = 0 \iff 2\mathcal{M} = 0$, giving the symmetric tensor $\begin{pmatrix} 0 & x & y \\ x & 0 & z \\ y & z & 0 \end{pmatrix}$, which has the explicit rank-$4$ decomposition over $K$ ($\mathrm{char}\,K \neq 2$):
  $$\frac{1}{4}\Bigl[(1,1,1)^{\otimes 2}(x+y+z) + (1,-1,-1)^{\otimes 2}(x-y-z) + (-1,1,-1)^{\otimes 2}(-x+y-z) + (-1,-1,1)^{\otimes 2}(-x-y+z)\Bigr]$$
  (after swapping $x \leftrightarrow z$).
- If locally free with multidegree $(1, -1, 0)$ (up to permutation): block upper triangular with $1 \times 1$ block $z$ and $2 \times 2$ block of determinant $xy$, reducing to $M_1 = \begin{pmatrix} z & ay & bx \\ 0 & x & z \\ 0 & 0 & y \end{pmatrix}$ ($b \neq 0$, since $b = 0$ gives $\mathrm{rank}\,M_1(1,0,0) = 1$). Its $Y$-mode matrix $M_{Y, 1}(u, v, w) = \begin{pmatrix} bw & v & 0 \\ av & 0 & w \\ u & w & 0 \end{pmatrix}$ has $\det M_{Y, 1} = w(uv - bw^2)$ (smooth conic + transverse line) with $\mathrm{rank}\,M_{Y, 1}(1, 0, 0) = 1$, so $\mathrm{rank}_K(M_1) = 4$ by Theorem 4.2. $\square$

### 4.4 Strata (iv-b, c, d): Concurrent Lines, Double Plus Simple, and Triple Line

In all three remaining strata, $F(x, y, z) = f(x, y)$ is independent of $z$ (after placing the concurrency point / intersection / point on the triple line at $p_0 = [0:0:1]$). Choosing an invertible slice at $(x_0, y_0, 0)$ and normalising yields
$$T(x, y, z) = x I_3 + y B + z N,$$
where $N \neq 0$ (conciseness) is nilpotent (since $\det(x I_3 + z N) = x^3$). Over $K$, $N$ is conjugate to either $E_{13}$ (Case N1, $\mathrm{rank}\,N = 1$) or $E_{12} + E_{23}$ (Case N2, $\mathrm{rank}\,N = 2$).

**Theorem 4.4 (Complete Classification of Strata (iv-b, c, d)).** **[PROVED]**
*Let $K$ be an infinite field of characteristic $\neq 2, 3$ and $T = x I_3 + y B + z N$ be concise with $\det T(x, y, z) = f(x, y)$ independent of $z$.*
1. **Case N2-b** ($N = E_{12} + E_{23}$, $b_{31} = 0$, $b_{32} = -b_{21} \neq 0$, $b_{33} = b_{11}$): $\det(\Phi_T) = -2 b_{21}^3 \neq 0$, so **$B_{\overline{K}}(T) = \mathrm{rank}_{\overline{K}}(T) = 5$**.
2. **Case N1** ($N = E_{13}$, $b_{21} = b_{31} = 0$, or its transpose $b_{31} = b_{32} = 0$): $\det(\Phi_T) = 0$, **$B_K(T) \le 4$ always**, and
   $$\mathrm{rank}_K(T) \le 4 \iff \exists\, (\lambda, \mu) \in K^2 \text{ such that } B_{\lambda, \mu} := \begin{pmatrix} b_{11} & b_{12} - \lambda b_{32} & b_{13} + \mu - \lambda b_{33} \\ 0 & b_{22} & b_{23} \\ 0 & b_{32} & b_{33} \end{pmatrix} \text{ is diagonalisable over } K.$$
   *Explicitly: this holds iff $B_{23} = \begin{pmatrix} b_{22} & b_{23} \\ b_{32} & b_{33} \end{pmatrix}$ is diagonalisable over $K$ with eigenvalues $\eta_1, \eta_2 \in K$, and either $b_{11} \notin \{\eta_1, \eta_2\}$, or ($b_{11} = \eta_1 \neq \eta_2$ and it is not the case that $b_{22} = \eta_1, b_{32} = 0, b_{12} \neq 0$).*
3. **Case N2-a** ($N = E_{12} + E_{23}$, $B$ upper triangular with diagonal $(b_{11}, b_{22}, b_{33})$): $\det(\Phi_T) = 0$, **$B_K(T) \le 4$ always**, and after shifting $x \mapsto x - b_{11} y$ so $(b_{11}, b_{22}, b_{33}) = (0, \beta, \gamma)$:
   - *Triple line* ($\beta = \gamma = 0$): **$\mathrm{rank}_{\overline{K}}(T) = 5$ always**.
   - *Three distinct concurrent lines* ($0, \beta, \gamma$ distinct): **$\mathrm{rank}_K(T) = 4$ always**.
   - *Double line + simple line*:
     - Patterns A ($\beta = 0, \gamma \neq 0$) and B ($\beta = \gamma \neq 0$): **$\mathrm{rank}_{\overline{K}}(T) = 5$ always**.
     - Pattern C ($\gamma = 0, \beta \neq 0$, normalised to $\begin{pmatrix} x & z & cy \\ 0 & x + \beta y & z \\ 0 & 0 & x \end{pmatrix}$): **$\mathrm{rank}_K(T) = 4 \iff c \neq 0 \text{ and } c / \beta \in (K^\times)^2$** (otherwise $\mathrm{rank}_K(T) = 5$).

*Proof.*
- *Classification of $B$ for $N = E_{13}$ and $N = E_{12} + E_{23}$:*
  For $N = E_{13}$, vanishing of the $z$-coefficient of $\det(x I_3 + y B + z E_{13})$ gives $b_{31} = 0$ and $b_{21} b_{32} = 0$, yielding Case N1 (or its transpose).
  For $N = E_{12} + E_{23}$, vanishing of the $z^2$- and $z$-coefficients of $\det(x I_3 + y B + z N)$ gives $b_{31} = 0$, $b_{32} = -b_{21}$, and $b_{21}(b_{33} - b_{11}) = 0$, yielding Case N2-a ($b_{21} = 0$) or Case N2-b ($b_{21} \neq 0$).
- *Case N2-b:* Direct symbolic evaluation of the $9 \times 9$ Koszul flattening gives $\det(\Phi_T) = -2 b_{21}^3 \neq 0$, so $B_{\overline{K}}(T) = \mathrm{rank}_{\overline{K}}(T) = 5$.
- *Case N1:*
  - *Exact rank:* By the substitution method on $z$, any rank-$r$ decomposition over $K$ has some $c_r = z - \lambda x - \mu y$; substituting $z = \lambda x + \mu y$ leaves $P_{\lambda, \mu}(x, y) = x(I_3 + \lambda E_{13}) + y(B + \mu E_{13}) \sim x I_3 + y B_{\lambda, \mu}$. By Grigoriev–Ja'Ja', $\mathrm{rank}_K(P_{\lambda, \mu}) = 3$ if $B_{\lambda, \mu}$ is diagonalisable over $K$, and $4$ otherwise. If some $(\lambda, \mu) \in K^2$ makes $B_{\lambda, \mu}$ diagonalisable, then $\mathrm{rank}_K(T) \le 3 + 1 = 4$; otherwise $r - 1 \ge 4 \implies \mathrm{rank}_K(T) = 5$. The explicit linear-algebra condition follows directly from checking $\mathrm{rank}(B_{\lambda, \mu} - \eta_1 I_3) = 1$ (noting that on the triple line $b_{11} = \eta_1 = \eta_2$, conciseness forces $b_{12} \neq 0$, so $B_{\lambda, \mu}$ is never diagonalisable).
  - *Border rank $\le 4$:* Perturb $T$ over $K[[\varepsilon]]$ to $T_\varepsilon = T + \varepsilon(\alpha_1 x + \alpha_2 y) E_{31}$ for generic $\alpha_1, \alpha_2 \in K$. Then $z E_{13}$ remains a rank-$1$ slice, while the $(1, 3)$-cofactor $q_\varepsilon(x, y)$ of $P_\varepsilon(x, y)$ is nonzero and does not divide $\det P_\varepsilon(x, y)$. Just as in Subcase 2a of Theorem 4.2, shifting $P_\varepsilon$ by $(\lambda x + \mu y) E_{13}$ over $K((\varepsilon))$ splits $\det(P_\varepsilon + (\lambda x + \mu y)E_{13})$ into three distinct $K((\varepsilon))$-linear factors, giving $\mathrm{rank}_{K((\varepsilon))}(T_\varepsilon) = 4$, hence $B_K(T) \le 4$.
- *Case N2-a:*
  - *Border rank $\le 4$:* Row $3$ of $T$ is $(0, 0, x + b_{33} y)$, which is a rank-$1$ slice in Mode $X$. Thus in Mode $X$, $T$ has a $K$-rational rank-$1$ slice, putting it into either Stratum (i)–(iii) (with a rank-$1$ point, hence $\mathrm{rank}_K = 4$), Stratum (iv-a) with a $K$-rational rank-$1$ vertex ($\mathrm{rank}_K = 4$), or Case N1 in Mode $X$ (which has $B_K \le 4$ by the preceding bullet!).
  - *Exact rank:* Conjugating by $P = \begin{pmatrix} 1 & p & r \\ 0 & 1 & p \\ 0 & 0 & 1 \end{pmatrix}$ (which commutes with $N$) and shifting $z \mapsto z - c y$ simplifies $B$:
    - **Triple line ($\beta = \gamma = 0$):** Normalises to $\begin{pmatrix} x & \alpha y + z & \beta' y \\ 0 & x & z \\ 0 & 0 & x \end{pmatrix}$. Substituting $y = \lambda x + \mu z$ always leaves a pencil with $\det = x^3$ and nonzero $(2, 3)$ entry $z$ at $x = 0$, hence a Jordan block of size $\ge 2$ and $\mathrm{rank}_{\overline{K}} = 4$; by the substitution method, $\mathrm{rank}_{\overline{K}}(T) = 5$.
    - **Three distinct concurrent lines ($0, \beta, \gamma$ distinct):** Using $r$ and $z$-shift kills $b_{13} = b_{12} = 0$, giving $\begin{pmatrix} x & z & 0 \\ 0 & x + \beta y & b_{23} y + z \\ 0 & 0 & x + \gamma y \end{pmatrix}$. Its Mode $X$ matrix $M_X(u, v, w) = \begin{pmatrix} u & v & w \\ 0 & \beta v & b_{23} v + \gamma w \\ 0 & u & v \end{pmatrix}$ has $\det M_X = u(\beta v^2 - b_{23} u v - \gamma u w)$ (smooth conic + tangent line, $(1, -1)$-type), so $\mathrm{rank}_K(T) = 4$ by Theorem 4.2.
    - **Patterns A ($\beta = 0, \gamma \neq 0$) and B ($\beta = \gamma \neq 0$, transpose of A):** Killing $b_{13} = b_{12} = 0$ leaves $T_A = \begin{pmatrix} x & z & 0 \\ 0 & x & c y + z \\ 0 & 0 & x + \gamma y \end{pmatrix}$. Substituting $y = \lambda x + \mu z$ preserves the top-left $2 \times 2$ Jordan block $\begin{pmatrix} x & z \\ 0 & x \end{pmatrix}$, forcing $\mathrm{rank}_{\overline{K}}(P_{\lambda, \mu}) = 4$ for all $\lambda, \mu$; hence $\mathrm{rank}_{\overline{K}}(T_A) = 5$.
    - **Pattern C ($\gamma = 0, \beta \neq 0$):** Using $p$ and $z$-shift kills both $b_{12} = 0$ and $b_{23} = 0$, leaving $T_C = \begin{pmatrix} x & z & cy \\ 0 & x + \beta y & z \\ 0 & 0 & x \end{pmatrix}$.
      - If $c = 0$: substituting $y = \lambda x + \mu z$ leaves $\det P_{\lambda, \mu} = x^2((1 + \beta\lambda)x + \beta\mu z)$ with $\mathrm{rank}\,P_{\lambda, \mu}(0, 1) = 2$ (nullity $1 < 2$), hence a Jordan block of size $\ge 2$ and $\mathrm{rank}_{\overline{K}}(P_{\lambda, \mu}) = 4$, giving $\mathrm{rank}_{\overline{K}}(T_C) = 5$.
      - If $c \neq 0$: Mode $X$ gives $M_X(u, v, w) = \begin{pmatrix} u & v & w \\ 0 & \beta v & c u \\ 0 & u & v \end{pmatrix}$ with $\det M_X = u(\beta v^2 - c u^2)$ independent of $w$ and $w$-slice $E_{13}$ (Case N1!). By Case N1, $\mathrm{rank}_K(T_C) = 4$ iff $\beta v^2 - c u^2$ splits over $K$, i.e., $c / \beta \in (K^\times)^2$ (and $5$ otherwise). $\square$

---

## 5. Master Synthesis: Universal Border-Rank Criterion and Concentration of the Arithmetic Wall on $\chi(C_T) = 0$

Combining Lemma 1.1, Theorem 1.3, Theorem 2.1, Theorem 3.1, and Theorems 4.2–4.4 yields the complete synthesis for $3 \times 3 \times 3$ tensors:

**Theorem 5.1 (Universal $3 \times 3 \times 3$ Border-Rank Criterion).** **[($\Rightarrow$) PROVED; ($\Leftarrow$) PROVED MODULO Ishitsuka Thm 5.2 on the smooth locus and the two Hensel-perturbed $(0,0)$ loci of Theorems 4.2 & 4.3]**
*Let $K$ be an infinite field of characteristic $\neq 2, 3$ and $T \in K^3 \otimes K^3 \otimes K^3$ be concise. Then:*
$$B_K(T) \le 4 \iff \det(\Phi_T) = 0 \quad \text{and} \quad \bigl(\det T \equiv 0 \;\text{ or }\; C_T(K) \neq \emptyset\bigr).$$

*Proof.* Verify stratum by stratum:
- Stratum (v) ($\det T \equiv 0$): Theorem 2.1 gives $B_K \le 4 \iff \det(\Phi_T) = 0$.
- Strata (i)–(ii) (nodal/cuspidal): $p_0 \in C_T(K)$ always, and Theorem 3.1 gives $B_K \le 4 \iff \det(\Phi_T) = 0$.
- Stratum (iii) ($Q \cup L$): $L(K) \neq \emptyset$ always, and Theorem 4.2 gives $B_K \le 4 \iff \det(\Phi_T) = 0$.
- Stratum (iv-a) (triangle): in Type 3, $C_T(K) = \emptyset$ and $B_K \ge 5$; in Types 1–2, $C_T(K) \neq \emptyset$ and Theorem 4.3 gives $B_K \le 4 \iff \det(\Phi_T) = 0$.
- Strata (iv-b, c, d): $p_0 \in C_T(K)$ always, and Theorem 4.4 gives $B_K \le 4 \iff \det(\Phi_T) = 0$.
- Smooth stratum: Theorem 1.3 gives $B_K \le 4 \iff 2L_T = 0$ ($\iff \det(\Phi_T) = 0$) and $C_T(K) \neq \emptyset$. $\square$

**Theorem 5.2 (Unconditional Decidability on Every Non-Smooth Stratum).** **[PROVED; modulo Ishitsuka Thm 5.2 for $B_K \le 4$ on the two Hensel-perturbed loci]**
*Let $K$ be $\mathbb{Q}$ or any number field. Given $T \in K^3 \otimes K^3 \otimes K^3$, membership in each stratum of $C_T$ is decidable, and on the union of **all** non-concise, degenerate, singular, and reducible strata (every $T$ with $C_T$ not a smooth plane cubic), **both** $\mathrm{rank}_K(T) \le 4$ and $B_K(T) \le 4$ are **unconditionally decidable**.*

*Proof.* Conciseness, $\det T$, $\det(\Phi_T)$, polynomial factorisation of $\det T$ over $K$, and singular-locus computation are all computable over any number field $K$. On every non-smooth stratum, Theorems 2.1, 3.1, 4.2, 4.3, and 4.4 reduce both predicates to linear algebra, square-testing in $K$, and (solely for $\mathrm{rank}_K \le 4$ on Stratum (iii)) testing $Q(K) \neq \emptyset$ for a plane conic $Q/K$, which is unconditionally decidable by the Hasse–Minkowski theorem. $\square$

**Corollary 5.3 (Strict Concentration of the Arithmetic Wall on $\chi(C_T) = 0$).** **[PROVED within the scope of Theorem 5.2]**
*For $3 \times 3 \times 3$ tensors over $\mathbb{Q}$, the entire arithmetic/Mordell–Weil/$\Sha$ bottleneck for both $\mathrm{rank}_{\mathbb{Q}}(T) \le 4$ and $B_{\mathbb{Q}}(T) \le 4$ is supported **strictly** on the smooth genus-one stratum $\chi(C_T) = 0$, where the two problems cleanly separate the two fundamental obstructions of genus-one arithmetic:*
- *$B_{\mathbb{Q}}(T) \le 4 \iff C_T(\mathbb{Q}) \neq \emptyset$ (on $\sigma_4^{\mathrm{sm}}$): governed purely by **$\Sha(E/\mathbb{Q})[3]$**;*
- *$\mathrm{rank}_{\mathbb{Q}}(T) \le 4 \iff C_T(\mathbb{Q}) \neq \emptyset$ and $|E(\mathbb{Q})| \ge 8$ (or $\mathbb{Z}/6, \bar{h} = 0$): governed by **$\Sha(E/\mathbb{Q})[3]$ plus Mordell–Weil rank**.* $\square$

### Complete $3 \times 3 \times 3$ Stratification Summary Table (over $K = \mathbb{Q}$)

| Stratum of $C_T$ | $B_{\mathbb{Q}}(T) \le 4$ | $\mathrm{rank}_{\mathbb{Q}}(T) \le 4$ | Decidable over $\mathbb{Q}$? |
|---|---|---|---|
| Non-concise | Always YES | Always YES | **YES** (linear algebra) |
| (v) $\det T \equiv 0$ | $\det(\Phi_T) = 0$ (not $\mathfrak{so}_3$) | Orbit (v-B2) only | **YES** (linear algebra) |
| (i) Irreducible nodal cubic | $\det(\Phi_T) = 0$ | $\det(\Phi_T) = 0$ | **YES** (no torus/Brauer obstruction) |
| (ii) Irreducible cuspidal cubic | $\det(\Phi_T) = 0$ ($\iff \mathrm{rk}\,T(p_0)=1$) | $\det(\Phi_T) = 0$ ($\iff \mathrm{rk}\,T(p_0)=1$) | **YES** |
| (iii) Smooth conic $Q$ + line $L$ | $\det(\Phi_T) = 0$ | $\det(\Phi_T) = 0$ and $Q(\mathbb{Q}) \neq \emptyset$ | **YES** (Hasse–Minkowski) |
| (iv-a) Triangle, Type 1 ($1+1+1$) | $\det(\Phi_T) = 0$ | $\det(\Phi_T) = 0$ | **YES** |
| (iv-a) Triangle, Type 2 ($2+1$) | $\det(\Phi_T) = 0$ | $\det(\Phi_T) = 0$ and $\mathrm{rk}\,T(p_0) = 1$ | **YES** |
| (iv-a) Triangle, Type 3 (cubic field) | Always NO ($\ge 5$) | Always NO ($\ge 5$) | **YES** |
| (iv-b, c, d) Concurrent / double+line / triple | $\det(\Phi_T) = 0$ (N1 & N2-a) | Explicit linear algebra + square-test (Thm 4.4) | **YES** |
| **Smooth cubic ($\chi(C_T) = 0$)** | **$\det(\Phi_T) = 0$ and $C_T(\mathbb{Q}) \neq \emptyset$** | **$\det(\Phi_T) = 0$, $C_T(\mathbb{Q}) \neq \emptyset$, $|E(\mathbb{Q})| \ge 8$ (or $\mathbb{Z}/6, \bar{h}=0$)** | **OPEN ($\Sha[3]$ / `RANK`)** |

---

## 6. Algebraic Border-Rank Field-Descent Gaps on the Escape Locus and Border-Rank Hasse Failures

Recall from `[MathProofs: NonPropernessLociOfWitnessAndCountingCharts]` that for the secant sum map $\mu_r: \widehat{C}^r \to \sigma_r$ (where $\widehat{C} \subset V$ is the affine cone of rank-$\le 1$ tensors), the **escape locus** $\mathrm{Esc}_r = S_{\mu_r}$ is Jelonek's non-properness set. A central open question (Open Question 2 of Part 3) asks whether there exists a rational tensor $T \in \mathrm{Esc}_r(\mathbb{Q}) \cap \sigma_r$ exhibiting an **algebraic border-rank field-descent gap** $B_{\mathbb{C}}(T) \le r < B_{\mathbb{Q}}(T)$. We now settle this completely across formats $2 \times 2 \times 2$, $3 \times 3 \times 3$, and $4 \times 4 \times 4$, and characterise $3 \times 3 \times 3$ border-rank Hasse failures.

### 6.1 Format $2 \times 2 \times 2$ at $r = 2$: No Gap on $\mathrm{Esc}_2(\mathbb{Q})$

**Proposition 6.1 ($2 \times 2 \times 2$ Escape Locus Has No Border-Rank Gap).** **[PROVED]**
*In $\mathbb{Q}^2 \otimes \mathbb{Q}^2 \otimes \mathbb{Q}^2$ at $r = 2$, the secant sum map $\mu_2: \widehat{C}^2 \to \mathbb{A}^8$ is generically finite (degree $2$) with escape locus $\mathrm{Esc}_2 = \{\mathrm{Det} = 0\}$ (the Cayley hyperdeterminant hypersurface).*
1. *For every $T \in \mathrm{Esc}_2(\mathbb{Q})$, we have $B_{\mathbb{Q}}(T) = B_{\mathbb{C}}(T) \le 2$.*
2. *Every field-descent gap $B_{\mathbb{C}}(T) = 2 < 3 = B_{\mathbb{Q}}(T)$ (such as $T_d$ with $\mathrm{Det}(T_d) = d \in \mathbb{Q}^\times \setminus \mathbb{Q}^{\times 2}$) lies strictly off $\mathrm{Esc}_2$.*

*Proof.* Let $U = \{\mathrm{Det} \neq 0\} \subset \mathbb{A}^8$. If $T(t) = u(t) + v(t) \in \mathbb{A}^8(L[[t]])$ with $u(t), v(t) \in \widehat{C}(L((t)))$ and $\mathrm{Det}(T(0)) \neq 0$, then $u(t)$ cannot have a pole: if $u(t) = t^{-m} u_0 + \dots$ ($m > 0, u_0 \neq 0$), then $v(t) = -t^{-m} u_0 + \dots$, forcing $T(0)$ into the tangent space $T_{u_0} \widehat{C}$, on which $\mathrm{Det} \equiv 0$, a contradiction. By the valuative criterion of properness, $\mu_2$ is proper over $U$, so $\mathrm{Esc}_2 \subseteq \{\mathrm{Det} = 0\}$ (and equality holds since the $W$-state locus is dense in $\{\mathrm{Det} = 0\}$ and misses $\mu_2(\widehat{C}^2(\mathbb{C}))$).

Now let $T \in \mathrm{Esc}_2(\mathbb{Q})$, so $\mathrm{Det}(T) = 0$. If $T$ is non-concise, it is a $2 \times 2$ matrix (up to mode permutation), hence $\mathrm{rank}_{\mathbb{Q}}(T) \le 2$ and $B_{\mathbb{Q}}(T) \le 2$. If $T$ is concise, the binary quadratic $\det(x T_1 + y T_2) \in \mathbb{Q}[x, y]_2$ has discriminant $\mathrm{Det}(T) = 0$, hence (as $\mathrm{char}\,\mathbb{Q} \neq 2$) is a rational multiple of $(a x + b y)^2$ for some $(a, b) \in \mathbb{Q}^2 \setminus \{0\}$. Thus $T$ is $\mathrm{GL}_2(\mathbb{Q})^3$-equivalent to the $W$-state $W = e_0 \otimes e_0 \otimes e_1 + e_0 \otimes e_1 \otimes e_0 + e_1 \otimes e_0 \otimes e_0$, which satisfies $B_{\mathbb{Q}}(W) = 2$ via $(e_0 + \varepsilon e_1)^{\otimes 3} - e_0^{\otimes 3} = \varepsilon W + O(\varepsilon^2)$. $\square$

### 6.2 Format $3 \times 3 \times 3$ at $r = 4$: Explicit Gaps on $\mathrm{Esc}_4(\mathbb{Q}) = \sigma_4(\mathbb{Q})$

In $3 \times 3 \times 3$ at $r = 4$, $\dim(\widehat{C}^4) = 4(3 + 3 + 3 - 2) = 28 > 26 = \dim \sigma_4$, so the generic fibre of $\mu_4: \widehat{C}^4 \to \sigma_4$ has dimension $2 \ge 1$, whence $\mathrm{Esc}_4 = S_{\mu_4} = \sigma_4$ (Proposition 1.3(b) of Part 3).

**Theorem 6.2 (Explicit $3 \times 3 \times 3$ Algebraic Border-Rank Gaps on $\mathrm{Esc}_4(\mathbb{Q}) \cap \sigma_4$).** **[PROVED]**
1. *(Smooth symmetric $9$-entry integer gap)* *Consider the symmetric integer $3 \times 3 \times 3$ tensor*
   $$T_{\mathrm{gap}}(x, y, z) = \begin{pmatrix} x & z & y \\ z & 2y & x \\ y & x & 4z \end{pmatrix}.$$
   *Then $T_{\mathrm{gap}} \in \mathrm{Esc}_4(\mathbb{Q}) \cap \sigma_4$, $C_{T_{\mathrm{gap}}} = \{x^3 + 2y^3 + 4z^3 - 10xyz = 0\}$ is a smooth plane cubic with $C_{T_{\mathrm{gap}}}(\mathbb{Q}_2) = \emptyset$, and*
   $$B_{\mathbb{C}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{C}}(T_{\mathrm{gap}}) = 4 \;<\; 5 \le B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) \le B_{\mathbb{Q}}(T_{\mathrm{gap}}).$$
2. *(Cubic-field norm gap)* *For any cubic field extension $E/\mathbb{Q}$, its multiplication tensor $M_E \in \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$ lies in $\sigma_3 \subset \mathrm{Esc}_4(\mathbb{Q}) \cap \sigma_4$ and satisfies $B_{\mathbb{C}}(M_E) = 3 < 5 \le B_{\mathbb{Q}}(M_E)$.*

*Proof.*
*(1)* Expanding along the first row gives $\det T_{\mathrm{gap}}(x, y, z) = -(x^3 + 2y^3 + 4z^3 - 10xyz)$. A Hesse cubic $ax^3 + by^3 + cz^3 + 3m xyz = 0$ is smooth iff $abc \neq 0$ and $(3m)^3 + 27abc \neq 0$; here $(-10)^3 + 27 \cdot 8 = -784 \neq 0$, so $C_{T_{\mathrm{gap}}}$ is smooth. Because $T_{\mathrm{gap}}$ is symmetric, its right and left kernel line bundles coincide ($A = B$), so $A^{\otimes 2} \cong \mathcal{O}_C(2)$ and hence $2L_{T_{\mathrm{gap}}} = 0$. Therefore $T_{\mathrm{gap}} \in \sigma_4 = \mathrm{Esc}_4$ and $B_{\mathbb{C}}(T_{\mathrm{gap}}) = \mathrm{rank}_{\mathbb{C}}(T_{\mathrm{gap}}) = 4$.
To see $C_{T_{\mathrm{gap}}}(\mathbb{Q}_2) = \emptyset$, suppose $(x, y, z) \in \mathbb{Z}_2^3$ is a primitive solution of $x^3 + 2y^3 + 4z^3 - 10xyz = 0$. Reducing modulo $2$ forces $2 \mid x$; setting $x = 2x'$ and dividing by $2$ yields $4x'^3 + y^3 + 2z^3 - 10x'yz = 0$, forcing $2 \mid y$; setting $y = 2y'$ and dividing by $2$ yields $2x'^3 + 4y'^3 + z^3 - 10x'y'z = 0$, forcing $2 \mid z$, contradicting primitivity. By Lemma 1.2 over $\mathbb{Q}_2$, $B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) \ge 5$, hence $B_{\mathbb{Q}}(T_{\mathrm{gap}}) \ge B_{\mathbb{Q}_2}(T_{\mathrm{gap}}) \ge 5$.

*(2)* Over $\mathbb{C}$, $E \otimes_{\mathbb{Q}} \mathbb{C} \cong \mathbb{C}^3$, so $M_E \cong \langle 3 \rangle$ has $B_{\mathbb{C}}(M_E) = 3$ and $M_E \in \sigma_3 \subset \sigma_4 = \mathrm{Esc}_4$. Over $\mathbb{Q}$, $C_{M_E} = \{N_{E/\mathbb{Q}}(x_0 + x_1\alpha + x_2\alpha^2) = 0\}$ has $C_{M_E}(\mathbb{Q}) = \emptyset$, so $B_{\mathbb{Q}}(M_E) \ge 5$ by Lemma 1.2. $\square$

### 6.3 Format $4 \times 4 \times 4$ at $r = 4$: Gap on a Proper Escape Locus of a Generically Finite Secant Map

In $3 \times 3 \times 3$ at $r = 4$, $\mathrm{Esc}_4 = \sigma_4$ fills the entire secant variety. To exhibit an irrational witness escape on a **proper** escape locus $\mathrm{Esc}_r \subsetneq \sigma_r$ of a **generically finite** secant sum map—and even on the **strict complex gap** $\sigma_r \setminus \mu_r(\widehat{C}^r(\mathbb{C}))$—we pass to $4 \times 4 \times 4$ at $r = 4$.

**Theorem 6.3 (Algebraic Border-Rank Gap on a Proper Escape Locus: $W \oplus N$ in $4 \times 4 \times 4$).** **[PROVED]**
*Let $W = e_0 \otimes e_0 \otimes e_1 + e_0 \otimes e_1 \otimes e_0 + e_1 \otimes e_0 \otimes e_0 \in \mathbb{Q}^2 \otimes \mathbb{Q}^2 \otimes \mathbb{Q}^2$ be the $W$-state, and let $N \in \mathbb{Q}^2 \otimes \mathbb{Q}^2 \otimes \mathbb{Q}^2$ have slices $I_2$ and $\begin{pmatrix} 0 & d \\ 1 & 0 \end{pmatrix}$ with $d \in \mathbb{Q}^\times \setminus \mathbb{Q}^{\times 2}$. Set $T := W \oplus N \in \mathbb{Q}^4 \otimes \mathbb{Q}^4 \otimes \mathbb{Q}^4$. Then:*
1. *The secant sum map $\mu_4: \widehat{C}^4 \to \sigma_4 \subset \mathbb{A}^{64}$ is generically finite (of degree $4!$ by Kruskal's uniqueness theorem), so $\mathrm{Esc}_4 \subsetneq \sigma_4$ is a proper Zariski-closed subset.*
2. *$T \in \mathrm{Esc}_4(\mathbb{Q}) \cap \bigl(\sigma_4 \setminus \mu_4(\widehat{C}^4(\mathbb{C}))\bigr)$: specifically, $B_{\mathbb{C}}(T) = 4 < 5 \le \mathrm{rank}_{\mathbb{C}}(T)$.*
3. *$B_{\mathbb{Q}}(T) = 5 > 4 = B_{\mathbb{C}}(T)$.*

*Proof.*
*(1)* $\dim(\widehat{C}^4) = 4(4 + 4 + 4 - 2) = 40 = \dim \sigma_4$, and by Kruskal's theorem a generic rank-$4$ tensor in $\mathbb{C}^4 \otimes \mathbb{C}^4 \otimes \mathbb{C}^4$ has a unique rank-$4$ decomposition up to $S_4$. Thus $\mu_4$ is generically finite and $\mathrm{Esc}_4 \subsetneq \sigma_4$ (Proposition 1.3(b) of Part 3).

*(2)* Since $T$ is concise in $4 \times 4 \times 4$, $B_{\mathbb{C}}(T) \ge 4$; subadditivity gives $B_{\mathbb{C}}(T) \le B_{\mathbb{C}}(W) + B_{\mathbb{C}}(N) = 2 + 2 = 4$, so $B_{\mathbb{C}}(T) = 4$ and $T \in \sigma_4$. Suppose $\mathrm{rank}_{\mathbb{C}}(T) = 4$. By conciseness, the four rank-$1$ summands must have linearly independent factors in all three modes, forcing $T \cong_{\mathrm{GL}_4(\mathbb{C})^3} \langle 4 \rangle$. For $\langle 4 \rangle$, normalising the slice span by the inverse of any invertible slice yields the semisimple algebra $\mathbb{C}^4$. For $T = W \oplus N$, the slice span is
$$T(x_1, x_2, x_3, x_4) = \begin{pmatrix} x_1 & x_2 & 0 & 0 \\ x_2 & 0 & 0 & 0 \\ 0 & 0 & x_3 & d x_4 \\ 0 & 0 & x_4 & x_3 \end{pmatrix}.$$
Multiplying on the left by $A_0^{-1}$, where $A_0 = T(0, 1, 1, 0)$ is invertible, yields the commutative algebra $\mathbb{C}[\varepsilon]/(\varepsilon^2) \times \mathbb{C}[u]/(u^2 - d)$, which is not semisimple (it has a nonzero nilpotent). Hence $T \not\cong \langle 4 \rangle$, so $\mathrm{rank}_{\mathbb{C}}(T) \ge 5$, and therefore $T \in \mathrm{Esc}_4(\mathbb{Q}) \cap (\sigma_4 \setminus \mu_4(\widehat{C}^4(\mathbb{C})))$.

*(3)* Upper bound: $B_{\mathbb{Q}}(T) \le B_{\mathbb{Q}}(W) + B_{\mathbb{Q}}(N) = 2 + 3 = 5$.
Lower bound: suppose for contradiction that $B_{\mathbb{Q}}(T) \le 4$. Then there exists $T(t) = \sum_{i=1}^4 a_i(t) \otimes b_i(t) \otimes c_i(t) \in \mathbb{Q}[[t]]^4 \otimes \mathbb{Q}[[t]]^4 \otimes \mathbb{Q}[[t]]^4$ with $a_i, b_i, c_i \in \mathbb{Q}((t))^4$ and $T(0) = T$. Because $T(0) = T$ is concise in $4 \times 4 \times 4$, $T(t)$ is concise of exact rank $4$ over $F = \mathbb{Q}((t))$, hence $T(t) \cong_{\mathrm{GL}_4(F)^3} \langle 4 \rangle$. Since $T(0)(0, 1, 1, 0) = A_0$ is invertible over $\mathbb{Q}$, $T(t)(0, 1, 1, 0)$ is invertible in $\mathrm{GL}_4(\mathbb{Q}[[t]])$. Set
$$M(t) := T(t)(0, 1, 1, 0)^{-1} T(t)(0, 0, 0, 1) \in M_4(\mathbb{Q}[[t]]).$$
Because $T(t) \cong \langle 4 \rangle$ over $F$, all normalised slices of $T(t)$ are simultaneously diagonalisable over $F = \mathbb{Q}((t))$; in particular, the characteristic polynomial $P_t(\lambda) = \det(\lambda I_4 - M(t)) \in \mathbb{Q}[[t]][\lambda]$ splits completely into linear factors over $F$:
$$P_t(\lambda) = \prod_{i=1}^4 (\lambda - \alpha_i(t)), \qquad \alpha_i(t) \in \mathbb{Q}((t)).$$
Since $P_t(\lambda)$ is monic with coefficients in the integrally closed domain $\mathbb{Q}[[t]]$, every root $\alpha_i(t)$ lies in $\mathbb{Q}[[t]]$. Reducing modulo $t$ yields
$$\lambda^2 (\lambda^2 - d) = \det\bigl(\lambda I_4 - A_0^{-1} T(0, 0, 0, 1)\bigr) = P_0(\lambda) = \prod_{i=1}^4 (\lambda - \alpha_i(0)),$$
forcing $d \in (\mathbb{Q}^\times)^2$, a contradiction. Thus $B_{\mathbb{Q}}(T) = 5$. $\square$

### 6.4 Border-Rank Hasse Failures in $3 \times 3 \times 3$

**Theorem 6.4 (Border-Rank Hasse Failures and $\Sha(E/\mathbb{Q})[3]$).** **[Equivalence PROVED MODULO Ishitsuka Thm 5.2; construction of $T$ from $(E, P, [C])$ PROVED]**
1. *Let $T \in \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$ have smooth determinantal cubic $C_T$ with $2L_T = 0$ and Jacobian $E = \mathrm{Jac}(C_T)$. Then $T$ violates the Hasse principle for algebraic border rank ($B_{\mathbb{Q}_v}(T) = 4$ for every place $v \le \infty$, yet $B_{\mathbb{Q}}(T) \ge 5$) **if and only if** $[C_T] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$.*
2. *Conversely, for **every** elliptic curve $E/\mathbb{Q}$ possessing a rational $2$-torsion point $P \in E[2](\mathbb{Q}) \setminus \{0\}$ and a nontrivial $3$-torsion Shafarevich–Tate class $[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$, there exists a smooth $3 \times 3 \times 3$ tensor $T \in \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$ with $C_T \cong C$ and $2L_T = 0$, hence satisfying $B_{\mathbb{Q}_v}(T) = 4$ for every place $v \le \infty$ and $B_{\mathbb{Q}}(T) \ge 5$.*

*Proof.*
*(1)* Immediate from Theorem 1.3 applied over $\mathbb{Q}$ and over every completion $\mathbb{Q}_v$ ($v \le \infty$): $B_K(T) = 4 \iff C_T(K) \neq \emptyset$. Thus $T$ fails the Hasse principle for border rank iff $C_T(\mathbb{Q}_v) \neq \emptyset$ for all $v \le \infty$ and $C_T(\mathbb{Q}) = \emptyset$, which by definition means $[C_T] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$ (the period divides $3$ since $C_T \subset \mathbb{P}^2_{\mathbb{Q}}$ is a plane cubic).

*(2)* Let $[C] \in \Sha(E/\mathbb{Q})[3] \setminus \{0\}$ and $P \in E[2](\mathbb{Q}) \setminus \{0\}$. Because $[C]$ is locally trivial at every place $v \le \infty$ and $3[C] = 0$ in $H^1(\mathbb{Q}, E)$, the obstruction to a $\mathbb{Q}$-rational degree-$3$ line bundle on $C$ vanishes locally everywhere, hence globally in $\mathrm{Br}(\mathbb{Q})$ by the Albert–Brauer–Hasse–Noether theorem; thus $C$ embeds as a smooth plane cubic $i: C \hookrightarrow \mathbb{P}^2_{\mathbb{Q}}$.
Consider the Hochschild–Serre exact sequence
$$0 \longrightarrow \mathrm{Pic}(C) \longrightarrow \mathrm{Pic}(C_{\overline{\mathbb{Q}}})^{\mathrm{Gal}} \xrightarrow{\;\delta\;} \mathrm{Br}(\mathbb{Q}).$$
Since $C$ has a $\mathbb{Q}$-rational degree-$3$ divisor $\mathcal{O}_C(1)$, the image of $\delta$ on $\mathrm{Pic}^0(C_{\overline{\mathbb{Q}}})^{\mathrm{Gal}} = E(\mathbb{Q})$ is killed by $3$. On the other hand, $2P = 0$ forces $2\delta(P) = 0$. Since $\gcd(2, 3) = 1$, we have $\delta(P) = 0$, so $P$ lifts to an actual $\mathbb{Q}$-rational line bundle $L \in \mathrm{Pic}^0(C)[2] \setminus \{\mathcal{O}_C\}$.
Now set $\mathcal{F} = i_*(L(1))$ on $\mathbb{P}^2_{\mathbb{Q}}$. Since $L$ is a nontrivial degree-$0$ line bundle on a smooth genus-$1$ curve, $H^0(C, L) = H^1(C, L) = 0$; by Riemann–Roch and Serre duality, $h^0(C, L(1)) = 3$, $h^1(C, L(1)) = 0$, $h^0(C, L(-1)) = 0$, and $h^1(C, L(-1)) = 3$. By Castelnuovo–Mumford regularity (Beilinson's spectral sequence on $\mathbb{P}^2_{\mathbb{Q}}$), $\mathcal{F}$ admits a minimal free resolution over $\mathbb{Q}$:
$$0 \longrightarrow \mathcal{O}_{\mathbb{P}^2}(-1)^{\oplus 3} \xrightarrow{\;T(x)\;} \mathcal{O}_{\mathbb{P}^2}^{\oplus 3} \longrightarrow i_*(L(1)) \longrightarrow 0.$$
The resulting $3 \times 3$ matrix of linear forms $T(x)$ defines a concise tensor $T \in \mathbb{Q}^3 \otimes \mathbb{Q}^3 \otimes \mathbb{Q}^3$ with $C_T = C$ and $L_T = L \in \mathrm{Pic}^0(C)[2] \setminus \{0\}$. Applying (1) completes the proof. $\square$

---

## 7. Open Problems

1. **Exact border rank $B_{\mathbb{Q}}(T_{\mathrm{gap}})$ (`OPEN`).** Theorem 6.2 proves $B_{\mathbb{Q}}(T_{\mathrm{gap}}) \ge 5$; determine whether $B_{\mathbb{Q}}(T_{\mathrm{gap}}) = 5$ (and more generally whether every rational $3 \times 3 \times 3$ tensor has $B_{\mathbb{Q}}(T) \le 5$).
2. **Explicit $3 \times 3 \times 3$ integer border-rank Hasse failure (`OPEN`).** Write down a minimal-height explicit integer $3 \times 3$ symmetric matrix $T(x, y, z)$ realising Theorem 6.4(2) (corresponding to an explicit elliptic curve $E/\mathbb{Q}$ with $E[2](\mathbb{Q}) \neq 0$ and $\Sha(E/\mathbb{Q})[3] \neq 0$).
3. **Decidability of $B_{\mathbb{Q}}(T) \le 4$ on $\sigma_4^{\mathrm{sm}}$ (`OPEN`).** By Theorem 1.3 and Corollary 5.3, deciding $B_{\mathbb{Q}}(T) \le 4$ on $3 \times 3 \times 3$ tensors is unconditionally reduced to deciding $C_T(\mathbb{Q}) \neq \emptyset$ for smooth $2$-torsion determinantal plane cubics (decidable under finiteness of $\Sha[3^\infty]$). Is this problem Turing-equivalent to deciding $C(\mathbb{Q}) \neq \emptyset$ for *all* smooth plane cubics (or to `RANK`)?
4. **General $n \times n \times 3$ singular stratification at rank/border-rank $\le n + 1$ (`OPEN`).** Does the strict concentration on the smooth stratum extend to $n \ge 4$, where smooth $C_T$ has genus $\binom{n-1}{2} \ge 3$ and $\chi(C_T) = 3n - n^2 < 0$?

---

## References

- **External Literature:** V. Strassen; M. D. Atkinson & S. Lloyd (1980); D. Eisenbud & J. Harris (*J. Reine Angew. Math.* 1988); D. Grigoriev (1978); J. Ja'Ja' (*SIAM J. Comput.* 1979); J. M. Landsberg (*Tensors: Geometry and Applications*); J. M. Landsberg & G. Ottaviani; A. Beauville (*Michigan Math. J.* 2000); M. Bhargava & W. Ho (arXiv:1306.4424); Y. Ishitsuka (arXiv:1512.05167); J. B. Kruskal (1977); S. Winograd (1977); A. Alder & V. Strassen (1981); Z. Jelonek (*Ann. Polon. Math.* 1993); H. Hasse; A. M. Legendre; K. Hensel; J. W. S. Cassels.
- **Archive Deposits:** `[Hexagon 2612.00860]`, `[Hexagon 2612.03193]`, `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, `[MathProofs: NonPropernessLociOfWitnessAndCountingCharts]`, `[MathProofs: BorderRankOverQIsARationalPointProblemOnAProperModel]`, `[MathProofs: TensorLocalGlobalAndPadicClosures]`.
