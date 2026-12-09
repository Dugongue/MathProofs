# The Max-Times Semiring, the Boolean-Natural Semiring, and the Rank-$3$ Matroid Concurrence Wall

This note establishes three results extending the decidability frontier for semirings and incidence geometry:

1. **Decidability of the max-times semiring $(\mathbb{N}, \max, \cdot)$** (completely resolving Open Problem 10(b) of Paper 6): positive-existential solvability of polynomial systems over $(\mathbb{N}, \max, \cdot)$ with arbitrary constants in $\mathbb{N}$ is **decidable** and **$\mathrm{NP}$-hard** (already with constants $\{0, 1\}$). The same proof decides $(\mathbb{Q}_{\ge 0}, \max, \cdot)$ and $(\mathbb{Z}_{\ge 1} \cup \{\infty\}, \min, \cdot)$.
2. **Sharp singleton reduction for the Boolean-natural semiring $\mathbb{B}[\mathbb{N}]$** (Open Problem 10(a) of Paper 6): initial intervals, $\max$-arithmetic, and all congruence predicates $X \subseteq d\mathbb{N} + r$ are positive-existentially definable in $\mathbb{B}[\mathbb{N}]$; positive-existential definability of $\mathrm{Sing} = \{\{n\} : n \in \mathbb{N}\}$ is equivalent to definability of any unbounded subset of $\mathrm{Sing}$ and to definability of $\min(X) \ge \max(Y)$, and implies $\Sigma^0_1$-completeness of $\mathbb{B}[\mathbb{N}]$ via a unit-free window proof. Enriching $\mathbb{B}[\mathbb{N}]$ with the Frobenius doubling endomorphism $\sigma(S) = \{2s : s \in S\}$ is $\Sigma^0_1$-complete. Moreover, $\mathbb{B}[\mathbb{N}]$ admits no non-trivial polymorphisms fixing $0, 1, \{1\}$.
3. **The Sparse-Flat Law and Complete Degree Spectrum for Rank-$3$ Simple Matroid Representability:** every rank-$3$ simple matroid $M$ with point-degree $\Delta(M) \le 2$ (at most two non-trivial lines through each element) is representable over every infinite field $K$ (in every characteristic, including characteristic $2$), whereas the dual configuration $T_F$ of Theorem `E:t:three` has no forced accidental collinearities and is therefore a rank-$3$ simple matroid with $\Delta(T_F) = 3$ and line sizes in $\{3, \dots, 7\}$, yielding $\mathrm{Rep}_3^{\Delta=3, \lambda \le 7}(K) \equiv_{\mathrm{m}} \mathrm{Rep}_3(K) \equiv_{\mathrm{m}} \mathrm{H10}(K)$ uniformly over all infinite fields $K$, together with the full degree spectrum of Section `s:fields`.

---

## Part I. Decidability of the Max-Times Semiring $(\mathbb{N}, \max, \cdot)$

Throughout this section, $\mathbb{N} = \mathbb{Z}_{\ge 0}$, and $(\mathbb{N}, \max, \cdot)$ denotes the commutative selective semiring with addition $\max$ (additive identity $0$) and ordinary integer multiplication $\cdot$ (multiplicative identity $1$). A *system* over $(\mathbb{N}, \max, \cdot)$ is a finite conjunction of polynomial equations
$$
\max_{k \in I_i} \left( c_{i,k} \prod_{j=1}^n x_j^{a_{i,k,j}} \right) = \max_{\ell \in J_i} \left( d_{i,\ell} \prod_{j=1}^n x_j^{b_{i,\ell,j}} \right) \qquad (i = 1, \dots, m)
$$
with exponents $a_{i,k,j}, b_{i,\ell,j} \in \mathbb{N}$ and constants $c_{i,k}, d_{i,\ell} \in \mathbb{N}$, to be solved in $x_1, \dots, x_n \in \mathbb{N}$.

### Theorem 1.1 (`PROVED`)
Solvability of polynomial systems over $(\mathbb{N}, \max, \cdot)$ with constants in $\mathbb{N}$ is **decidable**, and **$\mathrm{NP}$-hard** already with constants $\{0, 1\}$.

### Theorem 1.2 (`PROVED`)
Solvability of polynomial systems over $(\mathbb{Q}_{\ge 0}, \max, \cdot)$ (with constants in $\mathbb{Q}_{\ge 0}$) and over $(\mathbb{Z}_{\ge 1} \cup \{\infty\}, \min, \cdot)$ (with constants in $\mathbb{Z}_{\ge 1} \cup \{\infty\}$) is **decidable** and **$\mathrm{NP}$-hard**.

### Proof of Theorems 1.1 and 1.2

#### Step 1: $\mathrm{NP}$-hardness with constants $\{0, 1\}$.
We reduce 3-SAT. For each Boolean variable $v_j$, introduce unknowns $x_j, \bar{x}_j$ and equations
$$
x_j \cdot \bar{x}_j = 0, \qquad \max(x_j, \bar{x}_j) = 1.
$$
In $(\mathbb{N}, \max, \cdot)$ (or $(\mathbb{Q}_{\ge 0}, \max, \cdot)$), the first equation forces $x_j = 0$ or $\bar{x}_j = 0$, and the second then forces the other to equal $1$, so $\{x_j, \bar{x}_j\} = \{0, 1\}$. Each 3-SAT clause $(\ell_1 \vee \ell_2 \vee \ell_3)$ is encoded by $\max(\ell_1, \ell_2, \ell_3) = 1$. Thus solvability is $\mathrm{NP}$-hard with constants $\{0, 1\}$. (For $(\mathbb{Z}_{\ge 1} \cup \{\infty\}, \min, \cdot)$, encode $x_j \in \{1, \infty\}$ via $x_j \cdot \bar{x}_j = \infty$ and $\min(x_j, \bar{x}_j) = 1$, and clauses by $\min(\ell_1, \ell_2, \ell_3) = 1$.)

#### Step 2: Reduction to Partially-Integral Mixed Monomial Systems.
Given a system over $(\mathbb{N}, \max, \cdot)$, branch over all $2^n$ subsets $Z \subseteq \{1, \dots, n\}$ specifying which unknowns satisfy $x_j = 0$. Substitute $x_j = 0$ for $j \in Z$ and delete every monomial containing $x_j$ ($j \in Z$) or having coefficient $0$. If an equation has one empty side ($0$) and one nonempty side (strictly positive on $\mathbb{Z}_{\ge 1}$), reject the branch; if both sides are empty, drop the equation.

For each remaining equation $i = 1, \dots, m$, branch over all pairs $(k_i, \ell_i) \in I_i \times J_i$ specifying which monomial achieves the maximum on the left-hand side and on the right-hand side. On the branch $(k_i, \ell_i)$, equation $i$ is equivalent over $\mathbb{Z}_{\ge 1}$ to one monomial equality
$$
\prod_{j=1}^n x_j^{a_{i,k_i,j} - b_{i,\ell_i,j}} = \frac{d_{i,\ell_i}}{c_{i,k_i}}
$$
together with the monomial inequalities
$$
\prod_{j=1}^n x_j^{a_{i,k,j} - a_{i,k_i,j}} \le \frac{c_{i,k_i}}{c_{i,k}} \ (k \in I_i), \qquad \prod_{j=1}^n x_j^{b_{i,\ell,j} - b_{i,\ell_i,j}} \le \frac{d_{i,\ell_i}}{d_{i,\ell}} \ (\ell \in J_i).
$$
Thus it suffices to decide solvability of a **Partially-Integral Mixed Monomial System (PIMMS)** $\mathcal{S} = (A, B, \mathbf{r}, \mathbf{u}, J)$, where:
- $A = (\alpha_{i,j}) \in \mathbb{Z}^{m_1 \times n}$, $B = (\beta_{s,j}) \in \mathbb{Z}^{m_2 \times n}$;
- $\mathbf{r} = (r_1, \dots, r_{m_1}) \in \mathbb{Q}_{>0}^{m_1}$, $\mathbf{u} = (u_1, \dots, u_{m_2}) \in \mathbb{Q}_{>0}^{m_2}$;
- $J \subseteq \{1, \dots, n\}$ is the set of *rational* variables and $I := \{1, \dots, n\} \setminus J$ is the set of *integral* variables;

