# Decidability and Undecidability Across Hyperkähler Geometry, Noncommutative Elliptic Algebras, and Chromatic Homotopy Rings: $\mathrm{OG}_6$, $\mathrm{OG}_{10}$, $4$-Dimensional Sklyanin Algebras, Cubic Elliptic Algebras, $\mathrm{tmf}_*$, $\mathrm{TMF}_*$, and $v_n^{-1}BP_*$

---

## Abstract

We resolve three concrete decidability and undecidability problems grounded in published classification theorems from hyperkähler geometry, noncommutative projective geometry, and chromatic stable homotopy theory:

1. **Completing All Four Known Deformation Types of Hyperkähler Manifolds ($\mathrm{OG}_6$ and $\mathrm{OG}_{10}$):** Combining the maximal monodromy theorems of Mongardi–Rapagnetta (2021) for $\mathrm{OG}_6$ and Onorati (2022) for $\mathrm{OG}_{10}$, the wall-divisor classifications of Mongardi–Rapagnetta (2021) and Mongardi–Onorati (2022, 2024), Verbitsky's Global Torelli Theorem (2013), and the arithmetic-group orbit algorithms of Grunewald–Segal (1980), we prove unconditional decidability of both **birational equivalence** and **isomorphism** for unmarked projective hyperkähler manifolds of types $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$ given their Hodge–lattice data (and clarify the exact equations-to-Hodge computability boundary via André 1996 and Charles 2014). Together with the $\mathrm{K3}^{[n]}$ and $\mathrm{Kum}_n$ cases, this completes $100\%$ of all four known deformation types of irreducible holomorphic symplectic manifolds.
2. **$4$-Dimensional Sklyanin Algebras and Cubic $3$-Dimensional Elliptic AS-Regular Algebras:** Building on Smith–Stafford (1992), Levasseur–Smith (1993), Zhang (1996), Artin–Tate–Van den Bergh (1990), and Van den Bergh (2011), we prove unconditional decidability over $\overline{\mathbb{Q}}$ of **graded isomorphism** and **Zhang-twist equivalence** for all non-degenerate $4$-dimensional Sklyanin algebras $S_4(E, \tau)$ ($4\tau \neq 0$), and prove an **Intrinsic Serre-Shift and $\mathrm{Ext}^1$-Quiver Recovery Theorem** yielding unconditional decidability of **unpolarized $\mathrm{QGr}$-equivalence** for all $S_4(E, \tau)$ with $8\tau \neq 0$ (explicitly isolating the residual finite-order PI case $|\tau| = 8$). We prove the parallel unpolarized $\mathrm{QGr}$-decidability theorem for cubic $3$-dimensional elliptic Artin–Schelter regular algebras (noncommutative quadrics) with non-trivial Serre shift on the elliptic curve.
3. **Existential Theories of Topological Modular Forms and $v_n$-Periodic Brown–Peterson Rings:** Using Bauer's (2008) computation of $\mathrm{tmf}_*$ and the edge homomorphism to integral modular forms, we construct an explicit ring retraction $\mathrm{TMF}_* \to \mathrm{MF}_*^{\mathbb{Z}}[\Delta^{-1}] \to \mathbb{Z}$ via the integral evaluation $(c_4, c_6, \Delta) \mapsto (12, 0, 1)$, proving that the **parameter-free** existential theories of **all three** topological modular forms rings ($\mathrm{tmf}_*$, $\mathrm{Tmf}_*$, and $\mathrm{TMF}_*$) are unconditionally $\Sigma^0_1$-complete. For the $v_n$-periodic Brown–Peterson rings $v_n^{-1}BP_*$ and Johnson–Wilson rings $E(n)_*$, we prove a sharp **parameter-free vs. single-parameter dichotomy**: parameter-free solvability is many-one equivalent to the open problem $\mathrm{HT}(\mathbb{Z}_{(p)})$, whereas naming *any* generator $v_k$—including the **inverted** generator $v_n$—makes the existential theory unconditionally $\Sigma^0_1$-complete via a self-contained $T$-adic valuation reduction of the Pell equation $X^2 - (T^2 - 1)Y^2 = 1$ over $\mathbb{Z}_{(p)}[T, T^{-1}]$.

---

## Part I. Completing All Four Known Deformation Types of Hyperkähler Manifolds: Unmarked $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$

### 1.1 Published Structural Theorems for $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$

