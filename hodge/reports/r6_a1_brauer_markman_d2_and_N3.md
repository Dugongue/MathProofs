# Round 6 (Slot 1) Report: Brauer-Twisted Markman Lattice Obstruction for Non-Split ($d = -2$) Weil Sixfolds, $G_{32}$ Boundary $N^3$-Projection No-Go, and $G_{34}$ Parity Lock

**Script:** `../work/r6_brauer_markman_d2_and_N3.py` (100% exact arithmetic over $\mathbb{Q}$ and $\mathbb{Q}(\sqrt{-3})$ via SymPy `DomainMatrix` and exact Hilbert-symbol / Clifford-invariant routines; exits with code `0`).

---

## Executive Verdict

1. **BRAUER-TWISTED MARKMAN / MUKAI LATTICE $\widetilde{H}(B, \alpha)$ CANNOT REACH NON-SPLIT ($d = -2$) WEIL SIXFOLDS [PROVED & VERIFIED BY SYMPY — NO-GO]:**
   - **Exact Rational Isometry Theorem:** For any abelian 3-fold $B$ and any 2-torsion Brauer class $\alpha = \exp(2\pi i \beta) \in \mathrm{Br}(B)[2]$ ($\beta \in \frac{1}{2} H^2(B, \mathbb{Z})$), the $B$-field twist $\exp(\beta)$ acts as a **unipotent rational isometry** ($\det = 1$) on **both** the weight-1 Mukai quadratic space $(V_B \otimes \mathbb{Q}, q_B) = (H^1(B, \mathbb{Q}) \oplus H^1(B^\vee, \mathbb{Q}), q_B) \cong U^{\oplus 6}$ (verified symbolically over all $15$ parameters $\beta \in \frac{1}{2}\bigwedge^2 \mathbb{Z}^6$) and the $32$-dimensional symplectic Mukai lattice $(H^{\mathrm{even}}(B, \mathbb{Q}), M_{\mathrm{even}})$ (verified explicitly for $\beta = \frac{1}{2}(e_1\wedge e_2 + e_3\wedge e_4 + e_5\wedge e_6)$, which twists only the *integral* lattice with denominators $\{1, 2, 4, 8\}$).
   - **Exact Clifford / Hasse–Witt Obstruction in $\mathrm{Br}(\mathbb{Q})[2]$:** For a Weil sixfold $A$ over $K = \mathbb{Q}(\sqrt{-D})$ with Hermitian form $h$ of signature $(3, 3)$ and discriminant $\delta(A) = \det_K(h) \in \mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$, the underlying 12-dimensional rational quadratic space $(H^1(A, \mathbb{Q}), q_h)$ ($q_h = \mathrm{Re}(h)$) always has square determinant $\det_{\mathbb{Q}}(q_h) \in (\mathbb{Q}^\times)^2$, but its **normalized Clifford invariant** is
     $$c_p(q_h) = (-\delta(A),\, -D)_p \in \{\pm 1\} \qquad (\forall\text{ places } p \text{ of } \mathbb{Q}).$$
     - For **split** Weil sixfolds ($\delta = -1$): $c_p(q_h) = +1$ for all $p$, matching $(V_B \otimes \mathbb{Q}, q_B) \cong U^{\oplus 6}$ (split Clifford algebra $C^+(V_B \otimes \mathbb{Q}) \cong M_{32}(\mathbb{Q}) \times M_{32}(\mathbb{Q})$).
     - For **non-split** Weil sixfolds over $\mathbb{Q}(\sqrt{-3})$ ($\delta = -2$, including our actual $G_{32}$ ($r=13$) parabolic Hermitian form $H_{\mathrm{par}}$ with $\det = -3/2$):
       $$c_2(q_h) = (2, -3)_2 = -1, \qquad c_3(q_h) = (2, -3)_3 = -1, \qquad c_p(q_h) = +1 \;\; (p \ge 5, \infty),$$
       so $C^+(H^1(A, \mathbb{Q}), q_h) \cong M_{16}(Q_{2,3}) \times M_{16}(Q_{2,3})$ where $Q_{2,3} = \left(\frac{2, -3}{\mathbb{Q}}\right) \in \mathrm{Br}(\mathbb{Q})[2]$ is the **non-split** quaternion division algebra ramified at $\{2, 3\}$.
   - **Non-Principal Polarization Lock:** Equipping $B$ with a non-principal polarization $\lambda$ of type $(1, 1, 2)$ — or *any* type $(d_1, d_2, d_3)$ — still gives $\det_K(\sqrt{-3}\, E_\lambda) = -27 (d_1 d_2 d_3)^2 \equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$ (**always split**), and leaves $(V_B \otimes \mathbb{Q}, q_B) \cong U^{\oplus 6}$ unchanged.
   - **Structural Consequence:** No Brauer twist $\alpha \in \mathrm{Br}(B)[2]$ and no non-principal polarization on an abelian 3-fold $B$ can ever produce a non-split ($d = -2$) Weil sixfold via Markman's $\mathrm{Spin}(6,6)$-spinor mechanism. The true arithmetic obstruction is the Brauer class $[Q_{2,3}] \in \mathrm{Br}(\mathbb{Q})[2]$: the smallest rational half-spinor module for $C^+(H^1(A, \mathbb{Q}), q_h)$ has dimension **$64$** (a $16$-dimensional $Q_{2,3}$-module), **not** $32 = \dim H^{\mathrm{even}}(B, \mathbb{Q})$.

