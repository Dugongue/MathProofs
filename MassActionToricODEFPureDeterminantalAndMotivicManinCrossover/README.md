# Mass-Action Toric ODEs, $F$-Pure Thresholds of Cogenerated Determinantal Rings, $G$-Cellular Motivic Spaces, and the Manin Hierarchy

**Status:** Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts.

---

## Overview

This package establishes a unified set of crossover theorems linking four recent arXiv preprints with the Manin programme on the toric ($\mathbb{F}_1$) versus bilinear/determinantal ($\mathrm{BLIN}$) decidability wall, characteristic-$p$ singularity thresholds, and equivariant motivic cellularity:

1. **Global convergence of weakly reversible deficiency-zero mass-action systems** — Jiangtao Liu and Pengtao Huang, `arXiv:2612.13307`.
2. **Bounds for the $F$-pure threshold of cogenerated determinantal rings** — Justin Fong, `arXiv:2612.12059`.
3. **$G$-cellular motivic spaces** — Joshua Ham and Mircea Voineagu, `arXiv:2612.12265`.
4. **The Künneth formula for preprojective stacks and integral slope factorization for the twisted Hall product** — Yehao Zhou and Tianqing Zhu, `arXiv:2612.13185`.

Across these three axes, we prove sharp unconditional theorems (modulo the cited preprints and house facts) establishing:

- **The Dynamical $\mathbb{F}_1$ / Toric Floor**: Weakly reversible deficiency-zero mass-action systems (`arXiv:2612.13307`) are certified in polynomial time, have globally asymptotically stable unique positive equilibria in every stoichiometric compatibility class, and have purely binomial (length-$2$ blueprint) positive steady-state ideals whose positive $\mathbb{Q}$-equilibrium problem is decidable — whereas breaking weak reversibility at $\delta = 0$ eliminates all positive equilibria, breaking $\delta = 0$ at $\delta = 1$ (Schlögl network) already introduces length-$\ge 3$ multi-stationarity, and unrestricted deficiency yields $\Sigma^0_1$-completeness of positive $\mathbb{Q}$-equilibrium existence (via an explicit catalytic mass-action realization and Bhargava–Burungale `2611.16130`), paralleling $\Sigma^0_1$-completeness of general polynomial ODE global asymptotic stability (`arXiv:2610.12434`).
- **The Characteristic-$p$ Determinantal $F$-Pure Threshold & Point-Count Floor**: For every standard graded $F$-pure Cohen–Macaulay ring $R$ of dimension $d \ge 1$ over a perfect field of characteristic $p > 0$, we give a direct local-cohomology proof that $\operatorname{fpt}(\mathfrak{m}_R) \le -a(R) = d - \operatorname{reg}(R)$. Combining this with Fong's explicit combinatorial $a$-invariant formulas and $\operatorname{fpt}$ bounds for cogenerated determinantal rings (`arXiv:2612.12059`) yields explicit regularity upper bounds and a sharp Chevalley–Warning / coherent-Lefschetz $\mathbb{F}_q$-point congruence $|Y(\mathbb{F}_q)| \equiv 1 \pmod{p}$ for all complete intersections $Y = X_\gamma \cap V(F_1, \dots, F_r)$ of degree sum $< -a(R)$ (and a fortiori $< \operatorname{fpt}(\mathfrak{m}_R)$), calibrating the determinantal Fano fourfold $V(I_3(M)) \subset \mathbb{P}^8_{\mathbb{F}_q}$ against the characteristic-$0$ determinantal $\Sigma^0_1$-completeness wall (`PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`, Theorem 3.1).
- **Equivariant Cellularity Obstructions vs. Stacky Künneth Rigidity**: Combining Ham–Voineagu (`arXiv:2612.12265`), Neeman's compact-generation theorem, and Bondarko's Chow weight structure, we prove that any smooth complex projective $G$-variety ($G$ finite abelian) with $\mathrm{Griff}^r(X) \neq 0$ for some $r \ge 2$ fails to be stably $G$-cellular in $\mathrm{SH}^G(\mathbb{C})$ and admits no $G$-equivariant affine paving — separating the universal cellularity of $\mathrm{KGL}_G$ (`arXiv:2612.12265`) and the $m$-fold integral Künneth / slope-factorization rigidity of derived preprojective bilinear-matrix stacks (`arXiv:2612.13185`) from non-Tate geometric Griffiths obstructions on rationally connected Mori fibre spaces (`arXiv:2612.13540`) and $G$-equivariant rational fivefolds invisible modulo $(\mathbb{L}, \mathbb{L}_\chi)$ in $K_0^G(\mathrm{Var}_\mathbb{C})$.

---

## Summary of Main Results

| Result | Statement (Summary) | Provenance / Hypotheses |
|---|---|---|
| **Theorem 1.1** | **Polynomial-Time Certification and Binomial/Toric $\mathbb{F}_1$ Floor for Weakly Reversible $\delta = 0$ Mass-Action Systems**: Certifying weak reversibility and $\delta = 0$ is in $\mathrm{P}$; on all such networks with $\kappa \in \mathbb{R}_{>0}^{\mathcal{R}}$, global existence, uniqueness, and $\mathrm{GAS}$ of a positive equilibrium in every compatibility class hold unconditionally (`arXiv:2612.13307`), making $\mathrm{GAS}_{\mathrm{WR},\delta=0} \in \mathrm{P}$; the positive equilibrium locus is cut out by purely binomial (length-$2$) equations $c^{y_i - y_j} = v_i / v_j$, making positive $\mathbb{Q}$-equilibrium existence decidable (and in $\mathrm{NP} \cap \mathrm{coNP}$). | Unconditional modulo `arXiv:2612.13307` |
| **Theorem 1.2** | **Exact Structural Transition Beyond Weak Reversibility and $\delta = 0$**: (1) At $\delta = 0$, a mass-action system with $\kappa \in \mathbb{R}_{>0}^{\mathcal{R}}$ admits a positive equilibrium iff it is weakly reversible (direct directed-Laplacian proof). (2) At $\delta = 1$ with weak reversibility (Schlögl network), cubic (length-$\ge 3$) steady states admit $3$ positive equilibria in one compatibility class, breaking binomiality and $\mathrm{GAS}$. (3) At unrestricted deficiency with $\kappa \in \mathbb{Z}_{>0}^{\mathcal{R}}$, deciding positive $\mathbb{Q}$-equilibrium existence is $\Sigma^0_1$-complete via an explicit catalytic mass-action realization $\dot{u}_j = \dot{v}_j = 0$, $\dot{w} = w \cdot Q(\mathbf{u}-\mathbf{v})$. | Unconditional modulo Bhargava–Burungale (`2611.16130`) |
| **Theorem 2.1** | **Universal $\operatorname{fpt}$–$a$-Invariant–Regularity Bound for Standard Graded $F$-Pure Cohen–Macaulay Rings**: For any standard graded $F$-pure Cohen–Macaulay ring $R$ of dimension $d \ge 1$ over a perfect field of characteristic $p > 0$, $\operatorname{fpt}(\mathfrak{m}_R) \le -a(R) = d - \operatorname{reg}(R)$. Applied to cogenerated determinantal rings (`arXiv:2612.12059`), combinatorial lower bounds on $\operatorname{fpt}(\mathfrak{m}_R)$ yield explicit upper bounds on $\operatorname{reg}(R)$ and strict negativity $a(R) < 0$. | Unconditional (applied to `arXiv:2612.12059`) |
| **Theorem 2.2** | **Characteristic-$p$ $\mathbb{F}_q$-Point Congruence Threshold for Cogenerated Determinantal Complete Intersections**: For $R = \mathbb{F}_q[X]/I_\gamma$ (`arXiv:2612.12059`) of dimension $d \ge 2$ and any homogeneous regular sequence $F_1, \dots, F_r$ ($r \le d - 2$) of degrees $\sum d_j < -a(R)$ (a fortiori $< \operatorname{fpt}(\mathfrak{m}_R)$), $Y = X_\gamma \cap V(F_1, \dots, F_r)$ satisfies $H^{>0}(Y, \mathcal{O}_Y) = 0$ and $|Y(\mathbb{F}_q)| \equiv 1 \pmod{p}$. Calibrates $V(I_3(M)) \subset \mathbb{P}^8_{\mathbb{F}_q}$ ($-a(R) = 8 > 7$) against characteristic-$0$ determinantal $\Sigma^0_1$-completeness. | Unconditional modulo `arXiv:2612.12059` (and `2611.16130` for $\mathbb{Q}$-wall) |
| **Theorem 3.1** | **Griffiths-Group Obstruction to Stably $G$-Motivic Cellularity and $G$-Affine Pavings**: For any finite abelian group $G$ and smooth complex projective $G$-variety $X$, stably $G$-cellularity of $\Sigma^\infty_+ X \in \mathrm{SH}^G(\mathbb{C})$ (`arXiv:2612.12265`) forces $h(X) \in \mathrm{Chow}^{\mathrm{eff}}(\mathbb{C}; \mathbb{Z})$ to be pure Tate and $\mathrm{Griff}^r(X) = 0$ for all $r \ge 0$. Hence Lange's Mori fibre space $X_5 \to \mathbb{P}^4$ (`arXiv:2612.13540`) and the faithfully $\mu_d$-acted rational fivefold $\mathrm{Bl}_Y(\mathbb{P}^5)$ (despite $[\mathrm{Bl}_Y(\mathbb{P}^5)]_G \equiv 1 \pmod{(\mathbb{L}, \mathbb{L}_\chi)}$ in $K_0^G(\mathrm{Var}_\mathbb{C})$) fail to be stably $G$-cellular. | Unconditional modulo `arXiv:2612.12265` and `arXiv:2612.13540` |
| **Theorem 3.2** | **$m$-Fold Integral Künneth Rigidity and Slope Factorization for Preprojective Bilinear-Matrix Moduli Stacks**: For any finite quiver $Q = (I, E)$ with torus $T$ and dimension vectors $v_1, \dots, v_m \in \mathbb{Z}_{\ge 0}^I$, $\bigotimes_{j=1}^m{}_{R(T)} K_T(\mathcal{Y}_{v_j}^{\overline{Q}}) \xrightarrow{\sim} K_T(\prod_{j=1}^m \mathcal{Y}_{v_j}^{\overline{Q}})$ integrally over $R(T)$ with ordered slope factorization $\overrightarrow{\bigotimes}_{t \in \mathbb{R}} \mathcal{B}_{\mu(t)}^{\mathrm{win}} \xrightarrow{\sim} \mathcal{A}_Q^{+,\mathrm{twist}}$, contrasting stacky $K$-theoretic rigidity of commuting/bilinear matrix moduli with arithmetic $\mathrm{BLIN}$ undecidability. | Unconditional modulo `arXiv:2612.13185` |

