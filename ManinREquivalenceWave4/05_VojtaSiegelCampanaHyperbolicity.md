# Diophantine Geometry, Complex Hyperbolicity, and Campana's Special Varieties on Manin $R$-Equivalence Varieties

This chapter establishes three crossover theorems connecting the canonically polarized Manin $R$-equivalence varieties $Y/\mathbb Q$ of `EightManinClassTheorems/EightManinClassTheorems.md` and $Y_{\mathrm{univ}}/\mathbb Q$ of `UniversalManinREquivalence/UniversalRChains.md` with:

1. **Complex hyperbolicity and the Green–Griffiths–Lang conjecture** (Cartan's Second Main Theorem, Green's Fermat theorem, Brody's lemma, and the Kobayashi pseudodistance);
2. **Diophantine geometry of $S$-integral points** (Weyl's equidistribution theorem, Siegel's theorem, Coates's effective $p$-adic Baker bounds for $y^2 = x^3 - 2$, and an effectivity dichotomy driven by the universal word problem);
3. **Campana's theory of special varieties and the core map** (Bogomolov sheaves, unconditional equality of the algebraic, entire, and Kobayashi special loci on $Y_{\mathrm{univ}}$, and trapping of special subvarieties on $Y$).

Throughout, all varieties are over $\mathbb Q$ unless base-changed to $\mathbb C$ or a field extension $K/\mathbb Q$.

---

## Theorem 1. Exact Brody–Kobayashi Degeneracy and Analytic Green–Griffiths–Lang Locus of $Y$ and $Y_{\mathrm{univ}}$

### Statement

**(A) Entire-curve isolation and Kobayashi collapse on $Y$.** Let $Y/\mathbb Q$ be the smooth projective, geometrically simply connected, canonically polarized variety constructed in the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, equipped with its projection $\pi \colon Y \to D$ onto the smooth projective Fermat-type hypersurface
$$D \colon X_1^d + \cdots + X_{r-1}^d = (r-1) X_r^d \subset \mathbb P^{r-1} \qquad \bigl(r = N + 2,\ d > r(r-2)\bigr),$$
rational point $p = (1 : \cdots : 1) \in D(\mathbb Q)$, scheme-theoretic special fibre $Z = \pi^{-1}(p)$, rational anchor $a \in Z(\mathbb Q)$, and Manin $R$-class $U_{\mathbb C} = [a]_{R, Y(\mathbb C)}$. Then:
1. Every entire holomorphic curve $f \colon \mathbb C \to D(\mathbb C)$ whose image contains $p$ is constant.
2. Every entire holomorphic curve $\phi \colon \mathbb C \to Y(\mathbb C)$ whose image intersects $Z(\mathbb C)$ satisfies $\phi(\mathbb C) \subseteq Z(\mathbb C)$.
3. Every point of $Z(\mathbb C)$ lies on a nonconstant entire holomorphic curve contained in $Z(\mathbb C)$ (so $Z(\mathbb C)$ is contained in the Brody entire locus $\operatorname{Sp}_{\mathrm{ent}}(Y)$), and the Kobayashi pseudodistance $d_Y$ vanishes identically on $Z(\mathbb C) \times Z(\mathbb C)$. In particular, $d_Y$ collapses the entire arithmetically wild Manin $R$-class $U_{\mathbb C}$ (as well as every $R$-class in $Z(\mathbb C)$) to a single pseudometric point.

**(B) Unconditional Green–Griffiths–Lang degeneracy and Kobayashi hyperbolicity modulo $Z_{\mathrm{univ}}$ on $Y_{\mathrm{univ}}$.** Let $Z_{\mathrm{univ}} \subset \mathbb P^m_{\mathbb Q}$ be any reduced, geometrically connected, nonempty projective scheme of positive dimension constructed as a union of two relative projective cones over an elliptic curve $A/\mathbb Q$ glued along a nonempty equator $W$ as in Section 2 of `UniversalManinREquivalence/UniversalRChains.md` (this includes unconditionally both the diagonal construction $W_D = A$ and the counter-machine construction of Section 4, as well as the degree-$4$ universal construction under the assumption that $\mathbb Z$ is Diophantine in $\mathbb Q$). In the smooth envelope construction of Section 3 of `UniversalManinREquivalence/UniversalRChains.md`, choose the smooth projective geometrically integral base curve $C/\mathbb Q$ with $C(\mathbb Q) = \{p\}$ to have genus $g(C) \ge 2$ (such a curve exists unconditionally). Let $Y_{\mathrm{univ}}/\mathbb Q$ be the resulting smooth projective canonically polarized variety, $\pi \colon Y_{\mathrm{univ}} \to B_* = C^N$ the projection with special fibre $Z_{\mathrm{univ}} = \pi^{-1}(p_*)$ ($p_* = p^N$), and $h \colon Y_{\mathrm{univ}} \to S$ the Stein factorization contracting $Z_{\mathrm{univ}}$ to the unique singular point $s \in S(\mathbb Q)$. Then:
1. Every nonconstant entire holomorphic curve $\phi \colon \mathbb C \to Y_{\mathrm{univ}}(\mathbb C)$ has image contained in $Z_{\mathrm{univ}}(\mathbb C)$, and every point of $Z_{\mathrm{univ}}(\mathbb C)$ lies on a nonconstant entire holomorphic curve in $Z_{\mathrm{univ}}(\mathbb C)$. In particular, $Y_{\mathrm{univ}}$ unconditionally satisfies the analytic Green–Griffiths–Lang conjecture, with exact entire exceptional locus
   $$\operatorname{Sp}_{\mathrm{ent}}(Y_{\mathrm{univ}}) = Z_{\mathrm{univ}}.$$
2. $Y_{\mathrm{univ}}$ is Kobayashi hyperbolic modulo $Z_{\mathrm{univ}}$: for all $x, y \in Y_{\mathrm{univ}}(\mathbb C)$,
   $$d_{Y_{\mathrm{univ}}}(x, y) = 0 \quad \Longleftrightarrow \quad x = y \ \text{ or }\ (x, y) \in Z_{\mathrm{univ}}(\mathbb C) \times Z_{\mathrm{univ}}(\mathbb C).$$
3. The normal singular contraction $S(\mathbb C)$ is Kobayashi hyperbolic, and $h \colon Y_{\mathrm{univ}}(\mathbb C) \to S(\mathbb C)$ realizes the canonical Kobayashi quotient $Y_{\mathrm{univ}}(\mathbb C)/(d_{Y_{\mathrm{univ}}} = 0)$ set-theoretically, collapsing the entire rational-point locus $Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$ to the single singular point $s$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: construction of $Z, B = E^{10}, D, Y, \pi$, and De Bondt's algebraic Wronskian bound $d > r(r-2)$).
- `UniversalManinREquivalence/UniversalRChains.md` (Sections 2–4: relative cones over $A$, smooth envelope $Y_{\mathrm{univ}} \to B_* = C^N$, closed immersion off $p_*$, and Stein factorization $h \colon Y_{\mathrm{univ}} \to S$).
- H. Cartan (1933), *Sur les zéros des combinaisons linéaires de $p$ fonctions holomorphes données*, Mathematica (Cluj) 7, 5–31 (Cartan's Second Main Theorem); M. L. Green (1975), *Some Picard theorems for holomorphic maps to algebraic varieties*, Amer. J. Math. 97, 43–75; J. Noguchi and J. Winkelmann (2014), *Nevanlinna Theory in Several Complex Variables and Diophantine Approximation*, Ch. 3.
- S. Kobayashi (1998), *Hyperbolic Complex Spaces*, Ch. 3 (distance-decreasing property, product formula, Brody's theorem for compact complex spaces).
- B. Poonen (2009), *Curves over every global field violating the local-global principle*, Theorem 1.1.

### Proof

#### Proof of Part (A)

**Step 1 (Entire curves in $D$ through $p$).** Let $f \colon \mathbb C \to D(\mathbb C) \subset \mathbb P^{r-1}(\mathbb C)$ be a holomorphic map such that $f(0) = p = (1 : \cdots : 1)$ (after translating the domain if necessary). Since every holomorphic line bundle on $\mathbb C$ is trivial and every divisor on $\mathbb C$ is principal (by the Weierstrass factorization theorem), $f$ admits a reduced representation $f = (g_1 : \cdots : g_r)$, where $g_1, \dots, g_r \colon \mathbb C \to \mathbb C$ are entire holomorphic functions with no common zeros in $\mathbb C$. Writing $c_1 = \cdots = c_{r-1} = 1$ and $c_r = -(r-1)$, the defining equation of $D$ yields
$$\sum_{i=1}^r c_i g_i(z)^d = 0 \qquad (z \in \mathbb C).$$
Because $f(0) = (1 : \cdots : 1)$, we have $g_1(0) = \cdots = g_r(0) \neq 0$; in particular, no $g_i$ is identically zero.

Partition $\{1, \dots, r\}$ into equivalence classes under proportionality of $d$-th powers: $i \sim j$ if and only if $g_i^d / g_j^d \in \mathbb C^\times$ is constant. Let $C_1, \dots, C_k$ be the equivalence classes, and choose a representative $i_\alpha \in C_\alpha$ for each $\alpha \in \{1, \dots, k\}$. For every $j \in C_\alpha$, the constant ratio $g_j^d / g_{i_\alpha}^d$ evaluates at $z = 0$ to $g_j(0)^d / g_{i_\alpha}(0)^d = 1$, hence $g_j^d = g_{i_\alpha}^d$ identically on $\mathbb C$. Setting $\lambda_\alpha := \sum_{j \in C_\alpha} c_j \in \mathbb Z$, the defining relation becomes
$$\sum_{\alpha=1}^k \lambda_\alpha g_{i_\alpha}^d = 0.$$

We claim that $\lambda_\alpha = 0$ for all $\alpha = 1, \dots, k$. Suppose for contradiction that the set $\{\alpha : \lambda_\alpha \neq 0\}$ is nonempty. Then the functions $\{g_{i_\alpha}^d : \lambda_\alpha \neq 0\}$ are linearly dependent over $\mathbb C$. Choose a minimal nonempty subset $I \subseteq \{1, \dots, k\}$ such that $\{g_{i_\alpha}^d : \alpha \in I\}$ is linearly dependent over $\mathbb C$, and set $s := |I|$. Clearly $s \le k \le r$. Moreover, $s \neq 1$ (since no $g_i$ is identically zero) and $s \neq 2$ (since representatives of distinct equivalence classes have nonproportional $d$-th powers), so $3 \le s \le r$. Write the unique (up to scaling) linear relation on $I$ as
$$\sum_{\alpha \in I} \mu_\alpha g_{i_\alpha}^d = 0, \qquad \mu_\alpha \in \mathbb C^\times.$$
By the Weierstrass factorization theorem, choose an entire function $h$ on $\mathbb C$ whose zero divisor is $\min_{\alpha \in I} \operatorname{div}(g_{i_\alpha})$, and set $\tilde{g}_\alpha := g_{i_\alpha} / h$ for $\alpha \in I$. Then $\{\tilde{g}_\alpha : \alpha \in I\}$ are entire functions with no common zeros satisfying $\sum_{\alpha \in I} \mu_\alpha \tilde{g}_\alpha^d = 0$, and any $s - 1$ of the functions $\tilde{g}_\alpha^d$ ($\alpha \in I$) are linearly independent over $\mathbb C$ by minimality of $I$.

Fix an index $\alpha_0 \in I$, and define the holomorphic curve
$$F \colon \mathbb C \longrightarrow \mathbb P^{s-2}(\mathbb C), \qquad F(z) := \bigl(\mu_\alpha \tilde{g}_\alpha(z)^d\bigr)_{\alpha \in I \setminus \{\alpha_0\}}.$$
Since the $\tilde{g}_\alpha$ ($\alpha \in I$) have no common zeros and $\mu_{\alpha_0} \tilde{g}_{\alpha_0}^d = -\sum_{\alpha \in I \setminus \{\alpha_0\}} \mu_\alpha \tilde{g}_\alpha^d$, the $s-1$ components of $F$ have no common zeros, so this is a reduced representation of $F$. By minimality of $I$, $F$ is linearly nondegenerate in $\mathbb P^{s-2}(\mathbb C)$ (and in particular nonconstant, since $s - 2 \ge 1$).

We distinguish two cases:

* *Case 1: $F$ is rational.* Then for every $\alpha, \beta \in I$, the quotient $\tilde{g}_\alpha^d / \tilde{g}_\beta^d$ is a rational function $R_{\alpha\beta}(z) \in \mathbb C(z)^\times$. Since $\tilde{g}_\alpha, \tilde{g}_\beta$ are entire, the order of vanishing of $R_{\alpha\beta}$ at every point of $\mathbb C$ is divisible by $d$, whence $R_{\alpha\beta}$ is the $d$-th power of a rational function in $\mathbb C(z)^\times$, so $\tilde{g}_\alpha / \tilde{g}_\beta \in \mathbb C(z)^\times$. Clearing denominators and cancelling the common polynomial gcd yields polynomials $P_\alpha \in \mathbb C[z]$ ($\alpha \in I$), not all constant and with no common root, satisfying the minimal linear relation $\sum_{\alpha \in I} \mu_\alpha P_\alpha^d = 0$. Since $d > r(r-2) \ge s(s-2)$, this contradicts the polynomial Wronskian bound of De Bondt (proved verbatim in the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`).

* *Case 2: $F$ is transcendental.* Consider the $s$ hyperplanes in $\mathbb P^{s-2}(\mathbb C)$ given by the $s-1$ coordinate hyperplanes $H_\alpha = \{Z_\alpha = 0\}$ ($\alpha \in I \setminus \{\alpha_0\}$) together with $H_{\alpha_0} = \{\sum_{\alpha \in I \setminus \{\alpha_0\}} Z_\alpha = 0\}$. Any $s-1$ of these $s$ linear forms are linearly independent, so $\{H_\alpha : \alpha \in I\}$ are in general position in $\mathbb P^{s-2}(\mathbb C)$. Applying Cartan's Second Main Theorem with truncation level $n = s - 2$ to the linearly nondegenerate transcendental curve $F \colon \mathbb C \to \mathbb P^{s-2}(\mathbb C)$ gives
  $$\bigl(s - (s - 1)\bigr) T_F(r) \le \sum_{\alpha \in I} N^{(s-2)}_F(r, H_\alpha) + O\bigl(\log^+ T_F(r) + \log^+ r\bigr)$$
  for all $r > 0$ outside a set of finite Lebesgue measure. For each $\alpha \in I$, the pullback of $H_\alpha$ to $\mathbb C$ is the divisor of $\mu_\alpha \tilde{g}_\alpha^d$, whose every zero has multiplicity a positive multiple of $d$. Consequently, the truncated counting function satisfies
  $$N^{(s-2)}_F(r, H_\alpha) \le \frac{s-2}{d} N_F(r, H_\alpha) \le \frac{s-2}{d} T_F(r) + O(1),$$
  where the second inequality is Cartan's First Main Theorem. Summing over all $s$ indices $\alpha \in I$ yields
  $$\left(1 - \frac{s(s-2)}{d}\right) T_F(r) \le O\bigl(\log^+ T_F(r) + \log^+ r\bigr)$$
  outside a set of finite Lebesgue measure. Because $F$ is transcendental, $\lim_{r \to \infty} (\log r)/T_F(r) = 0$ and $T_F(r) \to \infty$, so the right-hand side is $o(T_F(r))$ outside a set of finite measure. Since $d > r(r-2) \ge s(s-2)$, we have $1 - s(s-2)/d > 0$, a contradiction.

Thus $\lambda_\alpha = \sum_{j \in C_\alpha} c_j = 0$ for every equivalence class $C_\alpha$. Since $(c_1, \dots, c_r) = (1, \dots, 1, -(r-1))$, the only nonempty subset of $\{1, \dots, r\}$ whose $c_j$-entries sum to $0$ is the entire set $\{1, \dots, r\}$. Therefore $k = 1$, so $g_1^d = \cdots = g_r^d$ identically on $\mathbb C$. For each $j$, the ratio $g_j / g_1$ is a holomorphic $d$-th root of unity, hence constant, and evaluating at $z = 0$ gives $g_j = g_1$. Thus $f \colon \mathbb C \to D(\mathbb C)$ is constant with value $p$, proving (A)(1).

**Step 2 (Trapping and Kobayashi collapse on $Y$).** If $\phi \colon \mathbb C \to Y(\mathbb C)$ is an entire holomorphic curve whose image meets $Z(\mathbb C) = \pi^{-1}(p)(\mathbb C)$, then $\pi \circ \phi \colon \mathbb C \to D(\mathbb C)$ is an entire curve passing through $p$. By (A)(1), $\pi \circ \phi$ is constant with value $p$, whence $\phi(\mathbb C) \subseteq \pi^{-1}(p)(\mathbb C) = Z(\mathbb C)$, proving (A)(2).

For (A)(3), recall from the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md` that $Z$ is the reduced union of the vertex abelian variety $B = E^{10}$ and the proper images of $\mathbb P^1$-bundles over $B$ associated to the finite nonempty set $S$ of self-maps of $B$. Every point $x \in B(\mathbb C) \cong \mathbb C^{10}/\Lambda$ lies on a nonconstant entire curve $\mathbb C \to B(\mathbb C) \subset Z(\mathbb C)$ (for instance, $t \mapsto x + tv \bmod \Lambda$ for any $v \in \mathbb C^{10} \setminus \{0\}$), and every point $z \in Z(\mathbb C) \setminus B(\mathbb C)$ lies on an edge conic or line $C_z \cong \mathbb P^1_{\mathbb C}$ meeting $B(\mathbb C)$, hence on a nonconstant entire curve $\mathbb C \hookrightarrow C_z \subset Z(\mathbb C)$. Thus $Z(\mathbb C) \subseteq \operatorname{Sp}_{\mathrm{ent}}(Y)$.

For the Kobayashi pseudodistance $d_Y$, recall that $d_{\mathbb C^g} \equiv 0$ and $d_{\mathbb P^1} \equiv 0$, and that holomorphic maps are distance-decreasing for the Kobayashi pseudodistance. Since the universal covering $\mathbb C^{10} \to B(\mathbb C)$ is holomorphic and surjective, $d_B \equiv 0$, hence $d_Y(x_1, x_2) \le d_B(x_1, x_2) = 0$ for all $x_1, x_2 \in B(\mathbb C)$. For any $z_1, z_2 \in Z(\mathbb C)$, choose vertices $x_1, x_2 \in B(\mathbb C)$ such that each $z_i$ either equals $x_i$ or lies on an edge conic/line $C_i \cong \mathbb P^1_{\mathbb C}$ containing $x_i$. Then $d_Y(z_i, x_i) \le d_{\mathbb P^1}(z_i, x_i) = 0$ for $i = 1, 2$. By the triangle inequality,
$$d_Y(z_1, z_2) \le d_Y(z_1, x_1) + d_Y(x_1, x_2) + d_Y(x_2, z_2) = 0.$$
Since $U_{\mathbb C} = [a]_{R, Y(\mathbb C)} \subseteq Z(\mathbb C)$, $d_Y$ vanishes identically on $U_{\mathbb C} \times U_{\mathbb C}$. This completes the proof of Part (A).

---

#### Proof of Part (B)

**Step 1 (Existence of a base curve $C/\mathbb Q$ with $g(C) \ge 2$ and $C(\mathbb Q) = \{p\}$).** By Poonen's Theorem 1.1, there exists a smooth projective geometrically integral curve $C_0/\mathbb Q$ with $\#C_0(\mathbb Q) = 1$, say $C_0(\mathbb Q) = \{p_0\}$. Since a smooth projective genus-$0$ curve over $\mathbb Q$ with a rational point is isomorphic to $\mathbb P^1_{\mathbb Q}$ (which has infinitely many rational points), we have $g(C_0) \ge 1$. If $g(C_0) \ge 2$, set $C = C_0$ and $p = p_0$.

If $g(C_0) = 1$, then $(C_0, p_0)$ is an elliptic curve over $\mathbb Q$ with $C_0(\mathbb Q) = \{p_0\}$. Choose a short Weierstrass model $y^2 = x^3 + \alpha x + \beta$ ($\alpha, \beta \in \mathbb Q$, $4\alpha^3 + 27\beta^2 \neq 0$) with $p_0$ at infinity. The rational function $y \in \mathbb Q(C_0)^\times$ has divisor $\operatorname{div}(y) = D_2 - 3p_0$, where $D_2 = \{y = 0\}$ is a reduced effective divisor of degree $3$ disjoint from $p_0$. Because $\operatorname{div}(y)$ is not divisible by $2$ in $\operatorname{Div}(C_{0,\overline{\mathbb Q}})$, $y$ is not a square in $\overline{\mathbb Q}(C_0)$, so the normalization $C$ of $C_0$ in the quadratic extension $\mathbb Q(C_0)(\sqrt{y})$ is a smooth projective geometrically integral curve over $\mathbb Q$. The finite degree-$2$ morphism $\psi \colon C \to C_0$ is ramified precisely at the $4$ geometric points of $\operatorname{supp}(D_2) \cup \{p_0\}$ (the points where $\operatorname{ord}(y)$ is odd). By the Riemann–Hurwitz formula,
$$2g(C) - 2 = 2(2 \cdot 1 - 2) + 4 = 4 \implies g(C) = 3 \ge 2.$$
For any $q \in C(\mathbb Q)$, we have $\psi(q) \in C_0(\mathbb Q) = \{p_0\}$. Since $\psi$ is totally ramified over $p_0$, the set-theoretic fibre $\psi^{-1}(p_0)$ consists of a single geometric point $p$, which is therefore $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-invariant, hence $p \in C(\mathbb Q)$. Thus $C(\mathbb Q) = \{p\}$ and $g(C) = 3$.

**Step 2 (Exact entire locus and Kobayashi hyperbolicity modulo $Z_{\mathrm{univ}}$).** Since $C(\mathbb C)$ is a compact Riemann surface of genus $g(C) \ge 2$, its universal cover is the hyperbolic upper half-plane $\mathbb H$, so $C(\mathbb C)$ is Kobayashi hyperbolic. By the product formula for the Kobayashi distance,
$$d_{B_*}\bigl((x_1, \dots, x_N), (y_1, \dots, y_N)\bigr) = \max_{1 \le k \le N} d_C(x_k, y_k),$$
the product $B_*(\mathbb C) = C(\mathbb C)^N$ is Kobayashi hyperbolic; in particular, every holomorphic map $\mathbb C \to B_*(\mathbb C)$ is constant.

Let $\phi \colon \mathbb C \to Y_{\mathrm{univ}}(\mathbb C)$ be any nonconstant entire holomorphic curve. Then $\pi \circ \phi \colon \mathbb C \to B_*(\mathbb C)$ is constant, say with value $q \in B_*(\mathbb C)$. By Section 3 of `UniversalManinREquivalence/UniversalRChains.md`, $\pi \colon Y_{\mathrm{univ}} \to B_*$ restricts over $B_* \setminus \{p_*\}$ to a closed immersion, so for every $q \neq p_*$ the fibre $\pi^{-1}(q)$ has at most one geometric point. Since $\phi$ is nonconstant, we must have $q = p_*$, hence $\phi(\mathbb C) \subseteq \pi^{-1}(p_*)(\mathbb C) = Z_{\mathrm{univ}}(\mathbb C)$.

Conversely, $Z_{\mathrm{univ}}$ is the reduced union of two relative projective cones with apices $A_L \cong A$ and $A_R \cong A$ (where $A$ is an elliptic curve) glued along the nonempty equator $W$. Every point of $A_L(\mathbb C)$ or $A_R(\mathbb C)$ lies on the uniformizing entire curve $\mathbb C \to A(\mathbb C)$, and every non-apex point of $Z_{\mathrm{univ}}(\mathbb C)$ lies on a ruling line $\mathbb P^1_{\mathbb C} \subset Z_{\mathrm{univ}}(\mathbb C)$, hence on a nonconstant entire curve $\mathbb C \hookrightarrow \mathbb P^1_{\mathbb C} \subset Z_{\mathrm{univ}}(\mathbb C)$. Thus $\operatorname{Sp}_{\mathrm{ent}}(Y_{\mathrm{univ}}) = Z_{\mathrm{univ}}$, proving (B)(1).

For (B)(2), let $x, y \in Y_{\mathrm{univ}}(\mathbb C)$.
* If $x, y \in Z_{\mathrm{univ}}(\mathbb C)$: every point of the left (resp. right) cone lies on a ruling $\mathbb P^1$ meeting $A_L$ (resp. $A_R$), so has $d_{Y_{\mathrm{univ}}}$-distance $0$ to $A_L$ (resp. $A_R$). Since $A_L \cong A_R \cong A$ is an elliptic curve, $d_{Y_{\mathrm{univ}}}$ vanishes identically on $A_L(\mathbb C) \times A_L(\mathbb C)$ and on $A_R(\mathbb C) \times A_R(\mathbb C)$. Finally, because $W$ is nonempty, choosing any $w \in W(\mathbb C)$ provides a ruling $\mathbb P^1$ from $f(w) \in A_L(\mathbb C)$ to $w$ and a ruling $\mathbb P^1$ from $w$ to $g(w) \in A_R(\mathbb C)$, whence $d_{Y_{\mathrm{univ}}}(f(w), g(w)) = 0$. By the triangle inequality, $d_{Y_{\mathrm{univ}}}(x, y) = 0$.
* Conversely, suppose $x \neq y$ and at least one of $x, y$, say $x$, lies in $Y_{\mathrm{univ}}(\mathbb C) \setminus Z_{\mathrm{univ}}(\mathbb C)$. Then $\pi(x) \neq p_*$. Since $\pi$ is a closed immersion over $B_* \setminus \{p_*\}$, the fibre $\pi^{-1}(\pi(x))$ consists solely of $x$, so $\pi(x) \neq \pi(y)$ in $B_*(\mathbb C)$. By the distance-decreasing property of $\pi$ and the Kobayashi hyperbolicity of $B_*(\mathbb C)$,
  $$d_{Y_{\mathrm{univ}}}(x, y) \ge d_{B_*}\bigl(\pi(x), \pi(y)\bigr) > 0.$$
This proves (B)(2).

For (B)(3), the Stein factorization $Y_{\mathrm{univ}} \xrightarrow{h} S \xrightarrow{\nu} B_*$ has $\nu \colon S \to B_*$ finite. If $\psi \colon \mathbb C \to S(\mathbb C)$ is any entire holomorphic curve, then $\nu \circ \psi \colon \mathbb C \to B_*(\mathbb C)$ is constant, so $\psi(\mathbb C)$ lies in a finite fibre of $\nu$, hence is constant by connectedness of $\mathbb C$. Since $S(\mathbb C)$ is a compact complex space containing no nonconstant entire holomorphic curves, Brody's theorem for compact complex spaces implies that $S(\mathbb C)$ is Kobayashi hyperbolic. Finally, by Section 3 of `UniversalManinREquivalence/UniversalRChains.md`, $h$ contracts $Z_{\mathrm{univ}}$ to the unique singular point $s \in S(\mathbb Q)$ and is an isomorphism on $Y_{\mathrm{univ}} \setminus Z_{\mathrm{univ}}$; by (B)(2), the fibres of $h$ on complex points are precisely the equivalence classes of the relation $d_{Y_{\mathrm{univ}}}(x, y) = 0$. $\blacksquare$

### Why New

The source texts study only algebraic rational curves ($\mathbb P^1 \to Y, Y_{\mathrm{univ}}$) via De Bondt's polynomial bound and positive-genus projections. Theorem 1 lifts this dichotomy to **transcendental holomorphic curves and complex hyperbolic geometry**: it proves that $Y_{\mathrm{univ}}$ (for $g(C) \ge 2$) unconditionally satisfies the analytic Green–Griffiths–Lang conjecture with exact entire exceptional locus $Z_{\mathrm{univ}}$, is Kobayashi hyperbolic modulo $Z_{\mathrm{univ}}$, and realizes its Stein contraction $h \colon Y_{\mathrm{univ}} \to S$ as the Kobayashi pseudometric quotient; meanwhile on $Y$, Cartan's Second Main Theorem matches the exact degree threshold $d > r(r-2)$ already built into $D$ to trap all entire curves meeting $Z$ inside $Z$ and collapse the arithmetically wild $R$-class $U_{\mathbb C}$ to a single Kobayashi pseudometric point.

### Weakest Step

In Part (A)(1), the transcendental case relies on Cartan's Second Main Theorem with truncation level $s - 2$, which is deep Nevanlinna theory (though completely standard and unconditional). In Part (B)(3), concluding Kobayashi hyperbolicity of the *singular* space $S(\mathbb C)$ from absence of entire curves invokes Brody's theorem for compact complex spaces; by contrast, the stronger statement (B)(2) that $d_{Y_{\mathrm{univ}}}(x, y) > 0$ off $Z_{\mathrm{univ}} \times Z_{\mathrm{univ}}$ is proved directly in three lines from the distance-decreasing property of $\pi$ without Brody's theorem.

---

## Theorem 2. Zariski-Density vs. $S$-Integral Finiteness and an Effectivity Dichotomy Inside the Manin $R$-Class $U_{\mathbb Q}$

### Statement

Let $Y/\mathbb Q$, $a \in Y(\mathbb Q)$, $U_{\mathbb Q} = [a]_{R, Y(\mathbb Q)}$, the elliptic curve $E \colon y^2 = x^3 - 2$ with $P = (3, 5)$, the arithmetic slice $i \colon E^2 \hookrightarrow Y$, and the word-problem slice $j \colon B_0 = E^8 \hookrightarrow Y$ (with marked point $b = ((P, O), (O, P), (P, O), (O, P))$, faithful embedding $F_r \hookrightarrow \mathrm{SL}_2(\mathbb Z)$ via $g_i = V_1^i U V_1^{-i}$, $U = \bigl(\begin{smallmatrix} 1 & 2 \\ 0 & 1 \end{smallmatrix}\bigr)$, $V_1 = \bigl(\begin{smallmatrix} 1 & 0 \\ 2 & 1 \end{smallmatrix}\bigr)$, and quotient $q \colon F_r \to G$ with c.e.-complete word problem) be as in `EightManinClassTheorems/EightManinClassTheorems.md`.

For any finite set of places $S$ of $\mathbb Q$ containing $\infty$, let $\mathbb Z_S$ denote the ring of $S$-integers and let $E^\circ(\mathbb Z_S) := \{(x, y) \in \mathbb Z_S^2 : y^2 = x^3 - 2\}$ be the set of $S$-integral points of $E^\circ = E \setminus \{O\}$. Let $D_1 := \{O\} \times E \subset E^2$ and $D_\infty := (\{O\} \times E) \cup (E \times \{O\}) \subset E^2$. For each $w \in F_r$ with matrix $M(w) = \bigl(\begin{smallmatrix} a_w & b_w \\ c_w & d_w \end{smallmatrix}\bigr) \in \mathrm{SL}_2(\mathbb Z)$, define the finite-integrality locus
$$\mathcal W_S := \bigl\{w \in F_r : \{a_w P, b_w P, c_w P, d_w P\} \subseteq E^\circ(\mathbb Z_S) \cup \{O\}\bigr\},$$
which tests $S$-integrality of the non-origin entries among the first four coordinates of $A_w b \in E^8(\mathbb Q)$. Then:

1. **(Zariski-density of rational points on the arithmetic slice):** The rational trace $i^{-1}(U_{\mathbb Q}) = \{(mP, m^2 P) : m \in \mathbb Z\}$ is Euclidean-dense in the real torus $E(\mathbb R)^2$, and hence Zariski-dense in $E^2$.
2. **(Finiteness and effectivity of $S$-integral points on the arithmetic slice):** For every finite set of places $S \ni \infty$, the set of $S$-integral points $(E^2 \setminus D_1)(\mathbb Z_S) \cap i^{-1}(U_{\mathbb Q})$ (and hence $(E^2 \setminus D_\infty)(\mathbb Z_S) \cap i^{-1}(U_{\mathbb Q})$) is **finite** and **effectively computable** from $S$. For $S = \{\infty\}$,
   $$(E^2 \setminus D_\infty)(\mathbb Z) \cap i^{-1}(U_{\mathbb Q}) = \bigl\{(P, P), (-P, P)\bigr\}$$
   has exact cardinality $2$.
3. **(Finiteness yet non-computability on the word-problem slice):** For every finite set of places $S \ni \infty$:
   - $\mathcal W_S$ is **finite** and **effectively computable** from $S$;
   - the Manin-class intersection $\mathcal W_S \cap \ker q = \{w \in \mathcal W_S : j(A_w b) \in U_{\mathbb Q}\}$ is **finite**, and equals $\{1\}$ when $S = \{\infty\}$;
   - **nevertheless**, neither the finite set $S \mapsto \mathcal W_S \cap \ker q$ nor even its **cardinality** $S \mapsto |\mathcal W_S \cap \ker q|$ is a computable function of the finite set of places $S$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Introduction and Appendix: the slices $i \colon E^2 \hookrightarrow Y$ and $j \colon E^8 \hookrightarrow Y$, the embedding $F_r \hookrightarrow \langle U, V_1 \rangle \le \mathrm{SL}_2(\mathbb Z)$, and the c.e.-complete word problem of $G$).
- H. Weyl (1916), *Über die Gleichverteilung von Zahlen mod. Eins*, Math. Ann. 77, 313–352 (Weyl's equidistribution theorem for polynomials).
- C. L. Siegel (1929) / K. Mahler (1934) (finiteness of $S$-integral points on elliptic curves); J. Coates (1970), *An effective $p$-adic analogue of a theorem of Thue III: The diophantine equation $y^2 = x^3 + k$*, Acta Arith. 16, 425–435; J. H. Silverman (2009), *The Arithmetic of Elliptic Curves*, Ch. VIII–IX (canonical heights and Siegel's theorem).
- J. R. Stallings (1983), *Topology of finite graphs*, Invent. Math. 71, 551–565 (decidability of the generalized word problem / subgroup membership in a free group).

### Proof

#### Proof of (1)

The discriminant of $E \colon y^2 = x^3 - 2$ is $\Delta = -16(27 \cdot 4) = -1728 < 0$, so the real locus $E(\mathbb R)$ is a compact connected $1$-dimensional real Lie group, hence isomorphic as a Lie group to the circle $\mathbb T = \mathbb R / \mathbb Z$. Under a fixed Lie isomorphism $\iota \colon E(\mathbb R) \xrightarrow{\sim} \mathbb R / \mathbb Z$, let $\theta = \iota(P) \in \mathbb R / \mathbb Z$. Since $P = (3, 5)$ has infinite order in $E(\mathbb Q)$, $\theta$ is irrational.

Consider the sequence $u_m := (\iota(mP), \iota(m^2 P)) = (m\theta, m^2 \theta) \bmod \mathbb Z^2$ in $\mathbb T^2 = E(\mathbb R)^2$. For any nonzero integer character $(k_1, k_2) \in \mathbb Z^2 \setminus \{(0, 0)\}$, the polynomial $f(m) = k_1 m \theta + k_2 m^2 \theta$ has an irrational leading coefficient ($k_2 \theta$ if $k_2 \neq 0$, and $k_1 \theta$ if $k_2 = 0$). By Weyl's equidistribution theorem for polynomials,
$$\lim_{M \to \infty} \frac{1}{M} \sum_{m=1}^M e^{2\pi i (k_1 m\theta + k_2 m^2\theta)} = 0.$$
By the Weyl criterion on $\mathbb T^2$, the sequence $(u_m)_{m \ge 1}$ is equidistributed in $\mathbb T^2$, and in particular Euclidean-dense in $E(\mathbb R)^2$.

Now suppose $W \subsetneq E^2_{\mathbb C}$ is any proper closed algebraic subvariety containing $\{(mP, m^2 P) : m \in \mathbb Z\}$. Then $W \cap E(\mathbb R)^2$ is a proper real-analytic subvariety of the connected $2$-dimensional real manifold $E(\mathbb R)^2$, so it has empty interior in $E(\mathbb R)^2$, contradicting Euclidean density. Hence $\{(mP, m^2 P) : m \in \mathbb Z\}$ is Zariski-dense in $E^2$.

#### Proof of (2)

By `EightManinClassTheorems/EightManinClassTheorems.md`, $i^{-1}(U_{\mathbb Q}) = \{(mP, m^2 P) : m \in \mathbb Z\}$. A point $(mP, m^2 P)$ belongs to $(E^2 \setminus D_1)(\mathbb Z_S) = E^\circ(\mathbb Z_S) \times E(\mathbb Q)$ if and only if $mP \in E^\circ(\mathbb Z_S)$.

By Siegel's theorem (in its effective $S$-integral form for Mordell curves $y^2 = x^3 + k$ due to Coates, *Acta Arith.* 16 (1970), 425–435), there is an explicit computable upper bound $B_1(S)$ on the naive logarithmic height $h(x(Q))$ of all $Q \in E^\circ(\mathbb Z_S)$. In particular, $E^\circ(\mathbb Z_S)$ is finite and effectively listable from $S$ by checking the finitely many pairs $(x, y) \in \mathbb Z_S^2$ of bounded height.

Let $\hat{h} \colon E(\mathbb Q) \to \mathbb R_{\ge 0}$ be the Néron–Tate canonical height. Since $P$ has infinite order, $\hat{h}(P) > 0$, and $\hat{h}(mP) = m^2 \hat{h}(P)$ for all $m \in \mathbb Z$. Because $|\hat{h}(Q) - \frac{1}{2} h(x(Q))| \le C_E$ for an explicit computable constant $C_E$ depending only on $E$ (Silverman, Ch. VIII, Theorem 9.3), every $m \in \mathbb Z$ with $mP \in E^\circ(\mathbb Z_S)$ satisfies
$$m^2 \le \frac{\frac{1}{2} B_1(S) + C_E}{\hat{h}(P)}.$$
Thus the finite set
$$I_S^\circ := \{m \in \mathbb Z : mP \in E^\circ(\mathbb Z_S)\}$$
is effectively computable from $S$ (by computing $mP$ for all integers $m$ up to this bound and checking $x(mP), y(mP) \in \mathbb Z_S$). Hence $(E^2 \setminus D_1)(\mathbb Z_S) \cap i^{-1}(U_{\mathbb Q}) = \{(mP, m^2 P) : m \in I_S^\circ\}$ is finite and effectively computable from $S$, and testing $m^2 P \in E^\circ(\mathbb Z_S)$ for $m \in I_S^\circ$ effectively computes $(E^2 \setminus D_\infty)(\mathbb Z_S) \cap i^{-1}(U_{\mathbb Q})$.

For $S = \{\infty\}$, we determine $E^\circ(\mathbb Z)$ directly via unique factorization in $\mathbb Z[\sqrt{-2}]$ (which is Euclidean for the norm, with unit group $\{\pm 1\}$). Let $(x, y) \in \mathbb Z^2$ satisfy $y^2 + 2 = x^3$. If $y$ were even, then $x$ would be even, yielding $y^2 + 2 \equiv 2 \pmod 4$ while $x^3 \equiv 0 \pmod 8$, impossible. Thus $y$ is odd. In $\mathbb Z[\sqrt{-2}]$, $(y + \sqrt{-2})(y - \sqrt{-2}) = x^3$. Any prime $\pi \in \mathbb Z[\sqrt{-2}]$ dividing both factors divides $2\sqrt{-2} = -(\sqrt{-2})^3$, so $\pi$ is associate to $\sqrt{-2}$, forcing $2 \mid N(y + \sqrt{-2}) = y^2 + 2$, contradicting that $y$ is odd. Therefore $y + \sqrt{-2}$ and $y - \sqrt{-2}$ are coprime in $\mathbb Z[\sqrt{-2}]$. Since both units $\pm 1$ are cubes, $y + \sqrt{-2} = (u + v\sqrt{-2})^3$ for some $u, v \in \mathbb Z$. Comparing coefficients of $\sqrt{-2}$ gives $v(3u^2 - 2v^2) = 1$, so $v = \pm 1$. For $v = -1$, $3u^2 = 1$ has no integer solution; for $v = 1$, $u = \pm 1$, giving $y = u(u^2 - 6) = \mp 5$ and $x = u^2 + 2v^2 = 3$. Hence $E^\circ(\mathbb Z) = \{P, -P\}$, so $I_{\{\infty\}}^\circ = \{1, -1\}$, and
$$(E^2 \setminus D_\infty)(\mathbb Z) \cap i^{-1}(U_{\mathbb Q}) = \bigl\{(P, P), (-P, P)\bigr\}.$$

#### Proof of (3)

Set $I_S := I_S^\circ \cup \{0\} = \{m \in \mathbb Z : mP \in E^\circ(\mathbb Z_S) \cup \{O\}\}$. By the proof of (2), $I_S$ is finite and effectively computable from $S$. Because $P$ has infinite order, a word $w \in F_r$ with matrix $M(w) = \bigl(\begin{smallmatrix} a_w & b_w \\ c_w & d_w \end{smallmatrix}\bigr) \in \mathrm{SL}_2(\mathbb Z)$ belongs to $\mathcal W_S$ if and only if $a_w, b_w, c_w, d_w \in I_S$. Since $F_r \hookrightarrow \mathrm{SL}_2(\mathbb Z)$ is injective, $|\mathcal W_S| \le |I_S|^4 < \infty$, so $\mathcal W_S$ (and hence $\mathcal W_S \cap \ker q$) is finite.

**Case $S = \{\infty\}$.** Here $I_{\{\infty\}} = \{-1, 0, 1\}$. Every matrix in $\langle U, V_1 \rangle \le \mathrm{SL}_2(\mathbb Z)$ is congruent to $I_2 \pmod 2$. If $w \in \mathcal W_{\{\infty\}}$, then $a_w, d_w \in \{-1, 1\}$ and $b_w = c_w = 0$ with $a_w d_w = 1$, so $M(w) = \pm I_2$. Because $\langle U, V_1 \rangle \cong F_2$ is a free group, it is torsion-free and cannot contain the element $-I_2$ of order $2$. Hence $M(w) = I_2$, so $w = 1$. Thus $\mathcal W_{\{\infty\}} = \mathcal W_{\{\infty\}} \cap \ker q = \{1\}$.

**Effective computability of $\mathcal W_S$.** Given $S$, we first compute the finite set of matrices $\mathcal M_S := \{M \in \mathrm{SL}_2(\mathbb Z) : \text{all entries of } M \text{ lie in } I_S\}$. We show that for any $M \in \mathrm{SL}_2(\mathbb Z)$, one can decide whether $M$ lies in the image of $F_r \hookrightarrow \langle U, V_1 \rangle \le \mathrm{SL}_2(\mathbb Z)$ and, if so, compute the unique $w \in F_r$ with $M(w) = M$.

First, define $\|M\|_1 := |a| + |b| + |c| + |d|$ for $M = \bigl(\begin{smallmatrix} a & b \\ c & d \end{smallmatrix}\bigr)$. We claim that for every nonempty reduced word $W = L_1 \cdots L_k$ ($k \ge 1$) in the free generators $\{U, V_1\}$ of $\langle U, V_1 \rangle$, writing $W' = L_2 \cdots L_k$:
* if $L_1 \in \{U, U^{-1}\}$, then $|a| \ge |c|$, $|b| \ge |d|$, $|a| + |b| > |c| + |d|$, and $\|W\|_1 > \|W'\|_1$;
* if $L_1 \in \{V_1, V_1^{-1}\}$, then $|c| \ge |a|$, $|d| \ge |b|$, $|c| + |d| > |a| + |b|$, and $\|W\|_1 > \|W'\|_1$.

We prove this by induction on $k \ge 1$. For $k = 1$, $U^{\pm 1} = \bigl(\begin{smallmatrix} 1 & \pm 2 \\ 0 & 1 \end{smallmatrix}\bigr)$ has $|a| = 1 > 0 = |c|$, $|b| = 2 > 1 = |d|$, and $\|U^{\pm 1}\|_1 = 4 > 2 = \|I_2\|_1$; the case $V_1^{\pm 1}$ is symmetric. For $k \ge 2$, suppose $L_1 = U^\epsilon$ ($\epsilon \in \{\pm 1\}$); the case $L_1 = V_1^\epsilon$ is symmetric by swapping rows.
* If $L_2 \in \{V_1, V_1^{-1}\}$, then $W' = \bigl(\begin{smallmatrix} a' & b' \\ c' & d' \end{smallmatrix}\bigr)$ satisfies $|c'| \ge |a'|$, $|d'| \ge |b'|$, and $|c'| + |d'| > |a'| + |b'|$ by induction. Since $W = \bigl(\begin{smallmatrix} a' + 2\epsilon c' & b' + 2\epsilon d' \\ c' & d' \end{smallmatrix}\bigr)$, we have
  $$|a| = |a' + 2\epsilon c'| \ge 2|c'| - |a'| \ge |c'| = |c|, \qquad |b| = |b' + 2\epsilon d'| \ge 2|d'| - |b'| \ge |d'| = |d|,$$
  and adding these gives $|a| + |b| \ge 2(|c'| + |d'|) - (|a'| + |b'|) > |c'| + |d'| = |c| + |d| > |a'| + |b'|$, whence $\|W\|_1 > \|W'\|_1$.
* If $L_2 = U^\epsilon$, write $W = U^{\epsilon(m+1)} W''$ with $m \ge 1$ maximal, so $W''$ is either $I_2$ or begins with $V_1^{\pm 1}$. If $W'' = I_2$, then $W = \bigl(\begin{smallmatrix} 1 & 2\epsilon(m+1) \\ 0 & 1 \end{smallmatrix}\bigr)$ directly satisfies all inequalities with $\|W\|_1 = 2m + 4 > 2m + 2 = \|W'\|_1$. If $W'' = \bigl(\begin{smallmatrix} a'' & b'' \\ c'' & d'' \end{smallmatrix}\bigr)$ begins with $V_1^{\pm 1}$, then $|c''| \ge |a''|$, $|d''| \ge |b''|$, and $|c''| + |d''| > |a''| + |b''| \ge 0$ by induction. Since $a' = a'' + 2\epsilon m c''$ satisfies $|2\epsilon m c''| \ge 2|c''| \ge 2|a''|$, if $c'' \neq 0$ then $a'$ has the same sign as $\epsilon c''$, so $|a| = |a' + 2\epsilon c''| = |a'| + 2|c''|$; and if $c'' = 0$ then $|a| = |a'| = |a'| + 2|c''|$ trivially. Similarly $|b| = |b'| + 2|d''|$. Thus $|a| \ge |a'| \ge |c''| = |c|$, $|b| \ge |b'| \ge |d''| = |d|$, $|a| + |b| > |c| + |d|$, and $\|W\|_1 = \|W'\|_1 + 2(|c''| + |d''|) > \|W'\|_1$.

This proves the claim. Consequently, to decide whether a given $M \in \mathrm{SL}_2(\mathbb Z)$ belongs to $\langle U, V_1 \rangle$ and to find its reduced word, we run a finite branching search: if $M = I_2$, accept; otherwise recursively test each $L \in \{U, U^{-1}, V_1, V_1^{-1}\}$ satisfying $\|L^{-1} M\|_1 < \|M\|_1$. Because $\|M\|_1 \in \mathbb N$ strictly decreases, the search terminates; by the claim, $M \in \langle U, V_1 \rangle$ if and only if the search reaches $I_2$, and the sequence of $L$'s records the unique reduced word $W$ of $M$ in $F_2 = \langle U, V_1 \rangle$.

Once $W \in F_2$ is found, deciding whether $W$ lies in the finitely generated subgroup $F_r = \langle V_1^i U V_1^{-i} : 1 \le i \le r \rangle \le F_2$ and expressing $W$ as a word $w$ in those $r$ free generators is decidable by Stallings' graph-folding algorithm (or Nielsen reduction). Running this procedure over all $M \in \mathcal M_S$ effectively computes the finite set $\mathcal W_S$.

**Non-computability of $S \mapsto \mathcal W_S \cap \ker q$ and $S \mapsto |\mathcal W_S \cap \ker q|$.** Suppose for contradiction that the integer-valued function $S \mapsto |\mathcal W_S \cap \ker q|$ were computable. We show this decides the word problem $\ker q \subset F_r$:
1. Given an arbitrary word $w \in F_r$, compute its matrix $M(w) = \bigl(\begin{smallmatrix} a_w & b_w \\ c_w & d_w \end{smallmatrix}\bigr)$ and the four rational points $a_w P, b_w P, c_w P, d_w P \in E(\mathbb Q)$.
2. Let $S(w)$ be $\{\infty\}$ together with the finite set of rational primes dividing the denominator of $x(Q)$ for each $Q \in \{a_w P, b_w P, c_w P, d_w P\} \setminus \{O\}$. Then $S(w)$ is computable from $w$, and by construction $w \in \mathcal W_{S(w)}$.
3. Effectively compute the finite set $\mathcal W_{S(w)}$ and the integer $N_w := |\mathcal W_{S(w)} \cap \ker q|$.
4. Because $G$ is finitely presented, $\ker q$ is computably enumerable. Enumerate $\ker q$ until exactly $N_w$ distinct elements of $\mathcal W_{S(w)}$ have appeared. At that stage, the entire finite set $\mathcal W_{S(w)} \cap \ker q$ is known, so we test whether $w$ belongs to it.

Since $w \in \mathcal W_{S(w)}$, this algorithm decides $w \in \ker q$, contradicting the undecidability (c.e.-completeness) of the word problem of $G$ in `EightManinClassTheorems/EightManinClassTheorems.md`. A fortiori, the set-valued map $S \mapsto \mathcal W_S \cap \ker q$ is not computable. $\blacksquare$

### Why New

This theorem juxtaposes the classical Diophantine geometry of elliptic curves (Weyl equidistribution, Siegel's theorem, and Coates's effective $p$-adic Baker bounds) with the recursion-theoretic structure of a single Manin $R$-class $U_{\mathbb Q}$ on a variety of general type. It reveals a sharp **effectivity dichotomy** between two abelian slices of the same $R$-class: on $i(E^2)$, rational points are Zariski-dense while $S$-integral points are finite and effectively computable; on $j(E^8)$, the $S$-integral points of the marked orbit are likewise finite and effectively computable, yet intersecting them with the Manin class $U_{\mathbb Q}$ yields a finite set whose **cardinality** is a non-computable function of $S$.

### Weakest Step

The effective computability of $\mathcal W_S$ (needed for the non-computability of the *cardinality* $S \mapsto |\mathcal W_S \cap \ker q|$) relies on Coates's effective $p$-adic Baker bound for $S$-integral points on $y^2 = x^3 - 2$ (1970). Note that the finiteness of $\mathcal W_S$ and the non-computability of the *set* $S \mapsto \mathcal W_S \cap \ker q$ require only Siegel's (ineffective) theorem and are completely independent of Baker–Coates bounds.

---

## Theorem 3. Campana's Special Locus, Core Map, and Bogomolov-Sheaf Trapping on $Y$ and $Y_{\mathrm{univ}}$

### Statement

Recall that a smooth projective variety $W/\mathbb C$ is **special** in the sense of Campana if it admits no **Bogomolov sheaf**, i.e., no rank-$1$ coherent subsheaf $\mathcal L \subseteq \Omega^p_W$ with $p \ge 1$ and Iitaka–Kodaira dimension $\kappa(W, \mathcal L) = p$. For a smooth projective variety $X/\mathbb C$, let $\operatorname{Sp}_{\mathrm{alg}}(X)$ denote its **Campana-special locus**, defined as the union of the images $\phi(W)$ over all nonconstant morphisms $\phi \colon W \to X$ from smooth projective special varieties $W/\mathbb C$, and let $\operatorname{Sp}_{\mathrm{Kob}}(X)$ denote the union of all nontrivial equivalence classes of $d_X(x, y) = 0$.

**(A) Special components and trapping on $Y$.** Let $Y/\mathbb Q$ and $Z = \pi^{-1}(p) \subset Y$ be as in Theorem 1(A) (`EightManinClassTheorems/EightManinClassTheorems.md`). Then:
1. $Y_{\mathbb C}$ is of general type, hence not Campana-special, and its Campana core map is $c_{Y_{\mathbb C}} = \mathrm{id}_{Y_{\mathbb C}}$.
2. Every irreducible component $Z_s$ ($s \in S$) of $Z_{\mathbb C}$ is birational to $\mathbb P^1_{\mathbb C} \times E_{\mathbb C}^{10}$ and admits a smooth projective **Campana-special** resolution $\widetilde{Z}_s \to Z_s$; in particular, $Z_{\mathbb C} \subseteq \operatorname{Sp}_{\mathrm{alg}}(Y_{\mathbb C})$.
3. Let $W/\mathbb C$ be any smooth projective variety that is either (i) rationally chain connected, or (ii) an abelian variety (or, more generally, admits a Zariski-dense entire holomorphic curve through a preimage of $Z(\mathbb C)$). Then every morphism $\phi \colon W \to Y_{\mathbb C}$ whose image meets $Z(\mathbb C)$ satisfies $\phi(W) \subseteq Z_{\mathbb C}$.

**(B) Unconditional coincidence of all special loci on $Y_{\mathrm{univ}}$.** Let $Y_{\mathrm{univ}}/\mathbb Q$ and $Z_{\mathrm{univ}} = \pi^{-1}(p_*) \subset Y_{\mathrm{univ}}$ be as in Theorem 1(B) (`UniversalManinREquivalence/UniversalRChains.md` with $g(C) \ge 2$). Then:
1. $Y_{\mathrm{univ},\mathbb C}$ is of general type with Campana core map $c_{Y_{\mathrm{univ},\mathbb C}} = \mathrm{id}_{Y_{\mathrm{univ},\mathbb C}}$.
2. For **every** smooth projective Campana-special variety $W/\mathbb C$, every nonconstant morphism $\phi \colon W \to Y_{\mathrm{univ},\mathbb C}$ satisfies $\phi(W) \subseteq Z_{\mathrm{univ},\mathbb C}$.
3. The Campana-special locus, Brody entire locus, and Kobayashi degeneracy locus of $Y_{\mathrm{univ},\mathbb C}$ coincide unconditionally and equal $Z_{\mathrm{univ},\mathbb C}$:
   $$\operatorname{Sp}_{\mathrm{alg}}(Y_{\mathrm{univ},\mathbb C}) = \operatorname{Sp}_{\mathrm{ent}}(Y_{\mathrm{univ},\mathbb C}) = \operatorname{Sp}_{\mathrm{Kob}}(Y_{\mathrm{univ},\mathbb C}) = Z_{\mathrm{univ},\mathbb C} \subsetneq Y_{\mathrm{univ},\mathbb C},$$
   and the rational-point locus $Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$ is contained in this common special locus while carrying (in the unconditional counter-machine variant of Section 4, or in the degree-$4$ variant if $\mathbb Z$ is Diophantine in $\mathbb Q$) a universal c.e. Manin $R$-equivalence relation.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: canonical polarization of $Y$, structure of $Z$ as a union of $\mathbb P^1$-bundle images over $B = E^{10}$, De Bondt's theorem).
- `UniversalManinREquivalence/UniversalRChains.md` (Sections 2–4: canonical polarization of $Y_{\mathrm{univ}}$, projection $\pi \colon Y_{\mathrm{univ}} \to C^N$, closed immersion off $p_*$, rational points $Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$).
- F. Campana (2004), *Orbifolds, special varieties and classification theory*, Ann. Inst. Fourier 54, 499–630 (Definitions and properties of Bogomolov sheaves, special varieties, birational invariance of specialness, core map Theorem 3.3); F. Campana (2011), *Orbifoldes géométriques spéciales et classification biméromorphe des variétés kählériennes compactes*, J. Inst. Math. Jussieu 10, 809–934.
- Theorem 1 of this chapter (entire-curve trapping on $Y$ and exact entire/Kobayashi loci of $Y_{\mathrm{univ}}$).

### Proof

#### Proof of Part (A)

**Step 1.** Since $K_Y$ is ample, $\kappa(Y_{\mathbb C}) = \dim Y_{\mathbb C} > 0$, so $K_{Y_{\mathbb C}} = \Omega^{\dim Y}_{Y_{\mathbb C}}$ is a Bogomolov sheaf on $Y_{\mathbb C}$. Hence $Y_{\mathbb C}$ is not special, and by uniqueness of Campana's core map (Campana 2004, Theorem 3.3), $c_{Y_{\mathbb C}} = \mathrm{id}_{Y_{\mathbb C}}$.

**Step 2.** By the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, $Z$ is the reduced union of the proper images $Z_s$ ($s \in S$) of the $\mathbb P^1$-bundles $\widetilde{Z}_s := \mathbb P_B(L^\vee \oplus s^* L^\vee) \to B$, where $B = E^{10}$ is an abelian variety. Off the vertex locus $B$, the morphism $\widetilde{Z}_s \to Z_s$ is an isomorphism (by the private-block decoding), so $\widetilde{Z}_s \to Z_s$ is a smooth projective resolution of $Z_s$. Moreover, being a Zariski-locally trivial $\mathbb P^1$-bundle over $B$, $\widetilde{Z}_s$ is birational to $\mathbb P^1 \times B$.

We prove directly that $P_B := \mathbb P^1_{\mathbb C} \times B_{\mathbb C}$ is Campana-special (i.e., admits no Bogomolov sheaf). Let $g = \dim B = 10$. Since $\Omega^1_{B_{\mathbb C}} \cong \mathcal O_{B_{\mathbb C}}^{\oplus g}$ is trivial,
$$\Omega^1_{P_B} \cong \operatorname{pr}_1^* \mathcal O_{\mathbb P^1}(-2) \oplus \mathcal O_{P_B}^{\oplus g},$$
and therefore for every $p \ge 1$,
$$\Omega^p_{P_B} \cong \mathcal O_{P_B}^{\oplus \binom{g}{p}} \oplus \operatorname{pr}_1^* \mathcal O_{\mathbb P^1}(-2)^{\oplus \binom{g}{p-1}}.$$
Let $\mathcal L \subseteq \Omega^p_{P_B}$ be any rank-$1$ coherent subsheaf ($p \ge 1$). Replacing $\mathcal L$ by its saturation (double dual) inside the locally free sheaf $\Omega^p_{P_B}$ can only increase its space of sections and makes $\mathcal L$ a line bundle on $P_B$. Because $H^1(\mathbb P^1_{\mathbb C}, \mathcal O) = 0$, the seesaw theorem gives $\operatorname{Pic}(P_B) \cong \operatorname{Pic}(\mathbb P^1_{\mathbb C}) \times \operatorname{Pic}(B_{\mathbb C})$, so $\mathcal L \cong \operatorname{pr}_1^* \mathcal O_{\mathbb P^1}(k) \otimes \operatorname{pr}_2^* M$ for some $k \in \mathbb Z$ and $M \in \operatorname{Pic}(B_{\mathbb C})$.

Projecting the nonzero inclusion $\mathcal L \hookrightarrow \Omega^p_{P_B}$ onto a summand with nonzero image yields a nonzero morphism
$$\operatorname{pr}_1^* \mathcal O_{\mathbb P^1}(k) \otimes \operatorname{pr}_2^* M \longrightarrow \operatorname{pr}_1^* \mathcal O_{\mathbb P^1}(e)$$
with $e \in \{0, -2\}$, i.e., a nonzero global section of $\operatorname{pr}_1^* \mathcal O_{\mathbb P^1}(e - k) \otimes \operatorname{pr}_2^* M^\vee$. By the Künneth formula,
$$H^0\bigl(\mathbb P^1_{\mathbb C}, \mathcal O(e - k)\bigr) \neq 0 \quad \text{and} \quad H^0(B_{\mathbb C}, M^\vee) \neq 0.$$
Hence $k \le e \le 0$ and $M^\vee$ is effective on $B_{\mathbb C}$. For any integer $m \ge 1$, Künneth gives
$$H^0(P_B, \mathcal L^{\otimes m}) = H^0\bigl(\mathbb P^1_{\mathbb C}, \mathcal O(mk)\bigr) \otimes H^0(B_{\mathbb C}, M^{\otimes m}).$$
* If $k < 0$, then $H^0(\mathbb P^1_{\mathbb C}, \mathcal O(mk)) = 0$ for all $m \ge 1$, so $\kappa(P_B, \mathcal L) = -\infty$.
* If $k = 0$, then $H^0(\mathbb P^1_{\mathbb C}, \mathcal O(0)) = \mathbb C$. If $M^{\otimes m}$ has a nonzero section for some $m \ge 1$, then since $(M^\vee)^{\otimes m}$ also has a nonzero section, their product is a nonzero global section of $\mathcal O_{B_{\mathbb C}}$, forcing $M^{\otimes m} \cong \mathcal O_{B_{\mathbb C}}$ and $h^0(B_{\mathbb C}, M^{\otimes m}) = 1$. Hence $h^0(P_B, \mathcal L^{\otimes m}) \le 1$ for every $m \ge 1$, so $\kappa(P_B, \mathcal L) \le 0$.

In all cases $\kappa(P_B, \mathcal L) \le 0 < p$, so $P_B = \mathbb P^1_{\mathbb C} \times B_{\mathbb C}$ is Campana-special. Since being special is a birational invariant of smooth projective varieties over $\mathbb C$ (Campana 2004, Corollary 2.28), each smooth resolution $\widetilde{Z}_s$ is Campana-special. Because $\bigcup_{s \in S} Z_s = Z_{\mathbb C}$, every point of $Z_{\mathbb C}$ lies in the image of a nonconstant morphism from a smooth projective special variety, so $Z_{\mathbb C} \subseteq \operatorname{Sp}_{\mathrm{alg}}(Y_{\mathbb C})$.

**Step 3.** Let $W/\mathbb C$ be smooth projective and $\phi \colon W \to Y_{\mathbb C}$ a morphism with $\phi(w_0) \in Z(\mathbb C)$ for some $w_0 \in W(\mathbb C)$.
* In case (i) ($W$ is rationally chain connected): for any $w \in W(\mathbb C)$, there is a finite chain of morphisms $\mathbb P^1_{\mathbb C} \to W$ connecting $w_0$ to $w$. Composing with $\pi \circ \phi \colon W \to D_{\mathbb C}$ gives a chain of rational curves in $D_{\mathbb C}$ starting at $p = \pi(\phi(w_0))$. By De Bondt's theorem (`EightManinClassTheorems/EightManinClassTheorems.md`, Appendix), $D_{\mathbb C}$ contains no nonconstant rational curves through $p$. By induction along the chain, every curve in the chain maps constantly to $p$, so $\pi(\phi(w)) = p$, hence $\phi(w) \in Z(\mathbb C)$.
* In case (ii): if $W$ is an abelian variety $\mathbb C^g / \Lambda$, then choosing $v \in \mathbb C^g$ whose coordinates are $\mathbb Q$-linearly independent with respect to a $\mathbb Z$-basis of $\Lambda$ (or simply a vector outside the countable union of proper rational hyperplanes relative to $\Lambda$) produces an entire curve $\gamma(t) = w_0 + tv \bmod \Lambda$ whose image is Euclidean-dense (hence Zariski-dense) in $W(\mathbb C)$ and passes through $w_0$. More generally, let $\gamma \colon \mathbb C \to W(\mathbb C)$ be any entire curve with $\gamma(0) = w_0$ whose image is Zariski-dense in $W(\mathbb C)$. Then $\pi \circ \phi \circ \gamma \colon \mathbb C \to D(\mathbb C)$ is an entire curve passing through $p = \pi(\phi(w_0))$. By Theorem 1(A)(1), $\pi \circ \phi \circ \gamma$ is constant with value $p$, so $\gamma(\mathbb C) \subseteq (\pi \circ \phi)^{-1}(p)$. Since $(\pi \circ \phi)^{-1}(p)$ is Zariski-closed in $W$ and $\gamma(\mathbb C)$ is Zariski-dense in $W$, we have $(\pi \circ \phi)^{-1}(p) = W$, hence $\phi(W) \subseteq \pi^{-1}(p) = Z_{\mathbb C}$.

#### Proof of Part (B)

**Step 1.** By Section 3 of `UniversalManinREquivalence/UniversalRChains.md`, $K_{Y_{\mathrm{univ}}}$ is ample, so $Y_{\mathrm{univ},\mathbb C}$ is of general type and $c_{Y_{\mathrm{univ},\mathbb C}} = \mathrm{id}_{Y_{\mathrm{univ},\mathbb C}}$.

**Step 2.** Let $W/\mathbb C$ be **any** smooth projective Campana-special variety, and let $\phi \colon W \to Y_{\mathrm{univ},\mathbb C}$ be a nonconstant morphism. For each $k \in \{1, \dots, N\}$, consider the composition
$$\psi_k := \operatorname{pr}_k \circ \pi \circ \phi \colon W \longrightarrow C_{\mathbb C},$$
where $\operatorname{pr}_k \colon B_* = C^N \to C$ is the $k$-th projection. Suppose for contradiction that $\psi_k$ is nonconstant for some $k$. Since $W$ is projective and $C_{\mathbb C}$ is a smooth projective curve, $\psi_k$ is surjective. Because we are in characteristic $0$, the pullback of $1$-forms gives an injective map of sheaves $\psi_k^* \Omega^1_{C_{\mathbb C}} \hookrightarrow \Omega^1_W$. Since $g(C) \ge 2$, the line bundle $\Omega^1_{C_{\mathbb C}} = K_{C_{\mathbb C}}$ is ample on $C_{\mathbb C}$, so $\kappa(C_{\mathbb C}, \Omega^1_{C_{\mathbb C}}) = 1$. Since $\psi_k$ is dominant,
$$\kappa(W, \psi_k^* \Omega^1_{C_{\mathbb C}}) = \kappa(C_{\mathbb C}, \Omega^1_{C_{\mathbb C}}) = 1.$$
Thus $\psi_k^* \Omega^1_{C_{\mathbb C}} \subseteq \Omega^1_W$ is a Bogomolov sheaf on $W$ (with $p = 1$), contradicting that $W$ is Campana-special.

Therefore $\psi_k$ is constant for every $k = 1, \dots, N$, so $\pi \circ \phi \colon W \to B_{*,\mathbb C}$ is constant, say with value $q \in B_*(\mathbb C)$. Since $\phi$ is nonconstant and $\pi$ is a closed immersion over $B_* \setminus \{p_*\}$ (whose fibres have at most one geometric point), we must have $q = p_*$. Hence $\phi(W) \subseteq \pi^{-1}(p_*) = Z_{\mathrm{univ},\mathbb C}$. This proves (B)(2) and shows $\operatorname{Sp}_{\mathrm{alg}}(Y_{\mathrm{univ},\mathbb C}) \subseteq Z_{\mathrm{univ},\mathbb C}$.

**Step 3.** Conversely, every point of $Z_{\mathrm{univ}}(\mathbb C)$ lies either on an elliptic apex $A_L, A_R \cong A$ or on a ruling line $\mathbb P^1 \subset Z_{\mathrm{univ}}$; both $A$ and $\mathbb P^1$ are smooth projective Campana-special varieties ($\Omega^1_A \cong \mathcal O_A$ has $\kappa = 0 < 1$, and $\Omega^1_{\mathbb P^1} \cong \mathcal O(-2)$ has $\kappa = -\infty < 1$). Thus $Z_{\mathrm{univ},\mathbb C} \subseteq \operatorname{Sp}_{\mathrm{alg}}(Y_{\mathrm{univ},\mathbb C})$, giving $\operatorname{Sp}_{\mathrm{alg}}(Y_{\mathrm{univ},\mathbb C}) = Z_{\mathrm{univ},\mathbb C}$. Combining this with Theorem 1(B)(1)–(2) yields
$$\operatorname{Sp}_{\mathrm{alg}}(Y_{\mathrm{univ},\mathbb C}) = \operatorname{Sp}_{\mathrm{ent}}(Y_{\mathrm{univ},\mathbb C}) = \operatorname{Sp}_{\mathrm{Kob}}(Y_{\mathrm{univ},\mathbb C}) = Z_{\mathrm{univ},\mathbb C} \subsetneq Y_{\mathrm{univ},\mathbb C}.$$
Finally, by Section 3 of `UniversalManinREquivalence/UniversalRChains.md`, $B_*(\mathbb Q) = \{p_*\}$ forces $Y_{\mathrm{univ}}(\mathbb Q) = Z_{\mathrm{univ}}(\mathbb Q)$, and Sections 2 and 4 establish the stated universal c.e. $R$-equivalence relation on $Z_{\mathrm{univ}}(\mathbb Q)$. $\blacksquare$

### Why New

Campana's conjecture predicts that for every smooth projective variety $X/\mathbb C$, the algebraic special locus $\operatorname{Sp}_{\mathrm{alg}}(X)$, the Brody entire locus $\operatorname{Sp}_{\mathrm{ent}}(X)$, and the Kobayashi degeneracy locus $\operatorname{Sp}_{\mathrm{Kob}}(X)$ all coincide (and, in Lang–Vojta–Campana arithmetic geometry, govern the non-sporadic rational points). Theorem 3 proves this three-way coincidence **unconditionally** for the canonically polarized universal Manin $R$-equivalence variety $Y_{\mathrm{univ}}$ (with $g(C) \ge 2$), identifying all three loci with the exact exceptional fibre $Z_{\mathrm{univ}}$ that carries the entire rational-point set and its universal c.e. $R$-equivalence relation. On $Y$, it gives a completely self-contained proof that every irreducible component of $Z$ is Campana-special (via $\mathbb P^1 \times E^{10}$) while trapping all rationally chain connected and abelian subvarieties meeting $Z$ inside $Z$.

### Weakest Step

In Part (A)(2), passing from the direct proof that $\mathbb P^1 \times E^{10}$ is special to its birational model $\widetilde{Z}_s$ invokes the birational invariance of Campana's specialness (Campana 2004, Corollary 2.28). In Part (A)(3), we deliberately do *not* claim that an arbitrary Campana-special subvariety of $Y$ meeting $Z$ lies in $Z$, because the existence of a Zariski-dense entire curve through a prescribed point of an arbitrary special variety (such as a K3 surface) is an open conjecture of Campana. By contrast, Part (B)(2) holds unconditionally for *every* Campana-special variety $W$ via a direct 4-line Bogomolov-sheaf pullback to $C$.

---

## Candidates Examined and Killed

| Candidate Theorem / Claim | Why Examined | Reason Killed |
| :--- | :--- | :--- |
| **1. Global Brody/Kobayashi hyperbolicity of $Y$ modulo $Z$** ($\operatorname{Sp}_{\mathrm{ent}}(Y) = Z$) | Tempting analogue of Theorem 1(B) for the simply connected variety $Y$ of `EightManinClassTheorems/EightManinClassTheorems.md`. | **False / Blocked:** The base $D \subset \mathbb P^{r-1}$ is a Fermat hypersurface of dimension $N \ge 7$, which contains high-dimensional linear subspaces (hence lines and entire curves) away from $p$. Thus $D$ is not Brody hyperbolic, and entire curves in $Y \setminus Z$ cannot be ruled out by projecting to $D$. Only *local isolation* of $Z$ holds on $Y$; global hyperbolicity modulo the special fibre requires $Y_{\mathrm{univ}}$ with $g(C) \ge 2$. |
| **2. Every irreducible component of $Z_{\mathrm{univ}}$ is Campana-special** | Tempting analogue of Theorem 3(A)(2) for `UniversalManinREquivalence/UniversalRChains.md`. | **False:** The equator $W = (W_D)_{\mathrm{red}} \sqcup (T \times A^2) \sqcup \cdots$ contains the Harpaz–Skorobogatov surface $T$ and the witness scheme $W_D$, whose irreducible components need not be special. A $\mathbb P^1$-bundle over a non-special base is never special (pulling back a Bogomolov sheaf from the base yields one on the total space). What holds is that every *point* of $Z_{\mathrm{univ}}$ lies on a special curve ($\mathbb P^1$ or $A$), so $\operatorname{Sp}_{\mathrm{alg}}(Y_{\mathrm{univ}}) = Z_{\mathrm{univ}}$. |
| **3. Every Campana-special subvariety of $Y$ meeting $Z$ is contained in $Z$** | Tempting unification of Theorem 3(A)(3) with Theorem 3(B)(2). | **Blocked by an open conjecture:** Trapping subvarieties of $Y$ via $\pi \colon Y \to D$ uses either De Bondt's theorem (rational curves through $p$) or Theorem 1(A)(1) (entire curves through $p$). Extending this to arbitrary Campana-special varieties (e.g., K3 surfaces) would require Campana's open conjecture that every special variety has a Zariski-dense entire curve through any given point. |
| **4. Finiteness of $(E^\circ)^8(\mathbb Z_S) \cap \{A_w b : w \in F_r\}$ on the word-problem slice** | Natural first attempt at formulating $S$-integrality on $j \colon E^8 \hookrightarrow Y$. | **Trivial / Vacuous:** Since $A_w b = ((a_w P, c_w P), (b_w P, d_w P), (P, O), (O, P))$ always has $O$ in coordinates $6$ and $7$ (and for $w = 1$, also in coordinates $2$ and $3$), $(E^\circ)^8(\mathbb Z_S) \cap \{A_w b\}$ is trivially empty for every $S$. The correct nontrivial locus is $\mathcal W_S$, requiring $\{a_w P, b_w P, c_w P, d_w P\} \subseteq E^\circ(\mathbb Z_S) \cup \{O\}$. |
| **5. Proving Zariski-density of $\{(mP, m^2 P)\}$ in $E^2$ via $\operatorname{End}(E) = \mathbb Z$** | Quick algebraic proof via Faltings' theorem on curves in $E^2$. | **Flawed hypothesis:** The elliptic curve $E \colon y^2 = x^3 - 2$ has $j(E) = 0$, hence complex multiplication by $\mathbb Z[\zeta_3] \neq \mathbb Z$. Replaced by a 5-line elementary proof via Weyl's equidistribution theorem on $E(\mathbb R)^2 \cong \mathbb T^2$, which avoids both CM bookkeeping and Faltings' theorem while proving the stronger conclusion of Euclidean density. |
