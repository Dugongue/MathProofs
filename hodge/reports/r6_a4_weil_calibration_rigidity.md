# Round 6 Report (Agent 4): Weil Calibration Face $\mathcal{F}(\beta_*)$, Refutation of $\mathrm{SU}(n)$ Rigidity for $n \ge 2$, Arithmetic Discriminant Strict Interiority, & Cancellation Lower Bounds

**Role:** Agent 4 (Logic, Complexity & Obstruction Theorist — Round 6)  
**Companion Verification Script:** `work/r6_weil_calibration_face.py`  
**Prior Context:** Follows Round 5 (`reports/r5_a4_cancellation_and_sp_cone.md`), which proved that a Weil-slice $(n,n)$-form $\alpha = M\omega^n + c_1 w_1 + c_2 w_2$ lies in $\mathrm{SP}^{n,n}$ iff $\|c\|/M \le n!/2^{n-1}$ via the dual wall $\beta_* = \omega_+^n + \omega_-^n - (-1)^n \frac{n!}{2^{n-1}} w_1 \in \mathrm{WP}^{n,n}$, and showed that split-locus cycles $Z_{\mathrm{Weil}} \subset (E \times E)^n$ saturate $\partial\mathrm{SP}^{n,n}$. Every result below is tagged `PROVED`, `VERIFIED BY SYMPY`, `OPEN`, or `NO-GO`.

---

## Executive Verdict

A ruthless analysis of the dual wall $\beta_*$ uncovers a **rank-1 holomorphic factorization** that simultaneously (a) **refutes** the naive $\mathrm{SU}(n)$ Gauss-map rigidity conjecture for all $n \ge 2$, (b) gives the **exact** Plücker characterization of $\mathcal{F}(\beta_*)$ and the exact Gauss-map energy formula, and (c) yields an **unconditional arithmetic proof of strict interiority** of $\mathrm{Eff}^n(A)$ inside $\mathrm{SP}^{n,n}$ for every Weil $2n$-fold of **non-split discriminant** $\delta(A) \notin N_{K/\mathbb{Q}}(K^\times)$:

1. **Rank-1 Holomorphic Square Identity & Exact Calibrated Face $\mathcal{F}(\beta_*)$ `[PROVED / VERIFIED BY SYMPY]`:**
   - For every $n \ge 1$, setting $\Omega_+ := dz_1 \wedge \dots \wedge dz_n$, $\Omega_- := dz_{n+1} \wedge \dots \wedge dz_{2n}$, and $\zeta_n := 1$ ($n$ even) or $i$ ($n$ odd), the Round 5 dual wall $\beta_*$ is **identically** a rank-1 Hermitian square of a single global holomorphic $(n,0)$-form $\eta_n := \Omega_- - \zeta_n \Omega_+ \in H^0(A, \Omega^n_A)$:
     $$\beta_* \;=\; n! \cdot \frac{i^{n^2}}{2^n}\, \eta_n \wedge \overline{\eta_n}.$$
   - Consequently, $\mathcal{F}(\beta_*) = \{P \in \mathrm{Gr}_{\mathbb{C}}(n, 2n) : \beta_*|_P = 0\}$ is the **exact Plücker hyperplane section**
     $$\mathcal{F}(\beta_*) \;=\; \mathrm{Gr}_{\mathbb{C}}(n, 2n) \cap \{p_{n+1,\dots,2n} - \zeta_n\, p_{1,\dots,n} = 0\},$$
     an irreducible complex projective hypersurface of complex dimension $n^2 - 1$ (a single point for $n = 1$). Its exact stratification is:
     - **Open dense stratum (invertible graphs):** $P = \mathrm{graph}(L: V_+ \to V_-)$ with $\det(L) = \zeta_n$, i.e., $L \in \zeta_n^{1/n}\mathrm{SL}_n(\mathbb{C})$ (**complex** Lie group of complex dimension $n^2 - 1$, **not** $\mathrm{SU}(n)$!).
     - **Degenerate stratum $\mathcal{F}_{\mathrm{deg}}$ ($n \ge 2$):** Planes with $\det(\pi_+|_P) = \det(\pi_-|_P) = 0$ (complex codimension $2$ in $\mathrm{Gr}(n, 2n)$, codimension $1$ in $\mathcal{F}(\beta_*)$), where $\Omega_+|_P = \Omega_-|_P = 0$.
     - **Pure $V_+$ and $V_-$ are strictly excluded:** $\beta_*|_{V_\pm} = n!\, \mathrm{Vol}_{V_\pm} > 0$, so $V_+, V_- \notin \mathcal{F}(\beta_*)$.

