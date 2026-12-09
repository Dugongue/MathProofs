# $\mathrm{TI}$-Completeness of Closed Simply Connected Smooth Spin $6$-Manifolds and Chiral Bundle Obstructions for Asymmetric Mapping Degree Sets

This note establishes two groups of results bridging computational algebra, tensor isomorphism, and geometric topology:

1. **$\mathrm{TI}$-Completeness of Rational Homotopy Equivalence and Mod-$p$ Cohomology Rings of Closed Simply Connected Smooth Spin $6$-Manifolds:**
   - We prove a general **graded–ungraded isomorphism rigidity lemma** (Lemma 1.1) for **all** finite-dimensional commutative split local Poincaré duality $K$-algebras of socle degree $3$ over **every** field $K$ (including $\operatorname{char}(K) = 2$), without assuming standard-gradedness.
   - We show that the integral Nagata idealization $G(B)_{\mathbb{Z}}$ of the padded radical-cube-zero algebra $A(B)_{\mathbb{Z}}$ has a tripartite degree-$2$ decomposition forcing $x^3 \equiv 0 \pmod{6}$ and $\mu(x, x, y) \equiv 0 \pmod{2}$ **identically** on $H^2$. Consequently, Wall's admissibility conditions ($w_2 = 0$, $\mu(x, x, y) \equiv \mu(x, y, y) \pmod{2}$, and $p_1(x) \equiv 4\mu(x, x, x) \pmod{24}$) hold **identically** with $p_1 = 0$ and $b_3 = 0$—without scaling by $6$—yielding a closed simply connected smooth **spin** $6$-manifold $M(B)$ with torsion-free homology and $H^*(M(B); \mathbb{Z}) \cong G(B)_{\mathbb{Z}}$ (Theorem 1.2).
   - Combining this with formality of all closed simply connected $6$-manifolds (Neisendorfer–Miller 1978, Miller 1979) and ungraded Gorenstein $\mathrm{TI}$-completeness, we prove that:
     1. **Rational homotopy equivalence** $M_1 \simeq_{\mathbb{Q}} M_2$ of closed simply connected smooth (spin or non-spin) $6$-manifolds is **polynomial-time equivalent to $\mathrm{TI}(\mathbb{Q})$**, and already $\mathrm{TI}(\mathbb{Q})$-hard on the spin, torsion-free, $b_3 = 0, p_1 = 0$ family (Theorem 1.3).
     2. **Mod-$p$ cohomology-ring isomorphism** $H^*(M_1; \mathbb{F}_p) \cong H^*(M_2; \mathbb{F}_p)$ of closed simply connected smooth spin $6$-manifolds with torsion-free homology is **$\mathrm{TI}(\mathbb{F}_p)$-complete for every prime $p$ (including $p = 2$ and $p = 3$)**, and coincides with isomorphism as unstable algebras over the mod-$p$ Steenrod algebra $\mathcal{A}_p$ (Theorem 1.4).
     3. By Wall (1966), Jupp (1973), and Grunewald–Segal (1980), **diffeomorphism and homeomorphism** of closed simply connected smooth $6$-manifolds with torsion-free homology are **decidable**, yielding a sharp **integral-vs-rational/mod-$p$ complexity contrast** (Corollary 1.5).

2. **Chiral Star-Graph $11$-Manifolds and Sharp Bundle Obstructions for Arbitrary Asymmetric c.e. Mapping Degree Sets:**
   - Extending the bundle-theoretic framework of companion-paper results `F:t:ce`, `F:t:bundle`, and `F:p:trilinear` (which realize every symmetric or one-signed c.e. subset $A \ni 0$ as $D(M, N)$ for closed oriented $8$-manifolds), we analyze the structural obstructions to realizing arbitrary asymmetric two-signed c.e. sets (such as $\mathbb{Z}_{\le 1}$ in `F:q:ce`):
     1. **Even-torus path collapse** (Proposition 2.1) and **odd-torus achirality** (Proposition 2.2) rule out arbitrary asymmetric infinite sets from pure path-graph bundles.
     2. **Mixed-class pinning on $9$-manifolds** ($E_3 = b_3 + a_0 t_j$, $j \in \{1, 2, 3\}$) rigorously pins $\xi_j = +\zeta_0$ with fixed sign, breaking the $\xi \mapsto -\xi$ symmetry, yet provably collapses $D(M^9, N^9)$ to at most two elements $\{0, c\}$ in all three cases $j \in \{1, 2, 3\}$ (Theorem 2.3).
     3. Replacing the path graph by the **star graph** ($E_1 = b_1 + t_1 t_2, E_2 = b_2 + t_1 t_3, E_3 = b_3 + t_1 t_4$) over $P^4 \times T^4$ yields a full bundle degree formula $D(M^{11}, N^{11}) = \{0\} \cup S_{\mathrm{star}}(Y^4; \eta_1, \eta_2, \eta_3)$ and produces an **aspherical, chiral, inflexible $11$-manifold $N^{11}$ with $\|N^{11}\| = 0$ and $D(N^{11}, N^{11}) = \{0, 1\}$** (Theorem 2.4).
     4. Unlike the path graph, $S_{\mathrm{star}}$ is **not** identically constant in general, yet along any $1$-parameter linear family $\xi_i(t) = a_i + t b_i$ the quadruple cup product is **at most linear in $t$** with even slope (its $t^2$-term vanishes identically by graded-commutativity and associativity), ruling out quadratic families such as $1 - t^2$ (Proposition 2.5); and we record the self-map obstruction for sumset realizations of $\mathbb{Z}_{\le 1}$ (Proposition 2.6).

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (proved here modulo explicitly named published theorems or companion-paper results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. $\mathrm{TI}$-Completeness of Closed Simply Connected Smooth Spin $6$-Manifolds

Throughout this section, a **socle-degree-$3$ commutative split local Poincaré duality $K$-algebra** is a finite-dimensional graded commutative $K$-algebra $R = K \cdot 1 \oplus R_1 \oplus R_2 \oplus K\omega_R$ (with $R_i R_j \subseteq R_{i+j}$ and $R_m = 0$ for $m \ge 4$) such that the multiplication pairing $\langle \cdot, \cdot \rangle_R \colon R_1 \times R_2 \to K\omega_R \cong K$ is nondegenerate. We do **not** assume that $R$ is standard-graded ($R_1^2$ may be a proper subspace of $R_2$, or even $0$). Let $\mu_R \colon R_1 \times R_1 \times R_1 \to K$ be the symmetric trilinear form defined by $xyz = \mu_R(x, y, z)\omega_R$.

### Lemma 1.1 (Graded–Ungraded Rigidity for All Socle-Degree-$3$ Poincaré Duality Algebras) [`PROVED`]
Let $K$ be an **arbitrary field** (of any characteristic, including $\operatorname{char}(K) = 2$), and let $R = K \oplus R_1 \oplus R_2 \oplus K\omega_R$ and $S = K \oplus S_1 \oplus S_2 \oplus K\omega_S$ be any two socle-degree-$3$ commutative split local Poincaré duality $K$-algebras. Then $R \cong S$ as **graded** $K$-algebras if and only if $R \cong S$ as **ungraded** $K$-algebras.

**Proof.**
The forward implication is trivial. Conversely, let $\varphi \colon R \xrightarrow{\sim} S$ be an ungraded $K$-algebra isomorphism.
1. By nondegeneracy of $\langle \cdot, \cdot \rangle_R$ and $\langle \cdot, \cdot \rangle_S$, $\dim_K R = 2 + 2\dim_K R_1$ and $\dim_K S = 2 + 2\dim_K S_1$, so $\dim_K R_1 = \dim_K S_1$.
2. Both $R$ and $S$ are local with unique maximal ideals $\mathfrak{m}_R = R_1 \oplus R_2 \oplus K\omega_R$ and $\mathfrak{m}_S = S_1 \oplus S_2 \oplus K\omega_S$ (the sets of non-units), so $\varphi(\mathfrak{m}_R) = \mathfrak{m}_S$. Moreover, $\operatorname{Ann}_{\mathfrak{m}_R}(\mathfrak{m}_R) = K\omega_R$ (if $x + u + c\omega_R$ annihilates $\mathfrak{m}_R$, then pairing with $R_2$ forces $x = 0$, and then pairing with $R_1$ forces $u = 0$), and similarly $\operatorname{Ann}_{\mathfrak{m}_S}(\mathfrak{m}_S) = K\omega_S$. Hence $\varphi(\omega_R) = \lambda \omega_S$ for some $\lambda \in K^\times$.
3. For each $x \in R_1$, write $\varphi(x) = g(x) + \alpha(x) + \beta(x)\omega_S$ with $g(x) \in S_1$, $\alpha(x) \in S_2$, $\beta(x) \in K$; this defines a $K$-linear map $g \colon R_1 \to S_1$.
4. Because $S_2^2 = S_2 S_1^2 = \omega_S \mathfrak{m}_S = 0$, for all $x, y, z \in R_1$ we have
   $$\lambda \mu_R(x, y, z)\omega_S = \varphi(xyz) = \varphi(x)\varphi(y)\varphi(z) = g(x)g(y)g(z) = \mu_S(g(x), g(y), g(z))\omega_S,$$
   and hence $\mu_S(g(x), g(y), g(z)) = \lambda \mu_R(x, y, z)$ for all $x, y, z \in R_1$.
5. Let $K_R := \{x \in R_1 : \mu_R(x, y, z) = 0 \;\forall y, z \in R_1\}$ and $K_S := \{x' \in S_1 : \mu_S(x', y', z') = 0 \;\forall y', z' \in S_1\}$ be the radicals of $\mu_R$ and $\mu_S$. If $g(x) \in K_S$, then $\lambda \mu_R(x, y, z) = \mu_S(g(x), g(y), g(z)) = 0$ for all $y, z \in R_1$, so $x \in K_R$. Thus $g^{-1}(K_S) \subseteq K_R$, which implies
   $$\dim_K(R_1 / K_R) \le \dim_K\bigl(R_1 / g^{-1}(K_S)\bigr) = \dim_K \operatorname{im}(R_1 \xrightarrow{g} S_1 \twoheadrightarrow S_1 / K_S) \le \dim_K(S_1 / K_S).$$
   Applying the identical argument to $\varphi^{-1} \colon S \xrightarrow{\sim} R$ yields $\dim_K(S_1 / K_S) \le \dim_K(R_1 / K_R)$. Therefore both inequalities are equalities: $g^{-1}(K_S) = K_R$ (so $g(K_R) \subseteq K_S$) and the induced map $\bar{g} \colon R_1 / K_R \xrightarrow{\sim} S_1 / K_S$ is a $K$-linear isomorphism.
