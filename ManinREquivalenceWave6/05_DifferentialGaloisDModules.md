# Differential Galois Theory, Gauss–Manin Connections, and Regular Holonomic $\mathcal{D}$-Modules for Wild Manin $R$-Equivalence

This chapter connects the wild Manin $R$-equivalence varieties $Y$ (`EightManinClassTheorems/EightManinClassTheorems.md`) and $Y_{\mathrm{univ}}$ (`UniversalManinREquivalence/UniversalRChains.md`) with three pillars of algebraic differential geometry: **Picard–Vessiot theory and Liouville's theorem**, **Gauss–Manin connections and Kashiwara's $\mathcal{D}$-module equivalence**, and **Deligne's Riemann–Hilbert correspondence for Tannakian categories of flat bundles**.

Together, the three theorems establish a sharp structural dichotomy:
1. The analytic uniformization linearizing the real Manin $R$-orbit on $E \colon y^2 = x^3 - 2$ is governed by a rank-$2$ unipotent differential system with maximal unipotent differential Galois group $\mathbb{G}_a(\mathbb{C})$ and a non-elementary solution (Theorem 1).
2. In stark contrast, the global differential-geometric invariants of the ambient varieties and the universal c.e. incidence family are completely blind to the arithmetically wild $R$-equivalence loci: the Gauss–Manin $\mathcal{D}$-modules of the c.e.-universal family $\pi_L \colon L \to E^2$ are globally trivial, and yet Kashiwara's $\mathcal{D}$-module pushforward $i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ faithfully recovers all of $H^*(E^2(\mathbb{C}), \mathbb{C})$ even where ordinary topological pushforward suffers massive collapse (Theorem 2).
3. Every algebraic vector bundle with integrable connection on $Y_{\mathbb{C}}$ (and $Y^N_{\mathbb{C}}$) is globally trivial, while on $Y_{\mathrm{univ},\mathbb{C}}$ the Tannakian category $\operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}})$ is equivalent via $\pi^*$ to $\operatorname{MIC}(C_{\mathbb{C}}^N)$ and therefore trivializes identically upon restriction to the entire exceptional fibre $Z_{\mathrm{univ},\mathbb{C}}$ and the marked elliptic curve $j(A_{\mathbb{C}})$ (Theorem 3).

---

## Theorem 1: Picard–Vessiot Group and Non-Elementarity of the Elliptic Logarithm Governing the Real Manin $R$-Orbit

### Statement

Let $E/\mathbb{Q}$ be the elliptic curve $y^2 = x^3 - 2$ with $P = (3,5) \in E(\mathbb{Q})$ of infinite order, which carries the real Manin $R$-orbit readout $U_{\mathbb{R}} \cap i(E^2(\mathbb{R})) = \{i(mP, m^2 P) : m \in \mathbb{Z}\}$ on $Y$ (`EightManinClassTheorems/EightManinClassTheorems.md`, §5–6 and Appendix). Let
$$K_E := \mathbb{C}(E) = \mathbb{C}(x)[y]/(y^2 - x^3 + 2)$$
be the complex function field of $E_{\mathbb{C}}$, equipped with the unique derivation $\partial = \frac{d}{dx}$ extending $\frac{d}{dx}$ on $\mathbb{C}(x)$ (so $\partial(x) = 1$ and $\partial(y) = \frac{3x^2}{2y}$). Consider the rank-$2$ unipotent linear differential system over $(K_E, \partial)$ governing the elliptic logarithm $u(Q) = \int_O^Q \frac{dx}{2y}$ (whose normalization $\phi(Q) = u(Q)/\omega_{\mathbb{R}} \pmod{\mathbb{Z}}$ linearizes $\{mP\}_{m \in \mathbb{Z}}$ to a dense rotation of $E(\mathbb{R}) \cong \mathbb{R}/\mathbb{Z}$):
$$\partial \mathbf{v} = A \mathbf{v}, \qquad A = \begin{pmatrix} 0 & \frac{1}{2y} \\ 0 & 0 \end{pmatrix} \in M_2(K_E).$$
Then:
1. The field of constants of $(K_E, \partial)$ is $C_{K_E} = \mathbb{C}$, and there exists a Picard–Vessiot extension $L = K_E(u)$ of $K_E$ for $\partial \mathbf{v} = A\mathbf{v}$ (unique up to $K_E$-differential isomorphism), where $\partial(u) = \frac{1}{2y}$.
2. The differential Galois group of $L/K_E$ is the $1$-dimensional additive group:
   $$\operatorname{Gal}_{\partial}(L/K_E) \cong \mathbb{G}_a(\mathbb{C}),$$
   and consequently $\operatorname{tr.deg}_{K_E}(L) = 1$ (so $u$ is transcendental over $\mathbb{C}(E)$).
3. Although $L/K_E$ is Liouvillian, $u$ is **non-elementary** over $K_E$: there exists no elementary differential extension $(M, \partial)/(K_E, \partial)$ with field of constants $C_M = \mathbb{C}$ containing an element $u$ with $\partial(u) = \frac{1}{2y}$.

### Sources Combined

- **Repo:** `EightManinClassTheorems/EightManinClassTheorems.md` (§5–6 and Appendix, "Matching internal and actual integers over the reals": the elliptic curve $E \colon y^2 = x^3 - 2$, $P = (3,5)$, and the real elliptic uniformization $E(\mathbb{R}) \cong \mathbb{R}/\omega_{\mathbb{R}}\mathbb{Z}$ turning the real Manin $R$-orbit into a dense subset driving the definability of $\mathbb{N} \subset \mathbb{R}$ and the $\Sigma^1_{s-1}$ / $\Sigma^1_1$ analytical completeness theorems).
- **Standard literature:** Kolchin, *Differential Algebra and Algebraic Groups* (1973); van der Put & Singer, *Galois Theory of Linear Differential Equations* (2003), Ch. 1 (existence, uniqueness, and Fundamental Theorem of Picard–Vessiot extensions); Rosenlicht, *Liouville's theorem on functions with elementary integrals*, Pacific J. Math. 24 (1968), 153–161.

### Proof

**Step 1 (Well-definedness of $\partial$ and constants $C_{K_E} = \mathbb{C}$).**
Since $K_E/\mathbb{C}(x)$ is a finite separable algebraic extension of characteristic $0$ defined by $F(x,y) = y^2 - x^3 + 2 = 0$ with $\frac{\partial F}{\partial y} = 2y \neq 0$ in $K_E$, the standard derivation $\frac{d}{dx}$ on $\mathbb{C}(x)$ extends uniquely to a derivation $\partial$ on $K_E$, determined by $\partial(x) = 1$ and $2y\,\partial(y) - 3x^2 = 0$, i.e. $\partial(y) = \frac{3x^2}{2y}$.

To determine the field of constants $C_{K_E} = \{f \in K_E : \partial(f) = 0\}$, let $f \in C_{K_E}$ and let $P(T) = T^n + a_{n-1}T^{n-1} + \dots + a_0 \in \mathbb{C}(x)[T]$ be the minimal polynomial of $f$ over $\mathbb{C}(x)$. Applying $\partial$ to $P(f) = 0$ and using $\partial(f) = 0$ yields
$$\partial(a_{n-1}) f^{n-1} + \dots + \partial(a_1) f + \partial(a_0) = 0.$$
By minimality of $\deg P = n$, we have $\partial(a_i) = 0$ for all $0 \le i \le n-1$. Since the constant field of $(\mathbb{C}(x), \frac{d}{dx})$ is $\mathbb{C}$, every $a_i$ lies in $\mathbb{C}$. Thus $f$ is algebraic over the algebraically closed field $\mathbb{C}$, so $f \in \mathbb{C}$. Hence $C_{K_E} = \mathbb{C}$.

Since $C_{K_E} = \mathbb{C}$ is algebraically closed of characteristic $0$, Kolchin's existence and uniqueness theorem (van der Put & Singer, Prop. 1.20) yields a Picard–Vessiot extension $L/K_E$ for $\partial \mathbf{v} = A\mathbf{v}$, unique up to $K_E$-differential isomorphism, with $C_L = \mathbb{C}$. A fundamental solution matrix has the form
$$U = \begin{pmatrix} 1 & u \\ 0 & 1 \end{pmatrix} \in \mathrm{GL}_2(L), \qquad \partial(u) = \frac{1}{2y},$$
so $L = K_E(u)$. (Note that over $E(\mathbb{R})$, $x^3 - 2 \ge 0 \iff x \ge 2^{1/3}$ defines a single real oval, and the real period $\omega_{\mathbb{R}} = \int_{2^{1/3}}^{\infty} \frac{dx}{\sqrt{x^3 - 2}} \in (0, \infty)$ converges at both endpoints since $(x^3-2)^{-1/2} = O((x-2^{1/3})^{-1/2})$ as $x \to 2^{1/3+}$ and $O(x^{-3/2})$ as $x \to \infty$.)