2. **Refutation of $\mathrm{SU}(n)$ Holomorphic Rigidity for $n \ge 2$ & Exact Gauss-Map Energy `[NO-GO / PROVED / VERIFIED BY SYMPY]`:**
   - **For $n = 1$ (`[PROVED]`):** $\mathrm{SL}_1(\mathbb{C}) = \{1\} = \mathrm{SU}(1)$ and $\mathcal{F}_{\mathrm{deg}} = \emptyset$, so $\mathcal{F}(\beta_*) = \{\mathrm{graph}(i)\}$ is a single point. Every curve $Z \subset A$ with $\langle [Z], \beta_* \rangle = 0$ has constant Gauss map and is therefore a translate of an elliptic curve; hence on any **simple** abelian surface $A_{\mathrm{gen}}$, strict interiority $\|c\|/M < 1$ holds.
   - **For $n \ge 2$ (`[NO-GO]` for $\mathrm{SU}(n)$ rigidity):** The $\mathrm{SU}(n)$ maximum-principle argument **fails completely** for two independent reasons:
     1. AM–GM in Round 5 was applied to the two products $\prod \lambda_j$ and $\prod(1-\lambda_j)$ — not to individual $\lambda_j$ — so equality requires only $|\det(L)| = 1$ and $\arg(\det L) = \arg(\zeta_n)$, i.e., $L \in \zeta_n^{1/n}\mathrm{SL}_n(\mathbb{C})$. Because $\mathrm{SL}_n(\mathbb{C})$ is a **complex** submanifold of $\mathrm{GL}_n(\mathbb{C})$ (not totally real), holomorphic maps $L: Z_{\mathrm{sm}} \to \zeta_n^{1/n}\mathrm{SL}_n(\mathbb{C})$ need **not** be constant (locally, any volume-preserving holomorphic map $F: U \subset \mathbb{C}^n \to \mathbb{C}^n$ with $\det(DF) \equiv \zeta_n$ calibrates $\beta_*$).
     2. Globally on $(E \times E)^2$, the smooth surface of general type $Z = C_1 \times C_2$ ($C_1, C_2 \subset E \times E$ smooth curves of genus $g \ge 2$) lies entirely in $\mathcal{F}_{\mathrm{deg}}$ and satisfies $\langle [Z], \beta_* \rangle = 0$ identically, yet is **not** a translate of an abelian subvariety.
   - **Exact Gauss-Map Energy (`[PROVED / VERIFIED BY SYMPY]`):** On the dominant locus $Z^\circ \subset Z_{\mathrm{sm}}$ where $T_x Z = \mathrm{graph}(L(x))$,
     $$\langle [Z], \beta_* \rangle \;=\; n! \int_{Z_{\mathrm{sm}}} \frac{\big|\det(L(x)) - \zeta_n\big|^2}{\det\big(I_n + L(x)^* L(x)\big)}\, d\mathrm{Vol}_Z(x).$$
     Thus $\beta_*$ measures **only** the determinant distortion $|\det(L) - \zeta_n|^2$ and is completely blind to non-unitarity within $\mathrm{SL}_n(\mathbb{C})$.
   - **Smooth Strongly Positive Currents Always Saturate $\partial\mathrm{SP}^{n,n}$ (`[PROVED]`):** On **every** Weil $2n$-fold $A$ (simple or not), the translation-invariant smooth $d$-closed strongly positive $(n,n)$-form $\alpha = \frac{1}{n!}\omega^n + \frac{1}{2^{n-1}} w_1$ satisfies $\langle [\alpha], \beta_* \rangle = 0$ and $\|c\|/M = n!/2^{n-1}$.

3. **Unconditional Strict Interiority via Arithmetic Discriminant Obstruction (`[PROVED / VERIFIED BY SYMPY / OPEN]`):**
   - For **every** $n \ge 1$ and **every** Weil $2n$-fold $A$ over $K = \mathbb{Q}(\sqrt{-d})$ with $K$-Hermitian polarization $H$ of signature $(n, n)$ and discriminant $\delta(A) := (-1)^n \det_K(H) \in \mathbb{Q}_{>0}/N_{K/\mathbb{Q}}(K^\times)$:
     $$\exists \text{ rational } \alpha \in (\mathbb{Q}\omega^n \oplus W_K) \cap \partial\mathrm{SP}^{n,n} \;\iff\; \delta(A) \in N_{K/\mathbb{Q}}(K^\times).$$
   - Therefore, whenever $\delta(A) \notin N_{K/\mathbb{Q}}(K^\times)$ (**non-split discriminant**, the generic arithmetic case), **no** rational cohomology class — and hence **no** effective algebraic $n$-cycle $Z \in \mathrm{Eff}^n(A, \mathbb{Z})$ in the Weil slice — can saturate $\partial\mathrm{SP}^{n,n}$, proving strict interiority $\|c(Z)\|/M(Z) < n!/2^{n-1}$ **unconditionally for all $n \ge 1$**!
   - For **split discriminant** $\delta(A) \in N_{K/\mathbb{Q}}(K^\times)$ on a generic simple Weil $2n$-fold ($n \ge 2$), strict interiority of $\mathrm{Eff}^n(A_{\mathrm{gen}})$ is equivalent to the non-existence of an irreducible $\eta_n$-null subvariety $Z_0 \subset A_{\mathrm{gen}}$ (for $n=2$: a complex Lagrangian surface in $(A_{\mathrm{gen}}, \Omega_- - \Omega_+)$ with $K_{Z_0}^2 = 2 c_2(Z_0) = 64 M_0^2$, $\chi(\mathcal{O}_{Z_0}) = 8 M_0^2$ when smooth) and remains **`[OPEN]`**.

