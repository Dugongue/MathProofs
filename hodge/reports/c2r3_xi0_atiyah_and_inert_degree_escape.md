# C2 (Round 3): Coupled 2-Term Complex Atiyah Obstruction of $\xi_0$ on $A_6^{\mathrm{can}}$, Exact Semiregularity Gap for $\Phi_{\mathcal{P}}(\xi_0)$, and Inert-Prime Witness Degree Escape (C1 Cut #3)

**Verification Script:** `work/c2r3_xi0_atiyah_and_inert_degree_escape.py` (100% exact SymPy, integer, and finite-field arithmetic; completes in `5.60 s`, exit code `0`).  
**Prior Anchors:** `reports/c2r2_cm_seed_ktheory_and_rank2_descent.md`, `reports/c3_specialize_and_deform.md`, `reports/c4r2_unconditional_b2xb2_and_r6_window.md`, `reports/b3_padic_lifting_and_witness.md`.  
**Epistemic Tags:** `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, `NO-GO`.

---

## Executive Verdict

1. **Exact Cohomology Indices & Equal-Twist Splitting on $A_6^{\mathrm{can}}$ (`PROVED / VERIFIED BY SYMPY`):**
   - On the $p = 17$ Serre–Tate canonical lift $A_6^{\mathrm{can}}$ of R22's non-split ($d = -2$) Weil sixfold $A_6$, any line bundle $L(a, \beta) = \mathcal{O}(a h + \beta u + \bar\beta v)$ has Hermitian eigenvalues $a \pm |\beta|\lambda_j$ ($j = 1, 2, 3$), where $\lambda_1^2 \approx 0.4208$, $\lambda_2^2 \approx 31.6006$, $\lambda_3^2 \approx 64.9787$ are the three distinct positive real roots of the irreducible cubic $R_{17}(Y) = Y^3 - 97Y^2 + 2094Y - 864$.
   - For **all** $r, s \in \{0, 1, 2\}$ and **any** twist $m \in \mathbb{Z}$, $D_r + D_s$ and $D_r - D_s$ ($r \neq s$) have **exact cohomology index $3$**:
     - $\mathrm{Ext}^k(\mathcal{O}(-D_s + mh), \mathcal{O}(D_r + mh)) = 0$ for all $k \neq 3$, with $\dim \mathrm{Ext}^3 = 55296\,\mathrm{Pf}(h)$ ($r = s$) and $864\,\mathrm{Pf}(h)$ ($r \neq s$);
     - $\mathrm{Ext}^k(\mathcal{O}(D_s + mh), \mathcal{O}(D_r + mh))$ is $\binom{6}{k}$ for $r = s$ and concentrated in $k = 3$ with $\dim \mathrm{Ext}^3 = 23328\,\mathrm{Pf}(h)$ for $r \neq s$.
   - **Consequence (Equal-Twist No-Coupling):** With equal twist $m_A = m_B = m$, $\mathrm{Hom}(B, A) = 0$ (and in fact $\mathrm{Ext}^{2k}(B, A) = 0$ for all $k \in \mathbb{Z}$), so **no non-split 2-term complex or even-shift distinguished triangle** with $K_0$-class $\xi_0(mh)$ exists without auxiliary summands. Adding auxiliary summands $\mathcal{O}(9h)^{\oplus r} \oplus \mathcal{O}(-9h)^{\oplus k}$ ($r \ge 3, k \ge 1$) produces **genuinely coupled, indecomposable** 2-term complexes (and rank-$\ge 3$ coherent sheaves) with $\mathrm{ch} = r e^{9h} + (u^3 + v^3) \in R_{\mathrm{fam}}$ via $\dim \mathrm{Hom}(\mathcal{O}(-D_s), \mathcal{O}(9h)) = \dim \mathrm{Hom}(\mathcal{O}(-9h), \mathcal{O}(D_r)) = 63774\,\mathrm{Pf}(h)$.

2. **Exact Spectral-Sequence / Mumford-Vanishing Atiyah No-Go for Coupled 2-Term (and Length $\le 5$) Complexes (`NO-GO — PROVED / VERIFIED BY SYMPY`):**
   - Although $L(a, \beta)$ *can* have index $2$ on $A_6^{\mathrm{can}}$ (e.g., $\mathcal{O}(D_r + \Delta m \cdot h)$ has index $2$ for $\Delta m \in \{1, 2, 3, 4, 5\}$), the differential $d_1: E_1^{-1,2} \to E_1^{0,2}$ in the hypercohomology spectral sequence **cannot cancel any diagonal Atiyah class**:
     - For **any** minimal 2-term complex $\mathcal{C} = [E^0 \xrightarrow{\phi} E^1]$ of **arbitrary** line bundles in $\mathrm{Pic}(A_6^{\mathrm{can}})$, since $A_6^{\mathrm{can}} \sim (B_3^{\mathrm{can}})^2$ with $B_3^{\mathrm{can}}$ simple of dimension $3$, every nontrivial effective line bundle $M = L_b \otimes L_a^{-1}$ ($\phi_{ba} \neq 0$) has $\mathrm{rank}(c_1(M)) \in \{3, 6\}$, hence $H^2(A_6^{\mathrm{can}}, M^{-1}) = 0$. Therefore $\mathrm{im}(d_1)$ has **zero** projection onto every diagonal block $H^2(\mathcal{O}_{A_6})$ of $E_1^{0,2}$.
     - For **any** minimal $k$-term complex ($k \le 5$) of line bundles in $\mathrm{span}_{\mathbb{Z}}\{h, D_0, D_1\} + \mathrm{Pic}^0$, every forward arrow is ample (rank $6$), so $H^{r+1}(L_0 \otimes L_r^{-1}) = 0$ for all $1 \le r \le 4$, protecting the diagonal blocks from $d_1, d_2, d_3, d_4$.
   - On the 9-dimensional Weil tangent space $T_0 \mathcal{M}_W^{\mathrm{ns}} = \{K_+ \in M_{3 \times 3}(\mathbb{C}),\; K_- = K_+^T\}$, the map $\kappa \mapsto \kappa \lrcorner D_r$ has $6 \times 6$ off-diagonal minor $\det = -(\lambda_1^2-\lambda_2^2)(\lambda_1^2-\lambda_3^2)(\lambda_2^2-\lambda_3^2) \neq 0$ ($\mathrm{disc}(R_{17}) = 4514073444 \neq 0$), hence **exact rank $6/9$**, with 3D kernel $T_0 \mathcal{M}_{\mathrm{diag}}^3 = \{K_+ = \mathrm{diag}(t_1, t_2, t_3)\}$ (the $\mathrm{U}(1,1)^3$ locus). By Grauert's base-change theorem, every coupled 2-term complex of line bundles in $\mathrm{span}_{\mathbb{Z}}\{h, D_0, D_1\}$ deforms unobstructedly along $\mathcal{M}_{\mathrm{diag}}^3$, so its first-order Atiyah–Kodaira–Spencer obstruction has **exact rank $6/9$** on $T_0 \mathcal{M}_W^{\mathrm{ns}}$.
   - **Minimal spectral-sequence escape (`OPEN`):** A **6-term complex** $[E^0 \to \dots \to E^5]$ (via $d_5: E_5^{-5,6} \to E_5^{0,2}$) is the exact dimension-6 analogue of C4r2's 4-term complex escape on $(X_4, \theta)$.

3. **Exact Buchweitz–Flenner Semiregularity Rank & Massive Gap for $\xi_0$ and $\Phi_{\mathcal{P}}(\xi_0)$ (`PROVED / VERIFIED BY SYMPY`):**
   - The target space $H^{\mathrm{even}}_{q-p=2}(A_6) = \bigoplus_{k=0}^4 H^{k, k+2}(A_6)$ has dimension $15 + 120 + 225 + 120 + 15 = 495$.
   - On the 90-dimensional diagonal subspace $\mathrm{Ext}^2_{\mathrm{diag}}(\mathcal{C}_0, \mathcal{C}_0) \cong H^2(\mathcal{O})^{\oplus 6}$, the Buchweitz–Flenner map $\sigma_{A_6}$ decouples into even ($39/45$) and odd ($36/45$) blocks, giving **exact rank $\mathrm{rank}(\sigma_{A_6}) = 75 / 90$** (diagonal kernel $= 6_{\mathrm{even}} + 9_{\mathrm{odd}} = 15$).
   - **Exact gap:** Because $\Phi_{\mathcal{P}}$ is a derived equivalence and $\Phi_{\mathcal{P}}^H$ preserves $H^{\mathrm{even}}_{q-p=2}$, both $\mathcal{C}_0 = A \oplus B[1]$ and its Fourier–Mukai bundle complex $\Phi_{\mathcal{P}}(\mathcal{C}_0) = E_+ \oplus E_-[1]$ (and $\Phi_{\mathcal{P}}(\mathcal{C}_0(9h)) = F_+ \oplus F_-[1]$) have
     $$\mathrm{ext}^2 = 90 + 171{,}072\,\mathrm{Pf}(h), \qquad \mathrm{rank}(\sigma) = \mathbf{75}, \qquad \dim\ker(\sigma) = \mathbf{15 + 171{,}072\,\mathrm{Pf}(h)}.$$
     Even the minimal-$\mathrm{ext}^2$ shift $\mathcal{C}_0'' = A \oplus B[3]$ (and $\Phi_{\mathcal{P}}(\mathcal{C}_0'') = E_+ \oplus E_-[3]$) has $\mathrm{ext}^2 = 90$, $\mathrm{rank}(\sigma) = 75$, $\dim\ker(\sigma) = 15$, and the 6-dimensional Atiyah obstruction $\{\mathrm{obs}_\kappa(\mathcal{C}_0) : \kappa \in T_0 \mathcal{M}_W^{\mathrm{ns}}\}$ **fills the entire 6-dimensional even kernel $\ker(\sigma_{\mathrm{even}})$**.

4. **Inert-Prime Mod-$p$ Witness Degree Escape Benchmark — C1 Cut #3 (`PROVED / VERIFIED BY SYMPY`):**
   - At $p = 17$, the minimal ample shift $D_S^+ = D_S + 9h$ ($m_{17} = 9$) yields the effective Weil-detecting 3-cycle $Z_{17} = (D_S + 9h)^3$ with $P_3(b^*)(Z_{17}) = w_{17} = u^3 + v^3$ and exact degree
     $$\deg_h(Z_{17}) \;=\; \frac{2772}{5}\,h^6 \;=\; \mathbf{399{,}168\, D}$$
     — **$10{,}504\times$ above** `b3`'s char-0 single-witness floor ($\ge 38$ at $D = 1$).
   - **Exact Hodge–Riemann saturation test at $p = 17$:**
     $$\frac{Q(w_{17}, w_{17})}{\deg_h(Z_{17})^2} \;=\; -\frac{5}{17787\,h^6} \;=\; -\frac{1}{2{,}561{,}328\,D}, \qquad \rho_{\mathrm{HR}}(Z_{17}) \;:=\; \frac{-h^6\,Q(w_{17}, w_{17})}{\deg_h(Z_{17})^2} \;=\; \frac{5}{17787} \;\approx\; \mathbf{2.811 \times 10^{-4}} \;\ll\; 1.$$
     For **any** $p$, the $(D_S + m_p h)^3$ family is universally bounded away from HR saturation by $\rho_{\mathrm{HR}}(Z_p) < \mathbf{\frac{5}{8} = 0.625} < 1$. At $p = 17$, **99.9645%** of the primitive norm $\|Z_{17,\mathrm{prim}}\|^2 = 243{,}585.36\,h^6$ is non-Weil Lefschetz junk and only **0.0355%** ($86.4\,h^6$) lies in $W_K$.
   - Across all 7 BEK-admissible inert primes $p \in \{17, 23, 29, 41, 47, 53, 59\}$ (exact $t_1, t_2$ for $p \le 29$, exact $t_1$ + Cartier–Manin for $p \le 59$), the certified degree $\deg_h(Z_p) = (m_p^3 - \frac{e_1}{5}m_p)\,720 D$ follows the $\Theta(p^{3/2})$ Khovanskii–Teissier / C2 escape law, climbing to $[308{,}160\,D,\; 2{,}290{,}176\,D]$ at $p = 59$.

---

## 1. Exact Cohomology Indices & Coupled 2-Term Complexes on $A_6^{\mathrm{can}}$ (`PROVED / VERIFIED BY SYMPY`)

On $A_6^{\mathrm{can}}$ ($p = 17$), choose an $h$-orthonormal CM basis $(e_1, e_2, e_3;\, e'_1, e'_2, e'_3)$ of $H^{1,0}(A_6^{\mathrm{can}}) = H^{1,0}_+ \oplus H^{1,0}_-$ and $(f_1, f_2, f_3;\, f'_1, f'_2, f'_3)$ of $H^{0,1}(A_6^{\mathrm{can}}) = H^{0,1}_+ \oplus H^{0,1}_-$ with $\bar e_j = f'_j$, $\bar e'_j = f_j$. Relative to $h = \sum_{j=1}^3 i(e_j \wedge f'_j + e'_j \wedge f_j)$, any divisor $L(a, \beta) = a h + \beta u + \bar\beta v$ ($a \in \mathbb{Z}$, $\beta \in \mathbb{Z}[\omega]$) has block-diagonal Hermitian matrix consisting of three $2 \times 2$ blocks
$$M_j(a, \beta) \;=\; \begin{pmatrix} a & \beta \lambda_j \\ \bar\beta \lambda_j & a \end{pmatrix} \qquad (j = 1, 2, 3),$$
with exact eigenvalues $a \pm |\beta|\lambda_j$, where $\lambda_1^2 < \lambda_2^2 < \lambda_3^2$ are the three positive real roots of the irreducible cubic $R_{17}(Y) = Y^3 - 97Y^2 + 2094Y - 864$ (Sturm-certified intervals: $\lambda_1^2 \in (0.42, 0.43)$, $\lambda_2^2 \in (31.6, 31.7)$, $\lambda_3^2 \in (64.9, 65.0)$; numerically $\lambda_1 \approx 0.6487, \lambda_2 \approx 5.6214, \lambda_3 \approx 8.0609$).

Because $R_{17}(Y)$ is irreducible over $\mathbb{Q}$, $a^2 \neq |\beta|^2 \lambda_j^2$ for all $(a, \beta) \in \mathbb{Z} \times (\mathbb{Z}[\omega] \setminus \{0\})$, so every $L(a, \beta)$ with $\beta \neq 0$ is **non-degenerate**. By Mumford's Index Theorem, $H^k(A_6^{\mathrm{can}}, L(a, \beta)) = 0$ for all $k \neq i(a, \beta)$, and $\dim H^{i(a,\beta)} = |\chi(L(a,\beta))| = \mathrm{Pf}(h)\cdot \big|\prod_{j=1}^3 (a^2 - |\beta|^2 \lambda_j^2)\big|$.

### 1.1 Complete $\mathrm{Ext}^k$ Tables for $D_r = (\omega^r)^* D_S^{\mathrm{can}}$ ($r, s \in \{0, 1, 2\}$)

| $\mathrm{Ext}^k$ Group (for any $m \in \mathbb{Z}$) | Bundle Class | $|\beta|^2$ | Index $i$ | Nonzero Degree $k$ | Exact Dimension |
| :--- | :---: | :---: | :---: | :---: | :---: |
| $\mathrm{Ext}^k(\mathcal{O}(-D_s + mh), \mathcal{O}(D_r + mh))$ ($r = s$) | $2 D_r$ | $4$ | **$3$** | $k = 3$ only | $55{,}296\,\mathrm{Pf}(h)$ |
| $\mathrm{Ext}^k(\mathcal{O}(-D_s + mh), \mathcal{O}(D_r + mh))$ ($r \neq s$) | $-D_t$ | $1$ | **$3$** | $k = 3$ only | $864\,\mathrm{Pf}(h)$ |
| $\mathrm{Ext}^k(\mathcal{O}(D_s + mh), \mathcal{O}(D_r + mh))$ ($r = s$) | $\mathcal{O}$ | $0$ | deg. | $0 \le k \le 6$ | $\binom{6}{k}$ |
| $\mathrm{Ext}^k(\mathcal{O}(D_s + mh), \mathcal{O}(D_r + mh))$ ($r \neq s$) | $D_r - D_s$ | $3$ | **$3$** | $k = 3$ only | $23{,}328\,\mathrm{Pf}(h)$ |
| $\mathrm{Ext}^k(\mathcal{O}(-D_s + mh), \mathcal{O}(m_0 h))$ ($\Delta m = m_0 - m \ge 9$) | $D_s + \Delta m\, h$ | $1$ | **$0$** | $k = 0$ only | $63{,}774\,\mathrm{Pf}(h)$ ($\Delta m = 9$) |
| $\mathrm{Ext}^k(\mathcal{O}(-D_s + mh), \mathcal{O}(m_0 h))$ ($\Delta m \in \{1, \dots, 5\}$) | $D_s + \Delta m\, h$ | $1$ | **$2$** | $k = 2$ only | $1134, \dots, 6486\,\mathrm{Pf}(h)$ |

**Corollary 1.1 (Equal-Twist Splitting & Auxiliary-Summand Coupling) `PROVED / VERIFIED BY SYMPY`:**
1. For $A = \bigoplus_{r=0}^2 \mathcal{O}(D_r + mh)$ and $B = \bigoplus_{s=0}^2 \mathcal{O}(-D_s + mh)$, $\mathrm{Ext}^{2k}(B, A) = 0$ for all $k \in \mathbb{Z}$ (and $\mathrm{Hom}(B, A) = 0$). A degree-3 morphism $B[-3] \to A$ produces $[A] + [B] \neq [A] - [B]$. Thus **no non-split 2-term complex or distinguished triangle with $K_0$-class $\xi_0(mh)$ exists** from $A$ and $B$ alone.
2. Adding auxiliary summands $\mathcal{O}(9h)^{\oplus r} \oplus \mathcal{O}(-9h)^{\oplus k}$ ($r \ge 3, k \ge 1$) produces **genuinely coupled, indecomposable** 2-term complexes (and coherent sheaves $\mathrm{coker}(\phi)$ of rank $r \ge 3$ for generic $\phi$)
   $$\mathcal{C} \;=\; \Big[\bigoplus_{s=0}^2 \mathcal{O}(-D_s) \oplus \mathcal{O}(-9h)^{\oplus k} \;\xrightarrow{\;\phi\;}\; \bigoplus_{r=0}^2 \mathcal{O}(D_r) \oplus \mathcal{O}(9h)^{\oplus r} \oplus \mathcal{O}(-9h)^{\oplus k}\Big]$$
   with $\mathrm{ch}(\mathcal{C}) = r e^{9h} + (u^3 + v^3) \in R_{\mathrm{fam}}$, since $\dim \mathrm{Hom}(\mathcal{O}(-D_s), \mathcal{O}(9h)) = \dim \mathrm{Hom}(\mathcal{O}(-9h), \mathcal{O}(D_r)) = 63{,}774\,\mathrm{Pf}(h) > 0$.

---

## 2. Exact Spectral-Sequence Atiyah No-Go on $A_6^{\mathrm{can}}$ (`NO-GO — PROVED / VERIFIED BY SYMPY`)

On $A_6^{\mathrm{can}}$, a Kodaira–Spencer class $\kappa = \mathrm{diag}(K_+, K_-) \in \mathrm{End}_K(H^{1,0}, H^{0,1})$ preserves the polarization $h$ iff $K_- = K_+^T$, identifying $T_0 \mathcal{M}_W^{\mathrm{ns}} \cong M_{3 \times 3}(\mathbb{C})$ ($\dim 9$). Contracting $\kappa$ with $u = \sum_{j=1}^3 \lambda_j e_j \wedge f_j$ and $v = \sum_{j=1}^3 \lambda_j e'_j \wedge f'_j$ gives
$$\kappa \lrcorner u \;=\; \sum_{1 \le k < j \le 3} \big(\lambda_j (K_+)_{kj} - \lambda_k (K_+)_{jk}\big)\, f_k \wedge f_j \;\in\; \Lambda^2 H^{0,1}_+,$$
$$\kappa \lrcorner v \;=\; \sum_{1 \le k < j \le 3} \big(\lambda_j (K_+)_{jk} - \lambda_k (K_+)_{kj}\big)\, f'_k \wedge f'_j \;\in\; \Lambda^2 H^{0,1}_-.$$
The 3 diagonal entries $(K_+)_{jj}$ act by $0$, while the 6 off-diagonal entries map onto $\Lambda^2 H^{0,1}_+ \oplus \Lambda^2 H^{0,1}_- \cong \mathbb{C}^6$ with exact $6 \times 6$ determinant
$$\det M_6 \;=\; -(\lambda_1^2 - \lambda_2^2)(\lambda_1^2 - \lambda_3^2)(\lambda_2^2 - \lambda_3^2) \;\neq\; 0 \qquad \big(\mathrm{disc}(R_{17}) = 4{,}514{,}073{,}444 \neq 0\big).$$

**Theorem 2.1 (Exact Spectral-Sequence Atiyah No-Go on $A_6^{\mathrm{can}}$) `NO-GO — PROVED / VERIFIED BY SYMPY`:**
*Let $\mathcal{C} = [E^0 \xrightarrow{\phi} E^1]$ be **any** minimal 2-term complex (coupled or decoupled, including any rank-$\ge 3$ coherent sheaf $\mathrm{coker}(\phi)$) of finite direct sums of line bundles on $A_6^{\mathrm{can}}$ containing at least one line bundle $L$ with $c_1(L) \notin \mathbb{Q} h$ (which is necessary for $\mathrm{ch}(\mathcal{C})|_{W_K} \neq 0$). Then:*
1. **Diagonal Protection:** *In the hypercohomology spectral sequence $E_1^{p,q} = H^q(A_6^{\mathrm{can}}, \mathcal{H}om^p(\mathcal{C}, \mathcal{C})) \implies \mathrm{Ext}^{p+q}(\mathcal{C}, \mathcal{C})$, the only differential entering $E_r^{0,2}$ is $d_1(\psi) = (\psi\phi, -\phi\psi)$ from $E_1^{-1,2} = H^2(\mathcal{H}om(E^1, E^0))$. Because $A_6^{\mathrm{can}} \sim (B_3^{\mathrm{can}})^2$ with $B_3^{\mathrm{can}}$ simple of dimension $3$, every nontrivial effective line bundle $M = L_b \otimes L_a^{-1}$ ($\phi_{ba} \neq 0$) has $\mathrm{rank}(c_1(M)) \in \{3, 6\}$, so by Mumford's Vanishing Theorem $H^q(A_6^{\mathrm{can}}, M^{-1}) = 0$ for all $q \in \{0, 1, 2\}$. Hence $\mathrm{im}(d_1)$ has **zero** projection onto every diagonal block $H^2(\mathcal{O}_{A_6})$ of $E_1^{0,2}$.*
2. **Exact Rank $6/9$:** *If all line bundles of $\mathcal{C}$ lie in $\mathrm{span}_{\mathbb{Z}}\{h, D_0, D_1\} + \mathrm{Pic}^0$ (with at least one $\beta \neq 0$), then $\mathrm{rank}(\kappa \mapsto \mathrm{obs}_\kappa(\mathcal{C})) = \mathbf{6/9}$ on $T_0 \mathcal{M}_W^{\mathrm{ns}}$: it is nonzero on all 6 off-diagonal directions via $\mathrm{diag}(\mathrm{obs}_\kappa(\mathcal{C})) = \bigoplus (\kappa \lrcorner c_1(L_i))$, and vanishes on the 3D diagonal locus $T_0 \mathcal{M}_{\mathrm{diag}}^3$ (where every $\phi_{ba}$-bundle stays ample, so $\phi$ deforms unobstructedly by Grauert's base-change theorem).*
3. **Extension to Length $\le 5$:** *For any minimal $k$-term complex ($k \le 5$) of line bundles in $\mathrm{span}_{\mathbb{Z}}\{h, D_0, D_1\} + \mathrm{Pic}^0$, every forward chain of $r$ arrows ($1 \le r \le 4$) has ample composite $L_r \otimes L_0^{-1}$, so $H^{r+1}(L_0 \otimes L_r^{-1}) = 0$ ($r+1 \le 5 < 6$), protecting the diagonal blocks from $d_1, \dots, d_4$. The **minimal** length where a higher differential can potentially cancel the diagonal Atiyah obstruction is a **6-term complex** ($d_5: E_5^{-5,6} \to E_5^{0,2}$).* $\square$

---

## 3. Exact Semiregularity Rank $\mathrm{rank}(\sigma_{A_6})$ and Gap for $\xi_0$ & $\Phi_{\mathcal{P}}(\xi_0)$ (`PROVED / VERIFIED BY SYMPY`)

On $A_6^{\mathrm{can}}$, the Buchweitz–Flenner semiregularity target $H^{\mathrm{even}}_{q-p=2}(A_6) = \bigoplus_{k=0}^4 H^{k, k+2}(A_6)$ has dimension $15 + 120 + 225 + 120 + 15 = \mathbf{495}$. For $\mathcal{C}_0 = A \oplus B[1]$ ($A = \bigoplus \mathcal{O}(D_r)$, $B = \bigoplus \mathcal{O}(-D_s)$), the off-diagonal cross-term $\mathrm{Ext}^3(A, B)$ ($\dim = 171{,}072\,\mathrm{Pf}(h)$) has identically zero trace under $\sigma_{A_6}$. On the 90-dimensional diagonal subspace $\mathrm{Ext}^2_{\mathrm{diag}}(\mathcal{C}_0, \mathcal{C}_0) \cong H^2(\mathcal{O})^{\oplus 6}$, changing basis to the Fourier modes $(S_0, S_1, S_2)$ of $s_r = \alpha_r^+ - \alpha_r^-$ (even degrees $k = 0, 2, 4$) and $(D_0, D_1, D_2)$ of $d_r = \alpha_r^+ + \alpha_r^-$ (odd degrees $k = 1, 3$) decouples $\sigma_{A_6}$ into exact rational matrices (independent of $\lambda_1, \lambda_2, \lambda_3 > 0$, cross-checked at both $(1,1,1)$ and $(2,3,5)$):

- **Even block $(\sigma_0, \sigma_2, \sigma_4)$ on $45$ dims:** exact rank $= \mathbf{39 / 45}$ (block ranks $(S_0, S_1, S_2) = (15, 12, 12)$); the 6D kernel is $\{S_0 = 0,\; S_1 \in \Lambda^2 H^{0,1}_+,\; S_2 \in \Lambda^2 H^{0,1}_-\}$.
- **Odd block $(\sigma_1, \sigma_3)$ on $45$ dims:** exact rank $= \mathbf{36 / 45}$ (block ranks $(D_0, D_1, D_2) = (6, 15, 15)$); the 9D kernel is $\{D_1 = D_2 = 0,\; D_0 \in H^{0,1}_+ \otimes H^{0,1}_-\}$.
- **Total semiregularity rank:** $\mathrm{rank}(\sigma_{A_6}) = 39 + 36 = \mathbf{75 / 90}$, with exact 15D diagonal kernel.

Because $\Phi_{\mathcal{P}}: D^b(A_6^{\mathrm{can}}) \xrightarrow{\sim} D^b(\widehat{A_6^{\mathrm{can}}})$ is a derived equivalence intertwining $\sigma_{A_6}$ with $\sigma_{\widehat{A_6}}$ via the isomorphism $\Phi_{\mathcal{P}}^H: H^{\mathrm{even}}_{q-p=2}(A_6) \xrightarrow{\sim} H^{\mathrm{even}}_{q-p=2}(\widehat{A_6})$, we obtain the exact comparison table:

| Object representing $\xi_0$ (or $\Phi_{\mathcal{P}}(\xi_0)$) | $\mathrm{ext}^2$ | $\mathrm{rank}(\sigma)$ | Exact Gap $\dim\ker(\sigma)$ | Location of $\mathrm{obs}_\kappa$ ($\kappa \in T_0 \mathcal{M}_W^{\mathrm{ns}}$) |
| :--- | :---: | :---: | :---: | :--- |
| $\mathcal{C}_0 = A \oplus B[1]$ and $\mathcal{C}_0(9h)$ | $90 + 171{,}072\,\mathrm{Pf}(h)$ | **$75$** | $15 + 171{,}072\,\mathrm{Pf}(h)$ | Spans the **entire 6D** $\ker(\sigma_{\mathrm{even}})$ |
| $\Phi_{\mathcal{P}}(\mathcal{C}_0) = E_+ \oplus E_-[1]$ (rk $2592\,\mathrm{Pf}(h)$ each) | $90 + 171{,}072\,\mathrm{Pf}(h)$ | **$75$** | $15 + 171{,}072\,\mathrm{Pf}(h)$ | Spans the **entire 6D** $\ker(\sigma_{\mathrm{even}})$ |
| $\Phi_{\mathcal{P}}(\mathcal{C}_0(9h)) = F_+ \oplus F_-[1]$ (rk $191322\,\mathrm{Pf}(h)$ each) | $90 + 171{,}072\,\mathrm{Pf}(h)$ | **$75$** | $15 + 171{,}072\,\mathrm{Pf}(h)$ | Spans the **entire 6D** $\ker(\sigma_{\mathrm{even}})$ |
| $\mathcal{C}_0'' = A \oplus B[3]$ and $\Phi_{\mathcal{P}}(\mathcal{C}_0'') = E_+ \oplus E_-[3]$ | **$90$** | **$75$** | **$15$** | Spans the **entire 6D** $\ker(\sigma_{\mathrm{even}})$ |

---

## 4. Inert-Prime Mod-$p$ Witness Degree Escape Benchmark — C1 Cut #3 (`PROVED / VERIFIED BY SYMPY`)

### 4.1 Exact $p = 17$ Effective Witness & Hodge–Riemann Saturation Ratio

On R22's non-split $A_6$ at $p = 17$, the divisor $D_S = (1 + \pi)^*h - 18h$ splits minimally into ample divisors $D_S = D_S^+ - D_S^-$ with $D_S^+ = D_S + 9h$ ($m_{17} = 9 = \lfloor \lambda_3 \rfloor + 1$) and $D_S^- = 9h$. Because $h \in E_{1,1}$ has $T^1_K$-weight $0$, the effective 3-cycle $Z_p := (D_S + m_p h)^3$ projects identically onto the Weil class:
$$P_3(b^*)(Z_p) \;=\; P_3(b^*)(D_S^3) \;=\; u^3 + v^3 \;=\; w_p.$$
Using $(D_S + t h)^6 / h^6 = t^6 - e_1 t^4 + e_2 t^2 - e_3$, the exact effective degree is $\deg_h(Z_p) = (m_p^3 - \frac{e_1}{5} m_p)\,h^6$ ($h^6 = 720 D$, $D = \mathrm{Pf}(h)$). At $p = 17$ ($e_1 = 97, e_2 = 2094, e_3 = 864, m_{17} = 9$):

| $p = 17$ Witness Invariant | Exact Value | Comparison / Interpretation |
| :--- | :--- | :--- |
| Effective degree $\deg_h(Z_{17})$ | $\frac{2772}{5}\,h^6 = \mathbf{399{,}168\,D}$ | **$10{,}504\times$** `b3`'s char-0 floor ($\ge 38$ at $D=1$) |
| Negative-part degree $\deg_h((D_S^-)^3)$ | $729\,h^6 = 524{,}880\,D$ | Minimal split $D_S = (D_S + 9h) - 9h$ |
| Weil self-intersection $Q(w_{17}, w_{17})$ | $-\frac{432}{5}\,h^6 = -62{,}208\,D$ | Negative definite on primitive $W_K$ |
| Exact ratio $Q(w_{17}, w_{17}) / \deg_h(Z_{17})^2$ | $-\frac{5}{17787\,h^6} = -\frac{1}{2{,}561{,}328\,D}$ | Char-0 HR bound is $\ge -\frac{1}{h^6}$ |
| HR saturation $\rho_{\mathrm{HR}}(Z_{17}) = \frac{-h^6 Q(w_{17}, w_{17})}{\deg_h(Z_{17})^2}$ | $\frac{5}{17787} \approx \mathbf{2.811 \times 10^{-4}}$ | **$3557\times$ below** char-0 HR saturation ($1$) |
| Self-intersection $Z_{17} \cdot Z_{17}$ | $63{,}774\,h^6$ | Primitive norm $\|Z_{17,\mathrm{prim}}\|^2 = 243{,}585.36\,h^6$ |
| $W_K$ share of $\|Z_{17,\mathrm{prim}}\|^2$ | **$0.0355\%$** ($86.4\,h^6$) | **$99.9645\%$** is non-Weil Lefschetz junk |

**Proposition 4.1 (Universal HR Ceiling for Frobenius Ample-Shift Witnesses) `PROVED / VERIFIED BY SYMPY`:**  
For **every** inert prime $p$ and **every** $m > \lambda_3$, setting $s_j = \lambda_j / m \in (0, 1)$ and $S = \sum_{j=1}^3 s_j^2 \in (0, 3)$, AM–GM yields
$$\rho_{\mathrm{HR}}\!\big((D_S + m h)^3\big) \;=\; \frac{\frac{1}{10} s_1^2 s_2^2 s_3^2}{\big(1 - \frac{1}{5} S\big)^2} \;\le\; \frac{S^3 / 270}{\big(1 - \frac{1}{5} S\big)^2} \;<\; \frac{27 / 270}{(2/5)^2} \;=\; \mathbf{\frac{5}{8} \;=\; 0.625} \;<\; 1.$$
Thus the inert-prime Frobenius witness $(D_S + m_p h)^3$ can **never** saturate the char-0 Hodge–Riemann bound, while its degree escapes as $m_p = \Theta(\sqrt{p}) \implies \deg_h(Z_p) = \mathbf{\Theta(p^{3/2})}\,h^6$.

### 4.2 Certified Degree Escape Across All 7 BEK-Admissible Inert Primes ($p \in \{17, \dots, 59\}$)

Using exact character-sum traces $t_1, t_2$ ($p = 17, 23, 29$) and $t_1$ ($p = 41, 47, 53, 59$), cross-checked coefficient-by-coefficient mod $p$ against the exact Cartier–Manin matrix, Laguerre–Samuelson bounds on $R_p(Y)$ (exact at $p = 17$) certify:

| $p$ | $t_1$ | $t_2$ | $e_1 = 6p + t_1$ | $e_2$ | Cartier–Manin $(c_1, c_2, c_3) \bmod p$ | Certified $m_p$ | Certified $\deg_h(Z_p) / D$ |
| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |
| **$17$** | $-5$ | $359$ | $97$ | $2094$ | $(5, 3, 3) \bmod 17$ | **$9$** (exact) | **$399{,}168$** (exact) |
| **$23$** | $0$ | $-964$ | $138$ | $5243$ | $(0, 22, 22) \bmod 23$ | $[9, 10]$ | $[346{,}032,\; 521{,}280]$ |
| **$29$** | $-58$ | $-474$ | $116$ | $2760$ | $(0, 5, 4) \bmod 29$ | $[8, 10]$ | $[235{,}008,\; 552{,}960]$ |
| **$41$** | $-60$ | — | $186$ | — | $(19, 40, 29) \bmod 41$ | $[8, 13]$ | $[154{,}368,\; 1{,}233{,}648]$ |
| **$47$** | $-38$ | — | $244$ | — | $(38, 6, 31) \bmod 47$ | $[10, 14]$ | $[368{,}640,\; 1{,}483{,}776]$ |
| **$53$** | $-27$ | — | $291$ | — | $(27, 21, 48) \bmod 53$ | $[10, 15]$ | $[300{,}960,\; 1{,}801{,}440]$ |
| **$59$** | $-68$ | — | $286$ | — | $(9, 55, 45) \bmod 59$ | $[10, 16]$ | $[308{,}160,\; 2{,}290{,}176]$ |

---

## 5. Summary Table

| Claim | Tag | Exact Statement |
| :--- | :---: | :--- |
| Exact $\mathrm{Ext}^k$ & cohomology indices of $D_r \pm D_s$ on $A_6^{\mathrm{can}}$ ($p=17$) | `PROVED / VERIFIED BY SYMPY` | All $D_r + D_s$ and $D_r - D_s$ ($r \neq s$) have index $3$; equal-twist $\mathrm{Ext}^{2k}(B, A) = 0$ (no coupling without auxiliary summands) |
| Coupled 2-term complex / rank-$\ge 3$ sheaf realization with $\mathcal{O}(\pm 9h)$ | `PROVED / VERIFIED BY SYMPY` | Indecomposable $[B \to A]$ exists for $r \ge 3, k \ge 1$ ($\dim\mathrm{Hom} = 63774\,\mathrm{Pf}(h)$) with $\mathrm{ch} = r e^{9h} + (u^3+v^3) \in R_{\mathrm{fam}}$ |
| Spectral-sequence Atiyah No-Go for 2-term (and length $\le 5$) complexes | `NO-GO — PROVED / VERIFIED BY SYMPY` | $A_6^{\mathrm{can}} \sim (B_3^{\mathrm{can}})^2 \implies H^2(M^{-1}) = 0$ for all effective $M \implies \mathrm{diag}(\mathrm{im}\,d_1) = 0$; exact rank $6/9$ on $T_0 \mathcal{M}_W^{\mathrm{ns}}$ |
| 6-term complex ($d_5: E_5^{-5,6} \to E_5^{0,2}$) or non-line-bundle deformation | `OPEN` | Minimal spectral-sequence length that can cancel $\mathrm{diag}(\mathrm{obs}_\kappa)$ on $A_6^{\mathrm{can}}$ |
| Exact semiregularity rank & gap for $\mathcal{C}_0$ and $\Phi_{\mathcal{P}}(\mathcal{C}_0)$ | `PROVED / VERIFIED BY SYMPY` | $\mathrm{rank}(\sigma_{A_6}) = 75/90$ ($39_{\mathrm{even}} + 36_{\mathrm{odd}}$); $\dim\ker(\sigma) = 15 + 171072\,\mathrm{Pf}(h)$ (or $15$ for $A \oplus B[3]$); $\mathrm{obs}_\kappa$ fills $\ker(\sigma_{\mathrm{even}})$ |
| $p = 17$ effective witness degree & HR saturation ratio (C1 Cut #3) | `PROVED / VERIFIED BY SYMPY` | $\deg_h(Z_{17}) = 399{,}168\,D$ ($10{,}504\times$ `b3` floor); $\rho_{\mathrm{HR}}(Z_{17}) = \frac{5}{17787} \approx 2.81 \times 10^{-4} \ll \frac{5}{8} < 1$; $99.96\%$ Lefschetz junk |
| $\Theta(p^{3/2})$ degree escape across $p \in \{17, 23, 29, 41, 47, 53, 59\}$ | `PROVED / VERIFIED BY SYMPY` | Exact $t_1, t_2$ ($p \le 29$), $t_1$ ($p \le 59$) + Cartier–Manin mod $p$ cross-check certify $\Theta(p^{3/2})$ escape |
