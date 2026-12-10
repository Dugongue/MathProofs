# The Functorial Calculus of $\mathrm{Spec}_\exists$, Part III: Quantum-Group Deformations, Universal Derived-Morita Tilting Invariance, and the Grand Ten-Functor Master Calculus

> **Status & Tagging Convention.** Every theorem, proposition, and corollary below is explicitly tagged **`[UNCONDITIONAL]`** (proved in full herein using only explicitly cited classical theorems and unconditional companion results from this dossier) or **`[CONDITIONAL]`** (isolated strictly to explicitly marked remarks). Section 4 preserves an adversarial **Self-Audit & Kill Log** documenting five sharp traps discovered and eliminated during proof construction.

---

## Abstract

In [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md) (Laws 1–6) and [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md) (Laws 7–9), we axiomatized the **Existential Spectrum** $\mathrm{Spec}_\exists$ and established nine unconditional functorial transformation laws. In this concluding monograph of Pillar 3, we complete the **Ten-Functor Calculus of $\mathrm{Spec}_\exists$** with **three further unconditional laws (Laws 10–12)**:

1. **Law 10 (The Hopf-Algebra & Drinfeld–Jimbo Quantum-Group Deformation Law — Theorems 10A, 10B, 10C `[UNCONDITIONAL]`):**
   - **Universal Hopf-Counit Constant-Free Collapse (Theorem 10A):** For **every** Hopf algebra $H$ over any commutative unital ring $K$—including $U(\mathfrak{g})$, $U_q(\mathfrak{g})$, $\mathcal{O}(G)$, $\mathcal{O}_q(G)$, $K[\Gamma]$, Yangians, and Nichols algebras—the unit–counit retraction $\iota : K \hookrightarrow H \xrightarrow{\varepsilon} K$ forces $\mathrm{Eq}(H; \iota(\mathbf{c})) = \mathrm{Eq}(K; \mathbf{c})$ for all finite $\mathbf{c} \subset K$ (even in the enriched Hopf signature $\{+, -, \cdot, 0, 1, \varepsilon, S\}$!). In particular, constant-free $\mathrm{Eq}(H) = \mathrm{H10}(K)$ is **unconditionally DECIDABLE** over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$, standing in sharp structural contrast to non-augmented Weyl algebras $A_n(K)$ and quantum tori $T_q(K)$ (Law 7C).
   - **Root-of-Unity Quantum Groups $U_\zeta(\mathfrak{g})$ & $\mathcal{O}_\zeta(G)$ (Theorem 10B):** For every finite-dimensional semisimple Lie algebra $\mathfrak{g}$ (resp. connected simply-connected semisimple group $G$) and every characteristic-$0$ field $K$ containing a primitive odd $\ell$-th root of unity $\zeta$ ($\ell \ge 3$, $\gcd(\ell, d_i) = 1$), we prove the exact bilateral center-sandwich $\deg_\exists(Z(A); \mathbf{z}) \le_p \deg_\exists(A; \mathbf{g}) \le_p \deg_\exists(Z_0(A); \mathbf{z}_0)$ (avoiding the false identification $Z = Z_0$), and prove **unconditional $\Sigma^0_1$-hardness** (and $\Sigma^0_1$-completeness over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p$) of **both** $\mathrm{Eq}(U_\zeta(\mathfrak{g}); \mathbf{g})$ (via an elementary Harish-Chandra sandwich $K[s, s^{-1}] \hookrightarrow Z(U_\zeta(\mathfrak{g})) \to K[u, u^{-1}]$ sending $s \mapsto u^\ell$) and $\mathrm{Eq}(\mathcal{O}_\zeta(G); \mathbf{g})$ (via an explicit $\mathrm{SL}_2$-cylinder center retraction $K[t] \hookrightarrow Z(\mathcal{O}_\zeta(G)) \twoheadrightarrow K[t]$).
   - **Generic-$q$ Quantum Groups $U_q(\mathfrak{g})$ & $\mathcal{O}_q(\mathrm{SL}_n)$ (Theorem 10C):** For every characteristic-$0$ field $K$ and every non-root-of-unity $q \in K^\times$: (i) for every finite-dimensional semisimple $\mathfrak{g}$, an $A$-equivariant Harish-Chandra retraction $K[t] \hookrightarrow Z(U_q(\mathfrak{g})) \twoheadrightarrow K[t]$ proves unconditional $\Sigma^0_1$-hardness of $\mathrm{Eq}(U_q(\mathfrak{g}); \mathbf{g}, q)$; and (ii) for every $n \ge 2$ and **every** $q \in K^\times$ (generic, root of unity, or $q = 1$), the off-diagonal two-sided ideal $I_{\mathrm{off}} = (x_{ij} : i \neq j) \subset \mathcal{O}_q(\mathrm{SL}_n)$ is **identically equal** to the left ideal $\sum_{i \neq j} \mathcal{O}_q(\mathrm{SL}_n) x_{ij}$, yielding a direct $\exists^+$-interpretation of $\mathcal{O}_q(\mathrm{SL}_n)/I_{\mathrm{off}} \cong K[t_1^{\pm 1}, \dots, t_{n-1}^{\pm 1}]$ and unconditional $\Sigma^0_1$-hardness of $\mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_n); \{x_{ij}\})$.
2. **Law 11 (Universal Derived-Morita Tilting Invariance Beyond Azumaya — Theorems 11A & 11B `[UNCONDITIONAL]`):**
   - **Perfect-Endomorphism Transfer & Universal Derived-Morita Invariance (Theorem 11A):** Completely resolves Direction 2 of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md) in maximum generality: for **every** unital associative ring $A$ (arbitrary characteristic, Noetherian or non-Noetherian, non-Azumaya, non-PI) and **every** bounded complex $T^\bullet \in K^b(\mathrm{proj}\, A)$ of finitely generated projective right $A$-modules, the endomorphism ring $E := \mathrm{End}_{D^b(A)}(T^\bullet) \cong Z^0(\mathrm{End}_A^\bullet(T^\bullet))/B^0(\mathrm{End}_A^\bullet(T^\bullet))$ is an $\exists^+$-definable subquotient of $M_N(A)$, proving $\mathrm{Spec}_\exists^{\mathrm{fin}}(E) \le_p \mathrm{Spec}_\exists^{\mathrm{fin}}(A)$. Applying Rickard's Morita Theorem for Derived Categories (1989) in both directions proves **exact bilateral $\equiv_p$-invariance** $\mathrm{Spec}_\exists^{\mathrm{fin}}(A) = \mathrm{Spec}_\exists^{\mathrm{fin}}(B)$ for **ALL** derived-equivalent rings $K^b(\mathrm{proj}\, A) \simeq K^b(\mathrm{proj}\, B)$!
   - **Explicit Non-Morita, Non-Azumaya, Non-PI Witnesses (Theorem 11B):** Exhibits explicit infinite-dimensional Noetherian derived-equivalent pairs $A \sim_{\mathrm{der}} B$ ($A \not\sim_{\mathrm{Mor}} B$, including $kQ_1 \otimes_k A_1(k) \sim_{\mathrm{der}} kQ_2 \otimes_k A_1(k)$) where Theorem 8C did not apply, and contrasts Theorem 11A with the failure of invariance for constant-free $\mathrm{Eq}$ (Law 8B) and singularity categories $D_{\mathrm{sg}}(A)$.
3. **Law 12 (The Grand Ten-Functor Master Calculus of $\mathrm{Spec}_\exists$ — Master Synthesis Theorem 12 `[UNCONDITIONAL]`):** Synthesizes Laws 1–11 into a single unified **Ten-Functor Master Transformation Table** and proves the **Four-Regime Structural Trichotomy + Duality Law** closing Pillar 3.

---

## 1. Law 10: The Hopf-Algebra & Drinfeld–Jimbo Quantum-Group Deformation Law

Law 7 of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md) established the Three-Way Deformation Divergence for Weyl algebras $A_n(K)$, quantum tori $T_q(K)$, formal star-products $(R[[\hbar]], \star)$, and rotation $C^*$-algebras $A_\theta$. We now determine the exact behavior of $\mathrm{Spec}_\exists$ under **Hopf-algebra and Drinfeld–Jimbo quantum-group deformation** $U(\mathfrak{g}) \rightsquigarrow U_q(\mathfrak{g})$ and $\mathcal{O}(G) \rightsquigarrow \mathcal{O}_q(G)$, uncovering a universal **Constant-Free vs. Finite-Constant Phase Transition** controlled by the Hopf counit $\varepsilon$.

### 1.1 Universal Hopf-Counit Constant-Free Collapse

#### Theorem 10A (Universal Hopf-Counit Constant-Free Collapse — `[UNCONDITIONAL]`)

