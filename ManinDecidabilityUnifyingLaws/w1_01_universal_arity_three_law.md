# The Universal Ternary-Synthesis Law: Reframing the $2 \to 3$ Decidability Wall Across Mathematics

**Status:** Self-contained research monograph with complete proofs and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Builds strictly beyond [ConcurrenceDegreeMasterTheorem](../ConcurrenceDegreeMasterTheorem/README.md), [RealisabilityRecognitionDichotomy](../RealisabilityRecognitionDichotomy/README.md), [BlueprintRelationLengthAndTheManinHierarchy](../BlueprintRelationLengthAndTheManinHierarchy/README.md), [LengthThreeClosingRelationLaw](../LengthThreeClosingRelationLaw/README.md), and [RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md).

---

## Executive Summary

Across the decidability programme, an apparently unrelated collection of algebraic, geometric, and combinatorial decision problems exhibits a sharp phase transition between parameter $2$ and parameter $3$:

| Domain | Decidable Side ($\le 2$) | Undecidable / $\mathrm{HT}(R)$-Complete Side ($\ge 3$) |
| :--- | :--- | :--- |
| Projective incidence configurations | Point-degree $\Delta \le 2$ ($\mathsf{AC}^0$/$\mathsf{P}$) | $\Delta = 3$ ($\equiv_m \mathrm{HT}(K)$) |
| $\mathbb{F}_1$-blueprints / semirings | Relation length $\le 2$ (decidable / $\mathsf{NP}$) | Relation length $3$ ($\Sigma^0_1$-complete for $\mathbb{Z}$, $\mathbb{B}[\mathbb{Z}]$) |
| Partial matrix completion ($d=2$) | Inner dimension $k = 1$ ($\mathsf{P}$/fields, $\mathsf{NP}$/$\mathbb{Z}$) | $k \ge 3$ ($\equiv_m \mathrm{HT}(R)$, all rings; $k=2$ open) |
| Modular-cut flat constructions | $\le 2$ generators (free extension, $\mathsf{P}$) | $3$ generators ($\equiv_m \mathrm{HT}(K)$) |
| **NEW:** Partial 3-tensor completion ($d=3$) | Inner dimension $k = 1$ ($\mathsf{NP}$-complete/$\mathbb{Z}$) | **$k \ge 2$** ($\equiv_m \mathrm{HT}(R)$, **all** rings $R$) |
| **NEW:** Planar webs & Hall ternary rings | $2$-webs, additive $3$-webs / $3$-nets ($\mathsf{P}$) | **$4$-nets** & **Hall ternary rings** ($\equiv_m \mathrm{HT}(R)$) |
| **NEW:** Pure Lie-bracket completion | Abelian Lie algebras ($\mathsf{P}$) | **$\mathfrak{aff}_1(R), \mathfrak{h}_3(R)$** (all $R$), **$\mathfrak{sl}_2(R)$** ($2$ non-zero-divisor) |

We show that these are not coincidences, nor merely parallel empirical thresholds: they are literal specializations of **one algebraic/relational mechanism** governed by a single minimal ternary relation.

1. **The Single-Ternary-Gate Ring Synthesis Lemma (Lemma 1.1, UNCONDITIONAL).** Over **every** commutative ring $R$ with $1 \neq 0$ (arbitrary characteristic, including $\mathrm{char}(R)=2$, and arbitrary zero divisors), the single ternary relation
   $$S_R(a, b, c) \;\Longleftrightarrow\; a b + 1 = c$$
   together with the constant $1$ primitive-positively (pp-)defines the entire ring $(R; +, \cdot, 0, 1)$ via a fixed, ring-independent conjunction. By contrast, the superficially similar ternary relation $T_R(a, b, c) \iff ab + c = 0$ is length-$2$ (binomial) and stays decidable over $\mathbb{Z}$.
2. **The Binary Conservation & Selective-Collapse Law (Theorem A, UNCONDITIONAL).** Below the ternary-synthesis threshold—whenever constraints have atomic arity $\le 2$, relation length $\le 2$, point-degree $\le 2$, rank-$1$ factorization, or *selective* ternary addition ($x \oplus y \in \{x, y\}$)—solvability collapses to 1-dimensional path/cycle holonomy, Presburger arithmetic, free projective extensions, or binary order branching.
3. **The Universal Ternary-Synthesis Master Law (Theorem B, UNCONDITIONAL).** Any computable realisability problem (hypergraph, partial algebra, incidence structure, or PROP diagram) that uniformly implements an effective $S_R$-synthesis (frame pinning + wire transport + the single gate $S_R$) is $\mathrm{HT}(R)$-hard uniformly across all commutative rings $R$ (and $\mathrm{HT}(R)$-complete when algebraically presented). We derive the $2 \to 3$ walls for blueprints, rank-$3$ partial matrix completion, point-degree-$3$ projective incidences, and $3$-generator modular cuts as direct specializations.
4. **Three Brand-New Concrete Theorems in New Domains (Theorems C, D, E, all UNCONDITIONAL):**
   - **Theorem C (Partial 3-Tensor Completion Wall at $k=1 \to k=2$):** Over **every** commutative ring $R$ with $1 \neq 0$ (no connectedness, domain, or characteristic hypothesis), CP-rank-$2$ partial 3-tensor completion is $\mathrm{HT}(R)$-complete (with specified entries in $\{0, \pm 1\}$), whereas CP-rank-$1$ completion is $\mathsf{NP}$-complete over $\mathbb{Z}$ (with entries in $\{1, 2\}$) and reduces to multiplicative-binomial equations over fields. This explains *why* the matrix-completion wall drops from $k=3$ to $k=2$ when passing from $2$-tensors to $3$-tensors: the third tensor mode supplies the affine read-out slot of $S_R$.
   - **Theorem D (Planar Webs & Partial Hall Ternary Rings):** Faithful additive $3$-webs (partial Latin squares in $(R, +)$) are decidable in $\mathsf{P}$ over $\mathbb{Z}$ and every infinite computable field $K$, and $3$-nets in $\mathbb{P}^2(K)$ are decidable; in sharp contrast, partial shifted-product magmas ($a \star b = ab + 1$), partial Hall ternary rings ($T(a,b,c) = ab + c$), and partial $4$-nets in $\mathbb{P}^2(K)$ (with variable points of degree $\le 3$) are $\mathrm{HT}(R)$-complete (resp. $\mathrm{HT}(K)$-complete).
   - **Theorem E (Pure Lie-Bracket Completion Wall):** Pure Lie-bracket equations $[U_i, V_j] = W_k$ (with **no** addition symbol in the language) are trivial ($\mathsf{P}$) over abelian Lie algebras, but become $\mathrm{HT}(R)$-complete over the $2$-dimensional affine Lie algebra $\mathfrak{aff}_1(R)$ and the $3$-dimensional Heisenberg algebra $\mathfrak{h}_3(R)$ for **every** commutative ring $R$ with $1 \neq 0$, and over $\mathfrak{sl}_2(R)$ whenever $2$ is a non-zero-divisor in $R$.

---

## 1. The Algebraic Core: Single-Ternary-Gate Ring Synthesis

A central puzzle of the $2 \to 3$ wall is why *some* ternary relations on a ring $R$—such as $x + y = z$ (Presburger arithmetic), $x \cdot y = z$ (Skolem arithmetic), or $ab + c = 0$ (signed multiplicative monoid)—remain decidable over $\mathbb{Z}$, whereas the full ring $(R; +, \cdot, 0, 1)$ is undecidable. The answer is that a single ternary relation ignites $\mathrm{HT}(R)$ **if and only if** it is a non-selective, cancellative **trinomial coupling** of addition and multiplication. The following lemma isolates the exact minimal generator and eliminates all domain and characteristic restrictions.

### Lemma 1.1 (Single-Ternary-Gate Ring Synthesis — UNCONDITIONAL)

