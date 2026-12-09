# Worker 2 Report: Deep Crossover Analysis — Goel v2 (`2612.00876v2`) × Manin Bilinear Hierarchy, Semiabelian Dynamics, Effective Mordell & Blueprint Relation Length

**Scope:**
- **Goel v2 source:** `Goel_Dynamical_Mordell_Lang_Decidability_v1.32.tex`, lines 225–503 (Main Results `thm:main1`–`thm:main3`), lines 504–620 (Definitions & `thm:alpoge_inputs`), lines 841–1088 (Section 4: Weighted $T$-unit bound, Toric cosets, Commuting matrices, Non-split semiabelian sublattices, Unified semiabelian DML `thm:semiabelian_dml`, Undecidability/non-semilinearity boundaries `thm:undecidability` & `rem:k2_unipotent`), and lines 1397–1456 (Appendices A & B).
- **Manin/Ganz corpus:** `DynamicalMordellLangUnipotentManinCrossover` (Thms 1–5 avoided for non-duplication), `ManinBilinearSystemsCurveSlices`, `ManinBilinearManuscript`, `LawsOfTheManinProgramme`, `EffectiveMordellAndTheManinProjectIndex`, `HypothesisLatticeOfTheManinProgramme`, `BlueprintRelationLengthAndTheManinHierarchy`, `BilinearReadOutIgnitionLaw`, `LengthThreeClosingRelationLaw`, `TwoUnknownPellExponentialEquationsOverTheIntegers`.

---

## Executive Summary of New Results

| # | Result | Dependency Status | Corpus Problem / Boundary Addressed |
|---|---|---|---|
| **Theorem 1** | **Unconditional Decidability of `PELLDIV` and Complete Decidability of Integral Curve-Slice Manin Bilinear Systems (`qdim ≤ 1`)** | Part (a): **UNCONDITIONAL**; Part (b): **CONDITIONAL ON ALPÖGE (2026) `AllDegrees.Siegel` / GOEL v2 `thm:alpoge_inputs`(6)(i)** | Resolves Open Question 2 and closes the residual `PELLDIV` oracle of `ManinBilinearSystemsCurveSlices` Results 5 & 6, proving $2 \le d^*_{\mathbb{Z}}(\mathrm{mult}) \le 10$ without any `PELLDIV` proviso. |
| **Theorem 2** | **Effective Inhomogeneous Weighted $T$-Unit Height Bound and Decidability Across Goel's Non-Semilinear Translation Boundary at $k = 2$** | **CONDITIONAL ON ALPÖGE (2026) Thm 2.3(1)–(5) / GOEL v2 `thm:weighted_tunit`, `thm:semiabelian_dml`** | Goes strictly past Goel v2 `thm:main2`(b)(ii) & `thm:undecidability`(2): decides orbit hitting at $k = 2$ when the zero-translation-on-$E_{\mathbf{1}}$ hypothesis is *dropped* (invertible automorphisms over $\mathbb{Z}^2$, and arbitrary real-spectrum morphisms over $\mathbb{N}^2$, covering Goel's canonical non-semilinear example $\{(n_1, 2^{n_1})\}$). Pinpoints the exact Positivity-Problem obstruction for non-real complex spectra over $\mathbb{N}^2$. |
| **Theorem 3** | **Effective $\mathbb{F}_1$ / Length-2 Collapse for Multiplicative & Mixed Rational–Multiplicative Manin Bilinear Systems** | **CONDITIONAL ON ALPÖGE (2026) `EffectiveSubspace` / GOEL v2 `thm:toric_cosets`** | Bridges `BlueprintRelationLengthAndTheManinHierarchy` (Result 1), `ManinBilinearManuscript` (Thms A–B), and `BilinearReadOutIgnitionLaw` (Prop 4): shows that restricting unknowns to any finitely generated multiplicative subgroup $\Gamma \subset K^\times$ restores effective length-2 (binomial) collapse for arbitrary-length Manin bilinear systems $\mathrm{BL}_\Gamma(B)$ and mixed rational–multiplicative $\mathrm{BLIN}_r$. |

---

## Theorem 1: Unconditional Solution of `PELLDIV` and Complete Decidability of Integral Curve-Slice Manin Bilinear Systems (`qdim ≤ 1`)

