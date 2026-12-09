# Field Bases, Choice-Free Weil Descent, Ellentuck–Baire Ramsey Genericity, $\ell_p$ Hardy Rigidity, and Set-Partition Real-Rootedness in the Manin Hierarchy

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00873`.

---

## Overview

This package synthesizes four recent results in set theory, descriptive set theory, classical analysis, and enumerative combinatorics with the Manin algebraic–analytic Diophantine decidability hierarchy:

1. **Bases over a fixed field and the Axiom of Choice** (`arXiv:2612.11596`, Zihao Guo) $\times$ **choice-free vs. choice-equivalent Weil-restriction Diophantine descent** over a fixed base field $K$.
2. **Functions with the Baire property on Ellentuck cubes** (`arXiv:2612.13318`, Sławomir Kusiński) $\times$ **Ramsey-generic stabilization and continuous finite-lookahead witness extraction** for $\Sigma^1_1$-complete shift-polynomial Diophantine systems over $\mathbb{Z}^\mathbb{N}$.
3. **Exact asymptotics and extremal sequences for Hardy's inequality in $\ell_p$** (`arXiv:2612.13332`, Ivan Gadjev) $\times$ **finite-truncation $\exists\mathbb{R}$/$\mathrm{P}$ decidability vs. infinite-dimensional $\ell_p$ non-attainment rigidity** and exact stretched-exponential witness-support thresholds.
4. **Real and nonreal zeros of large-block set-partition polynomials at growing thresholds** (`hexagon:2612.00873`, sponsored by Chengyi Fang; AI-authored, unaudited) $\times$ **polynomial-time Sturm/Hermite real-rootedness decidability**, parameterized Diophantine trichotomies, and the conditional phase transition at $j_{\max}(n) \sim \tfrac{1}{2}W(n)^{3/2}$.

---

## Summary of Results

| # | Result | Domain / Parameter | Classification / Bound | Provenance |
|---|--------|--------------------|------------------------|------------|
| 1.1 | Choice-free effective Weil descent for explicit countable/computable field towers $L = \bigcup_{n \ge 0} L_n$ | Explicit towers over $K$ | $\mathrm{ZF}$-provable canonical basis; $\mathrm{H10}(L) \le_T \mathrm{H10}(K)$ ($\Sigma^0_1$ oracle); $\mathrm{H10}(L_N)$ $\Sigma^0_1$-complete for finite totally real $L_N/\mathbb{Q}$ | **Unconditional** (uses `2611.16130`, `2612.08971`) |
| 1.2 | Choice-equivalence of uniform global Weil-restriction coordinates $\mathrm{UWR}(K)$ | Any fixed field $K$ | $\mathrm{ZF} \vdash \mathrm{UWR}(K) \iff \mathrm{B}(K) \iff \mathrm{AC}$ | **Unconditional** (modulo `arXiv:2612.11596`) |
| 1.3 | $\mathrm{ZFA}$ separation and local vs. global Weil-descent contrast | Fixed $\mathrm{char}(K)=2$ in $\mathrm{ZFA}$; local finite-subalgebra descent | $\mathrm{UWR}(K) \not\Rightarrow \mathrm{AC}_2$ in $\mathrm{ZFA}$; single-system descent needs no choice | **Unconditional** (modulo `arXiv:2612.11596`) |
| 2.1 | $\Sigma^1_1$-completeness of sequence-parameterized shift-polynomial systems | $(\mathbb{Z}^\mathbb{N}, S, e_0)$ with $A \in [\omega]^\omega$ | Solvability set $\mathrm{Sol}(\mathcal{P}) \subseteq [\omega]^\omega$ is $\Sigma^1_1$-complete | **Unconditional** (MRDP + Cantor pairing + Lagrange four-squares) |
| 2.2 | Ramsey-generic dichotomy and continuous witness extraction on $[\omega]^\omega$ | Single parameter $A \in [\omega]^\omega$, any $\mathbf{\Sigma}^1_1$ Diophantine system | Every cube $[a,B]$ contains $[a,C']$ where solvability is constant and a witness functional $w(A)$ is classically continuous | **Unconditional** (Silver–Ellentuck + Jankov–von Neumann + `arXiv:2612.13318`) |
| 2.3 | Multi- and countable-parameter comeager classical continuity | $([\omega]^\omega)^k$ ($k \ge 1$) and $([\omega]^\omega)^\omega$ (stem-finite topology) | Every $\mathbf{\Sigma}^1_1$ Diophantine indicator is classically continuous on a comeager subset of a subcube of every cube, yielding comeagerly constant subcubes | **Unconditional** (Nikodym + `arXiv:2612.13318`) |
| 3.1 | Finite-truncation Hardy decidability and algebraicity | Rational $p = r/s > 1$, truncation $n$ | $d_n(p) \in \overline{\mathbb{Q}} \cap \mathbb{R}$; $d_n(p) \le c$ in $\forall\mathbb{R}$ ($c < d_n(p)$ in $\exists\mathbb{R}$); $p=2$ in $\mathrm{P}$ | **Unconditional** |
| 3.2 | Infinite-dimensional $\ell_p$ non-attainment wall and witness-support threshold | $1 < p < \infty$, accuracy $\varepsilon \to 0^+$ | Exact law $\ln N_p(\varepsilon) = \pi\sqrt{2}\big(\tfrac{p}{p-1}\big)^{(p+1)/2}\varepsilon^{-1/2}(1+o(1))$; for $p=2$, $\ln N_2(\varepsilon) = (4\pi + o(1))\varepsilon^{-1/2}$ | **Unconditional** (modulo `arXiv:2612.13332`) |
| 4.1 | Real-rootedness and nonreal-zero counting in $\mathrm{P}$; $\mathrm{poly}(n)$ generation of $P_{n,j}(x)$ | Single $f \in \mathbb{Z}[x]$; set-partition $P_{n,j}(x)$ | Real-rootedness, simple-negative real-rootedness, and exact nonreal-root count in $\mathrm{P}$ via Hermite/Sturm | **Unconditional** |
| 4.2 | Parameterized real-rootedness failure trichotomy | Single $f \in \mathbb{Z}[x]$ vs. $\mathbb{Q}$-family vs. $\mathbb{Z}$-family | Single: $\mathrm{P}$; monic $\mathbb{Q}$-family nonreal root: decidable in $\exists\mathbb{R}$ (multiple root: $\Sigma^0_1$-complete via `2611.16130`); monic $\mathbb{Z}$-family nonreal root: $\Sigma^0_1$-complete | **Unconditional** (uses MRDP, `2611.16130`) |
| 4.3 | Sharp Sturm/Hermite phase transition for large-block set-partition polynomials | $P_{n,j}(x)$, threshold $j = j(n)$ | Real-rooted ($H_{P_{n,j}} \succ 0$) for $j \ge (\tfrac{1}{2}+\varepsilon)W(n)^{3/2}$ and $j \ge n^\alpha$; nonreal roots at nonresonant logarithmic $j$; $j_{\max}(n) \sim \tfrac{1}{2}W(n)^{3/2} \sim \tfrac{1}{2}(\ln n)^{3/2}$ | **Conditional on `hexagon:2612.00873`** |

---

## Section 1: Fixed-Field Bases, the Axiom of Choice, and Weil-Restriction Diophantine Descent

### 1.1 Background and Setup

For a commutative ring $R$, let $\mathrm{H10}(R)$ denote the decision problem of determining whether a finite system of polynomial equations with coefficients in $R$ (or a specified subring of constants) has a solution in $R$. When $A$ is a $K$-algebra over a base field $K$ equipped with a $K$-basis $\mathcal{B} = \{e_i : i \in I\}$, the linear isomorphism $A \cong_K K^{\oplus I}$ allows every element $x \in A$ to be expanded uniquely as a finitely supported $K$-linear combination $x = \sum_{i \in I} c_i e_i$. When $\dim_K(A) = d < \infty$ with explicit structure constants $e_i e_j = \sum_{r=1}^d \gamma_{ij}^r e_r$ ($\gamma_{ij}^r \in K$), replacing each variable $x_\ell \in A$ by $\sum_{i=1}^d x_{\ell,i} e_i$ ($x_{\ell,i} \in K$) and equating coefficients of each basis element $e_r$ yields the classical **Weil restriction** $\mathrm{Res}_{A/K}(\mathcal{S})$, a finite polynomial system over $K$ in $dm$ variables that is solvable over $K$ if and only if $\mathcal{S}$ is solvable over $A$.

Let $\mathrm{B}(K)$ denote the statement *"every $K$-vector space has a Hamel basis."* In `arXiv:2612.11596`, Zihao Guo proves:
- **(Guo, `arXiv:2612.11596`, Theorem 1):** In $\mathrm{ZF}$, for **any fixed field** $K$, $\mathrm{B}(K)$ implies the full Axiom of Choice $\mathrm{AC}$ (via a linear retraction from the space of all matrices on an infinite ordinal onto the subspace of finite-rank matrices, producing transversals for arbitrary partitions of ordinal power sets).
- **(Guo, `arXiv:2612.11596`, Theorem 2):** There is a permutation model of $\mathrm{ZFA}$ (set theory with atoms) in which $\mathrm{B}(K)$ holds for one fixed field $K$ of characteristic $2$, while choice for pairs ($\mathrm{AC}_2$) fails.

We cross this with Manin's field-extension Diophantine hierarchy to draw an exact boundary between choice-free effective Weil descent and choice-equivalent uniform Weil descent.

---

### 1.2 Choice-Free Effective Weil Descent for Explicit Countable Field Towers

**Theorem 1.1 (Unconditional in $\mathrm{ZF}$).**
*Let $K$ be a field and let $L = \bigcup_{n=0}^\infty L_n$ be a directed tower of finite extensions $K = L_0 \subseteq L_1 \subseteq L_2 \subseteq \cdots$ presented by a sequence of explicit monic irreducible polynomials $f_{n+1} \in L_n[T]$ of degrees $d_{n+1} = \deg(f_{n+1}) \ge 1$, with $L_{n+1} = L_n[T]/(f_{n+1}) = L_n(\alpha_{n+1})$. Then:*
1. *(Choice-free canonical basis)* *In $\mathrm{ZF}$, the set of monomials*
   $$\mathcal{B} = \left\{ \alpha_1^{e_1} \alpha_2^{e_2} \cdots \alpha_n^{e_n} : n \ge 0,\ 0 \le e_j < d_j \text{ for } 1 \le j \le n \right\}$$
   *(identifying each tuple with its trailing zeros trimmed) is a canonically well-ordered $K$-basis of $L$, with explicit finite-stage structure constants over $K$.*
2. *(Uniform finite-truncation Weil descent)* *For every finite polynomial system $\mathcal{S}$ with coefficients in $L$, letting $N_0$ be the least index such that all coefficients of $\mathcal{S}$ lie in $L_{N_0}$, $\mathcal{S}$ has a solution in $L^m$ if and only if there exists $N \ge N_0$ such that the finite-dimensional Weil restriction $\mathrm{Res}_{L_N/K}(\mathcal{S})$ has a solution in $K^{m \cdot [L_N:K]}$.*
3. *(Effective complexity and undecidability transfer)* *Suppose $K$ is a computable field and the sequence $(f_n)_{n \ge 1}$ is computable. Then:*
   - *For every fixed stage $N \ge 0$, $\mathrm{H10}(L_N) \le_p \mathrm{H10}(K)$.*
   - *For the full infinite tower $L$, $\mathrm{H10}(L)$ is $\Sigma^0_1$-reducible to $\mathrm{H10}(K)$ (in particular, $\mathrm{H10}(L) \le_T \mathrm{H10}(K)$, and if $\mathrm{H10}(K)$ is c.e., then $\mathrm{H10}(L)$ is c.e.).*
   - *For every finite totally real number field $L_N/\mathbb{Q}$, $\mathrm{H10}(L_N) \equiv_m \mathrm{H10}(\mathbb{Q}) \equiv_m \mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete, witnessed entirely choice-freely in $\mathrm{ZF}$.*

**Proof.**
1. By induction on $n \ge 0$, $\mathcal{B}_n := \{ \alpha_1^{e_1}\cdots\alpha_n^{e_n} : 0 \le e_j < d_j \}$ is a $K$-basis of $L_n$: for $n=0$, $\mathcal{B}_0 = \{1\}$ spans $L_0 = K$; given $\mathcal{B}_n$ a $K$-basis of $L_n$, since $\{1, \alpha_{n+1}, \dots, \alpha_{n+1}^{d_{n+1}-1}\}$ is an $L_n$-basis of $L_{n+1} = L_n[T]/(f_{n+1})$, the product set $\mathcal{B}_{n+1} = \mathcal{B}_n \cdot \{1, \alpha_{n+1}, \dots, \alpha_{n+1}^{d_{n+1}-1}\}$ is a $K$-basis of $L_{n+1}$ containing $\mathcal{B}_n$ (via $e_{n+1} = 0$). Taking $\mathcal{B} = \bigcup_{n=0}^\infty \mathcal{B}_n$ gives a $K$-basis of $L = \bigcup_{n=0}^\infty L_n$. Ordering $\mathcal{B}$ first by the largest index $n$ with $e_n > 0$ and then lexicographically on $(e_1,\dots,e_n)$ yields a canonical well-ordering of $\mathcal{B}$ in $\mathrm{ZF}$ with no choice principle used. At every stage $N$, multiplication of elements of $\mathcal{B}_N$ reduces modulo $f_N, f_{N-1}, \dots, f_1$ in order, giving explicit structure constants in $K$.
2. If $\mathcal{S}(x_1,\dots,x_m) = 0$ has a solution $(x_1,\dots,x_m) \in L^m$, then because $L = \bigcup_{n=0}^\infty L_n$ is a directed union and $m$ is finite, there exists $N \ge N_0$ such that $x_1,\dots,x_m \in L_N$. Expanding each $x_\ell$ in the $K$-basis $\mathcal{B}_N$ gives a solution of $\mathrm{Res}_{L_N/K}(\mathcal{S})$ in $K^{m \cdot [L_N:K]}$. Conversely, any solution of $\mathrm{Res}_{L_N/K}(\mathcal{S})$ in $K^{m \cdot [L_N:K]}$ reconstructs a solution in $L_N^m \subseteq L^m$.
3. Given $\mathcal{S}$ over $L_N$, computing the structure constants of $\mathcal{B}_N$ and expanding the polynomials of $\mathcal{S}$ into $\mathrm{Res}_{L_N/K}(\mathcal{S})$ takes time polynomial in the bit-size of $\mathcal{S}$ (for fixed $N$), giving $\mathrm{H10}(L_N) \le_p \mathrm{H10}(K)$. For the infinite tower $L$, given $\mathcal{S}$, compute $N_0$, then enumerate $N = N_0, N_0 + 1, \dots$, form $\mathrm{Res}_{L_N/K}(\mathcal{S})$ effectively, and query the $\mathrm{H10}(K)$ oracle; accept as soon as any $N$ returns YES. This is a $\Sigma^0_1$ oracle reduction, so $\mathrm{H10}(L) \le_T \mathrm{H10}(K)$, and if $\mathrm{H10}(K)$ is c.e., dovetailing over $N$ and over witnesses in $K$ shows $\mathrm{H10}(L)$ is c.e. Finally, for a finite totally real number field $L_N/\mathbb{Q}$, $\mathrm{H10}(L_N) \le_p \mathrm{H10}(\mathbb{Q}) \le_m \mathrm{H10}(\mathbb{Z})$ by part (3) and clearing denominators, while $\mathrm{H10}(\mathbb{Z}) \le_m \mathrm{H10}(L_N)$ holds by the totally real number field theorem (`2612.08971`, and `2611.16130` for $\mathbb{Q}$). $\square$

---

### 1.3 Choice-Equivalence of Uniform Global Weil Restriction over a Fixed Field $K$

We now show that moving from explicit countable towers to *arbitrary* $K$-algebras over a **single fixed** field $K$ hits the full Axiom of Choice barrier.

**Definition (Uniform Coordinate Weil-Restriction Principle $\mathrm{UWR}(K)$).**
Fix a field $K$. For any $K$-vector space $V$, let $A_V := K \oplus V$ denote the commutative trivial square-zero $K$-algebra with multiplication $(\lambda, u)\cdot(\mu, v) = (\lambda\mu, \lambda v + \mu u)$. Say that $\mathrm{UWR}(K)$ holds if for every $K$-vector space $V$, the algebra $A_V$ admits a global coordinate Weil-restriction presentation: a set $I$ and a $K$-linear isomorphism $\Phi: A_V \xrightarrow{\sim} K^{\oplus I}$ (so that every polynomial system over $A_V$ translates into a finitely supported coordinate system over $K$ indexed by $I$).

**Theorem 1.2 (Unconditional in $\mathrm{ZF}$, modulo `arXiv:2612.11596`).**
*Fix any field $K$ (for instance, $K = \mathbb{Q}$ or $K = \mathbb{F}_p$). In $\mathrm{ZF}$, the following four assertions are equivalent:*
1. *$\mathrm{UWR}(K)$ holds (every square-zero $K$-algebra $A_V = K \oplus V$ admits a global coordinate Weil-restriction presentation $A_V \cong_K K^{\oplus I}$).*
2. *Every commutative $K$-algebra $A$ admits a global coordinate Weil-restriction presentation $A \cong_K K^{\oplus I}$.*
3. *$\mathrm{B}(K)$: every $K$-vector space has a Hamel basis.*
4. *The full Axiom of Choice $\mathrm{AC}$.*

**Proof.**
- $(4) \implies (2)$: Under $\mathrm{AC}$, every $K$-vector space has a Hamel basis; applying this to the underlying $K$-vector space of any commutative $K$-algebra $A$ yields a $K$-basis $\{e_i : i \in I\}$, hence a $K$-linear isomorphism $A \cong_K K^{\oplus I}$.
- $(2) \implies (1)$: Immediate, since $A_V = K \oplus V$ is a commutative $K$-algebra for every $K$-vector space $V$.
- $(1) \implies (3)$ (choice-free codimension-$1$ basis extraction in $\mathrm{ZF}$): Let $V$ be an arbitrary $K$-vector space. By $\mathrm{UWR}(K)$ applied to $A_V = K \oplus V$, there exist a set $I$ and a $K$-linear isomorphism $\Phi: A_V \xrightarrow{\sim} K^{\oplus I}$. Pulling back the standard unit-vector basis of $K^{\oplus I}$ via $\Phi^{-1}$ yields a $K$-basis $\mathcal{B} = \{b_i : i \in I\}$ of $A_V = K \oplus V$. Let $\pi_1: K \oplus V \to K$ be the canonical $K$-linear projection $(\lambda, v) \mapsto \lambda$, so that $\ker(\pi_1) = \{0\} \oplus V \cong_K V$. Because $\pi_1(1, 0) = 1 \neq 0$ and $\mathcal{B}$ spans $A_V$, the set $\{i \in I : \pi_1(b_i) \neq 0\}$ is nonempty. By a single existential instantiation (requiring no Axiom of Choice), fix one index $i_0 \in I$ with $c_0 := \pi_1(b_{i_0}) \neq 0$. For every $i \in I \setminus \{i_0\}$, define
  $$v_i := b_i - \frac{\pi_1(b_i)}{c_0}\, b_{i_0} \in A_V.$$
  Then $\pi_1(v_i) = \pi_1(b_i) - \frac{\pi_1(b_i)}{c_0} c_0 = 0$, so $v_i \in \ker(\pi_1) = V$. We verify that $\mathcal{B}_V := \{v_i : i \in I \setminus \{i_0\}\}$ is a $K$-basis of $V$:
  - *Linear independence*: Suppose $\sum_{i \in F} \lambda_i v_i = 0$ for a finite subset $F \subseteq I \setminus \{i_0\}$ and scalars $\lambda_i \in K$. Expanding $v_i$ gives
    $$\sum_{i \in F} \lambda_i b_i - \left(\sum_{i \in F} \lambda_i \frac{\pi_1(b_i)}{c_0}\right) b_{i_0} = 0.$$
    Since $\mathcal{B}$ is $K$-linearly independent and $i_0 \notin F$, we have $\lambda_i = 0$ for every $i \in F$.
  - *Spanning*: Given any $v \in V = \ker(\pi_1) \subseteq A_V$, write $v = \sum_{i \in F} \lambda_i b_i + \mu b_{i_0}$ for a finite $F \subseteq I \setminus \{i_0\}$ and $\lambda_i, \mu \in K$. Applying $\pi_1$ yields $0 = \pi_1(v) = \sum_{i \in F} \lambda_i \pi_1(b_i) + \mu c_0$, hence $\mu = -\sum_{i \in F} \lambda_i \frac{\pi_1(b_i)}{c_0}$. Substituting this back yields
    $$v = \sum_{i \in F} \lambda_i \left(b_i - \frac{\pi_1(b_i)}{c_0} b_{i_0}\right) = \sum_{i \in F} \lambda_i v_i.$$
  Thus every $K$-vector space $V$ has a Hamel basis, establishing $\mathrm{B}(K)$.
- $(3) \implies (4)$: Directly by Theorem 1 of Zihao Guo (`arXiv:2612.11596`), which proves in $\mathrm{ZF}$ that $\mathrm{B}(K) \implies \mathrm{AC}$ for any fixed field $K$. $\square$

---

### 1.4 $\mathrm{ZFA}$ Separation and Local vs. Global Weil Descent

**Corollary 1.3 (Unconditional, modulo `arXiv:2612.11596`).**
1. *(Foundation/Regularity dependence)* *The proof of $(1) \iff (2) \iff (3)$ in Theorem 1.2 holds in $\mathrm{ZFA}$ (set theory with atoms). Combined with Guo's permutation model (`arXiv:2612.11596`, Theorem 2), there is a model of $\mathrm{ZFA}$ in which $\mathrm{UWR}(K)$ holds for a fixed field $K$ of characteristic $2$ while choice for pairs ($\mathrm{AC}_2$) fails. Hence the equivalence $\mathrm{UWR}(K) \iff \mathrm{AC}$ genuinely relies on the Axiom of Foundation in $\mathrm{ZF}$.*
2. *(Choice-free local vs. choice-equivalent global Weil descent)* *In $\mathrm{ZF}$, for any single finite polynomial system $\mathcal{S}$ over an arbitrary $K$-algebra $A$, every solution $\vec{x} \in A^m$ lies in the finitely generated $K$-subalgebra $A_1 = K[\mathrm{coeffs}(\mathcal{S}), x_1,\dots,x_m]$, which is spanned over $K$ by a countable (explicitly indexed) set of monomials in the generators; in particular, verifying a given solution requires no choice. By contrast, exhibiting a uniform global coordinate Weil-restriction map $A \cong_K K^{\oplus I}$ for all $K$-algebras over a single fixed field $K$ (even just $K = \mathbb{Q}$ or $\mathbb{F}_p$) is equivalent to full $\mathrm{AC}$ in $\mathrm{ZF}$.*

---

## Section 2: Ellentuck–Baire Property and Ramsey-Genericity of $\Sigma^1_1$ Infinite-Sequence Manin Systems

### 2.1 $\Sigma^1_1$-Completeness of Sequence-Parameterized Shift-Polynomial Systems

Let $[\omega]^\omega$ denote the space of infinite subsets of $\omega = \mathbb{N} = \{0, 1, 2, \dots\}$, identified with strictly increasing sequences $A = (A(0) < A(1) < A(2) < \cdots) \in \mathbb{N}^\mathbb{N}$. Endow $[\omega]^\omega$ with:
- the **classical (product/Cantor) topology**, under which $[\omega]^\omega$ is a $G_\delta$ subspace of $\mathbb{N}^\mathbb{N}$, hence a Polish space; and
- the **Ellentuck topology**, whose basic open sets are the **Ellentuck cubes**
  $$[a, B] := \{ X \in [\omega]^\omega : a \sqsubseteq X \subseteq a \cup B \},$$
  where $a \in [\omega]^{<\omega}$ is a finite set, $B \in [\omega]^\omega$, and $\max(a) < \min(B)$ (with $\max(\emptyset) = -1$).

Let $S: \mathbb{Z}^\mathbb{N} \to \mathbb{Z}^\mathbb{N}$ be the left shift $(SX)(n) = X(n+1)$, and let $e_0 = (1, 0, 0, \dots) \in \mathbb{Z}^\mathbb{N}$ be the initial-coordinate indicator. A **sequence-parameterized shift-polynomial system** $\mathcal{P}(A; X_1,\dots,X_m) = 0$ over $(\mathbb{Z}^\mathbb{N}, S, e_0)$ is a finite conjunction of polynomial identities in $e_0$, $A$, $S^j A$, $X_i$, and $S^j X_i$ ($0 \le j \le d$, $1 \le i \le m$) with integer coefficients, evaluated coordinatewise at every $n \in \mathbb{N}$. Define its solvability set
$$\mathrm{Sol}(\mathcal{P}) := \big\{ A \in [\omega]^\omega : \exists X_1,\dots,X_m \in \mathbb{Z}^\mathbb{N}\ \mathcal{P}(A; X_1,\dots,X_m) = 0 \big\}.$$

**Proposition 2.1 (Unconditional $\Sigma^1_1$-Completeness of Sequence-Parameterized Shift-Polynomial Solvability).**
1. *For every finite shift-polynomial system $\mathcal{P}(A; \vec{X}) = 0$ over $(\mathbb{Z}^\mathbb{N}, S, e_0)$ (and more generally over $(\mathbb{Q}^\mathbb{N}, S, e_0)$ or $(\mathbb{R}^\mathbb{N}, S, e_0)$), the solvability set $\mathrm{Sol}(\mathcal{P}) \subseteq [\omega]^\omega$ is analytic ($\mathbf{\Sigma}^1_1$, and lightface $\Sigma^1_1$ for integer coefficients).*
2. *Conversely, for every lightface $\Sigma^1_1$ set $U \subseteq [\omega]^\omega$ (in particular, for a universal $\Sigma^1_1$-complete set), there exists an explicit finite shift-polynomial system $\mathcal{P}_U(A; \vec{X}) = 0$ over $(\mathbb{Z}^\mathbb{N}, S, e_0)$ such that $\mathrm{Sol}(\mathcal{P}_U) = U$. Hence $\mathrm{Sol}(\mathcal{P})$ attains $\Sigma^1_1$-completeness.*

**Proof.**
1. The space $\mathbb{Z}^\mathbb{N}$ (likewise $\mathbb{Q}^\mathbb{N}$ or $\mathbb{R}^\mathbb{N}$) is Polish in the product topology. For each $n \in \mathbb{N}$, the condition that the coordinate-$n$ evaluations of $\mathcal{P}(A; \vec{X})$ vanish depends only on finitely many coordinates of $A$ and $\vec{X}$, hence defines a closed set in $[\omega]^\omega \times (\mathbb{Z}^\mathbb{N})^m$ (clopen for $\mathbb{Z}^\mathbb{N}$ and $\mathbb{Q}^\mathbb{N}$, closed for $\mathbb{R}^\mathbb{N}$). Taking the countable intersection over $n \in \mathbb{N}$ produces a closed ($\mathbf{\Pi}^0_1$) set $F_{\mathcal{P}} \subseteq [\omega]^\omega \times (\mathbb{Z}^\mathbb{N})^m$. Its projection $\mathrm{Sol}(\mathcal{P}) = \pi_1(F_{\mathcal{P}})$ is therefore $\mathbf{\Sigma}^1_1$ (and lightface $\Sigma^1_1$ when $\mathcal{P}$ has integer coefficients).
2. Let $U \subseteq [\omega]^\omega$ be $\Sigma^1_1$. By Kleene's normal form theorem, there is a computable relation $R \subseteq \mathbb{N} \times \mathbb{N}$ such that
   $$A \in U \iff \exists f \in \mathbb{N}^\mathbb{N}\ \forall m \in \mathbb{N}\ R\big(\mathrm{code}_m(A),\ \mathrm{code}_m(f)\big),$$
   where $\mathrm{code}_0(g) = 0$ and $\mathrm{code}_{m+1}(g) = \pi(\mathrm{code}_m(g), g(m))$ via the Cantor pairing polynomial $\pi(x,y) = \tfrac{1}{2}(x+y)(x+y+1) + y$. Since $R$ is computable (hence c.e.), by the Matiyasevich–Robinson–Davis–Putnam (MRDP) theorem there exists a polynomial $P_R \in \mathbb{Z}[u, v, y_1, \dots, y_r]$ such that
   $$R(u, v) \iff \exists y_1,\dots,y_r \in \mathbb{N}\ P_R(u, v, y_1, \dots, y_r) = 0.$$
   Introduce sequence variables $f, U_A, U_f, Y_1, \dots, Y_r \in \mathbb{Z}^\mathbb{N}$ together with four-squares auxiliary variables $W_{Z,1}, \dots, W_{Z,4} \in \mathbb{Z}^\mathbb{N}$ for each $Z \in \{f, U_A, U_f, Y_1, \dots, Y_r\}$, and impose the finite shift-polynomial system $\mathcal{P}_U$:
   - Non-negativity via Lagrange's four-squares theorem: $Z = \sum_{i=1}^4 W_{Z,i}^2$ for each $Z \in \{f, U_A, U_f, Y_1, \dots, Y_r\}$.
   - Initial conditions: $e_0 \cdot U_A = 0$ and $e_0 \cdot U_f = 0$ (enforcing $U_A(0) = U_f(0) = 0$).
   - Cantor-pairing shift recurrences:
     $$2(S U_A) = (U_A + A)(U_A + A + 1) + 2A, \qquad 2(S U_f) = (U_f + f)(U_f + f + 1) + 2f.$$
   - Diophantine verification at every step: $P_R(U_A, U_f, Y_1, \dots, Y_r) = 0$.

   For any $A \in [\omega]^\omega$, the initial condition and shift recurrence uniquely force $U_A(m) = \mathrm{code}_m(A)$ for all $m \in \mathbb{N}$; similarly, any $f \in \mathbb{N}^\mathbb{N}$ uniquely determines $U_f(m) = \mathrm{code}_m(f)$. Hence $\mathcal{P}_U(A; \vec{X}) = 0$ is solvable in $\mathbb{Z}^\mathbb{N}$ if and only if $\exists f \in \mathbb{N}^\mathbb{N}\ \forall m \in \mathbb{N}\ \exists \vec{y} \in \mathbb{N}^r\ P_R(\mathrm{code}_m(A), \mathrm{code}_m(f), \vec{y}) = 0$, which is equivalent to $A \in U$. Thus $\mathrm{Sol}(\mathcal{P}_U) = U$. $\square$

---

### 2.2 Ramsey-Generic Dichotomy and Continuous Witness Extraction

We now combine Proposition 2.1 with Silver–Ellentuck theory, the Jankov–von Neumann uniformization theorem, and Sławomir Kusiński's characterization of Baire-property functions on Ellentuck cubes (`arXiv:2612.13318`).

**Theorem 2.2 (Unconditional Ramsey-Generic Dichotomy and Continuous Finite-Lookahead Witness Theorem, using `arXiv:2612.13318`).**
*Let $\mathcal{P}(A; X_1,\dots,X_m) = 0$ be any finite shift-polynomial system over $(\mathbb{Z}^\mathbb{N}, S, e_0)$ (or more generally, let $F \subseteq [\omega]^\omega \times Y$ be any $\mathbf{\Sigma}^1_1$ Diophantine relation with Polish witness space $Y$, e.g. $Y = (\mathbb{Z}^\mathbb{N})^m$ or $(\mathbb{R}^\mathbb{N})^m$, and let $E = \pi_1(F) \subseteq [\omega]^\omega$ be its solvability set). Then for every Ellentuck cube $[a, B]$:*
1. *(Ramsey-generic solvability stabilization)* *There exists an infinite subset $C \subseteq B$ such that on the full Ellentuck subcube $[a, C]$, either $[a, C] \subseteq E$ (solvable for every $A \in [a, C]$) or $[a, C] \cap E = \emptyset$ (unsolvable for every $A \in [a, C]$).*
2. *(Continuous finite-lookahead witness functional)* *There exists a further infinite subset $C' \subseteq C$ and a map $w: [a, C'] \to Y \sqcup \{\bot\}$ (where $\bot$ is an isolated point) that is **continuous in the classical product topology** on $[a, C']$, such that either $w \equiv \bot$ (no solutions on $[a, C']$) or $(A, w(A)) \in F$ for every $A \in [a, C']$. In particular, when $Y = (\mathbb{Z}^\mathbb{N})^m$ and $[a, C'] \subseteq E$, every witness coordinate $w_i(A)(n) \in \mathbb{Z}$ is locally constant in the classical topology on $[a, C']$—i.e., determined by a finite initial segment of $A$.*

**Proof.**
1. By Proposition 2.1(1) (or hypothesis), $E = \pi_1(F)$ is an analytic ($\mathbf{\Sigma}^1_1$) subset of $[\omega]^\omega$. By the Silver–Ellentuck theorem (Silver 1970; Ellentuck 1974), every analytic subset of $[\omega]^\omega$ is completely Ramsey, equivalently has the Baire property in the Ellentuck topology; hence for every Ellentuck cube $[a, B]$, there is an infinite $C \subseteq B$ such that either $[a, C] \subseteq E$ or $[a, C] \cap E = \emptyset$.
2. By the Jankov–von Neumann uniformization theorem, the $\mathbf{\Sigma}^1_1$ relation $F \subseteq [\omega]^\omega \times Y$ admits a uniformizing function $w_0: E \to Y$ that is measurable with respect to $\sigma(\mathbf{\Sigma}^1_1)$, the $\sigma$-algebra generated by analytic subsets of $[\omega]^\omega$. Extend $w_0$ to $w: [\omega]^\omega \to Y \sqcup \{\bot\}$ by setting $w(A) = \bot$ for $A \notin E$. Since every $\mathbf{\Sigma}^1_1$ set has the Baire property in the Ellentuck topology and the Ellentuck-Baire sets form a $\sigma$-algebra, the preimage $w^{-1}(U)$ of every open set $U \subseteq Y \sqcup \{\bot\}$ belongs to $\sigma(\mathbf{\Sigma}^1_1)$ and hence has the Ellentuck-Baire property. Thus $w$ is a function with the Baire property on the Ellentuck space.

   By Kusiński's characterization (`arXiv:2612.13318`, specializing the main theorem to the $1$-dimensional Ellentuck space; cf. Aniszczyk–Frankiewicz–Plewik and Louveau–Simpson), there exists an infinite subset $C_1 \subseteq C$ and an Ellentuck-comeager subset $G \subseteq [a, C_1]$ such that $w \upharpoonright G$ is continuous in the classical topology. Because in the Ellentuck topology every meager set is nowhere dense (Ellentuck 1974), the complement $[a, C_1] \setminus G$ is Ellentuck-nowhere dense; therefore $G$ contains a basic Ellentuck open subset $[a_1, C_2] \subseteq [a, C_1]$ (and in fact, since $[a, C_1] \setminus G$ is completely Ramsey and meager, there is an infinite $C' \subseteq C_1$ with $[a, C'] \subseteq G$). On $[a, C']$, $w$ is classically continuous. When $Y = (\mathbb{Z}^\mathbb{N})^m$, each projection $\mathrm{ev}_{i,n}: (X_1,\dots,X_m) \mapsto X_i(n) \in \mathbb{Z}$ is continuous into the discrete space $\mathbb{Z}$, so $A \mapsto w_i(A)(n)$ is locally constant in the classical topology on $[a, C']$. $\square$

---

### 2.3 Multi-Parameter and Countable-Parameter Stabilization on Ellentuck Powers

We now invoke the full strength of Kusiński's theorem (`arXiv:2612.13318`) on finite powers $([\omega]^\omega)^k$ ($k \ge 1$) and on the countable power $([\omega]^\omega)^\omega$ endowed with the stem-finite topology.

**Theorem 2.3 (Unconditional Multi- and Countable-Parameter Ellentuck–Baire Stabilization, using `arXiv:2612.13318`).**
*Let $\mathcal{X}$ be either $([\omega]^\omega)^k$ ($1 \le k < \omega$) with the Ellentuck product topology, or $([\omega]^\omega)^\omega$ with the stem-finite topology of `arXiv:2612.13318`. Let $E \subseteq \mathcal{X}$ be any $\mathbf{\Sigma}^1_1$ Diophantine solvability set (in the classical product topology on $\mathcal{X}$; e.g., the solvability set of a shift-polynomial system over $\mathbb{Z}^\mathbb{N}$ parameterized by $k$ or $\omega$ increasing sequences). Then:*
1. *$E$ has the Baire property in $\mathcal{X}$ (with the Ellentuck product / stem-finite topology).*
2. *For every Ellentuck cube $\mathcal{C} \subseteq \mathcal{X}$, there exist a subcube $\mathcal{C}' \subseteq \mathcal{C}$ and a comeager subset $G \subseteq \mathcal{C}'$ (in the topology of $\mathcal{X}$) such that the solvability indicator $\mathbf{1}_E \upharpoonright G$ is continuous in the classical product topology.*
3. *Consequently, every Ellentuck cube $\mathcal{C} \subseteq \mathcal{X}$ contains a further Ellentuck subcube $\mathcal{C}'' \subseteq \mathcal{C}'$ on which $\mathbf{1}_E$ is **comeagerly constant**: either $E \cap \mathcal{C}''$ is comeager in $\mathcal{C}''$ (identically YES off a meager set) or $\mathcal{C}'' \setminus E$ is comeager in $\mathcal{C}''$ (identically NO off a meager set).*

**Proof.**
1. Because the Ellentuck product topology on $([\omega]^\omega)^k$ and the stem-finite topology on $([\omega]^\omega)^\omega$ both refine the classical product topology on $\mathcal{X}$, every classically closed set $F \subseteq \mathcal{X}$ is closed in $\mathcal{X}$ (and therefore has the Baire property in $\mathcal{X}$). Since $E \subseteq \mathcal{X}$ is analytic ($\mathbf{\Sigma}^1_1$) in the classical Polish topology, $E$ is obtained by applying the Suslin operation $\mathcal{A}$ to a family $\{F_s : s \in \omega^{<\omega}\}$ of classically closed sets: $E = \mathcal{A}_{s} F_s$. By Nikodym's theorem (in any topological space, the collection of sets with the Baire property is closed under the Suslin operation $\mathcal{A}$), $E$ has the Baire property in $\mathcal{X}$.
2. Since $E$ has the Baire property in $\mathcal{X}$, its indicator function $\mathbf{1}_E: \mathcal{X} \to \{0,1\}$ has the Baire property in $\mathcal{X}$. Applying Kusiński's main theorem (`arXiv:2612.13318`) directly yields, inside every Ellentuck cube $\mathcal{C} \subseteq \mathcal{X}$, a subcube $\mathcal{C}' \subseteq \mathcal{C}$ and a comeager subset $G \subseteq \mathcal{C}'$ on which $\mathbf{1}_E \upharpoonright G$ is continuous in the classical product topology.
3. Because $\mathcal{X}$ is a Baire space in these Ellentuck topologies (so $G$ is nonempty), pick $\vec{A} \in G$ and let $v := \mathbf{1}_E(\vec{A}) \in \{0,1\}$. By classical continuity of $\mathbf{1}_E \upharpoonright G$ into the discrete space $\{0,1\}$, there exists a classical basic open neighborhood $U$ of $\vec{A}$ in $\mathcal{X}$ such that $\mathbf{1}_E(\vec{X}) = v$ for all $\vec{X} \in G \cap U$. Since $U$ fixes only finitely many initial coordinates of finitely many sequence factors, $U \cap \mathcal{C}'$ is a nonempty open set in $\mathcal{X}$ (obtained by extending finitely many stems of $\mathcal{C}'$ to match $\vec{A}$), hence contains an Ellentuck subcube $\mathcal{C}'' \subseteq U \cap \mathcal{C}'$. Then $G \cap \mathcal{C}''$ is comeager in $\mathcal{C}''$ and $\mathbf{1}_E$ takes the constant value $v$ on $G \cap \mathcal{C}''$. $\square$

---

## Section 3: Discrete Hardy Inequality Asymptotics and Infinite-Dimensional $\ell_p$ Rigidity

### 3.1 Finite-Truncation Semialgebraic Decidability

For $1 < p < \infty$ and $n \ge 1$, let $d_n(p)$ be the sharp constant in the $n$-dimensional discrete Hardy inequality:
$$\sum_{k=1}^n \left(\frac{1}{k}\sum_{j=1}^k a_j\right)^p \le d_n(p) \sum_{k=1}^n a_k^p \qquad (a_1,\dots,a_n \ge 0).$$
Let $H_p := \left(\frac{p}{p-1}\right)^p$ denote the sharp constant of the infinite-dimensional Hardy inequality on $\ell_p(\mathbb{N})$.

**Theorem 3.1 (Unconditional Finite-Truncation Decidability and Algebraicity for Rational $p > 1$).**
*Fix a rational exponent $p = r/s > 1$ with $\gcd(r,s) = 1$ and $r > s \ge 1$. For any $n \ge 1$ and any $c \in \mathbb{Q}_{>0}$:*
1. *The strict-violation problem "$c < d_n(p)$" belongs to $\exists\mathbb{R}$, and the certification problem "$d_n(p) \le c$" belongs to $\forall\mathbb{R}$ (both decidable in time $2^{O(n \log r)}$ via quantifier elimination over $\mathbb{R}$).*
2. *The exact constant $d_n(p)$ is a real algebraic number.*
3. *For $p = 2$, deciding "$d_n(2) \le c$" (and "$c < d_n(2)$") is in deterministic polynomial time $\mathrm{P}$ (in $n$ and the bit-length of $c$).*

**Proof.**
1. Substituting $a_k = x_k^s$ ($x_k \ge 0$) and introducing auxiliary variables $y_k \ge 0$ constrained by $y_k^s = \frac{1}{k}\sum_{j=1}^k x_j^s$ ($1 \le k \le n$), the condition $c < d_n(p)$ is equivalent to the existential real polynomial sentence
   $$\exists x_1,\dots,x_n, y_1,\dots,y_n \in \mathbb{R}:\ \bigwedge_{k=1}^n \left(x_k \ge 0 \wedge y_k \ge 0 \wedge k y_k^s = \sum_{j=1}^k x_j^s\right) \wedge \sum_{k=1}^n y_k^r > c \sum_{k=1}^n x_k^r.$$
   This is a formula in $\exists\mathbb{R}$ of degree $r$ in $2n$ variables; its negation ($d_n(p) \le c$) lies in $\forall\mathbb{R}$. Single-exponential decidability follows from Renegar / Basu–Pollack–Roy quantifier elimination over $\mathbb{R}$.
2. By homogeneity, $d_n(p)$ is the maximum of the polynomial $\sum_{k=1}^n y_k^r$ over the compact nonempty semialgebraic set $S_{n,p} = \{(\vec{x}, \vec{y}) \in \mathbb{R}_{\ge 0}^{2n} : \sum_{k=1}^n x_k^r = 1,\ k y_k^s = \sum_{j=1}^k x_j^s\}$. The set $\{t \in \mathbb{R} : t \le d_n(p)\}$ is therefore a nonempty closed bounded semialgebraic subset of $\mathbb{R}$ defined over $\mathbb{Q}$, whose supremum $d_n(p)$ is a boundary point of a $\mathbb{Q}$-semialgebraic set in $\mathbb{R}$, hence a real algebraic number.
3. For $p = 2$, let $C_n \in \mathbb{Q}^{n \times n}$ be the lower-triangular truncated Cesàro matrix with $(C_n)_{kj} = \frac{1}{k}$ for $1 \le j \le k \le n$ and $0$ otherwise. For all $a \in \mathbb{R}^n$, $\|C_n a\|_2^2 = a^T (C_n^T C_n) a$; because $C_n$ has nonnegative entries, by the Perron–Frobenius theorem the maximum of $\|C_n a\|_2^2 / \|a\|_2^2$ over $a \in \mathbb{R}^n \setminus \{0\}$ is attained at a nonnegative eigenvector $a \in \mathbb{R}_{\ge 0}^n \setminus \{0\}$. Hence $d_n(2) = \lambda_{\max}(C_n^T C_n)$, and $d_n(2) \le c$ holds if and only if the symmetric rational matrix $c I_n - C_n^T C_n$ is positive semidefinite. Positive semidefiniteness of a rational symmetric $n \times n$ matrix is decidable in $\mathrm{P}$ (e.g., via fraction-free Bareiss $LDL^T$ / Bunch–Kaufman pivoting or computing the characteristic polynomial and applying Sturm's theorem / Descartes' rule of signs on $(-\infty, 0)$). $\square$

---

### 3.2 Infinite-Dimensional $\ell_p$ Non-Attainment Wall and Exact Witness-Support Threshold

In `arXiv:2612.13332`, Ivan Gadjev establishes the exact second-order asymptotics of $d_n(p)$ for all $1 < p < \infty$:
$$d_n(p) = \left(\frac{p}{p-1}\right)^p - \frac{2\pi^2}{\ln^2 n}\left(\frac{p}{p-1}\right)^{p+1} + o\!\left(\frac{1}{\ln^2 n}\right) \qquad (n \to \infty),$$
together with an explicit almost-extremal sequence attaining this rate.

For $\varepsilon > 0$, define the **minimum witness support dimension**
$$N_p(\varepsilon) := \min\big\{ n \ge 1 : d_n(p) > H_p - \varepsilon \big\},$$
i.e., the smallest finite truncation dimension $n$ for which there exists a witness $a \in \mathbb{R}_{\ge 0}^n$ (equivalently, by density, a rational witness $a \in \mathbb{Q}_{\ge 0}^n$) violating the constant $H_p - \varepsilon$.

**Theorem 3.2 (Unconditional Infinite-Dimensional Non-Attainment Wall and Stretched-Exponential Witness-Support Law, modulo `arXiv:2612.13332`).**
*Fix $1 < p < \infty$.*
1. *(Infinite-dimensional non-attainment vs. finite-support rational witnesses)* *The infinite-dimensional $\ell_p$ sharp-constant equation $\sum_{k=1}^\infty (\frac{1}{k}\sum_{j=1}^k a_j)^p = H_p \sum_{k=1}^\infty a_k^p$ has **no nonzero solution** in $\ell_p(\mathbb{N})$. By contrast, for every $\varepsilon > 0$ and every $n \ge N_p(\varepsilon)$, there exists a finitely supported rational witness $a \in \mathbb{Q}_{\ge 0}^n$ satisfying $\sum_{k=1}^n (\frac{1}{k}\sum_{j=1}^k a_j)^p > (H_p - \varepsilon)\sum_{k=1}^n a_k^p$.*
2. *(Exact log-asymptotic witness-support threshold)* *As $\varepsilon \to 0^+$,*
   $$\ln N_p(\varepsilon) = \pi\sqrt{2}\left(\frac{p}{p-1}\right)^{\frac{p+1}{2}} \varepsilon^{-1/2}\big(1 + o(1)\big),$$
   *equivalently,*
   $$N_p(\varepsilon) = \exp\!\left( \left(\pi\sqrt{2}\left(\frac{p}{p-1}\right)^{\frac{p+1}{2}} + o(1)\right) \varepsilon^{-1/2} \right).$$
   *In particular, for the Hilbert-space case $p = 2$,*
   $$\ln N_2(\varepsilon) = (4\pi + o(1))\,\varepsilon^{-1/2} \qquad (\varepsilon \to 0^+).$$

**Proof.**
1. Non-attainment of $H_p$ on $\ell_p(\mathbb{N}) \setminus \{0\}$ is the classical Hardy–Littlewood–Pólya theorem (equality in Hölder's inequality in the standard proof forces $a_k$ to be identically zero once $\sum a_k^p < \infty$). For any $\varepsilon > 0$ and $n \ge N_p(\varepsilon)$, $d_n(p) \ge d_{N_p(\varepsilon)}(p) > H_p - \varepsilon$ (since $d_n(p)$ is non-decreasing in $n$ by zero-padding). The Rayleigh-type ratio $R_n(a) := \big(\sum_{k=1}^n (\frac{1}{k}\sum_{j=1}^k a_j)^p\big) / \big(\sum_{k=1}^n a_k^p\big)$ is continuous on $\mathbb{R}_{\ge 0}^n \setminus \{0\}$ and achieves a value strictly exceeding $H_p - \varepsilon$; since $\mathbb{Q}_{\ge 0}^n \setminus \{0\}$ is dense in $\mathbb{R}_{\ge 0}^n \setminus \{0\}$, there exists a rational witness $a \in \mathbb{Q}_{\ge 0}^n$ with $R_n(a) > H_p - \varepsilon$.
2. Set $C_p := 2\pi^2 \left(\frac{p}{p-1}\right)^{p+1} > 0$. By Gadjev's theorem (`arXiv:2612.13332`),
   $$H_p - d_n(p) = \frac{C_p}{\ln^2 n}\big(1 + \delta_n\big), \qquad \text{where } \lim_{n \to \infty} \delta_n = 0.$$
   First note that $N_p(\varepsilon) \to \infty$ as $\varepsilon \to 0^+$ (since $d_n(p) < H_p$ for every fixed $n$, by part (1)). By minimality of $N = N_p(\varepsilon)$ (for $\varepsilon$ small enough that $N \ge 2$), we have
   $$d_{N-1}(p) \le H_p - \varepsilon < d_N(p),$$
   which is equivalent to
   $$\frac{C_p}{\ln^2 N}(1 + \delta_N) < \varepsilon \le \frac{C_p}{\ln^2(N-1)}(1 + \delta_{N-1}).$$
   Multiplying through by $\frac{\ln^2 N}{\varepsilon}$ yields
   $$\frac{C_p}{\varepsilon}(1 + \delta_N) < \ln^2 N \le \frac{C_p}{\varepsilon}(1 + \delta_{N-1})\left(\frac{\ln N}{\ln(N-1)}\right)^2.$$
   Since $N \to \infty$ as $\varepsilon \to 0^+$, both $\delta_N \to 0$, $\delta_{N-1} \to 0$, and $\frac{\ln N}{\ln(N-1)} \to 1$. Taking square roots gives
   $$\ln N_p(\varepsilon) = \sqrt{C_p}\,\varepsilon^{-1/2}\big(1 + o(1)\big) = \pi\sqrt{2}\left(\frac{p}{p-1}\right)^{\frac{p+1}{2}} \varepsilon^{-1/2}\big(1 + o(1)\big).$$
   For $p = 2$, $\frac{p}{p-1} = 2$, so $\pi\sqrt{2}\cdot 2^{3/2} = \pi\sqrt{2}\cdot 2\sqrt{2} = 4\pi$. $\square$

**Remark 3.3 (Manin-Hierarchy Rigidity Consequence).**
Even in the Hilbert case $p = 2$, where each finite truncation "$d_n(2) > H_2 - \varepsilon$" is decidable in $\mathrm{P}$ in the dimension $n$ (Theorem 3.1(3)), Theorem 3.2(2) proves that any finite-dimensional rational witness certifying $H_2 - \varepsilon$ requires support dimension at least $\exp\big((4\pi - o(1))\varepsilon^{-1/2}\big)$—super-polynomial in $1/\varepsilon$. Thus finite-truncation semialgebraic witnesses experience a sharp stretched-exponential blow-up approaching the infinite-dimensional non-attainment boundary $H_p$.

---

## Section 4: Real-Rootedness Decidability, Diophantine Trichotomies, and Large-Block Set-Partition Zeros

### 4.1 Polynomial-Time Sturm/Hermite Real-Rootedness Decidability

For $1 \le j \le n$, let $P_{n,j}(x) := \sum_{\pi \in \Pi_n} x^{b_{\ge j}(\pi)} \in \mathbb{Z}[x]$ be the **large-block set-partition polynomial**, where $\Pi_n$ is the set of all set partitions of $\{1,\dots,n\}$ and $b_{\ge j}(\pi)$ is the number of blocks of $\pi$ of size at least $j$.

**Theorem 4.1 (Unconditional Polynomial-Time Real-Rootedness Decidability and Generation of $P_{n,j}(x)$).**
1. *Given an integer polynomial $f(x) = \sum_{k=0}^d c_k x^k \in \mathbb{Z}[x]$ of degree $d \ge 1$ with coefficient bit-length at most $L$, each of the following is computable in deterministic polynomial time $\mathrm{P}$ in $(d, L)$:*
   - *deciding whether $f$ is real-rooted (all complex roots of $f$ lie in $\mathbb{R}$);*
   - *deciding whether $f$ has only simple strictly negative real roots;*
   - *computing the exact number $2 m_{\mathrm{nr}}(f)$ of nonreal complex roots of $f$ (counted with multiplicity).*
2. *For every $1 \le j \le n$, the polynomial $P_{n,j}(x)$ has degree $\lfloor n/j \rfloor$ and satisfies the exact recurrence*
   $$P_{n+1,j}(x) = \sum_{k=0}^{j-2} \binom{n}{k} P_{n-k,j}(x) + x \sum_{k=j-1}^{n} \binom{n}{k} P_{n-k,j}(x) \qquad (n \ge 0,\ P_{0,j}(x) = 1).$$
   *Consequently, $P_{n,j}(x)$ is computable in time $\mathrm{poly}(n)$, and deciding real-rootedness (or counting nonreal roots) of $P_{n,j}(x)$ is in $\mathrm{P}$ (unary in $n$).*

**Proof.**
1. Compute the square-free factorization $f = c \prod_{m=1}^d g_m^m$ over $\mathbb{Z}[x]$ (primitive $g_m \in \mathbb{Z}[x]$) using Yun's algorithm / subresultant polynomial remainder sequences (PRS) in $\mathrm{P}$ in $(d, L)$. For each square-free factor $g = g_m$ of degree $d_0 \ge 1$, form its **Hermite quadratic form** $H_g \in \mathbb{Q}^{d_0 \times d_0}$ with entries $(H_g)_{rs} = s_{r+s}(g) = \sum_{\alpha : g(\alpha)=0} \alpha^{r+s}$ ($0 \le r, s \le d_0 - 1$), computed in $\mathrm{P}$ from the coefficients of $g$ via Newton's power-sum identities. By the Hermite–Jacobi–Sylvester theorem, $\mathrm{rank}(H_g) = d_0$ and the signature $\mathrm{sig}(H_g) = n_+(H_g) - n_-(H_g)$ equals the exact number $r_{\mathbb{R}}(g)$ of distinct real roots of $g$ (equivalently, $r_{\mathbb{R}}(g) = V(-\infty) - V(+\infty)$ via the subresultant Sturm sequence of $(g, g')$, also in $\mathrm{P}$). Hence:
   - $2 m_{\mathrm{nr}}(f) = \sum_{m=1}^d m \big(\deg g_m - r_{\mathbb{R}}(g_m)\big)$ is computable in $\mathrm{P}$;
   - $f$ is real-rooted iff $m_{\mathrm{nr}}(f) = 0$ (equivalently, $H_{g_m} \succ 0$ for every $m$ with $\deg g_m \ge 1$, testable in $\mathrm{P}$ via fraction-free Bareiss leading principal minors);
   - $f$ has only simple strictly negative real roots iff $g_1$ has degree $d$ (i.e., $f$ is square-free), $H_{g_1} \succ 0$, $g_1(0) \neq 0$, and all coefficients of $g_1$ have the same sign (since a real-rooted polynomial has all roots strictly negative iff $g_1(0) \neq 0$ and it has no sign variations, by Descartes' rule of signs / factorization $\prod_{i=1}^d (x + r_i)$ with $r_i > 0$).
2. In a partition $\pi$ of $\{1,\dots,n+1\}$, the block containing $n+1$ consists of $n+1$ together with some $k$-element subset of $\{1,\dots,n\}$ ($0 \le k \le n$), chosen in $\binom{n}{k}$ ways; this block has size $k+1$, so it contributes a factor of $1$ if $k+1 < j$ (i.e., $k \le j-2$) and a factor of $x$ if $k+1 \ge j$ (i.e., $k \ge j-1$). The remaining $n-k$ elements are partitioned independently, giving the stated recurrence. Every coefficient of $P_{n,j}(x)$ is bounded above by the Bell number $B_n \le n^n$ (bit-length $O(n \log n)$), and $\deg P_{n,j} = \lfloor n/j \rfloor \le n$, so evaluating the recurrence for $0, 1, \dots, n$ takes $\mathrm{poly}(n)$ bit operations. Combining with part (1) yields $\mathrm{P}$-decidability in $n$. $\square$

---

### 4.2 Parameterized Real-Rootedness Failure Trichotomy

To situate Theorem 4.1 within the Manin hierarchy, we contrast single-polynomial real-rootedness with parameterized Diophantine families.

**Proposition 4.2 (Unconditional Real-Rootedness Failure Trichotomy).**
*For monic polynomial families $f_{\vec{a}}(x) \in \mathbb{Z}[\vec{a}][x]$:*
1. *(Single instance)* *For fixed $\vec{a} \in \mathbb{Z}^k$, deciding whether $f_{\vec{a}}(x)$ has a nonreal root is in $\mathrm{P}$ (Theorem 4.1).*
2. *(Rational-parameter family)* *Deciding whether $\exists \vec{a} \in \mathbb{Q}^k$ such that $f_{\vec{a}}(x)$ has a nonreal root is **decidable** (in $\exists\mathbb{R}$), because it is equivalent to $\exists \vec{a} \in \mathbb{R}^k$ such that $f_{\vec{a}}(x)$ has a nonreal root. By contrast, deciding whether $\exists \vec{a} \in \mathbb{Q}^k$ such that $f_{\vec{a}}(x)$ has a **multiple root** is **$\Sigma^0_1$-complete**.*
3. *(Integer-parameter family)* *Deciding whether $\exists \vec{a} \in \mathbb{Z}^k$ such that $f_{\vec{a}}(x)$ has a nonreal root is **$\Sigma^0_1$-complete** (and deciding whether $f_{\vec{a}}(x)$ is real-rooted for all $\vec{a} \in \mathbb{Z}^k$ is **$\Pi^0_1$-complete**).*

**Proof.**
1. Immediate from Theorem 4.1.
2. Let $U_{\mathrm{nr}} := \{\vec{a} \in \mathbb{R}^k : f_{\vec{a}}(x) \text{ has a root in } \mathbb{C} \setminus \mathbb{R}\}$. Because $f_{\vec{a}}(x)$ is monic of fixed degree $d$, its roots vary continuously with $\vec{a} \in \mathbb{R}^k$ (Rouché's theorem): if $f_{\vec{a}_0}$ has a nonreal root $\zeta$ with $|\mathrm{Im}\,\zeta| = \delta > 0$, then for all $\vec{a}$ sufficiently close to $\vec{a}_0$, $f_{\vec{a}}$ has a root in the open disk $B(\zeta, \delta/2) \subseteq \mathbb{C} \setminus \mathbb{R}$. Hence $U_{\mathrm{nr}}$ is **open** in $\mathbb{R}^k$. Since $\mathbb{Q}^k$ is dense in $\mathbb{R}^k$, $U_{\mathrm{nr}} \cap \mathbb{Q}^k \neq \emptyset \iff U_{\mathrm{nr}} \neq \emptyset$. Moreover, $U_{\mathrm{nr}} \neq \emptyset$ is equivalent to $\exists \vec{a} \in \mathbb{R}^k, u, v \in \mathbb{R}\ (v \neq 0 \wedge \mathrm{Re}\,f_{\vec{a}}(u+iv) = 0 \wedge \mathrm{Im}\,f_{\vec{a}}(u+iv) = 0)$, which is in $\exists\mathbb{R}$ and hence decidable. For multiple roots over $\mathbb{Q}^k$, given any $P \in \mathbb{Z}[a_1,\dots,a_k]$, the monic quadratic $g_{\vec{a}}(x) := x^2 - P(\vec{a})^2$ has discriminant $4 P(\vec{a})^2$, so $g_{\vec{a}}$ has a multiple root iff $P(\vec{a}) = 0$; by Bhargava–Burungale (`2611.16130`), $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete, hence multiple-root existence over $\mathbb{Q}^k$ is $\Sigma^0_1$-complete.
3. Given any Diophantine polynomial $P \in \mathbb{Z}[a_1,\dots,a_k]$, define the monic quadratic family
   $$f_{\vec{a}}(x) := x^2 + \big(1 - 2 P(\vec{a})^2\big) \in \mathbb{Z}[\vec{a}][x],$$
   whose discriminant is $\Delta(\vec{a}) = 4\big(2 P(\vec{a})^2 - 1\big)$. For every $\vec{a} \in \mathbb{Z}^k$, since $P(\vec{a}) \in \mathbb{Z}$:
   - if $P(\vec{a}) = 0$, then $\Delta(\vec{a}) = -4 < 0$, so $f_{\vec{a}}(x) = x^2 + 1$ has nonreal roots $\pm i$;
   - if $P(\vec{a}) \neq 0$, then $P(\vec{a})^2 \ge 1$, so $\Delta(\vec{a}) \ge 4 > 0$, and $f_{\vec{a}}(x)$ has two distinct real roots.
   Thus $f_{\vec{a}}(x)$ has a nonreal root iff $P(\vec{a}) = 0$. By MRDP, $\exists \vec{a} \in \mathbb{Z}^k\, (f_{\vec{a}} \text{ has a nonreal root})$ is $\Sigma^0_1$-complete (and its complement is $\Pi^0_1$-complete). $\square$

---

### 4.3 Conditional Phase Transition for Large-Block Set-Partition Polynomials

The following theorem is **explicitly conditional** on the unaudited AI-authored manuscript `hexagon:2612.00873` (sponsored by Chengyi Fang, December 2026), which asserts:
- for every fixed $\alpha > 0$, $P_{n,j}(x)$ has only simple negative real roots for all sufficiently large $n$, uniformly over $j \ge n^\alpha$;
- at logarithmic thresholds with nonresonant slopes, $P_{n,j}(x)$ produces strings of simple nonreal roots;
- the maximal failing threshold $j_{\max}(n) := \max\{1 \le j \le n : P_{n,j}(x) \text{ is not real-rooted}\}$ satisfies $j_{\max}(n) \sim \tfrac{1}{2} W(n)^{3/2}$ as $n \to \infty$ (where $W(n)$ is the Lambert $W$-function satisfying $W(n)e^{W(n)} = n$).

**Theorem 4.3 (Conditional on `hexagon:2612.00873`: Exact Sturm/Hermite Phase Transition for $P_{n,j}(x)$).**
*Assume the main theorems of `hexagon:2612.00873`. Let $\mathcal{O}_{\mathrm{RR}}(n,j) \in \{\mathrm{REAL}, \mathrm{NONREAL}\}$ be the polynomial-time Hermite/Sturm real-rootedness oracle of Theorem 4.1 applied to $P_{n,j}(x)$. Then:*
1. *(Super-critical Hermite-positive-definite phase)* *For every fixed $\varepsilon > 0$ and all sufficiently large $n$, whenever $j \ge \big(\tfrac{1}{2} + \varepsilon\big) W(n)^{3/2}$ (and uniformly for every power threshold $j \ge n^\alpha$, $\alpha > 0$), $P_{n,j}(x)$ is square-free with strictly positive coefficients and strictly positive-definite Hermite form $H_{P_{n,j}} \succ 0$, so $\mathcal{O}_{\mathrm{RR}}(n,j) = \mathrm{REAL}$ with Sturm count $V(-\infty) - V(0) = \lfloor n/j \rfloor$.*
2. *(Sub-critical indefinite-Hermite phase)* *Along logarithmic thresholds $j = \lfloor c \ln n \rfloor$ at nonresonant slopes $c$, $P_{n,j}(x)$ possesses strings of simple nonreal roots, so $H_{P_{n,j}}$ is indefinite ($\mathrm{sig}(H_{P_{n,j}}) < \lfloor n/j \rfloor$) and $\mathcal{O}_{\mathrm{RR}}(n,j) = \mathrm{NONREAL}$ is certified in $\mathrm{poly}(n)$ time.*
3. *(Computable phase-transition frontier)* *For each $n$, $j_{\max}(n)$ is computable in $\mathrm{poly}(n)$ time by evaluating $\mathcal{O}_{\mathrm{RR}}(n, j)$ for $1 \le j \le n$, and satisfies*
   $$j_{\max}(n) = \left(\frac{1}{2} + o(1)\right) W(n)^{3/2} = \left(\frac{1}{2} + o(1)\right) (\ln n)^{3/2} \qquad (n \to \infty).$$

**Proof (Conditional on `hexagon:2612.00873`).**
1. By `hexagon:2612.00873`, $j_{\max}(n) = (\frac{1}{2} + o(1)) W(n)^{3/2}$, so for fixed $\varepsilon > 0$ and all sufficiently large $n$, every $j \ge (\frac{1}{2} + \varepsilon) W(n)^{3/2}$ exceeds $j_{\max}(n)$, meaning $P_{n,j}(x)$ is real-rooted (and uniformly simple-negative real-rooted for $j \ge n^\alpha$). Since $P_{n,j}(x)$ has strictly positive coefficients (for $1 \le j \le n$, every number of large blocks from $0$ to $\lfloor n/j \rfloor$ is realized by at least one partition of $[n]$), its real roots are all strictly negative; by Theorem 4.1(1), its square-free Hermite form is strictly positive definite and the Sturm count $V(-\infty) - V(0)$ equals the number of distinct roots ($\lfloor n/j \rfloor$ whenever simple).
2. Directly from the nonresonant logarithmic-threshold nonreal-zero theorem of `hexagon:2612.00873` together with the Hermite–Jacobi–Sylvester signature identity $\mathrm{sig}(H_g) = r_{\mathbb{R}}(g) < \deg(g)$ of Theorem 4.1(1).
3. By Theorem 4.1(2), running $\mathcal{O}_{\mathrm{RR}}(n, j)$ for all $1 \le j \le n$ takes $n \cdot \mathrm{poly}(n) = \mathrm{poly}(n)$ time, computing $j_{\max}(n)$ exactly. The asymptotic $j_{\max}(n) \sim \tfrac{1}{2} W(n)^{3/2}$ is the main threshold theorem of `hexagon:2612.00873`, and the equivalence $W(n) = \ln n - \ln\ln n + o(1) = (1+o(1))\ln n$ yields $W(n)^{3/2} = (1+o(1))(\ln n)^{3/2}$. $\square$

---

## Open Questions

1. **Field-extension-only version of $\mathrm{UWR}(K)$**: In Theorem 1.2, we used square-zero commutative $K$-algebras $A_V = K \oplus V$ to reduce $\mathrm{UWR}(K)$ to $\mathrm{B}(K)$ in $\mathrm{ZF}$. Does the restricted assertion *"every field extension $L/K$ has a $K$-basis"* (for a fixed field $K$) already imply $\mathrm{AC}$ in $\mathrm{ZF}$, or is it strictly weaker than $\mathrm{B}(K)$?
2. **Effective / computable Ramsey subcubes for $\Sigma^1_1$ Manin systems**: Theorem 2.2 yields an Ellentuck subcube $[a, C']$ on which a $\Sigma^1_1$-complete shift-polynomial system stabilizes and admits a classically continuous witness functional. What is the minimal hyperarithmetical / Turing degree of such a stabilizing subcube $C'$ for a lightface $\Sigma^1_1$-complete system $\mathcal{P}_U$?
3. **Bit-complexity of rational Hardy witnesses**: Theorem 3.2 determines the exact support dimension $N_p(\varepsilon) = \exp\big((\pi\sqrt{2}(p/(p-1))^{(p+1)/2} + o(1))\varepsilon^{-1/2}\big)$ for $\varepsilon$-extremal rational witnesses. What is the minimal height (bit-length of numerators and denominators) of a rational witness $a \in \mathbb{Q}_{\ge 0}^{N_p(\varepsilon)}$ certifying $d_n(p) > H_p - \varepsilon$?
4. **Independent audit of `hexagon:2612.00873`**: Providing a human-verified or formally checked proof of the $j_{\max}(n) \sim \tfrac{1}{2}W(n)^{3/2}$ threshold for $P_{n,j}(x)$ would upgrade Theorem 4.3 from conditional to unconditional.

---

## References and Credits

- **Zihao Guo**, *"Bases over a fixed field and the axiom of choice"*, `arXiv:2612.11596` (December 7, 2026).
- **Sławomir Kusiński**, *"Functions with the Baire property on Ellentuck cubes"*, `arXiv:2612.13318` (December 8, 2026).
- **Ivan Gadjev**, *"Exact Asymptotics and Extremal Sequence for Hardy's Inequality in $\ell_p$"*, `arXiv:2612.13332` (December 8, 2026).
- **Chengyi Fang** (sponsor; AI-authored, unaudited), *"Real and nonreal zeros of large-block set-partition polynomials at growing thresholds"*, `hexagon:2612.00873v1` (December 9, 2026).
- **Manjul Bhargava and Ashay Burungale**, $\mathbb{Z}$ Diophantine in $\mathbb{Q}$ (`2611.16130`) and totally real number fields (`2612.08971`) — used as background results.
- Classical foundations: E. Ellentuck (1974), J. Silver (1970), O. Nikodym (1925), Jankov–von Neumann uniformization, Hardy–Littlewood–Pólya (1934), Matiyasevich–Robinson–Davis–Putnam (MRDP), Hermite–Jacobi–Sylvester / Sturm theory.