Let $R$ be **any** commutative ring with $1 \neq 0$ (not necessarily an integral domain, of arbitrary characteristic, including $\mathrm{char}(R) = 2$ and rings with zero divisors or nontrivial idempotents). Define the single ternary relation $S_R \subseteq R^3$ by
$$S_R(a, b, c) \;\Longleftrightarrow\; a b + 1 = c.$$
Then the positive-existential (primitive positive, pp-) fragment of the relational structure $(R; S_R, 1)$ defines multiplication $M_R(x, y, z) \iff xy = z$, addition $A_R(x, y, z) \iff x + y = z$, and the constant $0$ by **fixed, ring-independent** pp-formulas:

1. **Successor:** $c = a + 1 \iff S_R(a, 1, c)$.
2. **Multiplication:**
   $$M_R(x, y, z) \;\Longleftrightarrow\; \exists w \in R \; \big( S_R(x, y, w) \;\land\; S_R(z, 1, w) \big).$$
3. **Addition:** $A_R(x, y, z) \iff \Phi_{\mathrm{add}}(x, y, z)$, where $\Phi_{\mathrm{add}}(x, y, z)$ is the pp-formula expressing the simultaneous conjunction of the two identities
   $$(zx + 1)(zy + 1) = z^2(xy + 1) + 1$$
   and
   $$\big((z+1)(x+1) + 1\big)\big((z+1)y + 1\big) = (z+1)^2\big((x+1)y + 1\big) + 1.$$
   Explicitly, using only $S_R$, $1$, and the macro $M_R$ above:
   $$\begin{aligned}
   \Phi_{\mathrm{add}}(x, y, z) \;\equiv\; \exists\, &u_1, u_2, u_3, u_4, u_5, x', z', v_1, v_2, v_3, v_4, v_5 \in R: \\
   &S_R(z, x, u_1) \land S_R(z, y, u_2) \land M_R(u_1, u_2, u_5) \land S_R(x, y, u_3) \land M_R(z, z, u_4) \land S_R(u_4, u_3, u_5) \\
   &\land S_R(x, 1, x') \land S_R(z, 1, z') \\
   &\land S_R(z', x', v_1) \land S_R(z', y, v_2) \land M_R(v_1, v_2, v_5) \land S_R(x', y, v_3) \land M_R(z', z', v_4) \land S_R(v_4, v_3, v_5).
   \end{aligned}$$
4. **Zero:** $w = 0 \iff \Phi_{\mathrm{add}}(w, w, w)$.

**Proof.**
1. Immediate from $a \cdot 1 + 1 = c$.
2. For any $x, y, z \in R$, there exists $w \in R$ with $xy + 1 = w$ and $z \cdot 1 + 1 = w$ if and only if $xy + 1 = z + 1$, which holds if and only if $xy = z$ by additive cancellation in $(R, +)$.
3. Let $x, y, z \in R$ and set $d := x + y - z$.
   - The first six conjuncts hold for some $u_1, \dots, u_5 \in R$ if and only if
     $$(zx + 1)(zy + 1) = z^2(xy + 1) + 1.$$
     Expanding both sides in $R$ yields
     $$z^2 xy + z(x + y) + 1 = z^2 xy + z^2 + 1.$$
     Cancelling $z^2 xy + 1$ in $(R, +)$ gives $z(x + y) = z^2$, i.e., $z \cdot d = 0$.
   - With $x' = x + 1$ and $z' = z + 1$, note that $x' + y - z' = (x + 1) + y - (z + 1) = d$. By the identical expansion, the remaining conjuncts hold for some $v_1, \dots, v_5 \in R$ if and only if $z' \cdot d = 0$, i.e., $(z + 1) \cdot d = 0$.
   - If both hold, then
     $$d = 1 \cdot d = (z + 1)d - z d = 0 - 0 = 0,$$
     so $x + y = z$. Conversely, if $x + y = z$, then $d = 0$, so both identities hold and the existential witnesses $u_1 = zx+1, \dots, v_5 = (z+1)^2((x+1)y+1)+1$ exist in $R$.
4. In any ring $R$, $w + w = w \iff w = 0$. $\square$

### Corollary 1.2 (Uniform $\mathrm{HT}(R)$-Completeness of $S_R$-Systems — UNCONDITIONAL)

For every commutative ring $R$ with $1 \neq 0$, the positive-existential theory $\mathrm{Th}_{\exists}^+(R; S_R, 1)$ is computably many-one equivalent to Hilbert's Tenth Problem $\mathrm{HT}(R)$ (in the language $\{+, \cdot, 0, 1\}$, or with any fixed set of constants $C \subseteq R$ added to both sides), via a **single, ring-independent polynomial-time reduction**.

**Proof.** Every finite system of polynomial equations over $\mathbb{Z}$ (or $\mathbb{Z}[C]$) compiles in linear time (via Tseitin / straight-line gate decomposition) into a conjunction of atoms $x + y = z$, $xy = z$, $x = 1$, $x = 0$, and $x = c$ ($c \in C$). Substituting Lemma 1.1's fixed pp-formulas for each gate yields an equivalent conjunction of $S_R$-atoms and $x = 1$ (and $x = c$). Conversely, every $S_R(a, b, c)$ is the polynomial equation $ab + 1 - c = 0$. $\square$

**Remark 1.3 (The Sharp Contrast: $ab + c = 0$ vs. $ab + 1 = c$).**
Compare $S_R(a, b, c) \iff ab + 1 = c$ with the closely related ternary relation $T_R(a, b, c) \iff ab + c = 0$. Over $R = \mathbb{Z}$, $\mathrm{Th}_{\exists}^+(\mathbb{Z}; T_{\mathbb{Z}}, 1)$ is **decidable** (in $\mathsf{NP}$): every atom $ab + c = 0$ is a **length-$2$ (binomial)** equation $ab = -c$ in the signed multiplicative monoid $(\mathbb{Z}, \cdot, -1, 1)$, whose positive-existential theory is $\mathsf{NP}$-complete (cf. [BlueprintRelationLengthAndTheManinHierarchy](../BlueprintRelationLengthAndTheManinHierarchy/README.md)). Thus, moving from length $2$ ($ab = -c$) to length $3$ ($ab + 1 = c$) jumps directly from $\mathsf{NP}$ to $\Sigma^0_1$-completeness over $\mathbb{Z}$ and to $\mathrm{HT}(R)$-completeness over **every** commutative ring $R$.

---

## 2. Theorem A: The Binary Conservation & Selective-Collapse Law

Why do constraints below the ternary-synthesis threshold remain decidable across so many different mathematical categories? Because they live in a **1-dimensional monoidal / path-composition / free-extension world** where no nonlinear trivalent coupling can form.

### Theorem A (Binary Conservation & Selective-Collapse Law — UNCONDITIONAL)

Each of the following four sub-threshold regimes reduces effectively to a decidable combinatorial, linear-algebraic, or Presburger problem:

1. **(Monoidal / Length-$\le 2$ Conservation).** Let $B = (A, \mathcal{R})$ be a finitely generated sign-blueprint (a finitely generated commutative pointed monoid $A$ with optional $\varepsilon \in A$, $\varepsilon^2 = 1$, and additive relations of length $\le 2$). Then every finite system of equations over $B$ reduces in $\mathsf{NP}$ to a finite disjunction of binomial equations $a \prod x_i^{\alpha_i} = b \prod y_j^{\beta_j}$ over $A$, which is decidable by semilinearity / Presburger arithmetic (and in $\mathsf{NP}$ for $A = (\mathbb{Z}, \cdot)$ or free finitely generated abelian monoids/groups).
2. **(Bipartite Holonomy Conservation — Rank-1 Matrix Completion).** Let $M \in (R \cup \{*\})^{I \times J}$ be a partial matrix over an integral domain $R$. Then $M$ admits a rank-$1$ factorization $M_{ij} = u_i v_j$ ($u_i, v_j \in R$) if and only if:
   - the zero entries admit a vertex-cover partition $I_0 \sqcup J_0$ disjoint from all nonzero entries, and
   - on each connected component $C$ of the nonzero-entry bipartite graph $G_M^*$, the **cycle holonomy** condition holds: for every fundamental cycle $(i_1, j_1, i_2, j_2, \dots, i_m, j_m, i_1)$ in $C$,
     $$\prod_{t=1}^m M_{i_t, j_t} = \prod_{t=1}^m M_{i_{t+1}, j_t} \qquad (i_{m+1} := i_1),$$
     together with integrality of the spanning-tree ratios (automatic over fields; a bipartite difference-constraint system $v_p(u_i) + v_p(v_j) = v_p(M_{ij})$ over $\mathbb{Z}$).
   Consequently, rank-$1$ partial matrix completion is in $\mathsf{P}$ over every computable field $K$ and in $\mathsf{NP}$ over $\mathbb{Z}$.
