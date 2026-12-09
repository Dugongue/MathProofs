# Round 8 (Slot 1) Report: Manin Topological vs. Algebraic Morphism Extension on Hyper-Kähler & Abelian Targets, BBF-Fujiki Decidability vs. Projected Multi-Cycle H10-Completeness, and Exact Reverse-Math Calibration

**Companion Verification Script:** `../work/r8_manin_hk_morphism_extension.py` (100% exact symbolic and rational arithmetic via SymPy; exits with code `0`).  
**Prior Reports Built Upon:** `r7_a1_manin_abelian_weil_decidability.md`, `r12_a2_revmath_hodge_and_manin_reversals.md`, `r2_a3_ganz_manin_chow_integral_hodge.md`.  
**Epistemic Rule:** Zero unrefereed preprints (`2612.00484v2`) are used as unverified black boxes. Every theorem tagged `PROVED` is proved from scratch; every implication relying on Fedor Manin's Conjecture 7.2 is explicitly tagged `CONDITIONAL ON MANIN CONJ. 7.2`.

---

## Executive Verdict

1. **TOPOLOGICAL MAP EXTENSION vs. ALGEBRAIC MORPHISM EXTENSION ON ABELIAN & HYPER-KÄHLER TARGETS [`PROVED` & `VERIFIED BY SYMPY`]:**
   - **(a) Bounded-Degree Algebraic Morphism Extension ($\deg F \le B$):** Unconditionally **$\Delta^0_1$** and **provable in $\mathrm{RCA}_0$** for all smooth projective $Z \subset W$ and $X$ over $\overline{\mathbb{Q}}$, via Grothendieck's Hom-scheme $\mathrm{Hom}_{\le B}(W, X; f) \subset \mathrm{Hilb}_{\le B'}(W \times X)$ + Gotzmann regularity + Rabinowitsch affine patches + effective Weak Nullstellensatz ($u$-resultants / Dubé Gröbner bounds).
   - **(b) Sharp Split on Abelian Targets $X = E^m$ ($d_{\mathrm{rel}} = \infty$):**
     * *Pure topological map extension* ($f: Z \to E^m$ to $W \to E^m$) is **$\mathbf{P}$** (aspherical $K(\mathbb{Z}^{2m}, 1)$, SNF).
     * *Pure unconstrained algebraic morphism extension* ($f: Z \to E^m$ to $F: W \to E^m$, fixed $W, Z, E^m$) is **also $\mathbf{P}$** (linearized by the Albanese universal property $F = \psi \circ \mathrm{alb}_W + c$ + SNF).
     * *Algebraic morphism extension with prescribed integral 1-cycle intersections* ($\exists F: W \to E^m$ extending $f: Z \to E^m$ with $\int_{C_r} F^*(P_1) = \gamma_r$) is **$\Sigma^0_1$-complete (H10-equivalent)** on a single fixed $W = E^m$ — **EVEN THOUGH $E^m$ has $d_{\mathrm{rel}} = \infty$ topologically!** Explicitly verified in SymPy on $W = E^4$, $Z = E_1 = E \times \{0\}^3$, $f = \mathrm{id}_{E_1}$: $F|_{E_1} = f$ automatically locks $z_0 = 1$, reducing the cubic Mordell family $y^2 - x^3 = e$ to **just 2** algebraic 1-cycles $C_{B_2}, C_{B_3} \in \mathrm{CH}_1(E^4)$.
   - **(c) Hyper-Kähler Targets $X = K3^{[2]}$ ($d_{\mathrm{rel}} = 6$) & $K_2(A_2)$ ($d_{\mathrm{rel}} = 5$):**
     * *Topological vs. Fano/Rationally Connected Contrast:* While $K_2(A_2)$ and $K3^{[2]}$ trigger topological map-extension undecidability at dims $5$ and $6$ (`CONDITIONAL ON MANIN CONJ. 7.2`), for $W$ Fano / rationally connected every morphism $W \to A_g$ is **constant** ($O(1)$), whereas $K3^{[2]}$ and $K_2(A_2)$ admit abundant **nonconstant** morphisms from $\mathbb{P}^1, \mathbb{P}^2$ (rational curves in exceptional divisors and rigid Lagrangian $\mathbb{P}^2$'s, $H^0(\mathbb{P}^2, \Omega^1_{\mathbb{P}^2}) = 0$). However, $F^*\sigma \in H^0(W, \Omega^2_W) = 0$ forces every such image to be **isotropic** ($\dim F(W) \le 2$), ruling out dominant morphisms from any rationally connected $W$.
     * *Endomorphism Rigidity (`PROVED`):* Because $\pi_1(X) = 1$ and $K_X = \mathcal{O}_X$ ($\sigma^2$ nowhere vanishing), **every dominant algebraic endomorphism $F: X \to X$ is an automorphism** ($F \in \mathrm{Aut}(X)$), eliminating the $M_m(\mathbb{Z})$ high-degree endomorphism engine of $E^m$.

2. **BBF-FUJIKI DECIDABILITY vs. PROJECTED MULTI-CYCLE H10-COMPLETENESS ON $K3^{[2]}$ & $K_2(A_2)$ [`PROVED` & `VERIFIED BY SYMPY` / `OPEN`]:**
   - **Exact Picard-Rank Ceilings:** $\rho(K3^{[2]}) \le h^{1,1}(K3^{[2]}) = \mathbf{21}$ ($b_2 = 23$), and $\rho(K_2(A_2)) \le h^{1,1}(K_2(A_2)) = \mathbf{5}$ (note: $b_2 = 7$, $h^{2,0} = h^{0,2} = 1$, so $\rho \le 5$, **not** $7$).
   - **Single-Class BBF-Fujiki Decidability (`PROVED`):** Deciding $\exists D \in \mathrm{NS}(X)$ with $q_{\mathrm{BBF}}(D) = c$, or $\int_X D^4 = c_X q_{\mathrm{BBF}}(D)^2 = C$ ($c_{K3^{[2]}} = 3$, $c_{K_2(A_2)} = 9$), is **unconditionally $\Delta^0_1$** (Grunewald–Segal 1981 for indefinite integral quadratic forms). Exact unprojected $D_1 \cdot D_2 = \alpha$ in $H^4(X, \mathbb{Z})$ is also **decidable** (by Verbitsky injectivity $\mathrm{Sym}^2 \mathrm{NS} \hookrightarrow H^4$ + Round 2 Thm 2.1).
   - **Nondegeneracy of Polarized Fujiki Pairing on $\mathrm{Sym}^2 \mathrm{NS}(X)_{\mathbb{Q}}$ (`PROVED` & `VERIFIED BY SYMPY`):** In a $b$-orthogonal basis, the Gram block on $\{e_i \odot e_i\}$ has factor $\det(J_\rho + 2 I_\rho) = 2^{\rho-1}(\rho + 2) \neq 0$ ($112$ at $\rho = 5$; $24{,}117{,}248$ at $\rho = 21$). Hence **every** symmetric bilinear system $p^T M_r q = \gamma_r$ in $m \le \rho(X)$ variables is realized (up to a fixed integral denominator $N_X$) by **algebraic 2-cycles** $S_r \in \mathrm{Sym}^2 \mathrm{NS}(X) \subset \mathrm{CH}_2(X)$:
     * Single $K_2(A_2)$ ($\rho = 5$): realizes self-intersection Mordell $D^2 \cdot S_r = N \gamma_r$ ($m = 4 \le 5$, $N = 504$, verified identically in SymPy).
     * Single $K3^{[2]}$ ($\rho = 21$): realizes the full $(p,q)$-symmetrized bilinear Mordell family $(D_1 \cdot D_2) \cdot S_r = N \tilde\gamma_r(e)$ ($m = 10 \le 21$, $17$ algebraic 2-cycles, $N = 96$, verified identically in SymPy).
   - **Exact Verdict on H10-Universality for $\rho \le 21$ (`OPEN` on single $K3^{[2]}$; `PROVED` on $(K3^{[2]})^k$):**
     * On a **single** $K3^{[2]}$ ($\rho \le 21$), projected quadratic/bilinear pairings $\int_{S_r}(D_1 \cdot D_2) = \gamma_r$ live in $\le 21$ variables per divisor (at most $20$ affine variables for $D^2 \cdot S_r$, or $9$ symmetrized variables for $(D_1 \cdot D_2) \cdot S_r$). Because the best known universal **quadratic** (degree-4 single equation) bound is Jones (1982) at $\nu = 58$ over $\mathbb{N}$ (whereas Jones's $\nu = 21$ pair has degree $\delta = 96$, and Matiyasevich–Jones $\nu = 9$ / Sun $\nu = 11$ have astronomical degree), unconditional H10-completeness on a **single** $K3^{[2]}$ is **`OPEN`** (contingent on whether a universal quadratic system exists in $\le 20$ variables).
     * On the **finite product $(K3^{[2]})^k$** (and $(K_2(A_2))^k$), projected multi-2-cycle pairings are **unconditionally $\Sigma^0_1$-complete (`PROVED`)** for $k = 3$ (self-intersection $D^2$ on effective cone, $\rho = 63 \ge 59$) / $k = 6$ (bilinear $D_1 \cdot D_2$ on effective cone, $\rho = 126 \ge 120$), and for completely unrestricted $\mathrm{NS} \cong \mathbb{Z}^{21k}$ (via Lagrange 4-squares) at $k = 14$ ($D^2$) / $k = 28$ ($D_1 \cdot D_2$).

3. **EXACT REVERSE-MATH CALIBRATION OF ROUND 7'S ENDOMORPHISM-PULLBACK & CLIFFORD-DISCRIMINANT RESULTS [`PROVED` & `VERIFIED BY SYMPY`]:**
   - **Fixed-$E^m$ endomorphism-pullback realizability $\mathrm{EndPullReal}(E^m)$** (and even varying **finite-tuple** 1-cycles $(C_1^{(n)}, \dots, C_c^{(n)})$ per index $n$!): **strictly equivalent to $\mathrm{RCA}_0 + \exists\emptyset'$** (strictly above $\mathrm{WKL}_0$ by Jockusch–Soare Low Basis; strictly below $\mathrm{ACA}_0$ by the $\mathrm{REC}(\emptyset')$ Relativization Barrier).
   - **Countable oracle-indexed 1-cycle sequence $(C_s^{(n)})_{s \in \mathbb{N}}$ per index $n$ on fixed $E^m$** (already for **$m = 1$, i.e. $E$ itself!**): **equivalent to FULL $\mathrm{ACA}_0$** over $\mathrm{RCA}_0$ (verified in SymPy for $f(s) = s^2 + 1$).
   - **Fixed-group (and varying-input) Clifford-discriminant split/non-split detection:** **provable in $\mathrm{RCA}_0$** ($\mathbf{P}$ for fixed finite $G$; $\mathbf{NP} \cap \mathbf{coNP} \subseteq \Delta^0_1$ for arbitrary unfactored inputs).

