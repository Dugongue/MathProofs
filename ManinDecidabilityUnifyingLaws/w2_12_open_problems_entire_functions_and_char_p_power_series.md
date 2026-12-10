# Breakthroughs on Open Problems 3 and 8: Positive-Characteristic Formal Power Series, Finite-Order Colimit Collapse, and Higher-Dimensional Entire Decidability

## Abstract

We establish unconditional results and sharp structural obstructions on two central open problems in the existential decidability of analytic and positive-characteristic function rings:

1. **Unconditional Resolution of Positive-Existential $\mathrm{HT}(\mathbb{F}_q[[t_1,\dots,t_r]]; t_1,\dots,t_r)$ (Open Problem 8a).** We prove that for every finite field $\mathbb{F}_q$ and every $r \ge 1$, Hilbert's Tenth Problem (positive-existential solvability of polynomial systems) over $\mathbb{F}_q[[t_1,\dots,t_r]]$ with constants $t_1,\dots,t_r$ is **unconditionally decidable**—requiring no resolution of singularities in positive characteristic. The proof combines profinite compactness ($\Pi^0_1$ via Kőnig's lemma) with Artin's Approximation Theorem in arbitrary characteristic and the local structure of étale algebras ($\Sigma^0_1$). As immediate corollaries, we obtain an **unconditionally computable Strong Artin Approximation modulus** $N_{\mathbb{F}_q}(r,m,d,D)$, an unconditional topological separation between positive-existential $\mathrm{HT}(\mathbb{F}_p[[t]]; t)$ (decidable, all Diophantine sets $t$-adically closed) and full existential $\mathrm{Th}_\exists(\mathbb{F}_p[[t]]; t) \equiv_m \mathrm{HT}(\mathbb{F}_p((t)); t)$ (unconditionally $\Sigma^0_1$, $\Pi^0_1$ conditional on resolution of singularities), and the same unconditional decidability for mixed-characteristic rings $\mathcal{O}_K[[t_1,\dots,t_r]]$ over $p$-adic integers.
2. **Uniform Valuation Reduction for Parameter-Free $\mathrm{HT}(\mathbb{F}_p(t))$ (Open Problem 8b).** Using Daans's parameter-free Frobenius-orbit formula $\psi_0$, we give a 5-line unconditional reduction from $(\mathbb{N}; 0, 1, +, |_p)$ to parameter-free $\mathrm{HT}(\mathbb{F}_p(t))$ from any parameter-free existential family defining a discrete valuation ring and a uniformizer, and isolate the exact obstructions (squares and $p$-th powers) to naive parameter elimination in Pheidas's 1991 construction.
3. **$\Sigma^1_1 \to \Sigma^0_2$ Colimit Collapse for Finite-Order Entire Functions $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n)$ (Open Problem 3a).** Although plain-language $\mathrm{HT}(\mathcal{H}^\rho(\mathbb{C}^2); z_1, z_2)$ is $\Sigma^1_1$-complete for every integer $\rho \ge 1$, we prove unconditionally that the directed union $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n) = \bigcup_{\rho \ge 1} \mathcal{H}^\rho(\mathbb{C}^n)$ drops to **$\Sigma^0_2$** for every $n \ge 1$ (and is $\Sigma^0_2$-complete with named $e^{2\pi i z_1}, e^{2\pi i z_2}$), via Cauchy estimates, Tychonoff compactness of Taylor-coefficient boxes, and Tarski–Seidenberg quantifier elimination. This pinpoints the non-$\sigma$-compactness of the Fréchet–Montel space $\mathcal{O}(\mathbb{C}^2)$ as the precise functional-analytic barrier behind its $\Sigma^1_1$ upper bound.
4. **Unconditional Decidability for $\mathrm{HT}(\mathcal{O}(\mathbb{C}); z)$ and $\mathrm{HT}(\mathcal{O}(\mathbb{C}^n); z)$ in Arbitrary Fibre Dimension $\dfib \ge 2$ (Open Problem 3b).** Beyond the known $\dfib \le 1$ boundary, we prove unconditional decidability in **arbitrary** generic fibre dimension $\dfib \ge 2$ for two broad non-isotrivial classes: (i) **moving hyperplane-complement systems** over $\mathcal{O}(\mathbb{C})$ (via Borel's theorem with polynomial coefficients, saturated subtorus decomposition, and Hermite jet interpolation at the determinant locus $\Delta(z) = 0$), and (ii) **generalized non-isotrivial Fermat hypersurfaces** $\sum_{i=1}^m a_i(z) y_i^d = b(z)$ with $d > m(m-1)$ over $\mathcal{O}(\mathbb{C}^n)$ for **all** $n \ge 1$ (via the Cartan–Stoll Second Main Theorem and a generalized multi-variable Wronskian degree bound).

---

## 1. Open Problem 8(a): Unconditional Decidability of $\mathrm{HT}(\mathbb{F}_q[[t_1,\dots,t_r]]; t_1,\dots,t_r)$

### 1.1 Main Theorem and Proof

Let $\mathbb{F}_q$ be a finite field of characteristic $p > 0$, let $r \ge 1$, and write $t = (t_1, \dots, t_r)$ and $\mathfrak{m} = (t_1, \dots, t_r) \subset \mathbb{F}_q[t]$. Denote by $\mathbb{F}_q[t]^h$ the Henselization of the local ring $\mathbb{F}_q[t]_{\mathfrak{m}}$, and by $\mathbb{F}_q[[t]]$ its $\mathfrak{m}$-adic completion. By $\mathrm{HT}(R; t)$ we mean the positive-existential solvability problem: given a finite system of polynomial equations
$$P_1(t, y_1, \dots, y_m) = \dots = P_J(t, y_1, \dots, y_m) = 0, \qquad P_j \in \mathbb{F}_q[t][y_1, \dots, y_m],$$
decide whether there exists $y \in R^m$ satisfying all $P_j(t, y) = 0$.

**Theorem 1.1 (UNCONDITIONAL — Decidability of $\mathrm{HT}(\mathbb{F}_q[[t_1,\dots,t_r]]; t_1,\dots,t_r)$).**
*For every finite field $\mathbb{F}_q$ and every integer $r \ge 1$, the problems $\mathrm{HT}(\mathbb{F}_q[[t_1,\dots,t_r]]; t_1,\dots,t_r)$ and $\mathrm{HT}(\mathbb{F}_q[t_1,\dots,t_r]^h; t_1,\dots,t_r)$ coincide as sets and are unconditionally decidable.*

*Proof.* We establish both $\Pi^0_1$ (co-c.e.) and $\Sigma^0_1$ (c.e.) membership and conclude by Post's theorem ($\Sigma^0_1 \cap \Pi^0_1 = \Delta^0_1$).

**Step 1 ($\Pi^0_1$ via profinite compactness).**
Since $\mathbb{F}_q$ is finite, each quotient ring $R_N := \mathbb{F}_q[t]/\mathfrak{m}^N$ is finite (of cardinality $q^{\binom{N-1+r}{r}}$), and $\mathbb{F}_q[[t]] = \varprojlim_N R_N$ is compact Hausdorff in the $\mathfrak{m}$-adic topology. For each $N \ge 1$, let
$$S_N := \{y \in R_N^m : P_j(t, y) \equiv 0 \pmod{\mathfrak{m}^N} \text{ for all } 1 \le j \le J\}.$$
The natural truncation maps $\pi_N : S_{N+1} \to S_N$ form an inverse system of finite sets. By Kőnig's lemma (compactness of the profinite inverse limit), $\varprojlim_N S_N \neq \emptyset$ if and only if $S_N \neq \emptyset$ for every $N \ge 1$. Since an element of $\varprojlim_N S_N$ is precisely a solution $\hat{y} \in \mathbb{F}_q[[t]]^m$ of $P_1 = \dots = P_J = 0$, we have:
$$\exists \hat{y} \in \mathbb{F}_q[[t]]^m\, (P(t, \hat{y}) = 0) \iff \forall N \ge 1,\, S_N \neq \emptyset.$$
For each $N \ge 1$, testing whether $S_N = \emptyset$ is a finite decidable search over $R_N^m$. Thus $\mathrm{HT}(\mathbb{F}_q[[t]]; t) \in \Pi^0_1$.

**Step 2 (Equality with $\mathrm{HT}(\mathbb{F}_q[t]^h; t)$ via Artin Approximation).**
By Artin's Approximation Theorem (Artin 1969, Theorem 1.10, which holds over every field of arbitrary characteristic, including $\mathbb{F}_q$), a finite system of polynomial equations $P(t, y) = 0$ over $\mathbb{F}_q[t]$ has a solution in $\mathbb{F}_q[[t]]^m$ if and only if it has a solution in $(\mathbb{F}_q[t]^h)^m$. (For $r = 1$, this also follows directly from Néron's $p$-desingularization (1964), since $\mathbb{F}_q[t]^h \to \mathbb{F}_q[[t]]$ is a regular morphism of DVRs because $\mathbb{F}_q$ is perfect and $\mathbb{F}_q[t]$ is excellent.)

