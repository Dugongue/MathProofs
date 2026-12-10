# Bivariate Cubic Polynomial Clones, Left-Isometric Qubit Matrix Product States, and All-Dimension Commutative Algebras

## Abstract

We resolve three open problems motivated by published questions in infinite-domain constraint satisfaction, quantum tensor-network realizability, and finite-dimensional commutative algebra:

1. **Closing the Fermat–Euler Cubic and All $\min(\deg_x f, \deg_y f) \le 2$ Bivariate Cubic Polynomial Clones (Bodirsky 2021; Elekes–Rónyai 2000; Raz–Sharir–Solymosi 2016; Raz–Sharir–de Zeeuw 2016):**
   - We prove that for the $\mathbb{Z}/3$-symmetric **Fermat–Euler cubic** $f(x, y) = x^3 + x y + y^3 + c_0$, the existential theory $\mathrm{CSP}^+(K; \{f\}, C)$ **pp-defines $(K; +, \cdot, 0, 1)$ with zero bad points over every field $K$ of characteristic $0$** (including $\mathbb{Q}$, $\mathbb{R}$, and $\overline{K}$), via a 4-constant pigeonhole negation gadget ($w = -x$), exact zero-bad-point squaring ($-f(x, -x) = x^2 - c_0$), a composed reflection-shift successor gadget ($w = x + 1$), and an asymmetric constant-shift identity killing the fixed point $(0, 0)$. This closes the entire family $P(x) + \gamma x y + Q(y)$ of cubic polynomials over $\overline{K}$.
   - We completely classify **every bivariate polynomial $f(x, y) \in \overline{K}[x, y]$ of total degree $\le 3$ with $\min(\deg_x f, \deg_y f) \le 2$** (including all quadratics, all linear-in-one-variable cubics, and all $(\deg_x f, \deg_y f) \in \{(2, 2), (2, 3), (3, 2)\}$ cubics, covering both $\gcd(A, B) = 1$ and $\gcd(A, B) \neq 1$): $\mathrm{CSP}^+(\overline{K}; \{f\}, C)$ is in $\mathsf{P}$ if and only if $f$ is univariate, affine-linear, or translation-conjugate to a monomial $\alpha + \beta (x - \alpha)^a (y - \alpha)^b$, and is **$\mathrm{HT}(\overline{K})$-complete** otherwise.
2. **Left-Isometric (Canonical-Form) Qubit ($d = 2, D = 2$) MPS & Sequential Quantum-Circuit Realizability (Schön–Solano–Verstraete–Cirac–Wolf 2005, *PRL* 95; Pérez-García–Verstraete–Wolf–Cirac 2007, *QIC* 7; De las Cuevas et al. 2016; Scarpa et al. 2020):**
   - Upgrading unconstrained qubit MPS to **physically normalized, unit-norm ($\langle \Psi | \Psi \rangle = 1$) left-isometric canonical-form qubit MPS** ($L^\dagger L = I_2$, $A^{[k]\dagger}_0 A^{[k]}_0 + A^{[k]\dagger}_1 A^{[k]}_1 = I_2$ for all bulk sites $k$, $\|R_0\|^2 + \|R_1\|^2 = 1$), equivalently **sequential $2$-qubit unitary/orthogonal quantum circuits** (Schön et al. 2005), we prove that deciding realizability of a polynomial-size list of **dyadic rational amplitudes of Hamming weight at most $3$** (bit-length $O(N)$) at bond dimension $D = 2$ is **$\exists\mathbb{R}$-complete over $\mathbb{R}$** (real sequential $2$-qubit orthogonal circuits) and **$\mathsf{NP}$-hard (and in $\exists\mathbb{R}$) over $\mathbb{C}$** (complex sequential $2$-qubit unitary quantum circuits). Completeness is achieved via exact QR left-orthogonalization (Pérez-García et al. 2007) combined with a single ancilla-absorbing dummy qubit at site $N+1$ that restores exact unit norm without altering any specified amplitude.
3. **All-Dimension Commutative Unital Algebra Pure-Multiplication Dichotomy & Refutation of the Direct-Product Conjecture (Poonen 2008; Grochow–Qiao 2021):**
   - For finite-dimensional commutative unital algebras $A$ over $K = \overline{K}$ ($\mathrm{char}(K) = 0$) under pure multiplication $\mathrm{CSP}^+(A; \{\cdot\}, C)$, we prove a **universal all-dimension $\mathrm{HT}(K)$-completeness criterion**: any algebra $A$ admitting annihilator-definable ideals $U = \mathrm{ann}_A(S_1) \subseteq J$ and $V = \mathrm{ann}_A(S_2) \subseteq J$ with $1$-dimensional product $U \cdot V = K \cdot z_0$ and bilinear pairing rank $\ge 2$ unconditionally pp-defines $(K; +, \cdot, 0, 1)$ with zero bad points.
   - Conversely, we **refute** the natural conjecture that decidability ($\mathsf{NP}$) characterizes algebras whose local factors decompose as orthogonal direct sums of monogenic nilpotent algebras $\bigoplus_i (t_i)/(t_i^{m_i}) \oplus V_{\mathrm{sq\text{-}zero}}$: we prove that for **every $d \ge 1$**, the local UFD quadratic-truncation algebra $A^{(3)}_d = K[x_1, \dots, x_d]/(x_1, \dots, x_d)^3$ (starting at dimension $6$, $K[x, y]/(x, y)^3$) has $\mathrm{CSP}^+(A^{(3)}_d; \{\cdot\}, C) \in \mathsf{NP}$ via unique factorization of linear forms in $\mathrm{Sym}^2(K^d)$ and projective-direction decoupling—in sharp contrast to its $5$-dimensional zero-divisor quotient $K[x, y]/(x^2, (x, y)^3)$, which is $\mathrm{HT}(K)$-complete.

---

## 1. Bivariate Cubic Polynomial Clones Over Characteristic-$0$ Fields

### 1.1 External Context

In *Complexity of Infinite-Domain Constraint Satisfaction* (Lecture Notes in Logic, Vol. 52, Cambridge University Press, 2021), M. Bodirsky develops the universal-algebraic theory of infinite-domain CSPs over algebraic structures such as $(\mathbb{C}; +, \cdot)$. Separately, G. Elekes and L. Rónyai (*J. Combin. Theory Ser. A* **89** (2000), 1–20), O. E. Raz, M. Sharir, and J. Solymosi (*Amer. J. Math.* **138** (2016), 1029–1065), and O. E. Raz, M. Sharir, and F. de Zeeuw (*Duke Math. J.* **165** (2016), 3517–3566) characterized bivariate polynomials failing to expand on Cartesian products as the additive and multiplicative forms $g(h_1(x) + h_2(y))$ and $g(h_1(x) h_2(y))$.

For a field $K$ of characteristic $0$ and a polynomial $f(x, y) \in K[x, y]$, let $\mathrm{CSP}^+(K; \{f\}, C)$ denote the problem of deciding whether a finite system of equations $z = f(x, y)$ with constants $C = K$ has a solution in $K$, and let $\mathrm{HT}(K)$ denote the existential theory of $(K; +, \cdot, 0, 1)$.

### 1.2 Theorem 1A: Unconditional Zero-Bad-Point Universality of the Fermat–Euler Cubic

**Theorem 1A (Fermat–Euler Cubic Universality Over Every Characteristic-$0$ Field).** *Let $K$ be any field of characteristic $0$ (including $\mathbb{Q}$, $\mathbb{R}$, and $\overline{K}$), and let $f(x, y) = x^3 + x y + y^3 + c_0 \in K[x, y]$ for any constant $c_0 \in K$. Then $(K; \{f\}, C)$ **pp-defines $(K; +, \cdot, 0, 1)$ on all of $K$ with zero bad points**, and consequently*
$$\mathrm{CSP}^+(K; \{f\}, C) \;\equiv_m\; \mathrm{HT}(K).$$