2. **$G_{32}$ ($r = 13$) BOUNDARY $N^3$-PROJECTION TEST FAILS TO SEPARATE $W_K(A_t)$ FROM $\mathbb{Q}\omega^3$ [PROVED & VERIFIED BY SYMPY — NO-GO]:**
   - Computing $H_{\mathrm{par}}$ ($\det = -3/2$, signature $(3,3)$) and the 4 exact Artin full-twist transvections $N_k = T_k - I_6$ ($k = 1, 2, 3, 4$) in a **single common basis** of $H^1_{\mathrm{par}}(\mathbb{P}^1 \setminus D, \mathbb{V}_\rho) \cong K^6$, we prove two independent fatal obstructions to the proposed $N^3$-projection detector in $\mathrm{Gr}^W_{12} H^6_{\lim}(A_t)$:
     1. **Boundary Rank Obstruction (Specific to $G_{32}$):** The 4 rank-1 transvections satisfy $[N_j, N_k] = 0$ and $N_j N_k = 0$ identically, and their images span only a **$2$-dimensional** isotropic subspace of $(K^6, H_{\mathrm{par}})$ (not $3$-dimensional). Consequently, for any generic $N = \sum \lambda_k N_k$ in the monodromy cone, $\mathrm{rank}_K(N) = 2$, $\mathrm{rank}_{\mathbb{C}}(N \oplus \bar{N}) = 4$, the top nonzero power on $H^6_{\lim}$ is $\widetilde{N}^4$, and **$\mathrm{Gr}^W_{12} H^6_{\lim}(A_t) = 0$** (the highest nonzero weight piece is $\mathrm{Gr}^W_{10}$ of dimension $6$).
     2. **Universal Monodromy-Invariance Obstruction (All Ranks $r_K \in \{1, 2, 3\}$, Even Maximal Unipotent Boundaries):** Because every unipotent monodromy $T_k \in \mathrm{SU}(H_{\mathrm{par}})$ has $\det_V(T_k) = 1$ and preserves the polarization $\omega$, **both** $W_K(A_t) = (\bigwedge^6 V \oplus \bigwedge^6 \bar{V})_{\mathbb{Q}}$ and $\mathbb{Q}\omega^3 \subset \bigwedge^3 V \otimes \bigwedge^3 \bar{V}$ are **identically annihilated** by $\widetilde{N}$ ($\widetilde{N}(W_K) = 0$ and $\widetilde{N}(\omega^3) = 0$, verified via exact `DomainMatrix` arithmetic over $\mathbb{Q}(\sqrt{-3})$). Moreover, **neither** class lies in $\mathrm{Im}(\widetilde{N})$ (for $W_K$, $\mathrm{Im}(\widetilde{N}) \cap \bigwedge^6 V = \{0\}$; for $\omega^3$, the $H_{\mathrm{par}}$-invariant self-pairing $\langle \omega^3, \omega^3 \rangle_H = 20 \neq 0$, whereas $\mathrm{Im}(\widetilde{N}) = \ker(\widetilde{N})^{\perp_H}$). Hence **both** $W_K(A_t)$ and $\mathbb{Q}\omega^3$ sit purely in **$\mathrm{Gr}^W_6 H^6_{\lim}(A_t)$** (weight $6$) and are identically orthogonal to $\mathrm{Gr}^W_{12}$ (and to all $\mathrm{Im}(\widetilde{N}^k)$, $k \ge 1$).
   - **Correct Replacement Detector:** At the nodal boundary $\Delta_{\mathrm{node}}$, $W_K(A_t)$ and $\mathbb{Q}\omega^3$ are separated inside the **pure weight-6 piece** $\mathrm{Gr}^W_6 H^6_{\lim}(A_t)$ (dimension $248$ at $r_K = 2$; dimension $400$ at $r_K = 3$) by their disjoint $K$-character bidegrees: $(6, 0) \oplus (0, 6)$ vs. $(3, 3)$.

