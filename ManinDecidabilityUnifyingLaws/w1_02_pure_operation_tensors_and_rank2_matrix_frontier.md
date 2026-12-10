# Pure-Operation Algebra Synthesis, Symmetric/Alternating 3-Tensor Walls, and the Rank-2 Partial Matrix Frontier

**Status:** Self-contained research monograph with complete proofs and an adversarial Self-Audit & Kill Log. Every theorem states its exact status (**UNCONDITIONAL** vs. **CONDITIONAL**). Extends [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md) and advances Open Problem 9 of [RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md).

---

## Executive Summary

Building on the **Single-Ternary-Gate Ring Synthesis Lemma** ($S_R(a, b, c) \iff ab + 1 = c$, valid over every commutative ring $R$ with $1 \neq 0$) and the **Universal Ternary-Synthesis Master Law** of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md), we establish four major advances across non-associative/ternary algebras, structured tensor completion, rank-$2$ partial matrix completion ($B_2$), and strictly faithful projective $4$-nets:

| Domain | Decidable / Tractable Side | $\mathrm{HT}$-Complete / Hard Side | Exact Algebraic Trigger |
| :--- | :--- | :--- | :--- |
| **Pure Associative Product** ($XY = Z$, no $+$) | **All** $\dim_K A \le 2$ over fields $K$ (incl. $K[\varepsilon]/(\varepsilon^2)$, $A_2(K)$); $\mathrm{SL}_2(\mathbb{Z})$ | $\dim = 3$: $T_2(R)$; $\dim = 4$: $M_2(R)$ (**all** rings $R$) | Non-trivial Peirce inner product ($\dim \ge 3$) |
| **Pure Jordan Product** ($X \bullet Y = XY+YX$) | $\dim_K \le 2$ associative Jordan algebras | $\dim = 3$: $\mathrm{Sym}_2(R)$; $T_2(R)$, $M_2(R)$ (**all** $R$, incl. $\mathrm{char}=2$) | Peirce $3$-space coupling ($\dim \ge 3$) |
| **Pure Jordan Triple** ($\{X,Y,Z\}=XYZ+ZYX$) | $\dim = 1$ ($2xyz$, multiplicative) | $\dim = 3$: $\mathrm{Sym}_2(R)$, $M_2(R)$ (**all** $R$, no $I_2$ needed) | Non-$1$D Peirce triple coupling |
| **Pure Lie Triple** ($[[X,Y],Z] = W$) | **All** $2$-step nilpotent algebras: $\mathfrak{h}_3(R)$, **$\mathfrak{sl}_2(\mathbb{F}_2[t])$** ($\mathsf{P}$) | $\dim = 2$: $\mathfrak{aff}_1(R)$ (**all** $R$); $\mathfrak{sl}_2(R)$ ($2$ n.z.d.) | Non-$2$-step-nilpotency ($[[\mathfrak{g},\mathfrak{g}],\mathfrak{g}] \neq 0$) |
| **Symmetric Partial 3-Tensors** (Waring rank $k$) | $k = 1$ ($\mathsf{NP}$-complete / $\mathbb{Z}$; binomial / fields) | **$k \ge 2$** ($\equiv_m \mathrm{HT}(R)$, **all** rings $R$) | Universal $k$-fold idempotent-permutation rigidity |
| **Alternating Partial 3-Tensors** (exterior $3$-forms) | *(none — no decidable $k \ge 1$!)* | **$k = 1$** (all $R$) & **$k \ge 2$** (all domains $R$) | $3 \times 3$ determinant already contains $S_R$ at $k = 1$ |
| **Rank-2 Partial Matrix Completion $B_2$** | Forest-supported patterns (always YES / $\mathsf{P}$) | **$B_2(K) \equiv_m \mathrm{HT}(K)$** (all fields $|K| \ge 7$ & local rings $|R/\mathfrak{m}| \ge 7$); **$B_2(\mathbb{Z})$ is $\mathsf{NP}$-hard** | Unit-inversion wire transport ($R^\times$ richness) |
| **Strictly Faithful $4$-Nets in $\mathbb{P}^2(K)$** | $3$-nets ($\mathsf{P}$ / decidable) | **Strictly faithful $4$-nets** ($\Delta_{\mathrm{var}} \le 3$, $\equiv_m \mathrm{HT}(K)$, all infinite $K$) | $3$-term free splitting + per-gate Zariski avoidance |

### Headline Breakthroughs

1. **Theorem 1 (Grand Pure-Operation Synthesis Classification — UNCONDITIONAL):** Across associative, Lie, Jordan, Jordan triple, and Lie triple algebras (with **no** addition symbol $+$ in the language), we classify the exact dimension and structural thresholds separating decidability from $\mathrm{HT}(R)$-completeness. Strikingly:
   - Every $1$- and $2$-dimensional associative $K$-algebra (including the non-commutative algebra $A_2(K)$ and the dual numbers $K[\varepsilon]/(\varepsilon^2)$) has decidable pure-multiplication theory, whereas the $3$-dimensional upper-triangular algebra $T_2(R)$ and $M_2(R)$ are $\mathrm{HT}(R)$-complete over **every** commutative ring $R$ with $1 \neq 0$.
   - The pure Jordan product $X \bullet Y = XY + YX$ and pure Jordan triple $\{X, Y, Z\} = XYZ + ZYX$ are $\mathrm{HT}(R)$-complete on $\mathrm{Sym}_2(R)$ and $M_2(R)$ over **every** commutative ring $R$ (including $\mathrm{char}(R) = 2$, without dividing by $2$).
   - The pure Lie triple product $[[X, Y], Z]$ separates $2$-step nilpotent algebras ($\mathfrak{h}_3(R)$ and $\mathfrak{sl}_2(\mathbb{F}_2[t])$, both trivially $\mathsf{P}$) from $\mathfrak{aff}_1(R)$ (all $R$) and $\mathfrak{sl}_2(R)$ ($2$ a non-zero-divisor), both $\mathrm{HT}(R)$-complete.
2. **Theorem 2 (Symmetric & Alternating Partial 3-Tensor Completion Walls — UNCONDITIONAL):**
   - **Symmetric / Waring rank:** $\mathrm{SymComp}_3(1; \mathbb{Z})$ is $\mathsf{NP}$-complete (entries in $\{1, 2\}$), while $\mathrm{SymComp}_3(k; R) \equiv_m \mathrm{HT}(R)$ for **every** $k \ge 2$ and **every** commutative ring $R$ with $1 \neq 0$ (entries in $\{0, \pm 1\}$), proved via a new exterior-square ($\bigwedge^2 P_r = 0$) universal $k \times k \times k$ identity-tensor rigidity lemma.
   - **Alternating / Exterior $3$-forms:** The wall collapses **all the way to $k = 1$**: completing a partial alternating $3$-tensor (entries in $\{0, \pm 1\}$) to a **single** decomposable $3$-form $u \wedge v \wedge w$ is already $\mathrm{HT}(R)$-complete over **every** commutative ring $R$ with $1 \neq 0$, and $\mathrm{AltComp}_3(k; R) \equiv_m \mathrm{HT}(R)$ for all $k \ge 2$ over every integral domain $R$.
3. **Theorem 3 (Resolution of Open Problem 9 over Fields & Local Rings, and the Unit-Transport Barrier for $B_2(\mathbb{Z})$ — UNCONDITIONAL):**
   - For **every** field $K$ with $|K| \ge 7$ (in particular, **every infinite field** $K$: $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{C}$, $\mathbb{F}_q(t)$ for all prime powers $q$ including $q = 2$, and all number fields) and every local ring $(R, \mathfrak{m})$ with $|R/\mathfrak{m}| \ge 7$, rank-$2$ partial matrix completion satisfies
     $$B_2(R) \equiv_m \mathrm{HT}(R)$$
     via a uniform polynomial-time reduction using only specified entries in $\{0, 1, -1\}$. In particular, **$B_2(\mathbb{F}_q(t))$ is unconditionally undecidable** for every $q$, **$B_2(\mathbb{Q}) \equiv_m \mathrm{HT}(\mathbb{Q})$ unconditionally**, and **$B_2(\mathbb{R})$ is $\exists\mathbb{R}$-complete**.
   - Over $\mathbb{Z}$, the unit-inversion wire-transport mechanism restricts to $\mathbb{Z}^\times = \{-1, +1\}$, yielding an unconditional reduction from NAE-$3$-SAT proving **$B_2(\mathbb{Z})$ is $\mathsf{NP}$-hard** with entries in $\{0, 1, -1\}$, while isolating **non-unit scalar wire transport** as the exact algebraic barrier separating $B_2(\mathbb{Z})$ from $\Sigma^0_1$-completeness.
4. **Theorem 4 (Strictly Faithful $4$-Net Realisability in $\mathbb{P}^2(K)$ — UNCONDITIONAL):** Upgrades Theorem D(4) of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md) from homomorphic to **strictly faithful** (all combinatorial points and lines distinct) realisability in $\mathbb{P}^2(K)$ with variable point-degree $\le 3$ over **every** infinite field $K$ (including $\mathrm{char}(K) = 2$).

