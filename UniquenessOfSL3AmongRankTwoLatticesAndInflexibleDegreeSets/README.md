# Root-System Uniqueness of $\mathrm{SL}_3(\mathbb{Z})$ Among Split Simple Rank-$\ge 2$ Lattices and Non-Aspherical Universal Mapping-Degree Targets via Strong Inflexibility

## Abstract

We establish two sharp structural classification theorems—one in the algorithmic and geometric group theory of higher-rank arithmetic lattices, and one in high-dimensional algebraic topology—each pinning down an exact boundary of rigidity:

1. **Root-System Uniqueness of Type $A_2$ Across the Entire Killing–Cartan Classification (§1).** Extending the $\mathrm{SL}_3(\mathbb{Z})$ coherence and $F_2 \times F_2$ structural wall of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]` to **all** split simple algebraic groups of rank $\ge 2$, we prove completely from scratch:
   - **Root-System Uniqueness (Theorem 1.1):** Among all irreducible reduced root systems $\Phi$ of rank $\ge 2$ ($A_{n \ge 2}, B_{n \ge 2}, C_{n \ge 2}, D_{n \ge 4}, G_2, F_4, E_6, E_7, E_8$), **$A_2$ is the unique root system containing no pair of orthogonal roots**. Every $\Phi \neq A_2$ contains an explicit strongly orthogonal pair $(\alpha, \beta)$ with $\alpha$ long, so $(\mathbb{Z}\alpha + \mathbb{Z}\beta) \cap \Phi = \{\pm\alpha, \pm\beta\}$ by a two-line Pythagorean length bound (Lemma 1.1). Consequently, **every** split simple Chevalley group $G(\mathbb{Z})$ of type $\Phi \neq A_2$ and rank $\ge 2$ (of any isogeny type—covering $\mathrm{SL}_{d \ge 4}(\mathbb{Z})$, $\mathrm{Sp}_{2n \ge 4}(\mathbb{Z})$, $\mathrm{SO}(n, n+1)(\mathbb{Z})$ ($n \ge 2$), $\mathrm{SO}(n, n)(\mathbb{Z})$ ($n \ge 4$), $G_2(\mathbb{Z})$, $F_4(\mathbb{Z})$, $E_6(\mathbb{Z})$, $E_7(\mathbb{Z})$, $E_8(\mathbb{Z})$) admits an explicit Chevalley homomorphism $\Psi : \mathrm{SL}_2 \times \mathrm{SL}_2 \to G$ with finite central kernel $Z \le \{\pm I_2\}^2$ ($|Z| \le 2$ for simply connected $G$) and therefore contains an **explicit copy of $F_2 \times F_2 \hookrightarrow G(\mathbb{Z})$**. Conversely, neither $\mathrm{SL}_3(\mathbb{Z})$ nor $\mathrm{PGL}_3(\mathbb{Z})$ contains $F_2 \times F_2$, isolating type $A_2$ as the **unique** split simple rank-$\ge 2$ lattice type avoiding $F_2 \times F_2$.
   - **Unified Subgroup-Membership Undecidability & Non-Coherence (Theorem 1.2):** Every split simple Chevalley group $G(\mathbb{Z})$ of type $\Phi \neq A_2$ and rank $\ge 2$ has **undecidable finitely generated subgroup membership problem** (via Mihailova's fiber product) and is **non-coherent** (via a self-contained homological proof showing that the $3$-generated fiber product $M(\mathbb{Z}) \le F_2 \times F_2$ satisfies $H_2(M(\mathbb{Z}); \mathbb{Z}) \cong \mathbb{Z}[t, t^{-1}]$).
   - **Unified Undecidability of General Arithmeticity (Theorem 1.3):** Using a self-contained proof that the Sanov free subgroup $\Gamma_S \le \mathrm{SL}_2(\mathbb{Z})$ has index $12$ and that the Mihailova fiber product $M(Q) \le F_{k+1} \times F_{k+1}$ has Zariski closure $\mathrm{SL}_2 \times \mathrm{SL}_2$ unconditionally whenever $\ker(\pi) \neq \{1\}$, we prove via Adian–Rabin that deciding **general arithmeticity** ($[\overline{\Gamma}^{\mathrm{Zar}}(\mathbb{Z}) : \Gamma] < \infty$) for finitely generated subgroups $\Gamma \le G(\mathbb{Z})$ is **undecidable** in **every** split simple Chevalley group $G(\mathbb{Z})$ of type $\Phi \neq A_2$ and rank $\ge 2$. Across the entire Killing–Cartan classification of split simple rank-$\ge 2$ lattices, **type $A_2$ ($\mathrm{SL}_3(\mathbb{Z}) / \mathrm{PGL}_3(\mathbb{Z})$) is the sole open exception for coherence, subgroup membership, and general arithmeticity**. We also carefully separate this from the stronger **Zariski-dense arithmeticity** problem ($[G(\mathbb{Z}) : \Gamma] < \infty$ for Zariski-dense $\Gamma$), which is settled for $\mathrm{SL}_{d \ge 4}(\mathbb{Z})$ (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, `[Hexagon 2612.02544]`) and remains open for $\mathrm{SL}_3(\mathbb{Z})$ as well as for Zariski-dense subgroups of $\mathrm{Sp}_{2n \ge 4}(\mathbb{Z}), G_2(\mathbb{Z}), F_4(\mathbb{Z}), E_6(\mathbb{Z}), E_7(\mathbb{Z}), E_8(\mathbb{Z})$.

2. **Non-Aspherical Universal Mapping-Degree Targets via Strong Inflexibility (§2).** Cross-combining the universal aspherical $9$-manifold $N^9$ of `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` (`[Hexagon 2612.04005]`) with the simply connected strongly inflexible manifolds $M^m$ ($m \ge 18$ even, $m \ge 21$ odd) of `[MathProofs: StronglyInflexibleManifoldsFromDimensionEighteen]` (`[Hexagon 2612.03772]`), we prove:
   - **Exact Product Degree Factorization (Theorem 2.1):** For **any** closed connected oriented $n$-manifolds $W^n, N^n$ with $N^n$ **aspherical** and **any** closed connected oriented **simply connected** $m$-manifold $M^m$, every continuous map $f : W^n \times M^m \to N^n \times M^m$ has degree
     $$\deg(f) = \deg(p_1 \circ f \circ \iota_1) \cdot \deg(p_2 \circ f \circ \iota_2),$$
     yielding the exact multiplicative identity $D(W^n \times M^m, N^n \times M^m) = D(W^n, N^n) \cdot D(M^m, M^m)$ with zero cross-factor cohomological leakage.
   - **Sharp Inflexibility Criterion & Non-Aspherical Universality (Theorem 2.2 & Corollary 2.3):** For a simply connected closed oriented manifold $M^m$, the product target $N^9 \times M^m$ realizes all computably enumerable nonnegative degree sets containing $0$ as $D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0}$ **if and only if** $M^m$ is **strongly inflexible** ($D(M^m, M^m) \subseteq \{-1, 0, 1\}$); by contrast, any flexible factor (such as $S^m$, $m \ge 2$) forces $D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0}$ to be either $\{0\}$ or infinite, blocking every finite set of cardinality $\ge 2$. Consequently, for **every** dimension $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$, the fixed **non-aspherical** closed connected oriented $d$-manifold $X^d := N^9 \times M^{d-9}$ (with $\pi_1(X^d) \cong \pi_1(N^9)$ and $\pi_2(X^d) \otimes \mathbb{Q} \cong \mathbb{Q}^4 \neq 0$) realizes **precisely all c.e. subsets of $\mathbb{Z}_{\ge 0}$ containing $0$** as $D(Z^d, X^d) \cap \mathbb{Z}_{\ge 0}$ as $Z^d$ ranges over all closed connected oriented $d$-manifolds, lifting the Three-Way Universality Equivalence and arithmetical-hierarchy ladder of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]` verbatim to non-aspherical targets.

---

## Master Status Table

