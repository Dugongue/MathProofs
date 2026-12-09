# Generalized Weyl Algebras, Central Quotients of $U(\mathfrak{sl}_2)$, Quantum Weyl Algebras, and the Quantization Phase-Transition Law

This document establishes a unified equational decidability and undecidability theory across three interlocking classes of noncommutative algebras—**Generalized Weyl Algebras** $B(a) = K[h](\sigma, a)$ (Bavula 1992), **central quotients of $U(\mathfrak{sl}_2(K))$** ($U_\lambda = U(\mathfrak{sl}_2(K))/(\Omega - \lambda)$), and **quantum Weyl algebras** $A_1^q(K) = K\langle x, y \mid y x - q x y = 1 \rangle$—and synthesizes the resulting **Universal Quantization Phase-Transition Law** across all five canonical noncommutative deformation families.

Headline results:
1. **Sharp Augmentation Dichotomy for All Generalized Weyl Algebras $B(a) = K[h](\sigma, a)$ in Characteristic $0$ (Theorems 1.2, 1.3, 1.4):**
   - For every field $K$ of characteristic $0$ and every $a(h) \in K[h] \setminus \{0\}$, $B(a)$ admits a $1$-dimensional $K$-algebra representation $B(a) \twoheadrightarrow K$ if and only if there exists $\alpha \in K$ with $a(\alpha) = a(\alpha - 1) = 0$.
   - **With constants $(h, e)$:** $\mathrm{Eq}(B(a); h, e)$ is **$\Sigma^0_1$-hard** for **every** $a(h) \in K[h] \setminus \{0\}$ (and **$\Sigma^0_1$-complete** for computable $a$ over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$).
   - **Constant-free $\mathrm{Eq}(B(a))$:**
     - If $a(\alpha) = a(\alpha - 1) = 0$ for some $\alpha \in K$: constant-free $\mathrm{Eq}(B(a)) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** for $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$).
     - If $\gcd(a(h), a(h - 1)) = 1$ in $K[h]$: **constant-free $\mathrm{Eq}(B(a))$ is $\Sigma^0_1$-hard** via a single $a$-independent computable reduction (for all $\deg a \ge 1$) using Bézout's identity $P(h) f e + Q(h) e f = 1$, quadratic growth ($\Theta(N^3)$ vs. $O(N^2)$), and a valuation/pole-order argument (and via a Laurent-unit reduction for $\deg a = 0$). Over $K = \overline{K}$ (in particular $\mathbb{C}$ and $\overline{\mathbb{Q}}$), this yields a **100% exhaustive dichotomy** governed by $\operatorname{Res}_h(a(h), a(h - 1)) = 0$ vs. $\neq 0$.
2. **Exact $\lambda = 0$ vs. $\lambda \neq 0$ Phase Transition for Central Quotients $U_\lambda = U(\mathfrak{sl}_2(K))/(\Omega - \lambda)$ (Theorems 2.1, 2.2):**
   - At $\lambda = 0$: the trivial representation $\varepsilon \colon U_0 \twoheadrightarrow K$ splits $K \hookrightarrow U_0$, so constant-free $\mathrm{Eq}(U_0) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$), while with-constants $\mathrm{Eq}(U_0; h, e)$ is **$\Sigma^0_1$-complete**.
   - At **every** $\lambda \in K^\times$ (algebraic or transcendental!): **constant-free $\mathrm{Eq}(U_\lambda)$** (zero constants beyond $\mathbb{Z}$, without even naming $\lambda$) is **$\Sigma^0_1$-hard** via a single $\lambda$-independent system imposing Casimir invertibility $(H^2 + 2H + 4FE) W = 1$. Over $\mathbb{C}$, constant-free $\mathrm{Eq}(U_\lambda(\mathbb{C}))$ is **$\Sigma^0_1$-complete for every $\lambda \in \mathbb{C}^\times$** (even uncomputable transcendental $\lambda$, via Hilbert's Nullstellensatz over $\mathbb{Q}(T)$).
   - We also prove a 5-line **Completely Prime Rigidity Lemma** showing that for every $\mu \in K^\times$, every homomorphism $U_\mu \to D$ into a domain $D$ is injective (despite $U_\mu$ being non-simple at $\mu = m(m + 2)$, $m \in \mathbb{Z}_{\ge 1}$).
3. **Reverse Quantization Phase Transition for Quantum Weyl Algebras $A_1^q(K) = K\langle x, y \mid y x - q x y = 1 \rangle$ (Theorems 3.1, 3.2):**
   - **Constant-free $\mathrm{Eq}(A_1^q(K))$ exhibits the exact opposite phase transition from $T_q(K)$:**
     - At $q = 1$: $A_1^1(K) = A_1(K)$, so constant-free $\mathrm{Eq}(A_1^1(K))$ is **$\Sigma^0_1$-complete** over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.
     - At **every** $q \in K^\times \setminus \{1\}$ (root of unity or non-root of unity, in **any** characteristic!): $x \mapsto 1, y \mapsto (1 - q)^{-1}$ defines a split $1$-dimensional augmentation $A_1^q(K) \twoheadrightarrow K$, so constant-free $\mathrm{Eq}(A_1^q(K)) \equiv_{\mathrm m} \mathrm{H10}(K)$ is **decidable** over $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p, \mathbb{F}_{p^r}, \overline{\mathbb{F}}_p\}$.
   - **With constants $(x, y)$:** $\mathrm{Eq}(A_1^q(K); x, y)$ is **$\Sigma^0_1$-hard** for **every** field $K$ of characteristic $0$ and **every** $q \in K^\times$ (via $C_{A_1^q(K)}(x) = K[x]$ when $q$ is not a root of unity, and via $Z(A_1^q(K)) = C_{A_1^q(K)}(x, y) = K[x^m, y^m]$ when $q \neq 1$ is a primitive $m$-th root of unity).
