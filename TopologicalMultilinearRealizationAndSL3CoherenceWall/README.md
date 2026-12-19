# Universal Topological–Multilinear–Arithmetic Realization and the $\mathrm{SL}_3(\mathbb{Z})$ Coherence Wall

## Abstract

We establish two structural bridges linking low-dimensional/high-dimensional topology, multilinear algebra, positive-characteristic Diophantine geometry, and the algorithmic theory of linear groups:

1. **Universal Topological–Multilinear–Arithmetic Realization (§1).** Cross-combining the universal aspherical 9-manifold $N^9$ of `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` (`[Hexagon 2612.04005]`), the field-uniform 3-tensor existential definability compiler, and the subring Matiyasevich theorem over global function fields (`[Hexagon 2612.04094]`, `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]`), we prove:
   - **Three-Way Universality Equivalence (Theorem 1.1):** Over $\mathbb{Q}$ and $\mathbb{Z}$, fixed-format 3-tensor sublevel rank charts on $\mathbb{N}$ (already on a single affine line $T_0 + n E$ with constant local rank $\operatorname{rank}_{\mathbb{Q}_v}(T_0 + n E) = r$ at every place $v \in M_{\mathbb{Q}}$, and with constant algebraic border rank $r$ and local-global defect $\mathbf{1}_{n \notin A} \in \{0, 1\}$ modulo `[Hexagon 2612.03193]`), shifted positive mapping-degree sets $D(M, N^9) \cap \mathbb{Z}_{\ge 1}$ into the single fixed aspherical 9-manifold $N^9$, and computably enumerable ($\Sigma_1^0$) subsets of $\mathbb{N}$ coincide identically, with explicit effective compilers in every direction.
   - **Positive-Characteristic Global-Field Transfer & Non-c.e. Separation (Theorem 1.2):** For every global function field $K = \mathbb{F}_q(C)$ and every infinite subring $R \subseteq K$ with code set $R^\circ$, the $\mathbb{N}$-traces of $R$-family 3-tensor rank charts are exactly $\{A \subseteq \mathbb{N} : A \le_e R^\circ\}$. Consequently, the **only** infinite subrings $R \subseteq K$ whose 3-tensor rank charts match the topological mapping-degree sets of $N^9$ are those with computably enumerable $R^\circ$, whereas non-c.e. subrings $R \subset \mathbb{F}_q(t)$ realize strictly higher enumeration degrees and Turing degrees $> 0'$ unreachable by $D(M, N)$ for any finite CW complexes or closed manifolds $M, N$ of any dimension.
   - **Topological–Tensor Arithmetical Hierarchy (Theorem 1.3 & Corollary 1.4):** Quantifying over mapping-degree membership $d \in D(M_k, N^9)$ climbs the entire arithmetical hierarchy $\Sigma_n^0 / \Pi_n^0$ ($n \ge 1$) in computable lockstep with the 3-tensor rank prenex ladder, yielding natural complete topological problems at $\Pi_1^0, \Sigma_2^0, \Pi_2^0, \Sigma_3^0, \Sigma_4^0$ and $\Sigma_1^1$-complete mapping-degree chains.

2. **The $\mathrm{SL}_3(\mathbb{Z})$ Coherence / $F_2 \times F_2$ Structural Wall (§2).** Addressing Detinko's open problem on the decidability of arithmeticity in $\mathrm{SL}_3(\mathbb{Z})$—the sole open dimension between decidable $\mathrm{SL}_2(\mathbb{Z})$ and undecidable $\mathrm{SL}_d(\mathbb{Z})$ for $d \ge 4$ (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, extending Peng `[Hexagon 2612.02544]`)—we prove completely from scratch:
   - **Sharp $F_2 \times F_2$ Non-Embeddability, Centralizer Rigidity, and Direct-Product Rigidity (Theorem 2.1):** While $F_2 \times F_2$ embeds in $\mathrm{SL}_d(\mathbb{Z})$ for every $d \ge 4$, $F_2 \times F_2$ **never** embeds in $\mathrm{SL}_3(\mathbb{C})$. More strongly, for **every** non-solvable subgroup $H \le \mathrm{SL}_3(\mathbb{C})$, its centralizer $C_{\mathrm{SL}_3(\mathbb{C})}(H)$ is **abelian** (either $Z(\mathrm{SL}_3) \cong \mathbb{Z}/3\mathbb{Z}$ or $\mathbb{G}_m(\mathbb{C})$). While non-virtually-abelian solvable direct products such as $\mathrm{BS}(1, 8) \times \mathrm{BS}(1, 8)$ **do** embed in $\mathrm{SL}_3(\mathbb{Q})$, integrality blocks them over $\mathbb{Z}$: **every** direct product $H_1 \times H_2 \le \mathrm{SL}_3(\mathbb{Z})$ has at least one factor virtually abelian.
   - **Structural Obstruction to Mihailova-Type Undecidability (Corollary 2.2):** No Mihailova fiber-product reduction (including `[Hexagon 2612.02544]`, `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, right-angled Artin groups containing an induced $C_4$, or braid groups $B_n$ for $n \ge 4$) can ever embed into $\mathrm{SL}_3(\mathbb{Z})$. Cross-combining with `[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`, $\mathrm{SL}_3(\mathbb{Z})$ sits strictly on the **Rank-2 Lattice / Coherence Wall**.
   - **Exhaustive Zariski-Closure Classification & Decidability of All Proper Strata (Theorem 2.3):** We classify all connected $\mathbb{Q}$-subgroups $G^\circ \le \mathrm{SL}_3$ into five exhaustive strata (tori, solvable with nontrivial unipotent radical, reducible parabolic/Levi with semisimple part $\mathrm{SL}_2$, orthogonal groups $\mathrm{SO}(Q)$ of indefinite ternary quadratic forms $Q$, and full $\mathrm{SL}_3$). We prove that arithmeticity is **decidable** on every proper stratum—including $\mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2$ (via a self-contained relator-evaluation criterion) and $\mathrm{SO}(Q)(\mathbb{Z})$ (via exact Dirichlet–Poincaré fundamental polygons in $\mathbb{H}^2$, connecting $\mathrm{SO}(Q)$ directly to the $\chi > 0 / \chi = 0 / \chi < 0$ 2-orbifold trichotomy)—isolating the **full Zariski-dense stratum $G^\circ = \mathrm{SL}_3$** as the unique remaining open core of Detinko's problem.

---

## Master Status Table

| # | Result | Status | Exact Dependencies |
|---|---|---|---|
| Lem 1.1 | Local-global solubility multiplier $H(z) = (z^2-2)(z^2-17)(z^2-34)$ has no $\mathbb{Q}$-root and a root in every $\mathbb{Q}_v$ ($v \in M_{\mathbb{Q}}$) | **PROVED** | Self-contained (Hensel's lemma + quadratic reciprocity) |
| Lem 1.2 | Mapping-degree set $D(M, N)$ is uniformly c.e. for any finite triangulated closed oriented $d$-manifolds $M, N$ | **PROVED** | Self-contained (simplicial approximation) |
| Thm 1.1 | Three-Way Universality Equivalence over $\mathbb{Q}$ and $\mathbb{Z}$: 3-tensor affine-line rank charts $\equiv$ $D(M, N^9) \cap \mathbb{Z}_{\ge 1}$ $\equiv$ $\Sigma_1^0$ (with explicit effective compilers; Boolean closure $= k$-c.e.) | **PROVED MODULO** | MRDP, Bhargava–Burungale ($\mathbb{Q}$), Shitov Thm 2 ($\mathbb{Z}$), `[Hexagon 2612.04005]` / `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]`; constant border rank $r$ & defect $\in \{0, 1\}$ modulo `[Hexagon 2612.03193]` |
| Thm 1.2 | Positive-characteristic global-field transfer: $\mathbb{N}$-traces of $R$-family 3-tensor rank charts $= \{A : A \le_e R^\circ\}$; matches $\{D(M, N^9) \cap \mathbb{Z}_{\ge 1}\}$ iff $R^\circ$ is c.e.; non-c.e. $R \subset \mathbb{F}_q(t)$ realizes degrees $> 0'$ unreachable by any finite-CW $D(M, N)$ | **PROVED MODULO** | Shitov Thm 2, Goel `[Hexagon 2612.04094]` Thm A, Demeyer, `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]`, `[Hexagon 2612.04005]` |
| Thm 1.3 | Topological–Tensor Arithmetical Hierarchy: computable bi-translation between $\Sigma_n^0$ arithmetic, tensor-prenex $\Sigma_n(\mathbb{Q})$, and topological-degree prenex $\Sigma_n(N^9)$ for every $n \ge 1$ | **PROVED MODULO** | Thm 1.1, `[MathProofs: PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy]` |
| Cor 1.4 | Rice-type mapping-degree completeness at $\Pi_1^0, \Sigma_2^0, \Pi_2^0, \Sigma_3^0, \Sigma_4^0$ and $\Sigma_1^1$-complete mapping-degree chains | **PROVED MODULO** | Thm 1.1, Kleene, Soare |
| Thm 2.1(a) | $F_2 \times F_2 \hookrightarrow \mathrm{SL}_d(\mathbb{Z})$ for every $d \ge 4$ | **PROVED** | Self-contained (Sanov ping-pong lemma) |
| Thm 2.1(b) | Centralizer Rigidity: for every non-solvable $H \le \mathrm{SL}_3(\mathbb{C})$, $C_{\mathrm{SL}_3(\mathbb{C})}(H)$ is abelian ($\mathbb{Z}/3\mathbb{Z}$ or $\mathbb{G}_m(\mathbb{C})$); hence $F_2 \times F_2 \not\hookrightarrow \mathrm{SL}_3(\mathbb{C})$ | **PROVED** | Completely self-contained (Schur's lemma + cocycle uniqueness) |
| Prop 2.1' | Sharp $\mathbb{Q}$ vs. $\mathbb{Z}$ contrast: $\mathrm{BS}(1, 8) \times \mathrm{BS}(1, 8) \hookrightarrow \mathrm{SL}_3(\mathbb{Q})$ (and $\mathrm{SL}_3(\mathbb{Z}[1/2])$) | **PROVED** | Completely self-contained (explicit matrices) |
| Thm 2.1(c) | Direct-Product Rigidity in $\mathrm{SL}_3(\mathbb{Z})$: every $H_1 \times H_2 \le \mathrm{SL}_3(\mathbb{Z})$ has at least one factor virtually abelian | **PROVED** | Completely self-contained (Thm 2.1(b) + Lie–Kolchin + root spaces + cubic integrality) |
| Cor 2.2 | Structural Obstruction: no Mihailova / Peng / $A(C_4)$ / $B_{\ge 4}$ reduction embeds in $\mathrm{SL}_3(\mathbb{Z})$ | **PROVED** | Immediate from Thm 2.1(b)–(c) (contextualized via `[Hexagon 2612.02544]`, `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, `[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`) |
| Thm 2.3(a) | Exhaustive 5-stratum classification of connected $\mathbb{Q}$-subgroups $G^\circ \le \mathrm{SL}_3$ | **PROVED** | Completely self-contained (Levi decomposition + $\mathfrak{sl}_2$ representation theory + rank-$2$ semisimple classification) |
| Thm 2.3(b) | Decidability of arithmeticity on all solvable and reducible/parabolic strata (tori, nilpotent/polycyclic, $\mathrm{SL}_2(\mathbb{Z})$, and $\mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2$) | **PROVED** | Self-contained for $\mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2$ (relator-evaluation criterion); classical algorithms for tori, polycyclic, and virtually free groups (and Derksen–Jeandel–Koiran for Zariski closure) |
| Thm 2.3(c) | Decidability of arithmeticity on $\mathrm{SO}(Q)(\mathbb{Z})$ for every indefinite ternary quadratic form $Q$ (and $\chi > 0 / \chi = 0 / \chi < 0$ geometric correspondence) | **PROVED MODULO** | Classical Siegel finite-sidedness & Poincaré Polygon Theorem (Beardon; Epstein–Petronio) + Tarski–Seidenberg |
| Open 2.4 | Decidability of arithmeticity for Zariski-dense finitely generated subgroups of $\mathrm{SL}_3(\mathbb{Z})$ (and coherence / subgroup membership of $\mathrm{SL}_3(\mathbb{Z})$) | **OPEN** | Sole remaining stratum of Detinko's problem |

