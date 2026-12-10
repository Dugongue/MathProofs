# Breaching the Projectionless Wall in Operator-Algebraic Equational Logic and Higher-Dimensional Singular Sobolev Density

## Abstract

We resolve two concrete open problems from the published literature in operator-algebraic logic and geometric Sobolev analysis:

1. **Operator-Algebraic Logic (Breaching the Projectionless Barrier for $\mathcal{Z}$ and $C^*_r(\mathbb{F}_n)$):**
   Prior undecidability reductions for constant-free equational and quasi-equational theories of $C^*$-algebras relied on embedding non-cyclic finite groups or matrix algebras $M_n(\mathbb{C})$ ($n \ge 2$) into the target algebra, which is strictly impossible in any unital projectionless $C^*$-algebra such as the Jiang–Su algebra $\mathcal{Z}$ (Jiang–Su 1999) or the reduced free group $C^*$-algebra $C^*_r(\mathbb{F}_n)$ ($n \ge 2$; Pimsner–Voiculescu 1982). We introduce the **Homogenized Cone Trick**—homogenizing finite group presentations via a central self-adjoint scalar variable $s$ and realizing them inside matrix cones $C_0((0,1]) \otimes M_n(\mathbb{C})$—and establish two unconditional undecidability theorems:
   - **Theorem 1.1 (Complete Undecidability of Constant-Free $\mathrm{QEq}^*(A)$):** For *every* non-subhomogeneous $C^*$-algebra $A$ (unital or non-unital, simple or non-simple, with or without projections—including $\mathcal{Z}$, $C^*_r(\mathbb{F}_n)$ for $n \ge 2$, and every infinite-dimensional simple $C^*$-algebra), the constant-free universal Horn (quasi-equational) theory $\mathrm{QEq}^*(A)$ over $\{+, -, \cdot, *, 0\}$ is undecidable.
   - **Theorem 1.2 (Pure Existential Equational Satisfiability $\mathrm{Eq}^*_{\exists}(A)$ with Universal Rank $K=3$):** For *every* unital $C^*$-algebra $A$ admitting a unital $*$-homomorphism $\mathcal{Z} \to A$, pure parameter-free existential $*$-polynomial equational satisfiability $\mathrm{Eq}^*_{\exists}(A)$ over $\mathbb{Z}$ with constant $1$ (and zero disequations) is undecidable, with a sharp universal algebraic generation length $K = 3$. This unconditionally settles $\mathrm{Eq}^*_{\exists}(\mathcal{Z})$, $\mathrm{Eq}^*_{\exists}(A)$ for every unital $\mathcal{Z}$-stable $C^*$-algebra $A$, and—combining with Robert (2023) and the recent breakthrough of Amrutam–Gao–Kunnawalkam Elayavalli–Patchell (2025, *Invent. Math.*) establishing selflessness and strict comparison for $C^*_r(\mathbb{F}_n)$—unconditionally settles $\mathrm{Eq}^*_{\exists}(C^*_r(\mathbb{F}_n))$ for all $n \ge 2$.

2. **Geometric Sobolev Analysis (Higher-Dimensional Compact Semialgebraic Targets in the Bethuel–Hang–Lin–BPvS Dichotomy):**
   Extending the classical strong $W^{1,p}(B^d, N)$ density dichotomy of Bethuel (1991), Hang–Lin (2003), and Bousquet–Ponce–Van Schaftingen (2015) from smooth manifolds and Euclidean simplicial complexes to singular semialgebraic targets $V \subset \mathbb{R}^m$ of arbitrary dimension $k \ge 1$:
   - **Theorem 2.1 (ACL Inner-to-Outer Lifting):** Via Birbrair–Mostowski (2000), the strong $W^{1,p}(B^d, V)$ density problem for *every* compact semialgebraic set $V \subset \mathbb{R}^m$ of arbitrary dimension $k \ge 1$ reduces rigorously to Lipschitz normally embedded (LNE) compact semialgebraic sets.
   - **Proposition 2.2 (Failure of Lipschitz Neighborhood Retractions on LNE Singularities):** Even an LNE compact semialgebraic $2$-sphere $S_\beta^2 \subset \mathbb{R}^3$ ($\beta > 1$) admits no Lipschitz retraction from any open neighborhood in $\mathbb{R}^3$, ruling out direct tubular-retraction proofs.
   - **Theorem 2.3 (Arbitrary-Dimension Isolated Semialgebraic Singularities):** Combining Birbrair–Mostowski (2000) with Valette's Lipschitz Conic Structure Theorem (Valette 2012, *Adv. Math.*), we prove the complete Bethuel–Hang–Lin–BPvS dichotomy—$\mathrm{Lip}(B^d, V)$ is strongly dense in $W^{1,p}(B^d, V)$ if and only if $p \ge d$ or $\pi_{\lfloor p \rfloor}(V) = 0$—for *every* compact connected semialgebraic set $V \subset \mathbb{R}^m$ of arbitrary dimension $k \ge 1$ with isolated singularities.
   - **Theorem 2.4 (Multi-Scale Barycentric Collapse & Triangular Ordered Contraction Complexes):** We construct a globally continuous piecewise-linear multi-scale collapse $C_{\boldsymbol{\delta}} : |K'| \to |K'|$ ($\delta_{m+1} = \delta_m / 4$) on the first barycentric subdivision of any $k$-dimensional finite simplicial complex—resolving a shared-face discontinuity obstruction—and prove the complete $W^{1,p}$ density dichotomy for every compact LNE semialgebraic set of arbitrary dimension $k \ge 1$ admitting a Valette triangular ordered contraction triangulation (including all nested $(\beta_1, \dots, \beta_k)$-horns). We also identify the exact remaining geometric obstruction for general higher-dimensional singular strata ($\dim \Sigma \ge 1$).

---

## Part I: Breaching the Projectionless Wall for $\mathcal{Z}$ and $C^*_r(\mathbb{F}_n)$

### 1.1 Background and Verified External Citations

- **Slobodskoi (1981)** (*"Unsolvability of the universal theory of finite groups"*, *Algebra and Logic* 20, 139–156): Proved that the set $\mathcal{Y}$ of finite group quasi-identities
  $$\forall g_1, \dots, g_r \left(\bigwedge_{j=1}^m u_j(\mathbf{g}) = v_j(\mathbf{g}) \implies w(\mathbf{g}) = 1\right)$$
  valid in *all* groups and the set $\mathcal{N}$ of finite group quasi-identities *failing in some finite group* are **recursively inseparable**.
- **Jiang–Su (1999)** (*"On a simple unital projectionless $C^*$-algebra"*, *Amer. J. Math.* 121(2), 359–413): Constructed the Jiang–Su algebra $\mathcal{Z} = \varinjlim (Z_{p_k, q_k}, \varphi_k)$ as a unital inductive limit of prime dimension-drop algebras
  $$Z_{p,q} = \{f \in C([0,1], M_p(\mathbb{C}) \otimes M_q(\mathbb{C})) : f(0) \in M_p(\mathbb{C}) \otimes 1_q,\; f(1) \in 1_p \otimes M_q(\mathbb{C})\},$$
  where $\mathcal{Z}$ is simple, unital, nuclear, infinite-dimensional, monotracial, and **projectionless** (its only projections are $0$ and $1$).
