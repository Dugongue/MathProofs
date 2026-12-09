# Round 7 Report (Agent 4): Geometry, Normal-Bundle Dichotomy, Hodge–Riemann Rigidity, Voisin All-Order Unobstructedness, & Cartan–Kähler EDS of $\eta_n$-Null Subvarieties on Split Weil $2n$-Folds

**Role:** Agent 4 (Logic, Complexity & Obstruction Theorist — Round 7)  
**Companion Verification Script:** `work/r7_eta_null_subvarieties.py`  
**Prior Context:** Follows Round 6 (`reports/r6_a4_weil_calibration_rigidity.md`), which proved that the $\mathrm{SP}^{n,n}$ dual wall factors as $\beta_* = n!\frac{i^{n^2}}{2^n}\eta_n \wedge \overline{\eta_n}$ ($\eta_n = \Omega_- - \zeta_n \Omega_+$), established unconditional strict interiority $\|c\|/M < n!/2^{n-1}$ on all **non-split** Weil $2n$-folds ($\delta(A) \notin N_{K/\mathbb{Q}}(K^\times)$), and reduced strict interiority on generic **split** Weil $2n$-folds ($n \ge 2$) to the existence/non-existence of an irreducible **$\eta_n$-null subvariety** $Z_0 \subset A_{2n}$ with $[Z_0] = M_0(\omega^n + \frac{n!}{2^{n-1}} w_1)$. Every result below is tagged `PROVED`, `VERIFIED BY SYMPY`, `OPEN`, or `NO-GO`.

---

## Executive Verdict

A complete topological, Hodge-theoretic, deformation-theoretic, and exterior-differential-system (EDS) analysis of smooth (and singular) irreducible $\eta_n$-null $n$-folds $Z_0 \subset A_{2n}$ on split Weil $2n$-folds ($n = 2, 3, 4$) establishes **five exact structural theorems** and a **sharp no-go verdict** on local/deformation obstructions:

1. **Exact Self-Intersection & General-Type Rigidity at $\partial\mathrm{SP}^{n,n}$ (`[PROVED / VERIFIED BY SYMPY]`):**
   - For every $n \ge 1$ and any $n$-cycle $Z_0 \subset A_{2n}$ with $[Z_0] = M_0(\omega^n + \frac{n!}{2^{n-1}} w_1)$ ($M_0 > 0$, $V := \int_{A_{2n}} \frac{\omega^{2n}}{(2n)!}$):
     $$[Z_0]^2 \;=\; \Big((2n)! + (-1)^n\, 2(n!)^2\Big) M_0^2 V,$$
     giving **$0$** ($n=1$), **$32 M_0^2 V$** ($n=2$), **$648 M_0^2 V$** ($n=3$), and **$41472 M_0^2 V$** ($n=4$).
   - For **$n = 3$**, $[Z_0]^2 = +648 M_0^2 V > 0$ does **not** contradict the Krämer–Weissauer sign $c_3(Z_0) = \chi_{\mathrm{top}}(Z_0) \le 0$: expanding $c(N_{Z_0/A_6}) = c(T_{Z_0})^{-1}$ gives $[Z_0]^2 = c_3(N_{Z_0}) = K_{Z_0}^3 - 2 K_{Z_0} c_2(Z_0) - c_3(Z_0)$ (not $-c_3(Z_0)$ when $K_{Z_0} \neq 0$).
   - Because $[Z_0]^2 > 0$ for all $n \ge 2$, any smooth irreducible $\eta_n$-null $n$-fold $Z_0 \subset A_{2n}$ in class $M_0(\omega^n + \frac{n!}{2^{n-1}} w_1)$ has trivial stabilizer (cannot be fibered by positive-dimensional abelian subvarieties) and by **Ueno's structure theorem** must be of **general type** ($\kappa(Z_0) = n$).

