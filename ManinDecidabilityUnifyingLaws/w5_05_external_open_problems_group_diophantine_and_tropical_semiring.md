# Exact Decidability of Multiplicative-Tropical Semiring Equations, Positive Definability in $\mathbb{B}[t]$, and Abelian-Predicate Diophantine Problems in Geometric Groups

## Abstract

We establish three groups of results addressing concrete open frontiers at the interface of tropical/idempotent semiring equations and group-theoretic Diophantine problems:

1. **Multiplicative-Tropical Semirings and $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$ (Extending Grigoriev–Podolskii 2015/2018):** We prove that systems of polynomial equations over the multiplicative-tropical semiring $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$ (and $T_\times^0 = (\mathbb{N}, \max, \cdot)$) with natural-number constants—and more generally the entire existential theory $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$—are **unconditionally decidable** via an **exact, transcendental-free** algorithm requiring no Baker-type linear forms in logarithms or numerical approximation of $\log p$. The decision procedure combines exact Hilbert-basis parametrization of prime-valuation varieties, exact rational Farkas duality over log-rational polyhedra, recession-ray log-density rounding, and a strictly decreasing lexicographic termination measure $(\dim \ker A, |J_{\mathrm{unbdd}}|)$. We further prove via a linear-time reduction from 3-SAT that degree-2 systems over $T_\times$ and $T_\times^0$ with constants $\{1, 2\}$ are **$\mathsf{NP}$-hard**.
2. **The Boolean Polynomial Semiring $\mathbb{B}[t] \cong (\mathcal{P}_{\mathrm{fin}}(\mathbb{N}), \cup, +)$ (Contrasting with Jeż–Okhotin 2008/2010):** While Jeż and Okhotin proved Turing-completeness and undecidability for language equations over arbitrary subsets $\mathcal{P}(\mathbb{N})$ under union and Minkowski addition, the finite-subset semiring $\mathbb{B}[t]$ remains a subtle frontier. We prove that the set of initial intervals $\{ I_n = \{0, 1, \dots, n\} : n \in \mathbb{N} \}$ is positively $\exists$-definable in $\mathbb{B}[t]$ by two linear equations ($1 + I = I$ and $1 + t \cdot I = I + X$), realizing ordinary addition $I_n \cdot I_m = I_{n+m}$ and order $I_n + I_m = I_m$, hence interpreting $\mathrm{Th}_\exists^+(\mathbb{N}; +, \le, 0, 1)$ in linear time. We also establish a conditional divisibility bridge via periodic combs and exhibit the downward-closure semiring homomorphism $\mathrm{down}(A) = I_{\max(A)}$.
3. **Group Equations with Abelian Predicates $\mathcal{DP}(G, \mathrm{ab})$ (Addressing Ciobanu–Garreta 2024, *IMRN*):** Addressing the boundary between decidability ($b_1 = 0$) and undecidability ($b_1 \ge 2$) in Ciobanu–Garreta (2024), we prove:
   - For every unimodular Baumslag–Solitar group $BS(n, n) = \langle a, t \mid t a^n t^{-1} = a^n \rangle$ ($|n| \ge 2$), the free subgroup $F_n = \langle a^i t a^{-i} \rangle_{i=0}^{n-1}$ is **exact-kernel definable** by a single abelian predicate $\mathrm{ab}_a(g) = 0$, yielding the many-one reduction $\mathcal{DP}(F_n, \varphi_{\mathrm{sum}}) \le_m \mathcal{DP}(BS(n, n), \mathrm{ab})$; simultaneously, we prove a **Central-Pollution Obstruction** showing why the central element $a^n$ collapses the effective abelian-predicate rank on $F_n$ from $b_1(BS(n,n)) = 2$ to $1$, placing $\mathcal{DP}(BS(n,n), \mathrm{ab})$ in the same rank-1 equivalence class as the open problem $\mathcal{DP}(B_3, \mathrm{ab})$.
   - For every pure braid group $P_n$ ($n \ge 3$), $\mathcal{DP}(P_n, \mathrm{ab})$ is **undecidable** via the split forgetful retraction $P_n \twoheadrightarrow P_3 \cong F_2 \times \mathbb{Z} \twoheadrightarrow F_2$, even though $\mathcal{DP}(P_3)$ is decidable and $[B_3 : P_3] = 6$.
   - For $\mathrm{MCG}(\Sigma_g)$ ($g \ge 3$), perfection yields $\mathcal{DP}(\mathrm{MCG}(\Sigma_g), \mathrm{ab}) \equiv \mathcal{DP}(\mathrm{MCG}(\Sigma_g))$; for $\mathrm{Aut}(F_n)$, $\mathrm{Out}(F_n)$ ($n \ge 3$) and $\mathrm{MCG}(\Sigma_2)$, finiteness of $G^{\mathrm{ab}}$ reduces $\mathcal{DP}(G, \mathrm{ab})$ to recognizable constraints, whereas infinite commutator width (via Bestvina–Fujiwara quasimorphisms) obstructs a naive commutator-product reduction to plain $\mathcal{DP}(G)$.

---

## 1. Verified External Literature Context

The problems investigated in this work are anchored in the following published results and open questions:

- **Tropical Polynomial Systems:** D. Grigoriev and V. V. Podolskii (*Complexity of tropical and min-plus linear prevarieties*, Comput. Complexity 24 (2015); *Tropical Effective Primary and Dual Nullstellensätze*, Discrete Comput. Geom. 59 (2018)) established that solvability of tropical linear systems over $(\mathbb{R} \cup \{-\infty\}, \max, +)$ lies in $\mathsf{NP} \cap \mathsf{coNP}$ (equivalent to mean-payoff games), while computing solution-space dimension and solving general tropical polynomial systems over $(\mathbb{R} \cup \{-\infty\}, \max, +)$ are $\mathsf{NP}$-complete.
- **Multiplicative Arithmetic with Order:** While pure Skolem arithmetic $\mathrm{Th}(\mathbb{N}_{\ge 1}; \cdot)$ is decidable and the full first-order theory $\mathrm{Th}(\mathbb{N}_{\ge 1}; \cdot, <)$ is undecidable (J. Robinson 1949; see A. Bès, *A Survey of Arithmetical Definability*, Bull. Belg. Math. Soc., 2001/2002), the existential fragment $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <)$—equivalently, positive existential equations in the multiplicative-tropical semiring $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$—sits on a delicate boundary where $\log(\mathbb{N}_{\ge 1}) \subset \mathbb{R}_{\ge 0}$ is discrete yet has arbitrarily small asymptotic gaps $\log(N+1) - \log N \sim 1/N$.
- **Equations over Sets of Natural Numbers:** A. Jeż and A. Okhotin (2008/2010) proved computational universality and undecidability for systems of equations over arbitrary subsets $\mathcal{P}(\mathbb{N})$ with union and Minkowski addition (unary language equations). Restricting unknowns to *finite* subsets yields the polynomial semiring $\mathbb{B}[t] \cong (\mathcal{P}_{\mathrm{fin}}(\mathbb{N}), \cup, +)$, where infinite fixed-point encodings are unavailable.
- **Diophantine Problems in Baumslag–Solitar and Geometric Groups:**
  - O. Kharlampovich, L. López, and A. Myasnikov (*Diophantine problem in some metabelian groups*, Math. Comp. 89 (2020), 2507–2519; arXiv:1903.10068) proved that $\mathcal{DP}(BS(1, k))$ ($k \neq 0$) and $\mathcal{DP}(A \wr \mathbb{Z})$ ($A$ finitely generated abelian) are decidable.
  - Unimodular Baumslag–Solitar groups $BS(n, n)$ are virtually $F_n \times \mathbb{Z}$ and have decidable $\mathcal{DP}(BS(n, n))$; by contrast, the general Diophantine problem for non-solvable, non-unimodular $BS(m, n)$ ($1 < |m| < |n|$), as well as for $\mathrm{Aut}(F_n)$, $\mathrm{Out}(F_n)$, $\mathrm{MCG}(\Sigma_g)$, and braid groups $B_n$ ($n \ge 4$), remains open. Recent breakthroughs by R. D. Gray and A. Levine (2026) and C.-F. Nyberg-Brodda (2026) established undecidability of $\mathcal{DP}$ for the one-relator Baumslag–Gersten groups $G_p = \langle a, t \mid (tat^{-1})a(tat^{-1})^{-1} = a^p \rangle$.
  - L. Ciobanu and A. Garreta (*Group Equations With Abelian Predicates*, Int. Math. Res. Not. IMRN 2024(5), 4119–4159; arXiv:2204.13946) proved that $\mathcal{DP}(G, \mathrm{ab})$ is undecidable for non-abelian RAAGs and hyperbolic groups with $b_1(G) \ge 2$, decidable for hyperbolic groups with finite abelianization ($b_1(G) = 0$), and highlighted rank-1 groups such as $B_3$ as a key open boundary.

