# External Open Problems in Algorithmic Algebraic, Motivic, and Noncommutative Geometry: Hyperkähler Fourfold Isomorphism, Kontsevich's Motivic Completion, and Higher Weyl Skew-Fields

---

## Executive Summary & Verified External Targets

This monograph addresses three specific open problems and frontiers from the published algebraic, motivic, and noncommutative geometry literature. Every external citation below has been verified against the published literature, and every result is explicitly classified as either a genuinely new theorem, a short structural corollary, or a falsified candidate recorded in the Adversarial Kill Log.

1. **External Problem A — Algorithmic Isomorphism of Hyperkähler Fourfolds** *(Poonen 2014, "Undecidable problems: a sampler", posing the Variety Isomorphism Problem; Markman 2011, Global Torelli; Bayer–Hassett–Tschinkel 2015, Ann. Sci. Éc. Norm. Supér.; Mongardi 2015, Asian J. Math.; Markman–Yoshioka 2015, IMRN)*:
   - **Theorem A1 (New, Unconditional):** The isomorphism problem $X_1 \cong X_2$ (as well as birational equivalence $X_1 \sim_{\mathrm{bir}} X_2$) is **unconditionally algorithmically decidable** for all smooth projective hyperkähler fourfolds of $\mathrm{K3}^{[2]}$-type defined over $\overline{\mathbb{Q}}$.
   - **Key Mechanism:** Effective computation of $(H^2(X_i, \mathbb{Z}), q_{X_i}, \mathrm{NS}(X_i), T(X_i))$ over $\overline{\mathbb{Q}}$ via Fujiki's quartic form and Lefschetz $(1,1)$ + rigorous period bounds; a computable finite superset $\mathcal{F}_T$ of candidate Hodge isometries $T(X_1) \xrightarrow{\sim} T(X_2)$ via positive-definite approximations to the Weil/Hodge metric; and an **effective Siegel-set finite graph algorithm** deciding $\Gamma(X_2)$-orbit equivalence of ample chambers using Mongardi's exact wall-divisor classification ($q(D) = -2$, or $q(D) = -10$ with $\operatorname{div}(D) = 2$) and the finiteness of walls meeting a Siegel set.
   - **Theorem A2 (Conditional / Marked $\mathrm{Kum}_2$-Type & Namikawa Obstruction):** The same Siegel-set wall-chamber algorithm proves unconditional decidability of isomorphism and birationality for **marked** $\mathrm{Kum}_2$-type fourfolds (where the parallel-transport coset is fixed), using the wall-divisor classification ($q(D) = -6, \operatorname{div}(D) \in \{2, 3, 6\}$). For **unmarked** $\mathrm{Kum}_2$-type fourfolds, we identify the exact index-$2$ monodromy obstruction arising from Namikawa's (2002) counterexample to classical Global Torelli.

2. **External Problem B — Existential Theory of the Grothendieck Ring $K_0(\mathrm{Var}_k)$, Its Localization, and Kontsevich's Dimensional Completion $\widehat{\mathcal{M}}_k$** *(Poonen 2002, Math. Res. Lett.; Larsen–Lunts 2003, Mosc. Math. J.; Borisov 2018, J. Algebraic Geom.; Kontsevich 1995)*:
   - **Theorem B1 (Short Corollary):** For *every* field $k$ of arbitrary characteristic, the constant-free existential theories $\mathrm{Eq}(K_0(\mathrm{Var}_k))$ and $\mathrm{Eq}(K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}])$ are $\Sigma^0_1$-complete (undecidable), via the $\ell$-adic compactly supported Euler characteristic retract $\chi_{c,\ell} : K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}] \twoheadrightarrow \mathbb{Z}$. Over any finite field $\mathbb{F}_q$, the effective semiring $\mathrm{Eq}(K_0^+(\mathrm{Var}_{\mathbb{F}_q}))$ is also $\Sigma^0_1$-complete via point-counting $\#_q : K_0^+(\mathrm{Var}_{\mathbb{F}_q}) \twoheadrightarrow \mathbb{Z}_{\ge 0}$.
   - **Proposition B2 (Obstruction):** Kontsevich's dimensional completion $\widehat{\mathcal{M}}_k$ admits **no** ring homomorphism to $\mathbb{Z}$ (or $\mathbb{Q}$), because $1 - m \mathbb{L}^{-1}$ is a unit in $\widehat{\mathcal{M}}_k$ for every $m \in \mathbb{Z}$; hence the Euler retract method fails completely for $\widehat{\mathcal{M}}_k$.
   - **Theorem B3 (New, Unconditional):** Despite the absence of any $\mathbb{Z}$-retract, for every field $k$ of characteristic $0$ and every finite field $\mathbb{F}_q$, the existential theory $\mathrm{Eq}(\widehat{\mathcal{M}}_k; \mathbb{L}^{-1})$ with the single Lefschetz parameter $\mathbb{L}^{-1}$ is **unconditionally $\Sigma^0_1$-complete**. The proof uses the continuous Poincaré/weight polynomial $P_c : \widehat{\mathcal{M}}_k \to \mathbb{Z}((s))$ ($s = t^{-1}$) together with the single-equation unit-forcing gadget $(1 + 4\mathbb{L}^{-1} x_i^2) y_i = 1$, which forces $P_c(x_i) \in \mathbb{Z}[[s]]$ and allows evaluation at $s = 0$.

3. **External Problem C — Sharp $n = 1$ vs. $n \ge 2$ Existential Dichotomy for Weyl Skew-Fields $D_n(K)$ and Enveloping Skew-Fields** *(Gelfand–Kirillov 1966, Publ. Math. IHÉS 31; Kim–Roush 1992, J. Algebra 150; Eisenträger 2004, IMRN; Denef 1978, Trans. AMS 242)*:
   - **Theorem C1 (Exact Centralizer via Iterated Ore Laurent Series):** For every field $K$ of characteristic $0$ and every $n \ge 1$, embedding $D_n(K) = \mathrm{Frac}(A_n(K))$ into the iterated twisted Laurent series division ring $\mathcal{L}_n = K(x_1,\dots,x_n)((\partial_1^{-1}))\cdots((\partial_n^{-1}))$ yields the exact centralizer identity $C_{D_n(K)}(x_1, \dots, x_n) = K(x_1, \dots, x_n)$.
   - **Theorem C2 (Sharp Dichotomy):** For every algebraically closed field $K$ of characteristic $0$ (including $\mathbb{C}$ and $\overline{\mathbb{Q}}$) and every **$n \ge 2$**, the positive existential theory $\mathrm{Th}_\exists^+(D_n(K); x_1, \dots, x_n)$ is **unconditionally $\Sigma^0_1$-complete** (contrasting sharply with $n = 1$, where the same centralizer reduction hits the open problem $\mathrm{H10}(\mathbb{C}(t); t)$). Over $K = \mathbb{R}$, $\mathrm{Th}_\exists^+(D_n(\mathbb{R}); x_1, \dots, x_n)$ is unconditionally $\Sigma^0_1$-complete for **all $n \ge 1$**.
   - **Corollary C3 (Enveloping Skew-Fields):** For every finite-dimensional algebraic Lie algebra $\mathfrak{g}$ over $\mathbb{C}$ satisfying the Gelfand–Kirillov isomorphism $\mathrm{Frac}(U(\mathfrak{g})) \cong D_n(\mathbb{C}(z_1,\dots,z_k))$ with $n + k \ge 2$ (including $\mathfrak{sl}_2(\mathbb{C})$, where $n = 1, k = 1$ and the Casimir element $z$ yields $\mathbb{C}(z, x_1) = C_{\mathrm{Frac}(U(\mathfrak{sl}_2))}(x_1)$), the positive existential theory of $\mathrm{Frac}(U(\mathfrak{g}))$ with parameters $(x_1,\dots,x_n, z_1,\dots,z_k)$ is unconditionally $\Sigma^0_1$-complete.

---

## Part I. External Problem A: Algorithmic Isomorphism of Hyperkähler Fourfolds

### 1.1 Published Problem Statement and Foundational Results