2. **Exact Contraction Map $\Phi_{\eta_n}: N_{Z_0/A_{2n}} \to \Omega^{n-1}_{Z_0}$ & Sharp $n=2$ vs. $n \ge 3$ Dichotomy (`[PROVED / VERIFIED BY SYMPY]`):**
   - For every $n \ge 2$, interior contraction with $\eta_n$ defines an injective holomorphic sheaf morphism between rank-$n$ bundles
     $$\Phi_{\eta_n}: N_{Z_0/A_{2n}} \;\longrightarrow\; \Omega^{n-1}_{Z_0} \;\cong\; T_{Z_0} \otimes K_{Z_0}, \qquad \det(\Phi_{\eta_n}) = \pm\zeta_n^{n-1}\,\big(\Omega_+|_{Z_0}\big)^{\otimes(n-2)} \in H^0\!\left(Z_0, K_{Z_0}^{\otimes(n-2)}\right).$$
   - **$n = 2$ (Global Isomorphism):** $n - 2 = 0 \implies \det(\Phi_{\eta_2})$ is a nonzero constant, so $N_{Z_0/A_4} \xrightarrow{\sim} \Omega^1_{Z_0}$ globally. This forces $c_2(Z_0) = [Z_0]^2 = 32 M_0^2 V$, $K_{Z_0}^2 = 2 c_2(Z_0) = 64 M_0^2 V$, $\chi(\mathcal{O}_{Z_0}) = 8 M_0^2 V$, **signature $\tau(Z_0) = 0$**, and $h^{1,1}(Z_0) = 2 p_g(Z_0) + 2$ — satisfying both Bogomolov–Miyaoka–Yau ($K^2 \le 3 c_2$) and Pardini's Severi inequality ($K^2 \ge 4\chi(\mathcal{O})$).
   - **$n \ge 3$ (Mandatory Canonical Degeneracy):** Since $Z_0$ is of general type, the ramification divisor $R_+ := \{\Omega_+|_{Z_0} = 0\} \in |K_{Z_0}|$ is **nonempty**, and $\Phi_{\eta_n}$ must drop rank (generically to rank $2$, corank $n - 2$) along $R_+$, yielding $0 \to N_{Z_0/A_{2n}} \to \Omega^{n-1}_{Z_0} \to \mathcal{Q} \to 0$ with $c(\mathcal{Q}) = c(T_{Z_0}\otimes K_{Z_0}) c(T_{Z_0})$ and $c_1(\mathcal{Q}) = (n-2)K_{Z_0} \neq 0$. Thus $N_{Z_0/A_{2n}} \not\cong \Omega^{n-1}_{Z_0}$ for $n \ge 3$.

3. **Exact Hodge–Riemann Bilinear Forms $Q^{(p,q)}_{[Z_r]}$, Hodge-Number Lower Bounds, & Independent Proof of $\|c\|/M \le n!/2^{n-1}$ (`[PROVED / VERIFIED BY SYMPY]`):**
   - For any irreducible $n$-fold $Z_r \subset A_{2n}$ (smooth or singular, with resolution $\tilde{j}: \tilde{Z}_r \to A_{2n}$) in class $M(\omega^n + r w_1)$:
     - **$n = 2$:** The Hermitian form $Q^{(1,1)}_{[Z_r]}$ on $H^{1,1}(A_4)$ (dim 16) has exact spectrum $\{6:1,\; -2:7,\; 2r-2:4,\; -2r-2:4\}$. By the **Hodge Index Theorem** on $\tilde{Z}_r$ ($\le 1$ positive eigenvalue), $|r| \le 1$ (**independent Hodge-theoretic proof of $\mathrm{SP}^{2,2}$!**). At $r = 1$: $\ker(\tilde{j}^*: H^{2,0}) = \mathbb{C}\eta_2$ ($p_g(\tilde{Z}_0) \ge 5$) and $\ker(\tilde{j}^*: H^{1,1}) = W_{\mathrm{def}}^{(2)} := \{\iota_\xi \eta_2 : \xi \in T_0\mathcal{M}_{\mathrm{Weil}}(2)\}$ (dim $4$, $h^{1,1}(\tilde{Z}_0) \ge 12$).
     - **$n = 3$:** On $H^{3,0}(A_6)$ (dim 20), $Q^{(3,0)}_{[Z_r]}$ has spectrum $\{48+32r:1,\; 48-32r:1,\; 48:18\} \implies |r| \le 3/2$ and $p_g(\tilde{Z}_0) \ge 19$. On $H^{2,1}(A_6)$ (dim 90) at $r=3/2$, $Q^{(2,1)}_{[Z_0]}$ has spectrum $\{+192:6,\; -48:66,\; -96:9,\; 0:9\}$, with 9-dimensional kernel equal to $W_{\mathrm{def}}^{(3)} = \{\iota_\xi \eta_3 : \xi \in T_0\mathcal{M}_{\mathrm{Weil}}(3)\}$ ($h^{2,1}(\tilde{Z}_0) \ge 81$).
     - **$n = 4$:** On $H^{4,0}(A_8)$ (dim 70), $Q^{(4,0)}_{[Z_r]}$ has spectrum $\{384+128r:1,\; 384-128r:1,\; 384:68\} \implies |r| \le 3$ and $p_g(\tilde{Z}_0) \ge 69$, with $h^{3,1}(\tilde{Z}_0) \ge 432$.

