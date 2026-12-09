# C2 (Round 2): Explicit Canonical-Lift CM Seed at $p = 17$, Minimal Family-Hodge $K$-Theory Witness on $A_6^{\mathrm{can}}$, and Rank-2 Charge Descent on the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Family

**Verification Script:** `work/c2r2_cm_seed_ktheory_and_rank2_descent.py` (100% exact finite-field, integer, and SymPy arithmetic; runs in ~17.2 s, exits `0`).  
**Prior Anchors:** `reports/c2_audit_ganz3_and_charge_descent.md`, `reports/b3_padic_lifting_and_witness.md`, `reports/c1_audit_z2_and_hodge_delta.md`, `reports/r22_a4_gpc_kz_revmath_and_explicit_g32_mtc.md`, `reports/r14_a1_leverA_4d_b2xb2_covers_and_epw_theta.md`.  
**Epistemic Tags:** `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, `NO-GO`.

---

## Executive Verdict

1. **Exact $p = 17$ Frobenius Polynomial & Weil Discriminant Confirmation on R22's Non-Split $A_6$ (`PROVED / VERIFIED BY SYMPY`):**
   - At the smallest good ordinary inert BEK-admissible prime $p = 17$ ($17 \equiv 2 \pmod 3$, $17 > \dim A_6 + 6 = 12$), exact point counting over $\mathbb{F}_{17^2}, \mathbb{F}_{17^4}, \mathbb{F}_{17^6}$ (independently cross-checked coefficient-by-coefficient mod $17$ against the exact Cartier–Manin matrix) yields
     $$f_{+, 289}(T) \;=\; T^6 + 5 T^5 - 167 T^4 + 394 T^3 - 48263 T^2 + 417605 T + 24137569,$$
     with ordinary $17$-adic slopes $(0^3, 2^3)$ ($c_3 = 394 \equiv 3 \not\equiv 0 \pmod{17}$) and exact Sturm Weil-circle certification ($3/3$ real roots of $Q(X) = X^3 + 5X^2 - 1034X - 2496$ in $(-34, 34)$).
   - **Weil Discriminant Theorem verified with exact sign:**
     $$\frac{D_S^6}{h^6} \;=\; -\frac{f_+(-17)}{17^3} \;=\; \mathbf{-864} \;=\; -2 \cdot 3 \cdot 12^2 \;=\; -2 \cdot \mathrm{Nm}_{K/\mathbb{Q}}(12\sqrt{-3}) \;\equiv\; \mathbf{-2} \pmod{\mathrm{Nm}(\mathbb{Q}(\omega)^\times)},$$
     matching R22's exact non-split discriminant $\det(H_{\mathrm{par}}) = -9/2 \equiv -2 \pmod{\mathrm{Nm}(K^\times)}$. *(Sign clarification: since $\mathrm{Nm}(K^\times) \subset \mathbb{Q}_{>0}$ and $f_+(-p)/p^n > 0$ always, the universal sign-exact law for all $n$ is $D_S^{2n}/h^{2n} = (-1)^n f_+(-p)/p^n \equiv \det(H_{\mathrm{par}}) \pmod{\mathrm{Nm}(K^\times)}$; thus $-D_S^6/h^6 = +864 \equiv +2 = (-1)^3(-2)$ while $D_S^6/h^6 = -864 \equiv -2$.)*

2. **Explicit Degree-12 CM Field $L$, Paired CM Type $\Phi_{\mathrm{can}}$, and Explicit Weil Cycle $w = P_3(b^*)((D_S^{\mathrm{can}})^3)$ (`PROVED / VERIFIED BY SYMPY`):**
   - $f_{+,289}(T)$ is irreducible over **both** $\mathbb{Q}$ and $K = \mathbb{Q}(\omega)$, giving the explicit degree-12 CM field $L = F_B \cdot K = \mathbb{Q}(\pi, \omega)$ ($F_B^+ = \mathbb{Q}[X]/(X^3 + 5X^2 - 1034X - 2496)$ with $\mathrm{Gal}(F_B^+/\mathbb{Q}) = S_3$, and $L^+ = F_B^+(\sqrt{3(1156 - X^2)})$).
   - On the Serre–Tate canonical lift $A_6^{\mathrm{can}}$ (a CM point in the same non-split PEL component $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), d=-2)$), $\Phi_{\mathrm{can}} = \{(\sigma, \tau) : v_{17}(\iota_p(\sigma(\pi))) = 0\}$ is **paired** with signature $(3,3)$.
   - Applying C1's $n = 3$ universal determinant projector $P_3(b^*)$ ($b = 2 + \sqrt{-3}$, denominator $2^{11}\cdot 3^7\cdot 7^{15}\cdot 31$ coprime to $17$) to $(D_S^{\mathrm{can}})^3$ yields $w = u^3 + v^3 \in W_K(A_6^{\mathrm{can}})_{\mathbb{Q}}$ with exact self-intersection $Q(w, w) = -\frac{432}{5} h^6 < 0$. Because $(D_S^{\mathrm{can}})^3$ has **zero** $E_{3,3}$-component, $P_3(b^*)((D_S^{\mathrm{can}})^3)$ collapses identically to the 3-term Eisenstein average
     $$w \;=\; P_3(b^*)\!\big((D_S^{\mathrm{can}})^3\big) \;=\; \frac{1}{3}\sum_{r=0}^2 \big((\omega^r)^* D_S^{\mathrm{can}}\big)^3 \;=\; u^3 + v^3.$$

3. **Sharp Minimal Family-Hodge $K$-Theory Witness on $A_6^{\mathrm{can}}$ (`PROVED / VERIFIED BY SYMPY`):**
   - On the $\mathbb{Z}$-span of $\{h, D_S^{\mathrm{can}}, \omega^* D_S^{\mathrm{can}}\}$ in $\mathrm{Pic}(A_6^{\mathrm{can}})$, we **prove** that ANY integral combination $\xi = \sum_j m_j [\mathcal{L}_j] \in K_0(A_6^{\mathrm{can}})$ with $\mathrm{ch}(\xi) \in R_{\mathrm{fam}} = \mathbb{Q}[h] \oplus W_K(A_6^{\mathrm{can}})$ and nonzero $W_K$-component MUST satisfy $M_+ \ge 3$ and $M_- \ge 3$, hence **$\sum_j |m_j| \ge 6$** (in particular, purely positive sums of line bundles are `NO-GO`).
   - This bound is **sharp** and achieved by the exact **6-line-bundle, rank-0** virtual bundle
     $$\xi_0 \;=\; \sum_{r=0}^2 \Big(\big[\mathcal{O}((\omega^r)^* D_S^{\mathrm{can}})\big] - \big[\mathcal{O}(-(\omega^r)^* D_S^{\mathrm{can}})\big]\Big) \;\in\; K_0(A_6^{\mathrm{can}}),$$
     whose Chern character is **purely $W_K$**: $\mathrm{ch}(\xi_0) = u^3 + v^3 \in W_K(A_6^{\mathrm{can}})$ (all degrees $H^0, H^2, H^4, H^8, H^{10}, H^{12}$ vanish identically!). Adding $r[\mathcal{O}_A]$ achieves minimal positive virtual rank $r = 1$ (7 line bundles) and the Low-Rank Bundle Barrier minimum $r = 3$ (9 line bundles, $c_1=c_2=0, c_3 = 2(u^3+v^3)$).
   - **Twist invariance & Fourier–Mukai vector bundles:** By Lefschetz primitivity ($h \wedge W_K = 0$), $\mathrm{ch}(\xi_0 \otimes \mathcal{O}(m h)) = u^3 + v^3$ for **all** $m \in \mathbb{Z}$. Under the Fourier–Mukai transform $\Phi_{\mathcal{P}}$, $\Phi_{\mathcal{P}}(\xi_0) = \bigoplus_{r=0}^2 E_r^\vee \ominus \bigoplus_{r=0}^2 E_r$ is a difference of two **semihomogeneous vector bundles in degree 0** of rank **$2592\,\mathrm{Pf}(h)$** each (since $D_r$ has index $3$ and $|\chi(\mathcal{O}(D_r))| = 864\,\mathrm{Pf}(h)$); twisting by the minimal ample multiple $m = 9$ ($\max \lambda_j^2 \approx 64.98 \in (8^2, 9^2)$) gives two $\mathrm{IT}_0$ semihomogeneous bundles of rank **$191322\,\mathrm{Pf}(h)$** each.

4. **Rank-2 Charge Descent on the 4D Non-Split $\mathbb{B}^2 \times \mathbb{B}^2$ Family (`PROVED / VERIFIED BY SYMPY`):**
   - **Critical correction / structural theorem:** On $A_6^m$ alone — and even on $(A_6 \times E_K)^m$ for the Weil field $K = \mathbb{Q}(i)$ — the quotient $G_{\mathrm{GU}}/\mathrm{MT} \cong \mathbb{G}_m$ has **RANK 1** (only diagonal charges $(c, c)$ are Hodge). True **RANK 2** ($G_{\mathrm{GU}}/\mathrm{MT} \cong \mathbb{G}_m^2$, $\Lambda_{\mathrm{ch}} = \mathbb{Z}\chi_1 \oplus \mathbb{Z}\chi_2 \cong \mathbb{Z}^2$) appears **precisely** on $(A_6 \times E_{K'})^m$, where $K' = \mathbb{Q}(\sqrt{-3}) \subset E = \mathbb{Q}(\zeta_{12})$ is the **companion/reflex** imaginary quadratic subfield (so $Z(\mathrm{MT}(A_6)) = \mathrm{Res}_{K'/\mathbb{Q}}\mathbb{G}_m$, correcting `r14_a1`'s notation $\mathrm{Res}_{K/\mathbb{Q}}\mathbb{G}_m$).
   - **Automatic $V_4$-symmetry & Single-Charge Descent:** $\mathrm{Gal}(E/\mathbb{Q}) \cong V_4$ acts on $\Lambda_{\mathrm{ch}} \cong \mathbb{Z}^2$ by $\tau(a,b) = (b,a)$ and $\sigma_K(a,b) = (-a,-b)$. Consequently, ANY single algebraic charge $(a, 1-a)$ (e.g. $(1,0), (2,-1), (3,-2)$) immediately forces $W_K(A_6) = (1,1)$ to be algebraic via $(a,1-a) + (1-a,a) = (1,1)$!
   - **Exact 2D Lattice Descent Theorem** (verified by Hermite Normal Form on all $1225$ pairs in $[-3, 3]^2$): For two charges $(a_1, b_1), (a_2, b_2)$ with $V_4$-closure $\Lambda$, setting $S = \gcd(a_1+b_1, a_2+b_2)$ and $D = \gcd(a_1-b_1, a_2-b_2)$:
     - **$M_4^{\mathrm{CM}} = (1,0) \in \Lambda \iff \Lambda = \mathbb{Z}^2 \iff S = 1 \text{ and } D = 1$**;
     - **$W_K(A_6) = (1,1) \in \Lambda \iff S = 1$, or ($S = 2$ and either $D = 0$ or $(\frac{a_1+b_1}{2}, \frac{a_2+b_2}{2}) \not\equiv (\frac{a_1-b_1}{D}, \frac{a_2-b_2}{D}) \pmod 2$)**.

---

## 1. Exact $p = 17$ Frobenius Polynomial, Ordinarity & Weil Discriminant on $A_6$ (`PROVED / VERIFIED BY SYMPY`)

Consider R22's explicit $\mathbb{Q}$-rational non-split ($d = -2$) Weil sixfold $A_6 \subset \mathrm{Jac}(C)$, where
$$C : \; y^6 \;=\; g(x) \;:=\; x^3 (x - 1) (x^2 + 1)^5 (x^3 + x + 1)^2 (x - 2)^4$$
($g(C) = 12$, bad primes $\{2, 3, 5, 11, 31\}$, signature $(3,3)$ for $K = \mathbb{Q}(\omega)$, $\det(H_{\mathrm{par}}) = -9/2 \equiv -2 \pmod{\mathrm{Nm}(K^\times)}$). The smallest good ordinary inert prime satisfying the Bloch–Esnault–Kerz threshold $p > \dim A_6 + 6 = 12$ is **$p = 17$** ($17 \equiv 2 \pmod 3$).

Because $p = 17$ is inert in $K$, the $17$-Frobenius $F_{17}$ swaps $V_+$ and $V_-$, so $\pi := F_{17}^2 = \mathrm{Frob}_{289}$ acts $K$-linearly with the **same** $+289$-palindromic characteristic polynomial $f_{+,289}(T) \in \mathbb{Z}[T]$ on both $V_+$ and $V_-$. Evaluating the character sums
$$t_k \;=\; -1 - \sum_{\substack{x \in \mathbb{F}_{17^{2k}} \\ g(x) \neq 0}} \mathrm{Re}\,\chi_6\!\big(g(x)^{(17^{2k}-1)/6}\big) \qquad (k = 1, 2, 3)$$
exactly (using the exact $\langle \mathrm{Frob}_{17}, -1 \rangle$-orbit decomposition of $\mathbb{F}_{17^6} = \mathbb{F}_{17^3}[\sqrt{3}]$ into $825$ orbits of $b$) yields:

| Invariant at $p = 17$ ($q = 289$) | Exact Value | Independent Verification |
| :--- | :--- | :--- |
| Traces $(t_1, t_2, t_3)$ of $\mathrm{Frob}_{289}^k \mid V_+$ | $(-5,\; 359,\; -3812)$ | Integrality of Newton coefficients $c_2, c_3$ |
| Frobenius polynomial $f_{+,289}(T)$ | $T^6 + 5T^5 - 167T^4 + 394T^3 - 48263T^2 + 417605T + 24137569$ | $+289$-palindromic, irreducible over $\mathbb{Q}$ and $K$ |
| Mod-$17$ unit factor $f_{+,289}(T)/T^3 \bmod 17$ | $T^3 + 5T^2 + 3T + 3 \equiv (T-7)(T+6)^2 \pmod{17}$ | **Exact match** with Cartier–Manin $\det(T - BA) \bmod 17$ |
| Ordinarity / $17$-adic Newton slopes | Ordinary: $v_{17}(c_3) = v_{17}(394) = 0 \implies (0^3, 2^3)$ | Matches B3 Cartier–Manin $p$-rank $6/6$ |
| Weil-circle polynomial $Q(X)$ ($X = T + 289/T$) | $X^3 + 5X^2 - 1034X - 2496$ | Exact Sturm count: **$3/3$** real roots in $(-34, 34)$ |
| Rosati eigenvalue-square cubic $R(Y) = Q(Y-34)$ | $Y^3 - 97Y^2 + 2094Y - 864$ | Irreducible $\implies$ 3 distinct $\lambda_j^2 \approx 0.42, 31.60, 64.98$ |
| $D_S^6 / h^6 = -f_+(-17)/17^3$ | $\mathbf{-864} = -2^5 \cdot 3^3 = -2 \cdot \mathrm{Nm}_{K/\mathbb{Q}}(12\sqrt{-3})$ | $\equiv \mathbf{-2} \pmod{\mathrm{Nm}(K^\times)}$, matching R22's $d = -2$ |

**Sign Clarification for the Weil Discriminant Theorem (`PROVED`):**  
Because $\mathrm{Pf}(\omega_{D_S}) = \mathrm{Nm}_{K/\mathbb{Q}}(\mathrm{Pf}(u)) > 0$ while $\mathrm{Pf}(\omega_h) = \det(H_{\mathrm{par}})$ has sign $(-1)^n$ on a signature-$(n,n)$ Hermitian space, and $f_+(-p)/p^n = \prod_{j=1}^n \lambda_j^2 > 0$ is always positive, the sign-exact discriminant law for all $n \ge 1$ is
$$\frac{D_S^{2n}}{h^{2n}} \;=\; (-1)^n \frac{f_+(-p)}{p^n} \;\equiv\; \det(H_{\mathrm{par}}) \pmod{\mathrm{Nm}(K^\times)}.$$
For $A_6$ ($n=3$, $\det(H_{\mathrm{par}}) = -9/2 \equiv -2$), this gives $D_S^6/h^6 = -864 \equiv -2 \pmod{\mathrm{Nm}(K^\times)}$ (and $-D_S^6/h^6 = +864 \equiv +2 = (-1)^3(-2) \pmod{\mathrm{Nm}(K^\times)}$).

---

## 2. Explicit Degree-12 CM Field $L$, Paired CM Type $\Phi_{\mathrm{can}}$, and $w = P_3(b^*)((D_S^{\mathrm{can}})^3)$ (`PROVED / VERIFIED BY SYMPY`)

### 2.1 Explicit CM Field $L$ and Paired CM Type $\Phi_{\mathrm{can}}$
Since $f_{+,289}(T)$ is irreducible over both $\mathbb{Q}$ and $K = \mathbb{Q}(\omega)$ (`VERIFIED BY SYMPY`), $A_{6, \mathbb{F}_{289}} \sim B_3^2$ for a simple ordinary abelian threefold $B_3$ with CM field $F_B := \mathbb{Q}(\pi) \cong \mathbb{Q}[T]/(f_{+,289}(T))$ (degree $6$). Its maximal totally real subfield is $F_B^+ = \mathbb{Q}(x) \cong \mathbb{Q}[X]/(X^3 + 5X^2 - 1034X - 2496)$ ($\mathrm{disc}(Q) = 2^2 \cdot 3^2 \cdot 17 \cdot 61 \cdot 120917 \notin (\mathbb{Q}^\times)^2$, so $\mathrm{Gal}(F_B^+/\mathbb{Q}) = S_3$), with $\pi = \frac{1}{2}(x + \sqrt{x^2 - 1156})$.

The Serre–Tate canonical lift $A_6^{\mathrm{can}}$ (a CM point in the **same** non-split PEL component $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), d=-2)$) has CM by the explicit **degree-12 CM field**
$$L \;:=\; F_B \cdot K \;=\; \mathbb{Q}(\pi, \omega), \qquad L^+ \;=\; F_B^+\!\left(\sqrt{3(1156 - x^2)}\right) \;\; (\text{degree } 6, \text{ totally real}).$$
Fixing an embedding $\iota_{17}: \overline{\mathbb{Q}} \hookrightarrow \overline{\mathbb{Q}}_{17}$, the six roots of $f_{+,289}$ partition by $17$-adic valuation into three unit roots $\alpha_1, \alpha_2, \alpha_3$ ($v_{17}(\alpha_j) = 0$) and their Weil partners $\bar\alpha_j = 289/\alpha_j$ ($v_{17}(\bar\alpha_j) = 2$). Indexing $\mathrm{Hom}(L, \mathbb{C}) = \mathrm{Hom}(F_B, \mathbb{C}) \times \mathrm{Hom}(K, \mathbb{C})$ by $(\sigma, \tau)$ ($\tau \in \{\iota, \bar\iota\}$), the canonical-lift CM type is
$$\Phi_{\mathrm{can}} \;=\; \big\{(\sigma_j, \iota),\; (\sigma_j, \bar\iota) : j = 1, 2, 3\big\}, \qquad \text{where } \sigma_j(\pi) = \alpha_j \;\; (v_{17}(\alpha_j) = 0).$$
- **Signature $(3,3)$:** $\Phi_{\mathrm{can}}$ has $3$ embeddings over $\iota$ and $3$ over $\bar\iota$.
- **Paired property:** The involution $c' = c_{F_B} \otimes \mathrm{id}_K \in \mathrm{Aut}(L)$ fixes $K$ and swaps $\sigma_j \leftrightarrow \bar\sigma_j$, partitioning $V_+ = \bigoplus_{j=1}^3 (\mathbb{C} e_{\sigma_j, \iota} \oplus \mathbb{C} e_{\bar\sigma_j, \iota})$ into three $(1,1)$-planes $\eta_j = e_{\sigma_j,\iota} \wedge e_{\bar\sigma_j,\iota} \in \mathrm{NS}(A_6^{\mathrm{can}}) \otimes \mathbb{C}$. The canonical lift $D_S^{\mathrm{can}}$ of $D_S = (1+\pi)^*h - 18h$ has class $[D_S^{\mathrm{can}}] = u + v$ with $u = \sum_{j=1}^3 \lambda_j \eta_j \in \bigwedge^2 V_+$ and $\lambda_j^2 = 34 + x_j$ (the three distinct roots of $R(Y) = Y^3 - 97Y^2 + 2094Y - 864$).

### 2.2 Explicit Weil Cycle via C1's $P_3(b^*)$ and Its 3-Term Collapse
For $b = 2 + \sqrt{-3} \in \mathcal{O}_K$, C1's universal $n = 3$ determinant projector $P_3(t) = \sum_{k=0}^6 c_k t^k \in \mathbb{Q}[t]$ has exact denominator $2^{11}\cdot 3^7\cdot 7^{15}\cdot 31 = 659{,}190{,}635{,}908{,}312{,}209{,}408$ (coprime to $p = 17$, so it spreads out integrally at $17$) and satisfies $P_3(b^*)((D_S^{\mathrm{can}})^3) = \sum_{k=0}^6 c_k ((b^k)^* D_S^{\mathrm{can}})^3 = u^3 + v^3$.

**Remarkable simplification on $(D_S^{\mathrm{can}})^3$ (`PROVED / VERIFIED BY SYMPY`):**  
Although $\omega^*$ fails to separate $E_{6,0} \oplus E_{0,6}$ from $E_{3,3}$ on all of $H^6(A_6)$, the divisor $D_S^{\mathrm{can}} = u + v \in E_{2,0} \oplus E_{0,2}$ has **no** $(1,1)$-component in $V_+ \otimes V_-$, so $(D_S^{\mathrm{can}})^3 \in E_{6,0} \oplus E_{4,2} \oplus E_{2,4} \oplus E_{0,6}$ has **zero** $E_{3,3}$-component. On $E_{4,2}$ and $E_{2,4}$, $\omega^*$ acts by $\omega^2$ and $\omega$, respectively. Therefore:
$$w \;=\; P_3(b^*)\!\big((D_S^{\mathrm{can}})^3\big) \;=\; \frac{1}{3}\Big((D_S^{\mathrm{can}})^3 + (\omega^* D_S^{\mathrm{can}})^3 + ((\omega^2)^* D_S^{\mathrm{can}})^3\Big) \;=\; u^3 + v^3 \;\in\; W_K(A_6^{\mathrm{can}})_{\mathbb{Q}},$$
with exact Hodge–Riemann self-intersection
$$Q(w, w) \;=\; \frac{2}{\binom{6}{3}} (D_S^{\mathrm{can}})^6 \;=\; \frac{1}{10}(-864)\,h^6 \;=\; -\frac{432}{5}\,h^6 \;<\; 0.$$

---

## 3. Minimal Family-Hodge $K$-Theory Witness Search on $A_6^{\mathrm{can}}$ (`PROVED / VERIFIED BY SYMPY`)

Let $D_r := (\omega^r)^* D_S^{\mathrm{can}} = \omega^{2r} u + \omega^r v$ ($r = 0, 1, 2$; note $D_0 + D_1 + D_2 = 0$). Any line bundle in the sublattice $\mathrm{span}_{\mathbb{Z}}\{h, D_0, D_1\} \subset \mathrm{Pic}(A_6^{\mathrm{can}})$ has class $L(a, \beta) = a h + \beta u + \bar\beta v$ ($a \in \mathbb{Z}$, $\beta \in \mathbb{Z}[\omega]$). Because the three Rosati eigenvalue squares $\lambda_1^2, \lambda_2^2, \lambda_3^2$ are distinct (roots of the irreducible cubic $R(Y)$), the Vandermonde determinant $\det(M_{H^8}) = \pm(\lambda_1^2-\lambda_2^2)(\lambda_1^2-\lambda_3^2)(\lambda_2^2-\lambda_3^2) \neq 0$ (`VERIFIED BY SYMPY`) proves that the $T^1_K$-weight-$0$ classes $\{h^2, uv\}$ in $H^4$, $\{h^3, h uv\}$ in $H^6$, $\{h^4, h^2 uv, u^2 v^2\}$ in $H^8$, and $\{h^5, h^3 uv, h u^2 v^2\}$ in $H^{10}$ are all **linearly independent**; meanwhile $u^4 = v^4 = 0$ and Lefschetz primitivity gives $h \wedge u^3 = h \wedge v^3 = 0$.

### Theorem 3.1 (Sharp Minimal Line-Bundle Complexity for Family-Hodge $K$-Theory Witnesses) `[PROVED / VERIFIED BY SYMPY]`
Let $\xi = \sum_j m_j [\mathcal{O}(a_j h + \beta_j u + \bar\beta_j v)] \in K_0(A_6^{\mathrm{can}})$ ($m_j \in \mathbb{Z}$, $a_j \in \mathbb{Z}$, $\beta_j \in \mathbb{Z}[\omega]$ — in fact $\beta_j \in \mathbb{C}$ arbitrarily) satisfy $\mathrm{ch}(\xi) \in R_{\mathrm{fam}} = \mathbb{Q}[h] \oplus W_K(A_6^{\mathrm{can}})$ with nonzero $W_K$-component ($\sum m_j \beta_j^3 \neq 0$). Let $M_+ = \sum_{m_j > 0, \beta_j \neq 0} m_j$ and $M_- = \sum_{m_j < 0, \beta_j \neq 0} |m_j|$. Then:
1. **Lower bound:** $M_+ \ge 3$ and $M_- \ge 3$, so the total line-bundle complexity satisfies **$\sum_j |m_j| \ge 6$** (and purely positive sums $m_j \ge 0$ are `NO-GO`).
2. **Exact sharpness (rank $0$, complexity $6$):** The bound is achieved by
   $$\xi_0 \;=\; \sum_{r=0}^2 \Big(\big[\mathcal{O}(D_r)\big] - \big[\mathcal{O}(-D_r)\big]\Big) \;\in\; K_0(A_6^{\mathrm{can}}),$$
   which is a 2-term complex of rank-3 split bundles ($\mathrm{rk}(\xi_0) = 0$, $\sum |m_j| = 6$) with **pure-$W_K$ Chern character**
   $$\mathrm{ch}(\xi_0) \;=\; u^3 + v^3 \;=\; P_3\!\big((D_S^{\mathrm{can}})^3\big) \;\in\; W_K(A_6^{\mathrm{can}}) \;\subset\; R_{\mathrm{fam}}$$
   (all components in $H^0, H^2, H^4, H^8, H^{10}, H^{12}$ vanish identically).
3. **Twist invariance:** For **every** $m \in \mathbb{Z}$, $\mathrm{ch}(\xi_0 \otimes \mathcal{O}(m h)) = e^{mh}(u^3 + v^3) = u^3 + v^3$ identically (since $h \wedge W_K = 0$).

*Proof of (1):* Let $P, N \subset \mathbb{C}^\times$ be the multisets of $\beta_j \neq 0$ with $m_j > 0$ and $m_j < 0$, of sizes $M_+, M_-$. Vanishing of the non-family-Hodge components $v, v^2, uv, uv^2, u^2v, u^2v^2, u^3v, u^3v^2$ in $H^2, \dots, H^{10}$ forces $\sum_{z \in P} z^a \bar z^b = \sum_{w \in N} w^a \bar w^b$ for all $0 \le a \le 3$ and $b \in \{1, 2\}$. Suppose for contradiction that $M_+ + M_- \le 5$; by symmetry assume $M_+ \le M_-$, so $M_+ \le 2$.
- $M_+ = 0$ contradicts $\sum_P |z|^2 = \sum_N |w|^2 > 0$.
- $M_+ = 1$ (for any $M_-$): $|\beta_1|^2 = \sum_N |w|^2$ and $|\beta_1|^4 = \sum_N |w|^4$ imply $2\sum_{i<j}|w_i|^2|w_j|^2 = 0$, forcing $M_- = 1$ and $\beta_1 = \gamma_1$, contradicting $\sum_P z^3 \neq \sum_N w^3$.
- $M_+ = 2$ (hence $M_- \le 3$): let $q(z) = \prod_{\gamma \in N}(z - \gamma)$ ($\deg q = M_- \le 3$, vanishing on $N$). By the moment identities for $0 \le a \le 3, b \in \{1,2\}$, we get $\sum_{z \in P} q(z)\bar z = 0$ and $\sum_{z \in P} q(z)\bar z^2 = 0$. If $\beta_1 \neq \beta_2$, the $2\times 2$ Vandermonde matrix $(\bar\beta_i^b)$ has determinant $\bar\beta_1\bar\beta_2(\bar\beta_2 - \bar\beta_1) \neq 0$, forcing $q(\beta_1) = q(\beta_2) = 0$; if $\beta_1 = \beta_2$, then $2q(\beta_1)\bar\beta_1 = 0 \implies q(\beta_1) = 0$. Thus at least one element cancels from $P$ and $N$, reducing to $M_+ \le 1$, contradiction. $\square$

### 3.2 Positive-Rank Witnesses & Fourier–Mukai Semihomogeneous Bundles
| Witness $\xi \in K_0$ | Virtual Rank | Complexity / Bundle Rank | Exact $\mathrm{ch}(\xi) \in R_{\mathrm{fam}}$ | Notes |
| :--- | :---: | :---: | :---: | :--- |
| $\xi_0 = \sum_{r=0}^2 ([\mathcal{O}(D_r)] - [\mathcal{O}(-D_r)])$ | $0$ | $6$ line bundles ($3 - 3$) | $u^3 + v^3$ | Exact minimum complexity (Thm 3.1) |
| $\xi_1 = [\mathcal{O}_A] + \xi_0$ | $1$ | $7$ line bundles ($4 - 3$) | $1 + (u^3 + v^3)$ | Minimal positive virtual rank |
| $\xi_3 = 3[\mathcal{O}_A] + \xi_0$ | $3$ | $9$ line bundles ($6 - 3$) | $3 + (u^3 + v^3)$ | Minimal genuine-bundle rank (Low-Rank Barrier: $c_1=c_2=0, c_3=2(u^3+v^3)$) |
| $\Phi_{\mathcal{P}}(\xi_0) = \bigoplus E_r^\vee \ominus \bigoplus E_r$ | $0$ | $2$ bundles, rk $2592\,\mathrm{Pf}(h)$ each | $\mathrm{PD}(u^3+v^3) \in W_K(\widehat{A_6^{\mathrm{can}}})$ | $D_r$ has index $3$, $|\chi(\mathcal{O}(D_r))| = 864\,\mathrm{Pf}(h)$ |
| $\Phi_{\mathcal{P}}(\xi_0(9h)) = F_+ \ominus F_-$ | $0$ | $2$ $\mathrm{IT}_0$ bundles, rk $191322\,\mathrm{Pf}(h)$ each | $\mathrm{PD}(u^3+v^3) \in W_K(\widehat{A_6^{\mathrm{can}}})$ | $m = 9$ minimal ample twist ($\chi(\mathcal{O}(D_r+9h)) = 63774\,\mathrm{Pf}(h)$) |

*(B2 Hand-off `OPEN`: $\xi_0$ and $\Phi_{\mathcal{P}}(\xi_0)$ are explicit, minimal-complexity $K$-theory seeds on $A_6^{\mathrm{can}}$ whose Chern characters remain Hodge along the entire 9D non-split PEL family; deforming them via Buchweitz–Flenner / Atiyah-class semiregularity remains equivalent to the variational Hodge conjecture.)*

---

## 4. Rank-2 Charge Descent on the 4D Non-Split $\mathbb{B}^2 \times \mathbb{B}^2$ Family (`PROVED / VERIFIED BY SYMPY`)

Let $A_6$ be a Hodge-generic fiber of the 4D non-split $\mathbb{B}^2 \times \mathbb{B}^2$ PEL family (e.g. from the $G_{10}/G_6$ covers of `r14_a1`) with $\mathrm{End}^0(A_6) = E = F \cdot K = \mathbb{Q}(\zeta_{12})$, where $F = \mathbb{Q}(\sqrt{3})$, $K = \mathbb{Q}(i)$ (the Weil field), and **$K' = \mathbb{Q}(\sqrt{-3})$** (the companion/reflex imaginary quadratic subfield). Over $\mathbb{C}$, $H^1(A_6, \mathbb{C}) = V_{\iota_1} \oplus V_{\bar\iota_1} \oplus V_{\iota_2} \oplus V_{\bar\iota_2}$ with $E$-signatures $(2,1), (1,2), (1,2), (2,1)$ and $V_+ = V_{\iota_1} \oplus V_{\iota_2}$ of balanced $K$-signature $(3,3)$.

### 4.1 Exact Quotient Rank & Reflex-Field Correction (`PROVED / VERIFIED BY SYMPY`)
Under $\mathrm{Gal}(E/\mathbb{Q}) = \{1, \sigma_K, \tau, \tau\sigma_K\} \cong V_4$ ($\sigma_K$: complex conjugation; $\tau$: fixes $K$, negates $F$ and $K'$; $\tau\sigma_K$: fixes $K'$, negates $K$ and $F$), the determinant weights of the Hodge cocharacter $\mu_h$ on $(\mu, \det V_{\iota_1}, \det V_{\iota_2})$ have Galois orbit $\{(1,2,1), (1,1,2)\}$, which is fixed by $\tau\sigma_K \in \mathrm{Gal}(E/K')$. Consequently, **$Z(\mathrm{MT}(A_6)) = \mathrm{Res}_{K'/\mathbb{Q}}\mathbb{G}_m$** (correcting `r14_a1`'s notation $\mathrm{Res}_{K/\mathbb{Q}}\mathbb{G}_m$). Computing the exact rank of the Galois orbit of $\mu_h$ inside $Z(G_{\mathrm{GU}})$ gives:

| Ambient Variety | $\dim Z(G_{\mathrm{GU}})$ | $\dim Z(\mathrm{MT})$ | $G_{\mathrm{GU}} / \mathrm{MT}$ | Hodge Charge Lattice $\Lambda_{\mathrm{ch}}$ |
| :--- | :---: | :---: | :---: | :--- |
| $A_6^m$ alone | $3$ | $2$ | $\mathbb{G}_m$ (**rank 1**) | Only diagonal charges $(c, c)$ ($2m+1$ points for $\le m$ copies of $A_6$) |
| $(A_6 \times E_K)^m$ ($K = \mathbb{Q}(i)$) | $4$ | $3$ | $\mathbb{G}_m$ (**rank 1**) | Still only diagonal $(c, c)$! ($\tau\sigma_K$ flips $L_+ \leftrightarrow L_-$ while fixing $(2,1,1,2)$) |
| **$(A_6 \times E_{K'})^m$ ($K' = \mathbb{Q}(\sqrt{-3})$)** | **$4$** | **$2$** | **$\mathbb{G}_m^2$ (EXACT RANK 2)** | **Full $\Lambda_{\mathrm{ch}} = \mathbb{Z}\chi_1 \oplus \mathbb{Z}\chi_2 \cong \mathbb{Z}^2$** |

Explicitly, on $G_{\mathrm{GU}}(A_6 \times E_{K'})_{\mathbb{C}} = \{(\mu, g_1, g_2, \lambda_{E'})\}$ ($\lambda_{E'}$ acting on $H^{1,0}(E_{K'}) = L'_+$):
$$\chi_1 \;=\; \det(g_1)\,\mu^{-1}\,\lambda_{E'}^{-1} \quad \big(\text{target } M_4^{(1)} = \textstyle\bigwedge^3 V_{\iota_1} \otimes L'_-\big),$$
$$\chi_2 \;=\; \det(g_2)\,\mu^{-2}\,\lambda_{E'} \quad \big(\text{target } M_4^{(2)} = \textstyle\bigwedge^3 V_{\iota_2} \otimes L'_+\big), \qquad \chi_1 \chi_2 \;=\; \det(g_1)\det(g_2)\mu^{-3} \;=\; \chi_W.$$
**Galois Action (`PROVED / VERIFIED BY SYMPY`):** $\mathrm{Gal}(E/\mathbb{Q}) \cong V_4$ acts on $\Lambda_{\mathrm{ch}} \cong \mathbb{Z}^2$ by
$$\tau(a, b) \;=\; (b, a), \qquad \sigma_K(a, b) \;=\; (-a, -b), \qquad (\tau\sigma_K)(a, b) \;=\; (-b, -a).$$

### 4.2 Classification of Hodge Charges $(a, b) \in \mathbb{Z}^2$ on $A_6^m \times E_{K'}^r$ (`PROVED / VERIFIED BY SYMPY`)
Every $(a, b) \in \mathbb{Z}^2$ admits a unique 1-dimensional pure-charge Hodge eigenspace $\mathcal{L}(a, b)$ of minimal ambient product **$A_6^{\max(|a|, |b|)} \times E_{K'}^{|a - b|}$**:
- **$m = 1$ ($9$ charges in $[-1, 1]^2$, $4$ nonzero $\pm$-pairs):**
  - $(1, 1)$ on $A_6$ ($r = 0$): $W_K(A_6) \subset H^6(A_6)$;
  - $(1, 0)$ and $(0, 1)$ on $A_6 \times E_{K'}$ ($r = 1$): $M_4^{(1)}, M_4^{(2)} \subset H^4(A_6 \times E_{K'})$ (coniveau-1 targets);
  - $(1, -1)$ on $A_6 \times E_{K'}^2$ ($r = 2$): $\bigwedge^3 V_{\iota_1} \otimes \bigwedge^3 V_{\bar\iota_2} \otimes (L'_-)^{\otimes 2} \subset H^8(A_6 \times E_{K'}^2)$.
- **$m = 2$ ($25$ charges in $[-2, 2]^2$):** adds $(2, 2)$ on $A_6^2$, $(2, 1)$ on $A_6^2 \times E_{K'}$, $(2, 0)$ on $A_6^2 \times E_{K'}^2$, $(2, -1)$ on $A_6^2 \times E_{K'}^3$, $(2, -2)$ on $A_6^2 \times E_{K'}^4$, plus their $V_4$-orbits.
- **$m = 3$ ($49$ charges in $[-3, 3]^2$):** all $(a, b)$ with $|a|, |b| \le 3$ on $A_6^3 \times E_{K'}^{|a-b|}$.

### 4.3 Exact 2D Lattice Descent Theorem (`PROVED / VERIFIED BY SYMPY`)
Let $\Lambda_{\mathrm{alg}} \subseteq \mathbb{Z}^2$ be the set of charges $(a, b)$ for which $\mathcal{L}(a, b)$ is algebraic over $\overline{\mathbb{Q}}$.

**Theorem 4.1 (2D Algebraic Contraction & Lattice Descent) `[PROVED / VERIFIED BY SYMPY]`:**
1. **Closure & Reduction:** $\Lambda_{\mathrm{alg}}$ is a **$V_4$-invariant subgroup** of $\mathbb{Z}^2$: negation and $(a,b)\mapsto(b,a)$ come from $\mathrm{Gal}(E/\mathbb{Q})$ acting on $E$-coefficients, and addition comes from exterior product followed by explicit algebraic contractions via $\Delta_{E_{K'}}^*$ and $\mathrm{pr}_*(\Delta_{A_6}^*(\cdot) \cup \omega_j^3)$ (where $\omega_j \in \mathrm{NS}(A_6)_{\mathbb{Q}}$ is the $E$-idempotent polarization on $V_j$). By FFT/SFT for $\mathrm{SL}_3 \times \mathrm{SL}_3$, any nonzero algebraic class of pure charge $(a,b)$ on any $A_6^M \times E_{K'}^R$ projects algebraically onto $\mathcal{L}(a,b)$.
2. **Single-Charge Descent (New!):** A **single** algebraic charge $(a, b) \in \Lambda_{\mathrm{alg}}$ generates $\Lambda_{(a,b)} = \mathbb{Z}(a,b) + \mathbb{Z}(b,a)$ of index $|a^2 - b^2|$:
   - **$W_K(A_6) = (1, 1) \in \Lambda_{(a,b)} \iff a + b = \pm 1$** (e.g. $(1, 0), (2, -1), (3, -2)$ — via $(a, 1-a) + (1-a, a) = (1, 1)$!);
   - **$M_4^{\mathrm{CM}} = (1, 0) \in \Lambda_{(a,b)} \iff |a^2 - b^2| = 1 \iff (a, b) \in \{\pm(1,0), \pm(0,1)\}$.**
3. **Pair-of-Charges Descent:** Given two algebraic charges $(a_1, b_1), (a_2, b_2) \in \Lambda_{\mathrm{alg}}$ with $V_4$-closure $\Lambda = \langle (a_1, b_1), (b_1, a_1), (a_2, b_2), (b_2, a_2) \rangle$, set $S := \gcd(|a_1+b_1|, |a_2+b_2|)$ and $D := \gcd(|a_1-b_1|, |a_2-b_2|)$. Then:
   - **Generating $M_4^{\mathrm{CM}} = (1, 0)$ (equivalently $\Lambda = \mathbb{Z}^2$):**
     $$(1, 0) \in \Lambda \;\Longleftrightarrow\; \Lambda = \mathbb{Z}^2 \;\Longleftrightarrow\; S = 1 \;\text{ and }\; D = 1.$$
   - **Generating $W_K(A_6) = (1, 1)$:**
     $$(1, 1) \in \Lambda \;\Longleftrightarrow\; S = 1, \quad \text{OR} \quad \left(S = 2 \;\text{ and }\; \Big[D = 0 \;\text{ or }\; \Big(\frac{a_1+b_1}{2}, \frac{a_2+b_2}{2}\Big) \not\equiv \Big(\frac{a_1-b_1}{D}, \frac{a_2-b_2}{D}\Big) \pmod 2\Big]\right).$$
   *(Verified exhaustively by exact Hermite Normal Form across all $1225$ unordered pairs in $[-3, 3]^2$.)*
   In particular, pairs such as $(2, 0)$ and $(1, -1)$ ($S = 2, D = 2$, $(1,0) \not\equiv (1,1) \pmod 2$) generate **$W_K(A_6) = (1,1)$** directly via $(2,0) - (1,-1) = (1,1)$ **without** generating $M_4^{\mathrm{CM}} = (1, 0)$!

*Proof of (3):* Apply the injective map $\phi(a, b) = (a+b, a-b) = (s, d)$ onto $\{(s,d) \in \mathbb{Z}^2 : s \equiv d \pmod 2\}$, under which $\tau(s,d) = (s,-d)$, $(1,1) \mapsto (2,0)$, and $(1,0) \mapsto (1,1)$. Then $\phi(\Lambda)$ contains $(2S, 0)$ and $(0, 2D)$. For $(1,0) \leftrightarrow (1,1)$: necessity of $S=D=1$ is immediate; conversely, $S=D=1$ gives $(2,0), (0,2) \in \phi(\Lambda)$ and at least one odd $s_i$ (hence odd $d_i$), reducing $(s_i, d_i)$ mod $(2,0), (0,2)$ to $(1,1)$. For $(1,1) \leftrightarrow (2,0)$: $S \ge 3$ is impossible, $S = 1$ gives $(2,0)$ directly, and $S = 2$ requires $m_1(s_1/2) + m_2(s_2/2) = 1$ with $m_1 d_1 + m_2 d_2 \in 2D\mathbb{Z}$, which is automatic if $D = 0$ and otherwise solvable iff $(s_1/2, s_2/2) \not\equiv (d_1/D, d_2/D) \pmod 2$. $\square$

---

## 5. Summary Table

| Result | Tag | Exact Statement |
| :--- | :---: | :--- |
| Exact $p = 17$ Frobenius $f_{+,289}(T)$ on R22 $A_6$ | `PROVED / VERIFIED BY SYMPY` | $T^6 + 5T^5 - 167T^4 + 394T^3 - 48263T^2 + 417605T + 24137569$; exact Cartier–Manin mod 17 & Sturm $3/3$ Weil-circle match |
| Sign-exact Weil Discriminant Theorem at $p = 17$ | `PROVED / VERIFIED BY SYMPY` | $D_S^6/h^6 = -f_+(-17)/17^3 = -864 = -2\cdot\mathrm{Nm}(12\sqrt{-3}) \equiv -2 \pmod{\mathrm{Nm}(K^\times)}$ |
| Explicit deg-12 CM field $L$, paired $\Phi_{\mathrm{can}}$, and $P_3(b^*)((D_S^{\mathrm{can}})^3)$ | `PROVED / VERIFIED BY SYMPY` | $L = \mathbb{Q}(\pi, \omega)$, $w = P_3(b^*)((D_S^{\mathrm{can}})^3) = \frac{1}{3}\sum_{r=0}^2 ((\omega^r)^* D_S^{\mathrm{can}})^3 = u^3+v^3$, $Q(w,w) = -\frac{432}{5}h^6$ |
| Sharp minimal family-Hodge $K$-theory witness on $A_6^{\mathrm{can}}$ | `PROVED / VERIFIED BY SYMPY` | $\sum |m_j| \ge 6$ ($M_+, M_- \ge 3$); sharp at $\xi_0 = \sum_{r=0}^2([\mathcal{O}(D_r)] - [\mathcal{O}(-D_r)])$, $\mathrm{ch}(\xi_0(mh)) = u^3+v^3$; FM bundle rk $2592\,\mathrm{Pf}(h)$ (untwisted) / $191322\,\mathrm{Pf}(h)$ ($m=9$) |
| Deforming $\xi_0$ or $\Phi_{\mathcal{P}}(\xi_0)$ off $A_6^{\mathrm{can}}$ | `OPEN` | Equivalent to variational Hodge conjecture along the 9D non-split PEL family |
| Reflex-field rank-2 theorem on 4D $\mathbb{B}^2 \times \mathbb{B}^2$ | `PROVED / VERIFIED BY SYMPY` | $G_{\mathrm{GU}}/\mathrm{MT}$ has rank $1$ on $A_6^m$ and $(A_6\times E_K)^m$, **exact rank $2$** on $(A_6 \times E_{K'})^m$ ($K' = \mathbb{Q}(\sqrt{-3})$) |
| Exact 2D Lattice Descent & Single-Charge Descent | `PROVED / VERIFIED BY SYMPY` | $\Lambda_{\mathrm{alg}}$ is $V_4$-invariant; single charge $(a, 1-a) \Rightarrow W_K$; exact $(S, D)$ criteria verified by HNF on all $1225$ pairs in $[-3,3]^2$ |