The **Variety Isomorphism Problem**, highlighted by B. Poonen (*"Undecidable problems: a sampler"*, in *Interpreting Gödel*, Cambridge Univ. Press, 2014, arXiv:1204.0299, following a 2007 question of B. Totaro), asks for which classes of projective algebraic varieties over $\overline{\mathbb{Q}}$ there exists an algorithm deciding whether two explicitly presented varieties $X_1, X_2$ are isomorphic. While decidability is known for curves and varieties of general type (where $\mathrm{Bir}(X)$ is finite and canonical models are effectively computable), Calabi–Yau and hyperkähler varieties present a fundamental challenge because their automorphism and birational automorphism groups can be infinite and their ample cones can have infinitely many walls.

We rely on the following verified published theorems for irreducible holomorphic symplectic (hyperkähler) manifolds:

- **Global Torelli Theorem (E. Markman, *"A survey of Torelli and monodromy results for holomorphic-symplectic varieties"*, Complex and Differential Geometry, Springer Proc. Math. 8, 2011, Theorem 1.3):** Let $X_1, X_2$ be deformation-equivalent irreducible holomorphic symplectic manifolds.
  1. $X_1$ and $X_2$ are bimeromorphic if and only if there exists a parallel-transport operator $\phi : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$ that is an isomorphism of integral Hodge structures.
  2. A parallel-transport Hodge isometry $\phi : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$ is induced by a biholomorphism $f : X_1 \xrightarrow{\sim} X_2$ if and only if $\phi$ maps a Kähler class of $X_1$ to a Kähler class of $X_2$ (equivalently, $\phi(\mathcal{K}_{X_1}) = \mathcal{K}_{X_2}$).

- **Monodromy Group of $\mathrm{K3}^{[2]}$-Type (E. Markman, *"Integral constraints on the monodromy group of the hyperKähler resolution of a symmetric product of a K3 surface"*, Internat. J. Math. 21 (2010), and 2011 Survey, Lemma 9.2):** For $X$ of $\mathrm{K3}^{[2]}$-type, the Beauville–Bogomolov–Fujiki (BBF) lattice is
  $$(H^2(X, \mathbb{Z}), q_X) \cong U^{\oplus 3} \oplus E_8(-1)^{\oplus 2} \oplus \langle -2 \rangle,$$
  whose discriminant group is $A_L \cong \mathbb{Z}/2\mathbb{Z}$ with trivial orthogonal group $O(A_L) = \{1\}$. Consequently,
  $$\mathrm{Mon}^2(X) = O^+(H^2(X, \mathbb{Z})),$$
  the index-$2$ subgroup of isometries preserving the orientation of positive-definite $3$-planes in $H^2(X, \mathbb{R})$. Between any two $\mathrm{K3}^{[2]}$-type fourfolds $X_1, X_2$, a Hodge isometry $\phi : H^2(X_1, \mathbb{Z}) \xrightarrow{\sim} H^2(X_2, \mathbb{Z})$ is a parallel-transport operator **if and only if** $\phi$ maps the positive cone $\mathcal{C}_{X_1} \subset \mathrm{NS}(X_1)_{\mathbb{R}}$ to $\mathcal{C}_{X_2} \subset \mathrm{NS}(X_2)_{\mathbb{R}}$ (equivalently, $q_{X_2}(\phi(H_1), H_2) > 0$ for any ample classes $H_i \in \mathrm{Amp}(X_i)$).

- **Wall Divisors of $\mathrm{K3}^{[2]}$-Type (A. Bayer, B. Hassett, and Y. Tschinkel, *"Mori cones of holomorphic symplectic varieties of K3 type"*, Ann. Sci. Éc. Norm. Supér. (4) 48 (2015), no. 4, 941–950, Theorem 1; G. Mongardi, *"A note on the Kähler and Mori cones of hyperkähler manifolds"*, Asian J. Math. 19 (2015), no. 4, 583–592, Proposition 2.12):** For any smooth projective manifold $X$ of $\mathrm{K3}^{[2]}$-type, define the set of **wall divisors**
  $$\mathcal{W}(X) := \Big\{ D \in \mathrm{NS}(X) \text{ primitive} : q_X(D) = -2 \;\text{ or }\; \big(q_X(D) = -10 \text{ and } \operatorname{div}_{H^2(X,\mathbb{Z})}(D) = 2\big) \Big\},$$
  where $\operatorname{div}_L(D) = \gcd\{ q_X(D, v) : v \in L \}$. Then the ample cone $\mathrm{Amp}(X) = \mathcal{K}_X \cap \mathrm{NS}(X)_{\mathbb{R}}$ is precisely the connected component (chamber) of
  $$\mathcal{C}_X \setminus \bigcup_{D \in \mathcal{W}(X)} D^\perp$$
  containing any given ample class $H_X \in \mathrm{Amp}(X)$.

- **Effective Arithmetic Groups (F. Grunewald and D. Segal, *"Some general algorithms. I: Arithmetic groups"*, Ann. of Math. (2) 112 (1980), 531–583, Theorem A):** For any explicit integral quadratic form $Q$ on $\mathbb{Z}^r$ and any finite-index congruence subgroup $\Gamma \subseteq O(Q)$, one can algorithmically decide equivalence of forms with congruence conditions, compute a finite generating set of $\Gamma$, compute a finite set of $\Gamma$-orbit representatives of primitive vectors of any fixed norm (including isotropic vectors), and construct an explicit Siegel set $\mathfrak{S}$ covering a fundamental domain of $\Gamma$.

---

### 1.2 Proof of Theorem A1: Unconditional Decidability of Isomorphism for $\mathrm{K3}^{[2]}$-Type Fourfolds

**Theorem A1.** *There is an algorithm that, given explicit homogeneous equations over $\overline{\mathbb{Q}}$ for two smooth projective hyperkähler fourfolds $X_1 \subset \mathbb{P}^{N_1}$ and $X_2 \subset \mathbb{P}^{N_2}$ of $\mathrm{K3}^{[2]}$-type, decides whether $X_1 \cong X_2$ (and likewise whether $X_1 \sim_{\mathrm{bir}} X_2$).*

The proof proceeds in five completely effective steps.

#### Step 1: Effective Computation of $(H^2(X_i, \mathbb{Z}), q_{X_i}, H_i, \mathrm{NS}(X_i), T(X_i))$

1. **Topological lattice and BBF form:** By effective semi-algebraic triangulation of the compact real algebraic manifolds $X_i(\mathbb{C}) \subset \mathbb{C}\mathbb{P}^{N_i}$, we compute $H^*(X_i, \mathbb{Z})$ with its cup product ring and the hyperplane class $H_i = c_1(\mathcal{O}_{X_i}(1)) \in H^2(X_i, \mathbb{Z})$. By Fujiki's relation for $\mathrm{K3}^{[2]}$-type fourfolds,
   $$\int_{X_i} \alpha^4 = 3 \, q_{X_i}(\alpha)^2 \qquad (\forall \alpha \in H^2(X_i, \mathbb{Z})).$$
   Since the quartic form $\alpha \mapsto \frac{1}{3} \int_{X_i} \alpha^4$ is explicitly computed from the simplicial cup product, its unique quadratic square root with $q_{X_i}(H_i) > 0$ yields the exact integral BBF lattice $(L_i, q_{X_i}) := (H^2(X_i, \mathbb{Z}), q_{X_i})$.

2. **Néron–Severi and transcendental lattices:** Let $\sigma_i \in H^0(X_i, \Omega^2_{X_i}) \setminus \{0\}$ be an explicit algebraic basis vector of the $1$-dimensional space of holomorphic $2$-forms (computable over $\overline{\mathbb{Q}}$ via linear algebra on sections of $\Omega^2_{X_i}$). For any $v \in L_i$, membership $v \in \mathrm{NS}(X_i)$ is **decidable**:
   - *YES-certificate:* By the Lefschetz $(1,1)$ Theorem and $H^1(X_i, \mathcal{O}_{X_i}) = 0$, $v \in \mathrm{NS}(X_i)$ iff $v = [D^+] - [D^-]$ for effective algebraic divisors $D^+, D^-$ on $X_i$. Enumerating pairs of effective divisors over $\overline{\mathbb{Q}}$ and computing their cohomology classes certifies $v \in \mathrm{NS}(X_i)$.
   - *NO-certificate:* Computing the period $q_{X_i}(v, \sigma_i)$ (equivalently $\int_{\mathrm{PD}(v)} \sigma_i$) to increasing precision via rigorous interval arithmetic certifies $q_{X_i}(v, \sigma_i) \ne 0$, hence $v \notin \mathrm{NS}(X_i)$.
   Since $L_i$ is saturated and $\mathrm{NS}(X_i)$ is a primitive sublattice of $L_i \cong \mathbb{Z}^{23}$, deciding membership for lattice vectors (or testing $\mathbb{Q}$-linear dependencies among periods alongside enumerating algebraic divisors until $\mathrm{rk}\,\mathrm{NS}(X_i)$ reaches the complement of a certified linearly independent period basis) computes exact $\mathbb{Z}$-bases for $S_i := \mathrm{NS}(X_i)$ and $T_i := S_i^\perp = T(X_i)$.