---

## 1. The Universal Topological–Multilinear–Arithmetic Realization Theorem

### 1.1 Preliminaries: 3-Tensor Rank Charts, Local-Global Defect, and Mapping-Degree Sets

Let $R$ be a commutative unital ring. The **tensor rank** $\operatorname{rank}_R(T)$ of a 3-tensor $T \in R^{a} \otimes R^{b} \otimes R^{c}$ is the least $r \ge 0$ such that $T = \sum_{t=1}^r u_t \otimes v_t \otimes w_t$ with $u_t \in R^a, v_t \in R^b, w_t \in R^c$. For a 1-parameter family $T(x)$ of fixed format $a \times b \times c$ with polynomial entries in $R[x]$ and a threshold $r \in \mathbb{N}$, its **$\mathbb{N}$-trace sublevel rank chart** is
$$\mathrm{Ch}_R(T, r) := \{n \in \mathbb{N} : \operatorname{rank}_R(T(n)) \le r\},$$
where $\mathbb{N} = \mathbb{Z}_{\ge 0}$. The family is a **single-occurrence affine line** if $T(x) = T_0 + x E$ where $T_0$ has entries in $\{0, \pm 1\}$ and $E = e_i \otimes e_j \otimes e_k$ is a single standard basis rank-$1$ tensor.

Over $\mathbb{Q}$, let $M_{\mathbb{Q}} = \{\infty\} \cup \{p : p \text{ prime}\}$ denote the set of places of $\mathbb{Q}$, with completions $\mathbb{Q}_\infty = \mathbb{R}$ and $\mathbb{Q}_p$. For any rational 3-tensor $T \in \mathbb{Q}^a \otimes \mathbb{Q}^b \otimes \mathbb{Q}^c$, the **algebraic border rank** $\operatorname{brank}_{\overline{\mathbb{Q}}}(T)$ is the least $r$ such that $T$ lies in the Zariski-closed secant variety $\sigma_r \subset \overline{\mathbb{Q}}^{a \times b \times c}$, and the **local-global rank defect** is
$$\Delta_{\mathrm{LG}}(T) := \operatorname{rank}_{\mathbb{Q}}(T) - \max_{v \in M_{\mathbb{Q}}} \operatorname{rank}_{\mathbb{Q}_v}(T) \ge 0.$$

In topology, for closed connected oriented $d$-manifolds $M$ and $N$, the **mapping-degree set** is
$$D(M, N) := \{\deg(f) \in \mathbb{Z} : f : M \to N \text{ is continuous}\}.$$
Since the constant map has degree $0$, we always have $0 \in D(M, N)$. By `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` (`[Hexagon 2612.04005]`), there exists a single fixed closed connected oriented aspherical 9-manifold $N^9$ such that, as $M$ varies over closed connected oriented 9-manifolds, $D(M, N^9)$ realizes **precisely all computably enumerable subsets of $\mathbb{Z}$ containing $0$** (and effectively: given a c.e. index $e$ for a set $W_e \subseteq \mathbb{Z}$ with $0 \in W_e$, one effectively constructs a finite triangulation of a closed connected oriented 9-manifold $M_e$ with $D(M_e, N^9) = W_e$). Consequently, the shifted positive degree set
$$D^+(M, N^9) := \{n \in \mathbb{N} : n + 1 \in D(M, N^9)\}$$
realizes **every** c.e. subset of $\mathbb{N}$ (without any $0 \in A$ restriction), while $D(M, N^9) \cap \mathbb{N}$ realizes every c.e. subset of $\mathbb{N}$ containing $0$.

We record two self-contained lemmas needed for Theorem 1.1.

**Lemma 1.1 (Everywhere-Locally-Solvable Rational Obstruction Polynomial — PROVED).**
*The polynomial*
$$H(z) := (z^2 - 2)(z^2 - 17)(z^2 - 34) \in \mathbb{Z}[z]$$
*has no root in $\mathbb{Q}$, yet has a root in $\mathbb{Q}_v$ for every place $v \in M_{\mathbb{Q}}$.*

*Proof.* None of $2, 17, 34$ is a rational square, so $H(z) \ne 0$ for all $z \in \mathbb{Q}$. Over $\mathbb{R}$, $z = \sqrt{2}$ is a root. Over $\mathbb{Q}_2$, $17 \equiv 1 \pmod 8$, so $z^2 - 17$ has a root in $\mathbb{Z}_2$ by Hensel's lemma. Over $\mathbb{Q}_{17}$, since $17 \equiv 1 \pmod 8$, the Legendre symbol satisfies $\left(\frac{2}{17}\right) = 1$, so $z^2 - 2$ has a root in $\mathbb{Z}_{17}$ by Hensel's lemma. For any odd prime $p \ne 17$, we have $\gcd(34, p) = 1$ and $\left(\frac{2}{p}\right)\left(\frac{17}{p}\right) = \left(\frac{34}{p}\right)$, so at least one of $2, 17, 34$ is a quadratic residue modulo $p$, yielding a simple root of $H$ in $\mathbb{F}_p$ that lifts to $\mathbb{Z}_p$ by Hensel's lemma. $\blacksquare$

**Lemma 1.2 (Uniform Computable Enumerability of Mapping-Degree Sets — PROVED).**
*Given finite triangulations $K_M, K_N$ (with orientations) of closed connected oriented $d$-manifolds $M, N$, the mapping-degree set $D(M, N) \subseteq \mathbb{Z}$ is computably enumerable uniformly in $(K_M, K_N)$.*

*Proof.* By the simplicial approximation theorem, every continuous map $f : M \to N$ is homotopic to a simplicial map $g : \mathrm{sd}^k(K_M) \to K_N$ from the $k$-th barycentric subdivision of $K_M$ to $K_N$ for some $k \ge 0$, and homotopic maps have the same degree. Conversely, every simplicial map $g : \mathrm{sd}^k(K_M) \to K_N$ is continuous. For each $k = 0, 1, 2, \dots$, the triangulation $\mathrm{sd}^k(K_M)$ is finite and effectively computable from $K_M$, there are finitely many simplicial maps $g : \mathrm{sd}^k(K_M) \to K_N$, and for each $g$ the induced chain map $g_\# : C_d(\mathrm{sd}^k(K_M); \mathbb{Z}) \to C_d(K_N; \mathbb{Z})$ sends the fundamental cycle $[M]_k$ to $\deg(g) \cdot [N]$, allowing $\deg(g) \in \mathbb{Z}$ to be computed directly by integer arithmetic. Enumerating $k$ and $g$ yields a uniform c.e. enumeration of $D(M, N)$. $\blacksquare$

---

### 1.2 Theorem 1.1: Three-Way Universality Equivalence over $\mathbb{Q}$ and $\mathbb{Z}$

**Theorem 1.1 (Three-Way Universality Equivalence — PROVED MODULO MRDP, Bhargava–Burungale, Shitov Thm 2, `[Hexagon 2612.04005]`; gap-1 & constant border-rank refinement PROVED MODULO `[Hexagon 2612.03193]`).**
*Let $N^9$ be the fixed closed connected oriented aspherical 9-manifold of `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` (`[Hexagon 2612.04005]`). The following four classes of subsets $A \subseteq \mathbb{N}$ coincide identically, with explicit effective compilers in every direction:*

1. *(Rational 3-tensor affine-line rank charts)* Sets of the form $\{n \in \mathbb{N} : \operatorname{rank}_{\mathbb{Q}}(T_0 + n E) \le r\}$ for a single-occurrence integer affine line $T_0 + x E$ satisfying $\operatorname{rank}_{\mathbb{Q}_v}(T_0 + n E) = r$ for **every** place $v \in M_{\mathbb{Q}}$ and every $n \in \mathbb{N}$ (and, modulo `[Hexagon 2612.03193]` / `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`, simultaneously having constant algebraic border rank $\operatorname{brank}_{\overline{\mathbb{Q}}}(T_0 + n E) = r$ and local-global defect $\Delta_{\mathrm{LG}}(T_0 + n E) = \mathbf{1}_{n \notin A} \in \{0, 1\}$);
2. *(Integral 3-tensor affine-line rank charts)* Sets of the form $\{n \in \mathbb{N} : \operatorname{rank}_{\mathbb{Z}}(T_0 + n E) \le r\}$ for a single-occurrence integer affine line $T_0 + x E$;
3. *(Universal 9-manifold mapping-degree sets)* Shifted positive mapping-degree sets $D^+(M, N^9) = \{n \in \mathbb{N} : n + 1 \in D(M, N^9)\}$ as $M$ ranges over closed connected oriented 9-manifolds (equivalently, for subsets $A \subseteq \mathbb{N}$ containing $0$, the nonnegative degree sets $D(M, N^9) \cap \mathbb{N}$);
4. *(Arithmetical c.e. sets)* Computably enumerable ($\Sigma_1^0$) subsets of $\mathbb{N}$.

*Furthermore, the Boolean closures of classes (1)–(4)—which for (1) coincide with the $\mathbb{N}$-traces of full 3-tensor rank charts $\{n \in \mathbb{N} : \operatorname{rank}_{\mathbb{Q}}(T(n)) \in S\}$ ($S \subseteq \mathbb{N}$), and for (3) with finite Boolean combinations of mapping-degree sets of $N^9$—coincide identically with the Ershov difference hierarchy $\bigcup_{k \ge 1} (k\text{-c.e.}) \subsetneq \Delta_2^0$.*

*Proof.* We construct explicit effective compilers cycling through $(1) \to (4) \to (1)$, $(2) \leftrightarrow (4)$, and $(3) \leftrightarrow (4)$.