| # | Result | Status | Exact Dependencies |
|---|---|---|---|
| Lem 1.1 | Pythagorean Strong Orthogonality: if $\alpha \perp \beta$ in $\Phi$ with $\alpha$ long, then $(\mathbb{Z}\alpha + \mathbb{Z}\beta) \cap \Phi = \{\pm \alpha, \pm \beta\}$ | **PROVED** | Completely self-contained |
| Thm 1.1(a) | $A_2$ is the unique irreducible reduced root system of rank $\ge 2$ without orthogonal roots; explicit strongly orthogonal pair $(\alpha, \beta)$ with $\alpha$ long in every $\Phi \neq A_2$ | **PROVED** | Completely self-contained (Killing–Cartan classification) |
| Thm 1.1(b) | Explicit Chevalley homomorphism $\Psi : \mathrm{SL}_2 \times \mathrm{SL}_2 \to G$ with $\ker(\Psi) \le \{\pm I_2\}^2$ ($|\ker(\Psi)| \le 2$ if simply connected) and explicit $F_2 \times F_2 \hookrightarrow G(\mathbb{Z})$ for every split simple $\Phi \neq A_2$ of rank $\ge 2$ | **PROVED** | Self-contained (Chevalley commutator formula + Sanov ping-pong lemma) |
| Thm 1.1(c) | $F_2 \times F_2 \not\hookrightarrow \mathrm{PGL}_3(\mathbb{C})$ (and $\mathrm{SL}_3(\mathbb{C})$); type $A_2$ is the unique split simple rank-$\ge 2$ lattice type avoiding $F_2 \times F_2$ | **PROVED** | Self-contained + Thm 2.1(b) of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]` |
| Lem 1.2 | The $3$-generated fiber product $M(\mathbb{Z}) \le F_2 \times F_2$ has $H_2(M(\mathbb{Z}); \mathbb{Z}) \cong \mathbb{Z}[t, t^{-1}]$, hence is not finitely presented | **PROVED** | Completely self-contained (Reidemeister–Schreier + LHS spectral sequence) |
| Thm 1.2 | Every split simple Chevalley group $G(\mathbb{Z})$ of type $\Phi \neq A_2$ and rank $\ge 2$ has undecidable f.g. subgroup membership problem and is non-coherent; type $A_2$ is the sole open exception | **PROVED** | Thm 1.1, Lem 1.2, Mihailova (1958), Novikov–Boone / HNN |
| Lem 1.3 | Sanov subgroup $\Gamma_S = \langle E_{12}(2), E_{21}(2) \rangle \le \mathrm{SL}_2(\mathbb{Z})$ satisfies $\Gamma(2) = \{\pm I_2\} \times \Gamma_S$, so $[\mathrm{SL}_2(\mathbb{Z}) : \Gamma_S] = 12$ | **PROVED** | Completely self-contained (Euclidean descent on $|a| + |c|$) |
| Thm 1.3(a) | General arithmeticity ($[\overline{\Gamma}^{\mathrm{Zar}}(\mathbb{Z}) : \Gamma] < \infty$) is **undecidable** in every split simple Chevalley group $G(\mathbb{Z})$ of type $\Phi \neq A_2$ and rank $\ge 2$; type $A_2$ is the sole open exception | **PROVED** | Thm 1.1, Lem 1.3, Adian–Rabin (1955/1958), Borel–Harish-Chandra (central $\mathbb{Q}$-isogeny) |
| Open 1.3(b) | Zariski-dense arithmeticity ($[G(\mathbb{Z}) : \Gamma] < \infty$ for Zariski-dense $\Gamma$) in $\mathrm{Sp}_{2n \ge 4}(\mathbb{Z}), G_2(\mathbb{Z}), F_4(\mathbb{Z}), E_6(\mathbb{Z}), E_7(\mathbb{Z}), E_8(\mathbb{Z})$ (and in $\mathrm{SL}_3(\mathbb{Z})$) | **OPEN** | Settled for $\mathrm{SL}_{d \ge 4}(\mathbb{Z})$ (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, `[Hexagon 2612.02544]`) |
| Thm 2.1 | Exact Product Degree Factorization: for $N^n$ aspherical and $M^m$ simply connected, $\deg(f) = \deg(p_1 \circ f \circ \iota_1) \cdot \deg(p_2 \circ f \circ \iota_2)$ and $D(W^n \times M^m, N^n \times M^m) = D(W^n, N^n) \cdot D(M^m, M^m)$ | **PROVED** | Completely self-contained ($K(\pi, 1)$ homotopy classification + Künneth theorem) |
| Thm 2.2 | Sharp Inflexibility Criterion & Non-Aspherical Universal Targets: $N^9 \times M^m$ realizes all c.e. nonnegative degree sets iff $M^m$ is strongly inflexible; non-aspherical universal targets $X^d = N^9 \times M^{d-9}$ exist for every $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$ | **PROVED MODULO** | Thm 2.1 (unconditional) + `[Hexagon 2612.04005]` / `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` + `[Hexagon 2612.03772]` / `[MathProofs: StronglyInflexibleManifoldsFromDimensionEighteen]` |
| Cor 2.3 | Non-aspherical lifting of the Three-Way Universality Equivalence (3-tensor rank charts $\equiv D^+(Z^d, X^d) \equiv \Sigma_1^0$) and $\Sigma_n^0$-complete prenex ladder to every $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$ | **PROVED MODULO** | Thm 2.2 + Thms 1.1, 1.3 of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]` |

---

## 1. Root-System Uniqueness of $\mathrm{SL}_3(\mathbb{Z})$ Among All Split Simple Rank-$\ge 2$ Lattices

### 1.1 Pythagorean Strong Orthogonality and Theorem 1.1

Let $\Phi$ be an irreducible reduced root system of rank $r \ge 2$ in a Euclidean space $(V, \langle \cdot, \cdot \rangle)$. Recall that a root $\alpha \in \Phi$ is **long** if $\|\alpha\|^2 = L(\Phi) := \max_{\gamma \in \Phi} \|\gamma\|^2$ (in simply-laced types $A_n, D_n, E_6, E_7, E_8$, every root is long). A pair of roots $(\alpha, \beta)$ is **strongly orthogonal** if $(\mathbb{Z}\alpha + \mathbb{Z}\beta) \cap \Phi = \{\pm \alpha, \pm \beta\}$ (in particular, $\alpha \perp \beta$ and $i\alpha + j\beta \notin \Phi$ for all $i, j \in \mathbb{Z} \setminus \{0\}$).

Note that mere orthogonality does *not* guarantee strong orthogonality in non-simply-laced root systems: for example, in $B_2$, the two short roots $e_1$ and $e_2$ are orthogonal, yet $e_1 \pm e_2 \in B_2$, so their root subgroups do not commute. The following two-line lemma eliminates this obstruction completely whenever at least one of the two orthogonal roots is long.

**Lemma 1.1 (Pythagorean Strong Orthogonality — PROVED).**
*Let $\Phi$ be a reduced root system and let $\alpha, \beta \in \Phi$ satisfy $\langle \alpha, \beta \rangle = 0$. If $\alpha$ is a long root ($\|\alpha\|^2 = \max_{\gamma \in \Phi} \|\gamma\|^2$), then $(\mathbb{Z}\alpha + \mathbb{Z}\beta) \cap \Phi = \{\pm \alpha, \pm \beta\}$.*

*Proof.* Let $i, j \in \mathbb{Z}$ with $i\alpha + j\beta \in \Phi$. If both $i \neq 0$ and $j \neq 0$, then by orthogonality $\langle \alpha, \beta \rangle = 0$,
$$\|i\alpha + j\beta\|^2 = i^2 \|\alpha\|^2 + j^2 \|\beta\|^2 \ge \|\alpha\|^2 + \|\beta\|^2 > \|\alpha\|^2 = \max_{\gamma \in \Phi} \|\gamma\|^2,$$
contradicting $i\alpha + j\beta \in \Phi$. Hence either $j = 0$ (giving $i\alpha \in \Phi$, so $i = \pm 1$ because $\Phi$ is reduced) or $i = 0$ (giving $j = \pm 1$). $\blacksquare$

We now prove the Root-System Uniqueness Theorem across the entire Killing–Cartan classification.

**Theorem 1.1 (Root-System Uniqueness of Type $A_2$ — PROVED).**
*(a) **Root-system classification:** Among all irreducible reduced root systems $\Phi$ of rank $r \ge 2$ ($A_{n \ge 2}, B_{n \ge 2}, C_{n \ge 2}, D_{n \ge 4}, G_2, F_4, E_6, E_7, E_8$), **$A_2$ is the unique root system containing no pair of orthogonal roots**. Every other irreducible reduced root system $\Phi \neq A_2$ of rank $\ge 2$ contains an explicit strongly orthogonal pair $(\alpha, \beta)$ with $\alpha$ long.*

*(b) **Universal $\mathrm{SL}_2 \times \mathrm{SL}_2$ and $F_2 \times F_2$ embeddings for $\Phi \neq A_2$:** For every split simple Chevalley group scheme $G$ over $\mathbb{Z}$ of irreducible type $\Phi \neq A_2$ and rank $\ge 2$ (of arbitrary isogeny type), the root subgroups $\langle U_{\pm\alpha}, U_{\pm\beta} \rangle$ yield an explicit $\mathbb{Z}$-group homomorphism*
$$\Psi : \mathrm{SL}_2 \times \mathrm{SL}_2 \longrightarrow G, \qquad (g_1, g_2) \longmapsto \varphi_\alpha(g_1)\varphi_\beta(g_2),$$
*whose kernel $Z := \ker(\Psi)$ is a finite central subgroup $Z \le \{\pm I_2\} \times \{\pm I_2\}$ (with $|Z| \le 2$ whenever $G$ is simply connected, and $|Z| \le 4$ in general). Restricting $\Psi$ to the Sanov free subgroup $F_2 \times F_2 \le \mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z})$ yields an **explicit injective homomorphism***
$$F_2 \times F_2 \hookrightarrow G(\mathbb{Z}).$$

