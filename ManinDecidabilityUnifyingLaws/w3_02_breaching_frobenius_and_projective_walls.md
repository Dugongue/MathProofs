# Breaching the Frobenius-Orbit, Derived-Equivalence, and Projective Cone Walls

## Abstract

In the companion paper [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), we established the Witness-Functor Duality between finite-type ACF-collapse (Theorem 1) and discrete-invariant ind-scheme trapping (Theorem 2), proved unconditional base-immune $\Sigma^0_1$-completeness for affine derived equivalence over every characteristic-$0$ field (Theorem 6), and identified two sharp barriers: the **Characteristic-$p$ Frobenius-Orbit Obstruction** (Theorem 9) and the **Dual Wall** (Finite-Type + Arithmetic-Group) obstructing undecidability for unpolarized smooth projective isomorphism over $\overline{\mathbb{Q}}$ and $\mathbb{C}$.

In this paper, we systematically attack, sharpen, and—where possible—breach each of these three walls:

1. **Exact Scope and Breach of Frobenius-Orbit Collapse over $\overline{\mathbb{F}}_p$ (Theorems 10–12):**
   - We prove the **Generalized Frobenius-Orbit Collapse Theorem (UNCONDITIONAL)**: for any finite-type $\mathbb{F}_q$-scheme $X_0$ and *any* subgroup $\Gamma \le \mathrm{Aut}_{\mathbb{F}_q}(X_0)$ (even non-finitely-generated), every $\Gamma$-orbit on any $\Gamma$-equivariant finite-type moduli space $\mathcal{M}_0(\overline{\mathbb{F}}_p)$—including $\mathrm{Sym}^m(X_0)$, the punctual Hilbert scheme $\mathrm{Hilb}^m(X_0)$ of arbitrary non-reduced $0$-dimensional subschemes of length $m$, and $\mathrm{Pic}^\tau(X_0)$—is **finite**. For locally-of-finite-type moduli spaces $\mathcal{M}_0$, $\Gamma \cdot x$ is finite if and only if it lies in a quasi-compact subscheme.
   - We prove **sharpness** by exhibiting infinite $\Gamma$-orbits on curves and divisors over $\overline{\mathbb{F}}_p$ (on $\mathbb{A}^2_{\overline{\mathbb{F}}_p}$ and $E \times E$), and we construct an explicit, **characteristic-free** free group $F_2 \hookrightarrow \mathrm{SL}_2(k[t, t^{-1}])$ for *every* field $k$ of *every* characteristic (including $\mathbb{F}_2$ and $\overline{\mathbb{F}}_p$), defeating the local-finiteness obstruction of $\mathrm{SL}_2(\overline{\mathbb{F}}_p)$ by lifting from points to rational curves on the $\mathrm{SL}_2$-character variety.
   - Crossing to noncommutative geometry, we prove **unconditional characteristic-free base-immune undecidability** of derived equivalence $\mathrm{Perf}(A) \simeq_R \mathrm{Perf}(B)$ for finitely presented associative $R$-algebras over **every** nonzero commutative Noetherian ring $R$ (in particular, every field of every characteristic, including $\overline{\mathbb{F}}_p$ and $\mathbb{F}_q$).
2. **The Affine vs. Projective Derived-Equivalence Dichotomy (Theorem 13 & Proposition 14):**
   - In stark contrast to affine varieties (where $D^b(\mathrm{Coh}(X)) \simeq_k D^b(\mathrm{Coh}(Y))$ is base-immune $\Sigma^0_1$-complete over every characteristic-$0$ field), we prove the **Projective Derived-Equivalence Collapse Theorem (UNCONDITIONAL)**: over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, $K$-linear triangulated equivalence $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ is **decidable** for all smooth projective curves, all canonically polarized and Fano smooth projective varieties, and **all abelian varieties of arbitrary dimension**.
   - As a core technical contribution, we prove **unconditional decidability** of both **derived equivalence** and **unpolarized isomorphism** $A_K \cong_K B_K$ for abelian varieties over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$ via Orlov's symplectic isomorphism theorem, Masser–Wüstholz effective endomorphism bounds, and a direct tensor reduction to Grunewald–Segal's orbit algorithm for $\mathrm{GL}_m(\mathbb{Z})$. We also record a **conditional** decidability result for K3 surfaces isolating the exact effective Hodge-lattice obstruction.
3. **The Kawamata–Morrison Cone-Collapse Theorem and the Three-Wall Classification for Open Problem 6 (Theorem 15):**
   - We prove a **third wall** obstructing undecidability for smooth projective isomorphism over $\overline{\mathbb{Q}}$ and $\mathbb{C}$: whenever $X_K$ admits a **rational polyhedral fundamental domain** $\Pi_X \subseteq \mathrm{Nef}(X_K)$ for $\mathrm{Aut}(X_K)$ on $\mathrm{Amp}(X_K)$, an elementary Kleiman–Hodge-Index–Lefschetz inequality $D^n \ge \sum a_i$ bounds all possible polarized graph degrees to a **finite** computable set of Hilbert polynomials, **even when $\mathrm{Aut}(X_K)$ is infinite**.
   - As immediate consequences, unpolarized smooth projective isomorphism is **unconditionally decidable** over $\overline{\mathbb{Q}}$ and $\mathbb{C}$ for **all Mori Dream Spaces** (given with their nef cone / Cox ring, including all smooth projective toric varieties and del Pezzo surfaces) and for all effective Kawamata–Morrison varieties.
   - Combining all three walls pinpoints the exact geometric frontier where Open Problem 6 remains alive: blow-ups $\mathrm{Bl}_P(\mathbb{P}^2)$ at $r \ge 11$ points (governed by the thin, non-arithmetic hyperbolic Coxeter group $W(E_r)$) and Lesieutre / Dinh–Oguiso varieties (where $\mathrm{Aut}(X)$ is discrete and non-finitely-generated and the Cone Conjecture fails).

---

## 1. Characteristic-$p$ Base-Immunity: Sharpening and Breaching Frobenius-Orbit Collapse

### 1.1 The Sharp Scope of Frobenius-Orbit Collapse

Theorem 9 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) showed that for any finite-type $\overline{\mathbb{F}}_p$-scheme $X$ and finitely generated $\Gamma \le \mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$, every $\Gamma$-orbit on finite sets of points is finite. The following theorem determines the **exact** boundary of this phenomenon: finiteness persists for arbitrary $0$-dimensional subschemes (including non-reduced fat points and jet schemes) and for *any* finite-type moduli space, even without assuming $\Gamma$ is finitely generated (provided $\Gamma$ descends to a single $\mathbb{F}_q$), and fails precisely when the ambient moduli space is only *locally* of finite type and orbits escape every quasi-compact piece.

#### Theorem 10 (Generalized Frobenius-Orbit Collapse and Its Sharp Boundary — UNCONDITIONAL)

Let $X_0$ be a finite-type scheme over a finite field $\mathbb{F}_q \subset \overline{\mathbb{F}}_p$, let $X := X_0 \otimes_{\mathbb{F}_q} \overline{\mathbb{F}}_p$, and let $\Gamma \le \mathrm{Aut}_{\mathbb{F}_q}(X_0)$ be **any** subgroup (not necessarily finitely generated; note that every finitely generated subgroup of $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$ satisfies this hypothesis for some finite subfield $\mathbb{F}_q$).

1. **(Universal collapse on finite-type moduli spaces):** Let $\mathcal{M}_0$ be any finite-type $\mathbb{F}_q$-scheme (or finite-type algebraic space) equipped with an $\mathbb{F}_q$-action of $\Gamma$. Then for every $x \in \mathcal{M}_0(\overline{\mathbb{F}}_p)$, the orbit $\Gamma \cdot x$ is **finite**. In particular, every $\Gamma$-orbit is finite on:
   - $\mathrm{Sym}^m(X)(\overline{\mathbb{F}}_p)$ (finite multisets of $m$ points);
   - $\mathrm{Hilb}^m(X)(\overline{\mathbb{F}}_p)$ (arbitrary $0$-dimensional closed subschemes of length $m$, including non-reduced fat points and jet schemes);
   - $\mathrm{Pic}^\tau(X)(\overline{\mathbb{F}}_p)$ (numerically trivial line bundles, when $X$ is projective).
   When $\Gamma$ is finitely generated with explicit generators, the $\Gamma$-orbit problem on $\mathcal{M}_0(\overline{\mathbb{F}}_p)$ is **decidable**.