- **$(1) \to (4)$ and $(2) \to (4)$:** Given an integer family $T(x)$ of format $a \times b \times c$ and threshold $r \in \mathbb{N}$, enumerate all tuples $(n, (u_t, v_t, w_t)_{t=1}^r)$ with $n \in \mathbb{N}$ and $u_t \in R^a, v_t \in R^b, w_t \in R^c$ (for $R = \mathbb{Q}$ or $R = \mathbb{Z}$), outputting $n$ whenever $\sum_{t=1}^r u_t \otimes v_t \otimes w_t = T(n)$. This computes a c.e. index $e$ with $W_e = \mathrm{Ch}_R(T, r)$.

- **$(4) \to (1)$:** Given a c.e. index $e$, the MRDP theorem effectively computes a polynomial $P_e(x, y_1, \dots, y_q) \in \mathbb{Z}[x, y]$ such that for all $n \in \mathbb{N}$, $n \in W_e \iff \exists y \in \mathbb{N}^q \, P_e(n, y) = 0$. Replace each $y_i \in \mathbb{N}$ by Lagrange's four-square form $y_i = \sum_{j=1}^4 z_{ij}^2$ ($z_{ij} \in \mathbb{Z}$), and substitute the existential definition $\Phi_{\mathbb{Z}}(z)$ of $\mathbb{Z}$ in $\mathbb{Q}$ (Bhargava–Burungale, arXiv:2611.16130) for each integer variable. This yields a finite integer polynomial system $F_e(x, w) = (F_{e,1}, \dots, F_{e,k}) = 0$ such that for every $n \in \mathbb{N}$,
  $$n \in W_e \iff \exists w \in \mathbb{Q}^s \, F_e(n, w) = 0.$$
  Now introduce one fresh variable $z$ and form the multiplied system
  $$G_e(x, w, z) := \bigl(F_{e,1}(x, w) \cdot H(z), \dots, F_{e,k}(x, w) \cdot H(z)\bigr) = 0,$$
  where $H(z) = (z^2 - 2)(z^2 - 17)(z^2 - 34)$ from Lemma 1.1.
  - Over $\mathbb{Q}$, $H(z) \ne 0$ for all $z \in \mathbb{Q}$, so $\exists (w, z) \in \mathbb{Q}^{s+1} \, G_e(n, w, z) = 0 \iff \exists w \in \mathbb{Q}^s \, F_e(n, w) = 0 \iff n \in W_e$.
  - Over **every** completion $\mathbb{Q}_v$ ($v \in M_{\mathbb{Q}}$), Lemma 1.1 provides $z_v \in \mathbb{Q}_v$ with $H(z_v) = 0$, so $(w, z) = (0, z_v)$ solves $G_e(n, w, z) = 0$ identically for all $n \in \mathbb{N}$.

  Apply the field-uniform pinned minrank compiler (Theorem 1.3 of the Universal Geometry–Logic Dictionary) to $G_e(x, w, z) = 0$. This effectively produces a single-occurrence integer affine line $T_e(x) = T_0 + x E$ and threshold $r = n_0 + 2m_0$ such that for **every** field $K$ and every $n \in \mathbb{N}$, $\operatorname{rank}_K(T_0 + n E) \ge r$ with equality iff $G_e(n, w, z) = 0$ is solvable over $K$. Hence $\operatorname{rank}_{\mathbb{Q}_v}(T_0 + n E) = r$ for every $v \in M_{\mathbb{Q}}$ and every $n \in \mathbb{N}$, while $\operatorname{rank}_{\mathbb{Q}}(T_0 + n E) = r \iff n \in W_e$.

  If instead we apply the pinned sparse binary gate gadget of `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]` (pinning `[Hexagon 2612.03193]`) to $G_e(x, w, z) = 0$, we obtain a single-occurrence affine line $T_0 + x E$ whose algebraic border rank is identically $r$ and whose rank over every field lies in $\{r, r+1\}$. Since $r = \operatorname{brank}_{\overline{\mathbb{Q}}}(T_0 + n E) \le \operatorname{rank}_{\mathbb{Q}_v}(T_0 + n E) = r$ for all $v \in M_{\mathbb{Q}}$, we obtain $\operatorname{rank}_{\mathbb{Q}}(T_0 + n E) = r + \mathbf{1}_{n \notin W_e}$, so $\Delta_{\mathrm{LG}}(T_0 + n E) = \mathbf{1}_{n \notin W_e} \in \{0, 1\}$.

- **$(4) \to (2)$:** Apply MRDP + Lagrange four-squares over $\mathbb{Z}$ and compile via pinned Shitov (arXiv:1611.01559, Thm 2; single-occurrence pin check in the Universal Geometry–Logic Dictionary, Theorem 1.9), yielding a single-occurrence integer affine line $T_0 + x E$ and threshold $r$ with $\operatorname{rank}_{\mathbb{Z}}(T_0 + n E) \le r \iff n \in W_e$.

- **$(3) \to (4)$:** Immediate from Lemma 1.2 applied to $(K_M, K_{N^9})$ (with a fixed triangulation $K_{N^9}$ of $N^9$).

- **$(4) \to (3)$:** Given a c.e. index $e$, let $e'$ be a c.e. index for $W_{e'} := \{0\} \cup \{n + 1 : n \in W_e\} \subseteq \mathbb{Z}$. The effective realization theorem of `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` (`[Hexagon 2612.04005]`) constructs a closed connected oriented 9-manifold $M_e$ with $D(M_e, N^9) = W_{e'}$, hence $D^+(M_e, N^9) = W_e$. (When $0 \in W_e$, taking $W_{e'} = W_e$ directly gives $D(M_e, N^9) \cap \mathbb{N} = W_e$.)

- **Boolean closures:** Full 3-tensor rank charts $\{n \in \mathbb{N} : \operatorname{rank}_{\mathbb{Q}}(T(n)) \in S\}$ coincide with finite Boolean combinations of sublevel rank charts (Theorem 1.5 of the Universal Geometry–Logic Dictionary), hence with finite Boolean combinations of $\Sigma_1^0$ sets—the Ershov difference hierarchy $\bigcup_{k \ge 1} (k\text{-c.e.}) \subsetneq \Delta_2^0$. Composing the compilers above yields the same Boolean closure for $D^+(M, N^9)$. $\blacksquare$

---

### 1.3 Theorem 1.2: Positive-Characteristic Global-Field Transfer and the Non-c.e. Subring Separation

Let $K = \mathbb{F}_q(C)$ be a global function field of characteristic $p > 0$ (the function field of a smooth projective geometrically integral curve $C/\mathbb{F}_q$ of genus $g$). Fix a computable presentation of $K$, so every subset $Y \subseteq K^m$ has a Gödel code set $\ulcorner Y \urcorner \subseteq \mathbb{N}$; in particular, each subring $R \subseteq K$ has code set $R^\circ := \ulcorner R \urcorner \subseteq \mathbb{N}$. Recall that $A \le_e B$ denotes **enumeration reducibility** ($A$ is c.e. relative to any enumeration of the positive information in $B$), and $K_{B}$ denotes the **enumeration jump** of $B$ (computably isomorphic to the halting problem relative to $B$, or more precisely the universal $B$-c.e. set $\{(e, x) : x \in \Phi_e(B)\}$).

For any infinite subring $R \subseteq K$, fix a transcendental element $u \in R$ (such $u$ exists since $R$ is infinite and the constant field $\mathbb{F}_q$ is finite). Define the **$\mathbb{N}$-trace** of an $R$-family 3-tensor rank chart $(T(x), r)$ along the geometric progression $x = u^n$ to be
$$\mathrm{Ch}_{R, u}(T, r) := \{n \in \mathbb{N} : \operatorname{rank}_R(T(u^n)) \le r\}.$$

**Theorem 1.2 (Positive-Characteristic Global-Field Transfer & Non-c.e. Separation — PROVED MODULO Shitov Thm 2, Goel `[Hexagon 2612.04094]` Thm A, Demeyer, `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]`, `[Hexagon 2612.04005]`).**
*Let $K = \mathbb{F}_q(C)$ be a global function field of characteristic $p > 0$, let $R \subseteq K$ be any infinite subring, and let $u \in R$ be transcendental over $\mathbb{F}_q$.*

1. *(Exact characterization of $R$-family 3-tensor rank charts)* The sublevel 3-tensor rank charts of $R$-families are **exactly** the subsets $Y \subseteq R^m$ satisfying $\ulcorner Y \urcorner \le_e R^\circ$. In particular, the $\mathbb{N}$-traces $\mathrm{Ch}_{R, u}(T, r)$ as $(T, r)$ ranges over $R$-families are **exactly** the subsets $A \subseteq \mathbb{N}$ with $A \le_e R^\circ$, and the fixed-format 3-tensor rank decision problem over $R$ is computably isomorphic to the enumeration jump $K_{R^\circ}$.
2. *(Exact topological-matching criterion)* The class of $\mathbb{N}$-traces $\{\mathrm{Ch}_{R, u}(T, r)\}$ coincides with the topological mapping-degree class $\{D^+(M, N^9) : M \text{ closed oriented } 9\text{-manifold}\}$ **if and only if** $R^\circ$ is computably enumerable.
3. *(Strict Turing-degree separation for non-c.e. subrings)* If $R^\circ$ is **not** computably enumerable (for instance, the ring of $S$-integers $\mathcal{O}_{K, S} = \mathbb{F}_q[t][\{\pi^{-1} : \pi \in S\}]$ for any non-c.e. set $S$ of monic irreducibles in $\mathbb{F}_q[t]$), then:
   - There exists a fixed-format $R$-family 3-tensor $T(x)$ and threshold $r$ whose $\mathbb{N}$-trace $\mathrm{Ch}_{R, u}(T, r)$ is **not** $\Sigma_1^0$, hence is **unreachable** as $D^+(M, N)$ (or $D(M, N) \cap \mathbb{N}$) for **any** finite CW complexes or closed oriented manifolds $M, N$ of **any** dimension;
   - As $R$ varies over infinite subrings of a fixed $K$, the Turing degrees of fixed-format 3-tensor rank over $R$ realize **every** Turing degree $\ge 0'$, strictly exceeding the $0'$ ceiling of single-manifold mapping-degree realization.

*Proof.*
(1) By Theorem 2.3 of the Universal Geometry–Logic Dictionary (combining pinned Shitov Thm 2 with `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]`, which descends Goel's uniform genus-bounded existential definition of $\mathbb{F}_p[u]$ from `[Hexagon 2612.04094]` Thm A to arbitrary subrings $R \subseteq K$ using quadratic reciprocity for odd $p$ and Artin–Schreier trace additivity for $p = 2$, together with Demeyer's Diophantine coding over $\mathbb{F}_p[u]$), the sublevel 3-tensor rank charts of $R$-families are precisely the Diophantine subsets of $R^m$, which are precisely the subsets $Y \subseteq R^m$ with $\ulcorner Y \urcorner \le_e R^\circ$. Since $n \mapsto u^n$ is a computable injection $\mathbb{N} \hookrightarrow R$ with image $\{u^n : n \in \mathbb{N}\}$ Diophantine in $\mathbb{F}_p[u]$ (hence in $R$), for any $A \subseteq \mathbb{N}$ we have $A \le_e R^\circ \iff \ulcorner \{u^n : n \in A\} \urcorner \le_e R^\circ \iff \{u^n : n \in A\}$ is a sublevel 3-tensor rank chart over $R$. The computable isomorphism of fixed-format 3-tensor rank over $R$ with $K_{R^\circ}$ follows identically.

