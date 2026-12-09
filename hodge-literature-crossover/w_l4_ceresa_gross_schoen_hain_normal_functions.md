# Slot L4 Scout Report: Ceresa Cycle, Gross–Schoen Cycle, Hain Normal Functions & Torsion-Cycle Testbeds on Weil-Type Jacobians

**Scope:** 2022–2026 surge on the Ceresa cycle $\mathrm{Cer}(C,e) = [C] - [C^-] \in \mathrm{CH}_1(\mathrm{Jac}(C))$, Gross–Kudla–Schoen modified diagonal cycles $\Delta_{\mathrm{GS}}(C) \in \mathrm{CH}^2(C^3)$, Hain's Ceresa normal function $\nu_{\mathrm{Cer}}$, interaction with O'Sullivan's symmetrically distinguished subalgebra $\mathrm{DCH}^*(\mathrm{Jac}(C))$, and arithmetical-hierarchy / decidability crossover for `BB-AJ` on curves over $\overline{\mathbb{Q}}$.

**Live Context Bridges:**
- Connects directly to `w_l4_beauville_voisin_cobordism_bloch_beilinson.md` (O'Sullivan's canonical lift $\widetilde{w} \in \mathrm{DCH}^3(A_6) \subseteq \mathrm{CH}^3_{(0)}(A_6)$ and the $\Delta^0_1$ vs. $\Sigma^0_2$ separation between `BB-CH_0` and `BB-AJ`).
- Connects directly to **Voisin** (`arXiv:2607.07053`, Pirola's conjecture on genus-4 Jacobians and abelian varieties of $\dim \ge 4$) and **Slot 2 (`r10_a2`)** on the dominant Prym map $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$.

---

## 1. Verified Literature Table (2003–2026)

Every arXiv/Hexagon identifier below was verified via web search. Provenance tags follow strict epistemic hygiene:
- `VERIFIED ARXIV / PEER-REVIEWED` — arXiv preprint verified and published/accepted in a peer-reviewed journal.
- `HUMAN PREPRINT` — verified human-authored arXiv preprint (submitted/revised 2021–2026).
- `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` — unrefereed HexagonMath preprint whose human/AI authorship ratio was not individually verified in this sweep; treated as heuristic-only.

| Authors & Year | Title | Identifier / Venue | Status Tag | Core Result Relevant to Our Program |
|---|---|---|---|---|
| **Z. Gao, S.-W. Zhang** (2026) | *Rank of normal functions and Betti strata* | `arXiv:2601.11805` | `HUMAN PREPRINT` | Generalizes Ceresa/GS normal-function geometry to arbitrary families of homologically trivial cycles; proves explicit Betti-rank formulas and Zariski closedness of Betti strata for admissible normal functions. |
| **P. Eskandari, Y. Nemoto** (2025) | *The modified diagonal cycles of hypergeometric curves* | `arXiv:2508.06008` | `HUMAN PREPRINT` | Studies Gross–Kudla–Schoen and Ceresa cycles for Asakura–Otsubo hypergeometric curves $X_{N,\lambda}$ (related to Fermat curves). Proves nontrivial Griffiths AJ image for prime $p \ge 3$ (cuspidal base point), while for $N=3$ ($X_{3,\lambda}$, tied to $\mu_3$/Picard structures) both cycles are **torsion in $\mathrm{CH}$ for all $\lambda$**. |
| **E. Lupoian, J. Rawson** (2025, rev. 2026) | *Ceresa cycles of $X_0(N)$* | `arXiv:2501.14060` | `HUMAN PREPRINT` | Proves $\mathrm{Cer}(X_0(p))$ is **non-torsion** for all prime levels $p$ where $X_0(p)$ is non-hyperelliptic; proves only finitely many $X_0(N)$ have torsion Ceresa cycle via Chow–Heegner points. |
| **R. Hain** (2024, rev. 2025) | *The Rank of the Normal Functions of the Ceresa and Gross–Schoen Cycles* | `arXiv:2408.07809` (*Forum Math. Sigma*) | `VERIFIED ARXIV / PEER-REVIEWED` | Proves the Ceresa normal function $\nu_{\mathrm{Cer}}$ over $\mathcal{M}_g$ ($g \ge 3$) has **maximal rank $3g-3$** (independent of Gao–Zhang). In $g=3$, its Green–Griffiths invariant is a Teichmüller modular form of weight $(4,0,-1)$, dropping rank to $1$ on the hyperelliptic locus. Introduces residual normal functions at boundary divisors. |
| **M. Kerr, W. Li, C. Qiu, T. Yang** (2024, rev. 2025) | *Non-vanishing of Ceresa and Gross–Kudla–Schoen cycles associated to modular curves* | `arXiv:2407.20998` | `HUMAN PREPRINT` | Proves non-torsion of Ceresa and GKS cycles in Chow groups for a large family of modular curves by linking them to special cycles on orthogonal Shimura varieties and a pullback formula for special divisors. |
| **Z. Gao, S.-W. Zhang** (2024, rev. 2026) | *Heights of Ceresa and Gross–Schoen cycles* (later rev. *Heights and periods of algebraic cycles in families*) | `arXiv:2407.01304` (related `arXiv:2412.16782`) | `HUMAN PREPRINT` | Establishes lower bounds and the **Northcott property** for Beilinson–Bloch heights of Ceresa and Gross–Schoen cycles on a Zariski-open dense subset of $\mathcal{M}_g$ ($g \ge 3$); independently establishes maximal rank of $\nu_{\mathrm{Cer}}$. |
| **M. Kerr, S. Tayou** (2024) | *On the torsion locus of the Ceresa normal function* | `arXiv:2406.19366` | `HUMAN PREPRINT` | Proves the positive-dimensional part of the torsion locus of $\nu_{\mathrm{Cer}}$ in $\mathcal{M}_g$ ($g \ge 3$) is **not Zariski dense** (with finitely many components of generic MT group $\mathrm{GSp}_{2g}$, all defined over $\overline{\mathbb{Q}}$). **Crucial bridge:** constructs the **Prym–Ceresa normal function** over Faber's moduli space $\mathcal{R}_4^3$ of $3:1$ étale covers $\tilde{C} \to C$ ($g(C)=4$, $g(\tilde{C})=10$), projecting $\mathrm{Cer}(\tilde{C})$ onto the **6-dimensional Weil-type Prym variety** $A_\Phi := J(\tilde{C})/J(C)$. |
| **J. Laga, A. Shnidman** (2024, rev. 2025) | *Vanishing criteria for Ceresa cycles* | `arXiv:2406.03891` (*Compositio Math.*) | `VERIFIED ARXIV / PEER-REVIEWED` | Establishes general cohomological/automorphism vanishing criteria for $\mathrm{Cer}(C)$ using Galois representations and Hodge theory. For **Picard curves** $y^3 = x^4 + ax^2 + bx + c$, proves $\mathrm{Cer}(C)$ is always torsion in $\mathrm{Griff}_1(J)$ (using Schoen's Hodge conjecture) and **completely characterizes when it is torsion in $\mathrm{CH}_1(J)$**. |
| **J. Laga, A. Shnidman** (2023) | *Ceresa cycles of bielliptic Picard curves* | `arXiv:2312.12965` | `HUMAN PREPRINT` | For the 1-parameter genus-3 family $C_t: y^3 = x^4 + 2tx^2 + 1$, proves $\mathrm{Cer}(C_t)$ is torsion in $\mathrm{CH}_1(J(C_t))$ **if and only if** $Q_t = (\sqrt[3]{t^2-1}, t)$ is a torsion point on $E: y^2 = x^3 + 1$. |
| **C. Qiu, W. Zhang** (2023) | *Vanishing results for the modified diagonal cycles II: Shimura curves* | `arXiv:2310.19707` (*Acta Math. Sinica*, accepted) | `VERIFIED ARXIV / PEER-REVIEWED` | Proves vanishing of modified diagonal cycles in $\mathrm{CH}^2(C^3)_{\mathbb{Q}}$ for Shimura curves and motivic direct summands, including curves with **trivial automorphism group**. |
| **C. Qiu, W. Zhang** (2022) | *Vanishing results in Chow groups for the modified diagonal cycles* | `arXiv:2209.09736` (*Tunisian J. Math.*) | `VERIFIED ARXIV / PEER-REVIEWED` | Gives a sufficient criterion for $\Delta_{\mathrm{GS}}(C) = 0 \in \mathrm{CH}^2(C^3)_{\mathbb{Q}}$ via automorphism/correspondence action; applies to Fricke–Macbeath, Bring's curve, and Hurwitz families. |
| **D. T.-B. G. Lilienfeldt, A. Shnidman** (2021/2023) | *Experiments with Ceresa classes of cyclic Fermat quotients* | `arXiv:2112.00520` (*Proc. AMS* 151, 2023) | `VERIFIED ARXIV / PEER-REVIEWED` | Computes $\ell$-adic Ceresa classes for cyclic Fermat quotients, exhibiting higher-genus non-hyperelliptic torsion examples including the **genus-4** cyclic Fermat quotient $y^3 = x^5 + 1$. |
| **A. Beauville, C. Schoen** (2021) | *A non-hyperelliptic curve with torsion Ceresa cycle modulo algebraic equivalence* | `arXiv:2106.08390` | `HUMAN PREPRINT` | Exhibits a non-hyperelliptic genus-3 curve whose Ceresa cycle is torsion modulo algebraic equivalence (i.e., vanishes in $\mathrm{Griff}_1(J)_{\mathbb{Q}}$). |
| **P. Eskandari, V. K. Murty** (2021) | *On Ceresa cycles of Fermat curves* | *J. Ramanujan Math. Soc.* 36(4), 363–382 (2021) | `VERIFIED ARXIV / PEER-REVIEWED` | Proves unconditionally that for every prime $p > 7$, the Ceresa cycle of the Fermat curve $x^p + y^p = z^p$ has **infinite order** modulo rational equivalence (non-torsion AJ image) for *any* base point. |
| **D. Corey, J. Ellenberg, W. Li** (2020/2022) | *The Ceresa class: tropical, topological, and algebraic* | `arXiv:2009.10824` (*J. Inst. Math. Jussieu*) | `VERIFIED ARXIV / PEER-REVIEWED` | Links the tropical/topological Morita cocycle (Johnson homomorphism) to the $\ell$-adic Ceresa class via Hain–Matsumoto's $\ell$-adic Harris–Pulte theorem, enabling local bad-reduction / tropical non-torsion certificates. |
| **D. Bisogno, W. Li, D. Litt, P. Srinivasan** (2020/2023) | *Group-theoretic Johnson classes and a non-hyperelliptic curve with torsion Ceresa class* | `arXiv:2004.06146` (*Épijournal Géom. Algébrique* 7, 2023) | `VERIFIED ARXIV / PEER-REVIEWED` | Constructs group-theoretic Johnson/Morita cocycles for pro-$\ell$ surface groups; shows the genus-7 Fricke–Macbeath curve has **torsion $\ell$-adic Ceresa class** (later upgraded to Chow vanishing by Qiu–Zhang `arXiv:2209.09736`). |
| **C. Vial** (2018) | *Distinguished cycles on varieties with motive of abelian type and the section property* | `arXiv:1803.00857` | `HUMAN PREPRINT` | Analyzes O'Sullivan's symmetrically distinguished cycles $\mathrm{DCH}^*(A)$ on abelian varieties; explicitly notes (§2) that for a very general genus-3 curve, $\mathrm{Cer}(C)$ is **not symmetrically distinguished**. |
| **S.-W. Zhang** (2008/2010) | *Gross–Schoen cycles and dualising sheaves* | `arXiv:0812.0371` (*Invent. Math.* 179, 2010) | `VERIFIED ARXIV / PEER-REVIEWED` | Establishes the fundamental equivalence $\mathrm{Cer}(C) = 0 \in \mathrm{CH}_1(J)_{\mathbb{Q}} \iff \Delta_{\mathrm{GS}}(C) = 0 \in \mathrm{CH}^2(C^3)_{\mathbb{Q}}$ and relates the Beilinson–Bloch height $\langle \Delta_{\mathrm{GS}}, \Delta_{\mathrm{GS}} \rangle_{\mathrm{BB}}$ to the admissible self-intersection of $\omega_C$. |
| **R. Hain, M. Matsumoto** (2003/2005) | *Galois actions on fundamental groups of curves and the cycle $C - C^-$* | `arXiv:math/0306037` (*J. Inst. Math. Jussieu*, 2005) | `VERIFIED ARXIV / PEER-REVIEWED` | Proves that the $\ell$-adic Abel–Jacobi class $\mathrm{AJ}_\ell(C_x - C_x^-) \in H^1(G_K, P^3(J, \mathbb{Q}_\ell)(2))$ coincides (up to explicit nonzero scalar) with the Johnson/Morita Galois cohomology class controlling the $G_K$-action on $\pi_1^{\mathrm{et}}(C_{\overline{K}})^{(\ell)} / \Gamma_3$. |
| **L. Finzi** (2026) | *Testing the non-vanishing of the Ceresa cycle of $X_0(N)$* | `hexagon:2610.00413v2` (`hexagonmath.org`) | `UNVERIFIED AI PREPRINT (HEURISTIC ONLY)` | Computational/heuristic investigation of non-vanishing of $\mathrm{Cer}(X_0(N), e)$ in $\mathrm{CH}_1(J_0(N))$; overlaps thematically with Lupoian–Rawson (`arXiv:2501.14060`) and Kerr–Li–Qiu–Yang (`arXiv:2407.20998`). Do not cite theorems without independent verification. |

---

## 2. Exact Ceresa-vs.-$\mathrm{DCH}^*$ and BB-AJ Complexity Analysis

### 2.1. Beauville Decomposition, Hain's Normal Function, and O'Sullivan's $\mathrm{DCH}^*(J)$

Let $C$ be a smooth projective curve of genus $g \ge 3$ over a field $k \hookrightarrow \mathbb{C}$, $J = \mathrm{Jac}(C)$, and embed $\iota_e: C \hookrightarrow J$ using the canonical degree-$1$ $\mathbb{Q}$-divisor $e = \frac{1}{2g-2} K_C \in \mathrm{Pic}^1(C)_{\mathbb{Q}}$ (or a rational Weierstrass/base point $e$).

1. **Beauville eigenspace decomposition of $[C]$:**
   In Beauville's decomposition $\mathrm{CH}_1(J)_{\mathbb{Q}} = \mathrm{CH}^{g-1}(J)_{\mathbb{Q}} = \bigoplus_{s=0}^{g-1} \mathrm{CH}^{g-1}_{(s)}(J)$ (where $[n]_* \alpha = n^{2+s} \alpha$ on $\mathrm{CH}^{g-1}_{(s)}(J)$), write
   $$[C] = \sum_{s=0}^{g-1} [C]_{(s)}, \qquad [-1]_* [C]_{(s)} = (-1)^s [C]_{(s)}.$$
   The Ceresa cycle is therefore
   $$\mathrm{Cer}(C, e) := [C] - [-1]_*[C] = 2\sum_{\substack{1 \le s \le g-1 \\ s\text{ odd}}} [C]_{(s)},$$
   whose leading component is $2[C]_{(1)} \in \mathrm{CH}^{g-1}_{(1)}(J) \subseteq \mathrm{CH}_1(J)_{\mathrm{hom},\mathbb{Q}}$. By **S.-W. Zhang** (`arXiv:0812.0371`), vanishing of $\mathrm{Cer}(C,e)$ in $\mathrm{CH}_1(J)_{\mathbb{Q}}$ is equivalent to vanishing of the Gross–Kudla–Schoen modified diagonal cycle $\Delta_{\mathrm{GS}}(C, e)$ in $\mathrm{CH}^2(C^3)_{\mathbb{Q}}$, and by Beauville's Fourier transform $\mathcal{F}$, $[C]_{(1)}$ is the unique Beauville component detected by the Griffiths/$\ell$-adic Abel–Jacobi map into $P^3(J) = \bigwedge^3 H^1(C) / \theta \cdot H^1(C)$.

2. **Exact obstruction to O'Sullivan's $\mathrm{DCH}^*(J)$:**
   By O'Sullivan's theorem (cf. **Vial** `arXiv:1803.00857` and `w_l4_beauville_voisin_cobordism_bloch_beilinson.md`), the symmetrically distinguished $\mathbb{Q}$-subalgebra $\mathrm{DCH}^*(J) \subset \mathrm{CH}^*(J)_{\mathbb{Q}}$ maps **isomorphically** onto $\mathrm{CH}^*_{\mathrm{num}}(J)_{\mathbb{Q}}$ and satisfies
   $$\mathrm{DCH}^p(J) \subseteq \mathrm{CH}^p_{(0)}(J), \qquad \mathrm{DCH}^p(J) \cap \mathrm{CH}^p_{\mathrm{hom}}(J)_{\mathbb{Q}} = 0.$$
   Therefore:
   - **No non-torsion Ceresa cycle is ever symmetrically distinguished**: $\mathrm{Cer}(C, e) \in \mathrm{DCH}_1(J) \iff \mathrm{Cer}(C, e) = 0 \in \mathrm{CH}_1(J)_{\mathbb{Q}}$ (matching Vial `arXiv:1803.00857`, §2).
   - **$\mathrm{Cer}(C, e)$ is the canonical odd-Beauville obstruction to $[C] \in \mathrm{DCH}_1(J)$**: if $[C] \in \mathrm{DCH}_1(J)$, then $[C] = [C]_{(0)}$, so all $[C]_{(s)} = 0$ for $s \ge 1$ and in particular $\mathrm{Cer}(C, e) = 0$.
   - **Subtlety for $g \ge 4$ (even Beauville components)**: Vanishing of $\mathrm{Cer}(C,e)$ kills all *odd* components $[C]_{(1)}, [C]_{(3)}, \dots$, but does **not** automatically kill *even* components $[C]_{(2)}, [C]_{(4)}, \dots$ (which lie in $\mathrm{CH}_1(J)_{\mathrm{hom},\mathbb{Q}}$ and are invisible to the first Abel–Jacobi map $\mathrm{AJ}_1$!). Thus $\mathrm{Cer}(C,e) = 0$ is a *necessary* condition for $[C] \in \mathrm{DCH}_1(J)$ (and sufficient for $g=3$ modulo $[C]_{(2)} \in \mathrm{CH}^2_{(2)}(J) = \mathrm{ker}(\mathrm{Alb})$? Wait: for $g=3$, $\mathrm{CH}_1(J) = \mathrm{CH}^2(J) = \mathrm{CH}^2_{(0)} \oplus \mathrm{CH}^2_{(1)} \oplus \mathrm{CH}^2_{(2)}$, where $\mathrm{CH}^2_{(2)}$ is the kernel of the Abel–Jacobi map for $1$-cycles if BB holds, so even for $g=3$ the component $[C]_{(2)}$ is a distinct higher-filtration obstruction!).

3. **Hain's normal function $\nu_{\mathrm{Cer}}$ as the family-level obstruction to $\mathrm{DCH}_1$:**
   Over $\mathcal{M}_g$ ($g \ge 3$), Hain's admissible normal function $\nu_{\mathrm{Cer}} \in \mathrm{ANF}(\mathcal{M}_g, \mathbb{P}^3)$ tracks $\mathrm{AJ}(\mathrm{Cer}(C))$ in families. The 2024–2026 theorems of **Hain** (`arXiv:2408.07809`), **Gao–Zhang** (`arXiv:2407.01304`, `arXiv:2601.11805`), and **Kerr–Tayou** (`arXiv:2406.19366`) establish:
   - $\mathrm{rank}(\nu_{\mathrm{Cer}}) = 3g - 3$ (maximal) on $\mathcal{M}_g$ ($g \ge 3$).
   - Its torsion locus $\mathcal{M}_g^{\mathrm{tors}}(\nu_{\mathrm{Cer}})$ has no Zariski-dense positive-dimensional part.
   - Hence outside a sparse locus of special/symmetric curves (Picard curves, certain cyclic Fermat quotients, Fricke–Macbeath, Bring, etc.), $[C]$ fails to lie in $\mathrm{DCH}_1(J)$ already at the **first Hodge-theoretic invariant** ($s=1$, $\mathrm{AJ}$).

---

### 2.2. Algorithmic & Reverse-Math Crossover: Decidability of `CERESA-TORSION` vs. `BB-AJ`

Define the decision problem **`CERESA-TORSION`**:
> *Input:* A smooth projective curve $C$ of genus $g \ge 3$ defined over a number field $K \subset \overline{\mathbb{Q}}$ (given by explicit equations) and a canonical/rational degree-$1$ divisor $e$.
> *Question:* Is $[\mathrm{Cer}(C, e)] = 0 \in \mathrm{CH}_1(\mathrm{Jac}(C)_{\overline{\mathbb{Q}}})_{\mathbb{Q}}$ (equivalently, torsion in $\mathrm{CH}_1(\mathrm{Jac}(C)_{\overline{\mathbb{Q}}})$)?

Compare the arithmetical-hierarchy complexity of the two certificates and the exact logical strength of `BB-AJ` restricted to Ceresa cycles:

1. **Positive Certificate (`CERESA-TORSION` $\in \Sigma^0_1$ unconditionally):**
   $[\mathrm{Cer}(C, e)] = 0 \in \mathrm{CH}_1(J_{\overline{\mathbb{Q}}})_{\mathbb{Q}}$ holds iff there exist an integer $N \ge 1$, a finite extension $L/K$, finitely many integral surfaces $S_i \subset J_L$, and rational functions $f_i \in L(S_i)^\times$ such that $N \cdot (C_e - C_e^-) = \sum_i \mathrm{div}_{S_i}(f_i)$ as $1$-cycles on $J_L$. Since $L$, $S_i$, and $f_i$ are finite algebraic data verifiable via effective Gröbner-basis / divisor arithmetic, the set of torsion-Ceresa curves is **recursively enumerable ($\Sigma^0_1$)**.

2. **$\ell$-adic Galois / Hain–Matsumoto Non-Torsion Certificate (`AJ_l(Cer) != 0` is ALSO $\Sigma^0_1$!):**
   By **Hain–Matsumoto** (`arXiv:math/0306037`) and **Bisogno–Li–Litt–Srinivasan** (`arXiv:2004.06146`), for any prime $\ell$:
   $$\mathrm{AJ}_\ell(\mathrm{Cer}(C, e)) \in H^1\!\left(G_K, P^3_{\mathrm{et}}(J_{\overline{K}}, \mathbb{Q}_\ell)(2)\right)$$
   is (up to an explicit nonzero rational factor) the **Johnson/Morita extension class** $\kappa_\ell(C)$ of the $G_K$-action on $\pi_1^{\mathrm{et}}(C_{\overline{K}})^{(\ell)} / \Gamma_3$.
   - *Crucial torsion-bounding step (Deligne purity):* Testing $\kappa_\ell(C) \neq 0$ in $H^1(G_K, P^3(J, \mathbb{Q}_\ell)(2))$ requires distinguishing infinite-order classes from finite $\ell$-torsion in $H^1(G_K, P^3(J, \mathbb{Z}_\ell)(2))$. By the Bockstein exact sequence, the $\ell$-torsion subgroup of $H^1(G_K, T_\ell)$ is a quotient of $H^0(G_K, T_\ell \otimes \mathbb{Q}_\ell/\mathbb{Z}_\ell)$, where $T_\ell := P^3_{\mathrm{et}}(J_{\overline{K}}, \mathbb{Z}_\ell)(2)$. Because $T_\ell$ is pure of weight $3 - 4 = -1 \neq 0$, for any prime $\mathfrak{p} \nmid \ell$ of good reduction of $C$,
     $$B_{\mathfrak{p}} := \det\!\left(1 - \mathrm{Frob}_{\mathfrak{p}} \mid P^3_{\mathrm{et}}(J_{\overline{K}}, \mathbb{Z}_\ell)(2)\right) \in \mathbb{Z} \setminus \{0\}$$
     is **explicitly computable** (from $\#C(\mathbb{F}_{q_{\mathfrak{p}}^r})$ for $r \le g$ via the Weil polynomial of $J$!). Letting $v_\ell := v_\ell(B_{\mathfrak{p}}) < \infty$, the $\ell$-torsion of $H^1(G_K, T_\ell)$ is killed by $\ell^{v_\ell}$.
   - Therefore, $\mathrm{AJ}_\ell(\mathrm{Cer}(C,e)) \neq 0 \in H^1(G_K, P^3(J, \mathbb{Q}_\ell)(2))$ holds **if and only if** there exists an integer $m \ge v_\ell + 1$ such that $\ell^{v_\ell} \cdot \kappa_\ell(C) \not\equiv 0 \pmod{\ell^m}$ in the *finite* Galois cohomology group $H^1(G_K, T_\ell / \ell^m T_\ell)$ (or, in the bad-reduction setting of **Corey–Ellenberg–Li** `arXiv:2009.10824`, if the local tropical/monodromy Ceresa class at a semistable prime $\mathfrak{p}$ is non-torsion).
   - Because $H^1(G_{K,S}, T_\ell/\ell^m T_\ell)$ (for $S$ containing $\ell$, $\infty$, and bad primes) is finite and effectively computable, **`AJ_l(Cer(C)) != 0` is $\Sigma^0_1$** (an effective semi-decision procedure for non-torsion!).

3. **Exact Logical Strength of `BB-AJ(Ceresa)` and Conditional Collapse to $\Delta^0_1$:**
   - The specialization of Beilinson–Bloch Abel–Jacobi injectivity to Ceresa cycles states:
     $$\mathsf{BB\text{-}AJ(Ceresa)}: \quad \forall C/\overline{\mathbb{Q}},\;\; \Big(\underbrace{\mathrm{AJ}_\ell(\mathrm{Cer}(C)) = 0}_{\Pi^0_1} \;\Longrightarrow\; \underbrace{\mathrm{Cer}(C) = 0 \in \mathrm{CH}_1(J)_{\mathbb{Q}}}_{\Sigma^0_1}\Big).$$
   - Because $(\Pi^0_1 \to \Sigma^0_1) \equiv (\Sigma^0_1 \lor \Sigma^0_1) \equiv \Sigma^0_1$, the universal statement **`BB-AJ(Ceresa)` is $\Pi^0_2$** (matching our general classification in `w_l4_beauville_voisin_cobordism_bloch_beilinson.md`, where `BB-AJ` for $1 < p < \dim X$ does *not* collapse to $\Pi^0_1$ on its own, though here the single-cycle specialization has a $\Pi^0_1$ antecedent rather than $\Sigma^0_2$ because the cycle $\mathrm{Cer}(C)$ is already homologically trivial!).
   - **Algorithmic Payoff:** Assuming `BB-AJ(Ceresa)`, `CERESA-TORSION` is **$\Delta^0_1$ (Turing decidable)** by dovetailing:
     - *Thread A ($\Sigma^0_1$):* search for a rational equivalence $N \cdot (C - C^-) = \sum \mathrm{div}(f_i)$ over $\overline{\mathbb{Q}}$;
     - *Thread B ($\Sigma^0_1$):* compute the Weil-purity torsion bound $v_\ell$ and search for $\ell, m$ with $\ell^{v_\ell}\kappa_\ell(C) \not\equiv 0 \pmod{\ell^m}$.
   - **Unconditional $\Delta^0_1$ Island:** On **bielliptic Picard curves** $C_t: y^3 = x^4 + 2tx^2 + 1$ ($t \in \overline{\mathbb{Q}}$), **Laga–Shnidman** (`arXiv:2312.12965`) bypass `BB-AJ` completely and make `CERESA-TORSION` **unconditionally decidable ($\Delta^0_1$, in fact polynomial-time/finite-list over $\mathbb{Q}$)** by reducing it to whether $Q_t = (\sqrt[3]{t^2-1}, t)$ is a torsion point on $y^2 = x^3 + 1$!

| Problem / Conjecture | Unconditional Complexity | Conditional on `BB-AJ(Ceresa)` | Key Mechanism |
|---|---|---|---|
| `CERESA-TORSION` ($C/\overline{\mathbb{Q}}$, general $g \ge 3$) | $\Sigma^0_1$ (positive witness); $\Sigma^0_1$ sufficient *non-torsion* test via $\mathrm{AJ}_\ell \neq 0$ | **$\Delta^0_1$ (Decidable)** | Dovetail Chow rational-equivalence search + Deligne-purity-bounded Hain–Matsumoto $\kappa_\ell \bmod \ell^m$. |
| `CERESA-TORSION` on bielliptic Picard curves $C_t$ | **$\Delta^0_1$ (Unconditionally Decidable)** | $\Delta^0_1$ | Laga–Shnidman (`arXiv:2312.12965`): torsion $\iff Q_t \in E(\overline{\mathbb{Q}})_{\mathrm{tors}}$. |
| `BB-AJ(Ceresa)` ($\forall C/\overline{\mathbb{Q}}$) | $\Pi^0_2$ sentence | — | $\forall C\,(\Pi^0_1 \to \Sigma^0_1) \equiv \Pi^0_2$; strictly stronger than $\Pi^0_1$ unless an effective height/degree bound on rational equivalences exists. |

---

## 3. Concrete Crossover Proposals (Actionable Next Steps)

### Proposal 1: Kerr–Tayou's Prym–Ceresa Normal Function on $\mathcal{R}_4^3$ as a Live Probe of $A_6$ and $\mathrm{DCH}^3(A_6)$
- **Source anchor:** **Kerr–Tayou** (`arXiv:2406.19366`) + `w_l4_beauville_voisin_cobordism_bloch_beilinson.md`.
- **Construction:** Over Faber's moduli space $\mathcal{R}_4^3$ of $3:1$ étale covers $\tilde{C} \to C$ ($g(C)=4$, $g(\tilde{C})=10$), the Prym variety $A_\Phi = J(\tilde{C})/J(C)$ is a **6-dimensional abelian variety of Weil type for $\mathbb{Q}(\sqrt{-3})$** — the exact ambient class of our $A_6$! Projecting $\mathrm{Cer}(\tilde{C})$ yields the Prym–Ceresa 1-cycle $\mathrm{Cer}_{\mathrm{Prym}}(\tilde{C}/C) \in \mathrm{CH}_1(A_\Phi)_{(1)}$ and its normal function $\nu_{\mathrm{Prym\text{-}Cer}}$.
- **Actionable task:** Compute the Pontryagin product / intersection pairing between O'Sullivan's canonical Weil-class lift $\widetilde{w} \in \mathrm{DCH}^3(A_6) \subseteq \mathrm{CH}^3_{(0)}(A_6)$ and $\mathrm{Cer}_{\mathrm{Prym}}(\tilde{C}/C) \in \mathrm{CH}^5_{(1)}(A_6)$ (or its Fourier dual in $\mathrm{CH}^1_{(1)}(A_6)$ / $\mathrm{CH}^2_{(1)}(A_6)$). Because $\mathrm{DCH}^*(A_6)$ is closed under both intersection and Pontryagin product, any non-vanishing of $\nu_{\mathrm{Prym\text{-}Cer}}$ certifies a non-$\mathrm{DCH}$ 1-cycle on $A_6$, while locating **torsion points** of $\nu_{\mathrm{Prym\text{-}Cer}}$ in $\mathcal{R}_4^3$ produces explicit $A_6$ testbeds where the primary $s=1$ obstruction vanishes.

### Proposal 2: Prym–Ceresa Families in the Fibers of $\mathcal{P}_5 \twoheadrightarrow \mathcal{A}_4$ (Bridge to Slot 2 `r10_a2` & Voisin `arXiv:2607.07053`)
- **Source anchor:** **Slot 2 (`r10_a2`)**, **Voisin** (`arXiv:2607.07053`), **Gao–Zhang** (`arXiv:2601.11805`), **Hain** (`arXiv:2408.07809`).
- **Construction:** The dominant Prym map $\mathcal{P}_5: \mathcal{R}_5 \twoheadrightarrow \mathcal{A}_4$ has $4$-dimensional fibers (linked by Donagi's tetragonal construction). For any fixed $A_4 \in \mathcal{A}_4$ (e.g., a genus-4 Jacobian or a 4-dimensional Weil-type ppav), varying the $2:1$ étale cover $(\tilde{C} \to C) \in \mathcal{P}_5^{-1}(A_4)$ ($g(C)=5$, $g(\tilde{C})=9$) pushes forward $\mathrm{Cer}(\tilde{C})$ to a **$4$-parameter family of homologically trivial 1-cycles** $\pi_* \mathrm{Cer}(\tilde{C}) \in \mathrm{CH}_1(A_4)_{(1)}$ on the *fixed* abelian fourfold $A_4$.
- **Actionable task:** Apply **Gao–Zhang's Betti-rank formula** (`arXiv:2601.11805`) to the restriction of the Prym–Ceresa normal function to a fiber $\mathcal{P}_5^{-1}(A_4)$ (which is a constant VHS!). Since the VHS is trivial along the fiber, the Betti rank measures the dimension of the image of $\mathcal{P}_5^{-1}(A_4)$ inside the intermediate Jacobian $J_1(A_4)$ — directly testing whether Prym–Ceresa cycles sweep out nontrivial Abel–Jacobi / Griffiths classes on $A_4$ and how they interact with Voisin's Pirola-conjecture locus.

### Proposal 3: Graded $\mu_3$/$\mu_4$-Symmetric Curve Testbed for $\mathrm{Cer}(C) = 0$ vs. $[C] \in \mathrm{DCH}_1(J)$
- **Source anchor:** **Laga–Shnidman** (`arXiv:2312.12965`, `arXiv:2406.03891`), **Lilienfeldt–Shnidman** (`arXiv:2112.00520`), **Eskandari–Nemoto** (`arXiv:2508.06008`), **Qiu–Zhang** (`arXiv:2209.09736`).
- **Construction:** Assemble a curated benchmark of $\mu_3$- and $\mu_4$-symmetric curves whose Jacobians host Weil-type factors and whose Ceresa status is known:
  1. **Torsion-Ceresa ($\mathrm{Cer} = 0$ in $\mathrm{CH}_1$):** bielliptic Picard curves $y^3 = x^4 + 2tx^2 + 1$ at torsion parameters $Q_t \in E(\overline{\mathbb{Q}})_{\mathrm{tors}}$; Asakura–Otsubo hypergeometric family $X_{3,\lambda}$; genus-4 cyclic Fermat quotient $y^3 = x^5 + 1$ (torsion $\ell$-adic class, test for Chow vanishing).
  2. **Griffiths-torsion / Chow-nontorsion contrast:** generic Picard curves $y^3 = x^4 + ax^2 + bx + c$ (always torsion in $\mathrm{Griff}_1(J)$, non-torsion in $\mathrm{CH}_1(J)$ away from the torsion locus by Laga–Shnidman `arXiv:2406.03891`).
  3. **Infinite-order Ceresa:** Fermat curves $x^p + y^p = z^p$ ($p > 7$, Eskandari–Murty) and non-hyperelliptic $X_0(p)$ (Lupoian–Rawson `arXiv:2501.14060`).
- **Actionable task:** On the torsion-Ceresa curves of genus $g \ge 4$ (e.g., $y^3 = x^5 + 1$), test whether the **even** Beauville component $[C]_{(2)} \in \mathrm{CH}^{g-1}_{(2)}(J)$ vanishes — cleanly separating `Cer(C) = 0` from the stronger O'Sullivan condition `[C] \in DCH_1(J)`.

### Proposal 4: Formalizing the $\Pi^0_2$ Complexity of `BB-AJ(Ceresa)` and Effective $\ell$-adic Johnson Certificates
- **Source anchor:** **Hain–Matsumoto** (`arXiv:math/0306037`), **Bisogno–Li–Litt–Srinivasan** (`arXiv:2004.06146`), **Corey–Ellenberg–Li** (`arXiv:2009.10824`), **Gao–Zhang** (`arXiv:2407.01304`).
- **Actionable task:** Write a self-contained reverse-mathematics / computability note proving the exact classification in Section 2.2:
  1. `CERESA-TORSION` $\in \Sigma^0_1$ unconditionally;
  2. `AJ_l(Cer) != 0` $\in \Sigma^0_1$ via the Deligne-purity bound $v_\ell(\det(1 - \mathrm{Frob}_{\mathfrak{p}} \mid P^3(J)(2)))$;
  3. `BB-AJ(Ceresa)` is $\Pi^0_2$ and implies `CERESA-TORSION` $\in \Delta^0_1$;
  4. Compare with **Gao–Zhang's Northcott height property** (`arXiv:2407.01304`): on the Zariski-open locus where $\langle \mathrm{Cer}(C), \mathrm{Cer}(C) \rangle_{\mathrm{BB}} \ge c_1 h(C) - c_2$, effective height lower bounds give a *third*, purely Archimedean/Arakelov $\Sigma^0_1$ non-torsion certificate!
