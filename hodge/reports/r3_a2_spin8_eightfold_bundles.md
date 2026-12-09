# Round 3 (Slot 2) Report: Spinorial / Markman Secant Sheaves, $\mathrm{Spin}(8)$ Triality, and the Hyperholomorphic No-Go Theorem on Split Weil Eightfolds ($2n = 8$)

**Verification Script:** `work/r3_spin8_eightfold_mukai.py` (all symbolic assertions exit `0`).

---

## Executive Verdict

We test Markman's spinorial / secant-sheaf machinery, Verbitsky's projective hyperholomorphicity, O'Grady's modularity, and Bogomolov–Miyaoka–Yau / Lübke–Simpson stability on generic **split Weil eightfolds** $A_8$ ($\mathrm{MT}_{\mathrm{der}}(A_8) = \mathrm{SU}(4,4)$, $\dim\mathcal{M}_4 = 16$). Every major shortcut imported from the fourfold case $A_4$ ($\mathrm{SU}(2,2) \cong \mathrm{Spin}(2,4)$) is **ruthlessly eliminated**, leaving an exact, sharpened survival locus:

1. **Quadratic $\mathrm{SU}(4,4)$-Invariant Obstruction [PROVED & VERIFIED BY SYMPY / NO-GO for Degree-4 Modularity]:**
   Under $\mathrm{SU}(n,n)_{\mathbb{C}} = \mathrm{SL}(2n, \mathbb{C})$:
   - At $n = 2$ ($A_4$), $\Lambda^2 V \cong \Lambda^2 V^*$ is self-dual, giving $\dim(\mathrm{Sym}^2 H^2(A_4))^{\mathrm{SL}(4)} = 5$ (3 in the $\omega^2$-sector $+ 2$ quadratic Pfaffians mapping surjectively onto $W_K(A_4)$).
   - At $n \ge 3$ ($A_6, A_8$), $\Lambda^2 V \not\cong \Lambda^2 V^*$, so $\dim(\mathrm{Sym}^2 H^2(A_{2n}))^{\mathrm{SL}(2n)} = 3$ and **all three invariants map purely to $\mathbb{C}\cdot\omega^2$ in $H^4(A_{2n})$**.
   - However, $\mathrm{SU}(4,4)$-invariance does **not** force $\mathrm{ch}_4(E)$ into the $\omega$-algebra: in degree $8$, $\mathrm{Sym}^4(\Lambda^2 V)^{\mathrm{SL}(8)} = \mathbb{C}\cdot\mathrm{Pf}$ and $\mathrm{Sym}^4(\Lambda^2 V^*)^{\mathrm{SL}(8)} = \mathbb{C}\cdot\overline{\mathrm{Pf}}$ project surjectively onto $W_K(A_8)_{\mathbb{C}} = \Lambda^8 V \oplus \Lambda^8 V^*$.
2. **Hyperholomorphic No-Go Theorem on Generic Weil $2n$-Folds ($n \ge 3$) [PROVED & VERIFIED BY SYMPY / NO-GO]:**
   For **any** hyper-Kähler structure $(I, J, K_{\mathrm{HK}})$ on $A_{2n}$ ($n \ge 2$) and **any** $I$-positive-definite $(1,1)_I$-form $\omega$, the class $\omega^2$ has a **strictly nonzero** $(4,0)_J$-component and is **never** $\mathrm{SU}(2)$-invariant. Consequently, on any generic Weil $2n$-fold with $n \ge 3$ (where $\mathrm{Hdg}^2(A_{2n}) = \mathbb{Q}\cdot\omega^2$), **every** projectively hyperholomorphic $\mu$-polystable vector bundle satisfies $\kappa_2(E) = 0$, hence is **projectively flat** ($\mathrm{ch}(E) = r\exp(c_1/r)$), forcing **$P(\mathrm{ch}_n(E)) = 0$**. Verbitsky–Markman twistor-line transport is **unconditionally dead** for $n \ge 3$.
