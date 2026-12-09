# Ungraded Gorenstein $\mathrm{TI}$-Completeness, Semilocal and Integer Rank-2 Matrix Completion, and Low-Degree Incidence Gadgets at the $(3,4)$ Wall

This note establishes three groups of results at the frontier of algebraic decidability, tensor isomorphism, and incidence geometry:

1. **Ungraded Unmarked Socle-Degree-3 Gorenstein Algebra $\mathrm{TI}$-Completeness in All Characteristics:** We prove a general graded–ungraded isomorphism rigidity lemma for standard-graded Artinian local algebras and combine it with Nagata idealization of radical-cube-zero padded algebras to drop the grading hypothesis completely: unmarked, **ungraded** $K$-algebra isomorphism for finite-dimensional commutative (split) local Gorenstein $K$-algebras of Loewy length $4$ (and of arbitrary Loewy length) is polynomial-time equivalent to $\mathrm{TI}$ over **every** field $K$ (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$), and $\mathrm{TI}$-complete over every fixed finite field $\mathbb{F}_q$.
2. **Rank-2 Partial Matrix Completion over Semilocal Rings with Finite Residue Fields ($\ge 9$) and $\mathrm{NP}$-Hardness of $\mathrm{MC}_2(\mathbb{Z})$:**
   - By de-sharing masked variables per gate and lifting via the Chinese Remainder Theorem, we extend the uniform polynomial-time equivalence $\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{MC}_2(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$ from local rings with infinite residue fields to **every** commutative semilocal ring $R$ whose residue fields all have cardinality $\ge 9$ (including $\mathbb{F}_q$ and $\mathbb{F}_q[[t]]$ for all $q \ge 9$, $\mathbb{Z}_p$ and $\mathbb{Z}_{(p)}$ for all primes $p \ge 11$, and finite products thereof, in all characteristics).
   - Over $\mathbb{Z}$ (and $\mathbb{Z}[t_1, \dots, t_m]$), where the unit-masking mechanism fails, we prove that constant-target divisibility $(x - y) \mid m$ is definable in $\mathrm{MC}_2(\mathbb{Z})$ in two dot products, cut out $\{0, 1, 2\} \subset \mathbb{Z}$ by three divisibility constraints, and obtain a linear-time reduction $\mathrm{3COL} \le_{\mathrm{m}} \mathrm{MC}_2(\mathbb{Z}) \le_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(\mathbb{Z})$, establishing $\mathrm{NP}$-hardness of both problems while isolating the exact variable-unpacking obstruction separating $\mathrm{MC}_2(\mathbb{Z})$ from $\mathrm{H10}(\mathbb{Z})$.
3. **Low-Degree Incidence Gadgets and the Local Point-Splitting Obstruction at $(3,4)$:** We introduce three characteristic-free projective gadgets—the self-dual **3-Point Pappus–Steiner Relay** (internal $(\Delta, \lambda) = (3, 3)$, added port degrees $(+1, +2, +2, +1)$), the **2-Step Anchored Relay** (internal $(\Delta, \lambda) = (3, 4)$), and the **4-Point Desargues–Pappus Collinearity Gadget** $\mathcal{D}_4^{**}$ (internal $(\Delta, \lambda) = (4, 3)$, anchor degrees $(4, 2, 2, 2)$, strictly reducing the total anchor degree from $12$ to $10$)—and prove a sharp **local point-splitting obstruction** showing why local degree-4 splitting cannot reduce $(4, 4)$ to $(3, 4)$ without violating faithfulness.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (proved here modulo explicitly named published theorems or companion-paper results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Ungraded Unmarked Socle-Degree-3 Gorenstein Algebra $\mathrm{TI}$-Completeness in All Characteristics

Throughout this section, $K$ is an **arbitrary field** (of any characteristic, including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$). A finite-dimensional commutative unital $K$-algebra $R$ is **local** if it has a unique maximal ideal $\mathfrak{m}$, **split local** if $R / \mathfrak{m} \cong K$, of **Loewy length** $d + 1$ if $\mathfrak{m}^d \neq 0 = \mathfrak{m}^{d+1}$, and **Gorenstein** (equivalently, self-injective / symmetric Frobenius / Poincaré duality) if $\dim_K \operatorname{Ann}_R(\mathfrak{m}) = 1$. It is **standard-graded** if $R = \bigoplus_{i=0}^d R_i$ with $R_0 = K$ and $R_i = R_1^i$ for all $1 \le i \le d$.

### Lemma 1.1 (Graded–Ungraded Isomorphism Rigidity for Standard-Graded Artinian Local Algebras) [`PROVED`]
Let $K$ be an arbitrary field, and let $R = \bigoplus_{i=0}^d R_i$ and $S = \bigoplus_{i=0}^{d'} S_i$ be finite-dimensional standard-graded commutative split local $K$-algebras. Then $R \cong S$ as **ungraded** $K$-algebras if and only if $R \cong S$ as **graded** $K$-algebras.

**Proof.**
The reverse implication is trivial. Conversely, let $\varphi \colon R \xrightarrow{\sim} S$ be any ungraded $K$-algebra isomorphism. Since $R$ and $S$ are local with unique maximal ideals $\mathfrak{m}_R = \bigoplus_{i \ge 1} R_i$ and $\mathfrak{m}_S = \bigoplus_{i \ge 1} S_i$ (the sets of all non-units), $\varphi(\mathfrak{m}_R) = \mathfrak{m}_S$, and therefore $\varphi(\mathfrak{m}_R^j) = \mathfrak{m}_S^j$ for every $j \ge 0$. Hence $\varphi$ induces a graded $K$-algebra isomorphism on associated graded algebras:
$$\operatorname{gr}(\varphi) \colon \operatorname{gr}_{\mathfrak{m}_R}(R) = \bigoplus_{j \ge 0} \mathfrak{m}_R^j / \mathfrak{m}_R^{j+1} \xrightarrow{\;\sim\;} \bigoplus_{j \ge 0} \mathfrak{m}_S^j / \mathfrak{m}_S^{j+1} = \operatorname{gr}_{\mathfrak{m}_S}(S).$$
Because $R$ is standard-graded ($R_i = R_1^i$), we have $\mathfrak{m}_R^j = \bigoplus_{i \ge j} R_i$ for every $j \ge 0$. Thus the canonical inclusions $R_j \hookrightarrow \mathfrak{m}_R^j \twoheadrightarrow \mathfrak{m}_R^j / \mathfrak{m}_R^{j+1}$ assemble into a canonical graded $K$-algebra isomorphism $\iota_R \colon R \xrightarrow{\sim} \operatorname{gr}_{\mathfrak{m}_R}(R)$, and symmetrically $\iota_S \colon S \xrightarrow{\sim} \operatorname{gr}_{\mathfrak{m}_S}(S)$. The composition $\iota_S^{-1} \circ \operatorname{gr}(\varphi) \circ \iota_R \colon R \xrightarrow{\sim} S$ is a graded $K$-algebra isomorphism. $\blacksquare$

### Theorem 1.2 (Ungraded Unmarked Commutative Local Gorenstein Algebra $\mathrm{TI}$-Completeness) [`PROVED`]
Let $K$ be an **arbitrary** field (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$).
1. There is a polynomial-time construction assigning to every concise bilinear map $B \colon U \times V \to W$ ($\dim U = a \ge 1$, $\dim V = b \ge 1$, $\dim W = c \ge 1$) a finite-dimensional commutative split local Gorenstein $K$-algebra $G(B)$ of Loewy length $4$ ($\mathfrak{m}^3 \neq 0 = \mathfrak{m}^4$, $\dim_K \operatorname{Ann}_{G(B)}(\mathfrak{m}) = 1$) and dimension $O((a+b)^2 + c)$ such that for any two concise bilinear maps $B_1, B_2 \colon U \times V \to W$ of the same dimensions $(a, b, c)$:
   $$B_1 \cong_{\mathrm{TI}} B_2 \iff G(B_1) \cong_{\mathrm{Alg}} G(B_2)$$
   (unmarked, **ungraded** $K$-algebra isomorphism).
2. Conversely, unmarked, ungraded $K$-algebra isomorphism of arbitrary finite-dimensional unital associative $K$-algebras (in particular, of all finite-dimensional commutative local Gorenstein $K$-algebras, whether of Loewy length $4$ or arbitrary Loewy length, and without any grading or splitness assumption) reduces in polynomial time to $\mathrm{TI}$ over $K$.
3. Over any fixed finite field $\mathbb{F}_q$ (including $\mathbb{F}_2$), unmarked, **ungraded** isomorphism of finite-dimensional commutative (split) local Gorenstein algebras of Loewy length $4$—and of all finite-dimensional commutative local Gorenstein algebras—is **$\mathrm{TI}$-complete**.
4. On this same Gorenstein family, **Morita equivalence** and **derived Morita equivalence** coincide with ungraded $K$-algebra isomorphism and are therefore $\mathrm{TI}$-complete over every fixed $\mathbb{F}_q$ (including $\mathbb{F}_2$).

**Proof.**
**(1) Construction and verification in all characteristics:**
Choose auxiliary $K$-vector spaces $E$ of dimension $e = a + b + 1 \ge 3$ and $F$ of dimension $f = 2(a + b + 1) \ge 6$. Set
$$U' = U \oplus E, \qquad V' = V \oplus F, \qquad W' = W \oplus (U \otimes F) \oplus (E \otimes V) \oplus (E \otimes F),$$
and define $B' \colon U' \times V' \to W'$ by
$$B'\bigl((u, e_0),\, (v, f_0)\bigr) = \bigl(B(u, v),\, u \otimes f_0,\, e_0 \otimes v,\, e_0 \otimes f_0\bigr).$$
Because $B$ is concise (hence surjective onto $W$), the linearization $\beta' \colon U' \otimes V' \to W'$ is surjective with $\ker \beta' = \ker \beta \subseteq U \otimes V$.

Form the commutative split local algebra $A(B) = K \cdot 1 \oplus X \oplus Y$ with $X = U' \oplus V'$, $Y = W'$, maximal ideal $J_A = X \oplus Y$, $J_A \cdot Y = 0$, $U' \cdot U' = V' \cdot V' = 0$, and $u' \cdot v' = v' \cdot u' = B'(u', v')$. Since $J_A^3 = 0$, $A(B)$ is commutative and associative in every characteristic.

*Claim A (Totally annihilating subspaces of $X$, including $\operatorname{char}(K) = 2$):* Every subspace $M \subseteq X$ with $M \cdot M = 0$ satisfies $M \subseteq U'$, or $M \subseteq V'$, or $\dim M \le a + b$.

*Proof of Claim A:* Write each $x \in M$ as $x = (u(x), e(x), v(x), f(x))$ with $u'(x) = (u(x), e(x))$ and $v'(x) = (v(x), f(x))$. Projecting $x \cdot y = 0$ onto $E \otimes V'$ and $U' \otimes F$ yields, for all $x, y \in M$:
$$(\dagger)\quad e(x) \otimes v'(y) + e(y) \otimes v'(x) = 0, \qquad (\ddagger)\quad u'(x) \otimes f(y) + u'(y) \otimes f(x) = 0.$$
- If there exists $x \in M$ with $e(x) \neq 0$ and $v'(x) \neq 0$: pick $\alpha \in E^*$ with $\alpha(e(x)) = 1$. Applying $\alpha \otimes \mathrm{id}_{V'}$ to $(\dagger)$ gives $v'(y) = -\alpha(e(y)) v'(x) =: t(y) v'(x)$ for all $y \in M$. Substituting back into $(\dagger)$ yields $(t(y) e(x) + e(y)) \otimes v'(x) = 0$; since $v'(x) \neq 0$, this forces $e(y) = -t(y) e(x)$ for all $y \in M$ (note that in $\operatorname{char}(K) \neq 2$, taking $y = x$ already forces $2 e(x) \otimes v'(x) = 0$, making this case vacuous; in $\operatorname{char}(K) = 2$, $x^2 = 0$ holds automatically, yet $e(y) = t(y) e(x)$ and $v'(y) = t(y) v'(x)$ still hold for all $y \in M$!). Thus $y \mapsto (e(y), v'(y))$ has image dimension $\le 1$ and kernel in $U$, so $\dim M \le a + 1 \le a + b$.
- Otherwise, for every $x \in M$, either $e(x) = 0$ or $v'(x) = 0$. Since no vector space over any field (including $\mathbb{F}_2$) is a union of two proper subspaces, either $v'(M) = 0$ (so $M \subseteq U'$) or $e(M) = 0$.
- When $e(M) = 0$, the identical dichotomy applied to $(\ddagger)$ gives either $\dim M \le b + 1 \le a + b$, or $u'(M) = 0$ (so $M \subseteq V'$), or $f(M) = 0$ (so $M \subseteq U \oplus V$ and $\dim M \le a + b$).

This proves Claim A. In particular, $U'$ (dimension $2a + b + 1$) and $V'$ (dimension $2a + 3b + 2$) are the unique maximal totally annihilating subspaces of $X$ of dimension $> a + b$, distinguished by their dimensions.

Now form the **Nagata idealization** $G(B) := A(B) \ltimes A(B)^* = K \cdot 1 \oplus (X \oplus Y^*) \oplus (Y \oplus X^*) \oplus K\omega$, where $\omega = 1^* \in A(B)^*$ and $(r, \psi)(r', \psi') = (rr',\, r \cdot \psi' + r' \cdot \psi)$ with $(r \cdot \psi')(s) = \psi'(rs)$. Equip $G(B)$ with the grading $G_0 = K$, $G_1 = X \oplus Y^*$, $G_2 = Y \oplus X^*$, $G_3 = K\omega$:
- For every nonzero $x = (u', v') \in X$: if $u' \neq 0$ then $\dim(x \cdot F) = f$, and if $v' \neq 0$ then $\dim(x \cdot E) = e$. Hence $\operatorname{Ann}_X(X) = 0$, so $X \cdot Y^* = X^*$. Since $X^2 = Y$, we have $G_1^2 = Y \oplus X^* = G_2$.
- The pairing $G_1 \times G_2 \to G_3 = K\omega$, $((x, \phi), (y, \psi)) \mapsto (\psi(x) + \phi(y))\omega$, is nondegenerate, so $G_1 G_2 = G_3$ and $G_1^3 = G_3$, while $G_2^2 = G_1 G_3 = 0$. Thus $G(B)$ is a **standard-graded** commutative split local $K$-algebra with maximal ideal $\mathfrak{m} = G_1 \oplus G_2 \oplus G_3$ and Loewy length $4$ ($\mathfrak{m}^3 = K\omega \neq 0 = \mathfrak{m}^4$).
- If $g = g_1 + g_2 + g_3 \in \operatorname{Ann}_{G(B)}(\mathfrak{m})$, then $g_1 \cdot G_1 = 0$ in $G_2$ implies $g_1 \cdot G_2 = g_1 \cdot G_1^2 = 0$ in $G_3$, forcing $g_1 = 0$ by nondegeneracy of $G_1 \times G_2 \to G_3$; then $g_2 \cdot G_1 = 0$ forces $g_2 = 0$. Hence $\operatorname{Ann}_{G(B)}(\mathfrak{m}) = K\omega$ is $1$-dimensional, so $G(B)$ is Gorenstein.

*Claim B:* $Y^*$ is the unique subspace $L \subseteq G_1 = X \oplus Y^*$ of dimension $\ge \dim Y^*$ satisfying $L^2 = 0$ in $G_2$.

*Proof of Claim B:* Let $M = \pi_X(L) \subseteq X$ and $L_0 = L \cap Y^*$, so $\dim L = \dim L_0 + \dim M$. Vanishing of $L^2$ gives $M \cdot M = 0$ in $Y$ and $L_0 \subseteq (M \cdot X)^\perp \subseteq Y^*$, so $\dim L_0 \le \dim Y^* - \dim(M \cdot X)$. If $M \neq 0$ with $k = \dim M \ge 1$, then by Claim A:
- if $M \subseteq U'$, $\dim(M \cdot F) = kf$ gives $\dim L \le \dim Y^* - k(f - 1) < \dim Y^*$;
- if $M \subseteq V'$, $\dim(M \cdot E) = ke$ gives $\dim L \le \dim Y^* - k(e - 1) < \dim Y^*$;
- otherwise $\dim M \le a + b$, while any nonzero $x_0 \in M$ has $\dim(x_0 \cdot X) \ge \min(e, f) = a + b + 1$, giving $\dim L \le \dim Y^* - 1 < \dim Y^*$.

Hence $\dim L \ge \dim Y^*$ forces $M = 0$, i.e., $L = Y^*$.

Now suppose $\varphi \colon G(B_1) \xrightarrow{\sim} G(B_2)$ is **any unmarked, ungraded** $K$-algebra isomorphism. By Lemma 1.1, $\varphi$ induces a **graded** $K$-algebra isomorphism $\bar{\varphi} \colon G(B_1) \xrightarrow{\sim} G(B_2)$. By Claim B, $\bar{\varphi}_1(Y_1^*) = Y_2^*$, hence $\bar{\varphi}_2(X_1^*) = \bar{\varphi}_2(G(B_1)_1 \cdot Y_1^*) = G(B_2)_1 \cdot Y_2^* = X_2^*$. Passing to the quotients $X_i = G(B_i)_1 / Y_i^*$ and $Y_i = G(B_i)_2 / X_i^*$ yields an isomorphism $A(B_1) \xrightarrow{\sim} A(B_2)$. By Claim A, this isomorphism preserves $U'$ and $V'$, hence transports $\ker \beta'_1 = \ker \beta_1 \subseteq U \otimes V$ to $\ker \beta'_2 = \ker \beta_2 \subseteq U \otimes V$. Restricting to minimal left and right supports of $\ker \beta_i$ and extending to $U$ and $V$ yields $B_1 \cong_{\mathrm{TI}} B_2$. The converse $B_1 \cong_{\mathrm{TI}} B_2 \implies G(B_1) \cong_{\mathrm{Alg}} G(B_2)$ is functorial.

**(2) Reverse reduction:** Let $R, S$ be arbitrary finite-dimensional unital associative $K$-algebras. If $(f, g, h)$ is a triple of $K$-linear isomorphisms $R \to S$ with $f(x) g(y) = h(xy)$ for all $x, y \in R$, then $u := f(1)$ and $v := g(1)$ are units in $S$ (left multiplication by $u$ is $h \circ g^{-1}$ and right multiplication by $v$ is $h \circ f^{-1}$, both bijective), and $\sigma(x) := u^{-1} h(x) v^{-1}$ satisfies
$$\sigma(x)\sigma(y) = u^{-1} h(x) v^{-1} u^{-1} h(y) v^{-1} = u^{-1} f(x) g(1) v^{-1} u^{-1} f(1) g(y) v^{-1} = u^{-1} f(x) g(y) v^{-1} = u^{-1} h(xy) v^{-1} = \sigma(xy)$$
and $\sigma(1) = u^{-1} f(1) g(1) v^{-1} = 1$, so $\sigma \colon R \xrightarrow{\sim} S$ is a ungraded unital $K$-algebra isomorphism. Thus ungraded isomorphism reduces in polynomial time to $\mathrm{TI}$ on multiplication tensors.

**(3)** Over fixed $\mathbb{F}_q$, non-concise input tensors are compressed to concise supports in polynomial time by computing flattening ranks before applying (1); combining with (2) gives $\mathrm{TI}$-completeness.

**(4)** Over any commutative local ring $R$, every finitely generated projective module is free (so Morita equivalence implies ring isomorphism, and $K$-linear Morita equivalence implies $K$-algebra isomorphism), and by Rickard's theorem, derived Morita equivalence preserves $HH^0(R) = Z(R) = R$ as a $K$-algebra. $\blacksquare$

---

## 2. Semilocal Rank-2 Matrix Completion ($\ge 9$) and $\mathrm{NP}$-Hardness of $\mathrm{MC}_2(\mathbb{Z})$

For a commutative unital ring $R$ and a finite tuple $\mathbf{c}$ in $R$, recall that $\mathrm{MC}_2(R; \mathbf{c})$ asks, given a finite bipartite graph $G = (I, J, E)$ and edge labels $c_{ij} \in \mathbb{Z}[\mathbf{c}]$, whether there exist $u_i, v_j \in R^2$ with $u_i \cdot v_j = c_{ij}$ for all $(i, j) \in E$. Likewise, $\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c})$ asks, given a finite simple graph $(V, E)$ and edge labels $d_{ij} \in \mathbb{Z}[\mathbf{c}]$, whether there exist $P_i \in R^4$ with $Q_{(2,2)}(P_i - P_j) = d_{ij}$ for all $\{i, j\} \in E$, where $Q_{(2,2)}(x_1, x_2, y_1, y_2) = x_1 y_1 + x_2 y_2$.