4. **Unconditional Geometric Lower Bounds on Cancellation Complexity $M_{\min}(A, c w)$ `[PROVED / VERIFIED BY SYMPY]`:**
   - For every Weil $2n$-fold $A$ and unit-norm Weil class $w$, $M_{\min}(A, c w) \ge \kappa_{\mathrm{SP}}(n) |c|$ with $\kappa_{\mathrm{SP}}(n) = \frac{2^{n-1}}{n!}$ (**$1$** for $n=2$, **$\frac{2}{3}$** for $n=3$, **$\frac{1}{3}$** for $n=4$), upgrading to **strict inequality** $M_{\min}(A, c w) > \kappa_{\mathrm{SP}}(n) |c|$ on every non-split discriminant Weil $2n$-fold (and every simple abelian surface).

---

## 1. Rank-1 Holomorphic Factorization & Exact Calibrated Face $\mathcal{F}(\beta_*)$

Let $A = \mathbb{C}^{2n}/\Lambda$ be a Weil $2n$-fold with unitary $K$-eigenbasis $dz_1, \dots, dz_n$ ($V_+^*$) and $dz_{n+1}, \dots, dz_{2n}$ ($V_-^*$), and retain the Round 5 forms $\omega_+, \omega_-, \omega = \omega_+ + \omega_-$, $\Omega_W = \Omega_+ \wedge \overline{\Omega_-}$, $w_1 = \operatorname{Re}(\Omega_W)$, $w_2 = \operatorname{Im}(\Omega_W)$, and
$$\beta_* := \omega_+^n + \omega_-^n - (-1)^n \frac{n!}{2^{n-1}} w_1 \;\in\; \mathrm{WP}^{n,n}.$$
Set $\Omega_+ := dz_1 \wedge \dots \wedge dz_n$, $\Omega_- := dz_{n+1} \wedge \dots \wedge dz_{2n}$, and define the phase
$$\zeta_n := \begin{cases} 1 & (n \text{ even}), \\ i & (n \text{ odd}), \end{cases} \qquad \eta_n := \Omega_- - \zeta_n \Omega_+ \;\in\; H^0(A, \Omega^n_A).$$

### Theorem 1.1 (Rank-1 Holomorphic Square Identity) `[PROVED / VERIFIED BY SYMPY]`
*For every $n \ge 1$, the Round 5 dual $\mathrm{SP}^{n,n}$ wall $\beta_*$ satisfies the exact exterior-algebra identity*
$$\beta_* \;=\; n! \cdot \frac{i^{n^2}}{2^n}\, \eta_n \wedge \overline{\eta_n}.$$
*More generally, for every phase $\theta \in \mathbb{R}/2\pi\mathbb{Z}$, $\beta_*(\theta) := \omega_+^n + \omega_-^n - \frac{n!}{2^{n-1}} \operatorname{Re}(e^{i\theta}\Omega_W) = n! \frac{i^{n^2}}{2^n} \eta_\theta \wedge \overline{\eta_\theta}$ with $\eta_\theta := \Omega_- - (-i)^{n^2} e^{i\theta} \Omega_+$.*

*Proof.* Since $\bigwedge_{k=1}^n (dz_k \wedge d\bar{z}_k) = (-1)^{n(n-1)/2} \Omega_+ \wedge \overline{\Omega_+}$ and $i^n (-1)^{n(n-1)/2} = i^{n + n(n-1)} = i^{n^2}$, we have $\omega_+^n = n! \frac{i^{n^2}}{2^n} \Omega_+ \wedge \overline{\Omega_+}$ and $\omega_-^n = n! \frac{i^{n^2}}{2^n} \Omega_- \wedge \overline{\Omega_-}$. Expanding $\eta_n \wedge \overline{\eta_n}$ using $\overline{\Omega_W} = \overline{\Omega_+} \wedge \Omega_- = (-1)^n \Omega_- \wedge \overline{\Omega_+}$ and observing that $i^{n^2} (-1)^n = (-i)^{n^2}$ for all $n \ge 1$, we obtain
$$n! \frac{i^{n^2}}{2^n} (\Omega_- - \zeta_n \Omega_+) \wedge (\overline{\Omega_-} - \overline{\zeta_n}\overline{\Omega_+}) = \omega_-^n + \omega_+^n - \frac{n!}{2^{n-1}} \operatorname{Re}\!\left(i^{n^2} \zeta_n \Omega_W\right).$$
Since $i^{n^2} \zeta_n = 1 = (-1)^n$ for $n$ even and $i^{n^2} \zeta_n = i \cdot i = -1 = (-1)^n$ for $n$ odd, the right-hand side equals $\omega_+^n + \omega_-^n - (-1)^n \frac{n!}{2^{n-1}} w_1 = \beta_*$. Verified in full exterior algebra in `work/r6_weil_calibration_face.py` for $n = 1, 2, 3$ and symbolically for $n = 4$. $\square$

