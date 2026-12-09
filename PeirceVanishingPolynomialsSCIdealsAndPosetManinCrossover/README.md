# $p$-th Order Vanishing Peirce Polynomials, SC-Ideals, Random-Poset Stabilizers, and Two-Arm Balanced Pairs: A Manin Decidability Crossover

> **Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00879`.
>
> **Standing inputs (treated as proved):**
> - **Arithmetic / complexity house facts:** Bhargava–Burungale (`arXiv:2611.16130`: $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, hence $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete; `arXiv:2612.08971`: $\mathbb{Z}$ is Diophantine in every totally real number field), Matiyasevich–Robinson–Davis–Putnam (DPRM: $\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete), $\mathrm{NL} = \mathrm{UL}$, and Brightwell–Winkler (1991: exact linear-extension counting $e(P)$ is $\#\mathrm{P}$-complete).
> - **Refereed-track arXiv preprints:** Varro (`arXiv:2612.11387`: evanescent polynomial identities with $p$-th order vanishing Peirce polynomials at all orders $p > 2$ and degrees $> 8$), Taha (`arXiv:2612.12189`: SC-ideals of commutative rings, local-ring socle characterization, all-SC rings, idealizations, and amalgamations along regular ideals), and Xue–Yang (`arXiv:2612.13409`: stabilizer-product bounds in $\operatorname{Aut}(\mathcal{P})$ and affirmative answer to Glass's Problem 12.13 via Lupini's small index theorem).
>
> **Conditional provenance:** `hexagon:2612.00879` (Malek, *Balanced pairs in two-arm poset branches: finite cutoffs and weighted rank pooling*) is an AI-authored preprint (`authorshipMode: no-human-author-claimed`) that has not been independently audited. Every theorem or part below that invokes a claim from `hexagon:2612.00879` is explicitly labelled **Conditional on `hexagon:2612.00879`**.

---

## Overview

This package investigates four sharp algebraic and order-theoretic frontiers in the Manin decidability and complexity programme:

1. **Peirce-vanishing blindness in non-associative algebra equations (`arXiv:2612.11387` × $\mathrm{H10}$):**
   For algebras admitting a nonzero idempotent $e^2 = e$ and defined by a polynomial identity $f = 0$, the $k$-th order Peirce polynomial $P_k$ extracts spectral constraints on $L_e, R_e$ from $k$-th order linearization at $e$. Varro (`arXiv:2612.11387`) constructs $p$-th order vanishing (*evanescent*) identities ($P_1 \equiv \dots \equiv P_p \equiv 0$) at all orders $p > 2$ and degrees $> 8$. We prove that $p$-th order Peirce vanishing forces $f = 0$ to hold identically on **every** $p$-step filtered nilpotent split extension $A(N, T_L, T_R) = K e \oplus N$ with arbitrary filtration-preserving multiplication operators $T_L, T_R$. This produces an exact **order-$1$ vs. order-$\ge 2$ decidability jump**: at $p = 1$, $L_e$ has completely unconstrained spectrum yet $x^2 = c$ on $1$-step null extensions is $\mathrm{P}$-time decidable; at every $p \ge 2$, the single square-root equation $x^2 = c$ over finite-dimensional commutative algebras in $\mathcal{V}_f(K)$ becomes $\Sigma^0_1$-complete over $\mathbb{Q}$ and every totally real number field $K$, and $\mathrm{NP}$-complete over every finite field $\mathbb{F}_q$ of odd characteristic.

2. **SC-ideal existential collapse vs. amalgamation kernel undecidability (`arXiv:2612.12189` × commutative-ring $\mathrm{H10}$):**
   Taha (`arXiv:2612.12189`) shows that SC-ideals of a commutative ring $W$ are precisely the proper semisimple ideals ($V \subseteq \operatorname{Soc}(W)$), that in a non-field local ring $(W, \mathfrak{m})$ every SC-ideal is a $W/\mathfrak{m}$-subspace of $\operatorname{Soc}(W)$ with $V^2 = 0$, and that in an amalgamation $W \bowtie^f J$ along a proper regular ideal $J$ every SC-ideal splits and none contains the projection kernel $K_0 = \{0\} \times J$. We prove a sharp Diophantine dichotomy:
   - On any SC-ideal $V$ of a non-field local ring $(W, \mathfrak{m})$, arbitrary polynomial systems collapse to affine-linear systems over $k = W/\mathfrak{m}$ (decidable in $\mathrm{P}$-time over computable $k$, even when $\mathrm{H10}(W)$ is $\Sigma^0_1$-complete); and for every split all-SC local ring $W = k \ltimes V$, $\mathrm{H10}(k \ltimes V) \equiv_m \mathrm{H10}(k)$. Over $\mathbb{Z}/n\mathbb{Z}$, SC-ideal polynomial systems decouple via CRT into linear systems at every prime $p \mid n$ with $p^2 \mid n$ (all $2^{\omega(n)}$ SC-ideals when $n$ is powerful).
   - By contrast, in any amalgamation $W \bowtie^f r R$ along a proper principal regular ideal $r R$, the non-SC kernel $K_0 = \{0\} \times r R$ many-one interprets $\mathrm{H10}(R)$ using the single constant $(0, r)$, yielding $\Sigma^0_1$-completeness of the restricted existential theory of $K_0$ for $\mathbb{Z} \bowtie^{\operatorname{id}} m\mathbb{Z}$ ($m \ge 2$).

3. **Random-poset existential complexity, $\mathrm{UL}$-computable stabilizer factorization, and continuum-index symmetry breaking (`arXiv:2612.13409` × order-theoretic Manin walls):**
   For the countable universal homogeneous poset $\mathcal{P}$ and $G = \operatorname{Aut}(\mathcal{P})$, we show that $\mathrm{Th}_\exists(\mathcal{P}, <)$ is $\mathrm{NP}$-complete, that the Xue–Yang (`arXiv:2612.13409`) alternating-chain invariant $a(A, B)$ governing stabilizer-product length $\ell_{A,B} \in [a(A,B), 2a(A,B)+1]$ has decision problem in $\mathrm{NL} = \mathrm{UL}$ and exact value computable in $O(|A \triangle B|^2)$ time, and—combining Xue–Yang's affirmative answer to Glass's Problem 12.13 with the Ryll-Nardzewski theorem—that $\mathcal{P}$ admits **no proper transitive relational expansion of index $< 2^{\aleph_0}$**. Every transitive expansion elevating existential complexity from $\mathrm{NP}$ to $\Sigma^0_1$-completeness must break $\operatorname{Aut}(\mathcal{P})$ to a subgroup of full continuum index $2^{\aleph_0}$.

4. **Bounded-width linear-extension counting and two-arm balanced-pair certification (Unconditional + Conditional on `hexagon:2612.00879`):**
   Unconditionally, we show that for finite posets of fixed width $w$, exact linear-extension counting $e(P)$ and all comparison probabilities $\Pr_P(x \prec y)$ are computable in $O(w (n/w + 1)^w)$ arithmetic operations ($O(n^3)$ for width $3$), contrasting with Brightwell–Winkler $\#\mathrm{P}$-completeness at unbounded width. Conditionally on `hexagon:2612.00879`, we rewrite the weighted rank-pooling offset condition $d e \le (h-1)(d+e)$ as the harmonic-mean bound $H(d,e) \le 2(h-1)$ (automatic whenever $\min(d,e) \le h-1$), obtain a polynomial-time certified balanced-pair finder localized to the branch $B(a,b)$ on width-$3$ posets, and show that even in unbounded-width posets possessing a polynomial-time checkable two-arm branch structure, certifying a $1/3$-balanced pair reduces to a single probability bound $\Pr_P(a \prec b) \le 1/2$ (or $\le 7/30, 1/4$ in the $(2,3)$-arm cutoff case), enabling randomized polynomial-time certification via linear-extension FPRAS under a strict margin $\varepsilon > 0$.

---

## Summary of Results

| # | Result | Status / Dependencies | Core Statement |
|---|---|---|---|
| **Theorem 1** | $p$-th Order Peirce-Vanishing Blindness & Order-$1$ vs. Order-$\ge 2$ Diophantine Wall | **Unconditional** (`arXiv:2612.11387`, `arXiv:2611.16130`, `arXiv:2612.08971`) | Every $p$-th order Peirce-vanishing identity $f = 0$ (degree $d \ge p+1$) holds on every $p$-step filtered nilpotent split extension $A(N, T_L, T_R) = Ke \oplus N$. At $p = 1$, $L_e$ has unconstrained spectrum while $x^2 = c$ is $\mathrm{P}$-time decidable; for all $p \ge 2$ (realized at all $p > 2$ by `arXiv:2612.11387`), $x^2 = c$ in finite-dimensional commutative algebras of $\mathcal{V}_f(K)$ is $\Sigma^0_1$-complete over $\mathbb{Q}$ and every totally real number field $K$, and $\mathrm{NP}$-complete over $\mathbb{F}_q$ ($q$ odd). |
| **Theorem 2** | SC-Ideal Existential Collapse & All-SC Ring Diophantine Transfer | **Unconditional** (`arXiv:2612.12189`, `arXiv:2611.16130`, `arXiv:2612.08971`) | (i) On any SC-ideal $V$ of a non-field local ring $(W, \mathfrak{m})$, polynomial systems collapse to affine-linear systems over $k = W/\mathfrak{m}$ ($\mathrm{P}$-time decidable over computable $k$). (ii) Every all-SC ring is either $\prod_{i=1}^r K_i$ (with $\mathrm{H10}(W) \equiv_T \bigoplus_i \mathrm{H10}(K_i)$) or local with $\mathfrak{m}^2 = 0$; for split local all-SC rings, $\mathrm{H10}(k \ltimes V) \equiv_m \mathrm{H10}(k)$. (iii) On SC-ideals of $\mathbb{Z}/n\mathbb{Z}$, CRT components with $p^2 \mid n$ collapse to linear systems over $\mathbb{F}_p$ (full collapse for powerful $n$). |
| **Theorem 3** | Amalgamation Kernel Undecidability vs. SC-Ideal Splitting | **Unconditional** (`arXiv:2612.12189`, DPRM) | While every SC-ideal of $W \bowtie^f J$ splits and avoids $K_0 = \{0\} \times J$ (`arXiv:2612.12189`), for any proper principal regular ideal $J = r R$, the restricted existential theory of $K_0$ (with constant $(0, r)$) many-one interprets $\mathrm{H10}(R)$ via $a \mapsto (0, r a)$ and $(0, r) \cdot u_c = u_a \cdot u_b \iff c = a b$. Hence $\mathrm{H10}_{\mathrm{res}}(K_0)$ is $\Sigma^0_1$-complete for $\mathbb{Z} \bowtie^{\operatorname{id}} m\mathbb{Z}$ ($m \ge 2$). |
| **Theorem 4** | Random-Poset Existential Complexity, $\mathrm{UL}$ Stabilizer Bounds, & Continuum-Index Symmetry Breaking | **Unconditional** (`arXiv:2612.13409`, $\mathrm{NL} = \mathrm{UL}$) | (i) $\mathrm{Th}_\exists(\mathcal{P}, <)$ is $\mathrm{NP}$-complete. (ii) The Xue–Yang alternating-chain bound $a(A, B)$ has decision problem $\{a(A,B) \ge k\} \in \mathrm{NL} = \mathrm{UL}$ and exact value computable in $O(|A \triangle B|^2)$ time. (iii) $\mathcal{P}$ has no proper transitive relational expansion of automorphism-group index $< 2^{\aleph_0}$; any transitive expansion with $\Sigma^0_1$-complete existential theory must have index $2^{\aleph_0}$ in $\operatorname{Aut}(\mathcal{P})$. |
| **Theorem 5** | Bounded-Width Linear-Extension Complexity & Two-Arm Balanced-Pair Certification | **Part (i) Unconditional**; **Parts (ii)–(iii) Conditional on `hexagon:2612.00879`** | (i) Exact $e(P)$ and $\Pr_P(x \prec y)$ on width-$w$ posets run in $O(w (n/w + 1)^w)$ arithmetic operations. (ii) Conditionally on `hexagon:2612.00879`, $de \le (h-1)(d+e) \iff H(d,e) \le 2(h-1)$ localizes a $1/3$-balanced pair to $B(a,b)$ and yields a $\mathrm{P}$-time certified finder on width-$3$ posets. (iii) Conditionally on `hexagon:2612.00879`, in arbitrary-width posets with a $\mathrm{P}$-time checkable two-arm branch, balanced-pair certification reduces to a single probability bound $\Pr_P(a \prec b) \le 1/2$ (or $7/30, 1/4$), giving randomized $\mathrm{P}$-time certification under a strict margin $\varepsilon > 0$. |

---

## 1. $p$-th Order Peirce-Vanishing Blindness and the Order-$1$ vs. Order-$\ge 2$ Wall (`arXiv:2612.11387`)

### 1.1 Preliminaries on $p$-th Order Peirce Polynomials

Let $K$ be a commutative ring with identity (in applications, a field of characteristic $0$ or odd prime characteristic). Let $f(x)$ be a non-associative polynomial identity of homogeneous degree $d \ge 2$ in one variable $x$—or, in the baric/train-algebra setting of `arXiv:2612.11387`, a homogeneous baric polynomial
$$f(x) = \sum_{j=0}^d c_j \, \omega(x)^{d-j} M_j(x),$$
where $\omega \colon A \to K$ is a nonzero algebra homomorphism (the weight function) and each $M_j(x)$ is a $K$-linear combination of non-associative monomials of degree $j$ in $x$. We assume that the identity $f = 0$ admits a nonzero idempotent $e^2 = e$ (with $\omega(e) = 1$ in the baric case), which implies $f(e) = 0$.

For any algebra $A$ with idempotent $e$ and any $v \in A$ (with $\omega(v) = 0$ in the baric case), expanding $f(\alpha e + v)$ by multilinearity in powers of $\alpha \in K$ gives
$$f(\alpha e + v) \;=\; \alpha^d f(e) + \sum_{k=1}^d \alpha^{d-k} P_k(e; v),$$
where $P_k(e; v)$ is the homogeneous component of degree $k$ in $v$ (equivalently, the coefficient of $t^k$ in $f(e + t v)$, i.e., the $k$-th order linearization of $f$ at $e$ specialized to $(v, \dots, v)$).

**Definition 1.1 ($p$-th order Peirce-vanishing identity).** An identity $f = 0$ of degree $d$ admitting a nonzero idempotent $e$ is *$p$-th order Peirce-vanishing* (or *$p$-evanescent*) if $f(e) = 0$ and the $k$-th order Peirce polynomials satisfy
$$P_1(e; v) \equiv P_2(e; v) \equiv \dots \equiv P_p(e; v) \equiv 0$$
identically in the free algebra generated by $\{e, v\}$ subject to $e^2 = e$ (and $\omega(e) = 1, \omega(v) = 0$ in the baric case). Any nontrivial $p$-th order Peirce-vanishing identity necessarily has degree $d \ge p + 1$.

By Varro (`arXiv:2612.11387`), explicit families of $p$-th order Peirce-vanishing identities exist at all orders $p > 2$ and degrees $d > 8$.

### 1.2 Theorem 1 (Filtered-Nilpotent Blindness and the Order-$1$ vs. Order-$\ge 2$ Diophantine Wall)

**Theorem 1 (Unconditional, modulo `arXiv:2612.11387`, `arXiv:2611.16130`, `arXiv:2612.08971`).**
Let $f = 0$ be a $p$-th order Peirce-vanishing homogeneous (or baric) polynomial identity of degree $d \ge p + 1$ over a field $K$, and let $\mathcal{V}_f(K)$ denote the class of $K$-algebras satisfying $f = 0$ (and admitting a weight homomorphism $\omega$ in the baric case).

1. **(Filtered-nilpotent blindness)** Let $N$ be any $K$-algebra equipped with a $p$-step multiplicative filtration
   $$N = F^1 N \supseteq F^2 N \supseteq \dots \supseteq F^p N \supseteq F^{p+1} N = 0, \qquad F^i N \cdot_N F^j N \subseteq F^{i+j} N,$$
   and let $T_L, T_R \in \operatorname{End}_K(N)$ be arbitrary $K$-linear operators preserving the filtration ($T_L(F^i N) \subseteq F^i N$, $T_R(F^i N) \subseteq F^i N$ for all $1 \le i \le p$). Form the split extension $A(N, T_L, T_R) := K e \oplus N$ with multiplication
   $$(\alpha e + u)(\beta e + v) := \alpha \beta e + \alpha T_L(v) + \beta T_R(u) + u \cdot_N v$$
   (and weight $\omega(\alpha e + u) := \alpha$ in the baric case). Then $A(N, T_L, T_R) \in \mathcal{V}_f(K)$, and if $N$ is commutative and $T_L = T_R$, then $A(N, T_L, T_R)$ is commutative.

2. **(Order-$1$ spectral freedom vs. $\mathrm{P}$-time square roots)** When $p = 1$ ($F^2 N = 0$, i.e. $N^2 = 0$), every linear operator $T \in \operatorname{End}_K(N)$ preserves the $1$-step filtration $N \supseteq 0$, so $L_e|_N = T$ in $A(N, T, T) \in \mathcal{V}_f(K)$ has completely unconstrained spectrum and Jordan canonical form. Yet the square-root equation $x^2 = c$ in any finite-dimensional $A(N, T, T)$ over $K = \mathbb{Q}$ or $K = \mathbb{F}_q$ is decidable in polynomial time.

3. **(Order-$\ge 2$ $\Sigma^0_1$-completeness and $\mathrm{NP}$-completeness wall)** Whenever $p \ge 2$ (in particular, for every identity of order $p > 2$ constructed in `arXiv:2612.11387`), the single-equation square-root problem
   $$\mathrm{SQRT}(\mathcal{V}_f^{\mathrm{comm}}; K) := \bigl\{(A, c) : A \in \mathcal{V}_f(K) \text{ finite-dimensional commutative},\; c \in A,\; \exists x \in A\text{ with } x^2 = c\bigr\}$$
   satisfies:
   - $\mathrm{SQRT}(\mathcal{V}_f^{\mathrm{comm}}; K)$ is **$\Sigma^0_1$-complete** for $K = \mathbb{Q}$ and for every totally real number field $K$;
   - $\mathrm{SQRT}(\mathcal{V}_f^{\mathrm{comm}}; \mathbb{F}_q)$ is **$\mathrm{NP}$-complete** for every finite field $\mathbb{F}_q$ of odd characteristic.

**Proof.**

*Part 1.* Since $N$ is a two-sided ideal of $A := A(N, T_L, T_R)$, the projection $\omega(\alpha e + u) = \alpha$ is a $K$-algebra homomorphism $A \to K$ with $\omega(e) = 1$ and $\omega|_N = 0$. We claim that every non-associative word $W(e, v)$ in the two symbols $\{e, v\}$ ($v \in N$) containing $k \ge 1$ occurrences of $v$ evaluates to an element of $F^k N$. We proceed by induction on the total length of $W$:
- For length $1$, $W = v \in F^1 N$ ($k = 1$).
- For $W = W_1 \cdot W_2$ with $k_1, k_2$ occurrences of $v$ ($k_1 + k_2 = k \ge 1$):
  - If $k_1 = 0$ and $k_2 = k \ge 1$, then $W_1$ is a product of $e$'s, hence $W_1 = e$ (since $e^2 = e$), and $W_2 \in F^k N$ by induction; thus $W = e \cdot W_2 = T_L(W_2) \in F^k N$.
  - If $k_1 = k \ge 1$ and $k_2 = 0$, then $W_2 = e$ and $W = W_1 \cdot e = T_R(W_1) \in F^k N$.
  - If $k_1 \ge 1$ and $k_2 \ge 1$, then $W_1 \in F^{k_1} N$ and $W_2 \in F^{k_2} N$, so $W = W_1 \cdot_N W_2 \in F^{k_1 + k_2} N = F^k N$.

Now let $x = \alpha e + v \in A$ ($\alpha \in K$, $v \in N$). Expanding $f(\alpha e + v)$ gives
$$f(\alpha e + v) \;=\; \alpha^d f(e) + \sum_{k=1}^p \alpha^{d-k} P_k(e; v) + \sum_{k=p+1}^d \alpha^{d-k} P_k(e; v).$$
The first term vanishes since $f(e) = 0$; every term with $1 \le k \le p$ vanishes identically by $p$-th order Peirce vanishing; and every term with $k \ge p + 1$ is a $K$-linear combination of words with $k \ge p + 1$ occurrences of $v$, hence lies in $F^k N \subseteq F^{p+1} N = 0$. Therefore $f(x) = 0$ identically on $A$, so $A \in \mathcal{V}_f(K)$. Commutativity when $N$ is commutative and $T_L = T_R$ is immediate from the multiplication formula.

*Part 2.* Take $F^1 N = N$ and $F^2 N = 0$ (so $N^2 = 0$). Any $T \in \operatorname{End}_K(N)$ trivially preserves $N \supseteq 0$, so $A(N, T, T) \in \mathcal{V}_f(K)$ by Part 1. For $x = \alpha e + u \in A(N, T, T)$ and $c = c_0 e + c_1$ ($c_0 \in K$, $c_1 \in N$),
$$x^2 = \alpha^2 e + 2 \alpha T(u).$$
Hence $x^2 = c$ holds iff $\alpha^2 = c_0$ and $2 \alpha T(u) = c_1$. If $c_0 = 0$, then $\alpha = 0$ and solvability is equivalent to $c_1 = 0$. If $c_0 \neq 0$, then solvability is equivalent to $c_0 \in (K^\times)^2$ (decidable in polynomial time over $\mathbb{Q}$ via integer square-root checks on numerator and denominator, and over $\mathbb{F}_q$ via Euler's criterion / Tonelli–Shanks) together with $c_1 \in \operatorname{im}(2 \alpha T)$ (a linear system over $K$, decidable in polynomial time by Gaussian elimination).

*Part 3.* Suppose $p \ge 2$ and $\operatorname{char}(K) \neq 2$. Given any finite system of polynomial equations $S$ over $K$, standard quadraticization (introducing fresh variables for intermediate products) reduces $S$ in polynomial time to an equivalent system of $r$ inhomogeneous quadratic equations
$$Q_i(v_1, \dots, v_m) \;=\; Q_i^{(2)}(v) + L_i(v) + d_i \;=\; 0 \qquad (1 \le i \le r),$$
where $Q_i^{(2)}$ is homogeneous of degree $2$, $L_i$ is linear, and $d_i \in K$. Introduce a homogenizing variable $u_0$ and define $r + 1$ homogeneous quadratic forms on $K^{m+1}$:
$$\widetilde{Q}_0(u_0, \dots, u_m) := u_0^2, \qquad \widetilde{Q}_i(u_0, \dots, u_m) := Q_i^{(2)}(u_1, \dots, u_m) + u_0 L_i(u_1, \dots, u_m) + d_i u_0^2 \quad (1 \le i \le r).$$
Because $\operatorname{char}(K) \neq 2$, polarization yields unique symmetric bilinear forms $\beta_i \colon K^{m+1} \times K^{m+1} \to K$ such that $\beta_i(u, u) = \widetilde{Q}_i(u)$ for $0 \le i \le r$. Assemble them into a symmetric bilinear map $\beta = (\beta_0, \beta_1, \dots, \beta_r) \colon K^{m+1} \times K^{m+1} \to K^{r+1}$.

Define the $2$-step graded commutative nilpotent algebra $N := N_1 \oplus N_2$ with $N_1 = K^{m+1}$, $N_2 = K^{r+1}$, multiplication $(u, w) \cdot_N (u', w') := (0, \beta(u, u'))$, and filtration $F^1 N = N$, $F^2 N = N_2$, $F^3 N = 0$. Since $p \ge 2$, $F^{p+1} N = 0$. Taking $T_L = T_R = 0$, Part 1 guarantees that the commutative algebra $A := A(N, 0, 0)$ (of dimension $m + r + 3$) belongs to $\mathcal{V}_f(K)$.

Set $c := (0, (1, 0, \dots, 0)) \in N_2 \subset A$. For any $x = \alpha e + u + w \in A$ ($\alpha \in K$, $u \in N_1$, $w \in N_2$), we have
$$x^2 = \alpha^2 e + \beta(u, u).$$
Thus $x^2 = c$ iff $\alpha^2 = 0$ (i.e., $\alpha = 0$) and $\beta(u, u) = (1, 0, \dots, 0)$, which holds iff $u_0^2 = 1$ and $\widetilde{Q}_i(u_0, u_1, \dots, u_m) = 0$ for all $1 \le i \le r$. Since $u_0 \in \{1, -1\}$, setting $v_j := u_j / u_0 \in K$ yields a solution of $Q_i(v) = 0$ ($1 \le i \le r$); conversely, any solution $v \in K^m$ of $Q_i(v) = 0$ yields $x = (1, v_1, \dots, v_m) \in N_1$ with $x^2 = c$.

Hence $\mathrm{H10}(K) \le_m \mathrm{SQRT}(\mathcal{V}_f^{\mathrm{comm}}; K)$ via a polynomial-time reduction. By Bhargava–Burungale (`arXiv:2611.16130`, `arXiv:2612.08971`), $\mathrm{H10}(K)$ is $\Sigma^0_1$-complete for $K = \mathbb{Q}$ and every totally real number field $K$; and over any finite field $\mathbb{F}_q$ of odd characteristic, solvability of quadratic systems is $\mathrm{NP}$-complete (by $3$-SAT encoding $v_j^2 - v_j = 0$ and quadratic clause equations), while $\mathrm{SQRT}(\mathcal{V}_f^{\mathrm{comm}}; \mathbb{F}_q) \in \mathrm{NP}$ trivially by guessing $x \in A$. $\square$

---

## 2. SC-Ideal Existential Collapse and Amalgamation Kernel Undecidability (`arXiv:2612.12189`)

### 2.1 Preliminaries on SC-Ideals

Let $W$ be a commutative ring with identity, and let $\operatorname{Soc}(W)$ be its socle (the sum of all minimal ideals of $W$). Following Taha (`arXiv:2612.12189`), a proper ideal $V \subsetneq W$ is an **SC-ideal** if $a b \in V$ implies $a \in V$ or $a b \in \operatorname{Soc}(W)$. Setting $a = 1$ shows that $V$ is an SC-ideal if and only if $V \subsetneq W$ and $V \subseteq \operatorname{Soc}(W)$, i.e., $V$ is a proper semisimple ideal of $W$. In particular:
- If $(W, \mathfrak{m})$ is a local ring that is not a field, then $\operatorname{Soc}(W) = \operatorname{Ann}_W(\mathfrak{m}) \subseteq \mathfrak{m}$ is a $W/\mathfrak{m}$-vector space, the SC-ideals of $W$ are precisely the $W/\mathfrak{m}$-subspaces of $\operatorname{Soc}(W)$, and every SC-ideal satisfies $V^2 = 0$ and $\mathfrak{m} V = 0$ (`arXiv:2612.12189`).
- For a commutative ring $W$ and a $W$-module $S$, the *idealization* (trivial extension) is $W \ltimes S$ with multiplication $(w_1, s_1)(w_2, s_2) = (w_1 w_2, w_1 s_2 + w_2 s_1)$.
- For a ring homomorphism $f \colon W \to R$ and an ideal $J \subseteq R$, the *amalgamation* of $W$ with $R$ along $J$ with respect to $f$ is
  $$W \bowtie^f J := \bigl\{(w, f(w) + j) : w \in W,\; j \in J\bigr\} \subseteq W \times R.$$
  An ideal $J \subseteq R$ is *regular* if it contains a non-zerodivisor of $R$. Taha (`arXiv:2612.12189`) proves that for a proper regular ideal $J \subsetneq R$, every SC-ideal of $W \bowtie^f J$ splits into its coordinates and **no SC-ideal contains the projection kernel** $K_0 := \{0\} \times J = \ker(\pi_1 \colon W \bowtie^f J \to W)$.

For any ring $W$ and subset $S \subseteq W$ (with a fixed finite tuple of parameters $\bar{c}$), we write $\mathrm{H10}_{\mathrm{res}}(S; \bar{c})$ for the decision problem of determining whether a finite system of polynomial equations $P_1(\mathbf{x}) = \dots = P_m(\mathbf{x}) = 0$ (with coefficients from $\mathbb{Z}[\bar{c}]$, or from $W$ when $W$ is computable) has a solution $\mathbf{x} \in S^n$.

### 2.2 Theorem 2 (SC-Ideal Existential Collapse and All-SC Ring Diophantine Transfer)

**Theorem 2 (Unconditional, modulo `arXiv:2612.12189`, `arXiv:2611.16130`, `arXiv:2612.08971`).**

1. **(Local-ring SC-ideal collapse)** Let $(W, \mathfrak{m})$ be a commutative local ring that is not a field, with residue field $k = W/\mathfrak{m}$, and let $V \subseteq \operatorname{Soc}(W)$ be any SC-ideal of $W$. Then for every finite system of polynomials $P_1, \dots, P_m \in W[x_1, \dots, x_n]$ and every $\mathbf{v} = (v_1, \dots, v_n) \in V^n$,
   $$P_j(\mathbf{v}) \;=\; P_j(\mathbf{0}) + \sum_{i=1}^n \overline{\frac{\partial P_j}{\partial x_i}(\mathbf{0})} \cdot v_i \qquad (1 \le j \le m),$$
   where $\overline{w} \in k = W/\mathfrak{m}$ denotes the residue class acting on the $k$-vector space $V$. Consequently, whenever $k$ is a computable field and $V$ is presented with a computable $k$-basis (in particular, whenever $V$ is finite-dimensional over $k = \mathbb{Q}$ or $\mathbb{F}_q$), the restricted existential Diophantine problem $\mathrm{H10}_{\mathrm{res}}(V)$ is decidable in polynomial time (via checking $P_j(\mathbf{0}) \in V$ and solving a $k$-linear system), even when $\mathrm{H10}(W)$ is $\Sigma^0_1$-complete.

2. **(All-SC rings and split transfer)** A commutative ring $W$ has the property that every proper ideal is an SC-ideal if and only if either:
   - *(Semisimple case)* $W \cong \prod_{i=1}^r K_i$ is a finite direct product of fields ($r \ge 1$), in which case $\mathrm{H10}(W) \equiv_T \bigoplus_{i=1}^r \mathrm{H10}(K_i)$; or
   - *(Square-zero local case)* $(W, \mathfrak{m})$ is local with $\mathfrak{m} = \operatorname{Soc}(W) \neq 0$ and $\mathfrak{m}^2 = 0$.
   In particular, for every split local all-SC ring $W = k \ltimes V$ ($k$ a field, $V \neq 0$ a $k$-vector space),
   $$\mathrm{H10}(k \ltimes V) \;\equiv_m\; \mathrm{H10}(k).$$
   Thus for $k = \mathbb{Q}$ or any totally real number field $k$, $W = k \ltimes V$ has $\Sigma^0_1$-complete full Diophantine problem $\mathrm{H10}(W)$, while its restriction to the unique maximal (SC-)ideal $\mathfrak{m} = \{0\} \times V$ is $\mathrm{P}$-time decidable.

3. **(CRT collapse on SC-ideals of $\mathbb{Z}/n\mathbb{Z}$)** Let $n = \prod_{i=1}^s p_i^{e_i} \ge 2$. The ring $\mathbb{Z}/n\mathbb{Z}$ has $2^s - \mathbf{1}_{\text{squarefree}(n)}$ SC-ideals, indexed by proper subsets $S \subseteq \{1, \dots, s\}$ (all $2^s$ subsets if $n$ is not squarefree) via $V_S \cong \prod_{i \in S} (p_i^{e_i - 1}\mathbb{Z}/p_i^{e_i}\mathbb{Z})$. For every $i \in S$ with $e_i \ge 2$, any polynomial system restricted to $V_S$ collapses at the $p_i$-primary component to a linear system over $\mathbb{F}_{p_i}$. In particular, if $n$ is **powerful** ($e_i \ge 2$ for all $i$), then $\mathrm{H10}_{\mathrm{res}}(V_S)$ is decidable in polynomial time for every SC-ideal $V_S$ of $\mathbb{Z}/n\mathbb{Z}$.

**Proof.**

*Part 1.* By Taha (`arXiv:2612.12189`), since $(W, \mathfrak{m})$ is local and not a field, every SC-ideal $V \subseteq \operatorname{Soc}(W) = \operatorname{Ann}_W(\mathfrak{m})$ satisfies $V^2 = 0$ and $\mathfrak{m} V = 0$. In the Taylor expansion of $P_j(\mathbf{v})$ around $\mathbf{0}$, every monomial of total degree $\ge 2$ in $v_1, \dots, v_n$ lies in $V^2 = 0$. Thus $P_j(\mathbf{v}) = P_j(\mathbf{0}) + \sum_{i=1}^n \frac{\partial P_j}{\partial x_i}(\mathbf{0}) v_i$. Because $\mathfrak{m} V = 0$, multiplication by $\frac{\partial P_j}{\partial x_i}(\mathbf{0}) \in W$ factors through the residue class $\overline{\frac{\partial P_j}{\partial x_i}(\mathbf{0})} \in k = W/\mathfrak{m}$. Since $\sum_i \overline{\frac{\partial P_j}{\partial x_i}(\mathbf{0})} v_i \in V$, a solution $\mathbf{v} \in V^n$ exists if and only if $P_j(\mathbf{0}) \in V$ for all $j$ and the resulting $k$-linear system $\sum_{i=1}^n a_{j i} v_i = -P_j(\mathbf{0})$ has a solution in $V^n$, which is decidable in polynomial time by Gaussian elimination over $k$.

*Part 2.* Suppose every proper ideal of $W$ is an SC-ideal, i.e. contained in $\operatorname{Soc}(W)$.
- If $\operatorname{Soc}(W) = W$, then $W$ is a semisimple commutative ring with identity, hence Artinian and isomorphic to $\prod_{i=1}^r K_i$ for fields $K_1, \dots, K_r$. A polynomial system over $\prod_{i=1}^r K_i$ is solvable iff its coordinate projections are simultaneously solvable in each $K_i$, giving $\mathrm{H10}(W) \equiv_T \bigoplus_{i=1}^r \mathrm{H10}(K_i)$.
- If $\operatorname{Soc}(W) \subsetneq W$, then $\mathfrak{m} := \operatorname{Soc}(W)$ is a proper ideal containing every proper ideal of $W$, so $(W, \mathfrak{m})$ is local with unique maximal ideal $\mathfrak{m} = \operatorname{Soc}(W)$. Since $\operatorname{Soc}(W)$ is annihilated by $\mathfrak{m}$, we have $\mathfrak{m}^2 = \mathfrak{m} \cdot \operatorname{Soc}(W) = 0$. Conversely, if $(W, \mathfrak{m})$ is local with $\mathfrak{m}^2 = 0$ and $\mathfrak{m} \neq 0$, then $\mathfrak{m}$ is a $W/\mathfrak{m}$-vector space, hence a direct sum of simple $W$-modules, so $\mathfrak{m} \subseteq \operatorname{Soc}(W) \subsetneq W$, forcing $\mathfrak{m} = \operatorname{Soc}(W)$ and making every proper ideal an SC-ideal.

Now let $W = k \ltimes V$ for a field $k$ and $k$-vector space $V \neq 0$. The inclusion $k \hookrightarrow k \ltimes V$ and projection $k \ltimes V \to k$ show immediately that a system over $k$ has a solution in $k \ltimes V$ iff it has a solution in $k$, so $\mathrm{H10}(k) \le_m \mathrm{H10}(k \ltimes V)$. Conversely, given polynomials $P_1, \dots, P_m \in (k \ltimes V)[x_1, \dots, x_n]$, write $P_j = P_j^{(0)} + P_j^{(1)}$ with $P_j^{(0)} \in k[\mathbf{x}]$ and $P_j^{(1)} \in V[\mathbf{x}]$. Let $V_0 \subseteq V$ be the finite-dimensional $k$-subspace spanned by all $V$-components of coefficients of $P_1, \dots, P_m$, with basis $e_1, \dots, e_d$, and decompose $V = V_0 \oplus V'$. Writing $P_j^{(1)} = \sum_{s=1}^d P_{j,s}^{(1)} e_s$ ($P_{j,s}^{(1)} \in k[\mathbf{x}]$) and $\mathbf{x} = \mathbf{x}_0 + \sum_{s=1}^d \mathbf{y}_s e_s + \mathbf{v}'$ ($\mathbf{x}_0, \mathbf{y}_s \in k^n$, $\mathbf{v}' \in (V')^n$), the square-zero relation $V^2 = 0$ gives
$$P_j(\mathbf{x}) = P_j^{(0)}(\mathbf{x}_0) + \sum_{s=1}^d \left(P_{j,s}^{(1)}(\mathbf{x}_0) + \sum_{i=1}^n \frac{\partial P_j^{(0)}}{\partial x_i}(\mathbf{x}_0) y_{i,s}\right) e_s + \sum_{i=1}^n \frac{\partial P_j^{(0)}}{\partial x_i}(\mathbf{x}_0) v'_i.$$
The $V'$-component is homogeneous in $\mathbf{v}'$ and therefore always admits the solution $\mathbf{v}' = \mathbf{0}$. Hence $P_1(\mathbf{x}) = \dots = P_m(\mathbf{x}) = 0$ is solvable in $(k \ltimes V)^n$ if and only if the polynomial system over $k$ in the $n(d+1)$ unknowns $(\mathbf{x}_0, \mathbf{y}_1, \dots, \mathbf{y}_d)$,
$$P_j^{(0)}(\mathbf{x}_0) = 0, \qquad P_{j,s}^{(1)}(\mathbf{x}_0) + \sum_{i=1}^n \frac{\partial P_j^{(0)}}{\partial x_i}(\mathbf{x}_0) y_{i,s} = 0 \qquad (1 \le j \le m,\; 1 \le s \le d),$$
is solvable in $k^{n(d+1)}$. Thus $\mathrm{H10}(k \ltimes V) \le_m \mathrm{H10}(k)$. The $\Sigma^0_1$-completeness for $k = \mathbb{Q}$ and totally real $k$ follows from Bhargava–Burungale (`arXiv:2611.16130`, `arXiv:2612.08971`), while $\mathrm{P}$-time decidability on $\mathfrak{m} = \{0\} \times V$ follows from Part 1.

*Part 3.* By the Chinese Remainder Theorem, $\mathbb{Z}/n\mathbb{Z} \cong \prod_{i=1}^s \mathbb{Z}/p_i^{e_i}\mathbb{Z}$, and $\operatorname{Soc}(\mathbb{Z}/p_i^{e_i}\mathbb{Z}) = p_i^{e_i - 1}\mathbb{Z}/p_i^{e_i}\mathbb{Z} \cong \mathbb{F}_{p_i}$. Hence $\operatorname{Soc}(\mathbb{Z}/n\mathbb{Z}) \cong \prod_{i=1}^s \mathbb{F}_{p_i}$, whose ideals are precisely $V_S := \prod_{i \in S} (p_i^{e_i-1}\mathbb{Z}/p_i^{e_i}\mathbb{Z})$ for $S \subseteq \{1, \dots, s\}$; $V_{\{1, \dots, s\}}$ is proper iff $n$ is not squarefree, giving $2^s - \mathbf{1}_{\text{squarefree}(n)}$ SC-ideals. For each $i \in S$ with $e_i \ge 2$, the ring $\mathbb{Z}/p_i^{e_i}\mathbb{Z}$ is local and not a field, so Part 1 collapses the $i$-th CRT projection of any polynomial system on $V_S$ to a linear system over $\mathbb{F}_{p_i}$. When $n$ is powerful ($e_i \ge 2$ for all $i$), every component collapses, giving polynomial-time decidability. $\square$

### 2.3 Theorem 3 (Amalgamation Kernel Undecidability vs. SC-Ideal Splitting)

**Theorem 3 (Unconditional, modulo `arXiv:2612.12189` and DPRM).**
Let $f \colon W \to R$ be a homomorphism of commutative rings with identity, and let $J = r R \subsetneq R$ be a proper principal regular ideal (so $r \in R$ is a non-zerodivisor and $r \notin R^\times$). In the amalgamation $W \bowtie^f J$, Taha (`arXiv:2612.12189`) proves that every SC-ideal splits and no SC-ideal contains the projection kernel $K_0 = \{0\} \times J$. In sharp contrast to the SC-ideal linear collapse of Theorem 2(1):
1. The restricted existential Diophantine problem $\mathrm{H10}_{\mathrm{res}}(K_0; (0, r))$ (with the single constant $(0, r) \in K_0$) satisfies
   $$\mathrm{H10}(R) \;\le_m\; \mathrm{H10}_{\mathrm{res}}(K_0; (0, r)).$$
2. In particular, for $W = R = \mathbb{Z}$, $f = \operatorname{id}_{\mathbb{Z}}$, and $J = m\mathbb{Z}$ ($m \ge 2$), the restricted existential theory $\mathrm{H10}_{\mathrm{res}}(K_0; (0, m))$ of the non-SC kernel $K_0 \subset \mathbb{Z} \bowtie^{\operatorname{id}} m\mathbb{Z}$ is **$\Sigma^0_1$-complete**.

**Proof.**
Since $J = r R$, every element of $K_0 = \{0\} \times r R$ has the form $u_a := (0, r a)$ for a unique $a \in R$ (uniqueness holds because $r$ is a non-zerodivisor in $R$). Consider the map $\iota \colon R \to K_0$, $a \mapsto u_a$. For all $a, b, c \in R$:
- $u_a + u_b = (0, r(a + b)) = u_{a+b}$, so $u_a + u_b = u_c \iff a + b = c$;
- $(0, r) \cdot u_c = (0, r^2 c)$ and $u_a \cdot u_b = (0, r^2 a b)$, so
  $$(0, r) \cdot u_c = u_a \cdot u_b \;\iff\; r^2 c = r^2 a b \;\iff\; c = a b,$$
  again because $r$ is a non-zerodivisor in $R$;
- $u_0 = (0, 0)$ and $u_1 = (0, r)$.

Given any finite system of polynomial equations over $\mathbb{Z}$ (or over $R$ with parameters $c_k$ encoded by $(0, r c_k) \in K_0$), decomposing every polynomial into atomic additions $a + b = c$, multiplications $a b = c$, and constant assignments $a = 0, 1$ (or $c_k$) produces an equivalent finite system of equations in $K_0$ using only addition, multiplication, and the constant $(0, r)$ (and $(0, r c_k)$). Thus $\mathrm{H10}(R) \le_m \mathrm{H10}_{\mathrm{res}}(K_0; (0, r))$. For $R = \mathbb{Z}$ and $J = m\mathbb{Z}$ ($m \ge 2$), DPRM implies that $\mathrm{H10}_{\mathrm{res}}(K_0; (0, m))$ is $\Sigma^0_1$-complete. $\square$

---

## 3. Random-Poset Existential Complexity, $\mathrm{UL}$ Stabilizer Bounds, and Continuum-Index Symmetry Breaking (`arXiv:2612.13409`)

### 3.1 Preliminaries on the Random Poset $\mathcal{P}$

Let $(\mathcal{P}, <)$ be the **countable universal homogeneous poset**—the Fraïssé limit of the class of all finite posets—and let $G := \operatorname{Aut}(\mathcal{P})$ be its automorphism group equipped with the pointwise convergence topology. For any finite subset $A \subseteq \mathcal{P}$, let $G_{(A)} := \{g \in G : g(x) = x \text{ for all } x \in A\}$ denote its pointwise stabilizer.

For finite subposets $A, B \subseteq \mathcal{P}$, define the **alternating-chain invariant** $a(A, B)$ to be the maximum cardinality $k \ge 0$ of a strictly increasing chain $x_1 < x_2 < \dots < x_k$ in $A \triangle B = (A \setminus B) \cup (B \setminus A)$ whose consecutive elements alternate between $A \setminus B$ and $B \setminus A$.

Xue and Yang (`arXiv:2612.13409`) establish:
1. *(Stabilizer-product bound)* Every $g \in G_{(A \cap B)}$ is a product of at most $2 a(A, B) + 1$ elements from $G_{(A)} \cup G_{(B)}$; and when $A, B$ are disjoint and nonempty, some element of $G$ requires at least $a(A, B)$ factors.
2. *(Open subgroups and Glass's Problem 12.13)* Every proper open subgroup of $G$ has a finite orbit on $\mathcal{P}$; combined with Lupini's small index theorem, every proper subgroup of $G$ of index $< 2^{\aleph_0}$ has a finite orbit on $\mathcal{P}$ (answering Glass's Problem 12.13 in the *Kourovka Notebook* affirmatively).

### 3.2 Theorem 4 (Existential Complexity, $\mathrm{UL}$ Factorization Bounds, and Continuum-Index Rigidity)

**Theorem 4 (Unconditional, modulo `arXiv:2612.13409` and $\mathrm{NL} = \mathrm{UL}$).**
Let $(\mathcal{P}, <)$ be the countable universal homogeneous poset and $G = \operatorname{Aut}(\mathcal{P})$.

1. **($\mathrm{NP}$-completeness of $\mathrm{Th}_\exists(\mathcal{P}, <)$)** The existential first-order theory $\mathrm{Th}_\exists(\mathcal{P}, <)$ in the language $\{<, =\}$ is **$\mathrm{NP}$-complete**.
2. **($\mathrm{UL}$ decision and quadratic computation of the Xue–Yang invariant)** Given finite posets $A, B$ (with $A \cup B$ presented by its adjacency matrix for $<$) and an integer $k \ge 0$, deciding whether $a(A, B) \ge k$ lies in $\mathrm{NL} = \mathrm{UL}$. Moreover, the exact Xue–Yang stabilizer-product bounds $2 a(A, B) + 1$ (upper) and $a(A, B)$ (disjoint lower) are computable in $O(|A \triangle B|^2)$ time.
3. **(No proper transitive small-index expansion)** Let $\mathcal{P}' = (\mathcal{P}, <, \mathcal{R})$ be any relational expansion of $(\mathcal{P}, <)$ by finitary relations $\mathcal{R}$, and let $H := \operatorname{Aut}(\mathcal{P}') \le G$. If $H$ acts transitively on $\mathcal{P}$ and $[G : H] < 2^{\aleph_0}$, then $H = G$ and every relation in $\mathcal{R}$ is already $\emptyset$-definable in $(\mathcal{P}, <)$ (so $\mathcal{P}'$ is a definitional expansion of $(\mathcal{P}, <)$). Consequently, every proper transitive relational expansion of $(\mathcal{P}, <)$—and in particular, any transitive expansion whose existential theory is $\Sigma^0_1$-complete—must satisfy
   $$[G : \operatorname{Aut}(\mathcal{P}')] \;=\; 2^{\aleph_0}.$$

**Proof.**

*Part 1.* Let $\sigma \equiv \exists x_1, \dots, x_n \, \varphi(x_1, \dots, x_n)$ be an existential sentence in $\{<, =\}$, where $\varphi$ is quantifier-free.
- *Membership in $\mathrm{NP}$:* We claim $\mathcal{P} \models \sigma$ iff there exists a finite poset $(Q, <_Q)$ with $|Q| \le n$ and a map $\tau \colon \{1, \dots, n\} \to Q$ such that $(Q, <_Q) \models \varphi(\tau(1), \dots, \tau(n))$. Indeed, if $c_1, \dots, c_n \in \mathcal{P}$ witness $\sigma$, then $Q := \{c_1, \dots, c_n\}$ with the induced order has $|Q| \le n$ and satisfies $\varphi(c_1, \dots, c_n)$; conversely, by universality of $\mathcal{P}$, any finite poset $(Q, <_Q)$ embeds into $(\mathcal{P}, <)$, preserving quantifier-free formulas. Guessing $(Q, <_Q)$ and $\tau$ and verifying the poset axioms (irreflexivity, transitivity) and $\varphi(\tau(1), \dots, \tau(n))$ takes time polynomial in $|\sigma|$.
- *$\mathrm{NP}$-hardness:* Reduce $3$-SAT on Boolean variables $p_1, \dots, p_m$. Introduce $2m$ variables $x_1, y_1, \dots, x_m, y_m$, and replace every positive literal $p_i$ by the atom $(x_i < y_i)$ and every negative literal $\neg p_i$ by $\neg(x_i < y_i)$, forming a quantifier-free CNF formula $\varphi$. If $\mathcal{P} \models \exists \mathbf{x}, \mathbf{y}\, \varphi$, setting $p_i := \text{true}$ iff $x_i < y_i$ satisfies the $3$-SAT instance. Conversely, given a satisfying assignment, define a finite poset on $\{x_1, y_1, \dots, x_m, y_m\}$ by placing $x_i < y_i$ iff $p_i = \text{true}$ and leaving all other pairs incomparable (clearly transitive and irreflexive, as every chain has length $\le 2$). By universality this embeds in $\mathcal{P}$ and witnesses $\varphi$.

*Part 2.* Form the directed bipartite graph $D_{A,B} = (V_1 \sqcup V_2, E)$ with $V_1 := A \setminus B$, $V_2 := B \setminus A$, and directed edges $(u, v) \in E$ whenever $u < v$ and $(u, v) \in (V_1 \times V_2) \cup (V_2 \times V_1)$. Because $<$ is a strict partial order, $D_{A,B}$ is a directed acyclic graph (DAG): every directed walk of $k - 1$ edges visits $k$ distinct vertices in strictly increasing order and alternates between $V_1$ and $V_2$. Hence $a(A, B) \ge k$ iff $D_{A,B}$ contains a directed walk of $k - 1$ edges.
- *$\mathrm{NL} = \mathrm{UL}$ membership:* A nondeterministic logspace machine guesses a starting vertex $v_1 \in V_1 \cup V_2$ and iteratively guesses $k - 1$ outgoing edges $(v_i, v_{i+1}) \in E$, storing only the current vertex and a step counter in $O(\log |A \triangle B|)$ space. Thus $\{(A, B, k) : a(A, B) \ge k\} \in \mathrm{NL}$; by the standing house fact $\mathrm{NL} = \mathrm{UL}$, it lies in $\mathrm{UL}$.
- *Exact computation in $O(|A \triangle B|^2)$ time:* Since $D_{A,B}$ is a DAG with at most $|A \triangle B|$ vertices and at most $|A \triangle B|^2$ edges, standard dynamic programming in topological order ($\mathrm{dp}(v) := 1 + \max_{(u, v) \in E} \mathrm{dp}(u)$, with $\max \emptyset = 0$) computes $a(A, B) = \max_v \mathrm{dp}(v)$ in $O(|A \triangle B|^2)$ time, giving the exact Xue–Yang upper bound $2 a(A, B) + 1$ and disjoint lower bound $a(A, B)$.

*Part 3.* Suppose $H = \operatorname{Aut}(\mathcal{P}') \le G$ acts transitively on $\mathcal{P}$ and satisfies $[G : H] < 2^{\aleph_0}$. Because $\mathcal{P}$ is infinite, a transitive subgroup $H$ has no finite orbit on $\mathcal{P}$. By Xue–Yang's resolution of Glass's Problem 12.13 (`arXiv:2612.13409`, combining their stabilizer-product theorem with Lupini's small index theorem), every proper subgroup of $G$ of index $< 2^{\aleph_0}$ has a finite orbit on $\mathcal{P}$. Therefore $H$ cannot be proper, so $H = G$.

Since $H = G$, every finitary relation $R \in \mathcal{R}$ (say of arity $m$) is $G$-invariant on $\mathcal{P}^m$. Because $(\mathcal{P}, <)$ is the Fraïssé limit of a finite-language Fraïssé class with finitely many $m$-element structures up to isomorphism, $\operatorname{Th}(\mathcal{P}, <)$ is $\aleph_0$-categorical. By the Ryll-Nardzewski theorem, every $G$-invariant subset of $\mathcal{P}^m$ is $\emptyset$-definable in $(\mathcal{P}, <)$. Hence $\mathcal{P}'$ is a definitional expansion of $(\mathcal{P}, <)$ (and its existential theory in any finite sub-signature remains decidable—indeed definable within $\operatorname{Th}(\mathcal{P}, <)$). It follows that any proper transitive relational expansion of $(\mathcal{P}, <)$, and in particular any transitive expansion with $\Sigma^0_1$-complete existential theory, must have $[G : \operatorname{Aut}(\mathcal{P}')] = 2^{\aleph_0}$. $\square$

---

## 4. Bounded-Width Linear-Extension Complexity and Two-Arm Balanced-Pair Certification (`hexagon:2612.00879`)

### 4.1 Preliminaries on Linear Extensions and Balanced Pairs

Let $P = (X, <)$ be a finite poset of size $n = |X|$ and width $w = w(P)$ (the maximum size of an antichain in $P$). Let $e(P)$ denote the number of linear extensions of $P$. For incomparable elements $a, b \in P$, let
$$\Pr_P(a \prec b) := \frac{e(P \cup \{a < b\})}{e(P)}$$
be the fraction of uniformly random linear extensions of $P$ in which $a$ precedes $b$. A pair $(a, b)$ of incomparable elements is **$1/3$-balanced** (a *balanced pair*) if $1/3 \le \Pr_P(a \prec b) \le 2/3$. The $1/3\text{--}2/3$ conjecture asserts that every finite poset that is not a chain contains a $1/3$-balanced pair; even the width-$3$ case remains open in general.

For incomparable $a, b \in P$, define the *branch* above $b$ avoiding $a$ by
$$B(a, b) := \{z \in P : b \le z \text{ and } a \not\le z\}.$$

We recall the two main claims of `hexagon:2612.00879` (Malek, unaudited AI-authored preprint):
- **(Finite cutoff, arms of lengths $2$ and $3$):** If $a, b$ are incomparable with arms of lengths $2$ and $3$ in the branch configuration, and either $\Pr_P(a \prec b) \le 7/30$, or $\Pr_P(a \prec b) \le 1/4$ together with an extra cross-comparison, then $P$ contains a $1/3$-balanced pair (and among the marked points in the written proof).
- **(Weighted rank pooling, arbitrary finite arm lengths):** If $P$ has two arms of arbitrary finite lengths above a common chain prefix of length $h \ge 2$, every strict predecessor of $a$ is strictly below $b$, $\Pr_P(a \prec b) \le 1/2$, and the required cross-comparisons hold at offsets $d, e \ge 1$ satisfying $d e \le (h - 1)(d + e)$, then there exists $z \in B(a, b)$ such that $(a, z)$ is a $1/3$-balanced pair.

### 4.2 Theorem 5 (Bounded-Width Counting and Conditional Two-Arm Balanced-Pair Certification)

**Theorem 5 (Part 1 Unconditional; Parts 2 and 3 Conditional on `hexagon:2612.00879`).**

1. **(Unconditional: bounded-width exact counting and probabilities)** For any finite poset $P$ of size $n$ and width $w$, the number of linear extensions $e(P)$ and every comparison probability $\Pr_P(x \prec y)$ are computable in $O(w (n/w + 1)^w)$ arithmetic operations on $O(n \log n)$-bit integers (after an $O(n^{2.5})$-time Dilworth chain decomposition). In particular, for width-$3$ posets, $e(P)$ and $\Pr_P(x \prec y)$ are computable in $O(n^3)$ arithmetic operations ($O(n^4 \log n)$ bit time), contrasting with Brightwell–Winkler $\#\mathrm{P}$-completeness at unbounded width.

2. **(Conditional on `hexagon:2612.00879`: harmonic-mean threshold and $\mathrm{P}$-time branch localization on width-$3$ posets)** For positive integers $d, e$ and $h \ge 2$, the weighted rank-pooling offset condition of `hexagon:2612.00879` is equivalent to the harmonic-mean bound
   $$d e \le (h - 1)(d + e) \;\iff\; \frac{1}{d} + \frac{1}{e} \ge \frac{1}{h - 1} \;\iff\; H(d, e) := \frac{2 d e}{d + e} \le 2(h - 1).$$
   In particular, it holds unconditionally for all values of the larger offset whenever $\min(d, e) \le h - 1$. Conditionally on `hexagon:2612.00879`:
   - On any width-$3$ (or fixed-width $w$) poset $P$ containing incomparable $a, b$ satisfying the two-arm branch structural hypotheses above a common chain prefix of length $h \ge 2$ with $H(d, e) \le 2(h - 1)$ and $\Pr_P(a \prec b) \le 1/2$, a $1/3$-balanced pair $(a, z)$ is localized to the linear-size candidate set $\{(a, z) : z \in B(a, b)\}$ and an explicit witness $(a, z)$ is found in $O(|B(a, b)| \cdot w (n/w + 1)^w)$ arithmetic operations ($O(n^4)$ arithmetic operations for $w = 3$).
   - Likewise, for $(2, 3)$-arm branch configurations, verifying $\Pr_P(a \prec b) \le 7/30$ (or $\le 1/4$ plus the extra comparison) takes $O(n^3)$ arithmetic operations on width-$3$ posets and certifies a $1/3$-balanced pair in $P$.

3. **(Conditional on `hexagon:2612.00879`: single-inequality reduction and FPRAS certification at unbounded width)** Let $P$ be an arbitrary-width finite poset (where exact computation of $e(P)$ is $\#\mathrm{P}$-complete) equipped with a pair $(a, b)$ satisfying the purely order-theoretic two-arm branch hypotheses of `hexagon:2612.00879` (checkable in polynomial time from the partial order alone). Conditionally on `hexagon:2612.00879`, certifying the existence of a $1/3$-balanced pair in $P$ reduces to verifying the single probability bound $\Pr_P(a \prec b) \le 1/2$ (respectively $\le 7/30$ or $\le 1/4$ in the $(2,3)$-arm case). Whenever a strict margin $\varepsilon > 0$ holds—i.e., $\Pr_P(a \prec b) \le 1/2 - \varepsilon$ (resp. $\le 7/30 - \varepsilon$ or $\le 1/4 - \varepsilon$)—coupling this reduction with a polynomial-time almost-uniform linear-extension sampler (e.g., Bubley–Dyer) certifies the existence of a $1/3$-balanced pair with confidence $1 - \delta$ in randomized time $\mathrm{poly}(n, \varepsilon^{-1}, \log(1/\delta))$.

**Proof.**

*Part 1.* By Dilworth's theorem, $P$ partitions into $w$ chains $C_1, \dots, C_w$ of lengths $m_1, \dots, m_w$ with $\sum_{i=1}^w m_i = n$; a minimum chain partition is found in $O(n^{2.5})$ time via maximum bipartite matching on the comparability split graph of $P$. Every order ideal (down-set) $I \in \mathcal{J}(P)$ is uniquely determined by the tuple $(k_1, \dots, k_w) \in \prod_{i=1}^w \{0, \dots, m_i\}$ where $k_i := |I \cap C_i|$. By the AM–GM inequality,
$$|\mathcal{J}(P)| \;\le\; \prod_{i=1}^w (m_i + 1) \;\le\; \left(\frac{n + w}{w}\right)^w \;=\; \left(\frac{n}{w} + 1\right)^w.$$
Linear extensions of $P$ biject with saturated chains $\emptyset = I_0 \subsetneq I_1 \subsetneq \dots \subsetneq I_n = P$ in the distributive lattice $\mathcal{J}(P)$. Each $I \in \mathcal{J}(P)$ has at most $w$ immediate successors in $\mathcal{J}(P)$ (corresponding to adding the minimal element of $C_i \setminus I$ whenever all its predecessors in $P$ already lie in $I$, checkable in $O(w)$ time using precomputed cross-chain predecessor tables). Dynamic programming over the DAG $\mathcal{J}(P)$ in increasing order of $|I| = \sum_i k_i$ computes $e(P)$ in $O(w \cdot |\mathcal{J}(P)|) = O(w (n/w + 1)^w)$ additions of integers bounded by $n!$, hence of bit-length $O(n \log n)$.

For any incomparable pair $(x, y)$, let $P_{x < y}$ be the transitive closure of $P \cup \{x < y\}$. Adding order relations cannot increase the maximum antichain size, so $w(P_{x < y}) \le w(P) = w$ (indeed, the same chain partition $C_1, \dots, C_w$ remains a chain partition of $P_{x < y}$). Repeating the identical dynamic program on $P_{x < y}$ computes $e(P_{x < y})$ and hence $\Pr_P(x \prec y) = e(P_{x < y}) / e(P)$ in $O(w (n/w + 1)^w)$ arithmetic operations.

*Part 2.* Dividing $d e \le (h - 1)(d + e)$ by $d e (h - 1) > 0$ gives $\frac{1}{h - 1} \le \frac{1}{d} + \frac{1}{e}$, and multiplying by $2 d e (h - 1) / (d + e)$ gives $H(d, e) = \frac{2 d e}{d + e} \le 2(h - 1)$. If $\min(d, e) \le h - 1$, say $d \le h - 1$, then $d e \le (h - 1) e < (h - 1)(d + e)$, so the inequality holds for all $e \ge 1$.

Now assume `hexagon:2612.00879`. Under the two-arm branch hypotheses with $H(d, e) \le 2(h - 1)$ and $\Pr_P(a \prec b) \le 1/2$, the weighted rank-pooling theorem guarantees some $z \in B(a, b)$ with $1/3 \le \Pr_P(a \prec z) \le 2/3$. Computing $\Pr_P(a \prec z)$ for each $z \in B(a, b)$ via Part 1 requires at most $|B(a, b)| \le n$ calls of $O(w (n/w + 1)^w)$ arithmetic operations each, outputting an explicit $1/3$-balanced pair $(a, z)$ in $O(|B(a, b)| \cdot w (n/w + 1)^w)$ arithmetic operations ($O(n^4)$ for $w = 3$). The $(2, 3)$-arm cutoff certification follows identically from a single $O(n^3)$ computation of $\Pr_P(a \prec b)$.

*Part 3.* For an arbitrary-width poset $P$ and given $(a, b)$, verifying the structural hypotheses (incomparability of $a, b$, computing $B(a, b)$, checking that every strict predecessor of $a$ is strictly below $b$, checking a common chain prefix of length $h \ge 2$ below the two arms, and verifying cross-comparisons at offsets $d, e$ with $H(d, e) \le 2(h - 1)$) depends solely on the adjacency relation of $P$ and runs in polynomial time. Conditionally on `hexagon:2612.00879`, existence of a $1/3$-balanced pair then follows from the single inequality $\Pr_P(a \prec b) \le \tau$ ($\tau \in \{1/2, 7/30, 1/4\}$).

Suppose $\Pr_P(a \prec b) \le \tau - \varepsilon$ for some $\varepsilon > 0$. Draw $N = \lceil 8 \varepsilon^{-2} \ln(2/\delta) \rceil$ independent linear extensions of $P$ from a distribution within total variation distance $\varepsilon / 4$ of the uniform distribution on $\mathcal{L}(P)$ (achievable in time $\mathrm{poly}(n, \varepsilon^{-1}, \log(1/\delta))$ by the Bubley–Dyer Markov chain). Let $\widehat{p}$ be the empirical frequency of $\{a \prec b\}$. Its expectation satisfies $\mathbb{E}[\widehat{p}] \le \Pr_P(a \prec b) + \varepsilon/4 \le \tau - \frac{3}{4}\varepsilon$, while if $\Pr_P(a \prec b) > \tau$ then $\mathbb{E}[\widehat{p}] > \tau - \varepsilon/4$. By Hoeffding's inequality, testing $\widehat{p} \le \tau - \varepsilon/2$ accepts with probability at least $1 - \delta$ when $\Pr_P(a \prec b) \le \tau - \varepsilon$ and falsely accepts with probability at most $\delta$ when $\Pr_P(a \prec b) > \tau$. $\square$

---

## Open Questions

1. **Higher-degree power equations in $p$-evanescent varieties:** For $p \ge 3$ (as constructed in `arXiv:2612.11387`), $p$-step graded nilpotent extensions $A(N, 0, 0) \in \mathcal{V}_f(K)$ allow $x^p = c$ to encode arbitrary homogeneous degree-$p$ systems directly without quadraticization. Does $p$-evanescence yield tighter existential-rank or variable-count bounds for $\mathrm{H10}(\mathbb{Q})$ than quadraticization at $p = 2$?
2. **Mixed-characteristic all-SC local rings:** Theorem 2(2) resolves $\mathrm{H10}(k \ltimes V) \equiv_m \mathrm{H10}(k)$ for split (equicharacteristic) all-SC local rings. For an arbitrary non-split mixed-characteristic local ring $(W, \mathfrak{m})$ with $\mathfrak{m}^2 = 0$ and infinite imperfect residue field $k$ of characteristic $p > 0$, does $\mathrm{H10}(W)$ always reduce to $\mathrm{H10}(k)$ (or to the existential theory of $W_2(k)$)?
3. **Non-principal regular ideals in amalgamations:** Theorem 3 establishes $\mathrm{H10}(R) \le_m \mathrm{H10}_{\mathrm{res}}(K_0; (0, r))$ for proper principal regular ideals $J = r R$. Does the same existential interpretation hold for arbitrary finitely generated regular ideals $J = (r_1, \dots, r_k) R$ (for example, non-principal ideals in Dedekind domains $\mathcal{O}_K$ of class number $> 1$)?
4. **Constructive witness extraction at unbounded width:** In Theorem 5(3), conditional on `hexagon:2612.00879`, FPRAS certifies the *existence* of a $1/3$-balanced pair $(a, z)$ on $B(a, b)$ from a single probability estimate $\Pr_P(a \prec b) \le 1/2 - \varepsilon$. Can one locate the specific witness $z \in B(a, b)$ in $O(\log |B(a, b)|)$ probability-estimation queries via binary search along the arm?

---

## References and Credits

- **R. Varro**, *On $p$-th order vanishing Peirce polynomials*, `arXiv:2612.11387v1` (2026).
- **O. H. Taha**, *On SC-ideals of Commutative Rings*, `arXiv:2612.12189v1` (2026).
- **G. Xue, J. Yang**, *Stabilizer products and transitive subgroups of the random poset*, `arXiv:2612.13409v1` (2026).
- **A. K. Malek**, *Balanced pairs in two-arm poset branches: finite cutoffs and weighted rank pooling*, `hexagon:2612.00879v1` (2026; unaudited AI-authored preprint; used strictly in conditional Parts 2–3 of Theorem 5).
- **M. Bhargava, A. Burungale**, *Hilbert's tenth problem over $\mathbb{Q}$* (`arXiv:2611.16130`) and *Hilbert's tenth problem over totally real number fields* (`arXiv:2612.08971`).
- **G. Brightwell, P. Winkler**, *Counting linear extensions*, Order **8** (1991), 225–242.
- **R. Bubley, M. Dyer**, *Faster random generation of linear extensions*, Discrete Mathematics **201** (1999), 81–88.
