# Unconditional 4-Dimensional Hyperkähler $\mathrm{K3}^{[2]}$ Birational Decidability, the Non-Minimal Surface Split, and Exact Obstructions to Global Connected $\mathrm{QGr}$ Nilpotency

## Abstract

Building on [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorems 1–9), [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) (Theorems 10–15), [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md) (Theorems 16–20), [w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md](w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md) (Theorems 21–24), and [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md) (Theorems 25–27), we establish three landmark results—including our first **100% unconditional 4-dimensional birational decidability theorem** and an **unconditional non-minimal isomorphism/derived-equivalence theorem for arbitrary iterated blow-ups of Abelian surfaces and Abelian varieties**:

1. **Unconditional 4-Dimensional Hyperkähler $\mathrm{K3}^{[2]}$ Birational Decidability (Theorem 28 — UNCONDITIONAL):**
   - Combining **André (1996)** and **Moonen (2017)** (unconditional Tate conjecture $T^1(X_k, \ell)$ for divisors on every smooth projective $\mathrm{K3}^{[2]}$-type fourfold over every number field $k$), **Madore–Orgogozo (2015)** + Minkowski's torsion-free congruence kernel (unconditional computability of the Néron–Severi splitting field $k_3/\mathbb{Q}$ and decreasing $\ell$-adic upper bounds $u_n \to \rho(X_{\overline{\mathbb{Q}}})$), the **exact polarized Fujiki relation** ($c_X = 3$), Kodaira vanishing + Huybrechts–Riemann–Roch saturation, and **Theorem 27(2)** (which eliminated hypothesis (H2) and all flopping walls completely), we prove that **birational equivalence $X_K \sim_{\mathrm{bir}} Y_K$ is 100% unconditionally decidable** over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$ for **all** smooth projective hyperkähler fourfolds $X, Y/\mathbb{Q}$ of $\mathrm{K3}^{[2]}$-type!
   - As immediate unconditional corollaries, we obtain:
     - **Hilbert squares of K3 surfaces** $S_{1, K}^{[2]} \sim_{\mathrm{bir}} S_{2, K}^{[2]}$ (with a fast direct algorithm via $\mathrm{Hilb}^2(\mathbb{P}^M) \cong \mathbb{P}_{\mathrm{Gr}(2, M+1)}(\mathrm{Sym}^2 \mathcal{U}^\vee)$, exact very ample polarization $H_{S^{[2]}} = 2 \widetilde{H}_S - \delta$, and Charles 2014 + Poonen–Testa–van Luijk 2015 for $\mathrm{NS}(S)$, bypassing Madore–Orgogozo entirely);
     - **Fano varieties of lines on smooth cubic fourfolds** $F(Y_1)_K \sim_{\mathrm{bir}} F(Y_2)_K$ ($Y_1, Y_2 \subset \mathbb{P}^5$); and
     - **Cross-family birationality** $S_K^{[2]} \sim_{\mathrm{bir}} F(Y)_K$ between Hilbert squares of K3 surfaces and Fano varieties of lines on cubic fourfolds.