---

## 1. Theorem 1: The Grand Pure-Operation Synthesis Classification

For an algebra $\mathcal{A}(R)$ over a commutative ring $R$ equipped with a single binary or ternary multiplication $\mu$ (and **no** vector-space addition $+$ or scalar multiplication) and a finite constant set $B \subseteq \mathcal{A}(R)$, let $\mathrm{PureComp}(\mathcal{A}(R); \mu; B)$ denote the positive-existential theory $\mathrm{Th}_\exists^+(\mathcal{A}(R); \mu, B)$: deciding whether a finite conjunction of pure equations $\mu(U_1, \dots, U_m) = W$ and $U_i = b$ ($b \in B$) has a solution in $\mathcal{A}(R)$.

### Theorem 1 (Grand Pure-Operation Synthesis Classification — UNCONDITIONAL)

Let $R$ be a commutative ring with $1 \neq 0$, and let $K$ be a field.

1. **(Pure Associative Multiplication $XY = Z$: Sharp Dimension Wall $\dim \le 2 \to \dim = 3$).**
   - *Sub-threshold ($\dim_K A \le 2$):* For **every** associative $K$-algebra $A$ of dimension $\le 2$ (unital or non-unital, commutative or non-commutative—including $K \times K$, the dual numbers $K[\varepsilon]/(\varepsilon^2)$, quadratic field extensions $L/K$, the non-commutative $2$D algebra $A_2(K) = \{\binom{a\; b}{0\; 0}\}$, $A_2(K)^{\mathrm{op}}$, $K \oplus 0$, and the zero algebra) and every finite constant set $B \subseteq A$, $\mathrm{PureComp}(A; \cdot; B)$ reduces in $\mathsf{NP}$ to decoupled linear systems over $(K, +)$ and multiplicative-binomial systems over $(K^\times, \cdot)$ (or $(L^\times, \cdot)$). In particular, it is **decidable** over $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{C}$, $\mathbb{F}_q(t)$, and every number field.
   - *Group contrast:* Over $\mathrm{SL}_2(\mathbb{Z})$, pure group multiplication $XY = Z$ with constants is **decidable** (as $\mathrm{SL}_2(\mathbb{Z})$ is virtually free, by Makanin / Dahmani–Guirardel).
   - *Threshold ($\dim = 3, 4$):* For the $3$-dimensional upper-triangular matrix algebra $T_2(R) = R E_{11} \oplus R E_{12} \oplus R E_{22}$ and the $4$-dimensional matrix algebra $M_2(R)$, for **every** commutative ring $R$ with $1 \neq 0$,
     $$\mathrm{PureComp}(T_2(R); \cdot; \{E_{11}, E_{12}, E_{22}\}) \;\equiv_m\; \mathrm{PureComp}(M_2(R); \cdot; \{E_{11}, E_{12}, E_{22}\}) \;\equiv_m\; \mathrm{HT}(R).$$
2. **(Pure Jordan Product $X \bullet Y := XY + YX$: All Rings $R$, Including $\mathrm{char}(R) = 2$).**
   For the $3$-dimensional symmetric matrix Jordan algebra $\mathrm{Sym}_2(R) = R E_1 \oplus R E_2 \oplus R F$ (where $E_1 = E_{11}$, $E_2 = E_{22}$, $F = E_{12} + E_{21}$) as well as $T_2(R)$ and $M_2(R)$, for **every** commutative ring $R$ with $1 \neq 0$ (arbitrary characteristic and zero divisors),
   $$\mathrm{PureComp}(\mathrm{Sym}_2(R); \bullet; \{E_1, E_2, F\}) \;\equiv_m\; \mathrm{PureComp}(M_2(R); \bullet; \{E_1, E_2, E_{12}\}) \;\equiv_m\; \mathrm{HT}(R).$$
   When $2 \in R^\times$, the same holds identically for the normalized Jordan product $X \circ Y = \frac{1}{2}(XY + YX)$.
3. **(Pure Jordan Triple $\{X, Y, Z\} := XYZ + ZYX$: Genuinely Ternary, No $I_2$ Needed).**
   - In $\dim = 1$ ($M_1(R) = R$), $\{x, y, z\} = 2xyz$ is purely multiplicative ($\mathsf{NP}$ over $\mathbb{Z}$).
   - On $\mathrm{Sym}_2(R)$ (with constants $\{E_1, E_2, F\}$, **without** $I_2$) and on $M_2(R)$ (with $\{E_1, E_2, E_{12}, I_2\}$), for **every** commutative ring $R$ with $1 \neq 0$,
     $$\mathrm{PureComp}(\mathrm{Sym}_2(R); \{\cdot,\cdot,\cdot\}; \{E_1, E_2, F\}) \;\equiv_m\; \mathrm{PureComp}(M_2(R); \{\cdot,\cdot,\cdot\}; \{E_1, E_2, E_{12}, I_2\}) \;\equiv_m\; \mathrm{HT}(R).$$
4. **(Pure Lie Triple $[[X, Y], Z] = W$: Nilpotency-Class-2 Wall & Characteristic-2 Collapse).**
   - *Sub-threshold ($2$-step nilpotent):* For **every** $2$-step nilpotent Lie algebra ($[[\mathfrak{g}, \mathfrak{g}], \mathfrak{g}] = 0$)—including the Heisenberg algebra $\mathfrak{h}_3(R)$ for all $R$ and **$\mathfrak{sl}_2(R)$ whenever $\mathrm{char}(R) = 2$**—$\mathrm{PureComp}(\mathfrak{g}(R); [[\cdot,\cdot],\cdot]; B)$ is trivially decidable in $\mathsf{P}$.
   - *Threshold:* For the $2$-dimensional affine Lie algebra $\mathfrak{aff}_1(R) = R H \oplus R E$ ($[H, E] = E$), for **every** commutative ring $R$ with $1 \neq 0$,
     $$\mathrm{PureComp}(\mathfrak{aff}_1(R); [[\cdot,\cdot],\cdot]; \{H, E\}) \;\equiv_m\; \mathrm{HT}(R).$$
     For $\mathfrak{sl}_2(R)$ whenever $2$ is a non-zero-divisor in $R$,
     $$\mathrm{PureComp}(\mathfrak{sl}_2(R); [[\cdot,\cdot],\cdot]; \{E, F, H\}) \;\equiv_m\; \mathrm{HT}(R).$$

### Proof of Theorem 1

By the Universal Ternary-Synthesis Master Law (Theorem B of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md)), each $\mathrm{HT}(R)$-completeness claim follows once we exhibit an effective $S_R$-synthesis ($S_R(x, y, z) \iff xy + 1 = z$ with constant $1$) using only the specified pure operation and constants.

#### Proof of Part (1): Pure Associative Multiplication
*Sub-threshold ($\dim_K A \le 2$):*
Classify all $2$-dimensional associative $K$-algebras $A$:
- If $A$ is unital, $A = K \cdot 1 \oplus K \cdot e$ is commutative, hence isomorphic to $K \times K$, a quadratic field extension $L/K$, or the dual numbers $K[\varepsilon]/(\varepsilon^2)$.
  - For $K \times K$, equations split into two independent copies of $(K, \cdot)$.
  - For $L/K$, equations live in the single multiplicative monoid $(L, \cdot)$.
  - For $K[\varepsilon]/(\varepsilon^2)$, every element is either a unit $a(1 + t\varepsilon)$ ($a \in K^\times, t \in K$) or a nilpotent $b\varepsilon$ ($b \in K$). Nondeterministically guessing which variables are units versus nilpotents splits every equation $XY = Z$ into:
    - Unit $\times$ Unit $=$ Unit: $a_X a_Y = a_Z$ **and** $t_X + t_Y = t_Z$;
    - Unit $\times$ Nilpotent $=$ Nilpotent: $a_X b_Y = b_Z$;
    - Nilpotent $\times$ Nilpotent $=$ Nilpotent: $b_Z = 0$.
    Crucially, the additive variables $t_i$ and multiplicative variables $(a_i, b_i)$ are **completely decoupled**: no $t_i$ appears in any $(a, b)$-equation and vice versa! Thus solvability splits into an independent linear system over $(K, +)$ and a multiplicative-binomial system over $(K^\times, \cdot)$.
- If $A$ is non-unital: either $A^2 = 0$ (trivial), or $\dim A^2 = 1$ with $A^2 = Ke$ (if $e^2 = 0$, $A^3 = 0$ so multiplication is a rank-$1$ scalar form $\gamma a_1 a_2 e$, purely multiplicative; if $e^2 = e$, Peirce decomposition yields $K \oplus 0$, $A_2(K)$, or $A_2(K)^{\mathrm{op}}$), or $A^2 = A$ (then $\dim \mathrm{rad}(A) = 1$ since semisimple implies unital, and lifting the idempotent of $A/\mathrm{rad}(A) \cong K$ again yields $A_2(K)$ or $A_2(K)^{\mathrm{op}}$). In $A_2(K) = \{\binom{a\; b}{0\; 0}\}$, multiplication is $(a_X, b_X)(a_Y, b_Y) = (a_X a_Y, a_X b_Y)$, which is purely multiplicative in $(K, \cdot)$.