2. **(Exact quasi-compactness criterion):** Let $\mathcal{M}_0$ be any locally-of-finite-type $\mathbb{F}_q$-scheme with an $\mathbb{F}_q$-action of $\Gamma$ (such as $\mathrm{Hilb}(X_0)$ or $\mathrm{Pic}(X_0)$ for projective $X_0$). For $x \in \mathcal{M}_0(\overline{\mathbb{F}}_p)$, the orbit $\Gamma \cdot x$ is **finite** if and only if $\Gamma \cdot x$ is contained in a **quasi-compact** (equivalently, finite-type) subscheme of $\mathcal{M}_0 \otimes_{\mathbb{F}_q} \overline{\mathbb{F}}_p$.
3. **(Sharpness — infinite orbits on curves and divisors over $\overline{\mathbb{F}}_p$):** Both positive-dimensional closed subschemes ($\mathrm{Hilb}(X)$) and divisor classes ($\mathrm{NS}(X)$) admit **infinite** orbits under finitely generated $\Gamma \le \mathrm{Aut}_{\mathbb{F}_q}(X_0)$:
   - On $X_0 = \mathbb{A}^2_{\mathbb{F}_q}$, the Hénon automorphism $\gamma(x, y) = (y, x + y^2)$ has an infinite orbit on the line $L = \{y = 0\}$, with $\deg(\gamma^n(L)) = 2^{n-1} \to \infty$ for $n \ge 1$.
   - On $X_0 = E \times E$ ($E/\mathbb{F}_q$ an elliptic curve), the automorphism $\gamma(P, Q) = (P + Q, Q)$ has an infinite orbit on the curve $C = \{0\} \times E$ and on its class $[C] \in \mathrm{NS}(E \times E)$, since $\gamma^n(C) = \{(nQ, Q) : Q \in E\}$ has degree $1 + n^2 \to \infty$ with respect to $\mathcal{O}_{E \times E}(E \times \{0\} + \{0\} \times E)$.

#### Proof

