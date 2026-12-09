# Round 18 (Slot 2) Report: The $G_{32}$ 1D-Fiber Prym–Ceresa Pushforward, Hodge-Level-3 Rigidity of $P^3(A_t)$, and the Isotrivial Normal-Function & Leray-Spread No-Go Theorems

**Verification script:** `work/r18_g32_1d_fiber_ceresa_audit.py` (100% exact SymPy exterior-algebra, representation-theoretic, and Künneth-degree verification; exits `0`).  
**Epistemic status tags:** `PROVED`, `VERIFIED BY SYMPY`, `NO-GO`, `OPEN`.

---

## Executive Summary

Round 17 (Slot 2) proved that on $\mathcal{R}_4^3$, the Kerr–Tayou Prym–Ceresa normal function $\nu_{\mathrm{Prym\text{-}Cer}}$ has a **non-zero** Weil-line cross-pairing $\Omega_+(\nu) = \delta\nu_+ \wedge \overline{\delta\nu_-} \in \Omega^{1,1}(\mathcal{R}_4^3) \otimes W_K(A_\Phi)_{\mathbb{C}}$, realized algebraically on the total space $\mathcal{A}_S$ by $[\mathcal{F}_{\mathcal{A}/S}(\zeta_{\mathrm{Prym}})]^2 \in \mathrm{CH}^4(\mathcal{A}_S)$ in $H^2(S, \mathbb{Q}) \otimes W_K(A_\Phi)$ — blocked from pushing down to a single fiber $A_\Phi$ on $\mathcal{R}_4^3$ because $\mathcal{R}_4^3 \to \mathcal{M}_3(K, \mathrm{split})$ has $0$-dimensional fibers.

Because Round 4 (Slot 1) proved **unconditionally** that our $G_{32}$ ($r = 13$) non-split ($d = -2$) Weil sixfold family $\mathcal{M}_{0,13} \to \mathcal{M}_3(\mathbb{Q}(\sqrt{-3}), d = -2)$ has **1-dimensional isotrivial fibers $F_t$**, this report puts the resulting 1D-fiber Prym–Ceresa pushforward
$$W_t := (\mathrm{pr}_{A_t})_*\Big(\big[\mathcal{F}_{\overline{F}_t \times A_t / \overline{F}_t}(\mathcal{Z})\big]_{\mathrm{codim}\,2}^2\Big) \in \mathrm{CH}^3(A_t)_{\mathbb{Q}}$$
to a ruthless Hodge-theoretic test. The verdict is an **unconditional, airtight `NO-GO`** covering not only $G_{32}$'s 1D fibers, but **every** isotrivial family of homologically trivial $1$-cycles of **every** dimension $k \ge 1$ over a generic Weil sixfold, as well as **every** non-isotrivial spread attempt via $[\mathcal{F}(\zeta)]^2$:

1. **Exact Pushforward Formula (`PROVED & VERIFIED BY SYMPY`):** On $\overline{F}_t \times A_t$, the codimension-$2$ relative Fourier–Mukai class $\mathcal{Y} = [\mathcal{F}_{\overline{F}_t \times A_t / \overline{F}_t}(\mathcal{Z})]_{\mathrm{codim}\,2} \in \mathrm{CH}^2(\overline{F}_t \times A_t)_{\mathbb{Q}}$ is supported **purely** in the Künneth piece $H^1(\overline{F}_t) \otimes H^3(A_t)$, and the exact Koszul-signed pushforward onto $W_K(A_t)_{\mathbb{C}} = \Lambda^6 V_+ \oplus \Lambda^6 V_-$ is
   $$\mathrm{cl}(W_t)\big|_{\Lambda^6 V_+} = -2 \int_{\overline{F}_t} \nu'_+(s) \wedge \overline{\nu'_-(s)}, \qquad \mathrm{cl}(W_t)\big|_{\Lambda^6 V_-} = -2 \int_{\overline{F}_t} \nu'_-(s) \wedge \overline{\nu'_+(s)},$$
   with unimodular (rank $9$, $|\det| = 1$) fiberwise wedge pairing $H^{1,2}(\Lambda^3 V_+) \times H^{2,1}(\Lambda^3 V_+) \to \Lambda^6 V_+$.