and we ask whether there exists $\mathbf{x} = (x_1, \dots, x_n) \in \mathbb{Q}_{>0}^n$ such that:
$$
x_j \in \mathbb{Z}_{\ge 1} \ (\forall j \in I), \qquad \prod_{j=1}^n x_j^{\alpha_{i,j}} = r_i \ (1 \le i \le m_1), \qquad \prod_{j=1}^n x_j^{\beta_{s,j}} \le u_s \ (1 \le s \le m_2).
$$
The original $(\mathbb{N}, \max, \cdot)$ branch is the case $J = \emptyset$; the $(\mathbb{Q}_{\ge 0}, \max, \cdot)$ branch is the case $I = \emptyset$.

Write $\mathbf{c} := (\log r_1, \dots, \log r_{m_1})^{\mathsf{T}} \in \mathbb{R}^{m_1}$, $\mathbf{d} := (\log u_1, \dots, \log u_{m_2})^{\mathsf{T}} \in \mathbb{R}^{m_2}$, and associate to $\mathcal{S}$ its real logarithmic polyhedron and recession cone:
$$
Q(\mathcal{S}) := \{ \mathbf{y} \in \mathbb{R}^n : y_j \ge 0 \ (\forall j \in I),\ A \mathbf{y} = \mathbf{c},\ B \mathbf{y} \le \mathbf{d} \},
$$
$$
\mathcal{R}(\mathcal{S}) := \{ \mathbf{w} \in \mathbb{R}^n : w_j \ge 0 \ (\forall j \in I),\ A \mathbf{w} = \mathbf{0},\ B \mathbf{w} \le \mathbf{0} \}.
$$

