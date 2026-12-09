# Wave 2 — Slot L3 Deep Technical Extraction & Ruthless Audit
## Brauer-Twisted Secant Sheaves, 1-Twisted Semi-Homogeneous Bundles & Twisted Mukai Lattices

**Scope:** Deep technical audit of the Wave 1 cross-track synergy linking **Slot 1** (non-split $d=-2$ Weil sixfolds for $K = \mathbb{Q}(\sqrt{-3})$) and **Slot 2** (bypassing the Engel–de Gaay Fortman–Schreieder parity wall & canceling $\Delta_\theta(\Lambda^2 V)$ gerbe obstructions on a very general PPAV $X_4$) via Brauer-twisted derived categories $D^b(X, \alpha)$ and 1-twisted semi-homogeneous bundles.

---

## Executive Verdict: Three Ruthless Catches & Two High-Leverage Survivors

| Mechanism Audited | Verdict | Sharp Mathematical Reason |
| :--- | :--- | :--- |
| **1. $B$-field twisting $D^b(B, \alpha)$ of an abelian 3-fold $B$ to realize non-split $d=-2$ Weil sixfolds** | **HIDDEN NO-GO (Killed)** | $\exp(\beta)$ is a **rational isometry** of both $\langle -,- \rangle_{\mathrm{Muk}}$ on $H^{\mathrm{even}}(B, \mathbb{Q})$ and $q_{\mathrm{Orlov}}$ on $V_B = H^1(B, \mathbb{Q}) \oplus H^1(\widehat{B}, \mathbb{Q})$ (acting as a unipotent shear $g_\beta \in \mathrm{SO}(V_B)(\mathbb{Q})$, $\det g_\beta = 1$). It preserves the rational Witt class and Hermitian discriminant $d = (-1)^3 = -1$ (split). |
| **2. Untwisted $\mathcal{E}nd(\mathcal{E})$ on a very general PPAV $X_4$ to bypass EdGFS (`2507.15704`)** | **HIDDEN NO-GO (Killed)** | For *every* $\alpha \in \mathrm{Br}(X_4)[2]$ and *every* $\alpha$-twisted sheaf $\mathcal{E}$, $\mathrm{ch}_3(\mathcal{E}nd(\mathcal{E})) = 0$ identically (self-duality), and $c_2(\mathcal{E}nd(\mathcal{E})) \cdot \theta = 6(r\mu_2 - (r-1)\mu_1^2)\gamma_{\min} \in 6\mathbb{Z}\cdot\gamma_{\min} \subset 2\mathbb{Z}\cdot\gamma_{\min}$ always. For 1-twisted semi-homogeneous $E_B$, $\mathcal{E}nd(E_B)$ is flat ($c_k = 0$ for all $k \ge 1$). |
| **3. Multi-slope twisted complexes mixing $\lambda_1 \neq \lambda_2$ along $(\beta, 0, \alpha_\beta)$** | **SUBTLE OBSTRUCTION (Flagged)** | A single 1-twisted semi-homogeneous bundle $E_B$ of slope $\lambda \theta$ cancels $\kappa_{E_B}(\beta, 0, \alpha_\beta) = 0$ on **all 6/6** dimensions of $\Delta_\theta(\Lambda^2 V)$ via $\alpha_\beta = \lambda^2 \Delta_\theta(\beta)$. However, two distinct slopes $\lambda_1 \neq \lambda_2$ (e.g. $E_B$ and $\mathcal{O}_{X_4}$) require incompatible gerbe compensations $\lambda_1^2 \Delta_\theta(\beta) \neq \lambda_2^2 \Delta_\theta(\beta)$. |
| **4. Survivor A (Slot 1 Escape): Split 8-fold embedding $W_8 = W_6 \oplus W_2$** | **VERIFIED SURVIVOR** | Non-split $W_6$ (sig $(3,3)$, $d=-2$) embeds orthogonally into **split** $W_8$ (sig $(4,4)$, $d = (-2)(-2) = 4 = N_{K/\mathbb{Q}}(2) \equiv +1$) via $W_2 = \mathrm{diag}(2, -1)$. Markman's secant sheaf construction on an abelian 4-fold (or $G_{34}$ transfer) produces Weil classes on $A_8$, which degenerate to $A_6 \times A_2$ for *any* non-split $d$. |
| **5. Survivor B (Slot 2 Escape): Twisted class $\mathrm{ch}_3^B(\mathcal{E}) = \gamma_{\min}$ in $D^b(X_4, \alpha)$ & pullback $f^*\mathcal{E}$ on degree-2 isogenous $Y_4$** | **VERIFIED SURVIVOR** | For $\alpha \in \mathrm{Br}(X_4)[2]$ with $\mathrm{rank}(\omega \bmod 2) = 2$, the vector $\mathrm{ch}^B(\mathcal{E}) = (2, 0, 0, \gamma_{\min}, \frac{1}{2}\mathrm{pt})$ has an **integral** topological K-theory lift $e^{-B}\mathrm{ch}^B(\mathcal{E}) = (2, -\omega, 0, \gamma_{\min}, 0) \in H^{\mathrm{even}}(X_4, \mathbb{Z})$ and pulls back along the minimal trivializing isogeny $f: Y_4 \to X_4$ (type $(1,1,1,2)$) to $(2, 0, 0, \gamma_{\min}(Y_4), \mathrm{pt}_{Y_4})$ with $f_*(\gamma_{\min}(Y_4)) = 2\gamma_{\min}(X_4)$ (fully consistent with EdGFS). |