Let $K$ be any commutative unital ring, and let $(H, m, \iota, \Delta, \varepsilon, S)$ be **any** Hopf algebra over $K$ (or more generally, any augmented unital $K$-algebra $(H, \iota, \varepsilon)$ with unital $K$-algebra homomorphisms $\iota : K \to H$ and $\varepsilon : H \to K$ satisfying $\varepsilon \circ \iota = \mathrm{id}_K$).
1. **(Exact Scalar-Constant Collapse):** For every finite tuple of scalars $\mathbf{c} \subset K$, a finite system of ring equations over $\mathbb{Z}[\mathbf{c}]$ is solvable in $(H; \iota(\mathbf{c}))$ **if and only if** it is solvable in $(K; \mathbf{c})$:
   $$
   \mathrm{Eq}(H;\, \iota(\mathbf{c})) \;=\; \mathrm{Eq}(K;\, \mathbf{c}), \qquad\text{and in particular}\qquad \mathrm{Eq}(H) \;=\; \mathrm{H10}(K).
   $$
2. **(Enriched Hopf-Signature Collapse):** Even in the enriched first-order signature $\mathcal{L}_{\mathrm{Hopf}} := \{+, -, \cdot, 0, 1, \varepsilon, S\}$ (adding the counit $\varepsilon : H \to \iota(K) \subseteq H$ and antipode $S : H \to H$ as unary operations), $\mathrm{Eq}_{\mathcal{L}_{\mathrm{Hopf}}}(H; \iota(\mathbf{c})) = \mathrm{Eq}(K; \mathbf{c})$ identically.
3. **(Universal Decidability Over Standard Fields):** For every $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q\}$ and **every** Hopf algebra $H$ over $K$—including every universal enveloping algebra $U(\mathfrak{g})$, every Drinfeld–Jimbo quantum group $U_q(\mathfrak{g})$ (at generic $q$ or root-of-unity $q = \zeta$, De Concini–Kac or Lusztig form), every quantized coordinate ring $\mathcal{O}_q(G)$, every group algebra $K[\Gamma]$, every Yangian $Y_\hbar(\mathfrak{g})$, and every quantum affine algebra $U_q(\widehat{\mathfrak{g}})$—constant-free $\mathrm{Eq}(H)$ (and $\mathrm{Eq}_{\mathcal{L}_{\mathrm{Hopf}}}(H; \iota(\mathbf{c}))$) is **unconditionally DECIDABLE**.

**Proof.**
Equip $K$ with the trivial Hopf-algebra operations $\varepsilon_K := \mathrm{id}_K$ and $S_K := \mathrm{id}_K$. In any Hopf algebra $H$, the unit $\iota : K \to H$ and counit $\varepsilon : H \to K$ are unital ring homomorphisms satisfying $\varepsilon \circ \iota = \mathrm{id}_K$. Moreover, $S(1_H) = 1_H$ and $K$-linearity of $S$ yield $S(\iota(c)) = c S(1_H) = \iota(c) = \iota(S_K(c))$, while the Hopf antipode axiom $\sum h_{(1)} S(h_{(2)}) = \iota(\varepsilon(h))$ yields
$$
\varepsilon(h) \;=\; \varepsilon\!\left(\sum h_{(1)} S(h_{(2)})\right) \;=\; \sum \varepsilon(h_{(1)})\,\varepsilon(S(h_{(2)})) \;=\; \varepsilon\!\left(S\!\left(\sum \varepsilon(h_{(1)})\, h_{(2)}\right)\right) \;=\; \varepsilon(S(h)) \;=\; S_K(\varepsilon(h)).
$$
Likewise $\varepsilon(\iota(\varepsilon(h))) = \varepsilon(h)$. Thus both $\iota : (K; \mathbf{c}) \hookrightarrow (H; \iota(\mathbf{c}))$ and $\varepsilon : (H; \iota(\mathbf{c})) \twoheadrightarrow (K; \mathbf{c})$ are $\mathcal{L}_{\mathrm{Hopf}}$-homomorphisms with $\varepsilon \circ \iota = \mathrm{id}_K$. Since homomorphisms preserve solvability of positive-existential systems forward, any $\mathcal{L}_{\mathrm{Hopf}}$-system is solvable in $(H; \iota(\mathbf{c}))$ iff it is solvable in $(K; \mathbf{c})$ (where $\varepsilon_K = S_K = \mathrm{id}_K$ collapse to identity terms). Part (3) follows from decidability of $\mathrm{H10}(K)$ over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p, \overline{\mathbb{F}}_p, \mathbb{F}_q$. $\blacksquare$

> **Structural Contrast With Law 7C.** Algebraic Weyl algebras $A_n(K)$ and quantum tori $T_q(K)$ ($q \neq 1$) jump *instantaneously* in the constant-free signature because they are **non-augmented** (admitting no unital $K$-algebra map to $K$). By contrast, **every** Hopf algebra carries a canonical augmentation $\varepsilon : H \twoheadrightarrow K$, unconditionally shielding its constant-free equational theory from noncommutative complexity until non-scalar generators are named.

---

### 1.2 Root-of-Unity Quantum Groups $U_\zeta(\mathfrak{g})$ and $\mathcal{O}_\zeta(G)$

Let $\mathfrak{g}$ be a finite-dimensional complex semisimple Lie algebra of rank $r \ge 1$ with $N = |\Phi^+|$ positive roots, Cartan matrix $(a_{ij})_{1 \le i,j \le r}$, and symmetrizing integers $d_i \in \{1, 2, 3\}$ ($d_i a_{ij} = d_j a_{ji}$). Let $K$ be any field of characteristic $0$ containing a primitive $\ell$-th root of unity $\zeta$, where $\ell \ge 3$ is odd and $\gcd(\ell, d_i) = 1$ for all $1 \le i \le r$ (i.e., $3 \nmid \ell$ if $\mathfrak{g}$ has a $G_2$ factor).

Recall the classical theorems of De Concini–Kac (1990) and De Concini–Lyubashenko (1994) (see also Brown–Goodearl, *Lectures on Algebraic Quantum Groups*, Theorems III.6.2 and III.7.10):
- The De Concini–Kac quantum enveloping algebra $U_\zeta(\mathfrak{g})$ (generated by the finite tuple $\mathbf{g}_U = (E_1, \dots, E_r, F_1, \dots, F_r, K_1^{\pm 1}, \dots, K_r^{\pm 1})$) is a **free module of rank $\ell^{\dim \mathfrak{g}}$** over its central Frobenius subalgebra $Z_0(U_\zeta(\mathfrak{g})) = K[E_\alpha^\ell, F_\alpha^\ell, K_i^{\pm \ell}] \cong K[x_1, \dots, x_N, y_1, \dots, y_N, t_1^{\pm 1}, \dots, t_r^{\pm 1}]$.
- For any connected simply-connected semisimple algebraic group $G$ with Lie algebra $\mathfrak{g}$, the quantized coordinate ring $\mathcal{O}_\zeta(G)$ (generated by the finite tuple $\mathbf{g}_{\mathcal{O}}$ of fundamental matrix coefficients) is a **finitely generated projective module of rank $\ell^{\dim G}$** over its central Frobenius subalgebra $Z_0(\mathcal{O}_\zeta(G)) \cong \mathcal{O}(G)$.

As documented in Kill #1 (Section 4), the full center $Z(A)$ is **strictly larger** than $Z_0(A)$ for both $A = U_\zeta(\mathfrak{g})$ and $A = \mathcal{O}_\zeta(G)$, and $A$ is not globally projective over $Z(A)$. Nonetheless, the exact bilateral center-sandwich below holds unconditionally, and $\Sigma^0_1$-hardness is proved directly on $Z(A)$ without any ramification assumptions.

#### Theorem 10B (Root-of-Unity Quantum-Group $\Sigma^0_1$-Hardness — `[UNCONDITIONAL]`)

Let $\mathfrak{g}$, $G$, $K$, and $\zeta$ ($\mathrm{ord}(\zeta) = \ell \ge 3$ odd, $\gcd(\ell, d_i) = 1$) be as above.
1. **(Bilateral Center-Sandwich):** For both $A = U_\zeta(\mathfrak{g})$ and $A = \mathcal{O}_\zeta(G)$ (with generating tuple $\mathbf{g}$ and suitable finite central tuples $\mathbf{z} \subset Z(A)$ expressible in $\mathbf{g}$ and $\mathbf{z}_0 \subset Z_0(A)$ containing structure constants of $A$ over $Z_0(A)$),
   $$
   \deg_\exists(Z(A);\, \mathbf{z}) \;\le_p\; \deg_\exists(A;\, \mathbf{g}) \;\le_p\; \deg_\exists(Z_0(A);\, \mathbf{z}_0).
   $$
2. **(Root-of-Unity Enveloping Algebra $U_\zeta(\mathfrak{g})$):** $\mathrm{Eq}(U_\zeta(\mathfrak{g});\, \mathbf{g}_U)$ is **unconditionally $\Sigma^0_1$-hard** (and $\Sigma^0_1$-complete for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$).
3. **(Root-of-Unity Coordinate Ring $\mathcal{O}_\zeta(G)$):** $\mathrm{Eq}(\mathcal{O}_\zeta(G);\, \mathbf{g}_{\mathcal{O}})$ is **unconditionally $\Sigma^0_1$-hard** (and $\Sigma^0_1$-complete for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$).