### Theorem 1.2 (Exact Characterization of the Calibrated Face $\mathcal{F}(\beta_*)$) `[PROVED / VERIFIED BY SYMPY]`
*Let $P \in \mathrm{Gr}_{\mathbb{C}}(n, 2n)$ be any complex $n$-plane, written as the column space of $\binom{A}{B} \in M_{2n \times n}(\mathbb{C})$ with $A, B \in M_{n \times n}(\mathbb{C})$. Then:*
$$\frac{\beta_*|_P}{\mathrm{Vol}_{\mathbb{C}^n}} \;=\; n!\,\big|\det(B) - \zeta_n \det(A)\big|^2 \;\ge\; 0,$$
*where $\mathrm{Vol}_{\mathbb{C}^n}$ is the pullback volume form of the parameter space $\mathbb{C}^n$. Consequently:*
1. *(Plücker Hypersenction):* $\mathcal{F}(\beta_*) = \{P \in \mathrm{Gr}_{\mathbb{C}}(n, 2n) : \beta_*|_P = 0\} = \{P : \eta_n|_P = 0\}$ is the **irreducible complex projective hyperplane section** $\mathrm{Gr}_{\mathbb{C}}(n, 2n) \cap \{p_{n+1,\dots,2n} - \zeta_n p_{1,\dots,n} = 0\}$ of complex dimension $n^2 - 1$ (a single point for $n = 1$).
2. *(Open Dense Stratum — Special Linear Graphs, NOT $\mathrm{SU}(n)$):* If $\det(A) \neq 0$, write $P = \mathrm{graph}(L: V_+ \to V_-)$ with $L = B A^{-1} \in M_{n\times n}(\mathbb{C})$. Then
   $$\beta_*|_{\mathrm{graph}(L)} \;=\; n!\,\big|\det(L) - \zeta_n\big|^2\, \mathrm{Vol}_{V_+},$$
   so $\mathrm{graph}(L) \in \mathcal{F}(\beta_*) \iff \det(L) = \zeta_n \iff L \in \zeta_n^{1/n}\mathrm{SL}_n(\mathbb{C})$. In particular, for all $n \ge 2$, $\mathcal{F}(\beta_*)$ contains **non-unitary** graphs (e.g., $L = \operatorname{diag}(\zeta_n t, t^{-1}, 1, \dots, 1) + u E_{12}$ for any $t > 0, u \in \mathbb{C}$).
3. *(Degenerate Stratum $\mathcal{F}_{\mathrm{deg}}$, $n \ge 2$):* Every plane $P$ with $\det(A) = \det(B) = 0$ (i.e., neither $\pi_+|_P$ nor $\pi_-|_P$ is an isomorphism) satisfies $\Omega_+|_P = \Omega_-|_P = 0$, hence $\beta_*|_P = 0$. For $n = 1$, $\mathcal{F}_{\mathrm{deg}} = \emptyset$; for $n \ge 2$, $\mathcal{F}_{\mathrm{deg}}$ has complex codimension $2$ in $\mathrm{Gr}(n, 2n)$ (codimension $1$ in $\mathcal{F}(\beta_*)$).
4. *(Strict Exclusion of $V_+$ and $V_-$):* For $P = V_+$ ($A = I_n, B = 0$) and $P = V_-$ ($A = 0, B = I_n$), $\beta_*|_{V_\pm} = n!\, \mathrm{Vol}_{V_\pm} > 0$, so $V_+, V_- \notin \mathcal{F}(\beta_*)$. More generally, no plane with exactly one of $\det(A), \det(B)$ nonzero lies in $\mathcal{F}(\beta_*)$.

*Proof.* Under $z_+ = A u$, $z_- = B u$, we have $\Omega_+|_P = \det(A)\, du_1 \wedge \dots \wedge du_n$ and $\Omega_-|_P = \det(B)\, du_1 \wedge \dots \wedge du_n$, so $\eta_n|_P = (\det(B) - \zeta_n \det(A))\, du_1 \wedge \dots \wedge du_n$. Substituting into Theorem 1.1 and dividing by $\mathrm{Vol}_{\mathbb{C}^n} = \frac{i^{n^2}}{2^n} du_1 \wedge \dots \wedge du_n \wedge d\bar{u}_1 \wedge \dots \wedge d\bar{u}_n$ yields $\beta_*|_P = n! |\det(B) - \zeta_n \det(A)|^2 \mathrm{Vol}_{\mathbb{C}^n}$. All four assertions follow immediately, and are verified symbolically in `work/r6_weil_calibration_face.py` for $n = 1, 2, 3, 4$. $\square$

---

## 2. Refutation of $\mathrm{SU}(n)$ Rigidity ($n \ge 2$), Exact Gauss-Map Energy, & Currents