2. **The Non-Minimal Surface Split: Arbitrary Iterated Blow-Ups of Abelian, Bielliptic, General-Type, and Finite-$\mathrm{Aut}$ K3/Enriques Surfaces (Theorem 29 & Corollary 29.1 — UNCONDITIONAL):**
   - Extending Theorem 25 from minimal models to **arbitrary non-minimal blow-ups** (including **iterated / infinitely near points**!) for $\kappa \ge 0$, where Bridgeland–Maciocia (2001) and Kawamata (2002, Theorem 1.6) give $D^b(X_K) \simeq_K D^b(Y_K) \iff X_K \cong_K Y_K$:
   - **Arbitrary Iterated Blow-Ups of ALL Abelian Surfaces (even with infinite $\mathrm{Aut}_{\mathrm{grp}}(A)$!) — UNCONDITIONAL:** Subtracting a basepoint eliminates translations; Good-Reduction Torsion Injection + Néron–Tate canonical height + an elementary Northcott height gap $c_0 > 0$ + Minkowski covolume bounds unconditionally compute the exact finitely generated $\mathrm{End}(A)$-module $M \cong \mathbb{Z}^m \oplus T$ spanned by the blow-up differences; a **Torsion-Splitting Congruence Miracle** ($N M \cap T = \{0\}$ for $N = |T|$) linearizes the congruence subgroup $\Gamma' \subset \mathrm{Aut}_{\mathrm{grp}}(A)$ on $M^{r-1}$; and Zariski's canonical M-matrix anti-ample exceptional ideal $I_i^{\mathrm{can}} \subset \mathcal{O}_{A, P_i}$ together with fractional-ideal principality and **Grunewald–Segal (1980, Theorem A)** decides the joint linear orbit problem for $\Gamma' \times (\mathcal{O}_{k'}^\times)^r$ unconditionally! The same proof extends to arbitrary blow-ups of **Abelian varieties of any dimension $g \ge 1$** along finite-colength subschemes (**Corollary 29.1**).
   - **ALL Blow-Ups of $\kappa = 2$ Surfaces, ALL Bielliptic Surfaces, and ALL Finite-$\mathrm{Aut}$ K3/Enriques Surfaces — UNCONDITIONAL:** For bielliptic surfaces, the Rank-$2$ Lattice Uniqueness Lemma proves that $\mathrm{Aut}(X_{\min})$ is always a computable $1$-dimensional finite-type algebraic group; for K3 and Enriques surfaces, $|\mathrm{Aut}(X_{\min})| < \infty$ is unconditionally detectable from $\mathrm{NS}(X_{\min})$ via Nikulin's finite-$\mathrm{Aut}$ classification.
   - **Exact Structural Wall:** Non-minimal blow-ups of **infinite-$\mathrm{Aut}$ K3 / Enriques surfaces**, where $\mathrm{Aut}(X_{\min})$ acts genuinely nonlinearly on $X_{\min}(\overline{\mathbb{Q}})$ (mirroring Coble's $W(E_r)$ action on rational surfaces of Theorem 20).

3. **Universal $\mathbb{P}^1$-Suspension & Exact Combinatorial Obstructions to Global Connected $\mathrm{QGr}$ Nilpotency (Lemma 30.1 & Theorem 30 — UNCONDITIONAL + CONDITIONAL):**
   - We prove the **Universal $\mathbb{P}^1$-Suspension Lemma (Lemma 30.1 — UNCONDITIONAL)**: for *every* connected $\mathbb{N}$-graded $R$-algebra $A$, $\widehat{A} = A[u, v]$ satisfies $\mathrm{End}_{\mathrm{QGr}(\widehat{A})}(\pi(\widehat{A})(-n)) \cong R$ and has **zero simple projective objects** over every field $K$ of every characteristic.
   - We isolate **two sharp unconditional combinatorial barriers** blocking a naive self-contained proof of global connected nilpotency $\mathrm{QGr}(B_M) = 0$ and abstract connected $\mathrm{QGr}(A) \simeq_K \mathrm{QGr}(B)$:
     - the **Pure-Tape Subword Barrier (Theorem 30(1))**, showing that even Kari–Ollinger's uniformly mortal reversible Turing machines fail left-prefix coupling $s L$; and
     - the **Aperiodic-Nilsemigroup Equivalence Barrier (Theorem 30(2))**, proving that any periodicity-preserving homogeneous-semigroup reduction from Berger's Wang-tiling problem to global nilpotency necessarily constructs an **infinite finitely presented homogeneous nilsemigroup** on every aperiodic tile set (explaining its exact Shevrin–Sapir / Ivanov-Pogodaev–Kanel-Belov depth).
   - Conditionally on the **Global Connected Nilpotency Hypothesis (GCN)**, we show that **abstract** $R$-linear equivalence $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ is $\Sigma^0_1$-complete over every field $K$ of every characteristic, both for $\mathrm{QGr}(A) = 0$ and among non-nilpotent connected algebras via $\mathrm{QGr}(B_M \sqcap K[s]) \simeq_K \mathrm{Mod}(K)$ (**Theorem 30(3)**).

---

## 1. Unconditional 4-Dimensional Hyperkähler $\mathrm{K3}^{[2]}$ Birational Decidability

In Theorem 27(2) of [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md), we eliminated hypothesis (H2) and all flopping walls completely for $\mathrm{K3}^{[2]}$-type fourfolds, reducing birational equivalence $X_K \sim_{\mathrm{bir}} Y_K$ to hypothesis **(H1)** alone (effective computation of $(L = \mathrm{NS}(X_{\overline{\mathbb{Q}}}), q_X|_L, H_X)$ with explicit divisor representatives). We now prove that **(H1) holds 100% unconditionally for every smooth projective hyperkähler fourfold of $\mathrm{K3}^{[2]}$-type over $\mathbb{Q}$**—yielding our first **unconditional 4-dimensional birational equivalence decidability theorem**.

#### Theorem 28 (Unconditional 4-Dimensional Hyperkähler $\mathrm{K3}^{[2]}$ Birational Decidability — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$.

1. **(General $\mathrm{K3}^{[2]}$-Type Fourfolds — UNCONDITIONAL):** Let $X, Y \subset \mathbb{P}^N$ be smooth projective hyperkähler fourfolds over $\mathbb{Q}$ of **$\mathrm{K3}^{[2]}$-type**, presented by homogeneous defining ideals over $\mathbb{Q}$. Then:
   - Hypothesis **(H1)** holds **unconditionally**: the Néron–Severi lattice $L = \mathrm{NS}(X_{\overline{\mathbb{Q}}}) = \mathrm{Pic}(X_{\overline{\mathbb{Q}}})$, the Beauville–Bogomolov–Fujiki (BBF) quadratic form $q_X|_L$, the hyperplane class $H_X \in L$, and explicit divisor representatives for a $\mathbb{Z}$-basis of $L$ are **unconditionally computable**.
   - Consequently, **birational equivalence** $X_K \sim_{\mathrm{bir}} Y_K$ is **100% unconditionally decidable**.

2. **(Hilbert Squares of K3 Surfaces — UNCONDITIONAL, Direct Fast Algorithm):** Given smooth projective K3 surfaces $S_1, S_2 \subset \mathbb{P}^M$ over $\mathbb{Q}$, birational equivalence
   $$
   S_{1, K}^{[2]} \;\sim_{\mathrm{bir}}\; S_{2, K}^{[2]}
   $$
   is **100% unconditionally decidable** (without invoking étale cohomology computation on fourfolds), using the explicit $\mathbb{P}^2$-bundle presentation $S^{[2]} \subset \mathrm{Hilb}^2(\mathbb{P}^M) \cong \mathbb{P}_{\mathrm{Gr}(2, M+1)}(\mathrm{Sym}^2 \mathcal{U}^\vee)$, the exact very ample polarization $H_{S^{[2]}} = 2 \widetilde{H}_S - \delta \in \mathrm{NS}(S_{\overline{\mathbb{Q}}}) \oplus^\perp \mathbb{Z}\delta$, and Charles (2014) + Poonen–Testa–van Luijk (2015) for $\mathrm{NS}(S_{\overline{\mathbb{Q}}})$.

3. **(Fano Varieties of Lines on Cubic Fourfolds & Cross-Family Birationality — UNCONDITIONAL):** Given smooth cubic fourfolds $Y_1, Y_2 \subset \mathbb{P}^5$ and a smooth projective K3 surface $S \subset \mathbb{P}^M$ over $\mathbb{Q}$, both
   $$
   F(Y_1)_K \;\sim_{\mathrm{bir}}\; F(Y_2)_K
   \qquad\text{and}\qquad
   S_K^{[2]} \;\sim_{\mathrm{bir}}\; F(Y_1)_K
   $$
   are **100% unconditionally decidable**.

> **Genuine 4-Dimensional Non-Triviality.** By Oguiso (2002), Ploog (2007), Hassett–Tschinkel (2010), and Bayer–Macrì (2014), there exist non-isomorphic K3 surfaces $S_1 \not\cong S_2$ with $S_1^{[2]} \sim_{\mathrm{bir}} S_2^{[2]}$, and even pairs with $S_1^{[2]} \sim_{\mathrm{bir}} S_2^{[2]}$ via Mukai flops of Lagrangian $\mathbb{P}^2$'s while $S_1^{[2]} \not\cong S_2^{[2]}$. Likewise, $S^{[2]} \sim_{\mathrm{bir}} F(Y)$ detects birationality across distinct moduli families of $\mathrm{K3}^{[2]}$-type fourfolds.

#### Proof

##### Part 1: Unconditional Verification of (H1) for Arbitrary $\mathrm{K3}^{[2]}$-Type Fourfolds

Let $X \subset \mathbb{P}^N$ be a smooth projective fourfold over $\mathbb{Q}$ of $\mathrm{K3}^{[2]}$-type, with hyperplane class $H_X = \mathcal{O}_X(1)$. Because $X$ is of $\mathrm{K3}^{[2]}$-type, $H^2(X_{\mathbb{C}}, \mathbb{Z}) \cong \Lambda_2 = U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus \langle -2 \rangle$ is torsion-free of rank $b_2 = 23$, $q(X) = h^1(X, \mathcal{O}_X) = 0$, $K_X \cong \mathcal{O}_X$, and $\mathrm{Pic}(X_{\overline{\mathbb{Q}}}) = \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ is a torsion-free saturated subgroup of $H^2(X_{\mathbb{C}}, \mathbb{Z})$.

- **Step 1 (Exact algebraic formula for the BBF quadratic form $q_X$ via the Fujiki relation):**
  Every $\mathrm{K3}^{[2]}$-type fourfold has Fujiki constant $c_X = 3$, i.e., $\int_X D^4 = 3\, q_X(D)^2$ for all $D \in H^2(X_{\mathbb{C}}, \mathbb{Z})$. Since $H_X$ is ample, $q_X(H_X) > 0$, so
  $$
  q_X(H_X) \;=\; +\sqrt{\frac{1}{3} \int_X H_X^4} \;\in\; \mathbb{Z}_{> 0}
  $$
  is unconditionally computable from the Hilbert polynomial of $X \subset \mathbb{P}^N$. Polarizing $\int_X (t H_X + x D_1 + y D_2)^4 = 3\, q_X(t H_X + x D_1 + y D_2)^2$ in $t^3 x$ and $t^2 x y$ yields the exact identities
  $$
  \int_X H_X^3 \cdot D \;=\; 3\, q_X(H_X)\, q_X(H_X, D), \qquad
  \int_X H_X^2 \cdot D_1 \cdot D_2 \;=\; q_X(H_X)\, q_X(D_1, D_2) + 2\, q_X(H_X, D_1)\, q_X(H_X, D_2).
  $$
  Hence, for any explicit divisors $D_1, D_2$ on $X_{\overline{\mathbb{Q}}}$,
  $$
  q_X(H_X, D_i) \;=\; \frac{\int_X H_X^3 \cdot D_i}{3\, q_X(H_X)}, \qquad
  q_X(D_1, D_2) \;=\; \frac{\int_X H_X^2 \cdot D_1 \cdot D_2 - 2\, q_X(H_X, D_1)\, q_X(H_X, D_2)}{q_X(H_X)}
  $$
  are unconditionally computable from algebraic degree-$4$ intersection numbers on $X$. By the Hodge Index Theorem for $q_X$, the restriction $q_X|_{\mathrm{NS}(X_{\overline{\mathbb{Q}}})}$ is nondegenerate of signature $(1, \rho - 1)$, so the rank of any divisor sublattice $L_0 \subseteq \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ equals the rank of its $q_X$-Gram matrix.

- **Step 2 (Unconditional computation of the Néron–Severi splitting field $k_3/\mathbb{Q}$ and decreasing upper bounds $u_n \to \rho(X_{\overline{\mathbb{Q}}})$):**
  By **Madore–Orgogozo (2015, *J. Inst. Math. Jussieu* 14, Theorem 0.1)**, for every prime $\ell$ and integer $n \ge 1$, the finite $G_{\mathbb{Q}}$-module $H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_{\ell^n})$ (together with its splitting field and explicit Galois action) is unconditionally computable.
  Let $k_3 / \mathbb{Q}$ be the computable splitting field of $H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_3)$. Since $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ is torsion-free and saturated in $H^2(X_{\mathbb{C}}, \mathbb{Z})$, the natural map $\mathrm{NS}(X_{\overline{\mathbb{Q}}})/3\mathrm{NS}(X_{\overline{\mathbb{Q}}}) \hookrightarrow H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_3)$ is $G_{\mathbb{Q}}$-equivariantly injective. Because the image of $G_{\mathbb{Q}}$ in $\mathrm{Aut}(\mathrm{NS}(X_{\overline{\mathbb{Q}}})) \subset \mathrm{GL}_\rho(\mathbb{Z})$ is finite and $\ker(\mathrm{GL}_\rho(\mathbb{Z}) \to \mathrm{GL}_\rho(\mathbb{Z}/3\mathbb{Z}))$ is torsion-free (Minkowski 1887), $G_{k_3}$ acts trivially on $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$, whence
  $$
  \mathrm{NS}(X_{k_3}) \;=\; \mathrm{NS}(X_{\overline{\mathbb{Q}}}).
  $$
  Now, by **André (1996, *Math. Ann.* 305, Theorem 1.6.1 & Section 6.2)** and **Moonen (2017, *Duke Math. J.* 166, Theorem 1.2)**, the **Tate conjecture for divisors** $T^1(X_{k_3}, 2)$ holds **unconditionally** for every polarized hyperkähler manifold of $\mathrm{K3}^{[2]}$-type over any number field $k_3$:
  $$
  \mathrm{NS}(X_{k_3}) \otimes_{\mathbb{Z}} \mathbb{Q}_2 \;\xrightarrow{\;\sim\;}\; H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mathbb{Q}_2(1))^{G_{k_3}}.
  $$
  Because $\mathrm{NS}(X_{k_3})$ is saturated in $H^2(X_{\mathbb{C}}, \mathbb{Z})$, this is an integral equality $\mathrm{NS}(X_{k_3}) \otimes_{\mathbb{Z}} \mathbb{Z}_2 = H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}_2(1))^{G_{k_3}}$, and its image in $H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_2)$ is $\mathrm{NS}(X_{k_3}) / 2\mathrm{NS}(X_{k_3}) \cong (\mathbb{Z}/2\mathbb{Z})^{\rho(X_{\overline{\mathbb{Q}}})}$. Since $\{H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_{2^n})^{G_{k_3}}\}_{n \ge 1}$ is an inverse system of finite abelian groups, its Mittag-Leffler image in $H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_2)$ stabilizes for $n \gg 0$ to the exact image of $H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mathbb{Z}_2(1))^{G_{k_3}}$. Therefore, the computable non-increasing sequence
  $$
  u_n \;:=\; \dim_{\mathbb{F}_2}\!\Big(\mathrm{im}\big(H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_{2^n})^{G_{k_3}} \to H^2_{\text{ét}}(X_{\overline{\mathbb{Q}}}, \mu_2)\big)\Big)
  $$
  satisfies $u_n \ge \rho(X_{\overline{\mathbb{Q}}})$ for all $n$ and $u_n = \rho(X_{\overline{\mathbb{Q}}})$ for all $n \gg 0$ (as in **Poonen–Testa–van Luijk 2015, *Compos. Math.* 151, Theorem 1.2**).