#### Step 3: Exact rational decidability of $Q(\mathcal{S}) \neq \emptyset$ and implicit equalities.
Although $\mathbf{c}$ and $\mathbf{d}$ involve logarithms of positive rationals, $A$ and $B$ are integer matrices. Define the dual rational polyhedral cone
$$
\mathcal{D}(\mathcal{S}) := \left\{ (\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathbb{R}^{m_1} \times \mathbb{R}_{\ge 0}^{m_2} : (A^{\mathsf{T}}\boldsymbol{\lambda} + B^{\mathsf{T}}\boldsymbol{\mu})_j = 0 \ (\forall j \in J),\ (A^{\mathsf{T}}\boldsymbol{\lambda} + B^{\mathsf{T}}\boldsymbol{\mu})_j \ge 0 \ (\forall j \in I) \right\}.
$$
Since $A, B$ have integer entries, $\mathcal{D}(\mathcal{S})$ is finitely generated by an effectively computable finite set $\mathcal{E} \subseteq \mathbb{Z}^{m_1} \times \mathbb{Z}_{\ge 0}^{m_2}$ of integer extreme rays (e.g., via Fourier–Motzkin or double description over $\mathbb{Q}$). For any integer pair $(\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathcal{E}$,
$$
\boldsymbol{\lambda}^{\mathsf{T}} \mathbf{c} + \boldsymbol{\mu}^{\mathsf{T}} \mathbf{d} \lesseqgtr 0 \iff \prod_{i=1}^{m_1} r_i^{\lambda_i} \prod_{s=1}^{m_2} u_s^{\mu_s} \lesseqgtr 1,
$$
which is decided by **exact rational arithmetic** (no floating-point approximation and no linear-forms-in-logarithms bounds are needed).

- **Feasibility:** By Farkas' Lemma, $Q(\mathcal{S}) = \emptyset$ if and only if there exists $(\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathcal{D}(\mathcal{S})$ with $\boldsymbol{\lambda}^{\mathsf{T}} \mathbf{c} + \boldsymbol{\mu}^{\mathsf{T}} \mathbf{d} < 0$, which holds if and only if some generator $(\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathcal{E}$ satisfies $\prod_i r_i^{\lambda_i} \prod_s u_s^{\mu_s} < 1$.
- **Implicit equalities:** Suppose $Q(\mathcal{S}) \neq \emptyset$. Then $\boldsymbol{\lambda}^{\mathsf{T}} \mathbf{c} + \boldsymbol{\mu}^{\mathsf{T}} \mathbf{d} \ge 0$ for every $(\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathcal{D}(\mathcal{S})$, so a nonnegative linear combination of generators in $\mathcal{E}$ achieves value $0$ if and only if every generator in the combination achieves value $0$. By LP duality (complementary slackness / Farkas' Lemma):
  1. An inequality $(B\mathbf{y})_s \le d_s$ holds with equality on all of $Q(\mathcal{S})$ if and only if some $(\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathcal{E}$ has $\mu_s > 0$ and $\prod_i r_i^{\lambda_i} \prod_t u_t^{\mu_t} = 1$.
  2. For $j \in I$, the bound $y_j \ge 0$ holds with equality on all of $Q(\mathcal{S})$ if and only if some $(\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathcal{E}$ has $(A^{\mathsf{T}}\boldsymbol{\lambda} + B^{\mathsf{T}}\boldsymbol{\mu})_j > 0$ and $\prod_i r_i^{\lambda_i} \prod_t u_t^{\mu_t} = 1$.

If $Q(\mathcal{S}) = \emptyset$, then $\mathcal{S}$ has no solution (since $\log \mathbf{x} \in Q(\mathcal{S})$ for every solution $\mathbf{x}$). Otherwise, for every implicit equality $(B\mathbf{y})_s = d_s$, injectivity of $\log$ forces $\prod_j x_j^{\beta_{s,j}} = u_s$ in every solution $\mathbf{x}$ of $\mathcal{S}$, so we move row $s$ from $B$ to $A$; for every $j \in I$ with $y_j = 0$ on $Q(\mathcal{S})$, every solution has $x_j = 1$, so we substitute $x_j = 1$ and eliminate variable $j$. Repeating until no implicit equalities remain, we obtain an equivalent PIMMS whose polyhedron $Q(\mathcal{S})$ has a **relative interior point** $\mathbf{y}^\circ \in Q(\mathcal{S})$ satisfying
$$
A \mathbf{y}^\circ = \mathbf{c}, \qquad B \mathbf{y}^\circ < \mathbf{d} \ (\text{strictly in every coordinate}), \qquad y_j^\circ > 0 \ (\forall j \in I).
$$

#### Step 4: Base Case ($I = \emptyset$, Pure Rational MMS).
Suppose $I = \emptyset$, so all variables range over $\mathbb{Q}_{>0}$, and all implicit equalities have been absorbed into $A$ (so $Q(\mathcal{S})$ has a relative interior point $\mathbf{y}^\circ$ with $A\mathbf{y}^\circ = \mathbf{c}$ and $B\mathbf{y}^\circ < \mathbf{d}$). Let $P_0$ be the finite set of primes dividing the numerator or denominator of at least one $r_i$.

**Claim 1.3 (Pure Rational MMS Criterion).** *Under these hypotheses, $\mathcal{S}$ has a solution in $\mathbb{Q}_{>0}^n$ if and only if for every prime $p \in P_0$, the integer linear system $A \mathbf{v}_p = \mathbf{v}_p(\mathbf{r})$ has a solution $\mathbf{v}_p \in \mathbb{Z}^n$ (where $\mathbf{v}_p(\mathbf{r}) = (v_p(r_1), \dots, v_p(r_{m_1}))^{\mathsf{T}}$).*

*Proof.* ($\Rightarrow$) Take $\mathbf{v}_p = \mathbf{v}_p(\mathbf{x}) \in \mathbb{Z}^n$ for any solution $\mathbf{x} \in \mathbb{Q}_{>0}^n$.

($\Leftarrow$) Suppose $\mathbf{v}_p \in \mathbb{Z}^n$ satisfies $A \mathbf{v}_p = \mathbf{v}_p(\mathbf{r})$ for each $p \in P_0$, and set $x_j^{(0)} := \prod_{p \in P_0} p^{v_{p,j}} \in \mathbb{Q}_{>0}$. Then $\prod_j (x_j^{(0)})^{\alpha_{i,j}} = r_i$ for all $i$, so $A \log \mathbf{x}^{(0)} = \mathbf{c} = A \mathbf{y}^\circ$. Hence $\mathbf{u} := \mathbf{y}^\circ - \log \mathbf{x}^{(0)} \in \ker_{\mathbb{R}}(A)$. Since $A$ is an integer matrix, $\ker_{\mathbb{R}}(A)$ has a basis of integer vectors $\mathbf{e}_1, \dots, \mathbf{e}_k \in \ker(A) \cap \mathbb{Z}^n$. Write $\mathbf{u} = \sum_{\ell=1}^k \lambda_\ell \mathbf{e}_\ell$ with $\lambda_\ell \in \mathbb{R}$. Because $\log(\mathbb{Q}_{>0})$ is dense in $\mathbb{R}$ (for instance, $\mathbb{Z}\log 2 + \mathbb{Z}\log 3$ is dense since $\log 2 / \log 3 \notin \mathbb{Q}$), for any $\varepsilon > 0$ we can choose $q_1, \dots, q_k \in \mathbb{Q}_{>0}$ with $|\log q_\ell - \lambda_\ell| < \varepsilon$. Define
$$
x_j := x_j^{(0)} \prod_{\ell=1}^k q_\ell^{e_{\ell, j}} \in \mathbb{Q}_{>0} \qquad (1 \le j \le n).
$$
Then for every $i$, $\prod_j x_j^{\alpha_{i,j}} = r_i \prod_\ell q_\ell^{(A \mathbf{e}_\ell)_i} = r_i$, and $\log \mathbf{x} = \log \mathbf{x}^{(0)} + \sum_\ell (\log q_\ell)\mathbf{e}_\ell$ is arbitrarily close to $\mathbf{y}^\circ$. Since $B \mathbf{y}^\circ < \mathbf{d}$ strictly, choosing $\varepsilon > 0$ sufficiently small yields $B \log \mathbf{x} < \mathbf{d}$, i.e., $\mathbf{x}$ solves $\mathcal{S}$. $\square$

Checking $A \mathbf{v}_p = \mathbf{v}_p(\mathbf{r})$ over $\mathbb{Z}^n$ for each $p \in P_0$ is decidable in polynomial time via Smith Normal Form. This already proves decidability of $(\mathbb{Q}_{\ge 0}, \max, \cdot)$ in Theorem 1.2!

#### Step 5: Recursive Reduction on $(m_2, |I|)$ for General PIMMS.
Assume now that $I \neq \emptyset$ and Step 3 has already confirmed $Q(\mathcal{S}) \neq \emptyset$ and eliminated all implicit equalities. Compute a finite set of integer generators $\mathbf{g}_1, \dots, \mathbf{g}_t \in \mathcal{R}(\mathcal{S}) \cap \mathbb{Z}^n$ of the rational polyhedral cone $\mathcal{R}(\mathcal{S})$, and let $\mathbf{w}^* := \sum_{\nu=1}^t \mathbf{g}_\nu \in \mathcal{R}(\mathcal{S}) \cap \mathbb{Z}^n$. Note that $\mathbf{w}^*$ maximizes both the set $S_-(\mathbf{w}) := \{s : (B\mathbf{w})_s < 0\}$ and the set $I_+(\mathbf{w}) := \{j \in I : w_j > 0\}$ over all $\mathbf{w} \in \mathcal{R}(\mathcal{S})$.

We distinguish three exhaustive cases:

- **Case A: $S_-(\mathbf{w}^*) \neq \emptyset$.**
  Let $S_0 := \{1, \dots, m_2\} \setminus S_-(\mathbf{w}^*)$, and let $\mathcal{S}'$ be the PIMMS obtained from $\mathcal{S}$ by deleting all inequalities $s \in S_-(\mathbf{w}^*)$.
  *Claim:* $\mathcal{S}$ has a solution if and only if $\mathcal{S}'$ has a solution.
  *Proof:* ($\Rightarrow$) Immediate. ($\Leftarrow$) Let $\mathbf{x}^{(0)}$ solve $\mathcal{S}'$ (with $x_j^{(0)} \in \mathbb{Z}_{\ge 1}$ for $j \in I$ and $x_j^{(0)} \in \mathbb{Q}_{>0}$ for $j \in J$). Since $(B\mathbf{w}^*)_s \le -1$ for every $s \in S_-(\mathbf{w}^*)$, choose a prime $q$ large enough that
  $$
  \left(\prod_{j=1}^n (x_j^{(0)})^{\beta_{s,j}}\right) q^{(B\mathbf{w}^*)_s} \le u_s \qquad (\forall s \in S_-(\mathbf{w}^*)),
  $$
  and set $x_j := x_j^{(0)} \cdot q^{w_j^*}$. Because $w_j^* \ge 0$ for all $j \in I$, we have $x_j \in \mathbb{Z}_{\ge 1}$ for $j \in I$ and $x_j \in \mathbb{Q}_{>0}$ for $j \in J$. Moreover, $A \mathbf{w}^* = \mathbf{0}$ preserves all equalities, $(B\mathbf{w}^*)_s = 0$ preserves all inequalities $s \in S_0$, and the choice of $q$ satisfies all inequalities $s \in S_-(\mathbf{w}^*)$. $\square$

  In Case A, $m_2$ strictly decreases; recurse on $\mathcal{S}'$.

- **Case B: $S_-(\mathbf{w}^*) = \emptyset$ and $I_+(\mathbf{w}^*) \neq \emptyset$.**
  Here $A \mathbf{w}^* = \mathbf{0}$, $B \mathbf{w}^* = \mathbf{0}$, $w_j^* \ge 0$ for all $j \in I$, and $w_j^* \ge 1$ for all $j \in J_{\mathrm{new}} := I_+(\mathbf{w}^*)$. Let $\mathcal{S}'$ be obtained from $\mathcal{S}$ by moving $J_{\mathrm{new}}$ from $I$ into $J$ (replacing $J$ by $J \cup J_{\mathrm{new}}$).
  *Claim:* $\mathcal{S}$ has a solution if and only if $\mathcal{S}'$ has a solution.
  *Proof:* ($\Rightarrow$) Immediate. ($\Leftarrow$) Let $\mathbf{x}$ solve $\mathcal{S}'$, so $x_j \in \mathbb{Z}_{\ge 1}$ for $j \in I \setminus J_{\mathrm{new}}$ and $x_j \in \mathbb{Q}_{>0}$ for $j \in J \cup J_{\mathrm{new}}$. Let $M \in \mathbb{Z}_{\ge 1}$ be a common multiple of the denominators of $x_j$ for $j \in J_{\mathrm{new}}$, and define $x_j' := x_j \cdot M^{w_j^*}$. For $j \in I \setminus J_{\mathrm{new}}$, $w_j^* = 0$ so $x_j' = x_j \in \mathbb{Z}_{\ge 1}$; for $j \in J_{\mathrm{new}}$, $w_j^* \ge 1$ so $x_j' \in \mathbb{Z}_{\ge 1}$; for $j \in J$, $x_j' \in \mathbb{Q}_{>0}$. Since $A \mathbf{w}^* = \mathbf{0}$ and $B \mathbf{w}^* = \mathbf{0}$, $\mathbf{x}'$ satisfies all equalities and inequalities of $\mathcal{S}$. $\square$

  In Case B, $|I|$ strictly decreases; recurse on $\mathcal{S}'$.

- **Case C: $S_-(\mathbf{w}^*) = \emptyset$ and $I_+(\mathbf{w}^*) = \emptyset$.**
  Then every $\mathbf{w} \in \mathcal{R}(\mathcal{S})$ satisfies $w_j = 0$ for all $j \in I$. Consequently, for each $j \in I$, the coordinate $y_j$ is bounded above on $Q(\mathcal{S})$. By LP duality, the rational system
  $$
  (A^{\mathsf{T}}\boldsymbol{\lambda} + B^{\mathsf{T}}\boldsymbol{\mu})_k = 0 \ (\forall k \in J), \quad (A^{\mathsf{T}}\boldsymbol{\lambda} + B^{\mathsf{T}}\boldsymbol{\mu})_k \ge \delta_{k,j} \ (\forall k \in I), \quad \boldsymbol{\mu} \ge \mathbf{0}
  $$
  has a rational solution $(\boldsymbol{\lambda}, \boldsymbol{\mu}) \in \mathbb{Q}^{m_1} \times \mathbb{Q}_{\ge 0}^{m_2}$ (computable by rational LP). Clearing denominators produces $N \in \mathbb{Z}_{\ge 1}$ and integer $(\tilde{\boldsymbol{\lambda}}, \tilde{\boldsymbol{\mu}}) \in \mathbb{Z}^{m_1} \times \mathbb{Z}_{\ge 0}^{m_2}$ such that every $\mathbf{y} \in Q(\mathcal{S})$ satisfies $N y_j \le \tilde{\boldsymbol{\lambda}}^{\mathsf{T}} \mathbf{c} + \tilde{\boldsymbol{\mu}}^{\mathsf{T}} \mathbf{d}$, hence every solution $\mathbf{x}$ of $\mathcal{S}$ satisfies the explicit exact rational bound
  $$
  1 \le x_j \le \left\lfloor \left(\prod_{i=1}^{m_1} r_i^{\tilde{\lambda}_i} \prod_{s=1}^{m_2} u_s^{\tilde{\mu}_s}\right)^{1/N} \right\rfloor =: M_j \qquad (\forall j \in I).
  $$
  Branch over all finitely many integer tuples $(x_j)_{j \in I} \in \prod_{j \in I} \{1, \dots, M_j\}$, substitute them into $\mathcal{S}$ (updating $\mathbf{r}$ and $\mathbf{u}$), and apply Step 3 + Step 4 to the resulting $I = \emptyset$ system.

#### Step 6: Termination and the $(\mathbb{Z}_{\ge 1} \cup \{\infty\}, \min, \cdot)$ case.
Each recursive call in Step 3 or Step 5 strictly decreases the nonnegative integer $m_2 + |I|$, and Case C branches finitely many times directly into the Base Case $I = \emptyset$. Hence the procedure always terminates and is sound and complete. For $(\mathbb{Z}_{\ge 1} \cup \{\infty\}, \min, \cdot)$, guess which variables equal $\infty$, drop $\infty$-terms from $\min$, and run the exact same algorithm with all inequalities reversed (replacing $B\mathbf{y} \le \mathbf{d}$ by $(-B)\mathbf{y} \le (-\mathbf{d})$). $\blacksquare$

### Remark 1.4 (`OPEN`)
In Case C, the dual bound $M_j$ can be doubly exponential in the bit-length of the input (note that repeated squaring $x_0 = 2, x_k = x_{k-1}^2$ already forces $x_n = 2^{2^n}$, though its prime-factorization representation is polynomial). Whether solvability over $(\mathbb{N}, \max, \cdot)$ lies in $\mathrm{NP}$ (or $\mathrm{PSPACE}$) remains open.

---

## Part II. The Boolean-Natural Semiring $\mathbb{B}[\mathbb{N}]$

Let $\mathbb{B}[\mathbb{N}]$ be the semiring of finite subsets of $\mathbb{N} = \mathbb{Z}_{\ge 0}$ under union ($+$) and Minkowski sum ($\cdot$), with constants $0 = \emptyset$, $1 = \{0\}$, and $t = \{1\}$. Write $X \le Y$ for $X + Y = Y$ (i.e., $X \subseteq Y$). For nonempty $X \in \mathbb{B}[\mathbb{N}]$, write $\min(X), \max(X) \in \mathbb{N}$ and $\mathrm{diam}(X) := \max(X) - \min(X) \in \mathbb{N}$. Note that for all nonempty $X, Y \in \mathbb{B}[\mathbb{N}]$,
$$
\min(X \cdot Y) = \min(X) + \min(Y), \qquad \max(X \cdot Y) = \max(X) + \max(Y), \qquad \mathrm{diam}(X \cdot Y) = \mathrm{diam}(X) + \mathrm{diam}(Y).
$$
Let $\mathrm{Sing} := \{\{n\} : n \in \mathbb{N}\}$ be the set of singletons (monomials $t^n$). Unlike $\mathbb{B}[\mathbb{Z}]$ (where $XY = 1$ defines $\mathrm{Sing}$), the only unit of $\mathbb{B}[\mathbb{N}]$ is $1 = \{0\}$.

### Theorem 2.1 (Definable Arithmetic in $\mathbb{B}[\mathbb{N}]$, `PROVED`)
In $(\mathbb{B}[\mathbb{N}], +, \cdot, 0, 1, t)$, the following are positive-existentially definable:
1. **Initial intervals** $\mathcal{I}_0 := \{\{0, 1, \dots, n\} : n \in \mathbb{N}\}$, via
   $$
   \mathrm{Int}(I) \iff 1 \le I \ \land \ I \le 1 + I \cdot t.
   $$
2. **The maximum-interval map** $X \mapsto \{0, 1, \dots, \max(X)\}$ on nonempty sets, via
   $$
   \mathrm{MaxInt}(X, I) \iff \mathrm{Int}(I) \ \land \ X \le I \ \land \ I(1 + t) = I + X t.
   $$
3. **Congruence subsets** $X \subseteq d\mathbb{N} + r$ for every fixed $d \ge 1$ and $0 \le r < d$, via
   $$
   \exists E \ \big(1 \le E \ \land \ E \le 1 + E \cdot t^d \ \land \ X \le t^r \cdot E\big).
   $$
4. **$\mathrm{NP}$-hardness:** Solvability of polynomial systems over $\mathbb{B}[\mathbb{N}]$ is $\mathrm{NP}$-hard already with constants $\{0, 1\}$.

#### Proof
1. If $1 \le I \le 1 + I \cdot t$, then $0 \in I$, and every $k \in I$ satisfies $k = 0$ or $k - 1 \in I$. By induction on $k$, $k \in I$ implies $\{0, 1, \dots, k\} \subseteq I$. Since $I$ is finite and nonempty, $I = \{0, 1, \dots, \max(I)\}$. Conversely, every $\{0, \dots, n\}$ satisfies both inequalities.
2. Suppose $\mathrm{Int}(I)$ holds, so $I = \{0, \dots, a\}$. Then $X \le I$ gives $X \subseteq \{0, \dots, a\}$, and $I(1+t) = I + Xt$ reads $\{0, \dots, a+1\} = \{0, \dots, a\} \cup (X + 1)$. Since $a + 1 \notin \{0, \dots, a\}$, this holds if and only if $a + 1 \in X + 1$, i.e., $a \in X$, which together with $X \subseteq \{0, \dots, a\}$ means $X \neq \emptyset$ and $\max(X) = a$.
3. If $1 \le E \le 1 + E \cdot t^d$, then $0 \in E$, and every $k \in E$ satisfies $k = 0$ or $k - d \in E$. By induction on $k$, $E \subseteq d\mathbb{N}$. Conversely, for any $L \in \mathbb{N}$, $E = \{0, d, 2d, \dots, Ld\}$ satisfies $1 \le E \le 1 + E \cdot t^d$. Thus $X \le t^r E$ holds for some such $E$ if and only if $X \subseteq d\mathbb{N} + r$.
4. For 3-SAT, $X \cdot Y = 0 \land X + Y = 1$ forces $\{X, Y\} = \{\emptyset, \{0\}\} = \{0, 1\}$ (since $\mathbb{B}[\mathbb{N}]$ has no zero divisors), and each clause $(\ell_1 \vee \ell_2 \vee \ell_3)$ is encoded by $\ell_1 + \ell_2 + \ell_3 = 1$. $\blacksquare$

### Theorem 2.2 (Sharp Reduction of $\mathbb{B}[\mathbb{N}]$ to Unbounded Singletons, `PROVED`)
For positive-existential definability in $(\mathbb{B}[\mathbb{N}], +, \cdot, 0, 1, t)$, the following three statements are equivalent:
- **(a)** The set of all singletons $\mathrm{Sing} = \{\{n\} : n \in \mathbb{N}\}$ is positive-existentially definable.
- **(b)** Some unbounded subset $\mathcal{S} \subseteq \mathrm{Sing}$ (containing $\{D\}$ for arbitrarily large $D \in \mathbb{N}$) is positive-existentially definable.
- **(c)** The binary relation $\min(X) \ge \max(Y)$ on nonempty sets $X, Y \in \mathbb{B}[\mathbb{N}]$ is positive-existentially definable.

Moreover, if any of **(a)**–**(c)** holds, then solvability of polynomial systems over $\mathbb{B}[\mathbb{N}]$ with constants $0, 1, t$ is **$\Sigma^0_1$-complete**.

#### Proof
**(a) $\Rightarrow$ (b):** Trivial ($\mathcal{S} = \mathrm{Sing}$).

**(b) $\Rightarrow$ (a):** Suppose $\mathcal{S} \subseteq \mathrm{Sing}$ is positive-existentially definable and unbounded. Then
$$
X \in \mathrm{Sing} \iff \exists S, Y \ \big(S \in \mathcal{S} \ \land \ X \cdot Y = S\big).
$$
Indeed, if $S = \{D\} \in \mathcal{S}$ and $X \cdot Y = S$, then $X, Y \neq \emptyset$ and $\mathrm{diam}(X) + \mathrm{diam}(Y) = \mathrm{diam}(\{D\}) = 0$, forcing $\mathrm{diam}(X) = 0$, so $X \in \mathrm{Sing}$. Conversely, if $X = \{n\}$, pick $S = \{D\} \in \mathcal{S}$ with $D \ge n$ and take $Y = \{D - n\}$.

**(a) $\Rightarrow$ (c):** On nonempty sets, $\min(X) \ge \max(Y)$ holds if and only if
$$
\exists S, X_0, I_X, I_Y, I_S \ \big(S \in \mathrm{Sing} \ \land \ \mathrm{MaxInt}(X, I_X) \ \land \ \mathrm{MaxInt}(Y, I_Y) \ \land \ \mathrm{MaxInt}(S, I_S) \ \land \ I_Y \le I_S \ \land \ X = S \cdot X_0\big).
$$
Indeed, $\mathrm{MaxInt}(X, I_X)$ and $\mathrm{MaxInt}(Y, I_Y)$ force $X, Y \neq \emptyset$; writing $S = \{s\}$, $X = \{s\} \cdot X_0$ forces $X_0 \neq \emptyset$ and $\min(X) = s + \min(X_0) \ge s = \max(S) \ge \max(Y)$. Conversely, if $X, Y \neq \emptyset$ and $\min(X) \ge \max(Y)$, take $S = \{\max(Y)\}$ and $X_0 = X - \max(Y) \subseteq \mathbb{N}$.

**(c) $\Rightarrow$ (a):** A nonempty set $X \in \mathbb{B}[\mathbb{N}]$ is a singleton if and only if $\min(X) \ge \max(X)$, since $\min(X) \le \max(X)$ always holds.

**Conditional $\Sigma^0_1$-completeness:** Assume (a), so $\mathrm{Sing}(X)$ is positive-existentially definable in $\mathbb{B}[\mathbb{N}]$. The upper bound ($\Sigma^0_1$) is a direct search over finite subsets of $\mathbb{N}$. For $\Sigma^0_1$-hardness, we reduce H10 over $\mathbb{N}$ in gate form ($x = 1$, $x + y = z$, $x y = z$) by adapting Theorem `J:t:BZ` and Lemma `J:l:window` **without using negative integers**:

1. Represent each natural-number variable $x_i \in \mathbb{N}$ by a singleton $X_i = \{x_i\}$ ($\mathrm{Sing}(X_i)$).
2. Introduce a bound singleton $A = t \cdot A'$ ($\mathrm{Sing}(A')$, so $A = \{a\}$ with $a \ge 1$) and singletons $D_i$ with $X_i D_i = A$, forcing $0 \le x_i \le a$.
3. Define the **exact initial interval** $I = \{0, 1, \dots, a\}$ via $\mathrm{MaxInt}(A, I)$ (Theorem 2.1(2); no $\langle -1 \rangle$ is needed because $\mathbb{N}$ is bounded below by $0$).
4. Introduce a modulus singleton $M = A^2 \cdot t \cdot M'$ ($\mathrm{Sing}(M')$, so $M = \{m\}$ with $m \ge 2a + 1$).
5. Define a **window** $W = I \cdot Q$ where $Q$ satisfies
   $$
   1 \le Q \ \land \ Q \le 1 + Q \cdot M.
   $$
   Since $M = \{m\}$ with $m \ge 1$, induction on $q \in Q$ shows $Q \subseteq m\mathbb{N}$, so every $n \in W$ has $n \bmod m \le a$. Conversely, $Q = \{0, m, 2m, \dots, Lm\}$ satisfies these conditions for every $L \in \mathbb{N}$, making $W \supseteq \{c + bm : 0 \le c \le a,\ 0 \le b \le L\}$ attainable for every $L$.
6. Define the **chain predicate** for singletons $S = \{s\}$ ($s \ge 1$) and $E = \{e\}$:
   $$
   \mathrm{Ch}_{\mathbb{N}}(S, E; P) \iff 1 \le P \ \land \ E \le P \ \land \ P(1 + S) = P + E \cdot S.
   $$
   As in Lemma `J:l:chain`, $P(1 + S) = P + E \cdot S$ says that every $x \in P$ satisfies $x = e$ or $x + s \in P$; since $P$ is finite and $s \ge 1$, the forward orbit of $0 \in P$ under $+s$ must reach $e$, so $e = j_0 s$ for some $j_0 \in \mathbb{N}$ and $\{0, s, \dots, j_0 s\} \subseteq P$. Conversely, $P = \{0, s, \dots, j_0 s\}$ satisfies $\mathrm{Ch}_{\mathbb{N}}(\{s\}, \{j_0 s\}; P)$.
7. Now Lemma `J:l:window` applies verbatim: for $0 \le y \le a$, $m > 2a$, $\mathrm{Ch}_{\mathbb{N}}(\{m+y\}, \{z + xm\}; P)$ with $P \le W$ and $0 \le z \le a, x \ge 0$, induction on $k \in \{0, \dots, j_0\}$ shows $ky \le a$ and hence $z = xy$.
8. For each $i$, introduce a singleton $H_i$ with $\mathrm{Ch}_{\mathbb{N}}(M, H_i; Q_i)$ (forcing $H_i = \{h_i m\}$) and $\mathrm{Ch}_{\mathbb{N}}(M \cdot t, X_i H_i; P_i)$ with $P_i \le W$ (forcing $h_i = x_i$ by Lemma `J:l:window` with $y = 1$).
9. Encode $x_i = 1$ by $X_i = t$, $x_i + x_j = x_k$ by $X_i X_j = X_k$, and $x_i x_j = x_k$ by $\mathrm{Ch}_{\mathbb{N}}(M X_j, X_k H_i; R)$ with $R \le W$ (forcing $x_k = x_i x_j$ by Lemma `J:l:window` with $y = x_j$).

Completeness holds by taking $a = \max(1, x_i)$, $m = 2a + 1$, $L = a$, and exact arithmetic progressions for all chain sets. $\blacksquare$

### Corollary 2.3 (Frobenius-Enriched $\mathbb{B}[\mathbb{N}]$, `PROVED`)
Let $\sigma \colon \mathbb{B}[\mathbb{N}] \to \mathbb{B}[\mathbb{N}]$ be the Frobenius/doubling endomorphism $\sigma(S) := \{2s : s \in S\}$. Then solvability of polynomial systems in $(\mathbb{B}[\mathbb{N}], +, \cdot, \sigma, 0, 1, t)$ is **$\Sigma^0_1$-complete**.

#### Proof
We claim that for nonempty $X \in \mathbb{B}[\mathbb{N}]$, $X \in \mathrm{Sing} \iff X^2 = \sigma(X)$. If $X = \{n\}$, then $X^2 = \{2n\} = \sigma(X)$. Conversely, if $|X| \ge 2$, let $x_1 < x_2$ be the two smallest elements of $X$. Then $2x_1 < x_1 + x_2 < 2x_2$; hence $x_1 + x_2 \in X^2$ lies strictly between the two smallest elements of $\sigma(X)$, so $x_1 + x_2 \notin \sigma(X)$ and $X^2 \neq \sigma(X)$. Nonemptiness is defined by $\exists I \, \mathrm{MaxInt}(X, I)$, so $\mathrm{Sing}$ is positive-existentially definable and Theorem 2.2 yields $\Sigma^0_1$-completeness. $\blacksquare$

### Proposition 2.4 (Absence of Polymorphism Obstructions, `PROVED`)
For every $k \ge 1$, the only semiring homomorphisms $\Phi \colon \mathbb{B}[\mathbb{N}]^k \to \mathbb{B}[\mathbb{N}]$ fixing $(0, \dots, 0)$, $(1, \dots, 1)$, and $(t, \dots, t)$ are the $k$ coordinate projections.

#### Proof
Let $e_i \in \mathbb{B}[\mathbb{N}]^k$ have $t$ in coordinate $i$ and $1$ elsewhere, and set $A_i := \Phi(e_i)$. Then $\prod_{i=1}^k A_i = \Phi(t, \dots, t) = t = \{1\}$. In $\mathbb{B}[\mathbb{N}]$, a product of sets equals $\{1\}$ only if one factor equals $\{1\}$ and all other factors equal $\{0\} = 1$. Hence there is a unique index $i_0$ with $\Phi(e_{i_0}) = t$ and $\Phi(e_j) = 1$ for $j \neq i_0$. For any $u_i \in \mathbb{B}[\mathbb{N}]^k$ with $1$ in coordinate $i$ and $0$ elsewhere, $u_i \cdot u_j = 0$ ($i \neq j$) and $\sum_i u_i = 1$; since $\mathbb{B}[\mathbb{N}]$ has no zero divisors, $\Phi(u_j) = 1$ for a unique $j_0$ and $\Phi(u_j) = 0$ for $j \neq j_0$. From $e_{i_0} \cdot u_{j_0} = u_{j_0}$ (if $j_0 \neq i_0$) we would get $t \cdot 1 = 1$, a contradiction; thus $j_0 = i_0$, and since $\mathbb{B}[\mathbb{N}]$ is generated as a semiring by $t$, $\Phi(X_1, \dots, X_k) = X_{i_0}$. $\blacksquare$

### Open Problem 2.5 (`OPEN`)
Is an unbounded subset of $\mathrm{Sing}$ positive-existentially definable in $(\mathbb{B}[\mathbb{N}], +, \cdot, 0, 1, t)$? By Theorem 2.2, an affirmative answer immediately settles Paper 6 Open Problem 10(a) as $\Sigma^0_1$-complete.

---

## Part III. Sparse-Flat Law and Complete Degree Spectrum for Rank-$3$ Simple Matroid Representability

A *rank-$3$ simple matroid* $M = (E, \mathcal{L})$ consists of a finite ground set $E$ and a family $\mathcal{L}$ of *non-trivial lines* (subsets of $E$ of size $\ge 3$) such that any two distinct $\ell, \ell' \in \mathcal{L}$ satisfy $|\ell \cap \ell'| \le 1$ and $E$ is not contained in a single line. Define its *point-degree* and *line size* by
$$
\Delta(M) := \max_{e \in E} \#\{\ell \in \mathcal{L} : e \in \ell\}, \qquad \lambda(M) := \max_{\ell \in \mathcal{L}} |\ell|
$$
(with $\Delta(M) = \lambda(M) = 0$ if $\mathcal{L} = \emptyset$). A *$K$-representation* of $M$ over a field $K$ is an injective map $\rho \colon E \to \mathbb{P}^2(K)$ whose image is not collinear such that a triple $\{a, b, c\} \subseteq E$ of distinct elements is collinear in $\mathbb{P}^2(K)$ **if and only if** $\{a, b, c\} \subseteq \ell$ for some $\ell \in \mathcal{L}$. Let $\mathrm{Rep}_3(K)$ be the set of finite rank-$3$ simple matroids representable over $K$, and $\mathrm{Rep}_3^{\Delta \le d, \lambda \le e}(K)$ its restriction.

Unlike faithful realisations of incidence configurations (`secE-1.tex`), matroid representations forbid *accidental collinearities* among triples of points not lying on a declared line. We show that the concurrence wall at point-degree $3$ transfers **with full uniformity and zero accidental collinearities** to rank-$3$ simple matroids over every infinite field, in every characteristic (including characteristic $2$).

### Theorem 3.1 (Sparse-Flat Law for Rank-$3$ Simple Matroids, `PROVED`)
Let $M = (E, \mathcal{L})$ be a rank-$3$ simple matroid with $\Delta(M) \le 2$. Then $M$ is representable over **every** infinite field $K$ (in every characteristic). Consequently, $\mathrm{Rep}_3^{\Delta \le 2}(K)$ is decidable in linear time by a single $K$-independent algorithm across all infinite fields $K$.

#### Proof
We refine the conic construction of Theorem `E:t:two`. Associate independent indeterminates over $K$: one $a_\ell$ for each $\ell \in \mathcal{L}$, one $s_e$ for each $e \in E$ lying on exactly one $\ell \in \mathcal{L}$, and two $s_e, s'_e$ for each $e \in E$ lying on no $\ell \in \mathcal{L}$. Map each $\ell \in \mathcal{L}$ to the line $\ell_{a_\ell} = (1, a_\ell, a_\ell^2) \in \mathbb{P}^2(K)^\vee$, and map each $e \in E$ to $p_{u_e v_e} = (u_e v_e, -(u_e + v_e), 1) \in \mathbb{P}^2(K)$, where $\{u_e, v_e\}$ is $\{a_\ell, a_{\ell'}\}$ if $e$ lies on $\ell, \ell'$; $\{a_\ell, s_e\}$ if $e$ lies on $\ell$ alone; and $\{s_e, s'_e\}$ if $e$ lies on no $\ell \in \mathcal{L}$.

