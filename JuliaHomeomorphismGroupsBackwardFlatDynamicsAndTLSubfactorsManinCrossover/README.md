# Hyperbolic Quadratic Julia-Set Homeomorphism Groups, Backward-Flat Discrete-Time Linearization, Free-Semigroup Intricacy, and Temperley–Lieb Subfactors in the Manin Decidability Hierarchy

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00874`.

---

## Overview

This note crosses four recent developments in dynamical systems, group actions, control theory, and subfactor theory with the Manin decidability hierarchy (`DynamicalMordellLangUnipotentManinCrossover`) and Hilbert's tenth problem over $\mathbb{Q}$ (`arXiv:2611.16130`):

1. **Hyperbolic quadratic Julia-set topology and homeomorphism groups (`arXiv:2612.13260`, Bruno Duchesne & Matteo Tarocchi):** classification of all hyperbolic quadratic Julia sets $J(f_c)$ up to homeomorphism via unique finite minimalist tuning decompositions of rabbits and UFOs, and structural identification of $\mathrm{Homeo}(J(f_c))$ as iterated kaleidoscopic/universal non-Archimedean Polish groups (simple except in one case, and oligomorphic iff the leftmost term is primitive).
2. **Geometric characterization of backward-flat nonlinear discrete-time systems (`arXiv:2612.13286`, Bernd Kolar, Johannes Schrotshamer & Markus Schöberl):** direct characterization of backward-flatness via a finite sequence of integrable codistributions.
3. **Dynamical intricacy and average sample complexity of free semigroup actions (`arXiv:2612.13410`, Jinna Huang, Zubiao Xiao & Yun Zhao):** definition of dynamical intricacy and average sample complexity for free semigroup actions and proof that their suprema over finite open covers equal the topological entropy of the free semigroup action.
4. **Temperley–Lieb subfactors of the hyperfinite $\mathrm{II}_1$ factor $R$ (`hexagon:2612.00874`, Teo Banica, AI-written and unaudited):** finite commuting-square constructions realizing $A_\infty$ Temperley–Lieb subfactors of $R$ at every integer index $N \ge 4$ (with rational coefficients), at every rational index $N_d = d + 1/(d-2)$ ($d \ge 4$), and at $5.04891\ldots$.

Our results establish four sharp decidability, complexity, and structural walls:

| # | Result | Complexity / Structural Law | Status / Hypotheses |
|---|---|---|---|
| **Theorem 1** | Hyperbolic quadratic Julia-set certification, real kneading decidability, oligomorphic orbit finiteness vs. multivariable polynomial fixed-point / orbit-intersection undecidability | Hyperbolicity $\mathcal{H} \cap (\mathbb{Q}+i\mathbb{Q}) \in \Sigma^0_1$; attracting period & real hyperbolic component equivalence decidable on $\mathcal{H} \cap \mathbb{Q}$; finite $n$-tuple orbit count under $\mathrm{Homeo}(J(f_c))$ when leftmost minimalist factor is primitive; multivariable rational fixed-point existence $\Sigma^0_1$-complete | Unconditional (modulo `arXiv:2612.13260` and `arXiv:2611.16130`) |
| **Theorem 2A** | Horizon & reachability collapse for algebraically backward-flat polynomial discrete-time systems | Unbounded-horizon reachability collapses to fixed horizon $T \le r+1$; semialgebraic reachability over $\mathbb{R}$ lies in $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ ($\mathrm{P}$ for affine $\Psi_x$ over $\mathbb{Q},\mathbb{R}$); rational static-inversion reachability for general polynomial $\Psi_x$ remains $\Sigma^0_1$-complete | Unconditional (modulo `arXiv:2611.16130`) |
| **Theorem 2B** | Effective algebraic-rank test for Kolar–Schrotshamer–Schöberl codistribution integrability | Generic & local backward-flatness of polynomial/rational systems over $\mathbb{Q}$ is decidable via rational-function Frobenius rank/identity checks ($\mathrm{PSPACE}$ / $\mathrm{coRP}$, $\mathrm{P}$ for fixed $n,m$) | Unconditional (modulo `arXiv:2612.13286`) |
| **Theorem 3** | Zero-intricacy $\Sigma^0_1$-completeness vs. positive-intricacy non-commuting transvection jump | Commuting unipotent actions on $\mathbb{T}^M$ (including $\Sigma^0_1$-complete $k=9/11$ systems) have supremum intricacy & sample complexity $= 0$; two non-commuting rank-$1$ transvections $A, B \in \mathrm{SL}_2(\mathbb{Z})$ on $\mathbb{T}^2$ have supremum intricacy & sample complexity $\ge \frac{1}{2}\log(3/2) > 0$ | Unconditional (modulo `arXiv:2612.13410`) |
| **Theorem 4A** | Jones-index quantization wall & rational-spectrum decidability for Temperley–Lieb bilinear-projection systems | Rational Jones spectrum below $\lambda = 4$ collapses to $\{1,2,3\}$ (Niven); rational membership in the Jones spectrum is in $\mathrm{P}$; finite-$m$ matrix/commuting-square realizability over $\mathbb{R}$ lies in $\exists\mathbb{R}$ | Unconditional |
| **Theorem 4B** | Rational-coefficient commuting-square realization of $A_\infty$ Temperley–Lieb subfactors of $R$ above $\lambda = 4$ | Every integer $N \ge 4$ (rational commuting squares), every $N_d = d + \frac{1}{d-2}$ ($d \ge 4$, accumulating at integers from above), and $5.04891\ldots$ realize $A_\infty$ Temperley–Lieb subfactors of $R$ | **Conditional on `hexagon:2612.00874`** |

---

## 1. Hyperbolic Quadratic Julia-Set Topology, Oligomorphicity, and the Multivariable Dynamical Wall (Theorem 1)

For $c \in \mathbb{C}$, let $f_c(z) = z^2 + c$ and let $J(f_c) \subset \mathbb{C}$ denote its Julia set. Recall that $f_c$ is **hyperbolic** if the orbit $\{f_c^n(0)\}_{n \ge 0}$ of the unique finite critical point $0$ either escapes to $\infty$ or converges to an attracting periodic cycle $\{z_0, \dots, z_{p-1}\} \subset \mathbb{C}$ (satisfying $f_c^p(z_0) = z_0$ and $|(f_c^p)'(z_0)| < 1$). Let $\mathcal{H} \subset \mathbb{C}$ be the hyperbolic locus.

**Theorem 1 (Unconditional modulo `arXiv:2612.13260` and `arXiv:2611.16130`).**
1. *(Effective certification of hyperbolicity and attracting period.)* The rational hyperbolic locus $\mathcal{H} \cap (\mathbb{Q} + i\mathbb{Q})$ is recursively enumerable ($\Sigma^0_1$). Moreover, there is an effective algorithm that, given any promised hyperbolic parameter $c \in \mathcal{H} \cap (\mathbb{Q} + i\mathbb{Q})$, halts and determines whether $J(f_c)$ is a Cantor set ($c \notin M$) or connected ($c \in M$), and in the latter case outputs the exact attracting period $p(c) \ge 1$ and an isolating rational disk for every point of the attracting cycle.
2. *(Decidability of hyperbolic-component equivalence on the real locus.)* Given any two promised real hyperbolic parameters $c_1, c_2 \in \mathcal{H} \cap \mathbb{Q}$, it is **decidable** whether $c_1$ and $c_2$ lie in the same hyperbolic component of the Mandelbrot set (and hence whether $f_{c_1}$ and $f_{c_2}$ have quasiconformally conjugate, topologically conjugate, and homeomorphic Julia sets).
3. *(Finite-combinatorial classification and oligomorphic orbit finiteness, via `arXiv:2612.13260`.)* By Duchesne–Tarocchi (`arXiv:2612.13260`), the homeomorphism types of connected hyperbolic quadratic Julia sets are classified by unique finite minimalist tuning decompositions over rabbits and UFOs, and $\mathrm{Homeo}(J(f_c))$ is constructed by finitely iterating the kaleidoscopic/universal group construction on dendrites or regular trees with prescribed local actions (stabilizers of countable dense subsets of endpoints). In particular, whenever the leftmost factor in the minimalist decomposition is primitive, $\mathrm{Homeo}(J(f_c))$ is an **oligomorphic** non-Archimedean Polish group (simple except in one case): for every $n \ge 1$, the diagonal action of $\mathrm{Homeo}(J(f_c))$ on $n$-tuples of the canonical countable dense set of endpoints/cut-points has only **finitely many orbits** — in sharp contrast to the rigid finite algebraic symmetry group $\mathrm{Aut}_{\mathrm{alg}}(f_c) = \{\pm \mathrm{id}\}$.
4. *(Multivariable polynomial dynamical undecidability wall.)* In contrast to (1)–(3), for polynomial endomorphisms $F : \mathbb{A}^m_{\mathbb{Q}} \to \mathbb{A}^m_{\mathbb{Q}}$ of arbitrary dimension $m \ge 1$ over $\mathbb{Q}$, deciding whether $F$ admits a **rational fixed point** ($F(x) = x$, $x \in \mathbb{Q}^m$) — or a rational periodic point of any prescribed period $p \ge 1$ — is **$\Sigma^0_1$-complete**. Combined with `DynamicalMordellLangUnipotentManinCrossover` (where orbit intersection for $k = 9$ commuting unipotent maps over $\mathbb{N}$ and $k = 11$ over $\mathbb{Z}$ with a fixed hyperplane is $\Sigma^0_1$-complete), this separates the combinatorially stratified, decidable 1D hyperbolic quadratic locus from multivariable polynomial dynamical equivalence and fixed-point/orbit problems.

### Proof

**Part 1.** Set $R(c) := \max(2, |c|) + 1 \ge 3$. For any $z \in \mathbb{C}$ with $|z| \ge R(c)$, we have
$$|f_c(z)| = |z^2 + c| \ge |z|^2 - |c| = |z|\!\left(|z| - \frac{|c|}{|z|}\right) \ge |z|(|z| - 1) \ge 2|z|,$$
so by induction $|f_c^k(z)| \ge 2^k |z| \to \infty$. Conversely, if $f_c^n(0) \to \infty$, then there exists $n \ge 1$ with $|f_c^n(0)| > R(c)$ (which is checked exactly in $\mathbb{Q}$ via $|f_c^n(0)|^2 > R(c)^2$).

By Fatou's theorem, every attracting periodic cycle of $f_c$ attracts the critical point $0$, so $f_c$ has at most one attracting cycle in $\mathbb{C}$, and $f_c$ is hyperbolic if and only if either $\exists n \ge 1 : |f_c^n(0)| > R(c)$ or $\exists p \ge 1$ such that $f_c$ has an attracting cycle of period $p$. For each candidate $p \ge 1$, writing $c = a + bi \in \mathbb{Q} + i\mathbb{Q}$ and $z = x + iy$, the condition
$$\exists (x, y) \in \mathbb{R}^2 : \quad f_c^p(x + iy) = x + iy \;\wedge\; |(f_c^p)'(x + iy)|^2 < 1$$
is an existential first-order sentence over $(\mathbb{R}, +, \cdot, <)$ with rational coefficients, hence decidable by Tarski–Seidenberg quantifier elimination. Running the escape test $|f_c^n(0)| > R(c)$ and the period-$p$ attracting-cycle test in dovetailed order $n, p = 1, 2, 3, \dots$ halts if and only if $c \in \mathcal{H}$, proving $\mathcal{H} \cap (\mathbb{Q}+i\mathbb{Q}) \in \Sigma^0_1$. When the attracting-cycle test succeeds at minimal $p$, exact real-root isolation on the zero-dimensional real algebraic set $\{f_c^p(z) = z, \, |(f_c^p)'(z)|^2 < 1\}$ produces isolating rational disks around all $p$ points of the attracting cycle.

**Part 2.** Let $c \in \mathcal{H} \cap \mathbb{Q}$. Using Part 1, we first decide whether $c \notin M$ (Cantor set; note all $c \in \mathbb{R} \setminus [-2, 1/4]$ lie in the single exterior component) or $c \in M$ with attracting period $p = p(c) \ge 1$. In the latter case, since $c \in \mathbb{R}$, the entire critical orbit $\{f_c^n(0)\}_{n \ge 0}$ lies in $\mathbb{R}$, so its limit cycle $\{z_0, \dots, z_{p-1}\}$ lies in $\mathbb{R}$. By real-root isolation, we compute disjoint rational intervals $I_0, \dots, I_{p-1}$ isolating the $p$ distinct real points of the cycle, shrunk until $f_c^p(I_j) \Subset I_j$ with $|(f_c^p)'| < 1$ on $I_j$ for all $j$ (checked via Tarski–Seidenberg). Iterating $f_c^n(0)$ until $f_c^n(0) \in I_r$ for some $r$ identifies the unique point $z_0$ of the cycle such that $f_c^{kp}(0) \to z_0$ as $k \to \infty$ (namely $z_0 = z_{(r - n) \bmod p}$), and orders the cycle dynamically as $z_j = f_c^j(z_0)$ ($0 \le j \le p-1$).

We claim that for every $1 \le j \le p-1$, $z_j \neq 0$, and the sign vector $\sigma(c) := (\mathrm{sgn}(z_1), \dots, \mathrm{sgn}(z_{p-1})) \in \{-, +\}^{p-1}$ is strictly constant on the entire real hyperbolic component $U \ni c$. Indeed, if $z_j = 0$ for some $j \in \{1, \dots, p-1\}$, then $0$ is periodic of period $p$, so $f_c^{kp}(0) = 0$ for all $k \ge 0$; taking $k \to \infty$ gives $z_0 = 0 = z_j$, contradicting that $z_0, \dots, z_{p-1}$ are the $p$ distinct points of the cycle. As $c$ varies continuously across the open real interval $U$, the attracting cycle $(z_0(c), \dots, z_{p-1}(c))$ varies continuously and $z_j(c)$ never vanishes for $1 \le j \le p-1$; hence $\sigma(c)$ is constant on $U$. At the unique postcritically finite center $c_* \in U$ (where $z_0(c_*) = 0$), $\sigma(c_*)$ is the finite kneading itinerary of $0$ under $f_{c_*}$. By Milnor–Thurston kneading theory and monotonicity of the real quadratic family (Douady–Hubbard), two real hyperbolic components are equal if and only if they have the same attracting period $p$ and the same kneading itinerary $\sigma(c)$. Since $\sigma(c)$ is effectively computable (shrinking $I_j$ until $0 \notin I_j$ for $1 \le j \le p-1$), hyperbolic-component equivalence on $\mathcal{H} \cap \mathbb{Q}$ is decidable.

**Part 3.** Direct consequence of Duchesne–Tarocchi (`arXiv:2612.13260`) together with the definition of oligomorphicity (a permutation group $G \le \mathrm{Sym}(\Omega)$ on a countable set $\Omega$ is oligomorphic iff $G$ has finitely many orbits on $\Omega^n$ for every $n \ge 1$).

**Part 4.** To show $\Sigma^0_1$-completeness of rational fixed-point existence, let $P \in \mathbb{Z}[x_1, \dots, x_m]$ be an arbitrary instance of Hilbert's tenth problem over $\mathbb{Q}$, $\mathrm{H10}(\mathbb{Q})$. Define the polynomial endomorphism $F_P : \mathbb{A}^m_{\mathbb{Q}} \to \mathbb{A}^m_{\mathbb{Q}}$ by
$$F_P(x_1, x_2, \dots, x_m) := (x_1 + P(x_1, \dots, x_m),\; x_2, \dots, x_m).$$
Then $F_P(x) = x$ for $x \in \mathbb{Q}^m$ if and only if $P(x) = 0$. For any fixed period $p \ge 1$, $F_P^p(x) = (x_1 + p P(x), x_2, \dots, x_m)$ has the exact same rational periodic points whenever $P$ does not depend on $x_1$ — or, for general $P$, embedding into $\mathbb{A}^{m+1}_{\mathbb{Q}}$ via
$$\widetilde{F}_P(x_1, \dots, x_m, y) := (x_1, \dots, x_m,\; y + P(x_1, \dots, x_m))$$
gives $\widetilde{F}_P^p(x, y) = (x, y + p P(x))$, so $\widetilde{F}_P$ has a rational periodic point of period $p$ if and only if $P(x) = 0$ has a solution in $\mathbb{Q}^m$. Since $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete by Bhargava–Burungale (`arXiv:2611.16130`), both rational fixed-point existence and rational period-$p$ point existence are $\Sigma^0_1$-complete. $\square$

---

## 2. Backward-Flat Discrete-Time Linearization Collapse and Effective Codistribution Testing (Theorems 2A & 2B)

Consider a polynomial discrete-time control system over a field $K \in \{\mathbb{Q}, \mathbb{R}\}$:
$$x_{k+1} = F(x_k, u_k), \qquad x_k \in K^n, \quad u_k \in K^m, \quad F \in K[x, u]^n.$$
Following Kolar, Schrotshamer, and Schöberl (`arXiv:2612.13286`), the system is **backward-flat** of lag order $r \ge 0$ if there exist maps $\Phi$ and $\Psi = (\Psi_x, \Psi_u)$ such that the flat output $y_k = \Phi(x_k, u_k, u_{k-1}, \dots, u_{k-q}) \in K^m$ and the state-input parameterization
$$(x_k, u_k) = \Psi(y_k, y_{k-1}, \dots, y_{k-r}) = \big(\Psi_x(y_k, \dots, y_{k-r}),\; \Psi_u(y_k, \dots, y_{k-r})\big)$$
depend only on present and past values and establish a one-to-one correspondence between system trajectories and free flat-output sequences $(y_k)_{k \in \mathbb{Z}}$. We call the system **globally polynomially backward-flat over $K$** if $\Psi_x, \Psi_u$ are polynomial maps over $K$ such that for *every* sequence $(y_k)_{k \in \mathbb{Z}} \subset K^m$, the points $(x_k, u_k) = \Psi(y_k, \dots, y_{k-r})$ satisfy $x_{k+1} = F(x_k, u_k)$ for all $k$, and every trajectory of $x_{k+1} = F(x_k, u_k)$ arises in this way.

**Theorem 2A (Horizon Collapse and the $\mathbb{R} \mid \mathbb{Q}$ Reachability Bifurcation — Unconditional modulo `arXiv:2611.16130`).**
Let $x_{k+1} = F(x_k, u_k)$ be globally polynomially backward-flat of lag order $r \ge 0$ over $K \in \{\mathbb{Q}, \mathbb{R}\}$ with parameterization $\Psi = (\Psi_x, \Psi_u)$.
1. *(Universal $(r+1)$-step horizon collapse.)* For any initial state $x_0 \in \operatorname{im}(\Psi_x) \subset K^n$ and any target subset $V \subset K^n$, there exists a finite horizon $T \ge 0$ and a control sequence $(u_0, \dots, u_{T-1}) \in (K^m)^T$ steering $x_0$ into $V$ if and only if there exists such a control sequence of length **$T \le r + 1$**. Moreover, if $V \cap \operatorname{im}(\Psi_x) \neq \emptyset$, then $V$ is reachable from every $x_0 \in \operatorname{im}(\Psi_x)$ in **exact horizon $T = r + 1$**.
2. *(Semialgebraic reachability collapse over $\mathbb{R}$.)* For $K = \mathbb{R}$ and any semialgebraic target set $V \subset \mathbb{R}^n$, unbounded-horizon reachability ($\exists T \ge 0, \exists u_0, \dots, u_{T-1} \in \mathbb{R}^m : x_T \in V$) is decidable in **$\exists\mathbb{R} \subseteq \mathrm{PSPACE}$** (and in **$\mathrm{P}$** when $m, r$ and the degree of $\Psi_x, V$ are fixed).
3. *(Affine-parameterization collapse over $\mathbb{Q}$ vs. $\Sigma^0_1$-completeness for general polynomial $\Psi_x$.)*
   - If $\Psi_x : \mathbb{Q}^{(r+1)m} \to \mathbb{Q}^n$ is affine-linear (which includes all static feedback linearizable polynomial systems in Brunovský normal form) and $V \subset \mathbb{Q}^n$ is an affine subspace, then unbounded-horizon reachability over $\mathbb{Q}$ is decidable in **$\mathrm{P}$** (Gaussian elimination).
   - Conversely, even at **state dimension $n = 1$, lag $r = 1$**, and with the **fixed target $V = \{0\} \subset \mathbb{Q}$**, unbounded-horizon reachability over $\mathbb{Q}$ for globally polynomially backward-flat systems is **$\Sigma^0_1$-complete**.

### Proof

**Part 1.** Suppose $x_0 \in \operatorname{im}(\Psi_x)$ and $x_* \in V \cap \operatorname{im}(\Psi_x)$. Pick flat-output tuples $(y_0, y_{-1}, \dots, y_{-r}) \in (K^m)^{r+1}$ and $(y_*, y_{*-1}, \dots, y_{*-r}) \in (K^m)^{r+1}$ such that
$$\Psi_x(y_0, y_{-1}, \dots, y_{-r}) = x_0, \qquad \Psi_x(y_*, y_{*-1}, \dots, y_{*-r}) = x_*.$$
Define the free flat-output sequence on indices $-r, \dots, r+1$ by concatenating the two blocks:
$$(y_{-r}, \dots, y_0,\; y_1, \dots, y_{r+1}) := (y_{-r}, \dots, y_0,\; y_{*-r}, \dots, y_*).$$
Since the blocks $(y_{-r}, \dots, y_0)$ and $(y_1, \dots, y_{r+1})$ have disjoint index sets, this defines a valid flat-output trajectory. Setting $u_k := \Psi_u(y_k, \dots, y_{k-r})$ for $k = 0, 1, \dots, r$, the backward-flatness property $x_{k+1} = F(x_k, u_k)$ guarantees that the resulting state trajectory starts at $\Psi_x(y_0, \dots, y_{-r}) = x_0$ and reaches
$$x_{r+1} = \Psi_x(y_{r+1}, \dots, y_1) = \Psi_x(y_*, \dots, y_{*-r}) = x_* \in V$$
at step $T = r + 1$. Conversely, if $x_T \in V$ for *some* $T \ge 0$, then either $T \le r$ (already bounded by $r+1$) or $T \ge r+1$, in which case $x_T \in V \cap \operatorname{im}(\Psi_x)$ and the splicing above reaches $x_T$ in $r+1$ steps.

**Part 2.** By Part 1, for $x_0 \in \operatorname{im}(\Psi_x)$, unbounded-horizon reachability of a semialgebraic set $V \subset \mathbb{R}^n$ is equivalent to the disjunction over $T \in \{0, 1, \dots, r+1\}$ of the existential first-order real formula
$$\exists (y_{-r}, \dots, y_T) \in (\mathbb{R}^m)^{r+1+T} : \quad \Psi_x(y_0, \dots, y_{-r}) = x_0 \;\wedge\; \Psi_x(y_T, \dots, y_{T-r}) \in V.$$
(In fact, for $T = r+1$ the two tuples decouple completely, reducing to $\exists (z_0, \dots, z_r) \in (\mathbb{R}^m)^{r+1} : \Psi_x(z_0, \dots, z_r) \in V$ once $x_0 \in \operatorname{im}(\Psi_x)$ is known.) Each disjunct is an existential sentence in the theory of the reals of polynomial size, placing the problem in $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$ (and in $\mathrm{P}$ for fixed variable count and degree by Basu–Pollack–Roy).

**Part 3.** If $\Psi_x$ is affine-linear and $V = \{Ax = b\}$ is an affine subspace over $\mathbb{Q}$, each disjunct $T \in \{0, \dots, r+1\}$ is a linear system over $\mathbb{Q}$, decidable in $\mathrm{P}$.

For the $\Sigma^0_1$-completeness lower bound at $n = 1, r = 1$, let $P \in \mathbb{Z}[u_1, \dots, u_m]$ be an arbitrary instance of $\mathrm{H10}(\mathbb{Q})$ (`arXiv:2611.16130`). Consider the $1$-state, $m$-input polynomial discrete-time system
$$x_{k+1} = F(x_k, u_k) := P(u_k) \qquad (x_k \in \mathbb{Q},\; u_k \in \mathbb{Q}^m).$$
With flat output $y_k := u_k \in \mathbb{Q}^m$, the state-input parameterization
$$x_k = \Psi_x(y_k, y_{k-1}) := P(y_{k-1}), \qquad u_k = \Psi_u(y_k, y_{k-1}) := y_k$$
depends only on present and past values of $y_k$, so the system is globally polynomially backward-flat of lag order $r = 1$. Starting from $x_0 = P(0)$ (realized by $y_{-1} = 0$), the target $V = \{0\} \subset \mathbb{Q}$ is reachable at some horizon $T \ge 1$ if and only if there exists $u \in \mathbb{Q}^m$ with $P(u) = 0$. Since $\mathrm{H10}(\mathbb{Q})$ is $\Sigma^0_1$-complete (`arXiv:2611.16130`), unbounded-horizon reachability over $\mathbb{Q}$ for globally polynomially backward-flat systems (even with $n = 1$, lag $r = 1$, and target $V = \{0\}$) is $\Sigma^0_1$-complete. $\square$

Now we connect Kolar–Schrotshamer–Schöberl's geometric criterion (`arXiv:2612.13286`) to an effective algebraic decision procedure.

**Theorem 2B (Effective Algebraic-Rank Test for Backward-Flatness — Unconditional modulo `arXiv:2612.13286`).**
Let $x_{k+1} = F(x_k, u_k)$ be a polynomial (or rational) discrete-time system with $F \in \mathbb{Q}(x, u)^n$, $x \in \mathbb{R}^n$, $u \in \mathbb{R}^m$.
1. *(Generic backward-flatness is decidable.)* By `arXiv:2612.13286`, backward-flatness on an open regular domain is characterized by a finite descending sequence of codistributions $\Omega_0 \supset \Omega_1 \supset \dots \supset \Omega_{\bar{k}}$ (constructed algebraically via pullbacks and intersections of differentials along $F$) being **Frobenius-integrable** at each step and terminating at $\{0\}$. Over the rational function field $\mathcal{K} = \mathbb{Q}(x, u, \dots)$, each $\Omega_j$ is spanned by an explicitly computable finite basis of rational $1$-forms $\omega_1^{(j)}, \dots, \omega_{s_j}^{(j)} \in \Omega^1_{\mathcal{K}/\mathbb{Q}}$. Consequently, **generic backward-flatness** (holding on a non-empty Zariski-open subset of $\mathbb{R}^n \times \mathbb{R}^m$) is **decidable** via a finite sequence of linear-algebraic rank computations and polynomial identity tests over $\mathcal{K}$ (in $\mathrm{PSPACE}$ / $\mathrm{coRP}$, and in $\mathrm{P}$ for fixed $n, m$ and bounded degree).
2. *(Local backward-flatness at a rational equilibrium.)* Given a rational point $(x_0, u_0) \in \mathbb{Q}^n \times \mathbb{Q}^m$ where $F$ is defined, local backward-flatness in a neighborhood of $(x_0, u_0)$ (under the constant-rank regularity hypotheses of `arXiv:2612.13286`) is decidable by verifying that the generic maximal minors realizing $\mathrm{rank}_{\mathcal{K}}(\Omega_j)$ do not vanish at $(x_0, u_0)$ together with the Frobenius integrability identities of Part 1.

### Proof

In the exterior algebra $\Lambda^\bullet \Omega^1_{\mathcal{K}/\mathbb{Q}}$ over the rational function field $\mathcal{K}$ in finitely many state/input jet variables, the operations constructing the codistribution sequence $\Omega_0 \supset \Omega_1 \supset \dots \supset \Omega_{\bar{k}}$ of `arXiv:2612.13286` (differentials $dF_i$, pullbacks along $F$, projections, and intersections of $\mathcal{K}$-subspaces of $\Omega^1_{\mathcal{K}/\mathbb{Q}}$) are all finite linear-algebraic operations over $\mathcal{K}$ on the Jacobian matrices of $F$ and its shifts, terminating in at most $n + m$ steps because $\dim_{\mathcal{K}} \Omega_{j+1} < \dim_{\mathcal{K}} \Omega_j$ strictly until stabilization.

Given a computed $\mathcal{K}$-basis $\{\omega_1, \dots, \omega_s\}$ of $\Omega_j$, the Frobenius integrability condition states that for each $a \in \{1, \dots, s\}$,
$$d\omega_a \wedge \omega_1 \wedge \dots \wedge \omega_s = 0 \qquad \text{in } \Lambda^{s+2} \Omega^1_{\mathcal{K}/\mathbb{Q}}.$$
Expanding each $\omega_a$ in coordinate differentials $dz_1, \dots, dz_N$ with rational-function coefficients in $\mathcal{K}$, the exterior derivative $d\omega_a$ and wedge product $d\omega_a \wedge \omega_1 \wedge \dots \wedge \omega_s$ have rational-function coefficients whose simultaneous vanishing is equivalent to a finite system of polynomial identities over $\mathbb{Q}$ (equivalently, testing whether the rank of the matrix with rows $\omega_1, \dots, \omega_s$ and the $(s+2)$-form wedge coefficients vanishes identically over $\mathcal{K}$). Since polynomial identity testing over $\mathbb{Q}(z_1, \dots, z_N)$ is decidable (in $\mathrm{coRP}$ by Schwartz–Zippel, and deterministically in $\mathrm{PSPACE}$ via clearing denominators and expanding, or in $\mathrm{P}$ for fixed $n, m$ and degree), generic backward-flatness is decidable. For local regularity at $(x_0, u_0) \in \mathbb{Q}^n \times \mathbb{Q}^m$, evaluating the denominators and chosen maximal-rank minors of each $\Omega_j$ at $(x_0, u_0)$ certifies constant rank on a Zariski-open neighborhood of $(x_0, u_0)$, where Frobenius integrability holds identically. $\square$

---

## 3. Dynamical Intricacy and Average Sample Complexity of Free Semigroup Actions vs. Commuting Unipotent Undecidability (Theorem 3)

Let $(X, d)$ be a compact metric space and let $G = \langle f_0, \dots, f_{k-1} \rangle^+$ be a free semigroup generated by $k$ continuous self-maps $f_0, \dots, f_{k-1} : X \to X$. For a word $w = i_0 i_1 \cdots i_{n-1} \in \{0, \dots, k-1\}^n$ of length $n$, write $f_{w|_j} := f_{i_{j-1}} \circ \dots \circ f_{i_0}$ ($f_{w|_0} = \mathrm{id}_X$), define the Bowen metric
$$d_w(x, y) := \max_{0 \le j \le n} d(f_{w|_j}(x), f_{w|_j}(y)),$$
and let $s(w, \varepsilon)$ denote the minimal cardinality of a $(w, \varepsilon)$-spanning set of $(X, d_w)$. The (Bufetov) topological entropy of the free semigroup action $G$ is
$$h_{\mathrm{top}}(G) := \lim_{\varepsilon \to 0^+} \limsup_{n \to \infty} \frac{1}{n} \log \left(\frac{1}{k^n} \sum_{|w| = n} s(w, \varepsilon)\right).$$
Huang, Xiao, and Zhao (`arXiv:2612.13410`) introduce the **dynamical intricacy** $\mathrm{Int}(G, \mathcal{U})$ and **average sample complexity** $\mathrm{ASC}(G, \mathcal{U})$ of a finite open cover $\mathcal{U}$ under a free semigroup action $G$, prove that their defining limits exist, and establish the exact variational identity
$$\sup_{\mathcal{U}} \mathrm{Int}(G, \mathcal{U}) = \sup_{\mathcal{U}} \mathrm{ASC}(G, \mathcal{U}) = h_{\mathrm{top}}(G).$$

We now cross this theorem with the commuting-unipotent undecidability wall of `DynamicalMordellLangUnipotentManinCrossover`.

**Theorem 3 (Zero-Intricacy Undecidability vs. Positive-Intricacy Non-Commuting Transvection Jump — Unconditional modulo `arXiv:2612.13410`).**
1. *(Zero intricacy and zero sample complexity on the $\Sigma^0_1$-complete commuting unipotent locus.)* Let $U_1, \dots, U_k \in \mathrm{UT}_M(\mathbb{Z})$ be *any* $k$-tuple of commuting unipotent integer matrices (with joint nilpotency index $c \le M$), acting by algebraic group automorphisms on the compact $M$-torus $\mathbb{T}^M = \mathbb{R}^M / \mathbb{Z}^M$. Then for every $\varepsilon > 0$ and every word $w \in \{1, \dots, k\}^n$,
   $$s(w, \varepsilon) = O_{\varepsilon, U_1, \dots, U_k}\!\left(n^{M(c-1)}\right),$$
   and hence $h_{\mathrm{top}}(\langle U_1, \dots, U_k \rangle^+) = 0$ (under both Bufetov's average-over-words entropy and Biś's max-over-words entropy). By `arXiv:2612.13410`,
   $$\sup_{\mathcal{U}} \mathrm{Int}(\langle U_1, \dots, U_k \rangle^+, \mathcal{U}) = \sup_{\mathcal{U}} \mathrm{ASC}(\langle U_1, \dots, U_k \rangle^+, \mathcal{U}) = 0.$$
   In particular, combining with `DynamicalMordellLangUnipotentManinCrossover` (Theorem 1), **$\Sigma^0_1$-complete orbit-intersection undecidability occurs at $k = 9$ (over $\mathbb{N}$) and $k = 11$ (over $\mathbb{Z}$) with identically zero dynamical intricacy and identically zero average sample complexity**.
2. *(Sharp positive-intricacy jump at $k = 2$ non-commuting rank-$1$ transvections.)* Consider the two **rank-$1$ unipotent transvections**
   $$A = \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}, \qquad B = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix} \in \mathrm{SL}_2(\mathbb{Z})$$
   acting on $\mathbb{T}^2 = \mathbb{R}^2 / \mathbb{Z}^2$. Individually, $\langle A \rangle^+$ and $\langle B \rangle^+$ each have topological entropy, supremum intricacy, and supremum average sample complexity equal to $0$. Yet for the free semigroup action $G = \langle A, B \rangle^+$ on $\mathbb{T}^2$,
   $$\sup_{\mathcal{U}} \mathrm{Int}(G, \mathcal{U}) = \sup_{\mathcal{U}} \mathrm{ASC}(G, \mathcal{U}) = h_{\mathrm{top}}(G) \ge \frac{1}{2}\log\!\left(\frac{3}{2}\right) > 0.2027 > 0.$$
3. *(Orthogonality of intricacy and Diophantine undecidability.)* Together with the Rank $1 \mid 2$ commuting transvection decidability theorem of `DynamicalMordellLangUnipotentManinCrossover`, Parts 1 and 2 establish a three-regime separation for unipotent toral actions:
   - *Commuting rank-$1$ transvections (any $k$):* intricacy $= 0$, orbit intersection decidable.
   - *Commuting rank-$2$ unipotent bireflections ($k \ge 9$):* intricacy $= 0$, orbit intersection $\Sigma^0_1$-complete.
   - *Non-commuting rank-$1$ transvections ($k = 2$, $M = 2$):* intricacy $\ge \frac{1}{2}\log(3/2) > 0$ (exponential sample complexity), even though every single generator has intricacy $0$.

### Proof

**Part 1.** Write $U_r = I + N_r$ ($1 \le r \le k$), where $N_1, \dots, N_k$ commute and every product of $c$ matrices from $\{N_1, \dots, N_k\}$ vanishes. For any word $w \in \{1, \dots, k\}^n$ and any prefix $w|_j$ ($0 \le j \le n$), commutativity implies $U_{w|_j} = U_1^{a_1} \cdots U_k^{a_k}$ with $a_1 + \dots + a_k = j \le n$. Expanding $(I + N_r)^{a_r} = \sum_{e_r = 0}^{c-1} \binom{a_r}{e_r} N_r^{e_r}$ yields
$$\|U_{w|_j}\|_2 \le \sum_{e_1 + \dots + e_k \le c-1} \binom{n}{e_1}\cdots\binom{n}{e_k} \|N_1^{e_1} \cdots N_k^{e_k}\|_2 \le C n^{c-1}$$
for a constant $C \ge 1$ depending only on $U_1, \dots, U_k$ (independent of $w, j, n$). Therefore, for any $x, y \in \mathbb{T}^M$, if $d(x, y) < \varepsilon / (C n^{c-1})$ then $d(U_{w|_j} x, U_{w|_j} y) \le \|U_{w|_j}\|_2 \, d(x, y) < \varepsilon$ for all $0 \le j \le n$, i.e., $d_w(x, y) < \varepsilon$. A standard $\delta$-grid on $\mathbb{T}^M$ with $\delta = \varepsilon / (2\sqrt{M} C n^{c-1})$ has cardinality $O_{\varepsilon}(n^{M(c-1)})$ and is $(w, \varepsilon)$-spanning for every word $w$ of length $n$. Hence
$$0 \le \frac{1}{n}\log\!\left(\frac{1}{k^n}\sum_{|w|=n} s(w, \varepsilon)\right) \le \frac{1}{n}\log\!\left(\max_{|w|=n} s(w, \varepsilon)\right) \le \frac{M(c-1)\log n + O_\varepsilon(1)}{n} \xrightarrow{n \to \infty} 0.$$
Applying `arXiv:2612.13410` gives $\sup_{\mathcal{U}} \mathrm{Int}(G, \mathcal{U}) = \sup_{\mathcal{U}} \mathrm{ASC}(G, \mathcal{U}) = h_{\mathrm{top}}(G) = 0$.

**Part 2.** Individually, $A$ and $B$ are unipotent ($c = 2$), so Part 1 gives $h_{\mathrm{top}}(\langle A \rangle^+) = h_{\mathrm{top}}(\langle B \rangle^+) = 0$. Now consider $G = \langle A, B \rangle^+$ on $\mathbb{T}^2$ with the flat Euclidean quotient metric $d$. Note that
$$\|A\|_2 = \|B\|_2 = 1 + \sqrt{2} < 3, \qquad AB = \begin{pmatrix} 5 & 2 \\ 2 & 1 \end{pmatrix}.$$
Fix any $\varepsilon \in (0, 1/12)$, any word $w = g_{i_0} \cdots g_{i_{n-1}} \in \{A, B\}^n$, and let $M_j := g_{i_{j-1}} \cdots g_{i_0} \in \mathrm{SL}_2(\mathbb{Z})$ ($0 \le j \le n$, $M_n = M_w$). We claim that for any $x \in \mathbb{T}^2$ with lift $\tilde{x} \in \mathbb{R}^2$, every $y \in B_w(x, \varepsilon) := \{y \in \mathbb{T}^2 : d_w(x, y) < \varepsilon\}$ has a unique lift $\tilde{y} \in \mathbb{R}^2$ with $\|\tilde{y} - \tilde{x}\|_2 < \varepsilon$ and that this lift satisfies $\|M_j(\tilde{y} - \tilde{x})\|_2 < \varepsilon$ for all $0 \le j \le n$. Indeed, this holds at $j = 0$; assuming $\|M_j(\tilde{y} - \tilde{x})\|_2 < \varepsilon$, we have
$$\|M_{j+1}(\tilde{y} - \tilde{x})\|_2 \le \|g_{i_j}\|_2 \, \|M_j(\tilde{y} - \tilde{x})\|_2 < 3\varepsilon < \frac{1}{4}.$$
For any nonzero lattice vector $v \in \mathbb{Z}^2 \setminus \{0\}$, $\|M_{j+1}(\tilde{y} - \tilde{x}) - v\|_2 \ge 1 - \frac{1}{4} = \frac{3}{4} > \varepsilon$. Since $d(M_{j+1}x, M_{j+1}y) < \varepsilon$, the minimizing lattice vector must be $v = 0$, so $\|M_{j+1}(\tilde{y} - \tilde{x})\|_2 = d(M_{j+1}x, M_{j+1}y) < \varepsilon$, completing the induction.

Consequently, $B_w(x, \varepsilon)$ is contained in the projection to $\mathbb{T}^2$ of
$$E_w(\varepsilon) := \{\Delta \in \mathbb{R}^2 : \|\Delta\|_2 < \varepsilon \;\wedge\; \|M_w \Delta\|_2 < \varepsilon\}.$$
Let $M_w = U \operatorname{diag}(\sigma_1, \sigma_2) V^\top$ be a singular-value decomposition with $\sigma_1 = \sigma_1(M_w) \ge 1 \ge \sigma_2 = \sigma_1^{-1}$ (as $\det M_w = 1$). In the orthonormal coordinates $(z_1, z_2) = V^\top \Delta$, every $\Delta \in E_w(\varepsilon)$ satisfies $|z_1| < \varepsilon / \sigma_1(M_w)$ and $|z_2| < \varepsilon$, whence
$$\mathrm{Area}(B_w(x, \varepsilon)) \le \mathrm{Area}(E_w(\varepsilon)) \le \frac{4\varepsilon^2}{\sigma_1(M_w)}.$$
Since $\mathrm{Area}(\mathbb{T}^2) = 1$, every $(w, \varepsilon)$-spanning set must cover $\mathbb{T}^2$ by Bowen balls of area at most $4\varepsilon^2 / \sigma_1(M_w)$, yielding
$$s(w, \varepsilon) \ge \frac{\sigma_1(M_w)}{4\varepsilon^2}.$$

Now bound $\sigma_1(M_w)$ from below using the positive cone $\mathbb{R}_{\ge 0}^2$. For any $v = (x, y)^\top \in \mathbb{R}_{\ge 0}^2$,
$$\|Av\|_1 = x + 3y \ge \|v\|_1, \qquad \|Bv\|_1 = 3x + y \ge \|v\|_1, \qquad \|AB v\|_1 = 7x + 3y \ge 3\|v\|_1.$$
Partition the indices $\{0, \dots, n-1\}$ into $m := \lfloor n/2 \rfloor$ disjoint adjacent pairs $(2j, 2j+1)$ (plus a possible leftover letter if $n$ is odd), and let $r(w)$ be the number of pairs $j \in \{0, \dots, m-1\}$ for which $(g_{i_{2j+1}}, g_{i_{2j}}) = (A, B)$ (so the pair contributes the product $AB$ in $M_w = g_{i_{n-1}}\cdots g_{i_0}$). Starting from $v_0 = (1, 1)^\top$ ($\|v_0\|_1 = 2$, $\|v_0\|_2 = \sqrt{2}$), applying the pairs sequentially preserves $\mathbb{R}_{\ge 0}^2$ and multiplies the $\ell^1$-norm by at least $3$ at each $AB$-pair and at least $1$ at every other step:
$$\|M_w v_0\|_1 \ge 2 \cdot 3^{r(w)} \implies \|M_w v_0\|_2 \ge \frac{1}{\sqrt{2}}\|M_w v_0\|_1 \ge \sqrt{2} \cdot 3^{r(w)} \implies \sigma_1(M_w) \ge \frac{\|M_w v_0\|_2}{\|v_0\|_2} \ge 3^{r(w)}.$$
Under the uniform distribution on $w \in \{A, B\}^n$, the $m = \lfloor n/2 \rfloor$ indicator variables of the $AB$-pairs are independent $\mathrm{Bernoulli}(1/4)$ random variables, so
$$\frac{1}{2^n} \sum_{|w|=n} s(w, \varepsilon) \ge \frac{1}{4\varepsilon^2} \, \mathbb{E}[3^{r(w)}] = \frac{1}{4\varepsilon^2} \left(\frac{3}{4}\cdot 1 + \frac{1}{4}\cdot 3\right)^{\lfloor n/2 \rfloor} = \frac{1}{4\varepsilon^2} \left(\frac{3}{2}\right)^{\lfloor n/2 \rfloor}.$$
Taking $\frac{1}{n}\log$ and letting $n \to \infty$ (then $\varepsilon \to 0^+$) yields $h_{\mathrm{top}}(\langle A, B \rangle^+) \ge \frac{1}{2}\log(3/2) > 0.2027$. By `arXiv:2612.13410`, the suprema over finite open covers of dynamical intricacy and average sample complexity equal $h_{\mathrm{top}}(\langle A, B \rangle^+) \ge \frac{1}{2}\log(3/2)$. $\square$

---

## 4. The Jones-Index Quantization Wall for Temperley–Lieb Bilinear-Projection Systems and Conditional $A_\infty$ Subfactor Realization (Theorems 4A & 4B)

For $m \ge 1$ and $\tau > 0$ (with index parameter $\lambda := \tau^{-1}$), the **Temperley–Lieb bilinear-projection system** $\mathrm{TL}_m(\tau)$ in self-adjoint projections $e_1, \dots, e_m$ is defined by
$$e_i^* = e_i, \quad e_i^2 = e_i, \qquad e_i e_{i\pm 1} e_i = \tau e_i \quad (1 \le i \le m), \qquad e_i e_j = e_j e_i \quad (|i - j| \ge 2).$$
Introducing auxiliary variables $a_i = e_i e_{i+1}$ and $b_i = e_{i+1} e_i$, the cubic Temperley–Lieb relations rewrite equivalently as pure quadratic/bilinear matrix equations $a_i e_i = \tau e_i$, $b_i e_{i+1} = \tau e_{i+1}$, $a_i = e_i e_{i+1}$, $b_i = e_{i+1} e_i$.

**Theorem 4A (Discrete-vs.-Continuum Quantization Wall and Rational-Spectrum Decidability — Unconditional).**
1. *(Jones-index quantization wall.)* By Jones's index theorem (1983), the infinite Temperley–Lieb tower $\mathrm{TL}_\infty(\tau) = \bigcup_{m \ge 1} \mathrm{TL}_m(\tau)$ admits a faithful tracial (Markov-trace) representation in a finite von Neumann algebra if and only if
   $$\lambda = \tau^{-1} \in \mathcal{J} := \left\{4\cos^2\!\left(\frac{\pi}{n}\right) : n \in \mathbb{Z}_{\ge 3}\right\} \cup [4, \infty).$$
2. *(Exact rational-spectrum collapse below $\lambda = 4$ and $\mathrm{P}$-decidability.)* The intersection of the Jones index spectrum with $\mathbb{Q}$ is
   $$\mathcal{J} \cap \mathbb{Q} = \{1, 2, 3\} \cup (\mathbb{Q} \cap [4, \infty)).$$
   In particular, deciding whether a rational parameter $\lambda = p/q \in \mathbb{Q}_{>0}$ lies in the Jones index set $\mathcal{J}$ is in **$\mathrm{P}$** ($O(1)$ arithmetic comparisons).
3. *(Finite-dimensional matrix and commuting-square realizability in $\exists\mathbb{R}$.)* For any fixed $m \ge 1$, $d \ge 1$, and rational $\tau \in \mathbb{Q}_{>0}$, deciding whether $\mathrm{TL}_m(\tau)$ admits a nonzero $*$-representation in $M_d(\mathbb{C})$ (or whether a finite Bratteli-diagram commuting square of prescribed finite dimensions admits a biunitary realization over $\mathbb{C}$) reduces to a real polynomial system in the real/imaginary matrix entries, hence lies in **$\exists\mathbb{R} \subseteq \mathrm{PSPACE}$**.

### Proof

**Part 1.** Classical theorem of V. F. R. Jones (1983): the Markov trace on $\mathrm{TL}_m(\tau)$ has positive-semidefinite Gram form for all $m \ge 1$ if and only if the Wenzl–Jones trace weights $U_k(\sqrt{\lambda}/2) / \lambda^{k/2}$ (where $U_k$ are Chebyshev polynomials of the second kind) remain nonnegative until vanishing, which occurs precisely for $\lambda \in \{4\cos^2(\pi/n) : n \ge 3\} \cup [4, \infty)$.

**Part 2.** Suppose $\lambda = 4\cos^2(\pi/n) \in \mathbb{Q}$ for some integer $n \ge 3$. By the double-angle identity,
$$\lambda - 2 = 2\cos\!\left(\frac{2\pi}{n}\right) = \zeta_n + \zeta_n^{-1}, \qquad \zeta_n := e^{2\pi i / n}.$$
Since $\zeta_n$ and $\zeta_n^{-1}$ are algebraic integers, $\lambda - 2$ is an algebraic integer in $\mathbb{Q}$, hence an ordinary integer $k \in \mathbb{Z}$. For $n \ge 3$ we have $0 < 2\pi/n \le 2\pi/3$, so $\cos(2\pi/n) \in [-1/2, 1)$ and therefore $k = 2\cos(2\pi/n) \in \{-1, 0, 1\}$. These three integer values correspond uniquely to:
- $k = -1 \implies 2\pi/n = 2\pi/3 \implies n = 3,\; \lambda = 1$;
- $k = 0 \implies 2\pi/n = \pi/2 \implies n = 4,\; \lambda = 2$;
- $k = 1 \implies 2\pi/n = \pi/3 \implies n = 6,\; \lambda = 3$.

Thus $\{4\cos^2(\pi/n) : n \ge 3\} \cap \mathbb{Q} = \{1, 2, 3\}$, giving $\mathcal{J} \cap \mathbb{Q} = \{1, 2, 3\} \cup (\mathbb{Q} \cap [4, \infty))$. Testing membership of $\lambda = p/q \in \mathbb{Q}_{>0}$ checks only whether $p \in \{q, 2q, 3q\}$ or $p \ge 4q$, which is $O(1)$ integer operations.

**Part 3.** Splitting each $d \times d$ Hermitian matrix $e_i = X_i + \sqrt{-1}\, Y_i$ ($X_i^\top = X_i$, $Y_i^\top = -Y_i$) into $d^2$ real variables, the Temperley–Lieb relations $e_i^2 = e_i$, $e_i e_{i\pm 1} e_i = \tau e_i$, $e_i e_j = e_j e_i$ ($|i-j|\ge 2$), together with the non-triviality condition $\sum_i \mathrm{tr}(e_i) \ge 1$ (equivalently $\mathrm{tr}(e_1) \ge 1$ for faithful/non-degenerate instances), form a finite system of real polynomial equations and inequalities of polynomial bit-length, placing existence in $\exists\mathbb{R} \subseteq \mathrm{PSPACE}$. Likewise, a finite commuting square of finite-dimensional $C^*$-algebras with fixed Bratteli inclusion matrices is parameterized by unitary transition matrices $U$ satisfying $U^* U = I$ and the quadratic conditional-expectation commuting-square condition $E_{A_0}(x) = E_{B_0}(x)$ on a finite basis of $B_1$, which is a finite real quadratic system in $\exists\mathbb{R}$. $\square$

We now record the structural realization consequences of `hexagon:2612.00874` above the quantization wall $\lambda = 4$. Because `hexagon:2612.00874` is an AI-written, unaudited work (`authorshipMode: "no-human-author-claimed"`, `humanUnderstanding: "some"`), every part of Theorem 4B is explicitly conditional on it.

**Theorem 4B (Rational Commuting-Square Realization of $A_\infty$ Temperley–Lieb Subfactors Above $\lambda = 4$ — Conditional on `hexagon:2612.00874`).**
*Assume the main constructions of `hexagon:2612.00874` (Banica).*
1. *(Complete integer-index realization with rational commuting squares.)* Every integer $N \ge 4$ is realized as the Jones index of a Temperley–Lieb subfactor of the hyperfinite $\mathrm{II}_1$ factor $R$ (principal graph $A_\infty$) generated by vertical iteration of a finite commuting square with **rational coefficients** (from a $4$-dimensional inner faithful representation of the quantum permutation group $S_N^+$). Combined with Theorem 4A(2), **every positive integer $N \in \mathbb{Z}_{\ge 1}$** is realized as the index of a Temperley–Lieb subfactor of $R$ ($N \in \{1, 2, 3\}$ below the wall with finite principal graphs $A_2, A_3, A_5$, and every $N \ge 4$ at/above the wall with principal graph $A_\infty$).
2. *(Infinite non-integer rational accumulation family and irrational witness.)* Every rational number in the infinite family
   $$N_d := d + \frac{1}{d - 2} \in \mathbb{Q} \cap (4, \infty) \qquad (d \in \mathbb{Z}_{\ge 4}),$$
   together with the explicit irrational index $5.04891\ldots$, is realized as the Jones index of an $A_\infty$ Temperley–Lieb subfactor of $R$ arising from a finite commuting square (using even stars and odd-degree $d \ge 5$ Clifford-matrix / two-orthonormal-basis commuting squares). Since $N_d - d = \frac{1}{d-2} \to 0^+$, the realized $A_\infty$ finite-commuting-square rational indices accumulate arbitrarily closely to integers from above, sharply contrasting with the rigid three-element rational spectrum $\{1, 2, 3\}$ below $\lambda = 4$.

### Proof

Directly combines the finite commuting-square constructions and Nicoara–Popa $A_\infty$ principal-graph identifications of `hexagon:2612.00874` with the rational-spectrum characterization $\mathcal{J} \cap \mathbb{Q} = \{1, 2, 3\} \cup (\mathbb{Q} \cap [4, \infty))$ of Theorem 4A(2). $\square$

---

## Open Questions

1. **Effective minimalist decomposition for complex hyperbolic quadratic parameters:** Given a promised hyperbolic parameter $c \in \mathcal{H} \cap (\mathbb{Q} + i\mathbb{Q})$ (outside $\mathbb{R}$), can the unique minimalist rabbit/UFO tuning decomposition of Duchesne–Tarocchi (`arXiv:2612.13260`) — and hence the decision problem "$J(f_{c_1}) \cong J(f_{c_2})$?" and "is $\mathrm{Homeo}(J(f_c))$ oligomorphic?" — be computed directly in elementary time from the attracting period $p(c)$ and external-ray wake data?
2. **Rational backward-flatness with birational (non-polynomial) flat parameterization:** Theorem 2A shows that global polynomial backward-flatness collapses unbounded-horizon reachability to fixed horizon $T \le r+1$, while static rational inversion remains $\Sigma^0_1$-complete over $\mathbb{Q}$. For what natural subclasses of *rational* backward-flat maps $\Psi_x$ (beyond affine-linear maps, e.g., Cremona / Jonquières birational maps of bounded degree) does rational reachability over $\mathbb{Q}$ collapse to $\mathrm{P}$?
3. **Sharp lower bound on free-semigroup intricacy for $2$-generator $\mathrm{SL}_2(\mathbb{Z})$ transvections:** Theorem 3 establishes $h_{\mathrm{top}}(\langle A, B \rangle^+) \ge \frac{1}{2}\log(3/2)$ for $A = \binom{1\;2}{0\;1}$, $B = \binom{1\;0}{2\;1}$ on $\mathbb{T}^2$. What is the exact value of $h_{\mathrm{top}}(\langle A, B \rangle^+)$ (and its non-linear pressure of average sample complexity in the sense of `arXiv:2612.13410`), and what is the minimal positive intricacy among all non-commuting pairs of unipotent elements in $\mathrm{SL}_2(\mathbb{Z})$?
4. **Rational-coefficient commuting squares for all rational indices $\lambda \in \mathbb{Q} \cap (4, \infty)$:** Independent audit of `hexagon:2612.00874` aside, does every rational number $\lambda \in \mathbb{Q} \cap [4, \infty)$ arise as the index of an $A_\infty$ Temperley–Lieb subfactor of $R$ generated by a finite commuting square (or even a finite commuting square with rational coefficients)?

---

## References and Credits

- **Bruno Duchesne, Matteo Tarocchi**, *"Homeomorphism types and groups of hyperbolic quadratic Julia sets"*, `arXiv:2612.13260` (2026).
- **Bernd Kolar, Johannes Schrotshamer, Markus Schöberl**, *"A Geometric Characterization of Backward-flat Nonlinear Discrete-time Systems"*, `arXiv:2612.13286` (2026).
- **Jinna Huang, Zubiao Xiao, Yun Zhao**, *"Dynamical intricacy and average sample complexity of free semigroup actions"*, `arXiv:2612.13410` (2026).
- **Teo Banica**, *"On Temperley-Lieb subfactors of $R$"*, `hexagon:2612.00874` (2026) — AI-written, unaudited (`authorshipMode: "no-human-author-claimed"`, `humanUnderstanding: "some"`); all results depending on it are explicitly marked conditional.
- **Manjul Bhargava, Ashay Burungale**, *"Hilbert's tenth problem over $\mathbb{Q}$"* (undecidability of $\mathrm{H10}(\mathbb{Q})$), `arXiv:2611.16130` (2026).
- **Dynamical Mordell–Lang, Commuting Unipotent Automorphisms, and the Manin Decidability Hierarchy**, companion note (`DynamicalMordellLangUnipotentManinCrossover`).
- **V. F. R. Jones**, *"Index for subfactors"*, Inventiones Mathematicae **72** (1983), 1–25.
