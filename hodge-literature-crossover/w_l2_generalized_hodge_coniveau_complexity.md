# Generalized Hodge Conjecture ($\mathrm{GHC}$), Geometric vs. Hodge Coniveau Filtrations, and Arithmetic-Hierarchy Complexity: Literature Audit & Crossover Report

> **Slot:** L2 (Generalized Hodge Conjecture, Geometric vs. Hodge Coniveau Filtration & GHC Complexity Scout)  
> **Scope:** 2018–2026 state of the art + foundational papers on $\mathrm{GHC}$, integral/strong coniveau obstructions, exact arithmetic-hierarchy & reverse-math placement of $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ vs. $\mathrm{RHC}_{\overline{\mathbb{Q}}}$, and direct crossovers to Weil sixfolds (`r5_a1`), motivated cycles (`w_l1`), unramified cohomology (`w_l2`), Reverse Math (`r13_a2`), Proof-Theoretic Bounds (`r16_a4`), and Weihrauch Hodge (`r17_a4`).

---

## 1. Verified Literature Table (Foundational + 2018–2026 State of the Art)

Every arXiv identifier and HexagonMath entry below was verified directly via live web search. Each entry carries an explicit epistemic tag:
- `VERIFIED ARXIV / PEER-REVIEWED`: Verified arXiv record and/or peer-reviewed journal publication.
- `HUMAN PREPRINT`: Verified recent human-authored arXiv preprint (not yet confirmed as published in a journal).
- `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)`: HexagonMath / unverified preprint; treated strictly as heuristic leads, never as established theorems.