As in Theorem `E:t:two`, $p_{uv} \cdot \ell_a = (a - u)(a - v)$, so every declared triple $\{e_1, e_2, e_3\} \subseteq \ell$ lies on $\ell_{a_\ell}$ and is collinear. It suffices to show that for every non-line triple $\{e_1, e_2, e_3\} \subseteq E$ (not contained in any $\ell \in \mathcal{L}$), the determinant
$$
D(e_1, e_2, e_3) := \det \begin{pmatrix} u_1 v_1 & -(u_1 + v_1) & 1 \\ u_2 v_2 & -(u_2 + v_2) & 1 \\ u_3 v_3 & -(u_3 + v_3) & 1 \end{pmatrix}
$$
is a **nonzero polynomial** in the independent indeterminates over the prime field of $K$; since $K$ is infinite, a single choice of parameters in $K$ then simultaneously avoids all finitely many proper hypersurfaces (pairwise distinctness of parameters and $D(e_1, e_2, e_3) \neq 0$ for all non-line triples), yielding a $K$-representation of $M$.

Let $U_i = \{u_i, v_i\}$ ($i = 1, 2, 3$). Since $M$ is a partial linear space, the three sets $U_1, U_2, U_3$ are pairwise distinct, and since $\{e_1, e_2, e_3\}$ lies on no $\ell \in \mathcal{L}$, we have $U_1 \cap U_2 \cap U_3 = \emptyset$. Two cases arise:
1. **Some indeterminate $x$ belongs to exactly one $U_i$**, say $U_1 = \{x, y\}$ with $x \notin U_2 \cup U_3$. Since $U_1 \cap U_2 \cap U_3 = \emptyset$, $y$ cannot belong to both $U_2$ and $U_3$. Specialize all indeterminates other than $x$ to distinct values in $\overline{K}$; then $p_{U_2} \neq p_{U_3}$ do not both lie on the line $\ell_y = \{p_{x,y} : x \in \overline{K}\}$, so the line joining $p_{U_2}$ and $p_{U_3}$ differs from $\ell_y$ and meets $\ell_y$ in at most one point. Thus $D(e_1, e_2, e_3)$ is not identically zero in $x$.
2. **Every indeterminate in $U_1 \cup U_2 \cup U_3$ belongs to at least two of $U_1, U_2, U_3$.** Since $|U_1| + |U_2| + |U_3| = 6$ and $U_1 \cap U_2 \cap U_3 = \emptyset$, there are exactly three distinct indeterminates $a, b, c$ with $\{U_1, U_2, U_3\} = \{\{a, b\}, \{b, c\}, \{c, a\}\}$. Direct expansion gives
   $$
   D(e_1, e_2, e_3) = \pm (a - b)(b - c)(c - a),
   $$
   which is nonzero in every characteristic (including characteristic $2$).