*(c) **Uniqueness of type $A_2$:** Neither $\mathrm{SL}_3(\mathbb{Z})$ nor $\mathrm{PGL}_3(\mathbb{Z})$ (indeed, neither $\mathrm{SL}_3(\mathbb{C})$ nor $\mathrm{PGL}_3(\mathbb{C})$) contains a subgroup isomorphic to $F_2 \times F_2$. Consequently, **type $A_2$ ($\mathrm{SL}_3(\mathbb{Z})$ and $\mathrm{PGL}_3(\mathbb{Z})$) is the unique split simple $\mathbb{Z}$-arithmetic lattice type of rank $\ge 2$ containing no $F_2 \times F_2$**.*

*Proof.*
**(a)** For $A_2 = \{e_i - e_j : 1 \le i \neq j \le 3\} \subset \mathbb{R}^3$, any two roots $\alpha = e_i - e_j$ and $\beta = e_k - e_l$ correspond to two $2$-element subsets $\{i, j\}, \{k, l\} \subset \{1, 2, 3\}$. By the pigeonhole principle, $|\{i, j\} \cap \{k, l\}| \in \{1, 2\}$, giving $\langle \alpha, \beta \rangle \in \{\pm 1, \pm 2\}$; thus $\langle \alpha, \beta \rangle \neq 0$ for every pair of roots in $A_2$.

For every other irreducible reduced root system $\Phi$ of rank $r \ge 2$ in the Killing–Cartan classification, the table below exhibits an explicit pair $(\alpha, \beta) \in \Phi \times \Phi$ with $\langle \alpha, \beta \rangle = 0$ and $\|\alpha\|^2 = L(\Phi)$. By Lemma 1.1, every such pair is strongly orthogonal.

| Type $\Phi$ | Standard Euclidean Realization | Explicit Pair $(\alpha, \beta)$ | $\|\alpha\|^2 = L(\Phi)$ | $\|\beta\|^2$ | $\langle \alpha, \beta \rangle$ |
|---|---|---|---|---|---|
| $A_n$ ($n \ge 3$) | $\{e_i - e_j : 1 \le i \neq j \le n+1\}$ | $(e_1 - e_2, \; e_3 - e_4)$ | $2$ | $2$ | $0$ |
| $B_n$ ($n \ge 2$) | $\{\pm e_i\} \cup \{\pm e_i \pm e_j\}$ | $(e_1 + e_2, \; e_1 - e_2)$ | $2$ | $2$ | $0$ |
| $C_n$ ($n \ge 2$) | $\{\pm 2e_i\} \cup \{\pm e_i \pm e_j\}$ | $(2e_1, \; 2e_2)$ | $4$ | $4$ | $0$ |
| $D_n$ ($n \ge 4$) | $\{\pm e_i \pm e_j : 1 \le i < j \le n\}$ | $(e_1 + e_2, \; e_1 - e_2)$ | $2$ | $2$ | $0$ |
| $G_2$ | Simple roots $\alpha_1, \alpha_2$, $\|\alpha_1\|^2 = 2$, $\|\alpha_2\|^2 = 6$, $\langle \alpha_1, \alpha_2 \rangle = -3$ | $(\alpha_2, \; 2\alpha_1 + \alpha_2)$ | $6$ | $2$ | $2(-3) + 6 = 0$ |
| $F_4$ | $\{\pm e_i\} \cup \{\pm e_i \pm e_j\} \cup \{\tfrac{1}{2}(\pm e_1 \pm e_2 \pm e_3 \pm e_4)\}$ | $(e_1 + e_2, \; e_1 - e_2)$ | $2$ | $2$ | $0$ |
| $E_6, E_7, E_8$ | $E_6 \subset E_7 \subset E_8 = \{\pm e_i \pm e_j\} \cup \{\tfrac{1}{2}\sum_{i=1}^8 \varepsilon_i e_i : \prod \varepsilon_i = 1\}$ | $(e_1 + e_2, \; e_1 - e_2)$ | $2$ | $2$ | $0$ |

(In the last row, $E_7 = \{\gamma \in E_8 : \langle \gamma, e_7 + e_8 \rangle = 0\}$ and $E_6 = \{\gamma \in E_8 : \langle \gamma, e_7 + e_8 \rangle = \langle \gamma, e_6 + e_8 \rangle = 0\}$, both of which contain $e_1 \pm e_2$.)

**(b)** Let $G$ be a split simple Chevalley group scheme over $\mathbb{Z}$ of type $\Phi \neq A_2$ and rank $\ge 2$, and let $(\alpha, \beta)$ be the strongly orthogonal pair from (a). For each root $\gamma \in \Phi$, let $\varphi_\gamma : \mathrm{SL}_2 \to G$ be the canonical $\mathbb{Z}$-homomorphism onto the rank-$1$ subgroup generated by the root subgroups $U_\gamma = \{x_\gamma(t)\}$ and $U_{-\gamma} = \{x_{-\gamma}(t)\}$, sending $E_{12}(t) \mapsto x_\gamma(t)$ and $E_{21}(t) \mapsto x_{-\gamma}(t)$.

By Chevalley's commutator formula (Steinberg, *Lectures on Chevalley Groups*, Lemma 15), for any $\gamma \in \{\pm \alpha\}$ and $\delta \in \{\pm \beta\}$:
$$[x_\gamma(s), x_\delta(t)] = \prod_{i, j \ge 1} x_{i\gamma + j\delta}(c_{ij} s^i t^j).$$
Since $(\mathbb{Z}\alpha + \mathbb{Z}\beta) \cap \Phi = \{\pm \alpha, \pm \beta\}$, the index set $\{i\gamma + j\delta : i, j \ge 1\} \cap \Phi$ is empty; hence $[x_{\pm\alpha}(s), x_{\pm\beta}(t)] = 1$ identically. Because $\mathrm{SL}_2$ is generated by its upper and lower unipotent subgroups (both as a $\mathbb{Z}$-group scheme over fields and on $\mathbb{Z}$-points, since $\mathrm{SL}_2(\mathbb{Z}) = \langle E_{12}(1), E_{21}(1) \rangle$), the images $\varphi_\alpha(\mathrm{SL}_2)$ and $\varphi_\beta(\mathrm{SL}_2)$ commute elementwise. Therefore
$$\Psi : \mathrm{SL}_2 \times \mathrm{SL}_2 \longrightarrow G, \qquad \Psi(g_1, g_2) := \varphi_\alpha(g_1)\varphi_\beta(g_2),$$
is a well-defined $\mathbb{Z}$-homomorphism of algebraic groups.

On Lie algebras over $\mathbb{C}$, $d\Psi : \mathfrak{sl}_2 \oplus \mathfrak{sl}_2 \to \mathfrak{g}$ maps the two summands onto $\mathfrak{g}_\alpha \oplus \mathbb{C} H_\alpha \oplus \mathfrak{g}_{-\alpha}$ and $\mathfrak{g}_\beta \oplus \mathbb{C} H_\beta \oplus \mathfrak{g}_{-\beta}$. The four root spaces $\mathfrak{g}_{\pm\alpha}, \mathfrak{g}_{\pm\beta}$ are distinct $1$-dimensional weight spaces, hence linearly independent, and the coroots $H_\alpha = \alpha^\vee$ and $H_\beta = \beta^\vee$ in the Cartan subalgebra $\mathfrak{h}$ are nonzero and orthogonal ($\langle \alpha^\vee, \beta^\vee \rangle = \frac{4\langle \alpha, \beta \rangle}{\|\alpha\|^2 \|\beta\|^2} = 0$), hence linearly independent. Thus $d\Psi$ is injective, so $Z := \ker(\Psi)$ is a finite central subgroup of $\mathrm{SL}_2 \times \mathrm{SL}_2$:
$$Z \le Z(\mathrm{SL}_2 \times \mathrm{SL}_2) = \{\pm I_2\} \times \{\pm I_2\} \cong (\mathbb{Z}/2\mathbb{Z})^2.$$
Moreover, when $G$ is simply connected, each $\varphi_\gamma : \mathrm{SL}_2 \to G$ is injective (since each coroot $\gamma^\vee$ is primitive in the coroot lattice $Q^\vee$), so $Z \cap (\mathrm{SL}_2 \times \{I_2\}) = Z \cap (\{I_2\} \times \mathrm{SL}_2) = \{(I_2, I_2)\}$, forcing $Z \le \langle (-I_2, -I_2) \rangle$ and $|Z| \le 2$. (For instance, in $G_2$, $(2\alpha_1 + \alpha_2)^\vee = 2\alpha_1^\vee + 3\alpha_2^\vee$, so $\alpha_2^\vee + (2\alpha_1 + \alpha_2)^\vee = 2(\alpha_1^\vee + 2\alpha_2^\vee) \in 2Q^\vee$, giving $Z = \langle (-I_2, -I_2) \rangle$ and $\Psi(\mathrm{SL}_2 \times \mathrm{SL}_2) \cong \mathrm{SO}_4 \subset G_2$; in $\mathrm{SL}_4$ and $\mathrm{Sp}_4$, $|Z| = 1$.)