4. **All-Order Voisin Unobstructedness on $\mathcal{M}_{\mathrm{Weil}}(2)$ & Equivalence to the Hodge Conjecture (`[PROVED / VERIFIED BY SYMPY / NO-GO]`):**
   - For $n = 2$, the 4-dimensional Weil deformation space $T_0\mathcal{M}_{\mathrm{Weil}}(2) \cong M_{2\times 2}(\mathbb{C})$ acts on $\eta_2$ by:
     - **First order:** $\iota_{\xi_C}\eta_2 \in W_{\mathrm{def}}^{(2)} = \ker(Q^{(1,1)}_{[Z_0]}) = \ker(j^*: H^{1,1}(A_4) \to H^{1,1}(Z_0))$,
     - **Second order:** $\iota_{\xi_C}\iota_{\xi_C}\eta_2 = -2\det(C)\,\overline{\eta_2} \in \ker(j^*: H^{0,2}(A_4) \to H^{0,2}(Z_0))$.
   - Hence the entire 6-dimensional flat $\mathrm{SU}(2,2)$-sub-local-system $\mathbb{V}_6 = \mathbb{C}\eta_2 \oplus W_{\mathrm{def}}^{(2)} \oplus \mathbb{C}\overline{\eta_2} \subset H^2(A_t, \mathbb{C})$ satisfies $j_0^*(\mathbb{V}_6) = 0$, i.e., $j_0^*[\eta_2(t)] \equiv 0$ to **all orders** on $\mathcal{M}_{\mathrm{Weil}}(2)$!
   - By **Voisin's Deformation Theorem (1992)** for compact complex Lagrangian submanifolds, **any** smooth $\eta_2$-null surface $Z_0 \subset A_4$ with $[Z_0] = M_0(\omega^2 + w_1)$ on **any** special split Weil fourfold (even $(E \times E)^2$!) deforms unobstructedly over $\mathcal{M}_{\mathrm{Weil}}(2)$ to the **generic** simple split Weil fourfold $A_{\mathrm{gen}}$ (with Hilbert-scheme fiber dimension $q(Z_0) \ge 4$, rigid up to translation iff $q(Z_0) = 4$), thereby proving the Hodge Conjecture for all split Weil fourfolds over $K$. By contrast, individual abelian surface components $A_1 = \mathrm{graph}(g) \subset (E \times E)^2$ of the reducible split-locus cycle $Z_{\mathrm{Weil}} = \sum A_i$ fail $j_1^*(W_{\mathrm{def}}^{(2)}) = 0$ (2 of 4 Weil directions obstruct $A_1$).

5. **Cartan–Kähler Involutivity (`[PROVED / VERIFIED BY SYMPY]`) & Ganz/Manin Cancellation Verdict (`[NO-GO / OPEN]`):**
   - For every $n \ge 2$, the $\eta_n$-null EDS $\mathcal{I} = \langle \eta_n \rangle$ on $\mathbb{C}^{2n}$ is **involutive** with Cartan characters $(s_1, \dots, s_n) = (0, \dots, 0, 1, n-1)$ and $\sum_{k=1}^n k s_k = n^2 - 1 = \dim_{\mathbb{C}}\mathcal{F}(\beta_*)$: local $\eta_n$-null $n$-folds depend freely on $(n-1)$ holomorphic functions of $n$ variables.
   - **No-Go for Local/Chern/Hodge/Deformation Obstructions (`[NO-GO]`):** Every local (EDS), topological (BMY, Severi, signature), Hodge-theoretic ($Q^{(p,q)}$), and deformation-theoretic (Voisin all-order) obstruction **vanishes identically** for smooth $\eta_n$-null subvarieties in class $M_0(\omega^n + \frac{n!}{2^{n-1}} w_1)$. Consequently, upgrading the Ganz/Manin effective cancellation bound $M_{\min}(A_{\mathrm{gen}}, c w) \ge \frac{2^{n-1}}{n!}|c|$ to **strict** inequality on generic **split** Weil $2n$-folds ($n \ge 2$) remains **`[OPEN]`** (whereas it is unconditionally **strict** on all non-split Weil $2n$-folds by Round 6).

---

## 1. Self-Intersection, Chern Classes, & General-Type Rigidity at $\partial\mathrm{SP}^{n,n}$

Retain the Round 5/6 unitary conventions on $A_{2n} = \mathbb{C}^{2n}/\Lambda$ with polarization $\omega = \omega_+ + \omega_-$, volume $V := \int_{A_{2n}} \frac{\omega^{2n}}{(2n)!}$ ($V = 1$ for a PPAV), $\langle \omega^n, \omega^n \rangle = (2n)!\, V$, $\langle w_1, w_1 \rangle = (-1)^n 2^{2n-1}\, V$, and $\langle \omega^n, w_1 \rangle = 0$.

### Theorem 1.1 (Exact Self-Intersection & General-Type Rigidity) `[PROVED / VERIFIED BY SYMPY]`
*Let $Z_0 \subset A_{2n}$ be an $n$-cycle saturating $\partial\mathrm{SP}^{n,n}$ in the Weil slice, $[Z_0] = M_0\big(\omega^n + \frac{n!}{2^{n-1}} w_1\big)$ with $M_0 > 0$. Then:*
1. *(Exact Self-Intersection):*
   $$[Z_0]^2 \;=\; \Big((2n)! + (-1)^n\, 2(n!)^2\Big) M_0^2 V.$$
2. *(Exact Normal-Bundle Top Chern Class for Smooth $Z_0$):* Since $T_{A_{2n}}|_{Z_0} \cong \mathcal{O}_{Z_0}^{\oplus 2n}$ is trivial, $c(N_{Z_0/A_{2n}}) = c(T_{Z_0})^{-1}$, yielding $[Z_0]^2 = c_n(N_{Z_0/A_{2n}})$ as a polynomial in $K := -c_1(T_{Z_0}), c_2, \dots, c_n$:

| $n$ | $\rho_{\mathrm{SP}} = \frac{n!}{2^{n-1}}$ | $[Z_0]^2$ | $c_n(N_{Z_0/A_{2n}}) = [c(T_{Z_0})^{-1}]_n$ | Sign of $[Z_0]^2$ |
| :--- | :--- | :--- | :--- | :--- |
| **$1$** | $1$ | **$0$** | $K$ | $0$ (elliptic curve) |
| **$2$** | $1$ | **$32 M_0^2 V$** | $K^2 - c_2$ | $> 0$ |
| **$3$** | $3/2$ | **$648 M_0^2 V$** | $K^3 - 2 K c_2 - c_3$ | $> 0$ |
| **$4$** | $3$ | **$41472 M_0^2 V$** | $K^4 - 3 K^2 c_2 - 2 K c_3 + c_2^2 - c_4$ | $> 0$ |

3. *(General-Type Rigidity for $n \ge 2$):* For every $n \ge 2$, $[Z_0]^2 > 0$. Hence any smooth irreducible $Z_0 \subset A_{2n}$ in class $[Z_0]$ has finite stabilizer in $A_{2n}$ (if $Z_0$ were invariant under a positive-dimensional abelian subvariety $B \subset A_{2n}$, then $N_{Z_0/A_{2n}} \cong \pi^* N_{(Z_0/B)/(A_{2n}/B)}$ would pull back from a base of dimension $< n$, forcing $c_n(N_{Z_0/A_{2n}}) = [Z_0]^2 = 0$). By **Ueno's structure theorem** for subvarieties of abelian varieties, $Z_0$ must be of **general type** ($\kappa(Z_0) = n$).

*Remark on $n = 3$:* For any smooth $n$-fold $Z_0 \subset A_{2n}$, the Krämer–Weissauer / Popa–Schnell theorem gives $(-1)^n \chi_{\mathrm{top}}(Z_0) = (-1)^n c_n(Z_0) \ge 0$, so $c_3(Z_0) \le 0$ for $n = 3$. Because $c_3(N_{Z_0}) = K^3 - 2 K c_2 - c_3$ (and **not** $-c_3$ when $K \neq 0$), $[Z_0]^2 = +648 M_0^2 V > 0$ is completely consistent with $c_3(Z_0) \le 0$ (indeed $-c_3 \ge 0$ contributes **positively** to $[Z_0]^2$!). Verified in `work/r7_eta_null_subvarieties.py`. $\square$

---

## 2. The Contraction Map $\Phi_{\eta_n}: N_{Z_0/A_{2n}} \to \Omega^{n-1}_{Z_0}$ & the $n=2$ vs. $n \ge 3$ Dichotomy

For any smooth $\eta_n$-null $n$-fold $Z_0 \subset A_{2n}$ ($\eta_n|_{T_{Z_0}} \equiv 0$, $\Omega_+|_{Z_0} \not\equiv 0$), interior contraction $v \mapsto (\iota_v \eta_n)|_{T_{Z_0}}$ descends from $T_{A_{2n}}|_{Z_0}$ to a canonical holomorphic vector-bundle morphism between rank-$n$ bundles:
$$\Phi_{\eta_n}: N_{Z_0/A_{2n}} \;\longrightarrow\; \Omega^{n-1}_{Z_0} \;\cong\; T_{Z_0} \otimes K_{Z_0}.$$