Recall the four characteristic-free rank-2 gadgets over an arbitrary commutative unital ring $R$ (using a normalized frame $e_1 = f_1 = (1, 0)$, $e_2 = f_2 = (0, 1)$, $e_{12} = (1, 1)$, $e_{1,-1} = (1, -1)$ enforced by $e_a \cdot f_b = \delta_{ab}$, and left carriers $L_v = (1, v)$ enforced by $L_v \cdot f_1 = 1$, with fresh auxiliaries per gadget so no pair $(i, j)$ is ever repeated):
- **Copy ($v = w$):** $e_2 \cdot R = 1$, $L_v \cdot R = L_w \cdot R = 0$. (No unit conditions.)
- **Difference-equals-constant ($a - b = c$):** $e_2 \cdot R = 1$, $L_b \cdot R = 0$, $L_a \cdot R = c$. (No unit conditions.)
- **Product ($x = yz$):** $e_1 \cdot R_1 = 0$, $L_x \cdot R_1 = U \cdot R_1 = 1$; $L'_y \cdot f_2 = 1$, $e_{12} \cdot R_s = 0$, $L_y \cdot R_s = 1$, $L'_y \cdot R_s = -1$; $e_2 \cdot R_2 = 0$, $L'_y \cdot R_2 = U \cdot R_2 = 1$; $e_2 \cdot R_z = 1$, $L_z \cdot R_z = U \cdot R_z = 0$. Forces $x = yz$; satisfiable whenever $x = yz$ and $x, y, 1 - y \in R^\times$.
- **Sum ($x + y = z$):** first three lines of Product (fixing $U = (y, x)$) together with $L_{z-1} \cdot f_1 = 1$, $e_2 \cdot R_t = 1$, $L_z \cdot R_t = 0$, $L_{z-1} \cdot R_t = -1$, $e_{1,-1} \cdot R_z^* = 0$, $L_{z-1} \cdot R_z^* = U \cdot R_z^* = 1$. Forces $x + y = z$; satisfiable whenever $x + y = z$ and $x, y, 1 - y, z \in R^\times$.