2. **Hodge-Level-3 Rigidity & Collapse of $\nu$ (`PROVED & VERIFIED BY SYMPY` — `NO-GO`):** On any generic Weil sixfold $A_t$ ($\mathrm{MT}(A_t) = \mathrm{GU}(3,3)$), the primitive third cohomology $P^3(A_t, \mathbb{Q})$ ($\dim_{\mathbb{Q}} = 208$) splits into **exactly two $\mathbb{Q}$-irreducible rational Hodge structures**:
   - $P^3(A_t, \mathbb{Q})^{\sigma = 1}$ ($\dim 40$, Hodge numbers **$(2, 18, 18, 2)$**, Hodge level **$3$**),
   - $P^3(A_t, \mathbb{Q})^{\sigma \neq 1}$ ($\dim 168$, Hodge numbers **$(18, 66, 66, 18)$**, Hodge level **$3$**).
   
   Because **both** $\mathbb{Q}$-irreducible summands have $h^{3,0} > 0$, $P^3(A_t, \mathbb{Q})$ contains **NO nonzero level-$1$ rational sub-Hodge structure**, i.e., $J_a(P^3(A_t)) = \mathbf{0}$. Consequently, for **any** smooth projective base $B$ of **any** dimension $k \ge 1$ (including $\overline{F}_t$), the induced Hodge morphism $H^1(B, \mathbb{Q})(-1) \to P^3(A_t, \mathbb{Q})$ is **identically zero**. Thus $\nu: \overline{F}_t \to J(P^3(A_t))$ is **constant** ($\nu'_+ \equiv \nu'_- \equiv 0$), and **$W_t$ has EXACT ZERO projection onto $W_K(A_t)$**.
3. **Arbitrary-Dimension Isotrivial Relative-FM No-Go vs. Codim-3 Correspondences (`PROVED & VERIFIED BY SYMPY` — `NO-GO`):** For **any** smooth projective $k$-fold $B$ ($k \ge 1$) and **any** family of $1$-cycles $\mathcal{Z} \in \mathrm{CH}^5(B \times A_t)_{\mathbb{Q}}$, the relative Fourier–Mukai transform obeys exact Künneth purity: $[\mathcal{F}_{B \times A_t / B}(\mathcal{Z})]_{\mathrm{codim}\,2}$ lies **purely** in $H^1(B) \otimes H^3(A_t)$ (all $(0,4),(2,2),(3,1),(4,0)$ terms vanish identically). Since its primitive part vanishes by Hodge-level-$3$ rigidity and its imprimitive part lies in $H^1(B) \otimes (\omega \wedge H^1(A_t))$ (whose cup square lands in $H^2(B) \otimes (\omega^2 \wedge H^2(A_t)) \perp W_K(A_t)$), **no** pushforward $(\mathrm{pr}_{A_t})_*(\mathcal{Y}^2 \cdot \mathrm{pr}_B^*\beta)$ can ever detect $W_K(A_t)$. To engage $P^3(A_t)$ via a fixed variety $Y$ requires a **codimension-$3$ correspondence** $\Gamma \in \mathrm{CH}^3(Y \times A_t)$ on a $\ge 3$-fold $Y$ (coupling $H^3(Y) \otimes P^3(A_t)$, Hodge level $3$ on both sides).
4. **Leray-Spread No-Go (`PROVED & VERIFIED BY SYMPY` — `NO-GO`):** On a non-isotrivial family $\pi: \mathcal{A}_S \to S$ (such as $\widetilde{\mathcal{R}}_4^3$), $\mathcal{Y}^2 \in \mathrm{CH}^4(\mathcal{A}_S)$ has nonzero Leray $L^2$-class in $H^2(S, \mathbb{W}_K) \subset H^8(\mathcal{A}_S)$, **yet** fiber restriction $i_s^*$ kills $L^2 \to 0$, $\pi_*(\mathcal{Y}^2) = 0$ by dimension, $\pi_*(\mathcal{Y}^2 \cdot \omega^k) = 0$ since $\mathbb{W}_K \cup \omega^k = 0$, and pairing $\pi_*(\mathcal{Y}^2 \cdot \Xi)$ is nonzero on $\mathbb{W}_K$ **if and only if** $\Xi$ *already* carries a nonzero $\mathbb{W}_K$-component.

---

## 1. Exact Pushforward Formula on an Isotrivial 1-Parameter Family $\overline{F}_t \times A_t \to \overline{F}_t$ (`PROVED & VERIFIED BY SYMPY`)

Let $A_t$ be a fixed generic Weil sixfold for $K = \mathbb{Q}(\sqrt{-3})$ (in particular, a generic non-split $d = -2$ Weil sixfold in the image of the $G_{32}$, $r = 13$ period map $\mathcal{M}_{0,13} \twoheadrightarrow \mathcal{M}_3(K, d = -2)$), and let $\overline{F}_t$ be a smooth projective curve compactifying (a finite base change of) the 1-dimensional isotrivial fiber $F_t \subset \mathcal{M}_{0,13}$.

Let $\mathcal{Z} \in \mathrm{CH}^5(\overline{F}_t \times A_t)_{\mathbb{Q}}$ be a 1-parameter family of 1-cycles on $A_t$ (for example, the closure of the fiberwise Prym–Ceresa $1$-cycle $\zeta_{\mathrm{Prym}}(s) \in \mathrm{CH}_1(A_t)_{\mathrm{hom}}$ from $C_s / G_{25} \to A_t$). Identifying $A_t^\vee \cong_{\mathbb{Q}} A_t$ via the $K$-compatible polarization $\omega$, define the codimension-$2$ relative Beauville Fourier–Mukai transform
$$\mathcal{Y} := \Big[\mathcal{F}_{\overline{F}_t \times A_t / \overline{F}_t}(\mathcal{Z})\Big]_{\mathrm{codim}\,2} \in \mathrm{CH}^2(\overline{F}_t \times A_t)_{\mathbb{Q}},$$
and form the algebraic codimension-$3$ cycle on $A_t$:
$$W_t := (\mathrm{pr}_{A_t})_*(\mathcal{Y}^2) \in \mathrm{CH}^3(A_t)_{\mathbb{Q}}.$$