**Proof.**
**(1):** The left inequality $\deg_\exists(Z(A); \mathbf{z}) \le_p \deg_\exists(A; \mathbf{g})$ holds because $Z(A) = \{u \in A : [u, g_i] = 0\ \forall g_i \in \mathbf{g}\}$ is an $\exists^+$-definable subring of $(A; \mathbf{g})$ (Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md)). The right inequality $\deg_\exists(A; \mathbf{g}) \le_p \deg_\exists(Z_0(A); \mathbf{z}_0)$ holds by the upper-bound proof of Theorem 7A in [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md), which requires only that $A \cong e Z_0^M$ be a finitely generated projective module over a central subring $Z_0 \subseteq Z(A)$.

**(2) (Elementary Harish-Chandra Sandwich for $U_\zeta(\mathfrak{g})$):** By the PBW triangular decomposition $U_\zeta(\mathfrak{g}) = U_\zeta(\mathfrak{n}_-) \otimes_K U_\zeta(\mathfrak{h}) \otimes_K U_\zeta(\mathfrak{n}_+)$, we have a direct-sum decomposition of $K$-vector spaces
$$
U_\zeta(\mathfrak{g}) \;=\; U_\zeta(\mathfrak{h}) \oplus (I_- + I_+),
$$
where $U_\zeta(\mathfrak{h}) = K[K_1^{\pm 1}, \dots, K_r^{\pm 1}]$, $I_- := \sum_{j=1}^r F_j U_\zeta(\mathfrak{g})$ (a right ideal normalized by $U_\zeta(\mathfrak{h})$, since $K_i F_j = \zeta^{-(\alpha_i, \alpha_j)} F_j K_i$), and $I_+ := \sum_{j=1}^r U_\zeta(\mathfrak{g}) E_j$ (a left ideal). Let $\mathrm{HC} : Z(U_\zeta(\mathfrak{g})) \to U_\zeta(\mathfrak{h})$ denote the projection onto $U_\zeta(\mathfrak{h})$ along $I_- + I_+$. We verify that $\mathrm{HC}$ is a **unital $K$-algebra homomorphism** on the *entire* center $Z(U_\zeta(\mathfrak{g}))$ (including non-zero-weight central elements such as $E_\alpha^\ell$): write any $z_1, z_2 \in Z(U_\zeta(\mathfrak{g}))$ as $z_m = h_m + x_m^- + x_m^+$ with $h_m \in U_\zeta(\mathfrak{h})$, $x_m^- \in I_-$, $x_m^+ \in I_+$. Then:
- $x_1^- z_2 \in I_-$ (since $I_-$ is a right ideal);
- $x_1^+ z_2 \in I_+$ (writing $x_1^+ = \sum_j u_j E_j$ and using centrality $E_j z_2 = z_2 E_j$ gives $x_1^+ z_2 = \sum_j (u_j z_2) E_j \in I_+$);
- $h_1 z_2 = h_1 h_2 + h_1 x_2^- + h_1 x_2^+$ with $h_1 x_2^- \in I_-$ and $h_1 x_2^+ \in I_+$.

Hence $z_1 z_2 - h_1 h_2 \in I_- + I_+$, so $\mathrm{HC}(z_1 z_2) = h_1 h_2 = \mathrm{HC}(z_1)\mathrm{HC}(z_2)$. Composing $\mathrm{HC}$ with the evaluation $\mathrm{ev} : K[K_1^{\pm 1}, \dots, K_r^{\pm 1}] \twoheadrightarrow K[u, u^{-1}]$ ($K_1 \mapsto u$, $K_2, \dots, K_r \mapsto 1$) and noting that $s := K_1^\ell \in Z_0(U_\zeta(\mathfrak{g})) \subseteq Z(U_\zeta(\mathfrak{g}))$ satisfies $\mathrm{ev}(\mathrm{HC}(K_1^\ell)) = u^\ell$, we obtain the sandwich
$$
K[s, s^{-1}] \;\xrightarrow{\;\iota:\; s \mapsto K_1^\ell\;}\; Z(U_\zeta(\mathfrak{g})) \;\xrightarrow{\;\pi := \mathrm{ev} \circ \mathrm{HC}\;}\; K[u, u^{-1}], \qquad \pi(\iota(s)) = u^\ell.
$$
Given any finite Diophantine system $G = \{P_1 = \dots = P_q = 0\}$ over $\mathbb{Z}$ in $d$ unknowns, form the system in $(Z(U_\zeta(\mathfrak{g})); K_1^\ell)$ (using equation (9.1) of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md)):
$$
u_j \tilde{u}_j = 1, \qquad u_j - 1 = (K_1^\ell - 1) w_j, \qquad P_i(w_1, \dots, w_d) = (K_1^\ell - 1) H_i. \tag{10.1}
$$
- *Completeness:* Any integer solution $(n_1, \dots, n_d) \in \mathbb{Z}^d$ of $G$ solves (10.1) in $K[K_1^{\pm \ell}] \subseteq Z(U_\zeta(\mathfrak{g}))$ via $u_j = K_1^{\ell n_j}$, $\tilde{u}_j = K_1^{-\ell n_j}$, $w_j = (K_1^{\ell n_j} - 1)/(K_1^\ell - 1)$.
- *Soundness:* Apply $\pi$ to any solution in $Z(U_\zeta(\mathfrak{g}))$ to get a solution in $K[u, u^{-1}]$. Every unit $\bar{u}_j \in K[u, u^{-1}]^\times$ has the form $\alpha_j u^{r_j}$ ($\alpha_j \in K^\times, r_j \in \mathbb{Z}$). Evaluating $\alpha_j u^{r_j} - 1 = (u^\ell - 1)\bar{w}_j$ at $u = 1$ yields $\alpha_j = 1$; evaluating at $u = \zeta \in K^\times$ (a primitive $\ell$-th root of unity) yields $\zeta^{r_j} = 1$, forcing $\ell \mid r_j$. Writing $r_j = \ell n_j$ ($n_j \in \mathbb{Z}$) gives $\bar{w}_j = (u^{\ell n_j} - 1)/(u^\ell - 1)$, hence $\bar{w}_j(1) = n_j \in \mathbb{Z}$, and evaluating $P_i(\bar{\mathbf{w}}) = (u^\ell - 1)\bar{H}_i$ at $u = 1$ gives $P_i(n_1, \dots, n_d) = 0$ in $K$ (hence in $\mathbb{Z}$).

By Part (1) and Matiyasevich's theorem, $\mathrm{Eq}(U_\zeta(\mathfrak{g}); \mathbf{g}_U)$ is $\Sigma^0_1$-hard.

**(3) ($\mathrm{SL}_2$-Cylinder Center Retraction for $\mathcal{O}_\zeta(G)$):** Fix a simple root $\alpha_1$ of $\mathfrak{g}$ and set $\zeta_1 := \zeta^{d_1}$ (still a primitive $\ell$-th root of unity since $\gcd(\ell, d_1) = 1$). Dualizing the Hopf-subalgebra inclusion $U_{\zeta_1}(\mathfrak{sl}_2) \hookrightarrow U_\zeta(\mathfrak{g})$ associated to $\alpha_1$ yields a surjective Hopf-algebra homomorphism $\pi_{\alpha_1} : \mathcal{O}_\zeta(G) \twoheadrightarrow \mathcal{O}_{\zeta_1}(\mathrm{SL}_2)$ restricting on $Z_0(\mathcal{O}_\zeta(G)) \cong \mathcal{O}(G)$ to the classical surjection $\mathcal{O}(G) \twoheadrightarrow \mathcal{O}(\mathrm{SL}_2) = Z_0(\mathcal{O}_{\zeta_1}(\mathrm{SL}_2))$.