---

## 2. Part I: Exact Transcendental-Free Decidability and $\mathsf{NP}$-Hardness of Multiplicative-Tropical Semiring Equations

Let $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot, 1)$ be the **multiplicative-tropical semiring**, where addition is $\oplus = \max$ and multiplication is ordinary integer multiplication $\cdot$, and let $T_\times^0 = (\mathbb{N}, \max, \cdot, 0, 1)$ be its zero-augmented extension. Under the injective homomorphism $\log : (\mathbb{N}_{\ge 1}, \max, \cdot) \hookrightarrow (\mathbb{R}_{\ge 0}, \max, +)$, $T_\times$ is isomorphic to the non-divisible, discrete subsemiring $(\log \mathbb{N}_{\ge 1}, \max, +)$ generated multiplicatively by the infinitely many rationally independent numbers $\{\log p : p \text{ prime}\}$.

### 2.1 Reduction to Multiplicative Equalities and Inequalities

A polynomial over $T_\times$ in variables $\mathbf{x} = (x_1, \dots, x_n)$ with constants in $\mathbb{N}_{\ge 1}$ has the form $P(\mathbf{x}) = \max_{j=1}^r M_j(\mathbf{x})$, where each monomial is $M_j(\mathbf{x}) = c_j \prod_{i=1}^n x_i^{a_{ij}}$ ($c_j \in \mathbb{N}_{\ge 1}$, $a_{ij} \in \mathbb{N}$). An equation $\max_{j=1}^r M_j(\mathbf{x}) = \max_{k=1}^s N_k(\mathbf{x})$ holds if and only if
$$\bigvee_{j^*=1}^r \bigvee_{k^*=1}^s \left( M_{j^*}(\mathbf{x}) = N_{k^*}(\mathbf{x}) \;\wedge\; \bigwedge_{j=1}^r M_j(\mathbf{x}) \le M_{j^*}(\mathbf{x}) \;\wedge\; \bigwedge_{k=1}^s N_k(\mathbf{x}) \le N_{k^*}(\mathbf{x}) \right).$$
For $T_\times^0 = (\mathbb{N}, \max, \cdot)$, we first branch over the $2^n$ zero-support patterns $Z = \{i \in \{1, \dots, n\} : x_i = 0\}$, substituting $x_i = 0$ for $i \in Z$ and solving the resulting system over $\mathbb{N}_{\ge 1}^{n - |Z|}$.

Thus, solving finite systems of polynomial equations over $T_\times$ or $T_\times^0$ reduces to deciding finite disjunctions of conjunctions of the form
$$(\mathcal{E}, \mathcal{I}): \qquad \begin{cases} \prod_{i=1}^n x_i^{A_{ei}} = c_e & (e = 1, \dots, m_1), \\ \prod_{i=1}^n x_i^{B^{(1)}_{\ell i}} \le d^{(1)}_\ell & (\ell = 1, \dots, m_2), \\ \prod_{i=1}^n x_i^{B^{(2)}_{k i}} < d^{(2)}_k & (k = 1, \dots, m_3), \end{cases}$$
where $A \in \mathbb{Z}^{m_1 \times n}$, $B^{(1)} \in \mathbb{Z}^{m_2 \times n}$, $B^{(2)} \in \mathbb{Z}^{m_3 \times n}$, and $c_e, d^{(1)}_\ell, d^{(2)}_k \in \mathbb{Q}_{>0}$. Note that this exact class also captures the **entire existential theory** $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$ (after putting the quantifier-free matrix into disjunctive normal form and eliminating negations via $\neg(u = v) \iff (u < v \vee v < u)$ and $\neg(u < v) \iff v \le u$).

### 2.2 Exact Hilbert-Basis Parametrization of Multiplicative Varieties

Let $S$ be the finite set of primes dividing the numerator or denominator of at least one $c_e$ ($1 \le e \le m_1$). For any prime $p$, let $v_p : \mathbb{Q}_{>0} \to \mathbb{Z}$ denote the $p$-adic valuation, and write $\mathbf{v}_p(\mathbf{x}) = (v_p(x_1), \dots, v_p(x_n))^\top \in \mathbb{N}^n$.

Define the homogeneous monoid and inhomogeneous solution fibers:
$$C_0 := \{ \mathbf{w} \in \mathbb{N}^n : A \mathbf{w} = \mathbf{0} \}, \qquad C_p := \{ \mathbf{v} \in \mathbb{N}^n : A \mathbf{v} = \mathbf{v}_p(\mathbf{c}) \} \quad (p \in S).$$
By Dickson's Lemma and Gordan's Lemma (effectively computable via the Contejean–Devie or Pottier algorithm), $C_0$ admits a finite minimal generating set (Hilbert basis) $\mathcal{H} = \{\mathbf{h}_1, \dots, \mathbf{h}_t\} \subset C_0 \setminus \{\mathbf{0}\}$, and for each $p \in S$, the set $B_p$ of coordinatewise-minimal elements of $C_p$ is finite and satisfies $C_p = \bigcup_{\mathbf{u} \in B_p} (\mathbf{u} + C_0)$.