**Proposition 1.1 (Exact Künneth & Koszul-Signed Pushforward Formula — `PROVED & VERIFIED BY SYMPY`).**
1. *The cohomology class $\mathrm{cl}(\mathcal{Y}) \in H^4(\overline{F}_t \times A_t, \mathbb{Q})$ is supported **purely** in the single Künneth summand $H^1(\overline{F}_t, \mathbb{Q}) \otimes H^3(A_t, \mathbb{Q})$: $\gamma_{0,4} = \gamma_{2,2} = 0$ identically.*
2. *Writing the $\sigma$-invariant primitive component of $\gamma_{1,3} = \mathrm{cl}(\mathcal{Y})$ in Hodge type $(2,2)$ as*
   $$\gamma_{1,3}\big|_{\Lambda^3 V_+ \oplus \Lambda^3 V_-} = \nu'_+ + \nu'_- + \overline{\nu'_+} + \overline{\nu'_-},$$
   *where $\nu'_\pm \in H^{1,0}(\overline{F}_t) \otimes H^{1,2}(\Lambda^3 V_\pm)$ and $\overline{\nu'_\mp} \in H^{0,1}(\overline{F}_t) \otimes H^{2,1}(\Lambda^3 V_\pm)$ are the holomorphic/antiholomorphic differentials of the Abel–Jacobi map $\nu = (\nu_+, \nu_-): \overline{F}_t \to J(\Lambda^3 V_+ \oplus \Lambda^3 V_-)$, the pushforward class $\mathrm{cl}(W_t) \in H^6(A_t, \mathbb{Q})$ projected to $W_K(A_t)_{\mathbb{C}} = \Lambda^6 V_+ \oplus \Lambda^6 V_-$ is*
   $$\mathrm{cl}(W_t)\big|_{\Lambda^6 V_+} = -2 \int_{\overline{F}_t} \nu'_+(s) \wedge \overline{\nu'_-(s)}, \qquad \mathrm{cl}(W_t)\big|_{\Lambda^6 V_-} = -2 \int_{\overline{F}_t} \nu'_-(s) \wedge \overline{\nu'_+(s)}.$$

*Proof.*
1. Write $\mathrm{cl}(\mathcal{Z}) = \sum_a z_{a, 10-a} \in \bigoplus_a H^a(\overline{F}_t) \otimes H^{10-a}(A_t)$. Since $\mathrm{ch}_q(\mathcal{P}_{A_t}) \in H^q(A_t) \otimes H^q(A_t^\vee)$ has bidegree $(q,q)$, fiberwise integration over $A_t$ (real dimension $12$) pairs $H^{10-a}(A_t)$ uniquely with $q = 12 - (10 - a) = a + 2$, sending $z_{a, 10-a}$ into $H^a(\overline{F}_t) \otimes H^{a+2}(A_t)$ (total degree $2a + 2$, codimension $a + 1$). Taking codimension $2$ forces $a = 1$, leaving only $\gamma_{1,3} \in H^1(\overline{F}_t) \otimes H^3(A_t)$.
2. By the graded-commutative Koszul sign rule on $\overline{F}_t \times A_t$, for $(f_1 \otimes w_1), (f_2 \otimes w_2) \in H^1(\overline{F}_t) \otimes H^3(A_t)$,
   $$(f_1 \otimes w_1) \cup (f_2 \otimes w_2) = (-1)^{\deg(w_1)\deg(f_2)} (f_1 \wedge f_2) \otimes (w_1 \wedge w_2) = -(f_1 \wedge f_2) \otimes (w_1 \wedge w_2).$$
   Projecting $\gamma_{1,3} \cup \gamma_{1,3}$ onto $H^2(\overline{F}_t) \otimes \Lambda^6 V_+$ retains only the two cross-terms $\nu'_+ \cup \overline{\nu'_-}$ and $\overline{\nu'_-} \cup \nu'_+$ (since $\nu'_+ \cup \nu'_+ = 0$ on the $1$-dimensional base $\overline{F}_t$ and $\nu'_+ \cup \overline{\nu'_+} \in \Lambda^3 V_+ \otimes \Lambda^3 V_- \perp \Lambda^6 V_+$). Swapping the two factors flips the sign in **both** $H^1(\overline{F}_t)$ ($-1$) and $H^3(A_t)$ ($-1$), so the two cross-terms **add** with sign $-2$:
   $$(\gamma_{1,3} \cup \gamma_{1,3})\big|_{H^2(\overline{F}_t) \otimes \Lambda^6 V_+} = -2\, \nu'_+ \wedge \overline{\nu'_-}.$$
   Integrating over $\overline{F}_t$ gives the stated formula. Verified symbolically in `work/r18_g32_1d_fiber_ceresa_audit.py` (Part 1), together with the unimodular non-degeneracy ($\mathrm{rank} = 9/9$, $|\det| = 1$) of the fiberwise wedge pairing $H^{1,2}(\Lambda^3 V_+) \times H^{2,1}(\Lambda^3 V_+) \to \Lambda^6 V_+$. $\blacksquare$