**Step 3 ($\Sigma^0_1$ via the local structure of étale algebras).**
By definition, $\mathbb{F}_q[t]^h = \varinjlim_{(B, \mathfrak{q})} B$ is the filtered colimit of étale $\mathbb{F}_q[t]$-algebras $B$ equipped with a maximal ideal $\mathfrak{q}$ lying over $\mathfrak{m}$ with residue field $\kappa(\mathfrak{q}) = \mathbb{F}_q$. By the Local Structure Theorem for Étale Morphisms (Stacks Project, Tag 00UE), any finite tuple $y = (y_1, \dots, y_m) \in (\mathbb{F}_q[t]^h)^m$ lies in a standard étale localization
$$B_0 = \left(\mathbb{F}_q[t][X] / (Q(t, X))\right)_{S(t, X)}$$
mapped into $\mathbb{F}_q[t]^h$ via $X \mapsto \alpha$, where:
1. $Q(t, X) \in \mathbb{F}_q[t][X]$ is monic in $X$;
2. $c_0 \in \mathbb{F}_q$ satisfies $Q(0, c_0) = 0$ and $\frac{\partial Q}{\partial X}(0, c_0) \neq 0$, so by Hensel's lemma $Q(t, X) = 0$ has a unique root $\alpha \in \mathbb{F}_q[t]^h$ with $\alpha(0) = c_0$;
3. $S(t, X) \in \mathbb{F}_q[t][X]$ satisfies $S(0, c_0) \neq 0$, so $S(t, \alpha) \in (\mathbb{F}_q[t]^h)^\times$;
4. $y_i = R_i(t, \alpha) / S(t, \alpha)$ for polynomials $R_1, \dots, R_m \in \mathbb{F}_q[t][X]$.

Conversely, every tuple $(Q, c_0, S, R_1, \dots, R_m)$ satisfying (1)–(3) defines a well-defined tuple $y \in (\mathbb{F}_q[t]^h)^m$.

To decide whether a given tuple $(Q, c_0, S, R_1, \dots, R_m)$ yields a solution of $P_1 = \dots = P_J = 0$ in $\mathbb{F}_q[t]^h$:
- Factor $Q(t, X)$ into monic irreducibles in the UFD $\mathbb{F}_q[t][X]$ (computable over any finite field $\mathbb{F}_q$). Since $Q(0, c_0) = 0$ and $Q_X(0, c_0) \neq 0$, exactly one monic irreducible factor $Q_0(t, X)$ satisfies $Q_0(0, c_0) = 0$.
- By Gauss's lemma, $Q_0(t, X)$ is irreducible in $\mathbb{F}_q(t)[X]$. Since $\mathbb{F}_q[t] \hookrightarrow \mathbb{F}_q[t]^h$ is an injection of integral domains and $Q_0(t, \alpha) = 0$, $Q_0(t, X)$ is the minimal polynomial of $\alpha$ over $\mathbb{F}_q(t)$.
- Clear denominators by setting $\widetilde{P}_j(t, X) := S(t, X)^{D_j} P_j(t, R_1/S, \dots, R_m/S) \in \mathbb{F}_q[t][X]$ where $D_j = \deg_y P_j$. Since $S(t, \alpha) \neq 0$ in the integral domain $\mathbb{F}_q[t]^h$,
  $$P_j(t, y) = 0 \text{ in } \mathbb{F}_q[t]^h \iff \widetilde{P}_j(t, \alpha) = 0 \iff Q_0(t, X) \mid \widetilde{P}_j(t, X) \text{ in } \mathbb{F}_q[t][X].$$

Divisibility by the monic polynomial $Q_0(t, X)$ in $\mathbb{F}_q[t][X]$ is computable by Euclidean division. Enumerating all tuples $(Q, c_0, S, R_1, \dots, R_m)$ yields a sound and complete $\Sigma^0_1$ semi-decision procedure for $\mathrm{HT}(\mathbb{F}_q[t]^h; t) = \mathrm{HT}(\mathbb{F}_q[[t]]; t)$.

Running the $\Sigma^0_1$ and $\Pi^0_1$ semi-decision procedures in parallel decides $\mathrm{HT}(\mathbb{F}_q[[t]]; t)$ unconditionally. $\square$

---

### 1.2 Corollaries: Effective Strong Artin Approximation, Topological Separation, and Mixed-Characteristic / Perfect-Closure Extensions

**Corollary 1.2 (UNCONDITIONAL — Computable Strong Artin Approximation over Finite Fields).**
*For every finite field $\mathbb{F}_q$ and integers $r, m, d, D \ge 1$, the Strong Artin Approximation modulus $N_{\mathbb{F}_q}(r, m, d, D)$—defined as the least $N \ge 1$ such that every polynomial system over $\mathbb{F}_q[t_1,\dots,t_r]$ in $m$ unknowns of $y$-degree $\le d$ and $t$-degree $\le D$ solvable modulo $\mathfrak{m}^N$ is solvable in $\mathbb{F}_q[[t_1,\dots,t_r]]$—is an unconditionally computable function of $(q, r, m, d, D)$.*

*Proof.* The $\mathbb{F}_q$-vector space $V_{q,r,m,d,D}$ of polynomials in $\mathbb{F}_q[t_1,\dots,t_r, y_1,\dots,y_m]$ of $t$-degree $\le D$ and $y$-degree $\le d$ is finite. Hence there are only finitely many polynomial systems $\mathcal{S} \subseteq V_{q,r,m,d,D}$. For each $\mathcal{S}$, run the decision procedure of Theorem 1.1: if $\mathcal{S}$ is solvable in $\mathbb{F}_q[[t]]$, set $N(\mathcal{S}) = 1$; if not, Step 1 finds the least $N(\mathcal{S}) \ge 1$ with no solution modulo $\mathfrak{m}^{N(\mathcal{S})}$. Then $N_{\mathbb{F}_q}(r,m,d,D) = \max_{\mathcal{S}} N(\mathcal{S})$ is computed in finite time. $\square$

**Corollary 1.3 (UNCONDITIONAL — Topological Separation of $\mathrm{HT}(\mathbb{F}_p[[t]]; t)$ from $\mathrm{Th}_\exists(\mathbb{F}_p[[t]]; t) \equiv_m \mathrm{HT}(\mathbb{F}_p((t)); t)$).**
1. *Every positive-existential (Diophantine) subset of $(\mathbb{F}_q[[t]]^n; t)$ is $\mathfrak{m}$-adically closed.*
2. *In particular, $\mathbb{F}_q[[t]] \setminus \{0\}$ is **not** positive-existentially definable in $(\mathbb{F}_q[[t]]; t)$.*
3. *While $\mathrm{HT}(\mathbb{F}_p[[t]]; t)$ is unconditionally decidable (Theorem 1.1), the full existential theory $\mathrm{Th}_\exists(\mathbb{F}_p[[t]]; t)$ (allowing inequations $Q(t, y) \neq 0$, which is many-one equivalent to $\mathrm{HT}(\mathbb{F}_p((t)); t)$ via Anscombe–Koenigsmann 2014) is unconditionally $\Sigma^0_1$ (by Artin Approximation preserving $Q(t, y) \not\equiv 0 \pmod{t^c}$), while its $\Pi^0_1$ half fails compactness because $Q \neq 0$ is open rather than closed.*