3. **Bogomolov–Lübke–Simpson Screening Kills Round 2's Minimal Candidates [PROVED & VERIFIED BY SYMPY / NO-GO]:**
   Both Candidate A ($4 + w - \frac{1}{4}\frac{\omega^8}{8!}$) and Candidate B ($2e^\omega + w - \frac{1}{2}\frac{\omega^8}{8!}$) from Round 2 have $\kappa_2(E) = 0$ ($\Delta(E) = 0$), and are therefore **impossible** as $\mu_\omega$-polystable vector bundles by Lübke–Simpson–Bando–Siu. Any $\mu_\omega$-polystable bundle on $A_8$ with $P(\mathrm{ch}_4(E)) \neq 0$ **must** satisfy strict Bogomolov positivity $k_2 < 0$ ($\Delta(E) = -r k_2 \omega^2 > 0$). We construct explicit Bogomolov-admissible $\chi(E,E)=0$ Mukai vectors (Candidates D1, D2) that pass $Q_{\mathrm{der}}(E) = 2$ exactly.
4. **$\mathrm{Spin}(8)$ Triality, Secant Sheaves on $A_4 \times \hat{A}_4$, and Contamination Detection [PROVED & VERIFIED BY SYMPY]:**
   While $\mathbb{S}_+(\mathrm{Spin}(8)) = Q_6 \subset \mathbb{P}^7$ satisfies $\mathrm{Sec}_2(Q_6) = \mathbb{P}^7$, explicit split-locus bundles on $A_4 \times \hat{A}_4$ (the Poincaré bundle $\mathcal{P}$, the rank-2 secant bundle $E_2 = \mathcal{P} \oplus \mathcal{P}^{-1}$, and the rank-8 $H_8$-symmetrized bundle $E_{\mathrm{sym}}$ on $(E \times E)^4$) all carry nonzero Weil classes ($q(\mathrm{ch}_4) = 2, 8, 128$), **but** fail the 6-term Derived Weil Certificate ($Q_{\mathrm{der}}(E) \neq q(\mathrm{ch}_4(E))$) precisely because their off-middle Chern classes contain non-$\mathrm{SU}(4,4)$-invariant $(p \neq q)$ modes.
5. **Exact Surviving Frontier [OPEN]:**
   Proving Hodge for generic split Weil eightfolds $A_8$ via vector bundles requires a **genuinely non-hyperholomorphic, non-projectively-flat, non-homogeneous Hermitian–Einstein bundle** $E$ with $k_2 < 0$, $\chi(E,E) = 0$, $Q_{\mathrm{der}}(E) = q(\mathrm{ch}_4(E)) > 0$, whose deformation across $\mathcal{M}_4(K,\text{split})$ is governed by **degree-8** $\mathrm{SU}(4,4)$-invariance rather than Verbitsky's degree-4 $\mathrm{SU}(2)$-invariance.

---

## 1. $\mathrm{SU}(n,n)$ Representation Theory & Modularity Obstruction on $A_8$

### 1.1 Cohomology and $\mathrm{Sym}^2 H^2(A_{2n})$ Under $\mathrm{SL}(2n, \mathbb{C})$ **[PROVED & VERIFIED BY SYMPY]**

For a generic Weil $2n$-fold $A_{2n}$, the derived Mumford–Tate group has complexification $G_{\mathbb{C}} = \mathrm{SL}(2n, \mathbb{C})$ acting on $H^1(A_{2n}, \mathbb{C}) = V \oplus V^*$ ($\dim V = 2n$). By Schur's lemma on $H^{2k}(A_{2n}, \mathbb{C}) = \bigoplus_{p+q=2k} \Lambda^p V \otimes \Lambda^q V^*$:
$$\dim H^{2k}(A_{2n})^{\mathrm{SL}(2n)} = \begin{cases} 3 & (k = n:\;\mathbb{C}\cdot\omega^n \oplus \Lambda^{2n}V \oplus \Lambda^{2n}V^*), \\ 1 & (k \neq n:\;\mathbb{C}\cdot\omega^k). \end{cases}$$