---

## 1. Topological Map Extension vs. Algebraic Morphism Extension

### 1.1 Bounded-Degree Algebraic Morphism Extension ($\deg F \le B$) [`PROVED`]

**Theorem 1.1 (Unconditional $\Delta^0_1$ / $\mathrm{RCA}_0$ Decidability of Bounded-Degree Morphism Extension) [`PROVED`].**  
*Let $W \subset \mathbb{P}^M_{\overline{\mathbb{Q}}}$ and $X \subset \mathbb{P}^N_{\overline{\mathbb{Q}}}$ be smooth projective varieties over $\overline{\mathbb{Q}}$, $Z \subset W$ a closed $\overline{\mathbb{Q}}$-subscheme, $f: Z \to X$ a $\overline{\mathbb{Q}}$-morphism, and $B \in \mathbb{N}$ a degree bound. Deciding whether there exists a $\overline{\mathbb{Q}}$-morphism $F: W \to X$ of degree $\le B$ extending $f$ ($F|_Z = f$) is **unconditionally $\Delta^0_1$ (primitive recursive)** and **provable in $\mathrm{RCA}_0$**.*

*Proof.* By Grothendieck's construction of the Hom-scheme, a morphism $F: W \to X$ of degree $\le B$ corresponds canonically to its graph $\Gamma_F \subset W \times X \hookrightarrow \mathbb{P}^{(M+1)(N+1)-1}_{\overline{\mathbb{Q}}}$ (via Segre embedding), which is a closed subscheme with bounded Hilbert polynomial $P_{\Gamma_F} \le B'$ such that $\mathrm{pr}_1: \Gamma_F \xrightarrow{\sim} W$ is an isomorphism. By Gotzmann's regularity bound (primitive recursive in $B, M, N, \deg W, \deg X$), $\mathrm{Hilb}_{\le B'}(W \times X)$ embeds as an explicit closed subscheme of a projective space $\mathbb{P}^R_{\overline{\mathbb{Q}}}$, and the open condition "$\mathrm{pr}_1|_{\Gamma}: \Gamma \xrightarrow{\sim} W$" together with the closed incidence condition "$\Gamma \cap (Z \times X) = \Gamma_f$" cuts out $\mathrm{Hom}_{\le B}(W, X; f)$ as an explicit locally closed subscheme $V \setminus V' \subset \mathbb{P}^R_{\overline{\mathbb{Q}}}$ defined over $\overline{\mathbb{Q}}$. Covering $V \setminus V'$ by finitely many affine patches $U_i = \mathrm{Spec}\,\overline{\mathbb{Q}}[x_1, \dots, x_r] / I_i$ via the Rabinowitsch trick ($1 - t \cdot g = 0$ for each open inequality $g \neq 0$), we have:
$$\exists F \in \mathrm{Hom}_{\le B}(W, X; f)(\overline{\mathbb{Q}}) \;\Longleftrightarrow\; \bigvee_i \big(1 \notin I_i\big)$$
by Hilbert's Weak Nullstellensatz. Testing $1 \notin I_i$ over the computable field $\overline{\mathbb{Q}}$ via $u$-resultants / effective Nullstellensatz (Hermann 1926; Brownawell 1987; Kollár 1988) or Gröbner bases (Dubé 1990) is **primitive recursive** ($\Delta^0_1$), hence provably total in $\mathrm{I}\Sigma_1 \subseteq \mathrm{RCA}_0$. $\square$