3. **$G_{34}$ ($d = 6$, RANK BUDGET $18$) HITS THE EXACT SAME PARITY LOCK FOR $r \ge 14$ (2D+ FIBERS), WITH $r_{\max}(G_{34}) = 13$ [PROVED & VERIFIED BY SYMPY — NO-GO FOR 2D+ FIBERS]:**
   - Explicitly constructing $G_{34} \subset \mathrm{U}(6, \mathbb{Q}(\sqrt{-3}))$ via its $126$ order-2 reflection lines ($756$ roots of norm$^2 = 6$, verified single orbit) — noting $Z(G_{34}) = \mu_6$ already contains $\mu_3$ — we verify:
     - Every reflection has $\det_{\mathrm{loc}}(R_v) = 6 \cdot 2 = 12 = 2^2 \cdot 3 \implies v_2 = 0 \pmod 2$.
     - Every element of rank $\le 4$ lies in a rank-$\le 4$ parabolic subgroup (all of which embed in $G_{33}$), hence has $v_2(\det_{\mathrm{loc}}(g)) \equiv 0 \pmod 2$ (0 odd-inert-prime classes across all sampled rank 1–4 elements).
     - The only odd-$v_2$ classes of rank $5$ ($\mathrm{ex} = 4$) have $\Delta(g) = \pm \frac{1}{2} \neq 0$ and $\det(g) = +1$, violating both $\sum \Delta = 0$ and $\prod \det = 1$ at $r = 14$ ($13$ reflections + $1$ rank-5 element).
     - Thus **$G_{34}$ has ZERO balanced $(3,3)$ non-split families for $r \ge 14$ (2D+ fibers)**, closing the **entire** Shephard–Todd primitive complex reflection group list over $\mathbb{Q}(\sqrt{-3})$ for $\ge 2$D-fiber non-split Weil sixfolds!
     - *(Bonus)* At $r = 13$ (1D fibers), $G_{34}$ **does** possess a rank-6 odd-$v_2$ class with angles $(\tfrac{1}{6}, \tfrac{1}{3}, \tfrac{1}{3}, \tfrac{1}{2}, \tfrac{5}{6}, \tfrac{5}{6})$, $\mathrm{age} = 3$, $\Delta = 0$, $\det = +1$, which pairs with $12$ reflections to give a non-split ($d = -2$) 1D-fiber family ($r_{\max}(G_{34}) = 13$).

---

## 1. Brauer-Twisted Markman / Mukai Lattice $\widetilde{H}(B, \alpha)$ vs. Non-Split ($d = -2$) Weil Sixfolds [PROVED & VERIFIED BY SYMPY]

### 1.1 Exact Rational Isometry of $B$-Field Twists $\exp(\beta)$

Let $B$ be a complex abelian 3-fold. In Markman's spinorial / Orlov framework (`arXiv:2502.03415`, `2509.23403`), the ambient orthogonal lattice is the weight-1 rank-12 hyperbolic lattice
$$V_B := H^1(B, \mathbb{Z}) \oplus H^1(B^\vee, \mathbb{Z}) = H^1(B, \mathbb{Z}) \oplus H^1(B, \mathbb{Z})^*, \qquad q_B\big((x, \xi), (y, \eta)\big) = \xi(y) + \eta(x),$$
of signature $(6, 6)$ and discriminant $\det(Q_B) = +1$. Its half-spinor representations are the $32$-dimensional lattices $H^{\mathrm{even}}(B, \mathbb{Z})$ and $H^{\mathrm{odd}}(B, \mathbb{Z})$, where the Mukai pairing on $H^{\mathrm{even}}(B, \mathbb{Z}) = H^0 \oplus H^2 \oplus H^4 \oplus H^6$,
$$\langle v, w \rangle_{\mathrm{Mukai}} = \int_B v^\vee \wedge w = v_0 w_6 - v_2 \wedge w_4 + v_4 \wedge w_2 - v_6 w_0,$$
is **skew-symmetric** and unimodular ($\det(M_{\mathrm{even}}) = 1$), matching the symplectic self-duality of $\Delta^+(\mathrm{Spin}(6,6))$.

Let $\alpha = \exp(2\pi i \beta) \in \mathrm{Br}(B)[2]$ be **any** 2-torsion Brauer class represented by a rational $B$-field $\beta \in \frac{1}{2} H^2(B, \mathbb{Z})$.

**Proposition 1.1 (Rational Isometry of Brauer Twists) [PROVED & VERIFIED BY SYMPY]:**
1. *On $V_B \otimes \mathbb{Q}$, the $B$-field $\beta = \frac{1}{2}\sum_{1 \le i < j \le 6} b_{ij} e_i \wedge e_j$ acts via the unipotent shear $\exp(\beta)(x, \xi) = (x, \xi + B_{\mathrm{skew}} x)$ ($B_{\mathrm{skew}}^T = -B_{\mathrm{skew}}$), which satisfies symbolically in all $15$ parameters $b_{ij}$:*
   $$\det(\exp(\beta)|_{V_B}) = 1, \qquad \exp(\beta)^T Q_B \exp(\beta) = Q_B \quad \Longleftrightarrow \quad \exp(\beta) \in \mathrm{SO}(V_B \otimes \mathbb{Q}, q_B).$$