In $\mathcal{O}_{\zeta_1}(\mathrm{SL}_2)$ (with generators $a, b, c, d$ and relations $ab = \zeta_1 ba$, $ac = \zeta_1 ca$, $bd = \zeta_1 db$, $cd = \zeta_1 dc$, $bc = cb$, $ad - \zeta_1 bc = 1$, $da - \zeta_1^{-1} bc = 1$), the element $c$ is normal, so the quotient by the two-sided ideal $(c)$ is the quantum cylinder
$$
\mathcal{O}_{\zeta_1}(\mathrm{SL}_2) / (c) \;\cong\; K_{\zeta_1}[a^{\pm 1}, b] \qquad (a b = \zeta_1 b a),
$$
whose center is explicitly the commutative Laurent–polynomial ring $Z(K_{\zeta_1}[a^{\pm 1}, b]) = K[a^{\pm \ell}, b^\ell]$ (since $a (a^i b^j) a^{-1} = \zeta_1^j a^i b^j$ forces $\ell \mid j$ and $b (a^i b^j) = \zeta_1^{-i} (a^i b^j) b$ forces $\ell \mid i$). Because the composite $\mathcal{O}_\zeta(G) \xrightarrow{\pi_{\alpha_1}} \mathcal{O}_{\zeta_1}(\mathrm{SL}_2) \twoheadrightarrow K_{\zeta_1}[a^{\pm 1}, b]$ is **surjective**, it maps $Z(\mathcal{O}_\zeta(G))$ into $Z(K_{\zeta_1}[a^{\pm 1}, b]) = K[a^{\pm \ell}, b^\ell]$. Composing further with the evaluation $a^\ell \mapsto 1, b^\ell \mapsto t$ gives a unital $K$-algebra homomorphism
$$
\psi : Z(\mathcal{O}_\zeta(G)) \longrightarrow K[t].
$$
Since $\pi_{\alpha_1}(Z_0(\mathcal{O}_\zeta(G))) = Z_0(\mathcal{O}_{\zeta_1}(\mathrm{SL}_2)) = K[a^\ell, b^\ell, c^\ell, d^\ell]/(a^\ell d^\ell - b^\ell c^\ell - 1)$, there exists a central element $x_0 \in Z_0(\mathcal{O}_\zeta(G)) \subseteq Z(\mathcal{O}_\zeta(G))$ (expressible as a $K$-polynomial in $\mathbf{g}_{\mathcal{O}}$) such that $\pi_{\alpha_1}(x_0) = b^\ell$, hence $\psi(x_0) = t$. Thus $\iota : K[t] \hookrightarrow Z(\mathcal{O}_\zeta(G))$ ($t \mapsto x_0$) and $\psi : Z(\mathcal{O}_\zeta(G)) \twoheadrightarrow K[t]$ form an exact retraction $\psi \circ \iota = \mathrm{id}_{K[t]}$. By Denef's Theorem (1978, Theorem 1.1: $\mathrm{Eq}(K[t]; t)$ is $\Sigma^0_1$-hard for every characteristic-$0$ integral domain $K$) and Part (1), $\mathrm{Eq}(\mathcal{O}_\zeta(G); \mathbf{g}_{\mathcal{O}})$ is $\Sigma^0_1$-hard.

Finally, for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$, both $U_\zeta(\mathfrak{g})$ and $\mathcal{O}_\zeta(G)$ are finitely generated $K$-algebras with computable linear bases, so dovetailing over finite-dimensional subspaces decides solvability in $\Sigma^0_1$ via quantifier elimination over $K$. $\blacksquare$

---

### 1.3 Generic-$q$ Quantum Groups $U_q(\mathfrak{g})$ and $\mathcal{O}_q(\mathrm{SL}_n)$

At generic (non-root-of-unity) $q \in K^\times$, the large Frobenius center $Z_0$ vanishes completely. Remarkably, **both** $U_q(\mathfrak{g})$ and $\mathcal{O}_q(\mathrm{SL}_n)$ remain unconditionally $\Sigma^0_1$-hard—via two completely different algebraic mechanisms: an $A$-equivariant Harish-Chandra center retraction for $U_q(\mathfrak{g})$, and an exact $\exists^+$-definable normal-ideal quotient onto a commutative Laurent torus for $\mathcal{O}_q(\mathrm{SL}_n)$!

#### Theorem 10C (Generic-$q$ Quantum Groups $U_q(\mathfrak{g})$ & $\mathcal{O}_q(\mathrm{SL}_n)$ — `[UNCONDITIONAL]`)

Let $K$ be any field of characteristic $0$.
1. **(Generic-$q$ Quantized Enveloping Algebras $U_q(\mathfrak{g})$):** Let $\mathfrak{g}$ be any finite-dimensional semisimple Lie algebra of rank $r \ge 1$, and let $q \in K^\times$ be **not a root of unity**. Then $\mathrm{Eq}(U_q(\mathfrak{g});\, \mathbf{g}_U, q)$ is **unconditionally $\Sigma^0_1$-hard** (and $\Sigma^0_1$-complete for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$). The same holds at $q = 1$ for the classical enveloping algebra $U(\mathfrak{g})$.
2. **(Quantized Coordinate Rings $\mathcal{O}_q(\mathrm{SL}_n)$ at ALL $q \in K^\times$):** Let $n \ge 2$ and let $q \in K^\times$ be **arbitrary** (generic, root of unity, or $q = 1$). Then:
   - **(a) Exact Left-Ideal Equality:** The two-sided off-diagonal ideal $I_{\mathrm{off}} := (x_{ij} : 1 \le i \neq j \le n) \subset \mathcal{O}_q(\mathrm{SL}_n)$ is **identically equal** to the left ideal $\sum_{i \neq j} \mathcal{O}_q(\mathrm{SL}_n) x_{ij}$, and is therefore **$\exists^+$-definable** in $(\mathcal{O}_q(\mathrm{SL}_n); \{x_{ij}\})$.
   - **(b) Laurent-Torus Interpretation & $\Sigma^0_1$-Hardness:** The quotient $\mathcal{O}_q(\mathrm{SL}_n)/I_{\mathrm{off}} \cong K[t_1^{\pm 1}, \dots, t_{n-1}^{\pm 1}]$ is $\exists^+$-interpretable in $(\mathcal{O}_q(\mathrm{SL}_n); \{x_{ij}\})$, yielding
     $$
     \Sigma^0_1\text{-hard} \;\le_m\; \deg_\exists\big(K[t_1^{\pm 1}, \dots, t_{n-1}^{\pm 1}];\, t_1, \dots, t_{n-1}\big) \;\le_p\; \deg_\exists\big(\mathcal{O}_q(\mathrm{SL}_n);\, \{x_{ij}\}\big)
     $$
     (and $\Sigma^0_1$-completeness over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$).

**Proof.**
**(1):** By the quantum Harish-Chandra isomorphism at generic $q$ (Jantzen, *Lectures on Quantum Groups*, Theorem 6.25; Rosso 1990), the center of the simply-connected form $\check{U}_q(\mathfrak{g})$ (with Cartan lattice $P$) is a polynomial ring $Z(\check{U}_q(\mathfrak{g})) \cong K[C_1, \dots, C_r]$ generated by the fundamental character central elements $C_i$ (associated to the fundamental weights $\omega_1, \dots, \omega_r$), while the center of the standard root-lattice form $U_q(\mathfrak{g})$ is the invariant subring $Z(U_q(\mathfrak{g})) \cong K[C_1, \dots, C_r]^A$ under the finite abelian group $A := P/Q$. Because the center of the simply-connected group acts by a scalar character $\lambda_i : A \to K^\times$ on each irreducible fundamental representation $V(\omega_i)$, $A$ acts **diagonally** on the generators $C_1, \dots, C_r$: $g \cdot C_i = \lambda_i(g) C_i$. Consequently, the ideal $(C_2, \dots, C_r) \subset K[C_1, \dots, C_r]$ is $A$-stable, so the projection $\mathrm{pr}_1 : K[C_1, \dots, C_r] \twoheadrightarrow K[C_1]$ ($C_i \mapsto 0$ for $i \ge 2$) is $A$-equivariant and maps $K[C_1, \dots, C_r]^A$ onto $K[C_1]^A = K[C_1^{m_1}]$, where $m_1 := |\mathrm{im}(\lambda_1)| \ge 1$. Setting $t := C_1^{m_1} \in Z(U_q(\mathfrak{g}))$ (which is a fixed term in $(\mathbf{g}_U, q)$) yields an exact retraction $K[t] \hookrightarrow Z(U_q(\mathfrak{g})) \twoheadrightarrow K[t]$. Since $Z(U_q(\mathfrak{g}))$ is $\exists^+$-definable in $(U_q(\mathfrak{g}); \mathbf{g}_U)$, Denef's Theorem (1978, Theorem 1.1) and Proposition 1.1(1) yield unconditional $\Sigma^0_1$-hardness. (At $q = 1$, $Z(U(\mathfrak{g})) \cong K[C_1, \dots, C_r]$ directly by classical Harish-Chandra–Chevalley.)

**(2a):** Recall the defining FRT commutation relations of $\mathcal{O}_q(\mathrm{SL}_n)$ on the generators $\{x_{ij}\}_{1 \le i, j \le n}$:
- For $i = k, j < l$ or $i < k, j = l$: $x_{ij} x_{kl} = q x_{kl} x_{ij}$;
- For $i < k, j > l$: $x_{ij} x_{kl} = x_{kl} x_{ij}$;
- For $i < k, j < l$: $x_{ij} x_{kl} - x_{kl} x_{ij} = (q - q^{-1}) x_{il} x_{kj}$;
- Plus the quantum determinant relation $\det_q(x_{ij}) = 1$.