Crucially, in the Sum gadget $x + y = z$, neither $1 - x$ nor $1 - z$ is required to be a unit—only $x, y, 1 - y, z \in R^\times$.

### Theorem 2.1 (Semilocal Rank-2 Matrix Completion and $(2,2)$-Distance Universality at Residue Size $\ge 9$) [`PROVED`]
Let $R$ be an **arbitrary commutative semilocal ring** (having finitely many maximal ideals $\mathfrak{m}_1, \dots, \mathfrak{m}_s$) such that $|R/\mathfrak{m}_r| \ge 9$ for every $r \in \{1, \dots, s\}$ (of any characteristic, including $\operatorname{char}(R) = 2$), and let $\mathbf{c}$ be any finite tuple of constants in $R$. Then there are uniform, $R$-independent polynomial-time many-one reductions
$$\mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{MC}_2(R; \mathbf{c}) \equiv_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c}).$$

**Proof.**
Since $\mathrm{MC}_2(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$ holds uniformly over every commutative unital ring $R$ (via the split hyperbolic embedding $P_i = (u_i, 0)$, $Q_j = (0, v_j)$), it suffices to construct a uniform polynomial-time reduction $\mathrm{H10}(R; \mathbf{c}) \le_{\mathrm{m}} \mathrm{MC}_2(R; \mathbf{c})$.

Given a finite polynomial system $F$ over $\mathbb{Z}[\mathbf{c}]$, rewrite $F$ in polynomial time into an equivalent gate system $G$ in unknowns $x_1, \dots, x_N$ with constant gates $x_i = c$, addition gates $x_i + x_j = x_k$, and multiplication gates $x_i x_j = x_k$. **De-share** variables across arithmetic gates: if $x_i$ occurs in $d_i \ge 1$ slots of addition/multiplication gates (if $d_i = 0$, set $d_i = 1$), introduce $d_i$ dedicated masked pairs $(a_{i,t}, b_{i,t})$ ($1 \le t \le d_i$), intended to satisfy $a_{i,t} - b_{i,t} = x_i$. Build the $\mathrm{MC}_2$ instance $M_F^*$ using the frame above and:
1. **Constant gates ($x_i = c$):** apply Difference-equals-constant to enforce $a_{i,1} - b_{i,1} = c$.
2. **Copy-difference chains ($1 \le t < d_i$):** introduce a fresh mask $\tau_{i,t}$ and running sums $s_1, s_2, s_3, s_4$, and apply Sum (with the **running sum** in the $x$- or $z$-slot and the **operand** in the $y$-slot!) and Copy to enforce:
   $$s_1 = \tau_{i,t} + a_{i,t},\quad s_2 + b_{i,t} = s_1,\quad s_3 + a_{i,t+1} = s_2,\quad s_4 = s_3 + b_{i,t+1},\quad s_4 = \tau_{i,t}.$$
3. **Addition gates $g$** (using dedicated pairs $(a_1, b_1), (a_2, b_2), (a_3, b_3)$): introduce a fresh mask $\tau_g$ and running sums $s_1, \dots, s_6$, and apply Sum (operand in the $y$-slot!) and Copy to enforce:
   $$s_1 = \tau_g + a_1,\quad s_2 + b_1 = s_1,\quad s_3 = s_2 + a_2,\quad s_4 + b_2 = s_3,\quad s_5 + a_3 = s_4,\quad s_6 = s_5 + b_3,\quad s_6 = \tau_g.$$
4. **Multiplication gates $g$** (using dedicated pairs $(a_1, b_1), (a_2, b_2), (a_3, b_3)$): introduce fresh products $p_1, p_2, p_3, p_4$, a fresh mask $\tau_g$, and running sums $s_1, \dots, s_6$. Apply Product (with $a_1, b_1$ in the $y$-slot and $a_2, b_2$ in the $z$-slot), Sum (with $p_r, a_3, b_3$ in the $y$-slot), and Copy to enforce:
   $$p_1 = a_1 a_2,\quad p_2 = a_1 b_2,\quad p_3 = b_1 a_2,\quad p_4 = b_1 b_2,$$
   $$s_1 = \tau_g + p_1,\quad s_2 + p_2 = s_1,\quad s_3 + p_3 = s_2,\quad s_4 = s_3 + p_4,\quad s_5 + a_3 = s_4,\quad s_6 = s_5 + b_3,\quad s_6 = \tau_g.$$

**Soundness:** Identical to the local case: cancelling $\tau_{i,t}$ in each copy-difference chain forces $a_{i,t} - b_{i,t} = a_{i,t+1} - b_{i,t+1} =: x_i$, and cancelling $\tau_g$ in each addition and multiplication gate forces $x_i + x_j = x_k$ and $x_i x_j = x_k$.

**Completeness:** Suppose $G$ has a solution $\xi = (\xi_1, \dots, \xi_N) \in R^N$. Because $R$ is semilocal with maximal ideals $\mathfrak{m}_1, \dots, \mathfrak{m}_s$, an element $u \in R$ lies in $R^\times$ if and only if $u \bmod \mathfrak{m}_r \neq 0$ in $k_r := R/\mathfrak{m}_r$ for every $r = 1, \dots, s$. By the Chinese Remainder Theorem, $R / \bigcap_{r=1}^s \mathfrak{m}_r \xrightarrow{\sim} \prod_{r=1}^s k_r$, so it suffices to choose residues $(\bar{a}^{(r)}, \bar{\tau}^{(r)})$ independently in each field $k_r$ (setting $\bar{b}_{i,t}^{(r)} = \bar{a}_{i,t}^{(r)} - \bar{\xi}_i^{(r)}$) so that every required unit condition holds in $k_r^\times$, and lift simultaneously to $(a, \tau)$ in $R$.

Fix $r \in \{1, \dots, s\}$ and write $k = k_r$ (so $|k| \ge 9$). Because each masked pair $(a_{i,t}, b_{i,t})$ belongs to **at most one** addition or multiplication gate, we choose residues in three sequential stages:
- **Stage 1 (Masked pairs $(a_{i,t}, b_{i,t})$):**
  - If $(a_{i,t}, b_{i,t})$ does not occur in the second factor of a multiplication gate, the only requirements on it (from copy-difference, addition, or the first/output factor of multiplication) are $a_{i,t}, 1 - a_{i,t}, b_{i,t}, 1 - b_{i,t} \neq 0$ in $k$. This forbids at most $4$ values of $a_{i,t} \in k$, namely $\{0, 1, \bar{\xi}_i, \bar{\xi}_i + 1\}$. Since $|k| \ge 9 > 4$, a valid residue exists.
  - For each multiplication gate $g$ with pairs $(a_1, b_1)$ (already chosen in $k \setminus \{0, 1\}$ with $b_1 \in k \setminus \{0, 1\}$) and $(a_2, b_2)$: we require $a_2, 1 - a_2, b_2, 1 - b_2 \neq 0$ (forbidding $\le 4$ values of $a_2$) together with $p_1, 1 - p_1, p_2, 1 - p_2, p_3, 1 - p_3, p_4, 1 - p_4 \neq 0$. Since $a_1, b_1 \neq 0$, $p_1, p_2, p_3, p_4 \neq 0$ holds automatically once $a_2, b_2 \neq 0$; and $p_1, p_2, p_3, p_4 \neq 1$ forbids at most $4$ additional values of $a_2$:
    $$a_2 \notin \{a_1^{-1},\; \bar{\xi}_2 + a_1^{-1},\; b_1^{-1},\; \bar{\xi}_2 + b_1^{-1}\}.$$
    In total, at most $4 + 4 = 8$ values of $a_2 \in k$ are forbidden. Since $|k| \ge 9$, a valid residue for $a_2$ exists.
- **Stage 2 (Gate masks $\tau_g$):** In every addition or multiplication gate $g$, the operands are already fixed and placed in the $y$-slots of the Sum gadgets, so the only requirements on $\tau_g$ are $\tau_g, s_1, s_2, s_3, s_4, s_5 \neq 0$ in $k$ (note $s_6 = \tau_g$, and no $1 - s_j \neq 0$ condition is imposed!). Since each $s_j$ is $\tau_g$ plus an already-fixed constant in $k$, at most $6$ values of $\tau_g \in k$ are forbidden. Since $|k| \ge 9 > 6$, a valid residue exists.
- **Stage 3 (Copy-difference masks $\tau_{i,t}$):** The only requirements on $\tau_{i,t}$ are $\tau_{i,t}, s_1, s_2, s_3 \neq 0$ in $k$, forbidding at most $4$ values of $\tau_{i,t} \in k$. Since $|k| \ge 9 > 4$, a valid residue exists.

Lifting the chosen residues across all $r = 1, \dots, s$ via the Chinese Remainder Theorem yields $(a, \tau)$ in $R$ satisfying every unit condition of every gadget, hence a solution to $M_F^*$ in $R^2$. $\blacksquare$

### Corollary 2.2 (Concrete Finite-Residue-Field Consequences) [`PROVED`]
Via the single uniform reduction of Theorem 2.1:
1. For every prime power $q \ge 9$ (including $\mathbb{F}_{16}$ in characteristic $2$), $\mathrm{MC}_2(\mathbb{F}_q)$ and $\mathrm{Dist}_{Q_{(2,2)}}(\mathbb{F}_q)$ are **$\mathrm{NP}$-complete**.
2. For every prime $p \ge 11$ (and more generally every finite extension $K/\mathbb{Q}_p$ with residue field of size $\ge 9$), $\mathrm{MC}_2(\mathcal{O}_K) \equiv_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(\mathcal{O}_K) \equiv_{\mathrm{m}} \mathrm{H10}(\mathcal{O}_K)$, and $\mathrm{MC}_2(\mathbb{Z}_{(p)}) \equiv_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(\mathbb{Z}_{(p)}) \equiv_{\mathrm{m}} \mathrm{H10}(\mathbb{Z}_{(p)})$.
3. For every prime power $q \ge 9$, $\mathrm{MC}_2(\mathbb{F}_q[[t]]; t) \equiv_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(\mathbb{F}_q[[t]]; t) \equiv_{\mathrm{m}} \mathrm{H10}(\mathbb{F}_q[[t]]; t)$. $\blacksquare$

---

We now turn to **$\mathrm{MC}_2(\mathbb{Z})$** (and $\mathrm{MC}_2(\mathbb{Z}[t_1, \dots, t_m])$), where $R^\times = \{\pm 1\}$ has no unit $y$ with $1 - y \in R^\times$.

### Theorem 2.3 ($\mathrm{NP}$-Hardness of $\mathrm{MC}_2(\mathbb{Z})$ and $\mathrm{Dist}_{Q_{(2,2)}}(\mathbb{Z})$ via Constant-Target Divisibility) [`PROVED`]
Let $R = \mathbb{Z}$ or $R = \mathbb{Z}[t_1, \dots, t_m]$ ($m \ge 1$). Then there is a linear-time many-one reduction
$$\mathrm{3COL} \le_{\mathrm{m}} \mathrm{MC}_2(R) \le_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(R).$$
In particular, $\mathrm{MC}_2(\mathbb{Z})$ and $\mathrm{Dist}_{Q_{(2,2)}}(\mathbb{Z})$ are **$\mathrm{NP}$-hard**.

**Proof.**
Fix the standard frame $e_1 = f_1 = (1, 0)$, $e_2 = f_2 = (0, 1)$ via $e_a \cdot f_b = \delta_{ab}$ ($a, b \in \{1, 2\}$); as in Section 1, $E^{\mathsf T} F = I_2$ forces $E \in \mathrm{GL}_2(R)$, so normalizing $u \mapsto E^{-1} u$, $v \mapsto E^{\mathsf T} v$ makes $E = F = I_2$. Represent each scalar variable $x \in R$ by a right carrier $R_x = (-x, 1)$ (enforced by $e_2 \cdot R_x = 1$). Also introduce constant right carriers $R_a = (-a, 1)$ for $a \in \{-1, 3, 5\}$ (enforced by $e_1 \cdot R_a = -a$, $e_2 \cdot R_a = 1$).

**Constant-target divisibility gadget ($(x - y) \mid d$):** For any two right carriers $R_x = (-x, 1)$, $R_y = (-y, 1)$ (variable or constant) and any nonzero constant $d \in \mathbb{Z}$, introduce a fresh left vector $U = (u_1, u_2) \in R^2$ with the two equations
$$U \cdot R_x = 0, \qquad U \cdot R_y = d.$$
Then $U \cdot R_x = 0$ gives $-u_1 x + u_2 = 0$, so $U = (u_1, u_1 x)$. Substituting into $U \cdot R_y = d$ gives
$$u_1(x - y) = d.$$
Thus these two equations are satisfiable by some $U \in R^2$ **if and only if** $(x - y) \mid d$ in $R$.

**Domain constraint ($c \in \{0, 1, 2\}$):** For any element $c \in R$, impose the three constant-target divisibility constraints
$$(c + 1) \mid 6, \qquad (c - 3) \mid 6, \qquad (c - 5) \mid 60$$
(using $R_{-1}, R_3, R_5$ and fresh left vectors per constraint). Since $R = \mathbb{Z}$ or $\mathbb{Z}[t_1, \dots, t_m]$, every divisor of $6$ in $R$ is an integer divisor of $6$, so $(c + 1) \mid 6$ forces $c \in \{-7, -4, -3, -2, 0, 1, 2, 5\}$. Next, $(c - 3) \mid 6$ eliminates $-7, -4, -2$ (since $-10, -7, -5 \nmid 6$), leaving $\{-3, 0, 1, 2, 5\}$. Finally, $(c - 5) \mid 60$ eliminates $-3$ (since $-8 \nmid 60$) and $5$ (since $0 \nmid 60$), while $0 - 5 = -5 \mid 60$, $1 - 5 = -4 \mid 60$, and $2 - 5 = -3 \mid 60$. Hence these three gadgets hold in $R$ **if and only if** $c \in \{0, 1, 2\}$.

**Inequality constraint ($c_i \neq c_j$):** For $c_i, c_j \in \{0, 1, 2\}$, we have $c_i - c_j \in \{-2, -1, 0, 1, 2\}$, so
$$c_i \neq c_j \iff (c_i - c_j) \mid 2.$$
Given a finite simple graph $H = (V, E)$, introduce one right carrier $R_{c_i}$ per vertex $i \in V$, attach the three domain gadgets enforcing $c_i \in \{0, 1, 2\}$ to each $i \in V$, and attach one divisibility gadget $(c_i - c_j) \mid 2$ to each edge $\{i, j\} \in E$. Every left vector is fresh and used in at most two edges, so no bipartite pair is repeated, the construction runs in linear time, and the resulting $\mathrm{MC}_2(R)$ instance is satisfiable over $R$ if and only if $H$ is $3$-colorable. Composing with the uniform reduction $\mathrm{MC}_2(R) \le_{\mathrm{m}} \mathrm{Dist}_{Q_{(2,2)}}(R)$ completes the proof. $\blacksquare$

> **Remark 2.4 (The Exact Obstruction Separating $\mathrm{MC}_2(\mathbb{Z})$ from $\mathrm{H10}(\mathbb{Z})$)** [`OPEN`]
> 1. Over $\mathbb{Z}$ (and over $\mathbb{Z}[S^{-1}]$ for any **finite** set of primes $S$, such as $\mathbb{Z}[1/6]$), the unit-masking proof of Theorem 2.1 fails for a structural reason: by the Siegel–Mahler $S$-unit theorem, the equation $u + w = 1$ has only **finitely many** solutions in $(\mathbb{Z}[S^{-1}]^\times)^2$, so arbitrarily many masked variables cannot simultaneously satisfy $v, 1 - v \in R^\times$.
> 2. Over $\mathbb{Z}$, a single multiplication $z = xy$ is directly expressible by $U \cdot R_y = 0$ with $U = (x, z)$ and $R_y = (-y, 1)$; however, chaining multiplications requires copying a coordinate of a packed vector $U = (x, z)$ into a fresh carrier $L_z = (1, z)$ (or into another packed vector) without inverting $z$. Determining whether $\mathrm{MC}_2(\mathbb{Z})$ is $\Sigma^0_1$-complete or decidable (and closing the finite-field gap $q \in \{2, 3, 4, 5, 7, 8\}$ in Theorem 2.1) remains `OPEN`.

---

## 3. Low-Degree Incidence Gadgets and the Local Point-Splitting Obstruction at $(3,4)$

Recall from companion-paper Section `s:incidence` (`E:t:four`, `E:t:three`, `E:q:33`) that a **faithful realization** of a finite configuration $S = (P, L, I)$ over a field $K$ consists of injective maps $p \mapsto x_p \in \mathbb{P}^2(K)$ and $\ell \mapsto y_\ell \in \mathbb{P}^2(K)^\vee$ with $x_p \in y_\ell \iff (p, \ell) \in I$. Here $\Delta(S) = \max_p \deg p$ and $\lambda(S) = \max_\ell \#\{p : (p, \ell) \in I\}$. By the Menelaus construction, $(\Delta, \lambda) = (4, 4)$ is uniformly universal over every infinite field $K$, leaving only $(3, 4)$, $(4, 3)$, and $(3, 3)$ open in `E:q:33`.

We develop three characteristic-free gadgets pushing the internal degrees and line sizes of cross-ratio transport and $4$-point collinearity to their sharp limits, and then prove a local obstruction explaining why local point-splitting cannot convert $(4, 4)$ into $(3, 4)$.

### Lemma 3.1 (The Self-Dual 3-Point Pappus–Steiner Relay) [`PROVED`]
Let $H = (H_1, H_2, H_3, H_4)$ on a line $h$ and $R = (R_1, R_2, R_3, R_4)$ on a line $r$ be two ordered $4$-point ports. Define the **3-Point Pappus–Steiner Relay** $\mathcal{PS}(H, R)$ to consist of $3$ new points $P_{12}, P_{23}, P_{34}$ and $7$ new lines (all of size $3$):
$$o = \{P_{12}, P_{23}, P_{34}\},$$
$$\{H_1, R_2, P_{12}\},\; \{H_2, R_1, P_{12}\},\; \{H_2, R_3, P_{23}\},\; \{H_3, R_2, P_{23}\},\; \{H_3, R_4, P_{34}\},\; \{H_4, R_3, P_{34}\}.$$
Let $K$ be an arbitrary field (of any characteristic, including $\operatorname{char}(K) = 2$).
1. **Degrees and line sizes:** Every new point $P_{12}, P_{23}, P_{34}$ has degree **$3$**, every new line has size **$3$**, and $\mathcal{PS}(H, R)$ adds $(+1, +2, +2, +1)$ to the degrees of $(H_1, H_2, H_3, H_4)$ and $(R_1, R_2, R_3, R_4)$ respectively.
2. **Soundness:** In every faithful realization of a configuration containing $h, r$, and $\mathcal{PS}(H, R)$ over $K$, $\mathrm{fv}(H) = \mathrm{fv}(R)$.
3. **Completeness:** If $K$ is infinite and $h, r$ carry faithful $4$-point ports $H, R$ with $\mathrm{fv}(H) = \mathrm{fv}(R)$ placed by independent generic elements of $\mathrm{PGL}_3(K)$, then $\mathcal{PS}(H, R)$ is uniquely and faithfully realized, and its new points and lines avoid any given finite set of earlier points and lines.

**Proof.**
(1) Direct count from the list of $7$ lines.

(2) In a faithful realization, $h \neq r$ (since $H_k \notin r$ and $R_k \notin h$ are declared non-incidences, so $h \cap r$ is distinct from all $H_k, R_k$). Apply $\mathrm{PGL}_3(K)$ to set $h = \{Z = 0\}$, $r = \{X = 0\}$ (so $h \cap r = [0:1:0]$), $H_k = [1 : \alpha_k : 0]$ ($\alpha_k \in K$ distinct), and $R_k = [0 : \beta_k : 1]$ ($\beta_k \in K$ distinct). The line $H_i R_j$ has equation $\alpha_i X - Y + \beta_j Z = 0$. Since $\{H_i, R_j, P_{ij}\}$ and $\{H_j, R_i, P_{ij}\}$ are distinct lines meeting at $P_{ij}$ (for $(i, j) \in \{(1, 2), (2, 3), (3, 4)\}$), solving the two linear equations yields
$$P_{ij} = \bigl[\,\beta_i - \beta_j \;:\; \alpha_i \beta_i - \alpha_j \beta_j \;:\; \alpha_i - \alpha_j\,\bigr]$$
(valid in every characteristic, including $\operatorname{char}(K) = 2$). Let $o$ have equation $c_1 X + c_2 Y + c_3 Z = 0$ with $(c_1, c_2, c_3) \neq (0, 0, 0)$, and set $f(k) := c_2 \alpha_k \beta_k + c_1 \beta_k + c_3 \alpha_k$. Then $P_{ij} \in o \iff f(i) = f(j)$. Since $P_{12}, P_{23}, P_{34} \in o$, we have $f(1) = f(2) = f(3) = f(4) =: -c_0$ for some $c_0 \in K$, i.e.,
$$c_2 \alpha_k \beta_k + c_1 \beta_k + c_3 \alpha_k + c_0 = 0 \qquad (k = 1, 2, 3, 4).$$
We claim that $c_1 c_3 - c_0 c_2 \neq 0$:
- If $c_2 = 0$ and $c_1 c_3 = 0$, then either $c_1 = 0, c_3 \neq 0$ (forcing all $\alpha_k$ equal) or $c_3 = 0, c_1 \neq 0$ (forcing all $\beta_k$ equal), both impossible.
- If $c_2 \neq 0$ and $c_1 c_3 = c_0 c_2$, then $(c_2 \alpha_k + c_1)(c_2 \beta_k + c_3) = 0$ for all $k = 1, 2, 3, 4$; since the $\alpha_k$ are distinct and the $\beta_k$ are distinct, each factor vanishes for at most one $k$, contradiction.

Therefore $\beta_k = -(c_3 \alpha_k + c_0)/(c_2 \alpha_k + c_1)$ is a nondegenerate Möbius transformation, so $\mathrm{fv}(H) = \mathrm{fv}(R)$.

(3) For generic independent placements of $H$ and $R$ with $\mathrm{fv}(H) = \mathrm{fv}(R)$, the unique projectivity $\sigma \colon h \to r$ sending $H_k \mapsto R_k$ is given in the chart above by $\beta = (a\alpha + b)/(c\alpha + d)$ with $ad - bc \neq 0$ and $c \neq 0$ (as $\sigma(h \cap r) \neq h \cap r$ generically). Then $P_{ij}$ lies on the unique Pappus–Steiner axis $c X - Y + \dots$ (specifically $f(k) = -b$ with $c_2 = c$, $c_1 = d$, $c_3 = -a$, $c_0 = -b$). Moreover, $(\beta_i - \beta_j)/(\alpha_i - \alpha_j) = (ad - bc)/((c\alpha_i + d)(c\alpha_j + d))$, so $P_{12} \neq P_{23}$ ($\alpha_1 \neq \alpha_3$), $P_{23} \neq P_{34}$ ($\alpha_2 \neq \alpha_4$), and $P_{12} \neq P_{34}$ generically (since $(c\alpha_1 + d)(c\alpha_2 + d) = (c\alpha_3 + d)(c\alpha_4 + d)$ is a nontrivial equation in $d/c$). As the relative $\mathrm{PGL}_3(K)$ placement varies, each $P_{ij}$ and each new line varies dominantly, securing all non-incidences over any infinite field $K$. $\blacksquare$

### Lemma 3.2 (The 2-Step Anchored Relay) [`PROVED`]
Let $H = (H_1, H_2, H_3, H_4)$ on $h$ and $G = (G_1, G_2, G_3, G_4)$ on $g$ be two ordered $4$-point ports. Define the **2-Step Anchored Relay** $\mathcal{AR}(H, G)$ to consist of $4$ new points $Z_1, Z_2, R_3, R_4$ and $7$ new lines:
$$r = \{H_1, G_2, R_3, R_4\} \quad (\text{size } 4),$$
$$\{Z_1, H_2, G_2\},\; \{Z_1, H_3, R_3\},\; \{Z_1, H_4, R_4\},\; \{Z_2, H_1, G_1\},\; \{Z_2, R_3, G_3\},\; \{Z_2, R_4, G_4\} \quad (\text{all size } 3).$$
1. Every new point $Z_1, Z_2, R_3, R_4$ has degree **$3$**, every new line has size **$3$ or $4$**, and $\mathcal{AR}(H, G)$ adds $(+2, +1, +1, +1)$ to $H$ and $(+1, +2, +1, +1)$ to $G$.
2. In every faithful realization over any field $K$, $\mathrm{fv}(H) = \mathrm{fv}(G)$.
3. Conversely, over any infinite field $K$, if $H$ on $h$ and $G$ on $g$ are placed in general position with $\mathrm{fv}(H) = \mathrm{fv}(G)$, then $\mathcal{AR}(H, G)$ can be completed faithfully, with $Z_1$ varying freely along $H_2 G_2$ (a rational $1$-parameter family) and avoiding any finite set of earlier points and lines when $h, g$ are moved generically.

**Proof.**
(1) Direct count.

(2) By faithfulness, $Z_1 \notin h \cup r$ (otherwise the three rays from $Z_1$ would coincide with $h$ or $r$), and $h \cap r = H_1$, so the perspectivity $\pi_1 \colon h \to r$ from $Z_1$ maps $(H_1, H_2, H_3, H_4) \mapsto (H_1, G_2, R_3, R_4)$. Symmetrically, $Z_2 \notin r \cup g$ and $r \cap g = G_2$, so the perspectivity $\pi_2 \colon r \to g$ from $Z_2$ maps $(H_1, G_2, R_3, R_4) \mapsto (G_1, G_2, G_3, G_4)$. Hence $\mathrm{fv}(H) = \mathrm{fv}(G)$.

(3) Set $r := H_1 G_2$. Pick a generic point $Z_1$ on $H_2 G_2 \setminus \{H_2, G_2\}$ (off $h, r, g$), and define $R_3 = Z_1 H_3 \cap r$, $R_4 = Z_1 H_4 \cap r$. Then $\pi_1 \colon h \to r$ sends $(H_1, H_2, H_3, H_4) \mapsto (H_1, G_2, R_3, R_4)$, so $\mathrm{fv}(H_1, G_2, R_3; R_4) = \mathrm{fv}(H) = \mathrm{fv}(G)$. Therefore the unique projectivity $\tau \colon r \to g$ sending $(H_1, G_2, R_3, R_4) \mapsto (G_1, G_2, G_3, G_4)$ fixes $G_2 = r \cap g$, and is hence a perspectivity from a unique centre $Z_2$. For generic $Z_1 \in H_2 G_2$ and generic relative placement of $h, g$, all incidences and non-incidences hold faithfully. $\blacksquare$

### Lemma 3.3 (The 4-Point Desargues–Pappus Collinearity Gadget $\mathcal{D}_4^{**}$) [`PROVED`]
For four anchors $(Q_1, Q_2, Q_3, Q_4)$, define $\mathcal{D}_4^{**}(Q_1, Q_2, Q_3, Q_4)$ to consist of:
- $11$ Desargues points $O, A_1, A_2, A_3, A_4, B_1, B_2, B_3, B_4, D_1, D_2$,
- $16$ three-point lines (writing $X_{12} = Q_1, X_{23} = Q_2, X_{34} = Q_3, X_{14} = Q_4, X_{13} = D_1, X_{24} = D_2$):
  $$r_i = \{O, A_i, B_i\} \quad (1 \le i \le 4), \qquad a_{ij} = \{A_i, A_j, X_{ij}\},\quad b_{ij} = \{B_i, B_j, X_{ij}\} \quad (1 \le i < j \le 4),$$
- together with one Pappus gadget (`E:l:pappus`) on anchors $(Q_1, D_1, D_2)$ (adding $6$ fixers of degree $3$ and $8$ three-point lines).

Let $K$ be an arbitrary field (including $\operatorname{char}(K) = 2$).
1. **Degrees and line sizes:** Every line of $\mathcal{D}_4^{**}$ has size **$3$**; every internal point has degree **$\le 4$** ($O, A_i, B_i, D_1, D_2$ have degree $4$; the $6$ Pappus fixers have degree $3$); and the anchor degrees are **$(4, 2, 2, 2)$** (total anchor degree $10$, strictly improving the total anchor degree $12$ of two Pappus gadgets $(2, 4, 4, 2)$).
2. **Soundness:** In every faithful realization of $\mathcal{D}_4^{**}$ over $K$, the four anchors $Q_1, Q_2, Q_3, Q_4$ are collinear.
3. **Completeness:** If $K$ is infinite, $Q_1, Q_2, Q_3, Q_4$ are distinct points on a line $\lambda$, and $\mathcal{A}, \mathcal{B}$ are finite sets of points and lines, then $\mathcal{D}_4^{**}$ admits a faithful realization with these anchors such that all new points avoid $\mathcal{A}$ and every line of $\mathcal{B}$, all new lines avoid $\mathcal{B}$, and no new line contains a point of $\mathcal{A}$ other than its own declared anchor.

**Proof.**
(1) Direct count: $Q_1$ lies on $a_{12}, b_{12}$ plus $2$ lines of the Pappus gadget (degree $4$); $Q_2, Q_3, Q_4$ each lie only on $a_{ij}, b_{ij}$ (degree $2$); $D_1, D_2$ each lie on $a_{ij}, b_{ij}$ plus $2$ Pappus lines (degree $4$).

(2) In a faithful realization, for every triple $\{i, j, k\} \subset \{1, 2, 3, 4\}$, the points $A_i, A_j, A_k$ are non-collinear (otherwise $a_{ij} = a_{ik}$, contradicting injectivity on lines), similarly $B_i, B_j, B_k$ are non-collinear, the rays $r_i, r_j, r_k$ are distinct through $O$, and $a_{ij} \neq b_{ij}$. By Desargues's theorem (valid over every commutative field $K$):
- on $(1, 2, 3)$: $Q_1, Q_2, D_1$ are collinear on a line $\lambda := Q_1 D_1$;
- by `E:l:pappus(a)` on $(Q_1, D_1, D_2)$: $D_2 \in Q_1 D_1 = \lambda$;
- on $(1, 2, 4)$: $Q_1, D_2, Q_4$ are collinear, so $Q_4 \in Q_1 D_2 = \lambda$;
- on $(2, 3, 4)$: $Q_2, Q_3, D_2$ are collinear, so $Q_3 \in Q_2 D_2 = \lambda$.

Hence $Q_1, Q_2, Q_3, Q_4 \in \lambda$.

(3) Move $\lambda$ to the line at infinity $\{Z = 0\}$ so that $Q_k = [1 : m_k : 0]$ with $m_1, m_2, m_3, m_4 \in K$ distinct. In the affine plane $\mathbb{A}^2(K) = \{Z = 1\}$, introduce parameters $(x_1, y_1, s_1, s_2, x_0, y_0, t) \in K^7$ and set $O = (x_0, y_0)$,
$$A_1 = (x_1, y_1),\qquad A_2 = A_1 + s_1(1, m_1),\qquad A_3 = A_2 + s_2(1, m_2),\qquad A_4 = A_1 + s_4(1, m_4),$$
where $s_4 = \bigl(s_1(m_1 - m_3) + s_2(m_2 - m_3)\bigr)/(m_4 - m_3)$, so that $A_4 - A_3 = s_3(1, m_3)$ with $s_3 = \bigl(s_1(m_1 - m_4) + s_2(m_2 - m_4)\bigr)/(m_4 - m_3)$. Define $B_i := O + t(A_i - O)$ for $i = 1, 2, 3, 4$ (a homothety with centre $O$ and axis $\lambda$). Then $B_i - B_j = t(A_i - A_j)$, so $a_{ij} = A_i A_j$ and $b_{ij} = B_i B_j$ are parallel and meet on $\lambda$ at the direction of $A_i - A_j$:
- $a_{12}, b_{12}$ meet at $Q_1$; $a_{23}, b_{23}$ at $Q_2$; $a_{34}, b_{34}$ at $Q_3$; $a_{14}, b_{14}$ at $Q_4$;
- $a_{13}, b_{13}$ meet at $D_1 = [1 : \mu_{13} : 0]$ with $\mu_{13} = (s_1 m_1 + s_2 m_2)/(s_1 + s_2)$;
- $a_{24}, b_{24}$ meet at $D_2 = [1 : \mu_{24} : 0]$ with $\mu_{24} = (s_4 m_4 - s_1 m_1)/(s_4 - s_1)$.

Since $m_1, m_2, m_3, m_4$ are distinct, $\mu_{13}$ is nonconstant in $s_1/s_2$, and $\mu_{24}$ tends to $m_3$ as $s_2 \to 0$ (with $s_1 = 1$) and to $m_4$ as $s_1 \to 0$ (with $s_2 = 1$), so $\mu_{24}$ is also nonconstant in $s_1/s_2$. Moreover, as $s_2 \to 0$, $\mu_{13} \to m_1 \neq m_3 \leftarrow \mu_{24}$, so $\mu_{13} \not\equiv \mu_{24}$ (in every characteristic, including $\operatorname{char}(K) = 2$). Hence on a dense open subset of $K^7$, all six slopes $m_1, m_2, m_3, m_4, \mu_{13}, \mu_{24}$ are pairwise distinct (so $A_1, \dots, A_4$ are in general position), $t \notin \{0, 1\}$, $O$ avoids all six lines $a_{ij}$, and every new point and line varies dominantly (with $D_1, D_2$ nonconstant on $\lambda$), avoiding $\mathcal{A}$ and $\mathcal{B}$. Since $K$ is infinite, pick a point in this open set, and then attach the Pappus gadget on $(Q_1, D_1, D_2)$ by `E:l:pappus(b)`. $\blacksquare$

### Proposition 3.4 (Local Obstruction to Point-Splitting at $(3, 4)$) [`PROVED`]
Let $S$ be a configuration containing a line $w$ that already carries three points $p_1, p_2, p_3$, and three other lines $m_2, m_3, m_4$ concurrent at a point $Z \notin \{p_1, p_2, p_3\}$. Suppose $\mathcal{G}$ is any finite incidence gadget attached to $(w, m_2, m_3, m_4)$ (not declaring $Z$ to lie on $w$, and not touching $p_1, p_2, p_3$) such that:
1. $S \cup \mathcal{G}$ has $\Delta \le 3$ and $\lambda \le 4$;
2. whenever $w$ passes through $Z$ in general position, $\mathcal{G}$ admits a faithful realization over $K$.

Then $\mathcal{G}$ **cannot** force $w$ to pass through $Z$ in all faithful realizations over an infinite field $K$.

**Proof.**
Since $w$ already carries $p_1, p_2, p_3$ and $\lambda(S \cup \mathcal{G}) \le 4$, $\mathcal{G}$ can place at most **one** new point $q$ on $w$. By faithfulness (condition (2)), in a faithful realization of $\mathcal{G}$ where $w$ passes through $Z$, $q$ cannot equal $Z$ (since $q$ is not declared incident to $m_2, m_3, m_4$, or if $q$ were declared incident to $m_2, m_3, m_4$ as well as $w$, then $\deg(q) \ge 4$, contradicting $\Delta \le 3$). Now keep the entire realization of $\mathcal{G}$ (including $q$ and $m_2, m_3, m_4$) fixed, and perturb $w$ to any generic line $w'$ through $q$ not passing through $Z$ (which does not break any incidence of $\mathcal{G}$, as $q$ is the sole point of $\mathcal{G}$ on $w$). Since $q \neq Z$, the open set of lines $w'$ through $q$ avoiding $Z$ and all finitely many non-incident points of $\mathcal{G}$ is nonempty over any infinite field $K$, yielding a faithful realization of $\mathcal{G}$ in which $Z \notin w'$. $\blacksquare$

> **Remark 3.5 (Status of $(3, 4)$, $(4, 3)$, and $(3, 3)$ in `E:q:33`)** [`OPEN`]
> Lemmas 3.1–3.2 eliminate all degree-$4$ relay centres and $4$-point relay lines from the $(4, 4)$ construction along paths, while Proposition 3.4 shows that no local point-splitting gadget can reduce $(4, 4)$ to $(3, 4)$ on degree-$4$ wire or Menelaus vertices (and dually, no local line-splitting gadget with anchor degrees $(2, 2, 2, 2)$ is yet known in $(4, 3)$, where $\mathcal{D}_4^{**}$ reaches $(4, 2, 2, 2)$). Resolving whether $\mathrm{Real}_{\Delta \le 3, \lambda \le 4}(K)$ (equivalently $\mathrm{Real}_{\Delta \le 4, \lambda \le 3}(K)$) or $\mathrm{Real}_{\Delta \le 3, \lambda \le 3}(K)$ is uniformly $\mathrm{H10}(K)$-complete over every infinite field $K$ remains `OPEN`.
