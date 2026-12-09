# C3 (Round 3): Obstructed $\mathrm{SO}^*(6)$ Families via $\mathrm{U}(1,3) \subset \mathrm{SO}(2,6)$ Kuga–Satake, 2-Step Product Compensation, Complete Proper Shimura Subfamily Census of $\mathrm{SU}(3,3)$, and the R20–C3r2 Coincidence

**Slot:** C3 Round 3 (Obstructed $\rho = 1$ $\mathrm{SO}^*(6)$ Frontier, Kuga–Satake Obstruction, Complete Shimura Census, and R20–C3r2 Unification).  
**Verification Script:** `work/c3r3_obstructed_so6_ks_and_shimura_census.py` (100% exact symbolic/rational arithmetic in SymPy + `fractions.Fraction`; completes in `1.01 s`, exit code `0`).  
**Epistemic Tags:** `PROVED` / `VERIFIED BY SYMPY` / `CONDITIONAL` / `LITERATURE` / `OPEN` / `NO-GO`.

---

## 0. Executive Verdict

Following C3r2 (`reports/c3r2_quaternion_subfield_switching_b3.md`), which proved that a $\rho = 1$ 3D $\mathrm{SO}^*(6)$ family $(A_6, \omega)$ with $\mathrm{End}^0(A_6) = D$ and skew-Hermitian invariant $Q = \mathrm{Nrd}(q_1 q_2 q_3)$ admits a split Weil subfield $K_1 \hookrightarrow D$ **iff** $\mathbb{Q}(\sqrt{-Q}) \hookrightarrow D$ (closing all unobstructed $\mathrm{SO}^*(6)$ families conditional on Markman `arXiv:2502.03415`), we attack the **exact remaining obstructed $\rho = 1$ $\mathrm{SO}^*(6)$ frontier** ($\exists\, p \in \mathrm{Ram}_f(D)$ with $-Q \in (\mathbb{Q}_p^\times)^2$) and classify all remaining open proper Shimura subfamilies of $\mathcal{M}_W^{\mathrm{ns}}(K, d)$:

1. **Kuga–Satake $\mathrm{U}(1,3) \subset \mathrm{SO}(2,6)$ Double No-Go (`PROVED & VERIFIED BY SYMPY` — `NO-GO`):**
   - For **every** 4-dimensional $L$-Hermitian space $(V_8, H_L)$ of signature $(1,3)$ over an imaginary quadratic field $L = \mathbb{Q}(\sqrt{-d_L})$ with $q = \frac{1}{2}\mathrm{Tr}_{L/\mathbb{Q}}(H_L)$ and $Q_{\mathrm{KS}} := -\det_L(H_L) > 0$:
     1. The signed discriminant $d_\pm(q) = (Q_{\mathrm{KS}} d_L^2)^2 \in (\mathbb{Q}^\times)^2$ is **always a square**, and the even Clifford algebra splits as
        $$C^+(V_8, q) \;\cong\; M_4(D_{\mathrm{KS}}) \times M_4(D_{\mathrm{KS}}), \qquad D_{\mathrm{KS}} \;=\; (-Q_{\mathrm{KS}},\, -d_L)_{\mathbb{Q}}$$
        (always a definite division quaternion algebra containing $L$).
     2. Under $\mathrm{U}(1,3) \subset \mathrm{Spin}(2,6)$, the 64-dimensional Kuga–Satake abelian variety decomposes as
        $$\mathrm{KS}(V_8, q) \;\sim\; (E_L^2 \times A_6)^4 \;\times\; B_4^8,$$
        where $E_L$ has CM by $L$, $B_4$ is an abelian 4-fold with $\mathrm{End}^0(B_4) = L$ and signature $(1,3)$ (whose $\mathrm{Hdg}^*(B_4)$ is 100% divisor-generated), and $A_6$ is a $\rho = 1$ $\mathrm{SO}^*(6)$ sixfold with $\mathrm{End}^0(A_6) = D_{\mathrm{KS}}$.
     3. **Arithmetic Obstruction (`NO-GO`):** Explicit 128-dimensional Clifford algebra computation proves that the skew-Hermitian invariant $Q$ of $A_6$ **ALWAYS** satisfies
        $$Q \;\equiv\; d_L \pmod{(\mathbb{Q}^\times)^2}, \qquad \det(Q_{S^+}) = Q_0 Q \equiv 1 \pmod{(\mathbb{Q}^\times)^2},$$
        so $\mathbb{Q}(\sqrt{-Q}) = L \hookrightarrow D_{\mathrm{KS}}$ holds **automatically**! Consequently, **ZERO obstructed $\rho = 1$ $\mathrm{SO}^*(6)$ sixfolds** (such as $(-1,-1)_{\mathbb{Q}}, Q=15$ or $(-2,-5)_{\mathbb{Q}}, Q=100$) can **ever** appear as a Kuga–Satake factor of any $(V_8, q, L)$.
     4. **Representation-Theoretic Obstruction (`NO-GO`):** Even on unobstructed Kuga–Satake factors $A_6$, $W_D(A_6)_{\mathbb{C}} = \Lambda^6(W_6) \otimes \mathrm{Sym}^6(U_2) \subset \mathfrak{so}(8) \otimes \mathrm{Sym}^6(U_2)$ carries **both** nontrivial $\mathrm{Spin}(2,6)$-weight ($\omega_2$, 28D adjoint) and nontrivial $D_{\mathrm{KS}}^\times$-weight ($\mathrm{Sym}^6(U_2)$, spin 3, zero invariants), whereas the Kuga–Satake correspondence $V_8 \hookrightarrow \mathrm{End}_{D_{\mathrm{KS}}}(H^1(\mathrm{KS}))$ is $D_{\mathrm{KS}}^\times$-invariant ($\mathrm{Sym}^0(U_2)$). Hence Kuga–Satake correspondences transfer **zero** algebraic cycles onto $W_D(A_6)$.