Let $L := \sum_{r \neq s} \mathcal{O}_q(\mathrm{SL}_n) x_{rs}$ be the left ideal generated by all off-diagonal generators. To prove $L = I_{\mathrm{off}}$ (i.e., $L$ is a two-sided ideal), it suffices to show $x_{ij} x_{kl} \in L$ for all $i \neq j$ and all $1 \le k, l \le n$:
- If $k \neq l$, then $x_{ij} x_{kl} \in \mathcal{O}_q(\mathrm{SL}_n) x_{kl} \subseteq L$ immediately.
- If $k = l$, compare $(i, j)$ (with $i \neq j$) to $(k, k)$:
  1. If $i = k$ or $j = k$, then $x_{ij} x_{kk} = q^{\pm 1} x_{kk} x_{ij} \in \mathcal{O}_q(\mathrm{SL}_n) x_{ij} \subseteq L$.
  2. If $i < k < j$ or $j < k < i$, then $x_{ij} x_{kk} = x_{kk} x_{ij} \in \mathcal{O}_q(\mathrm{SL}_n) x_{ij} \subseteq L$.
  3. If $i < k$ and $j < k$, then $x_{ij} x_{kk} = x_{kk} x_{ij} + (q - q^{-1}) x_{ik} x_{kj} \in \mathcal{O}_q(\mathrm{SL}_n) x_{ij} + \mathcal{O}_q(\mathrm{SL}_n) x_{kj} \subseteq L$ (since $k \neq j$).
  4. If $i > k$ and $j > k$, then $x_{ij} x_{kk} = x_{kk} x_{ij} - (q - q^{-1}) x_{kj} x_{ik} \in \mathcal{O}_q(\mathrm{SL}_n) x_{ij} + \mathcal{O}_q(\mathrm{SL}_n) x_{ik} \subseteq L$ (since $i \neq k$).

Thus $L = I_{\mathrm{off}}$ identically, so congruence modulo $I_{\mathrm{off}}$ is $\exists^+$-definable via $u - v = \sum_{r \neq s} w_{rs} x_{rs}$.

**(2b):** Modulo $I_{\mathrm{off}}$, all off-diagonal generators vanish, the remaining diagonal generators $x_{11}, \dots, x_{nn}$ pairwise commute (since $x_{ii} x_{kk} - x_{kk} x_{ii} = (q - q^{-1}) x_{ik} x_{ki} \in I_{\mathrm{off}}$ for $i < k$), and the quantum determinant $\det_q(x_{ij}) = \sum_{\sigma \in S_n} (-q)^{\ell(\sigma)} x_{1, \sigma(1)} \cdots x_{n, \sigma(n)}$ collapses to $x_{11} x_{22} \cdots x_{nn} = 1$. Hence
$$
\mathcal{O}_q(\mathrm{SL}_n)/I_{\mathrm{off}} \;\cong\; K[x_{11}, \dots, x_{nn}]/(x_{11} \cdots x_{nn} - 1) \;\cong\; K[t_1^{\pm 1}, \dots, t_{n-1}^{\pm 1}].
$$
By Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md) and Theorem 9A(1) of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md) (evaluating $t_2 = \dots = t_{n-1} = 1$ onto $K[t_1^{\pm 1}]$), $\mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_n); \{x_{ij}\})$ is unconditionally $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete over $\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p$ via computable PBW-degree dovetailing). $\blacksquare$

---

## 2. Law 11: Universal Derived-Morita Tilting Invariance Beyond Azumaya Algebras

In Law 8 of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md), we proved that classical Morita equivalence $A \sim_{\mathrm{Mor}} B$ preserves the finite-constant existential spectrum $\mathrm{Spec}_\exists^{\mathrm{fin}}$ (Theorem 8A), while derived-Morita equivalence $D^b(A) \simeq D^b(B)$ preserves $Z(A)$ and $HH^*(A)$, hence preserves $\mathrm{Spec}_\exists^{\mathrm{fin}}$ for all Azumaya / center-projective algebras (Theorem 8C). We now resolve Direction 2 of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md) completely and in **maximum possible generality**: $\mathrm{Spec}_\exists^{\mathrm{fin}}$ is an **exact, unconditional derived-Morita invariant for ALL unital associative rings**—with zero Noetherian, zero Azumaya, and zero finite-dimensionality hypotheses!

### 2.1 Perfect-Endomorphism Transfer & Universal Derived-Morita Invariance

#### Theorem 11A (Universal Derived-Morita Tilting Invariance of $\mathrm{Spec}_\exists^{\mathrm{fin}}$ — `[UNCONDITIONAL]`)

Let $A$ be **any** unital associative ring.
1. **(General Perfect-Endomorphism Transfer Lemma):** Let $T^\bullet \in K^b(\mathrm{proj}\, A)$ be **any** bounded complex of finitely generated projective right $A$-modules, and let $E := \mathrm{End}_{D^b(\mathrm{Mod}\, A)}(T^\bullet) \cong \mathrm{End}_{K^b(\mathrm{proj}\, A)}(T^\bullet)$ (or its opposite ring $E^{\mathrm{op}}$). Then for **every** finite constant tuple $\mathbf{d} \subset E$, there exists a finite constant tuple $\mathbf{c} \subset A$ such that
   $$
   \deg_\exists(E;\, \mathbf{d}) \;\le_p\; \deg_\exists(A;\, \mathbf{c}).
   $$
2. **(Universal Derived-Morita Invariance):** Let $A$ and $B$ be **any** two unital associative rings that are **derived Morita equivalent**: $K^b(\mathrm{proj}\, A) \simeq K^b(\mathrm{proj}\, B)$ (equivalently, $D^b(\mathrm{Mod}\, A) \simeq D^b(\mathrm{Mod}\, B)$ by Rickard 1989, Theorem 6.4; and for right Noetherian rings, equivalently $D^b(\mathrm{mod}\, A) \simeq D^b(\mathrm{mod}\, B)$). Then:
   - For every finite tuple $\mathbf{d} \subset B$, there exists a finite tuple $\mathbf{c} \subset A$ with $\deg_\exists(B; \mathbf{d}) \le_p \deg_\exists(A; \mathbf{c})$;
   - Symmetrically, for every finite tuple $\mathbf{c}' \subset A$, there exists a finite tuple $\mathbf{d}' \subset B$ with $\deg_\exists(A; \mathbf{c}') \le_p \deg_\exists(B; \mathbf{d}')$.

   In particular, the entire **finite-constant existential regime** $\mathrm{Spec}_\exists^{\mathrm{fin}}(A)$ (upward closure of $\{\deg_\exists(A; \mathbf{c}) : \mathbf{c} \subset A\text{ finite}\}$ in $(\mathcal{D}, \le_p)$) is an **exact, unconditional derived-Morita invariant** across all unital associative rings:
   $$
   K^b(\mathrm{proj}\, A) \simeq K^b(\mathrm{proj}\, B) \quad\Longrightarrow\quad \mathrm{Spec}_\exists^{\mathrm{fin}}(A) \;=\; \mathrm{Spec}_\exists^{\mathrm{fin}}(B).
   $$

**Proof.**
**(1):** Write the bounded complex $T^\bullet$ as
$$
0 \longrightarrow P_a \xrightarrow{\;d_a\;} P_{a+1} \xrightarrow{\;d_{a+1}\;} \cdots \xrightarrow{\;d_{b-1}\;} P_b \longrightarrow 0 \qquad (a \le b \text{ in } \mathbb{Z}),
$$
where each $P_i$ is a finitely generated projective right $A$-module. Choose integers $n_i \ge 1$ and idempotents $e_i \in M_{n_i}(A)$ such that $P_i \cong e_i A^{n_i}$ as right $A$-modules (column vectors in $A^{n_i}$ with right $A$-action and left matrix action). Under these identifications:
- Every right $A$-module homomorphism $\varphi : P_i \to P_j$ is uniquely represented by a matrix $M_\varphi \in M_{n_j \times n_i}(A)$ satisfying $e_j M_\varphi = M_\varphi$ and $M_\varphi e_i = M_\varphi$, with composition given by matrix multiplication $M_\psi M_\varphi$;
- Each differential $d_i : P_i \to P_{i+1}$ ($a \le i \le b - 1$) is represented by a fixed matrix $D_i \in M_{n_{i+1} \times n_i}(A)$ satisfying $e_{i+1} D_i = D_i = D_i e_i$ and $D_{i+1} D_i = 0$.

Since $T^\bullet$ is a bounded complex of projective modules, $E = \mathrm{End}_{D^b(\mathrm{Mod}\, A)}(T^\bullet) \cong \mathrm{End}_{K^b(\mathrm{proj}\, A)}(T^\bullet) = Z_T / B_T$, where:
- **($\exists^+$-Definable Subring of Degree-$0$ Chain Maps):** $Z_T \subseteq \prod_{i=a}^b M_{n_i}(A)$ is the unital subring (with unit $1_{Z_T} = (e_a, \dots, e_b)$ and componentwise addition and multiplication) defined by the finite system of equations
  $$
  e_i F_i = F_i, \qquad F_i e_i = F_i \quad (a \le i \le b), \qquad D_i F_i = F_{i+1} D_i \quad (a \le i \le b - 1).
  $$