**Step 2 (Regularity and non-exactness of $\omega = \frac{dx}{2y}$ on $E_{\mathbb{C}}$).**
We claim that the meromorphic $1$-form $\omega := \frac{dx}{2y} \in \Omega^1_{K_E/\mathbb{C}}$ is everywhere regular (holomorphic) and nonvanishing on the smooth projective curve $E_{\mathbb{C}}$, and is not exact in $\Omega^1_{K_E/\mathbb{C}}$ (i.e. $\omega \neq df$ for every $f \in K_E$).

- *Affine regularity:* Differentiating $y^2 = x^3 - 2$ gives $2y\,dy = 3x^2\,dx$, so $\omega = \frac{dx}{2y} = \frac{dy}{3x^2}$ on the affine curve $E_{\mathbb{C}} \setminus \{O\}$. The locus $\{2y = 0\} \cap \{3x^2 = 0\}$ is empty on $y^2 = x^3 - 2$ (as $x = 0 \implies y^2 = -2 \neq 0$). Hence $\omega$ is regular and nonvanishing at every affine point of $E_{\mathbb{C}}$.
- *Regularity at infinity $O = [0:1:0]$:* In homogeneous coordinates $[X:Y:Z]$ where $Y^2 Z = X^3 - 2Z^3$, set $w = X/Y = x/y$ and $z = Z/Y = 1/y$ on the chart $Y \neq 0$, so $O$ corresponds to $(w,z) = (0,0)$ and the curve equation is $z(1 + 2z^2) = w^3$. Thus $t := -w = -x/y$ is a local uniformizer at $O$, with $z = -t^3(1 + O(t^6))$, whence $y = z^{-1} = -t^{-3}(1 + O(t^6))$ and $x = w/z = t^{-2}(1 + O(t^6))$. Differentiating gives $dx = -2t^{-3}(1 + O(t^6))\,dt$, so
  $$\omega = \frac{dx}{2y} = \frac{-2t^{-3}(1 + O(t^6))\,dt}{-2t^{-3}(1 + O(t^6))} = (1 + O(t^6))\,dt,$$
  which is regular and nonvanishing at $O$.
- *Non-exactness:* Suppose for contradiction that $\omega = df$ for some $f \in K_E$. If $f$ had a pole of order $n \ge 1$ at some point $Q \in E(\mathbb{C})$, then in a local uniformizer $s$ at $Q$, $f = c s^{-n} + O(s^{-n+1})$ with $c \neq 0$, so $df = (-nc s^{-n-1} + O(s^{-n}))\,ds$ would have a pole of order $n + 1 \ge 2$ at $Q$ (as $\operatorname{char}(\mathbb{C}) = 0$), contradicting the regularity of $\omega = df$ at $Q$. Thus $f$ has no poles on the smooth projective curve $E_{\mathbb{C}}$, so $f \in H^0(E_{\mathbb{C}}, \mathcal{O}_{E_{\mathbb{C}}}) = \mathbb{C}$ is constant. Then $\omega = df = 0$, contradicting $\omega \neq 0$.

**Step 3 (Computation of $\operatorname{Gal}_{\partial}(L/K_E)$).**
For any $\sigma \in \operatorname{Gal}_{\partial}(L/K_E)$, we have
$$\partial(\sigma(u) - u) = \sigma(\partial(u)) - \partial(u) = \sigma\!\left(\frac{1}{2y}\right) - \frac{1}{2y} = 0,$$
so $c(\sigma) := \sigma(u) - u \in C_L = \mathbb{C}$. For $\sigma, \tau \in \operatorname{Gal}_{\partial}(L/K_E)$,
$$c(\sigma \tau) = \sigma(\tau(u)) - u = \sigma(u + c(\tau)) - u = c(\sigma) + c(\tau),$$
and $c(\sigma) = 0 \implies \sigma(u) = u \implies \sigma = \mathrm{id}_L$ since $L = K_E(u)$. In matrix terms, $\sigma(U) = U \begin{pmatrix} 1 & c(\sigma) \\ 0 & 1 \end{pmatrix}$. Thus $\sigma \mapsto c(\sigma)$ embeds $\operatorname{Gal}_{\partial}(L/K_E)$ as a Zariski-closed subgroup of $\mathbb{G}_a(\mathbb{C})$.

In characteristic $0$, the only Zariski-closed subgroups of $\mathbb{G}_a(\mathbb{C})$ are $\{0\}$ and $\mathbb{G}_a(\mathbb{C})$ (any proper closed subset of $\mathbb{A}^1_{\mathbb{C}}$ is finite, and $(\mathbb{C}, +)$ has no nontrivial finite subgroups). If $\operatorname{Gal}_{\partial}(L/K_E) = \{0\}$, then by the Fundamental Theorem of Picard–Vessiot theory $L = L^{\operatorname{Gal}_{\partial}(L/K_E)} = K_E$, so $u \in K_E$ and $du = \partial(u)\,dx = \frac{dx}{2y} = \omega$, contradicting Step 2. Therefore
$$\operatorname{Gal}_{\partial}(L/K_E) \cong \mathbb{G}_a(\mathbb{C}),$$
and by the dimension theorem of Picard–Vessiot theory, $\operatorname{tr.deg}_{K_E}(L) = \dim \operatorname{Gal}_{\partial}(L/K_E) = 1$.

**Step 4 (Non-elementarity of $u$ over $K_E$).**
Suppose for contradiction that there exists an elementary differential extension $(M, \partial)/(K_E, \partial)$ with $C_M = \mathbb{C}$ containing an element $u$ with $\partial(u) = \frac{1}{2y}$. By Liouville's theorem in Rosenlicht's algebraic form (Rosenlicht 1968), there exist $v_0 \in K_E$, constants $c_1, \dots, c_r \in \mathbb{C}$, and nonzero elements $v_1, \dots, v_r \in K_E^\times$ such that
$$\frac{1}{2y} = \partial(v_0) + \sum_{j=1}^r c_j \frac{\partial(v_j)}{v_j}.$$
Multiplying by $dx$ in $\Omega^1_{K_E/\mathbb{C}}$ gives
$$\omega = dv_0 + \sum_{j=1}^r c_j \frac{dv_j}{v_j}. \tag{$\ast$}$$

Let $e_1, \dots, e_s \in \mathbb{C}$ be a $\mathbb{Q}$-basis of the finite-dimensional $\mathbb{Q}$-vector space $\operatorname{span}_{\mathbb{Q}}\{c_1, \dots, c_r\} \subset \mathbb{C}$. Clearing a common positive integer denominator $M \in \mathbb{Z}_{>0}$, write $M c_j = \sum_{\ell=1}^s n_{j\ell} e_\ell$ with $n_{j\ell} \in \mathbb{Z}$, and set
$$w_\ell := \prod_{j=1}^r v_j^{n_{j\ell}} \in K_E^\times \qquad (\ell = 1, \dots, s).$$
Then
$$M \sum_{j=1}^r c_j \frac{dv_j}{v_j} = \sum_{\ell=1}^s e_\ell \sum_{j=1}^r n_{j\ell} \frac{dv_j}{v_j} = \sum_{\ell=1}^s e_\ell \frac{dw_\ell}{w_\ell}.$$
Now take residues of $(\ast)$ at an arbitrary closed point $Q \in E(\mathbb{C})$. Since $\omega$ is regular at $Q$, $\operatorname{Res}_Q(\omega) = 0$. Since $dv_0$ is exact, $\operatorname{Res}_Q(dv_0) = 0$ (in a local uniformizer $s$ at $Q$, the coefficient of $s^{-1}\,ds$ in $d(\sum_k a_k s^k)$ is $0 \cdot a_0 = 0$). Finally, $\operatorname{Res}_Q\!\left(\frac{dw_\ell}{w_\ell}\right) = \operatorname{ord}_Q(w_\ell) \in \mathbb{Z}$. Multiplying $(\ast)$ by $M$ and taking $\operatorname{Res}_Q$ therefore yields
$$0 = \sum_{\ell=1}^s e_\ell \operatorname{ord}_Q(w_\ell) \qquad \text{for every } Q \in E(\mathbb{C}).$$
Since $\operatorname{ord}_Q(w_\ell) \in \mathbb{Z} \subset \mathbb{Q}$ and $e_1, \dots, e_s$ are $\mathbb{Q}$-linearly independent in $\mathbb{C}$, it follows that $\operatorname{ord}_Q(w_\ell) = 0$ for all $\ell \in \{1, \dots, s\}$ and all $Q \in E(\mathbb{C})$. Hence each $w_\ell$ has no zeros or poles on $E_{\mathbb{C}}$, so $w_\ell \in H^0(E_{\mathbb{C}}, \mathcal{O}_{E_{\mathbb{C}}})^\times = \mathbb{C}^\times$ is constant, whence $dw_\ell = 0$. Substituting back into $(\ast)$ gives
$$\omega = dv_0,$$
contradicting Step 2. Thus no such elementary extension $M$ exists. $\blacksquare$

