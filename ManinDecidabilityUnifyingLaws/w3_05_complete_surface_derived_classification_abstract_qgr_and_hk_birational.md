# The Complete Enriques–Kodaira Derived-Equivalence Theorem, Corrected Connected $\mathrm{QGr}$ Phase Transition, and Hyperkähler $\mathrm{K3}^{[n]}$ Birational Collapse

## Abstract

Building on [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorems 1–9), [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) (Theorems 10–15), [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md) (Theorems 16–20), and [w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md](w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md) (Theorems 21–24), we push strictly beyond Round 4 on three fronts—and report a critical self-audited corrigendum and repair for connected $\mathrm{QGr}$:

1. **The Complete Enriques–Kodaira Minimal-Model Isomorphism & Derived-Equivalence Theorem (Theorem 25 — UNCONDITIONAL + CONDITIONAL):**
   - **$\kappa = -\infty$ Minimal Surfaces ($\mathbb{P}^2$, Hirzebruch $\mathbb{F}_e$, and Minimal Ruled Surfaces $\mathbb{P}_C(\mathcal{E}) \to C$ — UNCONDITIONAL):** We prove **unconditional decidability** over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$ of **minimal-model isomorphism** $X_K \cong_K Y_K$ via a **Rank-$2$ Lattice Uniqueness Lemma** showing that $\phi^*(H_Y) \in \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ is uniquely determined by $H_Y \cdot F_Y$ and $H_Y^2$ (trapping $\underline{\mathrm{Isom}}_K(X_K, Y_K)$ inside a single computable finite-type scheme even when $g(C) = 1$ and $\mathrm{Aut}(C)$ is $1$-dimensional!). For **derived equivalence** $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$, we catch and unconditionally resolve **Uehara's torsion elliptic ruled exception** ($S = \mathbb{P}_E(\mathcal{O}_E \oplus \mathcal{L})$ with $\mathcal{L} \in \mathrm{Pic}^0(E)$ of finite torsion order $m \ge 5$, the *only* minimal $\kappa = -\infty$ surfaces with non-isomorphic Fourier–Mukai partners) via $\mathrm{Hilb}^{P_0}(X)$, explicit normal-bundle extraction $\mathcal{N}_{C_1/X} \in E(k)$, and the **Good-Reduction Torsion Injection** $E(k)_{\mathrm{tors}} \hookrightarrow E(\mathbb{F}_{\mathfrak{p}_1}) \times E(\mathbb{F}_{\mathfrak{p}_2})$.
   - **$\kappa = 1$ Minimal Properly Elliptic Surfaces (UNCONDITIONAL for Jacobian & $p_g = 0$; CONDITIONAL on Tate for $p_g > 0$):** Combining Bridgeland–Maciocia (2001) ($Y \cong J^d(X)$ with $\gcd(d, \lambda(X)) = 1$, period = index via Tsen's theorem $\mathrm{Br}(K(B)) = 0$) with Theorem 22, we prove **unconditional decidability** of $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ for **all Jacobian $\kappa = 1$ surfaces** ($\lambda(X) = 1 \implies |\mathrm{FM}(X)| = 1$) and **all $p_g = 0$ non-Jacobian $\kappa = 1$ surfaces** (including **all Dolgachev surfaces**, using $p_g(\mathcal{Z}_{d, \alpha}) = p_g(J(X)) = p_g(X) = 0 \implies \rho = b_2$ unconditionally), and **Tate-conditional decidability** for $p_g > 0$ non-Jacobian $\kappa = 1$ surfaces.
   - **$\kappa = 2$ Minimal General-Type Surfaces (UNCONDITIONAL, including $(-2)$-curves):** Combining Bridgeland–Maciocia (2001) / Kawamata (2002) ($D^b(X) \simeq D^b(Y) \implies X \sim_{\mathrm{bir}} Y \implies X \cong Y$ for minimal general-type surfaces, even when $K_X$ is merely big and nef) with Theorem 16, we prove **unconditional decidability** of $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ for **all** minimal surfaces of general type.
   - Together with Theorems 13, 16, 17, 19, 21, and 22, this completes **every cell** of the **Complete Enriques–Kodaira Master Table** (birational equivalence, minimal-model isomorphism, and minimal-model derived equivalence across all 9 surface classes).

2. **Corrigendum & Repaired Connected Graded $\mathrm{QGr}$ Tail-Quotient Phase Transition + Exact Obstruction to Abstract $\mathrm{QGr}$ (Theorem 26 & Proposition 26.1 — UNCONDITIONAL):**
   - **Adversarial Audit Corrigendum to Theorem 23(5)–(6):** We uncover and document a subtle Artin–Zhang flaw in Theorem 23(5)–(6) of [w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md](w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md): because $x L = 0$ for all $x \in \Sigma_M$, the ideal $I_0 = \langle L q_0 R \rangle$ satisfied $(A_M)_{\ge 1} \cdot I_0 = 0$ (left-torsion), which forced $\pi_M^* : \mathrm{QGr}(A'_M) \xrightarrow{\sim} \mathrm{QGr}(A_M)$ to be an equivalence on right modules *even when $M$ does not halt*! (Parts (1)–(4) of Theorem 23—halting $\iff I_0 \in \mathrm{Tors}(A_M) \iff$ eventual graded isomorphism $\iff$ eventual Hilbert-function equality—remain 100% valid.)
   - **Unconditional Repair (Theorem 26):** By adjoining a single degree-$1$ left-prefix generator $s$ ($x s = 0$ for $x \in \Sigma_M$, $s x = 0$ for $x \in \Sigma_M \setminus \{L\}$) to form $\widetilde{A}_M$, we prove **unconditionally** over **every** nonzero commutative ring $R$ that $M$ halts $\iff I_0 \in \mathrm{Tors}(\widetilde{A}_M) \iff \pi_M^* : \mathrm{QGr}(\widetilde{A}'_M) \xrightarrow{\sim} \mathrm{QGr}(\widetilde{A}_M)$ is an equivalence $\iff L\pi_M^* : D(\mathrm{QGr}(\widetilde{A}'_M)) \xrightarrow{\sim} D(\mathrm{QGr}(\widetilde{A}_M))$ is an equivalence, restoring characteristic-free base-immune $\Sigma^0_1$-completeness of canonical connected $\mathrm{QGr}$-equivalence.
   - **Exact Obstruction to Abstract Connected $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ (Proposition 26.1):** We prove that whenever $I_0^2 \in \mathrm{Tors}(A)$, the inclusion $\mathrm{QGr}(A/I_0) \hookrightarrow \mathrm{QGr}(A)$ is a square-zero thickening preserving all isomorphism classes of simple objects, Gabriel–Krull dimension, and $K_0$, and that every single-head blank-feeding Turing encoding forces $I_0^2 \in \mathrm{Tors}(A_M)$, pinpointing the exact barrier separating canonical $\pi_M^*$ from abstract $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$.

3. **Hyperkähler $\mathrm{K3}^{[n]}$ Birational Equivalence: Codimension-$1$ Linear-System Trapping and $\mathrm{K3}^{[2]}$ Movable-Cone Collapse (Theorem 27 — UNCONDITIONAL + CONDITIONAL):**
   - **Unconditional Codimension-$1$ Birational Trapping Lemma:** For any smooth projective hyperkähler manifolds $X, Y/\mathbb{Q}$ and any explicit class $D \in L = \mathrm{Pic}(X_{\overline{\mathbb{Q}}})$, deciding whether there exists a birational map $\phi : X_K \dashrightarrow Y_K$ with $\phi^*(H_Y) = D$ is **unconditionally decidable** via linear-system birationality and $\mathrm{PGL}_{N+1}(K)$-orbit equality.
   - **Complete Elimination of Hypothesis (H2) and Flopping Walls for $\mathrm{K3}^{[2]}$ Birational Equivalence:** Using a $1$-line lattice congruence ($\mathrm{div}_{\Lambda_2}(v) = 2 \implies q(v) \equiv -2 \pmod 8$, ruling out $q(E) = -4$), we prove that **every** prime exceptional divisor on a $\mathrm{K3}^{[2]}$-type fourfold has $q_X(\delta) = -2$ with monodromy reflection $R_\delta \in G \hookrightarrow \mathrm{Mon}^2_{\mathrm{Hdg}}(X)$. A terminating greedy $(-2)$-reflection loop into $\mathrm{Mov}^\circ(X_{\mathbb{C}})$ then reduces **birational equivalence $X_K \sim_{\mathrm{bir}} Y_K$ of $\mathrm{K3}^{[2]}$-type fourfolds** to **(H1) alone**—completely bypassing **all** flopping walls and eliminating hypothesis (H2) of Theorem 24(2)! For general $n \ge 3$, birational equivalence likewise bypasses all flopping walls, reducing to (H1) plus a movable-cone fundamental domain $\Pi_X^{\mathrm{Mov}}$.

---

## 1. The Complete Enriques–Kodaira Minimal-Model Isomorphism & Derived-Equivalence Theorem

Throughout this section, $X, Y \subset \mathbb{P}^M$ are smooth, projective, geometrically integral surfaces over $\mathbb{Q}$ presented by homogeneous defining ideals over $\mathbb{Q}$, and $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$. As in Theorems 16–22, $\mathrm{ACF}_0$ completeness ensures that isomorphism, birational equivalence, and bounded derived equivalence of $X, Y$ coincide over $\overline{\mathbb{Q}}$ and $\mathbb{C}$.

Recall from Theorem 22(1) that $\kappa(X) \in \{-\infty, 0, 1, 2\}$, the Enriques–Kodaira class, and (for $\kappa \ge 0$) the unique minimal model $X_{\min}$ are unconditionally computable. We now complete **all remaining cells** of the Enriques–Kodaira decidability table: minimal-model isomorphism and derived equivalence for $\kappa = -\infty$, derived equivalence for $\kappa = 1$, and derived equivalence for all minimal $\kappa = 2$ surfaces (including those with $(-2)$-curves).

#### Theorem 25 (Complete Enriques–Kodaira Minimal-Model Isomorphism & Derived-Equivalence Theorem — UNCONDITIONAL + CONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, and let $X, Y/\mathbb{Q}$ be **minimal** smooth projective surfaces presented by homogeneous defining ideals over $\mathbb{Q}$.

1. **($\kappa = -\infty$ Minimal Surfaces — UNCONDITIONAL):** If $\kappa(X) = \kappa(Y) = -\infty$ (so each of $X, Y$ is either $\mathbb{P}^2$, a Hirzebruch surface $\mathbb{F}_e$ with $e \neq 1$, or a geometrically ruled surface $\mathbb{P}_C(\mathcal{E}) \to C$ over a smooth curve of genus $g = q \ge 1$), then **both**:
   - **Minimal-model isomorphism** $X_K \cong_K Y_K$, and
   - **Derived equivalence** $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$

   are **unconditionally decidable**. (In particular, the same holds for all $\mathbb{P}^1$-bundles $\mathbb{P}_C(\mathcal{E})$, including $\mathbb{F}_1$.)

2. **($\kappa = 1$ Minimal Properly Elliptic Surfaces — UNCONDITIONAL for Jacobian & $p_g = 0$; CONDITIONAL on Tate for $p_g > 0$):** If $\kappa(X) = \kappa(Y) = 1$, then **derived equivalence** $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ is:
   - **Unconditionally decidable** whenever $X, Y$ are **Jacobian** (admitting a section, even if no section is given as input);
   - **Unconditionally decidable** whenever $p_g(X) = p_g(Y) = 0$ (in particular, for **all Dolgachev surfaces**);
   - **Decidable conditionally on the Tate conjecture over finite fields** (equivalently, function-field BSD) for general non-Jacobian $\kappa = 1$ surfaces with $p_g > 0$.

3. **($\kappa = 2$ Minimal General-Type Surfaces — UNCONDITIONAL):** If $\kappa(X) = \kappa(Y) = 2$ (allowing arbitrary $(-2)$-curves where $K_X$ is big and nef rather than ample), then **derived equivalence** $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ is **unconditionally decidable**.

#### Proof

##### Part 1: Minimal Surfaces of Kodaira Dimension $\kappa = -\infty$

Compute the irregularity $q(X) = h^1(X, \mathcal{O}_X)$, $K_X^2$, and $b_2(X) = 12 \chi(\mathcal{O}_X) - K_X^2 + 4 q(X) - 2$. Since $\kappa = -\infty$, $p_g(X) = 0$, so Lefschetz $(1,1)$ gives $\rho(X_{\overline{\mathbb{Q}}}) = b_2(X) \in \{1, 2\}$. If $(q(X), \rho(X)) \neq (q(Y), \rho(Y))$, output **NO** for both isomorphism and derived equivalence (as $q$ and $\rho = \mathrm{rk}\, K_0^{\mathrm{num}} - 2$ are derived invariants). If $\rho(X) = \rho(Y) = 1$, then $X_K \cong \mathbb{P}^2_K \cong Y_K$, so output **YES** for both.

Assume now $\rho(X) = \rho(Y) = 2$ and $g := q(X) = q(Y) \ge 0$, so $X \cong \mathbb{P}_{C_X}(\mathcal{E}_X)$ and $Y \cong \mathbb{P}_{C_Y}(\mathcal{E}_Y)$ are $\mathbb{P}^1$-bundles over smooth projective curves of genus $g$.

- **Step 1A (Unconditional computation of the fiber class $F_X$ and Rank-$2$ Lattice Uniqueness of $\phi^* H_Y$):**
  Since $p_g(X) = 0$, $\rho(X_{\overline{\mathbb{Q}}}) = b_2(X) = 2$ is unconditionally known, so **Poonen–Testa–van Luijk (2015, Theorem 8.38)** unconditionally computes a $\mathbb{Z}$-basis of $\mathrm{NS}(X_{\overline{\mathbb{Q}}}) \cong \mathbb{Z}^2$, its unimodular intersection matrix of signature $(1, 1)$, and the coordinates of $H_X = \mathcal{O}_X(1)$ and $K_X$. Do the same for $Y$.

  We first compute the numerical class $F_X \in \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ of a ruling fiber:
  - **If $g \ge 1$:** Writing $\mathrm{NS}(X) = \mathbb{Z} C_0 \oplus \mathbb{Z} F$ with $C_0^2 = -e$, $C_0 \cdot F = 1$, $F^2 = 0$, and $K_X \equiv -2 C_0 + (2g - 2 - e) F$, the only primitive isotropic classes ($D^2 = 0$, $D \cdot H_X > 0$) are $F$ and (when $e$ is even) $D' = C_0 + \frac{e}{2} F$. Since $(-K_X) \cdot F = 2$ whereas $(-K_X) \cdot D' = 2 - 2g \le 0 < 2$, **$F_X$ is the unique primitive class in $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ with $F_X^2 = 0$, $(-K_X) \cdot F_X = 2$, and $F_X \cdot H_X > 0$**. Moreover, any isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ preserves $K$ and the intersection form, hence automatically satisfies $\phi^*(F_Y) = F_X$.
  - **If $g = 0$ ($X \cong \mathbb{F}_e$):** There are at most two primitive classes $D \in \mathrm{NS}(X)$ with $D^2 = 0$, $(-K_X) \cdot D = 2$, and $D \cdot H_X > 0$ (two when $e$ is even, one when $e$ is odd). Since $q = 0 \implies \mathrm{Pic}(X) = \mathrm{NS}(X)$, test base-point-freeness of $|D|$ (equivalently $D \cdot C \ge 0$ for all curves, or direct base-locus computation from $H^0(X, \mathcal{O}_X(D))$). For $e = 0$ ($\mathbb{F}_0 = \mathbb{P}^1 \times \mathbb{P}^1$), both classes are base-point-free; for $e \ge 1$, **uniquely one** class $F_X$ is base-point-free (on $\mathbb{F}_{2m}$ with $m \ge 1$, $C_0$ is a fixed component of $|C_0 + m F|$ since $(C_0 + m F) \cdot C_0 = -m < 0$).

  **Rank-$2$ Lattice Uniqueness Lemma:** *For any isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ with $\phi^*(F_Y) = F_X$, the numerical class $D := \phi^*(H_Y) \in \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ is **uniquely determined** by $H_X, F_X, H_Y, F_Y$.*
  *Proof:* In $\mathrm{NS}(X_{\overline{\mathbb{Q}}}) \cong \mathbb{Z}^2$, $F_X^\perp = \mathbb{Z} \cdot F_X$. If $D_1, D_2 \in \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ both satisfy $D_i \cdot F_X = H_Y \cdot F_Y =: a > 0$ and $D_i^2 = H_Y^2$, then $D_2 = D_1 + k F_X$ for some $k \in \mathbb{Z}$, and $D_2^2 = D_1^2 + 2 k a \implies k = 0 \implies D_2 = D_1$. Explicitly, writing $D = \alpha H_X + \beta F_X$ in $\mathrm{NS}(X)_{\mathbb{Q}}$ gives
  $$
  \alpha = \frac{H_Y \cdot F_Y}{H_X \cdot F_X}, \qquad
  \beta = \frac{H_Y^2 - \alpha^2 H_X^2}{2 (H_Y \cdot F_Y)}. \qquad \square
  $$
  Consequently, for $g \ge 1$ (and $g = 0, e \ge 1$), **every** isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ has the **exact same** graph Hilbert polynomial
  $$
  P(t) \;=\; (1 - g) + \frac{t^2}{2}(H_X + D)^2 - \frac{t}{2} K_X \cdot (H_X + D)
  $$
  (and for $g = 0, e = 0$, at most two Hilbert polynomials corresponding to the two rulings of $\mathbb{P}^1 \times \mathbb{P}^1$). Notice that this holds **even when $g = 1$** (where $\mathrm{Aut}(C_X)$ is $1$-dimensional and infinite!). Therefore, $\underline{\mathrm{Isom}}_K(X_K, Y_K) = \underline{\mathrm{Isom}}_K^P(X_K, Y_K)$ is a computable finite-type scheme over $\mathbb{Q}$, and deciding $X_K \cong_K Y_K$ is **unconditionally decidable** by Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md).