- **Step 3 (Lower-bound divisor enumeration and unconditional saturation via Huybrechts–Riemann–Roch):**
  In parallel with Step 2, enumerate effective Cartier divisors on $X_{\overline{\mathbb{Q}}}$ via Hilbert schemes of codimension-$1$ subschemes of increasing degree, computing their $q_X$-Gram matrix via Step 1. This produces an increasing sequence of sublattices $L_n \subseteq \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ of rank $\ell_n \le \rho(X_{\overline{\mathbb{Q}}})$ that reaches $\rho(X_{\overline{\mathbb{Q}}})$ in finite time. Stop as soon as $\ell_n = u_n$; then $L_0 := L_n$ has full rank $\rho(X_{\overline{\mathbb{Q}}})$ with explicit divisor representatives.

  To saturate $L_0$ to $L = \mathrm{NS}(X_{\overline{\mathbb{Q}}}) \subseteq L_0^\vee$: since $q_X$ is even and integral on $L$, the index $[L : L_0]$ divides $|\det(q_X|_{L_0})|$, leaving only finitely many candidate classes $v = \frac{1}{m} D \in L_0^\vee / L_0$ ($D \in L_0$, $m \ge 2$) with $q_X(v) \in 2\mathbb{Z}$. For each such $v$:
  1. Choose $k \in \mathbb{Z}_{> 0}$ large enough that $D + m k H_X$ is very ample (computable via Castelnuovo–Mumford regularity of $\mathcal{L}_D \otimes \mathcal{O}_X(m k H_X)$).
  2. If $\mathcal{M} \in \mathrm{Pic}(X_{\overline{\mathbb{Q}}})$ satisfies $\mathcal{M}^{\otimes m} \cong \mathcal{L}_D \otimes \mathcal{O}_X(m k H_X)$, then $\mathcal{M}$ is ample. Because $K_X \cong \mathcal{O}_X$, Kodaira vanishing gives $h^i(X, \mathcal{M}) = 0$ for all $i > 0$, so the Huybrechts–Riemann–Roch formula on $\mathrm{K3}^{[2]}$-type fourfolds yields
     $$
     h^0(X, \mathcal{M}) \;=\; \chi(X, \mathcal{M}) \;=\; \binom{\frac{1}{2} q_X(v + k H_X) + 3}{2} \;>\; 0.
     $$
  3. Hence $v \in \mathrm{NS}(X_{\overline{\mathbb{Q}}})$ **if and only if** the finite-type Hilbert scheme of effective divisors $E \subset X_{\overline{\mathbb{Q}}}$ of computable degree $d_E := \int_X (v + k H_X) H_X^3 = 3 q_X(H_X) q_X(H_X, v + k H_X)$ contains a point $E$ satisfying $m E \sim D + m k H_X$ (equivalently $h^0(X, \mathcal{O}_X(m E - D - m k H_X)) = 1$, decidable via Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md)). Whenever such $E$ exists, $E - k H_X$ is an explicit divisor representative of $v$.

  Repeating over the finitely many classes in $L_0^\vee / L_0$ unconditionally computes $(L, q_X|_L, H_X)$ with explicit divisor representatives, verifying **(H1)** unconditionally. Applying **Theorem 27(2)** of [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md) immediately proves that $X_K \sim_{\mathrm{bir}} Y_K$ is **100% unconditionally decidable**.

##### Part 2: Direct Fast Algorithm for Hilbert Squares $S_1^{[2]} \sim_{\mathrm{bir}} S_2^{[2]}$

Given a smooth projective K3 surface $S \subset \mathbb{P}^M$ over $\mathbb{Q}$ defined by homogeneous polynomials $f_1, \dots, f_s \in \mathbb{Q}[x_0, \dots, x_M]$:
1. **Explicit projective model of $S^{[2]}$:** Every length-$2$ subscheme $Z \subset \mathbb{P}^M$ spans a unique line $\ell(Z) \in \mathrm{Gr}(2, M+1)$ and is cut out on $\ell(Z) \cong \mathbb{P}^1$ by a unique nonzero quadratic form up to scale, giving the canonical isomorphism
   $$
   \mathrm{Hilb}^2(\mathbb{P}^M) \;\cong\; \mathbb{P}_{\mathrm{Gr}(2, M+1)}\!\big(\mathrm{Sym}^2 \mathcal{U}^\vee\big)
   \;\hookrightarrow\; \mathbb{P}\!\big(\mathrm{Sym}^2(\mathbb{Q}^{M+1})\big) \times \mathrm{Gr}(2, M+1) \;\hookrightarrow\; \mathbb{P}^N,
   $$
   where $\mathcal{U}$ is the tautological rank-$2$ bundle on $\mathrm{Gr}(2, M+1)$ and the second map is the Hilbert–Chow morphism $\pi_{\mathrm{HC}} : Z \mapsto [p \odot q]$ paired with the span morphism $p : Z \mapsto \ell(Z)$, followed by the Segre embedding. The closed subscheme $S^{[2]} \subset \mathrm{Hilb}^2(\mathbb{P}^M)$ is cut out by the explicit homogeneous condition that the quadratic form of $Z$ divides $f_i|_{\ell(Z)}$ for $i = 1, \dots, s$.
2. **Exact very ample polarization $H_{S^{[2]}} = 2 \widetilde{H}_S - \delta$:** By Beauville (1983, Prop. 6), $\mathrm{NS}(S^{[2]}_{\overline{\mathbb{Q}}}) = \mathrm{NS}(S_{\overline{\mathbb{Q}}}) \oplus^\perp \mathbb{Z}\delta$ with $q_{S^{[2]}}(\widetilde{D} + k\delta) = D^2 - 2k^2$, where $2\delta = E$ is the exceptional divisor of $\pi_{\mathrm{HC}}$. For the tautological rank-$2$ bundle $H_S^{[2]} := (q_1)_*(q_2^* H_S)$ on $S^{[2]}$, we have $\det(H_S^{[2]}) = \widetilde{H}_S - \delta$. Since $H^0(\mathbb{P}^M, \mathcal{O}(1)) \twoheadrightarrow H^0(Z, \mathcal{O}_Z(1))$ is surjective for every length-$2$ subscheme $Z$, $p^* \mathcal{O}_{\mathrm{Gr}(2, M+1)}(1) = \det(H_S^{[2]}) = \widetilde{H}_S - \delta$, while $\pi_{\mathrm{HC}}^* \mathcal{O}_{\mathbb{P}(\mathrm{Sym}^2)}(1) = \widetilde{H}_S$. Hence the Segre hyperplane class on $S^{[2]} \hookrightarrow \mathbb{P}^N$ is exactly
   $$
   H_{S^{[2]}} \;=\; \widetilde{H}_S + (\widetilde{H}_S - \delta) \;=\; 2 \widetilde{H}_S - \delta,
   $$
   with $q_{S^{[2]}}(H_{S^{[2]}}) = 4 H_S^2 - 2 > 0$.
