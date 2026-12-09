# Effective Pell, S-Unit Enumeration, and the Blueprint–Manin Crossover

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00889` or `hexagon:2612.00881`. No formal verification and no computation-as-proof are used.

> **Provenance note on conditional inputs.** Both `hexagon:2612.00881` (an unaudited, withdrawn AI-generated preprint depending on announced effective Subspace and $abc$ theorems of L. Alpöge and collaborator) and `hexagon:2612.00889` (an unaudited mixed-authorship preprint depending on announced effective optimal-subvariety and height-bounded model theorems for mixed Shimura varieties) are treated strictly as named black-box hypotheses — `(H-SUnit)`, `(H-FermatFS)`, `(H-AbelPell)`, and `(H-UMM)` — stated explicitly before every conditional theorem. All unconditional theorems (Theorems 1, 3, 5, and 7(1)) stand independently of both preprints.

## Question

Two sharp boundaries have emerged in the Manin Diophantine hierarchy:

1. **The $\mathbb{F}_1$ / blueprint relation-length dichotomy** (`BlueprintRelationLengthAndTheManinHierarchy`, `LengthThreeClosingRelationLaw`): length-$\le 2$ (binomial/multiplicative) relations stay decidable, whereas a single cancellative length-$3$ additive relation $x + y = z$ ignites $\Sigma^0_1$-completeness over $\mathbb{Z}$, $\mathbb{Q}$ (`arXiv:2611.16130`), and totally real number fields (`arXiv:2612.08971`). Yet idempotent/selective length-$3$ relations such as $\mathrm{Id}(\mathbb{Z}) = (\mathbb{N}, \gcd, \cdot)$ stay in $\mathrm{NP}$. What happens when the additive relation IS genuinely cancellative field addition, but variables are restricted to a finite-rank $S$-unit group $\mathcal{O}_{K,S}^\times$?
2. **The Pell branch of $\mathrm{BLIN}_2$** (`PellResidueClassesHaveShortCertificates`): over $\mathbb{Z}$, the Pell equation $x^2 - D y^2 = 1$ always has a nontrivial solution for non-square $D > 0$, and residue-class membership ($\mathrm{PELLRES}_{\mathbb{Z}}$) lies in $\mathrm{NP}$ unconditionally via compact representations in the finite quotient $\mathbb{Z}[\sqrt{D}]/(Q)$. What is the exact function-field / polynomial analogue $\mathrm{PELLRES}_{K[t]}$ over $K[t]$, where quotients $K[t][\sqrt{D}]/(Q)$ are infinite Artinian $K$-algebras and existence of a nontrivial Pell unit is controlled by torsion on hyperelliptic Jacobians (Abel 1826)?

We cross both questions with the effective $S$-unit / fixed-support generalized Fermat claims of `hexagon:2612.00881` and the effective uniform Manin–Mumford / Abel's Pell claims of `hexagon:2612.00889`.

**Summary of findings.**
- **Toric / $S$-unit collapse (Theorems 1–3):** Over any finite-rank $S$-unit group $U = \mathcal{O}_{K,S}^\times$, every $m$-ary polynomial predicate $P(x_1, \dots, x_m) = 0$ over $K$ collapses to a finite union of cosets of multiplicative subgroups (length-2 binomial systems). Unconditionally, $(U; \cdot, 1, \{c\}_{c \in U}, \{Z_P\}_{P \in K[X]})$ is a definitional expansion of the pure finitely generated abelian group $(U; \cdot, 1, \{c\}_{c \in U})$. Conditionally on `(H-SUnit)` (`hexagon:2612.00881`), this collapse is effective and the **entire first-order theory** $\mathrm{Th}(U; \cdot, 1, \{c\}_{c \in U}, \{Z_P\})$ is decidable. Removing *either* finite rank (passing to $K^\times$) *or* non-closure of addition (passing to $\mathcal{O}_{K,S}$) immediately restores $\Sigma^0_1$-completeness via a single 3-term relation $x + y = z$ (unconditionally, using `arXiv:2611.16130` / `arXiv:2612.08971` and a 6-atom $t$-shift encoding).
- **Fixed-support generalized Fermat trichotomy (Theorem 4):** Conditionally on `(H-FermatFS)` (`hexagon:2612.00881`), the variable-exponent hyperbolic generalized Fermat problem $a x^p + b y^q = c z^r$ ($1/p + 1/q + 1/r < 1$) is decidable, completing a sharp trichotomy with the Euclidean CM genus-one layer (`EuclideanSignaturesAndTheCMGenusOneLayer`) and the spherical genus-0 layer.
- **Polynomial $\mathrm{PELLRES}_{K[t]}$ and family Abel's Pell (Theorems 5–6):** For any *fixed* squarefree $D(t) \in K[t]$ over a number field $K$, both Abel's Pell problem $X^2 - D Y^2 = 1$ and the full residue-class norm problem $\mathrm{PELLRES}_{K[t]}$ ($X^2 - D Y^2 = d(t)$, $(X, Y) \equiv (A_0, B_0) \bmod Q(t)$) are **unconditionally decidable** — using Artinian primary decomposition, Kronecker's theorem, and characteristic-$0$ nilpotent logarithms in the Pellian case, and effective Néron–Tate height bounds in the non-Pellian case. For 1-parameter algebraic families $D_\lambda(t)$ of genus $g \ge 2$, the parametric Pellian locus and parametric Pell-branch $\mathrm{PELLRES}_{K[t]}$ become effectively decidable conditionally on `(H-AbelPell)` (`hexagon:2612.00889`).
- **Unified unlikely-intersection floor (Theorem 7):** Conditionally on `(H-UMM)` (`hexagon:2612.00889`), algebraic subvariety queries over abelian torsion $A(\bar{K})_{\mathrm{tors}}$ also collapse effectively to coset intersections, placing both toric ($S$-unit) and abelian (torsion) unlikely-intersection regimes on the same decidable coset floor strictly below the genus-one Mordell–Weil layer and the $\Sigma^0_1$-complete wall.

---

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Non-uniform collapse on $S$-units:** For every number field $K$, finite $S \supseteq S_\infty$, and $P \in K[x_1, \dots, x_m]$, $Z_P(\mathcal{O}_{K,S}^\times)$ is a finite union of cosets of subgroups of $(\mathcal{O}_{K,S}^\times)^m$. Hence $(\mathcal{O}_{K,S}^\times; \cdot, 1, \{c\}, \{Z_P\})$ is a definitional expansion of the pure abelian group $(\mathcal{O}_{K,S}^\times; \cdot, 1, \{c\})$. | Proved, **unconditional** (uses Evertse–Schlickewei–Schmidt 2002) |
| 2 | **Effective collapse & full first-order decidability on $S$-units:** Under `(H-SUnit)`, the binomial coset decomposition of $Z_P(\mathcal{O}_{K,S}^\times)$ is effectively computable, and the full first-order theory $\mathrm{Th}(\mathcal{O}_{K,S}^\times; \cdot, 1, \{c\}, \{Z_P\})$ is decidable. | Proved, **conditional on `hexagon:2612.00881`** (`(H-SUnit)`) |
| 3 | **Sharp structural crossover ($K^\times$ and $\mathcal{O}_{K,S}$ ignite):** For any infinite field $K$, conjunctive existential satisfiability over $(K^\times; \cdot, 1, \{c\}, A_3)$ (where $A_3(x,y,z) \iff x+y=z$) is many-one equivalent to $\mathrm{H10}(K)$. Hence for $K = \mathbb{Q}$ and totally real number fields $K$, both $(K^\times; \cdot, 1, \{c\}, A_3)$ and $(\mathcal{O}_{K,S}; \cdot, 1, A_3)$ have $\Sigma^0_1$-complete existential theories. | Proved, **unconditional** (uses `arXiv:2611.16130` for $\mathbb{Q}$, `arXiv:2612.08971` for totally real $K$) |
| 4 | **Variable-exponent hyperbolic generalized Fermat decidability:** Under `(H-FermatFS)`, given nonzero $a, b, c \in \mathbb{Z}$, deciding whether there exist coprime nonzero $x, y, z \in \mathbb{Z}$ and $p, q, r \ge 2$ with $1/p + 1/q + 1/r < 1$ solving $a x^p + b y^q = c z^r$ is effectively decidable, completing a trichotomy with the Euclidean CM genus-one layer. | Proved, **conditional on `hexagon:2612.00881`** (`(H-FermatFS)`) |
| 5 | **Fixed-$D$ polynomial Pell and $\mathrm{PELLRES}_{K[t]}$:** For any number field $K$ and fixed squarefree $D(t) \in K[t]$, deciding whether $X^2 - D Y^2 = 1$ has a nontrivial solution in $K[t]^2$ (iff $\deg D$ is even, $\mathrm{lc}(D) \in (K^\times)^2$, and $[\infty_+ - \infty_-] \in J(C_D)(K)_{\mathrm{tors}}$) and deciding $\mathrm{PELLRES}_{K[t]}$ ($X^2 - D Y^2 = d(t)$, $(X,Y) \equiv (A_0, B_0) \bmod Q(t)$) are both decidable. | Proved, **unconditional** |
| 6 | **Parametric family Abel's Pell & $\mathrm{PELLRES}_{K[t]}$:** Under `(H-AbelPell)`, for any non-degenerate 1-parameter algebraic family $D_\lambda(t)$ of genus $g \ge 2$ over a number field $K$, the finite Pellian locus $\Lambda_{\mathrm{Pell}} \subset S(\bar{\mathbb{Q}})$ and the parametric Pell-branch residue-class problem over $S(K)$ are effectively decidable. | Proved, **conditional on `hexagon:2612.00889`** (`(H-AbelPell)`) |
| 7 | **Abelian torsion collapse & unified unlikely-intersection floor:** For any polarized abelian variety $A/K$, every $Z_X(A(\bar{K})_{\mathrm{tors}})$ is a finite union of torsion cosets (unconditional, Raynaud). Under `(H-UMM)`, this decomposition is effective and existential subvariety-torsion satisfiability over $A(\bar{K})_{\mathrm{tors}}^m$ is decidable. | (1) **Unconditional**; (2) **conditional on `hexagon:2612.00889`** (`(H-UMM)`) |

---

## Named Conditional Hypotheses

We isolate the exact four black-box claims imported from the two Hexagon preprints:

- **`(H-SUnit)` (from `hexagon:2612.00881`):** There exists a terminating algorithm that, given a number field $K$, a finite set of places $S \supseteq S_\infty$, and nonzero $a_1, \dots, a_n \in K$, outputs the finite list of all *nondegenerate* solutions $(x_1, \dots, x_n) \in (\mathcal{O}_{K,S}^\times)^n$ to $a_1 x_1 + \dots + a_n x_n = 1$ (i.e., solutions with $\sum_{i \in I} a_i x_i \neq 0$ for every nonempty proper subset $I \subsetneq \{1, \dots, n\}$).
- **`(H-FermatFS)` (from `hexagon:2612.00881`):** There exists an explicitly computable constant $K_{41} \ge 1$ such that for every finite set of primes $S$ with $P_S = \prod_{p \in S} p$, every triple of nonzero integers $a, b, c \in \mathbb{Z}$ with $\mathrm{rad}(abc) \mid P_S$, and all integers $p, q, r \ge 2$ with $1/p + 1/q + 1/r < 1$, every primitive nonzero integral solution $(x, y, z) \in \mathbb{Z}^3$ (i.e., $\gcd(x, y, z) = 1$, $xyz \neq 0$) to $a x^p + b y^q = c z^r$ satisfies
  $$\max\{|a x^p|, |b y^q|, |c z^r|\} \le K_{41}^{1764} P_S^{1806}.$$
- **`(H-AbelPell)` (from `hexagon:2612.00889`):** For algebraic families of smooth hyperelliptic curves $C_\lambda : y^2 = D_\lambda(t)$ of every genus $g \ge 2$ over $\bar{\mathbb{Q}}$ (with $\deg D_\lambda = 2g + 2$ and $\mathrm{lc}(D_\lambda)$ a square), Abel's polynomial Pell problem $X^2 - D_\lambda(t) Y^2 = 1$ admits explicitly computable uniform degree, height, and continued-fraction period bounds together with a terminating decision algorithm listing the finite Pellian locus in any 1-parameter family where $[\infty_+ - \infty_-]$ is not identically torsion.
- **`(H-UMM)` (from `hexagon:2612.00889`):** For every polarized abelian variety $A$ of dimension $g \ge 1$ over a number field $K$ and every algebraic subvariety $X \subset A$ defined over $K$, there are explicitly computable uniform bounds on the number of isolated torsion points and on the maximal positive-dimensional torsion cosets contained in $X \cap A(\bar{K})_{\mathrm{tors}}$, yielding a terminating algorithm that computes the finite torsion-coset decomposition $X \cap A(\bar{K})_{\mathrm{tors}} = \bigcup_{i=1}^N (t_i + B_i(\bar{K})_{\mathrm{tors}})$.

---

## Part I: $S$-Unit Groups and the Blueprint Relation-Length Dichotomy

### Section 1. Non-Uniform and Effective Collapse of Polynomial Relations on $S$-Units

Let $K$ be a number field, $S \supseteq S_\infty$ a finite set of places containing all archimedean places, and $U = \mathcal{O}_{K,S}^\times \subset K^\times$ its $S$-unit group. By Dirichlet's $S$-unit theorem, $U \cong \mu_K \times \mathbb{Z}^{|S|-1}$ is a finitely generated abelian group of rank $r = |S| - 1$ and finite torsion subgroup $\mu_K$ of order $w = |\mu_K|$.

Let $\mathcal{L}_{\mathrm{grp}}(U)$ be the first-order language of abelian groups $(\cdot, 1)$ augmented with constant symbols for all elements of $U$. Let $\mathcal{L}_{\mathrm{poly}}(K)$ extend $\mathcal{L}_{\mathrm{grp}}(U)$ by an $m$-ary relation symbol $Z_P$ for each $m \ge 1$ and each polynomial $P \in K[x_1, \dots, x_m]$, interpreted on $U^m$ by
$$Z_P(u_1, \dots, u_m) \iff P(u_1, \dots, u_m) = 0.$$
Observe that in $\mathcal{L}_{\mathrm{grp}}(U)$, a *binomial* (length-$2$) equation has the form $x^\beta = \lambda$, where $\beta = (\beta_1, \dots, \beta_m) \in \mathbb{Z}^m$, $x^\beta := x_1^{\beta_1} \cdots x_m^{\beta_m}$, and $\lambda \in U$. The solution set in $U^m$ of any finite conjunction of binomial equations is either empty or a coset of a subgroup of $U^m$.

#### Theorem 1 (Unconditional: Non-Uniform Collapse on $S$-Units)
*For every number field $K$, finite $S \supseteq S_\infty$, and polynomial $P \in K[x_1, \dots, x_m]$, the zero set $Z_P(U) \subset U^m$ is a finite union of cosets of subgroups of $U^m$. Consequently, every atomic predicate $Z_P$ is quantifier-free definable in $(U; \cdot, 1, \{c\}_{c \in U})$ by a finite disjunction of binomial conjunctions, and $(U; \cdot, 1, \{c\}_{c \in U}, \{Z_P\}_{P \in K[X]})$ is a definitional expansion of $(U; \cdot, 1, \{c\}_{c \in U})$.*

**Proof.** Write $P(x_1, \dots, x_m) = \sum_{j=1}^n c_j x^{\alpha^{(j)}}$ with $c_j \in K^\times$ and distinct exponent vectors $\alpha^{(1)}, \dots, \alpha^{(n)} \in \mathbb{Z}_{\ge 0}^m$.
- If $n = 0$, then $Z_P(U) = U^m$ (one coset, defined by $1 = 1$).
- If $n = 1$, then $c_1 x^{\alpha^{(1)}} = 0$ has no solutions in $U^m$ since $U \subset K^\times$ and $c_1 \neq 0$, so $Z_P(U) = \emptyset$ (empty union).

Assume $n \ge 2$. Let $\Pi_{\ge 2}(n)$ be the finite set of all partitions $\mathcal{P} = \{I_1, \dots, I_t\}$ of $\{1, \dots, n\}$ into blocks of size $|I_\ell| \ge 2$. For each $\mathcal{P} \in \Pi_{\ge 2}(n)$ and each block $I_\ell \in \mathcal{P}$, let $j_\ell = \min I_\ell$, and consider the $(|I_\ell| - 1)$-term $S$-unit equation
$$(E_{I_\ell}): \qquad \sum_{j \in I_\ell \setminus \{j_\ell\}} \left(-\frac{c_j}{c_{j_\ell}}\right) y_j = 1, \qquad y_j \in U.$$
Let $\mathcal{N}(I_\ell) \subset U^{|I_\ell|-1}$ denote the set of **nondegenerate** solutions to $(E_{I_\ell})$ (those with no proper nonempty vanishing subsum). By the Evertse–Schlickewei–Schmidt theorem (2002) (and trivially when $|I_\ell| = 2$, where $y_j = -c_{j_\ell}/c_j$ has at most one solution in $U$), $\mathcal{N}(I_\ell)$ is **finite** for every block $I_\ell$.

For each $\mathcal{P} = \{I_1, \dots, I_t\} \in \Pi_{\ge 2}(n)$ and each tuple $\boldsymbol{\lambda} = (\lambda^{(1)}, \dots, \lambda^{(t)}) \in \prod_{\ell=1}^t \mathcal{N}(I_\ell)$ (writing $\lambda^{(\ell)} = (\lambda_j)_{j \in I_\ell \setminus \{j_\ell\}}$), define the subset of $U^m$ by the finite binomial system
$$C(\mathcal{P}, \boldsymbol{\lambda}) := \left\{ x \in U^m : x^{\alpha^{(j)} - \alpha^{(j_\ell)}} = \lambda_j \text{ for all } 1 \le \ell \le t \text{ and } j \in I_\ell \setminus \{j_\ell\} \right\}.$$
Each $C(\mathcal{P}, \boldsymbol{\lambda})$ is either empty or a coset of the subgroup $\bigcap_{\ell=1}^t \bigcap_{j \in I_\ell \setminus \{j_\ell\}} \ker(x \mapsto x^{\alpha^{(j)} - \alpha^{(j_\ell)}}) \le U^m$.

We claim that
$$Z_P(U) = \bigcup_{\mathcal{P} \in \Pi_{\ge 2}(n)} \bigcup_{\boldsymbol{\lambda} \in \prod_{\ell} \mathcal{N}(I_\ell)} C(\mathcal{P}, \boldsymbol{\lambda}).$$
- **($\supseteq$):** If $x \in C(\mathcal{P}, \boldsymbol{\lambda})$, then for every block $I_\ell \in \mathcal{P}$,
  $$\sum_{j \in I_\ell} c_j x^{\alpha^{(j)}} = x^{\alpha^{(j_\ell)}} \left( c_{j_\ell} + \sum_{j \in I_\ell \setminus \{j_\ell\}} c_j \lambda_j \right) = x^{\alpha^{(j_\ell)}} \cdot c_{j_\ell} \left( 1 - \sum_{j \in I_\ell \setminus \{j_\ell\}} \left(-\frac{c_j}{c_{j_\ell}}\right) \lambda_j \right) = 0.$$
  Summing over $\ell = 1, \dots, t$ yields $P(x) = 0$, so $x \in Z_P(U)$.
- **($\subseteq$):** Let $x \in Z_P(U)$. Call a nonempty subset $I \subseteq \{1, \dots, n\}$ *vanishing* for $x$ if $\sum_{j \in I} c_j x^{\alpha^{(j)}} = 0$. Starting from the vanishing set $\{1, \dots, n\}$, repeatedly split any vanishing block $I$ that contains a proper nonempty vanishing subset $J \subsetneq I$ into $J$ and $I \setminus J$ (note that $\sum_{j \in I \setminus J} c_j x^{\alpha^{(j)}} = \sum_{j \in I} - \sum_{j \in J} = 0$, so $I \setminus J$ is also vanishing). This terminates in a partition $\mathcal{P} = \{I_1, \dots, I_t\}$ of $\{1, \dots, n\}$ into *minimal* vanishing subsets. Since $c_j x^{\alpha^{(j)}} \neq 0$ for all $j$, every block satisfies $|I_\ell| \ge 2$, so $\mathcal{P} \in \Pi_{\ge 2}(n)$. For each $\ell$, setting $\lambda_j := x^{\alpha^{(j)} - \alpha^{(j_\ell)}} \in U$ ($j \in I_\ell \setminus \{j_\ell\}$) gives a solution to $(E_{I_\ell})$ which is nondegenerate by minimality of $I_\ell$. Hence $x \in C(\mathcal{P}, \boldsymbol{\lambda})$.

Since $\Pi_{\ge 2}(n)$ and each $\mathcal{N}(I_\ell)$ are finite, $Z_P(U)$ is a finite union of cosets of subgroups of $U^m$, quantifier-free definable in $\mathcal{L}_{\mathrm{grp}}(U)$. Replacing every $Z_P$ by its quantifier-free $\mathcal{L}_{\mathrm{grp}}(U)$-definition preserves all definable sets across all first-order formulas. $\square$

---

#### Theorem 2 (Conditional on `hexagon:2612.00881`: Effective Collapse and Full First-Order Decidability on $S$-Units)
*Assume `(H-SUnit)` (`hexagon:2612.00881`). Then for every number field $K$ and finite set of places $S \supseteq S_\infty$:*
1. *There is a terminating algorithm that, given $P \in K[x_1, \dots, x_m]$, outputs an explicit finite disjunction of binomial conjunctions in $\mathcal{L}_{\mathrm{grp}}(U)$ defining $Z_P(U)$.*
2. *The **full first-order theory** $\mathrm{Th}(\mathcal{O}_{K,S}^\times; \cdot, 1, \{c\}_{c \in U}, \{Z_P\}_{P \in K[X]})$ is **decidable**.*
3. *In particular, deciding whether a finite system of polynomial equations and inequations over $K$ has a solution in $(\mathcal{O}_{K,S}^\times)^m$ reduces effectively to a finite disjunction of length-2 (binomial) systems over the $\mathbb{F}_1$-torus $\mathbb{F}_1[U]$, and is decidable.*

**Proof.**
1. Given $P(x) = \sum_{j=1}^n c_j x^{\alpha^{(j)}}$ ($c_j \neq 0$, $n \ge 2$), enumerate all finitely many partitions $\mathcal{P} \in \Pi_{\ge 2}(n)$. For each block $I_\ell \in \mathcal{P}$:
   - If $|I_\ell| = 2$ with $I_\ell = \{j_\ell, j\}$, test whether $-c_{j_\ell}/c_j \in U$ (effectively decidable by computing its valuation at all finite places outside $S$); if so, $\mathcal{N}(I_\ell) = \{-c_{j_\ell}/c_j\}$, else $\mathcal{N}(I_\ell) = \emptyset$.
   - If $|I_\ell| \ge 3$, invoke `(H-SUnit)` on $(E_{I_\ell})$ to compute the finite list $\mathcal{N}(I_\ell)$.
   Output the finite disjunction $\bigvee_{\mathcal{P}, \boldsymbol{\lambda}} \bigwedge_{\ell=1}^t \bigwedge_{j \in I_\ell \setminus \{j_\ell\}} (x^{\alpha^{(j)} - \alpha^{(j_\ell)}} = \lambda_j)$, which defines $Z_P(U)$ by Theorem 1.
2. Given any first-order sentence $\varphi$ in $\mathcal{L}_{\mathrm{poly}}(K)$, apply part (1) to replace every atomic subformula $Z_P(t_1, \dots, t_m)$ by its equivalent quantifier-free formula in $\mathcal{L}_{\mathrm{grp}}(U)$. This yields an effectively constructed sentence $\varphi'$ in $\mathcal{L}_{\mathrm{grp}}(U)$ such that $U \models \varphi \iff U \models \varphi'$.
   By standard effective algebraic number theory (computing the unit group $\mathcal{O}_K^\times$, the class group $\mathrm{Cl}(K)$, and generators of the $S$-unit group $U$), we effectively compute an explicit isomorphism $U \cong \mathbb{Z}/w\mathbb{Z} \times \mathbb{Z}^r$ together with the coordinates of every constant $c \in U$ appearing in $\varphi'$. Translating multiplication in $\mathbb{Z}/w\mathbb{Z} \times \mathbb{Z}^r$ into addition in $\mathbb{Z}^{r+1}$ (with the first coordinate reduced modulo $w$) converts $\varphi'$ effectively into a first-order sentence in Presburger arithmetic $(\mathbb{Z}; +, 0, 1)$, which is decidable (Presburger 1929; Szmielew 1955).
3. An existential system $\bigwedge_{i=1}^k P_i(x) = 0 \wedge \bigwedge_{j=1}^\ell Q_j(x) \neq 0$ over $U^m$ is a special case of (2); translating each $Z_{P_i}$ and $\neg Z_{Q_j}$ yields an explicit Boolean combination of binomial systems over $\mathbb{F}_1[U]$. $\square$

---

### Section 2. Sharp Structural Crossover: Why $S$-Units Collapse While $K^\times$ and $\mathcal{O}_{K,S}$ Ignite

In `BlueprintRelationLengthAndTheManinHierarchy`, the ideal semiring $\mathrm{Id}(\mathbb{Z}) = (\mathbb{N}, \gcd, \cdot)$ avoids undecidability despite sharing the multiplicative monoid of $(\mathbb{N}, +, \cdot)$ because $\gcd$ is idempotent and locally selective. Theorems 1–2 reveal a **second, orthogonal mechanism** keeping length-$\ge 3$ relations decidable: on $U = \mathcal{O}_{K,S}^\times$, addition is genuinely **cancellative** field addition, yet all $n$-term additive relations collapse back to length-2 binomials because (a) $U$ has **finite multiplicative rank** and (b) $U$ is **not additively closed**.

Theorem 3 proves that dropping *either* (a) or (b) immediately ignites full $\Sigma^0_1$-completeness with just the single 3-term additive relation $A_3(x, y, z) \iff x + y = z$.

#### Theorem 3 (Unconditional: Infinite-Rank Multiplicative Groups and Additive Closures Ignite)
*Let $A_3(x, y, z)$ be the ternary relation $x + y = z$.*
1. *(Pure multiplicative group + partial $A_3$): For **every** infinite field $K$, positive-primitive (purely conjunctive existential) satisfiability over the structure $(K^\times; \cdot, 1, \{c\}_{c \in K^\times}, A_3)$ is many-one equivalent to $\mathrm{H10}(K)$ (Hilbert's Tenth Problem over $K$).*
2. *(Undecidability for $\mathbb{Q}^\times$ and totally real $K^\times$): For $K = \mathbb{Q}$ (via Bhargava–Burungale, `arXiv:2611.16130`) and for every totally real number field $K$ (via `arXiv:2612.08971`), positive-primitive satisfiability over $(K^\times; \cdot, 1, \{c\}_{c \in K^\times}, A_3)$ is **$\Sigma^0_1$-complete**.*
3. *(Additive closure at finite rank): For $K = \mathbb{Q}$ or any totally real number field $K$ and every finite $S \supseteq S_\infty$, positive-primitive satisfiability over $(\mathcal{O}_{K,S}; \cdot, 1, A_3)$ is **$\Sigma^0_1$-complete**.*

**Proof.**
1. The reduction from $(K^\times; \cdot, 1, \{c\}, A_3)$ to $\mathrm{H10}(K)$ is immediate: constrain each variable $u \in K^\times$ via $\exists \tilde{u} \in K\,(u \tilde{u} = 1)$ and rewrite $A_3(u, v, w)$ as $u + v - w = 0$.

   For the converse reduction from $\mathrm{H10}(K)$ to positive-primitive satisfiability over $(K^\times; \cdot, 1, \{c\}_{c \in K^\times}, A_3)$, first compile any polynomial equation $P(x_1, \dots, x_m) = 0$ over $K$ into a finite conjunction of atomic ring equations of the forms $x = c$ ($c \in K$), $x + y = z$, and $x \cdot y = z$ over $K$. Represent each ring variable $x \in K$ by a pair of fresh variables $(u_x, v_x) \in (K^\times)^2$ encoding $x = u_x - v_x$. Since $|K| \ge 3$, every $x \in K$ admits at least one such representation (for $x = 0$, take $(1, 1)$; for $x \notin \{0, -1\}$, take $(x+1, 1)$; for $x = -1$, take $(1, 2)$). Now encode each ring atom using a **fresh shift variable** $t \in K^\times$:
   - **Constant $x = c$:** Fix an explicit pair $(u_c, v_c) \in (K^\times)^2$ with $u_c - v_c = c$, and assert equality $u_x - v_x = u_c - v_c$ via the 4-atom conjunction (with fresh $t, s_1, s_2, s_3 \in K^\times$):
     $$A_3(u_x, t, s_1) \;\wedge\; A_3(s_1, v_c, s_3) \;\wedge\; A_3(u_c, t, s_2) \;\wedge\; A_3(s_2, v_x, s_3).$$
     *Soundness:* This implies $u_x + t + v_c = s_3 = u_c + t + v_x$, hence $u_x - v_x = u_c - v_c = c$.
     *Completeness:* Given $u_x - v_x = u_c - v_c$, the four expressions $u_x + t$, $u_x + v_c + t$, $u_c + t$, $u_c + v_x + t$ vanish for at most $4$ values of $t \in K$. Since $K$ is infinite, there exists $t \in K^\times$ making all of $s_1, s_2, s_3$ nonzero, i.e., in $K^\times$.
   - **Addition $x + y = z$:** Equivalently $(u_x + t) + u_y + v_z = (v_x + t) + v_y + u_z$. Encode via the 6-atom conjunction (with fresh $t, s_1, \dots, s_5 \in K^\times$):
     $$A_3(u_x, t, s_1) \wedge A_3(s_1, u_y, s_2) \wedge A_3(s_2, v_z, s_3) \wedge A_3(v_x, t, s_4) \wedge A_3(s_4, v_y, s_5) \wedge A_3(s_5, u_z, s_3).$$
     *Soundness:* Yields $u_x + t + u_y + v_z = s_3 = v_x + t + v_y + u_z$, so $(u_x - v_x) + (u_y - v_y) = u_z - v_z$.
     *Completeness:* The six linear expressions in $t$ forbid at most $6$ values in $K$; since $K$ is infinite, a valid $t \in K^\times$ exists.
   - **Multiplication $x \cdot y = z$:** Equivalently $u_x u_y + v_x v_y + v_z = u_x v_y + v_x u_y + u_z$. Introduce four fresh variables $p_1 = u_x u_y$, $p_2 = v_x v_y$, $p_3 = u_x v_y$, $p_4 = v_x u_y$ (all automatically in $K^\times$), and apply the exact same 6-atom $t$-shift gadget to $p_1 + p_2 + v_z = p_3 + p_4 + u_z$.

   The resulting conjunction of multiplication and $A_3$ atoms over $K^\times$ is satisfiable if and only if $P(x_1, \dots, x_m) = 0$ has a solution in $K^m$.
2. Immediate from (1) together with the undecidability of $\mathrm{H10}(\mathbb{Q})$ (`arXiv:2611.16130`) and $\mathrm{H10}(K)$ for totally real number fields $K$ (`arXiv:2612.08971`).
3. For $\mathcal{O}_{K,S}$, $A_3$ and multiplication already generate the full ring language $(\mathcal{O}_{K,S}; +, \cdot, 0, 1)$ (with $0$ definable by $x + x = x$): for $K = \mathbb{Q}$ this contains $\mathbb{Z}$ as a Diophantine subset (since $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$ by `arXiv:2611.16130`, hence in every subring $\mathbb{Z}[S^{-1}] = \mathcal{O}_{\mathbb{Q},S} \subseteq \mathbb{Q}$), and for totally real $K$, $\mathbb{Z}$ is Diophantine in $\mathcal{O}_{K,S}$ (by Denef 1980 / `arXiv:2612.08971`). $\square$

---

### Section 3. Fixed-Support Generalized Fermat Trichotomy

In `BlueprintRelationLengthAndTheManinHierarchy`, 3-term additive relations coupled with variable exponents represent a minimal step beyond polynomial arithmetic. Combining `(H-FermatFS)` from `hexagon:2612.00881` with `EuclideanSignaturesAndTheCMGenusOneLayer` produces a sharp trichotomy for $a x^p + b y^q = c z^r$.

#### Theorem 4 (Conditional on `hexagon:2612.00881`: Variable-Exponent Hyperbolic Generalized Fermat Decidability)
*Assume `(H-FermatFS)` (`hexagon:2612.00881`). Then there is a terminating algorithm that, given nonzero integers $a, b, c \in \mathbb{Z}$, decides whether there exist coprime nonzero integers $x, y, z \in \mathbb{Z}$ and integers $p, q, r \ge 2$ with $1/p + 1/q + 1/r < 1$ such that*
$$a x^p + b y^q = c z^r.$$

**Proof.** Let $P_S = \mathrm{rad}(abc)$ and $B = K_{41}^{1764} P_S^{1806}$, which is explicitly computable from $(a, b, c)$ under `(H-FermatFS)`. Suppose $(x, y, z, p, q, r)$ is a primitive nonzero solution with $p, q, r \ge 2$ and $1/p + 1/q + 1/r < 1$. By `(H-FermatFS)`,
$$\max\{|a x^p|, |b y^q|, |c z^r|\} \le B.$$
Since $a, b, c$ are nonzero integers, $|x|, |y|, |z| \le B$. For the exponents:
- If $|x| \ge 2$, then $2^p \le |x|^p \le |a x^p| \le B$, so $p \le \lfloor \log_2 B \rfloor$.
- If $|x| = 1$, then $x^p \in \{\pm 1\}$ depends only on the parity of $p$. Moreover, because $1/q + 1/r < 1$ (otherwise $1/p + 1/q + 1/r \ge 1$ for all $p$) and the maximum of $1/q + 1/r < 1$ over integers $q, r \ge 2$ is $1/2 + 1/3 = 5/6$, any $p' \ge 7$ satisfies $1/p' + 1/q + 1/r < 1$ whenever $1/p + 1/q + 1/r < 1$. Hence if $|x| = 1$ and $p > 8$, replacing $p$ by $p' \in \{7, 8\}$ of the same parity preserves both $x^{p'} = x^p$ and $1/p' + 1/q + 1/r < 1$.

Applying the same reduction to $q$ (when $|y| = 1$) and $r$ (when $|z| = 1$), there exists a solution if and only if there exists one in the finite box
$$1 \le |x|, |y|, |z| \le B, \qquad 2 \le p, q, r \le \max(8, \lfloor \log_2 B \rfloor), \qquad \gcd(x, y, z) = 1, \quad \frac{1}{p} + \frac{1}{q} + \frac{1}{r} < 1.$$
Exhaustive verification over this finite box terminates and decides the problem. $\square$

**Remark (The Manin Trichotomy for $a x^p + b y^q = c z^r$).** Setting $\chi(p, q, r) = 1/p + 1/q + 1/r - 1$:
- **Hyperbolic ($\chi < 0$):** Uniformly height-bounded and variable-exponent decidable under `(H-FermatFS)` (Theorem 4).
- **Euclidean ($\chi = 0$, signatures $(2, 4, 4), (3, 3, 3), (2, 3, 6)$):** Lies in the CM genus-one layer (`EuclideanSignaturesAndTheCMGenusOneLayer`), where decidability tracks Mordell–Weil ranks of CM elliptic curves and is $abc$-inert without finite $\Sha$ or weak BSD (`GenusOneLayerTuringEquivalencesAndHypothesisLadder`).
- **Spherical ($\chi > 0$, signatures $(2, 2, r), (2, 3, 3), (2, 3, 4), (2, 3, 5)$):** Parametrized by finitely many binary forms over genus-$0$ curves (Darmon–Granville 1995), decidable unconditionally for each fixed signature.

---

## Part II: Polynomial $\mathrm{PELLRES}_{K[t]}$, Abel's Pell Problem, and the Abelian Torsion Floor

### Section 4. Unconditional Decidability of Fixed-$D$ Polynomial Pell and $\mathrm{PELLRES}_{K[t]}$

In `PellResidueClassesHaveShortCertificates`, the Pell branch (viii) of $\mathrm{BLIN}_2$ over $\mathbb{Z}$ was resolved unconditionally in $\mathrm{NP}$ via compact representations in the finite quotient $\mathbb{Z}[\sqrt{D}]/(Q)$. We now prove the exact function-field counterpart over $K[t]$ for any number field $K$, where the quotient $K[t][\sqrt{D}]/(Q)$ is an *infinite* Artinian $K$-algebra and existence of a Pell unit is no longer automatic.

Let $K$ be a number field and $D(t) \in K[t]$ a squarefree polynomial of degree $d_D \ge 1$. Then $R := K[t][\sqrt{D(t)}]$ is the integral closure of $K[t]$ in the quadratic function field $K(t)(\sqrt{D(t)})$, hence a Dedekind domain, and the smooth projective model $C_D$ of $y^2 = D(t)$ is a smooth hyperelliptic curve over $K$ of genus $g = \lfloor (d_D - 1)/2 \rfloor$. Write $N(X + Y\sqrt{D}) = X^2 - D Y^2$ for the norm $R \to K[t]$, and $R^\times_1 := \{u \in R^\times : N(u) = 1\}$.

#### Theorem 5 (Unconditional: Fixed-$D$ Polynomial Pell and $\mathrm{PELLRES}_{K[t]}$ Are Decidable)
*Let $K$ be a number field and $D(t) \in K[t]$ a squarefree polynomial of degree $\ge 1$.*
1. *(Abel's rationality criterion): The polynomial Pell equation $X^2 - D(t) Y^2 = 1$ has a nontrivial solution $(X, Y) \in K[t]^2$ ($Y \neq 0$) if and only if $\deg D = 2g + 2$ is even, $\mathrm{lc}(D) \in (K^\times)^2$, and the divisor class $P_\infty := [\infty_+ - \infty_-] \in J(C_D)(K)$ is torsion.*
2. *(Fixed-$D$ Abel's Pell decision): Given $(K, D(t))$, deciding whether $D(t)$ is Pellian over $K$ — and if so, computing a fundamental norm-$1$ unit $\eta = X_1 + Y_1 \sqrt{D}$ generating $R^\times_1 / \{\pm 1\}$ — is **unconditionally decidable**.*
3. *(Fixed-$D$ polynomial $\mathrm{PELLRES}_{K[t]}$): Given $(K, D(t))$, $d(t) \in K[t] \setminus \{0\}$, $Q(t) \in K[t] \setminus \{0\}$, and $(A_0(t), B_0(t)) \in K[t]^2$, deciding whether there exists $(X, Y) \in K[t]^2$ such that*
   $$X^2 - D(t) Y^2 = d(t) \qquad \text{and} \qquad (X, Y) \equiv (A_0(t), B_0(t)) \pmod{Q(t)}$$
   *is **unconditionally decidable**.*

**Proof.**
1. Suppose $X^2 - D Y^2 = 1$ with $Y \neq 0$. Comparing degrees, $2\deg X = \deg D + 2\deg Y$ (otherwise the leading terms cannot cancel since $\deg D \ge 1$), so $\deg D = 2g + 2$ is even, and comparing leading coefficients gives $\mathrm{lc}(X)^2 = \mathrm{lc}(D) \mathrm{lc}(Y)^2$, hence $\mathrm{lc}(D) \in (K^\times)^2$. Therefore the two places $\infty_+, \infty_-$ of $C_D$ above $\infty \in \mathbb{P}^1_K$ are $K$-rational. The function $f = X + Y y \in K(C_D)^\times$ has no zeros or poles on $C_D \setminus \{\infty_+, \infty_-\}$ (since $(X+Yy)(X-Yy) = 1$), so $\mathrm{div}(f) = \pm n(\infty_+ - \infty_-)$ with $n = \deg X \ge 1$, showing $n P_\infty = 0$ in $J(C_D)(K)$.

   Conversely, suppose $\deg D = 2g + 2$, $\mathrm{lc}(D) \in (K^\times)^2$, and $n P_\infty = 0$ in $J(C_D)(K)$ for some $n \ge 1$. Then there exists $f \in K(C_D)^\times$ with $\mathrm{div}(f) = n(\infty_+ - \infty_-)$. Since $f$ is regular on $C_D \setminus \{\infty_+, \infty_-\}$, we have $f = X + Y y$ with $X, Y \in K[t]$ and $Y \neq 0$ (as $n \ge 1$). Moreover $\mathrm{div}(N(f)) = n(\infty_+ - \infty_-) + n(\infty_- - \infty_+) = 0$, so $N(f) = X^2 - D Y^2 = c \in K^\times$. Note that $X \neq 0$ (otherwise $-D Y^2 = c$, impossible since $\deg D \ge 2$). Setting
   $$U := \frac{X^2 + D Y^2}{c} \in K[t], \qquad V := \frac{2 X Y}{c} \in K[t] \setminus \{0\},$$
   we obtain $U^2 - D V^2 = ((X^2 + D Y^2)^2 - 4 D X^2 Y^2)/c^2 = (X^2 - D Y^2)^2/c^2 = 1$.

2. Checking $\deg D$ even and $\mathrm{lc}(D) \in (K^\times)^2$ is immediate. If both hold, find two finite primes $\mathfrak{p}_1, \mathfrak{p}_2$ of $\mathcal{O}_K$ of distinct residue characteristics $p_1, p_2 > e(K/\mathbb{Q}) + 1$ at which $C_D$ has good reduction (effectively found by avoiding the primes dividing the discriminant of $D$, $\mathrm{lc}(D)$, and $2$, and enumerating primes). By the Raynaud–Katz torsion-injectivity theorem, the reduction map $J(C_D)(K)_{\mathrm{tors}} \to J(C_D)(\mathbb{F}_{\mathfrak{p}_i})$ is injective for $i = 1, 2$ (since $e(\mathfrak{p}_i / p_i) \le e(K/\mathbb{Q}) < p_i - 1$), so $|J(C_D)(K)_{\mathrm{tors}}|$ divides $M := \gcd(|J(C_D)(\mathbb{F}_{\mathfrak{p}_1})|, |J(C_D)(\mathbb{F}_{\mathfrak{p}_2})|)$. Both group orders over finite fields are effectively computable by point counting (e.g. counting $C_D(\mathbb{F}_{q^j})$ for $1 \le j \le g$ to get the zeta function). Thus $P_\infty$ is torsion if and only if $n P_\infty = 0$ for some divisor $n \mid M$, which is tested effectively for each $n \mid M$ by computing the Riemann–Roch space $L(n\infty_- - n\infty_+)$ over $K$. Taking the smallest $n \ge 1$ with $\dim_K L(n\infty_- - n\infty_+) = 1$ gives a generator $\varepsilon \in R^\times$ with $N(\varepsilon) = c \in K^\times$; if $c \in (K^\times)^2$ then $\eta = c^{-1/2} \varepsilon$ generates $R^\times_1 / \{\pm 1\}$, and if $c \notin (K^\times)^2$ then $\eta = \varepsilon^2 / c$ generates $R^\times_1 / \{\pm 1\}$.

3. Factor $d(t)$ into irreducibles in $K[t]$ and list all finitely many ideals $\mathfrak{a} \subset R$ of norm $(d(t))$ (at most $2^{\omega(d)}$). Each $\mathfrak{a}$ corresponds to an effective affine divisor $E_{\mathfrak{a}}$ of degree $\deg d$ on $C_D$.

   **Case 1 (one place $\infty$ above $\infty \in \mathbb{P}^1_K$: $\deg D$ odd or $\mathrm{lc}(D) \notin (K^\times)^2$).** Here $R^\times = K^\times$, so $R^\times_1 = \{\pm 1\}$. Any $f \in R$ with $(f) = \mathfrak{a}$ has uniquely determined divisor $\mathrm{div}(f) = E_{\mathfrak{a}} - m \infty$ (where $m = \deg d$ if $\deg D$ is odd, and $m = \frac{1}{2}\deg d$ if $\deg D$ is even and $\mathrm{lc}(D) \notin (K^\times)^2$; if $\deg d$ is odd in the latter case, no solution exists). Check via Riemann–Roch whether $\dim_K L(m\infty - E_{\mathfrak{a}}) = 1$; if so, pick a basis element $f_0$ and test whether $c := N(f_0)/d \in (K^\times)^2$. This produces at most $2$ solutions $\pm c^{-1/2} f_0$ per ideal $\mathfrak{a}$, each checked directly modulo $Q(t)$.

   **Case 2 (two $K$-rational places $\infty_+, \infty_-$: $\deg D = 2g + 2$ even and $\mathrm{lc}(D) \in (K^\times)^2$).** First run part (2) to decide whether $P_\infty$ is torsion.

   - **Subcase 2a ($P_\infty$ torsion; $D$ is Pellian).** Compute the fundamental norm-$1$ unit $\eta \in R^\times_1$ with $\mathrm{div}(\eta) = m(\infty_+ - \infty_-)$ ($m \ge 1$). Any $f \in R$ with $(f) = \mathfrak{a}$ and $N(f) = d$ has $\mathrm{div}(f) = E_{\mathfrak{a}} - a\infty_+ - (\deg d - a)\infty_-$ for some $a \in \mathbb{Z}$; multiplying by a power $\eta^k$ shifts $(a, \deg d - a) \mapsto (a - km, \deg d - a + km)$, bringing $a$ uniquely into $\{0, 1, \dots, m - 1\}$. For each $\mathfrak{a}$ and each $a \in \{0, \dots, m-1\}$, compute $L(a\infty_+ + (\deg d - a)\infty_- - E_{\mathfrak{a}})$ via Riemann–Roch; if nonzero, pick a basis element $f_0$ and test whether $N(f_0)/d \in (K^\times)^2$ (or, if $R^\times$ has a unit $\varepsilon$ with $N(\varepsilon) = c_1 \notin (K^\times)^2$, note that $\varepsilon$ shifts $a$ by $m/2$, already covered by testing all $a \in \{0, \dots, m-1\}$!). This effectively lists finitely many representatives $f^{(1)}, \dots, f^{(M)} \in R$ such that the full solution set of $X^2 - D Y^2 = d$ is $\bigcup_{j=1}^M \{ \pm f^{(j)} \eta^k : k \in \mathbb{Z} \}$.

     It remains to decide, for each fixed $\beta = \pm f^{(j)} \in R$ and $\alpha_0 = A_0 + B_0 \sqrt{D} \in R$, whether there exists $k \in \mathbb{Z}$ with $\beta \eta^k \equiv \alpha_0 \pmod{Q(t)}$ in the finite-dimensional commutative Artinian $K$-algebra $A := R / (Q(t))$. Factor $Q(t)$ in $K[t]$ and split primes in $R$ to compute the primary decomposition $A \cong \prod_{i=1}^s A_i$ into local Artinian $K$-algebras $(A_i, \mathfrak{m}_i)$. In each factor $A_i$:
     - Let $\bar{\beta}_i, \bar{\eta}_i, \bar{\alpha}_{0,i}$ be the images of $\beta, \eta, \alpha_0$ in $A_i$, and let $I_i := \mathrm{Ann}_{A_i}(\bar{\beta}_i)$ (computable by linear algebra over $K$).
     - Compute the affine $K$-subspace $W_i := \{x \in A_i : \bar{\beta}_i x = \bar{\alpha}_{0,i}\}$. Since $\bar{\eta}_i \in A_i^\times = A_i \setminus \mathfrak{m}_i$, if $W_i = \emptyset$ or $W_i \subseteq \mathfrak{m}_i$, no $k \in \mathbb{Z}$ satisfies $\bar{\beta}_i \bar{\eta}_i^k = \bar{\alpha}_{0,i}$. Otherwise, pick any $u_i \in W_i \setminus \mathfrak{m}_i$. Then
       $$\bar{\beta}_i \bar{\eta}_i^k = \bar{\alpha}_{0,i} \iff \bar{\eta}_i^k \equiv u_i \pmod{I_i} \quad \text{in } B_i := A_i / I_i.$$
     - If $I_i = A_i$ (i.e. $\bar{\beta}_i = \bar{\alpha}_{0,i} = 0$), every $k \in \mathbb{Z}$ works for factor $i$. Otherwise, $(B_i, \mathfrak{n}_i)$ is a nonzero finite-dimensional local Artinian $K$-algebra of characteristic $0$ with residue field $L_i := B_i / \mathfrak{n}_i$ (a number field) and $\mathfrak{n}_i^{e_i} = 0$. By Hensel's lemma in characteristic $0$ (effectively lifted via Newton iteration from a primitive element of $L_i / K$), $B_i$ contains a unique coefficient field isomorphic to $L_i$, giving a canonical group decomposition $B_i^\times = L_i^\times \times (1 + \mathfrak{n}_i)$. Write the images of $\bar{\eta}_i, u_i$ in $B_i^\times$ as $(\lambda_i, 1 + \nu_i)$ and $(\mu_i, 1 + \xi_i)$. Then $\bar{\eta}_i^k \equiv u_i \pmod{I_i}$ holds if and only if:
       - *(Semisimple part)* $\lambda_i^k = \mu_i$ in $L_i^\times$: test whether $\lambda_i$ is a root of unity (effectively decidable since $\varphi(\mathrm{ord}(\lambda_i)) \le [L_i : \mathbb{Q}]$). If $\lambda_i$ is a root of unity of order $r_i$, this is either unsatisfiable or a single congruence $k \equiv k_i \pmod{r_i}$. If $\lambda_i$ is not a root of unity, then by Kronecker's theorem there exists a place $v$ of $L_i$ with $|\lambda_i|_v \neq 1$; thus $k = \log|\mu_i|_v / \log|\lambda_i|_v$ yields at most one integer candidate $k \in \mathbb{Z}$, which is checked directly.
       - *(Unipotent part)* $(1 + \nu_i)^k = 1 + \xi_i$ in $1 + \mathfrak{n}_i$: since $\mathrm{char}(K) = 0$ and $\mathfrak{n}_i^{e_i} = 0$, the truncated logarithm $\log(1 + z) := \sum_{j=1}^{e_i - 1} (-1)^{j-1} z^j / j$ is a group isomorphism $(1 + \mathfrak{n}_i, \cdot) \xrightarrow{\sim} (\mathfrak{n}_i, +)$. Hence $(1 + \nu_i)^k = 1 + \xi_i \iff k \cdot \log(1 + \nu_i) = \log(1 + \xi_i)$ in the $K$-vector space $\mathfrak{n}_i$, which is either tautological ($\nu_i = \xi_i = 0$), unsatisfiable, or uniquely determines $k \in \mathbb{Z}$.

     Combining the resulting congruences and exact integer constraints across all $i = 1, \dots, s$ is trivially decidable by the Chinese Remainder Theorem.

   - **Subcase 2b ($P_\infty$ non-torsion; $D$ is non-Pellian).** Here $R^\times_1 = \{\pm 1\}$ and the canonical Néron–Tate height $\hat{h}(P_\infty)$ on $J(C_D)(K)$ (with respect to the symmetric ample bundle $2\Theta$ embedding the Kummer variety $J(C_D)/\{\pm 1\} \hookrightarrow \mathbb{P}^{2^g - 1}$) is strictly positive. Since the duplication map $[2]$ on the Kummer variety is given by explicit degree-$4$ homogeneous polynomials over $K$, an explicit constant $C_1 = C_1(C_D)$ satisfying $|h([2]P) - 4 h(P)| \le C_1$ is effectively computable via Nullstellensatz/resultant elimination, yielding $|\hat{h}(P) - h(P)| \le C_0 := C_1 / 3$ for all $P \in J(C_D)(K)$. Since $\hat{h}(P_\infty) > 0$, computing $4^{-m} h(2^m P_\infty)$ for $m = 1, 2, \dots$ until $4^{-m} h(2^m P_\infty) > 2 C_0 4^{-m}$ terminates and certifies a positive lower bound $\hat{h}(P_\infty) \ge \delta := 4^{-m}(h(2^m P_\infty) - C_0) > 0$.

     Now, for each ideal $\mathfrak{a}$ of norm $(d)$, a generator $f \in R$ with $(f) = \mathfrak{a}$ has $\mathrm{div}(f) = E_{\mathfrak{a}} - a\infty_+ - (\deg d - a)\infty_-$, which means $P_{E_{\mathfrak{a}}} := [E_{\mathfrak{a}} - (\deg d)\infty_-] = a \cdot P_\infty$ in $J(C_D)(K)$. Comparing canonical heights gives
     $$a^2 \delta \le a^2 \hat{h}(P_\infty) = \hat{h}(P_{E_{\mathfrak{a}}}) \le h(P_{E_{\mathfrak{a}}}) + C_0 =: M_{\mathfrak{a}},$$
     forcing $|a| \le \sqrt{M_{\mathfrak{a}} / \delta}$. Testing each integer $a$ in this finite interval via Riemann–Roch, checking $N(f_0)/d \in (K^\times)^2$, and testing the at most $2$ solutions $\pm c^{-1/2} f_0$ modulo $Q(t)$ terminates and decides Subcase 2b. $\square$

---

### Section 5. Uniform Family Abel's Pell Problem and Parametric $\mathrm{PELLRES}_{K[t]}$

While fixed-$D$ polynomial $\mathrm{PELLRES}_{K[t]}$ is unconditionally decidable (Theorem 5), passing to **algebraic families** $D_\lambda(t)$ of genus $g \ge 2$ moves the existence question into the realm of unlikely intersections (Masser–Zannier finiteness), where `hexagon:2612.00889` supplies effectiveness.

#### Theorem 6 (Conditional on `hexagon:2612.00889`: Parametric Family Abel's Pell and $\mathrm{PELLRES}_{K[t]}$)
*Assume `(H-AbelPell)` (`hexagon:2612.00889`). Let $K$ be a number field, $S \subset \mathbb{A}^1_K$ a nonempty Zariski open set, and $D_\lambda(t) \in K[\lambda][t]$ a 1-parameter algebraic family of squarefree polynomials of even degree $2g + 2$ ($g \ge 2$) on $S$ such that $\mathrm{lc}(D_\lambda) \in K(\lambda)^{\times 2}$ and the section $P_\infty(\lambda) = [\infty_+ - \infty_-] \in J(C_{D_\lambda})$ is not identically torsion on $S$. Then:*
1. *The finite set $\Lambda_{\mathrm{Pell}} \subset S(\bar{\mathbb{Q}})$ of parameters $\lambda$ for which $X^2 - D_\lambda(t) Y^2 = 1$ has a nontrivial solution in $\bar{\mathbb{Q}}[t]^2$, and hence the $K$-rational subset $\Lambda_{\mathrm{Pell}}(K) = \Lambda_{\mathrm{Pell}} \cap S(K)$, are **effectively computable**.*
2. *Given $d_\lambda(t), Q_\lambda(t) \in K[\lambda, t] \setminus \{0\}$ (with $d_\lambda, Q_\lambda$ nonzero on $S$) and $(A_0(\lambda, t), B_0(\lambda, t)) \in K[\lambda, t]^2$, deciding whether there exist a **Pellian** parameter $\lambda \in S(K)$ and $(X, Y) \in K[t]^2$ with*
   $$X^2 - D_\lambda(t) Y^2 = d_\lambda(t) \qquad \text{and} \qquad (X, Y) \equiv (A_0(\lambda, t), B_0(\lambda, t)) \pmod{Q_\lambda(t)}$$
   *is **effectively decidable**.*

**Proof.**
1. Immediate from `(H-AbelPell)` applied to the 1-parameter family $C_\lambda : y^2 = D_\lambda(t)$ of genus $g \ge 2$, followed by filtering the resulting finite list $\Lambda_{\mathrm{Pell}} \subset S(\bar{\mathbb{Q}})$ for elements lying in $S(K)$ (decidable by checking degree $1$ over $K$).
2. Compute the finite set $\Lambda_{\mathrm{Pell}}(K)$ by (1). For each $\lambda \in \Lambda_{\mathrm{Pell}}(K)$, apply the unconditional fixed-$D$ algorithm of Theorem 5(3) (Subcase 2a) to $(D_\lambda(t), d_\lambda(t), Q_\lambda(t), A_0(\lambda, t), B_0(\lambda, t))$. Return YES if any $\lambda \in \Lambda_{\mathrm{Pell}}(K)$ succeeds, and NO otherwise. $\square$

**Structural Comparison with the Integer Pell Branch of $\mathrm{BLIN}_2$ (`PellResidueClassesHaveShortCertificates`).**

| Feature | Integer Pell ($\mathbb{Z}$) | Polynomial Pell ($K[t]$, $g \ge 2$) |
|---|---|---|
| Existence of Pell unit for fixed $D$ | Always YES for non-square $D > 0$ | Unconditionally decidable via good reduction mod $\mathfrak{p}_1, \mathfrak{p}_2$ (Thm 5(2)); generically NO |
| Quotient ring modulo $Q$ | Finite ring $\mathbb{Z}[\sqrt{D}]/(Q)$ | Infinite Artinian $K$-algebra $K[t][\sqrt{D}]/(Q)$ |
| Fixed-$D$ residue-class problem ($\mathrm{PELLRES}$) | $\mathrm{NP}$ unconditionally via compact representations (`PellResidueClassesHaveShortCertificates`) | Decidable unconditionally via Artinian decomposition + Kronecker + char-$0$ log / Néron–Tate height (Thm 5(3)) |
| Parametric family $D_\lambda$ | Universally Pellian | Unlikely-intersection locus $\Lambda_{\mathrm{Pell}}$; effective under `(H-AbelPell)` (`hexagon:2612.00889`, Thm 6) |

---

### Section 6. Abelian Torsion Collapse and the Unified Unlikely-Intersection Floor

We conclude by placing the abelian Manin–Mumford theorem of `hexagon:2612.00889` directly alongside the toric $S$-unit collapse of Theorems 1–2 (`hexagon:2612.00881`).

#### Theorem 7 (Unconditional + Conditional on `hexagon:2612.00889`: Abelian Torsion Collapse)
*Let $A$ be a polarized abelian variety of dimension $g \ge 1$ over a number field $K$, and let $T := A(\bar{K})_{\mathrm{tors}} \cong (\mathbb{Q}/\mathbb{Z})^{2g}$. For any algebraic subvariety $X \subset A^m$ defined over $K$, let $Z_X(T) := X(\bar{K}) \cap T^m$.*
1. *(Unconditional, via Raynaud 1983): Every $Z_X(T)$ is a finite union of torsion cosets $t_i + B_i(\bar{K})_{\mathrm{tors}}$, where $t_i \in T^m$ and $B_i \le A^m$ are abelian subvarieties.*
2. *(Conditional on `(H-UMM)`, `hexagon:2612.00889`): Given a finite system of subvarieties $X_1, \dots, X_k, Y_1, \dots, Y_\ell \subset A^m$ defined over $K$, deciding whether there exists a torsion point $P \in T^m$ with $P \in \bigcap_{i=1}^k X_i$ and $P \notin \bigcup_{j=1}^\ell Y_j$ is **effectively decidable**.*

**Proof.**
1. This is Raynaud's Manin–Mumford theorem applied to $X \subset A^m$.
2. Under `(H-UMM)`, compute the explicit finite torsion-coset decompositions of $X_i \cap T^m$ (for each $i$) and $Y_j \cap T^m$ (for each $j$). In the group $T^m$, each abelian subvariety $B \le A^m$ of dimension $d$ has torsion subgroup $B(\bar{K})_{\mathrm{tors}} \cong (\mathbb{Q}/\mathbb{Z})^{2d}$, and the intersection of two torsion cosets $(t + B_{\mathrm{tors}}) \cap (t' + B'_{\mathrm{tors}})$ is effectively computable (via computing the connected component of $B \cap B'$ and solving linear congruences in the finite component group $(B \cap B')/(B \cap B')^\circ$ and in $A^m / (B + B')$). Expanding $\bigcap_{i=1}^k (X_i \cap T^m)$ into a finite union of torsion cosets $\bigcup_r (s_r + C_{r,\mathrm{tors}})$, it suffices to test whether at least one coset $s_r + C_{r,\mathrm{tors}}$ is not covered by the finite union $\bigcup_{j=1}^\ell (Y_j \cap T^m)$. Since $C_{r,\mathrm{tors}}$ is Zariski-dense in $C_r$, a coset $s_r + C_{r,\mathrm{tors}}$ is covered by a finite union of torsion cosets $\bigcup_q (u_q + D_{q,\mathrm{tors}})$ if and only if it is covered by those terms with $C_r \subseteq D_q$ (any proper abelian subvariety $C_r \cap D_q \subsetneq C_r$ has strictly smaller dimension, so a finite union of translates of strictly smaller abelian subvarieties cannot cover $s_r + C_r$, hence cannot cover the Zariski-dense subset $s_r + C_{r,\mathrm{tors}}$!). Checking whether $s_r + C_{r,\mathrm{tors}} \subseteq \bigcup_{q : C_r \subseteq D_q} (u_q + D_{q,\mathrm{tors}})$ is a finite check of whether $s_r - u_q \in D_{q,\mathrm{tors}}$ for some $q$ with $C_r \subseteq D_q$, which is effectively decidable. $\square$

### Unified Manin-Hierarchy Placement

| Domain & Relations | Structure / Mechanism | Decision Complexity / Decidability |
|---|---|---|
| $\mathbb{F}_1$-blueprints (length $\le 2$) | Monoid / binomial cosets (`BlueprintRelationLengthAndTheManinHierarchy`) | Decidable (NP-c over $\mathbb{Z}$) |
| $\mathrm{Id}(\mathbb{Z}) = (\mathbb{N}, \gcd, \cdot)$ | Length-3, idempotent / selective | NP-complete (unconditional) |
| $(\mathcal{O}_{K,S}^\times; \cdot, 1, \{Z_P\})$ ($|S| < \infty$) | Length-$n$ cancellative, finite rank, non-closed | Definitional collapse to binomials (Thm 1); full $\mathrm{Th}$ decidable under `(H-SUnit)` (Thm 2) |
| $(A(\bar{K})_{\mathrm{tors}}; +, 0, \{Z_X\})$ | Abelian torsion, rank $0$ | Coset collapse (Thm 7(1)); existential decidable under `(H-UMM)` (Thm 7(2)) |
| Fixed-$D$ $\mathrm{PELLRES}_{\mathbb{Z}}$ vs $\mathrm{PELLRES}_{K[t]}$ | Pell orbit in finite ring vs Artinian $K$-algebra | $\mathrm{NP}$ over $\mathbb{Z}$; unconditionally decidable over $K[t]$ (Thm 5); family Pell effective under `(H-AbelPell)` (Thm 6) |
| $a x^p + b y^q = c z^r$ ($\chi < 0$ vs $\chi = 0$) | Hyperbolic vs Euclidean CM genus-1 | Variable-exp decidable under `(H-FermatFS)` (Thm 4) vs CM genus-1 layer |
| $(K^\times; \cdot, 1, \{c\}, A_3)$ ($K = \mathbb{Q}$ or tot. real) | Length-3 cancellative, **infinite rank** | $\Sigma^0_1$-complete unconditionally (Thm 3, via `arXiv:2611.16130` / `arXiv:2612.08971`) |
| $(\mathcal{O}_{K,S}; \cdot, 1, A_3)$ ($K = \mathbb{Q}$ or tot. real) | Length-3 cancellative, **additively closed** | $\Sigma^0_1$-complete unconditionally (Thm 3) |

---

## Open Questions

1. **Intermediate infinite-rank $S$-unit groups:** For an infinite set of places $S$ of $\mathbb{Q}$ of natural density $0$ (e.g., primes in a sparse lacunary sequence), does $(\mathcal{O}_{\mathbb{Q},S}^\times; \cdot, 1, A_3)$ already ignite $\Sigma^0_1$-completeness, or is there an intermediate Turing degree between the finite-rank decidable floor (Theorem 2) and full $\mathbb{Q}^\times$ (Theorem 3)?
2. **Complexity of $\mathrm{PELLRES}_{K[t]}$:** Theorem 5(3) proves unconditional decidability of fixed-$D$ $\mathrm{PELLRES}_{K[t]}$, whereas over $\mathbb{Z}$ `PellResidueClassesHaveShortCertificates` achieves $\mathrm{NP}$ via compact representations. Does fixed-$D$ $\mathrm{PELLRES}_{K[t]}$ lie in $\mathrm{NP}$ (or $\mathrm{PSPACE}$) uniformly in the bit-size of $(D, d, Q, A_0, B_0)$, or does the degree of the fundamental unit $\eta$ in $K[t]$ obstruct polynomial-size certificates?
3. **Higher-dimensional Bogomolov–Fu–Tschinkel and Kummer orbits:** `hexagon:2612.00889` also announces an effective higher-dimensional Bogomolov–Fu–Tschinkel theorem on Kummer varieties $K(A) = A/\{\pm 1\}$. Does this yield an effective decision procedure for existential subvariety queries on the *Kummer torsion image* $A(\bar{K})_{\mathrm{tors}}/\{\pm 1\}$ with explicit complexity bounds?
4. **Full first-order decidability of $(A(\bar{K})_{\mathrm{tors}}; +, 0, \{Z_X\})$:** Theorem 7(2) establishes existential decidability under `(H-UMM)`; extending this to the full first-order theory requires an effective quantifier-elimination procedure for $(\mathbb{Q}/\mathbb{Z})^{2g}$ augmented with all abelian-subvariety predicates $B(\bar{K})_{\mathrm{tors}}$.

---

## References and Credits

- **Primary conditional preprints (unaudited):**
  - `hexagon:2612.00881v1` (withdrawn; sponsor F. Alderliefste): *Alpöge's theorems give an algorithm listing all nondegenerate solutions of $a_1 x_1 + \dots + a_n x_n = 1$ in $S$-units and prove Ratcliffe and Grechuk's fixed-support conjecture for $ax^p+by^q=cz^r$* (December 2026). Source of `(H-SUnit)` and `(H-FermatFS)`.
  - `hexagon:2612.00889v1` (D. Goel): *Uniform Manin–Mumford in All Dimensions, Higher-Dimensional Bogomolov–Fu–Tschinkel, and Abel's (1826) Pell Problem Are Effective* (December 2026). Source of `(H-AbelPell)` and `(H-UMM)`.
- **Related Manin-programme packages:**
  - `BlueprintRelationLengthAndTheManinHierarchy` (length-$\le 2$ $\mathbb{F}_1$-level vs length-$3$ ignition; $\mathrm{Id}(\mathbb{Z})$ in $\mathrm{NP}$).
  - `LengthThreeClosingRelationLaw` (two-key independence law for decidability ignition).
  - `PellResidueClassesHaveShortCertificates` ($\mathrm{PELLRES}_{\mathbb{Z}} \in \mathrm{NP}$ unconditionally; closes Pell branch of $\mathrm{BLIN}_2$).
  - `EuclideanSignaturesAndTheCMGenusOneLayer` and `GenusOneLayerTuringEquivalencesAndHypothesisLadder` (Euclidean signatures $(2,4,4), (3,3,3), (2,3,6)$ and the genus-one Turing degree).
- **Classical and arXiv results cited:**
  - N. H. Abel (1826), *Über die Integration der Differential-Formel $\rho\,dx/\sqrt{R}$*, J. Reine Angew. Math. 1.
  - M. Bhargava and A. Burungale (`arXiv:2611.16130`), $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$ ($\mathrm{H10}(\mathbb{Q})$ undecidable); totally real number fields (`arXiv:2612.08971`).
  - H. Darmon and A. Granville (1995), *On the equations $z^m = F(x, y)$ and $A x^p + B y^q = C z^r$*, Bull. LMS 27.
  - J.-H. Evertse, H. P. Schlickewei, and W. M. Schmidt (2002), *Linear equations in variables which lie in a multiplicative group*, Ann. of Math. 155.
  - M. Presburger (1929); W. Szmielew (1955), *Elementary properties of Abelian groups*, Fund. Math. 41.
  - M. Raynaud (1983), *Courbes sur une variété abélienne et points de torsion*, Invent. Math. 71; *Sous-variétés d'une variété abélienne et points de torsion*, Arithmetic and Geometry.