---

## Section 1: Weakly Reversible Deficiency-Zero Mass-Action Systems (`arXiv:2612.13307`) and the Dynamical $\mathbb{F}_1$ / Toric Decidability Floor

### 1.1 Setup and Chemical Reaction Network Notation

A **chemical reaction network** $\mathcal{N} = (\mathcal{S}, \mathcal{C}, \mathcal{R})$ consists of:
- a finite set of **species** $\mathcal{S} = \{1, \dots, n\}$;
- a finite set of **complexes** $\mathcal{C} = \{1, \dots, m\}$, each identified with a non-negative integer stoichiometry vector $y_i \in \mathbb{Z}_{\ge 0}^n$, assembled as columns of the **complex matrix** $Y \in \mathbb{Z}_{\ge 0}^{n \times m}$;
- a finite set of directed **reactions** $\mathcal{R} \subseteq \mathcal{C} \times \mathcal{C}$ (with no self-loops), defining a directed graph $G_{\mathcal{N}} = (\mathcal{C}, \mathcal{R})$ with vertex–edge **incidence matrix** $I_a \in \{-1, 0, 1\}^{m \times |\mathcal{R}|}$ whose column for $(i \to j) \in \mathcal{R}$ is $e_j - e_i$.

The **stoichiometric matrix** is $N := Y I_a \in \mathbb{Z}^{n \times |\mathcal{R}|}$, its column space $S := \operatorname{im}(N) = \operatorname{span}_{\mathbb{R}}\{y_j - y_i : (i \to j) \in \mathcal{R}\} \subseteq \mathbb{R}^n$ is the **stoichiometric subspace** of dimension $s := \dim_{\mathbb{R}} S = \operatorname{rk}(N)$, and the connected components $\Lambda_1, \dots, \Lambda_\ell$ of the underlying undirected graph of $G_{\mathcal{N}}$ are the **linkage classes** ($\ell$ in number). The **deficiency** of $\mathcal{N}$ is the non-negative integer
$$\delta(\mathcal{N}) \;:=\; m - \ell - s \;=\; \dim_{\mathbb{R}}\!\big(\ker(Y) \cap \operatorname{im}(I_a)\big).$$
The network $\mathcal{N}$ is **weakly reversible** if every linkage class $\Lambda_r$ is strongly connected as a directed subgraph of $G_{\mathcal{N}}$.

Given positive **rate constants** $\kappa = (\kappa_{i \to j})_{(i \to j) \in \mathcal{R}} \in \mathbb{R}_{>0}^{\mathcal{R}}$, the **mass-action ODE** on the positive orthant $\mathbb{R}_{>0}^n$ is
$$\dot{x} \;=\; f_\kappa(x) \;:=\; \sum_{(i \to j) \in \mathcal{R}} \kappa_{i \to j} x^{y_i} (y_j - y_i) \;=\; Y A_\kappa \Psi(x),$$
where $\Psi(x) := (x^{y_1}, \dots, x^{y_m})^T \in \mathbb{R}_{>0}^m$ is the vector of complex monomials and $A_\kappa \in \mathbb{R}^{m \times m}$ is the **weighted directed graph Laplacian** (kinetic matrix) defined by $(A_\kappa)_{ji} = \kappa_{i \to j}$ for $i \neq j$ and $(A_\kappa)_{ii} = -\sum_{j : (i \to j) \in \mathcal{R}} \kappa_{i \to j}$. Every trajectory $x(t)$ with $x(0) = x_0 \in \mathbb{R}_{>0}^n$ remains in the **positive stoichiometric compatibility class** $\mathcal{P}_{x_0} := (x_0 + S) \cap \mathbb{R}_{>0}^n$.

In `arXiv:2612.13307`, Jiangtao Liu and Pengtao Huang prove (and formalize in Lean 4) that for every weakly reversible mass-action system with $\delta(\mathcal{N}) = 0$ and every $\kappa \in \mathbb{R}_{>0}^{\mathcal{R}}$, each positive stoichiometric compatibility class $\mathcal{P}_{x_0}$ contains a unique positive equilibrium $c^*$, the solution from $x_0$ exists for all forward time $t \ge 0$, every such solution converges to $c^*$ as $t \to +\infty$, and $c^*$ is asymptotically stable relative to $\mathcal{P}_{x_0}$.

---

### 1.2 Theorem 1.1: Polynomial-Time Certification and the Dynamical $\mathbb{F}_1$ / Toric Floor

**Theorem 1.1 (Unconditional modulo `arXiv:2612.13307`).** *Let $\mathcal{N} = (\mathcal{S}, \mathcal{C}, \mathcal{R})$ be a finite chemical reaction network encoded by $(Y, \mathcal{R})$.*

1. *(Polynomial-time certification of the weakly reversible $\delta = 0$ regime)* *Deciding whether $\mathcal{N}$ is weakly reversible and satisfies $\delta(\mathcal{N}) = 0$ is in $\mathrm{P}$ (polynomial time in the bit-size of $(Y, \mathcal{R})$).*
2. *(Polynomial-time decidability of $\mathrm{GAS}$ in the weakly reversible $\delta = 0$ class)* *The decision problem*
   $$\mathrm{GAS}_{\mathrm{WR},\delta=0} \;:=\; \big\{(\mathcal{N}, \kappa, x_0) : \mathcal{N} \text{ is weakly reversible},\; \delta(\mathcal{N}) = 0,\; \kappa \in \mathbb{Q}_{>0}^{\mathcal{R}},\; x_0 \in \mathbb{Q}_{>0}^n,\; \mathcal{P}_{x_0} \text{ has a unique GAS positive equilibrium}\big\}$$
   *is decidable in $\mathrm{P}$.*
3. *(Binomial / $\mathbb{F}_1$-toric structure of positive equilibria and decidability over $\mathbb{Q}_{>0}$)* *Suppose $\mathcal{N}$ is weakly reversible with $\delta(\mathcal{N}) = 0$ and $\kappa \in \mathbb{Q}_{>0}^{\mathcal{R}}$. Then:*
   - *There exists a strictly positive rational vector $v \in \mathbb{Q}_{>0}^m$ (unique up to independent positive scaling on each linkage class $\Lambda_1, \dots, \Lambda_\ell$, and computable in polynomial time) such that $\ker(A_\kappa) = \bigoplus_{r=1}^\ell \mathbb{R} \cdot v|_{\Lambda_r}$.*
   - *The positive equilibrium locus $E_+(\mathcal{N}, \kappa) := \{c \in \mathbb{R}_{>0}^n : f_\kappa(c) = 0\}$ is **exactly** the positive real locus of the purely **binomial (length-$2$ blueprint)** system*
     $$c^{y_i} v_j \;=\; c^{y_j} v_i \qquad \text{for all } r \in \{1, \dots, \ell\} \text{ and all } i, j \in \Lambda_r.$$
   - *Consequently, deciding whether $(\mathcal{N}, \kappa)$ admits a **positive rational equilibrium** $c \in \mathbb{Q}_{>0}^n$ is **decidable** (and in $\mathrm{NP} \cap \mathrm{coNP}$, or in $\mathrm{P}$ given the prime factorizations of the rational numbers $v_i / v_j$).*

**Proof.**
*(1)* The directed graph $G_{\mathcal{N}} = (\mathcal{C}, \mathcal{R})$ has $m$ vertices and $|\mathcal{R}|$ edges. Computing its connected components (hence $\ell$) and its strongly connected components via Tarjan's or Kosaraju's algorithm takes $O(m + |\mathcal{R}|)$ time; $\mathcal{N}$ is weakly reversible if and only if the number of strongly connected components equals $\ell$. Next, forming the integer stoichiometric matrix $N = Y I_a \in \mathbb{Z}^{n \times |\mathcal{R}|}$ and computing its rank $s = \operatorname{rk}(N)$ via fraction-free Gaussian elimination (Bareiss algorithm) over $\mathbb{Q}$ takes polynomial time in the bit-size of $(Y, \mathcal{R})$. Checking $\delta(\mathcal{N}) = m - \ell - s = 0$ is then $O(1)$ arithmetic. Thus certification lies in $\mathrm{P}$.

*(2)* Given an input $(\mathcal{N}, \kappa, x_0)$, we verify in polynomial time that $\kappa \in \mathbb{Q}_{>0}^{\mathcal{R}}$, $x_0 \in \mathbb{Q}_{>0}^n$, $\mathcal{N}$ is weakly reversible, and $\delta(\mathcal{N}) = 0$ (Part 1). Whenever these hold, `arXiv:2612.13307` (Liu–Huang) guarantees unconditionally that $\mathcal{P}_{x_0}$ contains a unique positive equilibrium $c^*$ which is globally asymptotically stable relative to $\mathcal{P}_{x_0}$ (with forward-time global existence for every positive initial state). Hence the dynamical predicate is automatically satisfied on every certified instance, placing $\mathrm{GAS}_{\mathrm{WR},\delta=0}$ in $\mathrm{P}$.