### Theorem 2.1 (Exact Gauss-Map Energy & Non-Rigidity Verdict for $n \ge 2$) `[PROVED / NO-GO / VERIFIED BY SYMPY]`
*Let $Z \subset A$ be an irreducible $n$-dimensional complex subvariety, and let $Z^\circ \subset Z_{\mathrm{sm}}$ be the open locus where $\pi_+|_Z$ is unramified, so $T_x Z = \mathrm{graph}(L(x): V_+ \to V_-)$ for a holomorphic Gauss map $L: Z^\circ \to M_{n\times n}(\mathbb{C})$. Then:*
1. *(Exact Gauss-Map Energy Formula `[PROVED / VERIFIED BY SYMPY]`):* Since the induced Kähler volume form on $T_x Z = \mathrm{graph}(L(x))$ is $\mathrm{Vol}_Z(x) = \det(I_n + L(x)^* L(x))\, \pi_+^* \mathrm{Vol}_{V_+}$,
   $$\beta_*|_{T_x Z} \;=\; n!\,\frac{\big|\det(L(x)) - \zeta_n\big|^2}{\det\big(I_n + L(x)^* L(x)\big)}\, \mathrm{Vol}_Z(x), \qquad \langle [Z], \beta_* \rangle \;=\; n! \int_{Z_{\mathrm{sm}}} \frac{\big|\det(L(x)) - \zeta_n\big|^2}{\det\big(I_n + L(x)^* L(x)\big)}\, d\mathrm{Vol}_Z(x)$$
   *(with the integral over $Z_{\mathrm{sm}} \setminus Z^\circ$ equal to $0$ on $\mathcal{F}_{\mathrm{deg}}$ and $n! \int \pi_-^*\mathrm{Vol}_{V_-}$ where $\pi_-$ is unramified).*
2. *(Characterization of $\beta_*$-Calibrated Subvarieties `[PROVED]`):* An irreducible $n$-dimensional subvariety $Z \subset A$ satisfies $\langle [Z], \beta_* \rangle = 0$ if and only if $\eta_n|_{Z_{\mathrm{sm}}} \equiv 0$, i.e., $\Omega_-|_{Z_{\mathrm{sm}}} \equiv \zeta_n \Omega_+|_{Z_{\mathrm{sm}}}$.
3. *(Exact $n = 1$ Rigidity `[PROVED]`):* For $n = 1$, $\mathcal{F}(\beta_*) = \{\mathrm{graph}(i)\}$ is a single point, so $\langle [Z], \beta_* \rangle = 0$ forces $T_x Z \equiv \mathrm{graph}(i)$ everywhere; hence $Z$ is a translate of an elliptic curve $E \subset A$. On any **simple** abelian surface $A_{\mathrm{gen}}$, no nonzero effective divisor saturates $\partial\mathrm{SP}^{1,1}$, so $\|c\|/M < 1$ strictly.
4. *(Refutation of $\mathrm{SU}(n)$ Rigidity for All $n \ge 2$ `[NO-GO]`):* For every $n \ge 2$:
   - **(Local counterexamples in the dominant stratum):** Any holomorphic map $F: U \subset \mathbb{C}^n \to \mathbb{C}^n$ with constant Jacobian $\det(DF) \equiv \zeta_n$ (an infinite-dimensional family of nonlinear volume-preserving maps, e.g., $F(z_1, z_2) = (z_1, z_2 + h(z_1))$ for any nonlinear holomorphic $h$ when $n = 2$) has $\beta_*|_{\mathrm{graph}(F)} \equiv 0$ with non-constant, non-unitary Gauss map $L(x) = DF(x) \in \zeta_n^{1/n}\mathrm{SL}_n(\mathbb{C}) \setminus \mathrm{SU}(n)$.
   - **(Global compact counterexamples in $\mathcal{F}_{\mathrm{deg}}$):** On $A = (E \times E)^2$, let $C_1, C_2 \subset E \times E$ be smooth curves of genus $g \ge 2$, and set $Z := C_1 \times C_2 \subset (E \times E)_+ \times (E \times E)_-$. Then $\dim \pi_+(Z) = \dim \pi_-(Z) = 1 < 2$, so $\Omega_+|_Z = \Omega_-|_Z = 0$ and $\langle [Z], \beta_* \rangle = 0$ identically, yet $Z$ is a smooth surface of general type ($K_Z$ ample), **not** a translate of an abelian subvariety. $\square$

### Proposition 2.2 (Closed Strongly Positive Currents Always Saturate $\partial\mathrm{SP}^{n,n}$) `[PROVED]`
*On **every** Weil $2n$-fold $A = \mathbb{C}^{2n}/\Lambda$ (including generic simple $A_{\mathrm{gen}}$ and non-split discriminants), the translation-invariant $(n,n)$-form*
$$\alpha_{\mathrm{const}} := \frac{1}{n!}\omega^n + \frac{1}{2^{n-1}} w_1$$
*is smooth ($C^\infty$), $d$-closed, pointwise strongly positive ($\alpha_{\mathrm{const}} \in \mathrm{SP}^{n,n}$ by Round 5 Theorem 2.1), and satisfies $\langle [\alpha_{\mathrm{const}}], \beta_* \rangle = 0$ and $\|c\|/M = n!/2^{n-1}$. Thus the cone of closed strongly positive $(n,n)$-currents ALWAYS saturates $\partial\mathrm{SP}^{n,n}$ on every Weil $2n$-fold.* $\square$

*(Compare with $n = 1$ on a simple abelian surface with real multiplication, $\rho(A) = 2$: NO effective divisor $Z \in \mathrm{Eff}^1(A, \mathbb{Z})$ lies on $\partial\mathrm{SP}^{1,1}$, yet both closed positive $(1,1)$-currents and the closure $\overline{\mathrm{Eff}}^1(A, \mathbb{R})$ reach $\partial\mathrm{SP}^{1,1}$ along irrational rays.)*