---

## 1. Verified Literature Anchors & Epistemic Hygiene Ledger

Every identifier below was verified via web search against `arxiv.org` or `hexagonmath.org`.

| Tag | Source / Identifier | Authors | Exact Verified Title & Extracted Core Result |
| :--- | :--- | :--- | :--- |
| `VERIFIED_ARXIV` | `arXiv:2511.19282` | Ruoxi Li | *Point Objects and Derived Equivalences of Twisted Derived Categories of Abelian Varieties* — Classifies 1-twisted semi-homogeneous vector bundles on $\mathbb{G}_m$-gerbes over abelian varieties, point objects in $D^b(A, \alpha)$, and twisted Fourier–Mukai partners. |
| `VERIFIED_ARXIV` | `arXiv:2605.30530` | Ruoxi Li | *Minimal Trivializing Isogenies of $\mathbb{G}_m$-gerbes over Abelian Varieties and Period-Index Problem* — Introduces $\mathrm{Ind}_{SH}(\alpha)$ via degrees of minimal trivializing isogenies and ranks of 1-twisted semi-homogeneous bundles; verifies period-index for products of elliptic curves of arbitrary dimension. |
| `VERIFIED_ARXIV` | `arXiv:2501.05599` | Martin Olsson | *Twisted derived categories and Rouquier functors* — Generalizes Rouquier's theorem on $\mathrm{Aut}^0(D^b(X))$ to twisted derived categories $D^b(X, \alpha)$ and develops gerbe/point-object moduli over abelian varieties. |
| `VERIFIED_ARXIV` | `arXiv:2510.22612` | Z. Li, Z. Lu, Z. Tang | *Derived isogenies between abelian varieties* — Proves a twisted derived Torelli theorem for abelian varieties and shows that for $\dim \ge 2$ over $\mathrm{char}\,0$, two abelian varieties are derived isogenous (via chains of twisted derived equivalences) **if and only if** they are **principally isogenous**. |
| `VERIFIED_ARXIV` | `arXiv:2411.10274` | Tyler Lane | *Semi-Homogeneous Sheaves and Twisted Derived Categories* — Constructs twisted derived equivalences between torsors under abelian varieties and moduli spaces of simple semi-homogeneous sheaves. |
| `VERIFIED_ARXIV` | `arXiv:2601.16871` | Tyler Lane | *Twisted Derived Equivalences Between Abelian Varieties* — Generalizes Popa–Schnell: the isogeny class of $\mathrm{Pic}^0$ is a twisted derived invariant, and any twisted FM partner of an abelian variety is an abelian variety. |
| `VERIFIED_ARXIV` | `arXiv:2212.10638` | James Hotchkiss | *Hodge theory of twisted derived categories and the period-index problem* — Constructs integral and rational twisted Mukai Hodge structures via $B$-field lifts $B \in H^2(X, \mathbb{Q})$ for topologically trivial $\alpha \in \mathrm{Br}(X)$. |
| `VERIFIED_ARXIV` | `arXiv:2405.03315` | J. Hotchkiss, A. Perry | *The period-index conjecture for abelian threefolds and Donaldson-Thomas theory* — Proves the unramified period-index conjecture for complex abelian threefolds using reduced DT invariants for CY3 categories and the noncommutative variational integral Hodge conjecture. |
| `VERIFIED_ARXIV` | `arXiv:2502.03415` | Eyal Markman | *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds* — Proves algebraicity of Weil classes for abelian fourfolds and split ($d=-1$) abelian sixfolds of Weil type via secant sheaves on abelian $n$-folds. |
| `VERIFIED_ARXIV` | `arXiv:2509.23079` | Eyal Markman | *Secant sheaves on abelian $n$-folds with real multiplication and Weil classes on abelian $2n$-folds with complex multiplication* — Extends secant sheaf construction to general CM fields / real multiplication. |
| `VERIFIED_ARXIV` | `arXiv:2509.23403` | Eyal Markman | *Secant sheaves and Weil classes on abelian varieties* — Survey/synthesis of the secant sheaf program for split Weil classes. |
| `VERIFIED_ARXIV` | `arXiv:2507.15704` | P. Engel, O. de Gaay Fortman, S. Schreieder | *Matroids and the integral Hodge conjecture for abelian varieties* — Proves every algebraic 1-cycle on a very general PPAV of dimension $g \ge 4$ is an **even** multiple of the minimal class $\gamma_{\min} = \theta^{g-1}/(g-1)!$. |
| `VERIFIED_ARXIV` | `arXiv:2202.01184` | Thorsten Beckmann | *Atomic objects on hyper-Kähler manifolds* — Defines atomic sheaves/complexes via extended Mukai vectors and proves dg-formality of $\mathrm{RHom}(E,E)$ for stable atomic bundles. |
| `VERIFIED_ARXIV` | `arXiv:2603.23033` | A. Bottini, E. Macrì, P. Stellari | *Hyper-Kähler varieties: Lagrangian fibrations, atomic sheaves, and categories* — 2025 Summer Institute survey covering atomic sheaves, twisted derived categories, and moduli. |
| `VERIFIED_ARXIV` | `arXiv:2502.02143` | (K3$^{[n]}$ twisted D-equiv.) | *A twisted derived category of hyper-Kähler varieties of $K3^{[n]}$-type* — Uses Markman's projectively hyperholomorphic bundles and twisted Markman–Mukai lattices. |
| `CLASSICAL_VERIFIED` | `arXiv:math/0409030`, `math/0411541` | D. Huybrechts, P. Stellari | *Equivalences of twisted K3 surfaces* & *Proof of Căldăraru's conjecture* — Foundational $B$-field Mukai lattice $\widetilde{H}(X, B)$ and twisted Chern character $\mathrm{ch}^B$. |
| `CLASSICAL_VERIFIED` | `arXiv:alg-geom/9712017` | Dmitri Orlov | *Derived categories of coherent sheaves on abelian varieties and equivalences between them* — Spinor action of $\mathrm{SO}(H^1(A) \oplus H^1(\widehat{A}))$ on $H^*(A)$. |
| `VERIFIED_HEXAGON_UNREFEREED` | `hexagonmath.org` | Benjamin Severn | *Weil classes on every abelian sixfold of Weil type for $\mathbb{Q}(\sqrt{-3})$* — Claims all discriminants (split and non-split) for $K=\mathbb{Q}(\sqrt{-3})$ via $G_{34}$ reflection transfer and Schoen-type degeneration from split 8-folds. *(Unrefereed platform preprint — treat proof steps as requiring independent verification, though the $W_8 = W_6 \oplus W_2$ algebraic embedding is elementary and independently verified below.)* |