*Threshold ($T_2(R)$ and $M_2(R)$):*
Work simultaneously in $T_2(R) \subseteq M_2(R)$ using only $\{E_{11}, E_{12}, E_{22}\}$:
- *Scalar encoding:* For any $Z \in M_2(R)$, the equations $E_{11} Z = Z$ and $Z E_{22} = Z$ hold if and only if $Z = z E_{12}$ for some $z \in R$. The constant $1$ is $Z_1 := E_{12}$.
- *Single ternary gate $S_R(x, y, z)$:* For any $X = \binom{a\; b}{c\; d}, Y = \binom{p\; q}{r\; s} \in M_2(R)$ (with $c = r = 0$ in $T_2(R)$), direct matrix multiplication gives:
  $$E_{11} X E_{12} = a E_{12}, \qquad E_{11} X E_{22} = b E_{12}, \qquad E_{11} Y E_{22} = q E_{12}, \qquad E_{12} Y E_{22} = s E_{12},$$
  and
  $$E_{11} (X Y) E_{22} = (a q + b s) E_{12}.$$
  Notice that $c, d, p, r$ never appear in any of these five expressions. Thus, given $Z_x = x E_{12}, Z_y = y E_{12}, Z_z = z E_{12}$, imposing
  $$E_{11} X E_{12} = Z_x, \quad E_{11} X E_{22} = E_{12}, \quad E_{11} Y E_{22} = Z_y, \quad E_{12} Y E_{22} = E_{12}, \quad E_{11} (X Y) E_{22} = Z_z$$
  forces $a = x, b = 1, q = y, s = 1$, and $xy + 1 = z$. Conversely, if $xy + 1 = z$, then $X = x E_{11} + E_{12} \in T_2(R)$ and $Y = y E_{12} + E_{22} \in T_2(R)$ witness all five equations.

#### Proof of Part (2): Pure Jordan Product $X \bullet Y = XY + YX$
- *In $\mathrm{Sym}_2(R) = R E_1 \oplus R E_2 \oplus R F$:* For any $X = a E_1 + b E_2 + c F$ and $Y = p E_1 + q E_2 + r F$, direct calculation gives $E_2 \bullet X = 2b E_2 + c F$, and hence—with **no** factor of $2$—
  $$E_1 \bullet (E_2 \bullet X) = c F, \qquad E_1 \bullet \big(E_2 \bullet (X \bullet F)\big) = (a + b) F,$$
  and
  $$E_1 \bullet \big(E_2 \bullet (X \bullet Y)\big) = \big((a + b)r + (p + q)c\big) F.$$
  Therefore, $E_1 \bullet (E_2 \bullet Z) = Z \iff Z = z F$ encodes scalars $z \in R$ (with $Z_1 = F$). Given $Z_x = x F, Z_y = y F, Z_z = z F$, imposing
  $$\begin{aligned}
  &E_1 \bullet (E_2 \bullet (X \bullet F)) = Z_x, \quad E_1 \bullet (E_2 \bullet X) = F, \\
  &E_1 \bullet (E_2 \bullet (Y \bullet F)) = F, \quad E_1 \bullet (E_2 \bullet Y) = Z_y, \quad E_1 \bullet (E_2 \bullet (X \bullet Y)) = Z_z
  \end{aligned}$$
  forces $a+b = x, c = 1, p+q = 1, r = y$, and $xy + 1 = z$ (witnessed by $X = x E_1 + F, Y = E_1 + y F$).
- *In $M_2(R)$ with $\{E_1, E_2, E_{12}\}$:* Note $0 = E_1 \bullet E_2$. For $X = \binom{a\; c}{d\; b} \in M_2(R)$, we have $E_1 \bullet (E_2 \bullet X) = \binom{0\; c}{d\; 0}$ and $E_{12} \bullet X = \binom{d\; a+b}{0\; d}$, so
  $$E_1 \bullet (E_2 \bullet (E_{12} \bullet X)) = (a + b) E_{12}.$$
  Encodings $Z = z E_{12}$ are pinned by $E_1 \bullet (E_2 \bullet Z) = Z \land E_{12} \bullet Z = 0$ (since $E_{12} \bullet \binom{0\; c}{d\; 0} = d I_2 = 0 \iff d = 0$). Imposing $E_1 \bullet (E_2 \bullet X) = E_{12}$ simultaneously forces $c = 1$ and $d = 0$, while $E_1 \bullet (E_2 \bullet Y) = Z_y$ forces $r = y$ and $s = 0$ (for $Y = \binom{p\; r}{s\; q}$). With $d = s = 0$, $E_1 \bullet (E_2 \bullet (X \bullet Y)) = ((a+b)r + (p+q)c) E_{12}$, yielding $S_R(x, y, z)$ with no factor of $2$.

#### Proof of Part (3): Pure Jordan Triple $\{X, Y, Z\} = XYZ + ZYX$
- *In $\mathrm{Sym}_2(R)$ with $\{E_1, E_2, F\}$ (no $I_2$):* For $X = a E_1 + b E_2 + c F$ and $Y = p E_1 + q E_2 + r F$:
  $$\{E_1, X, E_2\} = c F, \qquad \{E_1, \{E_2, F, X\}, E_2\} = a F, \qquad \{E_1, \{E_1, F, Y\}, E_2\} = q F,$$
  and since $(X Y E_2)_{12} = (XY)_{12} = ar + cq$ while $(E_2 Y X)_{12} = 0$ and $(E_2 Y X)_{21} = ar + cq$,
  $$\{E_1, \{X, Y, E_2\}, E_2\} = (a r + c q) F.$$
  Thus $\{E_1, Z, E_2\} = Z$ pins $Z = z F$ (with $Z_1 = F$), and imposing $\{E_1, \{E_2, F, X\}, E_2\} = Z_x$, $\{E_1, X, E_2\} = F$, $\{E_1, Y, E_2\} = Z_y$, $\{E_1, \{E_1, F, Y\}, E_2\} = F$, and $\{E_1, \{X, Y, E_2\}, E_2\} = Z_z$ forces $ar + cq = xy + 1 = z$ (witnessed by $X = x E_1 + F, Y = E_2 + y F$).
- *In $M_2(R)$ with $\{E_1, E_2, E_{12}, I_2\}$:* Since $\{X, I_2, Y\} = XY + YX = X \bullet Y$, Part (2) applies immediately.

#### Proof of Part (4): Pure Lie Triple $[[X, Y], Z]$
- *$2$-step nilpotent collapse:* If $[[\mathfrak{g}, \mathfrak{g}], \mathfrak{g}] = 0$ (which holds for $\mathfrak{h}_3(R)$ over all $R$, and for $\mathfrak{sl}_2(R)$ in $\mathrm{char}(R) = 2$ since $[H, E] = 2E = 0$, $[H, F] = 0$, $[E, F] = H$ makes $H$ central), every triple product is identically $0$, so equations reduce to equality propagation against $0$ and $B$ ($\mathsf{P}$).
- *$\mathfrak{aff}_1(R) = R H \oplus R E$ (all $R$):* Note $0 = [[E, E], E]$ and $[[H, E], H] = -E$. For $Z = u H + v E$, $[[H, E], Z] = -u E$, so $[[H, E], Z] = 0 \iff Z = v E$ (with $Z_1 = E$). For $X = a H + b E$ and $Y = c H + d E$, direct calculation gives:
  $$[[E, X], H] = a E, \qquad [[X, H], H] = b E, \qquad [[Y, X], H] = (a d - b c) E.$$
  Imposing $[[E, X], H] = Z_x$, $[[X, H], H] = [[H, E], H]$, $[[E, Y], H] = E$, $[[Y, H], H] = Z_y$, and $[[Y, X], H] = Z_z$ forces $a = x, b = -1, c = 1, d = y$, and $xy + 1 = z$.
- *$\mathfrak{sl}_2(R)$ ($2$ a non-zero-divisor in $R$):* Note $0 = [[E, E], E]$ and $[[E, F], E] = 2E$. For $Z = a E + b F + c H$,
  $$[[Z, E], E] = -2b E, \qquad [[E, Z], F] = -2c H.$$
  Since $2$ is a non-zero-divisor, $[[Z, E], E] = 0 \land [[E, Z], F] = 0 \iff Z = a E$ (with $Z_1 = E$), and $[[Z_x, F], E] = 2x E$. For $X = a E + b F + c H$, $[[X, F], H] = 4c F = 0 \iff c = 0$ (as $4$ is a non-zero-divisor); when $c = 0$, $[[X, F], E] = 2a E$ and $[[E, X], E] = 2b E$. Similarly for $Y = p E + q F + r H$, $[[Y, F], H] = 0 \iff r = 0$, $[[F, Y], E] = -2p E$, and $[[E, Y], E] = 2q E$. Imposing
  $$\begin{aligned}
  &[[X, F], H] = 0, \quad [[X, F], E] = [[Z_x, F], E], \quad [[E, X], E] = [[E, F], E], \\
  &[[Y, F], H] = 0, \quad [[F, Y], E] = [[E, F], E], \quad [[E, Y], E] = [[Z_y, F], E], \quad [[X, Y], E] = [[Z_z, F], E]
  \end{aligned}$$
  forces $X = x E + F$, $Y = -E + y F$, and $2(xy + 1) E = 2z E \iff xy + 1 = z$. $\square$