3. **(Degree-$\le 2$ Incidence Conservation — Free-Extension Collapse).** Let $\mathcal{C} = (P, L, I)$ be a finite incidence structure with maximum point-degree $\Delta(P) \le 2$ (or dually, maximum line-size $\lambda(L) \le 2$). Over every infinite field $K$, $\mathcal{C}$ is faithfully realisable in $\mathbb{P}^d(K)$ ($d \ge 2$) if and only if $\mathcal{C}$ is a partial linear space (no two distinct points lie on two distinct common lines). Decidability is in $\mathsf{AC}^0$ / $\mathsf{P}$, independent of $K$.
4. **(Selective Ternary Collapse).** Let $(S, \oplus, \odot)$ be a **selective semiring**, i.e., $x \oplus y \in \{x, y\}$ for all $x, y \in S$ (equivalently, $\oplus = \max$ for a total order $\le$ compatible with $\odot$). Then every ternary additive atom $x \oplus y = z$ is equivalent to the binary disjunction
   $$(z = x \;\land\; y \le x) \;\lor\; (z = y \;\land\; x \le y).$$
   Hence every finite polynomial system over $(S, \oplus, \odot)$ reduces in $\mathsf{NP}$ (by nondeterministically selecting the winning term of each $\oplus$) to a finite system of binary monoidal equations and order inequalities in $(S, \odot, \le)$. In particular, whenever $\mathrm{Th}_{\exists}^+(S; \odot, \le)$ is in $\mathsf{NP}$ (e.g., the tropical semirings $\mathbb{T}_{\mathbb{Z}}, \mathbb{T}_{\mathbb{Q}}, \mathbb{T}_{\mathbb{R}}$, and subdirect products of such with prime-certificate constants such as $\mathrm{Id}(\mathbb{Z}) = (\mathbb{N}, \gcd, \cdot)$), $\mathrm{Th}_{\exists}^+(S; \oplus, \odot)$ lies in $\mathsf{NP}$.

**Proof.**
- (1) is established in [BlueprintRelationLengthAndTheManinHierarchy](../BlueprintRelationLengthAndTheManinHierarchy/README.md) (Result 1): confluent cancellation of length-$2$ pairs $\{a, \varepsilon a\}$ yields unique normal forms, reducing any equation to an $\mathsf{NP}$-disjunction of binomial equations over $A$.
- (2) On a connected component $C$ of $G_M^*$, pick a root $i_0 \in I \cap C$ and a spanning tree $T$ of $C$. Any choice of $u_{i_0} \in \mathrm{Frac}(R)^\times$ uniquely propagates along $T$ to all $u_i, v_j$ in $C$ via $u_i v_j = M_{ij}$. A non-tree edge $(i, j) \in C \setminus T$ closes a unique fundamental cycle in $T \cup \{(i, j)\}$, and the propagated values satisfy $u_i v_j = M_{ij}$ if and only if the alternating product around that cycle equals $1$. Over a field $K$, setting $u_{i_0} = 1$ always gives a $K$-solution, so checking the fundamental cycles and zero-block consistency takes polynomial time. Over $\mathbb{Z}$, guessing the zero-support sets $(I_0, J_0)$, factoring the specified nonzero entries via $\mathsf{NP}$ certificates, checking signs over $\mathbb{F}_2$, and solving $v_p(u_i) + v_p(v_j) = v_p(M_{ij})$ over $\mathbb{N}$ for each prime $p$ lies in $\mathsf{NP}$ (in fact, for each prime $p$, choosing $v_p(u_{i_0})$ as a single integer parameter fixes all other $v_p(u_i), v_p(v_j)$ linearly, so non-negativity is simply a lower/upper bound on $v_p(u_{i_0})$!).
- (3) Since $K$ is infinite, place all lines $\ell \in L$ in general position in $\mathbb{P}^2(K) \subseteq \mathbb{P}^d(K)$ (no three concurrent). Every point of degree $2$ is placed at the unique intersection of its two incident lines; every point of degree $\le 1$ is placed at a generic point on its unique line (or in the plane). The partial-linear-space condition ensures all points are distinct.
- (4) By selectivity, $x_1 \oplus \dots \oplus x_m = z$ holds if and only if there exists $t \in \{1, \dots, m\}$ with $z = x_t$ and $x_s \le x_t$ for all $s$. Guessing $t$ for each $\oplus$-sum of a straight-line decomposition eliminates $\oplus$ completely in nondeterministic polynomial time, leaving a pure conjunction of $\odot$-equations and $\le$-inequalities. $\square$

---

## 3. Theorem B: The Universal Ternary-Synthesis Master Law

We now formulate the unifying upper-threshold law in categorical/relational terms and show how four previously separate $2 \to 3$ walls are literal specializations of it.

### Definition 3.1 (Effective $S$-Synthesis System)

Let $\mathcal{F}$ be a computable class of finite combinatorial, geometric, or algebraic instances (e.g., hypergraphs, incidence structures, partial matrices/tensors, partial algebras, or PROP wiring diagrams), and for each commutative ring $R$ in a class $\mathcal{R}$ (with $1 \neq 0$) let $\mathrm{Real}_{\mathcal{F}}(R) \subseteq \mathcal{F}$ denote the set of instances realisable over $R$.

We say $\mathcal{F}$ admits an **Effective $S$-Synthesis over $\mathcal{R}$** if there exists a single computable (polynomial-time) compiler $\Sigma \mapsto \mathcal{I}_\Sigma \in \mathcal{F}$, taking as input any finite conjunction $\Sigma$ of atoms $S(x_i, x_j, x_k)$ and $x_i = 1$ in variables $x_1, \dots, x_n$, such that for **every** $R \in \mathcal{R}$:
$$\mathcal{I}_\Sigma \in \mathrm{Real}_{\mathcal{F}}(R) \;\Longleftrightarrow\; \Sigma \text{ is satisfiable in } (R; S_R, 1).$$

Structurally, an Effective $S$-Synthesis is constructed from four bounded-arity (arity $\le 3$) PROP/hypergraph primitives:
- **(TS1) Frame Pinning:** A finite sub-instance whose $R$-realisations fix a canonical coordinate frame up to an automorphism group $\mathrm{Aut}_0(R)$ acting trivially on the scalar read-out.
- **(TS2) Wire Transport / Copy:** A bounded-arity gadget transporting a scalar value $x \in R$ across distinct variable slots without unbounded degree blowup.
- **(TS3) Single Ternary Gate $S_R$:** A finite arity-$3$ gadget whose $R$-realisations on three designated wire slots $(x, y, z)$ cut out $S_R(x, y, z) \iff xy + 1 = z$ (and a unit pin $x = 1$).
- **(TS4) Fiber-Product Amalgamation:** Disjoint gadgets sharing designated wire slots amalgamate inside $\mathcal{F}$ with realisation locus equal to the fiber product.

### Theorem B (Universal Ternary-Synthesis Master Law — UNCONDITIONAL)

Let $\mathcal{F}$ admit an Effective $S$-Synthesis over a class $\mathcal{R}$ of commutative rings with $1 \neq 0$. Then:

1. **(Uniform Ring-Independent Hardness).** For every $R \in \mathcal{R}$, $\mathrm{HT}(R) \le_m \mathrm{Real}_{\mathcal{F}}(R)$ via a **single** polynomial-time reduction independent of $R$.
2. **(Exact Completeness).** If, for each $R \in \mathcal{R}$, membership $\mathcal{I} \in \mathrm{Real}_{\mathcal{F}}(R)$ is uniformly definable by a computable family of finite polynomial systems over $R$, then $\mathrm{Real}_{\mathcal{F}}(R) \equiv_m \mathrm{HT}(R)$ for every $R \in \mathcal{R}$.
3. **(Universal Spectrum Transfer).** Whenever $\mathcal{R}$ contains $\mathbb{Z}$, $\mathbb{F}_q(t)$, or all algebraic fields $K \subseteq \overline{\mathbb{Q}}$:
   - $\mathrm{Real}_{\mathcal{F}}(\mathbb{Z})$ is **$\Sigma^0_1$-complete** (unconditionally, by DPRM).
   - $\mathrm{Real}_{\mathcal{F}}(\mathbb{F}_q(t))$ is **undecidable** (unconditionally, by Pheidas–Videla).
   - $\mathrm{Real}_{\mathcal{F}}(\mathbb{Q}) \equiv_m \mathrm{HT}(\mathbb{Q})$ (unconditionally; undecidable conditional on $\mathrm{HT}(\mathbb{Q})$).
   - Across computable algebraic fields $K$, $\mathrm{Real}_{\mathcal{F}}(K)$ realises every Turing degree achieved by $\mathrm{HT}(K)$.

**Proof.** Compose the ring-independent polynomial-time reduction $\mathrm{HT}(R) \le_m \mathrm{Th}_{\exists}^+(R; S_R, 1)$ of Corollary 1.2 with the Effective $S$-Synthesis compiler $\Sigma \mapsto \mathcal{I}_\Sigma$. Part (2) follows immediately from the reverse reduction into $\mathrm{HT}(R)$, and Part (3) transfers standard undecidability and Turing-degree theorems for $\mathrm{HT}(R)$. $\square$

### Corollary 3.2 (Unification of Four Existing $2 \to 3$ Walls)

Each of the following previously separate $2 \to 3$ thresholds is a literal specialization of Theorem B:

1. **Length-$3$ Blueprints / Semirings** ([BlueprintRelationLengthAndTheManinHierarchy](../BlueprintRelationLengthAndTheManinHierarchy/README.md)): The single equation $xy + 1 = z$ is literally a length-$3$ blueprint relation; over any commutative ring $R$ (viewed as a blueprint), $\mathcal{I}_\Sigma = \Sigma$ gives an immediate $1$-atom $S_R$-synthesis.
2. **Rank-$3$ Partial Matrix Completion** ([RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md)): Using the $3 \times 3$ identity frame $I_3$ and coordinate-linking vectors, the single inner-dimension-$3$ matrix entry
   $$(1, x, 1) \cdot (-z, y, 1) = xy + 1 - z = 0 \;\Longleftrightarrow\; S_R(x, y, z)$$
   directly realises $S_R$ over every commutative ring $R$, yielding $\mathrm{Comp}_2(3; R) \equiv_m \mathrm{HT}(R)$.
3. **Point-Degree-$3$ Projective Incidence Realisability** ([ConcurrenceDegreeMasterTheorem](../ConcurrenceDegreeMasterTheorem/README.md), [RealisabilityRecognitionDichotomy](../RealisabilityRecognitionDichotomy/README.md)): Over any infinite field $K$, fixing a $4$-point projective frame in $\mathbb{P}^2(K)$ kills $\mathrm{PGL}_3(K)$, and von Staudt's $\Delta = 3$ concurrence gadgets implement $S_K$ on a base line $\mathbb{A}^1(K)$, giving $\mathrm{Real}_{\Delta \le 3}(K) \equiv_m \mathrm{HT}(K)$.
4. **$3$-Generator Modular-Cut Constructions** ([LengthThreeClosingRelationLaw](../LengthThreeClosingRelationLaw/README.md)): While $\le 2$ generators yield free vector-bundle extensions (Theorem A), $3$ generators impose the first non-distributive closing condition in the modular lattice $M_3$, implementing von Staudt's $S_K$-gate.

---

## 4. Brand-New Theorem C: The Partial 3-Tensor Completion Wall ($k = 1 \to k = 2$)

For partial **matrices** ($2$-tensors), the inner-dimension wall sits at $k = 1$ (decidable) versus $k \ge 3$ ($\mathrm{HT}(R)$-complete), with $k = 2$ famously open ([RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md)). We now prove that for partial **$3$-tensors**, the wall **drops sharply from $k = 3$ to $k = 2$** over **every** commutative ring $R$ with $1 \neq 0$—and simultaneously uncover a subtle arithmetic phenomenon at $k = 1$ over fields.

### Definition 4.1 (Partial CP-Rank-$k$ 3-Tensor Completion)

For a commutative ring $R$ and integer $k \ge 1$, the problem $\mathrm{Comp}_3(k; R)$ takes as input a finite partial $3$-tensor $M \in (R \cup \{*\})^{I \times J \times K}$ (with specified entries in $\mathbb{Z} \cdot 1_R$, or in a fixed constant set) and asks whether there exist $A \in R^{I \times k}$, $B \in R^{J \times k}$, $C \in R^{K \times k}$ such that
$$\langle A_i, B_j, C_k \rangle := \sum_{r=1}^k A_{i,r} B_{j,r} C_{k,r} = M_{ijk}$$
for every specified triple $(i, j, k)$.

### Theorem C (Partial 3-Tensor Completion Dichotomy — UNCONDITIONAL)

1. **($k = 1$ over $\mathbb{Z}$: $\mathsf{NP}$-Complete).** $\mathrm{Comp}_3(1; \mathbb{Z})$ is **decidable and $\mathsf{NP}$-complete**, with $\mathsf{NP}$-hardness already holding when all specified entries lie in $\{1, 2\}$.
2. **($k = 1$ over fields: Binomial Collapse, Non-Unimodular).** Over any field $K$, $\mathrm{Comp}_3(1; K)$ reduces in $\mathsf{NP}$ to multiplicative-binomial equations in $(K^\times, \cdot)$ (hence is decidable over $\mathbb{Q}, \mathbb{R}, \mathbb{C}, \mathbb{F}_q$, and all number fields). Unlike rank-$1$ matrix completion (which is in $\mathsf{P}$ over every field by total unimodularity), $\mathrm{Comp}_3(1; K)$ can force non-trivial power equations such as $x^2 = c$.
3. **($k \ge 2$ over ALL Commutative Rings: $\mathrm{HT}(R)$-Complete).** For **every** commutative ring $R$ with $1 \neq 0$ (no connectedness, domain, or characteristic hypothesis) and **every** $k \ge 2$,
   $$\mathrm{Comp}_3(k; R) \equiv_m \mathrm{HT}(R)$$
   via a single ring-independent polynomial-time reduction using only specified entries in $\{0, \pm 1\}$. In particular, $\mathrm{Comp}_3(2; \mathbb{Z})$ is **$\Sigma^0_1$-complete**, $\mathrm{Comp}_3(2; \mathbb{F}_q(t))$ is **undecidable**, and $\mathrm{Comp}_3(2; K)$ realises every Turing degree across algebraic fields $K$.

### Proof of Theorem C

