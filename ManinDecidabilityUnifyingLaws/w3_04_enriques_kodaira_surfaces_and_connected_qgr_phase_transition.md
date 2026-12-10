# The Enriques–Kodaira Surface Decidability Theorem, the Connected $\mathrm{QGr}$ Tail-Quotient Phase Transition, and Hyperkähler Monodromy

## Abstract

Building on [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorems 1–9), [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md) (Theorems 10–15), and [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md) (Theorems 16–20), we push strictly beyond Round 3 on three major fronts:

1. **Unconditional Collapse for All $\kappa = 0$ Surfaces — Enriques and Bielliptic Surfaces (Theorem 21 — UNCONDITIONAL):**
   - We prove **unconditional decidability** of unpolarized isomorphism $X_K \cong_K Y_K$, birational equivalence $X_K \sim_{\mathrm{bir}} Y_K$, and derived equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$ for **all Enriques surfaces** and **all bielliptic (hyperelliptic) surfaces**.
   - For **Enriques surfaces**, we construct the canonical étale K3 double cover $(\widetilde{X}, \sigma_X)$, prove that the congruence subgroup $\Gamma(2) = \ker(\mathrm{O}^+(L^+) \to \mathrm{O}(A_{L^+}))$ embeds into the $\sigma_X$-centralizing discriminant kernel $G_\sigma$, and establish a **$\sigma$-Equivariant Disjoint $(-2)$-Pair Lemma**: every irreducible $(-2)$-curve $\delta \subset \widetilde{X}$ negatively meeting an invariant positive class $D \in L^+$ automatically satisfies $\delta \cdot \sigma_X^*(\delta) = 0$ (by the Hodge index theorem, $2$-evenness of $L^+ \cong U(2) \oplus E_8(-2)$, and fixed-point-freeness of $\sigma_X$), yielding a terminating finite-box greedy loop of commuting double reflections $r_\delta = s_\delta \circ s_{\sigma_X^*(\delta)} \in G_\sigma$ into $\mathrm{Amp}(\widetilde{X}) \cap L^+$.
   - For **bielliptic surfaces**, the canonical cyclic étale cover $A_X \to X$ of order $m \in \{2, 3, 4, 6\}$ carries an affine deck generator $\tau_X(x) = \alpha_X(x) + c_X$ whose linear part $\alpha_X$ has distinct eigenvalues $\{1, \zeta_m\}$ on $T_0 A_X$, forcing $A_X = (E_{1,X} \times E_{2,X})/\Delta_X$ and $|\mathrm{Isom}_{\mathrm{grp}}((A_X, \alpha_X), (A_Y, \alpha_Y))| \le 36$, reducing isomorphism to at most $36$ explicit elliptic-curve and coboundary checks.
   - Combined with Theorems 13(4) and 19, this completes **unconditional decidability of birational equivalence, minimal-model isomorphism, and minimal-model derived equivalence for ALL four classes of $\kappa = 0$ surfaces** (Abelian, K3, Enriques, Bielliptic).