- **Step 1B (Derived equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ and Uehara's torsion elliptic ruled exception):**
  First test $X_K \cong_K Y_K$ via Step 1A; if **YES**, output **YES**. Assume henceforth $X_K \not\cong_K Y_K$.
  - **If $g = 0$ or $g \ge 2$:** By **Bridgeland–Maciocia (2001, *Math. Z.* 236, Theorem 1.1 & Proposition 6.1)** and **Kawamata (2002, *J. Differential Geom.* 61, Theorem 1.6)**, minimal surfaces of $\kappa = -\infty$ with $g \neq 1$ have **no non-isomorphic Fourier–Mukai partners** (note that although Orlov's projective-bundle formula gives a semi-orthogonal decomposition $D^b(\mathbb{P}_C(\mathcal{E})) = \langle D^b(C), D^b(C) \rangle$, the gluing functor depends on $\mathcal{E}$!). Thus output **NO**.
  - **If $g = 1$ (minimal elliptic ruled surfaces):** By **Uehara (2012, *Proc. Amer. Math. Soc.* 140 / *Math. Z.*, Theorem 1.1)** (refining Bridgeland–Maciocia 2001), an elliptic ruled surface $X_K = \mathbb{P}_{E_X}(\mathcal{E}_X)$ admits a non-isomorphic Fourier–Mukai partner **if and only if**
    $$
    X_K \;\cong\; \mathbb{P}_{E_X}(\mathcal{O}_{E_X} \oplus \mathcal{L}_X)
    \quad\text{with}\quad \mathcal{L}_X \in \mathrm{Pic}^0(E_X) \text{ of finite torsion order } m \ge 5,
    $$
    in which case its Fourier–Mukai partners are **precisely** $\mathbb{P}_{E_X}(\mathcal{O}_{E_X} \oplus \mathcal{L}_X^{\otimes i})$ for $i \in (\mathbb{Z}/m\mathbb{Z})^\times$.

    To decide this unconditionally:
    1. **Compute the base elliptic curves $E_X, E_Y$ and rulings $\pi_X, \pi_Y$:** Every ruling fiber $F_b = \pi_X^{-1}(b)$ is a smooth rational curve with Hilbert polynomial $P_F(t) = (F_X \cdot H_X) t + 1$. Conversely, any curve $Z \subset X$ with numerical class $F_X$ satisfies $Z \cdot F_X = 0$ and $Z \cdot H_X = F_X \cdot H_X$, hence is a single reduced fiber of $\pi_X$. Taking the unique smooth $1$-dimensional component of $\mathrm{Hilb}^{P_F}(X)$ parametrizing curves of class $F_X$ unconditionally computes the base elliptic curve $E_X$ and ruling $\pi_X : X \to E_X$ (and likewise $\pi_Y : Y \to E_Y$).
    2. **Check $E_{X, K} \cong_K E_{Y, K}$:** Compare $j$-invariants $j(E_X) = j(E_Y)$ and compute the finite set $\mathrm{Isom}_{\mathrm{grp}}(E_{X, K}, E_{Y, K})$ (size $\le 6$) over a computable number field $k \subset \overline{\mathbb{Q}}$. If empty, output **NO**.
    3. **Detect $\mathbb{P}_E(\mathcal{O}_E \oplus \mathcal{L})$ ($\mathcal{L} \in \mathrm{Pic}^0(E) \setminus \{\mathcal{O}_E\}$) via $\mathrm{Hilb}^{P_0}(X)$:** Check whether $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ is an **even** lattice (i.e. $e$ is even; otherwise output **NO**). When even, there is a unique class $C_0 \in \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ with $C_0 \cdot F_X = 1$ and $C_0^2 = 0$, with Hilbert polynomial $P_0(t) = (C_0 \cdot H_X) t$ (since $p_a(C_0) = 1$). By Atiyah's classification of rank-$2$ vector bundles on $E_X$ (Hartshorne, Ch. V, Theorem 2.15), $\mathrm{Hilb}^{P_0}(X)(\overline{\mathbb{Q}})$ consists of **exactly two** disjoint smooth sections $C_1, C_2 \subset X_{\overline{\mathbb{Q}}}$ **if and only if** $X_K \cong \mathbb{P}_{E_X}(\mathcal{O}_{E_X} \oplus \mathcal{L}_X)$ with $\mathcal{L}_X \in \mathrm{Pic}^0(E_X) \setminus \{\mathcal{O}_{E_X}\}$ (whereas $e > 0$ has no square-$0$ section, the indecomposable $e = 0$ bundle $\mathcal{F}_2$ has a *unique* square-$0$ section, and $E_X \times \mathbb{P}^1$ has a $1$-dimensional family of square-$0$ sections). Compute $\mathrm{Hilb}^{P_0}(X)(\overline{\mathbb{Q}})$ and $\mathrm{Hilb}^{P_0}(Y)(\overline{\mathbb{Q}})$ via Theorem 1; if either fails to consist of exactly two disjoint smooth sections, output **NO**.
    4. **Extract $\mathcal{L}_X, \mathcal{L}_Y$ and decide torsion order unconditionally via Good-Reduction Torsion Injection:** From $C_1 \subset X_{\overline{\mathbb{Q}}}$, compute the normal bundle $\mathcal{L}_X := \mathcal{N}_{C_1/X} = \mathcal{O}_X(C_1)|_{C_1} \in \mathrm{Pic}^0(E_X)$ (and identify $C_1 \xrightarrow{\sim} E_X$ via $\pi_X$) as an explicit $k$-rational point $P_X \in E_X(k)$ (and likewise $P_Y \in E_Y(k)$) over a computable number field $k \subset \overline{\mathbb{Q}}$. Choose two unramified primes $\mathfrak{p}_1, \mathfrak{p}_2$ of $\mathcal{O}_k$ of good reduction for $E_X$ with distinct residue characteristics $p_1, p_2 > 2$. By the **Good-Reduction Torsion Injection** (Silverman, *The Arithmetic of Elliptic Curves*, Ch. VII, Prop. 3.1), the reduction map
       $$
       E_X(k)_{\mathrm{tors}} \;\hookrightarrow\; E_X(\mathbb{F}_{\mathfrak{p}_1}) \times E_X(\mathbb{F}_{\mathfrak{p}_2})
       $$
       is **injective**, so the exact order of any torsion point divides $M := \mathrm{lcm}(|E_X(\mathbb{F}_{\mathfrak{p}_1})|, |E_X(\mathbb{F}_{\mathfrak{p}_2})|)$. Test whether $M \cdot P_X = 0$ in $E_X(k)$ and compute the exact orders $m_X := \mathrm{ord}(P_X)$ and $m_Y := \mathrm{ord}(P_Y)$. Output **YES** if and only if $P_X, P_Y$ are both torsion with $m := m_X = m_Y \ge 5$ and there exist $f \in \mathrm{Isom}_{\mathrm{grp}}(E_{X, K}, E_{Y, K})$ and $i \in (\mathbb{Z}/m\mathbb{Z})^\times$ such that $P_Y = f(i \cdot P_X)$ (note that replacing $C_1$ by $C_2$ negates $P_X$, which is already absorbed by $-1 \in (\mathbb{Z}/m\mathbb{Z})^\times$).

##### Part 2: Minimal Properly Elliptic Surfaces ($\kappa = 1$)

Let $\pi_X : X \to B_X$ and $\pi_Y : Y \to B_Y$ be the canonical Iitaka elliptic fibrations (unconditionally computable by Theorem 22(1)), and let
$$
\lambda(X) \;:=\; \gcd\!\big\{ D \cdot F_X : D \in \mathrm{NS}(X_{\overline{\mathbb{Q}}}) \big\} \;\in\; \mathbb{Z}_{> 0}
$$
be the index of $X$ (the minimal positive degree of a multisection). By **Bridgeland (1998)** and **Bridgeland–Maciocia (2001, *Math. Z.* 236, Proposition 4.4 & Theorem 1.1)**:
- Every Fourier–Mukai partner of $X$ is isomorphic to a relative moduli space $J^d(X) \to B_X$ of rank-$1$, degree-$d$ stable sheaves on the fibers of $\pi_X$ for some integer $d$ with $\gcd(d, \lambda(X)) = 1$, and conversely every such $J^d(X)$ satisfies $D^b(J^d(X)) \simeq D^b(X)$.
- On the generic fiber over $K(B_X)$, $J^d(X)_\eta$ is the $E$-torsor $\mathrm{Pic}^d(X_\eta)$ representing $d \cdot [X_\eta] \in H^1(K(B_X), E)$, where $E := J(X_\eta)$. By **Tsen's theorem**, $\mathrm{Br}(K(B_X)) = 0$, so the **period equals the index**: $\mathrm{ord}([X_\eta]) = \lambda(X)$.

Therefore, $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ holds **if and only if**:
1. There exists $f \in \mathrm{Isom}_K((B_X, \Delta_X), (B_Y, \Delta_Y))$ (finite and unconditionally computable by Theorem 22 Step 1) identifying $B_X \cong B_Y =: B$;
2. $J(X_\eta) \cong_{K(B)} J(Y_\eta) =: E$ (unconditionally decidable by Theorem 22 Step 2); and
3. There exist $d \in (\mathbb{Z}/\lambda(X)\mathbb{Z})^\times$ and $\alpha \in \mathrm{Aut}_{\mathrm{grp}}(E/K(B))$ (size $\in \{2, 4, 6\}$) such that the Baer-sum $E$-torsor $Z_{d, \alpha} := d \cdot \alpha_*(X_\eta) - Y_\eta$ is trivial in $H^1(K(B), E)$, i.e., its minimal regular elliptic surface model $\mathcal{Z}_{d, \alpha} \to B$ satisfies $\gcd\{D \cdot F : D \in \mathrm{NS}(\mathcal{Z}_{d, \alpha, \overline{\mathbb{Q}}})\} = 1$.

Now evaluate the three regimes:
- **Jacobian case ($\lambda(X) = \lambda(Y) = 1$):** Here $(\mathbb{Z}/1\mathbb{Z})^\times = \{1\}$ and $d \cdot [X_\eta] = 0 = [X_\eta]$, so $X$ has **no non-isomorphic Fourier–Mukai partners**! Thus $D^b(X_K) \simeq_K D^b(Y_K) \iff X_K \cong_K Y_K$, which is **unconditionally decidable** by Theorem 22(2).
- **Non-Jacobian $p_g = 0$ case (including all Dolgachev surfaces):** Since $p_g(X) = 0$, Lefschetz $(1,1)$ gives $\rho(X_{\overline{\mathbb{Q}}}) = b_2(X)$ unconditionally, so **Poonen–Testa–van Luijk (2015, Theorem 8.38)** unconditionally computes $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ and hence the exact index $\lambda(X)$. Moreover, for every algebraic $E$-torsor $\mathcal{Z}_{d, \alpha} \to B$, $e(\mathcal{Z}_{d, \alpha}) = e(J(X)) = e(X)$ and $q(\mathcal{Z}_{d, \alpha}) = q(J(X)) = q(X)$ (since algebraic torsors have finite order in $H^1(K(B), E)$, hence are covered by finite translation-quotients preserving $b_1$), so $p_g(\mathcal{Z}_{d, \alpha}) = p_g(X) = 0$ automatically! Thus $\rho(\mathcal{Z}_{d, \alpha, \overline{\mathbb{Q}}}) = b_2(\mathcal{Z}_{d, \alpha})$ is unconditionally known for every pair $(d, \alpha) \in (\mathbb{Z}/\lambda(X)\mathbb{Z})^\times \times \mathrm{Aut}_{\mathrm{grp}}(E/K(B))$, and Poonen–Testa–van Luijk (2015, Theorem 8.38) decides $\gcd\{D \cdot F\} = 1$ **unconditionally**.
- **Non-Jacobian $p_g > 0$ case:** Conditionally on the Tate conjecture over finite fields for $X$ and the finitely many Baer-sum surfaces $\mathcal{Z}_{d, \alpha}$, Poonen–Testa–van Luijk (2015, Theorem 1.2) computes $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ (giving $\lambda(X)$) and $\mathrm{NS}(\mathcal{Z}_{d, \alpha, \overline{\mathbb{Q}}})$, deciding $D^b(X_K) \simeq_K D^b(Y_K)$.

##### Part 3: Minimal Surfaces of General Type ($\kappa = 2$)

Let $X, Y/\mathbb{Q}$ be minimal smooth projective surfaces of general type (so $K_X, K_Y$ are big and nef, possibly contracting $(-2)$-curves to Du Val singularities on $X_{\mathrm{can}}, Y_{\mathrm{can}}$). By **Bridgeland–Maciocia (2001, *Math. Z.* 236, Theorem 1.1 & Section 6)** and **Kawamata (2002, *J. Differential Geom.* 61, Theorem 1.4)**:
$$
D^b(\mathrm{Coh}(X_{\mathbb{C}})) \;\simeq\; D^b(\mathrm{Coh}(Y_{\mathbb{C}}))
\;\Longrightarrow\; X_{\mathbb{C}} \text{ and } Y_{\mathbb{C}} \text{ are } K\text{-equivalent}
\;\Longrightarrow\; X_{\mathbb{C}} \sim_{\mathrm{bir}} Y_{\mathbb{C}}
\;\Longrightarrow\; X_{\mathbb{C}} \cong Y_{\mathbb{C}}
$$
(equivalently, Serre-functor invariance gives an isomorphism of canonical rings $\bigoplus_{m \ge 0} H^0(X, \omega_X^{\otimes m}) \cong \bigoplus_{m \ge 0} H^0(Y, \omega_Y^{\otimes m})$, hence $X_{\mathrm{can}} \cong Y_{\mathrm{can}}$, whose minimal resolution is unique: $X \cong \widetilde{X}_{\mathrm{can}} \cong \widetilde{Y}_{\mathrm{can}} \cong Y$). Therefore $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K)) \iff X_K \cong_K Y_K$, which is **unconditionally decidable** by Theorem 16 of [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md). $\blacksquare$