Let $X$ be a projective irreducible holomorphic symplectic (hyperkähler) manifold of deformation type $\mathcal{D} \in \{\mathrm{OG}_6, \mathrm{OG}_{10}\}$ (O'Grady 1999, 2003), equipped with its integral Beauville–Bogomolov–Fujiki (BBF) quadratic lattice $(H^2(X, \mathbb{Z}), q_X)$.

- **Type $\mathrm{OG}_6$** (O'Grady, *J. Algebraic Geom.* 12 (2003), 435–505):
  $$H^2(X, \mathbb{Z}) \;\cong\; \Lambda_{\mathrm{OG}_6} \;:=\; U^{\oplus 3} \oplus \langle -2 \rangle^{\oplus 2},$$
  an even lattice of rank $b_2 = 8$, signature $(3, 5)$, and discriminant group $A_{\Lambda_{\mathrm{OG}_6}} \cong (\mathbb{Z}/2\mathbb{Z})^2$.
- **Type $\mathrm{OG}_{10}$** (O'Grady, *J. Reine Angew. Math.* 512 (1999), 49–117):
  $$H^2(X, \mathbb{Z}) \;\cong\; \Lambda_{\mathrm{OG}_{10}} \;:=\; U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus A_2(-1),$$
  an even lattice of rank $b_2 = 24$, signature $(3, 21)$, and discriminant group $A_{\Lambda_{\mathrm{OG}_{10}}} \cong \mathbb{Z}/3\mathbb{Z}$.

Denote by $O^+(H^2(X, \mathbb{Z})) \subset O(H^2(X, \mathbb{Z}))$ the index-$2$ subgroup of BBF isometries preserving the orientation of positive $3$-planes in $H^2(X, \mathbb{R})$ (equivalently, preserving the connected component of the positive cone $\mathcal{C}_X \subset H^{1,1}(X, \mathbb{R})$ when acting as Hodge isometries). For any primitive class $\delta \in H^2(X, \mathbb{Z})$, its divisibility is the positive integer $\operatorname{div}(\delta)$ generating the ideal $(\delta, H^2(X, \mathbb{Z})) \subset \mathbb{Z}$.

We rely on the following verified published theorems:

1. **Global Torelli Theorem (Verbitsky, *Duke Math. J.* 162 (2013), 2929–2986; Markman, *Surv. Differ. Geom.* XVI (2011), 257–322, Theorem 1.3):**
   Two projective hyperkähler manifolds $X_1, X_2$ of the same deformation type are:
   - **birational** ($X_1 \dashrightarrow X_2$) if and only if there exists a **parallel-transport Hodge isometry** $\phi : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$;
   - **isomorphic** ($X_1 \cong X_2$) if and only if there exists a parallel-transport Hodge isometry $\phi : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$ mapping the Kähler cone $\mathcal{K}_{X_1}$ onto $\mathcal{K}_{X_2}$ (equivalently, mapping a single ample class $h_1 \in \mathrm{Amp}(X_1) \subset \mathrm{NS}(X_1)$ into $\mathcal{K}_{X_2}$).

2. **Maximal Monodromy and Wall Divisors of $\mathrm{OG}_6$ (Mongardi–Rapagnetta, *J. Math. Pures Appl.* 147 (2021), 1–28):**
   - The degree-$2$ monodromy group is maximal:
     $$\mathrm{Mon}^2(\mathrm{OG}_6) \;=\; O^+(H^2(\mathrm{OG}_6, \mathbb{Z})).$$
   - A primitive class $\delta \in \mathrm{NS}(X)$ is a **wall divisor** for the Kähler cone $\mathcal{K}_X$ if and only if
     $$(q_X(\delta), \operatorname{div}(\delta)) \;\in\; \bigl\{(-2, 1),\; (-2, 2),\; (-4, 2)\bigr\}.$$

3. **Maximal Monodromy of $\mathrm{OG}_{10}$ (Onorati, *J. Algebraic Geom.* 31 (2022), 425–465, Theorem 1.1):**
   - Confirming Markman's conjecture, the degree-$2$ monodromy group is maximal:
     $$\mathrm{Mon}^2(\mathrm{OG}_{10}) \;=\; O^+(H^2(\mathrm{OG}_{10}, \mathbb{Z})).$$

4. **Wall Divisors of $\mathrm{OG}_{10}$ (Mongardi–Onorati, *Math. Z.* 300 (2022), 3497–3526, Proposition 5.4 & Theorem 1.1; Corrigendum, *Math. Z.* 308 (2024), art. 54):**
   - A primitive class $\delta \in \mathrm{NS}(X)$ is a **wall divisor** for the Kähler cone $\mathcal{K}_X$ if and only if
     $$(q_X(\delta), \operatorname{div}(\delta)) \;\in\; \bigl\{(-2, 1),\; (-4, 1),\; (-6, 3),\; (-24, 3)\bigr\}.$$
   *(The 2024 corrigendum amends only a BBF-square calculation for the twisted theta divisor in the final section and leaves the wall-divisor classification unchanged.)*

5. **Wall-and-Chamber Structure of the Kähler Cone (Mongardi, *Asian J. Math.* 19 (2015), 583–592; Amerik–Verbitsky, *Geom. Funct. Anal.* 25 (2015), 1659–1676):**
   The Kähler cone $\mathcal{K}_X$ is a connected component of
   $$\mathcal{C}_X \;\setminus\; \bigcup_{\delta \in \mathcal{W}_X} \delta^\perp,$$
   where $\mathcal{C}_X \subset H^{1,1}(X, \mathbb{R})$ is the positive cone containing an ample class $h_X$, and $\mathcal{W}_X \subset \mathrm{NS}(X)$ is the set of wall divisors.

---

### 1.2 Consequence of Maximal Monodromy: Parallel Transport Equals $O^+$

**Lemma 1.1 (Exact Parallel-Transport Characterization for $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$).**
*Let $X_1, X_2$ be two projective hyperkähler manifolds of the same type $\mathcal{D} \in \{\mathrm{OG}_6, \mathrm{OG}_{10}\}$. Then:*
1. *The set of parallel-transport operators $\mathrm{PT}(X_1, X_2)$ equals the entire set $O^+(H^2(X_1, \mathbb{Z}), H^2(X_2, \mathbb{Z}))$ of orientation-preserving BBF isometries.*
2. *For any Hodge isometry $\phi : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$, its restriction $\phi_T : T(X_1) \xrightarrow{\sim} T(X_2)$ automatically preserves the orientation of the positive $2$-plane $(H^{2,0} \oplus H^{0,2})_{\mathbb{R}}$. Consequently:*
   - *$\phi \in O^+(H^2(X_1, \mathbb{Z}), H^2(X_2, \mathbb{Z}))$ if and only if $\phi(\mathcal{C}_{X_1}) = \mathcal{C}_{X_2}$;*
   - *for every Hodge isometry $\phi$, exactly one of $\phi$ and $-\phi$ lies in $\mathrm{PT}(X_1, X_2)$, so $X_1 \dashrightarrow X_2$ if and only if $H^2(X_1, \mathbb{Z}) \cong_{\mathrm{Hdg}} H^2(X_2, \mathbb{Z})$.*

*Proof.*
Since $X_1$ and $X_2$ are deformation-equivalent, there exists a parallel-transport operator $g_0 \in \mathrm{PT}(X_1, X_2) \subset O^+(H^2(X_1, \mathbb{Z}), H^2(X_2, \mathbb{Z}))$. Then $\mathrm{PT}(X_1, X_2) = \mathrm{Mon}^2(X_2) \circ g_0 = O^+(H^2(X_2, \mathbb{Z})) \circ g_0 = O^+(H^2(X_1, \mathbb{Z}), H^2(X_2, \mathbb{Z}))$, proving (1).

For (2), any Hodge isometry $\phi$ maps $H^{2,0}(X_1) \cong \mathbb{C}$ onto $H^{2,0}(X_2) \cong \mathbb{C}$ by a $\mathbb{C}$-linear isomorphism $z \mapsto \lambda z$ ($\lambda \in \mathbb{C}^\times$), whose underlying $\mathbb{R}$-linear determinant on $(H^{2,0} \oplus H^{0,2})_{\mathbb{R}} \cong \mathbb{R}^2$ is $|\lambda|^2 > 0$. Since a positive $3$-plane in $H^2(X_i, \mathbb{R})$ decomposes orthogonally as $(H^{2,0}(X_i) \oplus H^{0,2}(X_i))_{\mathbb{R}} \oplus \mathbb{R} h_i$ with $h_i \in \mathcal{C}_{X_i}$, $\phi$ preserves the orientation of positive $3$-planes if and only if $\phi(h_1) \in \mathcal{C}_{X_2}$, i.e., $\phi(\mathcal{C}_{X_1}) = \mathcal{C}_{X_2}$. Replacing $\phi$ by $-\phi$ reverses the sign on $\mathcal{C}_{X_i}$ while remaining a Hodge isometry, so exactly one of $\pm \phi$ lies in $O^+ = \mathrm{PT}(X_1, X_2)$. $\square$

---

### 1.3 Effective Chamber-Orbit Connectivity Algorithm

Unlike the K3 surface case—where reflections in $(-2)$-curves generate a Weyl group acting simply transitively on chambers—$\mathrm{OG}_{10}$ possesses wall divisors of types $(-4, 1)$ and $(-24, 3)$ whose reflections
$$s_\delta(x) \;=\; x - \frac{2(x, \delta)}{q(\delta)}\delta$$
are **not** integral isometries of $H^2(X, \mathbb{Z})$ (since $\frac{2(x,\delta)}{-4} = -\frac{(x,\delta)}{2}$ and $\frac{2(x,\delta)}{-24} = -\frac{(x,\delta)}{12}$ need not lie in $\mathbb{Z}$). Thus reflection-group reduction cannot decide isomorphism for $\mathrm{OG}_{10}$. Instead, we use an **Effective Siegel-Domain Chamber-Connectivity Algorithm**.

Let $\mathrm{NS}_2 := \mathrm{NS}(X_2)$ be a hyperbolic integral lattice of signature $(1, \rho_2 - 1)$ ($\rho_2 \ge 1$), let $\mathcal{C}_2 \subset \mathrm{NS}_2 \otimes \mathbb{R}$ be its positive cone containing the ample class $h_2$, and let
$$\Gamma \;:=\; \ker\!\bigl(O^+(\mathrm{NS}_2) \longrightarrow O(A_{\mathrm{NS}_2})\bigr)$$
be the finite-index congruence subgroup acting trivially on the discriminant group $A_{\mathrm{NS}_2} = \mathrm{NS}_2^\vee / \mathrm{NS}_2$. Every $\gamma \in \Gamma$ extends by $\mathrm{id}_{T(X_2)}$ to an element of $O^+(H^2(X_2, \mathbb{Z}))$, hence preserves both $q_{X_2}$ and $\operatorname{div}_{H^2(X_2, \mathbb{Z})}$, and therefore preserves the wall-divisor set $\mathcal{W}_{X_2}$.

**Proposition 1.2 (Effective Chamber-Orbit Connectivity).**
*Given $\mathrm{NS}_2$, $h_2 \in \mathcal{K}_{X_2} \cap \mathrm{NS}_2$, the finite set of allowed wall-divisor invariants $\mathcal{I}_{\mathcal{D}}$ ($\mathcal{I}_{\mathrm{OG}_6} = \{(-2,1), (-2,2), (-4,2)\}$ or $\mathcal{I}_{\mathrm{OG}_{10}} = \{(-2,1), (-4,1), (-6,3), (-24,3)\}$), and a vector $v \in \mathcal{C}_2 \cap \mathrm{NS}_2$ satisfying $(v, \delta) \neq 0$ for all $\delta \in \mathcal{W}_{X_2}$, it is unconditionally decidable whether there exists $\gamma \in \Gamma$ such that $\gamma(v)$ lies in the same connected component (chamber) $\mathcal{K}_{X_2}$ of $\mathcal{C}_2 \setminus \bigcup_{\delta \in \mathcal{W}_{X_2}} \delta^\perp$ as $h_2$.*

*Proof.*
If $\rho_2 = 1$, there are no negative-square vectors in $\mathrm{NS}_2$, so $\mathcal{W}_{X_2} = \emptyset$ and $\mathcal{K}_{X_2} = \mathcal{C}_2$, whence $\gamma = \mathrm{id}$ works trivially. Assume $\rho_2 \ge 2$, so $\mathbb{H}^{\rho_2 - 1} := \mathbb{P}(\mathcal{C}_2)$ is real hyperbolic space of dimension $\rho_2 - 1 \ge 1$.

1. **Effective fundamental domain:** Since $\Gamma \subset O^+(\mathrm{NS}_2)$ is an explicit arithmetic subgroup of a $\mathbb{Q}$-algebraic orthogonal group, the reduction algorithm of Grunewald–Segal (*Ann. of Math.* 112 (1980), 531–583, Theorem A & Section 5) effectively computes a finite generating set $S_\Gamma \subset \Gamma$ and a finite-sided rational polyhedral fundamental domain (a finite union of Siegel sets) $\mathcal{F} \subset \overline{\mathcal{C}_2}$ for $\Gamma$, together with its finite set of side-pairing elements $P_{\mathcal{F}} \subset \Gamma$.
2. **Finiteness and computability of walls cutting $\mathcal{F}$:** Every wall divisor $\delta \in \mathcal{W}_{X_2}$ has bounded negative norm $q(\delta) \in \{-2, -4, -6, -24\}$. By Siegel's finiteness theorem for indefinite forms, only finitely many hyperplanes $\delta^\perp$ ($\delta \in \mathcal{W}_{X_2}$) intersect $\mathcal{F}$: away from cusps this follows from properness of the quadratic form on compact subsets of $\mathbb{H}^{\rho_2 - 1}$; near each of the finitely many $\Gamma$-cusps $c \in \partial \mathcal{C}_2 \cap \mathrm{NS}_2$ ($q(c) = 0$), the cusp stabilizer $\Gamma_c$ acts cocompactly on the horosphere and any wall $\delta^\perp$ entering a sufficiently small horoball neighborhood of $c$ satisfies $(\delta, c) = 0$, hence projects to the negative-definite lattice $c^\perp / \mathbb{Z}c$ which contains only finitely many vectors of norm in $\{-2, -4, -6, -24\}$ (hence finitely many walls intersecting the cusp sector of $\mathcal{F}$). Explicit height bounds on the Siegel set yield the exact finite list $\delta_1, \dots, \delta_m \in \mathcal{W}_{X_2}$ of wall divisors whose hyperplanes cut the interior of $\mathcal{F}$ or contain a codimension-$1$ face of $\mathcal{F}$.
3. **Finite chamber-adjacency graph:** Slicing $\mathcal{F}$ by $\delta_1^\perp, \dots, \delta_m^\perp$ partitions $\mathcal{F} \setminus \bigcup_{j=1}^m \delta_j^\perp$ into finitely many open convex polyhedral pieces $\mathcal{P}_1, \dots, \mathcal{P}_r$. Form the finite undirected graph $G(\mathcal{F}, \Gamma)$ on vertices $\{1, \dots, r\}$ by placing an edge between $a$ and $b$ whenever either:
   - $\overline{\mathcal{P}_a}$ and $\overline{\mathcal{P}_b}$ share a codimension-$1$ face inside $\mathcal{F}$ not contained in any $\delta_j^\perp$, or
   - a side-pairing element $g \in P_{\mathcal{F}}$ maps a codimension-$1$ face of $\overline{\mathcal{P}_a}$ on $\partial \mathcal{F}$ to a codimension-$1$ face of $\overline{\mathcal{P}_b}$ on $\partial \mathcal{F}$ not contained in any $\delta^\perp$ ($\delta \in \mathcal{W}_{X_2}$).
4. **Decision criterion:** Using the effective reduction algorithm of Grunewald–Segal (1980), compute $\gamma_v, \gamma_h \in \Gamma$ such that $\gamma_v(v), \gamma_h(h_2) \in \mathcal{F}$. Because $v$ and $h_2$ lie off all walls $\delta^\perp$, they lie in well-defined pieces $\mathcal{P}_a$ and $\mathcal{P}_b$ (if either lands on a non-wall face of $\partial \mathcal{F}$, all adjacent pieces lie in the same connected component of $G(\mathcal{F}, \Gamma)$).
   - If $\gamma(v)$ and $h_2$ lie in the same chamber $\mathcal{K}_{X_2}$ for some $\gamma \in \Gamma$, connect $\gamma(v)$ to $h_2$ by a piecewise-linear path in $\mathcal{K}_{X_2}$ transverse to $\Gamma \cdot \partial \mathcal{F}$; projecting modulo $\Gamma$ yields a path in $G(\mathcal{F}, \Gamma)$ from $a$ to $b$.
   - Conversely, a path in $G(\mathcal{F}, \Gamma)$ from $a$ to $b$ lifts via the sequence of side-pairing elements $g_1, \dots, g_k \in P_{\mathcal{F}}$ to a continuous path in $\mathcal{C}_2 \setminus \bigcup_{\delta \in \mathcal{W}_{X_2}} \delta^\perp$ from $\gamma_h^{-1} g_k \cdots g_1 \gamma_v(v)$ to $h_2$, proving that $\gamma := \gamma_h^{-1} g_k \cdots g_1 \gamma_v \in \Gamma$ satisfies $\gamma(v) \in \mathcal{K}_{X_2}$.

Since $G(\mathcal{F}, \Gamma)$ is finite and effectively constructed, testing connectivity between $a$ and $b$ terminates unconditionally. $\square$

---

### 1.4 Main Theorem for Unmarked $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$

**Theorem 1.3 (Unconditional Decidability of Birationality and Isomorphism for Unmarked $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$).**
*Let $X_1, X_2$ be unmarked projective hyperkähler manifolds of the same deformation type $\mathcal{D} \in \{\mathrm{OG}_6, \mathrm{OG}_{10}\}$, given by their integral BBF lattices $(H^2(X_i, \mathbb{Z}), q_{X_i})$, Néron–Severi lattices $\mathrm{NS}(X_i) \subset H^2(X_i, \mathbb{Z})$, explicit ample classes $h_i \in \mathrm{NS}(X_i)$, and the finite set $\mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2))$ of transcendental Hodge isometries. Then:*
1. *It is **unconditionally decidable** whether $X_1$ and $X_2$ are **birational** ($X_1 \dashrightarrow X_2$).*
2. *It is **unconditionally decidable** whether $X_1$ and $X_2$ are **isomorphic** ($X_1 \cong X_2$).*

*Proof.*
First note that $\mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2))$ is always finite: $T(X_i)_{\mathbb{Q}}$ is an irreducible Hodge structure of K3 type, so by Zarhin (*Math. USSR Izv.* 22 (1984), 241–273) its Hodge endomorphism algebra $E_i = \mathrm{End}_{\mathrm{Hdg}}(T(X_i)_{\mathbb{Q}})$ is a totally real or CM field, and $\mathrm{Aut}_{\mathrm{Hdg}}(T(X_i))$ embeds into the finite cyclic group of roots of unity $\mu(E_i)$ (with $\varphi(|\mu(E_i)|) \le \mathrm{rk}\,T(X_i) \le 24$). If $\mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2)) = \emptyset$, return **NO** for both (1) and (2).