*Proof.* For (1), the zero set $Z(P) \subseteq \mathbb{F}_q[[t]]^{n+m}$ of a polynomial system is closed in a compact Hausdorff space, hence compact; its projection to $\mathbb{F}_q[[t]]^n$ is continuous into a Hausdorff space, hence closed. For (2), $0 = \lim_{k \to \infty} t_1^k$ lies in the closure of $\mathbb{F}_q[[t]] \setminus \{0\}$. For (3), if $P(t, \hat{y}) = 0$ and $Q(t, \hat{y}) \neq 0$ in $\mathbb{F}_p[[t]]$, pick $c \ge 1$ with $Q(t, \hat{y}) \not\equiv 0 \pmod{t^c}$; Artin Approximation gives $y \in \mathbb{F}_p[t]^h$ with $P(t, y) = 0$ and $y \equiv \hat{y} \pmod{t^c}$, whence $Q(t, y) \neq 0$, and testing $Q_0 \nmid \widetilde{Q}$ is computable, yielding $\Sigma^0_1$. $\square$

*Remark 1.4 (Resolution of a Literature Conflation).* This explains precisely why Denef–Schoutens (2003) required resolution of singularities in positive characteristic: their theorem addresses the full existential theory $\mathrm{Th}_\exists(\mathbb{F}_p[[t]]; t)$ with inequations (equivalently $\mathrm{HT}(\mathbb{F}_p((t)); t)$), where profinite compactness cannot refute solutions. For positive-existential $\mathrm{HT}(\mathbb{F}_p[[t]]; t)$ without inequations, resolution of singularities is unnecessary. Similarly, over an infinite residue field such as $\kappa = \mathbb{F}_q(s)$ or $\mathbb{Q}$, $\kappa[t]/(t^N)$ is infinite so compactness fails, which is consistent with $\mathrm{HT}(\mathbb{F}_q(s)[[t]]; s, t)$ being undecidable (via $t \mapsto 0$) and $\mathrm{HT}(\mathbb{Q}[[t]]; t) \equiv_m \mathrm{HT}(\mathbb{Q})$.

**Corollary 1.5 (UNCONDITIONAL — Mixed-Characteristic Power Series and Uncompleted Perfection).**
1. *Let $\mathcal{O}_K$ be the ring of integers of any finite extension $K/\mathbb{Q}_p$, and let $r \ge 0$. Then $\mathrm{HT}(\mathcal{O}_K[[t_1,\dots,t_r]]; t_1,\dots,t_r)$ is unconditionally decidable.*
2. *The positive-existential problem $\mathrm{HT}(\mathbb{F}_p[[t]]^{\mathrm{perf}}; t)$ over the uncompleted perfection $\mathbb{F}_p[[t]]^{\mathrm{perf}} = \bigcup_{k \ge 0} \mathbb{F}_p[[t^{1/p^k}]]$ is unconditionally $\Sigma^0_1$.*

*Proof.* (1) $\mathcal{O}_K[[t_1,\dots,t_r]]$ is profinite (compact inverse limit of finite rings $\mathcal{O}_K[t]/(\pi_K, t)^N$), giving $\Pi^0_1$, and Popescu's General Néron Desingularization (1986) gives Artin Approximation from the Henselization of $\mathcal{O}_{K_0}[t]$ (for a number field $K_0$ dense in $K$), giving $\Sigma^0_1$ by the same standard étale enumeration.
(2) Any finite tuple $y \in (\mathbb{F}_p[[t]]^{\mathrm{perf}})^m$ lies in $\mathbb{F}_p[[t^{1/p^k}]]^m$ for some $k \ge 0$. Applying the $k$-th power of Frobenius $F^k : x \mapsto x^{p^k}$, which is an isomorphism $\mathbb{F}_p[[t^{1/p^k}]] \xrightarrow{\sim} \mathbb{F}_p[[t]]$ fixing $\mathbb{F}_p$ and sending $t \mapsto t^{p^k}$, yields:
$$P(t, y) = 0 \text{ solvable in } \mathbb{F}_p[[t]]^{\mathrm{perf}} \iff \exists k \ge 0,\, P(t^{p^k}, z) = 0 \text{ solvable in } \mathbb{F}_p[[t]].$$
By Theorem 1.1, the inner predicate is decidable uniformly in $k$, so the problem is $\Sigma^0_1$. $\square$

---

## 2. Open Problem 8(b): Parameter-Free $\mathrm{HT}(\mathbb{F}_p(t))$ and Uniform Valuation Reduction

We record an unconditional structural reduction for parameter-free $\mathrm{HT}(\mathbb{F}_p(t))$ ($p$ odd) that isolates the exact algebraic obstacle behind parameter elimination. (We note that in recent work, Fehm (2026) has announced an unconditional proof of undecidability of parameter-free $\mathrm{HT}(\mathbb{F}_q(t))$ by uniformly defining the polynomial ring $\mathbb{F}_q[u]$.)

**Theorem 2.1 (UNCONDITIONAL — Uniform Valuation-to-Undecidability Reduction for Parameter-Free $\mathrm{HT}(\mathbb{F}_p(t))$).**
*Let $p$ be an odd prime. Suppose there exist parameter-free existential $\mathcal{L}_{\mathrm{ring}}$-formulas $\Theta(\vec{a})$, $\Phi(x; \vec{a})$, and $\Psi(\pi; \vec{a})$ such that:*
1. $\mathbb{F}_p(t) \models \exists \vec{a}\, \Theta(\vec{a})$, *and*
2. *for every tuple $\vec{a}$ satisfying $\Theta(\vec{a})$, $\Phi(\cdot; \vec{a})$ defines a non-trivial discrete valuation ring $\mathcal{O}_v \subsetneq \mathbb{F}_p(t)$ and $\Psi(\cdot; \vec{a})$ defines a non-empty set of **uniformizers** of $v$ (i.e. $v(\pi) = 1$).*

*Then $(\mathbb{N}; 0, 1, +, |_p)$ is positive-existentially interpretable in $\mathbb{F}_p(t)$ without parameters, and hence parameter-free $\mathrm{HT}(\mathbb{F}_p(t))$ is undecidable.*

*Proof.* Let $\psi_0(x, y)$ be Daans's (2025) parameter-free positive-existential Frobenius-orbit formula for genus-$0$ function fields in characteristic $p > 2$: for $f, h \in \mathbb{F}_p(t) \setminus \mathbb{F}_p$, $\mathbb{F}_p(t) \models \psi_0(f, h)$ if and only if $f = h^{p^s}$ or $h = f^{p^s}$ for some $s \in \mathbb{N}$.

Given an existential sentence $\exists n_1, \dots, n_r\, \varphi(n_1, \dots, n_r)$ in the language $\{0, 1, +, |_p\}$ (where $a |_p b \iff \exists s \in \mathbb{N},\, b = p^s a$), translate it into a parameter-free existential sentence over $\mathbb{F}_p(t)$ as follows:
- Existentially quantify $\vec{a}$ satisfying $\Theta(\vec{a})$ and $\pi$ satisfying $\Psi(\pi; \vec{a})$ (so $\mathcal{O}_v = \Phi(\cdot; \vec{a})$ and $v(\pi) = 1$).
- Represent each $n_i \in \mathbb{N}$ by an element $x_i \in \mathcal{O}_v \setminus \{0\}$ via $n_i = v(x_i)$ (using $x_i \neq 0 \iff \exists z_i,\, x_i z_i = 1$).
- Translate $0$ by $1$ ($v(1) = 0$), $1$ by $\pi$ ($v(\pi) = 1$), and $n_i + n_j = n_k$ by $v(x_i x_j) = v(x_k)$, i.e.,
  $$\Phi(x_i x_j / x_k; \vec{a}) \wedge \Phi(x_k / (x_i x_j); \vec{a}).$$
- Translate $n_i |_p n_j$ (for $n_i, n_j > 0$, handled by splitting off the $n_i = 0$ case) by:
  $$\exists x', y' \in \mathbb{F}_p(t)^\times\, \bigl(v(x') = v(x_i) \wedge v(y') = v(x_j) \wedge v(y'/x') \ge 0 \wedge \psi_0(y', x')\bigr).$$