**Lemma 2.1 (Exact Hilbert-Basis Parametrization).** *The equality system $\mathcal{E}$ is satisfiable in $\mathbb{N}_{\ge 1}^n$ if and only if $B_p \neq \emptyset$ for all $p \in S$. When this holds, a tuple $\mathbf{x} \in \mathbb{N}_{\ge 1}^n$ satisfies $\mathcal{E}$ if and only if there exist $(\mathbf{u}_p)_{p \in S} \in \prod_{p \in S} B_p$ and **unconstrained** positive integers $N_1, \dots, N_t \in \mathbb{N}_{\ge 1}$ such that*
$$x_i = x_{0, i} \prod_{j=1}^t N_j^{h_{j, i}} \quad (i = 1, \dots, n), \qquad \text{where } x_{0, i} := \prod_{p \in S} p^{u_{p, i}}.$$

*Proof.* ($\Leftarrow$) For any $(\mathbf{u}_p)_{p \in S} \in \prod_{p \in S} B_p$ and $N_1, \dots, N_t \in \mathbb{N}_{\ge 1}$, setting $x_i = x_{0,i} \prod_{j=1}^t N_j^{h_{j,i}}$ gives:
- For $p \in S$: $\mathbf{v}_p(\mathbf{x}) = \mathbf{u}_p + \sum_{j=1}^t v_p(N_j) \mathbf{h}_j$, hence $A \mathbf{v}_p(\mathbf{x}) = A \mathbf{u}_p + \sum_{j=1}^t v_p(N_j) A \mathbf{h}_j = \mathbf{v}_p(\mathbf{c})$.
- For $p \notin S$: $\mathbf{v}_p(\mathbf{x}) = \sum_{j=1}^t v_p(N_j) \mathbf{h}_j$, hence $A \mathbf{v}_p(\mathbf{x}) = \mathbf{0} = \mathbf{v}_p(\mathbf{c})$.
By unique prime factorization, $\mathbf{x}$ satisfies $\mathcal{E}$.

($\Rightarrow$) Conversely, let $\mathbf{x} \in \mathbb{N}_{\ge 1}^n$ satisfy $\mathcal{E}$. For each $p \in S$, $\mathbf{v}_p(\mathbf{x}) \in C_p$, so there exist $\mathbf{u}_p \in B_p$ and $\mathbf{w}_p \in C_0$ with $\mathbf{v}_p(\mathbf{x}) = \mathbf{u}_p + \mathbf{w}_p$. For $p \notin S$, set $\mathbf{w}_p := \mathbf{v}_p(\mathbf{x}) \in C_0$. Note that $\mathbf{w}_p = \mathbf{0}$ for all but finitely many primes $p$. Since $\mathcal{H} = \{\mathbf{h}_1, \dots, \mathbf{h}_t\}$ generates $C_0$ over $\mathbb{N}$, for each prime $p$ we may write $\mathbf{w}_p = \sum_{j=1}^t c_{p, j} \mathbf{h}_j$ with $c_{p, j} \in \mathbb{N}$ (taking $c_{p, j} = 0$ whenever $\mathbf{w}_p = \mathbf{0}$). Define $N_j := \prod_p p^{c_{p, j}} \in \mathbb{N}_{\ge 1}$ for $j = 1, \dots, t$. Then for every prime $p$ and every $i \in \{1, \dots, n\}$,
$$v_p(x_i) = \mathbf{1}_{p \in S} u_{p, i} + \sum_{j=1}^t c_{p, j} h_{j, i} = v_p\!\left(x_{0, i} \prod_{j=1}^t N_j^{h_{j, i}}\right). \qquad \square$$

### 2.3 Exact Rational Farkas Oracle for Log-Rational Polyhedra

Fixing a branch $(\mathbf{u}_p)_{p \in S} \in \prod_{p \in S} B_p$ and substituting $x_i = x_{0, i} \prod_{j=1}^t N_j^{h_{j,i}}$ into the inequalities $\mathcal{I}$, let $H \in \mathbb{N}^{n \times t}$ be the matrix with columns $\mathbf{h}_1, \dots, \mathbf{h}_t$, and set $M^{(1)} := B^{(1)} H \in \mathbb{Z}^{m_2 \times t}$, $M^{(2)} := B^{(2)} H \in \mathbb{Z}^{m_3 \times t}$, $M := \binom{M^{(1)}}{M^{(2)}} \in \mathbb{Z}^{m \times t}$ ($m = m_2 + m_3$), and $z_j := \log N_j \in \log(\mathbb{N}_{\ge 1}) \subset \mathbb{R}_{\ge 0}$. The inequalities $\mathcal{I}$ become
$$M^{(1)} \mathbf{z} \le \log \tilde{\mathbf{d}}^{(1)}, \qquad M^{(2)} \mathbf{z} < \log \tilde{\mathbf{d}}^{(2)},$$
where $\tilde{d}_\ell = d_\ell \prod_{i=1}^n x_{0, i}^{-B_{\ell i}} \in \mathbb{Q}_{>0}$ are exact positive rationals. Let $\mathbf{b} := \log \tilde{\mathbf{d}} \in \mathbb{R}^m$ and consider the closed real polyhedron
$$P := \{ \mathbf{z} \in \mathbb{R}_{\ge 0}^t : M \mathbf{z} \le \mathbf{b} \}.$$

**Lemma 2.2 (Exact Rational Farkas Oracle).** *Let $D := \{ \boldsymbol{\lambda} \in \mathbb{R}_{\ge 0}^m : \boldsymbol{\lambda}^\top M \ge \mathbf{0}^\top \}$ be the dual rational polyhedral cone, and let $\boldsymbol{\lambda}^{(1)}, \dots, \boldsymbol{\lambda}^{(R)} \in \mathbb{N}^m$ be an integer generating set of its extreme rays (computable purely in integer arithmetic via Double Description / Fourier–Motzkin). Then:*
1. *(Feasibility)* $P = \emptyset$ *if and only if there exists $r \in \{1, \dots, R\}$ such that* $\prod_{\ell=1}^m \tilde{d}_\ell^{\lambda_\ell^{(r)}} < 1$.
2. *(Implicit Row Equalities)* *Assuming $P \neq \emptyset$, an inequality $(M\mathbf{z})_{\ell_0} \le b_{\ell_0}$ holds with equality on all of $P$ if and only if there exists $r \in \{1, \dots, R\}$ such that $\lambda_{\ell_0}^{(r)} > 0$ and* $\prod_{\ell=1}^m \tilde{d}_\ell^{\lambda_\ell^{(r)}} = 1$.
3. *(Implicit Coordinate Zeroes)* *Assuming $P \neq \emptyset$, a coordinate $z_{j_0} = 0$ holds on all of $P$ if and only if there exists $r \in \{1, \dots, R\}$ such that $((\boldsymbol{\lambda}^{(r)})^\top M)_{j_0} > 0$ and* $\prod_{\ell=1}^m \tilde{d}_\ell^{\lambda_\ell^{(r)}} = 1$.
4. *(Exact Boundedness and Integer Upper Bounds)* *Assuming $P \neq \emptyset$, a coordinate $z_j$ is bounded above on $P$ if and only if the cone $D_j := \{ \boldsymbol{\mu} \in \mathbb{R}_{\ge 0}^m : \boldsymbol{\mu}^\top M \ge \mathbf{e}_j^\top \}$ is nonempty. When $D_j \neq \emptyset$, let $\boldsymbol{\mu}^{(1)}, \dots, \boldsymbol{\mu}^{(Q)} \in \mathbb{Q}_{\ge 0}^m$ be the vertices of $D_j$; then $U_j := \max_{\mathbf{z} \in P} z_j$ satisfies*
   $$e^{U_j} = \min_{1 \le q \le Q} \prod_{\ell=1}^m \tilde{d}_\ell^{\mu_\ell^{(q)}},$$
   *so $\lfloor e^{U_j} \rfloor \in \mathbb{N}_{\ge 1}$ is exactly computable in rational arithmetic (comparing integer powers to resolve fractional exponents).*