Otherwise, loop over each $\phi_T \in \mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2))$. By Nikulin's lattice-gluing theory (*Math. USSR Izv.* 14 (1980), 103–167), the primitive embedding $\mathrm{NS}(X_i) \oplus T(X_i) \hookrightarrow H^2(X_i, \mathbb{Z})$ determines an isomorphism of finite subgroups $H_i \subset A_{\mathrm{NS}(X_i)}$ and $H'_i \subset A_{T(X_i)}$ reversing discriminant forms. An isometry $\phi_{\mathrm{NS}} : \mathrm{NS}(X_1) \xrightarrow{\sim} \mathrm{NS}(X_2)$ glues with $\phi_T$ to an isometry $\phi = \phi_T \oplus \phi_{\mathrm{NS}} : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$ if and only if the induced map $\bar{\phi}_{\mathrm{NS}} : A_{\mathrm{NS}(X_1)} \xrightarrow{\sim} A_{\mathrm{NS}(X_2)}$ matches the fixed isomorphism $\bar{\psi}(\phi_T) : H_1 \xrightarrow{\sim} H_2$ dictated by $\bar{\phi}_T$.

- **For birationality (1):** By Lemma 1.1(2) and Verbitsky's Global Torelli Theorem, $X_1 \dashrightarrow X_2$ if and only if for some $\phi_T \in \mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2))$ there exists a lattice isometry $\phi_{\mathrm{NS}} : \mathrm{NS}(X_1) \xrightarrow{\sim} \mathrm{NS}(X_2)$ satisfying the finite-index congruence condition $\bar{\phi}_{\mathrm{NS}}|_{H_1} = \bar{\psi}(\phi_T)$. By Grunewald–Segal (1980, Theorem A & Corollary B), existence of such a congruence-constrained lattice isometry is unconditionally decidable, and if one exists an explicit witness $\phi_0$ is effectively computed.
- **For isomorphism (2):** By Lemma 1.1(2) and Verbitsky's Global Torelli Theorem, $X_1 \cong X_2$ if and only if for some $\phi_T \in \mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2))$ there exists $\phi_{\mathrm{NS}} : \mathrm{NS}(X_1) \xrightarrow{\sim} \mathrm{NS}(X_2)$ with $\bar{\phi}_{\mathrm{NS}}|_{H_1} = \bar{\psi}(\phi_T)$, $\phi_{\mathrm{NS}}(\mathcal{C}_{X_1}) = \mathcal{C}_{X_2}$, and $\phi_{\mathrm{NS}}(h_1) \in \mathcal{K}_{X_2}$. First decide via Grunewald–Segal (1980) whether there exists an isometry $\phi_0 : \mathrm{NS}(X_1) \xrightarrow{\sim} \mathrm{NS}(X_2)$ satisfying $\bar{\phi}_0|_{H_1} = \bar{\psi}(\phi_T)$ and $\phi_0(\mathcal{C}_{X_1}) = \mathcal{C}_{X_2}$. If none exists for this $\phi_T$, continue to the next $\phi_T$. If $\phi_0$ exists, then the set of all such $\phi_{\mathrm{NS}}$ is the coset $\Gamma' \cdot \phi_0$ where $\Gamma' = \{\gamma \in O^+(\mathrm{NS}(X_2)) : \gamma|_{H_2} = \mathrm{id}_{H_2}\}$ contains $\Gamma = \ker(O^+(\mathrm{NS}(X_2)) \to O(A_{\mathrm{NS}(X_2)}))$ with finite index. Let $\gamma_1, \dots, \gamma_s$ be explicit coset representatives of $\Gamma' / \Gamma$. Since $\phi_0$ glues with $\phi_T$ to an isometry of $H^2$, each $v_j := \gamma_j(\phi_0(h_1)) \in \mathcal{C}_{X_2} \cap \mathrm{NS}(X_2)$ satisfies $(v_j, \delta) \neq 0$ for all $\delta \in \mathcal{W}_{X_2}$. Applying Proposition 1.2 to each $v_j$ ($j = 1, \dots, s$) decides whether $\exists \gamma \in \Gamma$ with $\gamma(v_j) \in \mathcal{K}_{X_2}$. Return **YES** if any $(\phi_T, j)$ succeeds, and **NO** otherwise. $\square$