2. *On $H^{\mathrm{even}}(B, \mathbb{Q})$, the operator $\exp(\beta) = I + L_\beta + \frac{1}{2}L_\beta^2 + \frac{1}{6}L_\beta^3$ lies in $\mathrm{Spin}(V_B \otimes \mathbb{Q}, q_B) \subset \mathrm{Sp}(H^{\mathrm{even}}(B, \mathbb{Q}), M_{\mathrm{even}})$, satisfying $\det(\exp(\beta)) = 1$ and $\exp(\beta)^T M_{\mathrm{even}} \exp(\beta) = M_{\mathrm{even}}$. For $\beta = \frac{1}{2}(e_1\wedge e_2 + e_3\wedge e_4 + e_5\wedge e_6)$, $\widetilde{H}(B, \alpha) = \exp(\beta) H^{\mathrm{even}}(B, \mathbb{Z})$ differs from $H^{\mathrm{even}}(B, \mathbb{Z})$ only as an integral lattice (with denominators $\{1, 2, 4, 8\}$), while $\widetilde{H}(B, \alpha) \otimes \mathbb{Q} = H^{\mathrm{even}}(B, \mathbb{Q})$ and $(V_{B,\alpha} \otimes \mathbb{Q}, q_B) \cong_{\mathbb{Q}} U^{\oplus 6}$ remain unchanged.*

### 1.2 The Clifford / Hasse–Witt Obstruction Theorem in $\mathrm{Br}(\mathbb{Q})[2]$

Let $A$ be a Weil sixfold over $K = \mathbb{Q}(\sqrt{-D})$ with Hermitian form $h$ on $W = H^1(A, \mathbb{Q}) \cong K^6$ of signature $(3, 3)$ and discriminant $\delta(A) = \det_K(h) \in \mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$. Restricting scalars to $\mathbb{Q}$ equips $W_{\mathbb{Q}} = H^1(A, \mathbb{Q}) \cong \mathbb{Q}^{12}$ with the symmetric bilinear form $q_h(x, y) := \mathrm{Re}\, h(x, y)$ of signature $(6, 6)$.

**Theorem 1.2 (Exact Clifford-Invariant Obstruction for Non-Split Weil Sixfolds) [PROVED & VERIFIED BY SYMPY]:**
*For any Weil sixfold $A$ over $K = \mathbb{Q}(\sqrt{-D})$ with Hermitian discriminant $\delta(A) \in \mathbb{Q}^\times / N_{K/\mathbb{Q}}(K^\times)$:*
1. *$\det_{\mathbb{Q}}(q_h) \in (\mathbb{Q}^\times)^2$ (always a positive rational square).*
2. *At every place $p$ of $\mathbb{Q}$, the normalized Clifford invariant $c_p(q_h) := s_p(q_h) \cdot s_p(U^{\oplus 6}) = s_p(q_h) \cdot (-1, -1)_p \in \{\pm 1\}$ is given by the Hilbert symbol*
   $$c_p(q_h) = \big(-\delta(A),\, -D\big)_p.$$
3. *Consequently, $(H^1(A, \mathbb{Q}), q_h)$ is rationally isometric to the Mukai space $(V_B \otimes \mathbb{Q}, q_B) \cong U^{\oplus 6}$ **if and only if** $A$ is **split** ($\delta(A) \equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$).*
4. *For non-split Weil sixfolds over $\mathbb{Q}(\sqrt{-3})$ with $\delta(A) \equiv -2 \pmod{N_{K/\mathbb{Q}}(K^\times)}$ (verified explicitly in SymPy for both the diagonal model $\mathrm{diag}(1,1,1,-1,-1,-2)$ and the actual $G_{32}$ ($r = 13$) parabolic Hermitian form $H_{\mathrm{par}}$ with $\det = -3/2$):*
   $$c_2(q_h) = -1, \qquad c_3(q_h) = -1, \qquad c_p(q_h) = +1 \;\; (p \ge 5, \infty).$$
   *Its even Clifford algebra is $C^+(H^1(A, \mathbb{Q}), q_h) \cong M_{16}(Q_{2,3}) \times M_{16}(Q_{2,3})$, where $Q_{2,3} = \left(\frac{2, -3}{\mathbb{Q}}\right)$ is the non-split quaternion division algebra ramified at $\{2, 3\}$.*