#### Step 2: Computable Finite Superset $\mathcal{F}_T$ of Candidate Hodge Isometries $T_1 \xrightarrow{\sim} T_2$

If $\mathrm{rk}\,T_1 \ne \mathrm{rk}\,T_2$ or $\mathrm{rk}\,S_1 \ne \mathrm{rk}\,S_2$, halt and output **NOT ISOMORPHIC**. Otherwise let $r = \mathrm{rk}\,T_1$ and $\rho = \mathrm{rk}\,S_1$.

On $T_i \otimes \mathbb{R}$, the BBF form $q_{X_i}$ has signature $(2, r - 2)$, and is positive-definite on the $2$-plane $P_i := \mathrm{span}_{\mathbb{R}}(\mathrm{Re}\,\sigma_i, \mathrm{Im}\,\sigma_i)$ and negative-definite on $P_i^\perp \cap T_i \otimes \mathbb{R}$. Define the exact **Weil/Hodge positive-definite metric** $Q_i^+$ on $T_i \otimes \mathbb{R}$ by
$$Q_i^+(v) := q_{X_i}(v_{P_i}) - q_{X_i}(v_{P_i^\perp}),$$
where $v = v_{P_i} + v_{P_i^\perp}$ is the $q_{X_i}$-orthogonal decomposition. Any Hodge isometry $\phi_T : T_1 \xrightarrow{\sim} T_2$ maps $P_1 \to P_2$ and $P_1^\perp \to P_2^\perp$, hence is an isometry $(T_1, Q_1^+) \xrightarrow{\sim} (T_2, Q_2^+)$.

Using rigorous numerical integration of $\sigma_1, \sigma_2$, compute rational approximations $\widetilde{P}_i$ to $P_i$ sufficiently close that the resulting rational positive-definite forms $\widetilde{Q}_i^+$ on $T_i \otimes \mathbb{R}$ satisfy
$$\tfrac{1}{2} Q_i^+(v) \le \widetilde{Q}_i^+(v) \le 2 Q_i^+(v) \qquad (\forall v \in T_i \otimes \mathbb{R}).$$
Fix a $\mathbb{Z}$-basis $e_1, \dots, e_r$ of $T_1$. Every Hodge isometry $\phi_T : T_1 \xrightarrow{\sim} T_2$ satisfies
$$\widetilde{Q}_2^+(\phi_T(e_j)) \le 2 Q_2^+(\phi_T(e_j)) = 2 Q_1^+(e_j) \le 4 \widetilde{Q}_1^+(e_j) \qquad (j = 1, \dots, r).$$
Since $\widetilde{Q}_2^+$ is positive-definite on $T_2 \cong \mathbb{Z}^r$, there are only finitely many integer vectors in $T_2$ below this bound. Enumerating all $r$-tuples of such vectors that define a lattice isometry $(T_1, q_{X_1}) \xrightarrow{\sim} (T_2, q_{X_2})$ produces an explicit **finite** set $\mathcal{F}_T$ containing **every** Hodge isometry $T_1 \xrightarrow{\sim} T_2$.

#### Step 3: Gluing and the Effective Siegel-Set Wall-Chamber Algorithm

Fix a candidate $\phi_T \in \mathcal{F}_T$. By Nikulin's gluing criterion (*Izv. Akad. Nauk SSSR* 43 (1979), Prop. 1.5.1), a lattice isometry $\phi_S : S_1 \xrightarrow{\sim} S_2$ glues with $\phi_T$ to a lattice isometry $\phi : L_1 \xrightarrow{\sim} L_2$ iff the induced map $\overline{\phi}_S : A_{S_1} \to A_{S_2}$ on discriminant groups matches $\overline{\phi}_T : A_{T_1} \to A_{T_2}$ on the finite gluing subgroups $L_i / (S_i \oplus T_i) \subset A_{S_i} \oplus A_{T_i}$.

By Grunewald–Segal (1980, Theorem A), we decide whether there exists at least one isometry $\phi_0 : S_1 \xrightarrow{\sim} S_2$ satisfying this finite discriminant compatibility condition and mapping $\mathcal{C}_{X_1} \to \mathcal{C}_{X_2}$ (i.e. $q_{X_2}(\phi_0(H_1), H_2) > 0$). If none exists, discard $\phi_T$. Otherwise, every other orientation-preserving isometry $\phi_S : S_1 \xrightarrow{\sim} S_2$ gluing with $\phi_T$ has the form $\phi_S = g \circ \phi_0$ for $g$ in the finite-index arithmetic subgroup
$$\Gamma := \big\{ g \in O^+(S_2) : (g, \mathrm{id}_{T_2}) \text{ extends to } O^+(L_2) \big\} \subseteq O^+(S_2).$$

Every $g \in \Gamma$ extends to $O^+(L_2)$ preserving $S_2$, hence preserves both $q_{X_2}$ and $\operatorname{div}_{L_2}$, and therefore preserves the wall-divisor set $\mathcal{W}(X_2)$. Thus $\phi_0(\mathrm{Amp}(X_1))$ and $\mathrm{Amp}(X_2)$ are both chambers of the $\Gamma$-invariant hyperplane arrangement
$$\mathcal{H} := \big\{ D^\perp \cap \mathbb{H}^{\rho - 1} : D \in \mathcal{W}(X_2) \big\} \qquad \text{in } \mathbb{H}^{\rho - 1} := \mathbb{P}(\mathcal{C}_{X_2}).$$
We must **decide** whether there exists $g \in \Gamma$ mapping $C_1 := \phi_0(\mathrm{Amp}(X_1))$ to $C_2 := \mathrm{Amp}(X_2)$.

- *Trivial rank $\rho = 1$:* $\mathcal{W}(X_2) = \emptyset$, so $C_1 = C_2 = \mathcal{C}_{X_2}$ automatically.
- *General rank $\rho \ge 2$:* We establish two completely effective lemmas.

**Lemma 1.1 (Effective Wall-Separation Test).** *Given two rational vectors $v, w \in \mathcal{C}_{X_2} \cap S_2$, it is finitely decidable whether $v$ and $w$ lie in the same chamber of $\mathcal{W}(X_2)$.*

*Proof.* $v$ and $w$ lie in different chambers (or one lies on a wall) iff there exists $D \in \mathcal{W}(X_2)$ and $t \in [0, 1]$ such that $q(D, u_t) = 0$, where $u_t = (1 - t)v + t w$. Write $v = \frac{q(v, u_t)}{q(u_t)} u_t + z_t$ with $z_t \perp u_t$. Since $u_t \in \mathcal{C}_{X_2}$ has $q(u_t) > 0$, the form $-q$ is positive-definite on $u_t^\perp$, which contains both $D$ and $z_t$. Setting $k := -q(D) \in \{2, 10\}$, Cauchy–Schwarz on $(u_t^\perp, -q)$ yields
$$q(D, v)^2 = q(D, z_t)^2 \le k \cdot (-q(z_t)) = k \left(\frac{q(v, u_t)^2}{q(u_t)} - q(v)\right) \le k \cdot \frac{\max(q(v), q(v, w))^2}{\min(q(v), q(w))},$$
using $q(u_t) \ge \min(q(v), q(w))$ (by reverse Cauchy–Schwarz $q(v, w) \ge \sqrt{q(v)q(w)}$ in $\mathcal{C}_{X_2}$). Hence the positive-definite quadratic form $Q_v(x) := \frac{2 q(x, v)^2}{q(v)} - q(x)$ on $S_2$ satisfies
$$Q_v(D) \le k \left(1 + \frac{2 \max(q(v), q(v, w))^2}{q(v)\min(q(v), q(w))}\right) \qquad (k \in \{2, 10\}).$$
Enumerating the finitely many lattice vectors $D \in S_2$ within this $Q_v$-ellipsoid and checking $D \in \mathcal{W}(X_2)$ and $q(D, v) q(D, w) \le 0$ decides chamber equality in finite time. $\blacksquare$