**Part (1): $\mathrm{Comp}_3(1; \mathbb{Z})$ is $\mathsf{NP}$-complete.**
- *Membership in $\mathsf{NP}$:* Given a partial $3$-tensor $M$ over $\mathbb{Z}$, nondeterministically guess the zero-support subsets $I_0 \subseteq I, J_0 \subseteq J, K_0 \subseteq K$ and verify that every specified $M_{ijk} = 0$ hits $I_0 \cup J_0 \cup K_0$ while no specified $M_{ijk} \neq 0$ does. For the nonzero entries, nondeterministically provide prime factorizations $M_{ijk} = \pm \prod_{p \in \mathcal{P}} p^{e_{ijk, p}}$ (verified in polynomial time). Signs form a linear system over $\mathbb{F}_2$ (solvable in $\mathsf{P}$). For each prime $p \in \mathcal{P}$, the $p$-adic valuations satisfy the linear system $x_{i,p} + y_{j,p} + z_{k,p} = e_{ijk,p}$ over $\mathbb{N}$, which is in $\mathsf{NP}$ by bounded-bit-size integer linear programming (Papadimitriou 1981). Since $|\mathcal{P}| \le \sum \log_2 |M_{ijk}|$, the entire witness has polynomial bit-length.
- *$\mathsf{NP}$-hardness (entries in $\{1, 2\}$):* We reduce from Positive $1$-in-$3$-SAT (Garey–Johnson). Fix three base indices $0_I \in I, 0_J \in J, 0_K \in K$ with $M_{0_I, 0_J, 0_K} = 1$, forcing $v_2(a_{0_I}) = v_2(b_{0_J}) = v_2(c_{0_K}) = 0$. For each Boolean variable $v$, introduce three copies $v_I \in I, v_J \in J, v_K \in K$ and two helpers $p_J \in J, r_K \in K$, and impose:
  - $M_{v_I, p_J, 0_K} = 2 \implies v_2(a_{v_I}) + v_2(b_{p_J}) = 1$,
  - $M_{0_I, p_J, v_K} = 2 \implies v_2(b_{p_J}) + v_2(c_{v_K}) = 1$,
  - $M_{v_I, 0_J, r_K} = 2 \implies v_2(a_{v_I}) + v_2(c_{r_K}) = 1$,
  - $M_{0_I, v_J, r_K} = 2 \implies v_2(b_{v_J}) + v_2(c_{r_K}) = 1$.
  Since all $2$-adic valuations lie in $\mathbb{N}$, these four equations force $v_2(a_{v_I}) = v_2(b_{v_J}) = v_2(c_{v_K}) \in \{0, 1\}$. For each Positive $1$-in-$3$-SAT clause $(u, v, w)$, add the single entry $M_{u_I, v_J, w_K} = 2$, which forces $v_2(a_{u_I}) + v_2(b_{v_J}) + v_2(c_{w_K}) = 1$. Setting all odd prime valuations and signs to $0$ (resp. $+1$) shows that the partial $3$-tensor has a rank-$1$ integer completion if and only if the Positive $1$-in-$3$-SAT instance is satisfiable.

**Part (2): Non-unimodularity over fields at $k = 1$.**
The reduction to multiplicative-binomial equations in $(K^\times, \cdot)$ follows by guessing the zero-support $(I_0, J_0, K_0)$. To see that quadratic equations arise even at $k = 1$, take $I = J = K = \{1, 2\}$ with specified entries
$$a_1 b_1 c_1 = c, \qquad a_1 b_2 c_2 = 1, \qquad a_2 b_1 c_2 = 1, \qquad a_2 b_2 c_1 = 1$$
for $c \in K^\times$. Dividing the first by the fourth gives $(a_1 a_2^{-1})(b_1 b_2^{-1}) = c$, while dividing the second by the third gives $(a_1 a_2^{-1})(b_1 b_2^{-1})^{-1} = 1$, forcing $(a_1 a_2^{-1})^2 = c$.

**Part (3): $\mathrm{Comp}_3(k; R) \equiv_m \mathrm{HT}(R)$ for all $k \ge 2$ and all commutative rings $R$ with $1 \neq 0$.**
For $k \ge 3$, a partial matrix $M \in (R \cup \{*\})^{I \times J}$ is embedded as a single $K$-slice $M_{ij1} = M_{ij}$: any rank-$k$ $3$-tensor completion $(A, B, C)$ yields a rank-$k$ matrix completion $(\widetilde{A}, B)$ via $\widetilde{A}_{ir} := A_{ir} C_{1r}$, and conversely setting $C_{1r} = 1$ lifts any rank-$k$ matrix completion. Thus $\mathrm{Comp}_2(k; R) \le_m \mathrm{Comp}_3(k; R)$, which is $\mathrm{HT}(R)$-complete by Corollary 3.2(2).

It remains to prove the sharp case **$k = 2$** via an Effective $S$-Synthesis (Theorem B):

*Step 1: Frame Pinning (Universal Idempotent-Swap Rigidity).*
Introduce frame indices $E_1, E_2 \in I$, $F_1, F_2 \in J$, $G_1, G_2 \in K$ with the eight entries of the $2 \times 2 \times 2$ identity tensor:
$$\langle E_p, F_q, G_r \rangle = \delta_{p,q,r} \qquad (p, q, r \in \{1, 2\}).$$
Write the $2 \times 2$ matrices $E = (E_{p,s})$, $F = (F_{q,s})$, and diagonal matrices $D_r = \mathrm{diag}(G_{r,1}, G_{r,2})$ for $r = 1, 2$. The two $K$-slices read
$$E D_1 F^T = \begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}, \qquad E D_2 F^T = \begin{pmatrix} 0 & 0 \\ 0 & 1 \end{pmatrix}.$$
Adding the two slices gives $E (D_1 + D_2) F^T = I_2$, so $E, F, D_1 + D_2 \in \mathrm{GL}_2(R)$ and $F^T = (D_1 + D_2)^{-1} E^{-1}$. Substituting into the first slice yields
$$E P E^{-1} = \begin{pmatrix} 1 & 0 \\ 0 & 0 \end{pmatrix}, \qquad \text{where } P := D_1 (D_1 + D_2)^{-1} = \mathrm{diag}(\alpha, \beta).$$
Since $P$ is conjugate to $\mathrm{diag}(1, 0)$ over $R$, we have $P^2 = P$, $\mathrm{tr}(P) = 1$, and $\det(P) = 0$. Therefore $\alpha^2 = \alpha$, $\beta = 1 - \alpha$, and $\alpha(1 - \alpha) = 0$.

Define the $\alpha$-twisted swap matrix
$$T_\alpha := \begin{pmatrix} \alpha & 1 - \alpha \\ 1 - \alpha & \alpha \end{pmatrix} \in \mathrm{GL}_2(R).$$
Because $\alpha^2 = \alpha$, $(1-\alpha)^2 = 1-\alpha$, and $\alpha(1-\alpha) = 0$, direct calculation verifies:
1. $T_\alpha^2 = I_2$.
2. Replacing every vector $X \in R^2$ across all three modes by $X' := X T_\alpha$ **preserves the trilinear pairing identically**:
   $$\begin{aligned}
   \langle A T_\alpha, B T_\alpha, C T_\alpha \rangle
   &= (\alpha a_1 + (1-\alpha) a_2)(\alpha b_1 + (1-\alpha) b_2)(\alpha c_1 + (1-\alpha) c_2) \\
   &\quad + ((1-\alpha) a_1 + \alpha a_2)((1-\alpha) b_1 + \alpha b_2)((1-\alpha) c_1 + \alpha c_2) \\
   &= \big(\alpha a_1 b_1 c_1 + (1-\alpha) a_2 b_2 c_2\big) + \big((1-\alpha) a_1 b_1 c_1 + \alpha a_2 b_2 c_2\big) = a_1 b_1 c_1 + a_2 b_2 c_2.
   \end{aligned}$$
3. $T_\alpha P T_\alpha = \mathrm{diag}(1, 0)$, and $D'_r := T_\alpha D_r T_\alpha = \mathrm{diag}(G'_{r,1}, G'_{r,2})$.

Thus, after applying the global symmetry $T_\alpha$, we have $E' \mathrm{diag}(1, 0) (E')^{-1} = \mathrm{diag}(1, 0)$, forcing $E' = \mathrm{diag}(e_1, e_2) \in \mathrm{GL}_2(R)$. Likewise $D'_1 (D'_1 + D'_2)^{-1} = \mathrm{diag}(1, 0)$ forces $D'_1 = \mathrm{diag}(g_1, 0)$ and $D'_2 = \mathrm{diag}(0, g_2)$ with $g_1, g_2 \in R^\times$, and $F'^T = (D'_1 + D'_2)^{-1} (E')^{-1}$ forces $F' = \mathrm{diag}(f_1, f_2)$ with $e_1 f_1 g_1 = e_2 f_2 g_2 = 1$. Finally, applying the diagonal rescaling symmetry $(A, B, C) \mapsto (A (E')^{-1}, B (F')^{-1}, C (G')^{-1})$ (which preserves $\langle \cdot, \cdot, \cdot \rangle$ since $e_r f_r g_r = 1$) pins the frame to the exact standard basis:
$$E_1 = F_1 = G_1 = (1, 0), \qquad E_2 = F_2 = G_2 = (0, 1).$$

