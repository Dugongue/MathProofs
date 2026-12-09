# C3: Specialize-and-Deform for Non-Split Weil-Type Abelian Sixfolds — The 4D Repolarization Collapse and Exact First-Order Obstructions

**Slot:** C3 ("specialize and deform" breakthrough attempt).
**Verification Script:** `work/c3_specialize_deform.py` (100% exact symbolic arithmetic over $E = \mathbb{Q}(i, \sqrt{3})$ in SymPy; completes in `1.2 s`, exit code `0`).
**Epistemic Tags:** `PROVED` / `VERIFIED BY SYMPY` / `LITERATURE` / `CONDITIONAL` / `OPEN` / `NO-GO`.

---

## 0. Executive Verdict

We obtain two sharp, opposite-facing results — one that **resolves the entire 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family** (by showing it is secretly split!), and one that **proves exact first-order obstructions** killing the specialize-and-deform route into **genuinely non-split** ($\rho = 1$) Weil sixfold families:

1. **The 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Repolarization Collapse (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL` on Markman `arXiv:2502.03415`):**
   - For **every** imaginary quadratic $K = \mathbb{Q}(\sqrt{-\delta})$, **every** real quadratic $F = \mathbb{Q}(\sqrt{D})$ ($E = F \cdot K$), and **every** 3-dimensional $E/F$-Hermitian polarization $H_E = \mathrm{diag}(a_1, a_2, a_3)$ of signatures $(2,1)$ and $(1,2)$ — including all "non-split" realizations in `r13_a1` and the $G_{10}/G_6$ covers in `r14_a1` — the totally positive element $\gamma := -(a_1 a_2 a_3)\sqrt{D} \in F^\times_+$ yields a **totally positive** rescaling $\lambda := m\gamma^{-1} \in \mathcal{O}_F \cap F^\times_+$ (or $\lambda = \bar\gamma \in \mathcal{O}_F \cap F^\times_+$) such that
     $$H_E' := \lambda H_E$$
     is a **second $K$-Weil polarization on the exact same abelian sixfold $A$** with **SPLIT discriminant**:
     $$\det_K\!\big(\mathrm{Tr}_{E/K}(H_E')\big) \;=\; -\big(8 D\, N_{F/\mathbb{Q}}(\lambda)\big)^2 \;\equiv\; -1 \pmod{(\mathbb{Q}^\times)^2}.$$
   - Because the Weil space $W_K(A)$ depends only on the $K$-action (not the polarization), **every 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family embeds directly into the 9D split ($d = -1$) Weil sixfold moduli space $\mathcal{M}_W^{\mathrm{split}}$**.
   - **Consequence:** Conditional on Markman (`arXiv:2502.03415`, 2025), **$W_K(A)$ is ALREADY algebraic on the entire 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family**! However, this is **NOT** a breakthrough for genuinely non-split Weil sixfolds: it refutes the premise of `b0_breakthrough_route_plan.md` that the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family is a genuinely non-split testbed. It works *only* because $\rho(A_{\mathrm{gen}}) = 2$ supplies a second totally positive polarization whose $F$-norm cancels the discriminant.

2. **Exact First-Order Obstructions to Specialize-and-Deform into Genuinely Non-Split ($\rho = 1$) Families (`NO-GO — PROVED & VERIFIED BY SYMPY`):**
   On a genuinely non-split 9D Weil family $\mathcal{M}_W^{\mathrm{ns}}$ (e.g., $K = \mathbb{Q}(i)$, $d = -6$, $\rho(A_{\mathrm{gen}}) = 1$, where no repolarization can alter $d \pmod{N(K^\times)}$), we test **both** natural starting loci inside $\mathcal{M}_W^{\mathrm{ns}}$ where $W_K$ is algebraic:
   - **From the explicit CM point $A_0 = S_1 \times S_2 \times S_3 \in \mathcal{M}_4^{\mathrm{ns}} \subset \mathcal{M}_W^{\mathrm{ns}}$:** We construct an explicit complex of line bundles $\widetilde{E} \in D^b(A_0)$ with $\mathrm{ch}(\widetilde{E}) = \mathrm{ch}_3(\widetilde{E}) \in W_K(A_0) \setminus \{0\} \subset \mathrm{Hdg}^*(\mathcal{M}_W^{\mathrm{ns}})$. Its Buchweitz–Flenner semiregularity image $\sigma(\mathrm{obs}_\kappa(\widetilde{E})) = \kappa \lrcorner \mathrm{ch}(\widetilde{E}) = 0$ vanishes identically on all 9 directions of $T_0 \mathcal{M}_W^{\mathrm{ns}}$. **Yet** its actual Atiyah–Kodaira–Spencer obstruction $\mathrm{obs}_\kappa(\widetilde{E}) \in \ker(\sigma) \subset \mathrm{Ext}^2(\widetilde{E}, \widetilde{E})$ has **exact rank $2/4$** on $T_0 \mathcal{M}_4^{\mathrm{ns}}$ (kernel = 2D product locus $A_4 \times S_3$) and **exact rank $6/9$** on $T_0 \mathcal{M}_W^{\mathrm{ns}}$ (kernel = 3D product locus $A_2^{(1)} \times A_2^{(2)} \times A_2^{(3)}$). Thus $\widetilde{E}$ (and any split direct sum of shifted line bundles, or complete intersection of divisors) fails to deform off the product locus at first order.
   - **From the entire 4D locus $\mathcal{M}_4^{\mathrm{ns}} \subset \mathcal{M}_W^{\mathrm{ns}}$ (via Markman's split sheaf $\mathcal{E}_{\mathrm{Markman}}$):** Via the split repolarization $\omega'$, Markman's sheaf $\mathcal{E}_{\mathrm{Markman}}$ exists and deforms unobstructedly along the entire 4D locus $\mathcal{M}_4^{\mathrm{ns}}$. By Strict Bogomolov–Gieseker (`r9_a3`), its discriminant satisfies $\Delta(\mathcal{E}_{\mathrm{Markman}}) = c\,(\omega')^2$ with $c \neq 0$. Allowing **arbitrary Brauer-twisted / gerbe deformations** $(\kappa, \dot\alpha) \in T_0 \mathcal{M}_W^{\mathrm{ns}} \oplus H^2(\mathcal{O})$, the Buchweitz–Flenner semiregularity map obeys
     $$\sigma_2\big(\mathrm{obs}_{\kappa, \dot\alpha}(\mathcal{E})\big) = -\frac{1}{2r}\,\big(\kappa \lrcorner \Delta(\mathcal{E})\big) \qquad (\text{whenever } \sigma_1 = 0,\; r \neq 0).$$
     We prove by exact linear algebra that $\kappa \mapsto \kappa \lrcorner (\omega')^2$ has **exact full rank $5/5$** on the 5 normal directions $T_0 \mathcal{M}_W^{\mathrm{ns}} / T_0 \mathcal{M}_4^{\mathrm{ns}}$. Thus Markman's sheaf is **obstructed at first order in all 5 directions into $\mathcal{M}_W^{\mathrm{ns}}$, even as a Brauer-twisted sheaf or derived complex**.
   - **Mukai-Norm / Spinor-Factorization Discriminant Obstruction (`PROVED & VERIFIED BY SYMPY`):** For any polarized Weil sixfold $(A_6, \iota_K, \omega)$ over $K = \mathbb{Q}(\sqrt{-\delta})$ and any $q \in \mathbb{Q}^\times$, the Mukai pairing satisfies the exact identity
     $$\frac{\langle \Omega_+, \Omega_- \rangle}{\langle e^{q\eta\omega}, e^{-q\eta\omega} \rangle} \;=\; \frac{1}{\big(512\, q^3 \delta^6\big)^2 \det_K(H_K)} \;\equiv\; \det_K(H_K) \pmod{N_{K/\mathbb{Q}}(K^\times)}.$$
     For any Markman-style $K$-secant tensor product $\Phi^H(v_1 \boxtimes v_2)$ via a rational Orlov spinor isometry $\Phi^H \in \mathrm{Spin}(12,12)(\mathbb{Q})$ from abelian threefolds, skew-symmetry of the Mukai pairing on threefolds forces this ratio to be $-1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$, i.e., **split discriminant**. On a genuinely non-split ($\rho = 1$) Weil sixfold, no Markman-style pure-tensor secant object can have $\mathrm{ch}(\mathcal{E}) \in \mathrm{Hdg}^*(A_{\mathrm{gen}}, \mathbb{Q})$ with nonzero Weil component.

---

## 1. Explicit CM Point $A_0$ and the 4D Repolarization Collapse (`PROVED & VERIFIED BY SYMPY`)

### 1.1 Explicit CM Point $A_0 = S_1 \times S_2 \times S_3$ on the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Family

Let $K = \mathbb{Q}(i)$, $F = \mathbb{Q}(\sqrt{3})$, $E = F \cdot K = \mathbb{Q}(\zeta_{12})$, with embeddings $\sigma_1(\sqrt{3}) = +\sqrt{3}$, $\sigma_2(\sqrt{3}) = -\sqrt{3}$, and $\tau_k: E \hookrightarrow \mathbb{C}$ extending $\sigma_k$ by $i \mapsto +i$. Consider the 3-dimensional $E/F$-Hermitian form from `r13_a1`:
$$H_E^{\mathrm{ns}} \;=\; \mathrm{diag}\big(1,\; -1,\; 3 + 3\sqrt{3}\big).$$
- **Signatures:** $(2, 1)$ at $\sigma_1$ ($1, -1, 3+3\sqrt{3} > 0$) and $(1, 2)$ at $\sigma_2$ ($1, -1, 3-3\sqrt{3} < 0$).
- **Non-split $K$-trace discriminant:** Computing the $6 \times 6$ matrix $H_K^{\mathrm{ns}} = \mathrm{Tr}_{E/K}(H_E^{\mathrm{ns}})$ in the $K$-basis $\{1, \sqrt{3}\}$ of each $E$-line gives:
  $$\det_K(H_K^{\mathrm{ns}}) \;=\; -31104 \;=\; -6 \cdot 72^2 \;\not\equiv\; -1 \pmod{N_{\mathbb{Q}(i)/\mathbb{Q}}(\mathbb{Q}(i)^\times)}$$
  (since $v_3(6) = 1$ is odd, $6$ is not a sum of two rational squares).
- **Diagonal CM point $A_0 = S_1 \times S_2 \times S_3$:** Choosing the diagonal complex structure $J$ on $E^3 \otimes_{\mathbb{Q}} \mathbb{R}$ gives three CM abelian surfaces with CM types:
  - $S_1$ ($a_1 = 1$): $\Phi_1 = \{\tau_1, \tau_2\} \implies S_1 \sim E_i^2$,
  - $S_2$ ($a_2 = -1$): $\Phi_2 = \{\bar\tau_1, \bar\tau_2\} \implies S_2 \sim E_i^2$,
  - $S_3$ ($a_3 = 3 + 3\sqrt{3}$): $\Phi_3 = \{\tau_1, \bar\tau_2\} \implies S_3 \sim E_\omega^2$.
  Thus $A_0 \sim E_i^4 \times E_\omega^2$, with exact positivity weights $(1, 1, 3+3\sqrt{3}, 1, 1, 3\sqrt{3}-3) > 0$ on $H^{1,0}(A_0)$.
- **Basis of $H^1(A_0, \mathbb{C})$:**
  - $V_{1,+} = \mathrm{span}(x_1^{(1,0)},\, x_2^{(0,1)},\, x_3^{(1,0)})$, $\quad V_{1,-} = \mathrm{span}(\bar x_1^{(0,1)},\, \bar x_2^{(1,0)},\, \bar x_3^{(0,1)})$,
  - $V_{2,+} = \mathrm{span}(y_1^{(1,0)},\, y_2^{(0,1)},\, y_3^{(0,1)})$, $\quad V_{2,-} = \mathrm{span}(\bar y_1^{(0,1)},\, \bar y_2^{(1,0)},\, \bar y_3^{(1,0)})$.
  On the generic 4D family $\mathcal{M}_4^{\mathrm{ns}}$, $\mathrm{Hdg}^1 = \mathrm{span}(\omega_1^{\mathrm{ns}}, \omega_2^{\mathrm{ns}})$ ($\dim 2$), $\mathrm{Hdg}^2 = \mathrm{span}((\omega_1^{\mathrm{ns}})^2, \omega_1^{\mathrm{ns}}\omega_2^{\mathrm{ns}}, (\omega_2^{\mathrm{ns}})^2)$ ($\dim 3$), and $\mathrm{Hdg}^3 = \mathrm{Div}^3 \oplus W_K$ ($\dim 4 + 2 = 6$).

### 1.2 Theorem (4D $\mathbb{B}^2 \times \mathbb{B}^2$ Repolarization Collapse) `PROVED & VERIFIED BY SYMPY`

*Let $A$ be any abelian sixfold in any 4D $\mathbb{B}^2 \times \mathbb{B}^2$ Shimura family ($\mathrm{MT}^{\mathrm{der}} \subseteq \mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$, $E = F \cdot K$, $F = \mathbb{Q}(\sqrt{D})$, $K = \mathbb{Q}(\sqrt{-\delta})$), equipped with an $E/F$-Hermitian polarization $H_E = \mathrm{diag}(a_1, a_2, a_3)$ of signatures $(2,1)$ at $\sigma_1$ and $(1,2)$ at $\sigma_2$. Define $\gamma := -(a_1 a_2 a_3)\sqrt{D} \in F^\times_+$, and let $\lambda := m\gamma^{-1} \in \mathcal{O}_F \cap F^\times_+$ (for any $m \in \mathbb{Z}_{>0}$, e.g. $\lambda = \bar\gamma$ for $m = N_{F/\mathbb{Q}}(\gamma)$). Then:*
1. *$\lambda$ is **totally positive** ($\sigma_1(\lambda) > 0$ and $\sigma_2(\lambda) > 0$), so $H_E' := \lambda H_E$ induces a genuine $K$-Weil polarization $\omega' \in \mathrm{NS}(A)$ on the **exact same** abelian sixfold $A$.*
2. *The $K$-trace Hermitian form $H_K' = \mathrm{Tr}_{E/K}(H_E')$ has **split** discriminant:*
   $$\det_K(H_K') \;=\; -\!\left(\frac{8 D m^3}{N_{F/\mathbb{Q}}(\gamma)}\right)^{\!2} \;\equiv\; -1 \pmod{(\mathbb{Q}^\times)^2}.$$
3. *Consequently, every 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family embeds into the 9D split ($d = -1$) Weil sixfold moduli space $\mathcal{M}_W^{\mathrm{split}}$. Conditional on Markman (`arXiv:2502.03415`, `LITERATURE`), $W_K(A)$ is algebraic on every 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family.* $\square$

**Explicit verification (`VERIFIED BY SYMPY`, Part 2):**
- On our $A_0$, $\lambda = 3 - \sqrt{3} \in \mathcal{O}_F \cap F^\times_+$ gives $H_E' = \mathrm{diag}(3-\sqrt{3},\, -3+\sqrt{3},\, 6\sqrt{3})$ and $\det_K(H_K') = -6718464 = -(2592)^2$.
- Verified identically across all 8 explicit non-split $(K, F)$ examples tabulated in `r13_a1`: in every case $\lambda = \bar\gamma$ yields $\det_K(H_K') = -(\text{integer})^2$.

**Impact on the Campaign:** The 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family (including the $G_{10}/G_6$ covers of `r14_a1`) is **not** a genuinely non-split Weil sixfold family. The genuine non-split problem begins at $\rho(A_{\mathrm{gen}}) = 1$ (e.g., the 9D non-split family $\mathcal{M}_W^{\mathrm{ns}}$ with $d = -6$, or the 3D $\mathrm{SO}^*(6)$ family of `r13_a1` with $d = -2$).

---

## 2. Explicit Object $\widetilde{E} \in D^b(A_0)$ and Its Atiyah–Kodaira–Spencer Obstruction (`PROVED & VERIFIED BY SYMPY`)

### 2.1 Explicit Complex $\widetilde{E} \in D^b(A_0)$ with $\mathrm{ch}(\widetilde{E}) \in W_K(A_0) \setminus \{0\}$

At $A_0 = S_1 \times S_2 \times S_3$, the three paired classes
$$D_1 = x_1 \wedge x_2 + \bar x_1 \wedge \bar x_2, \qquad D_2 = y_1 \wedge y_2 + \bar y_1 \wedge \bar y_2, \qquad D_3 = x_3 \wedge y_3 + \bar x_3 \wedge \bar y_3$$
are pure $(1,1)$-classes in $\mathrm{NS}(A_0)_{\mathbb{Q}}$ (fixed by the Mumford–Tate torus of $E_i^4 \times E_\omega^2$) satisfying $D_1^3 = D_2^3 = D_3^3 = 0$.
Define the 8-bundle complex $E \in D^b(A_0)$ (zero differential):
$$E \;:=\; \bigoplus_{\epsilon_1\epsilon_2\epsilon_3 = +1} L_{\epsilon_1 D_1 + \epsilon_2 D_2 + \epsilon_3 D_3} \;\oplus\; \bigoplus_{\epsilon_1\epsilon_2\epsilon_3 = -1} L_{\epsilon_1 D_1 + \epsilon_2 D_2 + \epsilon_3 D_3}[1].$$
Because $D_i^3 = 0$, $\mathrm{ch}(E) = 8 D_1 D_2 D_3$ is **purely of degree 6** (all $\mathrm{ch}_k(E) = 0$ for $k \neq 3$), consisting of $-8(\Omega_+ + \Omega_-) \in W_K(A_0)$ plus 6 cross-terms of $T_K$-weight $\pm 2$.

To annihilate all 6 cross-terms using an algebraic endomorphism that deforms over the whole family, take $a = 1 + 2i \in \mathcal{O}_K$. On $T_K$-weight $\pm 2$ in degree 6, $a^*$ has eigenvalues $a^4\bar a^2 = -75 \pm 100i$ with minimal polynomial $q_2(T) = T^2 + 150 T + 15625 \in \mathbb{Z}_{>0}[T]$. Setting
$$\widetilde{E} \;:=\; (a^2)^* E \;\oplus\; (a^* E)^{\oplus 150} \;\oplus\; E^{\oplus 15625} \;\in\; D^b(A_0),$$
exact SymPy expansion (Part 3) verifies:
$$\mathrm{ch}(\widetilde{E}) \;=\; \mathrm{ch}_3(\widetilde{E}) \;=\; (359424 + 135168 i)\,\Omega_+ + (359424 - 135168 i)\,\Omega_- \;\in\; W_K(A_0) \setminus \{0\},$$
with $\mathrm{ch}_k(\widetilde{E}) = 0$ for all $k \neq 3$. In particular, $\mathrm{ch}(\widetilde{E})$ remains Hodge on **both** $\mathcal{M}_4^{\mathrm{ns}}$ and the full 9D non-split family $\mathcal{M}_W^{\mathrm{ns}}$.

### 2.2 Exact Atiyah–Kodaira–Spencer Obstruction of $\widetilde{E}$ (`NO-GO — PROVED & VERIFIED BY SYMPY`)

Note first why the 12 normal directions used in `r9_a3` (giving $\dim \mathrm{Ext}^2_0 \ge 12$) are irrelevant here: those directions leave the Weil locus $\mathcal{M}_W^{\mathrm{ns}}$, whereas we only seek deformations *along* $\mathcal{M}_4^{\mathrm{ns}}$ ($\dim 4$) or $\mathcal{M}_W^{\mathrm{ns}}$ ($\dim 9$). Along any $\kappa \in T_0 \mathcal{M}_W^{\mathrm{ns}}$, $\kappa \lrcorner \mathrm{ch}(\widetilde{E}) = 0$, so the Buchweitz–Flenner semiregularity image vanishes identically:
$$\sigma\big(\mathrm{obs}_\kappa(\widetilde{E})\big) \;=\; \kappa \lrcorner \mathrm{ch}(\widetilde{E}) \;=\; 0 \qquad \forall\,\kappa \in T_0 \mathcal{M}_W^{\mathrm{ns}}.$$

However, because $\widetilde{E} = \bigoplus_j L_j[s_j]$ is a split direct sum of shifted line bundles, its Atiyah class is block-diagonal ($\mathrm{At}(\widetilde{E}) = \bigoplus_j c_1(L_j)$), so by Huybrechts–Thomas (2010):
$$\mathrm{obs}_\kappa(\widetilde{E}) \;=\; \kappa \lrcorner \mathrm{At}(\widetilde{E}) \;=\; \bigoplus_j \big(\kappa \lrcorner c_1(L_j)\big) \;\in\; \bigoplus_j H^2(A_0, \mathcal{O}_{A_0}) \subset \mathrm{Ext}^2(\widetilde{E}, \widetilde{E}).$$
Hence $\mathrm{obs}_\kappa(\widetilde{E}) = 0 \iff \kappa \lrcorner D_1 = \kappa \lrcorner D_2 = \kappa \lrcorner D_3 = 0$. Exact rank computation over $E$ (Part 4) yields:

| Tangent space | Dim | Rank of $\kappa \mapsto \mathrm{obs}_\kappa(\widetilde{E})$ | Unobstructed kernel | Geometric meaning of kernel |
| :--- | :---: | :---: | :---: | :--- |
| $T_0 \mathcal{M}_4^{\mathrm{ns}}$ | $4$ | **$2 / 4$** | $\dim 2$ | Product locus $A_4 \times S_3$ ($S_3$ rigid) |
| $T_0 \mathcal{M}_W^{\mathrm{ns}}$ | $9$ | **$6 / 9$** | $\dim 3$ | Product locus $A_2^{(1)} \times A_2^{(2)} \times A_2^{(3)}$ ($D_1, D_2, D_3$ stay $(1,1)$) |

Thus $\mathrm{obs}_\kappa(\widetilde{E})$ is a **nonzero element of $\ker(\sigma)$** along $2/4$ directions of $\mathcal{M}_4^{\mathrm{ns}}$ and $6/9$ directions of $\mathcal{M}_W^{\mathrm{ns}}$. More generally, **no** split direct sum of shifted line bundles (and similarly, no complete intersection $Z = D_1 \cap D_2 \cap D_3$ of divisors from $\mathrm{NS}(A_0)$, whose normal-bundle Koszul resolution contains $H^2(\mathcal{O}_{A_0})^{\oplus 3}$ carrying $(\kappa \lrcorner D_i)_{i=1}^3$) can deform to first order onto a family with $\rho = 1$ while having $\mathrm{ch}_3|_{W_K} \neq 0$: vanishing of $\mathrm{obs}_\kappa$ forces every $c_1(L_j)$ to lie in $\mathrm{Hdg}^1(A_{\mathrm{gen}}) = \mathbb{Q}\omega^{\mathrm{ns}}$, killing $W_K$.

---

## 3. Exact First-Order Obstruction to Deforming Markman's Split Sheaf into $\mathcal{M}_W^{\mathrm{ns}}$ (`NO-GO — PROVED & VERIFIED BY SYMPY`)

By Section 1.2, Markman's split secant sheaf $\mathcal{E}_{\mathrm{Markman}}$ (`arXiv:2502.03415`, `LITERATURE`) exists on **every** point of the 4D locus $\mathcal{M}_4^{\mathrm{ns}} \subset \mathcal{M}_W^{\mathrm{ns}}$ via the split repolarization $\omega' = \omega_1' + \omega_2'$, and deforms unobstructedly along all 4 directions of $\mathcal{M}_4^{\mathrm{ns}}$. Can $\mathcal{E}_{\mathrm{Markman}}$ deform off $\mathcal{M}_4^{\mathrm{ns}}$ into the 5 normal directions $T_0 \mathcal{M}_W^{\mathrm{ns}} / T_0 \mathcal{M}_4^{\mathrm{ns}}$ of the 9D non-split family $\mathcal{M}_W^{\mathrm{ns}}$ — even allowing **Brauer-twisted / gerbe deformations**?

**Theorem 3.1 (Twisted First-Order Obstruction off $\mathcal{M}_4^{\mathrm{ns}}$) `NO-GO — PROVED & VERIFIED BY SYMPY`:**
*Let $\mathcal{E}$ be any sheaf or complex on $A \in \mathcal{M}_4^{\mathrm{ns}}$ of rank $r \neq 0$ whose Bogomolov–Gieseker discriminant is $\Delta(\mathcal{E}) = \mathrm{ch}_1(\mathcal{E})^2 - 2r\,\mathrm{ch}_2(\mathcal{E}) = c\,(\omega')^2$ with $c \neq 0$ (which holds for every $\mu$-semistable sheaf on $\mathcal{M}_W^{\mathrm{split}}$ with $\mathrm{ch}_3|_{W_K} \neq 0$ by Strict BG, `r9_a3`). Consider any first-order twisted/gerbe deformation $(\kappa, \dot\alpha) \in T_A \mathcal{M}_W^{\mathrm{ns}} \oplus H^2(A, \mathcal{O}_A)$.*
1. *By Buchweitz–Flenner (2003), $\sigma_k(\mathrm{obs}_{\kappa, \dot\alpha}(\mathcal{E})) = \kappa \lrcorner \mathrm{ch}_k(\mathcal{E}) + \dot\alpha \cup \mathrm{ch}_{k-1}(\mathcal{E})$. Eliminating $\dot\alpha = -\frac{1}{r}(\kappa \lrcorner \mathrm{ch}_1(\mathcal{E}))$ from $\sigma_1 = 0$ yields the exact B-field-invariant identity:*
   $$\sigma_2\big(\mathrm{obs}_{\kappa, \dot\alpha}(\mathcal{E})\big) \;=\; -\frac{1}{2r}\,\big(\kappa \lrcorner \Delta(\mathcal{E})\big) \;=\; -\frac{c}{2r}\,\big(\kappa \lrcorner (\omega')^2\big) \;\in\; H^{1,3}(A).$$
2. *On $T_0 \mathcal{M}_4^{\mathrm{ns}}$ ($\dim 4$), $\kappa \lrcorner (\omega')^2 = 0$ identically. On the 5-dimensional normal space $T_0 \mathcal{M}_W^{\mathrm{ns}} / T_0 \mathcal{M}_4^{\mathrm{ns}}$, the linear map $\kappa \mapsto \kappa \lrcorner (\omega')^2$ has **exact full rank $5/5$** (and $\kappa \mapsto \kappa \lrcorner \omega'$ also has full rank $5/5$).*
3. *Therefore, $\mathcal{E}_{\mathrm{Markman}}$ is **obstructed at first order in all 5 normal directions** into $\mathcal{M}_W^{\mathrm{ns}}$, even as a Brauer-twisted sheaf or derived complex.* $\square$

---

## 4. Literature Audit & Mukai-Norm Discriminant Obstruction (`LITERATURE` + `PROVED & VERIFIED BY SYMPY`)

### 4.1 Exact Mechanism of Markman (`arXiv:2502.03415`) and Literature Status (`LITERATURE`)

- **Markman (`arXiv:2502.03415`, Feb 2025, *"Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds"*):**
  Constructs coherent **$K$-secant sheaves** $F_1, F_2$ on an abelian $n$-fold $X$ (whose Chern characters lie in a rational 2-plane secant to the even spinor variety in $\mathbb{P}(H^{\mathrm{ev}}(X, \mathbb{C}))$), applies **Orlov's derived equivalence** $\Phi: D^b(X \times X) \xrightarrow{\sim} D^b(X \times \widehat{X})$ (which categorifies a $\mathrm{Spin}(2n, 2n)(\mathbb{Q})$ isometry), and for $n = 3$ obtains reflexive sheaves on $X \times \widehat{X}$ whose characteristic classes lie in $\mathbb{Q}[\omega_{\mathrm{split}}] \oplus W_K$ and which deform over the entire 9D **split ($d = -1$)** Weil sixfold moduli space via an equivariant **Buchweitz–Flenner semiregularity** theorem (Buchweitz–Flenner, *Compositio Math.* 137 (2003), 135–210; generalized to complexes by Lieblich, *Duke Math. J.* 134 (2006) and Huybrechts–Thomas, *Math. Ann.* 346 (2010)). Combined with C. Schoen's degeneration argument, this proves the Hodge Conjecture for all abelian fourfolds.
- **Bloch–Esnault–Kerz (*Invent. Math.* 195 (2014); *Algebraic Geometry* 1 (2014)):** Formal deformation of cycle classes holds whenever $\mathrm{ch}$ remains in $\mathrm{Fil}^r$, but algebraization of formal pro-classes is the variational Hodge conjecture (`OPEN`; see `b3_padic_lifting_and_witness.md`).
- **2025–2026 extensions to non-split sixfolds or eightfolds (`LITERATURE` / `OPEN`):** No published or arXiv extension of Markman's secant-sheaf theorem to genuinely non-split ($\rho = 1$) Weil sixfolds or to Weil eightfolds was found as of 2026; non-split sixfolds and general eightfolds remain `OPEN`.

### 4.2 Why Markman's Secant-Tensor Mechanism Requires Split Discriminant (`NO-GO — PROVED & VERIFIED BY SYMPY`)

Why cannot one build a *new* Markman-style pure-tensor Orlov object $\mathcal{E} = \Phi(F_1 \boxtimes F_2)$ whose Chern character lands directly in $\mathrm{Hdg}^*(\mathcal{M}_W^{\mathrm{ns}}, \mathbb{Q}) = \mathbb{Q}[\omega^{\mathrm{ns}}] \oplus W_K$?

**Theorem 4.1 (Mukai-Norm / Spinor-Factorization Discriminant Obstruction) `PROVED & VERIFIED BY SYMPY`:**
*Let $(A_6, \iota_K, \omega)$ be any polarized abelian sixfold of Weil type for $K = \mathbb{Q}(\sqrt{-\delta})$ with $\eta = \sqrt{-\delta}$ and $K$-Hermitian form $H_K$. For any $q \in \mathbb{Q}^\times$, the Mukai pairing $\langle u, v \rangle = \int_{A_6} u^\vee \wedge v$ satisfies the exact identity (Part 6 of script):*
$$\frac{\langle \Omega_+, \Omega_- \rangle}{\langle e^{q\eta\omega},\, e^{-q\eta\omega} \rangle} \;=\; \frac{1}{\big(512\, q^3 \delta^6\big)^2 \det_K(H_K)}.$$
*Consequently, for any $c, c' \in K^\times$ making $s_{++} + s_{--} = c\,\Omega_+ + \bar c\,\Omega_-$ and $s_{+-} + s_{-+} = c' e^{q\eta\omega} + \bar c' e^{-q\eta\omega}$ rational:*
$$\frac{\langle s_{++}, s_{--} \rangle}{\langle s_{+-}, s_{-+} \rangle} \;\equiv\; \det_K(H_K) \pmod{N_{K/\mathbb{Q}}(K^\times)}.$$
*On the other hand, if $s_{++} + s_{--} + s_{+-} + s_{-+} = \Phi^H(v_1 \boxtimes v_2)$ is the image under a rational Orlov spinor isometry $\Phi^H \in \mathrm{Spin}(12,12)(\mathbb{Q})$ of a tensor product of two $K$-secant vectors $v_j = c_j e^{\eta\theta_j} + \bar c_j e^{-\eta\theta_j}$ on abelian threefolds $X_1, X_2$, then skew-symmetry of the Mukai pairing on threefolds ($\langle e^{\eta\theta_2}, e^{-\eta\theta_2} \rangle = -\langle e^{-\eta\theta_2}, e^{\eta\theta_2} \rangle$) forces:*
$$\frac{\langle s_{++}, s_{--} \rangle}{\langle s_{+-}, s_{-+} \rangle} \;=\; -1 \pmod{N_{K/\mathbb{Q}}(K^\times)} \quad \Longleftrightarrow \quad \det_K(H_K) \equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}.$$
*For any genuinely non-split Weil sixfold (e.g., $d = -6$ over $K = \mathbb{Q}(i)$, or $d = -2$ over $K = \mathbb{Q}(\sqrt{-3})$), this condition fails.* $\square$

*(Remark: On the 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family, replacing $\omega$ by $\omega' = \lambda_1\omega_1 + \lambda_2\omega_2$ scales $\langle e^{q\eta\omega'}, e^{-q\eta\omega'} \rangle$ by $N_{F/\mathbb{Q}}(\lambda_1)^3$, which cancels $\det_K(H_K)$ — recovering the 4D Repolarization Theorem of §1.2!)*

---

## 5. Summary Table

| Claim | Tag |
| :--- | :--- |
| Explicit CM point $A_0 = S_1 \times S_2 \times S_3 \sim E_i^4 \times E_\omega^2$ on 4D non-split ($d = -6$) $\mathbb{B}^2 \times \mathbb{B}^2$ family | `PROVED & VERIFIED BY SYMPY` |
| **4D Repolarization Theorem:** $\lambda = m\gamma^{-1} \in \mathcal{O}_F \cap F^\times_+$ yields a second polarization with SPLIT $d' = -1$ on every 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family (checked on all 8/8 `r13_a1` examples) | `PROVED & VERIFIED BY SYMPY` |
| $W_K(A)$ is algebraic on every 4D $\mathbb{B}^2 \times \mathbb{B}^2$ family (via repolarization + Markman `arXiv:2502.03415`) | `CONDITIONAL` (on Markman 2025) |
| Explicit complex $\widetilde{E} \in D^b(A_0)$ of line bundles with $\mathrm{ch}(\widetilde{E}) = \mathrm{ch}_3(\widetilde{E}) \in W_K(A_0) \setminus \{0\}$ | `PROVED & VERIFIED BY SYMPY` |
| $\mathrm{obs}_\kappa(\widetilde{E}) \in \ker(\sigma)$ has rank $2/4$ on $T_0 \mathcal{M}_4^{\mathrm{ns}}$ and $6/9$ on $T_0 \mathcal{M}_W^{\mathrm{ns}}$ (obstructed off product loci) | `NO-GO — PROVED & VERIFIED BY SYMPY` |
| Markman's split sheaf on $\mathcal{M}_4^{\mathrm{ns}}$ has $\sigma_2(\mathrm{obs}_{\kappa,\dot\alpha}) = -\frac{1}{2r}\kappa \lrcorner \Delta$ of **full rank $5/5$** on $T_0 \mathcal{M}_W^{\mathrm{ns}} / T_0 \mathcal{M}_4^{\mathrm{ns}}$ (obstructed even as a twisted sheaf/complex) | `NO-GO — PROVED & VERIFIED BY SYMPY` |
| Mukai-norm / Spinor-factorization discriminant obstruction kills Markman-style $K$-secant tensor products on all genuinely non-split ($\rho = 1$) Weil sixfolds | `NO-GO — PROVED & VERIFIED BY SYMPY` |
| Non-split ($\rho = 1$) Weil sixfold algebraicity via non-factorized / non-secant rigid sheaves or complexes | `OPEN` |