*Proof.* Diagonalizing $h \cong \mathrm{diag}(a_1, \dots, a_6)$ ($a_i \in \mathbb{Q}^\times$) gives $q_h \cong \bigoplus_{i=1}^6 Q_i$ with $Q_i = \langle a_i, D a_i \rangle$. Each plane $Q_i$ has $\det(Q_i) = D$ and $s_p(Q_i) = (a_i, D a_i)_p = (a_i, -D)_p$. Therefore $\det(q_h) = D^6 (\prod a_i)^2 \in (\mathbb{Q}^\times)^2$, and by the orthogonal-sum formula for Hasse invariants:
$$s_p(q_h) = \prod_{i=1}^6 (a_i, -D)_p \cdot (D, D)_p^{\binom{6}{2}} = (\delta(A), -D)_p \cdot (-1, D)_p = (-\delta(A), -D)_p \cdot (-1, -1)_p.$$
Multiplying by $s_p(U^{\oplus 6}) = (-1, -1)_p^{15} = (-1, -1)_p$ yields $c_p(q_h) = (-\delta(A), -D)_p$. By the Hasse–Minkowski theorem, two non-degenerate quadratic forms over $\mathbb{Q}$ of the same rank ($12$), signature $(6,6)$, and square discriminant are rationally isometric iff they have identical Hasse invariants at all places $p$. By the norm theorem for quadratic fields, $(-\delta(A), -D)_p = +1$ for all $p$ iff $-\delta(A) \in N_{K/\mathbb{Q}}(K^\times)$, i.e., iff $A$ is split. $\square$

### 1.3 Non-Principal Polarizations $(1, 1, 2)$ on $B$ Also Stay Split [PROVED & VERIFIED BY SYMPY]

If an abelian 3-fold $B$ carries a non-principal polarization $\lambda: B \to B^\vee$ of type $(d_1, d_2, d_3)$ (e.g., $(1, 1, 2)$), with symplectic form $E_\lambda$ on $H^1(B, \mathbb{Q})$, then:
- The canonical symmetric pairing $q_B$ on $V_B = H^1(B, \mathbb{Z}) \oplus H^1(B^\vee, \mathbb{Z})$ is independent of $\lambda$ and remains $U^{\oplus 6}$ ($c_p = +1$ everywhere).
- For any Weil sixfold $A \sim B \times B$ with $K = \mathbb{Q}(\sqrt{-D})$-action $J(x, y) = (-Dy, x)$ and $K$-compatible polarization $E_A$, a general $B$ ($\mathrm{End}(B) = \mathbb{Z}$) forces the cross-term $S = 0$, leaving $h = \sqrt{-D}\, E_\lambda$. Its Hermitian determinant is
  $$\det_K(\sqrt{-D}\, E_\lambda) = (-D)^3 \det(E_\lambda) = -D^3 (d_1 d_2 d_3)^2 \equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$$
  (verified symbolically in SymPy for $D = 3$: $\det = -27 d_1^2 d_2^2 d_3^2$), which is **universally split** regardless of $(d_1, d_2, d_3)$.

**Summary Table (Part 1):**

| Construction on Abelian 3-Fold $B$ | Rational Space $(V \otimes \mathbb{Q}, q)$ | Clifford Invariant $(c_2, c_3, c_5, c_7, c_\infty)$ | Reaches Non-Split $d = -2$? |
| :--- | :---: | :---: | :---: |
| Untwisted Markman $V_B = H^1(B) \oplus H^1(B^\vee)$ | $U^{\oplus 6}$ | $(+1, +1, +1, +1, +1)$ | **NO** (split $d = -1$) |
| Brauer-twisted $\widetilde{H}(B, \alpha)$, $\alpha \in \mathrm{Br}(B)[2]$ | $U^{\oplus 6}$ ($\exp(\beta) \in \mathrm{SO}(q_B)$) | $(+1, +1, +1, +1, +1)$ | **NO** (rational isometry!) |
| Non-principal polarization $(1,1,2)$ on $B$ | $U^{\oplus 6}$, $\det_K h = -27(d_1 d_2 d_3)^2$ | $(+1, +1, +1, +1, +1)$ | **NO** (always split) |
| **Non-split Weil sixfold ($G_{32}$, $\det H_{\mathrm{par}} = -3/2$)** | **Non-split $q_h$ ($C^+ \cong M_{16}(Q_{2,3})^2$)** | **$(-1, -1, +1, +1, +1)$** | **Target ($[Q_{2,3}] \neq 0 \in \mathrm{Br}(\mathbb{Q})[2]$)** |

---

## 2. Boundary $N^3$-Projection Test on $G_{32}$ ($r = 13$) [PROVED & VERIFIED BY SYMPY]

### 2.1 Exact Common-Basis Monodromy Data at $\Delta_{\mathrm{node}}$

Using the explicit $G_{32}$ ($r = 13$) boundary-ready 13-tuple $\mathbf{g} = (g_{\mathrm{inv}}, s_2, s_1^{-1}, s_2, s_1^{-1}, R_{w_1}, R_{w_1}^{-1}, \dots, R_{w_4}, R_{w_4}^{-1})$ from Round 4, we compute the parabolic Hermitian form $H_{\mathrm{par}}$ ($\det = -3/2$, signature $(3, 3)$) and all four nodal full-twist monodromies $T_k = \sigma_{2k+4, 2k+5}^2$ ($k = 1, 2, 3, 4$) in the **same** $K$-basis of $H^1_{\mathrm{par}}(\mathbb{P}^1 \setminus D, \mathbb{V}_\rho) \cong K^6$, verifying $T_k^H H_{\mathrm{par}} T_k = H_{\mathrm{par}}$ identically for all $k$.

