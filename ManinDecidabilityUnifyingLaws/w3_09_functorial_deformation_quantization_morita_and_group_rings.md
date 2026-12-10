# The Functorial Calculus of $\mathrm{Spec}_\exists$, Part II: Deformation Quantization, Morita & Hochschild Transfer, and Group-Ring vs. $C^*$-Algebra Comparison

> **Status & Tagging Convention.** Every theorem, proposition, and corollary below is explicitly tagged **`[UNCONDITIONAL]`** (proved completely herein using only explicitly cited classical theorems and unconditional companion results from this dossier) or **`[CONDITIONAL]`** (isolated strictly to explicitly marked remarks). Section 4 preserves an adversarial **Self-Audit & Kill Log** documenting five sharp counterexamples where naive functoriality fails.

---

## Abstract

In [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md), we axiomatized the **Existential Spectrum** $\mathrm{Spec}_\exists$ with Four Universal Spectral Profiles ($\mathbf{0}, \mathbf{I}, \mathbf{II}_0, \mathbf{II}_\forall$) and proved Laws 1–6 governing filtered colimits, Gabriel–Serre localizations, base change, central extensions, categorification, de-compactification, and tensor products. In this companion monograph we extend the functorial calculus by **three further unconditional transformation laws (Laws 7–9)**:

1. **Law 7 (The Deformation-Quantization & $q$-Deformation Law — Theorems 7A, 7B, 7C `[UNCONDITIONAL]`):**
   - **Azumaya / Finite-Projective Center-Pinning Equivalence (Theorem 7A):** For every unital algebra $A$ that is finitely generated projective over its center $Z(A)$ (covering characteristic-$p$ Weyl algebras $A_n(K)$, root-of-unity quantum tori $T_{\zeta_m}(K)$, and rational rotation $C^*$-algebras $A_{p/q}$), $\deg_\exists(A; \mathbf{g}) = \deg_\exists(Z(A); \mathbf{z})$ (exact $\equiv_p$-equivalence).
   - **Formal Star-Product Classical-Limit, Poisson-Bracket Interpretability & Single-Constant $\hbar$-Jump (Theorem 7B):** For *every* associative formal deformation quantization $(R[[\hbar]], \star)$ of a commutative Poisson $\mathbb{Q}$-algebra $(R, \{\cdot, \cdot\})$ (including Kontsevich's universal star-product): (i) $\deg_\exists(R; \mathbf{c}) \le_p \deg_\exists(R[[\hbar]]_\star; \mathbf{c}, \hbar)$ unconditionally via modulo-$\hbar$ relaxation (contrasting with the exact-lifting Poisson obstruction); (ii) the **entire first-order existential theory of the Poisson algebra** $(R; +, \cdot, \{\cdot, \cdot\}, \mathbf{c})$ is polynomial-time $\exists^+$-interpretable in $(R[[\hbar]]_\star; \mathbf{c}, \hbar)$ via $[F, G]_\star = \hbar H + \hbar^2 W$; and (iii) on the standard symplectic space $\mathbb{A}^{2n}$ ($n \ge 1$) over any char-$0$ ring $R$, **constant-free** $\mathrm{Eq}(K[\mathbf{x}, \mathbf{y}][[\hbar]]_\star) \equiv_p \mathrm{H10}(K)$ **stays decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$ (augmentation preservation!), whereas naming **only the single formal parameter $\hbar$** (zero coordinate constants!) triggers an unconditional jump $\mathsf{Dec} \longrightarrow \Sigma^0_1$-hard for **every** formal star-product quantizing the canonical symplectic bracket—proved unconditionally with **no** reliance on the Jacobian Conjecture.
   - **Three-Way Deformation Divergence (Theorem 7C):** Synthesizes the sharp structural divergence across algebraic Weyl/$q$-deformations (instant constant-free jump), formal $\hbar$-deformations (augmentation-preserving until $\hbar$ is named), and analytic Rieffel $C^*$-deformations $C(\mathbb{T}^2) \rightsquigarrow A_{p/q} \rightsquigarrow A_\theta$.
2. **Law 8 (The Hochschild-Cohomology, Center & Morita / Derived-Morita Transfer Law — Theorems 8A, 8B, 8C `[UNCONDITIONAL]`):**
   - **Full-Corner Classical Morita Invariance (Theorem 8A):** Extends Matrix Stabilization (Theorem 6B(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md)) to **all classical Morita equivalences** $B \cong e M_n(A) e$ ($e$ a full idempotent), proving exact bilateral $\equiv_p$-invariance of the finite-constant existential spectrum via an explicit dual corner isomorphism $A \cong f M_k(B) f$.
   - **Constant-Free Breakdown of Morita & Derived Invariance (Theorem 8B):** Proves that for **every** char-$0$ field $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$, the **classically Morita-equivalent** (hence derived-equivalent, with identical centers and Hochschild cohomology) pair $A := K \times A_1(K) \sim_{\mathrm{Mor}} M_2(K) \times A_1(K) =: B$ exhibits a **maximal constant-free separation**: constant-free $\mathrm{Eq}(A) = \mathrm{H10}(K)$ is **decidable**, whereas constant-free $\mathrm{Eq}(B)$ is **$\Sigma^0_1$-complete**!
   - **Derived-Morita Center & Hochschild-Cohomology Transfer (Theorem 8C):** Proves strict derived invariance of $\mathrm{Spec}_\exists(Z(A)) = \mathrm{Spec}_\exists(HH^0(A))$ and $\mathrm{Spec}_\exists(HH^*(A))$, and derived invariance of the finite-constant existential spectrum across all center-projective (Azumaya) and finite-dimensional algebras.
3. **Law 9 (The Algebraic Group-Ring vs. Reduced $C^*$-Algebra Comparison Law — Theorems 9A, 9B `[UNCONDITIONAL]`):**
   - **Rank-$1$ Virtually-Cyclic Divergence (Theorem 9A):** Proves that for **every** infinite virtually cyclic group $\Gamma$ (abelian or non-abelian, including $\mathbb{Z}$ and $D_\infty = \mathbb{Z} \rtimes \mathbb{Z}/2$), algebraic $\mathrm{Eq}(R[\Gamma]; \mathbf{g})$ is **unconditionally $\Sigma^0_1$-hard** over every char-$0$ ring $R$, whereas analytic $\mathrm{Eq}^*(C^*_r(\Gamma); \mathbf{g})$ is **unconditionally DECIDABLE** (proved for all finitely generated virtually cyclic groups via normal $\mathbb{Z}$-decomposition, semicircle folding $S^1 \to [-1, 1]$ converting reflection into a pointwise coordinate swap, and CAD / Hardt / Semialgebraic Curve Selection with linear endpoint matching).
   - **Rank-$\ge 2$ Convergence & Non-Abelian Rank-$1$ Gap (Theorem 9B):** Proves simultaneous $\Sigma^0_1$-hardness of $R[\Gamma]$ and $C^*_r(\Gamma)$ across all groups with amenable rank-$\ge 2$ virtual centralizers (all six GGT families of [w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md](w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md)), while proving that for **every** group $\Gamma$ containing an infinite-order element $g$ with virtually cyclic virtual centralizer (including $F_n$ ($n \ge 2$), $\mathrm{SL}_2(\mathbb{Z})$, and all non-elementary hyperbolic groups $\pi_1(\Sigma_g)$), algebraic $\mathrm{Eq}(R[\Gamma]; g)$ is unconditionally $\Sigma^0_1$-hard with a single constant even though the analytic centralizer $\{\lambda(g)\}'_{C^*_r(\Gamma)}$ collapses into the decidable virtually-cyclic tier.

---

### Master Functorial Transformation Table (Extending Laws 1–6 of `w3_08`)

| Core Mathematical Functor $F$ | Input $\mathrm{Spec}_\exists$ | Output $\mathrm{Spec}_\exists(F(\cdot))$ | Exact Controlling Invariant | Governing Law |
| :--- | :--- | :--- | :--- | :--- |
| **Azumaya / Center-Proj.** $Z \mapsto A$ | $\deg_\exists(Z; \mathbf{z})$ | **Exact $\equiv_p$-invariant** ($\deg_\exists(A; \mathbf{g}) = \deg_\exists(Z; \mathbf{z})$) | Finite-projective $Z$-summand presentation $(N, e, \mu)$ | **Law 7A** (Thm 7A) |
| **Formal Star-Product** $R \mapsto (R[[\hbar]], \star)$ | $\mathrm{Eq}(R)$ ($\mathsf{Dec}$), $\mathrm{Eq}(R; \mathbf{c})$ | **Const.-free stays $\mathsf{Dec}$**; **with $\hbar$: $\ge \mathrm{Eq}_{\mathrm{Pois}}(R) \to \Sigma^0_1$** | Augmentation survival ($\hbar = 0$) vs. Poisson bracket $[F, G]_\star = \hbar\{f, g\} + O(\hbar^2)$ | **Law 7B** (Thm 7B) |
| **Deformation Quantization** ($A_1, T_q, A_\theta$) | $\mathsf{Dec}$ / $\Sigma^0_1$ | **3-Way Divergence:** instant jump ($A_1, T_q$) vs. $\hbar$-gated ($R[[\hbar]]_\star$) vs. $K_0$-rigidity ($A_\theta$) | Augmentation destruction, root-of-unity Azumaya center, $K_0$-order | **Law 7C** (Thm 7C) |
| **Classical Morita** $A \mapsto e M_n(A) e$ | Finite-const. $\deg_\exists$ / const.-free | **Finite-const.: exact $\equiv_p$-invariant**; **const.-free: BREAKS** ($\mathsf{Dec} \to \Sigma^0_1$) | Fullness of $e$ ($M_n(A) e M_n(A) = M_n(A)$) vs. domain symmetry breaking | **Law 8A–8B** (Thms 8A–8B) |
| **Derived / Hochschild** $A \mapsto Z(A), HH^*(A)$ | $D^b(A) \simeq D^b(B)$ | **$Z(A), HH^*(A)$ strictly invariant**; **Azumaya / f.d. invariant** | Rickard–Keller isomorphism $HH^*(A) \cong HH^*(B)$ | **Law 8C** (Thm 8C) |
| **Group Ring vs. $C^*_r$** $\Gamma \mapsto R[\Gamma]$ vs. $C^*_r(\Gamma)$ | Virtually $\mathbb{Z}$ / rank $\ge 2$ / hyp. | **Virt. $\mathbb{Z}$: $\Sigma^0_1$ vs. $\mathsf{Dec}$**; **rank $\ge 2$: both $\Sigma^0_1$**; **hyp.: $\Sigma^0_1$ vs. $1$D-collapse** | Virtual centralizer $K_g$ rank ($1$ vs. $\ge 2$) & semicircle folding $S^1 \to [-1, 1]$ | **Law 9** (Thms 9A–9B) |

---

## 1. Law 7: The Deformation-Quantization & $q$-Deformation Law

How does **noncommutative deformation**—algebraic Weyl/$q$-deformation, formal Kontsevich/Moyal $\hbar$-deformation, and analytic Rieffel $C^*$-deformation—transform the Existential Spectrum $\mathrm{Spec}_\exists$? We establish three unconditional theorems that completely resolve the **Three-Way Deformation Divergence**.

### 1.1 Azumaya & Finite-Projective Center-Pinning Equivalence

We begin with a general algebraic transfer principle governing all Azumaya specializations (characteristic-$p$ Weyl algebras, root-of-unity quantum tori, and rational rotation $C^*$-algebras).

#### Theorem 7A (Azumaya & Finite-Projective Center-Pinning Equivalence — `[UNCONDITIONAL]`)

Let $A$ be a unital associative ring (or $*$-ring) with center $Z := Z(A)$ such that $A$ is a **finitely generated projective $Z$-module** (in particular, any Azumaya algebra of finite rank over $Z$). Let $\mathbf{g} = (g_1, \dots, g_r) \subset A$ be a finite tuple generating $A$ as a $Z$-algebra (or as a $*$-$Z$-algebra in the $*$-ring signature). Suppose $A \cong e Z^N$ as a $Z$-module for an idempotent $e \in M_N(Z)$ with multiplication tensor $\mu : Z^N \times Z^N \to Z^N$ (and conjugate-linear involution $\sigma$ on $Z^N$ in the $*$-signature), and let $\mathbf{z} = (z_1, \dots, z_t) \subset Z$ be any finite tuple of central elements such that:
1. each $z_\ell$ is expressible as a $\mathbb{Z}$-polynomial (or $*$-polynomial) term in $\mathbf{g}$; and
2. all entries of $e$, the structure constants of $\mu$ (and $\sigma$), and the coordinate vectors of $1_A, g_1, \dots, g_r$ in $e Z^N$ lie in $\mathbb{Z}[\mathbf{z}]$ (or $\mathbb{Z}[\mathbf{z}, \mathbf{z}^*]$).

(When $A$ is a **free** $Z$-module of rank $r_0$ with basis $b_1, \dots, b_{r_0}$, simply take $N = r_0$, $e = I_{r_0}$, and $\mathbf{z}$ to contain the structure constants of $b_i b_j$ and coordinates of $1_A, \mathbf{g}$.) Then:
$$
\deg_\exists(A; \mathbf{g}) \;=\; \deg_\exists(Z(A); \mathbf{z}) \qquad (\text{exact } \equiv_p\text{-equivalence!}).
$$

**Proof.**
- **Lower bound ($\deg_\exists(Z(A); \mathbf{z}) \le_p \deg_\exists(A; \mathbf{g})$):** Let $D := \{u \in A : [u, g_i] = 0 \text{ for all } 1 \le i \le r\}$ (in the $*$-signature, also $[u, g_i^*] = 0$). Because every $a \in A$ is a finite $Z(A)$-linear combination of monomials in $\mathbf{g}$ (and $\mathbf{g}^*$), and every element of $Z(A)$ commutes with $u$ automatically, the Leibniz rule $[u, xy] = [u, x]y + x[u, y]$ implies $[u, a] = 0$ for all $a \in A$, hence $D = Z(A)$. Thus $Z(A)$ is an $\exists^+$-definable subring (or $*$-subring) of $(A; \mathbf{g})$, and by (1) every $z_\ell \in \mathbf{z}$ is a fixed term in $\mathbf{g}$. Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md) gives $\deg_\exists(Z(A); \mathbf{z}) \le_p \deg_\exists(A; \mathbf{g})$.
- **Upper bound ($\deg_\exists(A; \mathbf{g}) \le_p \deg_\exists(Z(A); \mathbf{z})$):** Given any finite system $\mathcal{S}$ of atomic equations in $(A; \mathbf{g})$, introduce auxiliary variables in linear time so that every equation has the binary form $U + V = W$, $U \cdot V = W$, $U = g_i$, $U = 1_A$ (or $U^* = W$ in the $*$-signature). Represent each unknown $U \in A$ by a vector $u \in Z^N$ constrained by the $N$ equations $e u = u$ (restricting $u$ to $e Z^N \cong A$). Then $U + V = W$ translates to $u + v = w$ ($N$ equations), $U \cdot V = W$ translates to $\mu(u, v) = w$ ($N$ quadratic equations with coefficients in $\mathbb{Z}[\mathbf{z}]$), and $U = g_i$ (resp. $U = 1_A$) equates $u$ to the known $\mathbb{Z}[\mathbf{z}]$-coordinate vector of $g_i$ (resp. $1_A$). Since $N$ is fixed independently of $\mathcal{S}$, this is a polynomial-time many-one reduction $\mathrm{Eq}(A; \mathbf{g}) \le_p \mathrm{Eq}(Z(A); \mathbf{z})$. $\blacksquare$

