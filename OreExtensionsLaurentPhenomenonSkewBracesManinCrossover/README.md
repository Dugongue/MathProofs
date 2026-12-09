# Ore Extensions, Laurent Phenomenon Algebras, Rank-2 Skew Braces, and Coxeter Polynomials: A Manin Diophantine Crossover

**Status:** Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts.

---

## Overview

This package establishes four sharp, unconditional Diophantine and decidability crossover theorems connecting four recent noncommutative/representation-theoretic preprints in `math.RA` and `math.RT` (`arXiv:2612.12057`, `arXiv:2612.13493`, `arXiv:2612.12820`, `arXiv:2612.13243`) with the Manin Diophantine hierarchy (the Two-Keys Law, noncommutative/twisted-polynomial Hilbert's Tenth Problem, the $\mathbb{F}_1$/Laurent/additive-ignition boundary, and quasi-unipotent orbit-hitting):

1. **Rank-2 Free-Abelian Skew Braces $\times$ Manin's Two-Keys Law (`arXiv:2612.12057`).** We prove an exact **socle-rank dichotomy** for skew braces $(A, +, \circ)$ with $(A, +) \cong \mathbb{Z}^2$:
   - For **all $16$ cofinite-socle isomorphism classes** classified by Ballester-Bolinches, Esteban-Romero, Kurdachenko, and Pérez-Altarriba (`arXiv:2612.12057`, realizing $12$ of the $17$ wallpaper groups), the coupled two-key structure $(A; +, \circ, \{c\}_{c \in A})$ is first-order definable inside Presburger arithmetic, so its **full first-order theory is decidable** and its existential theory is in $\mathrm{NP}$.
   - For **every** rank-$1$-socle skew brace on $\mathbb{Z}^2$, the ring $(\mathbb{Z}; +, \cdot, 0, 1)$ is positively existentially interpretable via the brace commutator $a * b = (a \circ b) - a - b$, making $\mathrm{Th}_\exists(A; +, \circ, \{e_1, e_2, h_0\})$ **$\Sigma^0_1$-complete**. In particular, the explicit family $B_k$ ($k \ge 1$) satisfies $(B_k, +) \cong (B_k, \circ_k) \cong \mathbb{Z}^2$ (each key alone has decidable full first-order theory), while the coupled structure $(B_k; +, \circ_k, (0,1))$ is $\Sigma^0_1$-complete—an exact algebraic realization of the Two-Keys Law. For two-sided braces on $\mathbb{Z}^2$, this yields a complete dichotomy (trivial brace vs. $\Sigma^0_1$-complete).
2. **Section Ideals and Ramification of Ore Extensions $\times$ Noncommutative H10 (`arXiv:2612.13493`).** For an Ore extension $A = R[x; \sigma, \delta]$ over an integral domain $R$, we prove:
   - **Infinite-orbit / characteristic-$0$ retraction**: whenever $\sigma$ has an element of infinite orbit or $\sigma = \mathrm{id}_R$, $\operatorname{char}(R) = 0$, $\delta \neq 0$, the base ring $R$ is defined by a single linear commutation equation $R = C_A(r_0)$, giving $\mathrm{H10}(R) \le_m \mathrm{H10}(R[x; \sigma, \delta])$ with zero extra variables (yielding $\Sigma^0_1$-completeness over $\mathbb{Z}$, $\mathbb{Q}$ via Bhargava–Burungale `arXiv:2611.16130`, and totally real number fields via `arXiv:2612.08971`).
   - **Finite-over-center / Azumaya equivalence**: in the root-of-unity quantized Weyl algebra and positive-characteristic restricted differential polynomial regimes of Ait Mohamed (`arXiv:2612.13493`), whenever $A$ is finitely generated free over its center $Z(A)$, we prove the exact many-one equivalence $\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z(A))$ (hence $\Sigma^0_1$-complete globally over any base domain by Denef's theorem, while every geometric central fiber—both on the Azumaya locus cut out by the section ideal / nonvanishing locus of $\delta$ and on the ramified locus—reduces to $\mathrm{H10}(\kappa(\mathfrak{m}))$ and is decidable over algebraically closed, real closed, or finite residue fields).
3. **Laurent Phenomenon Algebras $\times$ $\mathbb{F}_1$ / Additive-Ignition Wall (`arXiv:2612.12820`).** Crossing the unit-group, irreducibility, and UFD characterizations of LP algebras and upper LP algebras by Jia and Li (`arXiv:2612.12820`) with the Laurent sandwich $R[x_1, \dots, x_n] \subseteq \mathcal{A} \subseteq \mathcal{U}(\mathcal{A}) \subseteq R[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$, we prove:
   - **Multiplicative ($\mathbb{F}_1$ / binomial) decidability**: for every UFD LP algebra $\mathcal{A}$ (as characterized in `arXiv:2612.12820`) over a domain $R$ with finitely generated unit group $R^\times$ (or $R = \mathbb{Q}$), the existential theory of the unit group $(\mathcal{A}^\times, \cdot)$ is decidable in $\mathrm{P}$ and the full multiplicative (binomial) Diophantine problem over $\mathcal{A} \setminus \{0\}$ is unconditionally **decidable**.
   - **Universal additive ignition**: using the ramified Pell equation $X^2 - x_1(x_1 - 1)Y^2 = 1$ (whose $x_1$-adic parity obstruction eliminates all poles at $x_1 = 0$ even over $\mathbb{C}$!) and evaluation at $x_1 = 1$, we give a self-contained proof that $\mathrm{H10}(S)$ (with constant $x_1$) is **$\Sigma^0_1$-complete** for **every** ring $S$ sandwiched between $R[x_1]$ and $R[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$ over **every** integral domain $R$ of characteristic $0$—in particular, for every LP algebra $\mathcal{A}$, lower bound $\mathcal{L}(\mathcal{A})$, and upper LP algebra $\mathcal{U}(\mathcal{A})$ of rank $n \ge 1$.
4. **Coxeter Polynomials of Selfinjective and Gentle Algebras $\times$ Orbit-Hitting Decidability (`arXiv:2612.13243`).** Using the cyclotomic factorization theorem for selfinjective algebras and the $(t-1)^c$ singular Coxeter polynomial theorem for gentle algebras proved by Mróz (`arXiv:2612.13243`), we prove that the Coxeter transformation $\Phi_\Lambda$ of every selfinjective algebra is quasi-unipotent (and the singular Coxeter transformation of every gentle algebra is unipotent), making the orbit-hitting problem $\exists k \in \mathbb{Z}$ (or $\mathbb{N}$), $\Phi_\Lambda^k(v) \in V$ **unconditionally decidable** against every $\mathbb{Q}$-algebraic variety $V \subseteq \mathbb{A}^n$.

---

## Summary of Main Results

| Result | Setting / Primary Source | Statement | Status |
|---|---|---|---|
| **Theorem 1.1** | Cofinite-socle skew braces on $\mathbb{Z}^d$, incl. all $16$ rank-$2$ classes (`arXiv:2612.12057`) | $\mathrm{Th}(A; +, \circ, \{c\}_{c \in A})$ is **decidable** (definable in Presburger arithmetic); $\mathrm{Th}_\exists(A; +, \circ, \{c\}) \in \mathrm{NP}$ | Unconditional (modulo `arXiv:2612.12057` for the $16$-class list) |
| **Theorem 1.2** | Every rank-$1$-socle skew brace on $\mathbb{Z}^2$ (incl. $B_k$ with $(B_k, +) \cong (B_k, \circ_k) \cong \mathbb{Z}^2$) | $\mathrm{Th}_\exists(A; +, \circ, \{e_1, e_2, h_0\})$ is **$\Sigma^0_1$-complete**; exact Two-Keys Law ignition | Unconditional |
| **Corollary 1.3** | All two-sided braces on $\mathbb{Z}^2$ | Complete dichotomy: trivial brace ($\mathsf{p1}$, decidable) vs. nontrivial ($\operatorname{rank}\operatorname{Soc} = 1$, $\Sigma^0_1$-complete) | Unconditional |
| **Theorem 2.1** | Ore extensions $R[x; \sigma, \delta]$ with infinite $\sigma$-orbit or $\operatorname{char}(R)=0, \delta \neq 0$ | $R = C_A(r_0)$ is $1$-equation definable; $\mathrm{H10}(R) \le_m \mathrm{H10}(R[x; \sigma, \delta])$ with $0$ extra variables | Unconditional (uses `arXiv:2611.16130`, `arXiv:2612.08971` for $\mathbb{Q}$ / totally real $K$) |
| **Theorem 2.2** | Finite-free-over-center Ore extensions, quantized Weyl algebras at roots of unity, char-$p$ restricted $R[\partial; \delta]$ (`arXiv:2612.13493`) | $\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z(A))$; globally $\Sigma^0_1$-complete, while every Azumaya and ramified fiber $A_{\mathfrak{m}}$ reduces to $\mathrm{H10}(\kappa(\mathfrak{m}))$ | Unconditional (modulo `arXiv:2612.13493` for Azumaya/ramification loci) |
| **Theorem 3.1** | UFD LP algebras and upper LP algebras (`arXiv:2612.12820`) over $R$ with $R^\times$ f.g. or $R = \mathbb{Q}$ | Multiplicative ($\mathbb{F}_1$ / binomial) Diophantine problem on $\mathcal{A} \setminus \{0\}$ is **decidable**; on $\mathcal{A}^\times$, in $\mathrm{P}$ | Unconditional (modulo `arXiv:2612.12820` for unit group / UFD criteria) |
| **Theorem 3.2** | Any ring $S$ with $R[x_1] \subseteq S \subseteq R[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$, $\operatorname{char}(R) = 0$ (all LP and upper LP algebras of rank $n \ge 1$) | $\mathrm{H10}(S)$ (with constant $x_1$) is **$\Sigma^0_1$-complete** via the $x_1$-ramified Pell equation $X^2 - x_1(x_1 - 1)Y^2 = 1$ | Unconditional |
| **Theorem 4.1** | Selfinjective algebras & singular Coxeter part of gentle algebras (`arXiv:2612.13243`) | Coxeter transformation is quasi-unipotent (resp. unipotent); single-orbit hitting $\exists k \in \mathbb{Z},\; \Phi_\Lambda^k(v) \in V$ is **decidable** for every $\mathbb{Q}$-variety $V$ | Unconditional (modulo `arXiv:2612.13243`) |

---

## Section 1: Rank-2 Free-Abelian Skew Braces and the Two-Keys Law

### 1.1 Preliminaries and the Classification of `arXiv:2612.12057`

A (left) **skew brace** is a triple $(A, +, \circ)$ where $(A, +)$ and $(A, \circ)$ are groups satisfying the skew-brace distributivity law
$$a \circ (b + c) = (a \circ b) - a + (a \circ c) \qquad (\forall a, b, c \in A).$$
The **lambda map** $\lambda : (A, \circ) \to \operatorname{Aut}(A, +)$ defined by $\lambda_a(b) := -a + (a \circ b)$ is a group homomorphism from $(A, \circ)$ to $\operatorname{Aut}(A, +)$, and $a \circ b = a + \lambda_a(b)$. We also define the **brace star operation**
$$a * b := (a \circ b) - a - b = \lambda_a(b) - b.$$
When $(A, +)$ is abelian, $(A, +, \circ)$ is a (classical) left brace, and its **socle** is
$$\operatorname{Soc}(A) := \ker(\lambda) \cap Z(A, +) = \ker(\lambda) = \{a \in A : a \circ b = a + b \text{ for all } b \in A\}.$$

**Lemma 1.0 (Coset-Invariance and $\lambda$-Invariance of the Socle).** Let $(A, +, \circ)$ be a skew brace with $(A, +)$ abelian. Then:
1. $\operatorname{Soc}(A)$ is a subgroup of both $(A, +)$ and $(A, \circ)$, and $\lambda$ is constant on additive cosets of $\operatorname{Soc}(A)$: for all $a \in A$ and $s \in \operatorname{Soc}(A)$, $\lambda_{a + s} = \lambda_a$. In particular, $[A : \operatorname{Soc}(A)]_+ = [A : \operatorname{Soc}(A)]_\circ = |\operatorname{Im}(\lambda)|$.
2. $\operatorname{Soc}(A)$ is $\lambda_a$-invariant for every $a \in A$: $\lambda_a(\operatorname{Soc}(A)) = \operatorname{Soc}(A)$.

*Proof.*
(1) Since $\operatorname{Soc}(A) = \ker(\lambda)$ is a subgroup of $(A, \circ)$ and $\circ$ coincides with $+$ on $\operatorname{Soc}(A)$, $\operatorname{Soc}(A)$ is an additive subgroup of $(A, +)$. For any $a \in A$ and $s \in \operatorname{Soc}(A)$, commutativity of $+$ and $\lambda_s = \mathrm{id}_A$ yield
$$a + s = s + a = s + \lambda_s(a) = s \circ a.$$
Applying the homomorphism $\lambda : (A, \circ) \to \operatorname{Aut}(A, +)$ gives $\lambda_{a+s} = \lambda_{s \circ a} = \lambda_s \circ \lambda_a = \lambda_a$. Thus the fibers of $\lambda$ are unions of additive cosets of $\operatorname{Soc}(A)$; conversely, if $\lambda_a = \lambda_b$, then $a \circ b^{-1_\circ} \in \ker(\lambda) = \operatorname{Soc}(A)$, so $a = s \circ b = s + b$ for some $s \in \operatorname{Soc}(A)$. Hence the additive cosets of $\operatorname{Soc}(A)$ coincide with the fibers of $\lambda$, giving $[A : \operatorname{Soc}(A)]_+ = |\operatorname{Im}(\lambda)| = [A : \operatorname{Soc}(A)]_\circ$.

(2) Since $\operatorname{Soc}(A) = \ker(\lambda)$ is normal in $(A, \circ)$, for any $a \in A$ and $s \in \operatorname{Soc}(A)$ there exists $s' \in \operatorname{Soc}(A)$ such that $a \circ s = s' \circ a$. Since $s' \in \operatorname{Soc}(A)$, $s' \circ a = s' + a = a + s'$, whence $\lambda_a(s) = -a + (a \circ s) = s' \in \operatorname{Soc}(A)$. Applying the same argument to $a^{-1_\circ}$ yields $\lambda_a(\operatorname{Soc}(A)) = \operatorname{Soc}(A)$. $\square$

In `arXiv:2612.12057`, Adolfo Ballester-Bolinches, Ramón Esteban-Romero, Leonid A. Kurdachenko, and Pedro Pérez-Altarriba classify up to isomorphism all skew braces $(A, +, \circ)$ with $(A, +) \cong \mathbb{Z}^2$ whose socle has finite index: there are **exactly $16$** such isomorphism classes, with explicit multiplication laws, realizing $12$ of the $17$ wallpaper groups as their multiplicative groups:
$$\mathsf{p1},\; \mathsf{p2},\; \mathsf{pm},\; \mathsf{pg},\; \mathsf{cm},\; \mathsf{p3},\; \mathsf{p4},\; \mathsf{pmm},\; \mathsf{pmg},\; \mathsf{pgg},\; \mathsf{cmm},\; \mathsf{p4g}.$$

### 1.2 Universal Presburger Decidability for Cofinite-Socle Braces

**Theorem 1.1 (Presburger Decidability of All Cofinite-Socle Free-Abelian Skew Braces).**
Let $(A, +, \circ)$ be any skew brace with $(A, +) \cong \mathbb{Z}^d$ ($d \ge 1$) and finite-index socle $S = \operatorname{Soc}(A)$ of index $m = [A : S]_+ = |\operatorname{Im}(\lambda)| < \infty$. Then:
1. The coupled structure $(A; +, \circ, \{c\}_{c \in A})$ is first-order definable inside Presburger arithmetic $(\mathbb{Z}; +, 0, 1)$.
2. Consequently, the **entire first-order theory** $\mathrm{Th}(A; +, \circ, \{c\}_{c \in A})$ is **decidable**.
3. For fixed $(A, +, \circ)$, the existential theory $\mathrm{Th}_\exists(A; +, \circ, \{c\}_{c \in A})$ belongs to $\mathrm{NP}$.
4. In particular, **all $16$ isomorphism classes** of cofinite-socle rank-$2$ free-abelian skew braces in `arXiv:2612.12057` (each having $m = |\operatorname{Im}(\lambda)| \le 12$, the maximal order of a finite subgroup of $\operatorname{GL}_2(\mathbb{Z})$) have decidable full first-order theory and $\mathrm{NP}$ existential theory.

*Proof.*
Identify $(A, +)$ with $(\mathbb{Z}^d, +)$, and let $B \in M_d(\mathbb{Z})$ be an integer matrix whose columns form a $\mathbb{Z}$-basis of the finite-index sublattice $S = \operatorname{Soc}(A) \le \mathbb{Z}^d$. Choose additive coset representatives $r_1, \dots, r_m \in \mathbb{Z}^d$ for $\mathbb{Z}^d / S$, and let $M_i := \lambda_{r_i} \in \operatorname{GL}_d(\mathbb{Z})$ for $1 \le i \le m$.

By Lemma 1.0(1), for any $x \in \mathbb{Z}^d$, if $x - r_i \in S$ then $\lambda_x = \lambda_{r_i} = M_i$. Therefore, for all $x, y, z \in \mathbb{Z}^d$,
$$x \circ y = z \iff \bigvee_{i=1}^m \Big( (\exists w \in \mathbb{Z}^d,\; x - r_i = B w) \;\wedge\; (z = x + M_i y) \Big).$$
Each equation $x - r_i = B w$ and $z = x + M_i y$ is a conjunction of $d$ linear equations over $\mathbb{Z}$ with fixed integer coefficients, hence definable in Presburger arithmetic $(\mathbb{Z}; +, 0, 1)$. Every constant $c \in \mathbb{Z}^d$ is also definable in $(\mathbb{Z}; +, 0, 1)$. Therefore $(A; +, \circ, \{c\}_{c \in A})$ is interpreted in $(\mathbb{Z}; +, 0, 1)$, so Presburger's theorem immediately gives decidability of $\mathrm{Th}(A; +, \circ, \{c\}_{c \in A})$.

For (3), consider an existential sentence $\exists x_1, \dots, x_k\, \varphi(x_1, \dots, x_k)$ in the language $\{+, \circ, \{c\}\}$ (where $\varphi$ is a Boolean combination of atomic equations). Putting $\varphi$ into disjunctive normal form by nondeterministically guessing a satisfied disjunct and flattening nested terms via fresh variables reduces the problem to a conjunction of equations $u + v = w$, $u \circ v = w$, and disequations $u \neq v$. For each occurrence of $u \circ v = w$, nondeterministically guess the coset index $i \in \{1, \dots, m\}$ of $u$ and replace $u \circ v = w$ by $u - r_i = B w'$ and $w = u + M_i v$. For each disequation $u \neq v$, nondeterministically guess a coordinate $j \in \{1, \dots, d\}$ and a sign $\sigma \in \{\pm 1\}$ and replace it by $\sigma(u_j - v_j) \ge 1$. This reduces satisfiability in nondeterministic polynomial time to integer linear programming over $\mathbb{Z}$, which lies in $\mathrm{NP}$. $\square$

### 1.3 Exact Two-Keys Ignition for All Rank-1-Socle Skew Braces on $\mathbb{Z}^2$

When $\operatorname{Soc}(A)$ has infinite index in $(A, +) \cong \mathbb{Z}^2$, its rank is either $1$ or $0$. We now show that **every** rank-$1$-socle skew brace on $\mathbb{Z}^2$ crosses the decidability cliff unconditionally.

**Theorem 1.2 (Universal $\Sigma^0_1$-Completeness of Rank-$1$-Socle Skew Braces on $\mathbb{Z}^2$).**
Let $(A, +, \circ)$ be **any** skew brace with $(A, +) \cong \mathbb{Z}^2$ and $\operatorname{rank}(\operatorname{Soc}(A)) = 1$. Then there exist three constants $e_1, e_2, h_0 \in A$ such that the ring $(\mathbb{Z}; +, \cdot, 0, 1)$ is positively existentially interpretable (using quantifier-free equations in $\{+, \circ, 0, e_1, e_2, h_0\}$) in $(A; +, \circ, e_1, e_2, h_0)$. Consequently,
$$\mathrm{Th}_\exists(A; +, \circ, e_1, e_2, h_0) \quad \text{is } \Sigma^0_1\text{-complete}.$$

*Proof.*
Let $L := \{x \in A : \exists n \ge 1,\; n x \in \operatorname{Soc}(A)\}$ be the primitive saturation of $\operatorname{Soc}(A)$ in $(A, +) \cong \mathbb{Z}^2$. Since $\operatorname{rank}(\operatorname{Soc}(A)) = 1$, $L \cong \mathbb{Z}$ is a direct summand of $(A, +)$ and $\operatorname{Soc}(A) = d L$ for some integer $d \ge 1$. By Lemma 1.0(2), $\operatorname{Soc}(A)$ is $\lambda_a$-invariant for all $a \in A$; since $\lambda_a \in \operatorname{Aut}(A, +)$, $n x \in \operatorname{Soc}(A)$ implies $n \lambda_a(x) = \lambda_a(n x) \in \operatorname{Soc}(A)$, so $L$ is also $\lambda_a$-invariant for all $a \in A$.

Choose a $\mathbb{Z}$-basis $\{e_1, e_2\}$ of $(A, +)$ such that $L = \mathbb{Z} e_1$ (and $\operatorname{Soc}(A) = d \mathbb{Z} e_1$). Identifying $x = x_1 e_1 + x_2 e_2$ with $(x_1, x_2) \in \mathbb{Z}^2$, every $\lambda_a \in \operatorname{GL}_2(\mathbb{Z})$ preserves $\mathbb{Z} e_1$ and therefore has the upper-triangular matrix form
$$\lambda_a = \begin{pmatrix} \varepsilon_1(a) & \beta(a) \\ 0 & \varepsilon_2(a) \end{pmatrix}, \qquad \varepsilon_1(a), \varepsilon_2(a) \in \{\pm 1\},\; \beta(a) \in \mathbb{Z}.$$
Because $\lambda : (A, \circ) \to \operatorname{GL}_2(\mathbb{Z})$ is a group homomorphism, the diagonal entries $\varepsilon_1, \varepsilon_2 : (A, \circ) \to \{\pm 1\}$ are group homomorphisms. Let $H := \ker(\varepsilon_1) \cap \ker(\varepsilon_2) \le (A, \circ)$; then $[A : H]_\circ \le 4$. By Lemma 1.0(1), $|\operatorname{Im}(\lambda)| = [A : \operatorname{Soc}(A)]_+ = \infty$, so $\lambda(H)$ is an infinite subgroup of the upper unitriangular group $\left\{\begin{pmatrix} 1 & t \\ 0 & 1 \end{pmatrix} : t \in \mathbb{Z}\right\}$.

For all $x, y \in H$, we have $\lambda_x = \begin{pmatrix} 1 & \beta(x) \\ 0 & 1 \end{pmatrix}$, hence
$$x \circ y = (x_1 + y_1 + \beta(x) y_2,\; x_2 + y_2), \qquad \beta(x \circ y) = \beta(x) + \beta(y).$$
Thus both $\beta : (H, \circ) \to (\mathbb{Z}, +)$ and the second-coordinate projection $\pi_2 : (H, \circ) \to (\mathbb{Z}, +)$, $\pi_2(x_1, x_2) = x_2$, are group homomorphisms. We claim that $\ker(\pi_2) \subseteq \ker(\beta)$. Indeed, if $x = (x_1, 0) \in \ker(\pi_2) = L \cap H$, then by induction on $n \ge 1$ we have $x^{\circ n} = (n x_1, 0) = n x$ (since $(x^{\circ n}) \circ x = (n x_1 + x_1 + \beta(x^{\circ n}) \cdot 0, 0) = ((n+1)x_1, 0)$). Taking $n = d$ yields $x^{\circ d} = d x \in d \mathbb{Z} e_1 = \operatorname{Soc}(A) = \ker(\lambda)$, whence $d \beta(x) = \beta(x^{\circ d}) = 0$ and thus $\beta(x) = 0$.

Since $\beta(H) \neq \{0\}$ and $\ker(\pi_2) \subseteq \ker(\beta)$, the image $\pi_2(H)$ is a nonzero subgroup $m \mathbb{Z} \le \mathbb{Z}$ ($m \ge 1$). Fix an element $h_0 \in H$ with $\pi_2(h_0) = m$, and set $k_0 := \beta(h_0) \neq 0$. Because $\beta$ factors through $\pi_2$, we obtain
$$\beta(x) = \frac{k_0}{m} x_2 \qquad (\forall x \in H).$$
Consequently, for all $x \in H$ and all $y = (y_1, y_2) \in A$, the brace star operation $x * y = \lambda_x(y) - y$ evaluates to
$$x * y = (\beta(x) y_2,\; 0) = \left(\frac{k_0}{m} x_2 y_2,\; 0\right).$$
In particular, $h_0 * y = (k_0 y_2, 0)$ for every $y \in A$, and since $k_0 \neq 0$:
1. $L = \mathbb{Z} e_1 = \{y \in A : h_0 * y = 0\}$ is defined by one quantifier-free equation.
2. $H = \{x \in A : x * e_1 = 0 \;\wedge\; h_0 * (x * e_2) = 0\}$ is defined by two quantifier-free equations, because $x * e_1 = (\varepsilon_1(x) - 1) e_1$ vanishes iff $\varepsilon_1(x) = 1$, and when $\varepsilon_1(x) = 1$ we have $x * e_2 = \beta(x) e_1 + (\varepsilon_2(x) - 1) e_2$, so $h_0 * (x * e_2) = (k_0(\varepsilon_2(x) - 1), 0)$ vanishes iff $\varepsilon_2(x) = 1$.

Now represent each integer $n \in \mathbb{Z}$ by any element $x \in H$ with $x_2 = m n$ (every $n \in \mathbb{Z}$ is represented by $h_0^{\circ n} \in H$). For any $x, y, z \in H$ representing $n_1, n_2, n_3 \in \mathbb{Z}$:
- $n_1 = 1 \iff x_2 = m \iff h_0 * x = h_0 * h_0$ (since $k_0 \neq 0$);
- $n_1 + n_2 = n_3 \iff (x \circ y)_2 = z_2 \iff h_0 * (x \circ y) = h_0 * z$;
- $n_1 \cdot n_2 = n_3 \iff x_2 y_2 = m z_2 \iff x * y = h_0 * z$ (since $x * y = (k_0 m n_1 n_2, 0)$ and $h_0 * z = (k_0 m n_3, 0)$ with $k_0 m \neq 0$).

Note that every equality of star terms $a * b = c * d$ rewrites positively without subtraction as $(a \circ b) + c + d = (c \circ d) + a + b$. Thus every finite system of polynomial equations over $\mathbb{Z}$ translates into a finite system of equations in $(A; +, \circ, 0, e_1, e_2, h_0)$ that is satisfiable in $A$ if and only if the original system is satisfiable in $\mathbb{Z}$. By the Matiyasevich–Robinson–Davis–Putnam (MRDP) theorem, $\mathrm{Th}_\exists(A; +, \circ, e_1, e_2, h_0)$ is $\Sigma^0_1$-complete. $\square$

**Example 1.2a (Pure Two-Keys Law Realization).** For any integer $k \ge 1$, define $B_k = (\mathbb{Z}^2, +, \circ_k)$ by
$$(a_1, a_2) \circ_k (b_1, b_2) := (a_1 + b_1 + k a_2 b_2,\; a_2 + b_2).$$
Direct verification shows that $B_k$ is a two-sided brace with $\operatorname{Soc}(B_k) = \mathbb{Z} \times \{0\}$, $(B_k, +) \cong \mathbb{Z}^2$, and $(B_k, \circ_k) \cong \mathbb{Z}^2$ (via the isomorphism $\varphi(a_1, a_2) = (2 a_1 - k a_2^2 + k a_2,\; a_2)$ onto the subgroup $\{(u, v) \in \mathbb{Z}^2 : u \equiv 0 \pmod 2\} \cong \mathbb{Z}^2$). Thus **each binary operation alone** has decidable full first-order theory (Presburger arithmetic), while by Theorem 1.2 (with $e = (0, 1)$, where $x * y = (k x_2 y_2, 0)$ already needs only the single constant $(0, 1)$), $\mathrm{Th}_\exists(B_k; +, \circ_k, (0, 1))$ is $\Sigma^0_1$-complete.

**Corollary 1.3 (Complete Dichotomy for Two-Sided Braces on $\mathbb{Z}^2$).**
Let $(A, +, \circ)$ be **any** two-sided brace with $(A, +) \cong \mathbb{Z}^2$. Then:
- Either $\circ = +$ (the trivial brace, class $\mathsf{p1}$ in `arXiv:2612.12057`), in which case $\mathrm{Th}(A; +, \circ, \{c\})$ is decidable;
- Or $\circ \neq +$, in which case $\operatorname{rank}(\operatorname{Soc}(A)) = 1$ and $\mathrm{Th}_\exists(A; +, \circ, \{e_1, e_2, h_0\})$ is $\Sigma^0_1$-complete.

*Proof.*
By Rump's correspondence, a two-sided brace $(A, +, \circ)$ is equivalent to a Jacobson radical ring $(A, +, \cdot)$ via $a \cdot b := (a \circ b) - a - b$, in which every $a \in A$ has a quasi-inverse $b$ satisfying $a + b + ab = 0$. For any $a \in A$ and $n \in \mathbb{Z}$, let $L_a \in \operatorname{End}(A, +) \cong M_2(\mathbb{Z})$ denote left multiplication by $a$, and let $b_n$ be the quasi-inverse of $n a$. Then $(I + n L_a)(I + L_{b_n}) = I$ in $M_2(\mathbb{Z})$, so $\det(I + n L_a) \in \{\pm 1\}$ for all $n \in \mathbb{Z}$. Since $t \mapsto \det(I + t L_a) \in \mathbb{Z}[t]$ is a polynomial with constant term $1$, it must be identically $1$, so every $L_a$ is nilpotent. Thus $A \otimes_{\mathbb{Z}} \mathbb{Q}$ is a $2$-dimensional nil associative $\mathbb{Q}$-algebra. If $A \cdot A = 0$, then $\circ = +$. Otherwise, pick $a \in A$ with $L_a \neq 0$; since $L_a \in M_2(\mathbb{Q})$ is nonzero and nilpotent, $\ker(L_a)$ has dimension $1$ over $\mathbb{Q}$, and $L_a^2 = 0$ implies $a \cdot A \subseteq \ker(L_a)$. For any $b \in A$, $L_b$ and $L_a + L_b$ are both nilpotent $2 \times 2$ matrices, so $\operatorname{tr}(L_a L_b) = 0$ and $\det(L_a + t L_b) = 0$ for all $t$, forcing $L_b$ to be a scalar multiple of $L_a$. Hence $\operatorname{Soc}(A) = \{x \in A : L_x = 0\} = \ker(L) \cap A$ has rank $1$, and Theorem 1.2 applies. $\square$

---

## Section 2: Section Ideals and Ramification of Ore Extensions

Let $R$ be a commutative ring, $\sigma \in \operatorname{End}(R)$, and $\delta : R \to R$ a $\sigma$-derivation ($\delta(rs) = \sigma(r)\delta(s) + \delta(r)s$). The **Ore extension** $A = R[x; \sigma, \delta]$ is the free left $R$-module $\bigoplus_{n \ge 0} R x^n$ with multiplication determined by $x r = \sigma(r) x + \delta(r)$.

### 2.1 One-Equation Base-Ring Retraction (Infinite-Orbit and Characteristic-0 Regimes)

**Theorem 2.1 (Commutation Retraction and Noncommutative H10 Lower Bound).**
Let $R$ be a commutative integral domain, $\sigma \in \operatorname{End}(R)$ injective, and $A = R[x; \sigma, \delta]$. Assume that at least one of the following holds:
1. *(Infinite-orbit twisted regime)* There exists $r_0 \in R$ such that $\sigma^k(r_0) \neq r_0$ for all integers $k \ge 1$; or
2. *(Characteristic-$0$ differential regime)* $\sigma = \mathrm{id}_R$, $\operatorname{char}(R) = 0$, and there exists $r_0 \in R$ with $\delta(r_0) \neq 0$.

Then the base ring $R$ coincides with the centralizer $C_A(r_0) = \{f \in A : f r_0 = r_0 f\}$. Consequently, $\mathrm{H10}(R) \le_m \mathrm{H10}(A)$ with **zero extra variables** (requiring only the single constant $r_0$ in addition to coefficients from $R$). In particular, $\mathrm{H10}(R[x; \sigma, \delta])$ is **$\Sigma^0_1$-complete** whenever $R = \mathbb{Z}$, $R = \mathbb{Q}$ (by Bhargava–Burungale `arXiv:2611.16130`), or $R$ is any totally real number field (by `arXiv:2612.08971`).

*Proof.*
Since $R$ is a domain and $\sigma$ is injective, $A$ is a domain with degree function $\deg_x : A \setminus \{0\} \to \mathbb{N}$. Clearly $R \subseteq C_A(r_0)$ because $R$ is commutative. Conversely, suppose $f = \sum_{i=0}^n c_i x^i \in C_A(r_0)$ with $c_n \neq 0$ and $n \ge 1$.
- In case (1), $x^i r_0 = \sigma^i(r_0) x^i + (\text{terms of } x\text{-degree} < i)$, so the coefficient of $x^n$ in $f r_0 - r_0 f$ is $c_n(\sigma^n(r_0) - r_0) \neq 0$, a contradiction.
- In case (2), by the Leibniz rule $x^i r_0 = r_0 x^i + i \delta(r_0) x^{i-1} + (\text{terms of } x\text{-degree} < i - 1)$. Thus the $x^n$-term of $f r_0 - r_0 f$ cancels, and the coefficient of $x^{n-1}$ is $n c_n \delta(r_0)$, which is nonzero because $R$ is a domain of characteristic $0$, $n \ge 1$, $c_n \neq 0$, and $\delta(r_0) \neq 0$, a contradiction.

Hence $n = 0$ and $f \in R$, proving $C_A(r_0) = R$. Given any finite system of polynomial equations $P_1(y_1, \dots, y_k) = \dots = P_s(y_1, \dots, y_k) = 0$ over $R$, adjoining the $k$ linear commutation equations $y_j r_0 = r_0 y_j$ ($1 \le j \le k$) produces a system over $A$ with the exact same solution set in $R^k \subseteq A^k$. $\square$

### 2.2 Finite-Over-Center Equivalence, Section Ideals, and Azumaya-Locus Fibers (`arXiv:2612.13493`)

In `arXiv:2612.13493`, Yassine Ait Mohamed introduces the **section ideal** $I_{\mathrm{sec}}$ of an Ore extension $A = R[x; \sigma, \delta]$ (when the fixed ideal contains a regular element), characterizes it as the saturation of the commutator ideal $I_{\mathrm{comm}} = A [A, A] A$, and establishes two flagship geometric theorems in the finite-over-center regime:
- For a family of **iterated quantized Weyl algebras at a root of unity**, the central powers of normal elements generating the section ideals (for nonzero parameters over a domain) **cut out the non-Azumaya locus**, and Ait Mohamed determines the generic Brauer class, its ramification, and the semisimple quotient of every geometric central fiber.
- In **positive characteristic $p > 0$**, for a differential polynomial ring $A = R[\partial; \delta]$ defined by a nonzero restricted derivation $\delta$ of a finitely generated domain $R$, the **Azumaya locus** of $A$ is precisely the **nonvanishing locus of $\delta$**.

In these regimes, $x^\ell$ (resp. $\partial^p - \dots$) becomes central, so the naive retraction $C_A(r_0) = R$ of Theorem 2.1 fails. Instead, the Diophantine complexity is governed **exactly** by the center $Z(A)$:

**Theorem 2.2 (Exact Center Equivalence and Fiber Dichotomy for Finite-Free-over-Center Ore Extensions).**
Let $A$ be an associative ring with center $Z = Z(A)$.
1. *(Lower bound)* If $A$ is finitely generated as a $Z$-algebra by $g_1, \dots, g_r$ (in particular, if $A$ is a finitely generated $Z$-module), then $Z$ is quantifier-free definable in $A$ by $Z = \{z \in A : \bigwedge_{i=1}^r z g_i = g_i z\}$, whence $\mathrm{H10}(Z) \le_m \mathrm{H10}(A)$.
2. *(Upper bound and exact equivalence)* If $A$ is a finitely generated **free** $Z$-module of rank $d$ (with computable structure constants in $Z$), then $\mathrm{H10}(A) \le_m \mathrm{H10}(Z)$ via $d$-fold coordinate expansion, yielding the **exact many-one equivalence**
   $$\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z).$$
3. *(Application to `arXiv:2612.13493`)*
   - Let $A = R[\partial; \delta]$ be a restricted differential polynomial ring in characteristic $p > 0$ over a polynomial ring $R = K[t_1, \dots, t_n]$ ($K$ any field of characteristic $p > 0$) with $\delta = \partial/\partial t_1$ (the prototype of `arXiv:2612.13493`). Then $Z(A) = K[t_1^p, t_2, \dots, t_n, \partial^p]$ and $A$ is free of rank $p^2$ over $Z(A)$, so $\mathrm{H10}(A) \equiv_m \mathrm{H10}(K[t_1^p, t_2, \dots, t_n, \partial^p])$, which is **$\Sigma^0_1$-complete** for **every** field $K$ of characteristic $p > 0$ (by Denef's positive-characteristic polynomial theorem, even when $K$ is finite or algebraically closed).
   - Likewise, for an iterated quantized Weyl algebra $A$ at a root of unity over a domain $K$ (as in `arXiv:2612.13493`) whenever $A$ is free over its center $Z(A)$ (e.g., the quantized Weyl algebra $A_q(K)$ with $y x - q x y = 1$ at a primitive $\ell$-th root of unity $q$, where $Z(A_q) = K[x^\ell, y^\ell]$ and $A_q$ is free of rank $\ell^2$ over $Z(A_q)$), $\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z(A))$ is **$\Sigma^0_1$-complete**.
   - **Fiber collapse on both Azumaya and ramified loci**: For every maximal ideal $\mathfrak{m} \in \operatorname{Spec}(Z(A))$, the central fiber $A_{\mathfrak{m}} = A / \mathfrak{m} A$ is a finite-dimensional $\kappa(\mathfrak{m})$-algebra, so $\mathrm{H10}(A_{\mathfrak{m}}) \le_m \mathrm{H10}(\kappa(\mathfrak{m}))$. Thus whenever $\kappa(\mathfrak{m})$ is algebraically closed, real closed, or finite, $\mathrm{H10}(A_{\mathfrak{m}})$ is **decidable**—both on the Azumaya locus (cut out by the section-ideal central powers or the nonvanishing locus of $\delta$ in `arXiv:2612.13493`, where $A_{\mathfrak{m}} \otimes \overline{\kappa(\mathfrak{m})} \cong M_N(\overline{\kappa(\mathfrak{m})})$) and on the ramified locus (where $A_{\mathfrak{m}}$ has nontrivial Jacobson radical and semisimple quotient determined in `arXiv:2612.13493`).

*Proof.*
(1) Every element of $A$ is a $Z$-linear combination of words in $g_1, \dots, g_r$, so an element $z \in A$ commutes with all of $A$ if and only if $z g_i = g_i z$ for $1 \le i \le r$. Adjoining these $r$ commutation equations per variable gives a many-one reduction $\mathrm{H10}(Z) \le_m \mathrm{H10}(A)$.

(2) Fix a $Z$-basis $b_1, \dots, b_d$ of $A$ with structure constants $b_s b_t = \sum_{u=1}^d \gamma_{st}^u b_u$ ($\gamma_{st}^u \in Z$). Given a finite system of noncommutative polynomial equations in variables $X_1, \dots, X_k$ over $A$, substitute $X_j = \sum_{s=1}^d x_{j,s} b_s$ with commuting unknowns $x_{j,s} \in Z$, expand every monomial using the structure constants, and equate the coefficient of each basis element $b_u$ to $0$. This produces a finite system of commutative polynomial equations over $Z$ in $d k$ variables whose solution set in $Z^{dk}$ is in bijection with the solution set of the original system in $A^k$. Thus $\mathrm{H10}(A) \le_m \mathrm{H10}(Z)$, and combining with (1) gives $\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z)$.

(3) For $A = K[t_1, \dots, t_n][\partial; \partial/\partial t_1]$ in characteristic $p > 0$, direct computation shows $Z(A) = K[t_1^p, t_2, \dots, t_n, \partial^p]$ and $\{t_1^i \partial^j : 0 \le i, j < p\}$ is a $Z(A)$-basis of $A$ of size $p^2$. For $A_q(K) = K\langle x, y \rangle / (y x - q x y - 1)$ at a primitive $\ell$-th root of unity $q$, $Z(A_q) = K[x^\ell, y^\ell]$ (with $x^\ell, y^\ell$ algebraically independent over $K$) and $\{x^i y^j : 0 \le i, j < \ell\}$ is a $Z(A_q)$-basis of $A_q$ of size $\ell^2$. In both cases, (2) gives $\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z(A))$, and since $Z(A)$ is a polynomial ring over an integral domain $K$ in $\ge 1$ indeterminates, Denef's theorem (1978 for $\operatorname{char}(K) = 0$; 1979 for $\operatorname{char}(K) > 0$) yields $\Sigma^0_1$-completeness of $\mathrm{H10}(Z(A))$. Finally, for any maximal ideal $\mathfrak{m} \in \operatorname{Spec}(Z(A))$, $A_{\mathfrak{m}}$ is a finite-dimensional vector space over $\kappa(\mathfrak{m})$, so coordinate expansion (as in (2)) gives $\mathrm{H10}(A_{\mathfrak{m}}) \le_m \mathrm{H10}(\kappa(\mathfrak{m}))$, which is decidable for algebraically closed, real closed, or finite fields $\kappa(\mathfrak{m})$. $\square$