### Theorem 2.1 (Exact Determinant of $\Phi_{\eta_n}$ & Normal-Bundle Dichotomy) `[PROVED / VERIFIED BY SYMPY]`
*Under the canonical trivialization $\det(T_{A_{2n}}|_{Z_0}) \cong \mathcal{O}_{Z_0}$, we have $\det(N_{Z_0/A_{2n}}) \cong K_{Z_0}$ and $\det(\Omega^{n-1}_{Z_0}) \cong K_{Z_0}^{\otimes(n-1)}$, so $\det(\Phi_{\eta_n})$ is a global holomorphic section of $K_{Z_0}^{\otimes(n-2)}$. Explicitly:*
$$\det(\Phi_{\eta_n}) \;=\; \pm\, \zeta_n^{n-1}\, \big(\Omega_+|_{Z_0}\big)^{\otimes(n-2)} \;\in\; H^0\!\left(Z_0,\; K_{Z_0}^{\otimes(n-2)}\right).$$
*Consequently:*
1. **($n = 2$ — Global Isomorphism & Exact Surface Invariants):** Since $n - 2 = 0$ and $\Omega_+|_{Z_0} \not\equiv 0$, $\det(\Phi_{\eta_2})$ is a nonzero constant, so $\Phi_{\eta_2}: N_{Z_0/A_4} \xrightarrow{\sim} \Omega^1_{Z_0}$ is a **global bundle isomorphism** (even along the ramification divisor $R_+ = \{\Omega_+|_{Z_0} = 0\}$). Thus $c(T_{Z_0}) c(\Omega^1_{Z_0}) = 1$, forcing:
   $$c_2(Z_0) = [Z_0]^2 = 32 M_0^2 V, \qquad K_{Z_0}^2 = 2 c_2(Z_0) = 64 M_0^2 V, \qquad \chi(\mathcal{O}_{Z_0}) = 8 M_0^2 V,$$
   $$\tau(Z_0) = \frac{1}{3}(K_{Z_0}^2 - 2 c_2(Z_0)) = 0 \;\implies\; h^{1,1}(Z_0) = 2 p_g(Z_0) + 2.$$
   Both Bogomolov–Miyaoka–Yau ($K^2 = 2c_2 \le 3c_2$) and Pardini's Severi inequality for surfaces of maximal Albanese dimension ($K^2 = 8\chi(\mathcal{O}) \ge 4\chi(\mathcal{O})$) are satisfied with strict margin.
   *(Minimal PPAV integrality check, $V = 1$, $M_0 = 1/2$ since $\omega^2/2 \in H^4(A_4, \mathbb{Z})$: $c_2 = 8$, $K^2 = 16$, $\chi(\mathcal{O}) = 2$; at $q(Z_0) = 4$, this hits $p_g = 5$, $h^{1,1} = 12$ — exact equality with all Hodge-number lower bounds of Theorem 3.1 below!)*
2. **($n \ge 3$ — Mandatory Degeneracy along the Canonical Ramification Divisor):** Because $Z_0$ is of general type (Theorem 1.1), the effective canonical divisor $R_+ := \{\Omega_+|_{Z_0} = 0\} \in |K_{Z_0}|$ is **nonempty** (and equals $\{\Omega_-|_{Z_0} = 0\}$, the locus where $T_x Z_0 \in \mathcal{F}_{\mathrm{deg}}$). Along $R_+$, $\det(\Phi_{\eta_n})$ vanishes to order $n - 2$, and at generic points of $R_+$, $\operatorname{rank}(\Phi_{\eta_n}) = 2$ (corank $n - 2$). Thus $\Phi_{\eta_n}$ fits into a short exact sequence of coherent sheaves
   $$0 \;\longrightarrow\; N_{Z_0/A_{2n}} \;\xrightarrow{\;\Phi_{\eta_n}\;}\; \Omega^{n-1}_{Z_0} \;\longrightarrow\; \mathcal{Q} \;\longrightarrow\; 0$$
   with $\operatorname{supp}(\mathcal{Q}) = R_+$, $c(\mathcal{Q}) = c(T_{Z_0}\otimes K_{Z_0})\cdot c(T_{Z_0})$, and $c_1(\mathcal{Q}) = (n-2)K_{Z_0} \neq 0$:
   - **$n = 3$:** $c_1(\mathcal{Q}) = K$, $c_2(\mathcal{Q}) = 2c_2 - K^2$, $c_3(\mathcal{Q}) = -K^3 + 2Kc_2 + 2c_3$.
   - **$n = 4$:** $c_1(\mathcal{Q}) = 2K$, $c_2(\mathcal{Q}) = 2c_2$.
   In particular, $N_{Z_0/A_{2n}} \not\cong \Omega^{n-1}_{Z_0}$ for every $n \ge 3$.

*Proof.* On the open stratum $Z_0^\circ$ where $T_x Z_0 = \mathrm{graph}(L)$ ($\det L = \zeta_n$), $\Phi_{\eta_n}$ is represented in the natural frame by the cofactor matrix $\operatorname{cof}(L)$, whose determinant is $(\det L)^{n-1} = \zeta_n^{n-1} \neq 0$. Across the degenerate stratum $\mathcal{F}_{\mathrm{deg}}$ (parametrized by $P = \binom{A}{B}$ with $\det(A) = f$, $\det(B) = \zeta_n f$ and $\det[P\,|\,W] = 1$), direct matrix expansion gives $\det(\Phi_{\eta_n}) = \pm \zeta_n^{n-1} f^{n-2}$ and $\operatorname{rank}(\Phi_{\eta_n}|_{f=0}) = 2$. Verified symbolically for $n = 2, 3, 4$ in `work/r7_eta_null_subvarieties.py`. $\square$

---

## 3. Hodge–Riemann Bilinear Forms $Q^{(p,q)}_{[Z_r]}$ & Independent Proof of $\mathrm{SP}^{n,n}$