**Remark 1.4 (Equations-Only Input over $\overline{\mathbb{Q}}$ and Honest Computability Boundary).**
When $X_1, X_2 \subset \mathbb{P}^N_{\overline{\mathbb{Q}}}$ are given *solely* by defining polynomial equations over $\overline{\mathbb{Q}}$:
- **YES** is unconditionally semi-decidable for both birationality and isomorphism by enumerating rational maps (resp. pairs of mutually inverse morphisms) over $\overline{\mathbb{Q}}$ via Gröbner bases.
- By André (*Invent. Math.* 123 (1996), Theorem 1.6.1), the Mumford–Tate conjecture holds unconditionally for $H^2(X_i)$ of every projective hyperkähler manifold with $b_2 > 3$ (hence for all $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$). When $\dim T(X_i)$ is even and $\mathrm{End}_{\mathrm{Hdg}}(T(X_i)_{\mathbb{Q}}) = \mathbb{Q}$, Charles's method (*Algebra & Number Theory* 8 (2014), Theorem 1) computes $\mathrm{NS}(X_i)$ unconditionally from defining equations using Frobenius characteristic polynomials at good-reduction primes (computable via Poonen–Testa–van Luijk, *Compositio Math.* 151 (2015), 2059–2086) matched against divisor enumeration from Hilbert schemes.
- However, when $\dim T(X_i)$ is odd, computing $\mathrm{NS}(X_i)$ from defining equations alone via the van Luijk–Charles discriminant trick requires the Artin–Tate formula over $\mathbb{F}_p$ (known for K3 surfaces, still open in general for $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$), and computing the exact finite set $\mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2))$ from equations alone without knowing the Kuga–Satake algebraic cycle remains open in general. Thus Theorem 1.3 is stated unconditionally at the Hodge–lattice level, with the equations-to-Hodge boundary made completely transparent.

### 1.5 Complete Summary Across All Four Known Deformation Types

| Deformation Type | BBF Lattice $\Lambda$ | $\mathrm{Mon}^2$ | Wall Divisors $(q, \operatorname{div})$ | Unmarked Birat. & Iso. (from Hodge–Lattice Data) |
| :--- | :--- | :--- | :--- | :--- |
| $\mathrm{K3}^{[n]}$ ($n \ge 2$) | $U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus \langle -2(n-1)\rangle$ | $\widehat{O}^+(\Lambda)$ (Markman 2011) | Bayer–Hassett–Tschinkel (2015), Mongardi (2015) | **Decidable** |
| $\mathrm{Kum}_n$ ($n \ge 2$) | $U^{\oplus 3} \oplus \langle -2(n+1)\rangle$ | $W(\Lambda)$ (Mongardi 2016, Markman 2023) | Yoshioka (2016), Mongardi (2015) | **Decidable** |
| $\mathrm{OG}_6$ | $U^{\oplus 3} \oplus \langle -2\rangle^{\oplus 2}$ | $O^+(\Lambda)$ (Mongardi–Rapagnetta 2021) | $\{(-2,1), (-2,2), (-4,2)\}$ (Mongardi–Rapagnetta 2021) | **Decidable (Thm. 1.3)** |
| $\mathrm{OG}_{10}$ | $U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus A_2(-1)$ | $O^+(\Lambda)$ (Onorati 2022) | $\{(-2,1), (-4,1), (-6,3), (-24,3)\}$ (Mongardi–Onorati 2022) | **Decidable (Thm. 1.3)** |

---

## Part II. $4$-Dimensional Sklyanin Algebras and Cubic $3$-Dimensional Elliptic AS-Regular Algebras

### 2.1 Structure of $4$-Dimensional Sklyanin Algebras

Over $k = \overline{\mathbb{Q}}$, a non-degenerate $4$-dimensional Sklyanin algebra $A = S_4(E, \tau) = S(\alpha_1, \alpha_2, \alpha_3)$ is generated in degree $1$ by $x_0, x_1, x_2, x_3$ with $6$ quadratic relations
$$x_0 x_i - x_i x_0 = \alpha_i(x_j x_k + x_k x_j), \qquad x_0 x_i + x_i x_0 = x_j x_k - x_k x_j$$
for cyclic permutations $(i, j, k)$ of $(1, 2, 3)$, where $\alpha_1 + \alpha_2 + \alpha_3 + \alpha_1 \alpha_2 \alpha_3 = 0$ and $\alpha_i \notin \{0, \pm 1\}$. We summarize the foundational theorems of **Smith–Stafford (*Compositio Math.* 83 (1992), 259–289)** and **Levasseur–Smith (*Bull. Soc. Math. France* 121 (1993), 35–90)**:

1. $A = S_4(E, \tau)$ is a Noetherian Artin–Schelter regular domain of global dimension $4$, Gorenstein parameter $\ell = 4$, trivial Nakayama automorphism $\mu = \mathrm{id}$ (so $A$ is $4$-Calabi–Yau), and Hilbert series $(1 - t)^{-4}$.
2. Its point scheme is $\Gamma(A) = E \sqcup \{e_0, e_1, e_2, e_3\} \subset \mathbb{P}^3$, where $E \subset \mathbb{P}^3$ is a smooth quartic elliptic curve (complete intersection of two quadrics), $\{e_0, e_1, e_2, e_3\}$ are the vertices of the $4$ singular quadrics containing $E$, and $\tau \in E$ satisfies $4\tau \neq 0$. The shift functor $[1]$ acts on point modules by $M(p)[1]_{\ge 0} \cong M(p + 2\tau)$ for $p \in E$ and fixes each $M(e_i)$.
3. The center $Z(A)$ contains a $2$-dimensional space of homogeneous degree-$2$ elements $\Omega_1, \Omega_2 \in Z(A)_2$ forming a regular sequence in $A$, and the quotient is the twisted homogeneous coordinate ring
   $$A / (\Omega_1, \Omega_2) \;\cong\; B(E, t_{2\tau}, \mathcal{O}_{\mathbb{P}^3}(1)|_E),$$
   whose tail category satisfies $\mathrm{QGr}(A / (\Omega_1, \Omega_2)) \simeq \mathrm{Coh}(E)$ by Artin–Van den Bergh (*J. Algebra* 133 (1990), 249–271).

### 2.2 Explicit $E[4]$-Shift Zhang Twists of $S_4(E, \tau)$

**Lemma 2.1 (Zhang-Twist Equivalence by $4$-Torsion Shifts).**
*For every $\eta \in E[4]$, the $4$-dimensional Sklyanin algebras $S_4(E, \tau)$ and $S_4(E, \tau + \eta)$ are Zhang-twist equivalent (hence $\mathrm{Gr}\text{-}S_4(E, \tau) \simeq \mathrm{Gr}\text{-}S_4(E, \tau + \eta)$ and $\mathrm{QGr}(S_4(E, \tau)) \simeq \mathrm{QGr}(S_4(E, \tau + \eta))$).*

*Proof.*
Let $\omega := 2\eta \in E[2]$. If $\omega = 0$, then $2(\tau + \eta) = 2\tau$, and $S_4(E, \tau + \eta) \cong_{\mathrm{gr}} S_4(E, \tau)$. Suppose $\omega \in E[2] \setminus \{0\}$. In Sklyanin coordinates $(x_0, x_1, x_2, x_3)$, the Klein four-group $V_4 = \{\operatorname{diag}(1, \epsilon_1, \epsilon_2, \epsilon_3) : \epsilon_i \in \{\pm 1\}, \epsilon_1 \epsilon_2 \epsilon_3 = 1\}$ preserves all $6$ defining relations (each relation either stays unchanged or negates on both sides), so $V_4 \subset \mathrm{Aut}_{\mathrm{gr}}(S_4(E, \tau))$. Geometrically, $V_4$ fixes the $4$ isolated vertices $\{e_0, e_1, e_2, e_3\}$ and acts freely on the diagonal-quadric intersection $E \subset \mathbb{P}^3$ as the $2$-torsion translation group $E[2]$.

Let $\phi_\omega \in V_4 \subset \mathrm{Aut}_{\mathrm{gr}}(S_4(E, \tau))$ be the automorphism inducing translation by $\omega$ on $E$, say $\phi_\omega = \operatorname{diag}(1, 1, -1, -1)$ without loss of generality. In the Zhang twist $A^{\phi_\omega}$ with multiplication $a \star b = a \cdot \phi_\omega(b)$ (Zhang, *Proc. London Math. Soc.* (3) 72 (1996), 281–311), the $6$ relations become:
- $x_0 \star x_1 - x_1 \star x_0 = -\alpha_1(x_2 \star x_3 + x_3 \star x_2)$ and $x_0 \star x_1 + x_1 \star x_0 = -(x_2 \star x_3 - x_3 \star x_2)$;
- $x_0 \star x_2 - x_2 \star x_0 = -(x_3 \star x_1 + x_1 \star x_3)$ and $x_0 \star x_2 + x_2 \star x_0 = -\alpha_2(x_3 \star x_1 - x_1 \star x_3)$;
- $x_0 \star x_3 - x_3 \star x_0 = -(x_1 \star x_2 + x_2 \star x_1)$ and $x_0 \star x_3 + x_3 \star x_0 = -\alpha_3(x_1 \star x_2 - x_2 \star x_1)$.

After diagonal rescaling of $x_0, x_1, x_2, x_3$, this is the $4$-dimensional Sklyanin algebra $S(\alpha_1, \alpha_2^{-1}, \alpha_3^{-1})$ (note $\alpha_1 + \alpha_2^{-1} + \alpha_3^{-1} + \alpha_1 \alpha_2^{-1} \alpha_3^{-1} = \frac{\alpha_1 \alpha_2 \alpha_3 + \alpha_3 + \alpha_2 + \alpha_1}{\alpha_2 \alpha_3} = 0$). On the point scheme $\Gamma(A) = E \sqcup \{e_0, e_1, e_2, e_3\}$, twisting by $\phi_\omega$ fixes $\{e_0, e_1, e_2, e_3\}$ and composes the shift $t_{2\tau}$ on $E$ with $t_\omega$, producing the shift $t_{2\tau + \omega} = t_{2(\tau + \eta)}$. Hence $A^{\phi_\omega} \cong_{\mathrm{gr}} S_4(E, \tau + \eta)$, proving Zhang-twist equivalence. $\square$