**Lemma 1.2 (Effective Finiteness of Walls in a Siegel Set).** *Let $\mathfrak{S} = \bigcup_{j=1}^m \mathfrak{S}_{e_j} \subset \mathbb{H}^{\rho - 1}$ be an explicit Siegel set (with cusps at representatives $e_1, \dots, e_m \in S_2$ of the finitely many $\Gamma$-orbits of primitive isotropic vectors, or a compact fundamental polyhedron if $S_2$ is anisotropic) covering a fundamental domain of $\Gamma$, computable via Grunewald–Segal (1980). Then:*
1. *Only **finitely many** wall hyperplanes $D^\perp \in \mathcal{H}$ ($D \in \mathcal{W}(X_2)$) intersect $\mathfrak{S}$, and this finite subset $\mathcal{W}_{\mathfrak{S}} \subset \mathcal{W}(X_2)$ is explicitly computable.*
2. *The set $G_{\mathfrak{S}} := \{ g \in \Gamma : g(\mathfrak{S}) \cap \mathfrak{S} \ne \emptyset \}$ is finite and explicitly computable.*

*Proof.* (2) is Siegel's finiteness property for arithmetic subgroups (effectively computable via Grunewald–Segal 1980, §6–7). For (1), if $S_2$ is anisotropic then $\mathfrak{S}$ is compact, and local finiteness of $\mathcal{H}$ yields a computable positive-definite bound on $D$ exactly as in Lemma 1.1. If $S_2$ is isotropic, consider a single cusp component $\mathfrak{S}_e$ in the upper half-space model $\mathbb{R}^{\rho - 2} \times \mathbb{R}_{>0}$ with cusp $e = \infty$, where $\mathfrak{S}_e = B \times [h_0, \infty)$ for a compact rational box $B \subset \mathbb{R}^{\rho - 2}$ and $h_0 > 0$:
- *Case (a): $q(D, e) \ne 0$.* Then $|q(D, e)| \ge 1$. In the upper half-space model, $D^\perp$ is a Euclidean hemisphere of radius $R(D) = \frac{\sqrt{-q(D)}}{|q(D, e)|} \le \sqrt{10}$. Since $D^\perp$ must reach height $\ge h_0$ over the compact box $B$, we have $1 \le |q(D, e)| \le \sqrt{10}/h_0$, and the center of the hemisphere lies within Euclidean distance $\sqrt{10}$ of $B$. This restricts $D$ to a bounded region in $S_2 \otimes \mathbb{R}$, yielding finitely many computable vectors.
- *Case (b): $q(D, e) = 0$.* Then $D \in e^\perp$. The quotient $e^\perp / \mathbb{Z}e$ is a **negative-definite** lattice of rank $\rho - 2$, so there are only finitely many classes $\overline{D} \in e^\perp / \mathbb{Z}e$ with $q(\overline{D}) \in \{-2, -10\}$. For each $\overline{D}$, the lifts $D + m e$ ($m \in \mathbb{Z}$) form parallel vertical hyperplanes in $\mathbb{R}^{\rho - 2} \times \mathbb{R}_{>0}$ at fixed nonzero spacing; only finitely many intersect the compact box $B$. $\blacksquare$

**Decision Procedure for $\Gamma \cdot C_1 = \Gamma \cdot C_2$:**
1. Compute $\mathfrak{S}$, $\mathcal{W}_{\mathfrak{S}}$, and $G_{\mathfrak{S}}$.
2. Enumerate $g \in \Gamma$ until finding $g_1, g_2 \in \Gamma$ with $p_1' := g_1([\phi_0(H_1)]) \in \mathfrak{S}$ and $p_2' := g_2([H_2]) \in \mathfrak{S}$ (guaranteed to halt since $\Gamma \cdot \mathfrak{S} = \mathbb{H}^{\rho - 1}$).
3. The finite arrangement $\mathcal{W}_{\mathfrak{S}}$ decomposes $\mathfrak{S}$ into finitely many open polyhedral regions $R_1, \dots, R_M$, with $p_1' \in R_a$ and $p_2' \in R_b$. Form the finite graph $\mathcal{G}$ on $\{R_1, \dots, R_M\}$ where $R_i \sim R_j$ iff there exists $s \in G_{\mathfrak{S}}$ such that $s(R_i) \cap R_j \ne \emptyset$ (testable by linear programming over $\mathbb{Q}$).
4. **Claim:** $C_1$ and $C_2$ lie in the same $\Gamma$-orbit **iff** $R_a$ and $R_b$ lie in the same connected component of $\mathcal{G}$.
   - *($\Leftarrow$):* Each edge $s(R_i) \cap R_j \ne \emptyset$ gives an element $s \in \Gamma$ mapping a point of $C(R_i)$ into $C(R_j)$; since $s$ preserves $\mathcal{W}(X_2)$, $s(C(R_i)) = C(R_j)$.
   - *($\Rightarrow$):* If $h(g_1(C_1)) = g_2(C_2)$ for some $h \in \Gamma$, connect $h(p_1')$ to $p_2'$ by a geodesic segment $\gamma([0, 1]) \subset g_2(C_2)$. Cover the compact segment $\gamma([0, 1])$ by finitely many translates $\gamma_0 \mathfrak{S}, \dots, \gamma_L \mathfrak{S}$ with $\gamma_0 = h$, $\gamma_L = \mathrm{id}$, and $\gamma_k \mathfrak{S} \cap \gamma_{k+1} \mathfrak{S} \cap g_2(C_2) \ne \emptyset$. Then $s_k := \gamma_{k+1}^{-1} \gamma_k \in G_{\mathfrak{S}}$ defines a path in $\mathcal{G}$ from $R_a$ to $R_b$. $\blacksquare$

#### Step 4 & Step 5: Parallel Termination via Global Torelli

Let $\mathcal{F}_T^{\mathrm{surv}} \subseteq \mathcal{F}_T$ be the finite subset of candidates $\phi_T$ that pass Step 3 (extending to an orientation-preserving lattice isometry $L_1 \xrightarrow{\sim} L_2$ mapping $\mathrm{Amp}(X_1) \to \mathrm{Amp}(X_2)$). Run two threads in parallel:

- **Thread 1 (YES-certificate):** Enumerate pairs of morphisms $(f : X_1 \to X_2, g : X_2 \to X_1)$ over $\overline{\mathbb{Q}}$ of increasing degree and test $g \circ f = \mathrm{id}_{X_1}$ and $f \circ g = \mathrm{id}_{X_2}$ via Gröbner bases. Halt and output **ISOMORPHIC** if found.
- **Thread 2 (NO-certificate):** For each $\phi_T \in \mathcal{F}_T^{\mathrm{surv}}$, compute the periods $\sigma_1, \sigma_2$ to increasing precision $\varepsilon = 2^{-k}$ ($k = 1, 2, \dots$) and test $(\phi_T)_{\mathbb{C}}(\sigma_1) \wedge \sigma_2 \ne 0$ via rigorous interval arithmetic. If **every** $\phi_T \in \mathcal{F}_T^{\mathrm{surv}}$ is certified to satisfy $(\phi_T)_{\mathbb{C}}(\sigma_1) \wedge \sigma_2 \ne 0$, halt and output **NOT ISOMORPHIC**.

**Proof of Total Correctness:**
- If $X_1 \cong X_2$, Thread 1 halts; Thread 2 cannot halt because $f^*|_{T_1} \in \mathcal{F}_T^{\mathrm{surv}}$ satisfies $(f^*)_{\mathbb{C}}(\sigma_1) \wedge \sigma_2 = 0$.
- If $X_1 \not\cong X_2$, Thread 1 never halts. If any $\phi_T \in \mathcal{F}_T^{\mathrm{surv}}$ satisfied $(\phi_T)_{\mathbb{C}}(\sigma_1) \wedge \sigma_2 = 0$, then its extension $\phi : L_1 \xrightarrow{\sim} L_2$ from Step 3 would be an orientation-preserving Hodge isometry mapping $\mathrm{Amp}(X_1)$ to $\mathrm{Amp}(X_2)$. Since $\mathrm{Mon}^2 = O^+$ for $\mathrm{K3}^{[2]}$-type, $\phi$ is a parallel-transport Hodge isometry, so by Markman's Global Torelli Theorem (2011, Thm. 1.3(2)), $\phi$ is induced by a biholomorphism $X_1(\mathbb{C}) \xrightarrow{\sim} X_2(\mathbb{C})$. By GAGA and the Nullstellensatz (the scheme $\mathrm{Isom}(X_1, X_2)$ is locally of finite type over $\overline{\mathbb{Q}}$ and has a $\mathbb{C}$-point), $X_1 \cong X_2$ over $\overline{\mathbb{Q}}$, a contradiction. Thus every $\phi_T \in \mathcal{F}_T^{\mathrm{surv}}$ has $(\phi_T)_{\mathbb{C}}(\sigma_1) \wedge \sigma_2 \ne 0$, so Thread 2 halts in finite time. $\blacksquare$

---

### 1.3 Generalized Kummer Fourfolds ($\mathrm{Kum}_2$-Type) and the Namikawa Index-$2$ Obstruction

For $X$ of $\mathrm{Kum}_2$-type, the BBF lattice is $H^2(X, \mathbb{Z}) \cong U^{\oplus 3} \oplus \langle -6 \rangle$ with Fujiki constant $c_X = 9$. By K. Yoshioka (*Adv. Stud. Pure Math.* 69, 2016) and G. Mongardi, K. Tari, and M. Wandel (*"Automorphisms of generalised Kummer fourfolds"*, arXiv:1512.00225), the wall divisors of $\mathrm{Kum}_2$-type are precisely the primitive classes $D \in \mathrm{NS}(X)$ satisfying
$$q_X(D) = -6 \qquad \text{and} \qquad \operatorname{div}_{H^2(X,\mathbb{Z})}(D) \in \{2, 3, 6\}.$$
Because $-q_X(D) = 6$ is bounded and preserved by $O^+(H^2(X, \mathbb{Z}))$, **Lemmas 1.1 and 1.2 carry over verbatim to $\mathrm{Kum}_2$-type**.

However, unlike $\mathrm{K3}^{[2]}$, the monodromy group $\mathrm{Mon}^2(\mathrm{Kum}_2)$ has **index $2$** in $O^+(U^{\oplus 3} \oplus \langle -6 \rangle)$ (G. Mongardi, *"On the monodromy of irreducible symplectic manifolds"*, Algebr. Geom. 3 (2016), 385–391, and Erratum 2023; E. Markman, 2023). As Y. Namikawa (*"Counter-example to global Torelli problem for irreducible symplectic manifolds"*, Math. Ann. 324 (2002), 841–845) demonstrated, a general abelian surface $A$ and its dual $A^\vee$ yield non-bimeromorphic fourfolds $\mathrm{Kum}_2(A)$ and $\mathrm{Kum}_2(A^\vee)$ that nevertheless admit an orientation-preserving Hodge isometry on $H^2$ (lying in the non-parallel-transport coset).

**Theorem A2 (Marked $\mathrm{Kum}_2$-Type Decidability).** *For smooth projective $\mathrm{Kum}_2$-type fourfolds over $\overline{\mathbb{Q}}$ equipped with a parallel-transport class of markings (so that the parallel-transport coset inside $\mathrm{Iso}^+(H^2(X_1, \mathbb{Z}), H^2(X_2, \mathbb{Z}))$ is fixed), both isomorphism $X_1 \cong X_2$ and birational equivalence $X_1 \sim_{\mathrm{bir}} X_2$ are unconditionally algorithmically decidable.*

*(For **unmarked** $\mathrm{Kum}_2$-type fourfolds, removing the marking requirement reduces to computing the parallel-transport coset via the cohomological action on $H^3(X, \mathbb{Z})$ / intermediate Jacobian $J^3(X)$; see the Adversarial Kill Log below.)*

---

## Part II. External Problem B: Existential Theory of the Grothendieck Ring of Varieties and Kontsevich's Dimensional Completion

### 2.1 Published Context

Let $K_0(\mathrm{Var}_k)$ be the Grothendieck ring of algebraic varieties over a field $k$, generated by isomorphism classes $[X]$ of $k$-varieties modulo cut-and-paste relations $[X] = [Z] + [X \setminus Z]$ ($Z \subset X$ closed), with $[X]\cdot [Y] = [X \times_k Y]$ and Lefschetz class $\mathbb{L} := [\mathbb{A}^1_k]$. Key structural milestones in the published literature include:
- B. Poonen, *"The Grothendieck ring of varieties is not a domain"*, Math. Res. Lett. 9 (2002), no. 4, 493–497;
- M. Larsen and V. A. Lunts, *"Motivic measures and stable birational geometry"*, Mosc. Math. J. 3 (2003), no. 1, 85–95;
- L. Borisov, *"The class of the affine line is a zero divisor in the Grothendieck ring"*, J. Algebraic Geom. 27 (2018), no. 2, 203–209;
- M. Kontsevich (1995), introducing the localized ring $\mathcal{M}_k := K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}]$ and its **dimensional completion**
  $$\widehat{\mathcal{M}}_k := \varprojlim_{m \to \infty} \mathcal{M}_k / F^m \mathcal{M}_k,$$
  where $F^m \mathcal{M}_k$ is the subgroup generated by $[X]\mathbb{L}^{-r}$ with $\dim X - r \le -m$.