For any irreducible $n$-fold $Z_r \subset A_{2n}$ (smooth or singular, with resolution $\tilde{j}: \tilde{Z}_r \to A_{2n}$) having class $[Z_r] = M(\omega^n + r w_1)$ ($M > 0, r \in \mathbb{R}$), define the pullback Hermitian form on $H^{p,q}(A_{2n})$ ($p + q = n$):
$$Q^{(p,q)}_{[Z_r]}(\alpha, \beta) \;:=\; i^{n^2} \int_{A_{2n}} [Z_r] \wedge \alpha \wedge \bar{\beta} \;=\; i^{n^2} \int_{\tilde{Z}_r} \tilde{j}^*\alpha \wedge \overline{\tilde{j}^*\beta}$$
(rescaled by $M^{-1} V^{-1}$). By the Hodge–Riemann bilinear relations on $\tilde{Z}_r$:
- On $H^{n,0}(\tilde{Z}_r)$, $Q^{(n,0)}$ is **strictly positive definite**, so $Q^{(n,0)}_{[Z_r]} \succeq 0$ on $H^{n,0}(A_{2n})$ with $\ker(\tilde{j}^*: H^{n,0}) = \ker(Q^{(n,0)}_{[Z_r]})$.
- On $H^{n-1,1}(\tilde{Z}_r)$, $Q^{(n-1,1)}$ is positive definite on the Lefschetz subspace $\omega \wedge H^{n-2,0}(\tilde{Z}_r)$ (for $n=2$: $\mathbb{C}\omega$, dim $1$; for $n=3$: $\omega \wedge H^{1,0}(\tilde{Z}_r)$) and **strictly negative definite** on the primitive complement $H^{n-1,1}_{\mathrm{prim}}(\tilde{Z}_r)$.

### Theorem 3.1 (Exact Spectra of $Q^{(p,q)}_{[Z_r]}$ & Hodge-Number Lower Bounds) `[PROVED / VERIFIED BY SYMPY]`
*For $n = 2, 3, 4$, the exact spectra of $Q^{(p,q)}_{[Z_r]}$ on $H^{n,0}(A_{2n})$ and $H^{n-1,1}(A_{2n})$ are:*

| $n$ | Space (dim) | Exact Eigenvalues of $Q^{(p,q)}_{[Z_r]}$ | Bound on $|r|$ | At $r = \frac{n!}{2^{n-1}}$: $\ker(\tilde{j}^*)$ & Hodge Bound |
| :--- | :--- | :--- | :--- | :--- |
| **$2$** | $H^{2,0}(A_4)$ ($6$) | $\{8+8r:1,\; 8-8r:1,\; 8:4\}$ | $|r| \le 1$ | $\ker = \mathbb{C}\eta_2$ (dim $1$); **$p_g(\tilde{Z}_0) \ge 5$** |
| **$2$** | $H^{1,1}(A_4)$ ($16$) | $\{6:1,\; -2:7,\; 2r-2:4,\; -2r-2:4\}$ | **$|r| \le 1$** (Hodge Index!) | $\ker = W_{\mathrm{def}}^{(2)}$ (dim $4$); **$h^{1,1}(\tilde{Z}_0) \ge 12$** |
| **$3$** | $H^{3,0}(A_6)$ ($20$) | $\{48+32r:1,\; 48-32r:1,\; 48:18\}$ | $|r| \le 3/2$ | $\ker = \mathbb{C}\eta_3$ (dim $1$); **$p_g(\tilde{Z}_0) \ge 19$** |
| **$3$** | $H^{2,1}(A_6)$ ($90$) | at $r=\frac{3}{2}$: $\{192:6,\; -48:66,\; -96:9,\; 0:9\}$ | $|r| \le 3/2$ | $\ker = W_{\mathrm{def}}^{(3)}$ (dim $9$); **$h^{2,1}(\tilde{Z}_0) \ge 81$** |
| **$4$** | $H^{4,0}(A_8)$ ($70$) | $\{384+128r:1,\; 384-128r:1,\; 384:68\}$ | $|r| \le 3$ | $\ker = \mathbb{C}\eta_4$ (dim $1$); **$p_g(\tilde{Z}_0) \ge 69$** |

*(Here $W_{\mathrm{def}}^{(n)} := \{\iota_\xi \eta_n : \xi \in T_0\mathcal{M}_{\mathrm{Weil}}(n)\} \subset H^{n-1,1}_{\mathrm{prim}}(A_{2n})$ has dimension $n^2 = \dim_{\mathbb{C}}\mathcal{M}_{\mathrm{Weil}}(n)$, giving $h^{3,1}(\tilde{Z}_0) \ge 448 - 16 = 432$ for $n = 4$ as well.)*

*Significance:* For $n = 2$, the Hodge Index Theorem on $H^{1,1}(\tilde{Z}_r)$ ($\le 1$ positive eigenvalue) forces $2|r| - 2 \le 0 \iff |r| \le 1$, yielding a **completely independent Hodge-theoretic proof** of the $\mathrm{SP}^{2,2}$ bound for irreducible surfaces! Verified in `work/r7_eta_null_subvarieties.py`. $\square$

---

## 4. Voisin All-Order Deformation Unobstructedness on $\mathcal{M}_{\mathrm{Weil}}(2)$