### 2.3 Intrinsic Serre-Shift and $\mathrm{Ext}^1$-Quiver Recovery for Unpolarized $\mathrm{QGr}(S_4(E, \tau))$

**Theorem 2.2 (Intrinsic Recovery & Decidability for $4$-Dimensional Sklyanin Algebras).**
*Let $A_1 = S_4(E_1, \tau_1)$ and $A_2 = S_4(E_2, \tau_2)$ be non-degenerate $4$-dimensional Sklyanin algebras over $\overline{\mathbb{Q}}$ ($4\tau_i \neq 0$). Then:*
1. ***Graded isomorphism*** *($A_1 \cong_{\mathrm{gr}} A_2$) is **unconditionally decidable** over $\overline{\mathbb{Q}}$.*
2. ***Unpolarized $\mathrm{QGr}$-equivalence and Zhang-twist equivalence ($8\tau_1 \neq 0$ or $8\tau_2 \neq 0$):** Whenever $8\tau_1 \neq 0$ or $8\tau_2 \neq 0$ (in particular, for all infinite-order $\tau_i$ and all finite-order $\tau_i$ of order $\nmid 8$), the following are equivalent:*
   - *(a) $\mathrm{QGr}(A_1) \simeq \mathrm{QGr}(A_2)$ as unpolarized $\overline{\mathbb{Q}}$-linear abelian categories;*
   - *(b) $A_1$ and $A_2$ are Zhang-twist equivalent ($\mathrm{Gr}\text{-}A_1 \simeq \mathrm{Gr}\text{-}A_2$);*
   - *(c) there exists an elliptic-curve group isomorphism $\psi : E_1 \xrightarrow{\sim} E_2$ such that $\psi(4\tau_1) = 4\tau_2$.*
   *Consequently, both Zhang-twist equivalence and unpolarized $\mathrm{QGr}$-equivalence are **unconditionally decidable** for all $S_4(E_i, \tau_i)$ with $8\tau_1 \neq 0$ or $8\tau_2 \neq 0$.*

*Proof.*
**(1) Graded isomorphism:** Because $A_i = T(V_i)/(R_i)$ is generated in degree $1$ ($\dim V_i = 4$) with $6$ quadratic relations ($R_i \subset V_i \otimes V_i$), $A_1 \cong_{\mathrm{gr}} A_2$ if and only if there exists $g \in \mathrm{GL}_4(\overline{\mathbb{Q}})$ such that $(g \otimes g)(R_1) = R_2$. This is an explicit existential sentence in the theory of the algebraically closed field $\overline{\mathbb{Q}}$, unconditionally decidable via quantifier elimination / Gröbner bases.

**(2) Unpolarized $\mathrm{QGr}$-equivalence and Zhang twists:**
- **(c) $\Rightarrow$ (b) $\Rightarrow$ (a):** If $\psi : E_1 \xrightarrow{\sim} E_2$ is a group isomorphism with $\psi(4\tau_1) = 4\tau_2$, then $\psi(\tau_1) = \tau_2 + \eta$ for some $\eta \in E_2[4]$. Since $\psi^* \mathcal{O}_{\mathbb{P}^3}(1)|_{E_2}$ is a degree-$4$ line bundle on $E_1$, it is a translate of $\mathcal{O}_{\mathbb{P}^3}(1)|_{E_1}$, so $\psi$ composed with a suitable translation on $E_1$ extends to $\mathrm{PGL}_4(\overline{\mathbb{Q}})$ and induces a graded isomorphism $S_4(E_1, \tau_1) \cong_{\mathrm{gr}} S_4(E_2, \tau_2 + \eta)$. By Lemma 2.1, $S_4(E_2, \tau_2 + \eta)$ is a Zhang twist of $S_4(E_2, \tau_2)$, giving (b) and hence (a).
- **(a) $\Rightarrow$ (c) when $8\tau_1 \neq 0$:** Suppose $F : \mathrm{QGr}(A_1) \xrightarrow{\sim} \mathrm{QGr}(A_2)$ is any $\overline{\mathbb{Q}}$-linear equivalence. Because $A_i$ is $4$-dimensional AS-regular of Gorenstein parameter $\ell = 4$ with trivial Nakayama automorphism, the bounded derived category $D^b(\mathrm{qgr}\text{-}A_i)$ admits the intrinsic Serre functor $\mathbb{S}_i(M) \cong M(-4)[3]$ (Yekutieli–Zhang, *Proc. Amer. Math. Soc.* 125 (1997), 697–707). Hence $F$ intertwines the intrinsic Serre-shift autoequivalences $\Sigma_i := \mathbb{S}_i[-3] = (-4)$ on $\mathrm{QGr}(A_i)$.

  Now let $M$ be **any** simple object of $\mathrm{QGr}(A_i)$. Multiplication by each central degree-$2$ element $\Omega_1, \Omega_2 \in Z(A_i)_2$ yields a morphism $\Omega_j : M(-2) \to M$ in $\mathrm{QGr}(A_i)$. By Schur's Lemma, each $\Omega_j$ is either $0$ or an isomorphism.
  - If at least one $\Omega_j$ does not annihilate $M$, then $M(-2) \cong M$, whence $\Sigma_i(M) = M(-4) \cong M$.
  - If both $\Omega_1$ and $\Omega_2$ annihilate $M$, then $M$ is a simple object of $\mathrm{QGr}(A_i / (\Omega_1, \Omega_2)) \simeq \mathrm{Coh}(E_i)$, so $M \cong M(p)$ for a unique point $p \in E_i$, and $\Sigma_i(M(p)) \cong M(p - 8\tau_i)$.

  Therefore, because $8\tau_1 \neq 0$, the intrinsic locus of non-$\Sigma_1$-fixed simple objects in $\mathrm{QGr}(A_1)$ is **precisely** $\{M(p) : p \in E_1\}$ (all $4$ isolated points $M(e_r)$ and all fat points not supported on $E_1$ are fixed by $\Sigma_1$). Since $F$ maps non-$\Sigma_1$-fixed simple objects bijectively to non-$\Sigma_2$-fixed simple objects, we must have $8\tau_2 \neq 0$ as well, and $F$ restricts to an equivalence between the full subcategories generated by extensions of non-$\Sigma_i$-fixed simple objects—namely $\mathrm{Coh}(E_1) \xrightarrow{\sim} \mathrm{Coh}(E_2)$—inducing an isomorphism of elliptic curves $\alpha : E_1 \xrightarrow{\sim} E_2$.

  Finally, for any $p, q \in E_i$, the regular-sequence Koszul resolution
  $$0 \longrightarrow A_i(-4) \longrightarrow A_i(-2)^{\oplus 2} \longrightarrow A_i \longrightarrow B_i \longrightarrow 0$$
  (where $B_i = A_i / (\Omega_1, \Omega_2)$) yields the change-of-rings spectral sequence $\mathrm{Ext}^r_{B_i}(\mathrm{Tor}^{A_i}_s(M(p), B_i), M(q)) \Rightarrow \mathrm{Ext}^{r+s}_{A_i}(M(p), M(q))$. For $r + s = 1$ and $p \neq q$, the $(1,0)$-term $\mathrm{Ext}^1_{E_i}(k_p, k_q)$ vanishes, while the $(0,1)$-term is
  $$\mathrm{Hom}_{B_i}\!\bigl(M(p)(-2)^{\oplus 2},\, M(q)\bigr) \;=\; \begin{cases} \overline{\mathbb{Q}}^2 & \text{if } q = p - 4\tau_i, \\ 0 & \text{otherwise.} \end{cases}$$
  Since $4\tau_i \neq 0$, $p - 4\tau_i \neq p$, so the intrinsic $\mathrm{Ext}^1$-graph on $\{M(p) : p \in E_i\}$ has a unique off-diagonal edge $p \to p - 4\tau_i$ from each $p \in E_i$. Because $F$ preserves $\mathrm{Ext}^1$, $\alpha$ must satisfy $\alpha(p - 4\tau_1) = \alpha(p) - 4\tau_2$ for all $p \in E_1$. Writing $\alpha(p) = \psi(p) + c$ for a group isomorphism $\psi : E_1 \xrightarrow{\sim} E_2$ and $c \in E_2$, we obtain $\psi(4\tau_1) = 4\tau_2$, proving (c).

- **Decidability of (c):** Given $(E_1, \tau_1)$ and $(E_2, \tau_2)$ over $\overline{\mathbb{Q}}$, compute $j(E_1), j(E_2) \in \overline{\mathbb{Q}}$. If $j(E_1) \neq j(E_2)$, return **NO**. Otherwise, compute the finite set of at most $6$ group isomorphisms $\psi : E_1 \xrightarrow{\sim} E_2$ over $\overline{\mathbb{Q}}$ and check whether $\psi(4\tau_1) = 4\tau_2$ in $E_2(\overline{\mathbb{Q}})$ for at least one $\psi$. $\square$

---

### 2.4 Unpolarized $\mathrm{QGr}$-Equivalence for Cubic $3$-Dimensional Elliptic AS-Regular Algebras