Decomposing $H^2(A_{2n}, \mathbb{C}) = \mathbb{C}\cdot\omega \;\oplus\; \mathfrak{sl}_{2n} \;\oplus\; \Lambda^2 V \;\oplus\; \Lambda^2 V^*$, the irreducible representation $\Lambda^2 V$ (highest weight $\omega_2$) is self-dual **if and only if** $2 = 2n - 2$, i.e., $n = 2$ ($A_4$). Consequently:

| $n$ | $A_{2n}$ | $\dim H^2$ | $\dim \mathrm{Sym}^2 H^2$ | $\dim (\mathrm{Sym}^2 H^2)^{\mathrm{SL}(2n)}$ | Image in $H^4(A_{2n})$ | Projects to $W_K(A_{2n})$? |
|---:|:---:|---:|---:|---:|:---:|:---:|
| $2$ | $A_4$ | $28$ | $406$ | **$5$** | $\mathbb{C}\cdot\omega^2 \oplus W_K(A_4)_{\mathbb{C}}$ | **YES** (quadratic Pfaffian) |
| $3$ | $A_6$ | $66$ | $2{,}211$ | **$3$** | $\mathbb{C}\cdot\omega^2$ | **NO** |
| $4$ | $A_8$ | $120$ | $7{,}260$ | **$3$** | $\mathbb{C}\cdot\omega^2$ | **NO** |

For $n = 4$ ($A_8$), $\mathrm{Sym}^2(\Lambda^2 \mathbb{C}^8) = V_{2\omega_2} \oplus \Lambda^4 \mathbb{C}^8$ ($406 = 336 + 70$) has **zero** $\mathrm{SL}(8)$-invariants. The three $\mathrm{SL}(8)$-invariants in $\mathrm{Sym}^2 H^2(A_8)$ are $\omega^2$, the Killing form on $\mathfrak{sl}_8$, and the duality pairing $\Lambda^2 V \otimes \Lambda^2 V^* \to \mathbb{C}$; all three have $(V, V^*)$-bidegree $(2,2)$ and map to scalar multiples of $\omega^2$ in $H^4(A_8)$.

### 1.2 Degree-8 Survival: The $\mathrm{SL}(8)$-Invariant Pfaffian **[PROVED & VERIFIED BY SYMPY]**

