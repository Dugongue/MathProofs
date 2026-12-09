# Round 7 Slot 3 Report: Higher-Dimensional Ambient Pushforwards (Kollár–Voisin & Voisin Spread on $A_6 \times A_6$), Middle-Dimensional Smoothability, and Real Weil Sixfold Obstructions

**Epistemic Tags:** `PROVED` / `VERIFIED BY SYMPY` / `NO-GO` / `CONDITIONAL` / `OPEN`  
**Verification Script:** `work/r7_a3_real_weil_and_kv_smoothing.py` (all assertions pass with exit code `0`)  
**Verified Literature Citations:** Kollár–Voisin (`arXiv:2311.04714`), Benoist Bourbaki (`arXiv:2407.04000`), Benoist–Voisin (`arXiv:2405.12620`), Voisin (`arXiv:2408.06893`), Benoist–Debarre (`arXiv:2205.12761`), Markman (`arXiv:2502.03415`), Benoist–Wittenberg (`arXiv:1801.00872`, `arXiv:1801.00873`), Benoist (`arXiv:2209.03685`). *(Note: Misattributed/unverified arXiv IDs flagged by literature hygiene are strictly excluded.)*

---

## Executive Summary

Following the Round 6 **Universal Birational Hartogs No-Go Theorem** (which eliminated all proper birational modifications $\widetilde{A}_6 \to A_6$ as a route to smoothing isolated 2-plane nodes), we test **higher-dimensional ambient pushforwards** $f: Y \to A_6$ ($\dim Y = 6 + r$, $r \ge 1$) — specifically Kollár–Voisin (`arXiv:2311.04714`) smooth/flat pushforwards of Chern classes and Voisin diagonal-decomposition / universally defined cycles (`arXiv:2408.06893`) on $A_6 \times A_6$ — alongside middle-dimensional smoothability bounds and concise Benoist–Wittenberg real Weil obstructions:

1. **`PROVED / VERIFIED BY SYMPY` (`NO-GO`) — The $U(1)$-Determinant Obstruction on All Powers $A_{2n}^m$:** For any Weil $2n$-fold $A_{2n}$ (split or non-split $d = -2$), the unitary center $U(1) = \{z \cdot I_{2n} : z \in K^1\} \subset \mathrm{U}(n, n)$ fixes **every** generator of $\mathrm{NS}(A_{2n}^m)_{\mathbb{Q}}$ ($\omega_i$, $P_{\mathrm{id}, ij}$, $P_{\alpha, ij}$), **every** $K$-endomorphism graph $[\Gamma_\phi]$, **every** diagonal $[\Delta_I]$ (hence all Voisin universally defined cycles `arXiv:2408.06893`), and the fiber volume form, while acting on $W_K(A_{2n})$ with weights $z^{\pm 2n} \neq 1$. Consequently, **all $220$ degree-9 divisor monomials** on $A_6 \times A_6$ (and the entire divisor/diagonal/graph tautological ring on $A_6^m$) push forward under $(p_1)_*$ with **identically zero** projection onto $W_K(A_6)$.
2. **`PROVED / VERIFIED BY SYMPY` — The Smooth-Pushforward Leray–Albanese Theorem & Sharp $r \ge 3$ ($\dim Y \ge 9$) Threshold:** By the Griffiths–Schmid Schwarz Lemma for period domains, every smooth projective morphism $f: Y \to A_6$ is cohomologically isotrivial with finite monodromy. Passing to a finite étale isogeny $\widetilde{A}_6 \to A_6$ gives $H^*(\widetilde{Y}, \mathbb{Q}) \cong H^*(A_6, \mathbb{Q}) \otimes H^*(F, \mathbb{Q})$. Expanding divisor products $f_*(D_1 \cdots D_{3+r})$ proves:
   - **Strict `NO-GO` for $r \in \{1, 2\}$ ($\dim Y \in \{7, 8\}$):** No smooth curve or surface fibration over $A_6$ can ever realize $W_K(A_6)$ via divisor-product pushforwards (the required $U(1)$-charge-$6$ term forces $s = r - 3 < 0$).
   - **Exact Circularity Equivalence for $r \ge 3$ ($\dim Y \ge 9$):** The unique charge-$6$ term is $(p, q, s) = (0, 6, r - 3)$, which is nonzero **if and only if** $\int_{A_6} w_{\mathrm{prim}} \wedge (\mathrm{alb}_F)_*(\delta_1 \cdots \delta_{r-3}) \neq 0$ — i.e., if and only if the fiber $F$ **already** maps an algebraic 3-cycle into $A_6$ with nonzero Weil component.
   - **Exact Non-Circular Escape Hatches:** Any genuine higher-dimensional pushforward realizing non-split $d = -2$ Weil classes on $A_6$ MUST either (a) use a **non-smooth flat morphism** $f: Y \to A_6$ (with nontrivial discriminant divisor $\Delta_f \subset A_6$, breaking Griffiths–Schmid isotriviality), or (b) push forward a **higher-rank vector bundle Chern class $c_{3+r}(\mathcal{E})$** NOT in $\mathrm{Sym}^* \mathrm{NS}(Y)$ (generalizing Markman's secant-sheaf construction `arXiv:2502.03415` from split $d = -1$ to non-split $d = -2$).
3. **`PROVED / VERIFIED BY SYMPY` — Fulton–Lazarsfeld Shift Bound vs. Thom/Wu/HRR Parity on $A_{2n}$:** For any smooth embedded $n$-fold $Z \hookrightarrow A_{2n}$, topological Thom/Wu/HRR congruences reduce to $[Z]^2 \equiv 0 \pmod 2$, which is **automatically satisfied** by all $(m, M)$ since $H^{2n}(A_{2n}, \mathbb{Z})$ is an even lattice. On $A_6$, the sharp geometric obstruction to direct smooth realization of $m w_{\mathrm{prim}} + M \omega^3$ is instead **Fulton–Lazarsfeld positivity**: because $T_{A_6}$ is trivial, $N_{Z/A_6}$ is globally generated, forcing $[Z]^2 = \int_Z c_3(N) \ge 0$, whereas $w_{\mathrm{prim}}^2 < 0$ by Hodge–Riemann ($w_{\mathrm{prim}}^2 = -18$ for $\mathcal{O}_K = \mathbb{Z}[\zeta_3]$, $-32$ for $\mathbb{Z}[i]$). Thus $M = 0$ is impossible for any $m \neq 0$, forcing $|M| \ge \frac{\sqrt{5}}{20}|m|$ for non-split $d = -2$ ($|M_{\min}| \ge \frac{3\sqrt{10}}{10}|m|$ for split $\omega^3/6$).
4. **`PROVED / VERIFIED BY SYMPY` — Real Weil Sixfolds (Benoist–Wittenberg & Steenrod Obstructions):**
   - **Type I ($K$-linear $F_\infty$) Split-Discriminant Obstruction:** Any $K$-linear real structure preserving the polarization forces $h(F_\infty^* x, F_\infty^* y) = -h(x, y)$, hence $\det(h) = (-1)^n N_{K/\mathbb{Q}}(\det B)$ — **split Weil type only**. Non-split $d = -2$ Weil sixfolds ($K = \mathbb{Q}(\sqrt{-3})$) admit **only Type II ($K$-antilinear)** real structures (with 1-dimensional real Hodge Weil subspace $W_K(A_6)^{F_\infty = -1} = \mathbb{Q} w_{\mathrm{Im}}$).
   - **Sharp Order-Dependent Mod-2 Obstruction:** For maximal $\mathcal{O}_K = \mathbb{Z}[\zeta_3]$ (Type II), Hilbert 90 over $\mathbb{F}_4/\mathbb{F}_2$ forces $\lambda = 6, r = 0$ ($A_6(\mathbb{R}) \cong (S^1)^6$ connected) and $\mathrm{cl}_{\mathbb{R}}(w_{\mathrm{prim}}) = 0$ with zero $j \neq 3$ obstructions. In contrast, for Type II $\mathbb{Z}[i]$ or non-maximal $\mathbb{Z}[\sqrt{-3}]$ with $r = 6$ ($A_6(\mathbb{R}) \cong (S^1)^6 \times (\mathbb{Z}/2)^6$), $\mathrm{cl}_{\mathbb{R}}(w_{\mathrm{prim}}) \neq 0$ (20 monomials in $H^3$), AND $w_{\mathrm{prim}}$ carries **un-cancellable equivariant obstructions** in both $j = 5 > 3$ (violating Benoist's Steenrod vanishing $\mathrm{Sq}^2 \equiv 0$ on tori, `arXiv:2209.03685`) and $j = 1 < 3$ (violating Benoist–Wittenberg's $H^6_G(A_6(\mathbb{C}), \mathbb{Z}(3))_0$ vanishing, `arXiv:1801.00872`), proving **$2 \mid m$ for every real algebraic 3-cycle** representing $m w_{\mathrm{prim}} + M(\omega^3/6)$.

---

## 1. The $U(1)$-Determinant Obstruction on $A_6 \times A_6$ & Powers $A_{2n}^m$ (`PROVED / VERIFIED BY SYMPY`, `NO-GO`)

Let $(A_{2n}, \theta, \iota)$ be a very general polarized abelian $2n$-fold of Weil type for $K = \mathbb{Q}(\sqrt{-d_0})$ (split or non-split $d = -2$), with $V = H^1(A_{2n}(\mathbb{C}), \mathbb{Q}) \cong K^{2n}$, symplectic polarization $E(x, y) = \mathrm{Tr}_{K/\mathbb{Q}}(\sqrt{-d_0}\, h(x, y))$, and $V \otimes_{\mathbb{Q}} \mathbb{C} = V_+ \oplus V_-$ ($\iota(\sqrt{-d_0}) = \pm \sqrt{-d_0}$ on $V_\pm$).

Although the special Mumford–Tate (Hodge) group is $\mathrm{Hg}(A_{2n}) = \mathrm{SU}(V, h)$, the larger unitary group $\mathrm{U}(V, h) \subset \mathrm{Sp}(V, E)$ still acts by ring automorphisms on $H^*(A_{2n}^m, \mathbb{C})$. Consider the central circle:
$$U(1) := \bigl\{ z \cdot I_{2n} \in \mathrm{U}(V, h) : z \in \mathbb{C}^\times,\ |z| = 1 \bigr\},$$
acting on $V_+$ by $z$ and on $V_-$ by $z^{-1}$, and acting diagonally on every power $A_{2n}^m$.

### Theorem 1.1 ($U(1)$-Determinant No-Go for Divisor & Voisin-Spread Pushforwards on $A_{2n}^m$) `PROVED / VERIFIED BY SYMPY`

Let $A_{2n}$ be a very general Weil $2n$-fold ($n \ge 2$), and let $\mathrm{Taut}^*(A_{2n}^m) \subset H^*(A_{2n}^m, \mathbb{Q})$ be the subring generated by:
1. All divisor classes $\mathrm{NS}(A_{2n}^m)_{\mathbb{Q}} = \mathrm{span}\{p_i^* \omega,\ p_{ij}^* P_{\mathrm{id}},\ p_{ij}^* P_{\alpha}\}$ (pullbacks of the polarization $\omega$ and the Poincaré / $\alpha$-twisted Poincaré correspondence divisors),
2. All $K$-endomorphism graphs $[\Gamma_\phi] \subset A_{2n} \times A_{2n}$ ($\phi \in K$) and all small diagonals $[\Delta_I] \subset A_{2n}^m$ (including all universally defined cycles of Voisin `arXiv:2408.06893`, since $c_k(T_{A_{2n}}) = 0$ for $k \ge 1$).

Then for **every** $m \ge 1$ and **every** $\Gamma \in \mathrm{Taut}^{2(n + 2n(m-1))}(A_{2n}^m)$, the pushforward
$$(p_1)_*(\Gamma) \in H^{2n}(A_{2n}, \mathbb{Q})$$
has **identically zero** projection onto the Weil space $W_K(A_{2n})$.

**Proof (Verified in SymPy):**
1. Since $E(\iota(\alpha) x, y) = E(x, \iota(\bar{\alpha}) y) = -E(x, \iota(\alpha) y)$, both $E$ and $E(\iota(\alpha)\cdot, \cdot)$ pair $V_+$ strictly with $V_-$. Thus in an eigenbasis $\{u_j\}_{j=1}^{2n} \subset V_+$ (charge $+1$) and $\{v_j\}_{j=1}^{2n} \subset V_-$ (charge $-1$), every generator $\omega_i, P_{\mathrm{id}, ij}, P_{\alpha, ij}$ is a sum of $u \wedge v$ terms of **total $U(1)$-charge $0$**.
2. Every $K$-endomorphism graph $\Gamma_\phi$ and diagonal $\Delta_I$ commutes with the diagonal scalar action $(z, \dots, z)$, hence has **$U(1)$-charge $0$**.
3. The fiber volume form $\prod_{i=2}^m \omega_i^{2n} / (2n)!$ has $U(1)$-charge $(2n - 2n)(m-1) = 0$. Therefore $(p_1)_*: H^{2(n + 2n(m-1))}(A_{2n}^m, \mathbb{C}) \to H^{2n}(A_{2n}, \mathbb{C})$ preserves $U(1)$-charge, mapping $\mathrm{Taut}^*(A_{2n}^m)$ into the charge-$0$ subspace $H^{2n}(A_{2n}, \mathbb{C})^{U(1)}$.
4. On $W_K(A_{2n}) \otimes \mathbb{C} = \bigwedge^{2n} V_+ \oplus \bigwedge^{2n} V_-$, $z \in U(1)$ acts by **$z^{+2n}$ and $z^{-2n}$** (verified explicitly at the infinite-order norm-1 point $z_0 = \frac{-11 + 4\sqrt{-3}}{13} \in K^1$, where $z_0^{2n} \neq 1$). Hence $W_K(A_{2n}) \cap H^{2n}(A_{2n}, \mathbb{C})^{U(1)} = \{0\}$.
5. In particular, on $A_6 \times A_6$ ($n = 3, m = 2$), **all $\binom{9+3}{3} = 220$ degree-9 divisor monomials** $\omega_1^a \omega_2^b P_{\mathrm{id}}^c P_{\alpha}^d$ ($a + b + c + d = 9$) push forward to $\mathbb{Q}\omega^3$ with zero Weil component. $\square$

---

## 2. Kollár–Voisin Smooth Pushforwards $f: Y \to A_6$: The Leray–Albanese Theorem & $r \ge 3$ Threshold (`PROVED / VERIFIED BY SYMPY`)

By Kollár–Voisin (`arXiv:2311.04714`), on an abelian variety $A_6$, every algebraic 3-cycle is a **smooth pushforward of products of divisors** $f_*(D_1 \cdots D_{3+r})$ along some smooth projective morphism $f: Y \to A_6$ of relative dimension $r \ge 0$. We now determine the **exact** topological and Hodge-theoretic requirements on $(Y, f)$ for $f_*(D_1 \cdots D_{3+r})$ to hit $W_K(A_6)$.

### Theorem 2.1 (Smooth-Pushforward Leray–Albanese Theorem & Dimension Threshold on $A_6$) `PROVED / VERIFIED BY SYMPY`

Let $A_6$ be a very general Weil sixfold (split or non-split $d = -2$), and let $f: Y \to A_6$ be **any** smooth projective morphism of relative dimension $r \ge 1$ with smooth connected fiber $F$ ($\dim F = r$).

1. **Griffiths–Schmid Isotriviality:** Because the universal cover of $A_6$ is $\mathbb{C}^6$ and period domains $D$ have negatively curved horizontal holomorphic sectional curvature (Griffiths–Schmid Schwarz Lemma), every polarized $\mathbb{Q}$-VHS $R^k f_* \mathbb{Q}$ on $A_6$ is locally constant with **finite** monodromy. After base change along a finite étale isogeny $\pi: \widetilde{A}_6 \to A_6$ (which preserves $W_K$), Deligne's Leray degeneration yields a ring isomorphism of Hodge structures:
   $$H^*(\widetilde{Y}, \mathbb{Q}) \cong H^*(A_6, \mathbb{Q}) \otimes H^*(F, \mathbb{Q}).$$
2. **Sharp Relative-Dimension Threshold ($r \ge 3$, $\dim Y \ge 9$):** Every divisor $D \in \mathrm{NS}(\widetilde{Y})_{\mathbb{Q}}$ decomposes as $D = D_{2,0} + D_{1,1} + D_{0,2}$ in $(\mathrm{NS}(A_6) \otimes H^0(F)) \oplus (H^1(A_6) \otimes H^1(F))_{\mathrm{Hdg}} \oplus (H^0(A_6) \otimes \mathrm{NS}(F))$. Expanding $D_1 \cdots D_{3+r}$ in bidegree $(6, 2r)$ gives integer triples $(p, q, s) \ge 0$ with $2p + q = 6$ and $q + 2s = 2r$. Since $D_{2,0} \in \mathbb{Q}\omega$ has $U(1)$-charge $0$, achieving $U(1)$-charge $\pm 6$ in $H^6(A_6)$ **strictly requires $q = 6$**, hence $p = 0$ and $s = r - 3$:
   - **For $r \in \{1, 2\}$ ($\dim Y \in \{7, 8\}$):** $s = r - 3 < 0$ has **NO solution**. Thus **no smooth curve or surface fibration over $A_6$** can ever produce a nonzero Weil class as $f_*(D_1 \cdots D_{3+r})$ (`NO-GO`).
   - **For $r \ge 3$ ($\dim Y \ge 9$):** The unique $U(1)$-charge-$\pm 6$ term is $(p, q, s) = (0, 6, r - 3)$. Writing the $(1, 1)$-correspondences via the induced Albanese morphism $g: F \to A_6$, the projection formula yields:
     $$\bigl\langle w_{\mathrm{prim}},\ f_*(D_1 \cdots D_{3+r}) \bigr\rangle_{A_6} \neq 0 \iff \int_F g^*(w_{\mathrm{prim}}) \wedge \delta_1 \wedge \cdots \wedge \delta_{r-3} = \int_{A_6} w_{\mathrm{prim}} \wedge g_*(\delta_1 \cdots \delta_{r-3}) \neq 0$$
     for $\delta_i \in \mathrm{NS}(F)_{\mathbb{Q}}$.

**Verification Table (SymPy):**

| Rel. dim $r$ | $\dim Y = 6 + r$ | All bidegree-$(6, 2r)$ triples $(p, q, s)$ | Charge-6 ($q = 6$) solutions | Verdict for $f_*(D_1 \cdots D_{3+r}) \to W_K(A_6)$ |
| :---: | :---: | :--- | :--- | :--- |
| $1$ | $7$ | $(2,2,0),\ (3,0,1)$ | $\emptyset$ | **`NO-GO`** (impossible) |
| $2$ | $8$ | $(1,4,0),\ (2,2,1),\ (3,0,2)$ | $\emptyset$ | **`NO-GO`** (impossible) |
| $3$ | $9$ | $(0,6,0),\ (1,4,1),\ (2,2,2),\ (3,0,3)$ | $(0,6,0)$ | Nonzero $\iff g_*([F])$ already hits $W_K(A_6)$ |
| $4$ | $10$ | $(0,6,1),\ (1,4,2),\ (2,2,3),\ (3,0,4)$ | $(0,6,1)$ | Nonzero $\iff g_*(\delta_1)$ already hits $W_K(A_6)$ |
| $r \ge 3$ | $6 + r$ | $(p, 6-2p, r-3+p)$ | $(0, 6, r-3)$ | Equivalent to 3-cycle $g_*(\delta_1 \cdots \delta_{r-3})$ on $A_6$ |

### Strategic Corollary: The Exact Two Non-Circular Escape Hatches
Theorem 1.1 and Theorem 2.1 together prove that **smooth divisor-product pushforwards** $f_*(D_1 \cdots D_{3+r})$ (including all projective bundles $\mathbb{P}(\mathcal{F}) \to A_6$ with $\mathcal{F}$ of $\mathrm{U}(3,3)$-invariant Chern classes, all powers $A_6^m$, and all smooth fibrations of relative dimension $r \le 2$) are **either strictly obstructed or circular** (requiring a fiber $F$ that already maps a 3-cycle into $A_6$ hitting $W_K(A_6)$). Therefore, any non-circular Kollár–Voisin pushforward construction of non-split $d = -2$ Weil classes on $A_6$ **must** use one of two mechanisms:
1. **Higher-Rank Non-Decomposable Chern Classes $f_*(c_{3+r}(\mathcal{E}))$:** A vector bundle / coherent sheaf $\mathcal{E}$ on a smooth family $Y \to A_6$ (e.g., $A_6 \times M$ for a moduli space $M$) whose higher Chern classes $c_k(\mathcal{E})$ ($k \ge 2$) lie **outside** $\mathrm{Sym}^* \mathrm{NS}(Y)$ — this is precisely how Markman's secant-sheaf construction (`arXiv:2502.03415`) works for split $d = -1$.
2. **Non-Smooth Flat Pushforwards $f: Y \to A_6$:** A flat projective morphism with a **nontrivial discriminant divisor** $\Delta_f \subset A_6$, which breaks Griffiths–Schmid isotriviality and allows nontrivial monodromy of $R^k f_* \mathbb{Q}$ over $A_6 \setminus \Delta_f$.

---

## 3. Middle-Dimensional Smoothability: Fulton–Lazarsfeld Shift Bounds vs. Thom/Wu/HRR Parity (`PROVED / VERIFIED BY SYMPY`)

For a smooth embedded $n$-fold $Z \hookrightarrow A_{2n}$ representing $m w_{\mathrm{prim}} + M \omega^n$, triviality of $T_{A_{2n}}$ gives $c(T_Z) \cdot c(N_{Z/A_{2n}}) = 1$, hence $p_1(T_Z) = -p_1(N_Z)$ and $[Z]^2 = \int_Z c_n(N_{Z/A_{2n}})$.

### Proposition 3.1 (Thom / Wu / HRR Parity is Automatic; Fulton–Lazarsfeld Positivity is Sharp on $A_6$) `PROVED / VERIFIED BY SYMPY`

1. **Exact Chern/Todd Identities (Verified in SymPy):**
   - $n = 2$ ($A_4$): $[Z]^2 = c_1^2 - c_2 = 12\chi(\mathcal{O}_Z) - 2 c_2 \equiv 0 \pmod 2$.
   - $n = 3$ ($A_6$): $[Z]^2 = -c_1^3 + 2 c_1 c_2 - c_3 = 48\chi(\mathcal{O}_Z) - (c_1^3 + c_3) \equiv 0 \pmod 2$ (using Wu $c_1^3 \equiv 0 \pmod 2$ and $\chi(\Omega^1_Z) = \frac{c_1 c_2 - 12 c_3}{24} \in \mathbb{Z} \implies c_3 \equiv 0 \pmod 2$).
   - $n = 4$ ($A_8$): $[Z]^2 - 720\chi(\mathcal{O}_Z) = 2 c_1^4 - 7 c_1^2 c_2 - 2 c_2^2 + c_1 c_3 \equiv c_1(c_1 c_2 + c_3) \equiv 0 \pmod 2$ (using Wu $\mathrm{Sq}^2(w_2 w_4) = w_2 w_6 = w_2^2 w_4 \implies c_1^2 c_2 \equiv c_1 c_3 \pmod 2$).
   - **Verdict on Parity:** Because the intersection form on $H^{2n}(A_{2n}, \mathbb{Z}) = \bigwedge^{2n} \mathbb{Z}^{4n}$ is **already even** (indeed $w_{\mathrm{prim}}^2$ and $(\omega^n)^2$ are all even), the Thom/Wu/HRR parity congruence $[Z]^2 \equiv 0 \pmod 2$ imposes **zero** parity obstruction on $(m, M)$ for $n = 2, 3, 4$.
2. **Fulton–Lazarsfeld Positivity Shift Bound on $A_6$:** Because $T_{A_6} \cong \mathcal{O}_{A_6}^{\oplus 6}$ is globally generated, its quotient $N_{Z/A_6}$ is **globally generated** for **every** smooth subvariety $Z \hookrightarrow A_6$. By Fulton–Lazarsfeld positivity, $[Z]^2 = \int_Z c_3(N_{Z/A_6}) \ge 0$ unconditionally (and in fact for any effective 3-cycle via translation). On the other hand, by the Hodge–Riemann bilinear relations on $A_6$, $w_{\mathrm{prim}}^2 < 0$! Hence for $Z \equiv m w_{\mathrm{prim}} + M \omega^3$:
   $$[Z]^2 = M^2 (\omega^3)^2 + m^2 w_{\mathrm{prim}}^2 \ge 0 \implies |M| \ge \sqrt{\frac{|w_{\mathrm{prim}}^2|}{(\omega^3)^2}}\, |m| > 0 \quad (m \neq 0).$$

**Exact SymPy Table of Self-Intersections & Smoothability Stratification ($n = 2, 3, 4$):**

| Ambient | Order / Model | $w_{\mathrm{prim}}^2$ | $(\omega^n)^2$ | $(\omega^n/n!)^2$ | Effective/Smooth Shift Bound | Smoothability Status (`2311.04714`, `2205.12761`, `2405.12620`) |
| :--- | :--- | :---: | :---: | :---: | :--- | :--- |
| $A_4$ ($n=2$) | $\mathbb{Z}[i]$ / $\mathbb{Z}[\sqrt{-3}]$ | $+8$ / $+72$ | $24$ | $6$ | None ($w_{\mathrm{prim}}^2 > 0$) | **Integrally smoothable** in $\mathrm{CH}^2(A_4)$ (Kleiman–Porteous codim $6 > 4$). |
| $A_6$ ($n=3$) | $\mathcal{O}_K = \mathbb{Z}[\zeta_3]$ (split) | **$-18$** | $720$ | $20$ | $\|M_{\min}\| \ge \frac{3\sqrt{10}}{10}\|m\| \approx 0.949\|m\|$ | $2[Z]$ smoothable (Kleiman $(3-1)!=2$, Porteous $8 > 6$); $m=1$ **OPEN** (codim-2 $\theta^2/2$ obstructed by `2205.12761`). |
| $A_6$ ($n=3$) | $\mathcal{O}_K = \mathbb{Z}[\zeta_3]$ ($d = -2$) | **$-18$** | $1440$ | — | $\|M\| \ge \frac{\sqrt{5}}{20}\|m\| \approx 0.112\|m\|$ | Pure Weil class ($M = 0$) **IMPOSSIBLE** for smooth/effective 3-cycles. |
| $A_6$ ($n=3$) | $\mathbb{Z}[i]$ / $\mathbb{Z}[\sqrt{-3}]$ | **$-32$** / **$-288$** | $720$ | $20$ | $\|M_{\min}\| \ge 1.265\|m\|$ / $3.795\|m\|$ | Same Fulton–Lazarsfeld positivity wall. |
| $A_8$ ($n=4$) | $\mathbb{Z}[i]$ / $\mathbb{Z}[\sqrt{-3}]$ | $+128$ / $+10368$ | $40320$ | $70$ | None ($w_{\mathrm{prim}}^2 > 0$) | **Both** Whitney ($2d < 8$) & Hironaka ($d \le 3$) fail; Kleiman needs $3!=6$; $\mathbb{Q}$-smoothability conditionally obstructed (`2405.12620`). |

*(Cross-Check with Benoist–Debarre `arXiv:2205.12761`: For a codimension-2 smooth 4-fold $Z \hookrightarrow A_6$ with $[Z] = \theta^2/2$ and $c_1(N) = a\theta|_Z$, SymPy verifies $\chi(\mathcal{O}_Z) = \frac{12a^4 - 9a^2 + 1}{4} \in \mathbb{Z}$, forcing $a$ **odd** — reproducing the exact parity step of Benoist–Debarre's dim-6 integral non-smoothability obstruction.)*

---

## 4. Real Weil Sixfolds & Benoist–Wittenberg Real Integral Hodge Obstructions (`PROVED / VERIFIED BY SYMPY`)

Let $(A_{2n}, \theta, \iota, F_\infty)$ be a real polarized Weil $2n$-fold ($F_\infty^* \omega = -\omega$). There are exactly two types of $K$-compatible real structures:

### Theorem 4.1 (Split-Discriminant Obstruction for Type I & Comessatti Classification) `PROVED / VERIFIED BY SYMPY`

1. **Type I ($K$-linear: $F_\infty \circ \iota(a) = \iota(a) \circ F_\infty$):** Polarization reversal forces $h(F_\infty^* x, F_\infty^* y) = -h(x, y)$, so $V^\pm = \ker(F_\infty^* \mp 1)$ are maximal totally isotropic $K$-subspaces of dimension $n$. Hence $h$ is hyperbolic with
   $$\det(h) = (-1)^n N_{K/\mathbb{Q}}(\det B) \equiv (-1)^n \pmod{N_{K/\mathbb{Q}}(K^\times)}.$$
   **Conclusion (`NO-GO`):** A **non-split** Weil sixfold ($K = \mathbb{Q}(\sqrt{-3})$, $d = -2$, since $2 \notin N_{K/\mathbb{Q}}(K^\times)$ mod $3$) **cannot admit any Type I ($K$-linear) real structure**. On split models where Type I exists, $F_\infty^*$ acts as $(-1)^n$ on **all** of $W_K(A_{2n})$ (2-dimensional real Hodge Weil space).
2. **Type II ($K$-antilinear: $F_\infty \circ \iota(a) = \iota(\bar{a}) \circ F_\infty$):** Here $h(F_\infty^* x, F_\infty^* y) = \overline{h(x, y)}$, so $q = h|_{V^+}$ is a symmetric $\mathbb{Q}$-form of signature $(n, n)$ realizing **both** split ($d = -1$) and non-split ($d = -2$, e.g. $q = \mathrm{diag}(1,1,2,-1,-1,-1)$) discriminants. On $W_K(A_{2n})$, $F_\infty^*$ has eigenvalues $\{+1, -1\}$, giving a **1-dimensional** real Hodge Weil subspace ($w_{\mathrm{Re}}$ for $n$ even; $w_{\mathrm{Im}}$ for $n = 3$).
3. **Real Locus $A_6(\mathbb{R}) \cong (S^1)^6 \times (\mathbb{Z}/2)^r$ ($r = 6 - \mathrm{rank}_{\mathbb{F}_2}((1 + F_\infty^*) \bmod 2)$):**
   - For maximal $\mathcal{O}_K = \mathbb{Z}[\zeta_3]$ (Type II): $F_\infty^*$ is $\mathbb{F}_4$-semilinear on $H_1(A_6, \mathbb{Z}/2) \cong \mathbb{F}_4^6$, forcing $\lambda = 6$ and **$r = 0$** ($A_6(\mathbb{R}) \cong (S^1)^6$ is **always connected**).
   - For $\mathbb{Z}[i]$ or non-maximal $\mathbb{Z}[\sqrt{-3}]$ (Type II): $\lambda = 0$, **$r = 6$** ($A_6(\mathbb{R}) \cong (S^1)^6 \times (\mathbb{Z}/2)^6$).

### Theorem 4.2 (Benoist–Wittenberg & Steenrod Mod-2 Obstruction on Type II Weil Sixfolds) `PROVED / VERIFIED BY SYMPY`

Let $\mathrm{res}: H^6_G(A_6(\mathbb{C}), \mathbb{Z}/2) \to \bigoplus_{j=0}^6 H^j(A_6(\mathbb{R}), \mathbb{Z}/2) h^{6-j}$ be the equivariant restriction map. Because every Steenrod square $\mathrm{Sq}^k$ ($k \ge 1$) vanishes identically on the real torus cohomology $H^*(A_6(\mathbb{R}), \mathbb{Z}/2) = \bigoplus \bigwedge^*_{\mathbb{F}_2}(t_1, \dots, t_6)$, any **real algebraic 3-cycle** $Z \in \mathrm{CH}^3(A_6)$ must satisfy $\mathrm{res}_j(\mathrm{cl}_G(Z)) = 0$ for **all $j \neq 3$** (vanishing for $j < 3$ by Benoist–Wittenberg `arXiv:1801.00872`, and for $j > 3$ by Benoist's Steenrod compatibility `arXiv:2209.03685`).

- **Maximal $\mathcal{O}_K = \mathbb{Z}[\zeta_3]$ (Type II, $r = 0$, split or non-split $d = -2$):** In the Comessatti swap basis $\{u_j, v_j\}$, $w_{\mathrm{prim}} = (\Omega_+ - \Omega_-)/(\zeta_3 - \zeta_3^2)$ contains **zero** diagonal monomials $\prod_{j \in I} (u_j \wedge v_j)$. Hence $\mathrm{cl}_{\mathbb{R}}(w_{\mathrm{prim}}) = 0 \in H^3((S^1)^6, \mathbb{Z}/2)$ and all $j \neq 3$ obstructions vanish.
- **$\mathbb{Z}[i]$ or non-maximal $\mathbb{Z}[\sqrt{-3}]$ (Type II, $r = 6$, including non-split $d = -2$ for $\mathbb{Z}[\sqrt{-3}]$):** Modulo $2$, $w_{\mathrm{prim}} \equiv \sum_{|I| \in \{1, 3, 5\}} x_{I^c} \wedge y_I$ restricts to nonzero classes in $j = 5$ (6 monomials, $\epsilon$-degree $1$), $j = 3$ (20 monomials $\implies \mathrm{cl}_{\mathbb{R}}(w_{\mathrm{prim}}) \neq 0$), and $j = 1$ (6 monomials, $\epsilon$-degree $5$). Because any equivariant lift ambiguity $h \cdot \beta$ ($\beta \in H^5_G$) contributes polynomials in $\epsilon_1, \dots, \epsilon_6$ of degree $\le 5 - j < 6 - j$ in $H^j(A_6(\mathbb{R}), \mathbb{Z}/2) h^{6-j}$, **both the $j = 5$ (Steenrod $\mathrm{Sq}^2 = 0$) and $j = 1$ (Benoist–Wittenberg $H^6_G(\cdot)_0$) obstructions are canonically un-cancellable**. Since $\omega^3/6$ is purely $j = 3$, **every real algebraic 3-cycle $Z \in \mathrm{CH}^3(A_6)$ with $[Z] = m w_{\mathrm{prim}} + M(\omega^3/6)$ must satisfy $2 \mid m$** (failure of the Real Integral Hodge Conjecture for primitive Weil classes!).