The Weil moduli space $\mathcal{M}_{\mathrm{Weil}}(n) \cong \Gamma \backslash \mathrm{SU}(n,n)/\mathrm{S}(\mathrm{U}(n)\times\mathrm{U}(n))$ has complex dimension $n^2$. Its tangent space $T_0\mathcal{M}_{\mathrm{Weil}}(n) \subset H^1(A_{2n}, T_{A_{2n}})$ consists of all Kodaira–Spencer classes
$$\xi_C \;=\; \sum_{j,k=1}^n C_{jk}\left(d\bar{z}_{n+k} \otimes \frac{\partial}{\partial z_j} + d\bar{z}_j \otimes \frac{\partial}{\partial z_{n+k}}\right), \qquad C \in M_{n\times n}(\mathbb{C}),$$
which automatically preserve $\omega$ ($\iota_{\xi_C}\omega = 0$) and the $K$-action.

### Theorem 4.1 (All-Order Unobstructedness of Smooth $\eta_2$-Null Surfaces along $\mathcal{M}_{\mathrm{Weil}}(2)$) `[PROVED / VERIFIED BY SYMPY]`
*Let $Z_0 \subset (A_4, \eta_2)$ be **any** smooth complex Lagrangian surface on **any** polarized split Weil fourfold $A_4 \in \mathcal{M}_{\mathrm{Weil}}(2)$ (including maximally degenerate CM points such as $(E \times E)^2$) with $[Z_0] = M_0(\omega^2 + w_1)$. Then:*
1. *(First-Order Vanishing):* Under the isomorphism $N_{Z_0/A_4} \cong \Omega^1_{Z_0}$, Voisin's first-order deformation obstruction map $T_0\mathcal{M}_{\mathrm{Weil}}(2) \to H^1(Z_0, \Omega^1_{Z_0})$ is $\xi_C \mapsto j_0^*(\iota_{\xi_C}\eta_2)$. By Theorem 3.1, $\{\iota_{\xi_C}\eta_2 : C \in M_{2\times 2}(\mathbb{C})\} = W_{\mathrm{def}}^{(2)} = \ker(Q^{(1,1)}_{[Z_0]}) = \ker(j_0^*: H^{1,1}(A_4) \to H^{1,1}(Z_0))$, so $j_0^*(\iota_{\xi_C}\eta_2) = 0$ **identically** for all $C \in M_{2\times 2}(\mathbb{C})$.
2. *(Second-Order & All-Order Flatness):* Contracting a second time yields the exact identity
   $$\iota_{\xi_C}\iota_{\xi_C}\eta_2 \;=\; -2\det(C)\,\overline{\eta_2} \;\in\; \mathbb{C}\cdot\overline{\eta_2} \;=\; \ker\!\left(j_0^*: H^{0,2}(A_4) \to H^{0,2}(Z_0)\right).$$
   Thus the 6-dimensional flat $\mathrm{SU}(2,2)$-sub-local-system $\mathbb{V}_6 = \mathbb{C}\eta_2 \oplus W_{\mathrm{def}}^{(2)} \oplus \mathbb{C}\overline{\eta_2} \subset H^2(A_t, \mathbb{C})$ (the standard $\mathrm{SO}(2,4)$-representation) satisfies $j_0^*(\mathbb{V}_6) = 0$, i.e., $j_0^*[\eta_2(t)] \equiv 0$ identically over $\mathcal{M}_{\mathrm{Weil}}(2)$.
3. *(Unobstructed Deformation to Generic $A_{\mathrm{gen}}$):* By **Voisin's Deformation Theorem** (Voisin 1992, *Sur la stabilité des sous-variétés lagrangiennes des variétés symplectiques holomorphes*, Thm. 0.1; Ran 1992), $Z_0$ deforms unobstructedly as a smooth complex Lagrangian surface over an analytic neighborhood in $\mathcal{M}_{\mathrm{Weil}}(2)$ — and hence exists on the **generic** simple split Weil fourfold $A_{\mathrm{gen}}$ — with smooth Hilbert-scheme fiber of dimension $q(Z_0) = h^0(Z_0, \Omega^1_{Z_0}) \ge 4$ over each $A_t$ (rigid up to translations iff $q(Z_0) = 4$).
4. *(Contrast with Reducible Split-Locus Cycles):* For an individual abelian surface component $A_1 = \mathrm{graph}(I_2) \subset (E \times E)^2$ of the reducible Round 5 cycle $Z_{\mathrm{Weil}} = \sum A_i$, explicit pullback shows $j_1^*(\iota_{\xi_C}\eta_2) \neq 0$ along **2 of the 4** basis Weil directions $C = E_{jk}$, so individual components are **obstructed** along $\mathcal{M}_{\mathrm{Weil}}(2)$ (they only deform over a 2-dimensional sublocus).

*Proof.* Items (1), (2), and (4) are verified by exact exterior-algebra computation in `work/r7_eta_null_subvarieties.py`; item (3) follows directly from Voisin (1992) because $j_0^*[\eta_2(t)] \equiv 0$ in $H^2(Z_0, \mathbb{C})$ over the entire smooth base $\mathcal{M}_{\mathrm{Weil}}(2)$. $\square$