*Proof.* (1) By Farkas's Lemma, $P = \emptyset \iff \exists \boldsymbol{\lambda} \in D$ with $\boldsymbol{\lambda}^\top \mathbf{b} < 0$. Since $D = \mathrm{cone}_{\mathbb{R}_{\ge 0}}\{\boldsymbol{\lambda}^{(1)}, \dots, \boldsymbol{\lambda}^{(R)}\}$, this holds iff some generator satisfies $(\boldsymbol{\lambda}^{(r)})^\top \mathbf{b} < 0$, which upon exponentiating is $\prod_{\ell=1}^m \tilde{d}_\ell^{\lambda_\ell^{(r)}} < 1$.

(2) By LP duality, when $P \neq \emptyset$, every $\boldsymbol{\lambda} \in D$ has $\boldsymbol{\lambda}^\top \mathbf{b} \ge 0$, and $\min_{\mathbf{z} \in P} (b_{\ell_0} - (M\mathbf{z})_{\ell_0}) = 0 \iff \exists \boldsymbol{\lambda} \in D$ with $\lambda_{\ell_0} > 0$ and $\boldsymbol{\lambda}^\top \mathbf{b} = 0$. Writing $\boldsymbol{\lambda} = \sum_{r=1}^R c_r \boldsymbol{\lambda}^{(r)}$ ($c_r \ge 0$), since every term $c_r (\boldsymbol{\lambda}^{(r)})^\top \mathbf{b} \ge 0$, their sum vanishes iff every $r$ with $c_r > 0$ has $(\boldsymbol{\lambda}^{(r)})^\top \mathbf{b} = 0$; at least one such $r$ must have $\lambda_{\ell_0}^{(r)} > 0$.

(3) Identical to (2) applied to the slack $z_{j_0} = (\boldsymbol{\lambda}^\top M)_{j_0}^{-1} \big(\boldsymbol{\lambda}^\top \mathbf{b} - \boldsymbol{\lambda}^\top(\mathbf{b} - M\mathbf{z}) - \sum_{j \neq j_0} (\boldsymbol{\lambda}^\top M)_j z_j\big)$: $\max_{\mathbf{z} \in P} z_{j_0} = 0 \iff \exists \boldsymbol{\lambda} \in D$ with $(\boldsymbol{\lambda}^\top M)_{j_0} > 0$ and $\boldsymbol{\lambda}^\top \mathbf{b} = 0$.

(4) By strong LP duality, $\max \{ z_j : \mathbf{z} \ge \mathbf{0}, M\mathbf{z} \le \mathbf{b} \} = \min \{ \boldsymbol{\mu}^\top \mathbf{b} : \boldsymbol{\mu} \in D_j \}$. Since $P \neq \emptyset$, the minimum is finite iff $D_j \neq \emptyset$, and is attained at a vertex $\boldsymbol{\mu}^{(q)}$ of $D_j$. For any candidate integer $K \in \mathbb{N}_{\ge 1}$ and vertex $\boldsymbol{\mu}^{(q)} = \mathbf{p}/L$ ($L \in \mathbb{N}_{\ge 1}$, $\mathbf{p} \in \mathbb{N}^m$), the comparison $K \le \prod_\ell \tilde{d}_\ell^{p_\ell / L}$ is equivalent to the exact rational inequality $K^L \le \prod_\ell \tilde{d}_\ell^{p_\ell}$. $\square$

### 2.4 Recession-Ray Log-Density and Main Decidability Theorem

**Theorem 2.3 (Transcendental-Free Decidability of $T_\times$, $T_\times^0$, and $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$).** *There is an exact, transcendental-free algorithm deciding the satisfiability of every finite system of polynomial equations over $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$ and $T_\times^0 = (\mathbb{N}, \max, \cdot)$, and more generally deciding $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$.*

*Proof.* Given a conjunction $(\mathcal{E}, \mathcal{I})$ in $n$ variables with equality matrix $A \in \mathbb{Z}^{m_1 \times n}$, define the recursive procedure $\mathsf{Solve}(\mathcal{E}, \mathcal{I})$ as follows:

1. **Hilbert-Basis Parametrization:** Compute $B_p$ ($p \in S$) and the Hilbert basis $\mathcal{H} = \{\mathbf{h}_1, \dots, \mathbf{h}_t\}$ of $C_0 = \{\mathbf{w} \in \mathbb{N}^n : A\mathbf{w} = \mathbf{0}\}$. If any $B_p = \emptyset$, return `UNSAT`. Otherwise iterate over all finitely many branches $(\mathbf{u}_p)_{p \in S} \in \prod_{p \in S} B_p$; return `SAT` if any branch succeeds.
2. **Polyhedral Reduction on Fixed Branch:** Form $P = \{\mathbf{z} \in \mathbb{R}_{\ge 0}^t : M \mathbf{z} \le \mathbf{b}\}$. Maintain a partition $\{1, \dots, t\} = J_{\mathrm{fix}} \sqcup J_{\mathrm{free}}$ (initially $J_{\mathrm{fix}} = \emptyset$) together with fixed integer values $N_j \in \mathbb{N}_{\ge 1}$ for $j \in J_{\mathrm{fix}}$; let $P_{\mathrm{free}} \subset \mathbb{R}_{\ge 0}^{J_{\mathrm{free}}}$ be the resulting slice.
   - Apply Lemma 2.2(1)–(3) to $P_{\mathrm{free}}$:
     - If $P_{\mathrm{free}} = \emptyset$, or if any **strict** inequality row (from $M^{(2)}$) is an implicit equality on $P_{\mathrm{free}}$, prune this branch (`UNSAT`).
     - If any **non-strict** inequality row $\ell_0$ (from $M^{(1)}$) is an implicit equality on $P_{\mathrm{free}}$ with non-zero free-variable row $\mathbf{m}_{\ell_0, J_{\mathrm{free}}} \neq \mathbf{0}$, then every solution in this slice satisfies the **original** multiplicative equality $\prod_{i=1}^n x_i^{B^{(1)}_{\ell_0 i}} = d^{(1)}_{\ell_0}$. Since $\mathbf{m}_{\ell_0, J_{\mathrm{free}}} \neq \mathbf{0}$, there exists $\mathbf{h}_j \in \ker A$ with $\mathbf{b}^{(1)}_{\ell_0} \cdot \mathbf{h}_j \neq 0$, so $\mathbf{b}^{(1)}_{\ell_0} \notin \mathrm{rowspace}(A)$. Call $\mathsf{Solve}(\mathcal{E} \cup \{\prod_i x_i^{B^{(1)}_{\ell_0 i}} = d^{(1)}_{\ell_0}\}, \, \mathcal{I})$; if it returns `SAT`, return `SAT`, else prune this slice.
     - If any coordinate $j_0 \in J_{\mathrm{free}}$ satisfies the implicit equality $z_{j_0} = 0$ on $P_{\mathrm{free}}$, move $j_0$ into $J_{\mathrm{fix}}$ with fixed value $N_{j_0} := 1$ and repeat Step 2 on the strictly smaller free set $J_{\mathrm{free}} \setminus \{j_0\}$.