> **Immediate Instantiations of Theorem 7A:**
> 1. **Characteristic-$p$ Weyl Algebras $A_n(K)$ ($\mathrm{char}\, K = p > 0$):** Free of rank $p^{2n}$ over $Z(A_n(K)) = K[x_1^p, \dots, x_n^p, \partial_1^p, \dots, \partial_n^p]$, giving exact $\equiv_p$-equivalence $\deg_\exists(A_n(K); \mathbf{x}, \boldsymbol{\partial}) = \deg_\exists(K[t_1, \dots, t_{2n}]; t_1, \dots, t_{2n})$ (which is $\Sigma^0_1$-hard for $p > 2$ and for $K = \mathbb{F}_{2^k}$, matching Theorem 1.5(1) of [../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md](../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md)).
> 2. **Root-of-Unity Quantum Tori $T_{\zeta_m}(K)$ ($\mathrm{ord}(\zeta_m) = m \ge 2$):** Free of rank $m^2$ over $Z(T_{\zeta_m}(K)) = K[x^{\pm m}, y^{\pm m}]$, giving exact $\equiv_p$-equivalence $\deg_\exists(T_{\zeta_m}(K); x^{\pm 1}, y^{\pm 1}) = \deg_\exists(K[u^{\pm 1}, v^{\pm 1}]; u, v)$ (both $\Sigma^0_1$-hard in char $0$ and char $p > 2$).
> 3. **Rational Rotation $C^*$-Algebras $A_{p/q}$ ($\gcd(p, q) = 1$, $q \ge 1$):** Azumaya of rank $q^2$ over $Z(A_{p/q}) = C_{A_{p/q}}(U, V) \cong C(\mathbb{T}^2, \mathbb{C})$ (with central unitary generators $U^q, V^q$), immediately yielding unconditional $\Sigma^0_1$-hardness of $\mathrm{Eq}^*(A_{p/q}; U, V)$ via $C(\mathbb{T}^2, \mathbb{C})$ (Theorem 6B(2) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md)) and exact $\equiv_p$-equivalence with $C(\mathbb{T}^2, \mathbb{C})$ (see also Theorem 8A below).

---

### 1.2 Formal Deformation Quantization: Poisson-Bracket Interpretability & the Single-Constant $\hbar$-Jump

