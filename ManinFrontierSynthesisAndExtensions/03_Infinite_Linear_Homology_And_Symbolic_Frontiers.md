# Infinite Linear Systems, Homological Complexity Gaps, and Symbolic-Dynamical Frontiers

This document develops rigorous foundations, complete proofs, and structural extensions across four interrelated areas at the arithmetical–analytical decidability frontier:
1. Countable linear compactness versus constant-treewidth infinite quadratic systems and the Three-Property Incompatibility Law.
2. $\Sigma^1_1$-complete c.e. linear systems over a fixed computable module for a **2-generator** free associative ring.
3. The $\Sigma^1_1$-versus-$\Pi^0_2$ complexity gap between boundary and closure membership in computable Polish chain complexes, together with locally solvable sheaves having $\Sigma^1_1$-complete global sections.
4. Symbolic dynamics: decidability of affine-linear $\mathbb{Z}^d$-shifts over arbitrary computable fields, **periodic density for all affine-linear shifts over finite fields**, $\Sigma^1_1$-completeness of recurrent local quadratic systems, and unification with periodic projective incidence configurations.

Status tags used throughout: `PROVED` (complete self-contained proof), `PROVED-MOD-CITED` (complete proof modulo named classical theorems), and `OPEN`.

---

## 1. Linear Compactness, Constant-Treewidth Quadratic Systems, and the Three-Property Incompatibility Law

### 1.1 Countable linear compactness over fields

**Theorem 1.1 (Linear Compactness and $\Pi^0_1$-Completeness) [`PROVED`].**
*Let $K$ be a field, $I$ an index set, and $\Sigma = \bigl\{\sum_{i \in I} a_{j,i} x_i = b_j\bigr\}_{j \in J}$ a system of finite-support linear equations over $K$ (for each $j \in J$, $a_{j,i} = 0$ for all but finitely many $i \in I$).*
1. *(Compactness)* $\Sigma$ *has a solution in $K^I$ if and only if every finite subsystem of $\Sigma$ has a solution in $K^I$. When $I$ is countable, this holds without the Axiom of Choice.*
2. *(Complexity)* *If $K$ is a computable field, the solvability problem for c.e. systems of finite-support linear equations over $K$ (in countably many unknowns $\{x_n\}_{n \in \mathbb{N}}$) is $\Pi^0_1$-complete.*
3. *(Non-computable witnesses)* *For every computable field $K$, there exists a solvable computable system of finite-support linear equations over $K$ that has no computable solution.*

*Proof.*
(1) Let $V = K^{(I)}$ be the free $K$-vector space on basis $\{e_i : i \in I\}$, and let $v_j = \sum_{i \in I} a_{j,i} e_i \in V$. Solutions $x \in K^I$ to $\Sigma$ correspond bijectively to $K$-linear functionals $\lambda \in \operatorname{Hom}_K(V, K)$ via $\lambda(e_i) = x_i$ satisfying $\lambda(v_j) = b_j$ for all $j \in J$.

Necessity is immediate. For sufficiency, let $W = \operatorname{span}_K\{v_j : j \in J\} \subseteq V$. If $\sum_{j \in F} c_j v_j = 0$ for a finite subset $F \subseteq J$ and scalars $c_j \in K$, then by finite consistency there exists $\mu \in \operatorname{Hom}_K(V, K)$ with $\mu(v_j) = b_j$ for all $j \in F$; hence
$$\sum_{j \in F} c_j b_j = \sum_{j \in F} c_j \mu(v_j) = \mu\!\left(\sum_{j \in F} c_j v_j\right) = \mu(0) = 0.$$
Thus $\lambda_0\bigl(\sum_{j \in F} c_j v_j\bigr) := \sum_{j \in F} c_j b_j$ is a well-defined $K$-linear functional on $W$. Extending a basis of $W$ to a basis of $V$ extends $\lambda_0$ to $\lambda \in \operatorname{Hom}_K(V, K)$ (for countable $I = \{i_0, i_1, \dots\}$, define $\lambda$ inductively on $W_n = W + \operatorname{span}_K\{e_{i_0}, \dots, e_{i_{n-1}}\}$ by setting $\lambda(e_{i_n}) = 0$ whenever $e_{i_n} \notin W_n$, requiring no Choice).

(2) For a computable field $K$ and a c.e. system $\Sigma_e = \{E_0, E_1, \dots\}$, by (1) $\Sigma_e$ is solvable iff for every $n \in \mathbb{N}$ the finite subsystem $\{E_0, \dots, E_n\}$ is solvable. Since Gaussian elimination over a computable field decides solvability of any finite linear system uniformly, this is a $\Pi^0_1$ condition. For $\Pi^0_1$-hardness, given a Turing machine index $e$, enumerate $0 \cdot x_0 = 0$ at stage $t$ if machine $e$ has not halted within $t$ steps, and $0 \cdot x_0 = 1$ once it halts; the system is solvable iff $e$ never halts.

(3) Let $A, B \subseteq \mathbb{N}$ be disjoint computably inseparable c.e. sets, with computable enumerations $A = \bigcup_s A_s$ and $B = \bigcup_s B_s$. Consider the c.e. system $\Sigma$ over $K$ with equation $x_n = 0$ enumerated when $n \in A_s$ and $x_n = 1$ enumerated when $n \in B_s$. (To make $\Sigma$ computable rather than merely c.e., pad each equation $x_n = c$ enumerated at stage $s$ with $0 \cdot x_{\langle n, s \rangle} = 0$, ordering equations by $\langle n, s \rangle$.) Since $A \cap B = \emptyset$, $\Sigma$ is solvable (e.g., by the indicator function of $B$). For any solution $x \in K^{\mathbb{N}}$, the set $C = \{n \in \mathbb{N} : x_n = 0\}$ satisfies $A \subseteq C$ and $C \cap B = \emptyset$; if $x$ were computable, $C$ would be a computable separating set for $A$ and $B$, a contradiction. $\square$

---

### 1.2 Constant-pathwidth infinite quadratic systems and selector-free shift equations

In sharp contrast to linear systems over fields, countable compactness fails already for quadratic equations over $\mathbb{Q}$ (for an enumeration $\{q_n\}_{n \in \mathbb{N}}$ of $\mathbb{Q}$, the system $\{(x - q_n) y_n = 1\}_{n \in \mathbb{N}}$ is finitely consistent yet globally inconsistent), and over $\mathbb{Z}$ infinite quadratic systems reach the top of the $\Sigma^1_1$ hierarchy even at constant pathwidth and under pure shift-invariance.

Throughout this paper, let $\{T_e\}_{e \in \mathbb{N}}$ be a standard uniformly computable family of trees $T_e \subseteq \mathbb{N}^{<\mathbb{N}}$ (each nonempty, closed under prefixes, and with membership $\sigma \in T_e$ uniformly decidable in $(e, \sigma)$) such that the ill-foundedness set
$$\mathrm{IF} = \{e \in \mathbb{N} : [T_e] \neq \emptyset\}$$
is $\Sigma^1_1$-complete, where $[T_e] = \{f \in \mathbb{N}^{\mathbb{N}} : \forall n \, (f \upharpoonright n \in T_e)\}$.

**Theorem 1.2 (Constant-Pathwidth Quadratic Systems and Selector-Free Shift Equations over $\mathbb{Z}$) [`PROVED-MOD-CITED`].**
*There exists a fixed integer $m \ge 1$ and a fixed finite system $B(e, x, y, u_1, \dots, u_m) = \mathbf{0}$ of polynomial equations of total degree at most $2$ with integer coefficients such that for every $e \in \mathbb{N}$, the following are equivalent:*
1. $e \in \mathrm{IF}$ *(i.e., $T_e$ has an infinite branch).*
2. *The infinite quadratic system $\{B(e, x_n, x_{n+1}, \mathbf{u}_n) = \mathbf{0}\}_{n \in \mathbb{N}}$ has a solution in $\mathbb{Z}$; moreover, its variable-interaction graph has pathwidth (hence treewidth) at most $m + 1$ (independent of $e$).*
3. *The finite shift-invariant quadratic difference system $B(e, X, S(X), U_1, \dots, U_m) = \mathbf{0}$ has a solution $(X, U_1, \dots, U_m)$ in the difference ring $(\mathbb{Z}^{\mathbb{N}}, +, \cdot, S)$, where $S(X)_n = X_{n+1}$ and $e$ denotes the constant sequence $(e, e, \dots) \in \mathbb{Z} \subseteq \mathbb{Z}^{\mathbb{N}}$.*

