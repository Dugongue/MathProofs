# The Kodaira-Dimension Birational Equivalence Law, Noncommutative Projective Schemes, Unconditional K3 Decidability, and Coble's $W(E_r)$ Dichotomy

## Abstract

Building on [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorems 1–9) and [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) (Theorems 10–15), we establish four major results spanning birational geometry, noncommutative projective geometry, K3 surface classification, and the Coble–Cremona frontier beyond all three projective walls:

1. **The Kodaira-Dimension Birational Equivalence Law and General-Type Isomorphism Collapse (Theorems 16–17 — UNCONDITIONAL):**
   - We prove that for **all** smooth projective varieties of **general type** ($\kappa(X) = \dim X$) of **arbitrary dimension $n \ge 1$**—including arbitrary non-minimal blow-ups and non-canonically-polarized models—**both** birational equivalence $X_K \sim_{\mathrm{bir}} Y_K$ **and** unpolarized isomorphism $X_K \cong_K Y_K$ are **unconditionally decidable** (uniformly in $n$) over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$. Crucially, our proof requires neither very ampleness on $X_{\mathrm{can}}$ nor explicit Hacon–McKernan–Xu bounds: birational invariance of $H^0(\omega^{\otimes m})$ at a computably discovered birational pluricanonical degree $m = \mathrm{lcm}(a, b)$ reduces birational equivalence to projective equivalence of $Z_X = \overline{\phi_{|m K_X|}(X)}$, while Matsumura's finiteness of $\mathrm{Bir}(X_{\mathbb{C}})$ forces the transporter scheme to be $0$-dimensional, reducing unpolarized isomorphism to a finite biregularity check.
   - Across lower Kodaira dimensions over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, we prove **unconditional decidability** of birational equivalence for all curves, all $\kappa = -\infty$ surfaces (recovering the base curve $C_X$ of a ruled surface from the unique $1$-dimensional ruling component of $\mathrm{Hilb}^{dt+1}(X)$), all abelian varieties of arbitrary dimension (by Albanese rigidity), and all $\kappa = 0$ surfaces birational to abelian or K3 surfaces (via effective minimal-model contraction of $\mathrm{Supp}(|12 K_X|)$).
2. **The Noncommutative Graded and $\mathrm{QGr}(A)$ Dichotomy (Theorem 18 — UNCONDITIONAL):**
   - We prove an unexpected sharp dichotomy in noncommutative projective geometry. For **all** finitely presented **connected** $\mathbb{N}$-graded associative algebras ($A_0 = K$, generators of arbitrary positive degrees, even non-Noetherian with exponential growth), graded isomorphism $A_K \cong_{\mathrm{gr}} B_K$ is **unconditionally decidable** over every $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$ via finite-dimensional degree-by-degree ideal computation.
   - By contrast, for finitely presented **non-connected** $\mathbb{N}$-graded associative $R$-algebras generated in degrees $0$ and $1$, graded isomorphism $A \cong_{\mathrm{gr}} B$, Artin–Zhang noncommutative projective scheme equivalence $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ (as $R$-linear abelian categories), and derived equivalence $D(\mathrm{QGr}(A)) \simeq_R D(\mathrm{QGr}(B))$ are **unconditionally $\Sigma^0_1$-hard and undecidable** over **every** nonzero commutative Noetherian ring $R$ (including $\mathbb{C}$ and $\overline{\mathbb{F}}_p$). We also prove the exact torsion characterization $\mathrm{QGr}(B) = 0 \iff \exists D \ge 1,\; B_{\ge D} = 0$ for connected $\mathbb{N}$-graded algebras, isolating the exact unbounded-truncation boundary.
3. **Unconditional Decidability for All K3 Surfaces — Discharging Proposition 14 (Theorem 19 — UNCONDITIONAL):**
   - We completely discharge Conditional Proposition 14 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md), proving **unconditional decidability** of **both** unpolarized isomorphism $X_K \cong_K Y_K$ **and** derived equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ for **all** smooth projective K3 surfaces over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$.
   - The key breakthrough is a **discriminant-kernel bypass** that completely eliminates any need for an effective Kuga–Satake correspondence or transcendental period certification: combining Charles (2014) and Poonen–Testa–van Luijk (2015, Theorem 8.38) to compute $L = \mathrm{NS}(X_{\overline{\mathbb{Q}}})$, Nikulin's extension of $G = \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$ by $+\mathrm{id}_{T(X)}$ (automatically preserving $H^{2,0}$!), Global Torelli, an explicit finite-box greedy $(-2)$-reflection algorithm into $\mathrm{Amp}(X)$, Grunewald–Segal orbit enumeration, and the Kawamata–Morrison Cone-Collapse mechanism (Theorem 15).
4. **The Coble–Cremona Structural Dichotomy for $\mathrm{Bl}_P(\mathbb{P}^2)$ ($r \ge 10$) (Theorem 20 — UNCONDITIONAL):**
   - Probing the true frontier beyond all three projective walls, we prove that: (i) the *lattice-level* $W(E_r)$-orbit problem on the closed positive light cone $\Lambda_r \cap (\overline{\mathcal{L}^+} \setminus \{0\})$ and on $(-1)$-classes is **unconditionally decidable** for every $r \ge 3$ via terminating greedy Coxeter/Noether reduction with Lyapunov function $d(v) = v \cdot H$; (ii) over $\overline{\mathbb{F}}_p$, Coble's *nonlinear* Cremona isomorphism problem $\mathrm{Bl}_P(\mathbb{P}^2) \cong_{\overline{\mathbb{F}}_p} \mathrm{Bl}_{P'}(\mathbb{P}^2)$ for unnodal configurations is **unconditionally decidable** (every $W(E_r)$-orbit is finite by Theorem 10); and (iii) over $\overline{\mathbb{Q}}$ and $\mathbb{C}$ for $r \ge 11$, the exact remaining obstruction is the absence of a moduli-level Lyapunov function under the thin, non-arithmetic, pseudo-Anosov birational action of $W(E_r)$ on $\mathcal{M}_{0,r}(\mathbb{P}^2)$.

---

## 1. The Kodaira-Dimension Birational Equivalence Law and General-Type Collapse

Throughout this section, smooth projective varieties $X, Y \subset \mathbb{P}^M$ over $\mathbb{Q}$ are assumed geometrically integral and presented by homogeneous defining ideals over $\mathbb{Q}$. We write $X_K \sim_{\mathrm{bir}} Y_K$ for $K$-birational equivalence (equivalently, $K(X_K) \cong_K K(Y_K)$). Note first that by $\mathrm{ACF}_0$ completeness, for any varieties $X, Y$ over $\mathbb{Q}$, $X_{\overline{\mathbb{Q}}} \sim_{\mathrm{bir}} Y_{\overline{\mathbb{Q}}} \iff X_{\mathbb{C}} \sim_{\mathrm{bir}} Y_{\mathbb{C}}$ (existence of a birational map and its inverse of bounded polynomial degrees $(d, d')$ is a first-order $\mathrm{ACF}_0$ sentence for each $(d, d')$).

### 1.1 Universal General-Type Collapse (Arbitrary Dimension, Non-Minimal Models)

In [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorem 3(2)), unpolarized isomorphism was proved decidable for **canonically polarized** smooth projective varieties ($K_X$ ample). We now eliminate both ampleness of $K_X$ and minimality of $X$, proving that **all** smooth projective varieties of general type—of arbitrary dimension $n \ge 1$ and arbitrary blow-up / non-minimal structure—admit a uniform unconditional decision procedure for **both** birational equivalence and unpolarized isomorphism over all four classical decidable characteristic-$0$ fields.

#### Theorem 16 (Universal General-Type Birational and Isomorphism Collapse — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$. There is a **single uniform algorithm** (uniform in the dimension $n \ge 1$) which, given defining homogeneous ideals over $\mathbb{Q}$ of two smooth projective varieties $X, Y$ of **general type** ($\kappa(X) = \dim X$, $\kappa(Y) = \dim Y$), decides:

1. **Birational equivalence:** whether $X_K \sim_{\mathrm{bir}} Y_K$;
2. **Unpolarized isomorphism:** whether $X_K \cong_K Y_K$.