(2) By Theorem 1.1, $\{D^+(M, N^9)\} = \Sigma_1^0$. By (1), $\{\mathrm{Ch}_{R, u}(T, r)\} = \{A \subseteq \mathbb{N} : A \le_e R^\circ\}$.
- If $R^\circ$ is c.e., then every $A \le_e R^\circ$ is c.e. ($\Sigma_1^0$), and conversely every $\Sigma_1^0$ set satisfies $A \le_e R^\circ$, so the two classes coincide.
- Conversely, if $\{A : A \le_e R^\circ\} = \Sigma_1^0$, then since $R^\circ \le_e R^\circ$, we have $R^\circ \in \Sigma_1^0$.

(3) If $R^\circ \notin \Sigma_1^0$, then taking $A = R^\circ$ in (1) yields an $R$-family $(T, r)$ with $\mathrm{Ch}_{R, u}(T, r) = R^\circ \notin \Sigma_1^0$. By Lemma 1.2 (which extends verbatim to finite CW complexes by cellular/simplicial approximation on finite simplicial complexes homotopy-equivalent to them), $D(M, N)$ is $\Sigma_1^0$ for every pair of finite CW complexes or closed manifolds $(M, N)$ of any dimension; hence $R^\circ$ cannot be realized by any such $D(M, N)$. For $K = \mathbb{F}_q(t)$ and $R = \mathcal{O}_{K, S}$ with $S$ any set of monic irreducibles, we have $\pi \in S \iff \pi^{-1} \in R$ and $f/g \in R \iff$ all irreducible factors of $g$ lie in $S$, so $R^\circ \equiv_e S^\circ$. Choosing $S$ to encode $X \oplus \overline{X}$ for an arbitrary $X \subseteq \mathbb{N}$ gives $\deg_T(K_{R^\circ}) = \deg_T(X')$, realizing every Turing degree $\ge 0'$ (by Friedberg's jump inversion theorem). $\blacksquare$

---

### 1.4 Theorem 1.3 & Corollary 1.4: The Topological–Tensor Arithmetical Hierarchy

For a fixed computable pairing bijection $\langle \cdot, \dots, \cdot \rangle : \mathbb{N}^m \to \mathbb{N}$, define a **topological-degree prenex $\Sigma_n$-sentence** ($n \ge 1$) over the fixed aspherical 9-manifold $N^9$ to be a sentence of the form
$$\exists x_1 \, \forall x_2 \, \exists x_3 \cdots Q_{n-1} x_{n-1} \, \mathcal{D}_M(x_1, \dots, x_{n-1}),$$
where each $x_i$ ranges over $\mathbb{N}$, $M$ is a closed connected oriented 9-manifold (specified by a finite triangulation), and the matrix $\mathcal{D}_M(x_1, \dots, x_{n-1})$ is
- $[\langle x_1, \dots, x_{n-1} \rangle + 1 \in D(M, N^9)]$ when $n$ is odd, and
- $[\langle x_1, \dots, x_{n-1} \rangle + 1 \notin D(M, N^9)]$ when $n$ is even.

(Equivalently, using a computable family $k \mapsto M_k$ of closed oriented 9-manifolds, one may write $[d \in D(M_k, N^9)]$ with $k, d$ computable functions of $(x_1, \dots, x_{n-1})$.) Recall likewise from Section 3.1 of the Universal Geometry–Logic Dictionary that a **tensor-prenex $\Sigma_n$-sentence** over $\mathbb{Q}$ has $n - 1$ alternating parameter quantifiers over $\mathbb{Q}$ (or $\mathbb{N}$) followed by $[\operatorname{rank}_{\mathbb{Q}} T(c) \le r]$ ($n$ odd) or $[\operatorname{rank}_{\mathbb{Q}} T(c) > r]$ ($n$ even).

**Theorem 1.3 (Topological–Tensor Arithmetical Hierarchy — PROVED MODULO Theorem 1.1 & `[MathProofs: PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy]`).**
*For every $n \ge 1$, there are explicit computable truth-preserving translations between:*
1. *Arithmetical $\Sigma_n^0$ sentences in $\mathrm{Th}(\mathbb{N}, +, \cdot)$;*
2. *Tensor-prenex $\Sigma_n$-sentences over $\mathbb{Q}$;*
3. *Topological-degree prenex $\Sigma_n$-sentences over the single fixed aspherical 9-manifold $N^9$.*

*Consequently, for every $n \ge 1$, the set of true topological-degree prenex $\Sigma_n$-sentences over $N^9$ is **$\Sigma_n^0$-complete** (and its dual $\Pi_n$ fragment is **$\Pi_n^0$-complete**), climbing the entire arithmetical hierarchy in lockstep with the 3-tensor rank ladder.*

*Proof.* The computable equivalence $(1) \leftrightarrow (2)$ is Corollary 3.2(a) of the Universal Geometry–Logic Dictionary (combining Theorem 3.1 with `[MathProofs: PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy]`). For $(1) \leftrightarrow (3)$:
- **$(3) \to (1)$:** By Lemma 1.2, $d \in D(M, N^9)$ is $\Sigma_1^0$ uniformly in $(M, d)$, and $d \notin D(M, N^9)$ is $\Pi_1^0$. Appending the innermost $\exists$ block (for $n$ odd) or $\forall$ block (for $n$ even) to the $n - 1$ alternating quantifiers $\exists x_1 \forall x_2 \dots Q_{n-1} x_{n-1}$ produces an equivalent $\Sigma_n^0$ arithmetical sentence.
- **$(1) \to (3)$:** Every $\Sigma_n^0$ sentence is computably equivalent to $\exists x_1 \forall x_2 \dots Q_{n-1} x_{n-1} \, R(x_1, \dots, x_{n-1})$, where $R$ is $\Sigma_1^0$ (when $n$ is odd) or $\Pi_1^0$ (when $n$ is even). Set $A := \{\langle x_1, \dots, x_{n-1} \rangle : R(x_1, \dots, x_{n-1})\}$ when $n$ is odd, and $A := \{\langle x_1, \dots, x_{n-1} \rangle : \neg R(x_1, \dots, x_{n-1})\}$ when $n$ is even. In both cases $A \subseteq \mathbb{N}$ is $\Sigma_1^0$ (effectively from the input sentence). Applying the $(4) \to (3)$ compiler of Theorem 1.1 produces a closed oriented 9-manifold $M$ with $D^+(M, N^9) = A$, giving the exact equivalent topological-degree prenex $\Sigma_n$-sentence. $\blacksquare$

**Corollary 1.4 (Rice-Type Topological-Degree Completeness & $\Sigma_1^1$ Chains — PROVED MODULO Theorem 1.1, Kleene, Soare).**
*For closed connected oriented 9-manifolds $M$ (given by finite triangulations), the following mapping-degree properties into the fixed target $N^9$ are many-one complete for the stated levels:*
- **$\Pi_1^0$-complete:** $D(M, N^9) = \{0\}$ (no nonzero-degree map $M \to N^9$ exists);
- **$\Sigma_2^0$-complete:** $D(M, N^9)$ is finite (bounded mapping degrees);
- **$\Pi_2^0$-complete:** $D(M, N^9)$ is infinite; also $D(M, N^9) \supseteq \mathbb{Z}_{\ge 0}$ (all nonnegative degrees realized);
- **$\Sigma_3^0$-complete:** $D(M, N^9) \cap \mathbb{Z}_{\ge 0}$ is cofinite (all sufficiently large degrees realized); also $D(M, N^9)$ is decidable;
- **$\Sigma_4^0$-complete:** $D(M, N^9) \equiv_T \emptyset'$;
- **$\Sigma_1^1$-complete:** Existence of an infinite degree chain $\{M : \exists (c_i)_{i \ge 0} \in \mathbb{N}^{\mathbb{N}} \, \forall i \, [\langle c_i, c_{i+1} \rangle + 1 \in D(M, N^9)]\}$.

*Proof.* By Theorem 1.1, $M \mapsto D^+(M, N^9)$ and $e \mapsto M_e$ are effective reductions in both directions between closed oriented 9-manifolds and c.e. indices $e \mapsto W_e$. Hence for every index-set property $\mathcal{P}$ of c.e. sets, $\{M : D^+(M, N^9) \in \mathcal{P}\} \equiv_m \{e : W_e \in \mathcal{P}\}$, transferring the classical index-set completeness results (Soare) and Kleene's $\Sigma_1^1$ infinite-chain normal form verbatim. $\blacksquare$

---

## 2. The $\mathrm{SL}_3(\mathbb{Z})$ Coherence / $F_2 \times F_2$ Structural Wall

In `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]` (extending Peng `[Hexagon 2612.02544]` from $d \ge 6$ down to $d \ge 4$), it is proved that deciding arithmeticity (finite index in $\mathrm{SL}_d(\mathbb{Z})$) for Zariski-dense finitely generated subgroups of $\mathrm{SL}_d(\mathbb{Z})$ is **undecidable for every $d \ge 4$**. Since arithmeticity in $\mathrm{SL}_2(\mathbb{Z})$ is decidable (as $\mathrm{SL}_2(\mathbb{Z})$ is virtually free), **$\mathrm{SL}_3(\mathbb{Z})$ is the sole remaining open case of Detinko's problem**.

We now prove from scratch why the Mihailova / $F_2 \times F_2$ undecidability engine hits an impassable algebraic wall at $d = 3$, and we classify every Zariski-closure stratum of $\mathrm{SL}_3(\mathbb{Z})$ to isolate the exact remaining open core.

### 2.1 Theorem 2.1: Sharp $F_2 \times F_2$ Non-Embeddability, Centralizer Rigidity, and Direct-Product Rigidity

**Theorem 2.1 (Sharp $F_2 \times F_2$ Wall & Centralizer/Direct-Product Rigidity in $\mathrm{SL}_3$ — PROVED, completely self-contained).**
*(a) **Embedding for $d \ge 4$:** The direct product $F_2 \times F_2$ of two non-abelian free groups embeds in $\mathrm{SL}_d(\mathbb{Z})$ for every $d \ge 4$.*

*(b) **Centralizer Rigidity in $\mathrm{SL}_3(\mathbb{C})$:** For **every** non-solvable subgroup $H \le \mathrm{SL}_3(\mathbb{C})$, its centralizer $C_{\mathrm{SL}_3(\mathbb{C})}(H)$ is **abelian**. More precisely:*
- *if $H$ acts irreducibly on $\mathbb{C}^3$, or acts reducibly without a $2 + 1$ direct-sum splitting, then $C_{\mathrm{SL}_3(\mathbb{C})}(H) = Z(\mathrm{SL}_3(\mathbb{C})) \cong \mathbb{Z}/3\mathbb{Z}$;*
- *if $H$ acts reducibly as a direct sum $W \oplus L$ ($\dim W = 2$, $\dim L = 1$, $H|_W$ irreducible), then $C_{\mathrm{SL}_3(\mathbb{C})}(H) \cong \mathbb{G}_m(\mathbb{C})$ (specifically, $\{\operatorname{diag}(\lambda, \lambda, \lambda^{-2}) : \lambda \in \mathbb{C}^\times\}$ in a basis adapted to $W \oplus L$).*

*In particular, $F_2 \times F_2$ **never** embeds in $\mathrm{SL}_3(\mathbb{C})$ (hence never in $\mathrm{SL}_3(\mathbb{Z})$).*

*(c) **Direct-Product Rigidity in $\mathrm{SL}_3(\mathbb{Z})$:** For **every** direct product $H_1 \times H_2 \le \mathrm{SL}_3(\mathbb{Z})$, at least one of $H_1, H_2$ is **virtually abelian**.*

*Proof.*
**(a)** By Sanov's ping-pong lemma, $A = \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}$ and $B = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix}$ generate a free subgroup $F_2 \le \mathrm{SL}_2(\mathbb{Z})$: setting $U_A = \{(x, y) \in \mathbb{R}^2 : |x| > |y|\}$ and $U_B = \{(x, y) \in \mathbb{R}^2 : |y| > |x|\}$, for every $n \in \mathbb{Z} \setminus \{0\}$ and $(x, y) \in U_B$ we have $|x + 2ny| \ge 2|y| - |x| > |y|$, so $A^n(U_B) \subseteq U_A$, and symmetrically $B^n(U_A) \subseteq U_B$; hence no nontrivial reduced word in $A, B$ fixes $(1, 1)$ (or maps $U_A$ to $U_A$ when starting with $B$). For $d \ge 4$, the block-diagonal homomorphism
$$\mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z}) \hookrightarrow \mathrm{SL}_d(\mathbb{Z}), \qquad (g, h) \mapsto \operatorname{diag}(g, h, I_{d-4}),$$
restricts to an embedding $F_2 \times F_2 \hookrightarrow \mathrm{SL}_d(\mathbb{Z})$.