| Authors & Year | Identifier / Venue | Title & Core Result Relevant to GHC / Coniveau | Epistemic Tag |
| :--- | :--- | :--- | :--- |
| **A. Grothendieck** (1969) | *Topology* 8 (1969), 299–303 | *Hodge's general conjecture is false for trivial reasons*: Corrected Hodge's original formulation; defined **Hodge coniveau** $\widetilde{N}^c H^k(X,\mathbb{Q})$ as the maximal rational sub-Hodge structure in $F^c H^k(X,\mathbb{C})$ and formulated $\mathrm{GHC}$: $N^c H^k(X,\mathbb{Q}) = \widetilde{N}^c H^k(X,\mathbb{Q})$. | `VERIFIED ARXIV / PEER-REVIEWED` |
| **Y. André** (1996) | *Publ. Math. IHÉS* 83 (1996), 5–49 | *Pour une théorie inconditionnelle des motifs*: Defined motivated cycles; proved **motivated = Hodge** for abelian varieties (combining Deligne 1982 with Lefschetz involutions). | `VERIFIED ARXIV / PEER-REVIEWED` |
| **D. Arapura** (2001); **D. Arapura, S.-J. Kang** (2005) | `arXiv:math/0102070`; `arXiv:math/0501347`; `arXiv:math/0506210` | *Hodge cycles on some moduli spaces*; *Functoriality of the coniveau filtration*; *Coniveau and the Grothendieck group of varieties*: Proved unconditional functoriality of $N^\bullet$ under pushforwards, pullbacks, and products, and linked $\mathrm{GHC}$ to $K_0(\mathrm{Var})$. | `VERIFIED ARXIV / PEER-REVIEWED` |
| **C. Voisin** (2011, 2014) | `arXiv:1107.2600`; `arXiv:1403.3904` | *The generalized Hodge and Bloch conjectures are equivalent for general complete intersections (I & II)*: Established the equivalence between $\mathrm{GHC}$ (geometric coniveau $\ge c$) and Bloch's conjecture ($\mathrm{CH}_i(Y)_{\mathbb{Q}} = \mathbb{Q}$ for $i \le c-1$) for general complete intersections (first conditional on Lefschetz standard conjecture, then unconditional variants). | `VERIFIED ARXIV / PEER-REVIEWED` |
| **O. Benoist, J. C. Ottem** (2018/2020) | `arXiv:1802.01845` (*Comment. Math. Helv.* 2020) | *Failure of the integral Hodge conjecture for threefolds of Kodaira dimension zero*: First counterexamples to IHC for 1-cycles on smooth projective threefolds of $\kappa = 0$ (Enriques surface $\times$ very general curve), producing non-algebraic torsion degree-4 classes. | `VERIFIED ARXIV / PEER-REVIEWED` |
| **C. Vial** (2018) | `arXiv:1803.00857` (*Ann. Sc. Norm. Super. Pisa*) | *Generic cycles, Lefschetz representations, and the generalized Hodge and Bloch conjectures for abelian varieties*: Proves a **strong form of $\mathrm{GHC}$** for sub-Hodge structures arising as sub-representations of the Lefschetz group of an abelian variety; applies to Bloch's conjecture and symmetric cycles on Kummer powers. | `VERIFIED ARXIV / PEER-REVIEWED` |
| **E. Markman** (2018) | `arXiv:1805.11574` | *The monodromy of generalized Kummer varieties and algebraic cycles on their intermediate Jacobians*: Connects intermediate Jacobians of generalized Kummer varieties (forming families of Weil fourfolds) to algebraic cycles and $\mathrm{GHC}$-type surjectivity of Abel–Jacobi maps. | `VERIFIED ARXIV / PEER-REVIEWED` |
| **O. Benoist, J. C. Ottem** (2020/2021) | `arXiv:2003.02199` (*Duke Math. J.* 170, 2021) | *Two coniveau filtrations*: Proves that **geometric coniveau** $N^c$ (vanishing on $X \setminus Z$, $\mathrm{codim}\,Z \ge c$) and **strong coniveau** $\widetilde{N}^c_{\mathrm{strong}}$ (proper pushforward from smooth $(n-c)$-fold) **differ in general** for integral classes on smooth projective varieties and rational classes on smooth open varieties, while coinciding rationally on smooth projective varieties via Deligne's MHS. | `VERIFIED ARXIV / PEER-REVIEWED` |
| **S. Schreieder** (2020/2023) | `arXiv:2010.05814` (*Compositio Math.*) | *Refined unramified cohomology of schemes*: Introduces refined unramified cohomology $H^i_{j,\mathrm{nr}}$; proves torsion Jannsen conjecture (homologically trivial torsion cycles with trivial Abel–Jacobi have coniveau 1). | `VERIFIED ARXIV / PEER-REVIEWED` |
| **R. Laterveer** (2021) | `arXiv:2105.06856` | *On the motive of codimension 2 linear sections of $\mathrm{Gr}(3,6)$*: Proves Kimura finite-dimensionality and verifies **$\mathrm{GHC}$ for all powers** of codimension-2 linear sections of $\mathrm{Gr}(3,6)$ (Fano sevenfolds). | `VERIFIED ARXIV / PEER-REVIEWED` |
| **K. Kok, L. Zhou** (2023, 2024) | `arXiv:2303.05215` (*Adv. Math.*); `arXiv:2403.10198` | *Higher Chow groups with finite coefficients and refined unramified cohomology*; *On the functoriality of refined unramified cohomology*: Exact sequence linking Bloch's higher cycle class map to Schreieder's refined unramified cohomology; functorial pullbacks, projective bundle/blow-up formulas, and Rost nilpotence in char. 0. | `VERIFIED ARXIV / PEER-REVIEWED` (`2303.05215`) / `HUMAN PREPRINT` (`2403.10198`) |
| **S. Floccari** (2023); **S. Floccari, M. Varesco** (2023/2025) | `arXiv:2308.02267`; `arXiv:2308.04865` (*Math. Ann.* 2025) | *The Hodge and Tate conjectures for hyper-Kähler sixfolds of generalized Kummer type*; *Algebraic cycles on hyper-Kähler varieties of generalized Kummer type*: Proves Hodge & Tate conjectures for $\mathrm{Kum}^2$ (fourfolds) and $\mathrm{Kum}^3$ (sixfolds). | `VERIFIED ARXIV / PEER-REVIEWED` |
| **J. Lange, S. Schreieder** (2024) | `arXiv:2409.12834` | *On the rationality problem for low degree hypersurfaces*: Proves very general hypersurfaces of degree $d \ge 4$ in improved dimension ranges have no decomposition of the diagonal (coniveau/unramified cohomology obstruction). | `HUMAN PREPRINT` |
| **E. Markman** (2025) | `arXiv:2502.03415` | *Cycles on abelian $2n$-folds of Weil type from secant sheaves on abelian $n$-folds*: Constructs algebraic cycles on abelian $2n$-folds of Weil type (including abelian sixfolds) via secant sheaves, targeting Weil classes and descent to fourfolds. | `HUMAN PREPRINT` |
| **S. Floccari, L. Fu** (2025, 2026); **X. Wen, Y. Wen** (2026) | `arXiv:2504.13607`; `arXiv:2610.31740`; `arXiv:2612.01140` | *The Hodge conjecture for Weil fourfolds with discriminant 1 via singular OG6-varieties*; *Hodge conjecture for hyper-Kähler varieties of $\mathrm{Kum}^n$-type (dim $4 \mid 2n$ and $n$ odd)*: Resolves HC for discriminant-1 Weil fourfolds (all powers) and $\mathrm{Kum}^n$-type hyper-Kähler varieties in prime/odd cases. | `HUMAN PREPRINT` |
| **M. Kameko** (2025) | `arXiv:2504.19388` | *Coniveau filtrations with $\mathbb{Z}/2$ coefficients*: Separates geometric coniveau and strong coniveau with $\mathbb{Z}/2$ coefficients on smooth projective complex varieties. | `HUMAN PREPRINT` |
| **P. Engel, O. de Gaay Fortman, S. Schreieder** (2025/2026) | `arXiv:2507.15704` | *Matroids and the integral Hodge conjecture for abelian varieties*: **Disproves IHC** for very general principally polarized abelian varieties of dimension $\ge 4$ (every curve class is an even multiple of the minimal class) and proves very general cubic threefolds are not stably rational. | `HUMAN PREPRINT` |
| **P. Montero, I. Rosas-Soto** (2025/2026) | `arXiv:2509.12186` | *Algebraic cycles of some Fano varieties with Hodge structure of level one*: Analyzes Chow groups, étale motivic cohomology, and IHC/GHC for smooth Fano varieties/complete intersections with level-one Hodge structures (e.g., quartic double fivefolds). | `HUMAN PREPRINT` |
| **T. Agugliaro** (2025) | `arXiv:2510.21562` | *Standard conjecture of Hodge type for powers of abelian varieties*: Proves the Standard Conjecture of Hodge type for all powers of abelian threefolds via Tannakian categories and Frobenius eigenvalues. | `HUMAN PREPRINT` |
| **B. van Geemen, A. Rapagnetta** (2026) | `arXiv:2607.18341` | *Hyperkähler sixfolds, abelian fourfolds of Weil type and a Hodge class*: Proves algebraicity of Hodge classes on Weil fourfolds via maps to $K3^{[3]}$-type hyper-Kähler sixfolds. | `HUMAN PREPRINT` |
| **HexagonMath Preprints** (2025–2026) | `hexagonmath.org` (*CM Abelian Varieties*; *Weil sixfolds $K=\mathbb{Q}(\sqrt{-3}), d=-2$*; *15th cohomology of $\overline{\mathcal{M}}_{g,n}$*) | Claims on CM abelian varieties, Weil sixfolds for $K=\mathbb{Q}(\sqrt{-3})$ ($d=-2$) via Prym–Tyurin / $G_{32}$, and $\mathrm{GHC}$ for $H^{15}(\overline{\mathcal{M}}_{g,n})$. | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` |

**Key State-of-the-Art Takeaway (2022–2026):**
- For **rational $\mathrm{GHC}$**, no general breakthrough has settled abelian varieties beyond Lefschetz-group representations (Vial `1803.00857`) and special CM/Weil families; the hottest progress (2025–2026) is on **ordinary HC for Weil fourfolds & $\mathrm{Kum}^n$ hyper-Kähler varieties** (Markman `2502.03415`, Floccari–Fu `2504.13607`, `2610.31740`, van Geemen–Rapagnetta `2607.18341`, Wen–Wen `2612.01140`) and **level-one Fano varieties** (Montero–Rosas-Soto `2509.12186`).
- For **integral/torsion coniveau**, the gap between $N^c$ and $\widetilde{N}^c_{\mathrm{strong}}$ (Benoist–Ottem `2003.02199`, Kameko `2504.19388`) and the disproof of IHC for ppav of dim $\ge 4$ (Engel–de Gaay Fortman–Schreieder `2507.15704`) show that **only rational $\mathrm{GHC}$** on smooth projective varieties enjoys the coincidence $N^c = \widetilde{N}^c_{\mathrm{strong}}$ needed for clean effective spreading-out.

---

## 2. Exact Quantifier & Reverse-Math Audit: $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ vs. $\mathrm{RHC}_{\overline{\mathbb{Q}}}$

Let $X / \overline{\mathbb{Q}}$ be a smooth projective variety of dimension $n$ (effectively coded by homogeneous equations over $\overline{\mathbb{Q}}$ with a fixed computable embedding $\overline{\mathbb{Q}} \hookrightarrow \mathbb{C}$), $0 \le k \le 2n$, $0 \le c \le \lfloor k/2 \rfloor$, and $\alpha \in H^k(X(\mathbb{C}), \mathbb{Q})$.

### 2.1. Geometric Coniveau $N^c H^k(X, \mathbb{Q})$ is $\Sigma^0_1$

On a smooth projective variety with **rational** coefficients, Deligne's mixed Hodge theory (highlighted in Benoist–Ottem `arXiv:2003.02199`) guarantees that geometric coniveau equals strong coniveau:
$$\alpha \in N^c H^k(X, \mathbb{Q}) \iff \exists (Y/\mathbb{C},\, f: Y \to X_{\mathbb{C}},\, \beta \in H^{k-2c}(Y, \mathbb{Q}))\;\big[Y \text{ smooth proj., } \dim Y \le n-c,\; f_*(\beta) = \alpha\big].$$

**Descent to $\overline{\mathbb{Q}}$ (Spreading-Out Lemma):** Spreading $(Y, f)$ out over a smooth connected $\overline{\mathbb{Q}}$-variety $S$ yields a smooth projective family $\pi: \mathcal{Y} \to S$ and a morphism of local systems $f_*: R^{k-2c}\pi_*\mathbb{Q} \to H^k(X,\mathbb{Q})_S$ whose image is locally constant. Specializing to any $s \in S(\overline{\mathbb{Q}})$ gives a smooth projective $\overline{\mathbb{Q}}$-variety $Y_s$ ($\dim Y_s \le n-c$) and $\overline{\mathbb{Q}}$-morphism $f_s: Y_s \to X$ with $\alpha \in \mathrm{im}((f_s)_*)$.

Since the Gysin pushforward matrix $(f_s)_*: H^{k-2c}(Y_s, \mathbb{Q}) \to H^k(X, \mathbb{Q})$ is a **computable rational matrix** (via effective triangulation / Lefschetz duality), testing $(f_s)_*(\beta) = \alpha$ is $\Delta^0_1$. Quantifying over the countable discrete set of triples $(Y_s/\overline{\mathbb{Q}}, f_s, \beta)$ yields:
$$\big\{(X, k, c, \alpha) : \alpha \in N^c H^k(X, \mathbb{Q})\big\} \in \mathbf{\Sigma^0_1}.$$

### 2.2. Hodge Coniveau $\widetilde{N}^c H^k(X, \mathbb{Q})$ is $\Sigma^0_2$ (Strict Jump over $\Pi^0_1$ for $\mathrm{RHC}$)

By Grothendieck (1969), $\alpha \in \widetilde{N}^c H^k(X, \mathbb{Q})$ iff there exists a **rational subspace** $W \subseteq H^k(X, \mathbb{Q})$ such that:
1. $\alpha \in W$ ($\Delta^0_1$ linear algebra over $\mathbb{Q}$);
2. $W_{\mathbb{C}} \subseteq F^c H^k(X, \mathbb{C})$, i.e., $\forall p < c,\; \Pi_{p, k-p}(W_{\mathbb{C}}) = 0$ (**$\Pi^0_1$**, as each Hodge projection $\Pi_{p,q}$ has computable complex entries);
3. $W$ is a **sub-Hodge structure**, i.e., $\forall p+q=k,\; \Pi_{p,q}(W_{\mathbb{C}}) \subseteq W_{\mathbb{C}}$, equivalently $\langle v_\ell, \Pi_{p,q}(w_j) \rangle = 0$ for rational bases $\{w_j\}$ of $W$ and $\{v_\ell\}$ of $W^\perp$ (**$\Pi^0_1$**).

Combining (1)–(3) over the countable discrete rational Grassmannian $\bigcup_{r=1}^{b_k(X)} \mathrm{Gr}(r, H^k(X, \mathbb{Q}))$:
$$\alpha \in \widetilde{N}^c H^k(X, \mathbb{Q}) \iff \exists W \in \mathrm{Gr}_{\mathbb{Q}}(H^k(X, \mathbb{Q}))\;\forall m \in \mathbb{N}\; P(X, k, c, \alpha, W, m) \;\in\; \mathbf{\Sigma^0_2}.$$

**Why $\mathrm{RHC}$ ($k=2p, c=p$) is $\Pi^0_1$ while $\mathrm{GHC}$ ($k > 2c$) jumps to $\Sigma^0_2$:**
- For $k=2p, c=p$, $\alpha \in H^{2p}(X,\mathbb{Q}) \cap F^p$ automatically implies $W = \mathbb{Q}\alpha$ is a 1-dimensional sub-Hodge structure (no $\exists W$ quantifier needed $\implies \Pi^0_1$).
- For $k > 2c$, a single $\alpha \in H^k(X,\mathbb{Q}) \cap F^c$ need **not** generate a sub-Hodge structure (Grothendieck 1969); certifying $\alpha \in \widetilde{N}^c$ requires asserting the existence of **$\mathbb{Q}$-linear relations among transcendental period coordinates** $\Pi_{p,q}(\alpha)$ so that the $\mathbb{Q}$-envelope $W$ remains inside $F^c$. Without Grothendieck's Period Conjecture, existence of rational relations among computable complex periods is $\Sigma^0_2$.

### 2.3. Exact Quantifier Algebra: $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ Remains $\mathbf{\Pi^0_2}$!

Despite the $\Pi^0_1 \to \Sigma^0_2$ jump in the membership predicate for Hodge coniveau, the **global conjecture** $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ **does NOT jump to $\Pi^0_3$**:

$$\begin{aligned}
\mathrm{GHC}_{\overline{\mathbb{Q}}} &\equiv \forall(X, k, c, \alpha)\;\Big[\big(\exists W\,\forall m\, P(X,k,c,\alpha,W,m)\big) \implies \big(\exists(Y,f,\beta)\, Q(X,k,c,\alpha,Y,f,\beta)\big)\Big] \\
&\equiv \forall(X, k, c, \alpha)\;\Big[\big(\forall W\,\exists m\, \neg P(X,k,c,\alpha,W,m)\big) \;\vee\; \big(\exists(Y,f,\beta)\, Q(X,k,c,\alpha,Y,f,\beta)\big)\Big] \\
&\equiv \underbrace{\forall(X, k, c, \alpha, W)}_{\forall}\;\underbrace{\exists(m, Y, f, \beta)}_{\exists}\;\underbrace{\Big(\neg P(X,k,c,\alpha,W,m) \;\vee\; Q(X,k,c,\alpha,Y,f,\beta)\Big)}_{\Delta^0_1} \;\in\; \mathbf{\Pi^0_2}.
\end{aligned}$$

### 2.4. Structural Comparison Table: $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ vs. $\mathrm{GHC}_{\overline{\mathbb{Q}}}$

| Property | Ordinary Hodge Conjecture ($\mathrm{RHC}_{\overline{\mathbb{Q}}}$) | Generalized Hodge Conjecture ($\mathrm{GHC}_{\overline{\mathbb{Q}}}$) |
| :--- | :--- | :--- |
| **Geometric side** ($N^c H^k$) | $\Sigma^0_1$ (algebraic cycles $Z$) | $\Sigma^0_1$ (smooth $(n-c)$-fold $f: Y \to X$) |
| **Hodge-theoretic side** ($\widetilde{N}^c H^k$) | **$\Pi^0_1$** ($d(\alpha, F^p) = 0$) | **$\Sigma^0_2$** ($\exists W \in \mathrm{Gr}_{\mathbb{Q}}$ s.t. $\forall m\, P(\dots, W, m)$) |
| **Global Conjecture Complexity** | **$\Pi^0_2$** | **$\Pi^0_2$** (via $\neg\Sigma^0_2 \vee \Sigma^0_1 = \Pi^0_2$) |
| **Shoenfield Absoluteness** | Absolute across transitive models of $\mathrm{ZF}$ | Absolute across transitive models of $\mathrm{ZF}$ |
| **Conditional Collapse of Membership** | Assuming $\mathrm{RHC}$: $\Pi^0_1 = \Sigma^0_1 \implies \mathbf{\Delta^0_1}$ (**decidable**) | Assuming $\mathrm{GHC}$: $\Sigma^0_2 = \Sigma^0_1 \implies \mathbf{\Sigma^0_1}$ (**NOT $\Delta^0_1$!**) |
| **Weihrauch / Skolem Realizer** | Given $(X,p,\alpha)$: computable dichotomy (find $m$ with $d(\alpha,F^p)\ge 2^{-m}$ OR find cycle $Z$) | Requires **$(X,k,c,\alpha,W)$** as input for computable dichotomy; without $W$, deciding $\alpha \in \widetilde{N}^c$ is $\Sigma^0_2$! |
| **Reverse Math Base Theory** | Expressible in $\mathrm{RCA}_0$ ($\Pi^0_2$ arithmetic sentence) | Expressible in $\mathrm{RCA}_0$ ($\Pi^0_2$ arithmetic sentence); witness extraction bounded by $\mathrm{RCA}_0 + \mathrm{GHC}$ provably total functions |

**Key Structural Discovery (Conditional Non-Collapse of $\mathrm{GHC}$):**
Whereas $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ automatically collapses Hodge-class membership to $\Delta^0_1$ (computable), $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ **only collapses $\widetilde{N}^c H^k(X, \mathbb{Q})$ from $\Sigma^0_2$ to $\Sigma^0_1$**! It provides **no** $\Pi^0_1$ refutation certificate for $\alpha \notin N^c H^k(X, \mathbb{Q})$. This mirrors the exact $\Sigma^0_1$ bottleneck we identified for $N^1 H^3_{\text{ét}}(X, \mathbb{Z}/\ell)$ in `w_l2_unramified_cohomology_h3nr_complexity_2610_18562.md` — showing the $\Sigma^0_1$ ceiling is a **universal feature of coniveau filtrations** even with $\mathbb{Q}$-coefficients!

---

## 3. Target 3: André's Motivated-Cycle Collapse & Weil Sixfolds (`r5_a1`)

### 3.1. Theorem: André's Theorem Collapses Hodge Coniveau $\widetilde{N}^c H^k(A, \mathbb{Q})$ to $\mathbf{\Delta^0_1}$ for Abelian Varieties

**Theorem (André–MT Coniveau Collapse).** *Fix $g \ge 1$. For any abelian variety $A / \overline{\mathbb{Q}}$ of dimension $g$, any $0 \le k \le 2g$, and any $0 \le c \le \lfloor k/2 \rfloor$, the Hodge coniveau subspace $\widetilde{N}^c H^k(A, \mathbb{Q})$ is **$\Delta^0_1$-computable** (uniformly in $A$).*

**Proof Sketch (4 Steps):**
1. **Hodge Tensors are $\Delta^0_1$:** By Deligne (1982) + André (1996), every Hodge tensor on $A^r$ is motivated. Motivated classes are $\Sigma^0_1$ (enumerating algebraic cycles on $A^r \times Y$ and applying computable rational Lefschetz involutions $*_L$), while Hodge tensors are $\Pi^0_1$ (period vanishing). Hence Hodge tensors on all $A^r$ are $\Pi^0_1 \cap \Sigma^0_1 = \Delta^0_1$.
2. **Uniformly Bounded Tensor Degree for $\mathrm{MT}(A)$:** For fixed $g$, there are only **finitely many** $\overline{\mathbb{Q}}$-conjugacy classes of Mumford–Tate groups $G \subseteq \mathrm{GSp}_{2g, \overline{\mathbb{Q}}}$ (generated by minuscule cocharacters; Deligne 1979 / Pink 1998). By Chevalley's theorem for reductive groups, each conjugacy class is cut out by invariant tensors of some bounded degree $N(G)$; letting $N_{\max}(g) := \max_G N(G)$, we obtain
   $$\mathrm{MT}(A) = \mathrm{Stab}_{\mathrm{GSp}_{2g}}\Big(\mathrm{Hdg}\big(H^1(A, \mathbb{Q})^{\otimes \le N_{\max}(g)}\big)\Big),$$
   which is $\Delta^0_1$-computable via Gröbner bases over $\mathbb{Q}$.
3. **Canonical Isotypic Decomposition:** Since $\mathrm{MT}(A)$ is reductive, $H^k(A, \mathbb{Q})$ decomposes canonically into isotypic $\mathrm{MT}(A)$-components $\bigoplus_{i=1}^m U_i$ (computable in $\Delta^0_1$ via central primitive idempotents of $\mathrm{End}_{\mathrm{MT}(A)}(H^k(A, \mathbb{Q}))$). Because any $\mathrm{MT}(A)$-isomorphism between irreducibles preserves Hodge types, either $U_i \subseteq \widetilde{N}^c H^k(A, \mathbb{Q})$ or $U_i \cap \widetilde{N}^c H^k(A, \mathbb{Q}) = 0$.
4. **Exact Hodge Numbers via Lower-Semicontinuous Rank Summation:** Each $U_i$ is a pure sub-Hodge structure, so $(U_i)_{\mathbb{C}} = \bigoplus_{p+q=k} ((U_i)_{\mathbb{C}} \cap H^{p,q}(A))$, giving $\sum_{p+q=k} \mathrm{rank}(\Pi_{p,q}|_{(U_i)_{\mathbb{C}}}) = \dim_{\mathbb{Q}} U_i$. Since $\mathrm{rank}(\Pi_{p,q}|_{(U_i)_{\mathbb{C}}}) \ge r_{p,q}$ is $\Sigma^0_1$ (non-vanishing minors), dovetailing lower bounds until $\sum r_{p,q} = \dim_{\mathbb{Q}} U_i$ **computes the exact Hodge numbers $h^{p,q}(U_i)$ in finite time ($\Delta^0_1$)**. Thus $U_i \subseteq \widetilde{N}^c \iff \forall p < c,\, h^{p,k-p}(U_i) = 0$ is **$\Delta^0_1$**. $\blacksquare$

**Corollary:** Assuming $\mathrm{GHC}$ for abelian varieties of dimension $g$, **both** $\widetilde{N}^c H^k(A, \mathbb{Q})$ and $N^c H^k(A, \mathbb{Q})$ collapse to **$\Delta^0_1$** (breaking the general $\Sigma^0_1$ ceiling!).

### 3.2. Weil Sixfolds (`r5_a1`): Exact GHC Interface on $H^3(A_6)$ vs. $H^5(A_6)$

Let $A_6$ be a very general abelian sixfold of Weil type for an imaginary quadratic field $K$ (signature $(3,3)$, $\mathrm{MT}(A_6) = \mathrm{GU}(3,3)$, Weil classes $W_K = \bigwedge^6_K H^1(A_6, \mathbb{Q}) \subset H^{3,3}(A_6)$):

1. **$H^3(A_6, \mathbb{Q})$ is GHC-Trivial:** Writing $H^1(A_6,\mathbb{C}) = V_+ \oplus V_-$ ($\dim V_\pm^{1,0} = \dim V_\pm^{0,1} = 3$), both $\bigwedge^3 V_+$ and the primitive part of $\bigwedge^2 V_+ \otimes V_-$ have non-zero $(3,0)$-components ($\dim 1$ and $\dim 9$, respectively), hence Hodge coniveau $0$. Thus $\widetilde{N}^1 H^3(A_6, \mathbb{Q}) = L \cdot H^1(A_6, \mathbb{Q}) = N^1 H^3(A_6, \mathbb{Q})$ trivially.
2. **$\widetilde{N}^2 H^5(A_6, \mathbb{Q})$ is Equivalently Controlled by $W_K$:** Consider the 12-dimensional rational $\mathrm{MT}(A_6)$-subrepresentation $\bigwedge^5_K H^1(A_6, \mathbb{Q}) \subset H^5(A_6, \mathbb{Q})$. Because $\dim V_+^{1,0} = \dim V_+^{0,1} = 3$, its Hodge decomposition is strictly
   $$\bigwedge^5 V_+ = \big(\bigwedge^3 V_+^{1,0} \otimes \bigwedge^2 V_+^{0,1}\big) \oplus \big(\bigwedge^2 V_+^{1,0} \otimes \bigwedge^3 V_+^{0,1}\big) \;\subseteq\; H^{3,2}(A_6) \oplus H^{2,3}(A_6),$$
   so $\bigwedge^5_K H^1(A_6, \mathbb{Q}) \subset \widetilde{N}^2 H^5(A_6, \mathbb{Q})$ is a **primitive level-1 sub-Hodge structure of coniveau 2**. Moreover, there is a canonical isomorphism of Hodge structures of weight 5:
   $$\bigwedge^5_K H^1(A_6, \mathbb{Q}) \;\cong\; H^1(A_6, \mathbb{Q})^\vee \otimes_K W_K.$$
3. **Two-Way Equivalence with `r5_a1` (Curve-Fibered 3-Folds):**
   - **($W_K$ algebraic $\implies$ GHC for $\widetilde{N}^2 H^5(A_6)$):** If $Z_3 \subset A_6$ is a curve-fibered 3-fold representing $W_K$ (as in `r5_a1`), translating $Z_3$ along a complete intersection curve $C \subset A_6$ yields a 4-fold $Z_4 = C + Z_3 \subset A_6$ (a 1-parameter family of curve-fibered 3-folds) whose Gysin image $H^1(C) * [Z_3]$ surjects onto $H^1(A_6)^\vee \otimes_K W_K = \bigwedge^5_K H^1(A_6, \mathbb{Q}) \subseteq N^2 H^5(A_6, \mathbb{Q})$.
   - **(GHC for $\widetilde{N}^2 H^5(A_6)$ $\implies$ $W_K$ algebraic):** Conversely, if a smooth projective 4-fold $f: Y \to A_6$ realizes $\bigwedge^5_K H^1(A_6, \mathbb{Q}) \subseteq \mathrm{im}(f_*: H^1(Y,\mathbb{Q}) \to H^5(A_6,\mathbb{Q}))$, then the cup-product $f_*(f^* H^1(A_6) \cup H^1(Y))$ hits $H^1(A_6) \cup \bigwedge^5_K H^1(A_6) = W_K \subset H^{3,3}(A_6)$. Lifting $W_K$ to a $(1,1)$-class in $H^2(Y, \mathbb{Q})$ and applying the **Lefschetz $(1,1)$ theorem on $Y$** yields an algebraic divisor $D \subset Y$ whose pushforward $f_*(D)$ is an algebraic 3-cycle on $A_6$ representing $W_K$!

---

## 4. Actionable Crossover Proposals

1. **Proposal 1 (Reverse Math `r13_a2` & Proof-Theoretic Bounds `r16_a4` — The $\mathrm{GHC}_{\overline{\mathbb{Q}}} \in \Pi^0_2$ Theorem):**
   Incorporate the exact quantifier audit (§2.3) into the Reverse Math / Proof-Theoretic Bounds track: prove formally in $\mathrm{RCA}_0$ that $\mathrm{GHC}_{\overline{\mathbb{Q}}} \in \Pi^0_2$ (despite $\widetilde{N}^c$ being $\Sigma^0_2$), so $\mathrm{GHC}_{\overline{\mathbb{Q}}}$ is Shoenfield-absolute and admits a computable Skolem witness *parameterized by $(X,k,c,\alpha,W)$*. Contrast the **$\Delta^0_1$ collapse** of $\mathrm{Hdg}^p$ under $\mathrm{RHC}$ with the **$\Sigma^0_1$ ceiling** of $N^c H^k$ under $\mathrm{GHC}$.

2. **Proposal 2 (Weihrauch Hodge `r17_a4` — Separating $\mathrm{RHC}$ and $\mathrm{GHC}$ in the Weihrauch Lattice):**
   Formulate the Weihrauch problem $\mathsf{GHC\text{-}Find}$ (given $(X,k,c,\alpha)$ promised to lie in $\widetilde{N}^c$, find $(Y,f,\beta)$) vs. $\mathsf{HodgeConiveau\text{-}Decide}$ (decide $\alpha \in \widetilde{N}^c$). Because $\widetilde{N}^c$ is $\Sigma^0_2$ while $\mathrm{Hdg}^p$ is $\Pi^0_1$, the unpromised $\mathrm{GHC}$ dichotomy without $W$ strictly separates from $\mathrm{RHC}$ in the Weihrauch lattice (requiring $\mathsf{C}_{\mathbb{N}}$ / $\lim$-level power to locate $W$ before running the $\Sigma^0_1$ cycle search), **unless** $X$ is an abelian variety where Theorem 3.1 collapses $W$-discovery to $\Delta^0_1$!

3. **Proposal 3 (Motivated Cycles `w_l1` — Uniform $\Delta^0_1$ Mumford–Tate Oracle for Abelian Varieties):**
   Combine `w_l1` (André's motivated = Hodge on abelian varieties) with Theorem 3.1 to establish a **$\Delta^0_1$ Mumford–Tate & Coniveau Oracle** for abelian varieties of fixed dimension $g$. Open technical target: compute explicit upper bounds on $N_{\max}(g)$ for $g \le 6$ (especially $g = 4, 6$ Weil-type groups $\mathrm{GU}(2,2)$ and $\mathrm{GU}(3,3)$, where $N_{\max} \le 6$ suffices since the Weil tensor has degree $g$!).

4. **Proposal 4 (Weil Sixfolds `r5_a1` — 4-Fold $\mathrm{GHC}$ Route to Curve-Fibered 3-Folds):**
   Use the canonical isomorphism $\bigwedge^5_K H^1(A_6,\mathbb{Q}) \cong H^1(A_6,\mathbb{Q})^\vee \otimes_K W_K$ (§3.2) to dualize `r5_a1`: instead of directly hunting for a 3-fold $Z_3 \subset A_6$, one can equivalently construct **any smooth 4-fold $f: Y \to A_6$** (e.g., via Markman's secant-sheaf / moduli space constructions `arXiv:2502.03415` or intermediate Jacobians of level-1 Fano fivefolds `arXiv:2509.12186`) whose $H^1(Y)$ maps onto $\bigwedge^5_K H^1(A_6,\mathbb{Q})$, and then extract $Z_3 = f_*(D)$ for free by Lefschetz $(1,1)$ on $Y$.

5. **Proposal 5 (Unramified Cohomology `w_l2` — Rational vs. Integral Coniveau Complexity Split):**
   Pair Benoist–Ottem (`2003.02199`), Kameko (`2504.19388`), and Engel–de Gaay Fortman–Schreieder (`2507.15704`) with §2.4 to map the exact complexity jump from rational coniveau ($N^c = \widetilde{N}^c_{\mathrm{strong}}$, $\Sigma^0_1$ on smooth projective $X/\overline{\mathbb{Q}}$, collapsing to $\Delta^0_1$ on abelian varieties via André + $\mathrm{GHC}$) to integral/mod-$\ell$ coniveau ($N^c \neq \widetilde{N}^c_{\mathrm{strong}}$, IHC false for ppav of dim $\ge 4$, blocking $\Delta^0_1$ collapse of $H^3_{\mathrm{nr}}(X, \mathbb{Z}/\ell)$).