Let $R$ be a commutative unital $\mathbb{Q}$-algebra equipped with a Poisson bracket $\{\cdot, \cdot\} : R \times R \to R$. A **formal deformation quantization (star-product)** of $(R, \{\cdot, \cdot\})$ is an associative $\mathbb{Q}[[\hbar]]$-bilinear multiplication $\star$ on $R_\hbar := R[[\hbar]]$ with unit $1_\star = 1$ (so $\hbar$ is central) of the form
$$
f \star g \;=\; f g + \sum_{k=1}^\infty B_k(f, g)\, \hbar^k \qquad (f, g \in R),
$$
where each $B_k : R \times R \to R$ is $\mathbb{Q}$-bilinear and $B_1(f, g) - B_1(g, f) = \{f, g\}$. (This covers the Moyal–Weyl star-product on $\mathbb{A}^{2n}$ as well as Kontsevich's universal deformation quantization of *every* Poisson manifold or algebraic Poisson variety.)

We now prove the **Formal Deformation Quantization Law**, resolving the sharp tension between **exact lifting** (obstructed by the Poisson bracket!), **modulo-$\hbar$ relaxation** (unconditionally sound and complete), **constant-free augmentation preservation** (stays decidable!), and **single-constant $\hbar$-amplification** (jumps to $\Sigma^0_1$-hard without any coordinate constants!).

#### Theorem 7B (Formal Star-Product Law: Poisson Interpretability & Single-Constant $\hbar$-Jump — `[UNCONDITIONAL]`)

Let $(R, \{\cdot, \cdot\})$ be a commutative unital Poisson $\mathbb{Q}$-algebra and let $(R[[\hbar]], \star)$ be **any** formal deformation quantization of $(R, \{\cdot, \cdot\})$.

1. **(Classical-Limit Lower Bound — With $\hbar$ Named):** For every finite constant tuple $\mathbf{c} \subset R$,
   $$
   \deg_\exists(R; \mathbf{c}) \;\le_p\; \deg_\exists\big((R[[\hbar]], \star);\, \mathbf{c}, \hbar\big).
   $$
   In particular, formal deformation quantization (with $\hbar$ named) **never lowers** $\mathrm{Spec}_\exists$.
2. **(Full Poisson-Algebra $\exists^+$-Interpretability):** Let $\mathcal{L}_{\mathrm{Pois}} := \{+, -, \cdot, \{\cdot, \cdot\}, 0, 1\}$ be the signature of Poisson algebras. Then the positive-existential theory of the full Poisson algebra $(R; \mathcal{L}_{\mathrm{Pois}}, \mathbf{c})$ (arbitrary finite systems of algebraic equations involving nested Poisson brackets!) is **polynomial-time many-one reducible** to ring equations in $(R[[\hbar]], \star; \mathbf{c}, \hbar)$:
   $$
   \mathrm{Eq}_{\mathcal{L}_{\mathrm{Pois}}}(R; \mathbf{c}) \;\le_p\; \mathrm{Eq}\big((R[[\hbar]], \star);\, \mathbf{c}, \hbar\big).
   $$
3. **(Exact-Equation Poisson Obstruction):** Unlike modulo-$\hbar$ relaxation, **exact** lifting of equations from $R$ to $(R[[\hbar]], \star)$ fails whenever $\{\cdot, \cdot\} \neq 0$: specifically, the tautological commutative equation $x y - y x = 0$ in $R$ lifts to $[X, Y]_\star = 0$ in $(R[[\hbar]], \star)$ only for Poisson-commuting pairs $\{x_0, y_0\} = 0$.
4. **(Constant-Free Augmentation Survival vs. Single-Constant $\hbar$-Jump on Symplectic $\mathbb{A}^{2n}$):** Let $n \ge 1$, let $S$ be any commutative unital ring with $S \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$, let $R := S[x_1, \dots, x_n, y_1, \dots, y_n]$ equipped with the canonical symplectic Poisson bracket $\{y_i, x_j\} = \delta_{ij}$, $\{x_i, x_j\} = \{y_i, y_j\} = 0$, and let $(R[[\hbar]], \star)$ be **any** formal deformation quantization of $(R, \{\cdot, \cdot\})$.
   - **(a) Constant-Free Augmentation Preservation:** Constant-free $\mathrm{Eq}(R[[\hbar]], \star) \equiv_p \mathrm{H10}(S)$. In particular, for $S = K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$, **constant-free $\mathrm{Eq}(K[\mathbf{x}, \mathbf{y}][[\hbar]], \star)$ remains unconditionally DECIDABLE** (in sharp contrast to the algebraic Weyl algebra $A_n(K)$!).
   - **(b) Single-Constant $\hbar$-Jump (ZERO Coordinate Constants, ZERO Jacobian Conjecture!):** Naming **only the single formal parameter $\hbar$** (with no coordinate constants $x_i, y_i$!) triggers an unconditional phase transition to $\Sigma^0_1$-hardness: there is a single computable map $G \mapsto \mathcal{P}^{(n)}_G(\hbar)$ (independent of $S$ and independent of the choice of star-product $\star$) such that for **every** commutative ring $S$ with $S \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$, $\mathcal{P}^{(n)}_G(\hbar)$ is solvable in $(S[\mathbf{x}, \mathbf{y}][[\hbar]], \star; \hbar)$ **if and only if** $G$ has an integer solution. Hence
     $$
     \deg_\exists\big((S[\mathbf{x}, \mathbf{y}][[\hbar]], \star);\, \hbar\big) \;\ge_m\; \Sigma^0_1\text{-hard} \qquad (\text{all } n \ge 1,\; \text{all } S \text{ with } S \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0).
     $$

**Proof.**
**(1) & (2):** Let $\pi_0 : R[[\hbar]] \twoheadrightarrow R[[\hbar]]/(\hbar) \cong R$ be the classical-limit ring homomorphism $\sum_{k \ge 0} f_k \hbar^k \mapsto f_0$. Because $\hbar$ is central in $(R[[\hbar]], \star)$, the two-sided ideal $(\hbar) = \hbar R[[\hbar]]$ is $\exists^+$-definable in $(R[[\hbar]], \star; \hbar)$ via $A \equiv B \pmod{\hbar} \iff \exists W,\, A - B = \hbar W$. This proves (1) immediately via Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md).

For (2), reduce any finite $\mathcal{L}_{\mathrm{Pois}}$-system over $R$ (in linear time, using auxiliary variables) to a conjunction of atomic relations of the forms $u + v = w$, $u \cdot v = w$, $u = c_\ell$, and $\{u, v\} = w$. Translate each variable $u \in R$ to an unknown $U \in R[[\hbar]]$, translate $u + v = w$ to $U + V = W + \hbar Z_1$, translate $u \cdot v = w$ to $U \star V = W + \hbar Z_2$, translate $u = c_\ell$ to $U = c_\ell + \hbar Z_3$, and translate each Poisson-bracket equation $\{u, v\} = w$ to:
$$
U \star V - V \star U \;=\; \hbar W + \hbar^2 Z_4 \qquad (Z_4 \in R[[\hbar]]). \tag{7.1}
$$
We verify exact soundness and completeness of (7.1):
- **Soundness:** Write $U = u_0 + u_1 \hbar + O(\hbar^2)$, $V = v_0 + v_1 \hbar + O(\hbar^2)$, and $W = w_0 + O(\hbar)$. Expanding $U \star V - V \star U$ and using **commutativity** of $R$ (so $u_0 v_0 - v_0 u_0 = 0$ and $(u_0 v_1 + u_1 v_0) - (v_0 u_1 + v_1 u_0) = 0$ cancel identically!) gives
  $$
  U \star V - V \star U \;=\; \big(B_1(u_0, v_0) - B_1(v_0, u_0)\big)\,\hbar \;+\; O(\hbar^2) \;=\; \{u_0, v_0\}\,\hbar \;+\; O(\hbar^2).
  $$
  Since $R[[\hbar]]$ is $\hbar$-torsion-free, equating the $\hbar^1$-coefficient of (7.1) forces $\{u_0, v_0\} = w_0$ in $R$.
- **Completeness:** Given any solution $(u_0, v_0, w_0)$ in $R$, embed $R \subset R[[\hbar]]$ as $\hbar$-constant power series ($U = u_0, V = v_0, W = w_0$). Then $U \star V - V \star U - \hbar W = (\{u_0, v_0\} - w_0)\hbar + O(\hbar^2) = 0 \cdot \hbar + O(\hbar^2) \in \hbar^2 R[[\hbar]]$, so there exists $Z_4 \in R[[\hbar]]$ solving (7.1) (and similarly $Z_1, Z_2, Z_3 \in R[[\hbar]]$ exist for the ring equations).

This proves (2). Part (3) follows immediately from the same expansion: $[X, Y]_\star = 0 \implies \{x_0, y_0\} = 0$.

**(4a):** The composite $\varepsilon : (S[\mathbf{x}, \mathbf{y}][[\hbar]], \star) \xrightarrow{\pi_0} S[\mathbf{x}, \mathbf{y}] \xrightarrow{\mathbf{x}=\mathbf{y}=0} S$ is a unital ring homomorphism splitting the canonical inclusion $S \hookrightarrow S[\mathbf{x}, \mathbf{y}][[\hbar]]$ ($\varepsilon \circ \iota = \mathrm{id}_S$). Hence a constant-free system is solvable in $(S[\mathbf{x}, \mathbf{y}][[\hbar]], \star)$ iff it is solvable in $S$.

**(4b):** By Part (2), it suffices to construct a computable map $G \mapsto \mathcal{Q}^{(n)}_G$ from finite Diophantine systems over $\mathbb{Z}$ to finite **constant-free** $\mathcal{L}_{\mathrm{Pois}}$-systems such that $\mathcal{Q}^{(n)}_G$ is solvable in $(S[\mathbf{x}, \mathbf{y}], \{\cdot, \cdot\})$ iff $G$ has an integer solution. Given $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, let $\mathcal{Q}^{(n)}_G$ have unknowns $X_1, \dots, X_n, Y_1, \dots, Y_n$ and $(c_j^\sigma, u_j^\sigma, v_j^\sigma)$ ($1 \le j \le s$, $\sigma \in \{+, -\}$) subject to:
1. $\{Y_i, X_k\} = \delta_{ik}$, $\{X_i, X_k\} = 0$, $\{Y_i, Y_k\} = 0$ ($1 \le i, k \le n$);
2. $\{X_i, c_j^\sigma\} = \{Y_i, c_j^\sigma\} = 0$ ($1 \le i \le n$);
3. $\{X_i, u_j^\sigma\} = 0$ ($1 \le i \le n$) and $\{Y_i, u_j^\sigma\} = 0$ ($2 \le i \le n$);
4. $X_1 \{Y_1, u_j^\sigma\} = c_j^\sigma u_j^\sigma$ and $u_j^\sigma - 1 = (X_1 - 1) v_j^\sigma$;
5. $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$.

*Completeness:* Any integer solution $m_j = a_j - b_j$ ($a_j, b_j \in \mathbb{Z}_{\ge 0}$) solves $\mathcal{Q}^{(n)}_G$ in $\mathbb{Z}[\mathbf{x}, \mathbf{y}]$ (hence in $S[\mathbf{x}, \mathbf{y}]$) via $X_i = x_i$, $Y_i = y_i$, $c_j^+ = a_j$, $u_j^+ = x_1^{a_j}$, $v_j^+ = \sum_{k=0}^{a_j - 1} x_1^k$ (and similarly for $b_j$).