3. **Direct (H1) from $\mathrm{NS}(S_{\overline{\mathbb{Q}}})$:** By **Charles (2014)** + **Poonen–Testa–van Luijk (2015, Theorem 8.38)**, $\mathrm{NS}(S_{\overline{\mathbb{Q}}})$ and explicit divisor representatives on $S_{\overline{\mathbb{Q}}}$ are unconditionally computable. Writing any $C \in \mathrm{NS}(S_{\overline{\mathbb{Q}}})$ as $C = A - B$ with very ample smooth curves $A, B$, the induced divisor $\widetilde{A} = \pi_{\mathrm{HC}}^*(\mathrm{Sym}(A))$ and the explicit line bundle $\mathcal{O}_{S^{[2]}}(\delta) = \mathcal{O}_{S^{[2]}}(\widetilde{H}_S) \otimes p^* \mathcal{O}_{\mathrm{Gr}(2, M+1)}(-1)$ provide explicit line bundle representatives for every class in $\mathrm{NS}(S^{[2]}_{\overline{\mathbb{Q}}})$. Theorem 27(2) then decides $S_{1, K}^{[2]} \sim_{\mathrm{bir}} S_{2, K}^{[2]}$ unconditionally.

##### Part 3: Fano Varieties of Lines $F(Y)$ and Cross-Family Birationality

For any smooth cubic fourfold $Y = \{F = 0\} \subset \mathbb{P}^5$ over $\mathbb{Q}$, the Fano variety of lines $F(Y) = \{\ell \in \mathrm{Gr}(2, 6) : F|_\ell \equiv 0\} \subset \mathrm{Gr}(2, 6) \hookrightarrow \mathbb{P}^{14}$ is unconditionally computable in Plücker coordinates and is of $\mathrm{K3}^{[2]}$-type by Beauville–Donagi (1985), with Plücker hyperplane class $g$ satisfying $q_{F(Y)}(g) = 6$. Applying Part 1 directly to $(F(Y_1), F(Y_2))$ and to $(S^{[2]}, F(Y_1))$ decides $F(Y_1)_K \sim_{\mathrm{bir}} F(Y_2)_K$ and $S_K^{[2]} \sim_{\mathrm{bir}} F(Y_1)_K$ unconditionally. $\blacksquare$

---

## 2. The Non-Minimal Surface Split: Arbitrary Iterated Blow-Ups for $\kappa \ge 0$

In Theorem 25 of [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md), we completed the Enriques–Kodaira Master Table for **minimal** surfaces. We now push strictly beyond minimal models to **arbitrary non-minimal smooth projective surfaces** with $\kappa \ge 0$ (including **iterated / infinitely near blow-ups**!).

Remarkably, **arbitrary iterated blow-ups of Abelian surfaces**—even when $\mathrm{Aut}_{\mathrm{grp}}(A)$ is **infinite** (e.g., $A = E \times E$ with $\mathrm{Aut}_{\mathrm{grp}}(A) = \mathrm{GL}_2(\mathbb{Z})$ or $\mathrm{GL}_2(\mathcal{O}_K)$, or simple Abelian surfaces with real multiplication $\mathcal{O}_F^\times$)—turn out to be **100% unconditionally decidable** for both isomorphism and derived equivalence!

#### Theorem 29 (The Non-Minimal Surface Split — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, and let $X, Y/\mathbb{Q}$ be **arbitrary** (possibly non-minimal, allowing arbitrary iterated / infinitely near point blow-ups) smooth projective surfaces with $\kappa(X), \kappa(Y) \ge 0$, presented by homogeneous defining ideals over $\mathbb{Q}$.

1. **(Non-Minimal Derived Rigidity for $\kappa \ge 0$ — UNCONDITIONAL):** If at least one of $X, Y$ is non-minimal and $\kappa(X), \kappa(Y) \ge 0$, then
   $$
   D^b(\mathrm{Coh}(X_K)) \;\simeq_K\; D^b(\mathrm{Coh}(Y_K)) \;\Longleftrightarrow\; X_K \;\cong_K\; Y_K.
   $$
   *(Contrast with $\kappa = -\infty$: by Kawamata 2002, Theorem 1.6, the only non-minimal surfaces that can admit non-isomorphic Fourier–Mukai partners are relatively minimal elliptic rational surfaces.)*

2. **(ALL Arbitrary Iterated Blow-Ups of Abelian Surfaces — UNCONDITIONAL):** If $X_{\min}, Y_{\min}$ are **Abelian surfaces** (regardless of whether $\mathrm{Aut}_{\mathrm{grp}}(X_{\min})$ is finite or infinite!), then **both** isomorphism $X_K \cong_K Y_K$ and derived equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ are **100% unconditionally decidable**.

3. **(ALL Blow-Ups of $\kappa = 2$, Bielliptic, and Finite-$\mathrm{Aut}$ K3/Enriques Surfaces — UNCONDITIONAL):** Both isomorphism $X_K \cong_K Y_K$ and derived equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ are **100% unconditionally decidable** whenever:
   - $\kappa(X) = \kappa(Y) = 2$ (all surfaces of general type); or
   - $X_{\min}, Y_{\min}$ are **bielliptic surfaces** (all bielliptic surfaces, with no finiteness assumption on $\mathrm{Aut}$!); or
   - $X_{\min}, Y_{\min}$ are **K3 or Enriques surfaces with $|\mathrm{Aut}(X_{\min, K})| < \infty$** (a property which is itself **unconditionally decidable** from $\mathrm{NS}(X_{\min, \overline{\mathbb{Q}}})$).