*In particular, both constant-pathwidth infinite quadratic feasibility over $\mathbb{Z}$ and solvability of finite quadratic difference systems in $(\mathbb{Z}^{\mathbb{N}}, +, \cdot, S)$ are $\Sigma^1_1$-complete.*

*Proof.*
Fix a computable bijection $\operatorname{code} : \mathbb{N}^{<\mathbb{N}} \to \mathbb{N}$. Define the computable ternary relation $E(e, x, y)$ on $\mathbb{N}^3$ to hold iff $x = \operatorname{code}(\sigma)$ and $y = \operatorname{code}(\tau)$ where $\sigma, \tau \in T_e$ and $\tau = \sigma^\frown a$ for some $a \in \mathbb{N}$.

*Claim:* $e \in \mathrm{IF}$ iff there exists a sequence $(x_n)_{n \in \mathbb{N}} \in \mathbb{N}^{\mathbb{N}}$ such that $E(e, x_n, x_{n+1})$ for all $n \in \mathbb{N}$.
*Proof of Claim:* If $f \in [T_e]$, set $x_n = \operatorname{code}(f \upharpoonright n)$. Conversely, if $E(e, x_n, x_{n+1})$ holds for all $n$, then writing $x_n = \operatorname{code}(\sigma_n)$, we have $\sigma_0 \subsetneq \sigma_1 \subsetneq \sigma_2 \subsetneq \cdots$ in $T_e$. Because $T_e$ is prefix-closed, $f := \bigcup_{n \in \mathbb{N}} \sigma_n \in \mathbb{N}^{\mathbb{N}}$ has every prefix in $T_e$, so $f \in [T_e]$. (Note that pinning $x_0 = \operatorname{code}(\langle\rangle)$ is unnecessary, eliminating the need for any non-equational index-$0$ selector.)

By the Matiyasevich–Robinson–Davis–Putnam (MRDP) theorem, there is a fixed polynomial $P(e, x, y, w_1, \dots, w_k) \in \mathbb{Z}[e, x, y, \mathbf{w}]$ such that for all $e, x, y \in \mathbb{N}$,
$$E(e, x, y) \iff \exists \mathbf{w} \in \mathbb{N}^k \, \bigl(P(e, x, y, \mathbf{w}) = 0\bigr).$$
By Lagrange's four-square theorem, nonnegativity of $x, y, w_1, \dots, w_k \in \mathbb{Z}$ is equivalent to the existence of $4(k+2)$ integer variables whose squares sum to $x, y, w_1, \dots, w_k$. Replacing every arithmetic gate in $P = 0$ and the four-square equations by fresh auxiliary variables via equations of the form $z = a + b$, $z = ab$, or $z = c$ yields a fixed finite system $B(e, x, y, u_1, \dots, u_m) = \mathbf{0}$ of degree $\le 2$ over $\mathbb{Z}$ such that for all $e \in \mathbb{N}$ and $x, y \in \mathbb{Z}$,
$$\bigl(x, y \in \mathbb{N} \text{ and } E(e, x, y)\bigr) \iff \exists \mathbf{u} \in \mathbb{Z}^m \, \bigl(B(e, x, y, \mathbf{u}) = \mathbf{0}\bigr).$$

Thus (1) $\Leftrightarrow$ (2). For the pathwidth bound, take the path decomposition with bags $W_n = \{x_n, x_{n+1}, u_{n,1}, \dots, u_{n,m}\}$ ($n \in \mathbb{N}$) ordered linearly $W_0 - W_1 - W_2 - \cdots$. Every equation's variables lie inside a single bag $W_n$, every variable appears in either one bag (the $u_{n,i}$ and $x_0$) or two consecutive bags ($x_{n+1} \in W_n \cap W_{n+1}$), and $|W_n| = m + 2$, giving pathwidth at most $m + 1$.

Equivalence (2) $\Leftrightarrow$ (3) is immediate: identifying $X = (x_n)_{n \in \mathbb{N}}$ and $U_i = (u_{n,i})_{n \in \mathbb{N}}$ in $\mathbb{Z}^{\mathbb{N}}$, the $n$-th coordinate of $B(e, X, S(X), \mathbf{U}) = \mathbf{0}$ is precisely $B(e, x_n, x_{n+1}, \mathbf{u}_n) = \mathbf{0}$. Finally, solvability is in $\Sigma^1_1$ because it is existential quantification over sequences in $\mathbb{Z}^{\mathbb{N}}$ of an arithmetical ($\Pi^0_1$) coordinatewise predicate. $\square$

---

### 1.3 The Three-Property Incompatibility Law

**Theorem 1.3 (Three-Property Incompatibility Law) [`PROVED`].**
*Let $\mathcal{C}$ be an effective class of countable constraint systems (each system $\Sigma = \{\varphi_n\}_{n \in \mathbb{N}}$ specified by a c.e. index enumerating its constraints). Consider the three properties:*
- *(A) **Arithmetical finite consistency:** There exists $k \in \mathbb{N}$ such that the set of solvable finite subsystems of systems in $\mathcal{C}$ is in $\Sigma^0_k$ (in particular, uniformly decidable when $k = 0$).*
- *(B) **Countable compactness:** Every $\Sigma \in \mathcal{C}$ is globally solvable iff every finite subset of $\Sigma$ is solvable.*
- *(C) **Effective ill-foundedness encoding:** There is a computable reduction $e \mapsto \Sigma_e \in \mathcal{C}$ such that $\Sigma_e$ is globally solvable iff $e \in \mathrm{IF}$.*

*No class $\mathcal{C}$ can satisfy (A), (B), and (C) simultaneously.*

*Proof.*
If (A) and (B) hold, then for any c.e. index $e$ of a system $\Sigma_e \in \mathcal{C}$, global solvability is equivalent to
$$\forall n \in \mathbb{N} \;\; \bigl(\text{the finite subsystem of the first } n \text{ constraints enumerated by } e \text{ is solvable}\bigr),$$
which is a $\Pi^0_{k+1}$ predicate (and $\Pi^0_1$ when finite consistency is decidable). If (C) also held, $\mathrm{IF}$ would be many-one reducible to a $\Pi^0_{k+1}$ set, contradicting the fact that $\mathrm{IF}$ is $\Sigma^1_1$-complete and hence not arithmetical. $\square$

Every pair of properties among (A), (B), (C) is realizable without the third:

| Properties satisfied | Missing property | Witness class |
|---|---|---|
| (A) + (B) (with $k=0$) | (C) | C.e. finite-support linear systems over a computable field $K$ (Thm. 1.1); finite-alphabet closed local extension (Prop. 4.1). |
| (A) + (C) (with $k=0$) | (B) | Infinite quadratic systems over $\mathbb{R}$ (finite consistency decidable by Tarski; $\Sigma^1_1$-complete via $\mathrm{HT}(\mathbb{R}^{\mathbb{N}}, \sigma)$); padded c.e. linear systems over the fixed $\mathbb{F}_2\langle u,v\rangle$-module $N$ (Thm. 2.2, Rem. 2.3); recurrent finite-alphabet SFTs (Thm. 4.4). |
| (B) + (C) | (A) | Trivially compact single-constraint systems where the single constraint $\varphi_0$ directly asserts $e \in \mathrm{IF}$ (finite consistency is $\Sigma^1_1$-complete, not arithmetical). |

---

## 2. $\Sigma^1_1$-Complete C.E. Linear Systems over a Fixed Module for a 2-Generator Associative Ring

Linear systems over any computable field are $\Pi^0_1$-complete (Theorem 1.1). Over a fixed computable module for a finitely generated **noncommutative** associative ring, however, c.e. linear systems jump to $\Sigma^1_1$-completeness. We establish this for the minimal noncommutative number of generators: **two**.

### 2.1 Finite-support branch extraction over $\mathbb{F}_2$

For each $e, n \in \mathbb{N}$, let $V_{e,n} = \mathbb{F}_2^{(T_e \cap \mathbb{N}^n)}$ be the $\mathbb{F}_2$-vector space of **finitely supported** formal $\mathbb{F}_2$-linear combinations of nodes at depth $n$ in $T_e$. Denote the basis element corresponding to $\sigma \in T_e \cap \mathbb{N}^n$ by $[\sigma]_{e,n}$, and for $x \in V_{e,n}$ write $\operatorname{supp}(x) \subseteq T_e \cap \mathbb{N}^n$ for the finite set of nodes with coefficient $1$ in $x$. Define the $\mathbb{F}_2$-linear parent map $p_{e,n} : V_{e,n+1} \to V_{e,n}$ on basis elements by
$$p_{e,n}\bigl([\sigma^\frown a]_{e,n+1}\bigr) = [\sigma]_{e,n} \qquad (\sigma^\frown a \in T_e \cap \mathbb{N}^{n+1}).$$
This is well-defined because elements of $V_{e,n+1}$ have finite support.