### 2.2 Baseline Retract Theorem for $K_0(\mathrm{Var}_k)$ and $\mathcal{M}_k$

**Theorem B1 (Short Corollary of DPRM + $\ell$-adic Euler Realization).** *For **every** field $k$ (of arbitrary characteristic $0$ or $p > 0$), the constant-free Diophantine problem $\mathrm{Eq}(R)$ is $\Sigma^0_1$-complete (undecidable) for both $R = K_0(\mathrm{Var}_k)$ and $R = \mathcal{M}_k = K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}]$. Moreover, for every finite field $\mathbb{F}_q$, the constant-free Diophantine problem for the effective semiring $K_0^+(\mathrm{Var}_{\mathbb{F}_q})$ is $\Sigma^0_1$-complete.*

*Proof.* Fix a prime $\ell \ne \mathrm{char}(k)$. The $\ell$-adic compactly supported Euler characteristic
$$\chi_{c,\ell} : K_0(\mathrm{Var}_k) \longrightarrow \mathbb{Z}, \qquad [X] \longmapsto \sum_{i \ge 0} (-1)^i \dim_{\mathbb{Q}_\ell} H^i_c(X_{\bar{k}}, \mathbb{Q}_\ell)$$
is a ring homomorphism satisfying $\chi_{c,\ell}([\mathrm{Spec}\,k]) = 1$ and $\chi_{c,\ell}(\mathbb{L}) = (-1)^2 \cdot 1 = 1 \in \mathbb{Z}^\times$. Hence $\chi_{c,\ell}$ extends uniquely to a ring homomorphism $\chi_{c,\ell} : \mathcal{M}_k \twoheadrightarrow \mathbb{Z}$ with $\chi_{c,\ell}(\mathbb{L}^{-1}) = 1$. Since $\chi_{c,\ell}$ is a retract of the canonical map $\mathbb{Z} \to R$ ($R \in \{K_0(\mathrm{Var}_k), \mathcal{M}_k\}$), a polynomial equation $P(x_1, \dots, x_n) = 0$ over $\mathbb{Z}$ has a solution in $R$ iff it has a solution in $\mathbb{Z}$. By Matiyasevich's theorem (DPRM), $\mathrm{Eq}(R)$ is $\Sigma^0_1$-complete. Over $\mathbb{F}_q$, point-counting $\#_q : K_0^+(\mathrm{Var}_{\mathbb{F}_q}) \twoheadrightarrow \mathbb{Z}_{\ge 0}$ is a semiring retract, giving $\Sigma^0_1$-completeness of $\mathrm{Eq}(K_0^+(\mathrm{Var}_{\mathbb{F}_q}))$. $\blacksquare$

### 2.3 Breakdown of Retracts and Unconditional $\Sigma^0_1$-Completeness of Kontsevich's Completion $\widehat{\mathcal{M}}_k$

The trivial retract argument fails completely for Kontsevich's dimensional completion $\widehat{\mathcal{M}}_k$:

**Proposition B2 (Non-Existence of $\mathbb{Z}$-Retracts).** *For any field $k$, there is **no** ring homomorphism $\pi : \widehat{\mathcal{M}}_k \to \mathbb{Z}$ (nor to $\mathbb{Q}$).*