*Soundness:* For any choice of $\vec{a}, \pi$ satisfying $\Theta \wedge \Psi$, $v$ is a discrete valuation with $v(\pi) = 1$, so $v(\mathcal{O}_v \setminus \{0\}) = \mathbb{N}$ with $1 \leftrightarrow v(\pi) = 1$. If $v(x') = v(x_i) > 0$ and $v(y') = v(x_j) > 0$, neither $x'$ nor $y'$ lies in $\mathbb{F}_p$; hence $\psi_0(y', x')$ forces $y' = (x')^{p^s}$ or $x' = (y')^{p^s}$ ($s \ge 0$), and $v(y') \ge v(x') > 0$ forces $y' = (x')^{p^s}$, so $v(x_j) = p^s v(x_i)$.
*Completeness:* Fix any $\vec{a}, \pi$ satisfying $\Theta \wedge \Psi$. Given $n_1, \dots, n_r \in \mathbb{N}$, set $x_i = \pi^{n_i} \in \mathcal{O}_v \setminus \{0\}$. Whenever $n_j = p^s n_i > 0$, taking $x' = x_i$ and $y' = x_i^{p^s}$ witnesses $n_i |_p n_j$.

By Pheidas (1987), $\mathrm{Th}_\exists(\mathbb{N}; 0, 1, +, |_p)$ is undecidable; hence parameter-free $\mathrm{HT}(\mathbb{F}_p(t))$ is undecidable. $\square$

*Remark 2.2 (Why Naive Parameter Elimination in Pheidas 1991 Fails).* Replacing the constant $t$ in Pheidas (1991) by an existentially quantified non-constant $u \in \mathbb{F}_p(t) \setminus \mathbb{F}_p$ (defined existentially by $\exists w,\, w(u^p - u) = 1$) fails for two independent reasons:
1. **Square collapse:** If $u = v^2$ is a square ($p$ odd), the quadratic-form norm equations using $\sqrt{u}$ split trivially and fail to define a valuation ring.
2. **Inseparable inflation ($v(u) > 1$):** Even if a valuation ring $\mathcal{O}_v$ is defined uniformly, if $u = v^{p^k}$ or $\deg(u) > 1$ gives $v(u) = d > 1$, then interpreting $1 \in \mathbb{N}$ by $v(u) = d$ embeds $\mathbb{N}$ into $(1/d)\mathbb{N}$ inside the valuation semigroup, making false sentences such as $\exists x\, (x + x = 1)$ satisfiable when $2 \mid d$.

---

## 3. Open Problem 3(a): $\Sigma^1_1 \to \Sigma^0_2$ Colimit Collapse for Finite-Order Entire Functions

Recall from [PlainLanguageSufficesUnderOrderBounds](../PlainLanguageSufficesUnderOrderBounds/Proof.md) (Theorem 3.1) that for every integer $\rho \ge 1$, the plain-language Hilbert's Tenth Problem $\mathrm{HT}(\mathcal{H}^\rho(\mathbb{C}^2); z_1, z_2)$ over entire functions of order $\le \rho$ (without type bound) is **$\Sigma^1_1$-complete**. By contrast, the ring of all **finite-order** entire functions on $\mathbb{C}^n$,
$$\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n) := \bigcup_{\rho = 1}^\infty \mathcal{H}^\rho(\mathbb{C}^n) = \bigcup_{\rho = 1}^\infty \mathcal{E}_\rho(\mathbb{C}^n),$$
exhibits a dramatic complexity collapse under the directed union $\rho \to \infty$.

**Theorem 3.1 (UNCONDITIONAL — $\Sigma^1_1 \to \Sigma^0_2$ Colimit Collapse for $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n)$).**
1. *For every $n \ge 1$, $\mathrm{HT}(\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n); z_1, \dots, z_n) \in \Sigma^0_2$.*
2. *With named exponentials $e^{2\pi i z_1}, e^{2\pi i z_2}$, $\mathrm{HT}(\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^2); z_1, z_2, e^{2\pi i z_1}, e^{2\pi i z_2})$ is **$\Sigma^0_2$-complete**.*

*Proof.* (1) An entire tuple $F = (F_1, \dots, F_m) \in \mathcal{O}(\mathbb{C}^n)^m$ lies in $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n)^m$ if and only if there exist integers $\rho \ge 1$ and $C \ge 1$ such that
$$|F_i(z)| \le C \exp\bigl(\|z\|^\rho\bigr) \qquad \forall z \in \mathbb{C}^n,\; 1 \le i \le m.$$
(Every function of finite order $\rho_0 < \infty$ satisfies this bound for $\rho = \lfloor \rho_0 \rfloor + 1$ and some $C \ge 1$.)

Write the Taylor expansion $F_i(z) = \sum_{\alpha \in \mathbb{N}^n} c_{i, \alpha} z^\alpha$. On the polydisc $\{z \in \mathbb{C}^n : |z_k| \le R \text{ for all } k\}$, we have $\|z\| \le \sqrt{n}\, R$. By Cauchy's inequalities, any $F$ satisfying the bound above obeys
$$|c_{i, \alpha}| \le \frac{C \exp\bigl((\sqrt{n}\, R)^\rho\bigr)}{R^{|\alpha|}} \qquad \forall R > 0.$$
Setting $R = \bigl(|\alpha| / (\rho\, n^{\rho/2})\bigr)^{1/\rho}$ for $|\alpha| \ge 1$ (and $R \to 0$ for $\alpha = 0$) gives the explicit rational-computable upper bound
$$|c_{i, \alpha}| \le M_{\rho, C}(\alpha) := \begin{cases} C & \text{if } \alpha = 0, \\ C \left(\dfrac{e \cdot \rho \cdot n^{\rho/2}}{|\alpha|}\right)^{|\alpha|/\rho} & \text{if } |\alpha| \ge 1. \end{cases}$$
Let $\widetilde{M}_{\rho, C}(\alpha) \in \mathbb{Q}_{>0}$ be any computable rational upper bound satisfying $M_{\rho, C}(\alpha) \le \widetilde{M}_{\rho, C}(\alpha) \le 2 M_{\rho, C}(\alpha)$, and consider the compact product space (by Tychonoff's theorem)
$$\mathcal{B}_{\rho, C} := \prod_{i=1}^m \prod_{\alpha \in \mathbb{N}^n} \overline{D}\bigl(0, \widetilde{M}_{\rho, C}(\alpha)\bigr).$$
Every $F \in \mathcal{O}(\mathbb{C}^n)^m$ with $|F_i(z)| \le C \exp(\|z\|^\rho)$ has Taylor coefficients in $\mathcal{B}_{\rho, C}$. Conversely, every sequence $(c_{i,\alpha}) \in \mathcal{B}_{\rho, C}$ defines an entire function $F_i(z) = \sum_\alpha c_{i,\alpha} z^\alpha$ of order $\le \rho$ (since $\limsup_{|\alpha| \to \infty} \frac{|\alpha| \log |\alpha|}{-\log |c_{i,\alpha}|} \le \rho$), hence $F \in \mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n)^m$.

Therefore, a polynomial system $P_1(z, y) = \dots = P_J(z, y) = 0$ over $\mathbb{Z}[z_1, \dots, z_n]$ is solvable in $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n)^m$ if and only if
$$\exists \rho \in \mathbb{N}_{\ge 1}\; \exists C \in \mathbb{N}_{\ge 1}\; \exists (c_{i,\alpha}) \in \mathcal{B}_{\rho, C}\; \forall \beta \in \mathbb{N}^n\; \bigl([z^\beta] P_j(z, F(z)) = 0 \;\forall j\bigr).$$
For fixed $(\rho, C)$, each truncation condition $\mathcal{C}_N$: "$[z^\beta] P_j(z, F(z)) = 0$ for all $|\beta| \le N$ and $1 \le j \le J$" defines a closed subset of the compact space $\mathcal{B}_{\rho, C}$ depending only on the finitely many coordinates $(c_{i, \alpha})_{|\alpha| \le N}$ in the compact semialgebraic box
$$\mathcal{B}_{\rho, C}^{(N)} := \prod_{i=1}^m \prod_{|\alpha| \le N} \overline{D}\bigl(0, \widetilde{M}_{\rho, C}(\alpha)\bigr).$$
By compactness of $\mathcal{B}_{\rho, C}$ (the finite intersection property), $\bigcap_{N \ge 1} \mathcal{C}_N \neq \emptyset$ if and only if $\mathcal{C}_N \neq \emptyset$ for every $N \ge 1$. For each triple $(\rho, C, N)$, the statement $\mathcal{C}_N \neq \emptyset$ is an existential sentence over $(\mathbb{R}, +, \cdot, 0, 1)$ (splitting $c_{i,\alpha} = u_{i,\alpha} + i v_{i,\alpha}$ with $u_{i,\alpha}^2 + v_{i,\alpha}^2 \le \widetilde{M}_{\rho,C}(\alpha)^2$), which is decidable uniformly in $(\rho, C, N, P)$ by Tarski–Seidenberg quantifier elimination. Thus
$$P \in \mathrm{HT}(\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^n); z_1, \dots, z_n) \iff \exists \rho \ge 1\; \exists C \ge 1\; \forall N \ge 1\; \mathrm{Decidable}(\rho, C, N, P),$$
which is $\Sigma^0_2$.