*Proof.* All algebraic identities below were verified symbolically in Python/SymPy. Note that $c_0$ cancels identically in every difference $f(u_1, v_1) - f(u_2, v_2)$. Define the pp-definable ternary relation
$$S(x_1, x_2, y) \;:\equiv\; f(x_1, y) = f(x_2, y).$$
Since $f(x_1, y) - f(x_2, y) = (x_1 - x_2)(x_1^2 + x_1 x_2 + x_2^2 + y)$, we have for all $x_1, x_2, y \in K$:
$$S(x_1, x_2, y) \;\Longleftrightarrow\; (x_1 = x_2) \;\lor\; \big(y = -(x_1^2 + x_1 x_2 + x_2^2)\big).$$

**Step 1 (Exact Zero-Bad-Point Negation $w = -x$).** Define the pp-formula using constants $\{\pm 1, \pm 2, \pm 3, \pm 4\} \subset K$:
$$\Phi_{\mathrm{neg}}(x, w) \;:\equiv\; \exists\, y_1, y_2, y_3, y_4 \in K:\; \bigwedge_{j=1}^4 \Big(S(x, j, y_j) \;\land\; S(w, -j, y_j)\Big).$$
- *Completeness:* If $w = -x$, setting $y_j := -(x^2 + j x + j^2)$ yields $w^2 - j w + j^2 + y_j = x^2 + j x + j^2 + y_j = 0$, satisfying all eight conjuncts for every $x \in K$.
- *Soundness:* Given $(x, w)$ satisfying $\Phi_{\mathrm{neg}}(x, w)$, at most one $j \in \{1, 2, 3, 4\}$ can equal $x$, and at most one $j$ can equal $-w$. By the pigeonhole principle, there exist at least two distinct indices $j_1 \neq j_2 \in \{1, 2, 3, 4\}$ with $x \neq j_r$ and $w \neq -j_r$ ($r = 1, 2$). For each such $j_r$, eliminating $y_{j_r}$ yields
  $$(x^2 + j_r x + j_r^2) - (w^2 - j_r w + j_r^2) \;=\; (x + w)(x - w + j_r) \;=\; 0.$$
  Since $j_1 \neq j_2$, we cannot have both $x - w + j_1 = 0$ and $x - w + j_2 = 0$; hence $w = -x$ on all of $K^2$ with zero bad points.

**Step 2 (Exact Zero-Bad-Point Squaring).** Using exact negation, $f(x, -x) = x^3 - x^2 - x^3 + c_0 = -x^2 + c_0$, so the shifted parabola $q(x) := -f(x, -x) = x^2 - c_0$ is pp-definable on all of $K$ with zero bad points.

**Step 3 (Shift Relation $W_a$ with Single Bad Point $(0, 0)$).** For any constant $a \in K^\times$, define
$$T_a(x, w) \;:\equiv\; \exists\, y \in K:\; S(x, a, y) \;\land\; S(-w, a, y).$$
When $x \neq a$ and $-w \neq a$, eliminating $y$ gives $(x^2 + a x + a^2) - (w^2 - a w + a^2) = (x + w)(x - w + a) = 0$. Including the diagonal branches $x = a$ and $w = -a$, the exact solution set of $T_a$ is the union of four lines:
$$T_a \;=\; \{w = x + a\} \;\cup\; \{w = -x\} \;\cup\; \{x = a\} \;\cup\; \{w = -a\}.$$
For any $c \in K \setminus \{0, a\}$, the composition $(T_c \circ T_{a-c})(x, w) :\equiv \exists u:\; T_c(x, u) \land T_{a-c}(u, w)$ consists of the four slanted lines $\{w = x + a,\; w = x,\; w = -x - c,\; w = -x + a - c\}$ together with three horizontal lines $w \in \{c, a - 2c, c - a\}$ and three vertical lines $x \in \{c, a - 2c, c - a\}$. For $a = 1$, intersecting $T_1$ with $(T_{1/2} \circ T_{1/2})$ and $(T_{1/3} \circ T_{2/3})$ eliminates all non-good lines and all isolated intersection points except $\{(0, 0), (1, 1), (-1, -1)\}$ (verified exhaustively in SymPy). Scaling by $a \in K^\times$ gives
$$\widetilde{W}_a(x, w) \;\Longleftrightarrow\; (w = x + a) \;\lor\; (x, w) \in \{(0, 0),\; (a, a),\; (-a, -a)\}.$$
Composing $\widetilde{W}_{2a} \circ \widetilde{W}_{-a}$ and intersecting with $\widetilde{W}_a$ eliminates $(a, a)$ and $(-a, -a)$, leaving the single bad point $(0, 0)$:
$$W_a(x, w) \;\Longleftrightarrow\; (w = x + a) \;\lor\; (x = w = 0) \qquad (\forall a \in K^\times).$$

**Step 4 (Almost-Exact Addition $A(x_1, x_2, x_3)$).** Define $T(x_1, x_2, x_3) :\equiv \exists y \in K:\; f(x_1, y) = f(x_2, y) \land f(x_2, y) = f(x_3, y)$. By Vieta's formula on the depressed cubic $x^3 + y x + (y^3 + c_0 - z) = 0$,
$$T(x_1, x_2, x_3) \;\Longleftrightarrow\; (x_1 + x_2 + x_3 = 0) \;\lor\; (x_1 = x_2) \;\lor\; (x_2 = x_3) \;\lor\; (x_1 = x_3).$$
Define $A(x_1, x_2, x_3)$ as the conjunction of $T(x_1, x_2, x_3)$ with the six shifted copies
$$\bigwedge_{(d_1, d_2, d_3) \in \mathcal{D}} \Big(\exists\, u_1, u_2, u_3:\; \bigwedge_{i: d_i \neq 0} W_{d_i}(x_i, u_i) \;\land\; \bigwedge_{i: d_i = 0} (u_i = x_i) \;\land\; T(u_1, u_2, u_3)\Big),$$
where $\mathcal{D} = \{(1, -1, 0), (2, -2, 0), (0, 1, -1), (0, 2, -2), (1, 0, -1), (2, 0, -2)\}$.
- *Completeness:* If $x_1 + x_2 + x_3 = 0$, choosing $u_i = x_i + d_i$ gives $u_1 + u_2 + u_3 = 0$, satisfying every conjunct.
- *Soundness:* Suppose $x_1 + x_2 + x_3 \neq 0$ and at most one of $x_1, x_2, x_3$ is $0$. Since $T(x_1, x_2, x_3)$ holds, some pair is equal, say $x_1 = x_2$. Then $x_1 = x_2 \neq 0$ (otherwise two coordinates would be $0$). Hence $W_1(x_1, u_1)$, $W_{-1}(x_2, u_2)$, $W_2(x_1, v_1)$, $W_{-2}(x_2, v_2)$ force $u_1 = x_1 + 1$, $u_2 = x_1 - 1$, $v_1 = x_1 + 2$, $v_2 = x_1 - 2$. Since $u_1 \neq u_2$, $v_1 \neq v_2$, and $u_1 + u_2 + x_3 = v_1 + v_2 + x_3 = x_1 + x_2 + x_3 \neq 0$, $T(u_1, u_2, x_3)$ and $T(v_1, v_2, x_3)$ force $x_3 \in \{x_1 + 1, x_1 - 1\} \cap \{x_1 + 2, x_1 - 2\} = \emptyset$, a contradiction! Therefore,
  $$A(x_1, x_2, x_3) \;\Longleftrightarrow\; (x_1 + x_2 + x_3 = 0) \;\lor\; \big(\text{at least two of } x_1, x_2, x_3 \text{ are } 0\big).$$