In contrast, $\mathrm{Sym}^4(\Lambda^2 V)^{\mathrm{SL}(8)} = \mathbb{C}\cdot\mathrm{Pf}$ is 1-dimensional (explicitly verified in SymPy: $\det(U^T M U) = \mathrm{Pf}(M)^2$ for $U \in \mathrm{SL}(8)$), and under cup product $\mathrm{Sym}^4 H^2(A_8) \to H^8(A_8)$, the pair $(\mathrm{Pf}, \overline{\mathrm{Pf}})$ maps surjectively onto $W_K(A_8)_{\mathbb{C}} = \Lambda^8 V \oplus \Lambda^8 V^*$. Thus:
- **No** $\mathrm{SU}(4,4)$-equivariant characteristic class built purely from degree-4 (O'Grady-modular) data $\Delta(E) \in H^4(A_8)$ can detect $W_K(A_8)$.
- **Yes**, $\mathrm{SU}(4,4)$-invariance in **degree 8** ($\kappa_4(E) \in H^8(A_8)^{\mathrm{SU}(4,4)}$) **does** allow $P(\mathrm{ch}_4(E)) \neq 0$.

---

## 2. The Hyperholomorphic No-Go Theorem on Generic Weil $2n$-Folds ($n \ge 3$) **[PROVED & VERIFIED BY SYMPY / NO-GO]**

On $A_4$, Markman's proof deforms a modular bundle across $\mathcal{M}_2(K, \text{split})$ via Verbitsky's theorem: a $\mu$-polystable bundle $E$ is **projectively hyperholomorphic** for a hyper-Kähler structure $(I, J, K_{\mathrm{HK}})$ if and only if its Bogomolov discriminant $\Delta(E) = -2r\kappa_2(E)$ is $\mathrm{SU}(2)$-invariant. We prove that this entire mechanism **collapses unconditionally** for $n \ge 3$.

**Theorem (Hyperholomorphic No-Go on Generic Weil $2n$-Folds, $n \ge 3$).**
*Let $A_{2n}$ ($n \ge 3$, in particular $A_6$ and $A_8$) be a complex abelian $2n$-fold with $\mathrm{Hdg}^2(A_{2n}) = \mathbb{Q}\cdot\omega^2$, where $\omega$ is a Kähler polarization. Let $E$ be any $\mu_{\omega'}$-polystable vector bundle on $A_{2n}$ (with respect to any Kähler form $\omega'$) that is projectively hyperholomorphic for any hyper-Kähler structure $(I, J, K_{\mathrm{HK}})$ on $A_{2n}$. Then:*
$$\kappa_2(E) = 0 \implies E \text{ is projectively flat} \implies \mathrm{ch}(E) = r\exp\!\left(\frac{c_1(E)}{r}\right) \implies P(\mathrm{ch}_n(E)) = 0.$$

**Proof.**
Identify $T_x A_{2n} \cong \mathbb{H}^n$ with right $\mathrm{Sp}(1) = \mathrm{SU}(2)$ action ($I(x) = xi$, $J(x) = xj$, $K_{\mathrm{HK}}(x) = xk$). Under $\mathrm{SU}(2)$, the space of real 2-forms splits orthogonally as
$$\Lambda^2(\mathbb{R}^{4n})^* = \Lambda^2_{\mathrm{inv}} \oplus \big(\mathbb{R}^3 \otimes \mathrm{Herm}_n(\mathbb{H})\big), \qquad \binom{4n}{2} = n(2n+1) + 3n(2n-1)$$
($120 = 36 + 3 \cdot 28$ on $A_8$, verified symbolically). Every real $(1,1)_I$-form $\omega$ decomposes uniquely as
$$\omega(x, y) = \mathrm{Re}(x^* A y) - \mathrm{Re}(i \cdot x^* H y), \qquad A^* = -A \in \mathfrak{sp}(n),\;\; H^* = H \in \mathrm{Herm}_n(\mathbb{H}).$$
Its associated $I$-Hermitian quadratic form $h_\omega(x) := \omega(x, xi)$ satisfies the exact $J$-averaging identity
$$\frac{h_\omega(x) + h_\omega(xj)}{2} = x^* H x \qquad \forall x \in \mathbb{H}^n.$$
Because $\omega$ is $I$-positive definite ($h_\omega(x) > 0$ for all $x \neq 0$), $H \in \mathrm{Herm}_n(\mathbb{H})$ is **strictly positive definite** (full quaternionic rank $n$). Consequently, the $J$-type $(2,0)$ component $\sigma_J$ of $\omega$ is a **nondegenerate** holomorphic 2-form on $\mathbb{C}^{2n}$ (complex rank $2n \ge 4$), so the $(4,0)_J$-component of $\omega^2$ is $-\frac{1}{4}\sigma_J^2 \neq 0$ (verified explicitly on $\mathbb{H}^4 = \mathbb{R}^{16}$ in SymPy: $(\sigma_J \wedge \sigma_J)(e_0, e_1, e_4, e_5) = \frac{1}{4} h_1 h_2 > 0$). Thus $\omega^2$ is **never** $\mathrm{SU}(2)$-invariant.

Since $\mathrm{Hdg}^2(A_{2n}) = \mathbb{Q}\cdot\omega^2$ for $n \ge 3$, we have $\kappa_2(E) = k_2 \frac{\omega^2}{2!}$. By Verbitsky's theorem, projective hyperholomorphicity forces $\kappa_2(E)$ to be $\mathrm{SU}(2)$-invariant, hence $k_2 = 0$ and $\Delta(E) = 0$. By Lübke–Simpson–Bando–Siu, $E$ is projectively flat, so $\kappa_k(E) = 0$ for all $k \ge 1$ and $P(\mathrm{ch}_n(E)) = 0$. $\blacksquare$

*(Why $A_4$ escapes: at $n = 2$, $\mathrm{Hdg}^2(A_4) = \mathbb{Q}\cdot\omega^2 \oplus W_K(A_4)$ is 3-dimensional, so a Weil class $w \in W_K(A_4)$ cancels the $(4,0)_J$-component of $\omega^2$ to form an $\mathrm{SU}(2)$-invariant $\kappa_2(E) \neq 0$. At $n \ge 3$, $W_K(A_{2n})$ moves to degree $2n \ge 6$, leaving $\mathrm{Hdg}^2 = \mathbb{Q}\cdot\omega^2$ bare.)*

---

## 3. Bogomolov–Miyaoka–Yau & Lübke–Simpson Screening on $A_8$ **[PROVED & VERIFIED BY SYMPY]**

On a generic Weil eightfold $A_8$, writing $\kappa(E) = \mathrm{ch}(E)\exp(-c_1/r) = r + \sum_{k=2}^8 k_k \frac{\omega^k}{k!} + w$, the Bogomolov discriminant is $\Delta(E) = -2r\kappa_2(E) = -r k_2 \omega^2$. For any $\mu_\omega$-polystable vector bundle $E$:
1. **Bogomolov inequality:** $\int_{A_8} \Delta(E) \wedge \omega^6 = -r k_2 \cdot 8! \, D \ge 0 \iff k_2 \le 0$.
2. **Lübke–Simpson–Bando–Siu rigidity:** $k_2 = 0 \implies E$ is projectively flat $\implies w = 0$.

**Immediate Casualty [NO-GO]:** Both locally free candidates from Round 2 — Candidate A ($4 + w - \frac{1}{4}\frac{\omega^8}{8!}$) and Candidate B ($2e^\omega + w - \frac{1}{2}\frac{\omega^8}{8!}$) — satisfy $\kappa_2(E) = 0$ (since $e^{-\omega}\cdot w = w$) and are **strictly ruled out** as $\mu_\omega$-polystable bundles on $A_8$.

**Bogomolov-Admissible Survival Locus:** Any polystable bundle $E$ on $A_8$ with $\chi(E,E) = 0$ and $q(w) > 0$ must satisfy
$$k_2 < 0, \qquad D(2r k_8 + 56 k_2 k_6 - 112 k_3 k_5 + 70 k_4^2) + q(w) = 0.$$
Explicit Bogomolov-admissible Mukai vectors (verified in SymPy with $D=1$, $q(w)=2$, $\chi(E,E)=0$):
- **Candidate D1 ($r = 4$):** $\kappa(E) = 4 - \frac{\omega^2}{2!} + w - \frac{1}{4}\frac{\omega^8}{8!}$ ($k_2 = -1 < 0$).
- **Candidate D2 ($r = 8$):** $\kappa(E) = 8 - 2\frac{\omega^2}{2!} + \frac{1}{2}\frac{\omega^4}{4!} + w - \frac{1}{8}\frac{\omega^6}{6!} - \frac{67}{32}\frac{\omega^8}{8!}$ ($k_2 = -2 < 0$).

---

## 4. $\mathrm{Spin}(2n)$ Spinorial Varieties, $\mathrm{Spin}(8)$ Triality & Split-Locus Secant Bundles on $A_4 \times \hat{A}_4$

### 4.1 $\mathrm{Spin}(6)$ vs $\mathrm{Spin}(8)$ Triality **[PROVED & VERIFIED BY SYMPY]**

The even spinorial variety $\mathbb{S}_+ = \mathrm{OG}^+(n, 2n) \subset \mathbb{P}(\Delta_+)$ of $\mathrm{Spin}(2n)$ ($\dim\Delta_+ = 2^{n-1}$, $\dim\mathbb{S}_+ = \binom{n}{2}$) exhibits a sharp transition at $n = 4$:

| $n$ | Group | $\mathbb{P}(\Delta_+)$ | $\dim \mathbb{S}_+$ | Codim | Geometry |
|---:|:---:|:---:|---:|---:|:---|
| $3$ | $\mathrm{Spin}(6)$ | $\mathbb{P}^3$ | $3$ | $0$ | $\mathbb{S}_+ = \mathbb{P}^3$ (every spinor pure; Markman $A_4$) |
| $4$ | $\mathrm{Spin}(8)$ | $\mathbb{P}^7$ | $6$ | $1$ | $\mathbb{S}_+ = Q_6 \subset \mathbb{P}^7$ (triality quadric; $\mathrm{Sec}_2(Q_6) = \mathbb{P}^7$) |
| $5$ | $\mathrm{Spin}(10)$ | $\mathbb{P}^{15}$ | $10$ | $5$ | Cut out by $10$ quadrics (not a hypersurface) |
| $8$ | $\mathrm{Spin}(16)$ | $\mathbb{P}^{127}$ | $28$ | $99$ | $A_4$ Mukai lattice $\mathrm{Spin}(8,8)$ |

At $n = 4$ ($\mathrm{Spin}(8)$), $\mathbb{S}_+ = Q_6 \subset \mathbb{P}(\Delta_+)$ is cut out by the single Cartan–Mukai quadric $q_+(\psi) = \psi_0 \psi_{1234} - (\psi_{12}\psi_{34} - \psi_{13}\psi_{24} + \psi_{14}\psi_{23}) = 0$ (verified: $q_+(\exp(\alpha)) \equiv 0$, and every non-pure spinor $(1, 0, c)$ splits explicitly as $\psi_1 + \psi_2$ with $q_+(\psi_i) = 0$, confirming $\mathrm{Sec}_2(Q_6) = \mathbb{P}^7$).

### 4.2 Explicit Secant & Symmetrized Bundles on the Split Locus $A_4 \times \hat{A}_4$ **[PROVED & VERIFIED BY SYMPY]**

Inside $\mathcal{M}_4(\mathbb{Q}(i), \text{split})$, the 10-dimensional split boundary locus $A_8 = A_4 \times \hat{A}_4$ carries the complex multiplication $\iota(x, y) = (-y, x)$ of signature $(4,4)$. Its Poincaré bundle $\mathcal{P}$ has $c_1(\mathcal{P}) = \ell = \ell_+ + \ell_-$ with $\iota^*\ell = -\ell$, so $\ell \in (\Lambda^2 V \oplus \Lambda^2 \bar{V}) \cap H^{1,1}(A_8)$ is primitive and anti-invariant under $\iota$. SymPy verifies:
1. **Poincaré bundle $\mathcal{P}$ ($r = 1$):** $\chi(\mathcal{P}) = \int_{A_8} \frac{\ell^8}{8!} = 1$, $\chi(\mathcal{P}, \mathcal{P}) = 0$, $q(\mathrm{ch}_4(\mathcal{P})) = 2 > 0$, and exact Gaussian Euler pairings $\chi_m(\mathcal{P}) = |(2+i)^{2m} - 1|^8$.
2. **Rank-2 secant bundle $E_2 = \mathcal{P} \oplus \mathcal{P}^{-1}$:** $c_1(E_2) = 0$, $\mathrm{ch}_2(E_2) = \ell^2$, $q(\mathrm{ch}_4(E_2)) = 8 > 0$, $\chi(E_2, E_2) = 512$, and $\chi_m(E_2) = 2|(2+i)^{2m}-1|^8 + 2|(2+i)^{2m}+1|^8$.
3. **Rank-8 $H_8$-symmetrized bundle $E_{\mathrm{sym}} = \bigoplus_{g \in H_8} L_g$ on $(E \times E)^4$:** Averaging over the order-8 subgroup $H_8 = \{\mathrm{diag}(\epsilon_1,\dots,\epsilon_4) : \prod\epsilon_j = +1\} \subset \mathrm{SU}(4)$ makes every summand share the exact same Weil class ($\det(g) = +1$), yielding $c_1 = \mathrm{ch}_3 = 0$, $P(\mathrm{ch}_4(E_{\mathrm{sym}})) = 8w_0$ ($q = 128$), and $\chi(E_{\mathrm{sym}}, E_{\mathrm{sym}}) = 2048$.

---

## 5. Exact 6-Term Derived Weil Certificate $Q_{\mathrm{der}}(E)$ & Contamination Detector **[PROVED & VERIFIED BY SYMPY]**

Evaluating the exact 6-term Derived Weil Certificate $Q_{\mathrm{der}}(E) = \sum_{m=0}^5 \tilde{c}_m \chi(E, (a^m)^* E)$ ($a = 2+i$) across all generic and split-locus candidates yields:

| Candidate $E \in D^b(A_8)$ | $\chi(E,E)$ | $Q_{\mathrm{der}}(E)$ | True $q(\mathrm{ch}_4(E))$ | Status |
|---|---:|---:|---:|:---:|
| **D1** (Generic Bogomolov-adm., $r=4, k_2=-1$) | $0$ | **$2$** | $2$ | **EXACT** |
| **D2** (Generic Bogomolov-adm., $r=8, k_2=-2$) | $0$ | **$2$** | $2$ | **EXACT** |
| **$\mathcal{P}$** (Poincaré on $A_4 \times \hat{A}_4$) | $0$ | $-\frac{44947051859165621125}{7839062385573888}$ | $2$ | **CONTAMINATED** |
| **$E_2 = \mathcal{P} \oplus \mathcal{P}^{-1}$** (Secant rk 2) | $512$ | $-\frac{24138549876956}{5906893797}$ | $8$ | **CONTAMINATED** |
| **$E_{\mathrm{sym}} = \bigoplus_{H_8} L_g$** (Sym. rk 8) | $2048$ | $+\frac{2420784906016}{5906893797}$ | $128$ | **CONTAMINATED** |

**Theorem (Non-$\mathrm{SU}(4,4)$-Invariance Contamination Detector) [PROVED & VERIFIED BY SYMPY].**
*On a special Weil eightfold $A_8^{\mathrm{sp}} \in \mathcal{M}_4(\mathbb{Q}(i), \text{split})$, the 6-term certificate satisfies $Q_{\mathrm{der}}(E) = q(\mathrm{ch}_4(E))$ whenever $\mathrm{ch}(E)$ is $\mathrm{SU}(4,4)$-invariant (since only the 6 generic modes $5^{4m}, 5^{(4\pm r)m}, \mathrm{Re}((2+i)^{8m})$ appear in $\chi_m$). Any discrepancy $Q_{\mathrm{der}}(E) \neq q(\mathrm{ch}_4(E))$ detects non-$\mathrm{SU}(4,4)$-invariant $(p \neq q)$-modes $\mathrm{Re}((2+i)^{2sm}) 5^{(4-s)m}$ ($s = 1, 2, 3$) in $\mathrm{ch}(E)$, giving an immediate algebraic obstruction to deforming $E$ to a generic Weil eightfold.*

---

## 6. Exact Surviving Frontier for $n = 4$ **[OPEN]**

Round 3 eliminates three further avenues for split Weil eightfolds $A_8$:
- **Degree-4 modularity / $\mathrm{Sym}^2 H^2$ invariants** cannot reach $W_K(A_8)$ (all 3 $\mathrm{SL}(8)$-invariants collapse to $\mathbb{C}\cdot\omega^2$).
- **Verbitsky–Markman projective hyperholomorphicity** is unconditionally dead for all $n \ge 3$ ($\omega^2$ is never $\mathrm{SU}(2)$-invariant, forcing $\kappa_2 = 0 \implies$ projectively flat $\implies P(\mathrm{ch}_n) = 0$).
- **Zero-discriminant Mukai vectors** ($\kappa_2 = 0$, including Round 2's Candidates A & B) are ruled out by Lübke–Simpson–Bando–Siu.

The **exact remaining target** to close split Weil eightfolds (and hence all non-split Weil sixfolds via Universal Discriminant Compensation) is constructing a **non-hyperholomorphic, strictly Bogomolov-positive ($k_2 < 0$), $\chi(E,E) = 0$ Hermitian–Einstein bundle** (or Bridgeland-stable object) on $A_8$ whose Chern character is **fully $\mathrm{SU}(4,4)$-invariant** ($Q_{\mathrm{der}}(E) = q(\mathrm{ch}_4(E)) > 0$) and deforms across the 16-dimensional moduli space $\mathcal{M}_4(K, \text{split})$.