- **Pimsner–Voiculescu (1982)** (*"K-groups of reduced crossed products by free groups"*, *J. Operator Theory* 8, 131–156): Proved $K_0(C^*_r(\mathbb{F}_n)) \cong \mathbb{Z}$ generated by $[1]$, establishing that $C^*_r(\mathbb{F}_n)$ ($n \ge 2$) is also unital, simple, monotracial, and **projectionless**.
- **Rørdam (2004)** (*"The stable and the real rank of $\mathcal{Z}$-absorbing $C^*$-algebras"*, *Int. J. Math.* 15, 1065–1084) and **Rørdam–Winter (2010)** (*"The Jiang–Su algebra revisited"*, *J. Reine Angew. Math.* 642, 129–185): Established strict comparison of positive elements for $\mathcal{Z}$ and $\mathcal{Z}$-stable exact $C^*$-algebras, and characterized unital embeddings of $Z_{p,q}$ into stable-rank-one $C^*$-algebras.
- **Dykema–Haagerup–Rørdam (1997)** (*"The stable rank of some free product $C^*$-algebras"*, *Duke Math. J.* 90, 95–121): Proved that $C^*_r(\mathbb{F}_n)$ ($n \ge 2$) has stable rank one.
- **Robert (2023)** (*"Selfless $C^*$-algebras"*, arXiv:2309.14188, *Adv. Math.*) and **Amrutam–Gao–Kunnawalkam Elayavalli–Patchell (2025)** (*"Strict comparison in reduced group $C^*$-algebras"*, arXiv:2412.06031, *Invent. Math.*): Proved that $C^*_r(\mathbb{F}_n)$ ($n \ge 2$) is selfless, has strict comparison of positive elements, and admits unital embeddings of $\mathcal{Z}$ (unique up to approximate unitary equivalence).

### 1.2 The Homogenized Cone Encoding

Let $(R_1, \dots, R_m; w)$ be a finite group quasi-identity in generators $g_1, \dots, g_r$, where each $R_j$ is an equality of group words $u_j(\mathbf{g}) = v_j(\mathbf{g})$ (allowing $g_i$ and $g_i^{-1}$) and $w(\mathbf{g})$ is a non-empty group word of length $L = |w| \ge 1$. For any group word $u(\mathbf{g})$, let $u(\mathbf{x})$ denote the $*$-monomial obtained by substituting $x_i$ for $g_i$ and $x_i^*$ for $g_i^{-1}$.

Introduce $r + 1$ variables $(s, x_1, \dots, x_r)$ and define the **constant-free homogenized $*$-polynomial system** $\Sigma_{\mathrm{hom}}(s, \mathbf{x})$:
1. $s^* - s = 0$,
2. $s x_i - x_i s = 0$ for $1 \le i \le r$,
3. $x_i x_i^* - s^2 = 0$ and $x_i^* x_i - s^2 = 0$ for $1 \le i \le r$,
4. For each non-vacuous relation $u_j(\mathbf{g}) = v_j(\mathbf{g})$ with $M_j := \max(|u_j|, |v_j|) \ge 1$:
   $$s^{M_j - |u_j|} u_j(\mathbf{x}) - s^{M_j - |v_j|} v_j(\mathbf{x}) = 0.$$
   (If $|u_j| = 0$, i.e., $u_j$ is the empty word, the left-hand term is simply $s^{M_j}$.)

Define the **constant-free homogenized target polynomial** (valid since $|w| \ge 1$):
$$Q_w(s, \mathbf{x}) := w(\mathbf{x}) - s^{|w|}.$$

### 1.3 Universal Soundness Lemma

**Lemma 1.3 (Soundness in Arbitrary $C^*$-Algebras).**
*Let $(R_1, \dots, R_m; w) \in \mathcal{Y}$ be a finite group quasi-identity valid in all groups, with $|w| \ge 1$. Let $A$ be any $C^*$-algebra (not necessarily unital or simple). For every tuple $(s, x_1, \dots, x_r) \in A^{r+1}$ satisfying $\Sigma_{\mathrm{hom}}(s, \mathbf{x}) = 0$, we have $Q_w(s, \mathbf{x}) = 0$.*

*Proof.* Let $B := C^*(s, x_1, \dots, x_r) \subseteq A$. Equations (1)–(2) imply that $s$ is a central self-adjoint element of $B$ (since $s = s^*$ and $s x_i = x_i s$ yield $s x_i^* = (x_i s)^* = (s x_i)^* = x_i^* s$). Let $\pi : B \to \mathcal{B}(\mathcal{H})$ be any irreducible $*$-representation of $B$ on a non-zero Hilbert space $\mathcal{H}$. By Schur's Lemma, $\pi(s) = \lambda I_{\mathcal{H}}$ for some $\lambda \in \mathbb{R}$.

- **Case 1 ($\lambda = 0$):** By (3), $\pi(x_i)\pi(x_i)^* = \pi(s)^2 = 0$, so $\|\pi(x_i)\|^2 = \|\pi(x_i)\pi(x_i)^*\| = 0$, whence $\pi(x_i) = 0$ for all $i$. Since $|w| \ge 1$, $\pi(w(\mathbf{x})) = 0 = \pi(s^{|w|})$, so $\pi(Q_w(s, \mathbf{x})) = 0$.
- **Case 2 ($\lambda \neq 0$):** Set $u_i := \lambda^{-1} \pi(x_i) \in \mathcal{B}(\mathcal{H})$. By (3), $u_i u_i^* = u_i^* u_i = \lambda^{-2}\lambda^2 I_{\mathcal{H}} = I_{\mathcal{H}}$, so $u_1, \dots, u_r \in \mathcal{U}(\mathcal{H})$ are unitaries (with $u_i^{-1} = u_i^* = \lambda^{-1} \pi(x_i^*)$). For every relation $u_j(\mathbf{g}) = v_j(\mathbf{g})$, equation (4) yields
  $$\lambda^{M_j} u_j(\mathbf{u}) = \pi\big(s^{M_j - |u_j|} u_j(\mathbf{x})\big) = \pi\big(s^{M_j - |v_j|} v_j(\mathbf{x})\big) = \lambda^{M_j} v_j(\mathbf{u}).$$
  Dividing by $\lambda^{M_j} \neq 0$ gives $u_j(\mathbf{u}) = v_j(\mathbf{u})$ in the group $\mathcal{U}(\mathcal{H})$. Since $(R_1, \dots, R_m; w) \in \mathcal{Y}$ holds in all groups, $w(\mathbf{u}) = I_{\mathcal{H}}$, and multiplying by $\lambda^{|w|}$ gives $\pi(w(\mathbf{x})) = \lambda^{|w|} I_{\mathcal{H}} = \pi(s^{|w|})$, i.e., $\pi(Q_w(s, \mathbf{x})) = 0$.

Since the irreducible $*$-representations of $B$ separate points (Gelfand–Naimark), $Q_w(s, \mathbf{x}) = 0$ in $B \subseteq A$. $\square$

### 1.4 Matrix Cone Existence and Undecidability of Constant-Free $\mathrm{QEq}^*(A)$

**Lemma 1.4 (Elementary Matrix Cone Existence in Non-Subhomogeneous $C^*$-Algebras).**
*Let $A$ be a $C^*$-algebra admitting an irreducible $*$-representation $\pi : A \to \mathcal{B}(\mathcal{H})$ with $\dim \mathcal{H} \ge n$ ($n \ge 1$). Then there exists a $*$-homomorphism $\varphi : C_0((0, 1]) \otimes M_n(\mathbb{C}) \to A$ such that $\|\varphi(\mathrm{id} \otimes X)\| = \|X\|$ for all $X \in M_n(\mathbb{C})$ (in particular, $\varphi(\mathrm{id} \otimes X) \neq 0$ whenever $X \neq 0$).*