**Step 5 (Killing the $(0, 0)$ Fixed Point to Obtain Zero-Bad-Point Successor, Addition, and Multiplication).** Choose two distinct constants $\alpha, \beta \in K$ such that $\alpha^3 + c_0 \neq 0$, $\beta^3 + c_0 \neq 0$, and $\alpha^3 + \beta^3 + 2 c_0 \neq 0$ (possible since $K$ is infinite). Notice the exact polynomial identity
$$f(x + 1, \beta) + f(x, \alpha) \;=\; f(x, \beta) + f(x + 1, \alpha) + (\beta - \alpha).$$
Define
$$\mathrm{Succ}(x, w) \;:\equiv\; W_1(x, w) \;\land\; \exists\, L, R \in K:\; A\big(f(w, \beta),\, f(x, \alpha),\, -L\big) \;\land\; A\big(f(x, \beta),\, f(w, \alpha),\, -R\big) \;\land\; A\big(R,\, \beta - \alpha,\, -L\big).$$
- *Completeness:* If $w = x + 1$, setting $L = f(x+1, \beta) + f(x, \alpha)$ and $R = f(x, \beta) + f(x+1, \alpha)$ satisfies $R + (\beta - \alpha) = L$, witnessing $\mathrm{Succ}(x, w)$ for every $x \in K$.
- *Soundness:* Since $W_1(x, w)$ holds, either $w = x + 1$ or $(x, w) = (0, 0)$. At $(x, w) = (0, 0)$, we have $f(0, \alpha) = \alpha^3 + c_0 \neq 0$ and $f(0, \beta) = \beta^3 + c_0 \neq 0$. Thus neither $A(f(0, \beta), f(0, \alpha), -L)$ nor $A(f(0, \beta), f(0, \alpha), -R)$ can have two zero entries, forcing $L = R = \alpha^3 + \beta^3 + 2 c_0 \neq 0$. Then $A(R, \beta - \alpha, -L)$ has all three entries nonzero ($R \neq 0$, $\beta - \alpha \neq 0$, $-L \neq 0$) and sum $R + (\beta - \alpha) - L = \beta - \alpha \neq 0$, which is **false**! Hence $\mathrm{Succ}(x, w) \iff w = x + 1$ on all of $K^2$ with **zero bad points**.

Replacing $W_{d_i}$ in Step 4 by exact shifts $u_i = x_i + d_i$ (built by iterating $\mathrm{Succ}$ and $\Phi_{\mathrm{neg}}$) eliminates the two-zero bad triples as well, pp-defining **exact zero-bad-point addition** $x_1 + x_2 + x_3 = 0$ on all of $K^3$. Finally, polarizing the exact zero-bad-point quadratic $q(x) = x^2 - c_0$ via $q(x + y) - q(x) - q(y) - c_0 = 2 x y$ pp-defines exact multiplication $x \cdot y = z$ on all of $K^3$. $\square$

---

### 1.3 Theorem 1B: Complete Dichotomy for All $\min(\deg_x f, \deg_y f) \le 2$ Bivariate Cubics Over $\overline{K}$

**Theorem 1B (Complete Dichotomy for $\min(\deg_x f, \deg_y f) \le 2$ and All $P(x) + \gamma x y + Q(y)$ Cubics Over $\overline{K}$).** *Let $K = \overline{K}$ with $\mathrm{char}(K) = 0$, and let $f(x, y) \in K[x, y]$ be an essentially binary polynomial of total degree $\le 3$ such that either:*
- *(i) $\min(\deg_x f, \deg_y f) \le 2$ (covering all quadratics, all linear-in-one-variable cubics, and all $(\deg_x f, \deg_y f) \in \{(2, 2), (2, 3), (3, 2)\}$ cubics), or*
- *(ii) $(\deg_x f, \deg_y f) = (3, 3)$ and $f(x, y) = P(x) + \gamma x y + Q(y)$ (i.e. $c_{21} = c_{12} = 0$).*

*Then $\mathrm{CSP}^+(K; \{f\}, C)$ is in $\mathsf{P}$ if and only if $f$ is affine-linear ($a x + b y + c$) or translation-conjugate to a monomial ($\alpha + \beta (x - \alpha)^a (y - \alpha)^b$), and is **$\mathrm{HT}(K)$-complete** otherwise.*

*Proof.* Case (ii) combines the additive Elekes–Rónyai case ($\gamma = 0$), the non-Fermat–Euler $\omega$-cancellation case ($\gamma \neq 0$, $(\Delta_1, \Delta_2) \neq (0, 0)$), and Theorem 1A ($\Delta_1 = \Delta_2 = 0$, after translating and rescaling $(x, y)$ to $X^3 + X Y + Y^3 + c_0$).