**(b)** Let $H \le \mathrm{SL}_3(\mathbb{C})$ be any non-solvable subgroup, acting naturally on $V = \mathbb{C}^3$.

- *Case 1: $H$ acts irreducibly on $\mathbb{C}^3$.* By Schur's lemma, every $g \in C_{\mathrm{SL}_3(\mathbb{C})}(H)$ is a scalar matrix $\lambda I_3$; since $\det(g) = \lambda^3 = 1$, we have $C_{\mathrm{SL}_3(\mathbb{C})}(H) = Z(\mathrm{SL}_3(\mathbb{C})) \cong \mathbb{Z}/3\mathbb{Z}$.

- *Case 2: $H$ preserves a $2$-dimensional subspace $W \subset \mathbb{C}^3$.* If $H|_W$ were reducible, $H$ would preserve a full flag $0 \subset V_1 \subset W \subset \mathbb{C}^3$, making $H$ conjugate into the upper triangular Borel subgroup $B_3(\mathbb{C})$, which is solvable—a contradiction. Hence $H|_W$ is **irreducible**.
  Let $g \in C_{\mathrm{SL}_3(\mathbb{C})}(H)$. Then $g(W)$ is also a $2$-dimensional $H$-invariant subspace. If $g(W) \ne W$, then $W \cap g(W)$ would be a $1$-dimensional $H$-invariant subspace of $W$, contradicting irreducibility of $H|_W$. Thus $g(W) = W$. By Schur's lemma applied to $H|_W$, $g|_W = \lambda I_W$ for some $\lambda \in \mathbb{C}^\times$, and since $\det(g) = 1$, $g$ acts on $\mathbb{C}^3 / W$ as $\lambda^{-2}$.
  Choose a basis $(w_1, w_2, v_3)$ of $\mathbb{C}^3$ with $W = \operatorname{span}(w_1, w_2)$. In this basis, every $h \in H$ and $g \in C_{\mathrm{SL}_3(\mathbb{C})}(H)$ have block forms
  $$h = \begin{pmatrix} A(h) & u(h) \\ 0 & \chi(h) \end{pmatrix}, \qquad g = \begin{pmatrix} \lambda I_2 & v \\ 0 & \lambda^{-2} \end{pmatrix},$$
  where $A(h) \in \mathrm{GL}_2(\mathbb{C})$, $u(h), v \in \mathbb{C}^2$, and $\chi(h) = \det(A(h))^{-1}$. Expanding $gh = hg$ gives the single vector equation
  $$(A(h) - \chi(h) I_2) v = (\lambda - \lambda^{-2}) u(h) \qquad \text{for all } h \in H. \tag{$\dagger$}$$
  Consider the homomorphism $\rho : C_{\mathrm{SL}_3(\mathbb{C})}(H) \to \mathbb{C}^\times$, $g \mapsto \lambda$. If $g \in \ker(\rho)$, then $\lambda = 1$, so $(\dagger)$ reads $A(h) v = \chi(h) v$ for all $h \in H$. If $v \ne 0$, then $\mathbb{C} v \subset W$ is a $1$-dimensional $H$-invariant subspace of $W$, contradicting irreducibility of $H|_W$. Hence $v = 0$ and $g = I_3$. Thus $\rho$ is **injective**, proving $C_{\mathrm{SL}_3(\mathbb{C})}(H)$ is abelian!
  More precisely:
  - If $W$ admits an $H$-invariant complement $L$, then choosing $v_3 \in L$ gives $u(h) \equiv 0$, so $(\dagger)$ forces $v = 0$ and $\rho$ is an isomorphism $C_{\mathrm{SL}_3(\mathbb{C})}(H) \cong \mathbb{G}_m(\mathbb{C})$.
  - If $W$ admits no $H$-invariant complement, then no $g \in C_{\mathrm{SL}_3(\mathbb{C})}(H)$ can have $\lambda^3 \ne 1$: otherwise, setting $w_0 := (\lambda - \lambda^{-2})^{-1} v$ in $(\dagger)$ would give $u(h) = (A(h) - \chi(h) I_2) w_0$ for all $h \in H$, which means the line $\mathbb{C}(v_3 - w_0)$ is an $H$-invariant complement to $W$, a contradiction. Thus $\lambda^3 = 1$ and $v = 0$, giving $C_{\mathrm{SL}_3(\mathbb{C})}(H) = Z(\mathrm{SL}_3(\mathbb{C})) \cong \mathbb{Z}/3\mathbb{Z}$.

- *Case 3: $H$ preserves a $1$-dimensional subspace $L \subset \mathbb{C}^3$.* Apply the outer automorphism $\theta(g) = (g^\top)^{-1}$ of $\mathrm{SL}_3(\mathbb{C})$ (which preserves centralizers, non-solvability, and splittings). Then $\theta(H)$ preserves the $2$-dimensional annihilator $L^\perp \subset (\mathbb{C}^3)^*$, reducing identically to Case 2.

Since $F_2$ is non-solvable and non-abelian, if $F_2 \times F_2 \hookrightarrow \mathrm{SL}_3(\mathbb{C})$, the second factor would lie in the centralizer of the first, forcing $F_2$ to be abelian—a contradiction.

**(c)** Let $H_1 \times H_2 \le \mathrm{SL}_3(\mathbb{Z})$. If $H_1$ is non-solvable, then $H_2 \le C_{\mathrm{SL}_3(\mathbb{C})}(H_1)$ is abelian by (b); symmetrically if $H_2$ is non-solvable, $H_1$ is abelian.

Assume therefore that **both** $H_1$ and $H_2$ are solvable. Let $K_i = \overline{H_i}^{\mathrm{Zar}} \le \mathrm{SL}_3(\mathbb{C})$ be their Zariski closures and $K_i^\circ$ their identity components. Since $H_1, H_2$ are solvable and commute elementwise, $K_1^\circ$ and $K_2^\circ$ are commuting connected solvable algebraic subgroups of $\mathrm{SL}_3(\mathbb{C})$. Hence $M := K_1^\circ K_2^\circ$ is a connected solvable algebraic subgroup of $\mathrm{SL}_3(\mathbb{C})$. By the Lie–Kolchin theorem, after conjugating in $\mathrm{GL}_3(\mathbb{C})$, we have $M \le B_3(\mathbb{C}) = T_{\mathrm{diag}} \ltimes U_3$, where $T_{\mathrm{diag}}$ is the diagonal torus of $\mathrm{SL}_3(\mathbb{C})$ and $U_3$ is the $3$-dimensional upper unitriangular Heisenberg group.

Write the Borel/Levi decompositions $K_i^\circ = T_i \ltimes U_i$, where $U_i = K_i^\circ \cap U_3$ is the unipotent radical and $T_i$ is a maximal torus of $K_i^\circ$. Since $[K_1^\circ, K_2^\circ] = 1$, $T_1 T_2$ is a torus in $B_3(\mathbb{C})$, so after a further conjugation inside $B_3(\mathbb{C})$ we may assume $T_1, T_2 \le T_{\mathrm{diag}}$, with $[T_1, U_2] = 1$, $[T_2, U_1] = 1$, and $[U_1, U_2] = 1$.

Notice that if $K_i^\circ$ is abelian, then $H_i \cap K_i^\circ$ is a finite-index abelian subgroup of $H_i$, so $H_i$ is virtually abelian. Suppose for contradiction that **neither** $K_1^\circ$ nor $K_2^\circ$ is abelian.