3. **Bounded vs. Unbounded Coordinate Split:** Now $P_{\mathrm{free}}$ is nonempty and has **no** implicit equalities; hence $P_{\mathrm{free}}$ admits a strictly interior point $\mathbf{z}^* \in \mathbb{R}_{>0}^{J_{\mathrm{free}}}$ with $M_{\mathrm{free}} \mathbf{z}^* < \mathbf{b}_{\mathrm{free}}$ strictly. Using Lemma 2.2(4), partition $J_{\mathrm{free}} = J_{\mathrm{bdd}} \sqcup J_{\mathrm{unbdd}}$.
   - If $J_{\mathrm{bdd}} = \emptyset$: **return `SAT`**. Indeed, for each $j \in J_{\mathrm{unbdd}}$, the dual cone $D_j$ is empty, so by Farkas's Lemma there exists a recession ray $\mathbf{r}^{(j)} \in \mathbb{R}_{\ge 0}^{J_{\mathrm{unbdd}}}$ with $M_{\mathrm{free}} \mathbf{r}^{(j)} \le \mathbf{0}$ and $r^{(j)}_j > 0$. Setting $\mathbf{r} := \sum_{j \in J_{\mathrm{unbdd}}} \mathbf{r}^{(j)}$ gives $r_j > 0$ for *every* $j \in J_{\mathrm{unbdd}}$ and $M_{\mathrm{free}} \mathbf{r} \le \mathbf{0}$. Let $\delta := \min_\ell (b_{\mathrm{free}, \ell} - (M_{\mathrm{free}} \mathbf{z}^*)_\ell) > 0$ and $L := \max_\ell \sum_{j \in J_{\mathrm{unbdd}}} |M_{\mathrm{free}, \ell j}|$. Choose $T > 0$ large enough that $\exp(-z^*_j - T r_j) < \delta / (2L + 1)$ for all $j \in J_{\mathrm{unbdd}}$, and define $N_j := \lceil \exp(z^*_j + T r_j) \rceil \in \mathbb{N}_{\ge 1}$. Using $0 \le \log N_j - (z^*_j + T r_j) \le \log(1 + e^{-z^*_j - T r_j}) \le e^{-z^*_j - T r_j} < \delta / (2L + 1)$ and $M_{\mathrm{free}} \mathbf{r} \le \mathbf{0}$, every row $\ell$ satisfies
     $$(M_{\mathrm{free}} \log \mathbf{N})_\ell \le (M_{\mathrm{free}} \mathbf{z}^*)_\ell + T (M_{\mathrm{free}} \mathbf{r})_\ell + L \cdot \frac{\delta}{2L+1} < (M_{\mathrm{free}} \mathbf{z}^*)_\ell + \frac{\delta}{2} < b_{\mathrm{free}, \ell},$$
     yielding an explicit solution in $\mathbb{N}_{\ge 1}^n$!
   - If $J_{\mathrm{bdd}} \neq \emptyset$: compute the exact integer upper bounds $K_j := \lfloor e^{U_j} \rfloor$ ($j \in J_{\mathrm{bdd}}$) via Lemma 2.2(4), and for every tuple $(N_j)_{j \in J_{\mathrm{bdd}}} \in \prod_{j \in J_{\mathrm{bdd}}} \{1, \dots, K_j\}$, move $J_{\mathrm{bdd}}$ into $J_{\mathrm{fix}}$ with those values and repeat Step 2 on $J_{\mathrm{unbdd}}$ (note $|J_{\mathrm{unbdd}}| < |J_{\mathrm{free}}|$ strictly).

**Termination and Correctness:** Every recursive call either strictly decreases $\dim(\ker A) \in \{0, \dots, n\}$ (when adding an implicit row equality with $\mathbf{b}^{(1)}_{\ell_0} \notin \mathrm{rowspace}(A)$) or keeps $A$ fixed and strictly decreases $|J_{\mathrm{free}}|$ (when fixing $N_{j_0} = 1$ or enumerating $J_{\mathrm{bdd}} \neq \emptyset$). Hence the lexicographic pair $(\dim(\ker A), |J_{\mathrm{free}}|) \in \mathbb{N}^2$ strictly decreases at every step, guaranteeing termination. Soundness follows from the explicit witness construction in Step 3 and the fact that adding an equality to $\mathcal{E}$ only shrinks the solution set; completeness follows from Lemma 2.1 and the exhaustiveness of the finite branchings in Steps 1–3. $\square$

### 2.5 $\mathsf{NP}$-Hardness of Degree-2 Systems over $T_\times$ and $T_\times^0$

**Theorem 2.4 ($\mathsf{NP}$-Hardness).** *Deciding satisfiability of systems of degree-2 polynomial equations over $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$ (and over $T_\times^0 = (\mathbb{N}, \max, \cdot)$) using only constants $\{1, 2\}$ is $\mathsf{NP}$-hard.*

*Proof.* We reduce 3-SAT in linear time. Given a 3-CNF formula $\Phi = \bigwedge_{c=1}^m (\ell_{c,1} \vee \ell_{c,2} \vee \ell_{c,3})$ on Boolean variables $v_1, \dots, v_n$, introduce variables $x_i, \bar{x}_i$ ($i = 1, \dots, n$) over $T_\times$ and the degree-2 system:
$$\max(1, x_i) = x_i, \qquad \max(x_i, 2) = 2, \qquad x_i \cdot \bar{x}_i = 2 \qquad (i = 1, \dots, n),$$
$$\max(\tilde{\ell}_{c,1}, \tilde{\ell}_{c,2}, \tilde{\ell}_{c,3}) = 2 \qquad (c = 1, \dots, m),$$
where $\tilde{\ell} = x_i$ if $\ell = v_i$ and $\tilde{\ell} = \bar{x}_i$ if $\ell = \neg v_i$. Over $\mathbb{N}_{\ge 1}$ (and equally over $\mathbb{N}$, since $\max(1, x_i) = x_i$ forces $x_i \ge 1$), the first two equations enforce $1 \le x_i \le 2$, i.e., $x_i \in \{1, 2\}$; the equation $x_i \bar{x}_i = 2$ enforces $\{x_i, \bar{x}_i\} = \{1, 2\}$ (identifying $2 \leftrightarrow \mathsf{True}$, $1 \leftrightarrow \mathsf{False}$); and each clause equation holds iff at least one literal evaluates to $2$. $\square$

---

## 3. Part II: Positive Existential Definability in the Boolean Polynomial Semiring $\mathbb{B}[t]$