---

### 1.2 Sharp Split on Abelian Targets $X = E^m$ ($d_{\mathrm{rel}} = \infty$) [`PROVED` & `VERIFIED BY SYMPY`]

Topologically, $A = E^m \cong (S^1)^{2m} = K(\mathbb{Z}^{2m}, 1)$ is aspherical with $d_{\mathrm{rel}}(E^m) = \infty$, so continuous map extension $f: Z \to E^m$ to $W \to E^m$ is unconditionally in **$\mathbf{P}$** (Round 7 Prop. 1.1). Algebraically, a **sharp dichotomy** emerges between *pure* morphism extension and morphism extension *with prescribed integral 1-cycle intersections*:

**Theorem 1.2 (Linearity of Pure Morphism Extension vs. $\Sigma^0_1$-Completeness with Prescribed 1-Cycle Intersections on $E^m$) [`PROVED` & `VERIFIED BY SYMPY`].**  
Let $E/\overline{\mathbb{Q}}$ be a non-CM elliptic curve ($\mathrm{End}(E) = \mathbb{Z}$) and $X = E^m$.
1. **Pure Unconstrained Algebraic Morphism Extension (Fixed $Z \subset W$ smooth projective over $\overline{\mathbb{Q}}$):** Deciding whether $f: Z \to E^m$ extends to an algebraic morphism $F: W \to E^m$ (with no degree or intersection constraints) is **decidable in $\mathbf{P}$** (via Albanese linearization + Smith Normal Form).
2. **Algebraic Morphism Extension with Prescribed Integral 1-Cycle Intersections:** There exists a fixed integer $m$ and fixed algebraic 1-cycles $C_1, \dots, C_c \in \mathrm{CH}_1(E^m)$ such that for $W = E^m$, $Z = E_1 = E \times \{0\}^{m-1} \subset E^m$, and the inclusion $f: E_1 \hookrightarrow E^m$, $f(p) = (p, 0, \dots, 0)$, deciding on input $\gamma \in \mathbb{Z}^c$ whether there exists an algebraic morphism $F: E^m \to E^m$ extending $f$ ($F|_{E_1} = f$) with
   $$\int_{C_r} F^*(P_1) = \gamma_r \qquad (\forall r = 1, \dots, c)$$
   is **$\Sigma^0_1$-complete (H10-equivalent, undecidable)** — **even though $E^m$ has $d_{\mathrm{rel}} = \infty$ topologically!**