- *Subcase 1: $U_1$ is non-abelian.* Then $U_1$ contains two non-commuting elements $u, u' \in U_3$ whose superdiagonal pairs $(x, y), (x', y') \in \mathbb{C}^2$ are linearly independent (since $[u, u'] = I_3 + (xy' - x'y) E_{13}$). For any $h = \begin{pmatrix} t_1 & a & c \\ 0 & t_2 & b \\ 0 & 0 & t_3 \end{pmatrix} \in B_3(\mathbb{C})$ commuting with $u$ and $u'$, conjugation scales $(x, y)$ to $((t_1/t_2) x, (t_2/t_3) y)$, forcing $t_1 = t_2 = t_3 = \omega$ ($\omega^3 = 1$) and then $a y - b x = a y' - b x' = 0$, hence $a = b = 0$. Thus $C_{B_3(\mathbb{C})}(U_1) = Z(\mathrm{SL}_3(\mathbb{C})) \cdot Z(U_3)$, which is abelian, forcing $K_2^\circ$ to be abelian—contradiction.
- *Subcase 2: $U_2$ is non-abelian.* Symmetrically, $K_1^\circ$ is abelian—contradiction.
- *Subcase 3: Both $U_1$ and $U_2$ are abelian.* Let $\alpha = \epsilon_1 - \epsilon_2$, $\beta = \epsilon_2 - \epsilon_3$, and $\alpha + \beta = \epsilon_1 - \epsilon_3$ be the three roots of $T_{\mathrm{diag}}$ on $\mathfrak{u}_3 = \mathrm{Lie}(U_3) = \mathbb{C} E_{12} \oplus \mathbb{C} E_{23} \oplus \mathbb{C} E_{13}$. Since $K_i^\circ = T_i \ltimes U_i$ is non-abelian with $U_i$ abelian, $T_i$ acts nontrivially on $\mathfrak{u}_i = \mathrm{Lie}(U_i)$, so $\mathfrak{u}_i$ contains a root vector $X_i$ for some root $\gamma_i \in \{\alpha, \beta, \alpha + \beta\}$ with $\gamma_i|_{T_i} \not\equiv 1$.
  Since $[T_1, U_2] = 1$ and $[T_2, U_1] = 1$, we have $\gamma_2|_{T_1} \equiv 1$ and $\gamma_1|_{T_2} \equiv 1$; in particular $\gamma_1 \ne \gamma_2$. Since $[U_1, U_2] = 1$ and $[E_{12}, E_{23}] = E_{13} \ne 0$, we cannot have $\{\gamma_1, \gamma_2\} = \{\alpha, \beta\}$. Therefore, up to swapping $H_1 \leftrightarrow H_2$ and applying the outer automorphism $g \mapsto J(g^\top)^{-1} J^{-1}$ (which swaps $\alpha \leftrightarrow \beta$ and fixes $\alpha + \beta$), we must have
  $$\gamma_1 = \alpha = \epsilon_1 - \epsilon_2, \qquad \gamma_2 = \alpha + \beta = \epsilon_1 - \epsilon_3.$$
  Now $\gamma_2|_{T_1} \equiv 1$ means $\epsilon_1(t) = \epsilon_3(t)$ for every $t \in T_1$, so every element of $T_1$ has the form $\operatorname{diag}(s, s^{-2}, s)$ ($s \in \mathbb{C}^\times$). Take any $g \in H_1 \cap K_1^\circ$. Because $g$ is conjugate in $\mathrm{GL}_3(\mathbb{C})$ to an element of $T_1 \ltimes U_1 \le B_3(\mathbb{C})$, its eigenvalues are $s, s, s^{-2}$ for some $s \in \mathbb{C}^\times$. Because $g \in \mathrm{SL}_3(\mathbb{Z})$, its characteristic polynomial
  $$\chi_g(\lambda) = (\lambda - s)^2 (\lambda - s^{-2}) \in \mathbb{Z}[\lambda]$$
  is monic with integer coefficients.
  - If $s = s^{-2}$ (so $s^3 = 1$), then $\chi_g(\lambda) = (\lambda - s)^3 \in \mathbb{Z}[\lambda]$ gives $3s \in \mathbb{Z}$, hence $s = 1$.
  - If $s \ne s^{-2}$, then $s$ is the unique multiple root of $\chi_g$, so $\gcd(\chi_g, \chi'_g) = \lambda - s \in \mathbb{Q}[\lambda]$, forcing $s \in \mathbb{Q}$. Since both $s$ and $s^{-2}$ are algebraic integers in $\mathbb{Q}$, we obtain $s \in \mathbb{Z}^\times = \{\pm 1\}$.

  Thus for every $g \in H_1 \cap K_1^\circ$, $g^2$ has all eigenvalues equal to $1$, so $g^2 \in U_1$. Hence $H_1 \cap U_1$ has index at most $2$ in $H_1 \cap K_1^\circ$, which has finite index in $H_1$. Since $U_1$ is abelian, $H_1$ is **virtually abelian** (and symmetrically, $H_2$ is also virtually abelian). $\blacksquare$

The integrality step in Subcase 3 of Theorem 2.1(c) is **essential**: over $\mathbb{Q}$ (and already over $\mathbb{Z}[1/2]$), non-virtually-abelian solvable direct products *do* embed in $\mathrm{SL}_3$.

**Proposition 2.1' (Sharp $\mathbb{Q}$ vs. $\mathbb{Z}$ Direct-Product Contrast — PROVED).**
*The direct product $\mathrm{BS}(1, 8) \times \mathrm{BS}(1, 8)$ of two non-virtually-abelian Baumslag–Solitar groups embeds in $\mathrm{SL}_3(\mathbb{Z}[1/2]) \subset \mathrm{SL}_3(\mathbb{Q})$.*

*Proof.* Set
$$a_1 = \operatorname{diag}(2, 1/4, 2), \quad u_1 = I_3 + E_{12}, \qquad a_2 = \operatorname{diag}(2, 2, 1/4), \quad u_2 = I_3 + E_{13}.$$
Direct matrix multiplication verifies $a_1 u_1 a_1^{-1} = u_1^8$, $a_2 u_2 a_2^{-1} = u_2^8$, so $H_i := \langle a_i, u_i \rangle \cong \mathrm{BS}(1, 8) = \mathbb{Z}[1/8] \rtimes \mathbb{Z}$. Moreover, $a_1, u_1$ commute with $a_2, u_2$, and $H_1 \cap H_2 = \{I_3\}$ (if $a_1^m u_1^r = a_2^n u_2^s$, comparing diagonal entries gives $2^m = 2^n$ and $2^{-2m} = 2^n$, hence $m = n = 0$ and then $r = s = 0$). $\blacksquare$

---

### 2.2 Corollary 2.2: Structural Obstruction to Mihailova-Type Undecidability in $\mathrm{SL}_3(\mathbb{Z})$

**Corollary 2.2 (Structural Obstruction & Placement on the Coherence Wall — PROVED).**
1. *No Mihailova fiber-product construction—including Peng's reduction (`[Hexagon 2612.02544]`), the optimal $d \ge 4$ reduction of `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, any right-angled Artin group $A_\Gamma$ whose defining graph $\Gamma$ contains an induced $4$-cycle $C_4$, or any braid group $B_n$ ($n \ge 4$)—can ever embed into $\mathrm{SL}_3(\mathbb{Z})$ (or even $\mathrm{SL}_3(\mathbb{C})$).*
2. *Cross-combining with `[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]` (decidable subgroup membership $\iff$ coherence for Artin groups), the linear-group family $\mathrm{SL}_d(\mathbb{Z})$ exhibits the sharp three-regime profile:*
   - *$d = 2$: virtually free $\implies$ **coherent**, subgroup membership decidable, arithmeticity decidable;*
   - *$d = 3$: **avoids $F_2 \times F_2$** (and all non-virtually-abelian direct products, Theorem 2.1), **coherence open** (Serre–Wise), subgroup membership open, arithmeticity open;*
   - *$d \ge 4$: contains $F_2 \times F_2$ $\implies$ **non-coherent**, subgroup membership undecidable, arithmeticity undecidable.*

*Proof.* Every listed group contains $F_2 \times F_2$ ($A(C_4) \cong F_2 \times F_2$; $B_4$ contains $F_2 \times F_2$ by Akimenkov's theorem; Peng's and `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`'s constructions embed fiber products of $F_2 \times F_2$), which is blocked by Theorem 2.1(b). $\blacksquare$

---

### 2.3 Theorem 2.3: Exhaustive Zariski-Closure Classification and Decidability of All Proper Strata

Given a finitely generated subgroup $\Gamma = \langle S \rangle \le \mathrm{SL}_3(\mathbb{Z})$, let $G = \overline{\Gamma}^{\mathrm{Zar}} \le \mathrm{SL}_3$ be its Zariski closure (an algebraic $\mathbb{Q}$-group, effectively computable from $S$ by Derksen–Jeandel–Koiran 2005) and $G^\circ$ its identity component. Since $[G : G^\circ] < \infty$, we have $[G(\mathbb{Z}) : \Gamma] < \infty \iff [G^\circ(\mathbb{Z}) : \Gamma_0] < \infty$, where $\Gamma_0 := \Gamma \cap G^\circ$ has an effectively computable finite generating set (by Reidemeister–Schreier on the finite quotient $\Gamma / \Gamma_0 \hookrightarrow G / G^\circ$).

**Theorem 2.3 (Exhaustive Zariski-Closure Classification & Decidability of All Proper Strata — (a)–(b) PROVED; (c) PROVED MODULO Siegel & Poincaré Polygon Theorems).**
*Let $\Gamma = \langle S \rangle \le \mathrm{SL}_3(\mathbb{Z})$ be a finitely generated subgroup with connected Zariski closure $G^\circ \le \mathrm{SL}_3$.*

*(a) **Exhaustive 5-stratum classification:** Every connected algebraic $\mathbb{Q}$-subgroup $G^\circ \le \mathrm{SL}_3$ realizing the Zariski closure of a subgroup of $\mathrm{SL}_3(\mathbb{Z})$ falls into exactly one of the following five strata:*
1. ***$\mathbb{Q}$-torus ($S = \{1\}, U = \{1\}$):*** *$G^\circ = T$ of dimension $0, 1,$ or $2$ (split, partially split, or anisotropic, e.g., $R_{K/\mathbb{Q}}^{(1)}(\mathbb{G}_m)$ for a cubic number field $K/\mathbb{Q}$).*
2. ***Solvable with nontrivial unipotent radical ($S = \{1\}, U \ne \{1\}$):*** *Either $G^\circ = U$ is unipotent ($\dim U \in \{1, 2, 3\}$, so $U(\mathbb{Z})$ is commensurable with $\mathbb{Z}, \mathbb{Z}^2$, or $\mathrm{Heis}_3(\mathbb{Z})$), or $G^\circ = T \ltimes \mathbb{G}_a^2$ inside a maximal $\mathbb{Q}$-parabolic $P_{2,1}$ or $P_{1,2}$ with $T$ an indefinite real-quadratic $\mathbb{Q}$-torus (so $G^\circ(\mathbb{Z})$ is a $3$-dimensional polycyclic Sol-lattice).*
3. ***Reducible parabolic/Levi with semisimple part $\mathrm{SL}_2$:*** *Conjugate over $\mathrm{GL}_3(\mathbb{Q})$ to either the Levi subgroup $\mathrm{SL}_2 = \{\operatorname{diag}(A, 1)\}$ or the unimodular maximal parabolic $P_{2,1}^1 = \mathrm{SL}_2 \ltimes \mathbb{G}_a^2$ (or its dual $P_{1,2}^1$).*
4. ***Irreducible ternary orthogonal group:*** *$G^\circ = \mathrm{SO}(Q)$ for a nondegenerate **indefinite** ternary quadratic form $Q \in \mathbb{Z}[x, y, z]$ of signature $(2, 1)$ (equivalently, $\mathrm{SO}(Q)(\mathbb{R}) \cong \mathrm{SO}(2, 1) \cong \mathrm{PGL}_2(\mathbb{R})$).*
5. ***Full ambient group:*** *$G^\circ = \mathrm{SL}_3$ (Zariski-dense in $\mathrm{SL}_3(\mathbb{Z})$).*

*(b) **Decidability on all solvable and reducible/parabolic strata (Strata 1–3):** Arithmeticity ($[G(\mathbb{Z}) : \Gamma] < \infty$) is **decidable** on Strata 1, 2, and 3.*

*(c) **Decidability on the ternary orthogonal stratum (Stratum 4) & $\chi$-connection:** Arithmeticity is **decidable** on Stratum 4 ($\mathrm{SO}(Q)(\mathbb{Z})$ for every indefinite ternary quadratic form $Q$, whether isotropic or anisotropic over $\mathbb{Q}$). Geometrically, Strata 1–4 mirror the closed 2-orbifold trichotomy:*
- *definite $Q$ ($\mathrm{SO}_3(\mathbb{R})$): spherical ($\chi > 0$, $\mathrm{SO}(Q)(\mathbb{Z})$ finite);*
- *solvable/parabolic unipotent ($U \le B_3$, $T \ltimes \mathbb{G}_a^2$): Euclidean/Sol ($\chi = 0$, polycyclic);*
- *indefinite $Q$ ($\mathrm{SO}(2, 1)$): hyperbolic 2-orbifold ($\chi < 0$, geometrically finite Fuchsian group).*

*Consequently, the **sole remaining open core** of Detinko's arithmeticity problem in $\mathrm{SL}_3(\mathbb{Z})$ is **Stratum 5**: Zariski-dense finitely generated subgroups of $\mathrm{SL}_3(\mathbb{Z})$.*

*Proof.*
**(a)** Write the $\mathbb{Q}$-Levi decomposition $G^\circ = (S \cdot T) \ltimes U$, where $U = R_u(G^\circ)$ is the unipotent radical, $S$ is connected semisimple, and $T$ is a central $\mathbb{Q}$-torus commuting with $S$. Since $\operatorname{rank}(\mathrm{SL}_3) = 2$ and $\dim \mathrm{SL}_3 = 8$, the rank of $S$ is $0, 1,$ or $2$.

- *$\operatorname{rank}(S) = 0$ ($S = \{1\}$):* If $U = \{1\}$, we are in Stratum 1. Suppose $U \ne \{1\}$, and let $V_1 = (\mathbb{Q}^3)^U$ ($1 \le \dim V_1 \le 2$). Since $T$ normalizes $U$, $T$ preserves $V_1$.
  - If $T$ is $\mathbb{Q}$-split (so $G^\circ$ is upper-triangularizable over $\mathbb{Q}$), then every element of $G^\circ(\mathbb{Z})$ has rational algebraic-integer eigenvalues, hence $\pm 1$; thus $G^\circ(\mathbb{Z}) \cap U$ has finite index in $G^\circ(\mathbb{Z})$, forcing $G^\circ = \overline{\Gamma_0}^{\mathrm{Zar}} \le U$ and $T = \{1\}$.
  - If $T$ is non-split over $\mathbb{Q}$, then $T$ acts irreducibly over $\mathbb{Q}$ on the $2$-dimensional space $V_1$ (if $\dim V_1 = 2$) or $\mathbb{Q}^3 / V_1$ (if $\dim V_1 = 1$). Then $U \ne \{1\}$ must be a nonzero $T$-invariant subspace of $\operatorname{Hom}(\mathbb{Q}^3 / V_1, V_1) \cong \mathbb{Q}^2$ (an irreducible $T$-module over $\mathbb{Q}$), forcing $U = \mathbb{G}_a^2$ (the full unipotent radical of $P_{2,1}$ or $P_{1,2}$). For $T(\mathbb{Z})$ to be infinite (needed for Zariski-density of $\Gamma_0$ in $T \ltimes \mathbb{G}_a^2$), $T(\mathbb{R})$ must be non-compact, so $T$ is an indefinite real-quadratic $\mathbb{Q}$-torus. This gives Stratum 2.

- *$\operatorname{rank}(S) = 1$ ($\mathrm{Lie}(S_{\overline{\mathbb{Q}}}) \cong \mathfrak{sl}_2$):* By the representation theory of $\mathfrak{sl}_2$, $S_{\overline{\mathbb{Q}}}$ acts on $\overline{\mathbb{Q}}^3$ either reducibly ($2 + 1$) or irreducibly ($3$).
  - *Reducible ($2 + 1$):* The $2$-dimensional isotypic component $W$ and $1$-dimensional fixed line $L$ of $S$ are $\operatorname{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$-invariant, hence defined over $\mathbb{Q}$. Inside $\mathrm{GL}(W) \cong \mathrm{GL}_2(\mathbb{Q})$, $S \le \mathrm{SL}(W)$ has dimension $3$, so $S = \mathrm{SL}_2$ over $\mathbb{Q}$. By Theorem 2.1(b), $T \le C_{\mathrm{SL}_3}(S) = \{\operatorname{diag}(\lambda, \lambda, \lambda^{-2})\}$ is $\mathbb{Q}$-split; hence every element of $G^\circ(\mathbb{Z})$ has $\lambda^{-2} \in \mathbb{Z}^\times = \{\pm 1\}$, forcing $T = \{1\}$ for Zariski-dense $\Gamma_0$. Finally, $\mathrm{Lie}(U)$ is an $\mathrm{SL}_2$-submodule of $\mathfrak{sl}_3 / (\mathfrak{sl}_2 \oplus \mathbb{Q}) \cong W \oplus W^*$; since $U$ is unipotent (nilpotent), $\mathrm{Lie}(U)$ is either $0$, $W$, or $W^*$, yielding $G^\circ = \mathrm{SL}_2$, $P_{2,1}^1 = \mathrm{SL}_2 \ltimes \mathbb{G}_a^2$, or $P_{1,2}^1$. This gives Stratum 3.
  - *Irreducible ($3 = \mathrm{Sym}^2(V_2)$):* Irreducibility forces $U = \{1\}$ (otherwise $(\overline{\mathbb{Q}}^3)^U$ is a proper nonzero $S$-invariant subspace) and $T = \{1\}$ (by Schur's lemma). The $1$-dimensional space of $S$-invariant symmetric bilinear forms $(\operatorname{Sym}^2((\mathbb{Q}^3)^*))^S$ is defined over $\mathbb{Q}$, hence spanned by a nondegenerate integral ternary quadratic form $Q \in \mathbb{Z}[x, y, z]$, giving $G^\circ = \mathrm{SO}(Q)$. If $Q$ were definite over $\mathbb{R}$, then $\mathrm{SO}(Q)(\mathbb{R}) \cong \mathrm{SO}_3(\mathbb{R})$ would be compact, making $\mathrm{SO}(Q)(\mathbb{Z})$ finite and unable to contain a Zariski-dense subgroup $\Gamma_0$. Thus $Q$ is indefinite of signature $(2, 1)$ (up to sign). This gives Stratum 4.

- *$\operatorname{rank}(S) = 2$:* Among rank-$2$ semisimple Lie algebras ($A_1 \times A_1$, $A_2$, $B_2$, $G_2$), $B_2$ ($\dim 10$) and $G_2$ ($\dim 14$) exceed $\dim \mathfrak{sl}_3 = 8$, while $A_1 \times A_1 = \mathfrak{sl}_2 \oplus \mathfrak{sl}_2$ has no faithful $3$-dimensional representation (irreducible representations $V_a \otimes V_b$ with $a, b \ge 2$ have dimension $\ge 4$, and reducible faithful representations require at least two factors of dimension $\ge 2$). Thus $S = G^\circ = \mathrm{SL}_3$, giving Stratum 5.

**(b)** We prove decidability on each of Strata 1–3 (passing effectively to $\Gamma_0 = \Gamma \cap G^\circ$):
- *Stratum 1 ($G^\circ = T$):* $T(\mathbb{Z})$ is a finitely generated abelian group whose $\mathbb{Z}$-rank $r \in \{0, 1, 2\}$ is effectively computable from the $\mathbb{Q}$-étale algebra spanned by $T$. Then $[T(\mathbb{Z}) : \Gamma_0] < \infty \iff \operatorname{rank}_{\mathbb{Z}}(\Gamma_0) = r$, which is decidable by computing the multiplicative lattice of eigenvalues of the generators of $\Gamma_0$ (Ge's algorithm / Baker's bounds for multiplicative relations in number fields).
- *Stratum 2 ($G^\circ$ solvable, $U \ne \{1\}$):* $G^\circ(\mathbb{Z})$ is a polycyclic group (finitely generated nilpotent when $G^\circ = U$; metabelian Sol-lattice $(\mathbb{Z} \times \{\pm 1\}) \ltimes \mathbb{Z}^2$ when $G^\circ = T \ltimes \mathbb{G}_a^2$). By Baumslag–Cannonito–Miller (1981) and Segal (*Polycyclic Groups*), the Hirsch length $h(\Gamma_0)$ is effectively computable, and $[G^\circ(\mathbb{Z}) : \Gamma_0] < \infty \iff h(\Gamma_0) = h(G^\circ(\mathbb{Z}))$. (Explicitly: for unipotent $U$, $[U(\mathbb{Z}) : \Gamma_0] < \infty$ iff the image of $\Gamma_0$ in the abelianization $U(\mathbb{Z})/[U(\mathbb{Z}), U(\mathbb{Z})]$ has finite index; for $T \ltimes \mathbb{G}_a^2$, $[G^\circ(\mathbb{Z}) : \Gamma_0] < \infty$ iff $\Gamma_0$ has infinite image in $T(\mathbb{Z})$ and $\Gamma_0 \cap \mathbb{Z}^2 \ne \{0\}$, the latter checked by evaluating the single relator of the cyclic image of $\Gamma_0$ in $T(\mathbb{Z})/\{\pm 1\} \cong \mathbb{Z}$.)
- *Stratum 3 ($G^\circ = \mathrm{SL}_2$ or $\mathrm{SL}_2 \ltimes \mathbb{G}_a^2$):* After conjugating into standard form over $\mathrm{GL}_3(\mathbb{Q})$, $G^\circ(\mathbb{Z})$ is commensurable with $\mathrm{SL}_2(\mathbb{Z})$ or $\mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2$.
  - For $\mathrm{SL}_2(\mathbb{Z})$ (virtually free), finite index of a finitely generated subgroup is decidable by Stallings folding.
  - For $\mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2$, let $\pi : \mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2 \to \mathrm{SL}_2(\mathbb{Z})$ be the projection. Then $[\mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2 : \Gamma_0] < \infty \iff [\mathrm{SL}_2(\mathbb{Z}) : \pi(\Gamma_0)] < \infty$ and $[\mathbb{Z}^2 : \Gamma_0 \cap \mathbb{Z}^2] < \infty$. First decide whether $[\mathrm{SL}_2(\mathbb{Z}) : \pi(\Gamma_0)] < \infty$ via Stallings folding. If not, output NO. If yes, then $\pi(\Gamma_0)$ is a finite-index subgroup of $\mathrm{SL}_2(\mathbb{Z})$, so it acts **irreducibly on $\mathbb{Q}^2$**; hence any nonzero vector $v \in \Gamma_0 \cap \mathbb{Z}^2$ generates a rank-$2$ $\pi(\Gamma_0)$-invariant sublattice of $\mathbb{Z}^2$, giving $[\mathbb{Z}^2 : \Gamma_0 \cap \mathbb{Z}^2] < \infty \iff \Gamma_0 \cap \mathbb{Z}^2 \ne \{0\}$. Using Stallings folding / Reidemeister–Schreier on the finite-index subgroup $\pi(\Gamma_0) \le \mathrm{SL}_2(\mathbb{Z})$, compute an explicit finite presentation $\pi(\Gamma_0) = \langle \pi(S_0) \mid R_1, \dots, R_k \rangle$, and evaluate each relator $w_i := R_i(S_0) \in \Gamma_0 \cap \mathbb{Z}^2$ inside $\Gamma_0$. Since $\Gamma_0 / \langle\!\langle w_1, \dots, w_k \rangle\!\rangle_{\Gamma_0}$ maps isomorphically onto $\pi(\Gamma_0)$, we have $\Gamma_0 \cap \mathbb{Z}^2 = \langle\!\langle w_1, \dots, w_k \rangle\!\rangle_{\Gamma_0}$, so
    $$[\mathrm{SL}_2(\mathbb{Z}) \ltimes \mathbb{Z}^2 : \Gamma_0] < \infty \iff \exists i \in \{1, \dots, k\} \text{ with } w_i \ne 0.$$
    This is immediately decidable by matrix multiplication.

**(c)** Let $G^\circ = \mathrm{SO}(Q)$ with $Q \in \mathbb{Z}[x, y, z]$ of signature $(2, 1)$. Passing effectively to the index-$\le 2$ subgroup $\Gamma^+ := \Gamma_0 \cap \mathrm{SO}^+(Q)(\mathbb{R})$ (decidable on generators by checking preservation of the upper sheet $\mathbb{H}^2 \subset \{v \in \mathbb{R}^3 : Q(v) = -1\}$), $\Gamma^+$ is a finitely generated **discrete** subgroup of $\mathrm{SO}^+(Q)(\mathbb{R}) \cong \mathrm{Isom}^+(\mathbb{H}^2)$, i.e., a finitely generated Fuchsian group. By Siegel's theorem (Beardon, *The Geometry of Discrete Groups*, Thm 10.1.2), every finitely generated Fuchsian group is geometrically finite: for any basepoint $o \in \mathbb{H}^2$ with trivial stabilizer in $\mathrm{SO}^+(Q)(\mathbb{Z})$ (chosen with rational/algebraic coordinates on the hyperboloid), the Dirichlet fundamental polygon $D(\Gamma^+)$ has **finitely many sides** whose side-pairing transformations generate $\Gamma^+$.

Run the following exact algorithm over real algebraic numbers (decidable by Tarski–Seidenberg): enumerate finite symmetric subsets $F \subset \Gamma^+$ containing the generating set $S^+$ of $\Gamma^+$. For each $F$, compute the finite-sided convex hyperbolic polygon
$$D_F := \bigcap_{\gamma \in F \setminus \{1\}} \{x \in \mathbb{H}^2 : d_{\mathbb{H}^2}(x, o) \le d_{\mathbb{H}^2}(x, \gamma o)\},$$
and test whether:
1. every side $s$ of $D_F$ is paired to a side $s'$ by an element $\gamma_s \in F$,
2. every finite vertex cycle of $D_F$ has angle sum $2\pi / m$ ($m \in \mathbb{Z}_{\ge 1}$) and every ideal vertex cycle is parabolic (trace $\pm 2$), and
3. every generator $g \in S^+$ lies in $\langle \gamma_s \rangle$ (tested by side-pairing reduction of $g(o)$ into $D_F$).

By Siegel's finite-sidedness theorem, this check is guaranteed to succeed for some finite $F$ (namely, once $F$ contains the true side-pairings of $D(\Gamma^+)$). By Poincaré's Polygon Theorem (Epstein–Petronio 1994, Thm 4.14), once (1)–(3) hold, $D_F$ is an exact fundamental domain for $\Gamma^+$. Then $[\mathrm{SO}(Q)(\mathbb{Z}) : \Gamma_0] < \infty$ if and only if $\operatorname{Area}_{\mathbb{H}^2}(D_F) < \infty$, which holds if and only if $D_F$ has **no free side** (no open interval on $\partial \mathbb{H}^2$)—an elementary real-algebraic check on the vertices of $D_F$. $\blacksquare$

---

## 3. Synthesis: Unified Architecture and Open Problems

Combining Sections 1 and 2 with the Two-Wall + Coherence-Wall Classification of the Universal Geometry–Logic Architecture yields a single unified map across multilinear algebra, topology, Diophantine geometry, and linear groups:

| Domain / Problem | Exact Computability / Structural Class | Governing Wall | Status |
|---|---|---|---|
| Fixed-format 3-tensor rank charts over $\mathbb{Q}, \mathbb{Z}$ (affine line $T_0 + nE$) | Exactly $\Sigma_1^0$ (full charts: $k$-c.e. $\subsetneq \Delta_2^0$); local-global defect $\in \{0, 1\}$ | **Wall A** (Order $2 \mid 3$) | **PROVED MODULO** (Thm 1.1) |
| Mapping-degree sets $D^+(M, N^9)$ into fixed aspherical $N^9$ | Exactly $\Sigma_1^0$; prenex ladder $= \Sigma_n^0$-complete for all $n \ge 1$ | **Wall A** (universal $\exists$-realization) | **PROVED MODULO** (Thms 1.1, 1.3) |
| $R$-family 3-tensor rank charts over infinite subrings $R \subseteq \mathbb{F}_q(C)$ | $\{A : A \le_e R^\circ\}$; matches $D^+(M, N^9)$ iff $R^\circ$ c.e.; non-c.e. $R$ reaches all degrees $> 0'$ | **Transcends finite-CW topology** | **PROVED MODULO** (Thm 1.2) |
| Artin / RAAG / Braid subgroup membership | Decidable $\iff$ coherent ($B_3 \mid B_4$, chordal $\mid$ $C_n$) | **Coherence / $F_2 \times F_2$ Wall** | **PROVED** (`[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`) |
| Arithmeticity in $\mathrm{SL}_d(\mathbb{Z})$, $d \ge 4$ | **Undecidable** (via $F_2 \times F_2 \hookrightarrow \mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z})$) | **Coherence / $F_2 \times F_2$ Wall** | **PROVED MODULO** (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, `[Hexagon 2612.02544]`) |
| Arithmeticity in $\mathrm{SL}_3(\mathbb{Z})$, proper Zariski closures $G^\circ \subsetneq \mathrm{SL}_3$ | **Decidable** (tori, polycyclic, $\mathrm{SL}_2 \ltimes \mathbb{Z}^2$, $\mathrm{SO}(Q)$ Fuchsian) | Below Rank-2 Wall ($\chi > 0, 0, < 0$ in $\dim \le 2$) | **PROVED / PROVED MODULO** (Thm 2.3) |
| Arithmeticity in $\mathrm{SL}_3(\mathbb{Z})$, Zariski-dense ($G^\circ = \mathrm{SL}_3$) | **OPEN** (avoids $F_2 \times F_2$ & all non-virtually-abelian $H_1 \times H_2$) | **Rank-2 Lattice / Coherence Wall** | **OPEN** (Thm 2.1, Cor 2.2, Thm 2.3) |

### Open Problems

1. **Detinko's Problem for Zariski-Dense Subgroups of $\mathrm{SL}_3(\mathbb{Z})$ (`OPEN`).** Decide whether a finitely generated Zariski-dense subgroup $\Gamma = \langle S \rangle \le \mathrm{SL}_3(\mathbb{Z})$ has finite index in $\mathrm{SL}_3(\mathbb{Z})$. By Theorem 2.1 and Corollary 2.2, any undecidability proof must abandon Mihailova / $F_2 \times F_2$ fiber-product embeddings entirely (e.g., via higher-rank non-coherence or a non-product word-problem encoding), while any decision procedure must overcome the failure of geometric finiteness in the $5$-dimensional symmetric space $\mathrm{SL}_3(\mathbb{R})/\mathrm{SO}_3(\mathbb{R})$.
2. **Coherence and Subgroup Membership of $\mathrm{SL}_3(\mathbb{Z})$ (`OPEN`).** Determine whether $\mathrm{SL}_3(\mathbb{Z})$ is coherent (Serre–Wise) and whether subgroup membership in $\mathrm{SL}_3(\mathbb{Z})$ is decidable. Does $\mathrm{SL}_3(\mathbb{Z})$ contain any non-coherent Artin group that avoids $F_2 \times F_2$ (such as $A(C_5)$)?
3. **Topological Realization of Non-c.e. Degrees via Infinite Complexes (`OPEN`).** By Theorem 1.2, non-c.e. subrings $R \subset \mathbb{F}_q(t)$ realize 3-tensor rank charts of Turing degree $> 0'$ unreachable by finite CW complexes. Can every enumeration degree $\mathbf{d} = \deg_e(R^\circ)$ be realized as a mapping-degree set using a single infinite-type target manifold or $R$-localized homology?
4. **Effective Degree-to-Rank Complexity Bounds (`OPEN`).** In Theorem 1.1, quantify the optimal tensor format $(a, b, c)$ and threshold $r$ as a function of the triangulation size $|K_M|$ of $M$ when compiling $D^+(M, N^9)$ into an affine-line 3-tensor rank chart $T_0 + n E$.

---

## References

- **Classical & External Literature:** A. Akimenkov (1991); G. Baumslag, F. B. Cannonito, and C. F. Miller III (1981); A. F. Beardon, *The Geometry of Discrete Groups* (Springer, 1983); M. Bhargava and A. Burungale (arXiv:2611.16130); M. Davis, H. Putnam, and J. Robinson (1961); J. Demeyer (*Invent. Math.* 170, 2007); H. Derksen, E. Jeandel, and P. Koiran (*J. Symbolic Comput.* 39, 2005); A. Detinko, D. Flannery, and E. O'Brien; C. Droms (1987); D. B. A. Epstein and C. Petronio (*Expo. Math.* 12, 1994); R. M. Friedberg (1957); D. Goel (`[Hexagon 2612.04094]`); J. Ja'Ja' (*SIAM J. Comput.* 1979); I. Kapovich, R. Weidmann, and A. Miasnikov (2005); S. C. Kleene; A. I. Mal'cev (1958); G. A. Margulis; B. Maskit (1971); Yu. Matiyasevich (1970); K. A. Mihailova (1958); X. Peng (`[Hexagon 2612.02544]`); I. N. Sanov (1947); M. Schaefer and D. Štefankovič (arXiv:1612.04338); P. Scott (1978); D. Segal, *Polycyclic Groups* (Cambridge, 1983); J.-P. Serre (1979); Y. Shitov (arXiv:1611.01559); C. L. Siegel (1945); R. I. Soare; J. Stallings (1983); A. Tarski; J. Tits (1972); D. T. Wise (2020).
- **Hexagon & MathProofs Deposits:** `[Hexagon 2612.04005]`, `[Hexagon 2612.04094]`, `[Hexagon 2612.02544]`, `[Hexagon 2612.03193]`, `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]`, `[MathProofs: EveryGlobalFieldDecidabilityAtlasAndSubringMatiyasevichOverFunctionFields]`, `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, `[MathProofs: ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups]`, `[MathProofs: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams]`, `[MathProofs: PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy]`.