(2) The same proof applies with named $e^{2\pi i z_1}, e^{2\pi i z_2}$ (replacing them by their computable Taylor coefficients in $[z^\beta] P_j$), giving the $\Sigma^0_2$ upper bound. The $\Sigma^0_2$-hardness lower bound follows from the exponential-type system of [PlainLanguageSufficesUnderOrderBounds](../PlainLanguageSufficesUnderOrderBounds/Proof.md) (Theorem 3.2, citing `[G, §2]`), whose soundness holds over all of $\mathcal{O}(\mathbb{C}^2) \supseteq \mathcal{O}_{\mathrm{fin}}(\mathbb{C}^2)$ and whose completeness witnesses have exponential type, hence lie in $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^2)$. $\square$

*Remark 3.2 (The Functional-Analytic Barrier for Full $\mathcal{O}(\mathbb{C}^2)$).* Theorem 3.1 reveals why $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^2)$ collapses from $\Sigma^1_1$ to $\Sigma^0_2$ while full $\mathcal{O}(\mathbb{C}^2)$ does not: $\mathcal{O}_{\mathrm{fin}}(\mathbb{C}^2) = \bigcup_{\rho, C} \mathcal{B}_{\rho, C}$ is **$\sigma$-compact** in Taylor space, whereas by the Baire Category Theorem the infinite-dimensional Fréchet–Montel space $\mathcal{O}(\mathbb{C}^2)$ is **not** a countable union of compact sets. This also adds a third instance of the **Colimit-Collapse Law** (cf. [w2_01_topos_sandwich_and_colimit_collapse.md](./w2_01_topos_sandwich_and_colimit_collapse.md)): taking the directed union $\bigcup_{\rho \ge 1} \mathcal{H}^\rho(\mathbb{C}^2)$ collapses $\Sigma^1_1$-completeness to $\Sigma^0_2$.

---

## 4. Open Problem 3(b): Unconditional Decidability for $\mathrm{HT}(\mathcal{O}(\mathbb{C}); z)$ and $\mathrm{HT}(\mathcal{O}(\mathbb{C}^n); z)$ in Arbitrary Fibre Dimension $\dfib \ge 2$

Previously, decidability of $\mathrm{HT}(\mathcal{O}(\mathbb{C}); z)$ was known for generic fibre dimension $\dfib \le 1$ and for constant-coefficient tori. We extend unconditional decidability to **arbitrary** generic fibre dimension $\dfib \ge 2$ for two broad non-isotrivial classes.

### 4.1 Moving Hyperplane-Complement Systems (Arbitrary $\dfib \ge 2$)

First we record the several-variable Borel lemma with polynomial coefficients.