*Proof.*
- **(1):** By the universal property of the Albanese variety $\mathrm{alb}_W: W \to \mathrm{Alb}(W)$ (choosing a basepoint $w_0 \in Z$), every algebraic morphism $F: W \to E^m$ factors uniquely as $F(w) = \psi(\mathrm{alb}_W(w)) + c$ with $\psi \in \mathrm{Hom}(\mathrm{Alb}(W), E^m)$ (a finite-rank free $\mathbb{Z}$-module) and $c \in E^m(\overline{\mathbb{Q}})$. On each connected component $Z_\alpha$ of $Z$, $f|_{Z_\alpha}(z) = \varphi_\alpha(\mathrm{alb}_{Z_\alpha}(z)) + c_\alpha$. Thus $F|_Z = f$ is equivalent to the **linear** homomorphism system $\psi \circ (i_\alpha)_* = \varphi_\alpha$ together with the linear point-incidence equations $\psi(\mathrm{alb}_W(z_\alpha)) + c = f(z_\alpha)$ in the finitely generated subgroup of $E^m(\overline{\mathbb{Q}})$ spanned by the fixed basepoints and $f(z_\alpha)$, solved in $\mathbf{P}$ via SNF.
- **(2):** Since $0 \in E_1$ and $F(0) = f(0) = 0$, rigidity of abelian varieties forces every algebraic morphism $F: E^m \to E^m$ extending $f$ to be a group endomorphism $F = \phi \in \mathrm{End}(E^m) = M_m(\mathbb{Z})$. The extension condition $F|_{E_1} = f$ is equivalent to $\phi(e_1) = e_1$, i.e., the **first column** of $\phi$ equals $(1, 0, \dots, 0)^T$. Consequently, the **first row** of $\phi$ is $v^T = (1, z_1, \dots, z_{m-1})$ with $(z_1, \dots, z_{m-1}) \in \mathbb{Z}^{m-1}$ completely arbitrary, and $z_0 = 1$ is locked automatically without needing a quadratic sign-normalization cycle! By Round 7 Lemma 2.1, $\int_{C_{B_r}} F^*(P_1) = v^T B_r v$, which encodes an arbitrary universal Diophantine equation (MRDP 1970) via Tseitin/Skolem quadratic gates. $\square$

*(Remark on topology vs. algebra for prescribed degree-2 pairings: Even for continuous maps $F: (S^1)^{2m} \to (S^1)^{2m}$, prescribing $\int_{C_r} F^*(e_1 \wedge f_1) = \gamma_r$ is skew-bilinear in two independent vectors $F^*(e_1), F^*(f_1) \in \mathbb{Z}^{2m}$; the algebraic/holomorphic rigidity of $E^m$ locks $F^*(e_1)$ and $F^*(f_1)$ into a single vector $v \in \mathbb{Z}^m$, collapsing bilinear to pure quadratic!)*

**Explicit SymPy Verification (`r8_manin_hk_morphism_extension.py`, Part 1):**  
On $W = E^4$, $Z = E_1 \subset E^4$, $f = \mathrm{id}_{E_1}$, any extending morphism $F = \phi \in M_4(\mathbb{Z})$ has first row $v^T = (1, x, y, w)$. With **just 2** algebraic 1-cycles $C_{B_2}, C_{B_3} \in \mathrm{CH}_1(E^4)$:
$$\int_{C_{B_2}} F^*(P_1) = 2(x^2 - w) = 0, \qquad \int_{C_{B_3}} F^*(P_1) = 2(y^2 - xw) = 2e \;\Longleftrightarrow\; y^2 - x^3 = e.$$
Solvable instances $e \in \{-2, 1, -7\}$ are verified identically; for unsolvable $e = 7$ (Lebesgue 1869), bounded-degree search finds zero solutions in $|x|,|y| \le 20$, while an explicit rank-2 sum $F_a^*(P_1) + F_b^*(P_1)$ hits $(0, 14)$.

---

### 1.3 Hyper-Kähler Targets $X = K3^{[2]}$ & $K_2(A_2)$: Topological Undecidability vs. Algebraic Rigidity [`PROVED`]

**Proposition 1.3 (Algebraic Morphism Rigidity & Isotropicity on $K3^{[2]}$ and $K_2(A_2)$) [`PROVED`].**  
Let $X$ be a projective hyper-Kähler 4-fold ($X = K3^{[2]}$ with $d_{\mathrm{rel}} = 6$, or $X = K_2(A_2)$ with $d_{\mathrm{rel}} = 5$), carrying a nowhere-vanishing holomorphic symplectic 2-form $\sigma \in H^0(X, \Omega^2_X)$ and $K_X = \mathcal{O}_X$.
1. **Rationally Connected Domains ($W$ Fano / RC):**
   - For $A_g$: every morphism $F: W \to A_g$ is **constant** (no rational curves in $A_g$), so extension from nonempty $Z \subset W$ is decidable in $O(1)$ ("is $f$ constant?").
   - For $X = K3^{[2]}, K_2(A_2)$: **nonconstant** morphisms $W \to X$ exist in abundance from $W = \mathbb{P}^1, \mathbb{P}^2$ (e.g., $\mathbb{P}^1$-rulings of the exceptional divisor $E \subset S^{[2]}$, and Lagrangian $\mathbb{P}^2 = C^{[2]} \subset S^{[2]}$ for any $(-2)$-curve $C \subset S$; similarly punctual/3-torsion rational surfaces in $K_2(A_2)$). Every Lagrangian $\mathbb{P}^2 \subset X$ is **infinitesimally rigid** inside $X$ since $N_{\mathbb{P}^2/X} \cong \Omega^1_{\mathbb{P}^2}$ has $H^0(\mathbb{P}^2, \Omega^1_{\mathbb{P}^2}) = 0$.
   - **No Dominant RC Morphisms:** Since $W$ is rationally connected, $H^0(W, \Omega^2_W) = 0$, so $F^*\sigma = 0$. Hence $F(W) \subset X$ is **$\sigma$-isotropic**, forcing $\dim F(W) \le 2$.
2. **Endomorphism Rigidity (Contrast with $E^m$):** Every dominant algebraic endomorphism $F: X \to X$ is an **automorphism** ($F \in \mathrm{Aut}(X)$).  
   *Proof.* Since $F$ is dominant and $\sigma^2 \in H^0(X, K_X)$ is nowhere vanishing, $F^*(\sigma^2) = \lambda \sigma^2$ with $\lambda \in \mathbb{C}^\times$, so the ramification divisor $R_F = \mathrm{div}(F^*(\sigma^2)) = 0$. Thus $F$ is finite étale. Because $\pi_1(X) = 1$, every finite étale cover is trivial ($\deg F = 1$), so $F \in \mathrm{Aut}(X)$. $\square$