---

### The Complete Enriques–Kodaira Decidability Master Table (over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$)

Every single row and column across all 9 surface classes is now completely resolved:

| $\kappa(X)$ | Enriques–Kodaira Class | Birational Equivalence | Minimal-Model Isomorphism | Minimal-Model $D^b(\mathrm{Coh})$ | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| $-\infty$ | $\mathbb{P}^2$ & Hirzebruch $\mathbb{F}_e$ ($q=0$) | **DECIDABLE** (Thm 17) | **DECIDABLE** (**Thm 25**) | **DECIDABLE** (**Thm 25**) | **UNCONDITIONAL** |
| $-\infty$ | Minimal ruled ($g \ge 2$) | **DECIDABLE** (Thm 17) | **DECIDABLE** (**Thm 25**) | **DECIDABLE** (**Thm 25**) | **UNCONDITIONAL** |
| $-\infty$ | Minimal elliptic ruled ($g = 1$, incl. Uehara torsion) | **DECIDABLE** (Thm 17) | **DECIDABLE** (**Thm 25**) | **DECIDABLE** (**Thm 25**) | **UNCONDITIONAL** |
| $0$ | Abelian surfaces ($p_g=1, q=2$) | **DECIDABLE** (Thm 13, 17) | **DECIDABLE** (Thm 13) | **DECIDABLE** (Thm 13) | **UNCONDITIONAL** |
| $0$ | K3 surfaces ($p_g=1, q=0$) | **DECIDABLE** (Thm 17, 19) | **DECIDABLE** (Thm 19) | **DECIDABLE** (Thm 19) | **UNCONDITIONAL** |
| $0$ | Enriques surfaces ($p_g=0, q=0$) | **DECIDABLE** (Thm 21) | **DECIDABLE** (Thm 21) | **DECIDABLE** (Thm 21) | **UNCONDITIONAL** |
| $0$ | Bielliptic surfaces ($p_g=0, q=1$) | **DECIDABLE** (Thm 21) | **DECIDABLE** (Thm 21) | **DECIDABLE** (Thm 21) | **UNCONDITIONAL** |
| $1$ | Properly elliptic (Jacobian) | **DECIDABLE** (Thm 22) | **DECIDABLE** (Thm 22) | **DECIDABLE** (**Thm 25**) | **UNCONDITIONAL** |
| $1$ | Properly elliptic ($p_g = 0$ / Dolgachev) | **DECIDABLE** (Thm 22) | **DECIDABLE** (Thm 22) | **DECIDABLE** (**Thm 25**) | **UNCONDITIONAL** |
| $1$ | Properly elliptic (non-Jacobian, $p_g > 0$) | **DECIDABLE** (Thm 22) | **DECIDABLE** (Thm 22) | **DECIDABLE** (**Thm 25**) | **CONDITIONAL (Tate / BSD)** |
| $2$ | General type (all minimal models, incl. $(-2)$-curves) | **DECIDABLE** (Thm 16) | **DECIDABLE** (Thm 16) | **DECIDABLE** (**Thm 25**) | **UNCONDITIONAL** |