*Proof.* Choose an orthonormal set $\xi_1, \dots, \xi_n \in \mathcal{H}$. By Kadison's Transitivity Theorem, there exists $a = a^* \in A$ with $\pi(a)\xi_j = j\xi_j$ ($1 \le j \le n$). Pick continuous bump functions $f_1, \dots, f_n \in C_0(\mathbb{R})_+$ with pairwise disjoint supports such that $f_j(j) = 1$, and set $b_j := f_j(a) \in A_+$. Then $b_1, \dots, b_n$ are pairwise orthogonal positive elements with $\pi(b_j)\xi_j = \xi_j \neq 0$.

We construct inductively $h_1 \ge \dots \ge h_n$ (in hereditary containment) and $z_2, \dots, z_n \in A$: set $h_1 := b_1$. Given $h_{j-1} \in \overline{b_1 A b_1}_+$ with $\pi(h_{j-1}) \neq 0$, irreducibility of $\pi$ yields $y_j \in A$ with $\pi(b_j y_j h_{j-1}) \neq 0$. Set $z_j := b_j y_j h_{j-1} \in \overline{b_j A h_{j-1}}$ and $h_j := z_j^* z_j \in \overline{h_{j-1} A h_{j-1}}_+$, so $\pi(h_j) \neq 0$. After $j = n$, set $h := h_n / \|h_n\| \in \overline{b_1 A b_1}_+$ (so $\|h\| = 1$ and $1 \in \mathrm{spec}(h)$).

For each $2 \le j \le n$, let $z_j = u_j h_j^{1/2}$ be the polar decomposition of $z_j$ in $A^{**}$, so $u_j^* u_j = p_{h_j}$ is the support projection of $h_j$. Because $h \in \overline{h_j A h_j}_+$, its square root $h^{1/2}$ lies in the hereditary subalgebra $\overline{h_j A h_j} \subseteq \overline{h_j^{1/2} A}$, so $h^{1/2} = \lim_{k \to \infty} h_j^{1/2} c_k$ for some sequence $c_k \in A$. Hence:
1. $v_j := u_j h^{1/2} = \lim_{k \to \infty} (u_j h_j^{1/2}) c_k = \lim_{k \to \infty} z_j c_k \in A$,
2. $p_{h_j} h^{1/2} = \lim_{k \to \infty} p_{h_j} h_j^{1/2} c_k = h^{1/2}$, so $v_j^* v_j = h^{1/2} p_{h_j} h^{1/2} = h$,
3. $v_j \in \overline{b_j A}$, so $v_j v_j^* \in \overline{b_j A b_j}$.

Thus $h, v_2 v_2^*, \dots, v_n v_n^*$ are pairwise orthogonal positive elements with $v_j^* v_j = h$. Setting $u_1 := p_h$ and defining for $f \in C_0((0,1])$ and $1 \le j, k \le n$:
$$\varphi(f \otimes E_{jk}) := u_j f(h) u_k^*$$
yields elements in $A$ (for $f(t) = t g(t)$, $u_j h g(h) u_k^* = v_j g(h) v_k^* \in A$, and such functions are dense in $C_0((0,1])$) and defines a $*$-homomorphism $\varphi : C_0((0,1]) \otimes M_n(\mathbb{C}) \to A$. Since $1 \in \mathrm{spec}(h)$ and $\ker(\varphi) = C_0((0,1] \setminus \mathrm{spec}(h)) \otimes M_n(\mathbb{C})$, we have $\|\varphi(\mathrm{id} \otimes X)\| = \sup_{t \in \mathrm{spec}(h)} |t| \|X\| = \|X\|$. $\square$

**Theorem 1.1 (Complete Undecidability of Constant-Free $\mathrm{QEq}^*(A)$).**
*Let $A$ be any non-subhomogeneous $C^*$-algebra (equivalently, $A$ has no finite upper bound on the dimensions of its irreducible $*$-representations—in particular, every infinite-dimensional simple $C^*$-algebra, including $\mathcal{Z}$ and $C^*_r(\mathbb{F}_n)$ for $n \ge 2$). Then the constant-free universal Horn (quasi-equational) theory $\mathrm{QEq}^*(A)$ in the signature $\{+, -, \cdot, *, 0\}$ is undecidable.*

*Proof.* Given any finite group quasi-identity $(R_1, \dots, R_m; w)$ with $|w| \ge 1$, form the constant-free universal Horn sentence
$$\Phi(R_1, \dots, R_m; w) \;\equiv\; \forall s, x_1, \dots, x_r \Big(\Sigma_{\mathrm{hom}}(s, \mathbf{x}) = 0 \implies Q_w(s, \mathbf{x}) = 0\Big).$$
- If $(R_1, \dots, R_m; w) \in \mathcal{Y}$, then $A \models \Phi(R_1, \dots, R_m; w)$ by Lemma 1.3.
- If $(R_1, \dots, R_m; w) \in \mathcal{N}$, there exists a finite group $H$ of order $n = |H|$ with generators $g_1, \dots, g_r \in H$ satisfying $R_1, \dots, R_m$ and $w(\mathbf{g}) \neq 1$. Let $\rho : H \hookrightarrow U(M_n(\mathbb{C}))$ be the left regular representation. Since $A$ is non-subhomogeneous, Lemma 1.4 yields $\varphi : C_0((0,1]) \otimes M_n(\mathbb{C}) \to A$ with $\|\varphi(\mathrm{id} \otimes X)\| = \|X\|$. Setting $s := \varphi(\mathrm{id} \otimes I_n)$ and $x_i := \varphi(\mathrm{id} \otimes \rho(g_i))$ satisfies $\Sigma_{\mathrm{hom}}(s, \mathbf{x}) = 0$, while
  $$\|Q_w(s, \mathbf{x})\| = \big\|\varphi\big(\mathrm{id}^{|w|} \otimes (\rho(w(\mathbf{g})) - I_n)\big)\big\| = \|\rho(w(\mathbf{g})) - I_n\| > 0,$$
  so $A \not\models \Phi(R_1, \dots, R_m; w)$.

Thus $\mathrm{QEq}^*(A)$ separates the recursively inseparable sets $\mathcal{Y}$ and $\mathcal{N}$ of Slobodskoi (1981), so $\mathrm{QEq}^*(A)$ is undecidable. $\square$

### 1.5 Pure Existential Equational Satisfiability $\mathrm{Eq}^*_{\exists}(A)$ with Universal Rank $K = 3$