Setting $N_k := \log(T_k) = T_k - I_6$, exact SymPy verification yields:
- $\mathrm{rank}_K(N_k) = 1$, $N_k^2 = 0$, $[N_j, N_k] = 0$, and **$N_j N_k = 0$** for all $1 \le j, k \le 4$.
- The 4 image lines $\mathrm{Im}(N_1), \dots, \mathrm{Im}(N_4)$ are pairwise $H_{\mathrm{par}}$-orthogonal and isotropic, and span only a **$2$-dimensional** $K$-subspace of $K^6$ (matching $\dim W_1^\perp = 2$ in the Round 4 boundary degeneration $X_0$):
  $$\dim_K \mathrm{span}(\mathrm{Im}\, N_1, \dots, \mathrm{Im}\, N_4) = \mathbf{2} < 3.$$
- Consequently, every positive linear combination $N = \sum_{k=1}^4 \lambda_k N_k$ ($\lambda_k > 0$) has $\mathrm{rank}_K(N) = 2$ ($N^2 = 0$), so on $H^1(A_t, \mathbb{C}) = V \oplus \bar{V}$ ($\dim = 12$) we have $\mathrm{rank}_{\mathbb{C}}(N \oplus \bar{N}) = 4$.

### 2.2 Exact Action of $\widetilde{N}$ on $H^6(A_t, \mathbb{C}) = \bigwedge^6(V \oplus \bar{V})$ and Weight Filtration

Let $\widetilde{N}$ be the induced nilpotent derivation on $H^6(A_t, \mathbb{C}) = \bigoplus_{a+b=6} \bigwedge^a V \otimes \bigwedge^b \bar{V}$ ($\dim = 924$). Exact SymPy `DomainMatrix` computation over $\mathbb{Q}(\sqrt{-3})$ establishes:

1. **Exact Weight-Graded Dimensions $\dim \mathrm{Gr}^W_m H^6_{\lim}(A_t)$:**
   - **Actual $G_{32}$ boundary ($\mathrm{rank}_K(N) = 2$):**
     $$\{m : \dim \mathrm{Gr}^W_m\} = \{2: 6,\; 3: 32,\; 4: 108,\; 5: 192,\; 6: 248,\; 7: 192,\; 8: 108,\; 9: 32,\; 10: 6\}.$$
     In particular, **$\mathrm{Gr}^W_{12} H^6_{\lim}(A_t) = 0$** identically ($\widetilde{N}^5 = 0$, top nonzero power $\widetilde{N}^4$).
   - **Hypothetical maximal unipotent boundary ($\mathrm{rank}_K(N) = 3$):**
     $$\{m : \dim \mathrm{Gr}^W_m\} = \{0: 1,\; 2: 36,\; 4: 225,\; 6: 400,\; 8: 225,\; 10: 36,\; 12: 1\}.$$

2. **Exact Action on $W_K(A_t)$ and $\mathbb{Q}\omega^3$ [PROVED & VERIFIED BY SYMPY]:**
   - **Weil subspace $W_K(A_t)_{\mathbb{C}} = \bigwedge^6 V \oplus \bigwedge^6 \bar{V}$ (bidegrees $(6, 0) \oplus (0, 6)$):**
     Since $\widetilde{N}|_{\bigwedge^6 V} = \mathrm{Tr}_V(N) = 0$ (as $N^2 = 0$), **$\widetilde{N}(W_K) = 0$ identically**, and $\mathrm{Im}(\widetilde{N}) \cap (\bigwedge^6 V \oplus \bigwedge^6 \bar{V}) = \{0\}$. Hence $W_K(A_t)$ projects injectively into **$\mathrm{Gr}^W_6 H^6_{\lim}(A_t)$** and has **zero** pairing with $\mathrm{Gr}^W_{6+k}$ for all $k \ge 1$.
   - **Polarization cube $\omega^3 \in \bigwedge^3 V \otimes \bigwedge^3 \bar{V}$ (bidegree $(3, 3)$, dim $400$):**
     Via exact `DomainMatrix` arithmetic over $\mathbb{Q}(\sqrt{-3})$, the derivation $D_3$ on $\bigwedge^3 V$ ($\dim = 20$) has $\mathrm{rank}(D_3) = 8$, $\mathrm{rank}(D_3^2) = 2$, $D_3^3 = 0$, and satisfies
     $$\widetilde{N}(\omega^3) = D_3 \omega^3 + \omega^3 D_3^H = 0 \quad \text{identically!}$$
     Moreover, the $H_{\mathrm{par}}$-invariant self-pairing is $\langle \omega^3, \omega^3 \rangle_H = \mathrm{Tr}(I_{20}) = 20 \neq 0$. Because $\widetilde{N}$ is skew-Hermitian with respect to $\langle \cdot, \cdot \rangle_H$, $\mathrm{Im}(\widetilde{N}) = \ker(\widetilde{N})^{\perp_H}$, proving **$\omega^3 \notin \mathrm{Im}(\widetilde{N})$**. Hence $\omega^3$ **also** projects nontrivially into **$\mathrm{Gr}^W_6 H^6_{\lim}(A_t)$** and is orthogonal to all $\mathrm{Gr}^W_{6+k}$ ($k \ge 1$).