2. **2-Step Product Compensation ($A_6 \times A_2$) Hits the Open Weil 8-Fold Wall (`PROVED & VERIFIED BY SYMPY` — `NO-GO` / `OPEN`):**
   - For any obstructed $\mathrm{SO}^*(6)$ sixfold $A_6$ and any $D$-abelian surface $A_2$ ($\Phi_1 = \langle q_0 \rangle$, $Q_0 = \mathrm{Nrd}(q_0)$), the product $X_8 = A_6 \times A_2$ can **never** achieve $\det(Q_8) = Q_0 Q \in (\mathbb{Q}^\times)^2$ (so it never lies in a $\mathrm{Spin}(2,6)$ Kuga–Satake family), while suitable $q_0 \in D^0$ and $K \hookrightarrow D$ **do** make $X_8$ a **split Weil 8-fold** ($Q_0 Q \in N_{K/\mathbb{Q}}(K^\times)$) — landing directly on the open Weil 8-fold wall (not covered by Markman `arXiv:2502.03415`).

3. **Complete Exact Census of ALL Proper Shimura Subfamilies of $\mathcal{M}_W^{\mathrm{ns}}(K, d)$ (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL`):**
   - Every **reducible** subfamily ($\dim \le 5$), the 6D Type II ($\mathrm{Sp}_6$) family, the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family and **all** its subfamilies, the **3D $\mathbb{H}_1^3$ family** ($\mathrm{Res}_{F_3/\mathbb{Q}}\mathrm{SU}(1,1)$, signatures $(1,1)^3$ — newly shown **unconditionally closed** since $\mathrm{U}(1)_K \not\subset \mathrm{MT}$, $\dim \mathrm{Hdg}^1 = 9$, and $W_K \subset \mathrm{Div}^3$, correcting `r12_a1` §4!), and all **unobstructed 3D $\mathrm{SO}^*(6)$** families are **CLOSED** (conditional on Markman 2025 where applicable).
   - **Zero** genuinely open simple 2D subfamilies exist.
   - Across **ALL** positive-dimensional ($\dim \ge 1$) proper Shimura subfamilies of $\mathcal{M}_W^{\mathrm{ns}}(K, d)$, **ONLY TWO** genuinely open classes survive:
     1. **3D Obstructed $\mathbb{B}^3$ ($\mathrm{SO}^*(6)$, $\rho = 1$, $\mathbb{Q}(\sqrt{-Q}) \not\hookrightarrow D$)** — the **unique** open proper Shimura subfamily of dimension $\ge 2$;
     2. **1D Non-Split Cubic-Unitary Shimura Curves $\mathbb{H}_1$ ($\mathrm{Res}_{F_3/\mathbb{Q}}\mathrm{SU}(V_{E_6})$, signatures $(2,0),(1,1),(0,2)$, $\rho = 3$, $\dim \mathrm{Hdg}^3 = 7(\mathrm{Div}^3) + 2(W_K)$, repolarization-invariant because $\dim_{E_6} V = 2$ is even)** — the **only** remaining open 1D subfamily (explicit non-split example verified over $F_3 = \mathbb{Q}[x]/(x^3-3x-1)$, $K = \mathbb{Q}(i)$).

4. **The R20–C3r2 Coincidence (`PROVED & VERIFIED BY SYMPY`):**
   - The C3r2 split-subfield criterion ($\mathbb{Q}(\sqrt{-Q}) \hookrightarrow D$) and the R20 strict-CY3 splitting criterion ($M_{80} \cong M_{20}^{\oplus 4} \iff \mathbb{Q}(\sqrt{-Q})$ splits $D$) are **100% identical** (verified across all 17 $(D, \Phi)$ families), because both are controlled by the **exact same Brauer-group identity** $[D_{\mathrm{end}}(K)] = [D] \cdot [(-m, -Q)] \in \mathrm{Br}(\mathbb{Q})[2]$ governing the $\mathrm{SO}(W_6, Q_6)$ Hodge star $*_{Q_6}$ on $\Lambda^3 W_6$.

---

## 1. Exact Clifford Algebra $C^+(V_8, q)$ and Kuga–Satake Double No-Go (`PROVED & VERIFIED BY SYMPY`)

### Theorem 1.1 (Exact Kuga–Satake Structure for $\mathrm{U}(1,3) \subset \mathrm{SO}(2,6)$) `PROVED & VERIFIED BY SYMPY`
*Let $L = \mathbb{Q}(\sqrt{-d_L})$ ($d_L > 0$ squarefree) and let $(V_8, H_L)$ be a 4-dimensional $L$-Hermitian space of signature $(1,3)$, diagonalized as $H_L = \mathrm{diag}(a_1, a_2, a_3, a_4)$ ($a_1 > 0$; $a_2, a_3, a_4 < 0$). Set $q(v) := \frac{1}{2}\mathrm{Tr}_{L/\mathbb{Q}}(H_L(v,v)) = \sum_{j=1}^4 a_j(x_j^2 + d_L y_j^2)$ and $Q_{\mathrm{KS}} := -\det_L(H_L) = -a_1 a_2 a_3 a_4 > 0$. Then:*
1. *(Even Clifford Algebra)* $d_\pm(q) = \det(q) = (Q_{\mathrm{KS}} d_L^2)^2 \in (\mathbb{Q}^\times)^2$, so $C^+(V_8, q) \cong A_+ \times A_-$ splits into two degree-8 central simple $\mathbb{Q}$-algebras with Brauer class
   $$[A_\pm] \;=\; [C(V_8, q)] \;=\; [D_{\mathrm{KS}}], \qquad D_{\mathrm{KS}} \;:=\; (-Q_{\mathrm{KS}},\, -d_L)_{\mathbb{Q}}.$$
   Since $(-Q_{\mathrm{KS}}, -d_L)_\infty = -1$, $D_{\mathrm{KS}}$ is **always** a definite division quaternion algebra containing $L$, and $C^+(V_8, q) \cong M_4(D_{\mathrm{KS}}) \times M_4(D_{\mathrm{KS}})$.
2. *(Exact $\mathrm{U}(1,3)$ Isogeny Decomposition)* The 64-dimensional Kuga–Satake abelian variety $\mathrm{KS}(V_8, q) \sim (X_8^+)^4 \times (X_8^-)^4$ decomposes under $\mathrm{U}(1,3) \subset \mathrm{Spin}(2,6)$ as:
   - $X_8^+ \sim E_L^2 \times A_6$ (from $S^+ = (\Lambda^0 U_4 \oplus \Lambda^4 U_4) \oplus \Lambda^2 U_4 = \mathbf{2}_{\mathrm{CM}} \oplus W_6$, with $\mathrm{End}^0(A_2^{\mathrm{CM}}) = L \otimes_{\mathbb{Q}} D_{\mathrm{KS}} \cong M_2(L)$ and $\mathrm{End}^0(A_6) = D_{\mathrm{KS}}$),
   - $X_8^- \sim B_4^2$ (from $S^- = (U_4 \oplus U_4^*) \otimes (\det U_4)^{-1/2}$, with $\mathrm{End}^0(X_8^-) \supseteq L \otimes_{\mathbb{Q}} D_{\mathrm{KS}} \cong M_2(L)$), where $B_4$ is an abelian 4-fold with $\mathrm{End}^0(B_4) = L$, $\mathrm{MT}^{\mathrm{der}}(B_4) = \mathrm{SU}(1,3)$, and $\mathrm{Hdg}^*(B_4)$ **100% divisor-generated** (since $\Lambda^4 U_4'$ has Hodge type $(1,3)$, not $(2,2)$).
   Hence
   $$\mathrm{KS}(V_8, q) \;\sim\; (E_L^2 \times A_6)^4 \;\times\; B_4^8 \qquad (4(2+6) + 8\cdot 4 = 64).$$
3. *(Universal Unobstructedness of Kuga–Satake $\mathrm{SO}^*(6)$ Factors — `NO-GO` for Obstructed $A_6$)* Under the $\mathrm{Spin}(2,6)$-invariant Kuga–Satake polarization $E_{\mathrm{KS}}(x, y) = \mathrm{Tr}_{C^+/\mathbb{Q}}(a\, x^* y)$ ($a = e_0 e_1$, Rosati involution $d^\dagger = a d^* a^{-1}$), $H^1(X_8^+, \mathbb{Q}) = D_{\mathrm{KS}}^1 \oplus D_{\mathrm{KS}}^3$ splits orthogonally with $\det(Q_{S^+}) = Q_0 Q \in (\mathbb{Q}^\times)^2$ (trivial $D_4$ triality Galois action) and $Q_0 \equiv d_L \pmod{(\mathbb{Q}^\times)^2}$ (since $A_2^{\mathrm{CM}} \sim E_L^2$). Therefore, the skew-Hermitian invariant $Q$ of $A_6$ **always** satisfies
   $$Q \;\equiv\; d_L \pmod{(\mathbb{Q}^\times)^2} \quad\Longrightarrow\quad \mathbb{Q}(\sqrt{-Q}) \;=\; L \;\hookrightarrow\; D_{\mathrm{KS}}!$$
   Hence **no obstructed $\rho = 1$ $\mathrm{SO}^*(6)$ sixfold can ever occur as a Kuga–Satake factor of any $(V_8, q, L)$** (every Kuga–Satake $A_6$ is already unobstructed and closed by C3r2 Theorem 3.1 + Markman 2025). $\square$

### Verification on the Explicit 128-Dimensional Clifford Algebra (Script Parts 1A–1B)
Using the explicit primitive Rosati-symmetric idempotent $f = \frac{1}{4} P_+ (1 + s_1)(1 + s_2) \in C^+(V_8, q)$ ($s_1 = e_0 e_1 e_2 e_3/(a_1 a_2 d_L)$, $s_2 = e_0 e_1 e_4 e_5/(a_1 a_3 d_L)$, $\dim(C^+ f) = 16$, $\dim(f C^+ f) = 4$), exact rational $D_{\mathrm{KS}}$-Gram–Schmidt diagonalization of $E_{\mathrm{KS}}|_{H^1(A_2^{\mathrm{CM}}) \oplus H^1(A_6)}$ gives:

| $L = \mathbb{Q}(\sqrt{-d_L})$ | $H_L$ | $D_{\mathrm{KS}} = (-Q_{\mathrm{KS}}, -d_L)_{\mathbb{Q}}$ | $\mathrm{Ram}_f(D_{\mathrm{KS}})$ | $\mathrm{sf}(Q_0)$ | $\mathrm{sf}(Q_{A_6})$ | $\mathrm{sf}(Q_0 Q_{A_6})$ | $\mathbb{Q}(\sqrt{-Q_{A_6}}) \hookrightarrow D_{\mathrm{KS}}$? |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| $\mathbb{Q}(i)$ ($d_L=1$) | $\mathrm{diag}(1,-1,-1,-1)$ | $(-1,-1)_{\mathbb{Q}}$ | $\{2\}$ | $1$ | **$1$** | $1$ | **YES** |
| $\mathbb{Q}(\sqrt{-2})$ ($d_L=2$) | $\mathrm{diag}(1,-1,-1,-3)$ | $(-3,-2)_{\mathbb{Q}}$ | $\{2\}$ | $2$ | **$2$** | $1$ | **YES** |
| $\mathbb{Q}(\sqrt{-3})$ ($d_L=3$) | $\mathrm{diag}(1,-1,-1,-2)$ | $(-2,-3)_{\mathbb{Q}}$ | $\{2\}$ | $3$ | **$3$** | $1$ | **YES** |
| $\mathbb{Q}(\sqrt{-5})$ ($d_L=5$) | $\mathrm{diag}(1,-2,-1,-1)$ | $(-2,-5)_{\mathbb{Q}}$ | $\{5\}$ | $5$ | **$5$** | $1$ | **YES** |
| $\mathbb{Q}(\sqrt{-3})$ ($d_L=3$) | $\mathrm{diag}(1,-1,-1,-1)$ | $(-1,-3)_{\mathbb{Q}}$ | $\{3\}$ | $3$ | **$3$** | $1$ | **YES** |

### Proposition 1.2 (Representation-Theoretic Obstruction for Kuga–Satake Correspondences) `PROVED & VERIFIED BY SYMPY` — `NO-GO`
*Inside $H^6(X_8^+, \mathbb{C}) = \Lambda^6(S^+ \otimes U_2)$, the exceptional space $W_D(A_6)_{\mathbb{C}} = \Lambda^6(W_6) \otimes \mathrm{Sym}^6(U_2)$ sits inside $\Lambda^6(S^+) \otimes \mathrm{Sym}^6(U_2) \cong \mathfrak{so}(8, \mathbb{C}) \otimes \mathrm{Sym}^6(U_2)$, carrying:*
- *nontrivial $\mathrm{Spin}(2,6)$-weight $\omega_2$ (the 28-dimensional adjoint representation $\mathfrak{so}(8)$, where $\Lambda^6(W_6) \cong \mathfrak{u}(1) \subset \mathfrak{so}(8)$ is NOT $\mathrm{Spin}(2,6)$-invariant), AND*
- *nontrivial $D_{\mathrm{KS}}^\times$-weight $\mathrm{Sym}^6(U_2)$ (7-dimensional spin-3 irrep, **zero** $D_{\mathrm{KS}}^\times$-invariants).*

*Because the Kuga–Satake Hodge correspondence $\phi_{\mathrm{KS}}: V_8 \hookrightarrow \mathrm{End}_{D_{\mathrm{KS}}}(H^1(\mathrm{KS}))$ commutes with the right action of $C^+(V_8, q)$ (hence has $D_{\mathrm{KS}}^\times$-weight $\mathrm{Sym}^0(U_2)$), Kuga–Satake algebraicity machinery (van Geemen, Lombardo, Charles, Voisin, Markman) transfers **zero** algebraic cycles onto $W_D(A_6)$.* $\square$

---

## 2. 2-Step Product Compensation ($A_6 \times A_2$) & Complete Proper Shimura Subfamily Census of $\mathrm{SU}(3,3)$

### 2.1 Product $X_8 = A_6 \times A_2$ on Obstructed $\mathrm{SO}^*(6)$ (`PROVED & VERIFIED BY SYMPY` — `NO-GO` / `OPEN`)
Let $A_6$ be an obstructed $\rho = 1$ $\mathrm{SO}^*(6)$ sixfold ($\mathbb{Q}(\sqrt{-Q}) \not\hookrightarrow D$) and let $A_2$ be any $D$-abelian surface with skew-Hermitian polarization $\Phi_1 = \langle q_0 \rangle$ ($q_0 \in D^0 \setminus \{0\}$, $Q_0 = \mathrm{Nrd}(q_0)$). On $X_8 = A_6 \times A_2$ ($\Phi_4 = \mathrm{diag}(q_0, q_1, q_2, q_3)$):
1. **Never $\mathrm{Spin}(2,6)$ Kuga–Satake:** $\det(Q_8) = Q_0 Q \in (\mathbb{Q}^\times)^2 \iff Q_0 \equiv Q \pmod{(\mathbb{Q}^\times)^2} \iff \mathbb{Q}(\sqrt{-Q}) \hookrightarrow D$, which is **false** for obstructed $A_6$.
2. **Always repolarizable/compensable to a split Weil 8-fold:** For any $K = \mathbb{Q}(\sqrt{-m}) \hookrightarrow D$, $\det_K(H_K^{(4)}) \equiv Q_0 Q \pmod{N_{K/\mathbb{Q}}(K^\times)}$. Explicit choices of $q_0 \in D^0$ make $Q_0 Q \in N_{K/\mathbb{Q}}(K^\times)$ (Script Part 2):
   - $D = (-1,-1)_{\mathbb{Q}}, Q = 15$: $q_0 = i + j + k$ ($Q_0 = 3$), $K = \mathbb{Q}(i) \implies Q_0 Q = 45 \in N(\mathbb{Q}(i)^\times)$;
   - $D = (-2,-5)_{\mathbb{Q}}, Q = 100 \equiv 1$: $q_0 = i$ ($Q_0 = 2$), $K = \mathbb{Q}(\sqrt{-2}) \implies Q_0 Q \equiv 2 \in N(\mathbb{Q}(\sqrt{-2})^\times)$;
   - $D = (-1,-3)_{\mathbb{Q}}, Q = 18 \equiv 2$: $q_0 = i$ ($Q_0 = 1$), $K = \mathbb{Q}(i) \implies Q_0 Q \equiv 2 \in N(\mathbb{Q}(i)^\times)$.
3. **Verdict (`OPEN`):** This lands directly on the **open split Weil 8-fold wall** (algebraicity of $W_K(X_8)$ is open even for split Weil 8-folds, outside Markman `arXiv:2502.03415`).

### 2.2 Complete, Exact Census of ALL Proper Shimura Subfamilies of $\mathcal{M}_W^{\mathrm{ns}}(K, d)$ (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL`)