6. Since $\dim_K R_1 = \dim_K S_1$ and $\dim_K(R_1 / K_R) = \dim_K(S_1 / K_S)$, we have $\dim_K K_R = \dim_K K_S$. Choose complements $R_1 = W_R \oplus K_R$ and $S_1 = W_S \oplus K_S$, and define a $K$-linear isomorphism $\tilde{g} \colon R_1 \xrightarrow{\sim} S_1$ such that $\tilde{g}(x) \equiv g(x) \pmod{K_S}$ for all $x \in W_R$ and $\tilde{g}|_{K_R} \colon K_R \xrightarrow{\sim} K_S$ is any linear isomorphism. Then $\tilde{g}(x) \equiv g(x) \pmod{K_S}$ for all $x \in R_1$, so
   $$\mu_S(\tilde{g}(x), \tilde{g}(y), \tilde{g}(z)) = \mu_S(g(x), g(y), g(z)) = \lambda \mu_R(x, y, z) \qquad \forall x, y, z \in R_1.$$
7. Define $\tilde{\varphi} \colon R \to S$ by $\tilde{\varphi}(1) = 1$, $\tilde{\varphi}|_{R_1} = \tilde{g}$, $\tilde{\varphi}(\omega_R) = \lambda \omega_S$, and $\tilde{\varphi}|_{R_2} \colon R_2 \xrightarrow{\sim} S_2$ as the unique linear isomorphism determined by $\langle \tilde{\varphi}(u), \tilde{g}(z) \rangle_S = \lambda \langle u, z \rangle_R$ for all $u \in R_2, z \in R_1$. Then for all $x, y, z \in R_1$,
   $$\langle \tilde{\varphi}(xy), \tilde{g}(z) \rangle_S = \lambda \langle xy, z \rangle_R = \lambda \mu_R(x, y, z) = \mu_S(\tilde{g}(x), \tilde{g}(y), \tilde{g}(z)) = \langle \tilde{g}(x)\tilde{g}(y), \tilde{g}(z) \rangle_S,$$
   forcing $\tilde{\varphi}(xy) = \tilde{\varphi}(x)\tilde{\varphi}(y)$ by nondegeneracy of $\langle \cdot, \cdot \rangle_S$ and surjectivity of $\tilde{g}$. Similarly $\tilde{\varphi}(u)\tilde{\varphi}(z) = \langle \tilde{\varphi}(u), \tilde{g}(z) \rangle_S \omega_S = \lambda \langle u, z \rangle_R \omega_S = \tilde{\varphi}(uz)$, and all products of total degree $\ge 4$ vanish. Hence $\tilde{\varphi} \colon R \xrightarrow{\sim} S$ is a graded $K$-algebra isomorphism. $\blacksquare$

---

### Integral Nagata Idealization and Realization by Spin $6$-Manifolds

Let $B \colon U_{\mathbb{Z}} \times V_{\mathbb{Z}} \to W_{\mathbb{Z}}$ be any integral bilinear map between finitely generated free abelian groups $U_{\mathbb{Z}} = \mathbb{Z}^a$, $V_{\mathbb{Z}} = \mathbb{Z}^b$, $W_{\mathbb{Z}} = \mathbb{Z}^c$ ($a, b, c \ge 1$). Following the padded Nagata idealization construction (Theorem 1.2 of the companion ungraded Gorenstein note), set $e = a + b + 1 \ge 3$, $f = 2(a + b + 1) \ge 6$, $E_{\mathbb{Z}} = \mathbb{Z}^e$, $F_{\mathbb{Z}} = \mathbb{Z}^f$, and
$$U'_{\mathbb{Z}} = U_{\mathbb{Z}} \oplus E_{\mathbb{Z}}, \qquad V'_{\mathbb{Z}} = V_{\mathbb{Z}} \oplus F_{\mathbb{Z}}, \qquad W'_{\mathbb{Z}} = W_{\mathbb{Z}} \oplus (U_{\mathbb{Z}} \otimes F_{\mathbb{Z}}) \oplus (E_{\mathbb{Z}} \otimes V_{\mathbb{Z}}) \oplus (E_{\mathbb{Z}} \otimes F_{\mathbb{Z}}),$$
with $B'\bigl((u, e_0), (v, f_0)\bigr) = \bigl(B(u, v), u \otimes f_0, e_0 \otimes v, e_0 \otimes f_0\bigr)$. Form the commutative graded $\mathbb{Z}$-algebra $A(B)_{\mathbb{Z}} = \mathbb{Z} \cdot 1 \oplus X_{\mathbb{Z}} \oplus Y_{\mathbb{Z}}$ ($X_{\mathbb{Z}} = U'_{\mathbb{Z}} \oplus V'_{\mathbb{Z}}$, $Y_{\mathbb{Z}} = W'_{\mathbb{Z}}$, $(U'_{\mathbb{Z}})^2 = (V'_{\mathbb{Z}})^2 = X_{\mathbb{Z}} Y_{\mathbb{Z}} = Y_{\mathbb{Z}}^2 = 0$, $u' \cdot v' = B'(u', v')$), and its Nagata idealization
$$G(B)_{\mathbb{Z}} := A(B)_{\mathbb{Z}} \ltimes A(B)_{\mathbb{Z}}^* = \mathbb{Z} \cdot 1 \;\oplus\; (X_{\mathbb{Z}} \oplus Y_{\mathbb{Z}}^*) \;\oplus\; (Y_{\mathbb{Z}} \oplus X_{\mathbb{Z}}^*) \;\oplus\; \mathbb{Z}\omega$$
(where $A(B)_{\mathbb{Z}}^* = \operatorname{Hom}_{\mathbb{Z}}(A(B)_{\mathbb{Z}}, \mathbb{Z})$ and $\omega = 1^*$), placed in **even cohomological degrees** $0, 2, 4, 6$.