Finally, let $\Gamma_S = \langle A, B \rangle \le \mathrm{SL}_2(\mathbb{Z})$ be the Sanov free subgroup generated by $A = \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}$ and $B = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix}$ (free of rank $2$ by the ping-pong lemma). Since $\Gamma_S \times \Gamma_S \cong F_2 \times F_2$ is **torsion-free** while every nontrivial element of $Z = \ker(\Psi)$ has order $2$, we have $(\Gamma_S \times \Gamma_S) \cap Z = \{(I_2, I_2)\}$. Hence $\Psi|_{\Gamma_S \times \Gamma_S} : F_2 \times F_2 \hookrightarrow G(\mathbb{Z})$ is an explicit injective homomorphism.

**(c)** By Theorem 2.1(b) of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]`, $F_2 \times F_2$ does not embed in $\mathrm{SL}_3(\mathbb{C})$. To extend this to the adjoint form $\mathrm{PGL}_3(\mathbb{C}) = \mathrm{SL}_3(\mathbb{C}) / Z_3$ (where $Z_3 = \mu_3 \cdot I_3 \cong \mathbb{Z}/3\mathbb{Z}$), suppose for contradiction that $\iota : F_2 \times F_2 \hookrightarrow \mathrm{PGL}_3(\mathbb{C})$ is an embedding. Write $H_1 = \iota(F_2 \times \{1\})$ and $H_2 = \iota(\{1\} \times F_2)$, and let $\tilde{H}_i \le \mathrm{SL}_3(\mathbb{C})$ be their full preimages under $\mathrm{SL}_3(\mathbb{C}) \to \mathrm{PGL}_3(\mathbb{C})$. Since $[H_1, H_2] = \{1\}$ in $\mathrm{PGL}_3(\mathbb{C})$, the commutator of lifts defines a bimultiplicative pairing
$$\zeta : H_1 \times H_2 \longrightarrow Z_3 \cong \mathbb{Z}/3\mathbb{Z}, \qquad [\tilde{h}_1, \tilde{h}_2] = \zeta(h_1, h_2) I_3,$$
which factors through $H_1^{\mathrm{ab}} / 3H_1^{\mathrm{ab}} \times H_2^{\mathrm{ab}} / 3H_2^{\mathrm{ab}}$. Let $H_1' := \ker(H_1 \to H_1^{\mathrm{ab}}/3H_1^{\mathrm{ab}})$. Then $[H_1 : H_1'] = 9$, so $H_1' \cong F_{10}$ contains a copy of $F_2$, and $\zeta(H_1', H_2) = \{1\}$; hence the preimages $\tilde{H}_1'$ and $\tilde{H}_2$ **strictly commute** in $\mathrm{SL}_3(\mathbb{C})$. Since $H_1'$ and $H_2$ are free, the central extensions $1 \to Z_3 \to \tilde{H}_1' \to H_1' \to 1$ and $1 \to Z_3 \to \tilde{H}_2 \to H_2 \to 1$ split, yielding commuting copies of $F_2$ in $\mathrm{SL}_3(\mathbb{C})$ with trivial intersection (as $\tilde{H}_1' \cap \tilde{H}_2 = Z_3$ is torsion while the split sections are torsion-free), hence an embedding $F_2 \times F_2 \hookrightarrow \mathrm{SL}_3(\mathbb{C})$—a contradiction. $\blacksquare$

---

### 1.2 Theorem 1.2: Unified Subgroup-Membership Undecidability and Non-Coherence

Recall that a group $\Gamma$ is **coherent** if every finitely generated subgroup of $\Gamma$ is finitely presented. We first give a completely self-contained homological proof that $F_2 \times F_2$ is non-coherent (originally due to Grunewald 1978 / Baumslag–Roseblade 1984).

**Lemma 1.2 (Non-Coherence of $F_2 \times F_2$ via Infinite-Rank $H_2$ — PROVED).**
*Let $F_2 = \langle a, b \rangle$, let $\alpha : F_2 \to \mathbb{Z}$ be the epimorphism $\alpha(a) = \alpha(b) = 1$, and let*
$$M(\mathbb{Z}) := \{(u, v) \in F_2 \times F_2 : \alpha(u) = \alpha(v)\} \le F_2 \times F_2.$$
*Then $M(\mathbb{Z})$ is $3$-generated, yet $H_2(M(\mathbb{Z}); \mathbb{Z}) \cong \mathbb{Z}[t, t^{-1}] \cong \bigoplus_{k \in \mathbb{Z}} \mathbb{Z}$ has infinite rank. In particular, $M(\mathbb{Z})$ is not finitely presented, so $F_2 \times F_2$ is non-coherent.*

*Proof.* First, $M(\mathbb{Z})$ is generated by the three elements $(a, a), (b, b), (ab^{-1}, 1)$: given $(u, v) \in M(\mathbb{Z})$, we have $(v, v) \in \langle (a, a), (b, b) \rangle$ and $(u, v)(v, v)^{-1} = (u v^{-1}, 1)$ with $u v^{-1} \in \ker(\alpha)$. Since $\mathbb{Z} = \langle a, b \mid ab^{-1} \rangle$, $\ker(\alpha)$ is the normal closure of $ab^{-1}$ in $F_2$, and every conjugate $(g (ab^{-1})^{\pm 1} g^{-1}, 1) = (g, g)(ab^{-1}, 1)^{\pm 1}(g, g)^{-1}$ lies in $\langle (a, a), (b, b), (ab^{-1}, 1) \rangle$.

Next, consider the short exact sequence
$$1 \longrightarrow N \longrightarrow M(\mathbb{Z}) \xrightarrow{\mathrm{pr}_2} F_2 \longrightarrow 1,$$
where $N = \ker(\alpha) \times \{1\}$. Applying Reidemeister–Schreier to $\ker(\alpha) \le F_2$ with the Schreier transversal $\{a^k : k \in \mathbb{Z}\}$, we find that $\ker(\alpha)$ is freely generated by $\{c_k := a^k (b a^{-1}) a^{-k} : k \in \mathbb{Z}\}$. In $M(\mathbb{Z})$, conjugation by $(a, a)$ sends $c_k \mapsto c_{k+1}$, and conjugation by $(b, b)$ sends $c_k \mapsto c_0 c_{k+1} c_0^{-1} \equiv c_{k+1}$ in $N^{\mathrm{ab}} = H_1(N; \mathbb{Z})$. Therefore, as a $\mathbb{Z}[F_2]$-module, $H_1(N; \mathbb{Z}) \cong \mathbb{Z}[t, t^{-1}]$ with both generators $a, b \in F_2$ acting by multiplication by $t$.

In the Lyndon–Hochschild–Serre spectral sequence $E^2_{p,q} = H_p(F_2; H_q(N; \mathbb{Z})) \Rightarrow H_{p+q}(M(\mathbb{Z}); \mathbb{Z})$, both $F_2$ and $N$ are free groups, so $E^2_{p,q} = 0$ whenever $p \ge 2$ or $q \ge 2$. Hence all differentials $d^r$ ($r \ge 2$) vanish, giving
$$H_2(M(\mathbb{Z}); \mathbb{Z}) \cong E^2_{1, 1} = H_1\bigl(F_2; \, \mathbb{Z}[t, t^{-1}]\bigr).$$
Tensoring the standard free resolution $0 \to \mathbb{Z}[F_2]^2 \xrightarrow{(a-1, \, b-1)} \mathbb{Z}[F_2] \to \mathbb{Z} \to 0$ with $M = \mathbb{Z}[t, t^{-1}]$ yields $0 \to M \oplus M \xrightarrow{(t-1, \, t-1)} M \to 0$, whose kernel is
$$H_1(F_2; M) = \{(m, -m) : m \in \mathbb{Z}[t, t^{-1}]\} \cong \mathbb{Z}[t, t^{-1}] \cong \bigoplus_{k \in \mathbb{Z}} \mathbb{Z}.$$
Because every finitely presented group admits a classifying space with finite $2$-skeleton and therefore has finitely generated $H_2(\cdot; \mathbb{Z})$, $M(\mathbb{Z})$ is not finitely presented. $\blacksquare$

**Theorem 1.2 (Undecidability of Subgroup Membership & Non-Coherence Across All Split Simple Rank-$\ge 2$ Lattices Except Type $A_2$ — PROVED).**
*Let $G(\mathbb{Z})$ be any split simple Chevalley group of irreducible type $\Phi \neq A_2$ and rank $\ge 2$ (of any isogeny type, including $\mathrm{SL}_{d \ge 4}(\mathbb{Z})$, $\mathrm{Sp}_{2n \ge 4}(\mathbb{Z})$, $\mathrm{SO}(n, n+1)(\mathbb{Z})$ ($n \ge 2$), $\mathrm{SO}(n, n)(\mathbb{Z})$ ($n \ge 4$), $G_2(\mathbb{Z})$, $F_4(\mathbb{Z})$, $E_6(\mathbb{Z})$, $E_7(\mathbb{Z})$, and $E_8(\mathbb{Z})$). Then:*
1. *$G(\mathbb{Z})$ is **non-coherent**;*
2. *$G(\mathbb{Z})$ has **undecidable finitely generated subgroup membership problem** (there exists a fixed finitely generated subgroup $H \le G(\mathbb{Z})$ for which deciding $g \in H$ is undecidable).*

*Consequently, across the entire Killing–Cartan classification of split simple rank-$\ge 2$ arithmetic lattices, **type $A_2$ ($\mathrm{SL}_3(\mathbb{Z})$ and $\mathrm{PGL}_3(\mathbb{Z})$) is the sole open exception** for both coherence (Serre–Wise) and finitely generated subgroup membership.*

*Proof.* By Theorem 1.1(b), there is an explicit computable embedding $\Psi|_{\Gamma_S \times \Gamma_S} : F_2 \times F_2 \hookrightarrow G(\mathbb{Z})$.
(1) By Lemma 1.2, $\Psi(M(\mathbb{Z})) \le G(\mathbb{Z})$ is a $3$-generated subgroup that is not finitely presented, proving $G(\mathbb{Z})$ is non-coherent.
(2) By Novikov (1955), Boone (1958), and the Higman–Neumann–Neumann $2$-generator embedding theorem (1949), there exists a finitely presented $2$-generator group $Q = \langle x_1, x_2 \mid R \rangle$ with undecidable word problem. Let $\pi : F_2 \to Q$ be the canonical epimorphism and form Mihailova's fiber product (1958)
$$M(Q) := \{(u, v) \in F_2 \times F_2 : \pi(u) = \pi(v)\} = \langle (x_1, x_1), (x_2, x_2), (r, 1)_{r \in R} \rangle \le F_2 \times F_2.$$
Then $H := \Psi(M(Q)) \le G(\mathbb{Z})$ is finitely generated, and for any word $w \in F_2$, $\Psi(w, 1) \in H \iff (w, 1) \in M(Q) \iff \pi(w) = 1$ in $Q$, which is undecidable. $\blacksquare$

---

### 1.3 Theorem 1.3: Unified Undecidability of General Arithmeticity Across All Split Simple Rank-$\ge 2$ Lattices Except Type $A_2$

Recall that a finitely generated subgroup $\Gamma = \langle S \rangle \le G(\mathbb{Z})$ is called **arithmetic** (in the general sense of Detinko–Flannery–O'Brien and Sarnak) if it has finite index in the $\mathbb{Z}$-points of its Zariski closure:
$$[\overline{\Gamma}^{\mathrm{Zar}}(\mathbb{Z}) : \Gamma] < \infty.$$
We now prove that general arithmeticity is **undecidable** in **every** split simple Chevalley group $G(\mathbb{Z})$ of type $\Phi \neq A_2$ and rank $\ge 2$, via a completely self-contained reduction from the Adian–Rabin theorem through the $\mathrm{SL}_2 \times \mathrm{SL}_2$ embedding of Theorem 1.1(b).

First we record the elementary finite-index property of the Sanov subgroup.

**Lemma 1.3 (Index of the Sanov Subgroup in $\mathrm{SL}_2(\mathbb{Z})$ — PROVED).**
*The Sanov free subgroup $\Gamma_S = \langle A, B \rangle \le \mathrm{SL}_2(\mathbb{Z})$, where $A = \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}$ and $B = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix}$, satisfies $\Gamma(2) = \{\pm I_2\} \times \Gamma_S$, where $\Gamma(2) = \ker(\mathrm{SL}_2(\mathbb{Z}) \to \mathrm{SL}_2(\mathbb{Z}/2\mathbb{Z}))$. In particular, $[\mathrm{SL}_2(\mathbb{Z}) : \Gamma_S] = 12$.*

*Proof.* Clearly $\Gamma_S \le \Gamma(2)$, and $-I_2 \notin \Gamma_S$ because $\Gamma_S \cong F_2$ is torsion-free. Conversely, let $M = \begin{pmatrix} a & b \\ c & d \end{pmatrix} \in \Gamma(2)$ (so $a, d$ are odd, $b, c$ are even, and $ad - bc = 1$). We show $M \in \langle -I_2, A, B \rangle$ by induction on $|a| + |c|$:
- If $c = 0$, then $ad = 1$, so $a = d = \pm 1$; multiplying by $-I_2$ if $a = -1$ yields $A^{b/2}$.
- If $c \neq 0$, then $|a| \neq |c|$ since $a$ is odd and $c$ is even.
  - If $|a| > |c|$, choose $k \in \mathbb{Z}$ with $a + 2kc \in [-|c|, |c|]$; since $a + 2kc$ is odd while $|c|$ is even, $|a + 2kc| < |c| < |a|$, so $A^k M$ has strictly smaller $|a| + |c|$.
  - If $|c| > |a|$, choose $k \in \mathbb{Z}$ with $c + 2ka \in [-|a|, |a|]$; since $c + 2ka$ is even while $|a|$ is odd, $|c + 2ka| < |a| < |c|$, so $B^k M$ has strictly smaller $|a| + |c|$.

Hence $\Gamma(2) = \{\pm I_2\} \times \Gamma_S$, and $[\mathrm{SL}_2(\mathbb{Z}) : \Gamma_S] = 2 \cdot |\mathrm{SL}_2(\mathbb{Z}/2\mathbb{Z})| = 12$. $\blacksquare$

**Theorem 1.3 (Undecidability of General Arithmeticity Across All Split Simple Rank-$\ge 2$ Lattices Except Type $A_2$ — PROVED).**
*(a) Let $G(\mathbb{Z})$ be any split simple Chevalley group of irreducible type $\Phi \neq A_2$ and rank $\ge 2$ (of any isogeny type). There is no algorithm that, given a finite subset $S \subset G(\mathbb{Z})$, decides whether $\Gamma = \langle S \rangle$ is arithmetic ($[\overline{\Gamma}^{\mathrm{Zar}}(\mathbb{Z}) : \Gamma] < \infty$).*

*(b) Combined with Theorem 2.3 of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]` (which settles all proper Zariski-closure strata of $\mathrm{SL}_3(\mathbb{Z})$), **type $A_2$ ($\mathrm{SL}_3(\mathbb{Z}) / \mathrm{PGL}_3(\mathbb{Z})$) is the unique open case for general arithmeticity across the entire Killing–Cartan classification of split simple rank-$\ge 2$ lattices**.*