2. **The Enriques–Kodaira Surface Decidability Theorem and the Properly Elliptic ($\kappa = 1$) Frontier (Theorem 22 — UNCONDITIONAL + CONDITIONAL):**
   - We prove that computing $\kappa(X) \in \{-\infty, 0, 1, 2\}$, the Enriques–Kodaira class, and (for $\kappa \ge 0$) the unique minimal model $X_{\min}$ of any smooth projective surface $X/\mathbb{Q}$ is **unconditionally decidable**.
   - For **properly elliptic surfaces ($\kappa = 1$)** over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, we prove that the base-isomorphism set $\mathrm{Isom}_K((B_X, \Delta_X), (B_Y, \Delta_Y))$ is **always finite and unconditionally computable** (including $g(B) = 0$ via Liouville's theorem on isotriviality, and $g(B) = 1$ via $\Delta_X \neq \emptyset$). We prove **unconditional decidability** of birational equivalence and minimal-model isomorphism for **all Jacobian $\kappa = 1$ surfaces** (via Galois descent of Weierstrass models and effective $\mathrm{Pic}^0(B)$-triviality) and for **all $p_g = 0$ non-Jacobian $\kappa = 1$ surfaces** (including **all Dolgachev surfaces**, via $\rho(\mathcal{Z}_{\overline{\mathbb{Q}}}) = b_2(\mathcal{Z})$ and Poonen–Testa–van Luijk).
   - For arbitrary **non-Jacobian $\kappa = 1$ surfaces with $p_g > 0$**, we establish an **exact reduction** to torsor triviality $[Z] = 0 \in H^1(K(B), E) \iff \gcd\{D \cdot F : D \in \mathrm{NS}(\mathcal{Z}_{\overline{\mathbb{Q}}})\} = 1$, which is **decidable conditionally on the Tate conjecture** over finite fields (function-field BSD) for the Baer-sum surface $\mathcal{Z}$.

3. **The Connected Graded Tail-Quotient Phase Transition and the Compactness Obstacle (Theorem 23 & Proposition 23.1 — UNCONDITIONAL):**
   - Contrasting sharply with Theorem 18(1) (where exact graded isomorphism $A_K \cong_{\mathrm{gr}} B_K$ of finitely presented **connected** $\mathbb{N}$-graded algebras is **unconditionally decidable**), we construct an explicit, self-contained **Blank-Feeding Reversible-Turing-Machine** family of pairs $(A_M, A'_M)$ of finitely presented **connected** $\mathbb{N}$-graded associative $R$-algebras (generated in degree $1$ with strictly homogeneous degree-$2$ and degree-$3$ monomial/binomial relations over $\mathbb{Z}$, and canonical surjection $\pi_M : A_M \twoheadrightarrow A'_M = A_M / \langle L q_0 R \rangle$).
   - Over **every** nonzero commutative ring $R$ (every field of every characteristic, including $\mathbb{C}$ and $\overline{\mathbb{F}}_p$), we prove **unconditional characteristic-free base-immune $\Sigma^0_1$-completeness** of: (i) eventual graded isomorphism ($\exists D \ge 1,\; (A_M)_{\ge D} \cong_{\mathrm{gr}} (A'_M)_{\ge D}$); (ii) eventual Hilbert-function equality; (iii) torsion vanishing $\ker(\pi_M) \in \mathrm{Tors}(A_M)$; and (iv) canonical Artin–Zhang equivalence $\pi_M^* : \mathrm{QGr}(A'_M) \xrightarrow{\sim} \mathrm{QGr}(A_M)$ (and its derived analogue).
   - We also prove the **Compactness Obstacle (Proposition 23.1)** characterizing nilpotency of homogeneous semigroups with zero via emptiness of the associated shift-invariant subshift $X_S \subset \Sigma^{\mathbb{Z}}$, pinpointing why global nilpotency ($\mathrm{QGr}(B) = 0$) is strictly harder than single-head Turing encodings and isolating the exact remaining frontier.

4. **Hyperkähler $\mathrm{K3}^{[n]}$-Type Monodromy Extension (Theorem 24 — UNCONDITIONAL Lemma + CONDITIONAL Collapse):**
   - We prove **unconditionally** that the discriminant-kernel bypass extends verbatim to Markman's monodromy group: for any hyperkähler manifold $X$ of $\mathrm{K3}^{[n]}$-type ($n \ge 2$), every $g \in G = \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$ extends by $+\mathrm{id}_{T(X)}$ to a Hodge isometry $\tilde{g} \in \mathrm{Mon}^2(X)$ acting as $+\mathrm{id}$ on $A_{H^2(X, \mathbb{Z})}$. Combined with Markman–Yoshioka / Amerik–Verbitsky cone finiteness and Theorem 15, this reduces unpolarized $\mathrm{K3}^{[n]}$-isomorphism to effective computation of $(L, q_X|_L)$ and an effective fundamental domain $\Pi_X \subset \mathrm{Nef}(X)$.

---

## 1. Completing All $\kappa = 0$ Surfaces: Enriques and Bielliptic Collapse

Throughout Sections 1 and 2, smooth projective surfaces $X, Y \subset \mathbb{P}^M$ over $\mathbb{Q}$ are assumed geometrically integral and presented by homogeneous defining ideals over $\mathbb{Q}$. As in [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md), $\mathrm{ACF}_0$ completeness ensures that for $X, Y$ over $\mathbb{Q}$, isomorphism, birational equivalence, and bounded derived equivalence coincide over $\overline{\mathbb{Q}}$ and $\mathbb{C}$.

Recall from Theorem 17(4) of [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md) that for any smooth projective surface $X/\mathbb{Q}$ with $\kappa(X) = 0$, the unique minimal model $X_{\min}$ is unconditionally computable by iteratively contracting $(-1)$-curves in $\mathrm{Supp}(|12 K_X|)$, and $X_K \sim_{\mathrm{bir}} Y_K \iff X_{\min, K} \cong_K Y_{\min, K}$. Having already resolved abelian surfaces (Theorem 13(4)) and K3 surfaces (Theorem 19), we now unconditionally resolve the remaining two $\kappa = 0$ classes: **Enriques surfaces** ($p_g = 0, q = 0$) and **bielliptic surfaces** ($p_g = 0, q = 1$).

#### Theorem 21 (Unconditional Enriques and Bielliptic Surface Collapse — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$. There is an **unconditional algorithm** which, given defining homogeneous ideals over $\mathbb{Q}$ of two minimal smooth projective surfaces $X, Y$ that are either:
1. **Enriques surfaces** ($\kappa = 0, p_g = 0, q = 0$), or
2. **Bielliptic (hyperelliptic) surfaces** ($\kappa = 0, p_g = 0, q = 1$),

decides **both**:
- **Unpolarized isomorphism** (equivalently birational equivalence): whether $X_K \cong_K Y_K$;
- **Derived equivalence:** whether $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$.

#### Proof

##### Part 1: Enriques Surfaces ($p_g = 0, q = 0, 2K_X \sim 0, K_X \not\sim 0$)

- **Step 1 (Computable canonical K3 double cover $(\widetilde{X}, \sigma_X)$):**
  Since $\omega_X^{\otimes 2} \cong \mathcal{O}_X$ and $\omega_X \not\cong \mathcal{O}_X$, $H^0(X, \omega_X^{\otimes 2}) = \mathbb{Q} \cdot s_X$ is $1$-dimensional and nowhere vanishing, computable over $\mathbb{Q}$ from the canonical module $W_X$. Form the finite étale double cover
  $$
  \pi_X : \widetilde{X} := \underline{\mathrm{Spec}}_X(\mathcal{O}_X \oplus \omega_X) \longrightarrow X,
  $$
  with $\mathcal{O}_X$-algebra multiplication $\omega_X \otimes \omega_X \xrightarrow{s_X^{-1}} \mathcal{O}_X$ and fixed-point-free Enriques involution $\sigma_X \in \mathrm{Aut}_{\mathbb{Q}}(\widetilde{X})$ acting as $+1$ on $\mathcal{O}_X$ and $-1$ on $\omega_X$. Pulling back the given hyperplane polarization $H_X = \mathcal{O}_X(1)$ gives an explicit ample $\sigma_X$-invariant class $\widetilde{H}_X := \pi_X^* H_X$ on the smooth projective K3 surface $\widetilde{X}/\mathbb{Q}$, embedding $\widetilde{X}$ into $\mathbb{P}(H^0(\widetilde{X}, m\widetilde{H}_X))$ ($m \gg 0$) over $\mathbb{Q}$ with explicit morphisms $\pi_X, \sigma_X$. Construct $(\widetilde{Y}, \sigma_Y, \widetilde{H}_Y)$ identically, and set $d := \widetilde{H}_Y^2 = 2 H_Y^2 \in 4\mathbb{Z}_{> 0}$.

  Because $\pi_X : \widetilde{X}_{\mathbb{C}} \to X_{\mathbb{C}}$ is the universal cover (equivalently, $\phi^* \omega_Y \cong \omega_X$ canonically lifts any isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ to a $\sigma$-equivariant isomorphism $\tilde{\phi} : \widetilde{X}_K \xrightarrow{\sim} \widetilde{Y}_K$), we have $X_K \cong_K Y_K \iff (\widetilde{X}_K, \sigma_X) \cong_K (\widetilde{Y}_K, \sigma_Y)$.

- **Step 2 (Néron–Severi lattice $\widetilde{L}$, invariant sublattice $L^+$, and $\Gamma(2) \hookrightarrow G_\sigma$):**
  Using Charles (2014) and Poonen–Testa–van Luijk (2015, Theorem 8.38) as in Theorem 19 Step 1, unconditionally compute a $\mathbb{Z}$-basis of $\widetilde{L} := \mathrm{NS}(\widetilde{X}_{\overline{\mathbb{Q}}})$, its intersection matrix, the coordinates of $\widetilde{H}_X \in \widetilde{L}$, and the explicit matrix of the involution $\sigma_X^* \in \mathrm{O}^+(\widetilde{L})$ (via intersection numbers $\sigma_X^*(e_i) \cdot e_j$). Compute the primitive orthogonal eigenlattices
  $$
  L^+ := \widetilde{L}^{\sigma_X^* = +1}, \qquad L^- := \widetilde{L}^{\sigma_X^* = -1}.
  $$
  Because $\sigma_X$ is fixed-point-free on the K3 surface $\widetilde{X}$, $\sigma_X^*$ acts as $-1$ on $H^{2,0}(\widetilde{X}_{\mathbb{C}})$, so $H^2(\widetilde{X}_{\mathbb{C}}, \mathbb{Z})^{\sigma_X^* = +1} \subset H^{1,1} \cap H^2(\widetilde{X}_{\mathbb{C}}, \mathbb{Z}) = \widetilde{L}$. Hence
  $$
  L^+ = H^2(\widetilde{X}_{\mathbb{C}}, \mathbb{Z})^{\sigma_X^* = +1} = \pi_X^*(\mathrm{Num}(X_{\mathbb{C}})) \;\cong\; U(2) \oplus E_8(-2),
  $$
  a **$2$-even** lattice ($w^2 \in 4\mathbb{Z}$ for all $w \in L^+$) of signature $(1, 9)$ containing $\widetilde{H}_X$.

  Define the $\sigma_X$-centralizing discriminant-kernel group on $\widetilde{L}$ and the discriminant-kernel congruence subgroup $\Gamma(2)$ on $L^+$:
  $$
  G_\sigma := \ker\!\Big(\mathrm{O}^+(\widetilde{L}) \longrightarrow \mathrm{O}(A_{\widetilde{L}})\Big) \cap Z_{\mathrm{O}^+(\widetilde{L})}(\sigma_X^*),
  \qquad
  \Gamma(2) := \ker\!\Big(\mathrm{O}^+(L^+) \longrightarrow \mathrm{O}(A_{L^+})\Big).
  $$
  **Claim 1 ($\Gamma(2)$ embeds into $G_\sigma$):** *For every $h \in \Gamma(2)$, the rational isometry $\hat{h} := h \oplus \mathrm{id}_{L^-}$ on $\widetilde{L}_{\mathbb{Q}} = L^+_{\mathbb{Q}} \oplus L^-_{\mathbb{Q}}$ lies in $G_\sigma$.*
  *Proof of Claim 1:* Since $L^+ \oplus L^- \subseteq \widetilde{L}$ has finite index, taking duals gives $\widetilde{L} \subseteq \widetilde{L}^\vee \subseteq (L^+)^\vee \oplus (L^-)^\vee$. Writing any $x \in \widetilde{L}^\vee$ as $x = x_+ + x_-$ with $x_\pm \in (L^\pm)^\vee$, the definition of $\Gamma(2)$ yields
  $$
  \hat{h}(x) - x = h(x_+) - x_+ \in L^+ \subseteq \widetilde{L}.
  $$
  For $x \in \widetilde{L}$, this shows $\hat{h}(x) \in \widetilde{L}$ (so $\hat{h} \in \mathrm{O}(\widetilde{L})$); for $x \in \widetilde{L}^\vee$, it shows $\hat{h}$ acts trivially on $A_{\widetilde{L}} = \widetilde{L}^\vee / \widetilde{L}$. Moreover $\hat{h}$ preserves $\mathcal{P}^+(L^+) \subset \mathcal{P}^+(\widetilde{L})$ and commutes with $\sigma_X^*$ (which acts as $\pm \mathrm{id}$ on $L^\pm$). Hence $\hat{h} \in G_\sigma$. $\square$

  By Siegel's reduction theory and Grunewald–Segal (1980, Theorem A), compute a complete finite set of representatives $\{D_1, \dots, D_k\} \subset L^+ \cap \mathcal{P}^+(L^+)$ for the $\Gamma(2)$-orbits on $\{D \in L^+ : D^2 = d,\, D \cdot \widetilde{H}_X > 0\}$.

- **Step 3 ($\sigma$-Equivariant Disjoint $(-2)$-Pair Lemma and terminating greedy reflection into $\mathrm{Amp}(\widetilde{X}) \cap L^+$):**
  We cannot naively reflect in $(-2)$-vectors of $\mathrm{Num}(X)$ (since by Riemann–Roch on an Enriques surface, a $(-2)$-class need not be effective!). Instead, we work directly on $\widetilde{L}$ via the following key lemma.

  **Claim 2 ($\sigma$-Equivariant Disjoint $(-2)$-Pair Lemma):** *Let $D \in L^+ \cap \mathcal{P}^+(L^+)$ be orthogonal to no $(-2)$-vector of $\widetilde{L}$. If $D \notin \mathrm{Amp}(\widetilde{X}_{\mathbb{C}})$, then there exists $\delta \in \widetilde{L}$ satisfying*
  $$
  \delta^2 = -2, \qquad \delta \cdot \widetilde{H}_X > 0, \qquad \delta \cdot D < 0, \qquad \delta \cdot \sigma_X^*(\delta) = 0.
  $$
  *Proof of Claim 2:* Since $D \in \mathcal{P}^+(\widetilde{L}) \setminus \mathrm{Amp}(\widetilde{X}_{\mathbb{C}})$ and $D^\perp \cap \widetilde{L}$ has no $(-2)$-vectors, Nakai–Moishezon on the K3 surface $\widetilde{X}_{\mathbb{C}}$ provides an irreducible smooth $(-2)$-curve $\delta = [E] \in \widetilde{L}$ with $\delta \cdot \widetilde{H}_X > 0$ and $\delta \cdot D < 0$. Consider $w := \delta + \sigma_X^*(\delta) \in L^+$. Since $w \cdot \widetilde{H}_X = 2(\delta \cdot \widetilde{H}_X) > 0$ and $w \cdot D = 2(\delta \cdot D) < 0$, the Hodge index theorem (reverse Cauchy–Schwarz on $\overline{\mathcal{P}^+(\widetilde{L})}$) forbids $w^2 \ge 0$. Thus
  $$
  w^2 = -4 + 2(\delta \cdot \sigma_X^*(\delta)) < 0 \implies \delta \cdot \sigma_X^*(\delta) \le 1.
  $$
  Because $w \in L^+$ and $L^+ \cong U(2) \oplus E_8(-2)$ is $2$-even, $4 \mid w^2$, forcing $\delta \cdot \sigma_X^*(\delta)$ to be even, hence $\delta \cdot \sigma_X^*(\delta) \le 0$. Finally, $E \neq \sigma_X(E)$ because $\sigma_X$ has no fixed points (whereas any involution of $E \cong \mathbb{P}^1$ has two fixed points), so the distinct irreducible curves $E$ and $\sigma_X(E)$ satisfy $\delta \cdot \sigma_X^*(\delta) = E \cdot \sigma_X(E) \ge 0$. Hence $\delta \cdot \sigma_X^*(\delta) = 0$. $\square$

  For every $\delta \in \widetilde{L}$ with $\delta^2 = -2$ and $\delta \cdot \sigma_X^*(\delta) = 0$, the reflections $s_\delta$ and $s_{\sigma_X^*(\delta)}$ commute, so their product
  $$
  r_\delta := s_\delta \circ s_{\sigma_X^*(\delta)} : x \longmapsto x + (x \cdot \delta)\delta + (x \cdot \sigma_X^*(\delta))\sigma_X^*(\delta)
  $$
  lies in $W_{-2}(\widetilde{L}) \cap Z_{\mathrm{O}^+(\widetilde{L})}(\sigma_X^*) \subseteq G_\sigma$ and preserves $L^+ \cap \mathcal{P}^+(L^+)$. For any $D \in L^+ \cap \mathcal{P}^+(L^+)$ with $\delta \cdot \widetilde{H}_X > 0$ and $\delta \cdot D < 0$,
  $$
  r_\delta(D) \cdot \widetilde{H}_X = D \cdot \widetilde{H}_X + 2(D \cdot \delta)(\delta \cdot \widetilde{H}_X) \le D \cdot \widetilde{H}_X - 2.
  $$
  For each $D_j \in \{D_1, \dots, D_k\}$:
  1. Test whether $D_j^\perp \cap \widetilde{L}$ contains a $(-2)$-vector (finite ellipsoid enumeration in the negative-definite lattice $D_j^\perp$). If so, discard $D_j$.
  2. Otherwise, iterate: while there exists $\delta \in \widetilde{L}$ with $\delta^2 = -2$, $\delta \cdot \widetilde{H}_X > 0$, $\delta \cdot D_j < 0$, and $\delta \cdot \sigma_X^*(\delta) = 0$ (computable by the exact finite-ellipsoid search of Theorem 19 Step 3), replace $D_j \leftarrow r_\delta(D_j)$.
  Because $D_j \cdot \widetilde{H}_X \in \mathbb{Z}_{> 0}$ strictly decreases by at least $2$ per step, the loop terminates in finitely many steps at $D'_j \in G_\sigma \cdot D_j \cap L^+$. By Claim 2, termination guarantees $D'_j \in \mathrm{Amp}(\widetilde{X}_{\mathbb{C}}) \cap L^+$.

- **Step 4 (Equivariant Discriminant-Kernel Global Torelli and Hilbert-scheme collapse):**
  Let $\mathcal{B} := \{D'_1, \dots, D'_{k'}\} \subset \mathrm{Amp}(\widetilde{X}_{\mathbb{C}}) \cap L^+$ be the resulting finite computable set. For each $D' \in \mathcal{B}$, set $P_{D'}(t) := 1 + \frac{1}{4} t^2 (\widetilde{H}_X + D')^2$ (the graph Hilbert polynomial of an isomorphism $\psi : X \xrightarrow{\sim} Y$ with $\pi_X^* \psi^* H_Y = D'$, by Riemann–Roch on $X$ since $\chi(\mathcal{O}_X) = 1$ and $\pi_X^*$ doubles intersection numbers). We claim:
  $$
  X_K \cong_K Y_K \;\Longleftrightarrow\; \bigcup_{D' \in \mathcal{B}} \underline{\mathrm{Isom}}_K^{P_{D'}}(X_K, Y_K)(K) \neq \emptyset.
  $$
  ($\Leftarrow$) is immediate. For ($\Rightarrow$), let $\phi : X_{\mathbb{C}} \xrightarrow{\sim} Y_{\mathbb{C}}$ lift to $\tilde{\phi} : (\widetilde{X}_{\mathbb{C}}, \sigma_X) \xrightarrow{\sim} (\widetilde{Y}_{\mathbb{C}}, \sigma_Y)$, and set $D := \tilde{\phi}^*(\widetilde{H}_Y) \in \mathrm{Amp}(\widetilde{X}_{\mathbb{C}}) \cap L^+$. By Steps 2–3 and Claim 1, there exists $g \in G_\sigma$ and $D'_j \in \mathcal{B}$ with $g(D) = D'_j$. By Nikulin (1979, Proposition 1.5.1), $g \in \ker(\mathrm{O}^+(\widetilde{L}) \to \mathrm{O}(A_{\widetilde{L}}))$ extends by $+\mathrm{id}_{T(\widetilde{X})}$ to a Hodge isometry $\tilde{g} \in \mathrm{O}(H^2(\widetilde{X}_{\mathbb{C}}, \mathbb{Z}))$. Because $\sigma_X^*$ acts as $-\mathrm{id}$ on $T(\widetilde{X}_{\mathbb{C}})$ (as $\sigma_X^*|_{H^{2,0}} = -\mathrm{id}$ and $T(\widetilde{X})$ is the minimal primitive sublattice whose complexification contains $H^{2,0}$), $+\mathrm{id}_{T(\widetilde{X})}$ commutes with $\sigma_X^*|_{T(\widetilde{X})}$. Together with $g \in Z(\sigma_X^*)$, this forces $\tilde{g} \circ \sigma_X^* = \sigma_X^* \circ \tilde{g}$ on all of $H^2(\widetilde{X}_{\mathbb{C}}, \mathbb{Z})$. Since $\tilde{g}$ maps the ample class $D$ to the ample class $D'_j$ and permutes the $(-2)$-chambers, $\tilde{g}$ preserves $\mathrm{Amp}(\widetilde{X}_{\mathbb{C}})$. By Global Torelli for K3 surfaces, $\tilde{g} = \tilde{\alpha}^*$ for a unique $\tilde{\alpha} \in \mathrm{Aut}(\widetilde{X}_{\mathbb{C}})$. Injectivity of $\mathrm{Aut}(\widetilde{X}_{\mathbb{C}}) \to \mathrm{O}(H^2(\widetilde{X}_{\mathbb{C}}, \mathbb{Z}))$ forces $\tilde{\alpha} \circ \sigma_X = \sigma_X \circ \tilde{\alpha}$, so $\tilde{\alpha}$ descends to $\alpha \in \mathrm{Aut}(X_{\mathbb{C}})$. Then $\psi := \phi \circ \alpha$ satisfies $\pi_X^*(\psi^* H_Y) = g(D) = D'_j$, so $\psi \in \underline{\mathrm{Isom}}_{\mathbb{C}}^{P_{D'_j}}(X_{\mathbb{C}}, Y_{\mathbb{C}})(\mathbb{C})$. Deciding non-emptiness over $K$ via Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) decides $X_K \cong_K Y_K$ unconditionally.

  Finally, by **Bridgeland–Maciocia (2001, *Math. Z.* 236, Proposition 6.1)**, a complex Enriques surface has **no non-isomorphic Fourier–Mukai partners**: $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K)) \iff X_K \cong_K Y_K$. Thus derived equivalence is unconditionally decidable as well.

##### Part 2: Bielliptic / Hyperelliptic Surfaces ($p_g = 0, q = 1$)

- **Step 1 (Canonical cyclic étale abelian cover $A_X \to X$):**
  By the Bagnera–de Franchis classification, the canonical bundle $\omega_X$ has exact order $m \in \{2, 3, 4, 6\}$, unconditionally computable by evaluating $P_r(X) = h^0(X, \omega_X^{\otimes r})$ for $r \in \{2, 3, 4, 6\}$. If $m_X \neq m_Y$, output **NO**. Otherwise let $m := m_X = m_Y$, compute a nonzero nowhere-vanishing section $s_X \in H^0(X, \omega_X^{\otimes m})$ over $\mathbb{Q}$, and form the canonical étale $\mu_m$-cover
  $$
  \pi_X : A_X := \underline{\mathrm{Spec}}_X\!\left(\bigoplus_{i=0}^{m-1} \omega_X^{\otimes i}\right) \longrightarrow X,
  $$
  which is a smooth projective **abelian surface** over $\mathbb{Q}$ ($\omega_{A_X} \cong \mathcal{O}_{A_X}$, $\chi(\mathcal{O}_{A_X}) = m \chi(\mathcal{O}_X) = 0$) carrying the explicit deck generator $\tau_X \in \mathrm{Aut}_{\mathbb{Q}(\zeta_m)}(A_X)$ acting as $\zeta_m^i$ on $\omega_X^{\otimes i}$. Construct $(A_Y, \tau_Y)$ identically.
  As in Part 1, any isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ satisfies $\phi^* \omega_Y \cong \omega_X$ and (after scaling by an $m$-th root in $K^\times$) lifts to an isomorphism $\tilde{\phi} : A_{X, K} \xrightarrow{\sim} A_{Y, K}$ intertwining $\tau_X$ and $\tau_Y$ ($\tilde{\phi} \circ \tau_X = \tau_Y \circ \tilde{\phi}$); conversely, any such $\tilde{\phi}$ descends to $X_K \cong_K Y_K$.

- **Step 2 (Eigen-splitting $A_X = (E_{1,X} \times E_{2,X})/\Delta_X$ and $|\mathrm{Isom}_{\mathrm{grp}}| \le 36$):**
  Choose computable origins $0_X \in A_X(\overline{\mathbb{Q}})$ and $0_Y \in A_Y(\overline{\mathbb{Q}})$ (via Nullstellensatz), giving $A_X, A_Y$ explicit abelian-variety group laws over a computable number field $k \subset \overline{\mathbb{Q}}$ (containing $\zeta_m$). Write the affine deck automorphisms as
  $$
  \tau_X(x) = \alpha_X(x) + c_X, \qquad \tau_Y(y) = \alpha_Y(y) + c_Y,
  $$
  where $\alpha_X \in \mathrm{Aut}_{\mathrm{grp}}(A_X)$ and $\alpha_Y \in \mathrm{Aut}_{\mathrm{grp}}(A_Y)$ have order $m$, and $c_X = \tau_X(0_X)$, $c_Y = \tau_Y(0_Y)$. Any variety isomorphism $\tilde{\phi} : A_{X, K} \xrightarrow{\sim} A_{Y, K}$ has the form $\tilde{\phi}(x) = \phi_0(x) + b$ with $\phi_0 \in \mathrm{Isom}_{\mathrm{grp}}(A_{X, K}, A_{Y, K})$ and $b \in A_Y(K)$. The intertwining equation $\tilde{\phi} \circ \tau_X = \tau_Y \circ \tilde{\phi}$ decouples into:
  $$
  \text{(i)}\quad \phi_0 \circ \alpha_X = \alpha_Y \circ \phi_0, \qquad\qquad
  \text{(ii)}\quad \phi_0(c_X) - c_Y = (\alpha_Y - \mathrm{id}_{A_Y})(b) \;\text{ for some } b \in A_Y(K).
  $$
  Because $X = A_X / \langle \tau_X \rangle$ has $q(X) = 1$ and $\omega_X$ of order $m \ge 2$, the induced action of $\alpha_X$ on the $2$-dimensional tangent space $T_0 A_X$ has **distinct eigenvalues** $1$ and $\zeta_m \neq 1$. Consequently, the endomorphisms $P_1 := \sum_{j=0}^{m-1} \alpha_X^j$ and $P_2 := \alpha_X - \mathrm{id}_{A_X}$ have $1$-dimensional images—explicitly computable **elliptic curves** $E_{1, X} := \mathrm{im}(P_1) = (\ker(\alpha_X - \mathrm{id}))^\circ$ and $E_{2, X} := \mathrm{im}(\alpha_X - \mathrm{id})$ inside $A_X$—whose intersection $F_X := E_{1, X} \cap E_{2, X}$ is finite and whose addition map $E_{1, X} \times E_{2, X} \to A_X$ is an explicit finite étale isogeny with computable kernel $\Delta_X = \{(p, -p) : p \in F_X\}$. Construct $(E_{1, Y}, E_{2, Y}, \Delta_Y)$ identically.

  Because $\alpha_X, \alpha_Y$ have distinct eigenvalues $\{1, \zeta_m\}$, every $\phi_0 \in \mathrm{Isom}_{\mathrm{grp}}(A_{X, K}, A_{Y, K})$ satisfying (i) restricts to a unique pair $(\phi_1, \phi_2) \in \mathrm{Isom}_{\mathrm{grp}}(E_{1, X}, E_{1, Y}) \times \mathrm{Isom}_{\mathrm{grp}}(E_{2, X}, E_{2, Y})$ with $(\phi_1 \times \phi_2)(\Delta_X) = \Delta_Y$ and $\phi_2 \circ (\alpha_X|_{E_{2, X}}) = (\alpha_Y|_{E_{2, Y}}) \circ \phi_2$. Since $|\mathrm{Aut}_{\mathrm{grp}}(E)| \le 6$ for every elliptic curve over $\mathbb{C}$, the candidate set $\mathrm{Isom}_{\mathrm{grp}}(E_{1, X}, E_{1, Y}) \times \mathrm{Isom}_{\mathrm{grp}}(E_{2, X}, E_{2, Y})$ has size **at most $36$** and is explicitly computable from Weierstrass equations of $E_{i, X}, E_{i, Y}$. Moreover, since $\mathrm{im}(\alpha_Y - \mathrm{id}_{A_Y}) = E_{2, Y}$, condition (ii) holds if and only if the explicit $\overline{\mathbb{Q}}$-point $\phi_0(c_X) - c_Y$ lies in $E_{2, Y}(\overline{\mathbb{Q}})$! Testing all $\le 36$ pairs decides $X_K \cong_K Y_K$ unconditionally.

  Finally, by **Bridgeland–Maciocia (2001, *Math. Z.* 236, Proposition 6.2)**, complex bielliptic surfaces also have **no non-isomorphic Fourier–Mukai partners**, so $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K)) \iff X_K \cong_K Y_K$ is unconditionally decidable. $\blacksquare$

#### Corollary 21.1 (Complete $\kappa = 0$ Surface Collapse — UNCONDITIONAL)

Over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, for **all** smooth projective surfaces $X, Y$ of Kodaira dimension $\kappa = 0$ (arbitrary non-minimal models), **birational equivalence** $X_K \sim_{\mathrm{bir}} Y_K$, **minimal-model isomorphism** $X_{\min, K} \cong_K Y_{\min, K}$, and **minimal-model derived equivalence** $D^b(\mathrm{Coh}(X_{\min, K})) \simeq_K D^b(\mathrm{Coh}(Y_{\min, K}))$ are **unconditionally decidable**. $\blacksquare$

---

## 2. The Enriques–Kodaira Surface Decidability Theorem & Properly Elliptic ($\kappa = 1$) Frontier

We now assemble the complete algorithmic picture across the entire Enriques–Kodaira classification, resolving **properly elliptic surfaces ($\kappa = 1$)** cleanly into their unconditionally decidable core (all Jacobian and all $p_g = 0$ surfaces, including all Dolgachev surfaces) and their exact arithmetic boundary (torsor triviality / Tate conjecture for $p_g > 0$ non-Jacobian elliptic surfaces).

#### Theorem 22 (Enriques–Kodaira Classification and Properly Elliptic Surface Collapse — UNCONDITIONAL + CONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$.

1. **(Unconditional Enriques–Kodaira Classification & Minimal Models — UNCONDITIONAL):** Given any smooth projective surface $X/\mathbb{Q}$, there is an unconditional algorithm computing its Kodaira dimension $\kappa(X) \in \{-\infty, 0, 1, 2\}$, its Enriques–Kodaira class, and—whenever $\kappa(X) \ge 0$—its unique minimal model $X_{\min}$ (and, for $\kappa(X) = 1$, its canonical Iitaka elliptic fibration $\pi_X : X_{\min} \to B_X$).
2. **(Unconditional Properly Elliptic Collapse for Jacobian and $p_g = 0$ Surfaces — UNCONDITIONAL):** Given two smooth projective surfaces $X, Y/\mathbb{Q}$ with $\kappa(X) = \kappa(Y) = 1$:
   - Deciding whether their minimal models have isomorphic **Jacobian fibrations** $J(X_{\min})_K \cong_K J(Y_{\min})_K$ is **unconditionally decidable**. In particular, **birational equivalence** $X_K \sim_{\mathrm{bir}} Y_K$ and **minimal-model isomorphism** $X_{\min, K} \cong_K Y_{\min, K}$ are **unconditionally decidable** for **all Jacobian properly elliptic surfaces** (those admitting a section, even if no section is given as input).
   - Birational equivalence and minimal-model isomorphism are also **unconditionally decidable** for **all properly elliptic surfaces with $p_g = 0$** (in particular, **all Dolgachev surfaces**).
3. **(General Non-Jacobian $\kappa = 1$ Surfaces with $p_g > 0$ — CONDITIONAL on the Tate Conjecture):** For arbitrary non-Jacobian $\kappa = 1$ surfaces $X, Y/\mathbb{Q}$, $X_K \sim_{\mathrm{bir}} Y_K \iff X_{\min, K} \cong_K Y_{\min, K}$ reduces unconditionally to finitely many instances of the **torsor triviality problem** $[Z] = 0 \in H^1(K(B), E)$ for explicit minimal elliptic surfaces $\mathcal{Z} \to B$ over $\overline{\mathbb{Q}}$, which satisfies the exact Néron–Severi criterion
   $$
   [Z] = 0 \;\Longleftrightarrow\; \gcd\!\big\{ D \cdot F : D \in \mathrm{NS}(\mathcal{Z}_{\overline{\mathbb{Q}}}) \big\} = 1.
   $$
   Consequently, birational equivalence and minimal-model isomorphism for **all** smooth projective surfaces over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$ are **decidable conditionally on the Tate conjecture over finite fields** (equivalently, finiteness of $\mathrm{Sha}$ for elliptic curves over $\mathbb{F}_q(B)$) for the Baer-sum surfaces $\mathcal{Z}$.

#### Proof

##### Part 1: Computing $\kappa(X)$, Enriques–Kodaira Class, and $X_{\min}$

From $I_X \subset \mathbb{Q}[x_0, \dots, x_M]$, compute the plurigenera $P_m(X) = h^0(X, \omega_X^{\otimes m})$ and the dimension $d_m := \dim \overline{\phi_{|m K_X|}(X)}$ as in Theorem 16 Step 1:
- By Castelnuovo–Enriques, $\kappa(X) = -\infty \iff P_{12}(X) = 0$.
- By Bombieri (1973), $\kappa(X) = 2 \iff d_5 = 2$.
- By Iitaka (1970, Theorem 2) and Katsura–Ueno (1985), for every $\kappa(X) = 1$ surface, $|86 K_X|$ defines the canonical elliptic fibration (so $d_{86} = 1$), whereas for $\kappa(X) = 0$, $P_m(X) \le 1$ for all $m \ge 1$ (so $d_{86} \le 0$). Thus $\kappa(X) = 1 \iff (P_{12}(X) \ge 1 \text{ and } d_5 < 2 \text{ and } d_{86} = 1)$, and otherwise $\kappa(X) = 0$.

For $\kappa(X) = 0$, $X_{\min}$ is computed via $\mathrm{Supp}(|12 K_X|)$ (Theorem 17(4)) and its class is read off from $(p_g, q)$. For $\kappa(X) = 1$: compute the Stein factorization $\pi_X : X \to B_X$ of $\phi_{|86 K_X|} : X \dashrightarrow \overline{\phi_{|86 K_X|}(X)}$ (normalization of the $1$-dimensional image gives a smooth projective curve $B_X$, so the rational map extends to a regular morphism $\pi_X : X \to B_X$ with connected fibers). Because $\kappa(X) = 1$, $K_{X_{\min}}$ is a strictly positive rational multiple of a fiber $F_{\min}$, so every irreducible curve $C \subset X$ dominating $B_X$ satisfies $K_X \cdot C > 0$. Therefore **every** $(-1)$-curve on $X$ lies in one of the **finitely many singular fibers** of $\pi_X$ (located via the Jacobian ideal of $\pi_X$). Decomposing those finitely many singular fibers over $\overline{\mathbb{Q}}$, finding any smooth rational component $E$ with $E^2 = -1$ and $K_X \cdot E = -1$, contracting it by Castelnuovo's theorem, and iterating computes the unique minimal model $\pi_X : X_{\min} \to B_X$ unconditionally. (For $\kappa(X) = 2$, $X_{\min}$ is likewise computable by contracting $(-1)$-curves in the exceptional locus of $\phi_{|5 K_X|} : X \dashrightarrow X_{\mathrm{can}}$.)

##### Part 2 & Part 3: Properly Elliptic Surfaces ($\kappa = 1$)

Replace $X, Y$ by their computed minimal models $\pi_X : X \to B_X$ and $\pi_Y : Y \to B_Y$. Because the Iitaka fibration is canonical, every isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$ induces a unique base isomorphism $f : B_{X, K} \xrightarrow{\sim} B_{Y, K}$ mapping the finite discriminant locus $\Delta_X \subset B_X$ (points with singular or multiple fibers, computable from $\pi_X$) bijectively onto $\Delta_Y \subset B_Y$.

- **Step 1 (Unconditional finiteness and computability of $\mathrm{Isom}_K((B_X, \Delta_X), (B_Y, \Delta_Y))$):**
  If $g(B_X) \neq g(B_Y)$ or $|\Delta_X| \neq |\Delta_Y|$, output **NO**.
  - If $g(B_X) \ge 2$: $\mathrm{Isom}_K(B_X, B_Y)$ is finite and computable (Theorem 3).
  - If $g(B_X) = 1$: by Kodaira's canonical bundle formula, $\deg(K_{B_X} + L) + \sum (1 - \frac{1}{m_i}) > 0$ (as $\kappa = 1$). Since $\deg K_{B_X} = 0$, either $\chi(\mathcal{O}_X) = \frac{1}{12} e(X) > 0$ (forcing a singular fiber) or there is a multiple fiber; hence $\Delta_X \neq \emptyset$. Fixing a point of $\Delta_X$ up to $|\Delta_X|$ choices and using $|\mathrm{Aut}_{\mathrm{grp}}(B_X)| \le 6$ makes $\mathrm{Isom}_K((B_X, \Delta_X), (B_Y, \Delta_Y))$ finite and computable.
  - If $g(B_X) = 0$ ($B_X \cong \mathbb{P}^1$): we claim **$|\Delta_X| \ge 3$**! Indeed, if $|\Delta_X| \le 2$, then the universal cover of $U := \mathbb{P}^1 \setminus \Delta_X$ is $\mathbb{P}^1$ or $\mathbb{C}$, so the holomorphic period map $\widetilde{U} \to \mathbb{H}$ is constant by **Liouville's theorem**, forcing $\pi_X$ to be **isotrivial**. Every singular fiber of an isotrivial minimal elliptic surface is additive (non-multiple, with Euler number $e(F_v) \le 10$), while smooth multiple fibers have $e = 0$. Since $|\Delta_X| \le 2$ and $12 \mid e(X) = \sum e(F_v)$:
    - $0$ singular fibers $\implies \chi = 0$ and $\le 2$ multiple fibers $\implies \deg(K_{\mathbb{P}^1} + L + \sum(1 - \frac{1}{m_i})) < -2 + 1 + 1 = 0 \implies \kappa = -\infty$;
    - $1$ singular fiber $\implies 0 < e(X) \le 10$, impossible as $12 \mid e(X)$;
    - $2$ singular fibers $\implies e(X) \le 20 \implies e(X) = 12 \implies \chi = 1$ with $0$ multiple fibers $\implies \deg(K_{\mathbb{P}^1} + L) = -1 < 0 \implies \kappa = -\infty$.
    Thus $|\Delta_X| \ge 3$, so $\mathrm{Isom}_K((\mathbb{P}^1, \Delta_X), (\mathbb{P}^1, \Delta_Y))$ is finite and computable (every triple of distinct points determines a unique Möbius transformation).

  Looping over the finite computable list of $f \in \mathrm{Isom}_K((B_X, \Delta_X), (B_Y, \Delta_Y))$, we reduce to testing $X_K \cong_B Y_K$ over a **common** base curve $B/\overline{\mathbb{Q}}$. By uniqueness of minimal regular models of genus-$1$ curves over $B$, $X_K \cong_B Y_K \iff X_\eta \cong_{K(B)} Y_\eta$ as smooth genus-$1$ curves over $L := K(B)$.

- **Step 2 (Unconditional Jacobian isomorphism $J(X_\eta) \cong_{K(B)} J(Y_\eta)$):**
  Over the computable finite Galois splitting field $L'/L_0$ ($L_0 := \overline{\mathbb{Q}}(B)$) of a hyperplane section $H \cap X_\eta$, $X_\eta$ acquires a rational point and admits a computable Weierstrass model $E' : y^2 = x^3 + a x + b$; Galois descent of the linear part of the $\mathrm{Gal}(L'/L_0)$-action in $\mathrm{Aut}_{\mathrm{grp}}(E') \in \{\mu_2, \mu_4, \mu_6\}$ computes the explicit Jacobian Weierstrass curve $E_X := J(X_\eta) : y^2 = x^3 + A_1 x + B_1$ over $L_0 = \overline{\mathbb{Q}}(B)$, and likewise $E_Y := J(Y_\eta) : y^2 = x^3 + A_2 x + B_2$.
  Now $E_X \cong_{K(B)} E_Y \iff \exists\, u \in K(B)^\times$ with $A_2 = u^4 A_1$ and $B_2 = u^6 B_1$:
  - If $A_1 B_1 \neq 0$: check $A_2 B_2 \neq 0$, $j(E_X) = j(E_Y)$, and whether $f := \frac{B_2 A_1}{B_1 A_2} \in \overline{\mathbb{Q}}(B)^\times$ is a square in $K(B)^\times$—equivalently, $\mathrm{div}(f) = 2 D$ for a divisor $D$ on $B_{\overline{\mathbb{Q}}}$ and $D \sim 0$ in $\mathrm{Pic}^0(B_K)$, which holds iff $h^0(B_{\overline{\mathbb{Q}}}, \mathcal{O}_B(D)) = 1$ (unconditionally decidable!).
  - If $B_1 = 0$ (resp. $A_1 = 0$): check $B_2 = 0$ (resp. $A_2 = 0$) and whether $A_2 / A_1$ is a $4$-th power (resp. $B_2 / B_1$ is a $6$-th power) in $K(B)^\times$ by the same $\mathrm{Pic}^0(B)$ test.
  For Jacobian $\kappa = 1$ surfaces ($X_\eta \cong_{K(B)} J(X_\eta)$ and $Y_\eta \cong_{K(B)} J(Y_\eta)$), this unconditionally decides $X_K \cong_B Y_K$.

- **Step 3 (Non-Jacobian torsors, Néron–Severi criterion, $p_g = 0$ unconditional collapse, and Tate-conditional general case):**
  Suppose $J(X_\eta) \cong_{K(B)} J(Y_\eta) =: E$ (verified in Step 2). Then $X_\eta, Y_\eta$ are $E$-torsors representing $[X_\eta], [Y_\eta] \in H^1(K(B), E)$, and
  $$
  X_\eta \cong_{K(B)} Y_\eta \;\Longleftrightarrow\; \exists\, \alpha \in \mathrm{Aut}_{\mathrm{grp}}(E / K(B)) \text{ such that } [\alpha_*(X_\eta) - Y_\eta] = 0 \in H^1(K(B), E).
  $$
  Since $|\mathrm{Aut}_{\mathrm{grp}}(E / K(B))| \in \{2, 4, 6\}$, we compute the explicit Baer-sum $E$-torsor $Z_\alpha := \alpha_*(X_\eta) - Y_\eta$ over $\overline{\mathbb{Q}}(B)$ and its minimal regular elliptic surface model $\mathcal{Z}_\alpha \to B$ over $\overline{\mathbb{Q}}$ for each $\alpha$. Now:
  $$
  [Z_\alpha] = 0 \in H^1(K(B), E) \;\Longleftrightarrow\; Z_\alpha(\overline{\mathbb{Q}}(B)) \neq \emptyset \;\Longleftrightarrow\; \gcd\!\big\{ D \cdot F : D \in \mathrm{NS}(\mathcal{Z}_{\alpha, \overline{\mathbb{Q}}}) \big\} = 1.
  $$
  Indeed, if $Z_\alpha$ has a section $S$, then $[S] \cdot F = 1$; conversely, if $D \in \mathrm{NS}(\mathcal{Z}_{\alpha, \overline{\mathbb{Q}}})$ satisfies $D \cdot F = 1$, lift $D$ to $\mathcal{L} \in \mathrm{Pic}(\mathcal{Z}_{\alpha, \overline{\mathbb{Q}}})$ and restrict to $Z_\alpha / \overline{\mathbb{Q}}(B)$ to get a degree-$1$ line bundle $\mathcal{L}|_{Z_\alpha}$. By Riemann–Roch on the smooth genus-$1$ curve $Z_\alpha$, $\dim_{\overline{\mathbb{Q}}(B)} H^0(Z_\alpha, \mathcal{L}|_{Z_\alpha}) = 1$, yielding a unique $\overline{\mathbb{Q}}(B)$-rational point of $Z_\alpha$!
  - **Unconditional $p_g = 0$ case (including all Dolgachev surfaces):** Compute $p_g(\mathcal{Z}_\alpha) = h^0(\mathcal{Z}_\alpha, \omega_{\mathcal{Z}_\alpha})$. Whenever $p_g(\mathcal{Z}_\alpha) = 0$, Lefschetz $(1,1)$ forces $\rho(\mathcal{Z}_{\alpha, \overline{\mathbb{Q}}}) = b_2(\mathcal{Z}_\alpha) = 12 \chi(\mathcal{O}_{\mathcal{Z}_\alpha}) - 2 + 4 q(\mathcal{Z}_\alpha)$, which is unconditionally known! Given $\rho(\mathcal{Z}_{\alpha, \overline{\mathbb{Q}}})$, **Poonen–Testa–van Luijk (2015, Theorem 8.38)** computes a $\mathbb{Z}$-basis of $\mathrm{NS}(\mathcal{Z}_{\alpha, \overline{\mathbb{Q}}})$ unconditionally, deciding $\gcd\{D \cdot F\} = 1$ unconditionally. (Notice that for $p_g(X) = p_g(Y) = 0$ with $q(X) = q(Y) = g(B)$—in particular all Dolgachev surfaces—$e(\mathcal{Z}_\alpha) = e(X)$ gives $\chi(\mathcal{O}_{\mathcal{Z}_\alpha}) = \chi(\mathcal{O}_X)$, so $p_g(\mathcal{Z}_\alpha) = 0$ holds automatically.)
  - **General $p_g > 0$ case:** Conditionally on the Tate conjecture over finite fields for $\mathcal{Z}_\alpha$, **Poonen–Testa–van Luijk (2015, Theorem 1.2)** computes $\mathrm{NS}(\mathcal{Z}_{\alpha, \overline{\mathbb{Q}}})$, deciding $\gcd\{D \cdot F\} = 1$. $\blacksquare$

### Complete Enriques–Kodaira Decidability Table (over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$)

| $\kappa(X)$ | Enriques–Kodaira Class | Birational Equivalence | Minimal-Model Isomorphism | Minimal-Model $D^b(\mathrm{Coh})$ | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| $-\infty$ | Rational & Ruled ($q \ge 0$) | **DECIDABLE** (Thm 17) | — | — | **UNCONDITIONAL** |
| $0$ | Abelian surfaces ($p_g=1, q=2$) | **DECIDABLE** (Thm 13, 17) | **DECIDABLE** (Thm 13) | **DECIDABLE** (Thm 13) | **UNCONDITIONAL** |
| $0$ | K3 surfaces ($p_g=1, q=0$) | **DECIDABLE** (Thm 17, 19) | **DECIDABLE** (Thm 19) | **DECIDABLE** (Thm 19) | **UNCONDITIONAL** |
| $0$ | **Enriques surfaces** ($p_g=0, q=0$) | **DECIDABLE** (**Thm 21**) | **DECIDABLE** (**Thm 21**) | **DECIDABLE** (**Thm 21**) | **UNCONDITIONAL** |
| $0$ | **Bielliptic surfaces** ($p_g=0, q=1$) | **DECIDABLE** (**Thm 21**) | **DECIDABLE** (**Thm 21**) | **DECIDABLE** (**Thm 21**) | **UNCONDITIONAL** |
| $1$ | **Properly elliptic (Jacobian)** | **DECIDABLE** (**Thm 22**) | **DECIDABLE** (**Thm 22**) | Open | **UNCONDITIONAL** |
| $1$ | **Properly elliptic ($p_g = 0$ / Dolgachev)** | **DECIDABLE** (**Thm 22**) | **DECIDABLE** (**Thm 22**) | Open | **UNCONDITIONAL** |
| $1$ | Properly elliptic (non-Jacobian, $p_g > 0$) | **DECIDABLE** (**Thm 22**) | **DECIDABLE** (**Thm 22**) | Open | **CONDITIONAL (Tate / BSD)** |
| $2$ | General type (all non-minimal models!) | **DECIDABLE** (Thm 16) | **DECIDABLE** (all models, Thm 16) | **DECIDABLE** ($K$ ample, Thm 13) | **UNCONDITIONAL** |

---

## 3. The Connected Graded Tail-Quotient Phase Transition and the Compactness Obstacle

In Theorem 18(1) of [w3_03_birational_equivalence_ncproj_and_coble.md](w3_03_birational_equivalence_ncproj_and_coble.md), we proved that **exact graded isomorphism** $A_K \cong_{\mathrm{gr}} B_K$ for **all** finitely presented **connected** $\mathbb{N}$-graded associative algebras ($A_0 = B_0 = K$, positive generator degrees) is **unconditionally decidable** over every $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$.

We now prove a **sharp phase transition** within the **connected** $\mathbb{N}$-graded world itself: passing from exact graded isomorphism to **eventual (tail) graded isomorphism** or **canonical Artin–Zhang quotient equivalence $\mathrm{QGr}(A) \simeq \mathrm{QGr}(B)$** turns a **decidable** problem into a **characteristic-free, base-immune $\Sigma^0_1$-complete** problem over **every** nonzero commutative ring $R$!

#### Theorem 23 (The Connected Graded Tail-Quotient Phase Transition — UNCONDITIONAL)

There is an explicit, computable family of pairs $(A_M, A'_M)$ of finitely presented **connected** $\mathbb{N}$-graded associative $R$-algebras—generated in **degree $1$** with **strictly homogeneous** degree-$2$ and degree-$3$ monomial and binomial relations over $\mathbb{Z}$, together with a canonical graded surjection $\pi_M : A_M \twoheadrightarrow A'_M = A_M / \langle L q_0 R \rangle$—indexed by deterministic reversible Turing machines $M$, such that for **every** nonzero commutative ring $R$ (in particular, **every** field of **every** characteristic, including $\mathbb{C}$ and $\overline{\mathbb{F}}_p$), the following six statements are **all equivalent**:

1. $M$ **halts** on the empty tape;
2. **Torsion vanishing of the kernel:** $\ker(\pi_M) \in \mathrm{Tors}(A_M)$;
3. **Eventual graded isomorphism (tail-isomorphism):** there exists $D \ge 1$ such that $(A_M)_{\ge D} \cong_{\mathrm{gr}} (A'_M)_{\ge D}$ as graded non-unital $R$-algebras;
4. **Eventual Hilbert-function equality:** for some (equivalently, every) residue field $K = R/\mathfrak{m}$ of $R$, there exists $D \ge 1$ such that $\dim_K((A_M \otimes_R K)_d) = \dim_K((A'_M \otimes_R K)_d)$ for all $d \ge D$ (equivalently, $H_{A_M \otimes_R K}(z) - H_{A'_M \otimes_R K}(z) \in \mathbb{Z}[z]$);
5. **Canonical Artin–Zhang $\mathrm{QGr}$-equivalence:** the pullback functor $\pi_M^* : \mathrm{QGr}(A'_M) \hookrightarrow \mathrm{QGr}(A_M)$ is an equivalence of $R$-linear Grothendieck abelian categories;
6. **Canonical derived $\mathrm{QGr}$-equivalence:** $L\pi_M^* : D(\mathrm{QGr}(A'_M)) \to D(\mathrm{QGr}(A_M))$ is an equivalence of $R$-linear triangulated categories.

Consequently, **all five** algebraic and categorical tail-quotient problems (2)–(6) for finitely presented **connected** $\mathbb{N}$-graded associative $R$-algebras are **unconditionally $\Sigma^0_1$-complete and undecidable** over **every** nonzero commutative ring $R$.

#### Proof (Self-Contained Blank-Feeding Reversible-TM Construction)

By Bennett (1973) and Morita (1989), the halting problem on the empty tape for **deterministic reversible Turing machines** $M = (Q, \Gamma, \delta, q_0, q_{\mathrm{halt}})$ operating on a one-way right-infinite tape (blank symbol $\square \in \Gamma$, never moving left past the left boundary, with $q_0$ having no incoming transitions and $q_{\mathrm{halt}}$ having no outgoing transitions, and $Q \setminus \{q_{\mathrm{halt}}\} = Q_{\mathrm{R}} \sqcup Q_{\mathrm{L}}$ partitioned into right-moving and left-moving states) is $\Sigma^0_1$-complete.

Define a finitely presented **homogeneous semigroup with zero** $S_M$ generated in **degree $1$** by the finite alphabet
$$
\Sigma_M \;:=\; \Gamma_L \;\sqcup\; \Gamma_R \;\sqcup\; (Q \setminus \{q_{\mathrm{halt}}\}) \;\sqcup\; \{L, R, t\},
$$
where $\Gamma_L = \{a_L : a \in \Gamma\}$ and $\Gamma_R = \{a_R : a \in \Gamma\}$ are disjoint copies of $\Gamma$, subject to the following **strictly homogeneous** degree-$2$ and degree-$3$ relations:

- **(R1) Type-enforcing zero-relations (degree $2$):**
  $$
  \begin{aligned}
  x\, L &= 0 && (\forall\, x \in \Sigma_M), \\
  R\, x &= 0,\quad t\, x = 0 && (\forall\, x \in \Sigma_M \setminus \{t\}), \\
  L\, x &= 0,\quad a_L\, x = 0 && (\forall\, a_L \in \Gamma_L,\; \forall\, x \notin \Gamma_L \sqcup (Q \setminus \{q_{\mathrm{halt}}\})), \\
  q\, x &= 0,\quad a_R\, x = 0 && (\forall\, q \in Q \setminus \{q_{\mathrm{halt}}\},\; \forall\, a_R \in \Gamma_R,\; \forall\, x \notin \Gamma_R \sqcup \{R\}).
  \end{aligned}
  $$
- **(R2) Blank-feeding relation (degree $2$):**
  $$
  R\, t \;=\; \square_R\, R.
  $$
- **(R3) Reversible Turing-machine transition relations (degrees $2$ and $3$):**
  - For every right-move transition $\delta(q, a) = (q', a', \mathrm{R})$ ($q \in Q_{\mathrm{R}}$):
    $$
    q\, a_R \;=\; \begin{cases} a'_L\, q' & \text{if } q' \neq q_{\mathrm{halt}}, \\ 0 & \text{if } q' = q_{\mathrm{halt}}. \end{cases}
    $$
  - For every left-move transition $\delta(q, a) = (q', a', \mathrm{L})$ ($q \in Q_{\mathrm{L}}$) and every $b \in \Gamma$:
    $$
    b_L\, q\, a_R \;=\; \begin{cases} q'\, b_R\, a'_R & \text{if } q' \neq q_{\mathrm{halt}}, \\ 0 & \text{if } q' = q_{\mathrm{halt}}. \end{cases}
    $$

Let $A_M := R_0[S_M] = R\langle \Sigma_M \rangle / I_M$ be the contracted semigroup algebra of $S_M$ over $R$, and let
$$
A'_M \;:=\; A_M / I_0, \qquad I_0 \;:=\; A_M \cdot (L\, q_0\, R) \cdot A_M,
$$
be the quotient by the single homogeneous degree-$3$ relation $L q_0 R = 0$, with canonical surjection $\pi_M : A_M \twoheadrightarrow A'_M$. Both $A_M$ and $A'_M$ are connected $\mathbb{N}$-graded associative $R$-algebras generated in degree $1$ that are **free $R$-modules** in every degree (with bases given by the nonzero degree-$d$ elements of $S_M$ and $S'_M := S_M / (L q_0 R = 0)$).

- **Step 1 (Exact computation of the two-sided ideal $I_0$):**
  By (R1), $x\, L = 0$ for all $x \in \Sigma_M$, so $(A_M)_{\ge 1} \cdot (L q_0 R) = 0$. Similarly, $R\, x = 0$ and $t\, x = 0$ for all $x \neq t$, so $(L q_0 R) \cdot w = 0$ for every word $w \in \Sigma_M^*$ not of the form $t^k$ ($k \ge 0$). Therefore
  $$
  I_0 \;=\; \bigoplus_{k \ge 0} R \cdot (L\, q_0\, R\, t^k).
  $$

- **Step 2 (Exact equivalence with halting: $(1) \iff \exists D,\; (I_0)_{\ge D} = 0$):**
  - *($\Rightarrow$) Suppose $M$ halts on the empty tape in $T$ steps (visiting at most $S \le T$ cells to the right of the left boundary).* Then for every $k \ge S + 1$, applying (R2) $k$ times feeds $k$ blanks into the tape:
    $$
    L\, q_0\, R\, t^k \;=\; L\, q_0\, \square_R^k\, R.
    $$
    Applying the sequence of $T$ forward transition rules (R3) simulates $M$ without ever hitting $R$ (as $k > S$), reaching a halting transition $= 0$. Hence $L q_0 R t^k = 0$ in $S_M$ for all $k \ge S + 1$, so $(I_0)_{\ge S + 4} = 0$.
  - *($\Leftarrow$) Suppose $M$ does NOT halt on the empty tape.* Consider the set $\mathcal{V} := \{L\, u_L\, q\, v_R\, R\, t^m : u \in \Gamma^*,\, q \in Q \setminus \{q_{\mathrm{halt}}\},\, v \in \Gamma^*,\, m \ge 0\}$ of complete valid configuration words, and define the map
    $$
    \Phi : \mathcal{V} \longrightarrow \mathrm{Conf}_\infty(M), \qquad \Phi(L\, u_L\, q\, v_R\, R\, t^m) \;:=\; u\, q\, v\, \square^\infty,
    $$
    sending each word to the corresponding one-way infinite-tape configuration of $M$. Observe:
    1. Every relation (R2) ($R t = \square_R R$) leaves $\Phi$ **strictly invariant** ($\Phi(w) = \Phi(w')$), because trailing $\square_R$'s before $R$ merge into $\square^\infty$.
    2. Every non-halting relation (R3) moves $\Phi(w)$ by one forward or backward step along the unique deterministic **reversible** orbit of $M$ in $\mathrm{Conf}_\infty(M)$.
    3. No relation (R1) applies to any word in $\mathcal{V}$, and a halting zero-relation in (R3) applies to $w \in \mathcal{V}$ only if $\Phi(w)$ transitions to $q_{\mathrm{halt}}$ in one step.
    Because $M$ is reversible and $q_0$ has no incoming transitions, the forward orbit of $\Phi(L q_0 R t^k) = q_0 \square^\infty$ in $\mathrm{Conf}_\infty(M)$ is the **entire** connected component of $q_0 \square^\infty$ under (R2)–(R3). Since $M$ does not halt on $q_0 \square^\infty$, no word equivalent to $L q_0 R t^k$ in $S_M$ can ever trigger a halting zero-relation. Thus $L q_0 R t^k \neq 0$ in $S_M$ for **every** $k \ge 0$, so $(I_0)_d \cong R$ is free of rank $1$ for **every** $d \ge 3$!

- **Step 3 (Equivalence of (1)–(6)):**
  - $(1) \implies (2)$: If $(I_0)_{\ge D} = 0$, then $I_0 \in \mathrm{Tors}(A_M)$.
  - $(2) \implies (3), (5), (6)$: If $I_0 \in \mathrm{Tors}(A_M)$, applying the torsion condition to the generator $L q_0 R \in I_0$ gives $D \ge 1$ with $(L q_0 R) \cdot (A_M)_{\ge D} = 0$, hence $(I_0)_{\ge D + 3} = 0$. Then $\pi_M$ restricts to a graded isomorphism $(A_M)_{\ge D + 3} \xrightarrow{\sim} (A'_M)_{\ge D + 3}$ (giving (3)), and since $\ker(\pi_M) = I_0$ is torsion, the exact quotient $\pi_M^*$ identifies $\mathrm{QGr}(A'_M) \xrightarrow{\sim} \mathrm{QGr}(A_M)$ and $D(\mathrm{QGr}(A'_M)) \xrightarrow{\sim} D(\mathrm{QGr}(A_M))$ (giving (5) and (6)).
  - $(3) \implies (4)$: Base-changing any graded isomorphism $(A_M)_{\ge D} \cong_{\mathrm{gr}} (A'_M)_{\ge D}$ to a residue field $K = R/\mathfrak{m}$ gives $\dim_K((A_M \otimes_R K)_d) = \dim_K((A'_M \otimes_R K)_d)$ for all $d \ge D$.
  - $(4) \implies (1)$: Because $A_M$ and $A'_M$ are free $R$-modules with bases $S_M \setminus \{0\}$ and $S'_M \setminus \{0\}$, we have $\dim_K((A_M \otimes_R K)_d) - \dim_K((A'_M \otimes_R K)_d) = \dim_K((I_0 \otimes_R K)_d) = 1$ for all $d \ge 3$ whenever $M$ does not halt (Step 2), contradicting (4).
  - $(5) \implies (2)$ and $(6) \implies (2)$: If $\pi_M^*$ (or $L\pi_M^*$) is an equivalence, then for the canonical surjection $\pi(A_M) \twoheadrightarrow \pi(A'_M) = \pi_M^*(\pi(A'_M))$ in $\mathrm{QGr}(A_M)$ (whose kernel is $\pi(I_0)$), the counit $\pi_M^* \circ (\pi_M)_* \to \mathrm{id}$ is an isomorphism on $\pi(A_M)$, forcing $\pi(I_0) = 0$ in $\mathrm{QGr}(A_M)$, i.e., $I_0 \in \mathrm{Tors}(A_M)$.

  Finally, each of (2)–(6) is $\Sigma^0_1$ (by Theorem 18(1), checking $(I_0)_d = 0$ in degree $d$ is finite linear algebra over the prime ring), so all five are $\Sigma^0_1$-complete over every nonzero commutative ring $R$. $\blacksquare$

#### Proposition 23.1 (The Compactness Obstacle for Global Connected Nilpotency $\mathrm{QGr}(B) = 0$ — UNCONDITIONAL)

For any finitely presented homogeneous semigroup with zero $S = \langle \Sigma \mid u_i = v_i\; (|u_i| = |v_i|),\; w_j = 0 \rangle$ and any nonzero commutative ring $R$, let $X_S \subseteq \Sigma^{\mathbb{Z}}$ be the closed shift-invariant subshift of bi-infinite words whose every finite subword is nonzero in $S$. Then:
$$
\mathrm{QGr}(R_0[S]) = 0 \;\Longleftrightarrow\; \exists\, D \ge 1,\; S^D = 0 \;\Longleftrightarrow\; X_S = \emptyset.
$$
In particular, no single-head Turing machine encoding into $S$ (whose tape length grows unboundedly on non-halting runs) can satisfy $S^D = 0 \iff M$ halts without a mechanism that eliminates head-free shift-accumulation points in $X_S$.

#### Proof

By Theorem 18(3), $\mathrm{QGr}(R_0[S]) = 0 \iff \exists D \ge 1,\; (R_0[S])_{\ge D} = 0 \iff \exists D \ge 1,\; S^D = 0$. If $S^D = 0$, no word of length $D$ is nonzero, so $X_S = \emptyset$. Conversely, if $S^D \neq 0$ for every $D \ge 1$, then the finite-branching tree of nonzero words centered at index $0$ is infinite; by König's Lemma, it contains a bi-infinite branch $W \in X_S$. In any single-head Turing encoding with growing tape, shifting a sequence of non-halting configurations away from the head produces an accumulation point $W' \in X_S$ containing no state symbol. $\blacksquare$

> **Frontier Note on Connected $\mathrm{QGr}(B) = 0$.** Theorem 23 proves that the **connected** tail-quotient phase transition (from decidable $A \cong_{\mathrm{gr}} B$ to $\Sigma^0_1$-complete tail/quotient equivalence) already occurs with elementary degree-$2$/$3$ relations via the blank-feeding ideal $I_0$, while Proposition 23.1 explains why proving $\Sigma^0_1$-completeness of **global** connected nilpotency $\mathrm{QGr}(B) = 0$ (i.e. $X_S = \emptyset$) requires either aperiodic geometric tiling complexes (in the spirit of Ivanov–Pogodaev and Kanel-Belov) or genuinely non-binomial linear algebra.

---

## 4. Higher-Dimensional $\kappa = 0$: Hyperkähler $\mathrm{K3}^{[n]}$-Type & Markman's Monodromy

Finally, we test whether the **Discriminant-Kernel Bypass** of Theorem 19 extends to higher-dimensional $\kappa = 0$ manifolds, specifically **irreducible holomorphic symplectic (hyperkähler) manifolds $X$ of $\mathrm{K3}^{[n]}$-type** ($n \ge 2$).

Recall that for $X$ of $\mathrm{K3}^{[n]}$-type ($n \ge 2$), the second cohomology lattice $(H^2(X_{\mathbb{C}}, \mathbb{Z}), q_X)$ with the Beauville–Bogomolov–Fujiki (BBF) form is isometric to $U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus \langle -2(n-1) \rangle$, with discriminant group $A_{H^2} \cong \mathbb{Z}/2(n-1)\mathbb{Z}$. Let $L := \mathrm{NS}(X_{\overline{\mathbb{Q}}}) = H^2(X_{\mathbb{C}}, \mathbb{Z}) \cap H^{1,1}(X_{\mathbb{C}})$ and $T(X) := L^\perp \subset H^2(X_{\mathbb{C}}, \mathbb{Z})$.

#### Theorem 24 (Discriminant-Kernel Monodromy Lemma & Conditional $\mathrm{K3}^{[n]}$-Type Collapse — UNCONDITIONAL + CONDITIONAL)

Let $X, Y/\mathbb{Q}$ be smooth projective hyperkähler manifolds of $\mathrm{K3}^{[n]}$-type ($n \ge 2$), and let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$.

1. **(Discriminant-Kernel Monodromy Lemma — UNCONDITIONAL):** Every isometry $g \in G := \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$ extends by $+\mathrm{id}_{T(X)}$ to a Hodge isometry $\tilde{g} \in \mathrm{O}^+(H^2(X_{\mathbb{C}}, \mathbb{Z}))$ that acts as $+\mathrm{id}$ on $A_{H^2(X_{\mathbb{C}}, \mathbb{Z})}$, and therefore **automatically lies in Markman's monodromy group $\mathrm{Mon}^2(X)$**.
2. **(Conditional $\mathrm{K3}^{[n]}$-Type Isomorphism Collapse — CONDITIONAL):** Assume an effective algorithm computing:
   - **(H1)** a $\mathbb{Z}$-basis of $L = \mathrm{NS}(X_{\overline{\mathbb{Q}}})$, the BBF form $q_X|_L$, and the class $H_X = \mathcal{O}_X(1) \in L$; and
   - **(H2)** a finite rational polyhedral fundamental domain $\Pi_X \subset \mathrm{Nef}(X_{\mathbb{C}})$ for the action of $G_{\mathrm{Aut}} := \{g \in G : g(\mathrm{Amp}(X_{\mathbb{C}})) = \mathrm{Amp}(X_{\mathbb{C}})\}$ on $\mathrm{Nef}(X_{\mathbb{C}})$ (whose existence is proved unconditionally by Markman–Yoshioka 2015 and Amerik–Verbitsky 2017).

   Then unpolarized isomorphism $X_K \cong_K Y_K$ is **decidable** over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$.

#### Proof

1. By Nikulin (1979, Proposition 1.5.1), $g \in G = \ker(\mathrm{O}^+(L) \to \mathrm{O}(A_L))$ extends by $+\mathrm{id}_{T(X)}$ to an isometry $\tilde{g} \in \mathrm{O}^+(H^2(X_{\mathbb{C}}, \mathbb{Z}))$, which automatically preserves $H^{2,0}(X_{\mathbb{C}}) \subset T(X)_{\mathbb{C}}$. Since $L \oplus T(X) \subseteq H^2(X_{\mathbb{C}}, \mathbb{Z})$ has finite index, dualizing gives $H^2(X_{\mathbb{C}}, \mathbb{Z})^\vee \subseteq L^\vee \oplus T(X)^\vee$. Writing any $x \in H^2(X_{\mathbb{C}}, \mathbb{Z})^\vee$ as $x = x_L + x_T$ ($x_L \in L^\vee, x_T \in T(X)^\vee$), we have
   $$
   \tilde{g}(x) - x = (g(x_L) - x_L) + 0 \in L \subseteq H^2(X_{\mathbb{C}}, \mathbb{Z}).
   $$
   Hence $\tilde{g}$ acts as $+\mathrm{id}$ on $A_{H^2(X_{\mathbb{C}}, \mathbb{Z})}$. By **Markman (2011, Lemma 9.2)**, $\mathrm{Mon}^2(X) = \{\gamma \in \mathrm{O}^+(H^2(X_{\mathbb{C}}, \mathbb{Z})) : \gamma|_{A_{H^2}} = \pm \mathrm{id}\}$, so $\tilde{g} \in \mathrm{Mon}^2(X)$ automatically!
2. By **Verbitsky's Global Torelli Theorem (2013)** and **Markman (2011, Theorem 1.3)**, every $g \in G_{\mathrm{Aut}}$ extends via Part 1 to a Hodge isometry $\tilde{g} \in \mathrm{Mon}^2(X)$ preserving $\mathrm{Amp}(X_{\mathbb{C}})$, hence is induced by a regular automorphism $\alpha \in \mathrm{Aut}(X_{\mathbb{C}})$. Therefore $G_{\mathrm{Aut}} \subseteq \mathrm{im}(\mathrm{Aut}(X_{\mathbb{C}}) \to \mathrm{O}^+(L))$. Because $G_{\mathrm{Aut}}$ has finite index in $\mathrm{im}(\mathrm{Aut}(X_{\mathbb{C}}) \to \mathrm{O}^+(L))$, Markman–Yoshioka (2015) and Amerik–Verbitsky (2017) guarantee that a finite rational polyhedral fundamental domain $\Pi_X$ for $G_{\mathrm{Aut}}$ on $\mathrm{Nef}(X_{\mathbb{C}})$ exists. Given (H1) and (H2), the exact **Kawamata–Morrison Cone-Collapse Theorem (Theorem 15 of [w3_02_breaching_frobenius_and_projective_walls.md](w3_02_breaching_frobenius_and_projective_walls.md))** enumerates the finitely many integral classes $D \in \Pi_X \cap \mathrm{Amp}(X) \cap L$ with Fujiki degree $q_X(D) = q_Y(H_Y)$ (using $\int_X D^{2n} = (2n-1)!!\, q_X(D)^n$), reducing $X_K \cong_K Y_K$ to finitely many computable Hilbert/Isom-scheme checks! $\blacksquare$

> **Exact Two-Part Obstruction Separating K3 ($n=1$) from $\mathrm{K3}^{[n]}$ ($n \ge 2$).** Part 1 shows that **monodromy is NOT the obstacle**—the discriminant-kernel bypass clears Markman's monodromy condition automatically! The two exact remaining obstacles to an unconditional $\mathrm{K3}^{[n]}$ theorem are: (1) lifting Charles (2014) + Poonen–Testa–van Luijk (2015) from surfaces to $2n$-folds to compute $(L, q_X|_L)$ effectively; and (2) replacing the elementary $(-2)$-reflection loop of Theorem 19 Step 3, since for $n \ge 2$, Bayer–Hassett–Tschinkel / Mongardi wall divisors depend on their divisibility in $H^2(X, \mathbb{Z})$ (not just $L$) and their reflections need not lie in $G$ or preserve $\mathrm{Amp}(X)$ (reflecting instead across Mukai flops into birational models).

---

## 5. Kill Log (Adversarial Self-Audit)

Every draft lemma and construction was aggressively attacked before acceptance. The following five drafts were **killed** or **refined**:

1. **KILLED — Naive $(-2)$-Reflection Directly on $\mathrm{Num}(X)$ for Enriques Surfaces:**
   - *Draft:* Apply the K3 greedy $(-2)$-reflection loop directly to $(-2)$-vectors of $\mathrm{Num}(X) \cong U \oplus E_8(-1)$ without lifting to $\widetilde{X}$.
   - *Kill:* On an Enriques surface, Riemann–Roch gives $h^0(v) + h^0(K_X - v) \ge \chi(\mathcal{O}_X) + \frac{v^2}{2} = 0$ for $v^2 = -2$, so $(-2)$-vectors in $\mathrm{Num}(X)$ need **not** be effective (a general unnodal Enriques surface has no $(-2)$-curves at all!), and their reflections do not lie in $\Gamma(2)$.
   - *Fix:* Lifted to $\widetilde{L} = \mathrm{NS}(\widetilde{X})$ and proved the **$\sigma$-Equivariant Disjoint $(-2)$-Pair Lemma** (Theorem 21, Claim 2), using $2$-evenness of $L^+ \cong U(2) \oplus E_8(-2)$ and fixed-point-freeness of $\sigma_X$ to guarantee $\delta \cdot \sigma_X^*(\delta) = 0$ and $r_\delta = s_\delta \circ s_{\sigma_X^*(\delta)} \in G_\sigma$.

2. **KILLED — Unconditional Period-Interval Upper Bound on $\rho(\mathcal{Z}_{\overline{\mathbb{Q}}})$ for $p_g > 0$ Elliptic Surfaces:**
   - *Draft:* Upper-bound $\rho(\mathcal{Z}_{\overline{\mathbb{Q}}})$ unconditionally by certified numerical integration of $H^{2,0}(\mathcal{Z}_{\mathbb{C}})$ over a triangulation of $H^2(\mathcal{Z}_{\mathbb{C}}, \mathbb{Z})$.
   - *Kill:* When $p_g > 0$, certifying that a transcendental $(1,1)$-class is not orthogonal to $H^{2,0}$ requires certifying $\mathbb{Q}$-linear independence of complex periods, which interval arithmetic cannot do.
   - *Fix:* Isolated the **unconditional** $p_g = 0$ regime (where $\rho = b_2$ is known unconditionally, covering all Dolgachev surfaces!) and stated the $p_g > 0$ non-Jacobian $\kappa = 1$ theorem **honestly as conditional on the Tate conjecture** (Theorem 22(3)).

3. **KILLED — Naive Homogenization of $R[G_w]$ ($x_i y_i = t^2, u_j(x, y) = t^{\ell_j}$) for Connected $\mathrm{QGr}$:**
   - *Draft:* Homogenize the Adyan–Rabin group algebra $R[G_w]$ with a central degree-$1$ generator $t$ to get $\mathrm{QGr}(A_w) \simeq_R \mathrm{Mod}(R[G_w])$.
   - *Kill:* The quotient $A_w / (t)$ is **not** nilpotent ($x_1^N \neq 0$ in $A_w / (t)$ for all $N$), so $M[t^{-1}] = 0$ does not imply $M \in \mathrm{Tors}(A_w)$; forcing $A_w / (t)$ to be nilpotent would force $R[G_w]$ to be finitely generated over $R$, hence $|G_w| < \infty$.

4. **KILLED — Symmetric Block-Merging $R L = \square \square$ for Global Connected Nilpotency $\mathrm{QGr}(B_M) = 0$:**
   - *Draft:* Use $\square \square = R L$ so $\square^{2k} = R (L \square^{2k-4} R) L$ spawns a Turing machine inside pure blank words $\square^{2k}$.
   - *Kill:* Because associative algebra relations are symmetric, $R L = \square \square$ also merges two running blocks $(L \dots q_2 \dots R)(L q_3 \dots R)$ into a two-head block where $q_2$ writes onto $q_3$'s tape and can trigger $q_{\mathrm{halt}} = 0$ even when $M$ does not halt on empty tape.

5. **KILLED — Boundary-Stuck Mortal Reversible TM Without Blank-Feeding:**
   - *Draft:* Encode a mortal reversible TM in $\Gamma_L^* Q \Gamma_R^*$ to make $J_M = \langle Q \rangle$ nilpotent iff $M$ is mortal.
   - *Kill:* A finite word $q v_R \in Q \Gamma_R^*$ of length $D$ with no $\Gamma_L$-letter to the left of $q$ gets stuck if $M$ attempts to move left, preventing $q v_R = 0$ even when $M$ is mortal.
   - *Fix:* Replaced by the **Blank-Feeding Reversible-TM algebra** $A_M$ with $R t = \square_R R$ and two-sided ideal $I_0 = A_M \cdot (L q_0 R) \cdot A_M = \bigoplus_{k \ge 0} R \cdot (L q_0 R t^k)$ (Theorem 23), plus the exact **Compactness Obstacle (Proposition 23.1)**.