**Lemma 2.1 (Finite-Support Parity Branch Extraction) [`PROVED`].**
*For every $e \in \mathbb{N}$ and $N \ge 1$:*
1. *There exist $x_0 \in V_{e,0}, \dots, x_N \in V_{e,N}$ with $x_0 = [\langle\rangle]_{e,0}$ and $p_{e,n}(x_{n+1}) = x_n$ for all $0 \le n < N$ if and only if $T_e \cap \mathbb{N}^N \neq \emptyset$.*
2. *There exists a sequence $(x_n)_{n \in \mathbb{N}} \in \prod_{n \in \mathbb{N}} V_{e,n}$ with $x_0 = [\langle\rangle]_{e,0}$ and $p_{e,n}(x_{n+1}) = x_n$ for all $n \in \mathbb{N}$ if and only if $[T_e] \neq \emptyset$.*

*Proof.*
($\Leftarrow$) For (1), given $\sigma \in T_e \cap \mathbb{N}^N$, set $x_n = [\sigma \upharpoonright n]_{e,n}$ ($0 \le n \le N$). For (2), given $f \in [T_e]$, set $x_n = [f \upharpoonright n]_{e,n}$ ($n \in \mathbb{N}$).

($\Rightarrow$) For any $n$ with $p_{e,n}(x_{n+1}) = x_n$ and any node $\sigma \in T_e \cap \mathbb{N}^n$, the coefficient of $[\sigma]_{e,n}$ in $p_{e,n}(x_{n+1})$ is
$$\bigl|\{a \in \mathbb{N} : \sigma^\frown a \in \operatorname{supp}(x_{n+1})\}\bigr| \bmod 2.$$
Hence if $\sigma \in \operatorname{supp}(x_n)$, then $\sigma$ has an **odd** (in particular, **nonzero**) number of children in $\operatorname{supp}(x_{n+1})$. Starting from $\sigma_0 = \langle\rangle \in \operatorname{supp}(x_0)$ and inductively picking the least $a_n \in \mathbb{N}$ with $\sigma_n^\frown a_n \in \operatorname{supp}(x_{n+1})$ produces a node in $T_e \cap \mathbb{N}^N$ in case (1), and an infinite branch $f = (a_0, a_1, \dots) \in [T_e]$ in case (2). $\square$

*(Remark: The same argument works over any nonzero ring $R$, since a finite sum of ring elements equal to a nonzero element must contain at least one nonzero summand; $\mathbb{F}_2$ minimizes the coefficient ring.)*

### 2.2 Two-generator associative ring compression

**Theorem 2.2 (Fixed Computable Module over $\mathbb{F}_2\langle u, v \rangle$) [`PROVED`].**
*Let $R = \mathbb{F}_2\langle u, v \rangle$ be the free associative unital $\mathbb{F}_2$-algebra on two generators. There exists a fixed computable left $R$-module $N$ (which is also a computable left $\mathbb{Z}\langle u, v \rangle$-module) such that the solvability problem for c.e. systems of finite-support $R$-linear equations over $N$ is $\Sigma^1_1$-complete.*

*Proof.*
Let $M = \bigoplus_{e, n \in \mathbb{N}} V_{e,n}$, a computable $\mathbb{F}_2$-vector space. For each $e, n \in \mathbb{N}$, define two computable $\mathbb{F}_2$-linear endomorphisms of $M$:
- $P_{e,n} : M \to M$, the projection onto the direct summand $V_{e,n}$;
- $S_{e,n} : M \to M$, which acts as $p_{e,n} : V_{e,n+1} \to V_{e,n}$ on $V_{e,n+1}$ and as $0$ on all other summands.

Fix a computable enumeration $\{A_j\}_{j \in \mathbb{N}}$ of the family $\{P_{e,n}, S_{e,n} : e, n \in \mathbb{N}\}$, with computable indices $j_P(e,n)$ and $j_S(e,n)$ such that $A_{j_P(e,n)} = P_{e,n}$ and $A_{j_S(e,n)} = S_{e,n}$.

Now form the two-rail direct sum
$$N = \bigoplus_{i \in \mathbb{Z}} \bigl(M^{(i,0)} \oplus M^{(i,1)}\bigr),$$
where each $M^{(i,r)}$ ($i \in \mathbb{Z}$, $r \in \{0, 1\}$) is an isomorphic copy of $M$; write $m \otimes e_{i,r}$ for $m \in M$ placed in $M^{(i,r)}$. Define two computable $\mathbb{F}_2$-linear endomorphisms $u, v \in \operatorname{End}_{\mathbb{F}_2}(N)$ by:
$$u(m \otimes e_{i,0}) = m \otimes e_{i+1,0}, \qquad u(m \otimes e_{i,1}) = m \otimes e_{i-1,1},$$
$$v(m \otimes e_{i,0}) = \begin{cases} A_i(m) \otimes e_{i,1} & \text{if } i \ge 0, \\ 0 & \text{if } i < 0, \end{cases} \qquad v(m \otimes e_{i,1}) = m \otimes e_{i,0}.$$
This makes $N$ a computable left $R$-module for $R = \mathbb{F}_2\langle u, v \rangle$ (note that $u$ is in fact an automorphism of $N$).

For every $j \in \mathbb{N}$, consider the word $W_j := v u^j v u^j \in R$. We compute its action on every summand $M^{(i,r)}$:
- On $M^{(i,0)}$:
  $$m \otimes e_{i,0} \xmapsto{u^j} m \otimes e_{i+j,0} \xmapsto{v} \mathbf{1}_{i+j \ge 0} A_{i+j}(m) \otimes e_{i+j,1} \xmapsto{u^j} \mathbf{1}_{i+j \ge 0} A_{i+j}(m) \otimes e_{i,1} \xmapsto{v} \mathbf{1}_{i+j \ge 0} A_{i+j}(m) \otimes e_{i,0}.$$
- On $M^{(i,1)}$:
  $$m \otimes e_{i,1} \xmapsto{u^j} m \otimes e_{i-j,1} \xmapsto{v} m \otimes e_{i-j,0} \xmapsto{u^j} m \otimes e_{i,0} \xmapsto{v} \mathbf{1}_{i \ge 0} A_i(m) \otimes e_{i,1}.$$

Thus every word $W_j$ preserves every summand $M^{(i,r)}$ with **zero cross-talk**, and on $M^{(0,0)}$ it acts precisely as $A_j$. Letting $\iota : M \to N$ ($\iota(m) = m \otimes e_{0,0}$) and $\pi : N \to M$ (projection onto $M^{(0,0)}$), we have for all $j \in \mathbb{N}$:
$$\pi \circ W_j = A_j \circ \pi \qquad \text{and} \qquad W_j \circ \iota = \iota \circ A_j.$$

For each $e \in \mathbb{N}$, define the computable $R$-linear system $\Sigma_e$ in unknowns $\{y_n\}_{n \in \mathbb{N}}$ over $N$:
$$y_0 = \iota\bigl([\langle\rangle]_{e,0}\bigr), \qquad (W_{j_P(e,n)} - 1) y_n = 0 \quad (n \in \mathbb{N}), \qquad W_{j_S(e,n)} y_{n+1} - y_n = 0 \quad (n \in \mathbb{N}).$$
- If $[T_e] \neq \emptyset$, let $(x_n)_{n \in \mathbb{N}}$ be the solution in $\prod_n V_{e,n} \subseteq M^{\mathbb{N}}$ from Lemma 2.1(2); then $y_n := \iota(x_n)$ solves $\Sigma_e$.
- Conversely, if $(y_n)_{n \in \mathbb{N}} \in N^{\mathbb{N}}$ solves $\Sigma_e$, set $x_n := \pi(y_n) \in M$. Applying $\pi$ to each equation yields $x_0 = [\langle\rangle]_{e,0}$, $P_{e,n}(x_n) = x_n$ (so $x_n \in V_{e,n}$), and $p_{e,n}(x_{n+1}) = S_{e,n}(x_{n+1}) = x_n$ for all $n \in \mathbb{N}$. By Lemma 2.1(2), $[T_e] \neq \emptyset$.

Hence $e \in \mathrm{IF} \iff \Sigma_e$ is solvable over $N$, proving $\Sigma^1_1$-hardness. For membership in $\Sigma^1_1$, a solution is a sequence $y \in N^{\mathbb{N}}$, and since $N$ is computable and each equation has finite support, verification of all equations is $\Pi^0_1$ in $y$. $\square$