*Proof.* By the Adian–Rabin theorem (1955, 1958), there is no algorithm deciding whether a finite presentation $Q = \langle x_1, \dots, x_k \mid R \rangle$ ($k \ge 1$) defines a finite group (indeed, even distinguishing $Q = \{1\}$ from infinite $Q$ is undecidable).

Given any finite presentation $Q = \langle x_1, \dots, x_k \mid R \rangle$, add one redundant generator $x_{k+1}$ and relator $x_{k+1} = 1$, obtaining the isomorphic presentation
$$Q \cong \langle x_1, \dots, x_{k+1} \mid R' \rangle, \qquad R' := R \cup \{x_{k+1}\}.$$
Let $\pi : F_{k+1} \to Q$ be the canonical epimorphism; by construction, $x_{k+1} \in \ker(\pi) \setminus \{1\}$, so $\ker(\pi) \neq \{1\}$ unconditionally.

Embed $F_{k+1}$ as an explicit index-$k$ subgroup of $\Gamma_S = \langle A, B \rangle \le \mathrm{SL}_2(\mathbb{Z})$ by taking the kernel of $\Gamma_S \to \mathbb{Z}/k\mathbb{Z}$ ($A \mapsto 1, B \mapsto 0$), which by Schreier's theorem has the explicit free basis
$$\{A^k\} \cup \{A^j B A^{-j} : 0 \le j \le k - 1\}.$$
By Lemma 1.3, $[\mathrm{SL}_2(\mathbb{Z}) : F_{k+1}] = 12k < \infty$. Form the Mihailova fiber product
$$M(Q) := \{(u, v) \in F_{k+1} \times F_{k+1} : \pi(u) = \pi(v)\} \le \mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z}),$$
which has the effectively computable finite generating set
$$S_Q := \{(x_i, x_i) : 1 \le i \le k + 1\} \cup \{(r, 1) : r \in R'\}.$$
Let $\Psi : \mathrm{SL}_2 \times \mathrm{SL}_2 \to G$ be the $\mathbb{Z}$-homomorphism of Theorem 1.1(b), and set
$$\Gamma_Q := \Psi(M(Q)) = \langle \Psi(S_Q) \rangle \le G(\mathbb{Z}).$$
We verify two claims:

1. **Exact Zariski closure:** Since $F_{k+1}$ has finite index in $\mathrm{SL}_2(\mathbb{Z})$ and $\mathrm{SL}_2$ is connected, $F_{k+1}$ is Zariski-dense in $\mathrm{SL}_2$. Because $\ker(\pi)$ is a nontrivial normal subgroup of the torsion-free group $F_{k+1}$, $\ker(\pi)$ is infinite, so its Zariski closure $N := \overline{\ker(\pi)}^{\mathrm{Zar}}$ is an infinite normal algebraic subgroup of $\mathrm{SL}_2$. As $\mathrm{SL}_2$ is simple, $N^\circ = \mathrm{SL}_2$, whence $\overline{\ker(\pi)}^{\mathrm{Zar}} = \mathrm{SL}_2$. Since $M(Q)$ contains both $\ker(\pi) \times \{1\}$ and the diagonal $\Delta(F_{k+1})$, we obtain
   $$\overline{M(Q)}^{\mathrm{Zar}} \supseteq (\mathrm{SL}_2 \times \{1\}) \cdot \Delta(\mathrm{SL}_2) = \mathrm{SL}_2 \times \mathrm{SL}_2,$$
   so $\overline{M(Q)}^{\mathrm{Zar}} = \mathrm{SL}_2 \times \mathrm{SL}_2$ **unconditionally**. Setting $H := \Psi(\mathrm{SL}_2 \times \mathrm{SL}_2) \le G$ (a closed algebraic $\mathbb{Q}$-subgroup isomorphic to $(\mathrm{SL}_2 \times \mathrm{SL}_2)/Z$), we have
   $$\overline{\Gamma_Q}^{\mathrm{Zar}} = \Psi\bigl(\overline{M(Q)}^{\mathrm{Zar}}\bigr) = H.$$

2. **Exact arithmeticity equivalence:** Because $\Psi : \mathrm{SL}_2 \times \mathrm{SL}_2 \to H$ is a central $\mathbb{Q}$-isogeny defined over $\mathbb{Z}$, $\Psi(\mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z}))$ is an arithmetic subgroup of $H$ (Borel–Harish-Chandra 1962), hence has finite index in $H(\mathbb{Z})$. Since $F_{k+1} \times F_{k+1}$ has finite index $(12k)^2$ in $\mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z})$ and is torsion-free (so $\Psi|_{F_{k+1} \times F_{k+1}}$ is injective), we have
   $$[H(\mathbb{Z}) : \Gamma_Q] < \infty \iff [\Psi(F_{k+1} \times F_{k+1}) : \Psi(M(Q))] < \infty \iff [F_{k+1} \times F_{k+1} : M(Q)] < \infty.$$
   Finally, the surjection $F_{k+1} \times F_{k+1} \to Q$, $(u, v) \mapsto \pi(v)\pi(u)^{-1}$, has fibers equal precisely to the left cosets of $M(Q)$ (since $(u_2^{-1} u_1, v_2^{-1} v_1) \in M(Q) \iff \pi(u_2)^{-1}\pi(u_1) = \pi(v_2)^{-1}\pi(v_1) \iff \pi(v_2)\pi(u_2)^{-1} = \pi(v_1)\pi(u_1)^{-1}$), giving $[F_{k+1} \times F_{k+1} : M(Q)] = |Q|$.