**Theorem 2.1 (No-Go for $N^3$ / $\mathrm{Gr}^W_{12}$ Separation of $W_K$ from $\mathbb{Q}\omega^3$) [PROVED & VERIFIED BY SYMPY]:**
*For **any** unipotent degeneration of a Weil sixfold $A_t$ with monodromy in $\mathrm{SU}(3, 3)$ (whether $\mathrm{rank}_K(N) = 2$ as on $G_{32}$, or maximal $\mathrm{rank}_K(N) = 3$), both $W_K(A_t)$ and $\mathbb{Q}\omega^3$ are monodromy-invariant pure weight-$6$ classes in $\mathrm{Gr}^W_6 H^6_{\lim}(A_t) \cap \ker(\widetilde{N})$ orthogonal to $\mathrm{Im}(\widetilde{N})$. Consequently, $N^3$ and $N_1 N_2 N_3$ annihilate both classes identically and **cannot** separate $W_K(A_t)$ from $\mathbb{Q}\omega^3$ in $\mathrm{Gr}^W_{12} H^6_{\lim}$.*

*Correct Boundary Detector:* To test non-vanishing of $\mathrm{proj}_{W_K}(\phi_*[\mathcal{T}_t])$ at the nodal boundary $\Delta_{\mathrm{node}}$, one must evaluate the limit cycle $[\mathcal{T}_0]$ inside **$\mathrm{Gr}^W_6 H^6_{\lim}(A_t)$** (not $\mathrm{Gr}^W_{12}$), where $W_K(A_t)$ and $\mathbb{Q}\omega^3$ are cleanly separated by the $K$-action bidegrees $(6, 0) \oplus (0, 6)$ vs. $(3, 3)$ — i.e., via the $(3,0)$-form pairing $\int_{\mathcal{T}_0} \phi^*\Omega_+ \wedge \overline{\phi^*\Omega_-}$ on the pure weight-3 component of the limiting Hodge structure.

---

## 3. $G_{34}$ ($d = 6$, Rank Budget $18$) Parity Lock Check [PROVED & VERIFIED BY SYMPY]

We explicitly construct $G_{34} \subset \mathrm{U}(6, \mathbb{Q}(\sqrt{-3}))$ (standard Hermitian form $I_6$, $|G_{34}| = 39{,}191{,}040$, $Z(G_{34}) = \mu_6$) from its **$126$ root lines** ($756$ roots of norm$^2 = 6$ in $\mathbb{Z}[\omega]^6$):
- **Type 1 ($45$ lines):** $\sqrt{-3}\,(e_i - \omega^k e_j)$ ($1 \le i < j \le 6$, $k \in \{0, 1, 2\}$).
- **Type 2 ($81$ lines):** $(1, \omega^{a_2}, \omega^{a_3}, \omega^{a_4}, \omega^{a_5}, \omega^{a_6})$ with $a_2 + a_3 + a_4 + a_5 + a_6 \equiv 0 \pmod 3$.

We verify closure and single-orbit transitivity of all $126$ lines under the order-2 unitary reflections $R_v(x) = x - \frac{1}{3}\langle x, v \rangle v$. For a balanced $(3, 3)$ Weil sixfold family, the rank budget is $\sum_{j=1}^r \mathrm{rk}(g_j - I_6) = 2d + 6 = 18$, $\sum_{j=1}^r \mathrm{age}(g_j) = 9$, $\sum_{j=1}^r \mathrm{ex}(g_j) = 18 - r$, and $\sum_{j=1}^r \Delta(g_j) = 0$ where $\Delta(g) = \mathrm{age}(g) - \frac{1}{2}\mathrm{rk}(g - I_6)$.