---

## Section 3: Laurent Phenomenon Algebras and the $\mathbb{F}_1$ / Additive-Ignition Wall

Let $\mathcal{A}$ be a **Laurent phenomenon (LP) algebra** of rank $n \ge 1$ over an integral domain $R$ with initial seed $\{(x_1, F_1), \dots, (x_n, F_n)\}$, and let $\mathcal{U}(\mathcal{A})$ be its upper LP algebra. By the Laurent phenomenon,
$$R[x_1, \dots, x_n] \;\subseteq\; \mathcal{A} \;\subseteq\; \mathcal{U}(\mathcal{A}) \;\subseteq\; R[x_1^{\pm 1}, \dots, x_n^{\pm 1}].$$
In `arXiv:2612.12820`, Wanwan Jia and Fang Li determine the unit group $\mathcal{A}^\times$, prove that all cluster variables are irreducible when all exchange polynomials are nontrivial, characterize when $\mathcal{A}$ is a unique factorization domain (UFD) through the Laurent phenomenon, and prove the UFD property for upper LP algebras when the exchange polynomials are consistent with the corresponding exchange Laurent polynomials.

### 3.1 Decidability of the Multiplicative ($\mathbb{F}_1$ / Binomial) Fragment

**Theorem 3.1 (Decidability of Multiplicative Diophantine Equations in UFD LP Algebras).**
Let $\mathcal{A}$ be an LP algebra (or upper LP algebra $\mathcal{U}(\mathcal{A})$) of rank $n \ge 1$ over an integral domain $R$, and suppose $\mathcal{A}$ is a UFD (as characterized in `arXiv:2612.12820`).
1. *(Unit group)* Every unit of $\mathcal{A}$ lies in $(R[x_1^{\pm 1}, \dots, x_n^{\pm 1}])^\times = R^\times \times \langle x_1, \dots, x_n \rangle \cong R^\times \times \mathbb{Z}^n$ (and equals $R^\times$ when all exchange polynomials are nontrivial and no variables are frozen/inverted, by `arXiv:2612.12820`). Whenever $R^\times$ is finitely generated (e.g., $R = \mathbb{Z}$, a number ring $\mathcal{O}_K$, or a finite field $\mathbb{F}_q$), $\mathcal{A}^\times$ is a finitely generated abelian group, so $\mathrm{Th}(\mathcal{A}^\times; \cdot, \{c\})$ is **decidable** and its existential fragment (binomial equations in $\mathcal{A}^\times$) is in **$\mathrm{P}$**.
2. *(Full multiplicative monoid)* Assume $R^\times$ is finitely generated (or $R = \mathbb{Q}$), and that factorization into irreducibles in $\mathcal{A}$ is effective for constants. Then the **pure multiplicative (binomial) Diophantine problem** over $\mathcal{A} \setminus \{0\}$—deciding whether a finite system of equations
   $$c_i \prod_{j=1}^k y_j^{a_{ij}} = d_i \prod_{j=1}^k y_j^{b_{ij}} \qquad (1 \le i \le s,\; c_i, d_i \in \mathcal{A} \setminus \{0\},\; a_{ij}, b_{ij} \in \mathbb{N})$$
   has a solution $(y_1, \dots, y_k) \in (\mathcal{A} \setminus \{0\})^k$—is **decidable**.