---

## 2. Theorem 2: Symmetric & Alternating Partial 3-Tensor Completion Walls

We now classify the rank walls for **symmetric** (Waring-rank) and **alternating** (exterior $3$-form) partial $3$-tensor completion.

### Definition 2.1 (Symmetric and Alternating Partial 3-Tensor Completion)

Let $R$ be a commutative ring with $1 \neq 0$ and $k \ge 1$.
1. **Symmetric (Waring-Rank-$k$) Partial 3-Tensor Completion $\mathrm{SymComp}_3(k; R)$:** Given a finite symmetric partial $3$-tensor $M \in (R \cup \{*\})^{I \times I \times I}$ (invariant under $S_3$ on indices), decide whether there exists $A \in R^{I \times k}$ such that $\sum_{r=1}^k A_{i, r} A_{j, r} A_{k, r} = M_{ijk}$ for every specified triple $(i, j, k)$.
2. **Alternating (Exterior 3-Form Rank-$k$) Partial 3-Tensor Completion $\mathrm{AltComp}_3(k; R)$:** Given a finite partial alternating $3$-tensor $M \in (R \cup \{*\})^{\binom{I}{3}}$, decide whether there exist $k$ decomposable $3$-forms $u^{(r)} \wedge v^{(r)} \wedge w^{(r)} \in \bigwedge^3 R^I$ ($r = 1, \dots, k$) such that
   $$\sum_{r=1}^k \det \begin{pmatrix} u^{(r)}_i & v^{(r)}_i & w^{(r)}_i \\ u^{(r)}_j & v^{(r)}_j & w^{(r)}_j \\ u^{(r)}_k & v^{(r)}_k & w^{(r)}_k \end{pmatrix} = M_{ijk}$$
   for every specified triple $\{i, j, k\} \in \binom{I}{3}$.

### Lemma 2.2 (Universal $k \times k \times k$ Identity-Tensor Rigidity — UNCONDITIONAL)

Let $R$ be **any** commutative ring with $1 \neq 0$, $k \ge 1$, and let $E \in R^{k \times k}$ be a matrix whose rows $E_1, \dots, E_k \in R^k$ satisfy $\sum_{s=1}^k E_{p,s} E_{q,s} E_{r,s} = \delta_{p,q,r}$ for all $p, q, r \in \{1, \dots, k\}$. Then there exist an invertible matrix $T \in \mathrm{GL}_k(R)$ and units $e_1, \dots, e_k \in R^\times$ with $e_r^3 = 1$ such that:
1. the global linear change of coordinates $v \mapsto v T \cdot \mathrm{diag}(e_1^{-1}, \dots, e_k^{-1})$ preserves the symmetric trilinear form $\langle a, b, c \rangle_k := \sum_{s=1}^k a_s b_s c_s$ identically on $R^k$, and
2. $E T \cdot \mathrm{diag}(e_1^{-1}, \dots, e_k^{-1}) = I_k$.