**Remark 2.3 (Minimality of 2 generators and decidable finite consistency).**
1. A $1$-generator unital associative ring is necessarily commutative ($\mathbb{Z}[t]$ or a quotient thereof), so $2$ is the minimum possible number of generators for a noncommutative associative ring. (Note that $N$ is not finitely presented as an $R$-module.)
2. Replacing $T_e$ by the padded computable tree
   $$T'_e := \{\langle\rangle\} \cup \{0^\frown \sigma : \sigma \in T_e\} \cup \bigl\{\langle k+1, \underbrace{0, \dots, 0}_{j} \rangle : k \ge 0,\; 0 \le j \le k\bigr\}$$
   preserves ill-foundedness ($[T'_e] \neq \emptyset \iff [T_e] \neq \emptyset$) while ensuring $T'_e \cap \mathbb{N}^n \neq \emptyset$ for every $n \in \mathbb{N}$. By Lemma 2.1(1), every finite subsystem of the corresponding linear system $\Sigma'_e$ over $N$ is solvable; thus finite consistency is trivially decidable, yet global solvability remains $\Sigma^1_1$-complete.

---

## 3. Chain-Complex Boundary vs. Closure Complexity Gap and Locally Solvable Sheaves

### 3.1 The $\Sigma^1_1$-vs.-$\Pi^0_2$ homology gap

Equip each countable discrete $\mathbb{F}_2$-vector space $V_{e,n} = \mathbb{F}_2^{(T_e \cap \mathbb{N}^n)}$ with the discrete topology, and form the Polish abelian groups (topological $\mathbb{F}_2$-vector spaces)
$$C_1 = \prod_{e, n \in \mathbb{N}} V_{e,n}, \qquad C_0 = \left(\prod_{e \in \mathbb{N}} V_{e,0}\right) \times \left(\prod_{e, n \in \mathbb{N}} V_{e,n}\right)$$
with the product topology. Define the continuous, computable, coordinatewise $\mathbb{F}_2$-linear differential $d : C_1 \to C_0$ by
$$d\bigl((x_{e,n})_{e,n}\bigr) = \Bigl((x_{e,0})_{e},\;\; \bigl(x_{e,n} - p_{e,n}(x_{e,n+1})\bigr)_{e,n}\Bigr).$$
For each $e \in \mathbb{N}$, let $b_e \in C_0$ be the computable element having $[\langle\rangle]_{e,0}$ in the $e$-th root coordinate and $0$ in all other coordinates. Consider the ordinary homology $H_0(C_\bullet) = C_0 / \operatorname{im}(d)$ and the reduced homology $\overline{H}_0(C_\bullet) = C_0 / \overline{\operatorname{im}(d)}$.

**Theorem 3.1 (Boundary vs. Closure Complexity Gap) [`PROVED`].**
*For the computable Polish chain complex $0 \to C_1 \xrightarrow{d} C_0 \to 0$ and the computable sequence $(b_e)_{e \in \mathbb{N}}$ in $C_0$:*
1. *(Boundary membership)* $\{e \in \mathbb{N} : b_e \in \operatorname{im}(d)\} = \{e \in \mathbb{N} : [b_e] = 0 \in H_0(C_\bullet)\}$ *is $\Sigma^1_1$-complete.*
2. *(Closure membership)* $\{e \in \mathbb{N} : b_e \in \overline{\operatorname{im}(d)}\} = \{e \in \mathbb{N} : [b_e] = 0 \in \overline{H}_0(C_\bullet)\}$ *is $\Pi^0_2$-complete. Moreover, it remains $\Pi^0_2$-complete when restricted to indices $e$ with $b_e \notin \operatorname{im}(d)$.*
3. *(Correction on $H_0$-vanishing)* *For the single-tree complex $0 \to C_1^{(e)} \xrightarrow{d^{(e)}} C_0^{(e)} \to 0$ with $C_1^{(e)} = \prod_n V_{e,n}$ and $C_0^{(e)} = V_{e,0} \times \prod_n V_{e,n}$, the condition $H_0(C_\bullet^{(e)}) = 0$ is strictly stronger than $[T_e] \neq \emptyset$ (it can fail even for ill-founded trees). However, for the exact-limit complex $0 \to \varprojlim_n V_{e,n} \xrightarrow{\pi_0} V_{e,0} \to 0$, vanishing of $H_0$ is equivalent to $[T_e] \neq \emptyset$ and hence $\Sigma^1_1$-complete.*

*Proof.*
(1) The equation $d(x) = b_e$ decouples across indices $e'$: for $e' \neq e$ we may set $x_{e',n} = 0$, while for $e' = e$ it requires $x_{e,0} = [\langle\rangle]_{e,0}$ and $p_{e,n}(x_{e,n+1}) = x_{e,n}$ for all $n \in \mathbb{N}$. By Lemma 2.1(2), this holds iff $[T_e] \neq \emptyset$.

(2) In the product topology on $C_0$, $b_e \in \overline{\operatorname{im}(d)}$ iff for every $N \ge 1$ there exists $x \in C_1$ matching $b_e$ on the $e$-th root coordinate and on coordinates $(e, 0), \dots, (e, N-1)$ (all other finitely many coordinates can be matched by setting $x_{e',n} = 0$ for $e' \neq e$ and $x_{e,n} = 0$ for $n > N$). By Lemma 2.1(1), such $x$ exists iff $T_e \cap \mathbb{N}^N \neq \emptyset$. Thus
$$b_e \in \overline{\operatorname{im}(d)} \iff \forall N \ge 1 \; \exists \sigma \in \mathbb{N}^N \; (\sigma \in T_e),$$
which is $\Pi^0_2$.

For $\Pi^0_2$-hardness (simultaneously ensuring $b_e \notin \operatorname{im}(d)$), reduce from the $\Pi^0_2$-complete totality set $\mathrm{Tot} = \{i \in \mathbb{N} : \forall m \, (\varphi_i(m)\downarrow)\}$. Given $i \in \mathbb{N}$, define a computable tree $S_i \subseteq \mathbb{N}^{<\mathbb{N}}$ by declaring $\sigma \in S_i$ iff $\sigma = \langle\rangle$ or $\sigma = \langle \langle N, s \rangle, 0, \dots, 0 \rangle$ has length $k$ with $1 \le k \le N + 1$ and $\varphi_i(m)$ halts within $s$ steps for all $0 \le m < N$. Clearly $S_i$ is uniformly computable and prefix-closed, so $S_i = T_{g(i)}$ for a computable function $g$. Every path starting with $\langle N, s \rangle$ has length at most $N + 1$, so $[T_{g(i)}] = \emptyset$ and hence $b_{g(i)} \notin \operatorname{im}(d)$ for all $i$. On the other hand, $T_{g(i)} \cap \mathbb{N}^{N+1} \neq \emptyset$ iff $\exists s \, \forall m < N \, (\varphi_i(m)\downarrow_s)$, which holds for all $N \ge 1$ iff $i \in \mathrm{Tot}$. Thus $i \in \mathrm{Tot} \iff b_{g(i)} \in \overline{\operatorname{im}(d)}$.

(3) To see that $H_0(C_\bullet^{(e)}) = 0$ can fail when $[T_e] \neq \emptyset$, let $T_e$ contain the infinite branch $0^\infty$ together with disjoint finite branches $\tau_k^\frown 0^{j}$ ($k \ge 1$, $0 \le j \le k-1$), where $\tau_k = \langle k \rangle \in T_e \cap \mathbb{N}^1$. Let $y = (0, (y_n)_{n \ge 0}) \in C_0^{(e)}$ with $y_k = [\tau_k^\frown 0^{k-1}]_{e,k}$ for $k \ge 1$ and $y_0 = 0$. If $d^{(e)}(x) = y$, then for every $k \ge 1$, since no node of $T_e$ extends $\tau_k^\frown 0^{k-1}$, we have $x_{e, k+1}$ supported outside the $\tau_k$-subtree, and iterating $x_{e,n} - p_{e,n}(x_{e,n+1}) = y_n$ from $n = k$ down to $n = 1$ forces $\tau_k \in \operatorname{supp}(x_{e,1})$ for every $k \ge 1$. This contradicts the finite support of $x_{e,1} \in V_{e,1}$. Thus $y \notin \operatorname{im}(d^{(e)})$ and $H_0(C_\bullet^{(e)}) \neq 0$ despite $[T_e] \neq \emptyset$.

For the exact-limit complex $0 \to \varprojlim_n V_{e,n} \xrightarrow{\pi_0} V_{e,0} \to 0$, since $V_{e,0} = \mathbb{F}_2 \cdot [\langle\rangle]_{e,0}$ is $1$-dimensional, $\pi_0$ is surjective (i.e., $H_0 = 0$) iff $[\langle\rangle]_{e,0} \in \operatorname{im}(\pi_0)$, which by Lemma 2.1(2) holds iff $[T_e] \neq \emptyset$. $\square$

### 3.2 Boldface Borelness versus lightface $\Sigma^1_1$-completeness of $\operatorname{im}(d)$

**Proposition 3.2 (Effective vs. Boldface Complexity of $\operatorname{im}(d)$) [`PROVED-MOD-CITED`].**
*Although $\{e \in \mathbb{N} : b_e \in \operatorname{im}(d)\}$ is lightface $\Sigma^1_1$-complete, the image $\operatorname{im}(d) \subseteq C_0$ is a **boldface Borel** ($\mathbf{\Delta}^1_1$) subset of $C_0$, yet **not lightface $\Delta^1_1$**.*

*Proof.*
Since $d : C_1 \to C_0$ is a continuous homomorphism of Polish abelian groups, $K := \ker(d) = d^{-1}(0)$ is a closed subgroup of $C_1$. Because $C_1$ admits a compatible complete invariant metric $\rho$, the quotient $C_1 / K$ with the quotient metric $\bar{\rho}(x + K, y + K) = \inf_{z \in K} \rho(x - y, z)$ is a Polish group. The induced homomorphism $\bar{d} : C_1 / K \to C_0$ is a continuous **injection** between Polish spaces with $\operatorname{im}(\bar{d}) = \operatorname{im}(d)$. By the Lusin–Suslin theorem, $\operatorname{im}(d)$ is boldface Borel in $C_0$.

Conversely, if $\operatorname{im}(d)$ were lightface $\Delta^1_1$ in $C_0$, then since $e \mapsto b_e$ is a computable map $\mathbb{N} \to C_0$, the preimage $\{e \in \mathbb{N} : b_e \in \operatorname{im}(d)\}$ would be lightface $\Delta^1_1$ (hyperarithmetical) in $\mathbb{N}$, contradicting Theorem 3.1(1). $\square$

### 3.3 Locally solvable sheaves with $\Sigma^1_1$-complete global sections

Let $X = \mathbb{N}$ carry the initial-segment (Alexandrov) topology whose open sets are $\emptyset$, $U_n = \{0, 1, \dots, n\}$ ($n \in \mathbb{N}$), and $X$ itself.

**Theorem 3.3 (Locally Solvable Sheaves with $\Sigma^1_1$-Complete Global Sections) [`PROVED`].**
*For every $e \in \mathbb{N}$, using the padded computable tree $T'_e$ from Remark 2.3(2), there exist:*
1. *a computable sheaf of sets $\mathcal{F}_e$ on $X$, and*
2. *a computable sheaf of affine $\mathbb{F}_2$-spaces $\mathcal{A}_e$ on $X$ (a subsheaf of the sheaf of $\mathbb{F}_2$-vector spaces $\mathcal{V}_e$ with $\mathcal{V}_e(U_n) = \mathbb{F}_2^{(T'_e \cap \mathbb{N}^n)}$),*

*such that for every $e \in \mathbb{N}$, both $\mathcal{F}_e$ and $\mathcal{A}_e$ have nonempty sections over every proper open set $U_n$ and nonempty stalks at every point $n \in X$, yet global-section existence ($\mathcal{F}_e(X) \neq \emptyset$ and $\mathcal{A}_e(X) \neq \emptyset$) is $\Sigma^1_1$-complete.*

*Proof.*
(1) Define $\mathcal{F}_e(\emptyset) = \{*\}$, $\mathcal{F}_e(U_n) = T'_e \cap \mathbb{N}^n$ ($n \in \mathbb{N}$), and $\mathcal{F}_e(X) = [T'_e]$, with prefix restriction maps $\operatorname{res}_{U_m, U_n}(\sigma) = \sigma \upharpoonright m$ ($m \le n$) and $\operatorname{res}_{U_n, X}(f) = f \upharpoonright n$.
- *Sheaf axiom:* Any open cover of $U_n$ must contain $U_n$ itself (since $U_n$ is the smallest open neighborhood of $n$), so gluing on $U_n$ is automatic. Any open cover of $X$ either contains $X$ or consists of $U_n$'s with unbounded $n$, in which case a compatible family of sections uniquely determines a sequence $(\sigma_n \in T'_e \cap \mathbb{N}^n)_{n \in \mathbb{N}}$ with $\sigma_{n+1} \upharpoonright n = \sigma_n$, which glues uniquely to $\bigcup_n \sigma_n \in [T'_e] = \mathcal{F}_e(X)$.
- *Local solvability and stalks:* Since $U_n$ is the minimal open neighborhood of $n$, the stalk at $n$ is $\mathcal{F}_{e,n} = \mathcal{F}_e(U_n) = T'_e \cap \mathbb{N}^n \neq \emptyset$ for all $n \in \mathbb{N}$.
- *Global sections:* $\mathcal{F}_e(X) = [T'_e] \neq \emptyset \iff [T_e] \neq \emptyset$, which is $\Sigma^1_1$-complete.

(2) Define the sheaf of $\mathbb{F}_2$-vector spaces $\mathcal{V}_e$ by $\mathcal{V}_e(\emptyset) = 0$, $\mathcal{V}_e(U_n) = V'_{e,n} := \mathbb{F}_2^{(T'_e \cap \mathbb{N}^n)}$, and $\mathcal{V}_e(X) = \varprojlim_n V'_{e,n}$ with parent restriction maps $p'_{e,n}$. Define $\mathcal{A}_e(U_n) = \{x \in V'_{e,n} : \varepsilon_n(x) = 1\}$ (where $\varepsilon_n : V'_{e,n} \to \mathbb{F}_2$ is the augmentation summing coefficients mod $2$) and $\mathcal{A}_e(X) = \{(x_n) \in \varprojlim_n V'_{e,n} : x_0 = [\langle\rangle]_{e,0}\}$. Because $\varepsilon_n \circ p'_{e,n} = \varepsilon_{n+1}$, $\mathcal{A}_e$ is a well-defined subsheaf of $\mathcal{V}_e$ whose sections over every $U_n$ (and hence every stalk $\mathcal{A}_{e,n} = \mathcal{A}_e(U_n)$) are nonempty (containing $[\sigma]$ for any $\sigma \in T'_e \cap \mathbb{N}^n$). By Lemma 2.1(2), $\mathcal{A}_e(X) \neq \emptyset \iff [T'_e] \neq \emptyset \iff [T_e] \neq \emptyset$. $\square$

---

## 4. Symbolic Dynamics, Laurent Modules over Arbitrary Fields, and Periodic Density

### 4.1 1D shifts, quadratic encoding, and closed extension

**Proposition 4.1 (Foundational Symbolic-Dynamical Bounds) [`PROVED`].**
1. *(1D SFTs and scattered gaps)* *For a fixed 1D SFT $X \subseteq A^{\mathbb{Z}}$ with forbidden patterns of width $\le r + 1$ ($r \ge 1$), finite-pattern extension for a contiguous word $w$ of length $\ge r$ is decidable in time $\operatorname{poly}(|w|)$ via cycle reachability in the Rauzy graph $G = (V, E)$ of allowed $r$-words. For a scattered finite pattern on $i_1 < i_2 < \dots < i_m$ with binary-encoded gaps $\Delta_k = i_{k+1} - i_k$, extension is decidable in time $O(|V|^3 \sum_k \log \Delta_k)$ via repeated squaring of the Boolean adjacency matrix of $G$. The same holds on width-$w$ strips $\mathbb{Z} \times \{1, \dots, w\}$ with state space $|A|^w$.*
2. *(Closed extension upper bound)* *For any finite alphabet $A$ and any effective $\mathbb{Z}^d$-SFT $X \subseteq A^{\mathbb{Z}^d}$, finite-pattern extension is in $\Pi^0_1$ (via König's lemma on an exhaustion by boxes $[-n, n]^d$).*
3. *(Quadratic encoding over any field)* *For any finite alphabet $A$ and any field $K$, every $\mathbb{Z}^d$-SFT $X \subseteq A^{\mathbb{Z}^d}$ admits a translation-invariant finite template of quadratic equations over $K$ whose solutions in $(K^m)^{\mathbb{Z}^d}$ project bijectively onto $X$.*

*Proof.*
(1) and (2) are standard: in (1), a bi-infinite walk in the finite graph $G$ exists iff the initial state is reachable from a directed cycle, the terminal state reaches a directed cycle, and consecutive pinned states are joined by a walk of length $\Delta_k$; in (2), global extension holds iff every finite box $[-n, n]^d$ containing the seed admits a locally valid assignment, which is a $\Pi^0_1$ condition by König's lemma.

(3) For each site $v \in \mathbb{Z}^d$ and symbol $i \in A$, introduce $x_{v,i} \in K$ with $\sum_{i \in A} x_{v,i} = 1$ and $x_{v,i} x_{v,j} = 0$ ($i \neq j$). Since $K$ is a field (an integral domain), the pairwise products force at most one $x_{v,i}$ to be nonzero, and the sum forces that unique nonzero coordinate to equal $1$, yielding an exact one-hot encoding over every field $K$. A forbidden pattern $(i_1, \dots, i_r)$ at $(v+u_1, \dots, v+u_r)$ is excluded by $\prod_{j=1}^r x_{v+u_j, i_j} = 0$, quadraticized via fresh translation-invariant auxiliary variables $z_{v,2} = x_{v+u_1, i_1} x_{v+u_2, i_2}$, $z_{v,j} = z_{v,j-1} x_{v+u_j, i_j}$ ($3 \le j \le r$), and $z_{v,r} = 0$. Auxiliary values are uniquely determined by the $x_{v,i}$, giving a bijection with $X$. $\square$

---

### 4.2 Decidability of affine-linear $\mathbb{Z}^d$-shifts over every computable field

We now generalize the Laurent-module decision procedure from finite fields $\mathbb{F}_q$ to **arbitrary computable fields $K$** (avoiding exponential enumeration of tuples in $\mathbb{F}_q^m$ by computing Gröbner normal forms).

**Theorem 4.2 (Decidability of Affine-Linear $\mathbb{Z}^d$-Shifts over Arbitrary Computable Fields) [`PROVED`].**
*Let $K$ be any computable field, $d \ge 1$, $k \ge 1$, and $X \subseteq (K^k)^{\mathbb{Z}^d}$ be an affine-linear shift defined by finitely many translation-invariant, finite-support affine-linear equations over $K$. Then the finite-pattern extension problem for $X$ is decidable (uniformly in the defining equations and the finite partial assignment).*

*Proof.*
*Step 1 (Affine homogenization).* Add one auxiliary coordinate $z_v \in K$ at every site $v \in \mathbb{Z}^d$. Replace each inhomogeneous equation $\sum_{u, i} c_{u,i} x_{v+u, i} = \beta$ by the homogeneous equation $\sum_{u,i} c_{u,i} x_{v+u, i} - \beta z_v = 0$, adjoin the $d$ homogeneous equations $z_{v+e_r} - z_v = 0$ ($1 \le r \le d$), and adjoin $z_0 = 1$ to the finite partial prescription. Since $\mathbb{Z}^d$ is connected under $\pm e_r$, any solution satisfies $z_v = 1$ for all $v \in \mathbb{Z}^d$. Thus it suffices to solve the homogeneous problem.

*Step 2 (Laurent-module duality).* Let $R = K[t_1^{\pm 1}, \dots, t_d^{\pm 1}]$. Identifying the $K$-basis $\{t^v e_i : v \in \mathbb{Z}^d, 1 \le i \le k\}$ of $R^k$ with site-coordinate pairs $(v, i)$, a configuration $x \in (K^k)^{\mathbb{Z}^d}$ corresponds bijectively to a $K$-linear functional $\lambda_x \in \operatorname{Hom}_K(R^k, K)$ via $\lambda_x(t^v e_i) = x_{v,i}$. Each homogeneous translation-invariant local equation corresponds to a vector $f_j \in R^k$, and vanishing on all translates $t^v f_j$ is equivalent to vanishing on the finitely generated $R$-submodule $M = \sum_{j=1}^s R f_j \subseteq R^k$. Thus global solutions correspond bijectively to $K$-linear functionals on $Q = R^k / M$.

A finite partial prescription $\lambda(g_r + M) = b_r$ ($1 \le r \le m$, with $g_r \in R^k$ and $b_r \in K$) extends to a $K$-linear functional on $Q$ iff for every $(c_1, \dots, c_m) \in K^m$,
$$\sum_{r=1}^m c_r g_r \in M \implies \sum_{r=1}^m c_r b_r = 0.$$
(Necessity is linearity; sufficiency follows by extending the well-defined functional on $\operatorname{span}_K\{g_r + M\}$ to all of $Q$.)

*Step 3 (Effective decision via Gröbner normal forms).* Introduce the polynomial ring $S = K[t_1, \dots, t_d, u_1, \dots, u_d]$ and ideal $I = (t_1 u_1 - 1, \dots, t_d u_d - 1) \subseteq S$, so $R \cong S / I$. Clear negative powers in each $f_j$ and $g_r$ using $u_i = t_i^{-1}$ to obtain lifts $\tilde{f}_j, \tilde{g}_r \in S^k$, and set $\widetilde{M} = \sum_{j=1}^s S \tilde{f}_j + I S^k \subseteq S^k$. Then $\sum c_r g_r \in M \iff \sum c_r \tilde{g}_r \in \widetilde{M}$.

Compute a Gröbner basis $G$ of the submodule $\widetilde{M} \subseteq S^k$ (effective over any computable field $K$ by Buchberger's algorithm for free modules) and compute the normal forms $h_r := \operatorname{NF}_G(\tilde{g}_r) \in S^k$ for $1 \le r \le m$. By $K$-linearity and uniqueness of normal forms,
$$\sum_{r=1}^m c_r \tilde{g}_r \in \widetilde{M} \iff \operatorname{NF}_G\!\left(\sum_{r=1}^m c_r \tilde{g}_r\right) = 0 \iff \sum_{r=1}^m c_r h_r = 0 \text{ in } S^k.$$
Since $h_1, \dots, h_m$ involve only finitely many monomials of $S^k$, computing a $K$-basis of the relation space $L = \{c \in K^m : \sum_{r=1}^m c_r h_r = 0\}$ is a finite homogeneous linear system over $K$, solved by Gaussian elimination. The finite prescription extends iff $(b_1, \dots, b_m)$ is orthogonal to every basis vector of $L$. $\square$

---

### 4.3 Periodic density for all affine-linear $\mathbb{Z}^d$-shifts over finite fields

We resolve the periodic-approximation question for affine-linear shifts over finite fields $\mathbb{F}_q$ completely, and contrast it with infinite fields.

**Theorem 4.3 (Periodic Density for Affine-Linear $\mathbb{Z}^d$-Shifts over $\mathbb{F}_q$) [`PROVED`].**
*Let $X \subseteq (\mathbb{F}_q^k)^{\mathbb{Z}^d}$ be any affine-linear $\mathbb{Z}^d$-shift defined by finitely many translation-invariant finite-support affine-linear equations over a finite field $\mathbb{F}_q$.*
1. *(Periodic density)* *Fully periodic configurations (stabilized by a finite-index lattice $\Lambda \le \mathbb{Z}^d$) are dense in $X$: every extendible finite partial assignment extends to a fully periodic configuration in $X$.*
2. *(Computable period bound)* *There exists a computable function $f : \mathbb{N} \to \mathbb{N}$ such that every extendible pattern supported on $[-n, n]^d$ extends to a configuration in $X$ with rectangular periods $(p_1, \dots, p_d) \in [1, f(n)]^d$.*
3. *(Failure over infinite fields)* *Over $\mathbb{Q}$, periodic points need not exist in nonempty affine-linear shifts (e.g., $x_{n+1} = 2 x_n$ with $x_0 = 1$ has unique solution $x_n = 2^n$, which is aperiodic), even though finite-pattern extension remains decidable by Theorem 4.2.*

*Proof.*
(1) Homogenize $X$ as in Step 1 of Theorem 4.2 to obtain the finitely generated $R$-module $Q = R^{k+1} / M_{\mathrm{hom}}$, where $R = \mathbb{F}_q[t_1^{\pm 1}, \dots, t_d^{\pm 1}]$. For each finite-index subgroup $\Lambda \le_{\mathrm{fi}} \mathbb{Z}^d$, let $I_\Lambda = (t^v - 1 : v \in \Lambda) \subseteq R$. A configuration $x \in X$ is $\Lambda$-periodic iff the corresponding $\mathbb{F}_q$-linear functional $\lambda : Q \to \mathbb{F}_q$ vanishes on $I_\Lambda Q$, i.e., factors through $Q / I_\Lambda Q$.

*Claim:* $\bigcap_{\Lambda \le_{\mathrm{fi}} \mathbb{Z}^d} I_\Lambda Q = 0$.
*Proof of Claim:* Let $w \in \bigcap_\Lambda I_\Lambda Q$. Let $\mathfrak{m}$ be any maximal ideal of $R$ and $e \ge 1$. Because $R$ is a finitely generated $\mathbb{F}_q$-algebra, Zariski's lemma implies that $R / \mathfrak{m}$ is a finite field. Since $R$ is Noetherian, each $\mathfrak{m}^r / \mathfrak{m}^{r+1}$ is finite-dimensional over $R / \mathfrak{m}$, so $R / \mathfrak{m}^e$ is a finite ring and its unit group $(R / \mathfrak{m}^e)^\times$ is finite. As $t_1, \dots, t_d \in R^\times$, their images in $(R / \mathfrak{m}^e)^\times$ have finite multiplicative orders $N_1, \dots, N_d \ge 1$. Taking $\Lambda = N_1 \mathbb{Z} \times \dots \times N_d \mathbb{Z} \le_{\mathrm{fi}} \mathbb{Z}^d$, we have $t_i^{N_i} - 1 \in \mathfrak{m}^e$ for all $i$, hence $I_\Lambda \subseteq \mathfrak{m}^e$. Thus $w \in I_\Lambda Q \subseteq \mathfrak{m}^e Q$ for every maximal ideal $\mathfrak{m}$ and every $e \ge 1$. Localizing at $\mathfrak{m}$, Krull's Intersection Theorem for the finitely generated $R_{\mathfrak{m}}$-module $Q_{\mathfrak{m}}$ gives $w/1 \in \bigcap_{e \ge 1} (\mathfrak{m} R_{\mathfrak{m}})^e Q_{\mathfrak{m}} = 0$. Since $w/1 = 0$ in $Q_{\mathfrak{m}}$ for every maximal ideal $\mathfrak{m}$, we conclude $w = 0$ in $Q$.

Now let $C$ be any nonempty cylinder of $X$, corresponding to an extendible finite prescription $\lambda(g_r + M_{\mathrm{hom}}) = b_r$ ($1 \le r \le m$) together with $\lambda(z_0 + M_{\mathrm{hom}}) = 1$. Let $W = \operatorname{span}_{\mathbb{F}_q}\{g_1 + M_{\mathrm{hom}}, \dots, g_m + M_{\mathrm{hom}}, z_0 + M_{\mathrm{hom}}\} \subseteq Q$. Because $\mathbb{F}_q$ is **finite**, $W \setminus \{0\}$ is finite! For each $w \in W \setminus \{0\}$, the Claim yields $\Lambda_w \le_{\mathrm{fi}} \mathbb{Z}^d$ with $w \notin I_{\Lambda_w} Q$. Setting $\Lambda := \bigcap_{w \in W \setminus \{0\}} \Lambda_w \le_{\mathrm{fi}} \mathbb{Z}^d$, we have $I_\Lambda \subseteq I_{\Lambda_w}$ for all $w$, so $W \cap I_\Lambda Q = 0$. Thus $W$ embeds into $Q / I_\Lambda Q$, and $\lambda|_W$ extends to an $\mathbb{F}_q$-linear functional $\tilde{\lambda} : Q / I_\Lambda Q \to \mathbb{F}_q$, yielding a $\Lambda$-periodic configuration in $X \cap C$.

(2) Every finite-index subgroup $\Lambda \le \mathbb{Z}^d$ contains a rectangular sublattice $p_1 \mathbb{Z} \times \dots \times p_d \mathbb{Z}$ ($p_i \ge 1$). For any effective SFT with dense periodic points, positive instances of finite-pattern extension are c.e. (enumerate $(p_1, \dots, p_d)$ and torus assignments) and negative instances are c.e. (by Proposition 4.1(2)), giving a dovetailing decision procedure independent of Gröbner bases. To compute $f(n)$, enumerate all finitely many patterns on $[-n, n]^d$, decide which are extendible, search for a rectangular periodic witness for each extendible one, and return the maximum period encountered.

(3) Immediate: $x_{n+1} = 2x_n$ with $x_0 = 1$ over $\mathbb{Q}$ forces $x_n = 2^n$ for all $n \in \mathbb{Z}$, which is injective on $\mathbb{Z}$ and hence has no nonzero period. $\square$

---

### 4.4 Recurrent local tableaux and $G_\delta$ witness topology

**Theorem 4.4 ($\Sigma^1_1$-Completeness of Recurrent Seeded Tableaux and Quadratic $\mathbb{F}_2$-Systems) [`PROVED`].**
*There exists a fixed finite alphabet $A$ with a distinguished symbol $q^* \in A$, a fixed finite set of nearest-neighbor local transition constraints on $\mathbb{N} \times \mathbb{Z}$, and a corresponding fixed translation-invariant template of quadratic equations over $\mathbb{F}_2$, such that given an input $e \in \mathbb{N}$ (prescribing the initial row $\{0\} \times \mathbb{Z}$ with $e$ encoded near the origin and blank symbols elsewhere), the existence of a valid global configuration $c \in A^{\mathbb{N} \times \mathbb{Z}}$ satisfying the single-column recurrence condition*
$$\forall n \in \mathbb{N} \; \exists t > n \;\; \bigl(c(t, 0) = q^*\bigr)$$
*is $\Sigma^1_1$-complete.*

*Proof.*
*Upper bound:* A configuration $c \in A^{\mathbb{N} \times \mathbb{Z}}$ is coded by a function $\mathbb{N} \to A$. Local validity is $\Pi^0_1$ in $c$, and single-column recurrence $\forall n \exists t > n \, (c(t, 0) = q^*)$ is $\Pi^0_2$ in $c$. Hence existence is $\Sigma^1_1$.

*Hardness:* Construct a fixed nondeterministic one-tape Turing machine $M$ that takes $e \in \mathbb{N}$ on its tape, maintains a list representing a finite sequence $\sigma \in \mathbb{N}^{<\mathbb{N}}$ (initially $\langle\rangle$), and repeats the following round:
1. Nondeterministically choose a natural number $a \in \mathbb{N}$ via an increment-or-stop loop (starting at $a = 0$, at each step nondeterministically choose `inc` to increment $a$ or `stop` to finish).
2. Upon `stop`, append $a$ to $\sigma$ and deterministically decide whether $\sigma^\frown a \in T_e$.
3. If $\sigma^\frown a \notin T_e$, enter a rejecting state that has no valid local continuation.
4. If $\sigma^\frown a \in T_e$, move the tape head back to cell $0$, enter the distinguished state $q^*$ at cell $0$ for one step, and start the next round.

If $f = (a_0, a_1, \dots) \in [T_e]$, then choosing $a_k$ in round $k$ yields an infinite valid run visiting $q^*$ at cell $0$ infinitely often. Conversely, in any infinite valid run visiting $q^*$ at cell $0$ infinitely often, the machine cannot stay in an increment-or-stop loop forever (which would produce no further visits to $q^*$), so it completes infinitely many rounds, generating an infinite sequence $(a_0, a_1, \dots)$ whose every finite prefix passed the $T_e$-membership test; hence $(a_0, a_1, \dots) \in [T_e]$.

Encode $M$'s computation as a nearest-neighbor SFT on $\mathbb{N} \times \mathbb{Z}$ by propagating a single nondeterministic choice bit horizontally across each row (enforced by horizontal equality constraints) and checking local tape-head transitions between consecutive rows. Applying Proposition 4.1(3) over $K = \mathbb{F}_2$ yields a fixed translation-invariant quadratic system over $\mathbb{F}_2$ where the recurrence condition is simply $\exists^\infty t \, (x_{(t,0), q^*} = 1)$. $\square$

The jump from $\Pi^0_1$ (Proposition 4.1(2)) to $\Sigma^1_1$ (Theorem 4.4) is driven entirely by **witness topology**, not local polynomial degree: the recurrent locus $\bigcap_n \bigcup_{t > n} \{c : c(t,0) = q^*\}$ is a $G_\delta$ ($\Pi^0_2$) set that is not closed (for example, $0^m 1^\infty \to 0^\infty$ in $\{0, 1\}^{\mathbb{N}}$), breaking finite-alphabet compactness.

---

## 5. Unified Synthesis with Periodic Projective Incidence Configurations

The results above fit into a single coherent picture alongside the periodic projective incidence theorem (`E:t:periodic`), which establishes field-independent many-one equivalences
$$\operatorname{Real}_{\mathrm{per}}(K) \equiv_m \mathrm{HT}(K^{\mathbb{N}}, \sigma)$$
between realisability of periodic 1D chains of projective incidence gadgets over a field $K$ and solvability of finite polynomial difference equations over $(K^{\mathbb{N}}, +, \cdot, \sigma)$.

Comparing the two tracks reveals the exact interaction between **coefficient ring / alphabet**, **algebraic / combinatorial linearity**, and **witness topology**:

| System / Class | Finite consistency | Countable compactness | Global complexity | Mechanism |
|---|---|---|---|---|
| 1D SFT / $\mathrm{HT}(\mathbb{F}_q^{\mathbb{N}}, \sigma)$ (closed) | Decidable | Yes (finite alphabet) | **Decidable** | Finite-state transfer (Prop. 4.1(1)) |
| $\mathbb{Z}^d$-SFT (closed, $d \ge 2$) | Decidable | Yes (König's lemma) | **$\Pi^0_1$-complete** | Closed compactness (Prop. 4.1(2)) |
| Affine-linear $\mathbb{Z}^d$-shifts over $\mathbb{F}_q$ | Decidable | Yes | **Decidable** | Gröbner normal forms (Thm. 4.2) & periodic density (Thm. 4.3) |
| Affine-linear $\mathbb{Z}^d$-shifts over computable $K$ | Decidable | Yes (Thm. 1.1) | **Decidable** | Gröbner normal forms + Gaussian elimination (Thm. 4.2) |
| Periodic incidence chains, $\Delta \le 2$, infinite $K$ | Decidable | Effectively yes | **Decidable** | Uniform reduction to $\mathbb{C}$ (`E:t:periodic`) |
| $\operatorname{Real}_{\mathrm{per}}(\mathbb{C}) \equiv_m \mathrm{HT}(\mathbb{C}^{\mathbb{N}}, \sigma)$ | Decidable | Difference Nullstellensatz | **Decidable** | Ovchinnikov–Pogudin–Scanlon (`E:t:periodic`) |
| C.e. linear systems over computable field $K$ | Decidable | Yes (Thm. 1.1) | **$\Pi^0_1$-complete** | Algebraic dual extension |
| Closure membership $b_e \in \overline{\operatorname{im}(d)}$ | — | — | **$\Pi^0_2$-complete** | Finite-depth approximation (Thm. 3.1(2)) |
| Recurrent seeded $\mathbb{F}_2$-quadratic / SFT | Decidable | **No** ($G_\delta$ locus) | **$\Sigma^1_1$-complete** | Broken compactness via $G_\delta$ recurrence (Thm. 4.4) |
| C.e. linear systems over fixed $\mathbb{F}_2\langle u,v\rangle$-module $N$ | Decidable (padded) | **No** (finite-support summands) | **$\Sigma^1_1$-complete** | Noncommutative shift compression (Thm. 2.2) |
| Constant-pathwidth quadratic / $\mathrm{HT}(\mathbb{Z}^{\mathbb{N}}, \sigma)$ | $\Sigma^0_1$-complete | **No** | **$\Sigma^1_1$-complete** | MRDP + shift-invariance (Thm. 1.2) |
| $\operatorname{Real}_{\mathrm{per}}(K) \equiv_m \mathrm{HT}(K^{\mathbb{N}}, \sigma)$, $K = \mathbb{Q}, \mathbb{R}, \mathbb{R}_{\mathrm{alg}}$ | Decidable ($K = \mathbb{R}$) | **No** (unbounded $\mathbb{R}$) | **$\Sigma^1_1$-complete** | Four-squares countdown + Von Staudt (`E:t:periodic`) |
| $\operatorname{Real}_{\mathrm{per}}(\mathbb{Q}_p) \equiv_m \mathrm{HT}(\mathbb{Q}_p^{\mathbb{N}}, \sigma)$ | Decidable (Ax–Kochen) | Unknown | **Between $\Pi^0_1$ and $\Sigma^1_1$** | `E:t:periodic` (exact level `OPEN`) |

Two structural lessons emerge:
1. **No single local parameter governs the frontier.** Over $\mathbb{F}_2$, quadratic local equations are decidable in 1D closed shifts, $\Pi^0_1$-complete in 2D closed shifts, and $\Sigma^1_1$-complete under $G_\delta$ recurrence. Over $\mathbb{R}$, closed 1D quadratic difference equations (and periodic incidence chains) are already $\Sigma^1_1$-complete, yet restricting combinatorial point-degree to $\Delta \le 2$ or algebraic degree to affine-linear collapses them back to decidability.
2. **Compactness vs. linearity.** Over fields, arbitrary c.e. linear systems are trapped at $\Pi^0_1$ by linear compactness (Theorem 1.1). Passing to a fixed module over the 2-generator noncommutative ring $\mathbb{F}_2\langle u, v \rangle$ breaks compactness while keeping every equation linear, reaching $\Sigma^1_1$-completeness (Theorem 2.2).

---

## 6. Refinements, Corrections, and Open Problems

### 6.1 Summary of corrections and tightenings made
- **Selector-free shift equations over $\mathbb{Z}^{\mathbb{N}}$ (Theorem 1.2):** Preliminary formulations relied on an index-$0$ selector $e_0$ defined via $S(e) = 0$, $e^2 = e$, and the non-equational condition $e \neq 0$. Because prefix-closed trees have an infinite branch from the root iff they have an infinite chain of immediate extensions starting from *any* node, $e_0$ is eliminated completely: pure shift-invariant quadratic equations $B(e, X, S(X), \mathbf{U}) = \mathbf{0}$ over $\mathbb{Z}$ already suffice.
- **2-generator associative ring compression (Theorem 2.2):** The 3-generator shift-and-diagonal compression ($b^j c a^j$) is valid and free of cross-talk, and has been tightened to the optimal noncommutative minimum of **2 generators** ($W_j = v u^j v u^j$) on a two-rail direct sum $N$.
- **Correction of $H_0$-vanishing and sharpening of closure complexity (Theorem 3.1):** Vanishing of $H_0(C_\bullet^{(e)})$ is *not* equivalent to $[T_e] \neq \emptyset$ (a counterexample with infinitely many finite dead-end branches is given in Theorem 3.1(3)); the $\Sigma^1_1$-complete property is $[b_e] = 0 \in H_0(C_\bullet)$ (or $H_0 = 0$ for the exact-limit complex $0 \to \varprojlim_n V_{e,n} \to V_{e,0} \to 0$). Furthermore, closure membership $\{e : b_e \in \overline{\operatorname{im}(d)}\}$ has been proved **$\Pi^0_2$-complete** (not merely $\Pi^0_2$), even on the non-boundary locus.
- **Arbitrary computable fields and periodic density for Laurent modules (Theorems 4.2–4.3):** Decidability of affine-linear $\mathbb{Z}^d$-shifts has been extended from $\mathbb{F}_q$ to **all computable fields $K$** via Gröbner normal forms + Gaussian elimination, and periodic density for all affine-linear $\mathbb{Z}^d$-shifts over $\mathbb{F}_q$ has been proved via Zariski's lemma and Krull's intersection theorem.

### 6.2 Open problems

1. **Commutative / 1-generator fixed modules (`OPEN`):** Does there exist a fixed computable module over a finitely generated **commutative** ring (in particular, $\mathbb{F}_2[t]$ or $\mathbb{Z}[t]$) for which solvability of c.e. linear systems is $\Sigma^1_1$-complete?
2. **Finitely presented modules (`OPEN`):** Can the fixed computable module $N$ in Theorem 2.2 be replaced by a **finitely presented** module over a finitely generated associative ring?
3. **Full-plane finite-seed recurrent SFTs (`OPEN`):** Upgrade Theorem 4.4 from seeded half-plane tableaux (prescribing an infinite blank initial row) to a **finite-seed** full-plane $\mathbb{Z}^2$-SFT with a single-site recurrence condition.
4. **Periodic incidence chains at point-degree three and over $\mathbb{Q}_p$ (`OPEN`, from `E:q:periodic`):** Is $\operatorname{Real}_{\mathrm{per}}(\mathbb{R})$ already $\Sigma^1_1$-complete for gadgets of maximum point-degree $\Delta \le 3$? What is the exact computability level of $\operatorname{Real}_{\mathrm{per}}(\mathbb{Q}_p) \equiv_m \mathrm{HT}(\mathbb{Q}_p^{\mathbb{N}}, \sigma)$ between $\Pi^0_1$ and $\Sigma^1_1$?
5. **Effective Borel ranks of Polish homomorphism images (`OPEN`):** In Proposition 3.2, $\operatorname{im}(d) \subseteq C_0$ is boldface Borel yet not lightface $\Delta^1_1$. What is the exact boldface Borel rank of $\operatorname{im}(d)$ as a function of the tree family $\{T_e\}$?