*(Thus, unlike $E^m$ where $\pi_1(E^m) = \mathbb{Z}^{2m}$ fuels $\mathrm{End}(E^m) = M_m(\mathbb{Z})$ and $\Sigma^0_1$-complete endomorphism pullbacks, hyper-Kähler targets forbid non-isomorphism dominant endomorphisms; their algebraic H10 complexity arises instead from **divisor cup products** $D_1 \cdot D_2 \in H^4(X, \mathbb{Z})$, analyzed in §2.)*

---

## 2. BBF-Fujiki Quadratic Form Decidability vs. Projected Multi-Cycle H10-Completeness on $K3^{[2]}$ & $K_2(A_2)$

### 2.1 Exact Picard-Rank Ceilings & Single-Class BBF-Fujiki Decidability [`PROVED`]

On a projective hyper-Kähler 4-fold $X$, the Beauville–Bogomolov–Fujiki (BBF) form $q_{\mathrm{BBF}}$ on $H^2(X, \mathbb{Z})$ has signature $(3, b_2 - 3)$ and restricts to a nondegenerate integral quadratic form of Lorentzian signature $(1, \rho(X) - 1)$ on $\mathrm{NS}(X) = H^2(X, \mathbb{Z}) \cap H^{1,1}(X)$, satisfying the **Fujiki relation**
$$\int_X D^4 = c_X \cdot q_{\mathrm{BBF}}(D)^2 \qquad (\forall D \in \mathrm{NS}(X)).$$
Specifically:
- **$K3^{[2]}$:** $\Lambda_{K3^{[2]}} = U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus \langle -2 \rangle$, $b_2 = 23$, $(h^{2,0}, h^{1,1}, h^{0,2}) = (1, 21, 1)$, **$c_{K3^{[2]}} = 3$**, maximal Picard rank **$\rho(K3^{[2]}) \le 21$** (attained on $S^{[2]}$ for a singular K3 surface $S$ with $\rho(S) = 20$).
- **$K_2(A_2)$:** $\Lambda_{K_2(A_2)} = U^{\oplus 3} \oplus \langle -6 \rangle$, $b_2 = 7$, $(h^{2,0}, h^{1,1}, h^{0,2}) = (1, 5, 1)$, **$c_{K_2(A_2)} = 9$**, maximal Picard rank **$\rho(K_2(A_2)) \le 5$** (not $7$; attained on $K_2(E_i \times E_i)$ where $\rho(E_i \times E_i) = 4$).

**Theorem 2.1 (Unconditional $\Delta^0_1$ Decidability of Single-Class BBF-Fujiki Realizability) [`PROVED`].**  
*For any fixed projective hyper-Kähler 4-fold $X$ (in particular $K3^{[2]}$ or $K_2(A_2)$) with integral BBF form $q_{\mathrm{BBF}}$ on $\mathrm{NS}(X) \cong \mathbb{Z}^\rho$:*
1. *Deciding on input $c \in \mathbb{Z}$ whether $\exists D \in \mathrm{NS}(X)$ with $q_{\mathrm{BBF}}(D) = c$ is **unconditionally $\Delta^0_1$ (decidable)**.*
2. *Deciding on input $C \in \mathbb{Z}$ whether $\exists D \in \mathrm{NS}(X)$ with $\int_X D^4 = C$ is **unconditionally $\Delta^0_1$ (decidable)**.*
3. *Deciding on input $\alpha \in H^4(X, \mathbb{Z})$ whether $\exists D_1, D_2 \in \mathrm{NS}(X)$ with exact unprojected equality $D_1 \cdot D_2 = \alpha$ in $H^4(X, \mathbb{Z})$ is **unconditionally $\Delta^0_1$ (decidable)**.*

*Proof.* (1) $q_{\mathrm{BBF}}(D) = c$ is a single integral quadratic form equation $v^T Q v = c$ ($v \in \mathbb{Z}^\rho$), which is unconditionally decidable by **Grunewald–Segal (1981)** (Math. Proc. Camb. Phil. Soc. 89, 1–5; elementary finite search if $\rho = 1$, Siegel/Grunewald–Segal if $\rho \ge 2$). (2) $\int_X D^4 = C \iff C \ge 0 \land c_X \mid C \land (C / c_X = c^2 \text{ for } c \in \mathbb{Z}_{\ge 0}) \land \exists D\,(q_{\mathrm{BBF}}(D) \in \{+c, -c\})$, reducing immediately to two instances of (1). (3) By Verbitsky's Theorem (1996), $\mathrm{Sym}^2 \mathrm{NS}(X)_{\mathbb{Q}} \hookrightarrow H^4(X, \mathbb{Q})$ is injective; hence exact $D_1 \cdot D_2 = \alpha$ is equivalent to $p q^T + q p^T = B(\alpha)$ in $\mathrm{Sym}_\rho(\mathbb{Z})$, decidable by Round 2 Theorem 2.1 (rank-2 integer factorization / Grunewald–Segal). $\square$

---

### 2.2 Polarized Fujiki Nondegeneracy, Single-Host Mordell Realization, & Exact $\rho \le 21$ H10 Verdict [`PROVED` & `VERIFIED BY SYMPY` / `OPEN`]

Polarizing the Fujiki relation yields the cup-product pairing on $\mathrm{Sym}^2 \mathrm{NS}(X)_{\mathbb{Q}} \hookrightarrow H^4(X, \mathbb{Q})$:
$$\int_X (A \cdot B) \cdot (C \cdot D) = \frac{c_X}{3}\Big(b(A, B)b(C, D) + b(A, C)b(B, D) + b(A, D)b(B, C)\Big).$$

**Lemma 2.2 (Nondegeneracy of the Fujiki Pairing on $\mathrm{Sym}^2 \mathrm{NS}(X)_{\mathbb{Q}}$) [`PROVED` & `VERIFIED BY SYMPY`].**  
*For every projective hyper-Kähler 4-fold $X$ with $\rho = \rho(X) \ge 1$, the polarized Fujiki pairing on $\mathrm{Sym}^2 \mathrm{NS}(X)_{\mathbb{Q}}$ is **nondegenerate**. Consequently, there exists a single fixed integer $N_X \ge 1$ such that for every symmetric matrix $M \in \mathrm{Sym}_\rho(\mathbb{Z})$, there exists an explicit integral algebraic 2-cycle $S_M \in \mathrm{Sym}^2 \mathrm{NS}(X) \subset \mathrm{CH}_2(X)$ satisfying*
$$\int_{S_M} (D_1 \cdot D_2) = N_X \cdot (p^T M q) \qquad (\forall D_1 = \textstyle\sum p_i e_i,\; D_2 = \sum q_j e_j \in \mathrm{NS}(X)).$$