*Step 2: Constant Vectors, Variable Encoding, and Wire Transport.*
Introduce two constant vectors $A_{\mathbf{1}} \in I$ and $B_{\mathbf{1}} \in J$ pinned to $(1, 1)$ by
$$\langle A_{\mathbf{1}}, F_1, G_1 \rangle = 1, \quad \langle A_{\mathbf{1}}, F_2, G_2 \rangle = 1, \qquad \langle E_1, B_{\mathbf{1}}, G_1 \rangle = 1, \quad \langle E_2, B_{\mathbf{1}}, G_2 \rangle = 1.$$
Represent each scalar variable $x \in R$ by an $I$-vector $A_x = (x, 1)$, pinned by $\langle A_x, F_2, G_2 \rangle = 1$. The constant $1$ is already carried by $A_{\mathbf{1}} = (1, 1)$.

To copy a scalar $x$ from $A_x = (x, 1)$ to a $K$-vector $C = (1, -x)$:
- Pin $C = (1, c_2)$ via $\langle E_1, F_1, C \rangle = 1$.
- Impose $\langle A_x, B_{\mathbf{1}}, C \rangle = 0$, which reads $x \cdot 1 \cdot 1 + 1 \cdot 1 \cdot c_2 = 0 \iff c_2 = -x$.

To copy a scalar $y$ from $A_y = (y, 1)$ to a $J$-vector $B = (y, 1)$:
- First copy $y$ to a helper $C_y = (1, -y)$ as above.
- Pin $B = (b_1, 1)$ via $\langle E_2, B, G_2 \rangle = 1$, and impose $\langle A_{\mathbf{1}}, B, C_y \rangle = 0$, which reads $1 \cdot b_1 \cdot 1 + 1 \cdot 1 \cdot (-y) = 0 \iff b_1 = y$.

*Step 3: The Single Ternary Gate $S_R(x, y, z) \iff xy + 1 = z$.*
Given $A_x = (x, 1)$, $A_y = (y, 1)$, and $A_z = (z, 1)$:
1. Copy $y$ to $B_y = (y, 1)$ and $z$ to $C_z = (1, -z)$ using Step 2.
2. Impose the **single** entry equation
   $$\langle A_x, B_y, C_z \rangle = -1.$$
   Expanding gives $x \cdot y \cdot 1 + 1 \cdot 1 \cdot (-z) = -1 \iff xy + 1 = z$.

Every specified entry lies in $\{0, \pm 1\}$. By Theorem B, $\mathrm{Comp}_3(2; R) \equiv_m \mathrm{HT}(R)$ for every commutative ring $R$ with $1 \neq 0$. $\square$

---

## 5. Brand-New Theorem D: Planar Webs & Partial Hall Ternary Rings

In projective geometry and loop theory, a $2$-web is a coordinate grid, a $3$-web (or $3$-net) corresponds to a quasigroup/Latin square, and a **Hall ternary ring** $(R, T)$ with $T(a, b, c) = ab + c$ coordinatises a projective plane. Theorem D pins down the exact decidability wall across webs, partial Latin squares, and partial ternary rings.

### Theorem D (The Planar Web & Partial Hall Ternary Ring Dichotomy — UNCONDITIONAL)

1. **(Additive $3$-Webs / Faithful Partial Latin Squares in $(R, +)$: $\mathsf{P}$).** Given a finite partial Latin square $L \subseteq I \times J \times K$, deciding whether there exist **injective** maps $x: I \to R$, $y: J \to R$, $z: K \to R$ satisfying $x_i + y_j = z_k$ for all $(i, j, k) \in L$ is decidable in **$\mathsf{P}$** for $R = \mathbb{Z}$ and for every infinite computable field $K$.
2. **(Purely Multiplicative $3$-Webs: Decidable / $\mathsf{NP}$).** Realisability of a partial multiplicative table $x_i y_j = z_k$ over $(\mathbb{Z}, \cdot)$ is decidable and in $\mathsf{NP}$ (and over any field $K$ with decidable multiplicative-binomial theory).
3. **(Partial Shifted-Product Magmas & Partial Hall Ternary Rings: $\mathrm{HT}(R)$-Complete).** For **every** commutative ring $R$ with $1 \neq 0$, realisability of a finite partial shifted-product magma $(V, \star, 1)$ into $(R, \star, 1)$ (where $a \star b := ab + 1$)—and hence realisability of a finite partial Hall ternary ring $(V, T, 1)$ into $(R, T, 1)$ (where $T(a, b, c) := ab + c$)—is **$\mathrm{HT}(R)$-complete**.
4. **(Partial $4$-Nets in $\mathbb{P}^2(K)$: $\mathrm{HT}(K)$-Complete vs. $3$-Nets: Decidable).**
   - A finite partial $3$-net (three pencils of lines through three non-collinear vertices $O_1, O_2, O_3 \in \mathbb{P}^2(K)$) is projectively equivalent to the additive $3$-web $x = a_i, y = b_j, x + y = c_k$ (or multiplicative $xy = c_k$), hence decidable in $\mathsf{P}$ over every infinite computable field $K$.
   - A finite partial $4$-net (four pencils of lines through four fixed vertices $O_1, O_2, O_3, O_4 \in \mathbb{P}^2(K)$ with $O_1, O_2, O_3$ collinear, $O_4 \notin \overline{O_1 O_2}$, and one pinned reference point $P_0$, where every variable point has **point-degree $\le 3$**) has **$\mathrm{HT}(K)$-complete** (homomorphic / non-degenerate-frame) realisability over **every** field $K$.

### Proof of Theorem D