Moreover, testing the *premise* "$\kappa(X) = \dim X$" for an arbitrary smooth projective $\mathbb{Q}$-variety $X$ is:
- **unconditionally decidable** for $\dim X \le 3$ (explicitly via Bombieri's $5K_X$ bound for $n = 2$ and Chen–Chen's $61K_X$ bound for $n = 3$);
- **decidable for each fixed dimension $n \ge 4$** (non-uniformly in $n$, via Hacon–McKernan / Takayama's uniform pluricanonical birationality constant $r_n$).

#### Proof

If $\dim X \neq \dim Y$ (computed from Hilbert polynomials), output **NO** for both (1) and (2). Assume $\dim X = \dim Y = n \ge 1$.

- **Step 1 (Computing $H^0(X, \omega_X^{\otimes m})$ and a common birational pluricanonical degree $m$):**
  From the homogeneous ideal $I_X \subset \mathbb{Q}[x_0, \dots, x_M]$, compute a graded free resolution of $S_X = \mathbb{Q}[x_0, \dots, x_M]/I_X$ and extract the canonical module $W_X := \mathrm{Ext}^{M-n}_{\mathbb{Q}[x]}(S_X, \mathbb{Q}[x](-M-1))$ representing $\omega_X$. For any $m \ge 1$, the global sections $H^0(X, \omega_X^{\otimes m}) = ((W_X^{\otimes_{S_X} m})^{\mathrm{sat}})_0$ are computable over $\mathbb{Q}$ via graded saturation (or Čech cohomology on the standard affine cover).
  Given a $\mathbb{Q}$-basis $s_0, \dots, s_N$ of $H^0(X, \omega_X^{\otimes m})$ (when $P_m(X) := N + 1 \ge 1$), form the rational map $\phi_{|m K_X|} : X \dashrightarrow \mathbb{P}^N$, compute the ideal of the Zariski closure of its graph $\Gamma_m \subset X \times \mathbb{P}^N$ (by saturating with respect to the base locus), eliminate the $X$-coordinates to obtain the saturated homogeneous prime ideal $I(Z_{X, m}) \subset \mathbb{Q}[y_0, \dots, y_N]$ of the image closure $Z_{X, m} := \overline{\phi_{|m K_X|}(X)}$, and test whether $\phi_{|m K_X|} : X \dashrightarrow Z_{X, m}$ is **birational** (equivalently, $\dim Z_{X, m} = n$ and the generic fiber over $\mathbb{Q}(Z_{X, m})$ has $\mathbb{Q}(Z_{X, m})$-dimension $1$, decidable by elimination Gröbner bases).

  Because $X$ and $Y$ are of general type, there exist positive integers $a, b \ge 1$ such that $\phi_{|a K_X|}$ and $\phi_{|b K_Y|}$ are birational onto their images. Enumerating $a = 1, 2, \dots$ and $b = 1, 2, \dots$ until birationality holds terminates unconditionally. Set $m := \mathrm{lcm}(a, b)$. Since the $b'$-th Veronese embedding ($b' = m/a$) of $\phi_{|a K_X|}$ is a linear projection of $\phi_{|m K_X|}$ (via $\mathrm{Sym}^{b'} H^0(X, \omega_X^{\otimes a}) \to H^0(X, \omega_X^{\otimes m})$), $\phi_{|m K_X|} : X \dashrightarrow Z_X := Z_{X, m}$ is automatically birational, and likewise $\phi_{|m K_Y|} : Y \dashrightarrow Z_Y := Z_{Y, m}$ is birational. Notice that we do **not** require $Z_X \cong X_{\mathrm{can}}$ or very ampleness of $m K_{X_{\mathrm{can}}}$.

  If $P_m(X) \neq P_m(Y)$, then $X_K \not\sim_{\mathrm{bir}} Y_K$ (since plurigenera are birational invariants), so output **NO** for both (1) and (2). Otherwise let $N := P_m(X) - 1 = P_m(Y) - 1$.

- **Step 2 (Exact reduction of birational equivalence to $\mathrm{PGL}_{N+1}$-transporter):**
  Define the affine transporter scheme over $\mathbb{Q}$:
  $$
  \widetilde{T} := \big\{ A \in \mathrm{GL}_{N+1} : A^* I(Z_Y) \subseteq I(Z_X) \text{ and } (A^{-1})^* I(Z_X) \subseteq I(Z_Y) \big\},
  $$
  and its projectivization $T := \widetilde{T} / \mathbb{G}_m \subseteq \mathrm{PGL}_{N+1}$. Since $I(Z_X)$ and $I(Z_Y)$ are generated by finitely many homogeneous polynomials (which remain prime and saturated after base change to any characteristic-$0$ field $K$ because $Z_X, Z_Y$ are geometrically integral), $A^* G_j \in I(Z_{X, K})_{\deg G_j}$ and $(A^{-1})^* F_i \in I(Z_{Y, K})_{\deg F_i}$ are finite computable systems of polynomial equations in the entries of $A$ and $\det(A)^{-1}$.

  **Claim:** *$X_K \sim_{\mathrm{bir}} Y_K \iff T(K) \neq \emptyset$.*
  - ($\Rightarrow$) Let $\psi : X_K \dashrightarrow Y_K$ be a $K$-birational map. Since $X_K$ is smooth and $Y_K$ is proper, $\psi$ is regular outside a closed subset of codimension $\ge 2$, and likewise for $\psi^{-1}$. By algebraic Hartogs's lemma for the invertible sheaf $\omega^{\otimes m}$, pullback of pluricanonical forms induces a $K$-linear isomorphism $\psi^* : H^0(Y_K, \omega_{Y_K}^{\otimes m}) \xrightarrow{\sim} H^0(X_K, \omega_{X_K}^{\otimes m})$. Let $A \in \mathrm{GL}_{N+1}(K)$ be the matrix of $\psi^*$ in the chosen $\mathbb{Q}$-bases. On the nonempty Zariski-open locus $U_0 \subseteq X_K$ where $\psi$ is an isomorphism onto $V_0 \subseteq Y_K$ and $\phi_{|m K_X|}$ is regular, we have $[A] \circ \phi_{|m K_X|} = \phi_{|m K_Y|} \circ \psi$. Taking Zariski closures in $\mathbb{P}^N_K$ yields $[A](Z_{X, K}) = Z_{Y, K}$, so $[A] \in T(K)$.
  - ($\Leftarrow$) Conversely, if $g \in T(K)$, then $g|_{Z_{X, K}} : Z_{X, K} \xrightarrow{\sim} Z_{Y, K}$ is a $K$-isomorphism. Since $\phi_{|m K_X|}$ and $\phi_{|m K_Y|}$ are defined over $\mathbb{Q}$ and birational over $\mathbb{Q}$ (hence over $K$), the composition $\phi_{|m K_Y|}^{-1} \circ (g|_{Z_{X, K}}) \circ \phi_{|m K_X|} : X_K \dashrightarrow Y_K$ is a $K$-birational map.

  Testing $T(K) \neq \emptyset$ for a computable finite-type $\mathbb{Q}$-scheme $T$ is unconditionally decidable for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$ (Nullstellensatz / $\mathrm{ACF}_0$), $K = \mathbb{R}$ (Tarski–Seidenberg), and $K = \mathbb{Q}_p$ (Macintyre / Cohen). This proves (1).

- **Step 3 ($0$-dimensionality of $T$ and reduction of unpolarized isomorphism to finite biregularity):**
  Because $s_0, \dots, s_N$ are linearly independent, $Z_{X, \mathbb{C}} \subset \mathbb{P}^N_{\mathbb{C}}$ is **non-degenerate** (not contained in any hyperplane). If $g \in \mathrm{PGL}_{N+1}(\mathbb{C})$ fixes $Z_{X, \mathbb{C}}$ pointwise, then $Z_{X, \mathbb{C}}$ lies in a single projectivized eigenspace of any lift $A \in \mathrm{GL}_{N+1}(\mathbb{C})$ (as $Z_{X, \mathbb{C}}$ is irreducible), forcing $A = \lambda I$ and $g = \mathrm{id}$. Hence the map $T(\mathbb{C}) \to \mathrm{Bir}(X_{\mathbb{C}}, Y_{\mathbb{C}})$, $g \mapsto \phi_{|m K_Y|}^{-1} \circ g \circ \phi_{|m K_X|}$, is **injective**.

  By **Matsumura's Theorem (1963)**, $\mathrm{Bir}(X_{\mathbb{C}})$ is **finite** for every variety of general type. Thus $T(\mathbb{C})$ is finite, so $T$ is a **$0$-dimensional** computable $\mathbb{Q}$-scheme! Decomposing the finite-dimensional $\mathbb{Q}$-algebra $\mathbb{Q}[T]_{\mathrm{red}} \cong \prod_{r=1}^q L_r$ into computable number fields $L_r = \mathbb{Q}(\alpha_r)$, we obtain the complete finite list of all points $T(\overline{\mathbb{Q}}) = T(\mathbb{C}) = \{g_1, \dots, g_s\}$, and we identify which factors $L_r$ admit embeddings into $K$ (always all for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$; via Sturm's theorem for $K = \mathbb{R}$; via Hensel's lemma / Macintyre for $K = \mathbb{Q}_p$).

  Every isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ induces some $g_j \in T(K)$ and equals the birational map $\psi_j := \phi_{|m K_Y|}^{-1} \circ g_j \circ \phi_{|m K_X|}$. Conversely, $X_K \cong_K Y_K$ holds if and only if there exists $g_j \in T(K)$ such that the Zariski closure of the graph $\Gamma_{\psi_j} \subset X \times Y$ (computable over the number field $\mathbb{Q}(g_j)$) projects **isomorphically** onto both $X$ and $Y$ (equivalently, the indeterminacy loci of $\psi_j$ and $\psi_j^{-1}$ are empty, a finite Gröbner-basis ideal-membership check over $\mathbb{Q}(g_j)$). This proves (2).

- **Step 4 (Membership in general type):**
  For $n = 1$, $\kappa(X) = 1 \iff g(X) \ge 2$. For $n = 2$, Bombieri (1973) shows $|5 K_X|$ is birational onto $X_{\mathrm{can}}$ for every surface of general type, so $\kappa(X) = 2 \iff \dim \overline{\phi_{|5 K_X|}(X)} = 2$. For $n = 3$, Chen–Chen (2010, 2015) show $\phi_{|m K_X|}$ is birational for all $m \ge 61$ (in fact $m \ge 57$), so $\kappa(X) = 3 \iff \dim \overline{\phi_{|61 K_X|}(X)} = 3$. For each fixed $n \ge 4$, Hacon–McKernan (2006) and Takayama (2006) prove the existence of a constant $r_n$ such that $\kappa(X) = n \iff \dim \overline{\phi_{|r_n K_X|}(X)} = n$. $\blacksquare$

> **Warning on Derived Equivalence for Non-Minimal General Type.** Unlike canonically polarized varieties (Theorem 13(2)), Theorem 16 does **not** automatically imply decidability of $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ for non-minimal varieties of general type in dimension $n \ge 3$, because flops of $(-1, -1)$-curves produce derived-equivalent non-isomorphic $3$-folds of general type.

---

### 1.2 Birational Equivalence Collapse Across $\kappa = -\infty$ and $\kappa = 0$

#### Theorem 17 (Birational Equivalence Collapse for Curves, $\kappa = -\infty$ Surfaces, Abelian Varieties, and $\kappa = 0$ Abelian/K3 Surfaces — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$. Birational equivalence $X_K \sim_{\mathrm{bir}} Y_K$ is **unconditionally decidable** for smooth projective $\mathbb{Q}$-varieties in each of the following classes:

1. **All smooth projective curves** ($\dim X = 1$);
2. **All smooth projective surfaces of Kodaira dimension $\kappa = -\infty$** (rational and ruled surfaces);
3. **All abelian varieties of arbitrary dimension $g \ge 1$**;
4. **All smooth projective surfaces of Kodaira dimension $\kappa = 0$** whose minimal models are abelian surfaces or K3 surfaces (and the Kodaira type of the minimal model of any $\kappa = 0$ surface is unconditionally computable).

#### Proof

1. **Curves:** For smooth projective curves, $X_K \sim_{\mathrm{bir}} Y_K \iff X_K \cong_K Y_K$, which is unconditionally decidable by Theorem 3 / Theorem 13(1).

2. **Surfaces with $\kappa = -\infty$:** Compute the irregularities $q(X) = h^1(X, \mathcal{O}_X)$ and $q(Y) = h^1(Y, \mathcal{O}_Y)$ via graded free resolutions. Since $q$ is a birational invariant, if $q(X) \neq q(Y)$ then $X_K \not\sim_{\mathrm{bir}} Y_K$. By the Enriques–Kodaira classification:
   - If $q(X) = q(Y) = 0$, both $X_K$ and $Y_K$ are rational ($X_K \sim_{\mathrm{bir}} \mathbb{P}^2_K \sim_{\mathrm{bir}} Y_K$), so output **YES**.
   - If $q(X) = q(Y) = g \ge 1$, then $X_K \sim_{\mathrm{bir}} C_X \times \mathbb{P}^1_K$ and $Y_K \sim_{\mathrm{bir}} C_Y \times \mathbb{P}^1_K$, where $\pi_X : X_K \to C_X$ and $\pi_Y : Y_K \to C_Y$ are the Albanese rulings onto smooth projective curves $C_X, C_Y$ of genus $g \ge 1$, and $X_K \sim_{\mathrm{bir}} Y_K \iff C_X \cong_K C_Y$.
   To compute $C_X$ unconditionally from $X/\mathbb{Q}$: every rational curve on $X_K$ maps to a point in $C_X$ (as $g(C_X) \ge 1$), so it lies in a fiber of $\pi_X$. Since the intersection form on any reducible fiber is negative semidefinite with kernel spanned by the entire fiber, the **only** smooth rational curves $F \subset X_K$ with $F^2 = 0$ are the smooth fibers of $\pi_X$, each having normal bundle $N_{F/X} \cong \mathcal{O}_{\mathbb{P}^1}$ ($h^0 = 1, h^1 = 0$). Enumerate $d = 1, 2, 3, \dots$ and compute the Hilbert scheme $\mathrm{Hilb}^{dt+1}(X)$ of arithmetic-genus-$0$, degree-$d$ curves on $X$. At the exact degree $d = F \cdot \mathcal{O}_X(1)$ of a general fiber, $\mathrm{Hilb}^{dt+1}(X)$ has a unique $1$-dimensional irreducible component $B_X$ whose general point parameterizes a smooth $\mathbb{P}^1$ with $F^2 = 0$. The normalization $\widetilde{B}_X$ is a computable smooth projective curve isomorphic to $C_X$. Compute $C_Y \cong \widetilde{B}_Y$ similarly, and decide $C_{X, K} \cong_K C_{Y, K}$ via Part 1.

3. **Abelian varieties ($\dim = g \ge 1$):** By **Albanese rigidity**, any rational map $f : A_K \dashrightarrow B_K$ between abelian varieties extends to a regular morphism (resolving indeterminacy by smooth blow-ups introduces only rationally ruled exceptional divisors, which must contract to points in $B_K$ since abelian varieties contain no rational curves). Applying this to $f$ and $f^{-1}$ yields $A_K \sim_{\mathrm{bir}} B_K \iff A_K \cong_K B_K$, which is unconditionally decidable by Theorem 13(4) of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md).

4. **Surfaces with $\kappa = 0$:** For any smooth projective surface $X$ with $\kappa(X) = 0$, the unique minimal model $\pi : X \to X_{\min}$ satisfies $12 K_{X_{\min}} \sim 0$, so $12 K_X \sim 12 E$ where $E \ge 0$ is the relative canonical divisor of $\pi$, whose support is **precisely** the exceptional locus $\mathrm{Exc}(\pi)$. Since $P_{12}(X) = h^0(X, \omega_X^{\otimes 12}) = 1$, there is a **unique** effective divisor $D \in |12 K_X|$, computable over $\mathbb{Q}$. Decomposing $\mathrm{Supp}(D)$ into irreducible components over $\overline{\mathbb{Q}}$ finds all $(-1)$-curves (irreducible smooth rational components $C$ with $C^2 = -1$); each $(-1)$-curve $C$ is effectively contracted by $|m(H + (H \cdot C)C)|$ for $m \gg 0$ (Castelnuovo's contraction theorem). Iterating until $D = 0$ computes $X_{\min}$ unconditionally (and similarly $Y_{\min}$). Compute $(p_g, q) = (h^0(\omega_{X_{\min}}), h^1(\mathcal{O}_{X_{\min}}))$:
   - $(1, 2)$: $X_{\min}$ is an abelian surface; decide $X_{\min, K} \cong_K Y_{\min, K}$ via Theorem 13(4).
   - $(1, 0)$: $X_{\min}$ is a K3 surface; decide $X_{\min, K} \cong_K Y_{\min, K}$ via **Theorem 19** below. $\blacksquare$

> **The Birational Equivalence Frontier.** Theorems 16–17 map the birational decidability landscape across Kodaira dimension: $\kappa = n$ (general type, all $n$) collapses completely, as do curves, $\kappa = -\infty$ surfaces, abelian varieties, and birational-to-K3/abelian surfaces. The genuine open birational frontiers sit at $\kappa = 1$ surfaces (elliptic surfaces) and in dimension $n \ge 3$ at $\kappa = -\infty$ (rationality / Clemens–Griffiths / Artin–Mumford) and $\kappa = 0$ (Calabi–Yau flops).

---

## 2. Noncommutative Projective Schemes $\mathrm{QGr}(A)$: The Connected vs. Non-Connected Dichotomy

In [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorem 3), commutative polarized projective schemes have **decidable** isomorphism over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p$, whereas in [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) (Theorem 12), noncommutative affine derived equivalence $\mathrm{Perf}(A) \simeq_R \mathrm{Perf}(B)$ is **unconditionally characteristic-free undecidable** over every nonzero commutative Noetherian ring $R$.

We now investigate **Artin–Zhang noncommutative projective schemes** $\mathrm{Proj}_{\mathrm{nc}}(A) := \mathrm{QGr}(A) = \mathrm{Gr}(A)/\mathrm{Tors}(A)$ for finitely presented $\mathbb{N}$-graded associative $R$-algebras $A = \bigoplus_{n \ge 0} A_n$, where $\mathrm{Gr}(A)$ is the Grothendieck abelian category of $\mathbb{Z}$-graded right $A$-modules and $\mathrm{Tors}(A) = \{M \in \mathrm{Gr}(A) : \forall m \in M,\, \exists N \ge 1,\, m \cdot A_{\ge N} = 0\}$. (Note that using $\mathrm{Gr}(A)$ rather than finitely generated modules $\mathrm{gr}(A)$ is essential when $A$ is non-Noetherian, as $\mathrm{gr}(A)$ need not be abelian.)

Surprisingly, we uncover a **sharp structural dichotomy** between **connected** $\mathbb{N}$-graded algebras ($A_0 = K$, positive generator degrees) and **non-connected** $\mathbb{N}$-graded algebras ($A_0$ finitely presented over $R$).

#### Theorem 18 (The Noncommutative Graded and $\mathrm{QGr}(A)$ Dichotomy — UNCONDITIONAL)

1. **(Connected Graded Isomorphism Collapse — UNCONDITIONAL):** Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$ (with defining coefficients in $\mathbb{Q}$ for char $0$, or $\mathbb{F}_p$ for char $p$). Then graded $K$-algebra isomorphism
   $$
   A_K \;\cong_{\mathrm{gr}}\; B_K
   $$
   for **all** finitely presented **connected** $\mathbb{N}$-graded associative $K$-algebras ($A_0 = B_0 = K$, finitely many homogeneous generators of arbitrary positive degrees $d_i, e_j \ge 1$, finitely many homogeneous relations)—even non-Noetherian algebras of exponential growth—is **unconditionally decidable**.

2. **(Non-Connected $\mathrm{QGr}(A)$ Characteristic-Free Base-Immune Undecidability — UNCONDITIONAL):** Let $R$ be **any** nonzero commutative Noetherian ring (in particular, **any** field of **any** characteristic, including $\mathbb{C}$ and $\overline{\mathbb{F}}_p$). Then for finitely presented $\mathbb{N}$-graded associative $R$-algebras $A, B$ generated in degrees $0$ and $1$, all three problems:
   - graded $R$-algebra isomorphism $A \cong_{\mathrm{gr}} B$;
   - $R$-linear abelian equivalence of Artin–Zhang noncommutative projective schemes $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ (without even assuming preservation of the structure sheaf $\pi(A)$ or the shift autoequivalence $(1)$);
   - $R$-linear triangulated derived equivalence $D(\mathrm{QGr}(A)) \simeq_R D(\mathrm{QGr}(B))$ and compact derived equivalence $D(\mathrm{QGr}(A))^c \simeq_R D(\mathrm{QGr}(B))^c$;
   are **unconditionally $\Sigma^0_1$-hard and undecidable**.

3. **(Exact Torsion Characterization for Connected $\mathrm{QGr}(A)$ — UNCONDITIONAL):** For any connected $\mathbb{N}$-graded associative $R$-algebra $B = \bigoplus_{n \ge 0} B_n$ ($B_0 = R$),
   $$
   \mathrm{QGr}(B) = 0 \;\Longleftrightarrow\; D(\mathrm{QGr}(B)) = 0 \;\Longleftrightarrow\; \exists\, D \ge 1 \text{ such that } B_{\ge D} = 0.
   $$
   In particular, while $A \cong_{\mathrm{gr}} B$ collapses to a finite-type scheme (Part 1), passing to $\mathrm{QGr}(A) \simeq_K \mathrm{QGr}(B)$ for connected $\mathbb{N}$-graded algebras introduces an **unbounded truncation degree $D$** (plus Zhang twisting systems), re-entering the ind-scheme regime.

#### Proof

1. **Connected Graded Isomorphism Collapse:**
   Write $A = K\langle x_1, \dots, x_m \rangle / I$ with $\deg(x_i) = d_i \ge 1$ and $I = \langle f_1, \dots, f_s \rangle$ (homogeneous $f_r$), and $B = K\langle y_1, \dots, y_n \rangle / J$ with $\deg(y_j) = e_j \ge 1$ and $J = \langle g_1, \dots, g_t \rangle$ (homogeneous $g_q$). Because every generator has **strictly positive** degree, for every fixed degree $d \ge 0$ there are only **finitely many** words of degree $d$ in $x_1, \dots, x_m$ (resp. $y_1, \dots, y_n$). Consequently, the degree-$d$ homogeneous piece $I_d$ of the two-sided ideal $I$ is spanned by the finitely many products $u \cdot f_r \cdot v$ with $\deg(u) + \deg(f_r) + \deg(v) = d$, and is therefore **explicitly computable** by finite-dimensional linear algebra over the prime subfield ($\mathbb{Q}$ or $\mathbb{F}_p$); likewise for $J_d$.

   A pair of mutually inverse graded $K$-algebra isomorphisms $\phi : A \rightleftarrows B : \psi$ is specified by lifts $\tilde{\phi}(x_i) \in K\langle y \rangle_{d_i}$ ($1 \le i \le m$) and $\tilde{\psi}(y_j) \in K\langle x \rangle_{e_j}$ ($1 \le j \le n$) satisfying the finite list of linear-subspace membership conditions:
   $$
   \tilde{\phi}(f_r) \in J_{\deg(f_r)}\; (\forall r), \quad
   \tilde{\psi}(g_q) \in I_{\deg(g_q)}\; (\forall q), \quad
   \tilde{\psi}(\tilde{\phi}(x_i)) - x_i \in I_{d_i}\; (\forall i), \quad
   \tilde{\phi}(\tilde{\psi}(y_j)) - y_j \in J_{e_j}\; (\forall j).
   $$
   Each condition imposes finitely many polynomial equations on the finite tuple of scalar coefficients of $(\tilde{\phi}, \tilde{\psi})$, cutting out a computable affine algebraic scheme $V_{A, B}$ over $\mathbb{Q}$ (resp. $\mathbb{F}_p$) with $A_K \cong_{\mathrm{gr}} B_K \iff V_{A, B}(K) \neq \emptyset$. Non-emptiness of $V_{A, B}(K)$ is unconditionally decidable for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$ (via $\mathrm{ACF}_0$, Tarski–Seidenberg, Macintyre, $\mathrm{ACF}_p$, and finite enumeration for $\mathbb{F}_q$).

2. **Non-Connected $\mathrm{QGr}(A)$ Undecidability:**
   Let $w \mapsto G_w$ be the Adyan–Rabin reduction from a $\Sigma^0_1$-complete word problem $\mathcal{W}$ (so $w \in \mathcal{W} \implies G_w = \{1\}$, and $w \notin \mathcal{W} \implies |G_w| = \infty$). Define the finitely presented $\mathbb{N}$-graded associative $R$-algebras
   $$
   A_w := R[G_w][t], \qquad B := R[t],
   $$
   where $\deg(G_w) = 0$, $\deg(t) = 1$, and $t$ is central. For **any** associative $R$-algebra $C$, $t$ is a central non-zerodivisor of degree $1$ in $C[t]$, so a graded $C[t]$-module $M$ lies in $\mathrm{Tors}(C[t])$ if and only if $M[t^{-1}] = 0$. Hence localization at $t$ induces an exact $R$-linear equivalence of Grothendieck categories
   $$
   \mathrm{QGr}(C[t]) \;\simeq_R\; \mathrm{Gr}\big(C[t, t^{-1}]\big) \;\simeq_R\; \mathrm{Mod}(C)
   $$
   (the second equivalence taking $N \mapsto N_0$, with inverse $V \mapsto V \otimes_C C[t, t^{-1}]$). Applying this to $C = R[G_w]$ and $C = R$:
   - If $w \in \mathcal{W}$, then $G_w = \{1\}$, so $A_w = R[t] = B$, giving $A_w \cong_{\mathrm{gr}} B$, $\mathrm{QGr}(A_w) \simeq_R \mathrm{QGr}(B)$, $D(\mathrm{QGr}(A_w)) \simeq_R D(\mathrm{QGr}(B))$, and $D(\mathrm{QGr}(A_w))^c \simeq_R D(\mathrm{QGr}(B))^c$.
   - Conversely, if any of these four equivalences holds, then passing to derived categories and taking compact objects gives an $R$-linear triangulated equivalence
     $$
     \mathrm{Perf}(R[G_w]) \;\simeq_R\; D(\mathrm{Mod}(R[G_w]))^c \;\simeq_R\; D(\mathrm{QGr}(A_w))^c \;\simeq_R\; D(\mathrm{QGr}(B))^c \;\simeq_R\; \mathrm{Perf}(R).
     $$
     By Theorem 12 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md), since $R$ is nonzero commutative Noetherian, $\mathrm{Perf}(R[G_w]) \simeq_R \mathrm{Perf}(R)$ forces $|G_w| < \infty$, hence $G_w = \{1\}$ and $w \in \mathcal{W}$.

3. **Connected Torsion Characterization:**
   If $B_{\ge D} = 0$, then every $m \in M \in \mathrm{Gr}(B)$ satisfies $m \cdot B_{\ge D} = 0$, so $\mathrm{Gr}(B) = \mathrm{Tors}(B)$ and $\mathrm{QGr}(B) = 0$. Conversely, if $\mathrm{QGr}(B) = 0$ (equivalently $D(\mathrm{QGr}(B)) = 0$), then $\pi(B) = 0$, so $B \in \mathrm{Tors}(B)$. Applying the torsion definition to $1 \in B_0 = R$ yields $D \ge 1$ with $1 \cdot B_{\ge D} = 0$, i.e., $B_{\ge D} = 0$. $\blacksquare$

---

## 3. Discharging Proposition 14: Unconditional Decidability for All K3 Surfaces

In [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) (Proposition 14), decidability of unpolarized isomorphism and derived equivalence for K3 surfaces over $\mathbb{Q}$ was left **conditional** on an effective Kuga–Satake correspondence / effective computation of $\mathrm{End}_{\mathrm{Hdg}}(T(X_{\mathbb{C}}))$.

We now **completely discharge Proposition 14** and prove **unconditional decidability** for **all** smooth projective K3 surfaces over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, bypassing Kuga–Satake and transcendental periods entirely via Nikulin's discriminant-kernel extension!

#### Theorem 19 (Unconditional Decidability of K3 Surface Isomorphism and Derived Equivalence — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$. There is an **unconditional algorithm** which, given defining homogeneous ideals over $\mathbb{Q}$ of two smooth projective K3 surfaces $X, Y$, decides both:

1. **Unpolarized isomorphism:** whether $X_K \cong_K Y_K$;
2. **Derived equivalence:** whether $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ (as $K$-linear triangulated categories).

#### Proof

Since $X, Y$ are defined over $\mathbb{Q}$, both $X_{\overline{\mathbb{Q}}} \cong_{\overline{\mathbb{Q}}} Y_{\overline{\mathbb{Q}}} \iff X_{\mathbb{C}} \cong_{\mathbb{C}} Y_{\mathbb{C}}$ and $D^b(X_{\overline{\mathbb{Q}}}) \simeq_{\overline{\mathbb{Q}}} D^b(Y_{\overline{\mathbb{Q}}}) \iff D^b(X_{\mathbb{C}}) \simeq_{\mathbb{C}} D^b(Y_{\mathbb{C}})$ hold (the former by $\mathrm{ACF}_0$ on Hilbert components; the latter by Orlov's representability theorem and $\mathrm{ACF}_0$ on the Fourier–Mukai kernel / Quot scheme).

##### Part 1: Unpolarized K3 Isomorphism ($X_K \cong_K Y_K$)

- **Step 1 (Unconditional computation of the Néron–Severi lattice $L = \mathrm{NS}(X_{\overline{\mathbb{Q}}})$):**
  By **Charles (2014, *Invent. Math.*, Theorem 1)**, the geometric Picard number $\rho(X_{\overline{\mathbb{Q}}})$ is unconditionally computable from the defining equations of $X/\mathbb{Q}$. By **Poonen–Testa–van Luijk (2015, *Compos. Math.*, Theorem 8.38)**, there is an unconditional algorithm computing explicit divisor representatives for a $\mathbb{Z}$-basis of the full Néron–Severi lattice $L := \mathrm{NS}(X_{\overline{\mathbb{Q}}}) = \mathrm{Pic}(X_{\overline{\mathbb{Q}}})$ together with its exact intersection matrix (an even lattice of signature $(1, \rho - 1)$) and the coordinates of the given ample hyperplane class $H_X = \mathcal{O}_X(1) \in L$. Compute $d := H_Y^2 \in 2\mathbb{Z}_{> 0}$ from the Hilbert polynomial of $Y$.

- **Step 2 (Discriminant-kernel subgroup $G$ and finite computable $G$-orbit representatives):**
  Let $A_L := L^\vee / L$ be the finite discriminant group of $L$, and define the finite-index congruence subgroup
  $$
  G := \ker\!\Big(\mathrm{O}^+(L) \longrightarrow \mathrm{O}(A_L)\Big),
  $$
  where $\mathrm{O}^+(L)$ is the index-$2$ subgroup of $\mathrm{O}(L)$ preserving the positive cone $\mathcal{P}^+(L) := \{x \in L_{\mathbb{R}} : x^2 > 0,\, x \cdot H_X > 0\}$.
  By **Siegel's reduction theory** and **Grunewald–Segal (1980, Theorem A)**, the set of $G$-orbits on $\{D \in L : D^2 = d,\, D \cdot H_X > 0\}$ is **finite**, and a complete finite set of representatives $\{D_1, \dots, D_k\} \subset L \cap \mathcal{P}^+(L)$ is **unconditionally computable** from the intersection matrix of $L$ and the integer $d$. (When $\rho = 1$, there is at most one vector $D \in L$ with $D^2 = d$ and $D \cdot H_X > 0$.)

- **Step 3 (Effective finite-box greedy $(-2)$-reflection into $\mathrm{Amp}(X_{\overline{\mathbb{Q}}})$):**
  Crucially, for **every** $(-2)$-vector $\delta \in L$ ($\delta^2 = -2$), the reflection $s_\delta(x) = x + (x \cdot \delta)\delta \in \mathrm{O}^+(L)$ satisfies $s_\delta(y) - y = (y \cdot \delta)\delta \in L$ for all $y \in L^\vee$. Therefore, the entire $(-2)$-Weyl group $W_{-2}(L)$ lies inside $G$:
  $$
  W_{-2}(L) \;\subseteq\; G = \ker\!\big(\mathrm{O}^+(L) \to \mathrm{O}(A_L)\big).
  $$
  For each $D_j$ ($j = 1, \dots, k$):
  1. Test whether there exists a $(-2)$-vector $\delta \in L$ with $D_j \cdot \delta = 0$. Since $D_j^\perp \subset L$ is **negative definite**, this is a finite ellipsoid enumeration. If such a $\delta$ exists, **discard $D_j$** (on a K3 surface, Riemann–Roch guarantees that either $\delta$ or $-\delta$ is effective, so no vector in $G \cdot D_j$ can be ample).
  2. Otherwise, run the greedy reflection loop: while there exists $\delta \in L$ with $\delta^2 = -2$, $\delta \cdot H_X > 0$, and $D_j \cdot \delta < 0$, replace $D_j \leftarrow s_\delta(D_j)$.
     - *Effectivity of finding $\delta$:* If $D_j \propto H_X$, no such $\delta$ exists and $D_j \in \mathrm{Amp}(X)$. Otherwise $P := \mathrm{span}_{\mathbb{R}}(H_X, D_j)$ has signature $(1, 1)$ and $P^\perp$ is negative definite. Choose an orthonormal basis $\{e_1, e_2\}$ of $P$ ($e_1^2 = 1, e_2^2 = -1$) with $e_1 = H_X / \sqrt{H_X^2}$ and $D_j = \alpha e_1 + \beta e_2$ ($\alpha > \beta > 0$). Writing $\delta = \delta_P + \delta_\perp$ with $\delta_P = x e_1 + y e_2$, the inequalities $\delta \cdot H_X > 0$ and $\delta \cdot D_j < 0$ force $x > 0$ and $y > \frac{\alpha}{\beta} x > x$, while $\delta_\perp^2 \le 0$ forces
       $$
       -2 \le \delta_P^2 = x^2 - y^2 < -\frac{\alpha^2 - \beta^2}{\beta^2}\, x^2 \implies 0 < x < \sqrt{\frac{2\beta^2}{\alpha^2 - \beta^2}}, \quad y \le \sqrt{x^2 + 2}, \quad 0 \le -\delta_\perp^2 \le 2.
       $$
       Thus every such $\delta \in L$ lies in an **explicit finite computable ellipsoid**, so testing existence and finding $\delta$ is completely effective!
     - *Guaranteed termination:* Each reflection $s_\delta \in W_{-2}(L) \subseteq \mathrm{O}^+(L)$ preserves $\mathcal{P}^+(L)$ and strictly decreases the positive integer $D_j \cdot H_X$:
       $$
       s_\delta(D_j) \cdot H_X = D_j \cdot H_X + (D_j \cdot \delta)(\delta \cdot H_X) < D_j \cdot H_X.
       $$
       Hence the loop terminates in at most $D_j \cdot H_X$ steps at a vector $D'_j \in W_{-2}(L) \cdot D_j$ satisfying $D'_j \cdot \delta > 0$ for every $(-2)$-vector $\delta \in L$ with $\delta \cdot H_X > 0$—i.e., $D'_j \in \mathrm{Amp}(X_{\overline{\mathbb{Q}}})$.

- **Step 4 (Discriminant-kernel Global Torelli + Hilbert-scheme collapse):**
  Let $\mathcal{B} := \{D'_1, \dots, D'_{k'}\} \subset \mathrm{Amp}(X_{\overline{\mathbb{Q}}}) \cap L$ be the resulting finite computable set. For each $D' \in \mathcal{B}$, its graph Hilbert polynomial with respect to $p_1^* H_X \otimes p_2^* H_Y$ is $P_{D'}(t) = 2 + \frac{1}{2} t^2 (H_X + D')^2$ (by Riemann–Roch on a K3 surface). We claim:
  $$
  X_K \cong_K Y_K \;\Longleftrightarrow\; \bigcup_{D' \in \mathcal{B}} \underline{\mathrm{Isom}}_K^{P_{D'}}(X_K, Y_K)(K) \neq \emptyset.
  $$
  - ($\Leftarrow$) Immediate.
  - ($\Rightarrow$) Let $\phi : X_{\mathbb{C}} \xrightarrow{\sim} Y_{\mathbb{C}}$ be an isomorphism, and set $D := \phi^*(H_Y) \in \mathrm{Amp}(X_{\mathbb{C}}) \cap L$. Then $D^2 = d$, $D \cdot H_X > 0$, and $D$ is orthogonal to no $(-2)$-vector. By Steps 2–3 (using $W_{-2}(L) \subseteq G$), there exists $D'_j \in \mathcal{B}$ and $g \in G$ such that $g(D) = D'_j$. Because $g$ maps the ample class $D$ to the ample class $D'_j$ and permutes the $W_{-2}(L)$-chambers, $g$ preserves $\mathrm{Amp}(X_{\mathbb{C}})$. Because $g \in G = \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$ acts trivially on $A_L$, **Nikulin (1979, Proposition 1.5.1)** guarantees that $g$ extends by $+\mathrm{id}_{T(X)}$ to an isometry $\tilde{g} \in \mathrm{O}(H^2(X_{\mathbb{C}}, \mathbb{Z}))$. Because $\tilde{g}$ acts as $+\mathrm{id}$ on $T(X_{\mathbb{C}}) \supset H^{2,0}(X_{\mathbb{C}})$, $\tilde{g}$ is **automatically a Hodge isometry** preserving $\mathrm{Amp}(X_{\mathbb{C}})$—without ever computing $T(X_{\mathbb{C}})$ or its periods! By the **Global Torelli Theorem for K3 surfaces** (Piatetski-Shapiro–Shafarevich 1971), $\tilde{g} = \alpha^*$ for an automorphism $\alpha \in \mathrm{Aut}(X_{\mathbb{C}})$. Then $\psi := \phi \circ \alpha$ satisfies $\psi^*(H_Y) = g(D) = D'_j$, so $\psi \in \underline{\mathrm{Isom}}_{\mathbb{C}}^{P_{D'_j}}(X_{\mathbb{C}}, Y_{\mathbb{C}})(\mathbb{C})$.

  Each $\underline{\mathrm{Isom}}^{P_{D'}}(X, Y)$ is a computable finite-type $\mathbb{Q}$-scheme, so Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) decides non-emptiness unconditionally.

##### Part 2: K3 Derived Equivalence ($D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$)

Compute $L = \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ as in Step 1 and form the algebraic Mukai lattice $\widetilde{L} := U \oplus L = \mathbb{Z} \oplus L \oplus \mathbb{Z}$ with Mukai pairing $(r_1, c_1, s_1) \cdot (r_2, c_2, s_2) = c_1 \cdot c_2 - r_1 s_2 - r_2 s_1$ (signature $(2, \rho)$ and discriminant group $A_{\widetilde{L}} = A_L$). Let
$$
\widetilde{G} := \ker\!\Big(\mathrm{O}^+(\widetilde{L}) \longrightarrow \mathrm{O}(A_L)\Big).
$$
By **Borel–Harish-Chandra (1962)** and **Grunewald–Segal (1980)** (effective enumeration of $\widetilde{G}$-orbits of rational $0$-dimensional cusps / primitive isotropic vectors), compute a complete finite set of representatives $\{v_1, \dots, v_m\} \subset \widetilde{L}$ for all $\widetilde{G}$-orbits of primitive isotropic vectors $v \in \widetilde{L}$ ($v^2 = 0$) satisfying the fineness condition $v \cdot \widetilde{L} = \mathbb{Z}$. (Note that every such $\widetilde{G}$-orbit contains a representative with rank $r(v_j) \ge 1$: if $r = 0, s \neq 0$, apply the spherical reflection $s_{(1,0,1)} \in \widetilde{G}$ sending $(r, c_1, s) \mapsto (-s, c_1, -r)$; if $r = s = 0$, first apply $\exp(L_0) \in \widetilde{G}$ for $L_0 \in L$ with $c_1 \cdot L_0 \neq 0$ and then $s_{(1,0,1)}$; flip sign if $r < 0$.)

For each $v_j = (r_j, c_{1,j}, s_j)$ ($r_j \ge 1$):
1. Choose a computable $v_j$-generic ample class $H_j \in \mathrm{Amp}(X_{\overline{\mathbb{Q}}}) \cap L$ (avoiding the finitely many rational $v_j$-walls in $\mathrm{Amp}(X)$).
2. By **Mukai (1987)** and **Yoshioka (2001, Theorem 0.1)**, the moduli space $M_{H_j}(v_j)$ of $H_j$-stable sheaves on $X$ with Mukai vector $v_j$ is a nonempty fine smooth projective K3 surface with $H^2(M_{H_j}(v_j), \mathbb{Z}) \cong v_j^\perp / \mathbb{Z} v_j$ as Hodge structures, and $D^b(M_{H_j}(v_j)) \simeq D^b(X)$. Using effective boundedness for $H_j$-stable sheaves on surfaces (Maruyama 1981 / Le Potier) and effective GIT invariant theory for $\mathrm{SL}_N$ in characteristic $0$ (Derksen's degree bound), compute explicit projective defining equations of $M_{H_j}(v_j)$ over $\overline{\mathbb{Q}}$ (or a finite number field $k_j$, noting Part 1 works verbatim over any number field $k_j$).
3. Test whether $M_{H_j}(v_j)_K \cong_K Y_K$ using Part 1!

**Correctness:**
- ($\Leftarrow$) If $Y_K \cong_K M_{H_j}(v_j)_K$ for some $j$, then $D^b(Y_K) \simeq_K D^b(M_{H_j}(v_j)_K) \simeq_K D^b(X_K)$.
- ($\Rightarrow$) Suppose $\Phi : D^b(Y_{\mathbb{C}}) \xrightarrow{\sim} D^b(X_{\mathbb{C}})$ is a Fourier–Mukai equivalence. By **Mukai (1987)** and **Orlov (1997)**, $v := \Phi_*([\mathcal{O}_y]) = \Phi_*(0, 0, 1) \in \widetilde{L}$ is primitive isotropic and satisfies $v \cdot (-\Phi_*([\mathcal{O}_Y])) = 1$, so $v \cdot \widetilde{L} = \mathbb{Z}$, and $H^2(Y_{\mathbb{C}}, \mathbb{Z}) \cong v^\perp / \mathbb{Z} v$ as Hodge structures. Choose $\tilde{g} \in \widetilde{G}$ with $\tilde{g}(v) = v_j$. By Nikulin's extension, $\tilde{g}$ extends by $+\mathrm{id}_{T(X)}$ to a Hodge isometry of $\widetilde{H}(X_{\mathbb{C}}, \mathbb{Z})$, inducing a Hodge isometry $H^2(Y_{\mathbb{C}}, \mathbb{Z}) \cong v^\perp / \mathbb{Z} v \xrightarrow{\sim} v_j^\perp / \mathbb{Z} v_j \cong H^2(M_{H_j}(v_j)_{\mathbb{C}}, \mathbb{Z})$. By **Global Torelli**, $Y_{\mathbb{C}} \cong M_{H_j}(v_j)_{\mathbb{C}}$, so Part 1 outputs **YES** on index $j$. $\blacksquare$

> **Remark (Updated Projective Derived-Equivalence Dichotomy).** Combining Theorems 13 and 19, $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ is now **unconditionally decidable** over $\overline{\mathbb{Q}}, \mathbb{C}$ for **every** smooth projective curve, canonically polarized variety, Fano variety, abelian variety, and **K3 surface**.

---

## 4. Probing Beyond All Three Walls: Coble's $W(E_r)$ Orbit Dichotomy

With K3 surfaces now unconditionally resolved (Theorem 19), the Three-Wall Classification of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) isolates **blow-ups $\mathrm{Bl}_P(\mathbb{P}^2)$ at $r \ge 11$ points** and **Lesieutre / Dinh–Oguiso varieties** as the sharpest remaining frontier for Open Problem 6. We now establish an exact structural theorem separating the **decidable linear and characteristic-$p$ shadows** of Coble's $W(E_r)$-action from its **nonlinear characteristic-$0$ moduli obstruction**.

Let $\Lambda_r := \mathbb{Z}^{1, r} = \mathbb{Z} H \oplus \bigoplus_{i=1}^r \mathbb{Z} E_i$ ($H^2 = 1$, $E_i^2 = -1$, orthogonal basis) with canonical class $K_r := -3H + \sum_{i=1}^r E_i$. For $r \ge 3$, let $W(E_r) \le \mathrm{O}^+(\Lambda_r, K_r)$ be the Coxeter group generated by the reflections $s_0, s_1, \dots, s_{r-1}$ in the simple roots $\alpha_0 = H - E_1 - E_2 - E_3$ and $\alpha_i = E_i - E_{i+1}$ ($1 \le i \le r-1$). Let $\mathcal{L}^+ := \{x \in \Lambda_r \otimes \mathbb{R} : x^2 > 0,\, x \cdot H > 0\}$ be the positive light cone and $\mathcal{D}_r := \{x \in \Lambda_r \otimes \mathbb{R} : x \cdot \alpha_i \ge 0 \text{ for all } 0 \le i \le r-1\}$ the fundamental chamber.

#### Theorem 20 (The Coble–Cremona Structural Dichotomy — UNCONDITIONAL)

1. **(Lattice-level $W(E_r)$-orbit decidability — UNCONDITIONAL):** For **every** $r \ge 3$ (including the thin, non-arithmetic hyperbolic range $r \ge 11$):
   - Every integral vector $v \in \Lambda_r \cap (\overline{\mathcal{L}^+} \setminus \{0\})$ lies in the Tits cone $\mathcal{C}_r := \bigcup_{g \in W(E_r)} g(\mathcal{D}_r)$, and the greedy Coxeter reduction algorithm (repeatedly applying $s_i$ whenever $v \cdot \alpha_i < 0$) **always terminates** in finitely many steps at the **unique** representative $v_{\min} \in W(E_r) \cdot v \cap \mathcal{D}_r$.
   - Consequently, the linear $W(E_r)$-orbit problem on $\Lambda_r \cap (\overline{\mathcal{L}^+} \setminus \{0\})$ (which contains all ample, nef, and big divisor classes on $\mathrm{Bl}_P(\mathbb{P}^2)$) and membership in the $(-1)$-curve orbit $W(E_r) \cdot E_r$ are **unconditionally decidable**.

2. **(Characteristic-$p$ collapse of Coble's nonlinear Cremona problem — UNCONDITIONAL):** For every $r \ge 3$ and every prime $p$, let $P, P' \in (\mathbb{P}^2(\overline{\mathbb{F}}_p))^r$ be **unnodal** point configurations (so $\mathrm{Bl}_P(\mathbb{P}^2)$ and $\mathrm{Bl}_{P'}(\mathbb{P}^2)$ contain no $(-2)$-curves or curves of self-intersection $\le -2$). Then:
   - Every Coble–Cremona $W(E_r)$-orbit on the unnodal locus $\mathcal{M}_{0, r}^{\mathrm{unn}}(\mathbb{P}^2)(\overline{\mathbb{F}}_p)$ is **finite**;
   - Unpolarized isomorphism $\mathrm{Bl}_P(\mathbb{P}^2) \cong_{\overline{\mathbb{F}}_p} \mathrm{Bl}_{P'}(\mathbb{P}^2)$ is **unconditionally decidable**!

3. **(Exact nonlinear moduli-level obstruction over $\overline{\mathbb{Q}}, \mathbb{C}$):** For unnodal $P, P' \in (\mathbb{P}^2(K))^r$ ($K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, $r \ge 11$),
   $$
   \mathrm{Bl}_P(\mathbb{P}^2) \;\cong_K\; \mathrm{Bl}_{P'}(\mathbb{P}^2) \;\Longleftrightarrow\; [P'] \in W(E_r) \cdot [P] \quad \text{in } \mathcal{M}_{0, r}(\mathbb{P}^2)(K),
   $$
   where $W(E_r) \le \mathrm{O}^+(\Lambda_r, K_r)$ is a thin (infinite-index, non-arithmetic) hyperbolic Coxeter group containing free subgroups of pseudo-Anosov Cremona transformations of dynamical degree $> 1$, and the linear Lyapunov function $d(v) = v \cdot H$ has no algebraic-height analogue on $\mathcal{M}_{0, r}(\mathbb{P}^2)$.

#### Proof

1. **Lattice-level decidability:**
   Write $v = d H - \sum_{i=1}^r m_i E_i \in \Lambda_r \cap (\overline{\mathcal{L}^+} \setminus \{0\})$, so $d = v \cdot H \in \mathbb{Z}_{> 0}$ and $d^2 \ge \sum m_i^2$. Every simple reflection $s_i$ preserves $\overline{\mathcal{L}^+} \setminus \{0\}$ (indeed, $s_i(H) = H$ for $i \ge 1$ and $s_0(H) = 2H - E_1 - E_2 - E_3 \in \mathcal{L}^+$), so $d(g(v)) = g(v) \cdot H \in \mathbb{Z}_{> 0}$ for all $g \in W(E_r)$.
   - Applying $s_i$ ($i \ge 1$) whenever $v \cdot \alpha_i = m_{i+1} - m_i < 0$ swaps $m_i, m_{i+1}$ toward non-increasing order $m_1 \ge m_2 \ge \dots \ge m_r$, keeping $d$ fixed and terminating in at most $\binom{r}{2}$ steps.
   - Applying $s_0$ whenever $v \cdot \alpha_0 = d - m_1 - m_2 - m_3 < 0$ replaces $d$ by $d' = 2d - m_1 - m_2 - m_3 < d$, strictly decreasing the **positive integer** Lyapunov function $d(v) = v \cdot H \in \mathbb{Z}_{> 0}$!
   Hence the greedy reduction algorithm terminates in finitely many steps at a vector $v_{\min} \in W(E_r) \cdot v \cap \mathcal{D}_r$. By **Tits's Theorem** for Coxeter groups (Bourbaki, *Lie Groups and Lie Algebras*, Ch. V, §4, Thm. 2), $\mathcal{D}_r$ is a strict fundamental domain for $W(E_r)$ on the Tits cone $\mathcal{C}_r$, meaning $W(E_r) \cdot v \cap \mathcal{D}_r = \{v_{\min}\}$ is a singleton. Thus $w \in W(E_r) \cdot v \iff v_{\min} = w_{\min}$.
   For $(-1)$-classes ($e^2 = -1$, $e \cdot K_r = -1$, $e \cdot H \ge 0$), every $e \in W(E_r) \cdot E_r$ with $d \ge 1$ satisfies Noether's inequality $m_1 + m_2 + m_3 > d$ (after sorting $m_1 \ge \dots \ge m_r$), and $s_0$ decreases $d$ while keeping $d \ge 0$ (hitting $d = 0$ only at $s_0(H - E_1 - E_2) = E_3$, which sorts to $E_r$); thus $e \in W(E_r) \cdot E_r$ iff the greedy reduction terminates at $E_r$.

2. **Characteristic-$p$ collapse:**
   Let $P, P' \in (\mathbb{P}^2(\overline{\mathbb{F}}_p))^r$ be unnodal. By **Nagata's Theorem (1960)** (whose proof uses only Riemann–Roch and Noether's inequality on $\mathrm{Pic} = \Lambda_r$, valid in every characteristic), the effective $(-1)$-curves on $\mathrm{Bl}_P(\mathbb{P}^2)$ are precisely the classes in $W(E_r) \cdot E_r$, and $\mathrm{Bl}_P(\mathbb{P}^2) \cong_{\overline{\mathbb{F}}_p} \mathrm{Bl}_{P'}(\mathbb{P}^2) \iff [P'] \in W(E_r) \cdot [P]$ under the birational Coble–Cremona action of $W(E_r)$ on $\mathcal{M}_{0, r}(\mathbb{P}^2) := (\mathbb{P}^2)^r_{\mathrm{gen}} / \mathrm{PGL}_3$.
   Because the generators $s_0$ (standard Cremona involution $\mathrm{Cr}_{123}$) and $s_1, \dots, s_{r-1}$ (coordinate transpositions) are birational maps defined over $\mathbb{F}_p$, and $[P], [P']$ lie in $\mathcal{M}_{0, r}(\mathbb{P}^2)(\mathbb{F}_{p^d})$ for a single computable finite field $\mathbb{F}_{p^d}$, the entire $W(E_r)$-orbit of $[P]$ (being regular at every step by unnodality) is contained in the **finite** set $\mathcal{M}_{0, r}(\mathbb{P}^2)(\mathbb{F}_{p^d})$ (an instance of Generalized Frobenius-Orbit Collapse, Theorem 10). Breadth-first search over the finite Schreier graph of $W(E_r)$ on $\mathcal{M}_{0, r}(\mathbb{P}^2)(\mathbb{F}_{p^d})$ terminates unconditionally and decides $[P'] \in W(E_r) \cdot [P]$.

3. **Nonlinear characteristic-$0$ obstruction:**
   The equivalence $\mathrm{Bl}_P(\mathbb{P}^2) \cong_K \mathrm{Bl}_{P'}(\mathbb{P}^2) \iff [P'] \in W(E_r) \cdot [P]$ for unnodal $P, P'$ is Nagata (1960) / Dolgachev–Ortland (1988). For $r \ge 11$, the fundamental Coxeter polytope of $W(E_r)$ in $\mathbb{H}^{r-1}$ has infinite volume, so $W(E_r)$ has infinite index in $\mathrm{O}^+(\Lambda_r, K_r)$ (non-arithmetic), and contains free groups of pseudo-Anosov Cremona elements with dynamical degree $> 1$ (McMullen 2007; Cantat–Dolgachev 2012), obstructing any degree- or height-monotonic reduction on $\mathcal{M}_{0, r}(\mathbb{P}^2)(\overline{\mathbb{Q}})$. $\blacksquare$

---

## 5. Kill Log (Audited and Rejected Approaches)

1. **Requiring very ampleness of $m K_{X_{\mathrm{can}}}$ on $X_{\mathrm{can}}$ (and explicit HMX bounds $r_n$) for higher-dimensional general-type birational equivalence.**
   *Reason killed:* For $n \ge 4$, explicit HMX constants $r_n$ are not known, and birationality of $\phi_{|m K_X|}$ does not imply $Z_X = \overline{\phi_{|m K_X|}(X)} \cong X_{\mathrm{can}}$.
   *Fix achieved:* Neither is needed! Birational invariance of $H^0(X, \omega_X^{\otimes m})$ holds for **every** $m \ge 1$ on smooth projective varieties, so simply searching computably for $a, b \ge 1$ where $\phi_{|a K_X|}, \phi_{|b K_Y|}$ are birational and setting $m = \mathrm{lcm}(a, b)$ gives a **uniform-in-$n$**, completely unconditional algorithm for both birational equivalence and unpolarized isomorphism (Theorem 16).

2. **Attempting to extend Theorem 16 to derived equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ for arbitrary non-minimal general-type varieties.**
   *Reason killed:* Bondal–Orlov reconstruction requires $K_X$ (or $-K_X$) to be **ample**. In dimension $n \ge 3$, flopping a $(-1, -1)$-curve produces derived-equivalent non-isomorphic varieties of general type.

3. **Proving connected $\mathrm{QGr}(A_w) \simeq_R \mathrm{QGr}(R[t])$ undecidability by homogenizing $R[G_w]$ with a central degree-$1$ variable $t$.**
   *Reason killed:* When $w \in \mathcal{W}$ ($G_w = \{1\}$), the relation $x_i = 1$ in $G_w$ only yields $t^N(x_i - t) = 0$ in the homogenized algebra $A_w$. The $t$-torsion element $\epsilon_i := x_i - t$ need **not** lie in $\mathrm{Tors}(A_w)$ (counterexample: $A = R\langle t, \epsilon \rangle / (t\epsilon - \epsilon t, t\epsilon)$ has $A[t^{-1}] = R[t, t^{-1}]$, yet $\epsilon^M \neq 0$ for all $M$, so $\mathrm{QGr}(A) \simeq \mathrm{Mod}(R) \times \mathrm{Mod}(R) \not\simeq \mathrm{Mod}(R)$).
   *Fix achieved:* Established the exact connected vs. non-connected dichotomy (Theorem 18): connected graded isomorphism is unconditionally decidable (Part 1), non-connected $\mathrm{QGr}(A)$ is unconditionally characteristic-free undecidable (Part 2), and connected $\mathrm{QGr}(B) = 0$ is characterized exactly by nilpotency $B_{\ge D} = 0$ (Part 3).

4. **Trying to force $t$-torsion into $\mathrm{Tors}(A_w)$ by imposing $(A_w / t A_w)_{\ge D} = 0$.**
   *Reason killed:* For any finitely generated connected $\mathbb{N}$-graded $R$-algebra $A$ with central degree-$1$ element $t$, $(A / tA)_{\ge D} = 0$ implies $A_D \subseteq t A_{D-1}$, hence $(A[t^{-1}])_0 = t^{-(D-1)} A_{D-1}$ is a **finitely generated $R$-module**, making it impossible to realize $R[G_w]$ with $|G_w| = \infty$.

5. **Treating K3 surface isomorphism and derived equivalence over $\overline{\mathbb{Q}}$ as conditional on an effective Kuga–Satake correspondence and transcendental period certification (Proposition 14 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md)).**
   *Reason killed/obsoleted:* Computing $T(X_{\mathbb{C}})$ and $\mathrm{End}_{\mathrm{Hdg}}(T(X_{\mathbb{C}}))$ is completely unnecessary! The congruence subgroup $G = \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$ (and $\widetilde{G}$ on $U \oplus L$) extends by $+\mathrm{id}_{T(X)}$ automatically (Nikulin), discharging Proposition 14 unconditionally via Charles (2014) + Poonen–Testa–van Luijk (2015) + Global Torelli + our finite-box greedy $(-2)$-reflection algorithm (Theorem 19).