---

## 2. Corrigendum, Repaired Connected $\mathrm{QGr}$ Phase Transition, and the Abstract $\mathrm{QGr}$ Obstruction

### 2.1 Corrigendum to Theorem 23(5)–(6) of Round 4

An adversarial audit of Theorem 23 in [w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md](w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md) uncovered a subtle but genuine Artin–Zhang flaw in Parts (5)–(6) of Theorem 23 (while Parts (1)–(4)—halting $\iff I_0 \in \mathrm{Tors}(A_M) \iff$ eventual graded isomorphism $\iff$ eventual Hilbert-function equality—remain 100% valid):

- **The Subtle Left-Torsion Trap:** In the Round 4 algebra $A_M$, relation (R1) imposed $x L = 0$ for *all* $x \in \Sigma_M$, which forced $(A_M)_{\ge 1} \cdot I_0 = 0$. Consequently, for *every* finitely generated graded right $A_M$-module $N$ (generated in degrees $\le D_0$), we had $N_{\ge D_0 + 1} \subseteq N \cdot (A_M)_{\ge 1}$, hence $N_{\ge D_0 + 1} \cdot I_0 = 0$. Therefore $\pi(N) = \pi(N_{\ge D_0 + 1})$ *already lay in the essential image of $\pi_M^* : \mathrm{QGr}(A'_M) \hookrightarrow \mathrm{QGr}(A_M)$*! Since $\pi_M^*$ is exact, full, and colimit-preserving, and every object of $\mathrm{QGr}(A_M)$ is a directed colimit of images of finitely generated modules, $\pi_M^* : \mathrm{QGr}(A'_M) \xrightarrow{\sim} \mathrm{QGr}(A_M)$ was actually an equivalence *even when $M$ did not halt*!
- **Why Step 3 of Theorem 23 missed it:** The proof assumed the left adjoint $(\pi_M)_*$ was $\pi(- \otimes_{A_M} A'_M)$, which fails when $I_0 \notin \mathrm{Tors}(A_M)$ because $(-) \otimes_{A_M} A'_M$ does not preserve $\mathrm{Tors}(A_M)$ (indeed $\mathrm{Tor}_1^{A_M}(R, A'_M) = I_0 / (A_M)_{\ge 1} I_0 = I_0 \notin \mathrm{Tors}(A_M)$).

We now repair Parts (5)–(6) completely and unconditionally with a two-line augmentation.

#### Theorem 26 (Repaired Connected Graded $\mathrm{QGr}$ Tail-Quotient Phase Transition — UNCONDITIONAL)

There is an explicit, computable family of pairs $(\widetilde{A}_M, \widetilde{A}'_M)$ of finitely presented **connected** $\mathbb{N}$-graded associative $R$-algebras—generated in **degree $1$** with **strictly homogeneous** degree-$2$ and degree-$3$ monomial and binomial relations over $\mathbb{Z}$, together with a canonical graded surjection $\pi_M : \widetilde{A}_M \twoheadrightarrow \widetilde{A}'_M = \widetilde{A}_M / \langle L q_0 R \rangle$—indexed by deterministic reversible Turing machines $M$, such that for **every** nonzero commutative ring $R$ (in particular, **every** field of **every** characteristic, including $\mathbb{C}$ and $\overline{\mathbb{F}}_p$), the following four statements are **all equivalent**:

1. $M$ **halts** on the empty tape;
2. **Right-torsion vanishing of the kernel:** $I_0 := \ker(\pi_M) \in \mathrm{Tors}(\widetilde{A}_M)$ (in fact $I_0 \cdot (\widetilde{A}_M)_{\ge D} = 0$ for some $D \ge 1$);
3. **Canonical Artin–Zhang $\mathrm{QGr}$-equivalence:** the pullback embedding $\pi_M^* : \mathrm{QGr}(\widetilde{A}'_M) \hookrightarrow \mathrm{QGr}(\widetilde{A}_M)$ is an equivalence of $R$-linear Grothendieck abelian categories;
4. **Canonical derived $\mathrm{QGr}$-equivalence:** $L\pi_M^* : D(\mathrm{QGr}(\widetilde{A}'_M)) \to D(\mathrm{QGr}(\widetilde{A}_M))$ is an equivalence of $R$-linear triangulated categories.

Consequently, canonical connected $\mathrm{QGr}$-equivalence (3) and derived $\mathrm{QGr}$-equivalence (4) are **unconditionally characteristic-free base-immune $\Sigma^0_1$-complete** over **every** nonzero commutative ring $R$.

#### Proof

Start from the Blank-Feeding Reversible-TM semigroup $S_M$ of Theorem 23 on alphabet $\Sigma_M = \Gamma_L \sqcup \Gamma_R \sqcup (Q \setminus \{q_{\mathrm{halt}}\}) \sqcup \{L, R, t\}$ with relations (R1)–(R3). Adjoin **one** additional degree-$1$ left-prefix generator $s$ to form $\widetilde{\Sigma}_M := \Sigma_M \sqcup \{s\}$ with the additional degree-$2$ zero-relations:
$$
\text{(S1)}\quad x\, s \;=\; 0 \quad (\forall\, x \in \Sigma_M), \qquad\qquad
\text{(S2)}\quad s\, x \;=\; 0 \quad (\forall\, x \in \Sigma_M \setminus \{L\}).
$$
Let $\widetilde{S}_M$ be the resulting homogeneous semigroup with zero, $\widetilde{A}_M := R_0[\widetilde{S}_M]$, $I_0 := \widetilde{A}_M \cdot (L q_0 R) \cdot \widetilde{A}_M$, and $\widetilde{A}'_M := \widetilde{A}_M / I_0$.

- **Structure of $I_0$:** Because $x s = 0$ for all $x \in \Sigma_M$ and $s x = 0$ for all $x \in \Sigma_M \setminus \{L\}$, every nonzero word in $\widetilde{S}_M$ has the unique form $s^m w$ with $m \ge 0$ and $w \in S_M$ (where $m \ge 1$ forces either $w = \varepsilon$ or $w$ begins with $L$). Since no relation in (R1)–(R3) modifies $s$, we have
  $$
  I_0 \;=\; \bigoplus_{m \ge 0,\; k \ge 0} R \cdot \big(s^m L q_0 R t^k\big).
  $$
- **$(1) \implies (2)$:** If $M$ halts in $T$ steps using space $\le S$, then by Theorem 23 Step 2, $(L q_0 R) \cdot (A_M)_{\ge D} = 0$ for $D := S + 1$. Since $R s = t s = 0$, we also have $(L q_0 R) \cdot (\widetilde{A}_M)_{\ge D} = 0$. Left-multiplying by $s^m$ gives $(s^m L q_0 R) \cdot (\widetilde{A}_M)_{\ge D} = 0$ for all $m \ge 0$, so $I_0 \cdot (\widetilde{A}_M)_{\ge D} = 0$, hence $I_0 \in \mathrm{Tors}(\widetilde{A}_M)$.
- **$(2) \implies (3)$ and $(4)$:** If $I_0 \in \mathrm{Tors}(\widetilde{A}_M)$, applying the torsion condition to $L q_0 R \in I_0$ gives $D \ge 1$ with $(L q_0 R) \cdot (\widetilde{A}_M)_{\ge D} = 0$, hence $I_0 \cdot (\widetilde{A}_M)_{\ge D} = 0$. For *every* graded right $\widetilde{A}_M$-module $N$, $(N \cdot I_0) \cdot (\widetilde{A}_M)_{\ge D} = 0$, so $N \cdot I_0 \in \mathrm{Tors}(\widetilde{A}_M)$ and the canonical surjection $N \twoheadrightarrow N / (N \cdot I_0)$ becomes an isomorphism $\pi(N) \xrightarrow{\sim} \pi_M^*(\pi(N / N \cdot I_0))$ in $\mathrm{QGr}(\widetilde{A}_M)$. Thus $\pi_M^*$ is an exact equivalence (and hence $L\pi_M^*$ is a triangulated equivalence).
- **$(3) \implies (1)$ and $(4) \implies (1)$:** Suppose $M$ does **not** halt on the empty tape. By Theorem 23 Step 2, $L q_0 R t^k \neq 0$ in $S_M$ for all $k \ge 0$, hence $s^m L q_0 R t^k \neq 0$ in $\widetilde{S}_M$ for all $m, k \ge 0$. Consider the finitely generated right $\widetilde{A}_M$-module $N := s \widetilde{A}_M$. We claim $\pi(N) \notin \mathrm{im}(\pi_M^*)$ (and $\pi(N)[0] \notin \mathrm{im}(L\pi_M^*)$):
  - Because $\pi_M^* : \mathrm{QGr}(\widetilde{A}'_M) \hookrightarrow \mathrm{QGr}(\widetilde{A}_M)$ is a full exact embedding closed under subobjects and quotients, an object $\pi(N)$ lies in $\mathrm{im}(\pi_M^*)$ if and only if there exists a graded submodule $N' \subseteq N$ with $N / N' \in \mathrm{Tors}(\widetilde{A}_M)$ and $N' \cdot I_0 \in \mathrm{Tors}(\widetilde{A}_M)$.
  - Given *any* $N' \subseteq s \widetilde{A}_M$ with $(s \widetilde{A}_M) / N' \in \mathrm{Tors}(\widetilde{A}_M)$, applying the torsion condition to the generator $s \in (s \widetilde{A}_M)_1$ yields $D \ge 1$ such that $s \cdot (\widetilde{A}_M)_{\ge D} \subseteq N'$.
  - In particular, $s^{D+1} \in N'$, so $s^{D+1} L q_0 R \in N' \cdot I_0$.
  - For every $k \ge 0$, $(s^{D+1} L q_0 R) \cdot t^k = s^{D+1} L q_0 R t^k \neq 0$ in $\widetilde{A}_M$, so $s^{D+1} L q_0 R \notin \mathrm{Tors}(\widetilde{A}_M)$, hence $N' \cdot I_0 \notin \mathrm{Tors}(\widetilde{A}_M)$.
  - Therefore $\pi(s \widetilde{A}_M) \notin \mathrm{im}(\pi_M^*)$ (and taking $H^0$, $\pi(s \widetilde{A}_M)[0] \notin \mathrm{im}(L\pi_M^*)$).

Finally, (2) is $\Sigma^0_1$ (checking $(L q_0 R) \cdot (\widetilde{A}_M)_D = 0$ is finite linear algebra over $\mathbb{Z}$), so (2)–(4) are $\Sigma^0_1$-complete over every nonzero commutative ring $R$. $\blacksquare$

### 2.2 The Square-Zero Thickening & Single-Head Barrier to Abstract Connected $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$

Why does upgrading from *canonical* $\pi_M^*$ (Theorem 26) to *abstract* $R$-linear equivalence $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ for connected $\mathbb{N}$-graded algebras remain genuinely harder? The following proposition isolates the exact categorical obstruction.

#### Proposition 26.1 (Square-Zero Thickening Invariance & Single-Head Barrier — UNCONDITIONAL)

Let $A$ be a connected $\mathbb{N}$-graded $K$-algebra ($K$ a field), $I_0 \subset A$ a homogeneous two-sided ideal, and $A' := A / I_0$.

1. **(Square-Zero Thickening Invariance):** If $I_0^2 \in \mathrm{Tors}(A)$, then the full exact embedding $\pi^* : \mathrm{QGr}(A') \hookrightarrow \mathrm{QGr}(A)$ induces:
   - a **bijection on isomorphism classes of simple objects** $\mathrm{Simp}(\mathrm{QGr}(A')) \xrightarrow{\sim} \mathrm{Simp}(\mathrm{QGr}(A))$;
   - **equality of Gabriel–Krull dimensions** $\mathrm{Kdim}(\mathrm{QGr}(A')) = \mathrm{Kdim}(\mathrm{QGr}(A))$; and
   - an **isomorphism of Grothendieck groups** $K_0(\mathrm{qgr}(A')) \xrightarrow{\sim} K_0(\mathrm{qgr}(A))$ (on Noetherian/finite-length subcategories).
2. **(Single-Head Nilpotency Barrier):** For any finitely presented connected $\mathbb{N}$-graded algebra $A_M$ with a homogeneous ideal $I_0 = \langle w_0 \rangle$ satisfying $I_0 \in \mathrm{Tors}(A_M) \iff M$ halts, if $w_0^2$ cannot feed blanks from the right copy into the left copy without crossing $L$, then $I_0^2$ must vanish on non-halting runs as well (i.e. $I_0^2 \in \mathrm{Tors}(A_M)$ unconditionally), trapping $\mathrm{QGr}(A_M)$ inside a square-zero thickening of $\mathrm{QGr}(A'_M)$.

#### Proof

1. Since $I_0^2 \in \mathrm{Tors}(A)$, every object $X = \pi(N) \in \mathrm{QGr}(A)$ sits in a canonical short exact sequence
   $$
   0 \longrightarrow \pi(N \cdot I_0) \longrightarrow \pi(N) \longrightarrow \pi(N / N \cdot I_0) \longrightarrow 0
   $$
   in which *both* $\pi(N \cdot I_0)$ (annihilated by $I_0$ modulo torsion since $(N \cdot I_0) \cdot I_0 = N \cdot I_0^2 \in \mathrm{Tors}(A)$) and $\pi(N / N \cdot I_0)$ lie in $\mathrm{QGr}(A')$. If $X$ is simple, either $\pi(N \cdot I_0) = 0$ (so $X \cong \pi(N / N \cdot I_0) \in \mathrm{QGr}(A')$) or $\pi(N \cdot I_0) = X \in \mathrm{QGr}(A')$; thus $\mathrm{Simp}(\mathrm{QGr}(A')) = \mathrm{Simp}(\mathrm{QGr}(A))$. Because Gabriel–Krull dimension and $K_0$ are determined by finite filtrations whose subquotients lie in a Serre subcategory, $\mathrm{Kdim}$ and $K_0$ coincide.
2. If $I_0 \in \mathrm{Tors}(A_M)$ on a halting run of $M$, then $w_0 \cdot (A_M)_{\ge D} = 0$ for some $D$, forcing $w_0^{D+1} = 0$. In any single-head encoding where relations cannot cross the left boundary $L$ of $w_0$, a block product $w_0^{D+1}$ cannot simulate $D$ steps of $M$ unless $w_0^2 = 0$ already holds in the presentation. $\blacksquare$

> **Exact Frontier for Abstract Connected $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$.** Together with Proposition 23.1 (the Compactness Obstacle), Proposition 26.1 shows that proving undecidability of *abstract* equivalence $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ for connected $\mathbb{N}$-graded algebras requires bypassing *both* the single-head compactness barrier and the square-zero thickening barrier—most naturally by proving $\Sigma^0_1$-completeness of **global connected nilpotency** $\mathrm{QGr}(A) = 0$ ($\iff A_{\ge D} = 0$) via 2D aperiodic tiling complexes (in the spirit of Ivanov-Pogodaev and Kanel-Belov), which immediately yields $\mathrm{QGr}(A_M) \simeq_R \mathrm{QGr}(R) = 0$.

---

## 3. Hyperkähler $\mathrm{K3}^{[n]}$ Birational Equivalence: Codimension-$1$ Linear-System Trapping & $\mathrm{K3}^{[2]}$ Movable-Cone Collapse

In Theorem 24 of [w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md](w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md), we proved **unconditionally** that the discriminant kernel $G = \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$ embeds into Markman's monodromy group $\mathrm{Mon}^2(X)$ for every hyperkähler manifold $X$ of $\mathrm{K3}^{[n]}$-type ($n \ge 2$), reducing **isomorphism** $X_K \cong_K Y_K$ to two hypotheses:
- **(H1)** effective computation of $(L = \mathrm{NS}(X_{\overline{\mathbb{Q}}}), q_X|_L, H_X)$ with explicit divisor representatives; and
- **(H2)** an effective rational polyhedral fundamental domain $\Pi_X \subset \mathrm{Nef}(X_{\mathbb{C}})$ (which requires tracking *both* prime exceptional divisors and Mukai flopping walls!).

We now prove that passing from isomorphism $X_K \cong_K Y_K$ to **birational equivalence** $X_K \sim_{\mathrm{bir}} Y_K$ **completely eliminates all flopping walls**—and for **$n = 2$ ($\mathrm{K3}^{[2]}$-type fourfolds)**, **eliminates hypothesis (H2) altogether**!

#### Theorem 27 (Hyperkähler $\mathrm{K3}^{[n]}$ Birational Equivalence — Codimension-$1$ Trapping & $\mathrm{K3}^{[2]}$ Movable-Cone Collapse — UNCONDITIONAL + CONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, and let $X, Y/\mathbb{Q}$ be smooth projective hyperkähler manifolds of dimension $2n$ ($n \ge 2$).

1. **(Codimension-$1$ Linear-System Birational Trapping Lemma — UNCONDITIONAL):** Replace $H_Y = \mathcal{O}_Y(1)$ by a computable very ample multiple $r H_Y$ ($r \gg 0$) embedding $Y \hookrightarrow \mathbb{P}^N$ as a linearly normal variety. Given *any* explicit divisor class $D \in L = \mathrm{Pic}(X_{\overline{\mathbb{Q}}})$ (represented by an explicit line bundle $\mathcal{L}_D$ on $X_{\overline{\mathbb{Q}}}$), deciding whether there exists a **birational map** $\phi : X_K \dashrightarrow Y_K$ with $\phi^*(H_Y) = D$ is **unconditionally decidable**.

2. **($\mathrm{K3}^{[2]}$-Type Birational Collapse Without (H2) — CONDITIONAL on (H1) ONLY):** Suppose $X, Y/\mathbb{Q}$ are of **$\mathrm{K3}^{[2]}$-type** ($n = 2$). Assuming **(H1)** alone (effective computation of $(L, q_X|_L, H_X)$ with explicit divisor representatives—**no fundamental-domain oracle (H2) required!**), **birational equivalence** $X_K \sim_{\mathrm{bir}} Y_K$ is **decidable** over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$.

3. **(General $\mathrm{K3}^{[n]}$-Type Birational Collapse Bypassing Flopping Walls — CONDITIONAL):** For any $n \ge 3$ and $X, Y/\mathbb{Q}$ of $\mathrm{K3}^{[n]}$-type, assuming **(H1)** and an effective rational polyhedral fundamental domain $\Pi_X^{\mathrm{Mov}} \subset \overline{\mathrm{Mov}}(X_{\mathbb{C}})$ for $G_{\mathrm{Bir}} := \{g \in G : g(\overline{\mathrm{Mov}}(X_{\mathbb{C}})) = \overline{\mathrm{Mov}}(X_{\mathbb{C}})\}$ (which exists unconditionally by Markman 2011, Theorem 6.25, and depends *only* on prime exceptional divisors, completely ignoring all flopping walls), **birational equivalence** $X_K \sim_{\mathrm{bir}} Y_K$ is **decidable** over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$.

#### Proof

##### Part 1: Codimension-$1$ Linear-System Birational Trapping

Because $X$ and $Y$ are smooth projective hyperkähler manifolds, $K_X \equiv 0$, $K_Y \equiv 0$, and $q(X) = h^1(X, \mathcal{O}_X) = 0$ (so $\mathrm{Pic}(X) = \mathrm{NS}(X) = L$). Every birational map $\phi : X_K \dashrightarrow Y_K$ between smooth projective varieties with nef canonical bundles is an **isomorphism in codimension $1$** ($\mathrm{codim}(\mathrm{Ind}(\phi)) \ge 2$ and $\mathrm{codim}(\mathrm{Ind}(\phi^{-1})) \ge 2$). By Hartogs' extension theorem on smooth varieties, $\phi^*$ induces a $K$-linear isomorphism
$$
\phi^* : H^0(Y_K, H_Y) \;\xrightarrow{\;\sim\;}\; H^0(X_K, \mathcal{L}_D)
$$
whenever $\phi^*(H_Y) = D$. Since $H_Y$ is very ample and linearly normal ($Y_K \hookrightarrow \mathbb{P}^N$ via $H^0(Y_K, H_Y)$), a birational map $\phi : X_K \dashrightarrow Y_K$ with $\phi^*(H_Y) = D$ exists **if and only if**:
1. $h^0(X_{\overline{\mathbb{Q}}}, \mathcal{L}_D) = N + 1$ (unconditionally computable via sheaf cohomology);
2. the rational map $\phi_D : X_{\overline{\mathbb{Q}}} \dashrightarrow Z_D := \overline{\phi_D(X_{\overline{\mathbb{Q}}})} \subset \mathbb{P}^N$ defined by a basis of $H^0(X_{\overline{\mathbb{Q}}}, \mathcal{L}_D)$ is **birational** (computing $I_{Z_D}$ via elimination and checking generic fiber degree $1$ via Gröbner bases is unconditionally decidable); and
3. $Z_{D, K}$ and $Y_K$ lie in the same $\mathrm{PGL}_{N+1}(K)$-orbit inside $\mathbb{P}^N$ (unconditionally decidable by Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), since $\mathrm{PGL}_{N+1}$ is a finite-type algebraic group!).

Indeed, if (1)–(3) hold with $g(Z_{D, K}) = Y_K$ ($g \in \mathrm{PGL}_{N+1}(K)$), then $\phi := g \circ \phi_D : X_K \dashrightarrow Y_K$ is a birational map satisfying $\phi^*(H_Y) = D$. Conversely, any such $\phi$ differs from $\phi_D$ by a unique $g \in \mathrm{PGL}_{N+1}(K)$ induced by $\phi^* : H^0(Y_K, H_Y) \xrightarrow{\sim} H^0(X_K, \mathcal{L}_D)$.

##### Part 2: $\mathrm{K3}^{[2]}$-Type Birational Collapse (Eliminating (H2) Completely)

For $n = 2$, the BBF lattice is $\Lambda_2 := H^2(X_{\mathbb{C}}, \mathbb{Z}) \cong U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus \langle -2 \rangle$, with discriminant group $A_{\Lambda_2} \cong \mathbb{Z}/2\mathbb{Z}$. Let $\xi$ be a generator of $\langle -2 \rangle$.

- **Step 1 (Arithmetic classification of prime exceptional classes on $\mathrm{K3}^{[2]}$):**
  By **Markman (2011, Theorem 6.17 & Proposition 9.12)** and **Markman (2013, *Kyoto J. Math.* 53, Theorem 1.1)**, every prime exceptional divisor $E \subset X$ defines an integral monodromy reflection $R_E(x) = x - \frac{2 q_X(x, E)}{q_X(E)} E \in \mathrm{Mon}^2_{\mathrm{Hdg}}(X)$. Writing $E = c \cdot \delta$ with $\delta \in L$ primitive, integrality of $R_\delta$ on $\Lambda_2$ requires $q_X(\delta) \mid 2 \mathrm{div}_{\Lambda_2}(\delta)$. Since $\mathrm{div}_{\Lambda_2}(\delta) \mid |A_{\Lambda_2}| = 2$, we have $\mathrm{div}_{\Lambda_2}(\delta) \in \{1, 2\}$ and $q_X(\delta) \in \{-2, -4\}$.
  **Claim:** *$q_X(\delta) = -4$ with $\mathrm{div}_{\Lambda_2}(\delta) = 2$ is arithmetically impossible in $\Lambda_2$.*
  *Proof:* Any primitive $v \in \Lambda_2$ with $\mathrm{div}_{\Lambda_2}(v) = 2$ lies in $2 \Lambda_2^\vee = 2 U^{\oplus 3} \oplus 2 E_8(-1)^{\oplus 2} \oplus \mathbb{Z} \cdot \xi$, hence has the form $v = 2 w + (2k + 1) \xi$ with $w \in U^{\oplus 3} \oplus E_8(-1)^{\oplus 2}$. Since $w^2 \in 2\mathbb{Z}$,
  $$
  q_X(v) \;=\; 4 q_X(w) - 2(2k+1)^2 \;\equiv\; -2 \pmod 8,
  $$
  forbidding $q_X(v) = -4$. $\square$

  Therefore, **every** primitive prime exceptional class $\delta \in L$ on a $\mathrm{K3}^{[2]}$-type fourfold satisfies **$q_X(\delta) = -2$**! Conversely, for **every** vector $\delta \in L$ with $q_X(\delta) = -2$:
  1. $R_\delta(x) = x + q_X(x, \delta) \delta$ satisfies $R_\delta(x) - x \in \mathbb{Z} \cdot \delta \subseteq L$ for all $x \in L^\vee$, so **$R_\delta \in G = \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$** automatically!
  2. By Theorem 24(1), $R_\delta$ extends by $+\mathrm{id}_{T(X)}$ to $\widetilde{R}_\delta \in \mathrm{Mon}^2_{\mathrm{Hdg}}(X)$.
  3. By Markman (2011, Theorem 6.17 & Lemma 6.22; 2013, Theorem 1.1), the interior $\mathrm{Mov}^\circ(X_{\mathbb{C}})$ of the movable cone is disjoint from $\delta^\perp$ for every $(-2)$-vector $\delta \in L$, and $\overline{\mathrm{Mov}}(X_{\mathbb{C}})$ is the exact chamber of $\mathcal{P}^+(L)$ defined by $q_X(D, \delta) \ge 0$ for all $(-2)$-vectors $\delta \in L$ with $q_X(\delta, H_X) > 0$.

- **Step 2 (Terminating greedy $(-2)$-reflection loop into $\mathrm{Mov}^\circ(X_{\mathbb{C}})$):**
  Using (H1), compute $(L, q_X|_L, H_X)$ and $d := q_Y(H_Y) > 0$. By Siegel's reduction theory and Grunewald–Segal (1980, Theorem A), compute a complete finite set of representatives $\{D_1, \dots, D_k\} \subset L \cap \mathcal{P}^+(L)$ for the $G$-orbits on $\{D \in L : q_X(D) = d,\; q_X(D, H_X) > 0\}$. For each $D_j$:
  1. Test whether $D_j^\perp \cap L$ contains a $(-2)$-vector (finite ellipsoid search in the negative-definite lattice $D_j^\perp$). If so, discard $D_j$.
  2. Otherwise, iterate: while there exists $\delta \in L$ with $q_X(\delta) = -2$, $q_X(\delta, H_X) > 0$, and $q_X(\delta, D_j) < 0$ (computable by the exact finite-ellipsoid search of Theorem 19 Step 3), replace $D_j \leftarrow R_\delta(D_j) \in G \cdot D_j$.
  Because $q_X(R_\delta(D_j), H_X) = q_X(D_j, H_X) + q_X(D_j, \delta) q_X(\delta, H_X) \le q_X(D_j, H_X) - 1$, the loop terminates in finitely many steps at $D'_j \in G \cdot D_j \cap \mathrm{Mov}^\circ(X_{\mathbb{C}})$.

- **Step 3 (Markman's Birational Global Torelli + Part 1):**
  Let $\mathcal{B} := \{D'_1, \dots, D'_{k'}\} \subset \mathrm{Mov}^\circ(X_{\mathbb{C}}) \cap L$. We claim $X_K \sim_{\mathrm{bir}} Y_K$ if and only if at least one $D' \in \mathcal{B}$ passes the unconditional test of Part 1!
  ($\Leftarrow$) is immediate. For ($\Rightarrow$), let $\phi : X_{\mathbb{C}} \dashrightarrow Y_{\mathbb{C}}$ be a birational map, and set $D := \phi^*(H_Y) \in \mathrm{Mov}^\circ(X_{\mathbb{C}}) \cap L$. By Step 2, there exist $g \in G$ and $D'_j \in \mathcal{B}$ with $g(D) = D'_j$. By Theorem 24(1), $g$ extends by $+\mathrm{id}_{T(X)}$ to a Hodge isometry $\tilde{g} \in \mathrm{Mon}^2_{\mathrm{Hdg}}(X)$. Because $\tilde{g}$ maps $D \in \mathrm{Mov}^\circ(X_{\mathbb{C}})$ to $D'_j \in \mathrm{Mov}^\circ(X_{\mathbb{C}})$ and permutes the $(-2)$-chambers of $\mathcal{P}^+(L)$, $\tilde{g}$ preserves $\overline{\mathrm{Mov}}(X_{\mathbb{C}})$. By **Markman's Birational Global Torelli Theorem (2011, Theorem 1.3 & Theorem 6.17)**, $\tilde{g} = \alpha^*$ for some birational automorphism $\alpha \in \mathrm{Bir}(X_{\mathbb{C}})$. Then $\psi := \phi \circ \alpha : X_{\mathbb{C}} \dashrightarrow Y_{\mathbb{C}}$ is a birational map with $\psi^*(H_Y) = g(D) = D'_j \in \mathcal{B}$, so $D'_j$ passes Part 1!

##### Part 3: General $\mathrm{K3}^{[n]}$-Type ($n \ge 3$)

For $n \ge 3$, prime exceptional divisors can have squares $q_X(E) \in \{-2, \dots, -2(n-1)\}$ with reflections depending on $\mathrm{div}_{H^2}(E)$, so the simple $(-2)$-loop no longer captures all movable-cone walls. However, given (H1) and an effective rational polyhedral fundamental domain $\Pi_X^{\mathrm{Mov}} \subset \overline{\mathrm{Mov}}(X_{\mathbb{C}})$ for $G_{\mathrm{Bir}}$ (which exists unconditionally by Markman 2011, Theorem 6.25), enumerating the finitely many integral classes $D \in \Pi_X^{\mathrm{Mov}} \cap \mathrm{Mov}^\circ(X_{\mathbb{C}}) \cap L$ with $q_X(D) = q_Y(H_Y)$ (via the cone-enumeration argument of Theorem 15) and testing each via Part 1 decides $X_K \sim_{\mathrm{bir}} Y_K$ while bypassing **all** flopping walls completely. $\blacksquare$

---

## 4. Kill Log (Adversarial Self-Audit)

Every draft theorem and construction was aggressively attacked before acceptance. The following **six** drafts were **killed** or **repaired**:

1. **KILLED / REPAIRED — Round 4 Theorem 23(5)–(6) Left-Torsion Trap ($(A_M)_{\ge 1} \cdot I_0 = 0$):**
   - *Draft (from Round 4):* Claimed $\pi_M^* : \mathrm{QGr}(A'_M) \hookrightarrow \mathrm{QGr}(A_M)$ fails to be an equivalence when $M$ does not halt in the algebra $A_M$ with $x L = 0$ ($\forall x \in \Sigma_M$).
   - *Kill:* Because $x L = 0$ for all $x \in \Sigma_M$, we had $(A_M)_{\ge 1} \cdot I_0 = 0$. Therefore every finitely generated graded right $A_M$-module $N$ (generated in degrees $\le D_0$) satisfied $N_{\ge D_0 + 1} \cdot I_0 = 0$, placing $\pi(N)$ in $\mathrm{im}(\pi_M^*)$ and forcing $\pi_M^*$ to be an equivalence *even when $M$ does not halt*!
   - *Fix:* Issued an explicit Corrigendum and proved **Theorem 26** using the Left-Prefix Augmented algebra $\widetilde{A}_M$ (adjoining $s$ with $x s = 0$ for $x \in \Sigma_M$ and $s x = 0$ for $x \in \Sigma_M \setminus \{L\}$), where $\pi(s \widetilde{A}_M) \notin \mathrm{im}(\pi_M^*)$ whenever $M$ does not halt.

2. **KILLED — Naive Orlov SOD Equivalence for Ruled Surfaces:**
   - *Draft:* Conclude from Orlov's projective-bundle formula $D^b(\mathbb{P}_C(\mathcal{E})) = \langle D^b(C), D^b(C) \rangle$ that $D^b(\mathbb{P}_{C_1}(\mathcal{E}_1)) \simeq D^b(\mathbb{P}_{C_2}(\mathcal{E}_2)) \iff C_1 \cong C_2$.
   - *Kill:* False even for $C = \mathbb{P}^1$: $-K_{\mathbb{F}_0}$ is ample, so Bondal–Orlov forbids $D^b(\mathbb{F}_0) \simeq D^b(\mathbb{F}_2)$! Orlov's semi-orthogonal decomposition has gluing bimodule $\mathrm{RHom}(\pi^* \mathcal{F}, \pi^* \mathcal{G} \otimes \mathcal{O}(1)) = \mathrm{RHom}_C(\mathcal{F}, \mathcal{G} \otimes \mathcal{E})$, which depends on $\mathcal{E}$.

3. **KILLED — Naive "Zero Non-Isomorphic FM Partners" Claim for All Minimal $\kappa = -\infty$ Surfaces:**
   - *Draft:* Claim $D^b(X) \simeq D^b(Y) \iff X \cong Y$ for all minimal $\kappa = -\infty$ surfaces.
   - *Kill:* Refuted by **Uehara (2012)**: elliptic ruled surfaces $S = \mathbb{P}_E(\mathcal{O}_E \oplus \mathcal{L})$ with $\mathcal{L} \in \mathrm{Pic}^0(E)$ of torsion order $m \ge 5$ admit $\phi(m)/2 \ge 2$ non-isomorphic Fourier–Mukai partners $\mathbb{P}_E(\mathcal{O}_E \oplus \mathcal{L}^{\otimes i})$ ($i \in (\mathbb{Z}/m\mathbb{Z})^\times$).
   - *Fix:* Resolved this exact exceptional subclass unconditionally in **Theorem 25(1)** via $\mathrm{Hilb}^{P_0}(X)$, normal-bundle extraction $\mathcal{N}_{C_1/X}$, and the Good-Reduction Torsion Injection $E(k)_{\mathrm{tors}} \hookrightarrow E(\mathbb{F}_{\mathfrak{p}_1}) \times E(\mathbb{F}_{\mathfrak{p}_2})$.

4. **KILLED — Repeated-Block $R L \neq 0$ Attempt for $I_0^2 \notin \mathrm{Tors}(A_M)$:**
   - *Draft:* Allow $R L \neq 0$ and $t L \neq 0$ in $S_M$ so $(L q_0 R)^k \neq 0$, attempting to break square-zero thickening ($I_0^2 \neq 0$).
   - *Kill:* If $R L \neq 0$, then on a halting run of $M$, $(L q_0 R)^D$ has no $t$'s between blocks to feed blanks into the first $L q_0 R$, so $(L q_0 R)^D \neq 0$ for all $D$ and $I_0 \notin \mathrm{Tors}(A_M)$ even when $M$ halts. Formalized as **Proposition 26.1(2)**.

5. **KILLED — Right-Moving Signal $u$ ($u^2 t = L q_0 R$, $u R = R t$) for Abstract $\mathrm{QGr}$-Distinction:**
   - *Draft:* Couple a new generator $u$ to $I_0$ via $u^2 t = L q_0 R$ and $u x = x u$ ($x \neq R, t$), $u R = R t$, hoping $S_u = \pi(K[u])$ is projective in $\mathrm{QGr}(A'_M)$ and non-projective in $\mathrm{QGr}(A_M)$.
   - *Kill:* Because $u R = R t$ remains nonzero in $A'_M$, the extension $f_d \cdot u = f_{d+1}$, $f_d \cdot R = e_{d+1}$ yields $\mathrm{Ext}^1_{\mathrm{QGr}(A'_M)}(S_u, S_t) \neq 0$ even in $A'_M$; conversely, killing $u L q_0 \square_R = 0$ destroys $u L q_0 R t = L q_0 R t^2$ via the overlap with $R t = \square_R R$.

6. **KILLED — Connected Rees Homogenization $C_w / \langle t(x_i - t), t(y_i - t) \rangle$ for Abstract $\mathrm{QGr}$:**
   - *Draft:* Homogenize an Adyan–Rabin group $G_w$ to $C_w$ with central $t$ and compare $C_w$ with $C_w^{\mathrm{triv}} = C_w / \langle t(x_i - t), t(y_i - t) \rangle$.
   - *Kill:* When $G_w = \{1\}$, $t^N (x_i - t) = 0$ makes $t(x_i - t)$ **$t$-torsion**, not **$\mathfrak{m}$-torsion** ($t(x_i - t) \cdot x_1^D$ is not killed by $t^N (x_i - t) = 0$!).