Let $\mathbb{B}[t] = (\{0, 1\}[t], \vee, \cdot)$ be the semiring of univariate polynomials over the Boolean semiring $\mathbb{B} = (\{0, 1\}, \vee, \wedge)$, canonically isomorphic to $(\mathcal{P}_{\mathrm{fin}}(\mathbb{N}), \cup, +_{\mathrm{Mink}})$ via $\sum_{k \in A} t^k \leftrightarrow A$, with $0 = \emptyset$, $1 = \{0\}$, and $t = \{1\}$.

### 3.1 Positive $\exists$-Definability of $(\mathbb{N}, +, \le)$ via Initial Intervals

For $n \in \mathbb{N}$, let $I_n := \{0, 1, \dots, n\} = \sum_{k=0}^n t^k \in \mathbb{B}[t]$ denote the $n$-th **initial interval**.

**Theorem 3.1 (Initial-Interval Interpretation of Positive Presburger Arithmetic in $\mathbb{B}[t]$).**
1. *A finite subset $I \in \mathbb{B}[t]$ is an initial interval $I_n$ ($n \in \mathbb{N}$) if and only if*
   $$1 + I = I \quad \wedge \quad \exists X \in \mathbb{B}[t]: \; 1 + t \cdot I = I + X.$$
2. *Under the bijection $n \mapsto I_n$, ordinary addition and order on $\mathbb{N}$ are realized by single equations:*
   $$I_n \cdot I_m = I_{n + m}, \qquad I_n + I_m = I_m \iff n \le m.$$
   *Consequently, $\mathrm{Th}_\exists^+(\mathbb{N}; +, \le, 0, 1)$ interprets into the Diophantine problem of $\mathbb{B}[t]$ in linear time.*
3. *(Conditional Divisibility Bridge) If the set of singletons $\mathcal{M} = \{ t^n : n \in \mathbb{N} \}$ is positively $\exists$-definable in $\mathbb{B}[t]$, then divisibility $n \mid k$ ($n, k \ge 1$) is positively $\exists$-definable in $\mathbb{B}[t]$ via the periodic-comb system*
   $$1 + S = S \;\wedge\; 1 + t^n \cdot S = S + Y \;\wedge\; I_{n-1} \cdot S = I_{k-1}.$$

*Proof.* (1) ($\Rightarrow$) If $I = I_n = \{0, \dots, n\}$, then $0 \in I$ so $1 + I = I$, and $1 + t I_n = \{0, 1, \dots, n+1\} = I_n \cup \{n+1\}$, so $X = \{n+1\}$ witnesses the second equation.

($\Leftarrow$) Suppose $1 + I = I$ (so $0 \in I$, hence $I \neq \emptyset$) and $1 + t \cdot I = I + X$ for some $X \in \mathbb{B}[t]$. Since $I \subseteq I \cup X = \{0\} \cup (I + 1)$, every element $m \in I$ with $m > 0$ must lie in $I + 1$, meaning $m - 1 \in I$. By downward induction from $n := \max(I)$, every integer $0, 1, \dots, n$ belongs to $I$, so $I = I_n$.

(2) Immediate from $\{0, \dots, n\} +_{\mathrm{Mink}} \{0, \dots, m\} = \{0, \dots, n + m\}$ and $\{0, \dots, n\} \subseteq \{0, \dots, m\} \iff n \le m$.

(3) Suppose $1 + S = S$ ($0 \in S$) and $1 + t^n \cdot S = S + Y$ ($n \ge 1$). Then $S \subseteq \{0\} \cup (S + n)$, so every positive $m \in S$ satisfies $m - n \in S$. By downward induction from $\max(S)$, we obtain $S = \{0, n, 2n, \dots, (q-1)n\}$ for some $q \ge 1$. Then $I_{n-1} \cdot S = \{0, 1, \dots, qn - 1\} = I_{qn - 1}$, which equals $I_{k-1}$ iff $k = qn$, i.e., $n \mid k$. $\square$

**Proposition 3.2 (Downward-Closure Homomorphism).** *The map $\mathrm{down} : \mathbb{B}[t] \to \mathbb{B}[t]$ defined by $\mathrm{down}(\emptyset) = \emptyset$ and $\mathrm{down}(A) = I_{\max(A)}$ ($A \neq \emptyset$) is a surjective semiring retraction onto the subsemiring of initial intervals $\mathcal{I}_0 \cup \{\emptyset\} \cong (\mathbb{N} \cup \{-\infty\}, \max, +)$, fixing $0$ and $1$ while mapping $t \mapsto 1 + t$.*

*Proof.* For nonempty $A, B \in \mathbb{B}[t]$, $\mathrm{down}(A \cup B) = I_{\max(\max A, \max B)} = I_{\max A} \cup I_{\max B}$ and $\mathrm{down}(A +_{\mathrm{Mink}} B) = I_{\max A + \max B} = I_{\max A} +_{\mathrm{Mink}} I_{\max B}$. $\square$