### Why New

In `EightManinClassTheorems/EightManinClassTheorems.md`, the real elliptic uniformization of $E \colon y^2 = x^3 - 2$ is used purely as a topological Lie-group isomorphism $E(\mathbb{R}) \cong S^1$ to obtain density of $\{x(mP)\}_{m \ge 1}$ in $(2,3)$, without analyzing its differential-algebraic complexity. Theorem 1 characterizes the exact differential Galois group ($\mathbb{G}_a(\mathbb{C})$) and proves non-elementarity of the underlying elliptic logarithm ODE over $\mathbb{C}(E)$ by a purely algebraic residue-and-$\mathbb{Q}$-basis argument, pinpointing the exact level in the differential-algebraic hierarchy (Liouvillian of transcendence degree $1$, yet non-elementary) at which the real Manin $R$-orbit linearizer lives.

### Weakest Step

Part 3 relies on Rosenlicht's algebraic form of Liouville's theorem (1968) as a standard external input. Moreover, as a theorem of differential Galois theory over the function field $\mathbb{C}(E)$, Theorem 1 proves *functional* transcendence and non-elementarity of $u$ over $\mathbb{C}(E)$, not *numerical* transcendence of the specialized value $u(P)$ or $\phi(P) = u(P)/\omega_{\mathbb{R}}$ at $P = (3,5)$ (which requires Diophantine transcendence theory, e.g. Schneider's theorem).

---

## Theorem 2: Total Gauss–Manin Blindness of the Universal Incidence Family $L \to E^2$ and Kashiwara $\mathcal{D}$-Module Faithfulness vs. Topological Collapse

### Statement

Let $Y/\mathbb{Q}$ (of dimension $d_Y > 4$), the closed embedding $i \colon E^2 \hookrightarrow Y$, and the smooth proper family $\pi_L \colon L \to E^2$ inside $Y^N \times E^2$ (realizing $L_{eP,nP}(K) \cap [a^N]_{R,Y^N(K)} \neq \varnothing \iff n \in W_e$ over every $K/\mathbb{Q}$) be as in `EightManinClassTheorems/EightManinClassTheorems.md` (§1 and Appendix). Base-change all varieties and morphisms to $\mathbb{C}$.

1. **(Total Gauss–Manin blindness of $\pi_L \colon L_{\mathbb{C}} \to E^2_{\mathbb{C}}$.)** For every integer $k \ge 0$, the $k$-th Gauss–Manin $\mathcal{D}_{E^2_{\mathbb{C}}}$-module (relative algebraic de Rham cohomology with its Gauss–Manin integrable connection, related to the $\mathcal{D}$-module pushforward $\int_{\pi_L} \mathcal{O}_{L_{\mathbb{C}}}$ by the relative-dimension shift $\mathcal{H}^{k-2d}(\int_{\pi_L} \mathcal{O}_{L_{\mathbb{C}}}) \cong \mathcal{H}^k_{\mathrm{dR}}(L_{\mathbb{C}}/E^2_{\mathbb{C}})$) is **globally trivial**:
   $$\bigl(\mathcal{H}^k_{\mathrm{dR}}(L_{\mathbb{C}}/E^2_{\mathbb{C}}),\, \nabla_{\mathrm{GM}}\bigr) \cong \left(\mathcal{O}_{E^2_{\mathbb{C}}}^{\oplus \binom{4d}{k}},\, d\right).$$
   In particular, $\pi_L$ has trivial monodromy in every degree, trivial differential Galois group $\{1\}$, and identically vanishing Kodaira–Spencer map $\mathrm{KS}_{\pi_L} = 0$, despite its Manin incidence locus on $E^2$ enumerating every c.e. set $W_e$.

2. **(Kashiwara $\mathcal{D}$-module faithfulness vs. massive topological collapse for $i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ on $Y_{\mathbb{C}}$.)** Consider the $\mathcal{D}$-module direct image $\mathcal{M} := i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ on $Y_{\mathbb{C}}$. Then:
   - $\mathcal{M}$ is a **simple regular holonomic** left $\mathcal{D}_{Y_{\mathbb{C}}}$-module whose characteristic variety is the conormal bundle
     $$\operatorname{Ch}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}}) = T^*_{i(E^2_{\mathbb{C}})} Y_{\mathbb{C}} \subset T^* Y_{\mathbb{C}}.$$
   - In the unshifted analytic de Rham convention $\operatorname{DR}_{Y_{\mathbb{C}}}(\mathcal{M}) = \Omega^\bullet_{Y^{\mathrm{an}}_{\mathbb{C}}} \otimes_{\mathcal{O}} \mathcal{M}^{\mathrm{an}}$, one has a canonical quasi-isomorphism
     $$\operatorname{DR}_{Y_{\mathbb{C}}}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}}) \simeq i_* \mathbb{C}_{E^2(\mathbb{C})}[2 - d_Y],$$
     and for every $r \in \{0, 1, 2, 3, 4\}$ the $\mathcal{D}$-module de Rham cohomology recovers $H^r(E^2(\mathbb{C}), \mathbb{C})$ **faithfully**:
     $$\mathcal{H}^{r-2}\!\left(\int_{a_Y} i_+ \mathcal{O}_{E^2_{\mathbb{C}}}\right) \cong \mathbb{H}^{r + d_Y - 2}\bigl(Y^{\mathrm{an}}_{\mathbb{C}}, \operatorname{DR}_{Y_{\mathbb{C}}}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}})\bigr) \cong H^r(E^2(\mathbb{C}), \mathbb{C})$$
     (total dimension $16$).
   - By contrast, the ordinary topological pushforward
     $$i_* \colon \bigoplus_{r=0}^4 H_r(E^2(\mathbb{C}), \mathbb{C}) \longrightarrow \bigoplus_{r=0}^4 H_r(Y(\mathbb{C}), \mathbb{C})$$
     has **rank $3$** and a **$13$-dimensional kernel**: it vanishes identically on $H_1(E^2(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}^4$ and $H_3(E^2(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}^4$, has a $5$-dimensional kernel on $H_2(E^2(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}^6$ (killing all transcendental $2$-cycles in $H^{2,0} \oplus H^{0,2}$ as well as a $3$-dimensional subspace of $(1,1)$-classes), and is injective only on $H_0$, a $1$-dimensional line in $H_2$, and $H_4$.

3. **(Companion for $Y_{\mathrm{univ},\mathbb{C}}$.)** Likewise, for the closed embedding $j \colon A_{\mathbb{C}} \hookrightarrow Y_{\mathrm{univ},\mathbb{C}}$ of `UniversalManinREquivalence/UniversalRChains.md` (§3, where $D_0 := \dim Y_{\mathrm{univ},\mathbb{C}} \ge m + \dim Z > 2$), $j_+ \mathcal{O}_{A_{\mathbb{C}}}$ is a simple regular holonomic $\mathcal{D}_{Y_{\mathrm{univ},\mathbb{C}}}$-module with $\operatorname{Ch}(j_+ \mathcal{O}_{A_{\mathbb{C}}}) = T^*_{j(A_{\mathbb{C}})} Y_{\mathrm{univ},\mathbb{C}}$, $\operatorname{DR}_{Y_{\mathrm{univ},\mathbb{C}}}(j_+ \mathcal{O}_{A_{\mathbb{C}}}) \simeq j_* \mathbb{C}_{A(\mathbb{C})}[1 - D_0]$, and $\mathcal{H}^{r-1}(\int_{a_{Y_{\mathrm{univ}}}} j_+ \mathcal{O}_{A_{\mathbb{C}}}) \cong H^r(A(\mathbb{C}), \mathbb{C})$ (total dimension $4$), whereas the ordinary topological pushforward $j_* \colon H_*(A(\mathbb{C}), \mathbb{C}) \to H_*(Y_{\mathrm{univ}}(\mathbb{C}), \mathbb{C})$ kills $H_1(A(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}^2$ identically (rank $2$ out of $4$).

### Sources Combined

- **Repo:** `EightManinClassTheorems/EightManinClassTheorems.md` (§1: isomorphism $L \cong_{E^2} E^{2d} \times E^2$; Appendix: construction of $Y$ as a smooth ample divisor in a smooth complete intersection $W \subset \mathbb{P}^m \times D$ where $D \subset \mathbb{P}^{N+1}$ is a smooth hypersurface of dimension $N > c + m + 5$, with $i(E^2) \subset Z \subset \mathbb{P}^m \times \{p\}$); `UniversalManinREquivalence/UniversalRChains.md` (§3: $Y_{\mathrm{univ}} \subset \mathbb{P}^m \times C^N$ as a smooth complete intersection of $c$ very ample divisors of dimension $D_0 \ge m + \dim Z$, with $j(A) \subset Z_{\mathrm{univ}} \subset \mathbb{P}^m \times \{p_*\}$).
- **Standard literature:** Hotta–Takeuchi–Tanisaki, *D-Modules, Perverse Sheaves, and Representation Theory* (2008), §1.5–1.7, §2.4, §4.7, §6.1 (Kashiwara's equivalence, characteristic variety of pushforward, Gauss–Manin $\mathcal{D}$-modules, functoriality of $\int_f$); Grothendieck, *On the de Rham cohomology of algebraic varieties* (1966); Lazarsfeld, *Positivity in Algebraic Geometry I* (2004), Theorem 3.1.17 (Lefschetz hyperplane theorem for smooth zero loci of ample vector bundles).

### Proof

**Proof of (1).**
By `EightManinClassTheorems/EightManinClassTheorems.md` §1, the smooth proper morphism $\pi_L \colon L_{\mathbb{C}} \to E^2_{\mathbb{C}}$ admits an isomorphism of $E^2_{\mathbb{C}}$-schemes $\Phi \colon L_{\mathbb{C}} \xrightarrow{\sim} E^{2d}_{\mathbb{C}} \times E^2_{\mathbb{C}}$ satisfying $\mathrm{pr}_2 \circ \Phi = \pi_L$.

First, for the smooth proper morphism $\pi_L$ of relative dimension $2d$, the de Rham resolution of the transfer bimodule $\mathcal{D}_{E^2_{\mathbb{C}} \leftarrow L_{\mathbb{C}}}$ gives $\int_{\pi_L} \mathcal{O}_{L_{\mathbb{C}}} \simeq \mathbb{R}\pi_{L,*}(\Omega^\bullet_{L_{\mathbb{C}}/E^2_{\mathbb{C}}}[2d])$ (Hotta–Takeuchi–Tanisaki, Prop. 1.5.28 & Thm. 4.7.4), so $\mathcal{H}^{k-2d}(\int_{\pi_L} \mathcal{O}_{L_{\mathbb{C}}}) \cong \mathbb{R}^k\pi_{L,*}(\Omega^\bullet_{L_{\mathbb{C}}/E^2_{\mathbb{C}}}) = \mathcal{H}^k_{\mathrm{dR}}(L_{\mathbb{C}}/E^2_{\mathbb{C}})$ with its Gauss–Manin connection $\nabla_{\mathrm{GM}}$.

By functoriality under the $E^2_{\mathbb{C}}$-isomorphism $\Phi$, we obtain an isomorphism of algebraic vector bundles with integrable connection
$$\bigl(\mathcal{H}^k_{\mathrm{dR}}(L_{\mathbb{C}}/E^2_{\mathbb{C}}),\, \nabla_{\mathrm{GM}}\bigr) \cong \bigl(\mathcal{H}^k_{\mathrm{dR}}(E^{2d}_{\mathbb{C}} \times E^2_{\mathbb{C}} / E^2_{\mathbb{C}}),\, \nabla_{\mathrm{GM}}\bigr).$$
For the trivial product projection $\mathrm{pr}_2 \colon E^{2d}_{\mathbb{C}} \times E^2_{\mathbb{C}} \to E^2_{\mathbb{C}}$, we have $\Omega^\bullet_{(E^{2d}_{\mathbb{C}} \times E^2_{\mathbb{C}})/E^2_{\mathbb{C}}} \cong \mathrm{pr}_1^* \Omega^\bullet_{E^{2d}_{\mathbb{C}}}$, so flat base change along $E^2_{\mathbb{C}} \to \operatorname{Spec}\mathbb{C}$ gives
$$\bigl(\mathcal{H}^k_{\mathrm{dR}}(E^{2d}_{\mathbb{C}} \times E^2_{\mathbb{C}} / E^2_{\mathbb{C}}),\, \nabla_{\mathrm{GM}}\bigr) \cong \bigl(H^k_{\mathrm{dR}}(E^{2d}_{\mathbb{C}}/\mathbb{C}) \otimes_{\mathbb{C}} \mathcal{O}_{E^2_{\mathbb{C}}},\, \mathrm{id} \otimes d\bigr).$$
By Grothendieck's algebraic de Rham comparison theorem, $H^k_{\mathrm{dR}}(E^{2d}_{\mathbb{C}}/\mathbb{C}) \cong H^k(E^{2d}(\mathbb{C}), \mathbb{C})$. Since $E(\mathbb{C}) \cong (S^1)^2$, $E^{2d}(\mathbb{C}) \cong (S^1)^{4d}$ is a real $4d$-torus, so $\dim_{\mathbb{C}} H^k(E^{2d}(\mathbb{C}), \mathbb{C}) = \binom{4d}{k}$ by the Künneth theorem. Hence
$$\bigl(\mathcal{H}^k_{\mathrm{dR}}(L_{\mathbb{C}}/E^2_{\mathbb{C}}),\, \nabla_{\mathrm{GM}}\bigr) \cong \left(\mathcal{O}_{E^2_{\mathbb{C}}}^{\oplus \binom{4d}{k}},\, d\right).$$
Consequently, the monodromy representation of $\pi_1(E^2(\mathbb{C}))$ on the horizontal sections is trivial, and the Tannakian differential Galois group is $\{1\}$. Finally, the product isomorphism $\Phi$ globally splits the relative tangent sequence
$$0 \longrightarrow T_{L_{\mathbb{C}}/E^2_{\mathbb{C}}} \longrightarrow T_{L_{\mathbb{C}}} \longrightarrow \pi_L^* T_{E^2_{\mathbb{C}}} \longrightarrow 0,$$
so its connecting homomorphism $\mathrm{KS}_{\pi_L} \colon T_{E^2_{\mathbb{C}}} \to R^1\pi_{L,*} T_{L_{\mathbb{C}}/E^2_{\mathbb{C}}}$ vanishes identically.

**Proof of (2).**
*$\mathcal{D}$-module properties of $\mathcal{M} = i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$:*
Since $E^2_{\mathbb{C}}$ is smooth and connected, $\mathcal{O}_{E^2_{\mathbb{C}}}$ is a simple regular holonomic left $\mathcal{D}_{E^2_{\mathbb{C}}}$-module. By Kashiwara's equivalence (Hotta–Takeuchi–Tanisaki, Thm. 1.6.1 & Thm. 6.1.5), $i_+$ is an exact equivalence from regular holonomic $\mathcal{D}_{E^2_{\mathbb{C}}}$-modules to regular holonomic $\mathcal{D}_{Y_{\mathbb{C}}}$-modules supported on $i(E^2_{\mathbb{C}})$; thus $\mathcal{M} = i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ is simple and regular holonomic.

In local étale (or analytic) coordinates $(x_1, x_2, y_1, \dots, y_c)$ on $Y_{\mathbb{C}}$ (where $c := d_Y - 2 = \operatorname{codim}_{Y_{\mathbb{C}}}(E^2_{\mathbb{C}})$) in which $i(E^2_{\mathbb{C}}) = \{y_1 = \dots = y_c = 0\}$, we have
$$\mathcal{M} \cong \mathcal{D}_{Y_{\mathbb{C}}} \big/ \bigl(\mathcal{D}_{Y_{\mathbb{C}}} \partial_{x_1} + \mathcal{D}_{Y_{\mathbb{C}}} \partial_{x_2} + \mathcal{D}_{Y_{\mathbb{C}}} y_1 + \dots + \mathcal{D}_{Y_{\mathbb{C}}} y_c\bigr).$$
Passing to the associated graded module with respect to the order filtration $F_\bullet \mathcal{D}_{Y_{\mathbb{C}}}$, the principal symbols of the defining generators are $\xi_1, \xi_2, y_1, \dots, y_c$, whose common zero locus in $T^* Y_{\mathbb{C}}$ is precisely the conormal bundle $T^*_{i(E^2_{\mathbb{C}})} Y_{\mathbb{C}}$. Hence $\operatorname{Ch}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}}) = T^*_{i(E^2_{\mathbb{C}})} Y_{\mathbb{C}}$.

For the analytic de Rham complex, in the same local coordinates we have $\mathcal{M}^{\mathrm{an}} \cong \mathcal{O}_{E^2^{\mathrm{an}}} \boxtimes \mathbb{C}[\partial_{y_1}, \dots, \partial_{y_c}]\delta(y)$. For a single transverse coordinate $y$, the unshifted de Rham complex
$$0 \longrightarrow \mathbb{C}[\partial_y]\delta \xrightarrow{\;\partial_y\,dy\;} \mathbb{C}[\partial_y]\delta\,dy \longrightarrow 0$$
is injective with cokernel $\mathbb{C} \cdot \delta$ in cohomological degree $1$. Taking the external tensor product over $y_1, \dots, y_c$ and $x_1, x_2$ (where $\operatorname{DR}_{E^2}(\mathcal{O}_{E^2}) \simeq \mathbb{C}_{E^2}[0]$ by the holomorphic Poincaré lemma), the cohomology sheaves of $\operatorname{DR}_{Y_{\mathbb{C}}}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}})$ vanish outside degree $c = d_Y - 2$, where the cohomology sheaf is $i_* \mathbb{C}_{E^2(\mathbb{C})}$. Globally, this agrees with Kashiwara's compatibility $\operatorname{DR}^{\mathrm{perv}}_{Y_{\mathbb{C}}}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}}) \simeq i_* \operatorname{DR}^{\mathrm{perv}}_{E^2_{\mathbb{C}}}(\mathcal{O}_{E^2_{\mathbb{C}}}) \simeq i_* \mathbb{C}_{E^2(\mathbb{C})}[2]$ upon shifting by $[-d_Y]$, yielding
$$\operatorname{DR}_{Y_{\mathbb{C}}}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}}) \simeq i_* \mathbb{C}_{E^2(\mathbb{C})}[2 - d_Y].$$
By functoriality of $\mathcal{D}$-module direct images (Hotta–Takeuchi–Tanisaki, Thm. 1.7.1) for $a_Y \circ i = a_{E^2} \colon E^2_{\mathbb{C}} \to \operatorname{Spec}\mathbb{C}$, we have $\int_{a_Y}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}}) \simeq \int_{a_{E^2}} \mathcal{O}_{E^2_{\mathbb{C}}}$, so for all $r \ge 0$,
$$\mathcal{H}^{r-2}\!\left(\int_{a_Y} i_+ \mathcal{O}_{E^2_{\mathbb{C}}}\right) \cong \mathcal{H}^{r-2}\!\left(\int_{a_{E^2}} \mathcal{O}_{E^2_{\mathbb{C}}}\right) = H^r_{\mathrm{dR}}(E^2_{\mathbb{C}}/\mathbb{C}) \cong H^r(E^2(\mathbb{C}), \mathbb{C}),$$
which has total dimension $\sum_{r=0}^4 \binom{4}{r} = 16$.