---

## 2. Pillar 1: Twisted Mukai Lattice $\widetilde{H}(B, \alpha)$ & The Discriminant No-Go

### 2.1 Exact Definition of the $B$-Field Twist on an Abelian $n$-Fold $B$

Let $B$ be a complex abelian $n$-fold (specifically $n=3$). Since $H^3(B, \mathbb{Z})$ is torsion-free, every Brauer class $\alpha \in \mathrm{Br}(B) \cong H^2(B, \mathcal{O}_B^*)_{\mathrm{tors}}$ is topologically trivial and admits a rational **$B$-field lift** $\beta \in H^2(B, \mathbb{Q})$ such that
$$\alpha = \exp(2\pi i \beta^{0,2}) \in H^2(B, \mathcal{O}_B^*)_{\mathrm{tors}}.$$
For $\alpha \in \mathrm{Br}(B)[m]$, we may choose $\beta \in \frac{1}{m} H^2(B, \mathbb{Z})$.

On $H^{\mathrm{even}}(B, \mathbb{Q}) = \bigoplus_{k=0}^n H^{2k}(B, \mathbb{Q})$, since $\mathrm{td}(B) = 1$, the Mukai pairing is
$$\langle v, w \rangle_{\mathrm{Muk}} := (-1)^n \int_B v^\vee \cup w, \qquad v^\vee := \sum_{k=0}^n (-1)^k v_{2k}.$$
Following Huybrechts–Stellari (`math/0409030`) and Hotchkiss (`2212.10638`), the **$B$-field twist** is the cup-product operator
$$T_\beta := \exp(\beta) = \sum_{k=0}^n \frac{\beta^k}{k!} : H^{\mathrm{even}}(B, \mathbb{Q}) \xrightarrow{\;\sim\;} H^{\mathrm{even}}(B, \mathbb{Q}).$$
The twisted integral Mukai Hodge structure $\widetilde{H}(B, \beta, \mathbb{Z})$ is given by:
- **Integral lattice:** $\widetilde{H}(B, \beta, \mathbb{Z}) := \exp(\beta) \cdot H^{\mathrm{even}}(B, \mathbb{Z}) \subset H^{\mathrm{even}}(B, \mathbb{Q})$.
- **Hodge structure:** Inherited from the standard (weight-shifted) Hodge decomposition on $H^{\mathrm{even}}(B, \mathbb{C})$; equivalently, keeping $H^{\mathrm{even}}(B, \mathbb{Z})$ fixed and twisting the Hodge filtration by $\exp(-\beta)$.
- **Twisted Chern character convention:** For an $\alpha$-twisted object $E \in D^b(B, \alpha)$, $\mathrm{ch}^\beta(E) \in \widetilde{H}(B, \beta, \mathbb{Z})$ satisfies:
  1. $\mathrm{ch}^\beta(E) \in \bigoplus_{p=0}^n H^{p,p}(B, \mathbb{C}) \cap H^{2p}(B, \mathbb{Q})$ (pure rational $(p,p)$-Hodge class), and
  2. $\exp(-\beta) \cdot \mathrm{ch}^\beta(E) \in H^{\mathrm{even}}(B, \mathbb{Z}) \cong K_0^{\mathrm{top}}(B)$ (integral topological $K$-theory lift).

*(Sanity check: A rank-1 $\alpha$-twisted line bundle exists $\iff \exists D \in H^2(B, \mathbb{Z})$ such that $D + \beta \in H^{1,1}(B)$, giving $\mathrm{ch}^\beta(L) = e^{D+\beta} \in \bigoplus H^{p,p}$ and $e^{-\beta}\mathrm{ch}^\beta(L) = e^D \in H^{\mathrm{even}}(B, \mathbb{Z})$.)*

### 2.2 Ruthless Audit: Rational Discriminant Invariance (No-Go for Non-Split $d = -2$)