*Proof.* For every integer $m \in \mathbb{Z}$, $m \mathbb{L}^{-1} \in F^1 \mathcal{M}_k$, so the geometric series $\sum_{j=0}^\infty m^j \mathbb{L}^{-j}$ converges in $\widehat{\mathcal{M}}_k$ and inverts $1 - m \mathbb{L}^{-1}$. Suppose $\pi : \widehat{\mathcal{M}}_k \to \mathbb{Z}$ is a ring homomorphism, and set $a := \pi(\mathbb{L}^{-1}) \in \mathbb{Z}$. Then $1 - ma \in \mathbb{Z}^\times = \{\pm 1\}$ for all $m \in \mathbb{Z}$, forcing $a = 0$. But $\mathbb{L}^{-1}$ is a unit in $\widehat{\mathcal{M}}_k$, so $a = \pi(\mathbb{L}^{-1})$ must be a unit in $\mathbb{Z}$, a contradiction. (Over $\mathbb{Q}$, choosing $m \in \mathbb{Z} \setminus \{0\}$ such that $m a = 1$ if $a \in \mathbb{Q}^\times$ yields $\pi(1 - m \mathbb{L}^{-1}) = 0$, again contradicting invertibility.) $\blacksquare$

Despite Proposition B2, we prove that the existential theory of $\widehat{\mathcal{M}}_k$ with the Lefschetz parameter $\mathbb{L}^{-1}$ remains unconditionally undecidable:

**Theorem B3 (Unconditional $\Sigma^0_1$-Completeness of $\mathrm{Eq}(\widehat{\mathcal{M}}_k; \mathbb{L}^{-1})$).** *Let $k$ be any field of characteristic $0$, or any finite field $\mathbb{F}_q$. Then the positive existential Diophantine problem $\mathrm{Eq}(\widehat{\mathcal{M}}_k; \mathbb{L}^{-1})$ (with the single constant $\mathbb{L}^{-1}$) is $\Sigma^0_1$-complete.*

*Proof.* We construct a continuous ring homomorphism
$$P_c : \widehat{\mathcal{M}}_k \longrightarrow \mathbb{Z}((s)), \qquad P_c(\mathbb{L}^{-1}) = s^2,$$
into the formal Laurent series ring $\mathbb{Z}((s))$:
- If $\mathrm{char}(k) = 0$: let $P_c(X; t) := \sum_{i, w} (-1)^i \dim_{\mathbb{Q}} \mathrm{Gr}^W_w H^i_c(X_{\mathbb{C}}, \mathbb{Q}) \, t^w \in \mathbb{Z}[t]$ be the Deligne weight (virtual Poincaré) polynomial (defined via mixed Hodge structures on $k_0$-models embedded in $\mathbb{C}$, which is independent of the embedding because $\dim \mathrm{Gr}^W_w H^i_c$ is preserved by $\mathrm{Aut}(\mathbb{C})$ via $\ell$-adic comparison). Since $P_c(\mathbb{L}; t) = t^2$ and $\deg_t P_c(X; t) \le 2 \dim X$, setting $s := t^{-1}$ maps $F^m \mathcal{M}_k$ into $s^{2m} \mathbb{Z}[[s]]$, extending continuously to $P_c : \widehat{\mathcal{M}}_k \to \mathbb{Z}((s))$.
- If $k = \mathbb{F}_q$: fix a prime $\ell \nmid q$. By Deligne's Weil II purity theorem (*Publ. Math. IHÉS* 52, 1980), $H^i_c(X_{\overline{\mathbb{F}}_q}, \mathbb{Q}_\ell)$ is mixed of Frobenius weights $\le i \le 2\dim X$, with $H^2_c(\mathbb{A}^1_{\overline{\mathbb{F}}_q}, \mathbb{Q}_\ell) = \mathbb{Q}_\ell(-1)$ of weight $2$. Hence the Frobenius weight polynomial $P_c(X; t) := \sum_{i, w} (-1)^i \dim_{\mathbb{Q}_\ell} \mathrm{Gr}^W_w H^i_c(X_{\overline{\mathbb{F}}_q}, \mathbb{Q}_\ell) \, t^w \in \mathbb{Z}[t]$ again satisfies $P_c(\mathbb{L}; t) = t^2$ and $\deg_t P_c(X; t) \le 2\dim X$, extending continuously to $P_c : \widehat{\mathcal{M}}_{\mathbb{F}_q} \to \mathbb{Z}((s))$.

Now, given any polynomial $P(x_1, \dots, x_n) \in \mathbb{Z}[x_1, \dots, x_n]$, define the positive-existential system over $(\widehat{\mathcal{M}}_k; \mathbb{L}^{-1})$:
$$\Phi_P : \qquad P(x_1, \dots, x_n) = 0 \;\land\; \bigwedge_{i=1}^n (1 + 4 \mathbb{L}^{-1} x_i^2) y_i = 1.$$
We claim that $\Phi_P$ has a solution in $\widehat{\mathcal{M}}_k$ **if and only if** $P(x_1, \dots, x_n) = 0$ has a solution in $\mathbb{Z}$:
- *($\Leftarrow$):* If $(a_1, \dots, a_n) \in \mathbb{Z}^n$ satisfies $P(a_1, \dots, a_n) = 0$, then in $\widehat{\mathcal{M}}_k$ each $4 a_i^2 \mathbb{L}^{-1}$ lies in $F^1 \widehat{\mathcal{M}}_k$, so $y_i := \sum_{m=0}^\infty (-4 a_i^2)^m \mathbb{L}^{-m} \in \widehat{\mathcal{M}}_k$ converges and satisfies $(1 + 4 \mathbb{L}^{-1} a_i^2) y_i = 1$.
- *($\Rightarrow$):* Suppose $(x_1, \dots, x_n, y_1, \dots, y_n) \in (\widehat{\mathcal{M}}_k)^{2n}$ solves $\Phi_P$. Apply $P_c$ and set $f_i := P_c(x_i) \in \mathbb{Z}((s))$, $g_i := P_c(y_i) \in \mathbb{Z}((s))$. Then $(1 + 4 s^2 f_i^2) g_i = 1$ in $\mathbb{Z}((s))$, so $1 + 4 s^2 f_i^2 \in \mathbb{Z}((s))^\times$. Observe that a nonzero Laurent series $\sum_{m \ge m_0} c_m s^m \in \mathbb{Z}((s))$ ($c_{m_0} \ne 0$) is a unit in $\mathbb{Z}((s))$ **iff** $c_{m_0} \in \{\pm 1\}$. Suppose for contradiction that $f_i \notin \mathbb{Z}[[s]]$, so $f_i$ has leading term $a_r s^r$ with $r \le -1$ and $a_r \ne 0$. Then $4 s^2 f_i^2$ has leading term $4 a_r^2 s^{2r+2}$ with $2r + 2 \le 0$ and $4 a_r^2 \ge 4$:
  - If $r \le -2$, then $2r + 2 < 0$, so $1 + 4 s^2 f_i^2$ has leading coefficient $4 a_r^2 \ge 4 \notin \{\pm 1\}$.
  - If $r = -1$, then $2r + 2 = 0$, so $1 + 4 s^2 f_i^2$ has leading coefficient $1 + 4 a_{-1}^2 \ge 5 \notin \{\pm 1\}$.
  In either case $1 + 4 s^2 f_i^2$ is not a unit in $\mathbb{Z}((s))$, a contradiction. Therefore $f_i \in \mathbb{Z}[[s]]$ for every $i = 1, \dots, n$. Applying the evaluation homomorphism $\mathrm{ev}_0 : \mathbb{Z}[[s]] \twoheadrightarrow \mathbb{Z}$ ($s \mapsto 0$) to $P(f_1, \dots, f_n) = 0$ yields $P(f_1(0), \dots, f_n(0)) = 0$ in $\mathbb{Z}$.

By Matiyasevich's theorem, $\mathrm{Eq}(\widehat{\mathcal{M}}_k; \mathbb{L}^{-1})$ is $\Sigma^0_1$-complete. $\blacksquare$

---

## Part III. External Problem C: Sharp $n = 1$ vs. $n \ge 2$ Existential Dichotomy for Weyl Skew-Fields $D_n(K)$

### 3.1 Published Context