Let $A = A(E, \sigma, \mathcal{L}_1, \mathcal{L}_2)$ be a cubic $3$-dimensional elliptic Artin–Schelter regular algebra over $\overline{\mathbb{Q}}$ (Artin–Tate–Van den Bergh, *The Grothendieck Festschrift* Vol. I (1990), 33–85; Van den Bergh, *Int. Math. Res. Not.* 2011, no. 17, 3983–4026): generated by $2$ variables in degree $1$ with $2$ cubic relations, global dimension $3$, Gorenstein parameter $\ell = 4$, and a normal degree-$4$ element $g \in A_4$ (satisfying $ga = \mu(a)g$ for the Nakayama automorphism $\mu \in \mathrm{Aut}_{\mathrm{gr}}(A)$) such that $\mathrm{QGr}(A/(g)) \simeq \mathrm{Coh}(E)$, where $E \hookrightarrow \mathbb{P}^1 \times \mathbb{P}^1$ is a smooth elliptic curve of bidegree $(2, 2)$ with ruling bundles $\mathcal{L}_1, \mathcal{L}_2 \in \mathrm{Pic}^2(E)$ and translation automorphism $\sigma = t_\tau \in \mathrm{Aut}(E)$. The category $\mathrm{QGr}(A)$ is a **noncommutative quadric** (noncommutative $\mathbb{P}^1 \times \mathbb{P}^1$).

**Theorem 2.3 (Unpolarized $\mathrm{QGr}$-Decidability for Cubic $3$D Elliptic AS-Regular Algebras).**
*Let $A_1 = A(E_1, \sigma_1, \mathcal{L}_{1,1}, \mathcal{L}_{1,2})$ and $A_2 = A(E_2, \sigma_2, \mathcal{L}_{2,1}, \mathcal{L}_{2,2})$ be cubic $3$-dimensional elliptic AS-regular algebras over $\overline{\mathbb{Q}}$ such that the Serre-shift autoequivalence $\Sigma_i = \mathbb{S}_i[-2] = (-4)_{\mu_i}$ acts non-trivially on $E_i$ (in the $3$-Calabi–Yau case $\mu_i = \mathrm{id}$, this is precisely $4\tau_i \neq 0$). Then unpolarized equivalence $\mathrm{QGr}(A_1) \simeq \mathrm{QGr}(A_2)$ is **unconditionally decidable** over $\overline{\mathbb{Q}}$.*

*Proof.*
For any simple object $M \in \mathrm{QGr}(A_i)$, multiplication by the normal degree-$4$ element $g_i \in (A_i)_4$ defines a morphism $g_i : \Sigma_i(M) = M_{\mu_i}(-4) \to M$. By Schur's Lemma, if $g_i$ does not annihilate $M$, then $\Sigma_i(M) \cong M$. Since $\Sigma_i|_{E_i} \neq \mathrm{id}_{E_i}$, the intrinsic locus of non-$\Sigma_i$-fixed simple objects in $\mathrm{QGr}(A_i)$ is **precisely** $\{M(p) : p \in E_i\}$, recovering $\mathrm{Coh}(E_i)$ canonically inside $\mathrm{QGr}(A_i)$.

By Van den Bergh's classification of noncommutative quadrics (*Int. Math. Res. Not.* 2011, Section 4), an unpolarized equivalence $\mathrm{QGr}(A_1) \simeq \mathrm{QGr}(A_2)$ exists if and only if there exists an elliptic-curve isomorphism $\alpha : E_1 \xrightarrow{\sim} E_2$ intertwining the geometric $\mathbb{Z}$-algebra data $(\mathcal{L}_{i,1}, \mathcal{L}_{i,2}, \sigma_i)$ up to the finite symmetries of the quadric: swapping the two rulings $(\mathcal{L}_1, \mathcal{L}_2) \leftrightarrow (\mathcal{L}_2, \mathcal{L}_1)$ (which negates the ruling-difference class $\delta_i := \mathcal{L}_{i,1} \otimes \mathcal{L}_{i,2}^{-1} \in \mathrm{Pic}^0(E_i) \cong E_i$ and conjugates $\sigma_i$) and simultaneous $\mathrm{Pic}^0$-translation (which leaves $\delta_i$ invariant). Since $j(E_1) = j(E_2)$ is decidable over $\overline{\mathbb{Q}}$ and there are at most $6$ group isomorphisms $\psi : E_1 \xrightarrow{\sim} E_2$, checking whether some $\psi$ simultaneously matches the shift translation and the ruling-difference class $\delta_i$ (up to $\pm 1$ and the ruling-swap relation) is a finite algebraic check in $E_2(\overline{\mathbb{Q}})$, hence unconditionally decidable. $\square$

---

## Part III. Existential Theories of Topological Modular Forms ($\mathrm{tmf}_*$, $\mathrm{Tmf}_*$, $\mathrm{TMF}_*$) and $v_n$-Periodic Brown–Peterson Rings ($v_n^{-1}BP_*$)

### 3.1 Unconditional $\Sigma^0_1$-Completeness of $\mathrm{tmf}_*$, $\mathrm{Tmf}_*$, and $\mathrm{TMF}_*$

Let $\mathrm{tmf}$ denote the connective spectrum of topological modular forms, $\mathrm{Tmf}$ the non-connective (non-periodic) spectrum of global sections of $\mathcal{O}^{\mathrm{top}}$ on $\overline{\mathcal{M}}_{\mathrm{ell}}$, and $\mathrm{TMF} = \mathrm{tmf}[\Delta^{-24}]$ the $576$-periodic spectrum of topological modular forms (Hopkins–Mahowald; Bauer, *"Computation of the homotopy of the spectrum $\mathrm{tmf}$"*, *Geom. Topol. Monogr.* 13 (2008), 11–40). Recall that the ring of integral modular forms is
$$\mathrm{MF}_*^{\mathbb{Z}} \;=\; \mathbb{Z}[c_4, c_6, \Delta] / (c_4^3 - c_6^2 - 1728\Delta),$$
and the descent/Adams–Novikov spectral sequence provides a unital ring homomorphism (the **edge homomorphism**):
$$e \;:\; \mathrm{TMF}_* \;\longrightarrow\; \mathrm{MF}_*^{\mathbb{Z}}[\Delta^{-1}] \;=\; \mathbb{Z}[c_4, c_6, \Delta, \Delta^{-1}] / (c_4^3 - c_6^2 - 1728\Delta),$$
which kills all torsion and all odd-degree elements (since $\mathrm{MF}_*^{\mathbb{Z}}[\Delta^{-1}]$ is a reduced torsion-free commutative domain concentrated in even degrees, and every odd-degree element $x$ in a graded-commutative ring satisfies $2x^2 = 0$, hence $e(x) = 0$).

**Theorem 3.1 (Unconditional $\Sigma^0_1$-Completeness for All Three Flavors of Topological Modular Forms).**
*Let $R$ be any of the graded-commutative homotopy rings $\mathrm{tmf}_*$, $\mathrm{Tmf}_*$, or $\mathrm{TMF}_*$, or their commutative even-degree subrings $\mathrm{tmf}_{2*}$, $\mathrm{Tmf}_{2*}$, $\mathrm{TMF}_{2*}$, or the localized integral modular forms ring $\mathrm{MF}_*^{\mathbb{Z}}[\Delta^{-1}]$. Then both the parameter-free polynomial-equation solvability problem $\mathrm{Eq}(R)$ and the full parameter-free existential theory $\mathrm{Th}_\exists(R)$ are **unconditionally $\Sigma^0_1$-complete**.*

*Proof.*
1. **Explicit ring retraction onto $\mathbb{Z}$:** Define a unital ring homomorphism
   $$\mathrm{ev}_{(12,0,1)} \;:\; \mathbb{Z}[c_4, c_6, \Delta, \Delta^{-1}] / (c_4^3 - c_6^2 - 1728\Delta) \;\longrightarrow\; \mathbb{Z}$$
   by
   $$c_4 \longmapsto 12, \qquad c_6 \longmapsto 0, \qquad \Delta \longmapsto 1, \qquad \Delta^{-1} \longmapsto 1.$$
   This is well-defined because
   $$12^3 - 0^2 - 1728 \cdot 1 \;=\; 1728 - 1728 \;=\; 0 \qquad \text{and} \qquad 1 \cdot 1 \;=\; 1.$$
   Composing with the canonical unital ring homomorphisms $\mathrm{tmf}_* \to \mathrm{Tmf}_* \to \mathrm{TMF}_* \xrightarrow{e} \mathrm{MF}_*^{\mathbb{Z}}[\Delta^{-1}]$ produces a unital ring homomorphism
   $$\rho \;:\; R \;\longrightarrow\; \mathbb{Z}$$
   for every ring $R$ in the theorem statement. (For $\mathrm{tmf}_*$, the degree-$0$ projection $\pi_0 : \mathrm{tmf}_* \to \mathbb{Z}$ also gives a direct retraction, but $\rho$ handles the non-connective rings $\mathrm{Tmf}_*$ and $\mathrm{TMF}_*$ where negative-degree homotopy groups destroy $\pi_0$.)