*Proof.* Choose a $b$-orthogonal $\mathbb{Q}$-basis $\{e_1, \dots, e_\rho\}$ of $\mathrm{NS}(X)_{\mathbb{Q}}$ with $b(e_i, e_i) = \lambda_i \neq 0$. Under $\langle \cdot, \cdot \rangle_{\mathrm{Fujiki}}$: (i) for $i < j$, $e_i \odot e_j$ is orthogonal to all other basis vectors of $\mathrm{Sym}^2$ with norm $\frac{c_X}{3}\lambda_i \lambda_j \neq 0$; (ii) on $\mathrm{span}\{e_1 \odot e_1, \dots, e_\rho \odot e_\rho\}$, the Gram matrix is $\frac{c_X}{3} \mathrm{diag}(\lambda_1, \dots, \lambda_\rho)(J_\rho + 2 I_\rho)\mathrm{diag}(\lambda_1, \dots, \lambda_\rho)$, where $J_\rho$ is the all-ones matrix. Since $J_\rho + 2I_\rho$ has eigenvalues $\rho + 2$ (mult. $1$) and $2$ (mult. $\rho - 1$), its determinant is $\det(J_\rho + 2I_\rho) = 2^{\rho - 1}(\rho + 2) \neq 0$ (verified in SymPy for all $\rho = 1, \dots, 21$: $112$ at $\rho = 5$, $24{,}117{,}248$ at $\rho = 21$). Clearing the finite denominator of the inverse Gram matrix yields $N_X$. $\square$

**Theorem 2.3 (Exact Calibration of Projected Multi-2-Cycle Pairings on $K_2(A_2)$, $K3^{[2]}$, and $(K3^{[2]})^k$) [`PROVED` & `VERIFIED BY SYMPY` / `OPEN`].**
1. **Single Fixed $K_2(A_2)$ ($\rho = 5$) [`PROVED` & `VERIFIED BY SYMPY`]:** Realizes the cubic Mordell family $y^2 - x^3 = e$ via **self-intersection** pairings $\int_{S_r} D^2 = N \gamma_r(e)$ ($m = 4 \le 5$, $3$ algebraic 2-cycles $S_1, S_2, S_3 \in \mathrm{Sym}^2 \mathrm{NS}(K_2(A_2))$, verified identically in SymPy with $N = 504$).
2. **Single Fixed $K3^{[2]}$ ($\rho = 21$) [`PROVED` & `VERIFIED BY SYMPY`]:** Realizes the full $(p,q)$-symmetrized **bilinear** cubic Mordell family $y^2 - x^3 = e$ via $\int_{S_r} (D_1 \cdot D_2) = N \tilde\gamma_r(e)$ ($m = 10 \le 21$, $17$ algebraic 2-cycles $S_1, \dots, S_{17} \in \mathrm{Sym}^2 \mathrm{NS}(K3^{[2]})$, verified identically in SymPy with $N = 96$ and tested on $e \in \{-2, 1, -7\}$).
3. **H10-Universality on a Single $K3^{[2]}$ ($\rho \le 21$) [`OPEN`]:** Each pairing $\int_{S_r}(D_1 \cdot D_2) = \gamma_r$ is **degree 2** in $(p, q) \in \mathbb{Z}^{21} \times \mathbb{Z}^{21}$. Even for self-intersection $D^2 \cdot S_r$ (avoiding $(p,q)$-symmetrization), a quadratic system in $\le 21$ homogeneous variables (equivalently a single degree-4 equation $P = \sum Q_r^2 = 0$ in $\le 20$ affine variables) is **strictly below the best currently known universal quadratic/degree-4 bound**:
   - **Jones (1982):** smallest known universal degree-4 (quadratic system) bound is **$\nu = 58$** unknowns over $\mathbb{N}$; Jones's $\nu = 21$ universal pair has degree **$\delta = 96$** (not $4$!).
   - **Matiyasevich–Robinson (1975) ($\nu = 13$ over $\mathbb{N}$), Matiyasevich–Jones (1982) ($\nu = 9$ over $\mathbb{N}$), and Zhi-Wei Sun (1992/2021) ($\nu = 11$ over $\mathbb{Z}$):** all have **astronomical degree** ($\delta \gg 4$), and Skolem/Tseitin quadraticization introduces far more than $21$ auxiliary variables.
   - Hence unconditional $\Sigma^0_1$-completeness on a **single** $K3^{[2]}$ ($\rho \le 21$) is **`OPEN`** (equivalent to whether a universal system of quadratic Diophantine equations exists in $\le 20$ affine variables, or $\le 9$ symmetrized bilinear variables).