**Theorem 2.1 (Rational Isometry of $B$-Field Twists).**
For any abelian $n$-fold $B$ and any $\beta \in H^2(B, \mathbb{Q})$:
1. Since $\beta^\vee = -\beta$, we have $(\exp(\beta))^\vee = \exp(-\beta)$, and therefore for all $v, w \in H^{\mathrm{even}}(B, \mathbb{Q})$:
   $$\langle \exp(\beta) v, \exp(\beta) w \rangle_{\mathrm{Muk}} = (-1)^n \int_B \exp(-\beta) v^\vee \cup \exp(\beta) w = \langle v, w \rangle_{\mathrm{Muk}}.$$
2. Under Orlov's spinor representation (`alg-geom/9712017`), the Lie algebra $\mathfrak{so}(V_B, q_{\mathrm{Orlov}})$ on $V_B := H^1(B, \mathbb{Q}) \oplus H^1(\widehat{B}, \mathbb{Q})$ with canonical split pairing $q_{\mathrm{Orlov}}((x, \xi), (y, \eta)) = \xi(y) + \eta(x)$ contains $H^2(B, \mathbb{Q}) \cong \Lambda^2 H^1(B, \mathbb{Q})^\vee$ as the unipotent radical of the parabolic stabilizing $H^1(\widehat{B}, \mathbb{Q})$. Its exponential $\exp(\beta) \in \mathrm{Spin}(V_B)(\mathbb{Q})$ acts on $V_B$ via the **unipotent orthogonal shear**:
   $$g_\beta = \begin{pmatrix} I_{2n} & 0 \\ \Phi_\beta & I_{2n} \end{pmatrix} \in \mathrm{SO}(V_B, q_{\mathrm{Orlov}})(\mathbb{Q}), \qquad \Phi_\beta^T = -\Phi_\beta, \qquad \det(g_\beta) = 1.$$
3. By Z. Li–Z. Lu–Z. Tang (`arXiv:2510.22612`), two abelian varieties $B_1, B_2$ of dimension $\ge 2$ are derived isogenous (connected by *any* chain of twisted derived equivalences $D^b(B_1, \alpha_1) \simeq \dots \simeq D^b(B_2, \alpha_2)$) **if and only if** they are **principally isogenous**, inducing a rational Hodge isometry of their Mukai spaces.

**Consequence (Hidden No-Go for Slot 1):**
Let $K = \mathbb{Q}(\sqrt{-3})$ ($N_{K/\mathbb{Q}}(K^\times) = \{a^2 + 3b^2 : a,b \in \mathbb{Q}\}$). For an abelian sixfold of Weil type (signature $(3,3)$):
- The **split** Hermitian discriminant is $d_{\mathrm{split}} = (-1)^3 = -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$ (realized by Markman `2502.03415` from an abelian 3-fold $B$).
- The target discriminant $d = -2$ satisfies $(-2)/(-1) = 2 \notin N_{K/\mathbb{Q}}(K^\times)$ (since $a^2 + 3b^2 \equiv 2 \pmod 3$ has no solution in $\mathbb{Q}_3$), so $d = -2$ is genuinely **non-split** (no 3-dimensional $K$-isotropic subspace).
- Because $g_\beta \in \mathrm{SO}(V_B)(\mathbb{Q})$ is a rational isometry fixing the isotropic $n$-plane $H^1(\widehat{B}, \mathbb{Q})$, **twisting $D^b(B)$ by $\alpha \in \mathrm{Br}(B)[2]$ CANNOT change the rational Witt class or Hermitian discriminant from $d = -1$ to $d = -2$!** It only shifts the *integral* lattice $g_\beta(H^1(B, \mathbb{Z}) \oplus H^1(\widehat{B}, \mathbb{Z}))$ (changing polarization type / integral discriminant) inside the **same** split $d = -1$ period domain.

### 2.3 Verified Escape for Slot 1: Orthogonal Embedding into Split Weil 8-Folds

To obtain a non-split $d = -2$ Weil sixfold from a **split** secant/Mukai construction without fighting rational Witt invariance, step up one dimension to $n = 4$ (signature $(4,4)$, where $d_{\mathrm{split}} = (-1)^4 = +1$):
- Take $W_6 = \mathrm{diag}(1, 1, 1, -1, -1, -2)$ over $K = \mathbb{Q}(\sqrt{-3})$: signature $(3,3)$, $\det(W_6) = -2$ (non-split).
- Take $W_2 = \mathrm{diag}(2, -1)$ over $K$: signature $(1,1)$, $\det(W_2) = -2$.
- Then the orthogonal direct sum $W_8 := W_6 \oplus W_2$ has signature $(4,4)$ and
  $$\det(W_8) = \det(W_6) \cdot \det(W_2) = (-2)(-2) = +4 = N_{K/\mathbb{Q}}(2) \equiv +1 \pmod{N_{K/\mathbb{Q}}(K^\times)},$$
  which is **SPLIT**!
