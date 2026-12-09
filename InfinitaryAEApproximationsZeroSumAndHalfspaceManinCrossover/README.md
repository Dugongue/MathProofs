# Infinitary AE-Approximations, Zero-Sum Thresholds, Graph Measures, and Halfspace Walls: A Manin Hierarchy Crossover

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00861`.

---

## Overview

This package crosses four recent results in mathematical logic, additive combinatorics, and circuit complexity with the Manin bilinear and Diophantine hierarchy:

1. **First-order approximations of infinitary $\forall\exists!$-sentences** (`arXiv:2612.11608`, Campercholi–Castaño) crossed with the Manin compactness and quantifier-hierarchy laws (`CompactnessIsCertificateLength`, `ArchimedeanCompactnessLaw`).
2. **Harman–Snowden theta rings and invariant measures on $K_n$-free and $\overline{K}_m$-free Henson graphs** (`arXiv:2612.11673`, Burnham-Schmidt–Nekrasov) crossed with generic and measure-theoretic existential decidability for graph-encoded Manin systems.
3. **The universal formula for the weak-regular zero-sum invariant $\mathsf{N}(C_n)$ of cyclic groups** (`arXiv:2612.13067`, Newton–Yang) crossed with modular $\{0,1\}$-box linear Manin systems, rank-$1$ bilinear slices, and $\mathbb{F}_1$-blueprint relation thresholds.
4. **Exponentially small correlation of inner product against linearly many halfspaces at any circuit depth** (`hexagon:2612.00861`, unaudited AI-written note; all consequences explicitly marked **Conditional on `hexagon:2612.00861`**) crossed with average-case hardness of single-row Manin bilinear evaluations and general bilinear parity forms $x^\top A y \bmod 2$.

---

## Results Summary

| # | Result | Hypotheses / Provenance | Status |
|---|---|---|---|
| **Theorem 1.1** | **First-Order Collapse and $\Sigma^0_1$-Validity for Unique-Lifting Manin Classes**: Every subclass $\mathcal{K} \subseteq \mathcal{Q}$ of a recursively axiomatizable quasivariety of rings or bilinear algebras axiomatized by infinitary $\forall\exists!$-equational conditions with the embedding property is elementary relative to $\mathcal{Q}$, satisfies finitary compactness for universal Diophantine consequences, and (when its FO approximation set is r.e.) has $\Sigma^0_1$ universal validity (never $\Sigma^1_1$). | Unconditional (via `arXiv:2612.11608`) | Proved |
| **Theorem 1.2** | **Three-Way Preservation Obstruction for Manin Local–Global, Integral-Closure, and Archimedean Classes**: Existential root/Hasse-solvability classes fail nonempty subalgebra intersections; integrally closed torsion-free rings fail torsion-free homomorphic images; Archimedean-embeddable rings fail direct products. None is $\forall\exists!$-equational with the embedding property. | Unconditional (via `arXiv:2612.11608`) | Proved |
| **Theorem 1.3** | **No Universal First-Order Compactness Schema**: Even restricted to $\forall\exists!$-lifting classes $\mathcal{K} \subseteq \mathcal{Q}$ admitting finitary FO axiomatizations, no fixed collection of FO sentences characterizes all such classes by its subsets (model-theoretic dual of `CompactnessIsCertificateLength`). | Unconditional (via `arXiv:2612.11608`) | Proved |
| **Theorem 2.1** | **Non-Finite Generation of Universal Fiber-Measure Invariants on $K_n$-Free and $\overline{K}_m$-Free Manin Interaction Graphs**: For all $n \ge 4$ and $m \ge 4$, no finite tuple of local subgraph-extension statistics generates the rationalized Harman–Snowden theta ring $\Theta(\mathcal{G}_n) \otimes \mathbb{Q}$ or $\Theta(\overline{\mathcal{G}}_m) \otimes \mathbb{Q}$, obstructing finite-window parametrization of universal invariant existential-extension measures. | Unconditional (via `arXiv:2612.11673`) | Proved |
| **Theorem 2.2** | **Non-Degenerate Signed Euler-Characteristic Measures vs. Erdős–Rényi $0$–$1$ Collapse on Unconstrained Manin Graphs**: From $\widehat{\Theta}(\mathcal{R}) \neq 0$, the $n \to \infty$ and $m \to \infty$ limit measures on all finite interaction graphs (restricting on the $K_n$-free side to all bipartite Manin $B$-system graphs $\mathcal{B} \subset \mathcal{G}_3$) assign nontrivial signed Euler-characteristic weights to induced-subgraph complexes, separating universal topological fiber-counting from Erdős–Rényi $0$–$1$ generic decidability. | Unconditional (via `arXiv:2612.11673`) | Proved |
| **Theorem 3.1** | **Exact Three-Regime Phase Diagram for Modular $\{0,1\}$-Box Linear Manin Systems**: For $n \ge 3$ and weak-regular coefficient sequences ($\mathsf{v}_g(S) \le \operatorname{ord}(g)$), boundary-tight (residue-saturated) nonzero $\{0,1\}$-solvability of $\sum_{i=1}^\ell a_i x_i \equiv 0 \pmod n$ is guaranteed iff $\ell \ge \mathsf{N}(C_n) = 2n - \lceil 2\sqrt{n+1}\rceil + \mathbf{1}_{n \notin \mathcal{S}}$, $\mathcal{S} = \{(6t-3)^2 - 3 : t \ge 1\}$. This splits length $\ell$ into three sharp regimes: $\ell < n$ (NP-complete), $n \le \ell < \mathsf{N}(C_n)$ (width $n - 2\sqrt{n} + O(1)$: solvable, not necessarily boundary-tight), and $\ell \ge \mathsf{N}(C_n)$ (boundary-tight solvable). | Unconditional (via `arXiv:2612.13067`) | Proved |
| **Theorem 3.2** | **Polynomial-Time Threshold Decision, Density-$1$ Law, and Rank-$1$ Bilinear / $\mathbb{F}_1$-Blueprint Transfer**: Deciding $\ell \ge \mathsf{N}(C_n)$ takes $O(\log^2 n)$ bit operations; the $-1$ drop locus $\mathcal{S}$ has counting function $\sim \frac{1}{6}\sqrt{X}$ (density $0$); the exact threshold transfers to rank-$1$ modular $\{0,1\}$-slices of every nonzero Manin bilinear map $B$ and $\mu_n$-reductions of $\mathbb{F}_1$-blueprint relations. | Unconditional (via `arXiv:2612.13067`) | Proved |
| **Proposition 4.1** | **Exact Operator Norm and Rank-$r$ Bipartite-Comparison Upper Bound for Bilinear Parity Forms**: For every $A \in \mathbb{F}_2^{N \times N}$ of $\mathbb{F}_2$-rank $r$, the sign matrix $M_A(x,y) = (-1)^{x^\top A y}$ on $\{0,1\}^N \times \{0,1\}^N$ has exact operator norm $\|M_A\|_{\mathrm{op}} = 2^{N - r/2} = 2^{-r/2}\sqrt{|X||Y|}$, and $x^\top A y \bmod 2$ is computed exactly by a Boolean function of $r$ bipartite comparisons $[a_t(x) \ge b_t(y)]$. | Unconditional | Proved |
| **Theorem 4.2** | **Universal Exponential Halfspace Correlation Wall for Single-Row Manin $B$-Evaluations**: For every nonzero bilinear map $B: \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$, choosing $u_0, v_0, \ell$ with $c_0 = B(u_0, v_0)_\ell = 2^e c_0' > 0$ ($c_0'$ odd), the $e$-th binary bit of $\sum_{i=1}^N B(x_i u_0, y_i v_0)_\ell$ equals $\mathrm{IP}_N(x,y)$ and has correlation $\le 2\cdot 2^{-\beta(\varepsilon)N}$ against any Boolean function of $k \le \varepsilon N$ halfspaces ($\varepsilon < \varepsilon_0 = 0.146907\ldots$, covering arbitrary-depth threshold circuits with $\le \varepsilon N$ input-connected gates) and requires $\ge \varepsilon_1 N - 0.3706(1 + \log_2(1/\delta))$ queries in adaptive comparison trees ($\varepsilon_1 = 0.1315515\ldots$). | **Conditional on `hexagon:2612.00861`** | Proved (conditional) |
| **Theorem 4.3** | **Rank-Controlled Correlation Dichotomy for General Bilinear Forms $x^\top A y \bmod 2$**: Any bilinear form $x^\top A y \bmod 2$ of linear $\mathbb{F}_2$-rank $r = \rho N$ has exponentially small correlation against linearly many halfspaces/bipartite comparisons, matching Proposition 4.1's $r$-comparison upper bound up to a constant factor. | **Conditional on `hexagon:2612.00861`** | Proved (conditional) |

---

## Section 1. Infinitary $\forall\exists!$-Approximations and the Manin Compactness Boundary

### 1.1 Background and Cited Result (`arXiv:2612.11608`)

Let $\mathcal{L}$ be a first-order algebraic signature, let $\mathcal{Q}$ be a **quasivariety** of $\mathcal{L}$-algebras (a class closed under isomorphisms $\mathrm{I}$, subalgebras $\mathrm{S}$, direct products $\mathrm{P}$, and ultraproducts $\mathrm{P}_U$; equivalently, axiomatized by universal Horn sentences of the form $(\bigwedge_{i=1}^k s_i = t_i) \to u = v$). An **infinitary $\forall\exists!$-equational condition** is a sentence requiring that for every finite tuple of parameters $\bar{a}$, a (possibly infinite) system of equations $\Sigma(\bar{x}, \bar{a})$ in a (possibly infinite) tuple of variables $\bar{x}$ has a **unique** solution.

**Cited Theorem (Campercholi–Castaño, `arXiv:2612.11608`).** *Let $\mathcal{Q}$ be a quasivariety and $\mathcal{K} \subseteq \mathcal{Q}$ a subclass such that every algebra in $\mathcal{Q}$ embeds into a member of $\mathcal{K}$. Then:*
1. *(First-Order Approximation)* *If $\mathcal{K}$ is axiomatized relative to $\mathcal{Q}$ by infinitary $\forall\exists!$-equational conditions, then $\mathcal{K}$ is axiomatized relative to $\mathcal{Q}$ by a set $T_{\mathcal{K}}$ of finitary first-order sentences, each involving only finitely many equations and finitely many variables.*
2. *(Closure Characterization)* *A subclass $\mathcal{K} \subseteq \mathcal{Q}$ with the embedding property is axiomatized relative to $\mathcal{Q}$ by such conditions if and only if $\mathcal{K}$ is closed under direct products, nonempty intersections of subalgebras, and homomorphic images that belong to $\mathcal{Q}$.*
3. *(Non-Uniformity)* *No fixed collection $\Phi$ of first-order sentences characterizes all such classes by axiomatizability using subsets of $\Phi$.*

In the Manin project, standard base quasivarieties of rings and bilinear structures include:
- $\mathcal{Q}_{\mathrm{ring}}$: all commutative unital rings;
- $\mathcal{Q}_{\mathrm{tf}}$: torsion-free commutative unital rings (axiomatized by $nx = 0 \to x = 0$ for $n \ge 1$);
- $\mathcal{Q}_{\mathrm{red}}$: reduced commutative unital rings ($x^2 = 0 \to x = 0$);
- $\mathcal{Q}_{\mathrm{canc}}$: additively cancellative commutative semirings ($x + z = y + z \to x = y$);
- $\mathcal{Q}_p := \mathrm{ISP}(\mathbb{Z}_p)$: subrings of direct powers of the $p$-adic integers $\mathbb{Z}_p$ (a quasivariety generated by $\mathbb{Z}_p$).

### 1.2 Theorem 1.1: First-Order Collapse and $\Sigma^0_1$-Validity for Unique-Lifting Classes

**Theorem 1.1 (Unconditional, via `arXiv:2612.11608`).** *Let $\mathcal{Q}$ be a recursively axiomatizable quasivariety of rings or bilinear algebras, and let $\mathcal{K} \subseteq \mathcal{Q}$ be a subclass with the embedding property that is axiomatized relative to $\mathcal{Q}$ by infinitary $\forall\exists!$-equational conditions. Then:*
1. *$\mathcal{K}$ is elementary relative to $\mathcal{Q}$, hence closed under ultraproducts and elementary equivalence within $\mathcal{Q}$.*
2. *(Finitary Compactness for Universal Diophantine/Bilinear Consequences)* *Every finitary first-order sentence $\varphi$ (in particular, every universal negation $\forall \bar{u}\,\forall \bar{v}\,\neg\bigwedge_{q=1}^s (\sum_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q)$ asserting unsolvability of a Manin $B$-system) that holds in every $A \in \mathcal{K}$ is already a logical consequence of $\mathrm{Th}_{\mathrm{qv}}(\mathcal{Q})$ together with a **finite** subset of the finitary first-order approximations $T_{\mathcal{K}}$.*
3. *(Quantifier-Hierarchy Cap at $\Sigma^0_1$)* *Whenever the finitary approximation set $T_{\mathcal{K}}$ is recursively enumerable, the first-order theory $\mathrm{Th}(\mathcal{K})$ is $\Sigma^0_1$ (r.e.). Consequently, the universal unsolvability problem for Manin $B$-systems over $\mathcal{K}$ lies in $\Sigma^0_1$ (and existential satisfiability in some $A \in \mathcal{K}$ lies in $\Pi^0_1$), never ascending to $\Sigma^1_1$ or $\Pi^1_1$.*

*Proof.* By part (1) of `arXiv:2612.11608`, there exists a set $T_{\mathcal{K}}$ of finitary first-order $\mathcal{L}$-sentences such that for all $A \in \mathcal{Q}$, $A \in \mathcal{K} \iff A \models T_{\mathcal{K}}$. Since $\mathcal{Q}$ is itself first-order axiomatizable by a set $T_{\mathcal{Q}}$ of quasi-identities, $\mathcal{K} = \mathrm{Mod}(T_{\mathcal{Q}} \cup T_{\mathcal{K}})$ is an elementary class, giving (1). By the compactness theorem for first-order logic, $T_{\mathcal{Q}} \cup T_{\mathcal{K}} \models \varphi$ implies $T_{\mathcal{Q}} \cup F \models \varphi$ for some finite $F \subseteq T_{\mathcal{K}}$, giving (2). Finally, if $T_{\mathcal{Q}}$ and $T_{\mathcal{K}}$ are r.e., then by Gödel's completeness theorem the set of all first-order consequences of $T_{\mathcal{Q}} \cup T_{\mathcal{K}}$ is r.e. ($\Sigma^0_1$), giving (3). $\square$

**Concrete $p$-Adic Lifting Illustration.** Fix a prime $p$ and let $\mathcal{Q}_p = \mathrm{ISP}(\mathbb{Z}_p)$. Consider the infinitary system of polynomial equations $\Sigma_p(x_0, x_1, \dots; y_1, y_2, \dots; a)$ in a single parameter $a$:
$$x_0 = a, \qquad x_{k-1} = p x_k + y_k, \qquad \prod_{r=0}^{p-1}(y_k - r) = 0 \qquad (k \ge 1).$$
In $\mathbb{Z}_p$ — and hence in every direct power $\mathbb{Z}_p^I$, into which every $A \in \mathcal{Q}_p$ embeds — every element $a$ has a **unique** $p$-adic digit expansion, so $\Sigma_p$ has a unique solution. By `arXiv:2612.11608`, the class $\mathcal{K}_p = \{A \in \mathcal{Q}_p : A \models \forall a\,\exists!\,(\bar{x}, \bar{y})\,\Sigma_p\}$ is first-order axiomatizable relative to $\mathcal{Q}_p$; indeed, it is axiomatized by the single finitary one-step axiom
$$\forall a\,\exists!\,(x_1, y_1)\,\Bigl(a = p x_1 + y_1 \;\wedge\; \prod_{r=0}^{p-1}(y_1 - r) = 0\Bigr),$$
whose iteration inductively recovers the entire infinite sequence $(x_k, y_k)_{k \ge 1}$.

### 1.3 Theorem 1.2: Three-Way Preservation Obstruction for Manin Local–Global, Integral-Closure, and Archimedean Classes

Why do the genuinely hard classes of the Manin hierarchy (existential/Hasse-principle rings, integrally closed rings, and Archimedean-compactness rings) escape Theorem 1.1? Part (2) of `arXiv:2612.11608` yields a sharp three-way algebraic obstruction.

**Theorem 1.2 (Unconditional, via `arXiv:2612.11608`).** *Inside the quasivariety $\mathcal{Q}_{\mathrm{tf}}$ of torsion-free commutative unital rings, none of the following three classes is axiomatizable relative to $\mathcal{Q}_{\mathrm{tf}}$ by infinitary $\forall\exists!$-equational conditions with the embedding property:*
1. *(Existential Root / Hasse-Solvability Classes)* *Any class $\mathcal{K} \subseteq \mathcal{Q}_{\mathrm{tf}}$ containing both $\mathbb{Q}(\sqrt[3]{2})$ and $\mathbb{Q}(\omega\sqrt[3]{2})$ (where $\omega = e^{2\pi i/3}$) while excluding $\mathbb{Q}$ — in particular, the class of rings solving $\exists x\,(x^3 = 2)$, the class of algebraically closed fields, or any class enforcing solvability of a Diophantine/Manin system solvable over two linearly disjoint extensions of $\mathbb{Q}$ but unsolvable over $\mathbb{Q}$ (including Selmer's cubic $3x^3 + 4y^3 + 5z^3 = 0$, which satisfies all local Hasse conditions over $\mathbb{Q}$).*
2. *(Integrally Closed Rings)* *The class $\mathcal{K}_{\mathrm{ic}}$ of integrally closed torsion-free rings (or integrally closed domains).*
3. *(Archimedean-Embeddable Rings)* *The class $\mathcal{K}_{\mathrm{Arch}}$ of rings admitting a ring embedding into $\mathbb{C}$ (or $\mathbb{R}$), which forms the ambient hypothesis of `ArchimedeanCompactnessLaw`.*

*Proof.* By part (2) of `arXiv:2612.11608`, any class $\mathcal{K} \subseteq \mathcal{Q}_{\mathrm{tf}}$ with the embedding property that is $\forall\exists!$-equational must be closed under direct products, nonempty intersections of subalgebras, and homomorphic images belonging to $\mathcal{Q}_{\mathrm{tf}}$. We exhibit an explicit witness violating one of these three closure conditions in each case:
1. *(Failure of nonempty subalgebra intersections)* Inside $\mathbb{C} \in \mathcal{Q}_{\mathrm{tf}}$, the subrings $K_1 = \mathbb{Q}(\sqrt[3]{2})$ and $K_2 = \mathbb{Q}(\omega\sqrt[3]{2})$ are distinct cubic extensions of $\mathbb{Q}$ (as $K_1 \subset \mathbb{R}$ while $\omega\sqrt[3]{2} \notin \mathbb{R}$). Since $[K_1 : \mathbb{Q}] = 3$ is prime, $K_1 \cap K_2 = \mathbb{Q}$, which is a nonempty subalgebra intersection in $\mathcal{Q}_{\mathrm{tf}}$ failing to lie in $\mathcal{K}$. For Selmer's cubic $3x^3 + 4y^3 + 5z^3 = 0$, the subfields $L_1 = \mathbb{Q}(\sqrt[3]{-4/3})$ (with solution $(\sqrt[3]{-4/3}, 1, 0)$) and $L_2 = \mathbb{Q}(\sqrt[3]{-5/3})$ (with solution $(\sqrt[3]{-5/3}, 0, 1)$) are likewise distinct cubic extensions of $\mathbb{Q}$ in $\mathbb{C}$ (as $(-4/3)/(-5/3) = 4/5$ and $4\cdot 5^2 = 100$ are not rational cubes), so $L_1 \cap L_2 = \mathbb{Q}$, where Selmer's cubic has no nontrivial solution.
2. *(Failure of homomorphic images in $\mathcal{Q}_{\mathrm{tf}}$)* The polynomial ring $\mathbb{Z}[x, y] \in \mathcal{Q}_{\mathrm{tf}}$ is a unique factorization domain and hence integrally closed in its fraction field. The surjective ring homomorphism $\pi: \mathbb{Z}[x, y] \twoheadrightarrow \mathbb{Z}[t^2, t^3]$ defined by $x \mapsto t^2, y \mapsto t^3$ (with kernel $(y^2 - x^3)$) has image $\mathbb{Z}[t^2, t^3] \in \mathcal{Q}_{\mathrm{tf}}$, which is not integrally closed because $t = t^3/t^2$ lies in its fraction field and satisfies the monic equation $T^2 - t^2 = 0$ over $\mathbb{Z}[t^2, t^3]$, yet $t \notin \mathbb{Z}[t^2, t^3]$.
3. *(Failure of direct products)* We have $\mathbb{R} \in \mathcal{K}_{\mathrm{Arch}}$, yet the direct product $\mathbb{R} \times \mathbb{R} \in \mathcal{Q}_{\mathrm{tf}}$ contains the nontrivial idempotent $(1, 0)$ and hence admits no ring embedding into the field $\mathbb{C}$. $\square$

### 1.4 Theorem 1.3: No Universal First-Order Compactness Schema

In the Manin project (`CompactnessIsCertificateLength`, Law L2), it was proved that no single algebraic bounding invariant accounts for compactness-driven complexity drops across all rings and semirings. Part (3) of `arXiv:2612.11608` yields the exact model-theoretic counterpart.

**Theorem 1.3 (Unconditional, via `arXiv:2612.11608`).** *Even when one restricts exclusively to subclasses $\mathcal{K} \subseteq \mathcal{Q}$ that satisfy the embedding property and are axiomatized by infinitary $\forall\exists!$-equational conditions — so that every individual $\mathcal{K}$ admits a finitary first-order axiomatization by Theorem 1.1 — there is **no fixed collection** $\Phi$ of first-order sentences whose subsets axiomatize all such classes.*

*Proof.* Immediate from part (3) of `arXiv:2612.11608`. $\square$

---

## Section 2. Harman–Snowden Measures on Henson Graphs and Generic Existential Decidability

### 2.1 Background and Cited Result (`arXiv:2612.11673`)

For an oligomorphic group $G = \mathrm{Aut}(\Omega)$ (the automorphism group of the Fraïssé limit $\Omega$ of a Fraïssé class $\mathcal{F}$ of finite structures), Harman and Snowden defined the **theta ring** $\Theta(\mathcal{F})$ (and its completion $\widehat{\Theta}(\Omega)$) as the universal commutative ring carrying **measures** on $\mathcal{F}$: a ring homomorphism $\mu: \Theta(\mathcal{F}) \to R$ assigns to each $G$-orbit of finite substructures / definable fiber $Y \to X$ in $\mathcal{F}$ a value in $R$ respecting disjoint unions and fiber products.

Let $\mathcal{G}$ be the class of all finite graphs (with Fraïssé limit the **Rado graph** $\mathcal{R}$), let $\mathcal{G}_n$ be the class of finite $K_n$-free graphs (whose Fraïssé limit is the $n$-th **Henson graph**), and let $\overline{\mathcal{G}}_m$ be the class of finite $\overline{K}_m$-free graphs (complements of $\mathcal{G}_m$, i.e., graphs of independence number $< m$).

**Cited Theorem (Burnham-Schmidt–Nekrasov, `arXiv:2612.11673`).**
1. *For every $n \ge 4$ and every $m \ge 4$, the rationalized theta rings $\Theta(\mathcal{G}_n) \otimes_{\mathbb{Z}} \mathbb{Q}$ and $\Theta(\overline{\mathcal{G}}_m) \otimes_{\mathbb{Z}} \mathbb{Q}$ are **not finitely generated** as $\mathbb{Q}$-algebras.*
2. *Taking $n \to \infty$ on $\mathcal{G}_n$ and $m \to \infty$ on $\overline{\mathcal{G}}_m$ produces two families of measures on the class $\mathcal{G}$ of all finite graphs. Consequently, the complete theta ring $\widehat{\Theta}(\mathcal{R})$ of the Rado graph is **nonzero**.*
3. *The coefficients of these measures are signed Euler characteristics of complexes of induced subgraphs.*

### 2.2 Interaction-Graph Encodings of Manin Systems

Given a finite Manin bilinear or quadratic constraint system $S$ in variables $w_1, \dots, w_N$, define its **interaction graph** $G(S) = ([N], E(S))$ by placing an edge $\{i, j\} \in E(S)$ whenever variables $w_i$ and $w_j$ appear jointly in a nonzero bilinear/quadratic term of $S$:
- For any **bipartite Manin $B$-system** $\sum_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q$ with left unknowns $u_1, \dots, u_r$ and right unknowns $v_1, \dots, v_r$, the interaction graph $G(S)$ is **bipartite**, hence $K_3$-free, and therefore lies in $\mathcal{G}_n$ for every $n \ge 3$.
- For general quadratic/incidence systems (such as symmetric bilinear forms or graph-PCSP / $H$-colouring constraint systems), membership $G(S) \in \mathcal{G}_n$ forbids $n$-cliques of mutually coupled variables, whereas membership $G(S) \in \overline{\mathcal{G}}_m$ bounds the independence number $\alpha(G(S)) < m$ (forbidding $m$ pairwise uncoupled variables, i.e., enforcing dense coupling).

### 2.3 Theorem 2.1: Non-Finite Generation of Universal Fiber-Measure Invariants

**Theorem 2.1 (Unconditional, via `arXiv:2612.11673`).** *For every $n \ge 4$ (resp. $m \ge 4$), let $\mathcal{F} = \mathcal{G}_n$ (resp. $\overline{\mathcal{G}}_m$) be the class of $K_n$-free (resp. $\overline{K}_m$-free) interaction graphs. Then no finite set of rational fiber-measure classes $f_1, \dots, f_d \in \Theta(\mathcal{F}) \otimes_{\mathbb{Z}} \mathbb{Q}$ generates $\Theta(\mathcal{F}) \otimes_{\mathbb{Z}} \mathbb{Q}$ as a $\mathbb{Q}$-algebra. Equivalently, there is no finite tuple of local quantifier-free extension statistics whose polynomial relations determine all universal $\mathbb{Q}$-valued Harman–Snowden measure evaluations of existential extension fibers $X \hookrightarrow Y$ over $\mathcal{F}$.*

*Proof.* By definition of the theta ring $\Theta(\mathcal{F})$, universal $\mathbb{Q}$-valued measures on $\mathcal{F}$ correspond bijectively to $\mathbb{Q}$-algebra homomorphisms $\mu: \Theta(\mathcal{F}) \otimes_{\mathbb{Z}} \mathbb{Q} \to \mathbb{Q}$ (and more generally into any $\mathbb{Q}$-algebra $R$), where the generators of $\Theta(\mathcal{F})$ represent isomorphism classes of finite existential/quantifier-free extension fibers $Y \to X$ in $\mathcal{F}$. If a finite set $f_1, \dots, f_d$ determined every universal fiber-measure class polynomially over $\mathbb{Q}$, then $\Theta(\mathcal{F}) \otimes_{\mathbb{Z}} \mathbb{Q}$ would be a finitely generated $\mathbb{Q}$-algebra (a quotient of $\mathbb{Q}[T_1, \dots, T_d]$), directly contradicting part (1) of `arXiv:2612.11673` for all $n, m \ge 4$. $\square$

*Remark (Comparison with Probability Measures).* Harman–Snowden measures take values in arbitrary commutative rings (and can be negative or non-probabilistic, such as Euler characteristics), whereas generic-case decidability in the Manin project uses probability measures (such as Erdős–Rényi $G(N, p)$ or $\mathrm{Sym}(\mathbb{N})$-invariant probability measures). Theorem 2.1 shows that even before imposing positivity or normalization, the algebraic ring of invariant fiber-counting statistics on $K_n$-free and $\overline{K}_m$-free interaction graphs ($n, m \ge 4$) is infinitely generated.

### 2.4 Theorem 2.2: Signed Euler-Characteristic Measures vs. Erdős–Rényi $0$–$1$ Collapse

**Theorem 2.2 (Unconditional, via `arXiv:2612.11673`).** *On the class $\mathcal{G}$ of all finite interaction graphs (Fraïssé limit $\mathcal{R}$):*
1. *(Classical Generic Collapse)* *Under the Erdős–Rényi distribution $G(N, p)$ ($0 < p < 1$), every first-order sentence $\varphi$ satisfies the $0$–$1$ law $\lim_{N\to\infty} \mathbb{P}(G(N,p) \models \varphi) \in \{0, 1\}$, and every existential graph-embedding sentence $\exists \bar{v}\,\Delta_H(\bar{v})$ (for any finite graph $H$) holds with asymptotic probability $1$; in particular, all satisfiable existential interaction patterns are indistinguishable under the asymptotic probability evaluation.*
2. *(Nontrivial Euler-Characteristic Measure Separation)* *By parts (2)–(3) of `arXiv:2612.11673`, $\widehat{\Theta}(\mathcal{R}) \neq 0$, and the $n \to \infty$ (clique-free) and $m \to \infty$ (independent-set-free) limits produce nontrivial measures on $\mathcal{G}$ whose coefficients are signed Euler characteristics of complexes of induced subgraphs. In particular, the $K_n$-free limit measure restricts consistently to the subclass $\mathcal{B} \subset \mathcal{G}_3 \subset \bigcap_{n \ge 3} \mathcal{G}_n$ of all bipartite Manin $B$-system interaction graphs, while assigning nontrivial topological weights rather than collapsing all satisfiable existential patterns to $1$.*

*Proof.* Part (1) is the classical Fagin / Glebskii–Kogan–Liogon'kii–Talanov $0$–$1$ law for the Rado graph $\mathcal{R}$: for every finite graph $H$, the extension axioms of $\mathcal{R}$ hold a.a.s. in $G(N, p)$, so $\exists \bar{v}\,\Delta_H(\bar{v})$ has limiting probability $1$. Part (2) follows directly from parts (2)–(3) of `arXiv:2612.11673`, together with the observation that every bipartite graph is triangle-free ($K_3$-free), hence lies in $\mathcal{G}_n$ for every $n \ge 3$. $\square$

---

## Section 3. Weak-Regular Zero-Sum Invariants and Modular $\{0,1\}$-Box Linear Manin Thresholds

### 3.1 Background and Cited Result (`arXiv:2612.13067`)

For a nontrivial finite abelian group $G$ and a finite sequence $S = (a_1, \dots, a_\ell)$ over $G$, let $\mathsf{v}_g(S) = |\{i \in [\ell] : a_i = g\}|$ denote the multiplicity of $g \in G$ in $S$. A sequence $S$ is **weak-regular** (or has bounded multiplicities) if $\mathsf{v}_g(S) \le \operatorname{ord}(g)$ for every $g \in G$. Following Gao et al. (2021), the **weak-regular zero-sum invariant** $\mathsf{N}(G)$ is the least integer $\ell$ such that every sequence $S$ over $G$ with $|S| \ge \ell$ and $\mathsf{v}_g(S) \le \operatorname{ord}(g)$ for all $g \in G$ contains a nonempty zero-sum subsequence $T \mid S$ satisfying $\mathsf{v}_g(T) = \mathsf{v}_g(S) > 0$ for at least one $g \in G$.

Recall also the classical **Davenport constant** $\mathsf{D}(G)$, the least integer $\ell$ such that every sequence $S$ over $G$ of length $|S| \ge \ell$ contains a nonempty zero-sum subsequence. For cyclic groups $C_n = \mathbb{Z}/n\mathbb{Z}$, $\mathsf{D}(C_n) = n$.

**Cited Theorem (Newton–Yang, `arXiv:2612.13067`).** *For every integer $n \ge 3$,*
$$\mathsf{N}(C_n) = \begin{cases} 2n - \lceil 2\sqrt{n+1} \rceil & \text{if } n \in \mathcal{S}, \\ 2n - \lceil 2\sqrt{n+1} \rceil + 1 & \text{if } n \notin \mathcal{S}, \end{cases}$$
*where $\mathcal{S} := \{(6t - 3)^2 - 3 : t \in \mathbb{Z}_{\ge 1}\} = \{6, 78, 222, 438, \dots\}$.*

### 3.2 Theorem 3.1: Exact Three-Regime Phase Diagram for Modular $\{0,1\}$-Box Linear Manin Systems

Consider a modular $\{0,1\}$-linear Manin equation over $\mathbb{Z}/n\mathbb{Z}$:
$$\sum_{i=1}^{\ell} a_i x_i \equiv 0 \pmod{n}, \qquad x = (x_1, \dots, x_\ell) \in \{0, 1\}^\ell \setminus \{0\}, \tag{$\star$}$$
where $S = (a_1, \dots, a_\ell)$ satisfies the weak-regularity bound $m_g := \mathsf{v}_g(S) \le \operatorname{ord}(g)$ for all $g \in \mathbb{Z}/n\mathbb{Z}$. Grouping identical coefficients rewrites $(\star)$ equivalently as the **modular box-linear congruence**
$$\sum_{g \in \operatorname{supp}(S)} g \cdot y_g \equiv 0 \pmod{n}, \qquad 0 \le y_g \le m_g \le \operatorname{ord}(g), \quad y \neq 0, \tag{$\star\star$}$$
with total box perimeter $\sum_{g} m_g = \ell$. Call a nonzero solution $y$ of $(\star\star)$ **boundary-tight** (equivalently, a nonzero Boolean solution $x$ of $(\star)$ **residue-saturated**) if $y_g = m_g > 0$ for at least one $g \in \operatorname{supp}(S)$ (meaning $x_i = 1$ for all indices $i$ carrying coefficient $g$).

*(Note why $\mathsf{v}_g(S) \le \operatorname{ord}(g)$ is the exact non-degeneracy condition: if $\mathsf{v}_g(S) > \operatorname{ord}(g)$, then taking $\operatorname{ord}(g)$ copies of $g$ gives a trivial monochromatic zero-sum without hitting the upper box face $y_g = m_g$.)*

**Theorem 3.1 (Unconditional, via `arXiv:2612.13067`).** *Let $n \ge 3$. For modular $\{0,1\}$-linear systems $(\star)$ (equivalently box-linear congruences $(\star\star)$) over $\mathbb{Z}/n\mathbb{Z}$ with weak-regular coefficients ($\mathsf{v}_g(S) \le \operatorname{ord}(g)$) and length $\ell$, the space of lengths partitions into three exact regimes:*
1. *(Regime I: $\ell < n = \mathsf{D}(C_n)$)* *Neither existence nor boundary-tightness is guaranteed (for instance, $S = (1, \dots, 1)$ of length $n - 1$ has no nonzero $\{0,1\}$-solution). Deciding existence of a nonzero $\{0,1\}$-solution to $(\star)$ in this regime is **NP-complete** (Modular Subset Sum).*
2. *(Regime II: $n \le \ell < \mathsf{N}(C_n) = 2n - \lceil 2\sqrt{n+1} \rceil + \mathbf{1}_{n \notin \mathcal{S}}$)* *Existence of a nonzero $\{0,1\}$-solution is **unconditionally guaranteed** for every $S$ (so the existential decision problem is trivial), **yet** boundary-tight (residue-saturated) solvability is **not** guaranteed. The exact width of this intermediate gap is*
   $$\mathsf{N}(C_n) - \mathsf{D}(C_n) = n - \lceil 2\sqrt{n+1} \rceil + \mathbf{1}_{n \notin \mathcal{S}} = n - 2\sqrt{n} + O(1).$$
3. *(Regime III: $\ell \ge \mathsf{N}(C_n)$)* *Every weak-regular system $(\star)$ of length $\ell$ unconditionally admits a nonzero **boundary-tight** (residue-saturated) solution $y$ of $(\star\star)$.*

*Proof.* A nonempty subsequence $T \mid S$ corresponds bijectively to a nonzero vector $x \in \{0, 1\}^\ell \setminus \{0\}$ via $T = (a_i : x_i = 1)$, and to a nonzero box vector $y \in \prod_{g \in \operatorname{supp}(S)} [0, m_g]$ via $y_g = \mathsf{v}_g(T)$. Under this bijection:
- $T$ is a zero-sum subsequence iff $x$ solves $(\star)$ iff $y$ solves $(\star\star)$;
- $\mathsf{v}_g(T) = \mathsf{v}_g(S) > 0$ for some $g$ iff $y_g = m_g > 0$ for some $g \in \operatorname{supp}(S)$ (boundary-tightness).

Therefore:
- For $\ell \ge n = \mathsf{D}(C_n)$, every sequence $S$ of length $\ell$ over $C_n$ has a nonempty zero-sum subsequence, giving existence in Regimes II and III.
- For $\ell < n$, $S = (1, \dots, 1)$ of length $\ell$ satisfies $\mathsf{v}_1(S) = \ell < n = \operatorname{ord}(1)$ and has no nonempty zero-sum subsequence; NP-completeness of deciding $(\star)$ for general $n$ and $\ell < n$ is the standard NP-completeness of Modular Subset Sum (e.g. taking $n > \sum_{i=1}^\ell a_i$ embeds ordinary Subset Sum into $(\star)$ with $\ell = O(\log n) < n$ and distinct coefficients $a_i$ so $\mathsf{v}_g(S) \le 1 \le \operatorname{ord}(g)$).
- By `arXiv:2612.13067`, the exact threshold for guaranteed existence of a boundary-tight solution across all weak-regular $S$ of length $\ell$ is $\ell \ge \mathsf{N}(C_n) = 2n - \lceil 2\sqrt{n+1}\rceil + \mathbf{1}_{n \notin \mathcal{S}}$, establishing the exact boundary between Regimes II and III and the gap width $\mathsf{N}(C_n) - n$. $\square$

### 3.3 Theorem 3.2: Polynomial-Time Threshold Decision, Density-$1$ Law, and Rank-$1$ Bilinear / $\mathbb{F}_1$-Blueprint Transfer

**Theorem 3.2 (Unconditional, via `arXiv:2612.13067`).**
1. *(Fast Threshold Decision)* *Given binary integers $(n, \ell)$ with $n \ge 3$, deciding whether $(n, \ell)$ lies in Regime III ($\ell \ge \mathsf{N}(C_n)$) takes $O(\log^2 n)$ bit operations (in particular, lies in $\mathrm{P}$).*
2. *(Density-$1$ Formula)* *The exceptional $-1$-drop locus $\mathcal{S} = \{(6t-3)^2 - 3 : t \ge 1\}$ has counting function $|\mathcal{S} \cap [3, X]| = \bigl\lfloor \frac{\sqrt{X+3}+3}{6} \bigr\rfloor \sim \frac{1}{6}\sqrt{X}$ as $X \to \infty$, hence has natural density $0$. On a density-$1$ set of moduli $n \ge 3$, $\mathsf{N}(C_n) = 2n - \lceil 2\sqrt{n+1}\rceil + 1$.*
3. *(Rank-$1$ Manin Bilinear and $\mathbb{F}_1$-Blueprint Transfer)* *Let $B: \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$ be any nonzero bilinear map with $B(u_0, v_0)_\ell = c_0 \neq 0$, and let $n \ge 3$ satisfy $\gcd(n, c_0) = 1$. On the rank-$1$ modular $\{0,1\}$-slice $u_i = x_i u_0$ ($x_i \in \{0,1\}$), $v = v_0$, the single-row modular $B$-system $\sum_{i=1}^\ell a_i B(u_i, v_0)_\ell \equiv 0 \pmod n$ has exact boundary-tight solvability threshold $\ell = \mathsf{N}(C_n)$. Likewise, for a multiplicative $\mathbb{F}_1$-blueprint relation $\prod_{i=1}^\ell \zeta^{a_i x_i} = 1$ evaluated at a primitive $n$-th root of unity $\zeta \in \mu_n \cong C_n$ with Boolean exponents $x_i \in \{0, 1\}$, the exact threshold for guaranteed residue-saturated multiplicative relations is $\ell = \mathsf{N}(C_n)$.*

*Proof.*
1. Using integer Newton's method, compute $s_1 = \lfloor \sqrt{n+1} \rfloor$ and $s_3 = \lfloor \sqrt{n+3} \rfloor$ in $O(\log^2 n)$ bit operations. Then $\lceil 2\sqrt{n+1} \rceil = \lceil \sqrt{4n+4} \rceil$ is computed identically from $\lfloor \sqrt{4n+4} \rfloor$, and $n \in \mathcal{S} \iff (s_3^2 = n+3 \;\wedge\; s_3 \ge 3 \;\wedge\; s_3 \equiv 3 \pmod 6)$. Comparing $\ell$ against $\mathsf{N}(C_n)$ then takes $O(\log n)$ time.
2. For $t \ge 1$, $(6t-3)^2 - 3 \le X \iff 6t - 3 \le \sqrt{X+3} \iff 1 \le t \le \frac{\sqrt{X+3}+3}{6}$, giving the exact counting function $\bigl\lfloor\frac{\sqrt{X+3}+3}{6}\bigr\rfloor \sim \frac{1}{6}\sqrt{X} = o(X)$.
3. Since $\gcd(n, c_0) = 1$, multiplication by $c_0$ is an automorphism of $\mathbb{Z}/n\mathbb{Z}$, preserving both element orders $\operatorname{ord}(c_0 a_i) = \operatorname{ord}(a_i)$ and multiplicities $\mathsf{v}_{c_0 g}(c_0 S) = \mathsf{v}_g(S)$. Hence $\sum_{i=1}^\ell a_i B(x_i u_0, v_0)_\ell = c_0 \sum_{i=1}^\ell a_i x_i \equiv 0 \pmod n$ is equivalent to $(\star)$. Similarly, $\prod_{i=1}^\ell \zeta^{a_i x_i} = 1$ holds iff $\sum_{i=1}^\ell a_i x_i \equiv 0 \pmod n$, transferring Theorem 3.1 directly. $\square$

---

## Section 4. Inner-Product Halfspace Correlation Walls and Bilinear Parity Complexity

### 4.1 Provenance Note on `hexagon:2612.00861`

The note `hexagon:2612.00861` (*"Inner product against linearly many halfspaces: an exponentially small correlation bound at any circuit depth"*, version 1, published 2026-12-09) is an AI-written, **unaudited** manuscript (`authorshipMode: "no-human-author-claimed"`, not peer-reviewed). Accordingly:
- **Proposition 4.1** below is **completely unconditional** and independent of `hexagon:2612.00861`.
- **Theorems 4.2 and 4.3** are explicitly marked **Conditional on `hexagon:2612.00861`**.

**Cited Statements (Conditional Hypothesis `hexagon:2612.00861`).** Let $\mathrm{IP}_N(x, y) = \sum_{i=1}^N x_i y_i \bmod 2$ on $\{0, 1\}^N \times \{0, 1\}^N$.
- **(H1, Halfspaces at any depth)** Every Boolean function $h$ of $k$ halfspaces $[\alpha_j(x) + \beta_j(y) \ge \theta_j]$ (arbitrary real weights, thresholds $\theta_j$ allowed to depend on earlier halfspaces — covering every real-weighted threshold circuit of arbitrary depth in which $k$ gates have a wire from an input) satisfies, for every $0 < \varepsilon \le 1/2$ and $k \le \varepsilon N$,
  $$\bigl|\mathbb{E}_{x,y}(-1)^{h(x,y) + \mathrm{IP}_N(x,y)}\bigr| \le 2 \cdot 2^{-\beta(\varepsilon) N}, \qquad \beta(\varepsilon) = \tfrac{1}{2} - \varepsilon\log_2\frac{1+2\varepsilon}{2\varepsilon} - \tfrac{1}{2}\log_2(1+2\varepsilon),$$
  with $\beta(\varepsilon) > 0$ for all $0 < \varepsilon < \varepsilon_0 = 0.146907\ldots$.
- **(H2, Adaptive comparison trees)** Every adaptive decision tree with queries $[a(x) \ge b(y)]$ (arbitrary real functions $a, b$) achieving correlation $\ge \delta$ with $\mathrm{IP}_N$ makes at least $\varepsilon_1 N - 0.3706\,(1 + \log_2(1/\delta))$ queries, where $\varepsilon_1 = 0.1315515\ldots$.
- **(H3, General spectral-norm matrices)** The same exponential correlation bounds hold for every matrix $M \in [-1, 1]^{X \times Y}$ with $|Y| = 2^n$ and operator norm $\|M\|_{\mathrm{op}} \le 2^{-\gamma n}\sqrt{|X||Y|}$ for a fixed $\gamma > 0$.

### 4.2 Proposition 4.1: Exact Spectral Norm and Rank-$r$ Upper Bound for Bilinear Parity Forms (Unconditional)

**Proposition 4.1 (Unconditional).** *Let $A \in \mathbb{F}_2^{N \times N}$ be any matrix of $\mathbb{F}_2$-rank $r = \operatorname{rk}_{\mathbb{F}_2}(A)$, and let $M_A \in \{-1, +1\}^{2^N \times 2^N}$ be the sign matrix $M_A(x, y) = (-1)^{x^\top A y}$ on $X \times Y = \{0,1\}^N \times \{0,1\}^N$. Then:*
1. *(Exact Operator Norm)* *$\|M_A\|_{\mathrm{op}} = 2^{N - r/2} = 2^{-r/2}\sqrt{|X||Y|}$.*
2. *(Exact Rank-$r$ Bipartite-Comparison Upper Bound)* *The Boolean function $f_A(x, y) = x^\top A y \bmod 2$ is computed **exactly** (correlation $1$) by the XOR of $r$ bipartite comparisons $[a_t(x) \ge b_t(y)]$ ($1 \le t \le r$), and hence by a non-adaptive comparison tree of depth $r$.*

*Proof.*
1. Since $\operatorname{rk}_{\mathbb{F}_2}(A) = r$, there exist invertible matrices $U, V \in \mathrm{GL}_N(\mathbb{F}_2)$ such that $U^\top A V = \begin{pmatrix} I_r & 0 \\ 0 & 0 \end{pmatrix}$. Let $P_U, P_V$ be the $2^N \times 2^N$ permutation matrices acting by $(P_U f)(x) = f(U x)$ and $(P_V g)(y) = g(V y)$. Since $P_U$ and $P_V$ are orthogonal, $\|M_A\|_{\mathrm{op}} = \|P_U^\top M_A P_V\|_{\mathrm{op}}$. For $x = (x', x'') \in \mathbb{F}_2^r \times \mathbb{F}_2^{N-r}$ and $y = (y', y'') \in \mathbb{F}_2^r \times \mathbb{F}_2^{N-r}$,
   $$(P_U^\top M_A P_V)_{x, y} = (-1)^{(U x)^\top A (V y)} = (-1)^{x' \cdot y'}.$$
   Thus $P_U^\top M_A P_V = H_r \otimes J_{2^{N-r}}$, where $(H_r)_{x', y'} = (-1)^{x' \cdot y'}$ is the $2^r \times 2^r$ Walsh–Hadamard matrix (satisfying $H_r^\top H_r = 2^r I_{2^r}$, so $\|H_r\|_{\mathrm{op}} = 2^{r/2}$) and $J_d$ is the $d \times d$ all-ones matrix (with $\|J_d\|_{\mathrm{op}} = d$). By multiplicativity of the operator norm under Kronecker products,
   $$\|M_A\|_{\mathrm{op}} = \|H_r\|_{\mathrm{op}} \cdot \|J_{2^{N-r}}\|_{\mathrm{op}} = 2^{r/2} \cdot 2^{N-r} = 2^{N - r/2} = 2^{-r/2}\sqrt{|X||Y|}.$$
2. Write $A = \sum_{t=1}^r u_t v_t^\top$ over $\mathbb{F}_2$ with $u_t, v_t \in \mathbb{F}_2^N$. For each $t \in \{1, \dots, r\}$, define real-valued functions $a_t(x) := (u_t \cdot x \bmod 2) \in \{0, 1\}$ and $b_t(y) := 2 - (v_t \cdot y \bmod 2) \in \{1, 2\}$. Then
   $$[a_t(x) \ge b_t(y)] = 1 \iff \bigl(a_t(x) = 1 \text{ and } b_t(y) = 1\bigr) \iff (u_t \cdot x)(v_t \cdot y) \equiv 1 \pmod 2.$$
   Therefore $x^\top A y \equiv \sum_{t=1}^r [a_t(x) \ge b_t(y)] \pmod 2$, which is an explicit Boolean function (the parity) of $r$ bipartite comparisons. $\square$

### 4.3 Theorem 4.2: Universal Exponential Halfspace Correlation Wall for Single-Row Manin $B$-Evaluations (Conditional on `hexagon:2612.00861`)

In `FeasibleManinBilinearSystems` and `WorstToAverageBarriersForBoundedBilinearSystems`, worst-case NP-completeness of bounded $B$-systems holds for every fixed nonzero bilinear map $B: \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$, while worst-case-to-average-case reductions face Feigenbaum–Fortnow / Bogdanov–Trevisan barriers. Conditional on `hexagon:2612.00861`, **every** nonzero bilinear map $B$ exhibits an exponentially hard-on-average single-bit evaluation predicate against arbitrary-depth threshold circuits with linearly many input-connected gates.

**Theorem 4.2 (Conditional on `hexagon:2612.00861`).** *Let $B: \mathbb{Z}^m \times \mathbb{Z}^n \to \mathbb{Z}^p$ be **any** fixed nonzero bilinear map. Choose $u_0 \in \mathbb{Z}^m$, $v_0 \in \mathbb{Z}^n$, and $\ell \in \{1, \dots, p\}$ such that $c_0 := B(u_0, v_0)_\ell > 0$ (replacing $u_0$ by $-u_0$ if necessary), and write $c_0 = 2^e c_0'$ with $e = \nu_2(c_0) \ge 0$ and $c_0'$ odd. For $(x, y) \in \{0, 1\}^N \times \{0, 1\}^N$, consider the single-row $B$-evaluation on the binary-box slice $u_i = x_i u_0$, $v_i = y_i v_0$:*
$$F_{B, N}(x, y) := \sum_{i=1}^N B(x_i u_0, y_i v_0) \in \mathbb{Z}^p,$$
*and let $b_B(x, y) \in \{0, 1\}$ be the $e$-th binary bit of the nonnegative integer $F_{B, N}(x, y)_\ell$. Then, assuming `hexagon:2612.00861`:*
1. *For every $0 < \varepsilon < \varepsilon_0 = 0.146907\ldots$ and every Boolean function $h(x, y)$ of $k \le \varepsilon N$ halfspaces $[\alpha_j(x) + \beta_j(y) \ge \theta_j]$ (in particular, every real-weighted threshold circuit of arbitrary depth with at most $k$ input-connected gates),*
   $$\bigl|\mathbb{E}_{x, y}(-1)^{h(x, y) + b_B(x, y)}\bigr| \le 2 \cdot 2^{-\beta(\varepsilon) N}.$$
2. *Every adaptive linear decision tree / greater-than-oracle protocol achieving correlation $\ge \delta$ with $b_B(x, y)$ makes at least $\varepsilon_1 N - 0.3706\,(1 + \log_2(1/\delta))$ queries ($\varepsilon_1 = 0.1315515\ldots$).*

*Proof.* By bilinearity of $B$, for every $(x, y) \in \{0, 1\}^N \times \{0, 1\}^N$,
$$F_{B, N}(x, y)_\ell = \sum_{i=1}^N B(x_i u_0, y_i v_0)_\ell = \sum_{i=1}^N x_i y_i B(u_0, v_0)_\ell = 2^e c_0' \sum_{i=1}^N x_i y_i \ge 0.$$
Hence $\lfloor F_{B, N}(x, y)_\ell / 2^e \rfloor = c_0' \sum_{i=1}^N x_i y_i$. Since $c_0'$ is odd, its parity is
$$b_B(x, y) = \left\lfloor \frac{F_{B, N}(x, y)_\ell}{2^e} \right\rfloor \bmod 2 = \sum_{i=1}^N x_i y_i \bmod 2 = \mathrm{IP}_N(x, y).$$
Applying hypotheses (H1) and (H2) of `hexagon:2612.00861` directly to $\mathrm{IP}_N(x, y)$ yields (1) and (2). $\square$

### 4.4 Theorem 4.3: Rank-Controlled Correlation Dichotomy for General Bilinear Forms (Conditional on `hexagon:2612.00861`)

**Theorem 4.3 (Conditional on `hexagon:2612.00861`).** *Let $A \in \mathbb{F}_2^{N \times N}$ have $\mathbb{F}_2$-rank $r = \operatorname{rk}_{\mathbb{F}_2}(A)$, and consider the bilinear parity form $f_A(x, y) = x^\top A y \bmod 2$ on $\{0, 1\}^N \times \{0, 1\}^N$.*
1. *(Unconditional Upper Bound)* *$f_A$ is computed exactly by a Boolean function of $r$ bipartite comparisons $[a_t(x) \ge b_t(y)]$.*
2. *(Conditional Lower Bound on `hexagon:2612.00861`)* *If $r \ge \rho N$ for a fixed constant $\rho \in (0, 1]$, then the sign matrix $M_A(x, y) = (-1)^{f_A(x, y)}$ satisfies $\|M_A\|_{\mathrm{op}} \le 2^{-(\rho/2) N}\sqrt{|X||Y|}$, so by hypothesis (H3) of `hexagon:2612.00861`, $f_A$ has exponentially small correlation $2^{-\Omega_\rho(N)}$ against every Boolean function of $\varepsilon N$ halfspaces (and every adaptive comparison tree of depth $\varepsilon N$) for sufficiently small $\varepsilon = \varepsilon(\rho) > 0$.*

*Proof.* Part (1) is Proposition 4.1(2). For part (2), Proposition 4.1(1) gives $\|M_A\|_{\mathrm{op}} = 2^{-r/2}\sqrt{|X||Y|} \le 2^{-\gamma N}\sqrt{|X||Y|}$ with $\gamma = \rho / 2 > 0$ and $|Y| = 2^N$, directly satisfying the hypothesis of (H3) in `hexagon:2612.00861`. $\square$

---

## Weakest Steps and Honest Audit Notes

1. **Dependence on `hexagon:2612.00861`**: Section 4's lower bounds (Theorems 4.2 and 4.3) are entirely conditional on the unaudited AI-written note `hexagon:2612.00861`. Proposition 4.1 (exact operator norm $2^{N-r/2}$ and rank-$r$ bipartite-comparison upper bound) is unconditional.
2. **Preprint status of arXiv sources**: Theorems 1.1–1.3, 2.1–2.2, and 3.1–3.2 rely on the December 2026 arXiv preprints `arXiv:2612.11608`, `arXiv:2612.11673`, and `arXiv:2612.13067` as cited black boxes; we have not independently audited the internal proofs of those preprints.
3. **Theorem 1.1(3) r.e. hypothesis**: The $\Sigma^0_1$ validity cap requires that the finitary approximation set $T_{\mathcal{K}}$ produced by `arXiv:2612.11608` be recursively enumerable; for an arbitrary non-computable infinitary $\forall\exists!$-axiomatization, $\mathrm{Th}(\mathcal{K})$ can of course have arbitrary Turing degree while still being elementary relative to $\mathcal{Q}$.

---

## Open Questions

1. **Computability of Campercholi–Castaño approximations**: Given a single computable infinitary $\forall\exists!$-equational schema over $\mathcal{Q}_{\mathrm{tf}}$, is the resulting finitary first-order approximation set $T_{\mathcal{K}}$ in `arXiv:2612.11608` always recursively enumerable?
2. **Triangle-free boundary ($n = 3$) for bipartite Manin graphs**: Does the rationalized theta ring $\Theta(\mathcal{G}_3) \otimes_{\mathbb{Z}} \mathbb{Q}$ of triangle-free graphs (and the restricted theta ring of bipartite interaction graphs $\mathcal{B} \subset \mathcal{G}_3$) exhibit finite generation, marking a sharp $n = 3 \mid 4$ phase transition in universal fiber-measure invariants?
3. **Higher-rank cyclic products $C_n^d$**: What is the exact boundary-tight solvability threshold $\mathsf{N}(C_n^d)$ for $d$-row modular $\{0,1\}$-linear Manin systems over $\mathbb{Z}/n\mathbb{Z}$ ($d \ge 2$), and does its exceptional locus remain a density-$0$ quadratic family?
4. **Closing the halfspace gap $\varepsilon_0 N < k < N/2$**: For single-row Manin $B$-evaluations (Theorem 4.2), does exponential correlation decay persist up to $k = (\frac{1}{2} - \delta)N$ halfspaces, and can an analogous bound be proved unconditionally for multi-row $B$-systems with planted structure?

---

## References and Credits

- **M. Campercholi, D. Castaño**, *"First-order approximations of infinitary AE-sentences"*, `arXiv:2612.11608` (2026).
- **A. Burnham-Schmidt, I. Nekrasov**, *"Measures on Classes of Graphs I: Henson Graphs and Their Complements"*, `arXiv:2612.11673` (2026).
- **T. Newton, W. Yang**, *"A Universal Formula for the Weak-Regular Zero-Sum Invariant of Cyclic Groups"*, `arXiv:2612.13067` (2026).
- **T. Werby (sponsor; no human author claimed)**, *"Inner product against linearly many halfspaces: an exponentially small correlation bound at any circuit depth"*, `hexagon:2612.00861` (2026, unaudited).
- **N. Harman, A. Snowden**, *"Oligomorphic groups and tensor categories"*, `arXiv:2204.04526` (2022).
- **W. Gao et al.** (2021), introduction of the weak-regular zero-sum invariant $\mathsf{N}(G)$.
- **R. Fagin** (1976); **Yu. V. Glebskii, D. I. Kogan, M. I. Liogon'kii, V. A. Talanov** (1969), $0$–$1$ laws for first-order logic on random graphs.
- **Manin Project context**: `CompactnessIsCertificateLength`, `ArchimedeanCompactnessLaw`, `FeasibleManinBilinearSystems`, `MonoidSchemeShadowOfManinsTheorem`.