1. Since $x \in \mathcal{M}_0(\overline{\mathbb{F}}_p)$ is a geometric point of a finite-type $\mathbb{F}_q$-scheme (or algebraic space), its residue field is a finite extension $\mathbb{F}_{q^d} \supseteq \mathbb{F}_q$, so $x \in \mathcal{M}_0(\mathbb{F}_{q^d})$. Because every $\gamma \in \Gamma$ is defined over $\mathbb{F}_q \subseteq \mathbb{F}_{q^d}$, $\Gamma$ preserves $\mathcal{M}_0(\mathbb{F}_{q^d})$. Since $\mathcal{M}_0$ is of finite type over $\mathbb{F}_q$, the set $\mathcal{M}_0(\mathbb{F}_{q^d})$ is **finite**, so $|\Gamma \cdot x| \le |\mathcal{M}_0(\mathbb{F}_{q^d})| < \infty$. For $\mathrm{Sym}^m(X_0)$, $\mathrm{Hilb}^m(X_0)$, and $\mathrm{Pic}^\tau(X_0)$, each is a finite-type $\mathbb{F}_q$-scheme (by Grothendieck's finiteness of $\mathrm{Hilb}^P$ and $\mathrm{Pic}^\tau$) carrying the natural $\Gamma$-action over $\mathbb{F}_q$. When $\Gamma$ is finitely generated, breadth-first search from $x$ terminates with $\Gamma \cdot x$.
2. ($\Rightarrow$) A finite subset of closed points is a finite-type closed subscheme. ($\Leftarrow$) Suppose $\Gamma \cdot x \subseteq U(\overline{\mathbb{F}}_p)$ for a quasi-compact subscheme $U \subseteq \mathcal{M}_0 \otimes_{\mathbb{F}_q} \overline{\mathbb{F}}_p$. Covering $U$ by finitely many affine opens of $\mathcal{M}_0 \otimes_{\mathbb{F}_q} \overline{\mathbb{F}}_p$ whose defining data descend to some $\mathbb{F}_{q^e} \supseteq \mathbb{F}_q$, enlarge $e$ so that $x \in \mathcal{M}_0(\mathbb{F}_{q^e})$. Then $\Gamma \cdot x \subseteq U_0(\mathbb{F}_{q^e})$ for a finite-type $\mathbb{F}_{q^e}$-model $U_0$ of $U$, which is finite.
3. For the Hénon map $\gamma(x, y) = (y, x + y^2)$ on $\mathbb{A}^2_{\mathbb{F}_q}$, $\gamma(L) = \{x = 0\}$ (degree $1$), $\gamma^2(L) = \{y - x^2 = 0\}$ (degree $2$), and by induction $\gamma^n(L) = \{f_n(x, y) = 0\}$ where $f_{n+1}(x, y) = f_n(y - x^2, x)$ has leading homogeneous part proportional to $x^{2^n}$ (or $y^{2^{n-1}}$), so $\deg(\gamma^n(L)) = 2^{n-1} \to \infty$ in every characteristic. On $E \times E$, the graph $C_n := \gamma^n(\{0\} \times E) = \{(nQ, Q)\}$ satisfies $C_n \cdot (E \times \{0\}) = 1$ and $C_n \cdot (\{0\} \times E) = \deg([n]_E) = n^2$, so $C_n \cdot (E \times \{0\} + \{0\} \times E) = 1 + n^2 \to \infty$. $\blacksquare$

> **Remark (Why non-finitely-generated $\mathrm{Aut}_{\mathbb{F}_q}(X_0)$ still collapses on points).** Even if $X_0/\mathbb{F}_q$ has a *non-finitely-generated* group of $\mathbb{F}_q$-automorphisms, Part 1 still forces every orbit on $X(\overline{\mathbb{F}}_p)$ to be finite. To obtain infinite point-orbits over $\overline{\mathbb{F}}_p$, $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(X)$ must fail to descend to any single finite subfield $\mathbb{F}_q$ (as happens for positive-dimensional or Cremona-type groups such as $\mathrm{Aut}(\mathbb{A}^2_{\overline{\mathbb{F}}_p})$).

---

### 1.2 Defeating Local Finiteness of $\mathrm{SL}_2(\overline{\mathbb{F}}_p)$ via Characteristic-Free Free Groups in $\mathrm{SL}_2(k[t, t^{-1}])$

In the companion paper, we observed a second obstruction in characteristic $p$: $\mathrm{SL}_2(\overline{\mathbb{F}}_p) = \bigcup_{n \ge 1} \mathrm{SL}_2(\mathbb{F}_{p^n})$ is **locally finite**, so no free group $F_2$ embeds into $\mathrm{SL}_2(\overline{\mathbb{F}}_p)$. Theorem 10(3) shows that lifting from **points** ($\overline{\mathbb{F}}_p$-representations) to **curves** ($\overline{\mathbb{F}}_p[t, t^{-1}]$-representations) escapes Frobenius-Orbit Collapse. We now prove that this lift *also* completely defeats the local-finiteness obstruction in **every** characteristic, including characteristic $2$.

#### Theorem 11 (Characteristic-Free $F_2 \hookrightarrow \mathrm{SL}_2(k[t, t^{-1}])$ and Character-Variety Curve Orbits)

1. **(Characteristic-free free group — UNCONDITIONAL):** Let $k$ be **any** field of **any** characteristic (including $\mathbb{F}_2$ and $\overline{\mathbb{F}}_p$). Set
   $$
   A := \begin{pmatrix} t^3 & 0 \\ 0 & t^{-3} \end{pmatrix}, \qquad S := \begin{pmatrix} t & t + 1 \\ 1 & 1 \end{pmatrix}, \qquad B := S A S^{-1} \in \mathrm{SL}_2(k[t, t^{-1}]).
   $$
   Then $A$ and $B$ generate a **free group of rank $2$** inside $\mathrm{SL}_2(k[t, t^{-1}])$.
2. **(Infinite curve orbits on character varieties over $\overline{\mathbb{F}}_p$ — UNCONDITIONAL):** Let $\Sigma_g$ ($g \ge 4$) be a closed oriented surface and $\mathcal{X}_{\overline{\mathbb{F}}_p} = \mathrm{Hom}(\pi_1 \Sigma_g, \mathrm{SL}_2)/\!/\mathrm{SL}_2$ its $\mathrm{SL}_2$-character variety over $\overline{\mathbb{F}}_p$ ($p > 2$). Although every $\mathrm{Out}(\pi_1 \Sigma_g)$-orbit on **points** $\mathcal{X}(\overline{\mathbb{F}}_p)$ is finite (Theorem 9), the embedding $F_2 \hookrightarrow \mathrm{SL}_2(\mathbb{F}_p[t, t^{-1}])$ produces Zariski-closed rational curves $C \subset \mathcal{X}_{\overline{\mathbb{F}}_p}$ whose $\mathrm{Out}(\pi_1 \Sigma_g)$-orbits are **infinite** and whose generic representations are absolutely irreducible with free-group image of arbitrary finite rank $d$.
3. **(Conditional curve-pinching pathway over $\overline{\mathbb{F}}_p$ — CONDITIONAL):** If $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(\mathcal{X}_{\overline{\mathbb{F}}_p}) \cong H^1(\Sigma_g; \mathbb{Z}/2) \rtimes \mathrm{Out}(\pi_1 \Sigma_g)$ (the characteristic-$p$ analogue of Marché–Simon rigidity) and the curves are rigidified against $\mathrm{PGL}_2(\overline{\mathbb{F}}_p)$ reparametrizations (e.g., via pullback to a curve $D$ with $\mathrm{Aut}_{\overline{\mathbb{F}}_p}(D) = \{1\}$), then curve-pinching on $\mathcal{X}_{\overline{\mathbb{F}}_p}$ yields a $\Sigma^0_1$-hard affine variety isomorphism problem over $\overline{\mathbb{F}}_p$.

#### Proof

1. Notice that $\det(S) = t - (t + 1) = -1 \in \mathbb{Z}^\times$ over $\mathbb{Z}$, so $S^{-1} = \begin{pmatrix} -1 & t+1 \\ 1 & -t \end{pmatrix}$ and $B = S A S^{-1} \in \mathrm{SL}_2(\mathbb{Z}[t, t^{-1}])$ reduces to $\mathrm{SL}_2(k[t, t^{-1}])$ over every field $k$. Embed $k[t, t^{-1}] \hookrightarrow k((t^{-1}))$ and let $v : k((t^{-1}))^\times \to \mathbb{Z}$ be the $t^{-1}$-adic valuation ($v(t) = -1$, $v(t^{-1}) = 1$, $v(0) = +\infty$, $v(\infty) = -\infty$). Consider the Möbius action of $\mathrm{SL}_2(k((t^{-1})))$ on $\mathbb{P}^1(k((t^{-1})))$ and define two subsets:
   $$
   U_A := \{z : v(z) \le -2 \text{ or } v(z) \ge 2\}, \qquad U_B := \{z : v(z - t) \ge 1 \text{ or } v(z - (t+1)) \ge 1\}.
   $$
   Every $z \in U_B$ satisfies $v(z) = -1$, so $U_A \cap U_B = \emptyset$.
   - *Action of $A^n$ ($n \neq 0$):* For any $z \notin U_A$, we have $-1 \le v(z) \le 1$. Since $A^n(z) = t^{6n} z$, we get $v(A^n(z)) = -6n + v(z)$, hence $|v(A^n(z))| \ge 6|n| - 1 \ge 5 \ge 2$, so $A^n(z) \in U_A$.
   - *Action of $B^n = S A^n S^{-1}$ ($n \neq 0$):* For any $z \notin U_B$, we have $S^{-1}(z) = \frac{-(z - (t+1))}{z - t}$.
     - If $v(z) < -1$, then $v(z - (t+1)) = v(z) = v(z - t)$, so $v(S^{-1}(z)) = 0$.
     - If $v(z) > -1$, then $v(z - (t+1)) = -1 = v(z - t)$, so $v(S^{-1}(z)) = 0$.
     - If $v(z) = -1$, then since $z \notin U_B$, both $v(z - t)$ and $v(z - (t+1))$ lie in $\{-1, 0\}$, so $-1 \le v(S^{-1}(z)) \le 1$.
     In all cases $S^{-1}(z) \notin U_A$, so $w := A^n(S^{-1}(z))$ satisfies $|v(w)| \ge 5$. Now $S(w) = t + \frac{1}{w+1}$ and $S(w) - (t+1) = \frac{-w}{w+1}$:
     - If $v(w) \le -5$, then $v(S(w) - t) = -v(w+1) = -v(w) \ge 5 \ge 1$, so $S(w) \in U_B$.
     - If $v(w) \ge 5$, then $v(S(w) - (t+1)) = v(w) \ge 5 \ge 1$, so $S(w) \in U_B$.
   By the Ping-Pong Lemma (testing on $z = 1 \notin U_A \cup U_B$), $\langle A, B \rangle \cong F_2$ in $\mathrm{SL}_2(k[t, t^{-1}])$.

2. Since $F_2$ contains a free subgroup $F_d$ of any finite rank $d$ (e.g., $\langle B^j A B^{-j} : 1 \le j \le d \rangle$), factoring $\pi_1 \Sigma_g \twoheadrightarrow F_g \to F_2 \hookrightarrow \mathrm{SL}_2(\mathbb{F}_p[t, t^{-1}])$ yields a family of representations $\rho : \pi_1 \Sigma_g \to \mathrm{SL}_2(\mathbb{F}_p[t, t^{-1}])$ whose image contains $A$ and $B$. Because $A$ and $B$ have no common eigenvector over $\overline{\mathbb{F}_p(t)}$, $\rho$ is absolutely irreducible. Letting $C \subset \mathcal{X}_{\overline{\mathbb{F}}_p}$ be the Zariski closure of the induced morphism $\mathbb{G}_m \to \mathcal{X}_{\overline{\mathbb{F}}_p}$, the handle-slide automorphism $\theta_n(x_g) = x_g x_1^n$ sends $\mathrm{tr}(\rho(x_g))$ to $\mathrm{tr}(\rho(x_g) A^n)$, whose Laurent-polynomial degree in $t$ grows linearly with $|n| \to \infty$; hence the $\mathrm{Out}(\pi_1 \Sigma_g)$-orbit of $C$ is infinite.

3. Under characteristic-$p$ Marché–Simon rigidity, the pinching-and-conductor reduction of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) reduces isomorphism of the pinched affine varieties to $\mathrm{Out}(\pi_1 \Sigma_g)$-equivalence of the pinched curve configurations, where rigidifying the curve parametrization forces the induced automorphism on the generic representation to preserve the word-problem handle-slide orbit. $\blacksquare$

---

### 1.3 Unconditional Characteristic-Free Base-Immunity for Noncommutative Derived Equivalence

While commutative affine variety isomorphism over $\overline{\mathbb{F}}_p$ remains constrained by Theorem 10 and characteristic-$p$ automorphism rigidity, **noncommutative derived equivalence** breaches the characteristic-$p$ wall completely and unconditionally—over every field of every characteristic, and indeed over every nonzero commutative Noetherian ring.

#### Theorem 12 (Universal Characteristic-Free Undecidability of Noncommutative Derived Equivalence — UNCONDITIONAL)

Let $R$ be **any** nonzero commutative Noetherian ring (in particular, **any** field $k$ of **any** characteristic, including $\overline{\mathbb{F}}_p$, $\mathbb{F}_q$, $\mathbb{Q}$, $\overline{\mathbb{Q}}$, $\mathbb{C}$, $\mathbb{R}$, $\mathbb{Q}_p$). Then the derived equivalence problem
$$
\mathrm{Perf}(A) \simeq_R \mathrm{Perf}(B) \qquad (\text{as } R\text{-linear triangulated categories})
$$
for finitely presented associative $R$-algebras $A, B$ is $\Sigma^0_1$-hard and undecidable.

#### Proof