---

## 2. Hodge-Level-3 Rigidity of $P^3(A_t)$ & Collapse of $\nu: \overline{F}_t \to J(P^3(A_t))$ (`PROVED & VERIFIED BY SYMPY` — `NO-GO`)

Proposition 1.1 shows that the formal pushforward pairing is **non-degenerate** whenever $\nu'_\pm \not\equiv 0$. We now prove that on **every** generic Weil sixfold $A_t$, Hodge-level rigidity forces $\nu'_\pm \equiv 0$ identically.

### 2.1 Complete $\mathbb{Q}$-Irreducible Decomposition and Hodge Numbers of $H^3(A_t, \mathbb{Q})$ (`PROVED & VERIFIED BY SYMPY`)

Let $A_t$ be a generic Weil sixfold for $K = \mathbb{Q}(\sqrt{-3})$ (either split $d = -1$ or non-split $d = -2$), so its Mumford–Tate group is $\mathrm{MT}(A_t) = \mathrm{GU}(3,3)$ (with derived group $\mathrm{MT}^{\mathrm{der}}(A_t) = \mathrm{SU}(3,3)$ and center $Z(\mathrm{GU}(3,3)) = \mathrm{Res}_{K/\mathbb{Q}}\mathbb{G}_m$). Decompose $H^1(A_t, \mathbb{C}) = V_+ \oplus V_-$ with $\dim V_\pm = 6$, $V_\pm = V_\pm^{1,0} \oplus V_\pm^{0,1}$ ($3 + 3$ each), and $V_- = \overline{V_+} \cong V_+^\vee$ under $\mathrm{SU}(3,3)$.

**Theorem 2.1 ($\mathbb{Q}$-Irreducibility and Hodge Level of $P^3(A_t, \mathbb{Q})$ — `PROVED & VERIFIED BY SYMPY`).**
*For a generic Weil sixfold $A_t$ ($\mathrm{MT}(A_t) = \mathrm{GU}(3,3)$), $H^3(A_t, \mathbb{Q})$ ($\dim_{\mathbb{Q}} = 220$) decomposes into **exactly three** $\mathbb{Q}$-irreducible rational sub-Hodge structures:*

| $\mathbb{Q}$-Irreducible Summand | Complexification ($\mathrm{SU}(3,3)$-Reps) | $\dim_{\mathbb{Q}}$ | Center $z \in K^\times$ Eigenvalues | Exact Hodge Numbers $(h^{3,0}, h^{2,1}, h^{1,2}, h^{0,3})$ | Hodge Level |
| :--- | :--- | :---: | :---: | :---: | :---: |
| $H^3_{\mathrm{imprim}}(A_t, \mathbb{Q}) = \omega \wedge H^1(A_t, \mathbb{Q})$ | $\mathbf{6} \oplus \mathbf{\bar{6}}$ | $12$ | $|z|^2 z,\; |z|^2 \bar{z}$ | $(0, 6, 6, 0)$ | **$1$** |
| $P^3(A_t, \mathbb{Q})^{\sigma = 1}$ | $\Lambda^3 V_+ \,(\mathbf{20}) \oplus \Lambda^3 V_- \,(\mathbf{20})$ | $40$ | $z^3,\; \bar{z}^3$ | **$(2, 18, 18, 2)$** | **$3$** |
| $P^3(A_t, \mathbb{Q})^{\sigma \neq 1}$ | $(\Lambda^2 V_+ \otimes V_-)_{\mathrm{prim}}\,(\mathbf{84}) \oplus (V_+ \otimes \Lambda^2 V_-)_{\mathrm{prim}}\,(\mathbf{\overline{84}})$ | $168$ | $|z|^2 z,\; |z|^2 \bar{z}$ | **$(18, 66, 66, 18)$** | **$3$** |
| **Total $H^3(A_t, \mathbb{Q})$** | **$\Lambda^3(V_+ \oplus V_-)$** | **$220$** | — | **$(20, 90, 90, 20)$** | **$3$** |

*Consequently:*
1. *The primitive cohomology $P^3(A_t, \mathbb{Q})$ ($\dim_{\mathbb{Q}} = 208$) contains **NO** nonzero rational sub-Hodge structure of Hodge level $1$ (i.e., of type $(2,1) \oplus (1,2)$).*
2. *The algebraic part of the primitive intermediate Jacobian vanishes identically:*
   $$J_a\big(P^3(A_t)\big) = \mathbf{0}.$$