*Topological collapse of $i_* \colon H_*(E^2(\mathbb{C}), \mathbb{C}) \to H_*(Y(\mathbb{C}), \mathbb{C})$:*
Recall from the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md` that $D \subset \mathbb{P}^{N+1}$ is a smooth projective hypersurface of dimension $N > c + m + 5$, $W \subset \mathbb{P}^m \times D$ is a smooth complete intersection of $c$ very ample divisors of dimension $m + N - c$, and $Y \subset W$ is a smooth ample divisor of dimension $d_Y = m + N - c - 1 > 2m + 4 > 4$. Applying the Lefschetz Hyperplane Theorem successively to $D \subset \mathbb{P}^{N+1}$, $W \subset \mathbb{P}^m \times D$, and $Y \subset W$, the composite inclusion $\iota \colon Y(\mathbb{C}) \hookrightarrow \mathbb{P}^m(\mathbb{C}) \times \mathbb{P}^{N+1}(\mathbb{C})$ induces isomorphisms
$$\iota_* \colon H_r(Y(\mathbb{C}), \mathbb{C}) \xrightarrow{\;\sim\;} H_r(\mathbb{P}^m(\mathbb{C}) \times \mathbb{P}^{N+1}(\mathbb{C}), \mathbb{C}) \qquad \text{for all } 0 \le r \le 4 < \min(N, d_Y).$$
Now, by construction, $i(E^2_{\mathbb{C}}) \subset Z_{\mathbb{C}} \subset \mathbb{P}^m_{\mathbb{C}} \times \{p\}$, so $\iota \circ i$ factors as
$$E^2(\mathbb{C}) \xrightarrow{\;\tilde{\imath}\;} \mathbb{P}^m(\mathbb{C}) \times \{p\} \hookrightarrow \mathbb{P}^m(\mathbb{C}) \times \mathbb{P}^{N+1}(\mathbb{C}).$$
Since $\iota_*$ is an isomorphism in degrees $r \le 4$ and $H_r(\mathbb{P}^m(\mathbb{C}), \mathbb{C}) \to H_r(\mathbb{P}^m(\mathbb{C}) \times \mathbb{P}^{N+1}(\mathbb{C}), \mathbb{C})$ is injective (split by the first projection), $\ker(i_*)$ in degree $r \le 4$ coincides with $\ker(\tilde{\imath}_* \colon H_r(E^2(\mathbb{C}), \mathbb{C}) \to H_r(\mathbb{P}^m(\mathbb{C}), \mathbb{C}))$:
- For $r = 1, 3$: $H_r(\mathbb{P}^m(\mathbb{C}), \mathbb{C}) = 0$, so $i_* = 0$ on $H_1(E^2(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}^4$ and on $H_3(E^2(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}^4$.
- For $r = 0, 4$: $H_0(\mathbb{P}^m(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}$ and $H_4(\mathbb{P}^m(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}$ (as $m \ge \dim B = 10 > 2$). The point class maps to the point class, and the fundamental class $[E^2]$ maps to $\deg_{\mathbb{P}^m}(i(E^2)) \cdot [\mathbb{P}^2] \neq 0$ (since $i(E^2)$ is a projective surface in $\mathbb{P}^m$ of positive degree). Thus $i_*$ is injective (rank $1$) in degrees $0$ and $4$.
- For $r = 2$: $H_2(\mathbb{P}^m(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}$ is $1$-dimensional, and $\tilde{\imath}_*$ is nonzero because for an ample divisor $H \subset E^2_{\mathbb{C}}$, $\langle c_1(\mathcal{O}_{\mathbb{P}^m}(1)), \tilde{\imath}_*[H] \rangle = \deg_{\mathbb{P}^m}(i(H)) > 0$. Moreover, $H^2(\mathbb{P}^m(\mathbb{C}), \mathbb{C})$ is purely of Hodge type $(1,1)$, so $\tilde{\imath}^* \colon H^2(\mathbb{P}^m(\mathbb{C}), \mathbb{C}) \to H^2(E^2(\mathbb{C}), \mathbb{C})$ lands in $H^{1,1}(E^2_{\mathbb{C}})$; dually, $\ker(i_*|_{H_2})$ has dimension $6 - 1 = 5$ and contains all transcendental $2$-cycles (the dual of $H^{2,0}(E^2_{\mathbb{C}}) \oplus H^{0,2}(E^2_{\mathbb{C}})$) plus a $3$-dimensional subspace of $(1,1)$-classes.

Summing over $r = 0, \dots, 4$, $\operatorname{rank}(i_*) = 1 + 0 + 1 + 0 + 1 = 3$ and $\dim \ker(i_*) = 16 - 3 = 13$.

**Proof of (3).**
The $\mathcal{D}$-module assertions for $j_+ \mathcal{O}_{A_{\mathbb{C}}}$ on $Y_{\mathrm{univ},\mathbb{C}}$ follow identically from Kashiwara's equivalence and the local coordinate calculation in codimension $D_0 - 1$. For the topological pushforward, $Y_{\mathrm{univ},\mathbb{C}} \subset \mathbb{P}^m_{\mathbb{C}} \times C_{\mathbb{C}}^N$ is the smooth zero locus of a regular section of the ample vector bundle $L_V^{\oplus c}$ of rank $c$, with $\dim Y_{\mathrm{univ},\mathbb{C}} = D_0 \ge m + \dim Z > 2$. By the Lefschetz theorem for smooth zero loci of ample vector bundles (Lazarsfeld, Thm. 3.1.17), $H_r(Y_{\mathrm{univ}}(\mathbb{C}), \mathbb{C}) \xrightarrow{\sim} H_r(\mathbb{P}^m(\mathbb{C}) \times C(\mathbb{C})^N, \mathbb{C})$ for $r < D_0$, hence for $r = 0, 1, 2$. Since $j(A_{\mathbb{C}}) \subset Z_{\mathrm{univ},\mathbb{C}} \subset \mathbb{P}^m_{\mathbb{C}} \times \{p_*\}$ and $H_1(\mathbb{P}^m(\mathbb{C}), \mathbb{C}) = 0$, $j_*$ vanishes identically on $H_1(A(\mathbb{C}), \mathbb{C}) \cong \mathbb{C}^2$ while remaining injective on $H_0$ and $H_2$ (by positivity of $\deg_{\mathbb{P}^m}(j(A))$). $\blacksquare$

### Why New

This theorem pairs two opposite phenomena on the exact same Manin $R$-equivalence varieties: (i) the smooth proper incidence family $\pi_L \colon L \to E^2$ of `EightManinClassTheorems` §1 is differentially indistinguishable from a constant family (zero Kodaira–Spencer class, trivial Gauss–Manin $\mathcal{D}$-modules), proving that variation of Hodge structure and Picard–Fuchs equations are completely blind to its c.e.-complete Manin readout; and (ii) inside the ambient varieties $Y_{\mathbb{C}}$ and $Y_{\mathrm{univ},\mathbb{C}}$, Kashiwara's regular holonomic $\mathcal{D}$-module pushforward $i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ (resp. $j_+ \mathcal{O}_{A_{\mathbb{C}}}$) retains all $16$ (resp. $4$) dimensions of cohomology of the arithmetic slice, whereas ordinary singular homology loses $13$ of $16$ (resp. $2$ of $4$) dimensions via Lefschetz collapse.

### Weakest Step

Part 2(iii) and Part 3 use the Lefschetz hyperplane theorem for smooth zero loci of ample vector bundles (Lazarsfeld, Thm. 3.1.17) to avoid requiring smoothness of intermediate intersections in $Y_{\mathrm{univ}} \subset \mathbb{P}^m \times C^N$, and Part 2 relies on Kashiwara's equivalence and Grothendieck's algebraic de Rham theorem. Every shift ($k - 2d$, $2 - d_Y$, $1 - D_0$) and every dimension count ($16$ vs. $3$) has been verified directly.

---

## Theorem 3: Tannakian Classification of $\operatorname{MIC}(Y_{\mathbb{C}})$ and $\operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}})$ and Total Flat-Bundle Blindness to Wild $R$-Equivalence

### Statement

For any smooth projective connected complex algebraic variety $X$, let $\operatorname{MIC}(X)$ denote the $\mathbb{C}$-linear neutral Tannakian category of algebraic vector bundles equipped with an integrable algebraic connection $(\mathcal{E}, \nabla)$ on $X$, and let $\pi_1^{\mathrm{dR}}(X, x_0)$ denote its Tannakian fundamental group at a point $x_0 \in X(\mathbb{C})$.

1. **(Total triviality of flat bundles on $Y_{\mathbb{C}}$ and $Y^N_{\mathbb{C}}$.)** Let $Y/\mathbb{Q}$ be the smooth projective variety of `EightManinClassTheorems/EightManinClassTheorems.md`. For every integer $N \ge 1$:
   - Every object $(\mathcal{E}, \nabla) \in \operatorname{MIC}(Y^N_{\mathbb{C}})$ of rank $r$ (and every $\mathcal{O}_{Y^N_{\mathbb{C}}}$-coherent $\mathcal{D}_{Y^N_{\mathbb{C}}}$-module of rank $r$) is **globally isomorphic** to the trivial connection $(\mathcal{O}_{Y^N_{\mathbb{C}}}^{\oplus r}, d)$.
   - The Tannakian fundamental group is trivial: $\pi_1^{\mathrm{dR}}(Y^N_{\mathbb{C}}, a^N) = \{1\}$.

2. **(Tannakian equivalence on $Y_{\mathrm{univ},\mathbb{C}}$ and total collapse on the exceptional fibre $Z_{\mathrm{univ},\mathbb{C}}$.)** Let $\pi \colon Y_{\mathrm{univ}} \to B_* = C^N$ be the smooth projective variety of `UniversalManinREquivalence/UniversalRChains.md` (§3, where $C/\mathbb{Q}$ is a smooth projective geometrically integral curve of positive genus with $C(\mathbb{Q}) = \{p\}$, $p_* = p^N$, $Z_{\mathrm{univ}} = \pi^{-1}(p_*)$ is the reduced exceptional fibre, and $j \colon A \hookrightarrow Z_{\mathrm{univ}} \hookrightarrow Y_{\mathrm{univ}}$ is the marked elliptic curve). Pick any basepoint $y_0 \in j(A)(\mathbb{C}) \subset Z_{\mathrm{univ}}(\mathbb{C})$. Then:
   - Pullback along $\pi$ induces an **exact equivalence of $\mathbb{C}$-linear neutral Tannakian categories**
     $$\pi^* \colon \operatorname{MIC}(C_{\mathbb{C}}^N) \xrightarrow{\;\sim\;} \operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}}),$$
     and an isomorphism of pro-algebraic Tannakian fundamental groups
     $$\pi_*^{\mathrm{dR}} \colon \pi_1^{\mathrm{dR}}(Y_{\mathrm{univ},\mathbb{C}}, y_0) \xrightarrow{\;\sim\;} \pi_1^{\mathrm{dR}}(C_{\mathbb{C}}, p)^N.$$
     (In particular, when $g(C) \ge 2$, $\operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}})$ is a rich non-abelian Tannakian category.)
   - Nevertheless, for **every** $(\mathcal{E}, \nabla) \in \operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}})$ of rank $r$:
     (a) its restriction to the reduced exceptional fibre $Z_{\mathrm{univ},\mathbb{C}}$ is globally trivial as an algebraic vector bundle ($\mathcal{E}|_{Z_{\mathrm{univ},\mathbb{C}}} \cong \mathcal{O}_{Z_{\mathrm{univ},\mathbb{C}}}^{\oplus r}$), and its analytic flat-section sheaf restricts to the constant sheaf $\mathbb{C}_{Z_{\mathrm{univ}}(\mathbb{C})}^{\oplus r}$;
     (b) its restriction to the marked elliptic curve $j \colon A_{\mathbb{C}} \hookrightarrow Y_{\mathrm{univ},\mathbb{C}}$ is globally trivial in $\operatorname{MIC}(A_{\mathbb{C}})$:
     $$j^*(\mathcal{E}, \nabla) \cong \bigl(\mathcal{O}_{A_{\mathbb{C}}}^{\oplus r},\, d\bigr),$$
     so the induced map $j_*^{\mathrm{dR}} \colon \pi_1^{\mathrm{dR}}(A_{\mathbb{C}}, O) \to \pi_1^{\mathrm{dR}}(Y_{\mathrm{univ},\mathbb{C}}, j(O))$ is the **trivial homomorphism**;
     (c) parallel transport in $(\mathcal{E}, \nabla)$ along any continuous path in $Z_{\mathrm{univ}}(\mathbb{C})$ between any two marked points $P_i, P_j \in j(A)(\mathbb{Q})$ is path-independent and completely blind to the universal c.e. $R$-equivalence relation $P_i \sim_R P_j$.

### Sources Combined

- **Repo:** `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: construction of $Y$ via $D \subset \mathbb{P}^{N+1}$, $W \subset \mathbb{P}^m \times D$, $Y \subset W$ and geometric simple connectivity); `UniversalManinREquivalence/UniversalRChains.md` (§3: construction of $Y_{\mathrm{univ}} \subset \mathbb{P}^m \times C^N$ as the smooth zero locus of $c$ sections of $L_V = \mathcal{O}(a_0) \boxtimes H^b$ of dimension $D_0 \ge m + \dim Z > 2$, with $Z_{\mathrm{univ}} = \pi^{-1}(p_*)$ and $j(A) \subset Z_{\mathrm{univ}}$).
- **Standard literature:** Deligne, *Équations différentielles à points singuliers réguliers*, LNM 163 (1970), Cor. I.2.23 & Thm. II.5.9 (Riemann–Hilbert correspondence for algebraic integrable connections); Serre, *GAGA* (1956); Hotta–Takeuchi–Tanisaki (2008), Thm. 1.4.10 ($\mathcal{O}$-coherent $\mathcal{D}$-modules are integrable connections); Lazarsfeld, *Positivity in Algebraic Geometry I* (2004), Thm. 3.1.17 (Sommese / Fulton–Lazarsfeld Lefschetz theorem for ample vector bundles); Deligne–Milne, *Tannakian Categories* (1982).