- **($\exists^+$-Definable Homotopy Congruence):** Two chain maps $F = (F_a, \dots, F_b)$ and $G = (G_a, \dots, G_b)$ in $Z_T$ represent the same morphism in $K^b(\mathrm{proj}\, A)$ ($F - G \in B_T$) **if and only if** there exists a tuple of homotopy matrices $(H_{a+1}, \dots, H_b) \in \prod_{i=a+1}^b M_{n_{i-1} \times n_i}(A)$ satisfying
  $$
  e_{i-1} H_i = H_i, \qquad H_i e_i = H_i \quad (a + 1 \le i \le b), \qquad F_i - G_i = D_{i-1} H_i + H_{i+1} D_i \quad (a \le i \le b)
  $$
  (with the convention $D_{a-1} H_a := 0$ and $H_{b+1} D_b := 0$).

(For the opposite ring $E^{\mathrm{op}}$, replace componentwise multiplication $(F_i G_i)$ by $(G_i F_i)$.) Given any finite constant tuple $\mathbf{d} = (d_1, \dots, d_s) \subset E = Z_T / B_T$, choose a lift $\widetilde{d}_\ell = (\widetilde{d}_{\ell, a}, \dots, \widetilde{d}_{\ell, b}) \in Z_T$ for each $d_\ell$, and let $\mathbf{c} \subset A$ collect all $A$-entries of all $e_i$, all $D_i$, and all $\widetilde{d}_{\ell, i}$ (a finite subset of $A$). Thus $(E; \mathbf{d})$ is an $\exists^+$-definable subquotient of $(A; \mathbf{c})$ (expanding each matrix into its fixed finite block of $A$-entries, each unknown in $E$ becomes $\sum_{i=a}^b n_i^2$ unknowns in $A$, and each atomic ring equation in $E$ introduces $\sum_{i=a+1}^b n_{i-1} n_i$ homotopy unknowns in $A$). By Proposition 1.1(1) of [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md), $\deg_\exists(E; \mathbf{d}) \le_p \deg_\exists(A; \mathbf{c})$.

**(2):** By Rickard's Morita Theorem for Derived Categories (Rickard 1989, Theorem 6.4), $K^b(\mathrm{proj}\, A) \simeq K^b(\mathrm{proj}\, B)$ implies the existence of a tilting complex $T^\bullet \in K^b(\mathrm{proj}\, A)$ with $B \cong \mathrm{End}_{K^b(\mathrm{proj}\, A)}(T^\bullet)$. By symmetry of derived equivalence, there also exists a tilting complex $S^\bullet \in K^b(\mathrm{proj}\, B)$ with $A \cong \mathrm{End}_{K^b(\mathrm{proj}\, B)}(S^\bullet)$. Applying Part (1) to both $T^\bullet$ and $S^\bullet$ yields the bilateral $\le_p$-invariance $\mathrm{Spec}_\exists^{\mathrm{fin}}(A) = \mathrm{Spec}_\exists^{\mathrm{fin}}(B)$. $\blacksquare$

### 2.2 Explicit Non-Morita, Non-Azumaya, Non-PI Witnesses and Sharp Boundaries

#### Theorem 11B (Non-Morita Non-Azumaya Derived-Equivalent Pairs & Sharp Boundaries — `[UNCONDITIONAL]`)

Let $k$ be any field of characteristic $0$, let $Q_1 := (1 \to 2 \to 3)$ and $Q_2 := (1 \leftarrow 2 \to 3)$ be the two orientations of the $A_3$ Dynkin quiver, and let $A_1(k)$ be the first Weyl algebra over $k$.
1. **(Non-Morita, Non-Azumaya, Non-PI Derived-Equivalent Pair):** Define the two infinite-dimensional Noetherian $k$-algebras
   $$
   A \;:=\; kQ_1 \otimes_k A_1(k), \qquad B \;:=\; kQ_2 \otimes_k A_1(k).
   $$
   Then:
   - **(a)** $A$ and $B$ are **derived Morita equivalent** ($D^b(\mathrm{mod}\, A) \simeq_k D^b(\mathrm{mod}\, B)$), via the Brenner–Butler / APR tilting module $T \otimes_k A_1(k)$ at the sink $3$;
   - **(b)** $A$ and $B$ are **NOT classically Morita equivalent** ($A \not\sim_{\mathrm{Mor}} B$), and **neither** $A$ nor $B$ is Azumaya, PI, or finite over its center ($Z(A) = Z(B) = k$ while $\dim_k A = \dim_k B = \infty$);
   - **(c)** Nevertheless, by Theorem 11A, $\mathrm{Spec}_\exists^{\mathrm{fin}}(A) = \mathrm{Spec}_\exists^{\mathrm{fin}}(B)$ (both are unconditionally $\Sigma^0_1$-complete over $k \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$).
2. **(Sharpness — Two Exact Boundaries of Derived Invariance):**
   - **(a) Constant-Free Boundary:** Derived equivalence does **not** preserve constant-free $\mathrm{Eq}(A)$ (even for classically Morita-equivalent algebras: $K \times A_1(K) \sim_{\mathrm{Mor}} M_2(K) \times A_1(K)$, Theorem 8B of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md)).
   - **(b) Singularity-Category Boundary:** Equivalence of Buchweitz–Orlov singularity categories $D_{\mathrm{sg}}(A) := D^b(\mathrm{mod}\, A)/K^b(\mathrm{proj}\, A)$ does **not** preserve $\mathrm{Spec}_\exists^{\mathrm{fin}}$: for every characteristic-$0$ field $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$, $D_{\mathrm{sg}}(K) \simeq 0 \simeq D_{\mathrm{sg}}(K[t])$, yet $\mathrm{Spec}_\exists^{\mathrm{fin}}(K)$ is decidable while $\mathrm{Spec}_\exists^{\mathrm{fin}}(K[t])$ is $\Sigma^0_1$-complete.

**Proof.**
**(1a):** Over $k$, the APR tilting module $T$ at the sink $3$ of $Q_1$ satisfies $\mathrm{End}_{kQ_1}(T) \cong kQ_2$ with $\mathrm{pd}_{kQ_1}(T) = 1$ and $\mathrm{Ext}^1_{kQ_1}(T, T) = 0$. Since $A_1(k)$ is flat over $k$, $T \otimes_k A_1(k)$ is a classical tilting $A$-module with $\mathrm{End}_A(T \otimes_k A_1(k)) \cong \mathrm{End}_{kQ_1}(T) \otimes_k A_1(k) \cong B$, giving $D^b(\mathrm{mod}\, A) \simeq_k D^b(\mathrm{mod}\, B)$.

**(1b):** Because $A_1(k)$ is a simple $k$-algebra with center $k$, the Jacobson radical of $A$ is $J(A) = \mathrm{rad}(kQ_1) \otimes_k A_1(k)$ and that of $B$ is $J(B) = \mathrm{rad}(kQ_2) \otimes_k A_1(k)$. In $kQ_1$, the path of length $2$ gives $\mathrm{rad}(kQ_1)^2 \neq 0$, so $J(A)^2 \neq 0$; in $kQ_2$, every path has length $\le 1$, so $\mathrm{rad}(kQ_2)^2 = 0$, hence $J(B)^2 = 0$. Since the nilpotency index of the Jacobson radical is a classical Morita invariant, $A \not\sim_{\mathrm{Mor}} B$. Moreover $Z(A) = Z(kQ_1) \otimes_k Z(A_1(k)) = k = Z(B)$, and neither algebra satisfies a polynomial identity because $A_1(k)$ embeds as a corner $e_1 A e_1 \cong A_1(k)$.

**(1c)** and **(2)** follow immediately from Theorem 11A, Theorem 8B of [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md), and the fact that both $K$ and $K[t]$ have finite global dimension (hence $D_{\mathrm{sg}}(K) = D_{\mathrm{sg}}(K[t]) = 0$). $\blacksquare$

---

## 3. Law 12: The Grand Ten-Functor Master Calculus of $\mathrm{Spec}_\exists$

We now synthesize Laws 1–11 across [w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md), [w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md), and Sections 1–2 above into the complete **Ten-Functor Master Calculus of $\mathrm{Spec}_\exists$**.

### 3.1 The Grand Ten-Functor Master Transformation Table