Thus every non-line triple has $D \not\equiv 0$, completing the proof. $\blacksquare$

### Theorem 3.2 (The Rank-$3$ Matroid Concurrence Wall, `PROVED-MOD-CITED`)
Let $F \mapsto T_F$ be the polynomial-time map of Theorem `E:t:three` (where $T_F$ is the dual of $H_F$). Then:
1. For every system $F$ over $\mathbb{Z}$, $T_F$ is a rank-$3$ simple matroid with $\Delta(T_F) = 3$ and $3 \le |\ell| \le 7$ for every $\ell \in \mathcal{L}(T_F)$.
2. For **every** infinite field $K$ (in every characteristic, including characteristic $2$),
   $$
   T_F \in \mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K) \iff F \text{ has a zero in } K^n.
   $$
3. Consequently, for every infinite field $K$,
   $$
   \mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K) \equiv_{\mathrm{m}} \mathrm{Rep}_3(K) \equiv_{\mathrm{m}} \mathrm{H10}(K)
   $$
   via polynomial-time reductions that do not depend on $K$.

#### Proof
**(1)** By the proof of Theorem `E:t:three` (`secE-2.tex`), every line of $H_F$ carries exactly $3$ points, two distinct lines of $H_F$ share at most $1$ point, and every point of $H_F$ lies on between $3$ and $7$ lines (fixers on $3$; relay centres on $4$; every wire, relay-line, and multiplication-line point lies on at least $1$ ray and in at least $1$ Pappus anchor triple, hence on at least $3$ and at most $7$ lines). Dualising, every point of $T_F$ lies on exactly $3$ lines, every line of $T_F$ carries between $3$ and $7$ points, and two distinct lines share at most $1$ point. Hence $T_F$ is a rank-$3$ simple matroid with $\Delta(T_F) = 3$ and $\lambda(T_F) \le 7$.