- **Part (1):** The equations $x_i + y_j - z_k = 0$ define a homogeneous linear system $A w = 0$ over $\mathbb{Q}$ (resp. $K$). Over an infinite field $K$, a subspace $W = \ker(A) \subseteq K^N$ contains a point avoiding the finite union of hyperplanes $\{w_u = w_v\}$ (for distinct $u, v$ in the same part) if and only if no hyperplane $w_u - w_v = 0$ contains $W$—equivalently, $\mathrm{rank}(A) < \mathrm{rank}\binom{A}{e_u^T - e_v^T}$ for every such pair $(u, v)$. This is checked in $\mathsf{P}$ by Gaussian elimination. For $R = \mathbb{Z}$, clearing denominators of any rational solution $w \in \ker_{\mathbb{Q}}(A)$ avoiding those hyperplanes produces an integer solution avoiding them, so the exact same $\mathsf{P}$-criterion holds over $\mathbb{Z}$.
- **Part (2):** Immediate from Theorem A(1) / Theorem C(1) (for $M_{ijk} = 1$ with $z_k$ inverted or $x_i y_j = z_k$ as a binomial monoid system).
- **Part (3):** A partial shifted-product magma equation $x_i \star x_j = x_k$ in $(R, \star, 1)$ is literally $S_R(x_i, x_j, x_k)$, and $S_R(a, b, c) \iff T(a, b, 1) = c$ in $(R, T, 1)$. Apply Corollary 1.2 and Theorem B.
- **Part (4):**
  - *3-nets:* Any three non-collinear points in $\mathbb{P}^2(K)$ map uniquely up to diagonal scaling to $O_1 = (1:0:0)$, $O_2 = (0:1:0)$, $O_3 = (1:-1:0)$? Wait: those three are collinear! For three **non-collinear** vertices, $\mathrm{PGL}_3(K)$ maps them to $(1:0:0), (0:1:0), (0:0:1)$, whose pencils are $y = b$, $x = a$, and $y = m x$ (purely multiplicative, decidable by Part (2)); for three **collinear** vertices $O_1=(1:0:0), O_2=(0:1:0), O_3=(1:-1:0)$, the pencils are $y=b$, $x=a$, $x+y=c$ (purely additive, $\mathsf{P}$ by Part (1)). Thus *every* $3$-net configuration is decidable!
  - *4-nets:* Fix the four vertices $O_1 = (1:0:0)$, $O_2 = (0:1:0)$, $O_3 = (1:-1:0)$ (collinear on $z = 0$), and $O_4 = (0:0:1) \notin \overline{O_1 O_2}$. Any $\gamma \in \mathrm{PGL}_3(K)$ fixing $O_1, O_2, O_4$ is diagonal $\mathrm{diag}(\lambda_1, \lambda_2, \lambda_3)$; fixing $O_3$ forces $\lambda_1 = \lambda_2$, so $\gamma$ acts on the affine chart $z = 1$ by uniform scaling $(x, y) \mapsto (\lambda x, \lambda y)$. Pinning one reference point $P_0 = (1, 1)$ (on $x = 1 \in \mathcal{P}_2$, $y = 1 \in \mathcal{P}_1$, and the diagonal line $y = x \in \mathcal{P}_4$) fixes $\lambda = 1$ uniquely. Now every variable point has point-degree $3$:
    - *Transfer $x \leftrightarrow y$:* The point $(x, x)$ lies on $x = a$ ($\mathcal{P}_2$), $y = a$ ($\mathcal{P}_1$), and the fixed diagonal $y = x$ ($\mathcal{P}_4$).
    - *Addition $a + b = c$:* The point $(a, b)$ lies on $x = a$ ($\mathcal{P}_2$), $y = b$ ($\mathcal{P}_1$), and $x + y = c$ ($\mathcal{P}_3$).
    - *Multiplication $m \cdot a = b$:* The point $(a, b)$ lies on $x = a$ ($\mathcal{P}_2$), $y = b$ ($\mathcal{P}_1$), and $y = m x$ ($\mathcal{P}_4$), where the slope $m$ of a line in $\mathcal{P}_4$ is read off by intersecting it with the fixed vertical line $x = 1$ ($\mathcal{P}_2$) at the point $(1, m)$ (which also lies on $y = m \in \mathcal{P}_1$!).
    Thus every finite system of addition and multiplication gates over $K$ compiles into a partial $4$-net with variable point-degree $\le 3$. Conversely, every partial $4$-net defines a finite polynomial system over $K$. Hence $\mathrm{Real}_{4\text{-net}}(K) \equiv_m \mathrm{HT}(K)$. $\square$

---

## 6. Brand-New Theorem E: The Pure Lie-Bracket Completion Wall

What happens when we replace a commutative ring by a **Lie algebra** $\mathfrak{g}(R)$ over $R$, and allow **ONLY** the Lie bracket $[U, V] = W$ (with **no** vector-space addition $+$ in the language)?

### Theorem E (Pure Lie-Bracket Completion Dichotomy — UNCONDITIONAL)

For a Lie algebra $\mathfrak{g}(R)$ over a commutative ring $R$ with a finite set of basis constants $B \subseteq \mathfrak{g}(R)$, let $\mathrm{LieComp}(\mathfrak{g}(R); B)$ be the positive-existential theory of $(\mathfrak{g}(R); [\cdot, \cdot], B)$—i.e., deciding solvability of finite systems of pure bracket equations $[U_i, V_j] = W_k$ and $U_i = b$ ($b \in B$).

1. **(Abelian Lie Algebras: $\mathsf{P}$).** If $\mathfrak{g}(R)$ is abelian ($[U, V] = 0$ identically), then $\mathrm{LieComp}(\mathfrak{g}(R); B)$ is decidable in $\mathsf{P}$ (pure equality propagation against $0$ and $B$).
2. **(2D Affine Lie Algebra $\mathfrak{aff}_1(R)$: $\mathrm{HT}(R)$-Complete for ALL Rings $R$).** Let $\mathfrak{aff}_1(R) = R H \oplus R E$ with $[H, E] = E$. For **every** commutative ring $R$ with $1 \neq 0$ (including $\mathrm{char}(R) = 2$ and rings with zero divisors),
   $$\mathrm{LieComp}(\mathfrak{aff}_1(R); H, E) \equiv_m \mathrm{HT}(R).$$
3. **(3D Heisenberg Algebra $\mathfrak{h}_3(R)$: $\mathrm{HT}(R)$-Complete for ALL Rings $R$).** Let $\mathfrak{h}_3(R) = R P \oplus R Q \oplus R C$ with $[P, Q] = C$ and $C$ central. For **every** commutative ring $R$ with $1 \neq 0$,
   $$\mathrm{LieComp}(\mathfrak{h}_3(R); P, Q, C) \equiv_m \mathrm{HT}(R).$$
4. **($\mathfrak{sl}_2(R)$: $\mathrm{HT}(R)$-Complete Whenever $2$ Is a Non-Zero-Divisor).** Let $\mathfrak{sl}_2(R) = R E \oplus R F \oplus R H$ with $[H, E] = 2E$, $[H, F] = -2F$, $[E, F] = H$. For every commutative ring $R$ in which $2$ is a non-zero-divisor (e.g., $\mathbb{Z}, \mathbb{Q}$, any field of characteristic $\neq 2$),
   $$\mathrm{LieComp}(\mathfrak{sl}_2(R); E, F, H) \equiv_m \mathrm{HT}(R).$$

### Proof of Theorem E

Part (1) is immediate. For Parts (2)–(4), we exhibit an Effective $S$-Synthesis (Theorem B) using **only** pure bracket equations:

- **Part (2) ($\mathfrak{aff}_1(R)$):** Note that $0 = [E, E]$ and $-E = [E, H]$ are pure bracket terms.
  - *Scalar encoding:* For $Z = u H + v E$, $[Z, E] = u E$, so $[Z, E] = 0 \iff Z = v E$ for some $v \in R$. The constant $1$ is $Z_1 := E$.
  - *Single ternary gate $S_R(x, y, z) \iff xy + 1 = z$:* Given $Z_x = x E$, $Z_y = y E$, $Z_z = z E$, introduce $X = a H + b E$ and $Y = c H + d E$ and impose:
    $$[X, E] = Z_x, \quad [H, X] = [E, H], \qquad [Y, E] = E, \quad [H, Y] = Z_y, \qquad [X, Y] = Z_z.$$
    Since $[X, E] = a E$ and $[H, X] = b E$, the first two equations force $a = x$ and $b = -1$, so $X = x H - E$. Similarly, the next two force $c = 1$ and $d = y$, so $Y = H + y E$. Finally,
    $$[X, Y] = [x H - E,\; H + y E] = xy [H, E] - [E, H] = (xy + 1) E.$$
    Thus $[X, Y] = Z_z \iff xy + 1 = z$. No addition symbol is used, and no hypothesis on $2$ or zero divisors is needed.

- **Part (3) ($\mathfrak{h}_3(R)$):** Note $0 = [P, P]$ and $-C = [Q, P]$.
  - *Scalar encoding:* For $Z = u P + v Q + w C$, $[P, Z] = v C$ and $[Z, Q] = u C$, so $[P, Z] = 0 \land [Z, Q] = 0 \iff Z = w C$. The constant $1$ is $Z_1 := C$.
  - *Single ternary gate $S_R(x, y, z)$:* Given $Z_x = x C$, $Z_y = y C$, $Z_z = z C$, introduce $X, Y \in \mathfrak{h}_3(R)$ with
    $$[X, Q] = Z_x, \quad [P, X] = [Q, P], \qquad [Y, Q] = C, \quad [P, Y] = Z_y, \qquad [X, Y] = Z_z.$$
    These force $X = x P - Q + c_1 C$ and $Y = P + y Q + c_2 C$ (for arbitrary $c_1, c_2 \in R$, which drop out of the bracket since $C$ is central), and $[X, Y] = (xy + 1) C = Z_z \iff xy + 1 = z$.