**Proof.** Let $D_r := \mathrm{diag}(E_{r,1}, \dots, E_{r,k})$ ($r = 1, \dots, k$). The hypotheses read $E D_r E^T = E_{rr}$, where $E_{rr}$ is the matrix unit at $(r, r)$. Summing over $r = 1, \dots, k$ gives $E D E^T = I_k$ where $D := \sum_{r=1}^k D_r$, so $E, D \in \mathrm{GL}_k(R)$ and $E^T = D^{-1} E^{-1}$. Hence the diagonal matrices $P_r := D_r D^{-1} = \mathrm{diag}(\alpha_{r,1}, \dots, \alpha_{r,k})$ satisfy
$$E P_r E^{-1} = E_{rr} \qquad (r = 1, \dots, k).$$
Because $P_r$ is conjugate to $E_{rr}$ over $R$:
- $P_r^2 = P_r \implies \alpha_{r,s}^2 = \alpha_{r,s}$ (each $\alpha_{r,s}$ is idempotent);
- $P_r P_{r'} = 0$ ($r \neq r'$) $\implies \alpha_{r,s} \alpha_{r',s} = 0$ for all $r \neq r'$ and all $s$;
- $\sum_{r=1}^k P_r = I_k \implies \sum_{r=1}^k \alpha_{r,s} = 1$ for every $s$;
- $\mathrm{tr}(P_r) = \mathrm{tr}(E_{rr}) = 1 \implies \sum_{s=1}^k \alpha_{r,s} = 1$ for every $r$;
- **Exterior-square vanishing:** $\bigwedge^2(P_r) = \bigwedge^2(E^{-1}) \bigwedge^2(E_{rr}) \bigwedge^2(E) = 0$. Since the $(s, s')$-diagonal entry of $\bigwedge^2(P_r)$ is the $2 \times 2$ minor $\alpha_{r,s} \alpha_{r,s'}$, we obtain
  $$\alpha_{r,s} \alpha_{r,s'} = 0 \qquad \forall\, r \in \{1, \dots, k\},\;\; \forall\, s \neq s'.$$
Define $T \in R^{k \times k}$ by $T_{s,r} := \alpha_{r,s}$. Then $(T^T T)_{r, r'} = \sum_s \alpha_{r,s} \alpha_{r',s} = \delta_{r,r'}$, so $T^{-1} = T^T$. For any $a, b, c \in R^k$, using $\alpha_{r,s} \alpha_{r,s'} = 0$ ($s \neq s'$) and $\alpha_{r,s}^3 = \alpha_{r,s}$,
$$\sum_{r=1}^k (a T)_r (b T)_r (c T)_r = \sum_{r=1}^k \sum_{s=1}^k a_s b_s c_s \alpha_{r,s} = \sum_{s=1}^k a_s b_s c_s \left(\sum_{r=1}^k \alpha_{r,s}\right) = \langle a, b, c \rangle_k.$$
Moreover, $(T^T P_r T)_{u, v} = \sum_s \alpha_{u,s} \alpha_{r,s} \alpha_{v,s} = \delta_{u,r}\delta_{v,r}$, so $T^{-1} P_r T = E_{rr}$. Setting $E' := E T$, we have $E' E_{rr} (E')^{-1} = E_{rr}$ for every $r$, forcing $E' = \mathrm{diag}(e_1, \dots, e_k)$ with $e_r^3 = 1$. Rescaling by $\mathrm{diag}(e_1^{-1}, \dots, e_k^{-1})$ preserves $\langle \cdot, \cdot, \cdot \rangle_k$ since $(e_r^{-1})^3 = 1$, and pins $E$ to $I_k$. $\square$

### Theorem 2 (Symmetric & Alternating Partial 3-Tensor Dichotomies — UNCONDITIONAL)

1. **(Symmetric $k = 1$ over $\mathbb{Z}$: $\mathsf{NP}$-Complete).** $\mathrm{SymComp}_3(1; \mathbb{Z})$ is decidable and $\mathsf{NP}$-complete, with $\mathsf{NP}$-hardness already holding for specified entries in $\{1, 2\}$. Over any field $K$, $\mathrm{SymComp}_3(1; K)$ reduces in $\mathsf{NP}$ to multiplicative-binomial equations in $(K^\times, \cdot)$.
2. **(Symmetric $k \ge 2$ over ALL Commutative Rings: $\mathrm{HT}(R)$-Complete).** For **every** commutative ring $R$ with $1 \neq 0$ and **every** $k \ge 2$,
   $$\mathrm{SymComp}_3(k; R) \;\equiv_m\; \mathrm{HT}(R)$$
   via a single ring-independent polynomial-time reduction using only specified entries in $\{0, \pm 1\}$.
3. **(Alternating $k = 1$ over ALL Commutative Rings: ALREADY $\mathrm{HT}(R)$-Complete!).** For **every** commutative ring $R$ with $1 \neq 0$,
   $$\mathrm{AltComp}_3(1; R) \;\equiv_m\; \mathrm{HT}(R)$$
   via a single ring-independent polynomial-time reduction using only specified entries in $\{0, \pm 1\}$.
4. **(Alternating $k \ge 2$ over ALL Integral Domains: $\mathrm{HT}(R)$-Complete).** For **every** integral domain $R$ and **every** $k \ge 2$, $\mathrm{AltComp}_3(k; R) \equiv_m \mathrm{HT}(R)$ (with specified entries in $\{0, \pm 1\}$).

### Proof of Theorem 2

**Part (1):** Membership in $\mathsf{NP}$ follows from Theorem C(1) of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md). For $\mathsf{NP}$-hardness, reduce from Positive $1$-in-$3$-SAT: fix a base index $0 \in I$ with $M_{0,0,0} = 1$ (forcing $v_2(a_0) = 0$); for each variable $v$, introduce a helper $h_v \in I$ with $M_{0, v, h_v} = 2$ (forcing $v_2(a_v) + v_2(a_{h_v}) = 1$, hence $v_2(a_v) \in \{0, 1\}$); for each clause $(u, v, w)$, impose $M_{u, v, w} = 2$ (forcing $v_2(a_u) + v_2(a_v) + v_2(a_w) = 1$).

**Part (2):** Introduce frame indices $E_1, \dots, E_k \in I$ with $M_{E_p, E_q, E_r} = \delta_{p,q,r}$. By Lemma 2.2, we may assume without loss of generality that $E_1, \dots, E_k$ are the standard basis vectors of $R^k$. For every non-frame index $i$, imposing $M_{i, E_r, E_r} = 0$ for all $r = 3, \dots, k$ forces $A_{i, r} = 0$ for $r \ge 3$, reducing to $k = 2$. At $k = 2$:
- Pin $A_{\mathbf{1}} = (1, 1)$ via $M_{A_{\mathbf{1}}, E_1, E_1} = 1$ and $M_{A_{\mathbf{1}}, E_2, E_2} = 1$.
- Represent each variable $x \in R$ by $A_x = (x, 1)$ (pinned by $M_{A_x, E_2, E_2} = 1$), with $A_{\mathbf{1}}$ representing $1$.
- For each gate $S_R(x, y, z)$, introduce $C_z = (1, c_2)$ pinned by $M_{C_z, E_1, E_1} = 1$ and $M_{A_z, A_{\mathbf{1}}, C_z} = 0$ (forcing $z + c_2 = 0$, so $C_z = (1, -z)$), and impose the single symmetric entry
  $$M_{A_x, A_y, C_z} = -1 \;\Longleftrightarrow\; x y \cdot 1 + 1 \cdot 1 \cdot (-z) = -1 \;\Longleftrightarrow\; x y + 1 = z.$$
Apply Theorem B of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md).

**Part (3):** In $\mathrm{AltComp}_3(1; R)$, each index $i \in I$ carries a vector $a_i \in R^3$ and $M_{ijk} = \det(a_i, a_j, a_k)$.
- *Frame pinning:* Introduce $E_1, E_2, E_3 \in I$ with $\det(E_1, E_2, E_3) = 1$. Then $E = (E_1, E_2, E_3) \in \mathrm{SL}_3(R)$; applying the global $\mathrm{SL}_3(R)$-symmetry $a_i \mapsto E^{-1} a_i$ preserves all $3 \times 3$ determinants and pins $E_1 = (1,0,0)^T$, $E_2 = (0,1,0)^T$, $E_3 = (0,0,1)^T$. For any $a = (a_1, a_2, a_3)^T \in R^3$, $\det(a, E_2, E_3) = a_1$, $\det(E_1, a, E_3) = a_2$, $\det(E_1, E_2, a) = a_3$.
- *Constants and scalar encoding:* Pin $C_{101} = (1, 0, 1)^T$, $C_{110} = (1, 1, 0)^T$, and $U_1 = (1, 1, 0)^T$ via their determinants with $E_1, E_2, E_3$. Encode each scalar variable $x \in R$ by $U_x = (1, x, 0)^T$ (pinned by $\det(U_x, E_2, E_3) = 1$, $\det(E_1, E_2, U_x) = 0$).
- *Copy gadgets:* Given $U_x = (1, x, 0)^T$:
  - Pin $V_{-x} = (0, v_2, 1)^T$ and impose $\det(U_x, V_{-x}, C_{101}) = 0$. Expanding gives $v_2 + x = 0 \iff V_{-x} = (0, -x, 1)^T$.
  - Pin $W_x = (w_1, 0, 1)^T$ and impose $\det(V_{-x}, W_x, C_{110}) = 0$. Expanding gives $w_1 - x = 0 \iff W_x = (x, 0, 1)^T$.
- *Single ternary gate $S_R(x, y, z)$:* Given $U_y = (1, y, 0)^T$, $W_x = (x, 0, 1)^T$, and $V_{-z} = (0, -z, 1)^T$, impose the single alternating entry
  $$\det(U_y, W_x, V_{-z}) = \det \begin{pmatrix} 1 & x & 0 \\ y & 0 & -z \\ 0 & 1 & 1 \end{pmatrix} = z - x y = 1 \;\Longleftrightarrow\; x y + 1 = z.$$
Apply Theorem B of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md).

**Part (4):** Let $R$ be an integral domain with fraction field $K = \mathrm{Frac}(R)$, and let $k \ge 2$. Introduce $3k$ frame indices $E^{(r)}_1, E^{(r)}_2, E^{(r)}_3$ ($r = 1, \dots, k$) with
$$\omega(E^{(r)}_p, E^{(s)}_q, E^{(t)}_u) = \begin{cases} \mathrm{sgn}(p, q, u) & \text{if } r = s = t, \\ 0 & \text{otherwise.} \end{cases}$$
Over $K$, let $A_r := \mathrm{span}_K(e_{3r-2}, e_{3r-1}, e_{3r}) \subseteq K^{3k}$ so $K^{3k} = \bigoplus_{r=1}^k A_r$ and $\omega_0 := \sum_{r=1}^k e_{3r-2} \wedge e_{3r-1} \wedge e_{3r}$. Suppose $\omega_0 = \sum_{s=1}^k \eta_s$ where each $\eta_s = u^{(s)} \wedge v^{(s)} \wedge w^{(s)}$ has $3$-dimensional support $V_s \subseteq K^{3k}$. Since $\omega_0$ has full support $K^{3k}$, $K^{3k} = \bigoplus_{s=1}^k V_s$. For any nonzero $v \in V_s$, the contraction $\iota_v \omega_0 = \iota_v \eta_s$ is a nonzero decomposable $2$-form (hence has rank $2$). Writing $v = \sum_{r=1}^k v_r$ ($v_r \in A_r$), the contraction $\iota_v \omega_0 = \sum_{r: v_r \neq 0} \iota_{v_r}(e_{3r-2} \wedge e_{3r-1} \wedge e_{3r})$ has rank $2 \cdot |\{r : v_r \neq 0\}|$. Thus $|\{r : v_r \neq 0\}| = 1$ for every $v \in V_s \setminus \{0\}$, i.e., $V_s \subseteq \bigcup_{r=1}^k A_r$. Because the subspaces $A_1, \dots, A_k$ are pairwise disjoint away from $0$, no two nonzero vectors $v \in V_s \cap A_r$ and $w \in V_s \cap A_{r'}$ ($r \neq r'$) can both exist (otherwise $v + w \in V_s$ would have two nonzero components, contradicting $V_s \subseteq \bigcup_t A_t$, even over finite fields). Hence $\{V_1, \dots, V_k\} = \{A_1, \dots, A_k\}$.

After permuting the $k$ summands, $V_r = A_r$ for all $r = 1, \dots, k$. For each $r \ge 1$, the $r$-th summand matrix $E^{(r)} \in R^{3 \times 3}$ on $E^{(r)}_1, E^{(r)}_2, E^{(r)}_3$ satisfies $\det(E^{(r)}) = \omega(E^{(r)}_1, E^{(r)}_2, E^{(r)}_3) = 1$, so $E^{(r)} \in \mathrm{SL}_3(R)$. For every non-frame index $i \in I$, imposing $\omega(i, E^{(r)}_p, E^{(r)}_q) = 0$ for all $r \ge 2$ and $1 \le p < q \le 3$ forces the $r$-th summand vector $a_i^{(r)} \in R^3$ to vanish (as $E^{(r)} \in \mathrm{SL}_3(R)$). On $I$, $\omega$ therefore reduces identically to the single summand $r = 1$, giving $\mathrm{AltComp}_3(1; R) \le_m \mathrm{AltComp}_3(k; R)$. $\square$

---

## 3. Theorem 3: Resolution of Open Problem 9 ($B_2$) over Fields & Local Rings, and the Unit-Transport Barrier for $B_2(\mathbb{Z})$

Recall Open Problem 9 ([RankThreeIntegerFactorizationCompletion](../RankThreeIntegerFactorizationCompletion/README.md)): for a commutative ring $R$, $B_2(R)$ (equivalently $\mathrm{Comp}_2(2; R)$) takes a finite partial matrix $M \in (R \cup \{*\})^{I \times J}$ and asks whether there exist $U \in R^{I \times 2}$ and $V \in R^{J \times 2}$ such that $U_i \cdot V_j = M_{ij}$ for all specified $(i, j)$.

### Theorem 3 (Rank-2 Partial Matrix Completion Dichotomy & Barrier — UNCONDITIONAL)

1. **(Resolution of $B_2$ over Fields & Local Rings: $\mathrm{HT}(R)$-Complete).** Let $R$ be **any** field $K$ with $|K| \ge 7$ (in particular, **every infinite field** $K$: $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{C}$, $\mathbb{F}_q(t)$ for every prime power $q$ including $q = 2$, and every number field) or **any** local ring $(R, \mathfrak{m})$ with residue field $|R/\mathfrak{m}| \ge 7$ (e.g., $\mathbb{Z}_{(p)}$ or $\mathbb{Z}_p$ for $p \ge 7$, $K[[t]]$ for infinite $K$). Then
   $$B_2(R) \;\equiv_m\; \mathrm{HT}(R)$$
   via a single uniform polynomial-time reduction using only specified entries in $\{0, 1, -1\}$. In particular:
   - **$B_2(\mathbb{F}_q(t))$ is unconditionally undecidable** for every prime power $q$ (by Pheidas–Videla);
   - **$B_2(\mathbb{Q}) \equiv_m \mathrm{HT}(\mathbb{Q})$ unconditionally** (undecidable conditional on $\mathrm{HT}(\mathbb{Q})$);
   - **$B_2(\mathbb{R})$ is $\exists\mathbb{R}$-complete** unconditionally;
   - across computable algebraic fields $K$, $B_2(K)$ realises every Turing degree of $\mathrm{HT}(K)$.
2. **($B_2(\mathbb{Z})$ Is $\mathsf{NP}$-Hard with Entries in $\{0, 1, -1\}$).** Over $R = \mathbb{Z}$, restricting the unit-inversion mechanism to $\mathbb{Z}^\times = \{-1, +1\}$ yields a polynomial-time reduction from NAE-$3$-SAT to $B_2(\mathbb{Z})$ using only specified entries in $\{0, 1, -1\}$.
3. **(Exact Structural Barrier for $B_2(\mathbb{Z})$).** Over $\mathbb{Z}$, adding a single coordinate-copying primitive $U_{i,1} = U_{i',1}$ (transporting an arbitrary non-unit scalar into both coordinates of a single vector) immediately renders $B_2(\mathbb{Z})$ $\Sigma^0_1$-complete. Conversely, every partial matrix $M$ whose specified-entry bipartite graph $G_M$ is a **forest** is unconditionally rank-$2$ completable over $\mathbb{Z}$ (and over every commutative ring $R$), decidable in $\mathsf{P}$.

### Proof of Theorem 3

#### Proof of Part (1): $B_2(R) \equiv_m \mathrm{HT}(R)$ for Fields ($|K| \ge 7$) and Local Rings ($|R/\mathfrak{m}| \ge 7$)

*Step 1: Reduction of $\mathrm{HT}(R)$ to Unit-Valued Addition and Multiplication Gates.*
Let $\Sigma$ be any finite polynomial system over $R$, compiled via Tseitin decomposition into gates $t_i + t_j = t_k$, $t_i \cdot t_j = t_k$, $t_i = 1$, $t_i = 0$ in variables $t_1, \dots, t_m \in R$. Replace each variable $t_i \in R$ by a pair of **unit** variables $(p_i, q_i) \in (R^\times)^2$ representing $t_i = p_i - q_i$. (In a local ring $(R, \mathfrak{m})$—which includes fields with $\mathfrak{m} = 0$—an element $s \in R$ lies in $R^\times$ iff its residue $\bar{s} \in R/\mathfrak{m}$ is nonzero. Since $|R/\mathfrak{m}| \ge 7 > 2$, for every $t \in R$ there exists $q \in R^\times$ with $\bar{q} \notin \{0, -\bar{t}\}$, giving $p = t + q \in R^\times$.)

Each gate translates as follows:
- $t_i = 0 \iff p_i = q_i$.
- $t_i = 1 \iff p_i = q_i + 1$ (a single unit addition $q_i + 1 = p_i$).
- $t_i + t_j = t_k \iff p_i + p_j + q_k = q_i + q_j + p_k$.
- $t_i \cdot t_j = t_k \iff p_i p_j + q_i q_j + q_k = p_i q_j + q_i p_j + p_k$, where each of the four products $p_i p_j, q_i q_j, p_i q_j, q_i p_j$ is computed by a unit multiplication gate $x \cdot y = z$ ($x, y, z \in R^\times$, automatically a unit).

To eliminate potential non-unit intermediate sums in a $3$-term unit equality $A_1 + A_2 + A_3 = B_1 + B_2 + B_3$ ($A_i, B_j \in R^\times$), introduce one fresh unit shift $s \in R^\times$ and five unit intermediates $u_1, u_2, u_3, v_1, v_2 \in R^\times$ with the six unit addition gates:
$$A_1 + s = u_1, \quad u_1 + A_2 = u_2, \quad u_2 + A_3 = u_3, \qquad B_1 + s = v_1, \quad v_1 + B_2 = v_2, \quad v_2 + B_3 = u_3.$$
Soundness is immediate by cancelling $s$. For completeness, the condition that $s, u_1, u_2, u_3, v_1, v_2 \in R^\times$ forbids at most **six** residue classes for $\bar{s}$ in $R/\mathfrak{m}$:
$$\bar{s} \notin \{0,\; -\bar{A}_1,\; -(\bar{A}_1+\bar{A}_2),\; -(\bar{A}_1+\bar{A}_2+\bar{A}_3),\; -\bar{B}_1,\; -(\bar{B}_1+\bar{B}_2)\}.$$
Because $|R/\mathfrak{m}| \ge 7$, a valid unit shift $s \in R^\times$ always exists. Thus $\mathrm{HT}(R)$ reduces in polynomial time to conjunctions of unit-valued gates $x \cdot y = z$, $x + y = z$, and $x = 1$ over $R^\times$.

*Step 2: Frame Pinning & Unit-Inversion Wire Transport in $B_2(R)$.*
Introduce left frame vectors $E_1, E_2 \in I$ and right frame vectors $F_1, F_2 \in J$ with $E_p \cdot F_q = \delta_{p,q}$ ($p, q \in \{1, 2\}$). Then $E F^T = I_2 \implies E \in \mathrm{GL}_2(R), F^T = E^{-1}$; applying the global $\mathrm{GL}_2(R)$-symmetry $(U_i, V_j) \mapsto (U_i E^{-1}, V_j E^T)$ preserves all dot products and pins $E_1 = F_1 = (1, 0)$ and $E_2 = F_2 = (0, 1)$. Pin the constant right vector $Q = (1, -1) \in J$ via $E_1 \cdot Q = 1, E_2 \cdot Q = -1$.

Represent each unit variable $x \in R^\times$ by a pair $(u_x, v_{x^{-1}}) \in I \times J$ satisfying
$$u_x \cdot F_2 = 0, \qquad E_2 \cdot v_{x^{-1}} = 0, \qquad u_x \cdot v_{x^{-1}} = 1,$$
forcing $u_x = (x, 0)$ and $v_{x^{-1}} = (x^{-1}, 0)$ with $x \in R^\times$ (and $(E_1, F_1)$ represents $1$). From $(u_x, v_{x^{-1}})$, we synthesize all four wire-transport orientations using only entries in $\{0, 1, -1\}$:
1. **$r_{x^{-1}} = (0, x^{-1}) \in J$ (and $r_{-x^{-1}} = (0, -x^{-1}) \in J$):** Introduce $w \in I$ with $w \cdot v_{x^{-1}} = 1$ and $w \cdot Q = 0$ (forcing $w = (x, x)$), then $r_{x^{-1}} \in J$ with $E_1 \cdot r_{x^{-1}} = 0$ and $w \cdot r_{x^{-1}} = 1$ (resp. $-1$ for $r_{-x^{-1}}$).
2. **$\tilde{u}_x = (0, x) \in I$:** Introduce $\tilde{u}_x \in I$ with $\tilde{u}_x \cdot F_1 = 0$ and $\tilde{u}_x \cdot r_{x^{-1}} = 1$.
3. **$u_{x^{-1}} = (x^{-1}, 0) \in I$:**
   - Introduce $\hat{a} \in I$ with $\hat{a} \cdot F_1 = 1$ and $\hat{a} \cdot r_{x^{-1}} = 1$, forcing $\hat{a} = (1, x)$.
   - Introduce $\hat{b} \in J$ with $E_2 \cdot \hat{b} = 1$ and $\hat{a} \cdot \hat{b} = 0$, forcing $\hat{b} = (-x, 1)$.
   - Introduce $u_{x^{-1}} \in I$ with $u_{x^{-1}} \cdot F_2 = 0$ and $u_{x^{-1}} \cdot \hat{b} = -1$, forcing $-x u_{x^{-1}, 1} = -1 \implies u_{x^{-1}} = (x^{-1}, 0)$.

*Step 3: Unit Multiplication and Unit Addition Gates in $B_2(R)$.*
- **Multiplication $x y = z$ ($x, y, z \in R^\times$):**
  - Build $a = (x, -z) \in I$ via $a \cdot v_{x^{-1}} = 1$ and $a \cdot r_{-z^{-1}} = 1$.
  - Build $b = (y, 1) \in J$ via $u_{y^{-1}} \cdot b = 1$ and $E_2 \cdot b = 1$.
  - Impose $a \cdot b = 0 \iff x y - z = 0 \iff x y = z$.
- **Addition $x + y = z$ ($x, y, z \in R^\times$):**
  - Build $c = (x, y) \in I$ via $c \cdot v_{x^{-1}} = 1$ and $c \cdot r_{y^{-1}} = 1$.
  - Build $d = (z^{-1}, z^{-1}) \in J$ via $u_z \cdot d = 1$ and $\tilde{u}_z \cdot d = 1$.
  - Impose $c \cdot d = 1 \iff x z^{-1} + y z^{-1} = 1 \iff x + y = z$.

Every specified entry lies in $\{0, 1, -1\}$, completing the reduction $\mathrm{HT}(R) \le_m B_2(R)$. The reverse reduction is immediate.

#### Proof of Part (2): $\mathsf{NP}$-Hardness of $B_2(\mathbb{Z})$ (Entries in $\{0, 1, -1\}$)
Over $\mathbb{Z}$, the frame pinning and unit-variable encoding $(u_x, v_x)$ of Step 2 above force $x \in \mathbb{Z}^\times = \{-1, +1\}$ (with $x^{-1} = x$), and construct $w_x = (x, x) \in I$ and $r_x = (0, x) \in J$ for every variable $x$ using only entries in $\{0, 1, -1\}$. For each NAE-$3$-SAT clause $(x, y, z)$ on variables in $\{-1, +1\}$:
- Build $a_{xy} = (x, y) \in I$ via $a_{xy} \cdot v_x = 1$ and $a_{xy} \cdot r_y = 1$.
- Introduce one right vector $b = (b_1, b_2) \in J$ and impose:
  $$w_z \cdot b = 1 \quad\text{and}\quad a_{xy} \cdot b = -1.$$
Since $w_z = (z, z)$ and $z \in \{-1, +1\}$, the first equation is $b_1 + b_2 = z \iff b_2 = z - b_1$. Substituting into the second gives
$$(x - y) b_1 + y z = -1.$$
Checking all $8$ assignments in $\{-1, +1\}^3$:
- If $x = y = z$: $x - y = 0$ and $yz = +1$, yielding $+1 = -1$ (impossible).
- If $x = y = -z$: $x - y = 0$ and $yz = -1$, satisfied by $b_1 = 0, b_2 = z$.
- If $x = -y$: $x - y = 2x \in \{\pm 2\}$ and $yz \in \{\pm 1\}$; since $-1 - yz \in \{0, -2\}$ is always divisible by $2$, $b_1 = (-1 - yz)/(2x) \in \{0, \pm 1\}$ always exists in $\mathbb{Z}$.

Thus the $B_2(\mathbb{Z})$ instance is solvable if and only if the NAE-$3$-SAT formula is satisfiable.

#### Proof of Part (3): Barrier and Forest Decidability
- *Coordinate-copying triggers $\Sigma^0_1$-completeness:* Over $\mathbb{Z}$, represent each $x \in \mathbb{Z}$ by $u_x = (x, 1)$ (pinned by $u_x \cdot F_2 = 1$). If a primitive copies $x$ and $z$ into a single left vector $a = (x, -z)$, pairing with $b = (y, 1)$ via $a \cdot b = -1$ implements $S_{\mathbb{Z}}(x, y, z) \iff xy + 1 = z$.
- *Forest-supported partial matrices:* Let $G_M$ be a forest. On each tree component, root at a vertex $r$ and assign it the unimodular vector $(1, 0) \in R^2$. Inductively, whenever a parent vertex has been assigned a unimodular vector $p \in R^2$ (i.e., there exists $p' \in R^2$ with $\det(p, p') = 1$, forming a basis of $\mathrm{SL}_2(R)$) and a child edge specifies $p \cdot q = c$, write $q$ in the dual basis $\{p^*, (p')^*\}$ as $q = c p^* + (p')^*$. Then $p \cdot q = c$ and $\det(q, -p^*) = 1$, so $q$ is again unimodular. Thus every forest-supported partial matrix is unconditionally rank-$2$ completable over every commutative ring $R$. $\square$

---

## 4. Theorem 4: Strictly Faithful $4$-Net Realisability in $\mathbb{P}^2(K)$

We resolve Open Problem 4 of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md), upgrading partial $4$-net realisability from homomorphic to **strictly faithful** (all combinatorial points and lines pairwise distinct) over every infinite field $K$.

### Theorem 4 (Strictly Faithful $4$-Net Realisability — UNCONDITIONAL)

Let $K$ be **any** infinite field (arbitrary characteristic, including $\mathrm{char}(K) = 2$). Deciding whether a finite partial $4$-net (four pencils of lines through four fixed vertices $O_1, O_2, O_3, O_4 \in \mathbb{P}^2(K)$ with $O_1, O_2, O_3$ collinear and $O_4 \notin \overline{O_1 O_2}$, one pinned reference point $P_0$, and every variable point of **point-degree $\le 3$**) admits a **strictly faithful** realisation in $\mathbb{P}^2(K)$ (no two distinct combinatorial points coincide, and no two distinct combinatorial lines coincide) is **$\mathrm{HT}(K)$-complete**.

### Proof of Theorem 4

Fix the frame $O_1 = (1:0:0)$ (horizontal pencil $\mathcal{P}_1: y = b$), $O_2 = (0:1:0)$ (vertical pencil $\mathcal{P}_2: x = a$), $O_3 = (1:-1:0)$ (sum pencil $\mathcal{P}_3: x + y = c$), $O_4 = (0:0:1)$ (slope pencil $\mathcal{P}_4: y = m x$), and $P_0 = (1, 1)$, which kills $\mathrm{PGL}_3(K)$ uniquely as in Theorem D(4) of [w1_01_universal_arity_three_law.md](./w1_01_universal_arity_three_law.md).

Given a finite polynomial system $\Sigma$ over $K$ compiled into gates $x_i + x_j = x_k$, $x_i \cdot x_j = x_k$, and $x_i = 1$, we avoid all forced coordinate collisions (even when $\Sigma$ has a unique solution with $x_i = x_j$ or $x_i = 0$ and even when $\mathrm{char}(K) = 2$) via **3-term free splitting and per-gate shifting**:

1. **Variable Representation (Never Materialising Raw $x_i$):** Represent each variable $x_i$ by a triple of combinatorial lines $(a_i, b_i, c_i)$ satisfying $a_i + b_i + c_i = x_i$, where $a_i, b_i$ are unconstrained free parameters in $K$ and $c_i := x_i - a_i - b_i$. In **every** characteristic (including $\mathrm{char}(K) = 2$), the three polynomials $a_i$, $b_i$, and $x_i - a_i - b_i$ in $K[a_i, b_i]$ are pairwise distinct and non-constant (as $a_i - c_i = 2a_i + b_i - x_i$ has coefficient $1$ on $b_i$, and $b_i - c_i = a_i + 2b_i - x_i$ has coefficient $1$ on $a_i$).
2. **Constant $1$ Gate ($x_i = 1$):** Introduce a fresh free parameter $s_g \in K$ and encode $a_i + b_i + c_i + s_g = 1 + s_g$ via sequential addition points $(s_g, a_i), (s_g+a_i, b_i), (s_g+a_i+b_i, c_i)$ on the LHS and $(1, s_g)$ on the RHS (sharing the fixed vertical line $x = 1$).
3. **Addition Gate ($x_i + x_j = x_k$):** Introduce a gate-specific free shift $s_g \in K$ and encode
   $$s_g + a_i + b_i + c_i + a_j + b_j + c_j = s_g + a_k + b_k + c_k$$
   by sequential $4$-net addition points (each of degree $3$: one line from each of $\mathcal{P}_1, \mathcal{P}_2, \mathcal{P}_3$) and diagonal transfer points $(u, u)$ on $y = x \in \mathcal{P}_4$.
4. **Multiplication Gate ($x_i \cdot x_j = x_k$):** First create a **fresh** independent copy $(a'_j, b'_j, c'_j)$ of $x_j$ via an equality gate $s_{g,0} + a_j + b_j + c_j = s_{g,0} + a'_j + b'_j + c'_j$ (eliminating self-collision if $i = j$). Then expand $(a_i + b_i + c_i)(a'_j + b'_j + c'_j)$ into its $9$ bilinear products $p_{r, t} \in \{a_i, b_i, c_i\} \times \{a'_j, b'_j, c'_j\}$, each computed by a slope line $y = u x \in \mathcal{P}_4$ (shared across the three products with the same first factor $u$, using a single readout point $(1, u)$ on $x = 1$) and a product point $(v, u v)$ of degree $3$. Finally, equate the $9$-term sum to $a_k + b_k + c_k$ using a gate-specific free shift $s_g \in K$:
   $$s_g + \sum_{r, t} p_{r, t} = s_g + a_k + b_k + c_k.$$

Let $\mathbf{t} \in K^N$ denote the tuple of all free parameters ($a_i, b_i$ for each variable/copy and $s_g$ for each gate). For any solution $\mathbf{x} \in K^n$ of $\Sigma$:
- Every combinatorial line in each pencil $\mathcal{P}_1, \mathcal{P}_2, \mathcal{P}_3, \mathcal{P}_4$ is a polynomial $f_\ell(\mathbf{t}) \in K[\mathbf{t}]$, and by construction no two distinct combinatorial lines in the same pencil have the same polynomial $f_\ell \equiv f_{\ell'}$ (distinct variables have independent $(a_i, b_i)$; each gate's partial sums carry its unique $s_g$; the $9$ products $p_{r,t}$ are pairwise distinct bilinear polynomials in the four independent variables $(a_i, b_i, a'_j, b'_j)$; and no variable line is identically $0$ or $1$).
- Likewise, no two distinct combinatorial points have identically equal coordinate pairs $(f(\mathbf{t}), g(\mathbf{t})) \in K[\mathbf{t}]^2$, and no variable point is identically $(0, 0) = O_4$ or $(1, 1) = P_0$ (while $O_1, O_2, O_3$ lie on $z = 0$, disjoint from the affine chart $z = 1$).

Because $K$ is **infinite**, the finite union of proper algebraic hypersurfaces where any two distinct combinatorial lines or points coincide is a proper Zariski-closed subset of $K^N$. Picking $\mathbf{t} \in K^N$ in its non-empty complement produces a **strictly faithful** $4$-net realisation in $\mathbb{P}^2(K)$. Conversely, any faithful realisation is a homomorphic realisation and therefore yields a solution $\mathbf{x} \in K^n$ of $\Sigma$. $\square$

---

## 5. Adversarial Self-Audit & Kill Log

Every draft theorem above was stress-tested against characteristic-$2$ degeneracies, zero-divisor rings, small fields, and hidden collisions. We record all killed drafts and critical refinements below.

| # | Initial Draft / Hypothesis | Audit Outcome | Exact Counterexample / Resolution |
| :--- | :--- | :--- | :--- |
| **K1** | *"Every non-commutative associative algebra has $\mathrm{HT}(R)$-complete pure multiplication ($XY = Z$)."* | **KILLED** | Counterexample: The $2$-dimensional non-commutative associative algebra $A_2(K) = \{\binom{a\; b}{0\; 0}\}$ has product $(a_1, b_1)(a_2, b_2) = (a_1 a_2, a_1 b_2)$, which is purely multiplicative and decidable! **Refinement:** Proved the complete $\dim_K A \le 2$ classification (Theorem 1(1)); the true wall is $\dim = 2 \to \dim = 3$ ($T_2(R)$). |
| **K2** | *"The dual numbers $K[\varepsilon]/(\varepsilon^2)$ synthesize $S_K$ under pure multiplication because $(a+b\varepsilon)(c+d\varepsilon) = ac + (ad+bc)\varepsilon$ mixes $+$ and $\cdot$."* | **KILLED** | Counterexample: Writing units as $a(1+t\varepsilon)$ splits $XY=Z$ into **completely decoupled** systems $a_X a_Y = a_Z$ and $t_X + t_Y = t_Z$, with $\Phi_\lambda(a(1+t\varepsilon)) = a(1+\lambda t\varepsilon)$ a multiplicative automorphism fixing $1, \varepsilon$. **Refinement:** $K[\varepsilon]/(\varepsilon^2)$ is decidable over $\mathbb{Q}, \mathbb{F}_q(t)$, etc. (Theorem 1(1)). |
| **K3** | *"Pure Lie triple completion $[[X,Y],Z] = W$ is $\mathrm{HT}(R)$-complete for every non-abelian Lie algebra (matching Theorem E)."* | **KILLED** | Counterexample: $\mathfrak{h}_3(R)$ (for all $R$) and $\mathfrak{sl}_2(\mathbb{F}_2[t])$ (in $\mathrm{char}=2$) are $2$-step nilpotent, so $[[X,Y],Z] \equiv 0$ and pure Lie triple completion collapses to $\mathsf{P}$! **Refinement:** The exact trigger for Lie triples is **non-$2$-step-nilpotency** ($[[\mathfrak{g},\mathfrak{g}],\mathfrak{g}] \neq 0$, Theorem 1(4)). |
| **K4** | *"Alternating partial $3$-tensor completion has its decidability wall at $k = 1 \to k = 2$, matching unrestricted and symmetric $3$-tensors."* | **KILLED** | Counterexample: At $k = 1$, a decomposable alternating $3$-form is a $3 \times 3$ determinant $\det(a_i, a_j, a_k)$, which already implements $S_R(x,y,z)$ via $\det(U_y, W_x, V_{-z}) = 1 \iff z - xy = 1$. **Refinement:** $\mathrm{AltComp}_3(1; R) \equiv_m \mathrm{HT}(R)$ over all rings $R$ (Theorem 2(3)). |
| **R5** | *In Lemma 2.2 ($k \times k \times k$ symmetric identity-tensor rigidity), initially deduced $\alpha_{r,s}\alpha_{r,s'} = 0$ from $\sum_s \alpha_{r,s} = 1$ and $\alpha_{r,s}^2 = \alpha_{r,s}$.* | **REFINED** | Counterexample at $k = 3$ over $\mathbb{F}_2$: $\alpha_1 = \alpha_2 = \alpha_3 = 1$ satisfies $\sum \alpha_s = 1$ and $\alpha_s^2 = \alpha_s$, yet $\alpha_1 \alpha_2 = 1 \neq 0$. **Resolution:** Used **exterior-square vanishing** $\bigwedge^2(P_r) = \bigwedge^2(E^{-1})\bigwedge^2(E_{rr})\bigwedge^2(E) = 0$, which forces every $2 \times 2$ minor $\alpha_{r,s}\alpha_{r,s'} = 0$ over **every** commutative ring $R$. |
| **R6** | *In Theorem 3(1) ($B_2(K)$ reduction), initially translated $(p_i - q_i) + (p_j - q_j) = p_k - q_k$ directly via $p_i + p_j + q_k = q_i + q_j + p_k$.* | **REFINED** | Trap: Intermediate sums such as $p_i + p_j$ can equal $0 \notin K^\times$. **Resolution:** Added one fresh unit shift $s \in R^\times$ avoiding $\le 6$ forbidden residue classes, yielding an airtight proof for every field with $|K| \ge 7$ and every local ring with $|R/\mathfrak{m}| \ge 7$. |
| **R7** | *In Theorem 4 (strictly faithful $4$-nets), initially used $2$-term splitting $x_i = a_i + b_i$.* | **REFINED** | Trap: In $\mathrm{char}(K) = 2$, $a_i = x_i - a_i \iff x_i = 0$, forcing $a_i \equiv b_i$ whenever $x_i = 0$! **Resolution:** Upgraded to **$3$-term splitting** $x_i = a_i + b_i + c_i$ with two free parameters $(a_i, b_i)$, which is collision-free in **every** characteristic including $\mathrm{char}(K) = 2$. |

---

## 6. Open Directions Unlocked

1. **Closing $B_2(\mathbb{Z})$ via Plücker / Modular-Curve Geometry or Non-Unit Wire Transport:** Theorem 3 resolves $B_2(K)$ for all infinite fields $K$ (including $\mathbb{Q}$ and $\mathbb{F}_q(t)$) and $B_2(\mathbb{Z}_{(p)})$ for $p \ge 7$, and proves $B_2(\mathbb{Z})$ is $\mathsf{NP}$-hard. Can $B_2(\mathbb{Z})$ encode **non-unit** wire transport using **Pell-equation units** in $\mathbb{Z}[\sqrt{d}]$ (via $2 \times 2$ integer matrices of determinant $\pm 1$ in $\mathrm{GL}_2(\mathbb{Z})$), OR is there a structural obstruction confining $B_2(\mathbb{Z})$ below $\Sigma^0_1$?
2. **Skew-Symmetric Rank-2 Partial Matrix Completion ($\mathrm{AltComp}_2(1; R)$):** While Theorem 2(3) proves $\mathrm{AltComp}_3(1; R) \equiv_m \mathrm{HT}(R)$, the $2$-form analogue $\mathrm{AltComp}_2(1; R)$ asks to complete a partial skew-symmetric matrix to $u_i v_j - v_i u_j = M_{ij}$—the skew-symmetric restriction of $B_2(R)$! Does our unit-inversion proof of Theorem 3(1) adapt to **skew-symmetric** $B_2(K)$ (testing whether $2 \times 2$ Plücker relations $p_{ij} p_{kl} - p_{ik} p_{jl} + p_{il} p_{jk} = 0$ suffice for $\mathrm{HT}(K)$-completeness)?
3. **Pure-Operation Synthesis in $3$-Dimensional Associative Algebras & Octonions:** Theorem 1(1) proves every $\dim \le 2$ associative $K$-algebra is decidable while $T_2(R)$ ($\dim = 3$) is $\mathrm{HT}(R)$-complete. Which **commutative** $3$-dimensional associative algebras (e.g., $K[\varepsilon]/(\varepsilon^3)$ vs. $K[x, y]/(x^2, xy, y^2)$) remain decidable under pure multiplication, and what happens for non-associative division/composition algebras (quaternions $\mathbb{H}(R)$ and octonions $\mathbb{O}(R)$) under pure multiplication?