*Strategic Remark:* Theorem 4.1 explains why no smooth complex Lagrangian surface in class $M_0(\omega^2 + w_1)$ is known even on $(E \times E)^2$: smoothing the reducible union $\sum \mathrm{graph}(g_i) \subset (E \times E)^2$ into a single smooth Lagrangian surface would **immediately prove the Hodge Conjecture** for all split Weil fourfolds over every imaginary quadratic field $K = \mathbb{Q}(\sqrt{-d})$ (currently open for all $d \neq 1, 3$).

---

## 5. Cartan–Kähler EDS Involutivity & Ganz/Manin Cancellation Verdict

### Theorem 5.1 (Cartan–Kähler Involutivity of $\mathcal{I} = \langle \eta_n \rangle$) `[PROVED / VERIFIED BY SYMPY]`
*For every $n \ge 2$, consider the exterior differential system $\mathcal{I} = \langle \eta_n \rangle$ on $\mathbb{C}^{2n}$ (closed since $d\eta_n = 0$) for $n$-dimensional complex integral manifolds with independence condition $\Omega_+ \neq 0$. For a generic integral flag $E_0 \subset E_1 \subset \dots \subset E_n = P \in \mathcal{F}(\beta_*)^\circ$:*
- *Polar ranks:* $r_0 = r_1 = \dots = r_{n-2} = 0$ (no $(k+1)$-tuple can saturate an $n$-form for $k \le n-2$) and $r_{n-1} = 1$ (since $\iota_{v_{n-1}}\dots\iota_{v_1}\eta_n \neq 0$).
- *Cartan characters:* $s_1 = \dots = s_{n-2} = 0$, $s_{n-1} = 1$, $s_n = n - 1$.
- *Cartan's test:* $\sum_{k=1}^n k s_k = (n-1)\cdot 1 + n(n-1) = n^2 - 1 = \dim_{\mathbb{C}}\mathcal{F}(\beta_*)$.

*Hence $\mathcal{I} = \langle \eta_n \rangle$ is **involutive** for all $n \ge 2$, and local $\eta_n$-null $n$-folds depend on **$(n-1)$ arbitrary holomorphic functions of $n$ variables** (corresponding to the single first-order PDE $\det(DF) = \zeta_n$ on $F: U \subset \mathbb{C}^n \to \mathbb{C}^n$). Verified for $n = 2, 3, 4$ in `work/r7_eta_null_subvarieties.py`.* $\square$

### Corollary 5.2 (Ganz/Manin Effective Cancellation Bound Status) `[PROVED / NO-GO / OPEN]`
Relating the $\eta_n$-null EDS ($\Omega_-|_{Z_0} = \zeta_n \Omega_+|_{Z_0}$) to the effective cancellation complexity $M_{\min}(A, c w) = \min\{M \in \mathbb{N} : c w + M\omega^n \in \mathrm{Eff}^n(A, \mathbb{Z})\}$:
1. **Non-split discriminant ($\delta(A) \notin N_{K/\mathbb{Q}}(K^\times)$):** Strict inequality $M_{\min}(A, c w) > \frac{2^{n-1}}{n!}|c|$ holds **unconditionally** for all $n \ge 1$ (`[PROVED]` in Round 6).
2. **Generic split discriminant ($\delta(A) \in N_{K/\mathbb{Q}}(K^\times)$, $n \ge 2$):** Upgrading $M_{\min}(A_{\mathrm{gen}}, c w) \ge \frac{2^{n-1}}{n!}|c|$ to strict inequality $M_{\min}(A_{\mathrm{gen}}, c w) > \frac{2^{n-1}}{n!}|c|$ is equivalent to the non-existence of an irreducible $\eta_n$-null subvariety $Z_0 \subset A_{\mathrm{gen}}$ in class $M_0(\omega^n + \frac{n!}{2^{n-1}} w_1)$.
   - **`[NO-GO]` on local/Chern/Hodge/deformation obstructions:** Theorems 1.1–5.1 prove that **none** of local EDS integrability, Chern-number inequalities (BMY, Severi, signature), Hodge–Riemann bilinear relations ($Q^{(p,q)}$), or Voisin's all-order deformation obstruction can exclude such $Z_0$.
   - **`[OPEN]` status:** Strict interiority $M_{\min}(A_{\mathrm{gen}}, c w) > \frac{2^{n-1}}{n!}|c|$ on generic split Weil $2n$-folds ($n \ge 2$) remains **`[OPEN]`**. Any future proof of strictness on generic split $A_{2n}$ must use **global algebraic-geometric** obstructions beyond local EDS, Chern numbers, and Voisin deformations (e.g., global Gauss-map / Brill–Noether / vanishing-theorem obstructions on smooth surfaces of general type with $K^2 = 2c_2$ in abelian fourfolds, or higher-rank $\mathrm{WP}^{n,n}$ witnesses beyond $\beta_*$).