Therefore, $\Gamma_Q$ is arithmetic ($[\overline{\Gamma_Q}^{\mathrm{Zar}}(\mathbb{Z}) : \Gamma_Q] < \infty$) if and only if $|Q| < \infty$. Since finiteness of $Q$ is undecidable, general arithmeticity in $G(\mathbb{Z})$ is undecidable. $\blacksquare$

**Remark 1.4 (General Arithmeticity vs. Zariski-Dense Arithmeticity — OPEN for $\Phi \notin \{A_2, A_{\ge 3}\}$).**
In Theorem 1.3(a), the subgroups $\Gamma_Q \le G(\mathbb{Z})$ have proper Zariski closure $H = \Psi(\mathrm{SL}_2 \times \mathrm{SL}_2) \subsetneq G$. The stronger **Zariski-dense arithmeticity problem** asks to decide whether $[G(\mathbb{Z}) : \Gamma] < \infty$ when $\Gamma \le G(\mathbb{Z})$ is promised to be **Zariski-dense in $G$**.
- For $G = \mathrm{SL}_d$ ($d \ge 4$), `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]` (extending Peng `[Hexagon 2612.02544]` from $d \ge 6$ down to $d \ge 4$) proves that even **Zariski-dense arithmeticity** is undecidable.
- For $G = \mathrm{SL}_3$, **both** general arithmeticity (isolated to Stratum 5 by Theorem 2.3 of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]`) and Zariski-dense arithmeticity remain **OPEN**.
- For $G = \mathrm{Sp}_{2n}$ ($n \ge 2$), $\mathrm{SO}(p, q)$ ($p, q \ge 2$), $G_2$, $F_4$, $E_6$, $E_7$, $E_8$, **general arithmeticity** is settled as **UNDECIDABLE** by Theorem 1.3(a), while the **Zariski-dense** refinement remains **OPEN** (requiring a Zariski-densifying lift of $M(Q)$ inside $G(\mathbb{Z})$ that preserves the thin/arithmetic dichotomy).

---

## 2. Non-Aspherical Universal Mapping-Degree Targets via Strong Inflexibility

In `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` (`[Hexagon 2612.04005]`), a single fixed closed connected oriented **aspherical** $9$-manifold $N^9$ is constructed such that, as $W^9$ ranges over closed connected oriented $9$-manifolds, the mapping-degree set $D(W^9, N^9)$ realizes **precisely all computably enumerable subsets of $\mathbb{Z}$ containing $0$**. Independently, `[MathProofs: StronglyInflexibleManifoldsFromDimensionEighteen]` (`[Hexagon 2612.03772]`) constructs closed connected oriented **simply connected strongly inflexible** manifolds $M^m$ (satisfying $D(M^m, M^m) \subseteq \{-1, 0, 1\}$, with $\pi_2(M^m) \otimes \mathbb{Q} \cong \mathbb{Q}^4$) in every even dimension $m \ge 18$ and every odd dimension $m \ge 21$.

We now cross these two results via an exact degree-factorization theorem that holds with zero cross-factor leakage.

### 2.1 Theorem 2.1: Exact Product Degree Factorization

**Theorem 2.1 (Exact Product Degree Factorization — PROVED, completely self-contained).**
*Let $W^n$ and $N^n$ be closed connected oriented $n$-manifolds with $N^n$ **aspherical** ($\pi_k(N^n) = 0$ for all $k \ge 2$), and let $M^m$ be any closed connected oriented **simply connected** $m$-manifold ($\pi_1(M^m) = 1$). Fix basepoints $w_0 \in W^n, y_0 \in M^m$, let $\iota_1 : W^n \to W^n \times M^m$ ($w \mapsto (w, y_0)$) and $\iota_2 : M^m \to W^n \times M^m$ ($y \mapsto (w_0, y)$) be the slice inclusions, and let $p_1 : N^n \times M^m \to N^n$ and $p_2 : N^n \times M^m \to M^m$ be the coordinate projections.*

*Then for **every** continuous map $f : W^n \times M^m \to N^n \times M^m$,*
$$\deg(f) = \deg(p_1 \circ f \circ \iota_1) \cdot \deg(p_2 \circ f \circ \iota_2).$$
*Consequently, the mapping-degree set factors **identically** as the pointwise product*
$$D(W^n \times M^m, \, N^n \times M^m) = D(W^n, N^n) \cdot D(M^m, M^m) := \{a \cdot b : a \in D(W^n, N^n), \; b \in D(M^m, M^m)\}.$$

*Proof.* Let $\mathrm{pr}_1 : W^n \times M^m \to W^n$ and $\mathrm{pr}_2 : W^n \times M^m \to M^m$ be the coordinate projections, and set $g := p_1 \circ f \circ \iota_1 : W^n \to N^n$ and $h := p_2 \circ f : W^n \times M^m \to M^m$.

**Step 1 (Homotopy factorization of $p_1 \circ f$).** Set $x_0 := p_1(f(w_0, y_0)) \in N^n$. Both $p_1 \circ f$ and $g \circ \mathrm{pr}_1$ map $(w_0, y_0)$ to $x_0$. Because $\pi_1(M^m, y_0) = 1$, the projection induces an isomorphism $\mathrm{pr}_{1*} : \pi_1(W^n \times M^m, (w_0, y_0)) \xrightarrow{\sim} \pi_1(W^n, w_0)$ with inverse $\iota_{1*}$. Hence on fundamental groups,
$$(g \circ \mathrm{pr}_1)_* = (p_1 \circ f)_* \circ \iota_{1*} \circ \mathrm{pr}_{1*} = (p_1 \circ f)_*.$$
Since $W^n \times M^m$ has the homotopy type of a connected CW complex and $N^n$ is an Eilenberg–MacLane space $K(\pi_1(N^n), 1)$, two basepoint-preserving maps $W^n \times M^m \to N^n$ inducing the same homomorphism on $\pi_1$ are homotopic (Hatcher, *Algebraic Topology*, Proposition 1B.9). Thus $p_1 \circ f \simeq g \circ \mathrm{pr}_1$, so $f$ is homotopic to
$$\tilde{f} := (g \circ \mathrm{pr}_1, \, h) : W^n \times M^m \longrightarrow N^n \times M^m.$$

**Step 2 (Cohomological vanishing of all cross-terms).** Let $\omega_W \in H^n(W^n; \mathbb{Q})$, $\omega_N \in H^n(N^n; \mathbb{Q})$, and $\omega_M \in H^m(M^m; \mathbb{Q})$ denote the images of the integral orientation classes in rational cohomology, so that $\omega_{N \times M} = p_1^*(\omega_N) \smile p_2^*(\omega_M)$ and $\omega_{W \times M} = \mathrm{pr}_1^*(\omega_W) \smile \mathrm{pr}_2^*(\omega_M)$. Pulling back $\omega_{N \times M}$ along $\tilde{f}$ gives
$$\tilde{f}^*(\omega_{N \times M}) = (g \circ \mathrm{pr}_1)^*(\omega_N) \smile h^*(\omega_M) = \deg(g) \cdot \mathrm{pr}_1^*(\omega_W) \smile h^*(\omega_M).$$
By the Künneth theorem over $\mathbb{Q}$, $h^*(\omega_M) \in H^m(W^n \times M^m; \mathbb{Q})$ decomposes uniquely as
$$h^*(\omega_M) = \mathrm{pr}_2^*(c) + \sum_{\substack{i + j = m \\ i \ge 1}} \sum_r \mathrm{pr}_1^*(a_{i, r}) \smile \mathrm{pr}_2^*(b_{j, r}),$$
where $c \in H^m(M^m; \mathbb{Q})$, $a_{i, r} \in H^i(W^n; \mathbb{Q})$, and $b_{j, r} \in H^j(M^m; \mathbb{Q})$.
- For every term with $i \ge 1$, $\mathrm{pr}_1^*(\omega_W) \smile \mathrm{pr}_1^*(a_{i, r}) = \mathrm{pr}_1^*(\omega_W \smile a_{i, r}) = 0$ because $\omega_W \smile a_{i, r} \in H^{n+i}(W^n; \mathbb{Q}) = 0$ (as $n + i > n = \dim W^n$).
- Applying $\iota_2^*$ to the decomposition kills all $i \ge 1$ terms (since $\mathrm{pr}_1 \circ \iota_2$ is constant) and satisfies $\mathrm{pr}_2 \circ \iota_2 = \mathrm{id}_{M^m}$, so
  $$c = \iota_2^*(h^*(\omega_M)) = (h \circ \iota_2)^*(\omega_M) = \deg(h \circ \iota_2) \cdot \omega_M.$$

Substituting back yields
$$\tilde{f}^*(\omega_{N \times M}) = \deg(g) \cdot \deg(h \circ \iota_2) \cdot \bigl(\mathrm{pr}_1^*(\omega_W) \smile \mathrm{pr}_2^*(\omega_M)\bigr) = \deg(g) \cdot \deg(h \circ \iota_2) \cdot \omega_{W \times M}.$$
Since $H^{n+m}(W^n \times M^m; \mathbb{Z}) \cong \mathbb{Z} \hookrightarrow \mathbb{Q}$ is torsion-free, we conclude $\deg(f) = \deg(\tilde{f}) = \deg(g) \cdot \deg(h \circ \iota_2)$, establishing $D(W^n \times M^m, N^n \times M^m) \subseteq D(W^n, N^n) \cdot D(M^m, M^m)$.

Conversely, for any $a \in D(W^n, N^n)$ and $b \in D(M^m, M^m)$, choosing $g : W^n \to N^n$ of degree $a$ and $\psi : M^m \to M^m$ of degree $b$, the product map $g \times \psi : W^n \times M^m \to N^n \times M^m$ has degree $a \cdot b \in D(W^n \times M^m, N^n \times M^m)$. $\blacksquare$

---

### 2.2 Theorem 2.2 & Corollary 2.3: Sharp Inflexibility Criterion and Non-Aspherical Universal Targets

**Theorem 2.2 (Sharp Inflexibility Criterion & Non-Aspherical Universal Mapping-Degree Targets — PROVED MODULO `[Hexagon 2612.04005]` and `[Hexagon 2612.03772]`).**
*Let $N^9$ be the fixed universal aspherical $9$-manifold of `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]` (`[Hexagon 2612.04005]`), and let $M^m$ be any closed connected oriented simply connected $m$-manifold ($m \ge 1$).*

1. *(Sharp necessary and sufficient criterion)* The family of nonnegative mapping-degree sets $\{D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0} : W^9 \text{ closed oriented } 9\text{-manifold}\}$ equals the class of **all computably enumerable subsets of $\mathbb{Z}_{\ge 0}$ containing $0$** **if and only if** $M^m$ is **strongly inflexible** ($D(M^m, M^m) \subseteq \{-1, 0, 1\}$).
   - *Exact signed preservation when $M^m$ is chiral strongly inflexible ($D(M^m, M^m) = \{0, 1\}$):* $D(W^9 \times M^m, N^9 \times M^m) = D(W^9, N^9)$ identically for every $W^9$, realizing all c.e. subsets of $\mathbb{Z}$ containing $0$.
   - *Exact unsigned preservation for any strongly inflexible $M^m$ ($\{0, 1\} \subseteq D(M^m, M^m) \subseteq \{-1, 0, 1\}$):* $D(W^9, N^9) \subseteq D(W^9 \times M^m, N^9 \times M^m) \subseteq D(W^9, N^9) \cup (-D(W^9, N^9))$, and for every c.e. $A \subseteq \mathbb{Z}_{\ge 0}$ with $0 \in A$, choosing $W^9$ with $D(W^9, N^9) = A$ yields $D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0} = A$.
   - *Flexible blow-up obstruction:* If $M^m$ is **not** strongly inflexible, then for every $W^9$, $D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0}$ is either $\{0\}$ or **infinite** (never realizing $\{0, 1\}$ or any finite set of cardinality $\ge 2$). In particular, for $M^m = S^m$ ($m \ge 2$), $D(W^9 \times S^m, N^9 \times S^m) = \mathbb{Z} \cdot D(W^9, N^9)$.

2. *(Non-aspherical universal targets in every dimension $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$)* Taking $M^{d-9}$ to be the simply connected strongly inflexible $(d-9)$-manifold of `[MathProofs: StronglyInflexibleManifoldsFromDimensionEighteen]` (`[Hexagon 2612.03772]`, which exists for every even $m \ge 18$ and every odd $m \ge 21$), for every $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$ the fixed closed connected oriented $d$-manifold
   $$X^d := N^9 \times M^{d-9}$$
   is **non-aspherical** (with $\pi_1(X^d) \cong \pi_1(N^9)$ and $\pi_2(X^d) \otimes \mathbb{Q} \cong \mathbb{Q}^4 \neq 0$) and satisfies
   $$\bigl\{D(Z^d, X^d) \cap \mathbb{Z}_{\ge 0} : Z^d \text{ closed oriented } d\text{-manifold}\bigr\} = \bigl\{A \subseteq \mathbb{Z}_{\ge 0} : 0 \in A, \; A \in \Sigma_1^0\bigr\},$$
   with an effective compiler from c.e. indices $e$ to triangulated product sources $Z_e^d = W_e^9 \times M^{d-9}$.

*Proof.*
**(1)** By Theorem 2.1, $D(W^9 \times M^m, N^9 \times M^m) = D(W^9, N^9) \cdot D(M^m, M^m)$ for every $W^9$.
- *($\Leftarrow$):* Assume $M^m$ is strongly inflexible, so $\{0, 1\} \subseteq D(M^m, M^m) \subseteq \{-1, 0, 1\}$. If $D(M^m, M^m) = \{0, 1\}$, then $D(W^9, N^9) \cdot \{0, 1\} = D(W^9, N^9)$ (as $0 \in D(W^9, N^9)$). In general, for any c.e. subset $A \subseteq \mathbb{Z}_{\ge 0}$ with $0 \in A$, `[Hexagon 2612.04005]` yields a closed oriented $9$-manifold $W^9$ with $D(W^9, N^9) = A \subseteq \mathbb{Z}_{\ge 0}$. Then $A \cdot D(M^m, M^m)$ equals either $A$ or $A \cup (-A)$, so in both cases $(A \cdot D(M^m, M^m)) \cap \mathbb{Z}_{\ge 0} = A$. Conversely, by simplicial approximation (Lemma 1.2 of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]`), $D(Z, X)$ is always c.e. for any finite triangulated closed oriented manifolds $Z, X$.
- *($\Rightarrow$):* Assume $M^m$ is not strongly inflexible, so there exists $b \in D(M^m, M^m)$ with $|b| \ge 2$. Since $D(M^m, M^m)$ is closed under multiplication (composition of self-maps), $b^2 \ge 4$ lies in $D(M^m, M^m)$, hence $b^{2k} \in D(M^m, M^m)$ for every $k \ge 0$. Suppose for some $W^9$ that $D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0}$ contains a positive integer $c > 0$. Writing $c = a \cdot b_0$ with $a \in D(W^9, N^9)$ and $b_0 \in D(M^m, M^m)$, we have $b_0 b^{2k} \in D(M^m, M^m)$ for every $k \ge 0$, so
  $$c \cdot b^{2k} = a \cdot (b_0 b^{2k}) \in D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0} \qquad \text{for all } k \ge 0.$$
  Thus $D(W^9 \times M^m, N^9 \times M^m) \cap \mathbb{Z}_{\ge 0}$ is either $\{0\}$ or infinite, and can never realize the c.e. set $\{0, 1\}$. For $M^m = S^m$ ($m \ge 2$), $D(S^m, S^m) = \mathbb{Z}$, giving $D(W^9 \times S^m, N^9 \times S^m) = \mathbb{Z} \cdot D(W^9, N^9)$.