### Context and Motivation
In `ManinBilinearSystemsCurveSlices` (`README.md` Results 5–6, lines 31–32; `Proof.md` lines 153–157 & 180), integral solvability of Manin bilinear systems $\mathrm{BL}_{\mathbb{Z}}(B)$ of quotient dimension $\mathrm{qdim} \le 1$ is proved decidable (uniformly in $B$, using Alpöge's `AllDegrees.Siegel`) **only relative to one residual problem `PELLDIV`**: given finitely many integer-valued Pell-type linear recurrences $D_\ell(n)$ and $F_{\ell j}(n)$ arising from a single real quadratic unit $\eta$, decide whether there exists $n \in \mathbb{Z}$ (in a given residue class) such that $D_\ell(n) \neq 0$ and $D_\ell(n) \mid F_{\ell j}(n)$ for all $\ell, j$. Open Question 2 of `ManinBilinearSystemsCurveSlices` asks whether `PELLDIV` is decidable, and Result 6 notes that $d^*_{\mathbb{Z}}(\mathrm{mult}) \ge 2$ holds if `PELLDIV` is decidable on the instances that arise.

We resolve `PELLDIV` **completely and unconditionally** by symmetric Laurent division in $\mathcal{O}_K[X, X^{-1}]$ combined with a norm-gap bound.

### Statement

**Theorem 1.**
1. **(Unconditional decidability and periodicity of `PELLDIV`.)** Let $K = \mathbb{Q}(\sqrt{D})$ ($D > 1$ squarefree) be a real quadratic field with real embeddings $\sigma_1, \sigma_2 : K \hookrightarrow \mathbb{R}$, let $\eta \in \mathcal{O}_K^\times$ be a unit with $|\sigma_1(\eta)| > 1$, and let $D_\ell(n), F_{\ell j}(n)$ ($1 \le \ell \le L$, $1 \le j \le J$) be finite collections of integer-valued functions of $n \in \mathbb{Z}$ given as fixed $\mathbb{Q}$-linear combinations of $\eta^{en}$ and $\bar{\eta}^{en}$ ($e \in \mathbb{Z}$, bounded degree). Then the simultaneous divisibility set
   $$\mathcal{S} := \bigl\{n \in \mathbb{Z} : D_\ell(n) \neq 0 \text{ and } D_\ell(n) \mid F_{\ell j}(n) \text{ in } \mathbb{Z}\ \text{for all } \ell, j\bigr\}$$
   is an **explicitly computable finite union of singletons and arithmetic progressions** in $\mathbb{Z}$. In particular, `PELLDIV` is **decidable unconditionally**.
2. **(Complete decidability of integral curve-slice Manin bilinear systems — CONDITIONAL ON ALPÖGE (2026) `AllDegrees.Siegel` / GOEL v2 `thm:alpoge_inputs`(6)(i)).** For every nonzero bilinear map $B : \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$, integral solvability of $\mathrm{BL}_{\mathbb{Z}}(B)$ restricted to systems of quotient dimension $\mathrm{qdim} \le 1$ is **decidable**, uniformly in $B$. In particular, the minimal undecidable quotient dimension for $\mathrm{BL}_{\mathbb{Z}}(\mathrm{mult})$ satisfies $2 \le d^*_{\mathbb{Z}}(\mathrm{mult}) \le 10$ (removing the `PELLDIV` proviso from `ManinBilinearSystemsCurveSlices` Results 5 and 6).

### Proof

**Proof of (1) [UNCONDITIONAL].**
Since a finite intersection of (finite set $\cup$ finite union of arithmetic progressions) in $\mathbb{Z}$ is again an explicitly computable finite union of singletons and arithmetic progressions (by the Chinese Remainder Theorem), it suffices to prove the claim for a single pair $(D(n), F(n))$ and for each parity $n = 2k + \delta$ ($\delta \in \{0, 1\}$), and separately for $k \ge 0$ and $k \le 0$.

Fix $\delta \in \{0, 1\}$ and set $u := \eta^2 \in \mathcal{O}_K^\times$. Then $N_{K/\mathbb{Q}}(u) = N_{K/\mathbb{Q}}(\eta)^2 = +1$, so $\sigma_1(u) > 1$ and $\sigma_2(u) = \sigma_1(u)^{-1} \in (0, 1)$. Replacing $u$ by $u^{-1}$ (which swaps $\sigma_1$ and $\sigma_2$) handles $k \le 0$ identically to $k \ge 0$, so assume $k \ge 0$.

Since $D(2k + \delta)$ and $F(2k + \delta)$ are $\mathbb{Q}$-valued linear combinations of $u^{jk}$ and $u^{-jk}$ (absorbing $\eta^{j\delta}, \bar{\eta}^{j\delta}$ into the coefficients), they are the evaluations at $X = u^k$ of Galois-invariant Laurent polynomials
$$D(X) = \sum_{j=-d}^d \alpha_j X^j, \qquad F(X) = \sum_{j=-e}^e \beta_j X^j \qquad (\alpha_j, \beta_j \in K,\; \alpha_{-j} = \bar{\alpha}_j,\; \beta_{-j} = \bar{\beta}_j),$$
where $\bar{\alpha}$ denotes the $\mathrm{Gal}(K/\mathbb{Q})$-conjugate of $\alpha$.
- If $D(X) \equiv 0$, then $\{k \ge 0 : D(u^k) \neq 0\} = \emptyset$.
- If $d = 0$ and $\alpha_0 \neq 0$, then $D(u^k) = \alpha_0 \in \mathbb{Z} \setminus \{0\}$ is a nonzero constant. Since $F(u^k)$ is an integer linear recurrence sequence, $F(u^k) \equiv 0 \pmod{\alpha_0}$ is purely periodic in $k$ (with explicitly computable period dividing the cycle length of the companion matrix of $F$ in $\mathrm{GL}_{2e+1}(\mathbb{Z}/\alpha_0 \mathbb{Z})$).

Assume henceforth that $d \ge 1$ and $\alpha_d \neq 0$ (hence $\alpha_{-d} = \bar{\alpha}_d \neq 0$).

**Step 1 (Symmetric Laurent division).** Perform iterative degree reduction in $K[X, X^{-1}]$: while $e > d$, set $c_e := \beta_e / \alpha_d \in K$ and form the Galois-invariant Laurent polynomial $q_e(X) := c_e X^{e-d} + \bar{c}_e X^{-(e-d)}$. Subtracting $q_e(X) D(X)$ from $F(X)$ cancels both $X^e$ and $X^{-e}$ simultaneously and preserves Galois invariance. Repeating at most $e - d$ times yields an explicit Galois-invariant Laurent polynomial $Q(X) = c_0 + \sum_{j=1}^{e-d} (c_j X^j + \bar{c}_j X^{-j})$ and a Galois-invariant remainder $F_1(X) = \sum_{j=-d}^d \gamma_j X^j$ ($\gamma_{-j} = \bar{\gamma}_j$) such that
$$F(X) = Q(X) D(X) + F_1(X).$$
Choose an explicit positive integer $M \in \mathbb{Z}_{>0}$ clearing denominators so that $M c_0 \in \mathbb{Z}$, $M c_j \in \mathcal{O}_K$ ($1 \le j \le e - d$), $M \alpha_d, M \gamma_d \in \mathcal{O}_K$, and $M \alpha_j, M \gamma_j \in \mathcal{O}_K$ for all $|j| \le d$. Because $u \in \mathcal{O}_K^\times$ is a unit, $M c_j u^{jk} + M \bar{c}_j u^{-jk} = \mathrm{Tr}_{K/\mathbb{Q}}(M c_j u^{jk}) \in \mathbb{Z}$, so $M Q(u^k) \in \mathbb{Z}$ for **every** $k \in \mathbb{Z}$.

**Step 2 (Top-term elimination and norm-gap bound).** Define
$$R(X) := M\bigl(\alpha_d F_1(X) - \gamma_d D(X)\bigr) = \sum_{j=-d}^{d-1} r_j X^j \in \mathcal{O}_K[X, X^{-1}].$$
Crucially, the $X^d$-coefficient of $R(X)$ is $M(\alpha_d \gamma_d - \gamma_d \alpha_d) = 0$.

For any $k \ge 0$ with $D(u^k) \neq 0$ and $D(u^k) \mid F(u^k)$ in $\mathbb{Z}$, the identity $M F(u^k) = (M Q(u^k)) D(u^k) + M F_1(u^k)$ with $M Q(u^k) \in \mathbb{Z}$ forces $D(u^k) \mid M F_1(u^k)$ in $\mathbb{Z}$, and hence $D(u^k) \mid R(u^k)$ in $\mathcal{O}_K$. Write $R(u^k) = D(u^k) \cdot \eta_k$ with $\eta_k \in \mathcal{O}_K$.

- **Case A: $R(u^k) \neq 0$.** Then $\eta_k \in \mathcal{O}_K \setminus \{0\}$, so $|N_{K/\mathbb{Q}}(\eta_k)| \ge 1$, giving
  $$D(u^k)^2 = \bigl|N_{K/\mathbb{Q}}(D(u^k))\bigr| \;\le\; \bigl|N_{K/\mathbb{Q}}(R(u^k))\bigr| = \bigl|\sigma_1(R(u^k))\bigr| \cdot \bigl|\sigma_2(R(u^k))\bigr|.$$
  Put $U := \sigma_1(u) > 1$ (so $\sigma_2(u) = U^{-1} \in (0, 1)$). For all $k \ge 0$:
  $$\bigl|\sigma_1(R(u^k))\bigr| \le C_1 U^{(d-1)k}, \qquad \bigl|\sigma_2(R(u^k))\bigr| \le C_2 U^{dk},$$
  where $C_1 := \sum_{j=-d}^{d-1} |\sigma_1(r_j)|$ and $C_2 := \sum_{j=-d}^{d-1} |\sigma_2(r_j)|$. Meanwhile,
  $$|D(u^k)| \ge |\sigma_1(\alpha_d)| U^{dk} - A U^{(d-1)k}, \qquad A := \sum_{j=-d}^{d-1} |\sigma_1(\alpha_j)|.$$
  For all $k \ge K_0 := \max\!\bigl(0, \lceil \log_U(2A / |\sigma_1(\alpha_d)|) \rceil\bigr)$, we have $|D(u^k)| \ge \frac{1}{2} |\sigma_1(\alpha_d)| U^{dk}$, whence
  $$\frac{1}{4} |\sigma_1(\alpha_d)|^2 U^{2dk} \;\le\; D(u^k)^2 \;\le\; C_1 C_2 U^{(2d-1)k} \;\Longrightarrow\; U^k \;\le\; \frac{4 C_1 C_2}{|\sigma_1(\alpha_d)|^2}.$$
  This yields an explicit computable upper bound $k \le K_{\max}$ on all solutions with $R(u^k) \neq 0$, leaving finitely many $k$ to test directly.

- **Case B: $R(u^k) = 0$ with $R(X) \not\equiv 0$.** Then $U^k$ is a root of the nonzero polynomial $X^d \sigma_1(R(X))$ of degree $\le 2d - 1$. By Cauchy's root bound, $U^k \le 1 + \max_j |\sigma_1(r_j)| / |\sigma_1(r_{j_{\max}})|$, explicitly bounding $k$ (at most $2d - 1$ solutions).

- **Case C: $R(X) \equiv 0$ identically.** Then $\alpha_d F_1(X) = \gamma_d D(X)$ in $K[X, X^{-1}]$. Since both $F_1(X)$ and $D(X)$ are Galois-invariant and $D(X) \not\equiv 0$, the ratio $\gamma_d / \alpha_d = F_1(X)/D(X)$ is fixed by $\mathrm{Gal}(K/\mathbb{Q})$ and therefore lies in $\mathbb{Q}$. Write $\gamma_d / \alpha_d = p/q$ ($p \in \mathbb{Z}, q \in \mathbb{Z}_{>0}, \gcd(p, q) = 1$) and set $M' := q M$ and $Q_{\mathrm{tot}}(X) := Q(X) + p/q$. Then $F(X) = Q_{\mathrm{tot}}(X) D(X)$ identically, and $w(k) := M' Q_{\mathrm{tot}}(u^k) \in \mathbb{Z}$ is an integer linear recurrence sequence for all $k \in \mathbb{Z}$ satisfying $M' F(u^k) = w(k) D(u^k)$. Hence for every $k \ge 0$ with $D(u^k) \neq 0$ (noting $D(u^k) = 0$ occurs for at most $2d$ explicitly bounded $k$ by Cauchy's bound),
  $$D(u^k) \mid F(u^k) \;\Longleftrightarrow\; w(k) \equiv 0 \pmod{M'},$$
  which is an explicitly computable periodic union of arithmetic progressions in $k$.

**Proof of (2) [CONDITIONAL ON ALPÖGE (2026) `AllDegrees.Siegel`].**
By `ManinBilinearSystemsCurveSlices` Results 5 and 6 (`Proof.md`, §§4–5), integral solvability of $\mathrm{BL}_{\mathbb{Z}}(B)$ for $\mathrm{qdim} \le 1$ reduces effectively (uniformly in $B$, using `AllDegrees.Siegel`) to finitely many instances of `PELLDIV` (plus classical decidable cases). Applying Part (1) eliminates the `PELLDIV` oracle unconditionally, yielding full decidability and $2 \le d^*_{\mathbb{Z}}(\mathrm{mult}) \le 10$. $\square$

---

## Theorem 2: Effective Inhomogeneous Weighted $T$-Unit Bound and Decidability Across Goel's Non-Semilinear Translation Boundary at $k = 2$

### Context and Motivation
Goel v2 `thm:main2`(b)(ii) and `thm:semiabelian_dml`(b) (lines 452, 942) prove decidability (and semilinearity) of $k \ge 2$ commuting morphisms $f_1, \dots, f_k$ on a semiabelian variety $G$ under the **augmented-diagonalizability** hypothesis: the induced linear parts $B_1, \dots, B_k$ on $\Gamma/T \cong \mathbb{Z}^r$ are simultaneously diagonalizable over $\overline{\mathbb{Q}}$ **and** their translation components $\tilde{c}_1, \dots, \tilde{c}_k$ vanish on the common $1$-eigenspace $E_{\mathbf{1}} = \bigcap_{j=1}^k \ker(B_j - I)$. Goel v2 `thm:undecidability`(2) (line 1066) proves that dropping zero translation on $E_{\mathbf{1}}$ breaks **semilinearity** already at $k = 2$ via $f_1(x, y) = (x^2, y)$, $f_2(x, y) = (x, 2y)$ on $\mathbb{G}_m^2$, whose return set to $\{x = y\}$ is $\{(n_1, 2^{n_1})\}$. However, Goel leaves completely open whether **decidability** survives across this non-semilinear boundary.

We first establish an explicit inhomogeneous generalization of Goel's weighted $T$-unit bound (`thm:weighted_tunit`, lines 866–878) that avoids enlarging $T$ by the prime divisors of the right-hand side, and use it to prove **decidability at $k = 2$ across Goel's non-semilinear translation boundary**.

### Lemma 2.1 (Effective Inhomogeneous Weighted $T$-Unit Height Bound)
**[CONDITIONAL ON ALPÖGE (2026) `EffectiveSubspace` / GOEL v2 `thm:alpoge_inputs`(5)]**

*Let $K$ be a number field of degree $d = [K:\mathbb{Q}]$, $T \subset M_K^0$ a finite set of finite places, $r \ge 1$, and $c_1, \dots, c_r \in K^\times$ with $\max_i h(c_i) \le H_c$. Then there exist explicitly computable constants $C_1 = C_1(r, K, T, H_c) > 0$ and $C_2 = C_2(r, K, T, H_c) \ge 0$ (independent of $\delta$) such that for **every** $\delta \in K^\times$ (not assumed to be a $T$-unit) and every non-degenerate solution $(u_1, \dots, u_r) \in (\mathcal{O}_{K,T}^\times)^r$ to $\sum_{i=1}^r c_i u_i = \delta$ (no proper nonempty vanishing subsum),*
$$\max_{1 \le i \le r} h(u_i) \;\le\; C_1(r, K, T, H_c) \cdot h(\delta) \;+\; C_2(r, K, T, H_c).$$

#### Proof
We proceed by strong induction on $r$. For $r = 1$, $u_1 = \delta / c_1$ gives $h(u_1) \le h(\delta) + H_c$ ($C_1 = 1$, $C_2 = H_c$).

For $r \ge 2$, enlarge $T$ to $T' := T \cup \{v \in M_K^0 : \exists i,\, |c_i|_v \neq 1\}$, so $S_{T'} := \sum_{v \in T'} \log N(\mathfrak{p}_v) \le S_T + 2 d r H_c$, and set $w_i := c_i u_i \in \mathcal{O}_{K,T'}^\times$, so $w_1 + \dots + w_r = \delta$. Put $H_1 := \beta(r, r+1, d, 1)(1 + \log|D_K| + S_{T'})$ from Goel v2 `thm:alpoge_inputs`(5) (lines 565–570) at $n = 1$.

- **Case 1: $h(w) \le \max(2 h(\delta), H_1)$.** Here $h(w) = h(w_1 : \dots : w_r)$ is the projective height. Since $\delta / w_1 = 1 + \sum_{i=2}^r (w_i / w_1)$ and $h(w_i / w_1) \le h(w)$, we obtain $h(\delta / w_1) \le \log r + (r - 1) h(w)$, whence $h(w_1) \le h(\delta) + \log r + (r - 1) h(w)$, $h(w_i) \le h(w_1) + h(w_i / w_1) \le h(\delta) + \log r + r h(w)$, and
  $$h(u_i) \le h(w_i) + H_c \le (2r + 1) h(\delta) + r H_1 + \log r + H_c.$$
- **Case 2: $h(w) > \max(2 h(\delta), H_1)$.** Set $L_0 = e_1, \dots, L_{r-1} = e_r, L_r = (1, \dots, 1)$ ($h(L) = 0$). At each $v \in M_K^\infty \cup T'$, pick $j_v$ maximizing $|w_j|_v$ and choose the unimodular frame $\{e_i : i \neq j_v\} \cup \{L_r\}$. Using $L_r \cdot w = \delta$, the product formula $\prod_{v \in M_K^\infty \cup T'} |w_i|_v^{n_v} = 1$, and $\prod_{v \in M_K^\infty \cup T'} |\delta|_v^{n_v} \le \prod_{v \in M_K} \max(1, |\delta|_v)^{n_v} = H_{\mathrm{rel}}(1, \delta) = \exp(d h(\delta))$, the left-hand side of Goel's \eqref{eq:subspace_lhs} satisfies
  $$\prod_{\nu \in M_K^\infty} \prod_{j=1}^r \left(\frac{|L_{f_\nu(j)} \cdot w|_\nu}{\|w\|_\nu}\right)^{\!n_\nu} \cdot \prod_{v \in T'} \prod_{j=1}^r \frac{|L_{f_v(j)} \cdot w|_v}{\|w\|_v} \;\le\; \exp\bigl(d h(\delta) - (r + 1) d h(w)\bigr) \;\le\; H_{\mathrm{rel}}(w)^{-(r + 1/2)},$$
  because $h(\delta) < \frac{1}{2} h(w)$. Since also $h(w) > H_1$, `thm:alpoge_inputs`(5) at $n = 1$ gives $y \in K^r \setminus \{0\}$ with $y \cdot w = 0$ and $h(y) \le 4^r(r + 1)^2$. Normalizing $y_{i_0} = 1$ (so $h(y_j) \le 4^r(r + 1)^2$) and eliminating $w_{i_0}$ gives $\sum_{j \in J} (1 - y_j) c_j u_j = \delta$ with $1 \le |J| \le r - 1$. Picking an inclusion-minimal nonempty $J_0 \subseteq J$ summing to $\delta$ gives a non-degenerate equation of length $|J_0| \le r - 1$ with coefficient heights $\le H'_c := H_c + \log 2 + 4^r(r + 1)^2$. By the induction hypothesis, $\max_{j \in J_0} h(u_j) \le C_1' h(\delta) + C_2'$. Setting $I' := \{1, \dots, r\} \setminus J_0$ ($1 \le |I'| \le r - 1$), non-degeneracy of the original equation ensures $\lambda := \delta - \sum_{j \in J_0} c_j u_j = \sum_{i \in I'} c_i u_i \neq 0$ with no proper nonempty vanishing subsum and $h(\lambda) \le \log r + h(\delta) + (r - 1)(H_c + C_1' h(\delta) + C_2')$. Applying the induction hypothesis to $\sum_{i \in I'} c_i u_i = \lambda$ bounds $\max_{i \in I'} h(u_i)$ affine-linearly in $h(\delta)$, completing the induction. $\square$

*(Remark: An alternative, slightly looser bound follows by applying Goel's `thm:weighted_tunit` directly to $\sum (c_i/\delta) u_i = 1$ and noting that $B_r(K, T, H_c)$ is affine-linear in $H_c$. Lemma 2.1 avoids adding the prime factors of $\delta$ into $T'$.)*

---

### Theorem 2.2 (Decidability Across Goel's Non-Semilinear Translation Boundary at $k = 2$)
**[CONDITIONAL ON ALPÖGE (2026) Thm 2.3(1)–(5) / GOEL v2 `thm:semiabelian_dml`]**

*Let $G$ be an effectively presented abelian variety $A/K$, torus $T_0/K$, split semiabelian variety $A \times T_0$ (with logarithmic $1$-forms on $A$), or non-split compactified semiabelian variety $G/K$ satisfying Definition~\ref{def:logforms_compact} with an explicit uniform orbit boundary-count bound $B_S$. Let $f_1, f_2$ be two pairwise commuting algebraic $K$-morphisms of $G$ whose induced linear parts $B_1, B_2 \in M_r(\mathbb{Z})$ on the free quotient $\Gamma/T \cong \mathbb{Z}^r$ of the orbit subgroup are simultaneously diagonalizable over $\overline{\mathbb{Q}}$, with **arbitrary** translation components $\tilde{c}_1, \tilde{c}_2$ (dropping the zero-translation-on-$E_{\mathbf{1}}$ hypothesis of Goel v2 `thm:main2`(b)(ii)). Let $P \in G(K)$ and $V \subseteq G$ be a closed $K$-subvariety.*
1. *(Invertible case over $\mathbb{Z}^2$, arbitrary complex spectrum.)* If $f_1, f_2 \in \mathrm{Aut}_K(G)$ (with uniform boundary-count bound $b_\omega(z) \le B_S$ on the $\mathbb{Z}^2$-orbit in the non-split case), then emptiness of $\{(n_1, n_2) \in \mathbb{Z}^2 : f_1^{n_1} f_2^{n_2}(P) \in V(K)\}$ is **decidable**.
2. *(Real-spectrum case over $\mathbb{N}^2$, arbitrary possibly singular morphisms.)* If $f_1, f_2$ are arbitrary commuting $K$-morphisms whose diagonalizable linear parts $B_1, B_2$ have **real eigenvalues** (including Goel's canonical non-semilinear example $f_1(x, y) = (x^2, y)$, $f_2(x, y) = (x, 2y)$ on $\mathbb{G}_m^2$), then emptiness of $\{(n_1, n_2) \in \mathbb{N}^2 : f_1^{n_1} f_2^{n_2}(P) \in V(K)\}$ is **decidable**.

#### Proof
**Step 1 (Reduction to coupled linear–exponential equations per coset).**
In (1), since $\Phi_1, \Phi_2 \in \mathrm{Aut}_K(G)$, their annihilating polynomials $Q_{\Phi_i} \in \mathbb{Z}[X]$ from Goel `thm:semiabelian_dml` Step 1 (line 949) have constant term $\pm 1$, so $\Phi_i^{-1} \in \mathbb{Z}[\Phi_i]$ and the entire $\mathbb{Z}^2$-orbit lies in one finitely generated $\Gamma \subset G(K)$. By Goel `thm:semiabelian_dml` Steps 0–2 (lines 947–955), we compute $\Gamma \cong \mathbb{Z}^r \oplus T$, the coupled affine actions $(v, \tau) \mapsto (B_i v + \tilde{c}_i, \alpha_i(v) + \bar{B}_i \tau + \bar{c}_i)$, and a finite coset cover $\{q_j + H_j\}_{j=1}^M$ ($q_j \in \Gamma$, $q_j + H_j \subseteq V$) of $V(K) \cap \mathcal{O}$.

Simultaneously diagonalize $B_1, B_2 \in M_r(\mathbb{Z})$ over a splitting field $L/K$. In (1), $B_1, B_2 \in \mathrm{GL}_r(\mathbb{Z})$, so every eigenvalue lies in $\mathcal{O}_L^\times$ (an algebraic unit). In (2), every eigenvalue lies in $\mathcal{O}_L \cap \mathbb{R}$ (and partitioning $\mathbb{N}^2$ into $\{n_i = 0\}$ vs. $\{n_i \ge 1\}$ as in Goel `thm:commuting_matrices` eliminates zero eigenvalues).

By Goel `lem:aug_diag_finite`(1) (line 923), decompose $L^r = E_{\mathbf{1}} \oplus E_{\neq \mathbf{1}}$. On $E_{\neq \mathbf{1}}$ a unique common shift eliminates $\tilde{c}_1, \tilde{c}_2$, making the action purely diagonalizable; on $E_{\mathbf{1}}$, $B_1 = B_2 = I$, so the action is pure translation $v_{\mathbf{1}}(n_1, n_2) = v_{\mathbf{1}}(0) + n_1 (\tilde{c}_1)_{\mathbf{1}} + n_2 (\tilde{c}_2)_{\mathbf{1}}$.

For each coset $q_j + H_j$, the torsion state $(v_{\mathbf{n}} \bmod M_j, \tau_{\mathbf{n}}) \in F_j = (\mathbb{Z}/M_j\mathbb{Z})^r \times T$ is periodic on a finite union of residue classes (by `lem:aug_diag_finite`(2) in (2), and commuting bijections on $F_j$ in (1)). Reparametrizing each admissible residue class by $(n_1, n_2) = \mathbf{r} + (p_1 m_1, p_2 m_2)$ and absorbing root-of-unity characters into constants by refining the modulus, the free-quotient condition $\psi_{j,\mathrm{free}}(f_1^{n_1} f_2^{n_2}(P)) = \psi_{j,\mathrm{free}}(q_j)$ becomes a finite system over $L$:
$$E_s(m_1, m_2) := \sum_{\alpha=1}^{r_s} a_{s,\alpha} \chi_\alpha(m_1, m_2) \;=\; L_s(m_1, m_2) := c_{s,0} + c_{s,1} m_1 + c_{s,2} m_2 \qquad (s = 1, \dots, m),$$
where each $\chi_\alpha(m_1, m_2) = \lambda_\alpha^{m_1} \mu_\alpha^{m_2}$ has **infinite image** (not both $\lambda_\alpha, \mu_\alpha$ roots of unity), so its multiplicative kernel $\Lambda_\alpha := \{(u_1, u_2) \in \mathbb{Z}^2 : \chi_\alpha(u_1, u_2) \in \mu(L)\}$ has $\operatorname{rank}(\Lambda_\alpha) \in \{0, 1\}$.

**Step 2 (Case split on vanishing $L_s$ and non-degenerate partitions).**
Branch on the subset $S_0 \subseteq \{1, \dots, m\}$ of equations where $L_s(m_1, m_2) = 0$:
- If some $s \in S_0$ has $L_s \not\equiv 0$, then $L_s(m_1, m_2) = 0$ restricts $(m_1, m_2)$ to an affine line $\mathbf{a} + t \mathbf{b}$ ($t \in \mathbb{Z}$ or $t \in \mathbb{N}$), reducing all $m$ equations to single-variable integer linear recurrences, decided by Alpöge's Skolem theorem (`thm:alpoge_inputs`(4)).
- If $S_0 = \{1, \dots, m\}$ (so $L_s \equiv 0$ for all $s$), all equations are pure $T$-unit equations, decided by Goel `thm:commuting_matrices` (splitting $\mathbb{Z}^2$ into 4 quadrants in (1)).

Otherwise, fix $s^* \notin S_0$ (so $L_{s^*}(m_1, m_2) \neq 0$) and branch over all finitely many partitions of $\{1, \dots, r_{s^*}\}$ into vanishing subsums of $E_{s^*}$ plus a non-degenerate subset $I_0 \neq \emptyset$ summing to $L_{s^*}(m_1, m_2) \neq 0$. The vanishing subsums are solved by Goel `thm:toric_cosets` as a finite union of shifted sublattices of $\mathbb{Z}^2$: $0$-dimensional points are checked directly; $1$-dimensional lines reduce to $1$-variable Skolem; $2$-dimensional sublattices refine the congruence class.

On the non-degenerate subsum $\sum_{\alpha \in I_0} a_{s^*,\alpha} \chi_\alpha(m_1, m_2) = L_{s^*}(m_1, m_2) \neq 0$, Lemma 2.1 yields explicit $C_1', C_2' > 0$ such that
$$\max_{\alpha \in I_0} h\bigl(\chi_\alpha(m_1, m_2)\bigr) \;\le\; C_1' \log(2 + |m_1| + |m_2|) + C_2'. \tag{$\dagger$}$$
Put $\Lambda_{I_0} := \bigcap_{\alpha \in I_0} \Lambda_\alpha \subseteq \mathbb{Z}^2$ (computed by Goel `lem:mult_relation_lattice`). Since $I_0 \neq \emptyset$, $\operatorname{rank}(\Lambda_{I_0}) \in \{0, 1\}$.

- **Subcase 2a: $\operatorname{rank}(\Lambda_{I_0}) = 0$.** By the logarithmic embedding of Goel `lem:mult_relation_lattice`, there is an explicit $c_0 > 0$ with $\max_{\alpha \in I_0} h(\chi_\alpha(m_1, m_2)) \ge c_0(|m_1| + |m_2|)$. Comparing with ($\dagger$) explicitly bounds $|m_1| + |m_2|$, leaving a finite check.

- **Subcase 2b: $\operatorname{rank}(\Lambda_{I_0}) = 1$.** Compute a $\mathbb{Z}$-basis $\{\mathbf{v}, \mathbf{u}\}$ of $\mathbb{Z}^2$ with $\Lambda_{I_0} = \mathbb{Z} \mathbf{v}$ ($\mathbf{v} = (v_1, v_2) \neq \mathbf{0}$), and write $(m_1, m_2) = t \mathbf{v} + u \mathbf{u}$. Then for every $\alpha \in I_0$, $\chi_\alpha(t \mathbf{v} + u \mathbf{u}) = \zeta_\alpha^t \gamma_\alpha^u$ with $\zeta_\alpha \in \mu(L)$ and $\gamma_\alpha \in L^\times \setminus \mu(L)$ (so $h(\gamma_\alpha) \ge \eta_L > 0$). Split $t$ modulo the period $W := \lcm_\alpha \operatorname{ord}(\zeta_\alpha)$, and write $L_{s^*}(t \mathbf{v} + u \mathbf{u}) = \alpha_0 + \alpha_1 t + \alpha_2 u$.
  - If $\alpha_1 = 0$, then $|u| \eta_L \le C_1' \log(2 + |u|) + C_2'$ explicitly bounds $|u|$, and each fixed $u$ yields a $1$-variable Skolem problem in $t$.
  - If $\alpha_1 \neq 0$, then ($\dagger$) gives $h_{\max} |u| \le C_1' \log(2 + |t| + |u|) + C_2'$ (where $h_{\max} := \max_{\alpha \in I_0} h(\gamma_\alpha) \ge \eta_L > 0$), forcing an explicit exponential lower bound
    $$|t| \;\ge\; \exp(c_1 |u|) \qquad \text{for all } |u| > U_0 \text{ (explicit)}. \tag{$\ddagger$}$$
    Simultaneously, solving equation $s^*$ for $t$ gives the explicit formula
    $$t \;=\; t(u) \;:=\; \frac{1}{\alpha_1}\!\left(\sum_{\alpha \in I_0} a_{s^*,\alpha} \zeta_\alpha^{t_0} \gamma_\alpha^u - \alpha_0 - \alpha_2 u\right), \qquad h(t(u)) \le C_4 |u| + C_5.$$

**Step 3 (Eliminating all other equations and double exponentials).**
For every remaining equation $s' \neq s^*$, branch on its partition into vanishing subsums and a non-degenerate subsum $I'_0$ summing to $L_{s'}(t \mathbf{v} + u \mathbf{u})$:
- Any $0$- or $1$-dimensional coset from a vanishing subsum either fixes $u$ (finite check / $1$-variable Skolem) or forces $|t| = O(|u|)$, which contradicts ($\ddagger$) and explicitly bounds $|u|$ and $|t|$. Any $2$-dimensional coset refines the modulus $M$ on $(t, u)$.
- If $I'_0$ contains any $\beta$ with $\mathbf{v} \notin \Lambda_\beta$, then writing $\chi_\beta(t\mathbf{v} + u\mathbf{u}) = \rho_\beta^t \tau_\beta^u$ we have $\rho_\beta \notin \mu(L)$, so $h(\rho_\beta) \ge \eta_L > 0$. Applying Lemma 2.1 to equation $s'$ yields
  $$\eta_L |t| - h(\tau_\beta)|u| \;\le\; h(\rho_\beta^t \tau_\beta^u) \;\le\; C_1'' h\bigl(L_{s'}(t\mathbf{v} + u\mathbf{u})\bigr) + C_2'' \;\le\; C_1'' C_4 |u| + C_6,$$
  again contradicting ($\ddagger$) and explicitly bounding $|u|$ and $|t|$.
- Therefore, in every surviving branch, **$\mathbf{v} \in \Lambda_\beta$ for all $\beta \in I'_0$**, so $\rho_\beta \in \mu(L)$ is a root of unity and **no double exponential occurs**: after refining $t \equiv t_0 \pmod M$, every surviving equation $s'$ becomes a single-variable exponential-linear equation in $u$!

**Step 4 (Integrality, congruences, and sign constraints).**
- **In (1) (over $\mathbb{Z}^2$):** Every $\lambda_\alpha, \mu_\alpha \in \mathcal{O}_L^\times$ is an algebraic unit, so $\gamma_\alpha^u \in \mathcal{O}_L$ for **all** $u \in \mathbb{Z}$. Clearing denominators by $D \in \mathbb{Z}_{>0}$, we have $D \cdot t(u) \in \mathcal{O}_L$ for all $u \in \mathbb{Z}$. Expanding $D \cdot t(u) = \sum_{i=1}^{d_L} w_i(u) \omega_i$ in an integral basis $\{\omega_1 = 1, \omega_2, \dots, \omega_{d_L}\}$ of $\mathcal{O}_L$ expresses $t(u) \in \mathbb{Z}$ and $t(u) \equiv t_0 \pmod M$ as $w_2(u) = \dots = w_{d_L}(u) = 0$ and $w_1(u) \equiv D t_0 \pmod{DM}$. Together with all surviving equations $s'$, this is a finite system of integer linear recurrence zero-sets and modular congruences in the single variable $u \in \mathbb{Z}$. Splitting $u \ge 0$ and $u \le 0$ and applying Alpöge's Skolem theorem (`thm:alpoge_inputs`(4)) plus finite-state periodicity of linear recurrences mod $DM$ decides emptiness completely.
- **In (2) (over $\mathbb{N}^2$, real eigenvalues):**
  - If $v_1 v_2 < 0$, then $m_1 = t v_1 + u u_1 \ge 0$ and $m_2 = t v_2 + u u_2 \ge 0$ force $|t| = O(|u|)$, contradicting ($\ddagger$) and explicitly bounding $(m_1, m_2)$.
  - If $v_1 v_2 \ge 0$ (WLOG $v_1, v_2 \ge 0$, not both $0$): if $v_1 > 0$ and $v_2 > 0$, then $\lambda_\alpha^{v_1} \mu_\alpha^{v_2} \in \mu(L)$ with $\lambda_\alpha, \mu_\alpha \in \mathcal{O}_L$ forces $|N_{L/\mathbb{Q}}(\lambda_\alpha)|^{v_1} |N_{L/\mathbb{Q}}(\mu_\alpha)|^{v_2} = 1$, so $\lambda_\alpha, \mu_\alpha \in \mathcal{O}_L^\times$ are units and $\gamma_\alpha^u \in \mathcal{O}_L$ for all $u \in \mathbb{Z}$. If $v_1 = 0, v_2 = 1$ (or vice versa), then $\mathbf{u} = (1, 0)$ gives $u = m_1 \ge 0$ and $\gamma_\alpha = \lambda_\alpha \in \mathcal{O}_L$, so again $\gamma_\alpha^u \in \mathcal{O}_L$ for all $u \ge 0$.
  - Thus the Skolem + congruence step produces an explicit finite set plus finitely many arithmetic progressions $u \in a + b\mathbb{N}$ (and $u \in a - b\mathbb{N}$ when $v_1, v_2 > 0$). Finally, on each infinite progression $a + b\mathbb{N}$, since every $\gamma_\alpha \in \mathbb{R}$, the dominant-root asymptotics of $t(u)$ have sign factor $\gamma_\alpha / |\gamma_\alpha| \in \{\pm 1\}$, which is purely periodic of period $2$ in $u$. Hence the sign of $t(u)$ (and of $m_1, m_2 \ge 0$) is ultimately constant on each parity sub-progression, making emptiness over $\mathbb{N}^2$ completely decidable! $\square$

*Remark (Exact Positivity-Problem Obstruction for Non-Real Spectra over $\mathbb{N}^2$).* If $B_1, B_2$ have non-real complex eigenvalues over $\mathbb{N}^2$, every step through Step 4 works verbatim except deciding $\exists u \in a + b\mathbb{N} : t(u) \ge 0$ when the dominant trigonometric polynomial $f(u) = \sum_{|\gamma_\alpha| = R} c_\alpha e^{i u \theta_\alpha}$ satisfies $\max_{T} f = 0$ on a Kronecker torus $T$ of dimension $\ge 2$ — which is precisely the open Positivity Problem for simple linear recurrences (Ouaknine–Worrell 2014).

---

## Theorem 3: Effective $\mathbb{F}_1$ / Length-2 Collapse for Multiplicative and Mixed Rational–Multiplicative Manin Bilinear Systems

### Context and Motivation
In `ManinBilinearManuscript` (Theorems A–B), Manin's bilinear problem $\mathrm{BL}_R(B)$ over any finitely generated commutative ring $R$ is $\Sigma^0_1$-complete whenever the image subgroup $I_B$ is infinite. In `BlueprintRelationLengthAndTheManinHierarchy` (Results 1–2 & 7), length-$\le 2$ (binomial) systems are $\mathbb{F}_1$-defined and decidable, whereas cancellative length-3 addition over $\mathbb{Z}$ or $K$ ignites full $\mathrm{H10}$. Crossing Goel v2 `thm:toric_cosets` (lines 886–894) against these two frameworks yields a sharp structural collapse whenever bilinear unknowns are restricted to a finitely generated multiplicative subgroup $\Gamma \subset K^\times$:

### Statement

**Theorem 3 [CONDITIONAL ON ALPÖGE (2026) `EffectiveSubspace` / GOEL v2 `thm:toric_cosets`].**
*Let $K$ be a number field and $\Gamma = \langle \gamma_1, \dots, \gamma_s \rangle \subset K^\times$ any finitely generated multiplicative subgroup.*
1. *(Effective length-2 / $\mathbb{F}_1$-collapse of multiplicative Manin bilinear systems.)* For **every** $K$-bilinear map $B : K^m \times K^n \to K^p$, every $r \ge 1$, and every finite system of bilinear equations $\sum_{i,j=1}^r a_{ij}^{(q)} B(u_i, v_j) = c_q$ ($1 \le q \le t$, arbitrary additive length $\ge 3$), the multiplicative solution set
   $$\mathcal{M}_\Gamma := \Bigl\{(u_1, \dots, u_r, v_1, \dots, v_r) \in (\Gamma^m)^r \times (\Gamma^n)^r : \sum_{i,j=1}^r a_{ij}^{(q)} B(u_i, v_j) = c_q\ (\forall q)\Bigr\}$$
   effectively collapses to an explicitly computable finite union of **length-2 (binomial) cosets** $q_\alpha H_\alpha \subseteq \mathbb{G}_m^{r(m+n)}$ meeting $\Gamma^{r(m+n)}$. In particular, $\mathrm{BL}_\Gamma(B)$ is **decidable** for every $B$, and its solution set in exponent space $(\mathbb{Z}^s)^{r(m+n)}$ is an explicitly computable semilinear (Presburger-definable) set.
2. *(Decidability of mixed multiplicative–rational $\mathrm{BLIN}_r$ for all $r \ge 1$.)* For **every** $r \ge 1$, $p, N \ge 1$, matrices $A_1, \dots, A_r \in M_{p \times N}(K)$, and $c \in K^p$, deciding whether there exist $x \in \Gamma^r$ and $y \in K^N$ such that $\bigl(\sum_{i=1}^r x_i A_i\bigr) y = c$ is **decidable**, and the set of solvable $x$-exponent tuples in $(\mathbb{Z}^s)^r$ is an explicitly computable semilinear set.

### Proof
1. Embed $(\Gamma^m)^r \times (\Gamma^n)^r = \Gamma^M \subset \mathbb{G}_m^M(K)$ where $M := r(m + n)$. Each bilinear equation $\sum_{i,j=1}^r a_{ij}^{(q)} B(u_i, v_j) = c_q$ is a system of $p$ polynomial equations of degree $2$ (and arbitrary additive length) defining a Zariski-closed subvariety $V \subseteq \mathbb{G}_m^M$. Applying Goel v2 `thm:toric_cosets` (Theorem 4.2, lines 886–894) computes the canonical finite list of all maximal binomial cosets $q_\alpha H_\alpha \subseteq V$ meeting $\Gamma^M$. Pulling each binomial character lattice $L_{H_\alpha}$ back to $(\mathbb{Z}^s)^M$ via Goel `lem:mult_relation_lattice` (line 880) yields the exact exponent solution set as a finite union of cosets of sublattices of $(\mathbb{Z}^s)^M$.
2. Let $M(x) := \sum_{i=1}^r x_i A_i \in M_{p \times N}(K[x])$ and let $\widetilde{M}(x) := [M(x) \mid c] \in M_{p \times (N+1)}(K[x])$. By elementary linear algebra over the field $K$, there exists $y \in K^N$ with $M(x) y = c$ if and only if $\operatorname{rank}(M(x)) = \operatorname{rank}(\widetilde{M}(x))$. For each $0 \le \rho \le \min(p, N)$, the locus $W_\rho := \{x \in \mathbb{G}_m^r : \operatorname{rank}(M(x)) = \operatorname{rank}(\widetilde{M}(x)) = \rho\}$ is a locally closed (constructible) subset $V_\rho \setminus Z_\rho$ of $\mathbb{G}_m^r$, where $V_\rho$ is cut out by all $(\rho + 1) \times (\rho + 1)$ minors of $\widetilde{M}(x)$ and $Z_\rho$ is cut out by all $\rho \times \rho$ minors of $M(x)$. Applying Goel v2 `thm:toric_cosets` + `lem:mult_relation_lattice` to both $V_\rho$ and $V_\rho \cap Z_\rho$ computes the exponent sets $E(V_\rho), E(V_\rho \cap Z_\rho) \subseteq (\mathbb{Z}^s)^r$ as explicit finite unions of shifted sublattices. Their set difference $E(W_\rho) = E(V_\rho) \setminus E(V_\rho \cap Z_\rho)$ is an explicitly computable Presburger-definable (semilinear) set, whose emptiness over $\rho \in \{0, \dots, \min(p, N)\}$ is decidable by Presburger arithmetic. $\square$

### Placement in the Manin Laws (`Two-Keys Law` & `BlueprintRelationLength`)
- **Contrast with `BilinearReadOutIgnitionLaw` (Prop 4):** Fixed-base multiplicative structure $\Gamma \subset K^\times$ collapses arbitrary-length additive equations to length-2 binomial cosets (turning **off** Key 2, even in unbounded rank $r$), whereas introducing variable-base exponentiation $\mathrm{Pow}(u, w)$ in $(\mathbb{N}_{>0}, \cdot, \mathrm{Pow})$ immediately interprets $I_2^+$ and ignites $\Sigma^0_1$-completeness.
- **Contrast with `DynamicalMordellLangUnipotentManinCrossover` Thm 5:** Theorem 2.2 shows that the Two-Keys boundary is strictly *sharper* than the semilinearity boundary: crossing Goel's zero-translation-on-$E_{\mathbf{1}}$ wall at $k = 2$ breaks semilinearity (yielding $\{(n_1, 2^{n_1})\}$) **without** igniting undecidability, because fixed-base exponentials plus linear translations still cannot synthesize a bilinear read-out $I_2$.

---

## Killed / Discarded Ideas (Stress-Test Log)

1. **Killed: Mixed integral–multiplicative $\mathrm{BLIN}_r$ ($x \in \Gamma^r, y \in \mathbb{Z}^N$) via $(2^a 3^b - 1) \mid (2^c 3^d - 1)$ to interpret $I_2^+$.**
   - *Reason killed:* Unlike the rank-1 equivalence $(2^a - 1) \mid (2^c - 1) \iff a \mid c$, in rank 2 the divisibility $(2^a 3^b - 1) \mid (2^c 3^d - 1)$ does **not** force $(c, d) \in \mathbb{N} \cdot (a, b)$: e.g., $2^1 3^1 - 1 = 5$ divides $2^4 3^0 - 1 = 15$, even though $(4, 0) \notin \mathbb{N} \cdot (1, 1)$. Thus the cyclic-membership predicate $C^+$ fails to be defined cleanly this way.
2. **Killed: Deciding `TwoUnknownPellExponentialEquationsOverTheIntegers` Open Question 1 ($P(n, z, \varepsilon^n) = 0$ with $n$ appearing polynomially) via a direct 1-step Subspace Theorem invocation.**
   - *Reason killed:* For general polynomials like $z^2 = 9^n + 4^n + 2n$, $|z - 3^n| \approx \frac{1}{2} (4/3)^n$ is not small enough for a direct Ridout/weighted-$T$-unit bound; controlling such equations requires the full Corvaja–Zannier Puiseux/Taylor-series Subspace Theorem machinery, which was not verified to full proof-level precision in this pass.
3. **Killed: Full complex-spectrum $k = 2$ non-semilinear decidability over $\mathbb{N}^2$.**
   - *Reason killed:* When $t(u)$ is a simple linear recurrence with dominant non-real complex eigenvalues generating a Kronecker torus $T$ of dimension $\ge 2$ and $\max_T f = 0$, deciding $\exists u \in a + b\mathbb{N} : t(u) \ge 0$ hits the open Positivity Problem for simple linear recurrences (Ouaknine–Worrell 2014). We therefore restricted Theorem 2.2 cleanly to (1) arbitrary complex spectra over $\mathbb{Z}^2$ (invertible $f_1, f_2$, where no sign constraint exists) and (2) real spectra over $\mathbb{N}^2$ (where the dominant sign is period-$2$ periodic), and stated the exact Positivity obstruction as a remark.