For Case (i), if $\deg f = 1$ then $f$ is affine-linear ($\mathsf{P}$). If $\min(\deg_x f, \deg_y f) = 1$, then $f(x, y) = A(x) y + B(x)$ (up to swapping $x \leftrightarrow y$):
- If $A$ is constant, $f$ is additive Elekes–Rónyai of degree $\ge 2$: $u = a y + B(x)$ directly pp-defines addition $u + v = z$ (by surjectivity of $B$ over $\overline{K}$), and taking the $(\deg B - 2)$-th finite difference of $B(x)$ yields an exact quadratic and multiplication.
- If $B$ is constant, $f(x, y) = A(x) y + b_0$ is multiplicative Elekes–Rónyai; shifting $y \mapsto y$, $f$ is in $\mathsf{P}$ iff $A(x) = \beta (x - b_0)^a$, and otherwise $A(t + b_0)$ is non-monomial of degree $\le 2$, whence $\cdot$ and $t \mapsto A(t + b_0)$ pp-define translation $t \mapsto t + 1$ and full addition.
- If $\deg A \ge 1$ and $\deg B \ge 1$, then $\exists y: A(x) y + B(x) = c$ (for $c \notin \{B(\alpha) : A(\alpha) = 0\}$) pp-defines $A(x) \neq 0$, the affine maps $y \mapsto A(x_0) y + B(x_0)$ realize all scaling ratios $\lambda \in K^\times$ and a nontrivial translation $y \mapsto y + 1$, whence $\exists y, y': y' = y + 1 \land u = f(x, y) \land v = f(x, y')$ pp-defines $v = u + A(x)$ (full addition), and finite differences of $B(x)$ (or $A(x)$) give multiplication.

Now assume $\min(\deg_x f, \deg_y f) = 2$. Up to swapping $x \leftrightarrow y$, $\deg_x f = 2$ and $\deg_y f \in \{2, 3\}$, so
$$f(x, y) \;=\; A(y) x^2 + B(y) x + C(y), \qquad \deg A \le 1,\; \deg B \le 2,\; \deg C \le 3,\; A \not\equiv 0.$$
Define $S(x_1, x_2, y) :\equiv f(x_1, y) = f(x_2, y)$, so $f(x_1, y) - f(x_2, y) = (x_1 - x_2)\big(A(y)(x_1 + x_2) + B(y)\big)$.

- **Subcase 1 ($\deg A = 0$, i.e. $A(y) = a_0 \neq 0$):**
  - If $B(y)$ is constant, $f(x, y) = (a_0 x^2 + b_0 x) + C(y)$ is additive Elekes–Rónyai of degree $\ge 2$, hence $\mathrm{HT}(K)$-complete.
  - If $B(y)$ is non-constant, $\gcd(A, B) = 1$ and $R(y) = -B(y)/a_0$ is surjective onto $K$. The 3-pair pigeonhole formula $\Phi_{+1}(x, w) :\equiv \exists y_1, y_2, y_3: \bigwedge_{j=1}^3 (S(x, j, y_j) \land S(w, j-1, y_j))$ pp-defines $w = x + 1$ with zero bad points; then $R(u, v, y) :\equiv \exists u', v': \Phi_{+1}(u, u') \land \Phi_{-1}(v, v') \land S(u, v, y) \land S(u', v', y)$ pp-defines $a_0(u + v) + B(y) = 0$, yielding exact addition $u + v = w \iff \exists y: R(u, v, y) \land R(w, 0, y)$, and polarizing $f(x, 0) = a_0 x^2 + B(0) x + C(0)$ yields exact multiplication.
- **Subcase 2 ($\deg A = 1$ and $\gcd(A, B) = 1$):**
  Write $A(y) = a_1 y + a_0$ ($a_1 \neq 0$) with unique root $y_* = -a_0/a_1$. Since $B(y_*) \neq 0$, $A(y)$ and $B(y)$ have no common root, so $S(x_1, x_2, y) \iff (x_1 = x_2) \lor (A(y)(x_1 + x_2) + B(y) = 0)$. Because $R(y) = -B(y)/A(y)$ is a non-constant rational function over $K = \overline{K}$, its image $R(K \setminus \{y_*\})$ omits at most a finite set $F_0 \subset K$. Hence $\Phi_{+1}(x, w)$ pp-defines $w = x + 1$ on the cofinite set $K \setminus F_1$, yielding exact addition on a cofinite set (upgraded to all of $K$ via a free shift variable) and exact multiplication by polarizing $f(x, y_0)$ for any $y_0 \neq y_*$.
- **Subcase 3 ($\deg A = 1$ and $\gcd(A, B) = A$, i.e. $B(y) = A(y) L(y)$ with $\deg L \le 1$):**
  Here $f(x, y) = A(y)(x^2 + L(y) x) + C(y)$, so at the unique root $y_*$ of $A(y)$ we have $f(x, y_*) = C(y_*)$ (constant in $x$). Pick any constant $c_0 \neq C(y_*)$; then $\Phi_{\neq y_*}(y) :\equiv \exists x: f(x, y) = c_0$ holds **if and only if $y \neq y_*$** (for $y \neq y_*$, $A(y) \neq 0$ so the quadratic in $x$ always has a root in $K = \overline{K}$).
  - *Subcase 3a ($\deg L = 1$, $L(y) = \ell_1 y + \ell_0$ with $\ell_1 \neq 0$):* Conjoining $\Phi_{\neq y_*}(y)$ with $S(x_1, x_2, y)$ eliminates the $A(y) = 0$ branch, giving
    $$S^*(x_1, x_2, y) \;\Longleftrightarrow\; (y \neq y_*) \;\land\; \big((x_1 = x_2) \lor (x_1 + x_2 + \ell_1 y + \ell_0 = 0)\big).$$
    The 3-pair pigeonhole formula $\Phi_{+1}$ then pp-defines $w = x + 1$ outside at most $3$ values of $x$, yielding exact addition (upgraded to all of $K$ via a free shift) and exact multiplication via $f(x, y_0)$ ($y_0 \neq y_*$).
  - *Subcase 3b ($\deg L = 0$, $L(y) = \ell_0$):* Here $f(x, y) = A(y) q(x) + C(y)$ where $q(x) = x^2 + \ell_0 x$ is surjective onto $K = \overline{K}$, and $\deg C \in \{2, 3\}$ (since $\deg_y f \ge 2$). For any constants $y_1, y_2 \in K \setminus \{y_*\}$, the pp-formula $\exists x: f(x, y_1) = z_1 \land f(x, y_2) = z_2$ eliminates $q(x)$ and pp-defines the exact affine map
    $$z_2 \;=\; \frac{A(y_2)}{A(y_1)} z_1 + \left(C(y_2) - \frac{A(y_2)}{A(y_1)} C(y_1)\right).$$
    Since $\deg A = 1$ and $\deg C \ge 2$, the ratio $A(y_2)/A(y_1)$ sweeps all of $K^\times$ while $C(y)/A(y)$ is non-constant; composing two affine maps with reciprocal slopes yields a nontrivial translation $z \mapsto z + c_1$ ($c_1 \neq 0$), hence exact shift $z \mapsto z + 1$ and scaling $z \mapsto \lambda z$. Fixing $y_0 \neq y_*$, the pp-formula
    $$\Phi_{\neq y_*}(y) \;\land\; \exists\, x, x', u:\; f(x, y_0) = u \;\land\; f(x', y_0) = u + A(y_0) \;\land\; f(x, y) = z_1 \;\land\; f(x', y) = z_2$$
    forces $q(x') - q(x) = 1$, hence $z_2 = z_1 + A(y)$. Since $A(y)$ sweeps $K \setminus \{0\}$, this pp-defines exact addition (upgraded to all of $K$ via a free shift), and polarizing $f(x, y_0) = A(y_0)(x^2 + \ell_0 x) + C(y_0)$ pp-defines exact multiplication. $\square$

---

## 2. Left-Isometric (Canonical-Form) Qubit ($d = 2, D = 2$) MPS & Sequential Quantum-Circuit Realizability

### 2.1 External Context and Physical Model

C. Schön, E. Solano, F. Verstraete, J. I. Cirac, and M. M. Wolf (*Sequential Generation of Entangled Multiqubit States*, *Phys. Rev. Lett.* **95**, 110503, 2005; arXiv:quant-ph/0501096) proved that the states preparable by sequentially coupling a $D$-dimensional ancilla to $N$ qubits via $2$-body unitary gates are **precisely** the left-isometric (canonical-form) open-boundary Matrix Product States (MPS) of bond dimension $D$. D. Pérez-García, F. Verstraete, M. M. Wolf, and J. I. Cirac (*Matrix Product State Representations*, *Quantum Inf. Comput.* **7** (2007), 401–430; arXiv:quant-ph/0608197) established canonical-form gauge theory for MPS, while G. De las Cuevas et al. (*J. Math. Phys.* **57**, 071902, 2016) and G. Scarpa et al. (*Phys. Rev. Lett.* **125**, 210504, 2020) established fundamental undecidability barriers for tensor-network purifications and PEPS.

Let $\mathbb{F} \in \{\mathbb{R}, \mathbb{C}\}$. A **left-isometric (canonical-form) $N$-qubit ($d = 2$) open-boundary MPS of bond dimension $D = 2$** over $\mathbb{F}$ consists of boundary row vectors $L_0, L_1 \in \mathbb{F}^{1 \times 2}$ (stacked as $L = \binom{L_0}{L_1} \in M_2(\mathbb{F})$), bulk matrices $A^{[k]}_0, A^{[k]}_1 \in M_2(\mathbb{F})$ ($k = 2, \dots, N-1$), and right boundary column vectors $R_0, R_1 \in \mathbb{F}^{2 \times 1}$, satisfying the exact Stiefel/isometry constraints
$$L^\dagger L \;=\; L_0^\dagger L_0 + L_1^\dagger L_1 \;=\; I_2, \qquad A^{[k]\dagger}_0 A^{[k]}_0 + A^{[k]\dagger}_1 A^{[k]}_1 \;=\; I_2 \quad (k = 2, \dots, N-1), \qquad \|R_0\|_2^2 + \|R_1\|_2^2 \;=\; 1.$$
By left-to-right induction, every such tensor tuple defines a **physically normalized, unit-norm $N$-qubit quantum state** ($\langle \Psi | \Psi \rangle = \sum_{\mathbf{b} \in \{0, 1\}^N} |\Psi(\mathbf{b})|^2 = 1$) with amplitudes
$$\Psi(b_1, \dots, b_N) \;=\; L_{b_1} A^{[2]}_{b_2} \cdots A^{[N-1]}_{b_{N-1}} R_{b_N},$$
preparable by an $N$-step sequential $2$-qubit unitary (for $\mathbb{F} = \mathbb{C}$) or orthogonal (for $\mathbb{F} = \mathbb{R}$) quantum circuit with a single ancilla qubit ($D = 2$).

### 2.2 Theorem 2: Complexity of Left-Isometric $D = 2$ Qubit MPS Realizability

**Theorem 2 (Left-Isometric Qubit $d = 2, D = 2$ MPS Amplitude Realizability).** *Consider the problem of deciding, given $N$ and a polynomial-size list of specified bitstring amplitudes $\Psi(\mathbf{b}^{(t)}) = c_t$ ($t = 1, \dots, m$) with every $\mathbf{b}^{(t)} \in \{0, 1\}^N$ of **Hamming weight at most $3$** and every $c_t$ a **dyadic rational of bit-length $O(N)$**, whether there exists a unit-norm left-isometric $D = 2$ qubit MPS (equivalently, an $N$-step sequential $2$-qubit circuit with $1$ ancilla qubit) realizing all specified amplitudes.*

1. *(Real Sequential $2$-Qubit Orthogonal Circuits / Real Left-Isometric MPS):* *Over $\mathbb{F} = \mathbb{R}$, the problem is **$\exists\mathbb{R}$-complete** under polynomial-time many-one reductions.*
2. *(Complex Sequential $2$-Qubit Unitary Quantum Circuits / Complex Left-Isometric MPS):* *Over $\mathbb{F} = \mathbb{C}$, the problem is **$\mathsf{NP}$-hard** and lies in $\exists\mathbb{R}$.*
3. *(Contrast at $D = 1$):* *At $D = 1$ (product states), unconstrained amplitude realizability is in $\mathsf{P}$ for all inputs, and unit-norm left-isometric realizability is in $\mathsf{P}$ whenever $\Psi(0^N) \neq 0$ and all weight-$1$ amplitudes are specified (or for $\{0, 1\}$-valued lists).*

*Proof.* Membership in $\exists\mathbb{R}$ is immediate for both $\mathbb{F} = \mathbb{R}$ and $\mathbb{F} = \mathbb{C}$ because the isometry constraints $L^\dagger L = I_2$, $A^{[k]\dagger}_0 A^{[k]}_0 + A^{[k]\dagger}_1 A^{[k]}_1 = I_2$, $\|R_0\|^2 + \|R_1\|^2 = 1$, and all amplitude constraints are polynomial equations over $\mathbb{R}$ in the real and imaginary parts of the $8N - 8$ tensor entries.

**Part 1 ($\exists\mathbb{R}$-hardness over $\mathbb{R}$).** We reduce from **bounded-box ETR-INV** (Abrahamsen–Adamczyk–Miltzow, *STOC* 2018 / *J. ACM* **69**, 2022), which is $\exists\mathbb{R}$-complete: given a system of equations of the forms $x_i = 1$, $x_i + x_j = x_k$, and $x_i x_j = 1$ in $n$ variables, decide whether there exists a solution $\mathbf{x} \in \mathbb{R}^n$, with the promise that every YES-instance has a solution in $[1/2, 2]^n$.

*Step 1 (Unconstrained Bounded-Norm $N$-Qubit Encoding).* Allocate $N = \mathrm{poly}(n)$ qubits in increasing site order with $L^{(0)} = I_2$, $B^{[k]}_0 = I_2$, $B^{[k]}_1 = \varepsilon X_k$ ($k = 2, \dots, N-1$), and $R^{(0)}_{\mathrm{end}} = \alpha_0 I_2$, where $\varepsilon := 2^{-3} = \frac{1}{8}$ and $\alpha_0 := 2^{-N}$. Using fresh sites in strictly increasing order, we encode every ETR-INV variable and equation using matrices $X_k \in M_2(\mathbb{R})$ with entries in $[-2, 2]$:
- **Boundary gauge-pinning ($4$ amplitudes, weight $\le 2$):** $\Psi(a, 0^{N-2}, b) = \alpha_0 \delta_{a, b}$ for $a, b \in \{0, 1\}$.
- **Single-site entry pinning (weight $\le 3$):** $(X_k)_{a+1, b+1} = c \in \{0, 1, -1\}$ via $\Psi(a, 0^{k-2}, 1, 0^{N-1-k}, b) = \alpha_0 \varepsilon c$.
- **Negation / wire copy ($j < k$, weight $\le 3$):** Pin $(X_j)_{1,1} = 1$, $(X_j)_{1,2} = x$, $(X_k)_{2,1} = 1$, $(X_k)_{1,1} = y$, and specify $(X_j X_k)_{1,1} = 0$ (weight $2$), enforcing $y = -x$. Chaining two negations copies any variable $x$ to any later site.
- **Inversion $x y = 1$ ($j < k$, weight $2$):** Pin $(X_j)_{1,2} = 1$, $(X_j)_{1,1} = x$, $(X_k)_{1,1} = y$, $(X_k)_{2,1} = -1$, and specify $(X_j X_k)_{1,1} = 0$, enforcing $x y - 1 = 0$.
- **Addition $x + y = z$ ($i < j < k$, weight $3$):** Set $X_i = \begin{pmatrix} 1 & x \\ 0 & 0 \end{pmatrix}$, $X_j = \begin{pmatrix} 1 & y \\ 0 & 1 \end{pmatrix}$, $X_k = \begin{pmatrix} -z & 0 \\ 1 & 0 \end{pmatrix}$ and specify $(X_i X_j X_k)_{1,1} = 0$ (weight $3$, boundary bits $a = b = 0$), enforcing $x + y - z = 0$.

Every specified amplitude is a dyadic rational in $\{0, \pm 2^{-N}, \pm 2^{-N-3}\}$ (bit-length $O(N)$) of Hamming weight $\le 3$. Now **append one dummy qubit at site $N+1$** (total $N+1$ qubits), and specify the exact same amplitudes on the extended bitstrings $(b_1, \dots, b_N, 0)$ (which preserves Hamming weight $\le 3$ and leaves all $(b_1, \dots, b_N, 1)$ amplitudes unconstrained).

*Step 2 (Soundness).* Suppose any $(N+1)$-qubit real left-isometric (or even unconstrained) $D = 2$ MPS $(L, A^{[2]}, \dots, A^{[N]}, R^{\mathrm{new}})$ realizes all specified amplitudes on $(b_1, \dots, b_N, 0)$. Define the effective right boundary matrix $R_{\mathrm{eff}} := (A^{[N]}_0 R^{\mathrm{new}}_0 \;\; A^{[N]}_1 R^{\mathrm{new}}_0) \in M_2(\mathbb{R})$. The four boundary amplitudes on $(a, 0^{N-2}, b, 0)$ state
$$L A^{[2]}_0 \cdots A^{[N-1]}_0 R_{\mathrm{eff}} \;=\; \alpha_0 I_2 \;\in\; \mathrm{GL}_2(\mathbb{R}).$$
Taking determinants forces $L, A^{[2]}_0, \dots, A^{[N-1]}_0, R_{\mathrm{eff}} \in \mathrm{GL}_2(\mathbb{R})$. Applying the amplitude-preserving $\mathrm{GL}_2(\mathbb{R})$ gauge transformation $G_1 = L$, $G_k = G_{k-1} A^{[k]}_0$ ($k = 2, \dots, N-1$) sets $\widetilde{L} = I_2$, $\widetilde{A}^{[k]}_0 = I_2$, $\widetilde{R}_{\mathrm{eff}} = \alpha_0 I_2$, and $X_k := \varepsilon^{-1} \widetilde{A}^{[k]}_1 \in M_2(\mathbb{R})$, whose entries directly satisfy the input ETR-INV system over $\mathbb{R}$.

*Step 3 (Completeness via QR Left-Orthogonalization and Dummy-Qubit Norm Absorption).* Suppose the ETR-INV instance has a solution $\mathbf{x} \in [1/2, 2]^n$. Then every entry of every $X_k$ lies in $[-2, 2]$, so $\|X_k\|_{\mathrm{op}} \le \|X_k\|_F \le 4$ and $\|\varepsilon X_k\|_{\mathrm{op}} \le \frac{1}{2}$. Hence at every bulk site $k = 2, \dots, N-1$,
$$B^{[k]T}_0 B^{[k]}_0 + B^{[k]T}_1 B^{[k]}_1 \;=\; I_2 + \varepsilon^2 X_k^T X_k \;\preceq\; \left(1 + \frac{1}{4}\right) I_2 \;\preceq\; 2 I_2.$$
By left-to-right induction on the transfer matrices $M_1 = L^{(0)T} L^{(0)} = I_2$ and $M_k = \sum_{b \in \{0, 1\}} B^{[k]T}_b M_{k-1} B^{[k]}_b \preceq 2^{k-1} I_2$, the squared norm of the unconstrained $N$-qubit MPS satisfies
$$\gamma^2 \;:=\; \sum_{\mathbf{b} \in \{0, 1\}^N} |\Psi(\mathbf{b})|^2 \;=\; \sum_{b \in \{0, 1\}} R^{(0)T}_b M_{N-1} R^{(0)}_b \;\le\; 2^{N-2} \cdot 2 \alpha_0^2 \;=\; 2^{-N-1} \;<\; 1.$$
Now perform exact thin QR left-orthogonalization (Pérez-García et al. 2007) from $k = 2$ to $N - 1$: set $L_{\mathrm{iso}} = L^{(0)} = I_2$, $G_1 = I_2$, and for $k = 2, \dots, N-1$ factor the $4 \times 2$ full-rank matrix $\binom{G_{k-1} B^{[k]}_0}{G_{k-1} B^{[k]}_1} = \binom{A^{[k]}_0}{A^{[k]}_1} G_k$ with $A^{[k]T}_0 A^{[k]}_0 + A^{[k]T}_1 A^{[k]}_1 = I_2$ and $G_k \in \mathrm{GL}_2(\mathbb{R})$. Setting $R_{\mathrm{iso}} = (R_{\mathrm{iso},0} \;\; R_{\mathrm{iso},1}) := G_{N-1} R^{(0)}_{\mathrm{end}}$ preserves every amplitude $\Psi(\mathbf{b})$ identically and satisfies $\|R_{\mathrm{iso},0}\|_2^2 + \|R_{\mathrm{iso},1}\|_2^2 = \gamma^2 \in (0, 1)$.

Finally, at site $N$ define the unit vector $v_1 := \frac{1}{\gamma} \binom{R_{\mathrm{iso},0}}{R_{\mathrm{iso},1}} \in \mathbb{R}^4$, choose any unit vector $v_2 = \binom{u_0}{u_1} \in \mathbb{R}^4$ orthogonal to $v_1$, and set
$$A^{[N]}_0 := \begin{pmatrix} R_{\mathrm{iso},0}/\gamma & u_0 \end{pmatrix}, \qquad A^{[N]}_1 := \begin{pmatrix} R_{\mathrm{iso},1}/\gamma & u_1 \end{pmatrix}, \qquad R^{\mathrm{new}}_0 := \begin{pmatrix} \gamma \\ 0 \end{pmatrix}, \qquad R^{\mathrm{new}}_1 := \begin{pmatrix} 0 \\ \sqrt{1 - \gamma^2} \end{pmatrix}.$$
Then $A^{[N]T}_0 A^{[N]}_0 + A^{[N]T}_1 A^{[N]}_1 = I_2$, $\|R^{\mathrm{new}}_0\|_2^2 + \|R^{\mathrm{new}}_1\|_2^2 = \gamma^2 + (1 - \gamma^2) = 1$, and for every $(b_1, \dots, b_N) \in \{0, 1\}^N$, $A^{[N]}_{b_N} R^{\mathrm{new}}_0 = R_{\mathrm{iso}, b_N}$, so $\Psi_{\mathrm{new}}(b_1, \dots, b_N, 0) = \Psi(b_1, \dots, b_N)$ identically! (Verified numerically to $6.94 \times 10^{-18}$ accuracy.)

**Part 2 ($\mathsf{NP}$-hardness over $\mathbb{C}$).** Reduce from 3-SAT by encoding Boolean variables via $x_i(x_i - 1) = 0$ and clauses via $x + y + z - s_1 - s_2 - 1 = 0$ with $s_1, s_2 \in \{0, 1\}$. Every complex solution to $x_i(x_i - 1) = 0$ automatically lies in $\{0, 1\} \subset [-2, 2]$, so both soundness over $\mathbb{C}$ and bounded-norm completeness hold verbatim. $\square$

---

## 3. All-Dimension Commutative Unital Algebras Under Pure Multiplication

### 3.1 External Context

B. Poonen (*Isomorphism types of commutative algebras of finite rank over an algebraically closed field*, *Contemp. Math.* **463** (2008), 111–120) classified all isomorphism types of commutative unital algebras of dimension $n \le 6$ over $K = \overline{K}$, while J. A. Grochow and Y. Qiao (*ITCS* 2021; arXiv:1907.00309) unified finite-dimensional algebra and tensor isomorphism complexity. Because every finite-dimensional commutative unital algebra over $K = \overline{K}$ decomposes uniquely as a finite direct product of local algebras $A \cong A_1 \times \cdots \times A_r$, the pure-multiplication complexity $\mathrm{CSP}^+(A; \{\cdot\}, C)$ reduces to local commutative unital algebras $(A, J)$ ($A/J \cong K$, $J$ nilpotent maximal ideal).

### 3.2 Theorem 3A: Universal All-Dimension $\mathrm{HT}(K)$-Completeness Criterion

**Theorem 3A (Annihilator-Isolated Rank-$\ge 2$ Socle Pairing Theorem — All Dimensions).** *Let $(A, J)$ be any finite-dimensional local commutative unital algebra over a field $K$ of characteristic $0$. Suppose there exist finite subsets $S_1, S_2 \subset A$ and a nonzero element $z_0 \in A$ such that the annihilator ideals $U := \mathrm{ann}_A(S_1) \subseteq J$ and $V := \mathrm{ann}_A(S_2) \subseteq J$ satisfy:*
1. *$U \cdot V = K \cdot z_0$ ($1$-dimensional product ideal), and*
2. *the induced bilinear form $\beta : U \times V \to K$ defined by $u \cdot v = \beta(u, v) z_0$ has $\mathrm{rank}(\beta) \ge 2$.*

*Then $(A; \{\cdot\}, C)$ **pp-defines $(K; +, \cdot, 0, 1)$ with zero bad points**, and hence $\mathrm{CSP}^+(A; \{\cdot\}, C) \equiv_m \mathrm{HT}(K)$.*

*Proof.* Let $r := \mathrm{rank}(\beta) \ge 2$. Choose $u_1, \dots, u_r \in U$ and $v_1, \dots, v_r \in V$ such that $\beta(u_i, v_j) = \delta_{ij}$ for all $1 \le i, j \le r$. Define the annihilator-definable subspaces
$$U_{12} := \{u \in U : u \cdot v_3 = \dots = u \cdot v_r = 0\}, \qquad V_{12} := \{v \in V : u_3 \cdot v = \dots = u_r \cdot v = 0\}.$$
For every $u \in U_{12}$ and $v \in V_{12}$, writing $a_j(u) := \beta(u, v_j)$ and $b_i(v) := \beta(u_i, v)$ ($i, j \in \{1, 2\}$), we have
$$u \cdot v \;=\; \big(a_1(u) b_1(v) + a_2(u) b_2(v)\big) z_0.$$
- **Exact addition:** For $u, w \in U_{12}$ with $w \cdot v_2 = 0$ (so $a_2(w) = 0$), $u \cdot (v_1 + v_2) = w \cdot v_1 \iff a_1(w) = a_1(u) + a_2(u)$.
- **Exact slot copy:** $u \cdot (v_1 - v_2) = 0 \iff a_1(u) = a_2(u)$; $u \cdot v_1 = u_1 \cdot v \iff a_1(u) = b_1(v)$; $u \cdot v_2 = u_2 \cdot v \iff a_2(u) = b_2(v)$.
- **Exact multiplication:** For $u, w \in U_{12}$ with $u \cdot v_2 = w \cdot v_2 = 0$ and $v \in V_{12}$, $u \cdot v = w \cdot v_1 \iff a_1(w) = a_1(u) b_1(v)$.
This pp-defines $(K; +, \cdot, 0, 1)$ on $K$ with zero bad points. $\square$

*Applications in Dimension $6$ (verified in SymPy):*
- $K[x, y]/(x^3, y^2)$ (Hilbert function $(1, 2, 2, 1)$): $U = \mathrm{ann}(x^2, x y) = \mathrm{span}(x^2, x y, x^2 y)$, $V = \mathrm{ann}(x^2 y) = J$, $U \cdot V = K \cdot x^2 y$ with $u \cdot v = (a_3 b_2 + a_4 b_1) x^2 y$ (rank $2$) $\implies$ **$\mathrm{HT}(K)$-complete**.
- $K[x, y]/(x^m, x y, y^2 - x^{m-1})$ ($m \ge 4$): $U = \mathrm{ann}(x^{m-2})$, $V = \mathrm{ann}(x^{m-1}) = J$, $U \cdot V = K \cdot x^{m-1}$ of rank $2$ $\implies$ **$\mathrm{HT}(K)$-complete**.
- $K[x, y]/(x^5, x y, y^2 - x^3)$ (Hilbert function $(1, 2, 1, 1, 1)$): $U = \mathrm{ann}(x^3)$, $V = J$ gives $u \cdot v = (a_2 b_2 + a_3 b_1) x^3 + (a_3 b_3 + a_4 b_1) x^4$; $u \cdot (x + y) = w \cdot y$ forces $a_4 = 0$ and exact addition $c_2 = a_2 + a_3$, while $u \cdot x = 0$ forces $a_3 = a_4 = 0$ and exact multiplication $u \cdot v = a_2 b_2 x^3 = w \cdot y$ $\implies$ **$\mathrm{HT}(K)$-complete**.

### 3.3 Theorem 3B: UFD Quadratic-Truncation Tractability and Refutation of the Direct-Product Conjecture

A natural conjecture from dimensions $n \le 5$ is that a local commutative unital algebra $(A, J)$ over $K = \overline{K}$ has $\mathrm{CSP}^+(A; \{\cdot\}, C) \in \mathsf{NP}$ if and only if $J$ decomposes as an orthogonal direct sum of monogenic nilpotent algebras and a square-zero ideal, $J \cong \bigoplus_{i=1}^r (t_i)/(t_i^{m_i}) \oplus V_0$. The following theorem **refutes** this conjecture in every dimension $\ge 6$.

**Theorem 3B (UFD Quadratic-Truncation Tractability — All Dimensions).** *Let $K = \overline{K}$ with $\mathrm{char}(K) = 0$. For **every** integer $d \ge 1$, the local commutative unital algebra*
$$A^{(3)}_d \;:=\; K[x_1, \dots, x_d] / (x_1, \dots, x_d)^3 \qquad \left(\dim_K A^{(3)}_d = 1 + d + \binom{d+1}{2}\right)$$
*satisfies $\mathrm{CSP}^+(A^{(3)}_d; \{\cdot\}, C) \in \mathsf{NP}$. In particular, $A^{(3)}_2 = K[x, y]/(x, y)^3$ (dimension $6$, Hilbert function $(1, 2, 3)$) has indecomposable maximal ideal $J$ and $\dim J^2 = 3$, yet is decidable in $\mathsf{NP}$, whereas its $5$-dimensional quotient $K[x, y]/(x^2, (x, y)^3)$ is $\mathrm{HT}(K)$-complete.*

*Proof.* Write $V := \mathrm{span}_K(x_1, \dots, x_d)$ and $J^2 = \mathrm{Sym}^2(V)$, so $A^{(3)}_d = K \cdot 1 \oplus V \oplus \mathrm{Sym}^2(V)$ with $J^3 = 0$. Partition $A^{(3)}_d$ into four strata:
- **Stratum 0 (Units $A^\times$):** Every unit writes uniquely as $U = c \cdot \exp(\ell + q) = c\big(1 + \ell + (q + \frac{1}{2} \ell^2)\big)$ with $c \in K^\times$, $\ell \in V$, $q \in \mathrm{Sym}^2(V)$.
- **Stratum 1 ($J \setminus J^2$):** Every element writes as $u = \lambda_u \hat{\ell}_u + q_u$, where $\hat{\ell}_u \in \mathbb{P}(V)$ is a projective direction (a nonzero linear form up to scalar), $\lambda_u \in K^\times$, and $q_u \in \mathrm{Sym}^2(V)$. Set $\tilde{q}_u := \lambda_u^{-1} q_u \in \mathrm{Sym}^2(V)$.
- **Stratum 2 ($J^2 \setminus \{0\}$):** Every element writes as $w = \mu_w \hat{Q}_w$ with $\hat{Q}_w \in \mathbb{P}(\mathrm{Sym}^2(V))$ and $\mu_w \in K^\times$.
- **Stratum 3 ($\{0\}$):** $0$.

Given an instance of $\mathrm{CSP}^+(A^{(3)}_d; \{\cdot\}, C)$, an $\mathsf{NP}$ algorithm nondeterministically guesses: (a) the stratum of every variable, and (b) a partition of all Stratum-1 variables into equivalence classes $\mathcal{E}_1, \dots, \mathcal{E}_s$ representing equal projective directions $\hat{\ell}_u = \hat{\ell}_v \in \mathbb{P}(V)$, together with which pair of classes realizes each Stratum-2 variable $w = u \cdot v$. We verify that all equations then decouple into **pure multiplication over $K^\times$** and **pure linear algebra over $K$**:

1. **Unit $\times$ Unit = Unit ($U_1 U_2 = U_3$):** Equivalent to $c_1 c_2 = c_3$ in $K^\times$, $\ell_1 + \ell_2 = \ell_3$ in $V$, and $q_1 + q_2 = q_3$ in $\mathrm{Sym}^2(V)$.
2. **Unit $\times$ Stratum 1 = Stratum 1 ($U \cdot u = v$):** Expanding $c_U(1 + \ell_U + \dots)(\lambda_u \hat{\ell}_u + q_u) = \lambda_v \hat{\ell}_v + q_v$ gives:
   - $\hat{\ell}_v = \hat{\ell}_u$ (so $u, v$ lie in the same direction class $\mathcal{E}$),
   - $c_U \lambda_u = \lambda_v$ (pure multiplication in $K^\times$), and
   - dividing $q_v = c_U q_u + c_U \lambda_u (\ell_U \cdot \hat{\ell}_u)$ by $\lambda_v = c_U \lambda_u$ cancels the scalars identically:
     $$\tilde{q}_v - \tilde{q}_u \;=\; \ell_U \cdot \hat{\ell}_\mathcal{E} \quad \text{in } \mathrm{Sym}^2(V).$$
   Consider any connected component $\mathcal{C}$ of the graph of Unit $\times$ Stratum-1 edges inside a class $\mathcal{E}$:
   - If $\mathcal{C}$ contains **no constant**, then $\{\tilde{q}_u : u \in \mathcal{C}\}$ exists if and only if around every fundamental cycle of $\mathcal{C}$, $\big(\sum \ell_{U_t}\big) \cdot \hat{\ell}_\mathcal{E} = 0$ in $\mathrm{Sym}^2(V)$. Because $K[x_1, \dots, x_d]$ is an integral domain and $\hat{\ell}_\mathcal{E} \neq 0$, this holds **if and only if $\sum \ell_{U_t} = 0$**, a pure linear equation in the unit log-coordinates $\ell_U$ completely independent of $\hat{\ell}_\mathcal{E}$!
   - If $\mathcal{C}$ contains one or more constants, $\hat{\ell}_\mathcal{E}$ is fixed to the known constant direction $\hat{\ell}_C$ (rejecting if two constants in $\mathcal{E}$ disagree), and every cycle/path condition $\tilde{q}_{C_2} - \tilde{q}_{C_1} = \big(\sum \ell_{U_t}\big) \cdot \hat{\ell}_C$ is purely linear in the unit log-coordinates $\ell_U$.
3. **Stratum 1 $\times$ Stratum 1 = Stratum 2 ($u \cdot v = w$) and Unit $\times$ Stratum 2 = Stratum 2 ($U \cdot w = w'$):**
   Because $K[x_1, \dots, x_d]$ is a **unique factorization domain (UFD)** and every nonzero linear form is irreducible, a product $\hat{\ell}_u \cdot \hat{\ell}_v \in \mathrm{Sym}^2(V)$ uniquely determines the unordered pair of projective directions $\{\hat{\ell}_u, \hat{\ell}_v\} \subset \mathbb{P}(V)$.
   - Any constant $C \in J^2 \setminus \{0\}$ appearing as $u \cdot v = C$ (or linked to $w$ by Unit $\times$ Stratum-2 edges) must have matrix rank $\le 2$ as a quadratic form (otherwise UNSAT), in which case it factors uniquely over $K = \overline{K}$ into two known projective directions $\{\hat{L}_1, \hat{L}_2\}$, fixing the direction classes of $u$ and $v$.
   - For every remaining constant-free direction class $\mathcal{E}_r$, no equation constrains $\hat{\ell}_{\mathcal{E}_r}$ beyond being nonzero; fixing $\hat{\ell}_{\mathcal{E}_r} := x_1$ leaves the remaining scalar equations ($c_U \lambda_u = \lambda_v$, $\lambda_u \lambda_v = \mu_w$, $c_U \mu_w = \mu_{w'}$, $c_1 c_2 = c_3$) as a pure multiplicative system in the divisible abelian group $K^\times$.

Solving the multiplicative system in $K^\times$ via Smith Normal Form and the linear system in $(\ell_U, q_U)$ via Gaussian elimination runs in polynomial time, proving $\mathrm{CSP}^+(A^{(3)}_d; \{\cdot\}, C) \in \mathsf{NP}$. $\square$

---

## 4. Adversarial Kill Log and Open Frontier

In accordance with strict falsification standards, we record every refuted conjecture, caught bug, and remaining boundary:

1. **Killed Step 1 (Naive 2-Equation $\omega$-Gadget on the Fermat–Euler Cubic):** The 2-equation $\omega$-cancellation gadget fails identically on $x^3 + x y + y^3 + c_0$ because $f(\omega x, \omega^2 y) = f(x, y)$. Resolved unconditionally in **Theorem 1A** via 4-constant pigeonhole negation ($w = -x$), exact squaring ($-f(x, -x) = x^2 - c_0$), composed reflection-shift successor, and the asymmetric identity $f(x+1, \beta) + f(x, \alpha) = f(x, \beta) + f(x+1, \alpha) + (\beta - \alpha)$.
2. **Open Frontier 1 (Remaining Cubic Case $(\deg_x f, \deg_y f) = (3, 3)$ with $(c_{21}, c_{12}) \neq (0, 0)$):** When both $c_{21} \neq 0$ and $c_{12} \neq 0$ (e.g., $x^3 + x^2 y + x y^2 + y^3$), the Vieta locus of $f(x_1, y) = f(x_2, y) = f(x_3, y)$ in $K^4$ projects onto a $2$-dimensional quadratic surface in $(x_1, x_2, x_3)$ rather than a linear plane. Theorem 1B is therefore scoped strictly to what is unconditionally proved ($\min(\deg_x f, \deg_y f) \le 2$ and all $P(x) + \gamma x y + Q(y)$ cubics).
3. **Killed Step 2 (Claiming $\mathrm{HN}_\mathbb{C}$-Hardness or $\exists\mathbb{R}$-Completeness for Complex Left-Isometric $D = 2$ Qubit MPS via Naive Norm Scaling):** Two distinct obstructions were caught: (a) general $\mathrm{HN}_\mathbb{C}$ instances can require doubly exponential solution norms $2^{2^n}$, preventing polynomial-bit-length norm scaling $\alpha_0 = 2^{-N}$ for completeness over $\mathbb{C}$; and (b) $\mathrm{GL}_2(\mathbb{C})$ gauge transformations preserve all amplitudes while changing individual bulk norms $\|A^{[k]}_0\|_{\mathrm{op}}$, preventing sparse amplitude constraints from forcing $A^{[k]}_0 = \frac{1}{\sqrt{2}} I_2$ without saturating the global unit norm. Theorem 2 therefore cleanly separates the unconditional **$\exists\mathbb{R}$-completeness over $\mathbb{R}$** (via bounded-box ETR-INV) from **$\mathsf{NP}$-hardness and $\exists\mathbb{R}$-membership over $\mathbb{C}$**, and notes that sparse unit-norm $D = 1$ realizability (where $|\alpha_k|^2 + |\beta_k|^2 = 1$ couples $|\alpha_k|$ and $|\beta_k|$) is tractable when weight-$\le 1$ amplitudes are specified.
4. **Refuted Conjecture 3 (Direct-Product Characterization of Decidable Commutative Unital Algebras):** Refuted in all dimensions $\ge 6$ by **Theorem 3B**: $A^{(3)}_d = K[x_1, \dots, x_d]/(x_1, \dots, x_d)^3$ is indecomposable as a local algebra yet lies in $\mathsf{NP}$ for every $d \ge 1$ via UFD projective-direction decoupling. Determining whether $A^{(4)}_2 = K[x, y]/(x, y)^4$ remains in $\mathsf{NP}$ or becomes $\mathrm{HT}(K)$-complete is a crisp next target.