**(2)** For $m \in \{18, 20, 22, \dots\} \cup \{21, 23, 25, \dots\}$, $d = 9 + m$ ranges over $\{27, 29\} \cup \mathbb{Z}_{\ge 30}$. The manifolds $M^m$ of `[Hexagon 2612.03772]` are simply connected, strongly inflexible, and have four degree-$2$ generators in their minimal Sullivan algebras, so $\pi_2(X^d) \otimes \mathbb{Q} \cong \pi_2(M^m) \otimes \mathbb{Q} \cong \mathbb{Q}^4 \neq 0$, confirming $X^d$ is non-aspherical. Every $D(Z^d, X^d) \cap \mathbb{Z}_{\ge 0}$ is $\Sigma_1^0$ and contains $0$ (by simplicial approximation), while every $\Sigma_1^0$ subset $A \subseteq \mathbb{Z}_{\ge 0}$ containing $0$ is already realized by the product source $Z^d = W^9 \times M^{d-9}$ by part (1). $\blacksquare$

**Corollary 2.3 (Non-Aspherical Lifting of the Three-Way Equivalence & Arithmetical Hierarchy — PROVED MODULO Theorem 2.2 & `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]`).**
*For every $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$, the shifted positive mapping-degree sets $D^+(Z^d, X^d) := \{n \in \mathbb{N} : n + 1 \in D(Z^d, X^d)\}$ into the fixed **non-aspherical** $d$-manifold $X^d = N^9 \times M^{d-9}$ coincide identically (with effective compilers in every direction) with:*
1. *computably enumerable ($\Sigma_1^0$) subsets of $\mathbb{N}$;*
2. *rational and integral single-occurrence affine-line $3$-tensor rank charts $\{n \in \mathbb{N} : \operatorname{rank}_R(T_0 + nE) \le r\}$ ($R \in \{\mathbb{Q}, \mathbb{Z}\}$).*