4. **Finite Products $(K3^{[2]})^k$ and $(K_2(A_2))^k$ [`PROVED` & `VERIFIED BY SYMPY`]:** By Künneth + Verbitsky + Lemma 2.2, $\mathrm{Sym}^2 \mathrm{NS}((K3^{[2]})^k) \hookrightarrow H^4((K3^{[2]})^k, \mathbb{Q})$ is injective with nondegenerate intersection pairing and rank $\rho = 21k$. Using Jones's 58-variable universal quadratic system over $\mathbb{N}$, projected multi-2-cycle pairings $\int_{S_r}(D_1 \cdot D_2) = \gamma_r$ (resp. $\int_{S_r} D^2 = \gamma_r$) are **unconditionally $\Sigma^0_1$-complete (H10-equivalent)** on the single fixed hyper-Kähler product $(K3^{[2]})^k$ for:
   - **Effective / nonnegative-orthant cone $\mathbb{Z}_{\ge 0}^{21k}$:** $k = \mathbf{3}$ ($\rho = 63 \ge 59$) for self-intersection $D^2 \cdot S_r$; $k = \mathbf{6}$ ($\rho = 126 \ge 120$) for $(p,q)$-symmetrized bilinear $(D_1 \cdot D_2) \cdot S_r$.
   - **Unrestricted $\mathrm{NS}((K3^{[2]})^k) \cong \mathbb{Z}^{21k}$** (replacing each $n_i \in \mathbb{N}$ by $n_i = a_i^2 + b_i^2 + c_i^2 + d_i^2$, $58 + 232 = 290$ variables): $k = \mathbf{14}$ ($\rho = 294 \ge 291$) for $D^2 \cdot S_r$; $k = \mathbf{28}$ ($\rho = 588 \ge 584$) for $(D_1 \cdot D_2) \cdot S_r$.  
   *(Identically on $(K_2(A_2))^k$ with $\rho = 5k$ at $k = 12, 24$ on the effective cone and $k = 59, 117$ over unrestricted $\mathbb{Z}$.)*

---

## 3. Exact Reverse-Math Calibration of Round 7's Endomorphism-Pullback & Clifford-Discriminant Results [`PROVED` & `VERIFIED BY SYMPY`]

Applying Round 12's Relativization Barrier (`r12_a2_revmath_hodge_and_manin_reversals.md`, §2.1) rigorously to Round 7's theorems yields **three sharp reverse-mathematics tiers** — plus a crucial subtlety between *finite-tuple* vs. *countable-sequence* oracle-indexed 1-cycles:

**Theorem 3.1 (Exact Reverse-Mathematics Calibration of Round 7 Results over $\mathrm{RCA}_0$) [`PROVED` & `VERIFIED BY SYMPY`].**
1. **Fixed-$E^m$ Endomorphism-Pullback Realizability $\mathrm{EndPullReal}(E^m)$ $\Longleftrightarrow$ $\mathrm{RCA}_0 + \exists\emptyset'$ (`[PROVED / NO-GO for full ACA_0]`):**  
   Fix $A = E^m$ and the H10-universal algebraic 1-cycles $C_1, \dots, C_c \in \mathrm{CH}_1(E^m)$ of Round 7 Thm 2.2. The principle
   $$\mathrm{EndPullReal}(E^m):\quad \forall (\gamma^{(n)})_{n \in \mathbb{N}} \in (\mathbb{Z}^c)^{\mathbb{N}},\;\; \left\{n \in \mathbb{N} : \exists \phi \in \mathrm{End}(E^m)\;\forall r \le c,\; \int_{C_r} \phi^*(P_1) = \gamma^{(n)}_r\right\} \text{ exists}$$
   is **strictly equivalent over $\mathrm{RCA}_0$ to "$\emptyset'$ exists"** (lightface $\Sigma^0_1$-comprehension). It is **strictly above $\mathrm{WKL}_0$** (separated by Jockusch–Soare's low $\omega$-model $\mathcal{M}_{\mathrm{low}} \models \mathrm{WKL}_0 + \neg\exists\emptyset'$) and **strictly below full $\mathrm{ACA}_0$** (separated by the Turing ideal $\mathrm{REC}(\emptyset') \models \mathrm{RCA}_0 + \exists\emptyset' + \neg\mathrm{ACA}_0$).  
   *Relativization Subtlety:* Even if each index $n$ is allowed to specify its own **finite tuple** of 1-cycles $(C_1^{(n)}, \dots, C_{c_n}^{(n)}) \in \mathrm{CH}_1(E^m)^{c_n}$ and integer targets $\gamma^{(n)} \in \mathbb{Z}^{c_n}$, the ambient YES-set $W_{\mathrm{fin}} = \{(B_1, \dots, B_c, \gamma) : \exists v \in \mathbb{Z}^m\,\forall r\,(v^T B_r v = \gamma_r)\}$ is **still a fixed lightface $\Sigma^0_1$ set** ($W_{\mathrm{fin}} \le_m \emptyset'$), so $\mathrm{REC}(\emptyset')$ STILL satisfies finite-tuple realizability and fails $\mathrm{ACA}_0$!
2. **Countable Oracle-Indexed 1-Cycle Sequence $(C_s^{(n)})_{s \in \mathbb{N}}$ on Fixed $E^m$ $\Longleftrightarrow$ FULL $\mathrm{ACA}_0$ (`[PROVED / SYMPY]`):**  
   Over $\mathrm{RCA}_0$, for any fixed $m \ge 1$ (**already $m = 1$, i.e. a single elliptic curve $E$!**), the principle
   $$\mathrm{EndPullReal}_{\mathrm{seq}}(E^m):\quad \forall (C_s^{(n)}, \gamma_s^{(n)})_{n, s \in \mathbb{N}},\;\; \left\{n \in \mathbb{N} : \exists \phi \in \mathrm{End}(E^m)\;\forall s \in \mathbb{N},\; \int_{C_s^{(n)}} \phi^*(P_1) = \gamma_s^{(n)}\right\} \text{ exists}$$
   is **equivalent to FULL $\mathrm{ACA}_0$**.
   *Proof.* ($\Leftarrow$) The predicate $\exists \phi \in M_m(\mathbb{Z})\;\forall s \in \mathbb{N}\,(\int_{C_s^{(n)}} \phi^*(P_1) = \gamma_s^{(n)})$ is $\Sigma^0_2$ in the sequence $(C_s^{(n)}, \gamma_s^{(n)})$, hence exists in $\mathrm{ACA}_0$. ($\Rightarrow$) Given an arbitrary injection $f: \mathbb{N} \hookrightarrow \mathbb{N}$, work on $E^1 = E$ (or the first factor $E_1 \subset E^m$) with $P_1 = [0]$ and $\phi = [d] \in \mathbb{Z}$ ($\phi^*([0]) = d^2 [0]$). Set:
   $$C_0^{(n)} := [E_1],\quad \gamma_0^{(n)} := 1; \qquad C_{s+1}^{(n)} := \begin{cases} [E_1] & \text{if } f(s) = n, \\ 0 & \text{if } f(s) \neq n, \end{cases} \quad \gamma_{s+1}^{(n)} := 0.$$
   For $s = 0$, $\int_{E_1} \phi^*(P_1) = d^2 = 1 \iff d = \pm 1$. For $s \ge 0$, if $f(s) = n$ then $d^2 = 0$ contradicts $d^2 = 1$; if $n \notin \operatorname{ran}(f)$ then $d = 1$ satisfies all $s \in \mathbb{N}$. Hence $n \in R \iff n \notin \operatorname{ran}(f)$, recovering $\operatorname{ran}(f)$ in $\mathrm{RCA}_0$ and proving **full $\mathrm{ACA}_0$** (`r8_manin_hk_morphism_extension.py`, Part 3). $\square$
3. **Fixed-Group (and Varying-Input) Clifford-Discriminant Split/Non-Split Detection $\Longleftarrow$ $\mathrm{RCA}_0$ (`[PROVED]`):**  
   For any fixed finite unitary monodromy group $G \subset \mathrm{U}(d, K)$ (e.g. $G_{32}, G_{33}, G_{34}$), deciding whether a monodromy tuple $\mathbf{g}^{(n)} \in G^{r_n}$ yields a split Weil $2n$-fold is in **$\mathbf{P}$** (Round 7 Thm 3.1(1): Bareiss determinants + Hilbert symbols on primes dividing $2 D |G|$), hence $\Delta^0_1$ and **provable in $\mathrm{RCA}_0$**. Even for arbitrary unfactored inputs $(D_n, \mathbf{g}^{(n)})$ ($\mathbf{NP} \cap \mathbf{coNP}$), trial division + Hilbert symbols is still primitive recursive ($\Delta^0_1$), hence **provable in $\mathrm{RCA}_0$**. $\square$

---

## 4. Master Round 8 Comparison & Calibration Table

| Problem / Principle | Geometric Host | Complexity | Reverse-Math Tier | Status |
| :--- | :--- | :--- | :--- | :--- |
| Bounded-degree algebraic morphism extension ($\deg F \le B$) | Any smooth proj. $Z \subset W, X / \overline{\mathbb{Q}}$ | **$\Delta^0_1$** (Hom-scheme + Nullstellensatz) | **$\mathrm{RCA}_0$** | `PROVED` |
| Pure topological / pure algebraic morphism extension $f: Z \to E^m$ | Fixed $Z \subset W$, $X = E^m$ ($d_{\mathrm{rel}} = \infty$) | **$\mathbf{P}$** (SNF / Albanese linearization) | **$\mathrm{RCA}_0$** | `PROVED` |
| Algebraic morphism extension $F|_{E_1} = f$ with $\int_{C_r} F^*(P_1) = \gamma_r$ | Single fixed $W = E^m$ (Mordell on $E^4$, 2 cycles) | **$\Sigma^0_1$-complete (H10)** | **$\mathrm{RCA}_0 + \exists\emptyset'$** | `PROVED` & `SYMPY` |
| Morphism extension $W \to K3^{[2]}, K_2(A_2)$ ($W$ Fano/RC; dominant $X \to X$) | Hyper-Kähler 4-folds ($d_{\mathrm{rel}} = 6, 5$) | RC image isotropic ($\le 2$); dom. $\mathrm{End} = \mathrm{Aut}$ | $\mathrm{RCA}_0$ (deg $\le B$) | `PROVED` |
| Single-class BBF-Fujiki $q_{\mathrm{BBF}}(D) = c$ or $\int_X D^4 = C$; exact $D_1 \cdot D_2 = \alpha$ | Single $K3^{[2]}$ ($\rho \le 21$) or $K_2(A_2)$ ($\rho \le 5$) | **$\Delta^0_1$** (Grunewald–Segal 1981) | **$\mathrm{RCA}_0$** | `PROVED` |
| Projected multi-2-cycle pairings $\int_{S_r}(D_1 \cdot D_2) = \gamma_r$ (H10-universality) | Single $K3^{[2]}$ ($\rho \le 21$) / $K_2(A_2)$ ($\rho \le 5$) | Hosts Mordell ($m=10 / m=4$); H10 $\le 20$ quad vars | — | `SYMPY` / `OPEN` (H10) |
| Projected multi-2-cycle pairings $\int_{S_r}(D_1 \cdot D_2) = \gamma_r$ on product | Fixed $(K3^{[2]})^k$ ($k=6$ eff. / $k=28$ $\mathbb{Z}$) | **$\Sigma^0_1$-complete (H10)** | **$\mathrm{RCA}_0 + \exists\emptyset'$** | `PROVED` & `SYMPY` |
| Fixed-$E^m$ (or finite-tuple $(C_1^{(n)}, \dots, C_c^{(n)})$) $\mathrm{EndPullReal}(E^m)$ | Single fixed $E^m$ | $\Sigma^0_1$-complete (lightface) | **$\mathrm{RCA}_0 + \exists\emptyset'$** | `PROVED` / `NO-GO` ($\mathrm{ACA}_0$) |
| Countable oracle-indexed 1-cycle sequence $(C_s^{(n)})_{s \in \mathbb{N}}$ on fixed $E^m$ | Single fixed $E^m$ (already $E^1 = E$) | $\Sigma^0_2$ in oracle | **Full $\mathrm{ACA}_0$** | `PROVED` & `SYMPY` |
| Clifford-discriminant split/non-split Weil monodromy detection | Fixed finite $G \subset \mathrm{U}(d, K)$ (or varying) | **$\mathbf{P}$** (fixed $G$) / $\mathbf{NP} \cap \mathbf{coNP}$ (varying) | **$\mathrm{RCA}_0$** | `PROVED` |