**Lemma 4.1 (Borel's Theorem with Polynomial Coefficients on $\mathbb{C}^n$).**
*Let $n \ge 1$, $a_1, \dots, a_N \in \mathbb{C}[z_1, \dots, z_n] \setminus \{0\}$, and $u_1, \dots, u_N \in \mathcal{O}(\mathbb{C}^n)^\times$ satisfy $\sum_{i=1}^N a_i(z) u_i(z) = 0$. Partition $\{1, \dots, N\}$ into equivalence classes under $i \sim j \iff u_i / u_j \in \mathbb{C}^\times$. Then $\sum_{i \in C} a_i(z) u_i(z) = 0$ identically on $\mathbb{C}^n$ for every equivalence class $C$.*

*Proof.* For $n = 1$, group terms by equivalence class to write $\sum_{k=1}^r A_k(z) e^{h_k(z)} = 0$ where $A_k \in \mathbb{C}[z]$ and $h_k - h_\ell$ is non-constant entire for $k \neq \ell$. Every polynomial $A_k$ has Nevanlinna characteristic $T(r, A_k) = O(\log r)$, whereas every non-constant entire unit $e^{h_k - h_\ell}$ satisfies $\lim_{r \to \infty} T(r, e^{h_k - h_\ell}) / \log r = \infty$ (since a meromorphic function with $T(r, f) = O(\log r)$ is rational, and a nowhere-vanishing entire rational function is constant). By Borel's theorem / Cartan's Second Main Theorem with slow-growth coefficients (Green 1975, Theorem 1; Lang, *Introduction to Complex Hyperbolic Spaces*, Ch. VII), every $A_k \equiv 0$.

For $n \ge 2$, write $u_i / u_j = e^{g_{ij}}$ with $g_{ij} \in \mathcal{O}(\mathbb{C}^n)$. If $i \not\sim j$, then $g_{ij}$ is non-constant, so $\nabla g_{ij} \not\equiv 0$, and for a generic complex line $\ell_{z_0, v}(t) = z_0 + t v$ in $\mathbb{C}^n$ we have $(g_{ij} \circ \ell)' \not\equiv 0$ (hence $u_i/u_j|_\ell \notin \mathbb{C}^\times$) and $a_i|_\ell \not\equiv 0$ for all $i$. Applying the $n = 1$ case on all such generic lines gives $\sum_{i \in C} a_i u_i = 0$ on a dense open set of $\mathbb{C}^n$, hence identically. $\square$

**Corollary 4.2 (UNCONDITIONAL — Pure Unit-System Obstruction in $\mathcal{O}(\mathbb{C}^n)$).**
*For every $n \ge 1$, a polynomial system $P_1(z, u) = \dots = P_J(z, u) = 0$ over $\overline{\mathbb{Q}}[z_1, \dots, z_n]$ has a solution in $(\mathcal{O}(\mathbb{C}^n)^\times)^m$ if and only if it has a **constant** solution in $(\mathbb{C}^\times)^m$. Hence $\mathrm{HT}(\mathcal{O}(\mathbb{C}^n)^\times; z_1, \dots, z_n)$ is unconditionally decidable (polynomial-time equivalent to Hilbert's Nullstellensatz $\mathrm{HN}$), and no pure unit system over $\mathcal{O}(\mathbb{C}^n)$ can define $e^{c z_1}$ or any non-constant function.*

*Proof.* Given any solution $u \in (\mathcal{O}(\mathbb{C}^n)^\times)^m$, apply Lemma 4.1 to each $P_j(z, u) = \sum_\alpha a_{j,\alpha}(z) u^\alpha = 0$. On each equivalence class $C$ (where $u^\alpha / u^\beta \in \mathbb{C}^\times$), picking a representative $\alpha_C \in C$ gives $u^\alpha(z) = \frac{u^\alpha(0)}{u^{\alpha_C}(0)} u^{\alpha_C}(z)$. Dividing $\sum_{\alpha \in C} a_{j,\alpha}(z) u^\alpha(z) = 0$ by the nowhere-vanishing function $u^{\alpha_C}(z)$ and multiplying by $u^{\alpha_C}(0)$ yields $\sum_{\alpha \in C} a_{j,\alpha}(z) u(0)^\alpha = 0$ identically in $z$. Summing over all $C$ shows $P_j(z, u(0)) \equiv 0$, so $u(0) \in (\mathbb{C}^\times)^m$ is a constant solution. $\square$

We now pass to **moving hyperplane-complement systems** over $\mathcal{O}(\mathbb{C})$, where polynomial solutions need *not* exist and non-trivial jet interpolation at the moving discriminant locus is required.

**Theorem 4.3 (UNCONDITIONAL — Moving Hyperplane-Complement Decidability over $\mathcal{O}(\mathbb{C})$ in Arbitrary $\dfib \ge 2$).**
*Let $P_1, \dots, P_J \in \overline{\mathbb{Q}}[z, y_1, \dots, y_n]$ be arbitrary polynomials, and let $L_1, \dots, L_r \in \overline{\mathbb{Q}}[z][y_1, \dots, y_n]$ ($r \ge n$) be affine-linear forms in $y$ with polynomial $z$-coefficients, $L_i(z, y) = a_{i,0}(z) + \sum_{k=1}^n a_{i,k}(z) y_k$, such that the $r \times n$ matrix $(a_{i,k}(z))$ has generic rank $n$ over $\overline{\mathbb{Q}}(z)$. Then it is **unconditionally decidable** whether there exists $F = (F_1, \dots, F_n) \in \mathcal{O}(\mathbb{C})^n$ satisfying*
$$P_j(z, F(z)) = 0 \quad (1 \le j \le J) \qquad \text{and} \qquad L_i(z, F(z)) \in \mathcal{O}(\mathbb{C})^\times \quad (1 \le i \le r).$$
*Moreover, whenever an entire solution exists, there exists one whose unit values $u_i = L_i(z, F(z))$ are of the form $u_i^0 e^{p_i(z)}$ with polynomials $p_i \in \mathbb{C}[z]$ of degree $< \deg \Delta$, where $\Delta(z)$ is any non-zero $n \times n$ minor of $(a_{i,k}(z))$.*

*Proof.* Reorder $L_1, \dots, L_r$ so that $\Delta(z) := \det(a_{i,k}(z))_{1 \le i,k \le n} \not\equiv 0$ in $\overline{\mathbb{Q}}[z]$. Introduce unit unknowns $u_i = L_i(z, y) \in \mathcal{O}(\mathbb{C})^\times$ ($1 \le i \le r$). By Cramer's rule, for each $1 \le k \le n$ there exist computable polynomials $c_{k,0}, c_{k,1}, \dots, c_{k,n} \in \overline{\mathbb{Q}}[z]$ such that
$$\Delta(z)\, y_k = c_{k,0}(z) + \sum_{i=1}^n c_{k,i}(z)\, u_i.$$
Substituting $y_k = \Delta(z)^{-1}\bigl(c_{k,0}(z) + \sum_{i=1}^n c_{k,i}(z) u_i\bigr)$ into the remaining linear forms $L_i(z, y) - u_i = 0$ ($n < i \le r$) and into $P_j(z, y) = 0$ ($1 \le j \le J$) and clearing powers of $\Delta(z)$ yields an equivalent polynomial system
$$\widetilde{P}_\nu(z, u_1, \dots, u_r) = \sum_{\alpha \in S} \widetilde{a}_{\nu, \alpha}(z) u^\alpha = 0 \qquad (1 \le \nu \le M)$$
in the units $u \in (\mathcal{O}(\mathbb{C})^\times)^r$, together with the **entirety divisibility condition**:
$$\Delta(z) \;\Big|\; \left(c_{k,0}(z) + \sum_{i=1}^n c_{k,i}(z)\, u_i(z)\right) \quad \text{in } \mathcal{O}(\mathbb{C}) \qquad (1 \le k \le n). \tag{$\star$}$$

Let $\alpha_1, \dots, \alpha_s \in \overline{\mathbb{Q}}$ be the distinct roots of $\Delta(z)$ with multiplicities $m_1, \dots, m_s \ge 1$ (computable in $\overline{\mathbb{Q}}$). The set $S \subset \mathbb{N}^r$ of monomials appearing in $\widetilde{P}_1, \dots, \widetilde{P}_M$ is finite, so there are finitely many partitions $\mathcal{P}$ of $S$.

For a given partition $\mathcal{P}$, define the lattice $\Lambda_{\mathcal{P}} := \mathrm{span}_{\mathbb{Z}}\{\alpha - \beta : \alpha \sim_{\mathcal{P}} \beta\} \subseteq \mathbb{Z}^r$ and its saturation $\overline{\Lambda}_{\mathcal{P}} := (\Lambda_{\mathcal{P}} \otimes \mathbb{Q}) \cap \mathbb{Z}^r$. Since $\mathbb{Z}^r / \overline{\Lambda}_{\mathcal{P}} \cong \mathbb{Z}^d$ is free abelian, compute a $\mathbb{Z}$-basis $w_1, \dots, w_d \in \mathbb{Z}^r$ of $\overline{\Lambda}_{\mathcal{P}}^\perp \cap \mathbb{Z}^r$. Note that for $u \in (\mathcal{O}(\mathbb{C})^\times)^r$:
$$u^{\gamma} \in \mathbb{C}^\times \;\forall \gamma \in \Lambda_{\mathcal{P}} \iff u^{\delta} \in \mathbb{C}^\times \;\forall \delta \in \overline{\Lambda}_{\mathcal{P}}$$
(since if $M\delta \in \Lambda_{\mathcal{P}}$, then $(u^\delta)^M$ is constant, forcing $u^\delta$ to be constant by connectedness of $\mathbb{C}$). Writing $u_i = e^{g_i}$, this holds if and only if $(g_1', \dots, g_r') \in \overline{\Lambda}_{\mathcal{P}}^\perp$, i.e., if and only if
$$u_i(z) = u_i^0 \prod_{\ell=1}^d E_\ell(z)^{w_{\ell, i}}, \qquad u^0 \in (\mathbb{C}^\times)^r,\quad E_\ell = e^{h_\ell} \in \mathcal{O}(\mathbb{C})^\times. \tag{$\dagger$}$$

We claim that the system has an entire solution with monomial-ratio partition $\mathcal{P}$ if and only if there exist constants $u^0 \in (\mathbb{C}^\times)^r$ and invertible jets $J_{\ell, q} \in \bigl(\mathbb{C}[z - \alpha_q]/(z - \alpha_q)^{m_q}\bigr)^\times$ ($1 \le \ell \le d$, $1 \le q \le s$) satisfying:
- **(A) Class-wise vanishing:** For every $1 \le \nu \le M$ and every class $C \in \mathcal{P}$,
  $$\sum_{\alpha \in C} \widetilde{a}_{\nu, \alpha}(z)\, (u^0)^\alpha \equiv 0 \quad \text{in } \mathbb{C}[z].$$
- **(B) Jet divisibility at $\Delta(z) = 0$:** For every $1 \le q \le s$ and every $1 \le k \le n$,
  $$c_{k,0}(z) + \sum_{i=1}^n c_{k,i}(z)\, u_i^0 \prod_{\ell=1}^d J_{\ell, q}(z)^{w_{\ell, i}} \equiv 0 \pmod{(z - \alpha_q)^{m_q}}.$$

*Necessity:* Given any solution $u \in (\mathcal{O}(\mathbb{C})^\times)^r$, let $\mathcal{P}$ be its true monomial-ratio partition. Lemma 4.1 gives (A) (evaluating at $z = 0$ as in Corollary 4.2), $(\dagger)$ gives $E_\ell \in \mathcal{O}(\mathbb{C})^\times$, and taking $J_{\ell, q} := E_\ell \bmod (z - \alpha_q)^{m_q}$ satisfies (B) by $(\star)$.

*Sufficiency:* Given $u^0$ and invertible jets $J_{\ell, q}$ satisfying (A) and (B), each $J_{\ell, q}$ has non-zero constant term, so it admits a formal logarithm $\log J_{\ell, q} \in \mathbb{C}[z - \alpha_q]/(z - \alpha_q)^{m_q}$. By Hermite interpolation, there exist polynomials $h_\ell \in \mathbb{C}[z]$ of degree $< \sum_{q=1}^s m_q = \deg \Delta$ whose $(m_q - 1)$-jet at $\alpha_q$ equals $\log J_{\ell, q}$. Setting $u_i(z) := u_i^0 \prod_{\ell=1}^d e^{w_{\ell, i} h_\ell(z)} \in \mathcal{O}(\mathbb{C})^\times$:
1. For every $\alpha \sim_{\mathcal{P}} \beta$, $\alpha - \beta \perp w_\ell$, so $u^\alpha(z)/u^\beta(z) = (u^0)^{\alpha - \beta}$; thus (A) forces $\sum_{\alpha \in C} \widetilde{a}_{\nu, \alpha}(z) u^\alpha(z) \equiv 0$ for every class $C$, whence $\widetilde{P}_\nu(z, u(z)) \equiv 0$ for all $\nu$.
2. Since $e^{h_\ell(z)} \equiv J_{\ell, q}(z) \pmod{(z - \alpha_q)^{m_q}}$, (B) implies $(\star)$, so $F_k(z) := \Delta(z)^{-1}\bigl(c_{k,0}(z) + \sum_{i=1}^n c_{k,i}(z) u_i(z)\bigr) \in \mathcal{O}(\mathbb{C})$ is entire and solves the original system.

For each of the finitely many partitions $\mathcal{P}$, conditions (A) and (B) form a finite system of polynomial equations and unit conditions ($u_i^0 \neq 0$, constant term of $J_{\ell, q}$ non-zero) over $\overline{\mathbb{Q}}$, which is decidable by Hilbert's Nullstellensatz. $\square$

*Example 4.4 (Genuine Transcendence in Moving Hyperplanes).* The single-variable moving-hyperplane constraint $L_1(z, y) = z(z-1)y + (z + 1) \in \mathcal{O}(\mathbb{C})^\times$ has **no polynomial solution** $y \in \mathbb{C}[z]$ (a polynomial unit must be constant, contradicting $L_1(0, y) = 1 \neq 2 = L_1(1, y)$), yet admits the entire solution $y(z) = \frac{e^{(\log 2) z} - z - 1}{z(z-1)} \in \mathcal{O}(\mathbb{C})$, directly found by Theorem 4.3.

---

### 4.2 Generalized Non-Isotrivial Fermat Hypersurfaces over $\mathcal{O}(\mathbb{C}^n)$ (All $n \ge 1$, Arbitrary $\dfib \ge 2$)

We next prove an unconditional entire-to-polynomial collapse and decidability theorem for non-isotrivial generalized Fermat hypersurfaces of arbitrary fibre dimension $\dfib = m - 1 \ge 2$ over $\mathcal{O}(\mathbb{C}^n)$ for **all** $n \ge 1$—even though full $\mathrm{HT}(\mathcal{O}(\mathbb{C}^n); z_1, \dots, z_n)$ is undecidable for $n \ge 2$.

**Theorem 4.5 (UNCONDITIONAL — Generalized Non-Isotrivial Fermat Decidability over $\mathcal{O}(\mathbb{C}^n)$).**
*Let $n \ge 1$, $m \ge 2$, and $d > m(m - 1)$. Let $a_1, \dots, a_m, b \in \overline{\mathbb{Q}}[z_1, \dots, z_n]$ with $b \not\equiv 0$. Consider the inhomogeneous Fermat hypersurface of generic fibre dimension $\dfib = m - 1$:*
$$\sum_{i=1}^m a_i(z)\, y_i^d = b(z). \tag{$\ddagger$}$$
*Then $(\ddagger)$ has a solution in $\mathcal{O}(\mathbb{C}^n)^m$ if and only if it has a **polynomial** solution in $\mathbb{C}[z_1, \dots, z_n]^m$ of total degree at most*
$$B := \left\lfloor \frac{\deg(b) + D_{\max}}{d} \right\rfloor, \qquad D_{\max} := \left\lfloor \frac{d}{d - m(m-1)} \left( \left(1 + \frac{m(m-1)}{d}\right)\deg(b) + \sum_{i=1}^m \deg(a_i) \right) \right\rfloor.$$
*Consequently, solvability of $(\ddagger)$ in $\mathcal{O}(\mathbb{C}^n)^m$ is **unconditionally decidable** for all $n \ge 1$ and all $m \ge 2$.*

*Proof.* The "if" direction is immediate. Conversely, suppose $(y_1, \dots, y_m) \in \mathcal{O}(\mathbb{C}^n)^m$ solves $(\ddagger)$. Pick a minimal subset $S \subseteq \{1, \dots, m\}$ such that $b \in \mathrm{span}_{\mathbb{C}}\{a_i y_i^d : i \in S\}$, so $b = \sum_{i \in S} c_i a_i y_i^d$ with $c_i \in \mathbb{C}^\times$ and $\{a_i y_i^d : i \in S\}$ $\mathbb{C}$-linearly independent. Setting $\tilde{y}_i := c_i^{1/d} y_i$ for $i \in S$ and $\tilde{y}_i := 0$ for $i \notin S$ produces a solution $(\tilde{y}_1, \dots, \tilde{y}_m) \in \mathcal{O}(\mathbb{C}^n)^m$ of $(\ddagger)$ such that $\{a_i \tilde{y}_i^d : i \in S\}$ is $\mathbb{C}$-linearly independent. Put $k := |S| \le m$.

**Case $k = 1$.** If $S = \{i\}$, then $a_i \tilde{y}_i^d = b \in \mathbb{C}[z_1, \dots, z_n]$, so $\tilde{y}_i$ is a polynomial of total degree $\le \lfloor \deg(b)/d \rfloor \le B$.

**Case $k \ge 2$.** Let $h \in \mathcal{O}(\mathbb{C}^n)$ be a greatest common divisor of $\{a_i \tilde{y}_i^d : i \in S\}$ in $\mathcal{O}(\mathbb{C}^n)$ (exists globally by Cousin II / Cartan's Theorem B on $\mathbb{C}^n$). Since $\sum_{i \in S} a_i \tilde{y}_i^d = b$, $h$ divides the polynomial $b$, so up to a unit of $\mathcal{O}(\mathbb{C}^n)$, $h$ is a **polynomial** dividing $b$ (hence $\deg(h) \le \deg(b)$). Set $g_i := a_i \tilde{y}_i^d / h \in \mathcal{O}(\mathbb{C}^n)$ ($i \in S$) and $g_0 := b / h \in \mathbb{C}[z_1, \dots, z_n]$, so $\sum_{i \in S} g_i = g_0$ and the $g_i$ have no common irreducible factor.

**Step 1 (Entire-to-rational collapse via Cartan–Stoll SMT).**
The reduced holomorphic map $F = [g_i]_{i \in S} : \mathbb{C}^n \to \mathbb{P}^{k-1}$ is linearly non-degenerate. Consider the $k + 1$ hyperplanes in general position in $\mathbb{P}^{k-1}$ given by $H_i = \{X_i = 0\}$ ($i \in S$) and $H_0 = \{\sum_{i \in S} X_i = 0\}$ (pulling back to $g_0 = b/h$). By the Cartan–Stoll Second Main Theorem for linearly non-degenerate holomorphic maps $\mathbb{C}^n \to \mathbb{P}^{k-1}$ (Green 1975; Ru, *Nevanlinna Theory and Its Relation to Diophantine Approximation*, Ch. 3):
$$T_F(r) \le \sum_{i \in S} N^{(k-1)}(r, 0, g_i) + N^{(k-1)}(r, 0, g_0) + S_F(r),$$
where $S_F(r) = o(T_F(r))$ outside a set of finite Lebesgue measure. Since $g_0 = b/h$ is a polynomial, $N^{(k-1)}(r, 0, g_0) = O(\log r)$. For each $i \in S$, every zero of $\tilde{y}_i$ contributes multiplicity $\ge d$ to $a_i \tilde{y}_i^d = h g_i$, so its truncated multiplicity $\le k - 1$ is at most $\frac{k-1}{d}$ times its multiplicity in $h g_i$; hence
$$N^{(k-1)}(r, 0, g_i) \le N(r, 0, a_i) + \frac{k-1}{d}\bigl(N(r, 0, g_i) + N(r, 0, h)\bigr) \le \frac{k-1}{d} T_F(r) + O(\log r)$$
by the First Main Theorem ($N(r, 0, g_i) \le T_F(r) + O(1)$) and the fact that $a_i, h$ are polynomials. Summing over $i \in S$ yields
$$\left(1 - \frac{k(k-1)}{d}\right) T_F(r) \le O(\log r) + S_F(r).$$
Since $d > m(m-1) \ge k(k-1)$, we obtain $T_F(r) = O(\log r)$, which forces $F$ to be a **rational** map $\mathbb{C}^n \dashrightarrow \mathbb{P}^{k-1}$. Since $g_0 = b/h$ is a polynomial and $g_i / g_0$ is rational with $g_i$ entire, every $g_i$ ($i \in S$) is a **polynomial** in $\mathbb{C}[z_1, \dots, z_n]$, and hence every $\tilde{y}_i \in \mathbb{C}[z_1, \dots, z_n]$ is a polynomial.

**Step 2 (Explicit computable degree bound via generalized Wronskian).**
Let $D := \max\bigl(\deg(g_0), \max_{i \in S} \deg(g_i)\bigr)$. Reindex $\{g_0\} \cup \{g_i : i \in S\}$ as $\{f_0, f_1, \dots, f_k\}$ so that $\deg(f_0) = D$; since $g_0 = \sum_{i \in S} g_i$ has all non-zero coefficients and $\{g_i : i \in S\}$ is $\mathbb{C}$-linearly independent, $\{f_1, \dots, f_k\}$ is $\mathbb{C}$-linearly independent and $\gcd(f_0, f_1, \dots, f_k) = 1$ in the UFD $\mathbb{C}[z_1, \dots, z_n]$.

By the generalized Wronskian criterion for linear independence over $\mathbb{C}$ (Roth 1955; Bostan–Dumas 2010), there exist multi-indices $\alpha_0 = 0, \alpha_1, \dots, \alpha_{k-1} \in \mathbb{N}^n$ with $|\alpha_r| \le r \le k - 1$ such that
$$W := \det\bigl(\partial^{\alpha_r} f_j\bigr)_{0 \le r \le k-1,\, 1 \le j \le k} \not\equiv 0.$$
- *Upper bound:* $\deg(W) \le \sum_{j=1}^k \deg(f_j) = \sum_{i=0}^k \deg(f_i) - D$.
- *Lower bound:* For every irreducible polynomial $q \in \mathbb{C}[z_1, \dots, z_n]$, since $\gcd(f_0, \dots, f_k) = 1$, some $f_\ell$ has $\mathrm{ord}_q(f_\ell) = 0$. Replacing column $\ell$ by $f_0$ (if $\ell \neq 0$) preserves $W$ up to a non-zero scalar; since $|\alpha_r| \le k - 1$, column $j$ is divisible by $q^{\max(0, \mathrm{ord}_q(f_j) - (k-1))}$, giving
  $$\mathrm{ord}_q(W) \ge \sum_{i=0}^k \max\bigl(0, \mathrm{ord}_q(f_i) - (k-1)\bigr).$$
  Multiplying by $\deg(q)$ and summing over all irreducibles $q$ yields $\deg(W) \ge \sum_{i=0}^k \bigl(\deg(f_i) - \deg(\mathrm{rad}_{k-1}(f_i))\bigr)$.

Comparing the upper and lower bounds cancels $\sum_{i=0}^k \deg(f_i)$ and yields
$$D \le \sum_{i \in S} \deg(\mathrm{rad}_{k-1}(g_i)) + \deg(\mathrm{rad}_{k-1}(g_0)).$$
Since $\deg(\mathrm{rad}_{k-1}(g_0)) \le \deg(g_0) \le \deg(b)$ and for each $i \in S$,
$$\deg(\mathrm{rad}_{k-1}(g_i)) \le \deg(a_i) + \frac{k-1}{d}\bigl(\deg(g_i) + \deg(h)\bigr) \le \deg(a_i) + \frac{k-1}{d}\bigl(D + \deg(b)\bigr),$$
summing over $i \in S$ gives
$$\left(1 - \frac{k(k-1)}{d}\right) D \le \left(1 + \frac{k(k-1)}{d}\right)\deg(b) + \sum_{i \in S} \deg(a_i),$$
so $D \le D_{\max}$. Since $a_i \tilde{y}_i^d = h g_i$ with $\deg(h) \le \deg(b)$ and $\deg(g_i) \le D_{\max}$, we obtain $\deg(\tilde{y}_i) \le \lfloor (\deg(b) + D_{\max})/d \rfloor = B$.

Finally, testing whether $(\ddagger)$ has a polynomial solution in $\mathbb{C}[z_1, \dots, z_n]^m$ of total degree $\le B$ is a finite polynomial system over $\overline{\mathbb{Q}}$ in the unknown coefficients, hence decidable by Hilbert's Nullstellensatz. $\square$

*Remark 4.6 (Sharpness of the Threshold $d > m(m-1)$).* For $m = 2$, the threshold is $d > 2$, i.e. $d \ge 3$. This is sharp: $y_1^2 + y_2^2 = 1$ admits the transcendental entire solution $(\cos z, \sin z)$, whereas $y_1^3 + y_2^3 = 1$ (an elliptic curve minus $3$ points at infinity) admits only constant entire solutions (its Weierstrass $\wp$-solutions are meromorphic, not entire).

---

## 5. Kill Log (Refuted & Refined Drafts)

1. **KILLED: Tilting decidability of $\mathbb{F}_p[[t^{1/p^\infty}]]$.**
   *Initial draft:* Claimed that Jahnke–Kartas / Kartas tilting immediately implies unconditional decidability of $\mathrm{HT}(\mathbb{F}_p[[t^{1/p^\infty}]]; t)$.
   *Why killed:* The tilting transfer runs in the **opposite** direction: Kartas (2024) and Jahnke–Kartas (2025) reduce the decidability of mixed-characteristic deeply ramified/perfectoid fields (such as $\mathbb{Q}_p(p^{1/p^\infty})$) *relative to* $\mathbb{F}_p((t))^{\mathrm{perf}}$; the decidability of $\mathbb{F}_p((t^{1/p^\infty}))$ with constant $t$ remains open. Moreover, $\mathbb{F}_p[[t^{1/p^\infty}]]/(t)$ is infinite, so profinite compactness does not apply to the completed perfection. (In contrast, the *uncompleted* perfection $\mathbb{F}_p[[t]]^{\mathrm{perf}}$ is unconditionally $\Sigma^0_1$, Corollary 1.5(2), and $\mathbb{F}_p[[t]]$ itself is unconditionally decidable, Theorem 1.1.)
2. **KILLED: Naive line-restriction for several-variable Fermat collapse.**
   *Initial draft:* Attempted to reduce Theorem 4.5 for $n \ge 2$ to $n = 1$ by restricting $\{a_i \tilde{y}_i^d : i \in S\}$ to a generic complex line $\ell \subset \mathbb{C}^n$.
   *Why killed:* Linearly independent functions on $\mathbb{C}^n$ can become linearly dependent on *every* complex line in $\mathbb{C}^n$—counterexample: $\{1, z_1, z_2\}$ on $\mathbb{C}^2$.
   *Fix:* Replaced line restriction by the Cartan–Stoll Second Main Theorem directly on $\mathbb{C}^n$ combined with the generalized multi-variable Wronskian (Roth 1955), yielding the unconditional proof of Theorem 4.5 for all $n \ge 1$.
3. **KILLED: Naive parameter elimination in Pheidas (1991) for parameter-free $\mathrm{HT}(\mathbb{F}_p(t))$.**
   *Initial draft:* Tested replacing $t$ by an existentially quantified non-constant $u \in \mathbb{F}_p(t) \setminus \mathbb{F}_p$.
   *Why killed:* Fails on squares $u = v^2$ (quadratic norms split trivially) and on $p$-th powers / higher-degree elements with $v(u) = d > 1$ (inflates the valuation semigroup to $(1/d)\mathbb{N}$, making $\exists x\, (x + x = 1)$ satisfiable when $2 \mid d$).
   *Fix:* Formulated the exact uniformizer hypothesis in Theorem 2.1 and recorded the obstruction in Remark 2.2.
4. **KILLED: Attempting to force $f \in \mathcal{O}(\mathbb{C}_{z_2})$ via $g^2 = f^5 + z_2$ for transcendental $f$.**
   *Initial draft:* Tried to force $u(z_1, z_2) = e^{2\pi i z_2}$ to depend only on $z_2$ by placing it on a family of genus-2 curves over $\mathbb{C}_{z_2}$.
   *Why killed:* By Imayoshi (1983) / Noguchi (1985), every entire section of a non-isotrivial hyperbolic curve family over $\mathbb{C}$ is algebraic (polynomial), so no transcendental $e^{2\pi i z_2}$ can lie on such a family.
5. **VERIFIED EDGE CASE: $y_1^3 + y_2^3 = 1$ in Theorem 4.5.**
   *Audit:* Checked whether $m = 2, d = 3 > 2 = m(m-1)$ was contradicted by Weierstrass $\wp$-solutions of the Fermat cubic. Confirmed **no contradiction**: Weierstrass $\wp$-solutions are meromorphic with poles, whereas $y_1^3 + y_2^3 = 1$ is an elliptic curve punctured at $3$ points at infinity and has no non-constant *entire* solutions.