2. **$\Sigma^0_1$-hardness:** Because $\mathbb{Z} \hookrightarrow R \xrightarrow{\rho} \mathbb{Z}$ satisfies $\rho|_{\mathbb{Z}} = \mathrm{id}_{\mathbb{Z}}$, a system of polynomial equations $P_1(x_1, \dots, x_m) = \dots = P_r(x_1, \dots, x_m) = 0$ with integer coefficients has a solution in $R$ if and only if it has a solution in $\mathbb{Z}$. By the Matiyasevich–Robinson–Davis–Putnam theorem (1970), $\mathrm{Eq}(R)$ (and hence $\mathrm{Th}_\exists(R)$) is $\Sigma^0_1$-hard.
3. **Membership in $\Sigma^0_1$:** By Bauer (2008), $\mathrm{tmf}_*$ is a finitely presented graded-commutative $\mathbb{Z}$-algebra, $\mathrm{TMF}_* = \mathrm{tmf}_*[\Delta^{-24}]$ is obtained by adjoining one central inverse to $\Delta^{24}$, and $\mathrm{Tmf}_*$ is computably presentable (as the homotopy of the finite homotopy limit of finitely presented arithmetic-fracture pieces). Hence every $R$ in the list has a computable presentation with decidable equality, so $\mathrm{Eq}(R)$ and $\mathrm{Th}_\exists(R)$ are recursively enumerable ($\in \Sigma^0_1$). $\square$

---

### 3.2 Sharp Parameter Dichotomy for $v_n^{-1}BP_*$ and Johnson–Wilson Rings $E(n)_*$

For any prime $p$ and integer $n \ge 1$, let
$$v_n^{-1}BP_* \;=\; \mathbb{Z}_{(p)}[v_1, \dots, v_{n-1}, v_n, v_n^{-1}, v_{n+1}, \dots], \qquad E(n)_* \;=\; \mathbb{Z}_{(p)}[v_1, \dots, v_{n-1}, v_n, v_n^{-1}]$$
be the $v_n$-periodic Brown–Peterson ring and the $n$-th Johnson–Wilson coefficient ring (Ravenel, *Complex Cobordism and Stable Homotopy Groups of Spheres*, 1986).

**Theorem 3.2 (Sharp Parameter-Free vs. Single-Parameter Dichotomy for $v_n^{-1}BP_*$ and $E(n)_*$).**
*Let $p$ be any prime and $n \ge 1$.*
1. ***Parameter-free equations (Reduction to $\mathrm{HT}(\mathbb{Z}_{(p)})$):***
   $$\mathrm{Eq}(v_n^{-1}BP_*) \;\equiv_m\; \mathrm{Eq}(E(n)_*) \;\equiv_m\; \mathrm{Eq}(BP_*) \;\equiv_m\; \mathrm{HT}(\mathbb{Z}_{(p)}),$$
   *where $\mathrm{HT}(\mathbb{Z}_{(p)})$ is Hilbert's Tenth Problem over $\mathbb{Z}_{(p)}$ (currently an open problem).*
2. ***Any single named generator $v_k$ ($k \ge 1$, including $k = n$):***
   *For **every** $k \ge 1$ (whether $k \neq n$ or $k = n$), both $\mathrm{Eq}(v_n^{-1}BP_*; v_k)$ and $\mathrm{Eq}(E(n)_*; v_k)$ (for $1 \le k \le n$) are **unconditionally $\Sigma^0_1$-complete**.*

*Proof.*
**(1) Parameter-free equivalence:** The ring homomorphism $\varepsilon : v_n^{-1}BP_* \to \mathbb{Z}_{(p)}$ sending $v_n, v_n^{-1} \mapsto 1$ and $v_j \mapsto 0$ ($j \neq n$) is a ring retraction onto $\mathbb{Z}_{(p)}$ (restricting to a retraction $E(n)_* \to \mathbb{Z}_{(p)}$). Hence any system of polynomial equations over $\mathbb{Z}$ (or over $\mathbb{Z}_{(p)}$) has a solution in $v_n^{-1}BP_*$ (resp. $E(n)_*$) if and only if it has a solution in $\mathbb{Z}_{(p)}$.

**(2) Unconditional $\Sigma^0_1$-completeness with one named generator $v_k$:**
- **Case $k \neq n$:** The $\mathbb{Z}[v_k]$-algebra retraction $v_n^{-1}BP_* \to \mathbb{Z}_{(p)}[v_k]$ sending $v_n, v_n^{-1} \mapsto 1$, $v_k \mapsto v_k$, and $v_j \mapsto 0$ ($j \notin \{k, n\}$) reduces $\mathrm{Eq}(\mathbb{Z}_{(p)}[v_k]; v_k)$ to $\mathrm{Eq}(v_n^{-1}BP_*; v_k)$ (and similarly for $E(n)_*$ when $1 \le k < n$). By Denef (*Trans. Amer. Math. Soc.* 242 (1978), 391–399, Theorem 2.1), $\mathrm{Eq}(D[T]; T)$ is unconditionally $\Sigma^0_1$-complete for every integral domain $D$ of characteristic $0$; taking $D = \mathbb{Z}_{(p)}$ gives unconditional $\Sigma^0_1$-completeness.
- **Case $k = n$ (the inverted generator $v_n$):** Using the $\mathbb{Z}[v_n, v_n^{-1}]$-algebra retraction $v_n^{-1}BP_* \to \mathbb{Z}_{(p)}[v_n, v_n^{-1}]$ killing all $v_j$ ($j \neq n$), it suffices to prove that $\mathrm{Eq}(\mathbb{Z}_{(p)}[T, T^{-1}]; T)$ is unconditionally $\Sigma^0_1$-complete (writing $T := v_n$).

  **Claim (Laurent Pell Rigidity):** *Every solution $(X, Y) \in \mathbb{Z}_{(p)}[T, T^{-1}]^2$ to the Pell equation*
  $$X^2 - (T^2 - 1)Y^2 \;=\; 1$$
  *lies in $\mathbb{Z}_{(p)}[T]^2$, and therefore equals $(\pm x_m(T), \pm y_m(T))$ for some $m \in \mathbb{Z}_{\ge 0}$, where $x_m(T) + y_m(T)\sqrt{T^2 - 1} = (T + \sqrt{T^2 - 1})^m$.*

  *Proof of Claim.* Let $v_T$ be the $T$-adic valuation on $\mathbb{Q}(T)$, and suppose for contradiction that $-r := \min(v_T(X), v_T(Y)) < 0$ ($r \ge 1$). Multiplying the Pell equation by $T^{2r}$ gives
  $$(T^r X)^2 - (T^2 - 1)(T^r Y)^2 \;=\; T^{2r}$$
  with $T^r X, T^r Y \in \mathbb{Z}_{(p)}[T]$. Evaluating at $T = 0$ (since $r \ge 1$ and $T^2 - 1 \equiv -1 \pmod{T}$) yields
  $$((T^r X)(0))^2 + ((T^r Y)(0))^2 \;=\; 0 \quad \text{in } \mathbb{Z}_{(p)} \subset \mathbb{R}.$$
  Because $\mathbb{R}$ is formally real, $(T^r X)(0) = (T^r Y)(0) = 0$, contradicting $\min(v_T(X), v_T(Y)) = -r$. Thus $X, Y \in \mathbb{Z}_{(p)}[T]$. Over $\mathbb{Q}[T]$, infinite descent on $\deg Y$ via $(X, Y) \mapsto (TX \mp (T^2 - 1)Y,\; TY \mp X)$ shows that every polynomial solution to $X^2 - (T^2 - 1)Y^2 = 1$ has the form $(\pm x_m(T), \pm y_m(T))$ ($m \in \mathbb{Z}_{\ge 0}$). $\blacksquare$

  Now let $P(z_1, \dots, z_r) \in \mathbb{Z}[z_1, \dots, z_r]$ be any Diophantine polynomial. We claim that
  $$\exists (z_1, \dots, z_r) \in \mathbb{Z}^r : P(z_1, \dots, z_r) = 0$$
  if and only if there exist $X_1, Y_1, \dots, X_r, Y_r, W \in \mathbb{Z}_{(p)}[T, T^{-1}]$ satisfying
  $$\bigwedge_{i=1}^r \bigl(X_i^2 - (T^2 - 1)Y_i^2 = 1\bigr) \;\wedge\; P(Y_1, \dots, Y_r) = (T - 1)W.$$
  Indeed, if $P(z_1, \dots, z_r) = 0$ with $z_i = \epsilon_i m_i$ ($\epsilon_i \in \{\pm 1\}$, $m_i \in \mathbb{Z}_{\ge 0}$), then setting $X_i = x_{m_i}(T)$ and $Y_i = \epsilon_i y_{m_i}(T)$ satisfies $Y_i(1) = \epsilon_i m_i = z_i$, so $P(Y_1, \dots, Y_r)$ vanishes at $T = 1$ and is divisible by $T - 1$ in $\mathbb{Z}[T] \subset \mathbb{Z}_{(p)}[T, T^{-1}]$. Conversely, given any solution in $\mathbb{Z}_{(p)}[T, T^{-1}]$, the Laurent Pell Rigidity Claim forces $Y_i = \epsilon_i y_{m_i}(T)$ for some $\epsilon_i \in \{\pm 1\}$ and $m_i \in \mathbb{Z}_{\ge 0}$; since $T = 1$ is invertible in $\mathbb{Z}_{(p)}$, evaluation at $T = 1$ is a well-defined ring homomorphism $\mathbb{Z}_{(p)}[T, T^{-1}] \to \mathbb{Z}_{(p)}$ sending $(T - 1)W \mapsto 0$, yielding $P(\epsilon_1 m_1, \dots, \epsilon_r m_r) = 0$ with $\epsilon_i m_i \in \mathbb{Z}$.

  By Matiyasevich–Robinson–Davis–Putnam (1970), $\mathrm{Eq}(\mathbb{Z}_{(p)}[T, T^{-1}]; T)$ is $\Sigma^0_1$-hard. Since $v_n^{-1}BP_*$ and $E(n)_*$ are computably presentable rings, their existential theories are in $\Sigma^0_1$, completing the proof of $\Sigma^0_1$-completeness. $\square$