4. **(Exact Structural Wall):** For non-minimal blow-ups of **infinite-$\mathrm{Aut}$ K3 / Enriques surfaces**, isomorphism reduces to the $\mathrm{Aut}(X_{\min, K})$-orbit problem on finite blow-up configurations $Z \subset X_{\min}(\overline{\mathbb{Q}})$, where the infinite discrete group $\mathrm{Aut}(X_{\min, K})$ acts **genuinely nonlinearly** on $X_{\min}(\overline{\mathbb{Q}})$ (mirroring Coble's $W(E_r)$ action on rational surfaces in Theorem 20).

#### Corollary 29.1 (Arbitrary Blow-Ups of Abelian Varieties of Any Dimension $g \ge 1$ — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, let $A_1, A_2/\mathbb{Q}$ be Abelian varieties of arbitrary dimension $g \ge 1$, and let $\mathcal{I}_1 \subset \mathcal{O}_{A_1}$, $\mathcal{I}_2 \subset \mathcal{O}_{A_2}$ be explicit finite-colength ideal sheaves (in particular, any finite sets of points $Z_1 \subset A_1(\overline{\mathbb{Q}})$, $Z_2 \subset A_2(\overline{\mathbb{Q}})$). Then deciding whether $\mathrm{Bl}_{\mathcal{I}_1}(A_{1, K}) \cong_K \mathrm{Bl}_{\mathcal{I}_2}(A_{2, K})$ (equivalently, whether there exists a variety isomorphism $\phi : A_{1, K} \xrightarrow{\sim} A_{2, K}$ with $\phi^* \mathcal{I}_2 = \mathcal{I}_1$) is **100% unconditionally decidable**.

#### Proof of Theorem 29 & Corollary 29.1

##### Part 1: Non-Minimal Derived Rigidity & Canonical Blow-Down

By **Bridgeland–Maciocia (2001, *Math. Z.* 236, Theorem 1.1 & Prop. 6.2)** and **Kawamata (2002, *J. Differential Geom.* 61, Theorem 1.6)**, every smooth projective surface with a non-isomorphic Fourier–Mukai partner is either minimal (K3, Abelian, $\kappa = 1$ elliptic, or Uehara elliptic ruled) or a relatively minimal elliptic rational surface ($\kappa = -\infty$). Thus for $\kappa \ge 0$ with $X$ or $Y$ non-minimal, $D^b(X_K) \simeq_K D^b(Y_K) \iff X_K \cong_K Y_K$.

By Theorem 22(1) of [w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md](w3_04_enriques_kodaira_surfaces_and_connected_qgr_phase_transition.md), we unconditionally compute $\kappa(X), \kappa(Y)$, the canonical minimal blow-downs $\pi_X : X \to X_{\min}$ and $\pi_Y : Y \to Y_{\min}$, and the finite sets of blow-up centers $Z_X = \{P_1, \dots, P_r\} \subset X_{\min}(\overline{\mathbb{Q}})$ and $Z_Y = \{Q_1, \dots, Q_{r'}\} \subset Y_{\min}(\overline{\mathbb{Q}})$. If $r \neq r'$ (or if $r = 0$, handled by Theorem 25), output accordingly. Assume $r = r' \ge 1$.

For each blow-up center $P_i \in Z_X$, let $E_{i, 1}, \dots, E_{i, t_i}$ be the irreducible exceptional curves of $\pi_X^{-1}(P_i)$. Because the intersection matrix $M_i := (E_{i, j} \cdot E_{i, k})_{1 \le j, k \le t_i}$ is negative-definite with non-negative off-diagonal entries, $-M_i$ is a nonsingular M-matrix whose inverse has strictly non-negative entries. Therefore, there exists a **unique componentwise-minimal** positive integer divisor $D_i^{\mathrm{can}} = \sum_{j=1}^{t_i} c_j E_{i, j}$ ($c_j \in \mathbb{Z}_{> 0}$) satisfying $D_i^{\mathrm{can}} \cdot E_{i, j} \le -1$ for all $j = 1, \dots, t_i$ (unconditionally computable from $M_i$). Since $-D_i^{\mathrm{can}}$ is $\pi_X$-ample, the computable finite-colength ideal
$$
I_{X, i}^{\mathrm{can}} \;:=\; (\pi_X)_* \mathcal{O}_X(-D_i^{\mathrm{can}}) \;\subset\; \mathcal{O}_{X_{\min}, P_i}
$$
recovers the local iterated blow-up over $P_i$ canonically ($\mathrm{Bl}_{I_{X, i}^{\mathrm{can}}}(X_{\min}, P_i) \xrightarrow{\sim} \pi_X^{-1}(P_i)$), and because $D_i^{\mathrm{can}}$ depends only on the intersection matrix $M_i$, an isomorphism $\phi : X_{\min, K} \xrightarrow{\sim} Y_{\min, K}$ lifts to an isomorphism $X_K \xrightarrow{\sim} Y_K$ **if and only if** $\phi(Z_X) = Z_Y$ and $\phi^*(I_{Y, \sigma(i)}^{\mathrm{can}}) = I_{X, i}^{\mathrm{can}}$ for all $i = 1, \dots, r$.

##### Part 2 (and Corollary 29.1): Arbitrary Iterated Blow-Ups of Abelian Surfaces & Abelian Varieties

Assume $X_{\min} = A_X$ and $Y_{\min} = A_Y$ are Abelian surfaces (or Abelian varieties of dimension $g \ge 1$ with finite-colength ideals $\mathcal{I}_1, \mathcal{I}_2$ supported on $Z_X, Z_Y$). By Theorem 13 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md), decide $A_{X, K} \cong_K A_{Y, K}$; if **NO**, output **NO**. Otherwise compute an explicit isomorphism $\psi_0 : A_{X, \overline{\mathbb{Q}}} \xrightarrow{\sim} A_{Y, \overline{\mathbb{Q}}}$ and pull back $(Z_Y, I_{Y, j}^{\mathrm{can}})$ to $A := A_X$, defined over a computable number field $k \subset \overline{\mathbb{Q}}$ over which all points $P_i, Q_i$, ideals $I_{X, i}^{\mathrm{can}}, I_{Y, i}^{\mathrm{can}}$, and all endomorphisms $R := \mathrm{End}(A_{\overline{\mathbb{Q}}})$ (unconditionally computable by Theorem 13) are defined.

Since $\mathrm{Aut}_{\mathrm{var}}(A_{\overline{\mathbb{Q}}}) = A(\overline{\mathbb{Q}}) \rtimes \Gamma$ where $\Gamma := R^\times = \mathrm{Aut}_{\mathrm{grp}}(A_{\overline{\mathbb{Q}}})$, every automorphism has the form $\phi(x) = \gamma(x) + T$. Looping over all $r!$ permutations $\sigma \in \mathfrak{S}_r$ (with $T = Q_{\sigma(1)} - \gamma(P_1)$), translating each local ring $\mathcal{O}_{A, P_i}$ and $\mathcal{O}_{A, Q_{\sigma(i)}}$ to the origin $0 \in A$ via the canonical translation-trivialization of $A$ eliminates $T$ completely: $\phi$ maps $(P_i, I_{X, i}^{\mathrm{can}}) \mapsto (Q_{\sigma(i)}, I_{Y, \sigma(i)}^{\mathrm{can}})$ for all $i = 1, \dots, r$ **if and only if** $\gamma \in \Gamma$ simultaneously satisfies:
$$
\text{(A)}\quad \gamma(u_j) \;=\; v_j \quad (j = 1, \dots, r-1), \qquad\qquad
\text{(B)}\quad \gamma^*\!\big(J_{Y, \sigma(i)}\big) \;=\; J_{X, i} \quad (i = 1, \dots, r),
$$
where $u_j := P_{j+1} - P_1 \in A(k)$, $v_j := Q_{\sigma(j+1)} - Q_{\sigma(1)} \in A(k)$, and $J_{X, i}, J_{Y, \sigma(i)} \subset W_i := \mathcal{O}_{A, 0} / \mathfrak{m}_0^{N_i}$ ($N_i := \max(\mathrm{colength}(I_{X, i}^{\mathrm{can}}), \mathrm{colength}(I_{Y, \sigma(i)}^{\mathrm{can}}))$) are the translated finite-codimension ideals in the finite-dimensional $k$-vector space $W_i$.

- **Step 2A (Unconditional computation of the finitely generated $R$-module $M \subset A(k)$):**
  Let $e_1, \dots, e_d$ be a $\mathbb{Z}$-basis of $R = \mathrm{End}(A_{\overline{\mathbb{Q}}})$, and let $S := \{w_1, \dots, w_s\} := \{e_a(u_j), e_a(v_j) : 1 \le a \le d,\; 1 \le j \le r-1\} \subset A(k)$ generate the $R$-submodule $M := \sum_{j=1}^{r-1} R u_j + \sum_{j=1}^{r-1} R v_j \subset A(k)$. We compute the exact relation lattice $\Lambda_S := \{\mathbf{n} \in \mathbb{Z}^s : \sum n_i w_i = 0\}$ unconditionally (without BSD or computing the full Mordell–Weil rank of $A(k)$!):
  1. *Good-Reduction Torsion Injection:* Choose two unramified primes $\mathfrak{p}_1, \mathfrak{p}_2$ of $\mathcal{O}_k$ of good reduction for $A$ with distinct residue characteristics $p_1, p_2 > 2$ and ramification indices $e(\mathfrak{p}_i / p_i) < p_i - 1$. By Katz (1981, Appendix), $A(k)_{\mathrm{tors}} \hookrightarrow A(\mathbb{F}_{\mathfrak{p}_1}) \times A(\mathbb{F}_{\mathfrak{p}_2})$ is injective, giving an explicit integer $N_{\mathrm{tors}} := \mathrm{lcm}(|A(\mathbb{F}_{\mathfrak{p}_1})|, |A(\mathbb{F}_{\mathfrak{p}_2})|)$ killing all of $A(k)_{\mathrm{tors}}$.
  2. *Elementary Northcott Canonical-Height Gap:* Fix a symmetric ample line bundle $L$ on $A$ with naive Weil height $h_L$ and Néron–Tate canonical height $\hat{h}_L(P) = \lim_{m \to \infty} 4^{-m} h_L([2^m]P)$, computable to arbitrary precision $\varepsilon > 0$ using an explicit difference bound $|\hat{h}_L(P) - h_L(P)| \le C(A, L)$ (Silverman 1990 / Zarhin–Manin). By Northcott's theorem, the set $\mathcal{F} := \{P \in A(k) : h_L(P) \le C(A, L) + 1\}$ is finite and explicitly enumerable. Setting
     $$
     c_0 \;:=\; \min\!\Big(\{1\} \cup \big\{ \hat{h}_L(P) : P \in \mathcal{F},\; N_{\mathrm{tors}} P \neq 0 \big\}\Big) \;>\; 0
     $$
     gives an unconditional, computable lower bound $\hat{h}_L(P) \ge c_0 > 0$ for *every* non-torsion point $P \in A(k) \setminus A(k)_{\mathrm{tors}}$!
  3. *Minkowski Covolume Bound on $\Lambda_0 := \{\mathbf{n} \in \mathbb{Z}^s : \sum n_i w_i \in A(k)_{\mathrm{tors}}\}$:* Build a maximal $\mathbb{Z}$-independent subset (mod torsion) among $S$ incrementally: if $w_1, \dots, w_\ell$ are independent mod torsion with Néron–Tate Gram matrix $G_\ell = (\langle w_i, w_j \rangle_L)$ ($\det G_\ell > 0$), and $w_{\ell+1}$ satisfies a primitive relation $a_1 w_1 + \dots + a_\ell w_\ell + a_{\ell+1} w_{\ell+1} \in A(k)_{\mathrm{tors}}$ ($a_{\ell+1} > 0$), then the rank-$\ell$ lattice $L' = \mathbb{Z} w_1 + \dots + \mathbb{Z} w_{\ell+1} \subset A(k)/A(k)_{\mathrm{tors}}$ has shortest nonzero vector squared-length $\ge c_0$, so Minkowski's first theorem gives $\det(L') = \det(G_\ell) / a_{\ell+1}^2 \ge (c_0 / \gamma_\ell)^\ell$ (where $\gamma_\ell$ is Hermite's constant). Hence
     $$
     a_{\ell+1} \;\le\; \sqrt{\det(G_\ell) \cdot (\gamma_\ell / c_0)^\ell},
     $$
     and $(a_1, \dots, a_\ell)^T = -a_{\ell+1} G_\ell^{-1} (\langle w_i, w_{\ell+1} \rangle_L)$ is bounded explicitly as well! Testing each finitely many candidate integer tuples by exact arithmetic $N_{\mathrm{tors}} \cdot \sum a_i w_i = 0$ in $A(k)$ unconditionally computes $\Lambda_0$. Finally, $\Lambda_S \subseteq \Lambda_0$ is the kernel of the computable finite homomorphism $\Lambda_0 \to A(\mathbb{F}_{\mathfrak{p}_1}) \times A(\mathbb{F}_{\mathfrak{p}_2})$. This yields the exact finitely generated $R$-module $M \cong \mathbb{Z}^m \oplus T$ (with $T$ finite) and the exact action of $R$ on $M$.

- **Step 2B (Torsion-Splitting Congruence Miracle for Condition (A)):**
  Let $N := |T|$, and let $\Gamma' := \{\gamma \in \Gamma : \gamma \equiv 1 \pmod{N R}\} \subset \Gamma = R^\times$, an explicit finite-index congruence subgroup of the arithmetic group $\Gamma \subset \mathbf{G}(\mathbb{Q}) := (R \otimes \mathbb{Q})^\times$. By **Grunewald–Segal (1980, *Ann. of Math.* 112, Theorem B)**, finite generators of $\Gamma$—and hence a complete finite set of coset representatives $\gamma_1, \dots, \gamma_t \in \Gamma$ for $\Gamma / \Gamma'$—are unconditionally computable. Writing $\gamma = \gamma' \gamma_\nu$ ($\gamma' \in \Gamma'$) and $\mathbf{u}' := \gamma_\nu(\mathbf{u}) \in M^{r-1}$:
  - Every $\gamma' = 1 + N x \in \Gamma'$ ($x \in R$) satisfies $\gamma'(\mathbf{u}') - \mathbf{u}' = N x(\mathbf{u}') \in (N M)^{r-1}$.
  - First test $\mathbf{v} - \mathbf{u}' \in (N M)^{r-1}$ (finite check in $M / N M$); if false, skip $\gamma_\nu$.
  - When $\mathbf{v} - \mathbf{u}' \in (N M)^{r-1}$, we also have $\gamma'(\mathbf{u}') - \mathbf{v} \in (N M)^{r-1}$. Because $M \cong \mathbb{Z}^m \oplus T$ as an abelian group and $N T = 0$, we have **$N M \cap T = \{0\}$**! Therefore the quotient map $M \to \overline{M} := M / T \cong \mathbb{Z}^m$ is **injective on $N M$**, so
    $$
    \gamma'(\mathbf{u}') = \mathbf{v} \text{ in } M^{r-1}
    \;\Longleftrightarrow\;
    \bar{\rho}(\gamma')(\bar{\mathbf{u}}') = \bar{\mathbf{v}} \text{ in } (\mathbb{Z}^m)^{r-1},
    $$
    a purely rational linear action of $\mathbf{G}$ on $\mathbb{Q}^{m(r-1)}$!

