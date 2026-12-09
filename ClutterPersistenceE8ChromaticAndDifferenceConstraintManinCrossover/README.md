# Clutter Persistence Failure, Sharpness of the $E_8$ Spectral Chromatic Bound, and Difference-Constraint Optimization on the Manin Hierarchy

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00863` or `hexagon:2612.00870`.

---

## Overview

This note establishes a unified set of crossover theorems connecting four recent combinatorial, commutative-algebraic, and discrete-optimization developments with the Manin complexity and decidability hierarchy:

1. **Counterexample to the Persistence Conjecture for non-2-colorable clutters (`arXiv:2612.13459`, Nasernejad–Stern)** crossed with the **monomial / $\mathbb{F}_1$ / Stanley–Reisner ideal hierarchy** and integer-programming integrality walls.
2. **Sharpness of the spectral bound for the chromatic number of $E_8$ (`arXiv:2612.13430`, Metzlaff)** crossed with **lattice quadratic-form distance graphs** and **graph-PCSP / approximate coloring complexity** (Brakensiek–Guruswami graph-PCSP).
3. **Asymmetric error budgets for integer fitting under directed difference constraints (`hexagon:2612.00863`)** and **exact integer domination on three- and five-row strips (`hexagon:2612.00870`)** crossed with the **tropical / two-variable $\mathbb{F}_1$ decidability floor** versus 3-variable integer programming and Diophantine undecidability.

Our main results cleanly separate **unconditional theorems** (modulo the refereed-track preprints `arXiv:2612.13459`, `arXiv:2612.13430`, and standard/house facts) from **conditional placements** relying on the unaudited works `hexagon:2612.00863` and `hexagon:2612.00870`:

- **Theorem 1 (Persistence Failure, 2-Colorability Orthogonality, and Integrality Gaps).** Proves unconditionally that normality $\implies$ strong persistence $\implies$ persistence for any nonzero ideal in an integral domain; combines `arXiv:2612.13459` (non-2-colorable persistence-failing clutters on $n$ vertices for all $n \ge 7$) with an elementary cone construction to produce **2-colorable** persistence-failing clutters on $n$ vertices for all $n \ge 8$, showing that 2-colorability is orthogonal to persistence for general clutters; and proves that every persistence-failing clutter strictly separates monotone primary-decomposition growth from Brodmann's eventual stabilization while witnessing both a Newton-polyhedron integral-closure gap ($\overline{I^k} \supsetneq I^k$) and a set-covering symbolic-power gap ($I^{(k)} \supsetneq I^k$).
- **Theorem 2 (Monomial-Ideal Power Membership vs. Integral Closure Complexity Wall).** Proves unconditionally on the combinatorial $\mathbb{F}_1$ / Stanley–Reisner floor that integral-closure power membership $\mathbf{x}^{\mathbf{a}} \in \overline{I(\mathcal{C})^k}$ lies in $\mathrm{P}$ (linear-programming feasibility), whereas ordinary power membership $\mathbf{x}^{\mathbf{a}} \in I(\mathcal{C})^k$ is $\mathrm{NP}$-complete even for $3$-uniform clutters with $\mathbf{a} = \mathbf{1}$. Normality ($\overline{I^k} = I^k$) is therefore the exact algebraic bridge collapsing power membership onto $\mathrm{P}$ while enforcing strong persistence; persistence failure certifies an explicit gap separating the two.
- **Theorem 3 (Exact Spectral–SDP Collapse on $E_8$ vs. Quadratic-Form Distance-Graph PCSP Hardness).** Gives a self-contained Følner-box proof of the Hoffman spectral bound for arbitrary (not necessarily periodic) colorings of lattice Cayley graphs, exhibits the exact Fourier witness $\widehat{\mathbf{1}_{\Phi(E_8)}}(\frac{1}{2},\frac{1}{2},\frac{1}{2},\frac{1}{2},0,0,0,0) = -16$, and constructs an explicit index-$16$ root-free sublattice $L \subset E_8$ via a maximal totally singular $4$-subspace of $(E_8/2E_8, q)$, proving $\chi(G(E_8)) \le 16$ unconditionally. Combined with Metzlaff's Hermite-quadratic-form proof of spectral sharpness (`arXiv:2612.13430`), all four invariants — Hoffman bound, Lovász $\vartheta$-SDP, fractional chromatic number, and integer chromatic number — collapse to $16$ on $G(E_8)$ and on every even torus quotient $G_N(E_8) = \mathrm{Cay}(E_8/2NE_8, \Phi(E_8))$. Conversely, embedding arbitrary finite graphs $H$ as distance-$\sqrt{2c-2}$ subgraphs of positive-definite integral quadratic forms $Q_H(x) = x^\top (c I_m + A(H)) x$ lifts exact $k$-coloring ($k \ge 3$) and BG graph-PCSP approximate coloring hardness directly to integral quadratic-form distance graphs.
- **Theorem 4 (Tropical / Difference-Constraint $\mathbb{F}_1$ Floor vs. 3-Variable IP & Diophantine Walls).** Proves unconditionally via total unimodularity and shortest paths an exact $O(n^3)$ min-max characterization of the least common integer budget $B^*$ and pointwise least tropical envelope $x_i^* = \max_j(a_j - d_j B - D_{ji})$ for asymmetric-rate integer fitting under directed difference constraints (with fixed-budget small-weight feasibility in $\mathrm{NL} = \mathrm{UL}$), places `hexagon:2612.00863` on this floor (**Conditional on `hexagon:2612.00863`**), and contrasts it against the three-tier Manin staircase: 2-variable TU/tropical ($\mathrm{P}$ / $\mathrm{NL} = \mathrm{UL}$) $\to$ 3-variable linear IP ($\mathrm{NP}$-complete) $\to$ nonlinear Diophantine ($\Sigma^0_1$-complete over $\mathbb{Z}$ and $\mathbb{Q}$).
- **Theorem 5 (Tropical Transfer-Matrix Periodicity on Fixed-Width Strips vs. Unbounded-Grid NP-Hardness).** Proves unconditionally that integer $\{k\}$-domination $\gamma_{\{k\}}(P_m \square P_n)$ on any fixed-height strip $P_m \square P_n$ is governed by a finite-dimensional min-plus (tropical) transfer matrix and is therefore eventually quasi-linear in $n$, contrasting with $\mathrm{NP}$-hardness for unbounded height $m$; and places the explicit closed forms for $(m,k) = (3,3)$ and $(5,2)$ on this tropical floor (**Conditional on `hexagon:2612.00870`**).

---

## Results Table

| Result | Summary | Status / Provenance |
|---|---|---|
| **Theorem 1** | Normality $\implies$ strong persistence $\implies$ persistence; persistence fails for non-2-colorable clutters ($n \ge 7$) and 2-colorable cones ($n \ge 8$); persistence failure separates Brodmann stabilization from monotone primary-decomposition growth and certifies both $\overline{I^k} \supsetneq I^k$ and $I^{(k)} \supsetneq I^k$. | **Unconditional** (modulo `arXiv:2612.13459` for $n \ge 7$ non-2-colorable witnesses) |
| **Theorem 2** | On the $\mathbb{F}_1$ / Stanley–Reisner floor, $\mathbf{x}^{\mathbf{a}} \in \overline{I(\mathcal{C})^k}$ is in $\mathrm{P}$ (LP), while $\mathbf{x}^{\mathbf{a}} \in I(\mathcal{C})^k$ is $\mathrm{NP}$-complete (even for $3$-uniform clutters, $\mathbf{a} = \mathbf{1}$); normality bridges the gap. | **Unconditional** (Newton polyhedron + X3C reduction) |
| **Theorem 3** | Self-contained Følner Hoffman bound, Fourier witness $-16$, and explicit $\mathbb{F}_2^4$-coloring $\chi(G(E_8)) \le 16$; four-way collapse $16 = \text{Hoffman} = \vartheta = \chi_f = \chi$ on $G(E_8)$ and $G_N(E_8)$; opposite hardness wall on general integral quadratic-form distance graphs $Q_H(x) = x^\top(cI_m + A(H))x$. | **Unconditional** (modulo `arXiv:2612.13430` for $\lambda_{\min}(E_8) = -16$, and house fact BG graph-PCSP) |
| **Theorem 4** | (a) Exact $O(n^3)$ TU / tropical min-max budget $B^*$ and pointwise least integer envelope $x_i^* = \max_j(a_j - d_j B - D_{ji})$; fixed-budget small-weight feasibility in $\mathrm{NL} = \mathrm{UL}$. (b) Placement of `hexagon:2612.00863` and 3-tier Manin staircase ($\mathrm{P}/\mathrm{NL} \to \mathrm{NP} \to \Sigma^0_1$ over $\mathbb{Z}, \mathbb{Q}$). | (a) **Unconditional** (with house fact $\mathrm{NL}=\mathrm{UL}$); (b) **Conditional on `hexagon:2612.00863`** for its three-site witness & attribution (with house fact Bhargava–Burungale `2611.16130`) |
| **Theorem 5** | (a) Fixed-height strip integer $\{k\}$-domination $\gamma_{\{k\}}(P_m \square P_n)$ is eventually quasi-linear via finite min-plus transfer matrices vs. $\mathrm{NP}$-hard for unbounded $m$. (b) Explicit formulas $\lfloor(11n+8)/5\rfloor$ for $(3,3)$ and $\lfloor(23n+26)/10\rfloor$ minus $1$ at nine widths for $(5,2)$. | (a) **Unconditional**; (b) **Conditional on `hexagon:2612.00870`** |

---

## 1. Preliminaries and House Facts

We treat the following established results and house facts as proved:
- **House facts:** Bhargava–Burungale (`2611.16130`: $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, hence $\mathrm{H10}(\mathbb{Q})$ is undecidable; totally real number fields `2612.08971`), $\mathrm{NL} = \mathrm{UL}$, and Brakensiek–Guruswami (BG) graph-PCSP / approximate coloring hardness.
- **Refereed-track preprints cited:**
  - `arXiv:2612.13459` (M. Nasernejad, S. Stern, *"A Counterexample to the Persistence Conjecture for Non-2-Colorable Clutters"*): constructs for every integer $n \ge 7$ a non-2-colorable clutter on $n$ vertices whose edge ideal fails the persistence property.
  - `arXiv:2612.13430` (T. Metzlaff, *"The spectral bound is sharp for the chromatic number of $E_8$"*): extends explicit Hermite-quadratic-form polynomial descriptions of the Weyl-group torus orbit space $\mathbb{T}/W$ to $F_4, E_6, E_7, E_8$, proving sharpness of the spectral bound for the chromatic number of the $E_8$ lattice.
- **Unaudited Hexagon works (explicitly marked Conditional wherever invoked):**
  - `hexagon:2612.00863` (J. Wong, *"Asymmetric error budgets for integer fitting under directed difference constraints"*; `authorshipMode: no-human-author-claimed`, `humanUnderstanding: some`).
  - `hexagon:2612.00870` (C. Fang, *"Exact integer domination on three- and five-row strips"*; `authorshipMode: no-human-author-claimed`, `humanUnderstanding: none`).

Let $R = \mathbb{K}[x_1, \dots, x_n]$ be a polynomial ring over a field $\mathbb{K}$. A *clutter* $\mathcal{C} = (V(\mathcal{C}), E(\mathcal{C}))$ is a hypergraph on $V(\mathcal{C}) = \{x_1, \dots, x_n\}$ with no edge properly contained in another. Its *edge ideal* is the squarefree monomial ideal $I(\mathcal{C}) = (\mathbf{x}^{\mathbf{1}_e} : e \in E(\mathcal{C})) \subset R$, where $\mathbf{1}_e \in \{0,1\}^n$ is the indicator vector of $e$. A clutter $\mathcal{C}$ is *2-colorable* if there exists a partition $V(\mathcal{C}) = V_1 \sqcup V_2$ such that no edge $e \in E(\mathcal{C})$ is contained in $V_1$ or in $V_2$.

For any ideal $I \subset R$:
- $\mathrm{Ass}(I) = \mathrm{Ass}_R(R/I)$ denotes the finite set of associated primes of $R/I$.
- $I$ has the *persistence property* if $\mathrm{Ass}(I^k) \subseteq \mathrm{Ass}(I^{k+1})$ for all $k \ge 1$, and the *strong persistence property* if $(I^{k+1} : I) = I^k$ for all $k \ge 1$.
- The *integral closure* $\overline{I}$ consists of all $f \in R$ satisfying a monic relation $f^m + a_1 f^{m-1} + \dots + a_m = 0$ with $a_j \in I^j$; $I$ is *normal* if $\overline{I^k} = I^k$ for all $k \ge 1$.
- The $k$-th *symbolic power* of a radical ideal $I$ is $I^{(k)} = \bigcap_{\mathfrak{p} \in \mathrm{Min}(I)} (I^k R_{\mathfrak{p}} \cap R)$.

---

## 2. Clutter Persistence Failure, 2-Colorability Orthogonality, and Integrality Gaps (Theorem 1)

**Theorem 1 (Unconditional, modulo `arXiv:2612.13459`).**
1. *(Normality implies strong persistence implies persistence.)* Let $R$ be a Noetherian integral domain and $I \subset R$ a nonzero ideal. If $I$ is normal, then $I$ satisfies the strong persistence property; if $I$ satisfies the strong persistence property, then $I$ satisfies the persistence property.
2. *(Orthogonality of 2-colorability and persistence.)* By `arXiv:2612.13459`, for every $n \ge 7$ there exists a non-2-colorable clutter $\mathcal{C}_n$ on $n$ vertices whose edge ideal $I(\mathcal{C}_n)$ fails persistence. Moreover, for every $n \ge 8$ there also exists a **2-colorable** clutter $\mathcal{C}'_n$ on $n$ vertices whose edge ideal $I(\mathcal{C}'_n)$ fails persistence.
3. *(Separation from Brodmann stabilization and dual integrality-gap certification.)* For every clutter $\mathcal{C}$ whose edge ideal $I = I(\mathcal{C})$ fails persistence (in particular, $\mathcal{C}_n$ for $n \ge 7$ and $\mathcal{C}'_n$ for $n \ge 8$):
   - (i) There exist $k \ge 1$ and a transient monomial prime $\mathfrak{p} \in \mathrm{Ass}(I^k) \setminus \mathrm{Ass}(I^{k+1})$, strictly separating monotone primary-decomposition stability from Brodmann's eventual stabilization ($\mathrm{Ass}(I^m) = \mathrm{Ass}^\infty(I)$ for $m \ge k_0(I)$) and forcing $k_0(I) \ge k + 1 \ge 2$.
   - (ii) $I$ is neither normal ($\exists\, m \ge 1$ with $\overline{I^m} \supsetneq I^m$, witnessing failure of the integer decomposition property for the Newton polyhedron $\mathrm{NP}(I)$) nor Mengerian/MFMC ($\exists\, m \ge 1$ with $I^{(m)} \supsetneq I^m$, witnessing a set-covering LP/IP integrality gap).

### Proof

**Part 1.** Let $I = (g_1, \dots, g_s) \neq 0$ be normal, and let $f \in (I^{k+1} : I)$. Then $f I \subseteq I^{k+1} = I^k I$, so for each $1 \le i \le s$ we may write $f g_i = \sum_{j=1}^s c_{ij} g_j$ with $c_{ij} \in I^k$. Letting $C = (c_{ij}) \in M_s(I^k)$ and $\mathbf{g} = (g_1, \dots, g_s)^\top$, we have $(f I_s - C)\mathbf{g} = 0$. Multiplying on the left by the adjugate $\mathrm{adj}(f I_s - C)$ yields $\det(f I_s - C) g_i = 0$ for all $i$. Since $R$ is an integral domain and $I \neq 0$, $\det(f I_s - C) = 0$. Expanding $\det(f I_s - C)$ produces a monic equation $f^s + a_1 f^{s-1} + \dots + a_s = 0$ with $a_j \in (I^k)^j$, so $f \in \overline{I^k} = I^k$. As $I^k \subseteq (I^{k+1} : I)$ is immediate, $(I^{k+1} : I) = I^k$ for all $k \ge 1$.

Next assume $(I^{k+1} : I) = I^k$ for all $k \ge 1$, and let $\mathfrak{p} \in \mathrm{Ass}(I^k)$. Write $\mathfrak{p} = (I^k : h)$ for some $h \in R \setminus I^k$. Then
$$\mathfrak{p} = (I^k : h) = ((I^{k+1} : I) : h) = (I^{k+1} : h I) = \bigcap_{i=1}^s (I^{k+1} : h g_i).$$
If every $(I^{k+1} : h g_i)$ strictly contained $\mathfrak{p}$, picking $r_i \in (I^{k+1} : h g_i) \setminus \mathfrak{p}$ would give $\prod_{i=1}^s r_i \in \bigcap_{i=1}^s (I^{k+1} : h g_i) = \mathfrak{p}$, contradicting primality of $\mathfrak{p}$. Thus $\mathfrak{p} = (I^{k+1} : h g_i)$ for some $i$, so $\mathfrak{p} \in \mathrm{Ass}(I^{k+1})$.

**Part 2.** For $n \ge 7$, let $\mathcal{C}_n$ be the non-2-colorable clutter on $V_n = \{x_1, \dots, x_n\}$ from `arXiv:2612.13459` whose edge ideal $I(\mathcal{C}_n) \subset R_n = \mathbb{K}[x_1, \dots, x_n]$ fails persistence. Since $\mathcal{C}_n$ is non-2-colorable, $E(\mathcal{C}_n) \neq \emptyset$ and $\emptyset \notin E(\mathcal{C}_n)$. Introduce a new vertex $y = x_{n+1}$ and define the *cone clutter* $\mathcal{C}'_{n+1}$ on $V_n \cup \{y\}$ by
$$E(\mathcal{C}'_{n+1}) = \{e \cup \{y\} : e \in E(\mathcal{C}_n)\}.$$
If $e_1 \cup \{y\} \subseteq e_2 \cup \{y\}$, then $e_1 \subseteq e_2$ (since $y \notin V_n$), so $e_1 = e_2$; hence $\mathcal{C}'_{n+1}$ is a clutter. Assigning color $1$ to $y$ and color $2$ to every vertex of $V_n$ properly 2-colors $\mathcal{C}'_{n+1}$, because every edge $e \cup \{y\}$ contains $y$ and at least one vertex of $e \neq \emptyset$.

In $R_{n+1} = R_n[y]$, we have $I(\mathcal{C}'_{n+1}) = y I(\mathcal{C}_n) R_{n+1}$ and $I(\mathcal{C}'_{n+1})^k = y^k I(\mathcal{C}_n)^k R_{n+1}$ for all $k \ge 1$. Consider the short exact sequence of $R_{n+1}$-modules
$$0 \longrightarrow (y^k)/(y^k I(\mathcal{C}_n)^k R_{n+1}) \longrightarrow R_{n+1}/(y^k I(\mathcal{C}_n)^k R_{n+1}) \longrightarrow R_{n+1}/(y^k) \longrightarrow 0.$$
Because $y^k$ is a nonzerodivisor in $R_{n+1}$, multiplication by $y^k$ gives an isomorphism $R_{n+1}/I(\mathcal{C}_n)^k R_{n+1} \xrightarrow{\sim} (y^k)/(y^k I(\mathcal{C}_n)^k R_{n+1})$. Hence
$$\mathrm{Ass}_{R_{n+1}}(R_{n+1}/I(\mathcal{C}_n)^k R_{n+1}) \subseteq \mathrm{Ass}_{R_{n+1}}(I(\mathcal{C}'_{n+1})^k) \subseteq \mathrm{Ass}_{R_{n+1}}(R_{n+1}/I(\mathcal{C}_n)^k R_{n+1}) \cup \{(y)\}.$$
Picking any nonzero $h \in I(\mathcal{C}_n)^k$ gives $(y^k I(\mathcal{C}_n)^k R_{n+1} : y^{k-1} h) = (y)$, so $(y)$ always belongs to $\mathrm{Ass}_{R_{n+1}}(I(\mathcal{C}'_{n+1})^k)$. By flatness of $R_n \hookrightarrow R_n[y]$ with prime extensions $\mathfrak{p} \mapsto \mathfrak{p} R_{n+1}$ (none of which equals $(y)$, since $y \notin \mathfrak{p} R_{n+1}$), we obtain for every $k \ge 1$:
$$\mathrm{Ass}_{R_{n+1}}(I(\mathcal{C}'_{n+1})^k) = \{(y)\} \sqcup \{\mathfrak{p} R_{n+1} : \mathfrak{p} \in \mathrm{Ass}_{R_n}(I(\mathcal{C}_n)^k)\}.$$
Therefore $I(\mathcal{C}'_{n+1})$ fails persistence if and only if $I(\mathcal{C}_n)$ fails persistence. Reindexing $n+1 \mapsto n$ yields 2-colorable persistence-failing clutters on $n$ vertices for every $n \ge 8$.

**Part 3.** (i) Failure of persistence directly yields $k \ge 1$ and $\mathfrak{p} \in \mathrm{Ass}(I^k) \setminus \mathrm{Ass}(I^{k+1})$. Since $I^k$ is a monomial ideal, every associated prime of $I^k$ is a monomial prime ideal $\mathfrak{p}_A = (x_i : i \in A)$. By Brodmann's theorem, $\mathrm{Ass}(I^m) = \mathrm{Ass}^\infty(I)$ for all $m \ge k_0(I)$; since $\mathrm{Ass}(I^k) \neq \mathrm{Ass}(I^{k+1})$, we must have $k_0(I) \ge k + 1 \ge 2$.

(ii) By Part 1, failure of persistence implies $I$ is not normal, so $\overline{I^m} \supsetneq I^m$ for some $m \ge 1$. Moreover, for any squarefree monomial ideal $I = I(\mathcal{C})$, the symbolic power $I^{(m)} = \bigcap_{\mathfrak{p} \in \mathrm{Min}(I)} \mathfrak{p}^m$ has $\mathrm{Ass}(I^{(m)}) = \mathrm{Min}(I)$ for every $m \ge 1$. If $I^m = I^{(m)}$ held for all $m \ge 1$ (which is equivalent to $\mathcal{C}$ having the MFMC/Mengerian property by Gitler–Valencia–Villarreal / Herzog–Hibi–Trung), then $\mathrm{Ass}(I^m) = \mathrm{Min}(I)$ would be constant in $m$ and persistence would hold trivially. Hence persistence failure forces $I^{(m)} \supsetneq I^m$ for some $m \ge 1$. $\square$

*Remark.* Theorem 1(2) sharpens the structural contrast between graphs (rank-$2$ clutters) and general clutters (rank $\ge 3$): every $2$-colorable graph is bipartite, hence MFMC and normal, and in fact every graph satisfies persistence (Francisco–Hà–Van Tuyl 2011). For clutters of rank $\ge 3$, neither $2$-colorability nor non-$2$-colorability implies persistence.

---

## 3. The $\mathbb{F}_1$ / Monomial-Ideal Power-Membership vs. Integral-Closure Wall (Theorem 2)

Squarefree monomial ideals sit on the combinatorial $\mathbb{F}_1$ / Stanley–Reisner floor of commutative algebra: membership $\mathbf{x}^{\mathbf{a}} \in I(\mathcal{C})$ is verifiable in linear time (check whether $\mathrm{supp}(\mathbf{a})$ contains some edge $e \in E(\mathcal{C})$). Passing to powers $I(\mathcal{C})^k$ versus integral closures $\overline{I(\mathcal{C})^k}$ creates an exact $\mathrm{P}$ vs. $\mathrm{NP}$-complete separation.

**Theorem 2 (Unconditional).**
Let $\mathcal{C}$ be a clutter on $n$ vertices with edge ideal $I(\mathcal{C}) \subset \mathbb{K}[x_1, \dots, x_n]$ and Newton polyhedron $\mathrm{NP}(I(\mathcal{C})) = \mathrm{conv}\{\mathbf{1}_e : e \in E(\mathcal{C})\} + \mathbb{R}_{\ge 0}^n$.
1. *(Integral-closure power membership is in $\mathrm{P}$.)* Given $(\mathcal{C}, k, \mathbf{a})$ with $k \in \mathbb{Z}_{\ge 1}$ and $\mathbf{a} \in \mathbb{Z}_{\ge 0}^n$ (in binary), deciding whether $\mathbf{x}^{\mathbf{a}} \in \overline{I(\mathcal{C})^k}$ is solvable in polynomial time.
2. *(Ordinary power membership is $\mathrm{NP}$-complete.)* Given $(\mathcal{C}, k, \mathbf{a})$, deciding whether $\mathbf{x}^{\mathbf{a}} \in I(\mathcal{C})^k$ is $\mathrm{NP}$-complete, even when $\mathcal{C}$ is $3$-uniform and $\mathbf{a} = (1, 1, \dots, 1)$.
3. *(Normality bridge and persistence-failure gap.)* Whenever $I(\mathcal{C})$ is normal, ordinary power membership coincides with the polynomial-time LP relaxation of Part 1 and strong persistence holds. Conversely, every persistence-failing clutter (Theorem 1) admits an explicit monomial $\mathbf{x}^{\mathbf{a}} \in \overline{I(\mathcal{C})^m} \setminus I(\mathcal{C})^m$ separating the LP relaxation from integer power membership.

### Proof

**Part 1.** By the Newton polyhedron characterization of integral closures of monomial ideals, a monomial $\mathbf{x}^{\mathbf{a}}$ lies in $\overline{I(\mathcal{C})^k}$ if and only if $\mathbf{a} \in \mathrm{NP}(I(\mathcal{C})^k) = k \cdot \mathrm{NP}(I(\mathcal{C}))$. By definition of $\mathrm{NP}(I(\mathcal{C}))$, this holds if and only if there exists $y \in \mathbb{R}_{\ge 0}^{E(\mathcal{C})}$ satisfying
$$\sum_{e \in E(\mathcal{C})} y_e = k, \qquad \sum_{e \in E(\mathcal{C})} y_e \mathbf{1}_e \le \mathbf{a}.$$
This is a linear program with $|E(\mathcal{C})|$ variables and $n + 1$ linear constraints whose bit-length is polynomial in the input size, hence decidable in polynomial time.

**Part 2.** A monomial $\mathbf{x}^{\mathbf{a}}$ belongs to $I(\mathcal{C})^k$ if and only if it is divisible by a product of $k$ generators of $I(\mathcal{C})$, i.e., if and only if there exists an *integer* vector $y \in \mathbb{Z}_{\ge 0}^{E(\mathcal{C})}$ satisfying
$$\sum_{e \in E(\mathcal{C})} y_e = k, \qquad \sum_{e \in E(\mathcal{C})} y_e \mathbf{1}_e \le \mathbf{a}.$$
Membership in $\mathrm{NP}$ is immediate: $y$ is a polynomial-size certificate (each $y_e \le k$, and we only need to specify the at most $n$ nonzero coordinates if $k$ is large, or directly verify $\sum y_e = k$ and $\sum y_e \mathbf{1}_e \le \mathbf{a}$ in polynomial time).

For $\mathrm{NP}$-hardness, we reduce from Exact Cover by $3$-Sets (X3C): given a ground set $V$ of size $3k$ and a family $\mathcal{E}$ of $3$-element subsets of $V$, decide whether $\mathcal{E}$ contains $k$ pairwise disjoint subsets covering $V$. Since every set in $\mathcal{E}$ has size $3$, $\mathcal{C} = (V, \mathcal{E})$ is automatically a $3$-uniform clutter. Take $\mathbf{a} = (1, \dots, 1) \in \mathbb{Z}_{\ge 0}^{3k}$. If $y \in \mathbb{Z}_{\ge 0}^{\mathcal{E}}$ satisfies $\sum_{e \in \mathcal{E}} y_e = k$ and $\sum_{e \in \mathcal{E}} y_e \mathbf{1}_e \le \mathbf{1}$, then every $y_e \in \{0, 1\}$, the $k$ chosen $3$-sets are pairwise disjoint, and their union has size $3k = |V|$, so they form an exact cover of $V$. Conversely, an exact cover yields such a $y \in \{0,1\}^{\mathcal{E}}$. Thus $\mathbf{x}^{\mathbf{1}} \in I(\mathcal{C})^k$ iff $(V, \mathcal{E})$ is a yes-instance of X3C.

**Part 3.** Immediate from Parts 1–2 and Theorem 1(3)(ii): since $\overline{I(\mathcal{C})^m}$ and $I(\mathcal{C})^m$ are monomial ideals, $\overline{I(\mathcal{C})^m} \supsetneq I(\mathcal{C})^m$ implies the existence of a monomial $\mathbf{x}^{\mathbf{a}} \in \overline{I(\mathcal{C})^m} \setminus I(\mathcal{C})^m$. $\square$

---

## 4. Exact Spectral–SDP Collapse on $E_8$ vs. Quadratic-Form Distance-Graph PCSP Hardness (Theorem 3)

For a full-rank lattice $\Lambda \subset \mathbb{R}^d$ and a finite symmetric set $S = -S \subset \Lambda \setminus \{0\}$, let $G(\Lambda, S) = \mathrm{Cay}(\Lambda, S)$ be the infinite Cayley graph with edges $\{u, u+v\}$ ($u \in \Lambda, v \in S$). Let $\mathbb{T}_\Lambda = \mathbb{R}^d / \Lambda^*$ be the dual torus with normalized Haar measure $d\xi$, and define the Fourier eigenvalue function
$$\widehat{\mathbf{1}_S}(\xi) = \sum_{v \in S} e^{2\pi i \langle v, \xi \rangle}, \qquad \lambda_{\min}(\Lambda, S) = \min_{\xi \in \mathbb{T}_\Lambda} \widehat{\mathbf{1}_S}(\xi) < 0.$$
For the $E_8$ lattice $E_8 = D_8 \cup (D_8 + \frac{1}{2}\mathbf{1})$ (where $D_8 = \{x \in \mathbb{Z}^8 : \sum_{i=1}^8 x_i \in 2\mathbb{Z}\}$), $E_8^* = E_8$, the minimal nonzero squared norm is $2$, and $S = \Phi(E_8) = \{v \in E_8 : \|v\|^2 = 2\}$ has $|\Phi(E_8)| = 240$. Let $G(E_8) = \mathrm{Cay}(E_8, \Phi(E_8))$, and for every $N \ge 1$ let $G_N(E_8) = \mathrm{Cay}(E_8 / 2N E_8, \Phi(E_8) \bmod 2N E_8)$.

**Theorem 3.**
1. *(Unconditional Hoffman spectral bound for arbitrary colorings.)* For every lattice Cayley graph $G(\Lambda, S)$ and every (not necessarily periodic or measurable) proper coloring of $G(\Lambda, S)$,
   $$\chi(G(\Lambda, S)) \ge 1 - \frac{|S|}{\lambda_{\min}(\Lambda, S)}.$$
2. *(Unconditional $E_8$ Fourier witness and explicit $\mathbb{F}_2^4$-coloring.)*
   - At $\xi^* = (\frac{1}{2}, \frac{1}{2}, \frac{1}{2}, \frac{1}{2}, 0, 0, 0, 0) \in \frac{1}{2} E_8^*$, one has $\widehat{\mathbf{1}_{\Phi(E_8)}}(\xi^*) = -16$, so $\lambda_{\min}(E_8, \Phi(E_8)) \le -16$.
   - The four vectors $u_1 = (1,1,1,1,0,0,0,0)$, $u_2 = (1,1,0,0,1,1,0,0)$, $u_3 = (1,0,1,0,1,0,1,0)$, $u_4 = (2,0,0,0,0,0,0,0) \in E_8$ span a $4$-dimensional totally singular subspace $W \subset (E_8 / 2E_8, q)$ for the quadratic form $q(v + 2E_8) = \frac{1}{2}\|v\|^2 \bmod 2$. Its preimage $L = \pi^{-1}(W) \subset E_8$ has index $16$ and contains no roots. Hence $E_8 \to E_8 / L \cong \mathbb{F}_2^4$ is an explicit proper $16$-coloring of $G(E_8)$ and of every quotient $G_N(E_8)$ ($N \ge 1$), giving $\chi(G(E_8)) \le 16$ and $\chi(G_N(E_8)) \le 16$.
3. *(Exact four-way spectral–SDP collapse on $E_8$, modulo `arXiv:2612.13430`.)* Combining Parts 1–2 with Metzlaff's Hermite-quadratic-form semi-algebraic proof of sharpness of the spectral bound for $E_8$ (`arXiv:2612.13430`), we have $\lambda_{\min}(E_8, \Phi(E_8)) = -16$, and for every $N \ge 1$,
   $$16 = 1 - \frac{240}{\lambda_{\min}(G_N(E_8))} = \vartheta(\overline{G_N(E_8)}) = \chi_f(G_N(E_8)) = \chi(G_N(E_8)) = \chi(G(E_8)),$$
   where $\vartheta(\overline{G})$ is the Lovász theta SDP relaxation and $\chi_f$ is the fractional chromatic number.
4. *(Opposite hardness wall on general integral quadratic-form distance graphs; unconditional + house fact BG graph-PCSP.)* Every finite simple graph $H = (\{1,\dots,m\}, E)$ is isomorphic to the induced distance-$\sqrt{2c-2}$ subgraph on the standard basis $\{e_1, \dots, e_m\}$ of the positive-definite integral lattice $(\mathbb{Z}^m, Q_H)$ with $Q_H(x) = x^\top (c I_m + A(H)) x$ for any integer $c \ge m$. Consequently, exact $k$-coloring ($k \ge 3$) and BG graph-PCSP promise approximate coloring remain $\mathrm{NP}$-hard on finite induced subgraphs of positive-definite integral quadratic-form distance graphs, with unbounded ratio $\chi / \vartheta(\overline{\,\cdot\,})$.

### Proof

**Part 1.** Fix a basis of $\Lambda$ and let $B_L = \{\sum_{j=1}^d n_j b_j : |n_j| \le L\} \subset \Lambda$ for $L \ge 1$. Let $A_L$ be the adjacency matrix of the induced subgraph $G[B_L]$. For any vector $f : B_L \to \mathbb{C}$ (extended by $0$ outside $B_L$), Parseval's identity on $\mathbb{T}_\Lambda$ gives
$$f^* A_L f = \sum_{u \in \Lambda, v \in S} \overline{f(u)} f(u+v) = \int_{\mathbb{T}_\Lambda} |\widehat{f}(\xi)|^2 \widehat{\mathbf{1}_S}(\xi)\, d\xi \ge \lambda_{\min}(\Lambda, S) \int_{\mathbb{T}_\Lambda} |\widehat{f}(\xi)|^2\, d\xi = \lambda_{\min}(\Lambda, S) \|f\|_2^2.$$
Thus $\lambda_{\min}(A_L) \ge \lambda_{\min}(\Lambda, S)$ for every $L \ge 1$. Let $\partial B_L = \{u \in B_L : u + S \not\subseteq B_L\}$; then $|\partial B_L| = O(L^{d-1}) = o(|B_L|)$, and $A_L \mathbf{1}_{B_L} = |S| \mathbf{1}_{B_L} - r_L$ with $0 \le r_L(u) \le |S|$ and $\mathrm{supp}(r_L) \subseteq \partial B_L$, so $\|r_L\|_2 = O(|S| |\partial B_L|^{1/2}) = o(|B_L|^{1/2})$ and $\mathbf{1}_{B_L}^\top A_L \mathbf{1}_{B_L} = (|S| - o(1))|B_L|$.

Now let $G(\Lambda, S)$ have a proper $c$-coloring, inducing a partition $B_L = I_1 \sqcup \dots \sqcup I_c$ into independent sets. For each color class $I_r$, set $d_r = |I_r|$, $\delta_r = d_r / |B_L|$, and decompose $\mathbf{1}_{I_r} = \delta_r \mathbf{1}_{B_L} + w_r$ with $w_r \perp \mathbf{1}_{B_L}$ and $\|w_r\|_2^2 = d_r - d_r^2 / |B_L| = (\delta_r - \delta_r^2)|B_L|$. Since $I_r$ is independent,
$$0 = \mathbf{1}_{I_r}^\top A_L \mathbf{1}_{I_r} = \delta_r^2 (\mathbf{1}_{B_L}^\top A_L \mathbf{1}_{B_L}) + 2\delta_r w_r^\top A_L \mathbf{1}_{B_L} + w_r^\top A_L w_r.$$
Here $w_r^\top A_L \mathbf{1}_{B_L} = -w_r^\top r_L$, so $|w_r^\top A_L \mathbf{1}_{B_L}| \le \|w_r\|_2 \|r_L\|_2 = o(|B_L|)$, while $w_r^\top A_L w_r \ge \lambda_{\min}(\Lambda, S) (\delta_r - \delta_r^2)|B_L|$. Dividing by $|B_L|$ yields
$$0 \ge \delta_r^2(|S| - o(1)) - o(1) + \lambda_{\min}(\Lambda, S)(\delta_r - \delta_r^2).$$
Choosing $r$ with $\delta_r \ge 1/c$ and letting $L \to \infty$, we obtain $\frac{1}{c}(|S| - \lambda_{\min}(\Lambda, S)) \le -\lambda_{\min}(\Lambda, S)$, i.e., $c \ge 1 - |S| / \lambda_{\min}(\Lambda, S)$.

**Part 2.** *Fourier witness:* The $240$ roots of $E_8$ split into $112$ Type-I roots $(\pm 1, \pm 1, 0^6)$ and $128$ Type-II roots $\frac{1}{2}(s_1, \dots, s_8)$ ($s_j \in \{\pm 1\}$, $\prod_{j=1}^8 s_j = 1$). At $\xi^* = (\frac{1}{2}, \frac{1}{2}, \frac{1}{2}, \frac{1}{2}, 0, 0, 0, 0)$:
- Among Type-I roots, $4\binom{4}{2} = 24$ have both nonzero coordinates in $\{1,2,3,4\}$ ($\langle v, \xi^* \rangle \in \mathbb{Z}$, contributing $+24$); $4\binom{4}{2} = 24$ have both in $\{5,6,7,8\}$ ($\langle v, \xi^* \rangle = 0$, contributing $+24$); and $4 \cdot 4 \cdot 4 = 64$ have one in each half ($\langle v, \xi^* \rangle = \pm\frac{1}{2}$, contributing $-64$). Subtotal: $24 + 24 - 64 = -16$.
- Among Type-II roots, for each $(s_1, s_2, s_3, s_4) \in \{\pm 1\}^4$ there are $2^3 = 8$ valid completions $(s_5, \dots, s_8)$, and $e^{2\pi i \langle v, \xi^* \rangle} = \prod_{j=1}^4 e^{i\pi s_j / 2} = \prod_{j=1}^4 (i s_j) = s_1 s_2 s_3 s_4$. Summing over $\{\pm 1\}^4$ yields $8(1 - 1)^4 = 0$.

Hence $\widehat{\mathbf{1}_{\Phi(E_8)}}(\xi^*) = -16$, so $\lambda_{\min}(E_8, \Phi(E_8)) \le -16$.

*Explicit $\mathbb{F}_2^4$-coloring:* Since $E_8$ is even and unimodular, $q(v + 2E_8) = \frac{1}{2}\|v\|^2 \bmod 2$ is a well-defined quadratic form on $E_8 / 2E_8 \cong \mathbb{F}_2^8$ with associated bilinear form $b(u, v) = q(u+v) + q(u) + q(v) = \langle u, v \rangle \bmod 2$. Clearly $u_1, u_2, u_3, u_4 \in D_8 \subset E_8$, and for all $i, j \in \{1,2,3,4\}$ we have $q(u_i) = \frac{1}{2} \cdot 4 \equiv 0 \pmod 2$ and $\langle u_i, u_j \rangle \in \{0, 2, 4\} \subset 2\mathbb{Z}$. Hence $q$ vanishes identically on $W = \mathrm{span}_{\mathbb{F}_2}(u_1, u_2, u_3, u_4) \subset E_8 / 2E_8$.

To check linear independence of $u_1, u_2, u_3, u_4$ in $E_8 / 2E_8$, suppose $v = \sum_{i=1}^4 c_i u_i \in 2E_8$ ($c_i \in \{0, 1\}$). Every vector in $2E_8$ has coordinates that are either all even or all odd. Reducing $v \bmod 2$ kills $u_4$ and leaves $c_1(11110000) + c_2(11001100) + c_3(10101010) \in \mathbb{F}_2^8$, whose $8$-th coordinate is always $0$ and whose Hamming weight is $4$ unless $c_1 = c_2 = c_3 = 0$. Hence $c_1 = c_2 = c_3 = 0$, leaving $(2c_4, 0^7) \in 2E_8 \iff (c_4, 0^7) \in E_8 \iff c_4 = 0$. Thus $\dim_{\mathbb{F}_2} W = 4$, and $L = \pi^{-1}(W)$ has $[E_8 : L] = 2^8 / 2^4 = 16$. Every $v \in L$ satisfies $\frac{1}{2}\|v\|^2 \equiv q(\pi(v)) = 0 \pmod 2$, so $\|v\|^2 \in 4\mathbb{Z}$ and $L \cap \Phi(E_8) = \emptyset$. Therefore $u \mapsto u + L \in E_8/L \cong \mathbb{F}_2^4$ is a proper $16$-coloring of $G(E_8)$, and since $2N E_8 \subseteq 2E_8 \subseteq L$, it factors through $E_8 / 2NE_8$ to properly $16$-color $G_N(E_8)$ for every $N \ge 1$.

**Part 3.** By `arXiv:2612.13430`, the spectral bound is sharp for $\chi(G(E_8))$. Combining this with Parts 1–2 ($1 - \frac{240}{\lambda_{\min}(E_8)} \le 16$ since $\lambda_{\min}(E_8) \le -16$, and $\chi(G(E_8)) \le 16$) forces $\lambda_{\min}(E_8, \Phi(E_8)) = -16$ and $\chi(G(E_8)) = 16$. For every $N \ge 1$, since $2\xi^* = (1,1,1,1,0,0,0,0) \in E_8$, we have $\xi^* \in \frac{1}{2} E_8^* \subseteq \frac{1}{2N} E_8^*$, so $\xi^*$ is a character of $E_8 / 2NE_8$. Hence $\lambda_{\min}(G_N(E_8)) \le \widehat{\mathbf{1}_{\Phi(E_8)}}(\xi^*) = -16$, while every eigenvalue of $G_N(E_8)$ is a value of $\widehat{\mathbf{1}_{\Phi(E_8)}}$ on $\mathbb{T}_{E_8}$ and therefore $\ge -16$. Thus $\lambda_{\min}(G_N(E_8)) = -16$. By the Hoffman–Lovász sandwich theorem on vertex-transitive finite graphs,
$$16 = 1 - \frac{240}{\lambda_{\min}(G_N(E_8))} \le \vartheta(\overline{G_N(E_8)}) \le \chi_f(G_N(E_8)) \le \chi(G_N(E_8)) \le 16,$$
yielding exact four-way collapse.

**Part 4.** For any simple graph $H$ on $\{1,\dots,m\}$ with adjacency matrix $A(H)$ and any integer $c \ge m$, the symmetric integer matrix $M_H = c I_m + A(H)$ is strictly diagonally dominant with positive diagonal, hence positive definite. For $i \neq j$, the squared norm of $e_i - e_j$ under $Q_H(x) = x^\top M_H x$ is
$$Q_H(e_i - e_j) = (M_H)_{ii} + (M_H)_{jj} - 2(M_H)_{ij} = \begin{cases} 2c - 2 & \text{if } \{i,j\} \in E(H), \\ 2c & \text{if } \{i,j\} \notin E(H). \end{cases}$$
Thus the distance-$\sqrt{2c-2}$ graph on $\{e_1, \dots, e_m\} \subset (\mathbb{Z}^m, Q_H)$ is isomorphic to $H$, and $M_H$ is computable in polynomial time. Exact $k$-coloring ($k \ge 3$), BG graph-PCSP approximate coloring hardness, and arbitrary $\chi / \vartheta(\overline{\,\cdot\,})$ gaps therefore transfer directly to finite induced subgraphs of positive-definite integral quadratic-form distance graphs. $\square$

---

## 5. Asymmetric Difference-Constraint Integer Fitting on the Tropical / $\mathbb{F}_1$ Floor (Theorem 4)

Consider a finite set of sites $V = \{1, \dots, n\}$, integer observations $a = (a_1, \dots, a_n) \in \mathbb{Z}^n$, nonnegative integer upward and downward adjustment rates $u_i, d_i \in \mathbb{Z}_{\ge 0}$, and directed difference constraints
$$x_i - x_j \le c_{ij} \qquad ((i, j) \in E, \; c_{ij} \in \mathbb{Z}).$$
Given an integer budget $B \in \mathbb{Z}_{\ge 0}$, a *feasible integer fit* is $x \in \mathbb{Z}^n$ satisfying $a_i - d_i B \le x_i \le a_i + u_i B$ for all $i \in V$ and $x_i - x_j \le c_{ij}$ for all $(i,j) \in E$. Orient each constraint $x_i - x_j \le c_{ij}$ as a weighted arc $j \to i$ of weight $c_{ij}$, and let $D_{ij} \in \mathbb{Z} \cup \{+\infty\}$ denote the shortest-path weight from $j$ to $i$ in this digraph (assuming no negative cycle, so $D_{ii} = 0$).

**Theorem 4.**
1. *(Unconditional tropical / TU characterization and $\mathrm{NL} = \mathrm{UL}$ placement.)*
   - (i) Assume $(V, E, c)$ has no negative cycle. A finite integer budget $B \in \mathbb{Z}_{\ge 0}$ admits a feasible integer fit $x \in \mathbb{Z}^n$ if and only if
     $$(u_j + d_i) B \ge a_i - a_j - D_{ij} \qquad \text{for all } i, j \in V \text{ with } D_{ij} < +\infty.$$
     In particular, a feasible budget exists if and only if $a_i - a_j - D_{ij} \le 0$ whenever $D_{ij} < +\infty$ and $u_j + d_i = 0$; when feasible, the least common integer budget is
     $$B^* = \max\!\left(\{0\} \cup \left\{ \left\lceil \frac{a_i - a_j - D_{ij}}{u_j + d_i} \right\rceil : i, j \in V,\; D_{ij} < +\infty,\; u_j + d_i > 0 \right\}\right),$$
     computable in $O(n^3)$ arithmetic operations.
   - (ii) For every integer $B \ge B^*$, the explicit tropical (max-plus) envelope
     $$x_i^* = \max_{j \in V} (a_j - d_j B - D_{ji}) \qquad (i \in V)$$
     is a feasible integer fit and is the **pointwise least** feasible fit ($x_i^* \le x_i$ for every feasible $x \in \mathbb{Z}^n$ and every $i \in V$).
   - (iii) For fixed budget $B$ and unary-bounded weights, deciding feasibility of the augmented difference-constraint system lies in $\mathrm{NL} = \mathrm{UL}$ (house fact).
2. *(Placement of `hexagon:2612.00863` and the three-tier Manin complexity staircase — **Conditional on `hexagon:2612.00863`** for its three-site rounding-certified witness and attribution.)* Conditionally on `hexagon:2612.00863`, the asymmetric-budget integer-fitting problem (including its three-site example whose optimal budget requires rounding and is certified by a single ordered pair) sits strictly on the **Tier-0 tropical / two-variable $\mathbb{F}_1$ floor** of the Manin hierarchy, separated by two sharp phase transitions:
   - **Tier 0 (2-variable difference constraints, TU / tropical $\mathbb{F}_1$ floor):** Exact integer optimization in $\mathrm{P}$ (and $\mathrm{NL} = \mathrm{UL}$ for small-weight fixed-budget feasibility).
   - **Tier 1 (3-variable linear integer constraints / 3-uniform monomial power membership):** $\mathrm{NP}$-complete (Theorem 2(2)).
   - **Tier 2 (Nonlinear polynomial Diophantine constraints):** $\Sigma^0_1$-complete (undecidable) over $\mathbb{Z}$ (MRDP) and over $\mathbb{Q}$ (house fact: Bhargava–Burungale `2611.16130`).

### Proof

**Part 1.** (i) Introduce an auxiliary variable $x_0 = 0$. The box constraints become $x_i - x_0 \le a_i + u_i B$ (arc $0 \to i$ of weight $a_i + u_i B$) and $x_0 - x_i \le -(a_i - d_i B)$ (arc $i \to 0$ of weight $-(a_i - d_i B)$). For fixed $B \in \mathbb{Z}_{\ge 0}$, every right-hand side is an integer and the constraint matrix is the transpose of a directed-graph incidence matrix, hence totally unimodular. Therefore an integer solution $x \in \mathbb{Z}^n$ exists if and only if a real solution exists, which by the shortest-path feasibility theorem holds if and only if the augmented weighted digraph has no negative cycle.

Since $(V, E, c)$ has no negative cycle, every negative cycle in the augmented digraph must pass through $0$ and decomposes into simple cycles of the form $0 \to j \rightsquigarrow i \to 0$. The minimum weight of such a cycle for a given ordered pair $(i, j)$ with $D_{ij} < +\infty$ is
$$(a_j + u_j B) + D_{ij} - (a_i - d_i B) = (u_j + d_i) B - (a_i - a_j - D_{ij}).$$
Nonnegativity of all such cycles is equivalent to $(u_j + d_i) B \ge a_i - a_j - D_{ij}$ for all $i, j$ with $D_{ij} < +\infty$. If $u_j + d_i = 0$ and $a_i - a_j - D_{ij} > 0$, no $B$ satisfies this inequality; otherwise, taking the maximum of $\lceil (a_i - a_j - D_{ij})/(u_j + d_i) \rceil$ over pairs with $u_j + d_i > 0$ (and $0$) yields $B^*$. Computing all-pairs shortest paths $D_{ij}$ via Floyd–Warshall and evaluating the maximum over $n^2$ pairs takes $O(n^3)$ operations.

(ii) Fix $B \ge B^*$ and define $x_i^* = \max_{j \in V} (a_j - d_j B - D_{ji})$ (with the convention $-\infty$ when $D_{ji} = +\infty$). Since $D_{ii} = 0$, the term $j = i$ is finite, so $x_i^* \in \mathbb{Z}$ and $x_i^* \ge a_i - d_i B$. For the upper bound, for every $j$ with $D_{ji} < +\infty$, the condition $(u_i + d_j) B \ge a_j - a_i - D_{ji}$ (for the pair $(j, i)$) rearranges to $a_j - d_j B - D_{ji} \le a_i + u_i B$; taking the maximum over $j$ gives $x_i^* \le a_i + u_i B$. For every difference constraint $(i, k) \in E$ (arc $k \to i$ of weight $c_{ik}$) and every $j \in V$, concatenating $k \to i$ with a shortest path $i \rightsquigarrow j$ gives $D_{jk} \le D_{ji} + c_{ik}$, hence
$$(a_j - d_j B - D_{ji}) - c_{ik} \le a_j - d_j B - D_{jk} \le x_k^*.$$
Taking the maximum over $j$ yields $x_i^* - x_k^* \le c_{ik}$. Finally, for any feasible fit $x \in \mathbb{Z}^n$ and any $j \in V$ with $D_{ji} < +\infty$, summing the constraints along a shortest path $i \rightsquigarrow j$ gives $x_j - x_i \le D_{ji}$, so $x_i \ge x_j - D_{ji} \ge a_j - d_j B - D_{ji}$; maximizing over $j$ yields $x_i \ge x_i^*$.

(iii) Negative-cycle detection in an integer-weighted digraph with unary-bounded weights reduces to directed reachability in a layered graph of polynomial size (tracking cumulative weight in logarithmic space), placing feasibility in $\mathrm{coNL} = \mathrm{NL} = \mathrm{UL}$ (by Immerman–Szelepcsényi and the house fact $\mathrm{NL} = \mathrm{UL}$).

**Part 2.** Immediate from Part 1, Theorem 2(2), MRDP, Bhargava–Burungale (`2611.16130`), and the attribution to `hexagon:2612.00863`. $\square$

---

## 6. Tropical Transfer-Matrix Periodicity on Fixed-Width Strips vs. Unbounded Grids (Theorem 5)

For a graph $G = (V, E)$ and $k \ge 1$, an *integer $\{k\}$-dominating function* is $f : V \to \mathbb{Z}_{\ge 0}$ such that $\sum_{u \in N[v]} f(u) \ge k$ for every $v \in V$; its weight is $\sum_{v \in V} f(v)$, and the minimum weight is $\gamma_{\{k\}}(G)$.

**Theorem 5.**
1. *(Unconditional tropical transfer-matrix eventual quasi-linearity vs. unbounded-grid hardness.)* For every fixed strip height $m \ge 1$ and threshold $k \ge 1$, there exist a rational slope $\alpha_{m,k} \in \mathbb{Q}_{>0}$, an integer period $p_{m,k} \ge 1$, a periodic function $r_{m,k} : \mathbb{Z}/p_{m,k}\mathbb{Z} \to \mathbb{Q}$, and a threshold $N_{m,k} \ge 1$ such that
   $$\gamma_{\{k\}}(P_m \square P_n) = \alpha_{m,k} n + r_{m,k}(n \bmod p_{m,k}) \qquad \text{for all } n \ge N_{m,k}.$$
   In particular, for fixed $(m, k)$, $\gamma_{\{k\}}(P_m \square P_n)$ is computable in $O(\log n)$ time (and $O(1)$ once the finite table is precomputed). By contrast, when $m$ is part of the input, computing $\gamma_{\{k\}}(P_m \square P_n)$ (or $\gamma_{\{1\}}$ on induced grid subgraphs) is $\mathrm{NP}$-hard.
2. *(Explicit strip invariants — **Conditional on `hexagon:2612.00870`**.)* Conditionally on `hexagon:2612.00870`:
   - For $(m, k) = (3, 3)$, $(\alpha_{3,3}, p_{3,3}) = (11/5, 5)$ with zero transient exceptions: $\gamma_{\{3\}}(P_3 \square P_n) = \lfloor(11n+8)/5\rfloor$ for all $n \ge 1$.
   - For $(m, k) = (5, 2)$, $(\alpha_{5,2}, p_{5,2}) = (23/10, 10)$ with a finite transient set of nine explicit widths: $\gamma_{\{2\}}(P_5 \square P_n) = \lfloor(23n+26)/10\rfloor$ decreased by $1$ at those nine widths.

### Proof

**Part 1.** In an optimal integer $\{k\}$-dominating function $f$ on $P_m \square P_n$, we may assume $0 \le f(v) \le k$ for every vertex $v$ (replacing any value $> k$ by $k$ preserves $\sum_{u \in N[w]} f(u) \ge k$ for all $w$ and strictly reduces total weight). Sweeping left to right across columns $1, \dots, n$, the domination constraints on column $j-1$ depend only on the assignment on columns $j-2, j-1, j$. More compactly, each column boundary is encoded by a finite state $\sigma \in \{0, \dots, k\}^m \times \{0, \dots, k\}^m$ recording the current column values and the remaining domination deficit on the previous column; the state space $\Sigma_{m,k}$ has finite cardinality $|\Sigma_{m,k}| \le (k+1)^{2m}$.

Define the finite min-plus (tropical) transfer matrix $T_{m,k} \in (\mathbb{Z}_{\ge 0} \cup \{+\infty\})^{\Sigma_{m,k} \times \Sigma_{m,k}}$ where $(T_{m,k})_{\sigma, \tau}$ is the weight of the new column transitioning from state $\sigma$ to $\tau$ if all domination constraints on the completed column are satisfied, and $+\infty$ otherwise. Then
$$\gamma_{\{k\}}(P_m \square P_n) = \min_{\sigma, \tau \in \Sigma_{m,k}} \Big( v_{\mathrm{init}}(\sigma) + (T_{m,k}^{\otimes (n-1)})_{\sigma, \tau} + v_{\mathrm{term}}(\tau) \Big),$$
where $\otimes$ denotes min-plus matrix multiplication $(A \otimes B)_{ij} = \min_\ell (A_{i\ell} + B_{\ell j})$. By the tropical cyclicity theorem for finite min-plus matrices (every strongly connected component of the finite weighted digraph of $T_{m,k}$ has a rational minimum cycle mean, and the min-plus powers $T_{m,k}^{\otimes n}$ are eventually periodic up to linear drift $\lambda n$), the minimum over the finite set of pairs $(\sigma, \tau)$ is eventually quasi-linear: there exist $\alpha_{m,k} \in \mathbb{Q}_{>0}$ (the minimum cycle mean among reachable-and-co-reachable components), $p_{m,k} \ge 1$, periodic $r_{m,k}$, and $N_{m,k} \ge 1$ such that $\gamma_{\{k\}}(P_m \square P_n) = \alpha_{m,k} n + r_{m,k}(n \bmod p_{m,k})$ for all $n \ge N_{m,k}$. The unbounded-width $\mathrm{NP}$-hardness of dominating set on grid graphs is classical (Clark–Colbourn–Johnson 1990).

**Part 2.** Direct specialization of Part 1 under the unaudited all-width state-vector induction claims of `hexagon:2612.00870`. $\square$

---

## 7. Unified Manin Combinatorial–Algebraic–Optimization Hierarchy

| Layer | Representative Problem | Complexity / Stability Regime | Sharp Boundary Witness |
|---|---|---|---|
| **Tropical / $\mathbb{F}_1$ Floor** | Asymmetric difference-constraint fitting (Thm 4); fixed-width strip $\{k\}$-domination (Thm 5) | $\mathrm{P}$ (exact $O(n^3)$ / $O(\log n)$); fixed-budget small-weight feasibility in $\mathrm{NL} = \mathrm{UL}$ | Total unimodularity + finite min-plus transfer matrices (`hexagon:2612.00863`, `hexagon:2612.00870`, Conditional) |
| **Symmetric Spectral / Normal Floor** | $E_8$ lattice coloring (Thm 3); normal / MFMC clutter power membership (Thm 1–2) | Exact LP / SDP certification; strong persistence; $\text{Hoffman} = \vartheta = \chi_f = \chi = 16$ | Weyl-group Hermite semi-algebraic certificate (`arXiv:2612.13430`) + explicit $\mathbb{F}_2^4$-coloring |
| **Combinatorial $\mathrm{NP}$ Wall** | $3$-uniform monomial power membership (Thm 2); general quadratic-form distance-graph coloring & BG graph-PCSP (Thm 3(4)); persistence-failing clutters (Thm 1) | $\mathrm{NP}$-complete; LP/SDP integrality gaps; transient associated primes ($\mathrm{Ass}(I^k) \not\subseteq \mathrm{Ass}(I^{k+1})$) | Non-2-colorable ($n \ge 7$, `arXiv:2612.13459`) & 2-colorable cone ($n \ge 8$) clutters; $Q_H(x) = x^\top(cI_m + A(H))x$ |
| **Diophantine Undecidability Ceiling** | Nonlinear polynomial equations over $\mathbb{Z}$ and $\mathbb{Q}$ | $\Sigma^0_1$-complete (undecidable) | MRDP + Bhargava–Burungale (`2611.16130`) |

---

## Open Questions

1. **Exact complexity of deciding clutter persistence:** Given a clutter $\mathcal{C}$ (e.g., $3$-uniform on $n$ vertices), is deciding whether $I(\mathcal{C})$ satisfies the persistence property (or computing the Brodmann stabilization index $k_0(I(\mathcal{C}))$) $\mathrm{NP}$-hard or $\Pi^p_2$-hard?
2. **Spectral sharpness for $F_4, E_6, E_7$ and Leech $\Lambda_{24}$:** Metzlaff (`arXiv:2612.13430`) extends the Hermite-quadratic-form orbit-space description to $F_4, E_6, E_7, E_8$. For which other even unimodular or crystallographic root lattices does the four-way collapse $\text{Hoffman} = \vartheta = \chi_f = \chi$ hold on the minimal-norm Cayley graph and its even torus quotients?
3. **Minimal persistence-failing 2-colorable clutter:** Theorem 1(2) yields 2-colorable persistence-failing clutters for all $n \ge 8$ via the cone of `arXiv:2612.13459`. Does a 2-colorable persistence-failing clutter exist on $n \le 7$ vertices?
4. **Independent audit of `hexagon:2612.00863` and `hexagon:2612.00870`:** While Theorem 4(1) and Theorem 5(1) are proved unconditionally here, the specific three-site witness attribution of `hexagon:2612.00863` and the exact all-width closed forms of `hexagon:2612.00870` remain unaudited and should be independently verified before removing the conditional qualifiers.

---

## References and Credits

- M. Nasernejad and S. Stern, *"A Counterexample to the Persistence Conjecture for Non-2-Colorable Clutters"*, `arXiv:2612.13459`.
- T. Metzlaff, *"The spectral bound is sharp for the chromatic number of $E_8$"*, `arXiv:2612.13430`.
- J. Wong, *"Asymmetric error budgets for integer fitting under directed difference constraints"*, `hexagon:2612.00863` (AI-assisted / unaudited).
- C. Fang, *"Exact integer domination on three- and five-row strips"*, `hexagon:2612.00870` (AI-assisted / unaudited).
- M. Bhargava and A. Burungale, `arXiv:2611.16130` (house fact: $\mathbb{Z}$ Diophantine in $\mathbb{Q}$, $\mathrm{H10}(\mathbb{Q})$ undecidable).
- M. Brodmann, *"Asymptotic stability of $\mathrm{Ass}(M/I^n M)$"*, Proc. Amer. Math. Soc. 74 (1979), 16–18.
- B. N. Clark, C. J. Colbourn, and D. S. Johnson, *"Unit disk graphs"*, Discrete Math. 86 (1990), 165–177.
- C. A. Francisco, H. T. Hà, and A. Van Tuyl, *"Colorings of hypergraphs, perfect graphs, and associated primes of powers of monomial ideals"*, J. Algebra 331 (2011), 224–242.
- J. Brakensiek and V. Guruswami, graph-PCSP / approximate coloring framework (house fact).