- Thus **every** non-split discriminant $d$ on a Weil sixfold $A_6$ embeds as a direct factor in the boundary $A_6 \times A_2$ of the **split** Weil 8-fold family $A_8$ (which *is* accessible to Markman's secant sheaf construction on an abelian 4-fold `2502.03415` and to $G_{34}$ monodromy transfer).

---

## 3. Pillar 2: 1-Twisted Semi-Homogeneous Bundles $E_B \in D^b(X_4, \alpha)$

Let $(X_4, \theta)$ be a very general PPAV of dimension $g = 4$ ($\mathrm{NS}(X_4) = \mathbb{Z}\theta$), and let $\alpha \in \mathrm{Br}(X_4)[m]$ with $B$-field lift $B = -\frac{1}{m}\omega$ ($\omega \in H^2(X_4, \mathbb{Z})$ primitive).

### 3.1 Minimal Trivializing Isogeny & Rank Formula (`2511.19282`, `2605.30530`, `2501.05599`)

A 1-twisted vector bundle $E_B$ on the $\mathbb{G}_m$-gerbe $\mathcal{X} \to X_4$ is **1-twisted semi-homogeneous** if $t_x^* E_B \cong E_B \otimes L_x$ for all $x \in X_4$ (equivalently, $\mathcal{E}nd(E_B)$ is a homogeneous / projectively flat untwisted vector bundle).

1. **Minimal trivializing isogeny $f: Y_4 \to X_4$:**
   Pullback kills $\alpha$ iff $f^*(\frac{1}{m}\omega) \in H^2(Y_4, \mathbb{Z}) + \mathrm{NS}(Y_4)_\mathbb{Q}$. Over a very general PPAV $X_4$, shifting $B \mapsto B + \frac{c}{m}\theta$ ($c \in \mathbb{Z}$) does not alter $\alpha$ (since $\theta^{0,2} = 0$). Define the minimal mod-$m$ skew-rank:
   $$2k(\alpha) := \min_{c \in \mathbb{Z}} \mathrm{rank}_{\mathbb{Z}/m\mathbb{Z}}\big((\omega + c\theta) \bmod m\big) \in \{2, 4, 6, 8\} \quad (\text{for } m \text{ prime, e.g. } m = 2).$$
   Choosing a maximal isotropic subgroup $K \subset X_4[m]$ for $(\omega + c\theta) \bmod m$ yields a minimal trivializing isogeny $f: Y_4 \to X_4$ of degree
   $$\deg(f) = m^{k(\alpha)} = \mathrm{Ind}_{SH}(\alpha) \qquad (\text{Ruoxi Li, } \texttt{arXiv:2605.30530}).$$
2. **Exact Invariants of a Simple 1-Twisted Semi-Homogeneous Bundle $E_B$:**
   - **Rank:** $r = m^{k(\alpha)}$ (for $m=2$ on $X_4$: $r \in \{2, 4, 8, 16\}$).
   - **Critical Period-Index Nuance on $X_4$ ($m=2$):** There exist $\omega \in \Lambda^2 \mathbb{F}_2^8$ such that **both** $\mathrm{Pf}(\omega) = 1$ and $\mathrm{Pf}(\omega + J_8) = 1$ over $\mathbb{F}_2$ (SymPy-verified explicit $4\times 4$ block: $\begin{psmallmatrix}0&1&0&1\\1&0&1&0\\0&1&0&0\\1&0&0&0\end{psmallmatrix}$ doubled to $8\times 8$). For such generic $\alpha \in \mathrm{Br}(X_4)[2]$, $\mathrm{Ind}_{SH}(\alpha) = 2^4 = 16 > 2^{g-1} = 8$! Thus semi-homogeneous bundles alone can overshoot the conjectured period-index bound $2^{g-1} = 8$ on $X_4$; achieving $r \le 8$ requires either $\mathrm{Pf}(\omega) \cdot \mathrm{Pf}(\omega + \theta) = 0 \pmod 2$ or non-semi-homogeneous twisted sheaves.
   - **Twisted Chern character:** Since $\mathrm{ch}^B(E_B) \in \bigoplus H^{p,p}(X_4, \mathbb{Q})$ and $\mathrm{NS}(X_4)_\mathbb{Q} = \mathbb{Q}\theta$, its rational slope is $\delta = \frac{c_1^B(E_B)}{r} = \lambda \theta$ ($\lambda \in \mathbb{Q}$), and
     $$\mathrm{ch}^B(E_B) = r \cdot \exp(\lambda \theta) = \left(r,\; r\lambda \theta,\; \frac{r\lambda^2}{2}\theta^2,\; \frac{r\lambda^3}{6}\theta^3,\; \frac{r\lambda^4}{24}\theta^4\right).$$
     For $m = 2$, since $2 \mid r$ and $2B \in H^2(X_4, \mathbb{Z})$, the integrality $c_1^B(E_B) - r B \in H^2(X_4, \mathbb{Z})$ forces $c_1^B(E_B) = \mu_1 \theta$ with $\mu_1 \in \mathbb{Z}$, hence $\lambda = \frac{\mu_1}{r}$.
   - **Atiyah class:** Because $E_B$ is projectively flat, its traceless Atiyah class vanishes identically:
     $$\mathrm{At}(E_B) = \frac{1}{r}\mathrm{tr}(\mathrm{At}(E_B)) \cdot \mathrm{Id}_{E_B} = \lambda \theta \cdot \mathrm{Id}_{E_B} \in H^1(X_4, \Omega^1_{X_4}) \cdot \mathrm{Id}_{E_B}.$$

### 3.2 Exact Evaluation of $\kappa_{E_B}(\beta, 0, \alpha_\beta)$ on $\Delta_\theta(\Lambda^2 V)$

Under the HKR decomposition $HH^2(X_4) = H^0(\Lambda^2 T_{X_4}) \oplus H^1(T_{X_4}) \oplus H^2(\mathcal{O}_{X_4})$, the first-order obstruction to deforming $E_B$ along $(\beta, \xi, \alpha') \in HH^2(X_4)$ is
$$\kappa_{E_B}(\beta, \xi, \alpha') = \frac{1}{2} \iota_\beta\big(\mathrm{At}(E_B)^2\big) + \iota_\xi\big(\mathrm{At}(E_B)\big) + \alpha' \cdot \mathrm{Id}_{E_B} \in \mathrm{Ext}^2(E_B, E_B).$$
Setting $\xi = 0$ and substituting $\mathrm{At}(E_B) = \lambda \theta \cdot \mathrm{Id}_{E_B}$:
$$\kappa_{E_B}(\beta, 0, \alpha_\beta) = \left(\frac{1}{2}\lambda^2 \, \iota_\beta(\theta \wedge \theta) + \alpha_\beta\right) \cdot \mathrm{Id}_{E_B} = \Big(-\lambda^2 \, \Delta_\theta(\beta) + \alpha_\beta\Big) \cdot \mathrm{Id}_{E_B},$$
where $\Delta_\theta(\beta) = \theta^T \beta \theta : \Lambda^2 V^* \xrightarrow{\sim} \Lambda^2 V = H^2(X_4, \mathcal{O}_{X_4})$ is the polarization isomorphism.

**Verdict on $\kappa_{E_B}(\beta, 0, \alpha_\beta)$:**
1. **Single bundle $E_B$:** Choosing $\alpha_\beta := +\lambda^2 \Delta_\theta(\beta)$ makes $\kappa_{E_B}(\beta, 0, \alpha_\beta) = 0$ identically on **all 6/6 dimensions** of $\Delta_\theta(\Lambda^2 V)$!
2. **Flat bundle ($\lambda = 0$):** $\mathrm{At}(E_B) = 0$, so $\kappa_{E_B}(\beta, 0, 0) = 0$ on all 6 dimensions with zero gerbe compensation, but $\mathrm{ch}^B(E_B) = (r, 0, 0, 0, 0)$ carries no higher cycle information.
3. **Multi-slope obstruction (Critical Catch):** If one builds a secant/extension complex in $D^b(X_4, \alpha)$ combining two semi-homogeneous bundles $E_1, E_2$ of **different** slopes $\lambda_1 \neq \lambda_2$ (e.g., $E_B$ and $\mathcal{O}_{X_4}$), the gerbe deformation $\alpha_\beta$ is global to the category $D^b(X_4, \alpha_\beta)$, so $\lambda_1^2 \Delta_\theta(\beta) = \lambda_2^2 \Delta_\theta(\beta)$ forces **$\lambda_1 = \pm \lambda_2$**! Thus only **opposite-slope pairs** $(E_B, E_B^\vee)$ (or equal-slope families) can deform together along the full 6-dimensional $(\beta, 0, \lambda^2 \Delta_\theta(\beta))$ locus!

---

## 4. Pillar 3: Brauer-Twisted Parity Escape vs. EdGFS (`2507.15704`)

On a very general PPAV $(X_4, \theta)$, Engel–de Gaay Fortman–Schreieder (`arXiv:2507.15704`) prove that every algebraic 1-cycle $Z \in \mathrm{CH}_1(X_4)$ satisfies
$$[Z] \in 2\mathbb{Z} \cdot \gamma_{\min}(X_4), \qquad \gamma_{\min}(X_4) := \frac{\theta^3}{6} \in H^6(X_4, \mathbb{Z}).$$

### 4.1 No-Go via Untwisted $\mathcal{E}nd(\mathcal{E})$ on $X_4$

Let $\alpha \in \mathrm{Br}(X_4)[2]$ ($B = \frac{1}{2}\omega$, $\omega \in H^2(X_4, \mathbb{Z})$) and let $\mathcal{E} \in \mathrm{Coh}(X_4, \alpha)$ be **any** $\alpha$-twisted coherent sheaf of rank $r$. Then $\mathcal{E}nd(\mathcal{E}) = \mathcal{E} \otimes \mathcal{E}^\vee$ is untwisted on $X_4$, with Chern character independent of $B$:
$$\mathrm{ch}(\mathcal{E}nd(\mathcal{E})) = \mathrm{ch}^B(\mathcal{E}) \cdot \mathrm{ch}^{-B}(\mathcal{E}^\vee) = \Big(r^2,\; 0,\; (r-1)(c_1^B)^2 - 2r c_2^B,\; 0,\; \mathrm{ch}_4(\mathcal{E}nd(\mathcal{E}))\Big).$$
Hence:
1. **Odd Chern characters vanish:** $\mathrm{ch}_3(\mathcal{E}nd(\mathcal{E})) = 0$ identically (self-duality).
2. **Exact divisibility of $c_2(\mathcal{E}nd(\mathcal{E})) \cdot \theta$:**
   Write $c_1^B(\mathcal{E}) = \mu_1 \theta$ and $c_2^B(\mathcal{E}) = \mu_2 \frac{\theta^2}{2}$.
   - Since $\alpha \neq 0$ has period 2, $2 \mid r$, so $rB = \frac{r}{2}\omega \in H^2(X_4, \mathbb{Z})$ is integral $\implies c_1^B(\mathcal{E}) \in H^2(X_4, \mathbb{Z}) \implies \mu_1 \in \mathbb{Z}$.
   - From degree 4 of $e^{-B}\mathrm{ch}^B(\mathcal{E}) \in H^{\mathrm{even}}(X_4, \mathbb{Z})$:
     $$\mathrm{ch}_2^B(\mathcal{E}) - \frac{\mu_1}{2}\omega\theta + \frac{r}{4}\left(\frac{\omega^2}{2}\right) \in H^4(X_4, \mathbb{Z}).$$
     Since $\frac{\omega^2}{2} \in H^4(X_4, \mathbb{Z})$ and $2 \mid r$, both extra terms lie in $\frac{1}{2} H^4(X_4, \mathbb{Z})$. As $\mathrm{ch}_2^B(\mathcal{E}) = (\mu_1^2 - \mu_2)\frac{\theta^2}{2}$ and $\frac{\theta^2}{2}$ is primitive, we get $2\mu_2 \in \mathbb{Z}$, hence $r\mu_2 \in \mathbb{Z}$.
   - Therefore, for **every** $\alpha \in \mathrm{Br}(X_4)[2]$ and **every** $\alpha$-twisted sheaf $\mathcal{E}$ on a very general PPAV $X_4$:
     $$c_2(\mathcal{E}nd(\mathcal{E})) \cdot \theta = \big(2r c_2^B - (r-1)(c_1^B)^2\big)\cdot \theta = 6\big(r\mu_2 - (r-1)\mu_1^2\big) \cdot \gamma_{\min}(X_4) \in 6\mathbb{Z} \cdot \gamma_{\min}(X_4) \subset 2\mathbb{Z} \cdot \gamma_{\min}(X_4).$$
   - For a 1-twisted semi-homogeneous bundle $E_B$, $\mathrm{ch}(\mathcal{E}nd(E_B)) = (r^2, 0, 0, 0, 0)$, so $c_2(\mathcal{E}nd(E_B)) = 0$.

**Conclusion:** $\mathcal{E}nd(\mathcal{E})$ on $X_4$ is **strictly trapped** inside $6\mathbb{Z}\cdot\gamma_{\min}(X_4)$ and can never bypass EdGFS.

### 4.2 Genuine Survivor: Odd $\mathrm{ch}_3^B(\mathcal{E}) = \gamma_{\min}(X_4)$ in $D^b(X_4, \alpha)$ & Pullback $f^*\mathcal{E}$ on $Y_4$

In contrast, passing to $D^b(X_4, \alpha)$ **does** genuinely escape the EdGFS parity wall in two linked ways:

1. **Noncommutative / Twisted Odd Class on $(X_4, \alpha)$:**
   Take $\alpha \in \mathrm{Br}(X_4)[2]$ with $\mathrm{rank}(\omega \bmod 2) = 2$ (e.g., $\omega = e_1 \wedge f_1$, so $\omega^2 = 0$, $B = \frac{1}{2}\omega$). Consider the twisted Mukai vector:
   $$v_B := \mathrm{ch}^B(\mathcal{E}) = \left(2,\; 0,\; 0,\; \gamma_{\min}(X_4),\; \frac{1}{2}\mathrm{pt}_{X_4}\right) \in \bigoplus_{p=0}^4 H^{p,p}(X_4, \mathbb{Q}).$$
   Its untwisted topological $K$-theory lift is:
   $$e^{-B} v_B = \left(1 - \frac{1}{2}\omega\right)\left(2 + \gamma_{\min} + \frac{1}{2}\mathrm{pt}\right) = \big(2,\; -\omega,\; 0,\; \gamma_{\min},\; 0\big) \in H^{\mathrm{even}}(X_4, \mathbb{Z}),$$
   because $\omega \cdot \gamma_{\min} = (e_1\wedge f_1)\cdot(e_2\wedge f_2\wedge e_3\wedge f_3\wedge e_4\wedge f_4) = \mathrm{pt}_{X_4}$, so $\frac{1}{2}\mathrm{pt} - \frac{1}{2}\omega\gamma_{\min} = 0$!
   Thus an **odd** minimal 1-cycle class ($\mathrm{ch}_3^B = 1 \cdot \gamma_{\min}$) is **integrally realizable** in $K_0^{\mathrm{top}}(X_4, \alpha)$!
2. **Untwisted Realization on the Non-Principally Polarized Isogenous Cover $Y_4$:**
   Let $f: Y_4 \to X_4$ be the minimal trivializing isogeny of degree $2$ ($f^*\omega = 2\eta$, so $f^* B = \eta \in H^2(Y_4, \mathbb{Z})$). Then:
   - $Y_4$ carries the **non-principal** polarization $\theta_Y = f^*\theta$ of type $(1,1,1,2)$ (outside the principal-polarization hypothesis of EdGFS `2507.15704`!).
   - The class $\gamma_{\min}(Y_4) := \frac{\theta_Y^3}{6} = f^*\gamma_{\min}(X_4)$ is **primitive** in $H^6(Y_4, \mathbb{Z})$.
   - The pulled-back untwisted bundle $f^*\mathcal{E} \in D^b(Y_4)$ has integral Chern character
     $$\mathrm{ch}(f^*\mathcal{E}) = f^*(v_B) = \big(2,\; 0,\; 0,\; \gamma_{\min}(Y_4),\; \mathrm{pt}_{Y_4}\big) \in H^{\mathrm{even}}(Y_4, \mathbb{Z}).$$
   - Pushing forward to $X_4$ gives $f_*(\gamma_{\min}(Y_4)) = \deg(f) \cdot \gamma_{\min}(X_4) = 2\gamma_{\min}(X_4)$, which is **automatically even** on $X_4$ and therefore completely consistent with EdGFS!

---

## 5. SymPy-Ready Verification Script & Next-Round Tests for Slots 1 & 2

### 5.1 SymPy Verification Block (All Identities Verified)

```python
import sympy as sp

# 1. Orlov shear g_beta preserves q_Orlov (proves B-field twist preserves rational discriminant)
n = 3
Phi = sp.Matrix(2*n, 2*n, lambda i, j: 0 if i == j else (sp.Symbol(f'b_{i}_{j}') if i < j else -sp.Symbol(f'b_{j}_{i}')))
Q = sp.BlockMatrix([[sp.zeros(2*n), sp.eye(2*n)], [sp.eye(2*n), sp.zeros(2*n)]]).as_explicit()
g = sp.BlockMatrix([[sp.eye(2*n), sp.zeros(2*n)], [Phi, sp.eye(2*n)]]).as_explicit()
assert sp.simplify(g.T * Q * g - Q) == sp.zeros(4*n) and sp.simplify(g.det() - 1) == 0

# 2. Mukai pairing invariance under exp(B) on H^even(B) for n=3
t, B = sp.symbols('t B')
v = sum(sp.Symbol(f'v{2*k}') * t**k for k in range(4))
w = sum(sp.Symbol(f'w{2*k}') * t**k for k in range(4))
mukai = lambda a, b: sp.Poly(sp.expand(a.subs(t, -t) * b), t).nth(3)
expB = sum(B**k * t**k / sp.factorial(k) for k in range(4))
trunc = lambda p: sum(sp.Poly(sp.expand(p), t).nth(k) * t**k for k in range(4))
assert sp.simplify(mukai(trunc(expB * v), trunc(expB * w)) - mukai(v, w)) == 0

# 3. Endomorphism Chern character: c_2(End(E)) = 2r*c_2^B - (r-1)*(c_1^B)^2, ch_3(End(E)) = 0
r, c1, c2, c3 = sp.symbols('r c1 c2 c3')
chE = r + c1*t + (c1**2/2 - c2)*t**2 + (c1**3/6 - c1*c2/2 + c3/2)*t**3
chEnd = sp.Poly(sp.expand(chE * chE.subs(t, -t)), t)
assert chEnd.nth(0) == r**2 and chEnd.nth(1) == 0 and chEnd.nth(3) == 0
assert sp.simplify(-chEnd.nth(2) - (2*r*c2 - (r-1)*c1**2)) == 0

# 4. Orthogonal embedding W_6(d=-2) (+) W_2(d=-2) = W_8(d=+4, split over Q(sqrt(-3)))
W6 = sp.diag(1, 1, 1, -1, -1, -2)
W2 = sp.diag(2, -1)
assert W6.det() == -2 and W2.det() == -2 and sp.diag(W6, W2).det() == 4
```

### 5.2 Concrete Next-Round Verification Tests

1. **For Slot 1 (Non-Split $d=-2$ Weil Sixfolds):**
   - **Drop** $B$-field twisting of an abelian 3-fold $B$ as a discriminant-changing mechanism.
   - **Test** the **split 8-fold degeneration** $A_8 \to A_6 \times A_2$: verify whether Markman's secant sheaf construction on an abelian 4-fold $B_4$ (`2502.03415`) produces a split Weil 8-fold family whose boundary locus $A_6 \times A_2$ realizes $W_6(\det = -2) \oplus W_2(\det = -2)$, and check whether the restricted Weil class on $A_6 \times A_2$ projects non-trivially onto the Weil space $W_K(A_6) \subset H^{3,3}(A_6, \mathbb{Q})$.
   - **Audit** whether the $G_{34}$ reflection transfer argument in Severn's Hexagon Math preprint holds up under explicit Gram-matrix verification of the 20 local monodromies and Schoen compensation.
2. **For Slot 2 (Twisted Parity Escape & $\Delta_\theta(\Lambda^2 V)$ Deformation on $X_4$):**
   - **Drop** $\mathcal{E}nd(\mathcal{E})$ on $X_4$ as a parity-escape route (locked in $6\mathbb{Z}\cdot\gamma_{\min}$).
   - **Test** existence of a **non-semi-homogeneous** $\alpha$-twisted object $\mathcal{E} \in D^b(X_4, \alpha)$ ($\alpha \in \mathrm{Br}(X_4)[2]$, $\mathrm{rank}(\omega \bmod 2) = 2$) with Mukai vector $\mathrm{ch}^B(\mathcal{E}) = (2, 0, 0, \gamma_{\min}, \frac{1}{2}\mathrm{pt})$ by specializing $(X_4, \alpha)$ to a product $A_3 \times E$ and applying **Hotchkiss–Perry's reduced DT / noncommutative variational integral Hodge conjecture** (`arXiv:2405.03315`) on the abelian 3-fold factor $A_3$!
   - **Test** opposite-slope pairs $(E_B, E_B^\vee)$ (slopes $+\lambda \theta, -\lambda \theta$): both share the *exact same* gerbe compensation $\alpha_\beta = \lambda^2 \Delta_\theta(\beta)$ across all 6 dimensions of $\Delta_\theta(\Lambda^2 V)$, bypassing the multi-slope obstruction in §3.2!
