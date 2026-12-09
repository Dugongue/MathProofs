# M1 Round 4 Report: Fermat Fourfold Hodge Decidability, Shimura Rigid Points, Tensor Orientation Periods, and Brauer Compositum $\longleftrightarrow$ Weil / Obstructed $\mathrm{SO}^*(6)$ Hodge Frontier

**Slot:** Worker M1 (Round 4 — 4-Project `MathProofs` Crossover with Our Hodge / Weil / Obstructed-$\mathrm{SO}^*(6)$ Frontier).  
**Verification Script:** `work/m1r4_fermat_shimura_brauer_orientation_hodge.py` (100% exact integer, rational, and SymPy `DomainMatrix(QQ)` arithmetic; runs in `0.41 s`, exit code `0`).  
**Epistemic Tags:** `PROVED`, `VERIFIED BY SYMPY`, `CONDITIONAL`, `OPEN`, `NO-GO`.

---

## 0. Audit of the Four `MathProofs` Projects & Conditional Provenance

Before stating the three crossover theorems, we audit the exact logical status of every theorem imported from the four `MathProofs` packages, separating **unconditional** results from **conditional / unaudited / announced** external inputs:

| `MathProofs` Project | Unconditional Core Results | Conditional / Announced External Inputs (Flagged Honestly) |
| :--- | :--- | :--- |
| **`FermatFourfoldHodgeAlgebraicityDecidable`** | **Thm 1** (SNF integer-lattice membership decidability); **Thm 4** (effective $\mathbb{Z}$-basis of $\mathrm{Hdg}(X^4_m)$ via Pham / Shioda–Aoki characters); **Thm 3(1)–(2)** reduction logic *given* finite exponent $e = \exp(\mathrm{Hdg}/\mathrm{Alg})$. | **Thm 2 & Thm 3(3):** `CONDITIONAL` on unaudited `hexagon:2612.00772` (*Heavy Sack Theorem*, citing `2612.00291` *Piggy Bank*): asserts $\mathrm{Alg}(X^4_m) = \mathrm{Hdg}(X^4_m)$ for $m \in \{6,8,9,10,12,14,15,20\}$ and $m = 5\ell$ ($\ell \ge 7$), and finite exponent $e \mid m^\infty$ under glue-reachability (Theorem F). |
| **`TensorOrientationPeriods`** | **Lean 4 proved (`OrientationPeriods.lean`):** `prime_shift_criterion` (a function $c: G \to C$ on a finite group $G$ has trivial right-stabilizer iff every prime-order $g \in G$ moves $c$); `sandwich_weights_surjective` (for any abelian group $A$, $(x-y+u,\, y,\, -x-2u)$ surjects onto $A^3$). | **None** (both Lean 4 lemmas are 100% unconditional). |
| **`BrauerCompositumProblemAndAnnouncedAnalyticStatements`** | **Lem 1** ($\theta = \mathrm{Ind}_J^G 1 + \mathrm{Ind}_H^G 1 - \mathrm{Ind}_{H_1}^G 1 - \mathrm{Ind}_{H_2}^G 1$ is a genuine character with $\langle \theta, 1 \rangle = 0$); **Thm 3** (Brauer's compositum quotient $\zeta_{KM}\zeta_k/(\zeta_K\zeta_M)$ is entire unconditionally whenever $\mathrm{Gal}(N/k)$ is an **$M$-group**, e.g. abelian, dihedral, nilpotent, supersolvable). | **Thm 2, Thm 4, Cor 5–6:** `CONDITIONAL` on announced (unreleased-proof) Dec. 2026 Lean statements `ExtendedRiemannHypothesis.lean` (ERH), `ArtinHolomorphy.lean`, `DedekindConjecture.lean` (L. Alpöge et al.). |
| **`ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover`** | **Thm 1** (upward closure of rigidity & exact 5-type classification on $Y(1)^2$); **Thm 3** (totally real iterated abelian wreath realizations; finite local completion condition $\Sigma_V$ for Severi–Brauer & quadric splitting); **Thm 5(a)** ($T(E \times E)/m \hookrightarrow CH_0(E \times E)/m$); **Thm 6(a)** (non-split toric coset collapse). | **Thm 2:** `CONDITIONAL` on unaudited `hexagon:2612.00900` (`(H-RigidZP)`). **Thm 4:** `CONDITIONAL` on unaudited `hexagon:2612.00875` (`(H-StrongMalle)`) + `arXiv:2612.08971`. **Thm 5(b):** modulo refereed-track `arXiv:2612.13266` (Hiranouchi). **Thm 6(b):** modulo `arXiv:2612.06070` (Chen). |

---

## 1. Theorem A: `FermatFourfoldHodgeAlgebraicityDecidable` $\longleftrightarrow$ Shioda Inductive Structure on R21/C1r2 Degree-12 Fourfolds & Explicit Weil $A_6, A_8$

### 1.1 Exact Pham / Shioda–Aoki Character Enumeration on $X^4_m$ (`PROVED & VERIFIED BY SYMPY`)

For the Fermat fourfold $X^4_m : z_0^m + \dots + z_5^m = 0 \subset \mathbb{P}^5$, `FermatFourfoldHodgeAlgebraicityDecidable` Theorem 4 presents $\mathrm{Hdg}(X^4_m)$ via the character set $A_m = \{a \in (\mathbb{Z}/m)^6 : a_i \neq 0,\; \sum a_i \equiv 0 \pmod m\}$ and the Shioda–Aoki Hodge criterion $t(sa) = \frac{1}{m}\sum_{i=0}^5 \langle s a_i \rangle = 3$ for all $s \in (\mathbb{Z}/m)^\times$. A Hodge character $a$ is **Shioda-decomposable** if $a_i + a_j \equiv 0 \pmod m$ for some $i < j$ (reducing inductively to products of lower-dimensional Fermat varieties), and **indecomposable** otherwise. Exact enumeration in our script yields:

| Fermat Fourfold $X^4_m$ | $\dim H^4_{\mathrm{prim}}(X^4_m)$ | $\dim \mathrm{Hdg}^2_{\mathrm{prim}}(X^4_m)$ | Shioda-Decomposable | Indecomposable ($S_6$-Types) | Status of `HodgeAlg(X^4_m)` |
| :---: | :---: | :---: | :---: | :---: | :--- |
| $X^4_3$ | $22$ | $20$ | $20$ | $0$ ($0$) | Unconditionally decidable (cubic fourfold) |
| $X^4_4$ | $183$ | $141$ | $141$ | $0$ ($0$) | Unconditionally decidable (Shioda 1979) |
| $X^4_6$ | $2{,}605$ | $1{,}751$ | $1{,}721$ | $30$ ($2$) | `CONDITIONAL` on Heavy Sack (`2612.00772`) |
| $X^4_8$ | $14{,}707$ | $5{,}881$ | $5{,}701$ | $180$ ($2$) | `CONDITIONAL` on Heavy Sack (`2612.00772`) |
| **$X^4_{12}$** | **$147{,}631$** | **$52{,}991$** | **$49{,}421$** | **$3{,}570$ ($22$)** | `CONDITIONAL` on Heavy Sack (`2612.00772`) |

*(At $m=12$, the first $6$ of the $22$ indecomposable $S_6$-types are $(1,1,6,9,9,10)$, $(1,1,7,7,10,10)$, $(1,1,7,8,9,10)$, $(1,1,8,8,9,9)$, $(1,2,8,8,8,9)$, $(1,3,7,7,8,10)$, handled in Heavy Sack by Aoki cycles and half-pushes.)*

### 1.2 Theorem A (Exact Mechanism of Fermat Character Decidability vs. R21/C1r2 Degree-12 Fourfolds & Generic Weil $A_6, A_8$) `[PROVED & VERIFIED BY SYMPY]` + `[CONDITIONAL]`

*Compare (i) the Fermat fourfold $X^4_{12}$, (ii) our R21/C1r2 degree-12 Fermat-type pure-$(2,2)$ fourfold $Z_4 = ((C^3/(H_{12} \rtimes S_3)) \times C_{12})/\Delta(\mu_{12})$ with affine equation*
$$T^{12} \;=\; \frac{f_5(x_1) f_5(x_2) f_5(x_3)}{u^{11}(u - 1)^9} \pmod{S_3}$$
*(and R14's matched partner $(1,1,2,9,11) \times (1,2,9)$), and (iii) our R22/R23 explicit $\mathbb{Q}$-rational Hodge-generic Weil sixfold $A_6$ and eightfolds $A_8^{\mathrm{split}}, A_8^{\mathrm{ns}}$:*

1. **What Precisely Makes Shioda's Fermat Criterion Decidable (`PROVED` + `CONDITIONAL`):**
   Three structural pillars converge on $X^4_m$:
   - **(P1) Multiplicity-1 Torus Decomposition (Zero Moduli):** The rank-$5$ abelian group $\mu_m^6 / \Delta(\mu_m)$ splits $H^4_{\mathrm{prim}}(X^4_m, \mathbb{C})$ into **1-dimensional** eigenspaces $V(a)$, so $X^4_m$ is a rigid $0$-dimensional CM motive (abelian Mumford–Tate torus) and $V(a) \subset H^{2,2}$ is purely arithmetic ($t(sa) = 3$), independent of continuous periods.
   - **(P2) Additive Separation (Shioda Inductive Structure):** Because $z_0^m + \dots + z_5^m = (z_0^m + z_1^m + z_2^m) + (z_3^m + z_4^m + z_5^m) = 0$ is **additively separated**, the Shioda inductive map $X^2_m \times X^2_m \dashrightarrow X^4_m$ accounts for $49{,}421 / 52{,}991$ ($93.3\%$) of $\mathrm{Hdg}^2_{\mathrm{prim}}(X^4_{12})$, leaving only $22$ sporadic $S_6$-orbits.
   - **(P3) Finite-Index Modulus Control (`CONDITIONAL` on Heavy Sack `2612.00772`):** Supplying explicit generators on the remaining sporadic orbits (or bounding $e = \exp(\mathrm{Hdg}/\mathrm{Alg}) \mid m^\infty$ via Theorem F) reduces `HodgeAlg(X^4_m)` to SNF membership (`Theorem 1`) / finite table lookup modulo $e$ (`Theorem 3`).

2. **Exact Hybrid Behavior of Our R21/C1r2 Degree-12 Fourfold $Z_4$ (`PROVED & VERIFIED BY SYMPY`):**
   - **Character-Theoretic Pure $(2,2)$ Sector Despite 2D Moduli:** On $C: y^{12} = f_5(x)$ ($N = 5$ branch points $\implies$ **2D continuous moduli** $M_{0,5}$), the rank-$1$ automorphism group $\mu_{12}$ has **higher-multiplicity** eigenspaces ($d_1 = 2, d_{11} = 1, d_5 = 2, d_7 = 1$ for R21; $d_1 = 2, d_{11} = 1, d_5 = 1, d_7 = 2$ for R14). Nevertheless, taking the top wedge $\Lambda^3 V_{1,+}$ ($3 = 2+1$) collapses each 3D $\mu_{12}$-block to a **1-dimensional** CM line of Hodge type $(2,1)$ or $(1,2)$. Pairing with $H^1(C_E)$ gives **100% pure-$(2,2)$** cohomology of exact dimension $4$ (`VERIFIED BY SYMPY`: `{(2, 2): 4}` for both R21 and R14), mimicking (P1) on the $H^3 \otimes H^1$ sector!
   - **Exact Failure of (P2) Outside the Rigid Fermat Specialization (`NO-GO` for Generic Shioda Domination):** Because $T^{12} = f_5(x_1)f_5(x_2)f_5(x_3)/g_3(u)$ is **multiplicatively** (not additively) separated, Shioda's inductive structure holds **only** at the rigid Fermat specialization $f_5(x) = x^5 - 1$ (where $C$ is a quotient of the Fermat curve $F_{60}$ and $Z_4$ is dominated by $X^4_{60}$). For **generic** $f_5 \in M_{0,5}$, $H^4(Z_4)$ contains non-abelian $\mathrm{MT}^{\mathrm{der}} = \mathrm{Res}_{F/\mathbb{Q}}\mathrm{SU}(2,1)$ motives (which cannot be dominated by *any* Fermat variety $X^k_m$, since every simple motivic factor of $X^k_m$ has abelian CM Mumford–Tate group). Hence codimension-$2$ HC on generic $Z_4$ remains `OPEN`.

3. **Why Generic Weil Sixfolds $A_6$ and Eightfolds $A_8$ Escape `FermatFourfoldHodgeAlgebraicityDecidable` (`PROVED & VERIFIED BY SYMPY`):**
   - On our R22/R23 explicit $\mathbb{Q}$-rational $A_6, A_8^{\mathrm{split}}, A_8^{\mathrm{ns}}$, $\mathrm{Hdg}^n(A_{2n}, \mathbb{Z}) \cong \mathbb{Z}^3$ (spanned by $\omega^n$ and $W_K(A_{2n}, \mathbb{Z})$) is **unconditionally $\Delta^0_1$** — not by Fermat character combinatorics (P1), but by **two stronger global mechanisms**: (i) André (1996) $\cap$ Yoshinaga (2008) for all $A/\overline{\mathbb{Q}}$, and (ii) our unconditional $S_6/S_8$ MTC certificates pinning $\mathrm{MT}(A_{2n}) = \mathrm{GSU}(n,n)$.
   - By `FermatFourfoldHodgeAlgebraicityDecidable` Theorem 1 (SNF), `HodgeAlg(A_{2n})` on $\mathrm{Hdg}^n(A_{2n}, \mathbb{Z}) \cong \mathbb{Z}^3$ collapses to a single rank dichotomy:
     $$\mathrm{SNF}\big(\mathrm{Alg}^n(A_{2n}) \hookrightarrow \mathrm{Hdg}^n(A_{2n})\big) \;=\; \begin{cases} \mathrm{diag}(1, e_1, e_2) & \text{if } \mathrm{RHC}(A_{2n}) \text{ holds (rank } 3\text{, finite modulus } e = e_2\text{)}, \\ \mathrm{diag}(1, 0, 0) & \text{if } \mathrm{RHC}(A_{2n}) \text{ fails (rank } 1\text{, } \mathrm{Alg}^n = \mathbb{Z}\omega^n\text{)}. \end{cases}$$
   - **Exact Escape Mechanism:** Because $\mathrm{MT}(A_{2n}) = \mathrm{GSU}(n,n)$ is **non-abelian simple**, no Fermat domination $X^k_m \dashrightarrow A_{2n}$ exists; thus `HodgeAlg(A_{2n})` lies strictly outside the Fermat decidable island (`OPEN` for non-split $A_6$ and all generic $A_8$, though the *existence* of a decision procedure for each fixed $A_{2n}$ follows non-uniformly from the fact that $\mathrm{Alg}^n \subseteq \mathbb{Z}^3$ is finitely generated!). $\blacksquare$

---

## 2. Theorem B: `TensorOrientationPeriods` + `BrauerCompositum` $\longleftrightarrow$ C3r2 Subfield-Switching & M2 Obstructed $\mathrm{SO}^*(6)$ Discrete $\mathbb{Z}/2\mathbb{Z}$ Orientation

### 2.1 Theorem B (Unimodular Weight Surjectivity vs. Discrete $\mathbb{Z}/2\mathbb{Z}$ Orientation, Forced $V_4$ Brauer Compositum Holomorphy, and Local Euler-Factor Obstruction) `[PROVED & VERIFIED BY SYMPY]` + `[CONDITIONAL]`

*Let $(A_6, \omega)$ be a 3D $\rho = 1$ $\mathrm{SO}^*(6)$ abelian sixfold with $\mathrm{End}^0(A_6) = D$ (definite quaternion algebra over $\mathbb{Q}$) and skew-Hermitian form $\Phi = \mathrm{diag}(q_1, q_2, q_3)$ ($Q = \mathrm{Nrd}(q_1 q_2 q_3) > 0$, Hodge-star field $K_0 = \mathbb{Q}(\sqrt{-Q})$). By C3r2/C3r3, for every imaginary quadratic subfield $K = \mathbb{Q}(\sqrt{-m}) \hookrightarrow D$, the endomorphism Brauer class of $P^3(A_6)^{\sigma_K=1}$ satisfies*
$$[D_{\mathrm{end}}(K)] \;=\; [D] \cdot [(-m, -Q)] \;\in\; \mathrm{Br}(\mathbb{Q})[2],$$
*and $(D, \Phi)$ is **obstructed** iff $K_0 \not\hookrightarrow D$ (equivalently, $\exists\, p \in \mathrm{Ram}_f(D)$ with $-Q \in (\mathbb{Q}_p^\times)^2$).*

1. **`TensorOrientationPeriods` $\longleftrightarrow$ M2 Discrete $\mathbb{Z}/2\mathbb{Z}$ Orientation vs. Unimodular Charge Surjectivity (`PROVED & VERIFIED BY SYMPY`):**
   - By M2 Theorem 2.2, $\dim \mathrm{GO}^*(6,D) = \dim \mathrm{MT}(A_6) = 16$, so the **connected geometric charge rank is $0$**; $W_D(A_6) = \det(W_6) \otimes \mathrm{Sym}^6(U_2)$ carries purely the **discrete component-group orientation sign** $\varepsilon_{\mathrm{or}} : G = \pi_0(\mathrm{GO}^*(6,D)) \cong \mathbb{Z}/2\mathbb{Z} \to \{\pm 1\}$.
   - Applying `OrientationPeriods.prime_shift_criterion` (Lean-proved) to $G = \mathbb{Z}/2\mathbb{Z}$ (unique prime-order element $g_0$, order $p = 2$, realized by any improper reflection $r \in \mathrm{O}(W_6) \setminus \mathrm{SO}(W_6)$): the $k$-th tensor power $W_D(A_6)^{\otimes k}$ has faithful orientation period $2$ ($\ker c_k = \{1\}$) **iff** $c_k(g_0) = (-1)^k \neq 1$ (odd $k$), while even $k$ collapses to period $1$ ($\mathrm{O}(W_6)$-invariant divisor polynomials).
   - By contrast, `OrientationPeriods.sandwich_weights_surjective` (Lean-proved) is governed by the unimodular matrix $M_{\mathrm{sand}} = \begin{pmatrix} 1 & -1 & 1 \\ 0 & 1 & 0 \\ -1 & 0 & -2 \end{pmatrix}$ with $\det(M_{\mathrm{sand}}) = \mathbf{-1} \in \mathrm{GL}_3(\mathbb{Z})$ (`VERIFIED BY SYMPY`), certifying free surjectivity onto any target weight triple $(a, b, c) \in \mathbb{Z}^3$. This highlights the exact algebraic collapse from ambient $\mathrm{GU}(n,n)$ (continuous rank-$1$ charge lattice $\Lambda_{\mathrm{ch}} \cong \mathbb{Z}$ enabling C2 coprime $(2,3)$-descent) to $\mathrm{SO}^*(6)$ (zero continuous charge rank, leaving only the prime-order-$2$ discrete shift $g_0$).

2. **Forced Biquadratic $V_4$ Brauer Compositum Holomorphy & Exact Local Euler-Factor Obstruction (`PROVED & VERIFIED BY SYMPY`):**
   - **Forced Non-Collapse:** On **every obstructed** $\mathrm{SO}^*(6)$ family, $K_0 = \mathbb{Q}(\sqrt{-Q}) \not\hookrightarrow D$, whereas $K = \mathbb{Q}(\sqrt{-m}) \hookrightarrow D$. Hence **$K \neq K_0$ unconditionally for every $K \hookrightarrow D$**, forcing $K \cap K_0 = \mathbb{Q}$ and making the compositum $L = K \cdot K_0$ a **genuine biquadratic $V_4$-extension** with real quadratic third subfield $M = \mathbb{Q}(\sqrt{mQ})$.
   - **Unconditional Entireness (`BrauerCompositum` Lem 1 & Thm 3):** Because $G = \mathrm{Gal}(L/\mathbb{Q}) \cong V_4$ is an abelian **$M$-group**, Lemma 1 yields the genuine 1-dimensional character
     $$\theta_{K, K_0} \;=\; \mathrm{Ind}_1^{V_4} 1 + 1 - \mathrm{Ind}_{H_K}^{V_4} 1 - \mathrm{Ind}_{H_{K_0}}^{V_4} 1 \;=\; \chi_K \chi_{K_0} \;=\; \chi_{\mathbb{Q}(\sqrt{mQ})},$$
     and Theorem 3 guarantees **unconditionally** that the Brauer compositum quotient
     $$\frac{\zeta_{K \cdot K_0}(s)\, \zeta_{\mathbb{Q}}(s)}{\zeta_K(s)\, \zeta_{K_0}(s)} \;=\; L(s, \chi_{\mathbb{Q}(\sqrt{mQ})})$$
     is **entire**.
   - **Exact Local Euler-Factor / Brauer-Obstruction Identity:** At every obstructing prime $p \in \mathrm{Ram}_f(D)$ (where $-Q \in (\mathbb{Q}_p^\times)^2$, so $\chi_{K_0}(p) = +1$ and $(-m, -Q)_p = +1$), the embedding $K \hookrightarrow D$ forces $\chi_K(p) \in \{0, -1\}$, yielding the **exact simultaneous identities** for **every** $K = \mathbb{Q}(\sqrt{-m}) \hookrightarrow D$:
     $$\chi_{\mathbb{Q}(\sqrt{mQ})}(p) \;=\; \chi_K(p) \cdot \chi_{K_0}(p) \;=\; \chi_K(p) \;\in\; \{0, -1\}, \qquad [D_{\mathrm{end}}(K)]_p \;=\; \mathrm{inv}_p(D) \cdot (-m, -Q)_p \;=\; (-1)(+1) \;=\; -1.$$
     *SymPy Verification (128 subfields across 4 benchmark obstructed families):* Verified with **100% pass rate** across $41$ subfields of $D = (-1,-1)_{\mathbb{Q}}, Q = 15$ ($p = 2$), $29$ subfields of $D = (-2,-5)_{\mathbb{Q}}, Q = 100$ ($p = 5$), $31$ subfields of $D = (-1,-3)_{\mathbb{Q}}, Q = 18$ ($p = 3$), and $27$ subfields of $D = (-2,-13)_{\mathbb{Q}}, Q = 1$ ($p = 13$).

3. **Extension to C3r3's 1D Cubic-Unitary Shimura Curves ($M$-Group Island) vs. R22/R23 $S_6/S_8$ MTC Fields (Non-$M$-Group Boundary) (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL`):**
   - For the **only other** open proper Shimura subfamily of $\mathcal{M}_W^{\mathrm{ns}}(K, d)$ in C3r3 §2.2 — the 1D non-split cubic-unitary Shimura curves ($E_6 = F_3 \cdot K$) — the Galois closure of $F_3 \cdot K / \mathbb{Q}$ has group $C_6$ (if $F_3/\mathbb{Q}$ is cyclic, as in C3r3's $x^3 - 3x - 1$) or $S_3 \times C_2 \cong D_6$ (if $F_3/\mathbb{Q}$ is non-Galois). Both $C_6$ and $D_6$ are supersolvable **$M$-groups**! Exact character computation (`VERIFIED BY SYMPY`) gives $\theta_{F_3, K} = (\mathrm{std}_2, -)$ (monomial of dim $2$), so $\zeta_{F_3 \cdot K}(s)\zeta_{\mathbb{Q}}(s)/(\zeta_{F_3}(s)\zeta_K(s))$ is **UNCONDITIONALLY ENTIRE** by `BrauerCompositum` Theorem 3!
   - By contrast, on our R22/R23 explicit $A_6, A_8^{\mathrm{split}}, A_8^{\mathrm{ns}}$, the Frobenius fields $E_p = K(\alpha_1)$ have Galois closures with group **$S_6$ (order $720$) and $S_8$ (order $40{,}320$)** — non-solvable, **not** $M$-groups. Hence composita $\zeta_{E_p E_{p'}}\zeta_K/(\zeta_{E_p}\zeta_{E_{p'}})$ lie outside Theorem 3 and require `ArtinHolomorphy` (`CONDITIONAL` on announced Alpöge statements), while `ExtendedRiemannHypothesis` alone (`Theorem 4` / `Cor 5`, `CONDITIONAL`) already yields holomorphy and nonvanishing off $\mathrm{Re}\,s = 1/2$ plus effective Lagarias–Odlyzko / Bach–Sorenson Chebotarev bounds (`Table 7`) for the least split prime $p$ certifying $S_6/S_8$ MTC. $\blacksquare$

---

## 3. Theorem C: `ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover` $\longleftrightarrow$ M4's Zero-2D-Special Theorem, Dense 1D Curves on Obstructed $\mathrm{SO}^*(6)$, and R22/R23 $S_6/S_8$ MTC

### 3.1 Exact Unconditional Rigidity Classification on Obstructed 3D $\mathrm{SO}^*(6)$ (`PROVED & VERIFIED BY SYMPY`)

Recall from `ShimuraRigidPoints` §1 that for a Shimura variety $S \subset \mathcal{A}_g$ with monodromy group $G \le \mathrm{GL}(V)$, a subalgebra $E \subseteq \mathrm{End}(V)$ is **rigid** iff $Z_{\mathrm{End}(V)}(E) \cap Z_{\mathrm{End}(V)}(g E g^{-1}) \subseteq Z_{\mathrm{End}(V)}(G)$ for generic $g \in G$.

On our 3D obstructed $\mathrm{SO}^*(6)$ Shimura variety $S_{\mathrm{obs}}(D, \Phi) = \Gamma_H \backslash \mathbb{B}^3$:
- $V = H_1(A_6, \mathbb{C}) = W_6 \otimes U_2$ ($\dim V = 12$), $G = \mathrm{SO}(6, \mathbb{C}) \otimes I_2$, and $Z_{\mathrm{End}(V)}(G) = I_6 \otimes M_2(\mathbb{C}) = D_{\mathbb{C}}$.
- For any $D$-linear splitting $W_6 = \bigoplus_{i=1}^r W_{d_i}$ with projection algebra $E = \bigoplus_{i=1}^r P_i \otimes M_2(\mathbb{C})$, we have $Z_{\mathrm{End}(V)}(E) = Z_{\mathrm{End}(W_6)}(\{P_i\}) \otimes I_2$, so $E$ is **rigid iff** $\dim_{\mathbb{C}}\!\big(Z_{\mathrm{End}(W_6)}(\{P_i\}) \cap Z_{\mathrm{End}(W_6)}(\{g P_i g^{-1}\})\big) = 1$ (just $\mathbb{C} I_6$).

Exact rational `DomainMatrix(QQ)` computation with an explicit generic Cayley element $g = (I - S)(I + S)^{-1} \in \mathrm{SO}(6, \mathbb{Q})$ yields the **complete rigidity table** on $S_{\mathrm{obs}}(D, \Phi)$:

| Fiber Splitting of $W_6$ | Geometric Locus in $S_{\mathrm{obs}}(D, \Phi)$ | $\dim$ / $\mathrm{codim}$ | $\dim\!\big(Z_W(E) \cap Z_W(g E g^{-1})\big)$ | Rigid? |
| :--- | :--- | :---: | :---: | :---: |
| **$(6)$** (generic) | Generic fiber ($\mathrm{End}^0 = D$) | $3$ / $0$ | **$36$** ($M_6(\mathbb{C})$) | **NO** |
| **$(4, 2)$** ($A_4 \times A_2$) | **Dense 1D reducible Shimura curves** (M4 Thm 3.2) | **$1$ / $2$** | **$6$** ($M_2(\mathbb{C}) \oplus \mathbb{C}^2$, since $\dim(W_4 \cap g W_4) = 2$) | **NO (Codim-2 Exception!)** |
| **$(3, 3)$** | Unobstructed/split $(3,3)$-locus | $\le 1$ / $\ge 2$ | **$3$** (3 Halmos principal angles) | **NO** |
| **$(2, 2, 2)$** | $0$D $A_2^3$ or $1$D $F_3$-split locus | $0\text{--}1$ / $2\text{--}3$ | **$1$** ($\mathbb{C} I_6 \implies \subseteq Z(G)$) | **YES (RIGID)** |
| **$(1^6)$** (Cartan) | **All $0$D CM points** | **$0$ / $3$** | **$1$** ($\mathbb{C} I_6 \implies \subseteq Z(G)$, upward-closed) | **YES (RIGID)** |

### 3.2 Theorem C (Rigidity vs. Zilber–Pink on $S_{\mathrm{obs}}(D, \Phi)$, Dual Malle Brauer-Splitting Law, and Escape from Supersingular Blindness) `[PROVED & VERIFIED BY SYMPY]` + `[CONDITIONAL]`

1. **Sharp Break Between `(H-RigidZP)` Rigidity and Full Zilber–Pink on $S_{\mathrm{obs}}(D, \Phi)$ (`PROVED & VERIFIED BY SYMPY` + `CONDITIONAL`):**
   - On $Y(1)^2$ ($\dim 2$), `ShimuraRigidPoints` Theorem 1 proved that rigidity coincides **precisely** with codimension $\ge 2$.
   - On $S_{\mathrm{obs}}(D, \Phi)$ ($\dim 3$), M4 Theorem 3.2 proved there are **ZERO 2-dimensional special subvarieties**, so the dense 1D reducible Shimura curves $S_1$ ($A_6 \sim A_4 \times A_2$, on which $W_D$ is algebraic conditional on Markman 2025) ALREADY have **codimension $2$** — and are therefore **atypical** for every Hodge-generic curve $C \subset S_{\mathrm{obs}}$ ($\dim C + \dim S_1 = 2 < 3$, hence finite intersection under full Zilber–Pink).
   - **However**, because $\dim(W_4 \cap g W_4) = 4 + 4 - 6 = \mathbf{2} > 0$ for generic $g \in \mathrm{SO}(6, \mathbb{C})$, the common centralizer $Z(E_{4,2}) \cap Z(g E_{4,2} g^{-1}) \cong (M_2(\mathbb{C}) \oplus \mathbb{C}^2) \otimes I_2$ has dimension **$6 > 1$**: **$E_{4,2}$ is NOT RIGID!** Thus `(H-RigidZP)` (`hexagon:2612.00900`) **cannot** directly prove finiteness of $C \cap \bigcup S_1$ on Hodge-generic curves $C \subset S_{\mathrm{obs}}$ (`NO-GO` for applying `(H-RigidZP)` to the dense $A_4 \times A_2$ curves).
   - Conversely, every $0$D CM class $(1^6)$ and every $(2,2,2)$ class **IS RIGID** (unconditionally, with upward closure by `ShimuraRigidPoints` Theorem 1). Since $\dim S_{\mathrm{obs}} = 3 \ge 2$, conditional on `(H-RigidZP)` (`hexagon:2612.00900`), `ShimuraRigidPoints` Theorem 2 applies verbatim: for every Hodge-generic curve $C \subset S_{\mathrm{obs}}(D, \Phi)$ over a number field $K$, $C_{\mathcal{R}}$ is **finite**, and computing $C_{\mathcal{E}}(K)$ is **Turing-equivalent** (via Masser–Wüstholz) to a Weil-height upper bound $H$ or cardinality $|C_{\mathcal{E}}(K)|$.

2. **Dual Average-Case Malle Splitting Law for Obstructed Weil Conics $C_K$ (`PROVED` + `CONDITIONAL`):**
   - For any obstructed $\mathrm{SO}^*(6)$ family $(D, \Phi)$ and any $K = \mathbb{Q}(\sqrt{-m}) \hookrightarrow D$, the Weil conic $C_K : u^2 + m v^2 - n Q z^2 = 0$ is the Severi–Brauer conic of $[D_{\mathrm{end}}(K)] = [D] \cdot [(-m, -Q)] \in \mathrm{Br}(\mathbb{Q})[2]$, which is locally anisotropic at every obstructing prime $p \in \mathrm{Ram}_f(D)$ (Theorem B).
   - By `ShimuraRigidPoints` Theorem 3(2) (**unconditional**), splitting $C_K(L) \neq \emptyset$ over a number field $L/\mathbb{Q}$ is equivalent to the **finite local completion condition** $\Sigma_{D_{\mathrm{end}}(K)}$ requiring $2 \mid [L_w : \mathbb{Q}_v]$ for all $v \in \mathrm{Ram}(D_{\mathrm{end}}(K))$ and $w \mid v$.
   - Hence, conditional on `(H-StrongMalle)` (`hexagon:2612.00875`), `ShimuraRigidPoints` Theorem 4(2) implies that across any concentrated abelian-kernel Malle family $G$ (e.g. $C_2 \wr H$), the count of $G$-extensions $L/\mathbb{Q}$ over which the obstructed Weil conic $C_K$ splits (and the $40 \times 40 \times 3$ Weil–HR tensor $T_{W_K, \mathrm{HR}}$ drops slice rank $40 \to 20$ over $L$!) obeys Strong Malle asymptotics $X^{a(G)} P_{G, \Sigma}(\log X) + O(X^{a(G) - \delta})$ with explicit power saving $\delta > 0$.

3. **Two Sharp Boundaries on R22/R23 Explicit $A_6, A_8^{\mathrm{split}}, A_8^{\mathrm{ns}}$ (`PROVED & VERIFIED BY SYMPY`):**
   - **Non-Solvable $S_6/S_8$ MTC Boundary:** Our R22/R23 unconditional MTC certificates exhibit Frobenius Galois groups $S_6$ and $S_8$ (non-solvable, primitive), which lie strictly outside both `BrauerCompositum` Theorem 3's $M$-group island and `ShimuraRigidPoints` Theorem 4's concentrated abelian-kernel Malle families.
   - **Escape from Supersingular Brauer–Manin Blindness (`Theorem 5` / Hiranouchi `arXiv:2612.13266`):** `ShimuraRigidPoints` Theorem 5 proves that for $E \times E$ at **good supersingular** reduction, $\mathrm{Br}(E \times E)[p]$ annihilates a nonzero class in $T(E \times E)/p \hookrightarrow CH_0(E \times E)/p$. By contrast, R23 Proposition 2.1 proved that our explicit $A_6, A_8^{\mathrm{split}}, A_8^{\mathrm{ns}}$ have **$\mu$-ordinary** reduction (full $p$-rank $6/6$ and $8/8$, **never** supersingular) at every good inert prime $p \equiv 5 \pmod 6$, cleanly escaping Hiranouchi's supersingular Brauer–Manin blindness mechanism! $\blacksquare$

---

## 4. Summary Table of Claims & Epistemic Tags

| Result | Exact Content | Epistemic Tag |
| :--- | :--- | :--- |
| **X^4_m Character Table** | Exact Pham/Shioda–Aoki counts for $m = 3, 4, 6, 8, 12$ ($X^4_{12}$: $147{,}631$ prim, $52{,}991$ Hodge = $49{,}421$ Shioda-decomp + $3{,}570$ indecomp in $22$ $S_6$-types) | `PROVED` / `VERIFIED BY SYMPY` |
| **Theorem A (Fermat vs. R21/C1r2 & $A_6, A_8$)** | Pinpoints (P1) 1D eigenspaces + (P2) additive separation + (P3) modulus $e \mid m^\infty$ (`CONDITIONAL` on Heavy Sack `2612.00772`); R21/R14 $Z_4$ has 100% pure-$(2,2)$ dim $4$ yet escapes Fermat domination generically ($\mathrm{MT}^{\mathrm{der}} = \mathrm{Res}\,\mathrm{SU}(2,1)$); R22/R23 $A_6, A_8$ have unconditional $\Delta^0_1$ $\mathrm{Hdg}^n \cong \mathbb{Z}^3$ via $S_6/S_8$ MTC, reducing `HodgeAlg` via SNF to rank $3$ vs. $1$ | `PROVED` / `VERIFIED BY SYMPY` / `CONDITIONAL` (`2612.00772`) / `OPEN` |
| **Theorem B1 (`TensorOrientationPeriods` $\leftrightarrow$ M2)** | `prime_shift_criterion` on $\pi_0(\mathrm{GO}^*(6,D)) = \mathbb{Z}/2\mathbb{Z}$ separates odd/even powers of $W_D(A_6)$; `sandwich_weights_surjective` ($\det = -1 \in \mathrm{GL}_3(\mathbb{Z})$) contrasts continuous weight surjectivity on $\mathrm{GU}(n,n)$ with zero connected charge rank on $\mathrm{SO}^*(6)$ | `PROVED` / `VERIFIED BY SYMPY` |
| **Theorem B2 (`BrauerCompositum` $\leftrightarrow$ C3r2/C3r3)** | On every obstructed $\mathrm{SO}^*(6)$ family, $K_0 \not\hookrightarrow D$ forces $L = K \cdot K_0$ to be biquadratic $V_4$ ($M$-group $\implies \zeta_{K\cdot K_0}\zeta_{\mathbb{Q}}/(\zeta_K\zeta_{K_0}) = L(s, \chi_{\mathbb{Q}(\sqrt{mQ})})$ unconditionally entire), with $\chi_{\mathbb{Q}(\sqrt{mQ})}(p) = \chi_K(p) \in \{0,-1\}$ and $[D_{\mathrm{end}}(K)]_p = -1$ (verified on $128$ subfields across $4$ obstructed families); C3r3 cubic-unitary $D_6 = S_3 \times C_2$ compositum is unconditionally entire; R22/R23 $S_6/S_8$ lies outside $M$-groups (requires `CONDITIONAL` Artin/ERH) | `PROVED` / `VERIFIED BY SYMPY` / `CONDITIONAL` (announced ERH/Artin) |
| **Theorem C1 (`SO*(6)` Rigidity Classification)** | Complete exact centralizer table on $S_{\mathrm{obs}}(D, \Phi)$: $(6) \mapsto 36$, **$A_4 \times A_2$ $(4,2)$ [codim 2] $\mapsto 6$ (NOT RIGID!)**, $(3,3) \mapsto 3$, $(2,2,2) \mapsto 1$ (RIGID), CM $(1^6) \mapsto 1$ (RIGID); separates `(H-RigidZP)` from full ZP on dense 1D $A_4 \times A_2$ curves | `PROVED` / `VERIFIED BY SYMPY` / `NO-GO` (for `(H-RigidZP)` on $A_4 \times A_2$) / `CONDITIONAL` (`2612.00900`) |
| **Theorem C2–C3 (Dual Malle Splitting & $\mu$-Ordinary Escape)** | Splitting $[D_{\mathrm{end}}(K)]$ over $L/\mathbb{Q}$ is a finite local condition $\Sigma_D$ (unconditional) yielding power-saving Malle density (`CONDITIONAL` on `2612.00875`); R22/R23 $A_6, A_8$ are $\mu$-ordinary at all good inert primes, escaping Hiranouchi (`2612.13266`) supersingular Brauer–Manin blindness | `PROVED` / `CONDITIONAL` (`2612.00875`, `2612.13266`) |