### Theorem 1.2 (Exact Realization of $G(B)_{\mathbb{Z}}$ by Spin $6$-Manifolds with $p_1 = 0$) [`PROVED-MOD-CITED`]
For every integral bilinear map $B \colon \mathbb{Z}^a \times \mathbb{Z}^b \to \mathbb{Z}^c$ ($a, b, c \ge 1$), there exists a closed, oriented, simply connected, smooth **spin** $6$-manifold $M(B)$ with torsion-free homology, $b_3(M(B)) = 0$, $p_1(M(B)) = 0$, and $b_2(M(B)) = O((a + b)^2 + c)$ such that:
1. $H^*(M(B); \mathbb{Z}) \cong G(B)_{\mathbb{Z}}$ as graded rings;
2. for **every** field $K$ (including $\mathbb{Q}$ and $\mathbb{F}_p$ for every prime $p$, including $p = 2$ and $p = 3$), $H^*(M(B); K) \cong G(B_K)$ as graded $K$-algebras;
3. the Wall invariants $(H, \mu, p_1 = 0, b_3 = 0)$ of $M(B)$ are computable from $B$ in polynomial time.

**Proof.**
Let $H := G(B)_{\mathbb{Z}, 2} = U'_{\mathbb{Z}} \oplus V'_{\mathbb{Z}} \oplus Y_{\mathbb{Z}}^*$ (a free abelian group of rank $(a + e) + (b + f) + (c + af + eb + ef) = O((a + b)^2 + c)$), and let $\mu \colon H \times H \times H \to \mathbb{Z}$ be the symmetric trilinear form defined by $x \cdot y \cdot z = \mu(x, y, z)\omega$ in $G(B)_{\mathbb{Z}}$.