*(3)* Since $\mathcal{N}$ is weakly reversible, each linkage class $\Lambda_r$ is a strongly connected directed graph with positive rational edge weights $\kappa_{i \to j} \in \mathbb{Q}_{>0}$. Restricting $A_\kappa$ to $\Lambda_r$ gives an irreducible Metzler matrix $A_{\kappa, r}$ with zero column sums ($\mathbf{1}^T A_{\kappa, r} = 0$). By the Perron–Frobenius theorem (or Kirchoff's directed Matrix-Tree Theorem), $\ker(A_{\kappa, r})$ is $1$-dimensional and spanned by a strictly positive vector $v^{(r)} \in \mathbb{Q}_{>0}^{\Lambda_r}$ (explicitly, $v^{(r)}_i$ is proportional to the sum of weights of directed spanning trees rooted at $i$ in $\Lambda_r$; algebraically, solving the rational linear system $A_{\kappa, r} v^{(r)} = 0$ with $v^{(r)}_{i_0} = 1$ for one chosen $i_0 \in \Lambda_r$ computes $v^{(r)} \in \mathbb{Q}_{>0}^{\Lambda_r}$ in polynomial time). Concatenating the $v^{(r)}$ gives $v \in \mathbb{Q}_{>0}^m$ with $\ker(A_\kappa) = \bigoplus_{r=1}^\ell \mathbb{R} \cdot v|_{\Lambda_r}$.

Now let $c \in \mathbb{R}_{>0}^n$. We have $f_\kappa(c) = Y A_\kappa \Psi(c) = 0$. Since every column of $A_\kappa$ is a linear combination of columns of $I_a$, we have $A_\kappa \Psi(c) \in \operatorname{im}(I_a)$. Because $\delta(\mathcal{N}) = \dim(\ker(Y) \cap \operatorname{im}(I_a)) = 0$, the condition $Y(A_\kappa \Psi(c)) = 0$ is **equivalent** to $A_\kappa \Psi(c) = 0$, i.e., $\Psi(c) \in \ker(A_\kappa)$. Since $\Psi(c) \in \mathbb{R}_{>0}^m$ and $\ker(A_\kappa) = \bigoplus_{r=1}^\ell \mathbb{R} \cdot v|_{\Lambda_r}$, this holds if and only if on each linkage class $\Lambda_r$ there exists a scalar $\lambda_r > 0$ with $c^{y_i} = \lambda_r v_i$ for all $i \in \Lambda_r$ — equivalently,
$$c^{y_i} v_j \;=\; c^{y_j} v_i \qquad \text{for all } r \in \{1, \dots, \ell\} \text{ and all } i, j \in \Lambda_r.$$
This is a finite system of length-$2$ (binomial) equations.

Finally, for positive rational equilibria $c = (c_1, \dots, c_n) \in \mathbb{Q}_{>0}^n$: let $\mathcal{P}$ be the finite set of primes dividing the numerators or denominators of the positive rationals $\gamma_{ij} := v_i / v_j$ (as $(i, j)$ ranges over pairs in the same linkage class, or simply over the $|\mathcal{R}|$ reactions). By unique factorization in $\mathbb{Q}_{>0} \cong \bigoplus_{p \text{ prime}} \mathbb{Z}$, a tuple $c \in \mathbb{Q}_{>0}^n$ satisfies $c^{y_i - y_j} = \gamma_{ij}$ for all $(i \to j) \in \mathcal{R}$ if and only if for every prime $p$:
$$(y_i - y_j) \cdot \mathbf{e}_p \;=\; v_p(\gamma_{ij}) \qquad \forall (i \to j) \in \mathcal{R},$$
where $\mathbf{e}_p = (v_p(c_1), \dots, v_p(c_n))^T \in \mathbb{Z}^n$. For $p \notin \mathcal{P}$, $v_p(\gamma_{ij}) = 0$, which is trivially satisfied by $\mathbf{e}_p = \mathbf{0}$. For each $p \in \mathcal{P}$, solvability of the integer linear system $N^T \mathbf{e}_p = \mathbf{v}_p$ over $\mathbb{Z}^n$ is decided in polynomial time via the Smith normal form of $N^T \in \mathbb{Z}^{|\mathcal{R}| \times n}$. Thus positive $\mathbb{Q}$-equilibrium existence is unconditionally decidable (in $\mathrm{NP} \cap \mathrm{coNP}$ by guessing/verifying the prime factorizations of the numerators and denominators of $\gamma_{ij}$ via Pratt primality certificates, and in $\mathrm{P}$ once the factorizations are given), matching the length-$2$ $\mathbb{F}_1$/binomial floor of `BlueprintRelationLengthAndTheManinHierarchy` (Results 1–2). $\square$

---

### 1.3 Theorem 1.2: The Sharp Structural Transition Beyond Weak Reversibility and $\delta = 0$

We now prove that BOTH hypotheses of `arXiv:2612.13307` — weak reversibility and deficiency zero — are exact boundary walls of the dynamical $\mathbb{F}_1$/toric floor.

**Theorem 1.2 (Unconditional; Part 3 uses Bhargava–Burungale `2611.16130`).**

1. *(Exact $\delta = 0$ Dichotomy — Breaking Weak Reversibility)* *Let $\mathcal{N}$ be ANY chemical reaction network with $\delta(\mathcal{N}) = 0$, and let $\kappa \in \mathbb{R}_{>0}^{\mathcal{R}}$ be ANY choice of positive rate constants. Then the mass-action system $(\mathcal{N}, \kappa)$ admits a positive equilibrium in $\mathbb{R}_{>0}^n$ if and only if $\mathcal{N}$ is weakly reversible. In particular, every non-weakly-reversible $\delta = 0$ network has **zero** positive equilibria for all $\kappa \in \mathbb{R}_{>0}^{\mathcal{R}}$.*
2. *(Minimal Length-$3$ Transition at $\delta = 1$ with Weak Reversibility)* *There exists a $1$-species weakly reversible mass-action network of deficiency $\delta = 1$ (the Schlögl network $0 \xrightleftharpoons[k_2]{k_1} X$, $2X \xrightleftharpoons[k_4]{k_3} 3X$) whose steady-state equation is a non-binomial (length-$\ge 3$) cubic admitting three distinct positive equilibria in a single compatibility class $\mathbb{R}_{>0}$, breaking uniqueness and global convergence.*
3. *(Unrestricted Deficiency — $\Sigma^0_1$-Completeness of Positive $\mathbb{Q}$-Equilibria)* *The decision problem asking whether a general (unrestricted-deficiency) chemical reaction network $\mathcal{N}$ with positive integer rate constants $\kappa \in \mathbb{Z}_{>0}^{\mathcal{R}}$ admits a positive rational equilibrium $c \in \mathbb{Q}_{>0}^n$ is **$\Sigma^0_1$-complete (undecidable)**.*

**Proof.**
*(1)* The "if" direction follows from `arXiv:2612.13307`. Conversely, suppose $\delta(\mathcal{N}) = 0$, $\kappa \in \mathbb{R}_{>0}^{\mathcal{R}}$, and $c \in \mathbb{R}_{>0}^n$ satisfies $f_\kappa(c) = Y A_\kappa \Psi(c) = 0$. As in Theorem 1.1(3), $A_\kappa \Psi(c) \in \operatorname{im}(I_a) \cap \ker(Y) = \{0\}$, so $A_\kappa \Psi(c) = 0$. Suppose for contradiction that $\mathcal{N}$ is not weakly reversible. Then some linkage class $\Lambda$ is not strongly connected, so its condensation DAG of strongly connected components has at least two vertices and therefore possesses a sink component (terminal strong linkage class) $T \subsetneq \Lambda$. Because $\Lambda$ is connected and $T \subsetneq \Lambda$ is a sink, there is no directed reaction from $T$ to $\Lambda \setminus T$, while there is at least one directed reaction $(j_0 \to i_0) \in \mathcal{R}$ with $j_0 \in \Lambda \setminus T$ and $i_0 \in T$. Summing the rows of $A_\kappa \Psi(c) = 0$ over all $i \in T$, every reaction with both endpoints in $T$ cancels ($+\kappa_{a \to b} c^{y_a} - \kappa_{a \to b} c^{y_a} = 0$), and there are no outgoing reactions from $T$, leaving
$$0 \;=\; \sum_{i \in T} \big(A_\kappa \Psi(c)\big)_i \;=\; \sum_{\substack{(j \to i) \in \mathcal{R} \\ j \in \Lambda \setminus T,\; i \in T}} \kappa_{j \to i} c^{y_j} \;\ge\; \kappa_{j_0 \to i_0} c^{y_{j_0}} \;>\; 0,$$
a contradiction. Thus $\mathcal{N}$ must be weakly reversible.

*(2)* For the Schlögl network $0 \xrightleftharpoons[k_2]{k_1} X$, $2X \xrightleftharpoons[k_4]{k_3} 3X$ on $n = 1$ species $X$, there are $m = 4$ complexes ($0, X, 2X, 3X$), $\ell = 2$ linkage classes ($\{0, X\}$ and $\{2X, 3X\}$), both strongly connected (hence weakly reversible), and $s = \dim S = 1$, giving $\delta = 4 - 2 - 1 = 1$. The mass-action ODE on $\mathbb{R}_{>0}$ is
$$\dot{x} \;=\; -k_4 x^3 + k_3 x^2 - k_2 x + k_1.$$
Choosing $(k_1, k_2, k_3, k_4) = (6, 11, 6, 1) \in \mathbb{Z}_{>0}^4$ yields $\dot{x} = -(x - 1)(x - 2)(x - 3)$, which has three distinct positive equilibria $x \in \{1, 2, 3\}$ inside the single stoichiometric compatibility class $\mathbb{R}_{>0}$ (with $1$ and $3$ locally stable and $2$ unstable). Hence uniqueness and global convergence fail immediately at $\delta = 1$.

*(3)* Clearly the problem is in $\Sigma^0_1$ by enumerating tuples $c \in \mathbb{Q}_{>0}^n$ and checking $f_\kappa(c) = 0$. For $\Sigma^0_1$-hardness, we reduce from $\mathrm{H10}(\mathbb{Q})$ (which is $\Sigma^0_1$-complete by Matiyasevich's theorem combined with Bhargava–Burungale `2611.16130`). Let $Q(y_1, \dots, y_N) \in \mathbb{Z}[y_1, \dots, y_N]$ be an arbitrary polynomial with integer coefficients. Since every $y \in \mathbb{Q}$ can be written as $y = u - v$ with $u, v \in \mathbb{Q}_{>0}$, we have
$$\exists\, \mathbf{y} \in \mathbb{Q}^N,\; Q(\mathbf{y}) = 0 \;\Longleftrightarrow\; \exists\, (\mathbf{u}, \mathbf{v}) \in \mathbb{Q}_{>0}^{2N},\; Q(\mathbf{u} - \mathbf{v}) = 0.$$
Expand $Q(\mathbf{u} - \mathbf{v})$ into monomials and separate positive and negative terms:
$$Q(\mathbf{u} - \mathbf{v}) \;=\; \sum_{\alpha \in A} a_\alpha \mathbf{u}^{\alpha'} \mathbf{v}^{\alpha''} \;-\; \sum_{\beta \in B} b_\beta \mathbf{u}^{\beta'} \mathbf{v}^{\beta''}, \qquad a_\alpha, b_\beta \in \mathbb{Z}_{>0}.$$
Construct a chemical reaction network $\mathcal{N}_Q$ on $2N + 1$ species $\mathcal{S} = \{U_1, \dots, U_N, V_1, \dots, V_N, W\}$ as follows:
- For each $\alpha \in A$, include the catalytic production reaction
  $$W + \sum_{j=1}^N \alpha'_j U_j + \sum_{j=1}^N \alpha''_j V_j \;\xrightarrow{\;a_\alpha\;}\; 2W + \sum_{j=1}^N \alpha'_j U_j + \sum_{j=1}^N \alpha''_j V_j.$$
- For each $\beta \in B$, include the catalytic degradation reaction
  $$W + \sum_{j=1}^N \beta'_j U_j + \sum_{j=1}^N \beta''_j V_j \;\xrightarrow{\;b_\beta\;}\; \sum_{j=1}^N \beta'_j U_j + \sum_{j=1}^N \beta''_j V_j.$$
Every rate constant $a_\alpha, b_\beta$ is a positive integer, and every stoichiometric coefficient is a non-negative integer. Because each $U_j$ and $V_j$ appears with identical multiplicity on both sides of every reaction, the mass-action ODE of $(\mathcal{N}_Q, \kappa)$ is
$$\dot{u}_j \;=\; 0, \qquad \dot{v}_j \;=\; 0 \quad (j = 1, \dots, N), \qquad \dot{w} \;=\; w \cdot Q(\mathbf{u} - \mathbf{v}).$$
For any state $(\mathbf{u}, \mathbf{v}, w) \in \mathbb{Q}_{>0}^{2N+1}$, we have $w > 0$, so $(\dot{\mathbf{u}}, \dot{\mathbf{v}}, \dot{w}) = \mathbf{0}$ if and only if $Q(\mathbf{u} - \mathbf{v}) = 0$. Thus $(\mathcal{N}_Q, \kappa)$ has a positive rational equilibrium if and only if $Q(\mathbf{y}) = 0$ has a solution in $\mathbb{Q}^N$. Since the construction of $(\mathcal{N}_Q, \kappa)$ is effective, positive $\mathbb{Q}$-equilibrium existence for general mass-action systems is $\Sigma^0_1$-complete. $\square$

**Remark 1.3 (Comparison with General Polynomial ODE $\mathrm{GAS}$).** Together with the $\Sigma^0_1$-completeness of global asymptotic stability for general polynomial vector fields (`arXiv:2610.12434`), Theorems 1.1 and 1.2 establish that the weakly reversible deficiency-zero locus of `arXiv:2612.13307` is the **exact dynamical analogue of the length-$2$ $\mathbb{F}_1$/toric floor** of `BlueprintRelationLengthAndTheManinHierarchy`: inside $\mathrm{WR} \cap \{\delta = 0\}$, both $\mathrm{GAS}$ (in $\mathrm{P}$) and positive $\mathbb{Q}$-equilibrium existence (decidable / $\mathrm{NP} \cap \mathrm{coNP}$) collapse to binomial/linear algebra; outside it, $\delta = 1$ already introduces length-$\ge 3$ multi-stationarity and unrestricted deficiency recovers full $\Sigma^0_1$-completeness.

---

## Section 2: $F$-Pure Threshold Bounds for Cogenerated Determinantal Rings (`arXiv:2612.12059`) and the Characteristic-$p$ Determinantal / $\mathrm{BLIN}$ Wall

### 2.1 Setup: Cogenerated Determinantal Rings and $F$-Pure Thresholds

Let $k$ be a perfect field of characteristic $p > 0$, and let $S = k[X]$ be the standard graded polynomial ring in the entries of a generic $m \times n$ matrix, a symmetric $n \times n$ matrix, or an antisymmetric $n \times n$ matrix $X$ of indeterminates. A **cogenerated determinantal ideal** $I_\gamma \subset S$ is generated by all minors (or Pfaffians, in the antisymmetric case) not greater than or equal to a fixed minor/Pfaffian $\gamma$ in the canonical poset/doset partial order; in particular, the classical determinantal ideal $I_t(X)$ of $t \times t$ minors is a cogenerated ideal. The quotient $R = S/I_\gamma$ is a standard graded **algebra with straightening law (ASL)** on a poset (generic/antisymmetric) or doset (symmetric), hence Cohen–Macaulay and reduced (in fact normal; Bruns–Vetter [BV88]), and $F$-pure in characteristic $p > 0$ (for $p \neq 2$ in the symmetric case).

Let $\mathfrak{m} = R_{>0}$ be the homogeneous maximal ideal of $R$, $d = \dim R$ its Krull dimension, and
$$a(R) \;:=\; \max\big\{n \in \mathbb{Z} : [H^d_{\mathfrak{m}}(R)]_n \neq 0\big\}$$
its **$a$-invariant**. For an $F$-pure ring $(R, \mathfrak{m})$ over a perfect field of characteristic $p > 0$, the **$F$-pure threshold** of $\mathfrak{m}$ (Takagi–Watanabe [TW04]) is
$$\operatorname{fpt}(\mathfrak{m}) \;:=\; \sup\big\{t \in \mathbb{R}_{\ge 0} : (R, \mathfrak{m}^t) \text{ is } F\text{-pure}\big\},$$
where $(R, \mathfrak{m}^t)$ is $F$-pure if for every $e \gg 0$ (or equivalently, some $e \ge 1$ in the graded setting) there exists a homogeneous element $f \in \mathfrak{m}^{\lceil t(p^e - 1) \rceil}$ such that the $R$-module map $R \to F^e_* R$, $1 \mapsto F^e_* f$, splits (i.e., there exists an $R$-linear map $\psi : F^e_* R \to R$ with $\psi(F^e_* f) = 1$).

In `arXiv:2612.12059`, Justin Fong establishes new explicit combinatorial formulas for the $a$-invariant $a(R)$ and explicit combinatorial bounds for $\operatorname{fpt}(\mathfrak{m}_R)$ of cogenerated determinantal rings $R = k[X]/I_\gamma$ in the generic, antisymmetric, and symmetric cases, using their ASL structure on posets/dosets.

---

### 2.2 Theorem 2.1: Universal $\operatorname{fpt}$–$a$-Invariant–Regularity Bound

We first give a completely self-contained local-cohomology proof of the exact link between $\operatorname{fpt}(\mathfrak{m})$, $a(R)$, and Castelnuovo–Mumford regularity $\operatorname{reg}(R)$, requiring no Gorenstein hypothesis.

**Theorem 2.1 (Unconditional).** *Let $R = \bigoplus_{n \ge 0} R_n$ be a standard graded $F$-pure Cohen–Macaulay ring of Krull dimension $d \ge 1$ over a perfect field $k = R_0$ of characteristic $p > 0$, with homogeneous maximal ideal $\mathfrak{m} = R_{>0}$. Then:*
1. $\operatorname{fpt}(\mathfrak{m}) \;\le\; -a(R) \;=\; d - \operatorname{reg}(R)$, *and equivalently* $\operatorname{reg}(R) \;\le\; d - \operatorname{fpt}(\mathfrak{m})$.
2. *In particular, if $\operatorname{fpt}(\mathfrak{m}) > 0$, then $a(R) \le -\lceil \operatorname{fpt}(\mathfrak{m}) \rceil \le -1 < 0$.*
3. *For every cogenerated determinantal ring $R = k[X]/I_\gamma$ (generic, antisymmetric, or symmetric) of Fong (`arXiv:2612.12059`), every combinatorial lower bound $L(\gamma) \le \operatorname{fpt}(\mathfrak{m}_R)$ yields the explicit Castelnuovo–Mumford regularity upper bound $\operatorname{reg}(R) \le \dim(R) - L(\gamma)$ and (whenever $L(\gamma) > 0$) strict negativity $a(R) \le -\lceil L(\gamma) \rceil < 0$.*

**Proof.**
*(1)* Suppose $t \ge 0$ is such that $(R, \mathfrak{m}^t)$ is $F$-pure, so that for arbitrarily large $e \ge 1$ there exist a homogeneous element $f \in \mathfrak{m}^r$ of degree $r \ge t(p^e - 1)$ and an $R$-linear map $\psi : F^e_* R \to R$ with $\psi(F^e_* f) = 1$. Decomposing $\psi$ into its homogeneous components with respect to the $\frac{1}{p^e}\mathbb{Z}$-grading on $F^e_* R$ (where $\deg(F^e_* g) = \deg(g)/p^e$), we may replace $\psi$ by its homogeneous component satisfying $\psi(F^e_* f) = 1 \in R_0$. Then for every homogeneous $h \in R_m$, $\psi(F^e_* h)$ lies in $R_{(m - r)/p^e}$ (and vanishes if $p^e \nmid (m - r)$), because for $x \in R_1$, $\psi(F^e_* (x^{p^e} f)) = x \cdot \psi(F^e_* f) = x \in R_1$.

Applying the functor $H^d_{\mathfrak{m}}(-)$ and using the canonical graded isomorphism $H^d_{\mathfrak{m}}(F^e_* R) \cong F^e_* H^d_{\mathfrak{m}}(R)$, the split surjection $\psi : F^e_* R \to R$ induces a surjection
$$H^d_{\mathfrak{m}}(\psi) \;:\; F^e_* H^d_{\mathfrak{m}}(R) \;\twoheadrightarrow\; H^d_{\mathfrak{m}}(R)$$
sending $[F^e_* H^d_{\mathfrak{m}}(R)]_m$ into $[H^d_{\mathfrak{m}}(R)]_{(m - r)/p^e}$. By definition of $a(R)$, there exists a nonzero homogeneous element $\xi \in [H^d_{\mathfrak{m}}(R)]_{a(R)}$. By surjectivity of $H^d_{\mathfrak{m}}(\psi)$, there exists a nonzero homogeneous element $\eta \in [H^d_{\mathfrak{m}}(R)]_m$ such that $H^d_{\mathfrak{m}}(\psi)(F^e_* \eta) = \xi$, which forces
$$a(R) \;=\; \frac{m - r}{p^e} \quad\Longrightarrow\quad m \;=\; p^e a(R) + r.$$
Because $\eta \neq 0$ in $[H^d_{\mathfrak{m}}(R)]_m$, the maximality of $a(R)$ implies $m \le a(R)$, hence
$$p^e a(R) + r \;\le\; a(R) \quad\Longrightarrow\quad r \;\le\; -a(R)(p^e - 1).$$
Since $r \ge t(p^e - 1)$ and $p^e - 1 > 0$, dividing by $p^e - 1$ gives $t \le -a(R)$. Taking the supremum over all such $t$ yields $\operatorname{fpt}(\mathfrak{m}) \le -a(R)$.

Furthermore, because $R$ is Cohen–Macaulay of dimension $d$, $H^i_{\mathfrak{m}}(R) = 0$ for all $i \neq d$. Therefore the Castelnuovo–Mumford regularity of $R$ is exactly
$$\operatorname{reg}(R) \;=\; \max_{i \ge 0}\big\{a_i(R) + i\big\} \;=\; a_d(R) + d \;=\; a(R) + d,$$
so $-a(R) = d - \operatorname{reg}(R)$, giving $\operatorname{fpt}(\mathfrak{m}) \le d - \operatorname{reg}(R)$ and $\operatorname{reg}(R) \le d - \operatorname{fpt}(\mathfrak{m})$.

*(2)* Since $a(R) \in \mathbb{Z}$, $\operatorname{fpt}(\mathfrak{m}) > 0$ implies $-a(R) \ge \lceil \operatorname{fpt}(\mathfrak{m}) \rceil \ge 1$, i.e., $a(R) \le -1 < 0$.

*(3)* Follows immediately by applying Parts (1)–(2) to the cogenerated determinantal rings $R = k[X]/I_\gamma$ of `arXiv:2612.12059`. $\square$

---

### 2.3 Theorem 2.2: Characteristic-$p$ $\mathbb{F}_q$-Point Congruence Threshold vs. the Characteristic-$0$ Determinantal $\Sigma^0_1$-Wall

We now derive the sharp arithmetic consequence over finite fields $\mathbb{F}_q$ for complete intersections inside cogenerated determinantal varieties, and contrast it with the characteristic-$0$ determinantal undecidability wall.

**Theorem 2.2 (Unconditional modulo `arXiv:2612.12059`; Part 3 uses `2611.16130`).**

1. *(Sharp $\mathbb{F}_q$-Point Congruence Threshold for Cogenerated Determinantal Complete Intersections)* *Let $k = \mathbb{F}_q$ ($\operatorname{char} k = p > 0$), let $R = \mathbb{F}_q[X]/I_\gamma$ be a cogenerated determinantal ring (`arXiv:2612.12059`) of Krull dimension $d \ge 2$ with $R_0 = \mathbb{F}_q$, and let $X_\gamma := \operatorname{Proj}(R)$. Let $F_1, \dots, F_r \in \mathbb{F}_q[X]$ ($0 \le r \le d - 2$) be homogeneous polynomials of degrees $d_1, \dots, d_r \ge 1$ forming a regular sequence on $R$, and set $Y := X_\gamma \cap V(F_1, \dots, F_r)$. Whenever*
   $$\sum_{j=1}^r d_j \;<\; -a(R)$$
   *(and in particular, by Theorem 2.1, whenever $\sum_{j=1}^r d_j < \operatorname{fpt}(\mathfrak{m}_R)$, e.g., strictly below Fong's explicit combinatorial lower bound of `arXiv:2612.12059`), we have:*
   - $H^0(Y, \mathcal{O}_Y) = \mathbb{F}_q$ *and* $H^i(Y, \mathcal{O}_Y) = 0$ *for all* $i \ge 1$;
   - $|Y(\mathbb{F}_q)| \;\equiv\; 1 \pmod{p}$, *and in particular* $Y(\mathbb{F}_q) \neq \emptyset$.
2. *(Exact Calibration on the Determinantal Fano Fourfold $V(I_3(M)) \subset \mathbb{P}^8_{\mathbb{F}_q}$)* *For the generic $4 \times 4$ rank-$\le 2$ determinantal ring $R = \mathbb{F}_q[X_{4 \times 4}]/I_3(X)$, one has $d = 12$, $a(R) = -8$, and $\operatorname{reg}(R) = 4$. Consequently, EVERY regular-sequence linear slice of codimension $r \le 7$ — including the determinantal Fano fourfold $Y = V(I_3(M)) \subset \mathbb{P}^8_{\mathbb{F}_q}$ (`PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`, §3) — satisfies $H^{>0}(Y, \mathcal{O}_Y) = 0$ and $|Y(\mathbb{F}_q)| \equiv 1 \pmod{p}$ for every prime power $q$.*
3. *(Characteristic-$p$ vs. Characteristic-$0$ Determinantal Wall)* *While every cogenerated determinantal complete intersection below the $-a(R)$ / $\operatorname{fpt}(\mathfrak{m}_R)$ degree threshold is unconditionally guaranteed to have $\mathbb{F}_q$-points ($|Y(\mathbb{F}_q)| \equiv 1 \pmod{p}$) in every characteristic $p > 0$, deciding whether an affine $3 \times 3$ determinantal scheme $W = V(I_3(M_1), \dots, I_3(M_L))$ over $\mathbb{Z}$ has a $\mathbb{Z}$-point or a $\mathbb{Q}$-point is $\Sigma^0_1$-complete (`PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`, Theorem 3.1(3) and Bhargava–Burungale `2611.16130`).*

**Proof.**
*(1)* Let $R_Y := R/(F_1, \dots, F_r)$. Because $R$ is Cohen–Macaulay of dimension $d$ and $F_1, \dots, F_r$ is a homogeneous regular sequence of degrees $d_1, \dots, d_r$, the quotient $R_Y$ is Cohen–Macaulay of dimension $d_Y := d - r \ge 2$. Inducting on $j = 1, \dots, r$ using the graded short exact sequence
$$0 \;\longrightarrow\; R_{j-1}(-d_j) \;\xrightarrow{\;\cdot F_j\;}\; R_{j-1} \;\longrightarrow\; R_j \;\longrightarrow\; 0$$
(where $R_j := R/(F_1, \dots, F_j)$) yields the long exact sequence in local cohomology
$$0 \;=\; H^{d-j}_{\mathfrak{m}}(R_{j-1}) \;\longrightarrow\; H^{d-j}_{\mathfrak{m}}(R_j) \;\longrightarrow\; H^{d-j+1}_{\mathfrak{m}}(R_{j-1})(-d_j) \;\xrightarrow{\;\cdot F_j\;}\; H^{d-j+1}_{\mathfrak{m}}(R_{j-1}) \;\longrightarrow\; 0.$$
Hence $a(R_j) = a(R_{j-1}) + d_j$ at every step, giving
$$a(R_Y) \;=\; a(R) + \sum_{j=1}^r d_j \;<\; 0.$$
Since $R_Y$ is Cohen–Macaulay of dimension $d_Y \ge 2$, we have $H^0_{\mathfrak{m}}(R_Y) = H^1_{\mathfrak{m}}(R_Y) = 0$ and $H^k_{\mathfrak{m}}(R_Y) = 0$ for all $k < d_Y$. By the Serre–Grothendieck correspondence between sheaf cohomology on $Y = \operatorname{Proj}(R_Y)$ and local cohomology of $R_Y$:
- $H^0(Y, \mathcal{O}_Y) = [R_Y]_0 = \mathbb{F}_q$ (since $H^0_{\mathfrak{m}}(R_Y) = H^1_{\mathfrak{m}}(R_Y) = 0$);
- for $1 \le i < d_Y - 1 = \dim Y$, $H^i(Y, \mathcal{O}_Y) \cong [H^{i+1}_{\mathfrak{m}}(R_Y)]_0 = 0$;
- for $i = d_Y - 1 = \dim Y$, $H^{\dim Y}(Y, \mathcal{O}_Y) \cong [H^{d_Y}_{\mathfrak{m}}(R_Y)]_0 = 0$, because $a(R_Y) < 0$.

Now apply the coherent Lefschetz trace formula modulo $p$ for proper schemes over $\mathbb{F}_q$ (Deligne–Katz, SGA 7 XXII, Exposé XXII, Corollaire 3.2; Berthelot–Bloch–Esnault [BBE07, Proposition 2.1]):
$$|Y(\mathbb{F}_q)| \;\equiv\; \sum_{i \ge 0} (-1)^i \operatorname{Tr}\!\big(\mathrm{Frob}_q \;\big|\; H^i(Y, \mathcal{O}_Y)\big) \;=\; \operatorname{Tr}\!\big(\mathrm{Frob}_q \;\big|\; \mathbb{F}_q\big) \;=\; 1 \pmod{p}.$$
Since $1 \not\equiv 0 \pmod{p}$, we conclude $Y(\mathbb{F}_q) \neq \emptyset$.

*(2)* For the generic $m \times n$ determinantal ring $R = k[X_{m \times n}]/I_t(X)$ ($m \le n$, $1 \le t \le m$), classical determinantal formulas (Bruns–Herzog [BH93, Theorem 7.3.6]) give $\dim R = (m + n - t + 1)(t - 1)$ and $a(R) = -n(t - 1)$. Setting $m = n = 4$ and $t = 3$ yields $d = (4 + 4 - 3 + 1)(2) = 12$, $a(R) = -4(2) = -8$, and $\operatorname{reg}(R) = a(R) + d = 4$. For any regular sequence of $r \le 7$ linear forms ($d_1 = \dots = d_r = 1$), $\sum_{j=1}^r d_j = r \le 7 < 8 = -a(R)$, so Part (1) applies directly.

*(3)* Combines Part (1) with Theorem 3.1(3) of `PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`. $\square$

---

## Section 3: $G$-Cellular Motivic Spaces (`arXiv:2612.12265`), Preprojective Stack Künneth / Hall Factorization (`arXiv:2612.13185`), and Equivariant Cellular Obstructions

### 3.1 Theorem 3.1: Griffiths-Group Obstruction to Stably $G$-Motivic Cellularity and $G$-Equivariant Affine Pavings

In `arXiv:2612.12265`, Joshua Ham and Mircea Voineagu study **stably $G$-motivic cellularity** in the $G$-equivariant stable motivic homotopy category $\mathrm{SH}^G(k)$ for a finite abelian group $G$ over a field $k$ with $\operatorname{char}(k) \nmid |G|$ (built under homotopy colimits and desuspensions from $G$-representation spheres), prove that the $G$-equivariant algebraic $K$-theory spectrum $\mathrm{KGL}_G$ is stably $G$-cellular whenever $k$ contains a primitive $|G|$-th root of unity, and deduce $C_2$-motivic Künneth theorems.

We now prove that higher-codimension Griffiths obstructions (`arXiv:2612.13540`, `PolarCylindersGriffithsGroupAndManinREquivalenceCrossover` Theorem 2.1) provide a sharp geometric obstruction to stably $G$-motivic cellularity over $\mathbb{C}$ — even for rationally connected Mori fibre spaces and faithfully $G$-acted rational fivefolds invisible in $K_0^G(\mathrm{Var}_\mathbb{C})/(\mathbb{L}, \mathbb{L}_\chi)$.

**Theorem 3.1 (Unconditional modulo `arXiv:2612.12265` and `arXiv:2612.13540`).** *Let $G$ be a finite abelian group and let $X$ be a smooth complex projective $G$-variety.*

1. *(Stably $G$-cellular $\implies$ pure Tate integral Chow motive $\implies \mathrm{Griff}^*(X) = 0$)* *If the suspension spectrum $\Sigma^\infty_+ X \in \mathrm{SH}^G(\mathbb{C})$ is stably $G$-cellular in the sense of Ham–Voineagu (`arXiv:2612.12265`), then the integral Chow motive $h(X) \in \mathrm{Chow}^{\mathrm{eff}}(\mathbb{C}; \mathbb{Z})$ is isomorphic to a finite direct sum of Lefschetz motives $\bigoplus_{j=1}^m \mathbb{L}^{\otimes a_j}$, and hence*
   $$\mathrm{Griff}^r(X) \;=\; 0 \qquad \text{for ALL } r \ge 0.$$
   *In particular, any smooth complex projective $G$-variety with $\mathrm{Griff}^r(X) \neq 0$ for some $r \ge 2$ is **not** stably $G$-cellular in $\mathrm{SH}^G(\mathbb{C})$ and admits **no** $G$-equivariant affine paving.*
2. *(Non-cellular rationally connected Mori fibre spaces vs. $\mathrm{KGL}_G$)* *For Lange's smooth complex projective rationally connected Mori fibre space $X_5 \to \mathbb{P}^4$ (`arXiv:2612.13540`, satisfying $\mathrm{Griff}^3(X_5)/2 \neq 0$, $X_5(\mathbb{C})/R = \{*\}$, and $\mathrm{CH}_0(X_5) \cong \mathbb{Z}$) equipped with ANY $G$-action (in particular, the trivial $G$-action), $\Sigma^\infty_+ X_5 \in \mathrm{SH}^G(\mathbb{C})$ is **not** stably $G$-cellular and $X_5$ admits no $G$-equivariant affine paving — in sharp contrast to $\mathrm{KGL}_G$, which is unconditionally stably $G$-cellular over $\mathbb{C}$ by `arXiv:2612.12265`.*
3. *(Faithfully $G$-acted rational fivefold invisible in $K_0^G(\mathrm{Var}_\mathbb{C})/(\mathbb{L}, \mathbb{L}_\chi)$)* *Let $Y \subset \mathbb{P}^4_\mathbb{C} \subset \mathbb{P}^5_\mathbb{C}$ be a smooth quintic threefold with $\mathrm{Griff}^2(Y) \neq 0$ (Clemens [Cle83]), and let $G = \mu_d$ ($d \ge 2$) act faithfully on $\mathbb{P}^5_\mathbb{C}$ by $(x_0 : \dots : x_4 : x_5) \mapsto (x_0 : \dots : x_4 : \zeta_d x_5)$ (fixing $\mathbb{P}^4_\mathbb{C}$ and $Y$ pointwise). Then the $G$-equivariant blowup $\widetilde{X} := \mathrm{Bl}_Y(\mathbb{P}^5_\mathbb{C})$ is a smooth complex projective rational fivefold with a faithful $G$-action satisfying:*
   - $[\widetilde{X}]_G \;\equiv\; 1 \pmod{(\mathbb{L}, \mathbb{L}_\chi)}$ *in the equivariant Grothendieck ring $K_0^G(\mathrm{Var}_\mathbb{C})$ (where $\mathbb{L} = [\mathbb{A}^1_{\mathrm{triv}}]$ and $\mathbb{L}_\chi = [\mathbb{A}^1_\chi]$ for the faithful character $\chi$ of $\mu_d$);*
   - *yet $\mathrm{Griff}^3(\widetilde{X}) \cong \mathrm{Griff}^2(Y) \neq 0$, so $\Sigma^\infty_+ \widetilde{X} \in \mathrm{SH}^G(\mathbb{C})$ is **not** stably $G$-cellular and $\widetilde{X}$ admits **no** $G$-equivariant affine paving.*

**Proof.**
*(1)* Since $G$ is a finite abelian group and $\mathbb{C}$ is algebraically closed of characteristic $0$, every finite-dimensional complex $G$-representation $V$ splits into $1$-dimensional characters $V \cong \bigoplus_{j=1}^d \chi_j$. Under the forgetful functor $U : \mathrm{SH}^G(\mathbb{C}) \to \mathrm{SH}(\mathbb{C})$, the Thom space $T^V = \mathbb{A}(V)/(\mathbb{A}(V) \setminus \{0\})$ maps to $T^d \simeq S^{2d, d}$. Because $U$ is a left adjoint (preserving all homotopy colimits and desuspensions) and maps every stably $G$-cellular generator of `arXiv:2612.12265` to a motivic sphere $S^{p, q}$, if $\Sigma^\infty_+ X$ is stably $G$-cellular in $\mathrm{SH}^G(\mathbb{C})$, then $U(\Sigma^\infty_+ X) = \Sigma^\infty_+ X$ is stably cellular in $\mathrm{SH}(\mathbb{C})$ (in the sense of Dugger–Isaksen [DI05]).

Next, apply the integral motivic homology functor $M : \mathrm{SH}(\mathbb{C}) \to \mathrm{DM}(\mathbb{C}, \mathbb{Z})$ (left adjoint to the Eilenberg–MacLane functor, hence preserving all homotopy colimits and sending $S^{p, q} \mapsto \mathbb{Z}(q)[p]$). It follows that the Voevodsky motive $M(X)$ lies in the localizing subcategory $\mathrm{DMT}(\mathbb{C}, \mathbb{Z}) \subseteq \mathrm{DM}(\mathbb{C}, \mathbb{Z})$ generated by $\{\mathbb{Z}(q)[p] : p, q \in \mathbb{Z}\}$.

Because $X$ is smooth and projective over $\mathbb{C}$, $M(X)$ is a **compact** object of $\mathrm{DM}(\mathbb{C}, \mathbb{Z})$. By Neeman's compact-generation theorem [Nee92, Lemma 2.2], the compact objects of the localizing subcategory generated by a set of compact objects coincide with the thick triangulated subcategory generated by that set; hence $M(X) \in \mathrm{DMT}_{\mathrm{gm}}(\mathbb{C}, \mathbb{Z})$.

Now consider Bondarko's bounded **Chow weight structure** $w$ on $\mathrm{DM}_{\mathrm{gm}}(\mathbb{C}, \mathbb{Z})$ [Bon10, Theorem 4.3.2 & §6.5], whose weight-$0$ heart is $\mathrm{Chow}^{\mathrm{eff}}(\mathbb{C}; \mathbb{Z})^{\mathrm{op}}$. Each generator $\mathbb{Z}(q)[p]$ has pure Chow weight $p - 2q$ (since $\mathbb{Z}(q)[2q]$ lies in the heart), and weight orthogonality holds explicitly: for $s > 0$,
$$\operatorname{Hom}_{\mathrm{DM}(\mathbb{C}, \mathbb{Z})}\!\big(\mathbb{Z}(q_1)[2q_1],\, \mathbb{Z}(q_2)[2q_2 + s]\big) \;=\; \mathrm{CH}^{q_2 - q_1}(\operatorname{Spec}\mathbb{C}, -s) \;=\; 0.$$
Restricting $w$ to $\mathrm{DMT}_{\mathrm{gm}}(\mathbb{C}, \mathbb{Z})$ yields a bounded weight structure whose weight-$0$ heart is the idempotent completion of the additive subcategory of finite direct sums $\bigoplus_{j=1}^m \mathbb{Z}(a_j)[2a_j]$. Since $\operatorname{Hom}(\mathbb{Z}(a)[2a], \mathbb{Z}(b)[2b]) = \delta_{ab}\,\mathbb{Z}$ and $\mathbb{Z}$ has no non-trivial idempotents, this subcategory is already idempotent-complete. Because $X$ is smooth projective, $M(X)$ lies in the weight-$0$ heart of $\mathrm{DM}_{\mathrm{gm}}(\mathbb{C}, \mathbb{Z})$ and therefore in the weight-$0$ heart of $\mathrm{DMT}_{\mathrm{gm}}(\mathbb{C}, \mathbb{Z})$, giving an isomorphism $h(X) \cong \bigoplus_{j=1}^m \mathbb{L}^{\otimes a_j}$ in $\mathrm{Chow}^{\mathrm{eff}}(\mathbb{C}; \mathbb{Z})$.

Finally, $\mathrm{Griff}^r(-)$ is an additive functor on $\mathrm{Chow}^{\mathrm{eff}}(\mathbb{C}; \mathbb{Z})$ (as correspondences preserve both homological and algebraic equivalence), and $\mathrm{Griff}^r(\mathbb{L}^{\otimes a}) = 0$ for all $r, a \ge 0$. Hence $\mathrm{Griff}^r(X) = 0$ for all $r \ge 0$. Any $G$-equivariant affine paving forgets to an ordinary affine paving, which likewise forces $\mathrm{Griff}^r(X) = 0$ (`PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`, Theorem 2.1(2)).

*(2)* Follows immediately from Part (1) applied to $X_5$ of `arXiv:2612.13540` ($\mathrm{Griff}^3(X_5)/2 \neq 0 \implies \mathrm{Griff}^3(X_5) \neq 0$), contrasted with the stable $G$-cellularity of $\mathrm{KGL}_G$ over $\mathbb{C}$ proved in `arXiv:2612.12265`.

*(3)* Since $G = \mu_d$ acts on $\mathbb{P}^5_\mathbb{C}$ by $(x_0 : \dots : x_4 : x_5) \mapsto (x_0 : \dots : x_4 : \zeta_d x_5)$ and fixes $\mathbb{P}^4_\mathbb{C} = \{x_5 = 0\}$ pointwise, the smooth quintic threefold $Y \subset \mathbb{P}^4_\mathbb{C}$ is $G$-invariant and the induced action on $\widetilde{X} = \mathrm{Bl}_Y(\mathbb{P}^5_\mathbb{C})$ is faithful. Stratifying $\mathbb{P}^5_\mathbb{C}$ into the $G$-invariant locally closed strata
$$U_k \;:=\; \big\{x_0 = \dots = x_{k-1} = 0,\; x_k \neq 0\big\} \;\cong_G\; \mathbb{A}^{4-k}_{\mathrm{triv}} \times \mathbb{A}^1_\chi \qquad (k = 0, 1, 2, 3, 4)$$
together with the fixed point $U_5 := \{(0:0:0:0:0:1)\} \cong_G \mathrm{Spec}\,\mathbb{C}$ gives the exact $G$-equivariant affine paving identity
$$[\mathbb{P}^5_\mathbb{C}]_G \;=\; 1 + \sum_{k=0}^4 \mathbb{L}^{4-k} \mathbb{L}_\chi \;\equiv\; 1 \pmod{(\mathbb{L}, \mathbb{L}_\chi)}$$
in $K_0^G(\mathrm{Var}_\mathbb{C})$. Along $Y = \{x_5 = 0,\; F(x_0, \dots, x_4) = 0\}$, the $G$-equivariant normal bundle splits as $N_{Y/\mathbb{P}^5} \cong_G (\mathcal{O}_Y(1) \otimes \chi) \oplus \mathcal{O}_Y(5)$. Inside the exceptional divisor $E = \mathbb{P}_Y(N_{Y/\mathbb{P}^5})$, the section $Y_0 := \mathbb{P}_Y(\mathcal{O}_Y(5)) \cong_G Y$ is fixed by $G$, and its complement $E \setminus Y_0$ is the total space of the $G$-line bundle $\mathcal{O}_Y(1) \otimes \mathcal{O}_Y(-5) \otimes \chi = \mathcal{O}_Y(-4) \otimes \chi$. Because $G$ acts trivially on $Y$, every Zariski-local trivialization of $\mathcal{O}_Y(-4)$ is automatically $G$-equivariant and identifies the fiber with $\mathbb{A}^1_\chi$, giving $[E \setminus Y_0]_G = \mathbb{L}_\chi [Y]_G$. Hence in $K_0^G(\mathrm{Var}_\mathbb{C})$,
$$[\widetilde{X}]_G \;=\; [\mathbb{P}^5_\mathbb{C}]_G - [Y]_G + [Y_0]_G + [E \setminus Y_0]_G \;=\; 1 + \sum_{k=0}^4 \mathbb{L}^{4-k}\mathbb{L}_\chi + \mathbb{L}_\chi [Y]_G \;\equiv\; 1 \pmod{(\mathbb{L}, \mathbb{L}_\chi)}.$$
On the other hand, by the blowup formula for Chow groups (as in `PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`, Theorem 2.2(1)), $\mathrm{Griff}^3(\widetilde{X}) \cong \mathrm{Griff}^2(Y) \neq 0$, so Part (1) implies that $\Sigma^\infty_+ \widetilde{X}$ is not stably $G$-cellular in $\mathrm{SH}^G(\mathbb{C})$ and $\widetilde{X}$ admits no $G$-equivariant affine paving. $\square$

---

### 3.2 Theorem 3.2: Integral Equivariant $K$-Theory Künneth Rigidity and Slope Factorization for Preprojective Bilinear-Matrix Moduli Stacks (`arXiv:2612.13185`)

We now cross `arXiv:2612.13185` (Yehao Zhou and Tianqing Zhu) with the bilinear/matrix ($\mathrm{BLIN}$) side of the Manin hierarchy and the $K$-theoretic Künneth rigidity of `arXiv:2612.12265`.

For a finite quiver $Q = (I, E)$ with doubled quiver $\overline{Q} = (I, E \sqcup E^*)$ and dimension vector $v \in \mathbb{Z}_{\ge 0}^I$, the **derived preprojective stack**
$$\mathcal{Y}_v^{\overline{Q}} \;=\; \big[\mu_v^{-1}(0) / GL_v\big]$$
parametrizes representations of the preprojective algebra $\Pi_Q$: tuples of matrices $(X_e, Y_e)_{e \in E} \in \bigoplus_{e \in E}(\mathrm{Hom}(V_{s(e)}, V_{t(e)}) \oplus \mathrm{Hom}(V_{t(e)}, V_{s(e)}))$ subject to the homogeneous **bilinear / quadratic** moment-map equation
$$\mu_v(X, Y) \;=\; \sum_{e \in E} (X_e Y_e - Y_e X_e) \;=\; 0 \;\in\; \bigoplus_{i \in I} \mathfrak{gl}(V_i),$$
equipped with the action of the full coefficient torus $T$ (with representation ring $R(T)$).

**Theorem 3.2 (Unconditional modulo `arXiv:2612.13185`).** *Let $Q = (I, E)$ be a finite quiver with full coefficient torus $T$.*

1. *($m$-fold integral $K_T$-Künneth isomorphism)* *For every $m \ge 1$ and every tuple of dimension vectors $v_1, \dots, v_m \in \mathbb{Z}_{\ge 0}^I$, the external tensor product induces an integral isomorphism of $R(T)$-modules*
   $$\bigotimes_{j=1}^m{}_{R(T)} K_T\!\big(\mathcal{Y}_{v_j}^{\overline{Q}}\big) \;\xrightarrow{\;\sim\;}\; K_T\!\left(\prod_{j=1}^m \mathcal{Y}_{v_j}^{\overline{Q}}\right)$$
   *(with respect to the diagonal $T$-action), and the twisted preprojective $K$-theoretic Hall algebra $\mathcal{A}_Q^{+,\mathrm{twist}} = \bigoplus_{v \in \mathbb{Z}_{\ge 0}^I} K_T(\mathcal{Y}_v^{\overline{Q}})$ admits the integral ordered slope factorization*
   $$\overrightarrow{\bigotimes}_{t \in \mathbb{R}} \mathcal{B}_{\mu(t)}^{\mathrm{win}} \;\xrightarrow{\;\sim\;}\; \mathcal{A}_Q^{+,\mathrm{twist}}$$
   *over $R(T)$ for every continuous curve $\mu : \mathbb{R} \to \mathbb{R}^I$ with coordinates strictly increasing from $-\infty$ to $+\infty$.*
2. *(Explicit Manin Bilinear-Matrix Realizations)* *Specializing Part (1) to:*
   - *the **Jordan quiver** ($|I| = 1$, $|E| = 1$): yields $m$-fold integral $K_T$-Künneth rigidity and integral slope factorization for the derived **commuting-matrix stacks** $\mathcal{Y}_v^{\overline{Q}_{\mathrm{Jord}}} = [\{(X, Y) \in \mathfrak{gl}_v^{\oplus 2} : [X, Y] = 0\} / GL_v]$;*
   - *the **$A_2$ / Kronecker quivers** ($I = \{1, 2\}$, $E = \{1 \to 2\}$ or $1 \rightrightarrows 2$): yields $m$-fold integral $K_T$-Künneth rigidity and integral slope factorization for the derived **bilinear zero-product matrix stacks** $[\{(X_e, Y_e) : \sum X_e Y_e = 0,\; \sum Y_e X_e = 0\} / (GL_{v_1} \times GL_{v_2})]$.*
3. *(Stacky Künneth Rigidity vs. Arithmetic $\mathrm{BLIN}$ Undecidability and Geometric Non-Cellularity)* *Whereas deciding $\mathbb{Q}$-points of general systems of homogeneous bilinear/quadratic matrix equations is $\Sigma^0_1$-complete (`PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`, Theorem 3.1(2) and `2611.16130`) and smooth projective rationally connected varieties can fail stably $G$-motivic cellularity via $\mathrm{Griff}^3/2 \neq 0$ (Theorem 3.1), the equivariant $K$-theory of the derived preprojective bilinear-matrix stacks $\mathcal{Y}_v^{\overline{Q}}$ (`arXiv:2612.13185`) — like the universal $G$-equivariant $K$-theory spectrum $\mathrm{KGL}_G$ (`arXiv:2612.12265`) — satisfies exact integral Künneth rigidity without inverting any equivariant parameters.*

**Proof.**
*(1)* For $m = 1$, the statement is tautological; for $m = 2$, it is the integral Künneth isomorphism of Zhou–Zhu (`arXiv:2612.13185`). For $m \ge 3$, we note that in `arXiv:2612.13185` the integral Künneth isomorphism is deduced via dimensional reduction from a universal spectrum-level Künneth equivalence for the classical incidence stack $\mathcal{Z}_v^{Q^l}$, and we can also induct directly: for any $v_1, \dots, v_m \in \mathbb{Z}_{\ge 0}^I$, consider the disjoint-union quiver $Q^{(m-1)} := Q \sqcup \dots \sqcup Q$ ($m - 1$ copies) together with one further copy of $Q$ (so $Q^{(m)} = Q^{(m-1)} \sqcup Q$). A preprojective representation of $Q^{(m)}$ of dimension vector $(v_1, \dots, v_m)$ is canonically the product $\prod_{j=1}^m \mathcal{Y}_{v_j}^{\overline{Q}}$, and for the disjoint union $Q' = Q_1 \sqcup Q_2$ with full torus $T_1 \times T_2$ restricted to the diagonal $T \hookrightarrow T^m$, applying the binary Künneth isomorphism of `arXiv:2612.13185` iteratively to the universal incidence-stack Künneth equivalence (where $K_T(\mathcal{Y}_v^{\overline{Q}})$ is flat — in fact free/projective over $R(T)$ via the refined Jordan stratification and equivariant localization of `arXiv:2612.13185`, ensuring $\mathrm{Tor}^{R(T)}_{>0}$ vanishes at every step) gives
$$\bigotimes_{j=1}^m{}_{R(T)} K_T\!\big(\mathcal{Y}_{v_j}^{\overline{Q}}\big) \;\xrightarrow{\;\sim\;}\; K_T\!\left(\prod_{j=1}^{m-1} \mathcal{Y}_{v_j}^{\overline{Q}}\right) \otimes_{R(T)} K_T\!\big(\mathcal{Y}_{v_m}^{\overline{Q}}\big) \;\xrightarrow{\;\sim\;}\; K_T\!\left(\prod_{j=1}^m \mathcal{Y}_{v_j}^{\overline{Q}}\right).$$
The integral ordered slope factorization $\overrightarrow{\bigotimes}_{t \in \mathbb{R}} \mathcal{B}_{\mu(t)}^{\mathrm{win}} \xrightarrow{\sim} \mathcal{A}_Q^{+,\mathrm{twist}}$ over $R(T)$ is the main factorization theorem of `arXiv:2612.13185`.

*(2)* Follows directly by evaluating the moment map $\mu_v(X, Y) = \sum_{e \in E} (X_e Y_e - Y_e X_e)$ on the Jordan quiver ($|I| = 1, |E| = 1$, giving $[X, Y] = 0$) and on $A_2$ / Kronecker quivers ($I = \{1, 2\}$, where $X_e : V_1 \to V_2$ and $Y_e : V_2 \to V_1$, giving $\sum_e X_e Y_e = 0$ on $V_2$ and $-\sum_e Y_e X_e = 0$ on $V_1$).

*(3)* Synthesizes Part (1)–(2) with Theorem 3.1 above and Theorem 3.1(2) of `PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`. $\square$

---

## Open Questions

1. **Exact Complexity of Positive $\mathbb{Q}$-Equilibria in Weakly Reversible $\delta = 0$ Networks**: Theorem 1.1(3) places positive $\mathbb{Q}$-equilibrium existence for weakly reversible $\delta = 0$ mass-action systems in $\mathrm{NP} \cap \mathrm{coNP}$ (and in $\mathrm{P}$ given prime factorizations of $v_i / v_j$). Can it be placed unconditionally in $\mathrm{P}$ without integer factoring (e.g., via coprime-basis / perfect-power testing on the rational ratios $v_i / v_j$)?
2. **Exact Sharpness of $\operatorname{fpt}(\mathfrak{m}_R) = -a(R)$ for Cogenerated Determinantal Rings**: By Theorem 2.1, $\operatorname{fpt}(\mathfrak{m}_R) \le -a(R)$ always holds. For which cogenerated determinantal ideals $I_\gamma$ (in `arXiv:2612.12059`) does equality $\operatorname{fpt}(\mathfrak{m}_R) = -a(R)$ hold, and when does strict inequality $\operatorname{fpt}(\mathfrak{m}_R) < -a(R)$ create a genuine gap between the $F$-pure threshold and the coherent-Lefschetz $\mathbb{F}_q$-point-count threshold of Theorem 2.2?
3. **$G$-Motivic Cellularity of Derived Preprojective Stacks**: Does the spectrum-level Künneth equivalence for classical incidence stacks $\mathcal{Z}_v^{Q^l}$ in `arXiv:2612.13185` descend, upon restricting the coefficient torus $T$ to a finite abelian subgroup $G \subset T$, to a stably $G$-cellularity statement in the sense of Ham–Voineagu (`arXiv:2612.12265`)?

---

## References and Credits

- **Jiangtao Liu and Pengtao Huang** (`arXiv:2612.13307`): *Global Convergence of Weakly Reversible Deficiency Zero Mass Action Systems* (2026).
- **Justin Fong** (`arXiv:2612.12059`): *Bounds for the $F$-pure Threshold of Cogenerated Determinantal Rings* (2026).
- **Joshua Ham and Mircea Voineagu** (`arXiv:2612.12265`): *G-cellular motivic spaces* (2026).
- **Yehao Zhou and Tianqing Zhu** (`arXiv:2612.13185`): *The Künneth formula for preprojective stacks and integral slope factorization for the twisted Hall product* (2026).
- **Jan Lange** (`arXiv:2612.13540`): *A rationally connected Mori fibre space fivefold with non-trivial mod-$2$ Griffiths group in codimension $3$* (2026).
- **Manjul Bhargava and Ashay Burungale** (`2611.16130`): Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$ and undecidability of $\mathrm{H10}(\mathbb{Q})$.
- **General polynomial ODE $\mathrm{GAS}$ undecidability** (`arXiv:2610.12434`).
- **Companion packages**: `BlueprintRelationLengthAndTheManinHierarchy`, `PolarCylindersGriffithsGroupAndManinREquivalenceCrossover`.
- **[BBE07]** P. Berthelot, S. Bloch, and H. Esnault, *On Witt vector cohomology for singular varieties*, Compos. Math. 143 (2007), 363–392.
- **[BH93]** W. Bruns and J. Herzog, *Cohen–Macaulay Rings*, Cambridge Univ. Press, 1993.
- **[Bon10]** M. V. Bondarko, *Weight structures vs. $t$-structures; weight filtrations, spectral sequences, and complexes (for motives and in general)*, J. K-Theory 6 (2010), 387–504.
- **[BV88]** W. Bruns and U. Vetter, *Determinantal Rings*, Lecture Notes in Math. 1327, Springer, 1988.
- **[Cle83]** H. Clemens, *Homological equivalence, modulo algebraic equivalence, is not finitely generated*, Publ. Math. IHÉS 58 (1983), 19–38.
- **[DI05]** D. Dugger and D. C. Isaksen, *Motivic cell structures*, Algebr. Geom. Topol. 5 (2005), 615–652.
- **[Nee92]** A. Neeman, *The connection between the $K$-theory localization theorem of Thomason, Trobaugh and Yao and the smashing subcategories of Bousfield and Ravenel*, Ann. Sci. Éc. Norm. Supér. 25 (1992), 547–566.
- **[TW04]** S. Takagi and K.-i. Watanabe, *On F-pure thresholds*, J. Algebra 282 (2004), 278–297.