### Proof

**Step 1 (Deligne's Riemann–Hilbert correspondence for smooth projective varieties).**
For any smooth projective connected complex algebraic variety $X$ with basepoint $x_0 \in X(\mathbb{C})$, every algebraic integrable connection $(\mathcal{E}, \nabla) \in \operatorname{MIC}(X)$ is automatically regular (as $X$ is proper). By GAGA (Serre 1956) and Deligne's Riemann–Hilbert correspondence (Deligne 1970, Cor. I.2.23 & Thm. II.5.9), the functor sending $(\mathcal{E}, \nabla)$ to its sheaf of analytic horizontal sections $\operatorname{Sol}(\mathcal{E}, \nabla) := (\mathcal{E}^{\mathrm{an}})^{\nabla^{\mathrm{an}}}$ and then to its monodromy representation on the stalk at $x_0$ defines an exact equivalence of $\mathbb{C}$-linear neutral Tannakian categories
$$\operatorname{MIC}(X) \xrightarrow{\;\sim\;} \operatorname{LocSys}_{\mathbb{C}}(X(\mathbb{C})) \xrightarrow{\;\sim\;} \operatorname{Rep}_{\mathbb{C}}^{\mathrm{fd}}\bigl(\pi_1(X(\mathbb{C}), x_0)\bigr),$$
natural with respect to morphisms $f \colon X_1 \to X_2$ of smooth projective varieties (i.e. $f^*$ on $\operatorname{MIC}$ corresponds to $f^{-1}$ on local systems and restriction along $f_* \colon \pi_1(X_1(\mathbb{C}), x_1) \to \pi_1(X_2(\mathbb{C}), f(x_1))$ on representations). Moreover, every $\mathcal{O}_X$-coherent left $\mathcal{D}_X$-module is locally free of finite rank and corresponds canonically to an object of $\operatorname{MIC}(X)$ (Hotta–Takeuchi–Tanisaki, Thm. 1.4.10).

**Step 2 (Proof of (1)).**
In `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), $D \subset \mathbb{P}^{N+1}$ is a smooth hypersurface of dimension $N > 5$, $W \subset \mathbb{P}^m \times D$ is a smooth complete intersection of $c$ very ample divisors of dimension $m + N - c > 5$, and $Y \subset W$ is a smooth ample divisor of dimension $d_Y = m + N - c - 1 > 4$. Applying the topological Lefschetz Hyperplane Theorem at each smooth ample cut (every ambient and target dimension exceeds $2$) yields
$$\pi_1(Y(\mathbb{C})) \xrightarrow{\;\sim\;} \pi_1(W(\mathbb{C})) \xrightarrow{\;\sim\;} \pi_1(\mathbb{P}^m(\mathbb{C}) \times D(\mathbb{C})) \xrightarrow{\;\sim\;} \pi_1(\mathbb{P}^m(\mathbb{C}) \times \mathbb{P}^{N+1}(\mathbb{C})) = \{1\}.$$
Hence $\pi_1(Y^N(\mathbb{C}), a^N) \cong \pi_1(Y(\mathbb{C}), a)^N = \{1\}$ for every $N \ge 1$. By Step 1,
$$\operatorname{MIC}(Y^N_{\mathbb{C}}) \simeq \operatorname{Rep}_{\mathbb{C}}^{\mathrm{fd}}(\{1\}) = \operatorname{Vect}_{\mathbb{C}}^{\mathrm{fd}}.$$
Since the trivial connection $(\mathcal{O}_{Y^N_{\mathbb{C}}}^{\oplus r}, d)$ corresponds to the $r$-dimensional trivial representation $\mathbb{C}^r$, every $(\mathcal{E}, \nabla) \in \operatorname{MIC}(Y^N_{\mathbb{C}})$ of rank $r$ is globally isomorphic to $(\mathcal{O}_{Y^N_{\mathbb{C}}}^{\oplus r}, d)$, and $\pi_1^{\mathrm{dR}}(Y^N_{\mathbb{C}}, a^N) = \{1\}$.

**Step 3 (Proof of (2)).**
In `UniversalManinREquivalence/UniversalRChains.md` (§3), $Y_{\mathrm{univ},\mathbb{C}} \subset V_{\mathbb{C}} := \mathbb{P}^m_{\mathbb{C}} \times C_{\mathbb{C}}^N$ is the smooth zero locus of a regular section of the ample vector bundle $\mathcal{E}_V := L_V^{\oplus c}$ (where $L_V = \mathcal{O}(a_0) \boxtimes H^b$ is very ample on $V_{\mathbb{C}}$), of dimension $D_0 = \dim V_{\mathbb{C}} - c \ge m + \dim Z > 2$. By the Lefschetz theorem for smooth zero loci of ample vector bundles (Lazarsfeld, Thm. 3.1.17), the inclusion $Y_{\mathrm{univ}}(\mathbb{C}) \hookrightarrow \mathbb{P}^m(\mathbb{C}) \times C(\mathbb{C})^N$ induces an isomorphism on $\pi_1$ (as $1 < D_0$). Composing with the projection $\mathrm{pr}_2 \colon \mathbb{P}^m(\mathbb{C}) \times C(\mathbb{C})^N \to C(\mathbb{C})^N$ (which induces an isomorphism on $\pi_1$ since $\pi_1(\mathbb{P}^m(\mathbb{C})) = \{1\}$), we obtain an isomorphism of fundamental groups
$$\pi_* \colon \pi_1\bigl(Y_{\mathrm{univ}}(\mathbb{C}), y_0\bigr) \xrightarrow{\;\sim\;} \pi_1\bigl(C(\mathbb{C})^N, p_*\bigr) \cong \pi_1(C(\mathbb{C}), p)^N.$$
By Step 1 and naturality of the Riemann–Hilbert equivalence, pullback along $\pi$ induces an exact equivalence of $\mathbb{C}$-linear neutral Tannakian categories
$$\pi^* \colon \operatorname{MIC}(C_{\mathbb{C}}^N) \xrightarrow{\;\sim\;} \operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}}),$$
and therefore an isomorphism of Tannakian fundamental groups $\pi_*^{\mathrm{dR}} \colon \pi_1^{\mathrm{dR}}(Y_{\mathrm{univ},\mathbb{C}}, y_0) \xrightarrow{\sim} \pi_1^{\mathrm{dR}}(C_{\mathbb{C}}^N, p_*) \cong \pi_1^{\mathrm{dR}}(C_{\mathbb{C}}, p)^N$.

Now let $(\mathcal{E}, \nabla) \in \operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}})$ be any object of rank $r$. By essential surjectivity of $\pi^*$, there exists $(\mathcal{F}, \nabla_{\mathcal{F}}) \in \operatorname{MIC}(C_{\mathbb{C}}^N)$ of rank $r$ and an isomorphism $(\mathcal{E}, \nabla) \cong \pi^*(\mathcal{F}, \nabla_{\mathcal{F}})$ in $\operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}})$.

- *Proof of (a):* The restriction $\pi|_{Z_{\mathrm{univ},\mathbb{C}}} \colon Z_{\mathrm{univ},\mathbb{C}} \to C_{\mathbb{C}}^N$ factors through the closed point $\iota_{p_*} \colon \operatorname{Spec}\mathbb{C} = \{p_*\} \hookrightarrow C_{\mathbb{C}}^N$. Hence
  $$\mathcal{E}|_{Z_{\mathrm{univ},\mathbb{C}}} \cong (\pi|_{Z_{\mathrm{univ},\mathbb{C}}})^* \mathcal{F} \cong \mathcal{F}_{p_*} \otimes_{\mathbb{C}} \mathcal{O}_{Z_{\mathrm{univ},\mathbb{C}}} \cong \mathcal{O}_{Z_{\mathrm{univ},\mathbb{C}}}^{\oplus r},$$
  and on the analytic space $Z_{\mathrm{univ}}(\mathbb{C})$, the flat-section local system restricts to
  $$\operatorname{Sol}(\mathcal{E}, \nabla)|_{Z_{\mathrm{univ}}(\mathbb{C})} \cong (\pi|_{Z_{\mathrm{univ}}(\mathbb{C})})^{-1} \operatorname{Sol}(\mathcal{F}, \nabla_{\mathcal{F}}) \cong \underline{\operatorname{Sol}(\mathcal{F}, \nabla_{\mathcal{F}})_{p_*}} \cong \mathbb{C}_{Z_{\mathrm{univ}}(\mathbb{C})}^{\oplus r}.$$
- *Proof of (b):* Since $\pi \circ j \colon A_{\mathbb{C}} \to C_{\mathbb{C}}^N$ is the constant morphism with image $\{p_*\}$, pullback in $\operatorname{MIC}$ gives
  $$j^*(\mathcal{E}, \nabla) \cong (\pi \circ j)^*(\mathcal{F}, \nabla_{\mathcal{F}}) \cong \bigl(\mathcal{F}_{p_*} \otimes_{\mathbb{C}} \mathcal{O}_{A_{\mathbb{C}}},\, \mathrm{id} \otimes d\bigr) \cong \bigl(\mathcal{O}_{A_{\mathbb{C}}}^{\oplus r},\, d\bigr).$$
  Thus $j^* \colon \operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}}) \to \operatorname{MIC}(A_{\mathbb{C}})$ factors through the trivial Tannakian subcategory $\operatorname{Vect}_{\mathbb{C}}^{\mathrm{fd}}$, so the induced homomorphism $j_*^{\mathrm{dR}} \colon \pi_1^{\mathrm{dR}}(A_{\mathbb{C}}, O) \to \pi_1^{\mathrm{dR}}(Y_{\mathrm{univ},\mathbb{C}}, j(O))$ is trivial.
- *Proof of (c):* Because $\operatorname{Sol}(\mathcal{E}, \nabla)|_{Z_{\mathrm{univ}}(\mathbb{C})} \cong \underline{\mathcal{F}_{p_*}}$ is a globally constant sheaf on $Z_{\mathrm{univ}}(\mathbb{C})$, parallel transport in $(\mathcal{E}, \nabla)$ along any continuous path $\gamma \colon [0,1] \to Z_{\mathrm{univ}}(\mathbb{C})$ from $P_i$ to $P_j$ coincides with the canonical isomorphism $\mathcal{E}_{P_i} \cong \mathcal{F}_{p_*} \cong \mathcal{E}_{P_j}$, independently of both $\gamma$ and whether $P_i \sim_R P_j$. $\blacksquare$

### Why New

This theorem gives a complete Tannakian classification of all flat algebraic vector bundles on both wild Manin $R$-equivalence varieties. On $Y_{\mathbb{C}}$, simple connectivity forces total triviality of $\operatorname{MIC}(Y^N_{\mathbb{C}})$. On $Y_{\mathrm{univ},\mathbb{C}}$, the result is subtler and more striking: $\operatorname{MIC}(Y_{\mathrm{univ},\mathbb{C}}) \simeq \operatorname{MIC}(C_{\mathbb{C}}^N)$ is genuinely rich (non-abelian whenever $g(C) \ge 2$), yet every single object collapses to a globally trivial flat bundle on the exceptional fibre $Z_{\mathrm{univ},\mathbb{C}}$ and on $j(A_{\mathbb{C}})$ — proving that no monodromy, parallel-transport, or Tannakian invariant can obstruct or distinguish $R$-equivalence classes in $j(A)(\mathbb{Q})$.

### Weakest Step

Part 2 relies on the Lefschetz theorem for smooth zero loci of ample vector bundles (Lazarsfeld, Thm. 3.1.17) to establish $\pi_1(Y_{\mathrm{univ}}(\mathbb{C})) \xrightarrow{\sim} \pi_1(\mathbb{P}^m(\mathbb{C}) \times C(\mathbb{C})^N)$ without needing intermediate intersections in `UniversalManinREquivalence/UniversalRChains.md` §3 to be smooth, and on Deligne's Riemann–Hilbert correspondence + GAGA. Both are standard, published theorems whose exact hypotheses (smooth projective, ample vector bundle of rank $c$, $\dim Y_{\mathrm{univ}} = D_0 \ge 2$) are satisfied verbatim.

---

## Candidates Examined and Killed

| Candidate Idea | Target Direction | Why Killed (Exact Barrier) |
|---|---|---|
| **A. Encoding $W_e$ into the monodromy / Picard–Fuchs ODE of a non-isotrivial elliptic family** | Replace $L \cong E^{2d} \times E^2 \to E^2$ by a non-isotrivial elliptic family (e.g. Legendre) so $\nabla_{\mathrm{GM}}$ has differential Galois group $\mathrm{SL}_2(\mathbb{C})$ and detects $W_e$. | **Geometric & finiteness barrier.** The Manin incidence readout in `EightManinClassTheorems` §1 requires the *fixed* curve $E \colon y^2 = x^3 - 2$ and *fixed* point $P = (3,5)$ inside a rigid ambient variety $Y$ of general type; varying the $j$-invariant destroys the embedding into $Z \subset Y$. Moreover, any Picard–Fuchs ODE over $\mathbb{Q}(\lambda)$ has a finitely generated monodromy group, which cannot directly encode an arbitrary c.e. set $W_e$ at rational fibres via monodromy alone. |
| **B. Deducing numerical transcendence of $u(P)$ or $\phi(P) = u(P)/\omega_{\mathbb{R}}$ from $\operatorname{Gal}_\partial(L/K_E) \cong \mathbb{G}_a(\mathbb{C})$** | Specialize Theorem 1 at $P = (3,5)$ to prove transcendence of the real rotation angle $\phi(P)$ driving the real Manin $R$-orbit. | **Specialization barrier in differential algebra.** Functional transcendence of $u$ over $\mathbb{C}(E)$ does *not* imply transcendence of its value at an algebraic point (compare $\log(x)$ with $\operatorname{Gal}_\partial = \mathbb{G}_a(\mathbb{C})$ yet $\log(1) = 0$). Numerical transcendence of $u(P)$ and $\phi(P)$ requires Diophantine transcendence theory (Schneider / Wüstholz), not Picard–Vessiot theory. |
| **C. Detecting the wild $R$-orbit $U_{\mathbb{C}} \cap i(E^2(\mathbb{C}))$ using irregular holonomic $\mathcal{D}$-modules or Stokes data on $Y_{\mathbb{C}}$** | Circumvent Theorem 3's flat-bundle blindness by allowing irregular singularities along the $R$-orbit. | **Zariski-density / constructibility barrier.** On compact $Y_{\mathbb{C}}$, smooth $\mathcal{D}$-modules cannot have irregular singularities; any irregular holonomic $\mathcal{D}$-module has singular support along a proper Zariski-closed subvariety. However, $\{(mP, m^2P) : m \in \mathbb{Z}\}$ is a *countable Zariski-dense* subset of $E^2_{\mathbb{C}}$ (height growth $h(m^2P)/h(mP) \sim m^2 \to \infty$ excludes containment in any algebraic curve), so no holonomic $\mathcal{D}$-module (regular or irregular) can have singular support equal to the $R$-orbit. |
| **D. Detecting $U_{\mathbb{C}}$ via morphisms between $i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ and smooth $\mathcal{D}_{Y_{\mathbb{C}}}$-modules** | Use Kashiwara faithfulness of $i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ (Theorem 2) to extract $R$-equivalence invariants via $\operatorname{Hom}_{\mathcal{D}_Y}$ with flat bundles. | **Support-orthogonality barrier.** By simplicity of $i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ (supported in codimension $d_Y - 2 \ge 2$) and triviality of $\operatorname{MIC}(Y_{\mathbb{C}})$ (Theorem 3), $\operatorname{Hom}_{\mathcal{D}_Y}(i_+ \mathcal{O}_{E^2_{\mathbb{C}}}, \mathcal{E}) = \operatorname{Hom}_{\mathcal{D}_Y}(\mathcal{E}, i_+ \mathcal{O}_{E^2_{\mathbb{C}}}) = 0$ for every $\mathcal{E} \in \operatorname{MIC}(Y_{\mathbb{C}})$. Moreover, $i_+ \mathcal{O}_{E^2_{\mathbb{C}}}$ depends only on the closed immersion $i$ and is independent of $a$, $Z$, and $R_Y$. |