3. *The maximal level-$1$ rational sub-Hodge structure of the full $H^3(A_t, \mathbb{Q})$ is **precisely** the imprimitive summand $\omega \wedge H^1(A_t, \mathbb{Q}) \cong H^1(A_t, \mathbb{Q})(-1)$.*

*Proof.*
- Under $\mathrm{SL}(6, \mathbb{C}) = \mathrm{SU}(3,3)_{\mathbb{C}}$, the Weyl dimension formula gives irreducibility of $\Lambda^3 V_+ = V(\varpi_3)$ ($\dim 20$) and $(\Lambda^2 V_+ \otimes V_-)_{\mathrm{prim}} = V(\varpi_2 + \varpi_5)$ ($\dim 84 = 90 - 6$, where surjectivity of the Lefschetz contraction $\Lambda_\omega: \Lambda^2 V_+ \otimes V_- \to V_+$ of rank $6$ is verified explicitly in `work/r18_g32_1d_fiber_ceresa_audit.py`).
- Under the center $Z(\mathrm{GU}(3,3))(\mathbb{Q}) = K^\times$, $z \in K^\times$ acts on $V_+$ by $z$ and on $V_-$ by $\bar{z}$. Hence $z$ acts on $\Lambda^3 V_+$ by $z^3$ and on $\Lambda^3 V_-$ by $\bar{z}^3$. At $z = 2 + \sqrt{-3} \in K^\times$, $z^3 - \bar{z}^3 = 18\sqrt{-3} \neq 0$, so $\Lambda^3 V_+$ and $\Lambda^3 V_-$ are **non-isomorphic** irreducible $\mathrm{GU}(3,3)_{\mathbb{C}}$-representations swapped by $\mathrm{Gal}(K/\mathbb{Q})$. Therefore $P^3(A_t, \mathbb{Q})^{\sigma=1} = (\Lambda^3 V_+ \oplus \Lambda^3 V_-)^{\mathrm{Gal}(K/\mathbb{Q})}$ is **$\mathbb{Q}$-irreducible** as a $\mathrm{MT}(A_t)$-module, hence as a rational Hodge structure.
- Likewise, $z$ acts on $(\Lambda^2 V_+ \otimes V_-)_{\mathrm{prim}}$ by $z^2\bar{z} = |z|^2 z$ and on its conjugate by $|z|^2 \bar{z}$ (distinct at $z = 2 + \sqrt{-3}$, difference $14\sqrt{-3} \neq 0$), so $P^3(A_t, \mathbb{Q})^{\sigma \neq 1}$ is also **$\mathbb{Q}$-irreducible** as a rational Hodge structure.
- Counting $(p,q)$-pieces: $\Lambda^3 V_+$ has $(\binom{3}{3}, \binom{3}{2}\binom{3}{1}, \binom{3}{1}\binom{3}{2}, \binom{3}{3}) = (1, 9, 9, 1)$, giving $(2, 18, 18, 2)$ for $P^3(A_t, \mathbb{Q})^{\sigma=1}$; $\Lambda^2 V_+ \otimes V_-$ has $(9, 36, 36, 9)$ minus $(0, 3, 3, 0)$ for $\omega \wedge V_+$, leaving $(9, 33, 33, 9)$ for $\mathbf{84}$ and $(18, 66, 66, 18)$ for $P^3(A_t, \mathbb{Q})^{\sigma \neq 1}$.
- Since every rational sub-Hodge structure of $P^3(A_t, \mathbb{Q})$ is a direct sum of a subset of its $\mathbb{Q}$-irreducible summands, and **both** summands have $h^{3,0} > 0$, no nonzero rational sub-Hodge structure of $P^3(A_t, \mathbb{Q})$ can have Hodge type $(2,1) \oplus (1,2)$ (level $1$). Thus $J_a(P^3(A_t)) = 0$. $\blacksquare$

### 2.2 Unconditional Collapse of the $G_{32}$ 1D-Fiber Prym–Ceresa Pushforward (`PROVED` — `NO-GO`)

**Corollary 2.2 (Collapse of $\nu: \overline{F}_t \to J(P^3(A_t))$ and $W_t|_{W_K} = 0$ — `PROVED`, `NO-GO`).**
*For ANY smooth projective curve $\overline{F}_t$ (in particular, the compactified 1-dimensional fiber of the $G_{32}$, $r = 13$ period map over a generic non-split Weil sixfold $A_t$) and ANY algebraic family of $1$-cycles $\mathcal{Z} \in \mathrm{CH}^5(\overline{F}_t \times A_t)_{\mathbb{Q}}$:*
1. *The primitive Abel–Jacobi map $\nu: \overline{F}_t \to J(P^3(A_t))$ is **CONSTANT** on every connected component of $\overline{F}_t$: $\nu'_+(s) \equiv 0$ and $\nu'_-(s) \equiv 0$.*
2. *The pushforward algebraic $3$-cycle $W_t = (\mathrm{pr}_{A_t})_*([\mathcal{F}_{\overline{F}_t \times A_t / \overline{F}_t}(\mathcal{Z})]_{\mathrm{codim}\,2}^2) \in \mathrm{CH}^3(A_t)_{\mathbb{Q}}$ satisfies*
   $$\mathrm{cl}(W_t) \in \mathbb{Q}\omega^3, \qquad \mathrm{cl}(W_t)\big|_{W_K(A_t)} = \mathbf{0}.$$