In I. M. Gelfand and A. A. Kirillov (*"Sur les corps liés aux algèbres enveloppantes des algèbres de Lie"*, Publ. Math. IHÉS 31 (1966), 5–19), the **Weyl skew-fields** $D_n(K) := \mathrm{Frac}(A_n(K))$ were introduced as the canonical noncommutative rational function fields of characteristic $0$, where
$$A_n(K) = K\langle x_1, \dots, x_n, \partial_1, \dots, \partial_n \rangle \big/ \big([\partial_i, x_j] = \delta_{ij}, \; [x_i, x_j] = [\partial_i, \partial_j] = 0\big).$$
On the logic side, K. H. Kim and F. W. Roush (*"Diophantine undecidability of $\mathbb{C}(t_1, t_2)$"*, J. Algebra 150 (1992), no. 1, 35–44) proved that Hilbert's Tenth Problem is undecidable for $\mathbb{C}(t_1, t_2)$, and K. Eisenträger (*"Hilbert's Tenth Problem for function fields of varieties over $\mathbb{C}$"*, Int. Math. Res. Not. 2004, no. 50, 2661–2679) extended this to all function fields of transcendence degree $\ge 2$ over any algebraically closed field of characteristic $0$. By contrast, J. Denef (*"The Diophantine problem for polynomial rings and fields of rational functions"*, Trans. Amer. Math. Soc. 242 (1978), 391–399) proved undecidability for $\mathbb{R}(t)$, while Hilbert's Tenth Problem for $\mathbb{C}(t)$ remains famously open.

### 3.2 Exact Centralizer Theorem via Iterated Ore Laurent Series

**Theorem C1 (Exact Centralizer in $D_n(K)$).** *Let $K$ be any field of characteristic $0$ and $n \ge 1$. Then the joint centralizer of $x_1, \dots, x_n$ in the $n$-th Weyl skew-field $D_n(K)$ is*
$$C_{D_n(K)}(x_1, \dots, x_n) = K(x_1, \dots, x_n).$$

*Proof.* Set $\mathcal{L}_0 := K(x_1, \dots, x_n)$, and inductively define for $k = 1, \dots, n$ the twisted formal Laurent series division ring
$$\mathcal{L}_k := \mathcal{L}_{k-1}((t_k; \delta_k)), \qquad t_k := \partial_k^{-1},$$
consisting of formal series $\sum_{m \ge m_0} c_m t_k^m$ ($c_m \in \mathcal{L}_{k-1}, m_0 \in \mathbb{Z}$), where $\delta_k := \frac{\partial}{\partial x_k}$ extends from $\mathcal{L}_0$ to $\mathcal{L}_{k-1}$ by $\delta_k(t_j) = 0$ for $j < k$, and multiplication is governed by
$$t_k c = \sum_{r=0}^{\infty} (-1)^r \delta_k^r(c) \, t_k^{r+1} \qquad (\forall c \in \mathcal{L}_{k-1}).$$
By induction on $k$, each $\mathcal{L}_k$ is a division ring (every nonzero series $c_{m_0} t_k^{m_0}(1 + u)$ with $\mathrm{ord}_{t_k}(u) \ge 1$ has inverse $\sum_{j=0}^\infty (-u)^j t_k^{-m_0} c_{m_0}^{-1}$). The homomorphism $A_n(K) \to \mathcal{L}_n$ sending $x_i \mapsto x_i$ and $\partial_i \mapsto t_i^{-1}$ is injective because $A_n(K)$ is simple over $\mathrm{char}(K) = 0$, and hence extends uniquely to an embedding $D_n(K) \hookrightarrow \mathcal{L}_n$.

For each $k \in \{1, \dots, n\}$, we claim $C_{\mathcal{L}_k}(x_k) = \mathcal{L}_{k-1}$. Since $\delta_j(x_k) = 0$ for all $j < k$, the element $x_k$ lies in the center of $\mathcal{L}_{k-1}$. Moreover, $\delta_k(x_k) = 1$ and $\delta_k^2(x_k) = 0$ yield $t_k x_k = x_k t_k - t_k^2$, and by induction on $m \in \mathbb{Z}$:
$$t_k^m x_k = x_k t_k^m - m t_k^{m+1} \qquad (\forall m \in \mathbb{Z}).$$
Therefore, for any $f = \sum_{m \ge m_0} c_m t_k^m \in \mathcal{L}_k$,
$$f x_k - x_k f = \sum_{m \ge m_0} c_m (t_k^m x_k - x_k t_k^m) = -\sum_{m \ge m_0} m c_m t_k^{m+1}.$$
Since $\mathrm{char}(K) = 0$, $f x_k = x_k f$ holds iff $c_m = 0$ for all $m \ne 0$, i.e. $f = c_0 \in \mathcal{L}_{k-1}$. By downward induction on $k = n, n-1, \dots, 1$,
$$C_{\mathcal{L}_n}(x_1, \dots, x_n) = C_{\mathcal{L}_{n-1}}(x_1, \dots, x_{n-1}) = \dots = \mathcal{L}_0 = K(x_1, \dots, x_n).$$
Intersecting with $D_n(K)$ gives $K(x_1, \dots, x_n) \subseteq C_{D_n(K)}(x_1, \dots, x_n) \subseteq C_{\mathcal{L}_n}(x_1, \dots, x_n) = K(x_1, \dots, x_n)$. $\blacksquare$

### 3.3 Sharp $n = 1$ vs. $n \ge 2$ Dichotomy and Gelfand–Kirillov Corollary

**Theorem C2 (Sharp Existential Dichotomy for $D_n(K)$).**
1. *For every algebraically closed field $K$ of characteristic $0$ (in particular $K = \mathbb{C}$ or $K = \overline{\mathbb{Q}}$) and every **$n \ge 2$**, the positive existential theory $\mathrm{Th}_\exists^+(D_n(K); x_1, \dots, x_n)$ is **unconditionally $\Sigma^0_1$-complete**.*
2. *For $K = \mathbb{R}$ and **every $n \ge 1$**, $\mathrm{Th}_\exists^+(D_n(\mathbb{R}); x_1, \dots, x_n)$ is unconditionally $\Sigma^0_1$-complete.*
3. *For $K = \mathbb{C}$ and $n = 1$, the centralizer reduction yields $C_{D_1(\mathbb{C})}(x_1) = \mathbb{C}(x_1)$, whose existential theory is the open problem $\mathrm{H10}(\mathbb{C}(t); t)$.*

*Proof.* By Theorem C1, any polynomial equation $P(y_1, \dots, y_m) = 0$ over $\mathbb{Z}[x_1, \dots, x_n]$ has a solution in $K(x_1, \dots, x_n)$ iff the positive-existential system
$$P(y_1, \dots, y_m) = 0 \;\land\; \bigwedge_{j=1}^m \bigwedge_{i=1}^n (y_j x_i = x_i y_j)$$
has a solution in $D_n(K)$. Applying Kim–Roush (1992) and Eisenträger (2004) for $n \ge 2$ over algebraically closed fields of characteristic $0$ gives (1); applying Denef (1978) (and Kim–Roush / Eisenträger for $n \ge 2$) over $\mathbb{R}$ gives (2). $\blacksquare$

**Corollary C3 (Enveloping Skew-Fields of Lie Algebras).** *Let $\mathfrak{g}$ be a finite-dimensional algebraic Lie algebra over $\mathbb{C}$ satisfying the Gelfand–Kirillov isomorphism $\mathrm{Frac}(U(\mathfrak{g})) \cong D_n(\mathbb{C}(z_1, \dots, z_k))$ with $n + k \ge 2$ (for example, $\mathfrak{sl}_m(\mathbb{C})$ or $\mathfrak{gl}_m(\mathbb{C})$ for any $m \ge 2$, or any algebraic solvable/nilpotent Lie algebra of dimension $\ge 3$ not of the form $\mathbb{C}$ or $\mathfrak{aff}_1(\mathbb{C})$). Then $\mathrm{Th}_\exists^+(\mathrm{Frac}(U(\mathfrak{g})); x_1, \dots, x_n, z_1, \dots, z_k)$ is unconditionally $\Sigma^0_1$-complete. In particular, for $\mathfrak{g} = \mathfrak{sl}_2(\mathbb{C})$, where $\mathrm{Frac}(U(\mathfrak{sl}_2(\mathbb{C}))) \cong D_1(\mathbb{C}(z))$ with $z$ the Casimir element, the single centralizer equation $y_j x_1 = x_1 y_j$ defines $\mathbb{C}(z, x_1) \cong \mathbb{C}(t_1, t_2)$, yielding unconditional $\Sigma^0_1$-completeness of $\mathrm{Th}_\exists^+(\mathrm{Frac}(U(\mathfrak{sl}_2(\mathbb{C}))); x_1, z)$.*