- **Part (4) ($\mathfrak{sl}_2(R)$, $2$ a non-zero-divisor):** Note $0 = [E, E]$.
  - *Scalar encoding:* For $Z = a E + b F + c H$, $[H, Z] = 2a E - 2b F$, so $[H, Z] = 0 \iff a = b = 0 \iff Z = c H$ (using that $2$ is a non-zero-divisor). The constant $1$ is $Z_1 := H$.
  - *Single ternary gate $S_R(x, y, z)$:* Given $Z_x = x H$, $Z_y = y H$, $Z_z = z H$, introduce $X, Y \in \mathfrak{sl}_2(R)$ with
    $$[E, X] = H, \quad [X, F] = Z_x, \qquad [F, Y] = H, \quad [E, Y] = Z_y, \qquad [X, Y] = Z_z.$$
    Write $X = a E + b F + c H$. Then $[E, X] = b H - 2c E = H \iff b = 1$ and $2c = 0 \iff b = 1, c = 0$, and $[X, F] = a H = x H \iff a = x$, so $X = x E + F$. Similarly $[F, Y] = -a' H + 2c' F = H$ and $[E, Y] = b' H = y H$ force $Y = -E + y F$. Finally,
    $$[X, Y] = [x E + F,\; -E + y F] = (xy + 1) H = Z_z \;\Longleftrightarrow\; xy + 1 = z.$$

In all three cases, Theorem B gives $\mathrm{LieComp}(\mathfrak{g}(R); B) \equiv_m \mathrm{HT}(R)$. $\square$

---

## 7. Rigorous Self-Audit & Kill Log

To guard against false unifications, hidden-arity smuggling, and characteristic/ring edge cases, every draft theorem above was subjected to adversarial stress-testing. We record all killed drafts and structural refinements below.

| # | Initial Draft / Hypothesis | Audit Outcome | Exact Counterexample / Resolution |
| :--- | :--- | :--- | :--- |
| **K1** | *"Every ternary relation on a commutative ring $R$ ignites $\mathrm{HT}(R)$."* | **KILLED** | Counterexamples: $T_R(a,b,c) \iff ab + c = 0$ (length-$2$ signed monoid; $\mathsf{NP}$-complete over $\mathbb{Z}$), $x + y = z$ alone (Presburger; decidable), and tropical $\max(x,y) = z$ (selective; collapses to binary branching in $\mathsf{NP}$, Theorem A(4)). **Refinement:** Ignition requires a non-selective, cancellative length-$3$ coupling ($S_R(a,b,c) \iff ab+1=c$). |
| **K2** | *"Partial $3$-web / partial Latin square realisability over a field $K$ is $\mathrm{HT}(K)$-complete."* | **KILLED** | Counterexample: Every $3$-net (three pencils of lines in $\mathbb{P}^2(K)$) is projectively equivalent to $(K, +)$ (collinear vertices) or $(K^\times, \cdot)$ (non-collinear vertices), hence decidable (Theorem D(1, 2, 4)). **Refinement:** The wall sits between $3$-nets (one operation) and **$4$-nets / Hall ternary rings** (two coupled operations). |
| **K3** | *"Rank-$1$ partial $3$-tensor completion over any field $K$ is in $\mathsf{P}$, by analogy with rank-$1$ matrix completion."* | **KILLED** | Counterexample: The $2 \times 2 \times 2$ parity gadget $a_1 b_1 c_1 = c$, $a_1 b_2 c_2 = a_2 b_1 c_2 = a_2 b_2 c_1 = 1$ forces $(a_1 a_2^{-1})^2 = c$ (Theorem C(2)) because $3$-uniform hypergraphs lack total unimodularity. **Refinement:** Over fields it reduces to multiplicative-binomial equations; over $\mathbb{Z}$ it is $\mathsf{NP}$-complete (Theorem C(1)). |
| **K4** | *"Pure Lie-bracket completion has a dimension wall $\dim \le 2$ (decidable) $\to \dim = 3$ ($\mathfrak{sl}_2$ undecidable)."* | **KILLED** | Counterexample: The **$2$-dimensional** affine Lie algebra $\mathfrak{aff}_1(R)$ is already $\mathrm{HT}(R)$-complete over **every** ring $R$ (Theorem E(2)). **Refinement:** The true wall is abelian vs. non-abelian (length-$3$ determinant bracket $ad - bc = z$), and $\mathfrak{aff}_1(R)$ actually avoids the $2$-non-zero-divisor condition needed by $\mathfrak{sl}_2(R)$. |
| **R5** | *Rank-$2$ $3$-tensor frame rigidity initially assumed $R$ is connected (no nontrivial idempotents).* | **REFINED** | Eliminated via the $\alpha$-twisted swap $T_\alpha = \begin{pmatrix} \alpha & 1-\alpha \\ 1-\alpha & \alpha \end{pmatrix}$, which preserves $\langle A, B, C \rangle$ identically over **every** commutative ring $R$ (Theorem C(3)). |
| **R6** | *Single-ternary-gate addition formula $(zx+1)(zy+1) = z^2(xy+1)+1$ initially required $z \neq 0$ and $R$ an integral domain.* | **REFINED** | Eliminated via the two-shift conjunction $z(x+y-z)=0 \land (z+1)(x+y-z)=0 \implies x+y=z$, making Lemma 1.1 valid over **every** commutative ring $R$ (arbitrary characteristic, including $\mathrm{char}(R)=2$, and arbitrary zero divisors). |
| **R7** | *Hidden-arity smuggling in binary relations.* | **FLAGGED** | A binary operation on a *product sort* $R^2$ (such as the bracket on $\mathfrak{aff}_1(R) = R^2$) encodes a length-$3$ relation on $R$. Therefore, the "arity $\le 2$" conservation principle of Theorem A strictly applies to **1-dimensional (atomic) sorts**; composite sorts must be measured by their induced scalar synthesis length. |

---

## 8. Open Problems Unlocked by the Ternary-Synthesis Law

1. **The Matrix-Completion Gap $k = 2$ vs. Tensor $k = 2$.** Theorem C proves $\mathrm{Comp}_3(2; R) \equiv_m \mathrm{HT}(R)$ by using the third mode $C$ to isolate the affine $1$ in $S_R$. Does $\mathrm{Comp}_2(2; \mathbb{Z})$ (inner-dimension-$2$ partial matrix completion) admit a hidden $S_{\mathbb{Z}}$-synthesis via $2 \times 2$ determinant identities, or is there an obstruction preventing wire transport at $(d, k) = (2, 2)$?
2. **Characteristic-$2$ $\mathfrak{sl}_2(\mathbb{F}_2[t])$ Pure Lie-Bracket Completion.** In Theorem E(4), $[H, E] = 2E = 0$ in characteristic $2$, so $\mathfrak{sl}_2(R)$ becomes **nilpotent of class $2$** (isomorphic to the Heisenberg algebra $\mathfrak{h}_3(R)$!). Does Theorem E(3) therefore imply that $\mathrm{LieComp}(\mathfrak{sl}_2(R); E, F, H) \equiv_m \mathrm{HT}(R)$ holds in **characteristic $2$ as well** (with $H$ playing the role of the central element $C$)?
   *Quick check:* In $\mathrm{char}(R) = 2$, $[E, F] = H$ and $[H, E] = [H, F] = 0$, which is literally $\mathfrak{h}_3(R)$ with $(P, Q, C) = (E, F, H)$! Hence Theorem E(3) **immediately** covers $\mathrm{char}(R) = 2$ as well (leaving only rings where $2$ is a nonzero zero-divisor, such as $\mathbb{Z}/4\mathbb{Z}$, where $R$ decomposes or nilpotents obstruct $[H, Z] = 0$).
3. **Partial Jordan & Lie Triple Systems.** Extending Theorem E to **ternary** algebras without binary brackets—specifically, partial Jordan triple completion $\{X, Y, Z\} = XYZ + ZYX$ and Lie triple completion $[[X, Y], Z] = W$ in $M_2(R)$—provides a direct bridge between Theorem C (trilinear forms) and Theorem E (Lie brackets).
4. **Faithful vs. Homomorphic $4$-Net Realisability.** In Theorem D(4), can the homomorphic $4$-net reduction be upgraded to **strictly faithful** (all combinatorial points and lines distinct) realisability in $\mathbb{P}^2(K)$, or do accidental coordinate collisions force a blowup in point-degree?