**(2) ($\Rightarrow$)** Every $K$-representation of $T_F$ is a faithful realisation of the configuration $T_F$ over $K$ (since every line of $T_F$ carries $\ge 3$ points, distinct lines of $T_F$ are realised by distinct lines of $\mathbb{P}^2(K)$). By Theorem `E:t:three`, $F$ has a zero in $K^n$.

**(2) ($\Leftarrow$)** Suppose $F$ has a zero in $K^n$ ($K$ infinite). By projective duality, a faithful realisation of $H_F$ over $K$ dualises to a $K$-representation of $T_F$ **if and only if** it has **no accidental concurrencies**: no three distinct lines of $H_F$ not sharing a declared point of $H_F$ are concurrent in $\mathbb{P}^2(K)$. Since the parameter space $\Pi$ in the proof of Theorems `E:t:four` and `E:t:three` is irreducible and rational (hence $\Pi(K)$ is Zariski-dense over every infinite field $K$), it suffices to verify at each inductive stage of building $H_F$ that no undeclared triple of lines is identically concurrent.

**Stage A: Rays of the relays of $S_F$.**
Recall from `secE-1.tex` that node lines (wires and multiplication lines) are first moved by independent elements of $\mathrm{PGL}_3(K)$, and relays are then added one at a time via Lemma `E:l:relay`(b) with parameters $(X, Z_1, r)$ between ports $H$ on $h$ and $G$ on $g$ ($h \neq g$). Consider the eight new rays $\{Z_1 H_k, Z_2 G_k : 1 \le k \le 4\}$ of a relay and let $\mathcal{B}$ be the set of all earlier rays.
- *One new ray and two earlier rays $\ell_1, \ell_2 \in \mathcal{B}$:* Let $Q = \ell_1 \cap \ell_2$. Since the triple does not share a declared point, $Q \neq H_k$ (for $Z_1 H_k$) and $Q \neq G_k$ (for $Z_2 G_k$). Because $Z_1$ and $Z_2$ each sweep a dense open subset of $\mathbb{P}^2$ (Lemma `E:l:relay`(b)), generically $Z_1 \notin Q H_k$ and $Z_2 \notin Q G_k$.
- *Two new rays and one earlier ray $\ell \in \mathcal{B}$:*
  - If both new rays pass through $Z_1$ (or both through $Z_2$), their intersection is $Z_1$ (or $Z_2$), which generically avoids $\ell$.
  - If the two new rays are $Z_1 H_k$ and $Z_2 G_k$, their intersection is $R_k$, which generically avoids $\ell$ (already verified in the proof of Theorem `E:t:four`).
  - If the two new rays are $Z_1 H_j$ and $Z_2 G_k$ with $j \neq k$: fix generic $X, Z_1$ so that $Z_1 \notin \ell$, and set $Q := Z_1 H_j \cap \ell$. As the line $r$ rotates about $X$, $R_k = Z_1 H_k \cap r$ varies along $Z_1 H_k$ and $Z_2 = R_1 G_1 \cap R_2 G_2$ varies non-constantly (as $r \to XY$, $Z_2 \to Z_1$; as $r \to X H_1$, $Z_2 \to H_1 G_1 \cap (Z_1 H_2 \cap X H_1)G_2 \neq Z_1$), so the line $Z_2 G_k$ rotates about $G_k$ and passes through the fixed point $Q$ for at most one position of $r$.
