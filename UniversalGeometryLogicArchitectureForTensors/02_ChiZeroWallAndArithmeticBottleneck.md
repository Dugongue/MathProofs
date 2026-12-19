# Why Hardness Hits the Same Walls: The $\chi = 0$ Genus-One Bottleneck, Refutation of the Naive Sign Law, and the Two-Wall Classification

## Abstract

We investigate why algebraic, geometric, and Diophantine decision problems repeatedly encounter the same structural barriers, testing the proposed universality law that *"arithmetically, the undecided boundary sits on the $\chi = 0$ (genus-one, tame) wall, with $\chi > 0$ finite or decidable, $\chi = 0$ open, and $\chi < 0$ wild or undecidable."*

1. **Refutation of the Naive Universal $\chi = 0$ Law & Repaired Wall Theorems (§1–§2).** We prove that the naive colouring $(\text{decidable}, \text{open}, \text{undecidable})$ is **FALSE** as a universal law: no single chart over closed 2-orbifolds realises it (Theorem 1.2). For any commensurability- or quasi-isometry-invariant problem on closed 2-orbifolds, walls are *forced* onto the sign changes of $\chi$ because $\pi_1^{\mathrm{orb}}(\mathcal{O})$ falls into exactly three commensurability classes (Theorem 1.1: selection-bias obstruction). On curves and generalised Fermat equations over $\mathbb{Q}$, the open set is hypothesis-relative: $\{\chi \le 0\}$ unconditionally, $\{\chi = 0\}$ under Effective Mordell (EM), $\{\chi < 0\}$ under finiteness of $\Sha$ (SF), and $\emptyset$ under $\mathrm{EM} + \mathrm{SF}$ (Theorem 1.3). Curve-free families—Hilbert's tenth problem by $(n, d)$, right-angled Artin group (RAAG) subgroup membership, braid groups, $H$-colouring, and $C^*(\mathbb{Z}^r)$—place their frontiers off $\chi = 0$ or invert the sign law outright (Theorem 1.4). Across roughly 95 open frontier cells, only 6 lie on $\chi = 0$ or $K + D = 0$, all reducing to two mechanisms (genus-one Mordell–Weil ranks and integral points on log Calabi–Yau surfaces; Proposition 1.5). We then prove the **Repaired $\chi = 0$ Wall Theorems** that *do* hold rigorously: (A) the orbifold/weighted-projective-line trichotomy for representation type, module-theory decidability, and rational-point finiteness (Theorem 2.1); (B) the Euler-form trichotomy for **balanced** tensor shapes, incorporating the odd-twisted cycle scope repair (Proposition 2.2, Theorem 2.3); and (C) a linear-size, isomorphism-reflecting projection from $d$-tensors to 3-tensor systems attaining the Grochow–Qiao parameter bound with leading constant $1$ for $d \ge 5$ (Theorem 2.5, Corollary 2.6).

2. **Determinantal Curves & the $3 \times 3 \times 3$ Rank-4 Arithmetic Wall (§3).** For concise $n \times n \times 3$ tensors $T$ with smooth determinantal curve $C_T = \{\det T(x) = 0\} \subset \mathbb{P}^2$, we have $g(C_T) = (n-1)(n-2)/2$ and $\chi(C_T) = 3n - n^2$, shifting sign across $n = 2$ ($\chi = +2$), $n = 3$ ($\chi = 0$), and $n \ge 4$ ($\chi \le -4$). At $n = 3$, we prove the exact Mordell–Weil criterion (Theorem 3.3): $\mathrm{rank}_K(T) \le 4$ iff $2L_T = 0$, $C_T(K) \neq \emptyset$, and $|E(K)| \ge 8$ (or $E(K) \cong \mathbb{Z}/6$ and $\bar{h} = 0$). Consequences include: (i) the **smallest-format Hasse failure for tensor rank**, an explicit $3 \times 3 \times 3$ tensor $T_1$ with seven $\pm 1$ entries ($C_{T_1}: y^2 = x^3 - x$) having $\mathrm{rank}_{\mathbb{Q}}(T_1) = 5$ and $\mathrm{rank}_K(T_1) = 4$ over $\mathbb{R}$, every $\mathbb{Q}_p$, $\mathbb{Q}(i)$, and $\mathbb{C}$ (Theorem 3.5); (ii) an explicit Mordell–Weil family $E \mapsto T_{a,\lambda}$ showing that deciding $\mathrm{rank}_{\mathbb{Q}} \le 4$ is at least as hard as Mordell–Weil rank positivity (Theorem 3.6); (iii) an inscribed $(n+1)$-lateral theorem for general $n$ showing that general-position rank $\le n+1$ is decidable for $n \le 2$, $\ge$ Mordell–Weil hard at $n = 3$, and decidable under EM for $n \ge 4$ (Theorem 3.7). We align this boundary with Quadratic Systems, where `QS(3)` is unconditionally decidable while `QS(4)` hits the exact same genus-one / log-CY wall.