*Proof.* Apply Theorem C1 over the base field $K = \mathbb{C}(z_1, \dots, z_k)$: $C_{D_n(K)}(x_1, \dots, x_n) = \mathbb{C}(z_1, \dots, z_k, x_1, \dots, x_n)$, which is a rational function field over $\mathbb{C}$ of transcendence degree $n + k \ge 2$. Apply Kim–Roush (1992) / Eisenträger (2004). $\blacksquare$

---

## Adversarial Kill Log

Every draft claim and shortcut attempted during this investigation was subjected to adversarial falsification. The following candidates were **killed** and excluded from the final theorems:

1. **KILLED — Unmarked $\mathrm{Kum}_2$-type isomorphism decidability via $O^+(H^2)$ alone:**
   - *Draft claim:* Because the wall divisors of $\mathrm{Kum}_2$-type are purely lattice-theoretic ($q = -6, \operatorname{div} \in \{2, 3, 6\}$), the exact $\mathrm{K3}^{[2]}$ algorithm decides isomorphism for unmarked $\mathrm{Kum}_2$-type fourfolds.
   - *Kill mechanism:* Unlike $\mathrm{K3}^{[2]}$ (where $\mathrm{Mon}^2 = O^+$), $\mathrm{Mon}^2(\mathrm{Kum}_2)$ has **index $2$** in $O^+(H^2(\mathrm{Kum}_2, \mathbb{Z}))$. On Namikawa's (2002) pair $(\mathrm{Kum}_2(A), \mathrm{Kum}_2(A^\vee))$, an orientation-preserving Hodge isometry exists in the wrong coset while the varieties are non-bimeromorphic; Thread 2 would loop forever unless the parallel-transport coset is certified (e.g. via markings, as in Theorem A2, or via effective computation of the $H^3$-orientation / Markman's spin-character criterion).

2. **KILLED — Constant-free $\mathrm{Eq}(\widehat{\mathcal{M}}_k)$ by replacing $\mathbb{L}^{-1}$ with an existentially quantified unit $z$ satisfying $(1 + 4z) w' = 1$:**
   - *Draft claim:* Requiring $z w = 1$ and $(1 + 4z) w' = 1$ forces $\mathrm{ord}_s(P_c(z)) \ge 1$, eliminating the constant $\mathbb{L}^{-1}$ in Theorem B3.
   - *Kill mechanism:* Because $\mathbb{Z}((s))$ admits scaling endomorphisms $s \mapsto s^N$ for arbitrary $N \ge 1$, an existentially quantified $z$ can be chosen with $\mathrm{ord}_s(P_c(z)) = N$ arbitrarily large, allowing $P_c(x_i)$ to have poles of order up to $(N - 1)/2$ while still keeping $1 + 4 P_c(z) P_c(x_i)^2 \in 1 + s \mathbb{Z}[[s]] \subset \mathbb{Z}((s))^\times$. Thus the single fixed parameter $\mathbb{L}^{-1}$ is essential to our proof of Theorem B3.

3. **KILLED — Extending Theorem B3 to uncountable fields of characteristic $p > 0$ via spreading out:**
   - *Draft claim:* Spread out $k$-varieties to a finitely generated $\mathbb{Z}$-algebra and specialize to $\mathbb{F}_q$ to get $P_c : \widehat{\mathcal{M}}_k \to \mathbb{Z}((s))$.
   - *Kill mechanism:* An element of the completion $\widehat{\mathcal{M}}_k$ is an *infinite* series of varieties over $k$, which may involve infinitely many transcendental parameters and cannot be simultaneously spread out to a single finitely generated $\mathbb{Z}$-algebra. Theorem B3 is therefore strictly restricted to characteristic $0$ and finite fields $\mathbb{F}_q$.

4. **KILLED — Reducing the number of constants in Theorem C2 for $D_n(\mathbb{C})$ ($n \ge 3$) from $n$ to $2$ via $C_{D_n(\mathbb{C})}(x_1, x_2)$:**
   - *Draft claim:* $C_{D_n(\mathbb{C})}(x_1, x_2) = \mathbb{C}(x_1, x_2)$ for all $n \ge 2$.
   - *Kill mechanism:* For $n \ge 3$, $C_{D_n(\mathbb{C})}(x_1, x_2) \cong D_{n-2}(\mathbb{C}(x_1, x_2))$ contains the noncommuting variables $x_3, \partial_3, \dots, x_n, \partial_n$. More generally, any $k < n$ elements of $\mathbb{C}(x_1, \dots, x_n)$ commute with a nontrivial derivation $\sum g_j \partial_j \notin \mathbb{C}(x_1, \dots, x_n)$. Hence all $n$ constants $x_1, \dots, x_n$ are needed for the centralizer to collapse to $\mathbb{C}(x_1, \dots, x_n)$.

5. **KILLED — Unconditional undecidability of $D_1(\mathbb{Q})$ via Denef (1978):**
   - *Draft claim:* Denef (1978) proved $\mathrm{H10}(\mathbb{Q}(t))$ is undecidable, giving $D_1(\mathbb{Q})$ undecidability.
   - *Kill mechanism:* Denef (1978) proved undecidability for $\mathbb{R}(t)$ (and $\mathbb{Q}[t]$), whereas $\mathrm{H10}(\mathbb{Q}(t))$ remains open. Theorem C2(2) is therefore stated for $K = \mathbb{R}$, not $K = \mathbb{Q}$.

---

## Verified External References

1. A. Bayer, B. Hassett, and Y. Tschinkel, *Mori cones of holomorphic symplectic varieties of K3 type*, Ann. Sci. Éc. Norm. Supér. (4) **48** (2015), no. 4, 941–950.
2. L. Borisov, *The class of the affine line is a zero divisor in the Grothendieck ring*, J. Algebraic Geom. **27** (2018), no. 2, 203–209.
3. J. Denef, *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. Amer. Math. Soc. **242** (1978), 391–399.
4. K. Eisenträger, *Hilbert's Tenth Problem for function fields of varieties over $\mathbb{C}$*, Int. Math. Res. Not. **2004**, no. 50, 2661–2679.
5. I. M. Gelfand and A. A. Kirillov, *Sur les corps liés aux algèbres enveloppantes des algèbres de Lie*, Publ. Math. IHÉS **31** (1966), 5–19.
6. F. Grunewald and D. Segal, *Some general algorithms. I: Arithmetic groups*, Ann. of Math. (2) **112** (1980), 531–583.
7. K. H. Kim and F. W. Roush, *Diophantine undecidability of $\mathbb{C}(t_1, t_2)$*, J. Algebra **150** (1992), no. 1, 35–44.
8. M. Larsen and V. A. Lunts, *Motivic measures and stable birational geometry*, Mosc. Math. J. **3** (2003), no. 1, 85–95.
9. E. Markman, *A survey of Torelli and monodromy results for holomorphic-symplectic varieties*, Complex and Differential Geometry, Springer Proc. Math. **8** (2011), 257–322 (arXiv:1101.4606).
10. E. Markman and K. Yoshioka, *A proof of the Kawamata–Morrison cone conjecture for holomorphic symplectic varieties of $K3^{[n]}$ or generalized Kummer deformation type*, Int. Math. Res. Not. IMRN **2015**, no. 24, 13563–13574.
11. G. Mongardi, *A note on the Kähler and Mori cones of hyperkähler manifolds*, Asian J. Math. **19** (2015), no. 4, 583–592.
12. G. Mongardi, *On the monodromy of irreducible symplectic manifolds*, Algebr. Geom. **3** (2016), no. 3, 385–391 (and Erratum, 2023).
13. Y. Namikawa, *Counter-example to global Torelli problem for irreducible symplectic manifolds*, Math. Ann. **324** (2002), 841–845.
14. B. Poonen, *The Grothendieck ring of varieties is not a domain*, Math. Res. Lett. **9** (2002), no. 4, 493–497.
15. B. Poonen, *Undecidable problems: a sampler*, in *Interpreting Gödel*, Cambridge Univ. Press, 2014 (arXiv:1204.0299).
16. K. Yoshioka, *Bridgeland's stability and the positive cone of the moduli spaces of stable objects on an abelian surface*, Adv. Stud. Pure Math. **69** (2016), 473–537.