*Moreover, prenex quantification over $[n + 1 \in D(Z^d, X^d)]$ realizes every level $\Sigma_n^0 / \Pi_n^0$ ($n \ge 1$) of the arithmetical hierarchy completely, lifting Theorems 1.1 and 1.3 and Corollary 1.4 of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]` verbatim from aspherical $N^9$ to non-aspherical $X^d$.*

*Proof.* Immediate from Theorem 2.2(2) composed with Theorems 1.1 and 1.3 and Corollary 1.4 of `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]`. $\blacksquare$

---

## 3. Synthesis and Open Problems

### Unified Classification Table

| Domain / Class | Structural / Algorithmic Status | Governing Obstruction / Mechanism | Reference |
|---|---|---|---|
| Split simple $G(\mathbb{Z})$, rank $\ge 2$, $\Phi \neq A_2$ ($A_{\ge 3}, B_{\ge 2}, C_{\ge 2}, D_{\ge 4}, G_2, F_4, E_{6,7,8}$) | Contains $F_2 \times F_2$; **non-coherent**; **undecidable** subgroup membership; **undecidable** general arithmeticity | Strongly orthogonal root pair $(\alpha, \beta)$ with $\alpha$ long $\implies \Psi : \mathrm{SL}_2 \times \mathrm{SL}_2 \to G$ | **PROVED** (Thms 1.1–1.3) |
| Split simple $G(\mathbb{Z})$, type $A_2$ ($\mathrm{SL}_3(\mathbb{Z}), \mathrm{PGL}_3(\mathbb{Z})$) | **No $F_2 \times F_2$**; coherence, subgroup membership, and Stratum-5 arithmeticity **OPEN** (proper strata decidable) | Unique rank-$\ge 2$ root system with no orthogonal roots | **PROVED** (Thm 1.1(c)) / **OPEN** |
| Non-aspherical targets $X^d = N^9 \times M^{d-9}$ ($M$ simply connected strongly inflexible, $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$) | Realizes **all** c.e. nonnegative degree sets containing $0$; lifts 3-tensor equivalence & $\Sigma_n^0$ hierarchy | Exact degree factorization $D(W \times M, N \times M) = D(W, N) \cdot D(M, M)$ + strong inflexibility | **PROVED / PROVED MODULO** (Thms 2.1–2.2, Cor 2.3) |
| Non-aspherical targets $N^9 \times M^m$ ($M$ simply connected **flexible**, e.g. $S^m$) | Degree set on $W^9 \times M^m$ is **always $\{0\}$ or infinite** (never realizes $\{0, 1\}$) | Multiplicative blow-up by $b^{2k} \in D(M^m, M^m)$ ($|b| \ge 2$) | **PROVED** (Thms 2.1–2.2) |

### Open Problems

1. **Zariski-Dense Arithmeticity in $\mathrm{Sp}_{2n \ge 4}(\mathbb{Z}), G_2(\mathbb{Z}), F_4(\mathbb{Z}), E_6(\mathbb{Z}), E_7(\mathbb{Z}), E_8(\mathbb{Z})$ (`OPEN`).** Theorem 1.3(a) proves undecidability of general arithmeticity ($[\overline{\Gamma}^{\mathrm{Zar}}(\mathbb{Z}) : \Gamma] < \infty$) in all split simple rank-$\ge 2$ lattices with $\Phi \neq A_2$. Does the stronger **Zariski-dense** arithmeticity problem ($[G(\mathbb{Z}) : \Gamma] < \infty$ for Zariski-dense $\Gamma \le G(\mathbb{Z})$), currently known undecidable for $\mathrm{SL}_{d \ge 4}(\mathbb{Z})$ (`[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`), also admit an undecidability proof in $\mathrm{Sp}_4(\mathbb{Z})$, $G_2(\mathbb{Z})$, and all other types $\Phi \neq A_2$?
2. **Coherence, Subgroup Membership, and Zariski-Dense Arithmeticity in $\mathrm{SL}_3(\mathbb{Z})$ (`OPEN`).** By Theorems 1.1–1.3, type $A_2$ is now the sole remaining open case across the entire Killing–Cartan classification of split simple rank-$\ge 2$ lattices for all three problems.
3. **Non-Aspherical Universal Targets in Dimensions $10 \le d \le 26$ and $d = 28$ (`OPEN`).** Theorem 2.2 yields non-aspherical universal mapping-degree targets in every dimension $d \in \{27, 29\} \cup \mathbb{Z}_{\ge 30}$. Closing the remaining gap $d \in \{10, \dots, 26, 28\}$ reduces directly to constructing simply connected strongly inflexible manifolds in dimensions $m \in \{8, \dots, 17, 19\}$ (or non-product constructions).
4. **Signed Universality of $N^9 \times M^{d-9}$ (`OPEN`).** Determine whether the explicit strongly inflexible manifolds $M^{18+2j}$ and $M^{21+2j}$ of `[Hexagon 2612.03772]` are chiral ($D(M^m, M^m) = \{0, 1\}$, e.g., via nonvanishing signature or Pontryagin numbers), which by Theorem 2.2(1) immediately upgrades $X^d = N^9 \times M^{d-9}$ to full **signed** realization of all c.e. subsets of $\mathbb{Z}$ containing $0$.

---

## References

- **Classical & External Literature:** S. I. Adian (1955); G. Baumslag and J. E. Roseblade (*J. London Math. Soc.* 30, 1984); W. W. Boone (1958); A. Borel and Harish-Chandra (*Ann. of Math.* 75, 1962); D. Crowley and C. Löh (*Geom. Topol.* 19, 2015); A. Detinko, D. Flannery, and E. O'Brien; F. J. Grunewald (1978); A. Hatcher, *Algebraic Topology* (Cambridge, 2002); G. Higman, B. H. Neumann, and H. Neumann (*J. London Math. Soc.* 24, 1949); K. A. Mihailova (1958); P. S. Novikov (1955); X. Peng (`[Hexagon 2612.02544]`); M. O. Rabin (*Ann. of Math.* 67, 1958); I. N. Sanov (1947); J.-P. Serre (1979); R. Steinberg, *Lectures on Chevalley Groups* (Yale, 1968); D. T. Wise (2020).
- **Hexagon & MathProofs Deposits:** `[Hexagon 2612.02544]`, `[Hexagon 2612.03772]`, `[Hexagon 2612.04005]`, `[MathProofs: ArithmeticityUndecidableInSL4AndSL5]`, `[MathProofs: OneAsphericalNineManifoldRealizesAllMappingDegreeSets]`, `[MathProofs: StronglyInflexibleManifoldsFromDimensionEighteen]`, `[MathProofs: TopologicalMultilinearRealizationAndSL3CoherenceWall]`.