In $G(B)_{\mathbb{Z}}$, we have $(U'_{\mathbb{Z}})^2 = 0$, $(V'_{\mathbb{Z}})^2 = 0$, and $(Y_{\mathbb{Z}}^*)^2 = 0$. Therefore, for every $x = (u', v', \phi) \in U'_{\mathbb{Z}} \oplus V'_{\mathbb{Z}} \oplus Y_{\mathbb{Z}}^*$ and every $y = (u'_2, v'_2, \phi_2) \in H$:
$$x^3 = (u' + v' + \phi)^3 = 6\, u' v' \phi = 6\,\phi\bigl(B'(u', v')\bigr)\,\omega,$$
and
$$x^2 y = \bigl(2 u' v' + 2 u' \phi + 2 v' \phi\bigr)(u'_2 + v'_2 + \phi_2) = 2\Bigl(\phi_2\bigl(B'(u', v')\bigr) + \phi\bigl(B'(u', v'_2) + B'(u'_2, v')\bigr)\Bigr)\,\omega.$$
Hence, for **all** $x, y \in H$:
$$\mu(x, x, y) \equiv 0 \equiv \mu(x, y, y) \pmod{2}, \qquad 4\mu(x, x, x) = 24\,\phi\bigl(B'(u', v')\bigr) \equiv 0 \pmod{24}.$$
Thus the tuple $(H, \mu, p_1 = 0, b_3 = 0)$ satisfies **both** admissibility conditions of Wall's classification theorem (Wall 1966, *Invent. Math.* 1, Theorem 5): $\mu(x, x, y) \equiv \mu(x, y, y) \pmod{2}$ and $p_1(x) \equiv 4\mu(x, x, x) \pmod{24}$ identically with $p_1 = 0$. By Wall (1966, Theorem 5), there exists a unique (up to diffeomorphism) closed oriented simply connected smooth spin $6$-manifold $M(B)$ with torsion-free homology, $b_3(M(B)) = 0$, $H^2(M(B); \mathbb{Z}) = H$, triple cup product $\mu$, and $p_1(M(B)) = 0$.

For (1), both $H^*(M(B); \mathbb{Z})$ and $G(B)_{\mathbb{Z}}$ are concentrated in even degrees $0, 2, 4, 6$ with unimodular pairings $H^2 \times H^4 \to \mathbb{Z}\omega$ (for $G(B)_{\mathbb{Z}}$, $((x, \phi), (y, \psi)) \mapsto \psi(x) + \phi(y)$ identifies $Y_{\mathbb{Z}} \oplus X_{\mathbb{Z}}^*$ with $H^*$), so the cup product $H^2 \times H^2 \to H^4 \cong H^*$ in both rings is uniquely determined by $(x, y) \mapsto \mu(x, y, \cdot)$; hence $H^*(M(B); \mathbb{Z}) \cong G(B)_{\mathbb{Z}}$ as graded rings. For (2), since $H^*(M(B); \mathbb{Z})$ and $A(B)_{\mathbb{Z}}$ are finitely generated free $\mathbb{Z}$-modules, the Universal Coefficient Theorem gives $H^*(M(B); K) \cong H^*(M(B); \mathbb{Z}) \otimes_{\mathbb{Z}} K \cong G(B)_{\mathbb{Z}} \otimes_{\mathbb{Z}} K \cong G(B_K)$ as graded $K$-algebras for every field $K$. Statement (3) is immediate from the explicit formulas for $B'$ and $\mu$. $\blacksquare$

---

### Theorem 1.3 ($\mathrm{TI}(\mathbb{Q})$-Completeness of Rational Homotopy Equivalence of Closed Simply Connected Smooth Spin $6$-Manifolds) [`PROVED-MOD-CITED`]
Represent closed simply connected smooth $6$-manifolds with torsion-free homology by their Wall/Jupp invariants $(H, \mu, w_2, p_1, b_3)$ (or by their rational cohomology algebras).
1. Rational homotopy equivalence $M_1 \simeq_{\mathbb{Q}} M_2$ of closed simply connected smooth $6$-manifolds is **polynomial-time equivalent to $\mathrm{TI}(\mathbb{Q})$**.
2. The problem is already **$\mathrm{TI}(\mathbb{Q})$-hard** on the subfamily of closed simply connected smooth **spin** $6$-manifolds with torsion-free homology, $b_3 = 0$, and $p_1 = 0$.

**Proof.**
By Neisendorfer–Miller (1978, Theorem 1) and Miller (1979), every closed simply connected $6$-manifold is rationally formal; hence, by Sullivan's rational homotopy theory, $M_1 \simeq_{\mathbb{Q}} M_2$ if and only if $H^*(M_1; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} H^*(M_2; \mathbb{Q})$.

*(Hardness):* Given an instance $(B_1, B_2)$ of $\mathrm{TI}(\mathbb{Q})$, compute the three flattening ranks of $B_1$ and $B_2$ by Gaussian elimination over $\mathbb{Q}$ and compress to concise bilinear maps of dimensions $(a_i, b_i, c_i)$. If $(a_1, b_1, c_1) \neq (a_2, b_2, c_2)$, output $(S^6, S^2 \times S^4)$; if both are zero, output $(S^6, S^6)$. Otherwise $a_1 = a_2 = a \ge 1$, $b_1 = b_2 = b \ge 1$, $c_1 = c_2 = c \ge 1$. Multiply $B_1, B_2$ by positive integers $d_1, d_2$ to obtain integral bilinear maps $\widetilde{B}_1, \widetilde{B}_2 \colon \mathbb{Z}^a \times \mathbb{Z}^b \to \mathbb{Z}^c$ with $(\widetilde{B}_i)_{\mathbb{Q}} = d_i B_i \cong_{\mathrm{TI}(\mathbb{Q})} B_i$. By Theorem 1.2 and ungraded Gorenstein $\mathrm{TI}$-completeness over $\mathbb{Q}$ (Theorem 1.2 of the companion ungraded Gorenstein note),
$$B_1 \cong_{\mathrm{TI}(\mathbb{Q})} B_2 \iff (\widetilde{B}_1)_{\mathbb{Q}} \cong_{\mathrm{TI}(\mathbb{Q})} (\widetilde{B}_2)_{\mathbb{Q}} \iff G(\widetilde{B}_1)_{\mathbb{Q}} \cong_{\mathrm{Alg}} G(\widetilde{B}_2)_{\mathbb{Q}} \iff M(\widetilde{B}_1) \simeq_{\mathbb{Q}} M(\widetilde{B}_2).$$

*(Upper bound):* Let $M_1, M_2$ be any two closed simply connected smooth $6$-manifolds. Since $H^1 = H^5 = 0$, $H^3 \cdot H^2 = H^3 \cdot H^4 = 0$, and $H^3 \times H^3 \to H^6 = \mathbb{Q}\omega$ is a nondegenerate symplectic form admitting a similitude of every multiplier $\lambda \in \mathbb{Q}^\times$, we have
$$H^*(M_1; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} H^*(M_2; \mathbb{Q}) \iff b_3(M_1) = b_3(M_2) \;\text{ and }\; H^{\mathrm{even}}(M_1; \mathbb{Q}) \cong_{\mathrm{gr\text{-}Alg}} H^{\mathrm{even}}(M_2; \mathbb{Q}).$$
Since $H^{\mathrm{even}}(M_i; \mathbb{Q})$ is a socle-degree-$3$ commutative split local Poincaré duality $\mathbb{Q}$-algebra, Lemma 1.1 shows that graded isomorphism coincides with **ungraded** $\mathbb{Q}$-algebra isomorphism, which reduces in polynomial time to $\mathrm{TI}(\mathbb{Q})$ (via the multiplication-tensor reduction of Theorem 1.2(2) of the companion ungraded Gorenstein note). $\blacksquare$

---

### Theorem 1.4 ($\mathrm{TI}(\mathbb{F}_p)$-Completeness of Mod-$p$ Cohomology Rings and $\mathcal{A}_p$-Algebras for Every Prime $p$) [`PROVED-MOD-CITED`]
Let $p$ be **any fixed prime (including $p = 2$ and $p = 3$)**. For closed simply connected smooth spin $6$-manifolds with torsion-free homology (represented by their Wall invariants):
1. Graded mod-$p$ cohomology-ring isomorphism $H^*(M_1; \mathbb{F}_p) \cong_{\mathrm{gr\text{-}Alg}} H^*(M_2; \mathbb{F}_p)$ is **$\mathrm{TI}(\mathbb{F}_p)$-complete** (and already $\mathrm{TI}(\mathbb{F}_p)$-hard on the $b_3 = 0, p_1 = 0$ family, where graded and ungraded ring isomorphism coincide by Lemma 1.1).
2. On the spin, $b_3 = 0$, torsion-free family, mod-$p$ cohomology-ring isomorphism coincides with isomorphism as **unstable algebras over the mod-$p$ Steenrod algebra $\mathcal{A}_p$**; hence $\mathcal{A}_p$-algebra isomorphism of closed simply connected smooth spin $6$-manifolds is also **$\mathrm{TI}(\mathbb{F}_p)$-complete** for every prime $p$.

**Proof.**
*(1)* For hardness: given concise bilinear maps $B_1, B_2$ over $\mathbb{F}_p$ of the same dimensions $(a, b, c)$, lift their structure constants from $\mathbb{F}_p$ to $\{0, \dots, p - 1\} \subset \mathbb{Z}$ to obtain integral bilinear maps $\widetilde{B}_1, \widetilde{B}_2$ with $(\widetilde{B}_i)_{\mathbb{F}_p} = B_i$. By Theorem 1.2(2) and ungraded Gorenstein $\mathrm{TI}$-completeness over $\mathbb{F}_p$ (valid in every characteristic, including $\operatorname{char} = 2$ and $\operatorname{char} = 3$),
$$B_1 \cong_{\mathrm{TI}(\mathbb{F}_p)} B_2 \iff G(B_1)_{\mathbb{F}_p} \cong_{\mathrm{Alg}} G(B_2)_{\mathbb{F}_p} \iff H^*(M(\widetilde{B}_1); \mathbb{F}_p) \cong H^*(M(\widetilde{B}_2); \mathbb{F}_p).$$
For the upper bound: on any closed simply connected $6$-manifold with torsion-free homology, $H^1 = H^5 = 0$, $H^3 \cdot H^2 = H^3 \cdot H^4 = 0$, and $H^3 \times H^3 \to H^6 = \mathbb{F}_p \omega$ is a nondegenerate alternating bilinear form (for $p = 2$, $x \cup x = \mathrm{Sq}^3(x) = \mathrm{Sq}^1 \mathrm{Sq}^2(x) = 0$ on $H^3$ since $H^5 = 0$), which admits a similitude of every multiplier $\lambda \in \mathbb{F}_p^\times$. Thus $H^*(M_1; \mathbb{F}_p) \cong_{\mathrm{gr\text{-}Alg}} H^*(M_2; \mathbb{F}_p)$ if and only if $b_3(M_1) = b_3(M_2)$ and $H^{\mathrm{even}}(M_1; \mathbb{F}_p) \cong_{\mathrm{gr\text{-}Alg}} H^{\mathrm{even}}(M_2; \mathbb{F}_p)$; applying Lemma 1.1 and the multiplication-tensor reduction places the problem in $\mathrm{TI}(\mathbb{F}_p)$.

*(2)* On a closed simply connected spin $6$-manifold $M$ with torsion-free homology and $b_3 = 0$, $H^{\mathrm{odd}}(M; \mathbb{F}_p) = 0$, so the Bockstein $\beta$ (and $\mathrm{Sq}^1$) vanishes identically. For $p = 2$, $\mathrm{Sq}^2 \colon H^4 \to H^6$ vanishes by Wu's formula since $w_2(M) = 0$, while $\mathrm{Sq}^2 \colon H^2 \to H^4$ is the cup square $x \mapsto x^2$, and $\mathrm{Sq}^k = 0$ for all $k \ge 3$ on $H^{\le 6}$ by instability. For $p = 3$, $\mathcal{P}^1 \colon H^2 \to H^6$ is the cup cube $x \mapsto x^3$ and all higher $\mathcal{P}^k$ vanish by instability. For $p \ge 5$, $\deg \mathcal{P}^1 = 2(p - 1) \ge 8 > 6$, so all positive-degree Steenrod operations vanish. Thus, for every prime $p$, the entire $\mathcal{A}_p$-action on $H^*(M; \mathbb{F}_p)$ is canonically determined by the ring structure. $\blacksquare$

---

### Corollary 1.5 (Sharp Integral-vs-Rational/Mod-$p$ Complexity Contrast) [`PROVED-MOD-CITED`]
For closed simply connected smooth (spin or non-spin) $6$-manifolds with torsion-free homology represented by their Wall/Jupp invariants:
- **Diffeomorphism** and **homeomorphism** (both oriented and unoriented) are **decidable**;
- **Rational homotopy equivalence** is **$\mathrm{TI}(\mathbb{Q})$-complete** (whose decidability is open);
- **Mod-$p$ cohomology-ring isomorphism** is **$\mathrm{TI}(\mathbb{F}_p)$-complete** for every prime $p$.

**Proof.**
By Wall (1966, Theorem 5) in the spin case and Jupp (1973, Theorem 1) / Žubr (1975) in general, oriented diffeomorphism (and homeomorphism) of closed simply connected smooth $6$-manifolds with torsion-free homology is equivalent to $b_3(M_1) = b_3(M_2)$ together with the existence of $g \in \mathrm{GL}_n(\mathbb{Z})$ carrying $(\mu_1, p_1(M_1), w_2(M_1))$ to $(\mu_2, p_1(M_2), w_2(M_2))$ (and unoriented diffeomorphism allows simultaneous negation of $(\mu_1, p_1(M_1))$). For the spin case ($w_2 = 0$), this is an orbit problem for the arithmetic group $\mathrm{GL}_n(\mathbb{Z})$ in the rational representation $\operatorname{Sym}^3((\mathbb{Q}^n)^*) \oplus (\mathbb{Q}^n)^*$ of $\mathrm{GL}_n$; in the non-spin case, $w_2 \in H/2H$ is preserved by a finite-index congruence subgroup of $\mathrm{GL}_n(\mathbb{Z})$ (or by checking finitely many cosets of $\Gamma(2)$). By Grunewald–Segal (1980, Theorem A), every such arithmetic-group orbit problem is decidable. The remaining two claims are Theorems 1.3 and 1.4. $\blacksquare$

---

## 2. Chiral Star-Graph $11$-Manifolds and Sharp Bundle Obstructions for Asymmetric c.e. Mapping Degree Sets

Companion-paper theorem `F:t:ce` proves that every c.e. subset $A \subseteq \mathbb{Z}$ with $0 \in A$ that is **symmetric** ($A = -A$) or **one-signed** ($A \subseteq \mathbb{Z}_{\ge 0}$ or $A \subseteq \mathbb{Z}_{\le 0}$) occurs as the mapping degree set $D(M, N)$ of closed oriented connected $8$-manifolds $M, N$, leaving the **asymmetric two-signed** case (and even $\mathbb{Z}_{\le 1}$) open (`F:r:ceopen`, `F:q:ce`). We analyze why every natural torus-bundle extension of `F:t:bundle` hits a sharp algebraic obstruction, construct an aspherical chiral zero-simplicial-volume $11$-manifold $N^{11}$ via the star graph, and isolate the exact nonlinear barrier.

### Proposition 2.1 (Even-Torus Path Collapse) [`PROVED`]
Let $d = 2k \ge 4$ be even, let $Y^d$ be a closed oriented $d$-manifold, and let $\eta_1, \dots, \eta_{d-1} \in H^2(Y^d; \mathbb{Z})$. Then the path-constrained cup-product value set
$$S_{\mathrm{path}}(Y^d; \eta_1, \dots, \eta_{d-1}) := \Bigl\{\langle \xi_1 \cup \dots \cup \xi_d, [Y^d] \rangle : \xi_i \in H^1(Y^d; \mathbb{Z}),\; \xi_\ell \cup \xi_{\ell+1} = \eta_\ell \;\;(1 \le \ell \le d-1)\Bigr\}$$
contains **at most one element**, namely $\langle \eta_1 \cup \eta_3 \cup \dots \cup \eta_{2k-1}, [Y^d] \rangle$.

**Proof.**
For every solution $(\xi_1, \dots, \xi_{2k})$, associativity of the cup product gives
$$\xi_1 \cup \xi_2 \cup \xi_3 \cup \xi_4 \cup \dots \cup \xi_{2k-1} \cup \xi_{2k} = (\xi_1 \cup \xi_2) \cup (\xi_3 \cup \xi_4) \cup \dots \cup (\xi_{2k-1} \cup \xi_{2k}) = \eta_1 \cup \eta_3 \cup \dots \cup \eta_{2k-1},$$
which is independent of $(\xi_1, \dots, \xi_{2k})$. $\blacksquare$

### Proposition 2.2 (Odd-Torus Achirality Obstruction) [`PROVED`]
Let $d = 2k + 1 \ge 3$ be odd, let $P$ be any closed oriented manifold, and let $N \to P \times T^d$ be a principal $T^m$-bundle whose Euler classes $E_1, \dots, E_m \in H^2(P \times T^d; \mathbb{Z})$ have **no mixed $H^1(P) \otimes H^1(T^d)$ component**. Then $N$ admits an orientation-reversing self-diffeomorphism of degree $-1$, and therefore $D(M, N) = -D(M, N)$ is **symmetric** for every closed oriented manifold $M$.

**Proof.**
The diffeomorphism $g = (\mathrm{id}_P, -\mathrm{id}_{T^d}) \colon P \times T^d \to P \times T^d$ acts as $+1$ on $H^2(P)$ and as $(-1)^2 = +1$ on $H^2(T^d)$, so $g^* E_\ell = E_\ell$ for all $\ell = 1, \dots, m$. Hence $g$ lifts to a bundle diffeomorphism $\tau \colon N \to N$ with fibre matrix $I_m$, whose degree is $\det(I_m) \cdot \deg(\mathrm{id}_P) \cdot \deg(-\mathrm{id}_{T^d}) = (-1)^{2k+1} = -1$. Post-composing any map $M \to N$ with $\tau$ negates its degree. $\blacksquare$

---

### Mixed-Class Pinning on $9$-Manifolds: Symmetry Breaking vs. Collapse

Proposition 2.2 shows that breaking symmetry on $P \times T^3$ **requires** a mixed Euler class in $H^1(P) \otimes H^1(T^3)$. We prove that adding such a mixed class genuinely pins one variable $\xi_j = +\zeta_0$ with fixed sign—yet collapses the degree set to at most two elements for **every** choice of $j \in \{1, 2, 3\}$.

### Theorem 2.3 (Mixed-Class Pinning Rigidity and Collapse on $9$-Manifolds) [`PROVED-MOD-CITED`]
Let $Y$ be a closed oriented $3$-manifold with $H_1(Y; \mathbb{Z})$ free abelian, cup form $\mu_Y$ on $U = H^1(Y; \mathbb{Z})$, classes $\eta_1, \eta_2 \in H^2(Y; \mathbb{Z})$, and a nonzero class $\zeta_0 \in U$. Choose a closed orientable hyperbolic $3$-manifold $P$ with $\mathrm{Isom}(P) = 1$, $b_1(P) \ge 3$, and $\mathrm{vol}(P) > v_3 \|Y\|$ (which exists by `F:l:BL` / Belolipetsky–Lubotzky 2005, as the finite-index subgroups $A/M \le F_r$ have unbounded rank). Fix linearly independent $b_1, b_2, b_3 \in H^2(P; \mathbb{Z})$ and a nonzero primitive $a_0 \in H^1(P; \mathbb{Z})$. For any $j \in \{1, 2, 3\}$, let:
- $N_j^9$ be the principal $T^3$-bundle over $P \times T^3$ with Euler classes $E_1 = b_1 + t_1 t_2$, $E_2 = b_2 + t_2 t_3$, $E_3 = b_3 + a_0 t_j$;
- $M_j^9$ be the principal $T^3$-bundle over $P \times Y$ with Euler classes $e_1 = b_1 + \eta_1$, $e_2 = b_2 + \eta_2$, $e_3 = b_3 + a_0 \zeta_0$.

Then:
1. **(Exact pinning with fixed sign):**
   $$D(M_j^9, N_j^9) = \{0\} \cup \Bigl\{\mu_Y(\xi_1, \xi_2, \xi_3) : \xi_i \in U,\; \xi_1 \cup \xi_2 = \eta_1,\; \xi_2 \cup \xi_3 = \eta_2,\; \xi_j = +\zeta_0\Bigr\}.$$
2. **(Universal collapse):** For **every** $j \in \{1, 2, 3\}$, $|D(M_j^9, N_j^9)| \le 2$.

**Proof.**
*(1)* Let $\Gamma = \pi_1(N_j^9)$, a central extension of $Q \times \mathbb{Z}^3$ ($Q = \pi_1 P$) by $\mathbb{Z}^3$. An element over $(\gamma, v) \in Q \times \mathbb{Z}^3$ centralizing a finite-index subgroup of $\Gamma$ has $\gamma = 1$ (since $Q$ is torsion-free non-elementary hyperbolic), and its commutators with lifts of $(1, w)$ ($w \in \mathbb{Z}^3$) in the first two fibre coordinates are $(v_1 w_2 - v_2 w_1, v_2 w_3 - v_3 w_2)$ (as $a_0 t_j$ vanishes on $\{1\} \times \mathbb{Z}^3$), forcing $v = 0$. Hence the centralizer is the fibre $\mathbb{Z}^3$.

Since $e_1, e_2, e_3$ restrict to the linearly independent classes $b_1, b_2, b_3$ on $P \times \{\mathrm{pt}\}$, the transgression $H^1(T^3) \to H^2(P \times Y)$ is injective. Exactly as in `F:t:bundle`, every map $f \colon M_j^9 \to N_j^9$ of nonzero degree is homotopic to a bundle map covering $g = (h, x) \colon P \times Y \to P \times T^3$ with fibre matrix $K = (k_{\ell m}) \in M_3(\mathbb{Z})$ satisfying $g^* E = K e$ and $\deg f = (\det K) \cdot \deg g$. By $\mathrm{vol}(P) > v_3 \|Y\|$ and $\mathrm{Isom}(P) = 1$ (Gromov's inequality and Mostow rigidity), $\deg g \neq 0$ forces $h \simeq \mathrm{pr}_P$ (of degree $+1$), so with fixed product orientations $\deg g = +\mu_Y(\xi_1, \xi_2, \xi_3)$ where $x_i = a_i + \xi_i \in H^1(P) \oplus H^1(Y)$ and $\xi_1, \xi_2, \xi_3$ are linearly independent over $\mathbb{Q}$.

Comparing the $H^1(P) \otimes H^1(Y)$ Künneth component of $g^* E = K e$ (no $\operatorname{Tor}$ terms since $H^1$ is free):
- Row 3 gives $a_0 \otimes \xi_j = k_{33} a_0 \otimes \zeta_0$, so $\xi_j = k_{33}\zeta_0$ with $k_{33} \neq 0$ (as $\xi_j \neq 0$). In particular, $\zeta_0$ and the other two $\xi_i$'s are linearly independent over $\mathbb{Q}$.
- If $j = 1$: Row 1 gives $a_1 \otimes \xi_2 - (k_{33} a_2 + k_{13} a_0) \otimes \zeta_0 = 0$ (so $a_1 = 0$), and Row 2 gives $a_2 \otimes \xi_3 - a_3 \otimes \xi_2 - k_{23} a_0 \otimes \zeta_0 = 0$ (so $a_2 = a_3 = 0$).
- If $j = 3$: symmetrically, Row 2 gives $a_3 = 0$ and Row 1 gives $a_1 = a_2 = 0$.
- If $j = 2$: Row 1 gives $(k_{33} a_1 - k_{13} a_0) \otimes \zeta_0 - a_2 \otimes \xi_1 = 0$, forcing $a_2 = 0$ (and $k_{33} a_1 = k_{13} a_0$); Row 2 gives $-(k_{33} a_3 + k_{23} a_0) \otimes \zeta_0 = 0$.

In all three cases, $a_1 a_2 = a_2 a_3 = a_0 a_j = 0$ in $H^2(P)$! Thus the $H^2(P)$ component of $g^* E = K e$ is simply $b_\ell = \sum_{m=1}^3 k_{\ell m} b_m$ ($\ell = 1, 2, 3$), forcing $K = I_3$ (hence $\det K = +1$, $k_{33} = +1$, and $a_1 = a_2 = a_3 = 0$). The remaining equations are $\xi_1 \cup \xi_2 = \eta_1$, $\xi_2 \cup \xi_3 = \eta_2$, and $\xi_j = +\zeta_0$, with $\deg f = +\mu_Y(\xi_1, \xi_2, \xi_3)$. Conversely, every such triple $(\xi_1, \xi_2, \xi_3)$ gives a bundle map covering $(\mathrm{pr}_P, \xi)$ with $K = I_3$ and degree $+\mu_Y(\xi_1, \xi_2, \xi_3)$.

*(2)* Let $(\xi_1, \xi_2, \xi_3)$ and $(\xi'_1, \xi'_2, \xi'_3)$ be any two solutions in (1):
- For $j = 1$: $\mu_Y(\zeta_0, \xi_2, \xi_3) = \langle \zeta_0 \cup (\xi_2 \cup \xi_3), [Y] \rangle = \langle \zeta_0 \cup \eta_2, [Y] \rangle$ is constant.
- For $j = 3$: $\mu_Y(\xi_1, \xi_2, \zeta_0) = \langle (\xi_1 \cup \xi_2) \cup \zeta_0, [Y] \rangle = \langle \eta_1 \cup \zeta_0, [Y] \rangle$ is constant.
- For $j = 2$: $(\xi'_1 - \xi_1) \cup \zeta_0 = 0$ and $\zeta_0 \cup (\xi'_3 - \xi_3) = 0$, so
  $$\mu_Y(\xi'_1, \zeta_0, \xi'_3) - \mu_Y(\xi_1, \zeta_0, \xi_3) = \langle (\xi'_1 - \xi_1) \cup \zeta_0 \cup \xi'_3, [Y] \rangle + \langle \xi_1 \cup \zeta_0 \cup (\xi'_3 - \xi_3), [Y] \rangle = 0.$$
Hence the nonzero value set in (1) has cardinality $\le 1$, so $|D(M_j^9, N_j^9)| \le 2$. $\blacksquare$

---

### Chiral Star-Graph $11$-Manifolds and Linear-Family Rigidity

To escape both Proposition 2.1 (even-torus path collapse) and Proposition 2.2 (odd-torus achirality), we pass to an **even** base torus $T^4$ with a **star-graph** system of Euler classes $E_1 = b_1 + t_1 t_2, E_2 = b_2 + t_1 t_3, E_3 = b_3 + t_1 t_4$.

### Theorem 2.4 (Star-Graph $11$-Manifolds and Chiral Zero-Simplicial-Volume Inflexibility) [`PROVED-MOD-CITED`]
Let $Y^4$ be a closed oriented $4$-manifold with $H_1(Y^4; \mathbb{Z})$ free abelian, quadruple cup form $\mu_Y \colon \Lambda^4 H^1(Y^4; \mathbb{Z}) \to \mathbb{Z}$, and $\eta_1, \eta_2, \eta_3 \in H^2(Y^4; \mathbb{Z})$. Choose a closed orientable hyperbolic $4$-manifold $P^4$ with $\mathrm{Isom}(P^4) = 1$, $\mathrm{vol}(P^4) > v_4 \|Y^4\|$, and $b_2(P^4) \ge 3$ (which exists by Belolipetsky–Lubotzky 2005, Theorem 1.1, since $\mathrm{vol}(P^4)$ is unbounded and Chern–Gauss–Bonnet gives $b_2(P^4) = \chi(P^4) + 2b_1(P^4) - 2 \ge \frac{3}{4\pi^2}\mathrm{vol}(P^4) - 2$). Fix linearly independent $b_1, b_2, b_3 \in H^2(P^4; \mathbb{Z})$, and let:
- $N^{11}$ be the principal $T^3$-bundle over $P^4 \times T^4$ with Euler classes $E_1 = b_1 + t_1 t_2$, $E_2 = b_2 + t_1 t_3$, $E_3 = b_3 + t_1 t_4$;
- $M^{11}$ be the principal $T^3$-bundle over $P^4 \times Y^4$ with Euler classes $e_\ell = b_\ell + \eta_\ell$ ($\ell = 1, 2, 3$).

Then:
1. $D(M^{11}, N^{11}) = \{0\} \cup S_{\mathrm{star}}(Y^4; \eta_1, \eta_2, \eta_3)$, where
   $$S_{\mathrm{star}}(Y^4; \eta_1, \eta_2, \eta_3) := \Bigl\{\mu_Y(\xi_1, \xi_2, \xi_3, \xi_4) : \xi_i \in H^1(Y^4; \mathbb{Z}),\; \xi_1 \cup \xi_2 = \eta_1,\; \xi_1 \cup \xi_3 = \eta_2,\; \xi_1 \cup \xi_4 = \eta_3\Bigr\}.$$
2. Taking $Y^4 = T^4$ with $\eta_1 = t_1 t_2, \eta_2 = t_1 t_3, \eta_3 = t_1 t_4$ yields $M^{11} = N^{11}$, showing that $N^{11}$ is a closed, oriented, **aspherical**, **chiral**, **inflexible** $11$-manifold with **vanishing simplicial volume** ($\|N^{11}\| = 0$) and $D(N^{11}, N^{11}) = \{0, 1\}$.

**Proof.**
*(1)* Let $\Gamma = \pi_1(N^{11})$, a central extension of $Q \times \mathbb{Z}^4$ ($Q = \pi_1 P^4$) by $\mathbb{Z}^3$. An element over $(\gamma, v) \in Q \times \mathbb{Z}^4$ centralizing a finite-index subgroup of $\Gamma$ has $\gamma = 1$ (since $Q$ is torsion-free non-elementary hyperbolic), and its commutators with lifts of $(1, w)$ ($w \in \mathbb{Z}^4$) are $(v_1 w_2 - v_2 w_1, v_1 w_3 - v_3 w_1, v_1 w_4 - v_4 w_1)$, which vanish on a finite-index lattice of $w \in \mathbb{Z}^4$ only when $v = 0$. Thus the centralizer is the fibre $\mathbb{Z}^3$.

Since $e_1, e_2, e_3$ are linearly independent over $\mathbb{Q}$, every nonzero-degree map $f \colon M^{11} \to N^{11}$ is homotopic to a bundle map covering $g = (h, x) \colon P^4 \times Y^4 \to P^4 \times T^4$ with fibre matrix $K \in M_3(\mathbb{Z})$ satisfying $g^* E = K e$ and $\deg f = (\det K) \cdot \deg g$. For $h \colon P^4 \times Y^4 \to P^4$: if $h_*(Q \times 1) = 1$, then $h \simeq h' \circ \mathrm{pr}_Y$ with $h' \colon Y^4 \to P^4$, and Gromov's inequality $\|P^4\| = \mathrm{vol}(P^4)/v_4 > \|Y^4\|$ forces $\deg h' = 0$, so $h^*(\omega_{P^4}) = 0$ and $\deg g = 0$; if $h_*(Q \times 1)$ is cyclic nontrivial, $h$ factors through $S^1$ and $\deg g = 0$; otherwise $h_*(1 \times \pi_1 Y^4) = 1$, $h \simeq \sigma \circ \mathrm{pr}_P$, and by Mostow rigidity (in dimension $4$), Hopfianness of hyperbolic groups (Sela 1999), and $\mathrm{Isom}(P^4) = 1$, $\deg \sigma \neq 0$ forces $h \simeq \mathrm{pr}_P$ (degree $+1$) and $\deg g = +\mu_Y(\xi_1, \xi_2, \xi_3, \xi_4)$, with $\xi_1, \xi_2, \xi_3, \xi_4 \in H^1(Y^4; \mathbb{Z})$ linearly independent over $\mathbb{Q}$.

Comparing Künneth components of $g^* E = K e$ (no $\operatorname{Tor}$ terms as $H^1$ is free):
- $H^1(P^4) \otimes H^1(Y^4)$: $a_1 \otimes \xi_j - a_j \otimes \xi_1 = 0$ for $j = 2, 3, 4$, forcing $a_1 = a_2 = a_3 = a_4 = 0$ by linear independence of $\xi_1, \dots, \xi_4$;
- $H^2(P^4)$: $b_\ell = \sum_{m=1}^3 k_{\ell m} b_m$, forcing $K = I_3$ (and $\det K = +1$);
- $H^2(Y^4)$: $\xi_1 \cup \xi_2 = \eta_1$, $\xi_1 \cup \xi_3 = \eta_2$, $\xi_1 \cup \xi_4 = \eta_3$.

Conversely, every solution $(\xi_1, \xi_2, \xi_3, \xi_4)$ gives a bundle map covering $(\mathrm{pr}_P, \xi)$ with $K = I_3$ and degree $+\mu_Y(\xi_1, \xi_2, \xi_3, \xi_4)$.

*(2)* Since $N^{11}$ is a principal $T^3$-bundle over the aspherical manifold $P^4 \times T^4$, $N^{11}$ is aspherical and has a free $S^1$-action, hence $\|N^{11}\| = 0$ (Yano 1982 / Gromov 1982). On $Y^4 = T^4$ with $\eta_1 = t_1 t_2, \eta_2 = t_1 t_3, \eta_3 = t_1 t_4$: $\xi_1 \in \operatorname{span}(t_1, t_2) \cap \operatorname{span}(t_1, t_3) = \mathbb{Z} t_1$, so $\xi_1 = \varepsilon t_1$ ($\varepsilon \in \mathbb{Z} \setminus \{0\}$); then $\varepsilon t_1 \wedge \xi_j = t_1 \wedge t_j$ forces $\varepsilon = \pm 1$ and $\xi_j = \varepsilon t_j + c_j t_1$ ($j = 2, 3, 4$), giving $\xi_1 \wedge \xi_2 \wedge \xi_3 \wedge \xi_4 = \varepsilon^4 (t_1 \wedge t_2 \wedge t_3 \wedge t_4) = +1$. Thus $D(N^{11}, N^{11}) = \{0, 1\}$. $\blacksquare$

---

### Proposition 2.5 (Algebraic Non-Collapse vs. Linear-Family Rigidity for $S_{\mathrm{star}}$) [`PROVED`]
1. **Non-collapse:** In the graded-commutative quotient algebra $A^* := \Lambda^*(\mathbb{Z}^8) / (R)$ where $R = \operatorname{span}(e_1 e_2 - e_5 e_6,\; e_1 e_3 - e_5 e_7,\; e_1 e_4 - e_5 e_8) \subset \Lambda^2(\mathbb{Z}^8)$, the two solutions $(e_1, e_2, e_3, e_4)$ and $(e_5, e_6, e_7, e_8)$ satisfy the same star-graph equations $e_1 e_2 = e_5 e_6$, $e_1 e_3 = e_5 e_7$, $e_1 e_4 = e_5 e_8$ in $A^2$, yet $e_1 e_2 e_3 e_4$ and $e_5 e_6 e_7 e_8$ are **linearly independent** in $A^4$.
2. **Linear-family rigidity:** Let $H^*$ be any graded-commutative ring, and let $\xi_i(t) = a_i + t b_i \in H^1$ ($i = 1, 2, 3, 4$) be any $1$-parameter linear family such that $\xi_1(t) \xi_j(t)$ is independent of $t$ for $j = 2, 3, 4$. Then
   $$\xi_1(t)\xi_2(t)\xi_3(t)\xi_4(t) = a_1 a_2 a_3 a_4 + (2\, a_1 a_2 b_3 a_4)\, t$$
   is **at most linear in $t$** with even slope (its $t^2$-term vanishes identically).

**Proof.**
*(1)* Assign weights $w(e_1) = 1$, $w(e_2) = w(e_3) = w(e_4) = 0$, $w(e_5) = 0$, $w(e_6) = w(e_7) = w(e_8) = 1$ to the generators of $\Lambda^*(\mathbb{Z}^8)$. All three generators of $R$ are homogeneous of weight $1$, so the ideal $(R)$ is homogeneous with respect to $w$, and $A^4$ inherits a weight grading. In $A^4$, $e_1 e_2 e_3 e_4$ has weight $1$ while $e_5 e_6 e_7 e_8$ has weight $3$; neither vanishes because the quotient $\Lambda^*(\mathbb{Z}^8) \to \Lambda^*(\mathbb{Z}^4)$ sending $e_i, e_{i+4} \mapsto t_i$ ($1 \le i \le 4$) annihilates $R$ and maps both to $t_1 t_2 t_3 t_4 \neq 0$. Hence they are linearly independent in $A^4$.

*(2)* Equating the $t^1$ and $t^2$ coefficients of $(a_1 + t b_1)(a_j + t b_j) = a_1 a_j$ yields
$$(\ast)\quad a_1 b_j + b_1 a_j = 0, \qquad (\ast\ast)\quad b_1 b_j = 0 \qquad (j = 2, 3, 4).$$
Since $\xi_1(t)\xi_2(t) = a_1 a_2$, we have $\xi_1(t)\xi_2(t)\xi_3(t)\xi_4(t) = a_1 a_2 a_3 a_4 + t(a_1 a_2 a_3 b_4 + a_1 a_2 b_3 a_4) + t^2(a_1 a_2 b_3 b_4)$. Using graded-commutativity of degree-$1$ elements together with $(\ast)$ and $(\ast\ast)$:
- $a_1 a_2 b_3 b_4 = -(a_1 b_3)(a_2 b_4) = (b_1 a_3)(a_2 b_4) = (b_1 b_4)(a_3 a_2) = 0$;
- $a_1 a_2 a_3 b_4 = (a_1 b_4)(a_2 a_3) = -(b_1 a_4)(a_2 a_3) = -(b_1 a_3)(a_4 a_2) = (a_1 b_3)(a_4 a_2) = a_1 a_2 b_3 a_4$.

Thus the $t^2$-term vanishes identically and the $t^1$-term equals $2\, a_1 a_2 b_3 a_4$. $\blacksquare$

### Proposition 2.6 (Self-Map Obstruction for Sumset Realization of $\mathbb{Z}_{\le 1}$) [`PROVED`]
Suppose $N$ is a closed oriented $n$-manifold ($n \ge 3$) with $\pi_{n-1}(N) = 0$ admitting closed oriented $n$-manifolds $M_1, M_2$ with $D(M_1, N) = \{0, 1\}$ and $D(M_2, N) = \mathbb{Z}_{\le 0}$ (so that $D(M_1 \# M_2, N) = \{0, 1\} + \mathbb{Z}_{\le 0} = \mathbb{Z}_{\le 1}$ by `CMV24`, Lemma 3.1). Then $N$ must simultaneously satisfy:
1. $D(N, N) = \{0, 1\}$ ($N$ is chiral and inflexible);
2. $\|N\| = 0$ (vanishing simplicial volume).

**Proof.**
If $\phi \colon N \to N$ has degree $d \notin \{0, 1\}$ and $f \colon M_1 \to N$ has degree $1$, then $\phi \circ f \colon M_1 \to N$ has degree $d \notin \{0, 1\}$, contradicting $D(M_1, N) = \{0, 1\}$; this gives (1). For (2), if $\|N\| > 0$, then by Gromov's inequality $|\deg g| \le \|M_2\| / \|N\|$ for all $g \colon M_2 \to N$, contradicting the infinitude of $D(M_2, N) = \mathbb{Z}_{\le 0}$. $\blacksquare$

> **Remark 2.7 (Status of Asymmetric Two-Signed c.e. Mapping Degree Sets)** [`OPEN`]
> Theorem 2.4 produces an explicit target $N^{11}$ satisfying both necessary conditions (1) and (2) of Proposition 2.6 (and with $\pi_{10}(N^{11}) = 0$ by asphericity), while Propositions 2.1, 2.2, 2.5 and Theorem 2.3 rule out path-graph, odd-torus, mixed-pinning, and linear-family constructions of $\mathbb{Z}_{\le 1}$. Determining whether there exists a closed oriented $4$-manifold $Y^4$ with $S_{\mathrm{star}}(Y^4; \eta_1, \eta_2, \eta_3) = \mathbb{Z}_{\le 1}$ (or more generally $H(T) = \{0\} \cup T \cup \mathbb{Z}_{<0}$ for every c.e. $T \subseteq \mathbb{Z}_{>0}$, which by `F:r:ceopen` would realize **every** c.e. set $A \ni 0$) remains `OPEN`.

---

## References
- M. Belolipetsky and A. Lubotzky (2005), *Finite groups and hyperbolic manifolds*, Invent. Math. **162**, 459–472.
- M. Gromov (1982), *Volume and bounded cohomology*, Publ. Math. IHÉS **56**, 5–99.
- F. Grunewald and D. Segal (1980), *Some general algorithms. I: Arithmetic groups*, Ann. of Math. **112**, 531–583.
- P. E. Jupp (1973), *Classification of certain $6$-manifolds*, Proc. Cambridge Philos. Soc. **73**, 293–300.
- T. J. Miller (1979), *On the formality of $(k-1)$-connected compact manifolds of dimension less than or equal to $4k - 2$*, Illinois J. Math. **23**, 253–258.
- J. Neisendorfer and T. Miller (1978), *Formal and coformal spaces*, Illinois J. Math. **22**, 565–580.
- Z. Sela (1999), *Endomorphisms of hyperbolic groups I: The Hopf property*, Topology **38**, 301–321.
- C. T. C. Wall (1966), *Classification problems in differential topology. V. On certain $6$-manifolds*, Invent. Math. **1**, 355–374.
- K. Yano (1982), *Gromov invariant and $S^1$-actions*, J. Fac. Sci. Univ. Tokyo Sect. IA Math. **29**, 493–501.
- A. V. Žubr (1975), *Classification of simply connected six-dimensional spinor manifolds*, Izv. Akad. Nauk SSSR Ser. Mat. **39**, 839–859.
