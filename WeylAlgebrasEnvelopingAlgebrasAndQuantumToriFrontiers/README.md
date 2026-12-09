# Weyl Algebras, Universal Enveloping Algebras, and Quantum Tori: Constant-Free Undecidability, Augmentation Collapse, and Structural Dichotomies

This document establishes a unified suite of decidability and undecidability theorems for three foundational families of noncommutative algebras—**Weyl algebras** $A_n(R)$, **universal enveloping algebras** $U(\mathfrak{g})$, and **quantum tori** $T_{\mathbf{q}}(K)$—contrasting constant-free equational solvability $\mathrm{Eq}(A)$, equational solvability with generator constants $\mathrm{Eq}(A; \mathbf{g})$, and finite-dimensional central quotients.

Headline results:
1. **Constant-Free $\Sigma^0_1$-Completeness for All Weyl Algebras $A_n(R)$ ($n \ge 1$) in Characteristic $0$ (Theorems 1.2, 1.3, 1.4):**
   - For **every** $n \ge 1$ and **every** commutative unital ring $R$ with $\operatorname{char}(R) = 0$ (i.e., $R \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$), **constant-free** $\mathrm{Eq}(A_n(R))$ (with zero constants beyond $\mathbb{Z}$) is **$\Sigma^0_1$-hard** via a single $R$-independent reduction, and **$\Sigma^0_1$-complete** for $R \in \{\mathbb{Z}, \mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$—in stark contrast to the decidability of $\mathrm{H10}(\mathbb{C})$, $\mathrm{Eq}(M_k(\mathbb{C}))$, and $\mathrm{Eq}(\mathrm{SL}_k(\mathbb{C}))$.
   - The proof for general $n \ge 1$ is completely self-contained (requiring neither the Dixmier Conjecture nor Riemann–Hurwitz), combining elementary dimension growth ($\Theta(N^{2n+1})$ vs. $O(N^{2n})$), simplicity of $A_k(\overline{K})$, and iterated differentiation $X_1^k \delta_1^k(u) = C_k u$.
   - For $n = 1$, we also prove **Constant-Free Centralizer Rigidity** (Theorem 1.3): for every field $K$ of characteristic $0$ and any $X, D \in A_1(K)$ with $[D, X] = 1$, automatically $C_{A_1(K)}(X) = K[X]$ and $C_{A_1(K)}(X, D) = K$.
2. **Positive-Characteristic Weyl Algebras $A_n(K)$ ($\operatorname{char} K = p > 0$) (Theorem 1.5):**
   - **With constants:** $\mathrm{Eq}(A_n(K); \mathbf{x}, \boldsymbol{\partial})$ remains **$\Sigma^0_1$-hard** for every field $K$ of characteristic $p > 2$ (and for $K = \mathbb{F}_{2^k}$ when $p = 2$), via the central polynomial ring $Z(A_n(K)) = K[x_1^p, \dots, \partial_n^p]$.
   - **Finite-dimensional central quotients vs. domain obstruction:** Every $K$-rational central quotient $A_n(K)/\ker(\chi) A_n(K) \cong M_{p^n}(K)$ has **decidable** $\mathrm{Eq}$ (even with constants) over $\mathbb{F}_q$ and $\overline{\mathbb{F}}_p$; however, $M_{p^n}(K)$ does not embed in the domain $A_n(K)$, obstructing any naive retraction-based decidability proof for constant-free $\mathrm{Eq}(A_n(K))$.
   - **Positive-Characteristic Centralizer Rigidity:** For every field $K$ of characteristic $p > 0$ and any $X, D \in A_1(K)$ with $[D, X] = 1$, automatically $C_{A_1(K)}(X, D) = Z(A_1(K)) = K[x^p, \partial^p]$ and $T := X^p \in Z(A_1(K)) \setminus \overline{K}$; for $p > 2$, the Pell equation $Y_1^2 - (T^2 - 1) Y_2^2 = 1$ in $Z(A_1(K))$ defines precisely $\{(\pm x_n(T), \pm y_n(T)) : n \in \mathbb{Z}_{\ge 0}\}$, giving a constant-free positive existential interpretation of $(\mathbb{Z}_{\ge 0}; +, \mid)$ in $A_1(K)$.
3. **Complete Classification for Universal Enveloping Algebras $U(\mathfrak{g})$ in Characteristic $0$ (Theorems 2.1, 2.2, 2.3, Corollary 2.4):**
   - **Augmentation Collapse (Theorem 2.1):** For **every** Lie algebra $\mathfrak{g}$ (abelian or non-abelian, arbitrary dimension) over **every** commutative unital ring $R$, the counit $\varepsilon \colon U(\mathfrak{g}) \twoheadrightarrow R$ gives a ring retraction onto $R$, so **constant-free $\mathrm{Eq}(U(\mathfrak{g}))$ has the exact same YES-instances as $\mathrm{H10}(R)$** (hence is **decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p, \mathbb{F}_q, \overline{\mathbb{F}}_p$).
   - **With Basis Constants (Theorem 2.2):** For every finite-dimensional Lie algebra $\mathfrak{g}$ over any field $K$ of characteristic $0$, $\mathrm{Eq}(U(\mathfrak{g}); e_1, \dots, e_d)$ is equivalent to $\mathrm{H10}(K)$ if $\dim(\mathfrak{g}) = 0$, and **$\Sigma^0_1$-hard** for every $\dim(\mathfrak{g}) \ge 1$ (**$\Sigma^0_1$-complete** for $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$).
   - **Direct Verma-Module / Differential-Operator Proof (Theorem 2.3):** For semisimple Lie algebras over algebraically closed $K$ of characteristic $0$ (as well as $\mathfrak{aff}_1$ and $2$-step nilpotent Lie algebras), we give a direct ODE proof via highest-root Verma modules that requires no Pell equations.
   - **Central-Quotient Phase Transition (Corollary 2.4):** For the Heisenberg algebra $\mathfrak{h}_3$, constant-free $\mathrm{Eq}(U(\mathfrak{h}_3)/(z - \lambda))$ over $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$ is **decidable** at $\lambda = 0$ and **$\Sigma^0_1$-complete** for every $\lambda \in K^\times$.
4. **Sharp Commutative vs. Noncommutative Dichotomy for Quantum Tori $T_{\mathbf{q}}(K)$ (Theorems 3.2, 3.3, Corollary 3.4):**
   - Using a **4-line Laurent-unit proof** of $\Sigma^0_1$-hardness of $\mathrm{H10}(K[t, t^{-1}]; t)$ (Lemma 3.1) and coset decomposition in $\mathbb{Z}^n / \mathbb{Z}\mathbf{a}$, we prove for **every** $n \ge 2$, **every** field $K$ of characteristic $0$, and **every** quantum torus $T_{\mathbf{q}}(K) = K\langle x_1^{\pm 1}, \dots, x_n^{\pm 1} \mid x_j x_i = q_{ij} x_i x_j \rangle$:
     - if $q_{ij} = 1$ for all $i, j$ ($T_{\mathbf{q}}(K)$ commutative), then **constant-free $\mathrm{Eq}(T_{\mathbf{q}}(K)) \equiv_{\mathrm m} \mathrm{H10}(K)$** (**decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$);
     - if $q_{ij} \neq 1$ for at least one pair $(i, j)$ ($T_{\mathbf{q}}(K)$ noncommutative—**whether roots of unity or not!**), then **constant-free $\mathrm{Eq}(T_{\mathbf{q}}(K))$ is $\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** for computable $\mathbf{q}$ over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$).
   - **Root-of-Unity vs. Non-Root-of-Unity Quotient Dichotomy (Theorem 3.3):** For $n = 2$, $T_q(K)$ has finite-dimensional central quotients $T_q(K)/(x^m - \alpha, y^m - \beta)$ (with decidable $\mathrm{Eq}$ over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$) if and only if $q$ is a root of unity of order $m$, whereas when $q$ is not a root of unity $T_q(K)$ is simple and every unit solution of $Y X = q X Y$ induces an automorphism of $T_q(K)$.

Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published theorems (DPRM / Matiyasevich's theorem, Riemann–Hurwitz, Denef 1978/1979, Pheidas 1987 / Videla 1994, Harish-Chandra isomorphism, and quantifier elimination for $\mathrm{ACF}_0, \mathrm{ACF}_p, \mathrm{RCF}, \mathbb{Q}_p$);
- **`[OPEN]`**: open problem.

---

### Notation and Decision Problems

For an associative unital ring $A$ and a finite tuple of distinguished constants $\mathbf{g} = (g_1, \dots, g_r) \in A^r$:
- $\mathrm{Eq}(A; \mathbf{g})$ denotes the decision problem: given a finite system of noncommutative polynomial equations $P_1(\mathbf{g}, \mathbf{u}) = \dots = P_m(\mathbf{g}, \mathbf{u}) = 0$ with coefficients in $\mathbb{Z}$, decide whether there exists $\mathbf{u} \in A^s$ solving all equations in $A$.
- **Constant-free** $\mathrm{Eq}(A)$ is the case $r = 0$ (coefficients in $\mathbb{Z}$ only, no parameters from $A$).
- For a commutative ring $R$, $\mathrm{H10}(R) := \mathrm{Eq}(R)$ and $\mathrm{H10}(R; \mathbf{g}) := \mathrm{Eq}(R; \mathbf{g})$.
- For $a, b \in A$, we write $[a, b] := a b - b a$ and $C_A(S) := \{a \in A : [a, s] = 0 \text{ for all } s \in S\}$.

---

## 1. Weyl Algebras $A_n(R)$ ($n \ge 1$): Characteristic-$0$ Constant-Free Universality vs. Positive Characteristic

For any commutative unital ring $R$ and integer $n \ge 1$, the $n$-th Weyl algebra over $R$ is
$$A_n(R) := R\langle x_1, \dots, x_n, \partial_1, \dots, \partial_n \mid [\partial_i, x_j] = \delta_{ij},\; [x_i, x_j] = [\partial_i, \partial_j] = 0 \rangle.$$
It is a free $R$-module with PBW basis $\{ x^\alpha \partial^\beta : \alpha, \beta \in \mathbb{Z}_{\ge 0}^n \}$.

### 1.1 PBW Centralizers and With-Constants Universality in Characteristic $0$

**Lemma 1.1 (PBW Centralizers in Characteristic $0$) `[PROVED]`.**
*Let $R$ be a $\mathbb{Z}$-torsion-free commutative unital ring and $n \ge 1$. Then:*
1. *$C_{A_n(R)}(x_1, \dots, x_n) = R[x_1, \dots, x_n]$, and $[\partial_i, f] = \frac{\partial f}{\partial x_i}$ for all $f \in R[x_1, \dots, x_n]$ and $1 \le i \le n$;*
2. *$C_{A_n(R)}(x_1, \dots, x_n, \partial_1, \dots, \partial_n) = Z(A_n(R)) = R$.*

*Proof.*
For any $1 \le i \le n$, $\mathrm{ad}(\partial_i) = [\partial_i, -]$ is an $R$-derivation of $A_n(R)$ sending $x_j \mapsto \delta_{ij}$, so by induction on degree $[\partial_i, f] = \frac{\partial f}{\partial x_i}$ for all $f \in R[x_1, \dots, x_n]$. Similarly, $[-, x_i]$ is an $R$-derivation sending $\partial_j \mapsto \delta_{ij}$, so $[\partial^\beta, x_i] = \beta_i \partial^{\beta - e_i}$ for all $\beta \in \mathbb{Z}_{\ge 0}^n$ (interpreting $\beta_i \partial^{\beta - e_i} = 0$ when $\beta_i = 0$). Writing an arbitrary $a \in A_n(R)$ uniquely as $a = \sum_{\beta \in \mathbb{Z}_{\ge 0}^n} f_\beta(x) \partial^\beta$ with $f_\beta \in R[x_1, \dots, x_n]$, we have
$$[a, x_i] = \sum_{\beta : \beta_i \ge 1} \beta_i f_\beta(x) \partial^{\beta - e_i}.$$
If $[a, x_i] = 0$ for all $1 \le i \le n$, then by PBW uniqueness $\beta_i f_\beta(x) = 0$ whenever $\beta_i \ge 1$. Since $R$ is $\mathbb{Z}$-torsion-free, $f_\beta = 0$ for all $\beta \neq 0$, so $a = f_0(x) \in R[x_1, \dots, x_n]$. If in addition $[\partial_i, a] = \frac{\partial f_0}{\partial x_i} = 0$ for all $i$, then again by $\mathbb{Z}$-torsion-freeness of $R$, every positive-degree coefficient of $f_0$ vanishes, so $a \in R$. $\blacksquare$

**Theorem 1.2 (With-Constants Universality for $A_n(R)$ in Characteristic $0$) `[PROVED-MOD-CITED]`.**
*Let $n \ge 1$.*
1. *For every $\mathbb{Z}$-torsion-free commutative unital ring $R$, the algebraic PDE solvability problem $\mathrm{H10}^{\mathrm{PDE}}(R[x_1, \dots, x_n]; x_1, \dots, x_n)$ reduces computably to $\mathrm{Eq}(A_n(R); x_1, \dots, x_n, \partial_1, \dots, \partial_n)$.*
2. *There is a computable map $G \mapsto \mathcal{W}^{(n)}_G$ from finite Diophantine systems over $\mathbb{Z}$ to finite systems of equations in $\mathbb{Z}\langle x_1, \dots, x_n, \partial_1, \dots, \partial_n, \mathbf{u} \rangle$ such that, for **every** commutative unital ring $R$ with $\operatorname{char}(R) = 0$ (i.e., $R \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$), $\mathcal{W}^{(n)}_G$ is solvable in $A_n(R)$ if and only if $G$ has an integer solution. In particular, $\mathrm{Eq}(A_n(R); \mathbf{x}, \boldsymbol{\partial})$ is **$\Sigma^0_1$-hard** for every such $R$, and **$\Sigma^0_1$-complete** for $R \in \{\mathbb{Z}, \mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.*

*Proof.*
(1) Given a finite system of algebraic PDEs in unknowns $u_1, \dots, u_s \in R[x_1, \dots, x_n]$, introduce auxiliary unknowns for all partial derivatives $\partial^\alpha u_j$ occurring in the system, impose $[u_j, x_i] = 0$ ($1 \le i \le n$) to restrict each $u_j$ to $C_{A_n(R)}(\mathbf{x}) = R[\mathbf{x}]$ by Lemma 1.1(1), and replace each $\partial/\partial x_i$ inductively by $[\partial_i, -]$.

(2) Given $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, let $\mathcal{W}^{(n)}_G$ have unknowns $(c_j^\sigma, u_j^\sigma, v_j^\sigma)$ ($1 \le j \le s$, $\sigma \in \{+, -\}$) subject to:
- $[c_j^\sigma, x_i] = [\partial_i, c_j^\sigma] = 0$ and $[u_j^\sigma, x_i] = [v_j^\sigma, x_i] = 0$ ($1 \le i \le n$);
- $x_1 [\partial_1, u_j^\sigma] = c_j^\sigma u_j^\sigma$ and $u_j^\sigma - 1 = (x_1 - 1) v_j^\sigma$;
- $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$.

If $G(m_1, \dots, m_s) = 0$ has a solution in $\mathbb{Z}^s$, write $m_j = a_j - b_j$ ($a_j, b_j \in \mathbb{Z}_{\ge 0}$); then $c_j^+ = a_j$, $u_j^+ = x_1^{a_j}$, $v_j^+ = \sum_{k=0}^{a_j - 1} x_1^k$ (and similarly for $b_j$) solve $\mathcal{W}^{(n)}_G$ in $A_n(\mathbb{Z})$, hence in $A_n(R)$ via $\mathbb{Z} \to R$.

Conversely, suppose $\mathcal{W}^{(n)}_G$ has a solution in $A_n(R)$. Since $R \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$, the multiplicative set $S = \mathbb{Z} \setminus \{0\}$ does not contain $0$ in $R$, so $S^{-1} R \neq 0$ has a maximal ideal whose contraction is a prime ideal $\mathfrak{p} \subset R$ with $\operatorname{char}(R/\mathfrak{p}) = 0$. Let $K := \operatorname{Frac}(R/\mathfrak{p})$ (a field of characteristic $0$), and apply the induced ring homomorphism $\pi \colon A_n(R) \to A_n(K)$ sending $x_i \mapsto x_i$, $\partial_i \mapsto \partial_i$. By Lemma 1.1 applied to $K$, $\pi(c_j^\sigma) \in K$ and $\pi(u_j^\sigma), \pi(v_j^\sigma) \in K[x_1, \dots, x_n]$ satisfy $x_1 \frac{\partial \pi(u_j^\sigma)}{\partial x_1} = \pi(c_j^\sigma) \pi(u_j^\sigma)$ and $\pi(u_j^\sigma) - 1 = (x_1 - 1) \pi(v_j^\sigma)$. Evaluating the second equation at $x_1 = 1$ gives $\pi(u_j^\sigma)(1, x_2, \dots, x_n) = 1$, so $\pi(u_j^\sigma) \neq 0$. Expanding $\pi(u_j^\sigma) = \sum_{k=0}^d a_k(x_2, \dots, x_n) x_1^k$ and letting $r = \min\{k : a_k \neq 0\}$, comparing the $x_1^r$-coefficient yields $r a_r = \pi(c_j^\sigma) a_r$ in the integral domain $K[x_2, \dots, x_n]$, hence $\pi(c_j^\sigma) = r \in \mathbb{Z}_{\ge 0}$. Then $m_j := \pi(c_j^+) - \pi(c_j^-) \in \mathbb{Z}$ solves $G(\mathbf{m}) = 0$ in $K$, hence in $\mathbb{Z}$. Thus $\Sigma^0_1$-hardness follows from Matiyasevich's theorem.

For the $\Sigma^0_1$ upper bound when $R \in \{\mathbb{Z}, \mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$: a finite system in $A_n(R)$ has a solution iff there exists $d \in \mathbb{Z}_{\ge 0}$ such that a solution exists with PBW-basis support in $\{(\alpha, \beta) : |\alpha| + |\beta| \le d\}$; for each fixed $d$, equating PBW coefficients yields a finite polynomial system over $\mathbb{Z}$ in the $R$-coefficients, whose solvability in $R$ is $\Sigma^0_1$ (for $\mathbb{Z}, \mathbb{Q}$) or decidable (for $\overline{\mathbb{Q}}, \mathbb{C}$ by $\mathrm{ACF}_0$, $\mathbb{R}$ by Tarski, $\mathbb{Q}_p$ by Ax–Kochen–Ershov/Macintyre). Dovetailing over $d \ge 0$ gives a $\Sigma^0_1$ procedure. $\blacksquare$

---

### 1.2 Constant-Free Centralizer Rigidity in $A_1(K)$

Before proving constant-free $\Sigma^0_1$-completeness for all $A_n(R)$ ($n \ge 1$) by an elementary dimension-growth method, we record a sharp structural rigidity theorem for $A_1(K)$ that explains why the single constant-free equation $[D, X] = 1$ forces $C_{A_1(K)}(X) = K[X]$ automatically—ruling out all higher-genus elliptic centralizers.

**Theorem 1.3 (Constant-Free Centralizer Rigidity in $A_1(K)$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$, and let $X, D \in A_1(K)$ satisfy $[D, X] = 1$. Then:*
$$C_{A_1(K)}(X) = K[X] \qquad \text{and} \qquad C_{A_1(K)}(X) \cap C_{A_1(K)}(D) = K.$$

*Proof.*
Replacing $K$ by an algebraic closure $\overline{K}$, we have $A_1(K) \subseteq A_1(\overline{K}) = A_1(K) \otimes_K \overline{K}$; since $1, X, X^2, \dots$ are $K$-linearly independent (applying $\mathrm{ad}(D)^m$ to $\sum_{i=0}^m a_i X^i = 0$ gives $m! a_m = 0$), $\overline{K}[X] \cap A_1(K) = K[X]$. Thus we may assume $K = \overline{K}$. Also the second equality follows immediately from the first: if $f(X) \in K[X]$ satisfies $[D, f(X)] = f'(X) = 0$, then $f \in K$.

*Step 1: Associated graded of $C := C_{A_1(K)}(X)$.* Equip $A_1(K)$ with the total-degree filtration $\mathcal{F}_m := \operatorname{span}_K\{x^i \partial^j : i + j \le m\}$, whose associated graded is the UFD $\mathrm{gr}(A_1(K)) = K[\bar x, \bar\partial]$. In particular $A_1(K)$ is a domain and $\deg(ab) = \deg(a) + \deg(b)$. For $a \in \mathcal{F}_m, b \in \mathcal{F}_d$, $[a, b] \in \mathcal{F}_{m+d-2}$ has image in $\mathrm{gr}_{m+d-2}(A_1(K))$ equal to the Poisson bracket $\{\mathrm{gr}(a), \mathrm{gr}(b)\} = \mathrm{gr}(a)_{\bar\partial} \mathrm{gr}(b)_{\bar x} - \mathrm{gr}(a)_{\bar x} \mathrm{gr}(b)_{\bar\partial}$.

Since $[D, X] = 1 \neq 0$, $X \notin K$, so $d := \deg(X) \ge 1$. Write $\bar X := \mathrm{gr}(X) = c H^r$ with $c \in K^\times$, $r \ge 1$ maximal, and $H \in K[\bar x, \bar\partial]$ homogeneous of degree $e := d/r \ge 1$. For any $a \in C \setminus \{0\}$ of degree $m \ge 1$, $[a, X] = 0$ implies $\{F, \bar X\} = 0$ where $F := \mathrm{gr}(a)$. By Euler's homogeneous function theorem, $m F = \bar x F_{\bar x} + \bar\partial F_{\bar\partial}$ and $d \bar X = \bar x \bar X_{\bar x} + \bar\partial \bar X_{\bar\partial}$, whence
$$m F \bar X_{\bar x} = \bar x F_{\bar x} \bar X_{\bar x} + \bar\partial F_{\bar\partial} \bar X_{\bar x} = \bar x F_{\bar x} \bar X_{\bar x} + \bar\partial F_{\bar x} \bar X_{\bar\partial} = d \bar X F_{\bar x},$$
so $\frac{\partial}{\partial \bar x}(F^d / \bar X^m) = 0$, and similarly $\frac{\partial}{\partial \bar\partial}(F^d / \bar X^m) = 0$. Since $\operatorname{char}(K) = 0$, $F^d = \lambda \bar X^m = \lambda c^m H^{rm}$ for some $\lambda \in K^\times$. Factoring $H = \prod_j p_j^{b_j}$ into pairwise non-associate irreducibles in $K[\bar x, \bar\partial]$, maximality of $r$ gives $\gcd_j(b_j) = 1$. Comparing valuations gives $v_q(F) = 0$ for $q \nmid H$ and $e \cdot v_{p_j}(F) = m b_j$, so $e \mid m$ and $F = \mu H^{m/e}$ for some $\mu \in K^\times$.

*Step 2: $C$ is a commutative domain, finite free over $K[X]$.* Let $S := \{\deg(a)/e : a \in C \setminus \{0\}\} \subseteq \mathbb{Z}_{\ge 0}$, an additive submonoid containing $r = d/e$. Set $g := \gcd(S) \mid r$ and $t := r/g \ge 1$. For each $j \in \{0, \dots, t-1\}$, pick $b_j \in C \setminus \{0\}$ of minimal degree with $\deg(b_j)/e \equiv j g \pmod r$ (with $b_0 = 1$). By induction on $\deg(a)$, subtracting $K[X]$-multiples of $b_j$ to cancel leading terms shows $C = \sum_{j=0}^{t-1} K[X] b_j$, and the $b_j$ are $K[X]$-linearly independent because nonzero terms $f_j(X) b_j$ have pairwise distinct degrees modulo $d = re$. Thus $C$ is a free $K[X]$-module of rank $t$, so $D_C := C \otimes_{K[X]} K(X)$ is a division ring of dimension $t$ over $K(X)$. Define the homomorphism $v \colon D_C^\times \to \mathbb{Z}$ by $v(a / f(X)) := (\deg f(X) - \deg a)/e$. Since $g = \gcd(S)$, there exist $u_1, u_2 \in C \setminus \{0\}$ with $(\deg u_1 - \deg u_2)/e = g$; then $z := u_1 u_2^{-1} \in D_C^\times$ has $v(z) = -g$. The elements $1, z, \dots, z^{t-1}$ have pairwise distinct valuations modulo $r = t g = v(K(X)^\times)$, so they are $K(X)$-linearly independent. Since $\dim_{K(X)} D_C = t$, we obtain $D_C = K(X)[z]$, which is a field! Hence $C \subseteq L := D_C$ is a commutative integral domain, finite (and integral) over $K[X]$, with $[L : K(X)] = t$.

*Step 3: $\delta := \mathrm{ad}(D)$ preserves the normalization $\widetilde C$.* By the Jacobi identity, $[X, [D, u]] = [[X, D], u] + [D, [X, u]] = 0$ for all $u \in C$, so $\delta(C) \subseteq C$ with $\delta(X) = 1$. Extend $\delta$ to a $K$-derivation of $L$, and let $\widetilde C$ be the integral closure of $C$ (equivalently, of $K[X]$) in $L$. Since $K[X]$ is a PID and $L/K(X)$ is finite separable, $\widetilde C$ is a Dedekind domain and a finitely generated $K[X]$-module, so there exists a nonzero conductor element $f \in C$ with $f \widetilde C \subseteq C$. Fix any nonzero prime ideal $\mathfrak{P} \subset \widetilde C$, with DVR $\mathcal{O}_v = \widetilde C_{\mathfrak{P}}$, valuation $v$, and uniformizer $\pi \in \mathfrak{P} \setminus \mathfrak{P}^2$. Since $\widetilde C$ is finitely generated over $K[X]$, $M_0 := \min\{v(\delta(y)) : y \in \mathcal{O}_v\} > -\infty$. Because $K = \overline{K}$, $\mathcal{O}_v / \mathfrak{P} \mathcal{O}_v = K$, so every $y \in \mathcal{O}_v$ has the form $y = \lambda + \pi w$ ($\lambda \in K$, $w \in \mathcal{O}_v$), giving $\delta(y) = \delta(\pi) w + \pi \delta(w)$ and hence $v(\delta(y)) \ge \min(v(\delta(\pi)), 1 + M_0)$. Therefore $v(\delta(\pi)) = M_0$. Suppose for contradiction that $M_0 = -k < 0$ ($k \ge 1$). For every $x = u \pi^m \in L^\times$ ($u \in \mathcal{O}_v^\times$, $m \neq 0$), $\delta(x) = \delta(u)\pi^m + m u \pi^{m-1}\delta(\pi)$ has $v(\delta(u)\pi^m) \ge m - k > m - 1 - k = v(m u \pi^{m-1}\delta(\pi))$ (as $\operatorname{char} K = 0$), so $v(\delta(x)) = v(x) - (k + 1)$. Choosing $q \ge 1$ such that $v(f \pi^q) = v(f) + q \not\equiv 0 \pmod{k + 1}$, we have $f \pi^q \in f \widetilde C \subseteq C$, hence $\delta^m(f \pi^q) \in C \subseteq \mathcal{O}_v$ for all $m \ge 0$, yet $v(\delta^m(f \pi^q)) = v(f) + q - m(k + 1) < 0$ for large $m$, contradiction. Thus $M_0 \ge 0$ for every $\mathfrak{P}$, so $\delta(\widetilde C) \subseteq \widetilde C$.

*Step 4: Unramifiedness and Riemann–Hurwitz.* For any nonzero prime $\mathfrak{P} \subset \widetilde C$ lying over $(X - \lambda) \subset K[X]$ ($\lambda \in K$), write $X - \lambda = u \pi^{e_{\mathfrak{P}}}$ in $\widetilde C_{\mathfrak{P}}$ ($u \in \widetilde C_{\mathfrak{P}}^\times$, $e_{\mathfrak{P}} \ge 1$). Applying $\delta$ gives
$$1 = \delta(X - \lambda) = \delta(u) \pi^{e_{\mathfrak{P}}} + e_{\mathfrak{P}} u \pi^{e_{\mathfrak{P}} - 1} \delta(\pi).$$
If $e_{\mathfrak{P}} \ge 2$, the right-hand side lies in $\pi \widetilde C_{\mathfrak{P}}$, contradicting $1 \notin \pi \widetilde C_{\mathfrak{P}}$. Hence $e_{\mathfrak{P}} = 1$ for every finite prime $\mathfrak{P}$. Let $\overline{Y} \to \mathbb{P}^1_K$ be the degree-$t$ morphism of smooth projective curves corresponding to $K(X) \hookrightarrow L$. Ramification can occur only at the $s \ge 1$ points $P_1, \dots, P_s \in \overline{Y}$ over $\infty$, with $\sum_{i=1}^s e_i = t$. By the Riemann–Hurwitz formula (in characteristic $0$),
$$-2 \le 2 g(\overline{Y}) - 2 = -2t + \sum_{i=1}^s (e_i - 1) = -t - s \le -t - 1,$$
forcing $t = 1$. Therefore $L = K(X)$ and $K[X] \subseteq C \subseteq \widetilde C = K[X]$, i.e., $C = K[X]$. $\blacksquare$

---

### 1.3 Constant-Free $\Sigma^0_1$-Completeness of $\mathrm{Eq}(A_n(R))$ for All $n \ge 1$

We now prove constant-free $\Sigma^0_1$-completeness for **all** $n \ge 1$ simultaneously, by a completely elementary argument that requires neither Riemann–Hurwitz nor the Dixmier Conjecture.

**Theorem 1.4 (Constant-Free $\Sigma^0_1$-Completeness of $\mathrm{Eq}(A_n(R))$ for All $n \ge 1$) `[PROVED-MOD-CITED]`.**
*For every integer $n \ge 1$, there is a computable map $G \mapsto \mathcal{E}^{(n)}_G$ from finite Diophantine systems over $\mathbb{Z}$ to finite **constant-free** systems of ring equations over $\mathbb{Z}$ such that, for **every** commutative unital ring $R$ with $\operatorname{char}(R) = 0$ (i.e., $R \otimes_{\mathbb{Z}} \mathbb{Q} \neq 0$), $\mathcal{E}^{(n)}_G$ is solvable in $A_n(R)$ if and only if $G$ has an integer solution. Consequently, constant-free $\mathrm{Eq}(A_n(R))$ is **$\Sigma^0_1$-hard** for every such $R$, and **$\Sigma^0_1$-complete** for $R \in \{\mathbb{Z}, \mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.*

*Proof.*
Given $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, let $\mathcal{E}^{(n)}_G$ have unknowns $X_1, \dots, X_n, D_1, \dots, D_n$ and $(c_j^\sigma, u_j^\sigma, v_j^\sigma)$ ($1 \le j \le s$, $\sigma \in \{+, -\}$), subject to:
1. $[D_i, X_k] = \delta_{ik}$, $[X_i, X_k] = 0$, $[D_i, D_k] = 0$ ($1 \le i, k \le n$);
2. for each $1 \le j \le s$ and $\sigma \in \{+, -\}$:
   - $[X_i, c_j^\sigma] = [D_i, c_j^\sigma] = 0$ for all $1 \le i \le n$;
   - $[X_i, u_j^\sigma] = [X_i, v_j^\sigma] = 0$ for all $1 \le i \le n$, and $[D_i, u_j^\sigma] = [D_i, v_j^\sigma] = 0$ for all $2 \le i \le n$;
   - $X_1 [D_1, u_j^\sigma] = c_j^\sigma u_j^\sigma$ and $u_j^\sigma - 1 = (X_1 - 1) v_j^\sigma$;
3. $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$.

*Completeness.* Any integer solution $m_j = a_j - b_j$ ($a_j, b_j \in \mathbb{Z}_{\ge 0}$) lifts to a solution in $A_n(\mathbb{Z}) \to A_n(R)$ via $X_i = x_i$, $D_i = \partial_i$, $c_j^+ = a_j$, $u_j^+ = x_1^{a_j}$, $v_j^+ = \sum_{k=0}^{a_j - 1} x_1^k$ (and similarly for $b_j$).

*Soundness.* Suppose $\mathcal{E}^{(n)}_G$ has a solution in $A_n(R)$. As in Theorem 1.2, pick a prime ideal $\mathfrak{p} \subset R$ with $\operatorname{char}(R/\mathfrak{p}) = 0$, let $K := \overline{\operatorname{Frac}(R/\mathfrak{p})}$ (an algebraically closed field of characteristic $0$), and map the solution into $A_n(K)$ via $A_n(R) \to A_n(K)$. We show that every $c_j^\sigma \in \mathbb{Z}_{\ge 0}$ in $A_n(K)$.

*Step 1 (Units and polynomial growth of $A_n(K)$).* The total-degree filtration $\mathcal{F}_m = \operatorname{span}_K\{x^\alpha \partial^\beta : |\alpha| + |\beta| \le m\}$ has associated graded $K[\bar x_1, \dots, \bar x_n, \bar\partial_1, \dots, \bar\partial_n]$ and $\dim_K(\mathcal{F}_m) = \binom{m + 2n}{2n} = O(m^{2n})$. Hence $A_n(K)$ is a domain, $A_n(K)^\times = K^\times$, and for every finite-dimensional subspace $W \subseteq A_n(K)$, $\dim_K(W^N) = O(N^{2n})$ as $N \to \infty$.

*Step 2 (Simplicity and tensor embeddings).* For every $k \ge 0$, $A_k(K)$ is simple with center $K$ (any nonzero ideal $I \trianglelefteq A_k(K)$ contains a nonzero element of minimal $\partial$-degree and minimal $x$-degree; applying $[-, x_i]$ and $[\partial_i, -]$ forces it into $K^\times$). If $B$ is any simple $K$-algebra with $Z(B) = K$ and $S$ is any $K$-algebra, every nonzero two-sided ideal $J \trianglelefteq S \otimes_K B$ contains a nonzero element of $S \otimes 1$ (take $w = \sum_{r=1}^t s_r \otimes b_r \in J \setminus \{0\}$ of minimal length $t$ with $s_r$ $K$-linearly independent; since $B b_1 B = B$, we may replace $b_1$ by $1$ without increasing $t$; then $[1 \otimes b, w] = \sum_{r=2}^t s_r \otimes [b, b_r] \in J$ has length $< t$, hence $= 0$ for all $b \in B$, forcing $b_r \in Z(B) = K$ and $t = 1$). Consequently, if $S, B \subseteq A_n(K)$ commute and $B \cong A_k(K)$, the multiplication map $S \otimes_K B \to A_n(K)$ is injective.

By the universal property and simplicity of $A_k(K)$, the subalgebras $B := K\langle X_1, \dots, X_n, D_1, \dots, D_n \rangle \cong A_n(K)$ and $B' := K\langle X_2, \dots, X_n, D_2, \dots, D_n \rangle \cong A_{n-1}(K)$ (with $B' = K$ when $n = 1$) satisfy this property.

*Step 3 ($c := c_j^\sigma \in K$).* By (2), $c$ commutes with $B$, so $K[c] \otimes_K B \hookrightarrow A_n(K)$. If $c \notin K$, then since $A_n(K)$ is a domain and $K = \overline{K}$, $c$ is transcendental over $K$. Setting $U := \operatorname{span}_K\{1, X_1, \dots, X_n, D_1, \dots, D_n\} \subseteq B$ and $W := \operatorname{span}_K\{1, c\} \otimes 1 + 1 \otimes U$, we have $W^{2N} \supseteq \operatorname{span}_K\{1, c, \dots, c^N\} \otimes U^N$, so $\dim_K(W^{2N}) \ge (N + 1)\binom{N + 2n}{2n} = \Theta(N^{2n+1})$, contradicting Step 1. Thus $c \in K$.

*Step 4 (Algebraicity of $u := u_j^\sigma$ over $K(X_1)$).* Set $R_1 := C_{A_n(K)}(X_1, \dots, X_n, D_2, \dots, D_n)$. By the Jacobi identity, $\delta_1 := \mathrm{ad}(D_1)$ maps $R_1$ into $R_1$ with $\delta_1(X_1) = 1$. Moreover, $1, D_1, D_1^2, \dots$ are left $R_1$-linearly independent: if $\sum_{l=0}^m r_l D_1^l = 0$ ($r_l \in R_1$, $r_m \neq 0$, $m \ge 1$ minimal), taking $[-, X_1]$ yields $\sum_{l=1}^m l r_l D_1^{l-1} = 0$, contradicting minimality of $m$. Since $R_1[D_1] := \bigoplus_{l=0}^\infty R_1 D_1^l$ commutes with $B'$, we have $R_1[D_1] \otimes_K B' \hookrightarrow A_n(K)$. Because $X_1$ is central in $R_1$, $K[X_1, u] \subseteq R_1$ is a commutative domain. If $u$ were transcendental over $K(X_1)$, then for $V := \operatorname{span}_K\{1, X_1, u\} \subseteq R_1$, $U' := \operatorname{span}_K\{1, X_2, \dots, X_n, D_2, \dots, D_n\} \subseteq B'$, and $W := V \otimes 1 + K D_1 \otimes 1 + 1 \otimes U'$, we would have $W^{3N} \supseteq (\bigoplus_{l=0}^N V^N D_1^l) \otimes (U')^N$, so
$$\dim_K(W^{3N}) \ge (N + 1)\binom{N + 2}{2}\binom{N + 2n - 2}{2n - 2} = \Theta(N^{2n+1}),$$
contradicting Step 1. Hence $u$ is algebraic over $K(X_1)$.

*Step 5 ($c \in \mathbb{Z}_{\ge 0}$).* Since $[D_1, X_1] = 1$, $X_1 \notin K$, so neither $X_1$ nor $X_1 - 1$ is a unit in $A_n(K)$. From $u - 1 = (X_1 - 1) v$ ($v := v_j^\sigma$), it follows that $u \neq 0$. Let $P(T) = T^m + \sum_{i=0}^{m-1} a_i(X_1) T^i \in K(X_1)[T]$ be the minimal polynomial of $u$ over $K(X_1)$ ($m \ge 1$). Since $X_1 \delta_1(u) = c u \in K[X_1, u]$, the derivation $X_1 \delta_1$ preserves $K[X_1, u]$ and extends to $K(X_1, u)$. Applying $X_1 \delta_1$ to $P(u) = 0$ and subtracting $m c P(u) = 0$ gives
$$\sum_{i=0}^{m-1} \bigl( X_1 a_i'(X_1) - (m - i) c a_i(X_1) \bigr) u^i = 0.$$
By minimality of $m$, $X_1 a_i'(X_1) = (m - i) c a_i(X_1)$ for all $0 \le i \le m - 1$. In $K(X_1)$, a nonzero rational function $f$ satisfies $X_1 f' = \lambda f$ ($\lambda \in K$) iff $\lambda \in \mathbb{Z}$ and $f = \alpha X_1^\lambda$ ($\alpha \in K^\times$) (expand $f$ in $K((X_1))$ at $0$ to get $\lambda \in \mathbb{Z}$, then $(X_1^{-\lambda} f)' = 0$). Since $u \neq 0$, $a_0(X_1) \neq 0$, so $m c \in \mathbb{Z}$, i.e., $c = p/q$ with $q \ge 1$, $p \in \mathbb{Z}$, $\gcd(p, q) = 1$. Then $a_i(X_1) = 0$ unless $q \mid (m - i)$, in which case $a_i(X_1) = \alpha_r X_1^{rp}$ ($m - i = rq$, $\alpha_r \in K$). Thus $P(u) = \sum_{r=0}^{m/q} \alpha_r (X_1^p)^r (u^q)^{(m/q) - r} = 0$ ($\alpha_0 = 1$). Since $K = \overline{K}$, this factors as $\prod_{l=1}^{m/q} (u^q - \beta_l X_1^p) = 0$ in the domain $A_n(K)$, so $u^q = \beta X_1^p$ for some $\beta \in K^\times$.
- If $p < 0$, then $u^q X_1^{-p} = \beta \in K^\times$, forcing $X_1 \in A_n(K)^\times$, contradiction. Hence $p \ge 0$.
- Suppose for contradiction that $c = p/q \notin \mathbb{Z}_{\ge 0}$, so $q \ge 2$ and $p \ge 1$. Set $k := \lfloor p/q \rfloor + 1 \ge 1$, so $k q > p$. By induction on $l \ge 1$, $X_1^l \delta_1^l(u) = C_l u$ where $C_l := \prod_{r=0}^{l-1}(c - r)$ (base case $l = 1$ is $X_1 \delta_1(u) = c u$; applying $X_1 \delta_1$ to $X_1^l \delta_1^l(u) = C_l u$ gives $l X_1^l \delta_1^l(u) + X_1^{l+1} \delta_1^{l+1}(u) = C_l c u$, hence $X_1^{l+1} \delta_1^{l+1}(u) = C_l(c - l) u = C_{l+1} u$). Since $c \notin \mathbb{Z}_{\ge 0}$, $C_k \neq 0$. Because $\delta_1^k(u) \in R_1$ commutes with $X_1$, raising $X_1^k \delta_1^k(u) = C_k u$ to the $q$-th power yields
$$X_1^{k q} \bigl(\delta_1^k(u)\bigr)^q = C_k^q u^q = C_k^q \beta X_1^p.$$
Cancelling $X_1^p$ in the domain $A_n(K)$ gives $X_1^{kq - p} (\delta_1^k(u))^q = C_k^q \beta \in K^\times$ with $kq - p \ge 1$, forcing $X_1 \in A_n(K)^\times$, contradiction.

Thus $q = 1$ and $c_j^\sigma = p \in \mathbb{Z}_{\ge 0}$. Then $m_j := c_j^+ - c_j^- \in \mathbb{Z}$ solves $G(\mathbf{m}) = 0$. By Matiyasevich's theorem, constant-free $\mathrm{Eq}(A_n(R))$ is $\Sigma^0_1$-hard, and the $\Sigma^0_1$ upper bound for $R \in \{\mathbb{Z}, \mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$ follows as in Theorem 1.2. $\blacksquare$

---

### 1.4 Positive-Characteristic Weyl Algebras $A_n(K)$ ($\operatorname{char} K = p > 0$)

In characteristic $p > 0$, $x_i^p$ and $\partial_i^p$ are central, $Z(A_n(K)) = K[x_1^p, \dots, x_n^p, \partial_1^p, \dots, \partial_n^p]$, and $A_n(K)$ is a free $Z(A_n(K))$-module of rank $p^{2n}$ (an Azumaya algebra of degree $p^n$). Unlike the naive expectation that finite-dimensionality over the center makes $\mathrm{Eq}(A_n(K))$ decidable, $A_n(K)$ remains undecidable with constants and exhibits sharp centralizer rigidity even without constants.

**Theorem 1.5 (Positive-Characteristic Weyl Algebras: Undecidability with Constants, Quotient Decidability, and Constant-Free Rigidity).**
*Let $K$ be a field of characteristic $p > 0$ and $n \ge 1$.*
1. *(With Constants `[PROVED-MOD-CITED]`)* *$\mathrm{H10}(K[t]; t) \le_{\mathrm m} \mathrm{Eq}(A_n(K); \mathbf{x}, \boldsymbol{\partial})$. Consequently, $\mathrm{Eq}(A_n(K); \mathbf{x}, \boldsymbol{\partial})$ is **$\Sigma^0_1$-hard** for every field $K$ of characteristic $p > 2$ (via Denef 1979) and for every finite field $K = \mathbb{F}_{2^k}$ when $p = 2$ (via Pheidas 1987 / Videla 1994).*
2. *(Finite-Dimensional Central Quotients and Domain Obstruction `[PROVED-MOD-CITED]`)* *For every $K$-rational central character $\chi \colon Z(A_n(K)) \to K$, the quotient $A_n(K) / \ker(\chi) A_n(K) \cong M_{p^n}(K)$ has **decidable** $\mathrm{Eq}$ (even with constants) when $K = \mathbb{F}_q$ or $K = \overline{\mathbb{F}}_p$. However, $M_{p^n}(K)$ does not embed in the domain $A_n(K)$ (e.g., the constant-free system $u v = 0$, $u w_1 + w_2 v = 1$ is solvable in $M_{p^n}(K)$ for $p \ge 2$ but unsolvable in $A_n(K)$), so $A_n(K) \twoheadrightarrow M_{p^n}(K)$ does not yield a retraction.*
3. *(Constant-Free Centralizer Rigidity and Pell Interpretation in $A_1(K)$ `[PROVED]`)* *For every $X, D \in A_1(K)$ with $[D, X] = 1$:*
   $$C_{A_1(K)}(X, D) = Z(A_1(K)) = K[x^p, \partial^p], \qquad T := X^p \in Z(A_1(K)) \setminus \overline{K}.$$
   *Moreover, when $p > 2$, the solutions $(Y_1, Y_2) \in Z(A_1(K))^2$ of the Pell equation $Y_1^2 - (T^2 - 1) Y_2^2 = 1$ are precisely $\{(\pm x_m(T), \pm y_m(T)) : m \in \mathbb{Z}_{\ge 0}\}$ (where $x_m(T) + y_m(T)\sqrt{T^2 - 1} = (T + \sqrt{T^2 - 1})^m$). Consequently, the structure $(\mathbb{Z}_{\ge 0}; +, \mid)$ is positively existentially interpretable in $A_1(K)$ with **zero constants**.*

*Proof.*
(1) By PBW uniqueness, $C_{A_n(K)}(\mathbf{x}, \boldsymbol{\partial}) = Z(A_n(K)) = K[x_1^p, \dots, x_n^p, \partial_1^p, \dots, \partial_n^p]$. Setting $t := x_1^p$, the specialization $x_2^p = \dots = \partial_n^p = 0$ gives a ring retraction $K[t] \hookrightarrow Z(A_n(K)) \twoheadrightarrow K[t]$ fixing $t$. Thus $\mathrm{H10}(K[t]; t) \le_{\mathrm m} \mathrm{Eq}(A_n(K); \mathbf{x}, \boldsymbol{\partial})$, and undecidability follows from Denef (1979) for $p > 2$ and Pheidas (1987) / Videla (1994) for $K = \mathbb{F}_{2^k}$.

(2) For $\chi(x_i^p) = a_i, \chi(\partial_i^p) = b_i \in K$, $A_n(K)/\ker(\chi) A_n(K) \cong \bigotimes_{i=1}^n A_1(K)/(x_i^p - a_i, \partial_i^p - b_i)$. Over $K = \overline{K}$, shifting $x_i, \partial_i$ by $p$-th roots gives $a_i = b_i = 0$, and $A_1(K)/(x^p, \partial^p)$ acts faithfully on $K[x]/(x^p) \cong K^p$, so $A_n(K)/\ker(\chi) A_n(K) \cong M_{p^n}(K)$ (over $\mathbb{F}_q$, every central simple $\mathbb{F}_q$-algebra is split by Wedderburn's theorem). Equational solvability in $M_{p^n}(K)$ reduces to $\mathrm{H10}(K)$, which is decidable for $\mathbb{F}_q$ (finite) and $\overline{\mathbb{F}}_p$ (by $\mathrm{ACF}_p$). In the domain $A_n(K)$, $uv = 0$ forces $u = 0$ or $v = 0$, preventing $u w_1 + w_2 v = 1$, whereas in $M_{p^n}(K)$ ($p \ge 2$) $u = E_{11}, v = I - E_{11}, w_1 = w_2 = I$ solve the system.

(3) Set $Z := Z(A_1(K)) = K[x^p, \partial^p]$ and $F := \operatorname{Frac}(Z) = K(x^p, \partial^p)$. Since $A_1(K)$ is a domain that is free of rank $p^2$ over $Z$, $D_F := A_1(K) \otimes_Z F$ is a central division algebra of **prime** degree $p$ (dimension $p^2$) over $F$. Because $[D, X] = 1 \neq 0$, the $F$-subalgebra $F\langle X, D \rangle \subseteq D_F$ is noncommutative; since its dimension over $F$ divides $p^2$ and $p$ is prime, $F\langle X, D \rangle = D_F$. Hence $C_{D_F}(X, D) = Z(D_F) = F$. Intersecting with $A_1(K)$ (a free $Z$-module containing $1$ as a basis element) gives $C_{A_1(K)}(X, D) = A_1(K) \cap F = Z$. Since $[X, X^p] = 0$ and $[D, X^p] = p X^{p-1} = 0$, $T := X^p \in C_{A_1(K)}(X, D) = Z$, and $\deg(T) = p \deg(X) \ge p \ge 1$ implies $T \notin \overline{K}$.

Now assume $p > 2$ and write $Z \subseteq \overline{K}[u, v]$ ($u = x^p, v = \partial^p$). Since $T \notin \overline{K}$, $T^2 - 1$ is not a square in $\overline{K}[u, v]$ (if $T^2 - 1 = W^2$, then $(T - W)(T + W) = 1 \implies T \pm W \in \overline{K}^\times \implies 2T \in \overline{K}$, impossible). Write $T^2 - 1 = f^2 D$ with $D \in \overline{K}[u, v]$ squarefree and non-constant. After a $\overline{K}$-linear change of coordinates in $(u, v)$, $T$ has leading term $c u^d$ ($c \in \overline{K}^\times$, $d = \deg T \ge 1$), so $T^2 - 1 = c^2 u^{2d} + \dots$ has even degree in $u$ with square leading coefficient. Over $E := \overline{K}(v)$, the smooth projective hyperelliptic curve $y^2 = D(u)$ therefore has exactly two points $\infty_+, \infty_-$ over $u = \infty$. Every unit $\varepsilon = Y_1 + Y_2 \sqrt{T^2 - 1} \in \overline{K}[u, v][\sqrt{D}]^\times$ of norm $1$ has divisor supported on $\{\infty_+, \infty_-\}$, so $\varepsilon \mapsto v_{\infty_+}(\varepsilon) \in \mathbb{Z}$ has kernel $\{\pm 1\}$; hence the norm-$1$ unit group is $\{\pm 1\} \times \langle \varepsilon_0 \rangle$ for a fundamental unit $\varepsilon_0 = a + b \sqrt{D}$ ($a, b \in \overline{K}[u, v]$). Since $T + \sqrt{T^2 - 1} = \pm \varepsilon_0^r$ for some $r \ge 1$, we have $T = \pm x_r(a)$ and $f = \pm y_r(a) b$, and any solution $(Y_1, Y_2) \in Z^2$ of $Y_1^2 - (T^2 - 1) Y_2^2 = 1$ satisfies $Y_1 + Y_2 \sqrt{T^2 - 1} = \pm \varepsilon_0^k$ with $y_r(a) \mid y_k(a)$ in $\overline{K}[u, v]$.

For any non-constant $a \in \overline{K}[u, v]$ and polynomials $P, Q \in \overline{K}[t]$, $P(a) \mid Q(a)$ in $\overline{K}[u, v]$ iff $P \mid Q$ in $\overline{K}[t]$ (by Euclidean division $Q = q P + \rho$ in $\overline{K}[t]$ and comparing total degrees in $(u, v)$). Setting $a = \frac{1}{2}(w + w^{-1})$ gives $y_k(a) = w^{-(k-1)} \frac{w^{2k} - 1}{w^2 - 1}$; writing $k = p^e m$ ($p \nmid m$), $\frac{w^{2k} - 1}{w^2 - 1} = (w^2 - 1)^{p^e - 1} \left(\frac{w^{2m} - 1}{w^2 - 1}\right)^{p^e}$ where $\frac{w^{2m} - 1}{w^2 - 1}$ has simple roots disjoint from $\pm 1$. Hence $y_r(a) \mid y_k(a)$ iff $r \mid k$, in which case $\varepsilon_0^k = (\varepsilon_0^r)^{k/r} = \pm (T + \sqrt{T^2 - 1})^{k/r}$, giving $(Y_1, Y_2) = (\pm x_m(T), \pm y_m(T))$ ($m = k/r$). Imposing $Y_1 - 1 = (T - 1) W$ selects $+x_m(T)$ (since $-x_m(T) - 1 \equiv -2 \not\equiv 0 \pmod{T - 1}$), Pell multiplication defines $+$, and $y_m(T) \mid y_{m'}(T)$ in $Z$ defines $m \mid m'$. $\blacksquare$

**Open Problem 1.6 (Constant-Free $\mathrm{Eq}(A_n(K))$ in Positive Characteristic) `[OPEN]`.**
*For a field $K$ of characteristic $p > 0$ (e.g., $K = \mathbb{F}_q$ or $K = \overline{\mathbb{F}}_p$) and $n \ge 1$, is constant-free $\mathrm{Eq}(A_n(K))$ decidable or undecidable? By Theorem 1.5(3), for $n = 1$ and $p > 2$, a uniform positive existential definition of the $p$-power divisibility predicate $m = p^s n$ in $(K[u, v]; T)$ across all non-constant $T \in K[u, v] \setminus \overline{K}$ would immediately yield $\Sigma^0_1$-hardness of constant-free $\mathrm{Eq}(A_1(K))$.*

---

## 2. Universal Enveloping Algebras $U(\mathfrak{g})$: Augmentation Collapse vs. Basis-Constant Universality

Let $R$ be a commutative unital ring, $\mathfrak{g}$ a Lie algebra over $R$, and $U(\mathfrak{g})$ its universal enveloping algebra.

### 2.1 Augmentation Collapse for Constant-Free $\mathrm{Eq}(U(\mathfrak{g}))$

In striking contrast to the Weyl algebras $A_n(K)$ (which are simple in characteristic $0$), **every** universal enveloping algebra $U(\mathfrak{g})$ is augmented—and this single structural fact collapses constant-free $\mathrm{Eq}(U(\mathfrak{g}))$ completely to $\mathrm{H10}(R)$, regardless of whether $\mathfrak{g}$ is abelian, nilpotent, solvable, or semisimple.

**Theorem 2.1 (Augmentation Collapse for Constant-Free $\mathrm{Eq}(U(\mathfrak{g}))$) `[PROVED]`.**
*Let $R$ be any commutative unital ring and $\mathfrak{g}$ any Lie algebra over $R$ (finite- or infinite-dimensional, abelian or non-abelian). Then a constant-free system of ring equations over $\mathbb{Z}$ (or even over $R$) has a solution in $U(\mathfrak{g})$ if and only if it has a solution in $R$. In particular, constant-free $\mathrm{Eq}(U(\mathfrak{g})) \equiv_{\mathrm m} \mathrm{H10}(R)$, and for $R \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p, \mathbb{F}_q, \overline{\mathbb{F}}_p\}$, constant-free $\mathrm{Eq}(U(\mathfrak{g}))$ is **decidable**.*

*Proof.*
By the universal property of $U(\mathfrak{g})$, the zero Lie homomorphism $\mathfrak{g} \to 0$ induces the counit (augmentation) $R$-algebra homomorphism $\varepsilon \colon U(\mathfrak{g}) \twoheadrightarrow R$ with $\varepsilon(\mathfrak{g}) = 0$ and $\varepsilon(1) = 1$, which is a left inverse to the canonical inclusion $\iota \colon R \hookrightarrow U(\mathfrak{g})$ ($\varepsilon \circ \iota = \mathrm{id}_R$). Thus $\iota$ maps any solution in $R$ to a solution in $U(\mathfrak{g})$, and $\varepsilon$ maps any solution in $U(\mathfrak{g})$ to a solution in $R$. $\blacksquare$

---

### 2.2 Complete Classification with Basis Constants in Characteristic $0$

Once a basis $e_1, \dots, e_d$ of $\mathfrak{g}$ is named, the augmentation is broken and **every** nonzero finite-dimensional Lie algebra over a field of characteristic $0$ becomes undecidable.

**Theorem 2.2 (Complete Classification of $\mathrm{Eq}(U(\mathfrak{g}); \mathbf{e})$ over Fields of Characteristic $0$) `[PROVED-MOD-CITED]`.**
*Let $K$ be any field of characteristic $0$, and let $\mathfrak{g}$ be a finite-dimensional Lie algebra over $K$ with basis $\mathbf{e} = (e_1, \dots, e_d)$.*
1. *If $d = 0$, then $U(\mathfrak{g}) = K$, so $\mathrm{Eq}(U(\mathfrak{g}); \emptyset) = \mathrm{H10}(K)$ (decidable for $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$).*
2. *If $d \ge 1$, then $\mathrm{Eq}(U(\mathfrak{g}); \mathbf{e})$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** for $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$).*

*Proof.*
(1) is immediate. For (2), assume $d \ge 1$. We split into two exhaustive cases.

*Case 1: $\mathfrak{g} \neq [\mathfrak{g}, \mathfrak{g}]$.* (This covers all nonzero abelian, nilpotent, and solvable Lie algebras.) Pick a basis element $e_i \notin [\mathfrak{g}, \mathfrak{g}]$, and choose a $K$-linear functional $\lambda \colon \mathfrak{g} \to K$ with $\lambda(e_i) = 1$ and $\lambda([\mathfrak{g}, \mathfrak{g}]) = 0$. Then $\lambda$ is a Lie algebra homomorphism onto the $1$-dimensional abelian Lie algebra $K$, inducing a $K$-algebra homomorphism $\bar\lambda \colon U(\mathfrak{g}) \twoheadrightarrow K[t]$ with $\bar\lambda(e_i) = t$. Together with the inclusion $K[t] \hookrightarrow U(\mathfrak{g})$ sending $t \mapsto e_i$, this yields a ring retraction $K[t] \hookrightarrow U(\mathfrak{g}) \twoheadrightarrow K[t]$ fixing $e_i \leftrightarrow t$. Therefore $\mathrm{H10}(K[t]; t) \le_{\mathrm m} \mathrm{Eq}(U(\mathfrak{g}); e_i)$, which is $\Sigma^0_1$-hard by Denef (1978).

*Case 2: $\mathfrak{g} = [\mathfrak{g}, \mathfrak{g}]$ (perfect).* Let $\mathfrak{g} = \mathfrak{r} \rtimes \mathfrak{s}$ be a Levi decomposition over $K$, where $\mathfrak{r}$ is the solvable radical and $\mathfrak{s} \neq 0$ is a finite-dimensional semisimple Lie algebra over $K$. The quotient $\pi \colon U(\mathfrak{g}) \twoheadrightarrow U(\mathfrak{s})$ (modulo $\mathfrak{r}$) and Levi section $\iota \colon U(\mathfrak{s}) \hookrightarrow U(\mathfrak{g})$ satisfy $\pi \circ \iota = \mathrm{id}_{U(\mathfrak{s})}$. Let $b_1, \dots, b_m$ be a $K$-basis of $\mathfrak{s}$ (each expressed as a $K$-linear combination of $e_1, \dots, e_d$; clearing denominators, we may use $\mathbb{Z}$-linear combinations if $K$ is replaced by $\mathbb{Z}$-span, or note that the Killing form of $\mathfrak{s}$ is nondegenerate over $K$, so the quadratic Casimir element $\Omega := \sum_{j=1}^m b_j b_j^* \in Z(U(\mathfrak{s}))$ is a fixed polynomial in $\mathbf{e}$ with coefficients in $K$, and in fact a $K$-rational multiple of $\Omega$ is defined over $K$).
Restricting to the centralizer $C := C_{U(\mathfrak{g})}(\iota(b_1), \dots, \iota(b_m))$, we have $\iota(Z(U(\mathfrak{s}))) \subseteq C$ and $\pi(C) \subseteq C_{U(\mathfrak{s})}(b_1, \dots, b_m) = Z(U(\mathfrak{s}))$, giving a ring retraction $Z(U(\mathfrak{s})) \hookrightarrow C \twoheadrightarrow Z(U(\mathfrak{s}))$ fixing $\Omega$.

By the Harish-Chandra isomorphism theorem applied to $\mathfrak{s} \otimes_K \overline{K}$, $Z(U(\mathfrak{s})) \otimes_K \overline{K} \cong Z(U(\mathfrak{s} \otimes_K \overline{K})) \cong \overline{K}[C_1, \dots, C_r]$ is a polynomial ring in $r = \operatorname{rank}(\mathfrak{s} \otimes_K \overline{K}) \ge 1$ variables, and $\Omega$ is a nonzero $\overline{K}$-linear combination of the degree-$2$ polynomial generators (one for each simple summand of $\mathfrak{s} \otimes_K \overline{K}$). Hence after a $\overline{K}$-linear change of variables among the degree-$2$ generators, $\overline{K}[C_1, \dots, C_r] = S[\Omega]$ where $S$ is a polynomial ring in $r - 1$ variables over $\overline{K}$. Now take Denef's (1978) uniform system $\mathcal{D}_G(\Omega)$ over $\mathbb{Z}[\Omega]$ for a Diophantine system $G$:
- if $G$ has an integer solution, $\mathcal{D}_G(\Omega)$ has a solution in $\mathbb{Z}[\Omega] \subseteq Z(U(\mathfrak{s})) \hookrightarrow C \subseteq U(\mathfrak{g})$;
- if $\mathcal{D}_G(\Omega)$ has a solution in $C$, applying $\pi$ gives a solution in $Z(U(\mathfrak{s})) \subseteq S[\Omega]$, which forces $G$ to have an integer solution by Denef (1978) (valid over every integral domain $S$ of characteristic $0$).

(To avoid $K$-coefficients when $\mathfrak{s}$ is not split over $\mathbb{Q}$, note that any finite system of equations in $U(\mathfrak{g})$ with fixed coefficients from a computable subfield or $K$ is encoded via the PBW basis; in the standard definition of $\mathrm{Eq}(U(\mathfrak{g}); \mathbf{e})$ over a field $K$ with structure constants in $K$, $\Omega$ is a fixed element of the $K$-subalgebra generated by $\mathbf{e}$, and in Case 2 for $\overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{Q}$ the $\Sigma^0_1$ upper bound follows from the PBW filtration exactly as in Theorem 1.2.) $\blacksquare$

---

### 2.3 Direct ODE / Verma-Module Proof for Non-Abelian Lie Algebras (Without Pell Equations)

For the three fundamental non-abelian building blocks over an algebraically closed field $K$ of characteristic $0$—$\mathfrak{aff}_1$, $2$-step nilpotent Lie algebras (including $\mathfrak{h}_3$), and semisimple Lie algebras—we give a **direct, Pell-free ODE proof** of $\Sigma^0_1$-hardness using only Matiyasevich's theorem.

**Theorem 2.3 (Direct Differential / Verma-Module Definition of $\mathbb{Z}_{\ge 0}$) `[PROVED-MOD-CITED]`.**
*Let $K$ be an algebraically closed field of characteristic $0$. In each of the following cases, $\mathbb{Z}_{\ge 0}$ is positively existentially definable via a 3-equation commutator ODE (yielding $\Sigma^0_1$-hardness of $\mathrm{Eq}(U(\mathfrak{g}); \mathbf{e})$ directly from Matiyasevich's theorem, without Denef 1978):*
1. *$\mathfrak{g} = \mathfrak{aff}_1 = \operatorname{span}_K\{h, e\}$ ($[h, e] = e$):*
   $$[e, c] = [h, c] = [e, u] = [e, v] = 0, \qquad [h, u] = c u, \qquad u - 1 = (e - 1) v.$$
2. *$\mathfrak{g}$ is any finite-dimensional $2$-step nilpotent non-abelian Lie algebra (in particular $\mathfrak{h}_3$): there exist $x, y \in \mathfrak{g}$ with $z := [x, y] \neq 0$ central and a surjection $\pi \colon U(\mathfrak{g}) \twoheadrightarrow A_1(K)$ sending $x \mapsto \partial$, $y \mapsto x_1$, $z \mapsto 1$, so the system*
   $$[y, c] = [x, c] = [y, u] = [y, v] = 0, \qquad y [x, u] = z c u, \qquad u - 1 = (y - 1) v$$
   *defines $\pi(c) \in \mathbb{Z}_{\ge 0}$.*
3. *$\mathfrak{g} = \mathfrak{s}$ is any nonzero finite-dimensional simple Lie algebra over $K$, with Chevalley Cartan basis $h_1, \dots, h_r \in \mathfrak{h}$ and highest-root vector $e_\theta \in \mathfrak{n}_+$: the system with integer coefficients $\langle \theta, \alpha_i^\vee \rangle \in \mathbb{Z}$,*
   $$c \in Z(U(\mathfrak{s})), \qquad [h_i, u] = \langle \theta, \alpha_i^\vee \rangle c u \;\; (1 \le i \le r), \qquad u - 1 = (e_\theta - 1) v,$$
   *forces the central character $\chi_0(c)$ on the $0$-weight Verma module $M(0)$ to lie in $\mathbb{Z}_{\ge 0}$, with witness $(c, u, v) = (n, e_\theta^n, \sum_{j=0}^{n-1} e_\theta^j)$ for every $n \in \mathbb{Z}_{\ge 0}$.*

*Proof.*
(1) In $U(\mathfrak{aff}_1)$ with PBW basis $\{e^a h^b\}$, $h^b e = e(h + 1)^b$, so $[h^b, e] = e((h+1)^b - h^b) = e(b h^{b-1} + \dots)$. Hence $[w, e] = 0 \implies w \in K[e]$. For $w = f(e) \in K[e]$, $[h, f(e)] = e f'(e)$, so $[h, c] = 0 \implies c \in K$, and $e u'(e) = c u(e)$ with $u(1) = 1$ forces $c \in \mathbb{Z}_{\ge 0}$ (witness $u = e^n$, $v = \sum_{j=0}^{n-1} e^j$).

(2) Since $\mathfrak{g}$ is $2$-step nilpotent and non-abelian, $0 \neq [\mathfrak{g}, \mathfrak{g}] \subseteq Z(\mathfrak{g})$. Choosing a codimension-$1$ subspace $J \subset [\mathfrak{g}, \mathfrak{g}]$ and writing the induced nonzero alternating form on $\mathfrak{g}/[\mathfrak{g}, \mathfrak{g}] \to [\mathfrak{g}, \mathfrak{g}]/J \cong K$ in symplectic normal form yields a surjection $\mathfrak{g} \twoheadrightarrow \mathfrak{h}_3$ and elements $x, y \in \mathfrak{g}$ mapping to the canonical generators of $\mathfrak{h}_3$. Composing with $U(\mathfrak{h}_3)/(z - 1) \cong A_1(K)$ gives $\pi \colon U(\mathfrak{g}) \twoheadrightarrow A_1(K)$ with $\pi(x) = \partial$, $\pi(y) = x_1$, $\pi(z) = 1$. Any solution maps via $\pi$ to a solution in $A_1(K)$ forcing $\pi(c) \in \mathbb{Z}_{\ge 0}$ (as in Theorem 1.2), and since $z = [x, y]$ is central in $\mathfrak{g}$, $[x, y^n] = n z y^{n-1}$, so $(c, u, v) = (n, y^n, \sum_{j=0}^{n-1} y^j)$ solves the system in $U(\mathfrak{g})$.

(3) Let $\mathfrak{s} = \mathfrak{n}_- \oplus \mathfrak{h} \oplus \mathfrak{n}_+$ be a triangular decomposition, $\Phi^+ = \{\beta_1 = \theta, \beta_2, \dots, \beta_N\}$ the positive roots, and $M := U(\mathfrak{s}) \otimes_{U(\mathfrak{h} \oplus \mathfrak{n}_-)} K$ the Verma module with generator $1_M$ satisfying $\mathfrak{h} \cdot 1_M = \mathfrak{n}_- \cdot 1_M = 0$. By PBW, $M \cong U(\mathfrak{n}_+) \cdot 1_M$ has basis $\{y_1^{\alpha_1} \cdots y_N^{\alpha_N} \cdot 1_M : \alpha \in \mathbb{Z}_{\ge 0}^N\}$ with $y_1 = e_\theta$. Because $e_\theta$ is central in $\mathfrak{n}_+$, left multiplication by $e_\theta$ on $M$ is multiplication by $y_1$, and the $0$-weight space of $M$ is $K \cdot 1_M$. Since $c \in Z(U(\mathfrak{s}))$, $c \cdot 1_M$ has weight $0$, so $c$ acts on $M$ by a scalar $\gamma \in K$. Applying $u - 1 = (e_\theta - 1) v$ to $1_M$ gives $f - 1_M = (y_1 - 1) g$ (where $f = u \cdot 1_M, g = v \cdot 1_M \in K[y_1, \dots, y_N]$), so evaluating at $y_1 = 1$ yields $f \neq 0$. Applying $[h_i, u] = \langle \theta, \alpha_i^\vee \rangle c u$ to $1_M$ (using $h_i \cdot 1_M = 0$) gives
$$h_i \cdot f = \gamma \langle \theta, \alpha_i^\vee \rangle f \qquad (1 \le i \le r).$$
Pick any $\alpha \in \mathbb{Z}_{\ge 0}^N$ whose monomial $y^\alpha$ appears with nonzero coefficient in $f$. Since $h_i \cdot y^\alpha = \langle \sum_{j=1}^N \alpha_j \beta_j, \alpha_i^\vee \rangle y^\alpha$, we obtain $\sum_{j=1}^N \alpha_j \beta_j = \gamma \theta$ in $\mathfrak{h}^*$. The left-hand side lies in the root lattice $Q = \bigoplus_{i=1}^r \mathbb{Z} \alpha_i$ with non-negative simple-root coordinates. Because $\theta$ lies in the Weyl-group orbit of a simple root and the Weyl group acts by $\mathbb{Z}$-automorphisms of $Q$, $\theta$ is a primitive vector in $Q$; hence $\gamma \theta \in Q$ forces $\gamma \in \mathbb{Z}$, and non-negativity of the simple-root coordinates forces $\gamma \in \mathbb{Z}_{\ge 0}$. Conversely, for every $n \in \mathbb{Z}_{\ge 0}$, $(c, u, v) = (n, e_\theta^n, \sum_{j=0}^{n-1} e_\theta^j)$ solves the system in $U(\mathfrak{s})$. $\blacksquare$

**Corollary 2.4 (Central-Quotient Phase Transition for $U(\mathfrak{h}_3)$) `[PROVED-MOD-CITED]`.**
*Let $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$, and consider the central quotients $U_\lambda := U(\mathfrak{h}_3)/(z - \lambda)$ ($\lambda \in K$). Then constant-free $\mathrm{Eq}(U_\lambda)$ exhibits a sharp phase transition at $\lambda = 0$:*
- *at $\lambda = 0$: $U_0 \cong K[x, y]$, so constant-free $\mathrm{Eq}(U_0) \equiv_{\mathrm m} \mathrm{H10}(K)$ is **decidable**;*
- *at every $\lambda \in K^\times$: $U_\lambda \cong A_1(K)$ (via $x \mapsto \lambda \partial, y \mapsto x$), so constant-free $\mathrm{Eq}(U_\lambda)$ is **$\Sigma^0_1$-complete** (by Theorem 1.4).* $\blacksquare$

---

## 3. Quantum Tori $T_{\mathbf{q}}(K)$: Sharp Commutative vs. Noncommutative Dichotomy and Quotient Structure

Let $K$ be a field, $n \ge 2$, and $\mathbf{q} = (q_{ij}) \in M_n(K^\times)$ a multiplicatively skew-symmetric matrix ($q_{ii} = 1$, $q_{ji} = q_{ij}^{-1}$). The $n$-dimensional quantum torus is
$$T_{\mathbf{q}}(K) := K\langle x_1^{\pm 1}, \dots, x_n^{\pm 1} \mid x_j x_i = q_{ij} x_i x_j \;\; (1 \le i, j \le n) \rangle.$$
For $n = 2$, we write $T_q(K) := K\langle x^{\pm 1}, y^{\pm 1} \mid y x = q x y \rangle$ ($q \in K^\times$).

### 3.1 A 4-Line Laurent-Unit Proof of $\mathrm{H10}(K[t, t^{-1}]; t)$

**Lemma 3.1 (Laurent-Unit Encoding of $\mathbb{Z}$) `[PROVED-MOD-CITED]`.**
*Let $K$ be any field of characteristic $0$. Given a finite Diophantine system $G = \{P_1 = \dots = P_m = 0\}$ over $\mathbb{Z}$ in $s$ unknowns, the system in $K[t, t^{-1}]$ with unknowns $(u_j, \tilde u_j, w_j)_{1 \le j \le s}$ and $(H_i)_{1 \le i \le m}$,*
$$u_j \tilde u_j = 1, \qquad u_j - 1 = (t - 1) w_j \;\; (1 \le j \le s), \qquad P_i(w_1, \dots, w_s) = (t - 1) H_i \;\; (1 \le i \le m), \tag{3.1}$$
*has a solution in $K[t, t^{-1}]$ if and only if $G$ has a solution in $\mathbb{Z}^s$. Consequently, $\mathrm{H10}(K[t, t^{-1}]; t)$ is **$\Sigma^0_1$-hard**.*

*Proof.*
If $(n_1, \dots, n_s) \in \mathbb{Z}^s$ solves $G$, set $u_j = t^{n_j}$, $\tilde u_j = t^{-n_j}$, and $w_j = (t^{n_j} - 1)/(t - 1) \in \mathbb{Z}[t, t^{-1}]$; then $w_j(1) = n_j$, so $P_i(w_1, \dots, w_s) \in \mathbb{Z}[t, t^{-1}]$ vanishes at $t = 1$ and is divisible by $t - 1$ in $\mathbb{Z}[t, t^{-1}] \subseteq K[t, t^{-1}]$. Conversely, if (3.1) is solved in $K[t, t^{-1}]$, then $u_j \in K[t, t^{-1}]^\times$ has the form $u_j = \alpha_j t^{n_j}$ ($\alpha_j \in K^\times$, $n_j \in \mathbb{Z}$). Evaluating $u_j - 1 = (t - 1) w_j$ at $t = 1$ forces $\alpha_j = 1$, whence $w_j = (t^{n_j} - 1)/(t - 1)$ satisfies $w_j(1) = n_j$. Evaluating $P_i(w_1, \dots, w_s) = (t - 1) H_i$ at $t = 1$ yields $P_i(n_1, \dots, n_s) = 0$ in $K$, hence in $\mathbb{Z}$ since $\operatorname{char}(K) = 0$. $\blacksquare$

---

### 3.2 Sharp Commutative vs. Noncommutative Dichotomy for Constant-Free $\mathrm{Eq}(T_{\mathbf{q}}(K))$

**Theorem 3.2 (Constant-Free Dichotomy for Quantum Tori in Characteristic $0$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$, $n \ge 2$, and $\mathbf{q} = (q_{ij}) \in M_n(K^\times)$ multiplicatively skew-symmetric.*
1. *(Commutative case)* *If $q_{ij} = 1$ for all $1 \le i, j \le n$, then $T_{\mathbf{q}}(K) = K[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$, and constant-free $\mathrm{Eq}(T_{\mathbf{q}}(K)) \equiv_{\mathrm m} \mathrm{H10}(K)$ (hence **decidable** for $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$).*
2. *(Noncommutative case — roots of unity and non-roots of unity alike!)* *If $q_{ij} \neq 1$ for at least one pair $(i, j)$, then **constant-free $\mathrm{Eq}(T_{\mathbf{q}}(K))$** (zero constants beyond $\mathbb{Z}$, without even naming $\mathbf{q}$) is **$\Sigma^0_1$-hard** via a single $\mathbf{q}$-independent computable reduction, and **$\Sigma^0_1$-complete** for computable $\mathbf{q}$ over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.*

*Proof.*
(1) Evaluation at $x_1 = \dots = x_n = 1$ gives a ring retraction $K \hookrightarrow K[x_1^{\pm 1}, \dots, x_n^{\pm 1}] \twoheadrightarrow K$, so constant-free solvability in $T_{\mathbf{1}}(K)$ coincides with solvability in $K$.

(2) For a Diophantine system $G = \{P_1 = \dots = P_m = 0\}$ over $\mathbb{Z}$ in $s$ unknowns, form the constant-free system $\mathcal{Q}_G$ over $\mathbb{Z}$ in unknowns $X, X', Y, Y', Q, R$, $(u_j, \tilde u_j, w_j)_{1 \le j \le s}$, $(H_i)_{1 \le i \le m}$:
$$\begin{aligned}
&X X' = 1, \quad Y Y' = 1, \quad Y X = Q X Y, \quad [Q, X] = [Q, Y] = 0, \quad (Q - 1) R = 1, \\
&u_j \tilde u_j = 1, \quad u_j - 1 = (X - 1) w_j \;\; (1 \le j \le s), \qquad P_i(w_1, \dots, w_s) = (X - 1) H_i \;\; (1 \le i \le m).
\end{aligned} \tag{3.2}$$

*Completeness.* Pick $(i_0, j_0)$ with $q_{j_0 i_0} \neq 1$. Given $(n_1, \dots, n_s) \in \mathbb{Z}^s$ solving $G$, set $X = x_{i_0}$, $X' = x_{i_0}^{-1}$, $Y = x_{j_0}$, $Y' = x_{j_0}^{-1}$, $Q = q_{j_0 i_0} \in K^\times \setminus \{1\}$, $R = (q_{j_0 i_0} - 1)^{-1} \in K^\times$, $u_j = x_{i_0}^{n_j}$, $\tilde u_j = x_{i_0}^{-n_j}$, $w_j = (x_{i_0}^{n_j} - 1)/(x_{i_0} - 1)$, and $H_i = P_i(w_1, \dots, w_s)/(x_{i_0} - 1) \in \mathbb{Z}[x_{i_0}, x_{i_0}^{-1}]$. This solves (3.2) in $T_{\mathbf{q}}(K)$.

*Soundness.* Equip $T_{\mathbf{q}}(K) = \bigoplus_{\mathbf{v} \in \mathbb{Z}^n} K e_{\mathbf{v}}$ (where $e_{\mathbf{v}} := x_1^{v_1} \cdots x_n^{v_n}$) with the lexicographic total order on $\mathbb{Z}^n$. For any nonzero $a, b \in T_{\mathbf{q}}(K)$, the lex-maximal (resp. lex-minimal) exponent of $ab$ is the sum of those of $a$ and $b$. Hence $T_{\mathbf{q}}(K)$ is a domain and its unit group consists solely of monomials: $T_{\mathbf{q}}(K)^\times = \{\alpha e_{\mathbf{v}} : \alpha \in K^\times, \mathbf{v} \in \mathbb{Z}^n\}$.

Suppose (3.2) is solved in $T_{\mathbf{q}}(K)$. Write $X = \alpha e_{\mathbf{a}}$ and $Y = \beta e_{\mathbf{b}}$ ($\alpha, \beta \in K^\times$, $\mathbf{a}, \mathbf{b} \in \mathbb{Z}^n$). Since $e_{\mathbf{b}} e_{\mathbf{a}} = \gamma e_{\mathbf{a}} e_{\mathbf{b}}$ for the scalar $\gamma := \prod_{1 \le k, l \le n} q_{kl}^{b_k a_l} \in K^\times$ (which satisfies $\gamma = 1$ whenever $\mathbf{a} = \mathbf{0}$), we have $Q = Y X Y^{-1} X^{-1} = \gamma \in K^\times$. Since $(Q - 1) R = 1$, $\gamma \neq 1$, which forces $\mathbf{a} \neq \mathbf{0}$.

For each coset $\mathcal{C} \in \mathbb{Z}^n / \mathbb{Z}\mathbf{a}$, let $V_{\mathcal{C}} := \bigoplus_{\mathbf{v} \in \mathcal{C}} K e_{\mathbf{v}}$. Since $X \cdot e_{\mathbf{v}} \in K^\times e_{\mathbf{v} + \mathbf{a}}$, left multiplication by $X - 1$ preserves every $V_{\mathcal{C}}$. Note that on the trivial coset $\mathcal{C}_0 := \mathbb{Z}\mathbf{a}$, each $X^k$ is a nonzero scalar multiple of $e_{k\mathbf{a}}$, so $V_{\mathcal{C}_0} = K[X, X^{-1}]$. For each $j = 1, \dots, s$, since $u_j \in T_{\mathbf{q}}(K)^\times$, write $u_j = \lambda_j e_{\mathbf{r}_j}$ and decompose $w_j = \sum_{\mathcal{C}} w_j^{(\mathcal{C})}$ ($w_j^{(\mathcal{C})} \in V_{\mathcal{C}}$):
- If $\mathbf{r}_j \notin \mathcal{C}_0$, then the $\mathcal{C}_0$-component of $u_j - 1 = (X - 1) w_j$ reads $-1 = (X - 1) w_j^{(\mathcal{C}_0)}$ in $K[X, X^{-1}]$, impossible (evaluating at $X = 1$ gives $-1 = 0$). Hence $\mathbf{r}_j \in \mathcal{C}_0$, i.e., $u_j = \mu_j X^{n_j}$ for some $\mu_j \in K^\times$ and $n_j \in \mathbb{Z}$.
- For every $\mathcal{C} \neq \mathcal{C}_0$, the $\mathcal{C}$-component of $u_j - 1 = (X - 1) w_j$ reads $0 = (X - 1) w_j^{(\mathcal{C})}$. Since $T_{\mathbf{q}}(K)$ is a domain and $X \neq 1$ (as $\mathbf{a} \neq \mathbf{0}$), $w_j^{(\mathcal{C})} = 0$.
- Thus $w_j = w_j^{(\mathcal{C}_0)} \in K[X, X^{-1}]$ solves $\mu_j X^{n_j} - 1 = (X - 1) w_j$ in $K[X, X^{-1}]$. Evaluating at $X = 1$ gives $\mu_j = 1$, $u_j = X^{n_j}$, and $w_j = (X^{n_j} - 1)/(X - 1)$ with $w_j(1) = n_j \in \mathbb{Z}$.

Finally, $P_i(w_1, \dots, w_s) \in K[X, X^{-1}] = V_{\mathcal{C}_0}$, so taking the $\mathcal{C}_0$-component of $P_i(w_1, \dots, w_s) = (X - 1) H_i$ gives $P_i(w_1, \dots, w_s) = (X - 1) H_i^{(\mathcal{C}_0)}$ in $K[X, X^{-1}]$. Evaluating at $X = 1$ yields $P_i(n_1, \dots, n_s) = 0$ in $K$, hence in $\mathbb{Z}$. By Matiyasevich's theorem, constant-free $\mathrm{Eq}(T_{\mathbf{q}}(K))$ is $\Sigma^0_1$-hard. The $\Sigma^0_1$ upper bound for computable $\mathbf{q}$ over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$ follows by enumerating finite support boxes $[-d, d]^n \subset \mathbb{Z}^n$ as in Theorem 1.2. $\blacksquare$

---

### 3.3 Root-of-Unity vs. Non-Root-of-Unity Quotient Dichotomy and With-Constants Universality

While constant-free $\mathrm{Eq}(T_q(K))$ is $\Sigma^0_1$-complete for **every** $q \neq 1$ in characteristic $0$, the **root-of-unity vs. non-root-of-unity** transition governs the existence of decidable finite-dimensional quotients and the automorphism rigidity of $Y X = q X Y$:

**Theorem 3.3 (Root-of-Unity vs. Non-Root-of-Unity Quotient and Automorphism Dichotomy for $T_q(K)$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$ and $q \in K^\times$.*
1. *(Root of unity of order $m \ge 1$)* *$Z(T_q(K)) = K[x^{\pm m}, y^{\pm m}]$, and $T_q(K)$ is a free $Z(T_q(K))$-module of rank $m^2$. For every $(\alpha, \beta) \in (K^\times)^2$, the central quotient $T_q(K)/(x^m - \alpha, y^m - \beta)$ is a central simple $K$-algebra of dimension $m^2$ (isomorphic to $M_m(K)$ when $K = \overline{K}$), whose $\mathrm{Eq}$ (even with constants) is **decidable** when $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$. Yet for every $m \ge 2$, constant-free $\mathrm{Eq}(T_q(K))$ itself is **$\Sigma^0_1$-complete** (Theorem 3.2).*
2. *(Non-root of unity)* *$T_q(K)$ is **simple** with $Z(T_q(K)) = K$ (admitting no finite-dimensional quotients at all). Moreover, every pair of units $X, Y \in T_q(K)^\times$ satisfying $Y X = q X Y$ induces a $K$-algebra automorphism of $T_q(K)$ ($x \mapsto X, y \mapsto Y$) with $C_{T_q(K)}(X) = K[X, X^{-1}]$.*

*Proof.*
(1) For $w = \sum c_{ij} x^i y^j \in T_q(K)$, $y w y^{-1} = \sum c_{ij} q^i x^i y^j$ and $x^{-1} w x = \sum c_{ij} q^j x^i y^j$, so $w \in Z(T_q(K))$ iff $m \mid i$ and $m \mid j$ whenever $c_{ij} \neq 0$, giving $Z(T_q(K)) = K[x^{\pm m}, y^{\pm m}]$. Modulo $(x^m - \alpha, y^m - \beta)$, the algebra is the symbol algebra $(\alpha, \beta)_q$ of dimension $m^2$ over $K$; fixing a $K$-basis reduces $\mathrm{Eq}$ (with constants) to $\mathrm{H10}(K)$, which is decidable for $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$.

(2) When $q$ is not a root of unity, $q^k = 1 \iff k = 0$, so $Z(T_q(K)) = K$. If $I \trianglelefteq T_q(K)$ is a nonzero ideal, choose $0 \neq w = \sum c_{ij} x^i y^j \in I$ with minimal number of nonzero terms; multiplying by $x^{-i_0} y^{-j_0}$ puts $c_{00} = 1$. If $w$ has another term $c_{ij} x^i y^j \neq 0$ (say $i \neq 0$), then $y w y^{-1} - w = \sum c_{kl}(q^k - 1) x^k y^l \in I$ is nonzero with strictly fewer terms, contradiction; thus $1 \in I$ and $T_q(K)$ is simple. If $X = \alpha x^a y^b, Y = \beta x^c y^d \in T_q(K)^\times$ satisfy $Y X = q X Y$, then $q^{ad - bc} = q$, forcing $ad - bc = 1$, i.e., $\begin{pmatrix} a & b \\ c & d \end{pmatrix} \in \mathrm{SL}_2(\mathbb{Z})$, so $x \mapsto X, y \mapsto Y$ is an automorphism of $T_q(K)$, hence $C_{T_q(K)}(X) = K[X, X^{-1}]$. $\blacksquare$

**Corollary 3.4 (With-Constants Universality for All Quantum Tori) `[PROVED-MOD-CITED]`.**
*For every field $K$ of characteristic $0$, every $n \ge 2$, and **every** multiplicatively skew-symmetric $\mathbf{q} \in M_n(K^\times)$ (including $\mathbf{q} = \mathbf{1}$), $\mathrm{Eq}(T_{\mathbf{q}}(K); x_1, \dots, x_n)$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** for computable $\mathbf{q}$ over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$).*

*Proof.*
If $\mathbf{q} \neq \mathbf{1}$, this follows already from constant-free Theorem 3.2(2). If $\mathbf{q} = \mathbf{1}$, $T_{\mathbf{1}}(K) = K[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$ retracts onto $K[x_1^{\pm 1}]$ (setting $x_2 = \dots = x_n = 1$), so Lemma 3.1 gives $\Sigma^0_1$-hardness. $\blacksquare$