- *Three new rays:* Two rays through $Z_1$ and one through $Z_2$ ($Z_1 H_j, Z_1 H_k, Z_2 G_\ell$) are concurrent if and only if $Z_1, Z_2, G_\ell$ are collinear. We verify that $\{Z_1, Z_2, A\}$ is generically non-collinear for every point $A \neq h \cap g$ (in particular for $A = G_\ell$ and $A = H_\ell$). In affine coordinates with $h = \{y = 0\}$, $g = \{x = 0\}$, $X = (0, x, 1)$, $Y = (y, 0, 1)$, and $Z_1 = (t y, (1-t)x, 1)$ ($t \in K \setminus \{0, 1\}$), as $r$ rotates about $X$ with $(X, Z_1)$ fixed, the pencils $R_1 G_1$ and $R_2 G_2$ are projectively related with $g$ self-corresponding (at $r = g$), so $Z_2$ traces a line $L(X, Z_1)$ through $Z_1$ (which is $Z_1 Z_2$). At $r = X H_1$, $R_1 = H_1$ and $R_2 = Z_1 H_2 \cap X H_1$: as $t \to 1$ ($Z_1 \to Y$), $R_2 \to H_1$ so $Z_2 \to H_1$ and $L(X, Z_1) \to Y H_1 = h$; as $t \to 0$ ($Z_1 \to X$), $R_2 \to X$ so $Z_2 \to G_1$ and $L(X, Z_1) \to X G_1 = g$. Thus any point lying on $Z_1 Z_2$ identically must lie on $h \cap g$, which is neither $G_\ell$ nor $H_\ell$. By symmetry of $Z_1$ and $Z_2$, no triple of new rays is identically concurrent.