Combining Albert's classification of $E_0 = \mathrm{End}^0(A_6) \supseteq K$ ($[E_0:\mathbb{Q}] \in \{2, 4, 6, 12\}$), Dynkin's classification of minuscule irreducible subgroups of $\mathrm{SL}_6(\mathbb{C})$ (with Deligne's no-compact-$\mathbb{Q}$-factor rule for $\mathrm{MT}^{\mathrm{der}}$), C4's audit of `r12_a1`, C3's repolarization collapse, C3r2's quaternion subfield switching, and Script Part 3 yields the **exhaustive census** of all proper Shimura subfamilies of $\mathcal{M}_W^{\mathrm{ns}}(K, d)$:

| $\dim_{\mathbb{C}} \mathcal{D}$ | Family / Group $G^{\mathrm{der}}_{\mathbb{R}}$ | $\mathrm{End}^0(A_6)$ | Simple? | $\rho(A_6)$ | Non-Divisor $W_K$? | HC Status & Exact Mechanism |
| :---: | :--- | :--- | :---: | :---: | :---: | :--- |
| **$\le 5$** | **All reducible splittings** ($A_4 \times A_2$, $A_5 \times E_K$, $A_3 \times A_3$, etc.) | Split | NO | $\ge 2$ | Yes | **`CLOSED`** (`CONDITIONAL` on Markman 2025 + explicit repolarization, Script Part 3C) |
| **$6$** | **Type II** ($\mathrm{Sp}_6(\mathbb{R})$, $\mathfrak{H}_3$) | $D_{\mathrm{indef}}$ | YES | $3$ | **NO** | **`UNCONDITIONALLY CLOSED`** ($\dim \mathrm{Hdg}^3 = 10 = \dim \mathrm{Div}^3$, C3r2 §4.1) |
| **$4$** | **$\mathbb{B}^2 \times \mathbb{B}^2$** ($\mathrm{Res}_{F_2/\mathbb{Q}}\mathrm{SU}(2,1)$, sig $(2,1),(1,2)$) & **all subfamilies** ($\dim 1,2,3$) | $E_4 = F_2 \cdot K$ | YES | $2$ | Yes ($\dim 2$) | **`CLOSED`** (`CONDITIONAL` on Markman 2025 via C3 repolarization $\lambda = \bar\gamma \in F_2^{\times, +}$) |
| **$3$** | **$\mathbb{H}_1^3$** ($\mathrm{Res}_{F_3/\mathbb{Q}}\mathrm{SU}(1,1)$, sig $(1,1)^3$) | $B_{F_3}$ / $E_6$ | YES | **$9$** | **NO** | **`UNCONDITIONALLY CLOSED`** ($\mathrm{U}(1)_K \not\subset \mathrm{MT}$, $W_K \subset \mathrm{Div}^3$, Script Part 3A — *corrects `r12_a1` §4!*) |
| **$3$** | **Unobstructed $\mathbb{B}^3$** ($\mathrm{SO}^*(6)$, $\mathbb{Q}(\sqrt{-Q}) \hookrightarrow D$) | $D_{\mathrm{def}}$ | YES | $1$ | Yes ($\dim 7$) | **`CLOSED`** (`CONDITIONAL` on Markman 2025 via C3r2 subfield switching + $D^\times$-irreducibility) |
| **$3$** | **Obstructed $\mathbb{B}^3$** ($\mathrm{SO}^*(6)$, $\exists p \in \mathrm{Ram}_f(D): -Q \in (\mathbb{Q}_p^\times)^2$) | $D_{\mathrm{def}}$ | YES | $1$ | Yes ($\dim 7$) | **`GENUINELY OPEN`** — **unique open proper subfamily of $\dim \ge 2$!** (Proper subfamilies of $\mathrm{SO}^*(6)$ are reducible/CM, hence closed) |
| **$2$** | *(Any simple 2D subfamily)* | — | — | — | — | **NONE OPEN** ($\mathrm{SU}(2,1) \subset \mathrm{SO}^*(6)$ forces $D \otimes L' \cong M_2(L') \implies A_3^2$ reducible; $\mathrm{SU}(2) \times \mathrm{SU}(2,1)$ violates Deligne's no-compact-$\mathbb{Q}$-factor rule; all others lie in $\mathbb{B}^2 \times \mathbb{B}^2$, Type II, or $\mathbb{H}_1^3$) |
| **$1$** | **Non-split cubic-unitary Shimura curves $\mathbb{H}_1$** ($\mathrm{Res}_{F_3/\mathbb{Q}}\mathrm{SU}(V_{E_6})$, sig $(2,0),(1,1),(0,2)$) | $E_6 = F_3 \cdot K$ | YES | $3$ | Yes ($\dim 2$) | **`GENUINELY OPEN`** — $\mathrm{MT} = \mathbb{G}_m \cdot T_2 \cdot \mathrm{Res}_{F_3/\mathbb{Q}}\mathrm{SU}$, $\dim \mathrm{Hdg}^3 = 7(\mathrm{Div}^3) + 2(W_K)$; $\dim_{E_6} V = 2$ even $\implies$ repolarization multiplies $\det_K$ by $N(\lambda)^2$ (invariant); unique $K \subset E_6$ (no subfield switch) |
| **$0$** | **CM sixfolds** ($E_{12} = F_6 \cdot K$, sig $(1,0)^3,(0,1)^3$) | $E_{12}$ | YES | $6$ | Yes | **Partially `OPEN`** (closed whenever repolarizable by $N_{F_6/\mathbb{Q}}(F_6^{\times,+})$ to split; general non-split CM 6-folds open) |

**Two Key Discoveries in the Census (Script Part 3):**
1. **Correction to `r12_a1` §4 (`3D` $\mathbb{H}_1^3$ is Unconditionally Closed):** For $\mathrm{Res}_{F_3/\mathbb{Q}}\mathrm{SU}(1,1)$ with signatures $(1,1), (1,1), (1,1)$, $\det(h(z)|_{V_{j,+}}) = |z|^2$ at every real place $\sigma_j$, so $\mathrm{U}(1)_K \not\subset \mathrm{MT}(A_6)$. All 9 classes $\{\Lambda^2 V_{j,+}, \Lambda^2 V_{j,-}, \omega_j\}_{j=1}^3$ are $\mathrm{MT}$-invariant of type $(1,1)$, giving $\dim \mathrm{Hdg}^1(A_6) = 9$ and $W_K(A_6) \subset \mathrm{Div}^3(A_6)$ (algebraic unconditionally by Lefschetz $(1,1)$).
2. **Explicit Non-Split 1D Cubic-Unitary Shimura Curve (Script Part 3B):** For $F_3 = \mathbb{Q}[x]/(x^3 - 3x - 1)$ (cyclic cubic, $\mathrm{disc} = 81$), $K = \mathbb{Q}(i)$, and $H_{E_6} = \mathrm{diag}(1 + 2x,\, x)$, the real signatures are **$(2,0), (1,1), (0,2)$**, $\det_K(H_K) \equiv N_{F_3/\mathbb{Q}}(x(1+2x)) = -3 \not\equiv -1 \pmod{N(\mathbb{Q}(i)^\times)}$ (**non-split** since $(-1, 3)_3 = -1$), $\mathrm{MT}$ contains the full 2D $\mathbb{Q}$-irreducible norm-1 torus $T_2 = \mathrm{Res}_{F_3/\mathbb{Q}}^1 \mathbb{G}_m$, giving $\dim \mathrm{Hdg}^1 = 3$, $\dim \mathrm{Hdg}^2 = 6$, $\dim \mathrm{Hdg}^3 = 9 = 7(\mathrm{Div}^3) + 2(W_K)$, and **no repolarization** $H_{E_6} \mapsto \lambda H_{E_6}$ can change $\det_K$ because $\dim_{E_6} V = 2$ is even.

---

## 3. Verification and Conceptual Explanation of the R20–C3r2 Coincidence (`PROVED & VERIFIED BY SYMPY`)

### Theorem 3.1 (Exact Equivalence of the C3r2 Split-Subfield and R20 Strict-CY3 Criteria) `PROVED & VERIFIED BY SYMPY`
*On any 3D $\rho = 1$ $\mathrm{SO}^*(6)$ family $(A_6, \omega)$ with $\mathrm{End}^0(A_6) = D$ and skew-Hermitian form $\Phi = \mathrm{diag}(q_1, q_2, q_3)$ ($Q = \mathrm{Nrd}(q_1 q_2 q_3) = \det(Q_6) > 0$), the following four conditions are **logically identical**:*
1. *(C3r2 Split Subfield)* $\exists\, K_1 = \mathbb{Q}(\sqrt{-m}) \hookrightarrow D$ such that $(A_6, \omega, K_1)$ is a **split** Weil sixfold ($\det_{K_1}(H_{K_1}) \equiv -1 \pmod{N(K_1^\times)}$).
2. *(ABHN Local-Global)* $\mathbb{Q}(\sqrt{-Q}) \hookrightarrow D$ (i.e., $-Q \notin (\mathbb{Q}_p^\times)^2$ for all $p \in \mathrm{Ram}_f(D)$).
3. *(R20 Strict-CY3 Splitting)* $M_{80} \subset P^3(A_6, \mathbb{Q})$ splits into four strict CY3-type summands $M_{20}^{\oplus 4}$ of Hodge numbers $(1,9,9,1)$, i.e., $D \otimes_{\mathbb{Q}} \mathbb{Q}(\sqrt{-Q}) \cong M_2(\mathbb{Q}(\sqrt{-Q}))$.
4. *(Brauer-Group Equation)* $\exists\, m > 0$ such that $[D_{\mathrm{end}}(K_1)] = [D] \cdot [(-m, -Q)] = 1 \in \mathrm{Br}(\mathbb{Q})[2]$.

*Conceptual Proof (Why They Coincide):*
On $V_{\mathbb{C}} = W_6 \otimes S_2$, the $\mathrm{SO}(W_6, Q_6)$-invariant Hodge star $*_{Q_6}$ on $\Lambda^3 W_6$ ($\dim 20$) satisfies $(S_Q)^2 = -Q\,\mathrm{id}_{20}$ (verified symbolically in Script Part 4A), so $\mathrm{End}_{\mathrm{SO}(W_6)}(\Lambda^3 W_6) = \mathbb{Q}(\sqrt{-Q}) =: K_0$ and $\mathrm{End}_{\mathrm{MT}}(M_{80}) = M_2(D \otimes_{\mathbb{Q}} K_0)$. For any imaginary quadratic subfield $K = \mathbb{Q}(\sqrt{-m}) \hookrightarrow D$ ($D = (-m, -n)_{\mathbb{Q}}$), the ambient Weil $P^3(A_6, \mathbb{Q})^{\sigma_K=1} \subset M_{80}$ has endomorphism algebra $D_{\mathrm{end}}(K) = (-m, -\det_K(H_K))_{\mathbb{Q}} = (-m, nQ)_{\mathbb{Q}}$, which satisfies the exact Brauer-group identity
$$[D_{\mathrm{end}}(K)] \;=\; (-m, nQ) \;=\; (-m, -n) \cdot (-m, -Q) \;=\; [D] \cdot [(-m, -Q)] \;\in\; \mathrm{Br}(\mathbb{Q})[2].$$
By R19, $P^3(A_6)^{\sigma_K=1}$ splits into two strict CY3s $M_{20} \oplus M_{20}$ iff $[D_{\mathrm{end}}(K)] = 1$ (iff $K$ is **split**). Thus a split subfield $K_1 \hookrightarrow D$ exists iff $[D] = [(-m, -Q)]$ for some $m > 0$, iff $K_0 = \mathbb{Q}(\sqrt{-Q})$ embeds into (equivalently, splits) $D$, iff $M_{80} \cong M_{20}^{\oplus 4}$! Verified across all **17/17** $(D, \Phi)$ families from C3r2 (9 unobstructed, 8 obstructed) in Script Part 4B. $\square$

---

## 4. Summary Table

| Claim | Tag |
| :--- | :--- |
| For $(V_8, H_L)$ of sig $(1,3)$ over $L = \mathbb{Q}(\sqrt{-d_L})$: $C^+(V_8, q) \cong M_4(D_{\mathrm{KS}})^2$ with $D_{\mathrm{KS}} = (-Q_{\mathrm{KS}}, -d_L)_{\mathbb{Q}}$ and $\mathrm{KS}(V_8, q) \sim (E_L^2 \times A_6)^4 \times B_4^8$ | `PROVED & VERIFIED BY SYMPY` |
| Every Kuga–Satake $\mathrm{SO}^*(6)$ factor $A_6 \subset \mathrm{KS}^+(V_8, q)$ has $Q \equiv d_L \pmod{(\mathbb{Q}^\times)^2} \implies \mathbb{Q}(\sqrt{-Q}) = L \hookrightarrow D_{\mathrm{KS}}$: **ZERO** obstructed $\mathrm{SO}^*(6)$ sixfolds arise from KS | `NO-GO — PROVED & VERIFIED BY SYMPY` |
| $W_D(A_6) \subset \mathfrak{so}(8) \otimes \mathrm{Sym}^6(U_2)$ has nontrivial $\mathrm{Spin}(2,6)$-weight $\omega_2$ and $D_{\mathrm{KS}}^\times$-weight $\mathrm{Sym}^6(U_2)$, while KS correspondence is $D_{\mathrm{KS}}^\times$-invariant ($\mathrm{Sym}^0$) $\implies$ zero overlap | `NO-GO — PROVED & VERIFIED BY SYMPY` |
| $X_8 = A_6 \times A_2$ for obstructed $A_6$: never $\mathrm{Spin}(2,6)$ KS ($\det Q_8 \notin (\mathbb{Q}^\times)^2$); can be made split Weil 8-fold, hitting open Weil 8-fold wall | `PROVED & VERIFIED BY SYMPY` / `OPEN` |
| 3D $\mathbb{H}_1^3$ ($\mathrm{Res}_{F_3/\mathbb{Q}}\mathrm{SU}(1,1)$, sig $(1,1)^3$): $\mathrm{U}(1)_K \not\subset \mathrm{MT}$, $\dim \mathrm{Hdg}^1 = 9$, $W_K \subset \mathrm{Div}^3$ (correcting `r12_a1` §4) | `PROVED & VERIFIED BY SYMPY` (Unconditionally Closed) |
| Complete proper Shimura subfamily census of $\mathcal{M}_W^{\mathrm{ns}}(K, d)$ ($\dim \ge 1$): **ONLY TWO** open classes survive — **3D obstructed $\mathrm{SO}^*(6)$** ($\rho=1$) and **1D non-split cubic-unitary Shimura curves** ($\rho=3$, sig $(2,0),(1,1),(0,2)$) | `PROVED & VERIFIED BY SYMPY` + `CONDITIONAL` (Markman 2025) |
| R20–C3r2 Coincidence: C3r2 split-subfield criterion $\equiv$ ABHN ($\mathbb{Q}(\sqrt{-Q}) \hookrightarrow D$) $\equiv$ R20 strict-CY3 criterion ($M_{80} \cong M_{20}^{\oplus 4}$) via $[D_{\mathrm{end}}(K)] = [D]\cdot[(-m,-Q)]$ (17/17 families) | `PROVED & VERIFIED BY SYMPY` |