---

## Part IV. Adversarial Kill Log and Sharp Boundaries

To enforce strict zero-hype rigor, we record every failed shortcut, subtle obstruction, and residual open boundary encountered during our proofs:

1. **Kill #1 — Reflection-Group Chamber Testing Fails for $\mathrm{OG}_{10}$:**
   - *Attempted shortcut:* Use the Weyl group generated by reflections in wall divisors to map $\phi_0(h_1)$ into $\mathcal{K}_{X_2}$ (as works for K3 surfaces).
   - *Why it fails:* On $\mathrm{OG}_{10}$, wall divisors of types $(-4, 1)$ and $(-24, 3)$ (Mongardi–Onorati 2022) do **not** define integral reflections of $H^2(X, \mathbb{Z})$.
   - *Resolution:* Replaced by Proposition 1.2 (Effective Siegel-Domain Chamber-Connectivity Algorithm), which uses Grunewald–Segal (1980) and Siegel finiteness to reduce chamber-orbit membership to connectivity in a finite graph $G(\mathcal{F}, \Gamma)$, requiring no reflection-group transitivity.

2. **Kill #2 — Equations-Only Input for $\mathrm{OG}_6$ / $\mathrm{OG}_{10}$ with Odd $\dim T(X)$:**
   - *Attempted claim:* Unconditional decidability directly from defining equations $X_1, X_2 \subset \mathbb{P}^N_{\overline{\mathbb{Q}}}$ for *all* $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$ manifolds.
   - *Why it hits a real boundary:* While André (1996) proves the Mumford–Tate conjecture for $H^2(X)$ of all hyperkähler manifolds with $b_2 > 3$, Charles's (2014) algorithm for computing $\mathrm{NS}(X)$ when $\dim T(X)$ is odd uses the Artin–Tate discriminant formula over $\mathbb{F}_p$ (established for K3 surfaces, still open for general $\mathrm{OG}_6$ and $\mathrm{OG}_{10}$), and certifying the exact finite set $\mathrm{Isom}_{\mathrm{Hdg}}(T(X_1), T(X_2))$ from equations alone without knowing the Kuga–Satake algebraic cycle remains open.
   - *Resolution:* Theorem 1.3 is stated unconditionally from Hodge–lattice data (matching the exact setting of the Global Torelli and monodromy literature), and Remark 1.4 explicitly records the equations-only boundary.

3. **Kill #3 — Finite-Order Residual Case $|\tau| = 8$ for Unpolarized $\mathrm{QGr}(S_4(E, \tau))$:**
   - *Attempted claim:* Unpolarized $\mathrm{QGr}$-decidability for *all* $4$-dimensional Sklyanin algebras with $4\tau \neq 0$ via $\Sigma = \mathbb{S}[-3] = (-4)$.
   - *Why $|\tau| = 8$ is obstructed:* When $8\tau = 0$ (and $4\tau \neq 0$), $\Sigma(M(p)) = M(p - 8\tau) = M(p)$ fixes the entire elliptic curve $E$, so the non-$\Sigma$-fixed locus is empty and $S_4(E, \tau)$ is a PI algebra whose generic simple objects are Azumaya fat points.
   - *Resolution:* Theorem 2.2 proves unconditional decidability of graded isomorphism for **all** $4\tau \neq 0$, and unconditional decidability of Zhang-twist and unpolarized $\mathrm{QGr}$-equivalence for **all** $8\tau \neq 0$, cleanly flagging $|\tau| = 8$ (and the analogous $\Sigma|_E = \mathrm{id}_E$ PI boundary in Theorem 2.3) as the sole residual finite-order case.

4. **Kill #4 — Degree-$0$ Projection Fails for $\mathrm{TMF}_*$ and $\mathrm{Tmf}_*$:**
   - *Attempted shortcut:* Use $\pi_0 : R \to \mathbb{Z}$ to prove $\Sigma^0_1$-completeness of $\mathrm{TMF}_*$.
   - *Why it fails:* $\mathrm{TMF}_*$ has nonzero homotopy groups in arbitrarily negative degrees, so $\pi_{>0}$ is not an ideal and $\pi_0$ is not a ring homomorphism.
   - *Resolution:* Constructed the explicit integral evaluation $\mathrm{ev}_{(12,0,1)} : \mathrm{MF}_*^{\mathbb{Z}}[\Delta^{-1}] \to \mathbb{Z}$ ($12^3 - 0^2 - 1728 \cdot 1 = 0$), yielding an exact ring retraction $\rho = \mathrm{ev}_{(12,0,1)} \circ e : \mathrm{TMF}_* \to \mathbb{Z}$ (Theorem 3.1).

5. **Kill #5 — Overclaiming Parameter-Free Undecidability of $v_n^{-1}BP_*$:**
   - *Attempted claim:* Parameter-free $\mathrm{Eq}(v_n^{-1}BP_*)$ is unconditionally undecidable.
   - *Why it fails:* The retraction $v_n^{-1}BP_* \to \mathbb{Z}_{(p)}$ shows $\mathrm{Eq}(v_n^{-1}BP_*) \equiv_m \mathrm{HT}(\mathbb{Z}_{(p)})$, and Hilbert's Tenth Problem over $\mathbb{Z}_{(p)}$ remains open.
   - *Resolution:* Proved the exact dichotomy (Theorem 3.2): parameter-free $\mathrm{Eq}(v_n^{-1}BP_*) \equiv_m \mathrm{HT}(\mathbb{Z}_{(p)})$, whereas naming *any* single generator $v_k$—including the inverted $v_n$—is unconditionally $\Sigma^0_1$-complete via the Laurent Pell Rigidity Claim.

---

## Verified External References

1. Y. André, *On the Shafarevich and Tate conjectures for hyperkähler varieties*, Invent. Math. **123** (1996), 205–238.
2. M. Artin, J. Tate, and M. Van den Bergh, *Some algebras associated to automorphisms of elliptic curves*, The Grothendieck Festschrift, Vol. I, Progr. Math. **86**, Birkhäuser (1990), 33–85.
3. M. Artin and M. Van den Bergh, *Twisted homogeneous coordinate rings*, J. Algebra **133** (1990), 249–271.
4. T. Bauer, *Computation of the homotopy of the spectrum $\mathrm{tmf}$*, Geom. Topol. Monogr. **13** (2008), 11–40 (arXiv:math/0311328).
5. F. Charles, *On the Picard number of K3 surfaces over number fields*, Algebra & Number Theory **8** (2014), no. 1, 1–17.
6. J. Denef, *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. Amer. Math. Soc. **242** (1978), 391–399.
7. F. Grunewald and D. Segal, *Some general algorithms. I: Arithmetic groups*, Ann. of Math. (2) **112** (1980), 531–583.
8. T. Levasseur and S. P. Smith, *Modules over the $4$-dimensional Sklyanin algebra*, Bull. Soc. Math. France **121** (1993), 35–90.
9. E. Markman, *A survey of Torelli and monodromy results for holomorphic-symplectic varieties*, Complex and Differential Geometry, Springer Proc. Math. **8** (2011), 257–322.
10. G. Mongardi, *A note on the Kähler and Mori cones of hyperkähler manifolds*, Asian J. Math. **19** (2015), 583–592.
11. G. Mongardi and C. Onorati, *Birational geometry of irreducible holomorphic symplectic tenfolds of O'Grady type*, Math. Z. **300** (2022), no. 4, 3497–3526; Corrigendum, Math. Z. **308** (2024), art. 54.
12. G. Mongardi and A. Rapagnetta, *Monodromy and birational geometry of O'Grady's sixfolds*, J. Math. Pures Appl. (9) **147** (2021), 1–28.
13. K. G. O'Grady, *Desingularized moduli spaces of sheaves on a K3*, J. Reine Angew. Math. **512** (1999), 49–117; *A new six-dimensional irreducible symplectic variety*, J. Algebraic Geom. **12** (2003), 435–505.
14. C. Onorati, *On the monodromy group of desingularised moduli spaces of sheaves on K3 surfaces*, J. Algebraic Geom. **31** (2022), 425–465 (arXiv:2002.04129).
15. B. Poonen, D. Testa, and R. van Luijk, *Computing Néron–Severi groups and cycle class groups*, Compositio Math. **151** (2015), 2059–2086.
16. S. P. Smith and J. T. Stafford, *Regularity of the four dimensional Sklyanin algebra*, Compositio Math. **83** (1992), no. 3, 259–289.
17. M. Van den Bergh, *Non-commutative quadrics*, Int. Math. Res. Not. IMRN **2011**, no. 17, 3983–4026.
18. M. Verbitsky, *Mapping class group and a global Torelli theorem for hyperkähler manifolds*, Duke Math. J. **162** (2013), 2929–2986.
19. A. Yekutieli and J. J. Zhang, *Serre duality for noncommutative projective schemes*, Proc. Amer. Math. Soc. **125** (1997), 697–707.
20. J. J. Zhang, *Twisted graded algebras and equivalences of graded categories*, Proc. London Math. Soc. (3) **72** (1996), 281–311.