---

## 3. Unconditional Strict Interiority via Arithmetic Discriminant Obstruction

Even though $\mathrm{SU}(n)$ rigidity fails for $n \ge 2$, a **purely arithmetic obstruction** proves strict interiority of $\mathrm{Eff}^n(A)$ inside $\mathrm{SP}^{n,n}$ unconditionally for **every** $n \ge 1$ on all Weil $2n$-folds of **non-split discriminant**.

Let $A$ be a Weil $2n$-fold with CM field $K = \mathbb{Q}(\sqrt{-d})$ ($d > 0$ squarefree) and $K$-Hermitian polarization $H$ of signature $(n, n)$ on $H_1(A, \mathbb{Q})$. Choose a $K$-orthogonal basis $e_1, \dots, e_{2n}$ of $H_1(A, \mathbb{Q})$ with $H(e_j, e_j) = \alpha_j \in \mathbb{Q}^\times$ ($\alpha_1, \dots, \alpha_n > 0$ and $\alpha_{n+1}, \dots, \alpha_{2n} < 0$), and define the **discriminant**
$$\delta(A) := (-1)^n \det_K(H) \;=\; \prod_{j=1}^{2n} |\alpha_j| \;\in\; \mathbb{Q}_{>0} / N_{K/\mathbb{Q}}(K^\times),$$
which is invariant under $K$-linear basis changes ($\det_K(H) \mapsto N_{K/\mathbb{Q}}(\det g)\det_K(H)$) and rational rescalings of $H$ ($\delta \mapsto q^{2n}\delta$).

Let $dx_j, dy_j \in H^1(A, \mathbb{Q})$ be the dual $\mathbb{Q}$-basis to $e_j, \sqrt{-d}\,e_j$, so $\iota^*(dx_j) = -d\, dy_j$, $\iota^*(dy_j) = dx_j$. The $\iota^*$-eigenforms $d\tilde{z}_j = dx_j + i\sqrt{d}\,dy_j$ ($1 \le j \le n$) and $d\tilde{z}_j = dx_j - i\sqrt{d}\,dy_j$ ($n+1 \le j \le 2n$) satisfy:
- **Rational Kähler class:** $\omega_{\mathbb{Q}} := \sum_{j=1}^{2n} \alpha_j\, dx_j \wedge dy_j = \frac{1}{\sqrt{d}} \sum_{j=1}^{2n} |\alpha_j|\, \frac{i}{2} d\tilde{z}_j \wedge d\bar{\tilde{z}}_j \in H^2(A, \mathbb{Q})$, so the unitary coordinates for $\omega_{\mathbb{Q}}$ are $dz_j = \frac{\sqrt{|\alpha_j|}}{d^{1/4}}\, d\tilde{z}_j$.
- **Rational Weil basis:** Since $d\bar{\tilde{z}}_j = dx_j + i\sqrt{d}\, dy_j$ for $j > n$, the form
  $$\tilde{\Omega}_W := d\tilde{z}_1 \wedge \dots \wedge d\tilde{z}_n \wedge d\bar{\tilde{z}}_{n+1} \wedge \dots \wedge d\bar{\tilde{z}}_{2n} = \bigwedge_{j=1}^{2n} (dx_j + i\sqrt{d}\, dy_j) \;\in\; H^{2n}(A, \mathbb{Q}) \otimes_{\mathbb{Q}} K$$
  gives a $\mathbb{Q}$-basis $\tilde{w}_1 := \operatorname{Re}(\tilde{\Omega}_W),\; \tilde{w}_2 := \frac{1}{\sqrt{d}}\operatorname{Im}(\tilde{\Omega}_W)$ of $W_K \subset H^{2n}(A, \mathbb{Q})$, related to the unitary $\Omega_W$ by
  $$\tilde{\Omega}_W \;=\; \frac{d^{n/2}}{\sqrt{\delta(A)}}\, \Omega_W.$$

### Theorem 3.1 (Arithmetic Discriminant Obstruction to $\partial\mathrm{SP}^{n,n}$) `[PROVED / VERIFIED BY SYMPY]`
*Let $A$ be any Weil $2n$-fold ($n \ge 1$) over $K = \mathbb{Q}(\sqrt{-d})$ with discriminant $\delta(A) \in \mathbb{Q}_{>0}/N_{K/\mathbb{Q}}(K^\times)$. For any rational Weil-slice class $\alpha = M\omega_{\mathbb{Q}}^n + a \tilde{w}_1 + b \tilde{w}_2 \in H^{2n}(A, \mathbb{Q})$ ($M, a, b \in \mathbb{Q}$, $M > 0$), its unitary Weil norm satisfies*
$$\frac{\|c(\alpha)\|^2}{M^2} \;=\; \frac{d^{n-1}}{\delta(A)\, M^2}\,(b^2 + d a^2).$$
*Consequently:*
1. *(Exact Norm Criterion):* There exists a rational class $\alpha \in (\mathbb{Q}\omega_{\mathbb{Q}}^n \oplus W_K) \cap \partial\mathrm{SP}^{n,n}$ (i.e., $\|c(\alpha)\|/M = n!/2^{n-1}$) **if and only if** $\delta(A) \in N_{K/\mathbb{Q}}(K^\times)$.
2. *(Unconditional Strict Interiority for Non-Split Discriminants):* If $\delta(A) \notin N_{K/\mathbb{Q}}(K^\times)$, then **every** nonzero effective algebraic $n$-cycle $Z \in \mathrm{Eff}^n(A, \mathbb{Z})$ in the Weil slice satisfies the **strict** inequality
   $$\frac{\|c(Z)\|}{M(Z)} \;<\; \frac{n!}{2^{n-1}}.$$