Fix a finitely presented infinite group $Q$ with $\Sigma^0_1$-complete word problem $\mathcal{W}$. By the Adyan–Rabin construction (for the Markov property of being trivial), there is a computable map $w \mapsto G_w$ producing a finitely presented group $G_w$ such that:
- if $w \in \mathcal{W}$, then $G_w = \{1\}$;
- if $w \notin \mathcal{W}$, then $Q$ embeds in $G_w$, so $|G_w| = \infty$.

Form the finitely presented associative $R$-algebra $A_w := R[G_w]$ and set $B := R$. We claim $\mathrm{Perf}(A_w) \simeq_R \mathrm{Perf}(R) \iff w \in \mathcal{W}$.
- ($\Leftarrow$) If $w \in \mathcal{W}$, then $G_w = \{1\}$, so $A_w = R$ and $\mathrm{Perf}(A_w) = \mathrm{Perf}(R)$.
- ($\Rightarrow$) Suppose $F : \mathrm{Perf}(A_w) \xrightarrow{\sim} \mathrm{Perf}(R)$ is an $R$-linear triangulated equivalence. Put $T := F(A_w) \in \mathrm{Perf}(R)$, which is a bounded complex of finitely generated projective $R$-modules. Then
  $$
  A_w^{\mathrm{op}} \cong \mathrm{End}_{\mathrm{Perf}(A_w)}(A_w) \cong \mathrm{End}_{\mathrm{Perf}(R)}(T) = H^0\!\left(\mathrm{Hom}^\bullet_R(T, T)\right).
  $$
  Because $T$ is a bounded complex of finitely generated projective $R$-modules, $\bigoplus_{i \in \mathbb{Z}} \mathrm{Hom}_R(T^i, T^i)$ is a finitely generated $R$-module. Since $R$ is **Noetherian**, its subquotient $H^0(\mathrm{Hom}^\bullet_R(T, T)) \cong A_w^{\mathrm{op}}$ is a finitely generated $R$-module. Choosing a maximal ideal $\mathfrak{m} \subset R$ with residue field $k := R/\mathfrak{m}$, it follows that $k[G_w] \cong R[G_w] \otimes_R k$ is finite-dimensional over $k$. Hence $|G_w| = \dim_k k[G_w] < \infty$, which forces $G_w = \{1\}$ and $w \in \mathcal{W}$. $\blacksquare$

---

## 2. The Affine vs. Projective Derived-Equivalence Dichotomy

In [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) (Theorem 6), we proved that $D^b(\mathrm{Coh}(X)) \simeq_k D^b(\mathrm{Coh}(Y))$ is base-immune $\Sigma^0_1$-complete for reduced affine varieties over every characteristic-$0$ field $k$. We now prove the sharp projective counterpart: across curves, canonically polarized varieties, Fano varieties, and **all abelian varieties of arbitrary dimension**, projective derived equivalence collapses to **unconditionally decidable** over $\overline{\mathbb{Q}}$ and $\mathbb{C}$.

### Theorem 13 (Projective Derived-Equivalence and Abelian Variety Isomorphism Collapse — UNCONDITIONAL)

Let $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$. There is an algorithm which, given defining homogeneous ideals over $\mathbb{Q}$ of two smooth projective $\mathbb{Q}$-varieties $X, Y$, decides whether $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ (as $K$-linear triangulated categories) in each of the following classes:

1. **Smooth projective curves** of arbitrary genus $g \ge 0$;
2. **Canonically polarized** ($K_X, K_Y$ ample) and **Fano** ($-K_X, -K_Y$ ample) smooth projective varieties of arbitrary dimension;
3. **Abelian varieties** $(A, 0_A)$ and $(B, 0_B)$ of arbitrary dimension $g \ge 1$.
4. **(Unpolarized abelian variety isomorphism):** There is likewise an algorithm deciding whether $A_K \cong_K B_K$ (unpolarized!) for arbitrary abelian varieties $A, B$ over $\mathbb{Q}$.

#### Proof

First note that since $X, Y$ are defined over $\mathbb{Q}$, $D^b(\mathrm{Coh}(X_{\overline{\mathbb{Q}}})) \simeq_{\overline{\mathbb{Q}}} D^b(\mathrm{Coh}(Y_{\overline{\mathbb{Q}}})) \iff D^b(\mathrm{Coh}(X_{\mathbb{C}})) \simeq_{\mathbb{C}} D^b(\mathrm{Coh}(Y_{\mathbb{C}}))$: indeed, by Orlov's representability theorem every equivalence is of Fourier–Mukai type, and in each of the three classes below it reduces to an algebraic/discrete isomorphism condition invariant under $\overline{\mathbb{Q}} \hookrightarrow \mathbb{C}$.

**Part 2 (Canonically polarized and Fano varieties):** By the **Bondal–Orlov Reconstruction Theorem** (2001), when $K_X$ or $-K_X$ is ample, $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ holds if and only if $X_K \cong_K Y_K$. Unconditional decidability follows directly from Theorem 3(2) of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md).

**Part 1 (Smooth projective curves):** Computably determine the genera $g_X = h^0(X, \omega_X)$ and $g_Y = h^0(Y, \omega_Y)$ from graded free resolutions. By Orlov's representability theorem, a derived equivalence preserves Hochschild homology $\mathrm{HH}_1(C) \cong H^0(\Omega^1_C) \oplus H^1(\mathcal{O}_C)$ (dimension $2g$), so $g_X \neq g_Y$ implies $D^b(X_K) \not\simeq D^b(Y_K)$. When $g_X = g_Y = 0$, $X_K \cong \mathbb{P}^1_K \cong Y_K$ (always equivalent). When $g_X = g_Y \ge 2$, $K_X$ and $K_Y$ are ample and Part 2 applies. When $g_X = g_Y = 1$, $X_K$ and $Y_K$ are elliptic curves, and $D^b(X_K) \simeq_K D^b(Y_K) \iff X_K \cong_K Y_K$ (e.g., by Orlov's theorem below, or because $\mathrm{Pic}^0$ of the moduli of skyscraper sheaves recovers the elliptic curve); this reduces to Part 4 (or directly to computing and comparing the $j$-invariants $j(X), j(Y) \in \mathbb{Q}$).

**Part 3 (Abelian varieties — Derived Equivalence):**
If $\dim A \neq \dim B$, they cannot be derived equivalent (derived equivalence preserves dimension via Hochschild homology). Assume $\dim A = \dim B = g \ge 1$.

- *Step 1 (Constructing $\widehat{A}, \widehat{B}$ and testing isogeny):* Let $L_A = \mathcal{O}_A(1)$ and $L_B = \mathcal{O}_B(1)$ be the given very ample polarizations. The finite subgroup schemes $K(L_A) = \{x \in A : T_x^* L_A \cong L_A\}$ and $K(L_B)$ are computable via Gröbner bases, yielding explicit projective models of the dual abelian varieties $\widehat{A} = A / K(L_A)$ and $\widehat{B} = B / K(L_B)$ over $\mathbb{Q}$.
  By **Orlov's Theorem** (2002, Theorem 2.19), $D^b(\mathrm{Coh}(A_K)) \simeq_K D^b(\mathrm{Coh}(B_K))$ if and only if there exists a **symplectic isomorphism**
  $$
  f = \begin{pmatrix} f_1 & f_2 \\ f_3 & f_4 \end{pmatrix} : A_K \times \widehat{A}_K \xrightarrow{\;\sim\;} B_K \times \widehat{B}_K, \qquad f^\dagger f = \mathrm{id}_{A_K \times \widehat{A}_K},
  $$
  where $f^\dagger := \begin{pmatrix} \widehat{f_4} & -\widehat{f_2} \\ -\widehat{f_3} & \widehat{f_1} \end{pmatrix} : B_K \times \widehat{B}_K \to A_K \times \widehat{A}_K$.
  By **Masser–Wüstholz** (1993, 1995), there is an explicit computable bound $D_0$ (in terms of $g$ and the projective equations/heights of $A, B, \widehat{A}, \widehat{B}$) such that:
  (a) $A_{\overline{\mathbb{Q}}}$ and $B_{\overline{\mathbb{Q}}}$ are isogenous iff there exists an isogeny $\beta : A_{\overline{\mathbb{Q}}} \to B_{\overline{\mathbb{Q}}}$ of degree $\le D_0$;
  (b) $\mathrm{End}_{\overline{\mathbb{Q}}}(A \times \widehat{A} \times B \times \widehat{B})$ is generated as a $\mathbb{Z}$-module by endomorphisms of degree $\le D_0$.
  Since the scheme of abelian-variety homomorphisms of degree $\le D_0$ is $0$-dimensional and of finite type over $\mathbb{Q}$, we computably enumerate all its $\overline{\mathbb{Q}}$-points (over a computable number field $L$) and determine their exact $\mathbb{Z}$-linear relations via the faithful tangent-space representation $T_0$. This yields explicit $\mathbb{Z}$-bases for
  $$
  R_A := \mathrm{End}_{\overline{\mathbb{Q}}}(A \times \widehat{A}), \qquad \Lambda := \mathrm{Hom}_{\overline{\mathbb{Q}}}(A \times \widehat{A}, B \times \widehat{B}),
  $$
  together with the exact composition law and the involution $f \mapsto f^\dagger$ (computed by matching duals on $\mathrm{Pic}^0$).