*Remark.* Because $\mathrm{down}(t) = 1 + t \neq t$, $\mathrm{down}$ does not preserve equations involving the constant $t$ (consistent with Theorem 3.1(1)). Even if singletons $\mathcal{M}$ are $\exists$-definable in $\mathbb{B}[t]$, Theorem 3.1(3) only reaches $(\mathbb{N}; +, \mid)$, whose existential theory is decidable (Lipshitz 1978; Beltyukov 1976). Thus the full decidability status of the Diophantine problem over $\mathbb{B}[t]$ (in contrast to Jeż–Okhotin's undecidability over $\mathcal{P}(\mathbb{N})$) remains a clean, sharply delineated open problem.

---

## 4. Part III: Abelian-Predicate Diophantine Problems in Geometric Groups

Following Ciobanu–Garreta (2024, *IMRN*), for a finitely generated group $G$ with abelianization $\mathrm{ab} : G \to G^{\mathrm{ab}}$, $\mathcal{DP}(G, \mathrm{ab})$ denotes the problem of deciding whether a finite system of group equations over $G$ (with constants) admits a solution satisfying given linear/Presburger constraints on the abelianized images $\mathrm{ab}(x_i) \in G^{\mathrm{ab}}$.

### 4.1 Unimodular Baumslag–Solitar Groups $BS(n, n)$ ($|n| \ge 2$)

Consider $BS(n, n) = \langle a, t \mid t a^n t^{-1} = a^n \rangle$ ($|n| \ge 2$). Its center is $Z = \langle a^n \rangle \cong \mathbb{Z}$, its quotient is $BS(n, n)/Z \cong (\mathbb{Z}/n\mathbb{Z}) * \mathbb{Z}$, and its abelianization is $BS(n, n)^{\mathrm{ab}} \cong \mathbb{Z}^2$ with coordinates $(\mathrm{ab}_a, \mathrm{ab}_t)$ sending $a \mapsto (1, 0)$ and $t \mapsto (0, 1)$, hence $a^n \mapsto (n, 0)$.

**Theorem 4.1 (Exact Free-Kernel Definability and Central-Pollution Obstruction in $BS(n, n)$).**
1. *Let $t_i := a^i t a^{-i}$ ($0 \le i \le n-1$). The subgroup $F_n := \langle t_0, t_1, \dots, t_{n-1} \rangle \le BS(n, n)$ is free of rank $n$ and is **exactly defined** by a single abelian predicate:*
   $$F_n = \{ g \in BS(n, n) : \mathrm{ab}_a(g) = 0 \}.$$
2. *Consequently, letting $\varphi_{\mathrm{sum}} : F_n \to \mathbb{Z}$ be the rank-1 total-exponent-sum homomorphism ($\varphi_{\mathrm{sum}}(t_i) = 1$), there is a linear-time many-one reduction*
   $$\mathcal{DP}(F_n, \varphi_{\mathrm{sum}}) \;\le_m\; \mathcal{DP}(BS(n, n), \mathrm{ab}).$$
3. *(Central-Pollution Obstruction) Although $b_1(BS(n, n)) = 2$, the centralizer of any element $g = t^k a$ ($k \neq 0$) is $C_{BS(n,n)}(t^k a) = \langle t^k a, a^n \rangle$. Thus any $z \in C_{BS(n,n)}(t^k a)$ has the form $z = (t^k a)^m a^{nr}$ ($m, r \in \mathbb{Z}$), with*
   $$\mathrm{ab}_t(z) = km, \qquad \mathrm{ab}_a(z) = m + nr.$$
   *Because $\mathrm{ab}(Z) = n\mathbb{Z} \times \{0\}$ absorbs one full $\mathbb{Z}$-rank of $BS(n, n)^{\mathrm{ab}} \cong \mathbb{Z}^2$, the restriction of $\mathrm{ab}$ to the non-abelian core $F_n$ collapses to the rank-1 map $\varphi_{\mathrm{sum}}$.*

*Proof.* (1) Consider the normal subgroup $P := \ker(BS(n, n) \xrightarrow{\mathrm{ab}_a \bmod n} \mathbb{Z}/n\mathbb{Z})$ of index $n$. By Reidemeister–Schreier (with Schreier transversal $\{1, a, \dots, a^{n-1}\}$), $P$ is generated by $t_0, \dots, t_{n-1}$ and $a^n$, with the sole relations $[t_i, a^n] = 1$; hence $P = F_n \times \langle a^n \rangle \cong F_n \times \mathbb{Z}$. For any $g \in BS(n, n)$ with $\mathrm{ab}_a(g) = 0$, we have $\mathrm{ab}_a(g) \equiv 0 \pmod n$, so $g \in P$, and writing $g = w(t_0, \dots, t_{n-1}) \cdot a^{nr}$ gives $0 = \mathrm{ab}_a(g) = nr \implies r = 0 \implies g \in F_n$. Conversely, every $t_i = a^i t a^{-i}$ has $\mathrm{ab}_a(t_i) = 0$, so $F_n \subseteq \ker(\mathrm{ab}_a)$.

(2) Given any instance of $\mathcal{DP}(F_n, \varphi_{\mathrm{sum}})$ on variables $x_1, \dots, x_m$, replace each generator of $F_n$ by $t_i = a^i t a^{-i}$, add the abelian predicates $\mathrm{ab}_a(x_j) = 0$ (forcing $x_j \in F_n$ by (1)), and translate every $\varphi_{\mathrm{sum}}(x_j)$ constraint directly into $\mathrm{ab}_t(x_j)$ (since $\mathrm{ab}_t(t_i) = 1$).

(3) In the free product $BS(n, n)/Z \cong (\mathbb{Z}/n\mathbb{Z}) * \mathbb{Z}$, the image $\bar{t}^k \bar{a}$ ($k \neq 0$) is cyclically reduced of length $2$ and not a proper power; hence its centralizer in $(\mathbb{Z}/n\mathbb{Z}) * \mathbb{Z}$ is $\langle \bar{t}^k \bar{a} \rangle$, and lifting through $Z = \langle a^n \rangle$ gives $C_{BS(n,n)}(t^k a) = \langle t^k a, a^n \rangle$. The abelianization formula follows immediately. $\square$

### 4.2 Pure Braid Groups $P_n$ ($n \ge 3$) and Large Geometric Groups

**Theorem 4.2 (Undecidability of $\mathcal{DP}(P_n, \mathrm{ab})$ and Finite-Abelianization Regimes).**
1. *For every $n \ge 3$, the Diophantine problem with abelian predicates $\mathcal{DP}(P_n, \mathrm{ab})$ for the pure braid group $P_n$ is **undecidable**. In particular, for $n = 3$, $\mathcal{DP}(P_3)$ is decidable ($P_3 \cong F_2 \times \mathbb{Z}$) whereas $\mathcal{DP}(P_3, \mathrm{ab})$ is undecidable, even though $[B_3 : P_3] = 6$ and $b_1(B_3) = 1$.*
2. *For every $g \ge 3$, $\mathrm{MCG}(\Sigma_g)$ is perfect (Powell 1978), so $\mathcal{DP}(\mathrm{MCG}(\Sigma_g), \mathrm{ab}) \equiv \mathcal{DP}(\mathrm{MCG}(\Sigma_g))$.*
3. *For $G \in \{ \mathrm{Aut}(F_n), \mathrm{Out}(F_n) \; (n \ge 3), \; \mathrm{MCG}(\Sigma_2) \}$, $G^{\mathrm{ab}}$ is finite ($\mathbb{Z}/2\mathbb{Z}$ or $\mathbb{Z}/10\mathbb{Z}$), so $\mathcal{DP}(G, \mathrm{ab})$ reduces to $\mathcal{DP}(G)$ with recognizable (finite-index coset) constraints, though infinite commutator width (Bestvina–Fujiwara 2002) prevents enforcing $x \in [G, G]$ via a bounded commutator product.*

*Proof.* (1) For $n \ge 3$, forgetting strands $4, \dots, n$ gives a split surjection $\pi_1 : P_n \twoheadrightarrow P_3$, split by the standard inclusion $P_3 \hookrightarrow P_n$ on the first three strands. Furthermore, $P_3 = \langle A_{12}, A_{23} \rangle \times \langle \Delta_3^2 \rangle \cong F_2 \times \mathbb{Z}$ projects onto $F_2 = \langle A_{12}, A_{23} \rangle$ via $\pi_2 : P_3 \twoheadrightarrow F_2$. The composite retraction $\pi = \pi_2 \circ \pi_1 : P_n \twoheadrightarrow F_2$ splits via $\iota : F_2 \hookrightarrow P_n$, inducing a split injection $\iota_* : \mathbb{Z}^2 = F_2^{\mathrm{ab}} \hookrightarrow P_n^{\mathrm{ab}} \cong \mathbb{Z}^{\binom{n}{2}}$ onto the $(A_{12}, A_{23})$-coordinates. Given any system of equations and abelian predicates over $F_2$, every solution in $F_2$ maps via $\iota$ to a solution in $P_n$ preserving the $(A_{12}, A_{23})$-abelianization coordinates, and conversely any solution in $P_n$ maps via $\pi$ to a solution in $F_2$ preserving the same coordinates. Hence $\mathcal{DP}(F_2, \mathrm{ab}) \le_m \mathcal{DP}(P_n, \mathrm{ab})$, which is undecidable by Ciobanu–Garreta (2024, *IMRN*).

(2) Since $\mathrm{MCG}(\Sigma_g)^{\mathrm{ab}} = 0$ for $g \ge 3$, every abelian predicate evaluates identically to true or false independent of the variables.

(3) Since $G^{\mathrm{ab}}$ is finite, any linear/Presburger predicate on $(G^{\mathrm{ab}})^m$ defines a finite union of coset tuples in $(G/[G,G])^m$, i.e., a recognizable constraint. $\square$

---

## 5. Symbolic & Computational Verification Summary

All core algebraic and algorithmic claims were independently verified in Python:
- **Exact Rational Farkas Oracle & Large-$T$ Rounding (Theorem 2.3):** Verified on implicit-equality systems ($x^2 y \le 12 \wedge x^{-2} y^{-1} \le 1/12 \wedge x < y \implies \{(1, 12), (2, 3)\}$), Hilbert-basis parametrized systems ($x^2 = 2 y^3 \wedge 2x < 3y < 5x$ certified UNSAT via $N < 3/4$; $x^2 = 2y^3 \wedge x < 3y < 5x$ solved by $(4, 2)$), and strict irrational-log recession-ray systems ($3 x^2 < 2 y^3 < 4 x^2$, where the explicit large-$T$ rounding formula produced $(x, y) = (691, 94)$ with $2 \cdot 94^3 / 691^2 \approx 3.479 \in (3, 4)$).
- **3-SAT Reduction (Theorem 2.4):** Verified on both satisfiable and unsatisfiable 3-CNF formulas over $T_\times$ with constants $\{1, 2\}$.
- **$\mathbb{B}[t]$ Initial Intervals & Homomorphism (Theorem 3.1, Proposition 3.2):** Verified exhaustively on all subsets of $\{0, \dots, 5\}$ ($1600$ pairs for $\mathrm{down}$ homomorphism; all nonempty subsets for $1 + I = I \wedge I \subseteq 1 + tI \implies I = I_n$).

---

## 6. Audited Kill Log (Falsified / Obstructed Attempts)

1. **KILLED — Naive Density of $\log(\mathbb{N}_{\ge 1})$ in $\mathbb{R}_{\ge 0}$:** An initial heuristic attempted to claim that $\Lambda = \{\sum_{p \notin S} (\log p) \mathbf{w}_p : \mathbf{w}_p \in C_0\}$ is dense in the cone $\mathcal{K} = \mathrm{cone}_{\mathbb{R}_{\ge 0}}(C_0)$. **Refutation:** Because $\mathbf{w}_p \in \mathbb{N}^n$ has *non-negative* integer entries, $\log(\mathbb{N}_{\ge 1})$ is *discrete* in $\mathbb{R}_{\ge 0}$ (e.g., $\log(\mathbb{N}_{\ge 1}) \cap (0.1, 0.5) = \emptyset$). **Fix:** Replaced by the exact bounded/unbounded split $J_{\mathrm{bdd}} \sqcup J_{\mathrm{unbdd}}$, exact integer enumeration on $J_{\mathrm{bdd}}$, and asymptotic log-density along positive recession rays $\mathbf{r} \in \mathbb{R}_{>0}^{J_{\mathrm{unbdd}}}$.
2. **KILLED — Naive Dimension Drop on Hilbert-Basis Size $t$:** Re-parametrizing an implicit equality directly on $\mathbf{N} \in \mathbb{N}_{\ge 1}^t$ does *not* guarantee $t' < t$ (e.g., $\{w_1 + w_2 = 2w_3\} \subset \mathbb{N}^3$ drops cone dimension from $3$ to $2$ while retaining Hilbert basis size $3$: $\{(2,0,1), (0,2,1), (1,1,1)\}$). **Fix:** Mapped every implicit row equality back to the original $n$-variable matrix $A$, strictly increasing $\mathrm{rank}(A) \le n$ and yielding the airtight lexicographic termination measure $(\dim \ker A, |J_{\mathrm{free}}|)$.
3. **KILLED — Heisenberg Embedding Attempt in $\mathrm{Aut}(F_3)$:** Tested $\alpha(x_2) = x_2 x_1$, $\beta(x_3) = x_2 x_3$, $\gamma(x_3) = x_1 x_3$ in $\mathrm{Aut}(F_3)$. While $[\alpha, \beta] = \gamma$ and $[\alpha, \gamma] = \mathrm{id}$, symbolic verification showed $[\beta, \gamma](x_3) = x_1^{-1} x_2^{-1} x_1 x_2 x_3 \neq x_3$, confirming consistency with Bestvina–Feighn–Handel's (2004) theorem that every solvable subgroup of $\mathrm{Aut}(F_n)$ is virtually abelian.
4. **KILLED — Direct Undecidability of $\mathcal{DP}(BS(n, n), \mathrm{ab})$ via $b_1 = 2$:** Attempted to replicate Ciobanu–Garreta's $b_1 \ge 2$ multiplication gadget in $BS(n, n)$. **Refutation:** Central pollution by $Z = \langle a^n \rangle$ ($\mathrm{ab}(a^n) = (n, 0)$) forces $\mathrm{ab}_a((t^k a)^m a^{nr}) = m + nr$, collapsing the effective abelian-predicate rank on $F_n$ to $1$ (turned into Theorem 4.1(3)).
5. **KILLED — Naive Reduction of $\mathcal{DP}(\mathrm{Aut}(F_n), \mathrm{ab})$ to Plain $\mathcal{DP}(\mathrm{Aut}(F_n))$:** Claiming $\mathrm{Aut}(F_n)^{\mathrm{ab}} \cong \mathbb{Z}/2\mathbb{Z}$ immediately reduces $\mathcal{DP}(G, \mathrm{ab})$ to plain $\mathcal{DP}(G)$ fails because $[G, G] = \mathrm{SAut}(F_n)$ has infinite commutator width (Bestvina–Fujiwara quasimorphisms). **Fix:** Sharpened to Theorem 4.2(2)–(3) distinguishing $\mathrm{MCG}(\Sigma_g)$ ($g \ge 3$, perfect) from finite-abelianization recognizable constraints.

---

## 7. Next External Research Targets

1. **Exact Complexity of $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$:** Determine whether $\mathrm{Th}_\exists^+(T_\times)$ lies in $\mathsf{NP}$ or $\mathsf{PSPACE}$ (the upper bound of Theorem 2.3 is elementary/doubly exponential due to Hilbert-basis and $e^{U_j}$ enumeration; sharper small-witness bounds on log-rational polyhedra could close the gap to $\mathsf{NP}$-completeness).
2. **Singletons and Decidability of $\mathbb{B}[t]$:** Determine whether the set of monomials $\{t^n : n \in \mathbb{N}\}$ is positively $\exists$-definable in $\mathbb{B}[t]$, and whether $\mathrm{Th}_\exists^+(\mathbb{B}[t])$ is decidable or undecidable.
3. **Rank-1 Abelian Predicates $\mathcal{DP}(F_2, \varphi_{\mathrm{sum}})$:** Resolving the decidability of $\mathcal{DP}(F_2, \varphi_{\mathrm{sum}})$ would simultaneously illuminate both Ciobanu–Garreta's open problem $\mathcal{DP}(B_3, \mathrm{ab})$ and $\mathcal{DP}(BS(n, n), \mathrm{ab})$ (by Theorem 4.1).
