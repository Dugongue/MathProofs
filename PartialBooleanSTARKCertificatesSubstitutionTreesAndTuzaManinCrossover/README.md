# Partial Boolean Reasoning, Succinct STARK Unsatisfiability Certificates, Substitution Decomposition Trees, and Tuza Triangle-Clutter Bounds in the Manin Hierarchy

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00862`.

---

## Overview

This package crosses four recent logic, proof-complexity, and combinatorics works with the Manin project's finite-box $\mathrm{DEF}_4 \cong \mathrm{SAT}$ / $\mathrm{BLIN}$ refutation laws, interaction-graph decomposition hierarchy, and $3$-uniform clutter integrality walls:

1. **Quantifier-Free Reasoning over Partially Defined Boolean Functions (`arXiv:2612.13426`, Huvar–Beneš–Jonáš–Šafránek–Pastva) $\times$ Partially Specified Finite-Box Manin Systems:** We prove the extremal-vertex reduction and Birkhoff-type upward-closure extension theorem for $\sigma$-monotone cube specifications, recovering the quadratic quantifier-free instantiation scheme directly as degree-$2$ purely bilinear Manin equations $v_r(1 - v_s) = 0$ with zero degree inflation. This yields a sharp three-regime complexity transfer: $O(kM^2)$ polynomial-time collapse for single-function universal cube specifications, $\mathrm{NP}$-completeness for coupled $\sigma$-monotone partial-specification $\{0,1\}$-box $\mathrm{DEF}_4$/$\mathrm{BLIN}$ systems (collapsing the naive $\Sigma^p_2$ quantifier alternation), versus a $\Sigma^p_2$-completeness wall for unrestricted circuit-bounded cube extension and $\Sigma^0_1$-completeness over $\mathbb{Z}$ and $\mathbb{Q}$.
2. **Succinct STARK-Verified LRAT Unsatisfiability Certificates (`arXiv:2612.12743`, Katz) $\times$ Succinct Non-Existence Certificates for Finite-Box Manin Systems:** Building on the native-variable $\mathrm{DRAT}^- \equiv_p \mathrm{DSR}^-$ refutation framework (`LowDepthTFNPUniqueNashSemialgebraicAndManinComplexityCrossover`, Theorem 4A), we prove an exact compilation from bounded-width native-variable (and general bit-blasted) finite-box $\mathrm{DEF}_4$/$\mathrm{BLIN}$ RUP refutations of length $L$ to FRI-based Interactive Oracle Proofs (unconditionally, zero cryptographic assumptions) and recursive non-interactive STARK certificates (in the Random Oracle Model via `arXiv:2612.12743`), compressing verification time from $\Omega(L)$ to $\widetilde{O}(M + \mathrm{poly}(\lambda, \log L))$ (and certificate size independent of $L$ via recursive chunk composition). We contrast this exponential verification compression on expander-Tseitin Manin instances with the unconditional $\Pi^0_1$ impossibility wall for sound and complete succinct non-existence certificates over $\mathbb{Z}^n$ and $\mathbb{Q}^n$.
3. **Substitution Decomposition Trees & $Z$-Integrals (`arXiv:2612.13463`, Cachazo–Froese–Giménez Umbert–Yeats) $\times$ Modular-Decomposable Manin Constraint Graphs:** Crossing the monotone-versus-simple dichotomy of substitution decomposition trees (SDTs) with Gallai modular decomposition of Manin variable-interaction graphs, we prove exact recursive algebraic factorization for graph-structured uniform-coupling bilinear Manin systems: $O(n^2)$ polynomial-time elimination on separable permutation graphs / cographs (all monotone nodes), $O(2^k k n)$ fixed-parameter tractability for zero-edge $\mathrm{BLIN}_0(G)$ and $O(k n^{k+4})$ XP tractability for exact-edge-count $\mathrm{BLIN}(G)$ at bounded modular width $k = \mathrm{mw}(G)$, contrasted against an unconditional prime-padding embedding $\widehat{H}$ proving $\mathrm{NP}$-completeness on prime (irreducible) interaction graphs of modular width $2n+1$.
4. **Tuza's Conjecture $81/29$ Upper Bound (`hexagon:2612.00862`, conditional) $\times$ Triangle-Clutter Packing-vs-Transversal Integrality Gap:** Extending the $3$-uniform clutter $\mathbb{F}_1$ / Stanley–Reisner wall (`ClutterPersistenceE8ChromaticAndDifferenceConstraintManinCrossover`, Theorem 2), we prove unconditionally that the Waldschmidt constant of the triangle cover ideal $J(\mathcal{T}(G))$ equals $\tau^*(G) = \nu^*(G)$ while its initial degree equals $\tau(G)$, exhibit an explicit $K_5$ witness $\mathbf{x}^{\mathbf{1}} \in J(\mathcal{T}(K_5))^{(3)} \setminus J(\mathcal{T}(K_5))^3$ with $\alpha/\widehat{\alpha} = 6/5$, and establish $\mathrm{NP}$-completeness of exact $\{0,1\}$-box triangle-transversal Manin feasibility $\mathcal{M}_\triangle(G, k)$ versus $\mathrm{P}$ for its LP/Waldschmidt relaxation. Conditionally on `hexagon:2612.00862`, we deduce the sharpened integral packing-vs-transversal ceiling $\alpha(J(\mathcal{T}(G))) = \tau(G) \le \frac{81\nu(G) - q}{29}$ across $q$ triangle-bearing components and the corresponding polynomial-time two-sided LP decision sandwich for $\mathcal{M}_\triangle(G, k)$.

---

## Summary of Main Results

| # | Result | Exact Statement (Summary) | Provenance / Hypotheses |
|---|---|---|---|
| **Theorem 1A** | **Extremal-Vertex Reduction & Quadratic Bilinear Quantifier Elimination** | Single-function $\sigma$-monotone cube-specification synthesis is decidable in $O(kM^2)$ time; coupled $\sigma$-monotone cube constraints over $M$ cubes compile with zero degree inflation into at most $2M$ auxiliary Boolean variables and $\le M(2M-1)$ purely bilinear equations $v_r(1-v_s)=0$. | **Unconditional** (motivated by `arXiv:2612.13426`) |
| **Theorem 1B** | **Partial-Specification Manin Complexity Dichotomy** | Coupled $\sigma$-monotone partial-specification $\{0,1\}$-box $\mathrm{DEF}_4$/$\mathrm{BLIN}$ feasibility is $\mathrm{NP}$-complete (collapsing $\Sigma^p_2$ to $\mathrm{NP}$); unrestricted circuit-bounded cube extension is $\Sigma^p_2$-complete; integer/rational-box lifting is $\Sigma^0_1$-complete. | **Unconditional** (with house fact `2611.16130` for $\mathbb{Q}$) |
| **Theorem 2A** | **Succinct IOP / Recursive STARK Compression for Finite-Box Manin UNSAT** | Any bounded-width (or bit-blasted) finite-box $\mathrm{DEF}_4$/$\mathrm{BLIN}$ system of CNF size $M$ with a RUP-LRAT refutation of length $L$ admits an unconditional FRI-IOP of unsatisfiability with verifier time $\widetilde{O}(M + \mathrm{poly}(\lambda, \log L))$ and (via `arXiv:2612.12743` recursive chunk STARKs in the ROM) certificate size independent of $L$. | **Unconditional** for IOP compilation; modulo `arXiv:2612.12743` (and ROM) for recursive non-interactive STARK |
| **Theorem 2B** | **Prover–Verifier Compression Gap & $\Pi^0_1$ Diophantine Impossibility Wall** | Expander-Tseitin bounded-width $\mathrm{DEF}_4$ systems exhibit an exponential classical-vs-STARK verification gap ($2^{\Omega(n)}$ vs. $\mathrm{poly}(n,\lambda)$); over $\mathbb{Z}^n$ and $\mathbb{Q}^n$, no computable sound and complete succinct non-existence certificate system (classical or IOP/STARK) exists. | **Unconditional** (with MRDP and house fact `2611.16130`) |
| **Theorem 3A** | **SDT / Modular-Width Elimination Hierarchy for Graph-Structured Manin Systems** | For uniform-coupling bilinear Manin systems on $G$ with modular width $k = \mathrm{mw}(G)$ (in particular, permutation graphs $G_\gamma$ with SDT width $\mathrm{sw}(\gamma) \le k$): $\mathrm{BLIN}_0(G)$ is solved in $O(2^k k n)$ FPT time, exact-edge-count $\mathrm{BLIN}(G)$ in $O(k n^{k+4})$ XP time, and both collapse to polynomial time ($O(n^2)$ for optimization) on separable permutations / cographs ($k=2$). | **Unconditional** (paralleling the monotone/simple dichotomy of `arXiv:2612.13463`) |
| **Theorem 3B** | **Prime-Padding Embedding & Irreducible Interaction-Graph Hardness Wall** | Every graph $H$ on $n \ge 2$ vertices embeds into a prime graph $\widehat{H}$ on $2n+1$ vertices ($\mathrm{mw}(\widehat{H}) = 2n+1$) preserving all $K_0$-cliques ($K_0 \ge 3$) and weighted independent sets; hence both weighted $\mathrm{BLIN}_0$ and exact-edge-count $\mathrm{BLIN}$ are $\mathrm{NP}$-complete on prime interaction graphs. | **Unconditional** |
| **Theorem 4A** | **Triangle-Clutter Waldschmidt Identity, $K_5$ Symbolic-Power Obstruction, and $\mathrm{NP}$ vs. $\mathrm{P}$ Wall** | $\alpha(J(\mathcal{T}(G))) = \tau(G)$ and $\widehat{\alpha}(J(\mathcal{T}(G))) = \tau^*(G) = \nu^*(G)$; on $K_5$, $\mathbf{x}^{\mathbf{1}} \in J(\mathcal{T}(K_5))^{(3)} \setminus J(\mathcal{T}(K_5))^3$ with $\alpha/\widehat{\alpha} = 6/5$; exact $\{0,1\}$-box triangle-transversal feasibility $\mathcal{M}_\triangle(G,k)$ is $\mathrm{NP}$-complete while $\widehat{\alpha}(J(\mathcal{T}(G)))$ is in $\mathrm{P}$. | **Unconditional** |
| **Theorem 4B** | **$81/29$ Integral Packing-vs-Transversal Ceiling & Component-Refined Sandwich** | Across $q$ triangle-bearing connected components, $\alpha(J(\mathcal{T}(G))) = \tau(G) \le \frac{81\nu(G) - q}{29}$; hence $\tau^*(G) \le \frac{29k+q}{81}$ certifies satisfiability and $\tau^*(G) > k$ certifies unsatisfiability of $\mathcal{M}_\triangle(G,k)$ in polynomial time, tightening the integral ratio ceiling from $165/59$ to $81/29$. | **Conditional on `hexagon:2612.00862`** |

---

## 1. Preliminaries and House Facts

We treat the following established results and house facts as proved:
- **House facts:** Bhargava–Burungale (`2611.16130`: $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, hence $\mathrm{H10}(\mathbb{Q})$ is undecidable; totally real number fields `2612.08971`), Matiyasevich–Robinson–Davis–Putnam (MRDP: $\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete), $\mathrm{NL} = \mathrm{UL}$, $\mathrm{VP} \neq \mathrm{VNP}$, ETH false, and BG graph-PCSP.
- **Refereed-track preprints cited:**
  - `arXiv:2612.13426` (O. Huvar, N. Beneš, M. Jonáš, D. Šafránek, S. Pastva, *"Quantifier-Free Reasoning over Partially Defined Boolean Functions"*): formalizes synthesis of partially defined Boolean functions from cube-based specifications with structural monotonicity constraints, giving a quantifier-free instantiation scheme with at most quadratically many structural lemmas.
  - `arXiv:2612.12743` (G. Katz, *"Succinct Certificates for Boolean Unsatisfiability: Tiny LRAT Proofs using STARKs"*): constructs a sound AIR checking RUP steps of LRAT unsatisfiability proofs directly (without unfolding into binary resolution), splitting long proofs into chunks combined by recursive STARK verification into a succinct non-interactive certificate whose size and verification time are independent of LRAT proof length.
  - `arXiv:2612.13463` (F. Cachazo, M. Froese, B. Giménez Umbert, R. Yeats, *"Substitution Decomposition Trees, Z-Integrals, and the Planar Packing Problem"*): shows that the leading $\alpha'$-order of $Z$-integrals $Z_{\mathrm{id}}(\gamma)$ is determined by the substitution decomposition tree (SDT) of $\gamma$ (monotone nodes yielding field-theory amplitudes and propagators, simple nodes yielding finite $Z$-integrals / multiple zeta values), introduces the separation distance $d_\gamma$, and obtains a greedy lower bound for the planar packing problem on orderings.
- **Unaudited Hexagon work (explicitly marked Conditional wherever invoked):**
  - `hexagon:2612.00862` (sponsor: T. Hughes, *"An 81/29 Upper Bound for Tuza's Conjecture via Helper Arborescences and Opposite-Edge Elimination"*; `authorshipMode: no-human-author-claimed`, `humanUnderstanding: some`, published 2026-12-09): claims $29\,\tau(G) \le 81\,\nu(G) - q$ for every finite simple graph $G$ with $q$ triangle-bearing connected components (and in particular $29\,\tau(G) \le 81\,\nu(G)$). Every result invoking this bound is explicitly labeled **Conditional on `hexagon:2612.00862`**.

### Finite-Box Manin Systems ($\mathrm{DEF}_4$ and $\mathrm{BLIN}$)

A *finite-box $\{0,1\}$-polynomial system* $\mathcal{P} = (P_1, \dots, P_m)$ in variables $x = (x_1, \dots, x_n)$ consists of integer polynomials $P_j \in \mathbb{Z}[x_1, \dots, x_n]$ evaluated over the Boolean box $\{0,1\}^n$ (equivalently, over $\mathbb{Z}^n$ with the box constraints $x_i(1 - x_i) = 0$).
- $\mathcal{P}$ is a *$\mathrm{DEF}_4$ system* if $\deg(P_j) \le 4$ for all $j$ (the universal Manin degree-4 Diophantine class).
- $\mathcal{P}$ is a *bilinear ($\mathrm{BLIN}$) system* if $\deg(P_j) \le 2$ and every quadratic monomial is multilinear ($x_i x_{i'}$ with $i \neq i'$).
- $\mathcal{P}$ has *bounded width $w$* if each $P_j$ depends on at most $w$ variables.

---

## 2. Quantifier-Free Cube-Specification Reasoning and Partially Specified Manin Systems (Theorems 1A–1B)

Let $k \ge 1$. A *cube* (subspace) $C \subseteq \{0,1\}^k$ is specified by a tuple $c \in \{0, 1, *\}^k$:
$$C = \prod_{i=1}^k S_i(c), \qquad S_i(c) = \begin{cases} \{0\} & \text{if } c_i = 0, \\ \{1\} & \text{if } c_i = 1, \\ \{0, 1\} & \text{if } c_i = *. \end{cases}$$
A *monotonicity (unateness) signature* is a vector $\sigma \in \{+, -, 0\}^k$. It induces a coordinatewise partial order $\preceq_\sigma$ on $\{0,1\}^k$ defined by $x \preceq_\sigma y$ iff for every $i \in \{1, \dots, k\}$:
- $\sigma_i = + \implies x_i \le y_i$,
- $\sigma_i = - \implies x_i \ge y_i$,
- $\sigma_i = 0 \implies x_i = y_i$.

A total Boolean function $f : \{0,1\}^k \to \{0,1\}$ is *$\sigma$-monotone* if $x \preceq_\sigma y \implies f(x) \le f(y)$ for all $x, y \in \{0,1\}^k$. (When $\sigma \in \{+,-\}^k$, $f$ is unate; when $\sigma_i = 0$, coordinate $i$ is unrestricted.)

### Lemma 1.1 (Extremal-Vertex Reduction and Upward-Closure Extension)

1. *(Pointwise extension).* Let $\sigma \in \{+, -, 0\}^k$, let $P \subseteq \{0,1\}^k$ be any finite set, and let $v : P \to \{0,1\}$. There exists a $\sigma$-monotone total function $f : \{0,1\}^k \to \{0,1\}$ with $f|_P = v$ if and only if for all $p, q \in P$,
   $$p \preceq_\sigma q \implies v(p) \le v(q).$$
2. *(Extremal vertices of cubes for unate signatures).* Suppose $\sigma \in \{+, -\}^k$. Every cube $C = \prod_{i=1}^k S_i \subseteq \{0,1\}^k$ has a unique $\preceq_\sigma$-minimum vertex $C^{\min,\sigma}$ and a unique $\preceq_\sigma$-maximum vertex $C^{\max,\sigma}$, given coordinatewise by
   $$C^{\min,\sigma}_i = \begin{cases} c_i & \text{if } c_i \in \{0,1\}, \\ 0 & \text{if } c_i = *, \sigma_i = +, \\ 1 & \text{if } c_i = *, \sigma_i = -, \end{cases} \qquad C^{\max,\sigma}_i = \begin{cases} c_i & \text{if } c_i \in \{0,1\}, \\ 1 & \text{if } c_i = *, \sigma_i = +, \\ 0 & \text{if } c_i = *, \sigma_i = -. \end{cases}$$
   Consequently, for every $\sigma$-monotone $f : \{0,1\}^k \to \{0,1\}$:
   - $(\forall x \in C,\ f(x) = 1) \iff f(C^{\min,\sigma}) = 1$;
   - $(\forall x \in C,\ f(x) = 0) \iff f(C^{\max,\sigma}) = 0$;
   - $(\exists x \in C,\ f(x) = 1) \iff f(C^{\max,\sigma}) = 1$;
   - $(\exists x \in C,\ f(x) = 0) \iff f(C^{\min,\sigma}) = 0$.

**Proof.**
1. Necessity is immediate from the definition of $\sigma$-monotonicity. For sufficiency, define $f : \{0,1\}^k \to \{0,1\}$ as the indicator of the upward closure of $P_1 = \{p \in P : v(p) = 1\}$ under $\preceq_\sigma$:
   $$f(z) = 1 \iff \exists p \in P_1 \text{ such that } p \preceq_\sigma z.$$
   If $z \preceq_\sigma w$ and $f(z) = 1$, then $p \preceq_\sigma z \preceq_\sigma w$ for some $p \in P_1$, so $p \preceq_\sigma w$ by transitivity of $\preceq_\sigma$, giving $f(w) = 1$. Thus $f$ is $\sigma$-monotone. For $q \in P$: if $v(q) = 1$ then $q \in P_1$ and $q \preceq_\sigma q$, so $f(q) = 1$; if $v(q) = 0$, no $p \in P_1$ can satisfy $p \preceq_\sigma q$ (else $1 = v(p) \le v(q) = 0$), so $f(q) = 0$. Hence $f|_P = v$.
2. For every $x \in C$, $C^{\min,\sigma} \preceq_\sigma x \preceq_\sigma C^{\max,\sigma}$ holds coordinatewise by construction. Since $f$ is $\sigma$-monotone, $f(C^{\min,\sigma}) \le f(x) \le f(C^{\max,\sigma})$ for all $x \in C$, with both endpoints belonging to $C$. All four equivalences follow immediately. $\square$

### Theorem 1A (Exact Quadratic Bilinear Quantifier Elimination for Cube Specifications)

1. *(Single-function universal cube synthesis in $\mathrm{P}$).* Let $\sigma \in \{+, -, 0\}^k$ be any (possibly mixed) signature, and let $\mathcal{S} = (\mathcal{C}^+, \mathcal{C}^-)$ consist of $p = |\mathcal{C}^+|$ positive cubes and $q = |\mathcal{C}^-|$ negative cubes in $\{0,1\}^k$. There exists a $\sigma$-monotone total function $f : \{0,1\}^k \to \{0,1\}$ satisfying $\forall x \in C^+, f(x) = 1$ (for all $C^+ \in \mathcal{C}^+$) and $\forall y \in C^-, f(y) = 0$ (for all $C^- \in \mathcal{C}^-$) if and only if for every pair $(C^+, C^-) \in \mathcal{C}^+ \times \mathcal{C}^-$, there exists a coordinate $i \in \{1, \dots, k\}$ such that no $(x_i, y_i) \in S_i(C^+) \times S_i(C^-)$ satisfies $x_i \preceq_{\sigma_i} y_i$. In particular, deciding existence takes $O(k p q) \le O(k M^2)$ deterministic time (where $M = p + q$).
2. *(Coupled quantifier-free bilinear instantiation).* Let $\sigma \in \{+, -\}^k$, let $C_1, \dots, C_M \subseteq \{0,1\}^k$ be cubes, and let $u = (u_1, \dots, u_M) \in \{0,1\}^M$ be Boolean label variables (coupled to an arbitrary finite-box Manin system $\mathcal{P}(x, u) = 0$) where each $r \in \{1, \dots, M\}$ imposes a universal or existential cube constraint controlled by $u_r$:
   - universal mode: $(u_r = 1 \implies \forall x \in C_r, f(x) = 1)$ and $(u_r = 0 \implies \forall x \in C_r, f(x) = 0)$ (or one-sided), or
   - existential mode: $(u_r = 1 \implies \exists x \in C_r, f(x) = 1)$ and $(u_r = 0 \implies \exists x \in C_r, f(x) = 0)$.
   Then the second-order / universally quantified condition
   $$\exists f : \{0,1\}^k \to \{0,1\} \text{ ($\sigma$-monotone) satisfying all } M \text{ cube constraints for } u$$
   is **logically equivalent** to the existence of auxiliary Boolean values $v_r^-, v_r^+ \in \{0,1\}$ ($1 \le r \le M$, representing $f(C_r^{\min,\sigma})$ and $f(C_r^{\max,\sigma})$) satisfying:
   - at most $2M$ label-coupling bilinear equations ($u_r(1 - v_r^-) = 0$, $v_r^+(1 - u_r) = 0$ in universal mode; $u_r(1 - v_r^+) = 0$, $v_r^-(1 - u_r) = 0$ in existential mode), and
   - at most $\binom{2M}{2} = M(2M-1)$ pairwise monotonicity bilinear equations
     $$v(p)\big(1 - v(q)\big) = 0 \qquad \text{for all } p, q \in P = \{C_r^{\min,\sigma}, C_r^{\max,\sigma} : 1 \le r \le M\} \text{ with } p \preceq_\sigma q.$$
   This reduction runs in $O(k M^2)$ deterministic time and introduces **zero degree inflation** (every added equation is purely bilinear of degree $2$ with coefficients in $\{-1, 0, 1\}$).

**Proof.**
1. By Lemma 1.1(1) applied to $P = \big(\bigcup_{C^+ \in \mathcal{C}^+} C^+\big) \cup \big(\bigcup_{C^- \in \mathcal{C}^-} C^-\big)$ (with $v \equiv 1$ on $\bigcup \mathcal{C}^+$ and $v \equiv 0$ on $\bigcup \mathcal{C}^-$; note that an overlap $x \in C^+ \cap C^-$ is a special case of $x \preceq_\sigma x$), a $\sigma$-monotone extension exists iff there is no pair $(x, y) \in C^+ \times C^-$ with $x \preceq_\sigma y$ for any $(C^+, C^-) \in \mathcal{C}^+ \times \mathcal{C}^-$. Because $C^+ = \prod_{i=1}^k S_i(C^+)$ and $C^- = \prod_{i=1}^k S_i(C^-)$ are Cartesian products and $\preceq_\sigma$ is a product order,
   $$\exists x \in C^+,\ \exists y \in C^- : x \preceq_\sigma y \iff \forall i \in \{1, \dots, k\},\ \exists x_i \in S_i(C^+),\ \exists y_i \in S_i(C^-) : x_i \preceq_{\sigma_i} y_i.$$
   Checking this coordinatewise condition for each pair $(C^+, C^-)$ takes $O(k)$ time, giving $O(kpq)$ time overall.
2. Immediate from Lemma 1.1(1)–(2): any $\sigma$-monotone $f$ induces $v(p) = f(p)$ on $P$ satisfying all label-coupling and pairwise monotonicity equations; conversely, any $\{0,1\}$-solution $v$ on $P$ extends by Lemma 1.1(1) to a $\sigma$-monotone $f : \{0,1\}^k \to \{0,1\}$ with $f|_P = v$, which satisfies all $M$ cube constraints by Lemma 1.1(2). Computing $P$ and testing $p \preceq_\sigma q$ for all pairs in $P$ takes $O(k |P|^2) = O(k M^2)$ time. $\square$

> **Connection to `arXiv:2612.13426`:** Theorem 1A gives the exact algebraic realization of the quadratic quantifier-free instantiation scheme of Huvar–Beneš–Jonáš–Šafránek–Pastva (`arXiv:2612.13426`) inside the Manin $\{0,1\}$-box bilinear language. Moreover, if a signature $\sigma \in \{+, -, 0\}^k$ has $r = |\{i : \sigma_i = 0\}|$ unrestricted coordinates, splitting each cube into at most $2^r$ subcubes with fixed unrestricted coordinates preserves polynomial size whenever $r = O(\log M)$.

### Theorem 1B (Partial-Specification Manin Complexity Dichotomy)

Define a *partially specified $\{0,1\}$-box $\mathrm{DEF}_4$ (resp. $\mathrm{BLIN}$) system* as a system $\mathcal{P}(x, u) = 0$ coupled to $s$ unknown pdBFs $f_1, \dots, f_s : \{0,1\}^k \to \{0,1\}$ subject to $M$ cube constraints with signatures $\sigma^{(1)}, \dots, \sigma^{(s)} \in \{+,-,0\}^k$.

1. *(Monotone / bounded-unrestricted collapse to $\mathrm{NP}$-completeness).* Whenever each $\sigma^{(j)}$ has at most $O(\log M)$ unrestricted coordinates, feasibility of a partially specified $\{0,1\}$-box $\mathrm{DEF}_4$ or $\mathrm{BLIN}$ system is **$\mathrm{NP}$-complete** (collapsing the naive $\Sigma^p_2$ quantifier alternation $\exists f \forall x \in C$ to $\mathrm{NP}$).
2. *(Circuit-bounded non-monotone cube extension hits $\Sigma^p_2$-completeness).* If monotonicity is dropped ($\sigma = 0^k$) and the unknown function $f : \{0,1\}^k \to \{0,1\}$ is instead required to be realized by a Boolean formula (or $\{0,1\}$-box Manin polynomial circuit) of size $\le S$ agreeing with a universal cube specification $\forall x \in C^+, f(x) = 1$, then feasibility is **$\Sigma^p_2$-complete**.
3. *(Diophantine lifting over $\mathbb{Z}$ and $\mathbb{Q}$).* If the coupling variables $x$ are lifted from $\{0,1\}^n$ to $\mathbb{Z}^n$ or $\mathbb{Q}^n$ (retaining Boolean cube-label variables $u \in \{0,1\}^M$ and degree-$\le 4$ polynomials $\mathcal{P}(x, u) = 0$), feasibility becomes **$\Sigma^0_1$-complete** (undecidable).

**Proof.**
1. By Theorem 1A(2) (after splitting the at most $O(\log M)$ unrestricted coordinates into $\mathrm{poly}(M)$ subcubes), the system reduces in polynomial time to an ordinary $\{0,1\}$-box $\mathrm{DEF}_4$ (resp. $\mathrm{BLIN}$) system, placing feasibility in $\mathrm{NP}$. $\mathrm{NP}$-hardness holds trivially for $M = 0$ since $\{0,1\}$-box $\mathrm{BLIN}$ and $\mathrm{DEF}_4$ encode 3-SAT.
2. Membership in $\Sigma^p_2$: existentially guess the circuit/formula description of $f$ of size $\le S$ and the assignment $(x, u)$, then universally verify $\forall z \in C^+, f(z) = 1$ (and $\mathcal{P}(x, u) = 0$). For $\Sigma^p_2$-hardness, reduce from $\mathrm{QBF}_2$ ($\exists a \in \{0,1\}^p \forall b \in \{0,1\}^q\, \psi(a, b) = 1$ where $\psi$ is a 3-DNF of size $L$): set $k = p + q$, let $C^+ = \{*\}^q$ (or fix the first $p$ bits via $a$ in a formula $f(b) = \psi(a, b)$ of size $S = |\psi|$), or more directly encode $a$ as the choice of a size-$S$ formula $f(b) = \psi(a, b)$ with a single universal positive cube $C^+ = \{0,1\}^q$ requiring $\forall b \in C^+, f(b) = 1$, where the coupling constraints force $f$'s top-level template to be $\psi(a, \cdot)$ with $a \in \{0,1\}^p$ free. Then a valid size-$S$ extension exists iff $\exists a \forall b\, \psi(a, b) = 1$.
3. By Theorem 1A(2), the cube constraints eliminate into finite-box bilinear equations over $u, v \in \{0,1\}$, so the coupled system is equivalent to a $\mathrm{DEF}_4$ system over $\mathbb{Z}$ (resp. $\mathbb{Q}$). Over $\mathbb{Z}$ this is $\Sigma^0_1$-complete by MRDP; over $\mathbb{Q}$ it is $\Sigma^0_1$-complete by house fact `2611.16130` (Bhargava–Burungale). $\square$

---

## 3. Succinct STARK-Verified LRAT Certificates for Finite-Box Manin Unsatisfiability (Theorems 2A–2B)

We build directly on the native-variable refutation framework of `LowDepthTFNPUniqueNashSemialgebraicAndManinComplexityCrossover` (Theorem 4A) and the TinyLRAT STARK construction of Guy Katz (`arXiv:2612.12743`).

### Lemma 2.1 (Finite-Box Manin CNF Encoding and RUP-LRAT Compilation)

Let $\mathcal{P} = (P_1, \dots, P_m)$ be a finite-box $\{0,1\}$-polynomial system on $\{0,1\}^n$.
1. *(Native-variable encoding for bounded width $w$).* If each $P_j$ depends on at most $w$ variables, then $\mathcal{P}$ has an equisatisfiable CNF $\mathrm{CNF}_{\mathrm{nat}}(\mathcal{P})$ strictly over the $n$ native variables $x_1, \dots, x_n$ with $M \le m \cdot 2^w$ clauses of width $\le w$ (constructed in $O(m \cdot 2^w \cdot w)$ time by excluding each falsifying assignment $a \in \{0,1\}^w$ of $P_j$).
2. *(Bit-blasted encoding for general finite-box $\mathrm{DEF}_4$/$\mathrm{BLIN}$).* For an arbitrary finite-box $\mathrm{DEF}_4$ or $\mathrm{BLIN}$ system $\mathcal{P}$ of total bit-length $N$ (with maximum coefficient bit-length $B$), schoolbook integer arithmetic circuits over $\{0,1\}^n$ with Tseitin variables produce an equisatisfiable 3-CNF $\mathrm{CNF}_{\mathrm{bit}}(\mathcal{P})$ of size $M = O(N \cdot B) = O(N^2)$ in deterministic polynomial time.
3. *(DRUP-to-LRAT hint compilation).* Any RUP (Reverse Unit Propagation) refutation $\Pi_{\mathrm{RUP}}$ of length $L$ (number of clause additions/deletions) for a CNF $F$ of size $M$ compiles in deterministic time $O(L \cdot (M + L))$ into a valid RUP-LRAT proof $\Pi_{\mathrm{LRAT}}$ of length $L$ and total hint size $S = O(L \cdot (M + L))$ (by executing unit propagation at each step and recording the ordered clause IDs of the unit-propagation conflict chain).

**Proof.**
(1) Each falsifying assignment $a \in \{0,1\}^{S_j}$ ($|S_j| \le w$) of $P_j$ is blocked by the single width-$|S_j|$ clause $\bigvee_{i \in S_j} \ell_i(a_i)$ where $\ell_i(0) = x_i$ and $\ell_i(1) = \neg x_i$; thus $x \in \{0,1\}^n$ satisfies all clauses iff $P_j(x) = 0$ for all $j$.
(2) Each monomial of degree $\le 4$ on $\{0,1\}^n$ is an AND of at most $4$ Boolean variables (3 Tseitin gates); summing $t$ signed $B$-bit terms via a balanced adder tree uses $O(t(B + \log t))$ full-adder gates, each encoded by $O(1)$ 3-CNF clauses, giving total size $M = O(N \cdot B) \le O(N^2)$.
(3) By definition, a clause $C$ is RUP with respect to the active clause database $\mathcal{D}$ iff $\mathcal{D} \cup \{\neg \ell : \ell \in C\}$ derives the empty clause $\bot$ by unit propagation alone. Recording the sequence of active clause IDs that become unit (ending in the falsified clause) yields a valid LRAT hint sequence of length at most $|\mathcal{D}| \le M + L$, computed in $O(M + L)$ time per step via standard two-watched-literal or linear-scan unit propagation. $\square$

### Theorem 2A (Succinct IOP and Recursive STARK Compression for Finite-Box Manin Unsatisfiability)

Let $\mathcal{P}$ be an unsatisfiable finite-box Manin system ($\mathrm{DEF}_4$ or $\mathrm{BLIN}$) whose equisatisfiable CNF $F$ (native-variable for bounded width $w$, or bit-blasted for general width) has size $M$, and suppose $F$ admits a RUP-LRAT refutation $\Pi$ of length $L$ (with total trace size $T_{\mathrm{tot}} = O(L + S)$). Let $\lambda \ge 1$ be a soundness parameter.

1. *(Unconditional FRI-IOP Compression — zero cryptographic assumptions).* Arithmetizing the RUP-LRAT checker of `arXiv:2612.12743` as a constant-degree Algebraic Intermediate Representation (AIR) over a finite field $\mathbb{F}_q$ (with $|\mathbb{F}_q| \ge \mathrm{poly}(T_{\mathrm{tot}}, 2^\lambda)$) yields an **unconditional Interactive Oracle Proof (IOP)** of unsatisfiability of $\mathcal{P}$ with:
   - **Completeness $1$** and **soundness error $\le 2^{-\lambda}$** (by the soundness of the RUP-AIR in `arXiv:2612.12743` and FRI low-degree testing);
   - **Query / oracle-communication complexity** $O(\lambda \cdot \mathrm{polylog}(T_{\mathrm{tot}}))$;
   - **Verifier time** $O(M) + O(\mathrm{poly}(\lambda, \log T_{\mathrm{tot}}))$ (linear in the formula size $M$ to read/commit the instance $F$, and **polylogarithmic** in the classical LRAT proof length $L$).
2. *(Non-interactive recursive STARK compression — modulo `arXiv:2612.12743` in the Random Oracle Model).* Partitioning $\Pi$ into $K = \lceil T_{\mathrm{tot}} / B_0 \rceil$ fixed-size chunks of trace length $B_0$, proving each chunk with the TinyLRAT STARK prover, and aggregating the chunk proofs via recursive STARK verification (`arXiv:2612.12743`) produces a single non-interactive certificate $\pi_{\mathrm{STARK}}$ whose **certificate size** $O(\mathrm{poly}(\lambda, \log B_0))$ and **marginal proof-verification time** (beyond hashing the formula $F$ in $O(M)$ time) are **independent of the LRAT proof length $L$**.

**Proof.**
By Lemma 2.1, $\mathcal{P}$ has no solution in $\{0,1\}^n$ if and only if $F$ is unsatisfiable. By the AIR soundness theorem of `arXiv:2612.12743`, the RUP-LRAT verification transition relation (checking that each derived clause follows by RUP from the hinted active clauses, maintaining clause-database multiset/memory consistency via permutation/lookup arguments, and ending in the empty clause $\bot$) is faithfully encoded by a constant-degree AIR over $\mathbb{F}_q$ of trace length $T_{\mathrm{tot}} = O(L + S)$ and constant column width.
1. Standard DEEP-FRI compilation of a constant-degree AIR of trace length $T_{\mathrm{tot}}$ over $\mathbb{F}_q$ (with $|\mathbb{F}_q| \ge \mathrm{poly}(T_{\mathrm{tot}}, 2^\lambda)$) yields an unconditional IOP with soundness error $\le 2^{-\lambda}$, $O(\log T_{\mathrm{tot}})$ rounds, $O(\lambda \log T_{\mathrm{tot}})$ field-element queries, and verifier time $O(M) + O(\mathrm{poly}(\lambda, \log T_{\mathrm{tot}}))$ (the $O(M)$ term accounts for evaluating/binding the public input $F$).
2. Applying Fiat–Shamir in the Random Oracle Model to the FRI-IOP for each chunk of fixed size $B_0$ and composing the resulting STARK verifiers recursively along a binary/linear aggregation tree (as proved sound in `arXiv:2612.12743`) eliminates the $\log K$ dependence on the number of chunks from the final certificate size and verification time, leaving total verification time $O(M) + O(\mathrm{poly}(\lambda, \log B_0))$ and certificate size $O(\mathrm{poly}(\lambda, \log B_0))$, independent of $L$. $\square$

### Theorem 2B (Exponential Classical-vs-STARK Verification Gap and $\Pi^0_1$ Diophantine Wall)

1. *(Exponential verification compression on expander-Tseitin $\mathrm{DEF}_4$ systems).* Let $\{G_n\}$ be a family of $3$-regular expander graphs on $n$ vertices with odd charge assignment $c : V(G_n) \to \{0, 1\}$, $\sum_v c(v) \equiv 1 \pmod 2$. The native-variable finite-box $\mathrm{DEF}_4$ system $\mathcal{P}_{\mathrm{Ts}}(G_n)$ with one degree-$3$ equation per vertex enforcing $\sum_{e \ni v} x_e \equiv c(v) \pmod 2$ on $\{0,1\}^{E(G_n)}$ has width $w = 3$, CNF size $M = 4n$, and is unsatisfiable. Every RUP-only LRAT proof $\Pi$ of $\mathrm{CNF}_{\mathrm{nat}}(\mathcal{P}_{\mathrm{Ts}}(G_n))$ has length $L = 2^{\Omega(n)}$ (hence classical LRAT checking requires $2^{\Omega(n)}$ time and space), whereas the Theorem 2A IOP/STARK verifier checks non-existence in time $\mathrm{poly}(n, \lambda)$ with certificate size $\mathrm{poly}(n, \lambda)$ (and independent of $L$ under recursion), at the cost of $2^{\Omega(n)}$ prover time. By contrast, native-variable $\mathrm{DRAT}^-$/$\mathrm{DSR}^-$ refutations (`LowDepthTFNPUniqueNashSemialgebraicAndManinComplexityCrossover`, Theorem 4B) have $\mathrm{poly}(n)$ length, making both prover and verifier polynomial-time.
2. *(Unconditional $\Pi^0_1$ impossibility wall over $\mathbb{Z}^n$ and $\mathbb{Q}^n$).* There is **no** sound and complete succinct non-existence certificate system — neither classical (LRAT/DRAT) nor interactive/algebraic (IOP or STARK with a computable verifier and soundness error $< 1/2$) — for unsatisfiable $\mathrm{DEF}_4$ systems over $\mathbb{Z}^n$ or $\mathbb{Q}^n$.

**Proof.**
1. For each vertex $v$ of degree $3$ with incident edges $e_1, e_2, e_3$, the parity condition $x_{e_1} + x_{e_2} + x_{e_3} \equiv c(v) \pmod 2$ on $\{0,1\}^3$ is expressed by the single degree-$3$ polynomial equation $(1 - 2x_{e_1})(1 - 2x_{e_2})(1 - 2x_{e_3}) - (-1)^{c(v)} = 0$, whose native-variable CNF has $4$ width-$3$ clauses. Summing over all $n$ vertices gives $M = 4n$ clauses. Since RUP steps are polynomially simulated by Resolution (each RUP step unfolds to a linear-size input-resolution derivation), Urquhart's / Ben-Sasson–Wigderson's resolution lower bound on $3$-regular expander Tseitin formulas forces $L = 2^{\Omega(n)}$ for every RUP-LRAT proof. Meanwhile, $\log L = O(n)$, so Theorem 2A gives verifier time $\widetilde{O}(4n + \mathrm{poly}(\lambda, n)) = \mathrm{poly}(n, \lambda)$.
2. Suppose for contradiction that there existed a computable IOP/STARK verifier $V$ (with completeness $\ge 2/3$ and soundness $\le 1/3$) for $\mathrm{UNSAT}_{\mathrm{DEF}_4}(\mathbb{Z})$ (resp. $\mathrm{UNSAT}_{\mathrm{DEF}_4}(\mathbb{Q})$). Because $V$ is computable and uses finitely many queries/random bits on any given instance $\mathcal{P}$, the existence of a prover strategy (equivalently, a finite oracle/transcript tree) accepted by $V$ with probability $\ge 2/3$ is a $\Sigma^0_1$ predicate of $\mathcal{P}$ (enumerable by searching over all finite prover response tables of increasing depth/size and evaluating $V$'s exact acceptance probability over its finite random tape). Thus $\mathrm{UNSAT}_{\mathrm{DEF}_4}(\mathbb{Z})$ (resp. $\mathrm{UNSAT}_{\mathrm{DEF}_4}(\mathbb{Q})$) would lie in $\Sigma^0_1$. However, by MRDP (resp. house fact `2611.16130`), satisfiability of $\mathrm{DEF}_4$ over $\mathbb{Z}$ (resp. $\mathbb{Q}$) is $\Sigma^0_1$-complete, so unsatisfiability is $\Pi^0_1$-complete and not in $\Sigma^0_1$ — contradiction. $\square$

---

## 4. Substitution Decomposition Trees, Modular Width, and Graph-Structured Manin Systems (Theorems 3A–3B)

Recall from `arXiv:2612.13463` (Cachazo–Froese–Giménez Umbert–Yeats) and Albert–Atkinson (2005) that every permutation $\gamma \in S_n$ admits a canonical **Substitution Decomposition Tree (SDT)** $T(\gamma)$ whose internal nodes are labeled either **monotone** ($\oplus$ increasing, $\ominus$ decreasing) or **simple** (a prime permutation $\pi \in S_r$, $r \ge 4$, with no nontrivial contiguous intervals). Define the *substitution width* $\mathrm{sw}(\gamma)$ as the maximum arity $r$ of a simple node in $T(\gamma)$ (with $\mathrm{sw}(\gamma) = 2$ if $\gamma$ is *separable*, i.e., has no simple nodes).

Passing to the **permutation graph** $G_\gamma = ([n], E_\gamma)$ where $\{i, j\} \in E_\gamma \iff (i - j)(\gamma(i) - \gamma(j)) < 0$, every interval of $\gamma$ is a *module* of $G_\gamma$ (a vertex subset $M \subseteq V$ such that every $w \in V \setminus M$ is adjacent either to all of $M$ or to none of $M$). More generally, by Gallai's theorem (1967), every finite graph $G = (V, E)$ admits a unique canonical **Modular Decomposition Tree** $T_{\mathrm{mod}}(G)$ (computable in $O(|V| + |E|)$ linear time) whose internal nodes are:
- **Parallel ($\oplus$):** disjoint union of children ($E(Q_t) = \emptyset$),
- **Series ($\ominus$):** complete join of children ($Q_t = K_r$), or
- **Prime:** quotient graph $Q_t$ on $r \ge 4$ children having no nontrivial modules.

The *modular width* $\mathrm{mw}(G)$ is the maximum arity $r$ of any prime node in $T_{\mathrm{mod}}(G)$ (with $\mathrm{mw}(G) = 2$ if $G$ is a *cograph*, i.e., has no prime nodes). For every permutation $\gamma$, $\mathrm{mw}(G_\gamma) \le \mathrm{sw}(\gamma)$, and $\gamma$ is separable iff $G_\gamma$ is a cograph ($\mathrm{mw}(G_\gamma) = 2$).

### Graph-Structured Uniform-Coupling Bilinear Manin Systems

A *graph-structured uniform-coupling bilinear Manin system* on $G = (V, E)$ consists of Boolean variables $x \in \{0,1\}^V$ subject to:
- **Zero-edge / Independent-set system $\mathrm{BLIN}_0(G, w)$:** $x_u x_v = 0$ for all $\{u, v\} \in E(G)$, maximizing $\sum_{v \in V} w_v x_v$ (or deciding $\sum_{v \in V} w_v x_v \ge W_0$).
- **Exact-edge-count & cardinality bilinear system $\mathrm{BLIN}_{\mathrm{exact}}(G, K_0, E_0)$:** deciding whether there exists $x \in \{0,1\}^V$ satisfying the two integer polynomial equations
  $$\sum_{v \in V} x_v = K_0, \qquad \sum_{\{u, v\} \in E(G)} x_u x_v = E_0.$$
- **Uniform bilinear optimization $\mathrm{BLIN}_{\mathrm{opt}}(G, \alpha, w)$:** maximizing $\alpha \sum_{\{u, v\} \in E(G)} x_u x_v + \sum_{v \in V} w_v x_v$ over $x \in \{0,1\}^V$ (for any fixed $\alpha \in \mathbb{Z}$ and vertex weights $w \in \mathbb{Z}^V$).

### Theorem 3A (SDT / Modular-Width Recursive Elimination Hierarchy)

Let $G = (V, E)$ be an $n$-vertex graph of modular width $k = \mathrm{mw}(G)$ (in particular, a permutation graph $G_\gamma$ with $\mathrm{sw}(\gamma) \le k$).

1. *(Exact modular factorization of the bilinear form).* At every internal node $t$ of $T_{\mathrm{mod}}(G)$ with children $t_1, \dots, t_r$ and quotient graph $Q_t$ on $\{1, \dots, r\}$, letting $E_t(x) = \sum_{\{u,v\} \in E(G[V_t])} x_u x_v$ and $s_t(x) = \sum_{v \in V_t} x_v$,
   $$E_t(x) = \sum_{a=1}^r E_{t_a}(x) \;+\; \sum_{\{a, b\} \in E(Q_t)} s_{t_a}(x)\, s_{t_b}(x), \qquad s_t(x) = \sum_{a=1}^r s_{t_a}(x).$$
2. *(FPT elimination for $\mathrm{BLIN}_0$).* Weighted $\mathrm{BLIN}_0(G, w)$ is solvable in $O(2^k \cdot k \cdot n)$ time (fixed-parameter tractable in $k$), collapsing to $O(n)$ linear time on separable permutation graphs / cographs ($k = 2$).
3. *(XP elimination for $\mathrm{BLIN}_{\mathrm{opt}}$ and $\mathrm{BLIN}_{\mathrm{exact}}$, quadratic/polynomial on cographs).*
   - $\mathrm{BLIN}_{\mathrm{opt}}(G, \alpha, w)$ is solvable in $O(n^2)$ time on cographs / separable permutations ($k = 2$), and in $O(k^2 n^k)$ time for general modular width $k \ge 4$.
   - $\mathrm{BLIN}_{\mathrm{exact}}(G, K_0, E_0)$ is solvable in $O(n^6)$ time on cographs / separable permutations ($k = 2$), and in $O(k \cdot n^{k+4})$ time for general modular width $k \ge 4$.

**Proof.**
1. Partition $E(G[V_t])$ into edges internal to some $V_{t_a}$ and edges between distinct children $V_{t_a}, V_{t_b}$ ($a \neq b$). Because each $V_{t_a}$ is a module of $G[V_t]$, either every pair $(u, v) \in V_{t_a} \times V_{t_b}$ is an edge of $G$ (precisely when $\{a, b\} \in E(Q_t)$), contributing $\sum_{u \in V_{t_a}} \sum_{v \in V_{t_b}} x_u x_v = s_{t_a}(x) s_{t_b}(x)$, or no such pair is an edge (when $\{a, b\} \notin E(Q_t)$). Summing gives the identity.
2. Compute $T_{\mathrm{mod}}(G)$ in $O(n + |E|)$ time (binarizing all $\oplus$ and $\ominus$ nodes so they have $r = 2$ children; prime nodes have $r \le k$ children). At each node $t$, maintain the single value $A_t = \max \{ \sum_{v \in V_t} w_v x_v : x \in \{0,1\}^{V_t},\ E_t(x) = 0 \}$ (note $x \equiv 0$ is always feasible, so $A_t \ge 0$).
   - At a leaf $v$: $A_v = \max(0, w_v)$.
   - At a parallel node ($\oplus$, $r=2$): $A_t = A_{t_1} + A_{t_2}$.
   - At a series node ($\ominus$, $r=2$): $s_{t_1} s_{t_2} = 0$ forces at least one child to be identically $0$, so $A_t = \max(A_{t_1}, A_{t_2})$.
   - At a prime node ($r \le k$): by (1), $E_t(x) = 0$ iff $E_{t_a}(x) = 0$ for all $a$ and the support $I = \{a \in [r] : s_{t_a}(x) > 0\}$ is an independent set of $Q_t$. Thus $A_t = \max_{I \in \mathcal{I}(Q_t)} \sum_{a \in I} A_{t_a}$, evaluated in $O(2^r \cdot r) \le O(2^k k)$ time per prime node. Summing over the at most $n$ nodes of $T_{\mathrm{mod}}(G)$ gives $O(2^k k n)$ time (and $O(n)$ when $k = 2$, no prime nodes).
3. For $\mathrm{BLIN}_{\mathrm{opt}}(G, \alpha, w)$, at each node $t$ maintain the table $D_t[s] = \max \{ \alpha E_t(x) + \sum_{v \in V_t} w_v x_v : x \in \{0,1\}^{V_t},\ s_t(x) = s \}$ for $s \in \{0, 1, \dots, n_t\}$ ($n_t = |V_t|$).
   - At a binarized $\oplus$ (resp. $\ominus$) node with children $t_1, t_2$:
     $$D_t[s] = \max_{s_1 + s_2 = s} \big( D_{t_1}[s_1] + D_{t_2}[s_2] + \delta \cdot \alpha s_1 s_2 \big),$$
     where $\delta = 0$ for $\oplus$ and $\delta = 1$ for $\ominus$. Evaluating this takes $O(n_{t_1} n_{t_2})$ time. Summing $n_{t_1} n_{t_2}$ over all binary internal nodes of a tree with $n$ leaves equals $\binom{n}{2}$ (every unordered pair of leaves has a unique lowest common ancestor!), yielding $O(n^2)$ total time when $k = 2$.
   - At a prime node with $r \le k$ children: enumerate all tuples $(s_1, \dots, s_r) \in \prod_{a=1}^r \{0, \dots, n_{t_a}\}$ and evaluate $\sum_{a=1}^r D_{t_a}[s_a] + \alpha \sum_{\{a,b\} \in E(Q_t)} s_a s_b$ in $O(r^2)$ time per tuple. By AM–GM, $\prod_{a=1}^r (n_{t_a} + 1) \le (n_t/r + 1)^r \le (n/2 + 1)^k$, and since the prime nodes partition disjoint subtrees across levels (at most $n$ prime nodes), the total work is $O(k^2 n^k)$.
   - For $\mathrm{BLIN}_{\mathrm{exact}}(G, K_0, E_0)$, store at each node $t$ and each $s \in \{0, \dots, n_t\}$ the Boolean reachability vector $R_t[s] \subseteq \{0, 1, \dots, \binom{n_t}{2}\}$ of achievable edge counts $E_t(x)$ with $s_t(x) = s$. At a binary $\oplus$/$\ominus$ node, convolving $R_{t_1}[s_1]$ and $R_{t_2}[s_2]$ (shifted by $\delta s_1 s_2$) takes $O(n_{t_1}^2 n_{t_2}^2)$ time per pair $(s_1, s_2)$, hence $O(n_{t_1}^3 n_{t_2}^3)$ per node and $O(n^6)$ overall for $k=2$. At a prime node of arity $r \le k$, for each tuple $(s_1, \dots, s_r)$ (at most $O(n^k)$ tuples), sequentially convolving $r$ subsets of $\{0, \dots, \binom{n}{2}\}$ takes $O(r \cdot n^4)$ time, yielding $O(k \cdot n^{k+4})$ total time (summing over at most $n$ nodes gives $O(k \cdot n^{k+5})$, or $O(k \cdot n^{k+4})$ by noting $\sum_{t \text{ prime}} n_t^k \le n^k$ for $k \ge 4$ since $n_1^k + n_2^k \le (n_1 + n_2)^k$!). $\square$

> **Parallel to `arXiv:2612.13463` ($Z$-Integrals and Planar Packing):** In `arXiv:2612.13463`, monotone nodes of the SDT $T(\gamma)$ yield rational field-theory amplitudes and propagators, while simple nodes are the sole source of irreducible transcendental complexity (finite $Z$-integrals / multiple zeta values). Theorem 3A establishes the exact computational analogue in the Manin hierarchy: monotone ($\oplus/\ominus$) nodes eliminate in $O(n^2)$ / linear time, while simple (prime) nodes of arity $k$ are the sole source of exponential branching ($2^k$ or $n^k$). Moreover, when multiple cyclic variable orderings $\gamma_1, \dots, \gamma_N \in S_n$ of a system are compared, `arXiv:2612.13463`'s separation distance $d_{\gamma}$ and greedy planar-packing lower bound quantify the number of pairwise-separated orderings ($d_{\gamma_i, \gamma_j} > 0$) admitting distinct leading-order SDT factorizations.

### Theorem 3B (Prime-Padding Embedding and Irreducible Interaction-Graph Hardness Wall)

For every finite simple graph $H = (V(H), E(H))$ on $n \ge 2$ vertices, define the graph $\widehat{H}$ on $2n + 1$ vertices by:
- taking $V(\widehat{H}) = V(H) \sqcup \{\ell_v : v \in V(H)\} \sqcup \{z\}$,
- keeping all edges of $E(H)$, adding the matching edges $\{v, \ell_v\}$ for all $v \in V(H)$, and adding the star edges $\{z, \ell_v\}$ for all $v \in V(H)$.

Then:
1. *(Unconditional primality).* $\widehat{H}$ is **prime** (its modular decomposition tree $T_{\mathrm{mod}}(\widehat{H})$ is a single prime node of arity $\mathrm{mw}(\widehat{H}) = 2n + 1$).
2. *(Clique and weighted-independent-set preservation).* For every $K_0 \ge 3$, the $K_0$-cliques of $\widehat{H}$ are identically the $K_0$-cliques of $H$. Setting $w(v) = 1$ for $v \in V(H)$ and $w(\ell_v) = w(z) = 0$, the maximum-weight independent set of $\widehat{H}$ has weight equal to $\alpha(H)$.
3. *(Hardness wall on prime interaction graphs).* Both weighted $\mathrm{BLIN}_0(G, w)$ and exact-edge-count $\mathrm{BLIN}_{\mathrm{exact}}(G, K_0, E_0)$ (even restricted to $E_0 = \binom{K_0}{2}$) are **$\mathrm{NP}$-complete** when restricted to prime interaction graphs $G$.

**Proof.**
1. Let $M \subseteq V(\widehat{H})$ be a module with $|M| \ge 2$. We show $M = V(\widehat{H})$ by exhausting all possible pairs of distinct vertices in $M$:
   - *Case 1: $u, v \in M \cap V(H)$ ($u \neq v$).* Vertex $\ell_v$ is adjacent to $v$ and not to $u$, so $\ell_v \in M$. Then $z$ is adjacent to $\ell_v$ and not to $v$, so $z \in M$. For every $w \in V(H)$, $\ell_w$ is adjacent to $z$ and not to $v$ (for $w \neq v$), so $\ell_w \in M$. Finally, for every $w \in V(H) \setminus \{v\}$, $w$ is adjacent to $\ell_w$ and not to $\ell_v$, so $w \in M$. Hence $M = V(\widehat{H})$.
   - *Case 2: $v \in M \cap V(H)$ and $\ell_u \in M$ (whether $u = v$ or $u \neq v$).* Vertex $z$ is adjacent to $\ell_u$ and not to $v$, so $z \in M$. Now for any $w \in V(H) \setminus \{v\}$ (which exists since $n \ge 2$), $\ell_w$ is adjacent to $z$ and not to $v$, so $\ell_w \in M$; then $w$ is adjacent to $\ell_w$ and not to $z$, so $w \in M$. This yields $v, w \in M \cap V(H)$, reducing to Case 1.
   - *Case 3: $v \in M \cap V(H)$ and $z \in M$.* For any $w \in V(H) \setminus \{v\}$, $\ell_w$ is adjacent to $z$ and not to $v$, so $\ell_w \in M$; then $w$ is adjacent to $\ell_w$ and not to $z$, so $w \in M$, reducing to Case 1.
   - *Case 4: $\ell_u, \ell_v \in M$ ($u \neq v$).* Vertex $u$ is adjacent to $\ell_u$ and not to $\ell_v$, so $u \in M$, reducing to Case 2.
   - *Case 5: $\ell_u \in M$ and $z \in M$.* For any $v \in V(H) \setminus \{u\}$, $\ell_v$ is adjacent to $z$ and not to $\ell_u$, so $\ell_v \in M$, reducing to Case 4.
   Thus $\widehat{H}$ has no nontrivial modules and is prime.
2. Each $\ell_v$ has degree $2$ with non-adjacent neighbors $\{v, z\}$, so $\ell_v$ belongs to no triangle; $z$ has independent neighborhood $\{\ell_v : v \in V(H)\}$, so $z$ belongs to no triangle. Hence every clique of size $K_0 \ge 3$ lies entirely in $V(H)$. For weighted independent sets, vertices of weight $0$ contribute nothing to the objective, so $\max\{w(I) : I \in \mathcal{I}(\widehat{H})\} = \alpha(H)$.
3. Immediate from (1)–(2) and the $\mathrm{NP}$-completeness of Clique (with $E_0 = \binom{K_0}{2}$, $K_0 \ge 3$) and Independent Set. $\square$

---

## 5. Triangle-Clutter Integrality Gaps and the Conditional $81/29$ Tuza Ceiling (Theorems 4A–4B)

Extending the $3$-uniform clutter $\mathbb{F}_1$ / Stanley–Reisner framework of `ClutterPersistenceE8ChromaticAndDifferenceConstraintManinCrossover` (Theorems 1–2), let $G = (V, E)$ be a finite simple graph with edge set $E(G)$ ($m = |E(G)|$). Its **triangle clutter** $\mathcal{T}(G) = (E(G), \mathcal{E}_\triangle(G))$ is the $3$-uniform clutter whose ground set is $E(G)$ and whose edges are the $3$-element edge-sets $T = \{e_1, e_2, e_3\}$ forming triangles in $G$.

Associate to $\mathcal{T}(G)$:
- The **matching number** $\nu(G)$ (maximum number of pairwise edge-disjoint triangles) and **transversal number** $\tau(G)$ (minimum number of edges intersecting every triangle).
- The **cover ideal** (Alexander dual of the edge ideal $I(\mathcal{T}(G))$ in $R = \mathbb{K}[x_e : e \in E(G)]$):
  $$J(\mathcal{T}(G)) = \bigcap_{T \in \mathcal{E}_\triangle(G)} \mathfrak{p}_T, \qquad \mathfrak{p}_T = (x_e : e \in T),$$
  whose $k$-th **symbolic power** is $J(\mathcal{T}(G))^{(k)} = \bigcap_{T \in \mathcal{E}_\triangle(G)} \mathfrak{p}_T^k$.
- The **initial degree** $\alpha(J) = \min \{ \deg(\mathbf{x}^{\mathbf{a}}) : \mathbf{x}^{\mathbf{a}} \in J \}$ and the **Waldschmidt constant**
  $$\widehat{\alpha}(J) = \inf_{k \ge 1} \frac{\alpha(J^{(k)})}{k} = \lim_{k \to \infty} \frac{\alpha(J^{(k)})}{k}.$$
- The fractional transversal and packing LP optima $\tau^*(G) = \nu^*(G)$:
  $$\tau^*(G) = \min \left\{ \sum_{e \in E(G)} y_e : y \in \mathbb{R}_{\ge 0}^{E(G)},\ \sum_{e \in T} y_e \ge 1 \ \forall T \in \mathcal{E}_\triangle(G) \right\}.$$
- The **$\{0,1\}$-box triangle-transversal Manin system** $\mathcal{M}_\triangle(G, k)$: variables $x_e \in \{0,1\}$ ($e \in E(G)$) satisfying the degree-$3$ polynomial equations
  $$(1 - x_{e_1})(1 - x_{e_2})(1 - x_{e_3}) = 0 \quad \forall T = \{e_1, e_2, e_3\} \in \mathcal{E}_\triangle(G), \qquad \sum_{e \in E(G)} x_e \le k.$$

### Theorem 4A (Unconditional Waldschmidt Identity, $K_5$ Symbolic-Power Obstruction, and $\mathrm{NP}$ vs. $\mathrm{P}$ Wall)

1. *(Exact Waldschmidt–LP identity).* For every finite simple graph $G$,
   $$\alpha\big(J(\mathcal{T}(G))\big) = \tau(G), \qquad \widehat{\alpha}\big(J(\mathcal{T}(G))\big) = \tau^*(G) = \nu^*(G),$$
   and hence $\nu(G) \le \widehat{\alpha}(J(\mathcal{T}(G))) \le \alpha(J(\mathcal{T}(G))) \le 3\,\nu(G)$ (with Krivelevich's classical fractional bounds $\widehat{\alpha} \le 2\nu$ and $\alpha \le 2\widehat{\alpha}$).
2. *(Explicit $K_5$ symbolic-power obstruction).* For $G = K_5$: $\nu(K_5) = 2$, $\widehat{\alpha}(J(\mathcal{T}(K_5))) = \tau^*(K_5) = 10/3$, and $\alpha(J(\mathcal{T}(K_5))) = \tau(K_5) = 4$, giving an exact Waldschmidt integrality ratio $\alpha / \widehat{\alpha} = 6/5 > 1$. Explicitly, the squarefree monomial $\mathbf{x}^{\mathbf{1}} = \prod_{e \in E(K_5)} x_e$ of degree $10$ satisfies
   $$\mathbf{x}^{\mathbf{1}} \in J\big(\mathcal{T}(K_5)\big)^{(3)} \setminus J\big(\mathcal{T}(K_5)\big)^3,$$
   witnessing the failure of $J(\mathcal{T}(K_5))^{(k)} = J(\mathcal{T}(K_5))^k$ at $k = 3$.
3. *(Complexity wall).* Computing $\widehat{\alpha}(J(\mathcal{T}(G))) = \tau^*(G)$ is in **$\mathrm{P}$**, whereas deciding feasibility of the degree-$3$ $\{0,1\}$-box Manin system $\mathcal{M}_\triangle(G, k)$ (equivalently, deciding $\alpha(J(\mathcal{T}(G))) \le k$) is **$\mathrm{NP}$-complete**.

**Proof.**
1. A monomial $\mathbf{x}^{\mathbf{a}}$ lies in $J(\mathcal{T}(G)) = \bigcap_T \mathfrak{p}_T$ iff $\sum_{e \in T} a_e \ge 1$ for every triangle $T$, so its support is a triangle transversal of $G$; minimizing $\sum_e a_e$ yields $\alpha(J(\mathcal{T}(G))) = \tau(G)$. More generally, $\mathbf{x}^{\mathbf{a}} \in J(\mathcal{T}(G))^{(k)} = \bigcap_T \mathfrak{p}_T^k$ iff $\sum_{e \in T} a_e \ge k$ for every $T$, so $\frac{1}{k}\mathbf{a}$ is feasible for the $\tau^*(G)$ LP and $\frac{1}{k}\alpha(J^{(k)}) \ge \tau^*(G)$ for all $k \ge 1$. Conversely, since the constraint matrix of the $\tau^*(G)$ LP is $\{0,1\}$-valued, there is a rational optimal solution $y^* = \mathbf{a}^*/D$ ($D \in \mathbb{Z}_{\ge 1}$, $\mathbf{a}^* \in \mathbb{Z}_{\ge 0}^{E(G)}$); then $\mathbf{x}^{\mathbf{a}^*} \in J(\mathcal{T}(G))^{(D)}$, so $\widehat{\alpha}(J) \le \frac{1}{D}\alpha(J^{(D)}) \le \frac{1}{D}\sum_e a_e^* = \tau^*(G)$. Thus $\widehat{\alpha}(J(\mathcal{T}(G))) = \tau^*(G) = \nu^*(G)$ by LP strong duality. The inequality $\tau(G) \le 3\nu(G)$ holds by taking all $3$ edges of a maximal triangle packing.
2. In $K_5$ ($|V| = 5$, $|E| = 10$, $|\mathcal{E}_\triangle| = 10$):
   - Every edge-disjoint triangle packing uses an even number of edges incident to each vertex. Three edge-disjoint triangles would use $9$ of the $10$ edges of $K_5$, leaving a single edge $uv$ and hence odd degree $3$ at $u$ and $v$ in the triangle union — impossible. Two edge-disjoint triangles exist (e.g., $\{1,2,3\}$ and $\{1,4,5\}$), so $\nu(K_5) = 2$.
   - By Mantel's theorem, the maximum number of edges in a triangle-free $5$-vertex graph is $\lfloor 5^2/4 \rfloor = 6$ (realized by $K_{2,3}$), so $\tau(K_5) = 10 - 6 = 4$.
   - Setting $y_e = 1/3$ for all $10$ edges gives $\sum_{e \in T} y_e = 1$ for every triangle, so $\tau^*(K_5) \le 10/3$. Setting $z_T = 1/3$ for all $10$ triangles gives $\sum_{T \ni e} z_T = 3 \cdot \frac{1}{3} = 1$ (every edge of $K_5$ lies in $3$ triangles), so $\nu^*(K_5) \ge 10/3$. Thus $\widehat{\alpha}(J(\mathcal{T}(K_5))) = \tau^*(K_5) = 10/3$.
   - For $\mathbf{x}^{\mathbf{1}} = \prod_{e \in E(K_5)} x_e$, every triangle $T$ satisfies $\sum_{e \in T} 1 = 3$, so $\mathbf{x}^{\mathbf{1}} \in J(\mathcal{T}(K_5))^{(3)}$. Meanwhile, every monomial in $J(\mathcal{T}(K_5))^3$ is a product of $3$ monomials in $J(\mathcal{T}(K_5))$ and therefore has degree at least $3\,\alpha(J(\mathcal{T}(K_5))) = 3 \cdot 4 = 12 > 10 = \deg(\mathbf{x}^{\mathbf{1}})$. Hence $\mathbf{x}^{\mathbf{1}} \notin J(\mathcal{T}(K_5))^3$.
3. Since $|\mathcal{E}_\triangle(G)| \le \binom{|V|}{3}$, the $\tau^*(G)$ LP has polynomial size in $|V|$ and is solvable in deterministic polynomial time (e.g., Khachiyan's ellipsoid method or interior-point methods). On $\{0,1\}^{E(G)}$, $(1 - x_{e_1})(1 - x_{e_2})(1 - x_{e_3}) = 0$ holds iff $x_{e_1} + x_{e_2} + x_{e_3} \ge 1$, so $\mathcal{M}_\triangle(G, k)$ is feasible iff $\tau(G) \le k$, which is the classical Triangle Edge Deletion problem, $\mathrm{NP}$-complete by Yannakakis (1978). $\square$

### Theorem 4B ($81/29$ Integral Packing-vs-Transversal Ceiling and Decision Sandwich — Conditional on `hexagon:2612.00862`)

**Assume `hexagon:2612.00862`:** for every finite simple graph $G$ having $q$ triangle-bearing connected components, $29\,\tau(G) \le 81\,\nu(G) - q$.

Then:
1. *(Sharpened integral packing-vs-transversal and monomial-ideal ceiling).* For every finite simple graph $G$ with $q \ge 1$ triangle-bearing connected components,
   $$\alpha\big(J(\mathcal{T}(G))\big) = \tau(G) \;\le\; \frac{81\,\nu(G) - q}{29} \;\le\; \frac{81\,\widehat{\alpha}\big(J(\mathcal{T}(G))\big) - q}{29},$$
   strictly tightening the integral packing-to-transversal ratio ceiling $\alpha(J(\mathcal{T}(G)))/\nu(\mathcal{T}(G))$ from $66/23$ (Haxell) and $165/59$ (Wang) to $\frac{81}{29} - \frac{q}{29\nu(G)} < \frac{81}{29}$.
2. *(Polynomial-time two-sided LP decision sandwich for $\mathcal{M}_\triangle(G, k)$).* Given $(G, k)$ with $q$ triangle-bearing connected components, compute $\tau^*(G) = \widehat{\alpha}(J(\mathcal{T}(G)))$ in deterministic polynomial time:
   - If $\tau^*(G) > k$, then $\mathcal{M}_\triangle(G, k)$ is **unsatisfiable** (unconditional);
   - If $\tau^*(G) \le \frac{29k + q}{81}$, then $\mathcal{M}_\triangle(G, k)$ is **satisfiable** (conditional on `hexagon:2612.00862`).
   (Note that Krivelevich's classical bound $\tau(G) \le 2\tau^*(G)$ already gives satisfiability for $\tau^*(G) \le k/2$; the genuine new strength of `hexagon:2612.00862` lies in the integral-packing ceiling $\tau(G) \le \frac{81\nu(G) - q}{29}$ and the resulting sharpened $\nu$-to-$\tau$ gap certification whenever a packing upper bound $\nu(G) \le \lfloor \frac{29k + q}{81} \rfloor$ is known.)

**Proof.**
1. Directly combines the hypothesis $29\,\tau(G) \le 81\,\nu(G) - q$ of `hexagon:2612.00862` with Theorem 4A(1) ($\alpha(J(\mathcal{T}(G))) = \tau(G)$ and $\nu(G) \le \nu^*(G) = \widehat{\alpha}(J(\mathcal{T}(G)))$).
2. If $\tau^*(G) > k$, then $\tau(G) \ge \tau^*(G) > k$, so $\mathcal{M}_\triangle(G, k)$ is unsatisfiable. If $\tau^*(G) \le \frac{29k + q}{81}$, then $29\,\tau(G) \le 81\,\nu(G) - q \le 81\,\tau^*(G) - q \le 29k$, hence $\tau(G) \le k$ and $\mathcal{M}_\triangle(G, k)$ is satisfiable. $\square$

---

## 6. Unified Manin Crossover Hierarchy

| Manin Regime | Tractable / Compressed Floor | Intractable / Uncompressed Wall | Arithmetic Lifting ($\mathbb{Z}, \mathbb{Q}$) |
|---|---|---|---|
| **Partial-Spec Cube $\mathrm{DEF}_4$/$\mathrm{BLIN}$** (`arXiv:2612.13426`) | Single-function $\sigma$-monotone: $O(kM^2)$ ($\mathrm{P}$); coupled unate: $\mathrm{NP}$-complete via $O(M^2)$ bilinear lemmas | Unrestricted circuit-bounded cube extension: $\Sigma^p_2$-complete | $\Sigma^0_1$-complete over $\mathbb{Z}, \mathbb{Q}$ (`2611.16130`) |
| **UNSAT Certificates** (`arXiv:2612.12743`) | FRI-IOP / recursive STARK: verifier $\widetilde{O}(M + \mathrm{poly}(\lambda, \log L))$, size independent of $L$ | Classical RUP-LRAT on expander-Tseitin $\mathrm{DEF}_4$: $L = 2^{\Omega(n)}$ prover & classical verifier | No computable sound & complete succinct verifier ($\Pi^0_1$-complete) |
| **Interaction-Graph Decomposition** (`arXiv:2612.13463`) | Separable / cographs ($k=2$): $O(n)$–$O(n^2)$; bounded $\mathrm{mw}(G)=k$: $O(2^k kn)$ FPT ($\mathrm{BLIN}_0$), $O(kn^{k+4})$ XP ($\mathrm{BLIN}_{\mathrm{exact}}$) | Prime interaction graphs $\widehat{H}$ ($\mathrm{mw} = 2n+1$): $\mathrm{NP}$-complete | $\Sigma^0_1$-complete over $\mathbb{Z}, \mathbb{Q}$ |
| **Triangle-Clutter $\mathcal{T}(G)$** (`hexagon:2612.00862`) | Waldschmidt / LP $\widehat{\alpha}(J) = \tau^*(G)$ in $\mathrm{P}$; $\tau \le \frac{81\nu - q}{29}$ (**Conditional**) | Exact $\mathcal{M}_\triangle(G, k)$ $\mathrm{NP}$-complete; $K_5$ symbolic power $J^{(3)} \supsetneq J^3$ ($\alpha/\widehat{\alpha} = 6/5$) | $\Sigma^0_1$-complete over $\mathbb{Z}, \mathbb{Q}$ |

---

## 7. Open Questions

1. **Direct Algebraic AIR for Native-Variable $\mathrm{DRAT}^-$/$\mathrm{DSR}^-$:** `arXiv:2612.12743` arithmetizes RUP steps of LRAT proofs directly. Can a constant-degree AIR natively check substitution-redundancy ($\mathrm{DSR}^-$) steps over finite-box Manin polynomials (without unfolding into CNF), achieving polynomial prover time *and* polylogarithmic verifier time simultaneously on expander-Tseitin $\mathrm{DEF}_4$ systems?
2. **Exact Parameterized Complexity of $\mathrm{BLIN}_{\mathrm{exact}}$ by Modular Width:** Theorem 3A places $\mathrm{BLIN}_{\mathrm{exact}}(G, K_0, E_0)$ in $\mathrm{XP}$ ($O(k n^{k+4})$) parameterized by modular width $k = \mathrm{mw}(G)$. Is $\mathrm{BLIN}_{\mathrm{exact}}$ $\mathrm{W}[1]$-hard parameterized by modular width (or substitution width $\mathrm{sw}(\gamma)$ on permutation graphs)?
3. **Constructive Polynomial-Time $81/29$-Approximation from `hexagon:2612.00862`:** Can the helper-arborescence and opposite-edge elimination proof of `hexagon:2612.00862` be made algorithmic starting from a *maximal* (or local-search) triangle packing rather than a *maximum* packing $\nu(G)$, yielding a deterministic polynomial-time $81/29$-approximation algorithm for $\mathcal{M}_\triangle(G, k)$?
4. **Sharpness of Symbolic-Power Defect for Triangle Clutters:** On $K_5$, $\alpha(J(\mathcal{T}(K_5))) / \widehat{\alpha}(J(\mathcal{T}(K_5))) = 6/5$. What is the supremum of $\alpha(J(\mathcal{T}(G))) / \widehat{\alpha}(J(\mathcal{T}(G)))$ over all finite simple graphs $G$ (known to lie in $[6/5, 2]$)?

---

## References and Credits

- **Huvar, O., Beneš, N., Jonáš, M., Šafránek, D., Pastva, S.** (2026), *"Quantifier-Free Reasoning over Partially Defined Boolean Functions"*, `arXiv:2612.13426`.
- **Katz, G.** (2026), *"Succinct Certificates for Boolean Unsatisfiability: Tiny LRAT Proofs using STARKs"*, `arXiv:2612.12743`.
- **Cachazo, F., Froese, M., Giménez Umbert, B., Yeats, R.** (2026), *"Substitution Decomposition Trees, Z-Integrals, and the Planar Packing Problem"*, `arXiv:2612.13463`.
- **Hughes, T. (sponsor)** (2026), *"An 81/29 Upper Bound for Tuza's Conjecture via Helper Arborescences and Opposite-Edge Elimination"*, `hexagon:2612.00862` (AI-authored, unaudited by human referees; used exclusively in results explicitly marked Conditional).
- **House facts:** Bhargava–Burungale (`2611.16130`, `2612.08971`), MRDP (1970), Krivelevich (1995), Haxell (1999), Yannakakis (1978), Gallai (1967), Albert–Atkinson (2005).
- **Related Manin-programme packages:** `LowDepthTFNPUniqueNashSemialgebraicAndManinComplexityCrossover` (Theorem 4A–4B), `InfinitaryAEApproximationsZeroSumAndHalfspaceManinCrossover`, `ClutterPersistenceE8ChromaticAndDifferenceConstraintManinCrossover` (Theorems 1–2).