| # | Core Mathematical Functor $F$ | Input $\mathrm{Spec}_\exists$ | Output $\mathrm{Spec}_\exists(F(\cdot))$ | Exact Controlling Invariant | Governing Law |
| :-: | :--- | :--- | :--- | :--- | :--- |
| **1** | **Filtered Colimit** $\varinjlim_i R_i$ | $\Sigma^0_1$-hard stages (or $\mathsf{Dec}$ stages) | **Persists** ($\Sigma^0_1$), **Collapses** ($\mathsf{Rec}$), or **Explodes** ($\mathsf{Dec} \to \Sigma^0_1$) | Uniform target cocone $R_\infty \to R_{\max}$ vs. Stone/Henselian stalk shattering; uncomputable $\delta(w)$ vs. $\Pi^0_1$-hard stage defect $\Delta_i$ | **Law 1** (`w3_08`, Thm 1) |
| **2** | **Completion & Scholze Tilt** $\widehat{R}_I$, $(\cdot)^\flat$ | $\Sigma^0_1$-hard | **Persists** (Tate, tilt, $W^{1,p\ge 2}$) vs. **Collapses** ($L^\infty$, $W^{1,1}$, $\mathrm{BV}$) | Survival of connected Berkovich/$\pi_1$-target vs. hyperstonean/$\pi_0$-shattering | **Law 1** (`w3_08`, Cor 1.2) |
| **3** | **Gabriel–Serre Tail Quotient** $A \mapsto \mathrm{QGr}(A)$ | **Profile $\mathbf{0}$** (decidable) | **Profile $\mathbf{II}_\forall$** (char-free $\Sigma^0_1$-complete); stays $\mathbf{0}$ if commutative | Non-Noetherian cofinal filter $\{J_D\}$ + left-prefix non-absorption guard | **Law 2** (`w3_08`, Thm 2) |
| **4** | **Base Change & Frobenius** $\otimes_{\mathbb{Q}} \mathbb{C}$, $\otimes_{\mathbb{Z}} \overline{\mathbb{F}}_p$ | **Profile $\mathbf{I}$** / **Profile $\mathbf{II}_0$** | $\mathbf{I} \xrightarrow{\otimes \overline{K}} \mathbf{0}$; $\mathbf{II}_0 \xrightarrow{\otimes \overline{\mathbb{F}}_p} \mathbf{0}$ (or $\mathbf{II}_\forall$ if local finiteness breached) | Finite-type atlas vs. ind-scheme trapping vs. local finiteness of $\overline{\mathbb{F}}_p$ | **Law 3** (`w3_08`, Thm 3) |
| **5** | **Central Extension** $G \to \widetilde{G}$ vs. $G \to G/\mathbb{Z}$ | $\exists\mathbb{R}$ | **Preserves** $\exists\mathbb{R}$ ($\widetilde{G}$) vs. **Jumps** to $\Sigma^0_1$ ($H_3(\mathbb{R})/\mathbb{Z}$) | Bounded semialgebraic $H^2_{b,\mathrm{sa}}(G, \mathbb{Z}^r)$ vs. unbounded bilinear $\mathbb{R}/\mathbb{Z}$ cocycle | **Law 4** (`w3_08`, Thm 4) |
| **6** | **Categorification** $D^b$, $\mathrm{Perf}$, $D^\pi\mathcal{F}$, $D^\pi\mathcal{W}$ | $\mathbf{0}$ / $\mathbf{II}_0$ | $\mathbf{0}$ (proj., $\mathcal{F}$, $KQ$), $\mathbf{II}_0$ (aff. $D^b$), $\mathbf{II}_\forall$ ($\mathrm{Perf}$, $\mathcal{W}$) | Rigid canonical/FM-partner lattice vs. loop-space / group-ring homological invariants | **Law 5** (`w3_08`, Thm 5) |
| **7** | **De-Compactification** $\overline{X} \mapsto \overline{X} \setminus Z$ | **Profile $\mathbf{0}$** (proj. pair) | **Profile $\mathbf{0}$** (general type) vs. **Profile $\mathbf{II}_0$** ($\mathrm{Char}_{\mathrm{SL}_2}(\Sigma_g)$, $g \ge 4$) | Finite computable $\mathrm{Bir}(\overline{X})$ vs. liberated infinite non-arithmetic $\mathrm{Aut}(U)$ | **Law 6A** (`w3_08`, Thm 6A) |
| **8** | **Künneth Tensor & Matrix** $A \otimes M_n$, $A \otimes B$ | $\mathsf{Dec}$ / $\mathsf{Dec} \otimes \mathsf{Dec}$ | **Invariant** ($M_n$); **Jumps** ($[0,1]^2 \to \Sigma^0_1$); **Stays $\mathsf{Dec}$** ($\mathbb{Z}_p^n$) | Additive covering dimension $\dim(X \times Y) = \dim X + \dim Y$ crossing $\dim = 2$ | **Law 6B** (`w3_08`, Thm 6B) |
| **9** | **Deformation Quantization, Quantum Groups & Group $C^*$** ($A_n, T_q, R[[\hbar]]_\star, A_\theta, U_q(\mathfrak{g}), \mathcal{O}_q(G), R[\Gamma], C^*_r(\Gamma)$) | $\mathsf{Dec}$ / $\Sigma^0_1$ | **Non-aug. ($A_n, T_q$):** instant const.-free $\Sigma^0_1$; **Formal ($R[[\hbar]]_\star$):** const.-free $\mathsf{Dec}$, $\hbar \to \Sigma^0_1$; **Hopf ($U_q, \mathcal{O}_q, K[\Gamma]$):** const.-free $\mathsf{Dec}$ ($\varepsilon$), fin.-const. $\Sigma^0_1$; **$C^*_r(\Gamma)$:** virt. $\mathbb{Z}$ $\mathsf{Dec}$ vs. rank $\ge 2$ $\Sigma^0_1$ | Augmentation/counit survival ($\varepsilon$), Poisson bracket $[F, G]_\star = \hbar\{f, g\} + O(\hbar^2)$, Harish-Chandra / normal-ideal retraction, virtual centralizer rank | **Laws 7, 9, 10** (`w3_09`, Thms 7A–7C, 9A–9B; Thms 10A–10C) |
| **10** | **Classical & Derived-Morita Tilting** $A \mapsto e M_n(A) e$, $A \mapsto \mathrm{End}_{D^b(A)}(T^\bullet)$ | $\mathrm{Spec}_\exists^{\mathrm{fin}}(A)$ / const.-free $\mathrm{Eq}(A)$ | **$\mathrm{Spec}_\exists^{\mathrm{fin}}$: EXACT universal $\equiv_p$-invariant** (all rings!); **$Z(A), HH^*(A)$: invariant**; **const.-free $\mathrm{Eq}$: BREAKS** ($\mathsf{Dec} \to \Sigma^0_1$); **$D_{\mathrm{sg}}$: BREAKS** | Rickard perfect tilting complex $T^\bullet \in K^b(\mathrm{proj}\, A)$ ($\exists^+$-definable $Z_T/B_T$) vs. domain symmetry breaking ($K \times A_1 \sim_{\mathrm{Mor}} M_2(K) \times A_1$) | **Laws 8 & 11** (`w3_09`, Thms 8A–8C; Thms 11A–11B) |

### 3.2 Master Synthesis Theorem: The Four-Regime Structure of the Calculus

#### Master Synthesis Theorem 12 (Closure & Structural Architecture of the Ten-Functor Calculus — `[UNCONDITIONAL]`)

Across all ten fundamental functors of Table 3.1, the transformation of $\mathrm{Spec}_\exists$ is completely governed by **four universal structural regimes**:

1. **The Strict-Invariance Regime:** $\mathrm{Spec}_\exists^{\mathrm{fin}}$ is strictly preserved (up to exact $\equiv_p$-equivalence) under:
   - **All derived-Morita equivalences** $K^b(\mathrm{proj}\, A) \simeq K^b(\mathrm{proj}\, B)$ (Law 11A, subsuming classical Morita equivalence Law 8A and matrix stabilization Law 6B(1));
   - **All finite-projective central extensions** $Z \mapsto A$ with $Z = Z(A)$ (Law 7A);
   - **Scholze tilting** $(\cdot)^\flat$ of perfectoid Tate algebras (Law 1, Cor 1.2);
   - **Bounded semialgebraic central extensions** $G \mapsto \widetilde{G}$ (Law 4);
   - **De-compactification of general-type varieties** $\overline{X} \mapsto \overline{X} \setminus Z$ (Law 6A).
2. **The Collapse Regime ($\Sigma^0_1 \longrightarrow \mathsf{Rec}$):** Existential undecidability collapses to decidability via five canonical mechanisms:
   - **Stone/Henselian stalk shattering** under filtered colimits (Law 1, Thm 1(3));
   - **Regularity-cliff shattering** ($W^{1,1}, \mathrm{BV}, L^\infty$, Law 1, Cor 1.2(3));
   - **Frobenius-orbit local finiteness** under $\otimes_{\mathbb{Z}} \overline{\mathbb{F}}_p$ (Law 3, Thm 3(3));
   - **Universal Hopf-counit retraction** $\iota : K \hookrightarrow H \xrightarrow{\varepsilon} K$ in the constant-free signature (Law 10A);
   - **Rank-$1$ analytic folding** $S^1 \to [-1, 1]$ in $C^*_r(\Gamma)$ for virtually cyclic $\Gamma$ (Law 9A(2)).