4. **Universal Quantization Phase-Transition Law (Section 4):**
   - Synthesizing $U(\mathfrak{h}_3)/(z - \lambda)$, $U(\mathfrak{sl}_2)/(\Omega - \lambda)$, $T_q(\mathbb{C})$, $A_1^q(\mathbb{C})$, and $B(a) = \mathbb{C}[h](\sigma, a)$, we establish that across all five families, **existence of a $1$-dimensional augmentation $A \twoheadrightarrow \mathbb{C}$** is the exact universal switch separating decidability from $\Sigma^0_1$-completeness of constant-free $\mathrm{Eq}(A)$, while with-constants $\mathrm{Eq}(A; \mathbf{g})$ is universally $\Sigma^0_1$-complete. We also identify the exact counterexample class (non-domain algebras with finite-dimensional retractions such as $M_2(\mathbb{C}[t])$) and formulate the sharp open problems for non-algebraically closed fields and higher-rank central quotients $U_\chi(\mathfrak{s})$.

Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published theorems (DPRM / Matiyasevich's theorem, Denef 1978, and quantifier elimination for $\mathrm{ACF}_0, \mathrm{ACF}_p, \mathrm{RCF}, \mathbb{Q}_p$);
- **`[OPEN]`**: open problem.

---

### Notation and Decision Problems

For an associative unital ring $A$ and a finite tuple of distinguished constants $\mathbf{g} = (g_1, \dots, g_r) \in A^r$:
- $\mathrm{Eq}(A; \mathbf{g})$ is the decision problem: given a finite system of noncommutative polynomial equations $P_1(\mathbf{g}, \mathbf{u}) = \dots = P_m(\mathbf{g}, \mathbf{u}) = 0$ with coefficients in $\mathbb{Z}$, decide whether there exists $\mathbf{u} \in A^s$ solving all equations in $A$.
- **Constant-free** $\mathrm{Eq}(A)$ is the case $r = 0$ (coefficients in $\mathbb{Z}$ only).
- For a commutative ring $R$, $\mathrm{H10}(R) := \mathrm{Eq}(R)$ and $\mathrm{H10}(R; \mathbf{g}) := \mathrm{Eq}(R; \mathbf{g})$.
- For $a, b \in A$, we write $[a, b] := a b - b a$ and $C_A(S) := \{a \in A : [a, s] = 0 \text{ for all } s \in S\}$.

---

## 1. Generalized Weyl Algebras $B(a) = K[h](\sigma, a)$: Unified Classification and Constant-Free Dichotomy

Let $K$ be a field of characteristic $0$, let $\sigma \in \operatorname{Aut}_K(K[h])$ be the shift automorphism $\sigma(h) = h - 1$, and let $a(h) \in K[h] \setminus \{0\}$ be a nonzero polynomial of degree $d := \deg(a) \ge 0$. The degree-$1$ **Generalized Weyl Algebra (GWA)** (Bavula 1992) is
$$B(a) := K[h](\sigma, a) := K\langle h, e, f \mid h e = e(h + 1),\; h f = f(h - 1),\; f e = a(h),\; e f = a(h - 1) \rangle.$$
(Note that any shift $\sigma_\gamma(h) = h - \gamma$ with $\gamma \in K^\times$ reduces to $\gamma = 1$ via the rescaling $h \mapsto \gamma h$.) This family encompasses:
- the first Weyl algebra $A_1(K) \cong B(h)$ (via $e = x, f = \partial, h = \partial x$);
- the central quotients $U_\lambda(\mathfrak{sl}_2(K)) \cong B(\frac{\lambda}{4} - h^2 - h)$ (Section 2);
- the skew Laurent polynomial ring $K[h][e^{\pm 1}; \sigma] \cong B(a)$ when $d = 0$ ($a \in K^\times$, with $f = a e^{-1}$).

### 1.1 Structural Properties: Grading, Weighted Filtration, Units, and Centralizers

**Lemma 1.1 (Structure of $B(a)$ in Characteristic $0$) `[PROVED]`.**
*Let $K$ be a field of characteristic $0$ and $a(h) \in K[h] \setminus \{0\}$ with $d := \deg(a) \ge 0$.*
1. *($\mathbb{Z}$-grading and basis) $B(a) = \bigoplus_{n \in \mathbb{Z}} B(a)_n$, where $B(a)_n = K[h] e^n$ for $n \ge 0$ and $B(a)_n = K[h] f^{-n}$ for $n < 0$. In particular, $\{h^i e^n : i, n \ge 0\} \cup \{h^i f^m : i \ge 0, m \ge 1\}$ is a $K$-basis of $B(a)$.*
2. *(Domain, units, and quadratic growth)*
   - *If $d \ge 1$, the weighted filtration $\mathcal{F}_m := \operatorname{span}_K\{h^i e^n : 2i + dn \le m\} + \operatorname{span}_K\{h^i f^n : 2i + dn \le m\}$ has associated graded $\mathrm{gr}(B(a)) \cong K[\bar h, \bar e, \bar f]/(\bar f \bar e - c_d \bar h^d)$ ($c_d \in K^\times$ the leading coefficient of $a$), which is an integral domain. Consequently, $B(a)$ is a domain, $\deg(xy) = \deg(x) + \deg(y)$, $\deg(x) = 0 \iff x \in K^\times$, $B(a)^\times = K^\times$, and every finite-dimensional subspace $W \subseteq B(a)$ satisfies $\dim_K(W^N) = O(N^2)$ as $N \to \infty$.*
   - *If $d = 0$, $B(a) \cong K[h][e^{\pm 1}; \sigma]$ is a domain with $B(a)^\times = \{\alpha e^n : \alpha \in K^\times, n \in \mathbb{Z}\}$.*
3. *(Center and centralizer of $e$)*
   $$Z(B(a)) = K, \qquad C_{B(a)}(e) = \begin{cases} K[e] & (d \ge 1), \\ K[e, e^{-1}] & (d = 0). \end{cases}$$

*Proof.*
(1) The relations $e p(h) = p(h - 1) e$, $f p(h) = p(h + 1) f$, $f e = a(h)$, $e f = a(h - 1)$ rewrite every word in $\{h, e, f\}$ into a $K$-linear combination of $\{h^i e^n, h^i f^m\}$; linear independence follows by realizing $B(a)$ as the $\mathbb{Z}$-graded algebra $\bigoplus_{n \in \mathbb{Z}} K[h] v_n$ with associative product $p(h) v_n \cdot q(h) v_m = p(h) q(h - n) c_{n,m}(h) v_{n+m}$, where $c_{n,m}(h)$ is the standard GWA cocycle built from shifts of $a(h)$.

(2) For $d \ge 1$, assigning weights $\deg(h) = 2$, $\deg(e) = \deg(f) = d$ makes $h e - e h = e$ (weight $d < d + 2$), $h f - f h = -f$ (weight $d < d + 2$), and $f e = a(h), e f = a(h - 1)$ (both weight $2d$ with leading term $c_d h^d$). Hence $\mathcal{F}_\bullet$ is an algebra filtration with $\mathrm{gr}(B(a)) \cong K[\bar h, \bar e, \bar f]/(\bar f \bar e - c_d \bar h^d)$. The polynomial $\bar f \bar e - c_d \bar h^d$ is linear in $\bar f$ with $\gcd(\bar e, c_d \bar h^d) = 1$, hence irreducible in $K[\bar h, \bar e, \bar f]$. Thus $\mathrm{gr}(B(a))$ is a domain, giving $\deg(xy) = \deg(x) + \deg(y)$, $B(a)^\times = \mathcal{F}_0 \setminus \{0\} = K^\times$, and $\dim_K(\mathcal{F}_m) \le 2(\lfloor m/2 \rfloor + 1)(\lfloor m/d \rfloor + 1) = O(m^2)$. For any finite-dimensional $W \subseteq B(a)$, $W \subseteq \mathcal{F}_r$ for some $r$, so $W^N \subseteq \mathcal{F}_{rN}$ has $\dim_K(W^N) = O(N^2)$. For $d = 0$, $B(a) = \bigoplus_{n \in \mathbb{Z}} K[h] e^n$ is a domain by highest/lowest $e$-degree, forcing units to be homogeneous $p(h) e^n$ with $p(h) \in K[h]^\times = K^\times$.

(3) Since $\mathrm{ad}(h)$ acts on $B(a)_n$ as multiplication by $n$ and $\operatorname{char}(K) = 0$, any $z \in Z(B(a))$ lies in $B(a)_0 = K[h]$; then $0 = [z, e] = (z(h) - z(h - 1)) e$ forces $z \in K$. For $w = \sum_n w_n \in C_{B(a)}(e)$, homogeneity of $e$ gives $[w_n, e] = 0$ for all $n \in \mathbb{Z}$. For $n \ge 0$, $w_n = p(h) e^n$ satisfies $0 = [p(h) e^n, e] = (p(h) - p(h - 1)) e^{n+1}$, so $p \in K$. For $n = -m < 0$ ($m \ge 1$), write $w_n = p(h) f^m$; then $w_n e = p(h) a(h + m - 1) f^{m-1}$ and $e w_n = p(h - 1) a(h - 1) f^{m-1}$, so $[w_n, e] = 0$ iff $p(h) a(h + m - 1) = p(h - 1) a(h - 1)$.
- If $d = 0$, $a \in K^\times$, so $p(h) = p(h - 1) \implies p \in K$, giving $C_{B(a)}(e) = K[e, e^{-1}]$.
- If $d \ge 1$ and $p \neq 0$, write $p(h) = \alpha h^r + \beta h^{r-1} + \dots$ ($r \ge 0, \alpha \neq 0$) and $a(h) = c_d h^d + c_{d-1} h^{d-1} + \dots$ ($c_d \neq 0$). Equating $h^{r+d-1}$-coefficients in $p(h) a(h + m - 1) = p(h - 1) a(h - 1)$ yields
  $$\alpha\bigl(c_{d-1} + d(m - 1) c_d\bigr) + \beta c_d = \alpha(c_{d-1} - d c_d) + (\beta - r\alpha) c_d \implies (d m + r)\alpha c_d = 0,$$
  impossible since $d \ge 1$, $m \ge 1$, $r \ge 0$, and $\operatorname{char}(K) = 0$. Hence $p = 0$ for all $n < 0$, so $C_{B(a)}(e) = K[e]$. $\blacksquare$

---

### 1.2 With-Constants Universality for All $B(a)$

**Theorem 1.2 (With-Constants Universality for All GWAs in Characteristic $0$) `[PROVED-MOD-CITED]`.**
*Let $K$ be any field of characteristic $0$ and $a(h) \in K[h] \setminus \{0\}$. Then $\mathrm{Eq}(B(a); h, e)$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** when $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$ and $a$ has computable coefficients).*