*Proof.* Writing $a\tilde{w}_1 + b\tilde{w}_2 = \operatorname{Re}\!\left((a - i b/\sqrt{d})\tilde{\Omega}_W\right) = \operatorname{Re}\!\left(\frac{d^{n/2}}{\sqrt{\delta(A)}}(a - i b/\sqrt{d})\Omega_W\right)$ gives $\|c(\alpha)\|^2 = \frac{d^n}{\delta(A)}(a^2 + b^2/d) = \frac{d^{n-1}}{\delta(A)}(b^2 + d a^2)$. Setting $\|c(\alpha)\|^2/M^2 = (n!/2^{n-1})^2$ yields
$$\delta(A) \;=\; \left(\frac{2^{n-1}}{n!\, M}\right)^2 \cdot d^{n-1} \cdot (b^2 + d a^2).$$
Since every rational square, $d = N_{K/\mathbb{Q}}(\sqrt{-d})$, and $b^2 + d a^2 = N_{K/\mathbb{Q}}(b + a\sqrt{-d})$ lie in the multiplicative subgroup $N_{K/\mathbb{Q}}(K^\times) \subset \mathbb{Q}_{>0}$, a rational solution $(M, a, b)$ exists iff $\delta(A) \in N_{K/\mathbb{Q}}(K^\times)$. Conversely, if $\delta(A) = N_{K/\mathbb{Q}}(x + y\sqrt{-d})$, choosing $(b, a)$ appropriately solves the equation rationally. Verified symbolically in `work/r6_weil_calibration_face.py`. $\square$

### Remark 3.2 (Split-Discriminant Status for Generic Simple Weil $2n$-Folds, $n \ge 2$) `[OPEN]`
When $\delta(A_{\mathrm{gen}}) \in N_{K/\mathbb{Q}}(K^\times)$ (e.g. $\delta = 1$) and $n \ge 2$, rational classes on $\partial\mathrm{SP}^{n,n}$ **do** exist in $\mathrm{Hdg}^n(A_{\mathrm{gen}}, \mathbb{Q}) = \mathbb{Q}\omega^n \oplus W_K$. An effective cycle $Z = \sum m_i Z_i \in \mathrm{Eff}^n(A_{\mathrm{gen}}, \mathbb{Z})$ saturates $\partial\mathrm{SP}^{n,n}$ iff every irreducible component $Z_i$ satisfies $[Z_i] = M_i(\omega^n + \frac{n!}{2^{n-1}} w_1)$ and $\eta_n|_{Z_i} \equiv 0$.
- For $n = 2$, $\eta_2 = dz_3 \wedge dz_4 - dz_1 \wedge dz_2$ is a **holomorphic symplectic $2$-form** on $A_{\mathrm{gen}}$, so $Z_0$ must be a **complex Lagrangian surface** in $(A_{\mathrm{gen}}, \eta_2)$. If $Z_0$ is smooth, then $N_{Z_0/A_{\mathrm{gen}}} \cong \Omega^1_{Z_0}$, forcing $c(T_{Z_0}) c(T^*_{Z_0}) = 1$ and hence (`work/r6_weil_calibration_face.py`):
  $$c_2(Z_0) = [Z_0]^2 = 32 M_0^2, \qquad K_{Z_0}^2 = 2 c_2(Z_0) = 64 M_0^2, \qquad \chi(\mathcal{O}_{Z_0}) = 8 M_0^2.$$
  This satisfies Bogomolov–Miyaoka–Yau ($K^2 \le 3 c_2$) and does not violate Ran's Gauss-map finiteness ($\dim \mathcal{F}(\beta_*) = 3 \ge 2$). Thus whether a generic simple **split-discriminant** Weil $2n$-fold ($n \ge 2$) admits an $\eta_n$-null subvariety saturating $\partial\mathrm{SP}^{n,n}$ remains **`[OPEN]`**.

---

## 4. Unconditional Geometric Lower Bounds on Cancellation Complexity $M_{\min}(A, c w)$

Connecting directly to Round 5's effective cancellation function $M_{\min}(A, \alpha) = \min\{M \in \mathbb{N} : \alpha + M \omega^n \in \mathrm{Eff}^n(A, \mathbb{Z})\}$, Round 5 Theorem 2.1 and Theorem 3.1 above yield:

### Corollary 4.1 (Exact $\mathrm{SP}^{n,n}$ Lower Bounds on $M_{\min}(A, c w)$) `[PROVED / VERIFIED BY SYMPY]`
*Let $A$ be a Weil $2n$-fold with polarization $\omega$ and let $w \in W_K$ have unit unitary norm ($\langle w, w \rangle = (-1)^n 2^{2n-1}$). Then for every $c \neq 0$:*
$$M_{\min}(A, c w) \;\ge\; \kappa_{\mathrm{SP}}(n)\,|c|, \qquad \kappa_{\mathrm{SP}}(n) := \frac{2^{n-1}}{n!},$$
*with **strict inequality** $M_{\min}(A, c w) > \kappa_{\mathrm{SP}}(n)\,|c|$ (hence $M_{\min} \ge \lfloor \kappa_{\mathrm{SP}}(n)|c| \rfloor + 1$) whenever $n = 1$ ($A$ simple) or $\delta(A) \notin N_{K/\mathbb{Q}}(K^\times)$ (any $n \ge 1$). In the rational Weil basis $\tilde{w}_1, \tilde{w}_2$, for $\alpha = a\tilde{w}_1 + b\tilde{w}_2$:*
$$M_{\min}(A, a\tilde{w}_1 + b\tilde{w}_2) \;\ge\; \frac{2^{n-1}}{n!} \sqrt{\frac{d^{n-1}}{\delta(A)}\,(b^2 + d a^2)} \qquad (\text{strict if } \delta(A) \notin N_{K/\mathbb{Q}}(K^\times)).$$

| Dimension | $\kappa_{\mathrm{WP}}(n) = \frac{1}{n!}$ | $\kappa_{\mathrm{Kleiman}}(n)$ | $\kappa_{\mathrm{SP}}(n) = \frac{2^{n-1}}{n!}$ | Gain over $\mathrm{WP}$ | Strict Interiority Status on $A_{\mathrm{gen}}$ |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **$n = 1$** (2-fold) | $1$ | $1$ | **$1$** | $1\times$ | **Strict (`[PROVED]`)** for all simple $A_{\mathrm{gen}}$ |
| **$n = 2$** (Weil 4-fold) | $1/2 = 0.5000$ | $0$ (NONE) | **$1$** | $2\times$ | **Strict (`[PROVED]`)** if $\delta \notin N_{K/\mathbb{Q}}(K^\times)$; split `[OPEN]` |
| **$n = 3$** (Weil 6-fold) | $1/6 \approx 0.1667$ | $\frac{\sqrt{10}}{15} \approx 0.2108$ | **$2/3 \approx 0.6667$** | $4\times$ ($3.16\times$ Kleiman) | **Strict (`[PROVED]`)** if $\delta \notin N_{K/\mathbb{Q}}(K^\times)$; split `[OPEN]` |
| **$n = 4$** (Weil 8-fold) | $1/24 \approx 0.0417$ | $0$ (NONE) | **$1/3 \approx 0.3333$** | $8\times$ | **Strict (`[PROVED]`)** if $\delta \notin N_{K/\mathbb{Q}}(K^\times)$; split `[OPEN]` |

**Concrete Non-Split Example (`work/r6_weil_calibration_face.py`):** For $K = \mathbb{Q}(i)$ ($d = 1$) and $\delta(A) = 3 \notin N_{\mathbb{Q}(i)/\mathbb{Q}}(\mathbb{Q}(i)^\times)$ ($v_3(3) = 1$ is odd), on a Weil 6-fold ($n = 3$), $M_{\min}(A, \tilde{w}_1) > \frac{2\sqrt{3}}{9} \approx 0.3849 \implies M_{\min} \ge 1$, and $M_{\min}(A, 3\tilde{w}_1) > \frac{2\sqrt{3}}{3} \approx 1.1547 \implies M_{\min} \ge 2$ unconditionally.

---

## 5. Strategic Synthesis

1. **Why $\beta_*$ Cannot Enforce $\mathrm{SU}(n)$ Rigidity:** Because $\beta_* = n! \frac{i^{n^2}}{2^n} \eta_n \wedge \overline{\eta_n}$ is rank-$1$, its zero locus $\mathcal{F}(\beta_*)$ is a **complex hypersurface** ($\det(L) = \zeta_n$ plus $\mathcal{F}_{\mathrm{deg}}$), not a compact totally real submanifold. Any future geometric rigidity theorem on split-discriminant Weil $2n$-folds ($n \ge 2$) must either (i) obstruct $\eta_n$-null subvarieties globally (e.g. complex Lagrangian surfaces in simple abelian $4$-folds), or (ii) use higher-rank $\mathrm{WP}^{n,n}$ witnesses beyond $\beta_*$.
2. **Sharp Separation of Analytic vs. Arithmetic Obstructions:** Smooth strongly positive currents saturate $\partial\mathrm{SP}^{n,n}$ on **every** Weil $2n$-fold, whereas rational cohomology classes — and hence effective algebraic cycles — are **unconditionally barred** from $\partial\mathrm{SP}^{n,n}$ on every non-split discriminant Weil $2n$-fold ($\delta(A) \notin N_{K/\mathbb{Q}}(K^\times)$), yielding strict cancellation lower bounds $M_{\min}(A, cw) > \frac{2^{n-1}}{n!}|c|$ across all dimensions $n \ge 1$.