*Proof.*
1. The Künneth component $\gamma_{1,3} \in H^1(\overline{F}_t, \mathbb{Q}) \otimes H^3(A_t, \mathbb{Q})$ of the algebraic $(2,2)$-class $\mathrm{cl}(\mathcal{Y})$ defines, via Poincaré duality on $\overline{F}_t$, a morphism of rational Hodge structures
   $$\Phi_{\mathcal{Y}}: H^1(\overline{F}_t, \mathbb{Q})(-1) \longrightarrow H^3(A_t, \mathbb{Q}).$$
   Since $H^1(\overline{F}_t, \mathbb{Q})(-1)$ has pure Hodge type $(2,1) \oplus (1,2)$ (level $1$), Theorem 2.1 forces $\mathrm{im}(\Phi_{\mathcal{Y}}) \subseteq \omega \wedge H^1(A_t, \mathbb{Q})$. Hence the primitive projection $\gamma_{1,3}^{\mathrm{prim}} \in H^1(\overline{F}_t, \mathbb{Q}) \otimes P^3(A_t, \mathbb{Q})$ vanishes **identically**, which is equivalent to $d\nu = \nu' \equiv 0$, so $\nu: \overline{F}_t \to J(P^3(A_t))$ is constant.
2. Even if $\mathcal{Z}_s$ has non-constant Albanese image in $A_t$, $\gamma_{1,3} \in H^1(\overline{F}_t, \mathbb{Q}) \otimes (\omega \wedge H^1(A_t, \mathbb{Q}))$ implies
   $$\gamma_{1,3} \cup \gamma_{1,3} \in H^2(\overline{F}_t, \mathbb{Q}) \otimes \big(\omega^2 \wedge H^2(A_t, \mathbb{Q})\big).$$
   Integrating over $\overline{F}_t$ yields a Hodge $(3,3)$-class in $\omega^2 \wedge \mathrm{Hdg}^1(A_t, \mathbb{Q}) = \mathbb{Q}\omega^3$, which is strictly orthogonal to $W_K(A_t)$ (the $(V_+, V_-)$-bidegrees of $\omega^2 \wedge H^2(A_t)$ are $\{(4,2), (3,3), (2,4)\}$, disjoint from $\{(6,0), (0,6)\}$; verified in Part 3 of the script). $\blacksquare$

---

## 3. Generalization to Arbitrary-Dimensional Isotrivial Fibers $B$ ($\dim B = k \ge 1$) vs. Codimension-$3$ Correspondences (`PROVED & VERIFIED BY SYMPY` — `NO-GO`)

Does increasing the dimension of the isotrivial fiber $B$ (e.g., to surfaces $k = 2$ or $k$-folds $k \ge 3$) rescue the relative Fourier–Mukai normal-function-squared construction? **NO.**

**Theorem 3.1 (Hodge-Level-3 Isotrivial Normal-Function No-Go for ALL Base Dimensions $k \ge 1$ — `PROVED & VERIFIED BY SYMPY`, `NO-GO`).**
*Let $B$ be **any** smooth projective variety of **any** dimension $k \ge 1$, let $A_t$ be a generic Weil sixfold ($\mathrm{MT}(A_t) = \mathrm{GU}(3,3)$), and let $\mathcal{Z} \in \mathrm{CH}^5(B \times A_t)_{\mathbb{Q}}$ be **any** algebraic family of $1$-cycles on $A_t$. Set $\mathcal{Y} := [\mathcal{F}_{B \times A_t / B}(\mathcal{Z})]_{\mathrm{codim}\,2} \in \mathrm{CH}^2(B \times A_t)_{\mathbb{Q}}$. Then:*
1. *(Exact Relative-FM Künneth Purity)* $\mathrm{cl}(\mathcal{Y}) \in H^4(B \times A_t, \mathbb{Q})$ lies **purely** in $H^1(B, \mathbb{Q}) \otimes H^3(A_t, \mathbb{Q})$; all other Künneth components ($\gamma_{0,4}, \gamma_{2,2}, \gamma_{3,1}, \gamma_{4,0}$) vanish **identically**.
2. *(Primitive Vanishing)* By Hard Lefschetz on $B$ (with ample class $L_B \in H^2(B, \mathbb{Q})$), $\gamma_{1,3}$ induces a Hodge morphism $H^1(B, \mathbb{Q})(-1) \xrightarrow{\alpha \mapsto \int_B (\alpha \cup L_B^{k-1}) \cup \gamma_{1,3}} H^3(A_t, \mathbb{Q})$ whose primitive projection vanishes identically by Theorem 2.1. Hence
   $$\mathrm{cl}(\mathcal{Y}) \in H^1(B, \mathbb{Q}) \otimes \big(\omega \wedge H^1(A_t, \mathbb{Q})\big),$$
   and $\mathrm{cl}(\mathcal{Y}) = \mathbf{0}$ identically whenever $\mathrm{Alb}(\mathcal{Z}_s)$ is constant (e.g., for all Prym–Ceresa families).