**Proposition 3.1 ($G_{34}$ Parity Lock for $r \ge 14$) [PROVED & VERIFIED BY SYMPY]:**
*No balanced $(3, 3)$ non-split Weil sixfold family arises from $G_{34}$ (note $Z(G_{34}) = \mu_6$ already contains $\mu_3$) with $r \ge 14$ punctures ($\ge 2$D fibers). Specifically:*
1. *Every reflection $R_v \in G_{34}$ has $\det_{\mathrm{loc}}(R_v) = 6 \cdot 2 = 12 = 2^2 \cdot 3 \implies v_2 = 0 \pmod 2$.*
2. *Every element $g \in G_{34}$ of rank $\le 4$ fixes a $\ge 2$-dimensional subspace, hence lies in a proper parabolic subgroup of rank $\le 4$; all such parabolics embed in $G_{33}$, where Round 5 proved exhaustively that $v_2(\det_{\mathrm{loc}}(g)) \equiv 0 \pmod 2$ (cross-verified by sampling $12{,}000+$ elements of $G_{34}$: $0$ odd-inert-prime classes found across ranks $1, 2, 3, 4$).*
3. *At rank $5$ ($\mathrm{ex} = 4$), the only odd-inert-prime classes have $v_2 = 1$, angles $(0, \tfrac{1}{6}, \tfrac{1}{6}, \tfrac{1}{2}, \tfrac{1}{2}, \tfrac{2}{3})$ ($\mathrm{age} = 2$, $\Delta = -\tfrac{1}{2}$, $\det = +1$) and its inverse $(0, \tfrac{1}{3}, \tfrac{1}{2}, \tfrac{1}{2}, \tfrac{5}{6}, \tfrac{5}{6})$ ($\mathrm{age} = 3$, $\Delta = +\tfrac{1}{2}$, $\det = +1$). At $r = 14$ ($\sum \mathrm{ex} = 4$), taking one such rank-5 element forces all other $13$ elements to be reflections ($\Delta = 0$, $\det = -1$), violating both $\sum \Delta = \pm \frac{1}{2} \neq 0$ and $\prod \det = -1 \neq +1$.*
4. *(Sharp $r_{\max}(G_{34}) = 13$, 1D fibers): At rank $6$ ($\mathrm{ex} = 5$), $G_{34}$ contains an odd-$v_2$ class with angles $(\tfrac{1}{6}, \tfrac{1}{3}, \tfrac{1}{3}, \tfrac{1}{2}, \tfrac{5}{6}, \tfrac{5}{6})$, $\mathrm{age} = 3$, $\Delta = 0$, $\det = +1$, which combines with $12$ reflections to give a balanced $(3, 3)$ non-split ($d = -2$) 1D-fiber family at $r = 13$.*

---

## 4. Strategic Summary & Consequences for the Global Campaign

All three Round 6 tests delivered sharp, ruthless, 100% verified verdicts:

1. **Primitive Reflection Groups Over $\mathbb{Q}(\sqrt{-3})$ Exhausted for $\ge 2$D Fibers:** Together with Round 4 ($G_{32}$, $r_{\max} = 13$) and Round 5 ($G_{33}, \mu_3 \cdot G_{33}$, $r_{\max} = 10, 11$), Proposition 3.1 ($G_{34}$, $r_{\max} = 13$) closes **every** primitive complex reflection group over $\mathbb{Q}(\sqrt{-3})$ for $\ge 2$D-fiber curve-cover families of non-split Weil sixfolds.
2. **Brauer-Twisted Abelian 3-Folds Closed by Clifford Invariant $[Q_{2,3}] \in \mathrm{Br}(\mathbb{Q})[2]$:** Neither $\mathrm{Br}(B)[2]$ twists nor non-principal polarizations on an abelian 3-fold $B$ can leave the split Clifford class $c_p = +1$. Reaching non-split $d = -2$ via spinor/Kuga–Satake geometry requires a **64-dimensional** rational half-spinor module with $Q_{2,3}$-quaternionic multiplication (or a higher-dimensional / non-split orthogonal ambient lattice, not $V_B$).
3. **Boundary Detection Must Live in $\mathrm{Gr}^W_6 H^6_{\lim}$:** Any boundary degeneration detector for $W_K(A_t)$ vs. $\mathbb{Q}\omega^3$ must operate inside the pure weight-6 graded piece $\mathrm{Gr}^W_6 H^6_{\lim}$ (via $K$-eigenspace bidegrees $(6,0) \oplus (0,6)$ vs. $(3,3)$), not via $N^3$ in $\mathrm{Gr}^W_{12}$.
4. **Remaining Live Routes for Non-Split ($d = -2$) Weil Sixfolds [OPEN]:**
   - **Route A (Surface-Fibered 3-Fold over the 1D Fiber $F_t$ of $G_{32}$, $r = 13$):** Constructing a genuine 3-fold $\mathcal{T}_t \to F_t$ whose fibers are *surfaces* inside $A_t$ (bypassing the 1D-Fiber Curve/Relative-Square No-Go).
   - **Route B (Non-Curve / Higher-Dimensional Algebraic Families):** Directly realizing $\mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), -2)$ via Kuga–Satake / $Q_{2,3}$-quaternionic spinor geometry or special 3-folds (e.g., cubic/quartic/Gushel–Mukai-type intermediate Jacobians or twisted hyperkähler sixfolds whose ambient lattice carries Clifford invariant $[Q_{2,3}]$).