*Soundness:* Suppose $\mathcal{Q}^{(n)}_G$ has a solution in $S[\mathbf{x}, \mathbf{y}]$. Since $S \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$, pick a prime ideal $\mathfrak{p} \subset S$ with $\mathrm{char}(S/\mathfrak{p}) = 0$, set $K := \overline{\mathrm{Frac}(S/\mathfrak{p})}$ (an algebraically closed field of char $0$), and map the solution via the Poisson-algebra homomorphism $S[\mathbf{x}, \mathbf{y}] \to K[\mathbf{x}, \mathbf{y}]$. Let $J := \frac{\partial(X_1, \dots, X_n, Y_1, \dots, Y_n)}{\partial(x_1, \dots, x_n, y_1, \dots, y_n)} \in M_{2n}(K[\mathbf{x}, \mathbf{y}])$ be the Jacobian matrix, and $\Omega := \begin{pmatrix} 0 & -I_n \\ I_n & 0 \end{pmatrix}$. Equations (1) read $J \Omega J^T = \Omega$, so $\det(J)^2 = 1$ and $J$ is **invertible** over $K[\mathbf{x}, \mathbf{y}]$. Consequently, the differentials $dX_1, \dots, dX_n, dY_1, \dots, dY_n$ form a **free $K[\mathbf{x}, \mathbf{y}]$-basis** of $\Omega^1_{K[\mathbf{x}, \mathbf{y}]/K}$. Writing $df = \sum_{i=1}^n a_i dX_i + \sum_{i=1}^n b_i dY_i$ for any $f \in K[\mathbf{x}, \mathbf{y}]$, the Poisson pairings satisfy $\{X_i, f\} = -b_i$ and $\{Y_i, f\} = a_i$. Therefore:
- From (2), $dc_j^\sigma = 0$, so **$c := c_j^\sigma \in K$** (as $\mathrm{char}\, K = 0$).
- From (3), $du_j^\sigma = a_1 dX_1$, so $dX_1 \wedge du_j^\sigma = 0$ in $\Omega^2_{K(\mathbf{x}, \mathbf{y})/K}$, which (since $\mathrm{char}\, K = 0$) forces **$u := u_j^\sigma$ to be algebraic over $K(X_1)$**!
- Since $dX_1 \neq 0$, $X_1 \notin K$, so neither $X_1$ nor $X_1 - 1$ is a unit in $K[\mathbf{x}, \mathbf{y}]^\times = K^\times$. From $u - 1 = (X_1 - 1) v$, it follows that $u \neq 0$.
- The map $\delta_1 := \{Y_1, -\}$ is a $K$-derivation of the domain $K[\mathbf{x}, \mathbf{y}]$ satisfying $\delta_1(X_1) = 1$ and $X_1 \delta_1(u) = c u \in K[X_1, u]$. Let $P(T) = T^m + \sum_{i=0}^{m-1} a_i(X_1) T^i \in K(X_1)[T]$ be the minimal polynomial of $u$ over $K(X_1)$. Applying $X_1 \delta_1$ to $P(u) = 0$ and subtracting $m c P(u) = 0$ yields $X_1 a_i'(X_1) = (m - i) c a_i(X_1)$ for all $0 \le i < m$, forcing $c = p/q$ ($q \ge 1, \gcd(p, q) = 1$) and $u^q = \beta X_1^p$ ($\beta \in K^\times$) exactly as in Step 5 of Theorem 1.4 of [../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md](../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md). Since $X_1 \notin K^\times$, $p \ge 0$; and if $c \notin \mathbb{Z}_{\ge 0}$, setting $k := \lfloor p/q \rfloor + 1$ (so $k q > p$) and iterating $X_1^l \delta_1^l(u) = C_l u$ ($C_l = \prod_{r=0}^{l-1}(c - r) \neq 0$) yields $X_1^{kq - p} (\delta_1^k(u))^q = C_k^q \beta \in K^\times$, contradicting $X_1 \notin K^\times$.

Thus $c_j^\sigma \in \mathbb{Z}_{\ge 0}$ for all $j, \sigma$, so $m_j := c_j^+ - c_j^- \in \mathbb{Z}$ solves $G(\mathbf{m}) = 0$. Translating $\mathcal{Q}^{(n)}_G$ into $(S[\mathbf{x}, \mathbf{y}][[\hbar]], \star; \hbar)$ via Part (2) yields the desired uniform system $\mathcal{P}^{(n)}_G(\hbar)$, and $\Sigma^0_1$-hardness follows from Matiyasevich's theorem. $\blacksquare$

---

### 1.3 Synthesis: The Three-Way Deformation Divergence

Combining Theorems 7A and 7B with the Weyl/quantum-torus results of [../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md](../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md) and the $C^*$-algebra $K_0$-rigidity theorem of [w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md](w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md) yields the complete **Three-Way Deformation Divergence** of $\mathrm{Spec}_\exists$:

#### Theorem 7C (Three-Way Deformation Divergence — `[UNCONDITIONAL]`)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$.

1. **(Algebraic Polynomial & $q$-Deformation — Instant Constant-Free Jump):**
   - Deforming $K[x_1, \dots, x_n, y_1, \dots, y_n] \rightsquigarrow A_n(K)$ (Weyl algebra) or $K[x^{\pm 1}, y^{\pm 1}] \rightsquigarrow T_q(K)$ ($q \in K^\times \setminus \{1\}$, whether a root of unity or not) **destroys augmentation** and jumps constant-free $\mathrm{Eq}$ instantaneously from **decidable** ($\mathrm{H10}(K)$) to **$\Sigma^0_1$-complete** ([../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md](../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md), Theorems 1.4 & 3.2).
   - At root-of-unity $q = \zeta_m$ (or in char $p > 0$ for $A_n$), the center remains $2n$-dimensional and Theorem 7A locks $\deg_\exists$ to the center ($\equiv_p$); at non-root-of-unity $q$ (or char $0$ for $A_n$), the center collapses from $2n$D to $0$D ($Z = K$), yet $\Sigma^0_1$-completeness persists via simple noncommutative rigidity.
2. **(Formal Deformation Quantization — Augmentation-Preserving Until $\hbar$ Is Named):**
   - Deforming $K[\mathbf{x}, \mathbf{y}] \rightsquigarrow (K[\mathbf{x}, \mathbf{y}][[\hbar]], \star)$ **preserves** the augmentation at $\hbar = 0$, keeping constant-free $\mathrm{Eq}$ **decidable** ($\equiv_p \mathrm{H10}(K)$); naming the single parameter $\hbar$ unlocks the Poisson bracket and triggers an unconditional jump to **$\Sigma^0_1$-hard** (Theorem 7B(4)).
3. **(Analytic Rieffel $C^*$-Deformation $C(\mathbb{T}^2) \rightsquigarrow A_\theta$):**
   - At $\theta = 0$ ($A_0 = C(\mathbb{T}^2, \mathbb{C})$) and at **every rational** $\theta = p/q \in \mathbb{Q}$ ($A_{p/q}$ Azumaya over $Z(A_{p/q}) \cong C(\mathbb{T}^2, \mathbb{C})$), $\mathrm{Eq}^*(A_\theta; U, V)$ is **unconditionally $\Sigma^0_1$-hard** (Theorem 7A + Theorem 6B(2) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md)).
   - At **irrational** $\theta \in (0, 1) \setminus \mathbb{Q}$, $A_\theta$ becomes simple ($Z(A_\theta) = \mathbb{C}$, MASA obstruction collapses to $1$D), yet $K_0$-order rigidity recovers the **exact continued fraction** of $\theta$ from a single Rieffel projection $p_\theta$ (making $\mathrm{Eq}^*(A_\theta; p_\theta)$ unconditionally undecidable for all non-computable $\theta$; [w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md](w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md), Theorem 4.2(3)), while tensoring two copies $A_{\theta_1} \otimes_{\min} A_{\theta_2}$ unconditionally restores $\Sigma^0_1$-hardness for *all* $\theta_1, \theta_2$ ([w2_01_topos_sandwich_and_colimit_collapse.md](w2_01_topos_sandwich_and_colimit_collapse.md), Theorem C.3). $\blacksquare$

---

## 2. Law 8: The Hochschild-Cohomology, Center & Morita / Derived-Morita Transfer Law

In Theorem 6B(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md), we proved that matrix stabilization $A \mapsto M_n(A)$ preserves $\deg_\exists$ up to $\equiv_p$. We now generalize this to **all classical Morita equivalences**, expose a **sharp constant-free breakdown** of both Morita and derived invariance, and establish the **Derived-Morita Center & Hochschild-Cohomology Transfer Law**.

### 2.1 Full-Corner Classical Morita Invariance

Recall that two unital associative rings $A$ and $B$ are **classically Morita equivalent** ($A \sim_{\mathrm{Mor}} B$, i.e., $\mathrm{Mod}(A) \simeq \mathrm{Mod}(B)$) if and only if $B \cong e M_n(A) e$ for some $n \ge 1$ and some **full idempotent** $e \in M_n(A)$ (meaning $M_n(A) e M_n(A) = M_n(A)$, i.e., $\sum_{j=1}^k u_j e v_j = I_n$ for some $u_j, v_j \in M_n(A)$).

#### Theorem 8A (Full-Corner Classical Morita Invariance — `[UNCONDITIONAL]`)

Let $A \sim_{\mathrm{Mor}} B$ be classically Morita-equivalent unital associative rings (or $*$-rings with full self-adjoint projection $e = e^* = e^2$ and $\sum_j u_j e u_j^* = I_n$).
1. For **every** finite constant tuple $\mathbf{c} \subset A$, there exists a finite constant tuple $\mathbf{d} \subset B$ such that $\deg_\exists(A; \mathbf{c}) \le_p \deg_\exists(B; \mathbf{d})$.
2. Symmetrically, for **every** finite constant tuple $\mathbf{d}' \subset B$, there exists a finite constant tuple $\mathbf{c}' \subset A$ such that $\deg_\exists(B; \mathbf{d}') \le_p \deg_\exists(A; \mathbf{c}')$.

In particular, the **finite-constant existential regime** (the upward closure of $\{\deg_\exists(A; \mathbf{c}) : \mathbf{c} \subset A \text{ finite}\}$ in $(\mathcal{D}, \le_p)$—including decidability over all finite constant tuples, $\exists\mathbb{R}$-completeness, and $\Sigma^0_1$-hardness) is an **exact classical Morita invariant**.