- **Step 2C (Linearizing Infinitely Near Jet Ideals (B) via $\mathcal{O}_k^\times$ and Grunewald–Segal):**
  For each $i = 1, \dots, r$, let $d_i := \dim_k(J_{X, i})$ (if $\dim_k(J_{Y, \sigma(i)}) \neq d_i$, skip $\sigma$). The group $\mathbf{G}$ acts $k$-linearly on $W_i = \mathcal{O}_{A, 0} / \mathfrak{m}_0^{N_i}$ via pullback $\gamma^*$, hence $k$-linearly on $W'_i := \Lambda^{d_i}_k W_i$, preserving the computable $\mathcal{O}_k$-lattice $\mathcal{L}_i := R \cdot (\mathcal{O}_k^{\dim W_i}) \subset W_i$ and its exterior power $\mathcal{L}'_i := \Lambda^{d_i}_{\mathcal{O}_k} \mathcal{L}_i \subset W'_i$. Let $w_{1, i}, w_{2, i} \in W'_i$ be Plücker vectors of $J_{Y, \sigma(i)}$ and $\gamma_\nu^*(J_{X, i})$ respectively (noting $(\gamma' \gamma_\nu)^* = \gamma_\nu^* \circ (\gamma')^*$, or equivalently $(\gamma')^{-*}$ acting on $J_{X, i}$).
  Let $\mathfrak{a}_{1, i} := \{c \in k : c w_{1, i} \in \mathcal{L}'_i\}$ and $\mathfrak{a}_{2, i} := \{c \in k : c w_{2, i} \in \mathcal{L}'_i\}$ be their computable fractional ideals of $\mathcal{O}_k$. Because every $\gamma' \in \Gamma'$ is an $\mathcal{O}_k$-module automorphism of $\mathcal{L}'_i$, any $\gamma' \in \Gamma'$ satisfying $(\gamma')^*(w_{1, i}) = \lambda_i w_{2, i}$ ($\lambda_i \in k^\times$) must satisfy $\lambda_i \mathcal{O}_k = \mathfrak{a}_{2, i} \mathfrak{a}_{1, i}^{-1}$.
  Test whether each fractional ideal $\mathfrak{a}_{2, i} \mathfrak{a}_{1, i}^{-1}$ is **principal** in $\mathcal{O}_k$ (unconditionally decidable via effective class-group algorithms). If any is non-principal, skip $(\sigma, \gamma_\nu)$; otherwise compute an explicit generator $\lambda_{0, i} \in k^\times$ with $\mathfrak{a}_{2, i} \mathfrak{a}_{1, i}^{-1} = \lambda_{0, i} \mathcal{O}_k$, so $\lambda_i = \lambda_{0, i} u_i$ for a unit $u_i \in \mathcal{O}_k^\times$.

  Finally, because $\mathcal{O}_k^\times$ is an arithmetic subgroup of the $\mathbb{Q}$-torus $\mathbf{T} := \mathrm{Res}_{k/\mathbb{Q}}(\mathbb{G}_m)$, the product
  $$
  \widetilde{\Gamma}' \;:=\; \Gamma' \times (\mathcal{O}_k^\times)^r \;\subset\; \mathbf{G}(\mathbb{Q}) \times \mathbf{T}(\mathbb{Q})^r
  $$
  is an explicit arithmetic subgroup of the $\mathbb{Q}$-algebraic group $\mathbf{G} \times \mathbf{T}^r$, acting **purely linearly** on the single finite-dimensional $\mathbb{Q}$-vector space $V_{\mathrm{total}} := \mathbb{Q}^{m(r-1)} \oplus \bigoplus_{i=1}^r W'_i$ (via $(\gamma', u_1, \dots, u_r) \cdot (z, x_1, \dots, x_r) := (\bar{\rho}(\gamma') z,\; u_1^{-1} (\gamma')^*(x_1), \dots, u_r^{-1} (\gamma')^*(x_r))$). Conditions (A) and (B) hold simultaneously for $\gamma = \gamma' \gamma_\nu$ **if and only if** $(\bar{\mathbf{u}}', w_{1, 1}, \dots, w_{1, r})$ and $(\bar{\mathbf{v}}, \lambda_{0, 1} w_{2, 1}, \dots, \lambda_{0, r} w_{2, r})$ lie in the same $\widetilde{\Gamma}'$-orbit in $V_{\mathrm{total}}$, which is **100% unconditionally decidable** by **Grunewald–Segal (1980, *Ann. of Math.* 112, Theorem A)**!

##### Part 3: $\kappa = 2$, Bielliptic, and Finite-$\mathrm{Aut}$ K3/Enriques Surfaces

In all three cases, we show that $\underline{\mathrm{Isom}}_K(X_{\min, K}, Y_{\min, K})$ is a computable **finite-type algebraic scheme** over $\mathbb{Q}$, so deciding whether there exists $\phi \in \underline{\mathrm{Isom}}_K(X_{\min, K}, Y_{\min, K})(K)$ satisfying $\phi(Z_X) = Z_Y$ and $\phi^*(I_{Y, \sigma(i)}^{\mathrm{can}}) = I_{X, i}^{\mathrm{can}}$ is a finite algebraic condition inside a computable finite-type scheme—hence unconditionally decidable by Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md):
- **$\kappa = 2$:** $\underline{\mathrm{Isom}}_K(X_{\min, K}, Y_{\min, K})$ is finite and computable by Theorem 16.
- **Bielliptic surfaces:** Every bielliptic surface $S$ has $\rho(S_{\overline{\mathbb{Q}}}) = 2$, an Albanese elliptic fibration $\alpha : S \to B_1$ with fiber class $F_1$, and a unique second elliptic fibration $\beta : S \to \mathbb{P}^1$ with fiber class $F_2$ ($F_1^2 = F_2^2 = 0$, $F_1 \cdot F_2 > 0$). Any isomorphism $\phi : X_{\min, K} \xrightarrow{\sim} Y_{\min, K}$ preserves the canonical Albanese fibration ($\phi^*(F_{1, Y}) = F_{1, X}$) and hence uniquely determines $\phi^*(H_Y) \in \mathrm{NS}(X_{\min, \overline{\mathbb{Q}}}) \cong \mathbb{Z}^2$ by the exact **Rank-$2$ Lattice Uniqueness Lemma** of Theorem 25(1)! Thus $\underline{\mathrm{Isom}}_K(X_{\min, K}, Y_{\min, K})$ is a computable $1$-dimensional finite-type scheme (with identity component $\mathrm{Aut}^0(X_{\min}) \cong E_1$ and finite component group $\pi_0$).
- **Finite-$\mathrm{Aut}$ K3 and Enriques surfaces:** By **Nikulin (1981, *Math. USSR Izv.* 19)** and **Sterk (1985)**, a K3 surface $S$ has $|\mathrm{Aut}(S_{\mathbb{C}})| < \infty$ if and only if the $(-2)$-Weyl group $W_{-2}(L)$ has finite index in $\mathrm{O}^+(L)$ ($L = \mathrm{NS}(S_{\overline{\mathbb{Q}}})$), which is unconditionally decidable from $L$ (for $\rho = 1$, always finite; for $\rho = 2$, finite iff $L$ represents $0$ or $-2$; for $\rho \ge 3$, $L$ must belong to Nikulin–Vinberg's explicit finite classification of $2$-reflective hyperbolic lattices—and analogously for Enriques surfaces via their K3 double cover / finite list of Kondo–Nikulin finite-$\mathrm{Aut}$ Enriques lattices). Whenever $|\mathrm{Aut}(X_{\min, K})| < \infty$, the finite set $\underline{\mathrm{Isom}}_K(X_{\min, K}, Y_{\min, K})(K)$ is unconditionally computable by Theorems 19 and 21 (the finite orbit of $H_Y$ under $\mathrm{Aut}(X_{\min})$ gives finitely many Hilbert polynomials). $\blacksquare$

---

## 3. Universal $\mathbb{P}^1$-Suspension & Exact Obstructions to Global Connected $\mathrm{QGr}$ Nilpotency

In Theorem 26 of [w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md](w3_05_complete_surface_derived_classification_abstract_qgr_and_hk_birational.md), we proved unconditionally that **canonical** connected $\mathrm{QGr}$-equivalence $\pi_M^* : \mathrm{QGr}(\widetilde{A}'_M) \xrightarrow{\sim} \mathrm{QGr}(\widetilde{A}_M)$ is $\Sigma^0_1$-complete over every nonzero commutative ring $R$. Pushing from canonical $\pi_M^*$ to **abstract** equivalence $\mathrm{QGr}(A) \simeq_R \mathrm{QGr}(B)$ (or global nilpotency $\mathrm{QGr}(B) = 0 \iff \exists D,\; B_{\ge D} = 0$) for finitely presented connected $\mathbb{N}$-graded algebras turns out to encounter deep, quantifiable combinatorial obstructions. We first establish a clean universal categorical tool, then prove two exact combinatorial no-go barriers, and finally show how global connected nilpotency immediately implies abstract connected $\mathrm{QGr}$-undecidability.

#### Lemma 30.1 (Universal $\mathbb{P}^1$-Suspension Killing of Simple Projectives — UNCONDITIONAL)

Let $R$ be any commutative ring, let $A = \bigoplus_{d \ge 0} A_d$ be **any** connected $\mathbb{N}$-graded associative $R$-algebra ($A_0 = R$), and let $\widehat{A} := A[u, v] = A \otimes_R R[u, v]$ with central indeterminates $u, v$ of degree $1$. Then:

1. $\tau(\widehat{A}) = 0$ (i.e., $\widehat{A}$ has zero $\mathfrak{m}$-torsion).
2. For every $n \in \mathbb{Z}$, $\mathrm{End}_{\mathrm{QGr}(\widehat{A})}\!\big(\pi(\widehat{A})(-n)\big) \cong R$.
3. Whenever $R = K$ is a **field** (of **arbitrary characteristic**), $\mathrm{QGr}(\widehat{A})$ has **zero simple projective objects**.

#### Proof

1. If $a \in \widehat{A}$ satisfies $a \cdot (\widehat{A})_{\ge D} = 0$, then $a \cdot u^D = 0$ in $A[u, v]$, forcing $a = 0$.
2. Shifting by $n$, let $f \in \mathrm{Hom}_{\mathrm{Gr}}((\widehat{A})_{\ge D}, \widehat{A})$ represent an endomorphism of $\pi(\widehat{A})$. Because $u, v$ are central, $f(u^D) v^D = f(u^D v^D) = f(v^D) u^D$ in $A[u, v]$. Expanding $f(u^D) = \sum_{i + j \le D} a_{i, j} u^i v^j$ ($a_{i, j} \in A_{D - i - j}$), divisibility of the right-hand side by $u^D$ forces $a_{i, j} = 0$ for all $i < D$; since $i + j \le D$, only $(i, j) = (D, 0)$ survives, giving $f(u^D) = c u^D$ for a unique $c \in A_0 = R$. For every $w \in (\widehat{A})_{\ge D}$, $f(w) u^D = f(u^D w) = f(u^D) w = (c w) u^D$, so canceling the non-zero-divisor $u^D$ gives $f(w) = c w$. Thus $\mathrm{End}_{\mathrm{QGr}(\widehat{A})}(\pi(\widehat{A})) \cong R$.
3. Suppose $R = K$ is a field and $P \in \mathrm{QGr}(\widehat{A})$ is simple and projective. Since $\{\pi(\widehat{A})(-n)\}_{n \in \mathbb{Z}}$ generates $\mathrm{QGr}(\widehat{A})$, there exists a nonzero morphism $\pi(\widehat{A})(-n) \to P$, which is epimorphic by simplicity of $P$ and split by projectivity of $P$. Because $\mathrm{End}_{\mathrm{QGr}(\widehat{A})}(\pi(\widehat{A})(-n)) \cong K$ has no nontrivial idempotents, $P \cong \pi(\widehat{A})(-n)$. However, $\pi(u \widehat{A})(-n) \subsetneq \pi(\widehat{A})(-n)$ is a proper nonzero subobject (as $u^k \neq 0$ and the quotient $\pi(A[v])(-n)$ has $v^k \neq 0$ for all $k \ge 0$), contradicting simplicity of $P$. $\blacksquare$

#### Theorem 30 (Exact Combinatorial Obstructions to Global Connected Nilpotency & Abstract Connected $\mathrm{QGr}$ — UNCONDITIONAL + CONDITIONAL)

1. **(Pure-Tape Subword Barrier — UNCONDITIONAL):** Let $S_M$ be any finitely presented homogeneous semigroup with zero simulating a deterministic (even reversible and uniformly mortal, cf. Hooper 1966 / Kari–Ollinger 2008) Turing machine $M$ on an unbounded 1D tape with left boundary $L$ and tape alphabet $\Gamma_L$. If $M$ uses unbounded space on a non-halting run, then arbitrarily long pure-tape prefixes $L w$ ($w \in \Gamma_L^*$) must be nonzero in $S_M$. Consequently, adjoining a left-prefix generator $s$ with $s L \neq 0$ and $s x = 0$ ($x \neq L$) without killing reachable TM transitions forces $s L \cdot (A_M)_{\ge D} \neq 0$ for all $D \ge 1$ even when $M$ is uniformly mortal—preventing $S_s = \pi(K[s])$ from splitting off as a simple projective object in $\mathrm{QGr}(A_M[u, v, s])$.

2. **(Aperiodic-Nilsemigroup Equivalence Barrier — UNCONDITIONAL):** Suppose $T \mapsto S_T$ is any computable map from finite Wang tile sets $T$ to finitely presented homogeneous semigroups with zero $S_T$ (generated in degree $1$) satisfying:
   - *(Global Nilpotency Encoding)* $S_T$ is nilpotent ($\exists D \ge 1,\; S_T^D = 0$) $\iff$ $T$ does not tile $\mathbb{Z}^2$; and
   - *(Periodicity Preservation)* if $S_T$ contains a non-nilpotent element $u \in S_T$ ($u^k \neq 0$ for all $k \ge 1$), then $T$ admits a periodic tiling of $\mathbb{Z}^2$.

   Then for **every** aperiodic Wang tile set $T_0$ (e.g., Robinson 1971; Jeandel–Rao 2021), $S_{T_0}$ is an **infinite finitely presented homogeneous nilsemigroup** (a Shevrin–Sapir / Ivanov-Pogodaev–Kanel-Belov geometric-complex monster).

3. **(Conditional Collapse of Abstract Connected $\mathrm{QGr}$ — CONDITIONAL on GCN):** Assume the **Global Connected Nilpotency Hypothesis (GCN)**: there exists a computable family of finitely presented connected $\mathbb{N}$-graded associative $\mathbb{Z}$-algebras $B_M$ (generated in degree $1$ with strictly homogeneous relations) indexed by Turing machines $M$ such that over every nonzero commutative ring $R$,
   $$
   M \text{ halts} \;\Longleftrightarrow\; \exists D \ge 1,\; (B_M \otimes_{\mathbb{Z}} R)_{\ge D} = 0.
   $$
   Then over **every** field $K$ of **every** characteristic, **both**:
   - **Global connected $\mathrm{QGr}$-vanishing:** $\mathrm{QGr}(B_M \otimes_{\mathbb{Z}} K) \simeq_K \mathrm{QGr}(K) = 0$; and
   - **Non-nilpotent abstract connected $\mathrm{QGr}$-equivalence:** $\mathrm{QGr}\!\big((B_M \otimes_{\mathbb{Z}} K) \sqcap K[s]\big) \simeq_K \mathrm{QGr}(K[s]) \simeq_K \mathrm{Mod}(K)$ (where $B \sqcap K[s]$ is the connected graded fiber product adjoining $s$ with $x s = s x = 0$ for all $x \in B_{\ge 1}$)

   are **characteristic-free base-immune $\Sigma^0_1$-complete**.

#### Proof

1. On any unbounded-space non-halting run of $M$, the head reaches distance $d \to \infty$ from $L$, producing nonzero configuration words $L w_d q w'_d R$ with $|w_d| = d$ ($w_d \in \Gamma_L^*$). In any semigroup with zero, every subword of a nonzero word is nonzero, so $L w_d \neq 0$ for all $d \ge 1$. Because $s L$ does not kill reachable transitions, the pure-tape words $w_d$ contain no head $q \in Q$ and hence cannot trigger any halting transition of $M$—even when $M$ halts in uniformly bounded time $T$ from every configuration containing a head! Thus $s L \cdot w_d \neq 0$ for arbitrarily large $d$, so $s L \notin \mathrm{Tors}(A_M[u, v, s])$.
2. Immediate: if $T_0$ is an aperiodic Wang tile set, then $T_0$ tiles $\mathbb{Z}^2$ (so $S_{T_0}^D \neq 0$ for all $D$, hence $S_{T_0}$ is infinite), yet $T_0$ admits no periodic tiling of $\mathbb{Z}^2$ (so by Periodicity Preservation, every $u \in S_{T_0}$ satisfies $u^k = 0$ for some $k \ge 1$, hence $S_{T_0}$ is a nilsemigroup).
3. Under (GCN), if $M$ halts then $(B_M \otimes K)_{\ge D} = 0$, so every graded right module is torsion and $\mathrm{QGr}(B_M \otimes K) = 0$; if $M$ does not halt then $(B_M \otimes K)_{\ge D} \neq 0$ for all $D$, so $\pi(B_M \otimes K) \neq 0$ in $\mathrm{QGr}(B_M \otimes K)$. For the connected fiber product $C_M := (B_M \otimes K) \sqcap K[s]$, the orthogonal ideals $(B_M \otimes K)_{\ge 1}$ and $(s)$ give $\mathrm{QGr}(C_M) \simeq_K \mathrm{QGr}(B_M \otimes K) \times \mathrm{Mod}(K)$ unconditionally. When $M$ halts, $\mathrm{QGr}(C_M) \simeq_K \mathrm{Mod}(K)$ (which has a unique simple object up to isomorphism, and it is projective). When $M$ does not halt, $\mathrm{QGr}(B_M \otimes K) \neq 0$ is a nontrivial Grothendieck category, so $\mathrm{QGr}(C_M)$ is a nontrivial product of two nonzero Grothendieck categories and cannot be equivalent to the indecomposable category $\mathrm{Mod}(K)$! Since $(B_M \otimes K)_{\ge D} = 0$ is $\Sigma^0_1$, both problems are $\Sigma^0_1$-complete over every field $K$. $\blacksquare$

---

## 4. Kill Log (Adversarial Self-Audit)

Every draft theorem and construction was aggressively attacked before acceptance. The following **seven** drafts were **killed** or **refined**:

1. **KILLED — Naive Non-Minimal Derived Rigidity for ALL Surfaces (Including $\kappa = -\infty$):**
   - *Draft:* Claim $D^b(X) \simeq D^b(Y) \iff X \cong Y$ for *every* non-minimal smooth projective surface.
   - *Kill:* Refuted by **Kawamata (2002, Theorem 1.6)**: relatively minimal elliptic rational surfaces ($\kappa = -\infty$, blow-ups of $\mathbb{P}^2$ at $9$ points forming a Halphen pencil with multiple fibers) are non-minimal yet can admit non-isomorphic Fourier–Mukai partners.
   - *Fix:* Restricted Theorem 29(1) cleanly to $\kappa \ge 0$, where non-minimal derived rigidity holds with zero exceptions.

2. **KILLED / UPGRADED — "Finite-$\mathrm{Aut}$ Bielliptic Surfaces" Classification:**
   - *Draft:* Group bielliptic surfaces with K3/Enriques surfaces under "finite-$\mathrm{Aut}$ $\kappa = 0$ surfaces".
   - *Kill:* **No** bielliptic surface has finite $\mathrm{Aut}$—every bielliptic surface $S = (E_1 \times E_2)/G$ has a $1$-dimensional connected automorphism group $\mathrm{Aut}^0(S) \cong E_1$!
   - *Fix:* Upgraded in Theorem 29(3) via the Rank-$2$ Lattice Uniqueness Lemma to prove that $\mathrm{Aut}(S)$ is always a computable $1$-dimensional finite-type algebraic group, making arbitrary blow-ups of **all** bielliptic surfaces unconditionally decidable.

3. **KILLED — Naive "Split $R$-Module $M = \mathbb{Z}^m \oplus T$" Assumption for Abelian Blow-Ups:**
   - *Draft:* Assume the finitely generated $R$-module $M = \sum R u_j + \sum R v_j \subset A(k)$ splits as $M \cong \mathbb{Z}^m \oplus T$ as an $R$-module so Grunewald–Segal applies directly to $\mathbb{Z}^m$.
   - *Kill:* As an $R$-module, $0 \to T \to M \to \overline{M} \to 0$ need not split (the cocycle $\tau(\gamma) \in \mathrm{Hom}(\mathbb{Z}^m, T)$ can be nontrivial).
   - *Fix:* Proved the **Torsion-Splitting Congruence Miracle** in Theorem 29 Step 2B: passing to the finite-index congruence subgroup $\Gamma' = \{\gamma \in R^\times : \gamma \equiv 1 \pmod{N R}\}$ ($N = |T|$) forces $\gamma'(\mathbf{u}') - \mathbf{u}' \in (N M)^{r-1}$, where $N M \cap T = \{0\}$ unconditionally eliminates the extension cocycle!

4. **KILLED — Naive Projective Linear-Subvariety Orbit Check for Infinitely Near Abelian Blow-Ups:**
   - *Draft:* Check $\gamma^*(w_1) \wedge w_2 = 0$ as a linear subvariety inside $\mathbf{G}(\mathbb{Q})$ via Grunewald–Segal.
   - *Kill:* Grunewald–Segal Theorem A decides *orbits* of rational representations, not arbitrary linear subvariety intersections inside $\Gamma$.
   - *Fix:* Proved in Theorem 29 Step 2C that $\Gamma$-invariance of the $\mathcal{O}_k$-lattice $\mathcal{L}'_i$ traps the projective scalar $\lambda_i$ inside a single coset $\lambda_{0, i} \mathcal{O}_k^\times$ (decided via fractional-ideal principality), reducing projective ideal matching to a *purely linear* orbit problem for the product arithmetic group $\Gamma' \times (\mathcal{O}_k^\times)^r$.

5. **KILLED — Prefix-Coupled Abstract $\mathrm{QGr}$ via $s L x = 0$ ($x \neq q_0$):**
   - *Draft:* Restrict $s$ to $L q_0 R$ by adding $s L x = 0$ ($x \neq q_0$) and $s L q_0 x = 0$ ($x \neq R$) in $\widehat{B}_M = A_M[u, v, s]$.
   - *Kill:* In $S_M$, a single TM step rewrites $L q_0 R t = L q_0 \square_R R = L a q_1 R$ ($a \neq q_0$), so $s L a q_1 R = 0$ kills the non-halting run at step $1$!

6. **KILLED — Degree-$3$ Coupling $s^2 p = L q_0 R$ with $s L = 0$:**
   - *Draft:* Isolate $L q_0 R$ from $s$ by setting $s L = 0$ and $s^2 p = L q_0 R$.
   - *Kill:* Multiplying on the left by $s$ yields $s^3 p = s(s^2 p) = s L q_0 R = 0$, annihilating all higher powers $s^m p$ ($m \ge 3$) so $S_s$ splits off unconditionally.

7. **KILLED — Mortal-TM Prefix Coupling $s L \neq 0$ & Naive Row-by-Row 2D Wang-Tiling Semigroup:**
   - *Draft:* Replace $M$ by a Kari–Ollinger uniformly mortal reversible TM to kill all unreachable configurations $s L w R t^k$, or encode 2D Wang tilings row-by-row into a homogeneous semigroup.
   - *Kill:* Formalized in **Theorem 30(1)–(2)**: in any 1D unbounded-space TM semigroup, arbitrarily long pure-tape prefixes $L w$ ($w \in \Gamma_L^*$) contain no head and survive even on uniformly mortal TMs; and in any row-by-row 2D tiling semigroup, a single horizontal row is a subword and survives arbitrarily long without triggering vertical contradictions—while any periodicity-preserving global-nilpotency reduction from Wang tilings must construct an infinite finitely presented homogeneous nilsemigroup on every aperiodic tile set.