**Stage B: Adding Pappus gadgets one at a time.**
At each step of Theorem `E:t:three`, we add a Pappus gadget on collinear anchors $a_7, a_8, a_9$ using the $5$-parameter family $(s_1, s_2, s_3, c, d) \in K^5$ of Lemma `E:l:pappus`(b), with $a_7 = (1, 0, 0)$, $a_8 = (0, 1, 0)$, $a_9 = (1, 1, 0)$ on the line at infinity $\lambda$ (note $\lambda$ is deleted in $H_F$, so $\lambda \notin \mathcal{B}$). Let $\mathcal{B}$ be the set of all lines already present (rays of $S_F$ and lines of all earlier Pappus gadgets), and let $\mathcal{C}$ be the finite set of all pairwise intersections of lines in $\mathcal{B}$.
- *One gadget line and two earlier lines $\ell_1, \ell_2 \in \mathcal{B}$:* Apply Lemma `E:l:pappus`(b) with $\mathcal{A}$ enlarged to include $\mathcal{C}$; every gadget line avoids every point of $\mathcal{C}$ other than its own anchor.
- *Two gadget lines $\ell_1, \ell_2$ and one earlier line $\ell \in \mathcal{B}$:*
  - If $\ell_1, \ell_2$ are parallel, they meet at one of the anchors $a_7, a_8, a_9$, which is a declared point of $H_F$; concurrency with $\ell$ then holds if and only if $\ell$ is declared through that anchor.
  - If $\ell_1, \ell_2$ meet at a fixer $p_i$, Lemma `E:l:pappus`(b) already ensures $p_i \notin \ell$.
  - Otherwise, $\ell_1$ and $\ell_2$ are non-parallel and meet at an affine point $P(s_1, s_2, s_3, c, d) \in \mathbb{A}^2(K)$. Observe that the $5$-parameter family of Lemma `E:l:pappus`(b) is invariant under all affine translations $(x, y) \mapsto (x + u, y + v)$, via $(s_i, c, d) \mapsto (s_i + u, c, d + v - cu)$. Hence $P$ translates by $(u, v)$ and sweeps all of $\mathbb{A}^2(K)$, so $P \notin \ell$ is a nonempty Zariski-open condition on $K^5$ for every $\ell \in \mathcal{B}$.
- *Three gadget lines from the same Pappus gadget:* The six anchor lines are $h_1: y = cs_2 + d$, $h_2: y = cs_3 + d$, $v_1: x = s_1$, $v_2: x = s_3$, $d_1: y - x = (c-1)s_1 + d$, $d_2: y - x = (c-1)s_2 + d$. Direct substitution of the four intersections $h_i \cap v_j$ into $d_1, d_2$ gives the eight non-identically-zero polynomials (valid in every characteristic, including characteristic $2$):
  $$
  c(s_2 - s_1),\quad s_2 - s_1,\quad c s_2 - s_3 - (c-1)s_1,\quad s_2 - s_3,\quad c(s_3 - s_1),\quad c s_3 - s_1 - (c-1)s_2,\quad (c-1)(s_3 - s_1),\quad (c-1)(s_3 - s_2).
  $$
  Furthermore, the intersections of $\mu$ ($y = cx + d$) with $\{h_1, h_2, v_1, v_2, d_1, d_2\}$ are precisely $\{p_2, p_3, p_1, p_3, p_1, p_2\}$ (so the only concurrencies with $\mu$ are the declared ones at $p_1, p_2, p_3$), and similarly the only concurrencies with $\nu$ are the declared ones at $p_4, p_5, p_6$. Finally, $\mu \cap \nu$ cannot lie on any of $\{h_1, \dots, d_2\}$, since then one of $p_1, p_2, p_3$ would lie on $\nu$, which is excluded by Lemma `E:l:pappus`(b).

By induction over the finitely many Pappus gadgets, a generic point of $\Pi(K)$ gives a faithful realisation of $H_F$ with no accidental concurrencies, whose dual is a $K$-representation of $T_F$.

**(3)** For any rank-$3$ simple matroid $M = (E, \mathcal{L})$, $K$-representability is the existential sentence over $\mathbb{Z}$ asserting the existence of vectors $v_e \in K^3$ ($e \in E$) with $\det(v_a, v_b, v_c) = 0$ for $\{a, b, c\} \subseteq \ell \in \mathcal{L}$ and $\det(v_a, v_b, v_c) \neq 0$ for all non-line triples (which automatically enforces $v_e \neq 0$ and pairwise non-proportionality since every element belongs to a basis). By Lemma `E:l:exist`, $\mathrm{Rep}_3(K) \le_{\mathrm{m}} \mathrm{H10}(K)$ uniformly in $K$. Combining with (2) gives $\mathrm{H10}(K) \le_{\mathrm{m}} \mathrm{Rep}_3^{\Delta=3, \lambda \le 7}(K) \le_{\mathrm{m}} \mathrm{Rep}_3(K) \le_{\mathrm{m}} \mathrm{H10}(K)$. $\blacksquare$

### Corollary 3.3 (Complete Degree Spectrum of Rank-$3$ Matroid Representability, `PROVED-MOD-CITED`)
While $\mathrm{Rep}_3^{\Delta \le 2}(K)$ is linear-time decidable uniformly across all infinite fields $K$, the bounded-degree rank-$3$ matroid representability problem $\mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K)$ (and $\mathrm{Rep}_3(K)$) realises the full degree spectrum of Section `s:fields` (Theorems `C:t:spectra`, `C:t:psc`, `E:t:fields`, and Corollary `E:c:spectrum`):
1. Every Turing degree $\mathbf{d}$ occurs as $\deg_{\mathrm{T}}(\mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K)) = \deg_{\mathrm{T}}(\mathrm{Root}(K))$ for an algebraic PAC field $K / \mathbb{Q}$.
2. As $K$ ranges over computable infinite fields, the Turing degrees of $\mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K)$ are **precisely all c.e. Turing degrees**.
3. Every CEA pair $(\mathbf{d}, \mathbf{a})$ occurs as $(\deg_{\mathrm{T}}\mathrm{Root}(K),\, \deg_{\mathrm{T}}\mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K))$ for an algebraic field $K / \mathbb{Q}$.
4. For every set $C$ of primes there is a PRC (hence large) field $K$ with computable $\mathrm{Root}(K)$ and $\mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K) \equiv_{\mathrm{T}} C$.
5. $\mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(K)$ is **$\Sigma^0_1$-complete** for $K = \mathbb{Q}$, for every totally real number field $K$, and for $K = k(t_1, \dots, t_m)$ whenever $\mathrm{Rep}_3^{\Delta = 3, \lambda \le 7}(k)$ is $\Sigma^0_1$-complete.
6. $\mathrm{Rep}_3(K)$ is decidable for every algebraically closed field, real closed field, $\mathbb{Q}_p$ and its finite extensions, $\mathbb{F}_q((t))$, and $\mathbb{Q}^{\mathrm{tr}}$.

#### Proof
Immediate from Theorem 3.2(3) together with Theorems `C:t:spectra`, `C:t:psc`, `E:t:fields`, and Corollary `E:c:spectrum`, noting that all fields involved are infinite. $\blacksquare$