3. *(Zero Weil Projection for All Pushforwards)* For **every** class $\beta \in H^{2k-2}(B, \mathbb{Q})$, the pushforward $(\mathrm{pr}_{A_t})_*(\mathrm{cl}(\mathcal{Y})^2 \cdot \mathrm{pr}_B^*\beta)$ lies in $\omega^2 \wedge \mathrm{Hdg}^1(A_t, \mathbb{Q}) = \mathbb{Q}\omega^3$, hence has **EXACT ZERO projection onto $W_K(A_t)$**.

*Proof.* The exact degree identity $(10 - a) + q = 12 \implies q = a + 2$ from Proposition 1.1(1) holds verbatim for any $\dim B = k \ge 1$: for $\mathcal{Z} \in \mathrm{CH}^5(B \times A_t)_{\mathbb{Q}}$, the codimension-$p$ piece $[\mathcal{F}_{B \times A_t / B}(\mathcal{Z})]_{\mathrm{codim}\,p}$ is supported **purely** in $H^{p-1}(B) \otimes H^{p+1}(A_t)$. For $p = 2$, only $(1,3)$ survives. Since $H^1(B, \mathbb{Q})(-1)$ has Hodge level $1$ for **every** smooth projective variety $B$ regardless of $\dim B$, Theorem 2.1 kills the $H^1(B) \otimes P^3(A_t)$ component unconditionally, leaving only $H^1(B) \otimes (\omega \wedge H^1(A_t))$, whose square lies in $H^2(B) \otimes (\omega^2 \wedge H^2(A_t)) \perp W_K(A_t)$. $\blacksquare$

### Exact Contrast: What *Does* Clear the Hodge-Level-3 Barrier? (`PROVED` / `OPEN`)
- **Codimension-$2$ cycles $\mathcal{Y} \in \mathrm{CH}^2(B \times A_t)$** (including all relative Fourier–Mukai transforms of $1$-cycle families $\mathcal{Z}$) have total degree $4$, so their **only** coupling to $P^3(A_t)$ is $H^1(B) \otimes P^3(A_t)$ — permanently blocked by Hodge level $1 < 3$.
- To couple a fixed variety $Y$ to $P^3(A_t)$ without hitting the Hodge-level-$3$ wall requires $H^3(Y, \mathbb{Q}) \otimes P^3(A_t, \mathbb{Q}) \subset H^6(Y \times A_t, \mathbb{Q})$ — i.e., a **codimension-$3$ correspondence** $\Gamma \in \mathrm{CH}^3(Y \times A_t)_{\mathbb{Q}}$ on a variety $Y$ of dimension $\ge 3$ with $h^{3,0}(Y) > 0$ (Hodge level $3$ on **both** sides!). On a $3$-fold $Y$, $(\mathrm{pr}_{A_t})_*(\Gamma^2) \in \mathrm{CH}^3(A_t)_{\mathbb{Q}}$ has cohomology class $\int_Y \Gamma_{3,3} \cup \Gamma_{3,3} \in H^6(A_t, \mathbb{Q})$, which is **not** obstructed by Hodge level (but constructing such a $\Gamma$ is equivalent to constructing a level-$3$ Hodge correspondence $Y \vdash A_t$, i.e., of the same intrinsic depth as the Weil class itself).

---

## 4. The Leray-Spread No-Go Theorem on Non-Isotrivial Families $\pi: \mathcal{A}_S \to S$ (`PROVED & VERIFIED BY SYMPY` — `NO-GO`)

Finally, we seal the remaining loophole: what if one stays on a **non-isotrivial** family $\pi: \mathcal{A}_S \to S$ (such as $S = \widetilde{\mathcal{R}}_4^3$ from Round 17, or the universal $G_{32}$ family over $\mathcal{M}_{0,13}$), where the VHS $\mathbb{V} = R^3\pi_*\mathbb{Q}_{\mathrm{prim}}^{\sigma=1}$ is non-constant, $\delta\nu \neq 0$, and $\mathcal{Y}^2 \in \mathrm{CH}^4(\mathcal{A}_S)_{\mathbb{Q}}$ has a genuinely **nonzero** Leray $L^2$-class in $H^2(S, \mathbb{W}_K) \subset H^8(\mathcal{A}_S, \mathbb{Q})$?