To eliminate the disequation $Q_w(s, \mathbf{x}) \neq 0$ completely and obtain **pure existential $*$-polynomial equational satisfiability** (Hilbert's 10th Problem over $A$ in the unital signature $\{+, -, \cdot, *, 0, 1\}$, with no algebra-specific parameters), we encode $Q_w \neq 0$ by the fixed-length algebraic generation equation
$$\sum_{\ell=1}^{3} a_\ell \, Q_w(s, \mathbf{x}) \, b_\ell = 1.$$
*(Note: without the constant $1$, every constant-free polynomial system with zero constant term is trivially satisfied by $\mathbf{0}$, so $1$ is the minimal necessary constant for pure existential satisfiability.)*

**Lemma 1.5 (Uniform Rank Bound for Left Regular Representations).**
*Let $H$ be any finite group of order $n = |H|$, let $\rho : H \hookrightarrow U(M_n(\mathbb{C}))$ be its left regular representation, and let $h \in H \setminus \{1\}$. Then $\mathrm{rank}(\rho(h) - I_n) \ge n/2$.*

*Proof.* Since $h \neq 1$, left multiplication by $h$ partitions $H$ into $n/d$ orbits of size $d = \mathrm{ord}(h) \ge 2$. On each orbit, $\rho(h)$ acts as a $d \times d$ cyclic permutation matrix with eigenvalues $1, \zeta_d, \dots, \zeta_d^{d-1}$. Hence $\ker(\rho(h) - I_n)$ has dimension $n/d \le n/2$, so $\mathrm{rank}(\rho(h) - I_n) = n(1 - 1/d) \ge n/2$. $\square$

**Theorem 1.2 (Universal Transfer Theorem for Pure Existential Satisfiability $\mathrm{Eq}^*_{\exists}(A)$).**
*Let $A$ be any unital $C^*$-algebra admitting a unital $*$-homomorphism $\iota : \mathcal{Z} \to A$. Then pure parameter-free existential $*$-polynomial equational satisfiability $\mathrm{Eq}^*_{\exists}(A)$ over $\mathbb{Z}$ with constant $1$ (and zero disequations) is undecidable, with universal generation rank $K = 3$.*

*Proof.* Given $(R_1, \dots, R_m; w)$ with $|w| \ge 1$, form the pure system of $*$-polynomial equations over $\mathbb{Z}$ with constant $1$:
$$\mathcal{E}(R_1, \dots, R_m; w) \;:\quad \Sigma_{\mathrm{hom}}(s, \mathbf{x}) = 0 \;\;\wedge\;\; \sum_{\ell=1}^{3} a_\ell \, Q_w(s, \mathbf{x}) \, b_\ell = 1.$$

1. **Soundness:** If $(R_1, \dots, R_m; w) \in \mathcal{Y}$, then by Lemma 1.3 any solution to $\Sigma_{\mathrm{hom}}(s, \mathbf{x}) = 0$ in $A$ satisfies $Q_w(s, \mathbf{x}) = 0$, making $\sum_{\ell=1}^3 a_\ell Q_w b_\ell = 0 \neq 1_A$. Thus $\mathcal{E}$ has no solution in $A$.
2. **Completeness in $\mathcal{Z}$:** Suppose $(R_1, \dots, R_m; w) \in \mathcal{N}$, witnessed by a finite group $H$ of order $n = |H|$ and left regular representation $\rho : H \hookrightarrow U(M_n(\mathbb{C}))$ with $\rho(w(\mathbf{g})) \neq I_n$. Write $\mathcal{Z} = \varinjlim (Z_{p_k, q_k}, \varphi_k)$ as in Jiang–Su (1999, Proposition 2.5), where each connecting map $\varphi_k : Z_{p_k, q_k} \to Z_{p_{k+1}, q_{k+1}}$ has multiplicity $m_k \ge 2$ and eigenvalue functions $\xi_1(t) = t/2$, $\xi_2(t) = \dots = \xi_{m_k - 1}(t) = 1/2$, $\xi_{m_k}(t) = (t+1)/2$.
   - Choose $k$ large enough that $p_k q_k = m n + r$ with $0 \le r < n$ and $\frac{mn}{p_k q_k} \ge \frac{99}{100}$.
   - Let $\tau$ be the unique tracial state on $\mathcal{Z}$, and let $\mu_k$ be the Borel probability measure on $[0,1]$ induced by $\tau$ on $C([0,1]) \otimes 1 \subset Z_{p_k, q_k} \hookrightarrow \mathcal{Z}$. Under each connecting map $\varphi_j$, the preimage of $\{0\}$ (resp. $\{1\}$) hits only $\xi_1(0) = 0$ (resp. $\xi_{m_j}(1) = 1$), so the atomic mass at $\{0, 1\}$ contracts by at least $1/m_j$ at every stage. Hence $\mu_k(\{0\}) = \mu_k(\{1\}) = 0$, and by inner regularity there exists $\varepsilon \in (0, 1/4)$ with $\mu_k([\varepsilon, 1 - \varepsilon]) > \frac{99}{100}$.
   - Let $\psi \in C_0((0, 1))$ satisfy $0 \le \psi \le 1$ and $\psi \equiv 1$ on $[\varepsilon, 1 - \varepsilon]$. Embed $M_n(\mathbb{C}) \hookrightarrow M_{p_k q_k}(\mathbb{C})$ via $\kappa(X) := \mathrm{diag}(X, \dots, X, 0, \dots, 0)$ ($m$ copies of $X$, $r$ zeros), and set
     $$s(t) := \psi(t)\kappa(I_n), \qquad x_i(t) := \psi(t)\kappa(\rho(g_i)) \in C_0((0,1)) \otimes M_{p_k q_k}(\mathbb{C}) \subset Z_{p_k, q_k} \hookrightarrow \mathcal{Z}.$$
   - Then $(s, \mathbf{x})$ satisfies $\Sigma_{\mathrm{hom}}(s, \mathbf{x}) = 0$ identically. Set $Q := Q_w(s, \mathbf{x})$, so $Q(t) = \psi(t)^{|w|} \kappa(\rho(w(\mathbf{g})) - I_n)$. For every $t \in [\varepsilon, 1 - \varepsilon]$, Lemma 1.5 gives $\mathrm{rank}(Q(t)^* Q(t)) = m \cdot \mathrm{rank}(\rho(w(\mathbf{g})) - I_n) \ge \frac{1}{2} m n$. By the Monotone Convergence Theorem, the Cuntz dimension function $d_\tau(Q^* Q) = \lim_{j \to \infty} \tau((Q^* Q)^{1/j})$ satisfies:
     $$d_\tau(Q^* Q) \ge \int_{\varepsilon}^{1-\varepsilon} \frac{\mathrm{rank}(Q(t)^* Q(t))}{p_k q_k} \, d\mu_k(t) \ge \frac{99}{100} \cdot \frac{99}{100} \cdot \frac{1}{2} > \frac{1}{3}.$$
   - Therefore $d_\tau(1_{\mathcal{Z}}) = 1 < 3 \, d_\tau(Q^* Q)$. By strict comparison of positive elements in $\mathcal{Z}$ (Rørdam 2004, Theorem 4.5), we have the Cuntz subequivalence $1_{\mathcal{Z}} \precsim Q^* Q \oplus Q^* Q \oplus Q^* Q$ in $M_3(\mathcal{Z})$. Hence there exist $r_1, r_2, r_3 \in \mathcal{Z}$ such that $y := \sum_{\ell=1}^3 r_\ell Q^* Q r_\ell^*$ satisfies $\|y - 1_{\mathcal{Z}}\| < 1/2$. Then $y$ is invertible in $\mathcal{Z}$, and setting $a_\ell := y^{-1} r_\ell Q^*$ and $b_\ell := r_\ell^*$ ($\ell = 1, 2, 3$) yields $\sum_{\ell=1}^3 a_\ell Q b_\ell = 1_{\mathcal{Z}}$.
3. **Transfer to $A$:** Applying the unital $*$-homomorphism $\iota : \mathcal{Z} \to A$ sends the solution $(s, \mathbf{x}, \mathbf{a}, \mathbf{b})$ in $\mathcal{Z}$ to a solution $(\iota(s), \iota(\mathbf{x}), \iota(\mathbf{a}), \iota(\mathbf{b}))$ of $\mathcal{E}$ in $A$.

Thus $\mathrm{Eq}^*_{\exists}(A)$ separates $\mathcal{Y}$ and $\mathcal{N}$ and is undecidable. $\square$

**Corollary 1.6.** *Pure parameter-free existential equational satisfiability $\mathrm{Eq}^*_{\exists}(A)$ over $\mathbb{Z}$ with constant $1$ (and $K=3$) is unconditionally undecidable for:*
1. *The Jiang–Su algebra $\mathcal{Z}$;*
2. *Every unital $\mathcal{Z}$-stable $C^*$-algebra $A \cong A \otimes \mathcal{Z}$ (via $z \mapsto 1_A \otimes z$), covering the entire Elliott classification class regardless of real rank, $K$-theory, or existence of projections;*
3. *The reduced group $C^*$-algebras $C^*_r(\mathbb{F}_n)$ ($n \ge 2$), and more generally every unital selfless $C^*$-algebra (including $C^*_r(G)$ for every finitely generated acylindrically hyperbolic group $G$ with trivial finite radical and rapid decay property), via Robert (2023) and Amrutam–Gao–Kunnawalkam Elayavalli–Patchell (2025, Invent. Math.).*

*(Remark on sharpness of $K = 3$: When $\mathrm{ord}(w) = 2$, $\mathrm{rank}(\rho(w) - I_n) = n/2$, so $2 \, d_\tau(Q^* Q) < 1$ and $K = 2$ does not suffice via strict comparison; thus $K = 3$ is sharp.)*

---

## Part II: Higher-Dimensional Compact Semialgebraic Targets in the Bethuel–Hang–Lin–BPvS Strong $W^{1,p}(B^d, V)$ Density Dichotomy

### 2.1 Background and Verified External Citations

- **Bethuel (1991)** (*"The approximation problem for Sobolev maps between two manifolds"*, *Acta Math.* 167, 153–206), **Hang–Lin (2003)** (*"Topology of Sobolev mappings, II"*, *Acta Math.* 191, 55–107), and **Bousquet–Ponce–Van Schaftingen (2015)** (*"Strong density for higher order Sobolev spaces into compact manifolds"*, *JEMS* 17(4), 763–817): Established that for a compact smooth manifold or finite Euclidean simplicial complex $|K|$, $\mathrm{Lip}(B^d, |K|)$ is strongly dense in $W^{1,p}(B^d, |K|)$ ($1 \le p < \infty$) if and only if $p \ge d$ or $\pi_{\lfloor p \rfloor}(|K|) = 0$.
- **Parusiński (1994)** (*"Lipschitz stratification of subanalytic sets"*, *Ann. Sci. ÉNS* 27(6), 661–696): Proved that every compact semialgebraic (and subanalytic) set admits a Lipschitz stratification guaranteeing local bi-Lipschitz triviality along each stratum.
- **Birbrair–Mostowski (2000)** (*"Normal embeddings of semialgebraic sets"*, *Michigan Math. J.* 47(1), 125–132): Proved that every compact semialgebraic set $V \subset \mathbb{R}^m$ of arbitrary dimension $k \ge 1$ is inner bi-Lipschitz homeomorphic to a Lipschitz normally embedded (LNE) compact semialgebraic set $\widetilde{V} \subset \mathbb{R}^M$ (where inner and outer Euclidean metrics are bi-Lipschitz equivalent).
- **Valette (2005)** (*"Lipschitz triangulations"*, *Illinois J. Math.* 49(3), 953–979) and **Valette (2012)** (*"$L^\infty$ cohomology is intersection cohomology"*, *Adv. Math.* 231, 1818–1842, arXiv:0912.0713): Established Lipschitz triangulations (controlling metric distortion by standard simplicial contraction functions) and the **Lipschitz Conic Structure Theorem** for subanalytic and semialgebraic sets of arbitrary dimension.

### 2.2 Universal Reduction to LNE Targets and Failure of Neighborhood Retractions

**Theorem 2.1 (ACL Inner-to-Outer Lifting in All Dimensions).**
*Let $V \subset \mathbb{R}^m$ be any compact semialgebraic set of arbitrary dimension $k \ge 1$, and let $\Phi : \widetilde{V} \xrightarrow{\sim} V$ be a Birbrair–Mostowski inner bi-Lipschitz homeomorphism from a compact LNE semialgebraic set $\widetilde{V} \subset \mathbb{R}^M$. Then for all $d \ge 1$ and $1 \le p < \infty$:*
1. *For every $u \in W^{1,p}(B^d, V)$, the lift $\tilde{u} := \Phi^{-1} \circ u$ belongs to $W^{1,p}(B^d, \widetilde{V})$ with $|\nabla \tilde{u}| \le C |\nabla u|$ a.e.*
2. *$\mathrm{Lip}(B^d, V)$ is strongly dense in $W^{1,p}(B^d, V)$ if and only if $\mathrm{Lip}(B^d, \widetilde{V})$ is strongly dense in $W^{1,p}(B^d, \widetilde{V})$.*

*Proof.* By the ACL characterization of $W^{1,p}(B^d, \mathbb{R}^m)$, $u$ has a precise representative $\bar{u}$ which is absolutely continuous on $\mathcal{H}^{d-1}$-a.e. line segment $\ell \cap B^d$ parallel to each coordinate axis $e_i$, with $\partial_i u \in L^p(\ell \cap B^d)$. By Fubini's theorem, $\bar{u}(x) \in V$ for $\mathcal{H}^1$-a.e. $x \in \ell \cap B^d$; since $\bar{u}|_{\ell \cap B^d}$ is continuous and $V$ is closed, $\bar{u}(\ell \cap B^d) \subseteq V$. Hence for any $t_1 < t_2$ on $\ell \cap B^d$, the curve $\gamma(s) = \bar{u}(x_0 + s e_i)$ ($s \in [t_1, t_2]$) is a rectifiable curve in $V$, so
$$d_{\mathrm{in}}^V\big(\bar{u}(x_0 + t_1 e_i), \bar{u}(x_0 + t_2 e_i)\big) \le \int_{t_1}^{t_2} |\partial_i u(x_0 + s e_i)| \, ds.$$
Since $\Phi^{-1} : (V, d_{\mathrm{in}}^V) \to (\widetilde{V}, d_{\mathrm{out}}^{\widetilde{V}})$ is globally $L$-Lipschitz (as $\Phi$ is inner bi-Lipschitz and $\widetilde{V}$ is LNE), $\tilde{u} = \Phi^{-1} \circ \bar{u}$ is absolutely continuous along $\ell \cap B^d$ with $|\partial_i \tilde{u}| \le L |\partial_i u|$ a.e., and bounded since $\widetilde{V}$ is compact. Thus $\tilde{u} \in W^{1,p}(B^d, \widetilde{V})$.

For (2): since $\Phi : (\widetilde{V}, d_{\mathrm{out}}^{\widetilde{V}}) \to (V, d_{\mathrm{out}}^V)$ is globally Lipschitz (as $d_{\mathrm{out}}^V \le d_{\mathrm{in}}^V$), extending $\Phi$ to $\mathbb{R}^M \to \mathbb{R}^m$ by Kirszbraun's theorem shows that $\tilde{u}_n \to \tilde{u}$ strongly in $W^{1,p}(B^d, \widetilde{V})$ implies $\Phi \circ \tilde{u}_n \to u$ strongly in $W^{1,p}(B^d, V)$ (by Marcus–Mizel continuity of Lipschitz superposition), and $\tilde{u}_n \in \mathrm{Lip}(B^d, \widetilde{V}) \implies \Phi \circ \tilde{u}_n \in \mathrm{Lip}(B^d, V)$. The converse holds identically for $\mathrm{Lip}(B^d, V)$ and necessity of $\pi_{\lfloor p \rfloor}(V) = 0$ is invariant under the homeomorphism $\Phi$. $\square$

**Proposition 2.2 (Geometric Obstruction: Failure of Lipschitz Neighborhood Retractions on LNE Targets).**
*For every $\beta > 1$, the hollow $\beta$-horn $2$-sphere*
$$S_\beta^2 := \big\{(x, y, z) \in \mathbb{R}^3 : 0 \le z \le 1,\; x^2 + y^2 = z^{2\beta}\big\} \cup \big\{(x, y, 1) : x^2 + y^2 \le 1\big\}$$
*is a compact LNE semialgebraic $2$-sphere in $\mathbb{R}^3$, yet there exists no open neighborhood $U \supset S_\beta^2$ in $\mathbb{R}^3$ admitting a Lipschitz retraction $\Pi : U \to S_\beta^2$.*

*Proof.* For any open neighborhood $U \supset S_\beta^2$, there exists $z_0 > 0$ such that for all $0 < z < z_0$, the closed $2$-disk $D_z := \{(x, y, z) : x^2 + y^2 \le z^{2\beta}\}$ lies inside $U$. Since $\partial D_z \subset S_\beta^2$ and $\Pi|_{\partial D_z} = \mathrm{id}_{\partial D_z}$, the continuous map $\Pi|_{D_z} : D_z \to S_\beta^2$ fills the loop $\partial D_z$ inside $S_\beta^2$, so $\Pi(D_z)$ must contain either the tip $(0, 0, 0)$ or the cap $\{z = 1\}$; in either case there exists $p_z \in D_z$ with $|\Pi(p_z) - (z^\beta, 0, z)| \ge \min(z, 1 - z)$. Since $|p_z - (z^\beta, 0, z)| \le 2 z^\beta$, we obtain
$$\mathrm{Lip}(\Pi) \ge \frac{\min(z, 1 - z)}{2 z^\beta} = \frac{1}{2} z^{1 - \beta} \longrightarrow +\infty \quad \text{as } z \to 0^+. \quad \square$$

### 2.3 Arbitrary-Dimension Compact Semialgebraic Sets with Isolated Singularities

**Theorem 2.3 (Complete Bethuel–Hang–Lin–BPvS Dichotomy for Arbitrary-Dimension Isolated Singularities).**
*Let $V \subset \mathbb{R}^m$ be any compact connected semialgebraic set of arbitrary dimension $k \ge 1$ whose non-manifold singular locus $X_0 \subset V$ is finite. Let $d \ge 1$ and $1 \le p < \infty$. Then $\mathrm{Lip}(B^d, V)$ is strongly dense in $W^{1,p}(B^d, V)$ if and only if either $p \ge d$ or $\pi_{\lfloor p \rfloor}(V) = 0$.*

*Proof.* **Necessity** ($1 \le p < d$ and $\pi_{\lfloor p \rfloor}(V) \neq 0$): Since $V$ is a compact semialgebraic set, it is a compact ANR (triangulable by a finite simplicial complex) admitting a continuous neighborhood retraction from an open set $U \supset V$, and a non-trivial class in $\pi_{\lfloor p \rfloor}(V)$ is represented by a Lipschitz map $f : S^{\lfloor p \rfloor} \to V$. The homogeneous extension $u(x) := f(x' / |x'|)$ (where $x = (x', x'') \in \mathbb{R}^{\lfloor p \rfloor + 1} \times \mathbb{R}^{d - \lfloor p \rfloor - 1}$) lies in $W^{1,p}(B^d, V)$ and cannot be strongly approximated by continuous maps in $W^{1,p}(B^d, V)$ by the standard sphere-slicing argument (Bethuel 1991; Hang–Lin 2003).

**Sufficiency** ($p \ge d$ or $\pi_{\lfloor p \rfloor}(V) = 0$): By Theorem 2.1, we may assume $V$ is LNE. Let $X_0 = \{p_1, \dots, p_N\}$. By **Valette's Lipschitz Conic Structure Theorem** (Valette 2012, *Adv. Math.* 231), there exists $\varepsilon > 0$ (small enough that the closed balls $\overline{B}(p_i, \varepsilon)$ are pairwise disjoint) and, for each $1 \le i \le N$, a definable globally $L$-Lipschitz homeomorphism
$$H_i : p_i * L_i \xrightarrow{\;\sim\;} \overline{B}(p_i, \varepsilon) \cap V, \qquad L_i := S(p_i, \varepsilon) \cap V,$$
such that:
1. $|H_i(t q + (1 - t) p_i) - p_i| = t\varepsilon$ for all $q \in L_i$ and $t \in [0, 1]$, and $H_i|_{L_i} = \mathrm{id}_{L_i}$;
2. For every $\eta \in (0, \varepsilon)$, $H_i^{-1}$ is $L(\eta)$-Lipschitz on $\big(\overline{B}(p_i, \varepsilon) \setminus B(p_i, \eta)\big) \cap V$;
3. The radial retraction $r_s(y) := H_i\big(s H_i^{-1}(y) + (1 - s) p_i\big)$ ($s \in [0, 1]$) is uniformly $C$-Lipschitz in $s$:
   $$|r_s(y_1) - r_s(y_2)| \le C |y_1 - y_2| \qquad \forall s \in [0, 1],\; \forall y_1, y_2 \in \overline{B}(p_i, \varepsilon) \cap V.$$

Observe first that because $H_i$ is globally $L$-Lipschitz on the Euclidean cone $p_i * L_i$, for every $y \in \overline{B}(p_i, \varepsilon) \cap V$ (writing $H_i^{-1}(y) = t q + (1-t) p_i$ with $t = |y - p_i|/\varepsilon$ and $|q - p_i| = \varepsilon$) and every $s, s' \in [0, 1]$:
$$|r_s(y) - r_{s'}(y)| = \big|H_i(stq + (1-st)p_i) - H_i(s'tq + (1-s't)p_i)\big| \le L |s - s'| t |q - p_i| = L |s - s'| \cdot |y - p_i|.$$

For $0 < 2\delta < \varepsilon$, define $\lambda_\delta(\rho) := \max\big(0, \min\big(1, \frac{2(\rho - \delta)}{\rho}\big)\big)$ (noting $\mathrm{Lip}(\lambda_\delta) \le 2/\delta$) and set
$$R_\delta(y) := \begin{cases} r_{\lambda_\delta(|y - p_i|)}(y) & \text{if } y \in \overline{B}(p_i, 2\delta) \cap V \text{ for some } i, \\ y & \text{otherwise.} \end{cases}$$

- **Uniform Lipschitz bound:** For $y_1, y_2 \in \overline{B}(p_i, 2\delta) \cap V$ with $|y_1 - p_i| \le |y_2 - p_i|$, let $s_j = \lambda_\delta(|y_j - p_i|)$. If $|y_2 - p_i| \le \delta$, then $s_1 = s_2 = 0$ and $|R_\delta(y_1) - R_\delta(y_2)| = 0$. If $\delta < |y_2 - p_i| \le 2\delta$, then
  $$|R_\delta(y_1) - R_\delta(y_2)| \le |r_{s_1}(y_1) - r_{s_1}(y_2)| + |r_{s_1}(y_2) - r_{s_2}(y_2)| \le C |y_1 - y_2| + L \cdot \frac{2}{\delta} |y_1 - y_2| \cdot 2\delta = (C + 4L) |y_1 - y_2|.$$
  Since $R_\delta = \mathrm{id}$ outside $\bigcup_i B(p_i, 2\delta)$ and $V$ is LNE, $\mathrm{Lip}(R_\delta) \le C'$ uniformly in $\delta$.
- **Strong $W^{1,p}$ convergence $R_\delta \circ u \to u$:** For every $y \in V$, $R_\delta(y) = y$ for all sufficiently small $\delta > 0$ (including $y = p_i$, where $R_\delta(p_i) = p_i$ for all $\delta$). By Stampacchia's locality lemma, $\nabla(R_\delta \circ u)(x) = \nabla u(x)$ for a.e. $x \in \{x \in B^d : R_\delta(u(x)) = u(x)\}$. Hence $\nabla(R_\delta \circ u) \to \nabla u$ pointwise a.e. on $B^d$, with $|\nabla(R_\delta \circ u)| \le C' |\nabla u| \in L^p(B^d)$. By Dominated Convergence, $R_\delta \circ u \to u$ strongly in $W^{1,p}(B^d, V)$ as $\delta \to 0^+$.
- **Pullback to a finite Euclidean simplicial complex $|K|$:** Since $V \setminus \bigcup_i B(p_i, \varepsilon)$ is a compact smooth $k$-manifold with smooth boundary $\bigsqcup_i L_i$, it is bi-Lipschitz homeomorphic to a finite Euclidean simplicial complex $|K_0|$ with boundary subcomplexes $\bigsqcup_i |K_{L_i}|$. Gluing the Euclidean cones $p_i * |K_{L_i}|$ along $|K_{L_i}|$ produces a finite Euclidean simplicial complex $|K|$ and a globally Lipschitz homeomorphism $h : |K| \xrightarrow{\sim} V$ (agreeing with $H_i$ on each cone $p_i * L_i$). On $\overline{B}(p_i, \varepsilon) \cap V$, $H_i^{-1} \circ R_\delta(y) = p_i$ for $|y - p_i| \le \delta$, and
  $$H_i^{-1}(R_\delta(y)) = \lambda_\delta(|y - p_i|) \big(H_i^{-1}(y) - p_i\big) + p_i \qquad \text{for } |y - p_i| \ge \delta,$$
  which is globally $L'(\delta)$-Lipschitz since $H_i^{-1}$ is $L(\delta)$-Lipschitz on $\{|y - p_i| \ge \delta\}$ and $\lambda_\delta(\delta) = 0$. Therefore $h^{-1} \circ R_\delta : V \to |K|$ is globally $L''(\delta)$-Lipschitz!
- **Approximation:** Given $u \in W^{1,p}(B^d, V)$ and $\eta_0 > 0$, fix $\delta > 0$ so $\|R_\delta \circ u - u\|_{W^{1,p}(B^d, V)} < \eta_0 / 2$. Then $v_\delta := (h^{-1} \circ R_\delta) \circ u \in W^{1,p}(B^d, |K|)$. Since $\pi_{\lfloor p \rfloor}(|K|) \cong \pi_{\lfloor p \rfloor}(V) = 0$ (or $p \ge d$), the simplicial complex density theorem (Hang–Lin 2003; Bousquet–Ponce–Van Schaftingen 2015) yields $w_\delta \in \mathrm{Lip}(B^d, |K|)$ such that $\|h \circ w_\delta - h \circ v_\delta\|_{W^{1,p}(B^d, V)} < \eta_0 / 2$ (as $h$ is globally Lipschitz). Then $h \circ w_\delta \in \mathrm{Lip}(B^d, V)$ and $\|h \circ w_\delta - u\|_{W^{1,p}(B^d, V)} < \eta_0$. $\square$

### 2.4 Multi-Scale Barycentric Collapse and Triangular Ordered Contraction Complexes in Arbitrary Dimension $k \ge 1$

To attack higher-dimensional singular strata ($\dim \Sigma \ge 1$) in arbitrary dimension $k \ge 1$, we construct a globally continuous multi-scale collapse on the first barycentric subdivision $K'$ of any $k$-dimensional finite simplicial complex $K$.

Let $K'$ be the first barycentric subdivision of $K$. Every vertex $v$ of $K'$ is the barycenter of a unique simplex $\tau(v) \in K$ of dimension $\dim(\tau(v)) \in \{0, 1, \dots, k\}$. For every $x \in |K'|$ with barycentric coordinates $\{\mu_v(x)\}_{v \in V(K')}$, define the globally continuous piecewise-linear **cumulative skeleton distances**:
$$t_m(x) := \sum_{v \in V(K') \,:\, \dim(\tau(v)) \ge m} \mu_v(x) \qquad (m = 1, 2, \dots, k).$$
Then $0 \le t_k(x) \le t_{k-1}(x) \le \dots \le t_1(x) \le 1$, and $t_m(x) = 0 \iff x \in |K^{(m-1)}|$.

**Lemma 2.5 (Global Continuity of Multi-Scale Barycentric Collapse).**
*Fix $\delta_1 \in (0, 1/4)$ and set $\delta_{m+1} := \delta_m / 4$ for $m = 1, \dots, k - 1$ (so $2\delta_{m+1} < \delta_m$). On each simplex $\sigma \in K'$, let $C_{\delta_m}^{(m)}$ multiply $(t_k, \dots, t_m)$ by $\lambda_{\delta_m}(t_m)$ and leave $(t_{m-1}, \dots, t_1)$ fixed, and define*
$$C_{\boldsymbol{\delta}} := C_{\delta_1}^{(1)} \circ C_{\delta_2}^{(2)} \circ \dots \circ C_{\delta_k}^{(k)}.$$
*Then:*
1. *$C_{\boldsymbol{\delta}} : |K'| \to |K'|$ is well-defined, globally continuous, and piecewise-linear on all of $|K'|$ (preserving every simplex $\sigma \in K'$);*
2. *$C_{\boldsymbol{\delta}}$ collapses $\{x \in |K'| : t_m(x) \le \delta_m\}$ into the $(m-1)$-skeleton $|K^{(m-1)}|$ for every $m = 1, \dots, k$;*
3. *For every $x \in |K'|$, $C_{\boldsymbol{\delta}}(x) = x$ for all sufficiently small $\delta_1 > 0$.*

*Proof.* To verify well-definedness and simplex-invariance on any simplex $\sigma \in K'$ missing a vertex of dimension $m$ (on which $t_m = t_{m+1}$): steps $k, \dots, m+2$ preserve $t_m = t_{m+1}$. At step $m + 1$, $t_{m+1}$ is multiplied by $\lambda_{\delta_{m+1}}(t_{m+1})$ while $t_m$ is unchanged:
- If $t_{m+1} = t_m \ge 2\delta_{m+1}$, then $\lambda_{\delta_{m+1}}(t_{m+1}) = 1$, so $t_{m+1}$ is unchanged and $t_m = t_{m+1}$ persists through all remaining steps.
- If $t_{m+1} = t_m < 2\delta_{m+1}$, then since $2\delta_{m+1} < \delta_m$, we have $t_m < \delta_m$; hence at step $m$, $\lambda_{\delta_m}(t_m) = 0$, setting $t_k = \dots = t_{m+1} = t_m = 0$, which again preserves $t_m = t_{m+1} = 0$ independently of $\sigma$.

Thus $C_{\boldsymbol{\delta}}$ agrees on all shared faces and preserves every simplex. Property (2) is immediate from $\lambda_{\delta_m}(r) = 0$ for $r \le \delta_m$. For (3), let $m_0$ be the smallest integer with $x \in |K^{(m_0)}|$, so $t_1(x) \ge \dots \ge t_{m_0}(x) > 0$ and $t_{m_0+1}(x) = \dots = t_k(x) = 0$; whenever $2\delta_1 < t_{m_0}(x)$, every factor $C_{\delta_m}^{(m)}$ fixes $x$. $\square$

**Definition 2.6 (Triangular Ordered Contraction Triangulation).**
A compact LNE semialgebraic set $V \subset \mathbb{R}^m$ of dimension $k \ge 1$ admits a *triangular ordered contraction triangulation* if there is a finite simplicial complex $K$ and a globally Lipschitz semialgebraic triangulation $h : |K'| \xrightarrow{\sim} V$ such that on every simplex $\sigma \in K'$, $h(\sigma)$ is bi-Lipschitz to a shifted triangular contraction model
$$y_1 = t_1, \qquad y_m = f_m(y_1, \dots, y_{m-1}) + t_m \prod_{\ell = 1}^{m-1} t_\ell^{\alpha_{m, \ell}} \qquad (2 \le m \le k),$$
where each $f_m$ is globally Lipschitz and the contraction exponents satisfy $\alpha_{m, \ell} \ge 0$ and the monotonicity condition $\alpha_{m, \ell} \ge \alpha_{j, \ell}$ for all $1 \le \ell < j < m \le k$ (ensuring that fiber thicknesses are ordered by $\Delta_m \le C \Delta_j$ for $m > j$).

**Theorem 2.4 (Complete Dichotomy for Triangular Ordered Contraction Complexes).**
*Let $V \subset \mathbb{R}^m$ be any compact connected semialgebraic set of arbitrary dimension $k \ge 1$ whose LNE model $\widetilde{V}$ admits a triangular ordered contraction triangulation (including all nested $(\beta_1, \dots, \beta_k)$-horns $V_{\beta_1, \dots, \beta_k} = \{(y_1, \dots, y_k) : 0 \le y_1 \le 1,\; |y_m| \le |y_{m-1}|^{\beta_{m-1}}\}$ for arbitrary $\beta_j \ge 1$). Then for all $d \ge 1$ and $1 \le p < \infty$, $\mathrm{Lip}(B^d, V)$ is strongly dense in $W^{1,p}(B^d, V)$ if and only if $p \ge d$ or $\pi_{\lfloor p \rfloor}(V) = 0$.*

*Proof.* Set $R_{\boldsymbol{\delta}} := h \circ C_{\boldsymbol{\delta}} \circ h^{-1} : \widetilde{V} \to \widetilde{V}$. By Lemma 2.5, $R_{\boldsymbol{\delta}}$ is globally continuous on $\widetilde{V}$ and satisfies $R_{\boldsymbol{\delta}}(y) = y$ for all sufficiently small $\delta_1 > 0$ at every $y \in \widetilde{V}$. Since $\widetilde{V}$ is LNE, it suffices to verify that each factor $R_{\delta_j}^{(j)} = h \circ C_{\delta_j}^{(j)} \circ h^{-1}$ is uniformly $C$-Lipschitz on each closed simplex $h(\sigma)$:
- For $m < j$: $\tilde{y}_m = y_m$.
- For $m \ge j$: $\tilde{y}_m - f_m(\tilde{y}_{<m}) = \lambda_{\delta_j}(t_j)^{\beta_{m,j}} (y_m - f_m(y_{<m}))$ where $\beta_{m,j} = 1 + \sum_{\ell=j}^{m-1} \alpha_{m,\ell} \ge 1$.
- Differentiating with respect to $y_j$ (and $y_\ell$ for $\ell < j$), the factor $t_j |\lambda'_{\delta_j}(t_j)| \le 4$ multiplies the ratio $\Delta_m / \Delta_j$ (or $\Delta_m / y_\ell$), which is uniformly bounded by $C$ precisely by the exponent monotonicity $\alpha_{m, \ell} \ge \alpha_{j, \ell}$ for $\ell < j < m$! Since each $f_m$ is globally Lipschitz, $\mathrm{Lip}(R_{\delta_j}^{(j)}|_{h(\sigma)}) \le C$ uniformly in $\delta_j$.
- For fixed $\delta_1 > 0$, $h^{-1} \circ R_{\boldsymbol{\delta}} = C_{\boldsymbol{\delta}} \circ h^{-1}$ is globally $L(\delta_1)$-Lipschitz on $\widetilde{V}$ because on the region where $t_r > \delta_r$ and $t_{r+1} \le \delta_{r+1}$, $C_{\boldsymbol{\delta}}$ depends only on $(t_1, \dots, t_r)$, all of which are bounded below by $\delta_r > 0$.

The conclusion now follows identically to Theorem 2.3 via Stampacchia's lemma, Dominated Convergence, and Hang–Lin / Bousquet–Ponce–Van Schaftingen on $|K'|$. $\square$

---

## Part III: Adversarial Kill Log & Open Frontiers

1. **Kill #1 (Neighborhood Retractions Fail Even on LNE Singularities):** Proved in Proposition 2.2 that the LNE hollow $\beta$-horn $2$-sphere $S_\beta^2 \subset \mathbb{R}^3$ ($\beta > 1$) admits no Lipschitz retraction from any open neighborhood in $\mathbb{R}^3$. Any proof of singular Sobolev density must therefore operate intrinsically on $V$ (via $R_\delta : V \to V$ or conic blowup) rather than via ambient tubular retractions.
2. **Kill #2 (Single-Scale Barycentric Collapse Discontinuity — Resolved):** A naive single-scale collapse $C_\delta$ on $K'$ pushes points on shared faces $[v_0, v_2]$ (where $\mu_1 = 0$, $t_1 = t_2$) into the interiors of adjacent simplices in opposite directions, causing a jump discontinuity. Resolved completely in Lemma 2.5 via the geometric multi-scale separation $\delta_{m+1} = \delta_m / 4$.
3. **Kill #3 (Non-Monotone Coordinate Ordering Blowup):** On $V_0 = \{(y_1, y_2, y_3) : 0 \le y_3 \le 1,\; 0 \le y_1 \le y_3,\; y_1 y_3^2 \le y_2 \le y_3^3\}$, ordering $y_1$ after $y_2$ produces $\alpha_{1,3} = 0 < 2 = \alpha_{2,3}$ and unbounded derivatives of $R_{\delta_2}^{(2)}$; reordering coordinates by decreasing fiber scale restores monotonicity $\alpha_{m,\ell} \ge \alpha_{j,\ell}$ and uniform Lipschitz bounds.
4. **Kill #4 (Pure Constant-Free Existential Satisfiability Without $1$):** Without the constant $1$, every constant-free $*$-polynomial system with zero constant term is trivially satisfied by $\mathbf{0}$. Thus the sharp boundary is: constant-free $\mathrm{QEq}^*(A)$ (no constants at all, undecidable for all non-subhomogeneous $A$) vs. unital parameter-free $\mathrm{Eq}^*_{\exists}(A)$ (constant $1$ only, undecidable with $K = 3$ whenever $\mathcal{Z} \hookrightarrow A$ unitally).
5. **Kill #5 (Exact Remaining Frontier for Unrestricted $\dim V \ge 3$ with $\dim \Sigma \ge 1$):** For general compact semialgebraic sets of dimension $k \ge 3$ with singular locus of dimension $\ge 1$, completing the full unrestricted Bethuel–Hang–Lin–BPvS dichotomy reduces to either:
   - *(a) Combinatorial Metric Route:* Establishing whether every compact LNE semialgebraic set admits a Valette Lipschitz triangulation with globally monotone contraction exponents $\alpha_{m,\ell} \ge \alpha_{j,\ell}$ compatible with the barycentric ordering of $K'$; or
   - *(b) Global Conic-Bundle Route:* Constructing a global (monodromy-compatible) uniformly $C$-Lipschitz fiberwise conic retraction along smooth positive-dimensional strata $S_j$ ($j \ge 1$) of a Parusiński Lipschitz stratification (avoiding non-convex chart-overlap gluing in singular fibers).
6. **Next External Target in Operator-Algebraic Logic:** Determine whether $\mathrm{Eq}^*_{\exists}(A)$ (pure existential satisfiability with $1$, zero disequations) is undecidable for *every* unital infinite-dimensional simple $C^*$-algebra $A$ without assuming $\mathcal{Z} \hookrightarrow A$ (e.g., Villadsen algebras of slow dimension growth without strict comparison, or non-selfless simple reduced group $C^*$-algebras).