3. **Non-Commensurability-Invariant $\chi$-Axes & the Two-Wall Classification (§4).** We analyse the $n \times n \times 3$ determinantal axis as a canonical non-commensurability-invariant $\chi$-chart and prove why even breaking commensurability invariance fails to produce $(\text{dec}, \text{open}, \text{undec})$ (Proposition 4.1). Synthesising our results with sharp rigidity of random alternating matrix spaces at $m = 3$ (`[MathProofs: RandomAlternatingSpacesAreRigidFromDimensionThree]`), GI-completeness of acyclic quiver mutation (`[MathProofs: MutationEquivalenceOfAcyclicQuiversIsGIComplete]`), coherent Artin group subgroup membership (`[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`), undecidability of arithmeticity in $\mathrm{SL}_d(\mathbb{Z})$ for $d \ge 4$ (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`), and concurrence-degree walls (`[Hexagon 2612.00860]`, `[MathProofs: ConcurrenceDegreeMasterTheorem]`), we establish the **Two-Wall Classification Theorem** (Theorem 4.2): algebraic hardness walls split cleanly into **Wall A (the Order-3 / Dimension-3 Expressivity & Rigidity Wall)** and **Wall B (the $\chi = 0$ Genus-One / Log-CY Arithmetic Wall)**, alongside an orthogonal group-theoretic **Coherence / $F_2 \times F_2$ Wall**.

---

## Master Status Table

| # | Result | Status |
|---|---|---|
| Naive Law | Universal colouring $(\chi > 0\text{ dec},\ \chi = 0\text{ open},\ \chi < 0\text{ undec})$ | **FALSE** (Theorems 1.2, 1.3, 1.4) |
| Thm 1.1 | Closed 2-orbifold groups form 3 commensurability/QI classes indexed by $\mathrm{sign}(\chi)$ | **PROVED** (**ALREADY KNOWN** in substance) |
| Thm 1.2 | Nine-chart colour table on closed 2-orbifolds; none realises $(\text{dec}, \text{open}, \text{undec})$ | **PROVED MODULO** cited chart theorems |
| Thm 1.3 | Hypothesis-relative arithmetic zero law over $\mathbb{Q}$ and $\mathbb{C}(t)$ | **PROVED MODULO** classical results & named hypotheses (EM, SF, Effective Siegel) |
| Thm 1.4 | Curve-free counterexamples ($H10(n,d)$, RAAGs, braids, $H$-colouring, $C^*(\mathbb{Z}^r)$) | **PROVED MODULO** MRDP, Jones, Bhargava–Burungale, Mikhailova, Hell–Nešetřil, `[Hexagon 2612.00860]` |
| Prop 1.5 | Frontier census (~95 open cells: 6 ON $\chi=0$/log-CY, 9 OFF, ~80 N/A) | **PROVED** (as census of listed frontier) |
| Thm 2.1 | Repaired Wall Theorem (A): weighted projective lines & 2-orbifolds | **PROVED MODULO** Geigle–Lenzing, Gregory–Prest–Geisler, Faltings, Beukers (**ALREADY KNOWN**) |
| Prop 2.2 | Odd-twisted cycle $C_m$: $q(\delta) = 0$, $\le 2^m$ orbits at $\delta$, continuous modulus at $2\delta$ | **PROVED** |
| Thm 2.3 | Repaired Wall Theorem (B): Euler-form trichotomy for balanced shapes & order-$\ge 3$ wildness | **PROVED** (classical quivers **ALREADY KNOWN**; unbalanced $\lambda_{\max} \ge 2$ modulo Sergeichuk **OPEN**) |
| Rem 2.4 | Euler-form wall data cannot determine bilinear-system threshold $\beta^*(\mathbb{Z})$ | **PROVED (OBSTRUCTION)** |
| Thm 2.5 | Linear-size, isomorphism-reflecting projection from $d$-tensors to order-3 shapes $H'_d$ | **PROVED** |
| Cor 2.6 | Grochow–Qiao parameter bound attained with constant $1$ ($d \ge 5$) for 3-tensor systems | **PROVED** (single-tensor partition removal **OPEN**) |
| Lem 3.1–3.2 | Smooth $3 \times 3 \times 3$ rank-4 decomposition $\implies$ inscribed complete quadrilateral & $2L_T = 0$ | **PROVED** |
| Thm 3.3 | Exact criterion: $\mathrm{rank}_K(T) \le 4 \iff 2L_T = 0,\ C_T(K) \neq \emptyset,\ |E(K)| \ge 8$ (or $\mathbb{Z}/6, \bar{h}=0$) | $\Rightarrow$ **PROVED**; $\Leftarrow$ **PROVED MODULO** Ishitsuka Thm 5.2 |
| Cor 3.4 | Over $\overline{K}$ ($\mathrm{char}\neq 2$), smooth locus has $\mathrm{brank} \le 4 \iff \mathrm{rank} = 4 \iff 2L_T = 0$ | **PROVED MODULO** Ishitsuka Thm 5.2 (classical over $\overline{K}$: Beauville) |
| Thm 3.5 | Smallest-format Hasse failure: $3 \times 3 \times 3$ tensor $T_1$ ($\mathrm{rank}_{\mathbb{Q}} = 5$, $\mathrm{rank}_v = 4$ everywhere) | $\mathrm{rank}_{\mathbb{Q}} = 5$ **PROVED**; local ranks **PROVED MODULO** Ishitsuka Thm 5.2; format minimality **PROVED MODULO** `[MathProofs: TensorLocalGlobalAndPadicClosures]` |
| Thm 3.6 | Explicit Mordell–Weil family $T_{a,\lambda}$: $\mathrm{rank}_{\mathbb{Q}} \le 4$ is $\ge$ rank positivity & $\le_T \mathrm{RANK}$ | **PROVED MODULO** Ishitsuka Thm 5.2 & `[Hexagon 2612.00860]` Thm 3.3 |
| Thm 3.7 | Determinantal wall transfer for $n \times n \times 3$: inscribed $(n+1)$-laterals & GP-rank $\le n+1$ | **PROVED** ($n \ge 4$ relative to $C_T(K)$ oracle; $n=3$ via Thm 3.6) |
| Prop 4.1 | Commensurability-invariance obstruction & why $n \times n \times 3$ avoids $(\text{dec}, \text{open}, \text{undec})$ | **PROVED** (and **OBSTRUCTION** for general charts) |
| Thm 4.2 | Two-Wall Classification Theorem (Wall A: Order-3/Dim-3 vs. Wall B: $\chi = 0$/Log-CY; + Coherence) | **PROVED** (as structural classification of surveyed families) |

**Named arithmetic hypotheses.**
- **EM (Effective Mordell):** Effective height bounds (hence an algorithm listing $C(\mathbb{Q})$) for smooth projective curves $C/\mathbb{Q}$ of genus $g \ge 2$ (e.g., via an effective $abc$ inequality over $\mathbb{Q}$).
- **SF (Sha Finiteness):** For every elliptic curve $E/\mathbb{Q}$, the $p$-primary part $\Sha(E/\mathbb{Q})[p^\infty]$ is finite for some (or every) prime $p$.
- **Effective Siegel:** Computable height bounds for integral points on affine curves of genus $g \ge 2$.

---

## 1. Definitions of $\chi$ and Exact Refutation of the Naive $\chi = 0$ Law

### 1.1 Definitions of $\chi$ Across Families

To test any sign law across mathematics, we fix the standard Euler-characteristic invariant in each setting:

1. **Closed 2-orbifolds and weighted projective lines.** For a closed 2-orbifold $\mathcal{O}$ of underlying genus $g$ with cone points of orders $p_1, \dots, p_t$ (or weighted projective line $\mathbb{X}(p_1, \dots, p_t)$ at $g = 0$):
   $$\chi(\mathcal{O}) = 2 - 2g - \sum_{i=1}^t \left(1 - \frac{1}{p_i}\right).$$
2. **Generalised Fermat equations** $Ax^p + By^q = Cz^r$: associated to the orbifold $\mathbb{P}^1(p, q, r)$, with $\chi = \frac{1}{p} + \frac{1}{q} + \frac{1}{r} - 1$.
3. **Algebraic curves.** Smooth projective curve of genus $g$: $\chi = 2 - 2g$. Smooth affine curve with $s$ places at infinity: $\chi^\circ = 2 - 2g - s$.
4. **Quivers and tensor shapes.** For a shape $H = (V, E, \sigma)$ (finite hypergraph with vertex set $V$ and hyperedges $e \in E$ carrying variance signs), the **Euler polynomial** on dimension vectors $\mathbf{n} \in \mathbb{N}^V$ is
   $$q_H(\mathbf{n}) = \sum_{v \in V} n_v^2 - \sum_{e \in E} \prod_{v \in e} n_v.$$
   We write $\chi_H \in \{+, 0, -\}$ according as $q_H$ is strictly positive on $\mathbb{N}^V \setminus \{0\}$, positive semidefinite with a nontrivial zero, or takes a negative value on $\mathbb{N}^V \setminus \{0\}$. For the $m$-Kronecker quiver, $q_m(a, b) = a^2 + b^2 - mab$ has sign $+$ ($m=1$), $0$ ($m=2$), $-$ ($m \ge 3$).
5. **Determinantal curves of $n \times n \times 3$ tensors.** For concise $T \in K^3 \otimes K^n \otimes K^n$, $T(x) = x_1 T_1 + x_2 T_2 + x_3 T_3$, and $C_T = \{\det T(x) = 0\} \subset \mathbb{P}^2$. When $C_T$ is smooth, its genus is $g = (n-1)(n-2)/2$, so
   $$\chi(C_T) = 2 - 2g = 3n - n^2$$
   which is $+2 > 0$ for $n = 2$, $0$ for $n = 3$, and $\le -4 < 0$ for $n \ge 4$.
6. **Hypersurfaces.** For smooth $X \subset \mathbb{P}^N$ of degree $d$, $\omega_X = \mathcal{O}_X(d - N - 1)$ (Fano $d < N+1$, Calabi–Yau $d = N+1$, general type $d > N+1$). For an affine hypersurface in $\mathbb{A}^n$ of degree $d$ with boundary hyperplane $D$, $K + D = (d - n)H$, governed by the log-canonical degree $d - n$.
7. **Graphs and groups.** For a finite graph $H$, $\chi(H) = |V| - |E|$. For groups of finite homological type, Wall's Euler characteristic; in particular, for a right-angled Artin group $A_\Gamma$ on a finite graph $\Gamma$, $\chi(A_\Gamma) = \sum_{\text{cliques }\sigma \subseteq \Gamma} (-1)^{|\sigma|}$ (including $\sigma = \emptyset$).

### 1.2 Commensurability-Invariance Selection Bias

**Theorem 1.1 (Three-Class Collapse of Closed 2-Orbifold Groups — PROVED; ALREADY KNOWN in substance).**
*Let $\mathcal{O}$ be a closed (compact, boundaryless) 2-orbifold and $\Gamma = \pi_1^{\mathrm{orb}}(\mathcal{O})$.*
*(a) $\chi(\mathcal{O}) > 0 \iff \Gamma$ is finite; $\chi(\mathcal{O}) = 0 \iff \Gamma$ is virtually $\mathbb{Z}^2$; $\chi(\mathcal{O}) < 0 \iff \Gamma$ is commensurable with $\pi_1(\Sigma_2)$ (the fundamental group of a closed orientable surface of genus $2$).*
*(b) Any two groups in the same sign stratum are commensurable, and groups in different sign strata are not quasi-isometric.*
*(c) Consequently, every property of finitely generated groups invariant under commensurability (or under quasi-isometry among finitely presented groups) is constant on each of $\{\chi > 0\}$, $\{\chi = 0\}$, $\{\chi < 0\}$.*

*Proof.*
(a) Bad closed 2-orbifolds (teardrop and spindle with unequal cone orders) have $\chi > 0$ and finite cyclic $\pi_1^{\mathrm{orb}}$. By Thurston's orbifold uniformisation theorem (see Scott, *The geometries of 3-manifolds*), every good closed 2-orbifold is a quotient of $S^2$, $\mathbb{E}^2$, or $\mathbb{H}^2$ by a discrete cocompact isometry group $\Gamma$ according as $\chi > 0$, $\chi = 0$, or $\chi < 0$.
- If $\chi > 0$, $\Gamma \subset \mathrm{Isom}(S^2) = O(3)$ is discrete in a compact group, hence finite.
- If $\chi = 0$, $\Gamma \subset \mathrm{Isom}(\mathbb{E}^2)$ is a 2-dimensional crystallographic group, hence contains a lattice $\mathbb{Z}^2$ of finite index by Bieberbach's theorem.
- If $\chi < 0$, $\Gamma \subset \mathrm{Isom}(\mathbb{H}^2)$ is a cocompact Fuchsian group; by Selberg's lemma it contains a torsion-free subgroup of finite index, which is the fundamental group $\pi_1(\Sigma_h)$ of a closed surface of genus $h \ge 2$ (passing to the orientation-preserving index-2 subgroup if non-orientable).

(b) All finite groups are commensurable with $\{1\}$, and all virtually-$\mathbb{Z}^2$ groups with $\mathbb{Z}^2$. For $h \ge 2$, an unramified degree-$(h-1)$ cover of $\Sigma_2$ has Euler characteristic $(h-1)(-2) = 2 - 2h$, hence is $\Sigma_h$; thus $\pi_1(\Sigma_h)$ embeds as an index-$(h-1)$ subgroup of $\pi_1(\Sigma_2)$, so all $\chi < 0$ orbifold groups are commensurable. The three strata are separated up to quasi-isometry by their volume growth: bounded ($\chi > 0$), quadratic ($\chi = 0$), and exponential ($\chi < 0$).

(c) Immediate from (a) and (b). $\blacksquare$

**Consequence (Selection Bias).** Any chart indexed by closed 2-orbifolds whose decision problem is commensurability- or QI-invariant can take *at most three values*, and any transition between values is *forced* onto the sign changes of $\chi$. Observing a wall at $\chi = 0$ in such a chart reflects the geometry of the index set, not a universal law of hardness. Only the *colouring* of the three strata carries mathematical content.

### 1.3 Nine Charts Over One Orbifold Family: Refutation of the Naive Colouring

**Theorem 1.2 (Nine-Chart Colouring Impossibility — PROVED MODULO cited chart theorems).**
*Consider the nine standard problems over the closed 2-orbifold family $\mathcal{O}$ (with $\Gamma = \pi_1^{\mathrm{orb}}(\mathcal{O})$ and weighted projective line $\mathbb{X}$):*

| Chart | $\chi > 0$ | $\chi = 0$ | $\chi < 0$ | Source |
|---|---|---|---|---|
| **C1.** Representation type of $\mathrm{coh}\,\mathbb{X}$ | tame domestic | tame tubular | wild | Geigle–Lenzing; Lenzing (2016) |
| **C2.** $\mathrm{Th}(\Lambda\text{-Mod})$, $\Lambda$ concealed canonical | decidable | decidable | undecidable | Gregory (2016, Cor. 9.3) |
| **C3.** $\mathrm{Th}$ of modules over star quiver $S_{g;\mathbf{p}}$ | decidable | decidable | undecidable | Prest, Geisler, Baur |
| **C4.** $\mathbb{C}[\Gamma]$-modules | finite | not tame | not tame | `[MathProofs: EulerFormPhaseLawSignAndZeroSet]` |
| **C5.** Domino problem on $\Gamma$ | decidable | undecidable | undecidable | Berger; Aubrun–Barbieri–Moutot; Cohen |
| **C6.** Growth / amenability of $\Gamma$ | finite | polynomial, amenable | exponential, non-amenable | Theorem 1.1 |
| **C7.** Rational points: finiteness | none or $\infty$ | Mordell–Weil | finite | Beukers; Faltings; Darmon–Granville |
| **C8.** Rational points: decidability (unconditional) | decidable | open | open | Theorem 1.3 |
| **C9.** Rational points: decidability (under EM) | decidable | open | decidable | Theorem 1.3; Darmon–Granville + $abc$ |

*Then: (a) every row is constant on each sign stratum; (b) **no single row** realises the proposed colouring $(\text{decidable/finite},\ \text{open},\ \text{undecidable/wild})$; (c) the naive universal $\chi = 0$ law is **FALSE**, arising from conflating the outer columns of C2/C3 with the middle column of C9.*

*Proof.* Each cell is established by the cited theorem. For C5: the domino problem is decidable on finite groups by finite enumeration, undecidable on $\mathbb{Z}^2$ by Berger's theorem, and undecidable on closed hyperbolic surface groups $\pi_1(\Sigma_h)$ ($h \ge 2$) by Aubrun–Barbieri–Moutot; since decidability of the domino problem is a quasi-isometry invariant among finitely presented groups (D. B. Cohen, *Adv. Math.* 2017), Theorem 1.1 extends it uniformly to all $\chi = 0$ and $\chi < 0$ orbifold groups. Claims (b) and (c) follow directly by inspecting the table. $\blacksquare$

### 1.4 The Arithmetic Zero Law Is Hypothesis-Relative

**Theorem 1.3 (Hypothesis-Relative Arithmetic Zero Law — PROVED MODULO classical results and named hypotheses).**
*(a) **Rational points on smooth projective curves over $\mathbb{Q}$.** Genus $0$ ($\chi = 2$) is unconditionally decidable (Hasse–Minkowski). Genus $1$ ($\chi = 0$) is unconditionally Turing-equivalent to computing Mordell–Weil ranks (`[Hexagon 2612.00860]`, Thm 3.3) and is decidable under SF. Genus $g \ge 2$ ($\chi < 0$) is decidable under EM. Hence the open set is:*
- *$\{\chi \le 0\}$ unconditionally,*
- *$\{\chi = 0\}$ under EM alone,*
- *$\{\chi < 0\}$ under SF alone,*
- *$\emptyset$ under $\mathrm{EM} + \mathrm{SF}$.*

*(b) **Generalised Fermat equations** $Ax^p + By^q = Cz^r$ (primitive solutions, input $A, B, C$). For $\chi > 0$, decidable unconditionally (Beukers 1998: finitely many explicit parametrisations). For $\chi = 0$, the instances reduce to rational points on genus-one curves, decidable under SF. For $\chi < 0$, decidable under effective $abc$ over $\mathbb{Q}$ (Darmon–Granville made effective) and unconditionally open.*

*(c) **Integral points on affine curves** $(g, s)$. Unconditionally decidable for $g = 0$ (Baker; Pell-type for $s \le 2$) and $g = 1$ (Baker–Coates). Decidable for $g \ge 2$ under Effective Siegel. Thus the unconditional open set is $\{g \ge 2\} = \{\chi(\text{compact}) < 0\}$, strictly off $\chi = 0$.*

*(d) **Over $\mathbb{C}(t)$.** Genus $0$ always has points (Tsen's theorem). Genus $g \ge 2$ is unconditionally decidable: heights of $\mathbb{C}(t)$-points on non-isotrivial curves are effectively bounded (Szpiro, Kim), and isotrivial curves are handled by de Franchis finiteness. Genus $1$ is decidable on explicit loci (`[MathProofs: UnconditionalGenusOneDecidabilityOverCt]`) and in general Turing-equivalent to computable Picard-number bounds. Thus over $\mathbb{C}(t)$ the open set is contained in $\chi = 0$ with no arithmetic hypotheses.*

*Proof of the SF clause in (a).* Let $C/\mathbb{Q}$ be a smooth genus-one curve with Jacobian $E = \mathrm{Jac}(C)$ and period $n \ge 1$. Local solubility over $\mathbb{R}$ and all $\mathbb{Q}_p$ is decidable (by Hensel's lemma and Weil bounds); if $C$ fails local solubility, output NO. Otherwise $C$ defines a class $\xi \in \Sha(E/\mathbb{Q})[n]$. Run two procedures in parallel:
1. Enumerate $\mathbb{P}^N(\mathbb{Q})$ searching for a rational point on $C$.
2. For each prime $p \mid n$ and $k = 1, 2, \dots$, compute the $p^k$-Selmer group $\mathrm{Sel}^{(p^k)}(E/\mathbb{Q})$ and test whether $\xi$ lifts to an element of $\Sha(E)[p^\infty]$ divisible by $p^k$.

If $C(\mathbb{Q}) \neq \emptyset$, procedure (1) halts. If $C(\mathbb{Q}) = \emptyset$, then $\xi \neq 0$, so its $p$-primary component $\xi_p \neq 0$ for some $p \mid n$. Assuming SF ($\Sha(E)[p^\infty]$ finite), the alternating Cassels–Tate pairing on $\Sha(E)[p^\infty]$ is nondegenerate; in particular $\Sha(E)[p^\infty]$ has no nontrivial divisible elements, so $\xi_p$ fails to lift at some finite level $p^k$, and procedure (2) halts and certifies $C(\mathbb{Q}) = \emptyset$. $\blacksquare$

**Remark.** Even under EM, $\chi = 0$ is *not* an undecidability wall: proving undecidability of rational points on genus-one curves over $\mathbb{Q}$ would refute SF (`[Hexagon 2612.00860]`, Thm 3.5(c)).

### 1.5 Curve-Free Charts: Frontiers Off $\chi = 0$ and Sign Inversions

**Theorem 1.4 (Curve-Free Counterexamples — PROVED MODULO cited results).**
*(a) **$H10$ by (unknowns $n$, degree $d$).** Let $H10_R(n, d)$ be the solvability problem over $R \in \{\mathbb{Z}, \mathbb{Q}\}$ for a single polynomial in $n$ unknowns of total degree $\le d$. There exist constants $n_0$ (one may take $n_0 = 58$) and $n_1$ such that $H10_{\mathbb{Z}}(n, d)$ is undecidable for all $n \ge n_0, d \ge 4$ and $H10_{\mathbb{Q}}(n, d)$ is undecidable for all $n \ge n_1$ and all $d \in \{4\} \cup [6, \infty)$. Hence undecidable cells occur at every sign of the log-canonical degree $d - n < 0$ (log Fano), $d - n = 0$ (log CY), and $d - n > 0$ (log general type).*
*(b) **RAAG subgroup membership.** Each value $\chi \in \{-1, 0, +1\}$ contains both decidable and undecidable right-angled Artin groups:*
- *Decidable: $F_2$ ($\chi = -1$), $\mathbb{Z} \times F_2$ ($\chi = 0$), $\{1\}$ ($\chi = +1$).*
- *Undecidable: $F_2^3$ ($\chi = -1$), $\mathbb{Z} \times F_2^2$ ($\chi = 0$), $F_2 \times F_2$ ($\chi = +1$).*
*In particular, $F_2$ ($\chi = -1$, decidable) and $F_2 \times F_2$ ($\chi = +1$, undecidable) directly invert the naive sign law.*
*(c) **Braid groups $B_n = \mathrm{MCG}(D_n)$.** Subgroup membership is decidable for $n \le 3$ and undecidable for $n \ge 4$. Since $\chi(D_n) = 1 - n$, the wall lies at $\chi = -2 \mid -3$, not at $0$.*
*(d) **$H$-colouring (connected loopless $H$).** $\chi(H) = 1 \implies H$ is a tree $\implies$ in $\mathrm{P}$. For every $c \le 0$, there exist both $\mathrm{P}$ and $\mathrm{NP}$-complete graphs with $\chi(H) = c$.*
*(e) **$H10$ over $C^*(\mathbb{Z}^r) = C(\mathbb{T}^r, \mathbb{C})$.** $\chi(\mathbb{T}^r) = 0$ for every $r \ge 1$, yet the problem is decidable for $r = 1$, open for $r \in \{2, 3\}$, and undecidable for $r \ge 4$ (`[Hexagon 2612.00860]`).*

*Proof.*
(a) Over $\mathbb{Z}$, Jones's universal Diophantine pair $(58, 4)$ (from MRDP) gives undecidability at $(58, 4)$. Adding dummy variables covers all $n \ge 58$. Replacing $P$ by $P \cdot (2x_1 + 1)^j$ preserves integer zeros (since $2x_1 + 1 \neq 0$ on $\mathbb{Z}$) and raises the degree to $4 + j$ for all $j \ge 0$. Over $\mathbb{Q}$, let $\varphi(t, u_1, \dots, u_m)$ be the existential definition of $\mathbb{Z}$ in $\mathbb{Q}$ (Bhargava–Burungale, arXiv:2611.16130). Substituting $\varphi$ for each of the $58$ unknowns, applying Skolem's reduction to a system of quadratic equations, and combining them as a sum of squares yields an undecidable cell $(n_1, 4)$ over $\mathbb{Q}$. Padding unknowns covers all $n \ge n_1$; multiplying $P$ by $(x_1^2 + 1)^a (x_1^3 - 2)^b$ preserves the rational zero set $\{P = 0\}$ (since neither factor vanishes on $\mathbb{Q}$) and raises the degree by $2a + 3b$, covering every $d \in \{4\} \cup [6, \infty)$. Choosing $d = 4 < n$, $d = n \ge \max(n_1, 6)$, and $d > n$ yields undecidable cells with $d - n < 0$, $d - n = 0$, and $d - n > 0$ over both $\mathbb{Z}$ and $\mathbb{Q}$.

(b) Wall's Euler characteristic is multiplicative under direct products, with $\chi(\{1\}) = 1$, $\chi(\mathbb{Z}) = 0$, and $\chi(F_2) = -1$. Thus $\chi(F_2 \times F_2) = (-1)^2 = +1$, $\chi(\mathbb{Z} \times F_2^2) = 0$, $\chi(F_2^3) = -1$. Subgroup membership is undecidable in $F_2 \times F_2$ (Mikhailova 1958), hence in every group containing it ($F_2^3$, $\mathbb{Z} \times F_2^2$). It is decidable in $F_2$ (Stallings folding) and in $\mathbb{Z} \times F_2$ (a RAAG on a chordal graph; Kapovich–Weidmann–Miasnikov, and `[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`).

(c) $B_3 = A(A_2)$ is a coherent Artin group with decidable subgroup membership; $B_4 = A(A_3)$ contains $F_2 \times F_2$ (Akimenkov), hence $B_n$ ($n \ge 4$) has undecidable subgroup membership.

(d) By Hell–Nešetřil, $H$-colouring (for loopless $H$) is in $\mathrm{P}$ iff $H$ is bipartite and $\mathrm{NP}$-complete otherwise. For $m = 2 - c \ge 2$, the complete bipartite graph $K_{2, m}$ has $\chi = (2 + m) - 2m = 2 - m = c$ and is in $\mathrm{P}$, while $K_{2, m-1}$ plus the edge between its two left vertices contains a triangle (hence $\mathrm{NP}$-complete) and has $\chi = (2 + m - 1) - (2(m-1) + 1) = 2 - m = c$.

(e) Recorded in `[Hexagon 2612.00860]`, §13.1. $\blacksquare$

### 1.6 Honest Census of the Open Frontier

**Proposition 1.5 (Census of Frontier Open Cells — PROVED as census).**
*Across approximately 95 open cells collected from the decidability frontier of `[Hexagon 2612.00860]` and 50 active packages of the MathProofs archive:*
- ***6 cells are ON $\chi = 0$ or $K + D = 0$*** *(plus one partial: $H10(\mathbb{C}(t); t)$ on its genus-one layer): `QS(4)` core $(\Gamma)$ (cones over genus-one quartics, $\equiv \mathrm{RANK}$), `QS(4)` core $(\Delta)$ (integral points on affine quartic del Pezzo surfaces, $K + D = 0$), $H_3 / R_3$ (rank positivity of $y^2 = x(x-A)(x-B)$), $\mathrm{BLIN}_3$ (sums of three cubes: log-CY cubic surfaces), plus the corresponding integer `QS(4)/QS(5)` and cubic-in-3-unknowns frontier cells. All 6 reduce to **two** mechanisms: genus-one Mordell–Weil rank and integral points on log Calabi–Yau surfaces.*
- ***9 cells are OFF zero on a $\chi$-type axis:*** *`QS(4)` core $(\Sigma)$ (effective Siegel, genus $2$–$5$, $\chi < 0$), $C^*(\mathbb{Z}^r)$ for $r \in \{2,3\}$ (degenerate $\chi \equiv 0$), Fano-range hypersurfaces $4 \le d < N$ for non-reducedness in $K_0(\mathrm{Var})$ ($K < 0$), Fano-index schemes of lines $\sum d_j \le N - 1$, surface universal isomorphism (all Kodaira dimensions), inflexible manifolds in dimension $8$–$17, 19$, tilings in $d \ge 3$, and invariant-game heap numbers.*
- ***~80 cells are N/A:*** *carrying no $\chi$-type invariant (tensor complexity exponents, coding rates, group rigidity thresholds, incidence concurrence, matrix completion inner dimension, Beatty fragments, etc.).*

*By contrast, the **order-3 wall ($2 \mid 3$)** recurs across at least six independent frontier rows: left unknowns in $\mathrm{BLIN}$ ($2 \mid 3$), product equations $H_n$ ($2 \mid 3$), incidence point-degree ($2 \mid 3$), inner dimension of integer matrix completion ($2 \mid 3$), rational rank of pairing values ($\le 1$ in $\mathrm{P}$, $2$ $\mathrm{NP}$-complete, $\ge 3$ c.e.-complete), and tensor order for isomorphism complexity (matrices $\mid$ 3-tensors).*

---

## 2. The Repaired $\chi = 0$ Wall Theorems & Linear-Size Reduction to 3-Tensor Systems

Having refuted the naive universal colouring, we now prove the exact structural theorems governed by $\chi$ and the Euler quadratic form $q_H$ that *do* hold rigorously.

### 2.1 Repaired Wall Theorem (A): Weighted Projective Lines and 2-Orbifolds

**Theorem 2.1 (Orbifold Trichotomy — PROVED MODULO cited results; ALREADY KNOWN).**
*Let $\mathbb{X} = \mathbb{X}(p_1, \dots, p_t)$ be a weighted projective line (orbifold $\mathbb{P}^1(p_1, \dots, p_t)$) with Euler characteristic $\chi = 2 - \sum_{i=1}^t (1 - 1/p_i)$, and let $\Lambda$ be a concealed canonical algebra of type $\mathbb{X}$.*
1. *(Representation type; Geigle–Lenzing, Lenzing):* $\mathrm{coh}\,\mathbb{X}$ is **tame domestic** iff $\chi > 0$ (spherical types $(2,2,n)$, $(2,3,3)$, $(2,3,4)$, $(2,3,5)$), **tame tubular** iff $\chi = 0$ (Euclidean types $(3,3,3)$, $(2,4,4)$, $(2,3,6)$, $(2,2,2,2)$), and **wild** iff $\chi < 0$ (hyperbolic types).
2. *(Model theory of modules; Gregory 2016 Cor. 9.3, Prest, Geisler):* The first-order theory $\mathrm{Th}(\Lambda\text{-Mod})$ is **decidable** iff $\chi \ge 0$, and **undecidable** iff $\chi < 0$.
3. *(Arithmetic finiteness for generalised Fermat $\mathbb{P}^1(p,q,r)$ with $\chi = \frac{1}{p}+\frac{1}{q}+\frac{1}{r}-1$):* Primitive solutions are governed by finitely many rational parametrisations for $\chi > 0$ (Beukers), a genus-one Mordell–Weil group law for $\chi = 0$, and finiteness for $\chi < 0$ (Faltings, Darmon–Granville).

*Proof.* (1) Lenzing (arXiv:1612.02960, (2.2)–(2.3)) identifies $2\langle\!\langle \mathcal{O}, \mathcal{O} \rangle\!\rangle = \chi(\mathbb{X})$ via the Euler form on $K_0(\mathrm{coh}\,\mathbb{X})$, yielding the domestic / tubular / wild trichotomy. (2) Wild $\implies$ strictly wild (Lenzing–Meltzer) $\implies$ undecidable theory of modules (Prest 1996); domestic $\implies$ tame concealed (Lenzing–de la Peña) $\implies$ decidable (Prest 1988); tubular $\implies$ decidable (Gregory 2016, Cor. 9.3). (3) Classic trichotomy of curves/orbifolds via Faltings and Darmon–Granville. $\blacksquare$

### 2.2 Repaired Wall Theorem (B): Quivers, Tensor Shapes, and the Odd-Twisted Cycle Repair

Let $H = (V, E, \sigma)$ be a **shape**: a finite hypergraph where each hyperedge $e \in E$ of size $|e| \ge 2$ assigns a variance sign $\sigma(e, v) \in \{+, -\}$ to each $v \in e$ (allowing multiedges). For a dimension vector $\mathbf{n} \in \mathbb{N}^V$, the representation space is
$$\mathrm{Rep}_H(\mathbf{n}) = \bigoplus_{e \in E} \bigotimes_{v \in e} (K^{n_v})^{\sigma(e, v)},$$
acted on by $G(\mathbf{n}) = \prod_{v \in V} \mathrm{GL}(n_v, K)$, where $(K^{n_v})^+ = K^{n_v}$ and $(K^{n_v})^- = (K^{n_v})^*$. By rank–nullity, the Euler polynomial satisfies
$$q_H(\mathbf{n}) = \sum_{v \in V} n_v^2 - \sum_{e \in E} \prod_{v \in e} n_v = \dim G(\mathbf{n}) - \dim \mathrm{Rep}_H(\mathbf{n}),$$
so the modality (maximum dimension of a family of pairwise non-isomorphic orbits) obeys $\mathrm{mod}_H(\mathbf{n}) \ge \kappa - q_H(\mathbf{n})$, where $\kappa$ is the dimension of the generically acting kernel torus in $G(\mathbf{n})$.

A **switching** at vertex $v$ flips $\sigma(e, v)$ for all $e \ni v$ (corresponding to replacing $K^{n_v}$ by $(K^{n_v})^*$, an isomorphism of the orbit problem). An order-2 hyperedge with opposite variances $(-, +)$ is a quiver arrow; one with equal variances $(+,+)$ or $(-,-)$ is a bilinear form. Call the order-2 subshape $H^{(2)}$ **balanced** if it is switching-equivalent to a quiver (equivalently, every cycle in $H^{(2)}$ contains an *even* number of equal-variance edges).

**Proposition 2.2 (Odd-Twisted Cycle Scope Obstruction — PROVED).**
*Let $C_m$ be the $m$-cycle with edges $\{i, i+1\}$ of variance $(-, +)$ for $1 \le i < m$ and $\{m, 1\}$ of variance $(+, +)$.*
*(a) $C_m$ is not switching-equivalent to any quiver.*
*(b) Its Euler form is $q_{C_m}(\mathbf{n}) = q_{\widetilde{A}_{m-1}}(\mathbf{n})$, which vanishes on $\delta = (1, \dots, 1)$. Yet over $\overline{K}$, $\mathrm{Rep}_{C_m}(\delta)$ has at most $2^m$ orbits (zero continuous moduli), unlike the quiver $\widetilde{A}_{m-1}$ where the monodromy $\prod_{i=1}^m a_i$ is a continuous modulus at $\delta$.*
*(c) At $2\delta = (2, \dots, 2)$, $\mathrm{Rep}_{C_m}(2\delta)$ has a continuous family of non-isomorphic orbits (moduli dimension $\ge 1$). Hence $C_m$ has infinite representation type, but its moduli lower bound must be taken at $2\delta$ rather than $\delta$.*

*Proof.*
(a) Switching at a vertex $v$ on $C_m$ flips the variance at the two incident edges of $v$, changing the number of equal-variance edges on the cycle by $0$ or $\pm 2$. Thus the parity (here $1 \bmod 2$) is invariant.

(b) At $\delta = (1, \dots, 1)$, a representation is a tuple $(a_1, \dots, a_m) \in \overline{K}^m$, and $(\lambda_1, \dots, \lambda_m) \in (\overline{K}^\times)^m$ acts by
$$a_i \mapsto \lambda_i^{-1}\lambda_{i+1} a_i \quad (1 \le i < m), \qquad a_m \mapsto \lambda_m \lambda_1 a_m.$$
There are $2^m$ subsets of zero coordinates. If all $a_i \neq 0$, normalise $a_1 = \dots = a_{m-1} = 1$, forcing $\lambda_1 = \dots = \lambda_m$; then $a_m \mapsto \lambda_1^2 a_m$, which over $\overline{K}$ can be normalised to $1$. If some $a_i = 0$, the remaining support is a disjoint union of paths, each with a single nonzero orbit. Hence there are at most $2^m$ orbits total.

(c) At $2\delta$, restrict to tuples $(A_1, \dots, A_m)$ with $A_1, \dots, A_{m-1} \in \mathrm{GL}_2(\overline{K})$ and $A_m$ invertible. Normalising $A_1 = \dots = A_{m-1} = I_2$ reduces the group to the diagonal $\mathrm{GL}_2(\overline{K})$ acting on $B = A_m$ by congruence $B \mapsto g B g^{\mathsf{T}}$. The cosquare $B^{-\mathsf{T}} B$ transforms by similarity $g^{-\mathsf{T}} (B^{-\mathsf{T}} B) g^{\mathsf{T}}$, so $\mathrm{tr}(B^{-\mathsf{T}} B)$ is a non-constant congruence invariant on $\mathrm{GL}_2(\overline{K})$, yielding a 1-parameter family of pairwise non-isomorphic orbits. $\blacksquare$

Proposition 2.2 shows why naive quiver-only citations fail for unbalanced shapes and yields the exact repaired trichotomy:

**Theorem 2.3 (Repaired Euler-Form Trichotomy for Shapes — PROVED for balanced shapes & order-$\ge 3$ wildness; classical quivers ALREADY KNOWN).**
*Let $H$ be a connected shape over an algebraically closed field $K$.*
1. *(Finite type, general $H$):* $q_H(\mathbf{n}) > 0$ for all $\mathbf{n} \in \mathbb{N}^V \setminus \{0\}$ $\iff$ every hyperedge has order $2$ and the underlying graph is an ADE Dynkin diagram $\iff$ $H$ has **finite** representation type (since trees are automatically balanced, Gabriel's theorem applies verbatim).
2. *(Tame type, balanced $H^{(2)}$):* If $H^{(2)}$ is balanced, then $q_H \ge 0$ with $q_H(\delta) = 0$ for some $\delta \neq 0$ $\iff$ every hyperedge has order $2$ and the underlying graph is an extended Dynkin diagram $\widetilde{A}_n, \widetilde{D}_n, \widetilde{E}_6, \widetilde{E}_7, \widetilde{E}_8$ $\iff$ $H$ has **tame** representation type (with moduli growth $\Theta(N)$ along $N\delta$; Donovan–Freislich, Nazarova, Drozd).
3. *(Wild type):* If $H$ contains any hyperedge of order $\ge 3$, then $q_H$ takes negative values and $H$ is **wild** (unconditionally, regardless of variances, since $m \times n \times 3$ arrays contain arbitrary matrix pairs by Belitskii–Sergeichuk, arXiv:0709.2488 Thm 4.2). If $H = H^{(2)}$ is balanced and $q_H$ takes a negative value, then $H$ is a wild quiver (Drozd).
4. *(Star-quiver / orbifold bridge):* For the star quiver $S(p_1, \dots, p_t)$ with arm lengths $p_i - 1$ and harmonic vector $\mathbf{h}$ (value $1$ at the centre, $k/p_i$ along the $i$-th arm), $2 q_S(\mathbf{h}) = 2 - \sum_i (1 - 1/p_i) = \chi(\mathbb{P}^1(p_1, \dots, p_t))$.

*Proof.*
(1) Any hyperedge $e$ of order $d \ge 3$ gives $q_H(\mathbf{n}) \le dn^2 - n^d < 0$ on the vector with $n$ on $e$ and $0$ elsewhere. Thus $q_H > 0$ forces all $|e| = 2$; positivity of the quadratic form is equivalent to ADE Dynkin (hence a tree, automatically balanced), and Gabriel's theorem gives finite representation type.
(2) On a balanced shape, switching converts $H$ into a quiver without changing $q_H$ or orbits, so Donovan–Freislich, Nazarova, and Drozd apply directly.
(3) For an order-$d \ge 3$ hyperedge $e = \{v_1, \dots, v_d\}$, set $n_{v_1} = n_{v_2} = N$, $n_{v_3} = 3$, and $n_{v_j} = 1$ for $j \ge 4$ (and $0$ outside $e$). Variances on a single hyperedge can be switched to $(+, \dots, +)$ on the restriction, reducing to $N \times N \times 3$ tensors, which are wild by Belitskii–Sergeichuk.
(4) Direct computation: $q_S(\mathbf{h}) = 1 + \sum_{i=1}^t \sum_{k=1}^{p_i - 1} \frac{k^2}{p_i^2} - \sum_{i=1}^t \sum_{k=1}^{p_i - 1} \frac{k(k+1)}{p_i^2} = 1 - \sum_{i=1}^t \frac{p_i - 1}{2 p_i} = \frac{1}{2}\chi(\mathbb{P}^1(p_1, \dots, p_t))$. $\blacksquare$

**Remark 2.4 (Obstruction: Euler-Form Wall Data Cannot Predict Arithmetic Thresholds — PROVED (OBSTRUCTION)).**
*The $r$-Kronecker Euler form $q_r(a, b) = a^2 + b^2 - rab$ and its finite/tame/wild trichotomy ($r = 1, 2, \ge 3$) are identical over every algebraically closed field. Yet bilinear-system solvability with $r$ left unknowns ($\mathrm{BLIN}_r$) is decidable over every algebraically closed and finite field for all $r$, whereas over $\mathbb{Z}$ it is undecidable for $r \ge 12$ (`[Hexagon 2612.00860]`). Hence the undecidability threshold $\beta^*(\mathbb{Z})$ cannot be derived from Euler-form wall data alone; any alignment at $r = 3$ requires arithmetic input (specifically, the genus-one / log-CY core of $\mathrm{BLIN}_3$).*

### 2.3 Linear-Size Reduction from $d$-Tensors to 3-Tensor Systems

A natural question about the order-3 wall in Theorem 2.3(3) is whether higher-order $d$-tensors ($d \ge 4$) require a super-linear blow-up to encode into order-3 tensors. The fibre-dimension lower bound of Grochow–Qiao (arXiv:1907.00309, Remark 9.1) gives side lengths $\Omega(N^{d/3})$, which in *entries* is only $n^d - dn^2 + d - 1$ (linear in the input size $n^d$). We now prove that this bound is attained with leading constant $1$ for systems of 3-tensors over every field.

**Theorem 2.5 (Linear-Size Reduction to 3-Tensor Systems — PROVED).**
*Fix $d \ge 4$ and let $K$ be any field. Write $d = a_1 + a_2 + a_3$ with $a_1 \ge a_2 \ge a_3 \ge 1$ and $a_1 - a_3 \le 1$ (so $a_1 = \lceil d/3 \rceil$). Partition $\{1, \dots, d\}$ into consecutive groups $G_1, G_2, G_3$ of sizes $a_1, a_2, a_3$, with legs $V_{g,1}, \dots, V_{g, a_g}$. Define an order-3 shape $H'_d$ with:*
- *Vertices: all $V_{g, j}$ and contraction vertices $W_{g, j}$ for $1 \le g \le 3$, $2 \le j \le a_g$ (setting $W_{g, 1} := V_{g, 1}$).*
- *Hyperedges (all of order 3): $\mu_{g, j}$ on $\{W_{g, j}, W_{g, j-1}, V_{g, j}\}$ with variances $(-, +, +)$ for $2 \le j \le a_g$, and $\tau$ on $\{W_{1, a_1}, W_{2, a_2}, W_{3, a_3}\}$ with variances $(+, +, +)$.*

*Given $T \in V_1 \otimes \cdots \otimes V_d$ ($\dim V_i = n_i$), define $F(T) \in \mathrm{Rep}_{H'_d}(\mathbf{n}')$ by $W_{g, j} := W_{g, j-1} \otimes V_{g, j}$, $\mu_{g, j} := \mathrm{id} \in \mathrm{Hom}(W_{g, j}, W_{g, j-1} \otimes V_{g, j})$, and $\tau := T$ under $V_1 \otimes \cdots \otimes V_d \cong W_{1, a_1} \otimes W_{2, a_2} \otimes W_{3, a_3}$. Then:*
1. *$F$ is a Valiant linear projection (every coordinate of $F(T)$ is a coordinate of $T$, $0$, or $1$).*
2. *$T \cong T'$ under $\prod_{i=1}^d \mathrm{GL}(V_i)$ if and only if $F(T) \cong F(T')$ in $\mathrm{Rep}_{H'_d}(\mathbf{n}')$.*
3. *For cubical format $n_i = n \ge 2$, $\dim \mathrm{Rep}_{H'_d}(\mathbf{n}') = n^d + \sum_{g=1}^3 \sum_{j=2}^{a_g} n^{2j} \le n^d + 4 n^{2\lceil d/3 \rceil}$, and the total vertex dimension is $|\mathbf{n}'| = O(n^{\lceil d/3 \rceil})$.*
4. *Equivalently, $F(T)$ is a partitioned 3-way array with $O(d)$ blocks per leg and ambient entry count at most $(2d+1)^3 n^d$, whose block-equivalence (Futorny–Grochow–Sergeichuk) is equivalent to $d$-tensor isomorphism.*

*Proof.*
(1) Immediate from the Kronecker-basis definition of $\mathrm{id}$ and $\tau = T$.

(2) The group triple $(h_{g, j-1}, g_{g, j}, h_{g, j})$ acts on $\mathrm{Hom}(W_{g, j}, W_{g, j-1} \otimes V_{g, j})$ by $\varphi \mapsto (h_{g, j-1} \otimes g_{g, j}) \circ \varphi \circ h_{g, j}^{-1}$. Thus it fixes $\mathrm{id}$ if and only if
$$h_{g, j} = h_{g, j-1} \otimes g_{g, j}. \tag{$\ast$}$$
$(\Rightarrow)$ If $T' = (g_1 \otimes \cdots \otimes g_d) T$, set $h_{g, 1} = g_{g, 1}$ and define $h_{g, j}$ inductively by $(\ast)$. Then every $\mu_{g, j} = \mathrm{id}$ is fixed, and on $\tau$ the action is $h_{1, a_1} \otimes h_{2, a_2} \otimes h_{3, a_3} = g_1 \otimes \cdots \otimes g_d$, sending $T$ to $T'$.
$(\Leftarrow)$ Given an isomorphism $(g_i, h_{g, j})$ from $F(T)$ to $F(T')$, every $\mu_{g, j}$ carries the constant $\mathrm{id}$ on both sides, forcing $(\ast)$ for all $g, j$. Induction on $j$ yields $h_{g, a_g} = g_{g, 1} \otimes \cdots \otimes g_{g, a_g}$, so the $\tau$-component reads $T' = (g_1 \otimes \cdots \otimes g_d) T$.

(3) Each $\mu_{g, j}$ has dimension $n^j \cdot n^{j-1} \cdot n = n^{2j}$, and $\tau$ has dimension $n^d$. Since $\sum_{j=2}^{a_g} n^{2j} \le \frac{4}{3} n^{2a_1}$ for $n \ge 2$, summing over $g = 1, 2, 3$ gives $\le 4 n^{2a_1}$.

(4) 3-colour the vertices of $H'_d$ so every hyperedge meets all three colours: assign $W_{g, a_g}$ colour $g$, alternate colours down each chain $W_{g, j}$, and assign $V_{g, j}$ the remaining colour of $\mu_{g, j}$. Placing each hyperedge tensor in its block yields a partitioned 3-way array whose leg $c$ has dimension $\le n^{a_c} + d n^{a_3} + dn \le (2d+1) n^{a_c}$, giving $\le (2d+1)^3 n^d$ ambient entries. $\blacksquare$

**Corollary 2.6 (Exact Tightness of the Grochow–Qiao Bound for Systems — PROVED).**
*Over an algebraically closed field, any isomorphism-reflecting morphism from $n^{\times d}$ tensors to $\mathrm{Rep}_{H'}(\mathbf{n}')$ satisfies $\dim \mathrm{Rep}_{H'}(\mathbf{n}') \ge \mathrm{mod} \ge n^d - dn^2 + d - 1$. Theorem 2.5 attains $\dim \mathrm{Rep}_{H'_d}(\mathbf{n}') = n^d(1 + o(1))$ for all $d \ge 5$ (since $2\lceil d/3 \rceil < d$), and ratio $\le 2$ for $d = 4$, with side length $\Theta(n^{d/3})$ whenever $3 \mid d$. This resolves the systems form of Grochow–Qiao Open Question 10.8; the single-tensor form ($d\text{-TI} \to 3\text{-TI}$) reduces to a **Linear Partition-Removal Lemma** (`OPEN`), for which naive additive rank-tags $S = \mu \otimes I_r + T$ fail because Frobenius/Marcus–Moyls rank preservers still permit off-diagonal block leakage $\sum_i \alpha_i \boxtimes \beta_i$.*

---

## 3. Determinantal Curves and the $3 \times 3 \times 3$ Tensor Rank-4 Arithmetic Wall

We now study the cleanest tensor-native family in which the $\chi = 0$ genus-one wall appears without any curve mentioned in the problem statement: rank $n + 1$ of concise $n \times n \times 3$ tensors.

### 3.1 Setup and Inscribed Complete Quadrilaterals at $n = 3$

Let $K$ be a field and $T \in X \otimes Y \otimes Z$ with $\dim X = \dim Y = \dim Z = 3$. View $T$ as a linear map $\xi \mapsto T(\xi)$ from $Z^*$ to $3 \times 3$ matrices, with image $W$, and determinantal plane cubic $C_T = \{\det T(\xi) = 0\} \subset \mathbb{P}(Z^*) \cong \mathbb{P}^2$ with hyperplane class $H$.

Assume $C_T$ is **smooth**. Then $T$ is concise (a common kernel forces $\det \equiv 0$, and $\dim W < 3$ makes $C_T$ a cone). Every point $\xi \in C_T$ has $\mathrm{rank}\,T(\xi) = 2$ (rank-$\le 1$ points are singular on $C_T$). Let $\kappa(\xi), \lambda(\xi)$ be the right and left kernel maps $C_T \to \mathbb{P}^2$, and set $A = \kappa^* \mathcal{O}(1)$, $B = \lambda^* \mathcal{O}(1)$. Writing $\mathrm{adj}\,T(\xi) = u(\xi) v(\xi)^{\mathsf{T}}$ on $C_T$ yields $A \otimes B \cong \mathcal{O}_{C_T}(2)$. Define the degree-0 line bundle
$$L_T := A(-1) \in \mathrm{Pic}^0(C_T).$$

**Lemma 3.1 (Inscribed Complete Quadrilateral & 2-Torsion Class — PROVED).**
*Let $T \in K^3 \otimes K^3 \otimes K^3$ have smooth determinantal cubic $C_T$, and suppose $T = \sum_{i=1}^4 a_i \otimes b_i \otimes c_i$ is a rank-4 decomposition over $K$ (so $T(\xi) = \sum_{i=1}^4 c_i(\xi) E_i$ with $E_i = a_i b_i^{\mathsf{T}}$).*
*(a) The matrices $E_1, \dots, E_4$ are linearly independent; the four linear forms $c_i$ are pairwise independent with no three vanishing at a common point. Thus $\ell_i = \{c_i = 0\} \subset \mathbb{P}^2$ form a complete quadrilateral over $K$, whose six vertices $p_{kl} = \ell_i \cap \ell_j$ ($\{i,j,k,l\} = \{1,2,3,4\}$) are distinct $K$-points of $C_T$.*
*(b) Each $\ell_i$ meets $C_T$ in its three vertices: $H \sim p_{kl} + p_{km} + p_{lm}$ for $\{k,l,m\} = \{1,2,3,4\} \setminus \{i\}$.*
*(c) $\deg A = \deg B = 3$, and $A \sim p_{12} + p_{13} + p_{14}$.*
*(d) $L_T \sim p_{12} - p_{34} \sim p_{13} - p_{24} \sim p_{14} - p_{23}$, and $L_T$ is a nonzero 2-torsion class in $\mathrm{Pic}^0(C_T)$.*

*Proof.*
(a) If $E_1, \dots, E_4$ were dependent, then $\mathrm{rank}_K(T) \le 3$ and $C_T$ would be a union of three lines, contradicting smoothness. At any $\xi$ with $c_k(\xi) = c_l(\xi) = 0$, $T(\xi)$ is a combination of the remaining two $E$'s, hence has rank $\le 2$ and lies on $C_T$. If $c_k \parallel c_l$, an entire line of $\mathbb{P}(W)$ would lie on the edge line $\mathbb{P}\langle E_i, E_j \rangle$, making $C_T$ reducible. If three $c$'s vanished at $\xi$, then $T(\xi)$ would be a scalar multiple of one $E_m$, a rank-1 point on $C_T$, contradicting smoothness. Thus the six vertices $p_{kl} \in C_T(K)$ are distinct, and $a_k \nparallel a_l$, $b_k \nparallel b_l$.

(b) A line meets a plane cubic in 3 points counted with multiplicity, and $\ell_i$ contains the 3 distinct points $p_{kl}, p_{km}, p_{lm} \in C_T$.

(c) At $p_{kl}$, $T(p_{kl}) = c_k(p_{kl}) a_k b_k^{\mathsf{T}} + c_l(p_{kl}) a_l b_l^{\mathsf{T}}$, so its right kernel is $\kappa(p_{kl}) = [b_k \times b_l]$. By conciseness the $b_i$ span $K^3$, so some $b_1, b_j, b_k$ are independent, giving $(b_j \times b_k) \cdot b_1 \neq 0$. Thus the section $b_1 \cdot \kappa$ of $A$ does not vanish identically, and its divisor is effective and contains $p_{12} + p_{13} + p_{14}$, so $\deg A \ge 3$. Symmetrically $\deg B \ge 3$. Since $A \otimes B \cong \mathcal{O}_C(2)$ has degree $6$, both degrees equal $3$ and $A \sim p_{12} + p_{13} + p_{14}$.

(d) Subtracting $H \sim p_{13} + p_{14} + p_{34}$ (from $\ell_2$) from $A \sim p_{12} + p_{13} + p_{14}$ gives $L_T = A - H \sim p_{12} - p_{34}$. The other two expressions follow by symmetry. Adding the line relations for $\ell_3, \ell_4$ and subtracting those for $\ell_1, \ell_2$ yields $2p_{12} \sim 2p_{34}$, so $2L_T = 0$. Since $p_{12} \neq p_{34}$ on a genus-one curve, $L_T \neq 0$. $\blacksquare$

**Lemma 3.2 (Cubics Through a Complete Quadrilateral — PROVED).**
*Let $\ell_1, \dots, \ell_4 \subset \mathbb{P}^2$ be $K$-lines with no three concurrent and equations $c_i = 0$. The space of cubic forms over $K$ vanishing at all six vertices has dimension $4$, with basis $\{\prod_{j \neq i} c_j : 1 \le i \le 4\}$.*

*Proof.* Change coordinates over $K$ so $c_1, c_2, c_3, c_4$ are $X, Y, Z, X + Y + Z$. Vanishing at $[1:0:0], [0:1:0], [0:0:1]$ eliminates $X^3, Y^3, Z^3$. Vanishing at $[0:1:-1], [1:0:-1], [1:-1:0]$ equates the coefficients of $Y^2 Z$ and $YZ^2$, of $X^2 Z$ and $XZ^2$, and of $X^2 Y$ and $XY^2$. This leaves $10 - 3 - 3 = 4$ free parameters, and the four products $\prod_{j \neq i} c_j$ are linearly independent members. $\blacksquare$

### 3.2 Exact Mordell–Weil Criterion for Smooth $3 \times 3 \times 3$ Rank $\le 4$

When $C = C_T$ is smooth with $C(K) \neq \emptyset$, fix $O \in C(K)$ so that $C(K) \cong E(K)$ via $P \mapsto [P - O]$, where $E = \mathrm{Jac}(C)$. Put $h = [H - 3O] \in E(K)$, $d = L_T \in E(K)$, and $\overline{G} = E(K) / \langle d \rangle$. If $|\overline{G}| = 3$, the image $\bar{h} \in \overline{G}$ of $h$ is independent of the choice of $O$, since changing $O$ shifts $h$ by an element of $3E(K)$.

**Theorem 3.3 (Exact Rank-4 Criterion for Smooth $3 \times 3 \times 3$ Tensors — $\Rightarrow$ PROVED; $\Leftarrow$ PROVED MODULO Ishitsuka arXiv:1512.05167 Thm 5.2).**
*Let $K$ be any field and $T \in K^3 \otimes K^3 \otimes K^3$ with smooth determinantal cubic $C_T$ and $E = \mathrm{Jac}(C_T)$. Then $\mathrm{rank}_K(T) \le 4$ if and only if:*
1. *$2L_T = 0$ (with $L_T \neq 0$, automatic for smooth $C_T$ when $\mathrm{rank}_K \le 4$, and included in $L_T \in E[2] \setminus \{0\}$);*
2. *$C_T(K) \neq \emptyset$; and*
3. *either $|E(K)| \ge 8$ (possibly infinite), or $E(K) \cong \mathbb{Z}/6$ and $\bar{h} = 0$.*

*Proof of $(\Rightarrow)$.* By Lemma 3.1, $d = L_T$ has order $2$ and $C_T(K)$ contains six distinct points. Set $u = p_{12}, v = p_{13}, w = p_{14} \in E(K)$; by Lemma 3.1(d) the opposite vertices are $u + d, v + d, w + d$. The line $\ell_4$ through $p_{12}, p_{13}, p_{23} = w + d$ gives $u + v + (w + d) = h$. Since the six vertices are distinct, $\bar{u}, \bar{v}, \bar{w} \in \overline{G}$ are pairwise distinct with $\bar{u} + \bar{v} + \bar{w} = \bar{h}$. Hence $|\overline{G}| \ge 3$, so $|E(K)| = 2|\overline{G}| \ge 6$. If $|\overline{G}| = 3$, then $\bar{u}, \bar{v}, \bar{w}$ exhaust $\overline{G}$ and sum to $0$, forcing $\bar{h} = 0$; an abelian group of order $6$ with a subgroup of order $2$ and quotient of order $3$ is $\mathbb{Z}/6$.

*Proof of $(\Leftarrow)$.*
*Step 1 (Group sum lemma).* We claim every $g \in \overline{G}$ is a sum of three distinct elements of $\overline{G}$ whenever $|\overline{G}| \ge 4$. Note $\overline{G}[2]$ is finite (it lies in the image of $E[4]$). If $|\overline{G}| = 4$, for $\overline{G} \cong \mathbb{Z}/4$ the complements of the four singletons realise every sum; for $\overline{G} \cong (\mathbb{Z}/2)^2$, the three elements other than $g$ sum to $g$. If $|\overline{G}| \ge 5$, pick $a \in \overline{G}$ (with $a \neq g$ if $\overline{G}$ is an elementary 2-group). An element $t \in \overline{G}$ fails to make $\{a, t, g - a - t\}$ distinct iff $t = a$, $t = g - 2a$, or $2t = g - a$. The number of bad $t$ is at most $2 + |\overline{G}[2]|$: if $\overline{G}$ is an elementary 2-group this is $2 < |\overline{G}|$ (as $g - a \neq 0$ has no solution to $2t = g - a$); otherwise $|\overline{G}[2]| \le |\overline{G}|/2$, so $2 + |\overline{G}[2]| \le 2 + |\overline{G}|/2 < |\overline{G}|$ for $|\overline{G}| \ge 5$ (and if $\overline{G}$ is infinite, $2 + |\overline{G}[2]|$ is finite). When $|\overline{G}| = 3$ and $\bar{h} = 0$, the three elements of $\overline{G}$ sum to $0 = \bar{h}$. Thus condition (3) gives distinct $\bar{u}, \bar{v}, \bar{w} \in \overline{G}$ with $\bar{u} + \bar{v} + \bar{w} = \bar{h}$. Lift $\bar{u}, \bar{v}$ to $u, v \in E(K)$ and set $w = h + d - u - v$, which lifts $\bar{w}$.

*Step 2 (Inscribed quadrilateral).* The six points $u, v, w, u+d, v+d, w+d \in C(K)$ are distinct. Using $2d = 0$ and the collinearity criterion (three points sum to $h$), the triples $\{u, v, w+d\}$, $\{u, w, v+d\}$, $\{v, w, u+d\}$, and $\{u+d, v+d, w+d\}$ each lie on a $K$-line $\ell_i = \{c_i = 0\}$. Their pairwise intersections are the six points, and no three lines are concurrent, forming a complete quadrilateral $Q$ with opposite vertices differing by $d$.

*Step 3 (Rank-4 tensor on $Q$).* By Lemma 3.2, the defining cubic of $C$ is $F = \sum_{i=1}^4 \nu_i \prod_{j \neq i} c_j$ with $\nu_i \in K^\times$ (if $\nu_i = 0$, $F$ would be divisible by $c_i$, contradicting smoothness). Set $j = e_1 + e_2 + e_3 \in K^3$ and
$$T' = \sum_{i=1}^3 \nu_i^{-1} e_i \otimes e_i \otimes c_i + \nu_4^{-1} j \otimes j \otimes c_4.$$
By the matrix determinant lemma, $\det T'(\xi) = (\prod_{i=1}^4 \nu_i^{-1}) F(\xi)$. Hence $C_{T'} = C$, $\mathrm{rank}_K(T') \le 4$, and by Lemma 3.1(d), $L_{T'} = [\text{vertex} - \text{opposite vertex}] = d = L_T$.

*Step 4 (Descent).* By Ishitsuka (arXiv:1512.05167, Thm 5.2; over $\overline{K}$, Beauville), linear determinantal representations of a smooth plane cubic $C$ over $K$ up to $\mathrm{GL}_3(K) \times \mathrm{GL}_3(K)$ are classified by $K$-isomorphism classes of non-effective degree-0 line bundles, via $T \mapsto B(-1) = -L_T$. Since $C(K) \neq \emptyset$ and $L_{T'} = L_T$, $T$ and $T'$ are $\mathrm{GL}_3(K)^2$-equivalent, so $\mathrm{rank}_K(T) = \mathrm{rank}_K(T') \le 4$. $\blacksquare$

**Corollary 3.4 (Border Rank 4 = Rank 4 on the Smooth Locus — PROVED MODULO Ishitsuka Thm 5.2).**
*Over any algebraically closed field $K$ of characteristic $\neq 2$, for $T \in K^3 \otimes K^3 \otimes K^3$ with smooth $C_T$:*
$$\mathrm{brank}_K(T) \le 4 \iff \mathrm{rank}_K(T) = 4 \iff 2L_T = 0.$$
*Hence $\sigma_4 \cap \{C_T \text{ smooth}\} = Z_2 := \{2L_T = 0\}$ (matching Bhargava–Ho's orbit classification $P = (d_6, \pm d_9)$ and Strassen's degree-9 equation $\{d_9 = 0\}$ in characteristic $\nmid 6$).*

*Proof.* Since $E(K)$ is infinite and $C_T(K) \neq \emptyset$, Theorem 3.3 gives $\mathrm{rank}_K(T) = 4 \iff 2L_T = 0$ (rank $\le 3$ is excluded by smoothness). The secant variety $\sigma_4$ is irreducible, its rank-$\le 4$ points contain a dense open subset, and $\sigma_4 \cap \{\text{smooth}\}$ is nonempty (witnessed by $T_1$ in Theorem 3.5 below). Thus rank-4 smooth points are dense in $\sigma_4 \cap \{\text{smooth}\}$. Since $T \mapsto L_T$ is a morphism to the relative Jacobian on the smooth locus, $Z_2$ is closed there and contains that dense set, so $\sigma_4 \cap \{\text{smooth}\} \subseteq Z_2$; the reverse inclusion holds because $2L_T = 0 \implies \mathrm{rank}_K(T) = 4$. $\blacksquare$

### 3.3 Smallest-Format Hasse Failure and Mordell–Weil Rank-Positivity Reduction

**Theorem 3.5 (Smallest-Format Local–Global Failure for Tensor Rank — $\mathrm{rank}_{\mathbb{Q}} = 5$ PROVED; local ranks PROVED MODULO Ishitsuka Thm 5.2).**
*Consider the integer $3 \times 3 \times 3$ tensor $T_1$ with seven $\pm 1$ entries given by*
$$T_1(\xi) = \begin{pmatrix} X_0 & -X_1 & 0 \\ 0 & X_0 & X_2 \\ -X_1 & -X_2 & -X_0 \end{pmatrix}, \qquad \xi = (X_0, X_1, X_2).$$
*Then:*
1. *$\det T_1(\xi) = X_1^2 X_2 - X_0^3 + X_0 X_2^2$, so $C_{T_1}$ is the smooth elliptic curve $y^2 = x^3 - x$ with $O = [0:1:0] \in C_{T_1}(\mathbb{Q})$.*
2. *$L_{T_1} = [P - O]$ where $P = (0, 0) \in E[2] \setminus \{0\}$, so $T_1 \in \sigma_4$ and $\mathrm{brank}_{\mathbb{Q}}(T_1) = 4$.*
3. *$\mathrm{rank}_{\mathbb{Q}}(T_1) = 5$.*
4. *$\mathrm{rank}_K(T_1) = 4$ for $K = \mathbb{R}$, every $p$-adic field $\mathbb{Q}_p$, $\mathbb{Q}(i)$, and $\mathbb{C}$.*
5. *$3 \times 3 \times 3$ is the strictly smallest tensor format admitting a local–global failure for rank over $\mathbb{Q}$.*

*Proof.*
(1) Expanding along the first row gives $X_0(-X_0^2 + X_2^2) + X_1(X_1 X_2) = X_1^2 X_2 - X_0^3 + X_0 X_2^2$. Since $x^3 - x$ has distinct roots $0, \pm 1$, $C_{T_1}$ is smooth.

(2) The right kernel of $T_1(\xi)$ is the cross product of its first two rows: $(-X_1 X_2, -X_0 X_2, X_0^2)$. On $C_{T_1}$: $\mathrm{div}(X_2) = 3O$, $\mathrm{div}(X_1) = P + (1,0) + (-1,0)$, and $\mathrm{div}(X_0) = 2P + O$ (as $x = 0$ is tangent at $P$). Thus the three coordinate sections have divisors $P + (1,0) + (-1,0) + 3O$, $2P + 4O$, and $4P + 2O$, whose greatest common divisor is $P + 2O$. Hence $A \sim 2H - (P + 2O) \sim 4O - P$, and $L_{T_1} = A - H \sim O - P \sim P - O$.

(3) *Lower bound:* By Fermat's theorem that $1$ is not a congruent number, $E(\mathbb{Q}) = \{O, (0,0), (1,0), (-1,0)\} \cong (\mathbb{Z}/2)^2$ has order $4 < 6$. By Theorem 3.3 $(\Rightarrow)$ (which is completely unconditional), $\mathrm{rank}_{\mathbb{Q}}(T_1) \ge 5$.
*Upper bound:* On the line $X_1 = 0$, $\det T_1(X_0, 0, X_2) = -X_0(X_0 - X_2)(X_0 + X_2)$ splits into three distinct rational linear factors, and $T_1(1,0,0) = \mathrm{diag}(1, 1, -1)$ is invertible. Hence the pencil $\{T_1(X_0, 0, X_2)\}$ is simultaneously diagonalisable over $\mathbb{Q}$ and lies in the span of $3$ rational rank-1 matrices. Adding $T_1(0,1,0) = -E_{12} - E_{31}$ (rank $2$) expresses all slices of $T_1$ in the span of $5$ rational rank-1 matrices, so $\mathrm{rank}_{\mathbb{Q}}(T_1) \le 5$.

(4) $C_{T_1}(K) \ni O$. Both $E(\mathbb{R})$ and $E(\mathbb{Q}_p)$ are infinite (every $p$-adic elliptic curve has a formal group isomorphic to $\mathbb{Z}_p$ on a neighbourhood of $O$). Over $\mathbb{Q}(i)$, $E(\mathbb{Q}(i))$ contains the $8$ points $O, (0,0), (\pm 1, 0), (i, \pm(1-i)), (-i, \pm(1+i))$. Applying Theorem 3.3 $(\Leftarrow)$ gives $\mathrm{rank}_K(T_1) = 4$.

(5) Formats with a side of length $1$ are matrices, whose rank is field-independent. Formats with a side of length $2$ are matrix pencils, whose rank is determined by the Grigoriev–Ja'Ja' formula purely from the splitting of invariant polynomials into distinct linear factors; by Chebotarev's density theorem, a polynomial splitting over every $\mathbb{Q}_p$ splits over $\mathbb{Q}$, so the Hasse principle holds for pencil rank (`[MathProofs: TensorLocalGlobalAndPadicClosures]`). Thus every local–global failure requires all three sides $\ge 3$. $\blacksquare$

**Theorem 3.6 (Mordell–Weil Rank-Positivity Hardness at Rank 4 — PROVED MODULO Ishitsuka Thm 5.2 & `[Hexagon 2612.00860]`).**
*For any $a, b, \lambda \in \mathbb{Z}$ with $\lambda^3 + a\lambda + b = 0$ and $4a^3 + 27b^2 \neq 0$, let $E: y^2 = x^3 + ax + b$ and define the integer $3 \times 3 \times 3$ tensor*
$$T_{a,\lambda}(\xi) = \begin{pmatrix} X_0 - \lambda X_2 & -X_1 & 0 \\ 0 & X_0 + \lambda X_2 & X_2 \\ -X_1 & (a+\lambda^2) X_2 & -X_0 \end{pmatrix}.$$
*Then $\det T_{a,\lambda}(\xi) = X_1^2 X_2 - X_0^3 - a X_0 X_2^2 - b X_2^3$, $L_{T_{a,\lambda}} = [(\lambda, 0) - O] \in E[2] \setminus \{0\}$, and*
$$\mathrm{rank}_{\mathbb{Q}}(T_{a,\lambda}) \le 4 \iff |E(\mathbb{Q})| \ge 6 \iff \mathrm{rank}\,E(\mathbb{Q}) \ge 1 \text{ or } |E(\mathbb{Q})_{\mathrm{tors}}| \ge 6.$$
*Consequently:*
1. *Deciding $\mathrm{rank}_{\mathbb{Q}} \le 4$ on integer $3 \times 3 \times 3$ tensors is at least as hard (via the many-one reduction $E \mapsto T_{a,\lambda}$) as deciding $\mathrm{rank}\,E(\mathbb{Q}) \ge 1$ for elliptic curves with $E(\mathbb{Q})_{\mathrm{tors}} \in \{\mathbb{Z}/2, \mathbb{Z}/4, (\mathbb{Z}/2)^2\}$.*
2. *On smooth $3 \times 3 \times 3$ tensors, $\mathrm{rank}_{\mathbb{Q}} \le 4$ is Turing-reducible to computing Mordell–Weil ranks (`RANK`).*

*Proof.* Expanding along the first row and using $\lambda(a + \lambda^2) = -b$ yields the Weierstrass cubic (Galinat's representation, Ishitsuka §7). The kernel computation of Theorem 3.5(2) carries over verbatim to give $L_{T_{a,\lambda}} = [(\lambda, 0) - O]$. Since $O$ is a flex, $h = [H - 3O] = 0$, so the $\mathbb{Z}/6$ clause of Theorem 3.3 holds automatically; condition (3) simplifies to $|E(\mathbb{Q})| \ge 6$. By Mazur's torsion theorem, this holds iff $\mathrm{rank}\,E(\mathbb{Q}) \ge 1$ or $|E(\mathbb{Q})_{\mathrm{tors}}| \ge 6$. Since torsion over $\mathbb{Q}$ is computable, (1) follows. For (2), given smooth $T$, check $2L_T = 0$ algebraically; decide $C_T(\mathbb{Q}) \neq \emptyset$ via the `RANK` oracle (`[Hexagon 2612.00860]`, Thm 3.3); if nonempty, locate a point $O \in C_T(\mathbb{Q})$ by search, compute $E$, $E(\mathbb{Q})_{\mathrm{tors}}$, $\bar{h}$, and query the `RANK` oracle for $\mathrm{rank}\,E(\mathbb{Q})$. $\blacksquare$

### 3.4 General $n \times n \times 3$ Determinantal Wall Transfer ($n = 2 \to 3 \to \ge 4$)

For general $n \ge 2$, let $T \in K^3 \otimes K^n \otimes K^n$ be concise with $\det T(x) \not\equiv 0$. A rank-$(n+1)$ decomposition $T = \sum_{i=1}^{n+1} c_i \otimes a_i \otimes b_i$ is in **general position (GP)** if every $n$ of the $a_i$ are linearly independent, every $n$ of the $b_i$ are linearly independent, and the lines $\ell_i = \{c_i = 0\} \subset \mathbb{P}^2$ are distinct with no three concurrent. Write $p_{ij} = \ell_i \cap \ell_j$.

**Theorem 3.7 (Inscribed $(n+1)$-Lateral Theorem & Determinantal Wall Transfer — PROVED).**
*(a) If $\mathrm{rank}_K(T) \le n + 1$, then $C_T(K) \neq \emptyset$.*
*(b) For any GP decomposition of length $n + 1$, every vertex $p_{ij}$ lies in $C_T(K)$, and $C_T \cdot \ell_i = \sum_{j \neq i} p_{ij}$. Thus $C_T$ is inscribed in a complete $(n+1)$-lateral of $K$-lines.*
*(c) Conversely, given $T$ and the vertex set $\{p_{ij}\}$ of a complete $(n+1)$-lateral with $K$-rational vertices, whether $T$ admits a GP decomposition supported on these lines is decidable by linear algebra over $K$.*
*(d) Over a number field $K$, the problem "GP-rank $\le n + 1$ for smooth $C_T$" exhibits the exact genus-driven transition along $\chi(C_T) = 3n - n^2$:*
- *$n = 2$ ($g = 0$, $\chi = +2 > 0$): **decidable** unconditionally (in fact $\mathrm{rank}_K \le 3$ is decidable over every computable field with root finding; `[MathProofs: TensorRankOverFunctionFieldsOfPositiveCharacteristic]`).*
- *$n = 3$ ($g = 1$, $\chi = 0$): **$\ge$ Mordell–Weil rank positivity** (Theorem 3.6; every rank-4 decomposition of smooth $3 \times 3 \times 3$ is automatically GP by Lemma 3.1).*
- *$n \ge 4$ ($g \ge 3$, $\chi \le -4 < 0$): **decidable relative to an oracle listing the finite set $C_T(K)$** (Faltings finiteness), hence **decidable under EM**.*

*Proof.*
(a) Fewer than $n$ terms force $\det \equiv 0$. Exactly $n$ terms give $\det T(x) = \det A \det B \prod_{i=1}^n c_i(x)$, a union of $K$-lines. For $n + 1$ terms, conciseness gives two non-proportional forms $c_i, c_j$. By Cauchy–Binet, $\det T(x) = \sum_{|S|=n} \det(A_S) \det(B_S) \prod_{k \in S} c_k(x)$; every $n$-subset $S \subset [n+1]$ contains $i$ or $j$, so $\det T(p_{ij}) = 0$ and $p_{ij} \in C_T(K)$.

(b) Restricted to $\ell_i$, only $S = [n+1] \setminus \{i\}$ survives: $\det T|_{\ell_i} = \det(A_S) \det(B_S) \prod_{j \neq i} c_j$, with nonzero leading coefficient by GP and $n$ distinct zeros $p_{ij}$ ($j \neq i$) since no three lines are concurrent.

(c) At $p_{ij}$, $T(p_{ij}) = \sum_{k \neq i, j} c_k(p_{ij}) a_k b_k^{\mathsf{T}}$ with all $c_k(p_{ij}) \neq 0$, so its column space is $V_{ij} = \mathrm{span}\{a_k : k \neq i, j\}$ (dimension $n - 1$ by GP). We claim $\bigcap_{\{i, j\} \not\ni k} V_{ij} = K \cdot a_k$ for $n \ge 2$. Indeed, take $\{a_m : m \neq k\}$ as a basis of $K^n$ and write $a_k = \sum_{m \neq k} \lambda_m a_m$; every $\lambda_m \neq 0$ by GP. A vector $v = \sum_{m \neq k} v_m a_m$ lies in $V_{ij}$ iff $(v_i, v_j)$ is proportional to $(\lambda_i, \lambda_j)$. Imposing this over all pairs $\{i, j\}$ disjoint from $\{k\}$ forces $v \in K \cdot a_k$. Dually, intersecting row spaces recovers $K \cdot b_k$, and the lines $\ell_k$ determine $c_k$ up to scalars. Substituting $T = \sum_{k=1}^{n+1} \mu_k c_k \otimes a_k \otimes b_k$ reduces existence to a linear system in $\mu_1, \dots, \mu_{n+1} \in K$.

(d) For $n \ge 4$ and smooth $C_T$, $g(C_T) = (n-1)(n-2)/2 \ge 3$, so $C_T(K)$ is finite by Faltings' theorem. Given the finite list $C_T(K)$, there are finitely many candidate $(n+1)$-laterals, each tested via (c). $\blacksquare$

**Contrast with higher secant varieties.** Theorem 3.7 shows that fixing rank $n + 1$ pulls back the *curve* chart C9 (`dec / ≥ MW-hard / dec under EM`), where $\chi < 0$ is *easier* than $\chi = 0$ under EM! By contrast, allowing higher rank (higher-dimensional secant varieties of $n \times n \times 3$ tensors, or fixed-format rational tensor rank at large rank) crosses into full Gödelian undecidability (`[MathProofs: FixedFormatRationalTensorRankIsUndecidable]`, `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`), completely detaching from $\chi(C_T)$.

### 3.5 Alignment with Quadratic Systems: `QS(3)` vs. `QS(4)`

The exact same $\chi = 0$ arithmetic bottleneck governs integer solvability of systems of quadratic equations `QS(v)` in $v$ unknowns:

- **`QS(3)` is unconditionally decidable** (`[MathProofs: QuadraticSystemsInThreeUnknownsAreDecidable]`): every irreducible component of a quadratic system in $\mathbb{A}^3$ is a surface of degree $\le 2$ (quadric: Hasse–Minkowski / Pell), a curve of genus $0$ or $1$ (decided unconditionally by Baker and Baker–Coates for integral points), or isolated points.
- **`QS(4)` hits the $\chi = 0$ / log-CY wall** (`[MathProofs: QuadraticSystemsInFourUnknownsThreeHardCores]`): removing unconditionally decidable strata leaves exactly three geometrically irredundant hard cores (`[MathProofs: FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores]`):
  1. **Core $(\Gamma)$ (ON $\chi = 0$):** Cones over smooth genus-one quartics $E_0 \subset \mathbb{P}^3$ with a congruence filter mod $D$. The congruence filter is unconditionally effective relative to Mordell–Weil generators (`[MathProofs: GammaCoreCongruenceFilterIsEffective]`), and $(\Gamma)$ is unconditionally decidable whenever $\mathrm{Jac}(E_0)$ has analytic rank $\le 1$ or 2-Selmer rank $0$ (`[MathProofs: GammaCoreDecidableInAnalyticRankAtMostOne]`, `[MathProofs: GammaCoreAndTwoSelmerRankZero]`), placing its residual squarely on `RANK` / SF.
  2. **Core $(\Delta)$ (ON $K + D = 0$):** Integral points on affine quartic del Pezzo surfaces $V = \overline{W} \setminus H_\infty$, which are **log Calabi–Yau** ($K_{\overline{W}} + H_\infty \sim 0$), with transcendental Brauer group $\mathrm{Br}(\overline{V}) \subseteq (\mathbb{Q}/\mathbb{Z})^2$ supported on the genus-one boundary curve $H_\infty$ (`[MathProofs: IntegralBrauerManinForLogQuarticDelPezzo]`).
  3. **Core $(\Sigma)$ (OFF zero, $\chi < 0$):** Integral points on affine curves of genus $2$–$5$, whose unique residual hard kernel is the smooth canonical genus-5 complete intersection of three quadrics of rank $\ge 5$ (`[MathProofs: QS4SigmaCoreGenusCensus]`, `[MathProofs: QS4SigmaCoreDecidabilityByMethod]`), decidable under EM (`[MathProofs: QS4SigmaCoreAbcEffectiveMordellSiegel]`).

Just as $2 \times 2 \times 3 \to 3 \times 3 \times 3$ rank-$(n+1)$ jumps from unconditional decidability to Mordell–Weil rank positivity, `QS(3)` $\to$ `QS(4)` jumps from unconditional decidability to the genus-one core $(\Gamma)$ and its log-CY surface counterpart $(\Delta)$, while full Gödelian undecidability enters only at some $v^* \ge 5$ when $\mathbb{A}^v$ first supports unbounded von Staudt concurrence chains (`[MathProofs: ConcurrenceDegreePlacementOfQuadraticSystemsInFourUnknowns]`).

---

## 4. Non-Commensurability-Invariant $\chi$-Axes and the Two-Wall Classification Theorem

### 4.1 Commensurability-Invariance Obstruction & Non-Invariant $\chi$-Charts

**Proposition 4.1 (Commensurability-Invariance Obstruction — PROVED, with structural OBSTRUCTION).**
*(a) Let $P$ be any decision problem indexed by closed 2-orbifolds $\mathcal{O}$. If $P$ is invariant under commensurability or quasi-isometry of $\pi_1^{\mathrm{orb}}(\mathcal{O})$, then $P$ factors through $\mathrm{sign}(\chi(\mathcal{O})) \in \{+, 0, -\}$ (Theorem 1.1). In particular, an isolated wall at $\chi = 0$ cannot arise unless $\chi = 0$ is already separated from both $\chi > 0$ and $\chi < 0$ on the three prototype groups $\{1\}, \mathbb{Z}^2, \pi_1(\Sigma_2)$.*
*(b) The determinantal-curve GP-rank-$(n+1)$ problem on $n \times n \times 3$ tensors (Theorem 3.7) is a **non-commensurability-invariant** $\chi$-chart: the degree $n$ and inscribed $(n+1)$-lateral geometry are not invariant under étale covers of $C_T$, and the problem is tensor-native. Yet its colouring over $\mathbb{Q}$ is:*
- *$(\text{decidable},\ \ge \text{MW-hard},\ \text{open})$ unconditionally,*
- *$(\text{decidable},\ \ge \text{MW-hard},\ \text{decidable})$ under EM,*
- *$(\text{decidable},\ \text{decidable},\ \text{decidable})$ under $\mathrm{EM} + \mathrm{SF}$.*
*(c) **(Structural Obstruction)** Even without commensurability invariance, no known natural mechanism yields $(\text{decidable},\ \text{open},\ \text{undecidable})$ along $\chi$: combinatorial/model-theoretic mechanisms group $\chi = 0$ with either $\chi > 0$ (tame $\implies$ decidable, C2–C3) or $\chi < 0$ (aperiodic tiling $\implies$ undecidable, C5), whereas arithmetic mechanisms make $\chi < 0$ **finite** (Faltings), hence decidable under EM and **easier** than $\chi = 0$.*

*Proof.* (a) Immediate from Theorem 1.1. (b) An unramified degree-$k$ cover of a smooth plane cubic ($n = 3$, $\chi = 0$) is again genus $1$ (not a degree-$3k$ plane curve), while an unramified cover of a smooth plane quartic ($n = 4$, $g = 3$) has genus $2k + 1$ which is generally not of the form $(m-1)(m-2)/2$; moreover, rank $\le n+1$ depends on the specific linear determinantal embedding $T$, not merely on $\pi_1(C_T)$. The three colourings follow directly from Theorem 3.7(d) and Theorem 1.3(a). (c) Summarises the structural clash between Theorem 1.2 and Theorem 3.7. $\blacksquare$

### 4.2 Cross-Archive Synthesis: Five Independent Sharp Thresholds

Cross-combining the above with five sharp threshold theorems across the archive reveals that hardness walls are governed by **two** distinct algebraic mechanisms (plus one orthogonal group-theoretic mechanism):

1. **Sharp Rigidity at Dimension $m = 3$ for Alternating Matrix Spaces (`[MathProofs: RandomAlternatingSpacesAreRigidFromDimensionThree]`).**
   Let $\Lambda(n, q)$ be the space of $n \times n$ alternating matrices over $\mathbb{F}_q$ ($N = \binom{n}{2}$), with $\mathrm{GL}_n(q)$ acting by congruence. For every $q$ and $n \ge 400$:
   - If $3 \le m \le N - 3$, a uniformly random $S \in \mathrm{Gr}(m, \Lambda(n, q))$ is **rigid** ($\mathrm{Aut}(S) = \mathbb{F}_q^\times I$) with probability $\ge 1 - 3q^{-n/40}$, yielding the Wright-type enumeration $g(n, m) = (1 + \eta)\genfrac{[}{]}{0pt}{}{N}{m}_q / |\mathrm{PGL}_n(q)|$ and showing via Baer's correspondence that almost every class-2 exponent-$p$ $p$-group with $|G/G'| = p^n, |G'| = p^m$ has minimal automorphism group $|\mathrm{Aut}(G)| = (p-1)p^{nm}$.
   - If $m \in \{1, 2, N-2, N-1\}$, **no** subspace is rigid: every $S$ satisfies $|\mathrm{Aut}(S)| \ge q^{n+4}/16$.
   - *Exact cause of the $2 \mid 3$ jump:* Every eigenspace of $\Lambda^2 R$ has codimension $\delta(R) \ge (\frac{1}{2} - \frac{4}{n}) D(R)$, where $D(R)$ is the conjugacy-class dimension of $R$. With $m = 2$ slices (pencils), $2 \cdot \frac{1}{2} D(R) = D(R)$ leaves zero margin (and Kronecker–Weierstrass classification holds); with $m = 3$ slices, $3 \cdot \frac{1}{2} D(R) = \frac{3}{2} D(R) > D(R)$ pays for the conjugacy class of $R$ with an exponential margin, simultaneously triggering generic rigidity and wildness (and undecidability of the first-order theory of alternating 3-tensors over $\mathbb{F}_p$ via Baer + Ershov–Mekler).

2. **Acyclic Quiver Mutation Equivalence (`[MathProofs: MutationEquivalenceOfAcyclicQuiversIsGIComplete]`).**
   Deciding whether two acyclic (valued) quivers are mutation-equivalent is polynomial-time equivalent to Graph Isomorphism (hence in quasipolynomial time and $\mathrm{NP} \cap \mathrm{coAM}$, and not $\mathrm{NP}$-hard unless the polynomial hierarchy collapses). This holds *uniformly across all Euler signs*—even for wild acyclic quivers ($\chi_H < 0$)! Representation wildness therefore does not automatically induce undecidability or even $\mathrm{NP}$-hardness for combinatorial equivalence of the quiver itself.

3. **Coherent Artin Group Subgroup Membership (`[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`).**
   For Artin groups $A_\Gamma$ on finite labelled graphs, decidable subgroup membership is equivalent to **coherence**; every non-coherent Artin group contains a fixed subgroup with c.e.-complete membership. As shown in Theorem 1.4(b)–(c), this wall (governed by $F_2 \times F_2$ embedding) is completely independent of $\chi(A_\Gamma)$.

4. **Arithmeticity in $\mathrm{SL}_d(\mathbb{Z})$ (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`).**
   Deciding arithmeticity of Zariski-dense finitely generated subgroups of $\mathrm{SL}_d(\mathbb{Z})$ is undecidable for every $d \ge 4$ (via tensor-product control and Mihailova's $F_2 \times F_2$ embedding), decidable for $d = 2$, and **open exclusively at $d = 3$ ($\mathrm{SL}_3(\mathbb{Z})$)**. The threshold $d = 4$ is sharp for the Mihailova mechanism because $F_2 \times F_2 \hookrightarrow \mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z}) \hookrightarrow \mathrm{SL}_4(\mathbb{Z})$.

5. **Concurrence Degree & Modular Cuts (`[Hexagon 2612.00860]`, `[MathProofs: ConcurrenceDegreeMasterTheorem]`, `[MathProofs: ModularCutConcurrenceWallInEveryRank]`).**
   Linear incidence realisability splits sharply at generator count $2 \mid 3$: 2-generated steps form a distributive lattice (Dedekind) yielding rational towers and $\mathrm{AC}^0$ / characteristic-only decidability over infinite fields, whereas 3-generated steps (point-degree $3$) generate the non-distributive lattice $M_3$ and implement von Staudt coordinatisation, making realisability $\equiv_m H10(k)$ (undecidable over $\mathbb{Q}$ unconditionally).

### 4.3 The Two-Wall Classification Theorem

**Theorem 4.2 (Two-Wall Classification Theorem — PROVED as structural classification).**
*Hardness and decidability walls across algebraic, geometric, and Diophantine problem families split into two orthogonal primary mechanisms—**Wall A** and **Wall B**—together with a third, non-$\chi$ **Coherence Wall** in geometric group theory:*

- **Wall A — The Order-3 / Dimension-3 Expressivity & Rigidity Wall ($2 \mid 3$).**
  - *Location:* Passing from $2$-way / $2$-slice / $2$-generator objects to $3$-way / $3$-slice / $3$-generator objects.
  - *Three equivalent algebraic engines:*
    1. *Codimension/Euler-form flip:* $\delta(R) \approx \frac{1}{2} D(R)$ gives $m\delta > D(R)$ at $m = 3$; Kronecker $q_m(a,b) = a^2 + b^2 - mab$ flips indefinite at $m = 3$; order-$d$ tensors saturate at $d = 3$ (Theorem 2.5).
    2. *Lattice-theoretic non-distributivity:* Two subspaces generate a distributive lattice; three subspaces generate $M_3$ and support von Staudt addition/multiplication.
    3. *Quantifier jump:* Matrix-rank charts = $\mathbb{Z}$-algebraic sets ($\exists$-free); 3-tensor rank charts = $\mathbb{Z}$-Diophantine sets (one $\exists$-block), saturating at order $3$ (`[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`).
  - *Effect:* Triggers generic **rigidity**, **representation wildness**, **$\mathrm{Th}(\text{Mod})$ undecidability**, and (over fields with undecidable $H10$) **Gödelian undecidability**.

- **Wall B — The $\chi = 0$ Genus-One / Log-Calabi–Yau Arithmetic Wall.**
  - *Location:* Inside arithmetic (number-field / integer) problems at the first nonlinear cell *after* or *on* Wall A ($3 \times 3 \times 3$ rank $\le 4$, `QS(4)`, $\mathrm{BLIN}_3$, $H_3$, curves of genus $1$).
  - *Algebraic engine:* At $\chi = 0$ (genus-one curves) and $K + D = 0$ (log-CY surfaces), neither rational parametrisations ($\chi > 0$) nor Faltings/Siegel finiteness ($\chi < 0$) apply; solvability is governed by infinite **Mordell–Weil groups $E(\mathbb{Q})$**, **$\Sha(E)$**, and **transcendental integral Brauer–Manin obstructions** supported on genus-one boundaries.
  - *Effect:* Produces the **hypothesis-relative open arithmetic bottleneck** (decidable under SF / integral-BM, Turing-equivalent to `RANK`, never expected to be undecidable).

- **Orthogonal Group-Theoretic Wall — Coherence / $F_2 \times F_2$ Embedding.**
  - *Location:* Subgroup membership in Artin groups / RAAGs / braids ($B_3 \mid B_4$) and arithmeticity in $\mathrm{SL}_d(\mathbb{Z})$ ($d = 2 \mid 3 \mid 4$).
  - *Engine:* Containment of $F_2 \times F_2$ (Mikhailova's undecidable fibre product), wholly independent of $\chi$.

| Family / Problem | Wall A ($2 \mid 3$) | Wall B ($\chi = 0$ / Log-CY) | Coherence Wall | Status / Threshold |
|---|---|---|---|---|
| Alternating matrix spaces $\mathrm{Gr}(m, \Lambda(n,q))$ | **$m = 2 \mid 3$** (rigidity & wildness) | — | — | **PROVED** (`[MathProofs: RandomAlternatingSpacesAreRigidFromDimensionThree]`) |
| Tensor isomorphism ($d$-TI $\to$ 3-TI systems) | **$d = 2 \mid 3$** (saturates at $3$) | — | — | **PROVED** (Thm 2.5, Cor. 2.6) |
| Tensor rank charts over $\mathbb{Q}$ | **order $2 \mid 3$** (algebraic $\mid$ c.e.) | **$3 \times 3 \times 3$, rank $4$** ($\ge$ MW-positivity) | — | **PROVED MODULO** Ishitsuka & `[Hexagon 2612.03193]` (Thm 3.3–3.6) |
| $n \times n \times 3$ GP-rank $\le n+1$ | inside order-3 | **$n = 2 \mid 3 \mid \ge 4$** ($\chi = +2, 0, \le -4$) | — | **PROVED** (Thm 3.7) |
| Quadratic systems `QS(v)` over $\mathbb{Z}$ | $v^* \ge 5$ (von Staudt chains) | **`QS(3)` $\mid$ `QS(4)`** (cores $\Gamma, \Delta$) | — | **PROVED MODULO** cited packages |
| Bilinear systems $\mathrm{BLIN}_r$ & $H_n$ | **$2 \mid 3$** (dec $\mid$ open; undec $\ge 12$) | **$\mathrm{BLIN}_3$** (log-CY), **$H_3$** (genus 1) | — | **PROVED MODULO** `[Hexagon 2612.00860]` |
| Linear incidence realisability | **point-degree $2 \mid 3$** (distributive $\mid M_3$) | — | — | **PROVED** (`[MathProofs: ModularCutConcurrenceWallInEveryRank]`) |
| Weighted projective lines $\mathrm{Th}(\Lambda\text{-Mod})$ | — | **$\chi \ge 0 \mid \chi < 0$** (dec $\mid$ undec) | — | **PROVED** (Thm 2.1; Gregory–Prest–Geisler) |
| Acyclic quiver mutation equivalence | below Wall A (GI-complete) | independent of $\chi$ | — | **PROVED** (`[MathProofs: MutationEquivalenceOfAcyclicQuiversIsGIComplete]`) |
| Artin / RAAG / Braid subgroup membership | — | orthogonal to $\chi$ (Thm 1.4(b)) | **coherence / $B_3 \mid B_4$** | **PROVED** (`[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`) |
| Arithmeticity in $\mathrm{SL}_d(\mathbb{Z})$ | — | — | **$d = 2 \mid 3 \text{ (open)} \mid \ge 4$** | **PROVED** (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`) |

*Proof.* Every row is established by the cited theorem in §§1–3 and §4.2. The orthogonality of Wall A and Wall B is witnessed directly by the $n \times n \times 3$ family (Theorem 3.7): the entire chart sits *above* Wall A (Kronecker $\chi < 0$, wild order-3 tensors), while Wall B slices across it at $n = 3$ ($\chi(C_T) = 0$) by pulling back the genus-one arithmetic of $C_T$. Conversely, acyclic quiver mutation and $\mathrm{Th}(\Lambda\text{-Mod})$ over $\mathbb{C}$ sit completely outside Wall B. The orthogonality of the Coherence Wall to $\chi$ is Theorem 1.4(b). $\blacksquare$

---

## 5. Open Problems

1. **Existence of a $(\text{dec}, \text{open}, \text{undec})$ $\chi$-chart (`OPEN`).** Does there exist any natural algebraic or geometric decision problem on closed 2-orbifolds or curves with colouring $(\text{decidable},\ \text{open},\ \text{undecidable})$? By Proposition 4.1(a), it must break commensurability invariance and evade Faltings-induced decidability on $\chi < 0$.
2. **Non-GP decompositions & singular $3 \times 3 \times 3$ rank 4 (`OPEN`).** Is $\mathrm{rank}_{\mathbb{Q}}(T) \le n + 1$ decidable under EM for smooth $C_T$ ($n \ge 4$) without the general-position hypothesis? At $n = 3$, is $\mathrm{rank}_{\mathbb{Q}}(T) \le 4$ decidable on concise tensors with singular or vanishing $C_T$ (nodal, cuspidal, reducible, $\det \equiv 0$), and is smooth $\mathrm{rank}_{\mathbb{Q}} \le 4$ Turing-equivalent to `RANK`?
3. **Linear Partition-Removal Lemma (`OPEN`).** Does block-equivalence of partitioned $N_1 \times N_2 \times N_3$ arrays with $\le k$ blocks per leg reduce to unpartitioned equivalence of size $\mathrm{poly}(k) N_1 \times \mathrm{poly}(k) N_2 \times \mathrm{poly}(k) N_3$? By Corollary 2.6, a positive answer resolves Grochow–Qiao Open Question 10.8 for single 3-tensors. Also: for $d = 4$, is the factor $2$ in Corollary 2.6 necessary for shape targets?
4. **Unbalanced shapes (`OPEN`).** Does the sign trichotomy of Theorem 2.3 hold verbatim for unbalanced shapes (odd-twisted cycles with $\lambda_{\max} \ge 2$) via Sergeichuk's reduction to quivers with involution?
5. **Arithmeticity in $\mathrm{SL}_3(\mathbb{Z})$ (`OPEN`).** Settle decidability of arithmeticity for Zariski-dense finitely generated subgroups of $\mathrm{SL}_3(\mathbb{Z})$, the unique dimension between decidable $\mathrm{SL}_2(\mathbb{Z})$ and undecidable $\mathrm{SL}_{\ge 4}(\mathbb{Z})$.
6. **Exact undecidability thresholds (`OPEN`).** Pin down the exact thresholds $v^* \ge 5$ for `QS(v)` over $\mathbb{Z}$, $r^*(\mathbb{Q}) \ge 4$ for rational tensor rank, and $\beta^*(\mathbb{Z}) \in [3, 12]$ for $\mathrm{BLIN}_r$.

---

## References & Sources

- **Classical & External Literature:** W. Thurston; P. Scott; L. Bieberbach; A. Selberg; W. Geigle & H. Lenzing; H. Lenzing (arXiv:1612.02960); L. Gregory (arXiv:1603.03284); M. Prest; G. Geisler; W. Baur; R. Berger; N. Aubrun, S. Barbieri & E. Moutot (arXiv:1811.08420); D. B. Cohen (*Adv. Math.* 2017); P. Hell & J. Nešetřil; K. A. Mikhailova; J. Stallings; I. Kapovich, R. Weidmann & A. Miasnikov; I. Akimenkov; G. Faltings; H. Darmon & A. Granville; F. Beukers; A. Baker; A. Baker & J. Coates; J. W. S. Cassels; L. Szpiro; M. Kim; C. Tsen; J. P. Jones; M. Bhargava & A. Burungale (arXiv:2611.16130, 2612.08971); A. Beauville; M. Bhargava & W. Ho (arXiv:1306.4424); Y. Ishitsuka (arXiv:1512.05167); B. Mazur; D. Grigoriev & J. Ja'Ja'; J. A. Grochow & Y. Qiao (arXiv:1907.00309); V. Futorny, J. A. Grochow & V. V. Sergeichuk (arXiv:1810.09219); G. R. Belitskii & V. V. Sergeichuk (arXiv:0709.2488); M. Sato & T. Kimura; P. Gabriel; P. Donovan & M. R. Freislich; L. A. Nazarova; Yu. A. Drozd; R. Baer; Yu. L. Ershov; A. H. Mekler; G. Frobenius; M. Marcus & B. N. Moyls.
- **Hexagon & MathProofs Deposits:** `[Hexagon 2612.00860]`, `[Hexagon 2612.03193]`, `[MathProofs: TheEulerCharacteristicZeroWallTestedAcrossCharts]`, `[MathProofs: RankFourCubicTensorsAndMordellWeilGroups]`, `[MathProofs: EulerFormLawAuditAndLinearSizeReductionsToThreeTensorSystems]`, `[MathProofs: EulerFormPhaseLawSignAndZeroSet]`, `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`, `[MathProofs: RandomAlternatingSpacesAreRigidFromDimensionThree]`, `[MathProofs: MutationEquivalenceOfAcyclicQuiversIsGIComplete]`, `[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`, `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, `[MathProofs: TensorLocalGlobalAndPadicClosures]`, `[MathProofs: TensorRankOverFunctionFieldsOfPositiveCharacteristic]`, `[MathProofs: FixedFormatRationalTensorRankIsUndecidable]`, `[MathProofs: QuadraticSystemsInThreeUnknownsAreDecidable]`, `[MathProofs: QuadraticSystemsInFourUnknownsThreeHardCores]`, `[MathProofs: ConcurrenceDegreePlacementOfQuadraticSystemsInFourUnknowns]`, `[MathProofs: FibrationsAndNonReductionsAmongTheThreeQuadraticSystemCores]`, `[MathProofs: IntegralBrauerManinForLogQuarticDelPezzo]`, `[MathProofs: GammaCoreCongruenceFilterIsEffective]`, `[MathProofs: GammaCoreDecidableInAnalyticRankAtMostOne]`, `[MathProofs: GammaCoreAndTwoSelmerRankZero]`, `[MathProofs: QS4SigmaCoreGenusCensus]`, `[MathProofs: QS4SigmaCoreDecidabilityByMethod]`, `[MathProofs: QS4SigmaCoreAbcEffectiveMordellSiegel]`, `[MathProofs: ConcurrenceDegreeMasterTheorem]`, `[MathProofs: ModularCutConcurrenceWallInEveryRank]`, `[MathProofs: UnconditionalGenusOneDecidabilityOverCt]`.