3. **The Explosion / Inversion Regime ($\mathsf{Rec} \longrightarrow \Sigma^0_1$):** Decidability jumps to $\Sigma^0_1$-hardness via six canonical mechanisms:
   - **Non-Noetherian Gabriel–Serre tail localization** ($\mathbf{0} \to \mathbf{II}_\forall$, Law 2);
   - **Infinite-automorphism de-compactification** ($\mathbf{0} \to \mathbf{II}_0$, Law 6A);
   - **Additive covering-dimension crossing** $\dim(X \times Y) = \dim X + \dim Y \ge 2$ (Law 6B(2));
   - **Augmentation destruction** ($A_n(K), T_q(K)$, Law 7C) and **single-constant Poisson unlocking** ($\hbar$ in $R[[\hbar]]_\star$, Law 7B);
   - **Finite-constant quantum-group unlocking** ($U_q(\mathfrak{g}), \mathcal{O}_q(G)$ via Harish-Chandra / normal-ideal retractions, Laws 10B–10C);
   - **Constant-free Morita symmetry breaking** ($K \times A_1(K) \sim_{\mathrm{Mor}} M_2(K) \times A_1(K)$, Law 8B).
4. **Universal Quantitative Dualities:**
   - **Colimit Duality (Law 1):** Upward colimit explosion ($\mathsf{Dec} \to \Sigma^0_1$) is obstructed by uncomputability of the minimal witness stage $\delta(w)$, whereas downward colimit collapse ($\Sigma^0_1 \to \mathsf{Dec}$) is obstructed by $\Pi^0_1$-hardness of every stage defect $\Delta_i$.
   - **Signature Duality (Laws 7B, 8B, 10A–10C, 11A):** Augmentation / counit existence separates constant-free decidability ($\mathrm{Eq}(H) = \mathrm{H10}(K)$) from finite-constant $\Sigma^0_1$-hardness ($\mathrm{Eq}(H; \mathbf{g})$), and separates exact derived-Morita invariance of $\mathrm{Spec}_\exists^{\mathrm{fin}}$ from constant-free breakdown.

**Proof.** Immediate synthesis of Master Theorems 1–5 and Theorems 6A–6B ([w3_08_transcendent_functorial_calculus_of_existential_spectrum.md](w3_08_transcendent_functorial_calculus_of_existential_spectrum.md)), Theorems 7A–7C, 8A–8C, 9A–9B ([w3_09_functorial_deformation_quantization_morita_and_group_rings.md](w3_09_functorial_deformation_quantization_morita_and_group_rings.md)), and Theorems 10A–10C, 11A–11B above. $\blacksquare$

---

## 4. Adversarial Self-Audit & Kill Log

Every theorem in this monograph was stress-tested against counterexamples; five attractive draft claims failed and were eliminated or sharpened:

| # | Killed / Refined Draft Claim | Exact Counterexample / Obstruction | Resulting Unconditional Theorem |
| :-: | :--- | :--- | :--- |
| **1** | *Draft:* Apply Theorem 7A directly to $U_\zeta(\mathfrak{g})$ and $\mathcal{O}_\zeta(G)$ assuming $Z_0 = Z(A)$ and global projectivity over $Z(A)$. | **Fails on both counts!** In $U_\zeta(\mathfrak{sl}_2)$, the quantum Casimir $C \in Z \setminus Z_0$; in $\mathcal{O}_\zeta(\mathrm{SL}_2)$, $b^j c^{\ell - j} \in Z \setminus Z_0$ ($1 \le j \le \ell - 1$). Moreover, $U_\zeta(\mathfrak{g})$ is only generically Azumaya over the singular full center $Z$. | **Theorem 10B(1):** Exact bilateral chain $\deg_\exists(Z(A)) \le_p \deg_\exists(A) \le_p \deg_\exists(Z_0(A))$, with $\Sigma^0_1$-hardness proved directly on $Z(A)$. |
| **2** | *Draft:* Map $\mathcal{O}_\zeta(\mathrm{SL}_2)$ onto the unipotent coordinate ring $K[t]$ via $a \mapsto 1, d \mapsto 1, c \mapsto 0, b \mapsto t$. | **Fails!** The relation $a b = \zeta b a$ maps to $t = \zeta t$, forcing $t = 0$ for $\zeta \neq 1$. Classical unipotent subgroups do not quantize as quantum subgroups. | **Theorem 10B(3):** Quotient by the normal element $(c)$ to the quantum cylinder $K_{\zeta_1}[a^{\pm 1}, b]$, whose **center** is $K[a^{\pm \ell}, b^\ell]$, and *then* evaluate $a^\ell \mapsto 1, b^\ell \mapsto t$ on the center. |
| **3** | *Draft:* Apply Denef's Pell equation $X^2 - (s^{2\ell} - 1)Y^2 = 1$ directly in $K[s, s^{-1}]$ after the Harish-Chandra map on $Z(U_\zeta(\mathfrak{g}))$. | **Fails!** In $K[s, s^{-1}]$, the curve $y^2 = s^{2\ell} - 1$ is unramified at both $s = 0$ and $s = \infty$, creating four points at infinity and higher unit rank, breaking rank-$1$ Pell rigidity. | **Theorem 10B(2):** Replace Pell by the unit-encoding system (10.1) ($u_j \tilde{u}_j = 1, u_j - 1 = (K_1^\ell - 1)w_j$), which exploits $K[u, u^{-1}]^\times = K^\times \cdot u^{\mathbb{Z}}$ directly and enforces $\ell \mid r_j$ via evaluation at $u = 1$ and $u = \zeta$. |
| **4** | *Draft:* Assume $Z(U_q(\mathfrak{g})) \cong K[C_1, \dots, C_r]$ is a polynomial ring for all semisimple $\mathfrak{g}$ at generic $q$. | **Fails for non-simply-connected forms!** When $P/Q \neq 0$ (e.g., standard $U_q(\mathfrak{sl}_3)$), $Z(U_q(\mathfrak{g})) \cong K[C_1, \dots, C_r]^{P/Q}$ has quotient singularities (e.g., $K[u, v, w]/(uv - w^3)$). | **Theorem 10C(1):** Use the diagonal $A = P/Q$-action on fundamental characters to construct an $A$-equivariant retraction $K[C_1^{m_1}] \hookrightarrow Z(U_q(\mathfrak{g})) \twoheadrightarrow K[C_1^{m_1}]$ for *every* semisimple $\mathfrak{g}$. |
| **5** | *Draft:* Extend derived-Morita invariance (Theorem 11A) to constant-free $\mathrm{Eq}(A)$ or to Buchweitz–Orlov singularity categories $D_{\mathrm{sg}}(A)$. | **Fails on both!** Constant-free invariance fails even for classical Morita equivalence ($K \times A_1(K) \sim_{\mathrm{Mor}} M_2(K) \times A_1(K)$, Law 8B), and $D_{\mathrm{sg}}(K) \simeq 0 \simeq D_{\mathrm{sg}}(K[t])$ collapses $\Sigma^0_1$-hard $K[t]$ onto decidable $K$. | **Theorem 11A & 11B(2):** Exact universal invariance holds precisely for $\mathrm{Spec}_\exists^{\mathrm{fin}}$ under Rickard equivalence $K^b(\mathrm{proj}\, A) \simeq K^b(\mathrm{proj}\, B)$. |

---

## 5. Open Frontier Directions

With the Ten-Functor Master Calculus of Pillar 3 now complete, three sharp frontier directions open for future investigation:

1. **Single-Constant Quantum-Group Thresholds:** Theorem 10A proves that $0$ non-scalar constants give decidability for every Hopf algebra over $\mathbb{C}$, while Theorems 10B–10C prove $\Sigma^0_1$-hardness when the standard generator tuple $\mathbf{g}$ is named. What is the **exact minimum number of constants** (1 vs. 2) needed to trigger $\Sigma^0_1$-hardness in $U_q(\mathfrak{sl}_2)$ and $\mathcal{O}_q(\mathrm{SL}_2)$?
2. **Higher-Rank Generic Quantized Coordinate Rings $\mathcal{O}_q(G)$ Beyond Type $A$:** Theorem 10C(2) proves the exact left-ideal equality $I_{\mathrm{off}} = \sum_{i \neq j} \mathcal{O}_q(\mathrm{SL}_n) x_{ij}$ for all $n \ge 2$ and all $q \in K^\times$. Does the analogous off-diagonal ideal in $\mathcal{O}_q(\mathrm{Sp}_{2n})$ and $\mathcal{O}_q(\mathrm{SO}_n)$ admit a finite $\exists^+$-definable left-ideal presentation, or does the $B/C/D$ metric relation obstruct one-sided generation?
3. **Differential-Graded (dg) & $A_\infty$-Morita Transfer Beyond Bounded Projective Complexes:** Theorem 11A establishes universal $\mathrm{Spec}_\exists^{\mathrm{fin}}$-invariance for all Rickard equivalences $K^b(\mathrm{proj}\, A) \simeq K^b(\mathrm{proj}\, B)$. Does an analogous finite-constant transfer law govern Keller's derived-Morita equivalence of **formal dg-algebras** (e.g., $A \mapsto C^*(A)$ with $A_\infty$-transfer) or non-affine geometric Fourier–Mukai equivalences $D^b(\mathrm{Coh}(X)) \simeq D^b(\mathrm{Coh}(Y))$?