- *Step 2 (Automatic symplectic $\mathbb{Q}$-isogeny):* Check whether $A_{\overline{\mathbb{Q}}}$ and $B_{\overline{\mathbb{Q}}}$ are isogenous. If not, then $A \times \widehat{A} \sim A^2$ and $B \times \widehat{B} \sim B^2$ are not isogenous (by Poincaré complete reducibility), so no symplectic isomorphism exists and we output **NO**. Otherwise, computably find an isogeny $\beta : A_{\overline{\mathbb{Q}}} \to B_{\overline{\mathbb{Q}}}$ and form the explicit **symplectic $\mathbb{Q}$-isogeny**
  $$
  \alpha := \beta \times \widehat{\beta}^{-1} \in \Lambda \otimes_{\mathbb{Z}} \mathbb{Q}, \qquad \alpha^\dagger \alpha = \begin{pmatrix} \beta^{-1} & 0 \\ 0 & \widehat{\beta} \end{pmatrix} \begin{pmatrix} \beta & 0 \\ 0 & \widehat{\beta}^{-1} \end{pmatrix} = \mathrm{id}_{A \times \widehat{A}}.
  $$

- *Step 3 (Exact tensor reduction to Grunewald–Segal for $\mathrm{GL}_m(\mathbb{Z})$):* Set $V := R_A \otimes_{\mathbb{Z}} \mathbb{Q}$ (of computable dimension $m$) and define the two explicit full-rank $\mathbb{Z}$-lattices in $V$:
  $$
  L_1 := R_A, \qquad L_2 := \alpha^{-1} \Lambda \subset V.
  $$
  Because $\alpha^\dagger \alpha = 1$, a morphism $f = \alpha x \in \Lambda$ ($x \in L_2$) satisfies $f^\dagger f = \mathrm{id}$ if and only if $x \in L_2$ and $x^\dagger x = 1$.
  **Claim:** *There exists $x \in L_2$ with $x^\dagger x = 1$ if and only if there exists $x \in V$ such that $x^\dagger x = 1$ and $L_x(L_1) = L_2$ (where $L_x(v) := xv$ is left multiplication).*
  - ($\Rightarrow$) If $x \in L_2$ satisfies $x^\dagger x = 1$, then $f := \alpha x \in \Lambda$ is an actual morphism of abelian varieties whose dual $f^\dagger \in \mathrm{Hom}(B \times \widehat{B}, A \times \widehat{A})$ is also an actual morphism satisfying $f^\dagger f = \mathrm{id}$. Since $\dim(A \times \widehat{A}) = \dim(B \times \widehat{B})$, $f$ is an isomorphism with inverse $f^\dagger$. Composition with $f$ is a bijection $R_A \xrightarrow{\sim} \Lambda$, so applying $\alpha^{-1}$ gives $L_x(L_1) = L_2$.
  - ($\Leftarrow$) If $L_x(L_1) = L_2$, then since $1 \in L_1 = R_A$, we immediately have $x = L_x(1) \in L_2$.

  Now choose any computable $\tau \in \mathrm{GL}(V)(\mathbb{Q})$ with $\tau(L_1) = L_2$. Fix a $\mathbb{Q}$-basis $e_1, \dots, e_m$ of $V$, let $\rho_{e_i} \in \mathrm{End}(V)$ denote right multiplication $v \mapsto v e_i$, and define the $V$-valued bilinear form $B \in \mathrm{Hom}(V \otimes V, V_{\mathrm{triv}})$ by $B(u, v) := u^\dagger v$. Let $\Gamma := \mathrm{GL}(L_1) \cong \mathrm{GL}_m(\mathbb{Z})$ act rationally on the finite-dimensional $\mathbb{Q}$-vector space
  $$
  W := \mathrm{End}(V)^m \oplus \mathrm{Hom}(V \otimes V, V_{\mathrm{triv}})
  $$
  by $\gamma \cdot (A_1, \dots, A_m; \, C) := (\gamma A_1 \gamma^{-1}, \dots, \gamma A_m \gamma^{-1}; \, C \circ (\gamma^{-1} \otimes \gamma^{-1}))$. Define the two explicit rational vectors
  $$
  \mathbf{w}_1 := (\rho_{e_1}, \dots, \rho_{e_m}; \, B), \qquad \mathbf{w}_2 := (\tau^{-1} \rho_{e_1} \tau, \dots, \tau^{-1} \rho_{e_m} \tau; \, B \circ (\tau \otimes \tau)) \in W(\mathbb{Q}).
  $$
  We verify that $\gamma \cdot \mathbf{w}_1 = \mathbf{w}_2$ for some $\gamma \in \mathrm{GL}(L_1)$ **if and only if** $L_x(L_1) = L_2$ and $x^\dagger x = 1$ for $x := (\tau \gamma)(1)$:
  - $\gamma \rho_{e_i} \gamma^{-1} = \tau^{-1} \rho_{e_i} \tau$ for all $i \iff \tau \gamma$ commutes with all right multiplications $\rho_{e_i} \iff \tau \gamma = L_x$ for $x := (\tau \gamma)(1) \in V$. Since $\gamma(L_1) = L_1$ and $\tau(L_1) = L_2$, this automatically gives $L_x(L_1) = L_2$.
  - $B(\gamma^{-1} u, \gamma^{-1} v) = B(\tau u, \tau v)$ for all $u, v \in V \iff B(\tau \gamma u', \tau \gamma v') = B(u', v')$ for all $u', v' \in V \iff B(x u', x v') = B(u', v')$ for all $u', v' \in V \iff (u')^\dagger (x^\dagger x) v' = (u')^\dagger v'$ for all $u', v' \in V \iff x^\dagger x = 1$ (setting $u' = v' = 1$ gives the reverse implication).

  By **Grunewald–Segal (1980, Theorem A)**, deciding whether there exists $\gamma \in \mathrm{GL}_m(\mathbb{Z})$ with $\gamma \cdot \mathbf{w}_1 = \mathbf{w}_2$ is **unconditionally decidable**.

**Part 4 (Unpolarized abelian variety isomorphism $A_K \cong_K B_K$):**
Test whether $A_{\overline{\mathbb{Q}}}$ and $B_{\overline{\mathbb{Q}}}$ are isogenous; if not, output **NO**. Otherwise, find an explicit isogeny $\beta : A_{\overline{\mathbb{Q}}} \to B_{\overline{\mathbb{Q}}}$ of degree $d := \deg(\beta) \ge 1$, compute $R_A := \mathrm{End}_{\overline{\mathbb{Q}}}(A)$, $V := R_A \otimes \mathbb{Q}$, $L_1 := R_A$, and $L_2 := \beta^{-1} \mathrm{Hom}_{\overline{\mathbb{Q}}}(A, B) \subset V$. On $V$, the degree function $P_{\deg}(x) := \det(x|_{H_1(A, \mathbb{Q})}) \ge 0$ is a homogeneous polynomial of degree $2g$, computable by evaluating $\deg(x)$ (via Gröbner bases) on the grid $\{0, 1, \dots, 2g\}^m \subset L_1$. Let $S \in \mathrm{Sym}^{2g}(V^*)$ be its unique symmetric $2g$-linear polarization. Because $P_{\deg}(xu) = P_{\deg}(x) P_{\deg}(u)$ for all $x, u \in V$, polarization yields $S(xu_1, \dots, xu_{2g}) = P_{\deg}(x) S(u_1, \dots, u_{2g})$.

A morphism $f = \beta x \in \mathrm{Hom}_{\overline{\mathbb{Q}}}(A, B)$ ($x \in L_2$) is an isomorphism if and only if $\deg(f) = 1$, i.e., $P_{\deg}(x) = d^{-1}$ (which automatically forces $L_x(L_1) = L_2$, since composition with an isomorphism $f$ maps $R_A$ bijectively onto $\mathrm{Hom}(A, B)$). Repeating Step 3 with $W' := \mathrm{End}(V)^m \oplus \mathrm{Sym}^{2g}(V^*)$, $\mathbf{w}'_1 := (\rho_{e_1}, \dots, \rho_{e_m}; \, d^{-1} S)$, and $\mathbf{w}'_2 := (\tau^{-1} \rho_{e_1} \tau, \dots, \tau^{-1} \rho_{e_m} \tau; \, S \circ \tau^{\otimes 2g})$ reduces $A_K \cong_K B_K$ identically to Grunewald–Segal's Theorem A for $\mathrm{GL}_m(\mathbb{Z})$. $\blacksquare$

---

### Proposition 14 (Conditional Decidability for K3 Surfaces — CONDITIONAL)

Let $X, Y$ be smooth projective K3 surfaces over $\mathbb{Q}$. Assume an effective procedure computing, from defining equations of a K3 surface $X/\mathbb{Q}$, its Picard lattice $\mathrm{NS}(X_{\overline{\mathbb{Q}}}) \hookrightarrow H^2(X_{\mathbb{C}}, \mathbb{Z}) \cong \Lambda_{\mathrm{K3}}$ together with the Hodge endomorphism ring $\mathrm{End}_{\mathrm{Hdg}}(T(X_{\mathbb{C}}))$ (equivalently, an effective Kuga–Satake correspondence). Then both unpolarized isomorphism $X_{\mathbb{C}} \cong Y_{\mathbb{C}}$ and derived equivalence $D^b(\mathrm{Coh}(X_{\mathbb{C}})) \simeq_{\mathbb{C}} D^b(\mathrm{Coh}(Y_{\mathbb{C}}))$ are **decidable**.

#### Proof Sketch

By **Orlov's Derived Torelli Theorem** (1997), $D^b(\mathrm{Coh}(X_{\mathbb{C}})) \simeq_{\mathbb{C}} D^b(\mathrm{Coh}(Y_{\mathbb{C}}))$ holds iff there is a Hodge isometry $\widetilde{H}(X_{\mathbb{C}}, \mathbb{Z}) \xrightarrow{\sim} \widetilde{H}(Y_{\mathbb{C}}, \mathbb{Z})$ of Mukai lattices (and by the classical Torelli theorem, $X_{\mathbb{C}} \cong Y_{\mathbb{C}}$ iff there is a Hodge isometry $H^2(X_{\mathbb{C}}, \mathbb{Z}) \xrightarrow{\sim} H^2(Y_{\mathbb{C}}, \mathbb{Z})$). Given the explicit integral lattices and the rational Hodge endomorphism algebras (whose commutant in $\mathrm{O}(T(X) \otimes \mathbb{Q})$ is an explicit reductive $\mathbb{Q}$-group preserving the complex line $H^{2,0}$), existence of an integral Hodge isometry reduces to the arithmetic lattice-orbit problem of Grunewald–Segal (1980). $\blacksquare$

> **Summary of the Affine vs. Projective Derived-Equivalence Dichotomy.**
> - **Affine varieties** ([w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), Theorem 6): $D^b(\mathrm{Coh}(X)) \simeq_k D^b(\mathrm{Coh}(Y))$ is **base-immune $\Sigma^0_1$-complete** over every field $k$ of characteristic $0$ (including $\mathbb{C}$).
> - **Smooth projective varieties** (Theorem 13): $D^b(\mathrm{Coh}(X_K)) \simeq_K D^b(\mathrm{Coh}(Y_K))$ collapses to **unconditionally decidable** over $\overline{\mathbb{Q}}$ and $\mathbb{C}$ for all curves, canonically polarized varieties, Fano varieties, and abelian varieties (and conditionally for K3 surfaces).

---

## 3. The Kawamata–Morrison Cone-Collapse Theorem and the Three-Wall Classification for Open Problem 6

In [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md), we identified two walls blocking undecidability for unpolarized smooth projective isomorphism over $\overline{\mathbb{Q}}$ and $\mathbb{C}$: the **Finite-Type Wall** (intrinsic ample class) and the **Arithmetic-Group Wall** (arithmetic $\mathrm{Aut}(X)$). We now uncover a **third, strictly stronger geometric wall**: **even when $\mathrm{Aut}(X)$ is infinite** (and regardless of whether $\mathrm{Aut}(X)$ is arithmetic!), the existence of a **rational polyhedral fundamental domain** for $\mathrm{Aut}(X)$ on $\mathrm{Amp}(X)$ collapses the isomorphism functor to a **finite** union of finite-type Hilbert components, killing witness-degree explosion.

### Theorem 15 (The Kawamata–Morrison Cone-Collapse Theorem — UNCONDITIONAL)

Let $X, Y$ be smooth projective varieties of dimension $n \ge 1$ over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$, with fixed ample divisor classes $H_X \in N^1(X_K)$ and $H_Y \in N^1(Y_K)$.

1. **(Universal degree-bounding collapse):** Suppose $\mathrm{Amp}(X_K) \subseteq N^1(X_K)_{\mathbb{R}}$ admits a **rational polyhedral fundamental domain** $\Pi_X \subseteq \mathrm{Nef}(X_K)$ under the action of $\mathrm{Aut}(X_K)$ (meaning $\Pi_X$ is a rational polyhedral cone generated by finitely many nonzero primitive integral nef classes $R_1, \dots, R_r \in N^1(X_K)$ and $\mathrm{Aut}(X_K) \cdot (\Pi_X \cap \mathrm{Amp}(X_K)) = \mathrm{Amp}(X_K)$). Triangulate $\Pi_X$ into finitely many simplicial cones $\sigma_1, \dots, \sigma_s$, each with lattice index $m_\sigma \ge 1$. Then:
   - Every ample integral class $D \in \sigma \cap N^1(X_K)$ with $D^n = H_Y^n$ writes as $D = \sum_{i} a_i R_i$ ($m_\sigma a_i \in \mathbb{Z}_{\ge 0}$) satisfying the **universal linear bound**
     $$
     \sum_{i} a_i \le H_Y^n.
     $$
   - Consequently, the finite set $\mathcal{B}(\Pi_X, H_Y^n) := \bigcup_{\sigma} \left\{ D = \sum a_i R_i \in \sigma \cap N^1(X_K) : \sum a_i \le H_Y^n \right\}$ satisfies:
     $$
     X_K \cong_K Y_K \iff \bigcup_{D \in \mathcal{B}(\Pi_X, H_Y^n)} \underline{\mathrm{Isom}}^{P_D}_K(X_K, Y_K)(K) \neq \emptyset,
     $$
     where $P_D(t) := \chi(X_K, (H_X \otimes D)^{\otimes t})$ is the Hilbert polynomial of a graph with respect to $p_1^* H_X \otimes p_2^* H_Y$.
2. **(Unconditional decidability for Mori Dream Spaces and effective Cone-Conjecture varieties):** Whenever $X, Y$ are given over $\mathbb{Q}$ together with explicit divisor representatives for a basis of $N^1(X_{\overline{\mathbb{Q}}})$ and an explicit rational polyhedral fundamental domain $\Pi_X$ for $\mathrm{Aut}(X_{\overline{\mathbb{Q}}})$ on $\mathrm{Amp}(X_{\overline{\mathbb{Q}}})$, unpolarized isomorphism $X_K \cong_K Y_K$ is **unconditionally decidable** for $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$. In particular, unpolarized smooth projective isomorphism is **unconditionally decidable** over $\overline{\mathbb{Q}}$ and $\mathbb{C}$ for:
   - **all Mori Dream Spaces** (given with their nef cone or Cox ring, where $\Pi_X = \mathrm{Nef}(X)$ and $\mathrm{Aut}(X)/\mathrm{Aut}^0(X)$ is finite);
   - **all smooth projective toric varieties** (given by their fans);
   - **all del Pezzo surfaces** (blow-ups of $\mathbb{P}^2$ at $\le 8$ general points) and **all smooth projective spherical varieties**.
   Moreover, when $\mathrm{Nef}(X_{\overline{\mathbb{Q}}})$ is rational polyhedral and $H^1(\mathcal{O}_X) = 0$ (which holds for all Mori Dream Spaces), the barycenter $L_X^{\mathrm{can}} := \sum_{i=1}^r R_i \in \mathrm{Amp}(X_{\overline{\mathbb{Q}}})$ is $\mathrm{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$-invariant, so a computable multiple $m L_X^{\mathrm{can}}$ is an intrinsic $\mathbb{Q}$-rational ample polarization, yielding unconditional decidability over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$.

#### Proof

1. Let $\sigma = \mathrm{Cone}(R_1, \dots, R_k) \subseteq \Pi_X \subseteq \mathrm{Nef}(X_K)$ be one of the finitely many simplicial cones in a triangulation of $\Pi_X$, where $R_1, \dots, R_k \in N^1(X_K)$ are linearly independent nonzero primitive integral nef classes, and let $m_\sigma := [N^1(X_K) \cap \mathrm{span}_{\mathbb{R}}(\sigma) : \bigoplus_{i=1}^k \mathbb{Z} R_i] \ge 1$. Any $D \in \sigma \cap N^1(X_K)$ writes uniquely as $D = \sum_{i=1}^k a_i R_i$ with $m_\sigma a_i \in \mathbb{Z}_{\ge 0}$.
   **Claim:** *If $D \in \sigma \cap N^1(X_K)$ is **ample**, then $R_i \cdot D^{n-1} \ge 1$ for every $i = 1, \dots, k$.*
   - *Proof of Claim:* Suppose for contradiction that $R_i \cdot D^{n-1} = 0$. If $n = 1$, then $R_i \cdot D^0 = \deg(R_i) = 0$ contradicts $R_i \neq 0$ nef. If $n \ge 2$, choose $m \gg 0$ so that $mD$ is very ample, and cut $X_K$ by $n - 2$ general hyperplanes in $|mD|$ (Bertini's theorem) to obtain a smooth projective surface $S \subset X_K$ (with $S = X_K$ if $n = 2$). On $S$, $D|_S$ is ample, $R_i|_S$ is nef, and $(R_i|_S) \cdot (D|_S) = m^{n-2}(R_i \cdot D^{n-1}) = 0$. By the **Hodge Index Theorem** on $S$, $(R_i|_S)^2 \le 0$, with equality iff $R_i|_S \equiv_{\mathrm{num}} 0$. Because $R_i|_S$ is nef, $(R_i|_S)^2 \ge 0$, forcing $R_i|_S \equiv_{\mathrm{num}} 0$ in $N^1(S)$. By the **Lefschetz Hyperplane Theorem** (for $n \ge 3$, $H^2(X_K, \mathbb{Q}) \hookrightarrow H^2(S, \mathbb{Q})$ is injective), $R_i \equiv_{\mathrm{num}} 0$ in $N^1(X_K)$, contradicting $R_i \neq 0$. Thus $R_i \cdot D^{n-1} > 0$, and since $R_i, D \in N^1(X_K)$ are integral, $R_i \cdot D^{n-1} \in \mathbb{Z}_{\ge 1}$.

   Consequently, for every ample $D \in \sigma \cap N^1(X_K)$ with $D^n = H_Y^n$:
   $$
   H_Y^n = D^n = D \cdot D^{n-1} = \sum_{i=1}^k a_i \big(R_i \cdot D^{n-1}\big) \ge \sum_{i=1}^k a_i \cdot 1 = \sum_{i=1}^k a_i.
   $$
   Hence $D \in \mathcal{B}(\Pi_X, H_Y^n)$, which is a **finite** set.
   Now suppose $\phi : X_K \xrightarrow{\sim} Y_K$ is any isomorphism. Then $\phi^*(H_Y) \in \mathrm{Amp}(X_K)$, so there exists $\alpha \in \mathrm{Aut}(X_K)$ such that $D := (\phi \circ \alpha)^*(H_Y) \in \Pi_X \cap \mathrm{Amp}(X_K) \cap N^1(X_K)$. Since $D^n = H_Y^n$, we have $D \in \mathcal{B}(\Pi_X, H_Y^n)$. On $X_K \times Y_K$ polarized by $p_1^* H_X \otimes p_2^* H_Y$, the graph of $\psi := \phi \circ \alpha$ has Hilbert polynomial
   $$
   P_\psi(t) = \chi\big(X_K, (H_X \otimes \psi^* H_Y)^{\otimes t}\big) = \chi\big(X_K, (H_X \otimes D)^{\otimes t}\big) = P_D(t),
   $$
   where the middle equality follows from Hirzebruch–Riemann–Roch (as $\psi^* H_Y \equiv_{\mathrm{num}} D$). Thus $\psi \in \underline{\mathrm{Isom}}^{P_D}_K(X_K, Y_K)(K)$. Conversely, any point in $\underline{\mathrm{Isom}}^{P_D}_K(X_K, Y_K)(K)$ for any $D \in \mathcal{B}(\Pi_X, H_Y^n)$ is an isomorphism $X_K \xrightarrow{\sim} Y_K$.

2. Given explicit divisor representatives for a basis of $N^1(X_{\overline{\mathbb{Q}}})$ and the extremal rays of $\Pi_X$, the finite set $\mathcal{B}(\Pi_X, H_Y^n)$ and the Hilbert polynomials $P_D(t)$ (evaluated at $t = 0, 1, \dots, n$ via sheaf cohomology / Gröbner bases) are completely computable, without ever needing to test which $D \in \mathcal{B}(\Pi_X, H_Y^n)$ are ample. Each $\underline{\mathrm{Isom}}^{P_D}_K(X_K, Y_K)$ is a computable finite-type scheme (an open subscheme of $\mathrm{Hilb}^{P_D}(X_K \times Y_K)$), so Theorem 1 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) yields unconditional decidability over $\overline{\mathbb{Q}}$ and $\mathbb{C}$.
   When $\mathrm{Nef}(X_{\overline{\mathbb{Q}}}) = \mathrm{Cone}(R_1, \dots, R_r)$ is rational polyhedral and $H^1(\mathcal{O}_X) = 0$, $\mathrm{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$ permutes $\{R_1, \dots, R_r\}$, so $L_X^{\mathrm{can}} = \sum_{i=1}^r R_i \in \mathrm{Pic}(X_{\overline{\mathbb{Q}}})^{\mathrm{Gal}}$ is Galois-invariant and ample (being in the interior of the strictly convex full-dimensional cone $\mathrm{Nef}(X_{\overline{\mathbb{Q}}})$). Because the Brauer obstruction in $\mathrm{Br}(\mathbb{Q})$ is torsion, a computable multiple $m L_X^{\mathrm{can}}$ descends to an intrinsic $\mathbb{Q}$-rational very ample line bundle preserved by every isomorphism $\phi : X_K \xrightarrow{\sim} Y_K$, reducing $X_K \cong_K Y_K$ to Theorem 3(1) of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}, \mathbb{R}, \mathbb{Q}_p\}$. $\blacksquare$

---

### 3.1 The Three-Wall Classification for Open Problem 6 and the True Frontier

Combining Theorem 3 of [w3_01_base_sensitivity_vs_geometric_immunity.md](w3_01_base_sensitivity_vs_geometric_immunity.md) with Theorems 13 and 15 above establishes a **Three-Wall Classification** for unpolarized smooth projective isomorphism over $K \in \{\overline{\mathbb{Q}}, \mathbb{C}\}$:

| Wall | Geometric Condition | Status of $X_K \cong_K Y_K$ | Mechanism |
| :--- | :--- | :--- | :--- |
| **Wall 1: Finite-Type Wall** | Intrinsic ample class (curves, canonically polarized, Fano, polarized schemes) | **UNCONDITIONALLY DECIDABLE** (Companion Paper, Thm 3) | Effective finite-type $\underline{\mathrm{Isom}}_K(X, Y)$ + $\mathrm{ACF}_0$ |
| **Wall 2: Cone-Collapse Wall** | Effective rational polyhedral fundamental domain $\Pi_X$ for $\mathrm{Aut}(X)$ on $\mathrm{Amp}(X)$ (Mori Dream Spaces, toric, del Pezzo, effective Kawamata–Morrison CYs) | **UNCONDITIONALLY DECIDABLE** (Thm 15) | Kleiman–Hodge-Index bound $\sum a_i \le H_Y^n$ kills degree explosion even when $\mathrm{Aut}(X)$ is infinite |
| **Wall 3: Arithmetic-Group Wall** | Abelian varieties (even without pre-computed $\Pi_A$) | **UNCONDITIONALLY DECIDABLE** (Thm 13) | Masser–Wüstholz + tensor reduction to Grunewald–Segal for $\mathrm{GL}_m(\mathbb{Z})$ |
| **Beyond All Three Walls** | Non-polyhedral $\mathrm{Amp}(X)/\mathrm{Aut}(X)$ **and** non-arithmetic discrete symmetry | **OPEN FRONTIER** | Unbounded degree of $(-1)$-curves + thin / non-f.g. symmetry |

Two concrete smooth projective families sit **strictly beyond all three walls**:

1. **Blow-ups $\mathrm{Bl}_P(\mathbb{P}^2)$ at $r \ge 11$ general points in $\mathbb{P}^2$:**
   - For $r \le 8$, $\mathrm{Bl}_P(\mathbb{P}^2)$ is del Pezzo (killed by Walls 1 & 2). For $r = 9$, $W(E_9) \cong \mathbb{Z}^8 \rtimes W(E_8)$ is affine/arithmetic. For $r = 10$, $W(E_{10}) = \mathrm{O}^+(K_X^\perp)$ is still arithmetic.
   - For **$r \ge 11$**, $W(E_r) \le \mathrm{O}^+(K_X^\perp)$ is a **thin (infinite-index, non-arithmetic) hyperbolic Coxeter group** (breaching Wall 3). Moreover, for very general $P$, $\mathrm{Aut}(\mathrm{Bl}_P(\mathbb{P}^2)) = \{1\}$ while $\mathrm{Nef}(\mathrm{Bl}_P(\mathbb{P}^2))$ has infinitely many $(-1)$-curve extremal rays of unbounded degree (breaching Walls 1 & 2!). Two general blow-ups satisfy $\mathrm{Bl}_P(\mathbb{P}^2) \cong \mathrm{Bl}_{P'}(\mathbb{P}^2)$ if and only if $P$ and $P'$ lie in the same **$W(E_r)$-orbit** under Coble's nonlinear birational Cremona action on $(\mathbb{P}^2)^r / \mathrm{PGL}_3$.
   - *Key subtlety:* While $W(E_r)$ is a Coxeter group (so its word problem and its *linear* orbit problem on $\mathrm{Pic}(X) = \mathbb{Z}^{1, r}$ are decidable), Coble's *nonlinear* Cremona orbit problem on $(\mathbb{P}^2(\overline{\mathbb{Q}}))^r / \mathrm{PGL}_3$ has no known decision procedure and is the simplest 2-dimensional test case for Open Problem 6.

2. **Lesieutre (2018) and Dinh–Oguiso (2019) smooth projective varieties:**
   - These smooth projective varieties over $\overline{\mathbb{Q}}$ (in every dimension $d \ge 2$, including surfaces blown up from $\mathbb{P}^2$) have discrete, **non-finitely-generated** automorphism groups $\mathrm{Aut}(X)$—hence automatically **non-arithmetic** (by Borel–Harish-Chandra, every arithmetic group is finitely generated)—and fail the Kawamata–Morrison Cone Conjecture (having infinitely many $\mathrm{Aut}(X)$-orbits of extremal rays on $\mathrm{Nef}(X)$), simultaneously breaching all three walls.

---

## 4. Kill Log (Audited and Rejected Approaches)

1. **Attempting to build a non-arithmetic stabilizer inside $\mathrm{Aut}(\mathbb{G}_m^n) = \mathbb{G}_m^n \rtimes \mathrm{GL}_n(\mathbb{Z})$ over $\overline{\mathbb{F}}_p$ via a closed subvariety $Z \subset \mathbb{G}_m^n$.**
   *Reason killed:* Any $A \in \mathrm{GL}_n(\mathbb{Z})$ stabilizing a closed subvariety $Z \subset \mathbb{G}_m^n$ must stabilize its tropicalization $\mathrm{Trop}(Z)$, which is a finite rational polyhedral fan in $\mathbb{R}^n$. The stabilizer in $\mathrm{GL}_n(\mathbb{Z})$ of a finite rational polyhedral fan is an algebraic/arithmetic subgroup, so it cannot realize Mihailova's non-arithmetic subgroup $H \le \mathrm{GL}_4(\mathbb{Z})$.

2. **Embedding $F_2 \hookrightarrow \mathrm{SL}_2(\mathbb{F}_p[t])$ via the unipotent matrices $\begin{pmatrix} 1 & t \\ 0 & 1 \end{pmatrix}$ and $\begin{pmatrix} 1 & 0 \\ t & 1 \end{pmatrix}$.**
   *Reason killed:* In characteristic $p$, unipotent matrices have finite order $p$, so these generate $\mathbb{Z}/p * \mathbb{Z}/p$ (and $D_\infty$ when $p = 2$), not $F_2$.
   *Fix achieved:* Replaced with hyperbolic diagonal matrices $A = \mathrm{diag}(t^3, t^{-3})$ and $B = S A S^{-1}$ in $\mathrm{SL}_2(k[t, t^{-1}])$ (Theorem 11(1)), which work uniformly in every characteristic including $p = 2$.

3. **Claiming that $L_x(R_A) = \beta^{-1} \mathrm{Hom}(A, B)$ alone forces $f = \beta x : A \to B$ to be an isomorphism of abelian varieties.**
   *Reason killed:* Counterexample: take an elliptic curve $E$ with $\mathrm{End}(E) = \mathbb{Z}$ and a $2$-isogeny $\beta : E \to B = E/(\mathbb{Z}/2)$. Then $\mathrm{Hom}(E, B) = \mathbb{Z}\beta$, so $\beta^{-1}\mathrm{Hom}(E, B) = \mathbb{Z} = R_E$ and $x = 1$ satisfies $L_1(R_E) = L_2$, yet $E \not\cong B$.
   *Fix achieved:* For derived equivalence ($D^b(A) \simeq D^b(B)$), Orlov's symplectic condition $x^\dagger x = 1$ automatically forces $\deg(f) = 1$ and $f^{-1} = f^\dagger$. For unpolarized isomorphism ($A \cong B$), adding the symmetric $2g$-linear norm tensor $S$ enforcing $P_{\deg}(x) = \deg(\beta)^{-1}$ fixes the gap completely (Theorem 13(4)).

4. **Claiming unconditional decidability of K3 derived equivalence via Orlov's Derived Torelli Theorem.**
   *Reason killed:* Computing the Picard lattice $\mathrm{NS}(X_{\overline{\mathbb{Q}}})$ and the Hodge endomorphism structure on the transcendental lattice $T(X_{\mathbb{C}})$ from defining equations of a K3 surface over $\mathbb{Q}$ requires an effective Hodge/Kuga–Satake step that is not currently established unconditionally in the generality needed for a self-contained decision procedure.
   *Fix achieved:* Downgraded honestly to Conditional Proposition 14, isolating the exact effective gap.

5. **Attempting to beat Frobenius-Orbit Collapse on points over $\overline{\mathbb{F}}_p$ using a non-finitely-generated $\Gamma \le \mathrm{Aut}_{\mathbb{F}_q}(X_0)$.**
   *Reason killed:* Finite-field descent is the only ingredient needed in the proof: *any* subgroup $\Gamma \le \mathrm{Aut}_{\mathbb{F}_q}(X_0)$—finitely generated or not—preserves the finite set $X_0(\mathbb{F}_{q^d})$ (Theorem 10(1)). Infinite point-orbits over $\overline{\mathbb{F}}_p$ require automorphisms that fail to descend to any single finite subfield $\mathbb{F}_q$.