**Proof.**
Identify $B = e M_n(A) e$ for a full idempotent $e \in M_n(A)$ with $\sum_{j=1}^k u_j e v_j = I_n$.
- **Proof of (2):** Given any finite $\mathbf{d}' \subset B = e M_n(A) e$, let $\mathbf{c}' \subset A$ collect all $A$-entries of $e$ and of all matrices in $\mathbf{d}'$. Inside $M_n(A)$, $B = \{X \in M_n(A) : e X = X \land X e = X\}$ is an $\exists^+$-definable subring (with unit $1_B = e$). By Proposition 1.1(1) and Theorem 6B(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md):
  $$
  \deg_\exists(B; \mathbf{d}') \;\le_p\; \deg_\exists\big(M_n(A);\, \mathbf{c}' I_n, E_{11}, S\big) \;=\; \deg_\exists(A; \mathbf{c}').
  $$
- **Proof of (1) (Explicit Dual Full-Corner Isomorphism $A \cong f M_k(B) f$):** Let $e_1 = (1, 0, \dots, 0)^T \in A^n$ be the first standard basis column, so $e_1^T M_n(A) e_1 = A$ and $\sum_{\ell=1}^k e_1^T u_\ell e v_\ell e_1 = e_1^T I_n e_1 = 1_A$. Define the $k \times k$ matrix $f = (f_{ij}) \in M_k(B)$ by
  $$
  f_{ij} \;:=\; e v_i e_1 e_1^T u_j e \;\in\; e M_n(A) e \;=\; B \qquad (1 \le i, j \le k).
  $$
  Then $f$ is an idempotent in $M_k(B)$:
  $$
  (f^2)_{ij} \;=\; \sum_{\ell=1}^k (e v_i e_1)\big(e_1^T u_\ell e v_\ell e_1\big)(e_1^T u_j e) \;=\; e v_i e_1 \cdot 1_A \cdot e_1^T u_j e \;=\; f_{ij}.
  $$
  Define $\Phi : A \to f M_k(B) f$ and $\Psi : f M_k(B) f \to A$ by
  $$
  (\Phi(a))_{ij} \;:=\; e v_i e_1 \cdot a \cdot e_1^T u_j e \;\in\; B, \qquad
  \Psi(Y) \;:=\; \sum_{i, j = 1}^k e_1^T u_i\, y_{ij}\, v_j e_1 \;\in\; A.
  $$
  Direct matrix multiplication yields $\Phi(1_A) = f$, $(\Phi(a)\Phi(a'))_{ij} = \sum_\ell e v_i e_1 a (e_1^T u_\ell e v_\ell e_1) a' e_1^T u_j e = (\Phi(a a'))_{ij}$, $\Psi(\Phi(a)) = \left(\sum_i e_1^T u_i e v_i e_1\right) a \left(\sum_j e_1^T u_j e v_j e_1\right) = a$, and $(\Phi(\Psi(Y)))_{rs} = (f Y f)_{rs} = Y_{rs}$. Thus $\Phi : A \xrightarrow{\sim} f M_k(B) f$ is a unital ring isomorphism (and a $*$-isomorphism when $e = e^*$ and $v_j = u_j^*$). Applying the argument of (2) to $A \cong f M_k(B) f$ (letting $\mathbf{d} \subset B$ collect all entries of $f$ and $\Phi(\mathbf{c})$) gives $\deg_\exists(A; \mathbf{c}) \le_p \deg_\exists(B; \mathbf{d})$. $\blacksquare$

---

### 2.2 Constant-Free Breakdown of Classical Morita & Derived Invariance

In striking contrast to Theorem 8A, **constant-free** equational decidability is **NOT** invariant under classical Morita equivalence or derived equivalence—even for rings with identical centers and Hochschild cohomology!

#### Theorem 8B (Constant-Free Breakdown of Morita & Derived Invariance — `[UNCONDITIONAL]`)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$ be any characteristic-$0$ field with decidable $\mathrm{H10}(K)$, and define the two unital $K$-algebras
$$
A \;:=\; K \times A_1(K), \qquad B \;:=\; M_2(K) \times A_1(K),
$$
where $A_1(K) = K\langle x, \partial \rangle / ([\partial, x] - 1)$ is the first Weyl algebra over $K$. Then:
1. $A$ and $B$ are **classically Morita equivalent** ($\mathrm{Mod}(A) \simeq_K \mathrm{Mod}(B)$), hence **derived equivalent** ($D^b(A) \simeq_K D^b(B)$), with isomorphic centers $Z(A) \cong K \times K \cong Z(B)$ and isomorphic Hochschild cohomology $HH^*(A) \cong HH^*(B)$.
2. **Constant-free $\mathrm{Eq}(A)$ is unconditionally DECIDABLE:** in fact $\mathrm{Eq}(A) = \mathrm{H10}(K)$ identically.
3. **Constant-free $\mathrm{Eq}(B)$ is unconditionally $\Sigma^0_1$-COMPLETE!**

**Proof.**
**(1):** In $M_2(A) \cong M_2(K) \times M_2(A_1(K))$, the element $e := (I_2, E_{11})$ is a full idempotent (since $M_2(A_1(K)) E_{11} M_2(A_1(K)) = M_2(A_1(K))$), and $e M_2(A) e \cong M_2(K) \times A_1(K) = B$. Hence $A \sim_{\mathrm{Mor}} B$, which immediately implies $D^b(A) \simeq_K D^b(B)$, $Z(A) \cong Z(B)$, and $HH^*(A) \cong HH^*(B)$.

**(2):** The diagonal inclusion $\iota : K \hookrightarrow K \times A_1(K)$ ($\lambda \mapsto (\lambda, \lambda)$) and first projection $\pi : K \times A_1(K) \twoheadrightarrow K$ ($(\lambda, a) \mapsto \lambda$) are unital ring homomorphisms with $\pi \circ \iota = \mathrm{id}_K$. Hence a constant-free system over $\mathbb{Z}$ is solvable in $A$ iff it is solvable in $K$, which is decidable for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$.

**(3):** Let $G \mapsto \mathcal{E}^{(1)}_G(X, D, \mathbf{c}, \mathbf{u}, \mathbf{v})$ be the computable constant-free reduction from $\mathrm{H10}(\mathbb{Z})$ to $\mathrm{Eq}(A_1(K))$ of Theorem 1.4 in [../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md](../WeylAlgebrasEnvelopingAlgebrasAndQuantumToriFrontiers/README.md). Form the **constant-free** system $\mathcal{M}_G$ in unknowns $(e, a, b, X, D, \mathbf{c}, \mathbf{u}, \mathbf{v})$ asserting:
1. $e^2 = e$, and $e$ commutes with $a, b, X, D, \mathbf{c}, \mathbf{u}, \mathbf{v}$;
2. $(1 - e) a = a$, $(1 - e) b = b$, $a^2 = 0$, $b^2 = 0$, and $a b + b a = 1 - e$;
3. $e w = w$ for every variable $w \in \{X, D, \mathbf{c}, \mathbf{u}, \mathbf{v}\}$, together with the $e$-homogenized system $\mathcal{E}^{(1)}_{G, e}(X, D, \mathbf{c}, \mathbf{u}, \mathbf{v})$ obtained from $\mathcal{E}^{(1)}_G$ by replacing every occurrence of the ring identity $1$ by $e$ (so $[D, X] = e$, $u_j^\sigma - e = (X - e) v_j^\sigma$, and any constant term $m_0 \in \mathbb{Z}$ in $G$ is written $m_0 e$).

We prove $\mathcal{M}_G$ is solvable in $B = M_2(K) \times A_1(K)$ **if and only if** $G$ has an integer solution:
- **Completeness ($\Leftarrow$):** Given an integer solution of $G$, let $(X_2, D_2, \mathbf{c}_2, \mathbf{u}_2, \mathbf{v}_2)$ solve $\mathcal{E}^{(1)}_G$ in $A_1(K)$. In $B = M_2(K) \times A_1(K)$, set $e := (0, 1)$, $a := (E_{12}, 0)$, $b := (E_{21}, 0)$, and $w := (0, w_2)$ for each $w \in \{X, D, \mathbf{c}, \mathbf{u}, \mathbf{v}\}$. In the $M_2(K)$ factor, $1 - e_1 = I_2$, $E_{12}^2 = E_{21}^2 = 0$, $E_{12} E_{21} + E_{21} E_{12} = I_2$, and all equations in (3) vanish identically ($0 = 0$). In the $A_1(K)$ factor, $1 - e_2 = 0$ (so (2) is $0 = 0$) and $e_2 = 1$ (so (3) is literally $\mathcal{E}^{(1)}_G$).
- **Soundness ($\Rightarrow$):** Given any solution of $\mathcal{M}_G$ in $B$, project onto the second factor $A_1(K)$. Because $A_1(K)$ is a **domain**, $e_2^2 = e_2$ forces $e_2 \in \{0, 1\}$. If $e_2 = 0$, then $a_2^2 = 0$ and $b_2^2 = 0$ in the domain $A_1(K)$ force $a_2 = b_2 = 0$, contradicting $a_2 b_2 + b_2 a_2 = 1 - e_2 = 1$. Therefore **$e_2 = 1$ is forced**, so (3) reduces in $A_1(K)$ to $\mathcal{E}^{(1)}_G$, forcing $G$ to have an integer solution!

Finally, the $\Sigma^0_1$ upper bound follows by dovetailing over finite PBW-degree boxes in $A_1(K)$ and deciding the resulting finite polynomial systems over $K$ ($\mathrm{ACF}_0$, $\mathrm{RCF}$, or $\mathbb{Q}_p$). $\blacksquare$

---

### 2.3 Derived-Morita Center & Hochschild-Cohomology Transfer

#### Theorem 8C (Derived-Morita Center & Hochschild-Cohomology Transfer Law — `[UNCONDITIONAL]`)

Let $k$ be a field and let $A, B$ be unital $k$-algebras that are **derived Morita equivalent**: $D^b(A) \simeq_k D^b(B)$ (or $\mathrm{Perf}(A) \simeq_k \mathrm{Perf}(B)$).
1. **(Strict Derived Invariance of Center & Hochschild Cohomology):** By Rickard (1991, Proposition 9.2) and Keller (2004), $Z(A) = HH^0(A) \cong_k HH^0(B) = Z(B)$ and $HH^*(A) \cong_{\mathrm{gr-}k} HH^*(B)$. Consequently, both $\mathrm{Spec}_\exists(Z(A))$ and $\mathrm{Spec}_\exists(HH^*(A))$ are **strictly derived-Morita invariant** (even in the constant-free signature!).
2. **(Derived Invariance for Azumaya / Center-Projective & Finite-Dimensional Algebras):**
   - If both $A$ and $B$ are finitely generated projective modules over their centers $Z(A), Z(B)$ (in particular, if $A$ and $B$ are Azumaya algebras over their centers), then by Part (1) and Theorem 7A, $A$ and $B$ have **identical finite-constant existential spectra**:
     $$
     \mathrm{Spec}_\exists^{\mathrm{fin}}(A) \;=\; \mathrm{Spec}_\exists^{\mathrm{fin}}(Z(A)) \;=\; \mathrm{Spec}_\exists^{\mathrm{fin}}(Z(B)) \;=\; \mathrm{Spec}_\exists^{\mathrm{fin}}(B).
     $$
   - In particular, for all finite-dimensional $k$-algebras ($k \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$), derived equivalence strictly preserves decidability of $\mathrm{Eq}(A; \mathbf{c})$ (every such algebra satisfies $\deg_\exists(A; \mathbf{c}) \le_p \mathrm{H10}(k) \in \mathsf{Rec}$).
3. **(Exact Contrast Between Constant-Free and Finite-Constant Derived Transfer):** By Theorem 8B, derived equivalence does **not** preserve constant-free equational decidability $\mathrm{Eq}(A)$ for infinite-dimensional algebras, even when $A \sim_{\mathrm{Mor}} B$ and $HH^*(A) \cong HH^*(B)$. $\blacksquare$

---

## 3. Law 9: The Algebraic Group-Ring vs. Reduced $C^*$-Algebra Comparison Law

We now apply the functorial calculus to compare two foundational functors on discrete groups $\Gamma$:
$$
\Gamma \;\longmapsto\; R[\Gamma] \quad (\text{algebraic group ring}) \qquad \text{vs.} \qquad \Gamma \;\longmapsto\; C^*_r(\Gamma) \quad (\text{reduced group } C^*\text{-algebra}).
$$
The calculus predicts—and we now prove unconditionally—a **three-tier divergence**:
- **Tier 1 (Virtually cyclic groups):** Algebraic $R[\Gamma]$ is $\Sigma^0_1$-hard (for infinite $\Gamma$), whereas analytic $C^*_r(\Gamma)$ is **unconditionally decidable** for *every* finitely generated virtually cyclic group $\Gamma$ (including non-abelian extensions such as $D_\infty = \mathbb{Z} \rtimes \mathbb{Z}/2$)!
- **Tier 2 (Rank-$\ge 2$ virtual-centralizer groups):** Both $R[\Gamma]$ and $C^*_r(\Gamma)$ converge to **unconditional $\Sigma^0_1$-hardness**.
- **Tier 3 (Non-abelian rank-$1$ / hyperbolic groups):** Algebraic $R[\Gamma]$ stays **unconditionally $\Sigma^0_1$-hard** with a single constant, whereas every single-element analytic centralizer in $C^*_r(\Gamma)$ collapses into the decidable virtually-cyclic tier!

### 3.1 Tier 1: The Rank-$1$ Virtually-Cyclic Divergence

#### Theorem 9A (The Virtually-Cyclic Algebraic-vs.-Analytic Divergence — `[UNCONDITIONAL]`)

1. **(Algebraic Group Rings — $\Sigma^0_1$-Hard for Every Infinite Virtually Cyclic $\Gamma$):** Let $\Gamma$ be **any** infinite virtually cyclic group, let $R$ be **any** commutative unital ring with $R \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$, and let $H = \langle s \rangle \trianglelefteq \Gamma$ be a finite-index normal infinite cyclic subgroup with $\Gamma_0 := C_\Gamma(s)$ generated by a finite tuple $\mathbf{h} = (h_1, \dots, h_r)$ (with $h_1 = s$). Then
   $$
   \mathrm{Eq}(R[\Gamma];\, \mathbf{h}) \quad \text{is unconditionally } \Sigma^0_1\text{-hard}
   $$
   (uniformly in $R$; and $\Sigma^0_1$-complete for $R \in \{\mathbb{Z}, \mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$).
2. **(Reduced Group $C^*$-Algebras — Unconditionally DECIDABLE for ALL Finitely Generated Virtually Cyclic $\Gamma$):** Let $\Gamma$ be **any** finitely generated virtually cyclic group (finite or infinite, abelian or non-abelian—including $\mathbb{Z}$, $\mathbb{Z} \times F$, and the infinite dihedral group $D_\infty = \mathbb{Z} \rtimes \mathbb{Z}/2$), and let $S \subset \Gamma$ be any finite subset. Then the $*$-polynomial equation problem
   $$
   \mathrm{Eq}^*\big(C^*_r(\Gamma);\, \{\delta_\gamma\}_{\gamma \in S}\big) \quad \text{is unconditionally DECIDABLE!}
   $$

**Proof.**
**(1) (Algebraic $\Sigma^0_1$-hardness):** Since $H = \langle s \rangle \trianglelefteq \Gamma$ is normal of finite index, $\Gamma$ acts on $H$ by conjugation through $\mathrm{Aut}(\mathbb{Z}) = \{\pm 1\}$, so $\Gamma_0 := C_\Gamma(s)$ has index $1$ or $2$ in $\Gamma$. We first show that the centralizer $C := C_{R[\Gamma]}(\mathbf{h}) \subseteq C_{R[\Gamma]}(s)$ lies inside $R[\Gamma_0]$: for any $a = \sum_{\gamma \in \Gamma} c_\gamma \gamma \in C_{R[\Gamma]}(s)$, $s a s^{-1} = a$ implies that $c_\gamma$ is constant on each $s$-conjugacy class. For any $\gamma \in \Gamma \setminus \Gamma_0$, $\gamma^{-1} s \gamma = s^{-1}$ gives $s \gamma s^{-1} = s^2 \gamma$, so the $s$-conjugacy class $\{s^{2k} \gamma : k \in \mathbb{Z}\}$ is **infinite**; since $a$ has finite support, $c_\gamma = 0$. Hence $C \subseteq R[\Gamma_0]$, and in fact $C = Z(R[\Gamma_0])$ contains $R[s, s^{-1}]$.

Because $H = \langle s \rangle \subseteq Z(\Gamma_0)$ has finite index $m := [\Gamma_0 : H] < \infty$, the classical **transfer homomorphism** $\operatorname{Ver} : \Gamma_0 \to H = \langle s \rangle$ (writing $g t_j = t_{\sigma_g(j)} h_j(g)$ on coset representatives of $H$ in $\Gamma_0$ and setting $\operatorname{Ver}(g) := \prod_{j=1}^m h_j(g)$) is a group homomorphism satisfying $\operatorname{Ver}(s) = s^m$. Identifying $H \cong \langle u \rangle \cong \mathbb{Z}$, $\operatorname{Ver}$ induces a unital $R$-algebra homomorphism $\pi : R[\Gamma_0] \to R[u, u^{-1}]$ sending $s \mapsto u^m$. This forms the sandwich
$$
R[s, s^{-1}] \;\hookrightarrow\; C_{R[\Gamma]}(\mathbf{h}) \;\subseteq\; R[\Gamma_0] \;\xrightarrow{\;\pi\;}\; R[u, u^{-1}] \qquad (s \mapsto u^m).
$$
Given a finite Diophantine system $G = \{P_1 = \dots = P_q = 0\}$ over $\mathbb{Z}$ in $d$ unknowns, form the system $\mathcal{L}_G(\mathbf{h})$ in $R[\Gamma]$ requiring all unknowns $(u_j, \tilde{u}_j, w_j)_{1 \le j \le d}$, $(H_i)_{1 \le i \le q}$ to commute with $\mathbf{h}$ (pinning them to $C_{R[\Gamma]}(\mathbf{h})$) and satisfy:
$$
u_j \tilde{u}_j = 1, \qquad u_j - 1 = (s - 1) w_j, \qquad P_i(w_1, \dots, w_d) = (s - 1) H_i. \tag{9.1}
$$
- *Completeness:* Any solution $(n_1, \dots, n_d) \in \mathbb{Z}^d$ of $G$ solves (9.1) in $\mathbb{Z}[s, s^{-1}] \subseteq C_{R[\Gamma]}(\mathbf{h})$ via $u_j = s^{n_j}$, $\tilde{u}_j = s^{-n_j}$, $w_j = (s^{n_j} - 1)/(s - 1)$.
- *Soundness:* Pick a prime $\mathfrak{p} \subset R$ with $\mathrm{char}(R/\mathfrak{p}) = 0$, set $K := \overline{\mathrm{Frac}(R/\mathfrak{p})}$, and apply $R[\Gamma_0] \xrightarrow{\pi} R[u, u^{-1}] \to K[u, u^{-1}]$. Every unit $\bar{u}_j \in K[u, u^{-1}]^\times$ has the form $\bar{u}_j = \alpha_j u^{r_j}$ ($\alpha_j \in K^\times, r_j \in \mathbb{Z}$), and $\alpha_j u^{r_j} - 1 = (u^m - 1) \bar{w}_j$. Evaluating at $u = 1$ gives $\alpha_j = 1$; evaluating at a primitive $m$-th root of unity $\zeta_m \in K^\times$ gives $\zeta_m^{r_j} = 1$, forcing $m \mid r_j$. Writing $r_j = m n_j$ ($n_j \in \mathbb{Z}$) gives $\bar{w}_j = (u^{m n_j} - 1)/(u^m - 1)$, so $\bar{w}_j(1) = n_j \in \mathbb{Z}$. Evaluating $P_i(\bar{\mathbf{w}}) = (u^m - 1) \bar{H}_i$ at $u = 1$ yields $P_i(n_1, \dots, n_d) = 0$ in $K$, hence in $\mathbb{Z}$. Thus $\Sigma^0_1$-hardness follows from Matiyasevich's theorem.

**(2) (Analytic $C^*_r(\Gamma)$ decidability):** If $\Gamma$ is finite, $C^*_r(\Gamma) = \mathbb{C}[\Gamma]$ is finite-dimensional, so $\mathrm{Eq}^*$ reduces to $\mathrm{H10}(\mathbb{R})$ (decidable by Tarski–Seidenberg). Assume now that $\Gamma$ is infinite virtually cyclic, and let $H = \langle s \rangle \trianglelefteq \Gamma$ be a finite-index normal infinite cyclic subgroup of index $N := [\Gamma : H] < \infty$, with left coset representatives $t_1, \dots, t_N \in \Gamma$ ($t_1 = 1$), conjugation signs $\varepsilon_i \in \{+1, -1\}$ ($t_i s t_i^{-1} = s^{\varepsilon_i}$), cocycle $t_i t_j = s^{c(i, j)} t_{i \cdot j}$, and inverses $t_j^{-1} = s^{d_j} t_{j'}$ ($c(i, j), d_j \in \mathbb{Z}$).

*Step 1 (Coset Decomposition of $C^*_r(\Gamma)$):* Let $E_H : C^*_r(\Gamma) \to C^*_r(H) \cong C(S^1, \mathbb{C})$ be the canonical bounded faithful conditional expectation (mapping $\delta_s \mapsto z \in C(S^1, \mathbb{C})$). The bounded linear map $a \mapsto \sum_{j=1}^N E_H(a \delta_{t_j}^{-1}) \delta_{t_j}$ equals the identity on the dense $*$-subalgebra $\mathbb{C}[\Gamma]$, hence on all of $C^*_r(\Gamma)$; uniqueness follows by applying $E_H(\cdot\, \delta_{t_k}^{-1})$. Thus every $a \in C^*_r(\Gamma)$ is uniquely represented by an $N$-tuple $(f_1, \dots, f_N) \in C(S^1, \mathbb{C})^N$ ($a = \sum_{j=1}^N f_j(z) \delta_{t_j}$), with operations:
$$
\left(\sum_i f_i(z) \delta_{t_i}\right)\!\left(\sum_j g_j(z) \delta_{t_j}\right) \;=\; \sum_{i, j} f_i(z)\, g_j(z^{\varepsilon_i})\, z^{c(i, j)}\, \delta_{t_{i \cdot j}},
\qquad
\left(\sum_j f_j(z) \delta_{t_j}\right)^* \;=\; \sum_j \overline{f_j}(z^{\varepsilon_j})\, z^{d_j}\, \delta_{t_{j'}}.
$$

*Step 2 (Semicircle Folding $S^1 \to [-1, 1]$):* For each $f \in C(S^1, \mathbb{C})$, define $f_+(x) := f(x + i\sqrt{1 - x^2})$ and $f_-(x) := f(x - i\sqrt{1 - x^2})$ for $x \in [-1, 1]$. Because $S^1$ is the union of the upper and lower semicircles meeting at $\{\pm 1\}$, the map $f \mapsto (f_+, f_-)$ is a $*$-algebra isomorphism
$$
C(S^1, \mathbb{C}) \;\xrightarrow{\;\sim\;}\; \Big\{(f_+, f_-) \in C([-1, 1], \mathbb{C})^2 \;:\; f_+(1) = f_-(1) \;\land\; f_+(-1) = f_-(-1)\Big\}.
$$
Crucially, under this isomorphism:
- the nonlocal reflection $f(z) \mapsto f(z^{-1}) = f(\bar{z})$ (whenever $\varepsilon_i = -1$) becomes the **purely pointwise coordinate swap** $(f_+, f_-) \mapsto (f_-, f_+)$;
- multiplication by $z^{\pm 1}$ becomes pointwise multiplication by $(x + i\sqrt{1 - x^2})^{\pm 1}$ on the $+$-component and $(x - i\sqrt{1 - x^2})^{\pm 1}$ on the $-$-component.

Separating real and imaginary parts of each $(f_{j,+}, f_{j,-})$ replaces each unknown in $C^*_r(\Gamma)$ by $4N$ real continuous functions on $[-1, 1]$, converting any finite $*$-polynomial system in $(C^*_r(\Gamma); \{\delta_\gamma\}_{\gamma \in S})$ into the existence of a continuous section $u \in C([-1, 1], \mathbb{R})^M$ of a computable **semialgebraic** fibered set
$$
V \;:=\; \big\{(x, v) \in [-1, 1] \times \mathbb{R}^M : \exists y \ge 0,\; y^2 = 1 - x^2 \;\land\; \Phi(x, y, v) = 0\big\}
$$
satisfying the explicit linear endpoint boundary conditions $u(-1) \in L$ and $u(1) \in L$ (where $L := \{v \in \mathbb{R}^M : f_{j,+} = f_{j,-}\ \forall j\}$).

*Step 3 (Boundary-Constrained CAD + Hardt + Curve Selection):* Compute Collins's Cylindrical Algebraic Decomposition of $[-1, 1]$ adapted to $\pi : V \to [-1, 1]$, partitioning $[-1, 1]$ into real algebraic nodes $-1 = t_0 < t_1 < \dots < t_R = 1$ and open intervals $I_r = (t_{r-1}, t_r)$ over which $\pi^{-1}(I_r)$ splits into finitely many semialgebraically trivial fiber bundles $K_{r, 1}, \dots, K_{r, k_r}$ with path-connected fibers (Hardt's triviality theorem). By the exact same argument as Theorem 6B(2) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md), a continuous section $u : [-1, 1] \to V$ with $u(-1), u(1) \in L$ exists **if and only if** there exists a tuple $(\alpha_1, \dots, \alpha_R)$ satisfying:
1. $\overline{K_{1, \alpha_1}} \cap \pi^{-1}(-1) \cap L \neq \emptyset$ and $\overline{K_{R, \alpha_R}} \cap \pi^{-1}(1) \cap L \neq \emptyset$; and
2. $\overline{K_{r, \alpha_r}} \cap \overline{K_{r+1, \alpha_{r+1}}} \cap \pi^{-1}(t_r) \neq \emptyset$ for all $1 \le r \le R - 1$.

Each condition is a computable first-order $\mathrm{RCF}$ sentence decidable by Tarski–Seidenberg quantifier elimination, and testing all finitely many tuples $(\alpha_1, \dots, \alpha_R)$ unconditionally decides $\mathrm{Eq}^*(C^*_r(\Gamma); \{\delta_\gamma\}_{\gamma \in S})$. $\blacksquare$

---

### 3.2 Tiers 2 & 3: Rank-$\ge 2$ Convergence and the Non-Abelian Rank-$1$ Gap

#### Theorem 9B (Rank-$\ge 2$ Convergence & Non-Abelian Rank-$1$ Gap — `[UNCONDITIONAL]`)

Let $R$ be any commutative unital ring with $R \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$.

1. **(Tier 2 — Rank-$\ge 2$ Convergence):** Let $\Gamma$ be any discrete group containing a finitely generated abelian subgroup $H = \langle u_1, \dots, u_r \rangle$ of torsion-free rank $\ge 2$ whose virtual centralizer $K := \{g \in \Gamma : [H : C_H(g)] < \infty\}$ is amenable with $\mathrm{rk}_{\mathbb{Z}}\,\mathrm{im}(H \to K^{\mathrm{ab}}) \ge 2$ (in particular, all six GGT families of Theorem 3.2 in [w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md](w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md): $\mathbb{Z}^d$ ($d \ge 2$), $\mathrm{Mod}(\Sigma_g)$ ($g \ge 2$), $B_n, PB_n$ ($n \ge 3$), $\mathrm{Aut}(F_n)$ ($n \ge 2$), $\mathrm{Out}(F_n)$ ($n \ge 3$), all RAAGs with $E \neq \emptyset$, $\mathrm{Sp}_{2g}(\mathbb{Z})$ ($g \ge 2$), $\mathrm{SL}_d(\mathcal{O}_L)$ ($d \ge 3$ or $[L:\mathbb{Q}] \ge 2$), and all cusped hyperbolic $n$-manifolds ($n \ge 3$) / hyperbolic knot complements). Then **both** the algebraic group ring and the reduced group $C^*$-algebra are unconditionally $\Sigma^0_1$-hard:
   $$
   \mathrm{Eq}(R[\Gamma];\, u_1, \dots, u_r) \;\ge_m\; \Sigma^0_1\text{-hard}
   \qquad \text{AND} \qquad
   \mathrm{Eq}^*(C^*_r(\Gamma);\, \delta_{u_1}, \dots, \delta_{u_r}) \;\ge_m\; \Sigma^0_1\text{-hard}.
   $$
2. **(Tier 3 — Non-Abelian Rank-$1$ Algebraic-vs.-Analytic Gap):** Let $\Gamma$ be **any** discrete group containing an element $g \in \Gamma$ of infinite order whose virtual centralizer $K_g := \{h \in \Gamma : [\langle g \rangle : C_{\langle g \rangle}(h)] < \infty\}$ is **virtually cyclic** (this includes every free group $F_n$ ($n \ge 2$), $\mathrm{SL}_2(\mathbb{Z})$ via any hyperbolic element such as $\left(\begin{smallmatrix} 2 & 1 \\ 1 & 1 \end{smallmatrix}\right)$, and **every** non-elementary Gromov-hyperbolic group, including all closed surface groups $\pi_1(\Sigma_g)$ ($g \ge 2$)). Then:
   - **(Algebraic — Single-Constant $\Sigma^0_1$-Hardness):** $\mathrm{Eq}(R[\Gamma];\, g)$ is **unconditionally $\Sigma^0_1$-hard** (with only the single constant $g$!).
   - **(Analytic — Centralizer Collapse to Decidable Tier 1):** By contrast, in $C^*_r(\Gamma)$, the centralizer $\{\lambda(g)\}'_{C^*_r(\Gamma)}$ is contained in $C^*_r(K_g)$, whose $*$-equational theory $\mathrm{Eq}^*(C^*_r(K_g); \delta_g)$ is **unconditionally DECIDABLE** by Theorem 9A(2)!

**Proof.**
**(1):** Analytic $\Sigma^0_1$-hardness of $\mathrm{Eq}^*(C^*_r(\Gamma); \delta_{u_1}, \dots, \delta_{u_r})$ is Theorem 3.1 of [w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md](w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md). On the algebraic side, every $a \in C_{R[\Gamma]}(u_1, \dots, u_r)$ has finite support invariant under $H$-conjugation, so its support lies in $K$, giving $R[H] \subseteq C_{R[\Gamma]}(u_1, \dots, u_r) \subseteq R[K]$. Since $\mathrm{im}(H \to K^{\mathrm{ab}})$ has torsion-free rank $\ge 2$, choose an element $v \in H$ (an explicit word in $u_1^{\pm 1}, \dots, u_r^{\pm 1}$) and a homomorphism $\chi : K^{\mathrm{ab}} \twoheadrightarrow \langle u \rangle \cong \mathbb{Z}$ with $\chi(\bar{v}) = u^m$ ($m \ge 1$). Composing $C_{R[\Gamma]}(u_1, \dots, u_r) \subseteq R[K] \twoheadrightarrow R[K^{\mathrm{ab}}] \xrightarrow{\chi} R[u, u^{-1}]$ gives the exact Laurent-unit sandwich (9.1) with $s = v$, proving unconditional $\Sigma^0_1$-hardness of $\mathrm{Eq}(R[\Gamma]; u_1, \dots, u_r)$.

**(2):** Every $a \in C_{R[\Gamma]}(g)$ has finite support invariant under $g$-conjugation, hence lies in $R[K_g]$. Since $K_g$ is virtually cyclic containing $\langle g \rangle$, let $K_g^0 := C_{K_g}(g)$ (of index $1$ or $2$ in $K_g$). As in Theorem 9A(1), every $h \in K_g \setminus K_g^0$ has infinite $g$-conjugacy class $\{g^{2k} h : k \in \mathbb{Z}\}$ (since $g$ is of infinite order and $h^{-1} g h = g^{-1}$), so $C_{R[\Gamma]}(g) \subseteq R[K_g^0]$. Applying the transfer homomorphism $\operatorname{Ver} : K_g^0 \to \langle g \rangle$ ($\operatorname{Ver}(g) = g^{[K_g^0 : \langle g \rangle]}$) gives the sandwich $R[g, g^{-1}] \hookrightarrow C_{R[\Gamma]}(g) \subseteq R[K_g^0] \to R[u, u^{-1}]$, proving unconditional $\Sigma^0_1$-hardness of $\mathrm{Eq}(R[\Gamma]; g)$. On the analytic side, the $\ell^2(\Gamma)$ conjugacy-class argument of Theorem 3.1 in [w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md](w2_04_complete_sobolev_p_dichotomy_and_ggt_cstar.md) gives $\{\lambda(g)\}'_{C^*_r(\Gamma)} \subseteq C^*_r(K_g)$, and $\mathrm{Eq}^*(C^*_r(K_g); \delta_g)$ is unconditionally decidable by Theorem 9A(2). $\blacksquare$

---

## 4. Adversarial Self-Audit & Kill Log

Every draft theorem in this monograph was actively attacked before acceptance. Five sharp naive claims were killed and converted into the unconditional theorems above:

| # | Killed Naive Claim | Exact Counterexample / Flaw | Unconditional Repair |
| :--- | :--- | :--- | :--- |
| **1** | *"Formal deformation quantization $R \rightsquigarrow (R[[\hbar]], \star)$ behaves like the Weyl algebra $A_1(K)$ and jumps constant-free $\mathrm{Eq}$ from decidable to $\Sigma^0_1$-hard."* | **Augmentation survives at $\hbar = 0$:** $K[\mathbf{x}, \mathbf{y}][[\hbar]]_\star \xrightarrow{\hbar=0} K[\mathbf{x}, \mathbf{y}] \xrightarrow{\mathbf{x}=\mathbf{y}=0} K$ is a unital ring retraction, so constant-free $\mathrm{Eq}(K[\mathbf{x}, \mathbf{y}][[\hbar]]_\star) \equiv_p \mathrm{H10}(K)$ **stays decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$! | **Theorem 7B(4):** Proved both halves—constant-free decidability vs. the **Single-Constant $\hbar$-Jump** ($\mathrm{Eq}(S[\mathbf{x}, \mathbf{y}][[\hbar]]_\star; \hbar)$ is $\Sigma^0_1$-hard for all $n \ge 1$ with zero coordinate constants and zero Jacobian Conjecture!). |
| **2** | *"Classical Morita equivalence $A \sim_{\mathrm{Mor}} B$ (and derived equivalence $D^b(A) \simeq D^b(B)$) preserves constant-free equational decidability $\mathrm{Eq}(A)$."* | **Explicit counterexample:** $A = K \times A_1(K)$ and $B = M_2(K) \times A_1(K)$ are classically Morita equivalent (and derived equivalent, with identical $Z$ and $HH^*$), yet constant-free $\mathrm{Eq}(A) = \mathrm{H10}(K)$ is **decidable** while constant-free $\mathrm{Eq}(B)$ is **$\Sigma^0_1$-complete**! | **Theorems 8A & 8B:** Proved exact $\equiv_p$-invariance of the **finite-constant** existential spectrum under classical Morita equivalence, and turned the counterexample into the sharp constant-free separation Theorem 8B. |
| **3** | *"Passing to an arbitrary idempotent corner $e A e$ preserves the finite-constant existential degree $\deg_\exists$."* | In $A = K \times A_1(K)$, the non-full corner $e = (1, 0)$ collapses $\Sigma^0_1$-complete $\mathrm{Eq}(A; e')$ to decidable $K$, while $e' = (0, 1)$ jumps constant-free decidable $A$ to $\Sigma^0_1$-complete $A_1(K)$. | **Theorem 8A:** Isolated **fullness** ($M_n(A) e M_n(A) = M_n(A)$) as the exact hypothesis yielding the explicit dual corner isomorphism $A \cong f M_k(B) f$. |
| **4** | *"In $C^*_r(D_\infty)$ ($D_\infty = \mathbb{Z} \rtimes \mathbb{Z}/2$), the reflection $f(z) \mapsto f(\bar{z})$ creates nonlocal functional equations on $S^1$ that escape 1D CAD decidability."* | **Semicircle folding eliminates nonlocality:** Mapping $f \mapsto (f_+, f_-)$ on $[-1, 1]$ ($f_\pm(x) = f(x \pm i\sqrt{1 - x^2})$) converts reflection into the **purely pointwise swap** $(f_+, f_-) \mapsto (f_-, f_+)$ with linear endpoint matching $f_+(\pm 1) = f_-(\pm 1)$. | **Theorem 9A(2):** Proved unconditional decidability of $\mathrm{Eq}^*(C^*_r(\Gamma); \mathbf{g})$ for **every** finitely generated virtually cyclic group $\Gamma$! |
| **5** | *"In a formal star-product $(R[[\hbar]], \star)$, every solution of $S(\mathbf{x}; \mathbf{c}) = 0$ in $R$ lifts to an exact solution of $S_\star(\mathbf{X}; \mathbf{c}) = 0$."* | **Poisson obstruction:** Even the tautological commutative identity $x y - y x = 0$ fails to lift to $[X, Y]_\star = 0$ whenever $\{x_0, y_0\} \neq 0$. | **Theorem 7B(1)–(3):** Separated exact lifting (obstructed by $\{\cdot, \cdot\}$) from modulo-$\hbar$ relaxation (unconditionally sound and complete, and upgrading to full Poisson-algebra interpretability!). |

---

## 5. Next Frontiers of the Functorial Calculus (Laws 10+)

1. **Law 10 — The Non-Abelian Rank-$1$ $C^*$-Algebra Frontier ($C^*_r(F_2)$ and $C^*_r(\mathrm{SL}_2(\mathbb{Z}))$):** Theorem 9B(2) proves that every single-element centralizer in $C^*_r(F_2)$ or $C^*_r(\mathrm{SL}_2(\mathbb{Z}))$ collapses into the decidable virtually-cyclic tier of Theorem 9A(2), while algebraic $R[F_2]$ is unconditionally $\Sigma^0_1$-hard. Determining $\deg_\exists^*(C^*_r(F_2); \delta_a, \delta_b)$—via non-abelian $K$-theory / free-group von Neumann-vs.-$C^*$ rigidity or a genuinely non-MASA obstruction—is the sharpest open problem in the group-$C^*$ comparison law.
2. **Derived Equivalence Beyond Azumaya & Finite-Dimensional Algebras (Finite-Constant Derived Invariance):** Theorem 8B shows that *constant-free* $\mathrm{Eq}$ fails derived invariance, while Theorem 8C proves *finite-constant* derived invariance for Azumaya and finite-dimensional algebras. Does derived equivalence $D^b(A) \simeq_k D^b(B)$ preserve the *finite-constant* existential spectrum $\mathrm{Spec}_\exists^{\mathrm{fin}}$ for *all* Noetherian $k$-algebras, or can a non-Morita Rickard tilting complex separate $\mathrm{Spec}_\exists^{\mathrm{fin}}(A)$ from $\mathrm{Spec}_\exists^{\mathrm{fin}}(B)$?
3. **Hopf-Algebra & Quantum-Group Deformation Law ($U(\mathfrak{g}) \rightsquigarrow U_q(\mathfrak{g})$ and $\mathcal{O}(G) \rightsquigarrow \mathcal{O}_q(G)$):** Extend Law 7 from Weyl algebras and quantum tori to Drinfeld–Jimbo quantized enveloping algebras $U_q(\mathfrak{g})$ and quantized coordinate rings $\mathcal{O}_q(G)$—testing how the Hopf counit $\varepsilon : U_q(\mathfrak{g}) \twoheadrightarrow K$ preserves constant-free decidability (as in $U(\mathfrak{g})$), while root-of-unity Frobenius centers $Z_0(U_\zeta(\mathfrak{g}))$ lock $\mathrm{Spec}_\exists$ via Theorem 7A!