**Theorem 4.1 (Leray-Spread No-Go Theorem — `PROVED & VERIFIED BY SYMPY`, `NO-GO`).**
*Let $\pi: \mathcal{A}_S \to S$ be a smooth projective family of generic Weil sixfolds with a relative $1$-cycle $\mathcal{Z} \in \mathrm{CH}^5(\mathcal{A}_S)_{\mathbb{Q}}$ and $\mathcal{Y} = [\mathcal{F}_{\mathcal{A}_S/S}(\mathcal{Z})]_{\mathrm{codim}\,2} \in \mathrm{CH}^2(\mathcal{A}_S)_{\mathbb{Q}}$, so $\mathrm{cl}(\mathcal{Y}^2) \in L^2 H^8(\mathcal{A}_S, \mathbb{Q})$ has $\mathrm{gr}^2_L \mathrm{cl}(\mathcal{Y}^2) \in H^2(S, \mathbb{W}_K)$. Then **none** of the standard functorial operations can extract a nonzero Weil class in $W_K(A_s)$ on a single fiber $A_s$:*
1. *(Fiber Restriction)* For every $s \in S$, $i_s^*: H^8(\mathcal{A}_S, \mathbb{Q}) \to H^8(A_s, \mathbb{Q})$ factors through $L^0/L^1 = H^0(S, R^8\pi_*\mathbb{Q})$, hence kills $L^2 H^8(\mathcal{A}_S, \mathbb{Q})$ identically: $i_s^*(\mathrm{cl}(\mathcal{Y}^2)) = \mathbf{0}$ (and $i_s^*(\mathcal{Y}^2) \in \mathrm{CH}^4_{(2)}(A_s) \subset \mathrm{CH}^4_{\mathrm{hom}}(A_s)$ even has wrong codimension $4 \neq 3$).
2. *(Pushforward along $\pi: \mathcal{A}_S \to S$)* Since $\pi$ has relative dimension $6$, $\pi_*: H^q(\mathcal{A}_S) \to H^{q-12}(S)$ satisfies:
   - $\pi_*(\mathcal{Y}^2) = 0$ identically ($q = 8 < 12$);
   - $\pi_*(\mathcal{Y}^2 \cdot \omega^k) = 0$ on the $\mathbb{W}_K$-component for all $k \ge 1$, since $\mathbb{W}_K \cup \omega^k = 0$ identically ($\dim V_+ = 6 \implies \Lambda^{6+k} V_+ = 0$);
   - For any auxiliary cycle $\Xi \in \mathrm{CH}^r(\mathcal{A}_S)_{\mathbb{Q}}$, fiberwise Poincaré duality on $R^6\pi_*\mathbb{Q}$ pairs $\Lambda^6 V_+$ **solely** with $\Lambda^6 V_-$ (and vice versa). Hence $\pi_*(\mathcal{Y}^2 \cdot \Xi) \in H^{2r-4}(S, \mathbb{Q})$ detects the $H^2(S, \mathbb{W}_K)$-component of $\mathcal{Y}^2$ **if and only if** $\Xi$ *already* carries a nonzero Leray component in $H^*(S, \mathbb{W}_K)$ — and even then yields only a base class on $S$, not a cycle on $A_s$.
3. *(Restriction to an Isotrivial Subfamily $B \hookrightarrow S$)* Passing to any subvariety $B \subset S$ over which $\mathcal{A}_B \cong B \times A_t$ is isotrivial (so that $\mathrm{pr}_{A_t}: \mathcal{A}_B \to A_t$ exists) triggers Theorem 3.1, which collapses $\mathrm{cl}(\mathcal{Y})|_{\mathcal{A}_B}^{\mathrm{prim}} = 0$ and kills $(\mathrm{pr}_{A_t})_*(\mathcal{Y}^2|_{\mathcal{A}_B})|_{W_K(A_t)} = 0$.

---

## 5. Strategic Bottom Line (`NO-GO` Closure)

The **exact Catch-22** between Theorems 3.1 and 4.1 permanently closes the entire Prym–Ceresa / Abel–Jacobi normal-function-squared route to Weil classes on generic Weil sixfolds:
- **Non-isotrivial base $S$:** $\delta\nu \neq 0$ and $[\mathcal{F}(\zeta)]^2 \neq 0$ in $H^2(S, \mathbb{W}_K)$, **but** there is no projection $\mathcal{A}_S \to A_s$ and fiber restriction kills $H^2(S) \to 0$.
- **Isotrivial base $B$ (of any dimension $k \ge 1$, including $G_{32}$'s 1D fibers):** $\mathrm{pr}_{A_t}: B \times A_t \to A_t$ exists, **but** $J_a(P^3(A_t)) = 0$ (Hodge-level-$3$ rigidity of both $\mathbb{Q}$-irreducible summands of $P^3(A_t)$) forces $\nu|_B$ to be constant and kills the pushforward to $0$ on $W_K(A_t)$.

Any genuine construction of an algebraic $3$-cycle hitting $W_K(A_t)$ on a generic Weil sixfold must therefore **bypass** codimension-$2$ normal-function spreads altogether — either via a **direct $3$-fold** inside $A_t$ (requiring $\ge 2$-dimensional isotrivial fibers of curves, or a direct codimension-$3$ subvariety) or via a genuine **Hodge-level-$3$ codimension-$3$ correspondence** $\Gamma \in \mathrm{CH}^3(Y \times A_t)$ on a $\ge 3$-fold $Y$ with $h^{3,0}(Y) > 0$.