*Proof.*
(1) Since $\mathcal{A} \subseteq R[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$ and $R$ is an integral domain, $\mathcal{A}^\times \le (R[x_1^{\pm 1}, \dots, x_n^{\pm 1}])^\times = R^\times \times \mathbb{Z}^n$. If $R^\times$ is finitely generated, then every subgroup of $R^\times \times \mathbb{Z}^n$ is a finitely generated abelian group; its full first-order theory is decidable (by Szmielew's theorem / Presburger arithmetic), and finite systems of multiplicative equations reduce to linear systems over $\mathbb{Z}$ and $\mathbb{Z}/m\mathbb{Z}$, solvable in polynomial time via Smith Normal Form.

(2) Since $\mathcal{A}$ is a UFD, let $\mathcal{P}(\mathcal{A})$ be a set of representatives of associate classes of irreducibles of $\mathcal{A}$ (which by `arXiv:2612.12820` contains all cluster variables when all exchange polynomials are nontrivial). Factor the finitely many constants $c_i, d_i$ into a finite set of irreducibles $\{\pi_1, \dots, \pi_m\} \subset \mathcal{P}(\mathcal{A})$:
$$c_i = u_i \prod_{r=1}^m \pi_r^{\alpha_{i,r}}, \qquad d_i = v_i \prod_{r=1}^m \pi_r^{\beta_{i,r}} \qquad (u_i, v_i \in \mathcal{A}^\times,\; \alpha_{i,r}, \beta_{i,r} \in \mathbb{N}).$$
Any tuple $(y_1, \dots, y_k) \in (\mathcal{A} \setminus \{0\})^k$ factors uniquely as $y_j = w_j \cdot \left(\prod_{r=1}^m \pi_r^{e_{j,r}}\right) \cdot z_j$, where $w_j \in \mathcal{A}^\times$, $e_{j,r} \in \mathbb{N}$, and $z_j$ is not divisible by any $\pi_r$ ($1 \le r \le m$). By unique factorization, $(y_1, \dots, y_k)$ solves the system if and only if:
- (a) $u_i \prod_{j=1}^k w_j^{a_{ij}} = v_i \prod_{j=1}^k w_j^{b_{ij}}$ in $\mathcal{A}^\times$ for all $i$;
- (b) $\alpha_{i,r} + \sum_{j=1}^k a_{ij} e_{j,r} = \beta_{i,r} + \sum_{j=1}^k b_{ij} e_{j,r}$ in $\mathbb{N}$ for all $i, r$;
- (c) $\sum_{j=1}^k a_{ij} v_\pi(z_j) = \sum_{j=1}^k b_{ij} v_\pi(z_j)$ in $\mathbb{N}$ for all $i$ and all $\pi \in \mathcal{P}(\mathcal{A}) \setminus \{\pi_1, \dots, \pi_m\}$.

Condition (c) is always satisfied by setting $z_j = 1$ ($v_\pi(z_j) = 0$). Hence the system is solvable in $(\mathcal{A} \setminus \{0\})^k$ if and only if (a) is solvable in $\mathcal{A}^\times$ (decidable by (1); and for $R = \mathbb{Q}$, $\mathbb{Q}^\times \cong \{\pm 1\} \times \bigoplus_p \mathbb{Z}$ also reduces to the finite set of primes dividing the constants!) and (b) is solvable in $\mathbb{N}^{km}$ (a finite system of linear Diophantine equations over $\mathbb{N}$, decidable by Presburger arithmetic / integer linear programming). $\square$

### 3.2 Universal Additive Ignition for All Characteristic-0 LP Algebras

The moment we restore addition to the language (even via a single additive constant $x_1 - 1$), decidability collapses universally across the **entire** Laurent sandwich:

**Theorem 3.2 (Universal $\Sigma^0_1$-Completeness Across the Laurent Sandwich).**
Let $R$ be **any** commutative integral domain of characteristic $0$, let $n \ge 1$, and let $S$ be **any** ring satisfying
$$R[x_1] \;\subseteq\; S \;\subseteq\; R[x_1^{\pm 1}, \dots, x_n^{\pm 1}].$$
Then $\mathrm{H10}(S)$ (in the language $\{+, \cdot, 0, 1, x_1\}$) is **$\Sigma^0_1$-complete**. In particular, $\mathrm{H10}(\mathcal{A})$, $\mathrm{H10}(\mathcal{L}(\mathcal{A}))$, and $\mathrm{H10}(\mathcal{U}(\mathcal{A}))$ are **$\Sigma^0_1$-complete** for **every** LP algebra $\mathcal{A}$, lower bound $\mathcal{L}(\mathcal{A})$, and upper LP algebra $\mathcal{U}(\mathcal{A})$ of rank $n \ge 1$ over any integral domain $R$ of characteristic $0$ (including $R = \mathbb{Z}, \mathbb{Q}, \mathbb{R}, \mathbb{C}$).

*Proof.*
Let $L := \operatorname{Frac}(R)(x_2, \dots, x_n)$, so $S \subseteq R[x_1^{\pm 1}, \dots, x_n^{\pm 1}] \subseteq L[x_1, x_1^{-1}]$. Consider the **$x_1$-ramified Pell equation**
$$X^2 - x_1(x_1 - 1) Y^2 = 1. \tag{$\star$}$$

**Step 1 (Elimination of poles at $x_1 = 0$).** Let $(X, Y) \in L[x_1, x_1^{-1}]^2$ be any solution to $(\star)$, and let $v_0 : L(x_1)^\times \to \mathbb{Z}$ be the $x_1$-adic valuation (order of vanishing at $x_1 = 0$). Since $v_0(x_1(x_1 - 1)) = 1$, we have
$$v_0(X^2) = 2 v_0(X) \in 2\mathbb{Z}, \qquad v_0\big(x_1(x_1 - 1) Y^2\big) = 1 + 2 v_0(Y) \in 2\mathbb{Z} + 1$$
(whenever $X, Y \neq 0$). Because an even integer and an odd integer can never be equal, the strong triangle inequality gives
$$0 = v_0(1) = v_0\big(X^2 - x_1(x_1 - 1) Y^2\big) = \min\big(2 v_0(X),\; 1 + 2 v_0(Y)\big).$$
Hence $2 v_0(X) \ge 0$ and $1 + 2 v_0(Y) \ge 0$, which forces $v_0(X) \ge 0$ and $v_0(Y) \ge 0$. Therefore **every** solution $(X, Y) \in L[x_1, x_1^{-1}]^2$ to $(\star)$ automatically lies in $L[x_1]^2$!

**Step 2 (Classification of solutions in $L[x_1]^2$).** Define the sequence $(X_m, Y_m) \in \mathbb{Z}[x_1]^2$ ($m \in \mathbb{Z}$) by
$$X_m + Y_m \sqrt{x_1(x_1 - 1)} := \big((2 x_1 - 1) + 2 \sqrt{x_1(x_1 - 1)}\big)^m.$$
Since $(2x_1 - 1)^2 - 4 x_1(x_1 - 1) = 1$, every $(\pm X_m, \pm Y_m)$ solves $(\star)$ and lies in $\mathbb{Z}[x_1]^2 \subseteq S^2$. We claim that **every** solution $(X, Y) \in L[x_1]^2$ to $(\star)$ has the form $(X, Y) = (\pm X_m, \pm Y_m)$ for some $m \in \mathbb{Z}$.

Indeed, let $(X, Y) \in L[x_1]^2$ solve $(\star)$. If $Y = 0$, then $X^2 = 1 \implies X = \pm 1 = \pm X_0$. Otherwise, $\deg_{x_1}(X) = \deg_{x_1}(Y) + 1 \ge 1$. In the Laurent series field $L((x_1^{-1}))$, choose the branch $\sqrt{x_1(x_1 - 1)} = x_1 - \frac{1}{2} - \frac{1}{8} x_1^{-1} - \cdots$. Comparing leading coefficients in $X^2 = x_1(x_1 - 1) Y^2 + 1$ shows that $X$ and $Y$ have leading coefficients $a, b \in L^\times$ with $a^2 = b^2$, i.e., $a = \pm b$. Replacing $(X, Y)$ by $(X, -Y)$ if necessary, we may assume $a = b$. Then multiplying $X + Y \sqrt{x_1(x_1 - 1)}$ by the inverse fundamental unit $(2 x_1 - 1) - 2 \sqrt{x_1(x_1 - 1)}$ produces a new solution $(X', Y') \in L[x_1]^2$ with
$$X' = (2 x_1 - 1) X - 2 x_1(x_1 - 1) Y, \qquad Y' = -2 X + (2 x_1 - 1) Y.$$
Since $a = b$, the leading terms of $Y'$ are $(-2 a + 2 a) x_1^{\deg X} = 0$, so $\deg_{x_1}(Y') < \deg_{x_1}(Y)$ and hence $\deg_{x_1}(X') < \deg_{x_1}(X)$. By induction on $\deg_{x_1}(X)$, we reach $Y = 0$, proving the claim.

**Step 3 (Evaluation at $x_1 = 1$ and existential interpretation of $\mathbb{Z}$).** From the recurrence
$$X_{m+1} = (2 x_1 - 1) X_m + 2 x_1(x_1 - 1) Y_m, \qquad Y_{m+1} = 2 X_m + (2 x_1 - 1) Y_m$$
with $(X_0, Y_0) = (1, 0)$, evaluating at $x_1 = 1$ gives $X_m(1) = 1$ and $Y_{m+1}(1) = 2 + Y_m(1)$, whence
$$Y_m(1) = 2 m \qquad (\forall m \in \mathbb{Z}).$$
Let $\mathrm{ev}_1 : R[x_1^{\pm 1}, \dots, x_n^{\pm 1}] \to R[x_2^{\pm 1}, \dots, x_n^{\pm 1}]$ be the ring homomorphism setting $x_1 = 1$ (whose restriction to $S$ maps $x_1 - 1$ to $0$). Define the positive-existential predicate on $S$:
$$\mathrm{Int}(z) \;:\Longleftrightarrow\; \exists X, Y, W \in S,\quad X^2 - x_1(x_1 - 1) Y^2 = 1 \;\wedge\; Y - 2 z = (x_1 - 1) W.$$
- If $\mathrm{Int}(z)$ holds in $S$, then by Steps 1–2 we have $Y = \pm Y_m$ for some $m \in \mathbb{Z}$. Applying $\mathrm{ev}_1$ to $Y - 2 z = (x_1 - 1) W$ yields $\pm 2 m - 2 \mathrm{ev}_1(z) = 0$; since $\operatorname{char}(R) = 0$, $\mathrm{ev}_1(z) = \pm m \in \mathbb{Z}$.
- Conversely, for every $m \in \mathbb{Z} \subseteq S$, $Y_m(x_1) - 2 m \in \mathbb{Z}[x_1]$ vanishes at $x_1 = 1$, so $Y_m(x_1) - 2 m = (x_1 - 1) W$ for some $W \in \mathbb{Z}[x_1] \subseteq S$, and $(X_m, Y_m, W)$ witnesses $\mathrm{Int}(m)$ in $S$.

Finally, for any polynomial $P(z_1, \dots, z_r) \in \mathbb{Z}[z_1, \dots, z_r]$, the system
$$\exists z_1, \dots, z_r, W_0 \in S,\quad \bigwedge_{j=1}^r \mathrm{Int}(z_j) \;\wedge\; P(z_1, \dots, z_r) = (x_1 - 1) W_0$$
has a solution in $S$ if and only if $P(m_1, \dots, m_r) = 0$ has a solution in $\mathbb{Z}^r$: given $m_j \in \mathbb{Z}$ with $P(m_1, \dots, m_r) = 0$, take $z_j = m_j \in S$ and $W_0 = 0$; conversely, given a solution in $S$, setting $m_j := \mathrm{ev}_1(z_j) \in \mathbb{Z}$ and applying $\mathrm{ev}_1$ yields $P(m_1, \dots, m_r) = \mathrm{ev}_1(P(z_1, \dots, z_r)) = 0$. By MRDP, $\mathrm{H10}(S)$ is $\Sigma^0_1$-complete. $\square$

---

## Section 4: Coxeter Polynomials of Selfinjective and Gentle Algebras and Orbit-Hitting Decidability

In `arXiv:2612.13243`, Andrzej Mróz develops a general framework for the **Coxeter polynomial** $\chi_\Lambda(t) = \det(t I - \Phi_\Lambda)$ of a finite-dimensional Gorenstein algebra $\Lambda$ (via its factorization into singular and numerical parts) and proves two structural theorems:
1. The Coxeter polynomial of **any selfinjective algebra** is a **product of cyclotomic polynomials** (and is either palindromic or antipalindromic).
2. The **singular Coxeter polynomial** of **any gentle algebra** has the form $(t - 1)^c$.

We show that both theorems place the corresponding Coxeter transformations strictly inside the **quasi-unipotent** (polynomial-growth) stratum, completely bypassing the exponential Skolem problem:

**Theorem 4.1 (Unconditional Decidability of Coxeter Orbit-Hitting for Selfinjective and Singular-Gentle Algebras).**
Let $\Lambda$ be a finite-dimensional selfinjective algebra with Coxeter transformation $\Phi_\Lambda \in \operatorname{GL}_n(\mathbb{Z})$ ($n = \operatorname{rank} K_0(\Lambda)$), or let $\Phi_\Lambda^{\mathrm{sing}} \in \operatorname{GL}_c(\mathbb{Z})$ be the singular Coxeter transformation of a gentle algebra. Then:
1. There exists an explicit integer $M \ge 1$ ($M = 1$ in the singular-gentle case) such that $\Phi^M = I + N$ is **unipotent** ($N \in M_n(\mathbb{Z})$ nilpotent, $N^n = 0$).
2. For every initial vector $v \in \mathbb{Q}^n$ and every $\mathbb{Q}$-algebraic variety $V = \{x \in \mathbb{A}^n : P_1(x) = \dots = P_s(x) = 0\}$ ($P_i \in \mathbb{Q}[x_1, \dots, x_n]$), the **Coxeter orbit-hitting problem**
   $$\exists k \in \mathbb{Z} \quad (\text{or } \exists k \in \mathbb{N}),\qquad \Phi^k(v) \in V$$
   is **unconditionally decidable** (and decidable in polynomial time for fixed $M$ and $V$ a rational affine subspace).

*Proof.*
(1) For a selfinjective algebra $\Lambda$, by Mróz (`arXiv:2612.13243`), $\chi_\Lambda(t) = \prod_{i=1}^\ell \Phi_{d_i}(t)^{e_i}$ is a product of cyclotomic polynomials. Setting $M := \operatorname{lcm}(d_1, \dots, d_\ell) \ge 1$, every eigenvalue of $\Phi_\Lambda^M$ in $\overline{\mathbb{Q}}$ equals $1$, so $N := \Phi_\Lambda^M - I \in M_n(\mathbb{Z})$ is nilpotent ($N^n = 0$). For the singular Coxeter transformation of a gentle algebra, by Mróz (`arXiv:2612.13243`), $\chi_\Lambda^{\mathrm{sing}}(t) = (t - 1)^c$, so $M = 1$ and $N = \Phi_\Lambda^{\mathrm{sing}} - I$ is already nilpotent.

(2) Partition $k \in \mathbb{Z}$ (resp. $k \in \mathbb{N}$) into the $M$ residue classes $k = M q + r$ with $r \in \{0, 1, \dots, M - 1\}$ and $q \in \mathbb{Z}$ (resp. $q \in \mathbb{N}$). Because $N^n = 0$, the identity
$$(I + N)^q = \sum_{j=0}^{n-1} \binom{q}{j} N^j, \qquad \binom{q}{j} := \frac{q(q-1)\cdots(q-j+1)}{j!},$$
holds in $\mathbb{Q}[N]/(N^n)$ for **all** $q \in \mathbb{Z}$ (since both sides agree for all $q \ge 0$ and the right-hand side satisfies the additive law $F(q_1 + q_2) = F(q_1) F(q_2)$ as polynomials in $q_1, q_2$). Hence for each $r \in \{0, \dots, M - 1\}$,
$$w_r(q) := \Phi^{M q + r}(v) = \sum_{j=0}^{n-1} \binom{q}{j} N^j \Phi^r(v) \in \mathbb{Q}[q]^n$$
is an explicit vector of univariate polynomials in $q$ of degree $\le n - 1$. Substituting $w_r(q)$ into $P_1, \dots, P_s$ yields univariate polynomials $Q_{r,i}(q) := P_i(w_r(q)) \in \mathbb{Q}[q]$.

For each $r$, if all $Q_{r,i}(q)$ are identically zero, then every $q \in \mathbb{Z}$ (and $q \in \mathbb{N}$) is a solution. Otherwise, at least one $Q_{r,i}(q)$ is a nonzero univariate polynomial over $\mathbb{Q}$, whose integer roots can be completely enumerated (using the rational root test / Cauchy's root bound) and tested against the remaining $Q_{r,j}(q) = 0$. Checking all $r \in \{0, \dots, M - 1\}$ decides existence of $k \in \mathbb{Z}$ (or $k \in \mathbb{N}$) unconditionally. $\square$

---

## Open Questions

1. **Trivial-socle rank-$2$ free-abelian skew braces.** Does there exist a (necessarily one-sided, by Corollary 1.3) skew brace $(A, +, \circ)$ with $(A, +) \cong \mathbb{Z}^2$ and $\operatorname{Soc}(A) = \{0\}$ (equivalently, a regular subgroup of $\mathbb{Z}^2 \rtimes \operatorname{GL}_2(\mathbb{Z})$ intersecting $\mathbb{Z}^2 \times \{I\}$ trivially)? If so, is its coupled existential theory $\mathrm{Th}_\exists(A; +, \circ, \{c\})$ always $\Sigma^0_1$-complete?
2. **Characteristic-$p$ Laurent sandwich.** Theorem 3.2 uses the $x_1$-ramified Pell equation $X^2 - x_1(x_1 - 1)Y^2 = 1$ in characteristic $0$. Does $\mathrm{H10}(S)$ remain $\Sigma^0_1$-complete for every ring $S$ with $R[x_1] \subseteq S \subseteq R[x_1^{\pm 1}, \dots, x_n^{\pm 1}]$ when $R$ is an integral domain of positive characteristic $p > 0$ (e.g., via an $x_1$-ramified Artin–Schreier / Frobenius-Pell construction)?
3. **Non-free finite-over-center Ore extensions.** Theorem 2.2 proves $\mathrm{H10}(A) \equiv_m \mathrm{H10}(Z(A))$ when $A$ is a finitely generated *free* $Z(A)$-module. Does the upper bound $\mathrm{H10}(A) \le_m \mathrm{H10}(Z(A))$ extend uniformly when $A$ is merely finitely generated *projective* (or finitely generated torsion-free) over $Z(A)$, as occurs globally over non-trivial Picard groups in `arXiv:2612.13493`?
4. **Numerical Coxeter part of gentle algebras.** By `arXiv:2612.13243`, the singular Coxeter part of a gentle algebra is unipotent, while the numerical part can have non-cyclotomic eigenvalues (hyperbolic / Pisot-Salem growth). For gentle algebras whose full Coxeter polynomial is non-cyclotomic, what is the sharpest decidability boundary for the full Coxeter orbit-hitting problem?

---

## References and Provenance

- **Ballester-Bolinches, A., Esteban-Romero, R., Kurdachenko, L. A., and Pérez-Altarriba, P.** (`arXiv:2612.12057`), *Classification of skew braces whose additive group is free abelian of rank two*.
- **Ait Mohamed, Y.** (`arXiv:2612.13493`), *Section ideals and ramification of Ore extensions*.
- **Jia, W., and Li, F.** (`arXiv:2612.12820`), *A ring-theoretic perspective on Laurent phenomenon algebras*.
- **Mróz, A.** (`arXiv:2612.13243`), *On the Coxeter polynomial of a Gorenstein algebra*.
- **Bhargava, M., and Burungale, A.** (`arXiv:2611.16130`), *$\mathbb{Z}$ is Diophantine in $\mathbb{Q}$* (house fact).
- **Totally real number fields H10** (`arXiv:2612.08971`, house fact).
- **Denef, J.** (1978), *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. Amer. Math. Soc. **242**, 391–399; **Denef, J.** (1979), *The Diophantine problem for polynomial rings of positive characteristic*, Logic Colloquium '78, North-Holland, 131–145.
- **Matiyasevich, Yu. V.** (1970), *Enumerable sets are Diophantine*, Dokl. Akad. Nauk SSSR **191**, 279–282.