*Proof.*
- If $d = \deg(a) \ge 1$: by Lemma 1.1(3), $C_{B(a)}(e) = K[e]$ and $C_{B(a)}(h, e) = K$ (if $c \in K[e]$ satisfies $[h, c] = 0$, then $e c'(e) = 0 \implies c \in K$). Given a Diophantine system $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, impose for each $1 \le j \le s$ and $\sigma \in \{+, -\}$:
  $$[h, c_j^\sigma] = [e, c_j^\sigma] = 0, \qquad [e, u_j^\sigma] = [e, v_j^\sigma] = 0, \qquad [h, u_j^\sigma] = c_j^\sigma u_j^\sigma, \qquad u_j^\sigma - 1 = (e - 1) v_j^\sigma,$$
  together with $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$. Then $c_j^\sigma \in K$, $u_j^\sigma, v_j^\sigma \in K[e]$, $e (u_j^\sigma)'(e) = c_j^\sigma u_j^\sigma(e)$, and $u_j^\sigma(1) = 1$, forcing $c_j^\sigma \in \mathbb{Z}_{\ge 0}$ (with witness $u_j^\sigma = e^{c_j^\sigma}$, $v_j^\sigma = \sum_{r=0}^{c_j^\sigma - 1} e^r$).
- If $d = 0$: by Lemma 1.1(3), $C_{B(a)}(e) = K[e, e^{-1}]$. Given $G = \{P_1 = \dots = P_m = 0\}$ over $\mathbb{Z}$, impose $[e, u_j] = [e, \tilde u_j] = [e, w_j] = [e, H_i] = 0$, $u_j \tilde u_j = 1$, $u_j - 1 = (e - 1) w_j$, and $P_i(w_1, \dots, w_s) = (e - 1) H_i$. In $K[e, e^{-1}]$, $u_j = \alpha_j e^{n_j}$ ($\alpha_j \in K^\times, n_j \in \mathbb{Z}$); evaluating at $e = 1$ forces $\alpha_j = 1$, $w_j(1) = n_j$, and $P_i(n_1, \dots, n_s) = 0$.

Thus $\Sigma^0_1$-hardness follows from Matiyasevich's theorem. For the $\Sigma^0_1$ upper bound over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p$ with computable $a$, enumerate basis-support bounds $D \ge 0$ and test solvability of the resulting finite polynomial system in $K$ via $\mathrm{ACF}_0$, Tarski's QE for $\mathrm{RCF}$, or Macintyre's QE for $\mathbb{Q}_p$ (for $\mathbb{Q}$, search directly). $\blacksquare$

---

### 1.3 Characterization of $1$-Dimensional Augmentations and Constant-Free Dichotomy

**Lemma 1.3 ($1$-Dimensional Augmentations of $B(a)$) `[PROVED]`.**
*Let $K$ be any field (arbitrary characteristic) and $a(h) \in K[h] \setminus \{0\}$. Then $B(a) = K[h](\sigma, a)$ admits a $K$-algebra homomorphism $\varepsilon \colon B(a) \to K$ if and only if there exists $\alpha \in K$ such that $a(\alpha) = a(\alpha - 1) = 0$.*

*Proof.*
If $\varepsilon \colon B(a) \to K$ is a $K$-algebra homomorphism, applying $\varepsilon$ to $h e = e(h + 1)$ and $h f = f(h - 1)$ yields $\varepsilon(e) = \varepsilon(f) = 0$. Setting $\alpha := \varepsilon(h) \in K$, applying $\varepsilon$ to $f e = a(h)$ and $e f = a(h - 1)$ gives $a(\alpha) = a(\alpha - 1) = 0$. Conversely, if $a(\alpha) = a(\alpha - 1) = 0$, then $h \mapsto \alpha$, $e \mapsto 0$, $f \mapsto 0$ preserves all four defining relations of $B(a)$ and defines a split $K$-algebra surjection $\varepsilon \colon B(a) \twoheadrightarrow K$. $\blacksquare$

**Theorem 1.4 (Constant-Free Dichotomy for Generalized Weyl Algebras in Characteristic $0$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$ and $a(h) \in K[h] \setminus \{0\}$ with $d := \deg(a) \ge 0$.*
1. *(Augmentation collapse)* *If there exists $\alpha \in K$ with $a(\alpha) = a(\alpha - 1) = 0$, then constant-free $\mathrm{Eq}(B(a))$ has the exact same YES-instances as $\mathrm{H10}(K)$ (hence is **decidable** for $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$).*
2. *(Constant-free $\Sigma^0_1$-hardness when $\gcd(a(h), a(h - 1)) = 1$)* *If $\gcd(a(h), a(h - 1)) = 1$ in $K[h]$ (equivalently, $B(a)$ admits no $1$-dimensional representation over $\overline{K}$), then **constant-free $\mathrm{Eq}(B(a))$** (zero constants beyond $\mathbb{Z}$, without even naming $a$) is **$\Sigma^0_1$-hard**—via a single $a$-independent computable reduction for all $d \ge 1$, and a single Laurent-unit reduction for $d = 0$—and **$\Sigma^0_1$-complete** for computable $a$ over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.*
3. *(Complete dichotomy over algebraically closed fields)* *When $K = \overline{K}$ (in particular $K = \mathbb{C}$ or $\overline{\mathbb{Q}}$), conditions (1) and (2) are mutually exclusive and exhaustive: constant-free $\mathrm{Eq}(B(a))$ is **decidable** if $\operatorname{Res}_h(a(h), a(h - 1)) = 0$, and **$\Sigma^0_1$-complete** (for computable $a$) if $\operatorname{Res}_h(a(h), a(h - 1)) \neq 0$.*

*Proof.*
(1) By Lemma 1.3, $\varepsilon \colon B(a) \twoheadrightarrow K$ satisfies $\varepsilon \circ \iota = \mathrm{id}_K$, so $\iota$ and $\varepsilon$ transport solutions of any constant-free system back and forth between $K$ and $B(a)$.

(2) Assume $\gcd(a(h), a(h - 1)) = 1$ in $K[h]$. We treat $d \ge 1$ and $d = 0$ separately.

*Case A: $d = \deg(a) \ge 1$.* Given a finite Diophantine system $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, let $\mathcal{G}_G$ be the constant-free system over $\mathbb{Z}$ in unknowns $H, E, F, X, Y$ and $(c_j^\sigma, u_j^\sigma, v_j^\sigma)$ ($1 \le j \le s$, $\sigma \in \{+, -\}$):
$$\begin{aligned}
&[H, E] = E, \qquad [H, F] = -F, \qquad [H, X] = [H, Y] = 0, \qquad X F E + Y E F = 1, \\
&[H, c_j^\sigma] = [E, c_j^\sigma] = 0, \qquad [E, u_j^\sigma] = [E, v_j^\sigma] = 0, \\
&[H, u_j^\sigma] = c_j^\sigma u_j^\sigma, \qquad u_j^\sigma - 1 = (E - 1) v_j^\sigma, \qquad G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0.
\end{aligned} \tag{1.1}$$

*Completeness.* Since $\gcd(a(h), a(h - 1)) = 1$ in $K[h]$, by Bézout's identity there exist $P(h), Q(h) \in K[h]$ with $P(h) a(h) + Q(h) a(h - 1) = 1$. Given an integer solution $m_j = a_j - b_j$ ($a_j, b_j \in \mathbb{Z}_{\ge 0}$) of $G$, set $H = h$, $E = e$, $F = f$, $X = P(h)$, $Y = Q(h)$, $c_j^+ = a_j$, $u_j^+ = e^{a_j}$, $v_j^+ = \sum_{r=0}^{a_j - 1} e^r$ (and similarly for $b_j$). Then $X F E + Y E F = P(h) a(h) + Q(h) a(h - 1) = 1$ and all equations of (1.1) hold in $B(a)$.

*Soundness.* Suppose (1.1) has a solution in $B(a)$. Extending scalars to $\overline{K}$ ($B(a) \subseteq B_{\overline{K}}(a)$), we may assume $K = \overline{K}$. We prove that $c := c_j^\sigma \in \mathbb{Z}_{\ge 0}$ for every $j, \sigma$. Write $u := u_j^\sigma$, $v := v_j^\sigma$, and $R := C_{B(a)}(E)$.

*Step 1 ($E \notin K$ and left $R$-independence of $\{H^l\}$).* From $X F E + Y E F = 1$, $E \neq 0$; from $[H, E] = E \neq 0$, $E \notin K$. By the Jacobi identity, $\delta := \mathrm{ad}(H)$ preserves $R$ (for $r \in R$, $[E, [H, r]] = [[E, H], r] + [H, [E, r]] = [-E, r] = 0$) with $\delta(E) = E$. We claim $1, H, H^2, \dots$ are left $R$-linearly independent: if $\sum_{l=0}^m r_l H^l = 0$ ($r_l \in R$, $r_m \neq 0$, $m \ge 1$ minimal), then since $H^l E = E(H + 1)^l$ and $[r_l, E] = 0$,
$$0 = \left[\sum_{l=0}^m r_l H^l, E\right] = E \sum_{l=1}^m r_l \bigl((H + 1)^l - H^l\bigr).$$
Cancelling $E \neq 0$ in the domain $B(a)$ gives a nontrivial left $R$-linear relation of degree $m - 1$ with leading coefficient $m r_m \neq 0$ (as $\operatorname{char} K = 0$), contradicting minimality of $m$.

*Step 2 ($c \in K$).* Both $E$ and $c$ lie in $R$ and commute, so $K[E, c] \subseteq R$ is a commutative domain. If $c$ were transcendental over $K(E)$, then for $V := \operatorname{span}_K\{1, E, c\} \subseteq R$ and $W := V + K H$, Step 1 gives $W^{2N} \supseteq \bigoplus_{l=0}^N V^N H^l$, hence
$$\dim_K(W^{2N}) \ge (N + 1) \binom{N + 2}{2} = \Theta(N^3),$$
contradicting Lemma 1.1(2) ($\dim_K(W^{2N}) = O(N^2)$). Thus $c$ is algebraic over $K(E)$. Let $P(T) = T^m + \sum_{i=0}^{m-1} a_i(E) T^i \in K(E)[T]$ be its minimal polynomial. Since $\delta(c) = 0$ and $\delta(E) = E$, applying $\delta$ to $P(c) = 0$ gives $\sum_{i=0}^{m-1} E a_i'(E) c^i = 0$. By minimality of $m$, $E a_i'(E) = 0$, hence $a_i \in K$ for all $i$ (since $\operatorname{char} K = 0$). Thus $c$ is algebraic over $K = \overline{K}$ in the domain $B(a)$, so $c \in K$.

*Step 3 ($u$ is algebraic over $K(E)$ and $u^q = E^p$).* By the same $\Theta(N^3)$ vs. $O(N^2)$ growth argument applied to $K[E, u] \subseteq R$ and $W := \operatorname{span}_K\{1, E, u, H\}$, $u$ is algebraic over $K(E)$. Since $E \notin K$ and $B(a)^\times = K^\times$, $E - 1 \notin B(a)^\times$; hence $u - 1 = (E - 1) v$ forces $u \neq 0$. Let $Q(T) = T^m + \sum_{i=0}^{m-1} b_i(E) T^i \in K(E)[T]$ be the minimal polynomial of $u$ over $K(E)$ ($m \ge 1$, $b_0(E) \neq 0$). Applying $\delta$ (with $\delta(E) = E$, $\delta(u) = c u$) to $Q(u) = 0$ and subtracting $m c Q(u) = 0$ gives
$$\sum_{i=0}^{m-1} \bigl(E b_i'(E) - (m - i) c b_i(E)\bigr) u^i = 0,$$
whence $E b_i'(E) = (m - i) c b_i(E)$ for all $0 \le i \le m - 1$. In $K(E)$, a nonzero rational function $f$ satisfies $E f' = \lambda f$ ($\lambda \in K$) iff $\lambda \in \mathbb{Z}$ and $f = \alpha E^\lambda$ ($\alpha \in K^\times$). Since $b_0(E) \neq 0$, we obtain $m c \in \mathbb{Z}$, so $c = p/q$ with $q \ge 1$, $p \in \mathbb{Z}$, $\gcd(p, q) = 1$, and $b_i(E) = 0$ unless $q \mid (m - i)$, in which case $b_i(E) = \alpha_r E^{r p}$ ($m - i = r q$). Factoring $Q(u) = \sum_{r=0}^{m/q} \alpha_r (E^p)^r (u^q)^{(m/q) - r} = 0$ over $K = \overline{K}$ in the domain $B(a)$ yields $u^q = \beta E^p$ for some $\beta \in K^\times$.
- If $p < 0$, then $u^q E^{-p} = \beta \in K^\times$, forcing $E \in B(a)^\times = K^\times$, contradiction. Hence $p \ge 0$.
- Multiplying $u - 1 = (E - 1) v$ by $1 + u + \dots + u^{q-1}$ gives $\beta E^p - 1 = u^q - 1 = (E - 1) v (1 + u + \dots + u^{q-1})$. Writing $\beta E^p - 1 = (E - 1) Q_0(E) + (\beta - 1)$ ($Q_0 \in K[E]$) gives $(E - 1)(v(1 + u + \dots + u^{q-1}) - Q_0(E)) = \beta - 1$. Since $E - 1 \notin B(a)^\times = K^\times$, we must have $\beta = 1$, i.e., $u^q = E^p$.

*Step 4 ($q = 1$, hence $c = p \in \mathbb{Z}_{\ge 0}$).* Suppose for contradiction that $q \ge 2$ (so $p \ge 1$ as $\gcd(p, q) = 1$). Since $E - 1 \in Z(R)$ and $(E - 1) v = u - 1$, we have $(E - 1)[u, v] = [u, (E - 1) v] = [u, u - 1] = 0$, so $[u, v] = 0$ in the domain $B(a)$. Thus $S := K[E, u, v] \subseteq R$ is a commutative integral domain with fraction field $L := K(E, u)$. Choose $r, s \in \mathbb{Z}$ with $r p + s q = 1$, and set $t := u^r E^s \in L^\times$; then $t^q = u^{rq} E^{sq} = E^{rp + sq} = E$ and $t^p = u^{rp} E^{sp} = u^{rp + sq} = u$. Hence $L = K(t)$ (with $t$ transcendental over $K$ since $E = t^q \notin K$) and $v = \frac{u - 1}{E - 1} = \frac{t^p - 1}{t^q - 1} \in S$.

Using the weighted degree $\deg$ from Lemma 1.1(2), define $w \colon L^\times \to \mathbb{Z}$ by $w(f/g) := \deg(g) - \deg(f)$ ($f, g \in S \setminus \{0\}$). Then $w$ is a valuation on $L$ trivial on $K^\times$ with $w(f) \le 0$ for all $f \in S \setminus \{0\}$ and $w(f) = 0 \iff f \in K^\times$. Since $q w(t) = w(E) = -\deg(E) < 0$, we have $w(t) < 0$. By the strict triangle inequality, for every nonzero polynomial $P(t) \in K[t]$, $w(P(t)) = (\deg P) w(t)$; hence for every $f = P/Q \in L^\times$, $\deg_\infty(f) := \deg P - \deg Q = \frac{-w(f)}{-w(t)}$. In particular, every $f \in S \setminus \{0\}$ satisfies $\deg_\infty(f) \in \mathbb{Z}_{\ge 0}$ with $\deg_\infty(f) = 0 \iff f \in K^\times$.

Set $M := p q$, and let $S_{< M} := \{f \in S : \deg_\infty(f) < M\}$. Because any two elements of $S_{< M} \setminus \{0\}$ of the same $\deg_\infty$ have a $K$-linear combination of strictly smaller $\deg_\infty$ (comparing leading terms in $K((t^{-1}))$), we have $\dim_K(S_{< M}) \le M$. On the other hand, since $\gcd(p, q) = 1$, every integer $n \ge M = pq$ can be written as $n = a q + b p$ with $a, b \in \mathbb{Z}_{\ge 0}$ (take $b \in \{0, \dots, q - 1\}$ with $bp \equiv n \pmod q$; then $n - bp \ge pq - (q - 1)p = p > 0$ is a positive multiple of $q$), so $t^n = E^a u^b \in K[E, u] \subseteq S$. Hence for each $k \in \{1, \dots, M + 1\}$, subtracting a suitable $f_k \in K[E, u]$ cancels all terms of $t$-degree $\ge M$ in the Laurent expansion of $v^k \in K((t^{-1}))$, yielding $w_k := v^k - f_k \in S_{< M}$. Since $\dim_K(S_{< M}) \le M$, there exist $\alpha_1, \dots, \alpha_{M+1} \in K$, not all zero, such that $\sum_{k=1}^{M+1} \alpha_k w_k = 0$, i.e.,
$$\sum_{k=1}^{k_{\max}} \alpha_k v^k = \sum_{k=1}^{k_{\max}} \alpha_k f_k \in K[t],$$
where $k_{\max} := \max\{k : \alpha_k \neq 0\} \ge 1$. Choose a primitive $q$-th root of unity $\zeta \in K^\times$ (exists since $K = \overline{K}$, $\operatorname{char} K = 0$, $q \ge 2$). Since $\gcd(p, q) = 1$, $\zeta^p \neq 1$, while $\zeta$ is a simple root of $t^q - 1$. Thus $v = \frac{t^p - 1}{t^q - 1}$ has a simple pole at $t = \zeta$, so the left-hand side has a pole of order $k_{\max} \ge 1$ at $t = \zeta$, whereas the right-hand side lies in $K[t]$ and is regular at $t = \zeta$, contradiction!

Therefore $q = 1$, so $c_j^\sigma = p \in \mathbb{Z}_{\ge 0}$, and $m_j := c_j^+ - c_j^- \in \mathbb{Z}$ solves $G(\mathbf{m}) = 0$.

*Case B: $d = 0$ ($a \in K^\times$, $B(a) = K[h][e^{\pm 1}; \sigma]$).* Given $G = \{P_1 = \dots = P_m = 0\}$ over $\mathbb{Z}$, form the constant-free system
$$[H, E] = E, \quad E E' = 1, \quad u_j \tilde u_j = 1, \quad u_j - 1 = (E - 1) w_j, \quad [E, H_i] = 0, \quad P_i(w_1, \dots, w_s) = (E - 1) H_i.$$
*Completeness:* $H = h$, $E = e$, $E' = e^{-1}$, $u_j = e^{n_j}$, $\tilde u_j = e^{-n_j}$, $w_j = (e^{n_j} - 1)/(e - 1)$, $H_i = P_i(w)/(e - 1) \in \mathbb{Z}[e, e^{-1}]$.
*Soundness:* By Lemma 1.1(2), $E = \alpha e^k$ ($\alpha \in K^\times, k \in \mathbb{Z}$); $[H, E] = E \neq 0$ forces $k \neq 0$. Decompose $B(a) = \bigoplus_{\mathcal{C} \in \mathbb{Z}/k\mathbb{Z}} V_{\mathcal{C}}$ where $V_{\mathcal{C}} = \bigoplus_{n \in \mathcal{C}} K[h] e^n$; left multiplication by $E - 1$ preserves every $V_{\mathcal{C}}$, and $V_{\mathcal{C}_0} = \bigoplus_{m \in \mathbb{Z}} K[h] E^m$. Since $u_j = \lambda_j e^{r_j} \in B(a)^\times$, if $r_j \notin k\mathbb{Z}$ then the $\mathcal{C}_0$-component of $u_j - 1 = (E - 1) w_j$ reads $-1 = (E - 1) w_j^{(\mathcal{C}_0)}$, impossible (any nonzero $g \in V_{\mathcal{C}_0}$ makes $(E - 1) g$ have $E$-degree span $\ge 1$, whereas $-1$ has span $0$). Thus $u_j = \mu_j E^{n_j}$, and for $\mathcal{C} \neq \mathcal{C}_0$, $(E - 1) w_j^{(\mathcal{C})} = 0 \implies w_j^{(\mathcal{C})} = 0$. Comparing $E^m$-coefficients in $\mu_j E^{n_j} - 1 = (E - 1) w_j$ forces $\mu_j = 1$ and $w_j = (E^{n_j} - 1)/(E - 1) \in \mathbb{Z}[E, E^{-1}]$. Next, $[E, H_i] = 0$ forces $H_i \in C_{B(a)}(\alpha e^k) = K[e, e^{-1}]$ (since $k \neq 0$ and $\operatorname{char} K = 0$, $p(h - k) = p(h) \implies p \in K$), so $H_i^{(\mathcal{C}_0)} \in K[E, E^{-1}]$. Taking the $\mathcal{C}_0$-component of $P_i(w_1, \dots, w_s) = (E - 1) H_i$ and evaluating at $E = 1$ in $K[E, E^{-1}]$ yields $P_i(n_1, \dots, n_s) = 0$.

In both cases, Matiyasevich's theorem gives $\Sigma^0_1$-hardness, and the $\Sigma^0_1$ upper bound follows as in Theorem 1.2. (3) is immediate since over $K = \overline{K}$, $\gcd(a(h), a(h - 1)) \neq 1 \iff \exists \alpha \in K: a(\alpha) = a(\alpha - 1) = 0$. $\blacksquare$

**Remark 1.5 (Non-Algebraically Closed Middle Regime) `[OPEN]`.**
*When $K$ is not algebraically closed (e.g., $K = \mathbb{R}$), there is a thin arithmetic middle regime where $\gcd(a(h), a(h - 1)) \neq 1$ in $K[h]$ yet $\gcd(a(h), a(h - 1))$ has no root in $K$ (for example, $a(h) = (h^2 + 1)((h - 1)^2 + 1) \in \mathbb{R}[h]$). Here $B(a)$ admits no $1$-dimensional representation over $\mathbb{R}$ (so no retraction $B(a) \twoheadrightarrow \mathbb{R}$ exists; indeed $x^2 + 1 = 0$ is unsolvable in the domain $B(a)$ since $B(a)^\times = \mathbb{R}^\times$), while $B(a) \twoheadrightarrow \mathbb{R}[h]/(h^2 + 1) \cong \mathbb{C}$ shows that every constant-free system solvable in $B(a)$ is solvable in $\mathbb{C}$, obstructing Bézout's identity $X F E + Y E F = 1$. Determining the exact complexity of constant-free $\mathrm{Eq}(B(a))$ in this middle regime over $\mathbb{R}$, $\mathbb{Q}_p$, or $\mathbb{Q}$ is an interesting open problem.*

---

## 2. Central Quotients $U_\lambda = U(\mathfrak{sl}_2(K)) / (\Omega - \lambda)$: Exact $\lambda = 0$ vs. $\lambda \neq 0$ Phase Transition

Let $K$ be a field of characteristic $0$, $\mathfrak{sl}_2(K) = \operatorname{span}_K\{h, e, f\}$ with $[h, e] = 2e$, $[h, f] = -2f$, $[e, f] = h$, and $\Omega := h^2 + 2h + 4fe = h^2 - 2h + 4ef \in Z(U(\mathfrak{sl}_2(K)))$. For $\lambda \in K$, set
$$U_\lambda := U(\mathfrak{sl}_2(K)) / (\Omega - \lambda).$$
Under the rescaling $\tilde h := \frac{1}{2} h$, $U_\lambda$ is isomorphic to the Generalized Weyl Algebra $B(a_\lambda) = K[\tilde h](\sigma, a_\lambda)$ where
$$a_\lambda(\tilde h) := \frac{1}{4}\bigl(\lambda - 4\tilde h^2 - 4\tilde h\bigr) = \frac{\lambda}{4} - \tilde h^2 - \tilde h, \qquad a_\lambda(\tilde h - 1) = \frac{\lambda}{4} - \tilde h^2 + \tilde h.$$
Notice that
$$a_\lambda(\alpha) = a_\lambda(\alpha - 1) = 0 \iff 2\alpha = 0 \text{ and } \frac{\lambda}{4} = \alpha^2 + \alpha \iff \alpha = 0 \text{ and } \lambda = 0,$$
and $\gcd(a_\lambda(\tilde h), a_\lambda(\tilde h - 1)) = 1$ in $K[\tilde h]$ if and only if $\lambda \neq 0$ (since $a_\lambda(\tilde h - 1) - a_\lambda(\tilde h) = 2\tilde h$ and $a_\lambda(0) = \lambda/4$).

### 2.1 Completely Prime Rigidity of $U_\mu$ ($\mu \neq 0$)

Even though $U_\mu$ is **not simple** whenever $\mu = m(m + 2)$ for an integer $m \ge 1$ (it admits the finite-dimensional quotient $\operatorname{End}_K(V(m)) \cong M_{m+1}(K)$), it admits **no proper domain quotients**:

**Lemma 2.1 (Completely Prime Rigidity of $U_\mu$) `[PROVED]`.**
*Let $K$ be any field of characteristic $0$ and $\mu \in K^\times$. Every $K$-algebra homomorphism $\phi \colon U_\mu \to D$ into a domain $D$ is **injective**.*

*Proof.*
Let $I := \ker(\phi) \trianglelefteq U_\mu$; since $D$ is a domain and $\phi(1) = 1$, $I$ is a proper completely prime two-sided ideal ($ab \in I \implies a \in I$ or $b \in I$). Because $[h, I] \subseteq I$ and $U_\mu = \bigoplus_{n \in \mathbb{Z}} U_{\mu, n}$ decomposes into distinct $\mathrm{ad}(h)$-eigenspaces (eigenvalue $2n$ on $U_{\mu, n}$), $I$ is homogeneous: $I = \bigoplus_{n \in \mathbb{Z}} (I \cap U_{\mu, n})$. Note that $e \notin I$ (otherwise $h = [e, f] \in I$ and $\mu = h^2 + 2h + 4fe \in I$, forcing $1 \in I$ as $\mu \in K^\times$) and similarly $f \notin I$. If $I \neq 0$, pick $0 \neq x \in I \cap U_{\mu, n}$; writing $x = p(h) e^n$ ($n \ge 0$) or $x = p(h) f^{-n}$ ($n < 0$) and using complete primeness with $e, f \notin I$ yields $0 \neq p(h) \in I \cap K[h]$. Choose $0 \neq p(h) \in I \cap K[h]$ of minimal degree $d \ge 0$. Since $1 \notin I$, $d \ge 1$. Then $(p(h) - p(h - 2)) e = p(h) e - e p(h) \in I$, so complete primeness and $e \notin I$ give $p(h) - p(h - 2) \in I \cap K[h]$. Because $\operatorname{char}(K) = 0$ and $d \ge 1$, $p(h) - p(h - 2)$ is nonzero of degree $d - 1 < d$, contradiction. Hence $I = 0$. $\blacksquare$

### 2.2 Sharp $\lambda = 0$ vs. $\lambda \neq 0$ Phase Transition (with Explicit Casimir System and Unconditional $\mathbb{C}$-Completeness)

**Theorem 2.2 (Exact Phase Transition for Constant-Free $\mathrm{Eq}(U_\lambda)$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$ and $\lambda \in K$.*
1. *(With constants)* *For **every** $\lambda \in K$ (including $\lambda = 0$), $\mathrm{Eq}(U_\lambda; h, e)$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** for computable $\lambda$ over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p$).*
2. *(Constant-free at $\lambda = 0$)* *Constant-free $\mathrm{Eq}(U_0) \equiv_{\mathrm m} \mathrm{H10}(K)$; in particular, constant-free $\mathrm{Eq}(U_0)$ is **decidable** for $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$.*
3. *(Constant-free at every $\lambda \in K^\times$)* *There is a single $\lambda$-independent computable map $G \mapsto \mathcal{S}_G$ from finite Diophantine systems over $\mathbb{Z}$ to finite constant-free systems over $\mathbb{Z}$ (zero constants beyond $\mathbb{Z}$, not even naming $\lambda$) such that, for **every** field $K$ of characteristic $0$ and **every** $\lambda \in K^\times$, $\mathcal{S}_G$ is solvable in $U_\lambda$ if and only if $G$ has an integer solution. Consequently, constant-free $\mathrm{Eq}(U_\lambda)$ is **$\Sigma^0_1$-hard** for every $\lambda \in K^\times$.*
4. *(Unconditional $\Sigma^0_1$-completeness over $\mathbb{C}$)* *For **every** $\lambda \in \mathbb{C}^\times$—algebraic or transcendental, even uncomputable transcendental!—constant-free $\mathrm{Eq}(U_\lambda(\mathbb{C}))$ is **$\Sigma^0_1$-complete**. Likewise, constant-free $\mathrm{Eq}(U_\lambda(K))$ is **$\Sigma^0_1$-complete** for every $\lambda \in K^\times$ when $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}\}$, and for every computable $\lambda \in K^\times$ (in particular every algebraic $\lambda$) when $K \in \{\mathbb{R}, \mathbb{Q}_p\}$.*

*Proof.*
(1) and (2) follow directly from Theorems 1.2 and 1.4(1) under the identification $U_\lambda \cong B(a_\lambda)$.

(3) Even more concisely than (1.1), we exhibit the explicit **Casimir-invertibility** constant-free system $\mathcal{S}_G$ in unknowns $H, E, F, W$ and $(c_j^\sigma, u_j^\sigma, v_j^\sigma)$ ($1 \le j \le s$, $\sigma \in \{+, -\}$):
$$\begin{aligned}
&[H, E] = 2E, \qquad [H, F] = -2F, \qquad [E, F] = H, \qquad (H^2 + 2H + 4FE) W = 1, \\
&[H, c_j^\sigma] = [E, c_j^\sigma] = 0, \qquad [E, u_j^\sigma] = [E, v_j^\sigma] = 0, \\
&[H, u_j^\sigma] = 2 c_j^\sigma u_j^\sigma, \qquad u_j^\sigma - 1 = (E - 1) v_j^\sigma, \qquad G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0.
\end{aligned} \tag{2.1}$$
*Completeness:* Any integer solution $m_j = a_j - b_j$ ($a_j, b_j \in \mathbb{Z}_{\ge 0}$) lifts to $H = h$, $E = e$, $F = f$, $W = \lambda^{-1} \in K^\times$, $c_j^+ = a_j$, $u_j^+ = e^{a_j}$, $v_j^+ = \sum_{r=0}^{a_j - 1} e^r$ (and similarly for $b_j$), since $(h^2 + 2h + 4fe) \lambda^{-1} = \lambda \lambda^{-1} = 1$.
*Soundness:* Suppose (2.1) is solved in $U_\lambda$ (we may pass to $K = \overline{K}$). If $E = 0$, then $H = [E, F] = 0$ and $(H^2 + 2H + 4FE) W = 0 \neq 1$, contradiction. Thus $E \neq 0$, and setting $\tilde H := \frac{1}{2} H$ yields $[\tilde H, E] = E$, $[\tilde H, c_j^\sigma] = [E, c_j^\sigma] = 0$, $[\tilde H, u_j^\sigma] = c_j^\sigma u_j^\sigma$, and $u_j^\sigma - 1 = (E - 1) v_j^\sigma$ in $U_\lambda \cong B(a_\lambda)$ ($\deg a_\lambda = 2 \ge 1$). Steps 1–4 of the proof of Theorem 1.4(2) (Case A) apply verbatim to force $c_j^\sigma \in \mathbb{Z}_{\ge 0}$, so $m_j := c_j^+ - c_j^- \in \mathbb{Z}$ solves $G(\mathbf{m}) = 0$. (Note also that $\mu := H^2 + 2H + 4FE \in U_\lambda^\times = K^\times$, so by Lemma 2.1, $K\langle H, E, F \rangle \cong U_\mu$ embeds faithfully in $U_\lambda$.)

(4) It remains only to verify the $\Sigma^0_1$ upper bound over $\mathbb{C}$ for an arbitrary (possibly uncomputable) transcendental $\lambda \in \mathbb{C}^\times$. Given a constant-free system $P_1(\mathbf{u}) = \dots = P_m(\mathbf{u}) = 0$ over $\mathbb{Z}$ and a basis-support bound $D \ge 0$, expanding each unknown in the basis $\{h^i e^n : i + n \le D\} \cup \{h^i f^n : i + n \le D, n \ge 1\}$ with coefficient indeterminates $\mathbf{y} = (y_1, \dots, y_N)$ produces a finite polynomial system $Q_1(\lambda, \mathbf{y}) = \dots = Q_M(\lambda, \mathbf{y}) = 0$ where $Q_l \in \mathbb{Z}[T, \mathbf{y}]$. We claim this system has a solution $\mathbf{y} \in \mathbb{C}^N$ if and only if $1 \notin I := (Q_1(T, \mathbf{y}), \dots, Q_M(T, \mathbf{y}))$ in $\mathbb{Q}(T)[\mathbf{y}]$:
- If $1 \in I$, clearing denominators in $T$ gives $D(T) = \sum_{l=1}^M A_l(T, \mathbf{y}) Q_l(T, \mathbf{y})$ in $\mathbb{Z}[T, \mathbf{y}]$ with $0 \neq D(T) \in \mathbb{Z}[T]$. Since $\lambda$ is transcendental over $\mathbb{Q}$, $D(\lambda) \neq 0$, so no $\mathbf{y} \in \mathbb{C}^N$ can annihilate all $Q_l(\lambda, \mathbf{y})$.
- If $1 \notin I$, Hilbert's Nullstellensatz produces a solution in $\overline{\mathbb{Q}(T)}^N$; since $\lambda \in \mathbb{C}$ is transcendental over $\mathbb{Q}$ and $\mathbb{C}$ is algebraically closed, the isomorphism $\mathbb{Q}(T) \xrightarrow{\sim} \mathbb{Q}(\lambda) \subseteq \mathbb{C}$ extends to an embedding $\overline{\mathbb{Q}(T)} \hookrightarrow \mathbb{C}$, yielding a solution in $\mathbb{C}^N$.

Since ideal membership $1 \in I$ in $\mathbb{Q}(T)[\mathbf{y}]$ is decidable (by Gröbner bases over $\mathbb{Q}(T)$), dovetailing over $D \ge 0$ gives a $\Sigma^0_1$ algorithm independent of $\lambda$. For algebraic $\lambda \in \mathbb{C}^\times$, $\lambda$ is definable in $\mathrm{ACF}_0$ via its minimal polynomial over $\mathbb{Q}$, giving the same $\Sigma^0_1$ upper bound. $\blacksquare$

---

## 3. Quantum Weyl Algebras $A_1^q(K)$: Reverse Quantization Phase Transition and With-Constants Universality

For any field $K$ and $q \in K^\times$, the **first quantum Weyl algebra** is
$$A_1^q(K) := K\langle x, y \mid y x - q x y = 1 \rangle.$$
Realized as the Ore extension $K[x][y; \sigma_q, \delta_q]$ ($\sigma_q(x) = q x$, $\delta_q(x) = 1$), $A_1^q(K)$ is a Noetherian domain with $K$-basis $\{x^i y^j : i, j \ge 0\}$ and unit group $A_1^q(K)^\times = K^\times$.

### 3.1 Constant-Free Reverse Phase Transition at $q = 1$

**Theorem 3.1 (Reverse Phase Transition for Constant-Free $\mathrm{Eq}(A_1^q(K))$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field and $q \in K^\times$.*
1. *(Classical point $q = 1$, $\operatorname{char} K = 0$)* *$A_1^1(K) = A_1(K)$ is the first Weyl algebra; constant-free $\mathrm{Eq}(A_1^1(K))$ is **$\Sigma^0_1$-hard** for every field $K$ of characteristic $0$, and **$\Sigma^0_1$-complete** for $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.*
2. *(Every quantum deformation $q \neq 1$, **arbitrary characteristic**)* *For **every** field $K$ (of characteristic $0$ or $p > 0$) and **every** $q \in K^\times \setminus \{1\}$ (root of unity or non-root of unity!), $A_1^q(K)$ admits a split $1$-dimensional augmentation $\varepsilon_q \colon A_1^q(K) \twoheadrightarrow K$. Consequently, constant-free $\mathrm{Eq}(A_1^q(K))$ has the exact same YES-instances as $\mathrm{H10}(K)$, and is **decidable** for $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p, \mathbb{F}_{p^r}, \overline{\mathbb{F}}_p\}$.*

*Proof.*
(1) At $q = 1$, $A_1^1(K) = A_1(K) \cong B(h)$, so Theorem 1.4(2) (since $\gcd(h, h - 1) = 1$) gives constant-free $\Sigma^0_1$-hardness over every field $K$ of characteristic $0$ and $\Sigma^0_1$-completeness over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p$.

(2) For any $q \in K^\times \setminus \{1\}$, $1 - q \in K^\times$, so the assignment
$$\varepsilon_q(x) := 1, \qquad \varepsilon_q(y) := (1 - q)^{-1}$$
satisfies $\varepsilon_q(y) \varepsilon_q(x) - q \varepsilon_q(x) \varepsilon_q(y) = (1 - q)^{-1}(1 - q) = 1$. Hence $\varepsilon_q \colon A_1^q(K) \twoheadrightarrow K$ is a $K$-algebra homomorphism satisfying $\varepsilon_q \circ \iota = \mathrm{id}_K$. (More generally, the $1$-dimensional representations of $A_1^q(K)$ are precisely the points of the hyperbola $(1 - q) a b = 1$ in $K^2$.) Thus $\iota$ and $\varepsilon_q$ transport solutions of any constant-free system between $K$ and $A_1^q(K)$, giving $\mathrm{Eq}(A_1^q(K)) \equiv_{\mathrm m} \mathrm{H10}(K)$. $\blacksquare$

### 3.2 With-Constants Universality for All $A_1^q(K)$ and Root-of-Unity Quotients

In sharp contrast to constant-free decidability for $q \neq 1$, naming the generators $(x, y)$ breaks the augmentation and restores $\Sigma^0_1$-completeness across the **entire** parameter space $q \in K^\times$:

**Theorem 3.2 (With-Constants Universality and Center/Centralizer Dichotomy for $A_1^q(K)$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$ and $q \in K^\times$.*
1. *(Non-root of unity $q$)* *$C_{A_1^q(K)}(x) = K[x]$ and $Z(A_1^q(K)) = K$. Consequently, $\mathrm{H10}(K[x]; x) \le_{\mathrm m} \mathrm{Eq}(A_1^q(K); x)$.*
2. *(Root of unity $q \neq 1$ of order $m \ge 2$)* *$Z(A_1^q(K)) = C_{A_1^q(K)}(x, y) = K[x^m, y^m]$, and $A_1^q(K)$ is a free $Z(A_1^q(K))$-module of rank $m^2$. Every central quotient $A_1^q(K)/(x^m - \alpha, y^m - \beta)$ ($\alpha, \beta \in K$) has dimension $m^2$ over $K$ and **decidable** $\mathrm{Eq}$ (even with constants) over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$. Yet in $A_1^q(K)$ itself, $\mathrm{H10}(\mathbb{Z}) \le_{\mathrm m} \mathrm{Eq}(A_1^q(K); x, y)$.*
3. *(Universal with-constants $\Sigma^0_1$-hardness)* *For **every** $q \in K^\times$ (including $q = 1$, roots of unity, and non-roots of unity), $\mathrm{Eq}(A_1^q(K); x, y)$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** for computable $q$ over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p$, and for every $q \in \mathbb{C}^\times$ over $\mathbb{C}$).*

*Proof.*
By induction on $n \ge 1$, the defining relation $y x = q x y + 1$ yields
$$y^n x = q^n x y^n + [n]_q y^{n-1}, \qquad y x^n = q^n x^n y + [n]_q x^{n-1}, \qquad [n]_q := \sum_{r=0}^{n-1} q^r.$$
For any $w = \sum_{n=0}^d f_n(x) y^n \in A_1^q(K)$ ($f_n \in K[x]$),
$$[w, x] = \sum_{n=1}^d f_n(x)\bigl((q^n - 1) x y^n + [n]_q y^{n-1}\bigr). \tag{3.1}$$

(1) If $q$ is not a root of unity, then $q^n - 1 \neq 0$ for all $n \ge 1$. If $d \ge 1$ and $f_d \neq 0$, the $y^d$-coefficient of $[w, x]$ in (3.1) is $f_d(x)(q^d - 1) x \neq 0$. Thus $[w, x] = 0 \implies d = 0$, i.e., $C_{A_1^q(K)}(x) = K[x]$. (And if $[y, f(x)] = 0$, comparing $y$-coefficients gives $f \in K$, so $Z(A_1^q(K)) = K$.) Restricting every unknown of a system in $K[x]$ to $C_{A_1^q(K)}(x) = K[x]$ via $[u_j, x] = 0$ yields $\mathrm{H10}(K[x]; x) \le_{\mathrm m} \mathrm{Eq}(A_1^q(K); x)$, which is $\Sigma^0_1$-hard by Denef (1978).

(2) Suppose $q \neq 1$ is a primitive $m$-th root of unity ($m \ge 2$). Then $q^m = 1$ and $[m]_q = (q^m - 1)/(q - 1) = 0$, so $y^m x = x y^m$ and $y x^m = x^m y$, hence $K[x^m, y^m] \subseteq Z(A_1^q(K))$. Conversely, let $w = \sum_{n=0}^d f_n(x) y^n \in C_{A_1^q(K)}(x, y)$. Suppose for contradiction that $f_n \neq 0$ for some $n \ge 1$ with $m \nmid n$, and take the largest such $n$. In (3.1), the $y^n$-coefficient of $[w, x] = 0$ is $f_n(x)(q^n - 1) x + f_{n+1}(x) [n+1]_q = 0$. Either $m \mid (n + 1)$ (so $[n+1]_q = 0$) or $m \nmid (n + 1)$ (so $f_{n+1} = 0$ by maximality of $n$); in both cases $f_n(x)(q^n - 1) x = 0$, contradicting $q^n \neq 1$ and $f_n \neq 0$. Thus $w = \sum_{k=0}^r f_{km}(x) y^{km}$. Since $y^{km}$ is central,
$$0 = [y, w] = \sum_{k=0}^r [y, f_{km}(x)] y^{km}, \qquad [y, f_{km}(x)] = \sum_{i \ge 1} c_{k,i} \bigl((q^i - 1) x^i y + [i]_q x^{i-1}\bigr)$$
where $f_{km}(x) = \sum_i c_{k,i} x^i$. Because $m \ge 2$, the $y$-degrees $\{km + 1 : k \ge 0\}$ are disjoint from $\{km : k \ge 0\}$, so the $y^{km+1}$-coefficient of $[y, w] = 0$ is $\sum_{i \ge 1} c_{k,i}(q^i - 1) x^i = 0$, forcing $c_{k,i} = 0$ whenever $m \nmid i$. Thus $f_{km}(x) \in K[x^m]$ and $Z(A_1^q(K)) = C_{A_1^q(K)}(x, y) = K[x^m, y^m]$.

Since $\{x^i y^j : 0 \le i, j < m\}$ is a free $K[x^m, y^m]$-basis of $A_1^q(K)$, $A_1^q(K)/(x^m - \alpha, y^m - \beta)$ has dimension $m^2$ over $K$, reducing its $\mathrm{Eq}$ (with constants) to $\mathrm{H10}(K)$. For $\mathrm{Eq}(A_1^q(K); x, y)$, write $Z(A_1^q(K)) = S[t]$ where $S := K[y^m]$ is an integral domain of characteristic $0$ and $t := x^m$. Denef's (1978) uniform system $\mathcal{D}_G(t)$ over $\mathbb{Z}[t]$ (whose unknowns are restricted to $C_{A_1^q(K)}(x, y) = S[t]$ by imposing $[u_j, x] = [u_j, y] = 0$) is solvable in $S[t]$ if and only if $G$ has an integer solution, giving $\Sigma^0_1$-hardness.

(3) Combines Theorem 3.1(1) ($q = 1$), (1), and (2); the $\Sigma^0_1$ upper bound follows as in Theorems 1.2 and 2.2(4). $\blacksquare$

---

## 4. The Universal Quantization Phase-Transition Law and Open Frontiers

Combining Theorems 1.2, 1.4, 2.2, 3.1, and 3.2 with the companion classifications of $U(\mathfrak{h}_3)/(z - \lambda)$ and $T_q(\mathbb{C})$ yields a striking universal law across all five canonical noncommutative deformation families over $\mathbb{C}$:

| Deformation Family $A$ over $\mathbb{C}$ | Parameter Regime | $1$-dim Augmentation $A \twoheadrightarrow \mathbb{C}$? | Constant-Free $\mathrm{Eq}(A)$ | With-Constants $\mathrm{Eq}(A; \mathbf{g})$ |
|---|---|---|---|---|
| **Heisenberg quotient** $U(\mathfrak{h}_3)/(z - \lambda)$ | $\lambda = 0$ | **Yes** ($x, y \mapsto 0$) | **Decidable** | $\Sigma^0_1$-complete |
| | $\lambda \neq 0$ ($\cong A_1(\mathbb{C})$) | **No** | **$\Sigma^0_1$-complete** | $\Sigma^0_1$-complete |
| **$\mathfrak{sl}_2$ central quotient** $U(\mathfrak{sl}_2)/(\Omega - \lambda)$ | $\lambda = 0$ | **Yes** ($h, e, f \mapsto 0$) | **Decidable** | $\Sigma^0_1$-complete |
| | $\lambda \neq 0$ | **No** | **$\Sigma^0_1$-complete** | $\Sigma^0_1$-complete |
| **Quantum torus** $T_q(\mathbb{C})$ ($y x = q x y$) | $q = 1$ | **Yes** ($x, y \mapsto 1$) | **Decidable** | $\Sigma^0_1$-complete |
| | $q \neq 1$ | **No** | **$\Sigma^0_1$-complete** | $\Sigma^0_1$-complete |
| **Quantum Weyl algebra** $A_1^q(\mathbb{C})$ ($y x - q x y = 1$) | $q = 1$ ($\cong A_1(\mathbb{C})$) | **No** | **$\Sigma^0_1$-complete** | $\Sigma^0_1$-complete |
| | $q \neq 1$ | **Yes** ($x \mapsto 1, y \mapsto (1-q)^{-1}$) | **Decidable** | $\Sigma^0_1$-complete |
| **Generalized Weyl algebra** $B(a) = \mathbb{C}[h](\sigma, a)$ | $\operatorname{Res}_h(a(h), a(h-1)) = 0$ | **Yes** ($h \mapsto \alpha, e, f \mapsto 0$) | **Decidable** | $\Sigma^0_1$-complete |
| | $\operatorname{Res}_h(a(h), a(h-1)) \neq 0$ | **No** | **$\Sigma^0_1$-complete** | $\Sigma^0_1$-complete |

**Theorem 4.1 (Quantization Phase-Transition Law Across Canonical Deformation Families) `[PROVED-MOD-CITED]`.**
*Let $A$ be any algebra in the five families above over $\mathbb{C}$ (with computable parameters for $B(a)$):*
1. *$\mathrm{Eq}(A; \mathbf{g})$ with generator constants is **always $\Sigma^0_1$-complete**, independent of the deformation parameter.*
2. *Constant-free $\mathrm{Eq}(A)$ is **decidable** if and only if $\operatorname{Hom}_{\mathbb{C}\text{-alg}}(A, \mathbb{C}) \neq \emptyset$, and **$\Sigma^0_1$-complete** if and only if $\operatorname{Hom}_{\mathbb{C}\text{-alg}}(A, \mathbb{C}) = \emptyset$.*
3. *In particular, quantization can flip decidability in **either direction**: from decidable to $\Sigma^0_1$-complete ($U(\mathfrak{h}_3)/(z-\lambda)$, $U(\mathfrak{sl}_2)/(\Omega-\lambda)$, $T_q(\mathbb{C})$) or from $\Sigma^0_1$-complete to decidable ($A_1^q(\mathbb{C})$), depending solely on whether the deformation destroys or creates a $1$-dimensional representation.* $\blacksquare$

### Scope Limitation (Why the Domain Hypothesis Matters) and Open Frontiers

The equivalence "$\operatorname{Hom}_{\mathbb{C}\text{-alg}}(A, \mathbb{C}) = \emptyset \iff$ constant-free $\mathrm{Eq}(A)$ is $\Sigma^0_1$-complete" **fails** for non-domains: for example, $A = M_2(\mathbb{C})$ and the infinite-dimensional algebra $A = M_2(\mathbb{C}[t])$ both have $\operatorname{Hom}_{\mathbb{C}\text{-alg}}(A, \mathbb{C}) = \emptyset$, yet $M_2(\mathbb{C}) \hookrightarrow M_2(\mathbb{C}[t]) \twoheadrightarrow M_2(\mathbb{C})$ (setting $t \mapsto 0$) is a split retraction, so constant-free $\mathrm{Eq}(M_2(\mathbb{C}[t])) \equiv_{\mathrm m} \mathrm{Eq}(M_2(\mathbb{C}))$ is **decidable**! By contrast, a **domain** $A$ over $\mathbb{C}$ cannot contain $M_k(\mathbb{C})$ for any $k \ge 2$, ruling out all non-commutative finite-dimensional retractions. This motivates two sharp open problems:

**Open Problem 4.2 (Higher-Rank Central Quotients $U_\chi(\mathfrak{s})$) `[OPEN]`.**
*Let $\mathfrak{s}$ be a finite-dimensional simple Lie algebra over $\mathbb{C}$ of rank $r \ge 2$, and let $U_\chi(\mathfrak{s}) := U(\mathfrak{s})/(\ker \chi) U(\mathfrak{s})$ be the central quotient at a central character $\chi \colon Z(U(\mathfrak{s})) \to \mathbb{C}$. At the trivial character $\chi = \chi_0$, the counit splits $U_{\chi_0}(\mathfrak{s}) \twoheadrightarrow \mathbb{C}$, so constant-free $\mathrm{Eq}(U_{\chi_0}(\mathfrak{s}))$ is decidable. For every $\chi \neq \chi_0$, $U_\chi(\mathfrak{s})$ has no $1$-dimensional representation: is constant-free $\mathrm{Eq}(U_\chi(\mathfrak{s}))$ $\Sigma^0_1$-complete for every $\chi \neq \chi_0$?*

**Open Problem 4.3 (Augmentation Dichotomy for Affine Noetherian Domains of GK-Dimension $\ge 2$) `[OPEN]`.**
*Let $A$ be a finitely generated Noetherian domain over $\mathbb{C}$ of Gelfand–Kirillov dimension $\ge 2$ (for instance, a higher-rank Generalized Weyl Algebra, a Sklyanin algebra, or a quantized coordinate ring $\mathcal{O}_q(G)$). Does $\operatorname{Hom}_{\mathbb{C}\text{-alg}}(A, \mathbb{C}) = \emptyset$ always imply that constant-free $\mathrm{Eq}(A)$ is $\Sigma^0_1$-hard?*
